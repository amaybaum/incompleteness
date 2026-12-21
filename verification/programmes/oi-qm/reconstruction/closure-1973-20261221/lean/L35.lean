import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A common table F z x i j. The committed first sign is i, and j is
   the outcome of ONE fixed later x test. True codes the positive sign.
   s,a are advance preparation indices, independent of actual outcomes. -/
namespace FiniteDisturbance

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {F : R → R → Bool → Bool → R}

def sign (R : Type) [Field R] (i : Bool) : R := if i then 1 else -1

def sum4 (f : Bool → Bool → R) :=
  f true true+f true false+f false true+f false false

def table (f : Bool → Bool → R) :=
  sum4 f=1 ∧ ∀ i j, 0 ≤ f i j

def menu (F : R → R → Bool → Bool → R) (d g : R) :=
  (∀ s, table (F (sign R s) 0)) ∧ (∀ a, table (F 0 (sign R a))) ∧
  ∀ s a, table (F (-g*sign R s) (d*sign R a))

def guess (F : R → R → Bool → Bool → R) :=
  (F 1 0 true true+F 1 0 true false+F (-1) 0 false true+F (-1) 0 false false)/2

def keep (F : R → R → Bool → Bool → R) :=
  (F 0 1 true true+F 0 1 false true+F 0 (-1) true false+F 0 (-1) false false)/2

def mass (d g : R) := (1+d+g)/2

def tilt (F : R → R → Bool → Bool → R) (d g : R) (s a : Bool) :=
  F (-g*sign R s) (d*sign R a) s (!a)

/-- Difference of the two lottery probabilities at cell (i,j). -/
def contrast (F : R → R → Bool → Bool → R) (d g : R) (s a i j : Bool) :=
  (d*F 0 (sign R a) i j + (mass d g-d)*F (-(sign R s)) 0 i j -
    F (-g*sign R s) (d*sign R a) i j - (mass d g-1)*F (sign R s) 0 i j) / mass d g

def delta (F : R → R → Bool → Bool → R) (d g : R) (s a : Bool) :=
  contrast F d g s a s (!a)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem signSquare (R : Type) [Field R] (i : Bool) : sign R i*sign R i=1 := by
  cases i <;> simp [sign] <;> grind

theorem weights {d g : R} (p : 0 ≤ d) (q : 0 ≤ g) (u : d*d+g*g=1) :
    0 < mass d g ∧ 0 ≤ mass d g-d ∧ 0 ≤ mass d g-1 := by
  have a := mul_nonneg q q
  have b := mul_nonneg p q
  have k : d ≤ 1 := by
    by_cases h : 1 < d
    · have := mul_pos (show 0 < d-1 by grind) (show 0 < d+1 by grind)
      grind
    · grind
  have j : 1 ≤ d+g := by
    by_cases h : d+g < 1
    · have := mul_pos (show 0 < 1-d-g by grind) (show 0 < 1+d+g by grind)
      grind
    · grind
  unfold mass
  grind

theorem matched {d g : R} (u : d*d+g*g=1) (s a : Bool) :
    (-g*sign R s)*(-g*sign R s)+(d*sign R a)*(d*sign R a)=1 ∧
    d+(mass d g-d)=mass d g ∧ 1+(mass d g-1)=mass d g ∧
    d*0+(mass d g-d)*(-(sign R s))= -g*sign R s+(mass d g-1)*sign R s ∧
    d*sign R a+(mass d g-d)*0=d*sign R a+(mass d g-1)*0 := by
  have p := congrArg (fun t => t*(g*g)) (signSquare R s)
  have q := congrArg (fun t => t*(d*d)) (signSquare R a)
  unfold mass
  grind

