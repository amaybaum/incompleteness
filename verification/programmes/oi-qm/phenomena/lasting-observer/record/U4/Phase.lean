/-! Rounded rule on ℤ³, q = 2 (a cell toggles its older value iff 2, 3 or 4 neighbours are 1), raw rule, plus faults.
Background: stripes with phase s (the kept bit).  An endless list of faults, each flips one arbitrary cell with |z| ≤ R,
any column, any tick, two successive faults at least 2R+5 ticks apart.
Result: every fault leaves as two signals; the pattern of wrong cells is the same for both values of s;
three cells of the plane z = 0 return s at every tick for ever. -/
namespace Phase
open Classical

def six (X : Int → Int → Int → Bool) (x y z : Int) : Nat :=
  (X (x-1) y z).toNat + (X (x+1) y z).toNat + (X x (y-1) z).toNat + (X x (y+1) z).toNat + (X x y (z-1)).toNat + (X x y (z+1)).toNat
def fire (n : Nat) : Bool := decide (2 ≤ n ∧ n ≤ 4)

/-- stripes; the two phases differ in every cell -/
def bg (s : Bool) (t : Nat) (x y : Int) : Bool := xor s (decide (((t/2 : Nat) + x + y) % 2 = 1))

structure Faults where
  R : Nat
  T : Nat → Nat
  a : Nat → Int
  b : Nat → Int
  c : Nat → Int
  start : 2 ≤ T 0
  gap : ∀ i, T i + 2*R + 5 ≤ T (i+1)
  low : ∀ i, -(R:Int) ≤ c i
  high : ∀ i, c i ≤ R

variable (F : Faults)

theorem gaps {i j : Nat} (h : i < j) : F.T i + 2*F.R + 5 ≤ F.T j := by
  induction j with
  | zero => omega
  | succ j ih =>
    have := F.gap j
    by_cases e : i = j
    · subst e; exact this
    · have := ih (by omega); omega

theorem after (i) : 2 ≤ F.T i := by
  have := F.start
  by_cases h : 0 < i
  · have := gaps F h; omega
  · have : i = 0 := by omega
    subst this; exact F.start

/-- fault i makes this cell wrong at slice t -/
def one (i : Nat) (t : Nat) (x y z : Int) : Prop :=
  F.T i ≤ t ∧ x = F.a i ∧ y = F.b i ∧ (z = F.c i + ((t:Int) - F.T i) ∨ z = F.c i - ((t:Int) - F.T i))
/-- the wrong cells; no reference to s -/
noncomputable def D (t : Nat) (x y z : Int) : Bool := decide (∃ i, one F i t x y z)
/-- the flips done by the faults -/
noncomputable def flip (t : Nat) (x y z : Int) : Bool := decide (∃ i, F.T i = t ∧ x = F.a i ∧ y = F.b i ∧ z = F.c i)

noncomputable def X (s : Bool) (t : Nat) (x y z : Int) : Bool := xor (bg s t x y) (D F t x y z)

/-- fault i can be felt at the cell z in the step from t, t+1 to t+2 -/
def near (i t : Nat) (z : Int) : Prop :=
  F.T i ≤ t+2 ∧ ∃ e : Int, -1 ≤ e ∧ e ≤ 1 ∧ (z + e = F.c i + ((t:Int) + 1 - F.T i) ∨ z + e = F.c i - ((t:Int) + 1 - F.T i))

theorem lonely {i j t z} (hi : near F i t z) (hj : near F j t z) : i = j := by
  have key : ∀ i j, near F i t z → near F j t z → ¬ i < j := by
    intro i j hi hj h
    have := gaps F h
    have := F.low i; have := F.high i; have := F.low j; have := F.high j
    obtain ⟨_, e, _, _, h1⟩ := hi
    obtain ⟨_, f, _, _, h2⟩ := hj
    omega
  have := key i j hi hj; have := key j i hj hi; omega

