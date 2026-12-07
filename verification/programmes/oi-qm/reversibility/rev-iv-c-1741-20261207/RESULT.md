# REV-IV-C (#1741): result of the completion of REV-IV for posit (iii)

**Standing.** A research record on branch `research/rev-iv-c-1741-20261207`, cut from REV-IV's head `c9db9687c1398a37bf44222075cdf6e8b1502bf3` and landed on `main` with its predecessor records by the REV-INTEG integration (#1741). It executes the frozen unit plan `PLAN.md`. Owner decision (#914 comment 7491298943, quoted in the freeze record #1741 comment 7491371557): freeze and execution approved; MX-sel read under option (b) of plan §9 question 2; the decision-script copy limited to the five changes of plan §6; REV-IV's independent result reviewer reused; the reading of MX-sel "must not be used to conceal any genuine loss of scientific content". No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed, and no REV-IV or predecessor file is edited. The record is on `main`, and the review texts on which its classes rest are landed: this unit's as `REVIEW.md` (provenance in `REVIEW-PROVENANCE.md`), REV-IV's in REV-IV's record. The independent result reviewer (REV-IV's, reused) recorded ACCEPT WITH FIXES on head `4678b93c`; fixes 1–5 were applied in its exact text, and on head `77e653ff` the reviewer recorded `layer0-b` ACCEPT. The reviewer's records are `comp/review_result.tsv` (`classes-U`, `layer0-a`, `layer0-b`, `layer0-c`) and the (W) rows of `comp/controls_u.tsv`.

**STATUS: COMPLETE.** Every control is green: REV-IV's K, S, X, T1–T5, P and witnesses as the script re-checks them; this unit's (K), (S), (X), (E+), (E×) and the reviewer's (W) for each row. The reviewer accepts a class other than U for each of MX-sel (B, need G), GR-BD (C at FVB, off-menu) and DEP-R24-RIGID (C at IL), and each of `layer0-a`, `layer0-b` and `layer0-c` carries the verdict ACCEPT. The decision script prints the REV-IV §8 outcome line:

```
OUTCOME: RECOMMEND-RETIRE
```

This is a recommendation to the owner. It retires no posit: retirement of item (iii), and every manuscript change that would follow from it, is a separate owner decision under §A.50 items 2 and 6. The recommendation rests on a pure removal with the empirical-content accounting of §5(b) in place of an independent prediction (owner clarification, plan §4), with every lost falsifier under the commitment reading disclosed there.

**Goal link (§A.47).** Serves #1741 and §A.29's rule that a substratum posit is kept only where observation forces it or a stated result needs it. The unit decides, for the three U rows of REV-IV, whether each needs bijectivity of the update (G), and whether REV-IV's Layer-0 parts pass. It does not decide whether item (iii) is retired.

## 1. Recipe

Lean environment: as REV-IV `RESULT.md` §1 (toolchain `leanprover/lean4:v4.33.0`, the pinned Mathlib build of `verification/lean-mathlib/`, `OIBridge` at `4a2c1d9bbffd72e13936fa194c1f607e90854a0e`). The four predecessor modules are compiled first into `$OUT` from this branch's tree (REV-FR `ForwardRootedReturn.lean`, REV-MIN `ForwardChannel.lean` and `ForwardOrder.lean`, REV-OBS `InterventionNecessity.lean`, each with `lean -o` and `-R` at its directory). Then, from the record directory:

```
lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean -R lean lean/RevIVC.lean"
python3 -I comp/mx_enum.py
python3 -I comp/mx_cross.py
python3 -I comp/rigid_screen.py
python3 -I comp/rev4c_decide.py
diff ../rev-iv-1741-20261207/comp/rows.tsv comp/rows.tsv
diff -u ../rev-iv-1741-20261207/comp/rev4_decide.py comp/rev4c_decide.py
```

Expected: exit status 0 for the first five; output equal to `lean/RevIVC.out` (deprecation and linter warnings, 29 `#print axioms` lines; the directory prefix of the source path is removed from the warning lines, and the file's last two lines, the local wrapper's watchdog line and exit status, are not produced by the command), `comp/mx_enum.out`, `comp/mx_cross.out`, `comp/rigid_screen.out` and `comp/rev4c_decide.out`. `mx_enum.py` and `mx_cross.py` rewrite their own lines of `comp/controls_u.tsv`. The first `diff` reports exactly three changed lines, 72, 89 and 101 (MX-sel, GR-BD, DEP-R24-RIGID, each `U` before); the second reproduces `comp/rev4c_decide.diff` up to its labels. The decision script reads this record's `comp/rows.tsv` and `comp/review_result.tsv` at `HEAD`, the review files `comp/review_premise.tsv` and `comp/review_T5.tsv` from this record when present and otherwise from REV-IV's record at `c9db9687`, every other REV-IV record file from REV-IV's record at `c9db9687`, the predecessor outputs at `HEAD`, and REV-DEP's result at `6555041d15499d4b73f5cf20cab097211e95c652`.

