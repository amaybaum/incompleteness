import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- The first-sign masses are r and 1-r, identical in both compared
   mixtures. The target occupies p and q of those masses. All failures
   below are joint masses, before conditioning on an input or sign. -/
namespace RepeatTransfer

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b c d e f g h i j k l m n p q r s t u v w x y z : R}

def part (x p : R) := 0 ≤ x ∧ x ≤ p
def unit (x : R) := part x 1
def band (e x : R) := -e ≤ x ∧ x ≤ e

/-- Cell order ++, +-, -+, --, with failures in positions two and three. -/
def cell (r x y : R) := ((r-x,x),(y,1-r-y))
def pay (a b c d : R) (P : (R × R) × (R × R)) :=
  a*P.1.1+b*P.1.2+c*P.2.1+d*P.2.2
def close (r x y f g e : R) :=
  ∀ a b c d, unit a → unit b → unit c → unit d →
    band e (pay a b c d (cell r x y)-pay a b c d (cell r f g))
def diamond (e x y : R) := band e (x+y) ∧ band e (x-y)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem difference (r x y f g a b c d : R) :
    pay a b c d (cell r x y)-pay a b c d (cell r f g)=
    (b-a)*(x-f)+(c-d)*(y-g) := by
  simp only [pay,cell]
  grind

theorem corners (j : close r x y f g e) : diamond e (x-f) (y-g) := by
  have a : unit (0:R) := by unfold unit part; grind
  have b : unit (1:R) := by unfold unit part; grind
  have h := j 0 1 1 0 a b b a
  have k := j 0 1 0 1 a b a b
  rw [difference] at h k
  unfold diamond band
  unfold band at h k
  grind

theorem productBound (p : unit a) (q : unit b) : band 1 (b-a) := by
  unfold unit part at p q
  unfold band
  grind

theorem signedScale (p : band 1 a) (x : R) :
    (0 ≤ x ∧ band x (a*x)) ∨ (x ≤ 0 ∧ band (-x) (a*x)) := by
  by_cases w : 0 ≤ x
  · have f := mul_le_mul_of_nonneg_right p.1 w
    have g := mul_le_mul_of_nonneg_right p.2 w
    left
    unfold band
    grind
  · have f := mul_le_mul_of_nonneg_right p.1 (show 0 ≤ -x by grind)
    have g := mul_le_mul_of_nonneg_right p.2 (show 0 ≤ -x by grind)
    right
    unfold band
    grind

theorem dual (j : diamond e x y) (p : band 1 a) (q : band 1 b) :
    band e (a*x+b*y) := by
  have f := signedScale p x
  have g := signedScale q y
  unfold diamond at j
  unfold band at *
  grind

theorem tv : close r x y f g e ↔ diamond e (x-f) (y-g) := by
  constructor
  · exact corners
  · intro z a b c d ha hb hc hd
    rw [difference]
    exact dual z (productBound ha hb) (productBound hd hc)

theorem oneSign (j : diamond e x y) : band e x ∧ band e y := by
  unfold diamond band at j
  unfold band
  grind

def capacity (r p q a b : R) :=
  part p r ∧ part q (1-r) ∧ part a r ∧ part b (1-r)
def data (r p q a b e x y u v f g : R) :=
  capacity r p q a b ∧ part x p ∧ part y q ∧ part u (r-p) ∧
    part v (1-r-q) ∧ part f a ∧ part g b ∧ close r (x+u) (y+v) f g e
def law (P : (R × R) × (R × R)) :=
  0 ≤ P.1.1 ∧ 0 ≤ P.1.2 ∧ 0 ≤ P.2.1 ∧ 0 ≤ P.2.2 ∧
  P.1.1+P.1.2+P.2.1+P.2.2=1

theorem normalized (z : data r p q a b e x y u v f g) :
    law (cell r (x+u) (y+v)) ∧ law (cell r f g) := by
  unfold data capacity part at z
  simp only [law,cell]
  grind

def cut (p a i : R) := i ≤ p ∧ i ≤ a ∧ (i=p ∨ i=a)
def optimum (p q a b e t : R) :=
  ∃ i j, cut p a i ∧ cut q b j ∧ cut (p+q) (i+j+e) t

theorem choose (p a : R) : ∃ i, cut p a i := by
  by_cases h : p ≤ a
  · exact ⟨p,by unfold cut; grind⟩
  · exact ⟨a,by unfold cut; grind⟩

theorem chooseTotal (p q a b e : R) : ∃ t, optimum p q a b e t := by
  obtain ⟨i,m⟩ := choose p a
  obtain ⟨j,n⟩ := choose q b
  obtain ⟨t,w⟩ := choose (p+q) (i+j+e)
  exact ⟨t,i,j,m,n,w⟩

