import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Flatten every two-by-two array in order 00, 01, 10, 11.
   At one hidden instruction Alice is constrained by columns and
   Bob by rows. Both may depend on both settings. -/
namespace MicroscopicBell

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R] {I : Type}
  {E K T U V : R × R × R × R} {x y a b c d σ : R}

def wings (U V : R × R × R × R) :=
  U.1*U.1+U.2.2.1*U.2.2.1 ≤ 1 ∧
  U.2.1*U.2.1+U.2.2.2*U.2.2.2 ≤ 1 ∧
  V.1*V.1+V.2.1*V.2.1 ≤ 1 ∧
  V.2.2.1*V.2.2.1+V.2.2.2*V.2.2.2 ≤ 1

def hadamard (U V : R × R × R × R) :=
  (U.1*V.1,U.2.1*V.2.1,U.2.2.1*V.2.2.1,U.2.2.2*V.2.2.2)

def signs (T : R × R × R × R) :=
  T.1*T.1=1 ∧ T.2.1*T.2.1=1 ∧ T.2.2.1*T.2.2.1=1 ∧ T.2.2.2*T.2.2.2=1

def positive (K : R × R × R × R) :=
  0 ≤ K.1 ∧ 0 ≤ K.2.1 ∧ 0 ≤ K.2.2.1 ∧ 0 ≤ K.2.2.2

def magnitude (E K : R × R × R × R) :=
  positive K ∧ ∃ T, signs T ∧ K=hadamard T E

