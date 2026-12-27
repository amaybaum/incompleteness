import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A preparation prior from a finite menu. Each term compares actual
   and reconstructed experiments under exactly the same conditional tests. -/
namespace PreparationScore

attribute [local instance] Semiring.natCast
variable {R X J : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- The logarithm is supplied on positive arguments. -/
def LogRule (L : R → R) : Prop :=
  (∀ x y, 0 < x → 0 < y → L (x*y) = L x + L y) ∧
  ∀ x, 0 < x → L x ≤ x-1

def Cost (L : R → R) (p q : R) := p*(L p - L q) + q - p

def Supported (p q : R) : Prop := 0 ≤ p ∧ 0 ≤ q ∧ (0 < p → 0 < q)

theorem logOne {L : R → R} (h : LogRule L) : L 1 = 0 := by
  have := h.1 1 1 (by grind) (by grind)
  rw [Semiring.one_mul] at this
  grind

/-- Pointwise entropy duality, also when the actual mass is zero. -/
theorem tilt {L : R → R} (h : LogRule L) {p q a : R}
    (good : Supported p q) (ha : 0 < a) : p*L a ≤ Cost L p q + q*(a-1) := by
  unfold Cost
  obtain ⟨np,nq,ac⟩ := good
  by_cases s : 0 < p
  · have t := ac s
    let z := q*a/p
    have pr := mul_pos t ha
    have id : z*p = q*a := Field.div_mul_cancel (Preorder.ne_of_gt s)
    have zp : 0 < z := by
      apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right s).mp
      rw [Semiring.zero_mul, id]
      exact pr
    have eq := h.1 z p zp s
    rw [id, h.1 q a t ha] at eq
    have u := mul_le_mul_of_nonneg_right (h.2 z zp) np
    have ex : p*L a - (p*(L p - L q) + q - p + q*(a-1)) =
        L z*p - (z-1)*p := by
      rw [show L z = L q + L a - L p by grind]
      grind
    grind
  · have := mul_nonneg nq (Preorder.le_of_lt ha)
    have z : p = 0 := by grind
    rw [z]
    simp only [Semiring.zero_mul]
    grind

theorem costNonneg {L : R → R} (h : LogRule L) {p q : R}
    (good : Supported p q) : 0 ≤ Cost L p q := by
  have := tilt h good (show (0 : R) < 1 by grind)
  rw [logOne h] at this
  grind

/-- Randomize between two disjoint events and the residual event. -/
theorem localTest {L : R → R} (h : LogRule L) {p q a b f g : R}
    (good : Supported p q) (ha : 0 < a) (hb : 0 < b)
    (hf : 0 ≤ f) (hg : 0 ≤ g) (hs : f + g ≤ 1) :
    (p*f)*L a + (p*g)*L b ≤ Cost L p q + (q*f)*(a-1) + (q*g)*(b-1) := by
  have u := mul_le_mul_of_nonneg_right (tilt h good ha) hf
  have v := mul_le_mul_of_nonneg_right (tilt h good hb) hg
  have w := mul_le_mul_of_nonneg_left hs (costNonneg h good)
  grind

/-- Positive linear integration on a stated class. -/
def Integral (A : (X → R) → Prop) (I : (X → R) → R) : Prop :=
  ∀ f g, A f → A g →
    ((∀ x, f x ≤ g x) → I f ≤ I g) ∧
    ∀ a b : R, A (fun x => a*f x + b*g x) ∧
      I (fun x => a*f x + b*g x) = a*I f + b*I g

def total (f : J → R) : List J → R
  | [] => 0
  | j::js => f j + total f js

omit [LawfulOrderLT R] in
theorem counting (xs : List X) :
    Integral (fun _ => True) (fun f : X → R => total f xs) := by
  intro f g _ _
  constructor
  · intro le
    induction xs with
    | nil => exact Std.le_refl _
    | cons x xs ih => exact OrderedAdd.add_le_add (le x) ih
  · intro a b
    refine ⟨trivial, ?_⟩
    induction xs with
    | nil => simp only [total]; grind
    | cons x xs ih =>
      simp only [total, ih]
      grind

