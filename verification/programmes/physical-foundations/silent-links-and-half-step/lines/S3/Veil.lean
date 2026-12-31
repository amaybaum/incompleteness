import Mathlib
/-! Veils. `C` = everything visible (notes, settings, equipment, old records), `H` = hidden rest, `F` = any deterministic law.
No assumption on range, reversibility or linearity. -/
open Finset
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false
namespace Veil
variable {C H V : Type*} [Fintype C] [Fintype H] [DecidableEq C] [DecidableEq H] [DecidableEq V]

/-- chance that visible state `c` is followed by `c'`, if the hidden part is spread as `u c` -/
def K (u : C → H → ℝ) (F : C × H → C × H) (c c' : C) : ℝ := ∑ h, if (F (c, h)).1 = c' then u c h else 0
/-- one step keeps the form m(c) u(h|c) -/
def IsVeil (u : C → H → ℝ) (F : C × H → C × H) : Prop :=
  ∀ c c' h', (∑ h, if F (c, h) = (c', h') then u c h else 0) = K u F c c' * u c' h'

theorem step {u : C → H → ℝ} {F : C × H → C × H} (v : IsVeil u F) (c : C) (Φ : C × H → ℝ) :
    ∑ h, u c h * Φ (F (c, h)) = ∑ c', K u F c c' * ∑ h', u c' h' * Φ (c', h') := by
  have e : ∀ h, u c h * Φ (F (c, h)) = ∑ c', ∑ h', (if F (c, h) = (c', h') then u c h else 0) * Φ (c', h') := by
    intro h
    rw [← Fintype.sum_prod_type (f := fun w : C × H => (if F (c, h) = (w.1, w.2) then u c h else 0) * Φ (w.1, w.2))]
    simp [ite_mul]
  simp_rw [e]
  rw [sum_comm]
  refine sum_congr rfl fun c' _ => ?_
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun h' _ => ?_
  rw [← sum_mul, v c c' h']; ring

/-- visible history after each step -/
def trace : List (C × H → C × H) → C × H → List C
  | [], _ => []
  | f :: fs, w => (f w).1 :: trace fs (f w)
def last : List (C × H → C × H) → C × H → C × H
  | [], w => w
  | f :: fs, w => last fs (f w)

/-- **P1. No record says more than the veil.** Any list of steps, any start `c`, any complete visible history `cs`:
the hidden part is spread as `u` of the present visible state, independently of the history. -/
theorem nothing_more {u : C → H → ℝ} (fs : List (C × H → C × H)) (v : ∀ f ∈ fs, IsVeil u f) (c : C) (cs : List C) (h' : H) :
    (∑ h, u c h * if trace fs (c, h) = cs ∧ (last fs (c, h)).2 = h' then 1 else 0)
      = (∑ h, u c h * if trace fs (c, h) = cs then 1 else 0) * u (cs.getLastD c) h' ∨ (∑ h, u c h) ≠ 1 ∨ fs = [] := by
  by_cases h1 : fs = []
  · exact Or.inr (Or.inr h1)
  left
  have main : ∀ (fs : List (C × H → C × H)), (∀ f ∈ fs, IsVeil u f) → fs ≠ [] → ∀ (c : C) (cs : List C),
      (∑ h, u c h * if trace fs (c, h) = cs ∧ (last fs (c, h)).2 = h' then 1 else 0)
      = (∑ h, u c h * if trace fs (c, h) = cs then 1 else 0) * u (cs.getLastD c) h' := by
    intro fs
    induction fs with
    | nil => intro _ h; exact absurd rfl h
    | cons f fs ih =>
      intro v _ c cs
      cases cs with
      | nil => simp [trace]
      | cons c1 cs =>
        have vf := v f (by simp)
        have s1 := step vf c (fun w => if w.1 = c1 ∧ trace fs w = cs ∧ (last fs w).2 = h' then 1 else 0)
        have s2 := step vf c (fun w => if w.1 = c1 ∧ trace fs w = cs then 1 else 0)
        have l1 : ∀ h, (trace (f :: fs) (c, h) = c1 :: cs ∧ (last (f :: fs) (c, h)).2 = h')
            ↔ ((f (c, h)).1 = c1 ∧ trace fs (f (c, h)) = cs ∧ (last fs (f (c, h))).2 = h') := by
          intro h; simp [trace, last, and_assoc]
        have l2 : ∀ h, (trace (f :: fs) (c, h) = c1 :: cs) ↔ ((f (c, h)).1 = c1 ∧ trace fs (f (c, h)) = cs) := by
          intro h; simp [trace]
        simp_rw [l1, l2]
        rw [s1, s2, sum_eq_single c1 (by intro b _ hb; simp [hb]) (by simp),
          sum_eq_single c1 (by intro b _ hb; simp [hb]) (by simp)]
        simp only [true_and]
        rcases fs with _ | ⟨g, gs⟩
        · cases cs with
          | nil => 
            have := vf c c1 h'
            simp only [trace, last, true_and, List.getLastD_cons, List.getLastD_nil]
            have q : ∑ x, u c1 x * (if x = h' then (1:ℝ) else 0) = u c1 h' := by simp
            rw [q]
            by_cases z : K u f c c1 = 0
            · simp [z]
            · -- total weight of `u c1` is 1 by the veil itself
              have t : K u f c c1 = K u f c c1 * ∑ x, u c1 x := by
                rw [mul_sum, ← sum_congr rfl (fun x _ => vf c c1 x), sum_comm]
                unfold K
                refine sum_congr rfl fun h _ => ?_
                by_cases e : (f (c, h)).1 = c1
                · have : ∀ x, (f (c, h) = (c1, x)) ↔ ((f (c, h)).2 = x) := fun x => by
                    rw [Prod.ext_iff]; simp [e]
                  simp [this, e]
                · have : ∀ x, ¬ (f (c, h) = (c1, x)) := fun x hx => e (by rw [hx])
                  simp [this, e]
              have t' : ∑ x, u c1 x = 1 := by
                have := mul_left_cancel₀ z (t.symm.trans (mul_one _).symm); exact this
              simp [t']
          | cons _ _ => simp [trace]
        · rw [ih (fun k hk => v k (by simp [hk])) (by simp) c1 cs]
          have : (c1 :: cs).getLastD c = cs.getLastD c1 := List.getLastD_cons ..
          rw [this]; ring
  exact main fs v h1 c cs

/-- same statement without the side cases -/
theorem no_record_says_more {u : C → H → ℝ} (fs : List (C × H → C × H)) (v : ∀ f ∈ fs, IsVeil u f) (c : C)
    (n1 : ∑ h, u c h = 1) (ne : fs ≠ []) (cs : List C) (h' : H) :
    (∑ h, u c h * if trace fs (c, h) = cs ∧ (last fs (c, h)).2 = h' then 1 else 0)
      = (∑ h, u c h * if trace fs (c, h) = cs then 1 else 0) * u (cs.getLastD c) h' := by
  rcases nothing_more fs v c cs h' with h | h | h
  · exact h
  · exact absurd n1 h
  · exact absurd h ne

/-- what a group of readers sees after each step -/
def view (a : C → V) : List (C × H → C × H) → C × H → List V
  | [], _ => []
  | f :: fs, w => a (f w).1 :: view a fs (f w)

/-- two steps (same law, or the far side acts differently) look alike for the group `a` -/
def Alike (u : C → H → ℝ) (a : C → V) (f g : C × H → C × H) : Prop :=
  IsVeil u f ∧ IsVeil u g ∧ ∀ c1 c2, a c1 = a c2 → ∀ x,
    (∑ c', if a c' = x then K u f c1 c' else 0) = ∑ c', if a c' = x then K u g c2 c' else 0

/-- **P2. Silence for ever from silence in one step.** The far side may start in another visible state and act differently at
every step; the complete joint history of the group `a` has the same chances. -/
theorem silent {u : C → H → ℝ} (n1 : ∀ c, ∑ h, u c h = 1) (a : C → V) (fs gs : List (C × H → C × H))
    (al : List.Forall₂ (Alike u a) fs gs) : ∀ (c1 c2 : C), a c1 = a c2 → ∀ vs : List V,
    (∑ h, u c1 h * if view a fs (c1, h) = vs then 1 else 0) = ∑ h, u c2 h * if view a gs (c2, h) = vs then 1 else 0 := by
  induction al with
  | nil => intro c1 c2 _ vs; cases vs <;> simp [view, n1]
  | @cons f g fs gs hfg _ ih =>
    intro c1 c2 e vs
    cases vs with
    | nil => simp [view]
    | cons x vs =>
      have s1 := step hfg.1 c1 (fun w => if a w.1 = x ∧ view a fs w = vs then 1 else 0)
      have s2 := step hfg.2.1 c2 (fun w => if a w.1 = x ∧ view a gs w = vs then 1 else 0)
      have l1 : ∀ h, (view a (f :: fs) (c1, h) = x :: vs) ↔ (a (f (c1, h)).1 = x ∧ view a fs (f (c1, h)) = vs) := by
        intro h; simp [view]
      have l2 : ∀ h, (view a (g :: gs) (c2, h) = x :: vs) ↔ (a (g (c2, h)).1 = x ∧ view a gs (g (c2, h)) = vs) := by
        intro h; simp [view]
      simp_rw [l1, l2]
      rw [s1, s2]
      by_cases ex : ∃ c0, a c0 = x
      · obtain ⟨c0, h0⟩ := ex
        set P := ∑ h, u c0 h * (if view a fs (c0, h) = vs then (1:ℝ) else 0) with hP
        have p1 : ∀ c', a c' = x → (∑ h, u c' h * (if view a fs (c', h) = vs then (1:ℝ) else 0)) = P := fun c' h =>
          (ih c' c0 (h.trans h0.symm) vs).trans (ih c0 c0 rfl vs).symm
        have p2 : ∀ c', a c' = x → (∑ h, u c' h * (if view a gs (c', h) = vs then (1:ℝ) else 0)) = P := fun c' h =>
          (ih c0 c' (h0.trans h.symm) vs).symm
        have r1 : ∀ c', K u f c1 c' * (∑ h', u c' h' * if a c' = x ∧ view a fs (c', h') = vs then (1:ℝ) else 0)
            = (if a c' = x then K u f c1 c' else 0) * P := by
          intro c'; by_cases h : a c' = x
          · simp only [h, true_and, if_true]; rw [p1 c' h]
          · simp [h]
        have r2 : ∀ c', K u g c2 c' * (∑ h', u c' h' * if a c' = x ∧ view a gs (c', h') = vs then (1:ℝ) else 0)
            = (if a c' = x then K u g c2 c' else 0) * P := by
          intro c'; by_cases h : a c' = x
          · simp only [h, true_and, if_true]; rw [p2 c' h]
          · simp [h]
        simp_rw [r1, r2, ← sum_mul, hfg.2.2 c1 c2 e x]
      · have : ∀ c', a c' ≠ x := fun c' h => ex ⟨c', h⟩
        simp [this]

/-! P3: closure -/
theorem comp {u : C → H → ℝ} {f g : C × H → C × H} (vf : IsVeil u f) (vg : IsVeil u g) : IsVeil u (g ∘ f) := by
  intro c c' h'
  have s1 := step vf c (fun w => if g w = (c', h') then 1 else 0)
  have s2 := step vf c (fun w => if (g w).1 = c' then 1 else 0)
  have k : K u (g ∘ f) c c' = ∑ h, u c h * (if (g (f (c, h))).1 = c' then 1 else 0) := by simp [K]
  have l : (∑ h, if (g ∘ f) (c, h) = (c', h') then u c h else 0) = ∑ h, u c h * (if g (f (c, h)) = (c', h') then 1 else 0) := by simp
  rw [k, l, s1, s2, sum_mul]
  refine sum_congr rfl fun d _ => ?_
  have := vg d c' h'
  simp only [mul_ite, mul_one, mul_zero]
  rw [this]; simp only [K]; ring

/-- visible control (choose settings, prepare known equipment, decide by notes) -/
theorem control {u : C → H → ℝ} (G : C → C) (e : ∀ c, u (G c) = u c) (n1 : ∀ c, ∑ h, u c h = 1) :
    IsVeil u (fun w : C × H => (G w.1, w.2)) := by
  intro c c' h'
  by_cases q : G c = c'
  · subst q; simp [K, n1, e]
  · simp [K, q]

/-- extra visible equipment `E` that sees the visible step and may be updated in any way (copies, logs, sorting marks) -/
theorem equipment {E : Type*} [Fintype E] [DecidableEq E] {u : C → H → ℝ} {F : C × H → C × H} (v : IsVeil u F)
    (r : C → E → C → E) :
    IsVeil (C := C × E) (fun c => u c.1) (fun w => (((F (w.1.1, w.2)).1, r w.1.1 w.1.2 (F (w.1.1, w.2)).1), (F (w.1.1, w.2)).2)) := by
  rintro ⟨c, e⟩ ⟨c', e'⟩ h'
  have b := v c c' h'
  by_cases q : r c e c' = e'
  · have l1 : ∀ h, ((((F (c, h)).1, r c e (F (c, h)).1), (F (c, h)).2) = ((c', e'), h')) ↔ F (c, h) = (c', h') := by
      intro h; constructor
      · intro t; simp only [Prod.mk.injEq] at t; exact Prod.ext t.1.1 t.2
      · intro t; rw [t]; simp [q]
    have l2 : ∀ h, (((F (c, h)).1, r c e (F (c, h)).1) = (c', e')) ↔ (F (c, h)).1 = c' := by
      intro h; constructor
      · intro t; exact (Prod.mk.inj t).1
      · intro t; rw [t]; simp [q]
    simp only [K, l1, l2]; simpa [K] using b
  · have l1 : ∀ h, ¬ (((F (c, h)).1, r c e (F (c, h)).1), (F (c, h)).2) = ((c', e'), h') := by
      intro h t; simp only [Prod.mk.injEq] at t; exact q (by rw [← t.1.1]; exact t.1.2)
    have l2 : ∀ h, ¬ ((F (c, h)).1, r c e (F (c, h)).1) = (c', e') := by
      intro h t; simp only [Prod.mk.injEq] at t; exact q (by rw [← t.1]; exact t.2)
    simp [K, l1, l2]

/-- two independent pairs, separate contacts -/
theorem prod {C' H' : Type*} [Fintype C'] [Fintype H'] [DecidableEq C'] [DecidableEq H'] {u : C → H → ℝ} {F : C × H → C × H}
    {u' : C' → H' → ℝ} {F' : C' × H' → C' × H'} (v : IsVeil u F) (v' : IsVeil u' F') :
    IsVeil (C := C × C') (H := H × H') (fun c h => u c.1 h.1 * u' c.2 h.2)
      (fun w => (((F (w.1.1, w.2.1)).1, (F' (w.1.2, w.2.2)).1), ((F (w.1.1, w.2.1)).2, (F' (w.1.2, w.2.2)).2))) := by
  rintro ⟨c, d⟩ ⟨c', d'⟩ ⟨h', k'⟩
  have m : ∀ (p q : Prop) [Decidable p] [Decidable q] (x y : ℝ), (if p ∧ q then x * y else 0) = (if p then x else 0) * (if q then y else 0) := by
    intro p q _ _ x y; by_cases hp : p <;> by_cases hq : q <;> simp [hp, hq]
  have l1 : ∀ h k, ((((F (c, h)).1, (F' (d, k)).1), ((F (c, h)).2, (F' (d, k)).2)) = ((c', d'), (h', k'))) ↔ (F (c, h) = (c', h') ∧ F' (d, k) = (d', k')) := by
    intro h k; simp only [Prod.mk.injEq, Prod.ext_iff]; tauto
  have l2 : ∀ h k, (((F (c, h)).1, (F' (d, k)).1) = (c', d')) ↔ ((F (c, h)).1 = c' ∧ (F' (d, k)).1 = d') := by
    intro h k; simp only [Prod.mk.injEq]
  simp only [K, Fintype.sum_prod_type, l1, l2, m, ← mul_sum, ← sum_mul]
  have a := v c c' h'; have b := v' d d' k'
  rw [a, b]; simp only [K]; ring

/-! P4: the price -/
/-- number of hidden contents still possible -/
noncomputable def B (u : C → H → ℝ) (c : C) : ℕ := by classical exact (univ.filter fun h => 0 < u c h).card

theorem reach {u : C → H → ℝ} {F : C × H → C × H} (p0 : ∀ c h, 0 ≤ u c h) (v : IsVeil u F) {c c' : C} (k : 0 < K u F c c') {h' : H}
    (q : 0 < u c' h') : ∃ h, 0 < u c h ∧ F (c, h) = (c', h') := by
  have t : 0 < ∑ h, if F (c, h) = (c', h') then u c h else 0 := by rw [v c c' h']; exact mul_pos k q
  obtain ⟨h, _, hh⟩ := exists_lt_of_sum_lt (s := univ) (f := fun _ => (0:ℝ)) (g := fun h => if F (c, h) = (c', h') then u c h else 0) (by simpa using t)
  by_cases e : F (c, h) = (c', h')
  · exact ⟨h, by simpa [e] using hh, e⟩
  · simp [e] at hh

theorem B_pos {u : C → H → ℝ} (p0 : ∀ c h, 0 ≤ u c h) (n1 : ∀ c, ∑ h, u c h = 1) (c : C) : 0 < B u c := by
  classical
  unfold B; rw [card_pos]
  obtain ⟨h, _, hh⟩ := exists_lt_of_sum_lt (s := univ) (f := fun _ => (0:ℝ)) (g := fun h => u c h) (by simp [n1])
  exact ⟨h, by simpa using hh⟩

/-- the supply never grows -/
theorem supply_mono {u : C → H → ℝ} {F : C × H → C × H} (p0 : ∀ c h, 0 ≤ u c h) (v : IsVeil u F) {c c' : C} (k : 0 < K u F c c') :
    B u c' ≤ B u c := by
  classical
  unfold B
  have : (univ.filter fun h => 0 < u c' h) ⊆ (univ.filter fun h => 0 < u c h).image fun h => (F (c, h)).2 := by
    intro h' hh; simp only [mem_filter, mem_univ, true_and, mem_image] at *
    obtain ⟨h, a, b⟩ := reach p0 v k hh; exact ⟨h, a, by rw [b]⟩
  exact (card_le_card this).trans card_image_le

/-- **every chance event uses up supply**: if two visible continuations are possible, their supplies share the old one -/
theorem chance_costs {u : C → H → ℝ} {F : C × H → C × H} (p0 : ∀ c h, 0 ≤ u c h) (v : IsVeil u F) {c c1 c2 : C}
    (k1 : 0 < K u F c c1) (k2 : 0 < K u F c c2) (ne : c1 ≠ c2) : B u c1 + B u c2 ≤ B u c := by
  classical
  unfold B
  have q : ((univ.filter fun h => 0 < u c1 h).image fun h => (c1, h)) ∪ ((univ.filter fun h => 0 < u c2 h).image fun h => (c2, h))
      ⊆ (univ.filter fun h => 0 < u c h).image fun h => F (c, h) := by
    intro w hw
    simp only [mem_union, mem_image, mem_filter, mem_univ, true_and] at *
    rcases hw with ⟨h', a, rfl⟩ | ⟨h', a, rfl⟩
    · obtain ⟨h, x, y⟩ := reach p0 v k1 a; exact ⟨h, x, y⟩
    · obtain ⟨h, x, y⟩ := reach p0 v k2 a; exact ⟨h, x, y⟩
  have d : Disjoint ((univ.filter fun h => 0 < u c1 h).image fun h => (c1, h)) ((univ.filter fun h => 0 < u c2 h).image fun h => (c2, h)) := by
    rw [disjoint_left]; intro w a b
    simp only [mem_image, mem_filter, mem_univ, true_and] at a b
    obtain ⟨_, _, rfl⟩ := a; obtain ⟨_, _, e⟩ := b
    exact ne (Prod.mk.inj e).1.symm
  have r := (card_le_card q).trans card_image_le
  rw [card_union_of_disjoint d, card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2),
    card_image_of_injective _ (fun a b h => (Prod.mk.inj h).2)] at r
  exact r

/-- **no chance in a visible state that can come back** -/
theorem recurrent_is_certain {u : C → H → ℝ} {F : C × H → C × H} (p0 : ∀ c h, 0 ≤ u c h) (n1 : ∀ c, ∑ h, u c h = 1) (v : IsVeil u F)
    {c c1 c2 : C} (k1 : 0 < K u F c c1) (k2 : 0 < K u F c c2) (back : Relation.ReflTransGen (fun x y => 0 < K u F x y) c1 c) : c1 = c2 := by
  by_contra ne
  have a := chance_costs p0 v k1 k2 ne
  have b : B u c ≤ B u c1 := by
    have g : ∀ x, Relation.ReflTransGen (fun x y => 0 < K u F x y) c1 x → B u x ≤ B u c1 := by
      intro x hx
      induction hx with
      | refl => exact le_refl _
      | tail _ h ih => exact (supply_mono p0 v h).trans ih
    exact g c back
  have := B_pos p0 n1 c2; omega

/-- **P4. A finite one-to-one world with a veil has no chance events.** -/
theorem finite_one_to_one_is_certain {u : C → H → ℝ} {F : C × H → C × H} (p0 : ∀ c h, 0 ≤ u c h) (n1 : ∀ c, ∑ h, u c h = 1)
    (v : IsVeil u F) (inj : Function.Injective F) {c c1 c2 : C} (k1 : 0 < K u F c c1) (k2 : 0 < K u F c c2) : c1 = c2 := by
  refine recurrent_is_certain p0 n1 v k1 k2 ?_
  have adv : ∀ w : C × H, 0 < u w.1 w.2 → 0 < K u F w.1 (F w).1 ∧ 0 < u (F w).1 (F w).2 := by
    rintro ⟨x, h⟩ hp
    have k : 0 < K u F x (F (x, h)).1 := by
      unfold K; refine sum_pos' (fun i _ => by split_ifs <;> simp [p0]) ⟨h, mem_univ _, by simpa using hp⟩
    refine ⟨k, ?_⟩
    have t := v x (F (x, h)).1 (F (x, h)).2
    have s : 0 < ∑ i, if F (x, i) = ((F (x, h)).1, (F (x, h)).2) then u x i else 0 :=
      sum_pos' (fun i _ => by split_ifs <;> simp [p0]) ⟨h, mem_univ _, by simpa using hp⟩
    rw [t] at s; exact (pos_iff_pos_of_mul_pos s).1 k
  have it : ∀ n (w : C × H), 0 < u w.1 w.2 → Relation.ReflTransGen (fun x y => 0 < K u F x y) w.1 (F^[n] w).1 := by
    intro n; induction n with
    | zero => intro w _; exact .refl
    | succ n ih => intro w hw; rw [Function.iterate_succ_apply]; exact .head (adv w hw).1 (ih _ (adv w hw).2)
  obtain ⟨h1, q⟩ : ∃ h1, 0 < u c1 h1 := by
    obtain ⟨h, _, hh⟩ := exists_lt_of_sum_lt (s := univ) (f := fun _ => (0:ℝ)) (g := fun h => u c1 h) (by simp [n1])
    exact ⟨h, by simpa using hh⟩
  obtain ⟨h, _, e⟩ := reach p0 v k1 q
  let σ : Equiv.Perm (C × H) := Equiv.ofBijective F (Finite.injective_iff_bijective.1 inj)
  have o := orderOf_pos σ
  have r : F^[orderOf σ - 1] (c1, h1) = (c, h) := by
    rw [← e, ← Function.iterate_succ_apply, Nat.succ_eq_add_one, Nat.sub_add_cancel o]
    have : (σ ^ orderOf σ) (c, h) = (c, h) := by rw [pow_orderOf_eq_one]; rfl
    rwa [Equiv.Perm.coe_pow] at this
  have := it (orderOf σ - 1) (c1, h1) q
  rwa [r] at this
/-! P2 and P3 together: everything readers and far parties can do keeps silence -/
theorem ctrl_K {u : C → H → ℝ} (f : C × H → C × H) (G : C → C) (e : ∀ c, u (G c) = u c) (c c' : C) :
    K u (fun w => f (G w.1, w.2)) c c' = K u f (G c) c' := by simp only [K, e]
theorem ctrl_veil {u : C → H → ℝ} {f : C × H → C × H} (v : IsVeil u f) (G : C → C) (e : ∀ c, u (G c) = u c) :
    IsVeil u (fun w => f (G w.1, w.2)) := by
  intro c c' h'
  rw [ctrl_K f G e]; have := v (G c) c' h'; simpa only [e] using this

/-- the readers `a` may decide by all they hold; the far side may do anything visible, also different things in the two cases -/
theorem alike_ctrl {u : C → H → ℝ} {a : C → V} {f g : C × H → C × H} (al : Alike u a f g) (G G' : C → C)
    (e : ∀ c, u (G c) = u c) (e' : ∀ c, u (G' c) = u c) (s : ∀ c1 c2, a c1 = a c2 → a (G c1) = a (G' c2)) :
    Alike u a (fun w => f (G w.1, w.2)) (fun w => g (G' w.1, w.2)) :=
  ⟨ctrl_veil al.1 G e, ctrl_veil al.2.1 G' e', fun c1 c2 h x => by
    simp only [ctrl_K f G e, ctrl_K g G' e']; exact al.2.2 _ _ (s _ _ h) x⟩

/-- two pairs side by side -/
def side {C' H' : Type*} (F : C × H → C × H) (F' : C' × H' → C' × H') : (C × C') × (H × H') → (C × C') × (H × H') :=
  fun w => (((F (w.1.1, w.2.1)).1, (F' (w.1.2, w.2.2)).1), ((F (w.1.1, w.2.1)).2, (F' (w.1.2, w.2.2)).2))

theorem alike_side {C' H' V' : Type*} [Fintype C'] [Fintype H'] [DecidableEq C'] [DecidableEq H'] [DecidableEq V']
    {u : C → H → ℝ} {u' : C' → H' → ℝ} {a : C → V} {a' : C' → V'} {f g : C × H → C × H} {f' g' : C' × H' → C' × H'}
    (al : Alike u a f g) (al' : Alike u' a' f' g') :
    Alike (C := C × C') (H := H × H') (fun c h => u c.1 h.1 * u' c.2 h.2) (fun c => (a c.1, a' c.2)) (side f f') (side g g') := by
  have m : ∀ (p q : Prop) [Decidable p] [Decidable q] (x y : ℝ), (if p ∧ q then x * y else 0) = (if p then x else 0) * (if q then y else 0) := by
    intro p q _ _ x y; by_cases hp : p <;> by_cases hq : q <;> simp [hp, hq]
  have kk : ∀ (f : C × H → C × H) (f' : C' × H' → C' × H') (c c' : C) (d d' : C'),
      K (C := C × C') (H := H × H') (fun c h => u c.1 h.1 * u' c.2 h.2) (side f f') (c, d) (c', d') = K u f c c' * K u' f' d d' := by
    intro f f' c c' d d'
    simp only [K, side, Fintype.sum_prod_type, Prod.mk.injEq, m, ← mul_sum, ← sum_mul]
  refine ⟨prod al.1 al'.1, prod al.2.1 al'.2.1, ?_⟩
  rintro ⟨c1, d1⟩ ⟨c2, d2⟩ e ⟨x, y⟩
  simp only [Prod.mk.injEq] at e
  simp only [Fintype.sum_prod_type, kk, Prod.mk.injEq, m, ← mul_sum, ← sum_mul]
  rw [al.2.2 c1 c2 e.1 x, al'.2.2 d1 d2 e.2 y]
end Veil

#print axioms Veil.no_record_says_more
#print axioms Veil.silent
#print axioms Veil.comp
#print axioms Veil.control
#print axioms Veil.equipment
#print axioms Veil.prod
#print axioms Veil.alike_ctrl
#print axioms Veil.alike_side
#print axioms Veil.chance_costs
#print axioms Veil.recurrent_is_certain
#print axioms Veil.finite_one_to_one_is_certain
