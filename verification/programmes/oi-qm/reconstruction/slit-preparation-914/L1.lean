import Std

/-!
A sharp cancellation criterion and a bound on the axial front.
Field, six, center, g and the two slots are scoped copies of the
cubic rule in #1939 L2. The arguments below allow arbitrary backgrounds.
-/
namespace SlitFront

abbrev Field := Int → Int → Int → Int

def center (s : Int) := (s + 32768) % 65536 - 32768
def g (s : Int) := (s + 1) / 3

def six (u : Field) (x y z : Int) : Int :=
  u (x+1) y z + u (x-1) y z + u x (y+1) z + u x (y-1) z +
  u x y (z+1) + u x y (z-1)

structure State where
  old : Field
  cur : Field

def out (a l : Int) := center (g a - l)
def step (p : State) : State :=
  ⟨p.cur, fun x y z => out (six p.cur x y z) (p.old x y z)⟩

def signed (v : Int) := -32768 ≤ v ∧ v ≤ 32767
def feasible (d : Int) := -65535 ≤ d ∧ d ≤ 65535
def digit (a : Int) := (a+1) % 3
def shift (a d : Int) := (digit a+d) / 3
def delta (a l d : Int) := out (a+d) l - out a l

theorem signed_out (a l : Int) : signed (out a l) := by
  unfold signed out center
  omega

theorem range_delta (a l d : Int) : feasible (delta a l d) := by
  have hm := signed_out a l
  have hn := signed_out (a+d) l
  unfold signed at hm hn
  unfold feasible delta
  omega

theorem delta_formula (a l d : Int) :
    delta a l d = center (out a l + shift a d) - out a l := by
  have h : g (a+d) = g a + shift a d := by
    unfold g shift digit
    omega
  unfold delta out
  rw [h]
  unfold center
  omega

theorem small_shift (a : Int) {d : Int} (hd : feasible d) :
    -21845 ≤ shift a d ∧ shift a d ≤ 21845 := by
  unfold feasible at hd
  unfold shift digit
  omega

theorem small_delta {d : Int} (a l : Int) (hd : feasible d)
    (h : -2 ≤ delta a l d ∧ delta a l d ≤ 2) : delta a l d = shift a d := by
  have hs := small_shift a hd
  rw [delta_formula] at h ⊢
  unfold center at h ⊢
  omega

theorem cancels (a l : Int) {d : Int} (hd : feasible d) :
    delta a l d = 0 ↔ 0 ≤ digit a + d ∧ digit a + d ≤ 2 := by
  constructor
  · intro hz
    have h := small_delta a l hd (by omega)
    unfold shift at h
    omega
  · intro h
    have hz : shift a d = 0 := by unfold shift; omega
    have hm := signed_out a l
    rw [delta_formula, hz]
    unfold signed at hm
    unfold center
    omega

/-- The second sum b already includes the actual first output out a l.
Only the intermediate signed lift needs testing. -/
theorem two_rounds (a l b p : Int) {d : Int} (hd : feasible d) :
    delta b p (delta a l d) = 0 ↔
      signed (out a l + shift a d) ∧
      0 ≤ d + digit a + 3 * digit b ∧ d + digit a + 3 * digit b ≤ 8 := by
  rw [cancels b p (range_delta a l d)]
  constructor
  · intro h
    have hb : 0 ≤ digit b ∧ digit b ≤ 2 := by unfold digit; omega
    have he := small_delta a l hd (by omega)
    have hn := signed_out (a+d) l
    unfold signed at hn ⊢
    unfold delta at he
    unfold shift at he ⊢
    unfold delta at h
    omega
  · rintro ⟨hs,h⟩
    have he : center (out a l + shift a d) = out a l + shift a d := by
      unfold signed at hs
      unfold center
      omega
    rw [delta_formula, he]
    unfold shift
    omega

/-- Integer size in the signed input and output representatives. -/
theorem attenuation (a l : Int) {d : Int} (hd : feasible d) :
    d.natAbs ≤ 3 * (delta a l d).natAbs + 2 := by
  have hs := small_shift a hd
  have hm := signed_out a l
  unfold signed at hm
  rw [delta_formula]
  have bound : (shift a d).natAbs ≤ (center (out a l + shift a d) - out a l).natAbs := by
    unfold center
    omega
  have h : d.natAbs ≤ 3 * (shift a d).natAbs + 2 := by
    unfold shift digit
    omega
  omega

