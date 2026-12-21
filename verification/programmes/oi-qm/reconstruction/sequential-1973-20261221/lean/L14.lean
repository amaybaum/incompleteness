import Std

open Std Lean.Grind

/- Independent source replacement. T denotes the repeated parent transfer
   after division by two. All other transfer readings use divisor one.
   Residual dependence and routing drift are distinct signed quantities. -/
namespace SourceReplacement

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

/-- Difference of two covariances, where p is the replacement mean. -/
def dependence (x y p a b : R) : R := (a-p*x) - (b-p*y)

/-- Two frequencies. D is the original daughter's second action moment. -/
def Pair (x y p D T C c ρ : R) : Prop :=
  4*C - 2*T = 4*p*(x-y) - D + 4*(c+ρ)

/-- Three frequencies. The two crossed contacts use distinct daughters. -/
def Triple (x y z p q D T U F G c ρ : R) : Prop :=
  4*(F+G-U) - 2*T = 4*(q*(x-z)+p*(y-z)) - D + 4*(c+ρ)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem pairLaw (x y p D m₀ m₁ a b T C : R)
    (repeated : 2*T = D - 4*m₀) (crossed : C = a - m₁ - b) :
    Pair x y p D T C (dependence x y p a b) (m₀-m₁) := by
  unfold Pair dependence
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem tripleLaw (x y z p q D m₀ m₁ n₀ n₁ k₀ k₁ a b f g T U F G : R)
    (repeated : 2*T = D - 4*m₀) (internal : U = m₁-n₀-k₀)
    (left : F = a-n₁-b) (right : G = f-k₁-g) :
    Triple x y z p q D T U F G (dependence x z q a b + dependence y z p f g)
      ((m₀-m₁)+(n₀-n₁)+(k₀-k₁)) := by
  unfold Triple dependence
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem independent (x y p a b : R) (ax : a = p*x) (byy : b = p*y) :
    dependence x y p a b = 0 := by
  unfold dependence
  grind

theorem equalPair (b p D T C : R) (h : Pair b b p D T C 0 0) (v : b^2 ≤ D) :
    4*C - 2*T ≤ -b^2 := by
  unfold Pair at h
  grind

theorem equalTriple (b p q D T U F G : R)
    (h : Triple b b b p q D T U F G 0 0) (v : b^2 ≤ D) :
    4*(F+G-U) - 2*T ≤ -b^2 := by
  unfold Triple at h
  grind

theorem balanced (b p q D F G : R) (h : Triple b b b p q D 0 0 F G 0 0)
    (v : b^2 ≤ D) : 8*F ≤ -b^2 ∨ 8*G ≤ -b^2 := by
  have a := equalTriple _ _ _ _ _ _ _ _ h v
  grind

/-- Internal balance at equal positive means makes the Jensen bound
    strict under the usual covariance inequality with finite parent variance. -/
theorem spread (b D m V : R) (p : 0 < b) (j : b^2 ≤ D) (bal : D = 4*m)
    (cov : (m-b^2)^2 ≤ (D-b^2)*V) : b^2 < D := by
  by_cases h : D = b^2
  · rw [h] at cov
    have q := OrderedRing.sq_pos (Preorder.ne_of_gt p)
    have k := OrderedRing.sq_pos (show m-b^2 ≠ 0 by grind)
    grind
  · grind

theorem strictPair (b p D m V C : R) (pb : 0 < b) (j : b^2 ≤ D)
    (bal : D = 4*m) (cov : (m-b^2)^2 ≤ (D-b^2)*V) (h : Pair b b p D 0 C 0 0) :
    4*C < -b^2 := by
  have k := spread b D m V pb j bal cov
  unfold Pair at h
  grind

/-- The fresh mean need only lie between zero and the common upper bound. -/
theorem extremum (l u x y p : R) (lx : l ≤ x) (xu : x ≤ u) (ly : l ≤ y)
    (pp : 0 ≤ p) (pu : p ≤ u) :
    4*p*(x-y)-x^2 ≤ 4*u*(u-l)-u^2 := by
  have a := OrderedRing.mul_le_mul_of_nonneg_left ly pp
  have b := OrderedRing.mul_le_mul_of_nonneg_right pu (show 0 ≤ x-l by grind)
  have c := OrderedRing.mul_nonneg (show 0 ≤ u-x by grind) (show 0 ≤ 3*u-x by grind)
  grind

