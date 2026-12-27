# Review: NGK2 plan (native-controlled-ops.md)

Reviewer: independent, non-author. Read-only. Base checked: `origin/main` = `38e8460358ac91c4408cd7b5dde82321aad001bb`
(it matches the plan's base). All repository paths below are at that commit. R = `verification/programmes/oi-qm/reconstruction`.

## Verdict: ACCEPT WITH REQUIRED CHANGES

The lane question is real, high-yield and not a duplicate: DIM-1's own result lists "the uniqueness of the `d = 3` gate up to
local frame symmetries" as open (`R/round-dim-1-dimension-selector/result.md`, "What stays open"). Nothing on `main` relates
DIM-1's native-gate hypotheses to the K2 selectors beyond K2Guard's single joint-menu obstruction. The plan as written has
four defects that would make its verdict wrong or ungenerated. (1) Q-a is already answered "no" by a three-line argument. (2) The
(i)/(ii)/(iii) labels neither exclude one another nor cover every case. (3) One node-4 route runs in the wrong logical direction.
(4) The plan misstates the evidence layer of the S1/S2/S4 inputs. Two controls are also ill-defined or vacuous. All of these can
be fixed without changing the question's intent. The revised §2, §6 and §7 need a fresh plan review before freeze.

## What was verified

| Plan statement | Finding |
|---|---|
| 𝒢 defined from DIM-1 §B (`NativeGate (eball 3) z3 nflip G`, five clauses) | Correct and precise. `CompositeDimension.lean` §B: `frame`, `posFwd`, `posInv`, `relT`, `relC`. `z3 = e₃`, `nflip = diag(1,−1,−1)` (§K). `Entangling` is not part of 𝒢. That is correct, but the plan should say so. |
| `nativeGate_cnot`, `entangling_cnot`, `cnot1` controls | Present (`CompositeDimension.lean` l.1160, 1380, 2861, 2869). |
| `pairCone_eq_Q3_of_drive_maxCone` at `EqvK2MaxCone.lean:153` | Present. Hypotheses: products, addition, scaling, ⊆ maxCone, `cnot` invariance, `actT (rotLin t)` for all `t`, `actT cycEquiv`. It does not assume closure. `rotLin t` rotates about the third axis (`KInfFoundations.lean` l.351). |
| K2Guard chain −1/2; converse of `two_le_of_entangling` unstated | Correct (`K2Guard.lean` header (A), (B)). The candidate family there needs only products ⊆ K ⊆ maxCone, with no cone axioms. |
| G² of `cnot ∘ actT reflY` on `prodState xplus z3` = K2Guard chain | Correct: `reflY` fixes `z3`, so G² gives cnot, actT reflY, cnot. Membership of `cnot ∘ actT reflY` in 𝒢 is exact algebra (reflY fixes ±z and commutes with nflip; local isometries preserve maxCone). So that member's label (i) is a corollary of a kernel theorem, not an "anticipated" probe outcome. |
| Native-Y `U_4(z).A = cs`; Lemma S0 | Correct (`NATIVE-OPERATIONS-NEXT-RESULT.md`). `diag(I,V_z)` is diagonal in the z product basis, so it is the identity on the four corner tables. |
| k2-finite-gates, two-operation K2 summaries | Correct as summarized. |
| #914 rows 4 and 5 (K1, K2); #865 authorization paper-only, Yang–Mills only | Correct (read via REST). The plan correctly says it needs its own authorization. |
| "NB-1 S1, S2, S4 for d = 3: written proof plus exact probe; not kernel" (§3, §4, node 1, §8 stop) | **Stale.** See F4. |

## Findings

### Blocking

**F1. Q-a is already decided negatively, so 𝒢₀ is the wrong candidate set.** For every `L_C, L_T ∈ V4`,
`(L_C ⊗ L_T) ∘ cnot ∈ 𝒢`:
- frame: `L_C` and `L_T` fix ±z;
- `relT` and `relC`: `L_C` and `L_T` are diagonal, so they commute with `nflip`;
- positivity: a local ball isometry after `cnot` preserves maxCone (`nativeGate_cnot`).

Take `H = (reflY ⊗ I) ∘ cnot`. Then `cnot⁻¹ H` is diagonal on the Pauli-product basis, with sign `−1` exactly where
the control factor of `cnot(P)` is Y. For `P = X⊗I` and `P = I⊗Z` the sign is `+1`, but for `P = X⊗Z` it is `−1`, because
`cnot(X⊗Z) = −Y⊗Y`. So `cnot⁻¹ H` is not a local product, and `H ∉ 𝒢₀ = {cnot ∘ (L_C⊗L_T)}`.

A reviewer diagnostic, not evidence, agrees. It used DIM-1's own `sgn/pc/pt` table, which equals the quantum CNOT Pauli
transfer matrix in this axis convention, and all entries are 0 or ±1. It found that H passes frame, `relT` and `relC`, is not
in 𝒢₀, and that the two-sided family `{(A⊗B) ∘ cnot ∘ (A′⊗B′) : A, A′, B, B′ ∈ V4}` has 32 distinct members, all passing.
The planner's 16-member probe and its det-split heuristic were therefore run on an incomplete family.

*Required:*
- Restate Q-a with the two-sided family 𝒢₀′ as the conjectured classification.
- State H's membership as an exact lemma in §2.
- Drop every probe-derived expectation about the det split. It has to be recomputed on 𝒢₀′ anyway.

**F2. The (i)/(ii)/(iii) labels neither exclude one another nor cover every case, so verdicts can be generated wrongly.**
- (ii) ("every closed invariant candidate cone equals (A⊗B)·Q3") holds vacuously for any member with no invariant cone. So
  RIGID-COMPATIBLE ("every member satisfies (ii)") can be met by members that are actually (i).
- (i) is defined under `G` alone, while (ii) and (iii) are defined under the menu {G, cycle, rotations}. A member can have a
  G-invariant cone but no menu-invariant one. That is exactly the K2Guard pattern, a joint obstruction. None of the three
  labels covers this case.
- The verdict rows also overlap. A 𝒢 that is classified exactly and contains a member not locally equivalent to cnot
  satisfies both a RIGID-* row and NONRIGID.

*Required:*
- Define four exclusive labels:
  - (i) no candidate cone is invariant under G alone;
  - (i′) some cone is G-invariant, but none is invariant under the menu;
  - (ii) some menu-invariant closed candidate cone exists, and every such cone equals `(A⊗B)·Q3` for ball isometries
    `A`, `B`, stating explicitly whether orientation-reversing `A`, which gives a partially transposed copy of Q3, counts;
  - (iii) a menu-invariant closed candidate cone exists that is not of that form.
- Fix the precedence among the verdicts, for example NONRIGID is reported as a separate flag alongside RIGID-*/PARTIAL.
- Add an invariant→checkpoint row: "labels partition 𝒢; each member carries exactly one label or `undecided`".

**F3. Node 4(ii) states the reduction in the wrong direction.** Showing `(A⊗B)⁻¹ G (A⊗B) ∈ cl.semigroup⟨cnot, rotLin t,
cycEquiv⟩` proves that `(A⊗B)·Q3` is G-invariant, which is the converse. It does not prove that invariance under {G, cycle,
rotations} forces Q3. The selector needs `cnot` (conjugated) in the closed semigroup generated by the new menu {conjugated G,
cycle, rotations}. With that, any closed menu-invariant cone is cnot-invariant, and `pairCone_eq_Q3_of_drive_maxCone`
applies. The plan's "Equivalently" clause gives the correct direction, but the two routes are not equivalent.

*Required:*
- Delete the first formulation and keep the correct direction.
- Note that a local `A⊗B` commuting with every `rotLin t` and with `cycEquiv` on the target forces `B = ±I`. Only control-side
  relabelling is available, and `−I` does not fix z.

**F4. The S1/S2/S4 inputs are misdescribed as non-kernel.** DIM-1 §Q kernel-proves the block reduction for `2 ≤ d`:
- `corner_form`, `gate_corner`, `gate_corner_symm`;
- `Mfwd_Minv`, `Mfwd_homMap`, `lor_cornerMap`, `gate_corner_neg` (the −z slice from Rc);
- `gt_center`, `gt_tangent_corners`, `gt_sphere`, `gt_sphere_corner`;
- `Phi_sphere`, `Phi_center(_all)`, `blockData_of_nativeGate`.

So the answer to "can Q-a's completeness be decided given NB-1's non-kernel d = 3 steps" is: those steps are not the obstacle.
The kernel supplies the following:
- the controlled form on the ±z slices;
- the target map M₀ as a Lorentz-cone automorphism with its inverse, commuting with N;
- the −z slice `N M₀`;
- the S2/S4 block identities.

What remains is new paper and exact work:
- (a) M₀ is a ball isometry. This is short: a cone automorphism fixing `(1,0)` lies in O(3). It is not itself a kernel
  statement.
- (b) M₀ ∈ V4.
- (c) The full control-tangent block, not just the p ≤ 1 consequence the kernel extracts.
- (d) Pinning any residual parameters by positivity. This is semialgebraic, not linear. The PARTIAL fallback correctly
  covers a surviving continuous family.

*Required:*
- Cite the DIM-1 §Q theorems as the inputs to nodes 1–2.
- Reword §3, §4, node 1 and the §8 stop. The stop "NB-1 written steps defective" should cover only any step taken from NB-1's
  written proof beyond §Q.
- Classify each node's output by its actual layer: kernel input, exact algebra, or paper.

**F5. Control C6 is ill-defined, and in one reading it fails on a correct output.** Conjugation by `N⊗I` or `N⊗N` does not
preserve 𝒢, because the frame fails: `(N⊗N)G(N⊗N)(z_a,z_b) = (z_a, z_{a+b+1})`. Conjugation by `I⊗N` is the identity on 𝒢
by `relT`, so that reading is vacuous.

*Required:* replace C6 with closure properties that are theorems for 𝒢: conjugation by `V4⊗V4` and inversion. Inversion
holds because `relC` and `relT` together give `(N⊗I)G⁻¹(N⊗I) = (I⊗N)G⁻¹`. Also add closure under left and right composition
with `V4⊗V4` local maps, which F1 shows is a property of 𝒢.

**F6. C3 is vacuous as written.** `not_entangling_one` (`CompositeDimension.lean` l.1436) is a kernel theorem: no gate at
d = 1 is entangling. So "returns no entangling member" cannot fail, and "so entanglement is not forced vacuously" tests
nothing.

*Required:* make C3 a known-answer test. Run the classification pipeline at d = 1 and check that it returns exactly the
d = 1 solution set, computed independently, which contains `cnot1`. Otherwise drop C3 and the verdicts it claims to guard.

### Non-blocking

**F7. Probe numbers leak into the method.** Node 2 says "the exact 48-dimensional linear family". That number comes from the
undisclosed scratch probe. *Change:* "the solution space of frame, `relT`, `relC`, computed exactly; its dimension is recorded
as a measurement".

**F8. C1 and C2 are known-answer reproductions. Recast them so each tests a failure mode.**
- C1 for `cnot` is literally the cited kernel theorem. Reframe it as the false-positive countercontrol for (i): the witness
  routine must return no negative witness on `cnot`, and none can exist by `Q3_cnot` together with Q3 ⊆ maxCone.
- C2 is a valid independent re-evaluation of −1/2. Add a matched negative case: for `G = cnot ∘ (I ⊗ R_π)`, with
  `R_π = diag(−1,−1,1) = rotLin π ∈ V4`, the same chain must be nonnegative on every rational test pair.
- `cnot ∘ (I⊗R_π)` and `cnot` generate the same menu, so the label (ii) for that member follows directly from the kernel. It
  makes a second positive control that does not merely restate C1.

**F9. C4 changes the menu and runs nothing.** The quarter-turn cone uses `R_{π/2}` in place of all `rotLin t`, and its
existence proof is a paper argument with a nonvanishing-polynomial step. *Change:* state what is executed, if anything, or
relabel C4 as a cited paper control that guards the (iii) certificate format only.

**F10. Exactness details.**
- C7: use a Pythagorean angle (cos = 3/5, sin = 4/5) so the mutation check is in ℚ.
- C8: byte-identical JSON from two independent scripts needs a fixed canonical serialization: sorted keys, rational strings.
- §A.41 row "members of 𝒢 satisfy all five clauses: node-3 exact check": positivity on all products is not a finite exact
  check. Split it into exact algebra for frame, `relT` and `relC`, and a paper proof per member for `posFwd`/`posInv`
  (local-isometry invariance), reviewed.

**F11. The K1 selector claim is inaccurate.** `three_of_nativeGateOf` (`K1Bridge.lean` l.138) consumes `NativeGateOf` relative
to `avail` plus `EntanglingOf`. It does not consume "any G ∈ 𝒢". The unconditional form at d ≥ 2 is K2Guard's
`three_of_nativeGate_of_two_le`. At fixed d = 3 the K1 conclusion is trivially true. *Change:* say what K1 actually consumes,
and state whether every member of 𝒢 is `Entangling`. That is a natural node-3 by-product.

**F12. Literature, node 0.**
- NB-1's preregistration (l.169–171) already positions against Krumm–Müller (connected-group setting), Al-Safi–Richens
  (maximal composites) and Barnum–Wilce. Cite it and reuse it instead of re-running from scratch.
- My reading, from recollection and to be confirmed in node 0:
  - Müller–Masanes, NJP 15, 053040 (2013), and Krumm–Müller, npj Quantum Inf. 5, 7 (2019), assume continuous (connected)
    reversible dynamics with a continuous local group. They do not classify a single discrete gate under product-only
    positivity.
  - Al-Safi–Richens, NJP 17, 123001 (2015), shows that reversible dynamics on maximal composites of hyperballs are trivial.
    `NativeGate` requires only products → maxCone, not preservation of maxCone, so that result is not transported either.
    Its triviality is consistent with `cnot` not preserving maxCone.
  - Add de la Torre–Masanes–Short–Müller, PRL 109, 090403 (2012): d = 3 bits with a continuous entangling reversible
    interaction give QM.
- Q-a (gate uniqueness) and Q-b (K2 compatibility per member) are therefore new relative to these works, as far as this review
  can establish.

**F13. Scope and goal link are adequate.**
- No premise is adopted. A separating condition is explicitly not a premise (§A.29, §A.50 item 6).
- The negative reading is correctly scoped to the CNOT route and to linear maps on `W 3`.
- NOT PASSED is retained.
- Budget: 90 minutes of paper work is optimistic for a full classification plus per-member semigroup arguments. The
  PARTIAL fallback bounds it, so this is acceptable.
- The #1509 cross-link is apt: every member of 𝒢₀′ is a signed permutation (monomial). Say this explicitly.

## Required changes (exact)

1. §2 Q-a: replace 𝒢₀ with 𝒢₀′ = `{(A⊗B) ∘ cnot ∘ (A′⊗B′) : A, A′, B, B′ ∈ V4}`. Add the lemma that `(L_C⊗L_T) ∘ cnot ∈ 𝒢`,
   with H as an exact non-member of the old 𝒢₀. Delete the det-split expectations and the "48".
2. §2 Q-b and §6: adopt the four exclusive labels (i), (i′), (ii) with existence required, and (iii). Fix the verdict precedence.
   Specify the allowed `A⊗B` in (ii). Add the partition checkpoint.
3. Node 4(ii): keep only the direction `cnot ∈ cl.semigroup⟨(A⊗I)⁻¹G(A⊗I), rotLin t, cycEquiv⟩`. Record that only
   control-side `A` is available.
4. §3, §4, node 1, §8: cite DIM-1 §Q kernel theorems for S1/S2/S4. State (a)–(d) of F4 as the new paper/exact steps with
   their layers. Narrow the NB-1 stop accordingly.
5. §7: replace C6 per F5. Replace or drop C3 per F6. Apply F8–F10.
6. Obtain a fresh independent review of the revised §2, §6 and §7 before freeze. Owner authorization is still required
   (#865's paper-only grant does not cover this unit).

***

## Re-check (Revision 1)

Scope: whether F1–F6 are resolved, and whether the revised §2, §6 and §7 (C1, C2, C3, C6) are sound. Read-only.
Reviewer diagnostics are not evidence. They are in an unretained reviewer diagnostic script.

**Verdict: REQUIRED CHANGES.** All three are minor control-definition edits. No further independent review is needed once they
are made.

### F1–F6

| Finding | Status |
|---|---|
| F1 | Resolved. L1 is correct: left/right V4 maps preserve `frame`, `relT` and `relC` because V4 is diagonal and fixes ±z, and local isometries preserve maxCone. L2 is correct: the Pauli-sign argument holds. The det-split expectation and the figure 16 are gone. |
| F2 | Resolved. The labels (i), (i′), (ii±), (iii) and `undecided` partition the cases. (ii) and (iii) need only closed menu-invariant cones, which loses nothing: the closure of a menu-invariant candidate cone is again one, because the maps are continuous and maxCone is closed. VOID comes first, and NONRIGID is a flag. The partition checkpoint is present. |
| F3 | Resolved. Only the direction `cnot ∈ cl.semigroup⟨(A⊗I)⁻¹G(A⊗I), cycle, rotations⟩` remains. The existence part, `(A⊗I)·Q3` invariant, is stated. Only control-side relabelling is noted. |
| F4 | Resolved. The §Q kernel theorems are cited. Steps (a)–(d) carry their layers. The NB-1 stop is narrowed. |
| F5 | Resolved in substance. The closure properties are theorems for 𝒢. See R2 for where the check applies. |
| F6 | Resolved, but the control is weaker than its stated scope. See R3. |

### Is the reformulated Q-a already decided?

Not by any cheap route I could find. I tried two families.
- **Two-sided maps with diagonal signs.** Using all of diag(±1,±1,±1), including the z-flipping elements, on both sides gives
  exactly the 32 members of 𝒢₀′ and nothing new. A z-flip on one side has to be compensated on the other and cancels by `relT`
  or `relC`.
- **cnot composed with a Pauli-sign map.** cnot ∘ S, with S any diagonal sign map on the 16 Pauli products, passes the algebraic
  clauses for 4096 choices of S. Of these, 4064 are not in 𝒢₀′, and every one of them showed a negative sampled product
  value under G or G⁻¹. A negative witness is decisive for exclusion. The survivors are exactly 𝒢₀′.

An analytic check gives the same picture on the unitary side. Among unitary channels, the clauses force `U = CNOT·D` with D
diagonal. `relT` and `relC` then force `D ∈ {I, Z_T, Z_C, Z_C Z_T}` up to phase, which is inside 𝒢₀′.

So Q-a's open content is the non-unitary, non-signed-permutation part of node 2: positive-on-products maps outside these
families, and any continuous residual. That part is genuinely undecided.

Axis B note, not a change. The corollary member `cnot ∘ (I⊗reflY)` is (i), so ALL-COMPATIBLE is already excluded. Axis B's
open outcomes are SPLIT-WITH-CONDITION, SPLIT-UNCHARACTERIZED and INCOMPLETE. The productivity test already accounts for
this.

### §7

- **C1:** sound and non-vacuous. Every word in {cnot, cycle, rotations} preserves Q3 ⊆ maxCone. The routine must be run over
  its full (i)/(i′) search space for C1 to mean anything.
- **C2′:** sound. `cnot = G ∘ actT(rotLin π)` lies in the menu's semigroup.

### Required changes

- **R1. C2 matched negative is ambiguous.** "The same chain" literally means cnot, `actT reflY`, cnot, which is the positive
  case. Replace it with: for `G = cnot ∘ (I⊗rotLin π)`, evaluate `G²(prodState xplus z3)`, i.e. cnot, `actT (rotLin π)`,
  cnot, on the same rational test pairs; it must be nonnegative.
- **R2. C6 must apply to the node-3 output 𝒢, or the plan must state why 𝒢₁ is closed.** 𝒢₁ ⊇ 𝒢 is an over-set built from
  necessary conditions only. It is closed under inversion and local composition only if those conditions are invariant under
  these operations, for example if `posFwd`/`posInv` are used symmetrically. Either apply C6 to 𝒢, or state that invariance
  and keep C6 on 𝒢₁.
- **R3. C3's "Guards" column overclaims.** At d = 1 the four corner products span `W 1`, so the frame alone fixes G = `cnot1`,
  and nodes 1–2 (the §Q kernel inputs need 2 ≤ d) are not exercised. Change "Guards" to "the exact linear-solve stage
  (frame/relT/relC solver)" and "direct enumeration" to "direct linear solve".
