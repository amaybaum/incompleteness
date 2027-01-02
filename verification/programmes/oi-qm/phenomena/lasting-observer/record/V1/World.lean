import Area
set_option linter.unusedSectionVars false
/-! The missing instance: the raw rounded rule on a finite world, cells = Fin n (observer) or Out (outside), with ANY wiring nb of six neighbours
    (every finite region of a finite torus or box is one).  Errors hit only the values written in the observer.  No reversibility is assumed: it is proved by the form of the rule. -/
namespace Forget
open Finset
variable {n q : ℕ} [NeZero q] {Out : Type*} [Fintype Out] [DecidableEq Out]

/-- rounded rule: (R(sum of the six neighbours in the newer slice) - older value) mod q -/
def rule (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (older newer : Fin n ⊕ Out → ZMod q) (r : Fin n ⊕ Out) : ZMod q :=
  (((∑ j, (newer (nb r j)).val) + 1) / 3 : ℕ) - older r

/-- one tick of the law of the whole world: newer slice moves up; outside cells are written exactly; every observer cell is written with error k -/
noncomputable def raw (k : ZMod q → ZMod q → ℝ) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out)
    (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) (Y : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q)) : ℝ :=
  ∑ X, F X * (if X.2 = Y.1 ∧ ∀ o, rule nb X.1 X.2 (.inr o) = Y.2 (.inr o) then ∏ i, k (rule nb X.1 X.2 (.inl i)) (Y.2 (.inl i)) else 0)
