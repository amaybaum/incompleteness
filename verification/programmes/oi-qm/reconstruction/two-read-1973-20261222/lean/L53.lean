import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- The path enters through the zero-crossing property of linear
   functionals. No assumed common bilinear dependence on the settings. -/
namespace PlanarRecognition

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {x y u v a b : R × R} {s t : R}
  {S K : R × R → Prop} {r : R × R → R × R}

def dot (a u : R × R) := a.1*u.1+a.2*u.2
def area (x y : R × R) := x.1*y.2-x.2*y.1
def scale (t : R) (v : R × R) := (t*v.1,t*v.2)
def combine (x y w : R × R) := (x.1*w.1+y.1*w.2,x.2*w.1+y.2*w.2)
def coord (a b u : R × R) := (dot a u,dot b u)
def normSq (a b u : R × R) := dot (coord a b u) (coord a b u)
def disk (a b u : R × R) := normSq a b u ≤ 1
def unit (t : R) := -1 ≤ t ∧ t ≤ 1

def frame (a b x y : R × R) :=
  dot a x=1 ∧ dot a y=0 ∧ dot b x=0 ∧ dot b y=1

def crosses (S : R × R → Prop) := ∀ a, ∃ v, S v ∧ dot a v=0
def recognizes (S : R × R → Prop) (r : R × R → R × R) :=
  ∀ v, S v → dot (r v) v=1
def allowed (S K : R × R → Prop) (r : R × R → R × R) :=
  ∀ v, S v → ∀ u, K u → unit (dot (r v) u)
def reciprocal (S : R × R → Prop) (r : R × R → R × R) (x : R × R) :=
  ∀ v, S v → dot (r v) x=dot (r x) v
def segment (S K : R × R → Prop) :=
  ∀ v, S v → ∀ t, unit t → K (scale t v)
def convex (K : R × R → Prop) :=
  ∀ u v, K u → K v → ∀ t, 0 ≤ t → t ≤ 1 → K (combine u v (t,1-t))
def sphere (S : R × R → Prop) (a b : R × R) := ∀ v, S v → normSq a b v=1

theorem nonnegative (s : R) : 0 ≤ s*s := by
  by_cases h : 0 ≤ s
  · exact mul_nonneg h h
  · exact mul_nonneg_of_nonpos_of_nonpos (by grind) (by grind)

theorem zeroProduct {s t : R} : s*t=0 ↔ s=0 ∨ t=0 := by grind

theorem squareUnit : s*s ≤ 1 ↔ unit s := by
  unfold unit
  constructor
  · intro h
    by_cases v : s ≤ 1
    · by_cases w : -1 ≤ s
      · exact ⟨w,v⟩
      have i := mul_pos (show 0 < -1-s by grind) (show 0 < 1-s by grind)
      grind
    have i := mul_pos (show 0 < s-1 by grind) (show 0 < s+1 by grind)
    grind
  · intro h
    have i := mul_nonneg (show 0 ≤ 1-s by grind) (show 0 ≤ 1+s by grind)
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem determinant (a b x y : R × R) :
    area a b*area x y=dot a x*dot b y-dot a y*dot b x := by
  unfold area dot
  grind

theorem independent (m : frame a b x y) : area a b ≠ 0 ∧ area x y ≠ 0 := by
  have h := determinant a b x y
  rw [m.1,m.2.1,m.2.2.1,m.2.2.2] at h
  have j : area a b*area x y ≠ 0 := by grind
  rw [Ne,zeroProduct] at j
  grind

theorem inject (h : area a b ≠ 0) (k : coord a b u=coord a b v) : u=v := by
  simp only [coord,Prod.mk.injEq] at k
  have i : area a b*(u.1-v.1)=0 := by
    have p := congrArg (fun z => b.2*z) k.1
    have q := congrArg (fun z => a.2*z) k.2
    unfold area dot at *
    grind
  have j : area a b*(u.2-v.2)=0 := by
    have p := congrArg (fun z => b.1*z) k.1
    have q := congrArg (fun z => a.1*z) k.2
    unfold area dot at *
    grind
  rw [zeroProduct] at i j
  exact Prod.ext (by grind) (by grind)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem expand (a x y w : R × R) :
    dot a (combine x y w)=dot (dot a x,dot a y) w := by
  simp only [dot,combine]
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem onto (m : frame a b x y) (u : R × R) : coord a b (combine x y u)=u := by
  unfold coord
  rw [expand,expand b,m.1,m.2.1,m.2.2.1,m.2.2.2]
  simp only [dot]
  exact Prod.ext (by grind) (by grind)

