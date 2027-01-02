import Projection

namespace Pivot
open Lean.Grind Four
variable {R S E C : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

def dev (p f : S → R) (a b x : S) := f x-f b-p x*(f a-f b)

theorem relation (p f g : S → R) (a b s d : S) (ha : p a = 1) (hb : p b = 0)
    (hs : dev p g a b s ≠ 0) (bad : ¬ Rank3 ⟨b,a,s,d⟩ p f g) :
    dev p f a b d * dev p g a b s = dev p f a b s * dev p g a b d := by
  apply Classical.byContradiction
  intro h
  apply bad
  intro x y z eq
  simp only [ZeroOn,ha,hb] at eq
  have e : x = -(y*(f a-f b)+z*(g a-g b)) := by grind
  have es : y*dev p f a b s + z*dev p g a b s = 0 := by
    have := congrArg (fun q => q*p s) e
    unfold dev
    grind
  have ed : y*dev p f a b d + z*dev p g a b d = 0 := by
    have := congrArg (fun q => q*p d) e
    unfold dev
    grind
  have yy : y = 0 := by
    apply Four.cancel (y:=dev p f a b d * dev p g a b s - dev p f a b s * dev p g a b d)
    · have := congrArg (fun q => q*dev p g a b s) ed
      have := congrArg (fun q => q*dev p g a b d) es
      grind
    · grind
  have zz : z = 0 := Four.cancel (by rw [yy] at es; grind) hs
  grind

theorem plane (p f g : S → R) (a b s : S) (ha : p a = 1) (hb : p b = 0)
    (hs : dev p g a b s ≠ 0) (bad : ∀ d, ¬ Rank3 ⟨b,a,s,d⟩ p f g) : Span2 p g f := by
  let k := dev p f a b s * (dev p g a b s)⁻¹
  refine ⟨f a-f b-k*(g a-g b), k, f b-k*g b, ?_⟩
  intro d
  have h := relation p f g a b s d ha hb hs (bad d)
  have eq : dev p f a b d = k * dev p g a b d := by
    have h1 := congrArg (fun r => r*(dev p g a b s)⁻¹) h
    have h2 := congrArg (fun r => dev p f a b d*r) (Field.mul_inv_cancel hs)
    unfold k
    grind
  unfold dev at eq
  grind

variable (M : Model R S E C)

/-- Every particular strong contact and sharp witness extends to a square.
    The opposite pole, pole and witness stay fixed. -/
def Anchored := ∃ (c : C) (s d : S) (t : E × E) (l : E), M.sharp s ∧
    Rank3 ⟨M.b c,M.a c,s,d⟩ (p M c) (M.read l) (M.j c t)

/-- Every selected response violating the endpoint line works. -/
theorem fixed {o : S} (ct : Center M o) (even : R5 M)
    (c : C) (s : S) (t : E × E)
    (ht : dev (p M c) (M.j c t) (M.a c) (M.b c) s ≠ 0) :
    ∃ d l, Rank3 ⟨M.b c,M.a c,s,d⟩ (p M c) (M.read l) (M.j c t) := by
  apply Classical.byContradiction
  intro nh
  have all (l : E) : Span2 (p M c) (M.j c t) (M.read l) :=
    plane _ _ _ _ _ _ (M.pOne c) (M.pZero c) ht (fun d h => nh ⟨d,l,h⟩)
  obtain ⟨w,f,g,i,hi⟩ := rank_balanced M ct even
  exact dep2 w (all f) (all g) (all i) hi

theorem extend {o : S} (ct : Center M o) (even : R5 M)
    (c : C) (s : S) (bad : ¬ Match M c s) :
    ∃ d t l, Rank3 ⟨M.b c,M.a c,s,d⟩ (p M c) (M.read l) (M.j c t) := by
  have diff : ∃ t, dev (p M c) (M.j c t) (M.a c) (M.b c) s ≠ 0 := by
    apply Classical.byContradiction
    intro none
    apply bad
    apply (product_iff M c s).mpr
    intro t
    have h : dev (p M c) (M.j c t) (M.a c) (M.b c) s = 0 :=
      Classical.byContradiction (fun e => none ⟨t,e⟩)
    unfold dev at h
    grind
  obtain ⟨t,ht⟩ := diff
  obtain ⟨d,l,h⟩ := fixed M ct even c s t ht
  exact ⟨d,t,l,h⟩

/-- The only shape input concerns worlds with a strong link that fail R5.
    No rotated basis or expansion of joint readings in three dimensions. -/
theorem reduction {o : S} (ct : Center M o)
    (low : R4 M → ¬ R5 M → ∃ u v, Plane M u v) :
    (Small M ↔ R4 M ∧ R5 M) ∧ (Anchored M ↔ Small M) := by
  have fwd : Small M → R4 M ∧ R5 M := by
    rintro ⟨c,t,w,l,h⟩
    have link := link_of_rank M (pair_of_triple h)
    refine ⟨link,Classical.byContradiction ?_⟩
    intro no
    obtain ⟨u,v,hp⟩ := low link no
    exact dep2 w (hp.direct _) (hp.direct _) (hp.joint _ _) h
  have back : R4 M ∧ R5 M → Anchored M := by
    rintro ⟨⟨c,s,hs,h⟩,he⟩
    obtain ⟨d,t,l,hr⟩ := extend M ct he c s h
    exact ⟨c,s,d,t,l,hs,hr⟩
  have forget : Anchored M → Small M := by
    rintro ⟨c,s,d,t,l,_,h⟩
    exact ⟨c,t,_,l,h⟩
  exact ⟨⟨fwd,forget ∘ back⟩,⟨forget,back ∘ fwd⟩⟩
end Pivot
#print axioms Pivot.extend
#print axioms Pivot.reduction
#print axioms Pivot.fixed
