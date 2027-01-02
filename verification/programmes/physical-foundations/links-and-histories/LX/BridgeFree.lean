import Bridge
import Mathlib.Data.Real.Sqrt
/-! LX: checks of D1's `Bridge.bridge`. (1) The rule `wipe` (a reading leaves no trace of the cross count) follows from the other rules. (2) The theorem used once with real numbers, three bodies, turn 60 degrees. -/
open Finset Function
namespace LXBridge
open Rigid Bridge
variable {n : ℕ}
/-- `Bridge.Rules` without `wipe` -/
structure Rules0 (c d : ℝ) (n : ℕ) (ch : List (Act n) → Dirs n → Dirs n → ℝ) : Prop where
  pos : ∀ w s a, 0 ≤ ch w s a
  none : ∀ s a, ch [] s a = ∏ k, (s k false * a k false + s k true * a k true) ^ 2
  mix : ∀ w s a i p q, ch w (update s i (v p q)) a = p^2 * ch w (update s i (v 1 0)) a + q^2 * ch w (update s i (v 0 1)) a
      + p*q/2 * (ch w (update s i (v 1 1)) a - ch w (update s i (v 1 (-1))) a)
  ask : ∀ w s, ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, ch w s a = MvPolynomial.eval (fun q => a q.1 q.2) P
  turn : ∀ i w s a, ch (.turn i :: w) s a = ch w (update s i (rot c d (s i))) a
  quest : ∀ i j h s a k p q, ch [.con i j h] s (update a k (v p q)) = p^2 * ch [.con i j h] s (update a k (v 1 0))
      + q^2 * ch [.con i j h] s (update a k (v 0 1)) + p*q/2 * (ch [.con i j h] s (update a k (v 1 1)) - ch [.con i j h] s (update a k (v 1 (-1))))
  apart : ∀ i j h s a, ch [.con i j h] s a = ch [.con i j h] (pair i j (s i) (s j)) (pair i j (a i) (a j)) * R i j s a ^ 2
  one : ∀ i j h i' j' h' p r y g, ch [.con i j h] (pair i j p r) (pair i j y g) = ch [.con i' j' h'] (pair i' j' p r) (pair i' j' y g)
  axis : ∀ i j h s a b, a i = pole b → ch [.con i j h] s a = (s i b)^2 * ch [.con i j h] (update s i (pole b)) a
  point : ∀ i j h s a b e, s i = pole b → a j = pole e → ch [.con i j h] s a = ch [] s (update a j (pole (xor b e)))
  used : ∀ i j k (h : i ≠ j) (g : k ≠ j), i ≠ k → ∀ (P Q G : Bool → ℝ) (e : Fin 3 → Bool → ℝ) (m : Fin 3 → ℝ),
      (∀ s a, s k = P → a k = Q → a j = G →
        ch [.con k j g] s a = ∑ l, m l * ch [] (update s k (v 1 0)) (update (update a k (v 1 0)) j (e l))) →
      ∀ s a, s k = P → a k = Q → a j = G →
        ch [.con i j h, .con k j g] s a = ∑ l, m l * ch [.con i j h] (update s k (v 1 0)) (update (update a k (v 1 0)) j (e l))