theorem basis (m : frame a b x y) (u : R × R) : combine x y (coord a b u)=u :=
  inject (independent m).1 (onto m _)

theorem positive (m : frame a b x y) (h : u ≠ (0,0)) : 0 < normSq a b u := by
  have i := nonnegative (dot a u)
  have j := nonnegative (dot b u)
  have q : normSq a b u=dot a u*dot a u+dot b u*dot b u := rfl
  rw [q]
  by_cases z : 0 < dot a u*dot a u + dot b u*dot b u
  · exact z
  have l : dot a u*dot a u=0 := by grind
  have k : dot b u*dot b u=0 := by grind
  rw [zeroProduct] at l k
  have v := basis m u
  rw [coord,show dot a u=0 by grind,show dot b u=0 by grind] at v
  apply False.elim
  apply h
  rw [← v]
  simp only [combine]
  exact Prod.ext (by grind) (by grind)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem transverse (c : crosses S) (h : recognizes S r) (p : S x) (i : reciprocal S r x) :
    ∃ y, S y ∧ frame (r x) (r y) x y := by
  obtain ⟨y,j,k⟩ := c (r x)
  exact ⟨y,j,h x p,k,(i y j).trans k,h y j⟩

theorem pairing (m : frame (r x) (r y) x y) (i : reciprocal S r x) (j : reciprocal S r y)
    (h : S v) (u : R × R) :
    dot (r v) u=dot (coord (r x) (r y) v) (coord (r x) (r y) u) := by
  have k := expand (r v) x y (coord (r x) (r y) u)
  rw [basis m,i v h,j v h] at k
  exact k

theorem pathUnit (m : frame (r x) (r y) x y) (i : reciprocal S r x) (j : reciprocal S r y)
    (h : recognizes S r) : sphere S (r x) (r y) := by
  intro v k
  unfold normSq
  rw [← pairing m i j k v,h v k]

theorem fills (p : ∀ v, S v → K v) (j : ∀ v, S v → K (scale (-1) v))
    (k : convex K) : segment S K := by
  intro v m t w
  unfold unit at w
  have h := k v _ (p v m) (j v m) ((1+t)/2) (by grind) (by grind)
  have e : combine v (scale (-1) v) ((1+t)/2,1-(1+t)/2)=scale t v := by
    simp only [combine,scale]
    exact Prod.ext (by grind) (by grind)
  rw [e] at h
  exact h

theorem parallel (h : dot a v=1) (k : area u v=0) : scale (dot a u) v=u := by
  have p := congrArg (fun z => z*u.1) h
  have q := congrArg (fun z => z*u.2) h
  have n := congrArg (fun z => z*a.2) k
  have m := congrArg (fun z => z*a.1) k
  simp only [area,scale,dot] at *
  exact Prod.ext (by grind) (by grind)

theorem radial (c : crosses S) (h : recognizes S r) (u : R × R) :
    ∃ v, S v ∧ scale (dot (r v) u) v=u := by
  obtain ⟨v,m,i⟩ := c (-u.2,u.1)
  refine ⟨v,m,parallel (h v m) ?_⟩
  simp only [dot,area] at *
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem homogeneous (a b u : R × R) (t : R) :
    normSq a b (scale t u)=t*t*normSq a b u := by
  simp only [normSq,coord,dot,scale]
  grind

theorem radialTest (c : crosses S) (h : recognizes S r) (p : sphere S a b) (u : R × R) :
    ∃ v, S v ∧ scale (dot (r v) u) v=u ∧ (disk a b u ↔ unit (dot (r v) u)) := by
  obtain ⟨v,m,i⟩ := radial c h u
  have k := homogeneous a b v (dot (r v) u)
  rw [i,p v m] at k
  refine ⟨v,m,i,?_⟩
  unfold disk
  rw [k,← squareUnit]
  grind

