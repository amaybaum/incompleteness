/- B1.  WHEN DO DIFFERENT SPREADS STAY DIFFERENT FOR EVERYBODY?  Theorem 1: a reading whose trace on the body can be taken back, or made as small as wanted.
Lean with Mathlib.  X: contents of the body.  D: contents of the device, any unknown part included.  μ, ν: spreads over X. -/
import Mathlib.Algebra.Algebra.Subalgebra.Basic
import Mathlib.Algebra.Algebra.Pi
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity
open Finset
namespace Alike
set_option linter.unusedSectionVars false
variable {X D : Type} [Fintype X] [Fintype D] [DecidableEq X] [DecidableEq D]

/-! ### Products fix everything except lumping -/
/-- If all products of countable chances agree, then μ and ν have the same weight on every set of contents that no single chance tells apart. -/
theorem products_fix (C : Set (X → ℝ)) (μ ν : X → ℝ)
    (h : ∀ l : List (X → ℝ), (∀ p ∈ l, p ∈ C) → ∑ x, μ x * l.prod x = ∑ x, ν x * l.prod x) (x₀ : X) [DecidablePred fun y => ∀ p ∈ C, p y = p x₀] :
    ∑ y with (∀ p ∈ C, p y = p x₀), μ y = ∑ y with (∀ p ∈ C, p y = p x₀), ν y := by
  classical
  let L : (X → ℝ) →ₗ[ℝ] ℝ := ∑ x, (μ x - ν x) • LinearMap.proj x
  have Lf : ∀ f, L f = ∑ x, (μ x - ν x) * f x := by intro f; simp [L]
  have zero : ∀ f ∈ Algebra.adjoin ℝ C, L f = 0 := by
    intro f hf
    have : f ∈ Submodule.span ℝ (Submonoid.closure C : Set (X → ℝ)) := by rw [← Algebra.adjoin_eq_span]; exact hf
    refine Submodule.span_induction (p := fun f _ => L f = 0) ?_ (by simp) (fun a b _ _ p q => by simp [p, q]) (fun c a _ p => by simp [p]) this
    intro g hg
    obtain ⟨l, hl, rfl⟩ := Submonoid.exists_list_of_mem_closure hg
    rw [Lf]; simp only [sub_mul, Finset.sum_sub_distrib, h l hl, sub_self]
  have sep : ∀ y, ∃ f ∈ Algebra.adjoin ℝ C, (∀ z, (∀ p ∈ C, p z = p x₀) → f z = 1) ∧ ((¬ ∀ p ∈ C, p y = p x₀) → f y = 0) := by
    intro y
    by_cases k : ∀ p ∈ C, p y = p x₀
    · exact ⟨1, one_mem _, by simp, fun n => (n k).elim⟩
    · push Not at k; obtain ⟨p, pc, ne⟩ := k
      have ne' : p x₀ - p y ≠ 0 := sub_ne_zero.2 (Ne.symm ne)
      refine ⟨(p x₀ - p y)⁻¹ • (p - algebraMap ℝ (X → ℝ) (p y)), ?_, ?_, ?_⟩
      · exact Subalgebra.smul_mem _ (sub_mem (Algebra.subset_adjoin pc) (Subalgebra.algebraMap_mem _ _)) _
      · intro z hz; simp [Pi.algebraMap_apply, hz p pc, ne']
      · intro _; simp [Pi.algebraMap_apply]
  choose F Fm F1 F0 using sep
  have key := zero (∏ y, F y) (Subalgebra.prod_mem _ fun y _ => Fm y)
  have ind : ∀ z, (∏ y, F y) z = if (∀ p ∈ C, p z = p x₀) then 1 else 0 := by
    intro z; rw [Finset.prod_apply]; split_ifs with k
    · exact Finset.prod_eq_one fun y _ => F1 y z k
    · exact Finset.prod_eq_zero (Finset.mem_univ z) (F0 z k)
  rw [Lf] at key; simp only [ind, mul_ite, mul_one, mul_zero] at key
  rw [← Finset.sum_filter, Finset.sum_sub_distrib] at key
  linarith
/-- if each two contents differ in some chance, then the spreads are equal -/
theorem products_equal (C : Set (X → ℝ)) (μ ν : X → ℝ)
    (h : ∀ l : List (X → ℝ), (∀ p ∈ l, p ∈ C) → ∑ x, μ x * l.prod x = ∑ x, ν x * l.prod x) (sep : ∀ x y, x ≠ y → ∃ p ∈ C, p x ≠ p y) : μ = ν := by
  classical
  funext x
  have k := products_fix C μ ν h x
  have e : (univ.filter fun y => ∀ p ∈ C, p y = p x) = {x} := by
    ext y; simp only [mem_filter, mem_univ, true_and, mem_singleton]
    constructor
    · intro p; by_contra n; obtain ⟨r, rc, q⟩ := sep y x n; exact q (p r rc)
    · intro e; subst e; simp
  rw [e] at k; simpa using k

/-! ### Readings -/
/-- a reading: fresh device with spread ξ (sharp or blurred), contact T, chance q that 'yes' gets noted (0 or 1 if the contents settle it),
then any further act `back`.  Neither needs to be one-to-one; the device may end up anywhere. -/
structure Reading (X D : Type) where
  ξ : D → ℝ
  T : X × D → X × D
  q : X × D → ℝ
  back : X × D → X × D
/-- where the body ends up -/
def fin (r : Reading X D) (x : X) (d : D) : X := (r.back (r.T (x, d))).1
/-- chance of 'yes' for body contents x -/
def resp (r : Reading X D) (x : X) : ℝ := ∑ d, r.ξ d * r.q (r.T (x, d))
/-- weights over the body's contents after the reading, in the runs with 'yes' -/
def step (r : Reading X D) (μ : X → ℝ) (y : X) : ℝ := ∑ x, ∑ d, μ x * (r.ξ d * r.q (r.T (x, d))) * (if fin r x d = y then 1 else 0)
/-- chance that all readings of the list, made one after another on the SAME body, are noted 'yes' -/
def count : List (Reading X D) → (X → ℝ) → ℝ
  | [], μ => ∑ x, μ x
  | r :: l, μ => count l (step r μ)
/-- the body's contents come home, for every device content that occurs -/
def Home (r : Reading X D) : Prop := ∀ x d, r.ξ d ≠ 0 → fin r x d = x
theorem step_home {r : Reading X D} (k : Home r) (μ : X → ℝ) : step r μ = fun x => μ x * resp r x := by
  funext y; simp only [resp]
  have e : step r μ y = ∑ x, ∑ d, μ x * (r.ξ d * r.q (r.T (x, d))) * (if x = y then 1 else 0) := by
    unfold step; refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun d _ => ?_
    by_cases z : r.ξ d = 0
    · simp [z]
    · rw [k x d z]
  rw [e, Finset.sum_eq_single y]
  · simp [Finset.mul_sum]
  · intro b _ h; simp [h]
  · simp
theorem count_home (l : List (Reading X D)) (k : ∀ r ∈ l, Home r) : ∀ μ : X → ℝ, count l μ = ∑ x, μ x * (l.map resp).prod x := by
  induction l with
  | nil => intro μ; simp [count]
  | cons r l ih => intro μ; simp only [count, step_home (k r (by simp)), ih fun r m => k r (by simp [m]), List.map_cons, List.prod_cons, Pi.mul_apply, mul_assoc]
/-- **Theorem 1.**  C: readings after which the body can be brought home.  If μ and ν give the same count for every finite row of them, they have the same
weight on every set of contents that no single reading tells apart: nothing but lumping is left, no genuine likeness. -/
theorem undo_kills (C : Set (Reading X D)) (k : ∀ r ∈ C, Home r) (μ ν : X → ℝ)
    (h : ∀ l : List (Reading X D), (∀ r ∈ l, r ∈ C) → count l μ = count l ν) (x₀ : X) [DecidablePred fun y => ∀ p ∈ resp '' C, p y = p x₀] :
    ∑ y with (∀ p ∈ resp '' C, p y = p x₀), μ y = ∑ y with (∀ p ∈ resp '' C, p y = p x₀), ν y := by
  refine products_fix (resp '' C) μ ν (fun l hl => ?_) x₀
  have : ∃ m : List (Reading X D), (∀ r ∈ m, r ∈ C) ∧ l = m.map resp := by
    induction l with
    | nil => exact ⟨[], by simp, rfl⟩
    | cons a l ih =>
      obtain ⟨m, mc, e⟩ := ih fun y hy => hl y (by simp [hy])
      obtain ⟨r, rc, e'⟩ := hl a (by simp)
      exact ⟨r :: m, by simpa [rc] using mc, by simp [e, e']⟩
  obtain ⟨m, mc, rfl⟩ := this
  have t := h m mc; rwa [count_home m fun r a => k r (mc r a), count_home m fun r a => k r (mc r a)] at t
/-- **Nothing but repetition is needed to come home.**  Finitely many contents and a one-to-one contact: the same contact made some k more times undoes it. -/
theorem repeat_undoes (T : Equiv.Perm (X × D)) : ∃ k : ℕ, ∀ w, (T ^ k) (T w) = w := by
  obtain ⟨n, n0, e⟩ := isOfFinOrder_iff_pow_eq_one.1 (isOfFinOrder_of_finite T)
  refine ⟨n - 1, fun w => ?_⟩
  have : (T ^ (n - 1) * T) w = w := by rw [← pow_succ, Nat.sub_add_cancel n0, e]; rfl
  exact this
/-- So with a note that gives no kick, every one-to-one contact, for any spread of the device and any look, is a homecoming reading. -/
theorem one_to_one_home (T : Equiv.Perm (X × D)) (q : X × D → ℝ) (ξ : D → ℝ) : ∃ k : ℕ, Home (⟨ξ, T, q, ⇑(T ^ k)⟩ : Reading X D) := by
  obtain ⟨k, e⟩ := repeat_undoes T; exact ⟨k, fun x d _ => by simp only [fin]; rw [e]⟩

/-! ### Nearly home: a kick as small as wanted -/
structure Proper (r : Reading X D) : Prop where
  p0 : ∀ d, 0 ≤ r.ξ d
  p1 : ∑ d, r.ξ d = 1
  q0 : ∀ w, 0 ≤ r.q w
  q1 : ∀ w, r.q w ≤ 1
/-- chance that the body, starting from x, doesn't come home -/
def kick (r : Reading X D) (x : X) : ℝ := ∑ d, r.ξ d * (if fin r x d = x then 0 else 1)
theorem step_close {r : Reading X D} (P : Proper r) (a b : X → ℝ) : ∑ y, |step r a y - step r b y| ≤ ∑ x, |a x - b x| := by
  have one : ∀ y, |step r a y - step r b y| ≤ ∑ x, ∑ d, |a x - b x| * r.ξ d * (if fin r x d = y then 1 else 0) := by
    intro y; unfold step; rw [← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x _ => ?_)
    rw [← Finset.sum_sub_distrib]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun d _ => ?_)
    split_ifs
    · rw [mul_one, mul_one, mul_one, ← sub_mul, abs_mul, abs_of_nonneg (mul_nonneg (P.p0 d) (P.q0 _))]
      exact mul_le_mul_of_nonneg_left (by have := mul_le_mul_of_nonneg_left (P.q1 (r.T (x, d))) (P.p0 d); linarith) (abs_nonneg _)
    · simp
  refine (Finset.sum_le_sum fun y _ => one y).trans ?_
  rw [Finset.sum_comm]; refine Finset.sum_le_sum fun x _ => ?_
  rw [Finset.sum_comm]; simp [← Finset.mul_sum, P.p1]
theorem count_close (l : List (Reading X D)) (P : ∀ r ∈ l, Proper r) : ∀ a b : X → ℝ, |count l a - count l b| ≤ ∑ x, |a x - b x| := by
  induction l with
  | nil => intro a b; simp only [count]; rw [← Finset.sum_sub_distrib]; exact Finset.abs_sum_le_sum_abs _ _
  | cons r l ih => intro a b; exact (ih (fun r m => P r (by simp [m])) _ _).trans (step_close (P r (by simp)) a b)
theorem step_near {r : Reading X D} (P : Proper r) {p : X → ℝ} {ε : ℝ} (kε : ∀ x, kick r x ≤ ε) (pε : ∀ x, |resp r x - p x| ≤ ε)
    {μ : X → ℝ} (μ0 : ∀ x, 0 ≤ μ x) : ∑ y, |step r μ y - μ y * p y| ≤ 3 * ε * ∑ x, μ x := by
  have one : ∀ y, |step r μ y - μ y * p y| ≤ (∑ x, ∑ d, μ x * (r.ξ d * (if fin r x d = x then 0 else 1)) * ((if fin r x d = y then 1 else 0) + (if x = y then 1 else 0))) + μ y * ε := by
    intro y
    have e : μ y * resp r y = ∑ x, ∑ d, μ x * (r.ξ d * r.q (r.T (x, d))) * (if x = y then 1 else 0) := by
      rw [Finset.sum_eq_single y]
      · simp [resp, Finset.mul_sum]
      · intro b _ h; simp [h]
      · simp
    have s : step r μ y - μ y * p y = (step r μ y - μ y * resp r y) + μ y * (resp r y - p y) := by ring
    rw [s]; refine (abs_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [e]; unfold step; rw [← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun x _ => ?_)
      rw [← Finset.sum_sub_distrib]
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun d _ => ?_)
      have b0 : 0 ≤ μ x * (r.ξ d * r.q (r.T (x, d))) := mul_nonneg (μ0 x) (mul_nonneg (P.p0 d) (P.q0 _))
      have b1 : μ x * (r.ξ d * r.q (r.T (x, d))) ≤ μ x * r.ξ d :=
        mul_le_mul_of_nonneg_left (by have := mul_le_mul_of_nonneg_left (P.q1 (r.T (x, d))) (P.p0 d); linarith) (μ0 x)
      rw [← mul_sub, abs_mul, abs_of_nonneg b0]
      by_cases h : fin r x d = x
      · rw [h]; simp
      · rw [if_neg h, mul_one]
        have : |((if fin r x d = y then 1 else 0 : ℝ)) - (if x = y then 1 else 0)| ≤ (if fin r x d = y then 1 else 0) + (if x = y then 1 else 0) := by
          split_ifs <;> norm_num
        exact mul_le_mul b1 this (abs_nonneg _) (mul_nonneg (μ0 x) (P.p0 d))
    · rw [abs_mul, abs_of_nonneg (μ0 y)]; exact mul_le_mul_of_nonneg_left (pε y) (μ0 y)
  refine (Finset.sum_le_sum fun y _ => one y).trans ?_
  rw [Finset.sum_add_distrib, ← Finset.sum_mul, Finset.sum_comm]
  have two : ∑ x, ∑ y, ∑ d, μ x * (r.ξ d * (if fin r x d = x then 0 else 1)) * ((if fin r x d = y then 1 else 0) + (if x = y then 1 else 0)) ≤ ∑ x, μ x * (2 * ε) := by
    refine Finset.sum_le_sum fun x _ => ?_
    rw [Finset.sum_comm]
    have : ∑ d, ∑ y, μ x * (r.ξ d * (if fin r x d = x then 0 else 1)) * ((if fin r x d = y then 1 else 0) + (if x = y then 1 else 0)) = μ x * (2 * kick r x) := by
      unfold kick; rw [Finset.mul_sum, Finset.mul_sum]; refine Finset.sum_congr rfl fun d _ => ?_
      rw [← Finset.mul_sum, Finset.sum_add_distrib]; simp; ring_nf
    rw [this]; exact mul_le_mul_of_nonneg_left (by linarith [kε x]) (μ0 x)
  rw [← Finset.sum_mul] at two; linarith
/-- a row of readings with small kicks counts nearly the undisturbed product: error at most 3ε per reading -/
theorem count_near {ε : ℝ} (ε0 : 0 ≤ ε) (l : List (Reading X D × (X → ℝ)))
    (H : ∀ z ∈ l, Proper z.1 ∧ (∀ x, kick z.1 x ≤ ε) ∧ (∀ x, |resp z.1 x - z.2 x| ≤ ε) ∧ ∀ x, 0 ≤ z.2 x ∧ z.2 x ≤ 1) :
    ∀ μ : X → ℝ, (∀ x, 0 ≤ μ x) → |count (l.map Prod.fst) μ - ∑ x, μ x * (l.map Prod.snd).prod x| ≤ l.length * (3 * ε) * ∑ x, μ x := by
  induction l with
  | nil => intro μ _; simp [count]
  | cons z l ih =>
    intro μ μ0
    obtain ⟨P, kε, pε, pb⟩ := H z (by simp)
    have a := count_close (l.map Prod.fst) (by intro r m; obtain ⟨w, wm, e⟩ := List.mem_map.1 m; rw [← e]; exact (H w (by simp [wm])).1) (step z.1 μ) (fun x => μ x * z.2 x)
    have b := ih (fun w m => H w (by simp [m])) (fun x => μ x * z.2 x) (fun x => mul_nonneg (μ0 x) (pb x).1)
    have c := step_near P kε pε μ0
    have d : ∑ x, μ x * z.2 x ≤ ∑ x, μ x := Finset.sum_le_sum fun x _ => by have := mul_le_mul_of_nonneg_left (pb x).2 (μ0 x); linarith
    have f : (l.length : ℝ) * (3 * ε) * ∑ x, μ x * z.2 x ≤ l.length * (3 * ε) * ∑ x, μ x := mul_le_mul_of_nonneg_left d (by positivity)
    have g : ∑ x, μ x * (List.map Prod.snd (z :: l)).prod x = ∑ x, μ x * z.2 x * (l.map Prod.snd).prod x := by simp [mul_assoc]
    rw [g]; simp only [List.map_cons, count, List.length_cons, Nat.cast_add, Nat.cast_one]
    have t := abs_sub_le (count (l.map Prod.fst) (step z.1 μ)) (count (l.map Prod.fst) fun x => μ x * z.2 x) (∑ x, μ x * z.2 x * (l.map Prod.snd).prod x)
    nlinarith
/-- **Theorem 1, short touches.**  C: chances p of 'yes' such that, for every ε > 0, an admitted reading has this chance up to ε and leaves the body home up to ε.
If μ and ν are alike for all admitted readings in a row, nothing but lumping under C is left. -/
theorem short_touch_kills (A : Set (Reading X D)) (C : Set (X → ℝ)) (cb : ∀ p ∈ C, ∀ x, 0 ≤ p x ∧ p x ≤ 1)
    (near : ∀ p ∈ C, ∀ ε > 0, ∃ r ∈ A, Proper r ∧ (∀ x, kick r x ≤ ε) ∧ ∀ x, |resp r x - p x| ≤ ε)
    (μ ν : X → ℝ) (μ0 : ∀ x, 0 ≤ μ x) (ν0 : ∀ x, 0 ≤ ν x)
    (h : ∀ l : List (Reading X D), (∀ r ∈ l, r ∈ A) → count l μ = count l ν) (x₀ : X) [DecidablePred fun y => ∀ p ∈ C, p y = p x₀] :
    ∑ y with (∀ p ∈ C, p y = p x₀), μ y = ∑ y with (∀ p ∈ C, p y = p x₀), ν y := by
  refine products_fix C μ ν (fun l hl => ?_) x₀
  have M0 : 0 ≤ ∑ x, μ x + ∑ x, ν x := add_nonneg (Finset.sum_nonneg fun x _ => μ0 x) (Finset.sum_nonneg fun x _ => ν0 x)
  have small : ∀ ε > 0, |∑ x, μ x * l.prod x - ∑ x, ν x * l.prod x| ≤ ε * (l.length * 3 * (∑ x, μ x + ∑ x, ν x)) := by
    intro ε ε0
    have : ∃ m : List (Reading X D × (X → ℝ)), l = m.map Prod.snd ∧ ∀ z ∈ m, z.1 ∈ A ∧ Proper z.1 ∧ (∀ x, kick z.1 x ≤ ε) ∧ (∀ x, |resp z.1 x - z.2 x| ≤ ε) ∧ ∀ x, 0 ≤ z.2 x ∧ z.2 x ≤ 1 := by
      clear h; induction l with
      | nil => exact ⟨[], rfl, by simp⟩
      | cons p l ih =>
        obtain ⟨m, e, k⟩ := ih fun q hq => hl q (by simp [hq])
        obtain ⟨r, ra, P, kε, pε⟩ := near p (hl p (by simp)) ε ε0
        refine ⟨(r, p) :: m, by simp [← e], ?_⟩
        intro z hz; rcases List.mem_cons.1 hz with rfl | hz
        · exact ⟨ra, P, kε, pε, cb p (hl p (by simp))⟩
        · exact k z hz
    obtain ⟨m, rfl, k⟩ := this
    have a := count_near ε0.le m (fun z hz => (k z hz).2) μ μ0
    have b := count_near ε0.le m (fun z hz => (k z hz).2) ν ν0
    have e := h (m.map Prod.fst) (by intro r hr; obtain ⟨z, zm, e⟩ := List.mem_map.1 hr; rw [← e]; exact (k z zm).1)
    rw [e] at a; rw [abs_sub_comm] at a
    have t := abs_sub_le (∑ x, μ x * (m.map Prod.snd).prod x) (count (m.map Prod.fst) ν) (∑ x, ν x * (m.map Prod.snd).prod x)
    rw [List.length_map]; linarith
  by_contra n
  have pos : 0 < |∑ x, μ x * l.prod x - ∑ x, ν x * l.prod x| := abs_pos.2 (sub_ne_zero.2 n)
  set g := |∑ x, μ x * l.prod x - ∑ x, ν x * l.prod x|
  set K := (l.length : ℝ) * 3 * (∑ x, μ x + ∑ x, ν x)
  have K0 : 0 ≤ K := by positivity
  have := small (g / (2 * (K + 1))) (by positivity)
  have e : g / (2 * (K + 1)) * K ≤ g / 2 := by
    rw [div_mul_eq_mul_div, div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  linarith
/-- **The price.**  f, g: chances of 'yes' of two readings; h: the chance that real devices, used in turn, note both.  If μ and ν are alike for that plan,
the devices miss the undisturbed product by at least the hidden gap. -/
theorem price (μ ν f g h : X → ℝ) (alike : ∑ x, μ x * h x = ∑ x, ν x * h x) :
    |∑ x, μ x * (f x * g x) - ∑ x, ν x * (f x * g x)| ≤ |∑ x, μ x * (h x - f x * g x)| + |∑ x, ν x * (h x - f x * g x)| := by
  have e : ∑ x, μ x * (f x * g x) - ∑ x, ν x * (f x * g x) = ∑ x, ν x * (h x - f x * g x) - ∑ x, μ x * (h x - f x * g x) := by
    simp only [mul_sub, Finset.sum_sub_distrib]; linarith
  rw [e]; have := abs_sub (∑ x, ν x * (h x - f x * g x)) (∑ x, μ x * (h x - f x * g x)); linarith
end Alike
#print axioms Alike.products_fix
#print axioms Alike.products_equal
#print axioms Alike.undo_kills
#print axioms Alike.repeat_undoes
#print axioms Alike.one_to_one_home
#print axioms Alike.short_touch_kills
#print axioms Alike.price
