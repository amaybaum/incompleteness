import Std

open Std Lean.Grind

/- A common prefix with a free later question. All overlap, tail and
   calibration hypotheses concern the delivered laws. No geometry is supplied. -/
namespace CommonPrefix
attribute [local instance] Semiring.natCast

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

variable {X Y : Type}

/-- Closure and integration rules on a specified class of functions.
    The full class is appropriate for finite weighted sums. -/
def Mean (A : (X → R) → Prop) (I : (X → R) → R) : Prop :=
  (∀ f g, A f → A g → A (fun x => f x * g x)) ∧
  (∀ f g, A f → A g → ∀ a b : R,
    A (fun x => a*f x + b*g x) ∧
    I (fun x => a*f x + b*g x) = a*I f + b*I g) ∧
  (∀ f g, A f → A g → (∀ x, f x ≤ g x) → I f ≤ I g)

/-- On a zero-probability branch every conditional yes probability works. -/
theorem branch (h g : R) (a : 0 ≤ g) (b : g ≤ h) :
    (∃ t, 0 ≤ t ∧ t ≤ 1 ∧ h*t = g) ∧ (h = 0 → ∀ t : R, h*t = g) := by
  constructor
  · by_cases z : h = 0
    · exact ⟨0, by grind, by grind, by grind⟩
    · have p : 0 < h := by grind
      have k := Field.div_mul_cancel (x := g) z
      refine ⟨g/h, ?_, ?_, ?_⟩
      · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
        grind
      · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
        grind
      · grind
  · grind

/-- Split the prefix h into yes g and no h−g. -/
theorem product (s r h g : R) (ps : 0 ≤ s) (us : s ≤ 16)
    (pr : 0 ≤ r) (ur : r ≤ 16) (pg : 0 ≤ g) (ug : g ≤ h) :
    s*h*r ≤ 16*(s*g) + 16*(r*h - r*g) := by
  have a := OrderedRing.mul_le_mul_of_nonneg_right ur (OrderedRing.mul_nonneg ps pg)
  have b := OrderedRing.mul_le_mul_of_nonneg_right us
    (OrderedRing.mul_nonneg pr (show 0 ≤ h-g by grind))
  grind

def score (I : (X → R) → R) (s h r : X → R) : R :=
  I (fun x => s x * h x * r x)

theorem compare (A : (X → R) → Prop) (I : (X → R) → R)
    (m : Mean A I) (s r h g : X → R) (goodS : A s) (ar : A r) (ah : A h) (ag : A g)
    (ds : ∀ x, 0 ≤ s x ∧ s x ≤ 16) (dr : ∀ x, 0 ≤ r x ∧ r x ≤ 16)
    (yes : ∀ x, 0 ≤ g x ∧ g x ≤ h x) :
    score I s h r ≤ 16 * I (fun x => s x*g x) +
      16 * (I (fun x => r x*h x) - I (fun x => r x*g x)) := by
  have a := m.1 _ _ goodS ag
  have b := m.1 _ _ ar ah
  have c := m.1 _ _ ar ag
  have d := m.1 _ _ (m.1 _ _ goodS ah) ar
  obtain ⟨e, f⟩ := m.2.1 _ _ b c 1 (-1)
  obtain ⟨u, v⟩ := m.2.1 _ _ a e 16 16
  have w := m.2.2 _ _ d u (by
    intro x
    have k := product _ _ _ _ (ds x).1 (ds x).2 (dr x).1 (dr x).2 (yes x).1 (yes x).2
    grind)
  unfold score
  rw [v, f] at w
  grind

/-- Only these one-sided errors in unconditional probabilities are used.
    At the comparison input the ideal prefix and joint yes agree. -/
def Trials (A : (X → R) → Prop) (I : (X → R) → R)
    (s h : X → R) (K g : Y → X → R) (T P : Y → R) (p e : R) : Prop :=
  A s ∧ A h ∧ (∀ x, 0 ≤ s x ∧ s x ≤ 16) ∧
  ∀ y, A (K y) ∧ A (g y) ∧ (∀ x, 0 ≤ K y x ∧ K y x ≤ 16) ∧
    (∀ x, 0 ≤ g y x ∧ g y x ≤ h x) ∧
    I (fun x => s x*g y x) ≤ p*T y + e ∧
    I (fun x => K y x*h x) ≤ P y + e ∧
    P y ≤ I (fun x => K y x*g y x) + e

