import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/-!
Positive spectra satisfying every sum contact on the positive ray.
The Archimedean condition and the logarithm facts enter explicitly.
No continuity of the spectrum or of an additive coordinate is used.
-/
namespace FullRay

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

attribute [local instance] Semiring.natCast

def Arch (R : Type) [Field R] [LT R] : Prop :=
  ∀ δ M : R, 0 < δ → ∃ n : Nat, M < (n:R)*δ

def Additive (h : R → R) : Prop :=
  (∀ u, 0 < u → 0 < h u) ∧ ∀ u v, 0 < u → 0 < v → h (u+v) = h u+h v

/-- A uniform additive error bound, by stripping whole units. -/
theorem unitEstimate (arch : Arch R) (h : R → R) (s : Additive h) (u : R) (p : 0 < u) :
    h u - u*h 1 ≤ h 1 ∧ u*h 1 - h u ≤ h 1 := by
  have c := s.1 1 zero_lt_one
  obtain ⟨n,hn⟩ := arch 1 u zero_lt_one
  rw [Semiring.mul_one] at hn
  induction n generalizing u with
  | zero => rw [Semiring.natCast_zero] at hn; grind
  | succ n ih =>
    rw [Semiring.natCast_succ] at hn
    by_cases big : 1 < u
    · have q : 0 < u-1 := by grind
      obtain ⟨a,b⟩ := ih (u-1) q (by grind)
      have t := s.2 (u-1) 1 q zero_lt_one
      rw [show u-1+1=u by grobner] at t
      grind
    · have hu := s.1 u p
      have ge := mul_pos p c
      have le := mul_le_mul_of_nonneg_right (show u ≤ 1 by grind) (Std.le_of_lt c)
      rw [Semiring.one_mul] at le
      have sm : h u ≤ h 1 := by
        by_cases eq : u = 1
        · rw [eq]; exact Std.le_refl _
        have q : 0 < 1-u := by grind
        have t := s.2 u (1-u) p q
        rw [show u+(1-u)=1 by grobner] at t
        have := s.1 _ q
        grind
      grind

theorem multiples (h : R → R) (s : Additive h) (u : R) (p : 0 < u) (n : Nat) :
    0 < ((n:R)+1)*u ∧ h (((n:R)+1)*u) = ((n:R)+1)*h u := by
  induction n with
  | zero =>
    rw [Semiring.natCast_zero, AddCommMonoid.zero_add, Semiring.one_mul, Semiring.one_mul]
    exact ⟨p,rfl⟩
  | succ n ih =>
    rw [Semiring.natCast_succ, Semiring.right_distrib, Semiring.one_mul]
    have t := s.2 _ u ih.1 p
    have := ih.1
    rw [t, ih.2]
    exact ⟨by grind, by grobner⟩

theorem boundedSlope (arch : Arch R) (d M : R)
    (h : ∀ n : Nat, ((n:R)+1)*d ≤ M) : d ≤ 0 := by
  by_cases p : 0 < d
  · obtain ⟨n,t⟩ := arch d M p
    have := h n
    rw [Semiring.right_distrib, Semiring.one_mul] at this
    grind
  · grind

theorem linear (arch : Arch R) (h : R → R) (s : Additive h) (u : R) (p : 0 < u) :
    h u = u*h 1 := by
  have bounds : ∀ n : Nat, ((n:R)+1)*(h u - u*h 1) ≤ h 1 ∧
      ((n:R)+1)*(u*h 1 - h u) ≤ h 1 := by
    intro n
    obtain ⟨q,e⟩ := multiples h s u p n
    have b := unitEstimate arch h s _ q
    rw [e] at b
    grind
  have a := boundedSlope arch _ _ fun n => (bounds n).1
  have b := boundedSlope arch _ _ fun n => (bounds n).2
  grind

/-- The correction is b². All arguments of the contact are positive. -/
def Spectrum (b : R) (A : R → R) : Prop :=
  (∀ u, 0 < u → 0 < A u) ∧
    ∀ u v, 0 < u → 0 < v → (A u+A v)*A (u+v) = A u*A v+b^2

