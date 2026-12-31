# Support and verification gaps

This file goes with the records and takes precedence over them on the points named here. Sections 1 to 4 concern records 01 to 04; record 05 cites only this folder, the papers and textbook results that it names. Its open gaps are V17 to V20 in section 5. Record 06 cites this folder, *GR* and record 05; its open gaps are V21 to V23. The reports are kept word for word. They call some statements "recorded" or "on record": results of earlier notes. Most of those notes are in this folder; some aren't. Sections 1 to 4 trace every such reference, as `AGENTS.md` §A.42, item 8 asks. Section 5 gives a plan and an accountable issue for each open gap (§A.46, items 4 and 8).

**Rule for reading.** A statement marked *unsupported* in section 3 isn't established by this folder and mustn't be used as a premise.

## 1. Where the names lead

| Name in the records | File |
|---|---|
| energy-proofs, energy-report, energy-review | [01: A1/PROOFS](01-gravity-energy-speed-cell/A1/PROOFS.md), [A1/REPORT](01-gravity-energy-speed-cell/A1/REPORT.md), [C1/REVIEW-A1](01-gravity-energy-speed-cell/C1/REVIEW-A1.md) |
| speed-proofs T1 to T8, speed-report, speed-review | [01: A4/PROOFS](01-gravity-energy-speed-cell/A4/PROOFS.md), [A4/REPORT](01-gravity-energy-speed-cell/A4/REPORT.md), [C1/REVIEW-A4](01-gravity-energy-speed-cell/C1/REVIEW-A4.md) |
| lean-phase1 | [01: LEAN/REPORT](01-gravity-energy-speed-cell/LEAN/REPORT.md) |
| r2-A, r2-B, r2-C | record 02, folders `A`, `B`, `C` |
| "recorded" in records 03 and 04 on loop and matter counts, constant violations, the slope and −2β/E | 02: C/PROOFS P4; 02: B/PROOFS T1 to T8; 04: A/PROOFS P3 |
| law 1, law P1 | 01: A1/PROOFS P2 and P1; Lean `LA7`, `LA5` |
| `S/PR/merged-safe/…`, `PR/merged-safe/…`, `Main.md:n`, `SM.md:n`, `GR.md:n`, `Substratum.md:n` | `papers/` at `14a17ffcd0384f27a8a16a89123baf3049d00510`; line numbers are those of that commit |
| GEM/G1, W4, R-W4, LIVT, R-SOF, LAW, MUTUAL, DYN (`links.md`), COMMON, ACCESS (U3), O1 to O9 | earlier notes, not in the repository. Sections 2 and 3 say what depends on them |

## 2. Short proofs of statements that findings need

The findings in the right-hand column use these statements. The proofs are elementary and no novelty is claimed.

**S1. Box lemma** (G1 L). Let f be integer-valued on ℤ^d and zero outside a box. ∇_i g(x) = g(x) − g(x−e_i).
(a) Σf = 0 exactly if f = Σ_i∇_i g_i with integer g_i of finite support. (b) Σf = 0 and Σxf = 0 exactly if f = Σ_{i≤j}∇_i∇_j k_ij with integer k_ij of finite support.
*Proof.* Shift the box to exponents ≥ 0 and write f as a polynomial f(z). Dividing by z₁−1 gives f(z) = f(1,z₂,…) + (z₁−1)g₁(z) with integer coefficients and no larger exponents. Repeat with z₂, and so on: f = f(1,…,1) + Σ(z_i−1)g_i. With signs changed this is (a), because f(1,…,1) = Σf. The g_i can be chosen in this way with g_i(1,…,1) = ∂_if(1,…,1) = Σx_if; if these vanish too, apply (a) to each g_i. The converse is summation by parts. ∎