/-- The compensating q−p in Cost integrates to zero on probability laws. -/
theorem normalized {A : (X → R) → Prop} {I : (X → R) → R} (m : Integral A I)
    (L : R → R) (p q : X → R) (ap : A p) (aq : A q) (unit : I p = I q)
    (term : A (fun x => p x*(L (p x)-L (q x)))) :
    A (fun x => Cost L (p x) (q x)) ∧
    I (fun x => Cost L (p x) (q x)) = I (fun x => p x*(L (p x)-L (q x))) := by
  obtain ⟨a, u⟩ := (m _ _ term aq).2 1 1
  obtain ⟨b, v⟩ := (m _ _ a ap).2 1 (-1)
  have id : (fun x => Cost L (p x) (q x)) =
      fun x => 1*(1*(p x*(L (p x)-L (q x)))+1*q x)+(-1)*p x := by
    funext x
    unfold Cost
    grind
  rw [id, v, u]
  exact ⟨b, by grind⟩

/-- D controls every pair of positive multipliers on the events.
    f,g are actual masses and F,G are common-replacement masses. -/
def Test (L : R → R) (D f g F G : R) : Prop :=
  ∀ a b : R, 0 < a → 0 < b →
    f*L a + g*L b ≤ D + F*(a-1) + G*(b-1)

theorem fromDensities {L : R → R} (l : LogRule L) {A : (X → R) → Prop}
    {I : (X → R) → R} (m : Integral A I) (p q f g : X → R)
    (good : ∀ x, Supported (p x) (q x))
    (prob : ∀ x, 0 ≤ f x ∧ 0 ≤ g x ∧ f x+g x ≤ 1)
    (term : A (fun x => Cost L (p x) (q x)))
    (pf : A (fun x => p x*f x)) (pg : A (fun x => p x*g x))
    (qf : A (fun x => q x*f x)) (qg : A (fun x => q x*g x)) :
    Test L (I (fun x => Cost L (p x) (q x)))
      (I (fun x => p x*f x)) (I (fun x => p x*g x))
      (I (fun x => q x*f x)) (I (fun x => q x*g x)) := by
  intro a b ha hb
  obtain ⟨u, eq1⟩ := (m _ _ pf pg).2 (L a) (L b)
  obtain ⟨v, eq2⟩ := (m _ _ term qf).2 1 (a-1)
  obtain ⟨w, eq3⟩ := (m _ _ v qg).2 1 (b-1)
  have z := (m _ _ u w).1 (by
    intro x
    obtain ⟨hf,hg,hs⟩ := prob x
    have := localTest l (good x) ha hb hf hg hs
    grind)
  rw [eq1, eq3, eq2] at z
  grind

/-- n is the number of queries, c the relative cost at the comparison input.
    N = prefix without yes at the anchor, Y = prefix with yes there,
    C = prefix without yes at the comparison. -/
def score (n c N Y C : R) : R := N - (n-1)*Y - n*c*C

def Accurate (P q e N Y C : R) : Prop :=
  P*(1-q) ≤ N+e ∧ Y ≤ P*q+e ∧ C ≤ e

theorem scoreDrift {n c P q e N Y C : R} (hn : 1 ≤ n) (hc : 0 ≤ c)
    (h : Accurate P q e N Y C) :
    P*(1-n*q) - n*(1+c)*e ≤ score n c N Y C := by
  obtain ⟨a,b,u⟩ := h
  have v := mul_le_mul_of_nonneg_left b (show 0 ≤ n-1 by grind)
  have w := mul_le_mul_of_nonneg_left u (mul_nonneg (show 0 ≤ n by grind) hc)
  unfold score
  grind

/-- The two anchor events cost n units in total. -/
theorem variationRow {n c P q e N Y C U V W ds dr : R}
    (hn : 1 ≤ n) (hc : 0 ≤ c) (h : Accurate P q e N Y C)
    (gap : N ≤ U+ds ∧ V ≤ Y+ds ∧ W ≤ C+dr) :
    P*(1-n*q) - n*(1+c)*e ≤ n*ds + n*c*dr + score n c U V W := by
  have a := scoreDrift hn hc h
  obtain ⟨l,r,t⟩ := gap
  have b := mul_le_mul_of_nonneg_left r (show 0 ≤ n-1 by grind)
  have d := mul_le_mul_of_nonneg_left t (mul_nonneg (show 0 ≤ n by grind) hc)
  unfold score at *
  grind

