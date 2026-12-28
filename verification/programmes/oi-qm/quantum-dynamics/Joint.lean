import Std

/-!
# A two-reader region from the four joint qubit effects

The scalar coordinates are in an ordered commutative ring. Each measurement is
a four-outcome POVM in real Bloch coordinates pulled back to the first qubit.
No parametrization of Kraus operators and no source extremality hypothesis.
-/

namespace Sequential
open Std Lean.Grind

structure V (K : Type) where
  x : K
  y : K
  z : K

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def dot (u v : V K) := u.x*v.x + u.y*v.y + u.z*v.z
def comb (a b : K) (u v : V K) : V K :=
  ⟨a*u.x+b*v.x, a*u.y+b*v.y, a*u.z+b*v.z⟩

theorem sq (x : K) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · have := OrderedRing.mul_le_mul_of_nonneg_left h h
    grind
  have h' : 0 ≤ -x := by grind
  have := OrderedRing.mul_le_mul_of_nonneg_left h' h'
  grind

theorem norm (u : V K) : 0 ≤ dot u u := by
  unfold dot
  have := sq u.x
  have := sq u.y
  have := sq u.z
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem expand (u v : V K) (a b : K) :
    dot (comb a b u v) (comb a b u v) =
    a*a*dot u u + b*b*dot v v + 2*a*b*dot u v := by
  simp only [comb, dot]
  grind

theorem diam {u v : V K} (hu : dot u u ≤ 1) (hv : dot v v ≤ 1) :
    dot (comb 1 (-1) u v) (comb 1 (-1) u v) ≤ 4 := by
  have h := norm (comb 1 1 u v)
  rw [expand] at h ⊢
  grind

structure Eff (K : Type) [CommRing K] [LE K] where
  p : K
  t : V K
  mass : 0 ≤ p
  pos : dot t t ≤ p*p

/-- Multiply by mass first. The zero effect needs its own case. -/
theorem outcome (e : Eff K) (w : V K) {L : K} (hw : dot w w ≤ L) :
    8*dot e.t w ≤ e.p*(16+L) := by
  have pos := e.pos
  have mass := e.mass
  by_cases h : 0 < e.p
  · have ht := norm (comb 4 (-e.p) e.t w)
    rw [expand] at ht
    have hh := OrderedRing.mul_le_mul_of_nonneg_left hw (sq e.p)
    by_cases bad : e.p*(16+L) < 8*dot e.t w
    · have := OrderedRing.mul_lt_mul_of_pos_left bad h
      grind
    grind
  have z : e.p = 0 := by grind
  rw [z] at pos
  have h1 : dot e.t e.t ≤ 0 := by grind
  have ft (x : K) (hx : x*x ≤ 0) : x = 0 := by
    by_cases h : 0 < x
    · have := OrderedRing.mul_lt_mul_of_pos_left h h
      grind
    by_cases hh : 0 < -x
    · have := OrderedRing.mul_lt_mul_of_pos_left hh hh
      grind
    grind
  unfold dot at h1 ⊢
  have := sq e.t.x
  have := sq e.t.y
  have := sq e.t.z
  have xx := ft e.t.x (by grind)
  have yy := ft e.t.y (by grind)
  have zz := ft e.t.z (by grind)
  rw [xx, yy, zz, z]
  grind

def cap (a b t : K) := 8*(a*a+b*b) + 2*(a*a-b*b)*t

theorem direction {u v : V K} (hu : dot u u ≤ 4) (hv : dot v v ≤ 4) (a b : K) :
    dot (comb (a+b) (a-b) u v) (comb (a+b) (a-b) u v) ≤ cap a b (dot u v) := by
  rw [expand]
  have := OrderedRing.mul_le_mul_of_nonneg_left hu (sq (a+b))
  have := OrderedRing.mul_le_mul_of_nonneg_left hv (sq (a-b))
  unfold cap
  grind

