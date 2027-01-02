/-! C1: exact small tables, core Lean, everything by `decide`.  Answers: true = +1, false = -1.  Chances are whole numbers over a common denominator. -/
namespace C1
abbrev B := Bool
def s (b : B) : Int := if b then 1 else -1
def all : List B := [true, false]
/-- sum over two and three answers -/
def S2 (f : B → B → Int) : Int := (all.map fun a => (all.map fun b => f a b).sum).sum
def S3 (f : B → B → B → Int) : Int := (all.map fun a => S2 (f a)).sum

/-! ### The sign -/
/-- Three carriers.  v p q = answer of comparison q (X, Y, Z) of couple p (12, 23, 13).  Comparing is transitive; each couple has the odd sign.
No list of answers does it, so the odd sign for three carriers of one kind excludes answers that are there beforehand. -/
theorem odd_three : ¬ ∃ a b c d e f : B, ∃ g h i : B, (s a * s b * s c = -1 ∧ s d * s e * s f = -1 ∧ s g * s h * s i = -1) ∧
    (s a * s d = s g ∧ s b * s e = s h ∧ s c * s f = s i) := by decide
/-- With the even sign ordinary carriers (z = x y) do it. -/
theorem even_three : ∀ x y x' y' x'' y'' : B, let z := x == y; let z' := x' == y'; let z'' := x'' == y'';
    (s x * s x') * (s y * s y') * (s z * s z') = 1 ∧ (s x' * s x'') * (s y' * s y'') * (s z' * s z'') = 1 ∧ (s x * s x'') * (s y * s y'') * (s z * s z'') = 1 ∧
    (s x * s x') * (s x' * s x'') = s x * s x'' := by decide
/-- Two carriers of two kinds: the odd sign in every run, with ordinary answers. -/
theorem odd_two_kinds : ∀ x y x' y' : B, let z := x == y; let z' := x' != y';
    (s x * s x') * (s y * s y') * (s z * s z') = -1 := by decide

/-! ### Each assumption of "three comparisons give the ball" removed -/
/-- a law of the three comparisons: total n, never negative, odd -/
def Law (n : Int) (p : B → B → B → Int) : Prop := (∀ a b c, 0 ≤ p a b c) ∧ S3 p = n
def Odd (p : B → B → B → Int) : Prop := ∀ a b c, p a b c ≠ 0 → s a * s b * s c = -1
def m1 (p : B → B → B → Int) := S3 fun a b c => s a * p a b c
def m2 (p : B → B → B → Int) := S3 fun a b c => s b * p a b c
def m3 (p : B → B → B → Int) := S3 fun a b c => s c * p a b c
instance (n p) : Decidable (Law n p) := by unfold Law; infer_instance
instance (p) : Decidable (Odd p) := by unfold Odd; infer_instance
/-- sum rule dropped: state (1,1,1), comparisons fair coins with the odd sign -/
theorem no_sum_rule : Law 4 (fun a b c => if s a * s b * s c = -1 then 1 else 0) ∧ Odd (fun a b c => if s a * s b * s c = -1 then 1 else 0) := by decide
/-- sign dropped: state (1,1,1), all three always agree, means 1 = 1*1 -/
theorem no_sign : let p := fun a b c => if a && b && c then (1 : Int) else 0
    Law 1 p ∧ m1 p = 1 ∧ m2 p = 1 ∧ m3 p = 1 := by decide
/-- equal preparation dropped: (1,1,1) beside (-1,-1,-1), odd, means -1 = 1*(-1) -/
theorem not_same : let p := fun a b c => if a || b || c then (0 : Int) else 1
    Law 1 p ∧ Odd p ∧ m1 p = -1 ∧ m2 p = -1 ∧ m3 p = -1 := by decide
/-- independence dropped: copies with x = y = z = 2/3 (x²+y²+z² = 4/3).  In each question the two answers (over 6) are ++ 4, +- 1, -+ 1, -- 0,
so their product has mean 1/3; the comparisons have the same mean 1/3, odd. -/
theorem dependent_copies : let p := fun a b c => if s a * s b * s c = -1 ∧ (a || b || c) then (1 : Int) else 0
    let n := fun a b : B => if a && b then (4 : Int) else if a || b then 1 else 0
    Law 3 p ∧ Odd p ∧ 6 * m1 p = 3 * (S2 fun a b => s a * s b * n a b) ∧ 6 * m2 p = 3 * (S2 fun a b => s a * s b * n a b) ∧
    6 * m3 p = 3 * (S2 fun a b => s a * s b * n a b) ∧ S2 n = 6 ∧ 3 * (S2 fun a b => s a * n a b) = 2 * 6 ∧ 3 * (S2 fun a b => s b * n a b) = 2 * 6 := by decide
/-- one run dropped: any two of the three in one run, state (1,1,1): both always agree -/
theorem only_two_in_one_run : let p := fun a b => if a && b then (1 : Int) else 0
    (∀ a b, 0 ≤ p a b) ∧ S2 p = 1 ∧ (S2 fun a b => s a * p a b) = 1 ∧ (S2 fun a b => s b * p a b) = 1 := by decide

/-! ### The two-copy limit without "in one run"
Pairs with S = 4.  Comparison q alone beside the far answers o, o' to the far questions b, b': exact sum rule, and silent, since the near answer is fair. -/
def c (q b : B) : Int := if q && b then -1 else 1
def one (q b b' : B) (a o o' : B) : Int := 1 + s a * s o * s o' * (c q b * c q b')
theorem not_in_one_run : (∀ q b b' a o o', 0 ≤ one q b b' a o o') ∧ (∀ q b b' a, S2 (fun o o' => one q b b' a o o') = 4) ∧
    (∀ q b b', S3 (fun a o o' => s a * s o * s o' * one q b b' a o o') = 8 * (c q b * c q b')) ∧
    c false false + c false true + c true false - c true true = 4 := by decide
