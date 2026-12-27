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

**Lemma A (pathwise return).** For every preparation `μ` of a finite bijection, `Y_{t+R_μ} = Y_t` for all `t` on every path, so the law of `(Y_t)` is `R_μ`-periodic in `t` and `W_{t+R_μ} = W_t`. *Proof.* `x₀ ∈ supp μ` gives `φ^t x₀ ∈ S_μ`, and `P∘φ^{R_μ} = P` on `S_μ`. ∎ (Finiteness of `X` enters through `R_μ` and the finiteness of the `W_t`.)

**Lemma B (rectangular stochastic inverse).** Let `A` be a row-stochastic `m × n` matrix and `B` a row-stochastic `n × m` matrix with `AB = I_m`. Then `m ≤ n`, and if `m = n`, `A` is a permutation matrix. *Proof.* For `i ≠ j`, `0 = Σ_k A_{ik} B_{kj}` with nonnegative terms, so `A_{ik} > 0` forces `B_{kj} = 0` for all `j ≠ i`, i.e. row `k` of `B` is `e_i`. The supports `σ_i = {k : A_{ik} > 0}` are nonempty (row sums 1) and pairwise disjoint (a row of `B` cannot equal two distinct `e_i`). Hence `m ≤ n`; if `m = n`, each `σ_i` is a singleton and the singletons are distinct, so `A` is a permutation matrix. ∎ For `m = n` this is S4 (`isPermMatrix_of_stochastic_inverse`, kernel); the rectangular form is proved here on paper by the same argument.

### (a) H1

**(a1)** — **cited**; all times. `φ` bijective on finite `X`, `P∘φ = ψ∘P` ⇒ `ψ` bijective on `Y`, every `y` `ψ`-periodic. Sources: S14 (A1-DS §3.3, paper proof in an independently reviewed audit record: bijectivity of the factor under two-sided compatibility); S11 (kernel: for finite `X`, an invariant `ker P` is contained in `∼_∞` by `itiRelInf_greatest_congruence` and contains it at `k = 0`; `itiRelInf_symm_evolve` gives the backward compatibility, using finiteness; `quotPerm` is a permutation of `X/∼_∞`). The paper steps outside the kernel are elementary: `ψ∘P = P∘φ` is surjective, so `ψ` is a surjection of the finite set `Y`, hence a permutation, and a permutation of a finite set has every point periodic. Not re-derived beyond this.
- *Remark (scope of finiteness).* The last step uses only that `Y` is finite and `φ` is surjective; finiteness of `X` is not used. With `Y` finite, forward compatibility alone makes `ψ` a bijection for any surjective `φ` on any `X`; when `φ` is a bijection, S14's converse then gives the inverse compatibility. — **proved** (elementary). This sharpens the plan's wording of R1 (§7, D1).
- *Converse* (does every bijection `ψ` of `Y` arise from some `(φ, P)`?) — **proved**: `X = Y × H` for any finite `H`, `φ = ψ × id_H`, `P = π_Y`. With `H` a singleton this is `X = Y`, `P = id`.

**(a2)** — **proved**; all times, and sharply on the horizon `{0,…,R_μ}`. *Statement.* `φ` bijective on finite `X`, `μ` invariant, (AH-μ) on `{0,…,R_μ}` ⇒ `K` restricted to `V = W₀` is a permutation and `ker P` restricted to `supp μ` is `φ`-invariant. Conversely, if `ker P` restricted to `supp μ` is `φ`-invariant, (AH-μ) holds on all times with a permutation kernel on `V`.
- *Proof (⇒).* Invariance makes the process stationary: `W_t = V` for all `t`, and `K(y,·)` for `y ∈ V` is supported on `V`, so `K|_V` is a stochastic `V × V` matrix. Chapman–Kolmogorov on `{0,…,R_μ}` gives `Pr(Y_{R_μ} = · | Y₀ = y) = δ_y K^{R_μ}`; Lemma A gives `δ_y`. So `K|_V · K|_V^{R_μ−1} = I_V` and S4 makes `K|_V` a permutation `σ`. Every `x ∈ supp μ` has positive mass, so `Pφx = σ(Px)` for all such `x`. ∎
- *Proof (⇐).* `Y_{t+1} = σ(Y_t)` on every path, with `σ` defined on `P(supp μ)`; it is surjective there because `φ(supp μ) = supp μ`, hence a permutation. ∎
- *Sharpness of the horizon.* The rotation witness of (a3) has (AH-μ_u) on `{0,…,R−1}` with a non-permutation kernel, for every `R ≥ 2`. So under an invariant preparation the obstruction appears exactly at the visible return time.
- Under invariant `μ`, stationarity makes every Markov kernel time-independent, so (AM-μ) and (AH-μ) coincide on every horizon.