theorem threeErrors {A : (X → R) → Prop} {I : (X → R) → R}
    {s h : X → R} {K g : Y → X → R} {T P : Y → R} {p e : R}
    (m : Mean A I) (a : Trials A I s h K g T P p e) (y : Y) :
    score I s h (K y) ≤ 16*(p*T y + 3*e) := by
  obtain ⟨goodS, ah, ds, tests⟩ := a
  obtain ⟨ar, ag, dr, yes, u, v, w⟩ := tests y
  have b := compare _ _ m s (K y) h (g y) goodS ar ah ag ds dr yes
  grind

/-- The setting average concerns overlap scores alone. Joint measurability
    in the setting of the individual responses is unnecessary here. -/
theorem average {A : (X → R) → Prop} {I : (X → R) → R}
    {s h : X → R} {K g : Y → X → R} {T P : Y → R} {p e : R}
    (m : Mean A I) (a : Trials A I s h K g T P p e)
    {D : (Y → R) → Prop} {J : (Y → R) → R} (n : Mean D J)
    (one : D (fun _ => 1)) (unit : J (fun _ => 1) = 1) (target : D T)
    (valid : D (fun y => score I s h (K y))) :
    J (fun y => score I s h (K y)) ≤ 16*(p*J T + 3*e) := by
  obtain ⟨d, f⟩ := n.2.1 _ _ target one (16*p) (48*e)
  have b := n.2.2 _ _ valid d (by
    intro y
    have k := threeErrors m a y
    grind)
  rw [f, unit] at b
  grind

/-- Finite choices can carry arbitrary nonnegative weights. -/
def weighted (f : Y → R) : List (R × Y) → R
  | [] => 0
  | (w,y)::ys => w*f y + weighted f ys

theorem finiteMean (ys : List (R × Y)) (weights : ∀ w y, (w,y) ∈ ys → 0 ≤ w) :
    Mean (fun _ => True) (fun f => weighted f ys) := by
  refine ⟨fun _ _ _ _ => trivial, ?_, ?_⟩
  · intro f g _ _ a b
    refine ⟨trivial, ?_⟩
    clear weights
    induction ys with
    | nil => simp only [weighted]; grind
    | cons head ys ih =>
      obtain ⟨w,y⟩ := head
      simp only [weighted]
      grind
  · intro f g _ _ h
    induction ys with
    | nil => simp only [weighted]; grind
    | cons head ys ih =>
      obtain ⟨w,y⟩ := head
      have a := weights w y (by simp)
      have b := OrderedRing.mul_le_mul_of_nonneg_left (h y) a
      have c := ih (fun u v k => weights u v (by simp [k]))
      simp only [weighted]
      grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem zeroMean {A : (X → R) → Prop} {I : (X → R) → R}
    (m : Mean A I) (h : X → R) (a : A h) : A (fun _ => 0) ∧ I (fun _ => 0) = 0 := by
  have b := m.2.1 _ _ a a 0 0
  simpa only [Semiring.zero_mul, Semiring.add_zero] using b

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- For a finite menu, moving the setting sum inside the observation integral
    needs no interchange assumption. -/
theorem finiteExchange {A : (X → R) → Prop} {I : (X → R) → R}
    (m : Mean A I) (s h : X → R) (K : Y → X → R) (goodS : A s) (ah : A h)
    (ak : ∀ y, A (K y)) (ys : List (R × Y)) :
    A (fun x => weighted (fun y => K y x) ys) ∧
    weighted (fun y => score I s h (K y)) ys =
      score I s h (fun x => weighted (fun y => K y x) ys) := by
  induction ys with
  | nil =>
    obtain ⟨a, b⟩ := zeroMean m h ah
    simp only [weighted, score, Semiring.mul_zero, a, b, and_self]
  | cons head ys ih =>
    obtain ⟨w,y⟩ := head
    have a := (m.2.1 _ _ (ak y) ih.1 w 1).1
    have c := m.1 _ _ goodS ah
    have b := (m.2.1 _ _ (m.1 _ _ c (ak y)) (m.1 _ _ c ih.1) w 1).2
    simp only [Semiring.one_mul] at a b
    refine ⟨a, ?_⟩
    rw [weighted, ih.2]
    unfold score
    rw [← b]
    congr 1
    funext x
    simp only [weighted]
    grind

