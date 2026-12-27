import Folds
/-! Occurrence-labelled fresh products and disjoint readout events.
The finite sums are over all coordinates before the one global split. -/
open Lean.Grind Std Join T9 T9Fold
namespace T9Mask

inductive Supply (R : Type) where
 | leaf (w : Tab R)
 | pair (s t : Supply R)

variable {R : Type}

def Supply.layout : Supply R → Layout
 | .leaf _ => .single
 | .pair s t => .fork s.layout t.layout

def Supply.labels : Supply R → List (Tab R)
 | .leaf w => [w]
 | .pair s t => s.labels ++ t.labels

theorem Supply.width (s : Supply R) : s.layout.width = s.labels.length := by
  induction s with
  | leaf _ => rfl
  | pair s t ih jh => simp only [layout,Layout.width,labels,List.length_append,ih,jh]

def Supply.atLeaf : (s : Supply R) → Ix s.layout → Tab R
 | .leaf w, _ => w
 | .pair s _t, .inl i => s.atLeaf i
 | .pair _s t, .inr i => t.atLeaf i

theorem Supply.label_at (s : Supply R) (i : Ix s.layout) :
    s.labels[address s.layout i]? = some (s.atLeaf i) := by
  induction s with
  | leaf _ => rfl
  | pair s t ih jh =>
    cases i with
    | inl i =>
      have h := address_lt s.layout i
      rw [s.width] at h
      change (s.labels ++ t.labels)[address s.layout i]? = _
      rw [List.getElem?_append_left h]
      exact ih i
    | inr i =>
      change (s.labels ++ t.labels)[s.layout.width + address t.layout i]? = _
      rw [s.width,List.getElem?_append_right (by omega),Nat.add_sub_cancel_left]
      exact jh i

inductive Mark where
 | skip
 | x (i : Z)
 | y (j : Z)

def Mark.pass : Mark → Z → Z → Bool
 | .skip, _, _ => true
 | .x i, a, _ => decide (a=i)
 | .y j, _, b => decide (b=j)

abbrev Mask : Layout → Type
 | .empty => Unit
 | .single => Mark
 | .fork a b => Mask a × Mask b

def marker : (a : Layout) → Mask a → Ix a → Mark
 | .empty, _, i => nomatch i
 | .single, m, _ => m
 | .fork a _b, m, .inl i => marker a m.1 i
 | .fork _a b, m, .inr i => marker b m.2 i

def meets : (a : Layout) → Mask a → Vec a → Vec a → Bool
 | .empty, _, _, _ => true
 | .single, m, x, y => m.pass x y
 | .fork a b, m, x, y => meets a m.1 x.1 y.1 && meets b m.2 x.2 y.2

theorem meets_iff (a : Layout) (m : Mask a) (x y : Vec a) :
    meets a m x y = true ↔
      ∀ i, (marker a m i).pass (get a x i) (get a y i) = true := by
  induction a with
  | empty => exact ⟨fun _ i => (nomatch i), fun _ => rfl⟩
  | single => exact ⟨fun h _ => h, fun h => h ()⟩
  | fork a b ih jh =>
    rw [meets,Bool.and_eq_true,ih,jh]
    constructor
    · intro h i
      cases i with
      | inl i => exact h.1 i
      | inr i => exact h.2 i
    · intro h
      exact ⟨fun i => h (.inl i), fun i => h (.inr i)⟩

theorem disjoint {a : Layout} (m : Mask a) (i j : Ix a) (x y : Z)
    (h : marker a m i = .x x) (k : marker a m j = .y y) : i ≠ j := by
  intro e
  subst j
  rw [h] at k
  cases k

variable [Field R]

def keep (b : Bool) (v : R) : R := if b then v else 0

theorem keep_and (a b : Bool) (v : R) : keep (a && b) v = keep a (keep b v) := by
  cases a <;> cases b <;> rfl

theorem keep_move (a b : Bool) (v : R) : keep a (keep b v) = keep b (keep a v) := by
  cases a <;> cases b <;> rfl

theorem keep_x (i x y : Z) (v : R) :
    keep ((Mark.x i).pass x y) v = if x=i then v else 0 := by simp [Mark.pass,keep]

theorem keep_y (j x y : Z) (v : R) :
    keep ((Mark.y j).pass x y) v = if y=j then v else 0 := by simp [Mark.pass,keep]

def sumAll : (a : Layout) → (Vec a → Vec a → R) → R
 | .empty, f => f () ()
 | .single, f => sigma f
 | .fork a b, f => sumAll a (fun x y => sumAll b (fun u v => f (x,u) (y,v)))

theorem sumAll_scale (a : Layout) (c : R) (f : Vec a → Vec a → R) :
    sumAll a (fun x y => c * f x y) = c * sumAll a f := by
  induction a with
  | empty => rfl
  | single => exact sigma_scale c f
  | fork a b ih jh => simp only [sumAll, ih, jh]

def Supply.joint : (s : Supply R) → Vec s.layout → Vec s.layout → R
 | .leaf w, x, y => w x y
 | .pair s t, x, y => s.joint x.1 y.1 * t.joint x.2 y.2

def Supply.total : (s : Supply R) → (Vec s.layout → Vec s.layout → R) → R
 | .leaf w, f => sigma (fun x y => w x y * f x y)
 | .pair s t, f => s.total (fun x y => t.total (fun u v => f (x,u) (y,v)))

theorem Supply.total_sum (s : Supply R) (f : Vec s.layout → Vec s.layout → R) :
    s.total f = sumAll s.layout (fun x y => s.joint x y * f x y) := by
  induction s with
  | leaf _ => rfl
  | pair s t ih jh =>
    rw [total,ih]
    simp only [jh, layout,sumAll,joint,← sumAll_scale,Semiring.mul_assoc]

theorem Supply.total_zero (s : Supply R) : s.total (fun _ _ => 0) = 0 := by
  induction s with
  | leaf w => simp only [total,sigma,sum3]; grind
  | pair s t ih jh => simp only [total,jh,ih]

theorem Supply.total_keep (s : Supply R) (b : Bool) (f : Vec s.layout → Vec s.layout → R) :
    s.total (fun x y => keep b (f x y)) = keep b (s.total f) := by
  cases b
  · exact s.total_zero
  · rfl

theorem Supply.total_one (s : Supply R) (h : ∀ w ∈ s.labels, sigma w = 1) :
    s.total (fun _ _ => 1) = 1 := by
  induction s with
  | leaf w =>
    simp only [total,Semiring.mul_one]
    exact h w (by simp [labels])
  | pair s t ih jh =>
    have hs := ih (fun w hw => h w (by simp [labels,hw]))
    have ht := jh (fun w hw => h w (by simp [labels,hw]))
    simp only [total,ht,hs]

def fibre (s : Supply R) (b : Layout) (g h : Mat s.layout b) (m : Mask b) : R :=
  sumAll s.layout (fun x y =>
    if meets b m (applyMat _ b g x) (applyMat _ b h y) then s.joint x y else 0)

theorem fibre_total (s : Supply R) {b : Layout} (p : Split s.layout b) (m : Mask b) :
    fibre s b p.G p.H m =
      s.total (fun x y => keep (meets b m (p.g x) (p.h y)) 1) := by
  rw [Supply.total_sum]
  unfold fibre
  apply congrArg (sumAll s.layout)
  funext x y
  rw [p.applyG,p.applyH]
  simp only [keep,times_if,Semiring.mul_one]

end T9Mask
