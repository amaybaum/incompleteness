import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Centered polar readers and arbitrary biased binary approximants.
   The discrepancy e is in sign-mean units, twice binary TV. -/
namespace DiamondReaders

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
  {a b x y c u v d e k z r s t : R}

def band (r x : R) := -r ≤ x ∧ x ≤ r

def box (x y : R) := band 1 x ∧ band 1 y

def diamondAt (r x y : R) := band r (x+y) ∧ band r (x-y)

def diamond (x y : R) := diamondAt 1 x y

def polar (K : R → R → Prop) (a b : R) := ∀ x y, K x y → a*x+b*y ≤ 1

def response (c u v x y : R) := c+u*x+v*y

/-- Outer bound for one contact, independent mixtures and sign processing. -/
def allowed (c u v : R) := ∀ x y, box x y → band 1 (response c u v x y)

def accurate (a b c u v e : R) :=
  ∀ x y, diamond x y → band e (a*x+b*y-response c u v x y)

def reachable (a b e : R) :=
  ∃ c u v, allowed c u v ∧ accurate a b c u v e

theorem contained (i : diamond x y) : box x y := by
  unfold diamond diamondAt band at i
  unfold box band
  grind

theorem separate : box (1:R) 1 ∧ ¬ diamond (1:R) 1 ∧
    (3:R)/5*(3/5)+4/5*(4/5)=1 ∧ ¬ diamond (3/5:R) (4/5) := by
  unfold box diamond diamondAt band
  grind

theorem upperProduct (h : band r a) (k : 0 ≤ x) : a*x ≤ r*x :=
  mul_le_mul_of_nonneg_right h.2 k

theorem lowerProduct (h : band r a) (k : x ≤ 0) : a*x ≤ -r*x := by
  have j := mul_nonneg_of_nonpos_of_nonpos (show -r-a ≤ 0 by have := h.1; grind) k
  grind

theorem weightedSupport (q : band r a) (w : band r b) (p : 0 ≤ r) (d : diamond x y) :
    a*x+b*y ≤ r := by
  unfold diamond diamondAt band at d
  by_cases h : 0 ≤ x
  · have m := upperProduct q h
    by_cases i : 0 ≤ y
    · have n := upperProduct w i
      have j := mul_le_mul_of_nonneg_left d.1.2 p
      grind
    · have n := lowerProduct w (show y ≤ 0 by grind)
      have j := mul_le_mul_of_nonneg_left d.2.2 p
      grind
  · have m := lowerProduct q (show x ≤ 0 by grind)
    by_cases i : 0 ≤ y
    · have n := upperProduct w i
      have j := mul_le_mul_of_nonneg_left d.2.1 p
      grind
    · have n := lowerProduct w (show y ≤ 0 by grind)
      have j := mul_le_mul_of_nonneg_left d.1.1 p
      grind

theorem fullSupport (q : band r a) (w : band r b) (p : 0 ≤ r) (d : diamond x y) :
    band r (a*x+b*y) := by
  have s := weightedSupport q w p d
  have t := weightedSupport (show band r (-a) by unfold band at *; grind)
    (show band r (-b) by unfold band at *; grind) p d
  unfold band
  grind

theorem boxPolar (i : box a b) : polar diamond a b :=
  fun _ _ k => weightedSupport i.1 i.2 (by grind) k

theorem requireBox (p : polar diamond a b) : box a b := by
  have i := p 1 0 (by unfold diamond diamondAt band; grind)
  have j := p (-1) 0 (by unfold diamond diamondAt band; grind)
  have k := p 0 1 (by unfold diamond diamondAt band; grind)
  have l := p 0 (-1) (by unfold diamond diamondAt band; grind)
  unfold box band
  grind

theorem diamondPolar (i : diamond a b) : polar box a b := by
  intro x y k
  have j := boxPolar k a b i
  grind

theorem requireDiamond (p : polar box a b) : diamond a b := by
  have i := p 1 1 (by unfold box band; grind)
  have j := p (-1) 1 (by unfold box band; grind)
  have k := p 1 (-1) (by unfold box band; grind)
  have l := p (-1) (-1) (by unfold box band; grind)
  unfold diamond diamondAt band
  grind

theorem calibrated (c : R) : allowed c u v → diamond u v := by
  intro k
  apply requireDiamond
  intro x y i
  have m := k x y i
  have l := k (-x) (-y) (by unfold box band at *; grind)
  unfold band response at m l
  grind

theorem centered (d : diamond u v) : allowed 0 u v := by
  intro x y i
  have h := fullSupport i.1 i.2 (by grind) d
  unfold response band at *
  grind