/-- A uniform partition of [0, n*t] with a lower mass estimate at each right endpoint. -/
theorem grid (M : R → R) (z t : R) (ht : 0 ≤ t) (zero : M 0 = 0)
    (inc : ∀ a b, 0 ≤ a → 0 ≤ b → M a + b*(z-16*(a+b)^2) ≤ M (a+b))
    (n : Nat) :
    let d := (n:R)*t
    6*d*z - 16*d*(d+t)*(2*d+t) ≤ 6*M d := by
  induction n with
  | zero =>
    simp only [Semiring.natCast_zero, Semiring.zero_mul, zero]
    grind
  | succ n ih =>
    have a := inc ((n:R)*t) t
      (OrderedRing.mul_nonneg OrderedRing.natCast_nonneg ht) ht
    simp only [Semiring.natCast_succ, Semiring.right_distrib, Semiring.one_mul]
    grind

theorem finiteTail (M : R → R) (z d : R) (hd : 0 ≤ d) (zero : M 0 = 0)
    (inc : ∀ a b, 0 ≤ a → 0 ≤ b → M a + b*(z-16*(a+b)^2) ≤ M (a+b))
    (n : Nat) :
    ((n:R)+1) * (3*d*z - 16*d^3 - 3*M d) ≤ 32*d^3 := by
  let t := d / ((n:R)+1)
  have a := OrderedRing.natCast_nonneg (R := R) (a := n)
  have p : 0 < (n:R)+1 := by grind
  have b : t*((n:R)+1) = d := Field.div_mul_cancel (Preorder.ne_of_gt p)
  have c : ((n+1:Nat):R)*t = d := by rw [Semiring.natCast_succ]; grind
  have ht : 0 ≤ t := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
    grind
  have h := grid M z t ht zero inc (n+1)
  rw [c] at h
  have k : t ≤ d := by
    have q := OrderedRing.mul_nonneg ht a
    grind
  have g := OrderedRing.mul_le_mul_of_nonneg_right k (OrderedRing.mul_nonneg hd ht)
  have u : 3*d*z - 16*d^3 - 3*M d ≤ 32*d^2*t := by grind
  have v := OrderedRing.mul_le_mul_of_nonneg_left u (Preorder.le_of_lt p)
  have w : ((n:R)+1)*(32*d^2*t) = 32*d^3 := by grind
  rw [w] at v
  exact v

/-- Infinite refinement requires the Archimedean hypothesis. -/
theorem sharpTail (arch : ∀ x : R, ∃ n : Nat, x < (n:R))
    (M : R → R) (z d : R) (hd : 0 ≤ d) (zero : M 0 = 0)
    (inc : ∀ a b, 0 ≤ a → 0 ≤ b → M a + b*(z-16*(a+b)^2) ≤ M (a+b)) :
    3*d*z - 16*d^3 ≤ 3*M d := by
  by_cases p : 0 < 3*d*z - 16*d^3 - 3*M d
  · obtain ⟨n, a⟩ := arch ((32*d^3)/(3*d*z - 16*d^3 - 3*M d))
    have b := OrderedRing.mul_lt_mul_of_pos_right a p
    rw [Field.div_mul_cancel (Preorder.ne_of_gt p)] at b
    have c := finiteTail M z d hd zero inc n
    grind
  · grind

section Tails
variable [DecidableLE R]

def low (u d : R) : R := if u ≤ d then 1 else 0

def clip (u d : R) : R := if u ≤ d then u else d

