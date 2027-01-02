import Copies
/-! q = 2, rounded rule on ℤ³, background: stripes.  Six wrong cells on the two start slices make an eternal source with a held
cell in a column that is otherwise empty for ever.  Two arbitrary lanes meet there: AND, again and again.
Marks (= wrong cells):  (0,1): height 0 on every even slice, nothing else;  (1,1): C;  (1,0): D;  (2,1): D mirrored in z;
(-1,1): contact cell (height 0), content f;   (-2,1), (-1,2): lanes a and b, arbitrary on both start slices. -/
namespace Gate
open Copies

structure St where
  a : Int → Bool
  b : Int → Bool
  f : Bool

def orz (l : Int → Bool) (z : Int) : Nat := (l (z-1)).toNat + (l (z+1)).toNat

/-- lanes and contact cell, driven only by the start slices of the two lanes -/
def run (a0 a1 b0 b1 : Int → Bool) : Nat → St
  | 0 => ⟨a0, b0, false⟩
  | 1 => ⟨a1, b1, false⟩
  | n+2 =>
    let p := run a0 a1 b0 b1 (n+1)
    let o := run a0 a1 b0 b1 n
    ⟨fun z => xor (o.a z) (decide (orz p.a z > (decide (z = 0) && p.f).toNat)),
     fun z => xor (o.b z) (decide (orz p.b z > (decide (z = 0) && p.f).toNat)),
     xor o.f (decide ((n+1) % 2 = 0) && (p.a 0 && p.b 0))⟩

def C (n : Nat) (z : Int) : Prop :=
  (2 ≤ z ∧ z + 3 ≤ n ∧ ((n:Int) - z) % 6 = 3) ∨ (z ≤ -2 ∧ 3 ≤ z + n ∧ ((n:Int) + z) % 6 = 3) ∨
  ((z = 1 ∨ z = -1) ∧ n % 2 = 0) ∨ (z = 0 ∧ n % 6 = 1)
instance (n z) : Decidable (C n z) := by unfold C; infer_instance
def D (n : Nat) (z : Int) : Prop :=
  (z ≤ -2 ∧ 0 ≤ z + n ∧ ((n:Int) + z) % 6 = 0) ∨ (z = -1 ∧ n % 2 = 1) ∨ (z = 0 ∧ n % 6 = 4)
instance (n z) : Decidable (D n z) := by unfold D; infer_instance
def D' (n : Nat) (z : Int) : Prop :=
  (2 ≤ z ∧ z ≤ n ∧ ((n:Int) - z) % 6 = 0) ∨ (z = 1 ∧ n % 2 = 1) ∨ (z = 0 ∧ n % 6 = 4)
