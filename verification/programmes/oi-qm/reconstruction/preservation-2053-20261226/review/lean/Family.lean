import Threshold
/- Families of possibly signed tables. The six rules below are homogeneous
   consequences of the stated joint test menu, not axioms about OI. -/
open Lean.Grind Std Join
namespace Family
variable {R : Type} [Field R]

def O [LE R] (w : Tab R) := ∀ i j, (0:R) ≤ w i j
def Q [LE R] (w : Tab R) := 3*square w ≤ 1 ∧ cube w ≤ 3*lines w

def iso (p g : R) (i j : Z) : R := if i=0 ∧ j=0 then p else g
def twirl (w : Tab R) := iso (8*w 0 0) (sigma w-w 0 0)
def X (w : Tab R) (i j : Z) := sum3 fun t => w i t * w i (j-t)
def half (w : Tab R) (i j : Z) := w i j / 2
def compareAt (w v : Tab R) (a b : Z) :=
  sigma fun i j => w i j * v (a+i) (b-j)

theorem compare_id (p g : R) (v : Tab R) (a b : Z) :
    compareAt (iso p g) v a b = g*sigma v + (p-g)*v a b := by
  have eq : ∀ i : Z, i=0 ∨ i=1 ∨ i=2 := by decide
  rcases eq a with rfl|rfl|rfl <;> rcases eq b with rfl|rfl|rfl <;>
    simp only [compareAt,iso,sigma,sum3,plus3,minus3] <;> simp <;> grind

theorem total_id (w : Tab R) : Distill.total (mk w) = sigma w := rfl

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem update (p g : R) :
    half (twirl (X (iso p g))) = iso (Trit.step (p,g)).1 (Trit.step (p,g)).2 := by
  have h : (2:R) ≠ 0 := by grind
  funext i j
  simp only [half,twirl,X,sigma,sum3,Trit.step,minus3,iso]
  split <;> simp <;> apply (AddCommGroup.sub_eq_zero_iff.mp) <;>
    have h2 := Field.mul_inv_cancel h <;> rw [Field.div_eq_mul_inv] <;> grind

/-- A cone of unnormalised preparations. Only the named outputs and
    two tests need be sound. Half of twirl(X) just removes a scale factor. -/
structure Menu (F : Tab R → Prop) : Prop where
  D (w : Tab R) : F w → F (pair w)
  T (w : Tab R) : F w → F (triple w)
  avg (w : Tab R) : F w → F (twirl w)
  again (w : Tab R) : F w → F (half (twirl (X w)))
  row (w : Tab R) : F w → 0 ≤ sum3 (w 1)
  bell (w v : Tab R) (a b : Z) : F w → F v → 0 ≤ compareAt w v a b

variable {F : Tab R → Prop}

/-- One negative witness limits every preparation, including zero-mass histories. -/
theorem cap (arch : Trit.Arch R) (menu : Menu F) {v : Tab R}
    (hv : F v) (nv : sigma v=1) {a b : Z} (neg : v a b < 0)
    {w : Tab R} (hw : F w) : 3*w 0 0 ≤ sigma w := by
  let p := 8*w 0 0
  let g := sigma w - w 0 0
  let m := -v a b
  have t : F (iso p g) := menu.avg _ hw
  have iter (n : Nat) : F (iso (Trit.it (p,g) n).1 (Trit.it (p,g) n).2) := by
    induction n with
    | zero => exact t
    | succ n ih =>
      have e := menu.again _ ih
      rw [update] at e
      exact e
  have passed : Trit.Pass m p g := by
    constructor
    · have := menu.row _ t
      simp [iso,sum3] at this
      grind
    · intro n
      have z := menu.bell _ _ a b (iter n) hv
      rw [compare_id,nv] at z
      unfold m; grind
  have final := Trit.bound arch (show 0 < m by unfold m; grind) passed
  unfold p g at final
  grind

/-- The two alternatives are not exclusive. Mixed preparations share one menu.
    No eigenvalue or matrix assumptions occur in this statement. -/
theorem classification (arch : Trit.Arch R) (menu : Menu F)
    (S : Tab R → Prop) (base : ∀ w, S w → F w) (norm : ∀ w, S w → sigma w=1) :
    (∀ w, S w → O w) ∨ (∀ w, S w → Q w) := by
  by_cases all : ∀ w, S w → O w
  · exact .inl all
  right
  obtain ⟨v,hv⟩ := Classical.not_forall.mp all
  have sv : S v := Classical.byContradiction fun h => hv fun h' => False.elim (h h')
  have bad : ¬O v := fun h => hv (fun _ => h)
  obtain ⟨a,ha⟩ := Classical.not_forall.mp bad
  obtain ⟨b,hb⟩ := Classical.not_forall.mp ha
  have nv := norm v sv
  have ng := Std.not_le.mp hb
  intro w sw
  have hw := base w sw
  have nd := cap arch menu (base v sv) nv ng (menu.D w hw)
  have nt := cap arch menu (base v sv) nv ng (menu.T w hw)
  obtain ⟨pd,_,_,td⟩ := pair_id w
  obtain ⟨pt,_,_,tt⟩ := triple_id w
  rw [total_id,norm w sw] at td
  rw [total_id] at tt
  change pair w 0 0 = _ at pd
  change triple w 0 0 = _ at pt
  unfold Q; grind
#print axioms compare_id
#print axioms update
#print axioms cap
#print axioms classification
end Family
