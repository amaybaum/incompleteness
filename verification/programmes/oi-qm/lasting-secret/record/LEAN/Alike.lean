import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false

/-! # Two alike cells force the limit 2.83
A cell is given by the averages `x p y` of its three two-valued questions. The quantum sign rule is PUT IN (`Op.mul`). -/
namespace Alike
open Finset

/-! ## The sign rule and the contacts -/
/-- `i^k` times (p1)(x1)(p2)(x2), each present or not; letters of one cell exchange with a minus sign -/
structure Op where
  k : ZMod 4
  x1 : Bool
  p1 : Bool
  x2 : Bool
  p2 : Bool
deriving DecidableEq
def b4 (b : Bool) : ZMod 4 := if b then 1 else 0
/-- PUT IN: `flip = true` is the quantum rule, `flip = false` the ordinary one (letters exchange without a sign) -/
def mul (flip : Bool) (a b : Op) : Op :=
  ⟨a.k + b.k + (if flip then 2 * (b4 (a.x1 && b.p1) + b4 (a.x2 && b.p2)) else 0), xor a.x1 b.x1, xor a.p1 b.p1, xor a.x2 b.x2, xor a.p2 b.p2⟩
/-- the question with these letters; y = i·p·x in the quantum rule, y = p·x in the ordinary one -/
def ask (flip : Bool) (x1 p1 x2 p2 : Bool) : Op := ⟨if flip then b4 (x1 && p1) + b4 (x2 && p2) else 0, x1, p1, x2, p2⟩
def pw (o : Op) (b : Bool) : Op := if b then o else ⟨0, false, false, false, false⟩
/-- a contact is fixed by what it does to the four letters; products go to products -/
def ext (flip : Bool) (X1 P1 X2 P2 : Op) (o : Op) : Op :=
  mul flip (mul flip (mul flip (mul flip ⟨o.k, false, false, false, false⟩ (pw P1 o.p1)) (pw X1 o.x1)) (pw P2 o.p2)) (pw X2 o.x2)
/-- "add 1 to 2": x2 becomes x1+x2, p1 becomes p1+p2 -/
def add12 (f : Bool) : Op → Op := ext f (ask f true false false false) (ask f false true false true) (ask f true false true false) (ask f false false false true)
/-- turn of cell 1: x1 and p1 change places -/
def turn1 (f : Bool) : Op → Op := ext f (ask f false true false false) (ask f true false false false) (ask f false false true false) (ask f false false false true)
def ops : List Op := do
  let a ← [false,true]; let b ← [false,true]; let c ← [false,true]; let d ← [false,true]; pure ⟨0,a,b,c,d⟩
/-- all sixteen questions -/
def asks (f : Bool) : List Op := ops.map fun o => ask f o.x1 o.p1 o.x2 o.p2
/-- both contacts really keep all products (all 16 x 16 pairs of letter products; factors i^k only go along), in both rules -/
theorem keep_products : ∀ f ∈ [false, true], ∀ a ∈ ops, ∀ b ∈ ops,
    add12 f (mul f a b) = mul f (add12 f a) (add12 f b) ∧ turn1 f (mul f a b) = mul f (turn1 f a) (turn1 f b) := by decide +kernel
/-- the reversal: (xx)(pp)(yy) = -1 in the quantum rule, +1 in the ordinary one -/
theorem sign_of_product : mul true (mul true (ask true true false true false) (ask true false true false true)) (ask true true true true true) = ⟨2, false, false, false, false⟩ ∧
    mul false (mul false (ask false true false true false) (ask false false true false true)) (ask false true true true true) = ⟨0, false, false, false, false⟩ := by decide +kernel

section averages
variable {R : Type*} [CommRing R]
def cell (x p y : R) (a b : Bool) : R := if a then (if b then y else x) else (if b then p else 1)
/-- average of a signed question for two INDEPENDENT cells: averages multiply -/
def avg (f : Bool) (c d : Bool → Bool → R) (o : Op) : R :=
  (if o.k = (ask f o.x1 o.p1 o.x2 o.p2).k then 1 else -1) * (c o.x1 o.p1 * d o.x2 o.p2)
