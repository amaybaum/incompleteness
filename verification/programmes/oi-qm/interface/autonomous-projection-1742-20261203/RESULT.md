# AUTOPROJ-1 under #1742: autonomous projected dynamics (result)

**Standing: execution of the accepted plan. Model-written, paper-only, awaiting independent result review.** The plan is `PLAN.md` in this directory, SHA-256 `d76aac7b5081c1e3e764268d79090d112511305ce0c01dc60c46b785609bb88b`, accepted as recorded in `PLAN-REVIEW.md`. Every proof marked `proved` below is a paper proof in this record and has not yet been independently reviewed; no statement here is established until that review. Nothing here changes Main, the posit ledger or the status of reversibility (A5, Lemma 3).

## 0. Execution record

- **Base.** Plan base `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94`; execution branch starts at the plan-acceptance commit `5ebe9b75f0173e57ba2f1ba87044b86741ac3799`. `papers/Main.md`, `verification/lean-mathlib/` and `verification/audits/` are unchanged between `D` and that commit, so every `Main:n` and every S-row of the plan reads the same at both.
- **Notation.** As in plan §1. In addition: for a preparation `μ`, `S_μ = ∪_{t≥0} φ^t(supp μ)` (finite and `φ`-invariant); `W_t` is the set of visible values of positive probability at time `t`; `R_μ` is the least `n ≥ 1` with `P∘φ^n = P` on `S_μ` (the visible return time; the `n` with `P∘φ^n = P` on `S_μ` form a subgroup of the integers containing the order of `φ` on `S_μ`, so `R_μ` is finite and divides that order). Pathwise, `Y_{t+R_μ} = Y_t` for every initial state in `supp μ`. "Markov at step `t`" means `Y_{t+1}` is conditionally independent of `Y_{<t}` given `Y_t`, equivalently `M_t = 0`.
- **Computation.** None. The optional exhaustive check E1 was not run: no reviewer has recorded a dispute. No script or output is attached.
- **External citations.** No web access was used. Every external citation below is `unchecked` and supports no `cited` label.

***

## 1. CK-1: controls K1–K9

Each known answer is re-derived from the object alone. `μ_u` is the uniform measure.

**K1.** `X = Z₆`, `φ(x) = x+1`, `P(x) = x mod 2`. If `x ≡ y (mod 2)` then `x+1 ≡ y+1`, so `ker P` is invariant. `ψ(0) = 1`, `ψ(1) = 0`: the swap, bijective. Each block maps wholly into one block, so `max_B μ(A ∩ φ⁻¹B) = μ(A)`, `ε₁ = 0`, and each conditional row is a point mass, `η = 0`. **Green.**

**K2.** `X = Z₄`, `φ(x) = x+1`, blocks `A₀ = {0,1}`, `A₁ = {2,3}`. `0, 1 ∈ A₀` but `φ0 = 1 ∈ A₀`, `φ1 = 2 ∈ A₁`: not invariant. Under `μ_u`: from `A₀`, `0 → A₀`, `1 → A₁`; from `A₁`, `2 → A₁`, `3 → A₀`; `T = [[½,½],[½,½]]`. `ε₁ = 1 − (¼ + ¼) = ½`; `η = ½(1 − ½) + ½(1 − ½) = ½`; overlap `m = min(T(A₀,A₀), T(A₁,A₀)) = ½`. `φ⁴ = id` gives `Γ₄ = I`; `T² = T`, so `T⁴ = T ≠ I`; `r₄ = TV((½,½),(1,0)) = ½`. **Green.**

**K3.** `X = {0,1,2}`, `f ≡ 0`, `P = id`. `P∘f = f∘P`, so (AD) holds with `ψ = f`, which is not injective. **Green.**

