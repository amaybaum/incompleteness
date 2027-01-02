import Copies
/-! q = 2, rounded rule on ℤ³, background: stripes.  Three wrong cells on the two start slices make an eternal source
that reads an arbitrary, unprepared column of cells for ever and is itself never disturbed.
Marks (= wrong cells) at slice n, heights relative to the source:
* (0,0): two movers that leave;  (0,1): one cell, wrong at every odd slice ≥ 3;
* (0,2), (1,1): trains of movers, one every four slices, both ways;
* (1,2): the contact cell (height 0 only), content F;   * (2,2): the lane, completely arbitrary on both start slices. -/
namespace Eternal
open Copies

/-- lane content and contact cell, driven only by the two arbitrary start slices l0, l1 of the lane -/
def run (l0 l1 : Int → Bool) : Nat → (Int → Bool) × Bool
  | 0 => (l0, false)
  | 1 => (l1, false)
  | n+2 =>
    let p := run l0 l1 (n+1)
    let o := run l0 l1 n
    (fun z => xor (o.1 z) (decide ((p.1 (z-1)).toNat + (p.1 (z+1)).toNat > (decide (z = 0) && p.2).toNat)),
     xor o.2 (decide ((n+1) % 2 = 0) && p.1 0))

def P (n : Nat) (z : Int) : Prop :=
  (z < 0 ∧ 0 ≤ z + n ∧ (z + n) % 4 = 0) ∨ (0 < z ∧ z + 2 ≤ n ∧ ((n:Int) - z) % 4 = 2) ∨ (z = 0 ∧ n % 2 = 0 ∧ 2 ≤ n)
instance (n z) : Decidable (P n z) := by unfold P; infer_instance
def Q (n : Nat) (z : Int) : Prop := (n = 0 ∧ z = 0) ∨ (2 ≤ n ∧ (z = (n:Int) - 2 ∨ z = 2 - (n:Int)))
instance (n z) : Decidable (Q n z) := by unfold Q; infer_instance
def B (n : Nat) (z : Int) : Prop := z = 0 ∧ n % 2 = 1 ∧ 3 ≤ n
instance (n z) : Decidable (B n z) := by unfold B; infer_instance

variable (l0 l1 : Int → Bool)

def M (n : Nat) (x y z : Int) : Bool :=
  if x = 0 ∧ y = 0 then decide (Q n z)
  else if x = 0 ∧ y = 1 then decide (B n z)
  else if x = 0 ∧ y = 2 then decide (P n z)
  else if x = 1 ∧ y = 1 then decide (P n (-z))
  else if x = 1 ∧ y = 2 then decide (z = 0) && (run l0 l1 n).2
  else if x = 2 ∧ y = 2 then (run l0 l1 n).1 z
  else false

theorem c00 (n z) : M l0 l1 n 0 0 z = decide (Q n z) := by simp [M]
theorem c01 (n z) : M l0 l1 n 0 1 z = decide (B n z) := by simp [M]
theorem c02 (n z) : M l0 l1 n 0 2 z = decide (P n z) := by simp [M]
theorem c11 (n z) : M l0 l1 n 1 1 z = decide (P n (-z)) := by simp [M]
theorem c12 (n z) : M l0 l1 n 1 2 z = (decide (z = 0) && (run l0 l1 n).2) := by simp [M]
theorem c22 (n z) : M l0 l1 n 2 2 z = (run l0 l1 n).1 z := by simp [M]
def Sp (x y : Int) : Prop := x = 0 ∧ y = 0 ∨ x = 0 ∧ y = 1 ∨ x = 0 ∧ y = 2 ∨ x = 1 ∧ y = 1 ∨ x = 1 ∧ y = 2 ∨ x = 2 ∧ y = 2
theorem far (n x y z) (h : ¬ Sp x y) : M l0 l1 n x y z = false := by
  unfold Sp at h
  unfold M
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]

/-- the contact cell is blank on every even slice -/
theorem F_even : ∀ n, n % 2 = 0 → (run l0 l1 n).2 = false := by
  intro n
  induction n using Nat.strongRecOn with
  | _ n ih =>
    match n with
    | 0 => intro _; rfl
    | 1 => intro h; omega
    | n+2 =>
      intro h
      have h1 := ih n (by omega) (by omega)
      have h2 : ¬ ((n+1) % 2 = 0) := by omega
      simp only [run, h1, h2, decide_false, Bool.false_and, Bool.xor_false]

