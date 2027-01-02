import Mathlib
/-! When a pull on a speed difference succeeds, and which laws keep the noise it needs. -/
namespace Pull
open Filter

/-- A gap `x` that shrinks at rate `r` times itself is exactly `x 0 * exp(-(total pull))`. -/
theorem gap {x R r : ℝ → ℝ} (hx : ∀ l, HasDerivAt x (-(r l) * x l) l) (hR : ∀ l, HasDerivAt R (r l) l) (l : ℝ) :
    x l = x 0 * Real.exp (-(R l - R 0)) := by
  have h : ∀ t, HasDerivAt (fun t => x t * Real.exp (R t)) 0 t := by
    intro t
    have := (hx t).mul (hR t).exp
    have e : -(r t) * x t * Real.exp (R t) + x t * (Real.exp (R t) * r t) = 0 := by ring
    rw [e] at this; exact this
  have hc : x l * Real.exp (R l) = x 0 * Real.exp (R 0) :=
    is_const_of_deriv_eq_zero (fun t => (h t).differentiableAt) (fun t => (h t).deriv) l 0
  have e : Real.exp (-(R l - R 0)) = Real.exp (R 0) * Real.exp (-(R l)) := by rw [← Real.exp_add]; congr 1; ring
  rw [e, ← mul_assoc, ← hc, mul_assoc, ← Real.exp_add]; simp

/-- Total pull without bound: the gap closes. -/
theorem closes {x R r : ℝ → ℝ} (hx : ∀ l, HasDerivAt x (-(r l) * x l) l) (hR : ∀ l, HasDerivAt R (r l) l)
    (h : Tendsto R atTop atTop) : Tendsto x atTop (nhds 0) := by
  have e : x = fun l => x 0 * Real.exp (-(R l - R 0)) := funext (gap hx hR)
  rw [e]
  have : Tendsto (fun l => R l - R 0) atTop atTop := by simpa [sub_eq_add_neg] using tendsto_atTop_add_const_right atTop (-(R 0)) h
  simpa using (Real.tendsto_exp_neg_atTop_nhds_zero.comp this).const_mul (x 0)

/-- Total pull bounded by `B`: a fixed part of the gap stays for ever. -/
theorem stays {x R r : ℝ → ℝ} (hx : ∀ l, HasDerivAt x (-(r l) * x l) l) (hR : ∀ l, HasDerivAt R (r l) l)
    {B : ℝ} (h0 : 0 < x 0) (h : ∀ l, R l - R 0 ≤ B) (l : ℝ) : x 0 * Real.exp (-B) ≤ x l := by
  rw [gap hx hR l]; exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (by linarith [h l])) h0.le

/-- The derived equation moves a fermion's speed `c` towards the scalar's speed `b`, whatever both are. -/
theorem towards {b c g : ℝ} (hb : 0 < b) (hc : 0 < c) : 0 ≤ (b - c) * (g ^ 2 * (b - c) / (6 * Real.pi ^ 2 * b * (b + c) ^ 2)) := by
  have : (b - c) * (g ^ 2 * (b - c) / (6 * Real.pi ^ 2 * b * (b + c) ^ 2)) = (g * (b - c)) ^ 2 / (6 * Real.pi ^ 2 * b * (b + c) ^ 2) := by ring
  rw [this]; positivity

/-- Two waves with inertia 1 and stiffness matrix (p, q; q, r): coupling `q` drives the squared speeds `u`, `v` apart. -/
theorem apart {p q r u v : ℝ} (h1 : u + v = p + r) (h2 : u * v = p * r - q ^ 2) : (u - v) ^ 2 = (p - r) ^ 2 + 4 * q ^ 2 := by
  linear_combination (u + v + p + r) * h1 - 4 * h2

/-- Balance of splitting and merging of waves, action `s` per mode the same at all scales: `k` is 0 for classical waves, 1/4 for quantum ones. -/
theorem flat_noise {s k : ℝ} : s * s + k - s * (s + s) = 0 ↔ s ^ 2 = k := by constructor <;> intro h <;> nlinarith

/-- Matter wave (action `s`) emitting a neutral wave (action `m`), and the neutral wave splitting into two matter waves, both with
scale-free noise. Classical balance (`k = 0`): the matter must be silent. -/
theorem silent {s m : ℝ} (h : s * m + 0 = s * (s + m)) : s = 0 := by
  have : s ^ 2 = 0 := by linarith
  exact pow_eq_zero_iff two_ne_zero |>.1 this

/-- With `k > 0` (quantum: 1/4) both carry the same fixed action, square root of `k`. -/
theorem both {s m k : ℝ} (hs : 0 < s) (h : s * m + k = s * (s + m)) (h' : s * s + k = m * (s + s)) : s ^ 2 = k ∧ m = s := by
  have e : s ^ 2 = k := by linarith
  refine ⟨e, ?_⟩
  have : s * (m - s) = 0 := by nlinarith
  rcases mul_eq_zero.1 this with h1 | h1
  · exact absurd h1 hs.ne'
  · linarith

/-- Finitely many states, reversible law `U`: if the records of a uniform start are reflection positive, nothing moves. -/
theorem still {X : Type*} [Fintype X] [DecidableEq X] (U : Equiv.Perm X) (h : ∀ f : X → ℝ, 0 ≤ ∑ y, f y * f (U y)) : U = 1 := by
  ext x; by_contra hx; change ¬ U x = x at hx
  have h1 := h (fun y => (if y = x then 1 else 0) - (if y = U x then 1 else 0))
  have h2 : ∑ y, (((if y = x then 1 else 0) - (if y = U x then 1 else 0) : ℝ) * ((if U y = x then 1 else 0) - (if U y = U x then 1 else 0)))
      = (((if U x = x then 1 else 0) - 1 : ℝ)) - ((if U (U x) = x then 1 else 0) - (if U (U x) = U x then 1 else 0)) := by
    simp [sub_mul, Finset.sum_sub_distrib]
  have h3 : U (U x) ≠ U x := fun e => hx (U.injective e)
  rw [h2, if_neg hx, if_neg h3] at h1
  split_ifs at h1 <;> linarith
end Pull
#print axioms Pull.closes
#print axioms Pull.stays
#print axioms Pull.towards
#print axioms Pull.apart
#print axioms Pull.flat_noise
#print axioms Pull.silent
#print axioms Pull.both
#print axioms Pull.still