theorem exactBody (c : crosses S) (h : recognizes S r) (p : sphere S a b)
    (f : segment S K) (q : allowed S K r) : K=disk a b := by
  apply funext
  intro u
  obtain ⟨v,m,i,k⟩ := radialTest c h p u
  apply propext
  constructor
  · intro l
    exact k.mpr (q v m u l)
  · intro l
    have w := f v m _ (k.mp l)
    rw [i] at w
    exact w

theorem recognition (c : crosses S) (h : recognizes S r) (p : S x) (i : reciprocal S r x)
    (j : ∀ y, S y → dot (r x) y=0 → reciprocal S r y)
    (f : segment S K) (q : allowed S K r) :
    ∃ y, S y ∧ frame (r x) (r y) x y ∧ K=disk (r x) (r y) := by
  obtain ⟨y,m,k⟩ := transverse c h p i
  have g := pathUnit k i (j y m k.2.1) h
  exact ⟨y,m,k,exactBody c h g f q⟩

/- An alternative with just one reciprocal reference. On a selected arc
   (s,F(s)), the reader row is (s,B(s)). -/
variable {T D A : R} {F B G : R → R}
def interval (T s : R) := -T ≤ s ∧ s ≤ T
def denom (s : R) := 1-s*s
def ratio (F : R → R) (s : R) := F s*F s/denom s
def arc (T : R) (F B : R → R) :=
  0 ≤ T ∧ T < 1 ∧
  (∀ s, interval T s → 0 < F s ∧ s*s+B s*F s=1) ∧
  (∀ s t, interval T s → interval T t → s*t+B t*F s ≤ 1)

def doubling (R : Type) [Field R] [LT R] :=
  ∀ a b : R, 0 < a → ∃ n : Nat, b < 2^n*a

theorem interior (a : 0 ≤ T) (b : T < 1) (h : interval T s) :
    0 < denom T ∧ denom T ≤ denom s := by
  unfold interval at h
  have c := mul_nonneg (show 0 ≤ T-s by grind) (show 0 ≤ T+s by grind)
  have d := mul_pos (show 0 < 1-T by grind) (show 0 < 1+T by grind)
  unfold denom
  grind

theorem ratioEq (F : R → R) (p : 0 < denom s) :
    ratio F s*denom s=F s*F s := by unfold ratio; grind

theorem crossBound (i : arc T F B) (p : interval T s) (q : interval T t) :
    F s*denom t ≤ (1-s*t)*F t := by
  have h := mul_le_mul_of_nonneg_right (i.2.2.2 s t p q)
    (show 0 ≤ F t by have := (i.2.2.1 t q).1; grind)
  have w := congrArg (fun z => z*F s) (i.2.2.1 t q).2
  unfold denom
  grind

theorem squareCross (i : arc T F B) (p : interval T s) (q : interval T t) :
    (F s*denom t)*(F s*denom t) ≤ ((1-s*t)*F t)*((1-s*t)*F t) := by
  have j := crossBound i p q
  have h := interior i.1 i.2.1 q
  have w := mul_pos (i.2.2.1 s p).1 (show 0 < denom t by grind)
  have z := mul_nonneg (show 0 ≤ (1-s*t)*F t-F s*denom t by grind)
    (show 0 ≤ (1-s*t)*F t+F s*denom t by grind)
  grind

theorem quotientStep (i : arc T F B) (p : interval T s) (q : interval T t) :
    denom s*denom t*(ratio F s-ratio F t) ≤ ratio F t*((s-t)*(s-t)) := by
  have a := interior i.1 i.2.1 p
  have b := interior i.1 i.2.1 q
  have c : 0 < denom t := by grind
  have k := squareCross i p q
  have n : (1-s*t)*(1-s*t)=denom s*denom t+(s-t)*(s-t) := by unfold denom; grind
  have x : F s*F s*(denom t*denom t) ≤ F t*F t*((1-s*t)*(1-s*t)) := by grind
  rw [← ratioEq F (show 0 < denom s by grind),← ratioEq F c,n] at x
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left c).mp
  grind

theorem ratioBound (i : arc T F B) (p : interval T t) :
    0 ≤ ratio F t ∧ denom T*ratio F t ≤ F 0*F 0 := by
  have b := interior i.1 i.2.1 p
  have c : 0 < denom t := by grind
  have a := ratioEq F c
  have n := nonnegative (F t)
  have k : 0 ≤ ratio F t := (Field.IsOrdered.mul_le_mul_iff_of_pos_left c).mp (by grind)
  have h := mul_le_mul_of_nonneg_right b.2 k
  have v := squareCross i p (show interval T 0 by unfold interval; have := i.1; grind)
  have z : denom (0:R)=1 := by unfold denom; grind
  rw [z] at v
  exact ⟨k,by grind⟩

