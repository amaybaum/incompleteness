# LEAN: formal checks for A1–A4
Lean 4.33.0 core, no Mathlib. No `sorry`, `axiom`, `native_decide`, `unsafe`. Axioms: at most `propext`, `Classical.choice`, `Quot.sound`. All files end with exit 0. "Full" = the mathematical sentence of the report is covered. It never means that OI or nature obeys the hypotheses. Same AI family as the authors.

## Answer
- **A1:** the reading statements hold exactly. Energy and centre of A1's control law are functions of the shell at one tick; the constraint is kept at all later ticks. The price is also exact: bounded link contents allow no positive energy density in large cubes (n·e₀ ≤ 6F).
- **A4:** in the formula "shift = k·Σ aᵢCᵢ", unequal couplings neither imply nor exclude equal speeds. What decides is k and the charge factors. The formula is an input.
- **A2:** the records price holds in its counting form. "Small σ needs biased cells" is refuted for every number of cells.
- **A3:** the loop G → ħ → G is the identity. The link count cannot feed the local argument; seven directions with sign changes suffice for the proof.

## New files
| Theorem | Hypotheses | Physical content | Does not say | Supports |
|---|---|---|---|---|
| **LA1** `flux`, `surface_reads` | finite net; site energy = net outflow | energy in any region = flux through its surface | that OI has this constraint | A1 F1(a), P1: full |
| `link_bound`, `volume_bound`, `cube_limit` | also contents ≤ F; at least e₀ per site | energy ≤ F × crossing links; n·e₀ ≤ 6F for a cube of side n. Its two counts are hypotheses, checked for n = 2, where the bound is attained | anything with a background subtracted | A1 F1 price: full; critic C1's density point: full for F1 |
| `centre_not_read` | flux constraint only | same surface, same energy ≥ 0, another centre | that no other constraint shows it | A1: why F2 needs more: example |
| `moments_read`, `enB_eq` | A1's second-order constraint, any finite region | total energy and both centre components are read on the shell at one time | that starts obey it | A1 F2, P2(c): full. `second_moment_not_read`: x² fails |
| `moment_bound` | contents ≤ F | weighted energy ≤ F × shell weights | the value 180·K·R | A1 F7 input: part |
| **LA5** `swap_kept`, `swap_bound`, `swap_invol`, `react_kept`, `react_invol`, `run_kept` | finite net, no self-links; contents change species at equal energy | explicit reversible, bounded law that keeps the constraint: the "possible" example | free motion: `blocked` shows full links stop matter; `no_correction` is the failing mutant | A1 F1(d): full |
| **LA7** `law1_forever` | constraint at two successive ticks | law 1 keeps it for ever, with any contacts | boundedness and one-to-one (text, P2(b), (d)–(g)) | A1 F2(d): full for the constraint |
| `fronts`, `fronts_start` | corner relations hold now | flat fronts keep them each tick | F3 step 2 (decomposition), step 3 | A1 F3: part |
| `not_entered` | one-to-one; the *class* finite and kept | no outside state enters | open space: infinite classes can be entered (`infinite_class`); nor maps that aren't one-to-one (`many_to_one`) | A1 F6: full, weaker hypothesis than A1.lean |
| `fluctuation`, `no_hot_medium`, `no_density` | bound 180·K·R taken as input | volume-law fluctuations need v·R ≤ 4050K²; density e₀ needs e₀R² ≤ 22.5K | that the input holds | A1 F7 and critic C1: arithmetic only |
| **LA4** `protected_iff`, `ordered`, `no_kin` | shift formula; n forces | k = 0: equal always. k ≠ 0: equal for all couplings iff equal charge factors; ordered factors: never for positive couplings | that k ≠ 0 for OI | A4 T6(a),(b): full, given the formula |
| `compatible`, `equal_not_enough` | same | unequal couplings with equal shifts exist (Q, u, L at 3:10:18, tuned); equal couplings with unequal shifts exist | that nature sits there | A4 answer: full in the model |
| `obstruction` | a combination ≥ 0, one entry > 0 | no positive couplings equalise all species | the converse (Stiemke) | A4 T6(c): necessity half |
| `four_way`; `cubic_only` | form with one coefficient per axis; time–space exchange | the breaking part vanishes; without the exchange it need not | forms with mixed terms | A4 T2: diagonal case |
| `tuned_unique`; `slope_one` | slope below 1 | at most one bare number per species | existence | A4 T7: uniqueness half |
| **LA2** `price`, `price_event`, `price_run`, `attained`, `no_price` | uniform on an allowed set of weight ≥ 1/K; one-to-one dynamics | at least qᴺ/K boundary states remain | non-uniform laws; Shannon form | A2 F2: counting form |
| `sigma_bound` | Nℓ ≤ S+R | with R ≤ S: σ ≥ ½ ln q | that R ≤ S | A2 F2: arithmetic |
| `not_biased` | N ≥ 1 | entropy ln 2/N per cell, every cell balanced | that a law of nature has such a constraint | A2 F1 counterexample: full |
| **LA3** `loop_identity`, `selects_nothing`, `one_relation`, `input_breaks`, `real_loop` | positive numbers | the loop gives back every G; one independent input fixes it; a contracting loop could select | which route the papers take | A3 F3, T2(b): full |
| `exchange_needs_c`; `no_exchange`, `three_species` | energy flow c²P; two species exchange | equal speeds. Three species in one collision escape these two laws (C2's point) | that the speed equals gravity's | A3 F7: algebra of the two-species step |
| `cell_close`; `cell_far` | K·y ≤ ½ | cell size within 4K of the calibrated one | existence | A3 T7: first half |
| **LA6** `link_count_fails`; `isotropic_ok`, `metric_ok` | h(n)R_kk = T_kk for all null k, h the link count | only matter ∝ metric survives | averages or weighted counts | A3 F6 (T5): full, new proof without analyticity; A2 F6 |

## Replayed files of the authors
- **A1.lean:** agrees with the report. `constraint_kept` is one step, `never_entered` assumes a finite order. LA7 closes both gaps. "One-to-one" and "bounded" for law 1 are not in Lean.
- **A4.lean:** agrees. Only final algebra. The sign of κ is Lean-checked *given* T3's formula and T_t > 0. `carrier_neg` is about the integrand at one point.
- **Graph.lean:** the edge lists equal graph.csv (own comparison: 67, 71, 86 edges). All six theorems say what the report says about the table. Three limits:
  1. "Combined" leaves out the size edges. With **all** edges in, no two nodes cut every loop; three do, for example EFE, G, EPSRATIO *(computed)*.
  2. The cut EFE + ħ also works *(computed)*; Lean covers EFE + G.
  3. `papers_no_loop` depends on filing Substratum.md:369 and 391 outside "papers". With those edges included there is a loop *(computed)*. Critic C2 disputes the filing and the direction of one edge. Lean cannot decide that.

## Not formalised
A1 P2(b), (d)–(g), P3 steps 2 and 3, P7's bound 180·K·R. A2 P3, P4, P7. A3 T1, T3, T4, T8. A4 T1, T3, T5, and T7's existence. A3's request 4 (blind re-entry of the table) was not done: I had seen the table.

## Replay (CPU seconds; sha256 in ledger.txt)
| File | s | File | s |
|---|---|---|---|
| LA1_SurfaceReads | 5.1 | LA6_LinkCount | 6.4 |
| LA2_RecordsPrice | 0.6 | LA7_KeptClasses | 2.24 |
| LA3_LoopMaps | 1.76 | A1.lean | 0.7 |
| LA4_SpeedVerdict | 3.0 | A4.lean | 2.6 |
| LA5_BoundedSwap | 1.5 | Graph.lean | 2.2 |

Outputs: `LA*.out`; table comparison: `cmp.py`. No closed material seen.
