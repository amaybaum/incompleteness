# NGK2: which DIM-1 native gates can serve as the K2 controlled operation

Paper plan, Revision 1, draft for owner decision. Base: `origin/main` at
`38e8460358ac91c4408cd7b5dde82321aad001bb`. All paths below are at that commit.
R = `verification/programmes/oi-qm/reconstruction`. The previous text is kept as
`native-controlled-ops.v0.md`. Revision 1 needs a fresh independent review of §2, §6 and §7
before freeze.

## Revision 1 (response to the independent plan review, ACCEPT WITH REQUIRED CHANGES)

- **F1.**
  - Q-a now conjectures the two-sided family 𝒢₀′.
  - Lemma L1 (left local maps preserve 𝒢) and Lemma L2 (`H = (reflY⊗I)∘cnot` is not in the
    one-sided family) are added to §2.
  - The det-split expectation and the "16" figure are deleted.
  - The reviewer's count of 32 distinct members of 𝒢₀′ was replayed as a scratch diagnostic. It is
    not evidence and is recomputed exactly in node 3.
- **F2.** There are now four exclusive labels: (i), (i′), (ii) and (iii). Label (ii) requires that
  a menu-invariant cone exists and states which relabellings A count. Verdicts are reported on two
  axes with a fixed precedence. A partition checkpoint is added.
- **F3.** Node 4(ii) keeps only the direction "cnot lies in the closed semigroup of the conjugated
  menu". It records that only control-side relabelling is available.
- **F4.**
  - S1, S2 and S4 are cited as the DIM-1 §Q kernel theorems.
  - The new steps (a)–(d) are listed with their evidence layers.
  - §3, §4, node 1 and the §8 stop are corrected.
- **F5.** C6 now tests closure under V4⊗V4 conjugation, under inversion, and under left and right
  local composition.
- **F6.** C3 is a known-answer test of the d = 1 solution set.
- **F7–F12.**
  - The solution-space dimension is a measurement; no number is assumed.
  - C1 is recast as the false-positive countercontrol, and C2 gains a matched negative case.
  - C4 is relabelled as a cited format control.
  - C7 uses a Pythagorean angle, and C8 a canonical serialization.
  - The §A.41 positivity row is split.
  - The claim about what the K1 selector consumes is corrected.
  - Node 0 reuses NB-1's literature positioning and adds de la Torre et al. 2012.