**(a2′)** — **proved**; invariance can be dropped, for product and for correlated preparations alike; all times (the horizon `{0,…,2R_μ−1}` suffices). *Statement.* For a bijection `φ` of finite `X` and **any** preparation `μ`:
1. (AM-μ) on `{0,…,2R_μ−1}` ⇒ for each `t`, the step `W_t → W_{t+1}` is a deterministic bijection `σ_t`, with `σ_{t+R_μ} = σ_t`; equivalently, for every `t` and `x, x′ ∈ φ^t(supp μ)`, `Px = Px′` ⇒ `Pφx = Pφx′` (slice invariance). Conversely slice invariance gives (AM-μ) on all times. (Each `σ_t` is onto `W_{t+1}`, and since `W_{t+R_μ} = W_t` these surjections between finite sets are bijections.)
2. (AH-μ) on `{0,…,2R_μ−1}` ⇔ `ker P` restricted to `S_μ` is `φ`-invariant ⇔ (AD-μ); the visible rule is then a permutation of `P(S_μ)`.
- *Proof of 1 (⇒).* Let `K_t` be the step-`t` kernel with rows `W_t` and columns `W_{t+1}` (rows at visited values are determined by the law, so `K_t` is row-stochastic). For each `t ∈ {0,…,R_μ−1}`, Chapman–Kolmogorov on `{t,…,t+R_μ}` and Lemma A give `K_t · (K_{t+1} ⋯ K_{t+R_μ−1}) = I_{W_t}`, the second factor a stochastic `W_{t+1} × W_{t+R_μ}` matrix with `W_{t+R_μ} = W_t`. Lemma B gives `|W_t| ≤ |W_{t+1}|` for `t = 0,…,R_μ−1`; with `W_{R_μ} = W₀` all are equal, and Lemma B makes each `K_t` a bijection `σ_t`. The time-`t` microstate law gives positive mass to every point of `φ^t(supp μ)`, so `Pφx = σ_t(Px)` there. Periodicity of the law (Lemma A) extends this to all `t`. ∎ (⇐) `Y_{t+1} = σ_t(Y_t)` pathwise is Markov. ∎
- *Proof of 2.* (⇒) With one kernel `K`, every value of `W = ∪_t W_t` is visited at some `t ≤ R_μ − 1` (Lemma A). For such `y`, Chapman–Kolmogorov on `{t,…,t+R_μ}` gives `δ_y K^{R_μ} = δ_y`; `K|_W` is a stochastic `W × W` matrix with `K|_W^{R_μ} = I_W`, so S4 makes it a permutation `σ`, and `Pφx = σ(Px)` on every `φ^t(supp μ)`, i.e. on `S_μ`. (⇐) As in (a2). ∎
- *Sharpness of the horizon* — **proved**. For every `R ≥ 2` there is a finite bijection and a (non-invariant) preparation with `R_μ = R` whose visible process is homogeneous Markov on `{0,…,2R−2}` with a non-permutation kernel. Take two disjoint `φ`-cycles of length `R`, `x₀ → … → x_{R−1} → x₀` and `x′₀ → … → x′_{R−1} → x′₀`, with `P(x_i) = P(x′_i) = u_i` for `i ≤ R−2` (distinct values), `P(x_{R−1}) = b`, `P(x′_{R−1}) = c`, and `μ` uniform on `{x₀, x′₀}`. The two paths read `u₀ … u_{R−2}` and then `b` or `c`, then repeat. Up to time `2R−2` the only random step is `u_{R−2} → {b, c}` at step `R−2`, where both histories coincide, so the process is homogeneous Markov there with `K(u_{R−2}, ·) = ½δ_b + ½δ_c`. At step `2R−2` the next value is fixed by the earlier choice, so the Markov property fails on `{0,…,2R−1}`. Hence `2R_μ − 1` is the least horizon that suffices for all preparations, against `R_μ` for invariant ones ((a2)).
- K6 shows that in part 1 the rules `σ_t` can differ with `t` while `ker P` restricted to `S_μ` is not invariant; this cannot happen under invariant `μ`.
- *Relation to S5 and S18.* For product preparations S5 and S18 give P-indivisibility of the rooted family on the return horizon whenever some rooted map is not a permutation. The statement here concerns the Markov property of the visible process, covers correlated preparations and time-inhomogeneous chains, and uses only Lemma A with S4 or Lemma B. R3 anticipated the product case; the correlated case and the inhomogeneous case were not readable in advance.

**(a3)** — per hypothesis of (a2); each item **proved**.
- *Bijectivity.* Under an invariant `μ`, no witness exists: `μ(f^n X) ≥ μ(f^{−n}(f^n X)) = 1` for all `n`, so `supp μ` lies in the eventual image `∩_n f^n X`, on which `f` is a bijection, and (a2) applies to that restriction; on the eventual image `P` need not be surjective onto `Y`, and the proof of (a2) does not use surjectivity. Without invariance, K3 under `μ_u` is a witness for (a2′): `Y₀` is uniform on `{0,1,2}` and `Y_t = 0` for `t ≥ 1`, a homogeneous Markov chain with kernel `K(y,·) = δ₀`, not a permutation on the visited values.
- *Finiteness.* `X = {0,1}^ℤ`, `φ` the left shift (a bijection), `μ` the uniform Bernoulli product measure (shift-invariant: cylinder probabilities depend only on the number of fixed coordinates), `P(x) = x₀` onto the finite `Y = {0,1}`. `Y_t = x_t` are i.i.d. uniform, so (AH-μ) holds on all times with `K = [[½,½],[½,½]]`, not a permutation. Lemma A is what fails: there is no return time. S16 is not used.
- *Invariance or product form of `μ`.* No witness exists: (a2′).
- *All-time horizon.* Under an invariant preparation: the rotation witness. `X = {0,1}^k`, `k ≥ 2`, `φ(x₀,…,x_{k−1}) = (x₁,…,x_{k−1},x₀)`, `P(x) = x₀`, `μ_u` (invariant). `Y_t = x_{t mod k}`; `x₀,…,x_{k−1}` are i.i.d. uniform under `μ_u`, so `(Y₀,…,Y_{k−1})` is i.i.d. uniform: (AH-μ_u) on `{0,…,k−1}` with `K = [[½,½],[½,½]]`. `R = k` (the least `n` with `x_{n mod k} = x₀` for all `x`). At `t = k`, `Y_k = Y₀` breaks the Markov property, as (a2) requires. Under a non-invariant product preparation: K5.