**S2. Bounded registers bound the energy** (G1 T4). Let Σ_ij∇_i∇_jh_ij = e ≥ 0 on ℤ^d with |h_ij| ≤ K. For Q_R = {|x_i| ≤ R}, R ≥ 1: Σ_{Q_R}e ≤ 4d(d+2)·K·(3R)^{d−2}. So e = 0 everywhere for d = 1.
*Proof.* Let ψ be 1 for |x| ≤ R, 0 for |x| ≥ 2R and linear between, and φ(x) = ∏ψ(x_i). Then Σ_{Q_R}e ≤ Σφe ≤ KΣ_ijΣ_x|∇_i∇_jφ|. With Σψ = 3R, Σ|∇ψ| = 2, Σ|∇²ψ| = 4/R the double sum is d(4/R)(3R)^{d−1} + 4d(d−1)(3R)^{d−2} = 4d(d+2)(3R)^{d−2}. For d = 1 let R → ∞. The bound on Σφe needs no sign and also holds for the difference of two such energies; 01: A1/PROOFS P7 uses it. ∎

**S3. A readable centre fixes the energy current** (G1 T2). Let Σ_ij∇_i∇_jh_ij = e on a class of states that the law keeps, with h_ij local. If e = 0 near the surface of a box, then E = Σe and D = Σxe inside are functions of the state in a thin shell.
*Proof.* Multiply by 1 or x_i and sum by parts twice; second differences of an affine function vanish. ∎
So two calm states of the class that agree on a thick enough shell have the same D at successive ticks, hence the same current P = D(t+1) − D(t). If contacts change P, take two such states that differ only in whether a contact happens. Then D isn't a function of the shell. *The existence of these two states in the class is a hypothesis.*

**S4. Independent inside and outside** (W4 P5). If every content of a region B occurs together with one and the same outside content, an energy E_B that equals a function Φ of the outside takes one value only. If all cells are independent, ⟨(E_B−Φ)²⟩ = Var E_B + Var Φ + (difference of the means)² ≥ Var E_B. ∎

**S5. Four equal axes leave one speed at second order** (T2 of the speed notes, O5). Under all signed permutations of four axes the only invariant symmetric rank-two form is a multiple of δ_μν, and the only invariant quadratic form in an antisymmetric F_μν is a multiple of ΣF_μν². With proper rotations only, F∧F is added; for one speed it plays no part.
*Proof.* Reversing one axis changes the sign of every mixed term, and permutations make the remaining coefficients equal. ∎

**S6. Largest neighbour coefficient.** x″ + x = κ·(sum over the 6 neighbours of x′ − 6x′) + 2x′ has 2 − 2cos ω = κΣ_i(2 − 2cos k_i). The right side reaches 12κ. So all waves are stable only for κ ≤ 1/3. ∎

**S7. Distance from the uniform law** (U3). On a finite set X let δ = log|X| − H(p). A one-to-one map permutes the probabilities, so H and δ don't change. ∎

**S8. An energy that depends on the place** (record 04, J1). Let E_w = Σ_x w(x)e(x) with a weight w, as for the energy belonging to a horizon's clock. If one step moves an amount e from x to y and leaves the rest alone, E_w changes by (w(y) − w(x))e. A law that makes such steps alike at all places therefore doesn't keep E_w by itself unless w is constant on connected places. ∎ *Not excluded:* a compensating change in another variable.

| Proof | Used by |
|---|---|
| S1 | 01: A1/PROOFS P3, step 2 (general construction with a readable centre) |
| S2 | 01: A1/PROOFS P2(g), P3, P7; 02: C/PROOFS P5 |
| S3 | 01: A1/PROOFS P3 ("drop Σev kept"), P4 |
| S4 | 01: A1/PROOFS P1, P7 |
| S5 | 02: D/PROOFS T2, T6 |
| S6 | 01: A4/REPORT, table of routes |
| S7 | 02: C/PROOFS P9(c) |
| S8 | 04: REPORT section 5 |

## 3. The other references to earlier notes

**Comparison** means that the record computes or proves the statement itself and mentions the earlier value as a check. **Unsupported** means that the statement stands only in a note outside the repository. The last column says what follows.

