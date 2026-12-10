# Independent plan review: SM flavour successor (E-channel content of the Koide agreements, #1293 U-4)

**Plan reviewed.** `sm-successor.md` (this directory). **Reviewer.** Independent; I did not write the plan. I worked read-only: GitHub GETs only, no commits, pushes or workflow runs. The planner's probe in `an unretained planning file` was not read and is not used as evidence. My one scratch check is `an unretained reviewer file`, stdlib only, run with `python3 -I`.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The question is decidable and serves the lane. It does not duplicate earlier work: I searched `papers/`, `book/` and `verification/` at `origin/main` and at `beaee6e23` for cos 3θ, the Vandermonde product, a stabilizer analysis or a transcendence statement tied to Koide, and found none. The predecessor's "Scope and open inputs" (RESULT lines 171–182) does name the missing A₁⊕E → Sym²(T₁) bridge. The plan adopts no new premise and edits no manuscript. FREE-INPUT is scoped to I1–I7 under existing premises (§8). Three blocking defects must be fixed before freeze: B1, B2 and B3.

## Facts verified

- `origin/main` = `675c5596…`; `papers/SM.md` is identical at both.
- These SM lines match their cited content:
  - lines 370–380: Prop. 4b, H-blind, and Theorem 5 conditional on H-link + H-cust;
  - line 474: the carrier Remark (both actions induce the same S₃);
  - line 476: Theorem 8b;
  - line 943: the angular position is structural, the magnitude is bijection-level;
  - line 947: the parametrization and A² = C₂;
  - lines 953–955: θ₀ boxed as = 2/9; observed 0.222225 ± 0.000006;
  - line 974: reference [42], Berry-phase sum;
  - line 978: θ₀ ∼ (√C₂/d)²;
  - lines 990–992: Schur, taste-blind dressing and the superoperator λ_E/λ_{A₁};
  - lines 1019–1021: Layer 2(b) and the V₂-axis selection.
- `beaee6e23` exists and holds the predecessor RESULT and its review. `verification/lean-mathlib/OIBridge/TasteBranching.lean:230` holds `theorem theorem_8`. `papers/oi_lattice_code/fermion/shift_identity_check.py` exists. `book/ch19-open-problems.md:154` gives A² ≈ 0.34.
- #1293 reads `Authorization: not authorized`, Supporting (provisional). #914 comment 7578003806 is by `amaybaum`, 2026-12-10T06:57:24Z; its item B approves opening SM flavour and item G says "No new physical premises are adopted". The plan correctly treats execution as needing an owner authorization.
- Node 1 identities, checked by hand:
  - Σx_k = 0, Σx_k² = 3/2 and ∏x_k = cos 3θ/4 give e₃ = (μ³/4)(4 − 3A² + A³c₃).
  - The discriminant of x³ − (3/4)x − c₃/4 is (27/16)sin²3θ. So |Vandermonde| = (3√3/4)μ³|A|³|sin 3θ|. Correct.
- Lindemann–Weierstrass: e^{iα} is transcendental for algebraic α ≠ 0. If cos α were algebraic, e^{iα} would be a root of z² − 2cos α·z + 1 and so algebraic. Hence cos(2/3) is transcendental. P6 is correctly invoked; the plan should write out this one-line corollary (see R4).

## Blocking findings

**B1. C4 and Node 3 build in Node 3's expected answer, and the "one real amplitude" case is under-specified.**
- The C4 pass criterion and the §A.41 table row ("one real amplitude gives no A₂ term at second order") are the hypothesized conclusion of Node 3, not a known-answer control. §6 then makes a C4 failure void Verdict R. So a research outcome has been turned into a validity gate, and the expected result is fixed before measurement (Brief: "no expected numbers smuggled in"; §A.29: verdict text generated from measurements).
- The case is also ill-defined. Take a Z₂-stabilized zeroth-order point x₀ and one real E amplitude u:
  - u collinear with x₀'s reflection axis: sin 3θ = 0 at every order, by stabilizer inclusion.
  - u non-collinear: an A₂ term (x₀ ∧ u) appears at first order in g.
  - My scratch check confirms both, using an S₃-equivariant quadratic map: sin 3θ = 0 exactly at φ = 0; at φ = 0.4 it is ≈ 0.0038 for g = 0.01 and ≈ 0.0074 for g = 0.02, which is linear in g.
