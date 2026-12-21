import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Finite Kraus rows on a complex two-mode input. Distinguish equality
   of the first event from equality of the surviving state. -/
namespace FirstEffects

variable {R I J S : Type} [Field R]

def total (g : I → R) : List I → R
  | [] => 0
  | i :: is => g i + total g is

/-- Complex row (u+iv,w+iz) applied to (a+ib,c+id). -/
def cell (u v w z a b c d : R) :=
  (u*a-v*b+w*c-z*d)*(u*a-v*b+w*c-z*d) +
  (u*b+v*a+w*d+z*c)*(u*b+v*a+w*d+z*c)

def branch (is : List I) (u v w z : I → R) (a b c d : R) :=
  total (fun i => cell (u i) (v i) (w i) (z i) a b c d) is

def quad (p q x y a b c d : R) :=
  p*(a*a+b*b)+q*(c*c+d*d)+2*x*(a*c+b*d)-2*y*(a*d-b*c)

def effect (F : R → R → R → R → R) : Prop :=
  ∃ p q x y : R, ∀ a b c d, F a b c d = quad p q x y a b c d

theorem expand (is : List I) (u v w z : I → R) (a b c d : R) :
    branch is u v w z a b c d =
    quad (total (fun i => u i*u i+v i*v i) is) (total (fun i => w i*w i+z i*z i) is)
      (total (fun i => u i*w i+v i*z i) is) (total (fun i => u i*z i-v i*w i) is) a b c d := by
  unfold branch
  induction is with
  | nil => simp only [total,quad]; grind
  | cons i is ih =>
    simp only [total]
    rw [ih]
    unfold cell quad
    grind

theorem resolved (is : List I) (u v w z : I → R) : effect (branch is u v w z) := by
  exact ⟨_,_,_,_,expand is u v w z⟩

def probes (F G : R → R → R → R → R) : Prop :=
  F 1 0 0 0 = G 1 0 0 0 ∧ F 0 0 1 0 = G 0 0 1 0 ∧
  F 1 0 1 0 = G 1 0 1 0 ∧ F 1 0 0 1 = G 1 0 0 1

/-- Any later projection of an untouched side system produces a
    two-mode amplitude pair for each unresolved mode i. -/
def inert (is : List S) (F : R → R → R → R → R) (a b c d : S → R) :=
  total (fun i => F (a i) (b i) (c i) (d i)) is

theorem side {F G : R → R → R → R → R}
    (eq : ∀ a b c d, F a b c d = G a b c d) (is : List S) (a b c d : S → R) :
    inert is F a b c d = inert is G a b c d := by
  have h : (fun i => F (a i) (b i) (c i) (d i)) = fun i => G (a i) (b i) (c i) (d i) := by
    funext i
    apply eq
  unfold inert
  rw [h]

/-- Mix two reset output amplitudes using the later real analyser
    (h,k). Each i denotes a fixed unresolved environment row. -/
def read (is : List I) (u v w z : I → R) (r s h k a b c d : R) :=
  branch is (fun i => h*(r*u i)+k*(s*u i)) (fun i => h*(r*v i)+k*(s*v i))
    (fun i => h*(r*w i)+k*(s*w i)) (fun i => h*(r*z i)+k*(s*z i)) a b c d

theorem later (is : List I) (u v w z : I → R) (r s h k a b c d : R) :
    read is u v w z r s h k a b c d =
      (h*r+k*s)*(h*r+k*s)*branch is u v w z a b c d := by
  unfold read branch
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    simp only [total]
    rw [ih]
    unfold cell at ih ⊢
    grind

theorem summed (is : List I) (u v w z : I → R) {r s h k : R}
    (reset : r*r+s*s = 1) (analyzer : h*h+k*k = 1) (a b c d : R) :
    read is u v w z r s h k a b c d + read is u v w z r s (-k) h a b c d =
      branch is u v w z a b c d := by
  have id : (h*r+k*s)*(h*r+k*s)+(-k*r+h*s)*(-k*r+h*s) = 1 := by
    have m : (h*h+k*k)*(r*r+s*s)=1 := by rw [reset,analyzer,Semiring.one_mul]
    grind
  rw [later,later,← Semiring.right_distrib,id,Semiring.one_mul]