theorem slice (s h u a b : R) (ps : 0 ≤ s) (ph : 0 ≤ h) (uh : h ≤ 1)
    (pb : 0 ≤ b) :
    s*h*clip u a + b*(s*h - s*low u (a+b)) ≤ s*h*clip u (a+b) := by
  unfold clip low
  have q := OrderedRing.mul_nonneg ps ph
  have k := OrderedRing.mul_le_mul_of_nonneg_left uh ps
  have l := OrderedRing.mul_le_mul_of_nonneg_left k pb
  split
  · rename_i p
    rw [if_pos (show u ≤ a+b by grind), if_pos (show u ≤ a+b by grind)]
    grind
  · split
    · rename_i p
      have t := OrderedRing.mul_le_mul_of_nonneg_left (show a ≤ u by grind) q
      grind
    · grind

def Tail (A : (X → R) → Prop) (I : (X → R) → R) (s h u : X → R) : Prop :=
  A u ∧ (∀ x, 0 ≤ u x) ∧ (∀ x, 0 ≤ h x ∧ h x ≤ 1) ∧
  ∀ d : R, 0 ≤ d → A (fun x => low (u x) d) ∧ A (fun x => clip (u x) d) ∧
    I (fun x => s x * low (u x) d) ≤ 16*d^2

theorem massLower {A : (X → R) → Prop} {I : (X → R) → R}
    {s h u : X → R} (m : Mean A I) (goodS : A s) (ah : A h)
    (ps : ∀ x, 0 ≤ s x) (tail : Tail A I s h u)
    (arch : ∀ x : R, ∃ n : Nat, x < (n:R)) (d : R) (hd : 0 ≤ d) :
    3*d*I (fun x => s x*h x) - 16*d^3 ≤ 3*score I s h u := by
  obtain ⟨au, pu, ph, cuts⟩ := tail
  let M := fun a => score I s h (fun x => clip (u x) a)
  have zero : M 0 = 0 := by
    have v : (fun x => clip (u x) 0) = (fun _ => 0) := by
      funext x
      have q := pu x
      unfold clip
      split <;> grind
    unfold M score
    rw [v]
    simp only [Semiring.mul_zero]
    exact (zeroMean m h ah).2
  have c := m.1 _ _ goodS ah
  have inc : ∀ a b, 0 ≤ a → 0 ≤ b →
      M a + b*(I (fun x => s x*h x)-16*(a+b)^2) ≤ M (a+b) := by
    intro a b pa pb
    obtain ⟨small, large, bound⟩ := cuts (a+b) (by grind)
    have f := m.1 _ _ goodS small
    have l := m.1 _ _ c (cuts a pa).2.1
    have r := m.1 _ _ c large
    obtain ⟨j, k⟩ := m.2.1 _ _ c f 1 (-1)
    obtain ⟨w, y⟩ := m.2.1 _ _ l j 1 b
    have q := m.2.2 _ _ w r (by
      intro x
      have t := slice _ _ (u x) a b (ps x) (ph x).1 (ph x).2 pb
      grind)
    rw [y, k] at q
    have g := OrderedRing.mul_le_mul_of_nonneg_left bound pb
    unfold M score
    grind
  have v := sharpTail arch M _ d hd zero inc
  have w := m.2.2 _ _ (m.1 _ _ c (cuts d hd).2.1) (m.1 _ _ c au) (by
    intro x
    apply OrderedRing.mul_le_mul_of_nonneg_left _
      (OrderedRing.mul_nonneg (ps x) (ph x).1)
    unfold clip
    split <;> grind)
  unfold M score at v
  unfold score
  grind

omit [DecidableLE R] in
theorem cover {A : (X → R) → Prop} {I : (X → R) → R}
    {s h u v : X → R} (m : Mean A I) (goodS : A s) (ah : A h) (au : A u) (av : A v)
    (ps : ∀ x, 0 ≤ s x) (ph : ∀ x, 0 ≤ h x) (bound : ∀ x, u x ≤ 3*v x) :
    score I s h u ≤ 3*score I s h v := by
  have c := m.1 _ _ goodS ah
  have f := m.1 _ _ c av
  obtain ⟨a, b⟩ := m.2.1 _ _ f f 3 0
  have w := m.2.2 _ _ (m.1 _ _ c au) a (by
    intro x
    have k := OrderedRing.mul_le_mul_of_nonneg_left (bound x)
      (OrderedRing.mul_nonneg (ps x) (ph x))
    grind)
  rw [b] at w
  unfold score
  grind

