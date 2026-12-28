# Evidence index

Paths are inside `evidence/`. Lean files are in `lean/`; their clean-run logs are in `lean/logs/`. In the first column, a number is a theorem in section 4 of `REPORT.md`, and a letter is a stream in section 3. `L1/REVIEW-L2.md`, `L2/REVIEW-L1.md`, `R1` to `R11` are the statement reviews.

| Claim in the report | Source | Outside check | Lean |
|---|---|---|---|
| 4.1 whole numbers | B, D1 | K2, C1, L1/REVIEW-L2 | Theorem1, Theorem1Time |
| 4.1 cells with q values | D13, L2/REPORT4 | K1/REPORT-D13, K2/CHECK-D13, R6 | Theorem1Mod (Core, Wraps, Torus), Theorem1AnyWindow |
| 4.1 any function of the neighbours' sum | D13/PROOFS sections 2 to 4 | K1/REPORT-D13, K2/CHECK-D13 | none |
| 4.2 no smooth motion between ticks | D7, C2 | K1/REPORT-D7 | GravityNoFlow |
| 4.3 whole numbers only shift | D11, C6 | K2/REPORT-D11, K2/CHECK-C6 | GravityWholeWaves (special case) |
| 4.4 price of area | A, D | K2/REPORT, reviews | GravityPriceGap |
| 4.5 direction spread | D | K1/REPORT, reviews | GravityPatternCount |
| 4.6 exact boosts | E, N | reviews | GravityBoostForm |
| 4.7 reach | E | K1, reviews | GravityReach (simplest case) |
| 4.8 exact chain | L1 | reviews | GravityExactChain |
| 4.9 rounding as noise | D14, C9, C11 | K1/REPORT-D14 | GravityWhiteResidues |
| 4.10 exact source | C10 | K1/REPORT-C10, R5 | GravityExactSource |
| 4.11 six numbers per cell | K2/REPORT-D18 | C13, R8 | GravitySixNumbers |
| 4.12 basic rule modulo q | C10, D21 | R10 | GravityBasicRule |
| 4.13 basic rule forgets; one tick | D21, K1/REPORT-D21, L2/REPORT6 | K1/REPORT-D21, K2/REPORT-D21, K2/REPORT-D22, R11 | BasicRuleForgets (core) |
| 4.13 special starts | D22 | K1/REPORT-D22, K2/REPORT-D22 (these correct D22/REPORT) | none |
| 4.1 basic rule | D13 (finite groups), D21, L2/REPORT5 | K1, K2 (D13), R10 | Theorem1Basic |
| A first law | A, D3, D4 | K2/REPORT, REPORT-D3, K1/REPORT-D4 | GravityPriceGap |
| B heating, better energy | B, D5, D9, D14 | K1, K2, C4, C9, C11 | none |
| B other rules | D18 | K2/REPORT-D18, C13 | GravitySixNumbers |
| C speed theorems | C, D8, D10 | K1, K2, C5 | GravityWholeSpeed |
| C gravity forces one speed | D20 | K1/REPORT-D20 | none |
| D horizons | D, D3 | K1, K2 | GravityPatternCount |
| E action, noise | E, D6 | K1, K2, C3 | none |
| N our own obstacles | N, D1, D7 | K1/REPORT-N, REPORT-D7, reviews | GravityDiscreteCommute |
| N example in two dimensions | D12 | K1/REPORT-D12, C7, C8 | none |
| N tensor waves, matter that feels | D15, C10, D19 | K2/REPORT-D15, K1/REPORT-C10, K2/REPORT-D19 | GravityTensorRule |
| N hidden heat noise | D17, C12 | K2/REPORT-D17 | none |
| Known roads | D16 | R7 (from memory) | none |
| Whole report | REPORT.md of this folder | K2/REPORT-SYNTHESIS, FR/REPORT, FR/REPORT2 | |