omit [IsLinearOrder R] [OrderedRing R] in
theorem scaled {d g : R} (m : 0 < mass d g) (F : R → R → Bool → Bool → R)
    (s a i j : Bool) :
    mass d g*contrast F d g s a i j =
    d*F 0 (sign R a) i j + (mass d g-d)*F (-(sign R s)) 0 i j -
    F (-g*sign R s) (d*sign R a) i j - (mass d g-1)*F (sign R s) 0 i j := by
  rw [CommSemiring.mul_comm]
  exact Field.div_mul_cancel (Preorder.ne_of_gt m)

theorem residual {d g : R} (m : 0 < mass d g) (h : menu F d g) :
    1-d*(2*keep F-1)-g*(2*guess F-1) =
    mass d g*sum4 (delta F d g) + sum4 (tilt F d g) := by
  have p := (h.1 true).1
  have q := (h.1 false).1
  have u := (h.2.1 true).1
  have v := (h.2.1 false).1
  have scale (s a : Bool) := scaled m F s a s (!a)
  unfold delta sum4
  simp only [Semiring.left_distrib,scale]
  unfold keep guess tilt mass
  simp only [sum4,sign,if_true,Bool.false_eq_true,if_false,Bool.not_true,Bool.not_false] at p q u v ⊢
  have a := congrArg (fun t => (1-d+g)*t) p
  have b := congrArg (fun t => (1-d+g)*t) q
  have c := congrArg (fun t => d*t) u
  have k := congrArg (fun t => d*t) v
  grind

theorem nonnegative {f : Bool → Bool → R} (h : ∀ i j, 0 ≤ f i j) :
    0 ≤ sum4 f ∧ (sum4 f=0 ↔ ∀ i j, f i j=0) := by
  have a := h true true
  have b := h true false
  have c := h false true
  have d := h false false
  unfold sum4
  refine ⟨by grind,?_,?_⟩
  · intro e i j
    cases i <;> cases j <;> grind
  · intro e
    rw [e,e,e,e]
    grind

theorem tight {m e : R} (pos : 0 < m) (p q : Bool → Bool → R)
    (lo : ∀ s a, -e ≤ p s a) (ok : ∀ s a, 0 ≤ q s a) :
    0 ≤ m*sum4 p+sum4 q+4*m*e ∧
    (m*sum4 p+sum4 q+4*m*e=0 ↔ ∀ s a, p s a= -e ∧ q s a=0) := by
  let f := fun s a => m*(p s a+e)+q s a
  have n (s a : Bool) : 0 ≤ m*(p s a+e) := by
    have k := lo s a
    exact mul_nonneg (by grind) (by grind)
  have h : ∀ s a, 0 ≤ f s a := by
    intro s a
    have i := n s a
    have j := ok s a
    unfold f
    grind
  have eq : m*sum4 p+sum4 q+4*m*e=sum4 f := by unfold sum4 f; grind
  rw [eq,(nonnegative h).2]
  refine ⟨(nonnegative h).1,?_,?_⟩
  · intro z s a
    have u := n s a
    have v := ok s a
    have w := z s a
    unfold f at w
    by_cases k : 0 < p s a+e
    · have := mul_pos pos k
      grind
    · have := lo s a
      grind
  · intro z s a
    unfold f
    rw [(z s a).1,(z s a).2]
    grind

theorem tradeoff {d g e : R} (m : 0 < mass d g) (h : menu F d g)
    (lo : ∀ s a, -e ≤ delta F d g s a) :
    d*(2*keep F-1)+g*(2*guess F-1) ≤ 1+4*mass d g*e ∧
    (d*(2*keep F-1)+g*(2*guess F-1)=1+4*mass d g*e ↔
      ∀ s a, delta F d g s a= -e ∧ tilt F d g s a=0) := by
  have eq := residual m h
  obtain ⟨p,q⟩ := tight m _ (tilt F d g) lo (fun s a => (h.2.2 s a).2 s (!a))
  rw [← q]
  grind