/-- Logarithms of the multipliers, stored with nonnegative signs. -/
def Coeff (L : R → R) (n b A B C : R) : Prop :=
  0 < 1+b ∧ 0 < 1-(n-1)*b ∧ 0 < 1-n*b ∧
  L (1+b) = A ∧ L (1-(n-1)*b) = -B ∧ L (1-n*b) = -C ∧
  0 ≤ A ∧ 0 ≤ B ∧ 0 ≤ C

theorem entropyRow {L : R → R} (l : LogRule L)
    {n c b A B C P q e N Y Z U V W ds dr : R}
    (hc : 0 ≤ c) (coeff : Coeff L n b A B C)
    (h : Accurate P q e N Y Z)
    (anchor : Test L ds N Y U V) (other : Test L dr Z 0 W 0) :
    P*((1-q)*A-q*B) - e*(A+B+c*C) ≤ ds + c*dr + b*score n c U V W := by
  obtain ⟨a,r,t,la,lr,lt,na,nr,nt⟩ := coeff
  have u := anchor _ _ a r
  have v := other _ 1 t (by grind)
  rw [la, lr] at u
  rw [lt, logOne l] at v
  obtain ⟨h₁,h₂,h₃⟩ := h
  have m := mul_le_mul_of_nonneg_left v hc
  have f := mul_le_mul_of_nonneg_right h₁ na
  have g := mul_le_mul_of_nonneg_right h₂ nr
  have j := mul_le_mul_of_nonneg_right h₃ (mul_nonneg hc nt)
  unfold score
  grind

/-- A pointwise comparison in the query label sums exactly. -/
theorem affineTotal (js : List J) (f g : J → R) (a b c t : R)
    (h : ∀ j ∈ js, t ≤ a+b*f j+c*g j) :
    (js.length:R)*t ≤ (js.length:R)*a + b*total f js + c*total g js := by
  induction js with
  | nil => simp only [List.length_nil, total, Semiring.natCast_zero]; grind
  | cons j js ih =>
    have x := h j (by simp)
    have y := ih (fun i hi => h i (by simp [hi]))
    simp only [List.length_cons, Semiring.natCast_succ, total]
    grind

theorem aggregate {js : List J} {f g : J → R} {a b k t n m d : R}
    (count : (js.length:R) = n) (hn : 0 < n)
    (mean : total f js = n*m) (cap : total g js ≤ n*d)
    (sign : 0 ≤ k) (h : ∀ j ∈ js, t ≤ a+b*f j+k*g j) :
    t ≤ a+b*m+k*d := by
  have x := affineTotal js f g a b k t h
  rw [count, mean] at x
  have y := mul_le_mul_of_nonneg_left cap sign
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left hn).mp
  grind

/-- Prior proportional to 1 on the anchor and c/n on each alternate.
    ds and m are the anchor and mean alternate TV bounds. -/
theorem variation {js : List J} {N Y C U V W dr : J → R}
    {n c P q e ds m d : R} (count : (js.length:R) = n)
    (hn : 1 ≤ n) (hc : 0 ≤ c) (mean : total dr js = n*m)
    (cap : total (fun j => score n c (U j) (V j) (W j)) js ≤ n*d)
    (actual : ∀ j ∈ js, Accurate P q e (N j) (Y j) (C j))
    (gap : ∀ j ∈ js, N j ≤ U j+ds ∧ V j ≤ Y j+ds ∧ W j ≤ C j+dr j) :
    P*(1-n*q)-d ≤ n*((1+c)*e + ds+c*m) := by
  have h := aggregate (a := n*ds) (b := n*c) (k := 1) (t := P*(1-n*q)-n*(1+c)*e)
    count (by grind) mean cap (by grind) (by
      intro j hj
      rw [Semiring.one_mul]
      exact variationRow hn hc (actual j hj) (gap j hj))
  grind

/-- The whole family of score inequalities, with unnormalized prior cost D. -/
def Envelope (L : R → R) (n c P q e d D : R) : Prop :=
  ∀ b A B C, 0 ≤ b → Coeff L n b A B C →
    P*((1-q)*A-q*B) - b*d - e*(A+B+c*C) ≤ D