| Record, place | Reference | Class | Effect |
|---|---|---|---|
| 01: A2 P1, finding 1 | LIVT P8, σ = ln q | comparison | proved in A2/PROOFS P1 |
| 01: A2 P7, P8, finding 7 | LIVT P5, numbers of the fit | comparison | the model is stated there and computed by `calc.py`; κ is recomputed in A4 |
| 01: REPORT sections 1 and 5; A2/REPORT, table of upper limits and composites; A2/PROOFS P9; C2/REVIEW-A2; `calc.py`, `c2a.py` | LIVD, LV-FINAL: cosmic-ray limits, the 46 events, thresholds, scaling with the mass number, composition | **unsupported** | all numerical limits on σ from cosmic rays, so also "no fit" for protons and nitrogen and the ranges for iron and silicon. "Undetermined" for OI, σ = ln q ≥ 0.69 and the factor between the two wave rules don't need them. *Substratum* states only a conflict at σ = 1 under named assumptions |
| 01: A4 T3, T5 | LIVT P4, P12 | comparison | computed by `k.py` to `k4.py` |
| 01: A4 T7 | LIVT P2, an own bare speed for each species | hypothesis | it is an assumption of the statement on tuning |
| 01: A4, full real-time step | R-SOF P6: the −0.699 is the shift in the normalised wave rule of *SM* §4.1 | **unsupported** | what remains is the value of the formula at 1/ξ² = −1/3. That it describes OI's own rule isn't shown. The report already calls the case of OI open. Its remark that two kinds of averaging differ by a factor of 2.4 (section 4) rests on this reading |
| 01: A4, full real-time step | R-SOF P7: matter doesn't shift light there | **unsupported** | not used by the main result |
| 01: A4, fermions | their real-time limit is singular | **unsupported** | a caution only |
| 01: A4, table of routes | "10⁻³ between quarks and leptons", "power above 1.2" | **unsupported** | estimates; the verdicts don't use them |
| 01: REPORT sections 4 and 5, A4 | a limit of about 10⁻²¹ between quarks and leptons | **unsupported** | no source is given. The comparison with 5·10⁻¹⁵ stands: its source is in *SM* §4.1 |
| 01: A4/CLASHES | rows 1 to 5 and 7 to 9, and the paragraph on minimality | **unsupported** | an index of earlier statements. No report uses it. The review C1/REVIEW-A4 also corrects rows 3, 4 and the minimality claim |
| 01: A4/CLASHES | rows 6 and 10 | elementary; published (Bell) | – |
| 01: A1 P3, modulo version | G1 T2(e) | **unsupported** | not used in the report |
| 01: A1/REPORT | G1 T3, wave kinematics gives one speed | **unsupported** | names what would be missing; claims nothing for OI |
| 01: A3 T6; `graph.py`, rule c4 | R-W4, W4 | comparison; textbook statement | own proof there, except for the last remark (without exchange, a symmetric conserved tensor exists for each species alone), which is only asserted; c4 belongs to the combined graph and to no paper |
| 01: A1/PROOFS, "Records used" | G1 T1, R-G1, R-W4 §6 | comparison | A1/PROOFS and S1 to S4 prove what is used |
| 01: A2/REPORT finding 7; A2/PROOFS P7 | LIVT/FINAL §2, gaps of 11 to 21 powers of ten; LIVT §4, equal couplings don't relate gauge and matter fields | **unsupported** | the upper end of the gap uses the limit of about 10⁻²¹ below. The finding that the cell size doesn't repair the speeds doesn't need either |
| 01: A4 T1 and the table of conditions | SPEED/FINAL §4, FLD4 (`protected_iff`) | comparison | `protected_iff` is proved in this record's Lean files. The form of the breaking term is an explanation |
| 01: A4/REPORT, open points; C1/REVIEW-A4 | values on record for the self-interaction at ratio 2; "the record's −0.0037" | **unsupported** | no finding uses them; the critic computed its own value |
| 02: B T1 | LAW P3″, MUTUAL | comparison | T1 proves the general case |
| 02: B T1, converse | MUTUAL F5 | **unsupported** | not used: the tables rest on the direction that T1 proves |
| 02: B T1 | "charge of links alone"; covariance of a discrete rule alone doesn't give a kept constraint | **unsupported** | remarks on scope |
| 02: B T6 | violations can radiate away on an infinite net (law 1) | in this folder | 01: C1/REVIEW-A1, point 2, and C1/`a1.py` |
| 02: A P6, P8 | remarks from `links.md` §3 and COMMON §1 | **unsupported** | side remarks |
| 02: D T3 | LAW P6, P8: two independent strengths | hypothesis | they are inputs of the calculation |
| 02: REPORT section 3, correction to the plan | records of 23 and 24 December on late symmetry breaking | **unsupported** | a statement on earlier work; no finding uses it |
| 02: B, signed exchanges | "recorded as open" | **unsupported** | a remark on scope |
| 02: A P8; C P9 and the tables in C/REPORT | DYN T4, COMMON §2, the adding and rounded laws, "half-known start" | **unsupported** | "Limits on knowledge" stays without an origin in record 02, and that verdict doesn't need these notes. That they *hold* for half-known starts isn't shown here |
| 02: D T5, "use" | O4: a term without a power of M | argued there | already marked as argued |
| 02: D T7 | O3, O5: method and value −0.00585 | comparison | recomputed by `ring.py` and by the critic's `f.py` |
| 02: D, F and REPORT section 3 | "weak-coupling window N ≲ 10", hence "about 10⁻⁵" | **unsupported** | see below |
| 02: REPORT, control "tuned law split by every change of coupling" | speed notes | **unsupported** | a control row, not a candidate |
| 02: D | O6, O7: a partner of spin ½ needs a supercharge | **unsupported** | a route that wasn't opened |
| 03: D/REPORT | "no net electric charge" | in this folder | 02: A/PROOFS; narrowed by record 03 |

