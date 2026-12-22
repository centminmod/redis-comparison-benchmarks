#!/usr/bin/env bash
# Benchmarks every server thread count on one machine, so results share the same CPU.
# Usage: scripts/benchmark_same_runner.sh <output-dir>
# Expects ca.crt, test.crt, test.key, client_cert.pem and client_priv.pem in the repo root.
set -euo pipefail

OUT=${1:?output directory required}
PASSES=${PASSES:-3}
THREADS=${THREADS:-"1 2 3 4"}
REQUESTS=${REQUESTS:-5000}
CLIENTS=${CLIENTS:-100}
DATA_SIZE=${DATA_SIZE:-512}
KEY_MAXIMUM=${KEY_MAXIMUM:-3000000}
export DRAGONFLY_PASSWORD=${DRAGONFLY_PASSWORD:-testpass}
KEY_MEDIAN=$(( (KEY_MAXIMUM + 1) / 2 ))
KEY_STDDEV=$(( (KEY_MAXIMUM - 1) / 6 ))
DBS=(redis keydb dragonfly valkey)
CONTAINERS=(redis keydb dragonfly valkey redis-tls keydb-tls dragonfly-tls valkey-tls)
declare -A PORT=([redis]=6379 [keydb]=6380 [dragonfly]=6381 [valkey]=6382
  [redis-tls]=6390 [keydb-tls]=6391 [dragonfly-tls]=6392 [valkey-tls]=6393)
declare -A CORES=([1]="0" [2]="0,1" [4]="0-3" [8]="0-3")
declare -A LABEL=([redis]=Redis [keydb]=KeyDB [dragonfly]=Dragonfly [valkey]=Valkey)
failures=0

write_configs() {
  local t=$1 db threads
  for db in redis keydb valkey; do
    if [ "$db" = keydb ]; then threads=$'min-clients-per-thread 50\nserver-threads '$t; else threads="io-threads $t"; fi
    printf '%s\n' "port ${PORT[$db]}" "$threads" "io-threads-do-reads yes" 'save ""' "appendonly no" > "$db.conf"
    printf '%s\n' "port 0" "tls-port ${PORT[$db-tls]}" "$threads" "io-threads-do-reads yes" \
      "tls-cert-file /tls/test.crt" "tls-key-file /tls/test.key" "tls-ca-cert-file /tls/ca.crt" \
      "tls-auth-clients no" 'save ""' "appendonly no" > "$db-tls.conf"
  done
}

build_images() {
  local t=$1 c file
  write_configs "$t"
  for c in "${CONTAINERS[@]}"; do
    case $c in
      redis|keydb|valkey) file=Dockerfile-$c ;;
      dragonfly) file=Dockerfile-dragonfly-host ;;
      dragonfly-tls) file=Dockerfile-dragonfly-tls-nopass ;;
      *) file=Dockerfile-$c-host ;;
    esac
    sed "s|--proactor_threads=3|--proactor_threads=$t|" "$file" | docker build -q -t "bench-$c:${t}t" -f - . > /dev/null
  done
}

stop_databases() { docker rm -f "${CONTAINERS[@]}" > /dev/null 2>&1 || true; }

start_databases() {
  local t=$1 c i
  stop_databases
  for c in "${CONTAINERS[@]}"; do
    docker run -d --name "$c" --network host --cpuset-cpus=0-3 --ulimit memlock=-1 "bench-$c:${t}t" > /dev/null
  done
  for c in "${CONTAINERS[@]}"; do
    for i in $(seq 1 60); do
      (exec 3<> "/dev/tcp/127.0.0.1/${PORT[$c]}") 2> /dev/null && break
      if [ "$i" = 60 ]; then echo "::error::$c did not start with $t threads"; docker logs "$c" | tail -20; exit 1; fi
      sleep 1
    done
  done
  sleep 10
}

run_memtier() {
  local db=$1 tls=$2 c=$3 file=$4 args=()
  if [ "$tls" = 1 ]; then
    if [ "$db" = dragonfly ]; then
      args=(--tls --cert=client_cert.pem --key=client_priv.pem --cacert=ca.crt -a "$DRAGONFLY_PASSWORD")
    else
      args=(--tls --cert=test.crt --key=test.key --cacert=ca.crt --tls-skip-verify)
    fi
    db=$db-tls
  fi
  taskset -c "${CORES[$c]}" memtier_benchmark -s 127.0.0.1 -p "${PORT[$db]}" --protocol=redis "${args[@]}" \
    --ratio=1:15 -t "$c" --clients="$CLIENTS" --requests="$REQUESTS" --pipeline=1 --data-size="$DATA_SIZE" \
    --key-pattern=G:G --key-minimum=1 --key-maximum="$KEY_MAXIMUM" --key-median="$KEY_MEDIAN" --key-stddev="$KEY_STDDEV" \
    --distinct-client-seed --hide-histogram > "$file" 2> "$file.err" || true
  if grep -q '^Totals' "$file"; then
    echo "$file: $(awk '/^Totals/ {print $2 " ops/s"; exit}' "$file")"
    rm -f "$file.err"
  else
    echo "::error::no result in $file"; tail -5 "$file.err"; failures=$((failures + 1))
  fi
}