**K4.** `X = {a,a′,b,b′}`, `φ = (a b)(a′ b′)`, blocks `{a}`, `{a′}`, `B = {b,b′}`. Under `μ_u`: `a → B`, `a′ → B`, `b → a`, `b′ → a′`, so the `B` row is `(½, ½, 0)`. `ε₁ = 1 − (¼ + ¼ + ¼) = ¼`; `η = μ(B)(1 − ¼ − ¼) = ¼`. Visible paths: from `a`: `a,B,a,B,…`; from `a′`: `a′,B,a′,B,…`; from `b`: `B,a,B,a,…`; from `b′`: `B,a′,B,a′,…`. Given `Y₁ = B` (probability ½), `Y₀` is uniform on `{a,a′}` and `Y₂ = Y₀`, contributing 1 bit; given `Y₁ ∈ {a,a′}`, `Y₂ = B` is determined. `M₁ = I(Y₀;Y₂|Y₁) = ½` bit. `Pr(Y₂ = a | Y₁ = B, Y₀ = a) = 1 ≠ ½ = Pr(Y₂ = a | Y₁ = B)`: not Markov. **Green.**

**K5.** The response-table form of the finite-horizon dilation (Main:532) for the two-state chain on `{0,1}` with kernel `K = [[½,½],[0,1]]` (state 1 absorbing), horizon `K_h ≥ 2`. At each context `c = x_{≤k}` (`0 ≤ k < K_h`) set `kern_c = K(x_k, ·)`; the response coordinate `u = (u_c)_c` has the product prior `∏_c kern_c(u_c)`, independent of `X₀ ~ P₀`; the step is `x_{k+1} := u_{c(x_{≤k})}`, completed to a bijection by the ledger and clock of Main:534 (`exists_perm_extending`). By the conditioning argument of Main:532, `Pr(X_{k+1} = y | x_{≤k}) = kern_{x_{≤k}}(y) = K(x_k, y)`, a function of `x_k` alone with one kernel for all `k < K_h`: a homogeneous Markov visible law with the non-permutation, absorbing kernel `K` on the horizon `K_h`. The preparation is a product (`P₀` times one hidden prior shared by every root), and it is not invariant: it is supported on clock value 0, which `φ` moves to 1. **Green** (finite horizon only, as the control states).

**K6.** `X = Z₃`, `φ(x) = x+1`, blocks `A = {0,1}`, `B = {2}`, `μ = δ₀`. The single path is `A, A, B, A, A, B, …`. Every conditional law is a point mass determined by `t`, so the process is Markov (time-inhomogeneous: from `A` at `t = 0` the next value is `A`, at `t = 1` it is `B`). A (C4)-type gap needs two positive-probability histories; there is one. **Green.**

**K7.** `X = {0,1}²`, `φ(v,h) = (v⊕1, h⊕v)`, `P = π_V`. Inverse: `v = v′⊕1`, `h = h′⊕v`, so `φ` is a bijection. `π_V φ(v,h) = v⊕1` for both `h`: `T` is the swap, `Y_t = Y₀ ⊕ (t mod 2)` for every preparation, so (AH-μ_u) holds and (C1) fails at every step. **Green.**

**K8.** `X = {0,1} × {1,…,6}`, `φ(v,h) = (v ⊕ [h ≤ 2], h)`. `φ²(v,h) = (v ⊕ 2[h ≤ 2], h) = (v,h)`: an involution. Under `μ_u` the visible value flips with probability `2/6`: `T = [[2/3,1/3],[1/3,2/3]]`. `Γ₂ = I` while `T² = [[5/9,4/9],[4/9,5/9]]`, so the visible process is not homogeneous Markov. The next visible value depends on `h`: (C1) holds. **Green.**

**K9.** `X = {a,a′} ∪ {b₁,…,b_M}`, `M ≥ 4`, `φ = (a b₁ … b_k)(a′ b_{k+1} … b_M)`, `1 ≤ k ≤ M−1`, blocks `{a}`, `{a′}`, `B`. `|X| = M+2`. `a → b₁ ∈ B`, `a′ → b_{k+1} ∈ B`; within `B`, `b_k → a`, `b_M → a′`, and the other `M−2` states stay in `B`. `ε₁ = 1 − (1 + 1 + (M−2))/(M+2) = 2/(M+2)`. Modal block map `a ↦ B`, `a′ ↦ B`, `B ↦ B` (`M−2 ≥ 2 > 1`): not injective. **Green.**

