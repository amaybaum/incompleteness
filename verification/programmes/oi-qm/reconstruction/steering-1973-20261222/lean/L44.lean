import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Each Alice outcome has one probability and two conditional Bob means.
   The two alternative means are a pair of numbers, not joint outcomes. -/
namespace ConditionalBell

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b x y w h σ t A B : R} {z : R × R × R}
  {r s : Bool → R × R × R}

def sign (a : R) := a*a=1
def disk (x y : R) := x*x+y*y ≤ 1

def branch (z : R × R × R) :=
  0 ≤ z.1 ∧ (0 < z.1 → disk z.2.1 z.2.2)

def row (r : Bool → R × R × R) :=
  branch (r true) ∧ branch (r false) ∧ (r true).1+(r false).1=1

def mx (r : Bool → R × R × R) :=
  (r true).1*(r true).2.1+(r false).1*(r false).2.1

def mz (r : Bool → R × R × R) :=
  (r true).1*(r true).2.2+(r false).1*(r false).2.2

def invisible (r s : Bool → R × R × R) := mx r=mx s ∧ mz r=mz s

def term (a h : R) (z : R × R × R) := z.1*(a*(z.2.1+h*z.2.2))

def value (h : R) (r : Bool → R × R × R) :=
  term 1 h (r true)+term (-1) h (r false)

def score (r s : Bool → R × R × R) := value 1 r+value (-1) s

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {x y : R} : x*y=0 ↔ x=0 ∨ y=0 := by
  grind

theorem choices (g : sign a) : a=1 ∨ a= -1 := by
  have n : (a-1)*(a+1)=0 := by unfold sign at g; grind
  rw [zeroProduct] at n
  grind

