/-! C1.  Three bodies, the sign.  Core Lean only.
Nothing here mentions quantum theory.  A *world* is a set of preparations, two kinds of test, and two kinds of act.
Averages live in any ordered commutative ring R (rationals, reals, …). -/
set_option linter.unusedSectionVars false
namespace Three
open Lean.Grind

section Averages
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

/-- How the results of one test on one preparation are spread: averages of whole-number quantities. No finiteness is assumed. -/
structure Law (R : Type) [CommRing R] [LE R] (Ω : Type) where
  avg : (Ω → Int) → R
  one : avg (fun _ => 1) = 1
  add : ∀ f g, avg (fun x => f x + g x) = avg f + avg g
  mono : ∀ f g, (∀ x, f x ≤ g x) → avg f ≤ avg g

variable {Ω : Type}
theorem Law.neg (L : Law R Ω) (f : Ω → Int) : L.avg (fun x => -f x) = -L.avg f := by
  have h0 := L.add (fun _ => 0) (fun _ => 0)
  have h1 := L.add f (fun x => -f x)
  have e : (fun x => f x + -f x) = (fun _ : Ω => (0:Int)) := by funext x; omega
  rw [e] at h1; simp only [Int.add_zero] at h0
  grind

/-- plus-or-minus-one quantity -/
def PM (f : Ω → Int) : Prop := ∀ x, f x = 1 ∨ f x = -1
theorem PM.mul {f g : Ω → Int} (hf : PM f) (hg : PM g) : PM (fun x => f x * g x) := fun x => by
  rcases hf x with a | a <;> rcases hg x with b | b <;> simp [a, b]

/-- "f is + except for a defect e": average at least 1 - e -/
def Sure (L : Law R Ω) (f : Ω → Int) (e : R) : Prop := 1 - L.avg f ≤ e

/-- two nearly sure facts of one test: their product is nearly sure, defects add -/
theorem Sure.mul {L : Law R Ω} {f g : Ω → Int} (hf : PM f) (hg : PM g) {a b : R} (h : Sure L f a) (k : Sure L g b) : Sure L (fun x => f x * g x) (a + b) := by
  have m := L.mono (fun x => f x + g x) (fun x => f x * g x + 1) (fun x => by
    rcases hf x with p | p <;> rcases hg x with q | q <;> simp [p, q])
  rw [L.add, L.add, L.one] at m
  unfold Sure at *; grind
theorem Sure.both {L : Law R Ω} {f : Ω → Int} {a b : R} (h : Sure L f a) (k : Sure L (fun x => -f x) b) : (2 : R) ≤ a + b := by
  unfold Sure at *; rw [L.neg] at k; grind
