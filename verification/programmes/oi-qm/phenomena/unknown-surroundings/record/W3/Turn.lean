import Reach
/-! W3.  A reader whose used bits leave upwards only.  Rounded rule, q = 2, raw rule on ℤ³, stripes background (definitions as in record U5, Waste.lean).
Six wrong cells per slice near height 0 in 4 x 4 columns, period 6, and the regular trains they send out.  An endless word a : ℤ → Bool arrives from below in column (2,2), one place every 12 ticks. -/
namespace Turn
abbrev Field := Int → Int → Int → Int → Bool   -- t x y z
def fire (n : Nat) : Bool := decide (2 ≤ n ∧ n ≤ 4)
def six (X : Field) (t x y z : Int) : Nat :=
  (X t (x-1) y z).toNat + (X t (x+1) y z).toNat + (X t x (y-1) z).toNat + (X t x (y+1) z).toNat + (X t x y (z-1)).toNat + (X t x y (z+1)).toNat
def bg (t x y : Int) : Bool := decide ((t/2 + x + y) % 2 = 1)
def raw (D : Field) : Field := fun t x y z => xor (bg t x y) (D t x y z)
/-- the raw rule at one cell and tick -/
def Law (X : Field) (t x y z : Int) : Prop := X (t+2) x y z = xor (X t x y z) (fire (six X (t+1) x y z))
def tog (p a : Nat) : Bool := decide (a < p ∨ p + 3 ≤ a)
def Wrong (D : Field) (t x y z : Int) : Prop :=
  D (t+2) x y z = xor (D t x y z) (tog ((D (t+1) x y (z-1)).toNat + (D (t+1) x y (z+1)).toNat)
    ((D (t+1) (x-1) y z).toNat + (D (t+1) (x+1) y z).toNat + (D (t+1) x (y-1) z).toNat + (D (t+1) x (y+1) z).toNat))
instance (D t x y z) : Decidable (Wrong D t x y z) := by unfold Wrong; infer_instance
theorem table : ∀ g a b c d p q : Bool,
    fire ((xor (!g) a).toNat + (xor (!g) b).toNat + (xor (!g) c).toNat + (xor (!g) d).toNat + (xor g p).toNat + (xor g q).toNat)
     = !(tog (p.toNat + q.toNat) (a.toNat + b.toNat + c.toNat + d.toNat)) := by decide
theorem flip (a b : Int) (h : (a - b) % 2 = 1) : decide (a % 2 = 1) = !(decide (b % 2 = 1)) := by
  by_cases k : b % 2 = 1
  · rw [decide_eq_true k, decide_eq_false (by omega)]; rfl
  · rw [decide_eq_false k, decide_eq_true (by omega)]; rfl
theorem law_iff (D : Field) (t x y z : Int) : Law (raw D) t x y z ↔ Wrong D t x y z := by
  have b0 : bg (t+2) x y = !(bg t x y) := flip _ _ (by omega)
  have b1 : bg (t+1) (x-1) y = !(bg (t+1) x y) := flip _ _ (by omega)
  have b2 : bg (t+1) (x+1) y = !(bg (t+1) x y) := flip _ _ (by omega)
  have b3 : bg (t+1) x (y-1) = !(bg (t+1) x y) := flip _ _ (by omega)
  have b4 : bg (t+1) x (y+1) = !(bg (t+1) x y) := flip _ _ (by omega)
  unfold Law Wrong six raw
  rw [b0, b1, b2, b3, b4, table]
  generalize tog _ _ = w
  cases bg t x y <;> cases D (t+2) x y z <;> cases D t x y z <;> cases w <;> simp

/-- the device: one period, columns 0..3 x 0..3, heights -2..2 -/
def pic : Nat := 0x208204000000a0001000000102082000400008002082000000028000000040000208200100000a00208200001000800004000000020820000000280
def cellAt (s x y h : Int) : Bool := pic.testBit (((s*4+x)*4+y)*5+h).toNat
/-- the device with its trains: above height 2 everything runs up, below -2 everything runs down -/
def base (t x y z : Int) : Bool :=
  if 0 ≤ x ∧ x ≤ 3 ∧ 0 ≤ y ∧ y ≤ 3 then
    (if 2 < z then cellAt ((t-z+2)%6) x y 4 else if z < -2 then cellAt ((t+z+2)%6) x y 0 else cellAt (t%6) x y (z+2)) else false
