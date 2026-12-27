import Support

/-!
# Predicting a port scan from retained rows

All signs and labels are physical indexes. A column bias is twice its
conditional plus probability minus one. Use subnormalized moments; a
zero-mass group requires no conditional probability. See LAW and RESULT
for the real dynamics, rank hypotheses and interpretation of the units.
-/
namespace PortLaw
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def side (m x : K) : Prop :=
  -1 ≤ m+x ∧ m+x ≤ 1 ∧ -1 ≤ m-x ∧ m-x ≤ 1

/-- Column order +a, -a, +b, -b. Each bias d represents
weights (1+d)/8 and (1-d)/8. The common column mass is 1/4. -/
def stock (p n r t : K) : Prop :=
  p+n+r+t = 0 ∧ -1 ≤ p ∧ p ≤ 1 ∧ -1 ≤ n ∧ n ≤ 1 ∧
                 -1 ≤ r ∧ r ≤ 1 ∧ -1 ≤ t ∧ t ≤ 1

theorem coordinates {p n r t m x y : K}
    (h : stock p n r t) (hm : 2*m = p+n)
    (hx : 2*x = p-n) (hy : 2*y = r-t) :
    p = m+x ∧ n = m-x ∧ r = -m+y ∧ t = -m-y ∧ side m x ∧ side m y := by
  unfold stock at h
  unfold side
  constructor <;> grind (splits := 20)

theorem build {m x y : K} (hx : side m x) (hy : side m y) :
    stock (m+x) (m-x) (-m+y) (-m-y) := by
  unfold side at hx hy
  unfold stock
  grind

/-- Real response weights of a column scaled by eight. The
third argument gives the kick sine. The last two give the offset cosine and sine. -/
def plus (d c s a p : K) := (1+d)*(c*a-s*p)
def minus (d c s a p : K) := (1-d)*(c*a+s*p)

def realCol (d c s a p : K) := plus d c s a p + minus d c s a p
def signCol (d c s a p : K) := plus d c s a p - minus d c s a p

/- c,s are cosine and sine of the kick. A,P and B,Q are
cosine and sine of the two positive offsets. For an imaginary
component, negate the kick sine and interchange offset coordinates. -/
omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem columns (m x y c s A B P Q : K) :
    realCol (m+x) c s A P + realCol (m-x) c s A (-P) +
      realCol (-m+y) c s B Q + realCol (-m-y) c s B (-Q)
        = 4*(c*(A+B)-s*(P*x+Q*y)) ∧
    realCol (m+x) c (-s) P A + realCol (m-x) c (-s) (-P) A +
      realCol (-m+y) c (-s) Q B + realCol (-m-y) c (-s) (-Q) B
        = 4*s*(A-B)*m ∧
    signCol (m+x) c s A P + signCol (m-x) c s A (-P) +
      signCol (-m+y) c s B Q + signCol (-m-y) c s B (-Q)
        = 4*c*(A-B)*m ∧
    signCol (m+x) c (-s) P A + signCol (m-x) c (-s) (-P) A +
      signCol (-m+y) c (-s) Q B + signCol (-m-y) c (-s) (-Q) B
        = 4*(s*(A+B)+c*(P*x+Q*y)) := by
  unfold realCol signCol plus minus
  grind

/-- The four sides at fixed weighted cross-response d. -/
def edges (l d m : K) : Prop :=
  -l ≤ l*m+d ∧ l*m+d ≤ l ∧ -l ≤ l*m-d ∧ l*m-d ≤ l

theorem necessary {m x y P Q : K} (hx : side m x) (hy : side m y)
    (hp : 0 ≤ P) (hq : 0 ≤ Q) : edges (P+Q) (P*x+Q*y) m := by
  obtain ⟨a,b,c,d⟩ := hx
  obtain ⟨e,f,g,h⟩ := hy
  have := OrderedRing.mul_le_mul_of_nonneg_left a hp
  have := OrderedRing.mul_le_mul_of_nonneg_left b hp
  have := OrderedRing.mul_le_mul_of_nonneg_left c hp
  have := OrderedRing.mul_le_mul_of_nonneg_left d hp
  have := OrderedRing.mul_le_mul_of_nonneg_left e hq
  have := OrderedRing.mul_le_mul_of_nonneg_left f hq
  have := OrderedRing.mul_le_mul_of_nonneg_left g hq
  have := OrderedRing.mul_le_mul_of_nonneg_left h hq
  unfold edges
  grind

theorem reflectLE {l a b : K} (hl : 0 < l) (h : l*a ≤ l*b) : a ≤ b := by
  by_cases bad : b < a
  · have := OrderedRing.mul_lt_mul_of_pos_left bad hl
    grind
  grind

/-- The real specialization supplies z=d/(P+Q). Endpoints allowed. -/
theorem attainable {m d z P Q : K} (hl : 0 < P+Q) (hz : (P+Q)*z=d)
    (e : edges (P+Q) d m) :
    stock (m+z) (m-z) (-m+z) (-m-z) ∧ P*z+Q*z=d := by
  unfold edges at e
  have hs : side m z := by
    unfold side
    exact ⟨reflectLE hl (by grind), reflectLE hl (by grind),
      reflectLE hl (by grind), reflectLE hl (by grind)⟩
  exact ⟨build hs hs, by grind⟩