theorem additional (l u y z p : R) (lu : l ≤ u) (yu : y ≤ u) (lz : l ≤ z)
    (pp : 0 ≤ p) (pu : p ≤ u) : p*(y-z) ≤ u*(u-l) := by
  have a := OrderedRing.mul_le_mul_of_nonneg_left (show y-z ≤ u-l by grind) pp
  have b := OrderedRing.mul_le_mul_of_nonneg_right pu (show 0 ≤ u-l by grind)
  grind

theorem pairBound (l u x y p D T C c ρ : R) (h : Pair x y p D T C c ρ)
    (lx : l ≤ x) (xu : x ≤ u) (ly : l ≤ y) (pp : 0 ≤ p) (pu : p ≤ u) :
    4*C-2*T+(D-x^2) ≤ 4*u*(u-l)-u^2 + 4*(c+ρ) := by
  have a := extremum l u x y p lx xu ly pp pu
  unfold Pair at h
  grind

theorem tripleBound (l u x y z p q D T U F G c ρ : R)
    (h : Triple x y z p q D T U F G c ρ) (lx : l ≤ x) (xu : x ≤ u)
    (yu : y ≤ u) (lz : l ≤ z) (pp : 0 ≤ p) (pu : p ≤ u) (pq : 0 ≤ q) (qu : q ≤ u) :
    4*(F+G-U)-2*T+(D-x^2) ≤ 8*u*(u-l)-u^2 + 4*(c+ρ) := by
  have a := extremum l u x z q lx xu lz pq qu
  have b := additional l u y z p (by grind) yu lz pp pu
  unfold Triple at h
  grind

def Band (b x : R) : Prop := 98*b ≤ 100*x ∧ 100*x ≤ 102*b

theorem pairWindow (b x y p D T C c ρ : R) (h : Pair x y p D T C c ρ)
    (hx : Band b x) (hy : Band b y) (hp : Band b p) :
    10000*(C-T/2) + 2500*(D-x^2) ≤ -2193*b^2 + 10000*(c+ρ) := by
  unfold Band at hx hy hp
  have a := extremum (98*b) (102*b) (100*x) (100*y) (100*p)
    hx.1 hx.2 hy.1 (by grind) hp.2
  have k := Field.div_mul_cancel (x := T) (show (2:R) ≠ 0 by grind)
  unfold Pair at h
  grind

theorem tripleWindow (b x y z p q D T U F G c ρ : R)
    (h : Triple x y z p q D T U F G c ρ)
    (hx : Band b x) (hy : Band b y) (hz : Band b z) (hp : Band b p) (hq : Band b q) :
    10000*(F+G-U-T/2) + 2500*(D-x^2) ≤ -1785*b^2 + 10000*(c+ρ) := by
  unfold Band at hx hy hz hp hq
  have a := extremum (98*b) (102*b) (100*x) (100*z) (100*q)
    hx.1 hx.2 hz.1 (by grind) hq.2
  have d := additional (98*b) (102*b) (100*y) (100*z) (100*p)
    (by grind) hy.2 hz.1 (by grind) hp.2
  have k := Field.div_mul_cancel (x := T) (show (2:R) ≠ 0 by grind)
  unfold Triple at h
  grind

theorem pairGap (b x y p D T C c ρ : R) (h : Pair x y p D T C c ρ)
    (hx : Band b x) (hy : Band b y) (hp : Band b p)
    (rt : 10*T ≤ b^2) (rc : -b^2 ≤ 10*C) (dc : 20*c ≤ b^2) :
    193*b^2 + 2500*(D-x^2) ≤ 10000*ρ := by
  have k := Field.div_mul_cancel (x := T) (show (2:R) ≠ 0 by grind)
  have a := pairWindow _ _ _ _ _ _ _ _ _ h hx hy hp
  grind

theorem tripleGap (b x y z p q D T U F G c ρ : R)
    (h : Triple x y z p q D T U F G c ρ)
    (hx : Band b x) (hy : Band b y) (hz : Band b z) (hp : Band b p) (hq : Band b q)
    (rt : 25*T ≤ b^2) (ru : 25*U ≤ b^2) (rf : -b^2 ≤ 25*F) (rg : -b^2 ≤ 25*G)
    (dc : 100*c ≤ 3*b^2) : 85*b^2 + 2500*(D-x^2) ≤ 10000*ρ := by
  have k := Field.div_mul_cancel (x := T) (show (2:R) ≠ 0 by grind)
  have a := tripleWindow _ _ _ _ _ _ _ _ _ _ _ _ _ h hx hy hz hp hq
  grind

