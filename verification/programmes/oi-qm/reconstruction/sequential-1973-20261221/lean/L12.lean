import Std

open Std Lean.Grind

/- The index is frequency doubling. This module has no time dynamics. -/
namespace DoublingRatio
attribute [local instance] Semiring.natCast

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

def read (x y : R) : R := 2*y/x - 1

def coeff (x y : R) : R := 2*x*y - x^2

def step (q : R) : R := 4*q/(1+q)^2

def slope (q : R) : R := 4*(1-q)/(1+q)^3

theorem clearRead (x y : R) (hx : 0 < x) : (1 + read x y)*x = 2*y := by
  unfold read
  have h := Field.div_mul_cancel (x := 2*y) (Preorder.ne_of_gt hx)
  grind

theorem scaled (x y : R) (hx : 0 < x) : read x y * x^2 = coeff x y := by
  have h := clearRead x y hx
  unfold coeff
  grind

theorem identify (x y a : R) (hx : 0 < x) :
    2*x*y = x^2 + a ↔ read x y = a/x^2 := by
  have h := scaled x y hx
  unfold coeff at h
  have p := OrderedRing.sq_pos (Preorder.ne_of_gt hx)
  have c := Field.div_mul_cancel (x := a) (Preorder.ne_of_gt p)
  grind

theorem gain (x y g : R) (hx : 0 < x) (hg : 0 < g) :
    read (g*x) (g*y) = read x y ∧ coeff (g*x) (g*y) = g^2 * coeff x y := by
  have h := clearRead x y hx
  have k := clearRead (g*x) (g*y) (OrderedRing.mul_pos hg hx)
  have u : (read (g*x) (g*y) - read x y) * (g*x) = 0 := by grind
  have v := Field.of_mul_eq_zero u
  have w := OrderedRing.mul_pos hg hx
  unfold coeff
  grind

theorem offset (x y b : R) (p : 0 < x+b) (h : 2*y = x) :
    read (x+b) (y+b) * (x+b) = b := by
  have k := clearRead (x+b) (y+b) p
  grind

theorem clearStep (q : R) (h : 0 < 1+q) : step q * (1+q)^2 = 4*q :=
  Field.div_mul_cancel (Preorder.ne_of_gt (OrderedRing.sq_pos (Preorder.ne_of_gt h)))

/-- Includes inconsistent consecutive rows. The discrepancy is observable. -/
theorem discrepancy (x y z : R) (hx : 0 < x) (hy : 0 < y) :
    (read y z - step (read x y))*y^2 = coeff y z - coeff x y := by
  have h := clearRead x y hx
  have p : 0 < 1 + read x y := by
    apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right hx).mp
    grind
  have a := clearStep _ p
  have b := scaled x y hx
  have c := scaled y z hy
  have d : (1+read x y)^2 * x^2 = 4*y^2 := by grind
  grind

theorem recurrence (x y z : R) (hx : 0 < x) (hy : 0 < y) :
    read y z = step (read x y) ↔ coeff y z = coeff x y := by
  have h := discrepancy x y z hx hy
  have p := OrderedRing.sq_pos (Preorder.ne_of_gt hy)
  constructor
  · intro e
    rw [e] at h
    grind
  · intro e
    have u : (read y z - step (read x y))*y^2 = 0 := by rw [h, e]; grind
    have v := Field.of_mul_eq_zero u
    grind

theorem positive (q : R) (h : 0 < q) : 0 < step q := by
  have p : 0 < 1+q := by grind
  have f := clearStep q p
  have s := OrderedRing.sq_pos (Preorder.ne_of_gt p)
  apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right s).mp
  grind

theorem oneError (q : R) (h : 0 ≤ q) :
    (1 - step q)*(1+q)^2 = (1-q)^2 := by
  have a := clearStep q (by grind)
  grind

theorem upper (q : R) (h : 0 ≤ q) : step q ≤ 1 := by
  have p : 0 < 1+q := by grind
  have a := oneError q h
  have b := OrderedRing.sq_nonneg (a := 1-q)
  rw [← a] at b
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right
    (OrderedRing.sq_pos (Preorder.ne_of_gt p))).mp
  grind

theorem amplification (q : R) (p : 0 < q) (h : q < 1) : q < step q := by
  have g : 0 < 1+q := by grind
  have a := clearStep q g
  have b := OrderedRing.mul_pos (OrderedRing.mul_pos p
      (show 0 < 1-q by grind)) (show 0 < 3+q by grind)
  apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right
    (OrderedRing.sq_pos (Preorder.ne_of_gt g))).mp
  grind

theorem fixed (q : R) (h : 0 ≤ q) : step q = q ↔ q = 0 ∨ q = 1 := by
  have u := upper q h
  have a := clearStep q (by grind)
  constructor
  · intro e
    by_cases p : 0 < q
    · by_cases t : q < 1
      · have g := amplification q p t
        grind
      · grind
    · grind
  · intro e
    rcases e with rfl | rfl <;> grind

