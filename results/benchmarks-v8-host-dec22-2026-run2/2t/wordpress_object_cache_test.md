# WordPress Object Cache Test

**Test Date:** 2026-12-22 04:43:45 UTC
**PHP Version:** 8.4.29
**Redis Extension Version:** 6.3.0
**Results Count:** 8
**Thread Variant:** 2

## Statistical Methodology

- **Iterations per Test:** 5
- **Iteration Pause:** 500ms
- **Statistical Measures:** Standard deviation, coefficient of variation, 95% confidence intervals
- **Quality Thresholds:** Excellent (<2% CV), Good (<5% CV), Fair (<10% CV), Poor (≥10% CV)

## Thread Configuration

- **redis_io_threads:** 2
- **keydb_server_threads:** 2
- **dragonfly_proactor_threads:** 2
- **valkey_io_threads:** 2

## Test Configuration

- **Flush Before Test:** Yes
- **TLS Testing:** Enabled
- **Output Directory:** results/benchmarks-v8-host-dec22-2026-run2/2t

## Results with Statistical Analysis

| Database | Mode | Ops/sec | ±StdDev | CV% | Quality | Latency(ms) | ±StdDev | P95 Lat | P99 Lat | 95% CI | Iterations |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | 
| Redis | Non-TLS | 14,065 | ±193 | 1.4% | 🟢 excellent | 0.071 | ±0.001 | 0.127 | 0.144 | 13,826-14,305 | 5 |
| Redis | TLS | 11,041 | ±393 | 3.6% | 🟡 good | 0.090 | ±0.003 | 0.165 | 0.186 | 10,553-11,529 | 5 |
| KeyDB | Non-TLS | 19,861 | ±408 | 2.1% | 🟡 good | 0.050 | ±0.001 | 0.088 | 0.104 | 19,354-20,368 | 5 |
| KeyDB | TLS | 16,254 | ±191 | 1.2% | 🟢 excellent | 0.061 | ±0.001 | 0.110 | 0.128 | 16,017-16,491 | 5 |
| Dragonfly | Non-TLS | 17,051 | ±147 | 0.9% | 🟢 excellent | 0.058 | ±0.001 | 0.120 | 0.143 | 16,869-17,233 | 5 |
| Dragonfly | TLS | 13,712 | ±113 | 0.8% | 🟢 excellent | 0.072 | ±0.001 | 0.142 | 0.180 | 13,572-13,853 | 5 |
| Valkey | Non-TLS | 20,989 | ±226 | 1.1% | 🟢 excellent | 0.047 | ±0.001 | 0.083 | 0.100 | 20,709-21,270 | 5 |
| Valkey | TLS | 16,486 | ±295 | 1.8% | 🟢 excellent | 0.060 | ±0.001 | 0.106 | 0.126 | 16,119-16,852 | 5 |

## Statistical Summary

- **Total Tests:** 8
- **Reliable Measurements:** 8/8
- **Best Performance:** 20,989 ops/sec
- **Average Performance:** 16,183 ops/sec
- **Average Measurement Precision:** 1.6% CV