instance (n z) : Decidable (D' n z) := by unfold D'; infer_instance
def H (n : Nat) (z : Int) : Prop := z = 0 ∧ n % 2 = 0
instance (n z) : Decidable (H n z) := by unfold H; infer_instance

variable (a0 a1 b0 b1 : Int → Bool)

def M (n : Nat) (x y z : Int) : Bool :=
  if x = 0 ∧ y = 1 then decide (H n z)
  else if x = 1 ∧ y = 1 then decide (C n z)
  else if x = 1 ∧ y = 0 then decide (D n z)
  else if x = 2 ∧ y = 1 then decide (D' n z)
  else if x = -1 ∧ y = 1 then decide (z = 0) && (run a0 a1 b0 b1 n).f
  else if x = -2 ∧ y = 1 then (run a0 a1 b0 b1 n).a z
  else if x = -1 ∧ y = 2 then (run a0 a1 b0 b1 n).b z
  else false

local notation "W" => M a0 a1 b0 b1
theorem cH (n z) : W n 0 1 z = decide (H n z) := by simp [M]
theorem cC (n z) : W n 1 1 z = decide (C n z) := by simp [M]
theorem cD (n z) : W n 1 0 z = decide (D n z) := by simp [M]
theorem cD' (n z) : W n 2 1 z = decide (D' n z) := by simp [M]
theorem cF (n z) : W n (-1) 1 z = (decide (z = 0) && (run a0 a1 b0 b1 n).f) := by simp [M]
theorem cA (n z) : W n (-2) 1 z = (run a0 a1 b0 b1 n).a z := by simp [M]
theorem cB (n z) : W n (-1) 2 z = (run a0 a1 b0 b1 n).b z := by simp [M]
def Sp (x y : Int) : Prop := x = 0 ∧ y = 1 ∨ x = 1 ∧ y = 1 ∨ x = 1 ∧ y = 0 ∨ x = 2 ∧ y = 1 ∨ x = -1 ∧ y = 1 ∨ x = -2 ∧ y = 1 ∨ x = -1 ∧ y = 2
theorem far (n x y z) (h : ¬ Sp x y) : W n x y z = false := by
  unfold Sp at h
  unfold M
  rw [ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]

theorem tn (p : Prop) [Decidable p] : (decide p).toNat = if p then 1 else 0 := by by_cases h : p <;> simp [h]
theorem zcases (z : Int) : z ≤ -3 ∨ z = -2 ∨ z = -1 ∨ z = 0 ∨ z = 1 ∨ z = 2 ∨ 3 ≤ z := by omega

macro "go" : tactic => `(tactic| (
  simp only [Bool.toNat_false, Bool.toNat_true, tn, Bool.and_true, Bool.and_false, Bool.true_and, Bool.false_and, ite_false, ite_true, decide_false, decide_true]
  rw [Bool.eq_iff_iff]
  simp only [bne_iff_ne, ne_eq, decide_eq_decide, decide_eq_true_eq, iff_false, false_iff, Classical.not_not, Bool.false_eq_true, iff_true, true_iff]
  repeat' split
  all_goals first | omega | (symm; rw [decide_eq_false_iff_not]; omega) | (symm; rw [decide_eq_true_iff]; omega)))

theorem cp2 {n z} (h : 2 ≤ z) : C n z ↔ z + 3 ≤ n ∧ ((n:Int) - z) % 6 = 3 := by unfold C; omega
theorem cm2 {n z} (h : z ≤ -2) : C n z ↔ 3 ≤ z + n ∧ ((n:Int) + z) % 6 = 3 := by unfold C; omega
theorem c1 {n z} (h : z = 1 ∨ z = -1) : C n z ↔ n % 2 = 0 := by unfold C; omega
theorem c0 {n z} (h : z = 0) : C n z ↔ n % 6 = 1 := by unfold C; omega
theorem dm2 {n z} (h : z ≤ -2) : D n z ↔ 0 ≤ z + n ∧ ((n:Int) + z) % 6 = 0 := by unfold D; omega
theorem dm1 {n z} (h : z = -1) : D n z ↔ n % 2 = 1 := by unfold D; omega
theorem d0 {n z} (h : z = 0) : D n z ↔ n % 6 = 4 := by unfold D; omega
theorem dp {n z} (h : 1 ≤ z) : D n z ↔ False := ⟨fun x => by unfold D at x; omega, False.elim⟩
theorem ep2 {n z} (h : 2 ≤ z) : D' n z ↔ z ≤ n ∧ ((n:Int) - z) % 6 = 0 := by unfold D'; omega
theorem e1 {n z} (h : z = 1) : D' n z ↔ n % 2 = 1 := by unfold D'; omega
theorem e0 {n z} (h : z = 0) : D' n z ↔ n % 6 = 4 := by unfold D'; omega
theorem em {n z} (h : z ≤ -1) : D' n z ↔ False := ⟨fun x => by unfold D' at x; omega, False.elim⟩
theorem h0 {n z} (h : z = 0) : H n z ↔ n % 2 = 0 := by unfold H; omega
theorem hne {n z} (h : z ≠ 0) : H n z ↔ False := ⟨fun x => by unfold H at x; omega, False.elim⟩

/-- rewrite every column value by its form at the given height -/
macro "col" : tactic => `(tactic| simp (disch := omega) only [cp2, cm2, c1, c0, dm2, dm1, d0, dp, ep2, e1, e0, em, h0, hne])

set_option maxHeartbeats 4000000

theorem lD (n z) : LawAt W n 1 0 z := by
  unfold LawAt kk; dsimp only
  rw [show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega, show (0:Int)+1 = 1 by omega,
    far _ _ _ _ _ 0 0 _ (by unfold Sp; omega), far _ _ _ _ _ 2 0 _ (by unfold Sp; omega), far _ _ _ _ _ 1 (0-1) _ (by unfold Sp; omega)]
  simp only [cD, cC]
  rcases zcases z with h | h | h | h | h | h | h <;> (try subst h) <;> col <;> go

theorem lD' (n z) : LawAt W n 2 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (2:Int)+1 = 3 by omega, show (2:Int)-1 = 1 by omega, show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega,
    far _ _ _ _ _ 3 1 _ (by unfold Sp; omega), far _ _ _ _ _ 2 0 _ (by unfold Sp; omega), far _ _ _ _ _ 2 2 _ (by unfold Sp; omega)]
  simp only [cD', cC]
  rcases zcases z with h | h | h | h | h | h | h <;> (try subst h) <;> col <;> go

theorem lC (n z) : LawAt W n 1 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (1:Int)+1 = 2 by omega, show (1:Int)-1 = 0 by omega, far _ _ _ _ _ 1 2 _ (by unfold Sp; omega)]
  simp only [cD', cC, cD, cH]
  rcases zcases z with h | h | h | h | h | h | h <;> (try subst h) <;> col <;> go

theorem lH (n z) : LawAt W n 0 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (0:Int)+1 = 1 by omega, show (0:Int)-1 = -1 by omega, show (1:Int)-1 = 0 by omega, show (1:Int)+1 = 2 by omega,
    far _ _ _ _ _ 0 0 _ (by unfold Sp; omega), far _ _ _ _ _ 0 2 _ (by unfold Sp; omega)]
  simp only [cC, cH, cF]
  generalize (run a0 a1 b0 b1 (n+1)).f = f
  rcases zcases z with h | h | h | h | h | h | h <;> (try subst h) <;> col <;> cases f <;> go