SHA-256 of the record files other than this one:

```
15b787790a86d5d59cf388f94254e76862163e08ae441a7782dc3c40e1823f8e  lean/RevIVC.lean
68c82c7bf3c8d3e34752dbea7b1daeefd30cd880723225cc718e559019cfb254  lean/RevIVC.out
f3d2e3bab84d67785d7d0a88269ff081b6c4417afc699f9e68518f6a6e04454a  comp/mx_enum.py
fe93aff2885c03e2ba72d0a9ff2fc7d35a031a7401a088cc2708fc8366ec6fa0  comp/mx_enum.out
b30d9623dbacfc1eb3a30c113ab69514f8ec870837a3cd5c22b093dcc7468ab0  comp/mx_cross.py
1adc39eaa3856a23fef575a44f027aa6ab9f6017815c851cfdd0c10c72f278d8  comp/mx_cross.out
a818b73bc9e72bac0150128f95d76c1cd485d59ae82142829dcebde901f94aca  comp/rigid_screen.py
8a48828cd5e451288796fbda79986cb5fa61ec0e0d990bc77089172cbd996bf6  comp/rigid_screen.out
ba8bb102152827335c22039205791dbfb97bf10de28e0df69ab8f14591fe0d17  comp/controls_u.tsv
80deb26655c619ced0714e9f62301efd40736571d1a349029e538c6ee49f4640  comp/rows.tsv
acd08c41fcf67d878f85868909b7a43c07e1cccd97611b1a1fb36b1a62d9843b  comp/review_result.tsv
a718cc461282068ec00570a1451a203136689002e36d901bd7ceace977479755  comp/rev4c_decide.py
beb19691952762caa28524269d15368912258189d05a5f00241eb87dcef1a845  comp/rev4c_decide.diff
336308b01ade3b0c2a540b5d09d98bff8e52570a6fa18a026057005003b1971e  comp/rev4c_decide.out
```

**Base check at execution start.** `papers/Main.md`, `papers/GR.md`, `book/appendix-b-derivations.md`, `OIBridge/ObservableRigidity.lean` and `OIBridge/MeasuredReciprocity.lean` are identical at the text base `3bc7a92607d793196d4be94d2a38f09d34bff0d4` and at `origin/main` `71d084bbc1d8443720f2d7053e5b380eecebf364` (empty `git diff`); the two `OIBridge` modules are unchanged since `4a2c1d9b`. The GR-BD mirror in `book/The-Incompleteness-of-Observation-FULL.md` (near L1921) is identical; that file differs from the text base in one hunk, near L669, a Turing-machine paragraph that is not a site of any of the three rows (§9).

## 2. Kernel results (`lean/RevIVC.lean`)

One file of 738 lines: header 20, MX-sel 149, GR-BD 195, DEP-R24-RIGID 343 (sections `Rigid`, `RigidS`, `RigidModels`), `#print axioms` block 31. No `sorry`, `admit`, `native_decide`, `axiom`, `unsafe`, `implemented_by` or `extern`. Every axiom line is within `propext`, `Classical.choice`, `Quot.sound` (`fvb_of_injective` uses `propext` only; `mxData_eq_iff`, `mx1_mp`, `mx1_mpr`, `mx_noSelect_of_not_subset` and `mx_spec_bijective` use `propext` and `Quot.sound`; the rest all three). The file imports Mathlib's `GroupTheory.OrderOfElement`, `OIBridge.ObservableRigidity` and REV-OBS's `InterventionNecessity` (with REV-FR's and REV-MIN's modules beneath it). The two `ObservableRigidity` environment controls, `rotation_matrix_control` and `bernoulli_matrix_control`, are reported by `#print axioms` in the same run.

**MX-sel** (namespace `OIBridge.RevIVC`). For `φ : S → S`, `μ : S → ℕ` and identifications `β γ : S ≃ P`, `mxData φ μ β` is the pair `(βφβ⁻¹, β_*μ)` and `mxZ φ μ` the permutations commuting with `φ` and preserving `μ`.