/-- the signals: bit j comes up in column (2,2), passes the contact cell (2,1,0) at tick 12j+4 and goes up in column (2,0) -/
def sig (a : Int → Bool) (t x y z : Int) : Bool :=
  if x = 2 then
    (if y = 2 then (if z ≤ 0 ∧ (t-z-3)%12 = 0 then a ((t-z-3)/12) else false)
     else if y = 1 then (if z = 0 ∧ (t-4)%12 = 0 then a ((t-4)/12) else false)
     else if y = 0 then (if 0 ≤ z ∧ (t-z-5)%12 = 0 then a ((t-z-5)/12) else false) else false) else false
def D (a : Int → Bool) : Field := fun t x y z => xor (base t x y z) (sig a t x y z)

def bits (u v w : Bool) : Int → Bool := fun i => if i = 0 then v else if i = 1 then w else if i = -1 then u else false
def chk (u v w : Bool) (t x y z : Int) : Bool := decide (Wrong (D (bits u v w)) t x y z)
def chkAll (u v w : Bool) : Bool := (List.range 12).all fun t => (List.range 12).all fun z => (List.range 6).all fun x => (List.range 6).all fun y =>
  chk u v w (t:Int) ((x:Int)-1) ((y:Int)-1) ((z:Int)-8)
theorem chk_all : ∀ u v w : Bool, chkAll u v w = true := by decide +kernel

/-- later by k periods = the word moved on by k places -/
def on (a : Int → Bool) (k : Int) : Int → Bool := fun i => a (i+k)
theorem mod6 (a k : Int) : (a + 12*k) % 6 = a % 6 := by omega
theorem D_period (a : Int → Bool) (k t x y z : Int) : D a (t+12*k) x y z = D (on a k) t x y z := by
  unfold D base sig on
  rw [show t+12*k-z+2 = (t-z+2)+12*k by omega, show t+12*k+z+2 = (t+z+2)+12*k by omega, mod6, mod6, mod6,
    show t+12*k-z-3 = (t-z-3)+12*k by omega, show t+12*k-4 = (t-4)+12*k by omega, show t+12*k-z-5 = (t-z-5)+12*k by omega,
    show ((t-z-3)+12*k)%12 = (t-z-3)%12 by omega, show ((t-4)+12*k)%12 = (t-4)%12 by omega, show ((t-z-5)+12*k)%12 = (t-z-5)%12 by omega,
    show ((t-z-3)+12*k)/12 = (t-z-3)/12+k by omega, show ((t-4)+12*k)/12 = (t-4)/12+k by omega, show ((t-z-5)+12*k)/12 = (t-z-5)/12+k by omega]
/-- above height 2 everything runs up -/
theorem D_up (a : Int → Bool) (t x y : Int) {z : Int} (h : 2 ≤ z) : D a (t+1) x y (z+1) = D a t x y z := by
  have b : base (t+1) x y (z+1) = base t x y z := by
    unfold base
    by_cases e : z = 2
    · subst e; rw [show (2:Int)+1 = 3 by omega, show t+1-3+2 = t by omega]; simp
    · rw [ite_eq_left (show 2 < z+1 by omega), ite_eq_left (show 2 < z by omega), show t+1-(z+1)+2 = t-z+2 by omega]
  have s : sig a (t+1) x y (z+1) = sig a t x y z := by
    unfold sig
    rw [ite_eq_right (show ¬ (z+1 ≤ 0 ∧ (t+1-(z+1)-3)%12 = 0) by omega), ite_eq_right (show ¬ (z ≤ 0 ∧ (t-z-3)%12 = 0) by omega),
      ite_eq_right (show ¬ (z+1 = 0 ∧ (t+1-4)%12 = 0) by omega), ite_eq_right (show ¬ (z = 0 ∧ (t-4)%12 = 0) by omega), show t+1-(z+1)-5 = t-z-5 by omega]
    simp only [show (0 ≤ z+1) = True by simp; omega, show (0 ≤ z) = True by simp; omega]
  unfold D; rw [b, s]