**(a4)** — **proved** for the class: finite `X`, bijective `φ`, one fixed `P`, any `μ`, exact visible laws. *Definition.* The visible law shows *apparent irreversibility on the window* `{0,…,K_h}` if some one-step conditional law `Pr(Y_{t+1} = · | Y_t = y)`, `t < K_h`, `y ∈ W_t`, is not a point mass, or the induced map `W_t → W_{t+1}` is not injective. *Routes* (disjoint, as properties of the visible law on the window):
1. *Hidden-state dependence inside the window*: a (C4)-type gap at some order `k < K_h`. Examples: K4 (order 1), K8 (order 1).
2. *Hidden-state dependence beyond the window only*: Markov on the window, not on all times. Examples: the rotation witness with `K_h ≤ R−1`; K5.
- *Completeness.* If neither route holds, the process is Markov on all times, and (a2′) part 1 makes every step a deterministic bijection, so there is no apparent irreversibility. Hence every apparent irreversibility of an exact visible law of a finite bijection carries a (C4)-type gap at some order, inside the window (route 1) or beyond it (route 2); by (a2′) and (d2) the order is at most `2R_μ − 2`, and under invariant `μ` at most `R_μ − 1` ((c4)).
- *Mapping to H1's third sentence.* "Hidden-state dependence" covers routes 1 and 2 when read at all orders, including orders beyond any accessible window. "Approximation" is a choice of description (a Markov model that differs from the law), applied to a law in route 1 or 2; it is not a third route for exact laws. "Stochastic coarse-graining" has no counterpart for a fixed deterministic `P`: a stochastic observation map, a non-bijective `f` (K3) or an infinite `X` (the shift) lie outside the class. Completeness is proved for routes 1–2; the mapping to H1's wording is a stated reading. The sentence receives no hypothesis verdict (plan §0.1).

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

***

## 3. CK-3: statements (c) and (d)

Throughout (c), for a block `A` with `μ(A) > 0`, `q_A(B) = μ(A ∩ f⁻¹B)/μ(A)`, `d_A = 1 − max_B q_A(B)`, and `ν = P_*μ`. Added measure, for (c3): `ε_perm(μ) = 1 − max_σ Σ_A μ(A ∩ f⁻¹σ(A))`, `σ` ranging over permutations of `Y`: the one-step error of the best bijective block rule. This measure is added at execution: plan §1 defines none for "near-bijective". `ε₁ ≤ ε_perm` always.

### (c) Approximate autonomy

**(c1)** — **proved**; one step, any `μ`.
- `ε₁ ≤ η`: `Σ_B q² ≤ max q · Σ_B q = max q` per block. Equality iff in every block the nonzero `q_A(B)` are equal.
- `η ≤ 2ε₁`: `Σ_B q² ≥ (max q)²`, so `1 − Σ q² ≤ (1 − max q)(1 + max q) ≤ 2(1 − max q)`. For `ε₁ > 0` the inequality is strict, and the constant 2 is asymptotically sharp: K9 has `η = (M/(M+2))(1 − (2 + (M−2)²)/M²) = (4M−6)/(M(M+2))`, so `η/ε₁ = 2 − 3/M → 2`.
- Maximum-row defect `d_max = max_{A: μ(A)>0} d_A`: `ε₁ = Σ_A ν(A) d_A`, so `ε₁ ≤ d_max ≤ ε₁ / min_{A: μ(A)>0} ν(A)`.
- Controls: K2 and K4 attain `ε₁ = η` (uniform nonzero entries); K9 the ratio above.