- `mxData_eq_iff`: `mxData φ μ γ = mxData φ μ β ↔ γβ⁻¹ ∈ Z(φ, μ)`.
- K-MX1, two directions: `mx1_mp` (if every criterion on the data takes equal values at `β` and `γ`, then `γβ⁻¹ ∈ Z`, through the criterion "equal data to `β`") and `mx1_mpr` (if `γβ⁻¹ ∈ Z`, every criterion takes equal values).
- The Remark's conclusion `MxNoSelect H φ μ β` (no selection from the data singles out `β` up to `H`) holds iff some `c ∈ Z(φ, μ)` has `β⁻¹cβ ∉ H`, with one theorem per direction: `mx_noSelect_of_not_subset` (←) and `mx_subset_of_noSelect` (→).
- Control (S): `mx_spec_bijective`, for `e : Equiv.Perm S` with `μ` invariant, `c = e` gives the Remark.
- K-MX2: `mx2_support`, on a finite carrier an invariant law (`InvLaw`, `φ_*μ = μ`) is supported on periodic points, and `φ` is injective on its support.
- Countermodel: `mx_countermodel`. On `Fin 2 × Fin 2`, `mxPhi (x, y) = (min x y, x)` is not injective; `mxMu`, the uniform law on its periodic points `(0, 0)` and `(1, 1)`, is invariant; in the identity identification some output component depends on both inputs; `Z(mxPhi, mxMu)` is trivial (`mxZ_trivial`) and so lies in `G_rel` (`grel22`); and the Remark's conclusion fails at the identity.

**GR-BD.** `FVB φ`: for every `(v, b)`, `d ↦ φ (v, b, d)` is injective. `HBD φ φVB k`: in every fibre at most `k` deep values leave the boundary map.