/-- below height -2: six ticks later, six cells lower, one place further in the word -/
theorem D_down (a : Int → Bool) (t x y : Int) {z : Int} (h : z ≤ -2) : D a (t+6) x y (z-6) = D (on a 1) t x y z := by
  have b : base (t+6) x y (z-6) = base t x y z := by
    unfold base
    rw [ite_eq_right (show ¬ 2 < z-6 by omega), ite_eq_right (show ¬ 2 < z by omega), ite_eq_left (show z-6 < -2 by omega), show t+6+(z-6)+2 = t+z+2 by omega]
    by_cases e : z = -2
    · subst e; rw [show t+ -2+2 = t by omega]; simp
    · rw [ite_eq_left (show z < -2 by omega)]
  have s : sig a (t+6) x y (z-6) = sig (on a 1) t x y z := by
    unfold sig on
    rw [ite_eq_right (show ¬ (z-6 = 0 ∧ (t+6-4)%12 = 0) by omega), ite_eq_right (show ¬ (z = 0 ∧ (t-4)%12 = 0) by omega),
      ite_eq_right (show ¬ (0 ≤ z-6 ∧ (t+6-(z-6)-5)%12 = 0) by omega), ite_eq_right (show ¬ (0 ≤ z ∧ (t-z-5)%12 = 0) by omega),
      show (t+6-(z-6)-3)/12 = (t-z-3)/12+1 by omega, show (t+6-(z-6)-3)%12 = (t-z-3)%12 by omega]
    simp only [show (z-6 ≤ 0) = True by simp; omega, show (z ≤ 0) = True by simp; omega]
  unfold D; rw [b, s]

theorem D_bits (a : Int → Bool) {t z : Int} (x y : Int) (t0 : 0 ≤ t) (t1 : t ≤ 13) (z0 : -9 ≤ z) (z1 : z ≤ 4) :
    D a t x y z = D (bits (a (-1)) (a 0) (a 1)) t x y z := by
  have b : ∀ i : Int, i = -1 ∨ i = 0 ∨ i = 1 → a i = bits (a (-1)) (a 0) (a 1) i := by
    intro i h; rcases h with h | h | h <;> subst h <;> simp [bits]
  unfold D sig
  rw [← b ((t-z-3)/12) (by omega), ← b ((t-4)/12) (by omega), ← b ((t-z-5)/12) (by omega)]
/-- nothing beyond the columns 0..3 x 0..3 -/
theorem D_far (a : Int → Bool) (t z : Int) {x y : Int} (h : x < 0 ∨ 3 < x ∨ y < 0 ∨ 3 < y) : D a t x y z = false := by
  unfold D base sig
  rw [ite_eq_right (show ¬ (0 ≤ x ∧ x ≤ 3 ∧ 0 ≤ y ∧ y ≤ 3) by omega)]
  by_cases e : x = 2
  · rw [ite_eq_left e, ite_eq_right (show ¬ y = 2 by omega), ite_eq_right (show ¬ y = 1 by omega), ite_eq_right (show ¬ y = 0 by omega)]; rfl
  · rw [ite_eq_right e]; rfl

theorem wrong_core (a : Int → Bool) {t z : Int} (x y : Int) (t0 : 0 ≤ t) (t1 : t ≤ 11) (z0 : -8 ≤ z) (z1 : z ≤ 3) : Wrong (D a) t x y z := by
  by_cases o : x < -1 ∨ 4 < x ∨ y < -1 ∨ 4 < y
  · unfold Wrong
    rw [D_far a _ _ (by omega), D_far a _ _ (by omega), D_far a _ _ (by omega), D_far a _ _ (by omega), D_far a _ _ (by omega), D_far a _ _ (by omega), D_far a _ _ (by omega), D_far a _ _ (by omega)]
    decide
  · have c := chk_all (a (-1)) (a 0) (a 1)
    unfold chkAll at c
    have c1 := List.all_eq_true.1 c t.toNat (by simp; omega)
    have c2 := List.all_eq_true.1 c1 (z+8).toNat (by simp; omega)
    have c3 := List.all_eq_true.1 c2 (x+1).toNat (by simp; omega)
    have c4 := List.all_eq_true.1 c3 (y+1).toNat (by simp; omega)
    unfold chk at c4
    have w := of_decide_eq_true c4
    rw [show (t.toNat:Int) = t by omega, show ((x+1).toNat:Int)-1 = x by omega, show ((y+1).toNat:Int)-1 = y by omega, show ((z+8).toNat:Int)-8 = z by omega] at w
    unfold Wrong at w ⊢
    rw [D_bits a (t := t+2) _ _ (by omega) (by omega) (by omega) (by omega), D_bits a (t := t) _ _ (by omega) (by omega) (by omega) (by omega),
      D_bits a (z := z-1) _ _ (by omega) (by omega) (by omega) (by omega), D_bits a (z := z+1) _ _ (by omega) (by omega) (by omega) (by omega),
      D_bits a (t := t+1) (x-1) _ (by omega) (by omega) (by omega) (by omega), D_bits a (t := t+1) (x+1) _ (by omega) (by omega) (by omega) (by omega),
      D_bits a (t := t+1) _ (y-1) (by omega) (by omega) (by omega) (by omega), D_bits a (t := t+1) _ (y+1) (by omega) (by omega) (by omega) (by omega)]
    exact w