def total (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | i :: tail => f i + total tail f

def avg (xs : List I) (p : I → R) (f : I → R × R × R × R) :=
  (total xs (fun i => p i*(f i).1),total xs (fun i => p i*(f i).2.1),
   total xs (fun i => p i*(f i).2.2.1),total xs (fun i => p i*(f i).2.2.2))

def produces (xs : List I) (p : I → R) (u v : I → R × R × R × R)
    (E : R × R × R × R) :=
  total xs p=1 ∧ (∀ i, 0 ≤ p i ∧ wings (u i) (v i)) ∧
    E=avg xs p (fun i => hadamard (u i) (v i))

def possible (E : R × R × R × R) :=
  ∃ (I : Type) (xs : List I) (p : I → R) (u v : I → R × R × R × R),
    produces xs p u v E

def fair (E : R × R × R × R) :=
  ∃ (I : Type) (xs : List I) (p : I → R) (u v : I → R × R × R × R),
    produces xs p u v E ∧ avg xs p u=(0,0,0,0) ∧ avg xs p v=(0,0,0,0)

def contraction (K : R × R × R × R) :=
  ∀ z w, (K.1*z+K.2.1*w)*(K.1*z+K.2.1*w)+
    (K.2.2.1*z+K.2.2.2*w)*(K.2.2.1*z+K.2.2.2*w) ≤ z*z+w*w

def form (K : R × R × R × R) (x y z w : R) :=
  2*(x*z*K.1+x*w*K.2.1+y*z*K.2.2.1+y*w*K.2.2.2)

def tests (K : R × R × R × R) :=
  ∀ x y z w, form K x y z w ≤ x*x+y*y+z*z+w*w

theorem square (x : R) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {x y : R} : x*y=0 ↔ x=0 ∨ y=0 := by
  grind

theorem orient (x : R) : ∃ t, t*t=1 ∧ 0 ≤ t*x := by
  by_cases i : 0 ≤ x
  · exact ⟨1,by grind,by grind⟩
  · exact ⟨-1,by grind,by grind⟩

theorem magnitudes (E : R × R × R × R) : ∃ K, magnitude E K := by
  obtain ⟨a,i,p⟩ := orient E.1
  obtain ⟨b,j,q⟩ := orient E.2.1
  obtain ⟨c,k,r⟩ := orient E.2.2.1
  obtain ⟨d,l,s⟩ := orient E.2.2.2
  exact ⟨hadamard (a,b,c,d) E,⟨p,q,r,s⟩,(a,b,c,d),⟨i,j,k,l⟩,rfl⟩

theorem scalar (v : σ*σ=1) (x z a b : R) :
    2*(x*z*(σ*(a*b))) ≤ x*x*(b*b)+z*z*(a*a) := by
  have i := square (x*b-σ*z*a)
  have j := congrArg (fun t => t*(z*z*a*a)) v
  grind

theorem pointwise (u : wings U V) (v : signs T) (x y z w : R) :
    form (hadamard T (hadamard U V)) x y z w ≤ x*x+y*y+z*z+w*w := by
  have i := scalar v.1 x z U.1 V.1
  have j := scalar v.2.1 x w U.2.1 V.2.1
  have k := scalar v.2.2.1 y z U.2.2.1 V.2.2.1
  have l := scalar v.2.2.2 y w U.2.2.2 V.2.2.2
  have r := mul_le_mul_of_nonneg_left u.1 (square z)
  have s := mul_le_mul_of_nonneg_left u.2.1 (square w)
  have p := mul_le_mul_of_nonneg_left u.2.2.1 (square x)
  have q := mul_le_mul_of_nonneg_left u.2.2.2 (square y)
  simp only [form,hadamard]
  grind

theorem pool (xs : List I) (p : I → R) (u v : I → R × R × R × R)
    (n : ∀ i, 0 ≤ p i ∧ wings (u i) (v i)) (m : signs T) (x y z w : R) :
    form (hadamard T (avg xs p (fun i => hadamard (u i) (v i)))) x y z w ≤
      (x*x+y*y+z*z+w*w)*total xs p := by
  induction xs with
  | nil => simp only [form,hadamard,avg,total]; grind
  | cons i xs ih =>
    have t := mul_le_mul_of_nonneg_left (pointwise (n i).2 m x y z w) (n i).1
    simp only [form,hadamard,avg,total] at ih t ⊢
    grind

theorem everyOrientation (h : possible E) (t : signs T) : tests (hadamard T E) := by
  obtain ⟨I,xs,p,u,v,n,k,e⟩ := h
  intro x y z w
  have i := pool xs p u v k t x y z w
  rw [n,← e] at i
  grind

theorem norm (h : tests K) : contraction K := by
  intro z w
  have p := h (K.1*z+K.2.1*w) (K.2.2.1*z+K.2.2.2*w) z w
  unfold form at p
  grind

theorem necessary (h : possible E) (m : magnitude E K) : contraction K := by
  obtain ⟨_,T,t,rfl⟩ := m
  exact norm (everyOrientation h t)

def score (E : R × R × R × R) := E.1+E.2.1+E.2.2.1-E.2.2.2

theorem chsh (h : possible E) (v : σ*σ=1) : σ*score E ≤ 2 := by
  have t : signs (σ,σ,σ,-σ) := ⟨v,v,v,by dsimp; grind⟩
  have p := everyOrientation h t 1 1 1 1
  simp only [form,hadamard] at p
  unfold score
  grind

theorem sumOne (n : a*a+b*b ≤ 2) (e : a+b=2) : a=1 ∧ b=1 := by
  have i := square (a-1)
  have j := square (b-1)
  have t : (a-1)*(a-1)=0 := by grind
  rw [zeroProduct] at t
  grind

theorem face (h : tests (a,b,c,d)) (e : a+b+c+d=2) :
    0 ≤ a ∧ a ≤ 1 ∧ b=1-a ∧ c=1-a ∧ d=a := by
  have i := norm h 1 1
  have j := h 1 1 (a+c) (b+d)
  have k := norm h 1 0
  simp only at i k
  simp only [form] at j
  have l := sumOne (a := a+b) (b := c+d) (by grind) (by grind)
  have m := sumOne (a := a+c) (b := b+d) (by grind) (by grind)
  have t := square a
  have u := square c
  obtain ⟨_,n⟩ := l
  obtain ⟨o,_⟩ := m
  have p : c=1-a := by grind
  rw [p] at k u
  grind

theorem equality (h : possible E) (v : σ*σ=1) :
    σ*score E=2 ↔ ∃ t, 0 ≤ t ∧ t ≤ 1 ∧
      σ*E.1=t ∧ σ*E.2.1=1-t ∧ σ*E.2.2.1=1-t ∧ -σ*E.2.2.2=t := by
  constructor
  · intro k
    have t : signs (σ,σ,σ,-σ) := ⟨v,v,v,by dsimp; grind⟩
    have i := everyOrientation h t
    simp only [hadamard] at i
    unfold score at k
    obtain ⟨p,q,r,s,u⟩ := face i (by grind)
    exact ⟨_,p,q,rfl,r,s,u⟩
  · rintro ⟨t,_,_,i,j,k,l⟩
    unfold score
    grind

/-- Two diagonal slacks and the Gram off-diagonal. -/
def gram (K : R × R × R × R) (u v k : R) :=
  u=1-K.1*K.1-K.2.2.1*K.2.2.1 ∧
  v=1-K.2.1*K.2.1-K.2.2.2*K.2.2.2 ∧
  k=K.1*K.2.1+K.2.2.1*K.2.2.2

def criterion (K : R × R × R × R) :=
  ∃ u v k, gram K u v k ∧ 0 ≤ u ∧ 0 ≤ v ∧ k*k ≤ u*v

variable {u v k : R}

theorem gramBounds (n : positive K) (e : gram K u v k) :
    0 ≤ k ∧ v ≤ 1 := by
  have i := mul_nonneg n.1 n.2.1
  have j := mul_nonneg n.2.2.1 n.2.2.2
  have l := square K.2.1
  have m := square K.2.2.2
  unfold gram at e
  grind

theorem quadraticForm (h : contraction K) (e : gram K u v k) (x y : R) :
    2*k*x*y ≤ u*x*x+v*y*y := by
  rw [e.1,e.2.1,e.2.2]
  have i := h x y
  grind

theorem determinant (h : contraction K) (e : gram K u v k) :
    0 ≤ u ∧ 0 ≤ v ∧ k*k ≤ u*v := by
  have i := quadraticForm h e 1 0
  have j := quadraticForm h e 0 1
  have p : 0 ≤ u := by grind
  have q : 0 ≤ v := by grind
  refine ⟨p,q,?_⟩
  by_cases z : u=0
  · have f := quadraticForm h e 1 k
    have a := square K.2.1
    have b := square K.2.2.2
    have t := e.2.1
    have l := mul_le_mul_of_nonneg_right (show v ≤ 1 by grind) (square k)
    rw [z] at f ⊢
    grind
  · have f := quadraticForm h e k u
    have l : 0 < u := by grind
    exact (Field.IsOrdered.mul_le_mul_iff_of_pos_left l).mp (by grind)

theorem finiteCheck (h : contraction K) : criterion K := by
  have e : gram K (1-K.1*K.1-K.2.2.1*K.2.2.1)
      (1-K.2.1*K.2.1-K.2.2.2*K.2.2.2) (K.1*K.2.1+K.2.2.1*K.2.2.2) := ⟨rfl,rfl,rfl⟩
  exact ⟨_,_,_,e,determinant h e⟩

theorem scales (p : 0 ≤ u) (q : 0 ≤ v) (n : 0 ≤ k) (r : k*k ≤ u*v) :
    ∃ x y, 0 < x ∧ 0 < y ∧ k*y ≤ u*x ∧ k*x ≤ v*y := by
  by_cases z : k=0
  · exact ⟨1,1,by grind,by grind,by grind,by grind⟩
  have i : 0 < k := by grind
  have j := mul_pos i i
  have a : 0 < u := by
    by_cases b : u=0
    · rw [b] at r
      grind
    · grind
  exact ⟨k,u,i,a,by grind,by grind⟩

theorem columnWeights (n : positive (a,b,c,d)) (h : criterion (a,b,c,d)) :
    ∃ x y, 0 < x ∧ 0 < y ∧
      a*(a*x+b*y)+c*(c*x+d*y) ≤ x ∧ b*(a*x+b*y)+d*(c*x+d*y) ≤ y := by
  obtain ⟨u,v,k,e,p,q,t⟩ := h
  obtain ⟨x,y,i,j,l,m⟩ := scales p q (gramBounds n e).1 t
  simp only [gram] at e
  rw [e.1,e.2.2] at l
  rw [e.2.1,e.2.2] at m
  exact ⟨x,y,i,j,by grind,by grind⟩

def roots (R : Type) [Field R] [LE R] :=
  ∀ t : R, 0 ≤ t → ∃ z, z*z=t

theorem entry (g : roots R) (p : 0 < x) (q : 0 < y) (n : 0 ≤ a) :
    ∃ u v, u*v=a ∧ x*(u*u)=a*y ∧ y*(v*v)=a*x := by
  have k : x*(a*y/x)=a*y := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt p)
  have r : 0 ≤ a*y/x := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    have := mul_nonneg n (show 0 ≤ y by grind)
    grind
  obtain ⟨u,i⟩ := g _ r
  have j : x*(u*u)=a*y := by rw [i,k]
  let v := x*u/y
  have l : y*v=x*u := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel (Preorder.ne_of_gt q)
  have e : y*(u*v-a)=0 := by
    calc
      _ = (y*v)*u-y*a := by grind
      _ = 0 := by rw [l]; grind
  rw [zeroProduct] at e
  have z : u*v=a := by grind
  refine ⟨u,v,z,j,?_⟩
  calc
    _ = y*v*v := by grind
    _ = a*x := by rw [l]; grind

