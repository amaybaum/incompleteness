import Pivot

/- A hull is tested by a common response map. No injectivity is needed.
The sole elimination principle is closure under binary convex mixtures.
Products and binary combinations of products are available. -/
namespace ResponseHull
open Lean.Grind Four
variable {R S E C P : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R]

structure Test (M : Model R S E C) (P : Type) where
  sep : P → Prop
  prod : S → S → P
  mix : R → P → P → P
  val : E × E → P → R
  product : ∀ t x y, val t (prod x y) = M.read t.1 x * M.read t.2 y
  linear : ∀ t w x y, val t (mix w x y) = w * val t x + (1-w)*val t y
  available : ∀ x y, sep (prod x y)
  combine : ∀ w x y, 0 ≤ w → w ≤ 1 → sep x → sep y → sep (mix w x y)
  least : ∀ Q : P → Prop, (∀ x y, Q (prod x y)) →
    (∀ w x y, 0 ≤ w → w ≤ 1 → Q x → Q y → Q (mix w x y)) →
    ∀ x, sep x → Q x
  unit : E
  certain : ∀ x, M.read unit x = 1
  flip : E → E
  complement : ∀ e x, M.read (flip e) x = 1-M.read e x
  retained : ∀ c x, M.j c (M.ask (M.a c),unit) x = p M c x
  errors : ∀ c x, M.j c (M.ask (M.a c),flip (M.pointer c)) x +
    M.j c (flip (M.ask (M.a c)),M.pointer c) x = M.err c x

variable {M : Model R S E C} (T : Test M P)

def defect (c : C) (x : P) :=
  T.val (M.ask (M.a c),T.flip (M.pointer c)) x +
  T.val (T.flip (M.ask (M.a c)),M.pointer c) x

def expected (c : C) (t : E × E) (x : P) :=
  M.j c t (M.a c) * T.val (M.ask (M.a c),T.unit) x +
  M.j c t (M.b c) * (1-T.val (M.ask (M.a c),T.unit) x)

def good (c : C) (x : P) :=
  0 ≤ defect T c x ∧ (defect T c x = 0 → ∀ t, T.val t x = expected T c t x)

theorem onProduct (c : C) (x y : S) : good T c (T.prod x y) := by
  have hx := M.bounds (M.ask (M.a c)) x
  have hy := M.bounds (M.pointer c) y
  have eq : defect T c (T.prod x y) =
      RecordCheck.mismatch (p M c x) (M.read (M.pointer c) y) := by
    simp only [defect,T.product,T.complement,RecordCheck.mismatch,p]
  unfold good
  rw [eq]
  constructor
  · unfold RecordCheck.mismatch p
    have h1 := OrderedRing.mul_nonneg hx.1 (show 0 ≤ 1-M.read (M.pointer c) y by grind)
    have h2 := OrderedRing.mul_nonneg (show 0 ≤ 1-M.read (M.ask (M.a c)) x by grind) hy.1
    grind
  · intro h t
    rcases RecordCheck.endpoints hx.1 hx.2 hy.1 hy.2 h with f|f
    · obtain ⟨rfl,rfl⟩ := M.pin0 c x y f.1 f.2
      simp only [expected,T.product,T.certain,M.pZero,M.no]
      grind
    · obtain ⟨rfl,rfl⟩ := M.pin1 c x y f.1 f.2
      simp only [expected,T.product,T.certain,M.pOne,M.yes]
      grind

theorem onMix (c : C) (w : R) (x y : P) (lo : 0 ≤ w) (hi : w ≤ 1)
    (hx : good T c x) (hy : good T c y) : good T c (T.mix w x y) := by
  have d : defect T c (T.mix w x y) = w*defect T c x+(1-w)*defect T c y := by
    simp only [defect,T.linear]
    grind
  have a := OrderedRing.mul_nonneg lo hx.1
  have b := OrderedRing.mul_nonneg (show 0 ≤ 1-w by grind) hy.1
  refine ⟨by grind,?_⟩
  intro h t
  have u : w*T.val t x = w*expected T c t x := by
    by_cases zero : w = 0
    · grind
    rw [hx.2 (Four.cancel (y:=w) (by grind) zero)]
  have v : (1-w)*T.val t y = (1-w)*expected T c t y := by
    by_cases zero : 1-w = 0
    · grind
    rw [hy.2 (Four.cancel (y:=1-w) (by grind) zero)]
  rw [T.linear,u,v]
  simp only [expected,T.linear]
  grind

def fits (c : C) (s : S) := ∃ x, T.sep x ∧ ∀ t, M.j c t s = T.val t x

theorem transport (c : C) (s : S) : fits T c s ↔ Match M c s := by
  rw [product_iff]
  constructor
  · rintro ⟨x,hx,e⟩ t
    have hg := T.least (good T c) (onProduct T c) (onMix T c) x hx
    have he : defect T c x = 0 := by
      unfold defect
      rw [← e,← e,T.errors,Four.same]
    rw [e t,hg.2 he t]
    unfold expected
    rw [← e,T.retained]
  · intro h
    have b : 0 ≤ p M c s ∧ p M c s ≤ 1 := M.bounds _ _
    refine ⟨_,T.combine (p M c s) _ _ b.1 b.2 (T.available (M.a c) (M.u c))
      (T.available (M.b c) (M.v c)),?_⟩
    intro t
    rw [h t,T.linear,T.product,T.product,M.yes,M.no]
    grind

def strong := ∃ c s, M.sharp s ∧ ¬ fits T c s

theorem link : strong T ↔ R4 M := by
  simp only [strong,R4,transport]

theorem bridge {o : S} (ct : Center M o)
    (low : strong T → ¬ R5 M → ∃ u v, Plane M u v) :
    (Small M ↔ strong T ∧ R5 M) ∧ (Pivot.Anchored M ↔ Small M) := by
  rw [link]
  exact Pivot.reduction M ct (fun hs => low ((link T).mpr hs))

end ResponseHull
#print axioms ResponseHull.bridge