theorem productBound (a : 0 ≤ D) {x y : R} (h : D ≤ x) (j : D ≤ y) : D*D ≤ x*y := by
  have k := mul_le_mul_of_nonneg_left j a
  have m := mul_le_mul_of_nonneg_right h (show 0 ≤ y by grind)
  grind

theorem quadratic (i : arc T F B) (p : interval T s) (q : interval T t) :
    denom T*denom T*denom T*(ratio F s-ratio F t) ≤ F 0*F 0*((s-t)*(s-t)) := by
  have a := interior i.1 i.2.1 p
  have b := interior i.1 i.2.1 q
  have z : 0 ≤ denom T := by grind
  have n := nonnegative (s-t)
  have m := nonnegative (F 0)
  by_cases k : 0 ≤ ratio F s-ratio F t
  · have u := mul_le_mul_of_nonneg_right (productBound z a.2 b.2) k
    have v := quotientStep i p q
    have w := mul_le_mul_of_nonneg_left (le_trans u v) z
    have y := mul_le_mul_of_nonneg_right (ratioBound i q).2 n
    grind
  · have x := mul_nonneg (mul_nonneg (mul_nonneg z z) z)
      (show 0 ≤ -(ratio F s-ratio F t) by grind)
    have y := mul_nonneg m n
    grind

theorem bisect (i : ∀ s t, interval T s → interval T t → G s-G t ≤ A*((s-t)*(s-t)))
    (n : Nat) : ∀ s t, interval T s → interval T t →
    2^n*(G s-G t) ≤ A*((s-t)*(s-t)) := by
  induction n with
  | zero =>
    intro s t p q
    rw [Semiring.pow_zero]
    have j := i s t p q
    grind
  | succ n ih =>
    intro s t p q
    have k : interval T ((s+t)/2) := by unfold interval at *; grind
    have m := ih _ _ p k
    have l := ih _ _ k q
    rw [Semiring.pow_succ]
    grind

theorem rigid (e : doubling R)
    (i : ∀ s t, interval T s → interval T t → G s-G t ≤ A*((s-t)*(s-t)))
    (p : interval T s) (q : interval T t) : G s=G t := by
  have k : ∀ s t, interval T s → interval T t → G s ≤ G t := by
    intro x y h j
    apply Classical.byContradiction
    intro z
    obtain ⟨n,m⟩ := e (G x-G y) (A*((x-y)*(x-y))) (by grind)
    have v := bisect i n x y h j
    grind
  exact le_antisymm (k s t p q) (k t s q p)

theorem oneAnchor (e : doubling R) (i : arc T F B) (p : interval T s) :
    F s*F s=F 0*F 0*denom s := by
  let d := denom T*denom T*denom T
  have z := interior i.1 i.2.1 p
  have b : 0 < d := mul_pos (mul_pos z.1 z.1) z.1
  have h : ∀ s t, interval T s → interval T t →
      d*ratio F s-d*ratio F t ≤ F 0*F 0*((s-t)*(s-t)) := by
    intro x y j k
    have v := quadratic i j k
    unfold d
    grind
  have q : interval T 0 := by unfold interval; have := i.1; grind
  have v := rigid (G:=fun t => d*ratio F t) (A:=F 0*F 0) e h p q
  have w : d*(ratio F s-ratio F 0)=0 := by grind
  rw [zeroProduct] at w
  have u : ratio F s=ratio F 0 := by grind
  rw [← ratioEq F (show 0 < denom s by grind),u]
  have n : ratio F 0=F 0*F 0 := by unfold ratio denom; grind
  rw [n]

def openUnit (s : R) := -1 < s ∧ s < 1
def profile (F : R → R) (v : R × R) :=
  v=(1,0) ∨ (openUnit v.1 ∧ v.2=F v.1)
def roots (R : Type) [Field R] [LT R] :=
  ∀ x : R, 0 < x → ∃ y : R, 0 < y ∧ y*y=x