theorem tuned {d g : R} (p : 0 < d) (q : 0 ≤ g) (u : d*d+g*g=1)
    (h : menu F d g) (height : 2*guess F-1=g)
    (lo : ∀ s a, 0 ≤ delta F d g s a) : 2*keep F-1 ≤ d := by
  have m := (weights (by grind) q u).1
  have k := (tradeoff (e := 0) m h (by intro s a; rw [AddCommGroup.neg_zero]; exact lo s a)).1
  rw [height] at k
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
  grind

theorem four {e : R} (h : menu F (4/5) (3/5))
    (lo : ∀ s a, -e ≤ delta F (4/5) (3/5) s a) :
    4*keep F+3*guess F ≤ 6+12*e ∧
    (4*keep F+3*guess F=6+12*e ↔
      ∀ s a, delta F (4/5) (3/5) s a= -e ∧ tilt F (4/5) (3/5) s a=0) := by
  obtain ⟨p,q⟩ := tradeoff (by unfold mass; grind) h lo
  rw [← q]
  unfold mass at *
  grind

theorem ticketIdentity (h : menu F (4/5) (3/5)) :
    6-4*keep F-3*guess F =
      3*sum4 (delta F (4/5) (3/5))+(5/2)*sum4 (tilt F (4/5) (3/5)) := by
  have t := residual (by unfold mass; grind) h
  unfold mass at t
  grind

theorem minimum (f : Bool → Bool → R) :
    ∃ s a, 4*f s a ≤ sum4 f := by
  unfold sum4
  by_cases p : 4*f true true ≤ f true true+f true false+f false true+f false false
  · exact ⟨true,true,p⟩
  by_cases q : 4*f true false ≤ f true true+f true false+f false true+f false false
  · exact ⟨true,false,q⟩
  by_cases r : 4*f false true ≤ f true true+f true false+f false true+f false false
  · exact ⟨false,true,r⟩
  exact ⟨false,false,by grind⟩

/-- w bounds the total signed transfer error, actual minus ideal
    contrast. b is a lower bound on each tilted wrong-return event. -/
theorem robust {G C w b : R} (h : menu F (4/5) (3/5))
    (p : G ≤ guess F) (q : C ≤ keep F)
    (t : ∀ s a, b ≤ tilt F (4/5) (3/5) s a)
    (actual : Bool → Bool → R)
    (transfer : ∀ s a, actual s a ≤ delta F (4/5) (3/5) s a+w) :
    ∃ s a, 4*C+3*G-6+10*b ≤ 12*(w-actual s a) := by
  obtain ⟨s,a,k⟩ := minimum (delta F (4/5) (3/5))
  have e := ticketIdentity h
  have f := transfer s a
  have m : 4*b ≤ sum4 (tilt F (4/5) (3/5)) := by
    have i := t true true
    have j := t true false
    have l := t false true
    have n := t false false
    unfold sum4
    grind
  exact ⟨s,a,by grind⟩

theorem unchanged (h : menu F (4/5) (3/5)) (g : 4/5 ≤ guess F) (c : 1 ≤ keep F) :
    ∃ s a, delta F (4/5) (3/5) s a ≤ -(1/30) := by
  obtain ⟨s,a,k⟩ := robust (w := 0) h g c (b := 0)
    (fun s a => (h.2.2 s a).2 s (!a)) (delta F (4/5) (3/5)) (by intro s a; grind)
  exact ⟨s,a,by grind⟩

theorem extraTest (h : menu F (4/5) (3/5)) (g : 4/5 ≤ guess F) (c : 9/10 ≤ keep F)
    (t : ∀ s a, 36/625 ≤ tilt F (4/5) (3/5) s a) :
    ∃ s a, delta F (4/5) (3/5) s a ≤ -(6/125) := by
  obtain ⟨s,a,k⟩ := robust (w := 0) h g c t (delta F (4/5) (3/5)) (by intro s a; grind)
  exact ⟨s,a,by grind⟩