theorem oneTerm (e : Eff K) {u v : V K} (hu : dot u u ≤ 4) (hv : dot v v ≤ 4)
    (a b : K) :
    8*(a*(dot e.t u + dot e.t v) + b*(dot e.t u - dot e.t v)) ≤
      e.p*(16+cap a b (dot u v)) := by
  have h := outcome e _ (direction hu hv a b)
  have eq : dot e.t (comb (a+b) (a-b) u v) =
      a*(dot e.t u + dot e.t v) + b*(dot e.t u - dot e.t v) := by
    simp only [dot, comb]
    grind
  rwa [eq] at h

/-- Total scalar mass alone suffices for this bound. Physical POVMs also
have zero total vector. No pair of different settings is jointly read. -/
structure Four (K : Type) [CommRing K] [LE K] where
  pp : Eff K
  pm : Eff K
  mp : Eff K
  mm : Eff K
  total : pp.p + pm.p + mp.p + mm.p = 1

def Four.swap (j : Four K) : Four K :=
  ⟨j.pp, j.mp, j.pm, j.mm, by have := j.total; grind⟩

def row (j : Four K) (u : V K) :=
  dot j.pp.t u + dot j.pm.t u - dot j.mp.t u - dot j.mm.t u

def first (j : Four K) (u v : V K) := row j u + row j v
def second (j : Four K) (u v : V K) := row j.swap u - row j.swap v

theorem block (j : Four K) {u v : V K} (hu : dot u u ≤ 4) (hv : dot v v ≤ 4)
    (a b : K) :
    8*(a*first j u v + b*second j u v) ≤ 16+cap a b (dot u v) := by
  have pp := oneTerm j.pp hu hv a b
  have pm := oneTerm j.pm hu hv a (-b)
  have mp := oneTerm j.mp hu hv (-a) b
  have mm := oneTerm j.mm hu hv (-a) (-b)
  have h : (j.pp.p+j.pm.p+j.mp.p+j.mm.p)*(16+cap a b (dot u v)) =
      16+cap a b (dot u v) := by rw [j.total]; grind
  simp only [first, second, row, Four.swap, cap] at *
  grind

def neg (v : V K) : V K := ⟨-v.x, -v.y, -v.z⟩

structure Source (K : Type) [CommRing K] [LE K] where
  aa : V K
  ab : V K
  ba : V K
  bb : V K
  haa : dot aa aa ≤ 1
  hab : dot ab ab ≤ 1
  hba : dot ba ba ≤ 1
  hbb : dot bb bb ≤ 1

def Source.u (s : Source K) := comb 1 (-1) s.aa s.bb
def Source.v (s : Source K) := comb 1 (-1) s.ab s.ba

def B4 (s : Source K) (j k : Four K) :=
  first j s.u s.v + first k s.u (neg s.v)
def X4 (s : Source K) (j k : Four K) :=
  second j s.u s.v + second k s.u (neg s.v)

theorem plane (s : Source K) (j k : Four K) (a b : K) :
    a*B4 s j k+b*X4 s j k ≤ 4+2*(a*a+b*b) := by
  have hu : dot s.u s.u ≤ 4 := diam s.haa s.hbb
  have hv : dot s.v s.v ≤ 4 := diam s.hab s.hba
  have neg1 : dot (neg s.v) (neg s.v) = dot s.v s.v := by
    simp only [dot, neg]; grind
  have neg2 : dot s.u (neg s.v) = -dot s.u s.v := by
    simp only [dot, neg]; grind
  have h := block j hu hv a b
  have hv' : dot (neg s.v) (neg s.v) ≤ 4 := by rw [neg1]; exact hv
  have t := block k hu hv' a b
  rw [neg2] at t
  unfold B4 X4
  unfold cap at h t
  grind

/-- Cross-setting disk for biases scaled to four times excess success. -/
theorem crossed (s : Source K) (j k : Four K) {B X : K}
    (hb : 4*B = B4 s j k) (hx : 4*X = X4 s j k) :
    B*B + X*X ≤ 2 := by
  have h := plane s j k B X
  rw [← hb, ← hx] at h
  grind