- Node 3 also assumes a Z₂ zeroth-order point. The natural zeroth order for the line-978 counting is the S₃-degenerate point (A = 0; taste degeneracy, I3). There, degenerate perturbation theory sets θ from the direction of the perturbation and no shift exists.

*Required change.*
- Recast C4 as a known-answer control: an input with a reflection-invariant direction gives zero A₂ at all orders, and an explicitly reflection-breaking input gives a nonzero A₂ at a hand-computed order. This shows the parity extractor can fail.
- Generate Node 3's verdict from the computation.
- Specify, for cases (i)–(iv), the orientation of each input relative to x₀'s axis.
- Treat both zeroth orders, the S₃-degenerate point (A = 0) and the Z₂ point, or justify using only one.
- Delete the C4 row of the invariant table, or restate it as the known-answer invariant.

**B2. Verdict S tests objects one at a time, so FREE-INPUT can be declared falsely.**
- The FREE-INPUT criterion asks whether *every object* has zero E content, a stabilizer containing a transposition, or a free parameter. But two fixed objects whose transposition stabilizers differ have trivial joint stabilizer. Node 3 (ii) itself names "two non-collinear inputs" as a source of A₂.
- An example the inventory makes live: I3 (an axis ordering, stabilizer possibly trivial or Z₂) combined with I1, I2 or I7.

*Required change.*
- Define Verdict S on the joint stabilizer: the intersection over every combination of fixed, parameter-free inventory objects that existing premises allow to coexist.
- FREE-INPUT then holds only if no such combination has trivial joint stabilizer together with fixed E content.
- List the combinations checked in the result.

**B3. C5's tolerance compares data with the predicted value and fails at central values.**
- With PDG central masses (m_e = 0.51099895, m_μ = 105.6583755, m_τ = 1776.93 MeV), my scratch check gives A² = 1.9999868, which is 1.3 × 10⁻⁵ from 2. That breaks the criterion "within 10⁻⁵ of 2". θ₀ = 0.2222248 does pass.
- The control as written is a match-to-prediction test (§A.23). It also fails spuriously.

*Required change.*
- Compare with SM's *stated observed* values (θ₀ = 0.222225 ± 0.000006; Q to 0.001%), with propagated m_τ uncertainty, not with the predicted A² = 2.
- State that C5 is a reproduction check of the corpus's data reduction and nothing more.

## Required non-blocking changes (before freeze)

**R4. Define the arithmetic class (Node 4 / (c)) precisely.**
- The class is: constructions whose output vector v (or m) is algebraic up to one common positive scale. This covers finite matrices with algebraic entries, whether the eigenvalues are √m or m, and polynomial stationary-point selection with algebraic coefficients (Node 2b).
- State that A ≠ 0 is needed and that A³ = (A²)^{3/2} is algebraic.
- State explicitly what is **not** excluded:
  - constructions with a transcendental entry (lattice/BZ integrals, exponentials, Berry phases, [42]);
  - infinite-volume or limit constructions;
  - θ₀ = 2/9 + O(g⁴).
- The exclusion then concerns the exact boxed equality at SM line 953 only. That is a wording finding, recorded for the owner.

**R5. Fix the sign convention for A.** The triple determines μ, A² and A³c₃; (A, θ) → (−A, θ + π) flips c₃. Fix A > 0 and the branch θ ∈ [0, π/3] in Node 1.

**R6. Tighten the productivity test (§A.31).** Add as a non-gem: FREE-INPUT that only restates SM's existing Layer 2(b) / bijection-level classification of the direction (lines 943, 1021), without a Node 3 or Node 4 output. Otherwise a FREE-INPUT verdict would be coherence relabelling.

