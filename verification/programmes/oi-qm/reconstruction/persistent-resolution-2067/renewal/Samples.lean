import Std

/-!
Rational observable probabilities on separations 1/(k+1).
s a i is the chance that policy/setting a obtains more than i draws.
H i is the mass escaping the other support by draw i. Pairwise
access to that event is required. The input inequalities are
justified by fresh sampling in the accompanying paper.
-/
namespace Draws

def size (k : Nat) : Rat := k + 1

def bill (s : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => bill s n + s n

structure Tail (s : Nat → Rat) : Prop where
  mono : ∀ i j, i ≤ j → s j ≤ s i
  unit : ∀ i, s i ≤ 1

structure Escape (s : Nat → Rat) (k : Nat) (D : Rat) (H : Nat → Rat) : Prop where
  start : H 0 = 0
  early : ∀ i, H i ≤ D
  late : ∀ i, D ≤ H i + s i
  cost : ∀ i, size k * (H (i+1) - H i) ≤ s i
  pay : ∀ i, s i - H i ≤ size k * (H (i+1) - H i)

theorem amounts {s} (p : Tail s) (n : Nat) :
    (n : Rat) * s n ≤ bill s n ∧ bill s n ≤ (n : Rat) := by
  induction n with
  | zero => simp [bill]
  | succ n ih =>
    have small := p.unit n
    have m := p.mono n (n+1) (by omega)
    have mul := Rat.mul_le_mul_of_nonneg_left m (show 0 ≤ (n : Rat) by grind)
    rw [bill]
    grind

theorem price {s k D H} (e : Escape s k D H) (n : Nat) :
    size k * H n ≤ bill s n ∧
    bill s n ≤ size k * H n + (n : Rat) * D := by
  induction n with
  | zero => rw [e.start, bill]; grind
  | succ n ih =>
    have a := e.cost n
    have b := e.pay n
    have c := e.early n
    rw [bill]
    grind

theorem large (v a : Rat) (p : 0 < a) : ∃ k : Nat, ∀ j ≥ k, v < size j * a := by
  let u := v / a
  refine ⟨u.ceil.toNat, ?_⟩
  intro j hj
  have c : u ≤ (u.ceil : Rat) := Rat.le_ceil
  have z : u.ceil ≤ (j : Int) := by omega
  have le : (u.ceil : Rat) ≤ (j : Rat) := by
    have h := Rat.intCast_le_intCast.mpr z
    simpa only [Rat.intCast_natCast] using h
  apply (Rat.div_lt_iff p).mp
  change u < size j
  unfold size
  grind

def Vanish {A : Type} (f : A → Nat → Rat) :=
  ∀ ε : Rat, 0 < ε → ∃ b : Nat, ∀ n ≥ b, ∀ a, f a n ≤ ε

variable {A : Type} {s D : A → Nat → Rat} {H : A → Nat → Nat → Rat}

theorem tight (p : ∀ a, Tail (s a)) (e : ∀ a k, Escape (s a) k (D a k) (H a k)) :
    Vanish D ↔ Vanish s := by
  constructor
  · intro v ε pos
    obtain ⟨b,h⟩ := v (ε/2) (by grind)
    refine ⟨b+1, ?_⟩
    intro n hn a
    obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
    have r := (amounts (p a) (k+1)).1
    have t := (price (e a k) (k+1)).2
    have m := (e a k).early (k+1)
    have hk : 0 < size k := by unfold size; grind
    have u := Rat.mul_le_mul_of_nonneg_left m (Rat.le_of_lt hk)
    have twice : s a (k+1) ≤ 2 * D a k := by
      apply Rat.le_of_mul_le_mul_left _ hk
      unfold size at *
      grind
    have last := h k (by omega) a
    grind
  · intro v ε pos
    obtain ⟨m,h⟩ := v (ε/2) (by grind)
    obtain ⟨b,t⟩ := large m (ε/2) (by grind)
    refine ⟨b, ?_⟩
    intro k hk a
    have cost := (price (e a k) m).1
    have bound := (amounts (p a) m).2
    have room := t k hk
    have le : H a k m ≤ ε/2 := by
      apply Rat.le_of_mul_le_mul_left (c := size k) _ (by unfold size; grind)
      grind
    have tail := h m (by omega) a
    have endp := (e a k).late m
    grind

/-- The least common Lipschitz bound coincides with the least bound
on all truncated expected counts, including the unbounded case. -/
theorem lipschitz (e : ∀ a k, Escape (s a) k (D a k) (H a k)) (L : Rat) :
    (∀ a k, size k * D a k ≤ L) ↔ (∀ a n, bill (s a) n ≤ L) := by
  constructor
  · intro cap a n
    apply Classical.byContradiction
    intro bad
    obtain ⟨k,t⟩ := large ((n : Rat) * L) (bill (s a) n - L) (by grind)
    have too := t k (by omega)
    have tr := (price (e a k) n).2
    have bound := cap a k
    have z : 0 ≤ size k := by unfold size; grind
    have base := Rat.mul_le_mul_of_nonneg_left ((e a k).early n) z
    have one : bill (s a) n ≤ L + (n : Rat) * D a k := by grind
    have two := Rat.mul_le_mul_of_nonneg_left one z
    have three := Rat.mul_le_mul_of_nonneg_left bound (show 0 ≤ (n : Rat) by grind)
    grind
  · intro cap a k
    have good : 0 < size k := by unfold size; grind
    apply Classical.byContradiction
    intro bad
    obtain ⟨i,t⟩ := large (size k * L) (size k * D a k - L) (by grind)
    have too := t i (by omega)
    have positive (j : Nat) : size k * D a k - L ≤ size k * s a j := by
      have cost := (price (e a k) j).1
      have bound := cap a j
      have late := Rat.mul_le_mul_of_nonneg_left ((e a k).late j) (Rat.le_of_lt good)
      grind
    have charge (n : Nat) : (n : Rat) * (size k * D a k - L) ≤ size k * bill (s a) n := by
      induction n with
      | zero => rw [bill]; grind
      | succ n ih =>
        have h := positive n
        rw [bill]
        grind
    have h := charge (i+1)
    have g := Rat.mul_le_mul_of_nonneg_left (cap a (i+1)) (Rat.le_of_lt good)
    have eq : ((i+1 : Nat) : Rat) = size i := by unfold size; grind
    rw [eq] at h
    exact (Rat.not_lt.mpr (Rat.le_trans h g)) too

#print axioms price
#print axioms tight
#print axioms lipschitz

end Draws