/-- If an unaltered complement branch completes the original event,
    the reset followed by any orthogonal two-output analysis still
    gives a complete measurement, including the complement. -/
theorem complete (is : List I) (u v w z : I → R) {r s h k : R}
    (reset : r*r+s*s = 1) (analyzer : h*h+k*k = 1)
    (other : R → R → R → R → R)
    (law : ∀ a b c d, branch is u v w z a b c d+other a b c d = a*a+b*b+c*c+d*d)
    (a b c d : R) :
    read is u v w z r s h k a b c d + read is u v w z r s (-k) h a b c d +
    other a b c d = a*a+b*b+c*c+d*d := by
  rw [summed is u v w z reset analyzer,law]

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem square (a : R) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem positive (is : List I) (u v w z : I → R) (a b c d : R) :
    0 ≤ branch is u v w z a b c d := by
  unfold branch
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    rw [total]
    have h := square (u i*a-v i*b+w i*c-z i*d)
    have k := square (u i*b+v i*a+w i*d+z i*c)
    unfold cell at ih ⊢
    grind

/-- Equality on the two basis states, their sum and their relative
    quarter-turn sum is necessary and sufficient. Scaling to unit
    amplitudes does not change the equality. -/
theorem tomography {F G : R → R → R → R → R} (f : effect F) (g : effect G) :
    probes F G ↔ ∀ a b c d, F a b c d = G a b c d := by
  constructor
  · intro h a b c d
    obtain ⟨p,q,x,y,hf⟩ := f
    obtain ⟨r,s,u,v,hg⟩ := g
    unfold probes at h
    simp only [hf,hg,quad] at h
    have co : p = r ∧ q = s ∧ x = u ∧ y = v := by grind
    rw [hf,hg,co.1,co.2.1,co.2.2.1,co.2.2.2]
  · intro eq
    exact ⟨eq _ _ _ _,eq _ _ _ _,eq _ _ _ _,eq _ _ _ _⟩

theorem allReferences (is : List I) (js : List J) (u v w z : I → R) (p q x y : J → R)
    (cal : probes (branch is u v w z) (branch js p q x y)) (ss : List S) (a b c d : S → R) :
    inert ss (branch is u v w z) a b c d = inert ss (branch js p q x y) a b c d := by
  exact side ((tomography (resolved is u v w z) (resolved js p q x y)).mp cal) ss a b c d

theorem bounded (is : List I) (u v w z : I → R) {r s h k : R}
    (reset : r*r+s*s = 1) (analyzer : h*h+k*k = 1) (a b c d : R) :
    0 ≤ read is u v w z r s h k a b c d ∧
    read is u v w z r s h k a b c d ≤ branch is u v w z a b c d := by
  have m := summed is u v w z reset analyzer a b c d
  have n : 0 ≤ read is u v w z r s (-k) h a b c d := positive _ _ _ _ _ _ _ _ _
  exact ⟨positive _ _ _ _ _ _ _ _ _,by grind⟩

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem endPoints (is : List I) (u v w z : I → R) (a b c d : R) :
    read is u v w z 1 0 1 0 a b c d = branch is u v w z a b c d ∧
    read is u v w z 0 1 1 0 a b c d = 0 := by
  rw [later,later]
  grind

/-- A later direct read agrees for either reset even at the level of
    the joint first/second law. A balanced read separates completely. -/
theorem hiddenPhase (is : List I) (u v w z : I → R) {t : R} (half : t*t = 1/2)
    (a b c d : R) :
    let p := branch is u v w z a b c d
    t*t+t*t = 1 ∧ t*t+(-t)*(-t) = 1 ∧
    read is u v w z t t 1 0 a b c d = p/2 ∧
    read is u v w z t (-t) 1 0 a b c d = p/2 ∧
    read is u v w z t t t t a b c d = p ∧
    read is u v w z t (-t) t t a b c d = 0 := by
  simp only [later]
  grind


/-- A later real analyser reaches any prescribed mass in [0,p]
    with a matching reset, provided the indicated square roots exist. -/
