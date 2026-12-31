import Std

open Lean.Grind
namespace Precision
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

structure Arc (x y : R) : Prop where
  left : 0 ≤ x
  right : 0 ≤ y
  unit : x^2 + y^2 = 1

def envelope (x y c f : R) : Prop :=
  ∀ r u t, 0 ≤ r → r*x ≤ u → 0 ≤ t → t^2 = u^2+(r*y)^2 →
  c*(u+r*x) - t ≤ r*f

theorem chord {x y c z : R} (p : Arc x y) (q : Arc c z) :
    x*c+y*z ≤ 1 := by
  have h := OrderedRing.sq_nonneg (a := x-c)
  have j := OrderedRing.sq_nonneg (a := y-z)
  have := p.unit
  have := q.unit
  grind

theorem ordered {x y c z : R} (p : Arc x y) (q : Arc c z) (e : x ≤ c) : z*x ≤ c*y := by
  have g := p.unit
  have j := q.unit
  have u := OrderedRing.mul_nonneg (show 0 ≤ c-x by grind)
    (show 0 ≤ c+x by have := p.left; grind)
  have a := OrderedRing.mul_nonneg q.left p.right
  have b := OrderedRing.mul_nonneg q.right p.left
  have h : (z*x)^2 ≤ (c*y)^2 := by
    have t := congrArg (fun t => z^2 * t) g
    have l := congrArg (fun t => t * y^2) j
    grind
  by_cases k : z*x ≤ c*y
  · exact k
  · have v := OrderedRing.mul_lt_mul_of_pos_left
      (show c*y < z*x by grind) (show 0 < z*x by grind)
    have w := OrderedRing.mul_nonneg (show 0 ≤ z*x-c*y by grind) a
    grind

theorem active {x y c z f : R} (p : Arc x y) (q : Arc c z)
    (e : x ≤ c) (nz : 0 < z) (d : envelope x y c f) :
    c*x-z*y ≤ f := by
  have l := q.unit
  have k := congrArg (fun t => y^2*t) l
  have h := d z (c*y) y q.right (ordered p q e) p.right (by grind)
  by_cases a : c*x-z*y ≤ f
  · exact a
  · have t := OrderedRing.mul_lt_mul_of_pos_left (show f < c*x-z*y by grind) nz
    have v := congrArg (fun t => y*t) l
    grind

theorem line {x y c f : R} (p : Arc x y) (d : envelope x y c f) :
    2*c*x-1 ≤ f := by
  have j := p.unit
  have h := d 1 x 1 (by grind) (by grind) (by grind) (by grind)
  grind

/-- A common supporting line for all command histories, including branches
    on the other side of the change of regime. -/
theorem support {x y c z t u f : R} (p : Arc x y) (q : Arc c z) (a : Arc t u)
    (e : x ≤ c) (nz : 0 < z) (d : envelope t u c f) :
    (y*c+z*x)*t-z ≤ y*f := by
  by_cases h : t ≤ c
  · have k := active a q h nz d
    have l := chord p a
    have b := OrderedRing.mul_nonneg p.right (show 0 ≤ f-(c*t-z*u) by grind)
    have j := OrderedRing.mul_nonneg q.right (show 0 ≤ 1-(x*t+y*u) by grind)
    grind
  · have k := line a d
    have l := ordered p q e
    have b := OrderedRing.mul_nonneg p.right (show 0 ≤ f-(2*c*t-1) by grind)
    have g := OrderedRing.mul_nonneg (show 0 ≤ c*y-z*x by grind) (show 0 ≤ t-c by grind)
    have w := chord p q
    have j := OrderedRing.mul_nonneg q.right (show 0 ≤ 1-(x*c+y*z) by grind)
    have m := congrArg (fun t => y*t) q.unit
    grind

variable {H : Type}

def acc (ws : H → R) (f : H → R) : List H → R
  | [] => 0
  | h :: hs => ws h * f h + acc ws f hs

theorem add (ws t f : H → R) (hs : List H) (m k l : R)
    (hp : ∀ h ∈ hs, 0 ≤ ws h)
    (hb : ∀ h ∈ hs, m*t h-k ≤ l*f h) :
    m*acc ws t hs-k*acc ws (fun _ => 1) hs ≤ l*acc ws f hs := by
  induction hs with
  | nil => simp [acc]; grind
  | cons h hs ih =>
    have v := ih (fun i hi => hp i (by simp [hi])) (fun i hi => hb i (by simp [hi]))
    have h1 := hb h (by simp)
    have b := OrderedRing.mul_nonneg (hp h (by simp)) (show 0 ≤ l*f h-(m*t h-k) by grind)
    simp only [acc]
    grind

/-- Adaptive aggregate at positive loss parameter z. The trace-to-envelope
    reduction, fidelity interpretation and weights are outside Lean. -/
theorem aggregate {x y c z : R} (p : Arc x y) (q : Arc c z) (nz : 0 < z)
    (ws t u f : H → R) (hs : List H) (hp : ∀ h ∈ hs, 0 ≤ ws h)
    (hw : acc ws (fun _ => 1) hs ≤ 1)
    (hx : acc ws t hs = x) (a : ∀ h ∈ hs, Arc (t h) (u h))
    (d : ∀ h ∈ hs, envelope (t h) (u h) c (f h)) :
    (x ≤ c → c*x-z*y ≤ acc ws f hs) ∧ (2*c*x-1 ≤ acc ws f hs) := by
  constructor
  · intro e
    have j := add ws t f hs (y*c+z*x) z y hp
      (fun h hi => support p q (a h hi) e nz (d h hi))
    rw [hx] at j
    have b := OrderedRing.mul_nonneg q.right
      (show 0 ≤ 1-acc ws (fun _ => 1) hs by grind)
    have m := congrArg (fun t => z*t) p.unit
    have yy : 0 < y := by
      have n := p.right
      have xx := p.left
      have t := p.unit
      have i := OrderedRing.mul_nonneg (show 0 ≤ c-x by grind)
        (show 0 ≤ c+x by grind)
      have r := OrderedRing.mul_lt_mul_of_pos_left nz nz
      have s := q.unit
      by_cases hy : y = 0
      · rw [hy] at t
        grind
      · grind
    by_cases k : c*x-z*y ≤ acc ws f hs
    · exact k
    · have w := OrderedRing.mul_lt_mul_of_pos_left
        (show acc ws f hs < c*x-z*y by grind) yy
      grind
  · have j := add ws t f hs (2*c) 1 1 hp (fun h hi => by
      have k := line (a h hi) (d h hi)
      grind)
    rw [hx] at j
    grind

#print axioms Precision.active
#print axioms Precision.support
#print axioms Precision.aggregate
#print axioms Precision.line
end Precision

#print axioms Precision.chord
#print axioms Precision.ordered
#print axioms Precision.add
