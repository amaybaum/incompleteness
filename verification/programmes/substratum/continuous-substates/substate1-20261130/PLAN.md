# ROOTED-INF under #1007: what carrier finiteness contributes to the rooted family, plan

**Standing.** Paper-only bounded unit under #1007 (SUBSTATE-1), writer Claude. Authorization: owner `amaybaum`, #1007 c.7273092244 (2026-11-30T08:35:19Z). An independent plan review at this plan's exact commit precedes the argument; a separate independent review covers the result; merging needs a separate owner decision. No Lean, computation, search for examples, manuscript, census or registry change; no premise is adopted. Base `main` `bfb66ac3`. Evidence and searches: `EVIDENCE.md` beside this file. Scope coordinated with #1055: its five-family table (landed by #1361) is reused, not repeated.

**Goal link (§A.47).** Item served: #1007 (Foundational), its preregistered control "P-indivisibility: the finite-recurrence route must be replaced or dropped", and the open item of A1-10 row F16 ("No asserted universal infinite-carrier all-time classification"). What the unit decides: (i) exactly which observable rooted families an infinite hidden carrier realizes, so that the observable content of carrier finiteness at the rooted interface is identified; (ii) whether the finite-carrier separation and the support-level character of rooted P-divisibility transfer to infinite carriers under a measure-class hypothesis, under an exact-law hypothesis, or neither.