**CK-1 outcome.** K1–K9 green. CK-2 opens.

***

## 2. CK-2: statements (a) and (b); H1 and H2

### Two lemmas used below

**Lemma A (pathwise return).** For every preparation `μ` of a finite bijection, `Y_{t+R_μ} = Y_t` for all `t` on every path, so the law of `(Y_t)` is `R_μ`-periodic in `t` and `W_{t+R_μ} = W_t`. *Proof.* `x₀ ∈ supp μ` gives `φ^t x₀ ∈ S_μ`, and `P∘φ^{R_μ} = P` on `S_μ`. ∎ (Finiteness enters only here: it makes `R_μ` finite.)

**Lemma B (rectangular stochastic inverse).** Let `A` be a row-stochastic `m × n` matrix and `B` a row-stochastic `n × m` matrix with `AB = I_m`. Then `m ≤ n`, and if `m = n`, `A` is a permutation matrix. *Proof.* For `i ≠ j`, `0 = Σ_k A_{ik} B_{kj}` with nonnegative terms, so `A_{ik} > 0` forces `B_{kj} = 0` for all `j ≠ i`, i.e. row `k` of `B` is `e_i`. The supports `σ_i = {k : A_{ik} > 0}` are nonempty (row sums 1) and pairwise disjoint (a row of `B` cannot equal two distinct `e_i`). Hence `m ≤ n`; if `m = n`, each `σ_i` is a singleton and the singletons are distinct, so `A` is a permutation matrix. ∎ For `m = n` this is S4 (`isPermMatrix_of_stochastic_inverse`, kernel); the rectangular form is proved here on paper by the same argument.

### (a) H1

**(a1)** — **cited**; all times. `φ` bijective on finite `X`, `P∘φ = ψ∘P` ⇒ `ψ` bijective on `Y`, every `y` `ψ`-periodic. Sources: S14 (A1-DS §3.3, paper proof in an independently reviewed audit record: bijectivity of the factor under two-sided compatibility); S11 (kernel: for finite `X`, an invariant `ker P` is contained in `∼_∞` by `itiRelInf_greatest_congruence` and contains it at `k = 0`; `itiRelInf_symm_evolve` gives the backward compatibility, using finiteness; `quotPerm` is a permutation of `X/∼_∞`). The paper steps outside the kernel are elementary: `ψ∘P = P∘φ` is surjective, so `ψ` is a surjection of the finite set `Y`, hence a permutation, and a permutation of a finite set has every point periodic. Not re-derived beyond this.
- *Remark (scope of finiteness).* The last step uses only that `Y` is finite and `φ` is surjective; finiteness of `X` is not used. With `Y` finite, forward compatibility alone gives a bijective `ψ` for any surjective `φ` on any `X`, and S14's converse then gives the inverse compatibility. — **proved** (elementary). This sharpens the plan's wording of R1 (§7, D1).
- *Converse* (does every bijection `ψ` of `Y` arise from some `(φ, P)`?) — **proved**: `X = Y × H` for any finite `H`, `φ = ψ × id_H`, `P = π_Y`. With `H` a singleton this is `X = Y`, `P = id`.

**(a2)** — **proved**; all times, and sharply on the horizon `{0,…,R_μ}`. *Statement.* `φ` bijective on finite `X`, `μ` invariant, (AH-μ) on `{0,…,R_μ}` ⇒ `K` restricted to `V = W₀` is a permutation and `ker P` restricted to `supp μ` is `φ`-invariant. Conversely, if `ker P` restricted to `supp μ` is `φ`-invariant, (AH-μ) holds on all times with a permutation kernel on `V`.
- *Proof (⇒).* Invariance makes the process stationary: `W_t = V` for all `t`, and `K(y,·)` for `y ∈ V` is supported on `V`, so `K|_V` is a stochastic `V × V` matrix. Chapman–Kolmogorov on `{0,…,R_μ}` gives `Pr(Y_{R_μ} = · | Y₀ = y) = δ_y K^{R_μ}`; Lemma A gives `δ_y`. So `K|_V · K|_V^{R_μ−1} = I_V` and S4 makes `K|_V` a permutation `σ`. Every `x ∈ supp μ` has positive mass, so `Pφx = σ(Px)` for all such `x`. ∎
- *Proof (⇐).* `Y_{t+1} = σ(Y_t)` on every path, with `σ` defined on `P(supp μ)`; it is surjective there because `φ(supp μ) = supp μ`, hence a permutation. ∎
- *Sharpness of the horizon.* The rotation witness of (a3) has (AH-μ_u) on `{0,…,R−1}` with a non-permutation kernel, for every `R ≥ 2`. So under an invariant preparation the obstruction appears exactly at the visible return time.
- Under invariant `μ`, stationarity makes every Markov kernel time-independent, so (AM-μ) and (AH-μ) coincide on every horizon.

