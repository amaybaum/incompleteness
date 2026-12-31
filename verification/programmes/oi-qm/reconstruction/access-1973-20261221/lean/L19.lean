import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A common comparison transition acts on tests. Every new source of
   preparation dependence must enter the cut or a transition allowance. -/
namespace SurvivingInformation

attribute [local instance] Semiring.natCast
variable {R X Y : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def Mean (A : (X → R) → Prop) (P : (X → R) → R) : Prop :=
  A (fun _ => 0) ∧ P (fun _ => 0) = 0 ∧
  ∀ f g, A f → A g →
    ((∀ x, f x ≤ g x) → P f ≤ P g) ∧
    ∀ u v w : R, A (fun x => u*f x+v*g x+w) ∧
      P (fun x => u*f x+v*g x+w) = u*P f+v*P g+w

def Test (A : (X → R) → Prop) (f : X → R) : Prop :=
  A f ∧ ∀ x, 0 ≤ f x ∧ f x ≤ 1

/-- The directed test bound. Complements supply its reverse. -/
def Variation (A : (X → R) → Prop) (P Q : (X → R) → R) (d : R) : Prop :=
  0 ≤ d ∧ ∀ f, Test A f → P f ≤ Q f+d

/-- A single interval for all rows of the pulled-back test. -/
def Width (f : X → R) (a : R) : Prop :=
  ∃ low : R, ∀ x, low ≤ f x ∧ f x ≤ low+a

theorem complement {A : (X → R) → Prop} {P Q : (X → R) → R} {d : R}
    (p : Mean A P) (q : Mean A Q) (h : Variation A P Q d) : Variation A Q P d := by
  refine ⟨h.1, fun f test => ?_⟩
  obtain ⟨af,t⟩ := test
  obtain ⟨g,ep⟩ := (p.2.2 _ _ af af).2 (-1) 0 1
  have eq := ((q.2.2 _ _ af af).2 (-1) 0 1).2
  have z := h.2 _ ⟨g,by intro x; have := t x; grind⟩
  rw [ep, eq] at z
  grind

/-- An affine rescaling realizes the width bound, including zero width. -/
theorem factor {A : (X → R) → Prop} {P : (X → R) → R} {f : X → R} {a : R}
    (p : Mean A P) (af : A f) (width : Width f a) :
    ∃ low : R, ∃ t, Test A t ∧ f = fun x => a*t x+low := by
  obtain ⟨l,h⟩ := width
  by_cases z : 0 < a
  · let t := fun x => (1/a)*f x+0*f x+(-l/a)
    have atest : A t := ((p.2.2 _ _ af af).2 (1/a) 0 (-l/a)).1
    have id : ∀ x, t x*a = f x-l := by
      intro x
      dsimp only [t]
      rw [Semiring.right_distrib, Semiring.right_distrib,
        Field.div_mul_cancel (Preorder.ne_of_gt z)]
      have e := Field.div_mul_cancel (x := (1 : R)) (Preorder.ne_of_gt z)
      rw [show (1/a)*f x*a = (1/a*a)*f x by grobner, e]
      grind
    refine ⟨l,t,⟨atest,?_⟩,?_⟩
    · intro x
      have := h x
      constructor
      · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right z).mp
        rw [id, Semiring.zero_mul]
        grind
      · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right z).mp
        rw [id, Semiring.one_mul]
        grind
    · funext x
      have := id x
      grind
  · refine ⟨l,fun _ => 0,⟨p.1,fun _ => by grind⟩,?_⟩
    funext x
    have := h x
    grind

/-- A common transition with row diameter at most a contracts by a. -/
theorem contraction {A : (X → R) → Prop} {P Q : (X → R) → R}
    {f : X → R} {a d : R} (p : Mean A P) (q : Mean A Q)
    (h : Variation A P Q d) (af : A f) (ha : 0 ≤ a) (width : Width f a) :
    P f ≤ Q f + a*d := by
  obtain ⟨l,t,ok,id⟩ := factor p af width
  have ep := ((p.2.2 _ _ ok.1 ok.1).2 a 0 l).2
  have eq := ((q.2.2 _ _ ok.1 ok.1).2 a 0 l).2
  simp only [Semiring.zero_mul, Semiring.add_zero] at ep eq
  have z := mul_le_mul_of_nonneg_left (h.2 _ ok) ha
  rw [id, ep, eq]
  grind