**Candidate 1 without the window.** The verdict "not passed" doesn't need the number 10⁻⁵. `ring.py` gives a remainder of 0.0059·g₄²/N² in the squared speed, so half of that in the speed, for a ring of N places, in a one-loop model with a scalar. With g₄² = 4π/50 the speed difference stays below 5·10⁻¹⁵ only for N above about 4·10⁵. At lowest order the coupling before the ring closes is then N/50, about 10⁴. No calculation here covers such a coupling. So the candidate isn't shown to pass, and the class isn't excluded.

**Published results.** Some steps use published theorems: max-flow min-cut, Birkhoff's theorem, the thin-shell condition, the area law, the Gilbert–Varshamov bound, Bell's theorem, arXiv:1409.2509 and arXiv:1704.05071. The records mark them as published and don't prove them again. They were taken from memory or from earlier reading, without a new search. The cosmic-ray figures in record 01 stand only in earlier notes and weren't checked against the original data.

## 4. References to commits, pull requests and files left out

| Reference | Class |
|---|---|
| Papers at `14a17ffcd0384f27a8a16a89123baf3049d00510` | on `main` |
| Commit `9aec1bdbb66de585bcd427f184ddf5a0ce156d2c` in the index | provenance: it says which version was reviewed |
| #2058 and `review/gr-repair` | provenance: the review concerns that pull request. No finding of the records uses it |
| #2054, #1067, #1068, #2030 | provenance: they name responsibility |
| Hashes in the `SEAL` files for files that were left out | provenance: they show when rules and expectations were fixed. That this happened before the start rests on these files' own statement |
| "PACK" and `BRIEF.md` | provenance: the working copies and instructions; the papers and the notes of section 1 are the content used |
| "Codex" in the reports | provenance: statements on exposure. No finding uses that work |
| Statements marked *record* in `plans/`; working paths such as `S/PHA` in the reader's notes | provenance: background of the plans and of the readings, not supported here. No finding rests on a plan; where a report treats the same point, the report counts |

## 5. Verification gaps and plans

No plan authorizes work. A gap may stay open.