**(a2′)** — **proved**; invariance can be dropped, for product and for correlated preparations alike; all times (the horizon `{0,…,2R_μ−1}` suffices). *Statement.* For a bijection `φ` of finite `X` and **any** preparation `μ`:
1. (AM-μ) on `{0,…,2R_μ−1}` ⇒ for each `t`, the step `W_t → W_{t+1}` is a deterministic bijection `σ_t`, with `σ_{t+R_μ} = σ_t`; equivalently, for every `t` and `x, x′ ∈ φ^t(supp μ)`, `Px = Px′` ⇒ `Pφx = Pφx′` (slice invariance). Conversely slice invariance gives (AM-μ) on all times.
2. (AH-μ) on `{0,…,2R_μ−1}` ⇔ `ker P` restricted to `S_μ` is `φ`-invariant ⇔ (AD-μ); the visible rule is then a permutation of `P(S_μ)`.
- *Proof of 1 (⇒).* Let `K_t` be the step-`t` kernel with rows `W_t` and columns `W_{t+1}` (rows at visited values are determined by the law, so `K_t` is row-stochastic). For each `t ∈ {0,…,R_μ−1}`, Chapman–Kolmogorov on `{t,…,t+R_μ}` and Lemma A give `K_t · (K_{t+1} ⋯ K_{t+R_μ−1}) = I_{W_t}`, the second factor a stochastic `W_{t+1} × W_{t+R_μ}` matrix with `W_{t+R_μ} = W_t`. Lemma B gives `|W_t| ≤ |W_{t+1}|` for `t = 0,…,R_μ−1`; with `W_{R_μ} = W₀` all are equal, and Lemma B makes each `K_t` a bijection `σ_t`. The time-`t` microstate law gives positive mass to every point of `φ^t(supp μ)`, so `Pφx = σ_t(Px)` there. Periodicity of the law (Lemma A) extends this to all `t`. ∎ (⇐) `Y_{t+1} = σ_t(Y_t)` pathwise is Markov. ∎
- *Proof of 2.* (⇒) With one kernel `K`, every value of `W = ∪_t W_t` is visited at some `t ≤ R_μ − 1` (Lemma A). For such `y`, Chapman–Kolmogorov on `{t,…,t+R_μ}` gives `δ_y K^{R_μ} = δ_y`; `K|_W` is a stochastic `W × W` matrix with `K|_W^{R_μ} = I_W`, so S4 makes it a permutation `σ`, and `Pφx = σ(Px)` on every `φ^t(supp μ)`, i.e. on `S_μ`. (⇐) As in (a2). ∎
- K6 shows that in part 1 the rules `σ_t` can differ with `t` while `ker P` restricted to `S_μ` is not invariant; this cannot happen under invariant `μ`.
- *Relation to S5 and S18.* For product preparations S5 and S18 give P-indivisibility of the rooted family on the return horizon whenever some rooted map is not a permutation. The statement here concerns the Markov property of the visible process, covers correlated preparations and time-inhomogeneous chains, and uses only Lemma A with S4 or Lemma B. R3 anticipated the product case; the correlated case and the inhomogeneous case were not readable in advance.