theorem entropy {L : R → R} (l : LogRule L) {js : List J}
    {N Y Z U V W dr : J → R} {n c P q e ds m d : R}
    (count : (js.length:R) = n) (hn : 0 < n) (hc : 0 ≤ c)
    (mean : total dr js = n*m)
    (cap : total (fun j => score n c (U j) (V j) (W j)) js ≤ n*d)
    (actual : ∀ j ∈ js, Accurate P q e (N j) (Y j) (Z j))
    (anchor : ∀ j ∈ js, Test L ds (N j) (Y j) (U j) (V j))
    (other : ∀ j ∈ js, Test L (dr j) (Z j) 0 (W j) 0) :
    Envelope L n c P q e d (ds+c*m) := by
  intro b A B C hb coeff
  have h := aggregate (a := ds) (b := c) (k := b)
    (t := P*((1-q)*A-q*B)-e*(A+B+c*C))
    count hn mean cap hb (fun j hj =>
      entropyRow l hc coeff (actual j hj) (anchor j hj) (other j hj))
  grind

theorem logLower {L : R → R} (l : LogRule L) {x : R} (px : 0 < x) :
    x-1 ≤ x*L x := by
  have h := costNonneg l (p := x) (q := 1) ⟨Preorder.le_of_lt px, by grind, by grind⟩
  unfold Cost at h
  rw [logOne l] at h
  grind

theorem positiveLog {L : R → R} (l : LogRule L) {x : R} (hx : 0 ≤ x) :
    0 ≤ L (1+x) ∧ x-x^2 ≤ L (1+x) ∧ L (1+x) ≤ x := by
  have p : 0 < 1+x := by grind
  have a := l.2 _ p
  have b := logLower l p
  have k := mul_le_mul_of_nonneg_left a hx
  have z : 0 ≤ L (1+x) := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    rw [Semiring.mul_zero]
    grind
  grind

theorem negativeLog {L : R → R} (l : LogRule L) {x : R} (hx : 0 ≤ x)
    (small : 2*x ≤ 1) : 0 ≤ -L (1-x) ∧ -L (1-x) ≤ x+2*x^2 := by
  have p : 0 < 1-x := by grind
  have a := l.2 _ p
  have b := logLower l p
  have k := mul_nonneg (sq_nonneg (a := x)) (show 0 ≤ 1-2*x by grind)
  refine ⟨by grind, ?_⟩
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
  grind

def gap (n c P q e d : R) := P*(1-n*q)-d-n*(1+c)*e

def penalty (n c P q e : R) :=
  P*(1-q+2*q*(n-1)^2)+2*e*((n-1)^2+c*n^2)

/-- A rational lower bound for every small nonnegative tilt. -/
theorem quadratic {L : R → R} (l : LogRule L) {n c P q e d D b : R}
    (env : Envelope L n c P q e d D)
    (hn : 1 ≤ n) (hc : 0 ≤ c) (hp : 0 ≤ P) (hq : 0 ≤ q) (uq : q ≤ 1)
    (he : 0 ≤ e) (hb : 0 ≤ b) (small : 2*n*b ≤ 1) :
    b*gap n c P q e d - b^2*penalty n c P q e ≤ D := by
  have nonneg := mul_nonneg (show 0 ≤ n-1 by grind) hb
  have large := mul_nonneg (show 0 ≤ n by grind) hb
  obtain ⟨pa,la,ua⟩ := positiveLog l hb
  obtain ⟨pb,ub⟩ := negativeLog l nonneg (by grind)
  obtain ⟨pc,uc⟩ := negativeLog l large (by grind)
  have coeff : Coeff L n b (L (1+b)) (-L (1-(n-1)*b)) (-L (1-n*b)) :=
    ⟨by grind, by grind, by grind, rfl, by grind, by grind, pa, pb, pc⟩
  have f := env _ _ _ _ hb coeff
  have a := mul_le_mul_of_nonneg_left la (mul_nonneg hp (show 0 ≤ 1-q by grind))
  have r := mul_le_mul_of_nonneg_left ub (mul_nonneg hp hq)
  have t := mul_le_mul_of_nonneg_left ua he
  have u := mul_le_mul_of_nonneg_left ub he
  have v := mul_le_mul_of_nonneg_left uc (mul_nonneg he hc)
  unfold gap penalty
  grind

/-- Optimize conservatively with b=G/(2W). W can be max(penalty,nG)
    whenever that maximum is positive. No derivative assumption. -/