| # | Gap | Evidence now | Missing | What would close it | Issue |
|---|---|---|---|---|---|
| V1 | All records: no confirmation from outside one AI family | critics and readers of the same family; Lean for parts | an outside specialist | an external review, or its absence stated wherever a result is used | #2054 |
| V2 | J1, at first and second order | assumption; consistent in a finite model with the first law put in | a local OI law that has it, or a proof that none does | a separately authorized investigation | #1068 |
| V3 | H-slope, locality and a smooth entropy below one mode, together with J1 | not tested | a model with all conditions | the same | #1068 |
| V4 | Sign of the energy at small scale near the horizon | argued | a calculation in the frame of the network | a paper calculation with review | #1068 |
| V5 | Silence of flux loops at large size; the reach of "no local law on a closed surface" | computed on small boxes; extrapolated | a proof, or a larger exact count | either, with review | #1068 |
| V6 | σ: which variable it counts; ranges and the iron limit of 0.8 to 1.2 | computed from cosmic-ray limits that stand only in earlier notes; the iron limit by one critic only | a choice of variable by OI; a second calculation; the original data | a recalculation, or withdrawal of the limit | #1068 |
| V7 | How the papers' lines were read into the dependency graph (record 01, A3) | one author, one critic; the Lean file checks the table only | the blind second entry that was planned | a second entry and a comparison | #1067 |
| V8 | General construction with a readable centre and unequal speeds (01: A1 P3) | proof on paper, read by the critic, examples computed; S1 proved here | an independent derivation | a second derivation or a Lean proof | #2030 |
| V9 | Shifts of speed: leading order only, model averages, fermions computed only | formula proved for scalars; three calculations agree | OI's own averaging rule; higher order; the statement on *SM* §4.1's rule | a joint law of matter and links, then the calculation | #2030 |
| V10 | Candidate 1: remainder for finite rings, and the gap for equal energy per wave | one-loop scalar model; the critic's own results, unreviewed | a second calculation; the coupling range | a review; needed only if the candidate is taken up again | #2030 |
| V11 | Whether the largest constrained classes can limit knowledge | separate examples | a proof or a counterexample | either; no search is authorized | #2054 |
| V12 | Entropy of matter contents against what *GR* needs (02: REPORT 2.4, last paragraph) | arithmetic checked; otherwise unreviewed | a review | record 03 treats the question with its own critic; the paragraph isn't needed there | #1068 |
| V13 | The ring rule that heals every neutral start (record 03) | proof on paper, two programs, steps in Lean | the whole proof in Lean, or a further reader | either | #2054 |
| V14 | *Substratum* §§1, 5.1, 5.3, at the version read for these records: circular on their natural reading | found by a critic, passages read by the coordinator; the text now names the metric, the first law and G as supplied inputs | an independent derivation of the covariant field equations | wording: closed by that text; derivation: open (G3) | #1067 |
| V15 | The statements marked unsupported in section 3 | none on `main` | their proofs or sources | landing and reviewing them, or leaving them unused | #2030 for speeds and *CLASHES*, #2054 for the rest |
| V16 | Return step at the horizon and the embedded observer; how the cut is read; what carries the horizon's energy in the lattice (record 04, sections 2 to 4) | argued, or shown in small models only | a calculation, and a statement by OI on the cut and the carrier | a paper calculation with review, or the condition stated wherever the calibration is used | #1068 |
| V17 | Which weight on the hidden states is the physical one (record 05, D3) | proved: one law can keep weights of every temperature; *GR* leaves the choice open | a reason from OI, or from a gravitational constraint, that picks the thermal weight | a separately authorized investigation; it touches *Main* | #1068 |
| V18 | The weaker energy clause: total hidden entropy changes by β₀ per unit of exchanged energy (record 05, D1) | proved to suffice for ħ; one model with equilibrium | a local OI law that meets it, or a proof that none does | the same; it belongs with V2 | #1068 |
| V19 | One ratio of energy to frequency for matter at every horizon, and the energy and slope conditions at black holes and rotating horizons (record 05, D2, D5) | assumed; the consequences are proved | an argument from OI | a paper study with review, or the condition stated wherever it is used | #1068 |
| V20 | A count that depends on the horizon's area alone, not on its shape (record 05, D6) | the literal link count fails, computed exactly at first order | a statement by OI of what is counted | a paper study with review | #1068 |
| V21 | One ratio of energy to frequency for the horizon probe and for laboratory matter (record 06, B) | assumed at one place in *GR*, not in its lists | an argument from OI, or the condition in every list | a paper study with review, together with V19 | #1068 |
| V22 | The same hidden weights on both sides of "the same transitions" (record 06, A) | proved: a uniform fixed weight and the shell can't both hold at one transition; a fixed weight with the right odds repairs it | a reason why the weight that defines the emergent description has these odds | a separately authorized investigation, together with V17; it touches *Main* | #1068 |
| V23 | The thermal slope at zero frequency for a lattice theory at fixed surface gravity (record 06, F) | *GR* gives a bound on the temperature shift and also calls the slope exact; the text doesn't decide | a calculation of the shift at zero frequency | a paper calculation with review, or the bound stated wherever the slope is used | #1068 |
