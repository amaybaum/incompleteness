import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Projection geometry over ordered fields. The normalization used
   for separation is rational in the scores and the radius. -/
namespace SupportIntersection

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {A B r t d g : R}

def unit (d g : R) := 0 ≤ d ∧ 0 ≤ g ∧ d*d+g*g=1

def allBounds (A B r : R) := ∀ d g, unit d g → d*A+g*B ≤ r

/-- t is twice the operational tolerance. -/
def tested (A B t : R) := ∀ d g, unit d g → d*A+g*B ≤ 1+(1+d+g)*t

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem squareMono {x y : R} (h : 0 ≤ x) (k : x ≤ y) : x*x ≤ y*y := by
  have := mul_nonneg (show 0 ≤ y-x by grind) (show 0 ≤ y+x by grind)
  grind

theorem cancelSquare {x y : R} (k : x*x ≤ y*y) (h : 0 ≤ y) : x ≤ y := by
  by_cases p : y < x
  · have := mul_pos (show 0 < x-y by grind) (show 0 < x+y by grind)
    grind
  · grind

theorem components (h : unit d g) : d ≤ 1 ∧ g ≤ 1 := by
  have i := square g
  have j := square d
  unfold unit at h
  exact ⟨cancelSquare (by grind) (by grind),cancelSquare (by grind) (by grind)⟩

theorem axes (h : allBounds A B r) : A ≤ r ∧ B ≤ r := by
  have a := h 1 0 (by unfold unit; grind)
  have b := h 0 1 (by unfold unit; grind)
  grind

theorem project (pos : 0 < r) (h : A*A+B*B ≤ r*r) (u : d*d+g*g=1) :
    d*A+g*B ≤ r := by
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
  have i := square (A-d*r)
  have j := square (B-g*r)
  have k := congrArg (fun x => x*(r*r)) u
  grind

theorem contact (u : d*d+g*g=1) (h : A*A+B*B ≤ r*r)
    (eq : d*A+g*B=r) : A=d*r ∧ B=g*r := by
  have i := square (A-d*r)
  have j := square (B-g*r)
  have k := congrArg (fun x => x*(r*r)) u
  have l := congrArg (fun x => x*r) eq
  have x := cancelSquare (x := A-d*r) (y := 0) (by grind) (by grind)
  have y := cancelSquare (x := d*r-A) (y := 0) (by grind) (by grind)
  have z := cancelSquare (x := B-g*r) (y := 0) (by grind) (by grind)
  have w := cancelSquare (x := g*r-B) (y := 0) (by grind) (by grind)
  grind