theorem support (p : 0 < w) (k : a*a+b*b=w*w) (u : disk x y) :
    a*x+b*y ≤ w ∧ (a*x+b*y=w ↔ w*x=a ∧ w*y=b) := by
  have n := mul_le_mul_of_nonneg_left u (square w)
  have i := square (w*x-a)
  have j := square (w*y-b)
  have l := (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    (show w*(a*x+b*y) ≤ w*w by grind)
  refine ⟨l,?_⟩
  constructor
  · intro e
    have r := congrArg (fun t => w*t) e
    have d : (w*x-a)*(w*x-a)=0 := by grind
    have f : (w*y-b)*(w*y-b)=0 := by grind
    rw [zeroProduct] at d f
    grind
  · rintro ⟨r,s⟩
    have d : w*(a*x+b*y-w)=0 := by
      calc
        _ = a*(w*x)+b*(w*y)-w*w := by grind
        _ = 0 := by rw [r,s]; grind
    rw [zeroProduct] at d
    grind

def aligned (w a b : R) (z : R × R × R) :=
  w*z.1*z.2.1=z.1*a ∧ w*z.1*z.2.2=z.1*b

theorem weighted (p : 0 < w) (k : a*a+b*b=w*w) (u : branch z) :
    z.1*(a*z.2.1+b*z.2.2) ≤ w*z.1 ∧
    (z.1*(a*z.2.1+b*z.2.2)=w*z.1 ↔ aligned w a b z) := by
  by_cases j : 0 < z.1
  · obtain ⟨n,e⟩ := support p k (u.2 j)
    have c := mul_le_mul_of_nonneg_left n u.1
    have cancel (x y : R) : z.1*x=z.1*y ↔ x=y := by
      have i : z.1*(x-y)=0 ↔ z.1=0 ∨ x-y=0 := zeroProduct
      grind
    have r := cancel (a*z.2.1+b*z.2.2) w
    have s := cancel (w*z.2.1) a
    have t := cancel (w*z.2.2) b
    unfold aligned
    grind
  · have n := u.1
    have e : z.1=0 := by grind
    unfold aligned
    rw [e]
    grind

def saturated (w σ h : R) (r : Bool → R × R × R) :=
  aligned w σ (σ*h) (r true) ∧ aligned w (-σ) (-σ*h) (r false)

theorem rowBound (p : 0 < w) (k : w*w=2) (v : sign σ) (g : sign h) (u : row r) :
    σ*value h r ≤ w ∧ (σ*value h r=w ↔ saturated w σ h r) := by
  have b : σ*σ+(σ*h)*(σ*h)=w*w := by
    unfold sign at *
    have z := congrArg (fun t => t*(σ*σ)) g
    grind
  have i := weighted p b u.1
  have j := weighted p (show (-σ)*(-σ)+(-σ*h)*(-σ*h)=w*w by grind) u.2.1
  have m := congrArg (fun t => w*t) u.2.2
  unfold saturated value term
  grind

theorem tsirelson (p : 0 < w) (k : w*w=2) (v : sign σ) (u : row r) (j : row s) :
    σ*score r s ≤ 2*w ∧
    (σ*score r s=2*w ↔ saturated w σ 1 r ∧ saturated w σ (-1) s) := by
  have l := rowBound p k v (show sign 1 by unfold sign; grind) u
  have m := rowBound p k v (show sign (-1) by unfold sign; grind) j
  unfold score
  grind

def bias (r : Bool → R × R × R) := (r true).1-(r false).1

theorem means (m : saturated w σ h r) :
    w*mx r=σ*bias r ∧ w*mz r=σ*bias r*h := by
  unfold saturated aligned at m
  unfold mx mz bias
  grind

theorem unbiased (v : sign σ) (u : row r) (j : row s) (n : invisible r s)
    (i : saturated w σ 1 r) (l : saturated w σ (-1) s) :
    (r true).1=1/2 ∧ (r false).1=1/2 ∧ (s true).1=1/2 ∧ (s false).1=1/2 := by
  have a := means i
  have b := means l
  have c := choices v
  have d := u.2.2
  have e := j.2.2
  unfold invisible at n
  unfold bias at a b
  rcases c with z | z <;> rw [z] at a b <;> grind

def ray (w σ h : R) : R × R × R := (1/2,σ*w/2,σ*h*w/2)

def ideal (w σ h : R) (plus : Bool) :=
  if plus then ray w σ h else ray w (-σ) h

theorem fixed (k : w*w=2) (q : z.1=1/2) (l : aligned w σ (σ*h) z) :
    z=ray w σ h := by
  obtain ⟨a,b⟩ := l
  rw [q] at a b
  have i := congrArg (fun x => w*x) a
  have j := congrArg (fun x => w*x) b
  have u := congrArg (fun x => x*z.2.1) k
  have v := congrArg (fun x => x*z.2.2) k
  exact Prod.ext q (Prod.ext (by dsimp [ray]; grind) (by dsimp [ray]; grind))

theorem idealRow (k : w*w=2) (v : sign σ) (g : sign h) :
    row (ideal w σ h) ∧ saturated w σ h (ideal w σ h) ∧
    mx (ideal w σ h)=0 ∧ mz (ideal w σ h)=0 := by
  have s := choices v
  have t := choices g
  simp only [row,branch,disk,saturated,aligned,mx,mz,ideal,ray,if_true,Bool.false_eq_true,if_false]
  rcases s with i | i <;> rcases t with j | j <;> rw [i,j] <;>
    refine ⟨?_,?_,?_,?_⟩ <;> grind

theorem canonical (p : 0 < w) (k : w*w=2) (v : sign σ)
    (u : row r) (j : row s) (n : invisible r s) :
    σ*score r s=2*w ↔ r=ideal w σ 1 ∧ s=ideal w σ (-1) := by
  rw [(tsirelson p k v u j).2]
  constructor
  · rintro ⟨i,l⟩
    obtain ⟨a,b,c,d⟩ := unbiased v u j n i l
    constructor
    · funext e
      cases e
      · exact fixed k b i.2
      · exact fixed k a i.1
    · funext e
      cases e
      · exact fixed k d l.2
      · exact fixed k c l.1
  · rintro ⟨i,l⟩
    rw [i,l]
    exact ⟨(idealRow k v (by unfold sign; grind)).2.1,
      (idealRow k v (by unfold sign; grind)).2.1⟩

/-- Joint cell masses for the two Bob settings, evaluated at sign b. -/
def cells (b : R) (z : R × R × R) :=
  (z.1*(1+b*z.2.1)/2,z.1*(1+b*z.2.2)/2)

theorem idealCells (w σ h b : R) : cells b (ray w σ h)=
    ((1+b*σ*w/2)/4,(1+b*σ*h*w/2)/4) := by
  unfold cells ray
  exact Prod.ext (by dsimp; grind) (by dsimp; grind)

/-- Parameter t controls the reward for guessing Alice's sign. -/
def lengths (t A B : R) :=
  0 ≤ t ∧ t ≤ 1 ∧ 0 < A ∧ 0 < B ∧
    A*A=1+(1-t)*(1-t) ∧ B*B=1+(1+t)*(1+t)

def cap (A B k : R) := ((1+k)*A+(1-k)*B)/2

def guess (g : R) (r : Bool → R × R × R) :=
  ((1+g)*(r true).1+(1-g)*(r false).1)/2

def accuracy (g i : R) (r s : Bool → R × R × R) :=
  (guess g r+guess i s)/2

variable {g i l n : R}

theorem capLength (k : lengths t A B) (u : sign a) (v : sign g) :
    0 < cap A B (a*g) ∧
    cap A B (a*g)*cap A B (a*g)=2-2*t*a*g+t*t := by
  have m := choices u
  have y := choices v
  unfold cap lengths at *
  rcases m with r | r <;> rcases y with s | s <;> rw [r,s] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem normShift (u : sign a) (v : sign h) (p : sign σ)
    (d : l*l+n*n=1) (j : l+h*n=g) (t : R) :
    σ*(a-t*l)*(σ*(a-t*l))+σ*(a*h-t*n)*(σ*(a*h-t*n))=2-2*t*a*g+t*t := by
  unfold sign at *
  calc
    _ = σ*σ*((a-t*l)*(a-t*l)+(a*h-t*n)*(a*h-t*n)) := by grind
    _ = σ*σ*(a*a*(1+h*h)-2*t*a*(l+h*n)+t*t*(l*l+n*n)) := by grind
    _ = _ := by rw [p,u,v,j,d]; grind

theorem branchShift (k : lengths t A B) (u : sign a) (v : sign h) (p : sign σ)
    (b : sign g) (d : l*l+n*n=1) (j : l+h*n=g) (q : branch z) :
    σ*term a h z-σ*t*(l*(z.1*z.2.1)+n*(z.1*z.2.2)) ≤ z.1*cap A B (a*g) := by
  obtain ⟨m,y⟩ := capLength k u b
  have w := weighted m ((normShift u v p d j t).trans y.symm) q
  unfold term
  grind

theorem rowShift (k : lengths t A B) (v : sign h) (p : sign σ)
    (b : sign g) (d : l*l+n*n=1) (j : l+h*n=g) (q : row r) :
    σ*value h r-σ*t*(l*mx r+n*mz r) ≤ guess g r*A+(1-guess g r)*B := by
  have x := branchShift k (show sign 1 by unfold sign; grind) v p b d j q.1
  have y := branchShift k (show sign (-1) by unfold sign; grind) v p b d j q.2.1
  have m := congrArg (fun x => x*B) q.2.2
  unfold value mx mz guess cap at *
  grind

theorem axes (u : sign g) (v : sign i) :
    let l := (g-i)/2
    let n := (g+i)/2
    l*l+n*n=1 ∧ l+1*n=g ∧ -l*(-l)+ -n*(-n)=1 ∧ -l+(-1)*(-n)=i := by
  unfold sign at *
  dsimp only
  grind

theorem shifted (k : lengths t A B) (p : sign σ)
    (u : sign g) (v : sign i) (x : row r) (y : row s) :
    σ*score r s ≤ 2*(accuracy g i r s*A+(1-accuracy g i r s)*B)+
      σ*t*((g-i)/2*(mx r-mx s)+(g+i)/2*(mz r-mz s)) := by
  obtain ⟨a,b,c,d⟩ := axes u v
  have m := rowShift k (show sign 1 by unfold sign; grind) p u a b x
  have n := rowShift k (show sign (-1) by unfold sign; grind) p v c d y
  unfold score accuracy
  grind

theorem prediction (k : lengths t A B) (p : sign σ)
    (u : sign g) (v : sign i) (x : row r) (y : row s) (o : invisible r s) :
    σ*score r s ≤ 2*(accuracy g i r s*A+(1-accuracy g i r s)*B) := by
  have j := shifted k p u v x y
  rw [o.1,o.2] at j
  grind

variable {I : Type}

def total (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | i :: tail => f i + total tail f

theorem pool (σ : R) (xs : List I)
    (q S G : I → R) (u : ∀ j, 0 ≤ q j)
    (v : ∀ j, σ*S j ≤ 2*(G j*A+(1-G j)*B)) :
    σ*total xs (fun j => q j*S j) ≤
      2*(total xs (fun j => q j*G j)*A+
        (total xs q-total xs (fun j => q j*G j))*B) := by
  induction xs with
  | nil => simp only [total]; grind
  | cons j ys ih =>
    have m := mul_le_mul_of_nonneg_left (v j) (u j)
    simp only [total]
    grind

theorem refined (k : lengths t A B) (p : sign σ) (xs : List I)
    (q g i : I → R) (r s : I → Bool → R × R × R)
    (m : total xs q=1) (u : ∀ j, 0 ≤ q j)
    (a : ∀ j, sign (g j)) (b : ∀ j, sign (i j))
    (x : ∀ j, row (r j)) (y : ∀ j, row (s j)) (o : ∀ j, invisible (r j) (s j)) :
    let G := total xs (fun j => q j*accuracy (g j) (i j) (r j) (s j))
    σ*total xs (fun j => q j*score (r j) (s j)) ≤ 2*(G*A+(1-G)*B) := by
  have j := pool σ xs q (fun j => score (r j) (s j))
    (fun j => accuracy (g j) (i j) (r j) (s j)) u
    (fun j => prediction k p (a j) (b j) (x j) (y j) (o j))
  rw [m] at j
  exact j

/- Sharpness for each supporting inequality with two positive guesses. -/

variable {p : R}

def tilted (p x y t h : R) (plus : Bool) : R × R × R :=
  if plus then (p,x,h*(1-t)*x) else (1-p,-y,-h*(1+t)*y)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem unitScaled (v : sign h) (k : A*A=1+l*l) (u : A*x=1) :
    x*x+(h*l*x)*(h*l*x)=1 ∧ A=x+l*l*x := by
  unfold sign at v
  constructor
  · calc
      _ = (1+h*h*l*l)*x*x := by grind
      _ = (A*x)*(A*x) := by rw [v]; have j := congrArg (fun z => z*x*x) k; grind
      _ = 1 := by rw [u]; grind
  · calc
      _ = A*(A*x) := by rw [u]; grind
      _ = A*A*x := by grind
      _ = _ := by rw [k]; grind

theorem balance (k : lengths t A B) (u : A*x=1) (v : B*y=1) :
    ∃ p, 1/2 ≤ p ∧ p ≤ 1 ∧ p*(1-t)*x=(1-p)*(1+t)*y := by
  obtain ⟨n,l,a,b,r,s⟩ := k
  let L := (1+t)*A
  let H := (1-t)*B
  have m : 0 < L := mul_pos (by grind) a
  have q : 0 ≤ H := mul_nonneg (by grind) (by grind)
  have f : L*L-H*H=4*t := by
    calc
      _ = (1+t)*(1+t)*(A*A)-(1-t)*(1-t)*(B*B) := by unfold L H; grind
      _ = _ := by rw [r,s]; grind
  have d : 0 < L+H := by grind
  have i : H ≤ L := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left d).mp
    grind
  let p := L/(L+H)
  have g : p*(L+H)=L := Field.div_mul_cancel (Preorder.ne_of_gt d)
  have j : (1-p)*(L+H)=H := by grind
  refine ⟨p,(Field.IsOrdered.mul_le_mul_iff_of_pos_left d).mp (by grind),
    (Field.IsOrdered.mul_le_mul_iff_of_pos_left d).mp (by grind),?_⟩
  have o : (L+H)*(p*(1-t)*x-(1-p)*(1+t)*y)=0 := by
    calc
      _ = (p*(L+H))*(1-t)*x-((1-p)*(L+H))*(1+t)*y := by grind
      _ = (1+t)*(1-t)*(A*x)-(1-t)*(1+t)*(B*y) := by rw [g,j]; unfold L H; grind
      _ = _ := by rw [u,v]; grind
  rw [zeroProduct] at o
  grind

theorem model (k : lengths t A B) (u : A*x=1) (v : B*y=1)
    (a : 1/2 ≤ p) (b : p ≤ 1) (e : p*(1-t)*x=(1-p)*(1+t)*y) (d : sign h) :
    row (tilted p x y t h) ∧ guess 1 (tilted p x y t h)=p ∧
    mx (tilted p x y t h)=p*x-(1-p)*y ∧ mz (tilted p x y t h)=0 ∧
    value h (tilted p x y t h)=p*A+(1-p)*B := by
  obtain ⟨_,_,_,_,r,s⟩ := k
  obtain ⟨i,j⟩ := unitScaled d r u
  obtain ⟨l,m⟩ := unitScaled d s v
  simp only [row,branch,disk,guess,mx,mz,value,term,tilted,if_true,Bool.false_eq_true,if_false]
  refine ⟨?_,by grind,by grind,?_,?_⟩
  · refine ⟨⟨by grind,fun _ => by grind⟩,⟨by grind,fun _ => by grind⟩,by grind⟩
  · have f := congrArg (fun z => h*z) e
    grind
  · calc
      _ = p*(1+h*h*(1-t))*x+(1-p)*(1+h*h*(1+t))*y := by grind
      _ = p*A+(1-p)*B+t*(p*(1-t)*x-(1-p)*(1+t)*y) := by
        unfold sign at d
        rw [d,j,m]
        grind
      _ = _ := by rw [e]; grind

theorem attained (k : lengths t A B) :
    ∃ r s, row r ∧ row s ∧ invisible r s ∧
      1/2 ≤ guess 1 r ∧ 1/2 ≤ guess 1 s ∧
      score r s=2*(accuracy 1 1 r s*A+(1-accuracy 1 1 r s)*B) := by
  have x : A*(1/A)=1 := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt k.2.2.1)
  have y : B*(1/B)=1 := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt k.2.2.2.1)
  obtain ⟨p,a,b,e⟩ := balance k x y
  obtain ⟨r,i,j,l,m⟩ := model k x y a b e (show sign 1 by unfold sign; grind)
  obtain ⟨s,f,g,u,v⟩ := model k x y a b e (show sign (-1) by unfold sign; grind)
  refine ⟨_,_,r,s,⟨j.trans g.symm,l.trans u.symm⟩,by rw [i]; exact a,by rw [f]; exact a,?_⟩
  unfold score accuracy
  rw [m,v,i,f]
  grind

