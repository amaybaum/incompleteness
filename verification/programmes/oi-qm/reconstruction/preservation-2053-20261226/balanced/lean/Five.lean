import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Five
abbrev Ix := Fin 5
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
def total (a : Ix → R) := a 0+a 1+a 2+a 3+a 4
def norm (a : Ix → R) := total (fun i => a i * a i)
def W (a : Ix → R) (i : Ix) := 2 * total a - 5*a i
def score (a b : Ix → R) := total (fun i => W a i * b i)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem energy (a : Ix → R) : norm (W a) = 25*norm a := by
  unfold norm W total
  grind

theorem compare (a b : Ix → R) :
    10 * score a b ≤ 25*norm a + 25*norm b := by
  have f (i : Ix) : 10 * (W a i * b i) ≤ W a i * W a i + 25*(b i*b i) := by
    have := sq_nonneg (a := W a i - 5*b i)
    grind
  have k := f 0
  have l := f 1
  have m := f 2
  have n := f 3
  have p := f 4
  have e := energy a
  unfold score norm total at *
  grind

theorem aggregate {α : Type} (s : (α → R) → R)
    (mono : ∀ f g, (∀ i, f i ≤ g i) → s f ≤ s g)
    (add : ∀ f g, s (fun i => f i+g i) = s f+s g)
    (mul : ∀ x f, s (fun i => x*f i) = x*s f)
    (a b : α → Ix → R)
    (ha : s (fun i => norm (a i)) ≤ 5) (hb : s (fun i => norm (b i)) ≤ 5) :
    s (fun i => score (a i) (b i)) ≤ 25 := by
  have h := mono _ _ (fun i => compare (a i) (b i))
  rw [mul, add, mul, mul] at h
  grind

theorem exclude (t z : R) (family : z = 55*t) (bound : z ≤ 25) : 11*t ≤ 5 := by grind

def S (x : Bool) : Int := if x then 1 else -1
def lim (m a : Int) := Int.natAbs (5*m-13*a)
def cost (a b c d e : Int) :=
  let m := a+b+c+d+e
  lim m a+lim m b+lim m c+lim m d+lim m e
theorem localCert : ∀ a b c d e : Bool, cost (S a) (S b) (S c) (S d) (S e) ≤ 60 := by decide

theorem signBound (m a : Int) (b : Bool) : (5*m-13*a)*S b ≤ (lim m a : Int) := by
  unfold lim
  cases b <;> simp [S] <;> omega

-- Integer numerators. Left unit directions are represented by (sqrt(10)e_i,1)/sqrt(11).
-- Right directions by (sqrt(10) W[j,*],5)/(5 sqrt(11)).
def coeff (i j : Ix) : Int := if i=j then -3 else 2
def dot (i j : Ix) :=
  coeff i 0*coeff j 0 + coeff i 1*coeff j 1 + coeff i 2*coeff j 2 +
  coeff i 3*coeff j 3 + coeff i 4*coeff j 4
theorem cert : ∀ i j : Ix, dot i j = (if i=j then 25 else 0) ∧
    10*coeff i j + 5 = (if i=j then -25 else 25) ∧
    10*dot i j+25 = (if i=j then 275 else 25) := by decide
end Five
