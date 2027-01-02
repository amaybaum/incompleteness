import Exact
namespace Four
open Lean.Grind
variable {R S E C : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

structure Probes (S : Type) where
  o : S
  a : S
  b : S
  c : S

def ZeroOn (w : Probes S) (f : S → R) :=
  f w.a = f w.o ∧ f w.b = f w.o ∧ f w.c = f w.o

def Rank3 (w : Probes S) (f g h : S → R) :=
  ∀ x y z : R, ZeroOn w (fun s => x*f s + y*g s + z*h s) →
    x = 0 ∧ y = 0 ∧ z = 0

def Rank2 (w : Probes S) (f g : S → R) :=
  ∀ x y : R, ZeroOn w (fun s => x*f s + y*g s) → x = 0 ∧ y = 0

variable (M : Model R S E C)
def Two : Prop := ∃ (c : C) (t : E × E) (w : Probes S) (l n : E),
  Rank3 w (p M c) (M.read l) (M.read n) ∧ Rank2 w (p M c) (M.j c t)

def Small : Prop := ∃ (c : C) (t : E × E) (w : Probes S) (l : E),
  Rank3 w (p M c) (M.read l) (M.j c t)

theorem pair_of_triple {w : Probes S} {f g h : S → R}
    (hr : Rank3 w f g h) : Rank2 w f h := by
  intro x z hz
  have hh := hr x 0 z (by unfold ZeroOn at *; grind)
  exact ⟨hh.1,hh.2.2⟩

theorem link_of_rank {c : C} {w : Probes S} {t : E × E}
    (h : Rank2 w (p M c) (M.j c t)) : R4 M := by
  apply Classical.byContradiction
  intro bad
  have row (s : S) : (M.j c t (M.b c) - M.j c t (M.a c))*p M c s +
      1*M.j c t s = M.j c t (M.b c) := by
    have eq := all_line M bad c s t
    grind
  have z := (h _ _ ⟨(row w.a).trans (row w.o).symm,
                    (row w.b).trans (row w.o).symm,
                    (row w.c).trans (row w.o).symm⟩).2
  have : (0:R) < 1 := OrderedRing.zero_lt_one
  grind

/-- Two equations in three unknowns. Minors solve the rank-two case.
    If all vanish, use any nonzero entry or a coordinate vector. -/
theorem null2 (a b c d e f : R) :
    ∃ x y z : R, ¬ (x = 0 ∧ y = 0 ∧ z = 0) ∧
      a*x + b*y + c*z = 0 ∧ d*x + e*y + f*z = 0 := by
  by_cases h : b*f-c*e = 0 ∧ c*d-a*f = 0 ∧ a*e-b*d = 0
  · by_cases ha : a = 0 ∧ b = 0
    · by_cases hd : d = 0 ∧ e = 0
      · refine ⟨1,0,0,?_,?_,?_⟩ <;> have := (show (0:R) < 1 from OrderedRing.zero_lt_one) <;> grind
      · exact ⟨e,-d,0,by grind,by grind,by grind⟩
    · exact ⟨b,-a,0,by grind,by grind,by grind⟩
  · exact ⟨b*f-c*e,c*d-a*f,a*e-b*d,h,by grind,by grind⟩

def Span2 (u v f : S → R) :=
  ∃ a b k : R, ∀ s, f s = a*u s + b*v s + k

theorem dep2 {u v f g h : S → R} (w : Probes S)
    (hf : Span2 u v f) (hg : Span2 u v g) (hh : Span2 u v h) : ¬ Rank3 w f g h := by
  obtain ⟨a,d,k,h1⟩ := hf
  obtain ⟨b,e,l,h2⟩ := hg
  obtain ⟨c,i,m,h3⟩ := hh
  obtain ⟨x,y,z,hn,hx,hy⟩ := null2 a b c d e i
  have con (s : S) : x*f s+y*g s+z*h s = x*k+y*l+z*m := by
    rw [h1,h2,h3]
    have h4 := congrArg (fun q => q*u s) hx
    have h5 := congrArg (fun q => q*v s) hy
    grind
  intro ok
  exact hn (ok x y z ⟨(con w.a).trans (con w.o).symm,
    (con w.b).trans (con w.o).symm,(con w.c).trans (con w.o).symm⟩)

def Bias (x : R) := 1 < 4*x ∧ 4*x < 3

def R5 := ∃ a b c : S, M.sharp a ∧ M.sharp b ∧ M.sharp c ∧
  Bias (M.read (M.ask a) b) ∧ Bias (M.read (M.ask a) c) ∧
  Bias (M.read (M.ask b) a) ∧ Bias (M.read (M.ask b) c) ∧
  Bias (M.read (M.ask c) a) ∧ Bias (M.read (M.ask c) b)

structure Plane (u v : S → R) : Prop where
  direct : ∀ e, Span2 u v (M.read e)
  joint : ∀ c t, Span2 u v (M.j c t)

structure Center (o : S) : Prop where
  top : ∀ a, M.sharp a → M.read (M.ask a) a = 1
  half : ∀ a, M.sharp a → 2*M.read (M.ask a) o = 1

theorem dom {d x y : R} (hd : 2*d = 1) (hx : Bias x) (hy : Bias y) :
    Geometry.Row (1-d) (x-d) (y-d) := by
  unfold Bias at *
  apply Geometry.balancedRow <;> grind

theorem rank_balanced {o : S} (ht : Center M o) (h : R5 M) :
    ∃ w : Probes S, ∃ f g i : E, Rank3 w (M.read f) (M.read g) (M.read i) := by
  obtain ⟨a,b,c,ha,hb,hc,ab,ac,ba,bc,ca,cb⟩ := h
  refine ⟨⟨o,a,b,c⟩,M.ask a,M.ask b,M.ask c,?_⟩
  intro x y z hz
  have av := ht.half a ha
  have bv := ht.half b hb
  have cv := ht.half c hc
  have eq : M.read (M.ask b) o = M.read (M.ask a) o := by grind
  have eq' : M.read (M.ask c) o = M.read (M.ask a) o := by grind
  simp only [ZeroOn,ht.top a ha,ht.top b hb,ht.top c hc,eq,eq'] at hz
  apply Geometry.injective_table (dom av ba ca) (dom av ab cb) (dom av ac bc) <;> grind

end Four
#print axioms Four.link_of_rank
#print axioms Four.rank_balanced