theorem invertScale (h : 0 < s) : 1/s*s=1 := by grind

omit [LE R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem profilePoint (F : R → R) (p : openUnit s) : profile F (s,F s) :=
  Or.inr ⟨p,rfl⟩

theorem pointMember (f : segment S K) (h : S v) : K v := by
  have k := f v h 1 (by unfold unit; grind)
  have a : scale 1 v=v := by unfold scale; exact Prod.ext (by grind) (by grind)
  rw [a] at k
  exact k

theorem intervalOpen (i : T < 1) (p : interval T s) : openUnit s := by
  unfold interval openUnit at *
  grind

theorem coordinateRow (j : r (1,0)=(1,0)) (m : reciprocal (profile F) r (1,0))
    (h : openUnit s) : (r (s,F s)).1=s := by
  have k := m _ (profilePoint F h)
  rw [j] at k
  simp only [dot] at k
  grind

theorem arcFromReader (i : 0 ≤ T) (l : T < 1)
    (pos : ∀ s, openUnit s → 0 < F s)
    (j : r (1,0)=(1,0)) (m : reciprocal (profile F) r (1,0))
    (h : recognizes (profile F) r) (f : segment (profile F) K) (q : allowed (profile F) K r) :
    arc T F (fun s => (r (s,F s)).2) := by
  refine ⟨i,l,?_,?_⟩
  · intro s t
    have a := intervalOpen l t
    have b := h _ (profilePoint F a)
    simp only [dot,coordinateRow j m a] at b
    exact ⟨pos s a,b⟩
  · intro s t a b
    have k := (q _ (profilePoint F (intervalOpen l b)) _
      (pointMember f (profilePoint F (intervalOpen l a)))).2
    simp only [dot,coordinateRow j m (intervalOpen l b)] at k
    grind

theorem chooseInterval (p : openUnit s) : ∃ T, 0 ≤ T ∧ T < 1 ∧ interval T s := by
  unfold openUnit at p
  by_cases i : 0 ≤ s
  · exact ⟨s,i,p.2,by unfold interval; grind⟩
  exact ⟨-s,by unfold interval; grind⟩

theorem ellipseLaw (e : doubling R)
    (pos : ∀ s, openUnit s → 0 < F s)
    (j : r (1,0)=(1,0)) (m : reciprocal (profile F) r (1,0))
    (h : recognizes (profile F) r) (f : segment (profile F) K) (q : allowed (profile F) K r)
    (p : openUnit s) : F s*F s=F 0*F 0*denom s := by
  obtain ⟨T,a,b,c⟩ := chooseInterval p
  exact oneAnchor e (arcFromReader a b pos j m h f q) c

theorem ellipseSphere (p : 0 < F 0)
    (l : ∀ s, openUnit s → F s*F s=F 0*F 0*denom s) :
    sphere (profile F) (1,0) (0,1/F 0) := by
  intro v h
  rcases h with h|⟨i,j⟩
  · rw [h]
    simp only [normSq,coord,dot]
    grind
  · have k := congrArg (fun z => (1/F 0)*(1/F 0)*z) (l v.1 i)
    have z := congrArg (fun z => z*z) (invertScale p)
    have a := congrArg (fun z => z*denom v.1) z
    simp only [normSq,coord,dot,j]
    unfold denom at *
    grind

theorem cancelPositive {c x y : R} (h : 0 < c) (k : c*x=c*y) : x=y := by
  have i : c*(x-y)=0 := by grind
  rw [zeroProduct] at i
  grind

theorem chart (p : roots R) (z : R) :
    ∃ s c : R, openUnit s ∧ 0 < c ∧ c*s=z ∧ c*c*denom s=1 := by
  have i := nonnegative z
  obtain ⟨c,b,a⟩ := p (1+z*z) (by grind)
  let s := z/c
  have h : c*s=z := by unfold s; grind
  have w := congrArg (fun u => u*u) h
  have v : c*c*denom s=1 := by unfold denom; grind
  have t : 0 < denom s := by
    apply Classical.byContradiction
    intro n
    have u := mul_nonneg (nonnegative c) (show 0 ≤ -denom s by grind)
    grind
  have r : unit s := squareUnit.mp (by unfold denom at t; grind)
  refine ⟨s,c,?_,b,h,v⟩
  unfold unit at r
  unfold denom at t
  unfold openUnit
  have y : s ≠ -1 := by intro l; rw [l] at t; grind
  have x : s ≠ 1 := by intro l; rw [l] at t; grind
  constructor
  · apply Classical.byContradiction; intro l; exact y (le_antisymm (by grind) r.1)
  · apply Classical.byContradiction; intro l; exact x (le_antisymm r.2 (by grind))

theorem vertical (pos : ∀ s, openUnit s → 0 < F s)
    (l : ∀ s, openUnit s → F s*F s=F 0*F 0*denom s)
    (h : openUnit s) (j : 0 < t) (k : t*t*denom s=1) : t*F s=F 0 := by
  have a := congrArg (fun z => z*F 0*F 0) k
  have b := congrArg (fun z => z*t*t) (l s h)
  have d : (t*F s+F 0)*(t*F s-F 0)=0 := by grind
  have w := mul_pos j (pos s h)
  have q := pos 0 (by unfold openUnit; grind)
  rw [zeroProduct] at d
  grind

theorem ellipseCrosses (p : roots R) (pos : ∀ s, openUnit s → 0 < F s)
    (l : ∀ s, openUnit s → F s*F s=F 0*F 0*denom s) : crosses (profile F) := by
  intro a
  by_cases k : a.1=0
  · exact ⟨(1,0),Or.inl rfl,by simp only [dot,k]; grind⟩
  obtain ⟨s,c,h,j,w,m⟩ := chart p (-(a.2*F 0)/a.1)
  have b := vertical pos l h j m
  have z : a.1*(c*s)= -(a.2*F 0) := by rw [w]; grind
  have i := congrArg (fun z => z*a.2) b
  refine ⟨(s,F s),profilePoint F h, cancelPositive j ?_⟩
  simp only [dot]
  grind

theorem oneReference (e : doubling R) (p : roots R)
    (pos : ∀ s, openUnit s → 0 < F s)
    (j : r (1,0)=(1,0)) (m : reciprocal (profile F) r (1,0))
    (h : recognizes (profile F) r) (f : segment (profile F) K) (q : allowed (profile F) K r) :
    K=disk (1,0) (0,1/F 0) := by
  have z := pos 0 (by unfold openUnit; grind)
  have l : ∀ s, openUnit s → F s*F s=F 0*F 0*denom s :=
    fun _ w => ellipseLaw e pos j m h f q w
  exact exactBody (ellipseCrosses p pos l) h (ellipseSphere z l) f q

theorem otherCoefficient (e : doubling R)
    (pos : ∀ s, openUnit s → 0 < F s)
    (j : r (1,0)=(1,0)) (m : reciprocal (profile F) r (1,0))
    (h : recognizes (profile F) r) (f : segment (profile F) K) (q : allowed (profile F) K r)
    (p : openUnit s) : (r (s,F s)).2*(F 0*F 0)=F s := by
  have w := ellipseLaw e pos j m h f q p
  have a := h _ (profilePoint F p)
  simp only [dot,coordinateRow j m p] at a
  have z := congrArg (fun v => v*(F 0*F 0)) a
  apply cancelPositive (pos s p)
  unfold denom at w
  grind

/- Finite control. A diamond with just the axis settings passes the
   reciprocal and matching requirements but misses a line. -/
def axes (v : R × R) := v=(1,0) ∨ v=(0,1) ∨ v=(-1,0) ∨ v=(0,-1)
def diamond (v : R × R) := unit (v.1+v.2) ∧ unit (v.1-v.2)

theorem signedMix {s t w : R} (a : unit s) (b : unit t) (i : 0 ≤ w) (j : w ≤ 1) :
    unit (w*s+(1-w)*t) := by
  have l := mul_le_mul_of_nonneg_left a.1 i
  have m := mul_le_mul_of_nonneg_left a.2 i
  have k : 0 ≤ 1-w := by grind
  have x := mul_le_mul_of_nonneg_left b.1 k
  have y := mul_le_mul_of_nonneg_left b.2 k
  unfold unit
  grind

theorem diamondConvex : convex (diamond (R:=R)) := by
  intro u v a b t i j
  have m := signedMix a.1 b.1 i j
  have n := signedMix a.2 b.2 i j
  simp only [diamond,unit,combine] at *
  grind

theorem axisExample :
    recognizes (axes (R:=R)) id ∧ (∀ v : R × R, reciprocal axes id v) ∧
    allowed (axes (R:=R)) diamond id ∧ segment (axes (R:=R)) diamond ∧
    ¬ crosses (axes (R:=R)) ∧
    disk (1,0) (0,1) ((3/5,4/5) : R × R) ∧ ¬ diamond ((3/5,4/5) : R × R) := by
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · intro v h
    rcases h with rfl|rfl|rfl|rfl <;> simp only [dot,id] <;> grind
  · intro x v _
    simp only [dot,id]
    grind
  · intro v h u m
    rcases h with rfl|rfl|rfl|rfl <;> simp only [dot,id,diamond,unit] at * <;> grind
  · intro v h t k
    rcases h with rfl|rfl|rfl|rfl <;> simp only [diamond,unit,scale] at * <;> grind
  · intro c
    obtain ⟨v,m,j⟩ := c (1,1)
    rcases m with rfl|rfl|rfl|rfl <;> simp only [dot] at j <;> grind
  · simp only [disk,normSq,dot,coord]
    grind
  · simp only [diamond,unit]
    grind

#check dot
#print axioms dot
#check area
#print axioms area
#check scale
#print axioms scale
#check combine
#print axioms combine
#check coord
#print axioms coord
#check normSq
#print axioms normSq
#check disk
#print axioms disk
#check unit
#print axioms unit
#check frame
#print axioms frame
#check crosses
#print axioms crosses
#check recognizes
#print axioms recognizes
#check allowed
#print axioms allowed
#check reciprocal
#print axioms reciprocal
#check segment
#print axioms segment
#check convex
#print axioms convex
#check sphere
#print axioms sphere
#check nonnegative
#print axioms nonnegative
#check zeroProduct
#print axioms zeroProduct
#check squareUnit
#print axioms squareUnit
#check determinant
#print axioms determinant
#check independent
#print axioms independent
#check inject
#print axioms inject
#check expand
#print axioms expand
#check onto
#print axioms onto
#check basis
#print axioms basis
#check positive
#print axioms positive
#check transverse
#print axioms transverse
#check pairing
#print axioms pairing
#check pathUnit
#print axioms pathUnit
#check fills
#print axioms fills
#check parallel
#print axioms parallel
#check radial
#print axioms radial
#check homogeneous
#print axioms homogeneous
#check radialTest
#print axioms radialTest
#check exactBody
#print axioms exactBody
#check recognition
#print axioms recognition
#check interval
#print axioms interval
#check denom
#print axioms denom
#check ratio
#print axioms ratio
#check arc
#print axioms arc
#check doubling
#print axioms doubling
#check interior
#print axioms interior
#check ratioEq
#print axioms ratioEq
#check crossBound
#print axioms crossBound
#check squareCross
#print axioms squareCross
#check quotientStep
#print axioms quotientStep
#check ratioBound
#print axioms ratioBound
#check productBound
#print axioms productBound
#check quadratic
#print axioms quadratic
#check bisect
#print axioms bisect
#check rigid
#print axioms rigid
#check oneAnchor
#print axioms oneAnchor
#check openUnit
#print axioms openUnit
#check profile
#print axioms profile
#check roots
#print axioms roots
#check invertScale
#print axioms invertScale
#check profilePoint
#print axioms profilePoint
#check pointMember
#print axioms pointMember
#check intervalOpen
#print axioms intervalOpen
#check coordinateRow
#print axioms coordinateRow
#check arcFromReader
#print axioms arcFromReader
#check chooseInterval
#print axioms chooseInterval
#check ellipseLaw
#print axioms ellipseLaw
#check ellipseSphere
#print axioms ellipseSphere
#check cancelPositive
#print axioms cancelPositive
#check chart
#print axioms chart
#check vertical
#print axioms vertical
#check ellipseCrosses
#print axioms ellipseCrosses
#check oneReference
#print axioms oneReference
#check otherCoefficient
#print axioms otherCoefficient
#check axes
#print axioms axes
#check diamond
#print axioms diamond
#check signedMix
#print axioms signedMix
#check diamondConvex
#print axioms diamondConvex
#check axisExample
#print axioms axisExample

end PlanarRecognition
