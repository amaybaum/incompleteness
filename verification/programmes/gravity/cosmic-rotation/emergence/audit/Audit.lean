/- Independent audit of the cosmic-rotation programme.  Lean 4 core only.
   Rounded cubic rule on Z^3:  X(t+2) = (R(sum of six neighbours of X(t+1)) - X(t)) mod q,  R m = floor((m+1)/3). -/
namespace Audit

abbrev Site := Int × Int × Int
def R (m : Int) : Int := (m+1)/3
def sum6 (x : Site → Int) (z : Site) : Int :=
  x (z.1+1,z.2.1,z.2.2) + x (z.1-1,z.2.1,z.2.2) + x (z.1,z.2.1+1,z.2.2) +
  x (z.1,z.2.1-1,z.2.2) + x (z.1,z.2.1,z.2.2+1) + x (z.1,z.2.1,z.2.2-1)

/-- The response of the force to any change m depends on the background only through its neighbour sum mod 3. -/
theorem colour (s m : Int) : R (s+m) - R s = R (s%3+m) - R (s%3) := by
  unfold R; omega

/-- Unwrapped solution. -/
def Lift (X : Nat → Site → Int) : Prop := ∀ n z, X (n+2) z = R (sum6 (X (n+1)) z) - X n z

/-- If every neighbour sum of a background solution B is a multiple of three, the displacement from B
    obeys the flat rule: the background has dropped out completely. -/
theorem blind {B X : Nat → Site → Int} (hB : Lift B) (hX : Lift X)
    (three : ∀ n z, 3 ∣ sum6 (B n) z) :
    Lift (fun n z => X n z - B n z) := by
  intro n z
  have a := hB n z
  have b := hX n z
  have c := three (n+1) z
  simp only [a, b]
  unfold sum6 R at *
  dsimp only at *
  omega

theorem determined {d e : Nat → Site → Int} (hd : Lift d) (he : Lift e)
    (h0 : d 0 = e 0) (h1 : d 1 = e 1) : ∀ n, d n = e n := by
  have key : ∀ n, d n = e n ∧ d (n+1) = e (n+1) := by
    intro n
    induction n with
    | zero => exact ⟨h0, h1⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      funext z
      rw [hd n z, he n z, ih.1, ih.2]
  exact fun n => (key n).1

/-- Two such backgrounds, e.g. a pattern and its mirror image, give the same displacement at every site
    and tick for the same launch.  No distance, amplitude or duration can produce a difference without a wrap. -/