**(c2)** — what S2, S3 and S6 deliver; **proved** where marked, **cited** otherwise.
- *S2* (cited, paper proof): on a product partition under `μ_u`, `T` is doubly stochastic, so `ε₁ = 0` ⇔ every row is a point mass ⇔ `T` is a permutation. Hence `ε₁ > 0` ⇒ P-indivisible on `{0,…,N}`, `N` the order of `φ`.
- *S3's argument, generalized* — **proved**; horizon `R_μ`. For any partition and invariant `μ`, let `K = Γ₁` on `V` (stochastic, (a2)). If `K` is not a permutation, two rows `a ≠ b` share a column `x` (S3's argument), `m = min(K(a,x), K(b,x)) > 0`, and `TV(δ_a K^n, δ_b K^n) ≤ TV(δ_a K, δ_b K) ≤ 1 − m` for all `n ≥ 1` (contraction). With `Γ_{R_μ} = I` (Lemma A), `1 = TV(δ_a, δ_b) ≤ 2 r_{R_μ} + (1 − m)`, so `r_{R_μ} ≥ m/2`. Under invariant `μ`, `ε₁ > 0` ⇔ `K` is not a permutation (a deterministic stochastic matrix preserving the full-support law `ν` on `V` is surjective, hence a permutation). Control: K2, `r₄ = ½ ≥ m/2 = ¼`.
- *Overlap from `ε₁`* — **proved** for doubly stochastic `T` (equal blocks under `μ_u`), `n = |Y| ≥ 2`. Take `a` with `d_a = d_max ≥ ε₁` and `c` its modal column: `T(a,c) = 1 − d_a ≥ 1/n` and the column sum gives `Σ_{b≠a} T(b,c) = d_a`, so some `b` has `T(b,c) ≥ d_a/(n−1)`. Then `m ≥ d_a/(n−1)` and `r_N ≥ ε₁/(2(n−1))`.
- *S6* (cited, paper proof): `M_k ≥ p₀δ²/ln 2` given a (C4) gap at order `k`. S2 and S3 deliver no lower bound on `M_t` at any fixed order; (c4) gives the order at which `ε₁ > 0` forces memory, and its size.

**(c3)** — approximate H1.
- *Equal blocks under `μ_u`* (doubly stochastic `T`) — **proved**; one step: `ε₁ ≤ ε_perm ≤ 2ε₁`. Rows with `d_a < ½` ("good") have distinct modal columns, since two entries above `½` in one column would exceed its sum 1 (this is R5). Bad rows number at most `2nε₁ − 2Σ_{good} d_a`, since each contributes at least `½` to `nε₁ = Σ_a d_a`. Let `σ` be the modal map on good rows, extended to a bijection. Then `n ε_perm ≤ Σ_{good} d_a + #bad ≤ Σ_{good} d_a + (2nε₁ − 2Σ_{good} d_a) ≤ 2nε₁`. In particular `ε₁ < 1/(2n)` makes the modal map itself a permutation.
- *Unequal blocks under `μ_u`* — **refuted** for `ε_perm` (measure added at execution, plan §1 does not define one for "near-bijective"); under the modal-map criterion of R5, K9 already gives non-injectivity. The refuted class: finite `X`, bijective `φ`, `μ = μ_u`, unequal blocks; no constant `C` gives `ε_perm ≤ C ε₁`, and `ε₁ → 0` is compatible with `ε_perm → ½`.
  - *Lemma C (realizability).* For a nonnegative integer matrix `C` on `Y × Y` with every row sum and column sum of index `A` equal to `n_A`, a bijection of `X = ⊔_A A`, `|A| = n_A`, has `|A ∩ φ⁻¹B| = C(A,B)`. *Proof.* Partition each `A` into parts `A_B` of sizes `C(A,B)` (row sums) and each `B` into parts `B^A` of sizes `C(A,B)` (column sums); join bijections `A_B → B^A`. The domains partition `X`, the codomains partition `X`. ∎ Under `μ_u`, `μ(A ∩ φ⁻¹B) = C(A,B)/|X|`, and `μ_u` is invariant.
  - *Family `T_d`, `d ≥ 1`.* Blocks: a complete binary tree of depth `d` whose level-`j` nodes (`0 ≤ j ≤ d`; leaves at `j = 0`, root at `j = d`) have size `2^j`, and a block `z` of size `2^{d+1}`. `C`: every non-root node sends all its elements to its parent; the root sends all `2^d` to `z`; `z` sends `2^d` to itself and one element to each leaf. Row sums are the sizes; column sums: leaf 1 (from `z`), level-`j` node `2·2^{j−1}`, `z`: `2^d + 2^d`. So Lemma C applies; `|X| = (d+1)2^d + 2^{d+1} = (d+3)2^d`.
  - Only row `z` is split, with modal value `2^d` (itself) and `2^d` off-modal: `ε₁ = 1/(d+3)`.
  - Any permutation uses each column once, so `Σ_A C(A,σA) ≤ Σ_B max_A C(A,B) = 2^d·1 + Σ_{j=1}^{d} 2^{d−j}·2^{j−1} + 2^d = (2 + d/2)2^d`. Hence `ε_perm ≥ 1 − (2 + d/2)/(d+3) = (d+2)/(2(d+3))`, which is `3/8` at `d = 1` and tends to `½`, while `ε₁ = 1/(d+3) → 0`. Also `η = (2/(d+3))(¾ − 2^{−d−2}) → 0`.
  - K9 has a non-injective modal map, but its best bijective rule (`B ↦ B`, `a ↔ a′` or the identity) has error `4/(M+2) = 2ε₁`; under the measure `ε_perm`, K9 does not separate unequal from equal blocks (§7, D2). The family `T_d` does.

