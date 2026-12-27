import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace BranchDistance

variable {R : Type} [Field R]

def det (u r v : R) := u*v-r*r
def form (u r v a b : R) := u*a*a+2*r*a*b+v*b*b
def pair (u r v a b c : R) := u*a+2*r*b+v*c
def cross (u r v x z y a b c : R) :=
  u*form x z y a b + 2*r*(x*a*b+z*(a*c+b*b)+y*b*c)+v*form x z y b c

theorem squareIdentity (u r v x z y a b c : R) :
    u*cross u r v x z y a b c =
    form x z y (u*a+r*b) (u*b+r*c) + det u r v * form x z y b c := by
  unfold cross det form
  grind

theorem traceIdentity (u r v x z y a b c : R) :
    pair u r v a b c * pair x z y a b c =
    (det (u+x) (r+z) (v+y)-det u r v-det x z y)*det a b c+cross u r v x z y a b c := by
  unfold det pair cross form
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def psd (u r v : R) := ∀ a b, 0 ≤ form u r v a b

theorem square (x : R) : 0 ≤ x*x := by
  rcases (le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact mul_nonneg h h
  · have k : 0 ≤ -x := by grind
    have := mul_nonneg k k
    grind

theorem vanish {x : R} (h : x*x ≤ 0) : x = 0 := by
  by_cases u : 0 < x
  · have := mul_pos u u
    grind
  · by_cases v : x < 0
    · have t : 0 < -x := by grind
      have := mul_pos t t
      grind
    · grind

theorem leftOk {u r v : R} (h : psd u r v) : 0 ≤ u ∧ 0 ≤ v := by
  have a := h 1 0
  have b := h 0 1
  unfold form at *
  grind

theorem singular {r v : R} (h : psd 0 r v) : r = 0 := by
  have a := (leftOk h).2
  have b := h (-(v+1)) r
  have c := mul_nonneg a (square r)
  unfold form at b
  exact vanish (by grind)

theorem detNonneg {u r v : R} (h : psd u r v) : 0 ≤ det u r v := by
  by_cases z : u=0
  · rw [z] at h
    rw [z,singular h]
    unfold det
    grind
  have a : 0 < u := by have := (leftOk h).1; grind
  have b := h (-r) u
  by_cases k : det u r v < 0
  · have c := mul_pos a (show 0 < -det u r v by grind)
    unfold form at b
    unfold det at *
    grind
  · grind

theorem transport {u r v x z y : R} (h : psd u r v) (k : psd x z y) (a b c : R) :
    0 ≤ cross u r v x z y a b c := by
  by_cases e : u=0
  · have p := mul_nonneg (leftOk h).2 (k b c)
    rw [e] at h
    unfold cross
    rw [e,singular h]
    grind
  have p : 0 < u := by have := (leftOk h).1; grind
  have m := mul_nonneg (detNonneg h) (k b c)
  have n := k (u*a+r*b) (u*b+r*c)
  have w := squareIdentity u r v x z y a b c
  by_cases neg : cross u r v x z y a b c < 0
  · have := mul_pos p (show 0 < -cross u r v x z y a b c by grind)
    grind
  · grind

theorem branchBound {u r v x z y a b c : R} (h : psd u r v) (k : psd x z y)
    (zero : pair (u+x) (r+z) (v+y) a b c=0) (indef : det a b c ≤ 0) :
    pair u r v a b c * pair u r v a b c ≤ -det (u+x) (r+z) (v+y) * det a b c := by
  have neg := mul_nonneg (show 0 ≤ det u r v+det x z y by
    have := detNonneg h; have := detNonneg k; grind) (show 0 ≤ -det a b c by grind)
  have p : pair x z y a b c = -pair u r v a b c := by
    unfold pair at *
    grind
  have q := traceIdentity u r v x z y a b c
  rw [p] at q
  have t := transport h k a b c
  grind

/-- The event and the rest of its sign branch have positive matrices
    (u,r,v) and (x,z,y). The total matching pole mass is U. The current
    branch mass is q. h is half the transverse input coordinate. -/
theorem conditioned {u r v x z y U N V l h m q s t : R}
    (p : psd u r v) (w : psd x z y)
    (e : U=u+x) (f : N=r+z) (g : V=v+y)
    (mass : q=pair U N V l h m)
    (current : q*s=pair u r v l h m) (reference : U*t=u) :
    (U*q*(s-t))*(U*q*(s-t)) ≤ det U N V * (U*form U N V h m) := by
  have whole : psd U N V := by
    intro a b
    have c := p a b
    have d := w a b
    rw [e,f,g]
    unfold form at *
    grind
  have d : det (l*U-q) (h*U) (m*U) = -(U*form U N V h m) := by
    rw [mass]
    unfold det pair form
    grind
  have c : pair U N V (l*U-q) (h*U) (m*U)=0 := by
    rw [mass]
    unfold pair
    grind
  have n := mul_nonneg (leftOk whole).1 (whole h m)
  have b := branchBound p w (a:=l*U-q) (b:=h*U) (c:=m*U)
    (by rw [←e,←f,←g]; exact c) (by rw [d]; grind)
  have i : pair u r v (l*U-q) (h*U) (m*U) = U*q*(s-t) := by
    have j := congrArg (fun x => U*x) current
    have k := congrArg (fun x => q*x) reference
    unfold pair at *
    grind
  rw [i,d,←e,←f,←g] at b
  grind

theorem residual {P b n q l : R} (circle : (2*P-1)*(2*P-1)+(2*n)*(2*n) ≤ 1)
    (affine : q-l=b*n) : (q-l)*(q-l) ≤ b*b*P*(1-P) := by
  have e := mul_le_mul_of_nonneg_left circle (square b)
  rw [affine]
  grind

def within (a e : R) := -e ≤ a ∧ a ≤ e

theorem robust {P b n q l d e : R} (circle : (2*P-1)*(2*P-1)+(2*n)*(2*n) ≤ 1)
    (approx : within (q-l-b*n) e) (bound : b*b*P*(1-P) ≤ d*d) (pos : 0 ≤ d) :
    within (q-l) (d+e) := by
  have z := residual (q:=b*n) (l:=0) (b:=b) circle (by grind)
  have high : b*n ≤ d := by
    by_cases a : 0 < b*n-d
    · have := mul_pos a (show 0 < b*n+d by grind)
      grind
    · grind
  have low : -d ≤ b*n := by
    by_cases a : 0 < -b*n-d
    · have := mul_pos a (show 0 < -b*n+d by grind)
      grind
    · grind
  unfold within at *
  grind

#check det
#print axioms det
#check form
#print axioms form
#check pair
#print axioms pair
#check cross
#print axioms cross
#check squareIdentity
#print axioms squareIdentity
#check traceIdentity
#print axioms traceIdentity
#check psd
#print axioms psd
#check square
#print axioms square
#check vanish
#print axioms vanish
#check leftOk
#print axioms leftOk
#check singular
#print axioms singular
#check detNonneg
#print axioms detNonneg
#check transport
#print axioms transport
#check branchBound
#print axioms branchBound
#check conditioned
#print axioms conditioned
#check residual
#print axioms residual
#check within
#print axioms within
#check robust
#print axioms robust

end BranchDistance