/-- equal up to e -/
def Near (a b e : R) : Prop := a ≤ b + e ∧ b ≤ a + e
theorem Near.symm {a b e : R} (h : Near a b e) : Near b a e := ⟨h.2, h.1⟩
theorem Sure.move {Ω' : Type} {L : Law R Ω} {M : Law R Ω'} {f : Ω → Int} {g : Ω' → Int} {a e : R} (h : Sure L f a) (n : Near (M.avg g) (L.avg f) e) : Sure M g (a + e) := by
  unfold Sure at *; have := n.2; grind
/-- the same with a fixed sign in front -/
theorem Near.signed {Ω' : Type} {L : Law R Ω} {M : Law R Ω'} {f : Ω → Int} {g : Ω' → Int} {e : R} (n : Near (L.avg f) (M.avg g) e) {c : Int} (hc : c = 1 ∨ c = -1) :
    Near (L.avg fun x => c * f x) (M.avg fun x => c * g x) e := by
  rcases hc with h | h <;> subst h
  · simpa using n
  · have a := L.neg f; have b := M.neg g
    simp only [Int.neg_mul, Int.one_mul]
    rw [a, b]; unfold Near at *; constructor <;> grind
end Averages

/-! ### The interface -/
inductive Ax | X | Y | Z deriving DecidableEq
inductive Body | one | two | three deriving DecidableEq
/-- a pair of bodies, named by its members -/
inductive Pair | p12 | p13 | p23 deriving DecidableEq
/-- answers and notes: `false` is "+", `true` is "−" -/
def sg : Bool → Int | false => 1 | true => -1
/-- take part in a product, or not -/
def use (take a : Bool) : Int := if take then sg a else 1
/-- result of asking each body one single question, next to the two notes kept from earlier readings -/
structure Singles where (a1 a2 a3 n m : Bool) deriving DecidableEq
/-- result of a full comparison of a pair (XX, YY, ZZ in one run) with one single question to the third body, next to the two notes -/
structure Full where (xx yy zz a n m : Bool) deriving DecidableEq
def Singles.ans (x : Singles) : Body → Bool | .one => x.a1 | .two => x.a2 | .three => x.a3
def Full.cmp (x : Full) : Ax → Bool | .X => x.xx | .Y => x.yy | .Z => x.zz
/-- questions to the three bodies when the pair is asked A, A and the third body q -/
def ask (p : Pair) (A q : Ax) : Ax × Ax × Ax := match p with | .p12 => (A, A, q) | .p13 => (A, q, A) | .p23 => (q, A, A)
/-- product of the two single answers of the pair -/
def Singles.pair (x : Singles) : Pair → Int | .p12 => sg x.a1 * sg x.a2 | .p13 => sg x.a1 * sg x.a3 | .p23 => sg x.a2 * sg x.a3
def Singles.rest (x : Singles) : Pair → Bool | .p12 => x.a3 | .p13 => x.a2 | .p23 => x.a1

/-- the pair that a reading compares -/
def of : Bool → Pair | false => .p12 | true => .p23
/-- A world: preparations (acts done and notes kept included), tests, acts.  Note slot `false` is n, slot `true` is m. -/
structure World (R : Type) [CommRing R] [LE R] where
  Prep : Type
  start : Prep
  /-- quarter turn of one body about Z -/
  turn : Body → Prep → Prep
  /-- the two readings: `false` reads ZZ of 12 and writes note n, `true` reads ZZ of 23 and writes note m -/
  read : Bool → Prep → Prep
  single : Prep → Ax × Ax × Ax → Law R Singles
  full : Prep → Pair → Ax → Law R Full

/-- product of: a comparison, the third body's answer, notes; each optional -/
def Full.prod (x : Full) (c : Option Ax) (t i j : Bool) : Int := (match c with | none => 1 | some A => sg (x.cmp A)) * (use t x.a * (use i x.n * use j x.m))
def Singles.prod (x : Singles) (p : Pair) (c t i j : Bool) : Int := (if c then x.pair p else 1) * (use t (x.rest p) * (use i x.n * use j x.m))
def Singles.all (x : Singles) (t1 t2 t3 i j : Bool) : Int := (use t1 x.a1 * (use t2 x.a2 * use t3 x.a3)) * (use i x.n * use j x.m)

section Rules
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] (W : World R)
/-- START. Some preparation has X sure on all three bodies (defect e each). -/
def Start (e : R) : Prop := ∀ b : Body, Sure (W.single W.start (.X, .X, .X)) (fun x => sg (x.ans b)) e
/-- CONSTANT PRODUCT. In every full comparison of pair p, XX·YY·ZZ = σ p. -/
def Product (σ : Pair → Int) (e : R) : Prop := ∀ w p q, Sure (W.full w p q) (fun x => σ p * (sg x.xx * (sg x.yy * sg x.zz))) e
/-- EXTENDED SUM RULE. For every preparation, a comparison has the average of the product of the two single answers,
alone and multiplied with the third body's answer and with notes. -/
def SumRule (e : R) : Prop := ∀ w p A q t i j,
  Near ((W.full w p q).avg fun x => x.prod (some A) t i j) ((W.single w (ask p A q)).avg fun x => x.prod p true t i j) e
/-- SILENT. What is seen on a pair (and in the notes) doesn't depend on which question the third body is asked. -/
def Silent (e : R) : Prop := ∀ w p c q q' i j, Near ((W.full w p q).avg fun x => x.prod c false i j) ((W.full w p q').avg fun x => x.prod c false i j) e
/-- REPEATABLE. After a reading the note equals ZZ of that pair. -/
def Repeatable (e : R) : Prop := ∀ w k q, Sure (W.full (W.read k w) (of k) q) (fun x => sg (if k then x.m else x.n) * sg x.zz) e
/-- GENTLE, same pair. Reading ZZ of a pair leaves XX, YY, ZZ of that pair as they were, alone and beside the third body's answer and the other note. -/
def GentlePair (e : R) : Prop := ∀ w k c q t j,
  Near ((W.full (W.read k w) (of k) q).avg fun x => x.prod c t (k && j) (!k && j)) ((W.full w (of k) q).avg fun x => x.prod c t (k && j) (!k && j)) e