theorem factorRow (g : roots R) (p : 0 < x) (q : 0 < y)
    (n : 0 ≤ a) (m : 0 ≤ b) :
    ∃ u v r s, u*r=a ∧ v*s=b ∧ x*(u*u)=a*(a*x+b*y) ∧
      y*(v*v)=b*(a*x+b*y) ∧ r*r+s*s ≤ 1 := by
  have i := mul_nonneg n (show 0 ≤ x by grind)
  have j := mul_nonneg m (show 0 ≤ y by grind)
  by_cases h : 0 < a*x+b*y
  · obtain ⟨u,r,l,f,o⟩ := entry g p h n
    obtain ⟨v,s,k,t,w⟩ := entry g q h m
    refine ⟨u,v,r,s,l,k,f,t,?_⟩
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
    grind
  · have t : a*x=0 := by grind
    have w : b*y=0 := by grind
    rw [zeroProduct] at t w
    exact ⟨0,0,0,0,by grind⟩

theorem factors (g : roots R) (n : positive (a,b,c,d)) (h : criterion (a,b,c,d)) :
    ∃ U V, wings U V ∧ hadamard U V=(a,b,c,d) := by
  obtain ⟨x,y,p,q,i,j⟩ := columnWeights n h
  simp only [positive] at n
  obtain ⟨e,f,g₀,h₀,i₀,j₀,k₀,l₀,m₀⟩ := factorRow g p q n.1 n.2.1
  obtain ⟨o,r,g₁,h₁,i₁,j₁,k₁,l₁,m₁⟩ := factorRow g p q n.2.2.1 n.2.2.2
  refine ⟨(e,f,o,r),(g₀,h₀,g₁,h₁),?_,?_⟩
  · simp only [wings]
    refine ⟨?_,?_,m₀,m₁⟩
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
      grind
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left q).mp
      grind
  · simp only [hadamard,i₀,j₀,i₁,j₁]