theorem interval {p q : R} (np : 0 < p) (nq : 0 ≤ q) (uq : q ≤ p)
    (roots : ∀ t : R, 0 ≤ t → ∃ r : R, r*r=t) :
    ∃ r s : R, r*r+s*s=1 ∧ r*r*p=q := by
  have h : q/p*p = q := Field.div_mul_cancel (Preorder.ne_of_gt np)
  have nz : 0 ≤ q/p := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right np).mp
    grind
  have uz : 0 ≤ 1-q/p := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right np).mp
    grind
  obtain ⟨r,rr⟩ := roots _ nz
  obtain ⟨s,ss⟩ := roots _ uz
  exact ⟨r,s,by rw [rr,ss]; grind,by rw [rr,h]⟩

theorem anyLater (is : List I) (u v w z : I → R) (a b c d q : R)
    (nq : 0 ≤ q) (uq : q ≤ branch is u v w z a b c d)
    (roots : ∀ t : R, 0 ≤ t → ∃ r : R, r*r=t) :
    ∃ r s : R, r*r+s*s=1 ∧ read is u v w z r s 1 0 a b c d = q := by
  by_cases nz : 0 < branch is u v w z a b c d
  · obtain ⟨r,s,norm,h⟩ := interval nz nq uq roots
    exact ⟨r,s,norm,by rw [later]; grind⟩
  · exact ⟨0,1,by grind,by rw [(endPoints is u v w z a b c d).2]; grind⟩

theorem minimax {p e : R} (np : 0 ≤ p) :
    (∃ m : R, ∀ q : R, 0 ≤ q → q ≤ p → m ≤ q+e ∧ q ≤ m+e) ↔ p/2 ≤ e := by
  constructor
  · rintro ⟨m,h⟩
    have a := h 0 (by grind) np
    have b := h p np (by grind)
    grind
  · intro h
    exact ⟨p/2,by intros; grind⟩

def diagonal (r s a b c d : R) :=
  branch [true,false] (fun i => if i then r else 0) (fun _ => 0)
    (fun i => if i then 0 else s) (fun _ => 0) a b c d

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem diagonalLaw (r s a b c d : R) :
    diagonal r s a b c d = r*r*(a*a+b*b)+s*s*(c*c+d*d) := by
  simp [diagonal,branch,total,cell]
  grind

theorem lockedFilter {g : R} (scale : g*g=1/5) (a b c d : R) :
    diagonal (2*g) g a b c d + diagonal g (2*g) a b c d = a*a+b*b+c*c+d*d ∧
    (a*a+b*b=1/5 → c*c+d*d=4/5 → diagonal (2*g) g a b c d = 8/25) := by
  rw [diagonalLaw,diagonalLaw]
  constructor
  · grind
  · intro ha hb
    rw [ha,hb]
    grind

/-- Relative-phase calibration is essential. Complementary complex
    rows agree on all real inputs and separate a circular input. -/
theorem missingPhase {t : R} (half : t*t=1/2) :
    (∀ a c, cell t 0 0 t a 0 c 0 = cell t 0 0 (-t) a 0 c 0) ∧
    (∀ a b c d, cell t 0 0 t a b c d + cell t 0 0 (-t) a b c d = a*a+b*b+c*c+d*d) ∧
    cell t 0 0 t t 0 0 t = 0 ∧ cell t 0 0 (-t) t 0 0 t = 1 := by
  unfold cell
  refine ⟨?_,?_,?_,?_⟩
  · intro a c
    grind
  · intro a b c d
    grind
  · grind
  · grind

#check total
#print axioms total
#check cell
#print axioms cell
#check branch
#print axioms branch
#check quad
#print axioms quad
#check effect
#print axioms effect
#check expand
#print axioms expand
#check resolved
#print axioms resolved
#check probes
#print axioms probes
#check inert
#print axioms inert
#check side
#print axioms side
#check read
#print axioms read
#check later
#print axioms later
#check summed
#print axioms summed
#check complete
#print axioms complete
#check square
#print axioms square
#check positive
#print axioms positive
#check tomography
#print axioms tomography
#check allReferences
#print axioms allReferences
#check bounded
#print axioms bounded
#check endPoints
#print axioms endPoints
#check hiddenPhase
#print axioms hiddenPhase
#check interval
#print axioms interval
#check anyLater
#print axioms anyLater
#check minimax
#print axioms minimax
#check diagonal
#print axioms diagonal
#check diagonalLaw
#print axioms diagonalLaw
#check lockedFilter
#print axioms lockedFilter
#check missingPhase
#print axioms missingPhase

end FirstEffects