theorem factor (b : R) (A : R → R) (s : Spectrum b A) (u v : R)
    (p : 0 < u) (q : 0 < v) :
    (A u+A v)*(A (u+v)-b) = (A u-b)*(A v-b) ∧
    (A u+A v)*(A (u+v)+b) = (A u+b)*(A v+b) := by
  have := s.2 u v p q
  constructor <;> grobner

theorem lower (b : R) (A : R → R) (s : Spectrum b A) (u : R) (p : 0 < u) :
    b ≤ A u := by
  let v := u/2
  have inv := Field.mul_inv_cancel (show (2:R) ≠ 0 by grind)
  have half : v+v=u := by
    simp only [v, Field.div_eq_mul_inv]
    grobner
  have q : 0 < v := by grind
  have t := s.1 v q
  have f := (factor b A s v v q q).1
  rw [half] at f
  have hp : 0 < A v+A v := by grind
  have z : 0 ≤ A u-b := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left hp).mp
    rw [f, Semiring.mul_zero, ← Semiring.pow_two]
    exact sq_nonneg
  grind

/-- A boundary value at any positive input forces the same value everywhere. -/
theorem constant (arch : Arch R) (b : R) (A : R → R) (s : Spectrum b A)
    (x : R) (px : 0 < x) (hit : A x = b) (u : R) (p : 0 < u) : A u = b := by
  have up : ∀ y, x < y → A y = b := by
    intro y py
    have q : 0 < y-x := by grind
    have e := (factor b A s x (y-x) px q).1
    rw [show x+(y-x)=y by grobner] at e
    have a := s.1 x px
    have c := s.1 _ q
    have nz : A x+A (y-x) ≠ 0 := by grind
    have z : (A x+A (y-x))*(A y-b) = 0 := by rw [e,hit]; grobner
    have := (Field.of_mul_eq_zero z).resolve_left nz
    grind
  have down : ∀ n : Nat, A (((n:R)+1)*u) = b → A u = b := by
    intro n
    induction n with
    | zero =>
      rw [Semiring.natCast_zero, AddCommMonoid.zero_add, Semiring.one_mul]
      exact fun h => h
    | succ n ih =>
      rw [Semiring.natCast_succ, Semiring.right_distrib, Semiring.one_mul]
      intro eq
      have ge : 0 ≤ (n:R) := natCast_nonneg
      have np := mul_pos (show 0 < (n:R)+1 by grind) p
      have e := (factor b A s _ u np p).1
      have z : (A (((n:R)+1)*u)-b)*(A u-b) = 0 := by rw [← e,eq]; grobner
      rcases Field.of_mul_eq_zero z with l | r
      · apply ih
        grind
      · grind
  obtain ⟨n,q⟩ := arch u x p
  apply down n
  apply up
  rw [Semiring.right_distrib, Semiring.one_mul]
  grind

theorem reciprocal (A : R → R) (s : Spectrum 0 A) : Additive (fun u => (A u)⁻¹) := by
  have nz : ∀ u, 0 < u → A u ≠ 0 := fun u p => (Std.ne_of_lt (s.1 u p)).symm
  constructor
  · intro u p
    apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left (s.1 u p)).mp
    rw [Semiring.mul_zero, Field.mul_inv_cancel (nz u p)]
    exact zero_lt_one
  · intro u v p q
    have a := Field.mul_inv_cancel (nz _ p)
    have b := Field.mul_inv_cancel (nz _ q)
    have c := Field.mul_inv_cancel (nz (u+v) (by grind))
    have t := s.2 u v p q
    dsimp only
    grobner

theorem classicalWidth (arch : Arch R) (A : R → R) (s : Spectrum 0 A)
    (u : R) (p : 0 < u) : A u = (u*(A 1)⁻¹)⁻¹ := by
  have h := linear arch _ (reciprocal A s) u p
  rw [← h, Field.inv_inv]

