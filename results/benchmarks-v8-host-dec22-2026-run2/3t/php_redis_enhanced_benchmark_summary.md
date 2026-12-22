# Enhanced WordPress Redis Benchmark Results (with TLS)

**Generated:** 2026-12-22 07:08:13
**PHP Version:** 8.4.29
**Thread Variant:** 3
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
| Redis | Non-TLS | 13990 | ±225 | 1.6% | 🟢 excellent | 0.071 | ±0.001 | 13711 | 14269 | 5 |
| Redis | TLS | 11542 | ±337 | 2.9% | 🟡 good | 0.086 | ±0.002 | 11124 | 11960 | 5 |
| KeyDB | Non-TLS | 20435 | ±175 | 0.9% | 🟢 excellent | 0.048 | ±0.000 | 20217 | 20652 | 5 |
| KeyDB | TLS | 16696 | ±225 | 1.4% | 🟢 excellent | 0.059 | ±0.001 | 16416 | 16976 | 5 |
| Dragonfly | Non-TLS | 16152 | ±181 | 1.1% | 🟢 excellent | 0.061 | ±0.001 | 15927 | 16377 | 5 |
| Dragonfly | TLS | 13234 | ±85 | 0.6% | 🟢 excellent | 0.075 | ±0.000 | 13129 | 13339 | 5 |
| Valkey | Non-TLS | 22003 | ±411 | 1.9% | 🟢 excellent | 0.045 | ±0.001 | 21493 | 22514 | 5 |
| Valkey | TLS | 16234 | ±187 | 1.2% | 🟢 excellent | 0.061 | ±0.001 | 16003 | 16466 | 5 |

## Statistical Insights

### Measurement Reliability

- **Total measurements:** 8
- **Reliable measurements:** 8/8 (100.0%)

### Performance Rankings (Reliable Measurements Only)

1. **Valkey (Non-TLS)**: 22003 ops/sec (🟢 excellent, CV: 1.9%)
2. **KeyDB (Non-TLS)**: 20435 ops/sec (🟢 excellent, CV: 0.9%)
3. **KeyDB (TLS)**: 16696 ops/sec (🟢 excellent, CV: 1.4%)
4. **Valkey (TLS)**: 16234 ops/sec (🟢 excellent, CV: 1.2%)
5. **Dragonfly (Non-TLS)**: 16152 ops/sec (🟢 excellent, CV: 1.1%)

### TLS Performance Impact

- **Redis**: +17.5% performance impact with TLS (statistically significant)
  - Non-TLS: 13990 ± 225 ops/sec
  - TLS: 11542 ± 337 ops/sec
- **KeyDB**: +18.3% performance impact with TLS (statistically significant)
  - Non-TLS: 20435 ± 175 ops/sec
  - TLS: 16696 ± 225 ops/sec
- **Dragonfly**: +18.1% performance impact with TLS (statistically significant)
  - Non-TLS: 16152 ± 181 ops/sec
  - TLS: 13234 ± 85 ops/sec
- **Valkey**: +26.2% performance impact with TLS (statistically significant)
  - Non-TLS: 22003 ± 411 ops/sec
  - TLS: 16234 ± 187 ops/sec

### WordPress Performance Estimates

**Best Performer:** Valkey (Non-TLS) - 22003 ops/sec

**Estimated WordPress Capacity:**
- Light pages: ~2200 pages/sec
- Heavy pages: ~440 pages/sec
- Concurrent users: ~733 users (30 ops/user/sec)
- Daily page views: ~190107794 (light pages)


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
