import SplitFilter
open Lean.Grind Std Distill SplitFilter
namespace SplitAxis
open OrderedRing
variable {R : Type} [Field R]

def H (w : Grid R) := mass w.a
def A (w : Grid R) := mass w.b
def B (w : Grid R) := w.a.a-w.a.b
def axis (w : Grid R) : Prop := central w ∧ SplitFilter.linear w
def Y (w : Grid R) : Grid R :=
  let v : Grid R := ⟨⟨w.a.a,w.b.a,w.c.a⟩,⟨w.a.b,w.b.b,w.c.b⟩,⟨w.a.c,w.b.c,w.c.c⟩⟩
  agree v 2
def mulGrid (k : R) (w : Grid R) : Grid R := ⟨scale k w.a,scale k w.b,scale k w.c⟩
def offset (w : Grid R) := 3*(join (join w.a w.b) w.c).b

theorem balance (w : Grid R) (h : axis w) :
    offset w = H w * A w * A w - B w * B w * B w := by
  simp only [axis,central,SplitFilter.linear] at h
  simp only [offset,join,H,A,B,mass]
  grind

theorem scale_effect (w : Grid R) (k : R) (h : axis w) :
    axis (mulGrid k w) ∧ H (mulGrid k w)=k*H w ∧ A (mulGrid k w)=k*A w ∧ B (mulGrid k w)=k*B w := by
  simp only [axis,central,SplitFilter.linear,mulGrid,scale,H,A,B,mass] at *
  grind

theorem x_effect (w : Grid R) (n : Nat) (h : axis w) :
    axis (power w n) ∧ H (power w n)=(H w)^n ∧
    A (power w n)=(A w)^n ∧ B (power w n)=(B w)^n := by
  obtain ⟨⟨p,u,v,l⟩,q,z⟩ := h
  have k : w.c=w.b := by
    change (⟨w.c.a,w.c.b,w.c.c⟩ : Row R)=⟨w.b.a,w.b.b,w.b.c⟩
    rw [← u,← v,← l,q]
  obtain ⟨e1,e2⟩ := centre_power w.a n p
  obtain ⟨f1,f2⟩ := centre_power w.b n q
  rw [z] at f2
  simp only [axis,central,SplitFilter.linear,power,H,A,B,mass_pow,k]
  grind

theorem y_effect (w : Grid R) (h : axis w) :
    axis (Y w) ∧
    3*H (Y w)=H w*H w+2*A w*A w+6*B w*B w ∧
    3*A (Y w)=2*H w*A w+A w*A w+6*B w*B w ∧
    3*B (Y w)=(2*H w+4*A w)*B w+3*B w*B w := by
  simp only [axis,central,SplitFilter.linear,Y,agree,repeatRow,join,H,A,B,mass] at *
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

structure Access (F : Grid R → Prop) : Prop where
  normalise (w : Grid R) (k : R) : F w → 0<k → F (mulGrid k w)
  balanced (w : Grid R) : F w → 0 ≤ offset w
  xn (w : Grid R) (n : Nat) : F w → 0<n → F (power w n)
  y2 (w : Grid R) : F w → F (Y w)

def ratios (F : Grid R → Prop) (a b : R) :=
   ∃ w : Grid R, F w ∧ axis w ∧ H w=1 ∧ a=A w ∧ b=B w

theorem pass {F : Grid R → Prop} (t : Access F) (a b : R) (h : ratios F a b) : b*b*b ≤ a*a := by
  obtain ⟨w,hw,hw0,e,u,v⟩ := h
  have p := t.balanced _ hw
  rw [balance w hw0,e,← u,← v] at p
  grind

omit [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem powers {F : Grid R → Prop} (t : Access F) (a b : R) (h : ratios F a b)
    (n : Nat) (hn : 0<n) : ratios F (a^n) (b^n) := by
  obtain ⟨w,hw,hw0,e,u,v⟩ := h
  obtain ⟨j,k,l,z⟩ := x_effect w n hw0
  exact ⟨_,t.xn _ n hw hn,j,by rw [k,e,Semiring.one_pow], by rw [l,u],by rw [z,v]⟩

theorem norm {F : Grid R → Prop} (t : Access F) (w : Grid R) (hw : F w) (h : axis w)
    (hp : 0<H w) : ∃ k:R, 0<k ∧ k*H w=1 ∧ ratios F (k*A w) (k*B w) := by
  let k := 1/H w
  have eq : k*H w=1 := Field.div_mul_cancel (by grind)
  have kp : 0<k := by
    apply Classical.byContradiction; intro hn
    have := mul_nonpos_of_nonpos_of_nonneg (Std.not_lt.mp hn) (le_of_lt hp)
    grind
  obtain ⟨z,h1,h2,h3⟩ := scale_effect w k h
  exact ⟨k,kp,eq,_,t.normalise w _ hw kp,z,h1.trans eq,h2.symm,h3.symm⟩

theorem step {F : Grid R → Prop} (t : Access F) (a b : R) (h : ratios F a b) :
    ratios F ((2*a+a*a+6*b*b)/(1+2*a*a+6*b*b)) (((2+4*a)*b+3*b*b)/(1+2*a*a+6*b*b)) := by
  obtain ⟨w,hw,hw0,hw1,u,v⟩ := h
  obtain ⟨yc,yh,ya,yb⟩ := y_effect w hw0
  rw [hw1,← u,← v] at yh ya yb
  have pos : 0 < 1+2*a*a+6*b*b := by have := sq a; have := sq b; grind
  have hp : 0 < H (Y w) := by grind
  obtain ⟨k,kp,keq,z⟩ := norm t _ (t.y2 _ hw) yc hp
  have aux (x p : R) (he : 3*x=p) : p/(1+2*a*a+6*b*b)=k*x := by
    have e : (p/(1+2*a*a+6*b*b))*(1+2*a*a+6*b*b)=p := Field.div_mul_cancel (by grind)
    have e' : (k*x)*(1+2*a*a+6*b*b)=p := by
      rw [show 1+2*a*a+6*b*b=3*H (Y w) by grind]
      rw [show k*x*(3*H (Y w))=3*x*(k*H (Y w)) by grind,keq]
      grind
    exact Std.le_antisymm (Distill.cancel (by rw [e,e']; exact le_refl _) pos) (Distill.cancel (by rw [e,e']; exact le_refl _) pos)
  rw [aux _ _ (show 3*A (Y w)=2*a+a*a+6*b*b by grind),aux _ _ (show 3*B (Y w)=(2+4*a)*b+3*b*b by grind)]
  exact z
end SplitAxis
