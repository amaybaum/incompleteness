# L4 unit plan REV-MIN: minimum information-preservation hypotheses for the bijective-typed kernel theorems (#1741)

Planning only. Base read: `origin/main` at `2f8544bbd`, and the REV-FR record on `research/rev-fr-1741-20261206` (head `6944afc7`). No posit, manuscript, Lean module or registry is changed by this plan.

## 1. Goal link (§A.47)

Serves #1741 (foundational, provisional tier), the owner's direction recorded on #914 comment 7463482160 ("Generalize existing theorems to weaker information-preservation conditions, using Lean to identify the minimum necessary hypotheses"), and §A.29's rule that a substratum posit is kept only where a stated result needs it. For each kernel theorem that is stated for a bijective update, the unit decides the weakest condition, on a fixed menu with the partial order of §2, under which it holds, and whether that condition is sharp. It does not decide whether reversibility is kept. A theorem shown to need bijectivity counts the same as one shown not to.

**Success criterion** (owner safeguard, quoted): "Establish which results genuinely require reversibility and which survive weaker conditions."

## 2. Question

Setting: finite `V`, `H`, a function `F : V × H → V × H`, a hidden prior `p` with support `S`, rooted maps `Γ_t` as `forwardRootedMap` (REV-FR). `Fintype V` is kept throughout, so posit (xv) is not touched.

**Menu, fixed in advance, with its order.**