/-- A bounded test of row diameter a fits in intervals of width a+e.
    No row attaining the infimum is needed. -/
theorem approximateWidth (arch : ∀ z : R, ∃ n : Nat, z < (n:R))
    {f : X → R} (hf : ∀ x, 0 ≤ f x) (a : R)
    (diam : ∀ x y, f x ≤ f y + a) {e : R} (he : 0 < e) : Width f (a+e) := by
  by_cases found : ∃ x, ∀ y, f x ≤ f y + e
  · obtain ⟨x,hx⟩ := found
    refine ⟨f x-e, fun y => ?_⟩
    have := diam y x
    have := hx y
    grind
  · refine ⟨0, fun x => ?_⟩
    have drop : ∀ n : Nat, ∃ y, f y+(n:R)*e ≤ f x := by
      intro n
      induction n with
      | zero =>
        refine ⟨x,?_⟩
        rw [Semiring.natCast_zero]
        grind
      | succ n ih =>
        obtain ⟨y,h⟩ := ih
        have dec : ∃ z, f z+e < f y := by
          apply Classical.byContradiction
          intro bad
          apply found
          refine ⟨y,fun z => ?_⟩
          have : ¬f z+e < f y := fun h => bad ⟨z,h⟩
          grind
        obtain ⟨z,hz⟩ := dec
        refine ⟨z,?_⟩
        rw [Semiring.natCast_succ]
        grind
    obtain ⟨n,hn⟩ := arch (f x/e)
    have h := mul_lt_mul_of_pos_right hn he
    rw [Field.div_mul_cancel (Preorder.ne_of_gt he)] at h
    obtain ⟨y,hy⟩ := drop n
    have := hf y
    grind

theorem diameter (arch : ∀ z : R, ∃ n : Nat, z < (n:R))
    {A : (X → R) → Prop} {P Q : (X → R) → R} {f : X → R} {a d : R}
    (p : Mean A P) (q : Mean A Q) (h : Variation A P Q d) (af : A f)
    (hf : ∀ x, 0 ≤ f x) (ha : 0 ≤ a) (diam : ∀ x y, f x ≤ f y + a) :
    P f ≤ Q f + a*d := by
  by_cases bad : 0 < P f-Q f-a*d
  · let z := P f-Q f-a*d
    let e := z/(d+1)
    have hd : 0 < d+1 := by have := h.1; grind
    have eq : e*(d+1) = z := Field.div_mul_cancel (Preorder.ne_of_gt hd)
    have he : 0 < e := by
      apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right hd).mp
      rw [Semiring.zero_mul,eq]
      exact bad
    have w := approximateWidth arch hf a diam he
    have r := contraction p q h af (by grind) w
    grind
  · grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Integrated conditional leakage on one side of the comparison. -/
theorem leakage {A : (X → R) → Prop} {P : (X → R) → R}
    {f g r : X → R} (p : Mean A P) (af : A f) (ag : A g) (ar : A r)
    (h : ∀ x, f x ≤ g x + r x) : P f ≤ P g + P r := by
  obtain ⟨w,e⟩ := (p.2.2 _ _ ag ar).2 1 1 0
  simp only [Semiring.one_mul, Semiring.add_zero] at w e
  rw [← e]
  exact (p.2.2 _ _ af w).1 h

/-- The two actual output laws may differ from propagation through K.
    K is common to both and defined on all relevant states. -/
