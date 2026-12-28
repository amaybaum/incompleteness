# Second check of K1's new material on D4

Re-derived by hand; one symbolic run (`p1.py`).

| Item | Verdict |
|---|---|
| Repaired one-cone proof | **CORRECT**; the added hypothesis must be worded more strongly |
| Two separate worlds | **CORRECT** |
| Lemma on two Lorentz metrics | **CORRECT**, with one condition made explicit |
| R² counterexample | **CORRECT for one family only; it doesn't refute "one K for all settled boundaries"** |

## 1. The proof
- *Flow term.* For one scalar kind, h = ½π² + ½γφ′² and p = πφ′. A shift by η changes h by (ηh)′ + η′h − ½ηγ′φ′². So the energy flow is there, and all the rest uses point values only. The other brackets give no derivative of matter, by U.
- *Wording.* K1's sentence "total energy is the only scalar condition" isn't enough. What must be excluded is a **vector** condition on ∂h_a. The exact need is stated below.

## 2. Two worlds
With Δ = γ₁ − γ₂ ≠ 0, preservation gives ∂_i(Δ^{ij}ξ_j h₁) + … ≈ 0 for all ξ. The part with ∂ξ forces h₁ ≈ 0, so h₂ ≈ 0. Then both momenta vanish separately. Each world is ordinary general relativity. S0, U, M, C and D4's R hold. Here ∂h_a is fixed by Z, exactly the excluded case.

## 3. The lemma
If G₁⁻¹n ∥ G₂⁻¹n for an open set of covectors n, that set lies in the eigenspaces of one matrix. An open set can't be covered by finitely many proper subspaces, so the matrix is a multiple of 1. *Condition:* the slices must be space-like for both metrics.

## 4. The R² example
- *The family R = 0:* f = bR + αR² gives δf = bδR, so δR = 0. So nothing new appears at the edge (regular) or far away. K = −2b. K1 is right.
- **But the same law has a second settled family,** R = −b/α, with the static holes of a cosmological constant −b/2α. It solves the constraint and the static equations (checked symbolically). There f′ = −b, so **K = +2b: opposite sign.**
- *A better vacuum counterexample:* f = bR + αR³ with αb > 0 has only the root 0.
- *With charge at the edge* R isn't zero there and K = −2f′(R at the edge). So if edges with an open range of energy densities exist, **one K for all of them forces f linear.** D4's claim is right in this class, with that hypothesis.

## Theorem I would sign
> Let S0, U and M hold (cone γ_a(z) for each kind), and let h ≈ 0 with all its consequences be the allowed set. Suppose two kinds a, b are such that, at each place, for fixed Z near the place and fixed point values of the matter variables entering h, p and the stresses, the gradient ∂h_a takes an open set of values on the allowed set. Then γ_a = γ_b there.

If the kinds have space-time metrics, M on every slice already gives one cone.
