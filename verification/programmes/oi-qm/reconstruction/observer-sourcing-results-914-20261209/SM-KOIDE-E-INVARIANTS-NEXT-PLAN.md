# E-channel content of the Koide agreements: what an input must carry, and whether any existing object supplies it

**Lane.** Standard Model flavour (#1293 U-4; assumption-watch marker to U-5 only).
**Accountable Issue.** #1293 (U-4, F-26; ledger rows B-SM-FLAV-2, -8, -9).
**Authorization state.** #1293 reads `Authorization: not authorized`, tier Supporting (provisional). This is a plan for owner decision, not a start. Execution needs a recorded owner authorization and, under §A.47 item 2, a recorded owner reason (the lane reason recorded at #914 comment 7578003806, item B, is the candidate; its application to this unit is the owner's call).

**Goal link (§A.47).** Item served: #1293 U-4, the physical origin of the Koide-cluster agreements (θ₀ = 2/9, A² = 2, and through them m_u/m_d, sin²θ₁₃ and Wolfenstein A; `papers/SM.md` §7.2, lines 943–992, and line 474, at `origin/main` `675c5596`). What the work decides for it:
- the minimal symmetry and arithmetic content an input must carry for any mechanism to reproduce the observed Koide invariants;
- whether any object among the existing substrate and observer-interface premises carries that content with its value fixed, or whether it enters only as a free (bijection-level) datum.

It does not decide whether θ₀ = 2/9 is correct, and it changes no manuscript status. The link does not anticipate an outcome.

## 1. Question

The diagonal generation channel is a vector v = (√m₁, √m₂, √m₃) in the axis-permutation representation ℝ³ = A₁ ⊕ E of S₃; by the Remark at `papers/SM.md` line 474 the signed-T₁ and unsigned carriers induce the same S₃ on this channel, so S₃ suffices for diagonal mass observables. In the parametrization √m_k = μ(1 + A cos(θ + 2πk/3)), the A₁ part is μ and the E part is μA(cos θ, sin θ).

The predecessor result (branch `research/sm-axis-fraction-moments-1293-20261210` at `beaee6e23`, `…/observer-sourcing-results-914-20261209/SM-AXIS-FRACTION-MOMENTS-NEXT-RESULT.md`, Verdict B) showed that the closure object behind 𝒩 = w² = 1/9 is identity-proportional (A₁ only), with w = 1/d the Euler identity. The observed agreements, by contrast, are statements about the E part of v. This unit asks what that E content requires.

**Decidable question.** Let the observable content of an unordered charged-lepton mass triple be its S₃-orbit invariants. Decide:
- **(a) Observable content (exact).** Is the orbit of v determined exactly by (μ, A², c₃) with c₃ = cos 3θ, with the Vandermonde product ∝ A³ sin 3θ, so that "θ₀ = 2/9" has observable content c₃ = cos(2/3) on the branch θ ∈ [0, π/3], and the observed point has trivial S₃ stabilizer?
- **(b) Input content (exact).** For S₃-equivariant maps (any order, any smooth nonlinearity) and for S₃-invariant variational selection (spontaneous breaking), what is the minimal stabilizer and irrep content an input must carry to output A² ≠ 0 and c₃ ∉ {±1}? And, for the order counting asserted at SM line 978 (θ₀ ∼ (√C₂/d)²), at what order in the amplitudes, and from which input content and orientation, does a reflection-odd (A₂) shift of the angle arise about each admissible zeroth-order point (the S₃-degenerate point A = 0, and a Z₂-stabilized point); and what remainder order does that counting leave?
- **(c) Arithmetic class (exact).** Can a construction whose output vector v is algebraic up to one common positive scale (the class defined in Node 4) output c₃ = cos(2/3) exactly?
- **(d) Inventory (decision content).** Does any existing object in the premise inventory I1–I7 (Node 5), or any combination of such objects that existing premises allow to coexist, carry input content meeting (b) and (c), with its value fixed by existing premises and no free parameter?

**Why this is the highest-yield next question.** The predecessor closed the A₁ side: every 1/d normalization in the cluster is one Euler identity and the closure object carries no E content. Its "Scope and open inputs" names the missing bridge (a map from axis sources, A₁ ⊕ E, to Sym²(T₁)). The agreements live entirely in E: A² is the E/A₁ norm ratio and θ₀ is the E direction. Characterizing what the E content requires answers the physical-origin question once for the whole cluster sharing θ₀ (B-SM-FLAV-8, -9), without channel shopping (§A.29). A positive (d) would be a first mechanism candidate for the agreements; a negative (d) with (b)–(c) gives the exact specification any future mechanism must meet, which is the independent empirical route the owner reason names: c₃ and A² are labelling-free invariants computable from measured masses alone. Their values from masses are retrodictions; this unit moves consistency only, not correctness (§A.23).

## 2. Prior results and what is ruled out

| Result | Path (`origin/main` unless stated) | Bearing |
| --- | --- | --- |
| Three 1/d normalizations are one degree-one Euler identity; closure object (sin²k_a/D)·𝟙₈ is A₁ only; λ_E is a second moment fixed in the IR (1/15, −2/15) | branch at `beaee6e23`, `SM-AXIS-FRACTION-MOMENTS-NEXT-{PLAN,PLAN-REVIEW,RESULT,RESULT-REVIEW}.md`, `check_axis_fraction_moments.py` | Starting point. Not reopened |
| Free composite-channel coefficients −1/42 (n = 3), 19/540 (n = 4) | branch `preserve/gravity-flavour-neutrino-873-1293-20261210`, `SM-COMPOSITE-NORMALIZATION-NEXT-RESULT.md`; owner acceptance in `GRAVITY-FLAVOUR-NEUTRINO-PRESERVATION.md` (#914 comment 7576789758); #1293 comment 7576726473 | Not reopened; no further channel searched |
| Perturbative taste breaking gives A² ≈ 0.34 against 2 | `book/ch19-open-problems.md` §19.3.1; LEDGER-r9 B-SM-FLAV-2 | Route closed (NEG). Not reopened |
| Exact eightfold corner degeneracy of the single-quark two-point function at every coupling | `papers/oi_lattice_code/fermion/shift_identity_check.py`; SM line 947 | Inventory item (I3) |
| Triplet couplings μ(X_j) = 1/3 for all j | SM Theorem 8b (line 476) | Inventory item (I1) |
| Condensate Σ = aP_{T₁} + bP_E + cP_{A₁}, O-equivariant; block splitting requires a rule or readout that breaks signed-permutation symmetry, which the branch does not posit | SM Proposition 4b and Theorem 5 (lines 370–380) | Inventory items (I2), (I4) |
| Taste-blind dressing leaves θ₀ invariant (Schur); superoperator dressing λ_E/λ_{A₁} ≈ 0.22–0.24 leaves the √m angle invariant; residual: loop-level cubic-breaking operator | SM §7.2 lines 990–992 | Inventory items (I5), (I6) |
| Directional/label content is Layer 2(b), transforms under substratum relabelling; m_u/m_d is single-parameter direction selection by the bijection | SM §7.2 lines 943, 980, 984, and the m_u/m_d "Mechanism specificity" paragraph (line 1021) | Inventory item (I7) |
| Independent external route to 2/9 as a Berry-phase spectral sum | SM line 974, reference [42] | Recorded only; not a corpus premise, not adopted |

Corpus search (`git grep` over `papers/`, `book/`, `verification/` at `origin/main`) finds no statement of the orbit invariants c₃ = cos 3θ₀ or of the Vandermonde ∝ sin 3θ identity, no stabilizer analysis of the Koide point, and no arithmetic-class statement for θ₀. #1293's only comment since opening is the §A.52 checkpoint (comment 7576726473), which records U-4's physical normalization as unresolved.

**Ruled out:** further free composite channels; any new 𝒩 formula; the perturbative A² route; the collision-routing and scale-dependent studies; quark-sector Koide fits (scheme-dependent masses; out of scope); any manuscript edit, including the SM lines 980/984 record finding, which stays an owner matter.

## 3. Inputs and premises (no new premise adopted)

| ID | Premise | Status | Source |
| --- | --- | --- | --- |
| P1 | Taste branching 4 = 1 ⊕ 3 under O; three triplet tastes carry the generations | justified (kernel `theorem_8`, `OIBridge/TasteBranching.lean`); generation identification is the corpus's structural assignment | SM Theorem 8 |
| P2 | Diagonal generation channel sees only the S₃ axis permutation; the signed-T₁ carrier identification is a separate open input | justified (permutation statement); carrier identification open | SM line 474 |
| P3 | Koide parametrization √m_k = μ(1 + A cos(θ + 2πk/3)) | definition (Z₃ Fourier) | SM line 947 |
| P4 | Inventory objects I1–I7 with their stated statuses (§5 Node 5) | as stated in each source; conditional ones (H-link, H-cust, H-blind) carried as conditions | SM §4.3–4.6, §7.2 |
| P5 | Charged-lepton pole masses (PDG 2024/25) | empirical input, comparison only | SM line 955 |
| P6 | Lindemann–Weierstrass theorem (cos α transcendental for algebraic α ≠ 0) | external theorem, independently verifiable | standard |

No new premise is adopted. A candidate mechanism met in the inventory or the literature (for example [42]) is recorded as an explicitly labelled hypothesis, never adopted. Recursive embedded observation enters through the observer-interface inventory items (I4: the conditional-expectation projection of Prop. 4b, and whether any readout class breaks S₃); the Wolpert-type inference limit is used only as a scope note in Node 5 (an embedded observer cannot fix the labelling of its own generation axes from inside, so labelling-dependent θ is not observable, while c₃ is). Barandes indivisibility and the OI readback/P-indivisibility results are not invoked: they constrain memory and divisibility, not S₃ content. **Physical measurement sourcing remains NOT PASSED.**

## 4. Productivity test (§A.31, fixed in advance)

The unit is a gem iff it yields a fact strictly stronger than "Schur's lemma kills E for symmetric inputs" and either constrains a mechanism or exposes a hidden assumption. Candidates that would qualify: a parity obstruction to the order counting at SM line 978; an arithmetic-class obstruction for exact θ₀ = 2/9 from algebraic eigenvalue mechanisms; a fixed E source found in the inventory. Recorded as non-gems (coherence relabelling), record-only:
- a result consisting only of Node 1 and the stabilizer-inclusion lemma;
- a FREE-INPUT verdict that only restates SM's existing Layer 2(b) / bijection-level classification of the direction (lines 943, 1021) without a Node 3 or Node 4 output.

## 5. Method (depth-first nodes, each closed by an explicit check)

**Node 1 — Observable content (exact algebra).** Fix the convention A > 0 and the branch θ ∈ [0, π/3]; the triple determines μ, A² and A³c₃, and (A, θ) → (−A, θ + π) flips c₃, so the convention is needed for c₃ to be a function of the orbit. From P3 derive e₁ = 3μ, Σ(√m_k)² = (3μ²/2)(2 + A²), e₃ = (μ³/4)(4 − 3A² + A³c₃), and ∏_{j<k}(√m_j − √m_k) = −(3√3/4) μ³A³ sin 3θ (sign by ordering). Conclude: the unordered triple determines exactly (μ, A², c₃); two masses coincide iff sin 3θ = 0; stabilizers are trivial for c₃ ∉ {±1}, Z₂ (a transposition) for c₃ = ±1 with A ≠ 0, all of S₃ for A = 0. Evaluate A² and c₃ from P5 with the m_τ uncertainty propagated. Check: exact identities (C1); C5 checks that this data reduction reproduces SM's stated observed values, and nothing more.

**Node 2 — Input content for equivariant maps and for selection (exact).**
- 2a. For S₃-equivariant F: X → ℝ³, Stab(x) ⊆ Stab(F(x)). Hence c₃ ∉ {±1} needs an input with trivial stabilizer, and A ≠ 0 needs non-trivial-irrep content in the input. State which irreps of the input (A₂ = sign, E) can feed E at first and second order (E⊗E = A₁ ⊕ A₂ ⊕ E; Λ²E = A₂).
- 2b. Selection: for S₃-invariant V(r, c₃) on E, stationary points off the reflection axes require ∂V/∂c₃ = 0 at interior c₃; derive the minimal polynomial degree in v at which this is possible, and show that the location c₃* is fixed by a ratio of invariant coefficients. Check: C3.

**Node 3 — Parity and order of the line-978 counting (exact).** The verdict is generated from the computation; no case's outcome is fixed in advance. Treat both admissible zeroth-order points:
- **3a. S₃-degenerate point (A = 0).** This is the zeroth order the corpus's taste degeneracy supplies (I3, SM line 947). Using degenerate perturbation theory on the triplet, determine how θ is set at the first order at which the E part of v is nonzero, and whether any "shift" of θ is defined there; if the line-978 counting cannot be read at this point, state why.
- **3b. Z₂-stabilized point x₀ (A ≠ 0, c₃ = ±1).** Fix x₀ on a reflection axis. For each case, compute the lowest order in the amplitude(s) at which the A₂ (reflection-odd) component of the output, measured by sin 3θ, is nonzero, with the orientation of every input stated relative to x₀'s axis: (i) one real E amplitude g along x₀'s axis; (i′) one real E amplitude g at a stated angle φ ≠ 0 (mod π/3) to it; (ii) two real E inputs, one along the axis and one at angle φ; (iii) one complex E amplitude along the axis whose imaginary (time-reversal-odd) part is non-zero, entering a Hermitian 3×3 generation matrix H = H₀ + g W(z) with W(z) Hermitian (z in one triangle, z̄ in its transpose); the real output v is the eigenvalue triple of H, and sin 3θ is read from v by Node 1 (this real output map is fixed in the script before evaluation); (iv) an A₂ input.
- **3c. Reading against line 978.** From 3a–3b, state which input content and orientation, if any, give θ₀ ∝ g² with g = √C₂/d one amplitude, and which additional content (a second direction, a T-odd part, an A₂ input, or a zeroth order off the reflection axes) the counting then requires.
- **3d. Remainder order.** For whichever 3a–3b reading makes θ₀ = O(g²), state the order of the first generic correction and report its size at g² = C₂/d² only as an order-of-magnitude estimate, (C₂/d²)² under an explicitly stated O(1)-coefficient assumption (the counting does not fix the coefficient), compared with the observational precision of θ₀ (±6×10⁻⁶, SM line 955), and state whether the counting then requires the higher-order remainders to vanish or treats 2/9 as exact (in which case Node 4 applies).
- Also record the S₃-covariant form of the corpus relation: θ₀ = C₂/d² is a branch-fixed angle; its invariant content is c₃ = cos(3C₂/d²).

Checks: C4 (the parity extractor's known-answer cases); the 3b computations themselves are evaluated exactly in the script at rational amplitudes and orientations given by rational circle points.

**Node 4 — Arithmetic class (exact; external theorem P6).**
- *Class.* Constructions whose output vector v (or m) is algebraic up to one common positive scale. It includes finite matrices with algebraic entries, whether their eigenvalues are read as √m or as m, and polynomial stationary-point selection with algebraic coefficients (Node 2b).
- *Argument.* For such v, e₁, e₂, e₃ of v/μ are algebraic, so A² is algebraic and, with A > 0 (Node 1), A³ = (A²)^{3/2} is algebraic and nonzero; by Node 1, c₃ is algebraic. The corollary of P6 is written out: if cos α were algebraic, e^{iα} would be a root of z² − 2cos α·z + 1 and so algebraic, contradicting Lindemann–Weierstrass for algebraic α ≠ 0; hence cos(2/3) is transcendental.
- *What is not excluded.* Constructions with a transcendental entry (lattice/BZ integrals, exponentials, Berry phases, [42]); infinite-volume or limit constructions; θ₀ = 2/9 + O(g⁴) or any value within the observational window.
- *Scope.* The exclusion, if it closes, concerns only the exact equality boxed at SM line 953; P5 fixes θ₀ only to ±6×10⁻⁶, so Node 4 bears on that formula, not on the agreement. Any bearing on the line-953 wording is a finding recorded for the owner.

Check: C6 (both directions).

**Node 5 — Inventory (decision content).** For each object, determine from its cited source (i) its stabilizer in the S₃ acting on generation axes, (ii) its E (and A₂) content, (iii) whether that content is fixed by existing premises or carries a free parameter, (iv) its arithmetic class:
- I1 Theorem 8b triplet couplings;
- I2 Theorem 4 internal M and the Theorem 5 condensate Σ (conditional on H-link, H-cust);
- I3 the staggered phase convention η_ν(x) = (−1)^{Σ_{μ<ν}x_μ} (an axis ordering) and the shift-identity degeneracy;
- I4 the observer projection of Prop. 4b and the H-blind condition (observer-interface class);
- I5 taste-blind emergent dressing and the superoperator kernel (λ_E/λ_{A₁});
- I6 the residual loop-level cubic-breaking operator;
- I7 the bijection φ's directional content (Layer 2(b)), including the Higgs V₂-axis selection used for m_u/m_d.

*Joint content.* Stabilizers are evaluated also for combinations: for every combination of fixed, parameter-free inventory objects that existing premises allow to coexist (a combination excluded by a premise is listed with the premise), compute the joint stabilizer, the intersection of the members' stabilizers, and whether the combination fixes E content. Two objects with distinct transposition stabilizers have trivial joint stabilizer, so pairs involving I3 and any of I1, I2, I7 are checked explicitly. The result lists every combination checked.

For I3, settle from the action's symmetry (axis permutation composed with the known staggered shift/phase compensation) whether the ordering is removable; the existing driver's degeneracy result is cited, not re-run. For I6, Node 2a decides whether a cubic-symmetric dynamics can generate it without an input with reduced stabilizer.

**Node 6 — Classification (paper).** State, in result-file voice: Node 1's exact observable content and the P5 values; the input requirements of Nodes 2–4; Node 5's table; the verdict. Mark which cluster entries consume the same E input (θ₀ directly; A²; m_u/m_d via √θ₀; sin²θ₁₃ and Wolfenstein A via the shared normalization), as a dependency statement only.

## 6. Preregistered decision rule

Fixed before any computation; verdict text is generated from Nodes 2–5 and the controls.

**Verdict R (requirements; Nodes 2–4).**
- SHARP: Nodes 2a, 3 and 4 each close with an exact statement (minimal stabilizer/irrep content; the parity verdict on the line-978 counting; the arithmetic-class verdict), over passing C1–C4 and C6.
- PARTIAL: at least one of Nodes 3, 4 closes; the others are recorded as open gaps.
- UNDECIDED: none of Nodes 3, 4 closes within budget.

**Verdict S (source; Node 5), scoped to the inventory I1–I7.**
Verdict S is defined on joint stabilizers: the candidates are every single object and every combination of fixed, parameter-free objects that existing premises allow to coexist (Node 5, *Joint content*).
- FIXED: some candidate, under existing premises with their conditions carried, has trivial joint stabilizer and fixes c₃ (or A²) with no free parameter. Report the implied (A², c₃) and its comparison with P5 separately; the verdict does not depend on the match.
- PARTIAL: one of (A², c₃) is fixed by a candidate and the other is not.
- FREE-INPUT: no candidate has trivial joint stabilizer together with fixed E content; every candidate has zero E content, a joint stabilizer containing a transposition, or E content carrying a free parameter (bijection-level). Then, at the level of the existing premises, c₃ and A² enter as inputs; Nodes 2–4 specify what a mechanism supplying them must carry.
- UNDECIDED: the stabilizer, coexistence or fixedness of some object or combination cannot be settled from its sources; it is named.

**Void.** A failing C1, C2 or C4 voids Verdict R; a failing C2, C3 or C7 voids Verdict S (the stabilizer, selection and joint-stabilizer tests must be shown able to fail); C5 failing voids the P5 values only; C6 failing voids Node 4 only. No control's pass criterion is a research outcome of Nodes 3–5.

## 7. Controls

| Control | Type | Pass criterion | Checks |
| --- | --- | --- | --- |
| C1 Identity exactness | exact algebra | Node 1 identities hold identically: symbolic (sympy) or exact evaluation in ℚ(√3) at ≥ 20 rational circle points t ↦ ((1−t²)/(1+t²), 2t/(1+t²)) | Node 1 |
| C2 Stabilizer countercontrol | exact, both directions | a randomly generated S₃-symmetrized polynomial map sends inputs ∝ (2,−1,−1) to outputs with c₃ = ±1 exactly, and generic rational inputs to c₃ ∉ {±1}; a non-equivariant map sends (2,−1,−1) to c₃ ∉ {±1} (the test can fail) | Node 2a |
| C3 Selection control | exact | an S₃-invariant quartic on E with nonzero cubic coefficient has stationary directions only at c₃ = ±1; the degenerate quartic (cubic coefficient 0, flat in c₃) is reported as having no isolated direction and is not counted as a pass case; a sextic with an interior ∂V/∂c₃ zero has stationary c₃* that moves when one coefficient ratio is varied | Node 2b |
| C4 Parity extractor, known answers | exact | the sin 3θ extractor returns exactly 0 at all computed orders for an S₃-equivariant map applied to a Z₂ point and an input along its reflection axis (stabilizer inclusion); and returns a nonzero value, at the order computed by hand beforehand, for an explicitly reflection-breaking, non-equivariant first-order perturbation of the Z₂ point | Node 3 (extractor only) |
| C5 Data reduction | floating point, reproduction | from PDG central masses with m_τ = 1776.93 ± 0.09 MeV propagated, θ₀ = arccos(c₃)/3 agrees with SM's stated observed 0.222225 ± 0.000006 within the propagated uncertainty; no comparison is made with the predicted A² = 2 or θ₀ = 2/9 | Node 1 values only |
| C6 Arithmetic class, both directions | exact | positive: a constructed rational 3×3 symmetric matrix yields c₃ as an exact algebraic number (minimal polynomial computed); countercontrol: a construction with one transcendental entry (a rotation by angle 2/9 in E applied to a reflection-axis point) outputs c₃ = cos(2/3) exactly, showing the class boundary is real; the P6 corollary is checked against the theorem's statement | Node 4 |
| C7 Joint stabilizer, known answers | exact | with the symmetrized equivariant map fixed in the script before evaluation, two Z₂ inputs on distinct reflection axes have trivial joint stabilizer and, through a symmetrized equivariant map of the pair, output c₃ ∉ {±1}; two Z₂ inputs on the same axis have joint stabilizer Z₂ and output c₃ = ±1 | Node 5 joint test |

| Invariant asserted (§A.41) | Checkpoint |
| --- | --- |
| Orbit of v ↔ (μ, A², c₃) exactly | C1 |
| Stabilizer inclusion under equivariance, and its failure without equivariance | C2 |
| Off-axis selection needs an interior zero of ∂V/∂c₃, whose location is a coefficient ratio | C3 |
| The sin 3θ extractor returns 0 for reflection-invariant inputs and nonzero for a reflection-breaking input at the hand-computed order | C4 |
| P5 reproduces the corpus's lepton values | C5 |
| The arithmetic class gives algebraic c₃, and a transcendental entry can give cos(2/3) | C6 |
| Joint stabilizer is the intersection of members' stabilizers | C7 |
| No manuscript, ledger or Issue text changed | `git diff --stat` of the result commit restricted to the result directory |
| No new premise adopted | §3 table unchanged between plan and result; reviewer check |

## 8. Scope and stops

**What a positive result establishes.** FIXED: that an existing object, under its stated conditions, determines the named invariant; not that the mechanism is physical, not that it reaches the magnitude, and not physical measurement sourcing. SHARP: exact requirements on any mechanism for the diagonal lepton channel under S₃.

**What it does not establish.** FREE-INPUT is relative to I1–I7 under existing premises: it is not impossibility for every observer-level extension or every future substrate posit (Bridge and no-go scope). Node 4 constrains the exact formula θ₀ = 2/9, not the empirical agreement. Nothing here grades SM's classification of the cluster; any bearing on SM §7.2 wording is recorded for the owner as a finding, with no manuscript edit.

**Stops.** (a) A node would need a premise not in §3 (including adopting [42] or an S₃-breaking observer class): record it as a labelled hypothesis and stop that node. (b) A void control: stop the affected verdict. (c) The inventory turns up an object whose E content cannot be read from its source: Verdict S UNDECIDED for that object, no reconstruction beyond the source. (d) Time cap reached: record the open nodes.

## 9. Budget

Executor: 90 minutes of paper work (Nodes 1–6, including Node 3d and the Node 5 joint test). Compute: one stdlib-only deterministic script (sympy permitted if present; otherwise ℚ(√3) arithmetic with `fractions`), under 10 s, implementing C1–C4, C6, C7, the Node 3b exact evaluations and the C5 floating-point comparison. No CI dispatch, no lattice runs. Reviewers: one independent plan review before execution and one independent result review.

## 10. Deliverables

In `verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/` (the predecessor's directory, currently on PR #1869's branch; placement per §A.36 with the round family):
- `SM-KOIDE-E-INVARIANTS-NEXT-PLAN.md`, `…-PLAN-REVIEW.md`, `…-RESULT.md`, `…-RESULT-REVIEW.md`;
- `check_koide_e_invariants.py`, with its reproduction command and expected exit status and final line stated in the result (§A.42 item 1).

Branch and writer (§A.45 rule 3, §A.51): none is assumed. The owner's authorization names the branch (PR #1869's branch `research/sm-axis-fraction-moments-1293-20261210`, or a new research branch from it linked to #1293) and the designated writer; no write starts before both are recorded and no conflicting writer holds that branch.

## Revision 1 (response to the independent plan review)

| Finding | Change |
| --- | --- |
| B1 (C4 and Node 3 built in the expected answer; cases under-specified; zeroth order) | Node 3 rewritten: verdict generated from the computation; both zeroth orders treated (3a S₃-degenerate A = 0, 3b Z₂ point); every case states the input's orientation relative to x₀'s axis (i, i′, ii, iii, iv); 3c reads the result against line 978 without a presumed outcome. C4 recast as a known-answer control of the sin 3θ extractor (zero for reflection-invariant input, nonzero at a hand-computed order for a reflection-breaking input). Invariant-table row restated. Question (b) reworded. |
| B2 (object-by-object Verdict S) | Node 5 gains a joint-content step over all coexisting combinations of fixed, parameter-free objects, with I3 × {I1, I2, I7} checked explicitly and every combination listed. Verdict S redefined on joint stabilizers; FREE-INPUT only if no combination has trivial joint stabilizer with fixed E content. New control C7 (joint-stabilizer known answers), added to the void rule and the invariant table. Question (d) reworded. |
| B3 (C5 compared with the prediction) | C5 now compares with SM's stated observed θ₀ = 0.222225 ± 0.000006 and Q to 0.001%, with m_τ uncertainty propagated, and is labelled a reproduction check of the data reduction only; no comparison with A² = 2 or θ₀ = 2/9. Node 1 text aligned. |
| R4 (arithmetic class) | Node 4 defines the class (output algebraic up to one common positive scale; covers √m- and m-eigenvalue readings and polynomial selection), states A > 0 and A³ = (A²)^{3/2} algebraic, writes out the P6 corollary, lists what is not excluded (transcendental entries, limits, 2/9 + O(g⁴)), and confines the exclusion to the exact equality at SM line 953 as a wording finding for the owner. Question (c) reworded. |
| R5 (sign convention) | Node 1 fixes A > 0 and θ ∈ [0, π/3], with the reason. |
| R6 (productivity test) | §4 adds the non-gem: FREE-INPUT that only restates the Layer 2(b) / bijection-level classification (SM lines 943, 1021) without a Node 3 or Node 4 output. |
| R7 (deliverables) | §10 states that branch and designated writer are named by the owner's authorization; none assumed. |
| Recommended: remainder order | Added as Node 3d (order and size of the first generic correction against the ±6×10⁻⁶ precision; whether the counting needs vanishing remainders or treats 2/9 as exact). No size is stated in advance. Budget raised from 75 to 90 minutes. |
| Non-blocking: C6 countercontrol | C6 gains a transcendental-entry countercontrol (rotation by 2/9 in E). |
| Non-blocking: degenerate quartic | C3 handles the flat-in-c₃ quartic explicitly. |
| Non-blocking: "independent empirical route" | §1 states that c₃ and A² from masses are retrodictions and the unit moves consistency only (§A.23). |

No probe output is quoted as an expected result; no premise was added.

## Revision 2 (response to the re-check of Revision 1)

- (a) C5: the Q clause is dropped (SM states no observed Q, only agreement with the predicted 2/3); Node 1 no longer evaluates Q. C5 compares with the stated observed θ₀ only.
- (b) Node 3b(iii): the complex amplitude enters a Hermitian generation matrix H = H₀ + g W(z); v is its real eigenvalue triple and sin 3θ is read from v by Node 1, with this output map fixed in the script before evaluation. C7's equivariant map is likewise fixed in the script before evaluation.
- (c) Node 3d: the remainder is reported as an order-of-magnitude estimate (C₂/d²)² under a stated O(1)-coefficient assumption, not as a computed size, since the counting does not fix its coefficient.
