# WordPress Object Cache Test

**Test Date:** 2026-12-22 05:06:03 UTC
**PHP Version:** 8.4.29
**Redis Extension Version:** 6.3.0
**Results Count:** 8
**Thread Variant:** 3

## Statistical Methodology

- **Iterations per Test:** 5
- **Iteration Pause:** 500ms
- **Statistical Measures:** Standard deviation, coefficient of variation, 95% confidence intervals
- **Quality Thresholds:** Excellent (<2% CV), Good (<5% CV), Fair (<10% CV), Poor (≥10% CV)

## Thread Configuration

- **redis_io_threads:** 3
- **keydb_server_threads:** 3
- **dragonfly_proactor_threads:** 3
- **valkey_io_threads:** 3

## Test Configuration

- **Flush Before Test:** Yes
- **TLS Testing:** Enabled
- **Output Directory:** results/benchmarks-v8-host-dec22-2026-run2/3t

## Results with Statistical Analysis

| Database | Mode | Ops/sec | ±StdDev | CV% | Quality | Latency(ms) | ±StdDev | P95 Lat | P99 Lat | 95% CI | Iterations |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | 
| Redis | Non-TLS | 13,990 | ±225 | 1.6% | 🟢 excellent | 0.071 | ±0.001 | 0.127 | 0.147 | 13,711-14,269 | 5 |
| Redis | TLS | 11,542 | ±337 | 2.9% | 🟡 good | 0.086 | ±0.002 | 0.155 | 0.185 | 11,124-11,960 | 5 |
| KeyDB | Non-TLS | 20,435 | ±175 | 0.9% | 🟢 excellent | 0.048 | ±0.000 | 0.086 | 0.104 | 20,217-20,652 | 5 |
| KeyDB | TLS | 16,696 | ±225 | 1.4% | 🟢 excellent | 0.059 | ±0.001 | 0.108 | 0.128 | 16,416-16,976 | 5 |
| Dragonfly | Non-TLS | 16,152 | ±181 | 1.1% | 🟢 excellent | 0.061 | ±0.001 | 0.119 | 0.143 | 15,927-16,377 | 5 |
| Dragonfly | TLS | 13,234 | ±85 | 0.6% | 🟢 excellent | 0.075 | ±0.000 | 0.141 | 0.176 | 13,129-13,339 | 5 |
| Valkey | Non-TLS | 22,003 | ±411 | 1.9% | 🟢 excellent | 0.045 | ±0.001 | 0.080 | 0.096 | 21,493-22,514 | 5 |
| Valkey | TLS | 16,234 | ±187 | 1.2% | 🟢 excellent | 0.061 | ±0.001 | 0.108 | 0.129 | 16,003-16,466 | 5 |

## Statistical Summary

- **Total Tests:** 8
- **Reliable Measurements:** 8/8
- **Best Performance:** 22,003 ops/sec
- **Average Performance:** 16,286 ops/sec
- **Average Measurement Precision:** 1.4% CV