/-- Integration order is an explicit input here, supplied by finiteExchange
    in the finite case. The overlap lower bound is a separate hypothesis. -/
theorem necessary {A : (X → R) → Prop} {I : (X → R) → R}
    {s h u : X → R} {K g : Y → X → R} {T P : Y → R} {p e : R}
    (m : Mean A I) (a : Trials A I s h K g T P p e)
    {D : (Y → R) → Prop} {J : (Y → R) → R} (n : Mean D J)
    (one : D (fun _ => 1)) (unit : J (fun _ => 1) = 1) (target : D T)
    (valid : D (fun y => score I s h (K y)))
    (mass : p-e ≤ I (fun x => s x*h x)) (tail : Tail A I s h u)
    (density : A (fun x => J (fun y => K y x)))
    (swap : J (fun y => score I s h (K y)) = score I s h (fun x => J (fun y => K y x)))
    (overlap : ∀ x, u x ≤ 3*J (fun y => K y x))
    (arch : ∀ x : R, ∃ k : Nat, x < (k:R)) (d : R) (hd : 0 ≤ d) :
    3*d*(p-e) - 16*d^3 ≤ 144*(p*J T + 3*e) := by
  have ps := fun x => (a.2.2.1 x).1
  have ph := fun x => (tail.2.2.1 x).1
  have l := massLower m a.1 a.2.1 ps tail arch d hd
  have b := cover m a.1 a.2.1 tail.1 density ps ph overlap
  have w := average m a n one unit target valid
  have q := OrderedRing.mul_le_mul_of_nonneg_left mass hd
  rw [swap] at w
  grind

theorem finiteNecessary {A : (X → R) → Prop} {I : (X → R) → R}
    {s h u : X → R} {K g : Y → X → R} {T P : Y → R} {p e : R}
    (m : Mean A I) (a : Trials A I s h K g T P p e)
    (ys : List (R × Y)) (weights : ∀ w y, (w,y) ∈ ys → 0 ≤ w)
    (unit : weighted (fun _ => 1) ys = 1)
    (mass : p-e ≤ I (fun x => s x*h x)) (tail : Tail A I s h u)
    (overlap : ∀ x, u x ≤ 3*weighted (fun y => K y x) ys)
    (arch : ∀ x : R, ∃ k : Nat, x < (k:R)) (d : R) (hd : 0 ≤ d) :
    3*d*(p-e) - 16*d^3 ≤ 144*(p*weighted T ys + 3*e) := by
  obtain ⟨density, swap⟩ := finiteExchange m s h K a.1 a.2.1
    (fun y => (a.2.2.2 y).1) ys
  exact necessary m a (finiteMean ys weights) trivial unit trivial trivial
    mass tail density swap overlap arch d hd

end Tails

/-- Optimizing at four times d equal to the nonnegative root of p−e. -/
theorem root (p e t r : R) (pr : 0 ≤ r) (hr : r^2 = p-e)
    (bounds : ∀ d : R, 0 ≤ d → 3*d*(p-e) - 16*d^3 ≤ 144*(p*t + 3*e)) :
    r^3 ≤ 288*(p*t + 3*e) := by
  have c := Field.div_mul_cancel (x := r) (show (4:R) ≠ 0 by grind)
  have a := bounds (r/4) (by grind)
  have k : 64*(r/4)^3 = r^3 := by grind
  have b : 4*(r/4)*(p-e) = r^3 := by grind
  grind

/-- A direct necessary-test failure. No square root operation is needed. -/
theorem conflict (p e t d T : R) (pp : 0 < p) (pt : 0 < t)
    (coarse : 64*e ≤ p) (accurate : 4*e ≤ p*t)
    (above : 2500*t ≤ d) (ref : 16*d^2 = p) (small : T ≤ 32*t) :
    144*(p*T + 3*e) < 3*d*(p-e) - 16*d^3 := by
  have pd : 0 ≤ d := by grind
  have a := OrderedRing.mul_le_mul_of_nonneg_left small (Preorder.le_of_lt pp)
  have b := OrderedRing.mul_pos pp pt
  have c := OrderedRing.mul_le_mul_of_nonneg_right above (Preorder.le_of_lt pp)
  have f := OrderedRing.mul_le_mul_of_nonneg_left coarse pd
  have g : 16*d^3 = p*d := by grind
  grind