/-- TV upper bound for a difference table, testing every randomized event. -/
def tv (f : Bool → Bool → R) (r : R) :=
  ∀ Q : Bool → Bool → R, (∀ i j, 0 ≤ Q i j ∧ Q i j ≤ 1) →
    let z := sum4 (fun i j => Q i j*f i j);
    -r ≤ z ∧ z ≤ r

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem rearrange (f : Bool → Bool → R) (s a : Bool) :
    sum4 f=f s a+f s (!a)+f (!s) a+f (!s) (!a) := by
  unfold sum4
  cases s <;> cases a <;> simp only [Bool.not_true,Bool.not_false] <;> grind

theorem variation {u v : R} (lu : 0 ≤ u) (lv : 0 ≤ v) (f : Bool → Bool → R)
    (s a : Bool) (i : f s a=u) (j : f s (!a)= -u) (k : f (!s) a=v) (l : f (!s) (!a)= -v)
    (r : R) : tv f r ↔ u+v ≤ r := by
  constructor
  · intro h
    let Q := fun (_ b : Bool) => if b=a then (1:R) else 0
    have z := (h Q (by intro x y; unfold Q; split <;> grind)).2
    rw [rearrange _ s a,i,j,k,l] at z
    have t : (!a) ≠ a := by cases a <;> decide
    simp only [Q,if_true,if_neg t] at z
    grind
  · intro h Q ok
    dsimp only
    rw [rearrange _ s a,i,j,k,l]
    have product {d : R} (low : 0 ≤ d) (x y : Bool) :
        0 ≤ Q x y*d ∧ Q x y*d ≤ d := by
      have up := mul_le_mul_of_nonneg_right (ok x y).2 low
      exact ⟨mul_nonneg (ok x y).1 low,by grind⟩
    have p := product lu s a
    have q := product lu s (!a)
    have u' := product lv (!s) a
    have v' := product lv (!s) (!a)
    grind

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem signedSize (x : R) (i : Bool) :
    sign R i*x*(sign R i*x)=x*x := by
  have t := congrArg (fun q => q*(x*x)) (signSquare R i)
  grind

theorem singleton {f : Bool → Bool → R} {r : R} (h : tv f r) (s a : Bool) :
    -r ≤ f s a ∧ f s a ≤ r := by
  let Q := fun i j : Bool => if i=s ∧ j=a then (1:R) else 0
  have k := h Q (by intro i j; unfold Q; split <;> grind)
  dsimp only at k
  rw [rearrange _ s a] at k
  have u : (!s) ≠ s := by cases s <;> decide
  have v : (!a) ≠ a := by cases a <;> decide
  simp [Q,u,v] at k
  grind

theorem fullBound {d g e : R} (m : 0 < mass d g) (h : menu F d g)
    (ok : ∀ s a, tv (contrast F d g s a) e) :
    d*(2*keep F-1)+g*(2*guess F-1) ≤ 1+4*mass d g*e :=
  (tradeoff m h (fun s a => (singleton (ok s a) s (!a)).1)).1

variable [DecidableEq R] [DecidableLE R]

/-- The first witness enhances only the equator. The repair enhances
    any branch where the committed sign and height agree as well. -/
def gain (repair : Bool) (d γ z : R) (i : Bool) :=
  if z=0 ∨ repair=true ∧ 0 ≤ sign R i*z then d+2*γ else d

def model (repair : Bool) (d g γ z x : R) (i j : Bool) :=
  (1+g*(sign R i*z)+gain repair d γ z i*(sign R j*x))/4

theorem firstLaw (repair : Bool) (d g γ z x : R) (i : Bool) :
    model repair d g γ z x i true+model repair d g γ z x i false=(1+g*(sign R i*z))/2 := by
  unfold model
  simp only [sign,if_true,Bool.false_eq_true,if_false]
  grind