theorem lane1 : ∀ a b c : Bool, decide (a.toNat + b.toNat > c.toNat) =
  decide (a.toNat + b.toNat > false.toNat + c.toNat + false.toNat + false.toNat ∨ false.toNat + c.toNat + false.toNat + false.toNat ≥ a.toNat + b.toNat + 3) := by decide
theorem lane2 : ∀ a b c : Bool, decide (a.toNat + b.toNat > c.toNat) =
  decide (a.toNat + b.toNat > false.toNat + false.toNat + c.toNat + false.toNat ∨ false.toNat + false.toNat + c.toNat + false.toNat ≥ a.toNat + b.toNat + 3) := by decide

theorem lA (n z) : LawAt W n (-2) 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (-2:Int)+1 = -1 by omega, show (1:Int)+1 = 2 by omega, far _ _ _ _ _ (-2-1) 1 _ (by unfold Sp; omega),
    far _ _ _ _ _ (-2) (1-1) _ (by unfold Sp; omega), far _ _ _ _ _ (-2) 2 _ (by unfold Sp; omega)]
  simp only [cA, cF, run, orz]
  congr 1
  exact lane1 _ _ _

theorem lB (n z) : LawAt W n (-1) 2 z := by
  unfold LawAt kk; dsimp only
  rw [show (-1:Int)+1 = 0 by omega, show (2:Int)-1 = 1 by omega, far _ _ _ _ _ (-1-1) 2 _ (by unfold Sp; omega),
    far _ _ _ _ _ 0 2 _ (by unfold Sp; omega), far _ _ _ _ _ (-1) (2+1) _ (by unfold Sp; omega)]
  simp only [cB, cF, run, orz]
  congr 1
  exact lane2 _ _ _

/-- no leak: while the contact cell is wrong, the cells above and below it are shielded by a wrong lane cell -/
def Shield : Prop := ∀ n, (run a0 a1 b0 b1 n).f = true → ∀ z, z = 1 ∨ z = -1 →
  ((run a0 a1 b0 b1 n).a z || (run a0 a1 b0 b1 n).b z) = true