theorem contact {A : (X → R) → Prop} {P Q : (X → R) → R}
    {B : (Y → R) → Prop} {U V : (Y → R) → R} {a d s t : R}
    (p : Mean A P) (q : Mean A Q) (h : Variation A P Q d)
    (K : (Y → R) → X → R) (ha : 0 ≤ a) (hs : 0 ≤ s+t)
    (channel : ∀ f, Test B f → A (K f) ∧ Width (K f) a)
    (left : ∀ f, Test B f → U f ≤ P (K f) + s)
    (right : ∀ f, Test B f → Q (K f) ≤ V f + t) :
    Variation B U V (a*d+(s+t)) := by
  refine ⟨by have := mul_nonneg ha h.1; grind, fun f hf => ?_⟩
  obtain ⟨af,w⟩ := channel f hf
  have z := contraction p q h af ha w
  have := left f hf
  have := right f hf
  grind

/-- Rowwise discrepancies of the two actual kernels can be charged
    under their respective incoming laws. The common comparator alone
    supplies the contraction coefficient. -/
theorem twoKernels (arch : ∀ z : R, ∃ n : Nat, z < (n:R))
    {A : (X → R) → Prop} {P Q : (X → R) → R}
    {B : (Y → R) → Prop} {a d : R} {s t : X → R}
    (p : Mean A P) (q : Mean A Q) (h : Variation A P Q d)
    (K U V : (Y → R) → X → R) (ha : 0 ≤ a)
    (as₁ : A s) (at₁ : A t) (hs : ∀ x, 0 ≤ s x) (ht : ∀ x, 0 ≤ t x)
    (common : ∀ f, Test B f → A (K f) ∧ (∀ x, 0 ≤ K f x) ∧
      (∀ x y, K f x ≤ K f y+a))
    (left : ∀ f, Test B f → A (U f) ∧ ∀ x, U f x ≤ K f x+s x)
    (right : ∀ f, Test B f → A (V f) ∧ ∀ x, K f x ≤ V f x+t x) :
    Variation B (fun f => P (U f)) (fun f => Q (V f)) (a*d+(P s + Q t)) := by
  have a₀ := (p.2.2 _ _ p.1 as₁).1 hs
  have b₀ := (q.2.2 _ _ q.1 at₁).1 ht
  rw [p.2.1] at a₀
  rw [q.2.1] at b₀
  refine ⟨by have := mul_nonneg ha h.1; grind, fun f hf => ?_⟩
  obtain ⟨ak,nk,w⟩ := common f hf
  obtain ⟨au,l⟩ := left f hf
  obtain ⟨av,r⟩ := right f hf
  have x := leakage p au ak as₁ l
  have y := leakage q ak av at₁ r
  have z := diameter arch p q h ak nk ha w
  grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem mass {A : (X → R) → Prop} {P : (X → R) → R} {f : X → R}
    (p : Mean A P) (t : Test A f) : 0 ≤ P f ∧ P f ≤ 1 := by
  obtain ⟨a,b⟩ := (p.2.2 _ _ p.1 p.1).2 0 0 1
  simp only [Semiring.zero_mul,AddCommMonoid.zero_add] at a b
  have l := (p.2.2 _ _ p.1 t.1).1 (fun x => (t.2 x).1)
  have r := (p.2.2 _ _ t.1 a).1 (fun x => (t.2 x).2)
  rw [p.2.1] at l
  rw [b] at r
  exact ⟨l,r⟩

theorem cap {A : (X → R) → Prop} {P Q : (X → R) → R}
    (p : Mean A P) (q : Mean A Q) : Variation A P Q 1 := by
  refine ⟨by grind, fun f hf => ?_⟩
  have u := mass p hf
  have v := mass q hf
  grind

/-- At a whole-state refresh, the replaced fraction has one common law. -/
theorem refresh {f : X → R} (bound : ∀ x, 0 ≤ f x ∧ f x ≤ 1)
    {a : R} (ha : 0 ≤ a) (r : R) :
    Width (fun x => a*f x+(1-a)*r) a := by
  refine ⟨(1-a)*r, fun x => ?_⟩
  have u := mul_nonneg ha (bound x).1
  have v := mul_le_mul_of_nonneg_left (bound x).2 ha
  grind