/-- **`wipe` is no premise of its own**: it follows from "never negative for any start and question", "two averages", `axis` and `point`. -/
theorem wipe_free {c d : ℝ} {ch} (W : Rules0 c d n ch) (i j : Fin n) (h : i ≠ j) (s a : Dirs n) (b e : Bool) (sj : s j = pole b) (aj : a j = pole e) :
    ch [.con i j h] (update s i (v 1 1)) a = ch [.con i j h] (update s i (v 1 (-1))) a := by
  let f := fun p q y z => ch [.con i j h] (update s i (v p q)) (update a i (v y z))
  have aq : ∀ y z, update a i (v y z) j = pole e := fun y z => by rw [update_of_ne h.symm, aj]
  have M : ∀ p q y z, f p q y z = p^2 * f 1 0 y z + q^2 * f 0 1 y z + p*q/2 * (f 1 1 y z - f 1 (-1) y z) := fun p q y z => W.mix _ _ _ _ _ _
  have N : ∀ p q y z, f p q y z = y^2 * f p q 1 0 + z^2 * f p q 0 1 + y*z/2 * (f p q 1 1 - f p q 1 (-1)) := fun p q y z => W.quest _ _ _ _ _ _ _ _
  have A0 : ∀ p q, f p q 1 0 = p^2 * f 1 0 1 0 := fun p q => by
    have := W.axis i j h (update s i (v p q)) (update a i (v 1 0)) false (by simp [pole]); simpa [f, v, pole] using this
  have A1 : ∀ p q, f p q 0 1 = q^2 * f 0 1 0 1 := fun p q => by
    have := W.axis i j h (update s i (v p q)) (update a i (v 0 1)) true (by simp [pole]); simpa [f, v, pole] using this
  have r : ∀ x y u, R i j (update s i x) (update (update a i y) j u) = R i j s a := fun x y u => R_congr fun k k1 k2 => by simp [k1, k2]
  have F : ∀ u : Bool, ∃ K : ℝ, (∀ y z, f (v 1 0 u) (v 0 1 u) y z = (v y z u)^2 * K) ∧ (u = xor b (xor e true) → K = 0) := fun u => by
    refine ⟨(s j false * pole (xor u e) false + s j true * pole (xor u e) true)^2 * (R i j s a)^2, fun y z => ?_, fun g => ?_⟩
    · have := W.point i j h (update s i (pole u)) (update a i (v y z)) u e (by simp) (aq y z)
      have e0 : v (v 1 0 u) (v 0 1 u) = pole u := by cases u <;> simp [pole, v]
      simp only [f, e0]; rw [this, W.none, split h, prod_pow]
      change _ * (_ * (R i j _ _)^2) = _
      rw [r]; simp only [update_self, update_of_ne h, update_of_ne h.symm]; cases u <;> simp [pole, v] <;> ring
    · rw [sj, g]; cases b <;> cases e <;> simp [pole, v]
  obtain ⟨K, k1, k2⟩ := F false; obtain ⟨L, l1, l2⟩ := F true
  simp only [v, cond_true, cond_false] at k1 l1
  have KL : K = 0 ∨ L = 0 := by cases b <;> cases e <;> simp at k2 l2 <;> tauto
  have D : ∀ y z, f 1 1 y z - f 1 (-1) y z = y*z*(f 1 1 1 1 - f 1 (-1) 1 1) := fun y z => by
    have e1 := N 1 1 y z; have e2 := N 1 (-1) y z; have e3 := N 1 1 1 1; have e4 := N 1 (-1) 1 1
    rw [A0, A1] at e1 e2 e3 e4; linear_combination e1 - e2 - y*z*(e3 - e4)
  have Z : f 1 1 1 1 - f 1 (-1) 1 1 = 0 := by
    have P : ∀ p q, 0 ≤ p^2*K + q^2*L + p*q/2*(f 1 1 1 1 - f 1 (-1) 1 1) := fun p q => by
      have := W.pos [.con i j h] (update s i (v p q)) (update a i (v 1 1)); change 0 ≤ f p q 1 1 at this
      rw [M, k1, l1] at this; linarith
    rcases KL with z | z
    · have := noterm (U := L) (V := (f 1 1 1 1 - f 1 (-1) 1 1)/2) fun y => by have := P 1 y; rw [z] at this; linarith
      linarith
    · have := noterm (U := K) (V := (f 1 1 1 1 - f 1 (-1) 1 1)/2) fun y => by have := P y 1; rw [z] at this; linarith
      linarith
  have := D (a i false) (a i true); rw [Z, mul_zero] at this
  simp only [f, v_eta, update_eq_self] at this; linarith
theorem rules {c d : ℝ} {ch} (W : Rules0 c d n ch) : Rules c d n ch :=
  ⟨W.pos, W.none, W.mix, W.ask, W.turn, W.quest, W.apart, W.one, W.axis, W.point, wipe_free W, W.used⟩
/-- **D1's theorem with one premise fewer** -/
theorem bridge0 {c d : ℝ} (u : c^2 + d^2 = 1) {ch} (W : Rules0 c d n ch) (P : P5 ch) {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k)
    {r : ℝ} (hr : r^2 = 3/4) (S : uncopied ch i j k h g r = 17/8) :
    (∀ w s a, ch w s a = (amp c d w s a)^2) ∨ (∀ w s a, ch w s a = (amp c (-d) w (fl s) (fl a))^2) := bridge u (rules W) P h g ik hr S
/-- the premises with real numbers put in: three bodies, turn 60 degrees, r = sin 60. The type of `met` is exactly what `bridge` asks for. -/
theorem three_bodies : ∃ (c d r : ℝ) (ch : List (Act 3) → Dirs 3 → Dirs 3 → ℝ), c^2 + d^2 = 1 ∧ r^2 = 3/4 ∧ Rules c d 3 ch ∧ P5 ch ∧
    uncopied ch (0 : Fin 3) 1 2 (by decide) (by decide) r = 17/8 := by
  have q : (Real.sqrt 3)^2 = (3:ℝ) := Real.sq_sqrt (by norm_num)
  have hr : (Real.sqrt 3/2)^2 = (3/4 : ℝ) := by rw [div_pow, q]; norm_num
  obtain ⟨x, y, z⟩ := met (n := 3) (Real.sqrt 3/2) (1/2) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide) hr
  exact ⟨Real.sqrt 3/2, 1/2, Real.sqrt 3/2, _, by rw [hr]; norm_num, hr, x, y, z⟩
end LXBridge
#print axioms LXBridge.bridge0
#print axioms LXBridge.three_bodies
