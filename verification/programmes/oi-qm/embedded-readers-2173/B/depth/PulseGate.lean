import Std

/-!
A two-step action for the rounded lattice. Integers i,j,w name sites in
the lift. The local proof needs no periodicity assumption. The drives
away from the named positions are incorporated in x (at the contact)
and d (at the write). Older preparation is a separate finite check.
-/
namespace PulseGate

inductive Query where
  | y | parity | x
  deriving DecidableEq

abbrev Field := Int → Int → Int → Int

def zero : Field := fun _ _ _ => 0

def cross (x : Field) (i j w : Int) :=
  x (i-1) j w + x (i+1) j w + x i (j-1) w + x i (j+1) w

def step (a x d : Field) : Field := fun i j w =>
  ((1 + cross x i j w + x i j (w+1) + x i j (w-1)) / 3
    - a i j w + d i j w) % 8

def set (w v : Int) (x : Field) : Field := fun i j k =>
  if i=1 ∧ j=3 ∧ k=w then v else x i j k

def incoming (four : Bool) : Int := if four then 4 else 3

def hit (four : Bool) (x : Field) :=
  set (-3) ((incoming four + 4) % 8) x

def charge : Query → Int
  | .x => 3
  | _ => 4

def stores (four : Bool) (m : Int) : Prop :=
  if four then m=6 ∨ m=7 else m=0 ∨ m=1

def answer (q : Query) (four : Bool) : Prop :=
  four = decide (q = .y)

def context (a x : Field) (w : Int) : Int :=
  (1 + cross x 1 3 w + x 1 3 (w+1) - 3 * a 1 3 w) % 24

def storeOK (q : Query) (c : Int) : Prop :=
  18 ≤ c + 3 * charge q ∧ c + 3 * charge q ≤ 22

def actOK (q : Query) (h : Int) : Prop :=
  if q = .y then 18 ≤ h ∧ h ≤ 22 else 6 ≤ h ∧ h ≤ 10

def atStore (q : Query) (c : Int) (four : Bool) :=
  ((c + (incoming four + 4) % 8) / 3 + charge q) % 8

def atAction (h m : Int) := ((h+m)/3)%8

theorem store_sufficient (q : Query) (c : Int) (hc : storeOK q c) (four : Bool) :
    stores four (atStore q c four) := by
  cases q <;> cases four <;>
    simp [storeOK, atStore, stores, incoming, charge] at * <;> omega

theorem store_necessary (q : Query) (c : Int) (hl : 0 ≤ c) (hu : c < 24)
    (ok : ∀ four, stores four (atStore q c four)) : storeOK q c := by
  have lo := ok false
  have hi := ok true
  cases q <;> simp [storeOK, atStore, stores, incoming, charge] at lo hi ⊢ <;> omega

theorem action_sufficient (q : Query) (h : Int) (hh : actOK q h)
    (four : Bool) (m : Int) (hm : stores four m) :
    (atAction h m < 4 ↔ answer q four) := by
  cases q <;> cases four <;>
    simp [actOK, atAction, stores, answer] at * <;> omega

theorem action_necessary (q : Query) (h : Int) (hl : 0 ≤ h) (hu : h < 24)
    (ok : ∀ four m, stores four m → (atAction h m < 4 ↔ answer q four)) :
    actOK q h := by
  have a := ok false 0 (by simp [stores])
  have b := ok false 1 (by simp [stores])
  have c := ok true 6 (by simp [stores])
  have e := ok true 7 (by simp [stores])
  cases q <;> simp [actOK, atAction, answer] at a b c e ⊢ <;> omega

theorem scalar (a x d : Field) (w : Int) :
    step a x d 1 3 w =
      ((context a x w + x 1 3 (w-1))/3 + d 1 3 w) % 8 := by
  unfold step context
  omega

def written (a x d : Field) (four : Bool) := step a (hit four x) d

def C (a x : Field) := context a x (-2)

def H (a x d : Field) := context x (written a x d false) (-1)

theorem acquire (a x d : Field) (q : Query) (four : Bool)
    (drive : d 1 3 (-2) = charge q) :
    written a x d four 1 3 (-2) = atStore q (C a x) four := by
  unfold written
  rw [scalar, drive]
  rfl

/-- The other five parents at L and its old value are independent of
the original substitution. Replacing K on both slices and N on the
newer slice after the write cannot affect them. -/
theorem bypass (a x d : Field) (four : Bool) (u v m : Int) :
    context (set (-3) u (hit four x))
      (set (-2) m (set (-3) v (written a x d four))) (-1) = H a x d := by
  rfl

theorem exchange (a x d : Field) (q : Query) (four alt : Bool) (u v m : Int)
    (hc : actOK q (H a x d)) (hm : stores alt m) :
    step (set (-3) u (hit four x))
      (set (-2) m (set (-3) v (written a x d four))) zero 1 3 (-1) < 4 ↔
      answer q alt := by
  rw [scalar, bypass]
  simp only [zero, Int.add_zero]
  exact action_sufficient _ _ hc _ _ hm

theorem natural (a x d : Field) (q : Query) (four : Bool)
    (drive : d 1 3 (-2) = charge q) (hw : storeOK q (C a x))
    (hc : actOK q (H a x d)) :
    stores four (written a x d four 1 3 (-2)) ∧
    (step (hit four x) (written a x d four) zero 1 3 (-1) < 4 ↔ answer q four) := by
  have hm : stores four (written a x d four 1 3 (-2)) := by
    rw [acquire a x d q four drive]
    exact store_sufficient _ _ hw _
  refine ⟨hm, ?_⟩
  rw [scalar]
  simp only [zero, Int.add_zero]
  exact action_sufficient _ _ hc _ _ hm

/-- If the contact is left on its initial 3,4 levels then no choice
of common surrounding operands gives this particular 0,1 vs 6,7 code
in one step. This does not exclude a different alphabet. -/
theorem translate_needed (h : Int)
    (u : stores false (atAction h 3)) (v : stores true (atAction h 4)) :
    False := by
  simp [stores, atAction] at u v
  omega

/-- The old digit of the remote source, invisible in the common
current slice, controls the launch marker. -/
theorem marker (a x : Field)
    (hx : cross x 0 0 (-15) + x 0 0 (-14) + x 0 0 (-16) = 18) :
    step a x zero 0 0 (-15) = (6 - a 0 0 (-15)) % 8 := by
  unfold step zero
  rw [show (-15:Int)+1 = -14 by decide, show (-15:Int)-1 = -16 by decide]
  omega

end PulseGate
#print axioms PulseGate.store_sufficient
#print axioms PulseGate.store_necessary
#print axioms PulseGate.action_sufficient
#print axioms PulseGate.action_necessary
#print axioms PulseGate.scalar
#print axioms PulseGate.acquire
#print axioms PulseGate.bypass
#print axioms PulseGate.exchange
#print axioms PulseGate.natural
#print axioms PulseGate.translate_needed
#print axioms PulseGate.marker