theorem remainder (q t : R) (hq : 0 ≤ q) (ht : 0 ≤ t) :
    (step t - step q - slope q*(t-q)) * ((1+q)^3 * (1+t)^2) =
      4*(t-q)^2*(t*q-t-2) := by
  have a := clearStep q (by grind)
  have b := clearStep t (by grind)
  have c : slope q * (1+q)^3 = 4*(1-q) := by
    unfold slope
    apply Field.div_mul_cancel
    intro h
    have e := Field.of_pow_eq_zero (1+q) 3 h
    grind
  grind

theorem endpoints (R : Type) [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] :
    slope (0:R) = 4 ∧ slope (1:R) = 0 := by
  unfold slope
  grind

def orbit (q : R) : Nat → R
  | 0 => q
  | n+1 => step (orbit q n)

theorem zeroOrbit (n : Nat) : orbit (0:R) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [orbit, ih]
    exact (fixed (0:R) (by grind)).mpr (.inl rfl)

theorem positiveOrbit (q : R) (p : 0 < q) (n : Nat) : 0 < orbit q n := by
  induction n with
  | zero => exact p
  | succ n ih => exact positive _ ih

theorem boundedOrbit (q : R) (p : 0 < q) (n : Nat) : orbit q (n+1) ≤ 1 :=
  upper _ (Preorder.le_of_lt (positiveOrbit _ p n))

/-- Deficit relative to q, possibly negative before the first step. -/
def odds (q : R) : R := (1-q)/q

theorem oddsLaw (q : R) (p : 0 < q) : 4 * odds (step q) = (1-q)*odds q := by
  have a := oneError q (Preorder.le_of_lt p)
  have b := clearStep q (by grind)
  have c := positive q p
  have h := Field.div_mul_cancel (x := 1-q) (Preorder.ne_of_gt p)
  have k := Field.div_mul_cancel (x := 1-step q) (Preorder.ne_of_gt c)
  unfold odds
  grind

theorem dominate (q : R) (p : 0 < q) : 1-q ≤ odds q := by
  have a := Field.div_mul_cancel (x := 1-q) (Preorder.ne_of_gt p)
  have b := OrderedRing.sq_nonneg (a := 1-q)
  unfold odds
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
  grind

theorem contract (q : R) (p : 0 < q) (u : q ≤ 1) :
    4 * odds (step q) ≤ odds q := by
  have h := oddsLaw q p
  have a : odds q * q = 1-q := Field.div_mul_cancel (Preorder.ne_of_gt p)
  grind

theorem fourPower (n : Nat) : (n:R)+1 ≤ (4:R)^n := by
  induction n with
  | zero => rw [Semiring.natCast_zero, Semiring.pow_zero]; grind
  | succ n ih =>
    have a := OrderedRing.natCast_nonneg (R := R) (a := n)
    rw [Semiring.natCast_succ, Semiring.pow_succ]
    grind

theorem geometric (q : R) (p : 0 < q) (n : Nat) :
    (4:R)^n * odds (orbit q (n+1)) ≤ odds (step q) := by
  induction n with
  | zero => rw [Semiring.pow_zero, Semiring.one_mul, orbit, orbit]; grind
  | succ n ih =>
    have a := contract _ (positiveOrbit q p (n+1)) (boundedOrbit q p n)
    have b : (0:R) ≤ 4^n := by
      have g := fourPower (R := R) n
      have k := OrderedRing.natCast_nonneg (R := R) (a := n)
      grind
    have c := OrderedRing.mul_le_mul_of_nonneg_left a b
    rw [Semiring.pow_succ, orbit]
    grind

theorem rate (q : R) (p : 0 < q) (n : Nat) :
    0 ≤ 1-orbit q (n+1) ∧ (4:R)^n * (1-orbit q (n+1)) ≤ odds (step q) := by
  have u := boundedOrbit q p n
  have g := geometric q p n
  have b : (0:R) ≤ 4^n := by
    have h := fourPower (R := R) n
    have k := OrderedRing.natCast_nonneg (R := R) (a := n)
    grind
  have c := OrderedRing.mul_le_mul_of_nonneg_left
    (dominate _ (positiveOrbit q p (n+1))) b
  grind

theorem converges (arch : ∀ x : R, ∃ n : Nat, x < (n:R))
    (q : R) (p : 0 < q) (e : R) (he : 0 < e) :
    ∃ N : Nat, ∀ n ≥ N, 0 ≤ 1 - orbit q n ∧ 1 - orbit q n < e := by
  obtain ⟨N, hN⟩ := arch (odds (step q)/e)
  have a := OrderedRing.mul_lt_mul_of_pos_right hN he
  rw [Field.div_mul_cancel (Preorder.ne_of_gt he)] at a
  refine ⟨N+1, ?_⟩
  intro n hn
  cases n with
  | zero => omega
  | succ n =>
    have t := OrderedRing.natCast_le_natCast_of_le (R := R) N n (by omega)
    have b := fourPower (R := R) n
    have c := OrderedRing.mul_le_mul_of_nonneg_right
      (show (N:R) ≤ 4^n by grind) (Preorder.le_of_lt he)
    obtain ⟨d, f⟩ := rate q p n
    refine ⟨d, ?_⟩
    have k := OrderedRing.natCast_nonneg (R := R) (a := n)
    apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_left (show (0:R) < 4^n by grind)).mp
    grind