/-- In the supplied sixteen-use scalar regime the target average must
    exceed 32 times t if all the inequalities hold. -/
theorem sixteen (p e t T : R) (hp : 5^16*p = 1) (ht : 4^16*t = 1)
    (he : 4*e ≤ p*t) (bounds : ∀ d : R, 0 ≤ d →
      3*d*(p-e) - 16*d^3 ≤ 144*(p*T + 3*e)) : 32*t < T := by
  have p16 : (5:R)^16 = 152587890625 := by grind
  have t16 : (4:R)^16 = 4294967296 := by grind
  rw [p16] at hp
  rw [t16] at ht
  have pp : 0 < p := by grind
  have pt : 0 < t := by grind
  have g := OrderedRing.mul_le_mul_of_nonneg_left (show 16*t ≤ 1 by grind)
    (Preorder.le_of_lt pp)
  let d : R := 1/1562500
  have c : d*1562500 = 1 := Field.div_mul_cancel (by grind)
  have u : 2500*t ≤ d := by grind
  have v : 16*d^2 = p := by grind
  have h := bounds d (by grind)
  by_cases w : T ≤ 32*t
  · have f := conflict p e t d T pp pt (by grind) he u v w
    grind
  · grind

/-- On the target coordinate x, the overlap T is the normalized lower weight. -/
theorem targetBounds (x t T : R) (hx : 0 ≤ x) (ux : x ≤ 1) (pt : 0 < t)
    (eq : T*(x+t*(1-x)) = t*(1-x)) : 0 ≤ T ∧ T ≤ 1 ∧ T*x ≤ t := by
  have a := OrderedRing.mul_nonneg (Preorder.le_of_lt pt) (show 0 ≤ 1-x by grind)
  have d : 0 < x+t*(1-x) := by
    by_cases h : x = 0 <;> grind
  have p : 0 ≤ T := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right d).mp
    grind
  have q : T ≤ 1 := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right d).mp
    grind
  have b := OrderedRing.mul_nonneg p a
  have c := OrderedRing.mul_nonneg (Preorder.le_of_lt pt) hx
  grind

/-- Each interval splitting at 3a/2 costs at most 5t/6. -/
theorem dyadic (M : R → R) (t : R) (pt : 0 < t) (base : M t ≤ t)
    (inc : ∀ a b, 0 < a → a ≤ b → b ≤ 1 → a*(M b - M a) ≤ t*(b-a))
    (n : Nat) (hu : 2^n*t ≤ 1) : 6*M (2^n*t) ≤ (6+5*(n:R))*t := by
  induction n with
  | zero =>
    rw [Semiring.natCast_zero, Semiring.pow_zero, Semiring.one_mul]
    grind
  | succ n ih =>
    have k : 2^(n+1)*t = 2*(2^n*t) := by rw [Semiring.pow_succ]; grind
    rw [k] at hu ⊢
    let a := 2^n*t
    have pa : 0 < a := by
      have twos : ∀ j : Nat, (0:R) < 2^j := by
        intro j
        induction j with
        | zero => rw [Semiring.pow_zero]; grind
        | succ j hj =>
          rw [Semiring.pow_succ]
          exact OrderedRing.mul_pos hj (by grind)
      exact OrderedRing.mul_pos (twos n) pt
    let b := 3*a/2
    have hb : b*2 = 3*a := Field.div_mul_cancel (by grind)
    have f := inc a b pa (by grind) (by grind)
    have g := inc b (2*a) (by grind) (by grind) hu
    have l : 2*(M b-M a) ≤ t := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pa).mp
      have z : 2*t*b = 3*t*a := by grind
      grind
    have r : 3*(M (2*a)-M b) ≤ t := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left pa).mp
      have z : 2*t*b = 3*t*a := by grind
      have w : 2*b*(M (2*a)-M b) = 3*a*(M (2*a)-M b) := by grind
      grind
    have u := ih (by grind)
    rw [Semiring.natCast_succ]
    grind