theorem disk {d g γ z x : R} (p : 0 ≤ d) (q : 0 ≤ g) (norm : d*d+g*g=1)
    (lo : 0 ≤ γ) (hi : d+2*γ ≤ 1) (repair : Bool) (u : z*z+x*x ≤ 1) :
    table (model repair d g γ z x) := by
  constructor
  · unfold sum4
    rw [AddCommMonoid.add_assoc (model repair d g γ z x true true +
      model repair d g γ z x true false),firstLaw,firstLaw]
    simp only [sign,if_true,Bool.false_eq_true,if_false]
    grind
  · intro i j
    have r := signedSize z i
    have s := signedSize x j
    unfold model gain
    split
    · next boost =>
      have z0 : 0 ≤ sign R i*z := by
        rcases boost with e | e
        · rw [e,Semiring.mul_zero]; grind
        · exact e.2
      have x0 : -1 ≤ sign R j*x := by
        by_cases h : sign R j*x < -1
        · have a := square z
          have b := mul_pos (show 0 < -(sign R j*x)-1 by grind)
            (show 0 < -(sign R j*x)+1 by grind)
          grind
        · grind
      have a := mul_nonneg q z0
      have b := mul_nonneg (show 0 ≤ d+2*γ by grind) (show 0 ≤ 1+sign R j*x by grind)
      grind
    · have a := square (g+sign R i*z)
      have b := square (d+sign R j*x)
      grind

theorem inMenu {d g γ : R} (p : 0 ≤ d) (q : 0 ≤ g) (norm : d*d+g*g=1)
    (lo : 0 ≤ γ) (hi : d+2*γ ≤ 1) (repair : Bool) :
    menu (model repair d g γ) d g := by
  refine ⟨?_,?_,?_⟩
  · intro s
    apply disk p q norm lo hi
    rw [signSquare]
    grind
  · intro a
    apply disk p q norm lo hi
    rw [signSquare]
    grind
  · intro s a
    apply disk p q norm lo hi
    rw [(matched norm s a).1]
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem onEquator (repair : Bool) (d γ : R) (i : Bool) :
    gain repair d γ 0 i=d+2*γ := by
  unfold gain
  rw [if_pos (Or.inl rfl)]

theorem performance (repair : Bool) (d g γ : R) :
    guess (model repair d g γ)=(1+g)/2 ∧
    keep (model repair d g γ)=(1+d)/2+γ := by
  unfold guess keep model
  simp only [onEquator,sign,if_true,Bool.false_eq_true,if_false]
  grind

theorem tiltGain {g : R} (q : 0 < g) (repair : Bool) (d γ : R) (s : Bool) :
    gain repair d γ (-g*sign R s) s=d ∧
    gain repair d γ (-g*sign R s) (!s)=(if repair then d+2*γ else d) := by
  have n : sign R (!s)= -sign R s := by cases s <;> simp [sign] <;> grind
  have k : sign R s*(-g*sign R s)= -g := by
    have e := congrArg (fun t => t*g) (signSquare R s)
    grind
  have diff : -g*sign R s ≠ 0 := by
    intro z
    rw [z,Semiring.mul_zero] at k
    grind
  unfold gain
  rw [n,k,if_neg (by grind)]
  cases repair <;> split <;> grind

theorem shift {d g : R} (m : 0 < mass d g) (repair : Bool) (γ : R) (s a i j : Bool) :
    mass d g*contrast (model repair d g γ) d g s a i j =
      d*(d+2*γ-gain repair d γ (-g*sign R s) i)*sign R a*sign R j/4 := by
  rw [scaled m]
  unfold model
  rw [onEquator]
  unfold mass
  grind

