# ROOTED-INF under #1007: what carrier finiteness contributes to the one-time rooted family, plan (rev 2)

**Standing.** Paper-only bounded unit under #1007 (SUBSTATE-1), writer Claude. Authorization: owner `amaybaum`, #1007 c.7273092244 (2026-11-30T08:35:19Z). Rev 1 answered the independent plan review of `b9bb9a7f` (REVISE); rev 2 applies the non-blocking nits of the re-review of `e2c01b02` (ACCEPT-WITH-NITS). The item maps supplied to the reviewers are provenance and are not part of this record. An independent plan review at this plan's exact commit precedes the argument; a separate independent review covers the result; merging needs a separate owner decision. No Lean, computation, search for examples, manuscript, census or registry change; no premise is adopted. Base `main` `bfb66ac3`. Evidence and searches: `EVIDENCE.md` beside this file. Scope coordinated with #1055: its five-family table (landed by #1361) is reused, not repeated.

**Goal link (§A.47).** Item served: #1007 (Foundational), its preregistered control "P-indivisibility: the finite-recurrence route must be replaced or dropped", and the open item of A1-10 row F16 ("No asserted universal infinite-carrier all-time classification"). What the unit decides: (i) exactly which **one-time rooted families** `(Γ_t)` an infinite hidden carrier realizes when nothing beyond bijectivity of the update and a root-independent prior is imposed, so that the observable content of carrier finiteness at that interface, in that setting, is identified; (ii) which finite-carrier constraints (periodicity, the full-support separation, the support-level character of rooted P-divisibility) a measure-class hypothesis or an exact-law hypothesis restores on infinite carriers. Excluded from (i): H-ns, H-ip, topological or measure-theoretic full support, locality, translation invariance, the native OI update, and multi-time laws (treated separately by T1).

