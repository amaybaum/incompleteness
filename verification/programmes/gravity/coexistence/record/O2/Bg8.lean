import Mathlib
import Freeze
/-! O2. The background of period 8×8×1×4 in which no pair of errors was found to grow: it solves the rule for ever,
and a single error on its line (0,0,·) becomes two signals that run away for ever, leaving nothing. -/
namespace Bg8
open Line Freeze

/-- rows x = 0..7, digits y = 0..7: 01000001 11011110 00100010 10101101 10010100 11011010 00100010 10111101 -/
def c8 (a b : ZMod 8) : Bool := Nat.testBit 13638125806277655426 (8*a.val+b.val)
def s8 (_ : ℕ) (x y _z : ℤ) : Bool := c8 (x : ZMod 8) (y : ZMod 8)

theorem rows : (List.range 8).map (fun a => (List.range 8).map fun b => (c8 a b).toNat) =
  [[0,1,0,0,0,0,0,1],[1,1,0,1,1,1,1,0],[0,0,1,0,0,0,1,0],[1,0,1,0,1,1,0,1],[1,0,0,1,0,1,0,0],[1,1,0,1,1,0,1,0],[0,0,1,0,0,0,1,0],[1,0,1,1,1,1,0,1]] := by decide +kernel

theorem cells : ∀ a b : ZMod 8, bal6 (c8 (a-1) b) (c8 (a+1) b) (c8 a (b-1)) (c8 a (b+1)) (c8 a b) (c8 a b) = true := by decide +kernel

theorem balanced (n : ℕ) (x y z : ℤ) : bal (s8 n) x y z = true := by
  unfold bal s8; push_cast; exact cells _ _

/-- period 4 background of the unchanged rule -/
theorem background : Rule (Freeze.field s8 fun _ _ _ _ => false) := balanced_background balanced

/-- wrong cells of the two signals: at tick n the cells (0,0,n) and (0,0,−n) -/
def D (n : ℕ) (x y z : ℤ) : Bool := decide (x = 0 ∧ y = 0 ∧ (z = n ∨ z = -n))

theorem line_col : c8 0 0 = false ∧ c8 1 0 = true ∧ c8 (-1) 0 = true ∧ c8 0 1 = true ∧ c8 0 (-1) = true := by decide +kernel
theorem side_ok : ∀ k : Bool,
    bal6 (xor (c8 0 0) k) (c8 2 0) (c8 1 (-1)) (c8 1 1) (c8 1 0) (c8 1 0) = true ∧
    bal6 (c8 (-2) 0) (xor (c8 0 0) k) (c8 (-1) (-1)) (c8 (-1) 1) (c8 (-1) 0) (c8 (-1) 0) = true ∧
    bal6 (c8 (-1) 1) (c8 1 1) (xor (c8 0 0) k) (c8 0 2) (c8 0 1) (c8 0 1) = true ∧
    bal6 (c8 (-1) (-1)) (c8 1 (-1)) (c8 0 (-2)) (xor (c8 0 0) k) (c8 0 (-1)) (c8 0 (-1)) = true := by decide +kernel

