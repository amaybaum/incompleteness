import Bridge
/-! LX: P5 isn't the quantum conclusion in disguise. In the world below a contact is a mere reading of the body followed by turning the device over on "no": a mixture of fresh, separate bodies, whatever the plan.
It keeps every rule of `Bridge.Rules` and P5, its uncopied value is 1, and it isn't quantum theory (nor its mirrored naming). -/
set_option linter.unusedVariables false
open Finset Function
namespace LXLossy
open Rigid Bridge
variable {n : ℕ}
def sw (u : Bool → ℝ) : Bool → ℝ := v (u true) (u false)
def cl (c d : ℝ) : List (Act n) → Dirs n → Dirs n → ℝ
  | [], s, a => ∏ k, (s k false * a k false + s k true * a k true)^2
  | .turn i :: w, s, a => cl c d w (update s i (rot c d (s i))) a
  | .con i j _ :: w, s, a => (s i false)^2 * cl c d w (update s i (v 1 0)) a + (s i true)^2 * cl c d w (update (update s i (v 0 1)) j (sw (s j))) a
variable (c d : ℝ)
theorem N {i j : Fin n} (h : i ≠ j) (s a) : cl c d [] s a = (s i false * a i false + s i true * a i true)^2 * ((s j false * a j false + s j true * a j true)^2 * R i j s a ^ 2) := by
  rw [cl, split h, R, prod_pow]
theorem con_nil (i j : Fin n) (h w s a) : cl c d (.con i j h :: w) s a = (s i false)^2 * cl c d w (update s i (v 1 0)) a + (s i true)^2 * cl c d w (update (update s i (v 0 1)) j (sw (s j))) a := rfl
theorem c1 {i j : Fin n} (h : i ≠ j) (s a) : cl c d [.con i j h] s a = ((s i false * a i false)^2 * (s j false * a j false + s j true * a j true)^2
    + (s i true * a i true)^2 * (s j true * a j false + s j false * a j true)^2) * R i j s a ^ 2 := by
  have r1 : R i j (update s i (v 1 0)) a = R i j s a := R_congr fun l l1 _ => by simp [l1]
  have r2 : R i j (update (update s i (v 0 1)) j (sw (s j))) a = R i j s a := R_congr fun l l1 l2 => by simp [l1, l2]
  rw [con_nil, N c d h, N c d h, r1, r2]; simp only [update_self, update_of_ne h, update_of_ne h.symm, v, sw, cond_true, cond_false]; ring
theorem pos : ∀ w (s a : Dirs n), 0 ≤ cl c d w s a
  | [], s, a => prod_nonneg fun _ _ => sq_nonneg _
  | .turn i :: w, s, a => pos w _ _
  | .con i j h :: w, s, a => add_nonneg (mul_nonneg (sq_nonneg _) (pos w _ _)) (mul_nonneg (sq_nonneg _) (pos w _ _))
theorem up0 (s a : Dirs n) (i : Fin n) (u : Bool → ℝ) : cl c d [] (update s i u) a = (u false * a i false + u true * a i true)^2 * ∏ k ∈ univ.erase i, (s k false * a k false + s k true * a k true)^2 := by
  rw [cl, ← mul_prod_erase univ _ (mem_univ i), update_self]
  congr 1; exact prod_congr rfl fun k hk => by rw [update_of_ne (ne_of_mem_erase hk)]
