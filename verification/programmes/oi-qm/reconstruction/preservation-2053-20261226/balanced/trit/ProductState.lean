import Phase
open Lean.Grind Std Lean.Grind.OrderedRing T9 T9Mask Quantum Scope Transport Join
namespace ProductState
variable {R I J : Type} [Field R]

def sumM (f : Z → Quantum.Mat R I) := plus (plus (f 0) (f 1)) (f 2)
def mix (r h : R) (w : Tab R) :=
  sumM (fun x => sumM fun y => scale (w x y) (atom r h x y))

theorem linmix (r h : R) (w : Tab R) (f : Quantum.Mat R Z → R) (l : Lin f) :
    f (mix r h w) = sigma (fun x y => w x y * f (atom r h x y)) := by
  simp only [mix,sumM,l.plusL,l.scaleL,sigma,sum3]

theorem twice (r h : R) (hh : h+h=1) (w : Tab R) :
    mix r h w = scale h (Wigner.matrix r w) := by
  have eq : ∀ t : Z, t=0 ∨ t=1 ∨ t=2 := by decide
  funext i j
  rcases eq i with rfl|rfl|rfl <;> rcases eq j with rfl|rfl|rfl <;>
    simp only [mix,sumM,plus,scale,atom,phase,Wigner.matrix,Wigner.offdiagonal,star,add,sum3,plus3,minus3] <;>
    congr 1 <;> grind

theorem shrunk (A : Quantum.Mat R I) (u h : R) (hu : u*u=h) (ha : Gram A) : Gram (scale h A) := by
  induction ha with
  | rank v =>
    have eq : scale h (pureM v) = pureM (fun i => (u*(v i).1,u*(v i).2)) := by
      funext i j
      rw [← hu]
      simp only [scale,pureM,mul,star]
      congr 1 <;> grind
    rw [eq]
    exact Gram.rank _
  | @sum A B _ _ ih jh =>
    have eq : scale h (plus A B) = plus (scale h A) (scale h B) := by
      funext i j
      simp only [scale,plus,add]
      congr 1 <;> grind
    rw [eq]
    exact Gram.sum ih jh

theorem liftR {f : Quantum.Mat R (I × J) → R} (l : Lin f) (A : Quantum.Mat R I) :
    Lin (fun B => f (tens A B)) := by
  constructor
  · intro M N
    rw [← l.plusL]
    apply congrArg f
    funext i j
    simp only [tens,plus,add,mul]
    congr 1 <;> grind
  · intro c M
    rw [← l.scaleL]
    apply congrArg f
    funext i j
    simp only [tens,scale,mul]
    congr 1 <;> grind

theorem liftL {f : Quantum.Mat R (I × J) → R} (l : Lin f) (B : Quantum.Mat R J) :
    Lin (fun A => f (tens A B)) := by
  constructor
  · intro M N
    rw [← l.plusL]
    apply congrArg f
    funext i j
    simp only [tens,plus,add,mul]
    congr 1 <;> grind
  · intro c M
    rw [← l.scaleL]
    apply congrArg f
    funext i j
    simp only [tens,scale,mul]
    congr 1 <;> grind

def density (r h : R) : (s : Supply R) → Quantum.Mat R (Vec s.layout)
  | .leaf w => mix r h w
  | .pair s t => tens (density r h s) (density r h t)

theorem evaluate (r h : R) (s : Supply R) (f : Quantum.Mat R (Vec s.layout) → R) (l : Lin f) :
    s.total (fun x y => f (base r h s.layout x y)) = f (density r h s) := by
  induction s with
  | leaf w => exact (linmix r h w f l).symm
  | pair s t ih jh =>
    rw [Supply.total]
    refine Eq.trans ?_ (ih (fun A => f (tens A (density r h t))) (liftL l _))
    apply congrArg s.total
    funext x y
    exact jh (fun B => f (tens (base r h s.layout x y) B)) (liftR l _)

theorem positive (r h u : R) (hh : h+h=1) (hu : u*u=h) (s : Supply R)
    (good : ∀ w ∈ s.labels, Gram (Wigner.matrix r w)) : Gram (density r h s) := by
  induction s with
  | leaf w =>
    rw [density,twice r h hh]
    exact shrunk _ u h hu (good w (by simp [Supply.labels]))
  | pair s t ih jh =>
    rw [density]
    exact Quantum.product (ih fun w hw => good w (by simp [Supply.labels,hw]))
      (jh fun w hw => good w (by simp [Supply.labels,hw]))
end ProductState
