import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- One numerical pairing. Only the radial converse needs the ability to
   rescale a coordinate. Polar support here is one-sided. -/
namespace ReciprocalPolar

variable {V R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {g : V → V → R} {K E : V → Prop} {r s : R}

def inside (A B : V → Prop) := ∀ x, A x → B x

def ball (g : V → V → R) (x : V) := g x x ≤ 1

def polar (g : V → V → R) (K : V → Prop) (y : V) := ∀ x, K x → g x y ≤ 1

def upper (g : V → V → R) := ∀ x y, 2*g x y ≤ g x x + g y y

def cauchy (g : V → V → R) := ∀ x y, g x y*g x y ≤ g x x*g y y

def positive (g : V → V → R) := ∀ x, 0 ≤ g x x

def difference (g : V → V → R) :=
  ∀ x y, ∃ z, g z z = g x x + g y y - 2*g x y

def radial (g : V → V → R) :=
  ∀ y t, 0 < t → t ≤ 1 → ∃ z, g z z=t*t*g y y ∧ g z y=t*g y y

def detects (g : V → V → R) :=
  ∀ y, 1 < g y y → ∃ z, ball g z ∧ 1 < g z y

def reversibleSign (g : V → V → R) (K : V → Prop) :=
  ∀ x, K x → ∃ z, K z ∧ ∀ y, g z y = -g x y

theorem signRange (m : reversibleSign g K) {y : V} (p : polar g K y)
    {x : V} (k : K x) : -1 ≤ g x y ∧ g x y ≤ 1 := by
  obtain ⟨z,d,i⟩ := m x k
  have h := p z d
  rw [i y] at h
  exact ⟨by grind,p x k⟩

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem antitone (g : V → V → R) (k : inside K E) :
    inside (polar g E) (polar g K) :=
  fun _ h x v => h x (k x v)

theorem fromDifference (p : positive g) (d : difference g) : upper g := by
  intro x y
  obtain ⟨z,h⟩ := d x y
  have w := p z
  grind

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem fromCauchy (p : positive g) (c : cauchy g) : upper g := by
  intro x y
  have d := c x y
  have h := square (g x x-g y y)
  have a := p x
  have b := p y
  apply Classical.byContradiction
  intro e
  have m := mul_pos (show 0 < 2*g x y-(g x x+g y y) by grind)
    (show 0 < 2*g x y+(g x x+g y y) by grind)
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem diagonal (e : inside K E) (p : inside E (polar g K)) :
    inside K (ball g) :=
  fun x h => p x (e x h) x h

theorem testAll (u : upper g) (k : inside K (ball g)) :
    inside (ball g) (polar g K) := by
  intro y b x h
  have a := k x h
  have d := u x y
  unfold ball at *
  grind

theorem recover (u : upper g) (k : inside K (ball g)) (c : inside (polar g K) E)
    (r : inside E K) : inside (ball g) K :=
  fun x h => r x (c x (testAll u k x h))

theorem forced (u : upper g) (e : inside K E) (p : inside E (polar g K))
    (c : inside (polar g K) E) (r : inside E K) : K = ball g := by
  have h := diagonal e p
  have b := recover u h c r
  exact funext fun x => propext ⟨h x,b x⟩

theorem selfToBall (u : upper g) (m : K = polar g K) : K = ball g := by
  have i : inside K K := fun _ h => h
  exact forced u i (show inside K (polar g K) from fun x h => m ▸ h)
    (show inside (polar g K) K from fun x h => m.symm ▸ h) i

/-- For d>1 the witness t=2/(1+d) works over the original ordered field. -/
theorem scaleWitness {d : R} (h : 1 < d) :
    ∃ t : R, 0 < t ∧ t ≤ 1 ∧ t*t*d ≤ 1 ∧ 1 < t*d := by
  have p : 0 < 1+d := by grind
  let t := 2/(1+d)
  have v : (1+d)*t=2 := by unfold t; grind
  have b : 0 < t := by
    apply Classical.byContradiction
    intro i
    have n := mul_le_mul_of_nonneg_left (show t ≤ 0 by grind) (show 0 ≤ 1+d by grind)
    grind
  have k : t ≤ 1 := (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp (by grind)
  have j := square (1-t)
  have w := congrArg (fun x => t*x) v
  have f := congrArg (fun x => d*x) v
  have r : ¬ t*d ≤ 1 := by
    intro q
    have m := (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mpr q
    grind
  exact ⟨t,b,k,by grind,by grind⟩

theorem detectsByScaling (m : radial g) : detects g := by
  intro y d
  obtain ⟨t,h,k,b,p⟩ := scaleWitness d
  obtain ⟨z,a,l⟩ := m y t h k
  exact ⟨z,by unfold ball; rw [a]; exact b,by rw [l]; exact p⟩

theorem needDetection (e : inside (polar g (ball g)) (ball g)) : detects g := by
  intro y h
  apply Classical.byContradiction
  intro a
  have m : polar g (ball g) y := by
    intro x v
    apply Classical.byContradiction
    intro d
    exact a ⟨x,v,by grind⟩
  have w := e y m
  unfold ball at w
  grind

theorem detectionSuffices (d : detects g) : inside (polar g (ball g)) (ball g) := by
  intro y p
  unfold ball
  apply Classical.byContradiction
  intro a
  obtain ⟨z,w,h⟩ := d y (by grind)
  have v := p z w
  grind

theorem ballToSelf (u : upper g) (d : detects g) (b : K = ball g) :
    K = polar g K := by
  rw [b]
  exact funext fun x => propext
    ⟨testAll u (fun _ h => h) x,detectionSuffices d x⟩

theorem characterization (u : upper g) (m : radial g) :
    K = polar g K ↔ K = ball g :=
  ⟨selfToBall u,ballToSelf u (detectsByScaling m)⟩

theorem coverageFromShape (u : upper g) (m : radial g) (k : K = ball g) (i : K = E) :
    E = polar g K :=
  i.symm.trans (ballToSelf u (detectsByScaling m) k)

def cap (g : V → V → R) (r : R) (x : V) := g x x ≤ r

theorem scaledTest (p : positive g) (c : cauchy g) (k : inside K (cap g r))
    (j : 0 ≤ r) (b : r*s ≤ 1) : inside (cap g s) (polar g K) := by
  intro y v x h
  have l := k x h
  unfold cap at l v
  have d := c x y
  have n := mul_le_mul_of_nonneg_right l (p y)
  have i := mul_le_mul_of_nonneg_left v j
  have z := square (g x y-1)
  grind

theorem sandwich (p : positive g) (c : cauchy g) (k : inside K (cap g r))
    (j : 0 ≤ r) (b : r*s ≤ 1) (d : inside (polar g K) K) :
    inside (cap g s) K ∧ inside K (cap g r) :=
  ⟨fun x h => d x (scaledTest p c k j b x h),k⟩

/-- One direction on a restricted coordinate set can lack radial witnesses. -/
def isolated (R : Type) [OfNat R 2] (_ _ : Unit) : R := 2

theorem isolatedControl :
    upper (isolated R) ∧ ball (isolated R) ≠ polar (isolated R) (ball (isolated R)) := by
  constructor
  · intro x y
    unfold isolated
    grind
  · intro h
    have i : polar (isolated R) (ball (isolated R)) () := by
      intro x k
      unfold ball isolated at *
      grind
    have m : ball (isolated R) () := h.symm ▸ i
    unfold ball isolated at m
    grind

def crossed (R : Type) [OfNat R 0] [OfNat R 2] (x y : Bool) : R :=
  if x=y then 0 else 2

theorem crossedControl :
    let K := fun b : Bool => b=false
    K=polar (crossed R) K ∧ K≠ball (crossed R) := by
  dsimp only
  constructor
  · funext b
    apply propext
    cases b <;> simp [polar,crossed] <;> grind
  · intro h
    have m := congrFun h true
    simp [ball,crossed] at m
    grind

#check inside
#print axioms inside
#check ball
#print axioms ball
#check polar
#print axioms polar
#check upper
#print axioms upper
#check cauchy
#print axioms cauchy
#check positive
#print axioms positive
#check difference
#print axioms difference
#check radial
#print axioms radial
#check detects
#print axioms detects
#check reversibleSign
#print axioms reversibleSign
#check signRange
#print axioms signRange
#check antitone
#print axioms antitone
#check fromDifference
#print axioms fromDifference
#check square
#print axioms square
#check fromCauchy
#print axioms fromCauchy
#check diagonal
#print axioms diagonal
#check testAll
#print axioms testAll
#check recover
#print axioms recover
#check forced
#print axioms forced
#check selfToBall
#print axioms selfToBall
#check scaleWitness
#print axioms scaleWitness
#check detectsByScaling
#print axioms detectsByScaling
#check needDetection
#print axioms needDetection
#check detectionSuffices
#print axioms detectionSuffices
#check ballToSelf
#print axioms ballToSelf
#check characterization
#print axioms characterization
#check coverageFromShape
#print axioms coverageFromShape
#check cap
#print axioms cap
#check scaledTest
#print axioms scaledTest
#check sandwich
#print axioms sandwich
#check isolated
#print axioms isolated
#check isolatedControl
#print axioms isolatedControl
#check crossed
#print axioms crossed
#check crossedControl
#print axioms crossedControl

end ReciprocalPolar
