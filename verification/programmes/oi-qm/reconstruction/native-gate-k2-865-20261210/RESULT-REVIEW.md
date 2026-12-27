# Result review: NGK2 (native controlled operations at k = 2, #865)

Reviewer: independent, non-author; did not write the plan, the scripts or the result. Read-only on
the repository and on GitHub. Inputs: `PLAN.md` and `PLAN-REVIEW.md` as preregistered at commit
`abfc2cb427856bfcf782fb76d0436b97f169c5f6`; `RESULT.md`, `check_ngk2.py`, `replay_ngk2.py`,
`results/ngk2.json` and `results/replay.json` in this directory. Kernel sources read at
`38e8460358ac91c4408cd7b5dde82321aad001bb` (no Lean build run; §A.40). R =
`verification/programmes/oi-qm/reconstruction`.

## Verdict: ACCEPT WITH CHANGES

The classification (Axis A: CLASSIFIED, 𝒢 = 𝒢₀′, |𝒢| = 32, rigidity flag not set) and the label
table (16 (i), 8 (ii+), 8 (ii−)) are correct. All seven paper steps named in the verdict are
accepted, two with a stated completion (findings 3 and 4). Axis B reads **SPLIT-WITH-CONDITION**:
the block route is an admissible certificate for label (ii) under plan §6, and it is accepted here
(ruling on ambiguity 1 below). The required changes are record-level: the owner quotation, the
flag update and verdict regeneration, three unflagged side claims, and one verdict-gating gap. None
changes a number, a label or the verdict text other than its last line.

## Rulings on the paper steps

| Flag | Ruling | Reason |
|---|---|---|
| `node1a_M0_isometry` | accepted | `gate_corner` holds for every `Y : HVec d` (no cone restriction). Frame at (a, b) = (0, 0) and (0, 1) with `tens_hom_inj` gives M₀ hom(±z) = hom(±z), so M₀ = [[1, wᵀ], [0, R]]. Applying `lor_cornerMap` at (1, ±u) gives \|Ru\| ≤ 1 − \|w·u\|; `lor_Minv` with `Mfwd_Minv` gives the same for M₀⁻¹ = [[1, −wᵀR⁻¹], [0, R⁻¹]]. Two contractions inverse to each other are orthogonal, and then w = 0. Node 1(b) is checked exactly (free entries R₀₀, R₁₁, R₂₁; orthogonality fixes V4). |
| `node2_linear_transfer_of_kernel_identities` | accepted | `Phi_sphere` holds for every unit u with u₀ = 0 (no orthogonality to z is assumed), so Phi(u, u) = 0 on the unit sphere forces an antisymmetric spatial block, and Phi(hom 0, u) = Phi(u, hom 0) extends by homogeneity. `Phi_center_all` holds for every a; `Phi_sphere` and `gt_tangent_corners` hold for a, f, t in `Lor`, which spans `HVec 3`; `Minv` is bijective (`Mfwd_Minv`, `Minv_Mfwd`), so "every t" covers every Y. `eqs_kernel` encodes exactly these: the corner slices from `gate_corner`/`gate_corner_neg` (G(e₀⊗Y) = e₀⊗P₊M₀Y + e₃⊗P₋M₀Y and the e₃ counterpart), control rows 0 and 3 vanishing on the tangent slices, and B₀₀ = 0, antisymmetric spatial block, B₀ⱼ = Bⱼ₀ with B[ν][t] = m_t·G[(a,ν)][(c,t)]. |
| `L1_positivity_of_two_sided_family` | accepted, with finding 3(a) | Right local ball isometries carry ball products to ball products; left ones pull effects back to effects, so they preserve `maxCone`; `nativeGate_cnot` supplies `posFwd`/`posInv` for `cnot` (and `cnot` is an involution, checked exactly). Node 2(d) uses the same argument for G ∘ (I⊗M₀⁻¹) with G an arbitrary member of 𝒢, which is outside L1 as stated; the argument is identical and is accepted, but must be stated. |
| `inversion_closure_of_clauses` | accepted | Frame: b ↦ a + b is a bijection of Fin 2. `relT` inverts directly. With C = `actC N`, T = `actT N` (commuting involutions), `relC` gives G = CTGC, hence G⁻¹ = CG⁻¹TC, and `relT` for G⁻¹ gives CG⁻¹C = TG⁻¹. `posFwd`/`posInv` exchange. The Laurent identity F(a₁,b₁,a₂,b₂)⁻¹ = F(1/a₁, −1/b₂, 1/a₂, −1/b₁) is exact; the eight axis witnesses then force aᵢ, bᵢ ∈ {±1} (nonzero because F is invertible and each parameter is the only entry of its column; state this, finding 4). |
| `ii_semigroup_route` | accepted | G′ = (I⊗R₁)∘`cnot`∘(I⊗R₂) with R₁, R₂ ∈ {I, `rotLin π`} is an exact identity per member; `cnot` = `actT R₁`∘G′∘`actT R₂` is a finite forward word because `rotLin π` is an involution. K′ = (A⊗I)⁻¹K meets every hypothesis of `pairCone_eq_Q3_of_drive_maxCone` (which assumes no closedness). Existence by `Q3_cnot`, `Q3_aMiss`, products in Q3 and Q3 ⊆ `maxCone`. The label class is well defined: the cone is unique, and (A⊗I)·Q3 ≠ Q3 for orientation-reversing A (the control partial transpose of a Bell projector is not positive semidefinite; checked). |
| `ii_block_route` | accepted | See "Ambiguity 1". The identity was verified exactly (reviewer check 3). |
| `node5_condition_necessity` | accepted | A menu-invariant candidate cone is G-invariant, contains the products and lies in `maxCone`, so it contains G²(product). This is the direction (ii) ⇒ condition, for any G. The converse within 𝒢 is the exhaustive k = 2 witness set on the 16 (i) members together with the label partition; both directions of the displayed "iff" therefore have identified support (§A.34), the converse resting on the label table and so on `ii_block_route`. |