/-- GENTLE, overlapping. Reading ZZ of a pair leaves the answers to Z, Z on that pair and to one question on the third body as they were, products and other note included. -/
def GentleOverlap (e : R) : Prop := ∀ w k q t1 t2 t3 j,
  Near ((W.single (W.read k w) (ask (of k) .Z q)).avg fun x => x.all t1 t2 t3 (k && j) (!k && j)) ((W.single w (ask (of k) .Z q)).avg fun x => x.all t1 t2 t3 (k && j) (!k && j)) e
/-- what a question to a body means before the quarter turn: X was Y, Y was minus X -/
def back : Ax → Ax × Int | .X => (.Y, 1) | .Y => (.X, -1) | .Z => (.Z, 1)
def old (b : Body) (q : Ax × Ax × Ax) : Ax × Ax × Ax := match b with | .one => ((back q.1).1, q.2.1, q.2.2) | .two => (q.1, (back q.2.1).1, q.2.2) | .three => (q.1, q.2.1, (back q.2.2).1)
def sign (b : Body) (q : Ax × Ax × Ax) (t1 t2 t3 : Bool) : Int := match b with
  | .one => if t1 then (back q.1).2 else 1 | .two => if t2 then (back q.2.1).2 else 1 | .three => if t3 then (back q.2.2).2 else 1
/-- QUARTER TURN. After the act, body b asked X answers as Y before, asked Y as minus X before, asked Z as Z before; also in products with everything else, for every preparation, linked ones included. -/
def Turn (b : Body) (e : R) : Prop := ∀ w q t1 t2 t3 i j,
  Near ((W.single (W.turn b w) q).avg fun x => x.all t1 t2 t3 i j) ((W.single w (old b q)).avg fun x => sign b q t1 t2 t3 * x.all t1 t2 t3 i j) e
end Rules

/-! ### The theorem -/
section Main
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R] {W : World R}
theorem sg_pm (b : Bool) : sg b = 1 ∨ sg b = -1 := by cases b <;> simp [sg]
theorem sg_sq (b : Bool) : sg b * sg b = 1 := by cases b <;> rfl

theorem Sure.congr {Ω : Type} {L : Law R Ω} {f g : Ω → Int} {e : R} (h : Sure L f e) (k : ∀ x, f x = g x) : Sure L g e := by
  have : f = g := funext k
  rwa [← this]