theorem tunedZero {d g : R} (q : 0 < g) (norm : d*d+g*g=1)
    (repair : Bool) (γ : R) (s a : Bool) : tilt (model repair d g γ) d g s a=0 := by
  unfold tilt model
  rw [(tiltGain q repair d γ s).1]
  have n : sign R (!a)= -sign R a := by cases a <;> simp [sign] <;> grind
  have x := congrArg (fun t => t*(g*g)) (signSquare R s)
  have y := congrArg (fun t => t*(d*d)) (signSquare R a)
  rw [n]
  grind

theorem differences {d g γ e : R} (m : 0 < mass d g) (q : 0 < g)
    (amount : 2*mass d g*e=d*γ) (repair : Bool) (s a : Bool) :
    let f := contrast (model repair d g γ) d g s a
    let v := if repair then 0 else e
    f s a=e ∧ f s (!a)= -e ∧ f (!s) a=v ∧ f (!s) (!a)= -v := by
  have n : sign R (!a)= -sign R a := by cases a <;> simp [sign] <;> grind
  have hs := signSquare R a
  have l : sign R a*sign R (!a)= -1 := by rw [n]; grind
  have row (i : Bool) (v : R)
      (k : d*(d+2*γ-gain repair d γ (-g*sign R s) i)=4*mass d g*v) :
      contrast (model repair d g γ) d g s a i a=v ∧
      contrast (model repair d g γ) d g s a i (!a)= -v := by
    have p := shift m repair γ s a i a
    have r := shift m repair γ s a i (!a)
    rw [k,Semiring.mul_assoc (4*mass d g*v),hs] at p
    rw [k,Semiring.mul_assoc (4*mass d g*v),l] at r
    have cancel (x y : R) (t : mass d g*x=mass d g*y) : x=y := by
      by_cases b : x < y
      · have := mul_pos m (show 0 < y-x by grind)
        grind
      · by_cases c : y < x
        · have := mul_pos m (show 0 < x-y by grind)
          grind
        · grind
    exact ⟨cancel _ _ (by grind),cancel _ _ (by grind)⟩
  obtain ⟨u,v⟩ := tiltGain q repair d γ s
  have first := row s e (by rw [u]; grind)
  have other := row (!s) (if repair then 0 else e) (by rw [v]; cases repair <;> simp <;> grind)
  exact ⟨first.1,first.2,other⟩

/-- e is the discrepancy of the specified event. The equator-only
    witness doubles it in TV. The repaired law attains TV e itself. -/
theorem sharp {d g γ e : R} (p : 0 ≤ d) (q : 0 < g) (norm : d*d+g*g=1)
    (lo : 0 ≤ γ) (hi : d+2*γ ≤ 1) (ne : 0 ≤ e) (amount : 2*mass d g*e=d*γ)
    (repair : Bool) :
    let F := model repair d g γ
    menu F d g ∧ guess F=(1+g)/2 ∧ keep F=(1+d)/2+γ ∧
    d*(2*keep F-1)+g*(2*guess F-1)=1+4*mass d g*e ∧
    ∀ s a, delta F d g s a= -e ∧ tilt F d g s a=0 ∧
      ∀ r, tv (contrast F d g s a) r ↔ (if repair then e else 2*e) ≤ r := by
  have m := (weights p (by grind) norm).1
  have legal := inMenu p (by grind) norm lo hi repair
  obtain ⟨g1,c1⟩ := performance repair d g γ
  have cells := differences m q amount repair
  have fixed (s a : Bool) :
      delta (model repair d g γ) d g s a= -e ∧ tilt (model repair d g γ) d g s a=0 :=
    ⟨(cells s a).2.1,tunedZero q norm repair γ s a⟩
  have bound := tradeoff (e := e) m legal (by intro s a; rw [(fixed s a).1]; grind)
  refine ⟨legal,g1,c1,bound.2.mpr fixed,?_⟩
  intro s a
  refine ⟨(fixed s a).1,(fixed s a).2,?_⟩
  intro r
  obtain ⟨i,j,k,l⟩ := cells s a
  rw [variation ne (v := if repair then 0 else e) (by split <;> grind) _ s a i j k l]
  cases repair <;> simp <;> grind