theorem reciprocal :
    (∀ x y : R, diamond x y → allowed 0 x y) ∧
    (∀ x y : R, allowed 0 x y → diamond x y) ∧
    polar diamond (1:R) 1 ∧ ¬ allowed (0:R) 1 1 :=
  ⟨fun _ _ i => centered i,fun _ _ => calibrated 0,boxPolar separate.1,
    fun i => separate.2.1 (calibrated 0 i)⟩

theorem affineMixture (p : 0 ≤ t) (q : t ≤ 1) (i : band 1 a) (j : band 1 b) :
    band 1 (t*a+(1-t)*b) := by
  have o : 0 ≤ 1-t := by grind
  have l := mul_le_mul_of_nonneg_left i.1 p
  have m := mul_le_mul_of_nonneg_left i.2 p
  have n := mul_le_mul_of_nonneg_left j.1 o
  have h := mul_le_mul_of_nonneg_left j.2 o
  unfold band
  grind

theorem switched (p : 0 ≤ t) (q : t ≤ 1) (i : allowed c u v) (j : allowed d a b) :
    allowed (t*c+(1-t)*d) (t*u+(1-t)*a) (t*v+(1-t)*b) := by
  intro x y k
  have h := affineMixture p q (i x y k) (j x y k)
  unfold band response at *
  grind

theorem signMap (m : band 1 (a+b)) (n : band 1 (a-b)) (r : band 1 z) :
    band 1 (a+b*z) := by
  have p : 0 ≤ (1+z)/2 := by unfold band at r; grind
  have q : (1+z)/2 ≤ 1 := by unfold band at r; grind
  have h := affineMixture p q m n
  unfold band at *
  grind

theorem processed (m : band 1 (a+b)) (n : band 1 (a-b)) (h : allowed c u v) :
    allowed (a+b*c) (b*u) (b*v) := by
  intro x y k
  have p := signMap m n (h x y k)
  unfold response band at *
  grind

theorem axisLoss (w : accurate a b c u v e) :
    0 ≤ e ∧ band e (a-u) ∧ band e (b-v) ∧
    band e (a-u-c) ∧ band e (a-u+c) ∧ band e (b-v-c) ∧ band e (b-v+c) := by
  have i := w 1 0 (by unfold diamond diamondAt band; grind)
  have j := w (-1) 0 (by unfold diamond diamondAt band; grind)
  have k := w 0 1 (by unfold diamond diamondAt band; grind)
  have l := w 0 (-1) (by unfold diamond diamondAt band; grind)
  unfold band response at *
  grind

theorem sufficientLoss (p : 0 ≤ e) (q : band e (a-u)) (w : band e (b-v)) :
    accurate a b 0 u v e := by
  intro x y h
  have m := fullSupport q w p h
  unfold band response at *
  grind

theorem removeBias (o : allowed c u v) (q : accurate a b c u v e) :
    allowed 0 u v ∧ accurate a b 0 u v e :=
  ⟨centered (calibrated c o),sufficientLoss (axisLoss q).1 (axisLoss q).2.1
    (axisLoss q).2.2.1⟩

theorem necessary (w : reachable a b e) : 0 ≤ e ∧ diamondAt (1+2*e) a b := by
  obtain ⟨c,u,v,k,m⟩ := w
  have d := calibrated c k
  have i := axisLoss m
  unfold diamond diamondAt band at *
  grind

theorem implement (p : 0 ≤ e) (d : diamond u v) (s : band e (a-u)) (t : band e (b-v)) :
    reachable a b e :=
  ⟨0,u,v,centered d,sufficientLoss p s t⟩

theorem sufficient (k : box a b) (p : 0 ≤ e) (d : diamondAt (1+2*e) a b) :
    reachable a b e := by
  unfold box band at k
  unfold diamondAt band at d
  by_cases h : 1 < a+b
  · apply implement (u:=(a-b+1)/2) (v:=(b-a+1)/2) p
    · unfold diamond diamondAt band
      grind
    all_goals unfold band; grind
  by_cases i : a+b < -1
  · apply implement (u:=(a-b-1)/2) (v:=(b-a-1)/2) p
    · unfold diamond diamondAt band
      grind
    all_goals unfold band; grind
  by_cases j : 1 < a-b
  · apply implement (u:=(a+b+1)/2) (v:=(a+b-1)/2) p
    · unfold diamond diamondAt band
      grind
    all_goals unfold band; grind
  by_cases l : a-b < -1
  · apply implement (u:=(a+b-1)/2) (v:=(a+b+1)/2) p
    · unfold diamond diamondAt band
      grind
    all_goals unfold band; grind
  apply implement (u:=a) (v:=b) p
  · unfold diamond diamondAt band
    grind
  all_goals unfold band; grind

