import Tree
open Lean.Grind Std Join Distill Records
namespace T9Fold
variable {R : Type} [Field R]

theorem sum_pick (i : Z) (f : Z → R) :
    sum3 (fun t => if t=i then f t else 0) = f i := by
  rcases abc i with rfl|rfl|rfl <;> simp [sum3] <;> grind

theorem swap3 (f : Z → Z → R) :
    sum3 (fun i => sum3 (f i)) = sum3 (fun j => sum3 (fun i => f i j)) := by
  simp only [sum3]; grind

theorem sum_scale (b : R) (f : Z → R) :
    sum3 (fun i => b * f i) = b * sum3 f := by
  simp only [sum3]; grind

theorem sub_select (x i : Z) (f : Z → R) :
    sum3 (fun t => if t-x=i then f t else 0) = f (i+x) := by
  have e : ∀ t x i : Z, t-x=i ↔ t=i+x := by decide
  simp only [e,sum_pick]

theorem plus_select (y j : Z) (f : Z → R) :
    sum3 (fun t => if y+t=j then f t else 0) = f (j-y) := by
  have e : ∀ y t j : Z, y+t=j ↔ t=j-y := by decide
  simp only [e,sum_pick]

theorem terminal (v : Tab R) (x y i j : Z) :
    sigma (fun a b => if a-x=i then if y+b=j then v a b else 0 else 0) =
      v (i+x) (j-y) := by
  have aux (a : Z) : sum3 (fun b => if a-x=i then if y+b=j then v a b else 0 else 0) =
      if a-x=i then v a (j-y) else 0 := by
    by_cases h : a-x=i
    · simp only [if_pos h,plus_select]
    · simp only [if_neg h,sum3]; grind
  simp only [sigma,aux,sub_select]

theorem sum_scaleR (b : R) (f : Z → R) :
    sum3 (fun i => f i * b) = sum3 f * b := by
  simp only [sum3]; grind

theorem sigma_scale (b : R) (f : Tab R) :
    sigma (fun i j => b * f i j) = b * sigma f := by
  simp only [sigma,sum_scale]

theorem sigma_scaleR (b : R) (f : Tab R) :
    sigma (fun i j => f i j * b) = sigma f * b := by
  simp only [sigma,sum_scaleR]

theorem sigma_swap (f : Tab R) :
    sigma f = sigma (fun j i => f i j) := swap3 f

theorem across (f : Z → Z → Z → R) :
    sum3 (fun x => sigma (f x)) = sigma (fun a b => sum3 (fun x => f x a b)) := by
  unfold sigma
  rw [swap3 (fun x a => sum3 (f x a))]
  exact congrArg sum3 (funext fun a => swap3 (fun x b => f x a b))

theorem pairSwap (f : Z → Z → Z → Z → R) :
    sigma (fun x y => sigma (f x y)) = sigma (fun a b => sigma (fun x y => f x y a b)) := by
  change sum3 (fun x => sum3 (fun y => sigma (f x y))) = _
  have h (x : Z) := across (f x)
  rw [funext h]
  exact across (fun x a b => sum3 (fun y => f x y a b))

theorem sum_if (p : Prop) [Decidable p] (f : Z → R) :
    sum3 (fun i => if p then f i else 0) = if p then sum3 f else 0 := by
  by_cases h : p
  · simp only [if_pos h]
  · simp only [if_neg h,sum3]; grind

theorem times_if (p : Prop) [Decidable p] (u v : R) :
    u * (if p then v else 0) = if p then u*v else 0 := by
  by_cases h : p
  · simp only [if_pos h]
  · simp only [if_neg h]; grind

theorem addLeft (x : Z) (f : Z → R) :
    sum3 (fun y => f (x+y)) = sum3 f := by
  have comm : ∀ x y : Z, x+y=y+x := by decide
  rw [show (fun y => f (x+y)) = (fun y => f (y+x)) from
      funext fun y => congrArg f (comm x y)]
  exact moved f x

theorem subLeft (x : Z) (f : Z → R) :
    sum3 (fun y => f (x-y)) = sum3 f := by
  rcases abc x with rfl|rfl|rfl <;> simp only [sum3,minus3] <;> grind

theorem subRight (x : Z) (f : Z → R) :
    sum3 (fun y => f (y-x)) = sum3 f := by
  rcases abc x with rfl|rfl|rfl <;> simp only [sum3,minus3] <;> grind

theorem affine (x y : Z) (f : Tab R) :
    sigma (fun i j => f (x+i) (y-j)) = sigma f := by
  simp only [sigma,subLeft]
  exact addLeft x (fun i => sum3 (f i))

end T9Fold