theorem normalize {x y : R} (p : 0 ≤ x) (q : 0 < y) (k : x ≤ y) :
    ∃ d g, unit d g ∧ (x*x+y*y)*d=2*x*y ∧ (x*x+y*y)*g=y*y-x*x := by
  let m := x*x+y*y
  have hm : 0 < m := by
    have i := square x
    have j := mul_pos q q
    unfold m
    grind
  let d := 2*x*y/m
  let g := (y*y-x*x)/m
  have a : m*d=2*x*y := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt hm)
  have b : m*g=y*y-x*x := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt hm)
  refine ⟨d,g,⟨?_,?_,?_⟩,a,b⟩
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left hm).mp
    have := mul_nonneg p (show 0 ≤ y by grind)
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left hm).mp
    have := squareMono p k
    grind
  · have t : m*m*(d*d+g*g) = m*m := by
      calc
        _ = m*d*(m*d)+m*g*(m*g) := by grind
        _ = m*m := by rw [a,b]; unfold m; grind
    have h := mul_pos hm hm
    have left := (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
      (show m*m*(d*d+g*g) ≤ m*m*1 by grind)
    have right := (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
      (show m*m*1 ≤ m*m*(d*d+g*g) by grind)
    grind

theorem separation (hr : 0 < r) (a : 0 ≤ A) (b : 0 ≤ B) (k : A ≤ r)
    (excess : r*r < A*A+B*B) :
    ∃ d g, unit d g ∧ r < d*A+g*B := by
  have y : 0 < r+B := by grind
  obtain ⟨d,g,u,p,q⟩ := normalize a y (by grind)
  let m := A*A+(r+B)*(r+B)
  have id : m*(d*A+g*B-r)=(r+B)*(A*A+B*B-r*r) := by
    have x := congrArg (fun z => z*A) p
    have z := congrArg (fun z => z*B) q
    unfold m
    grind
  have n := mul_pos y (show 0 < A*A+B*B-r*r by grind)
  have h : 0 < m := by
    have l := mul_pos y y
    have i := square A
    unfold m
    grind
  exact ⟨d,g,u,(Field.IsOrdered.mul_lt_mul_iff_of_pos_left h).mp (by grind)⟩

def size [DecidableLE R] (x : R) := if 0 ≤ x then x else -x

def positive [DecidableLE R] (x : R) := if 0 ≤ x then x else 0

variable [DecidableLE R]

def rounded (A B t : R) :=
  positive (A-t)*positive (A-t)+positive (B-t)*positive (B-t) ≤ (1+t)*(1+t)

theorem clipped (x : R) : 0 ≤ positive x ∧ x ≤ positive x := by
  unfold positive
  split <;> grind

theorem clippedAxes (p : 0 < r) (h : A ≤ r) : positive A*positive A ≤ r*r := by
  apply squareMono (clipped A).1
  unfold positive
  split <;> grind

theorem toCircle (hr : 0 < r) (h : allBounds A B r) :
    positive A*positive A+positive B*positive B ≤ r*r := by
  obtain ⟨a,b⟩ := axes h
  by_cases x : 0 ≤ A
  · by_cases y : 0 ≤ B
    · unfold positive
      rw [if_pos x,if_pos y]
      by_cases e : r*r < A*A+B*B
      · obtain ⟨d,g,u,p⟩ := separation hr x y a e
        have j := h d g u
        grind
      · grind
    · have i := clippedAxes hr a
      have k : positive B=0 := if_neg y
      rw [k]
      grind
  · have i := clippedAxes hr b
    have k : positive A=0 := if_neg x
    rw [k]
    grind

theorem fromCircle (hr : 0 < r) (h : positive A*positive A+positive B*positive B ≤ r*r) :
    allBounds A B r := by
  intro d g u
  have a := mul_le_mul_of_nonneg_left (clipped A).2 u.1
  have b := mul_le_mul_of_nonneg_left (clipped B).2 u.2.1
  have c := project hr h u.2.2
  grind

theorem toRounded (ht : 0 ≤ t) (h : tested A B t) : rounded A B t := by
  apply toCircle (show 0 < 1+t by grind)
  intro d g u
  have k := h d g u
  grind

theorem fromRounded (ht : 0 ≤ t) (h : rounded A B t) : tested A B t := by
  intro d g u
  have k := fromCircle (show 0 < 1+t by grind) h d g u
  grind

theorem magnitude (x : R) : 0 ≤ size x ∧ size x*size x=x*x ∧ positive (size x-0)=size x := by
  unfold positive size
  split <;> split <;> grind

theorem exactNecessity (h : tested (size A) (size B) 0) : A*A+B*B ≤ 1 := by
  have k := toRounded (by grind) h
  unfold rounded at k
  rw [(magnitude A).2.2,(magnitude B).2.2,(magnitude A).2.1,(magnitude B).2.1] at k
  grind

theorem exactSufficiency (h : A*A+B*B ≤ 1) : tested (size A) (size B) 0 := by
  apply fromRounded (by grind)
  unfold rounded
  rw [(magnitude A).2.2,(magnitude B).2.2,(magnitude A).2.1,(magnitude B).2.1]
  grind

theorem translated (x : R) (h : t ≤ x) : positive (x-t)=x-t :=
  if_pos (by grind)

omit [DecidableLE R] in
theorem rootLocation {z : R} (a : 0 ≤ A) (b : 0 ≤ B) (x : A ≤ 1) (y : B ≤ 1)
    (outside : 1 ≤ A*A+B*B) (p : 0 ≤ z) (q : z*z=2*(1+A)*(1+B)) :
    0 ≤ 1+A+B-z ∧ 1+A+B-z ≤ A ∧ 1+A+B-z ≤ B := by
  have i := mul_nonneg (show 0 ≤ 1+A by grind) (show 0 ≤ 1+2*B-A by grind)
  have j := mul_nonneg (show 0 ≤ 1+B by grind) (show 0 ≤ 1+2*A-B by grind)
  have k := cancelSquare (x := z) (y := 1+A+B) (by grind) (by grind)
  have u := cancelSquare (x := 1+A) (by grind) p
  have v := cancelSquare (x := 1+B) (by grind) p
  grind

theorem thresholdNecessary {z : R} (a : 0 ≤ A) (b : 0 ≤ B) (x : A ≤ 1) (y : B ≤ 1)
    (outside : 1 ≤ A*A+B*B) (p : 0 ≤ z) (q : z*z=2*(1+A)*(1+B))
    (ht : 0 ≤ t) (h : tested A B t) : 1+A+B-z ≤ t := by
  by_cases k : t < 1+A+B-z
  · obtain ⟨i,j,l⟩ := rootLocation a b x y outside p q
    have r := toRounded ht h
    unfold rounded at r
    rw [translated A (by grind), translated B (by grind)] at r
    have s := cancelSquare (x := 1+A+B-t) (by grind) p
    grind
  · grind

theorem thresholdSufficient {z : R} (a : 0 ≤ A) (b : 0 ≤ B) (x : A ≤ 1) (y : B ≤ 1)
    (outside : 1 ≤ A*A+B*B) (p : 0 ≤ z) (q : z*z=2*(1+A)*(1+B))
    (ok : 1+A+B-z ≤ t) : tested A B t := by
  obtain ⟨i,j,l⟩ := rootLocation a b x y outside p q
  have r : rounded A B (1+A+B-z) := by
    unfold rounded
    rw [translated A j,translated B l]
    grind
  intro d g u
  have k := fromRounded i r d g u
  have nd := u.1
  have ng := u.2.1
  have m := mul_le_mul_of_nonneg_left ok (show 0 ≤ 1+d+g by grind)
  grind

/-- Every positive coordinate excess may be read on the same approximation scale. -/
def dense (S : R → R → Prop) :=
  ∀ d g, unit d g → ∀ e, 0 < e → ∃ x y, S x y ∧
    -e ≤ d-x ∧ d-x ≤ e ∧ -e ≤ g-y ∧ g-y ≤ e

theorem productError {e u : R} (a : -e ≤ u) (b : u ≤ e) (x : R) :
    u*x ≤ e*size x := by
  unfold size
  split
  · next h => exact mul_le_mul_of_nonneg_right b h
  · next h =>
    have := mul_nonneg (show 0 ≤ e+u by grind) (show 0 ≤ -x by grind)
    grind

theorem density {S : R → R → Prop} (close : dense S)
    (h : ∀ d g, S d g → d*A+g*B ≤ r) : allBounds A B r := by
  intro d g u
  by_cases k : r < d*A+g*B
  · let m := 1+size A+size B
    have pos : 0 < m := by
      have a := (magnitude A).1
      have b := (magnitude B).1
      unfold m
      grind
    let e := (d*A+g*B-r)/m
    have eq : m*e=d*A+g*B-r := by
      rw [CommSemiring.mul_comm]
      exact Field.div_mul_cancel (Preorder.ne_of_gt pos)
    have p : 0 < e := (Field.IsOrdered.mul_lt_mul_iff_of_pos_left pos).mp (by grind)
    obtain ⟨x,y,i,a,b,c,f⟩ := close d g u e p
    have w := h x y i
    have v := productError a b A
    have z := productError c f B
    unfold m at eq
    grind
  · grind

theorem denseNecessity {S : R → R → Prop} (close : dense S) (ht : 0 ≤ t)
    (h : ∀ d g, S d g → d*A+g*B ≤ 1+(1+d+g)*t) : rounded A B t := by
  apply toCircle (show 0 < 1+t by grind)
  apply density close
  intro d g u
  have k := h d g u
  grind

/- Finite menus with an omitted normal permit an excess in that direction.
    Include both coordinate normals to impose the score square. -/
omit [DecidableLE R] in
theorem strictMargin (u : unit A B) (v : unit d g) (absent : ¬(A=d ∧ B=g)) :
    0 ≤ d*A+g*B ∧ d*A+g*B < 1 := by
  have k := project (r := (1:R)) (by grind) (A := A) (B := B) (by have := u.2.2; grind) v.2.2
  have i := mul_nonneg v.1 u.1
  have j := mul_nonneg v.2.1 u.2.1
  by_cases q : d*A+g*B=1
  · have z := contact v.2.2 (A := A) (B := B) (by have := u.2.2; grind) q
    grind
  · grind

omit [DecidableLE R] in
theorem finiteStep (u : unit A B) (L : List (R × R))
    (ok : ∀ w ∈ L, unit w.1 w.2 ∧ ¬(A=w.1 ∧ B=w.2)) :
    ∃ e, 0 < e ∧ ∀ w ∈ L, e ≤ 1-(w.1*A+w.2*B) := by
  induction L with
  | nil => exact ⟨1,by grind,by simp⟩
  | cons p L ih =>
    obtain ⟨e,h,k⟩ := ih (fun w i => ok w (by simp [i]))
    obtain ⟨v,n⟩ := ok p (by simp)
    have hp := (strictMargin u v n).2
    by_cases z : e ≤ 1-(p.1*A+p.2*B)
    · exact ⟨e,h,by intro w i; rcases List.mem_cons.mp i with rfl|j; exact z; exact k _ j⟩
    · refine ⟨1-(p.1*A+p.2*B),by grind,?_⟩
      intro w i
      rcases List.mem_cons.mp i with rfl | j
      · grind
      · have t := k w j
        grind

omit [DecidableLE R] in
theorem finiteGap (u : unit A B) (L : List (R × R))
    (ok : ∀ w ∈ L, unit w.1 w.2 ∧ ¬(A=w.1 ∧ B=w.2)) :
    ∃ r, 1 < r ∧ 1 < (r*A)*(r*A)+(r*B)*(r*B) ∧
      ∀ w ∈ L, w.1*(r*A)+w.2*(r*B) ≤ 1 := by
  obtain ⟨e,p,k⟩ := finiteStep u L ok
  refine ⟨1+e,by grind,?_,?_⟩
  · have i := congrArg (fun x => (1+e)*(1+e)*x) u.2.2
    have j := square e
    grind
  · intro w i
    have a := k w i
    obtain ⟨v,n⟩ := ok w i
    have b := (strictMargin u v n).1
    have c := mul_le_mul_of_nonneg_right a b
    have x := square (1-(w.1*A+w.2*B))
    grind

omit [DecidableLE R] in
theorem fourMiss (R : Type) [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] :
    let B : R := 1/5
    12/13+5/13*B=1 ∧ 4/5+3/5*B ≤ 1 ∧ 3/5+4/5*B ≤ 1 ∧ 5/13+12/13*B ≤ 1 ∧
      unit (24/25:R) (7/25) ∧ 1 < 24/25+7/25*B := by
  dsimp only [unit]
  grind

omit [DecidableLE R] in
theorem oneSidedControl (R : Type) [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] :
    tested (-1:R) (-1) 0 ∧ 1 < (-1:R)*(-1)+(-1)*(-1) := by
  refine ⟨?_,by grind⟩
  intro d g u
  unfold unit at u
  grind

theorem radiusCap {q : R} (p : 0 ≤ q) (two : q*q=2) (ht : 0 ≤ t)
    (a : 0 ≤ A) (b : 0 ≤ B) (h : tested A B t) :
    A*A+B*B ≤ (1+t+q*t)*(1+t+q*t) := by
  let x := positive (A-t)
  let y := positive (B-t)
  have c : x*x+y*y ≤ (1+t)*(1+t) := toRounded ht h
  have r := square (x-y)
  have s := congrArg (fun z => z*((1+t)*(1+t))) two
  have l : x+y ≤ q*(1+t) := cancelSquare (by grind) (mul_nonneg p (by grind))
  have i : A*A ≤ (x+t)*(x+t) := squareMono a (by have := (clipped (A-t)).2; unfold x; grind)
  have j : B*B ≤ (y+t)*(y+t) := squareMono b (by have := (clipped (B-t)).2; unfold y; grind)
  have k := mul_le_mul_of_nonneg_right l ht
  have w := congrArg (fun z => z*(t*t)) two
  grind

theorem diagonal {q : R} (p : 0 ≤ q) (two : q*q=2) (ht : 0 ≤ t) :
    ∃ x, 0 ≤ x ∧ tested x x t ∧ x*x+x*x=(1+t+q*t)*(1+t+q*t) := by
  let x := t+q*(1+t)/2
  have s := congrArg (fun z => z*((1+t)*(1+t))) two
  have w := congrArg (fun z => z*(t*t)) two
  have i := mul_nonneg p (show 0 ≤ 1+t by grind)
  have l : t ≤ x := by unfold x; grind
  refine ⟨x,by grind,?_,?_⟩
  · apply fromRounded ht
    unfold rounded
    rw [translated x l]
    unfold x
    grind
  · unfold x
    grind

theorem sharpRadius {q : R} (p : 0 ≤ q) (two : q*q=2) (ht : 0 ≤ t) :
    ∃ x, 0 ≤ x ∧ x ≤ 1 ∧ tested x x t ∧
      (x*x+x*x=2 ∨ x*x+x*x=(1+t+q*t)*(1+t+q*t)) ∧
      ∀ A B, 0 ≤ A → A ≤ 1 → 0 ≤ B → B ≤ 1 → tested A B t → A*A+B*B ≤ x*x+x*x := by
  obtain ⟨x,a,h,k⟩ := diagonal p two ht
  by_cases l : x ≤ 1
  · refine ⟨x,a,l,h,Or.inr k,?_⟩
    intro A B m _ n _ u
    rw [k]
    exact radiusCap p two ht m n u
  · refine ⟨1,by grind,by grind,?_,Or.inl (by grind),?_⟩
    · intro d g u
      have i := mul_le_mul_of_nonneg_left (show 1 ≤ x by grind) u.1
      have j := mul_le_mul_of_nonneg_left (show 1 ≤ x by grind) u.2.1
      have v := h d g u
      grind
    · intro A B m n i j _
      have r := squareMono m n
      have s := squareMono i j
      grind

#check unit
#print axioms unit
#check allBounds
#print axioms allBounds
#check tested
#print axioms tested
#check square
#print axioms square
#check squareMono
#print axioms squareMono
#check cancelSquare
#print axioms cancelSquare
#check components
#print axioms components
#check axes
#print axioms axes
#check project
#print axioms project
#check contact
#print axioms contact
#check normalize
#print axioms normalize
#check separation
#print axioms separation
#check size
#print axioms size
#check positive
#print axioms positive
#check rounded
#print axioms rounded
#check clipped
#print axioms clipped
#check clippedAxes
#print axioms clippedAxes
#check toCircle
#print axioms toCircle
#check fromCircle
#print axioms fromCircle
#check toRounded
#print axioms toRounded
#check fromRounded
#print axioms fromRounded
#check magnitude
#print axioms magnitude
#check exactNecessity
#print axioms exactNecessity
#check exactSufficiency
#print axioms exactSufficiency
#check translated
#print axioms translated
#check rootLocation
#print axioms rootLocation
#check thresholdNecessary
#print axioms thresholdNecessary
#check thresholdSufficient
#print axioms thresholdSufficient
#check dense
#print axioms dense
#check productError
#print axioms productError
#check density
#print axioms density
#check denseNecessity
#print axioms denseNecessity
#check strictMargin
#print axioms strictMargin
#check finiteStep
#print axioms finiteStep
#check finiteGap
#print axioms finiteGap
#check fourMiss
#print axioms fourMiss
#check oneSidedControl
#print axioms oneSidedControl
#check radiusCap
#print axioms radiusCap
#check diagonal
#print axioms diagonal
#check sharpRadius
#print axioms sharpRadius

end SupportIntersection
