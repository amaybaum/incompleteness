/- Stable transmitting structures at q = 2.  Core Lean only.
   Rule on Z^3: X(t+1,r) = (R(sum of six neighbours of X(t)) - X(t-1,r)) mod 2, R m = floor((m+1)/3). -/
set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false
namespace V2

def R (m : Int) : Int := (m + 1) / 3

/-- colour of the period-three medium after `n` signals have passed -/
def bulk (t n : Int) : Int := if (t + n) % 3 = 2 then 0 else 1

/-- position reached by a signal; two signals that have met jump two cells ahead -/
def front (A B : Bool) (L t : Int) : Int :=
  (t + 4) / 3 + (if A = true ∧ B = true ∧ 3 * L - 21 ≤ 2 * t then 2 else 0)

def cnt (A B : Bool) (L t z : Int) : Int :=
  (if A = true ∧ z ≤ front A B L t then 1 else 0) + (if B = true ∧ L - 1 - z ≤ front A B L t then 1 else 0)

/-- the rod of cells 0..L-1; `A` and `B` are the two one-cell inputs -/
def rod (A B : Bool) (L t z : Int) : Int :=
  if z < 0 ∨ L ≤ z then 0
  else if (z + t) % 2 = 0 then (if z = 0 ∨ z = L - 1 then 1 else bulk t (cnt A B L t z))
  else (if z = 0 ∨ z = L - 1 then 0 else if z = 1 ∨ z = L - 2 then 1 else bulk t 0)

theorem rod_range (A B : Bool) (L t z : Int) : rod A B L t z = 0 ∨ rod A B L t z = 1 := by
  unfold rod bulk; repeat' split
  all_goals simp

theorem bulk0 (k : Int) (P Q : Prop) [Decidable P] [Decidable Q] :
    bulk (3*k) ((if P then 1 else 0) + (if Q then 1 else 0)) = if P ∧ Q then 0 else 1 := by
  unfold bulk; by_cases hp : P <;> by_cases hq : Q <;> simp [hp, hq] <;> omega
theorem bulk1 (k : Int) (P Q : Prop) [Decidable P] [Decidable Q] :
    bulk (3*k+1) ((if P then 1 else 0) + (if Q then 1 else 0)) = if (P ∧ ¬ Q) ∨ (¬ P ∧ Q) then 0 else 1 := by
  unfold bulk; by_cases hp : P <;> by_cases hq : Q <;> simp [hp, hq] <;> omega
theorem bulk2 (k : Int) (P Q : Prop) [Decidable P] [Decidable Q] :
    bulk (3*k+2) ((if P then 1 else 0) + (if Q then 1 else 0)) = if P ∨ Q then 1 else 0 := by
  unfold bulk; by_cases hp : P <;> by_cases hq : Q <;> simp [hp, hq] <;> omega

/-- the front, without divisions: `L = 2m+1`, `t = 3k+r` -/
theorem front_eq (A B : Bool) (m k r : Int) (h0 : 0 ≤ r) (h2 : r ≤ 2) :
    front A B (2*m+1) (3*k+r) = k + 1 + (if r = 2 then 1 else 0) + (if A = true ∧ B = true ∧ m - 3 ≤ k then 2 else 0) := by
  unfold front
  have : (3*k+r+4)/3 = k + 1 + (if r = 2 then 1 else 0) := by split <;> omega
  rw [this]
  have e : (3 * (2*m+1) - 21 ≤ 2 * (3*k+r)) ↔ m - 3 ≤ k := by omega
  simp only [e]

/-- the medium inside the signal-carrying sublattice, one line per remainder of the tick -/
theorem sig (A B : Bool) (m k r z : Int) (h0 : 0 ≤ r) (h2 : r ≤ 2) (hp : (z + (3*k+r)) % 2 = 0) :
    rod A B (2*m+1) (3*k+r) z = if z < 0 ∨ 2*m+1 ≤ z then 0 else if z = 0 ∨ z = 2*m then 1 else
      bulk (3*k+r) ((if A = true ∧ z ≤ front A B (2*m+1) (3*k+r) then 1 else 0)
        + (if B = true ∧ 2*m - z ≤ front A B (2*m+1) (3*k+r) then 1 else 0)) := by
  unfold rod cnt
  rw [ite_eq_left hp, show 2*m+1-1 = 2*m by omega]