theorem sym0 (s a : Dirs n) : cl c d [] s a = cl c d [] a s := prod_congr rfl fun k _ => by ring
theorem rot_v (p q : ℝ) : rot c d (v p q) = v (c*p - d*q) (d*p + c*q) := by simp [rot, v]
theorem sw_v (p q : ℝ) : sw (v p q) = v q p := rfl
theorem mix (a : Dirs n) : ∀ w (s : Dirs n) i p q, cl c d w (update s i (v p q)) a = p^2 * cl c d w (update s i (v 1 0)) a + q^2 * cl c d w (update s i (v 0 1)) a
      + p*q/2 * (cl c d w (update s i (v 1 1)) a - cl c d w (update s i (v 1 (-1))) a)
  | [], s, i, p, q => by simp only [up0, v, cond_true, cond_false]; ring
  | .turn l :: w, s, i, p, q => by
    simp only [cl]
    by_cases e : l = i
    · subst e; simp only [update_self, update_idem, rot_v]
      have ih := mix a w s l
      rw [ih (c*p - d*q), ih (c*1 - d*0), ih (c*0 - d*1), ih (c*1 - d*1), ih (c*1 - d*(-1))]; ring
    · have g' : ∀ x y : Bool → ℝ, update (update s i x) l y = update (update s l y) i x := fun x y => update_comm (Ne.symm e) _ _ _
      simp only [update_of_ne e, g']; exact mix a w (update s l (rot c d (s l))) i p q
  | .con l j h :: w, s, i, p, q => by
    simp only [cl]
    by_cases e : l = i
    · subst e; simp only [update_self, update_idem, update_of_ne h.symm, v, cond_true, cond_false]; ring
    · by_cases f : j = i
      · subst f; simp only [update_of_ne e, update_self, sw_v]
        have g' : ∀ x y : Bool → ℝ, update (update s j x) l y = update (update s l y) j x := fun x y => update_comm (Ne.symm e) _ _ _
        simp only [g', update_idem]
        have i1 := mix a w (update s l (v 1 0)) j p q; have i2 := mix a w (update s l (v 0 1)) j q p; have i3 := mix a w (update s l (v 0 1)) j (-1) 1
        have i4 := mix a w (update s l (v 0 1)) j 1 1
        rw [i1, i2, i3]; linear_combination (-(s l true)^2*p*q/2) * i4
      · have g' : ∀ x y : Bool → ℝ, update (update s i x) l y = update (update s l y) i x := fun x y => update_comm (Ne.symm e) _ _ _
        have g : ∀ (t : Dirs n) (x y : Bool → ℝ), update (update t i x) j y = update (update t j y) i x := fun t x y => update_comm (Ne.symm f) _ _ _
        simp only [update_of_ne e, update_of_ne f, g', g]
        have i1 := mix a w (update s l (v 1 0)) i p q; have i2 := mix a w (update (update s l (v 0 1)) j (sw (s j))) i p q
        rw [i1, i2]; ring
theorem ask : ∀ w (s : Dirs n), ∃ P : MvPolynomial (Fin n × Bool) ℝ, ∀ a, cl c d w s a = MvPolynomial.eval (fun q => a q.1 q.2) P
  | [], s => ⟨∏ k, (MvPolynomial.C (s k false) * MvPolynomial.X (k, false) + MvPolynomial.C (s k true) * MvPolynomial.X (k, true))^2, fun a => by simp [cl, map_prod]⟩
  | .turn i :: w, s => ask w _
  | .con i j h :: w, s => by
    obtain ⟨P, hP⟩ := ask w (update s i (v 1 0)); obtain ⟨Q, hQ⟩ := ask w (update (update s i (v 0 1)) j (sw (s j)))
    exact ⟨MvPolynomial.C ((s i false)^2) * P + MvPolynomial.C ((s i true)^2) * Q, fun a => by rw [con_nil, hP, hQ]; simp⟩
theorem rules : Rules c d n (cl c d) where
  pos := pos c d
  none _ _ := rfl
  mix w s a i p q := mix c d a w s i p q
  ask := ask c d
  turn _ _ _ _ := rfl
  quest i j h s a k p q := by
    simp only [con_nil, sym0 c d _ (update a k _)]
    rw [mix c d _ [] a k p q, mix c d _ [] a k p q]; ring
  apart i j h s a := by simp only [c1, pair_i h, pair_j, R_pair]; ring
  one i j h i' j' h' p r y g := by simp only [c1, pair_i h, pair_i h', pair_j, R_pair]
  axis i j h s a b e := by
    have r : ∀ u, R i j (update s i u) a = R i j s a := fun u => R_congr fun l l1 _ => by simp [l1]
    simp only [c1, r, e, update_self, update_of_ne h.symm]; cases b <;> simp [pole, v] <;> ring
  point i j h s a b e e1 e2 := by
    have r : ∀ u, R i j s (update a j u) = R i j s a := fun u => R_congr fun l _ l2 => by simp [l2]
    rw [c1, N c d h, r, e1, e2, update_self, update_of_ne h]; cases b <;> cases e <;> simp [pole, v] <;> ring
  wipe i j h s a b e e1 e2 := by
    have r : ∀ u, R i j (update s i u) a = R i j s a := fun u => R_congr fun l l1 _ => by simp [l1]
    simp only [c1, r, update_self, update_of_ne h.symm, v, cond_true, cond_false]; ring
  used i j k h g ik P Q G e m H s a e1 e2 e3 := by
    rw [con_nil, H _ a (by rw [update_of_ne ik.symm, e1]) e2 e3, H _ a (by rw [update_of_ne g, update_of_ne ik.symm, e1]) e2 e3, mul_sum, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun l _ => ?_
    have u1 : ∀ (t : Dirs n) x y, update (update t k x) i y = update (update t i y) k x := fun t x y => update_comm ik.symm _ _ _
    have u2 : ∀ (t : Dirs n) x y, update (update t k x) j y = update (update t j y) k x := fun t x y => update_comm g _ _ _
    simp only [con_nil, update_of_ne ik, update_of_ne g.symm, u1, u2]; ring
/-- equal counts without acts stay equal in every plan (with weights) -/
theorem carry (w : List (Act n)) : ∀ (s s' : Dirs n) (μ ν : ℝ), (∀ a, μ * cl c d [] s a = ν * cl c d [] s' a) → ∀ a, μ * cl c d w s a = ν * cl c d w s' a := by
  induction w with
  | nil => exact fun _ _ _ _ H => H
  | cons x w ih =>
    intro s s' μ ν H a
    cases x with
    | turn i =>
      have T : ∀ (s a : Dirs n), cl c d [] (update s i (rot c d (s i))) a = cl c d [] s (update a i (v (c * a i false + d * a i true) (-d * a i false + c * a i true))) := fun s a => by
        rw [up0, sym0 c d s, up0]; congr 1
        · simp only [rot, v, cond_true, cond_false]; ring
        · exact prod_congr rfl fun _ _ => by ring
      exact ih _ _ μ ν (fun a => by rw [T, T]; exact H _) a
    | con i j h =>
      have T2 : ∀ (s a : Dirs n), (s i false)^2 * cl c d [] (update s i (v 1 0)) a = cl c d [] s (update a i (v (a i false) 0)) := fun s a => by
        rw [up0, sym0 c d s, up0, ← mul_assoc]; congr 1
        · simp only [v, cond_true, cond_false]; ring
        · exact prod_congr rfl fun _ _ => by ring
      have T3 : ∀ (s a : Dirs n), (s i true)^2 * cl c d [] (update (update s i (v 0 1)) j (sw (s j))) a = cl c d [] s (update (update a i (v 0 (a i true))) j (sw (a j))) := fun s a => by
        have r : R i j (update (update s i (v 0 1)) j (sw (s j))) a = R i j s (update (update a i (v 0 (a i true))) j (sw (a j))) := R_congr fun l l1 l2 => by simp [l1, l2]
        rw [N c d h, N c d h, r]; simp only [update_self, update_of_ne h, v, sw, cond_true, cond_false]; ring
      have k1 := ih (update s i (v 1 0)) (update s' i (v 1 0)) (μ * (s i false)^2) (ν * (s' i false)^2) (fun a => by rw [mul_assoc, mul_assoc, T2, T2]; exact H _) a
      have k2 := ih (update (update s i (v 0 1)) j (sw (s j))) (update (update s' i (v 0 1)) j (sw (s' j))) (μ * (s i true)^2) (ν * (s' i true)^2) (fun a => by rw [mul_assoc, mul_assoc, T3, T3]; exact H _) a
      rw [con_nil, con_nil]; linear_combination k1 + k2
theorem p5 : P5 (n := n) (cl c d) := by
  intro i j h s s' H w a
  have X0 : ∀ a, (s i false)^2 * cl c d [] (update s i (v 1 0)) a = (s i false)^2 * (a i false)^2 * ((s j false * a j false + s j true * a j true)^2 * R i j s a^2) := fun a => by
    have r : R i j (update s i (v 1 0)) a = R i j s a := R_congr fun l l1 _ => by simp [l1]
    rw [N c d h, r, update_self, update_of_ne h.symm]; simp only [v, cond_true, cond_false]; ring
  have Y0 : ∀ a, (s i true)^2 * cl c d [] (update (update s i (v 0 1)) j (sw (s j))) a = (s i true)^2 * (a i true)^2 * ((s j true * a j false + s j false * a j true)^2 * R i j s a^2) := fun a => by
    have r : R i j (update (update s i (v 0 1)) j (sw (s j))) a = R i j s a := R_congr fun l l1 l2 => by simp [l1, l2]
    rw [N c d h, r, update_self, update_of_ne h, update_self]; simp only [v, sw, cond_true, cond_false]; ring
  have dich : (∀ a, (s i false)^2 * cl c d [] (update s i (v 1 0)) a = 0) ∨ (∀ a, (s i true)^2 * cl c d [] (update (update s i (v 0 1)) j (sw (s j))) a = 0) := by
    by_contra hn
    obtain ⟨⟨a1, n1⟩, ⟨a2, n2⟩⟩ := (by simpa only [not_or, not_forall] using hn : (∃ _, _) ∧ (∃ _, _))
    rw [X0] at n1; rw [Y0] at n2
    have m0 : s i false ≠ 0 := fun z => n1 (by rw [z]; ring)
    have m1 : s i true ≠ 0 := fun z => n2 (by rw [z]; ring)
    have m2 : R i j s a1 ≠ 0 := fun z => n1 (by rw [z]; ring)
    have m3 : ¬ (s j false = 0 ∧ s j true = 0) := fun z => n1 (by rw [z.1, z.2]; ring)
    obtain ⟨b, hb1, hb2⟩ : ∃ b : ℝ, s j false + s j true * b ≠ 0 ∧ s j true + s j false * b ≠ 0 := by
      by_cases t : s j false + s j true = 0
      · refine ⟨-1, fun z => m3 ⟨by linarith, by linarith⟩, fun z => m3 ⟨by linarith, by linarith⟩⟩
      · exact ⟨1, fun z => t (by linarith), fun z => t (by linarith)⟩
    have q : ∀ y z : ℝ, (s i false)^2 * y^2 * ((s j false + s j true * b)^2 * R i j s a1^2) + (s i true)^2 * z^2 * ((s j true + s j false * b)^2 * R i j s a1^2)
        = (s' i false * y + s' i true * z)^2 * ((s' j false + s' j true * b)^2 * R i j s' a1^2) := fun y z => by
      have := H (update (update a1 i (v y z)) j (v 1 b))
      have r : ∀ s, R i j s (update (update a1 i (v y z)) j (v 1 b)) = R i j s a1 := fun s => R_congr fun l l1 l2 => by simp [l1, l2]
      rw [con_nil, X0, Y0, N c d h, r, r, update_self, update_of_ne h, update_self] at this
      simp only [v, cond_true, cond_false, mul_one] at this; exact this
    have g1 : 0 < (s i false)^2 * ((s j false + s j true * b)^2 * R i j s a1^2) := by positivity
    have g2 : 0 < (s i true)^2 * ((s j true + s j false * b)^2 * R i j s a1^2) := by positivity
    have q1 := q (s' i true) (-(s' i false))
    have z0 : (s i false)^2 * ((s j false + s j true * b)^2 * R i j s a1^2) * (s' i true)^2 + (s i true)^2 * ((s j true + s j false * b)^2 * R i j s a1^2) * (s' i false)^2 = 0 := by linear_combination q1
    have z1 : s' i false = 0 := by
      by_contra z; have : 0 < (s' i false)^2 := by positivity
      nlinarith [mul_pos g2 this, mul_nonneg g1.le (sq_nonneg (s' i true))]
    have q2 := q 1 0; rw [z1] at q2; nlinarith
  have split2 : ∀ a, cl c d [] s' a = (s i false)^2 * cl c d [] (update s i (v 1 0)) a + (s i true)^2 * cl c d [] (update (update s i (v 0 1)) j (sw (s j))) a := fun a => (H a).symm
  rw [con_nil]
  rcases dich with z | z
  · have k0 := carry c d w (update s i (v 1 0)) s' ((s i false)^2) 0 (fun a => by rw [z]; ring) a
    have k1 := carry c d w (update (update s i (v 0 1)) j (sw (s j))) s' ((s i true)^2) 1 (fun a => by rw [split2, z]; ring) a
    linear_combination k0 + k1
  · have k0 := carry c d w (update (update s i (v 0 1)) j (sw (s j))) s' ((s i true)^2) 0 (fun a => by rw [z]; ring) a
    have k1 := carry c d w (update s i (v 1 0)) s' ((s i false)^2) 1 (fun a => by rw [split2, z]; ring) a
    linear_combination k0 + k1
/-- **All rules and P5, and not quantum**: the value counted is 1, and one count (2 against 4 and 0) contradicts both conclusions of `Bridge.bridge` -/
theorem lossy {i j k : Fin n} (h : i ≠ j) (g : k ≠ j) (ik : i ≠ k) {r : ℝ} (hr : r^2 = 3/4) :
    Rules c d n (cl c d) ∧ P5 (n := n) (cl c d) ∧ uncopied (cl (n := n) c d) i j k h g r = 1 ∧
    ¬ (∀ w (s a : Dirs n), cl c d w s a = (amp c d w s a)^2) ∧ ¬ (∀ w (s a : Dirs n), cl c d w s a = (amp c (-d) w (fl s) (fl a))^2) := by
  have T : Table (n := n) (cl c d) 1 0 0 0 0 0 0 := fun i j h s x => by rw [c1]; simp only [Full.B]; ring
  have rr : ∀ p r y g : Bool → ℝ, R i j (fl (pair i j p r)) (fl (pair i j y g)) = 1 := fun p r y g =>
    prod_eq_one fun k hk => by simp only [fl]; rw [pair_o _ _ (off hk).1 (off hk).2, pair_o _ _ (off hk).1 (off hk).2]; simp [v]
  refine ⟨rules c d, p5 c d, ?_, fun q => ?_, fun q => ?_⟩
  · rw [counted (rules c d) T h g ik hr, Full.value _ _ _ _ _ _ _ _ hr]; ring
  · have := q [.con i j h] (pair i j (v 1 1) (v 1 0)) (pair i j (v 1 1) (v 1 1))
    rw [c1, amp_con h, R_pair] at this; simp [pair_i h, pair_j, v] at this; norm_num at this
  · have := q [.con i j h] (pair i j (v 1 1) (v 1 0)) (pair i j (v 1 1) (v 1 1))
    rw [c1, amp_con h, R_pair, rr] at this; simp [fl, pair_i h, pair_j, v] at this
end LXLossy
#print axioms LXLossy.lossy
