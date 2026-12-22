# WordPress Object Cache Test

**Test Date:** 2026-12-22 05:27:23 UTC
**PHP Version:** 8.4.29
**Redis Extension Version:** 6.3.0
**Results Count:** 8
**Thread Variant:** 4

## Statistical Methodology

- **Iterations per Test:** 5
- **Iteration Pause:** 500ms
- **Statistical Measures:** Standard deviation, coefficient of variation, 95% confidence intervals
- **Quality Thresholds:** Excellent (<2% CV), Good (<5% CV), Fair (<10% CV), Poor (≥10% CV)

## Thread Configuration

- **redis_io_threads:** 4
- **keydb_server_threads:** 4
- **dragonfly_proactor_threads:** 4
- **valkey_io_threads:** 4

## Test Configuration

- **Flush Before Test:** Yes
- **TLS Testing:** Enabled
- **Output Directory:** results/benchmarks-v8-host-dec22-2026-run2/4t

## Results with Statistical Analysis

| Database | Mode | Ops/sec | ±StdDev | CV% | Quality | Latency(ms) | ±StdDev | P95 Lat | P99 Lat | 95% CI | Iterations |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | 
| Redis | Non-TLS | 14,800 | ±409 | 2.8% | 🟡 good | 0.067 | ±0.002 | 0.120 | 0.141 | 14,293-15,308 | 5 |
| Redis | TLS | 12,275 | ±378 | 3.1% | 🟡 good | 0.081 | ±0.002 | 0.146 | 0.176 | 11,806-12,745 | 5 |
| KeyDB | Non-TLS | 21,454 | ±426 | 2.0% | 🟢 excellent | 0.046 | ±0.001 | 0.082 | 0.099 | 20,925-21,983 | 5 |
| KeyDB | TLS | 16,778 | ±395 | 2.4% | 🟡 good | 0.059 | ±0.001 | 0.107 | 0.131 | 16,287-17,269 | 5 |
| Dragonfly | Non-TLS | 16,088 | ±496 | 3.1% | 🟡 good | 0.062 | ±0.002 | 0.116 | 0.143 | 15,472-16,704 | 5 |
| Dragonfly | TLS | 12,920 | ±312 | 2.4% | 🟡 good | 0.077 | ±0.002 | 0.144 | 0.176 | 12,532-13,308 | 5 |
| Valkey | Non-TLS | 22,963 | ±474 | 2.1% | 🟡 good | 0.043 | ±0.001 | 0.076 | 0.095 | 22,374-23,552 | 5 |
| Valkey | TLS | 17,405 | ±478 | 2.7% | 🟡 good | 0.057 | ±0.002 | 0.101 | 0.124 | 16,811-17,998 | 5 |

## Statistical Summary

- **Total Tests:** 8
- **Reliable Measurements:** 8/8
- **Best Performance:** 22,963 ops/sec
- **Average Performance:** 16,835 ops/sec
- **Average Measurement Precision:** 2.6% CV
