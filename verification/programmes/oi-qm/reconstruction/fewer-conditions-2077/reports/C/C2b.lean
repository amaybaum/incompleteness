/-! Part 3: persistent sharpness. Core Lean, exact rationals. -/
namespace C2
set_option maxHeartbeats 20000
theorem ne0 {a : Rat} (h : 0 < a) : a ≠ 0 := by grind
theorem u1 (D r S Q Q' : Rat) (hD : 0 < D) (hr : 0 ≤ r) (h : Q' ≤ S) (e : r*Q' = Q/D) : Q ≤ D*r*S := by
  have s := Rat.mul_nonneg hr (show 0 ≤ S - Q' by grind)
  have s3 := Rat.mul_nonneg (Rat.le_of_lt hD) (show 0 ≤ r*S - Q/D by grind)
  have s4 : D*(Q/D) = Q := by have := ne0 hD; clear s s3 e; grind
  grind
theorem u2 (K S : Rat) (hS : 0 < S) (h : S ≤ K*S) : 1 ≤ K := by
  apply Classical.byContradiction; intro g
  have := Rat.mul_pos (show 0 < 1 - K by grind) hS
  grind

/-- Chain from "after N steps the image of B contains sc B" (sc = shrinking by D about the centre) to
D·ρ^N ≥ 1. Any type of states. `q x y` = |f x - f y| for an eigen-reading f of the contact, real or complex,
ρ = |λ|; S = the largest q on B. -/
theorem persistent {P : Type} (B : P → Prop) (Phi sc : P → P) (q : P → P → Rat) (rho S D : Rat)
    (hD : 0 < D) (hrho : 0 ≤ rho) (heig : ∀ x y, q (Phi x) (Phi y) = rho * q x y)
    (hsc : ∀ x y, q (sc x) (sc y) = q x y / D)
    (hS : ∀ x y, B x → B y → q x y ≤ S) (hSl : ∀ K, (∀ x y, B x → B y → q x y ≤ K) → S ≤ K)
    (hSp : 0 < S) (N : Nat) (hN : ∀ z, B z → ∃ x, B x ∧ sc z = Nat.repeat Phi N x) :
    1 ≤ D * rho^N := by
  have hit : ∀ n x y, q (Nat.repeat Phi n x) (Nat.repeat Phi n y) = rho^n * q x y := by
    intro n; induction n with
    | zero => intro x y; simp only [Nat.repeat, Rat.pow_zero, Rat.one_mul]
    | succ n ih =>
      intro x y; simp only [Nat.repeat]
      rw [heig, ih, Rat.pow_succ, Rat.mul_comm (rho^n) rho, Rat.mul_assoc]
  apply u2 _ S hSp
  apply hSl
  intro x y hx hy
  obtain ⟨x', bx, ex⟩ := hN x hx
  obtain ⟨y', bz, ey⟩ := hN y hy
  have e := hsc x y
  rw [ex, ey, hit] at e
  exact u1 _ _ _ _ _ hD (Rat.pow_nonneg hrho) (hS x' y' bx bz) e

#print axioms persistent
end C2
