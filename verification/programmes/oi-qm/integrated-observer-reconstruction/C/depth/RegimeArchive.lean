import Std

/-! A dimension certificate for any number of archived bit pairs.
The lower bound takes a nonnegative operator measurement only through a
scalar dominance budget. Its connection to trace and to the physical records
is a separate proof in the accompanying report. -/
namespace RegimeArchive

open Lean Grind Std

inductive Tape : Nat → Type where
  | nil : Tape 0
  | cons {n : Nat} : Bool → Bool → Tape n → Tape (n+1)
  deriving DecidableEq

inductive Mask : Nat → Type where
  | nil : Mask 0
  | cons {n : Nat} : Bool → Mask n → Mask (n+1)
  deriving DecidableEq

/-- Apply one common flip to the two entries of each pair. -/
def applyMask : {n : Nat} → Mask n → Tape n → Tape n
  | 0, .nil, .nil => .nil
  | _+1, .cons a m, .cons x y t => .cons (xor x a) (xor y a) (applyMask m t)

def parity : {n : Nat} → Tape n → Mask n
  | 0, .nil => .nil
  | _+1, .cons x y t => .cons (xor x y) (parity t)

def difference : {n : Nat} → Tape n → Tape n → Mask n
  | 0, .nil, .nil => .nil
  | _+1, .cons x _ t, .cons u _ z => .cons (xor x u) (difference t z)

theorem recover {n : Nat} (x : Tape n) (k : Mask n) :
    difference x (applyMask k x) = k := by
  induction n with
  | zero => cases x; cases k; rfl
  | succ n ih =>
    cases x with
    | cons x y t =>
      cases k with
      | cons a m =>
        cases x <;> cases a <;> simp [applyMask,difference,ih]

theorem orbit {n : Nat} (x y : Tape n) :
    parity x = parity y ↔ applyMask (difference x y) x = y := by
  induction n with
  | zero => cases x; cases y; simp [parity,difference,applyMask]
  | succ n ih =>
    cases x with
    | cons a b t =>
      cases y with
      | cons c d v =>
        cases a <;> cases b <;> cases c <;> cases d <;>
          simp [parity,difference,applyMask,ih]

variable {R : Type} [CommRing R]

def tapes : (n : Nat) → (Tape n → R) → R
  | 0, f => f .nil
  | n+1, f => tapes n (fun t => f (.cons false false t)) +
    tapes n (fun t => f (.cons false true t)) +
    tapes n (fun t => f (.cons true false t)) +
    tapes n (fun t => f (.cons true true t))

def masks : (n : Nat) → (Mask n → R) → R
  | 0, f => f .nil
  | n+1, f => masks n (fun m => f (.cons false m)) + masks n (fun m => f (.cons true m))

theorem tape_count (n : Nat) (c : R) : tapes n (fun _ => c) = 4^n*c := by
  induction n with
  | zero => simp only [tapes]; grind
  | succ n h => simp only [tapes,h,Lean.Grind.Semiring.pow_succ]; grind

theorem mask_count (n : Nat) (c : R) : masks n (fun _ => c) = 2^n*c := by
  induction n with
  | zero => simp only [masks]; grind
  | succ n h => simp only [masks,h,Lean.Grind.Semiring.pow_succ]; grind

theorem tape_sub (n : Nat) (f g : Tape n → R) :
    tapes n (fun x => f x-g x) = tapes n f - tapes n g := by
  induction n with
  | zero => rfl
  | succ n h => simp only [tapes,h]; grind

theorem mask_times (n : Nat) (c : R) (f : Mask n → R) :
    masks n (fun m => c*f m) = c*masks n f := by
  induction n with
  | zero => rfl
  | succ n h => simp only [masks,h]; grind

theorem tape_add (n : Nat) (f g : Tape n → R) :
    tapes n (fun x => f x+g x) = tapes n f + tapes n g := by
  induction n with
  | zero => rfl
  | succ n h => simp only [tapes,h]; grind

theorem swap_sums (n k : Nat) (f : Tape n → Mask k → R) :
    tapes n (fun x => masks k (fun m => f x m)) =
    masks k (fun m => tapes n (fun x => f x m)) := by
  induction k with
  | zero => rfl
  | succ k h => simp only [masks,tape_add,h]