theorem Near.congr {Ω Ω' : Type} {L : Law R Ω} {M : Law R Ω'} {f f' : Ω → Int} {g g' : Ω' → Int} {e : R} (h : Near (L.avg f) (M.avg g) e)
    (k : ∀ x, f x = f' x) (l : ∀ x, g x = g' x) : Near (L.avg f') (M.avg g') e := by
  rwa [← (funext k : f = f'), ← (funext l : g = g')]

/-- **Errors add up.**  If the product of the three pair signs is +1, then the errors of the rules, counted as often as the argument uses them, reach 2:
6·start + 17·sum rule + 3·product + 4·gentle(same pair) + 2·gentle(overlapping) + 4·repeatable + 3·turn + 2·silent ≥ 2.
Only one body is ever turned. -/
theorem errors_reach_two {σ : Pair → Int} (pm : ∀ p, σ p = 1 ∨ σ p = -1) (even : σ .p12 * σ .p13 * σ .p23 = 1)
    {e₀ e₁ e₂ e₃ e₄ e₅ e₆ e₇ : R} (S : Start W e₀) (L : SumRule W e₁) (I : Silent W e₇) (C : Product W σ e₂) (G : GentlePair W e₃) (O : GentleOverlap W e₄) (P : Repeatable W e₅) (T : Turn W .one e₆) :
    (2 : R) ≤ 6 * e₀ + 17 * e₁ + 3 * e₂ + 4 * e₃ + 2 * e₄ + 4 * e₅ + 3 * e₆ + 2 * e₇ := by
  have q (b : Bool) := sg_pm b
  -- 1. start: X₁X₂X₃
  have a1 : Sure (W.single W.start (.X, .X, .X)) (fun x => sg x.a1 * (sg x.a2 * sg x.a3)) (e₀ + (e₀ + e₀)) :=
    Sure.mul (fun x => q _) (PM.mul (fun x => q _) (fun x => q _)) (S .one) (Sure.mul (fun x => q _) (fun x => q _) (S .two) (S .three))
  have a2 := (Sure.congr a1 (g := fun x => x.prod .p12 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, use]; grind)).move (L W.start .p12 .X .X true false false)
  -- 2. read ZZ of 12 into note n
  let w₁ := W.read false W.start
  have a3 := a2.move (G W.start false (some .X) .X true false)
  have a4 := a3.move (L w₁ .p12 .X .X true false false).symm
  have a5 := (a4.congr (g := fun x => x.prod .p23 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, use]; grind)).move (L w₁ .p23 .X .X true false false)
  have b1 := (P W.start false .Z).congr (g := fun x => x.prod (some .Z) false true false) (fun x => by simp [Full.prod, Full.cmp, use]; grind)
  have b2 := b1.move (L w₁ .p12 .Z .Z false true false).symm
  -- 3. read ZZ of 23 into note m
  let w₂ := W.read true w₁
  have a6 := a5.move (G w₁ true (some .X) .X true false)          -- X₁·XX₂₃
  have b3 := (b2.congr (g := fun x => x.all true true false true false) (fun x => by simp [Singles.prod, Singles.pair, Singles.all, use])).move (O w₁ true .Z true true false true)   -- n Z₁Z₂
  have c1 := (P w₁ true .Z).congr (g := fun x => x.prod (some .Z) false false true) (fun x => by simp [Full.prod, Full.cmp, use]; grind)
  have c2 := c1.move (L w₂ .p23 .Z .Z false false true).symm
  have a7 := (a6.move (L w₂ .p23 .X .X true false false).symm).congr (g := fun x => x.prod .p13 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, use]; grind)
  -- ZZ of 13 follows
  have d1 := (b3.mul (fun x => by cases x; rename_i a b c d e; revert a b c d e; decide) (fun x => by cases x; rename_i a b c d e; revert a b c d e; decide) c2).congr
    (g := fun x => x.prod .p13 true false true true) (fun x => by cases x; rename_i a b c d e; revert a b c d e; decide)
  have gp (c t i j) : PM fun x : Full => x.prod c t i j := fun x => by
    cases x; rename_i a b d e f g; revert c t i j a b d e f g; intro c; rcases c with _ | _ | _ | _ <;> decide
  have sp {c : Int} (hc : c = 1 ∨ c = -1) {f : Full → Int} (hf : PM f) : PM fun x => c * f x := fun x => by
    rcases hc with h | h <;> rcases hf x with k | k <;> simp [h, k]
  have cp (p : Pair) : PM fun x : Full => σ p * (sg x.xx * (sg x.yy * sg x.zz)) :=
    sp (pm p) (PM.mul (fun x => q _) (PM.mul (fun x => q _) (fun x => q _)))
  have d2 := (d1.move (L w₂ .p13 .Z .Z false true true)).move (I w₂ .p13 (some .Z) .X .Z true true)
  -- 4. full comparison of 23 beside X₁
  have c3 := (P w₁ true .X).congr (g := fun x => x.prod (some .Z) false false true) (fun x => by simp [Full.prod, Full.cmp, use]; grind)
  have f1 := (((a6.mul (gp _ _ _ _) (gp _ _ _ _) c3).mul (PM.mul (gp _ _ _ _) (gp _ _ _ _)) (cp .p23) (C w₂ .p23 .X))).congr (g := fun x => σ .p23 * x.prod (some .Y) true false true)
    (fun x => by cases x; rename_i a b c d e f; rcases pm .p23 with h | h <;> rw [h] <;> revert a b c d e f <;> decide)
  have f2 := f1.move ((L w₂ .p23 .Y .X true false true).signed (pm .p23)).symm       -- X₁Y₂Y₃
  -- 5. full comparison of 13 beside X₂
  have a8 := a7.move (L w₂ .p13 .X .X true false false)
  have g1 := (((a8.mul (gp _ _ _ _) (gp _ _ _ _) d2).mul (PM.mul (gp _ _ _ _) (gp _ _ _ _)) (cp .p13) (C w₂ .p13 .X))).congr (g := fun x => σ .p13 * x.prod (some .Y) true true true)
    (fun x => by cases x; rename_i a b c d e f; rcases pm .p13 with h | h <;> rw [h] <;> revert a b c d e f <;> decide)
  have g2 := g1.move ((L w₂ .p13 .Y .X true true true).signed (pm .p13)).symm        -- Y₁X₂Y₃
  -- 6. quarter turn of body 1
  let w₃ := W.turn .one w₂
  have pm' : -σ .p23 = 1 ∨ -σ .p23 = -1 := by have := pm .p23; omega
  have f3 := (f2.congr (g := fun x => -σ .p23 * (sign .one (.Y, .Y, .Y) true true true * x.all true true true false true))
      (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use, sign, back]; grind)).move ((T w₂ (.Y, .Y, .Y) true true true false true).signed pm')
  have f4 := (f3.congr (g := fun x => -σ .p23 * x.prod .p12 true true false true) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use]; grind)).move
    ((L w₃ .p12 .Y .Y true false true).signed pm')
  have g3 := (g2.congr (g := fun x => σ .p13 * (sign .one (.X, .X, .Y) true true true * x.all true true true true true))
      (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use, sign, back]; grind)).move ((T w₂ (.X, .X, .Y) true true true true true).signed (pm .p13))
  have g4 := (g3.congr (g := fun x => σ .p13 * x.prod .p12 true true true true) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use]; grind)).move
    ((L w₃ .p12 .X .Y true true true).signed (pm .p13))
  have h1 := (b3.congr (g := fun x => sign .one (.Z, .Z, .Z) true true false * x.all true true false true false) (fun x => by simp [sign, back])).move (T w₂ (.Z, .Z, .Z) true true false true false)
  have h2 := ((h1.congr (g := fun x => x.prod .p12 true false true false) (fun x => by simp [Singles.prod, Singles.pair, Singles.all, use])).move
    (L w₃ .p12 .Z .Z false true false)).move (I w₃ .p12 (some .Z) .Y .Z true false)
  -- 7. full comparison of 12 beside Y₃: the three sure facts multiply to minus the constant product
  have k1 := (g4.mul (sp (pm .p13) (gp _ _ _ _)) (sp pm' (gp _ _ _ _)) f4).mul (PM.mul (sp (pm .p13) (gp _ _ _ _)) (sp pm' (gp _ _ _ _))) (gp _ _ _ _) h2
  have k2 := k1.congr (g := fun x => -(σ .p12 * (sg x.xx * (sg x.yy * sg x.zz)))) (fun x => by
    cases x; rename_i a b c d e f
    have t : σ .p12 = σ .p13 * σ .p23 := by
      rcases pm .p12 with h | h <;> rcases pm .p13 with k | k <;> rcases pm .p23 with l | l <;> rw [h, k, l] at even <;> rw [h, k, l] <;> revert even <;> decide
    rw [t]
    rcases pm .p13 with k | k <;> rcases pm .p23 with l | l <;> rw [k, l] <;> revert a b c d e f <;> decide)
  have fin := Sure.both (C w₃ .p12 .Y) k2
  grind