inductive Three | x | p | y
deriving DecidableEq
instance : Fintype Three := ⟨{.x, .p, .y}, by intro a; cases a <;> decide⟩
def lx : Three → Bool | .x => true | .p => false | .y => true
def lp : Three → Bool | .x => false | .p => true | .y => true
/-- the link: cell (x,p,y) and a blank cell (1,0,0); add 1 to 2, turn 1, add 1 to 2; then question `i` at 1 and `j` at 2 -/
def link (f : Bool) (x p y : R) (i j : Three) : R :=
  avg f (cell x p y) (cell 1 0 0) (add12 f (turn1 f (add12 f (ask f (lx i) (lp i) (lx j) (lp j)))))
/-- **The link's averages, quantum rule**: rows/columns x, p, y -/
theorem link_quantum (x p y : R) : ∀ i j, link true x p y i j = match i, j with
    | .x, .x => x | .x, .p => p | .p, .x => -p | .p, .p => x | .y, .y => -1 | _, _ => 0 := by
  have h : ∀ i j, add12 true (turn1 true (add12 true (ask true (lx i) (lp i) (lx j) (lp j)))) = match i, j with
    | .x, .x => ask true true false true false | .x, .p => ask true false true false false
    | .p, .x => ⟨2, false, true, true, false⟩ | .p, .p => ask true true false false false | .y, .y => ⟨2, false, false, true, false⟩
    | i, j => add12 true (turn1 true (add12 true (ask true (lx i) (lp i) (lx j) (lp j)))) := by decide +kernel
  have z : ∀ i j, (i, j) ∉ [(Three.x, Three.x), (.x, .p), (.p, .x), (.p, .p), (.y, .y)] →
      (add12 true (turn1 true (add12 true (ask true (lx i) (lp i) (lx j) (lp j))))).p2 = true := by decide +kernel
  intro i j
  cases i <;> cases j <;> simp only [link] <;> first
    | (rw [h]; simp [avg, cell, ask, b4]; done)
    | (rw [h]; simp only [avg, cell, ask, b4]; norm_num [show (2 : ZMod 4) ≠ 1 by decide, show (2 : ZMod 4) ≠ 0 by decide]; done)
    | (unfold avg; rw [z]; · simp [cell]
       · decide)
/-- the same contacts in the ordinary rule: the sign of px is plus -/
theorem link_ordinary (x p y : R) : link false x p y .x .x = x ∧ link false x p y .x .p = p ∧ link false x p y .p .x = p ∧ link false x p y .p .p = x := by
  have h : ∀ i j, (i = .x ∨ i = .p) → (j = .x ∨ j = .p) → add12 false (turn1 false (add12 false (ask false (lx i) (lp i) (lx j) (lp j)))) = match i, j with
    | .x, .x => ask false true false true false | .x, .p => ask false false true false false
    | .p, .x => ask false false true true false | .p, .p => ask false true false false false | i, j => ask false (lx i) (lp i) (lx j) (lp j) := by decide +kernel
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (unfold link; rw [h _ _ (by simp) (by simp)]; simp [avg, cell, ask])
end averages

/-- Bell's value with one minus sign -/
def S (T : Three → Three → ℝ) (i i' j j' : Three) : ℝ := T i j + T i j' + T i' j' - T i' j
theorem S_link (x p y : ℝ) : S (link true x p y) .x .p .x .p = 2 * (x + p) := by simp only [S, link_quantum]; ring

/-! ## The table of xx, pp, yy asked together -/
def s (b : Bool) : ℝ := if b then -1 else 1
/-- a real table of chances for three answers whose product is always `e`, with averages X, P, Y -/
structure Table (e X P Y : ℝ) where
  w : Bool × Bool × Bool → ℝ
  pos : ∀ a, 0 ≤ w a
  one : ∑ a, w a = 1
  prod : ∀ a, s a.1 * s a.2.1 * s a.2.2 ≠ e → w a = 0
  X_ : ∑ a, w a * s a.1 = X
  P_ : ∑ a, w a * s a.2.1 = P
  Y_ : ∑ a, w a * s a.2.2 = Y