/-- Each pair is (common contraction factor, total new discrepancy).
    The chronological list allows different spaces at successive cuts. -/
def Follows : List (R × R) → R → R → Prop
  | [], d, z => z ≤ d
  | (a,b)::rs, d, z => 0 ≤ a ∧ ∃ y, y ≤ a*d+b ∧ Follows rs y z

def keep : List (R × R) → R
  | [] => 1
  | (a,_)::rs => a*keep rs

def incoming : List (R × R) → R
  | [] => 0
  | (_,b)::rs => b*keep rs+incoming rs

theorem iterate {rs : List (R × R)} {d z : R} (h : Follows rs d z) :
    0 ≤ keep rs ∧ z ≤ d*keep rs+incoming rs := by
  induction rs generalizing d with
  | nil => simp only [Follows,keep,incoming] at *; grind
  | cons row rs ih =>
    obtain ⟨a,b⟩ := row
    obtain ⟨ha,y,h₁,h₂⟩ := h
    obtain ⟨k,w⟩ := ih h₂
    have := mul_le_mul_of_nonneg_right h₁ k
    simp only [keep,incoming]
    exact ⟨mul_nonneg ha k,by grind⟩

/-- Equality is attainable for the scalar recurrence. -/
theorem exactPath (rs : List (R × R)) (d : R) (h : ∀ r ∈ rs, 0 ≤ r.1) :
    Follows rs d (d*keep rs+incoming rs) := by
  induction rs generalizing d with
  | nil => simp only [Follows,keep,incoming]; grind
  | cons row rs ih =>
    obtain ⟨a,b⟩ := row
    refine ⟨h (a,b) (by simp),a*d+b,Std.le_refl _,?_⟩
    have eq : d*keep ((a,b)::rs)+incoming ((a,b)::rs) =
        (a*d+b)*keep rs+incoming rs := by
      simp only [keep,incoming]
      grobner
    rw [eq]
    exact ih _ (fun r hr => h r (by simp [hr]))

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem append (rs us : List (R × R)) :
    keep (rs++us) = keep rs*keep us ∧
    incoming (rs++us) = incoming rs*keep us+incoming us := by
  induction rs with
  | nil =>
    simp only [List.nil_append, keep, incoming]
    constructor <;> grobner
  | cons row rs ih =>
    obtain ⟨a,b⟩ := row
    simp only [List.cons_append,keep,incoming,ih.1,ih.2]
    constructor <;> grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem uniform (a : R) (n : Nat) :
    keep (List.replicate n (a,0)) = a^n ∧
    incoming (List.replicate n (a,0)) = 0 := by
  induction n with
  | zero =>
    simp only [List.replicate_zero, keep, incoming, Semiring.pow_zero, and_self]
  | succ n ih =>
    simp only [List.replicate_succ,keep,incoming,ih.1,ih.2,Semiring.pow_succ]
    constructor <;> grobner

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem freshTail (rs us : List (R × R)) (b : R) :
    keep (rs ++ (0,b)::us) = 0 ∧
    incoming (rs ++ (0,b)::us) = b*keep us+incoming us := by
  have h := append rs ((0,b)::us)
  simp only [keep,incoming,Semiring.zero_mul,Semiring.mul_zero,AddCommMonoid.zero_add] at h
  exact h

/-- At a point in the common geometric cover let s,r be the anchor
    prefix mass density and the weighted comparison prefix mass density.
    t*s is any common lower mass, with no division on zero branches. -/
theorem patch {s r t f g d : R} (hs : 0 ≤ s) (ht : 0 ≤ t) (ut : t ≤ 1)
    (ratio : t*s ≤ r) (hf : 0 ≤ f) (ug : g ≤ 1) (gap : g ≤ f+d) :
    s-s*f-r*(1-g) ≤ s*((1-t)+t*d) := by
  have a := mul_le_mul_of_nonneg_right ratio (show 0 ≤ 1-g by grind)
  have b := mul_le_mul_of_nonneg_left gap (mul_nonneg ht hs)
  have c := mul_nonneg (mul_nonneg (show 0 ≤ 1-t by grind) hs) hf
  grind