/-- **The theorem.**  If all rules hold exactly, the product of the three pair signs is −1. -/
theorem triangle_odd {σ : Pair → Int} (pm : ∀ p, σ p = 1 ∨ σ p = -1) (S : Start W 0) (L : SumRule W 0) (I : Silent W 0) (C : Product W σ 0)
    (G : GentlePair W 0) (O : GentleOverlap W 0) (P : Repeatable W 0) (T : Turn W .one 0) : σ .p12 * σ .p13 * σ .p23 = -1 := by
  have h : σ .p12 * σ .p13 * σ .p23 = 1 ∨ σ .p12 * σ .p13 * σ .p23 = -1 := by
    rcases pm .p12 with h | h <;> rcases pm .p13 with k | k <;> rcases pm .p23 with l | l <;> rw [h, k, l] <;> decide
  refine h.resolve_left fun even => ?_
  have := errors_reach_two pm even S L I C G O P T
  have z : (0 : R) < 1 := OrderedRing.zero_lt_one
  grind
/-- Like bodies: one sign for all pairs. Then every pair is odd. -/
theorem like_bodies_odd {s : Int} (pm : s = 1 ∨ s = -1) (S : Start W 0) (L : SumRule W 0) (I : Silent W 0) (C : Product W (fun _ => s) 0)
    (G : GentlePair W 0) (O : GentleOverlap W 0) (P : Repeatable W 0) (T : Turn W .one 0) : s = -1 := by
  have := triangle_odd (fun _ => pm) S L I C G O P T
  rcases pm with h | h
  · subst h; exact absurd this (by decide)
  · exact h
