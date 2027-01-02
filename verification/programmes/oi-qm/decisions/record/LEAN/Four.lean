import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.Abel
/-! CRIT's lemma for n = 2 (two cells of bits, 16 states). `w` = the pairing. -/
set_option synthInstance.maxSize 2000
set_option synthInstance.maxHeartbeats 400000
set_option maxRecDepth 20000
namespace Four
abbrev V := (ZMod 2 × ZMod 2) × (ZMod 2 × ZMod 2)
def w (u v : V) : ZMod 2 := u.1.1 * v.1.2 + u.1.2 * v.1.1 + (u.2.1 * v.2.2 + u.2.2 * v.2.1)

/-- with one point at 0: ALL CASES -/
theorem at_zero : ∀ a : V, a ≠ 0 → ∀ b : V, b ≠ 0 → b ≠ a → ∀ c : V, c ≠ 0 → c ≠ a → c ≠ b → ¬ (c = a + b ∧ w a b = 0) →
    ∃ r : V, r ≠ 0 ∧ (w a r = 0 → a = r) ∧ (w b r = 0 → b = r) ∧ (w c r = 0 → c = r) := by decide +kernel

/-- **Four different states that aren't a shifted Lagrangian plane are opened.** `r` spans `R` (the half-known helper),
`S = {y | w (y + x) r = 0}` is a coset of `R^⊥`, and the points of the set in `S` all lie in ONE coset `{x, x + r}` of `R`:
the record's content is the same for all of them. (`x` itself lies in `S`, so `S` does meet the set.) -/
theorem four_opened (x a b c : V) (h1 : a ≠ x) (h2 : b ≠ x) (h3 : c ≠ x) (h4 : b ≠ a) (h5 : c ≠ a) (h6 : c ≠ b)
    (no : ¬ (c + x = (a + x) + (b + x) ∧ w (a + x) (b + x) = 0)) :
    ∃ r : V, r ≠ 0 ∧ ∀ y ∈ [x, a, b, c], w (y + x) r = 0 → y = x ∨ y = x + r := by
  have two : ∀ u v : V, u + v = 0 ↔ u = v := by decide +kernel
  have back : ∀ u v t : V, u + v = t → u = v + t := by decide +kernel
  have inj : ∀ u v : V, u ≠ v → u + x ≠ v + x := fun u v h e => h (add_right_cancel e)
  obtain ⟨r, hr, ha, hb, hc⟩ := at_zero (a + x) (fun e => h1 ((two _ _).1 e)) (b + x) (fun e => h2 ((two _ _).1 e)) (inj _ _ h4)
    (c + x) (fun e => h3 ((two _ _).1 e)) (inj _ _ h5) (inj _ _ h6) no
  refine ⟨r, hr, fun y hy k => ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hy
  rcases hy with rfl | rfl | rfl | rfl
  · exact .inl rfl
  · exact .inr (back _ _ _ (ha k))
  · exact .inr (back _ _ _ (hb k))
  · exact .inr (back _ _ _ (hc k))

/-- **Control: Lagrangian planes resist**, for every `r`: some point of the plane lies in `R^⊥` but not in `R`. -/
theorem planes_resist : ∀ a b : V, a ≠ 0 → b ≠ 0 → a ≠ b → w a b = 0 → ∀ r : V, r ≠ 0 →
    ∃ y ∈ [a, b, a + b], w y r = 0 ∧ y ≠ r := by decide +kernel
end Four
#print axioms Four.four_opened
#print axioms Four.planes_resist