theorem if_neg_ {c : Prop} [Decidable c] (h : ¬ c) {α} {a b : α} : (if c then a else b) = b := ite_eq_right h
theorem tn (p : Prop) [Decidable p] : (decide p).toNat = if p then 1 else 0 := by by_cases h : p <;> simp [h]

macro "fin" : tactic => `(tactic| (
  simp only [Bool.toNat_false, Bool.toNat_true, tn, Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and]
  rw [Bool.eq_iff_iff]
  simp only [bne_iff_ne, ne_eq, decide_eq_decide, decide_eq_true_eq]
  simp only [P, Q, B] at *
  repeat' split
  all_goals omega))

theorem P_neg {n z} (h : z < 0) : P n z ↔ 0 ≤ z + n ∧ (z + n) % 4 = 0 := by unfold P; omega
theorem P_pos {n z} (h : 0 < z) : P n z ↔ z + 2 ≤ n ∧ ((n:Int) - z) % 4 = 2 := by unfold P; omega
theorem P_zero {n z} (h : z = 0) : P n z ↔ n % 2 = 0 ∧ 2 ≤ n := by unfold P; omega
theorem B_ne {n z} (h : z ≠ 0) : B n z ↔ False := by simp [B, h]
theorem B_zero {n z} (h : z = 0) : B n z ↔ n % 2 = 1 ∧ 3 ≤ n := by unfold B; omega
theorem zcases (z : Int) : z ≤ -2 ∨ z = -1 ∨ z = 0 ∨ z = 1 ∨ 2 ≤ z := by omega

macro "sgn" : tactic => `(tactic| first | exact P_neg (by omega) | exact P_pos (by omega) | exact P_zero (by omega))
macro "go" : tactic => `(tactic| (
  simp only [Bool.toNat_false, Bool.toNat_true, tn, Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and, ite_false, ite_true, decide_false, decide_true]
  rw [Bool.eq_iff_iff]
  simp only [bne_iff_ne, ne_eq, decide_eq_decide, decide_eq_true_eq, iff_false, false_iff, Classical.not_not, Bool.false_eq_true, iff_true, true_iff]
  repeat' split
  all_goals first | omega | (symm; rw [decide_eq_false_iff_not]; omega) | (symm; rw [decide_eq_true_iff]; omega)))

set_option maxHeartbeats 2000000 in
theorem l00 (n z) : LawAt (M l0 l1) n 0 0 z := by
  unfold LawAt kk; dsimp only
  rw [show (0:Int)+1 = 1 by omega, far _ _ _ (0-1) 0 _ (by unfold Sp; omega), far _ _ _ 1 0 _ (by unfold Sp; omega),
    far _ _ _ 0 (0-1) _ (by unfold Sp; omega)]
  simp only [c00, c01, Q, B]
  go

/-- the column law of a train of movers, with a side column that is wrong only at height 0 on odd slices ≥ 3 -/
theorem train (n : Nat) (z : Int) (f : Bool) (hf : f = true → (n+1) % 2 = 1 ∧ 3 ≤ n+1) :
    decide (P (n+2) z) = xor (decide (P n z)) (decide (
      (decide (P (n+1) (z-1))).toNat + (decide (P (n+1) (z+1))).toNat > (decide (z=0) && f).toNat + (decide (B (n+1) z)).toNat ∨
      (decide (z=0) && f).toNat + (decide (B (n+1) z)).toNat ≥ (decide (P (n+1) (z-1))).toNat + (decide (P (n+1) (z+1))).toNat + 3)) := by
  rcases zcases z with h | h | h | h | h
  · simp only [P_neg (z := z) (by omega), P_neg (z := z-1) (by omega), P_neg (z := z+1) (by omega), B_ne (z := z) (by omega), show ¬ z = 0 by omega]
    go
  · subst h
    simp only [P_neg (z := -1) (by omega), P_neg (z := -1-1) (by omega), P_zero (z := -1+1) (by omega), B_ne (z := -1) (by omega), show ¬ (-1:Int) = 0 by omega]
    go
  · subst h
    simp only [P_zero (z := 0) rfl, P_neg (z := 0-1) (by omega), P_pos (z := 0+1) (by omega), B_zero (z := 0) rfl]
    cases f
    · go
    · have := hf rfl
      go
  · subst h
    simp only [P_pos (z := 1) (by omega), P_zero (z := 1-1) (by omega), P_pos (z := 1+1) (by omega), B_ne (z := 1) (by omega), show ¬ (1:Int) = 0 by omega]
    go
  · simp only [P_pos (z := z) (by omega), P_pos (z := z-1) (by omega), P_pos (z := z+1) (by omega), B_ne (z := z) (by omega), show ¬ z = 0 by omega]
    go

theorem F_odd (n) (h : (run l0 l1 n).2 = true) : n % 2 = 1 ∧ 3 ≤ n := by
  by_cases e : n % 2 = 0
  · rw [F_even l0 l1 n e] at h; exact absurd h (by decide)
  · by_cases e' : n = 1
    · subst e'; exact absurd h (by simp [run])
    · omega

theorem l02 (n z) : LawAt (M l0 l1) n 0 2 z := by
  unfold LawAt kk; dsimp only
  rw [show (0:Int)+1 = 1 by omega, show (2:Int)-1 = 1 by omega, far _ _ _ (0-1) 2 _ (by unfold Sp; omega), far _ _ _ 0 (2+1) _ (by unfold Sp; omega)]
  simp only [c01, c02, c12]
  have h := train n z _ (F_odd l0 l1 (n+1))
  simpa only [Bool.toNat_false, Nat.zero_add, Nat.add_zero] using h

theorem l11 (n z) : LawAt (M l0 l1) n 1 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega, far _ _ _ 2 1 _ (by unfold Sp; omega), far _ _ _ 1 0 _ (by unfold Sp; omega)]
  simp only [c01, c11, c12]
  have h := train n (-z) _ (F_odd l0 l1 (n+1))
  have e : decide (B (n+1) (-z)) = decide (B (n+1) z) := by unfold B; rw [decide_eq_decide]; omega
  have e' : decide (-z = 0) = decide (z = 0) := by rw [decide_eq_decide]; omega
  rw [e, e', show -z - 1 = -(z+1) by omega, show -z + 1 = -(z-1) by omega,
    Nat.add_comm (decide (P (n+1) (-(z+1)))).toNat] at h
  simp only [Bool.toNat_false, Nat.zero_add, Nat.add_zero]
  simp only [Nat.add_comm (decide (B (n+1) z)).toNat]
  exact h

theorem l01 (n z) : LawAt (M l0 l1) n 0 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (0:Int)+1 = 1 by omega, show (1:Int)-1 = 0 by omega, show (1:Int)+1 = 2 by omega, far _ _ _ (0-1) 1 _ (by unfold Sp; omega)]
  simp only [c00, c01, c02, c11]
  rcases zcases z with h | h | h | h | h
  · simp only [P_neg (z := z) (by omega), P_pos (z := -z) (by omega), B_ne (z := z) (by omega), B_ne (z := z+1) (by omega), B_ne (z := z-1) (by omega), Q]
    go
  · subst h
    simp only [P_neg (z := -1) (by omega), P_pos (z := -(-1)) (by omega), B_ne (z := -1) (by omega), B_zero (z := -1+1) (by omega), B_ne (z := -1-1) (by omega), Q]
    go
  · subst h
    simp only [P_zero (z := 0) (by omega), P_zero (z := -0) (by omega), B_zero (z := 0) (by omega), B_ne (z := 0+1) (by omega), B_ne (z := 0-1) (by omega), Q]
    go
  · subst h
    simp only [P_pos (z := 1) (by omega), P_neg (z := -1) (by omega), B_ne (z := 1) (by omega), B_ne (z := 1+1) (by omega), B_zero (z := 1-1) (by omega), Q]
    go
  · simp only [P_pos (z := z) (by omega), P_neg (z := -z) (by omega), B_ne (z := z) (by omega), B_ne (z := z+1) (by omega), B_ne (z := z-1) (by omega), Q]
    go

theorem l22 (n z) : LawAt (M l0 l1) n 2 2 z := by
  unfold LawAt kk; dsimp only
  rw [show (2:Int)-1 = 1 by omega, far _ _ _ (2+1) 2 _ (by unfold Sp; omega), far _ _ _ 2 1 _ (by unfold Sp; omega), far _ _ _ 2 (2+1) _ (by unfold Sp; omega)]
  simp only [c12, c22, run]
  congr 1
  generalize (run l0 l1 (n+1)).1 (z-1) = a, (run l0 l1 (n+1)).1 (z+1) = b, (decide (z=0) && (run l0 l1 (n+1)).2) = c
  revert a b c; decide

theorem l12 (n z) : LawAt (M l0 l1) n 1 2 z := by
  unfold LawAt kk; dsimp only
  rw [show (1:Int)-1 = 0 by omega, show (1:Int)+1 = 2 by omega, show (2:Int)-1 = 1 by omega, far _ _ _ 1 (2+1) _ (by unfold Sp; omega)]
  simp only [c12, c02, c11, c22, run]
  have h := F_odd l0 l1 (n+1)
  generalize (run l0 l1 (n+1)).2 = f at *
  generalize (run l0 l1 n).2 = g
  generalize (run l0 l1 (n+1)).1 = L
  rcases zcases z with hz | hz | hz | hz | hz
  · simp only [P_neg (z := z) (by omega), P_pos (z := -z) (by omega), show ¬ z = 0 by omega, show ¬ z-1 = 0 by omega, show ¬ z+1 = 0 by omega]
    cases L z <;> go
  · subst hz
    simp only [P_neg (z := -1) (by omega), P_pos (z := -(-1)) (by omega), show ¬ (-1:Int) = 0 by omega, show ¬ (-1:Int)-1 = 0 by omega, show (-1:Int)+1 = 0 by omega]
    cases f
    · cases L (-1) <;> go
    · have := h rfl
      cases L (-1) <;> go
  · subst hz
    simp only [P_zero (z := 0) rfl, P_zero (z := -0) (by omega), show ¬ (0:Int)-1 = 0 by omega, show ¬ (0:Int)+1 = 0 by omega]
    have e : ((n+1) % 2 = 0 ∧ 2 ≤ n+1) ↔ (n+1) % 2 = 0 := by omega
    simp only [e]
    generalize decide ((n+1) % 2 = 0) = d, L 0 = l
    clear h
    revert f g d l; decide
  · subst hz
    simp only [P_pos (z := 1) (by omega), P_neg (z := -1) (by omega), show ¬ (1:Int) = 0 by omega, show (1:Int)-1 = 0 by omega, show ¬ (1:Int)+1 = 0 by omega]
    cases f
    · cases L 1 <;> go
    · have := h rfl
      cases L 1 <;> go
  · simp only [P_pos (z := z) (by omega), P_neg (z := -z) (by omega), show ¬ z = 0 by omega, show ¬ z-1 = 0 by omega, show ¬ z+1 = 0 by omega]
    cases L z <;> go

theorem law : ∀ n x y z, LawAt (M l0 l1) n x y z := by
  intro n x y z
  by_cases h : Sp x y
  · rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact l00 ..
    · exact l01 ..
    · exact l02 ..
    · exact l11 ..
    · exact l12 ..
    · exact l22 ..
  · unfold LawAt kk; dsimp only
    rw [far _ _ _ _ _ _ h, far _ _ _ _ _ _ h, far _ _ _ _ _ (z-1) h, far _ _ _ _ _ (z+1) h]
    have two : (M l0 l1 (n+1) (x-1) y z = false ∧ M l0 l1 (n+1) (x+1) y z = false) ∨
        (M l0 l1 (n+1) x (y-1) z = false ∧ M l0 l1 (n+1) x (y+1) z = false) ∨
        ((M l0 l1 (n+1) (x-1) y z = false ∨ M l0 l1 (n+1) (x+1) y z = false) ∧
         (M l0 l1 (n+1) x (y-1) z = false ∨ M l0 l1 (n+1) x (y+1) z = false)) := by
      by_cases h1 : Sp (x-1) y
      · by_cases h2 : Sp (x+1) y
        · refine .inr (.inl ⟨far _ _ _ _ _ _ ?_, far _ _ _ _ _ _ ?_⟩) <;> unfold Sp at * <;> omega
        · by_cases h3 : Sp x (y-1)
          · refine .inr (.inr ⟨.inr (far _ _ _ _ _ _ h2), .inr (far _ _ _ _ _ _ ?_)⟩); unfold Sp at *; omega
          · exact .inr (.inr ⟨.inr (far _ _ _ _ _ _ h2), .inl (far _ _ _ _ _ _ h3)⟩)
      · by_cases h2 : Sp (x+1) y
        · by_cases h3 : Sp x (y-1)
          · refine .inr (.inr ⟨.inl (far _ _ _ _ _ _ h1), .inr (far _ _ _ _ _ _ ?_)⟩); unfold Sp at *; omega
          · exact .inr (.inr ⟨.inl (far _ _ _ _ _ _ h1), .inl (far _ _ _ _ _ _ h3)⟩)
        · exact .inl ⟨far _ _ _ _ _ _ h1, far _ _ _ _ _ _ h2⟩
    revert two
    generalize M l0 l1 (n+1) (x-1) y z = p, M l0 l1 (n+1) (x+1) y z = q,
      M l0 l1 (n+1) x (y-1) z = r, M l0 l1 (n+1) x (y+1) z = s
    revert p q r s; decide

/-- **Exact solution** of the raw rule on all of ℤ³, for all ticks and every content of the lane. -/
theorem eternal_reader : ∀ n x y z, RuleAt (field (M l0 l1)) n x y z :=
  fun n x y z => (law_iff ..).2 (law l0 l1 n x y z)

/-! ### What the observer gets -/

/-- **Every even tick the contact cell takes up the raw value of the lane cell in front of it** (toggle by L(n,0)). -/
theorem reads (n : Nat) (h : n % 2 = 1) :
    M l0 l1 (n+2) 1 2 0 = xor (M l0 l1 n 1 2 0) (M l0 l1 (n+1) 2 2 0) := by
  have e : (n+1) % 2 = 0 := by omega
  simp only [c12, c22, run, e, decide_true, Bool.true_and]

/-- the source never learns anything and is never disturbed: outside the lane and the contact cell
nothing depends on the lane -/
theorem source_untouched (l0' l1' : Int → Bool) (n x y z) (h : ¬ (x = 2 ∧ y = 2)) (h' : ¬ (x = 1 ∧ y = 2 ∧ z = 0)) :
    M l0 l1 n x y z = M l0' l1' n x y z := by
  unfold M
  by_cases a : x = 1 ∧ y = 2
  · have : z ≠ 0 := fun e => h' ⟨a.1, a.2, e⟩
    simp [a.1, a.2, this]
  · simp only [if_neg_ h, if_neg_ a]

/-- start: three wrong cells and the lane -/
theorem start (x y z) (h : ¬ (x = 2 ∧ y = 2)) :
    (M l0 l1 0 x y z = true ↔ x = 0 ∧ y = 0 ∧ z = 0) ∧
    (M l0 l1 1 x y z = true ↔ (x = 0 ∧ y = 2 ∧ z = -1) ∨ (x = 1 ∧ y = 1 ∧ z = 1)) := by
  constructor
  · by_cases s : Sp x y
    · rcases s with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rw [c00, decide_eq_true_eq]; unfold Q; omega
      · rw [c01, decide_eq_true_eq]; unfold B; omega
      · rw [c02, decide_eq_true_eq]; unfold P; omega
      · rw [c11, decide_eq_true_eq]; unfold P; omega
      · rw [c12]; simp [run]
      · exact absurd ⟨rfl, rfl⟩ h
    · rw [far _ _ _ _ _ _ s]; unfold Sp at s; constructor
      · intro e; exact absurd e (by decide)
      · intro e; omega
  · by_cases s : Sp x y
    · rcases s with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rw [c00, decide_eq_true_eq]; unfold Q; omega
      · rw [c01, decide_eq_true_eq]; unfold B; omega
      · rw [c02, decide_eq_true_eq]; unfold P; omega
      · rw [c11, decide_eq_true_eq]; unfold P; omega
      · rw [c12]; simp [run]
      · exact absurd ⟨rfl, rfl⟩ h
    · rw [far _ _ _ _ _ _ s]; unfold Sp at s; constructor
      · intro e; exact absurd e (by decide)
      · intro e; omega

/-- periodic for ever: from slice |z|+2 on everything outside the lane, the contact cell and column (0,0) repeats every four slices -/
theorem periodic (n : Nat) (x y z : Int) (h : ¬ (x = 2 ∧ y = 2)) (h' : ¬ (x = 1 ∧ y = 2)) (h0 : ¬ (x = 0 ∧ y = 0))
    (hz : z + 3 ≤ (n:Int)) (hz' : -z + 3 ≤ (n:Int)) : M l0 l1 (n+4) x y z = M l0 l1 n x y z := by
  unfold M
  simp only [if_neg_ h, if_neg_ h', if_neg_ h0]
  repeat' split
  all_goals first | rfl | (rw [decide_eq_decide]; simp only [P, B]; omega)

theorem lane_step (n z) : (run l0 l1 (n+2)).1 z = xor ((run l0 l1 n).1 z)
    (decide (((run l0 l1 (n+1)).1 (z-1)).toNat + ((run l0 l1 (n+1)).1 (z+1)).toNat > (decide (z = 0) && (run l0 l1 (n+1)).2).toNat)) := rfl
theorem contact_step (n) : (run l0 l1 (n+2)).2 = xor (run l0 l1 n).2 (decide ((n+1) % 2 = 0) && (run l0 l1 (n+1)).1 0) := rfl

/-- **One use, complete cycle.**  A bit a comes from below: a mover (present iff a) stands at the contact height on slice n+1,
nothing else within 6 cells, contact cell blank.  Then on slice n+2 the contact cell shows a; on slice n+4 it is blank again and
the lane holds two copies of a, one going up (height 3) and one going down (height −1), nothing else near. -/
theorem one_use (n : Nat) (h : n % 2 = 1) (hF : (run l0 l1 n).2 = false) (a : Bool)
    (h0 : ∀ z, -6 ≤ z → z ≤ 6 → (run l0 l1 n).1 z = (a && decide (z = -1)))
    (h1 : ∀ z, -6 ≤ z → z ≤ 6 → (run l0 l1 (n+1)).1 z = (a && decide (z = 0))) :
    (run l0 l1 (n+2)).2 = a ∧ (run l0 l1 (n+4)).2 = false ∧
    (∀ z, -2 ≤ z → z ≤ 3 → (run l0 l1 (n+4)).1 z = (a && decide (z = 3 ∨ z = -1))) ∧
    (∀ z, -1 ≤ z → z ≤ 1 → (run l0 l1 (n+5)).1 z = false) := by
  have e1 : (n+1) % 2 = 0 := by omega
  have e2 : ¬ (n+2) % 2 = 0 := by omega
  have e3 : (n+2+1) % 2 = 0 := by omega
  have F1 : (run l0 l1 (n+1)).2 = false := F_even l0 l1 _ e1
  have F3 : (run l0 l1 (n+3)).2 = false := F_even l0 l1 _ e3
  have F2 : (run l0 l1 (n+2)).2 = a := by
    rw [contact_step, hF, h1 0 (by omega) (by omega), e1]; cases a <;> decide
  have L2 : ∀ z, -5 ≤ z → z ≤ 5 → (run l0 l1 (n+2)).1 z = (a && decide (z = 1)) := by
    intro z p q
    rw [lane_step, F1, h0 z (by omega) (by omega), h1 (z-1) (by omega) (by omega), h1 (z+1) (by omega) (by omega)]
    cases a
    · simp
    · go
  have L3 : ∀ z, -4 ≤ z → z ≤ 4 → (run l0 l1 (n+3)).1 z = (a && decide (z = 0 ∨ z = 2)) := by
    intro z p q
    rw [lane_step, show n+1+1 = n+2 from rfl, F2, h1 z (by omega) (by omega), L2 (z-1) (by omega) (by omega), L2 (z+1) (by omega) (by omega)]
    cases a
    · simp
    · go
  have L4 : ∀ z, -2 ≤ z → z ≤ 3 → (run l0 l1 (n+4)).1 z = (a && decide (z = 3 ∨ z = -1)) := by
    intro z p q
    rw [lane_step, show n+2+1 = n+3 from rfl, F3, L2 z (by omega) (by omega), L3 (z-1) (by omega) (by omega), L3 (z+1) (by omega) (by omega)]
    cases a
    · simp
    · go
  have F4 : (run l0 l1 (n+4)).2 = false := by
    rw [contact_step, F2, show n+2+1 = n+3 from rfl, L3 0 (by omega) (by omega)]
    have : (n+3) % 2 = 0 := e3
    rw [this]; cases a <;> decide
  refine ⟨F2, F4, L4, ?_⟩
  intro z p q
  rw [lane_step, show n+3+1 = n+4 from rfl, F4, L3 z (by omega) (by omega), L4 (z-1) (by omega) (by omega), L4 (z+1) (by omega) (by omega)]
  cases a
  · simp
  · go

/-- **Crossing on the lane.**  An isolated upward and an isolated downward mover meet at height c, away from the contact height.
Five slices after the meeting starts both have gone on, each two cells behind its free path; nothing else is left near. -/
theorem crossing (n : Nat) (c : Int) (hc : c ≤ -7 ∨ 7 ≤ c)
    (h0 : ∀ z, c-6 ≤ z → z ≤ c+6 → (run l0 l1 n).1 z = decide (z = c-1 ∨ z = c+1))
    (h1 : ∀ z, c-6 ≤ z → z ≤ c+6 → (run l0 l1 (n+1)).1 z = decide (z = c)) :
    (∀ z, c-3 ≤ z → z ≤ c+3 → (run l0 l1 (n+4)).1 z = decide (z = c-1 ∨ z = c+1)) ∧
    (∀ z, c-2 ≤ z → z ≤ c+2 → (run l0 l1 (n+5)).1 z = decide (z = c-2 ∨ z = c+2)) := by
  have L2 : ∀ z, c-5 ≤ z → z ≤ c+5 → (run l0 l1 (n+2)).1 z = false := by
    intro z p q
    have hz : decide (z = 0) = false := by simp; omega
    rw [lane_step, hz, Bool.false_and, h0 z (by omega) (by omega), h1 (z-1) (by omega) (by omega), h1 (z+1) (by omega) (by omega)]
    go
  have L3 : ∀ z, c-4 ≤ z → z ≤ c+4 → (run l0 l1 (n+3)).1 z = decide (z = c) := by
    intro z p q
    have hz : decide (z = 0) = false := by simp; omega
    rw [lane_step, hz, Bool.false_and, show n+1+1 = n+2 from rfl, h1 z (by omega) (by omega), L2 (z-1) (by omega) (by omega), L2 (z+1) (by omega) (by omega)]
    simp
  have L4 : ∀ z, c-3 ≤ z → z ≤ c+3 → (run l0 l1 (n+4)).1 z = decide (z = c-1 ∨ z = c+1) := by
    intro z p q
    have hz : decide (z = 0) = false := by simp; omega
    rw [lane_step, hz, Bool.false_and, show n+2+1 = n+3 from rfl, L2 z (by omega) (by omega), L3 (z-1) (by omega) (by omega), L3 (z+1) (by omega) (by omega), Bool.false_xor]
    go
  refine ⟨L4, ?_⟩
  intro z p q
  have hz : decide (z = 0) = false := by simp; omega
  rw [lane_step, hz, Bool.false_and, show n+3+1 = n+4 from rfl, L3 z (by omega) (by omega), L4 (z-1) (by omega) (by omega), L4 (z+1) (by omega) (by omega)]
  go
end Eternal
#print axioms Eternal.crossing
#print axioms Eternal.eternal_reader
#print axioms Eternal.reads
#print axioms Eternal.source_untouched
#print axioms Eternal.start
#print axioms Eternal.periodic
#print axioms Eternal.one_use