theorem fires (s : Bool) (t : Nat) (x y : Int) :
    bg s (t+2) x y = xor (bg s t x y) true ∧
    bg s (t+1) (x-1) y = !(bg s (t+1) x y) ∧ bg s (t+1) (x+1) y = !(bg s (t+1) x y) ∧
    bg s (t+1) x (y-1) = !(bg s (t+1) x y) ∧ bg s (t+1) x (y+1) = !(bg s (t+1) x y) := by
  have g : ∀ a b : Int, (a - b) % 2 = 1 → decide (a % 2 = 1) = !(decide (b % 2 = 1)) := by
    intro a b h
    by_cases k : b % 2 = 1
    · rw [decide_eq_true k, decide_eq_false (by omega)]; rfl
    · rw [decide_eq_false k, decide_eq_true (by omega)]; rfl
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> unfold bg
  · rw [g ((((t+2)/2:Nat):Int) + x + y) (((t/2:Nat):Int) + x + y) (by omega)]; cases s <;> simp
  · rw [g ((((t+1)/2:Nat):Int) + (x-1) + y) ((((t+1)/2:Nat):Int) + x + y) (by omega)]; cases s <;> simp
  · rw [g ((((t+1)/2:Nat):Int) + (x+1) + y) ((((t+1)/2:Nat):Int) + x + y) (by omega)]; cases s <;> simp
  · rw [g ((((t+1)/2:Nat):Int) + x + (y-1)) ((((t+1)/2:Nat):Int) + x + y) (by omega)]; cases s <;> simp
  · rw [g ((((t+1)/2:Nat):Int) + x + (y+1)) ((((t+1)/2:Nat):Int) + x + y) (by omega)]; cases s <;> simp

/-- the law for the pattern of wrong cells, for the few cases that occur -/
theorem local_law : ∀ (g p q u1 u2 u3 u4 : Bool),
    ((u1 = false ∧ u2 = false ∧ u3 = false ∧ u4 = false) ∨
     (p = false ∧ q = false ∧ u1.toNat + u2.toNat + u3.toNat + u4.toNat = 1)) →
    fire ((xor (!g) u1).toNat + (xor (!g) u2).toNat + (xor (!g) u3).toNat + (xor (!g) u4).toNat + (xor g p).toNat + (xor g q).toNat)
      = !(p || q) := by
  intro g p q u1 u2 u3 u4 h
  cases g <;> cases p <;> cases q <;> cases u1 <;> cases u2 <;> cases u3 <;> cases u4 <;> first | rfl | (exfalso; revert h; simp)

theorem D_none {t t' : Nat} {z x' y' z' : Int} (hn : ¬ ∃ i, near F i t z)
    (hr : ∀ i, one F i t' x' y' z' → near F i t z) : D F t' x' y' z' = false := by
  unfold D; rw [decide_eq_false_iff_not]; rintro ⟨i, h⟩; exact hn ⟨i, hr i h⟩
theorem D_one {t t' : Nat} {z x' y' z' : Int} {i : Nat} (hi : near F i t z)
    (hr : ∀ j, one F j t' x' y' z' → near F j t z) : (D F t' x' y' z' = true) ↔ one F i t' x' y' z' := by
  unfold D; rw [decide_eq_true_iff]
  constructor
  · rintro ⟨j, h⟩; have := lonely F hi (hr j h); subst this; exact h
  · exact fun h => ⟨i, h⟩

