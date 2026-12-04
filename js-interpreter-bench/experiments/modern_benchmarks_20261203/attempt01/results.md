# Modern Benchmark Hold-Out Evaluation: AWFY + JetStream 2.2 (WTB & Modern ES6+)

- **Date**: 2026-12-03
- **Machine**: Intel Core i9-14900 (x86-64, pinned to CPU 2 via `taskset -c 2`)
- **Protocol**: Fast single-run exploratory trial on default binaries (`A` = upstream QuickJS `m48`, `COMPACT_SINGLE_IC` = frozen 16 B tagged single-slot `SINGLE16_v3` `m16`, `V8_ON` = `d8 --jitless`). All benchmarks passed official `verifyResult()` / `validate()` checks.
- **Sources**:
  - **AWFY**: `smarr/are-we-fast-yet` (`implementations/JavaScript`), official `rebench.conf` inner iterations, 14/14 passed (`awfy_results.json`).
  - **JetStream 2.2**: `WebKit/JetStream` (`JetStream2.2` branch), 26/28 pure-JS CLI items passed (`jetstream2_results.json`); 2 skipped (`Basic`: error on `A` at `ARES-6/Basic/benchmark.js:42`; `OfflineAssembler`: >90s timeout on `A`).

---

## Overall Summary (40 Unseen Modern Benchmarks)

| Suite | Passed | `A` GM (ms) | `COMPACT_SINGLE_IC` GM (ms) | `IC vs A` | `V8_ON --jitless` GM (ms) | Faster vs `A` | Beats `V8_ON` |
|---|---:|---:|---:|---:|---:|---:|---:|
| **AWFY** (ES6 `class`) | 14 / 14 | 1083.72 | **975.60** | **−9.98%** | 684.57 | **13 / 14** | 0 / 14 |
| **JetStream 2.2 — WTB** (Web Tooling) | 9 / 9 | 713.06 | **676.90** | **−5.07%** | 245.16 | **7 / 9** | 0 / 9 |
| **JetStream 2.2 — Modern ES6+** | 17 / 19 | 135.09 | **129.82** | **−3.90%** | 86.20 | **13 / 17** | **4 / 17** |
| **JetStream 2.2 — All Passed** | 26 / 28 | 240.28 | **229.93** | **−4.31%** | 123.78 | **20 / 26** | **4 / 26** |
| **Combined 40-Item Hold-Out GM** | **40 / 42** | — | — | **−6.33%** | — | **33 / 40** | **4 / 40** |

---

## 1. Are We Fast Yet (AWFY — 14/14 Passed)

Sorted by `COMPACT_SINGLE_IC vs A` speedup (lower ms is better):

| Benchmark | `A` (ms) | `COMPACT_SINGLE_IC` (ms) | `IC vs A` | `V8_ON --jitless` (ms) |
|---|---:|---:|---:|---:|
| Richards | 3453.26 | 2703.99 | **−21.70%** | 2128.31 |
| DeltaBlue | 466.81 | 386.40 | **−17.22%** | 256.86 |
| Json | 852.46 | 721.44 | **−15.37%** | 469.52 |
| List | 1063.53 | 904.00 | **−15.00%** | 502.71 |
| Havlak | 2872.13 | 2496.31 | **−13.08%** | 1219.70 |
| Towers | 1142.13 | 1009.29 | **−11.63%** | 830.61 |
| Queens | 745.74 | 670.05 | **−10.15%** | 565.33 |
| CD | 1848.42 | 1667.92 | **−9.77%** | 1023.26 |
| Bounce | 954.74 | 869.27 | **−8.95%** | 756.15 |
| Permute | 1118.12 | 1025.70 | **−8.27%** | 829.54 |
| Storage | 1342.10 | 1264.40 | **−5.79%** | 511.44 |
| NBody | 742.39 | 736.11 | −0.85% | 678.39 |
| Mandelbrot | 466.77 | 466.33 | −0.09% | 398.58 |
| Sieve | 939.42 | 953.07 | +1.45% | 756.75 |
| **14-Item GM** | **1083.72** | **975.60** | **−9.98%** | **684.57** |

---

