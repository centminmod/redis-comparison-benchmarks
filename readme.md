# Redis vs KeyDB vs Dragonfly vs Valkey Performance Comparison

## Summary

These v8 benchmarks compare Redis, KeyDB, Dragonfly and Valkey with 1, 2, 3 and 4 server threads. Every result comes from the same GitHub Actions runner, which had 4 vCPUs of an AMD EPYC 9V74 and 16 GB of RAM. The run took place on 22 December 2026.

- **Dragonfly had the highest memtier throughput at 4 client threads with 2 or more server threads.** Without TLS it came first in all three passes, and KeyDB came second. Dragonfly's median with 4 server threads was 143,213 ops/s. With 1 client thread it was the slowest.
- **A second I/O thread did not help Redis or Valkey.** With 4 client threads and no TLS, both were slightly slower with 2 I/O threads than with 1 in every pass. Dragonfly nearly doubled its throughput over the same step.
- **The PHP WordPress object cache test was fastest with 1 server thread.** All four databases slowed down when they had more. Redis lost 45% going from 1 to 2.
- **TLS cut throughput by 21-29%** with 4 server threads and 4 client threads, depending on the database.

### Versions tested

| Software | This run | June 2025 |
|:--|:--|:--|
| Redis | 8.12.2 | 8.0.2 |
| KeyDB | 6.3.4 | 6.3.4 |
| Dragonfly | 2.2.1 | 1.30.3 |
| Valkey | 9.2.2 | 8.1.1 |
| memtier_benchmark | 2.6.2 | Not recorded |
| PHP | 8.4.29 | 8.4.7 |
| PhpRedis | 6.3.0 | 6.2.0 |

KeyDB's latest release is from October 2023, so its version has not changed.

### Previous benchmarks

| Version | Date | What it covers |
|:--|:--|:--|
| v7: [1](/results/benchmarks-v7-host-1t-dec22-2026-run1/), [2](/results/benchmarks-v7-host-2t-dec22-2026-run1/), [3](/results/benchmarks-v7-host-3t-dec22-2026-run1/) and [4](/results/benchmarks-v7-host-4t-dec22-2026-run1/) threads | December 2026 | Same versions as v8, but one pass and a different CPU for each thread count |
| [v5 and v6](readme-v3.md) | June 2025 | All four databases with host networking, plus the first PHP tests |
| [v2](readme-v2.md) | Early June 2025 | Adds Valkey, uses Docker NAT networking |
| [v1](readme-v1.md) | From August 2023 | Redis, KeyDB and Dragonfly |

The [results folder](/results/) has the raw output and charts from every version.

## How to read these results

- **Treat small gaps as noise.** Each memtier test ran three times and the tables show the median. The gap between the fastest and slowest pass was typically 13% of the median, and 36% at worst. The text below only calls a database faster in a memtier test if it won all three passes.
- **Do not treat the gap to the June 2025 numbers as a version upgrade gain.** The CPU for that run was not recorded.
- **Older Dragonfly numbers used the wrong thread count.** A workflow bug ran Dragonfly with 3 threads in the published June 2025 results. The v7 and v8 runs fix it.
- **The client and the database share the same 4 vCPUs.** Extra server threads compete with the client for CPU time, so a separate client machine could give different scaling.

## Test setup

Each database ran in Docker with host networking, pinned to CPUs 0-3, with persistence turned off. "Server threads" means I/O threads for Redis and Valkey, server threads for KeyDB and proactor threads for Dragonfly.

| Setting | Value |
|:--|:--|
| Server threads | 1, 2, 3 and 4 |
| Client threads | 1, 2, 4 and 8 |
| Clients per thread | 100 |
| Requests per client | 5,000 |
| SET:GET ratio | 1:15 |
| Value size | 512 bytes |
| Keys | 1 to 3,000,000, Gaussian distribution |
| Pipeline | 1 |
| Passes | 3, with the server thread order reversed in the second |

```bash
memtier_benchmark \
  -s 127.0.0.1 --protocol=redis -p <port> \
  --ratio=1:15 --clients=100 --requests=5000 \
  --pipeline=1 --data-size=512 \
  --key-pattern=G:G --key-minimum=1 --key-maximum=3000000 \
  --key-median=1500000 --key-stddev=499999 \
  -t 4 --distinct-client-seed --hide-histogram
```

The TLS tests add `--tls --cert=test.crt --key=test.key --cacert=ca.crt --tls-skip-verify`. Dragonfly also needs a password with TLS, and uses its own client certificate without `--tls-skip-verify`.