/-- One error level e for every rule: an even triangle needs e ≥ 1/21. -/
theorem even_needs (σ : Pair → Int) (pm : ∀ p, σ p = 1 ∨ σ p = -1) (even : σ .p12 * σ .p13 * σ .p23 = 1) {e : R} (S : Start W e) (L : SumRule W e) (I : Silent W e)
    (C : Product W σ e) (G : GentlePair W e) (O : GentleOverlap W e) (P : Repeatable W e) (T : Turn W .one e) : (1 : R) ≤ 21 * e := by
  have := errors_reach_two pm even S L I C G O P T
  grind
/-- **What an even triangle allows.**  With the sum rule, silence, constant products of triangle +1 and one quarter turn of body 1, all exact, every preparation obeys
2·X₁X₂X₃ + ZZ₁₂ + ZZ₁₃ + ZZ₂₃ ≤ 3 on average.  No gentleness, no repeatability, no start is used.  So one preparation above 3 excludes the even triangle. -/
theorem even_bound {σ : Pair → Int} (pm : ∀ p, σ p = 1 ∨ σ p = -1) (even : σ .p12 * σ .p13 * σ .p23 = 1)
    (L : SumRule W 0) (I : Silent W 0) (C : Product W σ 0) (T : Turn W .one 0) (w : W.Prep) :
    2 * (W.single w (.X, .X, .X)).avg (fun x => x.all true true true false false) + (W.full w .p12 .Z).avg (fun x => x.prod (some .Z) false false false)
      + (W.full w .p13 .Z).avg (fun x => x.prod (some .Z) false false false) + (W.full w .p23 .Z).avg (fun x => x.prod (some .Z) false false false) ≤ 3 := by
  have q (b : Bool) := sg_pm b
  have gp (c t i j) : PM fun x : Full => x.prod c t i j := fun x => by
    cases x; rename_i a b d e f g; revert c t i j a b d e f g; intro c; rcases c with _ | _ | _ | _ <;> decide
  have sp {c : Int} (hc : c = 1 ∨ c = -1) {f : Full → Int} (hf : PM f) : PM fun x => c * f x := fun x => by
    rcases hc with h | h <;> rcases hf x with k | k <;> simp [h, k]
  have cp (p : Pair) : PM fun x : Full => σ p * (sg x.xx * (sg x.yy * sg x.zz)) := sp (pm p) (PM.mul (fun x => q _) (PM.mul (fun x => q _) (fun x => q _)))
  have self {Ω : Type} (M : Law R Ω) (f : Ω → Int) : Sure M f (1 - M.avg f) := by unfold Sure; grind
  have u := self (W.single w (.X, .X, .X)) (fun x => x.all true true true false false)
  have z12 := (self (W.full w .p12 .Z) (fun x => x.prod (some .Z) false false false))
  have z13 := (self (W.full w .p13 .Z) (fun x => x.prod (some .Z) false false false)).move (I w .p13 (some .Z) .X .Z false false)
  have z23 := (self (W.full w .p23 .Z) (fun x => x.prod (some .Z) false false false)).move (I w .p23 (some .Z) .X .Z false false)
  have u23 := (u.congr (g := fun x => x.prod .p23 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use]; grind)).move (L w .p23 .X .X true false false)
  have u13 := (u.congr (g := fun x => x.prod .p13 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use]; grind)).move (L w .p13 .X .X true false false)
  have step {p : Pair} {a b : R} (ha : Sure (W.full w p .X) (fun x => x.prod (some .X) true false false) a) (hb : Sure (W.full w p .X) (fun x => x.prod (some .Z) false false false) b) :
      Sure (W.single w (ask p .Y .X)) (fun x => σ p * x.prod p true true false false) (a + b + 0 + 0) :=
    (((ha.mul (gp _ _ _ _) (gp _ _ _ _) hb).mul (PM.mul (gp _ _ _ _) (gp _ _ _ _)) (cp p) (C w p .X)).congr (g := fun x => σ p * x.prod (some .Y) true false false)
      (fun x => by cases x; rename_i a b c d e f; rcases pm p with h | h <;> rw [h] <;> revert a b c d e f <;> decide)).move ((L w p .Y .X true false false).signed (pm p)).symm
  have f2 := step u23 z23
  have g2 := step u13 z13
  let v := W.turn .one w
  have pm' : -σ .p23 = 1 ∨ -σ .p23 = -1 := by have := pm .p23; omega
  have f3 := (f2.congr (g := fun x => -σ .p23 * (sign .one (.Y, .Y, .Y) true true true * x.all true true true false false))
      (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use, sign, back]; grind)).move ((T w (.Y, .Y, .Y) true true true false false).signed pm')
  have f4 := (f3.congr (g := fun x => -σ .p23 * x.prod .p12 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use]; grind)).move
    ((L v .p12 .Y .Y true false false).signed pm')
  have g3 := (g2.congr (g := fun x => σ .p13 * (sign .one (.X, .X, .Y) true true true * x.all true true true false false))
      (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use, sign, back]; grind)).move ((T w (.X, .X, .Y) true true true false false).signed (pm .p13))
  have g4 := (g3.congr (g := fun x => σ .p13 * x.prod .p12 true true false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.rest, Singles.all, use]; grind)).move
    ((L v .p12 .X .Y true false false).signed (pm .p13))
  have h0 := z12.move (L w .p12 .Z .Z false false false).symm
  have h1 := (h0.congr (g := fun x => sign .one (.Z, .Z, .Z) true true false * x.all true true false false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.all, use, sign, back])).move (T w (.Z, .Z, .Z) true true false false false)
  have h2 := ((h1.congr (g := fun x => x.prod .p12 true false false false) (fun x => by simp [Singles.prod, Singles.pair, Singles.all, use])).move
    (L v .p12 .Z .Z false false false)).move (I v .p12 (some .Z) .Y .Z false false)
  have k2 := ((g4.mul (sp (pm .p13) (gp _ _ _ _)) (sp pm' (gp _ _ _ _)) f4).mul (PM.mul (sp (pm .p13) (gp _ _ _ _)) (sp pm' (gp _ _ _ _))) (gp _ _ _ _) h2).congr
    (g := fun x => -(σ .p12 * (sg x.xx * (sg x.yy * sg x.zz)))) (fun x => by
    cases x; rename_i a b c d e f
    have t : σ .p12 = σ .p13 * σ .p23 := by
      rcases pm .p12 with h | h <;> rcases pm .p13 with k | k <;> rcases pm .p23 with l | l <;> rw [h, k, l] at even <;> rw [h, k, l] <;> revert even <;> decide
    rw [t]
    rcases pm .p13 with k | k <;> rcases pm .p23 with l | l <;> rw [k, l] <;> revert a b c d e f <;> decide)
  have fin := Sure.both (C v .p12 .Y) k2
  grind
end Main
end Three
#print axioms Three.errors_reach_two
#print axioms Three.triangle_odd
#print axioms Three.like_bodies_odd
#print axioms Three.even_needs
#print axioms Three.even_bound