theorem law : Law s8 D := by
  intro t x y z
  by_cases h : x = 0 ∧ y = 0
  · obtain ⟨rfl, rfl⟩ := h
    obtain ⟨c0, c1, c2, c3, c4⟩ := line_col
    have k : ∀ n c, D n 0 0 c = decide (c = n ∨ c = -n) := by intro n c; simp [D]
    have k1 : D (t+1) (0-1) 0 z = false := by simp [D]
    have k2 : D (t+1) (0+1) 0 z = false := by simp [D]
    have k3 : D (t+1) 0 (0-1) z = false := by simp [D]
    have k4 : D (t+1) 0 (0+1) z = false := by simp [D]
    unfold bal; beta_reduce
    rw [k1, k2, k3, k4, k, k, k, k]
    unfold s8; push_cast; rw [c0, c1, c2, c3, c4]
    have b := bal_line false (decide (z-1 = ((t+1 : ℕ):ℤ) ∨ z-1 = -((t+1 : ℕ):ℤ))) (decide (z+1 = ((t+1 : ℕ):ℤ) ∨ z+1 = -((t+1 : ℕ):ℤ))) false
    have g := Freeze.fin (z = ((t+2 : ℕ):ℤ) ∨ z = -((t+2 : ℕ):ℤ)) (z = (t:ℤ) ∨ z = -(t:ℤ)) (z-1 = ((t+1 : ℕ):ℤ) ∨ z-1 = -((t+1 : ℕ):ℤ))
      (z+1 = ((t+1 : ℕ):ℤ) ∨ z+1 = -((t+1 : ℕ):ℤ)) False (by simp only [if_false]; push_cast; omega)
    simp only [Bool.not_false, Bool.xor_false] at b
    rw [decide_false, ← b] at g
    push_cast at g
    simpa only [Bool.xor_false] using g
  · have off : ∀ n c, D n x y c = false := by intro n c; unfold D; rw [decide_eq_false_iff_not]; rintro ⟨a, b, _⟩; exact h ⟨a, b⟩
    have w : bal (fun a b c => xor (s8 ((t+1)%2) a b c) (D (t+1) a b c)) x y z = true := by
      by_cases near : (x = 1 ∧ y = 0) ∨ (x = -1 ∧ y = 0) ∨ (x = 0 ∧ y = 1) ∨ (x = 0 ∧ y = -1)
      · unfold bal; beta_reduce; rw [off, off]
        rcases near with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · have a1 : D (t+1) (1+1) 0 z = false := by simp [D]
          have a2 : D (t+1) 1 (0-1) z = false := by simp [D]
          have a3 : D (t+1) 1 (0+1) z = false := by simp [D]
          rw [a1, a2, a3]; simpa [s8] using (side_ok (D (t+1) (1-1) 0 z)).1
        · have a1 : D (t+1) (-1-1) 0 z = false := by simp [D]
          have a2 : D (t+1) (-1) (0-1) z = false := by simp [D]
          have a3 : D (t+1) (-1) (0+1) z = false := by simp [D]
          rw [a1, a2, a3]; simpa [s8] using (side_ok (D (t+1) (-1+1) 0 z)).2.1
        · have a1 : D (t+1) (0-1) 1 z = false := by simp [D]
          have a2 : D (t+1) (0+1) 1 z = false := by simp [D]
          have a3 : D (t+1) 0 (1+1) z = false := by simp [D]
          rw [a1, a2, a3]; simpa [s8] using (side_ok (D (t+1) 0 (1-1) z)).2.2.1
        · have a1 : D (t+1) (0-1) (-1) z = false := by simp [D]
          have a2 : D (t+1) (0+1) (-1) z = false := by simp [D]
          have a3 : D (t+1) 0 (-1-1) z = false := by simp [D]
          rw [a1, a2, a3]; simpa [s8] using (side_ok (D (t+1) 0 (-1+1) z)).2.2.2
      · have f : ∀ a b c, ((a = x-1 ∨ a = x+1) ∧ b = y) ∨ (a = x ∧ (b = y-1 ∨ b = y+1)) → D (t+1) a b c = false := by
          intro a b c q; unfold D; rw [decide_eq_false_iff_not]; rintro ⟨p, r, _⟩; omega
        have g := balanced ((t+1)%2) x y z
        unfold bal at g ⊢; beta_reduce
        rw [off, off, f _ _ _ (by omega), f _ _ _ (by omega), f _ _ _ (by omega), f _ _ _ (by omega)]
        simpa only [Bool.xor_false] using g
    rw [w, off, off]; rfl

/-- **Signals.** The history with one wrong cell (0,0,0) at tick 0 is an exact solution; at tick n exactly (0,0,±n) are wrong. -/
theorem signals : Rule (Freeze.field s8 D) := law_rule law
end Bg8
#print axioms Bg8.rows
#print axioms Bg8.background
#print axioms Bg8.signals