- Control (S): `fvb_of_injective`, an injective update satisfies FVB.
- Sufficiency, counting form of part (b): `bd_count_of_fvb`, under FVB and H-BD, for every `(v, b)` and `n`, at most `n · k` deep values `d` have an `n`-step `V × B` path that leaves the reference path `φVB^[s] (v, b)`.
- Model with X and not G: `bd_fvb_model`, `bdX (v, b, d) = (0, 0, d)` on bits satisfies FVB and H-BD with `k = 0` and is not injective.
- Countermodels, with the lemma's preparation as `bdReal` (uniform prior `1/8` on `B × D = Fin 2 × Fin 4`, every visible row) and bound (b) at `t = 2Δt`, `φVB` the identity, `k = 1`, `Δt/τ_BD = 1/4`, as `BoundFails` (the sum `Σ_j |T_0j(2Δt) − δ_0j|` exceeds `2t/τ_BD = 1`):
  - `bd1_countermodel`: `bd1` collapses the deep sector to `0`, with `d = 0` flipping the visible bit (the plan's candidate). H-BD with `k = 1`, the sum is `3/2`, FI∞ and E1 hold, W4 fails, FVB fails, not injective.
  - `bd2_countermodel`: `bd2` sends `d = 0` to `d = 1` with a flip of the visible bit and every other `d` to `0`. H-BD with `k = 1`, the sum is `2`, FI∞, E1 and W4 (with `Γ_4` the identity) hold, FVB fails, not injective.

**DEP-R24-RIGID.** For a measurable `T : S → S` with `MeasurePreserving T μ μ`, `fwdFamily μ X T hpos n a b` is `μ(X = a, X ∘ T^[n] = b) / μ(X = a)`, by preimages only, and `fwdOrbit` is the joint orbit of the readout indicators under the Koopman operator built with `Lp.compMeasurePreserving`.

- `fwdFamily_isRowStochastic`, `fwd_sq_norm` and `fwd_bounded_gap_return` are the supporting lemmas.
- The three theorems, with every other hypothesis of the originals kept (finite readout, positive masses, `2 ≤ |V|`, compact closure of the joint indicator orbit):
  - `fwd_exists_bounded_gap_nearReturn`;
  - `fwd_exists_reviving_return_of_overlap`;
  - `fwd_exists_pIndivisibleWithin_of_nonPermutation`.
- `fwd_compact_of_finite`: on a finite discrete carrier the compactness hypothesis holds for every measure-preserving map.
- Control (S), section `RigidS`, the only part of the file that mentions `≃ᵐ`:
  - `fwdFamily_equiv`: at `T = ⇑e` the forward family is `rootedFamily`;
  - `fwdOrbit_equiv`: at `T = ⇑e` the forward orbit is `jointIndicatorOrbit`, by `rfl`;
  - `spec_bounded_gap`, `spec_reviving`, `spec_pIndivisible`: the original conclusions for `e : S ≃ᵐ S`, derived from the forward theorems.
- Model: `rigid_model`, the plan's map `rT` on `Fin 3` (`0 ↦ 1`, `1 ↦ 0`, `2 ↦ 0`, so `rT 1 = rT 2`), measure-preserving for the law `halfPair 0 1` (`rT_preserving`), readout `rX` with positive masses (`rX_pos`), `|V| = 2`, compact orbit closure.
- G0 countermodel: `rigid_g0_countermodel`. The constant map `gT` on `Fin 2` with the uniform law and the identity readout (positive masses, `g_pos`): `gT` is not measure-preserving, and its forward family has no bounded-gap near-returns (for `n ≥ 1`, `fwdFamily … n 1 1 = 0`).

## 3. Controls

| Row | Control | State | Source |
|-|-|-|-|
| all | (K) on `RevIVC.lean`: forbidden tokens, errors, axiom lines, 750-line cap | green | `comp/rev4c_decide.out` line "K (RevIVC)" |
| MX-sel | (S) `mx_spec_bijective` | green | script (S) list |
| MX-sel | (X) `mx_countermodel` | green | script (X) list |
| MX-sel | (E+) no bijective exception | green | `comp/mx_enum.py` → `comp/controls_u.tsv` |
| MX-sel | (E×) independent brute force | green | `comp/mx_cross.py` → `comp/controls_u.tsv` |
| MX-sel | (W) | green | the reviewer (`comp/controls_u.tsv`) |
| GR-BD | (S) `fvb_of_injective` | green | script (S) list |
| GR-BD | (X) `bd_fvb_model`, `bd1_countermodel`, `bd2_countermodel` | green | script (X) list |
| GR-BD | (W) | green | the reviewer (`comp/controls_u.tsv`); kernel evidence: both countermodels prove `¬ FVB` |
| DEP-R24-RIGID | (S) `fwdFamily_equiv`, `fwdOrbit_equiv`, `spec_*` | green | script (S) list |
| DEP-R24-RIGID | (X) `rigid_model`, `rigid_g0_countermodel` | green | script (X) list |
| DEP-R24-RIGID | (W) | green | the reviewer (`comp/controls_u.tsv`); screen evidence `comp/rigid_screen.out` |
| REV-IV | K, S, X, witnesses, T1–T5, P | green | `comp/rev4c_decide.out`, identical to REV-IV's `comp/rev4_decide.out` on every REV-IV control line |

**(E+), (E×).** `comp/mx_enum.out`, in integer arithmetic over shapes `(2, 2)` (256 maps, 232 non-injective, `|G_rel| = 8`, 3 classes) and `(2, 3)` (46 656 maps, 45 936 non-injective, `|G_rel| = 12`, 60 classes), with the generic and the uniform invariant laws:

- 85 056 bijective coupling instances, with no exception;
- 3 145 056 non-injective coupling instances on which the conclusion fails (generic law: 540 of 612 and 1 648 080 of 2 737 080; uniform law: 516 of 612 and 1 495 920 of 2 737 080);
- the conclusion holds on the remaining non-injective instances (72 and 96; 1 089 000 and 1 241 160).

`comp/mx_cross.out` recomputes the kernel countermodel and one `(2, 3)` countermodel by brute force over all 24 and 720 identifications, without the centralizer code. The criterion "equal data to `β`" selects one identification and two identifications respectively, all in the class of `β`. The enumerator also confirms the kernel countermodel (`|Z| = 1`).

**(W) evidence for DEP-R24-RIGID.** `comp/rigid_screen.py` screens sections `Rigid` and `RigidModels` (comments removed) and the statements, at `4a2c1d9b`, of the nine `OIBridge` declarations they name: `C4r`, `IsRowStochastic`, `PIndivisibleWithin`, `c4r_implies_pIndivisible`, `overlap_of_nonPermutation`, `rootMass`, `tv`, `tv_revives_of_nearReturn` and `visibleIndicator`. It finds no equivalence type, no `Equiv.Perm` other than over `V`, no injectivity, surjectivity or bijectivity, and no `.symm` or `⁻¹` applied to a map or its iterates. On a copy with `def fwdBack (T : S ≃ S) : S → S := T.symm` inserted in section `Rigid` it reports two hits: pass.

**Paper control for DEP-R24-RIGID, checked by the reviewer.** Let `S = ℤ_m × {0, 1}^ℕ` with `m ≥ 2` and `μ` = uniform × Bernoulli(1/2), and let `T(k, ω) = (k + 1 mod m, σω)`, with `σ` the one-sided shift.

- `T` preserves `μ`. It is not invertible modulo null sets: `T⁻¹` of the Borel sets is the sub-σ-algebra that does not resolve `ω_0`.
- With readout `X(k, ω) = k`, the cell masses are `1/m`, and `1_{X = a} ∘ T^n = 1_{X = a − n}`. The joint indicator orbit is periodic of period `m`, so its closure is finite and compact.
- `fwdFamily n a b = δ_{b, a+n}`, a permutation matrix for every `n`. The near-return theorem holds with returns at every multiple of `m`. The revival and P-indivisibility theorems have no instance, since the overlap and non-permutation hypotheses fail.

This control is a paper derivation and is not kernel-checked.

## 4. Rows (`comp/rows.tsv`, lines 72, 89, 101)

| Row | Class | Need | Sufficiency | Model with X and not G | Sharpness | Other | Support |
|-|-|-|-|-|-|-|-|
| MX-sel | B | G | `mx_spec_bijective`, `mx_noSelect_of_not_subset` | none | `mx_countermodel` | `mx1_mp`, `mx1_mpr`, `mx_subset_of_noSelect`, `mx2_support` | kernel; exact enumeration |
| GR-BD | C | FVB (off-menu) | `bd_count_of_fvb` | `bd_fvb_model` | `bd1_countermodel`, `bd2_countermodel` | `fvb_of_injective` | kernel (counting form); paper (the ℓ¹ averaging, unchanged from GR) |
| DEP-R24-RIGID | C | IL | the three `fwd_exists_*` | `rigid_model` | `rigid_g0_countermodel` | `spec_*`, `fwdFamily_equiv`, `premise:R24-RIGID` | kernel; paper (the compactness hypothesis for rigid_g0_countermodel) |

**MX-sel: B, need G (precedence (iii)).** Decision rule of plan §3.1, first branch.

- *Need = G.* The kernel countermodel has a non-injective `φ`, an invariant `μ` and a coupling identification `β` with `Z(φ, μ) ⊆ β⁻¹ G_rel β`, and on it the Remark's conclusion fails. By K-MX2 it satisfies IL, and W1 and W2s on `supp μ`. FI∞, W4, W4>s, E1, NR and IP are stated for a visible–hidden realization, which the Remark does not fix, and are recorded as inapplicable, as plan §3.1 provides; the reviewer may name a reading. W5 is not weaker than G.
- *Consumer test.* The consumer is the non-selection clause of ledger item (viii), read under the owner's option (b): a statement about OI's representation, which is bijective by choice under ruling 2, or a conditional model statement. Under that reading the clause survives as a conditional on G: B. The dependency path is Main §3.3 Remark → ledger item (viii), non-selection clause.
- *Content.* The clause is not unconditional. For non-injective dynamics it fails on the kernel countermodel, and in the enumeration on 516 to 1 648 080 coupling instances depending on shape and law. It holds on others (§3). This loss of content is disclosed in §5(b), as the owner's decision requires.

**GR-BD: C at FVB, off-menu (precedence (ii)).** Decision rule of plan §3.2, first branch.

- *Off-menu entry.* FVB enters under REV-IV §3: it has its own sufficiency witness (`bd_count_of_fvb`, counting form), and it is strictly weaker than G (`fvb_of_injective`; `bdX` satisfies FVB and is not injective).
- *Paper step, checked by the reviewer.* The ℓ¹ bound (b) follows from the counting bound by the paper's averaging over the uniform hidden prior, unchanged from GR.
- *Sharpness, "C at X".* There are kernel countermodels at G0 and at each menu condition tested that does not imply FVB:
  - `bd1` satisfies FI∞ and E1 but not W4;
  - `bd2` satisfies FI∞, E1 and W4.
  Both violate bound (b) and both fail FVB, so precedence (i) does not fire.
- *Remaining menu conditions.* W1 and W2s coincide with G under the lemma's preparation, because the prepared support is the whole finite carrier. `bd2` also satisfies W4>s and NR, since `Γ_{n+4} = Γ_n` for `n ≥ 1` and `Γ_4` is the identity, so every non-permutation `Γ_s` is followed by `Γ_{4k} = I` (paper, from the kernel facts). Both maps carry invariant laws of product form `ν ⊗ ρ` with `ν` uniform, on `B × {0}` and on `B × {0, 1}`, so IL and IP hold for some law. For the lemma's uniform prior, IL and IP coincide with G, as W1 and W2s do.

**DEP-R24-RIGID: C at IL (precedence (ii)).** Decision rule of plan §3.3, first branch, with plan §2's application (the row's only information-preservation hypothesis is the invariant law, which the theorem already carries as `hT`).

