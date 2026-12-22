# Enhanced WordPress Redis Benchmark Results (with TLS)

**Generated:** 2026-12-22 07:07:56
**PHP Version:** 8.4.29
**Thread Variant:** 2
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
| Redis | Non-TLS | 14065 | ±193 | 1.4% | 🟢 excellent | 0.071 | ±0.001 | 13826 | 14305 | 5 |
| Redis | TLS | 11041 | ±393 | 3.6% | 🟡 good | 0.090 | ±0.003 | 10553 | 11529 | 5 |
| KeyDB | Non-TLS | 19861 | ±408 | 2.1% | 🟡 good | 0.050 | ±0.001 | 19354 | 20368 | 5 |
| KeyDB | TLS | 16254 | ±191 | 1.2% | 🟢 excellent | 0.061 | ±0.001 | 16017 | 16491 | 5 |
| Dragonfly | Non-TLS | 17051 | ±147 | 0.9% | 🟢 excellent | 0.058 | ±0.001 | 16869 | 17233 | 5 |
| Dragonfly | TLS | 13712 | ±113 | 0.8% | 🟢 excellent | 0.072 | ±0.001 | 13572 | 13853 | 5 |
| Valkey | Non-TLS | 20989 | ±226 | 1.1% | 🟢 excellent | 0.047 | ±0.001 | 20709 | 21270 | 5 |
| Valkey | TLS | 16486 | ±295 | 1.8% | 🟢 excellent | 0.060 | ±0.001 | 16119 | 16852 | 5 |

## Statistical Insights

### Measurement Reliability

- **Total measurements:** 8
- **Reliable measurements:** 8/8 (100.0%)

### Performance Rankings (Reliable Measurements Only)

1. **Valkey (Non-TLS)**: 20989 ops/sec (🟢 excellent, CV: 1.1%)
2. **KeyDB (Non-TLS)**: 19861 ops/sec (🟡 good, CV: 2.1%)
3. **Dragonfly (Non-TLS)**: 17051 ops/sec (🟢 excellent, CV: 0.9%)
4. **Valkey (TLS)**: 16486 ops/sec (🟢 excellent, CV: 1.8%)
5. **KeyDB (TLS)**: 16254 ops/sec (🟢 excellent, CV: 1.2%)

### TLS Performance Impact

- **Redis**: +21.5% performance impact with TLS (statistically significant)
  - Non-TLS: 14065 ± 193 ops/sec
  - TLS: 11041 ± 393 ops/sec
- **KeyDB**: +18.2% performance impact with TLS (statistically significant)
  - Non-TLS: 19861 ± 408 ops/sec
  - TLS: 16254 ± 191 ops/sec
- **Dragonfly**: +19.6% performance impact with TLS (statistically significant)
  - Non-TLS: 17051 ± 147 ops/sec
  - TLS: 13712 ± 113 ops/sec
- **Valkey**: +21.5% performance impact with TLS (statistically significant)
  - Non-TLS: 20989 ± 226 ops/sec
  - TLS: 16486 ± 295 ops/sec

### WordPress Performance Estimates

**Best Performer:** Valkey (Non-TLS) - 20989 ops/sec

**Estimated WordPress Capacity:**
- Light pages: ~2099 pages/sec
- Heavy pages: ~420 pages/sec
- Concurrent users: ~700 users (30 ops/user/sec)
- Daily page views: ~181348198 (light pages)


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