**(a3)** — per hypothesis of (a2); each item **proved**.
- *Bijectivity.* Under an invariant `μ`, no witness exists: `μ(f^n X) ≥ μ(f^{−n}(f^n X)) = 1` for all `n`, so `supp μ` lies in the eventual image `∩_n f^n X`, on which `f` is a bijection, and (a2) applies to that restriction. Without invariance, K3 under `μ_u` is a witness for (a2′): `Y₀` is uniform on `{0,1,2}` and `Y_t = 0` for `t ≥ 1`, a homogeneous Markov chain with kernel `K(y,·) = δ₀`, not a permutation on the visited values.
- *Finiteness.* `X = {0,1}^ℤ`, `φ` the left shift (a bijection), `μ` the uniform Bernoulli product measure (shift-invariant: cylinder probabilities depend only on the number of fixed coordinates), `P(x) = x₀` onto the finite `Y = {0,1}`. `Y_t = x_t` are i.i.d. uniform, so (AH-μ) holds on all times with `K = [[½,½],[½,½]]`, not a permutation. Lemma A is what fails: there is no return time. S16 is not used.
- *Invariance or product form of `μ`.* No witness exists: (a2′).
- *All-time horizon.* Under an invariant preparation: the rotation witness. `X = {0,1}^k`, `k ≥ 2`, `φ(x₀,…,x_{k−1}) = (x₁,…,x_{k−1},x₀)`, `P(x) = x₀`, `μ_u` (invariant). `Y_t = x_{t mod k}`; `x₀,…,x_{k−1}` are i.i.d. uniform under `μ_u`, so `(Y₀,…,Y_{k−1})` is i.i.d. uniform: (AH-μ_u) on `{0,…,k−1}` with `K = [[½,½],[½,½]]`. `R = k` (the least `n` with `x_{n mod k} = x₀` for all `x`). At `t = k`, `Y_k = Y₀` breaks the Markov property, as (a2) requires. Under a non-invariant product preparation: K5.

**(a4)** — **proved** for the class: finite `X`, bijective `φ`, one fixed `P`, any `μ`, exact visible laws. *Definition.* The visible law shows *apparent irreversibility on the window* `{0,…,K_h}` if some one-step conditional law `Pr(Y_{t+1} = · | Y_t = y)`, `t < K_h`, `y ∈ W_t`, is not a point mass, or the induced map `W_t → W_{t+1}` is not injective. *Routes* (disjoint, as properties of the visible law on the window):
1. *Hidden-state dependence inside the window*: a (C4)-type gap at some order `k < K_h`. Examples: K4 (order 1), K8 (order 1).
2. *Hidden-state dependence beyond the window only*: Markov on the window, not on all times. Examples: the rotation witness with `K_h ≤ R−1`; K5.
- *Completeness.* If neither route holds, the process is Markov on all times, and (a2′) part 1 makes every step a deterministic bijection, so there is no apparent irreversibility. Hence every apparent irreversibility of an exact visible law of a finite bijection carries a (C4)-type gap at some order, inside the window (route 1) or beyond it (route 2); by (a2′) and (d2) the order is at most `2R_μ − 2`, and under invariant `μ` at most `R_μ − 1` ((c4)).
- *Mapping to H1's third sentence.* "Hidden-state dependence" covers routes 1 and 2 when read at all orders, including orders beyond any accessible window. "Approximation" is a choice of description (a Markov model that differs from the law), applied to a law in route 1 or 2; it is not a third route for exact laws. "Stochastic coarse-graining" has no counterpart for a fixed deterministic `P`: a stochastic observation map, a non-bijective `f` (K3) or an infinite `X` (the shift) lie outside the class. With these readings the sentence is complete for the class; it receives no hypothesis verdict (plan §0.1).

### (b) H2

