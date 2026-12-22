# Enhanced WordPress Redis Benchmark Results (with TLS)

**Generated:** 2026-12-22 07:07:39
**PHP Version:** 8.4.29
**Thread Variant:** 1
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
| Redis | Non-TLS | 25771 | ±370 | 1.4% | 🟢 excellent | 0.038 | ±0.001 | 25311 | 26231 | 5 |
| Redis | TLS | 20257 | ±400 | 2.0% | 🟢 excellent | 0.049 | ±0.001 | 19760 | 20754 | 5 |
| KeyDB | Non-TLS | 23698 | ±464 | 2.0% | 🟢 excellent | 0.042 | ±0.001 | 23122 | 24273 | 5 |
| KeyDB | TLS | 19202 | ±249 | 1.3% | 🟢 excellent | 0.052 | ±0.001 | 18893 | 19512 | 5 |
| Dragonfly | Non-TLS | 25853 | ±665 | 2.6% | 🟡 good | 0.038 | ±0.001 | 25027 | 26679 | 5 |
| Dragonfly | TLS | 20107 | ±1120 | 5.6% | 🟠 fair | 0.049 | ±0.003 | 18716 | 21498 | 5 |
| Valkey | Non-TLS | 25803 | ±645 | 2.5% | 🟡 good | 0.038 | ±0.001 | 25002 | 26604 | 5 |
| Valkey | TLS | 19446 | ±535 | 2.7% | 🟡 good | 0.051 | ±0.001 | 18782 | 20110 | 5 |

## Statistical Insights

### Measurement Reliability

- **Total measurements:** 8
- **Reliable measurements:** 8/8 (100.0%)

### Performance Rankings (Reliable Measurements Only)

1. **Dragonfly (Non-TLS)**: 25853 ops/sec (🟡 good, CV: 2.6%)
2. **Valkey (Non-TLS)**: 25803 ops/sec (🟡 good, CV: 2.5%)
3. **Redis (Non-TLS)**: 25771 ops/sec (🟢 excellent, CV: 1.4%)
4. **KeyDB (Non-TLS)**: 23698 ops/sec (🟢 excellent, CV: 2.0%)
5. **Redis (TLS)**: 20257 ops/sec (🟢 excellent, CV: 2.0%)

### TLS Performance Impact

- **Redis**: +21.4% performance impact with TLS (statistically significant)
  - Non-TLS: 25771 ± 370 ops/sec
  - TLS: 20257 ± 400 ops/sec
- **KeyDB**: +19.0% performance impact with TLS (statistically significant)
  - Non-TLS: 23698 ± 464 ops/sec
  - TLS: 19202 ± 249 ops/sec
- **Dragonfly**: +22.2% performance impact with TLS (statistically significant)
  - Non-TLS: 25853 ± 665 ops/sec
  - TLS: 20107 ± 1120 ops/sec
- **Valkey**: +24.6% performance impact with TLS (statistically significant)
  - Non-TLS: 25803 ± 645 ops/sec
  - TLS: 19446 ± 535 ops/sec

### WordPress Performance Estimates

**Best Performer:** Dragonfly (Non-TLS) - 25853 ops/sec

**Estimated WordPress Capacity:**
- Light pages: ~2585 pages/sec
- Heavy pages: ~517 pages/sec
- Concurrent users: ~862 users (30 ops/user/sec)
- Daily page views: ~223367413 (light pages)


## Raw Data Analysis

Raw iteration data is available for detailed analysis.
Files generated:
- Individual iteration charts showing consistency
- Coefficient of variation analysis
- Statistical confidence intervals


## Recommendations

1. **Database Selection:** Dragonfly shows the best performance for WordPress workloads
3. **Production Deployment:** Use these results as baseline for capacity planning
4. **Monitoring:** Implement performance monitoring to validate production results