theorem wrong_mid (a : Int → Bool) (t x y : Int) {z : Int} (z0 : -8 ≤ z) (z1 : z ≤ 3) : Wrong (D a) t x y z := by
  have w := wrong_core (on a (t/12)) (t := t%12) x y (by omega) (by omega) z0 z1
  have p := fun s x y z => D_period a (t/12) (t%12+s) x y z
  unfold Wrong at w ⊢
  have p0 := p 0; simp only [Int.add_zero] at p0
  rw [← p 2, ← p 1, ← p 1, ← p 1, ← p 1, ← p 1, ← p 1, ← p0] at w
  rw [show t%12+2+12*(t/12) = t+2 by omega, show t%12+1+12*(t/12) = t+1 by omega, show t%12+12*(t/12) = t by omega] at w
  exact w
theorem wrong_top (a : Int → Bool) (x y : Int) : ∀ (n : Nat) (t : Int), Wrong (D a) t x y (3+n) := by
  intro n; induction n with
  | zero => exact fun t => wrong_mid a t x y (by omega) (by omega)
  | succ n ih =>
    intro t; have w := ih (t-1); unfold Wrong at w ⊢
    have u := fun t x y (z : Int) h => D_up a t x y (z := z) h
    rw [← u (t-1+2) _ _ _ (by omega), ← u (t-1+1) _ _ (3+(n:Int)-1) (by omega), ← u (t-1+1) _ _ (3+(n:Int)+1) (by omega),
      ← u (t-1+1) (x-1) _ _ (by omega), ← u (t-1+1) (x+1) _ _ (by omega), ← u (t-1+1) _ (y-1) _ (by omega), ← u (t-1+1) _ (y+1) _ (by omega), ← u (t-1) _ _ _ (by omega)] at w
    rw [show t-1+2+1 = t+2 by omega, show D a (t-1+1) x y (3+(n:Int)+1) = D a t x y (3+(n:Int)+1) by rw [show t-1+1 = t by omega], show t-1+1+1 = t+1 by omega, show 3+(n:Int)-1+1 = 3+((n+1:Nat):Int)-1 by omega,
      show 3+(n:Int)+1+1 = 3+((n+1:Nat):Int)+1 by omega, show 3+(n:Int)+1 = 3+((n+1:Nat):Int) by omega] at w
    exact w
theorem wrong_low : ∀ (n : Nat) (a : Int → Bool) (t x y : Int) {z : Int}, z ≤ 3 → -8 - 6*(n:Int) ≤ z → Wrong (D a) t x y z := by
  intro n; induction n with
  | zero => exact fun a t x y z h h' => wrong_mid a t x y (by omega) h
  | succ n ih =>
    intro a t x y z h h'
    by_cases c : -8 ≤ z
    · exact wrong_mid a t x y c h
    have w := ih (on a 1) (t-6) x y (z := z+6) (by omega) (by omega)
    have u := fun t x y (z : Int) h => D_down a t x y (z := z) h
    unfold Wrong at w ⊢
    rw [← u _ _ _ _ (by omega), ← u (t-6) _ _ _ (by omega), ← u _ _ _ (z+6-1) (by omega), ← u _ _ _ (z+6+1) (by omega),
      ← u _ (x-1) _ _ (by omega), ← u _ (x+1) _ _ (by omega), ← u _ _ (y-1) _ (by omega), ← u _ _ (y+1) _ (by omega)] at w
    rw [show t-6+2+6 = t+2 by omega, show t-6+1+6 = t+1 by omega, show t-6+6 = t by omega, show z+6-6 = z by omega, show z+6-1-6 = z-1 by omega, show z+6+1-6 = z+1 by omega] at w
    exact w
