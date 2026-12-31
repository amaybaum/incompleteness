import Copies
/-! A majority vote made by the world itself, on the stripes at q = 2, all of ℤ³, all ticks t ≥ 0.
Around the empty column (0,0): right movers in (1,0) and (−1,0) (present iff a, b), left movers in (0,1) and (0,−1)
(present iff c, d).  All that are present reach height 0 at tick m.  If at least three are present the empty column fires
once, and every present mover gets a partner running the other way, two ticks late.  Otherwise nothing happens. -/
namespace Vote
open Copies

def fire (a b c d : Bool) : Bool := (a && b && c) || (a && b && d) || (a && c && d) || (b && c && d)

/-- the marks of the exact solution -/
def M (a b c d : Bool) (m : Nat) (t : Nat) (x y z : Int) : Bool :=
  if x = 1 ∧ y = 0 then a && (decide (z = t - m) || (fire a b c d && decide (m + 2 ≤ t ∧ z = m + 2 - t)))
  else if x = -1 ∧ y = 0 then b && (decide (z = t - m) || (fire a b c d && decide (m + 2 ≤ t ∧ z = m + 2 - t)))
  else if x = 0 ∧ y = 1 then c && (decide (z = m - t) || (fire a b c d && decide (m + 2 ≤ t ∧ z = t - m - 2)))
  else if x = 0 ∧ y = -1 then d && (decide (z = m - t) || (fire a b c d && decide (m + 2 ≤ t ∧ z = t - m - 2)))
  else if x = 0 ∧ y = 0 then fire a b c d && decide (t = m + 1 ∧ z = 0)
  else false

theorem far (a b c d m t x y z) (h : ¬ (x = 1 ∧ y = 0 ∨ x = -1 ∧ y = 0 ∨ x = 0 ∧ y = 1 ∨ x = 0 ∧ y = -1 ∨ x = 0 ∧ y = 0)) :
    M a b c d m t x y z = false := by
  unfold M
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]

theorem cA (a b c d m t z) : M a b c d m t 1 0 z = (a && (decide (z = t - m) || (fire a b c d && decide (m + 2 ≤ t ∧ z = m + 2 - t)))) := by simp [M]
theorem cB (a b c d m t z) : M a b c d m t (-1) 0 z = (b && (decide (z = t - m) || (fire a b c d && decide (m + 2 ≤ t ∧ z = m + 2 - t)))) := by simp [M]
theorem cC (a b c d m t z) : M a b c d m t 0 1 z = (c && (decide (z = m - t) || (fire a b c d && decide (m + 2 ≤ t ∧ z = t - m - 2)))) := by simp [M]
theorem cD (a b c d m t z) : M a b c d m t 0 (-1) z = (d && (decide (z = m - t) || (fire a b c d && decide (m + 2 ≤ t ∧ z = t - m - 2)))) := by simp [M]
theorem cO (a b c d m t z) : M a b c d m t 0 0 z = (fire a b c d && decide (t = m + 1 ∧ z = 0)) := by simp [M]

theorem tn (p : Prop) [Decidable p] : (decide p).toNat = if p then 1 else 0 := by by_cases h : p <;> simp [h]
theorem xd (p q : Prop) [Decidable p] [Decidable q] : xor (decide p) (decide q) = decide (¬ (p ↔ q)) := by
  by_cases h : p <;> by_cases h' : q <;> simp [h, h']
theorem od (p q : Prop) [Decidable p] [Decidable q] : (decide p || decide q) = decide (p ∨ q) := by
  by_cases h : p <;> by_cases h' : q <;> simp [h, h']
theorem dd (p q : Prop) [Decidable p] [Decidable q] (h : p ↔ q) : decide p = decide q := by simp [h]
theorem fd : false = decide False := by simp

