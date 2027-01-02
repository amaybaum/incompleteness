import Mathlib.Analysis.Complex.Circle
import Mathlib.Data.Complex.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic

/-!
# The reflection law for angles: exact statements

Cells: a finite type `V`; `A n m` is the number of links between `n` and `m` (a symmetric multigraph; a
graph is the case of values 0, 1). Values: `Circle`, the unit complex numbers. A state is a pair
`(x, y)` = (now, before). With `z n = ∑ₘ A n m · x m` the law is
`x' n = (z n / conj (z n)) · conj (y n)` if `z n ≠ 0`, and `x' n = y n` if `z n = 0`; new state `(x', x)`.

* `stepE`, `back_is_step` : one-to-one; the inverse is the law itself, run backwards.
* `W_step`, `E_step`, `P_step`, `E_nonneg` : exact quantities (symmetry of `A` needed, regularity not).
* `rotation` : multiplying a run by one unit number gives a run, always.
* `boost_iff` : `u·wᵗ·x_t` is again a run **if and only if** at every place `z ≠ 0`, or `w² = 1`. So the
  boost symmetry holds for runs that never meet `z = 0`. `boost_fails` : on every periodic net with side
  `L ≥ 3` there is a run for which every boost with `w² ≠ 1` fails.
-/

open Finset
open scoped ComplexConjugate

namespace AngleLaw

section law
variable {V : Type*} [Fintype V] (A : V → V → ℕ)

/-- Sum over the neighbours. -/
noncomputable def z (x : V → Circle) (n : V) : ℂ := ∑ m, (A n m : ℂ) * (x m : ℂ)

/-- The new value of a cell: `(z / conj z) · conj y`, or `y` if `z = 0` (see `coe_turn`). -/
noncomputable def turn (z : ℂ) (y : Circle) : Circle :=
  if h : z = 0 then y else (Circle.ofConjDivSelf z h)⁻¹ * y⁻¹

lemma coe_turn (z : ℂ) (y : Circle) :
    (turn z y : ℂ) = if z = 0 then (y : ℂ) else z / conj z * conj (y : ℂ) := by
  unfold turn
  split_ifs with h
  · rfl
  · rw [Circle.coe_mul, Circle.coe_inv, Circle.coe_inv_eq_conj]
    show (conj z / z)⁻¹ * _ = _
    rw [inv_div]

lemma turn_zero (y : Circle) : turn 0 y = y := dif_pos rfl

lemma turn_turn (z : ℂ) (y : Circle) : turn z (turn z y) = y := by
  unfold turn
  split_ifs with h
  · rfl
  · rw [mul_inv, inv_inv, inv_inv, inv_mul_cancel_left]

/-- One tick. The state is `(now, before)`. -/
noncomputable def step (s : (V → Circle) × (V → Circle)) : (V → Circle) × (V → Circle) :=
  (fun n => turn (z A s.1 n) (s.2 n), s.1)

/-- One tick backwards. -/
noncomputable def back (s : (V → Circle) × (V → Circle)) : (V → Circle) × (V → Circle) :=
  (s.2, fun n => turn (z A s.2 n) (s.1 n))

/-- Running backwards is the same law with "now" and "before" exchanged. -/
theorem back_is_step (s : (V → Circle) × (V → Circle)) : back A s = (step A s.swap).swap := rfl

/-- **(1) One-to-one**, with explicit inverse. -/
noncomputable def stepE : Equiv.Perm ((V → Circle) × (V → Circle)) where
  toFun := step A
  invFun := back A
  left_inv _ := Prod.ext rfl (funext fun _ => turn_turn _ _)
  right_inv _ := Prod.ext (funext fun _ => turn_turn _ _) rfl

/-! ### (2) Exact quantities -/

/-- `W = ∑ₙ ∑ₘ A n m · x m · conj (y n)`. -/
noncomputable def W (s : (V → Circle) × (V → Circle)) : ℂ :=
  ∑ n, ∑ m, (A n m : ℂ) * (s.1 m : ℂ) * conj (s.2 n : ℂ)

/-- Energy `∑ₙ ∑ₘ A n m (1 - Re (x m conj (y n)))`, that is `1 - cos` of the angle differences. -/
noncomputable def E (s : (V → Circle) × (V → Circle)) : ℝ :=
  ∑ n, ∑ m, (A n m : ℝ) * (1 - ((s.1 m : ℂ) * conj (s.2 n : ℂ)).re)