theorem chooseSign (p : σ*σ=1) : σ=1 ∨ σ= -1 := by
  have k : (σ-1)*(σ+1)=0 := by grind
  rw [zeroProduct] at k
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem restore {x y : R} (p : σ*σ=1) (q : x*y=σ*a) : σ*x*y=a := by
  calc
    _ = σ*(x*y) := by grind
    _ = σ*σ*a := by rw [q]; grind
    _ = a := by rw [p]; grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem signAction (m : signs T) (h : wings U V) : wings (hadamard T U) V := by
  have keep {r : R} (p : r*r=1) (z : R) : r*z*(r*z)=z*z := by
    calc
      _ = r*r*(z*z) := by grind
      _ = z*z := by rw [p]; grind
  simp only [wings,hadamard,keep m.1,keep m.2.1,keep m.2.2.1,keep m.2.2.2]
  exact h

theorem signedFactors (g : roots R) (m : magnitude E K) (f : criterion K) :
    ∃ U V, wings U V ∧ hadamard U V=E := by
  obtain ⟨n,T,p,e⟩ := m
  obtain ⟨U,V,h,d⟩ := factors g n f
  rw [e] at d
  simp only [hadamard,Prod.mk.injEq] at d
  exact ⟨_,_,signAction p h,
    Prod.ext (restore p.1 d.1) (Prod.ext (restore p.2.1 d.2.1)
      (Prod.ext (restore p.2.2.1 d.2.2.1) (restore p.2.2.2 d.2.2.2)))⟩

def flip (U : R × R × R × R) (b : Bool) :=
  if b then U else (-U.1,-U.2.1,-U.2.2.1,-U.2.2.2)

theorem flipValid (h : wings U V) (b : Bool) : wings (flip U b) (flip V b) := by
  cases b
  · simp only [wings,flip,Bool.false_eq_true,if_false] at *
    grind
  · exact h

theorem centered (U : R × R × R × R) :
    avg [true,false] (fun _ => 1/2) (flip U)=(0,0,0,0) := by
  simp only [avg,total,flip,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq]
  grind

theorem symmetrize (h : wings U V) : fair (hadamard U V) := by
  refine ⟨Bool,[true,false],fun _ => 1/2,flip U,flip V,
    ⟨by simp only [total]; grind,fun b => ⟨by grind,flipValid h b⟩,?_⟩,centered U,centered V⟩
  simp only [avg,total,flip,Bool.false_eq_true,if_false,if_true,hadamard,Prod.mk.injEq]
  refine ⟨?_,?_,?_,?_⟩ <;> grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem fairPossible (h : fair E) : possible E := by
  obtain ⟨I,xs,p,u,v,k,_,_⟩ := h
  exact ⟨I,xs,p,u,v,k⟩

theorem sufficient (g : roots R) (m : magnitude E K) (f : criterion K) : fair E := by
  obtain ⟨U,V,h,e⟩ := signedFactors g m f
  rw [← e]
  exact symmetrize h

theorem characterization (g : roots R) (m : magnitude E K) :
    (possible E ↔ contraction K) ∧ (possible E ↔ criterion K) ∧ (possible E ↔ fair E) := by
  have h : contraction K → fair E := fun k => sufficient g m (finiteCheck k)
  exact ⟨⟨fun k => necessary k m,fun k => fairPossible (h k)⟩,
    ⟨fun k => finiteCheck (necessary k m),fun k => fairPossible (sufficient g m k)⟩,
    ⟨fun k => h (necessary k m),fairPossible⟩⟩