theorem permute (n : Nat) (m : Mask n) (f : Tape n → R) :
    tapes n (fun x => f (applyMask m x)) = tapes n f := by
  induction n with
  | zero => cases m; rfl
  | succ n h =>
    cases m with
    | cons a u =>
      cases a <;> simp only [tapes,applyMask] <;>
        rw [h u (fun t => f (.cons _ _ t)),h u (fun t => f (.cons _ _ t)),
            h u (fun t => f (.cons _ _ t)),h u (fun t => f (.cons _ _ t))] <;>
        simp <;> grind
end RegimeArchive

namespace RegimeArchive
open Lean Grind Std
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

theorem tapes_mono (n : Nat) (f g : Tape n → R) (h : ∀ x, f x ≤ g x) :
    tapes n f ≤ tapes n g := by
  induction n with
  | zero => exact h .nil
  | succ n ih =>
    have a := ih _ _ (fun t => h (.cons false false t))
    have b := ih _ _ (fun t => h (.cons false true t))
    have c := ih _ _ (fun t => h (.cons true false t))
    have d := ih _ _ (fun t => h (.cons true true t))
    simp only [tapes]
    grind

theorem masks_mono (n : Nat) (f g : Mask n → R) (h : ∀ x, f x ≤ g x) :
    masks n f ≤ masks n g := by
  induction n with
  | zero => exact h .nil
  | succ n ih =>
    have a := ih _ _ (fun m => h (.cons false m))
    have b := ih _ _ (fun m => h (.cons true m))
    simp only [masks]
    grind

omit [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] [LE R] in
theorem normalize (n : Nat) (u : R) (hu : 2^n*u=1) :
    4^n*u=2^n := by
  have e : (4:R)^n=(2:R)^n*2^n := by
    clear hu
    induction n with
    | zero => grind
    | succ n ih => rw [Lean.Grind.Semiring.pow_succ, Lean.Grind.Semiring.pow_succ, ih]; grind
  rw [e,Lean.Grind.Semiring.mul_assoc,hu]
  grind

variable [DecidableLE R]

def excess {n : Nat} (w : Mask n → R) (u : R) :=
  masks n (fun m => if w m ≤ u then 0 else w m-u)

/-- Test whether the observed archive is a common flip of the labelled tape
by a mask more likely than under uniform sampling. Sum the discrepancy of
event probabilities over all labels, without dividing by their count. -/
def discrepancy {n : Nat} (w : Mask n → R) (u : R) (Q : Tape n → Tape n → R) :=
  tapes n (fun x => masks n (fun m =>
    if w m ≤ u then 0 else w m - Q x (applyMask m x)))

/-- A cap of total mass at most 2^n on all rows of the archive channel
forces the claimed discrepancy on the concrete event. -/
theorem archive_lower {n : Nat} (w : Mask n → R) (u : R) (hu : 2^n*u=1)
    (Q : Tape n → Tape n → R) (cap : Tape n → R)
    (pointwise : ∀ x y, Q x y ≤ cap y)
    (budget : tapes n cap ≤ 2^n) :
    4^n * excess w u ≤ discrepancy w u Q := by
  unfold excess discrepancy
  rw [← mask_times,swap_sums]
  apply masks_mono
  intro m
  by_cases hl : w m ≤ u
  · simp only [hl,if_true,tape_count]; grind
  · simp only [hl,if_false]
    rw [tape_sub,tape_count]
    have aux := tapes_mono n (fun x => Q x (applyMask m x))
      (fun x => cap (applyMask m x)) (fun x => pointwise _ _)
    rw [permute] at aux
    have eq := normalize n u hu
    grind

/-- On a fixed label, an arbitrary continuation accepting with probability g m
after the corresponding mask has signed advantage bounded by the same excess
over a uniform mask. The complementary event handles the other sign. -/
theorem uniform_upper {n : Nat} (w : Mask n → R) (u : R)
    (g : Mask n → R) (hg : ∀ m, 0 ≤ g m ∧ g m ≤ 1) :
    masks n (fun m => (w m-u)*g m) ≤ excess w u := by
  unfold excess
  apply masks_mono
  intro m
  obtain ⟨a,b⟩ := hg m
  split
  · have h := OrderedRing.mul_nonneg (show 0 ≤ u-w m by grind) a
    have e : (u-w m)*g m = -((w m-u)*g m) := by grind
    grind
  · have h := OrderedRing.mul_le_mul_of_nonneg_left b (show 0 ≤ w m-u by grind)
    grind