theorem matched (s : Source K) (j k : Four K) {S : K}
    (hs : 4*S = B4 s j.swap k.swap) : S*S ≤ 2 := by
  have h := plane s j.swap k.swap S 0
  rw [← hs] at h
  grind

/- The events below sum the actual correct-answer masses on the eight
equally weighted inputs for a matched or crossed subexperiment. -/
def probability (e : Eff K) (w : V K) := e.p + dot e.t w
def yes (j : Four K) (w : V K) := probability j.pp w + probability j.pm w
def no (j : Four K) (w : V K) := probability j.mp w + probability j.mm w

def bit0 (s : Source K) (j : Four K) :=
  yes j s.aa + yes j s.ab + no j s.ba + no j s.bb
def bit1 (s : Source K) (j : Four K) :=
  yes j s.aa + no j s.ab + yes j s.ba + no j s.bb

def Complete (j : Four K) := ∀ w, yes j w + no j w = 1

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem diff (j : Four K) (h : Complete j) (w : V K) :
    2*yes j w = 1+(j.pp.p+j.pm.p-j.mp.p-j.mm.p)+row j w ∧
    2*no j w = 1-(j.pp.p+j.pm.p-j.mp.p-j.mm.p)-row j w := by
  have hg := h w
  simp only [yes, no, probability, row] at hg ⊢
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem rowLin (j : Four K) (u v : V K) :
    row j (comb 1 (-1) u v) = row j u - row j v := by
  simp only [row, dot, comb]
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem rowFlip (j : Four K) (v : V K) : row j (neg v) = -row j v := by
  simp only [row, dot, neg]
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem sumZero (s : Source K) (j : Four K) (h : Complete j) :
    2*bit0 s j = 4 + first j s.u s.v := by
  have h0 := diff j h s.aa
  have h1 := diff j h s.ab
  have h2 := diff j h s.ba
  have h3 := diff j h s.bb
  simp only [bit0, first, Source.u, Source.v, rowLin]
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem sumOne (s : Source K) (j : Four K) (h : Complete j) :
    2*bit1 s j = 4 + first j s.u (neg s.v) := by
  have h0 := diff j h s.aa
  have h1 := diff j h s.ab
  have h2 := diff j h s.ba
  have h3 := diff j h s.bb
  simp only [bit1, first, Source.u, Source.v, rowLin, rowFlip]
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem flipped (j : Four K) (h : Complete j) : Complete j.swap := by
  intro w
  have t := h w
  simp only [yes, no, Four.swap] at t ⊢
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem scoreB (s : Source K) {j k : Four K} (hj : Complete j) (hk : Complete k)
    {w : K} (hw : 8*w = bit0 s j + bit1 s k) :
    4*(4*w-2) = B4 s j k := by
  have := sumZero s j hj
  have := sumOne s k hk
  unfold B4
  grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem scoreX (s : Source K) {j k : Four K} (hj : Complete j) (hk : Complete k)
    {w : K} (hw : 8*w = bit1 s j.swap + bit0 s k.swap) :
    4*(4*w-2) = X4 s j k := by
  have h := sumOne s j.swap (flipped _ hj)
  have t := sumZero s k.swap (flipped _ hk)
  unfold first at h t
  unfold X4 second
  rw [rowFlip] at h ⊢
  grind

/-- A convex tree of shared seeds. The scored first answer uses the
crossed settings. In the experiment its marginal is independent of z.
No such marginal constraint is needed for the bound on this subset. -/
inductive Scores (K : Type) [CommRing K] [LE K] : K → K → K → Prop
  | trial (s : Source K) (j k l m : Four K) (B S X : K)
      (hj : Complete j) (hk : Complete k) (hl : Complete l) (hm : Complete m)
      (hb : 8*B = bit0 s j + bit1 s k)
      (hs : 8*S = bit0 s l.swap + bit1 s m.swap)
      (hx : 8*X = bit1 s j.swap + bit0 s k.swap) : Scores K B S X
  | mix {B S X b s x : K} (p q : K) (hp : 0 ≤ p) (hq : 0 ≤ q) (ho : p+q=1)
      (left : Scores K B S X) (right : Scores K b s x) :
      Scores K (p*B+q*b) (p*S+q*s) (p*X+q*x)