theorem cancelPos {l a b : K} (hl : 0 < l) (h : l*a=l*b) : a=b := by
  have := reflectLE (a := a) (b := b) hl (by grind)
  have := reflectLE (a := b) (b := a) hl (by grind)
  grind

/-- Four times a retained event with a fixed first sign.
k includes the first sign response. g is the positive transverse
input coefficient, using the input with positive projected sign. -/
def cell (k g w v : K) := k*(w+g*v)

theorem recover {k g w v W V : K} (hk : 0 < k) (hg : 0 < g)
    (p : cell k g w v = cell k g W V)
    (n : cell k (-g) w v = cell k (-g) W V) :
    w=W ∧ v=V := by
  have := cancelPos hk p
  have := cancelPos hk n
  exact ⟨by grind, cancelPos hg (by grind)⟩

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem predict {w v W V : K} (hw : w=W) (hv : v=V) (k g : K) :
    cell k g w v = cell k g W V := by rw [hw,hv]

/-- Opposite ports at phase zero and one quadrature recover
the full coefficient vector including the group mass. -/
theorem recoverScan {w c s W C S : K}
    (p : w+c=W+C) (n : w-c=W-C) (q : w-s=W-S) :
    w=W ∧ c=C ∧ s=S := by grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem predictScan {w c s W C S : K} (hw : w=W) (hc : c=C) (hs : s=S)
    (a b : K) : w+c*a-s*b=W+C*a-S*b := by rw [hw,hc,hs]

/-- m can be read from the signed real component under this rank condition. -/
theorem momentum {c A B m n : K} (hc : 0 < c) (hab : A < B)
    (e : c*(A-B)*m = c*(A-B)*n) : m=n := by
  have p := OrderedRing.mul_lt_mul_of_pos_left hab hc
  exact cancelPos (l := c*B-c*A) (by grind) (by grind)

/-- There are genuine different squared visibilities at a fixed real part. -/
theorem separate {l d m c v : K} (hl : 0 < l) (hp : 0 < m) (hv : 0 < v)
    (e : edges l d m) :
    edges l d 0 ∧ c*c < c*c+(v*m)*(v*m) := by
  have mp := OrderedRing.mul_lt_mul_of_pos_left hp hl
  have vp := OrderedRing.mul_lt_mul_of_pos_left hp hv
  have p : 0 < v*m := by grind
  have := OrderedRing.mul_lt_mul_of_pos_left p p
  unfold edges at *
  grind

/-- At either horizontal endpoint the orthogonal component vanishes. -/
theorem endFace {l d m : K} (hl : 0 < l) (e : edges l d m)
    (he : d=l ∨ d= -l) : m=0 := by
  unfold edges at e
  exact cancelPos hl (by grind)

/-- An equal-cost permutation, with the same four biases. First stock
m=0, x=1, y=v. Second stock m>0, x=y=q. The real analysis gives
v=(Q-P)/(P+3*Q), -1 < v < 0. The shared real part is c. -/
theorem permutation {P Q v m q c k : K}
    (lo : -1 < v) (hi : v ≤ 0)
    (pair : P-Q+(P+3*Q)*v=0) (hm : 2*m=1+v) (hq : 2*q=1-v)
    (hk : 0 < k) :
    stock 1 (-1) v (-v) ∧ stock 1 v (-v) (-1) ∧
    1=m+q ∧ v=m-q ∧ -v= -m+q ∧ -1= -m-q ∧
    P*1+Q*v=P*q+Q*q ∧ c*c < c*c+(k*m)*(k*m) := by
  have hp : 0 < m := by grind
  have p : 0 < k*m := by
    have := OrderedRing.mul_lt_mul_of_pos_left hp hk
    grind
  have := OrderedRing.mul_lt_mul_of_pos_left p p
  have id : P*1+Q*v=P*q+Q*q := by
    have t : (P+Q)*(2*q)=(P+Q)*(1-v) := by rw [hq]
    grind
  exact ⟨by unfold stock; grind, by unfold stock; grind,
    by grind, by grind, by grind, by grind, id, by grind⟩

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
/-- At the retained diagonal comparison the first correlation is
one half and the second is zero. The physical calculation in RESULT
supplies both product moments, with all four cells kept. -/
theorem diagonal {a b c d e f g h : K} (first : a+b+c+d=1)
    (second : e+f+g+h=1) (even : 2*(a+d-b-c)=1) (odd : e+h-f-g=0) :
    4*((a+d)-(e+h))=1 := by
  have p := TwoReads.repeatEvent first (show a+d-b-c=a+d-b-c from rfl)
  have q := TwoReads.repeatEvent second odd
  grind

end PortLaw

#print axioms PortLaw.coordinates
#print axioms PortLaw.build
#print axioms PortLaw.columns
#print axioms PortLaw.necessary
#print axioms PortLaw.reflectLE
#print axioms PortLaw.attainable
#print axioms PortLaw.cancelPos
#print axioms PortLaw.recover
#print axioms PortLaw.predict
#print axioms PortLaw.recoverScan
#print axioms PortLaw.predictScan
#print axioms PortLaw.momentum
#print axioms PortLaw.separate

#print axioms PortLaw.endFace
#print axioms PortLaw.permutation
#print axioms PortLaw.diagonal