- *Generalization.* The three theorems hold for a measure-preserving `T : S → S`, and the specialization to `e : S ≃ᵐ S` recovers the originals.
- *Model.* `rT` is not injective and satisfies every hypothesis.
- *Sharpness at G0.* The G0 countermodel keeps positive masses and `|V| = 2` on a finite carrier, drops measure preservation, and loses the near-returns.
- *How the compactness hypothesis enters.* In this formalization the compactness hypothesis is stated through `fwdOrbit`, which takes measure preservation as an argument, so it cannot be stated for `gT`. It holds for every measure-preserving map on a finite carrier (`fwd_compact_of_finite`). The countermodel meets that hypothesis on paper: the uniform law has full support on `Fin 2`, so composition with `gT` is defined on L² classes, and for `n ≥ 1` the indicators become `1_{X=0} ∘ gT^[n] = 1` and `1_{X=1} ∘ gT^[n] = 0`, so the orbit is finite and its closure compact. The sharpness at G0 is kernel-checked for positivity, `|V| = 2`, the failure of measure preservation and the failure of bounded-gap near-returns, and paper for the compactness hypothesis.

**Mathematical, physical and empirical support.** All three classes are mathematical results about the stated conditions: kernel-checked except for GR-BD's averaging step and the RIGID paper control. None adds physical justification or empirical support for any condition. FVB and IL enter as mathematical hypotheses of the rows. The owner's reading (b) of MX-sel fixes how the consumer test reads the clause, not the clause's physical content.