theorem necessary (z : data r p q a b e x y u v f g) :
    x ≤ p ∧ x ≤ a+e ∧ y ≤ q ∧ y ≤ b+e ∧ x+y ≤ a+b+e := by
  obtain ⟨_,j,k,l,m,n,o,w⟩ := z
  have h := tv.mp w
  have t := oneSign h
  unfold part at *
  unfold diamond at h
  unfold band at h t
  grind

theorem upper (z : data r p q a b e x y u v f g) (w : 0 ≤ e)
    (h : optimum p q a b e t) : x+y ≤ t := by
  obtain ⟨i,j,k,l,m⟩ := h
  have n := necessary z
  unfold cut at k l m
  grind

theorem signed (z : data r p q a b e x y u v f g) (h : cut p (a+e) i) : x ≤ i := by
  have n := necessary z
  unfold cut at h
  grind

theorem overflow (k : part p r) (l : part a r) (m : cut p a i) :
    part (a-i) (r-p) ∧ 0 ≤ i := by
  unfold cut at m
  unfold part at *
  grind

theorem split (h : cut p a i) (k : cut q b j) (z : 0 ≤ e)
    (v : cut (p+q) (i+j+e) t) (l : cut p (i+e) x) :
    i ≤ x ∧ j ≤ t-x ∧ t-x ≤ q ∧ cut p (a+e) x := by
  unfold cut at *
  grind

theorem leftover (s : i ≤ x) (w : j ≤ t-x) (n : t ≤ i+j+e) :
    diamond e (x+(a-i)-a) (t-x+(b-j)-b) := by
  unfold diamond band
  grind

/-- Spend additional failure budget on the designated sign first. -/
theorem allocate (c : capacity r p q a b) (z : 0 ≤ e) (w : optimum p q a b e t) :
    ∃ x y u v, data r p q a b e x y u v a b ∧ x+y=t ∧ cut p (a+e) x := by
  obtain ⟨i,j,h,k,m⟩ := w
  obtain ⟨x,l⟩ := choose p (i+e)
  obtain ⟨f,g,n,o⟩ := split h k z m l
  have s := overflow c.1 c.2.2.1 h
  have d := overflow c.2.1 c.2.2.2 k
  refine ⟨x,t-x,a-i,b-j,?_,by grind,o⟩
  exact ⟨c,⟨le_trans s.2 f,l.1⟩,⟨le_trans d.2 g,n⟩,s.1,d.1,
    ⟨c.2.2.1.1,le_refl a⟩,⟨c.2.2.2.1,le_refl b⟩,
    tv.mpr (leftover f g m.2.1)⟩

theorem sharp (c : capacity r p q a b) (z : 0 ≤ e) (w : optimum p q a b e t) :
    (∀ x y u v f g, data r p q a b e x y u v f g → x+y ≤ t) ∧
    (∃ x y u v, data r p q a b e x y u v a b ∧ x+y=t) := by
  obtain ⟨x,y,u,v,j,g,_⟩ := allocate c z w
  exact ⟨fun _ _ _ _ _ _ k => upper k z w,⟨x,y,u,v,j,g⟩⟩

theorem sharpSign (c : capacity r p q a b) (z : 0 ≤ e) (w : cut p (a+e) s) :
    (∀ x y u v f g, data r p q a b e x y u v f g → x ≤ s) ∧
    (∃ x y u v, data r p q a b e x y u v a b ∧ x=s) := by
  obtain ⟨t,h⟩ := chooseTotal p q a b e
  obtain ⟨x,y,u,v,j,_,f⟩ := allocate c z h
  exact ⟨fun _ _ _ _ _ _ k => signed k w,⟨x,y,u,v,j,
    le_antisymm (signed j w) (by unfold cut at f w; grind)⟩⟩

theorem conditional (z : data r p q a b e x y u v f g) (h : 0 < p) :
    x/p ≤ 1 ∧ x/p ≤ (a+e)/p := by
  have i := necessary z
  have m : p*(x/p)=x := by grind
  have n : p*((a+e)/p)=a+e := by grind
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
    rw [m]
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
    rw [m,n]
    exact i.2.1

theorem weighted (z : data r p q a b e x y u v f g) (h : 0 < p+q) :
    (x+y)/(p+q) ≤ 1 ∧ (x+y)/(p+q) ≤ (a+b+e)/(p+q) := by
  have i := necessary z
  have m : (p+q)*((x+y)/(p+q))=x+y := by grind
  have n : (p+q)*((a+b+e)/(p+q))=a+b+e := by grind
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
    rw [m]
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left h).mp
    rw [m,n]
    exact i.2.2.2.2

def balanced (p d e x y u v f g : R) :=
  data (1/2) (p/2) ((1-p)/2) (d/2) (d/2) e
    (x/2) (y/2) (u/2) (v/2) (f/2) (g/2)

