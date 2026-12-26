import Folds
/-! Local signed continuation formulas. No division, positivity, or normalisation. -/
open Lean.Grind Std Join Distill Records T9Fold
namespace T9Local
variable {R : Type} [Field R]

theorem common (w k : Tab R) (r : Z → Z → Z → Z → R) :
    sigma (fun a b => w a b * sigma (fun x y => w x y * (r a b x y * k (a-x) (y-b)))) =
    sigma (fun i j => sigma (fun x y =>
        w x y * w (x+i) (y-j) * r (x+i) (y-j) x y) * k i j) := by
  simp only [← sigma_scale, ← sigma_scaleR]
  rw [pairSwap (fun a b x y => w a b * (w x y * (r a b x y * k (a-x) (y-b)))),
      pairSwap (fun i j x y => w x y * w (x+i) (y-j) * r (x+i) (y-j) x y * k i j)]
  apply congrArg sigma
  funext x y
  rw [← affine x y (fun a b => w a b * (w x y * (r a b x y * k (a-x) (y-b))))]
  apply congrArg sigma
  funext i j
  have hi : x+i-x=i := by grind
  have hj : y-(y-j)=j := by grind
  rw [hi,hj]
  grind

theorem massD (w k : Tab R) :
    sigma (fun a b => w a b * sigma (fun x y => w x y * k (a-x) (y-b))) =
    sigma (fun i j => Join.pair w i j * k i j) := by
  simpa only [Semiring.one_mul,Semiring.mul_one,Join.pair] using
    common w k (fun _ _ _ _ => 1)

theorem fixedThird (w : Tab R) (a b x y : Z) (v : R) :
    sigma (fun p q => w p q * (if a+x+p=0 then if b+y+q=0 then v else 0 else 0)) =
    w (0-(a+x)) (0-(b+y)) * v := by
  simp only [sigma,times_if,sum_if,plus_select]

theorem massT (w k : Tab R) :
    sigma (fun a b => w a b * sigma (fun x y => w x y *
      sigma (fun p q => w p q *
        (if a+x+p=0 then if b+y+q=0 then k (a-x) (y-b) else 0 else 0)))) =
    sigma (fun i j => Join.triple w i j * k i j) := by
  have hi : ∀ x i : Z, 0-(x+i+x) = x-i := by decide
  have hj : ∀ y j : Z, 0-(y-j+y) = y+j := by decide
  simp only [fixedThird]
  simpa only [Join.triple,hi,hj] using
    common w k (fun a b x y => w (0-(a+x)) (0-(b+y)))

theorem massX (s : Z) (u v k : Tab R) :
    sigma (fun x z => u x z * sigma (fun a b =>
      v a b * (if a-x=s then k x (z+b) else 0))) =
    sigma (fun x y => sum3 (fun z => u x z * v (x+s) (y-z)) * k x y) := by
  simp only [sigma,times_if,sum_if,sub_select,← sum_scale,← sum_scaleR]
  apply congrArg sum3
  funext x
  rw [swap3 (fun y z => u x z * v (x+s) (y-z) * k x y)]
  apply congrArg sum3
  funext z
  rw [← subRight z (fun b => u x z * (v (s+x) b * k x (z+b)))]
  apply congrArg sum3
  funext y
  have h : z+(y-z) = y := by grind
  have q : s+x=x+s := by grind
  rw [h,q]
  grind

theorem massY (s : Z) (u v k : Tab R) :
    sigma (fun z y => u z y * sigma (fun a b =>
      v a b * (if b-y=s then k (z+a) y else 0))) =
    sigma (fun x y => sum3 (fun z => u z y * v (x-z) (y+s)) * k x y) := by
  rw [sigma_swap, sigma_swap (fun x y => sum3 (fun z => u z y * v (x-z) (y+s)) * k x y)]
  rw [← massX s (fun y z => u z y) (fun y z => v z y) (fun y z => k z y)]
  apply congrArg sigma
  funext y z
  exact congrArg (fun r => u z y * r) (sigma_swap _)

theorem massCmp (v : Tab R) (x y i j : Z) :
    sigma (fun a b => v a b * (if y+b=j then if a-x=i then 1 else 0 else 0)) =
      v (i+x) (j-y) := by
  rw [← terminal v x y i j]
  apply congrArg sigma
  funext a b
  by_cases h : y+b=j <;> by_cases g : a-x=i <;> simp [h,g] <;> grind

theorem pickX (u : Tab R) (i : Z) :
    sigma (fun x y => u x y * (if x=i then 1 else 0)) = sum3 (u i) := by
  simp only [sigma,times_if,Semiring.mul_one,sum_if,sum_pick]

theorem pickY (u : Tab R) (j : Z) :
    sigma (fun x y => u x y * (if y=j then 1 else 0)) = sum3 (fun x => u x j) := by
  simp only [sigma,times_if,Semiring.mul_one,sum_pick]

theorem pickXY (u : Tab R) (i j : Z) :
    sigma (fun x y => u x y * (if x=i then if y=j then 1 else 0 else 0)) = u i j := by
  simp only [sigma,times_if,Semiring.mul_one,sum_if,sum_pick]

end T9Local