/-- A common overlap fraction l and a path bound for the final query. -/
theorem survive {s r t f g d z l : R} {rs : List (R × R)}
    (hs : 0 ≤ s) (ut : t ≤ 1) (ratio : t*s ≤ r)
    (hf : 0 ≤ f) (ug : g ≤ 1) (gap : g ≤ f+z) (path : Follows rs d z)
    (nl : 0 ≤ l) (hl : l ≤ t) :
    s-s*f-r*(1-g) ≤ s*((1-l)+l*(d*keep rs+incoming rs)) := by
  have a := (iterate path).2
  have b := mul_le_mul_of_nonneg_right hl hs
  exact patch hs nl (by grind) (by grind) hf ug (by grind)

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Positive mass without overlap can pay the entire discrepancy. -/
theorem disjoint (s : R) :
    s-s*0-0*(1-(0:R)) = s*((1-0)+0*0) := by grobner

theorem six {d z : R} (hd : d ≤ 1)
    (path : Follows (List.replicate 6 (3/4,0)) d z) : z < 18/100 := by
  have u := (iterate path).2
  have eq := uniform (3/4 : R) 6
  rw [eq.1, eq.2] at u
  grind

/-- A score certificate at each point. Either charge an exception
    or use one comparison with controlled prefix overlap and response. -/
def Covered (s cost bad l d : R) (rs : List (R × R)) : Prop :=
  0 ≤ s ∧ 0 ≤ cost ∧ 0 ≤ bad ∧
  (s ≤ bad ∨ ∃ r t f g z : R,
    t ≤ 1 ∧ t*s ≤ r ∧ 0 ≤ f ∧ g ≤ 1 ∧ g ≤ f+z ∧
    Follows rs d z ∧ l ≤ t ∧ s*f+r*(1-g) ≤ cost)

/-- Uniform survival bound integrated over the input law. The selected
    comparison can vary with the input. Only the displayed sums need
    admissible representatives. -/
theorem account {A : (X → R) → Prop} {I : (X → R) → R}
    {s cost bad : X → R} {l d B : R} {rs : List (R × R)}
    (p : Mean A I) (ass : A s) (ac : A cost) (ab : A bad)
    (ex : I bad ≤ B) (nl : 0 ≤ l) (ul : l ≤ 1)
    (nz : 0 ≤ d*keep rs+incoming rs)
    (cov : ∀ x, Covered (s x) (cost x) (bad x) l d rs) :
    I s-I cost-B ≤ I s*((1-l)+l*(d*keep rs+incoming rs)) := by
  let k := (1-l)+l*(d*keep rs+incoming rs)
  have nk : 0 ≤ k := by have := mul_nonneg nl nz; grind
  obtain ⟨a,u⟩ := (p.2.2 _ _ ac ab).2 1 1 0
  obtain ⟨b,v⟩ := (p.2.2 _ _ a ass).2 1 k 0
  have cmp := (p.2.2 _ _ ass b).1 (by
    intro x
    obtain ⟨hs,hc,hb,h⟩ := cov x
    rcases h with out | inside
    · have := mul_nonneg nk hs
      grind
    · obtain ⟨r,t,f,g,z,ut,ratio,hf,ug,gap,path,hl,c⟩ := inside
      have := survive hs ut ratio hf ug gap path nl hl
      grind)
  rw [v,u] at cmp
  grind

/-- Binary control for preservation or late replenishment. -/
def coin (d : R) (f : Bool → R) := d*f true+(1-d)*f false

def binary (a b : R) (f : Bool → R) (x : Bool) :=
  coin (if x then a+b else b) f

