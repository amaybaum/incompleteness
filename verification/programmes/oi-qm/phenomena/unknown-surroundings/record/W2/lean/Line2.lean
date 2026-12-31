import Copies
/-! Two neighbouring columns A = (0,0), B = (0,1) on stripes.  One parity half-world of them is ONE line u with the rule
u(t+2,z) = u(t,z) xor [u(t+1,z-1) + u(t+1,z+1) > u(t+1,z)].  Marks written this way solve the raw rule at every cell of ℤ³. -/
namespace Line2
open Copies
def LineLaw (u : Nat → Int → Bool) : Prop :=
  ∀ t z, u (t+2) z = xor (u t z) (decide ((u (t+1) (z-1)).toNat + (u (t+1) (z+1)).toNat > (u (t+1) z).toNat))
/-- the column that belongs to tick t and height z -/
def marks (u : Nat → Int → Bool) (t : Nat) (x y z : Int) : Bool :=
  decide (x = 0 ∧ (y = 0 ∨ y = 1) ∧ ((t:Int) + y + z) % 2 = 0) && u t z

theorem on (u : Nat → Int → Bool) (t : Nat) (z y : Int) (h : y = 0 ∨ y = 1) (p : ((t:Int) + y + z) % 2 = 0) : marks u t 0 y z = u t z := by
  unfold marks; rw [decide_eq_true ⟨rfl, h, p⟩]; rfl
theorem off (u : Nat → Int → Bool) (t : Nat) (x y z : Int) (h : ¬ (x = 0 ∧ (y = 0 ∨ y = 1) ∧ ((t:Int) + y + z) % 2 = 0)) : marks u t x y z = false := by
  unfold marks; rw [decide_eq_false h]; rfl

theorem two_columns (u) (hu : LineLaw u) : ∀ t x y z, RuleAt (field (marks u)) t x y z := by
  intro t x y z
  rw [law_iff]
  unfold LawAt kk
  by_cases h : x = 0 ∧ (y = 0 ∨ y = 1) ∧ ((t:Int) + y + z) % 2 = 0
  · obtain ⟨rfl, hy, p⟩ := h
    rw [on u (t+2) z y hy (by omega), on u t z y hy p, on u (t+1) (z-1) y hy (by omega), on u (t+1) (z+1) y hy (by omega),
      off u (t+1) (0-1) y z (by omega), off u (t+1) (0+1) y z (by omega), hu t z]
    rcases hy with rfl | rfl
    · rw [off u (t+1) 0 (0-1) z (by omega), on u (t+1) z (0+1) (by omega) (by omega)]
      cases u t z <;> cases u (t+1) z <;> cases u (t+1) (z-1) <;> cases u (t+1) (z+1) <;> rfl
    · rw [off u (t+1) 0 (1+1) z (by omega), on u (t+1) z (1-1) (by omega) (by omega)]
      cases u t z <;> cases u (t+1) z <;> cases u (t+1) (z-1) <;> cases u (t+1) (z+1) <;> rfl
  · rw [off u (t+2) x y z (by omega), off u t x y z h]
    by_cases hc : x = 0 ∧ (y = 0 ∨ y = 1)
    · obtain ⟨rfl, hy⟩ := hc
      rw [off u (t+1) 0 y (z-1) (by omega), off u (t+1) 0 y (z+1) (by omega), off u (t+1) (0-1) y z (by omega), off u (t+1) (0+1) y z (by omega)]
      rcases hy with rfl | rfl
      · rw [off u (t+1) 0 (0-1) z (by omega)]; cases marks u (t+1) 0 (0+1) z <;> rfl
      · rw [off u (t+1) 0 (1+1) z (by omega)]; cases marks u (t+1) 0 (1-1) z <;> rfl
    · rw [off u (t+1) x y (z-1) (by omega), off u (t+1) x y (z+1) (by omega)]
      by_cases x0 : x = 0
      · subst x0
        rw [off u (t+1) (0-1) y z (by omega), off u (t+1) (0+1) y z (by omega)]
        by_cases y1 : y = -1
        · subst y1; rw [off u (t+1) 0 (-1-1) z (by omega)]; cases marks u (t+1) 0 (-1+1) z <;> rfl
        · rw [off u (t+1) 0 (y+1) z (by omega)]; cases marks u (t+1) 0 (y-1) z <;> rfl
      · rw [off u (t+1) x (y-1) z (by omega), off u (t+1) x (y+1) z (by omega)]
        by_cases x1 : x = -1
        · subst x1; rw [off u (t+1) (-1-1) y z (by omega)]; cases marks u (t+1) (-1+1) y z <;> rfl
        · rw [off u (t+1) (x+1) y z (by omega)]; cases marks u (t+1) (x-1) y z <;> rfl
end Line2
#print axioms Line2.two_columns
