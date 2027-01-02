import Mathlib
import Freeze
/-! O2. A signal line need not be straight. Background: s = (⌊(x−y)/2⌋ + z) mod 2, period 4 in time. Its signals run on staircases
(k,k,z) → (k+1,k,z) → (k+1,k+1,z) → …; no cell of it lies on a straight signal line, so the two theorems of Freeze.lean do not apply.
Still one signal and one wrong cell beside it make an eternal source. -/
namespace Stairs
open Line Freeze

def stairs (_ : ℕ) (x y z : ℤ) : Bool := decide (((x-y)/2+z) % 2 = 1)

/-- errors on two stacked staircases (z = 0 and z = 1), numbered by x+y, with the pattern of `Freeze.twoD` -/
def D (n : ℕ) (x y z : ℤ) : Bool :=
  decide ((x-y = 0 ∨ x-y = 1) ∧ ((z = 0 ∧ s0 n (x+y)) ∨ (z = 1 ∧ s1 n (x+y))))

theorem opp4 : ∀ c a b e g : Bool, a.toNat+b.toNat+e.toNat+g.toNat ≤ 2 →
    bal6 (xor (!c) a) c c (xor (!c) b) (xor (!c) e) (xor (!c) g) = true ∧
    bal6 c (xor (!c) a) (xor (!c) b) c (xor (!c) e) (xor (!c) g) = true := by decide

