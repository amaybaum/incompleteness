# REV-MIN: minimum information-preservation hypotheses for the bijective-typed kernel theorems (#1741)

**Standing.** A research record on branch `research/rev-min-1741-20261206`, started at REV-FR's head `6944afc7d96158f105254bc2f5eb9b2617385b59` and landed on `main` with its predecessor and successor records by the REV-INTEG integration (#1741). It executes the unit plan `PLAN.md` (the text of #1741 comment 7463644953 without its header paragraph and attribution footer) under the owner's approval, recorded at #1741 comment 7463662171 (`amaybaum`, 2026-12-06T19:44:35Z) and #914 comment 7463661829 (`amaybaum`, 2026-12-06T19:44:33Z): "Run REV-MIN on a branch from REV-FR's head, Lean-first, one independent review of the result; no merge." No manuscript, posit-ledger entry, `OIBridge` file, census registry or `AGENTS.md` text is changed. The one independent non-author review the approval provides for, of head `06fb2ffa5f861193ef8605f7697214ba5b163de1`, returned REVISE, with no kernel verdict changed; its fixes F1–F9 and the two optional docstring fixes are applied at `48d95dbdbc4ee7ee844355795b0b9185ef97ab62`, and the review record is `REVIEW.md` (provenance in `REVIEW-PROVENANCE.md`).