**(b1)** — **cited** for bijective `φ` (the H2 class); all times. (⇐) `ker P` `φ`-invariant ⇒ (AD); (⇒) (AD) ⇒ `ker P` invariant: S14, each direction separately. Uniqueness of `ψ`: `P` is surjective, so `ψ` is fixed on all of `Y` by `ψ(Px) = Pφx`. For a non-injective `f` the two one-line arguments of S14 use no injectivity — **proved** (elementary), K3 being an instance.
- *Relation to S11* — **cited** (kernel) with one elementary step: for `φ` a bijection of finite `X`, `ker P` invariant ⇔ `ker P = ∼_∞`. (⇒) `∼_∞ ⊆ ker P` (`k = 0`), and an invariant `ker P` is invisible to `P` and respected by `φ`, so `ker P ⊆ ∼_∞` (`itiRelInf_greatest_congruence`). (⇐) `∼_∞` is respected by `φ` (`itiRelInf_evolve`).

**(b2)** — all times.
- *Deterministic `f`* — **cited** (reduces to (b1), S14). The point-mass kernel `δ_{f(x)}` gives `Σ_{x′∈B} δ_{f(x)}(x′) = [f(x) ∈ B]`, constant on each block exactly when `P∘f` is constant on blocks, i.e. when `ker P` is invariant.
- *General stochastic kernel `Q` on `X`* (outside the substratum class) — **proved** here; the Kemeny–Snell citation (*Finite Markov Chains*, §6.3) is `unchecked` and supports nothing. Strong lumpability: `Q(x, P⁻¹B) = K̂(Px, B)` for all `x` and blocks `B`. (⇐) For every initial law, `Pr(Y_{t+1} = B | X_{≤t}) = Q(X_t, P⁻¹B) = K̂(Y_t, B)`; since `Y_{≤t}` is a function of `X_{≤t}`, the tower property gives `Pr(Y_{t+1} = B | Y_{≤t}) = K̂(Y_t, B)`: (AS) with kernel `K̂`. (⇒) (AS) with kernel `K̂` applied to the initial law `δ_x` gives `Q(x, P⁻¹B) = Pr(Y₁ = B | Y₀ = Px) = K̂(Px, B)` for every `x`. The quantifier over all initial laws, through the point masses, is what (⇒) uses.

**(b3)** — **proved**; all times. For `φ` bijective and `μ` invariant, (AH-μ) (weak lumpability for that `μ`) holds iff `ker P` restricted to `supp μ` is invariant ((a2)); strong lumpability is invariance on all of `X` ((b2)). They coincide whenever `supp μ = X` (for example `μ_u`) and differ otherwise. Witness: `X = {p, c₀, c₁, c₂}`, `φ(p) = p`, `φ = (c₀ c₁ c₂)` on the rest, blocks `{p, c₀}`, `{c₁, c₂}`, `μ = δ_p` (invariant): the visible process is constant, so (AH-μ) holds, but `φp = p` and `φc₀ = c₁` lie in different blocks. On a finite horizon even full support does not give coincidence: the rotation witness has (AH-μ_u) on `{0,…,R−1}` without invariance. The Kemeny–Snell §6.4 citation is `unchecked` and not used.

**(b4)** — **proved**; all times. For non-invariant `μ`, the class in which (AM-μ) holds on all times is exactly the slice-invariant class of (a2′) part 1. Within it, `ker P` fails to be invariant in two ways: invariance fails outside `S_μ`, or slice invariance holds at each `t` while the rules `σ_t` differ with `t`, so that `ker P` restricted to `S_μ` is not invariant and (AH-μ) fails. K6 is an instance of the second kind (`S_μ = X`).

### Verdicts

Controls used: K1 and K7 (H2 ⇐), K2 and K4 (H2 ⇒), K3 (bijectivity), K6 (b4); all green at CK-1.

- **H1 (recorded form, second clause = H1's first two sentences): holds as stated.** (a1), cited. This was disclosed in advance as R1 and is not a finding. The class of H1 is finite `X`; the remark under (a1) shows the conclusion needs only finite `Y`.
- **H2 (advisor wording): holds as stated**, with "standard lumpability" read as strong lumpability (plan §0.1): deterministic form (b1), cited; stochastic form (b2), cited for deterministic `f` and proved for general kernels. Under one preparation (weak reading), exact autonomy is equivalent to invariance on `S_μ` only ((a2′), (b3)), not on `X`.
