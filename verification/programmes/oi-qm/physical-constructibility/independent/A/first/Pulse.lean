import Std
namespace PC.Pulse

abbrev Signal := Int → Bool
abbrev Wire := Int → Signal

/-- Negative times of a *drive* are padded with zero, independent of root p. -/
def drive (s : Signal) : Signal := fun t => if 0 ≤ t then s t else false

/-- Finite open wire. Before the horizon there is no requirement on the
    far-end update. Side branches in cancelling pairs exert zero XOR. -/
structure Path (s : Signal) (w : Wire) (L : Int) : Prop where
  root : ∀ t, 0 ≤ t → w 0 t = s t
  blank : ∀ d, 0 < d → d ≤ L → w d 0 = false ∧ w d (-1) = false
  step : ∀ d, 0 < d → d < L → ∀ t, 0 < t →
    w d t = (w (d-1) (t-1) ^^ w (d+1) (t-1) ^^ w d (t-2))

theorem travel {s : Signal} {w : Wire} {L : Int} (P : Path s w L)
    (d t : Int) (hd : 0 ≤ d) (hl : d ≤ L) (ht : -1 ≤ t) (h : t+d ≤ L)
    (h0 : d = 0 → 0 ≤ t) : w d t = drive s (t-d) := by
  suffices aux : ∀ n : Nat, ∀ i r : Int, 0 ≤ i → i ≤ L → -1 ≤ r → r+i ≤ L →
      (i = 0 → 0 ≤ r) → r ≤ n → w i r = drive s (r-i) by
    exact aux t.toNat d t hd hl ht h h0 (by omega)
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro i r hi hL hr bound base ub
    by_cases eq : i = 0
    · subst i
      simp [P.root _ (base rfl), drive, base rfl]
    have pos : 0 < i := by omega
    by_cases small : r ≤ 0
    · rw [drive, if_neg (by omega)]
      obtain z | z : r = -1 ∨ r = 0 := by omega
      · rw [z]; exact (P.blank i pos hL).2
      · rw [z]; exact (P.blank i pos hL).1
    have prev := ih (n-1) (by omega)
    rw [P.step i pos (by omega) r (by omega),
        prev (i-1) (r-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
        prev (i+1) (r-1) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
        prev i (r-2) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega),
        show r-1-(i-1) = r-i by omega, show r-1-(i+1) = r-2-i by omega,
        Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

/-- Four incident taps, repeated edges counted modulo two. -/
structure Sensor (w v : Wire) (a b : Int) (out : Signal) : Prop where
  blank : out 0 = false ∧ out (-1) = false
  step : ∀ t, 0 < t → out t =
    ((w a (t-1) ^^ w (a+2) (t-1)) ^^
     (v b (t-1) ^^ v (b+2) (t-1)) ^^ out (t-2))

theorem sample {s u : Signal} {w v : Wire} {L a b : Int} {out : Signal}
    (p : Path s w L) (q : Path u v L) (m : Sensor w v a b out)
    (t : Int) (ha : 0 < a) (hb : 0 < b)
    (hu : t+a+1 ≤ L) (hv : t+b+1 ≤ L) (ht : -1 ≤ t) :
    out t = (drive s (t-1-a) ^^ drive u (t-1-b)) := by
  suffices aux : ∀ n : Nat, ∀ r : Int, -1 ≤ r → r ≤ t → r ≤ n →
      out r = (drive s (r-1-a) ^^ drive u (r-1-b)) by
    exact aux t.toNat t ht (by omega) (by omega)
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro r hr hrt hn
    by_cases small : r ≤ 0
    · rw [drive, if_neg (by omega), drive, if_neg (by omega)]
      obtain z | z : r = -1 ∨ r = 0 := by omega
      · rw [z]; exact m.blank.2
      · rw [z]; exact m.blank.1
    rw [m.step r (by omega),
        travel p a (r-1) (by omega) (by omega) (by omega) (by omega) (by omega),
        travel p (a+2) (r-1) (by omega) (by omega) (by omega) (by omega) (by omega),
        travel q b (r-1) (by omega) (by omega) (by omega) (by omega) (by omega),
        travel q (b+2) (r-1) (by omega) (by omega) (by omega) (by omega) (by omega),
        ih (n-1) (by omega) (r-2) (by omega) (by omega) (by omega),
        show r-2-1-a = r-1-(a+2) by omega, show r-2-1-b = r-1-(b+2) by omega]
    exact (by decide : ∀ i j k l : Bool,
      ((i ^^ j) ^^ (k ^^ l) ^^ (j ^^ l)) = (i ^^ k)) _ _ _ _

/-- The two physical signals delivered at the common cut. No input labels
    occur here. OE.Native.one_more_sample identifies these two parities. -/
theorem both {s9 s8 : Signal} {w9 w8 : Wire} {x y : Signal}
    (p : Path s9 w9 31) (q : Path s8 w8 31)
    (m : Sensor w9 w9 10 4 x) (n : Sensor w9 w8 9 10 y) :
    x 14 = (s9 3 ^^ s9 9) ∧ y 14 = (s9 4 ^^ s8 3) := by
  constructor
  · exact sample p p m 14 (by decide) (by decide) (by decide) (by decide) (by decide)
  · exact sample p q n 14 (by decide) (by decide) (by decide) (by decide) (by decide)

/-- Using the readings at a new vertex after transmitting both. -/
theorem use {x y : Signal} {wx wy : Wire} {result : Signal}
    (p : Path x wx 31) (q : Path y wy 31) (m : Sensor wx wy 1 1 result) :
    result 16 = (x 14 ^^ y 14) :=
  sample p q m 16 (by decide) (by decide) (by decide) (by decide) (by decide)

#print axioms travel
#print axioms sample
#print axioms both
#print axioms use
end PC.Pulse