/-- For any finite menu, a supplied nonnegative shortfall r satisfying
    d ≤ weighted density + r gives a direct necessary inequality.
    This needs no uniform setting law, quadratic tail or Archimedean hypothesis. -/
theorem finiteScreen {A : (X → R) → Prop} {I : (X → R) → R}
    {s h : X → R} {K g : Y → X → R} {T P : Y → R} {p e : R}
    (m : Mean A I) (a : Trials A I s h K g T P p e)
    (ys : List (R × Y)) (weights : ∀ w y, (w,y) ∈ ys → 0 ≤ w)
    (unit : weighted (fun _ => 1) ys = 1)
    (mass : p-e ≤ I (fun x => s x*h x)) (prob : ∀ x, 0 ≤ h x ∧ h x ≤ 1)
    (d : R) (hd : 0 ≤ d) (r : X → R) (good : A r)
    (shortfall : ∀ x, 0 ≤ r x ∧ d ≤ weighted (fun y => K y x) ys + r x) :
    d*(p-e) ≤ 16*(p*weighted T ys + 3*e) + I (fun x => s x*r x) := by
  obtain ⟨density, swap⟩ := finiteExchange m s h K a.1 a.2.1
    (fun y => (a.2.2.2 y).1) ys
  have b := average m a (finiteMean ys weights) trivial unit trivial trivial
  rw [swap] at b
  have f := m.1 _ _ a.1 a.2.1
  obtain ⟨l, k⟩ := m.2.1 _ _ f f d 0
  obtain ⟨w, z⟩ := m.2.1 _ _ (m.1 _ _ f density) (m.1 _ _ a.1 good) 1 1
  have j := m.2.2 _ _ l w (by
    intro x
    have ps := (a.2.2.1 x).1
    have t := OrderedRing.mul_le_mul_of_nonneg_left (shortfall x).2
      (OrderedRing.mul_nonneg ps (prob x).1)
    have v := OrderedRing.mul_le_mul_of_nonneg_left (prob x).2
      (OrderedRing.mul_nonneg ps (shortfall x).1)
    grind)
  rw [k, z] at j
  unfold score at b
  have u := OrderedRing.mul_le_mul_of_nonneg_left mass hd
  grind

variable [DecidableLE R]

/-- Only a uniform scalar marginal of the setting average is used. -/
def Uniform (D : (Y → R) → Prop) (J : (Y → R) → R) (x : Y → R) : Prop :=
  (∀ y, 0 ≤ x y ∧ x y ≤ 1) ∧ ∀ d, 0 ≤ d → d ≤ 1 →
    D (fun y => low (x y) d) ∧ J (fun y => low (x y) d) = d

theorem interval (x t T a b : R) (p : 0 ≤ T) (bound : T*x ≤ t) (le : a ≤ b) :
    a*(T*low x b) + (-a)*(T*low x a) ≤ t*low x b + (-t)*low x a := by
  unfold low
  by_cases h : x ≤ a
  · rw [if_pos h, if_pos (show x ≤ b by grind)]
    grind
  · rw [if_neg h]
    split
    · have u := OrderedRing.mul_le_mul_of_nonneg_left (show a ≤ x by grind) p
      grind
    · grind

