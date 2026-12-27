# OI-CARD (#1037) Stage 1: rows K0, K1, K1-min, K2

**Standing.** This is the Stage 1 result of the accepted paper-only plan `verification/audits/foundations/oi-card-1037-20261205/PLAN.md@cd1afc9753a8c02ee5658232a0067da37fb19f3c`, executed under the owner decision of 2026-12-05 (`amaybaum`, #914 comment 7439048549): "#1037: technical law-level, cardinality and intervention questions." and "Also authorize preparation of a bounded #1037 paper-only plan investigating whether complete observational laws can establish an upper bound on underlying physical capacity. Execution follows independent plan acceptance. Establish the precise conditions under which the capacity asymmetry holds or fails, without assuming total microscopic finiteness or unrestricted hidden-state extensions. Reuse existing results and avoid duplicated work. No new physical premises, computations or manuscript changes. Use minimum-sufficient verification." The plan received one independent acceptance (ACCEPT WITH NITS; nit applied). This record is paper-only: no computation, no Lean build, no manuscript change. It was written by a model; one independent non-author review returned CONFIRMED WITH CORRECTIONS, and this revision applies them (§7). It adopts no premise; H-IC is used only as a labelled antecedent. Stages 2 and 3 are not executed.

**Goal link (§A.47).** #1037 (OI-CARD). This stage decides, for K0, K1, K1-min and K2 at both horizons, whether the complete passive law fixes an upper bound on `κ_car`, `κ_min` or `κ_pred`, only a lower bound, or neither, and which hypothesis carries each verdict.

**Pin.** Every source is read at `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (citations carry the full commit id).

**Notation.** `H = {0..K}` means reads `X_0..X_K`, words of length `K+1`. `κ_car = |Ω|` throughout; C-L bounds `|𝒞_H| ≤ |Ω|`. For a passive law `L`, `s(w) = Pr(X_0…X_{|w|-1} = w)`; `ρ(L)` is the rank of the Hankel matrix `[s(uv)]` over all words `u, v`; it is a function of `L_ℕ`. `W_{K+1}(L)` is the number of positive-probability words of length `K+1`. **FS-Q**: the quotient prior `μ̄` has full support on `Q` (Prop 24.4's hypothesis, `papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:331`). **OC**: the support of `μ̄` meets every `P̄`-orbit of `Q` (FS-Q implies OC). **H-IC(passive)**: `ItinerarySeparating` (`verification/lean-mathlib/OIBridge/DomainGlue.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:144`), so `Q = Ω`. K1 and K1-min use the general readout `r : Ω → 𝒜` of plan §2 and Prop 24.4; K2 uses Main's product interface `Ω = 𝒞_V × 𝒞_H`, `r = π_V`, preparation `P_0 ⊗ μ_H` (`papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:530`).

***

## 1. Controls

Each control was run first; a failed control would void the cells listed with it.

| Control | Result | Basis | Dependents |
|---|---|---|---|
| **C-L (lower bound, Main:526)**, K2, `H = ℕ`, finite members only | **PASS** | For a finite member with hidden alphabet `𝒞_H`, every accessible slice obeys `I(X_<t;X_>t|X_t) ≤ log₂|𝒞_H|` and `2^{I*} ≤ |𝒞_H|` (`verification/lean-mathlib/OIBridge/C3Necessity.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:80`, `:117`). The kernel `Realization` is a bijection of `V × H` with an arbitrary joint weight (`verification/lean-mathlib/OIBridge/HiddenMemory.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:54`), which contains K2's finite members with product preparation; hypotheses (`Fintype H`, one shared hidden alphabet) unchanged. Infinite members are outside the control. | all LOWER-ONLY verdicts |
| **C-dB (countermodel)**, K1-min, `{0..k}`, `κ_pred` | **PASS** | Substratum:344 (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:344`): uniform laws on binary de Bruijn cycles of orders `k`, `k+1` agree through length `k`. The same count extends to all orders `k' ≥ k`: an order-`k'` cycle contains each length-`k` word exactly `2^{k'-k}` times among `2^{k'}` positions, so every word of length `≤ k` has probability `2^{-length}`. Each cycle is itinerary-separating (distinct positions have distinct length-`k'` windows) and its uniform prior has full support, so the family lies in K1-min ⊂ K1 with `κ_car = κ_pred = 2^{k'}` unbounded. With `C_V = {0,1}`, `|𝒞_H| = 2^{k'-1}` (each label occurs `2^{k'-1}` times) and uniform `P_0 ⊗ μ_H`, it lies in K2's finite members too. For `H = {0..K}` take `k' ≥ K+1`. | horizon column |
| **C-H (positive control)**, K1-min, `H = ℕ`, `κ_car` via Prop 24.4 | **PASS, conditional on H-IC(passive) and FS-Q** | `ρ(L)` is read from `L_ℕ`; Prop 24.4 gives Hankel rank `= |Q|` under FS-Q (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:331`, proof `:342`); H-IC gives `Q = Ω`. Hence every member of the fibre has `|Ω'| = ρ(L)`. No bound `B` is used. Two fibre members are moreover conjugate: both are reachable and observable linear realizations of the same series, so Prop 24.3 (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:306`) gives a unique similarity, a permutation by Prop 24.4's last sentence. | UPPER-BOUND cells |
| **C-0 (K0 sanity)** | **PASS** | With `P`, `μ` known, `κ_car` is given; Prop 24.5(ii) (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:351`) fixes the future-trace partition from words of length `max(1, N−1)`, so `κ_pred` is computable from the known carrier at either horizon; `κ_min ≤ |Ω|`. No question of law-level inference arises. | none |
| **C-E (extension)** | **PASS** | Thm 24(iii) and Corollary (iii) (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:257`, `:262`, `:268`) preserve the hidden-prior channel family under an independently prepared decoupled factor of any cardinality (classical measurable factor included). For K1, the kernel's `hiddenExt_same_law` (`verification/lean-mathlib/OIBridge/PassiveQuotient.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:563`) preserves every finite trajectory probability for finite fibres; the itinerary classes of `(s,a)` are those of `s`, so `Q` and `μ̄` are unchanged and FS-Q is kept. K1 and K2 are therefore non-UPPER-BOUND for `κ_car`. | `κ_car` cells of K1, K2 |
| **C-D (directional, §A.34)** | **PASS** | Two one-way statements, separate witnesses: (a) closure under a law-preserving enlargement ⇒ no upper bound on `κ_car` (C-E); (b) H-IC ∧ FS-Q ∧ `H = ℕ` ⇒ `κ_car = ρ(L)` on the fibre (C-H). Neither is the converse of the other. No display "upper bound iff no decoupled extension" is made: its converse would be Theorem 24 completeness, open (`papers/Structure.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:637`). | all |
| **C-Q (quantifier)** | **PASS** | Main:530–534 and Main:578–588 are cited only for `κ_min` (§3, K2 `{0..K}`), never for `κ_car`. | K2 `κ_min` |

***

## 2. Written arguments used by the cells

All four are paper arguments from §1.2 sources and standard mathematics (decision rule 2), model-written and unreviewed.

**A (law-visible part of the quotient).** Let `R` be a finite member, `Q` its future-trace quotient with `M_x = P̄D_x`, `a = μ̄`, `b = 𝟏ᵀ` as in Prop 24.4's proof (`papers/Substratum.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:337`), and `ℓ ≥ max(1,|Q|−1)` a separating length. For a word `w` of length `m ≥ ℓ`, at most one quotient state has itinerary prefix `w`, so `M_w a = μ̄(q) e_{P̄^m q}` for that `q`. As `m` ranges over `m ≥ ℓ`, `P̄^m q` covers the orbit of `q`. The reachable space is therefore spanned by the coordinates of `Q_r`, the union of the orbits meeting `supp μ̄`; it is invariant under every `M_x`, and observability holds on all of `Q` (length-`ℓ` effects are coordinate indicators). Hence `ρ(L) = |Q_r|`. Two one-way consequences: OC ⇒ `ρ(L) = |Q|` (FS-Q is the special case Prop 24.4 states); and, with no support hypothesis, `κ_car ≥ κ_pred ≥ ρ(L)` for every finite member.

**B (orbits the law cannot see).** Without OC the gap `|Q| − ρ(L)` is unbounded within K2. Adjoin to `𝒞_H` a block `C'`, `|C'| = N`, with `μ_H(C') = 0`, and let `φ` act on `𝒞_V × C'` as one cycle whose label sequence is `v_1^N v_2^N … v_n^N` (`n = |𝒞_V| ≥ 2`). That cyclic word has minimal period `nN`, since each letter fills one cyclic run, so its `nN` rotations are distinct itineraries; for `nN > |Ω|` they differ from every original itinerary, whose period is at most `|Ω|`. The law is unchanged (zero mass), `|Q|` grows by `nN`, and the bijection is preserved.

**C (finite-horizon bounds).** A deterministic member produces one word per initial state, so `W_{K+1}(L) ≤ κ_car` (also stated for the passive block, `verification/audits/foundations/a1-04-finite-infinite-discrimination/PROTOCOL.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:65`; that record's status is carried, owner questions open). For a general-readout class, the quotient of any member is a member of the same fibre (law preservation, `verification/lean-mathlib/OIBridge/PassiveQuotient.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:383`), so `W_{K+1}(L) ≤ κ_min(L_K) ≤ κ_pred(R')` for every member `R'`. For the de Bruijn law the lower end is attained (`2^{K+1}`) while `κ_pred` is unbounded.

**D (all-time periodicity).** A fixed finite bijection has finite order `L`, so `X_{t+L} = X_t` pathwise and its all-time law is `L`-periodic (`papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:654`; kernel forward direction for rooted maps, `verification/lean-mathlib/OIBridge/RootedClassification.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:339`). A law `L_ℕ` that is not periodic therefore has no finite member: `κ_car` is infinite on its whole fibre.

***

## 3. Per-cell table

`κ_min` is constant on each fibre by definition; its column records the value or bounds the law fixes, not a fibre supremum. `κ_car` non-UPPER-BOUND entries of extension-closed classes are definitional (C-E), not findings.

| Class | H | Target | Verdict | Lower direction: support (layer) | Upper / non-upper direction: support (layer) | Hypotheses | Inherited status |
|---|---|---|---|---|---|---|---|
| K0 | both | all | UPPER-BOUND (trivial) | carrier given | carrier given | `P, μ` known | sanity only |
| K1 | `{0..K}` | `κ_car` | LOWER-ONLY | `≥ W_{K+1}(L)` (C; elementary) | extension closure, definitional (C-E; kernel finite-fibre witness) | FS-Q | Thm 24(iii): paper, exact algebra |
| K1 | `{0..K}` | `κ_pred` | LOWER-ONLY | `≥ κ_min(L_K) ≥ W_{K+1}` (C; paper) | de Bruijn family (C-dB; paper countermodel) | FS-Q | Sub:344 paper countermodel |
| K1 | `{0..K}` | `κ_min` | fixed by `L_K`; `W_{K+1} ≤ κ_min ≤ κ_pred(R')` | C (paper) | C (paper) | FS-Q | model-written argument |
| K1 | `ℕ` | `κ_car` | LOWER-ONLY | `≥ ρ(L)` (A, Prop 24.4; paper) | extension closure, definitional (C-E) | FS-Q | Prop 24.4 paper proof |
| K1 | `ℕ` | `κ_pred` | UPPER-BOUND (exact: `κ_pred = ρ(L)` on the fibre) | Prop 24.4 rank clause (paper) | same (paper); no bound `B` | **FS-Q** on every compared member | Prop 24.4 paper proof; OVERLAP |
| K1 | `ℕ` | `κ_min` | `= ρ(L)` | `|Ω'| ≥ |Q'| = ρ(L)` (Prop 24.4; paper) | the quotient is a fibre member of size `ρ(L)` (Prop 24.4 inheritance; kernel law preservation `PassiveQuotient.lean:383`) | FS-Q | paper + kernel |
| K1-min | `{0..K}` | `κ_car = κ_pred` | LOWER-ONLY | `≥ W_{K+1}` (C) | de Bruijn family, separating (C-dB) | H-IC(passive), FS-Q | conditional on H-IC |
| K1-min | `ℕ` | `κ_car = κ_pred = κ_min` | UPPER-BOUND (exact `= ρ(L)`; fibre one conjugacy class) | Prop 24.4 (paper) | Prop 24.4 + Prop 24.3 (paper) | **H-IC(passive)**, **FS-Q** | conditional on H-IC; Prop 24.4 paper |
| K2 | `{0..K}` | `κ_car` | LOWER-ONLY | finite members `|𝒞_H| ≥ 2^{I*_K}` (C-L; kernel); `≥ W_{K+1}`; infinite members exceed every finite bound | decoupled factor of any cardinality, definitional (C-E) | REV for infinite members | C3 kernel-checked; Thm 24(iii) paper |
| K2 | `{0..K}` | `κ_pred` | finite members: LOWER-ONLY; infinite members: OPEN | finite: `≥ W_{K+1}` (the quotient is deterministic; C) | de Bruijn product embedding (C-dB) | — | Prop 24.4 does not cover infinite carriers |
| K2 | `{0..K}` | `κ_min` | fixed by `L_K`; `max(2^{I*_K}, W_{K+1}) ≤ κ_min ≤ n^{N+1}(n+1)^K(K+1)` | C-L, C | response-table dilation, one member of the fibre (`papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:532`; constructive paper) | `P_0 ⊗ μ_H`; `N = Σ_{k=1}^K n^k` | Main:532 paper |
| K2 | `ℕ` | `κ_car` | LOWER-ONLY | finite members: `2^{I*}` (C-L), `ρ(L)` (A); `L_ℕ` not periodic ⇒ infinite on the fibre (D) | decoupled factor of any cardinality, definitional (C-E) | REV for infinite members | C3 kernel; Main:654 paper, rooted form kernel |
| K2 | `ℕ` | `κ_pred` | finite members: LOWER-ONLY as K2 is stated, the unboundedness coming from defining `κ_pred` on all of `Ω`, invisible orbits included; UPPER-BOUND (exact `= ρ(L)`) under OC, in particular FS-Q; infinite members: OPEN. Unconditional law-level fact for every finite member: `|Q_r| = ρ(L)` (A) | `≥ ρ(L)` (A) | without OC: B; with OC: A | OC / FS-Q stated explicitly; a rooted `δ_v ⊗ μ_H` is generally not FS-Q (Sub:344) | Prop 24.4 paper; A, B model-written |
| K2 | `ℕ` | `κ_min` | `L_ℕ` not periodic: infinite (cardinal not decided); otherwise `ρ(L) ≤ κ_min ≤ κ_car(R)` for any finite member `R`, exact value OPEN | A, D | trivial (`R` is in its fibre) | product interface | first missing step: a product-form re-encoding of `Q_r` that keeps the law and the interface |

**OPEN cells, first missing step.** (i) `κ_pred` of infinite K2 members: a future-trace quotient statement for a bimeasurable bijection of an infinite carrier (Prop 24.4's proof uses finite order for backward invariance). (ii) Exact `κ_min` of periodic K2 laws at `ℕ` in product form: the re-encoding named in the table. Neither triggers a §8 stop: neither needs a new premise, a computation or Theorem 24 completeness.

***

## 4. Conditions under which the capacity asymmetry holds or fails on these rows

The asymmetry is the statement that the complete law fixes lower bounds on capacity but no upper bound. On K0–K2 it holds or fails as follows.

1. **`κ_car` in an extension-closed class (K1, K2), every horizon:** the asymmetry holds, by the class definition. The lower bounds are law-determined: `W_{K+1}` at every horizon; `ρ(L)` at `ℕ` (A); `2^{I*}` for finite product members (C-L); infinitude when `L_ℕ` is not periodic (D). This cell has no observational content beyond those lower bounds.
2. **`κ_car` and `κ_pred` in K1, K1-min, K2, finite horizon without a known state bound:** the asymmetry holds, even under H-IC(passive) and FS-Q (de Bruijn, C-dB). A known bound `B` removes it (Prop 24.4 at length `B`; Prop 24.3 at length `n+m−1`), but `B` is an upper-bound input, not an output of the law.
3. **The asymmetry fails (K0 aside), with an exact law-determined value, only where `H = ℕ` and OC hold together:** then `κ_pred = ρ(L)` in K1, K1-min and the finite members of K2, and `κ_min = ρ(L)` in K1, where FS-Q is built in (the product-form `κ_min` of K2 is OPEN), and `κ_car = ρ(L)` when in addition every member is minimal (K1-min, H-IC(passive)). Each of these hypotheses is load-bearing on these rows, shown by its own countermodel rather than by an equivalence: drop `H = ℕ` → de Bruijn; drop OC → B (for `κ_pred`; in K2 ∩ H-IC(passive) without FS-Q, the same block keeps itinerary separation when the original model is itinerary-separating, so it also breaks the `κ_car` bound there); drop H-IC → extension closure (C-E). OC is weaker than Prop 24.4's FS-Q, which is sufficient but not needed (A).
4. **Infinite carriers:** without total microscopic finiteness the law still fixes one qualitative lower bound, infinitude for non-periodic `L_ℕ` (D); it fixes no upper bound on `κ_car`, and `κ_pred` for infinite members is OPEN.

No cell here uses total microscopic finiteness as a blanket premise (finite carriers enter as members without a common ceiling) or unrestricted extension (closure is a stated attribute of K1 and K2, absent from K1-min and K0).

***

## 5. Productivity classification (§A.31) and stops

- K1/K1-min `ℕ`, `κ_pred`, `κ_min`, positive control: **OVERLAP / CONFIRMING**. They read Prop 24.4's rank clause and Prop 24.3's all-word uniqueness as law invariants; no bound `B` was needed because the all-word law already supplies what `B` supplied.
- Argument A (`ρ(L) = |Q_r|`; OC suffices): **ELABORATING**. It is strictly stronger than Prop 24.4's rank clause, and it shows that FS-Q is stronger than needed and that orbits missing the support are invisible to the law. It is a standard specialization: restriction to the reachable subspace, as in Kalman's canonical decomposition and the Schützenberger/Fliess reduction of weighted automata, which is the accessible part of Moore-machine minimization.
- D, C-L, extension cells: **OVERLAP** with Main:654, Main:526 and Thm 24(iii).
- **Stops (§8):** none triggered. H-IC appears only as the defining condition of K1-min and in conditional verdicts. No computation or enumeration was used; the de Bruijn and block counts are closed-form. Theorem 24 completeness, #1634 interpretation, #1723 and A1-04's bounded-budget question are not entered; A1-04 is cited once, for an elementary count, with its status carried. No finding contradicts a manuscript statement. All controls passed.

***

## 6. What follows under the plan

- **Residual cells, later stages.** For `κ_car`, K1-min without H-IC is K1, whose cell is definitional (§4 item 1). The question the owner's condition targets lies elsewhere: does a class that is not extension-closed but weaker than H-IC give an upper bound? These are the locality-constrained classes K5 and K6 (Stage 2), with K3 as comparison class. K4 without H-IC(menu), building on `controlledToPassive_surjective` and `controlledMinimal_iff_actionSeparating` (`verification/lean-mathlib/OIBridge/ControlledQuotient.lean@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2:232`, `:210`), is Stage 3's open cell. Stages 2 and 3 proceed only on owner authorization.
- **Carried open items:** the two OPEN cells of §3 and Stage 4 attribution of argument A.
- **Review.** This stage's result receives its own independent non-author review before any use as a premise (§A.46 item 7).

***

## 7. Review

One independent non-author review of `b5fae5f701973f96eb1c4900bda2a68bc64812c9` returned CONFIRMED WITH CORRECTIONS, with no blocking finding. This revision applies its findings 1–5 (scope of §4 items 2 and 3, the `κ_car = |Ω|` notation, the K2 `κ_pred` verdict at `ℕ`, and the class named in the B remark) and its attribution note on argument A.