**(c4)** — **proved**; invariant `μ`, any partition, all times. Write `h₁ = H(Y₁|Y₀)` and `h(·)` for the binary entropy.
1. `M_t ≤ H(Y_{t+1}|Y_t) = h₁` for every `t` (conditional entropy is nonnegative; stationarity).
2. If `R_μ ≥ 2`, `M_{R_μ−1} = h₁`: `Y_{R_μ} = Y₀` is a function of `Y_{≤R_μ−1}`, so `H(Y_{R_μ}|Y_{≤R_μ−1}) = 0`. Hence `max_t M_t = M_{R_μ−1} = h₁`. (If `R_μ = 1`, `Y` is constant and all three quantities vanish.)
3. `h₁ ≥ −log₂(1 − η) ≥ −log₂(1 − ε₁) ≥ ε₁ log₂ e`. Per block, Shannon entropy is at least `−log₂ Σ_B q²` (Jensen: `E_q[−log q] ≥ −log E_q[q]`); averaging with `ν` and convexity of `−log` give `−log₂ Σ_A ν(A) Σ_B q² = −log₂(1 − η)`; then (c1).
4. `h₁ ≤ h(ε₁) + ε₁ log₂(|Y| − 1)`: with `E = [Y₁ ≠ g(Y₀)]`, `g` the modal rule, `Pr(E) = ε₁`, `h₁ ≤ H(E|Y₀) + H(Y₁|E,Y₀) ≤ h(ε₁) + ε₁ log₂(|Y| − 1)`. This is Fano's inequality, proved here; the textbook citation is `unchecked` and not used.
- So under invariant `μ`: `−log₂(1 − η) ≤ max_t M_t ≤ h(ε₁) + ε₁ log₂(|Y| − 1)`, both directions with explicit constants, the maximum attained at order `R_μ − 1`.
- *At orders below `R_μ − 1`* — **refuted** (the converse "small accessible memory ⇒ small `ε₁`"): the rotation witness has `M_t = 0` for `1 ≤ t ≤ R−2`, `ε₁ = η = ½` and `M_{R−1} = 1` bit, for every `R = k ≥ 2`.
- *Non-invariant `μ`*: item 2 becomes `M_{R_μ−1} = H(Y₀ | Y_{R_μ−1})`; items 1, 3 and 4 hold with time-`t` quantities in place of `h₁` and `ε₁`.
- Controls: K8 (`R = 2`): `M₁ = h(1/3) ≈ 0.918 = h₁`; `−log₂(1 − η) = −log₂(5/9) ≈ 0.848`; Fano is an equality at `|Y| = 2`. K4 (`R = 2`): `h₁ = ½ = M₁`. K2 (`R = 4`): `h₁ = 1 = M₃`.

### (d) Dependence on hidden state

**(d1)** — **proved** (elementary), magnitude **cited** (S6). A (C4)-type gap at order `k` (two positive-probability histories with present `c` and different next-step laws) is a failure of the Markov property at step `k`, so ¬(AM-μ) on any horizon containing `k+1`; (AD-μ) and (AH-μ) each imply (AM-μ), so both fail. S6 bounds `M_k ≥ p₀δ²/ln 2`.

**(d2)** — **proved** (gap), **cited** (posteriors, S7 with its caveat). If the Markov property fails at step `t`, two positive-probability histories ending in the same `y` have different next-step laws; otherwise every history ending in `y` would have the law `Pr(Y_{t+1} = · | Y_t = y)`. So a gap exists at order `t` with `p₀` the smaller of the two history masses and `δ` their next-step distance. In every faithful deterministic realization, S7 (a), (b) give `δ ≤ TV(μ_p, μ_p′)`: the gap is carried by differing hidden posteriors. Take the hidden variable to be the full microstate (`H = X`, with `f_x = P∘φ` on block `x`); the kernel statement, which is for an arbitrary finite joint law of history, present and hidden state, then applies verbatim, with S7's unformalized step (reading a realization's time-`t` law as that joint law).

**(d3)** — **proved**; all times.
- *Non-converse.* K6: no gap at any order (one positive-probability history), (AM-μ) holds, (AH-μ) fails.
- *Invariant `μ`.* No gap at any order ⇔ (AH-μ). (⇒) (d2): no gap at any order ⇔ (AM-μ) on all times; stationarity makes it homogeneous. (⇐) (d1). By (a2) both are equivalent to invariance of `ker P` on `supp μ`. On a window shorter than `R_μ` the equivalence fails: the rotation witness has no gap on `{0,…,R−1}` and violates (AH-μ_u) at `R`.

**(d4)** — **proved**, each direction; product partition, `μ_u`, all times. "(C1) fails at a step" means, for that step, `π_V φ(v,h)` is independent of `h` on every state of positive probability; under `μ_u` every state has positive probability at every step.
- `T` permutation ⇒ (C1) fails at every step: `T(v,·) = δ_{σ(v)}` with `T(v,σv) = |{h : π_Vφ(v,h) = σv}|/|C_H| = 1`, so every `h` gives `σ(v)`; the time-`t` law is `μ_u` (invariance), so the same holds at every step.
- (C1) fails at every step ⇒ `T` permutation: at step 1, `π_Vφ(v,h) = g(v)` for all `h`, so `T(v,·) = δ_{g(v)}`; `T` is doubly stochastic, hence `g` is a bijection. S9's C1 necessity ("none anywhere ⟹ Markov") covers the further implication to the Markov property.
- `T` permutation ⇒ (AH-μ_u): `Y_{t+1} = σ(Y_t)` pathwise.
- (AH-μ_u) ⇒ `T` permutation: (a2) with `μ_u`, `supp μ_u = X` and `K = T`.
- Instances: K7 (all three hold), K8 (all three fail). R7 disclosed this item as elementary.

