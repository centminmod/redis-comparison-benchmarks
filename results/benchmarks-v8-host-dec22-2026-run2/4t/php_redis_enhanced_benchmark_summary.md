# Enhanced WordPress Redis Benchmark Results (with TLS)

**Generated:** 2026-12-22 07:08:30
**PHP Version:** 8.4.29
**Thread Variant:** 4
**Test Methodology:** 5 iterations per test with statistical analysis

## Statistical Methodology

- **Iterations per Test:** 5
- **Statistical Measures:** Standard deviation, coefficient of variation, 95% confidence intervals
- **Quality Assessment:** Based on coefficient of variation thresholds
- **Iteration Pause:** 500ms between iterations

### Measurement Quality Thresholds

- **🟢 Excellent:** CV < 2%
- **🟡 Good:** CV < 5%
- **🟠 Fair:** CV < 10%
- **🔴 Poor:** CV ≥ 10%

## Detailed Performance Results

| Database | Mode | Ops/sec | ±StdDev | CV% | Quality | Latency(ms) | ±StdDev | 95% CI Lower | 95% CI Upper | Iterations |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Redis | Non-TLS | 14800 | ±409 | 2.8% | 🟡 good | 0.067 | ±0.002 | 14293 | 15308 | 5 |
| Redis | TLS | 12275 | ±378 | 3.1% | 🟡 good | 0.081 | ±0.002 | 11806 | 12745 | 5 |
| KeyDB | Non-TLS | 21454 | ±426 | 2.0% | 🟢 excellent | 0.046 | ±0.001 | 20925 | 21983 | 5 |
| KeyDB | TLS | 16778 | ±395 | 2.4% | 🟡 good | 0.059 | ±0.001 | 16287 | 17269 | 5 |
| Dragonfly | Non-TLS | 16088 | ±496 | 3.1% | 🟡 good | 0.062 | ±0.002 | 15472 | 16704 | 5 |
| Dragonfly | TLS | 12920 | ±312 | 2.4% | 🟡 good | 0.077 | ±0.002 | 12532 | 13308 | 5 |
| Valkey | Non-TLS | 22963 | ±474 | 2.1% | 🟡 good | 0.043 | ±0.001 | 22374 | 23552 | 5 |
| Valkey | TLS | 17405 | ±478 | 2.7% | 🟡 good | 0.057 | ±0.002 | 16811 | 17998 | 5 |

## Statistical Insights

### Measurement Reliability

- **Total measurements:** 8
- **Reliable measurements:** 8/8 (100.0%)

### Performance Rankings (Reliable Measurements Only)

1. **Valkey (Non-TLS)**: 22963 ops/sec (🟡 good, CV: 2.1%)
2. **KeyDB (Non-TLS)**: 21454 ops/sec (🟢 excellent, CV: 2.0%)
3. **Valkey (TLS)**: 17405 ops/sec (🟡 good, CV: 2.7%)
4. **KeyDB (TLS)**: 16778 ops/sec (🟡 good, CV: 2.4%)
5. **Dragonfly (Non-TLS)**: 16088 ops/sec (🟡 good, CV: 3.1%)

### TLS Performance Impact

- **Redis**: +17.1% performance impact with TLS (statistically significant)
  - Non-TLS: 14800 ± 409 ops/sec
  - TLS: 12275 ± 378 ops/sec
- **KeyDB**: +21.8% performance impact with TLS (statistically significant)
  - Non-TLS: 21454 ± 426 ops/sec
  - TLS: 16778 ± 395 ops/sec
- **Dragonfly**: +19.7% performance impact with TLS (statistically significant)
  - Non-TLS: 16088 ± 496 ops/sec
  - TLS: 12920 ± 312 ops/sec
- **Valkey**: +24.2% performance impact with TLS (statistically significant)
  - Non-TLS: 22963 ± 474 ops/sec
  - TLS: 17405 ± 478 ops/sec

### WordPress Performance Estimates

**Best Performer:** Valkey (Non-TLS) - 22963 ops/sec

**Estimated WordPress Capacity:**
- Light pages: ~2296 pages/sec
- Heavy pages: ~459 pages/sec
- Concurrent users: ~765 users (30 ops/user/sec)
- Daily page views: ~198399958 (light pages)


## Raw Data Analysis

Raw iteration data is available for detailed analysis.
Files generated:
- Individual iteration charts showing consistency
- Coefficient of variation analysis
- Statistical confidence intervals


## Recommendations

1. **Database Selection:** Valkey shows the best performance for WordPress workloads
3. **Production Deployment:** Use these results as baseline for capacity planning
4. **Monitoring:** Implement performance monitoring to validate production results