**Three requirements kept distinct.** This unit treats **mathematical possibility** only. **Physical selection** (which carrier, prior and update nature has) and **operational realization** (sourced instruments, #866/#914) are not addressed; no statement below selects a measure (BORN-SEL, #1059) or concerns approximation at finite precision (#1216).

## 1. Objects (fixed before the argument)

- `V` finite, `|V| ≥ 2`, identified with `ℤ/|V|`; `c` counting measure on `V`.
- A **realization** `R = (H, ρ, φ)`: `H` a standard Borel space; `ρ` a Borel probability on `H`, shared by every root; `φ` a Borel bijection of `V × H` (its inverse is Borel, Lusin–Souslin [O]). For a root `a`, `X^a_t := π_V φ^t(a, h)`, `h ~ ρ`, `t ∈ ℕ`; `P^R_a` is the law of `(X^a_t)_{t∈ℕ}` on `V^ℕ`; `Γ^R_t(a, b) := P^R_a(X_t = b)`.
- **RS(Γ):** `Γ_0 = I` and every `Γ_t` is row-stochastic. **PPer(Γ):** RS(Γ) and `Γ_{t+M} = Γ_t` for some `M > 0` and all `t` (Main:652).
- **P-divisible on `{0,…,n}`:** for all `s < t ≤ n` some row-stochastic `Λ` has `Γ_t = Γ_s Λ` (Main:139). **All-time P-divisible:** P-divisible on every `{0,…,n}`.
- `m_ρ := c ⊗ ρ` on `V × H`.

**Named hypotheses (each a hypothesis of the statement that uses it; none adopted; none sourced physically):**
- **H-fin (status: the finite-carrier hypothesis, `A1_finite` restricted to the hidden carrier; no longer a framework posit).** `H` finite.
- **H-ns(φ, ρ) (status: posited here; measure-class replacement).** `φ_* m_ρ ~ m_ρ` (mutual absolute continuity).
- **H-ip(p) (status: posited here; exact-law replacement; Main's (IP)).** `p ⊗ ρ` is `φ`-invariant, `p` a probability on `V`; H-ip(u) with `u` uniform.

## 2. Statements

Provenance: **prior** (corpus), **[O]** (standard external), **new** (to the corpus). Support layers: [K] kernel on `main`; [P-main] paper record on `main` with model review; [P-here] argued in this unit; [O] cited with hypotheses. Every equivalence is split into its two directions.

- **T1⇒ (∀, existence).** For every family `(P_a)_{a∈V}` of Borel probabilities on `V^ℕ` with `P_a(X_0 = a) = 1`, there is a realization with `P^R_a = P_a` for every `a`. *New in this form* (root-independent prior, Borel bijection, all times); nearest prior: Main:564 (`S_imp_D` [K], finite horizon, initial law correlating hidden and visible coordinates), GLUE (stationary laws); nearest external: Werndl 2009 [O] (an observationally equivalent deterministic system exists). Support: [P-here] with [O] randomization lemma (Kallenberg).
- **T1⇐ (∀).** Every realization has `P^R_a(X_0 = a) = 1`. Elementary [P-here].
- **T1c (∀ and ∃, countable carriers).** If `H` is countable, every `P^R_a` is purely atomic; hence the family with `P_a` = law of `(a, ξ_1, ξ_2, …)`, `ξ_t` i.i.d. fair, has a realization (T1⇒) but none with countable `H`. *New, elementary.* [P-here]
- **T2⇐ (∀).** Every realization (any standard Borel `H`) satisfies RS(`Γ^R`). Elementary; finite case prior [K] (`rootedMap_zero`, `rootedMap_isRowStochastic`).
- **T2⇒ (∀, existence, countable carrier).** For every `Γ` with RS(Γ) there is a realization with `H` **countable** and `Γ^R = Γ` at every `t ∈ ℕ`. *New* (A1-10 F16 records the question open). [P-here]
- **T2-fin (prior, [K]).** Under H-fin: realizable ⇔ PPer(Γ) (`finiteRootedRealizable_iff_pper`, both directions in the kernel). With T2⇐/T2⇒: the rooted class is RS for countable and for uncountable carriers and PPer for finite carriers. **T2-pre (prior, [P-main]):** every finite prefix of an RS family is a prefix of a PPer family (A1-10 §6 item 6).
- **T3 (∀, class level).** Under H-ns(φ, ρ): for every `t ∈ ℕ` and `b ∈ V`, `Σ_a Γ^R_t(a, b) > 0`. Corollary for `|V| = 2`: no `t` and roots `a ≠ a′` have `Γ_t(a, b) = Γ_t(a′, b) = 1`. *New, elementary;* uses O-P2G Lemma 2b, re-derived. [P-here]
- **T4 (∃).** For `|V| = 3`, `H = [0, 1)`, `ρ = λ` (Lebesgue; topological full support), there is a Borel bijection `φ` with H-ns(φ, ρ′) and `Γ′_1(0, 0) = Γ′_1(1, 0) = 1` for **every** `ρ′ ~ λ`. *New.* [P-here]
- **T5 (∀, finite carriers).** Under H-fin, for `ρ, ρ′` with `supp ρ = supp ρ′`: every `Γ_t` and `Γ′_t` have the same zero pattern; the rooted family is all-time P-divisible under `ρ` iff under `ρ′` (each direction argued); and each holds iff every `Γ_t` is a permutation matrix. *New assembly, elementary;* inputs prior [K] (stochastic-inverse lemma `isPermMatrix_of_stochastic_inverse`; `rootedMap_periodic`). [P-here]
- **T6a (∀, infinite carriers).** For any realization and any `ρ′ ~ ρ`: every `Γ_t` and `Γ′_t` have the same zero pattern; hence `Γ_n = I`, "`Γ_s` is a permutation" and the overlap condition of Main's overlap-and-return theorem hold under `ρ` iff under `ρ′`. *New, elementary.* [P-here]
- **T6b (∃).** There are a realization `(H, ρ, φ)` with H-ip(u) and a prior `ρ′ ~ ρ` with H-ns(φ, ρ′) such that the rooted family is all-time P-divisible under `ρ` and not P-divisible on `{0, 1, 2}` under `ρ′`. *New.* [P-here]

**Candidate witnesses fixed at planning (definitions only; their verification is the report's).**
- **W1** (T1⇒, T2⇒): `H = V × ℤ × U` (register `m`, clock `k`, source `u`), `ρ = δ_{m=0} ⊗ δ_{k=0} ⊗ ν`; at clock 0 the root is written into the register by a bijection of `V × V` and the visible coordinate is set to the first target value; at clock `k ≥ 1` the visible coordinate is translated from the `k`-th to the `(k+1)`-th target value of the stored root; identity for `k < 0`. T1⇒: `U = [0, 1]`, `ν` Lebesgue, target values from a Borel path map. T2⇒: `U = ℕ^{|V|−1}`, `ν` the product of dyadic laws `2^{−j−1}`, target values by sequential binary splitting.
- **W4** (T4): `(0, h) ↦ (0, h/2)`, `(1, h) ↦ (0, (1+h)/2)`, `(2, h) ↦ (1, 2h)` for `h < 1/2` and `(2, 2h−1)` for `h ≥ 1/2`.
- **W6** (T6b): `V = ℤ/2`, `H = {0,1}^ℤ`, `φ(x, N) = (x ⊕ N_0 ⊕ N_1, σN)` (`σ` the left shift); `ρ` = i.i.d. Bernoulli(1/4); `ρ′` equal to `ρ` except coordinate 1 Bernoulli(2/5).

**Verdict semantics.** A ∀ statement is VERIFIED by a complete paper proof at [P-here] with every [O] citation stated with its hypotheses, REFUTED by one instance meeting every hypothesis. An ∃ statement is VERIFIED by an explicit witness with every hypothesis checked, REFUTED by a proof that no witness exists. Anything else is GAP, naming the step. Off-`main` material is provenance only.

## 3. Controls (known answers; C1–C5 VOID-bearing)

- **C1 (finite result reproduced under its original assumptions).** Under H-fin, bijection and shared prior: (a) the rooted family is periodic with `Γ_L = I` ([K] `rootedMap_periodic`); (b) the finite full-support separation (arc-b `result.md:113-121`) re-derived by its counting argument; (c) T5 specialised to `supp ρ = supp ρ′` reproduces Main's chain "non-permutation `Γ_s` plus `Γ_L = I` ⇒ not P-divisible on `{0,…,L}`" (Main:135, :139). Known answers: (a), (b), (c) hold.
- **C2 (countercontrol: finiteness dropped with no replacement hypothesis).** The Bernoulli shift (`Γ_t = J/2`, A1-10 C−1), the pointwise-periodic C−2 and REC-1 Prop. 3.3 (irrational rotation, `Γ_t ≠ I` for all `t ≥ 1`) each satisfy RS and not PPer: each is realized on an infinite carrier and on no finite carrier (T2-fin). Known answer: periodicity, the finite-carrier constraint, fails without a replacement hypothesis; W1 must violate H-ns (it realizes `|V| = 2` families with a zero column, which T3 would forbid).
- **C3 (exact-law reproduction).** Under H-ip(u), every `Γ_t` is doubly stochastic (R1-INF Lemma 8, re-derived; [P-rec] not used as support), so deterministic collisions are impossible; W4 must violate H-ip(u). Known answer: holds; W4's push-forward of `c ⊗ λ` has density 2 on `{0} × H`.
- **C4 (prior change outside the class).** Main:60 swap `φ(x, h) = (h, x)` on `{0,1}²`: uniform prior gives `Γ_1 = J/2`; `δ_0` gives both rows `δ_0` (a zero column). Known answer: zero patterns change under non-equivalent priors, so T6a's equivalence hypothesis is load-bearing.
- **C5 (W6 under `ρ`).** Under `ρ`, `Γ_t` is the binary symmetric matrix with crossover `3/8` for every `t ≥ 1` (row distance `1/4`), and `c ⊗ ρ` is invariant. Known answer from the definitions.

## 4. Decision rule (first matching line; the report records every verdict)

1. **VOID** if any of C1–C5 does not reproduce its known answer.
2. **RS-PROPER** if T2⇒ is REFUTED: some RS family has no realization on any standard Borel carrier; the report names the extra constraint.
3. **GAP** if T2⇐, T2⇒, T3 or T6a is GAP, naming the step.
4. **PERIODICITY-EXACT** otherwise, stated as: "At a finite interface with a shared hidden prior and a Borel bijection, a rooted family is realizable on some countable carrier, equivalently on some standard Borel carrier, if and only if `Γ_0 = I` and every `Γ_t` is row-stochastic; on a finite carrier if and only if in addition it is periodic [K]. At the rooted interface the observable content of carrier finiteness is periodicity, which no finite prefix decides." Qualified by:
   - T1⇒/T1c VERIFIED: "every root-indexed family of all-time process laws is realized on a standard Borel carrier; countable carriers realize only purely atomic process laws"; otherwise stated per verdict.
   - T3 and T4 VERIFIED: "the measure-class hypothesis H-ns restores column positivity only, which excludes deterministic collisions for `|V| = 2` and not for `|V| ≥ 3`; topological full support does not exclude them; the exact law H-ip(u) does (C3)"; otherwise per verdict.
   - T5, T6a, T6b VERIFIED: "on finite carriers all-time P-divisibility of the rooted family depends only on the support of the prior; on infinite carriers the hypotheses of the exact overlap-and-return theorem depend only on its measure class, while all-time P-divisibility does not, even under H-ns with one member satisfying H-ip(u)"; otherwise per verdict.

The rule is fixed at this commit and is not relaxed after the argument.

## 5. Outcomes fixed in advance (disclosure)

During planning, without computation or search, the writer identified W1, W4 and W6 and proof routes for every statement. The expected verdicts are therefore fixed in advance: VERIFIED for T1⇒, T1⇐, T1c, T2⇐, T2⇒, T3, T4, T5, T6a and T6b, and outcome line 4 with all three qualifiers in their VERIFIED form. The unit contributes checked proofs and a classification of which hypothesis restores which finite-carrier constraint, not a discovery whose outcome was unknown. No informative output with an undetermined value is planned. Every witness uses a prior chosen with knowledge of the target (W1: point masses on register and clock; W6: one adjusted coordinate); no physical reading of such priors is adopted (cf. assumption-watch AW-HAAR, #914 c.7270573248, provenance only).

## 6. What the unit does not establish

- Nothing about nature's carrier cardinality, prior or update; no physical selection, operational realization or measure selection. A1 is not reinstated or refuted as physics.
- No characterization of the class realizable under H-ns (the converse of T3) or under H-ip(p) (for example positive-definiteness constraints on `diag(p) Γ_t`); not attempted.
- No characterization of multi-time laws on countable carriers beyond atomicity (T1c).
- Nothing about the native OI update, A4, the gauge sector, horizon entropy, recurrence for the selected update (NR-1), or P-indivisibility on accessible windows.
- No statement that all-time P-divisibility is or is not class-invariant among H-ip laws.
- No Lean, manuscript, census or registry change; nothing here is established on `main` until a separately authorized landing after independent result review (§A.46).

## 7. Stop condition

One `REPORT.md` at the first of: every statement scored and the rule applied; a VOID-bearing control fails (VOID); the argument needs a premise outside §1 (stop, GAP naming it); or one plan, one argument and one review round are exhausted without closure (GAP). A computation, an example search or a new physical premise is never used to complete the unit.