theorem explicit {L : R → R} (l : LogRule L) {n c P q e d D W : R}
    (env : Envelope L n c P q e d D)
    (hn : 1 ≤ n) (hc : 0 ≤ c) (hp : 0 ≤ P) (hq : 0 ≤ q) (uq : q ≤ 1)
    (he : 0 ≤ e) (hw : 0 < W) (hw₁ : penalty n c P q e ≤ W)
    (hg : 0 ≤ gap n c P q e d) (hw₂ : n*gap n c P q e d ≤ W) :
    (gap n c P q e d)^2 ≤ 4*W*D := by
  let G := gap n c P q e d
  let b := G/(2*W)
  have pos : 0 < 2*W := by grind
  have id : b*(2*W) = G := Field.div_mul_cancel (Preorder.ne_of_gt pos)
  have hbg : 0 ≤ b := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pos).mp
    rw [Semiring.zero_mul, id]
    exact hg
  have nb : 2*n*b ≤ 1 := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right pos).mp
    rw [show 2*n*b*(2*W) = 2*n*G by rw [← id]; grobner]
    grind
  have qd := quadratic l env hn hc hp hq uq he hbg nb
  have z := mul_le_mul_of_nonneg_left hw₁ (sq_nonneg (a := b))
  have lb : b*G-b^2*W ≤ D := by grind
  have p := mul_le_mul_of_nonneg_left lb (show 0 ≤ 4*W by grind)
  have eq : 4*W*(b*G-b^2*W) = G^2 := by
    rw [← id]
    grobner
  rw [eq] at p
  exact p

/-- A positive score gap forces a positive entropy cost. -/
theorem positive {L : R → R} (l : LogRule L) {n c P q e d D : R}
    (env : Envelope L n c P q e d D)
    (hn : 1 ≤ n) (hc : 0 ≤ c) (hp : 0 ≤ P) (hq : 0 ≤ q) (uq : q ≤ 1)
    (he : 0 ≤ e) (hg : 0 < gap n c P q e d) : 0 < D := by
  let G := gap n c P q e d
  let T := penalty n c P q e
  have ng := mul_pos (show 0 < n by grind) hg
  have h : ∃ w : R, 0 < w ∧ T ≤ w ∧ n*G ≤ w := by
    by_cases z : T ≤ n*G
    · exact ⟨n*G,ng,z,Std.le_refl _⟩
    · exact ⟨T,by grind,Std.le_refl _,by grind⟩
  obtain ⟨w,hw,a,b⟩ := h
  have z := explicit l env hn hc hp hq uq he hw a (Preorder.le_of_lt hg) b
  have p := mul_pos hg hg
  apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left (show 0 < 4*w by grind)).mp
  rw [Semiring.mul_zero]
  grind

/-- Example for eight queries with a supplied common score envelope.
    The prior normalization is 99/199. -/
theorem eight {L : R → R} (l : LogRule L) {e D : R} (he : 0 ≤ e)
    (env : Envelope L 8 (100/99) (1/250000) (62501/1000000) e (14*(2/125)^4) D) :
    51/10000000000 ≤ (99/199)*D + e/5 := by
  have h := quadratic l (b := 19/1000) env
    (by grind) (by grind) (by grind) (by grind) (by grind) he (by grind) (by grind)
  unfold gap penalty at h
  grind

#check LogRule
#print axioms LogRule
#check Cost
#print axioms Cost
#check Supported
#print axioms Supported
#check logOne
#print axioms logOne
#check tilt
#print axioms tilt
#check costNonneg
#print axioms costNonneg
#check localTest
#print axioms localTest
#check Integral
#print axioms Integral
#check total
#print axioms total
#check counting
#print axioms counting
#check normalized
#print axioms normalized
#check Test
#print axioms Test
#check fromDensities
#print axioms fromDensities
#check score
#print axioms score
#check Accurate
#print axioms Accurate
#check scoreDrift
#print axioms scoreDrift
#check variationRow
#print axioms variationRow
#check Coeff
#print axioms Coeff
#check entropyRow
#print axioms entropyRow
#check affineTotal
#print axioms affineTotal
#check aggregate
#print axioms aggregate
#check variation
#print axioms variation
#check Envelope
#print axioms Envelope
#check entropy
#print axioms entropy
#check logLower
#print axioms logLower
#check positiveLog
#print axioms positiveLog
#check negativeLog
#print axioms negativeLog
#check gap
#print axioms gap
#check penalty
#print axioms penalty
#check quadratic
#print axioms quadratic
#check explicit
#print axioms explicit
#check positive
#print axioms positive
#check eight
#print axioms eight

end PreparationScore