## 5. Part L: the Layer-0 assessment

**Candidate.** On the completed table (A 0, A_X 0, B 42, C 28, D 192, O 2, U 0), the class O rows M15 and MT-rung6 force G0. The candidate assessed is a pure removal of (iii), for which the accounting of (b) replaces the independent-prediction requirement (owner clarification, plan §4). With all three Layer-0 parts accepted, the script renders RECOMMEND-RETIRE (STATUS above).

| Item | Writer's assessment | Reviewer's record |
|-|-|-|
| (a) | REV-IV `RESULT.md` §7(a) stands unchanged. No control of the frozen list is one of the three rows. The three classes change no control's row: MX-sel's consumer is ledger item (viii), and GR-BD and DEP-R24-RIGID are not on the list. Every control is preserved with at most its row's need added, and the M14 content change is reported (without W2s the consolidation no-go excludes only targets that are not eventually periodic) | `layer0-a` ACCEPT |
| (b) | The accounting below, with the three rows included | `layer0-b` ACCEPT (after fix 1) |
| (c) | (c1)–(c6) below | `layer0-c` ACCEPT |

**(b) Empirical content.**

- *(i)* No row is U.
- *(ii)* Hypotheses with counts:
  - unchanged: 192 D rows;
  - conditional on G: 42 B rows, 14 of them with source (xiii);
  - conditional on the following hypotheses, 28 C rows in all:

    | Hypothesis | Rows |
    |-|-|
    | W2s | 5 |
    | W4>s | 4 |
    | W4>s (W2s sufficient) | 2 |
    | W4>s (a return after s) | 2 |
    | W4>k (a return after k) | 1 |
    | W4 | 2 |
    | W4 (FI∞ for trace preservation) | 1 |
    | W4 under a full-support prior, or one-step double stochasticity | 1 |
    | W1 | 2 |
    | W5 | 2 |
    | IL | 2 (DEP-R24-HIST, DEP-R24-RIGID) |
    | E1 | 1 |
    | NR | 1 |
    | FI∞ + NR | 1 |
    | FVB, off-menu | 1 (GR-BD) |
- *(iii)* Newly admissible observations. P1, the hidden-merge signature of REV-OBS, and the M14 targets (all-time families that are eventually periodic but not periodic) are carried from REV-IV §7(b). Through the three rows:
  - *GR-BD:* boundary-only deviations beyond `2t/τ_BD` for updates that fail FVB, such as a deep sector collapsing onto one value (bd1, bd2; exact sums `3/2` and `2` against `1`). GR states that its Steps 2 and 3 are consistency checks used by no result of §8.5(b).
  - *MX-sel:* for non-injective dynamics with an invariant law, data that single out the identification up to `G_rel` (the kernel countermodel; the enumeration counts of §3). Under reading (b) this concerns the representation, not an observation.
  - *DEP-R24-RIGID:* none. Measure-preserving maps that are not invertible, for example the paper control of §3, satisfy the three theorems.
- *(iv)* Lost falsifiers.
  - Under the representation-choice reading, none: (iii) excludes no observation as a representation choice.
  - Under the commitment reading, retiring (iii) removes:
    - the exclusion of the P1 signature;
    - the exclusion of eventually periodic, non-periodic all-time families;
    - the exclusion of one-step visible matrices that are not doubly stochastic under the uniform hidden prior (row R3-DS, C at E1). Under (iii) every one-step marginal under that prior is doubly stochastic (Main §3.2), and Main §1.2's first injectivity prong uses this exclusion; an update that fails E1, such as a merge whose successor configurations differ visibly, produces such a matrix. Like P1, the exclusion holds only given the uniform prior;
    - the unconditional form of ledger item (viii)'s non-selection clause. For non-injective updates the clause fails on the countermodels above and holds only on some, so under a commitment reading the clause holds for bijective updates only. This is a genuine loss of content, disclosed here and not concealed by reading (b);
    - the GR boundary-only bound (b) for updates failing FVB, which becomes conditional on FVB.
- *(v)* Not applicable to a pure removal. P2a and P2b remain candidates only (REV-IV §7(b)).

**(c) Hard to vary.**

