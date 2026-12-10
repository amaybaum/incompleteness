# PHASE-FRINGE-1: can sharp native records on the real lift carry relative phase as an exact first harmonic?

Paper-only research plan, revision 1 (revision 0 is kept as `kinematics-phase.v0.md`). It executes
nothing, adopts no premise, changes no manuscript, Lean module or registry, and requests no merge.
Physical measurement sourcing remains NOT PASSED and is not tested here.

**Accountable Issue.** #866 (physical observable carrier and evolution selection), its observable-carrier
part: which native reads on the lift carry phase into records. Cross-links: #1217, #914. The unit is not
under #1059: no exponent is varied or selected.

**Goal link (§A.47).** #914 → #866. For each fixed class of sharp reads on the corpus's single-mode real
lift, under the unit-local law H-G, the unit decides whether a record–record probability can depend on
the accumulated phase nθ as an exact first harmonic α + β cos(nθ − φ₀) with β ≠ 0. For #866 planning:
- a Class-B EXCLUDED result would mean that, on this fixture, finite-resolution two-tick sharp reads are
  not a carrier of first-harmonic phase dependence;
- a Class-B ATTAINED result would name a concrete finite-resolution carrier whose physical sourcing could
  then be asked for.

Neither outcome is predicted. The unit does not decide whether quantum mechanics emerges. It selects no
evolution: coherent-evolution selection is suspended (owner, #914 c.7452910415). It is not revised once
results are in.

Paths are at `origin/main` `38e846035`. `R/` stands for `verification/programmes/oi-qm/reconstruction/`.

***

## 1. Question

**Fixture F1** (as in `R/phase-complex-amplitudes-914-20261202/PLAN.md` l.210): one site, with
F(u, v) = (v, a v − u), a = 2 cos θ ∈ (−2, 2) and θ/π irrational.

**Law H-G.** The centred Gaussian with the Lemma R1 covariance s·[[1, a/2], [a/2, 1]], s > 0.

**Fringe.** F_{A,B}(φ) = Pr(record at tick 0 ∈ A, record at tick n ∈ B), with φ = nθ mod 2π. Since θ/π is
irrational, these angles are dense, and F_{A,B} is extended to the whole circle by continuity. Pr(A) does
not depend on φ, so the joint and the conditional probabilities are first harmonic together.

**Q.** For each read class below, does some pair (A, B) in the class satisfy
F_{A,B}(φ) = α + β cos(φ − φ₀) with β ≠ 0?

The target is harmonic content with any β ≠ 0, not visibility. The two-level law (1 + cos φ)/2 has full
visibility, so a target fixed only by β is strictly weaker. The read classes:

- **Class A (single-slice, finite resolution).** A and B are finite unions of intervals in the current
  value v. Interval endpoints are arbitrary reals, and unbounded intervals are allowed.
- **Class B (two-slice, finite resolution).** Two consecutive current-slice reads give the pair
  (φ(t−1), φ(t)) = (u, v).
  - *Cells.* The grid has spacing ℓ_s on each axis and offset 0, so its lines are u = jℓ_s and v = jℓ_s
    for integers j with |j| ≤ M. Cells are the half-open rectangles between grid lines. The outermost
    cells are unbounded half-strips or quadrants.
  - *Read sets.* A and B are finite unions of cells. The only parameter is κ = ℓ_s/√s, with M finite but
    arbitrary.
  - *Scope of a verdict.* EXCLUDED is claimed for every κ > 0 and M if proved so. Otherwise it is
    claimed for the stated κ and M.
  - *Subclasses.* They are preregistered, and each receives its own label:
    - **B1:** A and B are single cells.
    - **B2:** finite unions in generic relative position, meaning no two singular events (§4, P3) occur
      at the same angle.
    - **B3:** general finite unions.
  - The pairing of S-L7's consecutive reads with resolution ℓ_s is this unit's construction. S-L7 itself
    concerns linear-readout brackets and says nothing about resolution.
- **Class C (two-slice, unrestricted).** A and B are measurable regions of the (u, v) plane.

**Why this question.** On the lift, relative phase is the J_F-rotation angle, unique given LIN and LIFT
(`R/complex-carrier-20261126/REPORT-r2.md` Theorem 1). Classical quadratic readouts already give cosine
fringes:
- the two-path energy fringe (`R/two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md`);
- I₃ = 0 (`6-BOUNDARIES-RESULT.md`);
- the conditional energy contrast (2/π) sin φ under a sharp half-circle marker read
  (`R/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md`). That contrast is an exact
  first harmonic, but it is an energy contrast, not a record–record probability.

The corpus has not analysed record–record probabilities for sharp reads:
- the two-path event law is unscored;
- energy-only detectors sit √2 − 1 from the exclusive event law
  (`R/native-preparation-quantum-behaviour-914-20261202/3-INDIVIDUAL-DETECTION-RESULT.md`);
- on Z₈ an exact first harmonic with rational probabilities is excluded
  (`R/repeatable-control-limits-914-20261208/OI-SCALE-1-ENVIRONMENT-ACCESS-RESULT.md` l.60).

On the continuum side: A1 is retired (#1169 c.7270129153), and Main's posit ledger leaves the substratum's
cardinality open. The continuous laws and the irrational θ used here come from LIFT (posited) and from the
choice of fixture. A1's retirement only removes the conflict a continuum description would have had with
total finiteness. Ledger item (xiii) still gives the lattice model a finite site alphabet.

Class A and Class C are settled by short preamble arguments (P1, P2). The open part is Class B.

## 2. Prior results and what is not reopened

Corpus searches covered: phase, complex, J_F, vacuum, fringe, harmonic, Mehler, Hermite, Sheppard, Price,
orthant, bivariate Gaussian, unistochastic, Renou, rebit, epistricted, simplex-embeddable, monomial,
APPROX, K2 and coherent. They found no prior analysis on F1 of a pair of record reads.

| Record | Result | Role here |
| --- | --- | --- |
| `R/complex-carrier-20261126/REPORT-r2.md` | J_F exists iff E > 0, unique; it fails in the parabolic case | defines φ; K-PAR |
| `R/phase-complex-amplitudes-914-20261202/RESULT.md` | Lemma R1; F1–F6; vacuum selection reduces to H-SAT; NS-4 (product Haar lifts to the discrete uniform law) | law family; vacuum selection **not reopened** |
| `R/complex-phys-1217-20261130/REPORT.md`, `PRESERVATION.md` | SEL-NONE at the lift; SELECTED-MODULO at Λ-C | real-vs-complex **not reopened** |
| `R/p2-min-20261127/REPORT-r2.md` §3.4; `R/smd-sourcing-20261126/REPORT.md` Thm P | P2-MIN: covariance level only. Theorem P: needs Z^d with TP | neither sources H-G on F1 |
| `R/mechanism-1-20261107/DESIGN.md` Thm W; `R/quarter-phase-feedback-20261107/RESULT.md` | stabilizer instruments at odd q; no quarter phase at q = 2 | **not reopened** |
| `R/ctrl-coh-865-20261207`, `-2-`, `-3-` | polytope ⇒ finite group (kernel); VANISH as approximation only; CTRL-COH-3 official verdict VOID | **not reopened** |
| `R/opres-20261121/NOTE.md` | non-monomial unitary needs a coherence creator and detector | record level only here |
| `R/c-menu-and-native-mechanism-914-20261204/01-C-MENU-RESULT.md` | halted on a red control caused by a wrong expectation; established that restricted access to a classical carrier already fails simplex-embeddability | contextuality is not the criterion here |
| `R/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md` | the sharp half-circle marker gives the exact first-harmonic energy contrast (2/π) sin φ | distinguished: energy contrast vs record probability |
| two-path, native-preparation, OI-SCALE-1 records | as in §1 | the gap addressed |
| `verification/programmes/oi-qm/born/*` (#1059) | exponent rigidity; BORN-GEOM | **not touched** |
| `R/measurement-record-formation/amendments/MR-star.md` S-L7 (l.603ff) | current-slice reads isotropic; consecutive reads conjugate (conditional on access) | defines Classes A and B |

Excluded by the brief or by owner decision: collision-routing feedback, scale-dependent restrictions,
native controlled-operation sourcing, coherent-evolution selection. The two-path fixture is **not**
analysed here. Its law is a fixed incident energy with uniform phase, and H-G is not extended to it.

## 3. Inputs and premises (no new premise adopted)

| Id | Statement | Status | Used in |
| --- | --- | --- | --- |
| LIN | linear update on the lift | A5, a named conditional assumption (Main §3.3) | all |
| LIFT | the real observer-level lift exists | posited; the approximate-LIFT record on `main` (landed by PR #1636) does not source it | all |
| H-G | the background on F1 is the centred Gaussian with Lemma R1 covariance | posited for this unit only, not adopted, not sourced (see note) | Classes A, B |
| S-L7 | current-slice reads; consecutive reads conjugate | conditional on access (MR★) | Classes A, B |
| ℓ_s | finite read resolution, grid as in §1 | posited (phase-complex NS-4); the pairing with S-L7 is this unit's construction | Classes A, B |
| θ/π irrational | dense phase sampling | choice of fixture | all |

**Note on H-G.** Neither corpus result sources H-G: Theorem P needs Z^d with TP, and P2-MIN works at
covariance level only. With θ/π irrational, the F-stationary laws on F1 are exactly the laws that are
radial in J_F-adapted coordinates: invariance under an irrational rotation extends to all rotations by
weak-* continuity. The orbit average of the lifted product-Haar law is radial and not Gaussian. H-G
therefore selects one radial profile from a family the dynamics leaves free, without a corpus source.

**Conditional clause.** Every verdict string carries this clause literally: "on F1, conditional on LIN,
LIFT and S-L7, under H-G [omitted for Class C if N8 holds], for read class X; not a physically qualified
phase comparison."

## 4. Method (paper first)

- **P0. Fixture and reduction.**
  - Map F to the rotation R_θ in J_F-adapted coordinates, and state the stationary family (radial laws).
  - Show F_{A,B}(φ) = μ(A ∩ R_φ⁻¹B).
  - For Class A, (V₀, V_φ) is bivariate Gaussian with correlation cos φ; check E[V₀V_φ] = s cos φ.
- **P1. Preamble: Class A, by Price's identity.**
  - By Mehler, F(φ) = G(cos φ). F is first harmonic iff G is affine on [−1, 1], iff c_j(A)c_j(B) = 0
    for every j ≥ 2. The two directions are written separately (§A.34).
  - Price: G′(ρ) = Σ_{i,k} ε_i δ_k φ₂(a_i, b_k; ρ), summed over the interval endpoints of A and of B.
  - Multiply by 2π√(1−ρ²) and let ρ → 1⁻. Terms with a_i ≠ b_k vanish faster than any power of 1 − ρ.
    The terms with shared endpoints sum to a function analytic at ρ = 1. The right-hand side
    2πβ√(1−ρ²) has a nonzero √(1−ρ) term unless β = 0.
  - Conclusion as expected: EXCLUDED, for all endpoints, unbounded intervals and every s. The executor
    re-derives it, and the non-indicator countercontrol K-NI must pass.
- **P2. Preamble: Class C.**
  - The pair is A = {u′ > 0} (a half-plane in adapted coordinates) and B = {r < R(α)} with
    Γ(R(α)) = c(1 + cos α)/2, 0 < c < 1, where Γ is the radial CDF. It gives
    F(φ) = c(π + 2 cos φ)/(4π).
  - N8: the construction works for every radial law with continuous Γ. Record whether this removes
    H-G from the Class-C statement.
  - Then decide law robustness (§5). Cone pairs (unions of sectors at the origin) are scale invariant,
    so first decide whether any cone pair attains an exact first harmonic. For arcs on the circle this is
    the condition â_k b̂_k = 0 for every |k| ≥ 2. If none does, decide whether any other pair attains it
    for every s, or record OPEN.
- **P3. Class B (core).**
  - *Primary route, the singular-event reduction.* A first harmonic is real-analytic in φ. List the
    angles φ* at which R_φ⁻¹B and A have a singular configuration: a vertex of one on an edge line of the
    other, or two edges parallel or collinear. At each φ*, compute the leading local non-analytic term of
    F (a kink |φ − φ*|, a jump in F″, or similar) together with its coefficient.
  - *Exclusion.* One uncancelled nonzero term excludes the pair.
  - *Construction.* Look for designs in which every term cancels, for example pairs symmetric under
    reflection or under rotation by π. A design so found is then checked against the full polar-Fourier
    condition F̂(k) = ∫ γ(r) r â_k(r) b̂_k(r)* dr = 0 for every |k| ≥ 2.
  - *Order.* B1 first (decided for every κ, or for a stated κ), then B2 (in generic position the singular
    terms cannot cancel each other, so EXCLUDED follows from one nonzero term per event), then B3
    (best effort).
- **P4.** Run the controls (§6). Verdict lines are generated from the per-class table of §5.

Compute: none. Symbolic identities are stated in RESULT.md, and no `comp/` directory is added (§A.28). Any
private probe uses a uniquely named scratch subdirectory and is diagnostic only. Floating point certifies
no zero.

## 5. Preregistered decision rule

**Classes A and B, and each of B1, B2, B3.** Every pair is built from the class's own read cells, so it is
native by construction.
- **ATTAINED:** an exact pair with β ≠ 0, verified by exact algebra.
- **EXCLUDED:** a proof that covers the whole class, with both directions of the P1 criterion checked
  and K-NI green.
- **OPEN:** neither, within the cap. The record states the strongest partial result and the exact gap.

**Class C.**
- **ATTAINED-LAW-ROBUST:** some pair gives an exact first harmonic for every s > 0 of the Lemma R1 family.
- **ATTAINED-LAW-TUNED:** exact attainment holds only for particular s. The P2 pair is tuned to one s
  through Γ.
- **EXCLUDED** or **OPEN**, as for Class A.

The label names differ from phase-complex's REPRESENTABLE-ONLY, which has a different meaning there.

**VOID.** If any control guarding a class is red, no label is printed for that class.

**Headlines.** Each is generated by first match, and each string carries the conditional clause of §3.
1. If any of A, B1, B2 or B3 is ATTAINED: "[clause] a pair of finite-resolution sharp reads in class X
   gives an exact first-harmonic dependence on the accumulated phase."
2. Else, if A, B1 and B2 are EXCLUDED: "[clause] no pair of finite-resolution single-slice reads, and no
   pair of two-slice reads in subclasses B1–B2 [and B3 if EXCLUDED], gives an exact first harmonic; Class
   C: [label]; the linear readout E[v₀vₙ] = s cos(nθ) is exactly first harmonic."
3. Else: "[clause] undecided at finite resolution", followed by the per-class labels.

No headline asserts what a first-harmonic law requires; it states only which classes attain one.
Approximate attainment is reported as a separate statement and never as attainment.

## 6. Controls and invariant→checkpoint table

| Control | Fixture | Green when | Guards |
| --- | --- | --- | --- |
| K-QUBIT (positive, criterion) | two-level amplitude, (1 + cos φ)/2 | the P1 criterion returns first harmonic | P1 |
| K-LIN (positive, non-indicator) | E[V₀V_φ] | equals s cos φ, exactly first harmonic | P0, P1 |
| K-NI (countercontrol to each EXCLUDED proof) | f = g = x | the same argument does not exclude it (Price gives G′ ≡ 1) | A, B |
| K-SIGN (countercontrol) | A = B = {v > 0}, a Class-A member since 0 is a grid line | Sheppard: 1/4 + (2/π²) Σ_{m odd} cos(mφ)/m²; the coefficient at k = 3 is 2/(9π²) ≠ 0 | A |
| K-SQ (order countercontrol) | moment E[V₀²V_φ²] | 2 + cos 2φ (times s²) is classified as not first harmonic. A moment, not a record probability; the J_F intensity is conserved on F1 | P1 |
| K-POLAR (positive method control) | the polar-Fourier formula of P3 | reproduces the K-SIGN coefficients (embedded as the two-slice region {v > 0}) and the P2 identity | B |
| K-CELL (Class-B countercontrol) | one bounded cell against itself | F̂(k) = ∫ γ r abs(â_k)² dr > 0 for some abs(k) ≥ 2, shown exactly | B |
| K-CARDIOID (attainment) | the P2 pair | the exact identity re-derived | C |
| K-TR (symmetry identity) | n ↦ −n (F⁻¹) | F_{A,B}(−φ) = F_{B,A}(φ) holds, and labels are unchanged under swapping A and B | all |
| K-PAR / K-HYP | one site with a = ±2 (fixture F3′, the parabolic case of Theorem 1; not the corpus F3); one site with abs(a) > 2 (F4) | at a = ±2 a rank-one stationary Gaussian exists (supported on u = ±v), but J_F does not exist, so no φ and no fringe is reported; F_{A,B} is n-independent (a = 2) or of period 2 (a = −2). For abs(a) > 2 the only stationary centred Gaussian is the point mass at 0. Nothing is reported on either | P0 |
| K-EXACT (requirement) | every ATTAINED or EXCLUDED | proof or exact algebra | all |

| Invariant asserted | Checkpoint |
| --- | --- |
| H-G is F-stationary on F1 | P0: F C Fᵀ = C by hand |
| the stationary family is the radial laws | P0 lemma (irrational rotation, weak-* continuity) |
| φ is the J_F angle | P0: adapted coordinates map F to R_θ |
| criterion holds in both directions | P1: two lemmas |
| classes, cells, subclasses and κ fixed before results | §1 text unchanged in RESULT (diff) |
| label rules fixed before results | §5 text unchanged in RESULT |
| no premise adopted | premise table reproduced in RESULT with statuses unchanged |
| cap respected | start and stop times recorded per stage |

## 7. Scope and stops

**What a label establishes.** A positive label establishes only the stated fringe for the stated reads on
F1, under the stated law. It sources no read, law, detector, event exclusivity or Born rule, and it does
not select complex over real.

**What EXCLUDED covers.** EXCLUDED covers only its class, fixture and law. It does not cover non-Gaussian
radial laws (except where N8 applies), reads at more than two ticks, unsharp readouts, multi-mode
carriers or other dynamics.

Representing a quantum fringe is not deriving it (§A.29). Every result is a paper derivation on the
consistency axis (§A.23).

**Stops.**
- A red control voids the classes it guards.
- Cap reached: label the class OPEN.
- A step needs a premise outside §3: stop and report.
- Any extension to the two-path fixture, multi-mode carriers, exponents, events or native operations:
  stop, as out of scope.

## 8. Budget

**Cap: 120 min of executor paper work.**
- P0–P2 preamble and K-PAR: 20 min.
- B1: 30 min.
- B2: 45 min.
- Controls and RESULT: 10 min.
- B3: best effort in the remaining 15 min.

B1 and B2 are the committed deliverable. Compute: none. Reviewers: one independent non-author result
review. Execution needs the owner's approval of this revision after plan review.

## 9. Deliverables

`verification/programmes/oi-qm/reconstruction/phase-fringe-866-<date>/` (§A.36):
- `PLAN.md`: this plan as accepted;
- `RESULT.md`: the per-class and per-subclass table, controls, verdict lines with clauses, and gaps.

***

## Revision 1 (response to the independent plan review, ACCEPT WITH REQUIRED CHANGES)

- **B1.** K-NULL replaced by K-PAR and K-HYP. At a = ±2 a rank-one stationary Gaussian exists, and only
  J_F fails. The one-site fixture is renamed F3′ (the parabolic case of Theorem 1), distinct from the
  corpus F3.
- **B2.** The tailoring rule is removed. Classes A and B are native by construction. Class C uses the law
  robustness criterion across the Lemma R1 family: ATTAINED-LAW-ROBUST or ATTAINED-LAW-TUNED, renamed to
  avoid phase-complex's REPRESENTABLE-ONLY.
- **B3.** Every headline string carries the conditional clause (F1, LIN, LIFT, S-L7, H-G, read class).
  The "needs" claim and "must be sourced from" are removed.
- **B4.**
  - H-G is restated as unit-local, not adopted and unsourced; the attribution to P2-MIN is removed.
  - The radial stationary family is stated in P0.
  - The A1 sentence is corrected: A1 is retired (#1169 c.7270129153); the continuum comes from LIFT and
    the fixture; item (xiii) keeps a finite alphabet.
- **B5.** P5 is dropped. H-G is not extended to the two-path fixture, whose law is a fixed energy with
  uniform phase.
- **B6.** Added K-POLAR (method), K-CELL (Class-B countercontrol), K-LIN, and K-NI for every EXCLUDED
  proof.
- **B7.**
  - Class A (Price) and Class C (P2) become preamble results.
  - Class B gets exact cell definitions, the parameter κ, preregistered subclasses B1–B3 and the
    singular-event route.
  - Cap: 120 min, with B1 and B2 as the deliverable.
- **Non-blocking.**
  - K-HBT is renamed K-SQ, with the intensity note.
  - K-SYM is replaced by K-TR (n ↦ −n).
  - `3-ERASURE-BOUND-RESULT.md` is cited and distinguished, and the choice of harmonic content over
    visibility is justified.
  - A5 wording follows Main §3.3. LIFT cites the record, not the PR.
  - C-MENU's halt and CTRL-COH-3's VOID are noted.
  - The joint/conditional equivalence is stated.
  - N8 is recorded; K-ENERGY is dropped as redundant; `comp/` is removed; the yield line is added to the
    Goal link.