theorem lF (hs : Shield a0 a1 b0 b1) (n z) : LawAt W n (-1) 1 z := by
  unfold LawAt kk; dsimp only
  rw [show (-1:Int)+1 = 0 by omega, show (-1:Int)-1 = -2 by omega, show (1:Int)+1 = 2 by omega,
    far _ _ _ _ _ (-1) (1-1) _ (by unfold Sp; omega)]
  simp only [cA, cB, cH, cF]
  by_cases h : z = 0
  · subst h
    simp only [run, H, show ¬ (0:Int)-1 = 0 by omega, show ¬ (0:Int)+1 = 0 by omega, true_and, decide_true, decide_false, Bool.true_and, Bool.false_and]
    congr 1
    generalize (run a0 a1 b0 b1 (n+1)).a 0 = a, (run a0 a1 b0 b1 (n+1)).b 0 = b, decide ((n+1) % 2 = 0) = c
    revert a b c; decide
  · have e : decide (H (n+1) z) = false := by simp [H, h]
    simp only [h, e, decide_false, Bool.false_and]
    have k := hs (n+1)
    by_cases h' : z = 1 ∨ z = -1
    · have k' := fun x => k x z h'
      revert k'
      have q : ((decide (z-1 = 0) && (run a0 a1 b0 b1 (n+1)).f) = (run a0 a1 b0 b1 (n+1)).f ∧ (decide (z+1 = 0) && (run a0 a1 b0 b1 (n+1)).f) = false) ∨
          ((decide (z+1 = 0) && (run a0 a1 b0 b1 (n+1)).f) = (run a0 a1 b0 b1 (n+1)).f ∧ (decide (z-1 = 0) && (run a0 a1 b0 b1 (n+1)).f) = false) := by
        rcases h' with rfl | rfl <;> simp
      rcases q with ⟨q1, q2⟩ | ⟨q1, q2⟩ <;> rw [q1, q2] <;>
        generalize (run a0 a1 b0 b1 (n+1)).a z = a, (run a0 a1 b0 b1 (n+1)).b z = b, (run a0 a1 b0 b1 (n+1)).f = c <;>
        revert a b c <;> decide
    · have q1 : decide (z-1 = 0) = false := by simp; omega
      have q2 : decide (z+1 = 0) = false := by simp; omega
      rw [q1, q2]
      generalize (run a0 a1 b0 b1 (n+1)).a z = a, (run a0 a1 b0 b1 (n+1)).b z = b, (run a0 a1 b0 b1 (n+1)).f = c
      revert a b c; decide

theorem law (hs : Shield a0 a1 b0 b1) : ∀ n x y z, LawAt W n x y z := by
  intro n x y z
  by_cases h : Sp x y
  · rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact lH ..
    · exact lC ..
    · exact lD ..
    · exact lD' ..
    · exact lF _ _ _ _ hs ..
    · exact lA ..
    · exact lB ..
  · unfold LawAt kk; dsimp only
    rw [far _ _ _ _ _ _ _ _ h, far _ _ _ _ _ _ _ _ h, far _ _ _ _ _ _ _ (z-1) h, far _ _ _ _ _ _ _ (z+1) h]
    have two : (W (n+1) (x-1) y z = false ∧ W (n+1) (x+1) y z = false) ∨
        (W (n+1) x (y-1) z = false ∧ W (n+1) x (y+1) z = false) ∨
        ((W (n+1) (x-1) y z = false ∨ W (n+1) (x+1) y z = false) ∧
         (W (n+1) x (y-1) z = false ∨ W (n+1) x (y+1) z = false)) := by
      by_cases h1 : Sp (x-1) y
      · by_cases h2 : Sp (x+1) y
        · refine .inr (.inl ⟨far _ _ _ _ _ _ _ _ ?_, far _ _ _ _ _ _ _ _ ?_⟩) <;> unfold Sp at * <;> omega
        · by_cases h3 : Sp x (y-1)
          · refine .inr (.inr ⟨.inr (far _ _ _ _ _ _ _ _ h2), .inr (far _ _ _ _ _ _ _ _ ?_)⟩); unfold Sp at *; omega
          · exact .inr (.inr ⟨.inr (far _ _ _ _ _ _ _ _ h2), .inl (far _ _ _ _ _ _ _ _ h3)⟩)
      · by_cases h2 : Sp (x+1) y
        · by_cases h3 : Sp x (y-1)
          · refine .inr (.inr ⟨.inl (far _ _ _ _ _ _ _ _ h1), .inr (far _ _ _ _ _ _ _ _ ?_)⟩); unfold Sp at *; omega
          · exact .inr (.inr ⟨.inl (far _ _ _ _ _ _ _ _ h1), .inl (far _ _ _ _ _ _ _ _ h3)⟩)
        · exact .inl ⟨far _ _ _ _ _ _ _ _ h1, far _ _ _ _ _ _ _ _ h2⟩
    revert two
    generalize W (n+1) (x-1) y z = p, W (n+1) (x+1) y z = q, W (n+1) x (y-1) z = r, W (n+1) x (y+1) z = s
    revert p q r s; decide

