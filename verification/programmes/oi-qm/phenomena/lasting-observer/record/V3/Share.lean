import Stream
/-! V3.  U5's T2 without the assumption "each arrival meets O once", and for a start that is only injected into (observer now, outside now).
This is the form that fits a finite region of the rounded rule on the infinite lattice: S = unknown cells of the start (finitely many, the rest fixed),
V = the two slices outside O in the ball that the unknown cells can have reached. -/
namespace Share
open Finset Forget Export Stream
variable {S X M O V : Type*} [Fintype S] [Fintype X] [Fintype M] [Fintype O] [Fintype V] [DecidableEq X] [DecidableEq M] [DecidableEq O] [DecidableEq V]
/-- a one-to-one readout keeps the entropy -/
theorem H_law_inj (p : S → ℝ) (m : S → X) (inj : Function.Injective m) : H (law p m) = H p := by
  have l : ∀ s, law p m (m s) = p s := by
    intro s; unfold law; rw [sum_eq_single s]
    · simp
    · intro b _ h; rw [if_neg fun e => h (inj e)]
    · simp
  unfold H
  have e : ∑ x, law p m x * Real.log (law p m x) = ∑ s, p s * Real.log (law p m (m s)) := by
    have : ∀ x, law p m x * Real.log (law p m x) = ∑ s, if m s = x then p s * Real.log (law p m x) else 0 := by
      intro x; conv_lhs => rw [show law p m x * Real.log (law p m x) = (∑ s, if m s = x then p s else 0) * Real.log (law p m x) from rfl]
      rw [sum_mul]; exact sum_congr rfl fun s _ => by split_ifs <;> simp
    simp only [this]; rw [sum_comm]; simp
  rw [e]; simp only [l]
/-- H(m | o) and I(m ; v | o) for quantities of the start -/
noncomputable def lacks (p : S → ℝ) (m : S → M) (o : S → O) : ℝ := H (law p fun s => (m s, o s)) - H (law p o)
noncomputable def toldGiven (p : S → ℝ) (m : S → M) (v : S → V) (o : S → O) : ℝ :=
  H (law p fun s => (m s, o s)) + H (law p fun s => (v s, o s)) - H (law p o) - H (law p fun s => (m s, v s, o s))
/-- **Exact share.**  If (observer now, outside now) fixes the start, then what the outside adds to the observer about ANY quantity m of the start
(its own history or anybody else's) is exactly what the observer lacks about it.  No law of large numbers, no error model, no property of "own". -/
theorem exact_share (p : S → ℝ) (o : S → O) (v : S → V) (inj : Function.Injective fun s => (v s, o s)) (m : S → M) :
    toldGiven p m v o = lacks p m o := by
  have a := H_law_inj p (fun s => (v s, o s)) inj
  have b := H_law_inj p (fun s => (m s, v s, o s)) fun s t h => inj (Prod.ext (congrArg (·.2.1) h) (congrArg (·.2.2) h))
  unfold toldGiven lacks; rw [a, b]; ring
/-- and the observer lacks at least H(m) − log|O|: pure counting, true for any world, reversible or not -/
theorem counting [Nonempty O] [Nonempty M] (p : S → ℝ) (hp : ∀ s, 0 ≤ p s) (one : ∑ s, p s = 1) (o : S → O) (m : S → M) :
    H (law p m) - Real.log (Fintype.card O) ≤ lacks p m o := by
  have n1 := law_total p o; rw [one] at n1
  have a : H (law p o) ≤ Real.log (Fintype.card O) := by have := J_nonneg _ (law_nonneg p hp o); rw [J_eq _ n1] at this; linarith
  have b : H (law p m) ≤ H (law p fun s => (m s, o s)) := by
    have k := H_law_le (law p fun s => (m s, o s)) (law_nonneg p hp _) fun q : M × O => q.1
    have e : law (law p fun s => (m s, o s)) (fun q : M × O => q.1) = law p m := by
      funext x; unfold law; simp only [← sum_filter]
      rw [sum_filter, Fintype.sum_prod_type]
      simp only [sum_filter]
      rw [sum_comm]
      simp only [Prod.mk.injEq]
      rw [sum_congr rfl fun o' _ => sum_eq_single x (by intro b _ h; simp [h]) (by simp)]
      simp only [if_true]; rw [sum_comm]
      refine sum_congr rfl fun s _ => ?_
      by_cases h : m s = x <;> simp [h]
    rwa [e] at k
  unfold lacks; linarith
end Share
#print axioms Share.exact_share
#print axioms Share.counting