/-- **The raw rule, with every fault, at every cell and tick, for both phases.** -/
theorem law (s : Bool) (t : Nat) (x y z : Int) :
    X F s (t+2) x y z = xor (xor (X F s t x y z) (fire (six (X F s (t+1)) x y z))) (flip F (t+2) x y z) := by
  obtain ⟨b0, b1, b2, b3, b4⟩ := fires s t x y
  -- every entry that matters is near
  have r0 : ∀ j, one F j t x y z → near F j t z := by
    rintro j ⟨h, _, _, h' | h'⟩
    · exact ⟨by omega, 1, by omega, by omega, by omega⟩
    · exact ⟨by omega, -1, by omega, by omega, by omega⟩
  have r2 : ∀ j, one F j (t+2) x y z → near F j t z := by
    rintro j ⟨h, _, _, h' | h'⟩
    · exact ⟨by omega, -1, by omega, by omega, by omega⟩
    · exact ⟨by omega, 1, by omega, by omega, by omega⟩
  have r1 : ∀ e : Int, -1 ≤ e → e ≤ 1 → ∀ x' y' j, one F j (t+1) x' y' (z+e) → near F j t z := by
    rintro e e1 e2 x' y' j ⟨h, _, _, h' | h'⟩ <;> exact ⟨by omega, e, by omega, by omega, by omega⟩
  have s0 : ∀ x' y' j, one F j (t+1) x' y' z → near F j t z := by
    intro x' y' j h; exact r1 0 (by omega) (by omega) x' y' j (by simpa using h)
  have rf : ∀ j, (F.T j = t+2 ∧ x = F.a j ∧ y = F.b j ∧ z = F.c j) → near F j t z := by
    rintro j ⟨h, _, _, h'⟩; exact ⟨by omega, 1, by omega, by omega, by omega⟩
  have bb : ∀ (p : Bool), xor (bg s (t+2) x y) p = xor (xor (bg s t x y) true) p := fun p => by rw [b0]
  unfold X six; dsimp only
  rw [bb, b1, b2, b3, b4]
  by_cases hn : ∃ i, near F i t z
  · obtain ⟨i, hi⟩ := hn
    have q0 := D_one F hi r0
    have q2 := D_one F hi r2
    have p1 := D_one F hi (r1 (-1) (by omega) (by omega) x y)
    have p2 := D_one F hi (r1 1 (by omega) (by omega) x y)
    have u1 := D_one F hi (s0 (x-1) y)
    have u2 := D_one F hi (s0 (x+1) y)
    have u3 := D_one F hi (s0 x (y-1))
    have u4 := D_one F hi (s0 x (y+1))
    have f : flip F (t+2) x y z = true ↔ (F.T i = t+2 ∧ x = F.a i ∧ y = F.b i ∧ z = F.c i) := by
      unfold flip; rw [decide_eq_true_iff]
      constructor
      · rintro ⟨j, h⟩; have := lonely F hi (rf j h); subst this; exact h
      · exact fun h => ⟨i, h⟩
    rw [show z + -1 = z - 1 by omega] at p1
    generalize D F t x y z = d0 at *
    generalize D F (t+2) x y z = d2 at *
    generalize D F (t+1) x y (z-1) = p at *
    generalize D F (t+1) x y (z+1) = q at *
    generalize D F (t+1) (x-1) y z = v1 at *
    generalize D F (t+1) (x+1) y z = v2 at *
    generalize D F (t+1) x (y-1) z = v3 at *
    generalize D F (t+1) x (y+1) z = v4 at *
    generalize flip F (t+2) x y z = w at *
    have cond : (v1 = false ∧ v2 = false ∧ v3 = false ∧ v4 = false) ∨
        (p = false ∧ q = false ∧ v1.toNat + v2.toNat + v3.toNat + v4.toNat = 1) := by
      unfold one at p1 p2 u1 u2 u3 u4
      by_cases hx : x = F.a i ∧ y = F.b i
      · left
        refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [← Bool.not_eq_true]
        · rw [u1]; omega
        · rw [u2]; omega
        · rw [u3]; omega
        · rw [u4]; omega
      · have hp : p = false := by rw [← Bool.not_eq_true, p1]; omega
        have hq : q = false := by rw [← Bool.not_eq_true, p2]; omega
        cases v1 <;> cases v2 <;> cases v3 <;> cases v4 <;> simp [hp, hq] at u1 u2 u3 u4 ⊢ <;> omega
    rw [local_law (bg s (t+1) x y) p q v1 v2 v3 v4 cond]
    have main : d2 = xor (xor d0 (p || q)) w := by
      unfold one at q0 q2 p1 p2
      clear u1 u2 u3 u4 cond bb b0 b1 b2 b3 b4 r0 r1 r2 s0 rf hi
      cases d0 <;> cases d2 <;> cases p <;> cases q <;> cases w <;> simp at q0 q2 p1 p2 f ⊢ <;> omega
    rw [main]
    cases bg s t x y <;> cases d0 <;> cases p <;> cases q <;> cases w <;> rfl
  · have z0 := D_none F hn r0
    have z2 := D_none F hn r2
    have p1 := D_none F hn (r1 (-1) (by omega) (by omega) x y)
    have p2 := D_none F hn (r1 1 (by omega) (by omega) x y)
    rw [show z + -1 = z - 1 by omega] at p1
    have f : flip F (t+2) x y z = false := by
      unfold flip; rw [decide_eq_false_iff_not]; rintro ⟨j, h⟩; exact hn ⟨j, rf j h⟩
    rw [z0, z2, p1, p2, f, D_none F hn (s0 (x-1) y), D_none F hn (s0 (x+1) y),
      D_none F hn (s0 x (y-1)), D_none F hn (s0 x (y+1)),
      local_law (bg s (t+1) x y) false false false false false false (by simp)]
    simp