theorem balancedBound (z : balanced p d e x y u v f g) :
    x ≤ p ∧ x ≤ d+2*e ∧ y ≤ 1-p ∧ y ≤ d+2*e ∧ x+y ≤ 1 ∧ x+y ≤ 2*(d+e) := by
  have n := necessary z
  grind

theorem perfect (j : balanced p 0 0 x y u v f g) : x=0 ∧ y=0 ∧ u=0 ∧ v=0 := by
  unfold balanced data at j
  rw [tv] at j
  unfold part diamond band at j
  refine ⟨?_,?_,?_,?_⟩ <;> exact le_antisymm (by grind) (by grind)

theorem balancedSharp (z : unit p) (h : unit d) (n : 0 ≤ e)
    (w : optimum p (1-p) d d (2*e) t) :
    (∀ x y u v f g, balanced p d e x y u v f g → x+y ≤ t) ∧
    (∃ x y u v, balanced p d e x y u v d d ∧ x+y=t) := by
  obtain ⟨i,j,k,l,m⟩ := w
  have a : capacity (1/2:R) (p/2) ((1-p)/2) (d/2) (d/2) := by
    unfold unit part at z h
    unfold capacity part
    grind
  have b : optimum (p/2) ((1-p)/2) (d/2) (d/2) e (t/2) := by
    refine ⟨i/2,j/2,?_,?_,?_⟩ <;> unfold cut at * <;> grind
  obtain ⟨_,⟨x,y,u,v,g,s⟩⟩ := sharp a n b
  constructor
  · intro X Y U V F G f
    have q := upper f n b
    grind
  · refine ⟨2*x,2*y,2*u,2*v,?_,by grind⟩
    unfold balanced
    rw [show 2*x/2=x by grind, show 2*y/2=y by grind,
      show 2*u/2=u by grind, show 2*v/2=v by grind]
    exact g

theorem rare : balanced (3/1000:R) (1/1000) (1/1000)
    (3/1000) (1/1000) 0 0 (1/1000) (1/1000) ∧
    ((3/1000:R)/(3/1000)=1) ∧ 1-(3/1000+1/1000:R)=249/250 := by
  refine ⟨?_,by grind,by grind⟩
  unfold balanced data
  rw [tv]
  unfold capacity part diamond band
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> grind

theorem exactTableAttack : balanced (1/1000:R) (1/1000) 0
    (1/1000) (1/1000) 0 0 (1/1000) (1/1000) ∧
    ((1/1000:R)/(1/1000)=1) := by
  refine ⟨?_,by grind⟩
  unfold balanced data
  rw [tv]
  unfold capacity part diamond band
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> grind

theorem eventOnly (z : 0 < w) (i : w ≤ 1) (j : 0 ≤ y)
    (k : w*x+(1-w)*y ≤ d+e) : x ≤ (d+e)/w := by
  have n := mul_nonneg (show 0 ≤ 1-w by grind) j
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left z).mp
  rw [show w*((d+e)/w)=d+e by grind]
  grind

theorem transfer (h : band a (x-u)) (j : band b (u-v)) (k : band c (v-y)) :
    band (a+b+c) (x-y) := by
  unfold band at *
  grind

#check part
#print axioms part
#check unit
#print axioms unit
#check band
#print axioms band
#check cell
#print axioms cell
#check pay
#print axioms pay
#check close
#print axioms close
#check diamond
#print axioms diamond
#check difference
#print axioms difference
#check corners
#print axioms corners
#check productBound
#print axioms productBound
#check signedScale
#print axioms signedScale
#check dual
#print axioms dual
#check tv
#print axioms tv
#check oneSign
#print axioms oneSign
#check capacity
#print axioms capacity
#check data
#print axioms data
#check law
#print axioms law
#check normalized
#print axioms normalized
#check cut
#print axioms cut
#check optimum
#print axioms optimum
#check choose
#print axioms choose
#check chooseTotal
#print axioms chooseTotal
#check necessary
#print axioms necessary
#check upper
#print axioms upper
#check signed
#print axioms signed
#check overflow
#print axioms overflow
#check split
#print axioms split
#check leftover
#print axioms leftover
#check allocate
#print axioms allocate
#check sharp
#print axioms sharp
#check sharpSign
#print axioms sharpSign
#check conditional
#print axioms conditional
#check weighted
#print axioms weighted
#check balanced
#print axioms balanced
#check balancedBound
#print axioms balancedBound
#check perfect
#print axioms perfect
#check balancedSharp
#print axioms balancedSharp
#check rare
#print axioms rare
#check exactTableAttack
#print axioms exactTableAttack
#check eventOnly
#print axioms eventOnly
#check transfer
#print axioms transfer

end RepeatTransfer