/-- finish: evaluate the inputs, then linear arithmetic in t, z, m -/
macro "fin" : tactic => `(tactic| (
  simp only [fire, Bool.and_true, Bool.and_false, Bool.or_false, Bool.or_true, Bool.true_and, Bool.false_and,
    Bool.false_or, Bool.true_or, Bool.and_self, Bool.or_self, Bool.toNat_false, od, tn]
  rw [Bool.eq_iff_iff]
  simp only [xd, decide_eq_true_eq, Bool.false_eq_true, false_iff, Bool.false_xor]
  repeat' split
  all_goals omega))

set_option maxHeartbeats 4000000 in
theorem law (a b c d : Bool) (m : Nat) : ∀ t x y z, LawAt (M a b c d m) t x y z := by
  intro t x y z
  unfold LawAt kk
  dsimp only
  by_cases h : x = 1 ∧ y = 0 ∨ x = -1 ∧ y = 0 ∨ x = 0 ∧ y = 1 ∨ x = 0 ∧ y = -1 ∨ x = 0 ∧ y = 0
  · rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rw [show (1:Int)-1 = 0 by omega, far _ _ _ _ _ _ (1+1), far _ _ _ _ _ _ 1 (0-1), far _ _ _ _ _ _ 1 (0+1)] <;> try omega
      simp only [cA, cO]
      cases a <;> cases b <;> cases c <;> cases d <;>
        fin
    · rw [show (-1:Int)+1 = 0 by omega, far _ _ _ _ _ _ (-1-1), far _ _ _ _ _ _ (-1) (0-1), far _ _ _ _ _ _ (-1) (0+1)] <;> try omega
      simp only [cB, cO]
      cases a <;> cases b <;> cases c <;> cases d <;>
        fin
    · rw [show (1:Int)-1 = 0 by omega, far _ _ _ _ _ _ (0-1), far _ _ _ _ _ _ (0+1), far _ _ _ _ _ _ 0 (1+1)] <;> try omega
      simp only [cC, cO]
      cases a <;> cases b <;> cases c <;> cases d <;>
        fin
    · rw [show (-1:Int)+1 = 0 by omega, far _ _ _ _ _ _ (0-1), far _ _ _ _ _ _ (0+1), far _ _ _ _ _ _ 0 (-1-1)] <;> try omega
      simp only [cD, cO]
      cases a <;> cases b <;> cases c <;> cases d <;>
        fin
    · simp only [show (0:Int)-1 = -1 by omega, show (0:Int)+1 = 1 by omega, cA, cB, cC, cD, cO]
      cases a <;> cases b <;> cases c <;> cases d <;>
        fin
  · -- every other column has at most two neighbours among the five
    rw [far _ _ _ _ _ _ _ _ _ h, far _ _ _ _ _ _ _ _ _ h, far _ _ _ _ _ _ _ _ _ h, far _ _ _ _ _ _ _ _ _ h]
    have two : (M a b c d m (t+1) (x-1) y z = false ∧ M a b c d m (t+1) (x+1) y z = false) ∨
        (M a b c d m (t+1) x (y-1) z = false ∧ M a b c d m (t+1) x (y+1) z = false) ∨
        ((M a b c d m (t+1) (x-1) y z = false ∨ M a b c d m (t+1) (x+1) y z = false) ∧
         (M a b c d m (t+1) x (y-1) z = false ∨ M a b c d m (t+1) x (y+1) z = false)) := by
      by_cases h1 : x - 1 = 1 ∨ x + 1 = -1
      · refine .inr (.inl ⟨far _ _ _ _ _ _ _ _ _ (by omega), far _ _ _ _ _ _ _ _ _ (by omega)⟩)
      · by_cases h2 : y - 1 = 1 ∨ y + 1 = -1
        · refine .inl ⟨far _ _ _ _ _ _ _ _ _ (by omega), far _ _ _ _ _ _ _ _ _ (by omega)⟩
        · refine .inr (.inr ⟨?_, ?_⟩)
          · by_cases h3 : x = 1
            · exact .inr (far _ _ _ _ _ _ _ _ _ (by omega))
            · exact .inl (far _ _ _ _ _ _ _ _ _ (by omega))
          · by_cases h3 : y = 1
            · exact .inr (far _ _ _ _ _ _ _ _ _ (by omega))
            · exact .inl (far _ _ _ _ _ _ _ _ _ (by omega))
    revert two
    generalize M a b c d m (t+1) (x-1) y z = p, M a b c d m (t+1) (x+1) y z = q,
      M a b c d m (t+1) x (y-1) z = r, M a b c d m (t+1) x (y+1) z = s
    revert p q r s; decide

/-- **The vote is an exact solution** of the raw rule on all of ℤ³, for all 16 inputs and every meeting tick m. -/
theorem vote_exact (a b c d : Bool) (m : Nat) : ∀ t x y z, RuleAt (field (M a b c d m)) t x y z :=
  fun t x y z => (law_iff ..).2 (law a b c d m t x y z)

/-- **Majority.** With the fourth mover always present, the new right mover in column (0,−1) exists iff at least two of
a, b, c do.  The three old copies run on unchanged: they carry the discarded information away. -/
theorem majority (a b c : Bool) (m t : Nat) (ht : m + 2 ≤ t) :
    M a b c true m t 0 (-1) (t - m - 2) = ((a && b) || (a && c) || (b && c)) := by
  rw [cD]
  have h2 : m + 2 ≤ t ∧ (t:Int) - m - 2 = t - m - 2 := ⟨ht, rfl⟩
  have h3 : ¬ ((t:Int) - m - 2 = m - t) := by omega
  simp only [h2, h3, fire, and_self, decide_true, decide_false]
  revert a b c; decide

/-- the same gate with two helpers copies one mover to two more columns, and with one helper computes AND -/
theorem copy_gate (a : Bool) (m t : Nat) (ht : m + 2 ≤ t) :
    M a false true true m t 0 1 (t-m-2) = a ∧ M a false true true m t 0 (-1) (t-m-2) = a ∧ M a false true true m t 1 0 (t-m) = a := by
  have h : ¬ ((t:Int) - m - 2 = m - t) := by omega
  refine ⟨?_, ?_, ?_⟩
  · rw [cC]; simp only [h, ht, fire, and_self, decide_true, decide_false]; revert a; decide
  · rw [cD]; simp only [h, ht, fire, and_self, decide_true, decide_false]; revert a; decide
  · rw [cA]; simp
end Vote
#print axioms Vote.vote_exact
#print axioms Vote.majority
#print axioms Vote.copy_gate