- G: `F` bijective.
- W2s: every state of `V × S` lies on a cycle of `F` (equivalently, on a finite carrier, `F` is injective on the set reachable from `V × S`).
- FI∞: for every `t ≥ 1` and `h ∈ S`, `x ↦ F^t(x, h)` is injective (fibrewise injectivity at every time; Main §3.2's Corollary (measurable hidden carrier) assumes it for every `h`).
- FI_t: the same at one time `t`.
- W4: `Γ_n = 1` for some `n ≥ 1`.
- G0: no condition.

Claimed partial order (to be proved, items O1–O5): G ⇒ W2s (and ⇔ under `S = H`, FR-3); W2s ⇒ FI∞ and W2s ⇒ W4 (FR-1); FI∞ ⇒ FI_t ⇒ FI_s for `s ≤ t`; W4 with `Γ_n = 1` ⇒ FI_s on `S` for every `s ≤ n` (`Γ_n = 1` makes `x ↦ F^n(x,h)` injective, and it factors through `F^s(·,h)`); FI∞ and W4 are incomparable; FI∞ does not imply G even with `S = H`. Sanity models: `V = {0,1}`, `H = {a,b}`, `F(v,a) = (1−v, b)`, `F(v,b) = (v,b)` is FI∞, not injective, and with prior `δ_a` has `Γ_t` the swap for every `t ≥ 1` (no W4); `H = {a,b,c}`, `F(v,a) = (v,b)`, `F(v,b) = (0,c)`, `F(v,c) = (v,c)`, prior `δ_a`, has `Γ_1 = 1` while `F^2(·,a)` is constant (W4 without FI_2); `H = {a,b}`, uniform prior, `F(v,a) = (v,a)`, `F(v,b) = (1−v,a)` is FI∞ with `Γ_t = J/2` for `t ≥ 1`, P-divisible (FI∞ without the T-B conclusions).

**Target theorems (existing, bijective-typed) and the question for each.**


- T-B, return and indivisibility: `no_stochastic_divisor_of_return_nonperm`, `pIndivisible_of_return_nonperm`, `pIndivisible_at_order_of_nonperm`, `exists_positive_rooted_period` (`RootedRecurrenceBridge.lean`). Weakest condition for each, given FR-1.
- T-C, the channel family of Main §3.2: `Phi`, `isDiag_Phi`, `permMatrix_mem_unitaryGroup` (`EquivalenceChain.lean`). With `V_F|z⟩ = |Fz⟩`, `μ_H = Σ_h p(h)|h⟩⟨h|` and `Φ^F_t(ρ) = Tr_H[V_{F^t}(ρ ⊗ μ_H)V_{F^t}†]`: (C1) diagonal preservation under G0; (C2) `Φ^F_t` trace preserving iff FI_t on `S`; (C3) FI∞ iff `F` is injective on `F^t(V × {h})` for every `t ≥ 0` and `h ∈ S`; (C4) CP-indivisibility, conjectured under G0: if `(Γ_t)` is not P-divisible on `{0,…,r}`, there are `0 < t_1 < t_2 ≤ r` with no positive trace-preserving `Λ` having `Φ^F_{t_2} = Λ ∘ Φ^F_{t_1}` (the Theorem's proof reads `Φ^F_t` only on diagonal inputs, which C1 gives for every `F`); with C2 and O5, under W4 the family is CPTP up to the return time; (C5) `V_F` unitary iff G. Second family, fixed now: for a labelling `j_t` of each fibre of `F^t`, `W_t|z⟩ = |F^t z⟩ ⊗ |j_t(z)⟩` is an isometry and `Φ̃^{F,j}_t(ρ) = Tr_{H,R}[W_t(ρ ⊗ μ_H)W_t†]`; (C̃1), (C̃2) diagonal and trace preservation under G0 for every `j`; (C̃4) C4 for `Φ̃^{F,j}`; `Φ̃^{F,j}_t = Φ^F_t` under G. It is indexed by `t`, not the iterate of one map on a fixed carrier (posit (xvi)), and depends on `j`.
- Decided by reading, recorded without new work: T-A (`unavoidable_hidden_predictive_memory`, `capacity_floor_of_fun`) holds under G0, since `capacity_floor_of_fun` does not mention `step` and the other clauses read it only through `nextVis`; T-D (`D_imp_Qfb`): a forward-realizable law is `Stochastic`, hence `QfbRealizable` by the preserved chain S ⇒ D ⇒ Q_fb, while the direct construction with `U = V_F` needs G (C5).

## 3. Starting point (reused, not repeated)

- Dependency audit `verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md`: classes (a) for H2, H3a, H6, H7; (c) under W4 for H12-1–H12-6; (b) for H13; open item for H12-6m without fibrewise injectivity. Its paper weakenings are unreviewed except H6/H7 (`verification/programmes/oi-qm/reconstruction/portfolio-followups-914-20261203/03-REVERSIBILITY-ASSESSMENT-RESULT.md`, reviewed forward-map proofs).
- REV-FR (#1741 comment 7462620228; owner decisions 7461858109, 7462387907): kernel FR-1, FR-2, FR-3, controls C1–C4 in `ForwardRootedReturn.lean` (`ForwardRootedRealization`, `forwardRootedMap`, `ReturnsOnSupport`, `forwardRootedMap_toForward`); R29 outcome (i). Not repeated.
- Kernel reading (confirmed by grep at `2f8544bbd`): `isDiag_Phi` uses `(φ ^ t).injective` only on pairs `(i,h), (j,h)`; `Realization.step` enters `HiddenMemory` only through `nextVis`; `no_stochastic_divisor_of_return_nonperm` consumes only `rootedMap R n = 1`; `pIndivisible_of_identity_return_of_overlap` (`RecurrenceHorizon.lean:119`) is matrix-level. No kernel declaration states fibrewise injectivity (grep `fibrewise|fiberwise` under `verification/lean-mathlib`: none).

## 4. Preserved results (controls)

S ⇒ D ⇒ Q_fb ⇒ S and the finite-horizon equivalence (Main §3.4); `finiteRootedRealizable_iff_pper`; FR-1–FR-3 and C1–C4 of REV-FR; the R29 class result; Main §3.2's Hadamard boundary remark (P-indivisibility is not CP-indivisibility outside the diagonal-preserving class). Each generalized theorem must reduce to its existing statement by a one-line specialization through `RootedRealization.toForward` or `Equiv.toFun`; a failed specialization, or a contradiction with any item here, halts the unit.

## 5. Hypotheses and the posit ledger

No premise is added or weakened. Each menu entry is a named theorem condition. FI∞: physical property, at each hidden state the full output determines the visible input (no visible information is lost outright, though hidden information may be); mathematical, consistent; physical, none independent of its use: it is the condition under which the register-free trace-out is trace preserving (C2), which the register of `Φ̃` removes (C̃2); empirical, none (it concerns all times). W2s and W4 keep the standing recorded in REV-FR's plan §5. The results bear on ledger item (iii) (Main §1.2 Remark and the posit ledger), but the unit proposes no change to it; any later proposal needs §A.50 items 2 and 6 owner approval at plan, freeze and execution. Removing a redundant hypothesis from a theorem is not a new theory and needs no new prediction; replacing G in the substratum would be, and is out of scope.

## 6. Decision rule (preregistered)

Verdicts are read from the build exit status, `#print axioms` (within `propext`, `Classical.choice`, `Quot.sound`; no `sorry`, `admit`, `native_decide`) and the controls. For each target X ∈ {T-B items, C1–C5, C̃1, C̃2, C̃4}:

- **Sharp:** X is proved under menu condition `C_k`, and for each maximal menu condition strictly weaker than `C_k` a kernel countermodel satisfies it and falsifies X. Verdict: "X holds under `C_k`, and `C_k` is minimal on the menu." A menu condition incomparable with `C_k` under which X is also proved is reported with it.
- **Necessity of G:** a kernel countermodel satisfying W2s with `S ≠ H` (it satisfies every weaker menu condition). Verdict: "X genuinely requires bijectivity among the menu conditions."
- **Unsharp:** proof under `C_k`, no countermodel below it within the bound. Verdict: "X holds under `C_k`; minimality open."
- **Refuted reading:** a claimed paper weakening or an order item O1–O4 is false (countermodel): recorded as such, the audit row's weakening refuted. Each verdict names its channel family, `Φ^F` or `Φ̃^{F,j}`.
- **Undecided:** neither closes within the bound; the audit's row stands.

Nothing is claimed for conditions off the menu, for infinite or measurable carriers, or for nature's dynamics.

## 7. Method

Lean-first, not Lean-only: kernel work decides the menu question; the physical standing of FI∞ is argued on paper in the result note.

First cheap decisive check: C1 and C2, in one module (proposed `ForwardChannel.lean` in the round's record directory, importing `EquivalenceChain` and `ForwardRootedReturn`): define `linMat F` (the 0/1 matrix of `V_F`) and `PhiF`; prove diagonal preservation for every `F`, and trace preservation of `PhiF F μ t` on all of `Matrix V V ℂ` iff FI_t on `S`, with the countermodel for the converse. C4 at G0 is the pivot: if it fails, the countermodel is recorded and C4 is tested under FI_t.

Follow-on 1: C3, C4 (reusing the proof of the Theorem (CP-indivisibility) in Main §3.2 and `pIndivisible_of_identity_return_of_overlap`), C5 (the converse of `permMatrix_mem_unitaryGroup`), C̃1, C̃2, C̃4, and O1–O5 with the three sanity models as kernel countermodels.

Follow-on 2: the T-B forward forms under W4, with countermodels from §2's sanity models and REV-FR's C4.

Stop conditions: a failed control or specialization; a §4 result contradicted; a target found to need a condition off the menu (recorded, not fitted); two writer sessions without C4 decided; any step outside authorization.

## 8. Scope limits

Finite carriers, the fixed menu, and the named kernel theorems. A kernel theorem certifies the implication, not the physical standing of FI∞, W2s or W4. No manuscript, census anchor, `OIBridge` file or ledger wording changes; a later manuscript citation needs §A.35's registry update in the same change.

## 9. Resources and authority

One writer, one independent non-author reviewer (statements against §2, countermodels against §6). One module of about 300–450 lines plus re-typed copies for T-A/T-B; ordinary CI only; no dispatch. Current authority is planning only (#914 comment 7461487579); execution needs a new owner authorization. §A.50 item 2 does not apply (no ledger entry changes). If REV-FR is not on `main` when the unit runs, the unit's branch starts at `6944afc7`, the recipe compiles `ForwardRootedReturn.lean` (outside the Lake project) before the new module, and the result states that FR-1–FR-3 rest on the unmerged, independently reviewed REV-FR record (#1741 comment 7462620228). That reference is support off `main` (§A.42 item 8): this unit's record lands only with or after REV-FR's, which needs its own owner integration decision.

## 10. Open risks and the assumption most likely wrong

Most likely wrong: that `V_F` trace-out is the physically right channel for a non-injective update. `Φ̃^{F,j}` (§2) is the alternative, and it is not canonical: it depends on `j` and differs from `Φ^F_t` for some fibrewise-injective, non-injective `F` (`|V| = 2`, `|H| = 3`, `t = 1`). No verdict about one family is transferred to the other. Second risk: the Theorem's proof may use more than the diagonal inputs C1 supplies, so C4 may fail at G0; the pivot then tests it under FI_t. 