/-- Binary product kernel with sign means x and y. -/
def law (x y s t : R) := (1+s*x)*(1+t*y)/4

theorem usable {r : R} (p : x*x+r*r ≤ 1) (v : σ*σ=1) : 0 ≤ 1+σ*x := by
  have h := square r
  have i := square (x-1)
  have j := square (x+1)
  rcases chooseSign v with e | e <;> rw [e] <;> grind

theorem binary {r s : R} (i : x*x+r*r ≤ 1) (j : y*y+s*s ≤ 1) :
    0 ≤ law x y 1 1 ∧ 0 ≤ law x y 1 (-1) ∧ 0 ≤ law x y (-1) 1 ∧ 0 ≤ law x y (-1) (-1) ∧
    law x y 1 1+law x y 1 (-1)+law x y (-1) 1+law x y (-1) (-1)=1 := by
  have a := usable i (show (1:R)*1=1 by grind)
  have b := usable i (show (-1:R)*(-1)=1 by grind)
  have c := usable j (show (1:R)*1=1 by grind)
  have d := usable j (show (-1:R)*(-1)=1 by grind)
  have k := mul_nonneg a c
  have l := mul_nonneg a d
  have m := mul_nonneg b c
  have n := mul_nonneg b d
  unfold law
  grind

theorem pairedCells (x y s t : R) :
    (law x y s t+law (-x) (-y) s t)/2=(1+s*t*(x*y))/4 := by
  unfold law
  grind

theorem constantControl :
    score ((1,1,1,1) : R × R × R × R)=2 ∧
    ¬possible ((1,1,1,1) : R × R × R × R) := by
  refine ⟨by unfold score; dsimp; grind,?_⟩
  intro h
  have i := everyOrientation h (show signs (1,1,1,1) by simp only [signs]; grind) 1 1 1 1
  simp only [form,hadamard] at i
  grind

/- Robust correlation tests. The four cells may have distinct targets.
   A common tolerance e is in binary joint TV units. -/

variable {X Y L : R × R × R × R} {e : R}

def near (x y e : R) := x-y ≤ 2*e ∧ y-x ≤ 2*e

def cut (k e z : R) := (k ≤ 2*e ∧ z=0) ∨ (2*e ≤ k ∧ z=k-2*e)

def reduced (K : R × R × R × R) (e : R) (L : R × R × R × R) :=
  cut K.1 e L.1 ∧ cut K.2.1 e L.2.1 ∧ cut K.2.2.1 e L.2.2.1 ∧ cut K.2.2.2 e L.2.2.2

def nearby (X Y : R × R × R × R) (e : R) :=
  near X.1 Y.1 e ∧ near X.2.1 Y.2.1 e ∧
    near X.2.2.1 Y.2.2.1 e ∧ near X.2.2.2 Y.2.2.2 e

def fits (E : R × R × R × R) (e : R) :=
  ∃ Y, possible Y ∧ nearby E Y e

theorem reduce (K : R × R × R × R) (e : R) : ∃ L, reduced K e L := by
  have f (k : R) : ∃ z, cut k e z := by
    by_cases h : k ≤ 2*e
    · exact ⟨0,.inl ⟨h,rfl⟩⟩
    · exact ⟨k-2*e,.inr ⟨by grind,rfl⟩⟩
  obtain ⟨a,i⟩ := f K.1
  obtain ⟨b,j⟩ := f K.2.1
  obtain ⟨c,k⟩ := f K.2.2.1
  obtain ⟨d,l⟩ := f K.2.2.2
  exact ⟨(a,b,c,d),i,j,k,l⟩

theorem absolute (x : R) : ∃ a, 0 ≤ a ∧ -a ≤ x ∧ x ≤ a ∧ a*a=x*x := by
  by_cases p : 0 ≤ x
  · exact ⟨x,by grind⟩
  · exact ⟨-x,by grind⟩

theorem envelope {s : R} (m : 0 ≤ a ∧ a ≤ b) (n : 0 ≤ s ∧ -s ≤ x ∧ x ≤ s) :
    -(b*s) ≤ a*x ∧ a*x ≤ b*s := by
  have t := mul_le_mul_of_nonneg_right m.2 n.1
  have p := mul_le_mul_of_nonneg_left n.2.1 m.1
  have q := mul_le_mul_of_nonneg_left n.2.2 m.1
  grind

theorem compare (u : -a ≤ x ∧ x ≤ a) (v : -b ≤ y ∧ y ≤ b) :
    (x+y)*(x+y) ≤ (a+b)*(a+b) := by
  have t := mul_nonneg (show 0 ≤ a+b-x-y by grind) (show 0 ≤ a+b+x+y by grind)
  grind

