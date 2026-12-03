# AUTOPROJ-1 under #1742: autonomous projected dynamics (result)

**Standing: execution of the accepted plan. Model-written, paper-only, awaiting independent result review.** The plan is `PLAN.md` in this directory, SHA-256 `d76aac7b5081c1e3e764268d79090d112511305ce0c01dc60c46b785609bb88b`, accepted as recorded in `PLAN-REVIEW.md`. Every proof marked `proved` below is a paper proof in this record and has not yet been independently reviewed; no statement here is established until that review. Nothing here changes Main, the posit ledger or the status of reversibility (A5, Lemma 3).

## 0. Execution record

- **Base.** Plan base `D` = `0907679d79ab0dea95e8c17fb87e4632b206ce94`; execution branch starts at the plan-acceptance commit `5ebe9b75f0173e57ba2f1ba87044b86741ac3799`. `papers/Main.md`, `verification/lean-mathlib/` and `verification/audits/` are unchanged between `D` and that commit, so every `Main:n` and every S-row of the plan reads the same at both.
- **Notation.** As in plan §1. In addition: for a preparation `μ`, `S_μ = ∪_{t≥0} φ^t(supp μ)` (finite and `φ`-invariant); `W_t` is the set of visible values of positive probability at time `t`; `R_μ` is the least `n ≥ 1` with `P∘φ^n = P` on `S_μ` (the visible return time; `R_μ` divides the order of `φ` on `S_μ` or is smaller, and is finite). Pathwise, `Y_{t+R_μ} = Y_t` for every initial state in `supp μ`. "Markov at step `t`" means `Y_{t+1}` is conditionally independent of `Y_{<t}` given `Y_t`, equivalently `M_t = 0`.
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