theorem noRotation {B B' X X' : Nat → Site → Int} (hB : Lift B) (hB' : Lift B') (hX : Lift X) (hX' : Lift X')
    (three : ∀ n z, 3 ∣ sum6 (B n) z) (three' : ∀ n z, 3 ∣ sum6 (B' n) z)
    (launch0 : ∀ z, X 0 z - B 0 z = X' 0 z - B' 0 z) (launch1 : ∀ z, X 1 z - B 1 z = X' 1 z - B' 1 z) :
    ∀ n z, X n z - B n z = X' n z - B' n z := by
  intro n z
  have := determined (blind hB hX three) (blind hB' hX' three') (funext launch0) (funext launch1) n
  exact congrFun this z

/-- Tie to the raw modular rule: representatives in range equal the lift. -/
theorem inRange (q s old new : Int) (h : new = R s - old) (lo : 0 ≤ new) (hi : new < q) :
    (R s - old) % q = new := by
  rw [← h]; exact Int.emod_eq_of_lt lo hi

/-- Backgrounds that are NOT blind: b + s_t F with |sum6 F| ≤ 1 everywhere, s = 1,1,-1,-1, solves the rule. -/
def sgn (n : Nat) : Int := if n%4 < 2 then 1 else -1
theorem active (b : Int) (F : Site → Int) (h : ∀ z, -1 ≤ sum6 F z ∧ sum6 F z ≤ 1) :
    Lift (fun n z => b + sgn n * F z) := by
  intro n z
  have hz := h z
  have c : n%4 = 0 ∨ n%4 = 1 ∨ n%4 = 2 ∨ n%4 = 3 := by omega
  unfold sum6 at hz
  rcases c with c|c|c|c
  · have a : sgn n = 1 := by simp [sgn, c]
    have e : sgn (n+1) = 1 := by simp [sgn, show (n+1)%4 = 1 by omega]
    have g : sgn (n+2) = -1 := by simp [sgn, show (n+2)%4 = 2 by omega]
    simp only [a, e, g]; unfold sum6 R; dsimp only; omega
  · have a : sgn n = 1 := by simp [sgn, c]
    have e : sgn (n+1) = -1 := by simp [sgn, show (n+1)%4 = 2 by omega]
    have g : sgn (n+2) = -1 := by simp [sgn, show (n+2)%4 = 3 by omega]
    simp only [a, e, g]; unfold sum6 R; dsimp only; omega
  · have a : sgn n = -1 := by simp [sgn, c]
    have e : sgn (n+1) = -1 := by simp [sgn, show (n+1)%4 = 3 by omega]
    have g : sgn (n+2) = 1 := by simp [sgn, show (n+2)%4 = 0 by omega]
    simp only [a, e, g]; unfold sum6 R; dsimp only; omega
  · have a : sgn n = -1 := by simp [sgn, c]
    have e : sgn (n+1) = 1 := by simp [sgn, show (n+1)%4 = 0 by omega]
    have g : sgn (n+2) = 1 := by simp [sgn, show (n+2)%4 = 1 by omega]
    simp only [a, e, g]; unfold sum6 R; dsimp only; omega

/-- Raw modular rule on representatives 0..q-1. -/
def Raw (q : Int) (X : Nat → Site → Int) : Prop :=
  (∀ n z, 0 ≤ X n z ∧ X n z < q) ∧ ∀ n z, X (n+2) z = (R (sum6 (X (n+1)) z) - X n z) % q

/-- In a constant medium b whose cells can move by at most one level (q = 2, or q = 3 with b = 1)
    a disturbance never crosses a coordinate plane it starts behind.  Arbitrary values behind the plane. -/
theorem confined {q b : Int} {X : Nat → Site → Int} (h : Raw q X) (lo : 0 ≤ b) (hi : b < q)
    (down : b ≤ 1) (up : q-1-b ≤ 1) (c : Int)
    (s0 : ∀ z : Site, c < z.1 → X 0 z = b) (s1 : ∀ z : Site, c < z.1 → X 1 z = b) :
    ∀ n, ∀ z : Site, c < z.1 → X n z = b := by
  have key : ∀ n, (∀ z : Site, c < z.1 → X n z = b) ∧ (∀ z : Site, c < z.1 → X (n+1) z = b) := by
    intro n
    induction n with
    | zero => exact ⟨s0, s1⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      intro z hz
      have e1 := ih.2 (z.1+1,z.2.1,z.2.2) (by dsimp only; omega)
      have e2 := ih.2 (z.1,z.2.1+1,z.2.2) hz
      have e3 := ih.2 (z.1,z.2.1-1,z.2.2) hz
      have e4 := ih.2 (z.1,z.2.1,z.2.2+1) hz
      have e5 := ih.2 (z.1,z.2.1,z.2.2-1) hz
      have r := h.1 (n+1) (z.1-1,z.2.1,z.2.2)
      have t : R (sum6 (X (n+1)) z) = 2*b := by
        unfold sum6 R; rw [e1,e2,e3,e4,e5]; omega
      rw [h.2 n z, t, ih.1 z hz, show 2*b - b = b by omega]
      exact Int.emod_eq_of_lt lo hi
  exact fun n => (key n).1

/-- Two-level medium made of slabs two layers thick: rows y = 0,1 hold 0 and rows y = 2,3 hold 1, period four. -/
def slab (z : Site) : Int := if z.2.1 % 4 < 2 then 0 else 1

/-- Any disturbance placed in a set K of slabs stays in those slabs for ever, whatever it does inside.
    In particular one quiet slab isolates everything on its two sides. -/
theorem insulated {X : Nat → Site → Int} (h : Raw 2 X) (K : Int → Prop)
    (s0 : ∀ z : Site, ¬ K (z.2.1/2) → X 0 z = slab z) (s1 : ∀ z : Site, ¬ K (z.2.1/2) → X 1 z = slab z) :
    ∀ n, ∀ z : Site, ¬ K (z.2.1/2) → X n z = slab z := by
  have key : ∀ n, (∀ z : Site, ¬ K (z.2.1/2) → X n z = slab z) ∧ (∀ z : Site, ¬ K (z.2.1/2) → X (n+1) z = slab z) := by
    intro n
    induction n with
    | zero => exact ⟨s0, s1⟩
    | succ n ih =>
      refine ⟨ih.2, ?_⟩
      intro z hz
      have e1 := ih.2 (z.1+1,z.2.1,z.2.2) hz
      have e2 := ih.2 (z.1-1,z.2.1,z.2.2) hz
      have e3 := ih.2 (z.1,z.2.1,z.2.2+1) hz
      have e4 := ih.2 (z.1,z.2.1,z.2.2-1) hz
      have u := h.1 (n+1) (z.1,z.2.1+1,z.2.2)
      have d := h.1 (n+1) (z.1,z.2.1-1,z.2.2)
      have o := ih.1 z hz
      have m : z.2.1%4 = 0 ∨ z.2.1%4 = 1 ∨ z.2.1%4 = 2 ∨ z.2.1%4 = 3 := by omega
      rw [h.2 n z, o]
      unfold sum6; rw [e1,e2,e3,e4]
      unfold slab R; dsimp only
      rcases m with m|m|m|m
      · have p := ih.2 (z.1,z.2.1+1,z.2.2) (by dsimp only; rw [show (z.2.1+1)/2 = z.2.1/2 by omega]; exact hz)
        rw [p]; unfold slab; dsimp only
        rw [ite_eq_left (by omega), ite_eq_left (by omega)]; omega
      · have p := ih.2 (z.1,z.2.1-1,z.2.2) (by dsimp only; rw [show (z.2.1-1)/2 = z.2.1/2 by omega]; exact hz)
        rw [p]; unfold slab; dsimp only
        rw [ite_eq_left (by omega), ite_eq_left (by omega)]; omega
      · have p := ih.2 (z.1,z.2.1+1,z.2.2) (by dsimp only; rw [show (z.2.1+1)/2 = z.2.1/2 by omega]; exact hz)
        rw [p]; unfold slab; dsimp only
        rw [ite_eq_right (by omega), ite_eq_right (by omega)]; omega
      · have p := ih.2 (z.1,z.2.1-1,z.2.2) (by dsimp only; rw [show (z.2.1-1)/2 = z.2.1/2 by omega]; exact hz)
        rw [p]; unfold slab; dsimp only
        rw [ite_eq_right (by omega), ite_eq_right (by omega)]; omega
  exact fun n => (key n).1

/-- 48-level scanner at its port, both trains present: raw value for source index s at launch age t. -/
def sw (t : Int) : Int := if t%4 = 0 then 2 else if t%4 = 3 then 0 else 1
def scan (s t : Int) : Int := (-t - 8*s + (2*t - t%4 + 8*sw t)) % 48

/-- One step of the "polarisation" index is exactly an eight-tick delay. -/
theorem angleIsDelay (s t : Int) : scan (s+1) (t+8) = scan s t := by
  have a : sw (t+8) = sw t := by simp [sw, show (t+8)%4 = t%4 by omega]
  unfold scan; rw [a]; omega

/-- Free-running analyser with phase p; source block of 48 ticks starting at tick T. Times are shifted by 200 to stay in Nat. -/
def cs : Nat → Nat := fun k => if k = 0 then 2 else if k = 3 then 0 else 1
def click (s T p t : Nat) : Bool :=
  let v := t+p
  let f := 2*v - v%4 + 8*cs (v%4)
  (if T ≤ t ∧ t < T+48 then f + (4800 - (t-T) - 8*s) else f) % 48 < 24

/-- seven to thirteen clicks of one colour c between ticks 192 and 217 -/
def same (s s' T' p c : Nat) : Bool :=
  (List.range 13).all fun k => click s 200 p (192+2*k+c) == click s' T' p (192+2*k+c)

/-- For every analyser phase and both B sources launched at tick 200 there is ONE colour whose clicks in
    ticks 192..217 differ from those of both A sources at every launch time whose block can touch the window. -/
theorem freeRunning :
    ∀ p : Fin 24, ∀ s ∈ [1,4], ∃ c : Fin 2, ∀ s' ∈ [0,2], ∀ j : Fin 76,
      same s s' (143 + j.val) p.val c.val = false := by
  decide +kernel

/-- Centred lattice divergence of a centred lattice curl vanishes for ARBITRARY arrays:
    Gauss' law in the decoder is an identity, whatever the scalar rule did. -/
def d1 (u : Site → Int) (z : Site) := u (z.1+1,z.2.1,z.2.2) - u (z.1-1,z.2.1,z.2.2)
def d2 (u : Site → Int) (z : Site) := u (z.1,z.2.1+1,z.2.2) - u (z.1,z.2.1-1,z.2.2)
def d3 (u : Site → Int) (z : Site) := u (z.1,z.2.1,z.2.2+1) - u (z.1,z.2.1,z.2.2-1)
theorem gaussFree (a b c : Site → Int) (z : Site) :
    d1 (fun z => d2 c z - d3 b z) z + d2 (fun z => d3 a z - d1 c z) z + d3 (fun z => d1 b z - d2 a z) z = 0 := by
  simp only [d1,d2,d3]; omega

#print axioms colour
#print axioms blind
#print axioms noRotation
#print axioms inRange
#print axioms active
#print axioms confined
#print axioms insulated
#print axioms angleIsDelay
#print axioms freeRunning
#print axioms gaussFree
end Audit