## 2. JetStream 2.2 — V8 Web Tooling Benchmark (WTB, 9/9 Passed, `iters=1`)

| Benchmark | `A` (ms) | `COMPACT_SINGLE_IC` (ms) | `IC vs A` | `V8_ON --jitless` (ms) | Notes |
|---|---:|---:|---:|---:|---|
| babylon-wtb | 727.58 | 598.58 | **−17.73%** | 365.44 | Heavy AST/OOP parser |
| espree-wtb | 1433.95 | 1304.40 | **−9.03%** | 511.26 | ESLint JS parser |
| acorn-wtb | 1074.59 | 978.22 | **−8.97%** | 497.91 | Pure JS parsing (no lodash regex spike) |
| lebab-wtb | 415.76 | 393.49 | **−5.36%** | 205.02 | ES5→ES6 AST transform |
| uglify-js-wtb | 515.42 | 498.31 | **−3.32%** | 244.87 | Minifier/AST |
| jshint-wtb | 340.81 | 332.84 | **−2.34%** | 156.71 | Static linter |
| coffeescript-wtb | 7771.62 | 7676.33 | −1.23% | 161.97 | Dominated by `libregexp.c` (QJS 7.7s vs V8 162ms) |
| chai-wtb | 192.33 | 195.23 | +1.50% | 126.74 | Assertion lib / proxy-heavy |
| prepack-wtb | 389.39 | 399.40 | +2.57% | 212.92 | Partial evaluator (short 1-iter cold run) |
| **9-Item GM** | **713.06** | **676.90** | **−5.07%** | **245.16** | **7/9 faster** |

---

## 3. JetStream 2.2 — Modern ES6+ Apps & Algorithms (17/19 Passed)

| Benchmark | `iters` | `A` (ms) | `COMPACT_SINGLE_IC` (ms) | `IC vs A` | `V8_ON --jitless` (ms) | vs `V8_ON` |
|---|---:|---:|---:|---:|---:|---|
| cdjs | 2 | 299.30 | 232.57 | **−22.30%** | 152.30 | |
| hash-map | 3 | 235.19 | 198.64 | **−15.54%** | 141.74 | |
| Box2D | 2 | 103.85 | 92.99 | **−10.46%** | 75.77 | |
| Babylon | 2 | 58.69 | 53.39 | **−9.03%** | 30.75 | |
| json-parse-inspector | 2 | 58.01 | 54.81 | **−5.52%** | 20.08 | |
| float-mm.c | 2 | 18801.53 | 18336.65 | **−2.47%** | 19298.79 | ⚡ **−4.99% faster than V8** |
| Air | 2 | 38.20 | 37.60 | −1.58% | 18.42 | |
| UniPoker | 2 | 82.41 | 81.38 | −1.25% | 52.34 | |
| gaussian-blur | 2 | 342.63 | 340.41 | −0.65% | 278.16 | |
| stanford-crypto-sha256 | 2 | 76.31 | 75.81 | −0.65% | 116.64 | ⚡ **−35.00% faster than V8** |
| stanford-crypto-pbkdf2 | 2 | 70.26 | 69.91 | −0.50% | 109.72 | ⚡ **−36.29% faster than V8** |
| json-stringify-inspector | 2 | 58.90 | 58.70 | −0.35% | 11.45 | |
| ML | 2 | 787.31 | 784.71 | −0.33% | 601.03 | |
| stanford-crypto-aes | 2 | 82.36 | 82.45 | +0.10% | 142.66 | ⚡ **−42.21% faster than V8** |
| first-inspector-code-load | 2 | 73.43 | 73.55 | +0.16% | 21.83 | |
| ai-astar | 2 | 63.80 | 65.32 | +2.38% | 39.08 | |
| FlightPlanner | 2 | 34.33 | 36.39 | +6.00% | 14.31 | |
| **17-Item GM** | — | **135.09** | **129.82** | **−3.90%** | **86.20** | **13/17 faster, 4 beat V8** |

**Skipped (2 items)**:
- `Basic`: standalone driver error on `A` at `ARES-6/Basic/benchmark.js:42`.
- `OfflineAssembler`: timed out (>90s) on `A` (likely `libregexp.c`-heavy parser).
