import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Reusing the same detector bias

One port, with total drive one and balanced dose 1/2. A writer is
autonomously ready at its old gap for the next packet. Only a silent
site can carry the subthreshold term. All probabilities refer to one
initial stock. The mass function below can be the finite sum for #1943.
The proofs need only the explicitly named properties of that function.
-/

namespace OldBias

set_option autoImplicit false

/-- Second packet. The first comparison is inclusive. -/
def later (g x r : ℝ) : Prop :=
  (g ≤ x ∧ g ≤ 1/2) ∨ (x < g ∧ g ≤ 1/2 + r*x)

/-- A previously quiet site can add an edge but cannot suppress
the response of a balanced-ready site. -/
theorem excess (g x r : ℝ) (hx : 0 ≤ x) (hr : 0 ≤ r) :
    later g x r ↔
      g ≤ 1/2 ∨ (1/2 < g ∧ x < g ∧ g ≤ 1/2 + r*x) := by
  constructor
  · rintro (⟨_, h⟩ | ⟨hs, h⟩)
    · exact Or.inl h
    · rcases le_or_gt g (1/2) with e | e
      · exact Or.inl e
      · exact Or.inr ⟨e, hs, h⟩
  · rintro (h | ⟨_, hs, h⟩)
    · rcases le_or_gt g x with e | e
      · exact Or.inl ⟨e, h⟩
      · exact Or.inr ⟨e, by linarith [mul_nonneg hr hx]⟩
    · exact Or.inr ⟨hs, h⟩

/-- The old balanced bit is the complete second response over the
whole lossless drive range if the high gaps clear the retained excess. -/
theorem same_bit (g x r : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1) (hr : 0 ≤ r)
    (margin : 1/2 < g → 1/2 + r < g) :
    later g x r ↔ g ≤ 1/2 := by
  rw [excess g x r hx hr]
  refine ⟨?_, Or.inl⟩
  rintro (h | ⟨hg, _, h⟩)
  · exact h
  · linarith [margin hg, mul_le_mul_of_nonneg_left hu hr]

variable {Ω : Type} (mass : (Ω → Prop) → ℝ) (gap : Ω → ℝ)

/-- Both recorded bits at one port. The other port is left free. -/
noncomputable def both (x : ℝ) (out : Ω → Prop) : ℝ :=
  mass (fun i => gap i ≤ x ∧ out i)

/-- Nesting of the first cut and the restored writer cut fixes the
overlap. The silent response is arbitrary, even on held-out rows. -/
theorem repeat_mass (x : ℝ) (out : Ω → Prop)
    (restore : ∀ i, gap i ≤ x → (out i ↔ gap i ≤ 1/2))
    (fresh : mass (fun i => gap i ≤ x) = x)
    (half : mass (fun i => gap i ≤ 1/2) = 1/2) :
    both mass gap x out = min x (1/2) := by
  unfold both
  rcases le_total x (1/2 : ℝ) with h | h
  · rw [min_eq_left h]
    refine Eq.trans (congrArg mass ?_) fresh
    exact funext fun i => propext
      ⟨fun a => a.1, fun a => ⟨a, (restore i a).2 (a.trans h)⟩⟩
  · rw [min_eq_right h]
    refine Eq.trans (congrArg mass ?_) half
    exact funext fun i => propext
      ⟨fun a => (restore i a.1).1 a.2,
       fun a => ⟨a.trans h, (restore i (a.trans h)).2 a⟩⟩

/-- Premise reduction. At the two balanced phases the first writer
need only be able to respond again. At full dose any repeat must be
balanced-ready. No second marginal, silent law or exact half mass
appears. The phase-zero port is dark on the first slot. -/
theorem pair_conflict (bright dark plus minus : Ω → Prop)
    (mono : ∀ a b : Ω → Prop, (∀ i, a i → b i) → mass a ≤ mass b)
    (empty : mass (fun _ => False) = 0)
    (positive : 0 < mass (fun i => gap i ≤ 1/2))
    (armed : ∀ i, 0 < gap i)
    (hb : ∀ i, gap i ≤ 1 → bright i → gap i ≤ 1/2)
    (hp : ∀ i, gap i ≤ 1/2 → plus i)
    (hm : ∀ i, gap i ≤ 1/2 → minus i) :
    both mass gap 1 bright + both mass gap 0 dark <
      both mass gap (1/2) plus + both mass gap (1/2) minus := by
  unfold both
  have d := mono (fun i => gap i ≤ 0 ∧ dark i) (fun _ => False)
    (fun i h => (not_le_of_gt (armed i)) h.1)
  have b := mono (fun i => gap i ≤ 1 ∧ bright i)
    (fun i => gap i ≤ 1/2) (fun i h => hb i h.1 h.2)
  have p := mono (fun i => gap i ≤ 1/2)
    (fun i => gap i ≤ 1/2 ∧ plus i) (fun i h => ⟨h, hp i h⟩)
  have m := mono (fun i => gap i ≤ 1/2)
    (fun i => gap i ≤ 1/2 ∧ minus i) (fun i h => ⟨h, hm i h⟩)
  linarith

/-- With writers disarmed, a second singleton can have only one
first parent. Once its marginal scales with the eligible first
probability, subtraction fixes the blank in the same row. -/
theorem disarmed_row (p scale blank change : ℝ)
    (total : blank + change = p) (only : change = p * scale) :
    blank = p * (1 - scale) := by
  rw [mul_sub, mul_one]
  linarith

#print axioms excess
#print axioms same_bit
#print axioms repeat_mass
#print axioms pair_conflict
#print axioms disarmed_row

end OldBias