**Three requirements kept distinct.** This unit treats **mathematical possibility** only. **Physical selection** (which carrier, prior and update nature has) and **operational realization** (sourced instruments, #866/#914) are not addressed; no statement selects a measure (BORN-SEL, #1059) or concerns approximation at finite precision (#1216).

## 1. Objects (fixed before the argument)

- `V` finite, `|V| ≥ 2`, identified with `ℤ/|V|`; `c` counting measure on `V`.
- A **realization** `R = (H, ρ, φ)`: `H` a standard Borel space; `ρ` a Borel probability on `H`, shared by every root; `φ` a Borel bijection of `V × H` (its inverse is Borel, Lusin–Souslin [O]). For a root `a`, `X^a_t := π_V φ^t(a, h)`, `h ~ ρ`, `t ∈ ℕ`; `P^R_a` is the law of `(X^a_t)_{t∈ℕ}` on `V^ℕ`; `Γ^R_t(a, b) := P^R_a(X_t = b)`.
- **RS(Γ):** `Γ_0 = I` and every `Γ_t` is row-stochastic. **PPer(Γ):** RS(Γ) and `Γ_{t+M} = Γ_t` for some `M > 0` and all `t` (Main:652).
- **P-divisible on `{0,…,n}`:** for all `s < t ≤ n` some row-stochastic `Λ` has `Γ_t = Γ_s Λ` (Main:139). **All-time P-divisible:** P-divisible on every `{0,…,n}`.
- `m_ρ := c ⊗ ρ` on `V × H`.

**Named hypotheses (each a hypothesis of the statement that uses it; none adopted; none sourced physically):**
- **H-fin (status: the finite-carrier hypothesis, `A1_finite` restricted to the hidden carrier; not a framework posit).** `H` finite.
- **H-ns(φ, ρ) (status: posited here; measure-class replacement).** `φ_* m_ρ ~ m_ρ` (mutual absolute continuity). On finite `H` with `supp ρ = H` it holds for every bijection.
- **H-ip(p) (status: posited here; exact-law replacement; Main's (IP)).** `p ⊗ ρ` is `φ`-invariant, `p` a probability on `V`; H-ip(u) with `u` uniform.

## 2. Statements

Labels: **prior** (corpus citation), **fact** (one-line consequence of the definitions), **[O]** (standard external), **new** (to the corpus). Support layers: [K] kernel on `main`; [P-main] paper record on `main` with model review; [P-here] argued in this unit; [O] cited with hypotheses. Every equivalence is split into its two directions. Statements marked *scored* carry a verdict that the rule reads.

Realization class (one-time rooted family and process laws):
- **T1⇒ (∀, existence; scored).** For every family `(P_a)_{a∈V}` of Borel probabilities on `V^ℕ` with `P_a(X_0 = a) = 1`, there is a realization with `P^R_a = P_a` for every `a`. The path map `f(a, ·) : [0,1] → V^ℕ` is chosen with `f(a, u)_0 = a` for every `u`. *Near-standard; new only in this combination* (Borel bijection, all times, prior independent of the root). Nearest prior: Egri et al. [64, Prop. 16] as cited at Main:564 (fixed ancilla law independent of the initial state; finitely many times; not reversible); Main:564 `S_imp_D` [K] (finite horizon, initial law correlating hidden and visible); GLUE (stationary laws); Werndl 2009 [O] (an observationally equivalent deterministic system exists). Support: [P-here] with [O] randomization lemma (Kallenberg).
- **T1⇐ (fact).** Every realization has `P^R_a(X_0 = a) = 1`.
- **T1c (fact).** If `H` is countable every `P^R_a` is purely atomic; the family with `P_a` the law of `(a, ξ_1, ξ_2, …)`, `ξ_t` i.i.d. fair, is realized (T1⇒) but not on a countable `H`.
- **T2⇐ (fact; scored).** Every realization satisfies RS(`Γ^R`). Finite case prior [K] (`rootedMap_zero`, `rootedMap_isRowStochastic`).
- **T2⇒SB (∀; scored).** For every `Γ` with RS(Γ) there is a realization on a standard Borel `H` with `Γ^R = Γ` at every `t`. *Corollary of T1⇒* (take `P_a` = `δ_a ⊗ ⊗_{t≥1} Γ_t(a, ·)`); not new as a separate result, and scored on its own so that the rule does not depend on T1⇒'s path-map step.
- **T2⇒C (∀; scored; new).** The same with `H` **countable**. Witness W1 with the dyadic source.
- **T2-fin (prior, [K]).** Under H-fin: realizable ⇔ PPer(Γ) (`finiteRootedRealizable_iff_pper`). Padding step for "uncountable carriers realize all of RS": a countable realization times an inert factor `[0,1]` with Lebesgue measure and the identity on it leaves every `Γ_t` unchanged. **T2-pre (prior, [P-main]):** every finite prefix of an RS family is a prefix of a PPer family (A1-10 §6 item 6).

Measure-class and exact-law constraints:
- **T3 (∀; scored; new, elementary).** Under H-ns(φ, ρ): for every `t ∈ ℕ` and `b ∈ V`, `Σ_a Γ^R_t(a, b) > 0`. Corollary for `|V| = 2`: no `t` and roots `a ≠ a′` have `Γ_t(a, b) = Γ_t(a′, b) = 1`. Uses O-P2G Lemma 2b, re-derived.
- **T3b (∀; scored; new; added at rev 1 from the plan review).** Under H-ns(φ, ρ): if `Γ_s` is a permutation matrix `P_σ` for some `s ≥ 1`, then `Γ_{t+s} = Γ_t P_σ` for every `t ∈ ℕ`, with the convention `P_σ(a, b) = [b = σa]`; hence `Γ_{t + s·ord σ} = Γ_t` for every `t` and PPer(Γ) holds. Proof obligation: `π_V ∘ φ^s = σ ∘ π_V` off an `m_ρ`-null set `E`, and `φ^{-t}(E)` is `m_ρ`-null because `φ^t_* m_ρ ≪ m_ρ`. T3b uses only this one-sided condition, which follows from `φ_* m_ρ ≪ m_ρ` by induction on `t`. Novelty check: `EVIDENCE.md` §5, rev 1 addition.
- **T4 (∃; scored; new).** For every `|V| ≥ 3`, `H = [0, 1)`, `ρ = λ` (Lebesgue; topological full support): a Borel bijection `φ` with H-ns(φ, ρ′) and `Γ′_1(0, 0) = Γ′_1(1, 0) = 1` for **every** `ρ′ ~ λ`. Witness W4.
- **Converse of T3 and T3b (open; not scored).** Whether every RS family with positive columns that satisfies T3b's propagation is realized under H-ns is not decided by this unit.

Class dependence of rooted P-divisibility:
- **T5 (∀; scored; mostly an assembly).** Under H-fin, for `ρ′ ~ ρ`: every `Γ_t` and `Γ′_t` have the same zero pattern (fact); the rooted family is all-time P-divisible under `ρ` iff under `ρ′`, each direction argued; each holds iff every `Γ_t` is a permutation matrix. Inputs prior [K] (`isPermMatrix_of_stochastic_inverse`, `rootedMap_periodic`; Main:135, :139); new only as the stated assembly.
- **T6a (fact; scored).** For any realization and any `ρ′ ~ ρ`: every `Γ_t` and `Γ′_t` have the same zero pattern; hence `Γ_n = I`, "`Γ_s` is a permutation" and the overlap condition of Main's overlap-and-return theorem hold under `ρ` iff under `ρ′`.
- **T6b (∃; scored; new).** A realization `(H, ρ, φ)` with H-ip(u) and a prior `ρ′ ~ ρ` with H-ns(φ, ρ′) such that the rooted family is all-time P-divisible under `ρ` and not P-divisible on `{0, 1, 2}` under `ρ′`. Witness W6. Its verification includes both sides: under `ρ`, `Γ_t` is the binary symmetric matrix with crossover `3/8` for every `t ≥ 1` and `u ⊗ ρ` is invariant; under `ρ′`, row distances `1/10` at `t = 1` and `1/4` at `t = 2`.

**Witnesses fixed at planning (definitions only; their verification is the report's).**
- **W1** (T1⇒, T2⇒C): `H = V × ℤ × U` (register `m`, clock `k`, source `u`), `ρ = δ_{m=0} ⊗ δ_{k=0} ⊗ ν`. Clock 0: `(x, m) ↦ (m + f_1(x + m, u), x + m)`; clock `k ≥ 1`: translation of `x` by `f_{k+1}(m, u) − f_k(m, u)`; `k < 0`: identity; `k ↦ k + 1`. T1⇒: `U = [0, 1]`, `ν` Lebesgue, `f_t` the coordinates of the path map. T2⇒C: `U = ℕ^{|V|−1}`, `ν` the product of dyadic laws `2^{−j−1}`, `f_t(a, ·)` by sequential binary splitting over the `|V| − 1` coordinates.
- **W4** (T4): `(0, h) ↦ (0, h/2)`, `(1, h) ↦ (0, (1+h)/2)`, `(2, h) ↦ (1, 2h)` for `h < 1/2` and `(2, 2h−1)` for `h ≥ 1/2`; `(v, h) ↦ (v, h)` for `v ≥ 3`.
- **W6** (T6b): `V = ℤ/2`, `H = {0,1}^ℤ`, `φ(x, N) = (x ⊕ N_0 ⊕ N_1, σN)` (`σ` the left shift); `ρ` i.i.d. Bernoulli(1/4); `ρ′` equal to `ρ` except coordinate 1 Bernoulli(2/5).

**Verdict semantics.** A ∀ statement is VERIFIED by a complete paper proof with every [O] citation stated with its hypotheses, REFUTED by one instance meeting every hypothesis. An ∃ statement is VERIFIED by an explicit witness with every hypothesis checked, REFUTED by a proof that no witness exists. Anything else is GAP, naming the step. Off-`main` material is provenance only.

**§A.31 pressure test of the favourable branches.** T2⇒ reads favourably as "carrier finiteness is unobservable"; it holds only for the one-time rooted family with target-chosen priors that violate H-ns (W1's clock wanders), and T3/T3b show that a measure-class hypothesis restores column positivity and part of periodicity. T6a reads favourably as "the exact overlap-and-return route survives on infinite carriers"; it transfers only hypotheses that already hold exactly and supplies no `Γ_n = I` (C2's rotation has none).

## 3. Controls (known answers from records on `main` or direct computation; C1–C5 VOID-bearing)

- **C1 (finite result reproduced under its original assumptions).** Under H-fin, bijection and shared prior: (a) the rooted family is periodic with `Γ_L = I` ([K] `rootedMap_periodic`); (b) the finite full-support separation (arc-b `result.md:113-121`) re-derived by its counting argument; (c) Main:60's swap `φ(x, h) = (h, x)` on `{0,1}²` with uniform prior, computed directly: `Γ_1 = J/2` (not a permutation) and `Γ_2 = I`, so the family is not P-divisible on `{0, 1, 2}`. Known answers: (a), (b), (c) hold.
- **C2 (countercontrol: finiteness dropped with no replacement hypothesis).** The Bernoulli shift (`Γ_t = J/2`, A1-10 C−1), the pointwise-periodic C−2 and REC-1 Prop. 3.3 (irrational rotation, `Γ_t ≠ I` for all `t ≥ 1`) each satisfy RS and not PPer, so none is finitely realizable (T2-fin). The RS family `(I, swap, J/2, J/2, …)` (`|V| = 2`) has positive columns and is realized by W1, and W1 violates H-ns (the clock moves the support of `m_ρ` from `k = 0` to `k = 1`). Known answers from the cited records and the definitions. VOID-bearing parts: the non-periodicity of the three cited families, the positive columns of `(I, swap, J/2, J/2, …)`, and W1's violation of H-ns. The statement that W1 realizes that family depends on the T2⇒C witness; if it fails, that is scored under T2⇒C and does not void the unit.
- **C3 (exact-law reproduction).** Under H-ip(u) every `Γ_t` is doubly stochastic (R1-INF Lemma 8, [P-main], reviewed at #1431 c.7025386849 and c.7025429258; cited, with its one-line proof restated), so deterministic collisions are impossible; W4 violates H-ip(u). Known answers: holds; W4's push-forward of `c ⊗ λ` has density 2 on `{0} × H`.
- **C4 (prior change outside the class).** The same swap with `δ_0` in place of the uniform prior gives both rows of `Γ_1` equal to `δ_0` (a zero column). Known answer: zero patterns change under non-equivalent priors, so T6a's equivalence hypothesis is load-bearing.
- **C5 (W6's carrier with the fair prior).** W6 with i.i.d. Bernoulli(1/2) gives `X_t = a ⊕ N_0 ⊕ N_t`, a fair bit independent of the root for `t ≥ 1`, so `Γ_t = J/2` for every `t ≥ 1`. Known answer: A1-10 C−1's family.

## 4. Decision rule (first matching line; the report records every verdict)

1. **VOID** if any of C1–C5 does not reproduce its known answer.
2. **RS-PROPER** if T2⇒SB is REFUTED: some RS family has no realization on any standard Borel carrier; the report names the extra constraint.
3. **RS-NOT-NECESSARY** if T2⇐ is REFUTED; the report states the instance.
4. **GAP** if T2⇐ or T2⇒SB is GAP, naming the step.
5. **PERIODICITY-EXACT** otherwise (T2⇐ and T2⇒SB both VERIFIED), stated as: "At a finite interface with a hidden prior shared by every root and a Borel bijection, and with no further condition on prior or update, a one-time rooted family `(Γ_t)` is realizable on some standard Borel carrier if and only if `Γ_0 = I` and every `Γ_t` is row-stochastic; on a finite carrier if and only if in addition it is periodic [K]. In this setting the content of carrier finiteness visible in the one-time rooted family is periodicity, which no finite prefix decides. The statement does not cover H-ns, H-ip, full-support conditions, locality, translation invariance, the native update, or multi-time laws." Then each qualifier below, by the verdicts of its statements; a qualifier with any statement REFUTED or GAP prints that statement's verdict, the step named, and no other claim.
   - **Countable carriers** (T2⇒C). VERIFIED: "the same class is realized on countable carriers."
   - **Process laws** (T1⇒). VERIFIED: "every root-indexed family of all-time process laws is realized on a standard Borel carrier"; T1c is printed with it as a fact.
   - **Measure class** (T3, T3b, T4). All VERIFIED: "under H-ns every column of every `Γ_t` is positive, and one permutation time `s ≥ 1` forces periodicity with period `s · ord σ`; for every `|V| ≥ 3` neither H-ns nor topological full support excludes two roots sent deterministically to one value, which H-ip(u) excludes (C3); for `|V| = 2` H-ns excludes it. Whether these constraints characterize the H-ns class is open."
   - **P-divisibility** (T5, T6a, T6b). All VERIFIED: "on finite carriers all-time P-divisibility of the rooted family depends only on the prior's measure class (its support); on infinite carriers the hypotheses of the exact overlap-and-return theorem depend only on the prior's measure class, while all-time P-divisibility does not, even under H-ns with one member satisfying H-ip(u)."

The rule is fixed at this commit and is not relaxed after the argument.

## 5. Disclosure of what was fixed in advance

During planning, without computation or search, the writer identified W1, W4 and W6 and proof routes for T1⇒, T2⇒SB, T2⇒C, T3, T4, T5, T6a and T6b; the plan review confirmed W1, W4, W6, T1c, T3 and T5. T3b's route was supplied by the plan review. The expected verdicts for these statements are therefore known before the argument. The outcome text was **not** wholly fixed in advance: the rev 0 qualifier "H-ns restores column positivity only" was false (T3b refutes it), and it was caught only by the plan review. The rev 1 qualifiers assert only what the scored statements prove. Every witness uses a prior chosen with knowledge of the target (W1: point masses on register and clock; W6: one adjusted coordinate); no physical reading of such priors is adopted (cf. assumption-watch AW-HAAR, #914 c.7270573248, provenance only).

## 6. What the unit does not establish

- Nothing about nature's carrier cardinality, prior or update; no physical selection, operational realization or measure selection. A1 is not reinstated or refuted as physics.
- No characterization of the class realized under H-ns (converse of T3 and T3b, open) or under H-ip(p) (for example positive-definiteness constraints on `diag(p) Γ_t`); not attempted.
- No headline statement for multi-time laws beyond T1⇒/T1c, and none on countable carriers beyond atomicity.
- Nothing about the native OI update, A4, the gauge sector, horizon entropy, recurrence for the selected update (NR-1), or P-indivisibility on accessible windows.
- No statement that all-time P-divisibility is or is not class-invariant among H-ip laws.
- No Lean, manuscript, census or registry change; nothing here is established on `main` until a separately authorized landing after independent result review (§A.46).

## 7. Stop condition

One `REPORT.md` at the first of: every scored statement verdicted and the rule applied; a VOID-bearing control fails (VOID); the argument needs a premise outside §1 (stop, GAP naming it); or one plan, one argument and one review round are exhausted without closure (GAP). A computation, an example search or a new physical premise is never used to complete the unit.
