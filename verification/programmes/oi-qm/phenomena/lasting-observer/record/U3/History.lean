import Mathlib
import Export
/-! U3.  The errors are shifts: the observer's cells x become x + φ with probability P φ, independently at every tick.  The history φ₀ φ₁ … is kept in the
bookkeeping (nobody in the world holds it).  How much of it can be read from the outside? -/
set_option linter.unusedSectionVars false
namespace History
open Finset Forget Export
variable {E O : Type*} [Fintype E] [Fintype O] [AddCommGroup O] 

/-- what two parts tell about each other (weights of total one) -/
noncomputable def info {α β : Type*} [Fintype α] [Fintype β] (g : α × β → ℝ) : ℝ := J g - J (fun a => ∑ b, g (a, b)) - J (fun b => ∑ a, g (a, b))
theorem info_eq {α β : Type*} [Fintype α] [Fintype β] [Nonempty α] [Nonempty β] (g : α × β → ℝ) (one : ∑ p, g p = 1) :
    info g = H (fun a => ∑ b, g (a, b)) + H (fun b => ∑ a, g (a, b)) - H g := by
  have h1 : (Fintype.card α : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have h2 : (Fintype.card β : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  unfold info
  rw [J_eq g one, J_eq _ (by rw [← Fintype.sum_prod_type]; exact one), J_eq _ (by rw [← Fintype.sum_prod_type_right]; exact one), Fintype.card_prod, Nat.cast_mul,
    Real.log_mul h1 h2]; ring

def shift (P : O → ℝ) (x y : O) : ℝ := P (y - x)

/-- joint weights of (outside, observer) and the whole error history; the newest error is entry 0 -/
noncomputable def joint (P : O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ) : (t : ℕ) → (E × O) × (Fin t → O) → ℝ
  | 0 => fun q => f q.1
  | t+1 => fun q => P (q.2 0) * joint P U f t ((((U t).symm q.1).1, ((U t).symm q.1).2 - q.2 0), Fin.tail q.2)

variable (P : O → ℝ) (U : ℕ → Equiv.Perm (E × O)) (f : E × O → ℝ)

/-- summing over the history gives back the world with errors -/
theorem joint_world : ∀ t s, ∑ h, joint P U f t (s, h) = world (shift P) U f t s
  | 0, s => by simp [joint, world]
  | t+1, s => by
    rw [← (Fin.consEquiv (fun _ => O)).sum_comp, Fintype.sum_prod_type]
    simp only [joint, Fin.consEquiv, Equiv.coe_fn_mk, Fin.cons_zero, Fin.tail_cons, ← mul_sum, joint_world t]
    show _ = ∑ x, world (shift P) U f t (((U t).symm s).1, x) * P (((U t).symm s).2 - x)
    rw [← (Equiv.subLeft ((U t).symm s).2).sum_comp]
    refine sum_congr rfl fun a _ => ?_
    simp [mul_comm]

theorem joint_nonneg (hP : ∀ x, 0 ≤ P x) (hf : ∀ p, 0 ≤ f p) : ∀ t q, 0 ≤ joint P U f t q
  | 0, _ => hf _
  | t+1, _ => mul_nonneg (hP _) (joint_nonneg hP hf t _)

/-- one more error and one more step: a relabelling of (new error) × (old joint) -/
def relabel (t : ℕ) : (E × O) × (Fin (t+1) → O) ≃ O × ((E × O) × (Fin t → O)) where
  toFun q := (q.2 0, ((((U t).symm q.1).1, ((U t).symm q.1).2 - q.2 0), Fin.tail q.2))
  invFun r := (U t (r.2.1.1, r.2.1.2 + r.1), Fin.cons r.1 r.2.2)
  left_inv q := by simp
  right_inv r := by simp

theorem joint_total (P1 : ∑ x, P x = 1) (one : ∑ p, f p = 1) : ∀ t, ∑ q, joint P U f t q = 1
  | 0 => by rw [Fintype.sum_prod_type]; simpa [joint] using one
  | t+1 => by
    have : ∑ q, joint P U f (t+1) q = ∑ r : O × ((E × O) × (Fin t → O)), P r.1 * joint P U f t r.2 :=
      (relabel U t).sum_comp fun r => P r.1 * joint P U f t r.2
    rw [this, Fintype.sum_prod_type]
    simp only [← mul_sum, joint_total P1 one t, mul_one, P1]

/-- world and history together: nothing is ever lost -/
theorem joint_know [Nonempty E] (P1 : ∑ x, P x = 1) (one : ∑ p, f p = 1) : ∀ t, J (joint P U f t) = J f + t * J P
  | 0 => by
    have := J_equiv (Equiv.prodUnique (E × O) (Fin 0 → O)) f
    simp only [Nat.cast_zero, zero_mul, add_zero]; rw [← this]; rfl
  | t+1 => by
    have : J (joint P U f (t+1)) = J (fun r : O × ((E × O) × (Fin t → O)) => P r.1 * joint P U f t r.2) :=
      J_equiv (relabel U t) fun r => P r.1 * joint P U f t r.2
    rw [this, J_prod _ _ P1 (joint_total P U f P1 one t), joint_know P1 one t]; push_cast; ring

/-- law of the history alone: independent errors -/
theorem hist_law (one : ∑ p, f p = 1) : ∀ t h, ∑ s, joint P U f t (s, h) = ∏ i, P (h i)
  | 0, h => by simpa [joint] using one
  | t+1, h => by
    let a : E × O ≃ E × O := (U t).symm.trans ((Equiv.refl E).prodCongr (Equiv.subRight (h 0)))
    have : ∑ s, joint P U f (t+1) (s, h) = ∑ s, P (h 0) * joint P U f t (s, Fin.tail h) := a.sum_comp fun s => P (h 0) * joint P U f t (s, Fin.tail h)
    rw [this, ← mul_sum, hist_law one t, Fin.prod_univ_succ]; rfl
omit [AddCommGroup O] in
theorem hist_total (P1 : ∑ x, P x = 1) (t : ℕ) : ∑ h : Fin t → O, ∏ i, P (h i) = 1 := by
  classical
  rw [← Fintype.prod_sum (fun _ x => P x)]; simp [P1]
theorem hist_know (P1 : ∑ x, P x = 1) : ∀ t : ℕ, J (fun h : Fin t → O => ∏ i, P (h i)) = t * J P
  | 0 => by simp [J]
  | t+1 => by
    have : J (fun h : Fin (t+1) → O => ∏ i, P (h i)) = J (fun r : O × (Fin t → O) => P r.1 * ∏ i, P (r.2 i)) := by
      rw [← J_equiv (Fin.consEquiv (fun _ => O)) (fun h : Fin (t+1) → O => ∏ i, P (h i))]
      refine congrArg J (funext fun r => ?_)
      rw [Fin.prod_univ_succ]; simp [Fin.consEquiv]
    rw [this, J_prod P (fun h : Fin t → O => ∏ i, P (h i)) P1 (hist_total P P1 t), hist_know P1 t]; push_cast; ring

/-- **B2(i), identity.** The entropy produced in the world is exactly what the world still tells about the errors. -/
theorem produced_is_history [Nonempty E] (P1 : ∑ x, P x = 1) (one : ∑ p, f p = 1) (t : ℕ) :
    info (joint P U f t) = J f - J (world (shift P) U f t) := by
  unfold info
  rw [joint_know P U f P1 one t]
  simp only [joint_world, hist_law P U f one, hist_know P P1]; ring

/-- joint weights of outside and history, the observer ignored -/
noncomputable def outHist (t : ℕ) (q : E × (Fin t → O)) : ℝ := ∑ o, joint P U f t ((q.1, o), q.2)

/-- **B2(i).** The outside alone tells about the error history of the observer at least the entropy produced, minus one amount log|O|. -/
theorem outside_tells [Nonempty E] (hP : ∀ x, 0 ≤ P x) (P1 : ∑ x, P x = 1) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (t : ℕ) :
    J f - J (world (shift P) U f t) - Real.log (Fintype.card O) ≤ info (outHist P U f t) := by
  have jn := joint_nonneg P U f hP hf t
  -- (E × O) × F regrouped as (E × F) × O
  let e : (E × (Fin t → O)) × O ≃ (E × O) × (Fin t → O) :=
    { toFun := fun q => ((q.1.1, q.2), q.1.2), invFun := fun q => ((q.1.1, q.2), q.1.2), left_inv := fun _ => rfl, right_inv := fun _ => rfl }
  have c1 : J (joint P U f t) = J (outHist P U f t) + condO (fun q => joint P U f t (e q)) := by
    rw [← J_equiv e, chain]; rfl
  have c2 : condO (fun q => joint P U f t (e q)) ≤ Real.log (Fintype.card O) :=
    condO_le _ (fun _ => jn _) (by rw [e.sum_comp (joint P U f t)]; exact joint_total P U f P1 one t)
  have a : (fun x => ∑ h, outHist P U f t (x, h)) = fun x => ∑ o, world (shift P) U f t (x, o) := by
    funext x; unfold outHist; rw [sum_comm]; simp only [joint_world]
  have b : (fun h => ∑ x, outHist P U f t (x, h)) = fun h => ∏ i, P (h i) := by
    funext h; unfold outHist; rw [← hist_law P U f one t h, Fintype.sum_prod_type]
  have wn : ∀ s, 0 ≤ world (shift P) U f t s := fun s => by rw [← joint_world]; exact sum_nonneg fun _ _ => jn _
  have m : knowE (world (shift P) U f t) ≤ J (world (shift P) U f t) := by
    rw [chain (world (shift P) U f t)]; exact le_add_of_nonneg_right (condO_nonneg _ wn)
  have i := joint_know P U f P1 one t
  unfold info; rw [a, b, hist_know P P1]
  unfold knowE at m; linarith

/-- **B1 and B2(i) together.** If the observer is known to at least J0 at every tick, the outside must tell about its error history
at least (1-κ) J0 per tick, minus one amount log|O|. -/
theorem history_export [Nonempty E] {κ} (k1 : κ ≤ 1) (h : Noise κ (shift P)) (hP : ∀ x, 0 ≤ P x) (P1 : ∑ x, P x = 1) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1)
    (T : ℕ) (J0 : ℝ) (keep : ∀ t < T, J0 ≤ knowO (world (shift P) U f t)) :
    T * ((1-κ) * J0) - Real.log (Fintype.card O) ≤ info (outHist P U f T) := by
  have a := losses h U f hf T
  have e : T * J0 ≤ ∑ t ∈ range T, condO (world (shift P) U f t) := by
    have := card_nsmul_le_sum (range T) (fun t => condO (world (shift P) U f t)) J0 fun t ht =>
      (keep t (mem_range.1 ht)).trans (knowO_le_condO _ (world_nonneg h U f hf t))
    simpa using this
  have e' := mul_le_mul_of_nonneg_left e (show 0 ≤ 1-κ by linarith)
  have b := outside_tells P U f hP P1 hf one T
  nlinarith

/-- **B3, first half.** The observer itself can tell about its whole error history at most log|O|, at any time. -/
theorem observer_tells [Nonempty E] (hP : ∀ x, 0 ≤ P x) (hf : ∀ p, 0 ≤ f p) (P1 : ∑ x, P x = 1) (one : ∑ p, f p = 1) (t : ℕ) :
    info (fun q : O × (Fin t → O) => ∑ e, joint P U f t ((e, q.1), q.2)) ≤ Real.log (Fintype.card O) := by
  set g : O × (Fin t → O) → ℝ := fun q => ∑ e, joint P U f t ((e, q.1), q.2)
  have gn : ∀ q, 0 ≤ g q := fun q => sum_nonneg fun _ _ => joint_nonneg P U f hP hf t _
  have g1 : ∑ q, g q = 1 := by
    rw [← joint_total P U f P1 one t, Fintype.sum_prod_type, Fintype.sum_prod_type, Fintype.sum_prod_type_right]
    refine sum_congr rfl fun o _ => sum_comm
  have c : J g = J (fun h => ∑ o, g (o, h)) + condO (fun q : (Fin t → O) × O => g (q.2, q.1)) := by
    rw [← J_equiv (Equiv.prodComm (Fin t → O) O) g, chain]; rfl
  have d := condO_le (fun q : (Fin t → O) × O => g (q.2, q.1)) (fun _ => gn _) (by rw [← g1]; exact (Equiv.prodComm (Fin t → O) O).sum_comp g)
  have n := J_nonneg (fun a => ∑ b, g (a, b)) fun a => sum_nonneg fun _ _ => gn _
  unfold info; linarith

/-- the errors of the cells: each value replaced by a uniform one with probability d is a shift -/
theorem cells_shift {A : Type*} [Fintype A] [DecidableEq A] [AddCommGroup A] (d : ℝ) (n : ℕ) :
    all (fresh A d) n = shift (fun φ : Fin n → A => ∏ i, fresh A d 0 (φ i)) := by
  funext x y; unfold all shift
  refine prod_congr rfl fun i _ => ?_
  simp [fresh, sub_eq_zero, eq_comm]

/-- **History export for n cells with q values**, each replaced by a random value with probability d per tick -/
theorem history_export_cells {A : Type*} [Fintype A] [DecidableEq A] [AddCommGroup A] [Nonempty E] {d : ℝ} (h0 : 0 ≤ d) (h1 : d ≤ 1) (n : ℕ)
    (U : ℕ → Equiv.Perm (E × (Fin n → A))) (f : E × (Fin n → A) → ℝ) (hf : ∀ p, 0 ≤ f p) (one : ∑ p, f p = 1) (T : ℕ) (J0 : ℝ)
    (keep : ∀ t < T, J0 ≤ knowO (world (all (fresh A d) n) U f t)) :
    T * (d * J0) - n * Real.log (Fintype.card A) ≤ info (outHist (fun φ : Fin n → A => ∏ i, fresh A d 0 (φ i)) U f T) := by
  have N := fresh_noise (A := A) h0 h1
  have K := all_noise (by linarith) (by linarith) N n
  rw [cells_shift] at K keep
  have := history_export (fun φ : Fin n → A => ∏ i, fresh A d 0 (φ i)) U f (by linarith) K (fun φ => prod_nonneg fun i _ => N.nonneg _ _)
    (by rw [← Fintype.prod_sum (fun _ x => fresh A d 0 x)]; simp [N.total]) hf one T J0 keep
  simpa using this
end History
#print axioms History.produced_is_history
#print axioms History.outside_tells
#print axioms History.history_export
#print axioms History.observer_tells
#print axioms History.history_export_cells