/-- **The device obeys the raw rule everywhere, at all ticks, for every endless word.** -/
theorem runs (a : Int → Bool) (t x y z : Int) : Law (raw (D a)) t x y z := by
  refine (law_iff _ _ _ _ _).2 ?_
  by_cases h : z ≤ 3
  · exact wrong_low (-z).toNat a t x y h (by omega)
  · have := wrong_top a x y (z-3).toNat t; rwa [show 3+((z-3).toNat:Int) = z by omega] at this
/-- **Reading.**  At tick 12j+4 the contact cell (2,1,0) differs from the stripes exactly if bit j is 0. -/
theorem reads (a : Int → Bool) (j : Int) : D a (12*j+4) 2 1 0 = !(a j) := by
  have p := D_period a j 4 2 1 0
  rw [show 4+12*j = 12*j+4 by omega] at p
  rw [p]; unfold D
  rw [show base 4 2 1 0 = true by decide +kernel]
  simp [sig, on]
/-- **Nothing stays and nothing goes down.**  Two words that agree from bit J on: from there on the two worlds agree at every cell up to height t - 12J + 6. -/
theorem no_trace (a a' : Int → Bool) (J : Int) (same : ∀ i, J ≤ i → a i = a' i) (t x y z : Int) (h : z ≤ t - 12*J + 6) (h0 : 12*J - 6 ≤ t) : D a t x y z = D a' t x y z := by
  have s : sig a t x y z = sig a' t x y z := by
    unfold sig
    by_cases p : z ≤ 0 ∧ (t-z-3)%12 = 0
    · rw [ite_eq_left p, ite_eq_left p, same ((t-z-3)/12) (by omega)]
      by_cases q : z = 0 ∧ (t-4)%12 = 0
      · omega
      · rw [ite_eq_right q, ite_eq_right q]
        by_cases r : 0 ≤ z ∧ (t-z-5)%12 = 0
        · omega
        · rw [ite_eq_right r, ite_eq_right r]
    · rw [ite_eq_right p, ite_eq_right p]
      by_cases q : z = 0 ∧ (t-4)%12 = 0
      · rw [ite_eq_left q, ite_eq_left q, same ((t-4)/12) (by omega)]
        by_cases r : 0 ≤ z ∧ (t-z-5)%12 = 0
        · omega
        · rw [ite_eq_right r, ite_eq_right r]
      · rw [ite_eq_right q, ite_eq_right q]
        by_cases r : 0 ≤ z ∧ (t-z-5)%12 = 0
        · rw [ite_eq_left r, ite_eq_left r, same ((t-z-5)/12) (by omega)]
        · rw [ite_eq_right r, ite_eq_right r]
  unfold D; rw [s]
/-- **The bits are not destroyed.**  Above the device bit j stands in column (2,0) at height t - 12j - 5, for ever. -/
theorem archive (a : Int → Bool) (j t : Int) (h : 12*j+5 ≤ t) : D a t 2 0 (t-12*j-5) = xor (base t 2 0 (t-12*j-5)) (a j) := by
  unfold D sig
  rw [ite_eq_left rfl, ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_left rfl, ite_eq_left (by omega), show (t-(t-12*j-5)-5)/12 = j by omega]

/-! ### Loss against every action, while the reading goes on -/
abbrev Cell := Int × Int × Int
def nb (c d : Cell) : Prop := d = (c.1-1, c.2.1, c.2.2) ∨ d = (c.1+1, c.2.1, c.2.2) ∨ d = (c.1, c.2.1-1, c.2.2) ∨ d = (c.1, c.2.1+1, c.2.2) ∨ d = (c.1, c.2.1, c.2.2-1) ∨ d = (c.1, c.2.1, c.2.2+1)
def F : Nat → Cell → Bool → (Cell → Bool) → Bool := fun _ c o f => xor o (fire ((f (c.1-1, c.2.1, c.2.2)).toNat + (f (c.1+1, c.2.1, c.2.2)).toNat
  + (f (c.1, c.2.1-1, c.2.2)).toNat + (f (c.1, c.2.1+1, c.2.2)).toNat + (f (c.1, c.2.1, c.2.2-1)).toNat + (f (c.1, c.2.1, c.2.2+1)).toNat))
