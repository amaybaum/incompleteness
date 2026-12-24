import Fringe

/-!
# Two outlets, internal ratios and the winner law

The plus and minus outlets use parameters d and -d, respectively.
A common gain preserves each occupied outlet's internal A fraction.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section
variable {K : Type} [Field K]

def arm (d : K) := (1+d)/2
def share (p d : K) := p*arm d + (1-p)*arm (-d)

variable [LE K] [LT K]

def fraction (p d : K) :=
  if 0 < share p d then p*arm d / share p d else 0

structure Legal (p d h : K) : Prop where
  p0 : 0 ≤ p
  p1 : p ≤ 1
  d0 : 0 ≤ d
  d1 : d ≤ 1
  h0 : 0 ≤ h
  h1 : h ≤ 1
  noPlus : share p d = 0 → h = 0
  noMinus : share p (-d) = 0 → h = 1

def mean (p d h : K) := h*fraction p d + (1-h)*fraction p (-d)

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem total (p d : K) : share p d + share p (-d) = 1 := by
  unfold share arm
  grind

theorem ratio {p d : K} (p0 : 0 ≤ p) (p1 : p ≤ 1) (dm : -1 ≤ d) (dp : d ≤ 1) :
    0 ≤ share p d ∧ 0 ≤ fraction p d ∧ fraction p d ≤ 1 ∧
    share p d * fraction p d = p*arm d ∧
    (share p d = 0 → fraction p d = 0) := by
  have a := nonnegMul p0 (show 0 ≤ arm d by unfold arm; grind)
  have b := nonnegMul (show 0 ≤ 1-p by grind) (show 0 ≤ arm (-d) by unfold arm; grind)
  have w : share p d = p*arm d + (1-p)*arm (-d) := rfl
  by_cases q : 0 < share p d
  · have eq : share p d * fraction p d = p*arm d := by
      rw [fraction, if_pos q]
      exact numerator _ q
    have lo := cancelNonneg q (show 0 ≤ share p d * fraction p d by rw [eq]; exact a)
    have hi := cancelNonneg (x := 1-fraction p d) q (by
      have t : share p d*(1-fraction p d) = share p d-p*arm d := by grind
      rw [t]
      grind)
    grind
  · rw [fraction,if_neg q]
    grind

variable {p d h : K}

theorem Legal.ratios (l : Legal p d h) :
    share p d * fraction p d = p*arm d ∧
    share p (-d) * fraction p (-d) = p*arm (-d) := by
  have := l.d0
  have := l.d1
  exact ⟨(ratio l.p0 l.p1 (d := d) (by grind) l.d1).2.2.2.1,
    (ratio l.p0 l.p1 (d := -d) (by grind) (by grind)).2.2.2.1⟩

theorem drift (l : Legal p d h) :
    mean p d h-p = (h-share p d)*(fraction p d-fraction p (-d)) := by
  obtain ⟨a,b⟩ := l.ratios
  have s := total p d
  have e : p*arm d+p*arm (-d)=p := by unfold arm; grind
  unfold mean
  grind

theorem ratio_difference (l : Legal p d h) :
    share p d*share p (-d)*(fraction p d-fraction p (-d)) = p*(1-p)*d := by
  obtain ⟨a,b⟩ := l.ratios
  calc
    _ = share p d*fraction p d*share p (-d) - share p (-d)*fraction p (-d)*share p d := by grind
    _ = _ := by rw [a,b]; unfold share arm; grind

theorem criterion (l : Legal p d h) :
    mean p d h = p ↔ h = share p d ∨ fraction p d = fraction p (-d) := by
  have hd := drift l
  constructor
  · intro eq
    have t := Field.of_mul_eq_zero (a := h-share p d)
      (b := fraction p d-fraction p (-d)) (by rw [← hd,eq]; grind)
    grind
  · rintro (h1 | h1) <;> rw [h1] at hd <;> grind

