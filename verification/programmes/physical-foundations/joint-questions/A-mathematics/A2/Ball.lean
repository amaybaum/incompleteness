import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
/-! # Three comparisons read in one run
A run space is any finite type: it may carry any further hidden or joint content.  Readings are Bool, `true` = agree (+1).
Profile of a carrier: the averages (x, y, z) of its three single questions.  Nothing says that the profile is the whole state. -/
open Finset
namespace Ball
def sg (b : Bool) : ℝ := if b then 1 else -1
@[simp] theorem sgt : sg true = 1 := rfl
@[simp] theorem sgf : sg false = -1 := rfl
structure Dist (A : Type) [Fintype A] where
  p : A → ℝ
  nn : ∀ x, 0 ≤ p x
  one : ∑ x, p x = 1
variable {A : Type} [Fintype A]
def Dist.mean (d : Dist A) (g : A → ℝ) : ℝ := ∑ x, d.p x * g x
theorem Dist.mono (d : Dist A) {g h : A → ℝ} (k : ∀ x, d.p x ≠ 0 → g x ≤ h x) : d.mean g ≤ d.mean h :=
  Finset.sum_le_sum fun x _ => by
    by_cases e : d.p x = 0
    · simp [e]
    · exact mul_le_mul_of_nonneg_left (k x e) (d.nn x)
theorem Dist.mean_add (d : Dist A) (g h : A → ℝ) : d.mean (fun x => g x + h x) = d.mean g + d.mean h := by
  simp [Dist.mean, mul_add, sum_add_distrib]
theorem Dist.mean_mul (d : Dist A) (c : ℝ) (g : A → ℝ) : d.mean (fun x => c * g x) = c * d.mean g := by
  simp only [Dist.mean, mul_sum]; exact sum_congr rfl fun _ _ => by ring
theorem Dist.mean_const (d : Dist A) (c : ℝ) : d.mean (fun _ => c) = c := by
  simp [Dist.mean, ← sum_mul, d.one]
/-- the three comparisons of one run -/
structure Read (A : Type) where
  a : A → Bool
  b : A → Bool
  c : A → Bool
variable (d : Dist A) (r : Read A)
/-- chance that all three agree -/
def full : ℝ := d.mean fun x => if r.a x && r.b x && r.c x then 1 else 0
/-- **One run.** The averages of the three comparisons add up to at most 1 + 2·(chance of full agreement). Any dependence. -/
theorem one_run : d.mean (fun x => sg (r.a x)) + d.mean (fun x => sg (r.b x)) + d.mean (fun x => sg (r.c x)) ≤ 1 + 2 * full d r := by
  have := d.mono (g := fun x => sg (r.a x) + sg (r.b x) + sg (r.c x)) (h := fun x => 1 + 2 * (if r.a x && r.b x && r.c x then 1 else 0))
    (fun x _ => by cases r.a x <;> cases r.b x <;> cases r.c x <;> norm_num)
  rwa [d.mean_add, d.mean_add, d.mean_add, d.mean_const, d.mean_mul] at this
/-- the run never shows full agreement -/
def NoFull : Prop := ∀ x, d.p x ≠ 0 → ¬ (r.a x = true ∧ r.b x = true ∧ r.c x = true)
theorem full_zero (h : NoFull d r) : full d r = 0 := by
  unfold full Dist.mean
  refine sum_eq_zero fun x _ => ?_
  by_cases e : d.p x = 0
  · simp [e]
  · have := h x e; cases ha : r.a x <;> cases hb : r.b x <;> cases hc : r.c x <;> simp_all
/-- averages of the comparisons are (u, v, w) -/
def Means (u v w : ℝ) : Prop := d.mean (fun x => sg (r.a x)) = u ∧ d.mean (fun x => sg (r.b x)) = v ∧ d.mean (fun x => sg (r.c x)) = w
/-- **Two equal independent copies, sum rule, never full agreement ⇒ the profile lies in the ball.**
No other outcome, no sign for the other outcomes, no local tomography. -/
theorem ball {x y z : ℝ} (m : Means d r (x*x) (y*y) (z*z)) (h : NoFull d r) : x^2 + y^2 + z^2 ≤ 1 := by
  have := one_run d r; rw [full_zero d r h, m.1, m.2.1, m.2.2] at this; nlinarith
