import Exact
/-!
R2 scope test. The general Survey lemma gives two equalities.
Does either identify the measured branch mass with the output trace?
Does it transfer a physical reply law without Coverage?
-/
namespace Scope
open Joint Joined
open Exact (Qi q)
abbrev M := Model Bool Unit Unit Unit Unit Bool

def singleton : Alphabet Unit := ⟨[()],by decide,by intro a; cases a; decide⟩

/-- A certain report. For attack=false every named weight is zero
and the actual tests agree. For attack=true every named weight is one
and only p=false reverses the reply. -/
def device (attack : Bool) : M where
  reports := singleton
  replies := ⟨[true,false],by decide,by intro b; cases b <;> decide⟩
  reachable := fun _ => True
  mass := fun _ => 1
  weight := fun _ _ => if attack then 1 else 0
  action := fun _ _ => True
  terminal := fun _ _ => True
  legal := fun _ _ => True
  update := fun p _ _ => p
  posterior := fun p _ => p
  read := fun p _ z => if z = (attack && p) then 1 else 0

def survey (a : Bool) : Survey Unit Unit Unit Unit Unit Unit Qi where
  sys := singleton
  ref := singleton
  ptr := singleton
  atKey := fun _ _ => ()
  cast := q
  sysTest := fun _ => Remote.ident
  refTest := fun _ => Remote.ident
  spans := by
    intro i j
    have eq : (Remote.unit i j : Remote.Mat Unit Qi) = Remote.ident := by
      funext x y
      cases i; cases j; cases x; cases y; rfl
    rw [eq]
    exact .basic ()
  D := Remote.ident
  F := fun _ _ => if a then 1 else 0
  evolve := id
  pull := id
  motion := fun _ => rfl

def Y (a : Bool) : Remote.Mat (Unit × Unit) Qi := fun _ _ => if a then 1 else 0

variable (a : Bool)

def run : Scoring Bool Unit Unit Unit Bool
  | .stop v, p, f => total (device a).replies.items
      fun z => (device a).read p v z * f ⟨[],v,z⟩
  | .step u next, p, f => run (next ()) p (fun x => f (prepend u () x))

theorem real : Realizes (device a) (run a) where
  stop := by intros; rfl
  step := by
    intro p _ u next _ f
    rw [run]
    simp only [device, singleton, total, dif_pos (show (0 : Rat) < 1 by decide +kernel),
      Rat.one_mul, Rat.add_zero]

theorem comp : Composition (device a) where
  stop := fun _ _ _ => Iff.rfl
  step := fun _ _ _ _ => ⟨fun _ => ⟨trivial, fun _ _ => trivial⟩,fun _ => trivial⟩

theorem bal : Balance (device a) where
  input := by intros; exact (by decide +kernel : (0 : Rat) ≤ 1 ∧ (1 : Rat) ≤ 1)
  stop := by
    intro p _ v _
    constructor
    · cases a <;> cases p <;> cases v <;> decide +kernel
    · intro z
      cases a <;> cases p <;> cases v <;> cases z <;> decide +kernel
  step := by
    intro p _ u _
    cases u; cases p <;> cases a <;> exact ⟨by decide +kernel,by intro b; cases b; decide +kernel⟩

theorem closed : Closed (device a) := by
  intro p _ u _ b _
  refine ⟨trivial,rfl,?_⟩
  funext
  change (if a then (1 : Rat) else 0) = (if a then (1 : Rat) else 0) / 1
  cases a <;> decide +kernel

theorem menus : Menu (device a) :=
  fun _ _ _ => ⟨fun _ => Iff.rfl,fun _ => Iff.rfl⟩

theorem stable : Branch (device a) :=
  fun _ _ _ _ _ _ _ => ⟨rfl,rfl⟩

theorem calibrated : (survey a).Calibration (device a) (run a) true () () := by
  intro e h
  refine ⟨fun _ => (),true,trivial,?_,?_,?_⟩
  · intro hp; cases a <;> rfl
  · intro h; exact False.elim ((by decide +kernel : (1 : Rat) ≠ 0) h)
  · cases a <;> cases e <;> cases h <;> decide +kernel

theorem represented :
    (survey a).Observed (device a) ((device a).update false () ()) (Y a) := by
  intro e h
  cases a <;> cases e <;> cases h <;> decide +kernel

theorem survey_passes :
    (device a).action false () ∧
    (device a).mass ((device a).update true () ()) =
      (device a).mass ((device a).update false () ()) ∧
    Y a = Remote.cut [()] (survey a).F ((survey a).evolve (survey a).D) := by
  have frame : ∀ i j, Remote.Span (survey a).refTest (Remote.unit i j) := (survey a).spans
  exact (survey a).matched frame (closed a) (comp a) (bal a) (real a) (menus a) (stable a)
    (p:=true) (q:=false) ⟨trivial,trivial,rfl,rfl⟩ trivial (calibrated a) (represented a)

theorem deficit :
    Coverage (device false) ∧
    Remote.trace [((),())] (Y false) ≠ (survey false).cast ((device false).mass ((device false).update false () ())) :=
  ⟨fun _ _ _ _ _ _ _ => rfl,by decide +kernel⟩

theorem disagreement :
    Remote.trace [((),())] (Y true) = (survey true).cast ((device true).mass ((device true).update false () ())) ∧
    run true (finish () (fun _ => ())) true (event () true) = 1 ∧
    run true (finish () (fun _ => ())) false (event () true) = 0 :=
  by decide +kernel
end Scope
#print axioms Scope.survey_passes
#print axioms Scope.deficit
#print axioms Scope.disagreement