## Ambiguity 1: block route and the Axis B reading

**The identity.** In the dictionary of `BridgeDictionary.dict` (control factor first), `cnot` is
conjugation by blockMat(1, X) (`dict_cnot_block`) and `actT (rotLin s)` is conjugation by
1 ⊗ phaseMat(cos s, sin s), phaseMat = diag(1, p), p = e^{is} (`dict_actT_rotLin`). As maps,
`cnot ∘ actT(rotLin s) ∘ cnot ∘ actT(rotLin s)` is conjugation by
blockMat(1,X)·blockMat(P,P)·blockMat(1,X)·blockMat(P,P) = blockMat(P², XPXP) = p·blockMat(diag(p̄, p), I),
that is, by blockMat(diag(e^{−is}, e^{is}), I) up to a unit scalar, which conjugation ignores
(`conjInv_smul`). This is the same-angle analogue of the kernel's `rtrick` (which uses the angle
pair s, −s and lands on blockMat(1, ·)). Verified exactly as a W-map at the Pythagorean angle and
symbolically for all t (reviewer checks 1–3).

**The reduction to `BlockInvariant`.** For a block member, K′ is forward-invariant under
`cnot`∘J = `actT R₁`∘G′∘`actT R₂`, under the target drive, and so (J commuting with `cnot`, J∘`actT R`
= `actT(reflY R reflY)`∘J, J² = I) under `cnot ∘ actT(rotLin s) ∘ cnot` for every s, and hence under
conjugation by blockMat(diag(e^{−is}, e^{is}), I) for every s. `conjInv_idle` gives forward
conjugation by blockMat(U, U) for every U ∈ SU(2), hence by blockMat(U D Uᴴ, I), which is every
blockMat(V, I) with V ∈ SU(2) (every element of SU(2) is SU(2)-conjugate to a diagonal one). Then
blockMat(U₀, U₁) = blockMat(U₀U₁ᴴ, I)·blockMat(U₁, U₁) (`blockMat_mul`). All steps are finite
forward words; no closure is needed. This is exactly the hypothesis `BlockInvariant` of
`pairCone_eq_Q3_of_block_maxCone`, whose statement (products, addition, scaling, ⊆ `maxCone`,
`BlockInvariant` ⇒ K = Q3) was read at the base and is used for what it states. Existence holds
because J is the full transpose on dictionary matrices (checked exactly), which preserves positive
semidefiniteness.

