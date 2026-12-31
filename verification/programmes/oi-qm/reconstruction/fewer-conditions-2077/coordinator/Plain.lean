/- R9: core of "neutral is a conclusion". Core Lean, no Mathlib. -/
namespace R9
/-- An affine probability that is 1 at both ends a, a' of a chord through an inner point is 1 everywhere.
    "Inner" is used as: for every x there are y and 0<t≤1 with c = t x + (1-t) y; `half`: c is the middle of a, a'. -/
theorem one_everywhere {X : Type} (p : X → Rat) (a a' c : X) (le : ∀ x, p x ≤ 1)
    (half : 2 * p c = p a + p a') (ha : p a = 1) (ha' : p a' = 1)
    (inner : ∀ x, ∃ y, ∃ t : Rat, 0 < t ∧ t ≤ 1 ∧ p c = t * p x + (1 - t) * p y) (x : X) : p x = 1 := by
  obtain ⟨y, t, t0, t1, h⟩ := inner x
  have hc : p c = 1 := by grind
  have h1 : 0 ≤ (1 - t) * (1 - p y) := Rat.mul_nonneg (by grind) (by have := le y; grind)
  have h2 : 0 ≤ t * (1 - p x) := Rat.mul_nonneg (by grind) (by have := le x; grind)
  have h3 : t * (1 - p x) = 0 := by grind
  rcases Rat.mul_eq_zero.mp h3 with e | e <;> grind

/-- If two sharp states are told apart with certainty by f, the opposite of the first also answers "no". -/
theorem opposite {X : Type} (f : X → Rat) (b b' d d' c : X) (n0 : ∀ x, 0 ≤ f x) (n1 : ∀ x, f x ≤ 1)
    (h1 : 2 * f c = f b + f b') (h2 : 2 * f c = f d + f d') (yes : f b = 1) (no : f d = 0) : f b' = 0 := by
  have := n0 b'; have := n1 d'; grind

/-- Both neutral positions together give the half turn, and -1 on hidden numbers. -/
theorem neutral {ι H : Type} (rep : H → ι → Rat) (B B' D Binv : H → H)
    (mix : ∀ x i, 2 * rep (D x) i = rep (B x) i + rep (B' x) i)
    (inv : ∀ x, B (Binv x) = x) (DB : ∀ x, D (Binv x) = D x) (x : H) (i : ι) :
    rep (B' (Binv x)) i = 2 * rep (D x) i - rep x i := by
  have h := mix (Binv x) i; rw [inv, DB] at h; grind
end R9
#print axioms R9.one_everywhere
#print axioms R9.opposite
#print axioms R9.neutral