theorem witnessFamily {γ : R} (lo : 0 ≤ γ) (hi : γ ≤ 1/10) (repair : Bool) :
    let F := model repair (4/5) (3/5) γ
    menu F (4/5) (3/5) ∧ guess F=4/5 ∧ keep F=9/10+γ ∧
    ∀ s a, delta F (4/5) (3/5) s a= -(γ/3) ∧ tilt F (4/5) (3/5) s a=0 ∧
      ∀ r, tv (contrast F (4/5) (3/5) s a) r ↔ (if repair then γ/3 else 2*γ/3) ≤ r := by
  have h := sharp (d := (4/5:R)) (g := 3/5) (e := γ/3)
    (by grind) (by grind) (by grind) lo (by grind) (by grind) (by unfold mass; grind) repair
  obtain ⟨p,q,u,_,all⟩ := h
  rw [show (1+3/5:R)/2=4/5 by grind] at q
  rw [show (1+4/5:R)/2=9/10 by grind] at u
  rw [show 2*γ/3=2*(γ/3) by grind]
  exact ⟨p,q,u,all⟩

/-- Exact feasibility for the four complete binary comparisons. -/
theorem fullOptimum {γ e : R} (lo : 0 ≤ γ) (hi : γ ≤ 1/10) :
    (∃ F : R → R → Bool → Bool → R,
      menu F (4/5) (3/5) ∧ 4/5 ≤ guess F ∧ 9/10+γ ≤ keep F ∧
        ∀ s a, tv (contrast F (4/5) (3/5) s a) e) ↔ γ/3 ≤ e := by
  constructor
  · rintro ⟨F,h,g,c,v⟩
    have bound := (four h (fun s a => (singleton (v s a) s (!a)).1)).1
    grind
  · intro k
    obtain ⟨h,g,c,v⟩ := witnessFamily lo hi true
    refine ⟨_,h,?_,?_,?_⟩
    · rw [g]; grind
    · rw [c]; grind
    · intro s a
      exact ((v s a).2.2 e).mpr k

#check sign
#print axioms sign
#check sum4
#print axioms sum4
#check table
#print axioms table
#check menu
#print axioms menu
#check guess
#print axioms guess
#check keep
#print axioms keep
#check mass
#print axioms mass
#check tilt
#print axioms tilt
#check contrast
#print axioms contrast
#check delta
#print axioms delta
#check signSquare
#print axioms signSquare
#check weights
#print axioms weights
#check matched
#print axioms matched
#check scaled
#print axioms scaled
#check residual
#print axioms residual
#check nonnegative
#print axioms nonnegative
#check tight
#print axioms tight
#check tradeoff
#print axioms tradeoff
#check tuned
#print axioms tuned
#check four
#print axioms four
#check ticketIdentity
#print axioms ticketIdentity
#check minimum
#print axioms minimum
#check robust
#print axioms robust
#check unchanged
#print axioms unchanged
#check extraTest
#print axioms extraTest
#check tv
#print axioms tv
#check rearrange
#print axioms rearrange
#check variation
#print axioms variation
#check square
#print axioms square
#check signedSize
#print axioms signedSize
#check singleton
#print axioms singleton
#check fullBound
#print axioms fullBound
#check gain
#print axioms gain
#check model
#print axioms model
#check firstLaw
#print axioms firstLaw
#check disk
#print axioms disk
#check inMenu
#print axioms inMenu
#check onEquator
#print axioms onEquator
#check performance
#print axioms performance
#check tiltGain
#print axioms tiltGain
#check shift
#print axioms shift
#check tunedZero
#print axioms tunedZero
#check differences
#print axioms differences
#check sharp
#print axioms sharp
#check witnessFamily
#print axioms witnessFamily
#check fullOptimum
#print axioms fullOptimum

end FiniteDisturbance