/-- the start slices are exact stripes -/
theorem start (s : Bool) (t : Nat) (ht : t < 2) (x y z) : X F s t x y z = bg s t x y := by
  have : D F t x y z = false := by
    unfold D; rw [decide_eq_false_iff_not]; rintro ⟨i, h, _⟩; have := after F i; omega
  unfold X; rw [this]; simp

/-- **Signals independent of the kept bit.**  Every comparison of two cells, anywhere and at any two ticks, gives the same answer for s = 0 and s = 1. -/
theorem same_signals (t t' x y z x' y' z') :
    xor (X F false t x y z) (X F false t' x' y' z') = xor (X F true t x y z) (X F true t' x' y' z') := by
  unfold X bg
  generalize D F t x y z = a, D F t' x' y' z' = b, decide (((t/2 : Nat) + x + y) % 2 = 1) = c, decide (((t'/2 : Nat) + x' + y') % 2 = 1) = d
  revert a b c d; decide

/-- at every tick at most one cell of the plane z = 0 is wrong -/
theorem at_most_one {t x y x' y'} (h : D F t x y 0 = true) (h' : D F t x' y' 0 = true) : x = x' ∧ y = y' := by
  unfold D at h h'; rw [decide_eq_true_iff] at h h'
  obtain ⟨i, a1, a2, a3, a4⟩ := h
  obtain ⟨j, b1, b2, b3, b4⟩ := h'
  have key : i = j := by
    have := F.low i; have := F.high i; have := F.low j; have := F.high j
    by_cases p : i < j
    · have := gaps F p; omega
    · by_cases q : j < i
      · have := gaps F q; omega
      · omega
  subst key; exact ⟨a2.trans b2.symm, a3.trans b3.symm⟩

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)
/-- what a reader who knows the tick makes of a raw cell -/
def read (v : Bool) (t : Nat) (x y : Int) : Bool := xor v (bg false t x y)

/-- **The bit is kept for ever.** -/
theorem kept (s : Bool) (t : Nat) :
    maj (read (X F s t 0 0 0) t 0 0) (read (X F s t 1 0 0) t 1 0) (read (X F s t 2 0 0) t 2 0) = s := by
  have h1 := fun h h' => (at_most_one F (t := t) (x := 0) (y := 0) (x' := 1) (y' := 0) h h').1
  have h2 := fun h h' => (at_most_one F (t := t) (x := 0) (y := 0) (x' := 2) (y' := 0) h h').1
  have h3 := fun h h' => (at_most_one F (t := t) (x := 1) (y := 0) (x' := 2) (y' := 0) h h').1
  unfold read X bg
  generalize D F t 0 0 0 = a at *
  generalize D F t 1 0 0 = b at *
  generalize D F t 2 0 0 = c at *
  generalize decide (((t/2 : Nat) + (0:Int) + 0) % 2 = 1) = u
  generalize decide (((t/2 : Nat) + (1:Int) + 0) % 2 = 1) = v
  generalize decide (((t/2 : Nat) + (2:Int) + 0) % 2 = 1) = w
  cases a <;> cases b <;> cases c <;> simp at h1 h2 h3 <;> cases s <;> cases u <;> cases v <;> cases w <;> rfl

/-- **Every fault is on record outside**: at every later tick its two signals stand at c ± (t − T). -/
theorem on_record (i t : Nat) (h : F.T i ≤ t) :
    D F t (F.a i) (F.b i) (F.c i + ((t:Int) - F.T i)) = true ∧ D F t (F.a i) (F.b i) (F.c i - ((t:Int) - F.T i)) = true := by
  unfold D; rw [decide_eq_true_iff, decide_eq_true_iff]
  exact ⟨⟨i, h, rfl, rfl, Or.inl rfl⟩, ⟨i, h, rfl, rfl, Or.inr rfl⟩⟩
/-- and the window is clean once 2R+1 ticks have passed without a new fault -/
theorem window_clean (t x y z) (hz : -(F.R:Int) ≤ z ∧ z ≤ F.R) (h : ∀ i, F.T i ≤ t → F.T i + 2*F.R < t) : D F t x y z = false := by
  unfold D; rw [decide_eq_false_iff_not]
  rintro ⟨i, h1, _, _, h4⟩
  have := h i h1; have := F.low i; have := F.high i; omega

