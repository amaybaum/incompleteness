import Distill

/- The exceptional C=B case.  F is any class of normalised parameters
   closed under positive-width X agreement and the normalised Y₂ step.
   Only the single balanced record inequality is tested on that class. -/
open Lean.Grind Std Distill
namespace Balanced
open OrderedRing
attribute [local instance] Semiring.natCast
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- Clear the denominator of the ratio a/b throughout the induction. -/
private structure Small (a b : R) : Prop where
  ha : 0 ≤ a
  hb : 0 < b
  tiny : 1000*b ≤ 1
  ratio : 100*a ≤ (1+600*b)*b

/-- The balanced record forces a sharper bound on b once 50*a ≤ b. -/
private theorem sharper {a b : R} (ha : 0 ≤ a) (hb : 0 < b) (r : 50*a ≤ b)
    (test : b*b*b ≤ a*a) : 2500*b ≤ 1 := by
  have h1 := mul_le_mul_of_nonneg_right r ha
  have h2 := mul_le_mul_of_nonneg_left r (le_of_lt hb)
  exact cancel (x:=b*b) (by grind) (mul_pos hb hb)

private theorem growth {a b d p y : R} (ha : 0 ≤ a) (hb : 0 < b) (r : 50*a ≤ b)
    (tiny : 2500*b ≤ 1) (hd : d = 1+2*a*a+6*b*b) (hp : p = (2+4*a)*b+3*b*b)
    (hy : y*d = p) : 3*b ≤ 2*y ∧ 1000*y ≤ 1 := by
  have aa := mul_nonneg ha ha
  have ab := mul_nonneg ha (le_of_lt hb)
  have bb := mul_pos hb hb
  have h1 := mul_le_mul_of_nonneg_right r ha
  have h2 := mul_le_mul_of_nonneg_left r (le_of_lt hb)
  have h3 := mul_le_mul_of_nonneg_right tiny (le_of_lt hb)
  have hd1 : 1 ≤ d := by grind
  have hd2 : 3*d ≤ 4 := by grind
  have hp1 : 2*b ≤ p := by grind
  have hp2 : 1000*p ≤ 1 := by grind
  have h4 := mul_le_mul_of_nonneg_right hd2 (le_of_lt hb)
  have hpos : 0 < d := by grind
  exact ⟨cancel (x:=d) (by grind) hpos,cancel (x:=d) (by grind) hpos⟩

private theorem ratio_step {a b d p x y : R} (ha : 0 ≤ a) (hb : 0 < b)
    (r : 100*a ≤ (1+600*b)*b)
    (hp : p = (2+4*a)*b+3*b*b) (hx : x*d = 2*a+a*a+6*b*b)
    (hy : y*d = p) (hd : 0 < d) (grow : 3*b ≤ 2*y) :
    100*x ≤ (1+600*y)*y := by
  have aa := mul_nonneg ha ha
  have ab := mul_nonneg ha (le_of_lt hb)
  have bb := mul_pos hb hb
  have h1 := mul_le_mul_of_nonneg_right r (show 0 ≤ 2+4*a+3*b by grind)
  have h2 := mul_le_mul_of_nonneg_left (show 2*b ≤ p by grind) (show 0 ≤ y-b by grind)
  have h3 := mul_le_mul_of_nonneg_right grow (le_of_lt hb)
  have h4 : 100*(2*a+a*a+6*b*b) ≤ (1+600*b)*p+600*b*b := by
    rw [hp]; grind
  have h5 : (1+600*b)*p+600*b*b ≤ (1+600*y)*p := by grind
  apply cancel (x:=d) _ hd
  rw [Semiring.mul_assoc 100 x d,hx,Semiring.mul_assoc (1+600*y) y d,hy]
  exact le_trans h4 h5

private theorem advance {a b : R} (s : Small a b) (test : b*b*b ≤ a*a) :
    let d := 1+2*a*a+6*b*b
    let x := (2*a+a*a+6*b*b)/d
    let y := ((2+4*a)*b+3*b*b)/d
    Small x y ∧ 3*b ≤ 2*y := by
  obtain ⟨ha,hb,tiny,ratio⟩ := s
  have aa := mul_nonneg ha ha
  have bb := mul_pos hb hb
  have h1 := mul_le_mul_of_nonneg_right tiny (le_of_lt hb)
  have r : 50*a ≤ b := by grind
  have sharp := sharper ha hb r test
  let d := 1+2*a*a+6*b*b
  let p := (2+4*a)*b+3*b*b
  let x := (2*a+a*a+6*b*b)/d
  let y := p/d
  have hd : 0 < d := by unfold d; grind
  have hn : d ≠ 0 := by grind
  have hx : x*d = 2*a+a*a+6*b*b := Field.div_mul_cancel hn
  have hy : y*d = p := Field.div_mul_cancel hn
  obtain ⟨grow,small⟩ := growth ha hb r sharp rfl rfl hy
  have xp : 0 ≤ x := cancel (x:=d) (by grind) hd
  have yp : 0 < y := by grind
  exact ⟨⟨xp,yp,small,ratio_step ha hb ratio rfl hx hy hd grow⟩, grow⟩

theorem bound (arch : Distill.Arch R) (F : R → R → Prop)
    (pass : ∀ a b, F a b → b*b*b ≤ a*a)
    (powers : ∀ a b, F a b → ∀ n : Nat, 0 < n → F (a^n) (b^n))
    (step : ∀ a b, F a b → F ((2*a+a*a+6*b*b)/(1+2*a*a+6*b*b))
      (((2+4*a)*b+3*b*b)/(1+2*a*a+6*b*b)))
    {a b : R} (ha : 0 ≤ a) (h : F a b) : b ≤ a := by
  apply Classical.byContradiction
  intro hn
  have hab := Std.not_le.mp hn
  obtain ⟨n,hn0,r⟩ := chooseN arch ha hab 100 (by grind)
  have x0 := nonneg ha n
  have y0 := positive (lt_of_le_of_lt ha hab) n
  have seed := powers a b h n hn0
  have small : Small (a^n) (b^n) := by
    have tiny := sharper x0 y0 (by grind) (pass _ _ seed)
    have sq := mul_pos y0 y0
    exact ⟨x0,y0,by grind,by grind⟩
  have loop (k : Nat) : ∃ x y, F x y ∧ Small x y ∧ b^n ≤ y ∧ (k:R)*b^n ≤ 2*y := by
    induction k with
    | zero =>
      refine ⟨_,_,seed,small,le_refl _,?_⟩
      rw [Semiring.natCast_zero]; grind
    | succ k ih =>
      obtain ⟨x,y,f,s,lo,progress⟩ := ih
      obtain ⟨s',grow⟩ := advance s (pass x y f)
      rw [Semiring.natCast_succ]
      exact ⟨_,_,step x y f,s',by grind,by grind⟩
  obtain ⟨k,hk⟩ := arch (b^n) 1 y0
  obtain ⟨x,y,_,s,_,lower⟩ := loop k
  have upper := s.tiny
  grind

#print axioms bound
end Balanced