theorem downward (n : contraction K)
    (i : 0 ≤ L.1 ∧ L.1 ≤ K.1) (j : 0 ≤ L.2.1 ∧ L.2.1 ≤ K.2.1)
    (p : 0 ≤ L.2.2.1 ∧ L.2.2.1 ≤ K.2.2.1)
    (q : 0 ≤ L.2.2.2 ∧ L.2.2.2 ≤ K.2.2.2) : contraction L := by
  intro z w
  obtain ⟨a,m,t,u,x⟩ := absolute z
  obtain ⟨b,r,s,v,y⟩ := absolute w
  have f : 0 ≤ a ∧ -a ≤ z ∧ z ≤ a := ⟨m,t,u⟩
  have g : 0 ≤ b ∧ -b ≤ w ∧ w ≤ b := ⟨r,s,v⟩
  have h := compare (envelope i f) (envelope j g)
  have l := compare (envelope p f) (envelope q g)
  have e := n a b
  grind

theorem below {s t z : R} (p : s*s=1) (q : t*t=1)
    (r : 0 ≤ t*y) (n : near x y e) (k : cut (s*x) e z) : 0 ≤ z ∧ z ≤ t*y := by
  unfold near cut at *
  rcases chooseSign p with i | i <;> rcases chooseSign q with j | j <;>
    rw [i] at k <;> rw [j] at r ⊢ <;> grind

theorem robustNecessary (m : magnitude E K) (r : reduced K e L) (h : fits E e) :
    contraction L := by
  obtain ⟨Y,t,b⟩ := h
  obtain ⟨Z,i⟩ := magnitudes Y
  have p := necessary t i
  obtain ⟨_,S,u,rfl⟩ := m
  obtain ⟨a,T,v,rfl⟩ := i
  exact downward p (below u.1 v.1 a.1 b.1 r.1)
    (below u.2.1 v.2.1 a.2.1 b.2.1 r.2.1)
    (below u.2.2.1 v.2.2.1 a.2.2.1 b.2.2.1 r.2.2.1)
    (below u.2.2.2 v.2.2.2 a.2.2.2 b.2.2.2 r.2.2.2)

theorem shrink {z : R} (p : σ*σ=1) (q : 0 ≤ σ*x)
    (k : cut (σ*x) e z) (n : 0 ≤ e) : 0 ≤ z ∧ near x (σ*z) e ∧ σ*(σ*z)=z := by
  unfold cut near at *
  rcases chooseSign p with i | i <;> rw [i] at q k ⊢ <;> grind

theorem robustSufficient (g : roots R) (m : magnitude E K)
    (r : reduced K e L) (n : 0 ≤ e) (h : contraction L) :
    ∃ Y, fair Y ∧ nearby E Y e := by
  obtain ⟨q,T,v,rfl⟩ := m
  obtain ⟨a,i,p⟩ := shrink v.1 q.1 r.1 n
  obtain ⟨b,j,s⟩ := shrink v.2.1 q.2.1 r.2.1 n
  obtain ⟨c,k,t⟩ := shrink v.2.2.1 q.2.2.1 r.2.2.1 n
  obtain ⟨d,l,u⟩ := shrink v.2.2.2 q.2.2.2 r.2.2.2 n
  have w : magnitude (hadamard T L) L :=
    ⟨⟨a,b,c,d⟩,T,v,Prod.ext p.symm (Prod.ext s.symm (Prod.ext t.symm u.symm))⟩
  exact ⟨_,sufficient g w (finiteCheck h),i,j,k,l⟩

theorem tolerance (g : roots R) (m : magnitude E K)
    (r : reduced K e L) (n : 0 ≤ e) : fits E e ↔ contraction L := by
  constructor
  · exact robustNecessary m r
  · intro h
    obtain ⟨Y,p,q⟩ := robustSufficient g m r n h
    exact ⟨Y,fairPossible p,q⟩

/-- General two-sign cells use both marginal means and the correlation. -/
def cell (a b x s t : R) := (1+s*a+t*b+s*t*x)/4

def event (a b x p q r s : R) :=
  p*cell a b x 1 1+q*cell a b x 1 (-1)+r*cell a b x (-1) 1+s*cell a b x (-1) (-1)

def test (t : R) := 0 ≤ t ∧ t ≤ 1

def binaryTV (x a b y e : R) :=
  ∀ p q r s, test p → test q → test r → test s →
    let z := event 0 0 x p q r s-event a b y p q r s
    (-e) ≤ z ∧ z ≤ e

def joint (E U V Y : R × R × R × R) (e : R) :=
  binaryTV E.1 U.1 V.1 Y.1 e ∧ binaryTV E.2.1 U.2.1 V.2.1 Y.2.1 e ∧
  binaryTV E.2.2.1 U.2.2.1 V.2.2.1 Y.2.2.1 e ∧
  binaryTV E.2.2.2 U.2.2.2 V.2.2.2 Y.2.2.2 e