/-- Both in one run, sum rule only for the near carriers taken by themselves and not against the far answers: fair coins, S = 4, silent. -/
theorem not_against_far : ∀ a a' : B, S2 (fun _ _ => (1 : Int)) = 4 ∧ (S2 fun x x' => s x * s x') = 0 ∧ (S2 fun _ x' => s a * s a' * s x') = 0 := by decide

/-! ### Two comparisons only: a two-setting table that isn't quantum (denominator 80 for single means) -/
def u (b : B) : Int := if b then 20 else 80     -- c(X,b)·80
def v (b : B) : Int := if b then -64 else 40    -- c(Z,b)·80
/-- joint run of XX and ZZ on two copies, far questions b, b', o = product of the far answers; weight 1/51200 with the far sign -/
def J (b b' a a' o : B) : Int := 6400 + s a * s o * (u b * u b') + s a' * s o * (v b * v b') + s a * s a' * 1600
theorem two_comparisons : (∀ b b' a a' o, 0 ≤ J b b' a a' o) ∧ (∀ b b' b₁ a a', J b b' a a' true + J b b' a a' false = J b₁ b' a a' true + J b₁ b' a a' false) ∧
    -- Gram determinant of the three unit vectors that quantum theory would need (times 80^4), since c(X,1) = 1
    80*80*(80*80 - 40*40 - 20*20 - 64*64) + 2*40*20*(-64)*80 < (0 : Int) := by decide

/-! ### Seven questions -/
def w (k i : Fin 8) : Int := if (Nat.land k.val i.val) % 8 == 0 || (Nat.land k.val i.val) == 3 || (Nat.land k.val i.val) == 5 || (Nat.land k.val i.val) == 6 then -1 else 1
/-- eight patterns of seven comparisons; pattern 0 is "all differ"; the product sum of two patterns is 7 or -1, so the chances
(1 + Σ pattern·x·x')/8 are a law in the seven-dimensional ball and tell eight linked pairs apart. -/
theorem seven : (∀ i : Fin 8, i ≠ 0 → w 0 i = -1) ∧
    (∀ k l : Fin 8, (((List.finRange 8).filter (· ≠ 0)).map fun i => w k i * w l i).sum = if k = l then 7 else -1) := by decide
end C1
open C1
#print axioms odd_three
#print axioms even_three
#print axioms odd_two_kinds
#print axioms no_sum_rule
#print axioms no_sign
#print axioms not_same
#print axioms dependent_copies
#print axioms only_two_in_one_run
#print axioms not_in_one_run
#print axioms not_against_far
#print axioms two_comparisons
#print axioms seven