theorem F_local : Reach.Local nb F := by
  intro n c o f g h; unfold F
  rw [h _ (Or.inl rfl), h _ (Or.inr (Or.inl rfl)), h _ (Or.inr (Or.inr (Or.inl rfl))), h _ (Or.inr (Or.inr (Or.inr (Or.inl rfl)))), h _ (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))), h _ (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))]
/-- a world from tick T on, cells as triples -/
def from_ (X : Field) (T : Int) : Nat → Cell → Bool := fun n c => X (T+n) c.1 c.2.1 c.2.2
/-- everything a machine started at height ≤ L can ever reach, the whole half-space below included -/
def Chase (L : Int) : Nat → Cell → Prop := fun n c => c.2.2 ≤ L + n
theorem chase_cone (L : Int) : Reach.Cone nb (Chase L) (Chase L) := by
  refine ⟨fun _ _ h => h, fun n c h => ?_, fun n c d h k => ?_⟩
  · unfold Chase at *; omega
  · unfold Chase at *; rcases h with h | h | h | h | h | h <;> subst h <;> simp at k <;> omega
/-- **What this device has read is out of reach for good, against every action, while it goes on reading an endless unknown word.**
a, a' : two endless words that agree from bit J on.  From tick T on a machine acts anywhere at heights z ≤ L + n (n ticks later): it may be infinite, chase the signals at full speed,
stop or replace the device, change the coming signals, adapt to all it meets.  If it treats equal histories equally, then for ever everything at heights z ≤ L + n + 2 is the same for both pasts.
Assumed: 12 J + L - 4 ≤ T, and what stands above at tick T is what the device itself has sent there. -/
theorem lost_for_good (a a' : Int → Bool) (J L T : Int) (same : ∀ i, J ≤ i → a i = a' i) (l0 : -2 ≤ L) (hT : 12*J + L - 4 ≤ T) {Y Y' : Nat → Cell → Bool}
    (rY : Reach.Obeys F (Chase L) Y) (rY' : Reach.Obeys F (Chase L) Y')
    (s : ∀ n c, n ≤ 1 → ¬ Chase L n c → Y n c = from_ (raw (D a)) T n c ∧ Y' n c = from_ (raw (D a')) T n c)
    (act : ∀ n : Nat, (∀ (m : Nat) (c : Cell), m < n → c.2.2 ≤ L+m+2 → Y m c = Y' m c) → ∀ c, Chase L n c → Y n c = Y' n c) :
    ∀ (n : Nat) (c : Cell), c.2.2 ≤ L+n+2 → Y n c = Y' n c := by
  have seen : ∀ (n : Nat) (c : Cell), Reach.Seen nb (Chase L) n c ↔ c.2.2 ≤ L+n+2 := by
    intro n c; constructor
    · rintro (h | h | ⟨m, d, e, h, k⟩)
      · unfold Chase at h; omega
      · unfold Chase at h; omega
      · unfold Chase at k; rcases h with h | h | h | h | h | h <;> subst h <;> simp at * <;> omega
    · intro h; exact Or.inr (Or.inl (by unfold Chase; omega))
  have rX : ∀ b, Reach.Obeys F (Chase L) (from_ (raw (D b)) T) := by
    intro b n c _
    have k := runs b (T+n) c.1 c.2.1 c.2.2
    unfold Law six at k; unfold from_ F
    rw [show T+((n+2:Nat):Int) = T+n+2 by omega, show T+((n+1:Nat):Int) = T+n+1 by omega]; exact k
  have r := Reach.out_of_reach F_local (chase_cone L) (rX a) (rX a') rY rY' s
    (fun n c h => by
      have h' := (seen n c).1 h
      unfold from_ raw; rw [no_trace a a' J same (T+n) c.1 c.2.1 c.2.2 (by omega) (by omega)])
    (fun n k c u => act n (fun m c hm h => k m c hm ((seen m c).2 h)) c u)
  exact fun n c h => r n c ((seen n c).2 h)
end Turn
#print axioms Turn.runs
#print axioms Turn.reads
#print axioms Turn.no_trace
#print axioms Turn.archive
#print axioms Turn.lost_for_good