theorem classicalFamily (c : R) (p : 0 < c) :
    Spectrum 0 (fun u => (u*c)⁻¹) := by
  constructor
  · intro u hu
    exact Field.IsOrdered.inv_pos_iff.mpr (mul_pos hu p)
  · intro u v hu hv
    have a := Field.mul_inv_cancel (Std.ne_of_lt (mul_pos hu p)).symm
    have b := Field.mul_inv_cancel (Std.ne_of_lt (mul_pos hv p)).symm
    have d := Field.mul_inv_cancel
      (Std.ne_of_lt (mul_pos (show 0 < u+v by grind) p)).symm
    dsimp only
    grobner

omit [LE R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem constantFamily (b : R) (p : 0 < b) : Spectrum b (fun _ => b) := by
  refine ⟨fun _ _ => p, ?_⟩
  intro u v pu pv
  dsimp only
  grobner

def LogLaw (L : R → R) : Prop :=
  (∀ x y, 0 < x → 0 < y → L (x*y) = L x + L y) ∧
  (∀ x y, 0 < x → x < y → L x < L y)

def ExpLaw (E : R → R) : Prop :=
  (∀ x y, E (x+y) = E x * E y) ∧ (∀ x, 0 < x → 1 < E x)

def coordinate (L : R → R) (b x : R) := L (x+b)-L (x-b)

/-- Above the root, use the log of the reciprocal width ratio. -/
theorem transformed (L : R → R) (l : LogLaw L) (b : R) (hb : 0 < b)
    (A : R → R) (s : Spectrum b A) (above : ∀ u, 0 < u → b < A u) :
    Additive (fun u => coordinate L b (A u)) := by
  constructor
  · intro u p
    have h := above u p
    have t := l.2 (A u-b) (A u+b) (by grind) (by grind)
    unfold coordinate
    grind
  · intro u v p q
    have x := above u p
    have y := above v q
    have z := above (u+v) (by grind)
    obtain ⟨m,n⟩ := factor b A s u v p q
    have left := congrArg L m
    have right := congrArg L n
    rw [l.1 _ _ (by grind) (by grind), l.1 (A u-b) (A v-b) (by grind) (by grind)] at left
    rw [l.1 _ _ (by grind) (by grind), l.1 (A u+b) (A v+b) (by grind) (by grind)] at right
    simp only [coordinate]
    grind

def profile (E : R → R) (b k u : R) := b*(E (u*k)+1)/(E (u*k)-1)

theorem interior (arch : Arch R) (b : R) (A : R → R) (s : Spectrum b A)
    (n : A 1 ≠ b) (u : R) (p : 0 < u) : b < A u := by
  have lo := lower b A s u p
  by_cases hit : A u = b
  · exact False.elim (n (constant arch b A s u p hit 1 zero_lt_one))
  · grind

theorem recover (L E : R → R) (e : ExpLaw E) (inv : ∀ x, 0 < x → E (L x) = x)
    (b x : R) (hb : 0 < b) (p : b < x) :
    E (coordinate L b x) * (x-b) = x+b := by
  have t := e.1 (coordinate L b x) (L (x-b))
  have eq : coordinate L b x + L (x-b) = L (x+b) := by unfold coordinate; grobner
  rw [eq, inv _ (by grind), inv _ (by grind)] at t
  exact t.symm

/-- Reconstruct by a value at the unit frequency on the open branch.
The coefficient k in the exponential equals 2bc for natural log. -/
theorem positiveWidth (arch : Arch R) (L E : R → R) (l : LogLaw L)
    (e : ExpLaw E) (inv : ∀ x, 0 < x → E (L x) = x)
    (b : R) (hb : 0 < b) (A : R → R) (s : Spectrum b A) (n : A 1 ≠ b) :
    0 < coordinate L b (A 1) ∧
    ∀ u, 0 < u → A u = profile E b (coordinate L b (A 1)) u := by
  have above := interior arch b A s n
  have t := transformed L l b hb A s above
  have k : 0 < coordinate L b (A 1) := t.1 1 zero_lt_one
  refine ⟨k,?_⟩
  intro u p
  have lin := linear arch _ t u p
  have r := recover L E e inv b (A u) hb (above u p)
  rw [lin] at r
  have pos := e.2 _ (mul_pos p k)
  have nz := Field.mul_inv_cancel (show E (u*coordinate L b (A 1))-1 ≠ 0 by grind)
  rw [profile,Field.div_eq_mul_inv]
  grobner

theorem profilePair (E : R → R) (e : ExpLaw E) (b k : R)
    (hb : 0 < b) (hk : 0 < k) (u : R) (p : 0 < u) :
    0 < profile E b k u ∧
    E (u*k)*(profile E b k u - b) = profile E b k u + b := by
  have pos := e.2 _ (mul_pos p hk)
  have q : 0 < E (u*k)-1 := by grind
  have r := Field.mul_inv_cancel (Std.ne_of_lt q).symm
  rw [profile,Field.div_eq_mul_inv]
  exact ⟨mul_pos (mul_pos hb (by grind)) (Field.IsOrdered.inv_pos_iff.mpr q), by grobner⟩

theorem positiveFamily (E : R → R) (e : ExpLaw E) (b k : R)
    (hb : 0 < b) (hk : 0 < k) : Spectrum b (profile E b k) := by
  have t := profilePair E e b k hb hk
  refine ⟨fun u p => (t u p).1, ?_⟩
  intro u v p q
  have x := (t u p).2
  have y := (t v q).2
  have z := (t (u+v) (by grind)).2
  rw [Semiring.right_distrib, e.1] at z
  have eq : 2*b*((profile E b k u + profile E b k v)*profile E b k (u+v)
      - profile E b k u * profile E b k v - b^2) = 0 := by grobner
  have := (Field.of_mul_eq_zero eq).resolve_left (show 2*b ≠ 0 by grind)
  grind

/-- Two values identify both the nonnegative root and the whole spectrum. -/
theorem pairUnique (arch : Arch R) (L E : R → R) (l : LogLaw L)
    (e : ExpLaw E) (inv : ∀ x, 0 < x → E (L x) = x)
    (b c : R) (hb : 0 ≤ b) (hc : 0 ≤ c) (A B : R → R)
    (s : Spectrum b A) (t : Spectrum c B) (one : A 1 = B 1) (two : A 2 = B 2) :
    b = c ∧ ∀ u, 0 < u → A u = B u := by
  have x := s.2 1 1 zero_lt_one zero_lt_one
  have y := t.2 1 1 zero_lt_one zero_lt_one
  rw [show (1:R)+1=2 by grind, one, two] at x
  rw [show (1:R)+1=2 by grind] at y
  have eq : (b-c)*(b+c) = 0 := by grobner
  have same : b = c := by rcases Field.of_mul_eq_zero eq with i | i <;> grind
  subst c
  refine ⟨rfl, ?_⟩
  intro u p
  by_cases zero : b = 0
  · subst b
    rw [classicalWidth arch A s u p, classicalWidth arch B t u p, one]
  by_cases hit : A 1 = b
  · rw [constant arch b A s 1 zero_lt_one hit u p,
        constant arch b B t 1 zero_lt_one (one.symm.trans hit) u p]
  have pos : 0 < b := by grind
  have n : B 1 ≠ b := by rw [← one]; exact hit
  rw [(positiveWidth arch L E l e inv b pos A s hit).2 u p,
      (positiveWidth arch L E l e inv b pos B t n).2 u p, one]

theorem pairRange (b : R) (hb : 0 ≤ b) (A : R → R) (s : Spectrum b A) :
    0 < A 1 ∧ 2*A 1*A 2 = (A 1)^2 + b^2 ∧ A 1 ≤ 2*A 2 ∧ A 2 ≤ A 1 := by
  have p := s.1 1 zero_lt_one
  have q := lower b A s 1 zero_lt_one
  have t := s.2 1 1 zero_lt_one zero_lt_one
  rw [show (1:R)+1=2 by grind] at t
  have m : 2*A 1*A 2 = (A 1)^2 + b^2 := by grobner
  have n : 0 ≤ b^2 := sq_nonneg
  have r : b^2 ≤ (A 1)^2 := by
    have d := mul_nonneg (show 0 ≤ A 1-b by grind) (show 0 ≤ A 1+b by grind)
    have eq : (A 1-b)*(A 1+b) = (A 1)^2 - b^2 := by grobner
    rw [eq] at d
    grind
  refine ⟨p,m,?_,?_⟩
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left p).mp
    rw [← Semiring.pow_two, show A 1*(2*A 2) = 2*A 1*A 2 by grobner, m]
    grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left (show 0 < 2*A 1 by grind)).mp
    rw [m, show 2*A 1*A 1 = 2*(A 1)^2 by grobner]
    grind