def jointFit (E : R × R × R × R) (e : R) :=
  ∃ (I : Type) (xs : List I) (p : I → R) (u v : I → R × R × R × R) (Y : R × R × R × R),
    produces xs p u v Y ∧ joint E (avg xs p u) (avg xs p v) Y e

theorem agreement (h : binaryTV x a b y e) : near x y e := by
  have n : test (0:R) := by unfold test; grind
  have p : test (1:R) := by unfold test; grind
  have l := h 1 0 0 1 p n n p
  simp only [event,cell] at l
  unfold near
  grind

theorem fairTV (h : near x y e) : binaryTV x 0 0 y e := by
  intro p q r s i j k l
  unfold test near at *
  have a : -2 ≤ p-q-r+s := by grind
  have b : p-q-r+s ≤ 2 := by grind
  have z : -4*e ≤ (p-q-r+s)*(x-y) ∧ (p-q-r+s)*(x-y) ≤ 4*e := by
    by_cases d : 0 ≤ x-y
    · have m := mul_le_mul_of_nonneg_right a d
      have n := mul_le_mul_of_nonneg_right b d
      grind
    · have d : 0 ≤ y-x := by grind
      have m := mul_le_mul_of_nonneg_right a d
      have n := mul_le_mul_of_nonneg_right b d
      grind
  simp only [event,cell]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem observed (xs : List I) (p : I → R) (u v : I → R)
    (n : total xs p=1) (s t : R) :
    total xs (fun i => p i*law (u i) (v i) s t) =
    cell (total xs (fun i => p i*u i)) (total xs (fun i => p i*v i))
       (total xs (fun i => p i*(u i*v i))) s t := by
  have j (ys : List I) :
      total ys (fun i => p i*law (u i) (v i) s t) =
      (total ys p+s*total ys (fun i => p i*u i)+t*total ys (fun i => p i*v i)+
        s*t*total ys (fun i => p i*(u i*v i)))/4 := by
    induction ys with
    | nil => simp only [total]; grind
    | cons i ys ih =>
      simp only [total] at ih ⊢
      rw [ih]
      unfold law
      grind
  rw [j,n]
  rfl

theorem jointCost (g : roots R) : jointFit E e ↔ fits E e := by
  constructor
  · rintro ⟨I,xs,p,u,v,Y,h,i,j,k,l⟩
    exact ⟨Y,⟨I,xs,p,u,v,h⟩,agreement i,agreement j,agreement k,agreement l⟩
  · intro h
    have n : 0 ≤ e := by
      obtain ⟨_,_,t,_⟩ := h
      unfold near at t
      grind
    obtain ⟨K,m⟩ := magnitudes E
    obtain ⟨L,r⟩ := reduce K e
    obtain ⟨Y,⟨I,xs,p,u,v,w,a,b⟩,i,j,k,l⟩ :=
      robustSufficient g m r n (robustNecessary m r h)
    refine ⟨I,xs,p,u,v,Y,w,?_⟩
    rw [a,b]
    exact ⟨fairTV i,fairTV j,fairTV k,fairTV l⟩

theorem exactTest (g : roots R) (m : magnitude E K)
    (r : reduced K e L) (n : 0 ≤ e) : jointFit E e ↔ criterion L := by
  rw [jointCost g,tolerance g m r n]
  constructor
  · exact finiteCheck
  · intro h
    have f {x y : R} (t : cut x e y) : 0 ≤ y := by unfold cut at t; grind
    have z : magnitude L L := by
      refine ⟨⟨f r.1,f r.2.1,f r.2.2.1,f r.2.2.2⟩,(1,1,1,1),?_,?_⟩
      · simp only [signs]; grind
      · simp only [hadamard]
        exact Prod.ext (by dsimp; grind)
          (Prod.ext (by dsimp; grind) (Prod.ext (by dsimp; grind) (by dsimp; grind)))
    exact necessary (fairPossible (sufficient g z h)) z

theorem faceRealized {t : R} (g : roots R) (p : σ*σ=1) (i : 0 ≤ t) (j : t ≤ 1) :
    fair (σ*t,σ*(1-t),σ*(1-t),-σ*t) := by
  let K := (t,1-t,1-t,t)
  have m : magnitude (σ*t,σ*(1-t),σ*(1-t),-σ*t) K := by
    refine ⟨⟨i,by dsimp [K]; grind,by dsimp [K]; grind,i⟩,
      (σ,σ,σ,-σ),⟨p,p,p,by dsimp; grind⟩,?_⟩
    simp only [K,hadamard,Prod.mk.injEq]
    rcases chooseSign p with z | z <;> rw [z] <;> grind
  let u := 2*t*(1-t)
  have n := mul_nonneg i (show 0 ≤ 1-t by grind)
  have l : 0 ≤ u := by unfold u; grind
  exact sufficient g m ⟨u,u,u,by simp only [gram,K,u]; grind,l,l,by grind⟩