/-- The algebraic maximum preserves both single-sign marginals. -/
def extreme (h : R) (plus : Bool) : R × R × R :=
  if plus then (1/2,1,h) else (1/2,-1,-h)

theorem outside :
    invisible (extreme (1:R)) (extreme (-1)) ∧
    score (extreme (1:R)) (extreme (-1))=4 ∧ ¬row (extreme (1:R)) := by
  simp only [invisible,mx,mz,score,value,term,row,branch,disk,extreme,
    if_true,Bool.false_eq_true,if_false]
  grind

#check sign
#print axioms sign
#check disk
#print axioms disk
#check branch
#print axioms branch
#check row
#print axioms row
#check mx
#print axioms mx
#check mz
#print axioms mz
#check invisible
#print axioms invisible
#check term
#print axioms term
#check value
#print axioms value
#check score
#print axioms score
#check square
#print axioms square
#check zeroProduct
#print axioms zeroProduct
#check choices
#print axioms choices
#check support
#print axioms support
#check aligned
#print axioms aligned
#check weighted
#print axioms weighted
#check saturated
#print axioms saturated
#check rowBound
#print axioms rowBound
#check tsirelson
#print axioms tsirelson
#check bias
#print axioms bias
#check means
#print axioms means
#check unbiased
#print axioms unbiased
#check ray
#print axioms ray
#check ideal
#print axioms ideal
#check fixed
#print axioms fixed
#check idealRow
#print axioms idealRow
#check canonical
#print axioms canonical
#check cells
#print axioms cells
#check idealCells
#print axioms idealCells
#check lengths
#print axioms lengths
#check cap
#print axioms cap
#check guess
#print axioms guess
#check accuracy
#print axioms accuracy
#check capLength
#print axioms capLength
#check normShift
#print axioms normShift
#check branchShift
#print axioms branchShift
#check rowShift
#print axioms rowShift
#check axes
#print axioms axes
#check shifted
#print axioms shifted
#check prediction
#print axioms prediction
#check total
#print axioms total
#check pool
#print axioms pool
#check refined
#print axioms refined
#check tilted
#print axioms tilted
#check unitScaled
#print axioms unitScaled
#check balance
#print axioms balance
#check model
#print axioms model
#check attained
#print axioms attained
#check extreme
#print axioms extreme
#check outside
#print axioms outside

end ConditionalBell