/-- Supply a nonnegative square root of the fitted correction.
The extension uses no other measured frequencies. -/
theorem pairExtension (L E : R → R) (l : LogLaw L) (e : ExpLaw E)
    (inv : ∀ x, 0 < x → E (L x) = x) (b x y : R) (hb : 0 ≤ b) (p : 0 < x)
    (m : 2*x*y = x^2 + b^2) (q : y ≤ x) :
    ∃ A : R → R, Spectrum b A ∧ A 1 = x ∧ A 2 = y := by
  have lo : b ≤ x := by
    have r := mul_le_mul_of_nonneg_left q (show 0 ≤ 2*x by grind)
    rw [m, show 2*x*x = 2*x^2 by grobner] at r
    have pos : 0 < x+b := by grind
    have z : 0 ≤ x-b := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pos).mp
      rw [Semiring.mul_zero, show (x+b)*(x-b) = x^2-b^2 by grobner]
      grind
    grind
  have start : ∃ A : R → R, Spectrum b A ∧ A 1 = x := by
    by_cases zero : b = 0
    · subst b
      refine ⟨_,classicalFamily (x⁻¹) (Field.IsOrdered.inv_pos_iff.mpr p),?_⟩
      rw [Semiring.one_mul, Field.inv_inv]
    by_cases hit : x = b
    · exact ⟨_,constantFamily b (by grind),hit.symm⟩
    have pb : 0 < b := by grind
    have lt : b < x := by grind
    have k : 0 < coordinate L b x := by
      have d := l.2 (x-b) (x+b) (by grind) (by grind)
      unfold coordinate
      grind
    refine ⟨_,positiveFamily E e b (coordinate L b x) pb k,?_⟩
    have r := recover L E e inv b x pb lt
    have pos := e.2 _ k
    have nz := Field.mul_inv_cancel (show E (coordinate L b x)-1 ≠ 0 by grind)
    rw [profile, Semiring.one_mul, Field.div_eq_mul_inv]
    grobner
  obtain ⟨A,s,t⟩ := start
  have f := (pairRange b hb A s).2.1
  rw [t] at f
  have z : 2*x*(A 2-y) = 0 := by grobner
  have := (Field.of_mul_eq_zero z).resolve_left (show 2*x ≠ 0 by grind)
  exact ⟨A,s,t,by grind⟩

#check Arch
#print axioms Arch
#check Additive
#print axioms Additive
#check unitEstimate
#print axioms unitEstimate
#check multiples
#print axioms multiples
#check boundedSlope
#print axioms boundedSlope
#check linear
#print axioms linear
#check Spectrum
#print axioms Spectrum
#check factor
#print axioms factor
#check lower
#print axioms lower
#check constant
#print axioms constant
#check reciprocal
#print axioms reciprocal
#check classicalWidth
#print axioms classicalWidth
#check classicalFamily
#print axioms classicalFamily
#check constantFamily
#print axioms constantFamily
#check LogLaw
#print axioms LogLaw
#check ExpLaw
#print axioms ExpLaw
#check coordinate
#print axioms coordinate
#check transformed
#print axioms transformed
#check profile
#print axioms profile
#check interior
#print axioms interior
#check recover
#print axioms recover
#check positiveWidth
#print axioms positiveWidth
#check profilePair
#print axioms profilePair
#check positiveFamily
#print axioms positiveFamily
#check pairUnique
#print axioms pairUnique
#check pairRange
#print axioms pairRange
#check pairExtension
#print axioms pairExtension

end FullRay