theorem pair_bound {x y z x' y' z' : ℝ} (m : Means d r (x*x') (y*y') (z*z')) (h : NoFull d r) : x*x' + y*y' + z*z' ≤ 1 := by
  have := one_run d r; rw [full_zero d r h, m.1, m.2.1, m.2.2] at this; linarith
/-- **With errors.** π: chance of full agreement; δ: total shortfall of the three averages against the products; the two copies differ by η in the sum of squares. -/
theorem robust {x y z x' y' z' π δ η : ℝ} (f : full d r ≤ π)
    (m : x*x' + y*y' + z*z' - δ ≤ d.mean (fun x => sg (r.a x)) + d.mean (fun x => sg (r.b x)) + d.mean (fun x => sg (r.c x)))
    (n : (x-x')^2 + (y-y')^2 + (z-z')^2 ≤ η) : (x^2+y^2+z^2) + (x'^2+y'^2+z'^2) ≤ 2 * (1 + 2*π + δ) + η := by
  have := one_run d r; nlinarith
/-- comparisons of visibility v (averages v·x² and so on) -/
theorem visibility {x y z v : ℝ} (m : Means d r (v*(x*x)) (v*(y*y)) (v*(z*z))) (h : NoFull d r) : v * (x^2+y^2+z^2) ≤ 1 := by
  have := one_run d r; rw [full_zero d r h, m.1, m.2.1, m.2.2] at this; nlinarith

/-! ## Exactly which averages an odd or even triple can have -/
/-- a run distribution on the eight patterns -/
abbrev Pat := Bool × Bool × Bool
def proj : Read Pat := ⟨fun t => t.1, fun t => t.2.1, fun t => t.2.2⟩
/-- product of the three signs is σ in every run -/
def Sgn (σ : ℝ) : Prop := ∀ x, d.p x ≠ 0 → sg (r.a x) * sg (r.b x) * sg (r.c x) = σ
def Four (σ u v w : ℝ) : Prop := 0 ≤ 1 + σ*(u + v + w) ∧ 0 ≤ 1 + σ*(u - v - w) ∧ 0 ≤ 1 + σ*(-u + v - w) ∧ 0 ≤ 1 + σ*(-u - v + w)
/-- necessary: the four pattern chances are not negative -/
theorem four_of_sgn {σ u v w : ℝ} (hσ : σ = 1 ∨ σ = -1) (m : Means d r u v w) (h : Sgn d r σ) : Four σ u v w := by
  have key : ∀ (e f g : ℝ), (∀ t : Pat, sg t.1 * sg t.2.1 * sg t.2.2 = σ → 0 ≤ 1 + σ*(e * sg t.1 + f * sg t.2.1 + g * sg t.2.2)) →
      0 ≤ 1 + σ*(e*u + f*v + g*w) := by
    intro e f g hh
    have := d.mono (g := fun _ => 0) (h := fun x => 1 + ((σ*e) * sg (r.a x) + ((σ*f) * sg (r.b x) + (σ*g) * sg (r.c x))))
      (fun x hx => by have := hh (r.a x, r.b x, r.c x) (h x hx); simp only at this; linarith)
    rw [d.mean_const, d.mean_add, d.mean_const, d.mean_add, d.mean_add, d.mean_mul, d.mean_mul, d.mean_mul, m.1, m.2.1, m.2.2] at this
    linarith
  refine ⟨?_, ?_, ?_, ?_⟩
  · have := key 1 1 1 (by rintro ⟨a, b, c⟩; rcases hσ with rfl | rfl <;> cases a <;> cases b <;> cases c <;> norm_num); linarith
  · have := key 1 (-1) (-1) (by rintro ⟨a, b, c⟩; rcases hσ with rfl | rfl <;> cases a <;> cases b <;> cases c <;> norm_num); linarith
  · have := key (-1) 1 (-1) (by rintro ⟨a, b, c⟩; rcases hσ with rfl | rfl <;> cases a <;> cases b <;> cases c <;> norm_num); linarith
  · have := key (-1) (-1) 1 (by rintro ⟨a, b, c⟩; rcases hσ with rfl | rfl <;> cases a <;> cases b <;> cases c <;> norm_num); linarith
/-- sufficient: an explicit distribution -/
noncomputable def made (σ u v w : ℝ) (hσ : σ = 1 ∨ σ = -1) (h : Four σ u v w) : Dist Pat where
  p t := if sg t.1 * sg t.2.1 * sg t.2.2 = σ then (1 + sg t.1 * u + sg t.2.1 * v + sg t.2.2 * w) / 4 else 0
  nn := by
    obtain ⟨h1, h2, h3, h4⟩ := h
    rintro ⟨a, b, c⟩
    rcases hσ with rfl | rfl <;> cases a <;> cases b <;> cases c <;> norm_num <;> linarith
  one := by rcases hσ with rfl | rfl <;> simp [Fintype.sum_prod_type] <;> norm_num <;> ring
theorem made_ok (σ u v w : ℝ) (hσ : σ = 1 ∨ σ = -1) (h : Four σ u v w) :
    Means (made σ u v w hσ h) proj u v w ∧ Sgn (made σ u v w hσ h) proj σ := by
  constructor
  · rcases hσ with rfl | rfl <;> refine ⟨?_, ?_, ?_⟩ <;> simp [Dist.mean, made, proj, Fintype.sum_prod_type] <;> norm_num <;> ring
  · intro t ht; by_contra c; exact ht (by simp only [made, proj] at c ⊢; rw [if_neg c])

/-- "Comparable with sign σ": some run distribution on the eight patterns has sign σ in each run and obeys the sum rule -/
def Comparable (σ : ℝ) (s t : ℝ × ℝ × ℝ) : Prop := ∃ d : Dist Pat, Means d proj (s.1*t.1) (s.2.1*t.2.1) (s.2.2*t.2.2) ∧ Sgn d proj σ
def nsq (s : ℝ × ℝ × ℝ) : ℝ := s.1^2 + s.2.1^2 + s.2.2^2
theorem comparable_iff {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) (s t) : Comparable σ s t ↔ Four σ (s.1*t.1) (s.2.1*t.2.1) (s.2.2*t.2.2) :=
  ⟨fun ⟨d, m, h⟩ => four_of_sgn d proj hσ m h, fun h => ⟨made _ _ _ _ hσ h, made_ok _ _ _ _ hσ h⟩⟩
/-- **The odd comparison says exactly the same as the ball.** For any set of preparations. Left to right only equal copies are used. -/
theorem odd_iff_ball (K : Set (ℝ × ℝ × ℝ)) : (∀ s ∈ K, ∀ t ∈ K, Comparable (-1) s t) ↔ ∀ s ∈ K, nsq s ≤ 1 := by
  constructor
  · intro h s hs
    have := ((comparable_iff (Or.inr rfl) s s).1 (h s hs s hs)).1
    unfold nsq; nlinarith
  · rintro h ⟨x, y, z⟩ hs ⟨x', y', z'⟩ ht
    have a := h _ hs; have b := h _ ht
    refine (comparable_iff (Or.inr rfl) _ _).2 ?_
    unfold nsq at a b; simp only at a b
    refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only
    · nlinarith [sq_nonneg (x-x'), sq_nonneg (y-y'), sq_nonneg (z-z')]
    · nlinarith [sq_nonneg (x-x'), sq_nonneg (y+y'), sq_nonneg (z+z')]
    · nlinarith [sq_nonneg (x+x'), sq_nonneg (y-y'), sq_nonneg (z+z')]
    · nlinarith [sq_nonneg (x+x'), sq_nonneg (y+y'), sq_nonneg (z-z')]
/-- **Either sign will do if every preparation has an opposite one.** -/
theorem either_sign_iff_ball (K : Set (ℝ × ℝ × ℝ)) (op : ∀ s ∈ K, ((-s.1, -s.2.1, -s.2.2) : ℝ × ℝ × ℝ) ∈ K) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1) :
    (∀ s ∈ K, ∀ t ∈ K, Comparable σ s t) ↔ ∀ s ∈ K, nsq s ≤ 1 := by
  rcases hσ with rfl | rfl
  swap
  · exact odd_iff_ball K
  constructor
  · intro h s hs
    have := ((comparable_iff (Or.inl rfl) s _).1 (h s hs _ (op s hs))).1
    unfold nsq; simp only at this; nlinarith
  · intro h s hs t ht
    have := (comparable_iff (Or.inr rfl) s _).1 (((odd_iff_ball K).2 h) s hs _ (op t ht))
    refine (comparable_iff (Or.inl rfl) s t).2 ?_
    obtain ⟨a, b, c, e⟩ := this; simp only at a b c e
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
/-- Different preparations only, never one against itself: enough if mixtures of two preparations can be made. -/
theorem different_and_mixing {x y z x' y' z' : ℝ}
    (h : ∀ e : ℝ, 0 < e → e ≤ 1 → x*((1-e)*x+e*x') + y*((1-e)*y+e*y') + z*((1-e)*z+e*z') ≤ 1) : x^2+y^2+z^2 ≤ 1 := by
  by_contra c
  rw [not_le] at c
  set N := x^2+y^2+z^2 with hN
  set q := x*x'+y*y'+z*z' with hq
  have f : ∀ e : ℝ, 0 < e → e ≤ 1 → (1-e)*N + e*q ≤ 1 := fun e a b => by have := h e a b; rw [hN, hq]; nlinarith
  have q1 : q ≤ 1 := by have := f 1 one_pos le_rfl; linarith
  have pos : 0 < 2*(N - q) := by linarith
  have := f ((N-1)/(2*(N-q))) (by apply div_pos <;> linarith) (by rw [div_le_one pos]; linarith)
  have ne : N - q ≠ 0 := by linarith
  have e : (1 - (N-1)/(2*(N-q)))*N + (N-1)/(2*(N-q))*q = N - (N-1)/2 := by
    have : (N-1)/(2*(N-q))*(N-q) = (N-1)/2 := by field_simp
    linear_combination -this
  rw [e] at this; linarith

/-! ## One removed assumption at a time -/
/-- even sign, equal copies: all three questions certain -/
theorem even_corner : Comparable 1 (1,1,1) (1,1,1) := (comparable_iff (Or.inl rfl) _ _).2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩
/-- even sign, nothing certain, still outside the ball; the copy and any mixture with (0,0,0) fit -/
theorem even_uncertain : Comparable 1 (9/10,9/10,9/10) (9/10,9/10,9/10) ∧ 1 < nsq (9/10,9/10,9/10) :=
  ⟨(comparable_iff (Or.inl rfl) _ _).2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩, by norm_num [nsq]⟩
/-- no sign rule: independent comparisons of ordinary carriers, every point of the cube with every other -/
theorem no_sign (s t : ℝ × ℝ × ℝ) (h : ∀ u ∈ [s.1*t.1, s.2.1*t.2.1, s.2.2*t.2.2], -1 ≤ u ∧ u ≤ 1) :
    ∃ d : Dist Pat, Means d proj (s.1*t.1) (s.2.1*t.2.1) (s.2.2*t.2.2) := by
  obtain ⟨u, hu⟩ : ∃ u, u = s.1*t.1 := ⟨_, rfl⟩
  obtain ⟨v, hv⟩ : ∃ v, v = s.2.1*t.2.1 := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = s.2.2*t.2.2 := ⟨_, rfl⟩
  rw [← hu, ← hv, ← hw] at h ⊢
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at h
  obtain ⟨⟨a, a'⟩, ⟨b, b'⟩, c, c'⟩ := h
  refine ⟨⟨fun t => (1 + sg t.1*u)/2 * ((1 + sg t.2.1*v)/2) * ((1 + sg t.2.2*w)/2), ?_, ?_⟩, ?_, ?_, ?_⟩
  · rintro ⟨i, j, k⟩
    refine mul_nonneg (mul_nonneg ?_ ?_) ?_
    · cases i <;> simp <;> linarith
    · cases j <;> simp <;> linarith
    · cases k <;> simp <;> linarith
  all_goals simp [Dist.mean, proj, Fintype.sum_prod_type]; ring
/-- sign rule broken with chance π: the bound 1 + 2π is reached -/
theorem average_sharp {π : ℝ} (h0 : 0 ≤ π) (h1 : π ≤ 1) : ∃ d : Dist Pat, full d proj = π ∧
    Means d proj ((1+2*π)/3) ((1+2*π)/3) ((1+2*π)/3) := by
  refine ⟨⟨fun t => if t = (true,true,true) then π else if t = (true,true,false) ∨ t = (true,false,true) ∨ t = (false,true,true) then (1-π)/3 else 0, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro t; split_ifs <;> linarith
  all_goals simp [full, Dist.mean, proj, Fintype.sum_prod_type]; try ring
/-- **Without independence** only this is left: each comparison agrees in the average with "both asked singly in one run", x is the average on both carriers. -/
theorem dependent {x y z u v w : ℝ} (m : Means d r u v w) (h : NoFull d r)
    (hu : 2*|x| - 1 ≤ u) (hv : 2*|y| - 1 ≤ v) (hw : 2*|z| - 1 ≤ w) : |x| + |y| + |z| ≤ 2 := by
  have := one_run d r; rw [full_zero d r h, m.1, m.2.1, m.2.2] at this; linarith
/-- the premise of `dependent`: two ±1 answers with the same average x have a product of average at least 2|x| − 1 -/
theorem same_average (a b : A → Bool) {x : ℝ} (ha : d.mean (fun t => sg (a t)) = x) (hb : d.mean (fun t => sg (b t)) = x) :
    2*|x| - 1 ≤ d.mean (fun t => sg (a t) * sg (b t)) := by
  have p := d.mono (g := fun t => sg (a t) + (sg (b t) + -1)) (h := fun t => sg (a t) * sg (b t)) (fun t _ => by cases a t <;> cases b t <;> norm_num)
  have q := d.mono (g := fun t => (-1)*sg (a t) + ((-1)*sg (b t) + -1)) (h := fun t => sg (a t) * sg (b t)) (fun t _ => by cases a t <;> cases b t <;> norm_num)
  simp only [d.mean_add, d.mean_mul, d.mean_const, ha, hb] at p q
  rcases abs_cases x with ⟨e, _⟩ | ⟨e, _⟩ <;> rw [e] <;> linarith
/-- ... and it is reached outside the ball: averages (2/3,2/3,2/3), all three comparisons of average 1/3, odd sign -/
theorem dependent_example : ∃ d : Dist Pat, Means d proj (1/3) (1/3) (1/3) ∧ Sgn d proj (-1) ∧ (1:ℝ) < nsq (2/3,2/3,2/3) ∧ 2*|(2/3:ℝ)| - 1 ≤ 1/3 :=
  ⟨made (-1) (1/3) (1/3) (1/3) (Or.inr rfl) ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩,
   (made_ok _ _ _ _ _ _).1, (made_ok _ _ _ _ _ _).2, by norm_num [nsq], by rw [abs_of_pos] <;> norm_num⟩
/-- two different fixed preparations, never equal ones: outside the ball although compared with odd sign -/
theorem different_only : Comparable (-1) (1,1,0) (0,0,0) ∧ 1 < nsq (1,1,0) :=
  ⟨(comparable_iff (Or.inr rfl) _ _).2 ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩, by norm_num [nsq]⟩
/-- two comparisons only: the whole square with itself -/
theorem two_only {x z x' z' : ℝ} (a : |x*x'| ≤ 1) (b : |z*z'| ≤ 1) : ∃ d : Dist (Bool × Bool), d.mean (fun t => sg t.1) = x*x' ∧ d.mean (fun t => sg t.2) = z*z' := by
  obtain ⟨a, a'⟩ := abs_le.1 a; obtain ⟨b, b'⟩ := abs_le.1 b
  refine ⟨⟨fun t => (1 + sg t.1*(x*x'))/2 * ((1 + sg t.2*(z*z'))/2), ?_, ?_⟩, ?_, ?_⟩
  · rintro ⟨i, j⟩
    refine mul_nonneg ?_ ?_
    · cases i <;> simp <;> linarith
    · cases j <;> simp <;> linarith
  all_goals simp [Dist.mean, Fintype.sum_prod_type]; ring

/-! ## What the ball then gives about single questions -/
/-- one question certain ⇒ the other two are fair coins -/
theorem exclusion {x y z : ℝ} (b : x^2+y^2+z^2 ≤ 1) (c : x = 1 ∨ x = -1) : y = 0 ∧ z = 0 := by
  have : x^2 = 1 := by rcases c with rfl | rfl <;> norm_num
  exact ⟨by nlinarith [sq_nonneg y, sq_nonneg z], by nlinarith [sq_nonneg y, sq_nonneg z]⟩
/-- a profile on the sphere isn't a mixture of other profiles in the ball (content of R2 for local readings) -/
theorem sphere_sharp {x y z a b c a' b' c' p : ℝ} (s : x^2+y^2+z^2 = 1) (u : a^2+b^2+c^2 ≤ 1) (v : a'^2+b'^2+c'^2 ≤ 1) (p0 : 0 < p) (p1 : p < 1)
    (hx : x = p*a+(1-p)*a') (hy : y = p*b+(1-p)*b') (hz : z = p*c+(1-p)*c') : a = x ∧ b = y ∧ c = z := by
  have i : p*(1-p)*((a-a')^2+(b-b')^2+(c-c')^2) = p*(a^2+b^2+c^2) + (1-p)*(a'^2+b'^2+c'^2) - (x^2+y^2+z^2) := by rw [hx, hy, hz]; ring
  have j : p*(1-p)*((a-a')^2+(b-b')^2+(c-c')^2) ≤ 0 := by rw [i, s]; nlinarith
  have pp : 0 < p*(1-p) := mul_pos p0 (by linarith)
  have k : (a-a')^2+(b-b')^2+(c-c')^2 ≤ 0 := by by_contra q; rw [not_le] at q; linarith [mul_pos pp q]
  have e1 : a = a' := by nlinarith [sq_nonneg (a-a'), sq_nonneg (b-b'), sq_nonneg (c-c')]
  have e2 : b = b' := by nlinarith [sq_nonneg (a-a'), sq_nonneg (b-b'), sq_nonneg (c-c')]
  have e3 : c = c' := by nlinarith [sq_nonneg (a-a'), sq_nonneg (b-b'), sq_nonneg (c-c')]
  subst e1 e2 e3; exact ⟨by rw [hx]; ring, by rw [hy]; ring, by rw [hz]; ring⟩
/-- **Repeatable comparisons make links** (content of R4): mixtures of products of ball profiles have |E XX| + |E ZZ| ≤ 1; after a repeatable joint comparison it is 2. -/
theorem products_weak {I : Type} [Fintype I] (q : Dist I) (x z x' z' : I → ℝ) (b : ∀ i, (x i)^2+(z i)^2 ≤ 1) (b' : ∀ i, (x' i)^2+(z' i)^2 ≤ 1) :
    |q.mean fun i => x i * x' i| + |q.mean fun i => z i * z' i| ≤ 1 := by
  have h : ∀ e f : ℝ, e^2 = 1 → f^2 = 1 → e * (q.mean fun i => x i * x' i) + f * (q.mean fun i => z i * z' i) ≤ 1 := by
    intro e f he hf
    rw [← q.mean_mul, ← q.mean_mul, ← q.mean_add, ← q.mean_const 1]
    exact q.mono fun i _ => by nlinarith [b i, b' i, sq_nonneg (e*x i - x' i), sq_nonneg (f*z i - z' i)]
  have h1 := h 1 1 (by norm_num) (by norm_num); have h2 := h 1 (-1) (by norm_num) (by norm_num)
  have h3 := h (-1) 1 (by norm_num) (by norm_num); have h4 := h (-1) (-1) (by norm_num) (by norm_num)
  rcases abs_cases (q.mean fun i => x i * x' i) with ⟨e, _⟩ | ⟨e, _⟩ <;> rcases abs_cases (q.mean fun i => z i * z' i) with ⟨f, _⟩ | ⟨f, _⟩ <;> rw [e, f] <;> linarith
/-- **Exclusion in certainty isn't yet incompatibility.** Suppose one reading gives X and Z of ONE carrier together, affine in the profile
(`h` is the average of the product), and the certain states of X and Z are preparable.  Then a state with y = 0 has |x| + |z| ≤ 1.
On the octahedron such a reading exists. -/
theorem joint_reading {α β γ δ x z : ℝ}
    (pos : ∀ s ∈ [((1:ℝ),(0:ℝ),(0:ℝ)), (-1,0,0), (0,0,1), (0,0,-1), (x,0,z)], ∀ a ∈ [(1:ℝ),-1], ∀ b ∈ [(1:ℝ),-1],
      0 ≤ 1 + a*s.1 + b*s.2.2 + a*b*(α + β*s.1 + γ*s.2.1 + δ*s.2.2)) : |x| + |z| ≤ 1 := by
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at pos
  obtain ⟨⟨⟨_, _⟩, ⟨_, _⟩⟩, ⟨⟨_, _⟩, ⟨_, _⟩⟩, ⟨⟨_, _⟩, ⟨_, _⟩⟩, ⟨⟨_, _⟩, ⟨_, _⟩⟩, ⟨⟨_, _⟩, ⟨_, _⟩⟩⟩ := pos
  have hα : α = 0 := by linarith
  have hβ : β = 0 := by linarith
  have hδ : δ = 0 := by linarith
  subst hα hβ hδ
  rcases abs_cases x with ⟨e, _⟩ | ⟨e, _⟩ <;> rcases abs_cases z with ⟨f, _⟩ | ⟨f, _⟩ <;> rw [e, f] <;> linarith
theorem octahedron_reads_all {x y z : ℝ} (h : |x| + |y| + |z| ≤ 1) (a b c : Bool) : 0 ≤ (1 + sg a*x + sg b*y + sg c*z)/8 := by
  have := neg_abs_le x; have := le_abs_self x; have := neg_abs_le y; have := le_abs_self y; have := neg_abs_le z; have := le_abs_self z
  cases a <;> cases b <;> cases c <;> simp <;> linarith

/-! ## Any number of carriers: two copies of an n-body preparation, compared carrier by carrier -/
/-- `w p`: average of the product of single answers for the word p (0 = not asked).  `c ω i j`: comparison j of carrier i in run ω.
Sum rule for words.  Then the squares of ALL 4ⁿ words add up to at most 2ⁿ. -/
theorem copies_any_number {n : ℕ} (c : A → Fin n → Fin 4 → ℝ) (w : (Fin n → Fin 4) → ℝ)
    (c0 : ∀ ω i, c ω i 0 = 1) (c1 : ∀ ω i j, c ω i j = 1 ∨ c ω i j = -1) (nf : ∀ ω i, ¬ (c ω i 1 = 1 ∧ c ω i 2 = 1 ∧ c ω i 3 = 1))
    (sum : ∀ p, d.mean (fun ω => ∏ i, c ω i (p i)) = w p * w p) : ∑ p, (w p)^2 ≤ 2^n := by
  have e : ∑ p, (w p)^2 = d.mean fun ω => ∏ i, ∑ j, c ω i j := by
    simp_rw [Finset.prod_univ_sum, Fintype.piFinset_univ]
    simp_rw [pow_two, ← sum]; unfold Dist.mean; simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
  rw [e, ← d.mean_const (2^n)]
  refine d.mono fun ω _ => ?_
  have b : ∀ i, |∑ j, c ω i j| ≤ 2 := by
    intro i; have := nf ω i
    rw [Fin.sum_univ_four, c0]
    rcases c1 ω i 1 with h1 | h1 <;> rcases c1 ω i 2 with h2 | h2 <;> rcases c1 ω i 3 with h3 | h3 <;> simp_all <;> norm_num
  calc ∏ i, ∑ j, c ω i j ≤ |∏ i, ∑ j, c ω i j| := le_abs_self _
    _ = ∏ i, |∑ j, c ω i j| := Finset.abs_prod _ _
    _ ≤ ∏ _i : Fin n, (2:ℝ) := Finset.prod_le_prod (fun _ _ => abs_nonneg _) fun i _ => b i
    _ = 2^n := by simp
#print axioms odd_iff_ball
#print axioms either_sign_iff_ball
#print axioms copies_any_number
#print axioms joint_reading
#print axioms products_weak
#print axioms average_sharp
#print axioms dependent_example
#print axioms robust
#print axioms sphere_sharp
#print axioms different_and_mixing
#print axioms no_sign
end Ball
