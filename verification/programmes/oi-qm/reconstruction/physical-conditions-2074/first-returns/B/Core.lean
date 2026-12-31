/- Algebraic cores for lane B. Core Lean only. -/
open Lean.Grind

/-- An antisymmetric 3x3 matrix (0 p q; -p 0 r; -q -r 0) cannot satisfy J J^T = 1, over any field.
Used: rows 1,2,3 of unit length; rows 1,2 orthogonal. -/
theorem no_antisym_orthogonal3 {F : Type} [Field F] (p q r : F)
    (h1 : p*p + q*q = 1) (h2 : p*p + r*r = 1) (h3 : q*q + r*r = 1)
    (h12 : q*r = 0) : (1:F) = 0 := by
  grind

/-- weight, vector of A, vector of B -/
structure Item where
  w : Rat
  a : Rat × Rat × Rat
  b : Rat × Rat × Rat

def dot (u v : Rat × Rat × Rat) : Rat := u.1*v.1 + u.2.1*v.2.1 + u.2.2*v.2.2
def Good (i : Item) : Prop := 0 ≤ i.w ∧ dot i.a i.a ≤ 1 ∧ dot i.b i.b ≤ 1
def mass : List Item → Rat | [] => 0 | i :: l => i.w + mass l
/-- trace of the correlation tensor of the mixture -/
def tr : List Item → Rat | [] => 0 | i :: l => i.w * dot i.a i.b + tr l

theorem sq_nonneg' (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a := 0) (b := x) with h | h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have := Rat.mul_nonneg h' h'
    grind

theorem dot_ge (u v : Rat × Rat × Rat) (hu : dot u u ≤ 1) (hv : dot v v ≤ 1) : 0 ≤ 1 + dot u v := by
  have h1 := sq_nonneg' (u.1+v.1)
  have h2 := sq_nonneg' (u.2.1+v.2.1)
  have h3 := sq_nonneg' (u.2.2+v.2.2)
  unfold dot at *
  grind

/-- Any finite mixture of product vectors has correlation trace ≥ -(total weight). -/
theorem mixture_floor (l : List Item) (h : ∀ i ∈ l, Good i) : 0 ≤ mass l + tr l := by
  induction l with
  | nil => simp only [mass, tr]; grind
  | cons i l ih =>
    have hi := h i (by simp)
    have hl := ih (fun j hj => h j (by simp [hj]))
    have hd := Rat.mul_nonneg hi.1 (dot_ge i.a i.b hi.2.1 hi.2.2)
    simp only [mass, tr]
    grind

/-- The common-direction pair (tensor -1/2 identity, trace -3/2) is no mixture of products. -/
theorem common_direction_not_product (l : List Item) (h : ∀ i ∈ l, Good i) (hm : mass l = 1) :
    tr l ≠ -(3/2) := by
  have := mixture_floor l h
  intro e
  rw [hm, e] at this
  grind

/-- Broadcast identity. a, b unit vectors, r*r = 3 (r plays the role of sqrt 3), any commutative ring.
It shows  s*gap = square + 3*square  with s = 2+2 a.b and
gap = 2 + 2 a_z b_z - a_x b_x - a_y b_y - r (a_z + b_z). -/
theorem broadcast_identity {F : Type} [CommRing F] (r ax ay az bx b_y bz : F)
    (hr : r*r = 3) (ha : ax*ax+ay*ay+az*az = 1) (hb : bx*bx+b_y*b_y+bz*bz = 1) :
    (2+2*(ax*bx+ay*b_y+az*bz)) * (2+2*(az*bz)-ax*bx-ay*b_y-r*(az+bz))
      = (1+(ax*bx+ay*b_y+az*bz)-r*(az+bz))^2 + 3*(ax*b_y-ay*bx)^2 := by
  grind

#print axioms broadcast_identity
#print axioms no_antisym_orthogonal3
#print axioms mixture_floor
#print axioms common_direction_not_product