**Does the plan admit the route?** Plan §2 defines label (ii) semantically and labels `undecided`
"a member without a certificate"; node 4 lists the semigroup exhibit as its (ii) method and ends
"Otherwise the member is labelled `undecided`"; §6, the preregistered decision rule, states "Each
label needs an exact certificate or an independently reviewed paper proof." The node-4 semigroup
exhibit is itself a paper argument over a kernel theorem, so node 4 does not define a narrower
evidence class than §6; and `pairCone_eq_Q3_of_drive_maxCone` is proved in the kernel as
`pairCone_eq_Q3_of_block_maxCone` composed with `blockInvariant_of_drive`, so the block route
consumes the same kernel content one step earlier. The decision rule's own text admits a reviewed
paper proof, and this review accepts it. **Ruling: Axis B reads SPLIT-WITH-CONDITION.** The
alternative reading (node 4's listed method only) gives INCOMPLETE with 8 members undecided and
changes no other finding; the checker prints it as the READING NOTE, which should be kept. Because
this is a reading of a frozen plan that decides the headline Axis B value, the coordinator should
record it with the result (finding 7).

## Findings

**1. Owner authorization not quoted (§A.42 item 7). Required.** `RESULT.md` cites #914 comment
7578003806 only through the commit message. Replace the second sentence of the opening paragraph
with: "Execution was authorized by owner decision A of the D8 round (owner `amaybaum`, 2026-12-10,
#914 comment 7578003806): the owner replied "Approved" to adopting the decision text, whose item A
reads in part: "Approve execution of all nine independently accepted plans within their exact
reviewed digests, hypotheses, resource limits and acceptance criteria … Native controlled
operations. … Require one independent result review per investigation."" The quoted words match
the stored comment as read by this review (author `amaybaum`, created 2026-12-10T06:57:24Z).

**2. Proof flags and verdict line after review. Required.** `PROOF_FLAGS` all read `pending`, so the
verdict's last line still says "conditional on result review". Set each flag to `accepted` with a
pointer to this file, re-run both scripts, and replace the verdict block in `RESULT.md` with the
regenerated one (`--check-result` must print `identical`). The flags are not serialized, so the
JSON digest `fdaf8c86…196a` is unchanged; confirm this. Update the "Review required" section to
state the outcome rather than the request.

**3. Unflagged paper claims. Required.**
- (a) State the closure lemma used in node 2(d) ("for G ∈ 𝒢 and L, L′ ∈ V4⊗V4, L∘G∘L′ ∈ 𝒢") as
  the general form of L1, or cite it as C6's property proved on paper; this review accepts it on
  the same argument as L1.
- (b) The by-product "every member is `Entangling`" is a paper step. The argument is correct
  (`entangling_cnot`'s witness is `xplus`, `z3`; local ball isometries preserve extreme points,
  `jointStates` and its extreme points, and the product set); list it as a reviewed step.
- (c) The negative claim that no finite word or limit in the conjugated menu equals `cnot` "for any
  A ∈ O(3)" is true but the argument given covers only A for which the conjugated even words stay
  block-diagonal. Replace it with: for A ∈ SO(3), even words are conjugations by λ·(U_A⊗I)ᴴ
  blockMat(U₀,U₁)(U_A⊗I), whose eigenvalues pair to equal products λ², while blockMat(1, X) has
  spectrum {1, 1, 1, −1}, which admits no such pairing; odd words are a conjugation composed with
  the transpose, which is not a conjugation. For orientation-reversing A, the conjugate of `cnot`
  by the control partial transpose maps block (i, j) of a dictionary matrix to block (i, j) with
  target factor XʲρᵢⱼXⁱ, which is neither a conjugation nor a conjugation composed with the
  transpose. Both sets are closed, so limits add nothing. Alternatively narrow the sentence to what
  the READING NOTE needs: node 4's listed certificate does not apply to these members.

**4. Nonzero parameters. Required (one clause).** In node 2(d) state that F invertible forces
aᵢ, bᵢ ≠ 0 before invoking the Laurent inverse.

**5. Verdict gating on block-route identities. Required (small).** `verdict()` reads the exact
member identities but not `block_route_identities` (J commutes with `cnot`; the conjugation
identity), on which the 8 block labels depend, nor `node5.local_det_product_well_defined` and
`ii_iff_local_det_product_plus`, which `RESULT.md` states as results. All are `true` in the JSON;
make the verdict require them (a false value should give INCOMPLETE for the block members and
suppress the equivalent-form sentence) so that the verdict reads every structured fact it relies on
(§A.44). The JSON is unaffected.

**6. Literature, node 0. Recommended.** The statement that de la Torre et al. (2012) state the
discrete case "as a conjecture" was not verified by this review; verify it against the paper or
delete the clause. The disclosure that the Müller–Masanes and Krumm–Müller hypotheses are taken from
the abstracts is adequate for the purpose (no transport is claimed).

**7. Coordinator records. For decision, not a defect of the result.**
- The Axis B reading (ambiguity 1) is ruled above; record it with the result.
- The preregistration-before-execution claim depends on commit order (abfc2cb4 before execution);
  under §A.42 item 8 that commit must be reachable from `main` when the record lands, so land by a
  merge that preserves it, not by squash.
- The owner decision approves plans "within their exact reviewed digests"; the decision text read
  here does not itself name the NGK2 digest. The executed plan is byte-identical to `PLAN.md` at
  abfc2cb4 (SHA-256 `47779ee7…bf011`, checked); confirm that this is the digest the owner approved.

**8. Cited kernel names. Recommended.** The block route also uses `conjInv_mul`, `conjInv_smul`,
`blockMat_mul`, `blockMat_same` and the definition `BlockInvariant`; add them to the cited names (or
name them in the block-route paragraph) so that the census of what the proof consumes is complete.

## Checks of the remaining points

- **C2 VOID episode.** Legitimate. Plan R1 states the matched negative as G²(`prodState xplus z3`)
  with G = `cnot ∘ (I⊗rotLin π)`, "i.e. cnot, `actT (rotLin π)`, cnot"; this holds on that input
  because `rotLin π` fixes `z3`, and fails as an identity of maps. The corrected check compares on
  the stated input; the discriminating parts (value −1/2 on the positive chain, nonnegativity of the
  matched negative on all 30 × 30 sharp pairs, which include the positive case's pair) are
  unchanged. Not tuning.
- **Other readings.** `fractions.Fraction` in place of sympy: exact and equivalent; accepted. C7's
  sign flip (control-effect direction of the first (i) witness, −1/2 → 1/2) satisfies "one sign
  flip". C4 is format-only by the plan's own design; no verdict depends on (iii).
- **Verdict generation and controls.** The verdict is produced by `verdict()` from the JSON fields
  and the flags; VOID precedes all output; the partition guard maps a member with both an (i)
  witness and a (ii) certificate to `conflict` → INCOMPLETE, which is a real consistency check (a
  (ii) member can have no witness at any power). C1 runs the same search space as node 4(i); C3 is
  a genuine known-answer test at d = 1; C6 runs on the node-3 output; C8 replay imports nothing from
  the checker. Controls are non-vacuous except C4, as preregistered.
- **Scope.** Statements are confined to linear automorphisms of `W 3` satisfying
  `NativeGate (eball 3) z3 nflip` and to the stated menu; no claim about every native gate or native
  availability; NOT PASSED retained; no premise adopted (premise table matches plan §4).
- **Hygiene.** No local paths, model identifiers, invisible characters or carriage returns in
  `RESULT.md` or the scripts. Register is neutral. The recipe and expected digest are stated.

## What this review reproduced

In a fresh directory, from copies of the two scripts, `PLAN.md` and `RESULT.md`, run from the
repository root with `python3 -I`:

1. `replay_ngk2.py`: `results/replay.json`, SHA-256
   `fdaf8c8645b2fe42bacec7b304bded5ace3e6ed67c6e59b7e164c8136e97196a` (first run, digest only).
2. `check_ngk2.py --check-result`: plan SHA-256 `47779ee7e01cadb26c7c6f85a005f461a9e863b97f5b02d040eba392bc4bf011`
   (equal to `PLAN.md` at abfc2cb4); C1–C9, C2′, C5, C8 all `True`; kernel names resolved; verdict
   block identical to `RESULT.md`; `results/ngk2.json` byte-identical to the replay and to the
   executor's files (same digest).
3. Reviewer's own exact checks (sympy, Gaussian rationals; dictionary built from the Lean
   definitions of `pauli` and `dict`), all true: the checker's `cnot` is conjugation by
   blockMat(1, X); `actT (rotLin s)` at cos = 3/5, sin = 4/5 is conjugation by 1 ⊗ diag(1, p);
   `cnot∘actT∘cnot∘actT` equals conjugation by blockMat(diag(p̄, p), I), with diag(p̄, p) ∈ SU(2); the
   matrix identity holds symbolically for all t; J is the full transpose; `actC reflY` is the control
   partial transpose, and the partial transpose of a Bell projector has a negative eigenvalue;
   `cnot` is an involution; every member is labelled (i), (ii+) or (ii−) with no conflict, no (ii)
   member has an (i) witness, and the (ii) certificates of each member share one determinant class.
4. The node-2 encoding (`eqs_kernel`) and the frame, `relT`, `relC` encoding were read against the
   kernel statements at the base (`gate_corner`, `gate_corner_neg`, `gt_tangent_corners`,
   `Phi_sphere`, `Phi_center_all`, `NativeGate`).

Not reproduced: the literature statements of node 0 (finding 6); the optional Lean witness check
(not attempted by the executor, and not run here, §A.40).
