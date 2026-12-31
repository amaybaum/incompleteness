/-- A concave integer sequence with f 0 ≥ 0 has marginal value at most the average value:
    n*(f(n+1)-f n) ≤ f n.  Hence E*s'(E) = 2*s(E) (needed on s ~ E^2) is impossible when s > 0. -/
theorem marginal_le_average (f : Nat → Int) (h0 : 0 ≤ f 0)
    (hc : ∀ n, f (n+2) - f (n+1) ≤ f (n+1) - f n) :
    ∀ n : Nat, (n : Int) * (f (n+1) - f n) ≤ f n := by
  intro n
  induction n with
  | zero => simpa using h0
  | succ n ih =>
    have h1 := hc n
    have h2 : ((n:Int)+1) * (f (n+2) - f (n+1)) ≤ ((n:Int)+1) * (f (n+1) - f n) :=
      Int.mul_le_mul_of_nonneg_left h1 (by omega)
    have h3 : ((n:Int)+1) * (f (n+1) - f n) = (n:Int) * (f (n+1) - f n) + (f (n+1) - f n) := by
      rw [Int.add_mul, Int.one_mul]
    have e : ((n+1 : Nat) : Int) = (n:Int)+1 := by omega
    rw [e]
    show ((n:Int)+1) * (f (n+2) - f (n+1)) ≤ f (n+1)
    omega

theorem no_double (f : Nat → Int) (h0 : 0 ≤ f 0)
    (hc : ∀ n, f (n+2) - f (n+1) ≤ f (n+1) - f n) (n : Nat) (hp : 0 < f n) :
    ¬ 2 * f n ≤ (n : Int) * (f (n+1) - f n) := by
  have := marginal_le_average f h0 hc n
  omega

/-- Weighted energy with weights N: moving one quantum from x to y keeps it iff N x = N y. -/
theorem redshift_not_kept (Nx Ny a b : Int) :
    (Nx * (a - 1) + Ny * (b + 1) = Nx * a + Ny * b) ↔ Nx = Ny := by
  rw [Int.mul_sub, Int.mul_add]; omega
#print axioms marginal_le_average
#print axioms no_double
#print axioms redshift_not_kept