- *(c1)* Each of the three rows' needs is fixed by a sufficiency witness and a sharpness countermodel:
  - MX-sel by the countermodel at every applicable menu condition;
  - GR-BD by `bd_count_of_fvb` with `bd1` and `bd2`, its off-menu condition entered under REV-IV §3 with `bdX`, as for I1, I2 and M2;
  - DEP-R24-RIGID by the forward theorems with `rigid_g0_countermodel`.
- *(c2)* A pure removal proposes no global replacement commitment.
- *(c3)* Each variant is decided by the row counts:
  - keep is rejected, since no row is A and no O row forces G;
  - a global weakening to W2s is rejected iff no non-circular row needs W2s globally: the five W2s rows carry it as a local hypothesis of their own conclusions;
  - a global weakening to FI∞ ∧ W4 is rejected iff no non-circular row needs it globally: the W4 and FI∞ rows carry their conditions locally, and M15 forces it only under reading (a), as a conditional theorem;
  - the reviewer confirms the global/local readings.
- *(c4)* The three classes changed from U only through kernel results of this record.
- *(c5)* Each row is read by its mathematics (§4).
- *(c6)* MX-sel's B follows the consumer test under the owner's reading, not the phrasing; GR-BD and DEP-R24-RIGID are C and take no consumer test. REV-IV's 41 B rows rest on its accepted result review and are not re-audited.

Retirement, weakening, a replacement condition and every manuscript change remain owner decisions (§A.50 items 2 and 6).

## 6. Rendering