/-- Both slices agree strictly above a plane. No restriction is needed
on the other columns in the plane or on either slice below it. -/
def Above (u v : State) (k : Int) :=
  ∀ x y z, k < z → v.cur x y z = u.cur x y z ∧ v.old x y z = u.old x y z

def jump (u v : State) (x y k : Int) := v.cur x y k - u.cur x y k

variable {u v : State} {k : Int}

theorem later (h : Above u v k) : Above (step u) (step v) (k+1) := by
  intro x y z hz
  obtain ⟨hc,ho⟩ := h x y z (by omega)
  refine ⟨?_,hc⟩
  simp only [step, six, ho, (h (x+1) y z (by omega)).1,
    (h (x-1) y z (by omega)).1, (h x (y+1) z (by omega)).1, (h x (y-1) z (by omega)).1,
    (h x y (z+1) (by omega)).1, (h x y (z-1) (by omega)).1]

theorem leading (h : Above u v k) (x y : Int) :
    jump (step u) (step v) x y (k+1) =
      delta (six u.cur x y (k+1)) (u.old x y (k+1)) (jump u v x y k) := by
  have he : six v.cur x y (k+1) = six u.cur x y (k+1) + jump u v x y k := by
    simp only [six, jump, (h (x+1) y (k+1) (by omega)).1, (h (x-1) y (k+1) (by omega)).1,
      (h x (y+1) (k+1) (by omega)).1, (h x (y-1) (k+1) (by omega)).1,
      (h x y (k+1+1) (by omega)).1, show k+1-1 = k by omega]
    omega
  change out (six v.cur x y (k+1)) (v.old x y (k+1)) - _ = _
  rw [he, (h x y (k+1) (by omega)).2]
  rfl

theorem exit_iff (h : Above u v k) (x y : Int) (hd : feasible (jump u v x y k)) :
    let a := six u.cur x y (k+1)
    let b := six (step u).cur x y (k+1+1)
    let d := jump u v x y k
    let m := (step u).cur x y (k+1)
    jump (step (step u)) (step (step v)) x y (k+1+1) = 0 ↔
      signed (m + shift a d) ∧
      0 ≤ d + digit a + 3 * digit b ∧ d + digit a + 3 * digit b ≤ 8 := by
  dsimp only
  rw [leading (later h), leading h]
  exact two_rounds _ _ _ _ hd

/-- A three-contact leakage bound on the actual cubic field. The second
and third sums may have completely different residues from the first. -/
theorem passage (h : Above u v k) (x y : Int) (hd : feasible (jump u v x y k)) :
    (jump u v x y k).natAbs ≤
        9 * (jump (step (step u)) (step (step v)) x y (k+1+1)).natAbs + 8 ∧
    (jump u v x y k).natAbs ≤
        27 * (jump (step (step (step u))) (step (step (step v))) x y (k+1+1+1)).natAbs + 26 := by
  rw [leading (later (later h)), leading (later h), leading h]
  have h1 := attenuation (six u.cur x y (k+1)) (u.old x y (k+1)) hd
  have r1 := range_delta (six u.cur x y (k+1)) (u.old x y (k+1)) (jump u v x y k)
  have h2 := attenuation (six (step u).cur x y (k+1+1)) ((step u).old x y (k+1+1)) r1
  have r2 := range_delta (six (step u).cur x y (k+1+1)) ((step u).old x y (k+1+1))
    (delta (six u.cur x y (k+1)) (u.old x y (k+1)) (jump u v x y k))
  have h3 := attenuation (six (step (step u)).cur x y (k+1+1+1))
    ((step (step u)).old x y (k+1+1+1)) r2
  omega

#print axioms signed_out
#print axioms range_delta
#print axioms delta_formula
#print axioms small_shift
#print axioms small_delta
#print axioms cancels
#print axioms two_rounds
#print axioms attenuation
#print axioms later
#print axioms leading
#print axioms exit_iff
#print axioms passage

end SlitFront
