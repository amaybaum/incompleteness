import Copies
import OneLine
/-! The one-line code in the real world: raw rule on ℤ³, stripes, a message in column (1,1), one wrong cell of that column. -/
set_option linter.deprecated false
namespace Message3D
open Copies OneLine

/-- marks of column (1,1): cells that differ from the stripes -/
def marks (X : Nat → Int → Int → Int → Int) (t : Nat) (z : Int) : Bool := decide (X t 1 1 z ≠ bg t 1 1)

/-- `X` obeys the rule; slice 0 carries the message; slice 1 is the next slice of the message with one cell z0 wrong -/
structure Hit (n : Nat) (x : Nat → Bool) (z0 : Int) (X : Nat → Int → Int → Int → Int) : Prop where
  bin : Bin X
  rule : ∀ t a b z, RuleAt X t a b z
  off : ∀ s < 2, ∀ a b z, ¬ (a = 1 ∧ b = 1) → X s a b z = bg s a b
  s0 : ∀ z, X 0 1 1 z = fl (stream x z) (bg 0 1 1)
  s1 : ∀ z, X 1 1 1 z = fl (xor (stream x (z-1)) (decide (z = z0))) (bg 1 1 1)
  len : ∀ j, n ≤ j → x j = false
  free : ∀ j, (x j && x (j+1)) = false

theorem mark_fl (b : Bool) (t : Nat) (a c : Int) : decide (fl b (bg t a c) ≠ bg t a c) = b := by
  have := bg01 t a c
  cases b <;> simp [fl]; omega

theorem run {n x z0 X} (h : Hit n x z0 X) : Run n x z0 (marks X) := by
  let w : Nat → Int → Int → Int → Bool := fun t a b z => decide (X t a b z ≠ bg t a b)
  have eX : X = field w := by
    funext t a b z
    have p := h.bin t a b z; have q := bg01 t a b
    by_cases e : X t a b z = bg t a b
    · simp [w, field, fl, e]
    · simp only [w, field, fl, e, ne_eq, not_false_eq_true, decide_true, ite_true]; omega
  have lw : ∀ t a b z, ¬ False → LawAt w t a b z := fun t a b z _ => (law_iff ..).1 (eX ▸ h.rule t a b z)
  have z0' : ∀ s < 2, ∀ a b z, ¬ False → ¬ centre a b → w s a b z = false := fun s hs a b z _ hc => by
    have : ¬ (a = 1 ∧ b = 1) := by rintro ⟨rfl, rfl⟩; exact hc (by unfold centre; omega)
    simp [w, h.off s hs a b z this]
  refine ⟨h.len, h.free, fun z => ?_, fun z => ?_, fun t z => ?_⟩
  · simp only [marks, h.s0 z]; exact mark_fl _ _ _ _
  · simp only [marks, h.s1 z]; exact mark_fl _ _ _ _
  · exact centre_line (D := fun _ _ => False) lw z0' t 1 1 z id (by unfold centre; omega)

/-- **3-D form.** Two code words, each with one wrong cell anywhere in the column (at its own place): equal readings on the
n+1 rays at one late tick force equal words. -/
theorem message_survives {n x y z0 z0' X Y} (hx : Hit n x z0 X) (hy : Hit n y z0' Y)
    (hc : (chk x n - chk y n) % ((n:Int)+1) = 0) (t : Nat) (h2 : 2 ≤ t) (ht : z0+2+2*n ≤ t) (ht' : z0'+2+2*n ≤ t)
    (same : ∀ j ≤ n, X t 1 1 (-2*(j:Int)+t) = Y t 1 1 (-2*(j:Int)+t)) : ∀ j, x j = y j :=
  code_survives (run hx) (run hy) hc t h2 ht ht' (fun j hj => by simp only [marks, same j hj])

/-- **The background heals, the message does not.** If the flip hits or precedes some mark (a ray u ≤ z0−1 of its
sublattice carries one), the stream that is left for ever differs from the stream that was sent. -/
theorem never_restored {n x z0 X} (h : Hit n x z0 X) (j : Nat) (hj : x j = true) (hz : -2*(j:Int) ≤ z0 - 1) (hp : (z0 - 1) % 2 = 0) :
    ∃ i : Nat, j ≤ i ∧ ∀ t : Nat, 2 ≤ t → z0 + 2 + 2*i + 2 ≤ t → marks X t (-2*(i:Int)-2+t) ≠ stream x (-2*(i:Int)-2) := by
  -- take the last mark of the word
  have last : ∃ i, j ≤ i ∧ x i = true ∧ x (i+1) = false := by
    by_cases c : ∃ i, j ≤ i ∧ x i = true ∧ x (i+1) = false
    · exact c
    · have all : ∀ d, x (j+d) = true := by
        intro d
        induction d with
        | zero => exact hj
        | succ d ih =>
          cases e : x (j+d+1)
          · exact absurd ⟨j+d, by omega, ih, e⟩ c
          · rfl
      have := h.len (j+n) (by omega)
      rw [all n] at this; exact absurd this (by simp)
  obtain ⟨i, hi, xi, xn⟩ := last
  refine ⟨i, hi, fun t h2 ht => ?_⟩
  have r := run h
  have fr : ∀ u, (stream x u && stream x (u+2)) = false := by
    intro u
    by_cases c : u+2 ≤ 0 ∧ u % 2 = 0
    · have := h.free ((-(u+2)/2).toNat)
      have e : (-(u+2)/2).toNat + 1 = (-u/2).toNat := by omega
      rw [e] at this
      simp only [stream, show u ≤ 0 ∧ u % 2 = 0 by omega, show u+2 ≤ 0 ∧ (u+2) % 2 = 0 by omega, and_self, if_true]
      rw [Bool.and_comm]; exact this
    · have : ¬ (u+2 ≤ 0 ∧ (u+2) % 2 = 0) := by omega
      simp only [stream, this, if_false, Bool.and_false]
  have o := one_flip_inserts fr r.s0 r.s1 r.rule (-2*(i:Int)-2) t h2 (by omega)
  have s1 : stream x (-2*(i:Int)-2) = false := by
    simp only [stream, show (-2*(i:Int)-2) ≤ 0 ∧ (-2*(i:Int)-2) % 2 = 0 by omega, and_self, if_true]
    rw [show (-(-2*(i:Int)-2)/2).toNat = i+1 by omega]; exact xn
  have s2 : stream x (-2*(i:Int)-2+2) = true := by
    simp only [stream, show (-2*(i:Int)-2+2) ≤ 0 ∧ (-2*(i:Int)-2+2) % 2 = 0 by omega, and_self, if_true]
    rw [show (-(-2*(i:Int)-2+2)/2).toNat = i by omega]; exact xi
  rw [o, s1, after, ite_eq_right (by omega), ite_eq_right (by omega), s2]; simp

end Message3D
#print axioms Message3D.message_survives
#print axioms Message3D.never_restored