theorem diagonalCost {t : R} (g : roots R) (v : σ*σ=1) (n : 1/2 ≤ t) :
    jointFit (σ*t,σ*t,σ*t,-σ*t) e ↔ (2*t-1)/4 ≤ e := by
  rw [jointCost g]
  constructor
  · rintro ⟨Y,h,k⟩
    have b := chsh h v
    simp only [nearby,near] at k
    unfold score at b
    rcases chooseSign v with i | i <;> rw [i] at b k <;> grind
  · intro h
    have a := faceRealized g v (show (0:R) ≤ 1/2 by grind) (by grind)
    refine ⟨_,fairPossible a,?_⟩
    simp only [nearby,near]
    rcases chooseSign v with i | i <;> rw [i] <;> grind

theorem operationalCost {w : R} (g : roots R) (v : σ*σ=1) (p : 0 < w) (h : w*w=2) :
    jointFit (σ*(w/2),σ*(w/2),σ*(w/2),-σ*(w/2)) e ↔ (w-1)/4 ≤ e := by
  have k : (1:R) ≤ w := by
    by_cases i : w < 1
    · have t := mul_pos (show 0 < 1-w by grind) (show 0 < 1+w by grind)
      grind
    · grind
  rw [diagonalCost g v (by grind)]
  grind

#check wings
#print axioms wings
#check hadamard
#print axioms hadamard
#check signs
#print axioms signs
#check positive
#print axioms positive
#check magnitude
#print axioms magnitude
#check total
#print axioms total
#check avg
#print axioms avg
#check produces
#print axioms produces
#check possible
#print axioms possible
#check fair
#print axioms fair
#check contraction
#print axioms contraction
#check form
#print axioms form
#check tests
#print axioms tests
#check square
#print axioms square
#check zeroProduct
#print axioms zeroProduct
#check orient
#print axioms orient
#check magnitudes
#print axioms magnitudes
#check scalar
#print axioms scalar
#check pointwise
#print axioms pointwise
#check pool
#print axioms pool
#check everyOrientation
#print axioms everyOrientation
#check norm
#print axioms norm
#check necessary
#print axioms necessary
#check score
#print axioms score
#check chsh
#print axioms chsh
#check sumOne
#print axioms sumOne
#check face
#print axioms face
#check equality
#print axioms equality
#check gram
#print axioms gram
#check criterion
#print axioms criterion
#check gramBounds
#print axioms gramBounds
#check quadraticForm
#print axioms quadraticForm
#check determinant
#print axioms determinant
#check finiteCheck
#print axioms finiteCheck
#check scales
#print axioms scales
#check columnWeights
#print axioms columnWeights
#check roots
#print axioms roots
#check entry
#print axioms entry
#check factorRow
#print axioms factorRow
#check factors
#print axioms factors
#check chooseSign
#print axioms chooseSign
#check restore
#print axioms restore
#check signAction
#print axioms signAction
#check signedFactors
#print axioms signedFactors
#check flip
#print axioms flip
#check flipValid
#print axioms flipValid
#check centered
#print axioms centered
#check symmetrize
#print axioms symmetrize
#check fairPossible
#print axioms fairPossible
#check sufficient
#print axioms sufficient
#check characterization
#print axioms characterization
#check law
#print axioms law
#check usable
#print axioms usable
#check binary
#print axioms binary
#check pairedCells
#print axioms pairedCells
#check constantControl
#print axioms constantControl
#check near
#print axioms near
#check cut
#print axioms cut
#check reduced
#print axioms reduced
#check nearby
#print axioms nearby
#check fits
#print axioms fits
#check reduce
#print axioms reduce
#check absolute
#print axioms absolute
#check envelope
#print axioms envelope
#check compare
#print axioms compare
#check downward
#print axioms downward
#check below
#print axioms below
#check robustNecessary
#print axioms robustNecessary
#check shrink
#print axioms shrink
#check robustSufficient
#print axioms robustSufficient
#check tolerance
#print axioms tolerance
#check cell
#print axioms cell
#check event
#print axioms event
#check test
#print axioms test
#check binaryTV
#print axioms binaryTV
#check joint
#print axioms joint
#check jointFit
#print axioms jointFit
#check agreement
#print axioms agreement
#check fairTV
#print axioms fairTV
#check observed
#print axioms observed
#check jointCost
#print axioms jointCost
#check exactTest
#print axioms exactTest
#check faceRealized
#print axioms faceRealized
#check diagonalCost
#print axioms diagonalCost
#check operationalCost
#print axioms operationalCost

end MicroscopicBell
