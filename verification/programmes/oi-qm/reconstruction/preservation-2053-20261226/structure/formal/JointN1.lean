import Joint
import N1

/-!
# Adaptive histories and the sector lift

A machine has a mode and a private state. Every clock tick emits one
typed output, which can include silence, failure, timing, location and
notes. Memory can hold an entire past. Giving the transition a whole
same-colour frame at each tick is an upper bound. No physical reader
with that access is assumed. N1 supplies all actual environment frames.
-/
namespace JointN1
open Joint

variable {F G : Nat → Type} {M N S D X Y A B Z : Type}

structure Machine (F : Nat → Type) (M S X : Type) where
  init : M → S
  step : (t : Nat) → S → F t → S × X

/-- Retain the final memory and all outputs, newest first. -/
def run (P : Machine F M S X) (m : M) (f : (t : Nat) → F t) : Nat → S × List X
  | 0 => (P.init m, [])
  | t + 1 =>
    let old := run P m f t
    let new := P.step t old.1 (f t)
    (new.1, new.2 :: old.2)

theorem run_length (P : Machine F M S X) (m : M) (f : (t : Nat) → F t) (t : Nat) :
    (run P m f t).2.length = t := by
  induction t with
  | zero => rfl
  | succ t ih => simp [run, ih]

def parallel (P : Machine F M S X) (Q : Machine G N D Y) :
    Machine (fun t => F t × G t) (M × N) (S × D) (X × Y) where
  init p := (P.init p.1, Q.init p.2)
  step t s z :=
    let l := P.step t s.1 z.1
    let r := Q.step t s.2 z.2
    ((l.1,r.1), (l.2,r.2))

def merge (l : S × List X) (r : D × List Y) : (S × D) × List (X × Y) :=
  ((l.1,r.1), l.2.zip r.2)

/-- Induction includes adaptive decisions made from each local state.
Both lists have length t, so no paired tick is lost. -/
theorem run_parallel (P : Machine F M S X) (Q : Machine G N D Y)
    (m : M) (n : N) (f : (t : Nat) → F t) (g : (t : Nat) → G t) (t : Nat) :
    run (parallel P Q) (m,n) (fun k => (f k,g k)) t =
      merge (run P m f t) (run Q n g t) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [run, ih]; rfl

abbrev Frame (c : Bool) (t : Nat) := {p : N1.Site // N1.colour t p = c} → Bool

def leg {c : Bool} (P : Machine (Frame c) M S X) (m : M) (a : N1.Start) (t : Nat) :=
  run P m (N1.view c a) t

def both (P : Machine (Frame true) M S X) (Q : Machine (Frame false) N D Y)
    (m : M) (n : N) (a : N1.Start) (t : Nat) :=
  run (parallel P Q) (m,n) (fun k => (N1.view true a k, N1.view false a k)) t

/-- A splice compares alternative starts. It is never an in-run write. -/
theorem factor (P : Machine (Frame true) M S X) (Q : Machine (Frame false) N D Y)
    (m : M) (n : N) (a b : N1.Start) (t : Nat) :
    both P Q m n (N1.splice a b) t = merge (leg P m a t) (leg Q n b t) := by
  unfold both leg
  simp only [N1.sector_view_splice, Bool.false_eq_true, ↓reduceIte]
  exact run_parallel _ _ _ _ _ _ _

/-- Modes may vary with the respective histories. The premise checks the
local menu against the whole projected trace used in the joint task.
No premise about statistical independence of initial starts is needed
for this fixed-companion reduction. -/
theorem adaptive_sections (P : Machine (Frame true) M S X) (Q : Machine (Frame false) N D Y)
    (a : A → N1.Start) (b : B → N1.Start) (m : A → M) (n : B → N)
    (t : Nat) (q : (S × D) × List (X × Y) → Z) (L : Menu A)
    (cover : Determines L (fun x => leg P (m x) (a x) t)) :
    Sections L (fun p : A × B =>
      q (both P Q (m p.1) (n p.2) (N1.splice (a p.1) (b p.2)) t)) := by
  simp only [factor]
  exact sections_of_leg cover (fun y => leg Q (n y) (b y) t) (fun l r => q (merge l r))

/-- Even the two starting modes can be extracted from the actual spliced
history, one from each colour at the first slot (physical tick −1). The
same menu condition still has to be verified for that locally chosen mode. -/
theorem initial_mode_sections (P : Machine (Frame true) M S X) (Q : Machine (Frame false) N D Y)
    (a : A → N1.Start) (b : B → N1.Start) (m : Frame true 0 → M) (n : Frame false 0 → N)
    (t : Nat) (q : (S × D) × List (X × Y) → Z) (L : Menu A)
    (cover : Determines L (fun x => leg P (m (N1.view true (a x) 0)) (a x) t)) :
    Sections L (fun p : A × B =>
      let start := N1.splice (a p.1) (b p.2)
      q (both P Q (m (N1.view true start 0)) (n (N1.view false start 0)) start t)) := by
  simpa only [N1.sector_view_splice, Bool.false_eq_true, ↓reduceIte] using
    adaptive_sections P Q a b (fun x => m (N1.view true (a x) 0))
      (fun y => n (N1.view false (b y) 0)) t q L cover

end JointN1