***

## 4. CK-4: operational coarse-graining (e) and the open question

`∼_k` denotes agreement of `P∘φ^j` for `0 ≤ j ≤ k`; `∼_∞ = ∩_k ∼_k` (`itiRelInf`).

**(e1)** — all times.
- *Deterministic* — **cited** (kernel, S11). `∼_∞` is an equivalence (`itiSetoid`), is contained in `ker P` (`k = 0`; `quotVis`), is respected by `φ` (`itiRelInf_evolve`), and contains every relation that is contained in `ker P` and respected by `φ` (`itiRelInf_greatest_congruence`). So `X/∼_∞` is the coarsest `φ`-invariant refinement of `ker P`, `φ` descends to the permutation `quotPerm`, and by (b1) any observation map refining `P` that is autonomous in the sense (AD) has its kernel inside `∼_∞`.
- *Stabilization* — **proved** (elementary). If `∼_k = ∼_{k+1}` then `∼_{k+1} = ∼_{k+2}`, since `s ∼_{j+1} t ⇔ Ps = Pt ∧ φs ∼_j φt`. The class count rises strictly until it stabilizes, from `|Y|` and at most `|X|`, so `∼_∞ = ∼_{K*}` with `K* ≤ |X| − |Y|`.
- *Relation to `T(P)` (S10)* — **proved** (paper, from S10 and S11). Let `L` be the visible law of `(φ, P, μ)` on a horizon `K`, and `q_R` the canonical morphism of S10. At stage `t`, `q_R(x_t)` records the visible tail of `x_t`, which determines the `∼_{K−t}` class of `x_t` and is determined by it. For `K − t ≥ K* + 1`, therefore, `q_R` restricted to `φ^t(supp μ)` induces a bijection between the `∼_∞` classes meeting `φ^t(supp μ)` and the stage-`t` states of `T(P)`, and `q_R ∘ φ = σ ∘ q_R` matches `quotPerm` with the shift. At later stages `T(P)` is coarser (its tails are truncated by the horizon). The differences: `X/∼_∞` does not depend on `μ` or `K` and carries a permutation without a ledger; `T(P)` is supported on the reachable part, staged, bijective only with the ledger adjoined, and is defined for any finite-horizon law, with no substratum.

**(e2)** — **proved**; all times. Let `n_y` be the number of `∼_∞` classes in block `y` (or, relative to `μ`, those meeting `φ^t(supp μ)`).
- *Minimality.* Any (AD)-autonomous refinement of `P` has at least `n_y` classes in block `y` ((e1)), so `log₂ n_y` bits of hidden label per block are necessary and, by `X/∼_∞`, sufficient for exact deterministic autonomy.
- *Memory bound.* In `X/∼_∞` the next visible value is a function of the present value and the class index `H_t` within the block, so `Y_{<t} → H_t → Y_{t+1}` given `Y_t` and `M_t ≤ I(Y_{<t}; H_t | Y_t) ≤ H(H_t | Y_t) ≤ Σ_y Pr(Y_t = y) log₂ n_y(t) ≤ log₂ max_y n_y`. This is S7 (c)'s data-processing step with the class count in place of `|C_H|`.
- *The bound is one-directional and can be far from tight.* The rotation witness has `n_y = 2^{k−1}` (all itineraries differ), so exact autonomy costs `k − 1` bits per block, while `max_t M_t = 1` bit ((c4)). Under invariant `μ`, `max_t M_t = h₁ ≤ log₂ |Y|` whatever the hidden size.
- *Comparison with S10's ledger.* For `K − t ≥ K* + 1` the stage-`t` states of `T(P)` with visible value `y` number `n_y(t)`; the ledger adjoined for bijectivity adds the emitted prefix. On all times with a finite bijection the ledger is unnecessary, because itineraries are periodic and `quotPerm` is already a permutation.