- **Non-blocking.** §2 now states that Entangling is not part of 𝒢 and that every member of 𝒢₀′
  is a signed permutation (#1509).

## Revision 2 (response to the re-check of Revision 1)

- **R1.** C2's matched negative is now `G²(prodState xplus z3)` with `G = cnot∘(I⊗rotLin π)`, i.e.
  cnot, `actT (rotLin π)`, cnot. It must be nonnegative on the same rational test pairs.
- **R2.** C6 now applies to the node-3 output 𝒢, not to the over-set 𝒢₁.
- **R3.** C3's scope is narrowed to the exact linear-solve stage, and "direct enumeration" is replaced
  by "direct linear solve".
- **§2 note.** The re-check finds that Q-a's open content is the non-unitary remainder of node 2.

## 1. Goal link and accountable Issues

- **Goal link (§A.47).** #914 → #865 (status source: #914 matrix rows 4 and 5, O-K2). The work
  decides whether a reversible controlled operation meeting DIM-1's native-gate hypotheses also
  meets what the K2 selectors consume. If not, it decides which extra condition a native source
  would have to supply. It decides neither native availability nor whether quantum mechanics
  emerges.
- **Accountable Issue:** #865 (O-K2 row).
- **Cross-links:**
  - #868 (K2 results);
  - #1509 (OPRES): every member of 𝒢₀′ is a signed permutation of the 16 table entries, i.e.
    monomial;
  - #1236 (TUNE-1): paused and not reopened.
- **Authorization:** none. #865's paper-only grant covers only the Yang–Mills question under
  PO-1102 workstream E. This plan needs its own owner authorization.

## 2. Question

**Definition.** Let 𝒢 be the set of linear automorphisms `G` of `W 3` that satisfy
`NativeGate (eball 3) z3 nflip G`. Its clauses are `frame`, `posFwd`, `posInv`, `relT` and
`relC` (`verification/lean-mathlib/OIBridge/CompositeDimension.lean` §B). Here
`z3 = e₃` and `nflip = diag(1,−1,−1)`. `Entangling` is **not** a clause of 𝒢. Whether every
member is entangling is recorded in node 3 as a by-product.

Let V4 = {diag(±1,±1,1)}. These are the ball isometries that fix ±z and commute with `nflip`.

**Exact lemmas, stated before execution.**
- **L1.** For L_C, L_T, L′_C, L′_T ∈ V4, the gate `(L_C⊗L_T) ∘ cnot ∘ (L′_C⊗L′_T)` is in 𝒢.
  - Frame: each L fixes ±z.
  - `relT` and `relC`: each L is diagonal and so commutes with `nflip`.
  - `posFwd` and `posInv`: local ball isometries preserve the product set and `maxCone`, and
    `cnot` satisfies both clauses (`nativeGate_cnot`).
- **L2.** `H = (reflY⊗I) ∘ cnot` is not of the form `cnot ∘ (L_C⊗L_T)`. The map `cnot⁻¹H` is
  diagonal on Pauli products with sign −1 exactly where the control factor of `cnot(P)` is Y.
  The sign is +1 at `X⊗I` and `I⊗Z` but −1 at `X⊗Z`, because `cnot(X⊗Z) = −Y⊗Y`. A diagonal
  local product would give `X⊗Z` the product sign +1.

**(Q-a).** Is 𝒢 exactly
𝒢₀′ = { (A⊗B) ∘ cnot ∘ (A′⊗B′) : A, A′, B, B′ ∈ V4 }?

**(Q-b).** For each `G ∈ 𝒢`, call a set K ⊆ `W 3` a *candidate cone* if it contains every ball
product, is closed under addition and nonnegative scaling, and lies inside `maxCone (eball 3)`.
The *menu* is {G, `actT cycEquiv`, `actT (rotLin t)` for every t}. Assign exactly one of the
following labels:

- **(i)** No candidate cone is forward-invariant under G alone.
- **(i′)** Some candidate cone is G-invariant, but no candidate cone is menu-invariant. This is
  the joint obstruction that K2Guard exhibits for cnot together with `actT reflY`.
- **(ii)** Some closed candidate cone is menu-invariant, and every such cone equals
  `(A⊗I)·Q3` with A ∈ O(3) acting on the control. Orientation-reversing A, a partially transposed
  copy of Q3, counts and is reported separately as (ii−). Proper A is reported as (ii+).
- **(iii)** Some closed menu-invariant candidate cone is not of the form in (ii).

Only control-side relabelling enters (ii). A local `A⊗B` that commutes with `actT cycEquiv` and
every `actT (rotLin t)` has B = ±I, and −I does not fix z (§5 node 4). A member without a
certificate is labelled `undecided`.

**Why this question is next for the lane.**
- The Native-Y result gives a classical write `U_4(z).A = cs` into a zero-ready slot
  (`R/observer-sourcing-results-914-20261209/NATIVE-OPERATIONS-NEXT-RESULT.md`). A classical
  write can address at most DIM-1's frame clause.
- What K1 consumes:
  - `three_of_nativeGateOf` (`K1Bridge.lean` l.138) consumes `NativeGateOf` relative to `avail`
    together with `EntanglingOf`;
  - K2Guard's `three_of_nativeGate_of_two_le` consumes `NativeGate` with 2 ≤ d.
- What K2 consumes:
  - `pairCone_eq_Q3_of_drive_maxCone` (`EqvK2MaxCone.lean:153`) consumes the specific `cnot`,
    together with all target rotations and the cycle;
  - the finite-menu forms (`R/k2-finite-gates-868-20261209/RESULT.md`) also consume the specific
    `cnot`.
- Why it is open:
  - Nothing on `main` relates 𝒢 to the K2 selectors beyond K2Guard's single joint-menu
    obstruction.
  - DIM-1's own result lists uniqueness of the d = 3 gate up to local frame symmetries as open
    (`R/round-dim-1-dimension-selector/result.md`).
- Already settled by the kernel, recorded as a corollary rather than a finding:
  `cnot ∘ actT reflY ∈ 𝒢` by L1. Its square applied to `prodState xplus z3` is K2Guard's chain,
  with value −1/2. That member is therefore (i), as a corollary of `K2Guard.chain_value` and L1.
- What remains open:
  - completeness of 𝒢₀′. Per the re-check, the open content is the non-unitary remainder of node 2.
    Among unitary channels the clauses force `CNOT·D` with D ∈ {I, Z_T, Z_C, Z_C Z_T} up to phase, which
    is inside 𝒢₀′. Within cnot∘(Pauli-sign maps), sampled exclusion left only 𝒢₀′; this is a reviewer
    diagnostic, not evidence. What is open is positive-on-products maps outside these families and any
    continuous residual;
  - the exact label of every other member;
  - whether an explicit condition separates (ii) from the other labels.

## 3. Prior results and what is ruled out

| Record (at base) | What it establishes | Use here |
|---|---|---|
| `R/k2-finite-gates-868-20261209/RESULT.md` | {cnot, target cycle, `R_α`}, α/2π irrational: a closed invariant candidate cone equals Q3. The quarter-turn menu leaves a proper closed cone (paper argument) | cited paper control (C4) |
| `R/two-operation-k2-868-20261209/RESULT.md`, `TwoOperationK2.lean` | {cycle, controlled `V_z`} selects `K̄ = Q3` | Lemma S0: `diag(I,V_z)` is the identity on the four z-corner tables. Classical writes bear only on the CNOT route |
| `CompositeDimension.lean` §B, §K–§P (DIM-1) | `nativeGate_cnot`, `entangling_cnot`, `not_entangling_one`, `nativeGate_cnot1` | 𝒢 is nonempty; d = 1 known answer (C3) |
| `CompositeDimension.lean` §Q, kernel, 2 ≤ d | S1 `corner_form`, `gate_corner`, `gate_corner_symm`, `Mfwd_Minv`, `Mfwd_homMap`, `lor_cornerMap`, `gate_corner_neg`; S2 `gt_center`, `gt_tangent_corners`, `gt_sphere`, `gt_sphere_corner`; S4 `Phi_sphere`, `Phi_center(_all)`, `blockData_of_nativeGate` | kernel inputs to nodes 1–2 |
| `NativeGateBall.lean`, `R/round-nb-1-native-gate-ball/` (result, preregistration l.169–171) | dimension-free core in the kernel; literature positioning | input; node 0 reuses the positioning |
| `K2Guard.lean`, `R/round-k2-guard-1-interface/result.md` | no candidate cone is invariant under cnot and `actT reflY` jointly (chain value −1/2) | C2; corollary in §2 |
| Native-Y result (above) | classical write `cs` at a fixed receiver | not reopened; frame clause only |
| `R/controlled-transfer-914-20261208/RESULT.md`, `R/native-two-use-868-20261208/RESULT.md` | affine-record obstruction; pair-source stop; two-use closure criterion | not reopened |
| `R/ctrl-coh-865-20261207/` and its `-2-`, `-3-` units; `FrozenSourcing.lean`; #914 rows 8–9 | finite carrier or polytope quotient implies a finite coherent group; phase and dense ceilings | exact native realization on finite carriers is closed; no native construction is built here |
| `R/native-y-continuation-20261024/` (v13–v15) | construction-scoped obstructions | not reopened |

Not planned:
- the collision-routing and scale-dependent studies;
- any native construction;
- approximation or finite-precision bounds;
- phase or rotation sourcing, which belongs to the amplitude/phase lane.

## 4. Inputs and premises (no new premise adopted)

| Item | Role | Status |
|---|---|---|
| `eball 3`; product composite tests (`W 3`, `maxCone`) | DIM-1/K2 premises | posited, unsourced for OI |
| `nflip` as the common NOT on both copies | identical-copy covariance | open (NB-1) |
| `NativeGate` clauses | define 𝒢 | hypotheses of kernel theorems, not OI premises |
| K2 cone hypotheses; `cycEquiv`, `rotLin t` | selector hypotheses | hypotheses; native availability open |
| DIM-1 §Q block reduction (S1, S2, S4) | nodes 1–2 | kernel-checked for 2 ≤ d |
| Any step taken from NB-1's written proof beyond §Q | nodes 1–2, only if needed | paper; must be flagged where used |

No posit, mechanism or selection principle is adopted. A separating condition found in node 5 is a
mathematical characterization of a subset of 𝒢. It is not adopted as a premise (§A.29, §A.50
item 6).

## 5. Method (depth-first nodes; §A.31)

**Productivity test, fixed in advance.** The unit is a gem if it yields either:
- (a) an exact classification of 𝒢; or
- (b) a member of 𝒢 other than the L1/K2Guard corollary whose label differs from cnot's, together
  with a stated condition on G that is necessary for (ii) and holds for cnot.

Re-deriving the K2Guard corollary alone is a non-gem and is recorded only.

0. **Literature, at most 15 min.**
   - Cite and reuse NB-1's positioning (preregistration l.169–171): Krumm–Müller, Al-Safi–Richens
     and Barnum–Wilce.
   - Confirm the hypotheses of each of the following:
     - Müller–Masanes, NJP 15, 053040 (2013);
     - Krumm–Müller, npj Quantum Inf. 5, 7 (2019);
     - Al-Safi–Richens, NJP 17, 123001 (2015);
     - de la Torre–Masanes–Short–Müller, PRL 109, 090403 (2012).
   - Record whether any of them classifies a single discrete gate under product-only positivity. If
     one does, nodes 1–3 become a hypothesis-transport check.
1. **Node 1, corner slices.**
   - *Kernel input.* `gate_corner`, `gate_corner_symm` and `Mfwd_Minv` give the controlled form
     and a target map M₀ that is a Lorentz-cone automorphism with an inverse. `Mfwd_homMap` gives
     M₀ commuting with N. `gate_corner_neg` gives the −z slice as N M₀.
   - *Paper.* (a) M₀ is a ball isometry: a cone automorphism fixing (1,0) lies in O(3).
   - *Exact algebra.* (b) M₀ ∈ V4.
2. **Node 2, control-tangent block.**
   - *Kernel input.* `gt_center`, `gt_tangent_corners`, `gt_sphere`, `gt_sphere_corner`,
     `Phi_sphere`, `Phi_center(_all)` and `blockData_of_nativeGate`.
   - *Paper plus exact.* (c) Determine the full control-tangent block, not only the p ≤ 1
     consequence.
   - *Exact.* Compute the solution space of `frame`, `relT` and `relC` in rationals (sympy),
     recording its dimension as a measurement. Substitute nodes 1–2 into it.
   - *Paper, semialgebraic.* (d) Pin the remaining parameters by `posFwd` and `posInv`, using
     necessary conditions on an explicit finite set of axis products.
   - *Output.* A finite list 𝒢₁ ⊇ 𝒢 with a written completeness argument, or a continuous residual
     family recorded exactly, which leads to PARTIAL.
3. **Node 3, membership.**
   - *Exact algebra* for `frame`, `relT` and `relC` on every element of 𝒢₁.
   - *Paper proof* of `posFwd` and `posInv` per element: by L1 for members of 𝒢₀′, directly
     otherwise; or an exact exclusion witness.
   - Record the exact count of distinct members, whether 𝒢 = 𝒢₀′, and whether every member is
     `Entangling`.
4. **Node 4, labels per member.**
   - **(i).** Exact witness: a product, a power k, and rational product effects with a negative
     `prodEffVal` at `G^k(product)`.
   - **(i′).** A G-invariant candidate cone (for example the cone generated by the G-orbit of the
     products, shown to stay in `maxCone`), together with an exact witness that no candidate cone
     is invariant under the menu. The witness is a product, a word in the menu, and a pair of
     rational effects with a negative value. Words use rational angles from Pythagorean triples.
   - **(ii).** Exhibit A on the control with
     `cnot ∈ cl.semigroup⟨(A⊗I)⁻¹ G (A⊗I), actT cycEquiv, actT (rotLin t)⟩`. Then every closed
     menu-invariant candidate cone K gives a closed cone `(A⊗I)⁻¹K` that is invariant under cnot and
     the full drive, and `pairCone_eq_Q3_of_drive_maxCone` gives `(A⊗I)⁻¹K = Q3`. The proof of
     existence is that `(A⊗I)·Q3` is menu-invariant.
     - Only control-side A is available: if `A⊗B` commutes with every `actT (rotLin t)` and with
       `actT cycEquiv`, then B = ±I, and −I does not fix z.
     - For members related to cnot by a left or right local map on the target, use forward powers
       and limits of `rotLin t` (V4's proper element `rotLin π`) and the cycle.
   - **(iii).** Exhibit a closed menu-invariant candidate cone not of the form in (ii).
   - Otherwise the member is labelled `undecided`.
5. **Node 5, separating condition and sourcing reading.**
   - If the labels split, state the weakest condition found and prove it necessary and sufficient
     for (ii) relative to 𝒢.
   - Check whether an embedded observer could test it with repeated uses of the gate and the
     target operations together with product tests.
   - State the native-sourcing checklist for the CNOT route: the DIM-1 clauses, plus the condition,
     plus identical-copy covariance. Note that only the frame clause is addressable by Native-Y
     class classical writes.

Lean is optional: kernel evaluation of the (i)/(i′) witnesses in K2Guard style, only if the pinned
toolchain is available within the cap.

## 6. Preregistered decision rule

The checker generates the verdict from `results/ngk2.json` and the reviewed proof flags. It prints
only when every §7 control is green. Any red control gives **VOID**, which takes precedence over
everything else.

- **Axis A, classification:**
  - CLASSIFIED: 𝒢 is determined exactly by nodes 2–3.
  - PARTIAL: completeness is not proved. Labels are then reported for the members exhibited, with
    existence scope only.
- **Flag, rigidity:** set NONRIGID if some `G ∈ 𝒢` is exhibited exactly that is not of the form
  `(A⊗B) ∘ cnot ∘ (A′⊗B′)` with A, A′, B, B′ ball isometries. The flag is reported alongside
  Axis A and never replaces it.
- **Axis B, K2 compatibility** (only under CLASSIFIED; under PARTIAL it is stated per exhibited
  member):
  - ALL-COMPATIBLE: every member is (ii+) or (ii−).
  - SPLIT-WITH-CONDITION: the labels differ and node 5's condition is proved necessary and
    sufficient relative to 𝒢.
  - SPLIT-UNCHARACTERIZED: the labels differ and no such condition is proved.
  - INCOMPLETE: some member is `undecided`.

  The precedence within Axis B is INCOMPLETE > SPLIT-UNCHARACTERIZED > SPLIT-WITH-CONDITION >
  ALL-COMPATIBLE.

Each label needs an exact certificate or an independently reviewed paper proof. Sampling never
certifies a label.

## 7. Controls

| Control | Guards | Pass criterion |
|---|---|---|
| C1 false-positive countercontrol | (i), (i′) | the witness routine returns no negative witness for cnot (none can exist, by `Q3_cnot` and Q3 ⊆ `maxCone`) |
| C2 countercontrol and matched negative | (i), (i′) | independent re-evaluation gives −1/2 for cnot, `actT reflY`, cnot on `prodState xplus z3`; for `G = cnot ∘ (I⊗rotLin π)`, `G²(prodState xplus z3)` (cnot, `actT (rotLin π)`, cnot) is nonnegative on the same rational test pairs |
| C2′ second positive control | (ii) | `cnot ∘ (I⊗rotLin π)` receives (ii+) with A = I, because it generates the same menu as cnot |
| C3 known answer at d = 1 | the exact linear-solve stage (frame/`relT`/`relC` solver) | at d = 1 the solver returns exactly the solution set computed independently by direct linear solve, which contains `cnot1` |
| C4 cited format control | (iii) certificate format | the quarter-turn proper cone of the finite-gate record (paper argument, menu `R_{π/2}`) is encoded in the (iii) certificate schema and parses. Nothing is executed |
| C5 exactness | all | every certificate is in ℚ (or exact symbolic radicals); a type check rejects floats |
| C6 closure | Axis A | the node-3 output 𝒢 is closed under conjugation by V4⊗V4, under inversion (`relC` and `relT` give `(N⊗I)G⁻¹(N⊗I) = (I⊗N)G⁻¹`), and under left and right composition with V4⊗V4 |
| C7 mutation | Axis A, (i) | `cnot ∘ (R⊗I)`, with R the rotation about z with cos = 3/5 and sin = 4/5, fails `relC` exactly; one sign flip in a (i) witness makes it nonnegative |
| C8 independent replay | all | a second script that imports nothing from the first produces byte-identical canonical JSON (sorted keys, rationals as strings) |
| C9 Lemma S0 | scope statement | `diag(I,V_z)` conjugation fixes the table entries (0,0), (0,z), (z,0) and (z,z) exactly |

**Invariant → checkpoint (§A.41).**

| Invariant asserted | Checkpoint |
|---|---|
| plan bytes unchanged during execution | SHA-256 of PLAN.md recorded before node 0 and in RESULT.md |
| verdict generated from data | the checker reads the JSON and proof flags; its text is diffed against RESULT.md |
| labels partition 𝒢 | the checker asserts that each member carries exactly one of (i), (i′), (ii+), (ii−), (iii), `undecided` |
| no floating-point certificate | C5 type check |
| kernel inputs used as stated | each cited §Q theorem name resolved in `CompositeDimension.lean` at base (grep plus blob hash) |
| frame, `relT`, `relC` per member | exact algebra in the checker, per clause |
| `posFwd`, `posInv` per member | a paper proof per member (L1 or direct), listed in RESULT.md and checked in review |
| no premise adopted | RESULT.md premise table compared with §4; review item |
| compute cap respected | CPU time logged; stop at the cap |

## 8. Scope and stops

**What a result establishes.** Only statements about linear maps on `W 3` under the named
hypotheses. A SPLIT outcome would establish that DIM-1's native-gate hypotheses do not by themselves
supply the K2 controlled element, and, under SPLIT-WITH-CONDITION, which condition does relative
to 𝒢.

**What it does not establish.** Native availability of any gate, condition, ball state space,
product test, cycle or rotation. Identical-copy covariance stays open. Physical measurement
sourcing remains **NOT PASSED**.

**Route.** The result concerns the CNOT route only. By Lemma S0, the controlled phase of the
two-operation route has no classical shadow and lies outside DIM-1's frame clause.

**Assumption-watch markers** (record-only):
- K1→K2 composition may silently assume that the native gate's local frame matches the frame of
  the native local operations.
- A gate that is valid at one use but excluded at repeated or joint use relates to two-use closure
  (`R/native-two-use-868-20261208/RESULT.md`) and to divisibility questions (P-indivisibility,
  Barandes). No identification is claimed.

**Stops.**
- Any red control: VOID.
- Any step taken from NB-1's written proof beyond DIM-1 §Q found defective: stop and report.
  Theorem recovery is a separate scoped unit.
- A continuous residual family that cannot be classified within the cap: PARTIAL.
- The cap reached: PARTIAL with the exact findings so far.
- Any step that would need a new premise: stop.

## 9. Budget

- Executor: 90 min of paper work plus at most 30 min for the checker and the replay. The PARTIAL
  fallback bounds overrun.
- Compute: the exact script at most 20 CPU-min; the replay at most 10 CPU-min; the optional Lean
  witness check at most 15 CPU-min. No CI dispatch.
- Review: one independent non-author result review covering the node-2 completeness argument, the
  per-member `posFwd`/`posInv` proofs, the node-4 labels and the controls.

## 10. Deliverables (§A.36)

Directory `verification/programmes/oi-qm/reconstruction/native-gate-k2-865-<date>/` holding:
- `PLAN.md`, frozen on approval after a fresh plan review;
- `RESULT.md`;
- `check_ngk2.py` and `replay_ngk2.py`;
- `results/ngk2.json` and `results/replay.json`;
- optionally `NativeGateK2.lean` with its log;
- `RESULT-REVIEW.md`.

Landing on `main` needs a separate owner decision (§A.46 item 8, §A.50).