/-- the other sublattice never feels the inputs -/
theorem idle (A B : Bool) (L t z : Int) (h7 : 7 ≤ L) (hp : ¬ (z + t) % 2 = 0) :
    rod A B L t z = if (1 ≤ z ∧ z ≤ L - 2) ∧ (¬ t % 3 = 2 ∨ z = 1 ∨ z = L - 2) then 1 else 0 := by
  unfold rod bulk
  rw [ite_eq_right hp]; (repeat' split) <;> omega

set_option maxHeartbeats 3000000 in
theorem rod_step (A B : Bool) (L t z : Int) (hL : L % 2 = 1) (h7 : 7 ≤ L) (t0 : 0 ≤ t) (t1 : t + 1 ≤ 3 * L - 17) :
    rod A B L (t+1) z = (R (rod A B L t (z+1) + rod A B L t (z-1)) - rod A B L (t-1) z) % 2 := by
  by_cases hz : z < 0 ∨ L ≤ z
  · have := rod_range A B L t (z+1)
    have := rod_range A B L t (z-1)
    have e1 : rod A B L (t+1) z = 0 := by unfold rod; rw [ite_eq_left hz]
    have e2 : rod A B L (t-1) z = 0 := by unfold rod; rw [ite_eq_left hz]
    have e3 : rod A B L t (z+1) = 0 ∨ rod A B L t (z-1) = 0 := by
      rcases hz with h | h
      · right; unfold rod; rw [ite_eq_left (by omega)]
      · left; unfold rod; rw [ite_eq_left (by omega)]
    rw [e1, e2]; unfold R; omega
  · by_cases p : (z + t) % 2 = 0
    · rw [idle A B L (t+1) z h7 (by omega), idle A B L (t-1) z h7 (by omega), idle A B L t (z+1) h7 (by omega),
        idle A B L t (z-1) h7 (by omega)]
      have h3 : t % 3 = 0 ∨ t % 3 = 1 ∨ t % 3 = 2 := by omega
      unfold R
      rcases h3 with h | h | h <;> (repeat' split) <;> omega
    · obtain ⟨m, rfl⟩ : ∃ m, L = 2*m+1 := ⟨L/2, by omega⟩
      have h3 : ∃ k, t = 3*k ∨ t = 3*k+1 ∨ t = 3*k+2 := ⟨t/3, by omega⟩
      obtain ⟨k, h | h | h⟩ := h3
      · subst h
        have s1 := sig A B m k 1 z (by omega) (by omega) (by omega)
        have s2 := sig A B m k 0 (z+1) (by omega) (by omega) (by omega)
        have s3 := sig A B m k 0 (z-1) (by omega) (by omega) (by omega)
        have s4 := sig A B m (k-1) 2 z (by omega) (by omega) (by omega)
        rw [front_eq _ _ _ _ _ (by omega) (by omega)] at s1 s2 s3 s4
        simp only [show ¬ ((0:Int) = 2) by omega, show ¬ ((1:Int) = 2) by omega, ite_true, ite_false, Int.add_zero] at s1 s2 s3 s4
        rw [bulk1] at s1; rw [bulk0] at s2 s3
        rw [bulk2, show 3*(k-1)+2 = 3*k-1 by omega] at s4
        rw [s1, s2, s3, s4]; unfold R
        cases A <;> cases B <;> simp only [true_and, false_and, and_false, ite_false, Bool.false_eq_true, false_or, or_false, not_false_eq_true, and_true] <;> grind
      · subst h
        have s1 := sig A B m k 2 z (by omega) (by omega) (by omega)
        have s2 := sig A B m k 1 (z+1) (by omega) (by omega) (by omega)
        have s3 := sig A B m k 1 (z-1) (by omega) (by omega) (by omega)
        have s4 := sig A B m k 0 z (by omega) (by omega) (by omega)
        rw [front_eq _ _ _ _ _ (by omega) (by omega)] at s1 s2 s3 s4
        simp only [show ¬ ((0:Int) = 2) by omega, show ¬ ((1:Int) = 2) by omega, ite_true, ite_false, Int.add_zero] at s1 s2 s3 s4
        rw [bulk2] at s1; rw [bulk1] at s2 s3
        rw [bulk0] at s4
        rw [show 3*k+1+1 = 3*k+2 by omega, show 3*k+1-1 = 3*k by omega, s1, s2, s3, s4]; unfold R
        cases A <;> cases B <;> simp only [true_and, false_and, and_false, ite_false, Bool.false_eq_true, false_or, or_false, not_false_eq_true, and_true] <;> grind
      · subst h
        have s1 := sig A B m (k+1) 0 z (by omega) (by omega) (by omega)
        have s2 := sig A B m k 2 (z+1) (by omega) (by omega) (by omega)
        have s3 := sig A B m k 2 (z-1) (by omega) (by omega) (by omega)
        have s4 := sig A B m k 1 z (by omega) (by omega) (by omega)
        rw [front_eq _ _ _ _ _ (by omega) (by omega)] at s1 s2 s3 s4
        simp only [show ¬ ((0:Int) = 2) by omega, show ¬ ((1:Int) = 2) by omega, ite_true, ite_false, Int.add_zero] at s1 s2 s3 s4
        rw [bulk0] at s1; rw [bulk2] at s2 s3
        rw [bulk1] at s4
        rw [show 3*k+2+1 = 3*(k+1) by omega, show 3*k+2-1 = 3*k+1 by omega, s1, s2, s3, s4]; unfold R
        cases A <;> cases B <;> simp only [true_and, false_and, and_false, ite_false, Bool.false_eq_true, false_or, or_false, not_false_eq_true, and_true] <;> grind

/-! ### Lift to three dimensions: empty space seals the rod -/
abbrev Field := Int → Int → Int → Int → Int   -- t x y z

def nb (F : Field) (t x y z : Int) : Int :=
  F t (x+1) y z + F t (x-1) y z + F t x (y+1) z + F t x (y-1) z + F t x y (z+1) + F t x y (z-1)

/-- the full rule at one cell, from slices t-1 and t to t+1 -/
def Obeys (F : Field) (t x y z : Int) : Prop := F (t+1) x y z = (R (nb F t x y z) - F (t-1) x y z) % 2

/-- the rod on the line x = c, y = 0, nothing elsewhere -/
def dev (A B : Bool) (L c : Int) : Field := fun t x y z => if x = c ∧ y = 0 then rod A B L t z else 0

theorem dev_obeys (A B : Bool) (L c t x y z : Int) (hL : L % 2 = 1) (h7 : 7 ≤ L) (t0 : 0 ≤ t) (t1 : t + 1 ≤ 3 * L - 17) :
    Obeys (dev A B L c) t x y z := by
  have s := rod_step A B L t z hL h7 t0 t1
  have r := rod_range A B L t z
  have hR : R (0) = 0 := rfl
  unfold Obeys nb dev
  by_cases hx : x = c
  · by_cases hy : y = 0
    · subst hx; subst hy
      simp only [show ¬ (x + 1 = x) by omega, show ¬ (x - 1 = x) by omega, show ¬ ((0:Int) + 1 = 0) by omega,
        show ¬ ((0:Int) - 1 = 0) by omega, and_self, and_true, true_and, and_false, false_and, ite_true, ite_false]
      rw [s]; simp
    · have : ¬ (x + 1 = c) := by omega
      have : ¬ (x - 1 = c) := by omega
      by_cases h1 : y + 1 = 0
      · have h2 : ¬ (y - 1 = 0) := by omega
        simp [hx, hy, h1, h2, R]; omega
      · by_cases h2 : y - 1 = 0
        · simp [hx, hy, h1, h2, R]; omega
        · simp [hx, hy, h1, h2, R]
  · by_cases hy : y = 0
    · by_cases h1 : x + 1 = c
      · have h2 : ¬ (x - 1 = c) := by omega
        simp [hx, hy, h1, h2, R]; omega
      · by_cases h2 : x - 1 = c
        · simp [hx, hy, h1, h2, R]; omega
        · simp [hx, hy, h1, h2, R]
    · simp [hx, hy, R]

/-- **Preparation.** Older slice: empty except input A at cell 1 and input B at cell L-2. Newer slice: the full rod. -/
theorem prep (A B : Bool) (L z : Int) (hL : L % 2 = 1) (h7 : 7 ≤ L) :
    rod A B L (-1) z = (if (A = true ∧ z = 1) ∨ (B = true ∧ z = L - 2) then 1 else 0) ∧
    rod A B L 0 z = (if 0 ≤ z ∧ z < L then 1 else 0) := by
  constructor
  · unfold rod bulk cnt front
    cases A <;> cases B <;> grind
  · unfold rod bulk cnt front
    cases A <;> cases B <;> grind

/-- **Gate.** At tick 3L-18 every cell of matching parity from 4 to L-5 holds NAND of the two inputs, for every length (from L = 11 on such cells exist). -/
theorem nand (A B : Bool) (L z : Int) (hL : L % 2 = 1) (h1 : 4 ≤ z) (h2 : z ≤ L - 5)
    (hp : (z + (3 * L - 18)) % 2 = 0) :
    rod A B L (3 * L - 18) z = if A = true ∧ B = true then 0 else 1 := by
  unfold rod bulk cnt front
  cases A <;> cases B <;> grind

/-- **Transport.** One signal alone: at ticks t ≡ 1 mod 3 a cell differs from the idle rod exactly when the front has passed. -/
theorem transport (L t z : Int) (h1 : 1 ≤ z) (h2 : z ≤ L - 2) (hp : (z + t) % 2 = 0) (h3 : t % 3 = 1) :
    (rod true false L t z ≠ rod false false L t z) ↔ z ≤ (t + 4) / 3 := by
  unfold rod bulk cnt front
  simp only [true_and, false_and, and_false, ite_false, Bool.false_eq_true]
  (repeat' split) <;> omega

/-! ### Firewall -/
/-- **Firewall.** `X` obeys the rule for ticks 0..T inside the slab a ≤ x ≤ b and is empty in the two outermost layers on each
side. `Y` starts equal to `X` inside the slab and obeys the rule inside it. Outside the slab `Y` is ANY history of zeros and
ones: it need not obey any rule. Then `Y = X` inside the slab. -/
theorem firewall (X Y : Field) (a b : Int) (T : Nat) (hab : a < b)
    (hX : ∀ n : Nat, n < T → ∀ x y z, a ≤ x → x ≤ b → Obeys X n x y z)
    (hY : ∀ n : Nat, n < T → ∀ x y z, a ≤ x → x ≤ b → Obeys Y n x y z)
    (bX : ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1) (bY : ∀ t x y z, Y t x y z = 0 ∨ Y t x y z = 1)
    (blank : ∀ t x y z, (a ≤ x ∧ x ≤ a+1) ∨ (b-1 ≤ x ∧ x ≤ b) → X t x y z = 0)
    (s0 : ∀ x y z, a ≤ x → x ≤ b → Y (-1) x y z = X (-1) x y z)
    (s1 : ∀ x y z, a ≤ x → x ≤ b → Y 0 x y z = X 0 x y z) :
    ∀ n : Nat, n ≤ T → ∀ x y z, a ≤ x → x ≤ b → Y n x y z = X n x y z := by
  have key : ∀ n : Nat, n ≤ T → (∀ x y z, a ≤ x → x ≤ b → Y ((n:Int)-1) x y z = X ((n:Int)-1) x y z) ∧
      (∀ x y z, a ≤ x → x ≤ b → Y n x y z = X n x y z) := by
    intro n; induction n with
    | zero => intro _; exact ⟨by simpa using s0, by simpa using s1⟩
    | succ n ih =>
      intro hn
      have ⟨h0, h1⟩ := ih (by omega)
      refine ⟨by simpa using h1, fun x y z ha hb => ?_⟩
      have ex := hX n (by omega) x y z ha hb
      have ey := hY n (by omega) x y z ha hb
      have c : ((n+1 : Nat) : Int) = (n:Int) + 1 := by omega
      rw [c]; unfold Obeys at ex ey; rw [ex, ey, h0 x y z ha hb]
      have l1 := h1 x (y+1) z ha hb
      have l2 := h1 x (y-1) z ha hb
      have l3 := h1 x y (z+1) ha hb
      have l4 := h1 x y (z-1) ha hb
      have same : R (nb Y n x y z) = R (nb X n x y z) := by
        have vx1 := bX n (x+1) y z
        have vx2 := bX n (x-1) y z
        have vy1 := bY n (x+1) y z
        have vy2 := bY n (x-1) y z
        have small : ∀ m : Int, 0 ≤ m → m ≤ 1 → R m = 0 := by intro m _ _; unfold R; omega
        by_cases e1 : x = a
        · by_cases e2 : x = b
          · omega
          · have z1 := blank n x (y+1) z (by omega)
            have z2 := blank n x (y-1) z (by omega)
            have z3 := blank n x y (z+1) (by omega)
            have z4 := blank n x y (z-1) (by omega)
            have z5 := blank n (x+1) y z (by omega)
            have z6 := h1 (x+1) y z (by omega) (by omega)
            unfold nb
            rw [small _ (by omega) (by omega), small _ (by omega) (by omega)]
        · by_cases e2 : x = b
          · have z1 := blank n x (y+1) z (by omega)
            have z2 := blank n x (y-1) z (by omega)
            have z3 := blank n x y (z+1) (by omega)
            have z4 := blank n x y (z-1) (by omega)
            have z5 := blank n (x-1) y z (by omega)
            have z6 := h1 (x-1) y z (by omega) (by omega)
            unfold nb
            rw [small _ (by omega) (by omega), small _ (by omega) (by omega)]
          · have z5 := h1 (x-1) y z (by omega) (by omega)
            have z6 := h1 (x+1) y z (by omega) (by omega)
            unfold nb; rw [l1, l2, l3, l4, z5, z6]
      rw [same]
  exact fun n hn => (key n hn).2

/-- **Only q ≤ 3.** A flat layer at level b ignores every value on its other side exactly for (q,b) = (2,0), (2,1), (3,1). -/
theorem flat_wall_iff (q b : Int) (hq : 2 ≤ q) (h0 : 0 ≤ b) (hb : b < q) :
    (∀ v, 0 ≤ v → v < q → (R (5*b+v) - b) % q = b) ↔ (b ≤ 1 ∧ q - 1 - b ≤ 1) := by
  constructor
  · intro h
    constructor
    · by_cases c : b ≤ 1
      · exact c
      · have := h (b-2) (by omega) (by omega)
        rw [show R (5*b+(b-2)) - b = b - 1 by unfold R; omega, Int.emod_eq_of_lt (by omega) (by omega)] at this; omega
    · by_cases c : q - 1 - b ≤ 1
      · exact c
      · have := h (b+2) (by omega) (by omega)
        rw [show R (5*b+(b+2)) - b = b + 1 by unfold R; omega, Int.emod_eq_of_lt (by omega) (by omega)] at this; omega
  · intro h v v0 v1
    rw [show R (5*b+v) - b = b by unfold R; omega, Int.emod_eq_of_lt h0 hb]

/-! ### 2k+1 copies and k faults -/
/-- redundant copies: rods on the lines x = W i + 2, y = 0, one per slab of width W -/
def bad (W : Int) (E : List Int) (i : Nat) : Bool := E.any (fun x => decide (x / W = (i : Int)))

theorem count_bad (W : Int) (E : List Int) (n : Nat) : ((List.range n).filter (bad W E)).length ≤ E.length := by
  have one : ∀ (x : Int) (n : Nat), ((List.range n).filter (fun i : Nat => decide (x / W = (i : Int)))).length ≤ 1 ∧
      ((n : Int) ≤ x / W → ((List.range n).filter (fun i : Nat => decide (x / W = (i : Int)))).length = 0) := by
    intro x n; induction n with
    | zero => simp
    | succ n ih =>
      rw [List.range_succ, List.filter_append, List.length_append]
      by_cases h : x / W = (n : Int)
      · have := ih.2 (by omega)
        constructor
        · simp [h] at this ⊢; omega
        · intro h'; omega
      · constructor
        · have := ih.1; simp [h] at this ⊢; omega
        · intro h'; have := ih.2 (by omega); simp [h] at this ⊢; omega
  induction E with
  | nil => simp [bad]
  | cons x E ih =>
    have split : ((List.range n).filter (bad W (x :: E))).length ≤
        ((List.range n).filter (fun i : Nat => decide (x / W = (i : Int)))).length + ((List.range n).filter (bad W E)).length := by
      generalize List.range n = l
      induction l with
      | nil => simp
      | cons a l ihl =>
        by_cases h1 : x / W = (a : Int) <;> by_cases h2 : bad W E a = true <;>
          simp only [bad, List.any_cons, h1, decide_true, decide_false, Bool.true_or, Bool.false_or, List.filter_cons, ite_true, ite_false, List.length_cons, Bool.false_eq_true] at ihl h2 ⊢ <;>
          simp only [h2, ite_true, ite_false, List.length_cons, Bool.false_eq_true] <;> omega
    have := (one x n).1
    simp only [List.length_cons]; omega

/-- **Fault-tolerant NAND at any distance.** Copy i of the rod sits on the line x = 5i+2, y = 0. `Y` is any history of zeros
and ones that starts as the prepared copies and follows the rule at every cell and tick, except at a list of faults
(tick, x-coordinate); a fault may change any cells of its layer x at its tick, in any way. If no fault falls in the slab
of copy i, then this copy shows NAND(A,B) at tick 3L-18. -/
theorem copy_ok (A B : Bool) (L : Int) (hL : L % 2 = 1) (h7 : 9 ≤ L) (Y : Field)
    (bY : ∀ t x y z, Y t x y z = 0 ∨ Y t x y z = 1) (F : List (Nat × Int)) (i : Nat)
    (hY : ∀ n : Nat, ∀ x y z, (n, x) ∉ F → Obeys Y n x y z)
    (s0 : ∀ x y z, 5*(i:Int) ≤ x → x ≤ 5*i+4 → Y (-1) x y z = dev A B L (5*i+2) (-1) x y z)
    (s1 : ∀ x y z, 5*(i:Int) ≤ x → x ≤ 5*i+4 → Y 0 x y z = dev A B L (5*i+2) 0 x y z)
    (good : bad 5 (F.map Prod.snd) i = false) (z : Int) (h1 : 4 ≤ z) (h2 : z ≤ L - 5) (hp : (z + (3*L-18)) % 2 = 0) :
    Y (3*L-18) (5*i+2) 0 z = if A = true ∧ B = true then 0 else 1 := by
  have w := firewall (dev A B L (5*i+2)) Y (5*i) (5*i+4) (3*L-18).toNat (by omega)
    (fun n hn x y z _ _ => dev_obeys A B L _ n x y z hL (by omega) (by omega) (by omega))
    (fun n hn x y z h1 h2 => hY n x y z (by
      intro hm
      have : bad 5 (F.map Prod.snd) i = true := by
        unfold bad; rw [List.any_eq_true]
        exact ⟨x, List.mem_map.2 ⟨(n, x), hm, rfl⟩, by simp; omega⟩
      rw [good] at this; exact absurd this (by simp)))
    (fun t x y z => by unfold dev; split; exact rod_range A B L t z; exact Or.inl rfl) bY
    (fun t x y z h => by unfold dev; rw [ite_eq_right (by omega)]) s0 s1
    (3*L-18).toNat (Nat.le_refl _) (5*i+2) 0 z (by omega) (by omega)
  have e : (((3*L-18).toNat : Nat) : Int) = 3*L-18 := by omega
  rw [e] at w; rw [w]
  have : dev A B L (5*i+2) (3*L-18) (5*i+2) 0 z = rod A B L (3*L-18) z := by unfold dev; simp
  rw [this]; exact nand A B L z hL h1 h2 hp

/-- With 2k+1 copies and at most k faults, at least k+1 copies are untouched. -/
theorem majority (F : List (Nat × Int)) (k : Nat) (hk : F.length ≤ k) :
    k + 1 ≤ ((List.range (2*k+1)).filter (fun i => ! bad 5 (F.map Prod.snd) i)).length := by
  have a := count_bad 5 (F.map Prod.snd) (2*k+1)
  have b : ∀ l : List Nat, (l.filter (bad 5 (F.map Prod.snd))).length + (l.filter (fun i => ! bad 5 (F.map Prod.snd) i)).length = l.length := by
    intro l; induction l with
    | nil => rfl
    | cons c l ih => by_cases h : bad 5 (F.map Prod.snd) c = true <;> simp [h] <;> omega
  have c := b (List.range (2*k+1))
  simp only [List.length_range, List.length_map] at a c
  omega

/-! ### What a contained error does: it cuts the line -/
/-- **Cut.** On a line, if a cell is 0 and its two neighbours are 0 one tick later, all three stay 0 at their own ticks for
ever, whatever happens elsewhere on the line. So nothing passes: one stored bit blocks every signal. -/
theorem cut (s : Nat → Int → Int) (M : Int) (bs : ∀ t z, s t z = 0 ∨ s t z = 1)
    (rule : ∀ t z, s (t+2) z = (R (s (t+1) (z+1) + s (t+1) (z-1)) - s t z) % 2)
    (h0 : s 0 M = 0) (h1 : s 1 (M+1) = 0) (h2 : s 1 (M-1) = 0) :
    ∀ n, s (2*n) M = 0 ∧ s (2*n+1) (M+1) = 0 ∧ s (2*n+1) (M-1) = 0 := by
  intro n; induction n with
  | zero => exact ⟨h0, h1, h2⟩
  | succ n ih =>
    obtain ⟨a, b, c⟩ := ih
    have m : s (2*n+2) M = 0 := by rw [rule, a, b, c]; rfl
    refine ⟨by rw [show 2*(n+1) = 2*n+2 by omega]; exact m, ?_, ?_⟩
    · rw [show 2*(n+1)+1 = 2*n+1+2 by omega, rule, b, show 2*n+1+1 = 2*n+2 by omega, show M+1-1 = M by omega, m]
      have := bs (2*n+2) (M+1+1); unfold R; omega
    · rw [show 2*(n+1)+1 = 2*n+1+2 by omega, rule, c, show 2*n+1+1 = 2*n+2 by omega, show M-1+1 = M by omega, m]
      have := bs (2*n+2) (M-1-1); unfold R; omega

end V2
#print axioms V2.rod_step
#print axioms V2.dev_obeys
#print axioms V2.prep
#print axioms V2.nand
#print axioms V2.transport
#print axioms V2.firewall
#print axioms V2.flat_wall_iff
#print axioms V2.copy_ok
#print axioms V2.majority
#print axioms V2.cut