**(e3)** — **proved**; coarsening the visible description by `Q : Y → Z`.
- *(AD).* With `P∘f = ψ∘P` and `P` surjective, `Q∘P` is (AD) ⇔ `ker Q` is `ψ`-invariant. (⇐) `QPx = QPy` ⇒ `QψPx = QψPy` ⇒ `QPfx = QPfy`. (⇒) For `Qy = Qy′` pick `x, x′` with `Px = y`, `Px′ = y′`; invariance of `ker QP` gives `Qψy = QPfx = QPfx′ = Qψy′`. Non-descent witness: `X = Y = Z₄`, `P = id`, `ψ = φ = +1`, `Q` the blocks of K2.
- *(AS).* If `P` satisfies (AS) with kernel `K` on `Y` (a general kernel on `X`, as in (b2)), then `Q∘P` satisfies (AS) ⇔ `K` is strongly lumpable for `Q`: every law on `Y` is the image of a law on `X` (`P` is surjective), and (b2) applied to the `K`-chain on `Y` gives both directions.
- *(AH-μ) for one `μ`.* Not inherited: `P = id` on `Z₄` under `μ_u` is (AH-μ_u) with a permutation kernel, while `Q∘P` (the K2 blocks) has `M₁ = 1` bit. Under invariant `μ` on a finite bijection, if `P` is (AH-μ) with permutation `σ` on `V`, then `Q∘P` is (AH-μ) ⇔ `ker Q` restricted to `V` is `σ`-invariant ((a2) applied to `Q∘P`).
- *Approximate measures.* `ε₁`, `η` and `M_t` are monotone in neither direction under coarsening. Increase: `Z₄`, `P = id` (`ε₁ = η = 0`, Markov) to the K2 blocks (`ε₁ = η = ½`, `M₁ = 1` bit). Decrease: K2 or K4 to a constant `Q` (all zero).
- Conversely, autonomy of `Q∘P` does not give autonomy of `P` (K2 with `Q` constant).

### Open question: precise form only

- *Setting.* Finite `X`, bijection `φ`, preparation `μ`, readout `P`, and a finite menu of observer-accessible actions `acts : A → Perm X` with the passive step one letter (the setting of `ControlledQuotient.lean`); a menu of readouts is the special case in which the actions are trivial and the choice selects the readout. For each finite action word, or adaptive protocol, `w`, let `L_w` be the record law, and `L = (L_w)_w`.
- *Well-posedness* — **proved** (elementary). The substratum `(X, μ, acts, P)` is itself a classical deterministic model reproducing every `L_w`, and its controlled quotient `X/∼_ctrl` (`ctrlRel_greatest_congruence`, kernel; the census records that this module underwrites no manuscript statement) is the coarsest quotient of `X` that carries every action and the readout. Existence of a single classical stochastic model of the joint record laws therefore never fails in this class, for one partition or for any menu, so the question as posed in the plan (non-existence of a classical model) is vacuous in this class, and the precise form below concerns model size.
- *Model classes and sizes.* `c_det(L)`: least state count of a finite deterministic model (set, initial law, action maps, readout); `c_cl(L)`: least state count of a finite classical stochastic model (stochastic action kernels and readout); `d_q(L)`: least Hilbert-space dimension of a quantum model (density operator, one channel per action, one instrument per readout).
- *The question.* For which `(φ, P, acts, μ)`, with each passive member of the menu exactly or approximately autonomous in a stated notion ((AD), (AH-μ) on a stated horizon, or `ε₁ ≤ ε`), is `d_q(L) < c_cl(L)`, or a stated separation in the scaling of `log d_q` against `log c_cl`; and is there an observer-level principle, stated in advance and not a choice of description, that selects the quantum model class whenever such a separation holds?
- *Bearing of this unit's results (context, not progress on the question).* Exact all-time autonomy of a passive member makes its description a deterministic permutation ((a1), (a2′)); stochastic member descriptions arise only on finite horizons or approximately ((a3), (a4)). Main:18 and S8 make the fixed-basis unitary representation universal for a single finite law, so representability does not separate the classes. Autonomous stochastic dynamics found here is not by itself quantum structure; no link to quantum selection is claimed.

***

## 5. Labels

Layers: *kernel* (Lean, as cited); *paper (Main)* or *paper (audit)* for cited paper proofs; *paper (here)* for proofs in this record, not yet independently reviewed; *elementary* marks a one- or two-line paper step.