noncomputable def rawLife (k : ZMod q → ZMod q → ℝ) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out)
    (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) : ℕ → (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ
  | 0 => F
  | t+1 => raw k nb (rawLife k nb F t)
/-- law of the observer's own two slices -/
noncomputable def inside (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) (p : (Fin n → ZMod q) × (Fin n → ZMod q)) : ℝ :=
  ∑ X, if (fun i => X.1 (.inl i)) = p.1 ∧ (fun i => X.2 (.inl i)) = p.2 then F X else 0
/-- outer neighbours of the observer -/
def border (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) : Finset Out := univ.filter fun o => ∃ i j, nb (.inl i) j = .inr o

abbrev Sl (n q : ℕ) := Fin n → ZMod q
def split : ((Sl n q × Sl n q) × ((Out → ZMod q) × (Out → ZMod q))) ≃ (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) where
  toFun x := (Sum.elim x.1.1 x.2.1, Sum.elim x.1.2 x.2.2)
  invFun X := ((fun i => X.1 (.inl i), fun i => X.2 (.inl i)), (fun o => X.1 (.inr o), fun o => X.2 (.inr o)))
  left_inv x := rfl
  right_inv X := by ext r <;> rcases r with r | r <;> rfl

def shown (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (e : (Out → ZMod q) × (Out → ZMod q)) : border nb → ZMod q := fun o => e.2 o
def fill (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (c : border nb → ZMod q) (o : Out) : ZMod q := if h : o ∈ border nb then c ⟨o, h⟩ else 0
/-- the observer's law for given border values: older ↦ R(..) - older, a permutation -/
def law (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (c : border nb → ZMod q) (v : Sl n q) : Equiv.Perm (Sl n q) :=
  Equiv.subLeft fun i => (((∑ j, (Sum.elim v (fill nb c) (nb (.inl i) j)).val) + 1) / 3 : ℕ)
def outMove (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (v : Sl n q) (e : (Out → ZMod q) × (Out → ZMod q)) : (Out → ZMod q) × (Out → ZMod q) :=
  (e.2, fun o => rule nb (Sum.elim (fun _ => 0) e.1) (Sum.elim v e.2) (.inr o))

theorem law_eq (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (u v : Sl n q) (e : (Out → ZMod q) × (Out → ZMod q)) (i : Fin n) :
    law nb (shown nb e) v u i = rule nb (Sum.elim u e.1) (Sum.elim v e.2) (.inl i) := by
  have : ∀ j, Sum.elim v (fill nb (shown nb e)) (nb (.inl i) j) = Sum.elim v e.2 (nb (.inl i) j) := by
    intro j; cases h : nb (.inl i) j with
    | inl a => rfl
    | inr o =>
      have m : o ∈ border nb := mem_filter.mpr ⟨mem_univ _, i, j, h⟩
      simp only [Sum.elim_inr, fill, dif_pos m, shown]
  simp only [law, rule, Equiv.subLeft_apply, Pi.sub_apply, this, Sum.elim_inl]

theorem raw_eq (k : ZMod q → ZMod q → ℝ) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) :
    (fun x => raw k nb F (split x)) = world (all k n) (law nb) (shown nb) (outMove nb) (fun x => F (split x)) := by
  funext ⟨⟨v', w⟩, e'⟩
  unfold raw world
  rw [← split.sum_comp, Fintype.sum_prod_type, sum_comm]
  refine sum_congr rfl fun e _ => ?_
  rw [Fintype.sum_prod_type, sum_comm]
  have red : ∀ v u, (F (split ((u, v), e)) * if (split ((u, v), e)).2 = (split ((v', w), e')).1 ∧
        ∀ o, rule nb (split ((u, v), e)).1 (split ((u, v), e)).2 (.inr o) = (split ((v', w), e')).2 (.inr o)
        then ∏ i, k (rule nb (split ((u, v), e)).1 (split ((u, v), e)).2 (.inl i)) ((split ((v', w), e')).2 (.inl i)) else 0)
      = if v = v' then (if outMove nb v e = e' then F (split ((u, v), e)) * all k n (law nb (shown nb e) v u) w else 0) else 0 := by
    intro v u
    have a : ((split ((u, v), e)).2 = (split ((v', w), e')).1 ∧ ∀ o, rule nb (split ((u, v), e)).1 (split ((u, v), e)).2 (.inr o) = (split ((v', w), e')).2 (.inr o))
        ↔ v = v' ∧ outMove nb v e = e' := by
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨funext fun i => congrFun h1 (.inl i), Prod.ext (funext fun o => congrFun h1 (.inr o)) (funext h2)⟩
      · rintro ⟨rfl, rfl⟩
        exact ⟨rfl, fun o => rfl⟩
    have b : ∏ i, k (rule nb (split ((u, v), e)).1 (split ((u, v), e)).2 (.inl i)) ((split ((v', w), e')).2 (.inl i)) = all k n (law nb (shown nb e) v u) w := by
      unfold all; exact prod_congr rfl fun i _ => by rw [law_eq]; rfl
    rw [b]
    by_cases h1 : v = v'
    · by_cases h2 : outMove nb v e = e'
      · rw [if_pos (a.mpr ⟨h1, h2⟩), if_pos h1, if_pos h2]
      · rw [if_neg fun h => h2 (a.mp h).2, if_pos h1, if_neg h2, mul_zero]
    · rw [if_neg fun h => h1 (a.mp h).1, if_neg h1, mul_zero]
  simp only [red]
  rw [Finset.sum_eq_single v' (fun v _ hv => by simp [hv]) (by simp)]
  simp only [if_true]
  split_ifs
  · unfold tick onB app
    refine Eq.trans ?_ (Equiv.sum_comp (law nb (shown nb e) v') fun x => F (split (((law nb (shown nb e) v').symm x, v'), e)) * all k n x w)
    simp
  · simp

theorem rawLife_eq (k : ZMod q → ZMod q → ℝ) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) (t : ℕ) :
    (fun x => rawLife k nb F t (split x)) = life (all k n) (fun _ => law nb) (fun _ => shown nb) (fun _ => outMove nb) (fun x => F (split x)) t := by
  induction t with
  | zero => rfl
  | succ t ih =>
    show (fun x => raw k nb (rawLife k nb F t) (split x)) = world _ _ _ _ _
    rw [raw_eq, ih]

theorem inside_eq (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) : inside F = own (fun x => F (split x)) := by
  funext p; unfold inside own
  rw [← split.sum_comp, Fintype.sum_prod_type, Finset.sum_eq_single p]
  · exact sum_congr rfl fun e _ => if_pos ⟨rfl, rfl⟩
  · intro a _ h; exact sum_eq_zero fun e _ => if_neg fun w => h (Prod.ext w.1 w.2)
  · simp

theorem raw_general {κ} (h0 : 0 ≤ κ) (h1 : κ < 1) {k : ZMod q → ZMod q → ℝ} (N : Noise κ k) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out)
    (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) (hF : ∀ X, 0 ≤ F X) (one : ∑ X, F X = 1) (m : ℕ) :
    J (inside (rawLife k nb F (2*m))) ≤ κ^m * (2 * n * Real.log q) + κ / (1 - κ) * (2 * (border nb).card * Real.log q) := by
  have G := area_general h0 h1 (all_noise h0 h1.le N n) (fun _ => law nb) (fun _ => shown nb) (fun _ => outMove nb) (fun x => F (split x)) (fun _ => hF _)
    (by rw [split.sum_comp]; exact one) m
  rw [inside_eq, rawLife_eq]
  have own1 : ∑ p, own (fun x => F (split x)) p = 1 := by
    unfold own; rw [← Fintype.sum_prod_type (f := fun x => F (split x)), split.sum_comp]; exact one
  have I := J_le_max (own fun x => F (split x)) (fun p => sum_nonneg fun _ _ => hF _) own1
  have e1 : Real.log (Fintype.card (Sl n q × Sl n q)) = 2 * n * Real.log q := by
    simp [Fintype.card_prod, ZMod.card]; rw [← pow_add, Real.log_pow]; push_cast; ring
  have e2 : Real.log (Fintype.card (border nb → ZMod q)) = (border nb).card * Real.log q := by simp [ZMod.card, Real.log_pow]
  rw [e1] at I; rw [e2] at G
  have := mul_le_mul_of_nonneg_left I (pow_nonneg h0 m)
  linarith

theorem rawLife_shift (k : ZMod q → ZMod q → ℝ) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out) (F) (t : ℕ) :
    rawLife k nb F (t+1) = rawLife k nb (raw k nb F) t := by
  induction t with
  | zero => rfl
  | succ t ih => exact congrArg (raw k nb) ih

/-- **Surface limit for the raw rounded rule**, any q, any finite world, any region, even AND odd ticks: 2m and 2m+1. -/
theorem rounded_surface {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out)
    (F : (Fin n ⊕ Out → ZMod q) × (Fin n ⊕ Out → ZMod q) → ℝ) (hF : ∀ X, 0 ≤ F X) (one : ∑ X, F X = 1) (m : ℕ) (odd : Fin 2) :
    J (inside (rawLife (fresh (ZMod q) d) nb F (2*m + odd))) ≤ (1-d)^m * (2 * n * Real.log q) + (1-d)/d * (2 * (border nb).card * Real.log q) := by
  have N := fresh_noise (A := ZMod q) h0.le h1
  have g := fun F hF one => raw_general (q := q) (by linarith) (by linarith) N nb F hF one m
  rw [sub_sub_cancel] at g
  match odd with
  | 0 => exact g F hF one
  | 1 =>
    show J (inside (rawLife _ nb F (2*m+1))) ≤ _
    rw [rawLife_shift]
    have e := raw_eq (fresh (ZMod q) d) nb F
    refine g _ (fun X => ?_) ?_
    · refine sum_nonneg fun Y _ => mul_nonneg (hF _) ?_
      split_ifs; exacts [prod_nonneg fun i _ => N.nonneg _ _, le_rfl]
    · rw [← split.sum_comp]
      rw [show (∑ x, raw (fresh (ZMod q) d) nb F (split x)) = ∑ x, (fun x => raw (fresh (ZMod q) d) nb F (split x)) x from rfl, e,
        world_total (all_noise (by linarith) (by linarith) N n), split.sum_comp]; exact one
/-- renaming the values does not change a noise -/
theorem Noise.rename {α β : Type*} [Fintype α] [Fintype β] {κ} {k : α → α → ℝ} (h : Noise κ k) (e : β ≃ α) : Noise κ (fun x y => k (e x) (e y)) := by
  refine ⟨fun _ _ => h.nonneg _ _, fun x => (e.sum_comp fun y => k (e x) y).trans (h.total _), fun f hf => ?_⟩
  have a : app (fun x y => k (e x) (e y)) f = fun y => app k (fun a => f (e.symm a)) (e y) := by
    funext y; unfold app
    rw [← e.sum_comp fun a => f (e.symm a) * k a (e y)]; simp
  rw [a, J_equiv e, ← J_equiv e.symm f]
  exact h.decay _ fun _ => hf _
theorem fresh_two {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) : Noise ((1-d)^2) (fresh (ZMod 2) d) := by
  have R := (fresh_bool h0 h1).rename (finTwoEquiv : ZMod 2 ≃ Bool)
  have : (fun x y => fresh Bool d ((finTwoEquiv : ZMod 2 ≃ Bool) x) ((finTwoEquiv : ZMod 2 ≃ Bool) y)) = fresh (ZMod 2) d := by
    funext x y; simp [fresh, ZMod.card]; congr
  rwa [this] at R
/-- two values per cell, sharp factor -/
theorem rounded_surface_two {d : ℝ} (h0 : 0 < d) (h1 : d ≤ 1) (nb : Fin n ⊕ Out → Fin 6 → Fin n ⊕ Out)
    (F : (Fin n ⊕ Out → ZMod 2) × (Fin n ⊕ Out → ZMod 2) → ℝ) (hF : ∀ X, 0 ≤ F X) (one : ∑ X, F X = 1) (m : ℕ) :
    J (inside (rawLife (fresh (ZMod 2) d) nb F (2*m))) ≤ ((1-d)^2)^m * (2 * n * Real.log 2) + (1-d)^2/(1-(1-d)^2) * (2 * (border nb).card * Real.log 2) := by
  have := raw_general (q := 2) (sq_nonneg _) (by nlinarith) (fresh_two h0 h1) nb F hF one m
  simpa using this
end Forget
#print axioms Forget.rounded_surface_two
#print axioms Forget.rounded_surface
