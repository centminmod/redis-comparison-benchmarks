# WordPress Object Cache Test

**Test Date:** 2026-12-22 04:20:53 UTC
**PHP Version:** 8.4.29
**Redis Extension Version:** 6.3.0
**Results Count:** 8
**Thread Variant:** 1

## Statistical Methodology

- **Iterations per Test:** 5
- **Iteration Pause:** 500ms
- **Statistical Measures:** Standard deviation, coefficient of variation, 95% confidence intervals
- **Quality Thresholds:** Excellent (<2% CV), Good (<5% CV), Fair (<10% CV), Poor (≥10% CV)

## Thread Configuration

- **redis_io_threads:** 1
- **keydb_server_threads:** 1
- **dragonfly_proactor_threads:** 1
- **valkey_io_threads:** 1

## Test Configuration

- **Flush Before Test:** Yes
- **TLS Testing:** Enabled
- **Output Directory:** results/benchmarks-v8-host-dec22-2026-run2/1t

## Results with Statistical Analysis

| Database | Mode | Ops/sec | ±StdDev | CV% | Quality | Latency(ms) | ±StdDev | P95 Lat | P99 Lat | 95% CI | Iterations |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | 
| Redis | Non-TLS | 25,771 | ±370 | 1.4% | 🟢 excellent | 0.038 | ±0.001 | 0.070 | 0.080 | 25,311-26,231 | 5 |
| Redis | TLS | 20,257 | ±400 | 2.0% | 🟢 excellent | 0.049 | ±0.001 | 0.085 | 0.108 | 19,760-20,754 | 5 |
| KeyDB | Non-TLS | 23,698 | ±464 | 2.0% | 🟢 excellent | 0.042 | ±0.001 | 0.075 | 0.086 | 23,122-24,273 | 5 |
| KeyDB | TLS | 19,202 | ±249 | 1.3% | 🟢 excellent | 0.052 | ±0.001 | 0.095 | 0.108 | 18,893-19,512 | 5 |
| Dragonfly | Non-TLS | 25,853 | ±665 | 2.6% | 🟡 good | 0.038 | ±0.001 | 0.069 | 0.080 | 25,027-26,679 | 5 |
| Dragonfly | TLS | 20,107 | ±1,120 | 5.6% | 🟠 fair | 0.049 | ±0.003 | 0.088 | 0.111 | 18,716-21,498 | 5 |
| Valkey | Non-TLS | 25,803 | ±645 | 2.5% | 🟡 good | 0.038 | ±0.001 | 0.068 | 0.080 | 25,002-26,604 | 5 |
| Valkey | TLS | 19,446 | ±535 | 2.7% | 🟡 good | 0.051 | ±0.001 | 0.091 | 0.113 | 18,782-20,110 | 5 |

## Statistical Summary

- **Total Tests:** 8
- **Reliable Measurements:** 8/8
- **Best Performance:** 25,853 ops/sec
- **Average Performance:** 22,517 ops/sec
- **Average Measurement Precision:** 2.5% CV