- `comp/rows.tsv` is REV-IV's `comp/rows.tsv` at `c9db9687` with lines 72, 89 and 101 replaced. `diff` reports exactly those three lines, each previously `U`.
- `comp/rev4c_decide.py` is REV-IV's `comp/rev4_decide.py` with the five changes of plan §6, each marked in a comment. The recorded diff `comp/rev4c_decide.diff` contains only:
  1. the record paths and the per-file source commit (`RECC`, `REVIV_AT`, `OWN`, `rec`, and the output loop reading REV-IV's own output at `REVIV_AT`);
  2. the output entry `REV-IV-C`;
  3. the (K) block for `RevIVC.lean` with the 750-line cap;
  4. this unit's (S) and (X) names;
  5. `classes-U` required to be ACCEPT.

  The §8 function `decide` and every other check are unchanged.
- `comp/review_result.tsv` carries REV-IV's `P ACCEPT` and `classes ACCEPT` with their source stated.

## 7. Findings (§A.31)

- **NEW.** Main §3.3's non-selection Remark needs bijectivity. There is a two-site, four-state non-injective map with an invariant law whose data single out the identification. In the enumeration the conclusion fails on most non-injective coupling instances and holds on the rest.
- **NEW.** GR's boundary-only bound (b) needs only fibre injectivity over `V × B` (FVB), a condition strictly between G and G0. It fails without FVB even when FI∞, E1 and W4 hold (`bd2`).
- **POSITIVE.** The three `ObservableRigidity` theorems need no invertibility: measure preservation suffices, and it is needed, since a map that is not measure-preserving loses the near-returns.

## 8. Owner questions

1. **MX-sel content, for a later manuscript decision.** If (iii) is retired, ledger item (viii)'s non-selection clause holds for bijective updates (and for some non-injective ones), not unconditionally. Should the clause then be stated as conditional on the update's bijectivity (or on (xiii)) wherever it is asserted? This unit edits no manuscript.
2. **GR-BD.** Should FVB, rather than injectivity of `φ`, become the boundary-only lemma's stated hypothesis in a later correction? This would be a manuscript decision outside this unit.
3. **Retirement.** The outcome RECOMMEND-RETIRE is a recommendation. Whether item (iii) is retired, and the manuscript changes that would follow (including questions 1 and 2), are owner decisions under §A.50 items 2 and 6; integration of this record follows plan §5 and is a separate decision.

## 9. Deviations and interpretations

- **FULL mirror.** `book/The-Incompleteness-of-Observation-FULL.md` differs between the text base and `origin/main` `71d084bb` in one hunk near L669. The change comes from an ancestor of `dc3231a3`, in a paragraph that is not a site of the three rows; the GR-BD FULL mirror is identical. The file is not in plan §2's list, so no stop applies.
- **(W) screen scope.** Plan §6 requires one Lean file, while §3.3 speaks of "the generalized file". The screen therefore covers the DEP-R24-RIGID sections of that file, outside the (S) block `RigidS`. The MX-sel section necessarily uses `S ≃ P` and `.symm` of identifications and is not screened. Comments are removed before screening.
- **Additional countermodel.** `bd2` is a GR-BD countermodel beyond the plan's candidate. It is needed because `bd1` fails W4, and plan §3.2 requires a countermodel at W4 for the reading "C at X".
- **`rigid_g0_countermodel` statement.** It states the failure of measure preservation and of bounded-gap near-returns. The compactness hypothesis cannot be stated for a map that is not measure-preserving in this formalization (§4).
- **Review files read by the script copy.** "The review files from this unit's record" is implemented as `review_result.tsv` from this record, and `review_premise.tsv` and `review_T5.tsv` from this record when present and otherwise from REV-IV's record at `c9db9687`. This unit makes no premise or T5 review of its own.
- **Path redaction.** The absolute directory of the compiled source is removed from `lean/RevIVC.out`. The watchdog line and the exit status appended by the local wrapper are kept.
- **Environment controls.** Two `#print axioms` lines for the `ObservableRigidity` environment controls were added to the file. They are counted in the 738 lines.
- **Review fixes.** The reviewer's fixes 1–5 were applied in its exact text (fix 1: the R3-DS lost falsifier in §5(b)(iv); fix 2: the RIGID sharpness support, §4 and the layer field of `comp/rows.tsv` line 101; fix 3: the review-text row of §10; fix 4: the recipe note of §1; fix 5: the GR-BD menu coverage in §4, recorded text only).
- **Script runs.** The decision script reads the record's files with `git show` at `HEAD`. An earlier run made before the commit recording `layer0-b` read the previous `comp/review_result.tsv` and printed `OUTCOME: INCOMPLETE (Layer-0 b not passed)`; it is void as a rendering and is not recorded. The recorded output `comp/rev4c_decide.out` is the run at commit `2fbec1153bda74ac66d2540e8b464c424b2d6411`, which carries `layer0-b`.

## 10. §A.42 item 8 trace

| Reference | Claim it supports | Class |
|-|-|-|
| `3bc7a92607d793196d4be94d2a38f09d34bff0d4`; `origin/main` `71d084bbc1d8443720f2d7053e5b380eecebf364` | the text of the three sites; the identity check of plan §2 | support on `main` |
| `4a2c1d9bbffd72e13936fa194c1f607e90854a0e` (`ObservableRigidity`, `MeasuredReciprocity` and the modules they import) | the RIGID statements, the lemmas reused, the screened statements | support on `main` |
| REV-DEP at `6555041d15499d4b73f5cf20cab097211e95c652` | menu definitions; R24-RIGID; T3 | support on `main` |
| REV-IV `c9db9687c1398a37bf44222075cdf6e8b1502bf3` | `comp/rows.tsv` (261 lines reused), the decision script, the review files, the trace outputs, `RevIV.lean` and `RevIV.out`, the classes, menu, decision rule and Layer-0 text | support off `main` (gap); this record lands no earlier than REV-IV |
| REV-FR `6944afc7…`, REV-MIN `98fe7c7e…`, REV-OBS `cc82efdc…` | `ForwardRootedRealization`, `forwardRootedMap`, `FIInfty`, `W4`, `E1`, imported by `RevIVC.lean`; REV-IV's classes | support off `main` (gap) |
| REV-RED `2ac7986f…`, REV-III `fe4e53e9…` | REV-IV's classes and controls | support off `main` (gap) |
| REV-IV's premise and result review texts | `P` and `classes` carried in `comp/review_result.tsv`; `premise:R24-RIGID` | support off `main` (gap); not in REV-IV's record |
| This unit's result review text | `classes-U`, `layer0-a`, `layer0-b`, `layer0-c` in `comp/review_result.tsv`; the (W) rows of `comp/controls_u.tsv`; the reading of `rigid_g0_countermodel` | support off `main` (gap); not in this record |
| #914 comment 7491298943; #1741 comment 7491371557 | freeze, execution, option (b), script copy, reviewer; quoted in Standing | provenance |
| #914 comments 7489559802, 7489646124, 7484157532, 7484392683 | the plan's authority and Layer-0 rulings, quoted in `PLAN.md` | provenance |

The gaps close only by landing, in the order of plan §5.

## 11. Resources

Lean: 16 invocations, against a total cap of 30.

| Invocations | Use | Result |
|-|-|-|
| 5 | predecessor modules | 1 failed on an output-root flag after 2 s |
| 3 | MX-sel slice | budget 8 |
| 3 | GR-BD slice | budget 10 |
| 3 | DEP-R24-RIGID slice | budget 12 |
| 2 | assembled file | — |

The longest invocation took 19 s. Peak resident memory was about 4.2 GB under a 6 GB watchdog, with one process at a time under the lock. New Lean lines: 738 of 750 (MX-sel 149 of 150, GR-BD 195 of 250, DEP-R24-RIGID 343 of 350, with a 20-line header and a 31-line axiom block). Enumeration: 32 CPU-seconds in a replay that reproduced `comp/mx_enum.out` byte for byte (budget 60 CPU-minutes). Python ran under `nice`. Free disk on the session's filesystem was about 1.4 GB.