theorem pairObstruction (b x y p D T C c : R) (pb : 0 < b) (j : x^2 ≤ D)
    (hx : Band b x) (hy : Band b y) (hp : Band b p)
    (rt : 10*T ≤ b^2) (rc : -b^2 ≤ 10*C) (dc : 20*c ≤ b^2) :
    ¬ Pair x y p D T C c 0 := by
  intro h
  have a := pairGap _ _ _ _ _ _ _ _ _ h hx hy hp rt rc dc
  have k := OrderedRing.sq_pos (Preorder.ne_of_gt pb)
  grind

theorem tripleObstruction (b x y z p q D T U F G c : R) (pb : 0 < b) (j : x^2 ≤ D)
    (hx : Band b x) (hy : Band b y) (hz : Band b z) (hp : Band b p) (hq : Band b q)
    (rt : 25*T ≤ b^2) (ru : 25*U ≤ b^2) (rf : -b^2 ≤ 25*F) (rg : -b^2 ≤ 25*G)
    (dc : 100*c ≤ 3*b^2) : ¬ Triple x y z p q D T U F G c 0 := by
  intro h
  have a := tripleGap _ _ _ _ _ _ _ _ _ _ _ _ _ h hx hy hz hp hq rt ru rf rg dc
  have k := OrderedRing.sq_pos (Preorder.ne_of_gt pb)
  grind

/-- A measured parent variance cap strengthens the exact exclusion. -/
theorem limitedParent (b p D m V C : R) (pb : 0 < b) (j : b^2 ≤ D)
    (bal : D = 4*m) (cov : (m-b^2)^2 ≤ (D-b^2)*V) (v : V ≤ b^2)
    (h : Pair b b p D 0 C 0 0) : (3*b^2+C)^2 ≤ 7*b^4 ∧ 20*C < -7*b^2 := by
  have k := OrderedRing.mul_le_mul_of_nonneg_left v (show 0 ≤ D-b^2 by grind)
  unfold Pair at h
  have a : C = -m := by grind
  rw [bal] at cov k
  have f : (3*b^2+C)^2 ≤ 7*b^4 := by
    rw [a]
    grind
  refine ⟨f, ?_⟩
  have q := OrderedRing.sq_pos (Preorder.ne_of_gt pb)
  have g := OrderedRing.mul_pos q q
  by_cases d : -7*b^2 ≤ 20*C
  · have r := OrderedRing.mul_nonneg (show 0 ≤ 20*C+7*b^2 by grind)
      (show 0 ≤ 20*C+113*b^2 by grind)
    grind
  · grind

def Range (d x : R) : Prop := 1-d ≤ x ∧ x ≤ 1+d

def allowance (d : R) : R := (1+d)^2 * (3*d+d^2)

theorem productRange (d x y : R) (small : d ≤ 1) (a : Range d x) (b : Range d y) :
    (1-d)^2 ≤ x*y ∧ x*y ≤ (1+d)^2 := by
  unfold Range at a b
  have u := OrderedRing.mul_le_mul_of_nonneg_right a.1 (show 0 ≤ y by grind)
  have v := OrderedRing.mul_le_mul_of_nonneg_left b.1 (show 0 ≤ 1-d by grind)
  have w := OrderedRing.mul_le_mul_of_nonneg_right a.2 (show 0 ≤ y by grind)
  have k := OrderedRing.mul_le_mul_of_nonneg_left b.2 (show 0 ≤ 1+d by grind)
  grind

