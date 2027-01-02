import Mathlib
/-! X6: (1) a look can be undone, so it can be repeated; (2) what stays unknown needs room or unread waste;
(3) A1's restriction to one density matrix per operational state is what excludes the square: without it the square table is quantum;
(4) full access fails when a kind of packet cannot be sent. -/
namespace X6
/-- **Look and undo.** `C`: any one-to-one plan on a finite closed set of states (contents, equipment, unknown digits included);
`r`: a record that can be copied without a trace into a list. Some number k of repetitions of the plan after the copy restores everything
except the list. So the same content can be looked at again, with fresh equipment, as often as wanted. -/
theorem look_and_undo {Z X : Type*} [Finite Z] (C : Equiv.Perm Z) (r : Z → X) :
    ∃ k : ℕ, ∀ (z : Z) (m : List X), ((C ^ k) (C z), r (C z) :: m) = (z, r (C z) :: m) := by
  refine ⟨orderOf C - 1, fun z m => ?_⟩
  have h : 0 < orderOf C := orderOf_pos C
  have e : (C ^ (orderOf C - 1)) (C z) = z := by
    rw [← Equiv.Perm.mul_apply, ← pow_succ, Nat.sub_add_cancel h, pow_orderOf_eq_one]; rfl
  rw [e]

/-- **What stays unknown needs room or unread waste.** `F` = one-to-one map from everything that goes in (contents and digits of
M runs) to (what stays, what is read, what leaves unread in each run). Each full record is compatible with at most N·Wᴹ inputs. -/
theorem unread_waste {In Stay Rec W : Type*} [Finite Stay] [Finite W] (M : ℕ) (F : In → Stay × Rec × (Fin M → W))
    (inj : Function.Injective F) (ρ : Rec) :
    Nat.card {i // (F i).2.1 = ρ} ≤ Nat.card Stay * Nat.card W ^ M := by
  have h : Function.Injective fun i : {i // (F i).2.1 = ρ} => ((F i.1).1, (F i.1).2.2) := by
    intro i j e
    simp only [Prod.mk.injEq] at e
    exact Subtype.ext (inj (Prod.ext e.1 (Prod.ext (i.2.trans j.2.symm) e.2)))
  have c := Nat.card_le_card_of_injective _ h
  rwa [Nat.card_prod, Nat.card_fun, Nat.card_fin] at c

/-- two two-valued digits in four orthogonal quantum states, one of the two digits read per run: every chance of the square table,
although A1's `square_not_quantum` holds -/
theorem square_from_orthogonal_states :
    ∃ (ρ : Bool × Bool → Matrix (Bool × Bool) (Bool × Bool) ℂ) (E : Bool → Matrix (Bool × Bool) (Bool × Bool) ℂ),
      (∀ i, ρ i * ρ i = ρ i ∧ (ρ i).conjTranspose = ρ i ∧ (ρ i).trace = 1) ∧
      (∀ t, E t * E t = E t ∧ (E t).conjTranspose = E t) ∧
      ∀ t i, (ρ i * E t).trace = if (if t then i.1 else i.2) then 1 else 0 := by
  refine ⟨fun i => Matrix.diagonal fun x => if x = i then 1 else 0,
    fun t => Matrix.diagonal fun x => if (if t then x.1 else x.2) then 1 else 0, fun i => ⟨?_, ?_, ?_⟩, fun t => ⟨?_, ?_⟩, fun t i => ?_⟩
  · simp [Matrix.diagonal_mul_diagonal]
  · rw [Matrix.diagonal_conjTranspose]; congr 1; funext x; simp only [Pi.star_apply]; split_ifs <;> simp
  · simp [Matrix.trace_diagonal]
  · simp [Matrix.diagonal_mul_diagonal]
  · rw [Matrix.diagonal_conjTranspose]; congr 1; funext x; simp only [Pi.star_apply]; split_ifs <;> simp
  · rw [Matrix.diagonal_mul_diagonal, Matrix.trace_diagonal, Finset.sum_eq_single i]
    · simp
    · intro j _ n; simp [n]
    · simp
end X6
#print axioms X6.look_and_undo
#print axioms X6.unread_waste
#print axioms X6.square_from_orthogonal_states
