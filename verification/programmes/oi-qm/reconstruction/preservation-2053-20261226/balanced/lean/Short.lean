import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace ShortWing
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

-- If all four labels have centred coefficient at most 1/2 in magnitude,
-- a single common frame works for every opposite input, even with bias.
abbrev I := Fin 4
structure Rep (R Y : Type) [Field R] [LE R] (c : I → Y → R) where
  a : I → R
  d : I → R
  b : Y → R
  z : Y → I → R
  left : ∀ i, a i*a i+d i*d i=1
  right : ∀ y, b y*b y + z y 0*z y 0 + z y 1*z y 1 + z y 2*z y 2 + z y 3*z y 3 ≤ 1
  gram : ∀ i y, a i*b y+d i*z y i=c i y

theorem posSq (x : R) (h : x ≠ 0) : 0 < x*x := by
  by_cases a : 0 < x
  · exact mul_pos a a
  · have t : 0 < -x := by grind
    have e := mul_pos t t
    grind

theorem factor (a b d c : R)
   (h : 4*((c-a*b)*(c-a*b)) ≤ d*d*(1-b*b)) :
   ∃ z : R, a*b+d*z=c ∧ 4*(z*z) ≤ 1-b*b ∨ (d=0 ∧ a*b=c) := by
  by_cases l : d=0
  · have p : c-a*b=0 := by
      apply Classical.byContradiction
      intro t
      have e := posSq _ t
      subst d
      grind
    exact ⟨0,Or.inr ⟨l,by grind⟩⟩
  · let z := (c-a*b)/d
    have k : z*d=c-a*b := Field.div_mul_cancel l
    have t := sq_nonneg (a:=d)
    have pos := posSq _ l
    refine ⟨z,Or.inl ⟨by grind,?_⟩⟩
    have kk := congrArg (fun x => x*x) k
    apply Classical.byContradiction
    intro bad
    have lt : 1-b*b < 4*(z*z) := by grind
    have g := mul_lt_mul_of_pos_left lt pos
    grind

theorem common {Y : Type} (a d : I → R) (b : Y → R) (c : I → Y → R)
    (u : ∀ i, a i*a i+d i*d i=1) (v : ∀ y, b y*b y≤1)
    (h : ∀ i y, 4*((c i y-a i*b y)*(c i y-a i*b y)) ≤ (1-a i*a i)*(1-b y*b y)) :
    Nonempty (Rep R Y c) := by
  have step (y : Y) (i : I) : ∃ z, a i*b y+d i*z=c i y ∧ 4*(z*z)≤1-b y*b y := by
    have k := h i y
    rw [show 1-a i*a i=d i*d i by have := u i; grind] at k
    obtain ⟨z,e|e⟩ := factor _ _ _ _ k
    · exact ⟨z,e⟩
    · exact ⟨0,by have := v y; grind⟩
  let z := fun y i => Classical.choose (step y i)
  have zs (y : Y) (i : I) : a i*b y+d i*z y i=c i y ∧ 4*(z y i*z y i)≤1-b y*b y :=
    Classical.choose_spec (step y i)
  refine ⟨⟨a,d,b,z,u,?_,fun i y => (zs y i).1⟩⟩
  intro y
  have k := (zs y 0).2
  have l := (zs y 1).2
  have m := (zs y 2).2
  have n := (zs y 3).2
  grind

-- The gained matrix has squared Frobenius norm at most 1/4.
theorem gains {u v r s a b c d : R}
    (h : u*u+v*v≤1) (k : r*r+s*s≤1)
    (pa : 4*(a*a)≤1) (pb : 4*(b*b)≤1) (pc : 4*(c*c)≤1) (pd : 4*(d*d)≤1) :
    4*((u*a*r)*(u*a*r)+(u*b*s)*(u*b*s)+(v*c*r)*(v*c*r)+(v*d*s)*(v*d*s)) ≤ 1 := by
  have sq (t : R) : 0 ≤ t*t := by have := sq_nonneg (a:=t); grind
  have i := mul_le_mul_of_nonneg_right pa (sq (u*r))
  have j := mul_le_mul_of_nonneg_right pb (sq (u*s))
  have l := mul_le_mul_of_nonneg_right pc (sq (v*r))
  have m := mul_le_mul_of_nonneg_right pd (sq (v*s))
  have t := mul_le_mul_of_nonneg_right h (show 0 ≤ r*r+s*s by
    have := sq r
    have := sq s
    grind)
  grind
end ShortWing