/-- A sufficient simultaneous calibration window for one mixed blank. -/
theorem blank (d r s x y M : R) (pd : 0 ≤ d) (small : d ≤ 1)
    (hr : Range d r) (hs : Range d s) (hx : Range d x) (hy : Range d y) (hm : Range d M) :
    -allowance d ≤ r*s*(M-x*y) ∧ r*s*(M-x*y) ≤ allowance d := by
  have a := productRange _ _ _ small hr hs
  have b := productRange _ _ _ small hx hy
  have z := OrderedRing.sq_nonneg (a := d)
  have k := OrderedRing.sq_nonneg (a := 1-d)
  unfold Range at hm
  have w := OrderedRing.mul_le_mul_of_nonneg_right a.2 (show 0 ≤ 3*d+d^2 by grind)
  have u := OrderedRing.mul_le_mul_of_nonneg_left
    (show -(3*d+d^2) ≤ M-x*y by grind) (show 0 ≤ r*s by grind)
  have v := OrderedRing.mul_le_mul_of_nonneg_left
    (show M-x*y ≤ 3*d+d^2 by grind) (show 0 ≤ r*s by grind)
  unfold allowance
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem scaledAllowance (n d : R) (hd : n*d = 1) :
    n^4 * allowance d = (n+1)^2 * (3*n+1) := by
  unfold allowance
  grind

theorem twoBlanks (d a b : R) (hd : 200*d = 1)
    (ha : a ≤ allowance d) (hb : -allowance d ≤ b) :
    1000*(a-b) < 31 ∧ 20*(a-b) ≤ 1 := by
  have h := scaledAllowance 200 d hd
  grind

theorem fourBlanks (d a b c f : R) (hd : 500*d = 1)
    (ha : a ≤ allowance d) (hb : -allowance d ≤ b)
    (hc : c ≤ allowance d) (hf : -allowance d ≤ f) :
    1000*((a-b)+(c-f)) < 25 ∧ 100*((a-b)+(c-f)) ≤ 3 := by
  have h := scaledAllowance 500 d hd
  grind

/-- Two positive outcomes with Y=1, original daughter values x,y and
    replacement values u,v. Only the four stated moments are used. -/
def Shared (w x y u v : R) : Prop :=
  0 < w ∧ w < 1 ∧ 0 < x ∧ 0 < y ∧ 0 < u ∧ 0 < v ∧
  w*x+(1-w)*y = 1 ∧ w*u+(1-w)*v = 1 ∧
  w*x^2+(1-w)*y^2 = 4 ∧ w*x*u+(1-w)*y*v = 2

theorem sharedExample (R : Type) [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] : Shared (3/19:R) 5 (1/4) (7/3) (3/4) := by
  unfold Shared
  grind

/-- The repeated and distinct readings both vanish for the shared draw.
    Under a product replacement with the same marginals, the latter is −1. -/
theorem comparison (w x y u v : R) (a : Shared w x y u v) :
    let m := w*x+(1-w)*y
    let n := w*u+(1-w)*v
    let D := w*x^2+(1-w)*y^2
    let P := w*x*u+(1-w)*y*v
    D-4*m = 0 ∧ P-m-n = 0 ∧ dependence m 1 n P n = 1 ∧ m*n-m-n = -1 := by
  unfold Shared at a
  dsimp only
  unfold dependence
  grind
#check dependence
#print axioms dependence
#check Pair
#print axioms Pair
#check Triple
#print axioms Triple
#check pairLaw
#print axioms pairLaw
#check tripleLaw
#print axioms tripleLaw
#check independent
#print axioms independent
#check equalPair
#print axioms equalPair
#check equalTriple
#print axioms equalTriple
#check balanced
#print axioms balanced
#check spread
#print axioms spread
#check strictPair
#print axioms strictPair
#check extremum
#print axioms extremum
#check additional
#print axioms additional
#check pairBound
#print axioms pairBound
#check tripleBound
#print axioms tripleBound
#check Band
#print axioms Band
#check pairWindow
#print axioms pairWindow
#check tripleWindow
#print axioms tripleWindow
#check pairGap
#print axioms pairGap
#check tripleGap
#print axioms tripleGap
#check pairObstruction
#print axioms pairObstruction
#check tripleObstruction
#print axioms tripleObstruction
#check limitedParent
#print axioms limitedParent
#check Range
#print axioms Range
#check allowance
#print axioms allowance
#check productRange
#print axioms productRange
#check blank
#print axioms blank
#check scaledAllowance
#print axioms scaledAllowance
#check twoBlanks
#print axioms twoBlanks
#check fourBlanks
#print axioms fourBlanks
#check Shared
#print axioms Shared
#check sharedExample
#print axioms sharedExample
#check comparison
#print axioms comparison

end SourceReplacement