theorem ceiling (q : R) (p : 0 < q) : step q ≤ 4*q := by
  have a := clearStep q (by grind)
  have b := OrderedRing.sq_nonneg (a := q)
  have g : (1:R) ≤ (1+q)^2 := by grind
  have d := OrderedRing.mul_le_mul_of_nonneg_left g (Preorder.le_of_lt (positive q p))
  rw [a, Semiring.mul_one] at d
  exact d

theorem finiteGain (q : R) (p : 0 < q) (n : Nat) :
    orbit q n ≤ 4^n * q := by
  induction n with
  | zero => rw [orbit, Semiring.pow_zero, Semiring.one_mul]; grind
  | succ n ih =>
    have h := ceiling _ (positiveOrbit q p n)
    rw [orbit, Semiring.pow_succ]
    grind

theorem noFiniteFloor (n : Nat) (e : R) (he : 0 < e) :
    ∃ q : R, 0 < q ∧ orbit q n < e := by
  have h := fourPower (R := R) n
  have g := OrderedRing.natCast_nonneg (R := R) (a := n)
  have p : (0:R) < 2*4^n := by grind
  let q := e / (2*4^n)
  have c : q * (2*4^n) = e := Field.div_mul_cancel (Preorder.ne_of_gt p)
  have a : 0 < q := by
    apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right p).mp
    grind
  refine ⟨q, a, ?_⟩
  have b := finiteGain q a n
  grind

/-- A uniform quadratic remainder gives the slope also at the boundary point 0. -/
theorem slopeBound (q t : R) (hq : 0 ≤ q) (ht : 0 ≤ t) :
    -8*(t-q)^2 ≤ step t - step q - slope q*(t-q) ∧
    step t - step q - slope q*(t-q) ≤ 8*(t-q)^2 := by
  have a := OrderedRing.sq_nonneg (a := q)
  have b := OrderedRing.sq_nonneg (a := t)
  have c := OrderedRing.mul_nonneg hq a
  have d : 1+q ≤ (1+q)^3 := by grind
  have g : 1+t ≤ (1+t)^2 := by grind
  let D := (1+q)^3 * (1+t)^2
  have l := OrderedRing.mul_le_mul_of_nonneg_right d (OrderedRing.sq_nonneg (a := 1+t))
  have r := OrderedRing.mul_le_mul_of_nonneg_left g (show 0 ≤ 1+q by grind)
  have w := OrderedRing.mul_nonneg ht hq
  have s : 1+t+t*q ≤ D := by unfold D; grind
  have p : 0 < D := by grind
  have f := remainder q t hq ht
  have k := OrderedRing.sq_nonneg (a := t-q)
  constructor
  · have j := OrderedRing.mul_le_mul_of_nonneg_right
      (show -8*D ≤ 4*(t*q-t-2) by grind) k
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
    unfold D at *
    grind
  · have j := OrderedRing.mul_le_mul_of_nonneg_right
      (show 4*(t*q-t-2) ≤ 8*D by grind) k
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
    unfold D at *
    grind
#check read
#print axioms read
#check coeff
#print axioms coeff
#check step
#print axioms step
#check slope
#print axioms slope
#check clearRead
#print axioms clearRead
#check scaled
#print axioms scaled
#check identify
#print axioms identify
#check gain
#print axioms gain
#check offset
#print axioms offset
#check clearStep
#print axioms clearStep
#check discrepancy
#print axioms discrepancy
#check recurrence
#print axioms recurrence
#check positive
#print axioms positive
#check oneError
#print axioms oneError
#check upper
#print axioms upper
#check amplification
#print axioms amplification
#check fixed
#print axioms fixed
#check remainder
#print axioms remainder
#check endpoints
#print axioms endpoints
#check orbit
#print axioms orbit
#check zeroOrbit
#print axioms zeroOrbit
#check positiveOrbit
#print axioms positiveOrbit
#check boundedOrbit
#print axioms boundedOrbit
#check odds
#print axioms odds
#check oddsLaw
#print axioms oddsLaw
#check dominate
#print axioms dominate
#check contract
#print axioms contract
#check fourPower
#print axioms fourPower
#check geometric
#print axioms geometric
#check rate
#print axioms rate
#check converges
#print axioms converges
#check ceiling
#print axioms ceiling
#check finiteGain
#print axioms finiteGain
#check noFiniteFloor
#print axioms noFiniteFloor
#check slopeBound
#print axioms slopeBound

end DoublingRatio