**Support from REV-FR (§A.42 item 8).** FR-1, FR-2, FR-3 and the controls C1–C4 of REV-FR, which this record imports (`ForwardRootedReturn.lean`) and uses (§8), rest on the REV-FR record from `research/rev-fr-1741-20261206` at `6944afc7d96158f105254bc2f5eb9b2617385b59` (#1741 comment 7462620228). That support is on `main`: REV-FR lands with this record in the REV-INTEG integration (#1741).

**Goal link (§A.47).** Serves #1741 (foundational, provisional tier), the owner's direction at #914 comment 7463482160, and §A.29's rule that a substratum posit is kept only where a stated result needs it. For each bijective-typed kernel theorem the unit decides the weakest condition on the plan's menu under which it holds, and whether that condition is minimal. It does not decide whether reversibility is kept.

**Base.** `origin/main` at `2f8544bbd283031068d58b85402967915ad7ea9e`, with REV-FR's record at `6944afc7d96158f105254bc2f5eb9b2617385b59`.

**Files.**

| File | Content |
|-|-|
| `lean/ForwardChannel.lean` | channel layer: C1, C2, C3, C4, C5, C̃1, C̃2, C̃4, specializations |
| `lean/ForwardOrder.lean` | menu order O1–O5, sanity models, T-B forward forms, countermodels |
| `lean/ForwardChannel.out`, `lean/ForwardOrder.out` | compiler output of the recipe (axiom lines) |
| `comp/channel_enum.py`, `comp/channel_enum.out` | exact enumeration controls and their output, gated on X4b |
| `comp/channel_enum_x4.out` | the earlier run gated on X4, kept (§4.3) |
| `PLAN.md` | the executed plan |
| `RESULT.md` | this record |

## 1. Recipe

Lean, from `verification/lean-mathlib`, with the pinned Mathlib (`v4.33.0`) and the imported `OIBridge` modules built (`lake build OIBridge.CausalReadback OIBridge.RecurrenceHorizon OIBridge.RootedRecurrenceBridge OIBridge.RootedClassification OIBridge.RootedClassificationAllTime OIBridge.EquivalenceChain`). The three files lie outside the Lake project, so CI does not build them; each is compiled to an `.olean` in a temporary directory that the next one reads:

```
OUT=$(mktemp -d)
FR=../programmes/oi-qm/reversibility/rev-fr-1741-20261206
RM=../programmes/oi-qm/reversibility/rev-min-1741-20261206/lean
for f in "$FR ForwardRootedReturn" "$RM ForwardChannel" "$RM ForwardOrder"; do
  set -- $f
  lake env sh -c "LEAN_PATH=\$LEAN_PATH:$OUT lean -R $1 -o $OUT/$2.olean $1/$2.lean"
done
```

Expected: exit status 0 for each; no error and no warning; the output of the last two equal to `lean/ForwardChannel.out` and `lean/ForwardOrder.out`; no `sorry`, `admit`, `native_decide` or `axiom` declaration in either file; every `#print axioms` line within `propext`, `Classical.choice`, `Quot.sound`.

Exact enumeration, from `comp/`:

```
python3 -I channel_enum.py
```

Expected: exit status 0 and output equal to `comp/channel_enum.out`, whose last line reads `VERDICT: every check holds on every enumerated member; controls green`. The earlier run gated on X4 exited 1 and is kept as `comp/channel_enum_x4.out` (§4.3).

**Outcome.** Run as the toolchain's `lean` with `LEAN_PATH` set to the pinned Mathlib package builds and to the `OIBridge` modules compiled from a commit whose `verification/lean-mathlib/OIBridge` tree (`018ac17faecc6a2bce7d4c00c0c66ce38c9e72c3`), `lakefile.toml` and `lean-toolchain` equal the base's, which is what `lake env lean` supplies. All three files: exit status 0, no error, no warning. 52 `#print axioms` lines: 51 read `[propext, Classical.choice, Quot.sound]` and `chainStep_iterate` reads `[propext, Quot.sound]`. `ForwardChannel.lean` 640 lines, `ForwardOrder.lean` 469 lines. The enumeration took 173 s.

## 2. Setting

Finite `V`, `H`; a function `F : V × H → V × H`; a hidden prior `p ≥ 0` with `∑ p = 1` and support `S`. `forwardRootedMap R t` is REV-FR's `Γ_t`. `pushMat f` is the 0/1 matrix of `|a⟩ ↦ |f a⟩`, so `pushMat F = V_F`. For `out : V × H → V × K`, `chan out μ ρ = Tr_K[W_out (ρ ⊗ μ_H) W_out†]` with `μ_H = diag μ`; `chan_apply` gives

`chan out μ ρ i k = ∑_g ∑_x ∑_y [ (out(x,g))_1 = i ∧ (out(y,g))_1 = k ∧ (out(x,g))_2 = (out(y,g))_2 ] μ(g) ρ(x,y)`.

- `PhiF F μ t = chan (F^[t]) μ`, the family `Φ^F_t` of the plan.
- `PhiReg G j μ = chan (regOut G j) μ` with `regOut G j z = ((G z)_1, ((G z)_2, j z))`, the family `Φ̃^{F,j}_t` at `G = F^[t]`, `j = j_t`. `IsFibreLabelling G j`: `z ↦ (G z, j z)` is injective and `j z` is below the size of the fibre of `G z`, so `j` numbers each fibre from `0`. `exists_fibreLabelling`: one exists for every `G`.
- Positivity of a linear `Λ` is asked on all of `Matrix V V ℂ` (`PositiveTPDivisor`); every completely positive map is positive, so each statement excluding positive trace-preserving `Λ` excludes completely positive trace-preserving ones.
- `FIAt R t`: `x ↦ F^t(x, h)` injective for every `h ∈ S`; `FIInfty R`: `FIAt R t` for every `t ≥ 1`; `W4 R`: `Γ_n = 1` for some `n ≥ 1`; W2s is REV-FR's `ReturnsOnSupport`.

**Convention.** Mathlib's `σ.permMatrix` has entry `(i, j)` equal to `1` iff `σ i = j`, so it sends `|q⟩` to `|σ⁻¹ q⟩`, and the kernel's `EquivalenceChain.Phi φ` is the push-forward family of `φ⁻¹`: `PhiF_inv_eq_Phi : PhiF ⇑φ⁻¹ μ t = Phi φ μ t`. `isDiag_Phi` quantifies over every `φ`, so it is unaffected; `D_imp_Qfb` (`Equivalence.lean`) already builds `U` from `permMatrix R.step.symm`. Main §3.2's family with `U|z⟩ = |step z⟩` is `Phi step⁻¹`.

## 3. Results

Layer: kernel-checked for every row (finite carriers). Each `Iff` carries both directions in one kernel theorem.

| Target | Statement | Hypotheses | Kernel theorem |
|-|-|-|-|
| C1 (`Φ^F`) | `IsDiag ρ → IsDiag (Φ^F_t ρ)` | none on `F`; `μ` any | `PhiF_isDiag` (generic `chan_isDiag`) |
| populations | `Φ^F_t(|i⟩⟨i|) = diag Γ_t(i, ·)` | none on `F` | `PhiF_single` |
| C2 (`Φ^F`) | `Φ^F_t` trace preserving on `Matrix V V ℂ` ⟺ FI_t on `S` | none on `F` | `PhiF_traceToPreservingAt_iff` (generic `chan_traceToPreserving_iff`) |
| C2, all times | trace preserving at every `t ≥ 1` ⟺ FI∞ | none on `F` | `PhiF_traceToPreserving_iff` |
| C2 with O5 | `Γ_n = 1` ⇒ `Φ^F_s` trace preserving for every `s ≤ n` | W4 at `n` | `PhiF_tracePreserving_upto_return` |
| C3 | FI∞ ⟺ `F` injective on `F^t(V × {h})` for every `t ≥ 0`, `h ∈ S` | none on `F` | `fiInfty_iff_injOn_orbits` |
| C4 (`Φ^F`) | `¬ PDivisible r Γ` ⇒ some `0 < t₁ < t₂ ≤ r` with no positive trace-preserving `Λ`, `Φ^F_{t₂} = Λ ∘ Φ^F_{t₁}` | none on `F` | `PhiF_cpIndivisible` (generic `no_positive_tp_divisor`) |
| C5 | `V_F` unitary ⟺ `F` bijective | none | `pushMat_mem_unitaryGroup_iff` |
| C̃1 (`Φ̃^{F,j}`) | diagonal preservation | none on `F`; `j` any | `PhiReg_isDiag` |
| C̃2 (`Φ̃^{F,j}`) | trace preserving | none on `F`; `j` a fibre labelling | `PhiReg_traceToPreserving` |
| C̃4 (`Φ̃^{F,j}`) | C4 for `Φ̃^{F,j}` | none on `F`; `j_t` any | `PhiReg_cpIndivisible` (with `PhiReg_single`) |
| `Φ̃ = Φ^F` | under injective `F^t`, every fibre labelling is constant and the families agree | `F^t` injective | `PhiReg_eq_PhiF_of_injective` |
| T-B, divisor | `Γ_n = 1`, `Γ_s` not a permutation ⇒ no stochastic `Λ` with `Γ_n = Γ_s Λ` | W4 at `n` | `fwd_no_stochastic_divisor` |
| T-B, P-indivisibility | `s < n`, `Γ_n = 1`, `Γ_s` not a permutation ⇒ `PIndivisibleWithin n Γ` | W4 at `n` | `fwd_pIndivisible_of_return_nonperm` |
| T-B, at the order | the same at `n = supportReturnTime R` | W2s | `fwd_pIndivisible_at_supportReturn` |
| T-B, period | `∃ n > 0, Γ_n = 1 ∧ ∀ t, Γ_{t+n} = Γ_t` | W2s | `fwd_exists_positive_rooted_period` |

**Order (plan §2, numbered in its order).** O1 G ⇒ W2s (`returnsOnSupport_of_bijective`); O2 W2s ⇒ G when `S = H` (REV-FR's `fr3_full_support`); O3 W2s ⇒ FI∞ and W2s ⇒ W4 (`fiInfty_of_returnsOnSupport`, `w4_of_returnsOnSupport`); O4 FI_t ⇒ FI_s for `s ≤ t` (`fiAt_mono`; FI∞ ⇒ FI_t is the definition); O5 `Γ_n = 1` ⇒ FI_s on `S` for every `s ≤ n` (`fiAt_of_rooted_one`, `fiAt_of_w4`). Sanity separations (`sanity_separations`): FI∞ without W4 (M1, `m1_facts`), W4 without FI∞ (M2, `m2_facts`), FI∞ with `S = H` and `F` not bijective (M1 with the uniform prior, `m1u_facts`). No order item is refuted.

**C4 proof.** If a positive trace-preserving `Λ` has `Φ_{t₂} = Λ ∘ Φ_{t₁}`, then `M_{kj} = Re ⟨j|Λ(|k⟩⟨k|)|j⟩` is row-stochastic (positivity gives `M ≥ 0`, trace preservation the row sums), and linearity with the populations identity `Φ_t(|i⟩⟨i|) = diag Γ_t(i, ·)` gives `Γ_{t₂} = Γ_{t₁} M` (`stochastic_of_positiveTPDivisor`). A failing pair `(s, t)` of P-divisibility has `s ≥ 1`, since `Γ_0 = 1` divides every `Γ_t`. The proof reads each family only on the inputs `|i⟩⟨i|`, where the populations identity holds for every `F`; trace preservation of `Φ` itself is not used. This is the proof of Main §3.2's Theorem, which the populations identity (`PhiF_single`) makes available for every `F`.

## 4. Controls

### 4.1 Specializations to the existing statements (plan §4)

Each existing statement is recovered from the generalized one by a one-line specialization; all hold.

| Existing statement | Recovered as | Route |
|-|-|-|
| `isDiag_Phi` | `isDiag_Phi'` | `PhiF_inv_eq_Phi` (`Equiv.toFun` of `φ⁻¹`) |
| `permMatrix_mem_unitaryGroup` | `permMatrix_mem_unitaryGroup'` | `pushMat_perm_inv`, C5 |
| Main §3.2 Theorem (CP-indivisibility; paper, no kernel form before this unit) | `Phi_cpIndivisible` | `RootedRealization.toForward`, `PhiF_inv_eq_Phi` |
| `no_stochastic_divisor_of_return_nonperm` | `no_stochastic_divisor_of_return_nonperm'` | `toForward` |
| `pIndivisible_of_return_nonperm` | `pIndivisible_of_return_nonperm'` | `toForward` |
| `pIndivisible_at_order_of_nonperm` | `pIndivisible_at_order_of_nonperm'` | `toForward`, `rootedMap_at_order` |
| `exists_positive_rooted_period` | `exists_positive_rooted_period'` | `toForward`, `returnsOnSupport_toForward` |

No preserved result of plan §4 is contradicted: no existing declaration is changed, and the specializations agree with the bijective layer. S ⇒ D ⇒ Q_fb ⇒ S, `finiteRootedRealizable_iff_pper`, the R29 class result and the Hadamard boundary remark are not touched by any statement here.

### 4.2 Kernel countermodels

| Countermodel | Satisfies | Falsifies | Kernel theorem |
|-|-|-|-|
| M3: `F(v,a) = (v,a)`, `F(v,b) = (1−v,a)`, uniform prior | FI∞ (so every FI_t), `S = H` | the W4-typed T-B statements without their return hypothesis: `Γ_1 = J/2` is not a permutation and `Γ_2 = Γ_1 · 1`; P-divisible within every horizon; no W4 | `tb_return_countermodel`, `m3_facts` |
| M1: `F(v,a) = (1−v,b)`, `F(v,b) = (v,b)`, prior `δ_a` | FI∞ | no `n > 0` with `Γ_n = 1` (`Γ_t` is the swap for `t ≥ 1`) | `period_countermodels`, `m1_facts` |
| REV-FR's C4 | W4 (`Γ_1 = 1`) | no positive rooted period | `period_countermodels` |
| `chain t` (every `t`): hidden chain of length `t`, then a merge, prior `δ_0` | FI_t (so FI_s for `s ≤ t`) | FI_{t+1}; `Φ^F_{t+1}` not trace preserving | `fi_strict_countermodel` |
| M2: `F(v,a) = (v,b)`, `F(v,b) = (0,c)`, `F(v,c) = (v,c)`, prior `δ_a` | W4 (`Γ_1 = 1`), FI_1 | FI_2; `Φ^F_2` not trace preserving | `c2_family_countermodel`, `m2_facts` |
| REV-FR's C3 | W2s with `S ≠ H` | `V_F` unitary | `c5_needs_bijectivity` |

All all-time claims are proved by induction on `t` (`m1Step_iterate`, `m3Step_iterate`, `chainStep_iterate`); `decide` is used only on finite statements over `Fin 2 × Fin 2` and `Fin 2 × Fin 3` and on `Fin 2` equalities.

### 4.3 Exact enumeration (supplementary)

`comp/channel_enum.py` enumerates every map on `|V| = 2`, `|H| ∈ {1, 2, 3}` (140,488 map-prior pairs) and computes `Φ^F_t` and `Φ̃^{F,j}_t` from the operator definition (each term `|a⟩⟨b|` pushed to `|G a⟩⟨G b|`, then the partial trace), not from `chan_apply`, in `fractions.Fraction` and integer arithmetic. Checks K1–K7 and countercontrols X1–X4 are listed in the script's docstring. Output (exit status 1):

```
REV-MIN forward channel enumeration: |V| = 2, |H| in {1,2,3}, exact arithmetic
|H|=1 members=8
|H|=2 members=512
|H|=3 members=139968
K1=pass (failures 0)
K2=pass (failures 0)
K3=pass (failures 0)
K4=pass (failures 0)
K5=pass (failures 0)
K6=pass (failures 0)
K7=pass
X1 support restriction needed in C2: pass
X2 non-diagonal mu_H breaks C1: pass
X3 FI_1 without FI_2 found: pass
X4 kernel permMatrix convention gives phi^-1 populations, differing from phi's: FAIL (reported, not gated: replaced by X4b by owner decision, #1741 comment 7464460748)
X4b the same under the prior delta_0: pass
Phi~ != Phi^F at t=1, uniform prior, fibrewise injective non-injective F on |H|=3: [((0, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 2), (0, 0)), ((1, 0), (0, 1)), ((1, 1), (0, 1)), ((1, 2), (1, 0))]
VERDICT: every check holds on every enumerated member; controls green
```

**X4.** The first run carried X4 alone and failed it with every other line as above. X4 has two parts: that the kernel's convention gives the populations of `φ⁻¹` (inside K1, no failure), and that these differ from `φ`'s for some bijective `φ`. The second part cannot hold on this carrier: under the uniform prior the populations of `φ⁻¹` are the transpose of those of `φ`, and a `2 × 2` doubly stochastic matrix is symmetric. X4 is kept unchanged and still fails; X4b, the second part under the prior `δ_0`, is added beside it and passes, and the VERDICT line reads every check, X4 included. By owner decision (#1741 comment 7464460748, `amaybaum`, 2026-12-06, under §A.41) X4b replaces X4 as the gated control: X4 is still computed and printed, the VERDICT line reads every other check and X4b, and the earlier run is kept as `comp/channel_enum_x4.out`; the two outputs differ only in X4's label and the VERDICT line. No verdict in §5 reads this enumeration; the printed `Φ̃ ≠ Φ^F` witness does not depend on X4 and is checked by hand (at `g = 2`, `Φ^F_1(|0⟩⟨1|) = 1/3|0⟩⟨1|`, while the enumerating labelling gives `Φ̃_1(|0⟩⟨1|) = 0`); the convention it tests is kernel-proved (`PhiF_inv_eq_Phi`).

The enumeration also confirms plan §10's statement that `Φ̃^{F,j}_t ≠ Φ^F_t` for a fibrewise-injective, non-injective `F` with `|V| = 2`, `|H| = 3`, `t = 1` (the printed `F`, enumerating labelling, uniform prior). Layer: exhaustive exact finite computation.

## 5. Verdicts (generated from §3 and §4)

Decision rule (`PLAN.md` §6). Measured: exit status 0 for all three files; every axiom line within `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`; the specializations of §4.1 hold; the countermodels of §4.2 are kernel-checked; no §4 preserved result is contradicted. The kernel controls are green. For each target the preregistered text applies as follows; G0 has no menu condition below it, so a result proved under G0 is minimal.

- **C1, family `Φ^F`:** C1 holds under G0, and G0 is minimal on the menu.
- **C2, family `Φ^F`:** the equivalence holds under G0. As a menu verdict for trace preservation at every positive time: holds under FI∞, and FI∞ is minimal on the menu (the maximal menu conditions strictly below FI∞ are the FI_t, each falsified by `chain t`); W4, incomparable with FI∞, does not suffice either (M2), and gives trace preservation only up to its return time.
- **C3:** C3 holds under G0, and G0 is minimal on the menu.
- **C4, family `Φ^F`:** C4 holds under G0, and G0 is minimal on the menu.
- **C5:** C5 genuinely requires bijectivity among the menu conditions (REV-FR's C3: W2s with `S ≠ H`, `V_F` not unitary).
- **C̃1, family `Φ̃^{F,j}`:** C̃1 holds under G0, and G0 is minimal on the menu.
- **C̃2, family `Φ̃^{F,j}`:** C̃2 holds under G0, and G0 is minimal on the menu.
- **C̃4, family `Φ̃^{F,j}`:** C̃4 holds under G0, and G0 is minimal on the menu.
- **T-B `no_stochastic_divisor_of_return_nonperm`:** holds under W4, and W4 is minimal on the menu (the menu conditions strictly below W4 are FI_1 and G0, and M3 satisfies FI∞, hence every FI_s, and falsifies it); FI∞, incomparable with W4, does not suffice (M3).
- **T-B `pIndivisible_of_return_nonperm`:** holds under W4, and W4 is minimal on the menu (M3); FI∞ does not suffice (M3).
- **T-B `pIndivisible_at_order_of_nonperm`:** holds under W4, with the return time in place of the order, and W4 is minimal on the menu (M3); under W2s it holds at `supportReturnTime`.
- **T-B `exists_positive_rooted_period`:** holds under W2s, and W2s is minimal on the menu (FI∞: M1; W4: REV-FR's C4). W2s is not necessary (REV-FR's FR-2, control C2).
- **Order items O1–O5:** proved; no refuted reading.

Answer to the plan's pivot: given P-indivisibility of the rooted populations, the trace-out family has no positive trace-preserving divisor at some pair `0 < t₁ < t₂ ≤ r`, for every update on a finite carrier, with no fibrewise-injectivity hypothesis, for `Φ^F` and for `Φ̃^{F,j}` with any labellings. Where FI_{t₁} or FI_{t₂} fails, `Φ^F` is not a channel (not trace preserving, and not trace non-increasing), so this is not CP-indivisibility of a channel family in the usual sense, and a trace-preserving divisor already requires `Tr ∘ Φ^F_{t₂} = Tr ∘ Φ^F_{t₁}`. Trace preservation is where the two families differ: `Φ^F_t` is a channel exactly under FI_t, `Φ̃^{F,j}_t` for every labelling. Main §3.2's Corollary (measurable hidden carrier) assumes fibrewise injectivity for every `h`; on a finite carrier its clause (c), read for the same formula, holds without it (C4), and its proof uses fibrewise injectivity only through clause (b); clause (b) (trace preservation) needs FI_t on the support (C2), so without it clause (c) concerns a family that is not a channel. Nothing is claimed for infinite or measurable carriers, for conditions off the menu, or for nature's dynamics. A kernel theorem certifies the implication, not the physical standing of FI∞, W2s or W4.

## 6. Decided by reading (plan §2), no new work

- **T-A** (`unavoidable_hidden_predictive_memory`, `capacity_floor_of_fun`, `HiddenMemory.lean`): `capacity_floor_of_fun` does not mention `step`, and `Realization.step` enters the module only through `nextVis` (line 63). Both hold under G0 when `step` is read as a function. Layer: reading of the kernel source; no re-typed copy was compiled.
- **T-D** (`D_imp_Qfb`, `Equivalence.lean`): a forward-realizable law is `Stochastic`, hence `QfbRealizable` by the preserved chain S ⇒ D ⇒ Q_fb; the direct construction with `U = permMatrix R.step.symm` needs `U` unitary, hence G (C5).

## 7. Standing of FI∞ (paper)

Physical property: at each prepared hidden state, the visible output and the hidden output together determine the visible input at every time, so no visible information is lost outright, though hidden information may be. Mathematical: consistent; equivalent to injectivity of `F` on the forward orbits `F^t(V × {h})`, `h ∈ S` (C3); implied by W2s (O3); incomparable with W4 (M1, M2). Physical: no motivation independent of its use; it is exactly the condition under which the register-free trace-out is trace preserving at every time (C2), and the register of `Φ̃` removes the need for it (C̃2). Empirical: none; it concerns all times. The unit adds no premise and proposes no change to posit-ledger item (iii).

## 8. Hidden assumption most likely wrong (§A.31)

The assumption most likely wrong is that the register-free trace-out `Φ^F` is the physically right channel family for a non-injective update. The results sharpen it. For C1 and C4 the assumption is not load-bearing: both proofs read only the diagonal action, which every family with rooted populations `Γ_t` shares, `Φ̃^{F,j}` included. For trace preservation it is load-bearing: outside FI_t, `Φ^F_t` is a linear, positive, diagonal-preserving map that is not trace preserving, so the G0 statement of C4 for `Φ^F` concerns a family that is not a quantum channel. `Φ̃^{F,j}` is a channel for every update, but it depends on the labelling and differs from `Φ^F` for some fibrewise-injective, non-injective update (§4.3). Which family an embedded observer obtains is not decided here. Classification: ELABORATING (it refines the risk named in plan §10 rather than exposing a new one).

Pressure test of the favourable C4 reading. The generic statement `no_positive_tp_divisor` shows that the result is a property of the populations, not of the off-diagonal action. That restates Main's Hadamard boundary remark: inside the class whose diagonal action is the population map, P-indivisibility gives CP-indivisibility, and C1 places every forward update in that class. What G0 adds over FI_t is not established. The route to P-indivisibility proved here (T-B, under W4 at `n`) yields it only within `n`, and up to `n` the family is already trace preserving (C2 with O5). Some update has P-indivisible `Γ` within a horizon at which `Φ^F` is not trace preserving (paper, checked exactly; not kernel-checked): `V = {0,1,2}`, prior `δ_a`, `F(v,a) = (0,b_v)`, `F(0,b_0) = (0,c)`, `F(0,b_1) = F(0,b_2) = (1,c)`, `(v,c)` fixed, gives constant `Γ_1` and `Γ_2` with rows `e_0, e_1, e_1`, so P-divisibility fails at `(1,2)`, while `Φ^F_1` is trace preserving and `Φ^F_2` is not. There the conclusion of C4 already follows from `Tr ∘ Φ^F_2 ≠ Tr ∘ Φ^F_1`. Whether C4 at G0 excludes a trace-preserving divisor at a pair with equal trace functionals that FI_t does not cover is not decided.

Assumption-watch marker (CONFIRMING; the orientation is already recorded on `main` in `QuantumRepresentationT3.lean`, and `CoherentLift.lean` defines a local `permMatrix` with the push-forward convention): the kernel's `EquivalenceChain.Phi φ` is the push-forward family of `φ⁻¹` (§2). A kernel statement pairing `Phi R.step` with `rootedMap R` would pair a family with the populations of the inverse update; `Phi_cpIndivisible` pairs `Phi R.step⁻¹` with `rootedMap R`. No existing kernel statement makes the reversed pairing.

## 9. Open items

1. Done: the independent non-author review of this record (REVISE; fixes applied).
2. Done: the owner's decision replacing X4 by X4b (§4.3).
3. Complete positivity of `Φ^F_t` and `Φ̃^{F,j}_t` is not kernel-checked here. Paper: each is the composition of `ρ ↦ ρ ⊗ μ_H` (completely positive for `μ ≥ 0`), conjugation by a matrix and a partial trace. So "CPTP up to the return time under W4" is kernel-checked for trace preservation (`PhiF_tracePreserving_upto_return`) and paper for complete positivity.
4. The plan's parenthetical equivalence of W2s with injectivity of `F` on the set reachable from `V × S` is not kernel-checked. Paper: a union of cycles is mapped injectively; conversely `F` restricted to the finite invariant reachable set is injective, hence bijective, so every point of it lies on a cycle.
5. Which channel family is physically right for a non-injective update (§8).
6. Whether C4's G0 form excludes a divisor at some pair where `Φ^F` is not trace preserving and the trace functionals agree (§8).
7. Landing depends on REV-FR's integration (Standing).

## 10. Deviations from the plan

- *Two modules, not one.* The plan proposed one module, `ForwardChannel.lean`, of about 300–450 lines, plus re-typed copies for T-A and T-B. The channel layer is `ForwardChannel.lean` (640 lines) and the order, T-B forward forms and countermodels are `ForwardOrder.lean` (469 lines). T-A is recorded by reading only, as plan §2 allows.
- *Module location.* Both modules are in this record's `lean/` directory and import REV-FR's module by file, compiled outside the Lake project as plan §9 provides.
- *Added countermodel.* `fi_strict_countermodel` (every `t`) supplements M2 (the case `t = 1`), so that C2's family verdict has a countermodel for each FI_t.
- *Added kernel corollary.* `Phi_cpIndivisible` is the first kernel form of Main §3.2's Theorem; it is the specialization control for C4.
- *Supplementary enumeration.* `comp/` is not in the plan; no verdict reads it (§4.3).

## 11. §A.42 item 8 trace

| Reference | Used by | Classification |
|-|-|-|
| #1741 comment 7463662171, #914 comment 7463661829 | authorization | provenance; quoted in Standing |
| #1741 comment 7463644953 | decision rule, menu, targets, controls | support on `main` once this record lands: `PLAN.md` carries the plan's text |
| #914 comments 7463482160, 7461487579 | cited by `PLAN.md` (direction, earlier authority) | provenance |
| REV-FR record, `research/rev-fr-1741-20261206` at `6944afc7d96158f105254bc2f5eb9b2617385b59` (#1741 comment 7462620228): FR-1 (`fr1_support_return`), FR-2 and control C2 (cited by the `exists_positive_rooted_period` verdict), FR-3 (`fr3_full_support`), `ForwardRootedRealization`, `forwardRootedMap` and its lemmas (`_toForward`, `_zero`, `_isRowStochastic`), `ReturnsOnSupport`, `supportReturnTime`, `returnsOnSupport_toForward`, `deltaRealization_map`, controls C3, C4 | O2, O3, T-B forward forms, countermodels, imported module | support off `main`: a gap until REV-FR lands; this record lands only with or after it |
| #1741 comments 7461858109, 7462387907 (REV-FR owner decisions) | cited by `PLAN.md` §3 | provenance |
| `verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md` | starting point (plan §3); no proof here uses it | provenance |
| `OIBridge` modules imported (`EquivalenceChain`, `CausalReadback`, `RecurrenceHorizon`, `RootedRecurrenceBridge`, `RootedClassification`, `RootedClassificationAllTime`) | kernel dependencies | support on `main` |
| `HiddenMemory.lean`, `Equivalence.lean` | readings of §6 | support on `main` |
| `papers/Main.md` §3.2 (Lemma, Theorem, Corollary, Hadamard remark) | statements of C1, C4 and §5's comparison | support on `main` |
| Mathlib `v4.33.0` | proof tools | pinned dependency |