theorem eternal_gate (hs : Shield a0 a1 b0 b1) : ∀ n x y z, RuleAt (field W) n x y z :=
  fun n x y z => (law_iff ..).2 (law a0 a1 b0 b1 hs n x y z)

/-- outside lanes and contact cell nothing depends on the lanes -/
theorem source_untouched (a0' a1' b0' b1' : Int → Bool) (n x y z) (h : ¬ (x = -2 ∧ y = 1)) (h' : ¬ (x = -1 ∧ y = 2))
    (h'' : ¬ (x = -1 ∧ y = 1)) : W n x y z = M a0' a1' b0' b1' n x y z := by
  unfold M; simp only [h, h', h'', ite_false]

/-- the start: six wrong cells besides the two lanes -/
theorem start (x y z) (h : ¬ (x = -2 ∧ y = 1)) (h' : ¬ (x = -1 ∧ y = 2)) :
    (W 0 x y z = true ↔ (x = 0 ∧ y = 1 ∧ z = 0) ∨ (x = 1 ∧ y = 1 ∧ (z = 1 ∨ z = -1))) ∧
    (W 1 x y z = true ↔ (x = 1 ∧ y = 0 ∧ z = -1) ∨ (x = 2 ∧ y = 1 ∧ z = 1) ∨ (x = 1 ∧ y = 1 ∧ z = 0)) := by
  constructor
  · unfold M; simp only [h, h', ite_false, run]
    repeat' split
    all_goals simp only [decide_eq_true_eq, H, C, D, D', Bool.and_false, Bool.false_eq_true, false_iff, and_true]
    all_goals omega
  · unfold M; simp only [h, h', ite_false, run]
    repeat' split
    all_goals simp only [decide_eq_true_eq, H, C, D, D', Bool.and_false, Bool.false_eq_true, false_iff, and_true]
    all_goals omega

theorem a_step (n z) : (run a0 a1 b0 b1 (n+2)).a z = xor ((run a0 a1 b0 b1 n).a z)
  (decide (((run a0 a1 b0 b1 (n+1)).a (z-1)).toNat + ((run a0 a1 b0 b1 (n+1)).a (z+1)).toNat > (decide (z = 0) && (run a0 a1 b0 b1 (n+1)).f).toNat)) := rfl
theorem b_step (n z) : (run a0 a1 b0 b1 (n+2)).b z = xor ((run a0 a1 b0 b1 n).b z)
  (decide (((run a0 a1 b0 b1 (n+1)).b (z-1)).toNat + ((run a0 a1 b0 b1 (n+1)).b (z+1)).toNat > (decide (z = 0) && (run a0 a1 b0 b1 (n+1)).f).toNat)) := rfl
theorem f_step (n) : (run a0 a1 b0 b1 (n+2)).f = xor (run a0 a1 b0 b1 n).f
  (decide ((n+1) % 2 = 0) && ((run a0 a1 b0 b1 (n+1)).a 0 && (run a0 a1 b0 b1 (n+1)).b 0)) := rfl

theorem f_even : ∀ n, n % 2 = 0 → (run a0 a1 b0 b1 n).f = false := by
  intro n
  induction n using Nat.strongRecOn with
  | _ n ih =>
    match n with
    | 0 => intro _; rfl
    | 1 => intro h; omega
    | n+2 =>
      intro h
      have h2 : ¬ ((n+1) % 2 = 0) := by omega
      rw [f_step, ih n (by omega) (by omega)]; simp only [h2, decide_false, Bool.false_and, Bool.xor_false]

/-- slice n+1 is a meeting at the contact height: bit x from below in lane a, bit y from above in lane b, nothing else within 6 cells -/
def Meet (n : Nat) (x y : Bool) : Prop :=
  (∀ z, -6 ≤ z → z ≤ 6 → (run a0 a1 b0 b1 n).a z = (x && decide (z = -1))) ∧
  (∀ z, -6 ≤ z → z ≤ 6 → (run a0 a1 b0 b1 (n+1)).a z = (x && decide (z = 0))) ∧
  (∀ z, -6 ≤ z → z ≤ 6 → (run a0 a1 b0 b1 n).b z = (y && decide (z = 1))) ∧
  (∀ z, -6 ≤ z → z ≤ 6 → (run a0 a1 b0 b1 (n+1)).b z = (y && decide (z = 0)))

/-- **One use, complete cycle.** -/
theorem one_use (n : Nat) (h : n % 2 = 1) (hF : (run a0 a1 b0 b1 n).f = false) (x y : Bool) (m : Meet a0 a1 b0 b1 n x y) :
    (run a0 a1 b0 b1 (n+2)).f = (x && y) ∧
    ((run a0 a1 b0 b1 (n+2)).a 1 = x ∧ (run a0 a1 b0 b1 (n+2)).b (-1) = y) ∧
    (run a0 a1 b0 b1 (n+4)).f = false ∧
    (∀ z, -2 ≤ z → z ≤ 3 → (run a0 a1 b0 b1 (n+4)).a z = ((x && decide (z = 3)) || (x && y && decide (z = -1)))) ∧
    (∀ z, -3 ≤ z → z ≤ 2 → (run a0 a1 b0 b1 (n+4)).b z = ((y && decide (z = -3)) || (x && y && decide (z = 1)))) := by
  obtain ⟨ha, ha1, hb, hb1⟩ := m
  have e1 : (n+1) % 2 = 0 := by omega
  have e3 : (n+3) % 2 = 0 := by omega
  have F1 : (run a0 a1 b0 b1 (n+1)).f = false := f_even _ _ _ _ _ e1
  have F3 : (run a0 a1 b0 b1 (n+3)).f = false := f_even _ _ _ _ _ e3
  have F2 : (run a0 a1 b0 b1 (n+2)).f = (x && y) := by
    rw [f_step, hF, ha1 0 (by omega) (by omega), hb1 0 (by omega) (by omega), e1]; cases x <;> cases y <;> decide
  have A2 : ∀ z, -5 ≤ z → z ≤ 5 → (run a0 a1 b0 b1 (n+2)).a z = (x && decide (z = 1)) := by
    intro z p q
    rw [a_step, F1, ha z (by omega) (by omega), ha1 (z-1) (by omega) (by omega), ha1 (z+1) (by omega) (by omega)]
    cases x
    · simp
    · go
  have B2 : ∀ z, -5 ≤ z → z ≤ 5 → (run a0 a1 b0 b1 (n+2)).b z = (y && decide (z = -1)) := by
    intro z p q
    rw [b_step, F1, hb z (by omega) (by omega), hb1 (z-1) (by omega) (by omega), hb1 (z+1) (by omega) (by omega)]
    cases y
    · simp
    · go
  have A3 : ∀ z, -4 ≤ z → z ≤ 4 → (run a0 a1 b0 b1 (n+3)).a z = (x && (decide (z = 2) || (y && decide (z = 0)))) := by
    intro z p q
    rw [a_step, show n+1+1 = n+2 from rfl, F2, ha1 z (by omega) (by omega), A2 (z-1) (by omega) (by omega), A2 (z+1) (by omega) (by omega)]
    cases x <;> cases y <;> try simp only [Bool.or_false, Bool.true_and, Bool.false_and, ← Bool.decide_or]
    · simp
    · simp
    · go
    · go
  have B3 : ∀ z, -4 ≤ z → z ≤ 4 → (run a0 a1 b0 b1 (n+3)).b z = (y && (decide (z = -2) || (x && decide (z = 0)))) := by
    intro z p q
    rw [b_step, show n+1+1 = n+2 from rfl, F2, hb1 z (by omega) (by omega), B2 (z-1) (by omega) (by omega), B2 (z+1) (by omega) (by omega)]
    cases x <;> cases y <;> try simp only [Bool.or_false, Bool.true_and, Bool.false_and, ← Bool.decide_or]
    · simp
    · go
    · simp
    · go
  refine ⟨F2, ⟨by rw [A2 1 (by omega) (by omega)]; simp, by rw [B2 (-1) (by omega) (by omega)]; simp⟩, ?_, ?_, ?_⟩
  · rw [f_step, F2, show n+2+1 = n+3 from rfl, A3 0 (by omega) (by omega), B3 0 (by omega) (by omega), e3]
    cases x <;> cases y <;> decide
  · intro z p q
    rw [a_step, show n+2+1 = n+3 from rfl, F3, A2 z (by omega) (by omega), A3 (z-1) (by omega) (by omega), A3 (z+1) (by omega) (by omega)]
    cases x <;> cases y <;> try simp only [Bool.or_false, Bool.true_and, Bool.false_and, ← Bool.decide_or]
    · simp
    · simp
    · go
    · go
  · intro z p q
    rw [b_step, show n+2+1 = n+3 from rfl, F3, B2 z (by omega) (by omega), B3 (z-1) (by omega) (by omega), B3 (z+1) (by omega) (by omega)]
    cases x <;> cases y <;> try simp only [Bool.or_false, Bool.true_and, Bool.false_and, ← Bool.decide_or]
    · simp
    · go
    · simp
    · go

/-- whenever both lanes are wrong at the contact height on an even slice, it is an isolated meeting -/
def Isolated : Prop := ∀ n, n % 2 = 1 → (run a0 a1 b0 b1 n).f = false →
  (run a0 a1 b0 b1 (n+1)).a 0 = true → (run a0 a1 b0 b1 (n+1)).b 0 = true → Meet a0 a1 b0 b1 n true true

theorem cycle (hi : Isolated a0 a1 b0 b1) : ∀ n, n % 2 = 1 → (run a0 a1 b0 b1 n).f = true →
    (run a0 a1 b0 b1 (n+2)).f = false ∧ (run a0 a1 b0 b1 n).a 1 = true ∧ (run a0 a1 b0 b1 n).b (-1) = true := by
  intro n
  induction n using Nat.strongRecOn with
  | _ n ih =>
    match n with
    | 0 => intro h; omega
    | 1 => intro _ h; exact absurd h (by simp [run])
    | n+2 =>
      intro h hf
      cases hn : (run a0 a1 b0 b1 n).f
      · have := f_step a0 a1 b0 b1 n
        rw [hn, hf] at this
        have e : (n+1) % 2 = 0 := by omega
        rw [e] at this
        simp only [decide_true, Bool.true_and, Bool.false_xor] at this
        have w := (Bool.and_eq_true _ _).mp this.symm
        have u := one_use a0 a1 b0 b1 n (by omega) hn true true (hi n (by omega) hn w.1 w.2)
        exact ⟨u.2.2.1, u.2.1.1, u.2.1.2⟩
      · have := (ih n (by omega) (by omega) hn).1
        rw [hf] at this; exact absurd this (by decide)

theorem shield (hi : Isolated a0 a1 b0 b1) : Shield a0 a1 b0 b1 := by
  intro n hf z hz
  by_cases e : n % 2 = 0
  · rw [f_even _ _ _ _ _ e] at hf; exact absurd hf (by decide)
  · have := cycle a0 a1 b0 b1 hi n (by omega) hf
    rcases hz with rfl | rfl
    · simp [this.2.1]
    · simp [this.2.2]

/-- **Repeated AND for ever.**  If all double arrivals are isolated, the field solves the raw rule everywhere and for ever, and at every
odd slice the contact cell shows the AND of the two raw lane cells one slice earlier (unless it is just being reset). -/
theorem and_for_ever (hi : Isolated a0 a1 b0 b1) :
    (∀ n x y z, RuleAt (field W) n x y z) ∧
    (∀ n, n % 2 = 1 → W n (-1) 1 0 = false → W (n+2) (-1) 1 0 = (W (n+1) (-2) 1 0 && W (n+1) (-1) 2 0)) ∧
    (∀ n, n % 2 = 1 → W n (-1) 1 0 = true → W (n+2) (-1) 1 0 = false) := by
  refine ⟨eternal_gate _ _ _ _ (shield _ _ _ _ hi), ?_, ?_⟩
  · intro n h hf
    simp only [cF, cA, cB, decide_true, Bool.true_and] at *
    rw [f_step, hf]
    have e : (n+1) % 2 = 0 := by omega
    rw [e]; simp
  · intro n h hf
    simp only [cF, decide_true, Bool.true_and] at *
    exact (cycle _ _ _ _ hi n h hf).1
end Gate
#print axioms Gate.eternal_gate
#print axioms Gate.source_untouched
#print axioms Gate.start
#print axioms Gate.one_use
#print axioms Gate.and_for_ever