run_php_test() {
  local t=$1
  cp ca.crt test.crt test.key client_cert.pem client_priv.pem tests/php/
  cat > tests/php/test_config.php <<PHP
<?php
return [
    'duration' => 10,
    'implementation' => 'phpredis',
    'test_iterations' => 5,
    'iteration_pause_ms' => 500,
    'save_raw_results' => true,
    'output_dir' => '$OUT/${t}t',
    'test_tls' => true,
    'flush_before_test' => true,
    'debug' => false,
    'thread_variant' => '$t',
    'thread_config' => ['redis_io_threads' => $t, 'keydb_server_threads' => $t, 'dragonfly_proactor_threads' => $t, 'valkey_io_threads' => $t],
    'databases' => [
        'Redis' => ['host' => '127.0.0.1', 'port' => 6379, 'tls_port' => 6390, 'io_threads' => $t],
        'KeyDB' => ['host' => '127.0.0.1', 'port' => 6380, 'tls_port' => 6391, 'server_threads' => $t],
        'Dragonfly' => ['host' => '127.0.0.1', 'port' => 6381, 'tls_port' => 6392, 'proactor_threads' => $t],
        'Valkey' => ['host' => '127.0.0.1', 'port' => 6382, 'tls_port' => 6393, 'io_threads' => $t],
    ],
];
PHP
  php tests/php/wp_object_cache_test_configured.php > "$OUT/${t}t/php_wordpress_test_phpredis.log" 2>&1 || true
  if [ ! -s "$OUT/${t}t/wordpress_object_cache_test.json" ]; then
    echo "::error::no PHP result with $t threads"; tail -20 "$OUT/${t}t/php_wordpress_test_phpredis.log"; failures=$((failures + 1))
  fi
}

write_versions() {
  {
    echo "# Versions and hardware"
    echo
    echo "| Item | Value |"
    echo "|------|-------|"
    echo "| CPU | $(lscpu | sed -n 's/^Model name: *//p' | head -1) |"
    echo "| Redis | $(docker exec redis redis-server --version | grep -o 'v=[0-9.]*') |"
    echo "| KeyDB | $(docker exec keydb keydb-server --version | grep -o 'v=[0-9.]*') |"
    echo "| Dragonfly | $(docker exec dragonfly dragonfly --version | grep -o 'v[0-9][0-9.]*' | head -1) |"
    echo "| Valkey | $(docker exec valkey valkey-server --version | grep -o 'v=[0-9.]*') |"
    echo "| memtier_benchmark | $(memtier_benchmark --version | awk 'NR==1 {print $2}') |"
    echo "| PHP | $(php -r 'echo PHP_VERSION, " with PhpRedis ", phpversion("redis");') |"
    echo
    echo "Memtier passes: $PASSES. Requests per client: $REQUESTS. Clients per thread: $CLIENTS. Value size: $DATA_SIZE bytes. Keys: 1-$KEY_MAXIMUM."
    echo
    echo "Date: $(date -u)"
  } > "$OUT/versions.md"
  cat "$OUT/versions.md"
}

report() {
  local t=$1 d="$OUT/${1}t" db tls s c files
  for tls in "" _tls; do
    for db in "${DBS[@]}"; do
      files=""
      for c in 1 2 4 8; do
        s="Threads"; [ "$c" = 1 ] && s="Thread"
        python3 scripts/parse_memtier_to_md.py "$d/${db}_benchmarks_${c}threads$tls.txt" "${LABEL[$db]}${tls:+ TLS} $c $s"
        files+="$d/${db}_benchmarks_${c}threads$tls.md "
      done
      python3 scripts/combine_markdown_results_matrix.py "${files% }" "$db${tls:+-tls}" "$d"
    done
    cat "$d"/combined_{redis,keydb,dragonfly,valkey}"${tls:+-tls}"_results.md | grep -vE '\| (-{20,}|Waits) \|' > "$d/combined_all_results$tls.md"
  done
  python3 scripts/benchmark_charts.py --non-tls --input-dir "$d" --output-dir "$d"
  python3 scripts/benchmark_charts.py --tls --input-dir "$d" --output-dir "$d"
  python3 tests/php/php_redis_charts.py --results-dir "$d" --output-dir "$d"
}

for t in $THREADS; do
  mkdir -p "$OUT/${t}t/passes"
  build_images "$t"
done

for pass in $(seq 1 "$PASSES"); do
  # Reverse the order on even passes, so slow drift on the machine does not favour one thread count
  order=$THREADS
  if [ $((pass % 2)) = 0 ]; then order=$(printf '%s\n' $THREADS | sort -rn | tr '\n' ' '); fi
  for t in $order; do
    echo "::group::Pass $pass, $t server threads"
    start_databases "$t"
    [ -f "$OUT/versions.md" ] || write_versions
    for tls in 0 1; do
      for c in 1 2 4 8; do
        for db in "${DBS[@]}"; do
          suffix=""; [ "$tls" = 1 ] && suffix=_tls
          run_memtier "$db" "$tls" "$c" "$OUT/${t}t/passes/${db}_${c}threads${suffix}_pass$pass.txt"
        done
      done
    done
    if [ "$pass" = 1 ]; then
      start_databases "$t"
      run_php_test "$t"
    fi
    echo "::endgroup::"
  done
done
stop_databases

# Record every pass, then use the pass with the median throughput for the tables and charts
python3 scripts/pick_median_pass.py "$OUT"
for t in $THREADS; do report "$t" || { echo "::error::report failed for $t threads"; failures=$((failures + 1)); }; done

echo "Failures: $failures"
[ "$failures" = 0 ]