theorem coinMean {d : R} (hd : 0 ≤ d) (ud : d ≤ 1) :
    Mean (fun _ => True) (coin d) := by
  refine ⟨trivial,by unfold coin; grind,?_⟩
  intro f g _ _
  constructor
  · intro h
    exact OrderedAdd.add_le_add (mul_le_mul_of_nonneg_left (h true) hd)
      (mul_le_mul_of_nonneg_left (h false) (show 0 ≤ 1-d by grind))
  · intro u v w
    refine ⟨trivial,?_⟩
    unfold coin
    grobner

theorem coinTV {d t : R} (hd : 0 ≤ d) :
    Variation (fun _ => True) (coin d) (coin 0) t ↔ d ≤ t := by
  constructor
  · intro h
    have ans := h.2 (fun x => if x then 1 else 0)
      ⟨trivial, by intro x; cases x <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> grind⟩
    simp only [coin, Bool.false_eq_true, ↓reduceIte] at ans
    grind
  · intro h
    refine ⟨by grind, fun f hf => ?_⟩
    have u := mul_le_mul_of_nonneg_left (hf.2 true).2 hd
    have v := mul_nonneg hd (hf.2 false).1
    unfold coin
    grind

/-- The common part has row diameter at most a. A shift by b on
    one side costs at most b at either state. -/
theorem binaryRows {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (f : Bool → R) (hf : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (x y : Bool) :
    binary a 0 f x ≤ binary a 0 f y+a ∧
    binary a b f x ≤ binary a 0 f x+b := by
  have u := mul_le_mul_of_nonneg_left (hf true).2 ha
  have v := mul_le_mul_of_nonneg_left (hf false).2 ha
  have w := mul_nonneg ha (hf true).1
  have k := mul_nonneg ha (hf false).1
  have l := mul_le_mul_of_nonneg_left (hf true).2 hb
  have m := mul_nonneg hb (hf false).1
  cases x <;> cases y <;>
    simp only [binary, coin, Bool.false_eq_true, ↓reduceIte] <;>
    grind

theorem binarySharp {a b d t : R} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (u : a+b ≤ 1) (hd : 0 ≤ d) (v : d ≤ 1) :
    (0 ≤ a*d+b ∧ a*d+b ≤ 1) ∧
    (Variation (fun _ => True) (fun f => coin d (binary a b f))
      (fun f => coin 0 (binary a 0 f)) t ↔ a*d+b ≤ t) := by
  have h := mul_nonneg ha hd
  have k := mul_le_mul_of_nonneg_left v ha
  refine ⟨⟨by grind,by grind⟩,?_⟩
  have comp : ∀ x y z : R, (fun f => coin z (binary x y f)) = coin (x*z+y) := by
    intro x y z
    funext f
    simp only [binary,coin,Bool.false_eq_true,↓reduceIte]
    grobner
  rw [comp,comp, Semiring.mul_zero, Semiring.add_zero]
  exact coinTV (by grind)

#check Mean
#print axioms Mean
#check Test
#print axioms Test
#check Variation
#print axioms Variation
#check Width
#print axioms Width
#check complement
#print axioms complement
#check factor
#print axioms factor
#check contraction
#print axioms contraction
#check approximateWidth
#print axioms approximateWidth
#check diameter
#print axioms diameter
#check leakage
#print axioms leakage
#check contact
#print axioms contact
#check twoKernels
#print axioms twoKernels
#check mass
#print axioms mass
#check cap
#print axioms cap
#check refresh
#print axioms refresh
#check Follows
#print axioms Follows
#check keep
#print axioms keep
#check incoming
#print axioms incoming
#check iterate
#print axioms iterate
#check exactPath
#print axioms exactPath
#check append
#print axioms append
#check uniform
#print axioms uniform
#check freshTail
#print axioms freshTail
#check patch
#print axioms patch
#check survive
#print axioms survive
#check disjoint
#print axioms disjoint
#check six
#print axioms six
#check Covered
#print axioms Covered
#check account
#print axioms account
#check coin
#print axioms coin
#check binary
#print axioms binary
#check coinMean
#print axioms coinMean
#check coinTV
#print axioms coinTV
#check binaryRows
#print axioms binaryRows
#check binarySharp
#print axioms binarySharp

end SurvivingInformation
