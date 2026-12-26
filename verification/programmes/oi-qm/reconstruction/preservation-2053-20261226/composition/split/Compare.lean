import SplitFilter
/- Comparison against a negative entry after a pair of agreements. -/
open Lean.Grind Std Distill Join SplitFilter
namespace SplitCompare
open OrderedRing
variable {R : Type} [Field R]

def dot (u v : Row R) := u.a*v.a+u.b*v.b+u.c*v.c
def matchAt (u v : Grid R) := dot u.a v.a + dot u.b v.b + dot u.c v.c
def shift (v : Tab R) (i j : Z) : Grid R := mk fun r s => v (i+r) (j-s)

theorem literal (v w : Tab R) (i j : Z) :
    matchAt (mk w) (shift v i j) = Family.compareAt w v i j := rfl

set_option maxHeartbeats 900000 in
theorem pair_central (w : Tab R) : central (mk (pair w)) := by
  simp only [central,Join.mk,pair,sigma,sum3,plus3,minus3]
  grind

set_option maxHeartbeats 900000 in
theorem triple_central (w : Tab R) : central (mk (triple w)) := by
  simp only [central,Join.mk,triple,sigma,sum3,plus3,minus3]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

theorem preserves {u : Grid R} (h : valid u) (n : Nat) : valid (agree u n) := by
  have p := (row_ok h.1 n).1
  have q := (row_ok h.2.1 n).1
  have r := (row_ok h.2.2 n).1
  simp only [agree,valid,ok] at p q r ⊢
  grind

def below (v : Row R) (V : R) := v.a≤V ∧ v.b≤V ∧ v.c≤V

theorem rowbound (v : Row R) : ∃ V : R, 0<V ∧ below v V := by
  refine ⟨3+v.a*v.a+v.b*v.b+v.c*v.c,?_⟩
  have pos (x : R) : x ≤ 1+x*x := by
    have := sq (x-1); have := sq x; grind
  have := pos v.a
  have := pos v.b
  have := pos v.c
  have := sq v.a
  have := sq v.b
  have := sq v.c
  unfold below; grind

theorem score (v : Grid R) :
    ∃ V : R, 0<V ∧ ∀ u : Grid R, valid u → matchAt u v ≤ u.a.a*v.a.a + V*(total u-u.a.a) := by
  obtain ⟨U,hU,a⟩ := rowbound v.a
  obtain ⟨T,hT,b⟩ := rowbound v.b
  obtain ⟨W,hW,c⟩ := rowbound v.c
  let V := U+T+W
  have p : below v.a V ∧ below v.b V ∧ below v.c V := by
    simp only [below,V] at *; grind
  refine ⟨V,by unfold V; grind,?_⟩
  intro u hu
  have := mul_le_mul_of_nonneg_left p.1.2.1 hu.1.2.1
  have := mul_le_mul_of_nonneg_left p.1.2.2 hu.1.2.2
  have := mul_le_mul_of_nonneg_left p.2.1.1 hu.2.1.1
  have := mul_le_mul_of_nonneg_left p.2.1.2.1 hu.2.1.2.1
  have := mul_le_mul_of_nonneg_left p.2.1.2.2 hu.2.1.2.2
  have := mul_le_mul_of_nonneg_left p.2.2.1 hu.2.2.1
  have := mul_le_mul_of_nonneg_left p.2.2.2.1 hu.2.2.2.1
  have := mul_le_mul_of_nonneg_left p.2.2.2.2 hu.2.2.2.2
  simp only [total,mass,matchAt,dot]; grind

def Good (F : Grid R → Prop) (v : Grid R) : Prop :=
  ∀ u : Grid R, F u → ∀ n m : Nat, 0 < n → 0 < m →
   0 ≤ matchAt (agree (agree u n) m) v

theorem impossible (arch : Distill.Arch R) {F : Grid R → Prop} {v : Grid R}
    (hv : v.a.a<0) (checked : Good F v)
    (u : Grid R) (hu : F u) (pos : valid u) (all : ∀ K : R, 3 ≤ K → grows u K) :
    False := by
  obtain ⟨V,hV,score⟩ := score v
  let d := -v.a.a
  have hd : 0<d := by unfold d; grind
  obtain ⟨k,hk⟩ := arch d (3*(V+d)) hd
  have kl : 3 ≤ (k:R) := by
    apply Classical.byContradiction
    intro hn
    have := mul_lt_mul_of_pos_right (Std.not_le.mp hn) hd
    grind
  obtain ⟨n,m,p,q,t,b⟩ := all (k:R) kl
  let w := agree (agree u n) m
  have non := checked u hu n m p q
  have sc := score w (preserves (preserves pos n) m)
  have tn : 0 < total w := t
  have est : (k:R)*(total w-w.a.a) ≤ 3*total w := b
  have s : d*total w ≤ (V+d)*(total w-w.a.a) := by
    change 0 ≤ matchAt w v at non
    unfold d
    grind
  have l := mul_le_mul_of_nonneg_left s (show 0 ≤ (k:R) by grind)
  have l2 := mul_le_mul_of_nonneg_left est (show 0 ≤ V+d by grind)
  have l3 := mul_lt_mul_of_pos_right hk tn
  grind

theorem cap_nonlin (arch : Distill.Arch R) {F : Grid R → Prop} (s : Step F)
    {v : Grid R} (hv : v.a.a<0) (checked : Good F v)
    (w : Grid R) (hw : F w) (sym : central w) (g : ¬ SplitFilter.linear w) :
    3*w.a.a ≤ total w := by
  have m : mass w.b=mass w.c := by
    obtain ⟨_,a,b,c⟩ := sym
    unfold mass; grind
  apply Classical.byContradiction
  intro h
  have ex : mass w.b < w.a.a-w.a.b := by
    have := sym.1
    unfold total mass at h
    unfold mass at m ⊢
    grind
  obtain ⟨u,hu,ok,all⟩ := filtered_growth arch s w hw sym g ex
  exact impossible arch hv checked u hu ok all
end SplitCompare
