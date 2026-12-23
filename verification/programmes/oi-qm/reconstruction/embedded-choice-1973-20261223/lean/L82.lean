import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace FixedSimulation

variable {T R : Type} [Field R]

def mean : List T → (T → R) → (T → R) → R
  | [], _, _ => 0
  | t::ts, p, g => p t*g t + mean ts p g

def mix (l h : T → R) (z : R) (t : T) := (1-z)*l t+z*h t

theorem affine (ts : List T) (p l h : T → R) (z : R) :
    mean ts p (mix l h z) = (1-z)*mean ts p l+z*mean ts p h := by
  induction ts with
  | nil => simp only [mean]; grind
  | cons t ts ih => simp only [mean,ih]; unfold mix at *; grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def prob (x : R) := 0 ≤ x ∧ x ≤ 1
def fit (x a d : R) := a-d ≤ x ∧ x ≤ a+d
def decoder (ts : List T) (g : T → R) := ∀ t ∈ ts, prob (g t)
def ends (p q l h : R) :=
  0 ≤ p ∧ 0 ≤ q ∧
  ((p<q ∧ l=0 ∧ h=0) ∨ (p=q ∧ l=0 ∧ h=1) ∨ (q<p ∧ l=1 ∧ h=1))

theorem makeEnds [DecidableLT R] {p q : R} (a : 0 ≤ p) (b : 0 ≤ q) :
    ends p q (if q<p then 1 else 0) (if p<q then 0 else 1) := by
  unfold ends
  split <;> split <;> grind

theorem maxCell {p q l h g : R} (a : ends p q l h) (b : prob g) :
    (p-q)*g ≤ (p-q)*l ∧ (p-q)*h=(p-q)*l ∧
    ((p-q)*g=(p-q)*l → (p+q)*l ≤ (p+q)*g ∧ (p+q)*g ≤ (p+q)*h) := by
  obtain ⟨p₀,q₀,hp⟩ := a
  obtain ⟨gl,gu⟩ := b
  rcases hp with ⟨lt,rfl,rfl⟩|⟨eq,rfl,rfl⟩|⟨gt,rfl,rfl⟩
  · have n := mul_nonneg (show 0 ≤ q-p by grind) gl
    by_cases e : 0 < g
    · have := mul_pos (show 0 < q-p by grind) e
      grind
    · have z : g=0 := by grind
      rw [z]
      grind
  · rw [eq]
    have p₁ := mul_nonneg q₀ gl
    have p₂ := mul_nonneg q₀ (show 0 ≤ 1-g by grind)
    grind
  · have n := mul_nonneg (show 0 ≤ p-q by grind) (show 0 ≤ 1-g by grind)
    by_cases e : 0 < 1-g
    · have := mul_pos (show 0 < p-q by grind) e
      grind
    · have z : g=1 := by grind
      rw [z]
      grind

variable {ts : List T} {p q l h g : T → R}

def gap (ts : List T) (p q g : T → R) := mean ts p g - mean ts q g
def center (ts : List T) (p q g : T → R) := mean ts p g + mean ts q g

theorem variation (b : ∀ t ∈ ts, ends (p t) (q t) (l t) (h t)) (k : decoder ts g) :
    gap ts p q g ≤ gap ts p q l ∧ gap ts p q h=gap ts p q l ∧
    (gap ts p q g=gap ts p q l → center ts p q l ≤ center ts p q g ∧
      center ts p q g ≤ center ts p q h) := by
  induction ts with
  | nil => simp only [gap,center,mean]; grind
  | cons t ts ih =>
    have x := maxCell (b t (by simp)) (k t (by simp))
    have y := ih (fun z hz => b z (by simp [hz])) (fun z hz => k z (by simp [hz]))
    simp only [gap,center,mean] at *
    grind

theorem blend {z : R} (b : ∀ t ∈ ts, ends (p t) (q t) (l t) (h t)) (w : prob z) :
    decoder ts (mix l h z) := by
  intro t ht
  have c := (b t ht).2.2
  unfold prob mix at *
  rcases c with ⟨_,u,v⟩|⟨_,u,v⟩|⟨_,u,v⟩ <;> rw [u,v] <;> grind

theorem interpolate {a x y : R} (low : x ≤ a) (high : a ≤ y) :
    ∃ z, prob z ∧ (1-z)*x+z*y=a := by
  by_cases eq : y=x
  · exact ⟨0,by unfold prob; grind⟩
  have pos : 0 < y-x := by grind
  let z := (a-x)*(y-x)⁻¹
  have f : z*(y-x)=a-x := by
    have u := Field.mul_inv_cancel (show y-x≠0 by grind)
    calc
      _ = (a-x)*((y-x)*(y-x)⁻¹) := by unfold z; grind
      _ = _ := by rw [u]; grind
  have l : 0 ≤ z := by
    by_cases n : 0 < -z
    · have := mul_pos n pos
      grind
    · grind
  have h : z ≤ 1 := by
    by_cases n : 0 < z-1
    · have := mul_pos n pos
      grind
    · grind
  exact ⟨z,⟨l,h⟩,by grind⟩