#print axioms recover
#print axioms orbit
#print axioms permute
#print axioms archive_lower
#print axioms uniform_upper
end RegimeArchive

namespace RegimeArchive
open Lean Grind Std
variable {R : Type} [CommRing R]

def simulator {n : Nat} (u : R) (x y : Tape n) :=
  if parity x = parity y then u else 0

theorem on_orbit {n : Nat} (u : R) (x : Tape n) (m : Mask n) :
    simulator u x (applyMask m x) = u := by
  have e := (orbit x (applyMask m x)).mpr (by rw [recover])
  simp only [simulator,e,if_true]

theorem simulator_mass {n : Nat} (u : R) (x : Tape n) :
    tapes n (simulator u x) = 2^n*u := by
  unfold simulator
  induction n with
  | zero =>
    cases x
    simp only [tapes,parity,if_true]
    grind
  | succ n ih =>
    cases x with
    | cons a b t =>
      cases a <;> cases b <;>
        simp [tapes,parity,tape_count,ih,Lean.Grind.Semiring.pow_succ] <;> grind

variable [LE R] [DecidableLE R]

theorem simulator_attains {n : Nat} (u : R) (w : Mask n → R) :
    discrepancy w u (simulator u) = 4^n * excess w u := by
  simp only [discrepancy, on_orbit, tape_count, excess]

#print axioms simulator_mass
#print axioms simulator_attains
end RegimeArchive

/-! One-site readout of the pulse solution in A. The theorem assumes that
the row follows the specified solution, and does not prove its injection
or the non-interference of an additional physical reader. -/
namespace RegimeArchive.Detector

def shape (r : Int) : Int :=
  if r=0 then 1 else if r=2 then -2 else if r=4 then 2 else if r=6 then -1 else 0

def payload (d : Bool) (a t : Int) : Int :=
  let phase := if d then 5 else 3
  let polarity : Int := if d then -1 else 1
  let timeSign : Int := if t%2=0 then -1 else 1
  polarity*timeSign*shape (3*(6-a)-t+phase-2)

def launch (x y : Bool) (t : Int) := payload x (-3) t + payload y 3 t

def older : List (Bool × Bool) → Int → Int
  | [],_ => 0
  | (x,y)::tail,t => launch x y t + older tail (t+48)

theorem gone (t : Int) (x y : Bool) (ht : 52 ≤ t) :
    launch x y t = 0 := by
  have away : ∀ r : Int, r < 0 → shape r = 0 := by
    intro r hr
    simp only [shape]
    repeat' split
    all_goals omega
  have each : ∀ (d : Bool) (a : Int), -3 ≤ a → payload d a t = 0 := by
    intro d a h
    cases d <;> simp only [payload,if_true,Bool.false_eq_true,if_false]
    all_goals rw [away _ (by omega),Int.mul_zero]
  rw [launch,each x _ (by decide),each y _ (by decide)]
  rfl

theorem earlier_zero (history : List (Bool × Bool)) (t : Int) (ht : 52 ≤ t) :
    older history t = 0 := by
  induction history generalizing t with
  | nil => rfl
  | cons z tail ih =>
    cases z with
    | mk x y =>
      rw [older,gone t x y ht,ih _ (by omega)]
      rfl

def read (history : List (Bool × Bool)) (x y : Bool) (t : Int) :=
  3 + launch x y t + older history (t+48)

theorem fixed_detector (history : List (Bool × Bool)) (x y : Bool) :
    read history x y 4 = (if y then 3 else 4) ∧
    read history x y 22 = (if x then 3 else 4) := by
  unfold read
  rw [earlier_zero _ (4+48) (by decide), earlier_zero _ (22+48) (by decide)]
  cases x <;> cases y <;> decide +kernel

#print axioms fixed_detector
end RegimeArchive.Detector