theorem minimax (k : polar diamond a b) :
    reachable a b e ↔ 0 ≤ e ∧ diamondAt (1+2*e) a b :=
  ⟨necessary,fun h => sufficient (requireBox k) h.1 h.2⟩

theorem cornerCost : reachable (1:R) 1 (2*e) ↔ 1/4 ≤ e := by
  rw [minimax (boxPolar separate.1)]
  unfold diamondAt band
  grind

theorem uniqueCorner (o : allowed c u v) (w : accurate 1 1 c u v (1/2)) :
    c=0 ∧ u=1/2 ∧ v=1/2 := by
  have i := axisLoss w
  have d := calibrated c o
  unfold diamond diamondAt band at d
  unfold band at i
  have j : 2*u=1 := by
    have k : 2*u ≤ 1 ∧ 1 ≤ 2*u := by grind
    exact le_antisymm k.1 k.2
  have k : 2*v=1 := by
    have l : 2*v ≤ 1 ∧ 1 ≤ 2*v := by grind
    exact le_antisymm l.1 l.2
  grind

/-- Weights for an independent choice of +X, -X, +Y, -Y. -/
def lottery (u v : R) :=
  ∃ p q r s : R, 0 ≤ p ∧ 0 ≤ q ∧ 0 ≤ r ∧ 0 ≤ s ∧
    p+q+r+s=1 ∧ p-q=u ∧ r-s=v

theorem axisMix (d : diamond u v) : lottery u v := by
  unfold diamond diamondAt band at d
  let a := u+v
  let b := u-v
  have i : 0 ≤ 1+a := by unfold a; grind
  have j : 0 ≤ 1-a := by unfold a; grind
  have k : 0 ≤ 1+b := by unfold b; grind
  have l : 0 ≤ 1-b := by unfold b; grind
  have m := mul_nonneg i k
  have n := mul_nonneg j l
  have t := mul_nonneg i l
  have h := mul_nonneg j k
  refine ⟨(1+a)*(1+b)/4,(1-a)*(1-b)/4,(1+a)*(1-b)/4,(1-a)*(1+b)/4,?_⟩
  unfold a b at *
  grind

theorem axisOnly (m : lottery u v) : allowed 0 u v := by
  obtain ⟨p,q,r,s,h⟩ := m
  apply centered
  unfold diamond diamondAt band
  grind

theorem axisAchieves (h : reachable a b e) :
    ∃ u v, lottery u v ∧ accurate a b 0 u v e := by
  obtain ⟨c,u,v,o,k⟩ := h
  exact ⟨u,v,axisMix (calibrated c o),(removeBias o k).2⟩

theorem axisRealizes (l : lottery u v) (w : accurate a b 0 u v e) :
    reachable a b e :=
  ⟨0,u,v,axisOnly l,w⟩

#check band
#print axioms band
#check box
#print axioms box
#check diamondAt
#print axioms diamondAt
#check diamond
#print axioms diamond
#check polar
#print axioms polar
#check response
#print axioms response
#check allowed
#print axioms allowed
#check accurate
#print axioms accurate
#check reachable
#print axioms reachable
#check contained
#print axioms contained
#check separate
#print axioms separate
#check upperProduct
#print axioms upperProduct
#check lowerProduct
#print axioms lowerProduct
#check weightedSupport
#print axioms weightedSupport
#check fullSupport
#print axioms fullSupport
#check boxPolar
#print axioms boxPolar
#check requireBox
#print axioms requireBox
#check diamondPolar
#print axioms diamondPolar
#check requireDiamond
#print axioms requireDiamond
#check calibrated
#print axioms calibrated
#check centered
#print axioms centered
#check reciprocal
#print axioms reciprocal
#check affineMixture
#print axioms affineMixture
#check switched
#print axioms switched
#check signMap
#print axioms signMap
#check processed
#print axioms processed
#check axisLoss
#print axioms axisLoss
#check sufficientLoss
#print axioms sufficientLoss
#check removeBias
#print axioms removeBias
#check necessary
#print axioms necessary
#check implement
#print axioms implement
#check sufficient
#print axioms sufficient
#check minimax
#print axioms minimax
#check cornerCost
#print axioms cornerCost
#check uniqueCorner
#print axioms uniqueCorner
#check lottery
#print axioms lottery
#check axisMix
#print axioms axisMix
#check axisOnly
#print axioms axisOnly
#check axisAchieves
#print axioms axisAchieves
#check axisRealizes
#print axioms axisRealizes

end DiamondReaders