| Item | Label | Horizon | Evidence layer | Controls |
|---|---|---|---|---|
| (a1) | cited | all times | S14 paper (audit, reviewed) + S11 kernel + elementary steps | K1, K3 |
| (a1) remark: finite `Y` suffices | proved | all times | paper (here), elementary | — |
| (a1) converse | proved | all times | paper (here), elementary | — |
| (a2) | proved | `{0,…,R_μ}`, hence all times; sharp | paper (here) + S4 kernel | K2, K8, rotation |
| (a2′) invariance dropped (product and correlated) | proved | `{0,…,2R_μ−1}`, hence all times; sharp | paper (here) + S4 kernel | K6, K5 |
| (a3) bijectivity | proved (none under invariant `μ`; K3 otherwise) | all times | paper (here) | K3 |
| (a3) finiteness | proved (shift witness) | all times | paper (here) | — |
| (a3) invariance / product form | proved (none exists) | all times | paper (here) | — |
| (a3) all-time horizon | proved (rotation; K5) | finite | paper (here); K5 via Main:532 | K5 |
| (a4) completeness | completeness proved for routes 1–2; the mapping to H1's wording is a stated reading | window and all times | paper (here) | K4, K5, K8 |
| (b1) | cited (bijective `φ`); proved (general `f`) | all times | S14 paper (audit); elementary | K1, K2, K3, K4, K7 |
| (b1) relation to `∼_∞` | cited | all times | S11 kernel + elementary | K1, K2 |
| (b2) deterministic `f` | cited | all times | reduces to (b1), S14 | K1, K2 |
| (b2) general kernel | proved | all times | paper (here); Kemeny–Snell `unchecked`, unused | — |
| (b3) | proved | all times; finite-horizon failure shown | paper (here) | rotation |
| (b4) | proved | all times | paper (here) | K6 |
| (c1) | proved | one step | paper (here) | K2, K4, K9 |
| (c2) | cited (S2, S6); proved (`r_{R_μ} ≥ m/2`, overlap bound) | `R_μ` | S2, S6 paper (Main); paper (here) | K2 |
| (c3) equal blocks | proved (`ε₁ ≤ ε_perm ≤ 2ε₁`) | one step | paper (here) | K2 |
| (c3) unequal blocks | refuted for `ε_perm` (measure added at execution, plan §1 does not define one for "near-bijective"; family `T_d`); under the modal-map criterion of R5, K9 already gives non-injectivity | one step | paper (here) | — (`T_d` hand-verified; `T₁` has 8 states, outside E1's range) |
| (c4) | proved (two-sided bounds; max at `R_μ − 1`); window converse refuted | all times | paper (here) | K2, K4, K8, rotation |
| (d1) | proved; magnitude cited | any horizon containing `k+1` | elementary; S6 paper (Main) | K4, K8 |
| (d2) | proved (gap); cited (posteriors) | step `t` | elementary; S7 kernel with its unformalized step + paper (Main) | K4 |
| (d3) | proved | all times; window failure shown | paper (here) | K6, rotation |
| (d4) | proved, each direction | all times | paper (here) | K7, K8 |
| (e1) | cited (deterministic); proved (stabilization, relation to `T(P)`) | all times / horizon `K` | S11 kernel; S10 paper (Main); paper (here) | K1, K2 |
| (e2) | proved | all times | paper (here); S7 (c) step | rotation, K6 |
| (e3) | proved | all times | paper (here) | K2, K4 |
| Open question | precise form; well-posedness proved | — | paper (here); `ControlledQuotient.lean` kernel | — |

No statement is `open`. Every verdict depends only on green controls (CK-1).

## 6. Plan-time readings R1–R7

Each was re-derived; none is reported as a finding.

| Reading | Re-derivation | New |
|---|---|---|
| R1 | (a1), (b1) cited from S14 and S11 with elementary steps; H1 verdict `holds as stated` as disclosed. The finiteness clause is sharpened (§7, D1) | no |
| R2 | (a2) from stationarity, Chapman–Kolmogorov, Lemma A and S4 | no |
| R3 | S8/K5 refute the stochastic conclusion on finite horizons; product case confirmed. The correlated and inhomogeneous cases ((a2′)) were listed as not readable in advance | no (for R3's content) |
| R4 | (c2) `r_N ≥ m/2` by S3's contraction and the triangle inequality | no |
| R5 | Equal blocks with all row maxima above `½`: modal map a permutation; K9: `ε₁ = 2/(M+2)`, modal map not injective. The inference "approximate H1 fails" is not established by K9 under `ε_perm` (§7, D2) | no |
| R6 | (c1) `ε₁ ≤ η ≤ 2ε₁` | no |
| R7 | (d4) elementary under `μ_u` | no |

## 7. Discrepancies with the plan (recorded; the plan is not revised)

- **D1 (R1, finiteness).** R1 says finite `X` makes forward compatibility sufficient. The argument uses only finite `Y` and surjective `φ` ((a1) remark); when `φ` is a bijection, S14's converse then gives the inverse compatibility. The H1 verdict is unaffected.
- **D2 (R5, measure of approximate H1).** R5 reads failure of approximate H1 for unequal blocks from K9's non-injective modal map. Under the error of the best bijective rule, K9 gives `ε_perm = 2ε₁`, the same constant as for equal blocks. The failure for unequal blocks is established by the family `T_d` ((c3)), not by K9.
- **D3 (proof route of (a2)).** The plan lists S20 among the routes; the proof uses S4 directly and does not need S20.

## 8. Off-`main` references (§A.42 item 8)

The references are those of plan §8, with the same classifications; this record adds none. Every source used as support (S2–S11, S14, `ControlledQuotient.lean`) is on `main` at `D`. S13, S16 and S17 are not used.

## 9. Open items

- Independent result review of this record (plan §7, CK-4).
- The open question, in the precise form of §4; no work toward it was done.
- Whether the constant 2 in `ε_perm ≤ 2ε₁` for equal blocks ((c3)) is sharp; K2 attains ratio 1.
- External citations (Kemeny–Snell §6.3, §6.4; the textbook statement of Fano's inequality) remain `unchecked`; nothing rests on them.

## 10. Checkpoints (§A.41)

| Invariant | Check |
|---|---|
| No manuscript or posit-ledger edit | `git diff --name-only D..E` lists only `PLAN.md`, `PLAN-REVIEW.md` and `RESULT.md` in this unit's directory (checked at the final commit of this record) |
| Controls green before verdicts | §1, committed before §2 |
| R-items not credited | §6 |
| Horizon stated | §5, column "Horizon" |
| External citations | §0, §9: all `unchecked`; none supports a `cited` label |