theorem targetAverage {D : (Y → R) → Prop} {J : (Y → R) → R} (n : Mean D J)
    {x T : Y → R} (u : Uniform D J x) (a : D T) (t : R) (ht : 4^16*t = 1)
    (eq : ∀ y, T y*(x y+t*(1-x y)) = t*(1-x y)) : J T ≤ 32*t := by
  have p16 : (4:R)^16 = 4294967296 := by grind
  have p32 : (2:R)^32 = 4294967296 := by grind
  have pt : 0 < t := by grind
  have ut : t ≤ 1 := by grind
  have target := fun y => targetBounds _ _ _ (u.1 y).1 (u.1 y).2 pt (eq y)
  let M := fun d => J (fun y => T y*low (x y) d)
  have base : M t ≤ t := by
    obtain ⟨h, g⟩ := u.2 t (Preorder.le_of_lt pt) ut
    have q := n.2.2 _ _ (n.1 _ _ a h) h (by
      intro y
      have v := (target y).2.1
      unfold low
      split <;> grind)
    unfold M
    rw [g] at q
    exact q
  have inc : ∀ b c, 0 < b → b ≤ c → c ≤ 1 → b*(M c - M b) ≤ t*(c-b) := by
    intro b c pb bc uc
    obtain ⟨l, s⟩ := u.2 b (Preorder.le_of_lt pb) (by grind)
    obtain ⟨r, w⟩ := u.2 c (by grind) uc
    obtain ⟨k, f⟩ := n.2.1 _ _ (n.1 _ _ a r) (n.1 _ _ a l) b (-b)
    obtain ⟨v, g⟩ := n.2.1 _ _ r l t (-t)
    have q := n.2.2 _ _ k v
      (fun y => interval _ _ _ _ _ (target y).1 (target y).2.2 bc)
    rw [f, g, s, w] at q
    unfold M
    grind
  have val : 2^32*t = 1 := by grind
  have h := dyadic M t pt base inc 32 (by grind)
  rw [val] at h
  have same : M 1 = J T := by
    unfold M
    congr 1
    funext y
    unfold low
    rw [if_pos (u.1 y).2, Semiring.mul_one]
  rw [same] at h
  grind

/-- The obstruction retains each input-law and averaging assumption.
    In particular, uniformity and overlap are independent hypotheses. -/
theorem obstruction {A : (X → R) → Prop} {I : (X → R) → R}
    {s h u : X → R} {K g : Y → X → R} {x T P : Y → R} {p e t : R}
    (m : Mean A I) {D : (Y → R) → Prop} {J : (Y → R) → R} (n : Mean D J)
    (one : D (fun _ => 1)) (unit : J (fun _ => 1) = 1) (target : D T)
    (valid : D (fun y => score I s h (K y)))
    (mass : p-e ≤ I (fun z => s z*h z)) (tail : Tail A I s h u)
    (density : A (fun z => J (fun y => K y z)))
    (swap : J (fun y => score I s h (K y)) = score I s h (fun z => J (fun y => K y z)))
    (overlap : ∀ z, u z ≤ 3*J (fun y => K y z))
    (arch : ∀ a : R, ∃ k : Nat, a < (k:R))
    (hp : 5^16*p = 1) (ht : 4^16*t = 1) (he : 4*e ≤ p*t)
    (uniform : Uniform D J x) (eq : ∀ y, T y*(x y+t*(1-x y)) = t*(1-x y)) :
    ¬ Trials A I s h K g T P p e := by
  intro a
  have upper := targetAverage n uniform target t ht eq
  have lower := sixteen p e t (J T) hp ht he
    (necessary m a n one unit target valid mass tail density swap overlap arch)
  exact Preorder.not_ge_of_lt lower upper
#check Mean
#print axioms Mean
#check branch
#print axioms branch
#check product
#print axioms product
#check score
#print axioms score
#check compare
#print axioms compare
#check Trials
#print axioms Trials
#check threeErrors
#print axioms threeErrors
#check average
#print axioms average
#check weighted
#print axioms weighted
#check finiteMean
#print axioms finiteMean
#check zeroMean
#print axioms zeroMean
#check finiteExchange
#print axioms finiteExchange
#check grid
#print axioms grid
#check finiteTail
#print axioms finiteTail
#check sharpTail
#print axioms sharpTail
#check low
#print axioms low
#check clip
#print axioms clip
#check slice
#print axioms slice
#check Tail
#print axioms Tail
#check massLower
#print axioms massLower
#check cover
#print axioms cover
#check necessary
#print axioms necessary
#check finiteNecessary
#print axioms finiteNecessary
#check root
#print axioms root
#check conflict
#print axioms conflict
#check sixteen
#print axioms sixteen
#check targetBounds
#print axioms targetBounds
#check dyadic
#print axioms dyadic
#check finiteScreen
#print axioms finiteScreen
#check Uniform
#print axioms Uniform
#check interval
#print axioms interval
#check targetAverage
#print axioms targetAverage
#check obstruction
#print axioms obstruction

end CommonPrefix
