import Std

open Std Lean.Grind

/- An index is an entire test, including preparation, policy and event.
   A single parameter chooses a strategy (or a replacement) for every index. -/
namespace CausalSubstitution

variable {R I J K M : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

/-- Uniform distance certificate on the chosen tests. -/
def Fits (u v : I → R) (d : R) : Prop :=
  0 ≤ d ∧ ∀ i, u i ≤ v i + d ∧ v i ≤ u i + d

/-- A lower bound, without a minimizing strategy. -/
def Floor (B : K → I → R) (T : I → R) (b : R) : Prop :=
  ∀ k d, Fits (B k) T d → b ≤ d

/-- Uniform approximation from the base family, allowing arbitrary slack. -/
def Near (B : K → I → R) (A : I → R) (d : R) : Prop :=
  ∀ a, 0 < a → ∃ k, Fits (B k) A (d+a)

/-- Infimum of feasible uniform radii. -/
def Radius (B : K → I → R) (T : I → R) (r : R) : Prop :=
  Floor B T r ∧ ∀ b, Floor B T b → b ≤ r

theorem selfFit (u : I → R) : Fits u u 0 := by
  exact ⟨by grind, fun i => by grind⟩

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem reverseFit {u v : I → R} {d : R} (h : Fits u v d) : Fits v u d := by
  exact ⟨h.1, fun i => ⟨(h.2 i).2, (h.2 i).1⟩⟩

theorem weaken {u v : I → R} {d e : R} (h : Fits u v d) (l : d ≤ e) :
    Fits u v e := by
  refine ⟨by have := h.1; grind, fun i => ?_⟩
  have := h.2 i
  grind

/-- The sum of losses may be bounded jointly before taking the supremum. -/
theorem pointwise {u v w : I → R} {d e : I → R} {c : R} (n : 0 ≤ c)
    (f : ∀ i, u i ≤ v i + d i ∧ v i ≤ u i + d i)
    (g : ∀ i, v i ≤ w i + e i ∧ w i ≤ v i + e i)
    (h : ∀ i, d i + e i ≤ c) : Fits u w c := by
  refine ⟨n, fun i => ?_⟩
  have := f i
  have := g i
  have := h i
  grind

theorem triangle {u v w : I → R} {d e : R} (f : Fits u v d) (g : Fits v w e) :
    Fits u w (d+e) := by
  apply pointwise (v := v) (d := fun _ => d) (e := fun _ => e)
  · have := f.1
    have := g.1
    grind
  · exact f.2
  · exact g.2
  · exact fun _ => Std.le_refl _

/-- A target-independent characterization of uniform approximation.
    The reverse implication uses the actual record family as target. -/
theorem everyTarget {B : K → I → R} {A : I → R} {d : R} :
    Near B A d ↔ ∀ T e b, Fits A T e → Floor B T b → b ≤ d+e := by
  constructor
  · intro h T e b f l
    apply Classical.byContradiction
    intro z
    have ha : 0 < (b-d-e)/2 := by grind
    obtain ⟨k, kf⟩ := h _ ha
    have := l k _ (triangle kf f)
    grind
  · intro all a ha
    apply Classical.byContradiction
    intro z
    have l : Floor B A (d+a) := by
      intro k r fit
      apply Classical.byContradiction
      intro small
      exact z ⟨k, weaken fit (by grind)⟩
    have := all A 0 (d+a) (selfFit A) l
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem radiusNonneg {B : K → I → R} {T : I → R} {r : R}
    (h : Radius B T r) : 0 ≤ r :=
  h.2 0 (fun _ _ f => f.1)

theorem radiusIff {B : K → I → R} {T : I → R} {r d : R}
    (h : Radius B T r) : Near B T d ↔ r ≤ d := by
  constructor
  · intro near
    have := everyTarget.mp near T 0 r (selfFit T) h.1
    grind
  · intro small a ha
    apply Classical.byContradiction
    intro z
    have l : Floor B T (d+a) := by
      intro k s fit
      apply Classical.byContradiction
      intro bad
      exact z ⟨k, weaken fit (by grind)⟩
    have := h.2 _ l
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Pull a record test back to a bounded input test. -/
theorem processing {u v : J → R} {d : R} (h : Fits u v d) (pull : I → J) :
    Fits (fun i => u (pull i)) (fun i => v (pull i)) d :=
  ⟨h.1, fun i => h.2 (pull i)⟩

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Keeping the original input makes the lift isometric on test radii
    whenever all old tests can be pulled back unchanged. -/
theorem keeping {u v : J → R} {d : R} (lift : I → J) (proj : J → I)
    (left : ∀ j, lift (proj j) = j) :
    Fits (fun i => u (lift i)) (fun i => v (lift i)) d ↔ Fits u v d := by
  constructor
  · intro h
    refine ⟨h.1, fun j => ?_⟩
    simpa only [left] using h.2 (proj j)
  · exact fun h => processing h lift

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
/-- Restricting the permitted reconstructions can only increase the radius. -/
theorem restriction {U : M → I → R} {V : K → I → R} {T : I → R} {u v : R}
    (hu : Radius U T u) (hv : Radius V T v) (inc : ∀ k, ∃ m, U m = V k) :
    u ≤ v := by
  apply hv.2
  intro k d f
  obtain ⟨m, eq⟩ := inc k
  exact hu.1 m d (eq.symm ▸ f)

/-- Base closure for a single replacement suffices, with an explicit price. -/
theorem substitute {B : K → I → R} {T A U : I → R} {b e d c : R}
    (floor : Floor B T b) (fit : Fits A T e) (replay : Near B U c)
    (gap : Fits U A d) : b ≤ c+d+e := by
  have := everyTarget.mp replay T _ b (triangle gap fit) floor
  grind

/-- Heterogeneous event losses with one common simulator. -/
theorem localized {B : K → I → R} {T A U : I → R} {b c s : R}
    {d e : I → R} (floor : Floor B T b) (replay : Near B U c) (ns : 0 ≤ s)
    (hu : ∀ i, U i ≤ A i + d i ∧ A i ≤ U i + d i)
    (ha : ∀ i, A i ≤ T i + e i ∧ T i ≤ A i + e i)
    (bound : ∀ i, d i + e i ≤ s) : b ≤ c+s :=
  everyTarget.mp replay T s b (pointwise ns hu ha bound) floor

/-- Worst-case loss at the actual output, then at the full input.
    U ranges over common reconstructions. The same pull works for all. -/
theorem missing {B : K → I → R} {T : I → R} {P : J → R} {U : M → J → R}
    {b e c out inp : R} (pull : I → J)
    (floor : Floor B T b) (fit : Fits (fun i => P (pull i)) T e)
    (replay : ∀ m, Near B (fun i => U m (pull i)) c)
    (ro : Radius (fun m i => U m (pull i)) (fun i => P (pull i)) out)
    (ri : Radius U P inp) :
    0 ≤ out ∧ b-e-c ≤ out ∧ out ≤ inp := by
  refine ⟨radiusNonneg ro, ro.2 _ ?_, ri.2 _ ?_⟩
  · intro m d gap
    have := substitute floor fit (replay m) gap
    grind
  · exact fun m d f => ro.1 m d (processing f pull)

/-- Changing marginal, target and substitution budget simultaneously. -/
theorem calibrated {B : K → I → R} {T S : I → R}
    {P V U : J → R} {b e c a l d : R} (pull : I → J)
    (floor : Floor B T b) (fit : Fits (fun i => P (pull i)) S e)
    (target : Fits S T a) (replay : Near B (fun i => U (pull i)) c)
    (marginal : Fits U V l) (extra : Fits V P d) :
    b ≤ c+l+d+e+a := by
  have := substitute floor (triangle fit target) replay (processing (triangle marginal extra) pull)
  grind

section BoundedTests

attribute [local instance] Semiring.natCast
variable {X : Type} [DecidableLE R]

/-- Rules on a class of integrable functions. The last clause is the
    comparison of expectations under a pointwise affine inequality. -/
def Mean (A : (X → R) → Prop) (P : (X → R) → R) : Prop :=
  A (fun _ => 0) ∧ P (fun _ => 0) = 0 ∧
  ∀ f g, A f → A g →
    A (fun x => f x+g x) ∧ P (fun x => f x+g x) = P f + P g ∧
    ∀ a b c : R, (∀ x, a*f x ≤ b*g x+c) → a*P f ≤ b*P g+c

def cut (x : R) (k : Nat) : R := if (k:R) + 1 ≤ x then 1 else 0

def stair (x : R) : Nat → R
  | 0 => 0
  | n+1 => stair x n + cut x n

theorem approximate (x : R) (pos : 0 ≤ x) (n : Nat) :
    stair x n ≤ x ∧ ((n:R) ≤ x → stair x n = (n:R)) ∧
    (x ≤ (n:R) → x ≤ stair x n + 1) := by
  induction n with
  | zero =>
    simp only [stair, Semiring.natCast_zero]
    grind
  | succ n ih =>
    simp only [stair, cut, Semiring.natCast_succ]
    split <;> grind

theorem stack {A : (X → R) → Prop} {P Q : (X → R) → R}
    (p : Mean A P) (q : Mean A Q) (f : X → R) (d : R)
    (n : Nat) (h : ∀ k, k < n → A (fun x => cut (f x) k) ∧
        P (fun x => cut (f x) k) ≤ Q (fun x => cut (f x) k) + d) :
    A (fun x => stair (f x) n) ∧
      P (fun x => stair (f x) n) ≤ Q (fun x => stair (f x) n) + (n:R)*d := by
  induction n with
  | zero =>
    simp only [stair, Semiring.natCast_zero, Semiring.zero_mul, Semiring.add_zero,
      p.1, p.2.1, q.2.1, Std.le_refl, and_self]
  | succ n ih =>
    have ih := ih (fun k hk => h k (by omega))
    have h := h n (by omega)
    have a := p.2.2 _ _ ih.1 h.1
    have b := q.2.2 _ _ ih.1 h.1
    have step := OrderedAdd.add_le_add ih.2 h.2
    refine ⟨a.1, ?_⟩
    simp only [stair, a.2.1, b.2.1, Semiring.natCast_succ]
    grind

/-- A finite family of threshold bounds controls a randomized test
    up to one unit in its unnormalized step sum. -/
theorem finiteProcessing {A : (X → R) → Prop} {P Q : (X → R) → R}
    (p : Mean A P) (q : Mean A Q) {f : X → R} (af : A f)
    (bounded : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (d : R) (n : Nat)
    (h : ∀ k, k < n → A (fun x => cut ((n:R)*f x) k) ∧
        P (fun x => cut ((n:R)*f x) k) ≤ Q (fun x => cut ((n:R)*f x) k) + d) :
    (n:R)*(P f - Q f - d) ≤ 1 := by
  have acc := stack p q (fun x => (n:R)*f x) d n h
  have nn := OrderedRing.natCast_nonneg (R := R) (a := n)
  have approx := fun x => approximate ((n:R)*f x)
    (OrderedRing.mul_nonneg nn (bounded x).1) n
  have a := p.2.2 _ _ af acc.1
  have b := q.2.2 _ _ acc.1 af
  have u := a.2.2 (n:R) 1 1 (by
    intro x
    have le := OrderedRing.mul_le_mul_of_nonneg_left (bounded x).2 nn
    rw [Semiring.mul_one] at le
    rw [Semiring.one_mul]
    exact (approx x).2.2 le)
  have v := b.2.2 1 (n:R) 0 (by
    intro x
    rw [Semiring.one_mul, Semiring.add_zero]
    exact (approx x).1)
  have := acc.2
  grind

/-- TV contraction on a bounded test from ordinary event bounds.
    This proof needs just the indicated rational level sets. -/
theorem boundedProcessing (arch : ∀ z : R, ∃ n : Nat, z < (n:R))
    {A : (X → R) → Prop} {P Q : (X → R) → R} (p : Mean A P) (q : Mean A Q)
    {f : X → R} (af : A f) (bounded : ∀ x, 0 ≤ f x ∧ f x ≤ 1) (d : R)
    (h : ∀ n k : Nat, A (fun x => cut ((n:R)*f x) k) ∧
        P (fun x => cut ((n:R)*f x) k) ≤ Q (fun x => cut ((n:R)*f x) k) + d) :
    P f ≤ Q f + d := by
  by_cases z : 0 < P f - Q f - d
  · obtain ⟨n, a⟩ := arch (1 / (P f - Q f - d))
    have b := OrderedRing.mul_lt_mul_of_pos_right a z
    rw [Field.div_mul_cancel (Preorder.ne_of_gt z)] at b
    have := finiteProcessing p q af bounded d n (fun k _ => h n k)
    grind
  · grind

end BoundedTests

/-- A noisy copy of the preparation bit. -/
def bit (q : R) (x : Bool) : R := if x then 1-q else q

def coin (a : {a : R // 0 ≤ a ∧ a ≤ 1}) (_ : Bool) : R := a.val

theorem bitFit {q : R} (h : 0 ≤ q) : Fits (bit q) (bit 0) q := by
  refine ⟨h, fun x => ?_⟩
  cases x <;> simp only [bit, Bool.false_eq_true, ↓reduceIte] <;> grind

/-- The base coin and the reconstruction coin both attain their optima. -/
theorem bitRadius {q : R} (h : 2*q ≤ 1) : Radius coin (bit q) (1/2-q) := by
  constructor
  · intro k d f
    have lo := f.2 false
    have hi := f.2 true
    simp only [coin, bit, Bool.false_eq_true, ↓reduceIte] at lo hi
    grind
  · intro b lower
    let half : {a : R // 0 ≤ a ∧ a ≤ 1} := ⟨1/2, by grind⟩
    apply lower half
    refine ⟨by grind, fun x => ?_⟩
    cases x <;> simp only [coin, half, bit, Bool.false_eq_true, ↓reduceIte] <;> grind

theorem sharp {q : R} (n : 0 ≤ q) (h : 2*q ≤ 1) :
    Radius coin (bit (0 : R)) (1/2) ∧ Fits (bit q) (bit 0) q ∧
    (∀ d, Fits (bit q) (bit 0) d → q ≤ d) ∧ Radius coin (bit q) (1/2-q) := by
  refine ⟨?_, bitFit n, ?_, bitRadius h⟩
  · simpa only [show (1 : R)/2-0=1/2 by grind] using bitRadius (q := (0 : R)) (by grind)
  · intro d fit
    have := (fit.2 false).1
    simp only [bit, Bool.false_eq_true, ↓reduceIte] at this
    grind

#check Fits
#print axioms Fits
#check Floor
#print axioms Floor
#check Near
#print axioms Near
#check Radius
#print axioms Radius
#check selfFit
#print axioms selfFit
#check reverseFit
#print axioms reverseFit
#check weaken
#print axioms weaken
#check pointwise
#print axioms pointwise
#check triangle
#print axioms triangle
#check everyTarget
#print axioms everyTarget
#check radiusNonneg
#print axioms radiusNonneg
#check radiusIff
#print axioms radiusIff
#check processing
#print axioms processing
#check keeping
#print axioms keeping
#check restriction
#print axioms restriction
#check substitute
#print axioms substitute
#check localized
#print axioms localized
#check missing
#print axioms missing
#check calibrated
#print axioms calibrated
#check Mean
#print axioms Mean
#check cut
#print axioms cut
#check stair
#print axioms stair
#check approximate
#print axioms approximate
#check stack
#print axioms stack
#check finiteProcessing
#print axioms finiteProcessing
#check boundedProcessing
#print axioms boundedProcessing
#check bit
#print axioms bit
#check coin
#print axioms coin
#check bitFit
#print axioms bitFit
#check bitRadius
#print axioms bitRadius
#check sharp
#print axioms sharp

end CausalSubstitution