def test (a b B X : K) := 2*(a*(4*B-2)+b*(4*X-2))

theorem convexTest {B X b x p q a c L : K}
    (hp : 0 ≤ p) (hq : 0 ≤ q) (ho : p+q = 1)
    (l : test a c B X ≤ L) (r : test a c b x ≤ L) :
    test a c (p*B+q*b) (p*X+q*x) ≤ L := by
  have hh := OrderedRing.mul_le_mul_of_nonneg_left l hp
  have ht := OrderedRing.mul_le_mul_of_nonneg_left r hq
  have eq : (p+q)*(L+4*a+4*c)=L+4*a+4*c := by rw [ho]; grind
  unfold test at hh ht ⊢
  grind

theorem allPlanes {B S X : K} (h : Scores K B S X) (a b c : K) :
    test a b B X ≤ 2+a*a+b*b ∧ test c 0 S X ≤ 2+c*c := by
  induction h with
  | trial s j k l m B S X hj hk hl hm hb hs hx =>
    have ha := scoreB s hj hk hb
    have hd := scoreX s hj hk hx
    have hh := scoreB s (flipped _ hl) (flipped _ hm) hs
    have p := plane s j k a b
    have q := plane s l.swap m.swap c 0
    rw [← ha, ← hd] at p
    rw [← hh] at q
    unfold test
    grind
  | mix p q hp hq ho _ _ ih jh =>
    exact ⟨convexTest hp hq ho ih.1 jh.1, convexTest hp hq ho ih.2 jh.2⟩

/-- Exact upper constraints from the experimental success probabilities,
including the two zero-cross-bias endpoints, without taking limits. -/
theorem region {B S X : K} (h : Scores K B S X) :
    (4*B-2)*(4*B-2)+(4*X-2)*(4*X-2) ≤ 2 ∧ (4*S-2)*(4*S-2) ≤ 2 := by
  have z := allPlanes h (4*B-2) (4*X-2) (4*S-2)
  unfold test at z
  grind

theorem reflect {a b : K} (p : 0 ≤ b) (h : a*a ≤ b*b) : a ≤ b := by
  by_cases e : b < a
  · have ha : 0 < a := by grind
    have l := OrderedRing.mul_le_mul_of_nonneg_right (Preorder.le_of_lt e) p
    have r := OrderedRing.mul_lt_mul_of_pos_left e ha
    grind
  grind

theorem benchmark {B S X C r t : K} (h : Scores K B S X)
    (hc : 2*C=S+X) (pr : 0 ≤ r) (rr : r*r=2)
    (pt : 0 ≤ t) (tt : t*t=2-(4*B-2)*(4*B-2)) :
    (4*B-2)*(4*B-2) ≤ 2 ∧ 4-r-t ≤ 8*C ∧ 8*C ≤ 4+r+t := by
  obtain ⟨hx,hs⟩ := region h
  have s1 := reflect pr (a := 4*S-2) (by grind)
  have s2 := reflect pr (a := -(4*S-2)) (by grind)
  have x1 := reflect pt (a := 4*X-2) (by grind)
  have x2 := reflect pt (a := -(4*X-2)) (by grind)
  have := sq (4*X-2)
  grind

end Sequential

#print axioms Sequential.outcome
#print axioms Sequential.plane
#print axioms Sequential.scoreB
#print axioms Sequential.scoreX
#print axioms Sequential.crossed
#print axioms Sequential.matched
#print axioms Sequential.allPlanes
#print axioms Sequential.region
#print axioms Sequential.benchmark