/-- Momentum `∑ₙ ∑ₘ A n m Im (x m conj (y n))`, that is the sine of the angle differences. -/
noncomputable def P (s : (V → Circle) × (V → Circle)) : ℝ :=
  ∑ n, ∑ m, (A n m : ℝ) * ((s.1 m : ℂ) * conj (s.2 n : ℂ)).im

lemma turn_mul_conj (z : ℂ) (y : Circle) : (turn z y : ℂ) * conj z = z * conj (y : ℂ) := by
  rw [coe_turn]
  split_ifs with h
  · simp [h]
  · have : conj z ≠ 0 := fun h' => h (by simpa using congrArg conj h')
    field_simp

theorem W_step (hA : ∀ n m, A n m = A m n) (s : (V → Circle) × (V → Circle)) :
    W A (step A s) = W A s := by
  have h1 : W A s = ∑ n, z A s.1 n * conj (s.2 n : ℂ) :=
    Finset.sum_congr rfl fun n _ => by rw [z, Finset.sum_mul]
  have h2 : W A (step A s) = ∑ m, (turn (z A s.1 m) (s.2 m) : ℂ) * conj (z A s.1 m) := by
    unfold W
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun m _ => ?_
    rw [z, map_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    show (A n m : ℂ) * (turn (z A s.1 m) (s.2 m) : ℂ) * conj (s.1 n : ℂ) = _
    rw [hA n m, map_mul, Complex.conj_natCast, z]; ring
  rw [h1, h2]
  exact Finset.sum_congr rfl fun n _ => turn_mul_conj _ _

lemma P_eq (s : (V → Circle) × (V → Circle)) : P A s = (W A s).im := by
  simp only [P, W, Complex.im_sum]
  refine Finset.sum_congr rfl fun n _ => Finset.sum_congr rfl fun m _ => ?_
  rw [mul_assoc, ← nsmul_eq_mul, ← nsmul_eq_mul, Complex.im_nsmul]

lemma E_eq (s : (V → Circle) × (V → Circle)) :
    E A s = ∑ n, ∑ m, (A n m : ℝ) - (W A s).re := by
  simp only [E, W, Complex.re_sum]
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [mul_assoc, ← nsmul_eq_mul (A n m) ((s.1 m : ℂ) * _), Complex.re_nsmul, nsmul_eq_mul]; ring

theorem E_step (hA : ∀ n m, A n m = A m n) (s : (V → Circle) × (V → Circle)) :
    E A (step A s) = E A s := by rw [E_eq, E_eq, W_step A hA]

theorem P_step (hA : ∀ n m, A n m = A m n) (s : (V → Circle) × (V → Circle)) :
    P A (step A s) = P A s := by rw [P_eq, P_eq, W_step A hA]

theorem E_nonneg (s : (V → Circle) × (V → Circle)) : 0 ≤ E A s := by
  refine Finset.sum_nonneg fun n _ => Finset.sum_nonneg fun m _ => mul_nonneg (Nat.cast_nonneg _) ?_
  have h := Complex.re_le_norm ((s.1 m : ℂ) * conj (s.2 n : ℂ))
  rw [norm_mul, Complex.norm_conj, Circle.norm_coe, Circle.norm_coe, mul_one] at h
  linarith

/-! ### (3) Rotations and boosts -/

/-- A run of the law, over all ticks, positive and negative. -/
def Run (x : ℤ → V → Circle) : Prop := ∀ t n, x (t + 1) n = turn (z A (x t) n) (x (t - 1) n)

/-- Every state is the state at tick 0 of a run. -/
lemma exists_run (s : (V → Circle) × (V → Circle)) :
    ∃ x, Run A x ∧ x 0 = s.1 ∧ x (-1) = s.2 := by
  have key : ∀ t : ℤ, (stepE A ^ (t + 1)) s = step A ((stepE A ^ t) s) := fun t => by
    rw [add_comm, zpow_add, zpow_one, Equiv.Perm.mul_apply]; rfl
  have key2 : ∀ t : ℤ, ((stepE A ^ t) s).2 = ((stepE A ^ (t - 1)) s).1 := fun t => by
    have h := key (t - 1)
    rw [sub_add_cancel] at h
    rw [h]; rfl
  refine ⟨fun t => ((stepE A ^ t) s).1, fun t n => ?_, ?_, ?_⟩
  · show ((stepE A ^ (t + 1)) s).1 n = turn (z A ((stepE A ^ t) s).1 n) (((stepE A ^ (t - 1)) s).1 n)
    rw [key, ← key2]; rfl
  · show ((stepE A ^ (0 : ℤ)) s).1 = s.1
    rw [zpow_zero]; rfl
  · show ((stepE A ^ (-1 : ℤ)) s).1 = s.2
    rw [show (-1 : ℤ) = 0 - 1 by norm_num, ← key2, zpow_zero]; rfl

lemma z_mul (c : Circle) (x : V → Circle) (n : V) :
    z A (fun m => c * x m) n = (c : ℂ) * z A x n := by
  unfold z
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun m _ => by rw [Circle.coe_mul]; ring

lemma turn_mul (c c' : Circle) {z : ℂ} (h : z ≠ 0) (y : Circle) :
    turn ((c : ℂ) * z) (c' * y) = c * c * c'⁻¹ * turn z y := by
  apply Circle.ext
  have h1 : conj z ≠ 0 := fun h' => h (by simpa using congrArg conj h')
  have h2 := Circle.coe_ne_zero c
  have h3 := Circle.coe_ne_zero c'
  rw [Circle.coe_mul, Circle.coe_mul, Circle.coe_mul, coe_turn, coe_turn, if_neg h,
    if_neg (mul_ne_zero h2 h), map_mul, Circle.coe_mul, map_mul, ← Circle.coe_inv_eq_conj c,
    ← Circle.coe_inv_eq_conj c', Circle.coe_inv, Circle.coe_inv]
  field_simp

/-- The boosted sequence `u · wᵗ · x_t`; with `u = e^{ia}`, `w = e^{ib}` it is `e^{i(a+bt)} x_t`. -/
noncomputable def boost (u w : Circle) (x : ℤ → V → Circle) : ℤ → V → Circle :=
  fun t n => u * w ^ t * x t n

/-- **(3) Exact form of the boost symmetry.** -/
theorem boost_iff {x : ℤ → V → Circle} (hx : Run A x) (u w : Circle) :
    Run A (boost u w x) ↔ ∀ t n, z A (x t) n ≠ 0 ∨ w * w = 1 := by
  unfold Run
  refine forall_congr' fun t => forall_congr' fun n => ?_
  obtain ⟨c, hc⟩ : ∃ c, c = u * w ^ (t - 1) := ⟨_, rfl⟩
  have e0 : u * w ^ t = c * w := by
    rw [hc, mul_assoc, ← zpow_add_one, sub_add_cancel]
  have e1 : u * w ^ (t + 1) = c * w * w := by rw [zpow_add_one, ← mul_assoc, e0]
  have b0 : boost u w x t = fun m => c * w * x t m := by funext m; unfold boost; rw [e0]
  have b1 : boost u w x (t + 1) n = c * w * w * x (t + 1) n := by unfold boost; rw [e1]
  have b2 : boost u w x (t - 1) n = c * x (t - 1) n := by unfold boost; rw [hc]
  rw [b0, b1, b2, z_mul, hx t n]
  by_cases h : z A (x t) n = 0
  · rw [h, mul_zero, turn_zero, turn_zero, mul_left_inj, mul_assoc, mul_eq_left]
    simp
  · rw [turn_mul (c * w) c h]
    refine iff_of_true ?_ (Or.inl h)
    rw [mul_left_inj, eq_mul_inv_iff_mul_eq]
    ac_rfl

/-- Runs that never meet `z = 0` can be boosted freely. -/
theorem boost_run {x : ℤ → V → Circle} (hx : Run A x) (hz : ∀ t n, z A (x t) n ≠ 0) (u w : Circle) :
    Run A (boost u w x) := (boost_iff A hx u w).2 fun t n => Or.inl (hz t n)

/-- A common rotation of all values is a symmetry, also at places with `z = 0`. -/
theorem rotation {x : ℤ → V → Circle} (hx : Run A x) (u : Circle) : Run A fun t n => u * x t n := by
  have h := (boost_iff A hx u 1).2 fun t n => Or.inr (mul_one 1)
  have e : boost u 1 x = fun t n => u * x t n := by
    funext t n; unfold boost; rw [one_zpow, mul_one]
  rwa [e] at h

end law

/-! ### The periodic net -/

section net
variable {d L : ℕ}

/-- The `2 d` steps. -/
def hop (l : Fin d × Bool) : Fin d → ZMod L := if l.2 then Pi.single l.1 1 else -Pi.single l.1 1

/-- Nearest neighbours on the periodic net `(ZMod L)^d`, counted by steps. -/
def net (d L : ℕ) (n m : Fin d → ZMod L) : ℕ := #{l : Fin d × Bool | n + hop l = m}

variable [NeZero L]

lemma net_sum {R : Type*} [CommSemiring R] (f : (Fin d → ZMod L) → R) (n : Fin d → ZMod L) :
    ∑ m, (net d L n m : R) * f m = ∑ l : Fin d × Bool, f (n + hop l) := by
  simp only [net, Finset.natCast_card_filter, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, mem_univ, if_true]

/-- On the net `z n` is the sum over the `2 d` nearest neighbours. -/
lemma net_z (x : (Fin d → ZMod L) → Circle) (n : Fin d → ZMod L) :
    z (net d L) x n = ∑ i, ((x (n + Pi.single i 1) : ℂ) + (x (n - Pi.single i 1) : ℂ)) := by
  unfold z
  rw [net_sum (fun m => (x m : ℂ)) n, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]

variable [Fact (2 < L)]

omit [NeZero L] in
lemma one_ne : (1 : ZMod L) ≠ 0 := fun h => ZMod.neg_one_ne_one (n := L) (by rw [h, neg_zero])

/-- **The boost symmetry fails on every periodic net with side `L ≥ 3`** for some run: at tick 0 the
neighbours of the origin carry `1` and `-1` equally often. -/
theorem boost_fails (d L : ℕ) [NeZero L] [Fact (2 < L)] : ∃ x : ℤ → (Fin d → ZMod L) → Circle,
    Run (net d L) x ∧ ∀ u w : Circle, w * w ≠ 1 → ¬Run (net d L) (boost u w x) := by
  classical
  obtain ⟨x, hx, h0, -⟩ := exists_run (net d L)
    ((fun m => if ∃ j, m j = 1 then 1 else -1, 1) :
      ((Fin d → ZMod L) → Circle) × ((Fin d → ZMod L) → Circle))
  refine ⟨x, hx, fun u w hw hb => ?_⟩
  refine ((boost_iff _ hx u w).1 hb 0 0).elim (fun h => h ?_) hw
  rw [net_z, h0]
  refine Finset.sum_eq_zero fun i _ => ?_
  have v1 : ∀ j, (0 + Pi.single i 1 : Fin d → ZMod L) j = if j = i then 1 else 0 := fun j => by
    rw [zero_add, Pi.single_apply]
  have v2 : ∀ j, (0 - Pi.single i 1 : Fin d → ZMod L) j = if j = i then -1 else 0 := fun j => by
    rw [zero_sub, Pi.neg_apply, Pi.single_apply]
    by_cases h : j = i
    · rw [if_pos h, if_pos h]
    · rw [if_neg h, if_neg h, neg_zero]
  have e1 : ∃ j, (0 + Pi.single i 1 : Fin d → ZMod L) j = 1 := ⟨i, by rw [v1, if_pos rfl]⟩
  have e2 : ¬∃ j, (0 - Pi.single i 1 : Fin d → ZMod L) j = 1 := by
    rintro ⟨j, hj⟩
    rw [v2] at hj
    by_cases h : j = i
    · rw [if_pos h] at hj; exact ZMod.neg_one_ne_one hj
    · rw [if_neg h] at hj; exact one_ne hj.symm
  show ((if ∃ j, (0 + Pi.single i 1 : Fin d → ZMod L) j = 1 then (1 : Circle) else -1 : Circle) : ℂ) +
    ((if ∃ j, (0 - Pi.single i 1 : Fin d → ZMod L) j = 1 then (1 : Circle) else -1 : Circle) : ℂ) = 0
  rw [if_pos e1, if_neg e2]
  show (1 : ℂ) + -(1 : ℂ) = 0
  norm_num

end net

end AngleLaw

#print axioms AngleLaw.stepE
#print axioms AngleLaw.W_step
#print axioms AngleLaw.E_step
#print axioms AngleLaw.P_step
#print axioms AngleLaw.E_nonneg
#print axioms AngleLaw.rotation
#print axioms AngleLaw.boost_iff
#print axioms AngleLaw.boost_run
#print axioms AngleLaw.boost_fails
