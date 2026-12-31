import Std

/-!
Algebraic form of the complementary-product bound with both diagonals.
The table entries below can be unnormalised. The cone uses the scaled
coefficient t = E[XY]/4. No square-root operation is needed.
-/
namespace Bounds

def cone (p s t : Rat) := ∀ u v : Rat, 0 ≤ p*u*u+2*t*u*v+s*v*v

theorem sqnn (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  have a : 0 ≤ -x := by grind
  have := Rat.mul_nonneg a a
  grind

theorem toCone {p s t : Rat} (n : 0 ≤ p) (m : 0 ≤ s)
    (b : t*t ≤ p*s) : cone p s t := by
  intro u v
  have vv := sqnn v
  by_cases z : p = 0
  · subst p
    have ts := sqnn t
    have tt : t*t = 0 := by grind
    rw [Rat.mul_eq_zero] at tt
    have tz : t = 0 := by grind
    subst t
    have h := Rat.mul_nonneg m vv
    grind
  have sq := sqnn (p*u+t*v)
  have h := Rat.mul_nonneg (show 0 ≤ p*s-t*t by grind) vv
  have k : 0 ≤ p*(p*u*u+2*t*u*v+s*v*v) := by grind
  apply Classical.byContradiction
  intro neg
  have neg' := Rat.mul_pos (show 0 < p by grind)
    (show 0 < -(p*u*u+2*t*u*v+s*v*v) by grind)
  grind

theorem fromCone {p s t : Rat} (c : cone p s t) : t*t ≤ p*s := by
  have p0 := c 1 0
  by_cases z : p = 0
  · subst p
    have h := c (s+1) (-t)
    have h' := c 0 1
    have extra := Rat.mul_nonneg (show 0 ≤ s by grind) (sqnn t)
    grind
  have h := c (-t) p
  apply Classical.byContradiction
  intro bad
  have a := Rat.mul_pos (show 0 < p by grind) (show 0 < t*t-p*s by grind)
  grind

theorem compose {p s t r u v : Rat} (a : cone p s t) (b : cone r u v) :
    cone (p+r) (s+u) (t+v) := by
  intro x y
  have := a x y
  have := b x y
  grind

#print axioms toCone
#print axioms fromCone
end Bounds

namespace Bounds

/-- x and y are HALF the respective signed complementary expectations.
    a and b are probabilities of the recorded answer one. -/
structure Row where
  a : Rat
  b : Rat
  x : Rat
  y : Rat
  w : Rat
  left : 0 ≤ a ∧ a ≤ 1
  right : 0 ≤ b ∧ b ≤ 1
  lx : x*x ≤ a*(1-a)
  ry : y*y ≤ b*(1-b)
  pos : 0 ≤ w

structure Table where
  p : Rat
  q : Rat
  r : Rat
  s : Rat
  t : Rat

def valid (z : Table) := cone z.p z.s z.t ∧ cone z.q z.r z.t

def plain (z : Row) : Table :=
  ⟨(1-z.a)*(1-z.b), (1-z.a)*z.b, z.a*(1-z.b), z.a*z.b, z.x*z.y⟩

theorem component (z : Row) : valid (plain z) := by
  have a := z.left
  have b := z.right
  have u : 0 ≤ 1-z.a := by grind
  have v : 0 ≤ 1-z.b := by grind
  have h := Rat.mul_le_mul_of_nonneg_right z.lx (sqnn z.y)
  have k := Rat.mul_le_mul_of_nonneg_left z.ry (Rat.mul_nonneg a.1 u)
  constructor
  · exact toCone (Rat.mul_nonneg u v) (Rat.mul_nonneg a.1 b.1) (by
      simp only [plain]; grind)
  · exact toCone (Rat.mul_nonneg u b.1) (Rat.mul_nonneg a.1 v) (by
      simp only [plain]; grind)

theorem scale {p s t w : Rat} (h : cone p s t) (a : 0 ≤ w) :
    cone (w*p) (w*s) (w*t) := by
  intro x y
  have := Rat.mul_nonneg a (h x y)
  grind

def mix : List Row → Table
  | [] => ⟨0,0,0,0,0⟩
  | z :: zs =>
    let l := plain z
    let r := mix zs
    ⟨z.w*l.p+r.p, z.w*l.q+r.q, z.w*l.r+r.r, z.w*l.s+r.s, z.w*l.t+r.t⟩

theorem admissible (zs : List Row) : valid (mix zs) := by
  induction zs with
  | nil =>
    have c : cone 0 0 0 := by intro u v; grind
    exact ⟨c,c⟩
  | cons z zs ih =>
    exact ⟨compose (scale (component z).1 z.pos) ih.1,
           compose (scale (component z).2 z.pos) ih.2⟩

theorem table (zs : List Row) :
    let z := mix zs
    (4*z.t)*(4*z.t) ≤ 16*z.p*z.s ∧ (4*z.t)*(4*z.t) ≤ 16*z.q*z.r ∧
    -(2*(z.q+z.r)) ≤ 4*z.t ∧ 4*z.t ≤ 2*(z.q+z.r) := by
  have a := fromCone (admissible zs).1
  have b := fromCone (admissible zs).2
  have c := (admissible zs).2 1 1
  have d := (admissible zs).2 1 (-1)
  dsimp only
  grind

#print axioms component
#print axioms admissible
#print axioms table
end Bounds

namespace Bounds

/-- Split the component half-score over columns using the right
answer probabilities. This needs no disk bound on the right. -/
def totalX : List Row → Rat
  | [] => 0
  | z :: zs => z.w*z.x+totalX zs

theorem splitX (zs : List Row) :
    ∃ f g : Rat, totalX zs = f+g ∧
      cone (mix zs).p (mix zs).r f ∧ cone (mix zs).q (mix zs).s g := by
  induction zs with
  | nil =>
    have c : cone 0 0 0 := by intro u v; grind
    exact ⟨0,0,by simp only [totalX]; grind,c,c⟩
  | cons z zs ih =>
    obtain ⟨f,g,e,h,k⟩ := ih
    have l := z.left
    have r := z.right
    have c := toCone (show 0 ≤ 1-z.a by grind) l.1 (by
      have := z.lx
      exact (show z.x*z.x ≤ (1-z.a)*z.a by grind))
    have c0 : cone (plain z).p (plain z).r ((1-z.b)*z.x) := by
      have a := scale c (show 0 ≤ 1-z.b by grind)
      simp only [plain]
      rw [Rat.mul_comm (1-z.a), Rat.mul_comm z.a]
      exact a
    have c1 : cone (plain z).q (plain z).s (z.b*z.x) := by
      have a := scale c r.1
      simp only [plain]
      rw [Rat.mul_comm (1-z.a), Rat.mul_comm z.a]
      exact a
    refine ⟨_,_,?_,compose (scale c0 z.pos) h,compose (scale c1 z.pos) k⟩
    rw [totalX,e]
    grind

theorem columns (zs : List Row) :
    ∃ f g : Rat, totalX zs = f+g ∧ f*f ≤ (mix zs).p*(mix zs).r ∧
                                   g*g ≤ (mix zs).q*(mix zs).s := by
  obtain ⟨f,g,e,h,k⟩ := splitX zs
  exact ⟨f,g,e,fromCone h,fromCone k⟩

#print axioms columns
end Bounds