/-! ## Errors that strike a whole class of cells at once (any solution, not only stripes) -/
def odd (x y z : Int) : Bool := decide ((x+y+z) % 2 = 1)
theorem fire_mirror : ∀ a b c d e f g : Bool, fire ((xor a g).toNat + (xor b g).toNat + (xor c g).toNat + (xor d g).toNat + (xor e g).toNat + (xor f g).toNat)
    = fire (a.toNat + b.toNat + c.toNat + d.toNat + e.toNat + f.toNat) := by
  intro a b c d e f g
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> rfl
/-- what has piled up of the class flips n; one flip decision per tick and parity class -/
def pile (n : Nat → Bool → Bool) : Nat → Bool → Bool
  | 0, _ => false
  | 1, _ => false
  | t+2, p => xor (pile n t p) (n (t+2) p)
/-- X obeys the raw rule.  At every tick each parity class is flipped or not, in any way whatever.  The result is X with a common flip per class. -/
theorem class_noise (X : Nat → Int → Int → Int → Bool) (hX : ∀ t x y z, X (t+2) x y z = xor (X t x y z) (fire (six (X (t+1)) x y z)))
    (n : Nat → Bool → Bool) (Y : Nat → Int → Int → Int → Bool) (h0 : Y 0 = X 0) (h1 : Y 1 = X 1)
    (hY : ∀ t x y z, Y (t+2) x y z = xor (xor (Y t x y z) (fire (six (Y (t+1)) x y z))) (n (t+2) (odd x y z))) :
    ∀ t x y z, Y t x y z = xor (X t x y z) (pile n t (odd x y z)) := by
  have key : ∀ t, (∀ x y z, Y t x y z = xor (X t x y z) (pile n t (odd x y z))) ∧
      (∀ x y z, Y (t+1) x y z = xor (X (t+1) x y z) (pile n (t+1) (odd x y z))) := by
    intro t; induction t with
    | zero => exact ⟨fun x y z => by simp [h0, pile], fun x y z => by simp [h1, pile]⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z => ?_⟩
      rw [show t+1+1 = t+2 from rfl, hY, hX, ih.1]
      have o : ∀ x' y' z', (x'+y'+z') % 2 = (x+y+z+1) % 2 → odd x' y' z' = !(odd x y z) := by
        intro x' y' z' h; unfold odd
        by_cases k : (x+y+z) % 2 = 1
        · rw [decide_eq_true k, decide_eq_false (by omega)]; rfl
        · rw [decide_eq_false k, decide_eq_true (by omega)]; rfl
      have e : fire (six (Y (t+1)) x y z) = fire (six (X (t+1)) x y z) := by
        unfold six
        rw [ih.2, ih.2, ih.2, ih.2, ih.2, ih.2, o (x-1) y z (by omega), o (x+1) y z (by omega), o x (y-1) z (by omega),
          o x (y+1) z (by omega), o x y (z-1) (by omega), o x y (z+1) (by omega), fire_mirror]
      rw [e]; simp only [pile]
      generalize X t x y z = a, fire (six (X (t+1)) x y z) = b, pile n t (odd x y z) = c, n (t+2) (odd x y z) = d
      cases a <;> cases b <;> cases c <;> cases d <;> rfl
  exact fun t => (key t).1
/-- so every relation inside a class survives this noise for ever, with nothing exported and nothing repaired -/
theorem relation_kept (X : Nat → Int → Int → Int → Bool) (hX : ∀ t x y z, X (t+2) x y z = xor (X t x y z) (fire (six (X (t+1)) x y z)))
    (n : Nat → Bool → Bool) (Y : Nat → Int → Int → Int → Bool) (h0 : Y 0 = X 0) (h1 : Y 1 = X 1)
    (hY : ∀ t x y z, Y (t+2) x y z = xor (xor (Y t x y z) (fire (six (Y (t+1)) x y z))) (n (t+2) (odd x y z)))
    (t x y z x' y' z') (same : odd x y z = odd x' y' z') : xor (Y t x y z) (Y t x' y' z') = xor (X t x y z) (X t x' y' z') := by
  rw [class_noise X hX n Y h0 h1 hY, class_noise X hX n Y h0 h1 hY, same]
  generalize X t x y z = a, X t x' y' z' = b, pile n t (odd x' y' z') = c
  cases a <;> cases b <;> cases c <;> rfl
end Phase
#print axioms Phase.class_noise
#print axioms Phase.relation_kept
#print axioms Phase.law
#print axioms Phase.start
#print axioms Phase.same_signals
#print axioms Phase.kept
#print axioms Phase.on_record
#print axioms Phase.window_clean
