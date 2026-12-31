import Std

/-
Adaptive symmetric-hazard probe bound, over any linearly ordered commutative ring.
In the probability interpretation x,y are square roots of the two incoming
conditional path masses. A safe outcome uses amplitudes a,b. Hazard h ends
the trial and gives a correct answer for free. err counts intact mistakes
and dmg counts failed preservation, each summed over both hypotheses with
unit initial weight per hypothesis. Divide each by two at the root.
This inductive certificate permits arbitrary finite branching. It does not
postulate an agent's memory limit or derive the one-step law from OI.
-/
open Lean.Grind Std
namespace Probe
variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

structure Branch (R : Type) where
  a : R
  b : R
  err : R
  dmg : R

def total (bs : List (Branch R)) (f : Branch R → R) : R :=
  bs.foldr (fun w n => f w + n) 0

inductive Run (t : R) : R → R → R → R → Prop
  | sayFirst (x y : R) : Run t x y (y*y) 0
  | saySecond (x y : R) : Run t x y (x*x) 0
  | probe (x y h : R) (bs : List (Branch R))
      (hx : 0 ≤ x) (hy : 0 ≤ y) (hh : 0 ≤ h)
      (first : total bs (fun i => i.a*i.a) + h = 1)
      (second : total bs (fun i => i.b*i.b) + h = 1)
      (law : 1 ≤ total bs (fun i => i.a*i.b) + t*h)
      (next : ∀ i ∈ bs, Run t (x*i.a) (y*i.b) i.err i.dmg) :
      Run t x y (total bs Branch.err) ((x*x+y*y)*h + total bs Branch.dmg)

theorem forest {x y t s : R} (bs : List (Branch R))
    (ih : ∀ i ∈ bs, 2*s*((x*i.a)*(y*i.b)) ≤
      (x*i.a)*(x*i.a)+(y*i.b)*(y*i.b)+(s*s-1)*i.err+(s*t-1)*i.dmg) :
    2*s*(x*y)*total bs (fun i => i.a*i.b) ≤
      x*x*total bs (fun i => i.a*i.a) + y*y*total bs (fun i => i.b*i.b)
        + (s*s-1)*total bs Branch.err+(s*t-1)*total bs Branch.dmg := by
  induction bs with
  | nil => simp [total]; grind
  | cons a l h =>
    have w := ih a (.head l)
    have v := h (fun i hi => ih i (.tail a hi))
    simp only [total, List.foldr_cons] at v ⊢
    grind

/-- A telescoping inequality for any subtree. -/
theorem potential {x y t s e d : R} (ht : 0 ≤ t) (hs : 0 ≤ s) (run : Run t x y e d) :
    2*s*(x*y) ≤ x*x+y*y+(s*s-1)*e+(s*t-1)*d := by
  induction run with
  | sayFirst x y =>
    have h : 0 ≤ (x - s*y)^2 := OrderedRing.sq_nonneg
    grind
  | saySecond x y =>
    have h : 0 ≤ (y - s*x)^2 := OrderedRing.sq_nonneg
    grind
  | probe x y h bs hx hy hh f sEq law _ ih =>
    have w := forest (x:=x) (y:=y) (t:=t) (s:=s) bs ih
    have a := OrderedRing.mul_nonneg hx hy
    have b := OrderedRing.mul_nonneg (a:=2*s) (by grind) a
    have k := OrderedRing.mul_le_mul_of_nonneg_left law b
    have c := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hs ht)
      (OrderedRing.mul_nonneg (OrderedRing.sq_nonneg (a:=x-y)) hh)
    have r : x*x*(total bs (fun i => i.a*i.a)+h) = x*x := by rw [f]; grind
    have q : y*y*(total bs (fun i => i.b*i.b)+h) = y*y := by rw [sEq]; grind
    grind

/-- Start with two unit weights. The loss for the equal prior is (e+d)/2. -/
theorem uniformGap {t e d : R} (ht : 1 < t) (run : Run t 1 1 e d) :
    2 ≤ (t+1)*(e+d) := by
  have h := potential (s:=t) (by grind) (by grind) run
  apply Classical.byContradiction
  intro hn
  have h0 : 0 < t-1 := by grind
  have h1 : 0 < 2 - (t+1)*(e+d) := by grind
  have h2 := OrderedRing.mul_pos h0 h1
  grind
#print axioms forest
#print axioms potential
#print axioms uniformGap

/-- An inhabited adaptive class. Exact one-contact saturation using rational amplitudes. -/
theorem exampleSaturates : Run (16/9 : Rat) 1 1 (162/400) (126/400) ∧
    (16/9+1 : Rat)*((162/400)+(126/400)) = 2 := by
  let a : Branch Rat := ⟨4/5, 9/20, 81/400, 0⟩
  let b : Branch Rat := ⟨9/20, 4/5, 81/400, 0⟩
  constructor
  · have h : ∀ i ∈ [a, b], Run (16/9 : Rat) (1*i.a) (1*i.b) i.err i.dmg := by
      intro i hi
      simp at hi
      rcases hi with rfl | rfl
      · rw [show a.err = (1*a.b)*(1*a.b) by unfold a; decide +kernel]
        exact Run.sayFirst ..
      · rw [show b.err = (1*b.a)*(1*b.a) by unfold b; decide +kernel]
        exact Run.saySecond ..
    rw [show (162/400 : Rat) = total [a,b] Branch.err by unfold a b; decide +kernel,
      show (126/400 : Rat) = (1*1+1*1)*(63/400)+total [a,b] Branch.dmg by unfold a b; decide +kernel]
    exact Run.probe (t:=16/9) (1 : Rat) 1 (63/400) [a,b] (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by unfold a b; decide +kernel) (by unfold a b; decide +kernel) (by unfold a b; decide +kernel) h
  · decide +kernel
#print axioms exampleSaturates
end Probe