Recommended addition (high yield): in Node 3 or 4, state the remainder order of the line-978 counting. With g² = 2/9, generic O(g⁴) corrections are about 5% relative, against an agreement at the 10⁻⁵ level. So the counting either needs the remainders to vanish (a requirement) or treats 2/9 as exact (Node 4 applies). This exposes a hidden assumption of exactly the kind §A.31 asks for.

**R7. Deliverables.** Name the branch and designated writer for the result files (the directory is on PR #1869's branch) under §A.45 rule 3 and §A.51.

## Non-blocking observations

- C6 has only a positive known-answer case. Add a countercontrol: a construction with a transcendental entry (e.g. a rotation by e^{2i/3}) that outputs c₃ = cos(2/3) exactly. This shows the class boundary is real.
- C3: handle the degenerate quartic (cubic coefficient = 0, flat in c₃) explicitly in the pass criterion.
- Koide / P5 (§A.23): no verdict or classification depends on the match. FIXED reports the match separately; C5 voids only the P5 values. Consistent. The §1 phrase "independent empirical route" should not be read as moving correctness. c₃ and A² from masses are retrodictions.
- Bridge/no-go scope is respected (§8). Node 4 is correctly confined to the exact formula. No manuscript, ledger or Issue edit is planned, and the SM 980/984 and 953 findings are record-only.
- Budget, stops and the invariant→checkpoint table are bounded and adequate once B1–B3 are fixed.

## Re-check of Revision 1

Checked by diffing `sm-successor.md` against `probe-sm/sm-successor.pre-rev1.md`. The scope was limited to whether the findings are resolved and whether the revision added any new blocking problem. The revision does not quote any probe output.

**Findings resolved.**
- **B1.** Node 3 now draws its verdict from the computation. It treats both zeroth orders: 3a, the S₃-degenerate point, and 3b, the Z₂ point. Every case in 3b fixes the orientation of each input relative to x₀'s axis. C4 is now a known-answer test of the sin 3θ extractor. The void rule states that no control's pass criterion is a research outcome. The invariant-table row has been restated.
- **B2.** Verdict S is now defined on joint stabilizers over the combinations of objects that can coexist. I3 × {I1, I2, I7} is checked explicitly, and every combination checked is to be listed. C7 supplies known-answer cases (distinct reflection axes versus the same axis), and a C7 failure voids S.
- **B3.** C5 now compares with the observed θ₀ and its propagated uncertainty, not with A² = 2. It is labelled as a reproduction check only.
- **R4.** The class and the corollary of Lindemann–Weierstrass are written out, together with what is not excluded and the line-953 scope.
- **R5–R7.** All three are done as required.
- **Non-blocking items.** All addressed.

**New material.**
- *Node 3d.* It is admissible and states no size in advance. The coefficient of the first generic correction is not fixed by the counting. 3d should therefore report the order (g⁴, about 0.05 relative at g² = 2/9) as a scale estimate, with the coefficient assumption stated, and not as a computed size.
- *C7.* Sound and non-vacuous. The map C7 uses should be fixed in the script, because a special map could make the distinct-axis case degenerate.
- *C6 countercontrol.* Correct: a rotation by 2/9 of a point on the reflection axis gives c₃ = cos(2/3). It is true by construction, which is acceptable for a witness of the class boundary.
- *Budget.* 90 minutes, still bounded.

**Non-blocking residue.**
- (a) C5's Q clause. SM states no observed value of Q, only that Q = 2/3 holds to 0.001%. That clause is therefore a comparison with the prediction, which contradicts the plan's own C5 text. Drop the Q clause or restate it as a reproduction of that sentence. The clause passes either way (my check gives a deviation of 3.3 × 10⁻⁶ relative) and it voids only the P5 values.
- (b) Node 3b(iii). The plan does not say how sin 3θ is read from a complex amplitude, that is, which real output map is used. State it in the script.
- (c) Node 3d coefficient caveat, as above.

**Final verdict: ACCEPT.** No blocking finding remains. Items (a)–(c) can be fixed at execution and checked in the result review.
