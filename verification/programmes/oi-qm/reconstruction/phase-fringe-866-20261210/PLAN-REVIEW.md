# Independent plan review: PHASE-FRINGE-1 (`kinematics-phase.md`)

Reviewer: independent non-author plan reviewer, read-only. Sources read at `origin/main` `38e8460358ac91c4408cd7b5dde82321aad001bb` (the plan's stated snapshot), plus GitHub reads (GET only) of #914 c.7456570405, #914 c.7452910415, #1169 (A1 retirement receipt c.7270129153), #866, #1217 and PR #1636. Nothing was executed against the repository. The reviewer did no computation beyond hand algebra; the hand checks below are review notes, not evidence for any label.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The question is well posed, the fixture and law are stated exactly, and the cited records mostly check out. Seven issues block the freeze: a control that would go red as written, a label with no observable criterion, a headline that claims more than the classes can show, a misattributed H-G status, a widening of H-G in P5, a missing Class-B control, and no defined output if Class B ends OPEN. All seven can be fixed in the text without changing the question.

***

## 1. Verification of cited facts

| Citation | Checked against | Result |
| --- | --- | --- |
| Lemma R1, C = s·[[1, a/2], [a/2, 1]] | `R/phase-complex-amplitudes-914-20261202/RESULT.md` §1.2 | correct |
| F1 = one site, F = [[0,1],[−1,a]], a ∈ (−2,2) | same unit, `PLAN.md` l.210 | correct |
| F3 / F4 fixtures, CT-NULL / CT-HYP | `PLAN.md` l.213, `RESULT.md` §1.5 | **F3 in that unit is T at α = 1/d (null sector), not "a = ±2" on one site.** CT-NULL asserted no vacuum member and no g_J. It did not assert that no stationary Gaussian exists (see B1) |
| ℓ_s, NS-4 | `RESULT.md` §4 | correct. NS-4 also records that product Haar lifts to the **discrete uniform** law (see B4) |
| J_F unique given LIN, LIFT (Theorem 1); Prop 7 | `R/complex-carrier-20261126/REPORT-r2.md` §2.2, §4.1 | correct |
| SEL-NONE / SELECTED-MODULO / Q4 NOT-SUPPLIED, OPEN | `R/complex-phys-1217-20261130/REPORT.md`, `PRESERVATION.md`, `EVIDENCE.md` l.59 | correct |
| P2-MIN §3.4; Theorem P | `R/p2-min-20261127/REPORT-r2.md` §3.4; `R/smd-sourcing-20261126/REPORT.md` §2 | Theorem P needs Z^d with TP, so it does not reach F1: correct. **Attributing H-G to "P2-MIN's LIFT reading" is wrong** (see B4) |
| MECH-1 Theorem W | `R/mechanism-1-20261107/DESIGN.md` l.465ff | correct (odd prime q, stabilizer instruments) |
| Quarter phase at q = 2 | `R/quarter-phase-feedback-20261107/RESULT.md` | consistent |
| CTRL-COH 1–3 | `R/ctrl-coh-865-20261207/RESULT.md` l.38–48 (polytope ⇒ finite group, kernel-checked); `-2-` l.13, 30 (VANISH only as approximation, owner c.7494485128); `-3-` (official verdict VOID) | consistent. The table could note that CTRL-COH-3's official verdict is VOID |
| OPRES | `R/opres-20261121/NOTE.md` | correct |
| C-MENU | `R/c-menu-and-native-mechanism-914-20261204/01-C-MENU-RESULT.md` l.13 | consistent. That unit **halted** on a red control caused by a wrong plan expectation; the plan should say so |
| Two-path lane 1: (1 ± cos φ)/2; I₃ = 0 | `R/two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md` l.55; `6-BOUNDARIES-RESULT.md` l.3, 30 | correct |
| √2 − 1; (2/π) sin φ | `R/native-preparation-quantum-behaviour-914-20261202/3-INDIVIDUAL-DETECTION-RESULT.md` l.3; `4-ERASURE-RESULT.md` l.31–43 | correct |
| Z₈ rational first-harmonic obstruction | `R/repeatable-control-limits-914-20261208/OI-SCALE-1-ENVIRONMENT-ACCESS-RESULT.md` l.60 | correct, and scoped to rational laws as the plan says |
| S-L7 | `R/measurement-record-formation/amendments/MR-star.md` l.603ff | correct: current-slice reads are isotropic and consecutive reads are conjugate, conditional on the declared access. S-L7 is a statement about linear-readout brackets and says nothing about resolution. The pairing "S-L7 at resolution ℓ_s" is the plan's own construction and should be labelled as such |
| #914 c.7456570405 | GitHub, `amaybaum` 2026-12-06T11:24:07Z | quoted condition "The underlying probabilities admit an amplitude representation" present verbatim |
| #914 c.7452910415 | GitHub, `amaybaum` 2026-12-06T06:20:29Z | "Suspend further coherent-evolution selection investigations" present verbatim |
| LIFT "open (#1636)" | GitHub | #1636 is a **merged PR** (approximate LIFT). Cite the record on `main`, not the PR number, and keep "posited" |
| A1 status | #1169 c.7270129153 (`amaybaum` 2026-11-30T05:55Z, "The A1 retirement is complete"); `papers/Main.md` §4.5 posit ledger at `38e846035` | see B4/N1. **A1 is retired, not under review.** The ledger has no A1 item and leaves cardinality open. Item (xiii) still posits finite-abelian-group site values. Item (xv) (finite observer capacity) remains |

Path existence: every path the plan cites exists at `38e846035`.

**Duplication check.** Corpus searches for Sheppard, Mehler, Price's identity, orthant and first harmonic found no prior record-pair fringe analysis on F1. The question does not duplicate a completed or stopped unit. One closely related record is **not cited**: `R/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md`. It shows that a sharp half-circle marker read gives the maximal conditional energy contrast (2/π) sin φ. That contrast is an **exact first harmonic**, conditioned on a sharp read. The plan describes the erasure contrast only as "not the quantum sin φ", which is a difference in visibility, not in harmonic content (see N2).

***

## 2. Findings

### Blocking

**B1. K-NULL is false as written, and since it guards P0 the whole unit would be VOID.** At a = ±2, Lemma R1's algebra holds ("for every a", RESULT §1.2/§1.5). It gives C = s·[[1, ±1], [±1, 1]], which is rank one and positive semidefinite. A centred Gaussian with this covariance is F-stationary:
- for a = 2 it is supported on the fixed line u = v, since F(u, u) = (u, u);
- for a = −2 it is supported on u = −v, which F maps by −1.

So "no stationary Gaussian" at F3 is untrue. For |a| > 2 the claim holds apart from the point mass at 0, because det C = s²(1 − a²/4) < 0.

*Required:* restate K-NULL/K-HYP as follows. At a = ±2, J_F does not exist (Theorem 1, parabolic case), so no phase φ is defined and no fringe is reported. The degenerate rank-one law gives F_{A,B} independent of n (a = 2) or of period 2 (a = −2). For |a| > 2 the only stationary centred Gaussian is the point mass at 0. Also correct the fixture label: one-site a = ±2 is not the corpus's F3 (T at α = 1/d). Call it F3′ or cite the parabolic case of Theorem 1.

**B2. REPRESENTABLE-ONLY is not defined by an observable or invariant criterion.** The tailoring rule ("a region is tailored if its boundary is specified through the target response") depends on how the region is described, not on what the region is. The P4 region can be written without any reference to the target, as R(α) = √(−2 ln(1 − c(1 + cos α)/2)). Under the rule as worded it is then "native". The same problem decides ATTAINED-NATIVE against REPRESENTABLE-ONLY for any Class-B construction found by solving the cancellation conditions F̂(k) = 0. Whether such a design "references the target" is the executor's judgement. The label also reuses a name that phase-complex gives a different meaning ("reduces to H-SAT"/target-read).

*Required:*
- (a) In Classes A and B every pair is built from the class's own read cells, so it is native by construction. Drop the tailoring distinction there.
- (b) For Class C, replace the description test with a property of the set pair that can be checked. Suggested: **law robustness**. The pair gives an exact first harmonic for every member of the Lemma R1 family (every s > 0, i.e. every measured variance), or only for particular s. The P4 pair is tuned to one s through Γ. Scale-invariant pairs (cones) are the robust ones.
- (c) Rename the label, for example LAW-TUNED, to avoid the clash with phase-complex's REPRESENTABLE-ONLY.

State the rule before results, as the plan already does for its current rule.

**B3. The second headline claims more than the classes can show (necessary versus available).** "It needs infinite resolution (Class C …) or an unsharp linear-response readout" asserts that these two routes are the only ones. EXCLUDED for A and B rules out only those two classes on F1 under H-G. It does not rule out non-Gaussian stationary laws, reads at more than two ticks, multi-mode reads or other record classes, as §7 itself lists. "Either outcome changes what the owner's open condition … must be sourced from" (§1) overreaches in the same way.

*Required:* rewrite the headline in the scoped form: "on F1 under H-G (conditional on LIN, LIFT, S-L7), no pair of finite-resolution single- or two-slice sharp reads gives an exact first harmonic; Class C attains it [label]; the linear readout E[v₀v_n] = s cos(nθ) attains it". Drop "needs". Every headline string must carry the §3 conditional clause literally, because the verdict text is generated from the table.

**B4. The H-G status entry is misattributed, and the corpus's own candidate law on F1 is not Gaussian.** H-G is correctly labelled unit-local and not adopted. However:
- P2-MIN's "LIFT reading" is that white noise is the lift of product Haar, which is a covariance statement (REPORT-r2 §3.4).
- Phase-complex NS-4 records that product Haar lifts under ℓ_s to the **discrete uniform** law.
- On F1 with θ/π irrational, the F-stationary laws are exactly the laws invariant under J_F-rotation, i.e. radial in adapted coordinates (invariance under an irrational rotation extends to all rotations by weak-* continuity).
- The orbit average of the lifted uniform law is therefore radial but **not Gaussian**.

So H-G has no corpus source, and it amounts to selecting one radial profile from a family the dynamics leaves free.

*Required:*
- Restate H-G's status as "posited for this unit; not sourced by Theorem P (needs Z^d, TP) or by P2-MIN (covariance only); the lifted product-Haar orbit average on F1 is radial and non-Gaussian".
- State the exact stationary family (radial laws) in P0, so a reader sees what H-G selects.

On A1: the "Why" paragraph says "A1's retirement permits irrational phases and continuous laws". A1 is retired (#1169 c.7270129153), and Main's ledger leaves the substratum's cardinality open. But the real-valued lift and irrational θ come from LIFT and the choice of fixture, not from A1's retirement. Ledger item (xiii) still gives the selected lattice model finite-abelian-group site values. *Required:* rephrase as "the real lift (LIFT, posited) carries continuous laws; A1's retirement removes the conflict a continuum description would have had with total finiteness, and does not by itself make the site alphabet continuous". Do not describe A1 as under review.

**B5. P5 carries a Gaussian law beyond F1, outside H-G as defined.** H-G covers "the background on F1". P5 puts a centred Gaussian incident amplitude on the two-path fixture. The existing fixture has a fixed incident energy E_* and a common absolute-phase law (lane 1 l.7, l.34), not a Gaussian. Either use the existing fixture's law (fixed modulus, uniform phase) or declare an extension H-G₂ with the same status and carry it into P5's statement. Under either law the "analyticity in σ²" argument should be written for the law actually used. Note that P5 as worded closes in a few lines: H is analytic and bounded on (0, ∞), so being affine on an interval forces it to be constant. P5 therefore adds little and may be dropped.

**B6. No control guards the Class-B verdict.** K-SIGN guards A, K-CARDIOID guards C, and K-EXACT is a requirement, not a control. Class B, the part the plan itself calls discovery-capable, has no independent control or countercontrol. *Required:* add:
- (i) a positive method control: the polar-Fourier formula F̂(k) = ∫ γ(r) r â_k b̂_k* dr, applied to cases with known answers, reproduces the Sheppard coefficients of K-SIGN (embedded as a degenerate two-slice region) and the P4 cardioid;
- (ii) a countercontrol: a concrete Class-B pair (for example one resolution cell against itself, or a quadrant pair if unbounded cells are admitted) whose fringe is computed exactly and has a nonzero coefficient at some |k| ≥ 2;
- (iii) for any EXCLUDED proof (in A or B), a non-indicator countercontrol: the same argument applied to the linear response f = g = x, where Price gives G′ ≡ 1, must **not** exclude it. This shows the proof uses the sharp-indicator structure and not something that would exclude every readout. Add the matching K-LIN row: E[V₀V_φ] = cos φ is exactly first harmonic.

**B7. Class B is unlikely to be decided within the 35-minute box, and the plan defines no partial result.**
- *Class A is effectively decided at planning stage.* Price gives G′(ρ) = Σ ε_i δ_k φ₂(a_i, b_k; ρ). Multiply by 2π√(1−ρ²): as ρ → 1⁻, terms with a_i ≠ b_k vanish faster than any power of 1−ρ, and terms with shared endpoints sum to a function analytic at ρ = 1. The right side 2πβ√(1−ρ²) has a nonzero √(1−ρ) term, so β = 0. This holds for arbitrary real endpoints, unbounded intervals and every s.
- *Class C attainment is fixed by P4*, and its label is fixed by the §5 example. (Reviewer's check of P4: integrating Γ(R(α+φ)) over the half-plane's angles (−π/2, π/2) gives c(π + 2 cos φ)/(4π). The plan's formula is correct.)
- So the unit's content rests entirely on Class B, as the plan says.

For finite unions of rectangles, an exclusion needs an event analysis. F must be real-analytic, since a first harmonic is a trigonometric polynomial. Vertex/edge crossings and collinear-edge alignments of A and R_{−φ}B produce local singularities (|φ − φ*| kinks; jumps in F″). These must all cancel, and symmetric designs can make some of them cancel. That is substantive work. As planned, the likely output is A EXCLUDED (near-immediate), C label by definition, B OPEN, and headline "undecided": low yield.

*Required:*
- Define Class B's cells exactly: grid offset, the ratio s/ℓ_s, and whether unbounded edge cells are allowed. Say whether EXCLUDED is claimed for all s/ℓ_s or for a stated ratio.
- Preregister a subclass ladder with separate labels, for example B1 (single cells A, B), B2 (generic positions, i.e. no two singular events at one angle), B3 (general finite unions). OPEN on B3 then still yields scoped results.
- Name the singular-event reduction as the primary exclusion route in P3.
- Either raise the P3 box or state that B1/B2 are the deliverable and B3 is best-effort.

### Non-blocking

**N1.** §3 lists LIN as "A5 retired to a named conditional". Main §3.3 calls A5 "a named conditional assumption". Use Main's wording.

**N2.** Cite and distinguish `R/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md`. A sharp half-circle read already conditions an exact first-harmonic energy contrast (2/π) sin φ, though not a record–record probability. Also say why the target is harmonic content with any β ≠ 0 rather than visibility: the two-level law (1 + cos φ)/2 has full visibility, and a β-only target is strictly weaker.

**N3.** K-SYM is ill-posed. a = 2 cos θ is even in θ, so θ ↦ −θ leaves F1 unchanged. Time reversal is n ↦ −n (F⁻¹), and by stationarity F_{A,B}(−φ) = F_{B,A}(φ). State the control that way. It is a symmetry identity, not a strong control.

**N4.** K-QUBIT and K-ENERGY test the same function, (1 + cos φ)/2, so they are redundant positive checks of a Fourier-vanishing criterion. Keep one and rely on K-CARDIOID and K-LIN as the non-trivial positive controls.

**N5.** K-SIGN is correct. Sheppard gives Pr(X>0, Y>0) = 1/4 + arcsin(cos φ)/(2π) = 1/2 − |φ|/(2π) on [−π, π]. Its cosine series is 1/4 + (2/π²) Σ_{m odd} cos(mφ)/m². The |k| = 2 coefficient vanishes, so the plan is right to test |k| = 3 (cosine coefficient 2/(9π²)). State that {v > 0} is a Class-A member under the ℓ_s grid definition, i.e. that 0 is a cell boundary.

**N6.** K-HBT is correct: E[V₀²V_φ²] = 1 + 2cos²φ = 2 + cos 2φ (times s²). It guards P1 only, since it is a moment and not a record probability. "HBT" is a misnomer: the J_F intensity |z|² is conserved on F1, so the true intensity correlation is φ-independent. Rename it (for example K-SQ) or note this.

**N7.** The Goal link speaks of the conditional probability "given a record at 0", while §1 defines the joint probability. These are equivalent here, because Pr(A) does not depend on φ. Say so once.

**N8.** Class C attainment does not depend on H-G. For any radial law with a continuous radial CDF Γ_μ, the P4 construction works with Γ_μ in place of Γ. Recording this would let the Class C statement drop H-G, and would make clear which conclusions depend on it (A and B only).

**N9.** The optional `comp/` script adds files under §A.28 for a diagnostic. Prefer stating the symbolic identity in RESULT.md unless the check is needed as evidence.

**N10.** On yield under §A.47: even ATTAINED would rest on unsourced H-G and LIFT. The owner's instruction in c.7452910415 cautions against "increasingly elaborate mathematical routes to known physics". The plan should say in one line what a B-EXCLUDED versus a B-ATTAINED outcome would change for #866 planning, without predicting either.

***

## 3. Summary of required changes (exact)

1. §6 K-NULL/K-HYP: restate per B1. At a = ±2, a rank-one stationary Gaussian exists, J_F does not exist, and no phase or fringe is defined. For |a| > 2, only the point mass. Correct the "F3" label.
2. §5: replace the tailoring rule with an invariant criterion (law robustness across the Lemma R1 family, or an equivalent property of the set pair). Restrict it to Class C. Rename the label.
3. §5 headline 2 and §1 "Either outcome …": remove "needs"/"must be sourced from". Use the scoped wording of B3 with the §3 conditional clause inside every generated headline string.
4. §3 H-G row and §1: correct the status and source per B4. State the radial stationary family in P0. Rephrase the A1 sentence (A1 retired; the continuum comes from LIFT; (xiii) keeps a finite site alphabet).
5. P5: use the existing fixture's law, or add H-G₂ with its status, and carry it into the statement. Or drop P5.
6. §6: add the B-method positive control, a Class-B countercontrol with a nonzero |k| ≥ 2 coefficient, K-LIN, and the non-indicator countercontrol for every EXCLUDED proof.
7. §1/P3/§8: define Class-B cells (grid, offset, s/ℓ_s, unbounded cells). Preregister subclasses B1–B3 with separate labels and the singular-event route. Adjust the time box or declare B1/B2 as the deliverable.
