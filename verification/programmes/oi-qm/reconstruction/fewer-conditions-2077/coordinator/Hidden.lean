/- R8: records and hidden pair numbers. Algebraic core. Core Lean, no Mathlib.
   h : ι → Rat are the further numbers of a pair. Hypotheses: a record from r or r' leaves the pair a product
   (so its further numbers are 0), partner w leaves the pair as it is, equal fair mixtures act equally. -/
namespace R8
/-- The fourth partner state multiplies every further number by -1. -/
theorem flip {ι P H : Type} (E : P → H → H) (hid : H → ι → Rat) (r r' w w' : P)
    (mix : ∀ x i, hid (E r x) i + hid (E r' x) i = hid (E w x) i + hid (E w' x) i)
    (off : ∀ x, E w x = x) (rec1 : ∀ x i, hid (E r x) i = 0) (rec2 : ∀ x i, hid (E r' x) i = 0) :
    ∀ x i, hid (E w' x) i = - hid x i := by
  intro x i; have h := mix x i; rw [off, rec1, rec2] at h; grind

/-- After `n` half turns the further numbers carry the sign (-1)^n. -/
def run {H : Type} : List (H → H) → H → H
  | [], x => x
  | f :: l, x => f (run l x)
theorem sign {ι H : Type} (hid : H → ι → Rat) (l : List (H → H))
    (h : ∀ f ∈ l, ∀ x i, hid (f x) i = - hid x i) (x : H) (i : ι) :
    hid (run l x) i = if l.length % 2 = 0 then hid x i else - hid x i := by
  induction l with
  | nil => simp [run]
  | cons f l ih =>
    have a := h f (by simp) (run l x) i
    have b := ih (fun g hg => h g (by simp [hg]))
    simp only [run, List.length_cons]; rw [a, b]
    rcases Nat.mod_two_eq_zero_or_one l.length with e | e
    · have : (l.length + 1) % 2 = 1 := by omega
      simp [e, this]
    · have : (l.length + 1) % 2 = 0 := by omega
      simp [e, this]

/-- Half turns about d perpendicular axes: axis `i` keeps its sign under its own half turn, changes it
    under the d-1 others. For odd d the product does nothing to a free cell. -/
def ax (i j : Nat) : Int := if i = j then 1 else -1
def prodAx (i : Nat) : Nat → Int
  | 0 => 1
  | n+1 => ax i n * prodAx i n
theorem prod_lt (i n : Nat) (h : n ≤ i) : prodAx i n = if n % 2 = 0 then 1 else -1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have e := ih (by omega)
    have : i ≠ n := by omega
    simp only [prodAx, ax, this, if_false, e]
    rcases Nat.mod_two_eq_zero_or_one n with g | g
    · have : (n+1) % 2 = 1 := by omega
      simp [g, this]
    · have : (n+1) % 2 = 0 := by omega
      simp [g, this]
theorem prod_gt (i n : Nat) (h : i < n) : prodAx i n = if n % 2 = 1 then 1 else -1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases e : i = n
    · subst e
      simp only [prodAx, ax, if_true, prod_lt i i (Nat.le_refl _)]
      rcases Nat.mod_two_eq_zero_or_one i with g | g
      · have : (i+1) % 2 = 1 := by omega
        simp [g, this]
      · have : (i+1) % 2 = 0 := by omega
        simp [g, this]
    · have q := ih (by omega)
      simp only [prodAx, ax, e, if_false, q]
      rcases Nat.mod_two_eq_zero_or_one n with g | g
      · have : (n+1) % 2 = 1 := by omega
        simp [g, this]
      · have : (n+1) % 2 = 0 := by omega
        simp [g, this]

/-- Odd number of cell parameters, and "a procedure that does nothing to a free cell does nothing to a linked one":
    no further numbers. -/
theorem odd_no_hidden {ι H : Type} (hid : H → ι → Rat) (l : List (H → H))
    (h : ∀ f ∈ l, ∀ x i, hid (f x) i = - hid x i) (odd : l.length % 2 = 1)
    (free : (∀ i, i < l.length → prodAx i l.length = 1) → ∀ x, run l x = x) (x : H) (i : ι) : hid x i = 0 := by
  have e := free (fun i hi => by rw [prod_gt i _ hi]; simp [odd]) x
  have s := sign hid l h x i
  rw [e] at s; simp [odd] at s; grind
end R8
#print axioms R8.flip
#print axioms R8.odd_no_hidden