/-- quantum rule: the four chances; the first is "all three opposite" -/
theorem chances {X P Y : ℝ} (t : Table (-1) X P Y) : t.w (true, true, true) = (1 - X - P - Y) / 4 ∧ t.w (true, false, false) = (1 - X + P + Y) / 4 ∧
    t.w (false, true, false) = (1 + X - P + Y) / 4 ∧ t.w (false, false, true) = (1 + X + P - Y) / 4 := by
  obtain ⟨w, pos, one, prod, hX, hP, hY⟩ := t
  have z1 := prod (false, false, false) (by norm_num [s]); have z2 := prod (false, true, true) (by norm_num [s])
  have z3 := prod (true, false, true) (by norm_num [s]); have z4 := prod (true, true, false) (by norm_num [s])
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, z1, z2, z3, z4, s] at one hX hP hY
  norm_num at one hX hP hY
  refine ⟨?_, ?_, ?_, ?_⟩ <;> dsimp only <;> linarith

/-- **Two unlike independent cells** -/
theorem unlike {x p y x' p' y' : ℝ} (t : Table (-1) (x * x') (p * p') (y * y')) : x * x' + p * p' + y * y' ≤ 1 ∧ x * x' - p * p' - y * y' ≤ 1 ∧
    p * p' - x * x' - y * y' ≤ 1 ∧ y * y' - x * x' - p * p' ≤ 1 := by
  obtain ⟨h1, h2, h3, h4⟩ := chances t
  have a := t.pos (true, true, true); have b := t.pos (true, false, false); have c := t.pos (false, true, false); have d := t.pos (false, false, true)
  rw [h1] at a; rw [h2] at b; rw [h3] at c; rw [h4] at d
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- **Two alike independent cells**: the exact quantum limit of a cell -/
theorem alike {x p y : ℝ} (t : Table (-1) (x * x) (p * p) (y * y)) : x ^ 2 + p ^ 2 + y ^ 2 ≤ 1 := by
  have := (unlike t).1; nlinarith

/-- **The link made from such a cell and a blank one has S <= 2 sqrt 2**, for any two different questions per side -/
theorem limit {x p y : ℝ} (t : Table (-1) (x * x) (p * p) (y * y)) (i i' j j' : Three) (hi : i ≠ i') (hj : j ≠ j') :
    |S (link true x p y) i i' j j'| ≤ 2 * √2 := by
  have h := alike t
  have q : (0 : ℝ) ≤ √2 := Real.sqrt_nonneg 2
  have qq : √2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have one : 1 ≤ √2 := Real.one_le_sqrt.2 (by norm_num)
  obtain ⟨a1, a2⟩ := abs_le.1 (abs_le_of_sq_le_sq (show (x + p) ^ 2 ≤ √2 ^ 2 by nlinarith only [h, qq, sq_nonneg (x - p), sq_nonneg y]) q)
  obtain ⟨b1, b2⟩ := abs_le.1 (abs_le_of_sq_le_sq (show (x - p) ^ 2 ≤ √2 ^ 2 by nlinarith only [h, qq, sq_nonneg (x + p), sq_nonneg y]) q)
  obtain ⟨c1, c2⟩ := abs_le.1 (abs_le_of_sq_le_sq (show x ^ 2 ≤ 1 ^ 2 by nlinarith only [h, sq_nonneg p, sq_nonneg y]) zero_le_one)
  obtain ⟨d1, d2⟩ := abs_le.1 (abs_le_of_sq_le_sq (show p ^ 2 ≤ 1 ^ 2 by nlinarith only [h, sq_nonneg x, sq_nonneg y]) zero_le_one)
  rw [abs_le]
  cases i <;> cases i' <;> first | exact absurd rfl hi | skip
  all_goals cases j <;> cases j' <;> first | exact absurd rfl hj | skip
  all_goals simp only [S, link_quantum]; constructor <;> linarith only [a1, a2, b1, b2, c1, c2, d1, d2, one]