/-- colours of the six neighbours: two equal, four opposite -/
theorem col_even {x y z : ℤ} (n : ℕ) (h : (x-y)%2 = 0) : stairs n (x-1) y z = !stairs n x y z ∧ stairs n (x+1) y z = stairs n x y z ∧
    stairs n x (y-1) z = stairs n x y z ∧ stairs n x (y+1) z = !stairs n x y z ∧ stairs n x y (z-1) = !stairs n x y z ∧ stairs n x y (z+1) = !stairs n x y z := by
  unfold stairs
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (rw [Bool.eq_iff_iff]; simp only [Bool.not_eq_true', decide_eq_true_eq, decide_eq_false_iff_not]; omega)
theorem col_odd {x y z : ℤ} (n : ℕ) (h : (x-y)%2 = 1) : stairs n (x-1) y z = stairs n x y z ∧ stairs n (x+1) y z = !stairs n x y z ∧
    stairs n x (y-1) z = !stairs n x y z ∧ stairs n x (y+1) z = stairs n x y z ∧ stairs n x y (z-1) = !stairs n x y z ∧ stairs n x y (z+1) = !stairs n x y z := by
  unfold stairs
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> (rw [Bool.eq_iff_iff]; simp only [Bool.not_eq_true', decide_eq_true_eq, decide_eq_false_iff_not]; omega)

theorem stairs_balanced (n : ℕ) (x y z : ℤ) : bal (stairs n) x y z = true := by
  unfold bal
  rcases (by omega : (x-y)%2 = 0 ∨ (x-y)%2 = 1) with h | h
  · obtain ⟨a, b, c, d, e, f⟩ := col_even (z := z) n h
    rw [a, b, c, d, e, f]; cases stairs n x y z <;> decide
  · obtain ⟨a, b, c, d, e, f⟩ := col_odd (z := z) n h
    rw [a, b, c, d, e, f]; cases stairs n x y z <;> decide

/-- the rule of a wire: neighbours l, r on the wire, one wrong side neighbour k -/
theorem wire : ∀ c l r k : Bool,
    (!bal6 (!c) (xor c r) (xor c l) (!c) (!c) (xor (!c) k)) = decide (k.toNat < l.toNat + r.toNat) ∧
    (!bal6 (!c) (xor c r) (xor c l) (!c) (xor (!c) k) (!c)) = decide (k.toNat < l.toNat + r.toNat) ∧
    (!bal6 (xor c l) (!c) (!c) (xor c r) (!c) (xor (!c) k)) = decide (k.toNat < l.toNat + r.toNat) ∧
    (!bal6 (xor c l) (!c) (!c) (xor c r) (xor (!c) k) (!c)) = decide (k.toNat < l.toNat + r.toNat) := by decide

theorem D0 {n : ℕ} {x y : ℤ} (h : x-y = 0 ∨ x-y = 1) : D n x y 0 = decide (s0 n (x+y)) := by simp [D, h]
theorem D1 {n : ℕ} {x y : ℤ} (h : x-y = 0 ∨ x-y = 1) : D n x y 1 = decide (s1 n (x+y)) := by simp [D, h]
theorem Doff {n : ℕ} {x y z : ℤ} (h : ¬(x-y = 0 ∨ x-y = 1) ∨ (z ≠ 0 ∧ z ≠ 1)) : D n x y z = false := by
  unfold D; rw [decide_eq_false_iff_not]; rintro ⟨a, ⟨b, _⟩ | ⟨b, _⟩⟩ <;> rcases h with h | h <;> first | exact h a | exact h.1 b | exact h.2 b

theorem law : Law stairs D := by
  intro t x y z
  unfold bal
  beta_reduce
  by_cases on : (x-y = 0 ∨ x-y = 1) ∧ (z = 0 ∨ z = 1)
  · obtain ⟨hd, hz⟩ := on
    have i1 : x + (y-1) = x+y-1 := by ring
    have i2 : x + 1 + y = x+y+1 := by ring
    have i3 : x - 1 + y = x+y-1 := by ring
    have i4 : x + (y+1) = x+y+1 := by ring
    rcases hd with hd | hd <;> rcases hz with rfl | rfl
    · obtain ⟨a, b, c, d, e, f⟩ := col_even (z := 0) ((t+1)%2) (by omega : (x-y)%2 = 0)
      rw [a, b, c, d, e, f, Doff (x := x-1) (by omega), Doff (y := y+1) (by omega), Doff (z := 0-1) (by omega), zero_add,
        D0 (x := x+1) (by omega), D0 (y := y-1) (by omega), D1 (by omega), D0 (by omega), D0 (by omega), i1, i2, s0_step t (x+y)]
      simp only [Bool.xor_false]; rw [(wire _ _ _ _).1]
    · obtain ⟨a, b, c, d, e, f⟩ := col_even (z := 1) ((t+1)%2) (by omega : (x-y)%2 = 0)
      rw [a, b, c, d, e, f, Doff (x := x-1) (by omega), Doff (y := y+1) (by omega), Doff (z := 1+1) (by omega), sub_self,
        D1 (x := x+1) (by omega), D1 (y := y-1) (by omega), D0 (by omega), D1 (by omega), D1 (by omega), i1, i2, s1_step t (x+y)]
      simp only [Bool.xor_false]; rw [(wire _ _ _ _).2.1]
    · obtain ⟨a, b, c, d, e, f⟩ := col_odd (z := 0) ((t+1)%2) (by omega : (x-y)%2 = 1)
      rw [a, b, c, d, e, f, Doff (x := x+1) (by omega), Doff (y := y-1) (by omega), Doff (z := 0-1) (by omega), zero_add,
        D0 (x := x-1) (by omega), D0 (y := y+1) (by omega), D1 (by omega), D0 (by omega), D0 (by omega), i3, i4, s0_step t (x+y)]
      simp only [Bool.xor_false]; rw [(wire _ _ _ _).2.2.1]
    · obtain ⟨a, b, c, d, e, f⟩ := col_odd (z := 1) ((t+1)%2) (by omega : (x-y)%2 = 1)
      rw [a, b, c, d, e, f, Doff (x := x+1) (by omega), Doff (y := y-1) (by omega), Doff (z := 1+1) (by omega), sub_self,
        D1 (x := x-1) (by omega), D1 (y := y+1) (by omega), D0 (by omega), D1 (by omega), D1 (by omega), i3, i4, s1_step t (x+y)]
      simp only [Bool.xor_false]; rw [(wire _ _ _ _).2.2.2]
  · have off : ∀ n, D n x y z = false := fun n => Doff (by omega)
    rw [off, off]
    have b1 : ∀ b : Bool, b.toNat ≤ 1 := by decide
    have key : ∀ A B E G : Bool, ((A = true ∨ B = true) → (z = 0 ∨ z = 1)) → (E = true → z = 1 + 1 ∧ (x-y=0 ∨ x-y=1)) →
        (G = true → z + 1 = 0 ∧ (x-y=0 ∨ x-y=1)) → A.toNat+B.toNat+E.toNat+G.toNat ≤ 2 := by
      intro A B E G h1 h2 h3
      cases A <;> cases B <;> cases E <;> cases G <;> simp at * <;> omega
    have pos : ∀ {n : ℕ} {a b c : ℤ}, D n a b c = true → (a-b = 0 ∨ a-b = 1) ∧ (c = 0 ∨ c = 1) := by
      intro n a b c h
      by_contra q
      rw [Doff (by omega)] at h; exact absurd h (by decide)
    rcases (by omega : (x-y)%2 = 0 ∨ (x-y)%2 = 1) with h | h
    · obtain ⟨a, b, c, d, e, f⟩ := col_even (z := z) ((t+1)%2) h
      rw [a, b, c, d, e, f, Doff (x := x+1) (by omega), Doff (y := y-1) (by omega), Bool.xor_false]
      rw [(opp4 _ _ _ _ _ (key _ _ _ _ ?_ ?_ ?_)).1]; · rfl
      · rintro (q | q) <;> exact (pos q).2
      · intro q; have := pos q; omega
      · intro q; have := pos q; omega
    · obtain ⟨a, b, c, d, e, f⟩ := col_odd (z := z) ((t+1)%2) h
      rw [a, b, c, d, e, f, Doff (x := x-1) (by omega), Doff (y := y+1) (by omega), Bool.xor_false]
      rw [(opp4 _ _ _ _ _ (key _ _ _ _ ?_ ?_ ?_)).2]; · rfl
      · rintro (q | q) <;> exact (pos q).2
      · intro q; have := pos q; omega
      · intro q; have := pos q; omega

/-- **An eternal source on staircases.** Start: a signal passes (1,0,0) → (1,1,0), and the cell (1,0,1) above is wrong.
Then (1,0,0) and (1,0,1) hold each other wrong for ever, and every sixth tick a new wrong cell runs down the staircase:
at tick t all cells number 5+6j−t ≤ 0 of it are wrong. -/
theorem stairs_source {X} (hX : Rule X) (h0 : X 0 = field stairs D 0) (h1 : X 1 = field stairs D 1) :
    (∀ t, X t = field stairs D t) ∧
    (∀ t, X t 1 0 (t%2) ≠ ti (bg stairs t 1 0 (t%2))) ∧
    ∀ (t j : ℕ) (x y : ℤ), (x-y = 0 ∨ x-y = 1) → 6*j+5 ≤ t → x+y = 6*j+5-t → X t x y 0 ≠ ti (bg stairs t x y 0) := by
  have E : ∀ t, X t = field stairs D t := fun t => unique hX (law_rule law) h0 h1 t
  have ne : ∀ a : Bool, ti (xor a true) ≠ ti a := by decide
  refine ⟨E, fun t => ?_, fun t j x y h ht hxy => ?_⟩
  · rw [E t]; unfold Freeze.field
    have : D t 1 0 (t%2) = true := by
      rcases (by omega : t%2 = 0 ∨ t%2 = 1) with h | h
      · have g : (t:ℤ)%2 = 0 := by omega
        simp [D, s0, h, g]
      · have g : (t:ℤ)%2 = 1 := by omega
        simp [D, s1, h, g]
    rw [this]; exact ne _
  · rw [E t]; unfold Freeze.field
    have q : s0 t (x+y) := by unfold s0; omega
    have : D t x y 0 = true := by rw [D0 h]; simpa using q
    rw [this]; exact ne _

/-- what the start is: at tick 0 only (1,0,0) wrong, at tick 1 only (1,1,0) and (1,0,1) -/
theorem start (x y z : ℤ) : (D 0 x y z = decide (x = 1 ∧ y = 0 ∧ z = 0)) ∧
    (D 1 x y z = decide ((x = 1 ∧ y = 1 ∧ z = 0) ∨ (x = 1 ∧ y = 0 ∧ z = 1))) := by
  constructor <;> unfold D s0 s1 <;> rw [decide_eq_decide] <;> omega

/-- no straight signal line through (0,0,·); by the symmetries of the colouring there is none along z anywhere -/
theorem no_straight (x y : ℤ) : ¬ AxisLine (stairs 0) x y := by
  intro h
  obtain ⟨a, h1, _, h3, h4, h5, h6⟩ := h 0
  rcases (by omega : (x-y)%2 = 0 ∨ (x-y)%2 = 1) with e | e
  · obtain ⟨p, q, _⟩ := col_even (z := 0) 0 e
    rw [h3] at p; rw [h4] at q; rw [← q] at p; revert p; cases a <;> decide
  · obtain ⟨p, q, _⟩ := col_odd (z := 0) 0 e
    rw [h3] at p; rw [h4] at q; rw [← p] at q; revert q; cases a <;> decide
end Stairs
#print axioms Stairs.stairs_balanced
#print axioms Stairs.stairs_source
#print axioms Stairs.start
#print axioms Stairs.no_straight
