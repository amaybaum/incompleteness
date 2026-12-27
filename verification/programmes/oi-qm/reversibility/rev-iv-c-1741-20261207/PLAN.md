# Unit plan REV-IV-C: completion of REV-IV for posit (iii): the three U rows, the Layer-0 assessment and integration planning (#1741)

Planning only. Owner decision (`amaybaum`, 2026-12-07T16:59:02Z, #914 comment 7489559802), section 2: "Approve a narrowly bounded completion plan covering: The three unresolved rows only. The remaining Layer-0 assessment. Integration planning for the five supporting predecessor records. Do not repeat the completed dependency audit. This is completion of an existing investigation, not research expansion." And: "BORN-NAT resumption is approved; REV-IV follow-up planning is approved. Actual premise retirement, research integration, tagging and publication remain separate decisions." The same record states that the plan "is posted for owner decision before any execution", and that new research expansion stays paused. A later owner direction (`amaybaum`, 2026-12-07T17:02:02Z, #914 comment 7489646124): "For REV-IV, retain the narrow scope. Three unresolved rows should not trigger another corpus-wide audit."

## 1. Standing and Goal link (§A.47)

**Standing.** REV-IV is the research record on branch `research/rev-iv-1741-20261207`, head `c9db9687c1398a37bf44222075cdf6e8b1502bf3`, record `verification/programmes/oi-qm/reversibility/rev-iv-1741-20261207/`, not on `main`. It executed its frozen plan (freeze record #1741 comment 7484850186; execution authority #914 comment 7484828933; implementation corrections under #914 comment 7487438236, item 2) and rendered over green controls:

```
OUTCOME: INCOMPLETE (U row MX-sel; U row GR-BD; U row DEP-R24-RIGID; Layer-0 a not passed; Layer-0 b not passed; Layer-0 c not passed)
```

Counts over 264 row-directions: A 0, A_X 0, B 41, C 26, D 192, O 2, U 3 (results: #1741 comment 7488436113). REV-IV-C closes the items that outcome names and nothing else.

**Scope limits.** No new row, no new trace, census, dependency audit or premise review. REV-IV's 261 classed row-directions, its trace (T1–T5), its premise verdicts and its accepted classes are reused as recorded and are not re-examined. No edit to any REV-IV or predecessor file, manuscript, posit-ledger entry, `OIBridge` module, census registry or `AGENTS.md`. No new tool beyond the scripts named in §3 and §6. No premise is adopted, weakened or retired: the unit produces classes for three rows, a Layer-0 assessment and an integration plan for the owner. Because the outcome bears on the posit ledger, freezing and executing this plan need the owner's approval each time (§A.50 items 2 and 5).

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides, for the three U rows, whether each needs bijectivity of the update (G) as a global commitment, a local hypothesis, a weaker condition or nothing, and whether REV-IV's Layer-0 parts (a)–(c) pass for the revision that REV-IV's §8 rule then returns. It does not decide whether item (iii) is retired.

## 2. Base and fixed definitions

- **Record base.** REV-IV's head `c9db9687c1398a37bf44222075cdf6e8b1502bf3`. The record directory and branch are named at freeze; the branch is cut from that head.
- **Text base.** `3bc7a92607d793196d4be94d2a38f09d34bff0d4`, REV-IV's. At drafting, `papers/Main.md`, `papers/GR.md`, `book/appendix-b-derivations.md`, `verification/lean-mathlib/OIBridge/ObservableRigidity.lean` and `verification/lean-mathlib/OIBridge/MeasuredReciprocity.lean` are identical at the text base and at `origin/main` `dc3231a30f9feb9266954db870183608e1c05c2a` (empty `git diff`). The check is repeated at execution start.
- **Kernel base.** `OIBridge` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`, with the predecessor modules compiled as REV-IV `RESULT.md` §1 states.
- **Unchanged from REV-IV `PLAN.md`.** The menu and its order (§3), the classes A, A_X, B, C, D, O, U, the witness requirements, the meaning of "need = G" and the consumer test (§4), the support layers (§4), the decision rule (§8) and the Layer-0 parts (§9). Two applications are fixed here:
  - a condition outside the menu enters only with its own sufficiency witness and a countermodel showing it strictly weaker than G, and is flagged off-menu (REV-IV §3);
  - where the only information-preservation hypothesis a row's generalized proof consumes is an invariant law (IL), the row is C at IL, as REV-IV classed DEP-R24-HIST; it is D only if its conclusion is proved without IL. C and D are equivalent for REV-IV's §8 outcome, but not for the §9(b) accounting, which lists D rows as unchanged and C rows as conditional. REV-IV classed the M4 no-gap clause D under an invariant law and DEP-R24-HIST C at IL. This unit follows DEP-R24-HIST for DEP-R24-RIGID, its sibling row in REV-DEP's A1-REMAINDER M11 family, whose kernel statement already carries measure preservation (`hT`) as a hypothesis; the §9(b) accounting lists the row as conditional on IL, a hypothesis the theorem already states. M4's class is not re-examined.

## 3. Part U: the three U rows

Each row receives exactly one class. Precedence, applied mechanically to the measurements: (i) a sufficiency witness at a condition and a countermodel satisfying that condition on which the row's conclusion fails is a control failure and a stop; (ii) otherwise a sufficiency witness at X strictly weaker than G, with a model satisfying X and not G, gives C at X (D if X is G0); (iii) otherwise need = G gives A or B by the consumer test; (iv) otherwise U. A row not decided within its budget stays U, and that is a stated outcome.

### 3.1 U1: MX-sel

- **Site.** Main §3.3, *Remark (selection of the identification)* (trace paragraph `papers/Main.md#178@L382` at the text base). Candidate consumer: the non-selection clause of ledger item (viii) (Main §4.5), which cites the Remark.
- **Claim.** For `φ` on `S`, a law `μ` with `φ_*μ = μ`, and any criterion `𝒞` on identifications `β : S → ∏_{i∈V} S_i` whose value depends only on the shape, `βφβ⁻¹` and `β_*μ`, no selection from the values of `𝒞` singles out, up to `G_rel`, an identification in which `φ` couples two sites.
- **Why U.** The proof uses `βφ` as an identification. It is a bijection `S → ∏ S_i` only when `φ` is bijective. G is sufficient on paper. No countermodel at a weaker condition and no sufficiency proof at one are recorded (`comp/rows.tsv`).
- **Reformulation (target K-MX1).** For identifications `β`, `γ`, every criterion of the class takes equal values at `β` and `γ` exactly when `β⁻¹γ ∈ Z(φ, μ) = {c ∈ Sym(S) : cφ = φc, c_*μ = μ}`. The two directions are separate statements, with separate witnesses (§A.34): (→) the criterion "equal data to `β`" belongs to the class; (←) direct computation. A selection singles out `β` when every identification it contains is equivalent to `β`. Hence the conclusion holds at `(φ, μ, β)` exactly when `Z(φ, μ) ⊄ β⁻¹ G_rel β`, with separate witnesses: (→) applied to the selection of identifications with equal data to `β`, whose members are the `βc` with `c ∈ Z(φ, μ)`; (←) a `c ∈ Z(φ, μ)` outside `β⁻¹ G_rel β` puts `βc`, inequivalent to `β`, in every selection containing `β`. Under G, `c = φ` gives the Remark.
- **Menu applicability (target K-MX2).** On a finite `S`, a `φ`-invariant law is supported on periodic points. Every instance of the Remark's setting therefore satisfies IL, and W1 and W2s on `supp μ`. FI∞, W4, W4>s, E1, NR and IP are defined for a visible–hidden realization, and the Remark fixes none; W5 is not weaker than G (REV-IV `RESULT.md` §9) and needs no countermodel. The record states them inapplicable unless the reviewer names a reading; a named reading is then checked on any countermodel, and no row is added.
- **Decisive question.** Is there a finite `S` of some shape, a non-injective `φ`, a `φ`-invariant `μ` and an identification `β` in which `φ` couples two sites, with `Z(φ, μ) ⊆ β⁻¹ G_rel β`? Or does the conclusion hold for every map with an invariant law?
- **Decision rule.**
  - A kernel-checked countermodel as in the decisive question gives need = G, since by K-MX2 it satisfies every applicable menu condition strictly weaker than G. The consumer test of REV-IV §4 is then applied to ledger item (viii)'s non-selection clause:
    - A if the clause is asserted of nature without G among its hypotheses, and its conclusion does not survive with G carried as a local hypothesis beyond the added hypothesis;
    - B if the clause survives as a conditional on G, or G is supplied by a stated hypothesis or by a posit other than (iii) (B with source (xiii) where the clause concerns the selected (xiii) update), or no consumer asserted of nature exists.
    
    The reading of the clause follows the owner's answer to §9 question 2 where one is given before freeze, and otherwise the reviewer's reading. The dependency path is recorded.
  - A kernel proof, or a reviewed exact paper derivation, that the conclusion holds for every map with an invariant law, with a non-injective model on which it holds, gives C at IL. A proof that needs an off-menu condition X strictly weaker than G gives C at X, flagged off-menu.
  - Otherwise U.
- **Method.** Lean first (§A.47 item 5), because the Remark is a finite statement with a formal form: K-MX1 and K-MX2 over arbitrary finite `S`, the G-specialization as control (S), and any countermodel checked by `decide` on a finite carrier. Discovery is by exact finite enumeration in integer arithmetic over shapes `(2, 2)` and `(2, 3)`: every map `φ`; `μ` ranging over the generic invariant law (distinct weights on distinct periodic cycles, so that `Z(φ, μ)` is smallest) and the uniform law on the periodic points; every `G_rel` class of identifications. Shapes with `|S| ≥ 8` are not enumerated. If `decide` over the permutations of the carrier exceeds the limits of §7, `Z(φ, μ) = {id}` is proved by hand from fixed points and preimages for a countermodel whose functional graph has no nontrivial automorphism.
- **Controls.**
  - (S) under G, K-MX1 with `c = φ` yields the Remark's statement in one line.
  - (E+) positive control: for every bijective `φ` and every coupling `β` in the enumeration, `Z(φ, μ) ⊄ β⁻¹ G_rel β`. A bijective exception is an enumerator defect and voids the row.
  - (E×) independent recomputation: for any reported countermodel, a separate brute force over all `|S|!` identifications evaluates the explicit criterion "equal data to `β`", lists its selected set and its `G_rel` classes, and does not use the centralizer code. It must agree with the enumerator and with the kernel check.
  - (W) wrong-classification detector: before C is accepted, the reviewer searches the enumeration population for a countermodel (§A.31 skepticism toward a favourable reading); before A or B is accepted, the reviewer applies the consumer test independently and checks whether G reaches the clause through (xiii) or another stated hypothesis.
- **Budget.** At most 150 new Lean lines and 8 Lean invocations; enumeration at most 60 CPU-minutes.

### 3.2 U2: GR-BD

- **Site.** GR §3.2, Step 2, *Lemma (Boundary-only dependence)*, part (b) and its proof (trace paragraphs `papers/GR.md#50@L112`, `#57@L126`, `#325@L682`; `book/appendix-b-derivations.md#78@L179`, `#79@L183` and their FULL mirrors).
- **Claim.** Under H-BD, for `t = nΔt`, `Σ_j |T_ij(t) − T^{(B)}_ij(t)| ≤ 2t/τ_BD`. Part (a) uses the coupling-graph cone only and is not at issue.
- **Why U.** The proof uses injectivity of `φ`: "elements of `S_s` share their `V × B` components through step `s`, so injectivity of `φ` makes their `D` components at step `s` distinct". REV-IV read it as C at W1 with no sufficiency witness. Under the lemma's preparation (uniform hidden prior, every visible row) every state of the finite carrier has positive probability, so W1 there coincides with G: the reading names no condition strictly weaker than G.
- **Decisive question.** Does bound (b) hold under a condition strictly weaker than G, and does it fail with no condition? The proof step uses only the off-menu candidate FVB (fibre injectivity over `V × B`): for every `(v, b)`, `d ↦ φ(v, b, d)` is injective on `𝒞_D`. G implies FVB, and FVB does not imply G (`φ(v, b, d) = (v₀, b₀, d)`). FVB suffices: by induction from `S_0 = 𝒞_D` the elements of `S_s` have distinct `D` components at step `s`, those of `S_{s+1}` share their `V × B` components at step `s + 1`, and FVB at `(v_s, b_s)` makes their `D` components distinct. FVB is not FI∞, which fixes the hidden value and varies the visible one (REV-MIN `FIAt`). Nor is it injectivity of `d ↦ π_D φ(v, b, d)`, which G does not imply (the swap `φ(v, b, d) = (d, b, v)` on bits is bijective and fails it) and which is therefore not an admissible off-menu condition under REV-IV §3.
- **Decision rule.**
  - A sufficiency witness for X (kernel, or reviewed paper derivation), with X strictly weaker than G and a kernel-checked model satisfying X, H-BD and the lemma's setting with `φ` not injective, gives C at X, flagged off-menu if X is not on the menu. With kernel countermodels at G0 and at each menu condition tested that does not imply X (FI∞, W4), it reads "C at X"; otherwise "C, X sufficient, sharpness open".
  - A proof of (b) with no condition gives D.
  - Countermodels satisfying H-BD with bound (b) violated, covering every menu condition strictly weaker than G that does not coincide with G under the lemma's preparation, and no sufficiency witness, give need = G. The record states for each of W1, W2s, FI∞, W4, W4>s, E1, NR, IP and IL which countermodel satisfies it, or why it coincides with G there (W1 and W2s do, because the prepared support is the whole finite carrier). The consumer test then reads GR's own statement that Steps 2 and 3 are consistency checks used by no result of §8.5(b): B unless the reviewer finds a consumer asserted of nature that fails with G local, which gives A.
  - Otherwise U.
- **Method.** Lean first, on finite types, in counting form so that no real analysis is needed: for `φ` on `𝒞_V × 𝒞_B × 𝒞_D`, a map `φ^{VB}`, and H-BD as "at most `k` values `d` with `π_{VB} φ(v, b, d) ≠ φ^{VB}(v, b)` for every `(v, b)`", FVB gives at most `n·k` values `d` whose `n`-step `V × B` path leaves the reference path. The `ℓ¹` bound follows by the paper's averaging, which the reviewer checks unchanged. Countermodel candidate at G0: bits for `V` and `B`, `|𝒞_D| = 4`, `k = 1`, the deep sector collapsed to one value `d_bad` after one step, and `d_bad` flipping the visible bit; at `n = 2` every path leaves, against the counting bound `n·k = 2`. The kernel check states the violation of bound (b) itself: with `φ^{VB}` the identity, `φ(v, b, d) = (v, b, d_bad)` for `d ≠ d_bad` and `φ(v, b, d_bad) = (1 − v, b, d_bad)`, `Δt/τ_BD = 1/4`, the sum `Σ_j |T_ij(2Δt) − T^{(B)}_ij(2Δt)|` is `3/2`, above `2t/τ_BD = 1`. The record states which menu conditions the model satisfies (by hand it satisfies FI∞ and E1, and fails W4 and FVB), each kernel-checked.
- **Controls.**
  - (S) G implies FVB in one line (an injective map is injective on each fibre `{(v, b)} × 𝒞_D`), so the generalized lemma specializes to the stated one.
  - (X) every countermodel and the non-injective model are kernel-checked, H-BD included.
  - (W) wrong-classification detector: the G0 countermodel must violate X; if it satisfies X, the sufficiency claim is contradicted and the stop of the precedence rule applies.
- **Budget.** At most 250 new Lean lines and 10 Lean invocations.

### 3.3 U3: DEP-R24-RIGID

- **Site.** `OIBridge/ObservableRigidity.lean`, census family "A1-RIGID-1 measured observable recurrence and rooted P-indivisibility" (status kernel-only, no manuscript citation); REV-DEP row R24-RIGID (A1-REMAINDER M11). Theorems `exists_bounded_gap_nearReturn`, `exists_reviving_return_of_overlap`, `exists_pIndivisibleWithin_of_nonPermutation`.
- **Claim.** For `T : S ≃ᵐ S` preserving a probability `μ`, a finite readout `X` with positive cell masses, `2 ≤ |V|`, and compact closure of the joint L² indicator orbit: bounded-gap simultaneous near-returns; a revival after an overlap; and, from a non-permutation rooted map at `s`, C4r and P-indivisibility within some `n > s`.
- **Why U.** The premise review validated sufficiency of G only (VALIDATED-NARROWER). No countermodel shows need = G. The proofs use `T` through forward preimages and the Koopman isometry of a measure-preserving map, which needs no invertibility; `rootedFamily` is, however, defined through `MeasuredReciprocity.transition`, typed on `Equiv.Perm S`, and the generalization exceeded REV-IV's Lean cap.
- **Decisive question.** Do the three theorems hold for a measurable `T : S → S` preserving `μ`, with every other hypothesis unchanged?
- **Decision rule.**
  - Kernel generalizations of the three theorems, with the forward family defined by preimages under `T^[n]`, control (S), and a kernel-checked model satisfying the hypotheses with `T` not injective, give C at IL. Without a kernel countermodel at G0 the row reads "C, IL sufficient, sharpness open".
  - A kernel countermodel (a non-injective measure-preserving `T` meeting the compactness and positivity hypotheses on which the conclusion fails) gives need = G, since it satisfies IL, and W1 and W2s on the support. The consumer test reads the census entry (no manuscript citation) and REV-IV's trace assignments for the module: B unless a consumer asserted of nature is found, which gives A.
  - Otherwise U.
- **Method.** Lean first: a forward `rootedFamily` on `T : S → S` with `MeasurePreserving T μ μ`, using `Lp.compMeasurePreserving`, which needs no inverse; the three theorems re-proved over it; existing lemmas on `main` reused. The non-injective model for the C reading: `S = {0, 1, 2}`, `T(0) = 1`, `T(1) = 0`, `T(2) = 0`, `μ` uniform on `{0, 1}`, `X(0) = X(2) = a`, `X(1) = b`. Its indicator orbit is finite, so its closure is compact. Since this map is invertible modulo a null set, a reviewed paper control adds a map that is not invertible modulo null sets: a rotation of a finite cyclic group times the one-sided Bernoulli shift, with the readout on the first factor.
- **Controls.**
  - (S) the forward family at `T = ⇑e` for `e : S ≃ᵐ S` equals `rootedFamily` (definitional or one line), and the generalized theorems specialize to the originals.
  - (X) the model is kernel-checked, measure preservation, positive masses and compactness included.
  - (W) wrong-classification detector: outside the (S) block, no hypothesis, definition or term of the generalized file has a type mentioning `S ≃ S`, `S ≃ᵐ S`, `Equiv.Perm S`, or `Function.Injective`, `Function.Surjective` or `Function.Bijective` of `T`, and none applies `.symm` or `⁻¹` to `T` or its iterates. `Equiv.Perm V` (permutation matrices on the readout alphabet, as in `overlap_of_nonPermutation`) and `Eq.symm` or `Ne.symm` on propositions are permitted. The screen covers the file and the statements of the `OIBridge` lemmas it applies, and is tested on a copy that reintroduces `T.symm` (must fail) and on the unmodified file (must pass). `rotation_matrix_control` and `bernoulli_matrix_control` compiling in the same environment is an environment control.
- **Budget.** At most 350 new Lean lines and 12 Lean invocations.

## 4. Part L: the Layer-0 assessment

**REV-IV's Layer-0 items as frozen** (REV-IV `PLAN.md` §9):

- **(a)** Controls the retirement must preserve. "Preserved" means the conclusion is unchanged, with at most the row's own need added as an explicit hypothesis; G is allowed as a local hypothesis. The list: S ⇔ D ⇔ Q_fb and the characterization theorem; Lemma 3 on the eventual-image representative and its whole-carrier clause under G; the stochastic-inverse and readback lemmas; recurrence-scale P-indivisibility and the routed-readback discharge of (C4); CP-indivisibility and the doubly stochastic marginal; the non-permutation witness; C5; unavoidable hidden predictive memory and the capacity bound (C3); the cone and Bell corollary and §4.6; the continuous path; the all-time consolidation no-go, with its form without G reported as a change in content; the one-step coherence theorem; REV-FR FR-1–FR-3, REV-MIN's verdicts, REV-OBS's §5 verdicts, REV-RED L1–L4, and REV-III's K1, K3 and K0 rows. A control that changes beyond its added hypothesis fails (a).
- **(b)** Accounting of empirical content, in place of the independent-prediction requirement for a pure removal: the predictions unchanged; those that become conditional, and on which local hypothesis; the previously excluded observations that become admissible; and whether any empirical falsifier is lost. It is made under the representation-choice reading of (iii) and under the commitment reading, and is not described as a new prediction. P1 and the weakened M14 no-go are reported. P2a and P2b are the only postdiction candidates, and a candidate counts only if it follows from the revised premises with no added posit, does not follow under (iii), and matches a measured datum not used in building the revision.
- **(c)** Hard to vary. (c1) each local hypothesis is its row's need, fixed by a sufficiency witness and a sharpness countermodel from the menu of §3, and is not chosen to fit, applied as REV-IV `RESULT.md` §7(c) applied it: a sharpness countermodel where the condition is claimed weakest, and an off-menu condition entered under REV-IV §3, as for I1, I2 and M2; (c2) under RETIRE no global replacement commitment, and under WEAKEN-TO-X a global X with G ⇒ X takes the accounting while a global X not implied by G takes the full independent-prediction requirement; (c3) keep, a global weakening to W2s, a global weakening to FI∞ ∧ W4, and retire are each decided by a stated result, and a global weakening to X is rejected iff no non-circular row needs X globally; (c4) a class changes after its witness is read only through a new kernel or exact result; (c5) every row is read by its mathematics; (c6) A, A_X and B follow the consumer test, not the phrasing.

**The owner's clarification** (#914 comment 7484392683, `amaybaum`, 2026-12-07T14:01:25Z, section 3, quoted in REV-IV `PLAN.md` §14):

> | Foundational revision | Requirement |
> |-|-|
> | Pure removal of a posit | Full accounting of changes in empirical content |
> | Strict logical weakening of an existing posit | Same empirical-content accounting |
> | Introduction of a new independent physical condition | Independent prediction or postdiction required |
>
> A genuine weakening should not be required to generate an additional prediction simply to justify removing an unnecessary restriction.
>
> Preserve the remaining Layer-0 requirements and disclose every lost falsifier.

The ruling at #914 comment 7484157532 adds: "Retain the full independent-prediction requirement for introducing new physical assumptions or replacement mechanisms."

**Candidate assessed.** REV-IV's §8 rule, run on the completed row table (§6), names the candidate: removal (RECOMMEND-RETIRE); strict logical weakening to X with G ⇒ X witnessed; or a new independent condition X not implied by G. Under RECOMMEND-KEEP the Layer-0 test does not apply and is recorded as not applicable. While a U row remains, (a) and (c) are assessed for the rows classed, and (b) is recorded as not assessable.

| Item | Existing results preserved, as controls | Independent prediction or postdiction | Decision rule |
|-|-|-|-|
| (a) | The frozen list above, unchanged. Each control is checked against its row in the completed row table: REV-IV's accepted classes and the three classes of §3 | Not required | Pass iff the reviewer records every listed control as preserved with at most its row's need added, and the M14 content change reported. Fail iff a control changes beyond its added hypothesis, naming it. Recorded as `layer0-a` ACCEPT or REJECT |
| (b) | The same list, as the "unchanged" and "conditional" entries | Removal and strict weakening: none required; the accounting stands in its place. New independent condition: a qualifying P2a or P2b, checked against the three conditions; no further candidate is sought | Pass iff (i) no row is U; (ii) every B and C row's hypothesis is listed with its count; (iii) P1, the M14 targets and any observation newly admissible through the three rows are listed; (iv) every lost falsifier is disclosed under the commitment reading, including any change to ledger item (viii)'s non-selection clause from MX-sel; (v) for a new independent condition, a qualifying P2 is recorded. Fail names the missing part. Recorded as `layer0-b` |
| (c) | (c1), (c4) and (c5) as recorded by REV-IV for its rows, extended to the three rows | As (b) through (c2) | Pass iff (c1)–(c6) each hold: (c1), (c4), (c5) for the three rows; (c2) for the candidate; (c3) with each variant decided by the row counts (keep rejected iff no A row and no class O row forcing G; each global weakening rejected iff no non-circular row needs it globally); (c6) for the three rows, with REV-IV's 41 B rows resting on its accepted result review and not re-audited. Recorded as `layer0-c` |

Retirement, weakening, a replacement condition and every manuscript change remain owner decisions (§A.50 items 2 and 6).

## 5. Part I: integration planning

Planning only; nothing lands under this unit. Each record is a directory under `verification/programmes/oi-qm/reversibility/` on its own branch. Each branch contains its predecessors, and REV-IV's branch contains all five. No head is an ancestor of `main` at `dc3231a3`. REV-IV `RESULT.md` §10 classes each predecessor reference as support off `main` (a gap), and records that REV-IV lands no earlier than the five.

| Record | Location, status | What REV-IV needs from it |
|-|-|-|
| REV-FR | `research/rev-fr-1741-20261206`, head `6944afc7d96158f105254bc2f5eb9b2617385b59`; results #1741 comment 7462620228. Head commit applies independent-review wording fixes; its Standing still reads review pending. No Lean output file is recorded | `ForwardRootedRealization`, `toForward`, FR-1, C3 (`c3_support_return_not_bijective`), C4, `forwardReturnRealizable_iff_pper`, `c4_return_not_periodic`; witnesses of I1, I2, II1, M8, M13, M14; module imported by `RevIV.lean`; Layer-0 (a) controls FR-1–FR-3 |
| REV-MIN | `research/rev-min-1741-20261206`, head `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`; results #1741 comment 7464387776. RESULT records the independent non-author review (REVISE), fixes applied | `FIInfty`, `W4`, the menu order (`returnsOnSupport_of_bijective`, `fiInfty_of_returnsOnSupport`, `w4_of_returnsOnSupport`), `fwd_pIndivisible_of_return_nonperm`, `m3_facts`, `PhiF_*`, `pushMat_mem_unitaryGroup_iff`; modules imported; Layer-0 (a) controls |
| REV-OBS | `research/rev-obs-1741-20261206`, head `cc82efdcbcba86034b88e9763451846feceb9b76`; results #1741 comment 7472495439. Standing: independent non-author result review ACCEPT WITH FIXES, applied | `six`, `uniformReal`, `nr_of_bijective`, `fiInfty_w4_of_nr`; M15 under readings (a) and (b); P1; module imported; Layer-0 (a) and (b) |
| REV-RED | `research/rev-red-1741-20261207`, head `2ac7986f765d852fc538364405b8f24c578d58f9`; results #1741 comment 7477924331. Standing: review at `3a989f73`, ACCEPT WITH FIXES, fixes 1–6 applied | `fr_reduced_agreement`; M15 reading (a) as a conditional theorem; Layer-0 (a) control L1–L4 |
| REV-III | `research/rev-iii-1741-20261207`, head `fe4e53e90633245e411da68fa297e9e3676cbf92`; results #1741 comment 7483477059. Commit `e8d72a11` applies review fixes 1–9; its Standing still reads WIP / UNVERIFIED with the review pending | the census output and the cited set (T2), K0, K1, K3, the 15 carried rows; Layer-0 (a) controls K1, K3, K0 |

**§A.42 item 8 classification.** Every REV-IV reference to these records is support off `main` (a gap), because each supports a class, a witness or a control of REV-IV (REV-IV `RESULT.md` §10). The records' own references: each record's PLAN text lands with it (support on `main` once landed); owner approvals are provenance, quoted in Standing; `OIBridge` and REV-DEP references are support on `main`; and each record's references to its predecessors are support off `main` until those land. A further gap common to REV-IV and REV-III: classes that rest on review verdicts whose texts are in neither record.

**§A.46 item 8 conditions.**

| Condition | REV-FR | REV-MIN | REV-OBS | REV-RED | REV-III |
|-|-|-|-|-|-|
| Substantive, nonredundant result | met | met | met | met | met |
| Scope and evidence limits documented | met | met | met | met | met |
| Independent non-author review; landing checks incl. §A.42 item 8 | review made (head commit); Standing still reads pending; own item 8 table complete | met; tracing open (REV-FR gap) | met; tracing open (REV-FR, REV-MIN) | met; tracing open (three predecessors) | review fixes applied; Standing stale; review text not in record; tracing open |
| Accountable Issue | #1741 | #1741 | #1741 | #1741 | #1741 |
| Verification status and a remediation plan per open gap | status in Standing (stale); no remediation plan | status stated; no remediation plan | status stated; no remediation plan | status stated; no remediation plan | WIP / UNVERIFIED; no remediation plan |
| Explicit preservation rationale and a separate owner decision authorizing merge | missing | missing | missing | missing | missing |

**Proposed integration form**, for owner decision (§9 question 5):

- **REV-FR, REV-MIN, REV-OBS, REV-RED:** preserved research records under §A.46 item 8, landed in ancestry order (FR, MIN, OBS, RED), each with a preservation note stating its rationale, verification status and remediation plans. REV-FR's Standing is corrected to record its review, and the review texts on which each record relies are located and landed with it or quoted in it.
- **REV-III:** a preserved research record, landed after REV-RED, with its Standing corrected to record the review at `e8d72a11` and its review text landed. Its "keep" verdict is kept as generated, with its circular support stated as the record already states.
- **REV-IV and this unit:** land after REV-III, with the premise-review and result-review texts on which REV-IV's classes rest. Landing is separate from this unit.
- **Not needed:** none. Each of the five supports a REV-IV class, witness or Layer-0 control.

## 6. Verdict rule (generated from the measurements)

**Rendering.** The completed row table is REV-IV's `comp/rows.tsv` with exactly its three U lines replaced. A mechanical check confirms that the difference is three lines. REV-IV's `comp/rev4_decide.py` is run in a copy whose difference from REV-IV's script is limited to: (1) reading `comp/rows.tsv` and the review files from this unit's record, and every other record file (trace outputs, `lean/RevIV.lean`, `lean/RevIV.out`) from REV-IV's record at `c9db9687c1398a37bf44222075cdf6e8b1502bf3`; (2) an output entry for this unit's Lean file; (3) the (K) checks (forbidden tokens, errors, axiom lines, and the line cap of §7) applied to this unit's Lean file as to `RevIV.lean`; (4) this unit's kernel (S) and (X) names added to the script's (S) and (X) lists; (5) `classes-U` required to be ACCEPT beside REV-IV's `P` and `classes`, which this unit's `review_result.tsv` carries unchanged from REV-IV's with their source stated. The §8 branches are unchanged. The diff is recorded and checked against this list (§9 question 3). Controls (E+) and (E×) are written as `green` or `failed` to `comp/controls_u.tsv` by the scripts that compute them, and the reviewer records (W) for each row in the same file; the verdict reads that file and the script's output, not log text. The reviewer's verdicts are recorded in this unit's `review_result.tsv` in REV-IV's format, with items `classes-U`, `layer0-a`, `layer0-b` and `layer0-c`. The script's printed line is the REV-IV §8 outcome. This unit's verdict is generated from that output and from the control states:

- **STOP**: a hard stop of §7 fired, or any control failed (REV-IV's K, S, X, T1–T5, P and witnesses as the script re-checks them; this unit's (S), (X), (E+), (E×), (W)). No class or outcome is rendered. A row's own Lean budget exceeded is not a stop: that row stays U (§3), and the other rows continue.
- **COMPLETE**: all controls green; the reviewer accepts a class other than U for each of MX-sel, GR-BD and DEP-R24-RIGID; and each of `layer0-a`, `layer0-b` and `layer0-c` carries a reviewer verdict, ACCEPT or REJECT, or the §8 outcome is RECOMMEND-KEEP, which needs no Layer-0 assessment. A Layer-0 REJECT under COMPLETE is a measured result: REV-IV's §8 then returns INCOMPLETE with the failed part named, and that line is final for this unit, not pending.
- **PARTIAL**: all controls green, and some row stays U or some Layer-0 part has no reviewer verdict. The verdict names each.

The verdict text reports the §8 outcome line verbatim and the class, need and witnesses of each of the three rows. RECOMMEND-RETIRE or RECOMMEND-WEAKEN-TO-X is a recommendation only.

## 7. Stops, resources and writer rules

**Hard stops:**

- any control failure, forbidden token (`sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by`, `extern`) or axiom line outside `propext`, `Classical.choice`, `Quot.sound`;
- a sufficiency witness and a countermodel for the same condition on one row (§3 precedence (i));
- a contradicted predecessor verdict, Main statement or kernel theorem on `main`, reported to the owner at once;
- any file listed in §2 changed at execution start against the text base;
- any step outside scope: a new row, a trace, census or audit re-run, an edit to a REV-IV or predecessor file, a manuscript, ledger, `OIBridge`, registry or `AGENTS.md` change;
- more than 750 new Lean lines in all;
- a Lean invocation longer than 20 minutes, or more than 30 Lean invocations in all;
- peak resident memory above 6 GB in any process, enforced by a watchdog on resident memory;
- free disk below 500 MB on the filesystem holding the session; below 250 MB, progress is preserved and work suspended (§A.40);
- a GitHub write not covered by the owner's authorization, or a §A.49 mismatch.

**Resources and writer rules:**

- One writer. The branch is named at freeze and cut from REV-IV's head; no merge, no push to `main`, no force-push.
- Lean only in the existing prebuilt environment, one process at a time under the lock: `lake env lean` against the pinned Mathlib and the compiled predecessor modules. No Mathlib download, no `lake update`, no `lake build` of new targets.
- Python with `python3 -I`, under `nice`.
- No workflow dispatch; cheap local checks only (§A.40).
- One fresh independent reviewer, author of none of REV-DEP, REV-IV and this unit, for the three classes and the Layer-0 assessment (§9 question 4). The writer reviews none of its own work.

## 8. §A.42 item 8 trace

| Reference | Claim it supports | Class |
|-|-|-|
| `3bc7a92607d793196d4be94d2a38f09d34bff0d4`; `origin/main` `dc3231a30f9feb9266954db870183608e1c05c2a` | the text of the three sites; the identity check of §2 | support on `main` |
| `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` (`ObservableRigidity`, `MeasuredReciprocity`) | the RIGID statements and the lemmas reused | support on `main` |
| REV-DEP `verification/audits/foundations/reversibility-dependency-1741-20261203/` (`6555041d15499d4b73f5cf20cab097211e95c652`) | menu definitions W1–W7; R24-RIGID, R24-HIST | support on `main` |
| REV-IV `c9db9687c1398a37bf44222075cdf6e8b1502bf3` (`PLAN.md`, `RESULT.md`, `RECOMMENDATION.md`, `comp/rows.tsv`, `comp/review_premise.tsv`, `comp/review_result.tsv`, `comp/rev4_decide.py`) | classes, menu, decision rule, Layer-0 text, the reused rows and the decision script | support off `main` (gap); this record lands no earlier than REV-IV |
| REV-FR `6944afc7…`, REV-MIN `98fe7c7e…`, REV-OBS `cc82efdc…`, REV-RED `2ac7986f…`, REV-III `fe4e53e9…` | REV-IV's classes and controls, and the menu definitions (`FIAt`, `W4`) used in §3 | support off `main` (gap); closed only by landing (§5) |
| the REV-IV premise and result review texts | the classes REV-IV accepted, reused here | support off `main` (gap); not in REV-IV's record |
| #914 comment 7489559802 (`amaybaum`, 2026-12-07T16:59:02Z) | authority for this plan; quoted in the preamble | provenance |
| #914 comment 7489646124 (`amaybaum`, 2026-12-07T17:02:02Z) | the scope direction; quoted in the preamble | provenance (text quoted) |
| #914 comments 7484157532, 7484392683 (`amaybaum`, 2026-12-07T13:52:28Z and 14:01:25Z) | Layer-0 rulings; quoted in §4 | provenance (text quoted) |
| #1741 comment 7488436113 | REV-IV results and owner questions | provenance |
| #1741 comments 7462620228, 7464387776, 7472495439, 7477924331, 7483477059 | predecessor results posts (§5) | provenance |
| #1741 comment 7484850186; #914 comments 7484828933, 7487438236 | REV-IV freeze, execution, implementation corrections | provenance |

## 9. Owner questions

1. **Freeze and execution.** Approve freezing and executing this plan (§A.50 items 2 and 5), with the budgets and stops of §3 and §7?
2. **Consumer for MX-sel.** If MX-sel needs G, REV-IV §4's consumer test is applied to ledger item (viii)'s non-selection clause. Which reading applies: (a) a statement about nature's configuration space and dynamics, with no hypothesis on `φ`; or (b) a statement about OI's representation, which under ruling 2 is bijective by choice, or about the class of OI models, conditional on the update's properties? Under (a) the row is A only if the reviewer also finds that the clause's conclusion does not survive with G carried as a local hypothesis beyond the added hypothesis; an A row makes REV-IV's §8 return RECOMMEND-KEEP. Otherwise, and under (b), the row is B, and the outcome is decided by the other rows and the Layer-0 assessment. A ruling before freeze fixes the reading; without one, the reviewer records a reading in the review file before the row's countermodel is kernel-checked.
3. **Rendering.** Approve running REV-IV's decision script in a copy that changes only the five items listed in §6, with the diff recorded and checked, as an implementation adaptation that leaves the §8 criteria unchanged?
4. **Reviewer.** One fresh independent reviewer for Part U and Part L. REV-IV's result reviewer is eligible and has read the rows; reuse is permitted under §A.41. Which?
5. **Integration.** For the separate integration decision: approve the proposed form of §5 (four preserved records in ancestry order, then REV-III with its Standing corrected, then REV-IV with this unit), and the landing of the review texts the classes rest on?