/-- **Two different links**: S T <= 8. Two tables: the cells as they are, and with one cell turned (x and p change places, y changes sign). -/
theorem two_links {x p y x' p' y' : ℝ} (t : Table (-1) (x * x') (p * p') (y * y')) (t' : Table (-1) (x * p') (p * x') (y * -y')) :
    S (link true x p y) .x .p .x .p * S (link true x' p' y') .x .p .x .p ≤ 8 := by
  rw [S_link, S_link]; nlinarith [(unlike t).1, (unlike t').1]

/-! ## Reached, and what one cell alone allows -/
/-- the limit is reached at x = p = 1/sqrt 2, and the table for two such cells exists -/
theorem reached : S (link true (√2 / 2) (√2 / 2) 0) .x .p .x .p = 2 * √2 ∧ Nonempty (Table (-1) (√2 / 2 * (√2 / 2)) (√2 / 2 * (√2 / 2)) (0 * 0)) := by
  refine ⟨by rw [S_link]; ring, ?_⟩
  have r : √2 / 2 * (√2 / 2) = 1 / 2 := by nlinarith [Real.mul_self_sqrt (show (0 : ℝ) ≤ 2 by norm_num)]
  rw [r]
  refine ⟨⟨fun a => if a = (true, false, false) ∨ a = (false, true, false) then 1/4 else if a = (false, false, true) then 1/2 else 0, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro a; try dsimp only
    split_ifs <;> norm_num
  · simp [Fintype.sum_prod_type]; norm_num
  · rintro ⟨a, b, c⟩; cases a <;> cases b <;> cases c <;> norm_num [s]
  all_goals (simp [Fintype.sum_prod_type, s] <;> norm_num)
/-- one strong cell: S = 4 -/
theorem alone_four : S (link true 1 1 0) .x .p .x .p = 4 := by rw [S_link]; norm_num
/-- all chances of two questions that can be asked together (quantum rule), times 4 -/
def Fine (c d : Bool → Bool → ℤ) : Prop := ∀ a ∈ asks true, ∀ b ∈ asks true, mul true a b = mul true b a →
  ∀ u ∈ [1, -1], ∀ v ∈ [1, -1], 0 ≤ 1 + u * avg true c d a + v * avg true c d b + u * v * avg true c d (mul true a b)
instance (c d) : Decidable (Fine c d) := by unfold Fine; infer_instance
/-- **Control.** One strong cell beside a blank one gives no negative chance at all; two strong ones do. The contacts keep products, so this holds after contacts, too. -/
theorem alone_fine : Fine (cell 1 1 0) (cell 1 0 0) ∧ ¬ Fine (cell 1 1 0) (cell 1 1 0) := by decide +kernel

/-! ## Control: the ordinary rule -/
/-- product +1: "all three opposite" never happens; the other three combinations with two opposites carry the limit -/
theorem ordinary_chances {X P Y : ℝ} (t : Table 1 X P Y) : t.w (true, true, true) = 0 ∧ t.w (true, true, false) = (1 - X - P + Y) / 4 ∧
    t.w (true, false, true) = (1 - X + P - Y) / 4 ∧ t.w (false, true, true) = (1 + X - P - Y) / 4 ∧ t.w (false, false, false) = (1 + X + P + Y) / 4 := by
  obtain ⟨w, pos, one, prod, hX, hP, hY⟩ := t
  have z1 := prod (true, true, true) (by norm_num [s]); have z2 := prod (true, false, false) (by norm_num [s])
  have z3 := prod (false, true, false) (by norm_num [s]); have z4 := prod (false, false, true) (by norm_num [s])
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, z1, z2, z3, z4, s] at one hX hP hY
  norm_num at one hX hP hY
  refine ⟨z1, ?_, ?_, ?_, ?_⟩ <;> dsimp only <;> linarith
/-- two alike cells with y even: the same limit 0.707 for r as in the quantum rule -/
theorem ordinary_two {r : ℝ} (t : Table 1 (r * r) (r * r) (0 * 0)) : r ^ 2 ≤ 1 / 2 := by
  have := t.pos (true, true, false); rw [(ordinary_chances t).2.1] at this; nlinarith
/-- but the limit isn't the ball: a cell with x = p = y = 1 (all digits known) is allowed twice -/
theorem ordinary_ball : Nonempty (Table 1 (1 * 1) (1 * 1) (1 * 1)) := by
  refine ⟨⟨fun a => if a = (false, false, false) then 1 else 0, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro a; try dsimp only
    split_ifs <;> norm_num
  · simp
  · rintro ⟨a, b, c⟩; cases a <;> cases b <;> cases c <;> norm_num [s]
  all_goals (simp only [Fintype.sum_prod_type, Fintype.sum_bool, s]; norm_num)
/-- and the link made by the same contacts never exceeds 2, whatever the cell -/
theorem ordinary_link (x p y : ℝ) (hx : |x| ≤ 1) (hp : |p| ≤ 1) : |S (link false x p y) .x .p .x .p| ≤ 2 ∧ |S (link false x p y) .x .p .p .x| ≤ 2 := by
  obtain ⟨h1, h2, h3, h4⟩ := link_ordinary x p y
  obtain ⟨a, b⟩ := abs_le.1 hx; obtain ⟨c, d⟩ := abs_le.1 hp
  simp only [S, h1, h2, h3, h4]; constructor <;> rw [abs_le] <;> constructor <;> linarith

/-- definite digits (x, p) of one cell with r = 1/2 -/
noncomputable def half (d : Bool × Bool) : ℝ := (1 + s d.1 / 2 + s d.2 / 2) / 4
theorem half_ok : (∀ d, 0 ≤ half d) ∧ ∑ d, half d = 1 ∧ ∑ d, half d * s d.1 = 1/2 ∧ ∑ d, half d * s d.2 = 1/2 ∧ ∑ d, half d * (s d.1 * s d.2) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rintro ⟨a, b⟩; cases a <;> cases b <;> norm_num [half, s]
  all_goals simp only [Fintype.sum_prod_type, Fintype.sum_bool, half, s]; norm_num
/-- **r = 1/2 is always allowed in the ordinary rule**: for any number of alike cells there is one table of definite digits,
and the average of every combined question is the product of the cells' averages. -/
theorem ordinary_half (n : ℕ) : ∃ w : (Fin n → Bool × Bool) → ℝ, (∀ f, 0 ≤ w f) ∧ ∑ f, w f = 1 ∧
    ∀ q : Fin n → Bool × Bool → ℝ, ∑ f, w f * ∏ i, q i (f i) = ∏ i, ∑ d, half d * q i d := by
  have h : ∀ q : Fin n → Bool × Bool → ℝ, ∑ f : Fin n → Bool × Bool, (∏ i, half (f i)) * ∏ i, q i (f i) = ∏ i, ∑ d, half d * q i d := by
    intro q; rw [Fintype.prod_sum]; exact sum_congr rfl fun f _ => prod_mul_distrib.symm
  refine ⟨fun f => ∏ i, half (f i), fun f => prod_nonneg fun i _ => half_ok.1 _, ?_, h⟩
  have := h fun _ _ => 1
  simpa [half_ok.2.1] using this
end Alike
#print axioms Alike.keep_products
#print axioms Alike.sign_of_product
#print axioms Alike.link_quantum
#print axioms Alike.unlike
#print axioms Alike.alike
#print axioms Alike.limit
#print axioms Alike.two_links
#print axioms Alike.reached
#print axioms Alike.alone_four
#print axioms Alike.alone_fine
#print axioms Alike.ordinary_two
#print axioms Alike.ordinary_ball
#print axioms Alike.ordinary_link
#print axioms Alike.ordinary_half