The [benchmark script](/scripts/benchmark_same_runner.sh) has every step. You can also read the [workflow run](https://github.com/centminmod/redis-comparison-benchmarks/actions/runs/50967547601), the [recorded versions and CPU](/results/benchmarks-v8-host-dec22-2026-run2/versions.md) and the [results of every pass](/results/benchmarks-v8-host-dec22-2026-run2/all_passes.csv).

## Memtier results by server thread count

These tables use 4 client threads. They show median operations per second, with the slowest and fastest pass in brackets.

### Without TLS

| Server threads | Redis | KeyDB | Dragonfly | Valkey |
|--:|--:|--:|--:|--:|
| 1 | 95,256 (93,798-103,346) | 94,526 (92,545-99,415) | 77,084 (73,536-83,527) | 97,133 (90,167-101,695) |
| 2 | 90,660 (90,035-99,580) | 141,831 (140,189-152,025) | 146,963 (146,617-157,685) | 92,131 (87,751-97,481) |
| 3 | 113,965 (106,953-117,585) | 138,550 (128,024-141,037) | 142,300 (128,238-145,005) | 117,480 (104,888-119,934) |
| 4 | 111,644 (96,993-118,552) | 123,293 (113,647-127,957) | 143,213 (126,374-147,303) | 122,848 (109,512-126,367) |

- **1 server thread.** Dragonfly was slowest in every pass. Redis, KeyDB and Valkey swapped places between passes.
- **2 server threads.** Dragonfly reached 1.9-2.0 times its 1-thread throughput and KeyDB reached about 1.5 times. Redis and Valkey each lost 3-5%.
- **3 and 4 server threads.** Redis and Valkey beat their 1-thread results. Dragonfly and KeyDB showed no consistent gain over 2 threads.

### With TLS

| Server threads | Redis | KeyDB | Dragonfly | Valkey |
|--:|--:|--:|--:|--:|
| 1 | 68,975 (61,236-70,322) | 66,687 (61,233-70,374) | 55,125 (51,794-58,542) | 65,891 (62,593-69,217) |
| 2 | 62,105 (58,273-67,260) | 99,432 (88,596-106,996) | 104,203 (92,744-108,819) | 60,762 (56,787-66,263) |
| 3 | 86,255 (72,724-87,206) | 104,644 (82,525-105,651) | 100,607 (82,561-103,115) | 80,488 (70,186-83,468) |
| 4 | 84,908 (82,522-85,317) | 97,612 (95,830-97,868) | 101,370 (96,916-102,023) | 87,906 (79,474-88,179) |

Dragonfly and KeyDB took the top two places in every pass with 2, 3 and 4 server threads. They swapped first place between passes with 3 and 4 threads.

## Memtier results with 4 server threads

The [4-thread results folder](/results/benchmarks-v8-host-dec22-2026-run2/4t/) has the full output, and there are matching folders for [1](/results/benchmarks-v8-host-dec22-2026-run2/1t/), [2](/results/benchmarks-v8-host-dec22-2026-run2/2t/) and [3](/results/benchmarks-v8-host-dec22-2026-run2/3t/) threads.

### Throughput without TLS

Median operations per second, with average latency in brackets.

| Client threads | Redis | KeyDB | Dragonfly | Valkey |
|--:|--:|--:|--:|--:|
| 1 | 72,708 (1.38 ms) | 78,291 (1.28 ms) | 59,593 (1.68 ms) | 69,360 (1.44 ms) |
| 2 | 108,820 (1.84 ms) | 61,598 (3.25 ms) | 94,148 (2.12 ms) | 91,156 (2.19 ms) |
| 4 | 111,644 (3.58 ms) | 123,293 (3.24 ms) | 143,213 (2.79 ms) | 122,848 (3.26 ms) |
| 8 | 123,972 (6.45 ms) | 131,742 (6.07 ms) | 132,069 (6.06 ms) | 125,555 (6.37 ms) |

![Throughput without TLS by client thread count](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-comparison.png)

Dragonfly's lead depends on the load. It was the slowest with 1 client thread in every pass, and the four databases were within 7% of each other with 8.

KeyDB was slower with 2 client threads than with 1 in all three passes. The v7 run showed the same drop, so it is repeatable. The cause is unknown.

### Throughput with TLS

| Client threads | Redis | KeyDB | Dragonfly | Valkey |
|--:|--:|--:|--:|--:|
| 1 | 56,962 (1.76 ms) | 48,271 (2.07 ms) | 45,131 (2.21 ms) | 49,786 (2.01 ms) |
| 2 | 75,978 (2.63 ms) | 63,868 (3.13 ms) | 70,113 (2.84 ms) | 68,241 (2.93 ms) |
| 4 | 84,908 (4.71 ms) | 97,612 (4.10 ms) | 101,370 (3.93 ms) | 87,906 (4.55 ms) |
| 8 | 86,614 (9.23 ms) | 85,528 (9.35 ms) | 80,338 (9.93 ms) | 78,412 (10.20 ms) |

![Throughput with TLS by client thread count](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-comparison-tls.png)

### Latency with 4 client threads

These figures come from the pass with the median throughput. Without TLS, Dragonfly had the lowest average latency in every pass and Valkey had the lowest p99.

| Database | Average (ms) | p50 (ms) | p99 (ms) | p99.9 (ms) |
|:--|--:|--:|--:|--:|
| Redis | 3.58 | 3.38 | 8.32 | 10.75 |
| KeyDB | 3.24 | 2.88 | 10.69 | 17.02 |
| Dragonfly | 2.79 | 2.70 | 6.30 | 8.19 |
| Valkey | 3.26 | 3.10 | 5.89 | 8.19 |

With TLS, Valkey again had the lowest p99 in every pass. KeyDB had the highest p99.9 in every pass, with and without TLS.

| Database | Average (ms) | p50 (ms) | p99 (ms) | p99.9 (ms) |
|:--|--:|--:|--:|--:|
| Redis | 4.71 | 4.42 | 10.75 | 14.27 |
| KeyDB | 4.10 | 3.77 | 11.58 | 16.89 |
| Dragonfly | 3.93 | 3.85 | 8.57 | 11.52 |
| Valkey | 4.55 | 4.29 | 8.51 | 12.16 |

### Cost of TLS with 4 client threads

| Database | Without TLS (ops/s) | With TLS (ops/s) | Throughput change |
|:--|--:|--:|--:|
| Redis | 111,644 | 84,908 | -24% |
| KeyDB | 123,293 | 97,612 | -21% |
| Dragonfly | 143,213 | 101,370 | -29% |
| Valkey | 122,848 | 87,906 | -28% |

### More charts

- Heatmaps [without TLS](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-heatmap.png) and [with TLS](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-heatmap-tls.png)
- Radar charts [without TLS](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-radar.png) and [with TLS](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-radar-tls.png)
- Latency by client thread count [without TLS](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-latency-dist.png) and [with TLS](/results/benchmarks-v8-host-dec22-2026-run2/4t/advcharts-latency-dist-tls.png)

### Compared with the v7 run

The v7 run with 4 server threads used the same CPU model on a different runner. With 4 client threads, both runs ranked the databases in the same order, and the v8 medians were 2-7% lower.

## PHP WordPress object cache test

This test runs WordPress-style cache reads and writes from a single PHP process through the PhpRedis extension. One process sends one request at a time, so it measures something different from memtier's hundreds of parallel clients.

- 70% reads and 30% writes, using WordPress-style keys and values
- 5 iterations for each database, with up to 100,000 operations or 10 seconds in each
- An empty database before each test

The tables show average operations per second. The coefficient of variation between iterations was 5.6% at worst. Each thread count ran once, during the first pass. The machine's speed drifted by up to 15% between memtier passes, so part of the smaller gaps between rows may be drift.

### PHP results without TLS

| Server threads | Redis | KeyDB | Dragonfly | Valkey |
|--:|--:|--:|--:|--:|
| 1 | 25,771 | 23,698 | 25,853 | 25,803 |
| 2 | 14,065 | 19,861 | 17,051 | 20,989 |
| 3 | 13,990 | 20,435 | 16,152 | 22,003 |
| 4 | 14,800 | 21,454 | 16,088 | 22,963 |

### PHP results with TLS

| Server threads | Redis | KeyDB | Dragonfly | Valkey |
|--:|--:|--:|--:|--:|
| 1 | 20,257 | 19,202 | 20,107 | 19,446 |
| 2 | 11,041 | 16,254 | 13,712 | 16,486 |
| 3 | 11,542 | 16,696 | 13,234 | 16,234 |
| 4 | 12,275 | 16,778 | 12,920 | 17,405 |

![PHP object cache throughput with 4 server threads and error bars](/results/benchmarks-v8-host-dec22-2026-run2/4t/php_redis_statistical_performance.png)

- **1 server thread was fastest for every database.** Going from 1 to 2 threads without TLS cost Redis 45%, Dragonfly 34%, Valkey 19% and KeyDB 16%.
- **With 1 thread and no TLS, Redis, Dragonfly and Valkey were level.** KeyDB was about 8% behind.
- **With 2 or more threads and no TLS, the order was always Valkey, KeyDB, Dragonfly, Redis.** The v7 run gave the same order, including on two other CPU models.

These runs have no Predis results. Composer refused to install Predis 2.x because of a security advisory, so only PhpRedis was tested.

## Which one to choose

- **Hundreds of parallel connections and several cores.** Dragonfly and KeyDB had the highest throughput at 400 connections with 2 or more server threads. KeyDB has had no release since October 2023, which matters if you need security fixes.
- **One PHP process that sends one request at a time.** Use 1 server thread. Redis, Dragonfly and Valkey were level there. If you need more threads for other clients, Valkey lost less speed than Redis or Dragonfly.
- **A single server thread with many clients.** Redis, KeyDB and Valkey were within 3% of each other without TLS. Features and licensing are better reasons to choose between them than these numbers.

Test with your own data and hardware before you switch. These runners are shared virtual machines.

## Star History

[![Star History Chart](https://api.star-history.com/svg?repos=centminmod/redis-comparison-benchmarks&type=Date)](https://www.star-history.com/#centminmod/redis-comparison-benchmarks&Date)

## Stats

![Alt](https://repobeats.axiom.co/api/embed/bce38d63e7154ea17a63c2dea4c3c878740c3ed2.svg "Repobeats analytics image")