theorem interior (l : Legal p d h) (hp : 0 < p) (h1 : p < 1) (hd : 0 < d) :
    0 < share p d ∧ 0 < share p (-d) ∧ fraction p d ≠ fraction p (-d) ∧
    (mean p d h = p ↔ h = share p d) := by
  have t : 0 < p*(1-p) := by
    have := OrderedRing.mul_lt_mul_of_pos_left (show 0 < 1-p by grind) hp
    grind
  have pos : 0 < p*(1-p)*d := by
    have := OrderedRing.mul_lt_mul_of_pos_left hd t
    grind
  have eq := ratio_difference l
  have := l.d1
  have s₁ := (ratio l.p0 l.p1 (d := d) (by grind) l.d1).1
  have s₂ := (ratio l.p0 l.p1 (d := -d) (by grind) (by grind)).1
  have nonzero : share p d ≠ 0 ∧ share p (-d) ≠ 0 ∧ fraction p d ≠ fraction p (-d) := by
    refine ⟨?_,?_,?_⟩ <;> intro z <;> rw [z] at eq <;> grind
  rw [criterion l]
  grind

theorem neutral_cases (l : Legal p d h) (degenerate : d = 0 ∨ p = 0 ∨ p = 1) :
    mean p d h = p := by
  rw [criterion l]
  obtain ⟨a,b⟩ := l.ratios
  rcases degenerate with z | z | z
  · right
    rw [z,AddCommGroup.neg_zero]
  · by_cases e : share p d = 0
    · exact .inl ((l.noPlus e).trans e.symm)
    by_cases f : share p (-d) = 0
    · have := total p d
      have := l.noMinus f
      grind
    have := Field.of_mul_eq_zero (a := share p d) (b := fraction p d) (by rw [a,z]; grind)
    have := Field.of_mul_eq_zero (a := share p (-d)) (b := fraction p (-d)) (by rw [b,z]; grind)
    grind
  · by_cases e : share p d = 0
    · exact .inl ((l.noPlus e).trans e.symm)
    by_cases f : share p (-d) = 0
    · have := total p d
      have := l.noMinus f
      grind
    have one (y : K) (g : share p y ≠ 0) (t : share p y * fraction p y = p*arm y) :
        fraction p y = 1 := by
      have w : share p y = p*arm y := by unfold share; rw [z]; grind
      have := Field.of_mul_eq_zero (a := share p y) (b := fraction p y-1) (by grind)
      grind
    exact .inr ((one d e a).trans (one (-d) f b).symm)

theorem empty (l : Legal p d h) :
    (share p d = 0 → h = 0 ∧ fraction p d = 0 ∧ mean p d h = p) ∧
    (share p (-d) = 0 → h = 1 ∧ fraction p (-d) = 0 ∧ mean p d h = p) := by
  have t := total p d
  constructor
  · intro e
    have := l.noPlus e
    rw [criterion l]
    grind [fraction]
  · intro e
    have := l.noMinus e
    rw [criterion l]
    grind [fraction]

theorem complete_split (l : Legal p 1 h) (hp : 0 < p) (h1 : p < 1) :
    fraction p 1 = 1 ∧ fraction p (-1) = 0 ∧ (mean p 1 h = p ↔ h=p) := by
  obtain ⟨pos,neg,_,eq⟩ := interior l hp h1 (by grind)
  obtain ⟨a,b⟩ := l.ratios
  have plus : share p 1 = p := by unfold share arm; grind
  have q := cancel (a := fraction p 1) (b := 1) pos (by rw [a,plus]; unfold arm; grind)
  have r := cancel (a := fraction p (-1)) (b := 0) neg (by rw [b]; unfold arm; grind)
  grind
end
end Records.Race

#print axioms Records.Race.ratio
#print axioms Records.Race.drift
#print axioms Records.Race.ratio_difference
#print axioms Records.Race.criterion
#print axioms Records.Race.interior
#print axioms Records.Race.neutral_cases
#print axioms Records.Race.empty
#print axioms Records.Race.complete_split
