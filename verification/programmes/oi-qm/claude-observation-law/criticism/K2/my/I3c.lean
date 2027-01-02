import Mathlib
open Matrix
/-- local balance: neighbours enter as y,y',x,x'; summed over neighbours by `Finset.sum` -/
theorem local_balance {R ι : Type*} [CommRing R] (s : Finset ι) (x0 x1 x2 y0 y1 y2 : R) (nx ny : ι → R)
    (hx : x2 = (∑ i ∈ s, nx i) - x0) (hy : y2 = (∑ i ∈ s, ny i) - y0) :
    (y2 * x1 - y1 * x2) - (y1 * x0 - y0 * x1) = -(∑ i ∈ s, (y1 * nx i - ny i * x1)) := by
  subst hx hy
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.sum_mul]; ring
/-- node rule keeps the sum of squares (a = positive ports, b = negative ports) -/
theorem node_energy {R : Type*} [CommRing R] (d : ℕ) (a b : Fin d → R) (V : R)
    (h : ∑ i, (a i + b i) = d * V) :
    ∑ i, ((V - b i) ^ 2 + (V - a i) ^ 2) = ∑ i, (a i ^ 2 + b i ^ 2) := by
  have : ∀ i, (V - b i) ^ 2 + (V - a i) ^ 2 = (a i ^ 2 + b i ^ 2) + (2 * V ^ 2 - 2 * V * (a i + b i)) := by intro i; ring
  simp only [this, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum] at *
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [h]; ring
/-- no one-way reading: final apparatus = C x + D a, final carrier = A x + B a. If B = 0 and the map keeps the form, then C = 0 -/
theorem no_one_way {R m n : Type*} [CommRing R] [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (C : Matrix n m R) (D J : Matrix n n R) (hJ : IsUnit J.det)
    (h1 : Cᵀ * J * D = 0) (h2 : Dᵀ * J * D = J) : C = 0 := by
  have hD : IsUnit D.det := by
    have h4 : D.det * J.det * D.det = J.det := by
      have := congrArg det h2
      rwa [det_mul, det_mul, det_transpose] at this
    have h3 : IsUnit (D.det * J.det * D.det) := by rw [h4]; exact hJ
    exact isUnit_of_mul_isUnit_right h3
  have e1 : Cᵀ * J = 0 := by
    have := congrArg (· * D⁻¹) h1
    simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hD] using this
  have e2 : Cᵀ = 0 := by
    have := congrArg (· * J⁻¹) e1
    simpa [Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hJ] using this
  simpa using congrArg transpose e2
#print axioms local_balance
#print axioms node_energy
#print axioms no_one_way