theorem lower {a b d : R} (data : ∀ t ∈ ts, ends (p t) (q t) (l t) (h t))
    (k : decoder ts g) (u : fit (mean ts p g) a d) (v : fit (mean ts q g) b d) :
    a-b-gap ts p q l ≤ 2*d := by
  have x := (variation data k).1
  unfold fit gap at *
  grind

/-- For a requested nonnegative gap at least the available contrast,
    equality in the TV obstruction needs the right midpoint as well. -/
theorem saturated {a b d : R} (data : ∀ t ∈ ts, ends (p t) (q t) (l t) (h t))
    (bd : 0 ≤ d) (atBound : 2*d=a-b-gap ts p q l) :
    (∃ g, decoder ts g ∧ fit (mean ts p g) a d ∧ fit (mean ts q g) b d) ↔
    center ts p q l ≤ a+b ∧ a+b ≤ center ts p q h := by
  constructor
  · rintro ⟨g,k,u,v⟩
    obtain ⟨w,_,z⟩ := variation data k
    have m := z (by unfold gap fit at *; grind)
    unfold fit center gap at *
    grind
  · rintro ⟨lo,hi⟩
    obtain ⟨z,v,j⟩ := interpolate lo hi
    refine ⟨mix l h z,blend data v,?_⟩
    have w := (variation data (blend data v)).2.1
    have t := congrArg (fun r => z*r) w
    rw [affine,affine]
    unfold fit center gap at *
    grind

theorem identical {p : T → R} {a b d : R}
    (norm : mean ts p (fun _ => 1)=1) (mid : prob d) (avg : 2*d=a+b) (ord : b ≤ a) :
    decoder ts (fun _ => d) ∧ 0 ≤ a-b ∧
    2*(a-mean ts p (fun _ => d))=a-b ∧ 2*(mean ts p (fun _ => d)-b)=a-b ∧
    ∀ g err, fit (mean ts p g) a err → fit (mean ts p g) b err → a-b ≤ 2*err := by
  have const (xs : List T) : mean xs p (fun _ => d)=d*mean xs p (fun _ => 1) := by
    induction xs with
    | nil => simp only [mean]; grind
    | cons t xs ih => simp only [mean,ih]; grind
  rw [const,norm]
  refine ⟨fun _ _ => mid,by grind,by grind,by grind,?_⟩
  intro g err u v
  unfold fit at *
  grind

/-- Two output cells with positive rates 1 and r for the high and low
    inputs. Target positive rates are exactly 1 and 0. -/
def lowRate (r u v : R) := r*u+(1-r)*v

theorem skewContrast {r : R} (w : prob r) :
    lowRate r 1 0=r ∧ ∀ u v, prob u → prob v → u-lowRate r u v ≤ 1-r := by
  refine ⟨by unfold lowRate; grind,?_⟩
  intro u v x y
  have a : 0 ≤ 1-r := by have := w.2; grind
  have b := mul_nonneg a y.1
  have c := mul_le_mul_of_nonneg_left x.2 a
  unfold lowRate
  grind

theorem skew {r z : R} (p : 0 < r) (q : r < 1) (inv : (1+r)*z=1) :
    prob z ∧ fit z 1 (r*z) ∧ fit (lowRate r z 0) 0 (r*z) ∧
    r < 2*(r*z) ∧
    ∀ u v err, prob v → fit u 1 err → fit (lowRate r u v) 0 err → r*z ≤ err := by
  have l : 0 < z := by
    by_cases e : z ≤ 0
    · have := mul_nonneg (show 0 ≤ 1+r by grind) (show 0 ≤ -z by grind)
      grind
    · grind
  have h := mul_pos p l
  have b := mul_pos (show 0 < 1-r by grind) l
  have a := mul_pos p (show 0 < 2*z-1 by grind)
  refine ⟨by unfold prob; grind,by unfold fit; grind,by unfold fit lowRate; grind,by grind,?_⟩
  intro u v err hv x y
  have f := mul_nonneg (show 0 ≤ 1-r by grind) hv.1
  unfold fit lowRate at *
  by_cases n : 0 < r*z-err
  · have j := mul_pos p (show 0 < u-z by grind)
    grind
  · grind

#check mean
#print axioms mean
#check mix
#print axioms mix
#check affine
#print axioms affine
#check prob
#print axioms prob
#check fit
#print axioms fit
#check decoder
#print axioms decoder
#check ends
#print axioms ends
#check makeEnds
#print axioms makeEnds
#check maxCell
#print axioms maxCell
#check gap
#print axioms gap
#check center
#print axioms center
#check variation
#print axioms variation
#check blend
#print axioms blend
#check interpolate
#print axioms interpolate
#check lower
#print axioms lower
#check saturated
#print axioms saturated
#check identical
#print axioms identical
#check lowRate
#print axioms lowRate
#check skewContrast
#print axioms skewContrast
#check skew
#print axioms skew

end FixedSimulation
