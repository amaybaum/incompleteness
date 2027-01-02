import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Diagonal
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Order.ConditionallyCompleteLattice.Indexed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # Theorem B: all linear contacts with copy and reciprocity
Part 1: the classification from named premises (`Premises`). Part 2: those premises follow from "no negative chance" for a pair and fresh partners (`Word`).
Part 3: any number of cells (`Made`, `NoNeg`). Part 4: short words on three cells leave exactly two rules (`exactly_two`), and a turn is tied to them (`turn_tied`).
Part 5: both rules meet the premises for any number of cells (`both`), hence the equivalences `exactly_two_iff` and `turn_iff`.
Two cells, separate questions fix the state. A question is a pair (k, l): what is asked at cell 1 and at cell 2; 0 nothing, 1 x, 2 p, 3 y.
An act is a real 16 x 16 matrix: row = question AFTER the act, written by questions BEFORE it. "First V, then W" is `W * V`.
Nothing says that a question goes to a question. -/
namespace Classify
open Finset Matrix
abbrev Q := Fin 4 × Fin 4

/-- the exchange of questions: x2-x1x2, p1-p1p2, y1-y1p2, y2-x1y2, y1x2-p1y2, p1x2-y1y2; the others stay -/
def pi (r : Q) : Q := (![![(0,0),(1,1),(0,2),(1,3)], ![(1,0),(0,1),(1,2),(0,3)], ![(2,2),(3,3),(2,0),(3,1)], ![(3,2),(2,3),(3,0),(2,1)]] : Fin 4 → Fin 4 → Q) r.1 r.2
theorem pi_pi : ∀ r, pi (pi r) = r := by decide +kernel
/-- flips of one cell: 0 nothing; 1: p and y; 2: x and y; 3: x and p -/
def ch (a k : Fin 4) : ℤ := (![![1,1,1,1], ![1,1,-1,-1], ![1,-1,1,-1], ![1,-1,-1,1]] : Fin 4 → Fin 4 → ℤ) a k
def chi (g r : Q) : ℤ := ch g.1 r.1 * ch g.2 r.2
/-- the 16 questions behave in 16 different ways -/
theorem ortho : ∀ c d : Q, ∑ g, chi g c * chi g d = if c = d then 16 else 0 := by decide +kernel
theorem conj : ∀ g, ∃ g', ∀ r, chi g (pi r) = chi g' r := by decide +kernel
theorem orthoR (c d : Q) : ∑ g, (chi g c : ℝ) * chi g d = if c = d then 16 else 0 := by exact_mod_cast ortho c d
/-- flip as an act -/
def D (g : Q) : Matrix Q Q ℝ := diagonal fun r => (chi g r : ℝ)

/-! ## Bounded, with flips: nothing but the exchange is left -/
def n (W : Matrix Q Q ℝ) (r : Q) : ℝ := ∑ c, W r c ^ 2
theorem flip_average (C W : Matrix Q Q ℝ) (r : Q) : ∑ g, n (C * (D g * W)) r = 16 * ∑ k, C r k ^ 2 * n W k := by
  have e : ∀ g c, (C * (D g * W)) r c = ∑ k, C r k * (chi g k * W k c) := fun g c => by
    rw [Matrix.mul_apply]; exact sum_congr rfl fun k _ => by rw [D, Matrix.diagonal_mul]
  calc ∑ g, n (C * (D g * W)) r = ∑ g, ∑ c, ∑ k, ∑ l, (C r k * W k c) * (C r l * W l c) * ((chi g k : ℝ) * chi g l) := by
        refine sum_congr rfl fun g _ => sum_congr rfl fun c _ => ?_
        rw [e, pow_two, sum_mul_sum]; exact sum_congr rfl fun k _ => sum_congr rfl fun l _ => by ring
    _ = ∑ c, ∑ k, ∑ l, (C r k * W k c) * (C r l * W l c) * ∑ g, (chi g k : ℝ) * chi g l := by
        rw [sum_comm]; refine sum_congr rfl fun c _ => ?_
        rw [sum_comm]; refine sum_congr rfl fun k _ => ?_
        rw [sum_comm]; exact sum_congr rfl fun l _ => by rw [mul_sum]
    _ = ∑ c, ∑ k, 16 * (C r k ^ 2 * W k c ^ 2) := by
        refine sum_congr rfl fun c _ => sum_congr rfl fun k _ => ?_
        simp only [orthoR, mul_ite, mul_zero]; rw [sum_ite_eq]; simp only [mem_univ, if_true]; ring
    _ = _ := by rw [sum_comm, mul_sum]; refine sum_congr rfl fun k _ => ?_
                simp only [n, mul_sum]

/-- **Nothing but the exchange is left.** Closed under products, entries at most 1 in size, all flips are acts. Not needed: an undoing act, or an invariant scalar product.
Proof: with d = C(r,c)^2, let `f W` weigh the squared rows r, pi r once and c, pi c forty times. Averaged over the flips, putting C in front of W never lowers f,
and doing it twice raises it by at least d times the squared rows c, pi c. At the supremum of f this is impossible unless d = 0. -/
theorem only_pi (G : Set (Matrix Q Q ℝ)) (one : 1 ∈ G) (mul : ∀ W ∈ G, ∀ V ∈ G, W * V ∈ G) (bd : ∀ W ∈ G, ∀ r c, |W r c| ≤ 1)
    (fl : ∀ g, D g ∈ G) (C : Matrix Q Q ℝ) (hC : C ∈ G) (big : ∀ r, |C r (pi r)| = 1) (r c : Q) (hc : c ≠ pi r) : C r c = 0 := by
  have up : ∀ W ∈ G, ∀ r, n W r ≤ 16 := fun W hW r => by
    have : n W r ≤ ∑ _c : Q, (1 : ℝ) := sum_le_sum fun c _ => by have := bd W hW r c; rw [← sq_abs]; exact pow_le_one₀ (abs_nonneg _) this
    simpa using this
  have n1 : ∀ k, n 1 k = 1 := fun k => by simp [n, Matrix.one_apply]
  have sq1 : ∀ r, C r (pi r) ^ 2 = 1 := fun r => by rw [← sq_abs, big]; norm_num
  have nn : ∀ W r k, 0 ≤ C r k ^ 2 * n W k := fun W r k => mul_nonneg (sq_nonneg _) (sum_nonneg fun _ _ => sq_nonneg _)
  have row : ∀ W s, 16 * n W (pi s) ≤ ∑ g, n (C * (D g * W)) s := fun W s => by
    have b := single_le_sum (f := fun k => C s k ^ 2 * n W k) (fun k _ => nn _ _ _) (mem_univ (pi s))
    rw [sq1, one_mul] at b; rw [flip_average]; linarith
  have rowr : ∀ W, 16 * (n W (pi r) + C r c ^ 2 * n W c) ≤ ∑ g, n (C * (D g * W)) r := fun W => by
    have b : C r (pi r) ^ 2 * n W (pi r) + C r c ^ 2 * n W c ≤ ∑ k, C r k ^ 2 * n W k := by
      rw [← sum_pair (f := fun k => C r k ^ 2 * n W k) hc.symm]
      exact sum_le_sum_of_subset_of_nonneg (subset_univ _) fun k _ _ => nn _ _ _
    rw [sq1, one_mul] at b; rw [flip_average]; linarith
  have rowp : ∀ W s, 16 * n W s ≤ ∑ g, n (C * (D g * W)) (pi s) := fun W s => by have := row W (pi s); rwa [pi_pi] at this
  have next : ∀ W ∈ G, ∀ g, C * (D g * W) ∈ G := fun W hW g => mul _ hC _ (mul _ (fl g) _ hW)
  set d := C r c ^ 2 with hd
  have d0 : 0 ≤ d := sq_nonneg _
  let f : Matrix Q Q ℝ → ℝ := fun W => n W r + n W (pi r) + 40 * (n W c + n W (pi c))
  have ne : Nonempty G := ⟨⟨C, hC⟩⟩
  let w : ℝ := ⨆ W : G, f W.1
  have bdd : BddAbove (Set.range fun W : G => f W.1) := ⟨2592, by
    rintro _ ⟨W, rfl⟩; simp only [f]; linarith [up W.1 W.2 r, up W.1 W.2 (pi r), up W.1 W.2 c, up W.1 W.2 (pi c)]⟩
  have le : ∀ W ∈ G, f W ≤ w := fun W hW => le_ciSup bdd ⟨W, hW⟩
  have gain : ∀ W, 16 * (f W + d * n W c) ≤ ∑ g, f (C * (D g * W)) := fun W => by
    simp only [f, sum_add_distrib, ← mul_sum]; linarith [rowr W, rowp W r, row W c, rowp W c]
  have once : ∀ W ∈ G, f W + d * n W c ≤ w := fun W hW => by
    have : ∑ g, f (C * (D g * W)) ≤ ∑ _g : Q, w := sum_le_sum fun g _ => le _ (next W hW g)
    simp at this; linarith [gain W]
  have twice : ∀ W ∈ G, f W + d * (n W c + n W (pi c)) ≤ w := fun W hW => by
    have : ∑ g, (f (C * (D g * W)) + d * n (C * (D g * W)) c) ≤ ∑ _g : Q, w := sum_le_sum fun g _ => once _ (next W hW g)
    rw [sum_add_distrib, ← mul_sum] at this; simp at this
    linarith [gain W, mul_le_mul_of_nonneg_left (row W c) d0]
  have all : w ≤ (32 * d + 40 * w) / (40 + d) := ciSup_le fun W => by
    rw [le_div_iff₀ (by linarith)]
    have a := twice W.1 W.2
    have b : f W.1 ≤ 32 + 40 * (n W.1 c + n W.1 (pi c)) := by simp only [f]; linarith [up W.1 W.2 r, up W.1 W.2 (pi r)]
    linarith [mul_le_mul_of_nonneg_left b d0]
  rw [le_div_iff₀ (by linarith)] at all
  have big1 : 82 ≤ w := by have := le 1 one; simp only [f, n1] at this; linarith
  have : d = 0 := by linarith [mul_le_mul_of_nonneg_left big1 d0]
  exact pow_eq_zero_iff (two_ne_zero) |>.1 (hd ▸ this)

/-! ## Chances -/
/-- one cell: question k has answer s (as a start), or: question k is asked and answer s looked for -/
def cs (k : Fin 4) (s : ℝ) (q : Fin 4) : ℝ := if q = 0 then 1 else if q = k then s else 0
/-- 4 times the chance of answers s, t to the questions k, l after the act W, for the start "i has answer a, j has answer b" -/
def val (W : Matrix Q Q ℝ) (k : Fin 4) (s : ℝ) (l : Fin 4) (t : ℝ) (i : Fin 4) (a : ℝ) (j : Fin 4) (b : ℝ) : ℝ :=
  ∑ q : Q, ∑ c : Q, cs k s q.1 * cs l t q.2 * W q c * (cs i a c.1 * cs j b c.2)
def pm (s : ℝ) : Prop := s = 1 ∨ s = -1
/-- **no negative chance**, for all 36 starts with one definite question per cell -/
def Good (W : Matrix Q Q ℝ) : Prop := ∀ k l i j : Fin 4, k ≠ 0 → l ≠ 0 → i ≠ 0 → j ≠ 0 → ∀ s t a b, pm s → pm t → pm a → pm b → 0 ≤ val W k s l t i a j b

theorem good_avg (F : Q → Matrix Q Q ℝ) (h : ∀ g, Good (F g)) : Good fun r c => (1/16) * ∑ g, F g r c := by
  intro k l i j hk hl hi hj s t a b hs ht ha hb
  have : val (fun r c => (1/16) * ∑ g, F g r c) k s l t i a j b = (1/16) * ∑ g, val (F g) k s l t i a j b := by
    simp only [val, mul_sum, sum_mul]; symm; rw [sum_comm]
    refine sum_congr rfl fun q _ => ?_
    rw [sum_comm]; exact sum_congr rfl fun c _ => sum_congr rfl fun g _ => by ring
  rw [this]; exact mul_nonneg (by norm_num) (sum_nonneg fun g _ => h g k l i j hk hl hi hj s t a b hs ht ha hb)

/-- the part of an act along the exchange, with entries m r -/
def along (m : Q → ℝ) : Matrix Q Q ℝ := fun r c => if c = pi r then m r else 0
theorem val_along (m : Q → ℝ) (k s l t i a j b) : val (along m) k s l t i a j b = ∑ q : Q, cs k s q.1 * cs l t q.2 * m q * (cs i a (pi q).1 * cs j b (pi q).2) := by
  refine sum_congr rfl fun q _ => ?_
  simp only [along, mul_ite, mul_zero, ite_mul, zero_mul]; rw [sum_ite_eq']; simp
theorem val_diag (d : Q → ℝ) (k s l t i a j b) : val (diagonal d) k s l t i a j b = ∑ q : Q, cs k s q.1 * cs l t q.2 * d q * (cs i a q.1 * cs j b q.2) := by
  refine sum_congr rfl fun q _ => ?_
  simp only [Matrix.diagonal_apply, mul_ite, mul_zero, ite_mul, zero_mul]; rw [sum_ite_eq]; simp

/-- **Premises of the classification** (named) -/
structure Premises (G : Set (Matrix Q Q ℝ)) (C : Matrix Q Q ℝ) : Prop where
  /-- doing nothing is an act, and acts can be done one after the other -/
  one : 1 ∈ G
  mul : ∀ W ∈ G, ∀ V ∈ G, W * V ∈ G
  /-- no negative chance, for any word -/
  good : ∀ W ∈ G, Good W
  /-- the constant stays -/
  const : ∀ W ∈ G, ∀ c, W (0,0) c = if c = (0,0) then 1 else 0
  /-- copy: x1 stays, x2 becomes x1x2; x1x2 contains x2 with factor 1 -/
  hC : C ∈ G
  x1 : ∀ c, C (1,0) c = if c = (1,0) then 1 else 0
  x2 : ∀ c, C (0,1) c = if c = (1,1) then 1 else 0
  xx : C (1,1) (0,1) = 1
  /-- reciprocity: p2 stays, p1 becomes p1p2; p1p2 contains p1 with factor 1 -/
  p2 : ∀ c, C (0,2) c = if c = (0,2) then 1 else 0
  p1 : ∀ c, C (2,0) c = if c = (2,2) then 1 else 0
  pp : C (2,2) (2,0) = 1
  /-- FLIPS: exchanging yes and no of x is an act and reverses y, too; the same for p; on both cells -/
  flips : ∀ g, D g ∈ G
  /-- Y1, Y2: beside a definite p2 (x1) the copy doesn't erase y1 (y2) -/
  y1 : |C (3,0) (3,2)| = 1
  y2 : |C (0,3) (1,3)| = 1

theorem cell_sum : ∀ q q' : Fin 4, cs (if q = 0 then 1 else q) 1 q' + (if q = 0 then 1 else -1) * cs (if q = 0 then 1 else q) (-1) q' = if q = q' then 2 else 0 := by
  intro q q'; fin_cases q <;> fin_cases q' <;> norm_num [cs]

theorem kr (q q' : Q) : (if q.1 = q'.1 then (2:ℝ) else 0) * (if q.2 = q'.2 then 2 else 0) = if q = q' then 4 else 0 := by
  by_cases h1 : q.1 = q'.1
  · by_cases h2 : q.2 = q'.2
    · rw [if_pos h1, if_pos h2, if_pos (Prod.ext h1 h2)]; norm_num
    · rw [if_neg h2, if_neg fun e => h2 (congrArg Prod.snd e), mul_zero]
  · rw [if_neg h1, if_neg fun e => h1 (congrArg Prod.fst e), zero_mul]
theorem pick (W : Matrix Q Q ℝ) (q c : Q) : ∑ q' : Q, ∑ c' : Q, (if q = q' then (4:ℝ) else 0) * W q' c' * (if c = c' then 4 else 0) = 16 * W q c := by
  rw [sum_eq_single q (fun q' _ h => sum_eq_zero fun c' _ => by rw [if_neg h.symm]; ring) (fun h => absurd (mem_univ _) h),
    sum_eq_single c (fun c' _ h => by rw [if_neg h.symm]; ring) (fun h => absurd (mem_univ _) h), if_pos rfl, if_pos rfl]; ring
abbrev I := Fin 2 × Fin 2 × Fin 2 × Fin 2
def sg (i : Fin 2) : ℝ := if i = 0 then 1 else -1
def K (q : Fin 4) : Fin 4 := if q = 0 then 1 else q
def z (q : Fin 4) (i : Fin 2) : ℝ := if q = 0 then 1 else sg i
theorem cell (q q' : Fin 4) : ∑ i, z q i * cs (K q) (sg i) q' = if q = q' then 2 else 0 := by
  rw [← cell_sum q q', Fin.sum_univ_two]; simp [z, sg, K]
theorem cell0 (q q' : Fin 4) : ∑ i, 1 * cs (K q) (sg i) q' = if 0 = q' then 2 else 0 := by
  rw [Fin.sum_univ_two]; fin_cases q <;> fin_cases q' <;> norm_num [K, sg, cs]
def V (W : Matrix Q Q ℝ) (q c : Q) (i : I) : ℝ := val W (K q.1) (sg i.1) (K q.2) (sg i.2.1) (K c.1) (sg i.2.2.1) (K c.2) (sg i.2.2.2)
theorem gen (W : Matrix Q Q ℝ) (q c : Q) (α β γ δ : Fin 2 → ℝ) : ∑ i : I, α i.1 * β i.2.1 * γ i.2.2.1 * δ i.2.2.2 * V W q c i =
    ∑ q' : Q, ∑ c' : Q, ((∑ e, α e * cs (K q.1) (sg e) q'.1) * (∑ f, β f * cs (K q.2) (sg f) q'.2)) * W q' c' * ((∑ g, γ g * cs (K c.1) (sg g) c'.1) * ∑ h, δ h * cs (K c.2) (sg h) c'.2) := by
  simp only [V, val, mul_sum]
  rw [sum_comm]; refine sum_congr rfl fun q' _ => ?_
  rw [sum_comm]; refine sum_congr rfl fun c' _ => ?_
  simp only [Fintype.sum_prod_type, Fin.sum_univ_two]; ring
/-- entries are at most 1 in size: follows from the chances -/
theorem entries {W : Matrix Q Q ℝ} (h : Good W) (c0 : W (0,0) (0,0) = 1) (q c : Q) : |W q c| ≤ 1 := by
  have t1 := gen W q c (z q.1) (z q.2) (z c.1) (z c.2)
  have t0 := gen W q c (fun _ => 1) (fun _ => 1) (fun _ => 1) (fun _ => 1)
  simp only [cell, kr, pick] at t1
  simp only [cell0] at t0
  have k0 : ∀ q' : Q, (if (0 : Fin 4) = q'.1 then (2:ℝ) else 0) * (if (0 : Fin 4) = q'.2 then 2 else 0) = if (0,0) = q' then 4 else 0 := fun q' => kr (0,0) q'
  simp only [k0, pick, c0] at t0
  have K0 : ∀ q, K q ≠ 0 := by decide
  have Spm : ∀ i, pm (sg i) := by intro i; unfold sg pm; split_ifs <;> simp
  have zabs : ∀ q i, |z q i| = 1 := by intro q i; unfold z sg; split_ifs <;> simp
  have le : |16 * W q c| ≤ 16 := by
    rw [← t1]
    refine (abs_sum_le_sum_abs _ _).trans ?_
    rw [show (16 : ℝ) = 16 * 1 by norm_num, ← t0]
    refine sum_le_sum fun i _ => ?_
    have p : 0 ≤ V W q c i := h _ _ _ _ (K0 _) (K0 _) (K0 _) (K0 _) _ _ _ _ (Spm _) (Spm _) (Spm _) (Spm _)
    simp only [abs_mul, zabs, one_mul, abs_of_nonneg p, le_refl]
  rw [abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 16)] at le; linarith

/-- three signed terms: a definite pair fixes the product -/
theorem tool {d1 d2 d3 : ℝ} (h2 : d2 = 1) (h1 : |d1| = 1) (h : ∀ e f, pm e → pm f → 0 ≤ 1 + e * d1 + f * d2 + e * f * d3) : d3 = d1 := by
  have a := h 1 (-1) (Or.inl rfl) (Or.inr rfl); have b := h (-1) (-1) (Or.inr rfl) (Or.inr rfl)
  subst h2; linarith
theorem one_cell (k : Fin 4) (hk : k ≠ 0) (e : ℝ) (g : Fin 4 → ℝ) : ∑ x, cs k e x * g x = g 0 + e * g k := by
  have : ∀ x, cs k e x * g x = (if x = 0 then g x else 0) + if x = k then e * g x else 0 := by
    intro x; unfold cs
    by_cases h0 : x = 0
    · subst h0; simp [hk.symm]
    · by_cases h1 : x = k <;> simp [h0, h1, hk]
  simp only [this, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
theorem two_cells (k l : Fin 4) (hk : k ≠ 0) (hl : l ≠ 0) (e f : ℝ) (g : Q → ℝ) :
    ∑ q : Q, cs k e q.1 * cs l f q.2 * g q = g (0,0) + e * g (k,0) + f * g (0,l) + e * f * g (k,l) := by
  rw [Fintype.sum_prod_type]
  have : ∀ x, ∑ y, cs k e x * cs l f y * g (x, y) = cs k e x * (g (x,0) + f * g (x,l)) := by
    intro x; rw [← one_cell l hl f fun y => g (x,y), mul_sum]; exact sum_congr rfl fun y _ => by ring
  simp only [this]; rw [one_cell k hk e fun x => g (x,0) + f * g (x,l)]; ring
theorem cs_one (k x : Fin 4) (h : x = 0 ∨ x = k) : cs k 1 x = 1 := by
  unfold cs; rcases h with rfl | rfl <;> simp
theorem cs_zero (k x : Fin 4) (s : ℝ) (h : ¬ (x = 0 ∨ x = k)) : cs k s x = 0 := by
  unfold cs; rw [not_or] at h; simp [h.1, h.2]
/-- chances after the exchange part, if the pair (k,l) goes to itself -/
theorem ask_along {m : Q → ℝ} (h : Good (along m)) (k l : Fin 4) (hk : k ≠ 0) (hl : l ≠ 0)
    (st : ∀ q : Q, (q.1 = 0 ∨ q.1 = k) → (q.2 = 0 ∨ q.2 = l) → ((pi q).1 = 0 ∨ (pi q).1 = k) ∧ ((pi q).2 = 0 ∨ (pi q).2 = l))
    (e f : ℝ) (he : pm e) (hf : pm f) : 0 ≤ m (0,0) + e * m (k,0) + f * m (0,l) + e * f * m (k,l) := by
  have := h k l k l hk hl hk hl e f 1 1 he hf (Or.inl rfl) (Or.inl rfl)
  rw [val_along] at this
  rw [← two_cells k l hk hl e f m]
  refine this.trans_eq (sum_congr rfl fun q _ => ?_)
  by_cases a : q.1 = 0 ∨ q.1 = k
  · by_cases b : q.2 = 0 ∨ q.2 = l
    · obtain ⟨c, d⟩ := st q a b; rw [cs_one _ _ c, cs_one _ _ d]; ring
    · rw [cs_zero _ _ _ b]; ring
  · rw [cs_zero _ _ _ a]; ring
theorem ask_diag {d : Q → ℝ} (h : Good (diagonal d)) (k l : Fin 4) (hk : k ≠ 0) (hl : l ≠ 0) (e f : ℝ) (he : pm e) (hf : pm f) :
    0 ≤ d (0,0) + e * d (k,0) + f * d (0,l) + e * f * d (k,l) := by
  have := h k l k l hk hl hk hl e f 1 1 he hf (Or.inl rfl) (Or.inl rfl)
  rw [val_diag] at this
  rw [← two_cells k l hk hl e f d]
  refine this.trans_eq (sum_congr rfl fun q _ => ?_)
  by_cases a : q.1 = 0 ∨ q.1 = k
  · by_cases b : q.2 = 0 ∨ q.2 = l
    · rw [cs_one _ _ a, cs_one _ _ b]; ring
    · rw [cs_zero _ _ _ b]; ring
  · rw [cs_zero _ _ _ a]; ring

/-- the sixteen main entries, from their positivity alone -/
theorem mains {m : Q → ℝ} (g1 : Good (along m)) (g2 : Good (diagonal fun r => m r * m (pi r))) (bd : ∀ r, |m r| ≤ 1)
    (m00 : m (0,0) = 1) (mx1 : m (1,0) = 1) (mx2 : m (0,1) = 1) (mxx : m (1,1) = 1) (mp2 : m (0,2) = 1) (mp1 : m (2,0) = 1) (mpp : m (2,2) = 1)
    (my1 : |m (3,0)| = 1) (my2 : |m (0,3)| = 1) :
    (∀ r, |m r| = 1) ∧ m (1,2) = 1 ∧ m (3,2) = m (3,0) ∧ m (1,3) = m (0,3) ∧ m (2,1) = m (3,3) ∧ m (3,1) = m (2,3) := by
  have a12 : m (1,2) = 1 := tool (d1 := 1) (d2 := 1) rfl abs_one fun e f he hf => by
    have := ask_along g1 1 2 (by decide) (by decide) (by decide) e f he hf; rwa [m00, mx1, mp2] at this
  have a32 : m (3,2) = m (3,0) := tool (d2 := 1) rfl my1 fun e f he hf => by
    have := ask_along g1 3 2 (by decide) (by decide) (by decide) e f he hf; rwa [m00, mp2] at this
  have a13 : m (1,3) = m (0,3) := tool (d2 := 1) rfl my2 fun e f he hf => by
    have := ask_along g1 1 3 (by decide) (by decide) (by decide) f e hf he; rw [m00, mx1] at this; linarith
  have sq1 : m (3,0) * m (3,0) = 1 := by rw [← abs_mul_abs_self, my1]; norm_num
  have p00 : pi (0,0) = (0,0) := rfl
  have p20 : pi (2,0) = (2,2) := rfl
  have p01 : pi (0,1) = (1,1) := rfl
  have p21 : pi (2,1) = (3,3) := rfl
  have p30 : pi (3,0) = (3,2) := rfl
  have p31 : pi (3,1) = (2,3) := rfl
  have b21 : m (2,1) * m (3,3) = 1 := tool (d1 := 1) (d2 := 1) rfl abs_one fun e f he hf => by
    have := ask_diag g2 2 1 (by decide) (by decide) e f he hf
    simp only [p00, p20, p01, p21, m00, mp1, mpp, mx2, mxx, mul_one] at this; linarith
  have b31 : m (3,1) * m (2,3) = 1 := tool (d1 := 1) (d2 := 1) rfl abs_one fun e f he hf => by
    have := ask_diag g2 3 1 (by decide) (by decide) e f he hf
    simp only [p00, p30, p01, p31, m00, mx2, mxx, a32, sq1, mul_one] at this; linarith
  have pair : ∀ {a b : ℝ}, |a| ≤ 1 → |b| ≤ 1 → a * b = 1 → a = b ∧ |a| = 1 ∧ |b| = 1 := by
    intro a b ha hb h
    obtain ⟨a1, a2⟩ := abs_le.1 ha; obtain ⟨b1, b2⟩ := abs_le.1 hb
    have e : a = b := by nlinarith [sq_nonneg (a - b)]
    subst e
    have t : |a| * |a| = 1 := by rw [abs_mul_abs_self]; exact h
    have := abs_nonneg a
    have r : |a| = 1 := by nlinarith
    exact ⟨rfl, r, r⟩
  obtain ⟨e1, e2, e3⟩ := pair (bd _) (bd _) b21
  obtain ⟨f1, f2, f3⟩ := pair (bd _) (bd _) b31
  refine ⟨?_, a12, a32, a13, e1, f1⟩
  have o : ∀ {x : ℝ}, x = 1 → |x| = 1 := by rintro x rfl; exact abs_one
  have b13 : |m (1,3)| = 1 := by rw [a13]; exact my2
  have b32 : |m (3,2)| = 1 := by rw [a32]; exact my1
  have all : ∀ k l : Fin 4, |m (k,l)| = 1 := fun k l => match k, l with
    | 0, 0 => o m00 | 0, 1 => o mx2 | 0, 2 => o mp2 | 0, 3 => my2
    | 1, 0 => o mx1 | 1, 1 => o mxx | 1, 2 => o a12 | 1, 3 => b13
    | 2, 0 => o mp1 | 2, 1 => e2 | 2, 2 => o mpp | 2, 3 => f3
    | 3, 0 => my1 | 3, 1 => f2 | 3, 2 => b32 | 3, 3 => e3
  exact fun r => all r.1 r.2

/-- **Main theorem.** Every linear contact with these premises takes each question to plus or minus ONE question, and only four signs are free. -/
theorem classify {G : Set (Matrix Q Q ℝ)} {C : Matrix Q Q ℝ} (P : Premises G C) :
    (∀ r c, c ≠ pi r → C r c = 0) ∧ (∀ r, |C r (pi r)| = 1) ∧ C (1,2) (1,2) = 1 ∧
    C (3,2) (3,0) = C (3,0) (3,2) ∧ C (1,3) (0,3) = C (0,3) (1,3) ∧ C (2,1) (3,3) = C (3,3) (2,1) ∧ C (3,1) (2,3) = C (2,3) (3,1) := by
  let m : Q → ℝ := fun r => C r (pi r)
  let F : Q → Matrix Q Q ℝ := fun g r c => chi g (pi r) * C r c * chi g c
  have FG : ∀ g, F g ∈ G := fun g => by
    obtain ⟨g', h⟩ := conj g
    have : F g = D g' * (C * D g) := by
      ext r c; rw [D, D, Matrix.diagonal_mul, Matrix.mul_diagonal, ← h]; simp only [F]; ring
    rw [this]; exact P.mul _ (P.flips _) _ (P.mul _ P.hC _ (P.flips _))
  have av : ∀ r c, (1/16) * ∑ g, F g r c = along m r c := by
    intro r c
    have : ∑ g, F g r c = C r c * ∑ g, (chi g (pi r) : ℝ) * chi g c := by rw [mul_sum]; exact sum_congr rfl fun g _ => by simp only [F]; ring
    rw [this, orthoR]; simp only [along, m]
    by_cases h : pi r = c
    · subst h; simp only [if_true]; ring
    · rw [if_neg h, if_neg fun e => h e.symm]; ring
  have av' : (fun r c => (1/16) * ∑ g, F g r c) = along m := funext fun r => funext fun c => av r c
  have g1 : Good (along m) := av' ▸ good_avg F fun g => P.good _ (FG g)
  have inner : ∀ g, (fun r c => (1/16) * ∑ h, (F g * F h) r c) = F g * along m := fun g => by
    funext r c; rw [Matrix.mul_apply]; simp only [← av, Matrix.mul_apply, mul_sum]
    rw [sum_comm]; exact sum_congr rfl fun k _ => sum_congr rfl fun h _ => by ring
  have outer : (fun r c => (1/16) * ∑ g, (F g * along m) r c) = along m * along m := by
    funext r c; rw [Matrix.mul_apply]
    have : ∀ k, along m r k * along m k c = ∑ g, (1/16) * (F g r k * along m k c) := fun k => by rw [← av r k, mul_sum, sum_mul]; exact sum_congr rfl fun g _ => by ring
    simp only [this]; rw [sum_comm]; simp only [Matrix.mul_apply, mul_sum]
  have dg : along m * along m = diagonal fun r => m r * m (pi r) := by
    funext r c; rw [Matrix.mul_apply, Matrix.diagonal_apply]
    rw [sum_eq_single (pi r) (fun k _ hk => by simp only [along]; rw [if_neg hk, zero_mul]) (fun h => absurd (mem_univ _) h)]
    simp only [along, if_true, pi_pi]
    by_cases h : r = c
    · subst h; simp
    · rw [if_neg h, if_neg fun e => h e.symm, mul_zero]
  have g2 : Good (diagonal fun r => m r * m (pi r)) := by
    rw [← dg, ← outer]
    exact good_avg _ fun g => by rw [← inner]; exact good_avg _ fun h => P.good _ (P.mul _ (FG g) _ (FG h))
  have bd : ∀ W ∈ G, ∀ r c, |W r c| ≤ 1 := fun W hW => entries (P.good W hW) (by rw [P.const W hW, if_pos rfl])
  have key := mains (m := m) g1 g2 (fun r => bd C P.hC _ _) ((P.const C P.hC _).trans (if_pos rfl)) ((P.x1 _).trans (if_pos rfl)) ((P.x2 _).trans (if_pos rfl))
    (P.xx) ((P.p2 _).trans (if_pos rfl)) ((P.p1 _).trans (if_pos rfl)) (P.pp) P.y1 P.y2
  exact ⟨fun r c hc => only_pi G P.one P.mul bd P.flips C P.hC key.1 r c hc, key.1, key.2.1, key.2.2.1, key.2.2.2.1, key.2.2.2.2.1, key.2.2.2.2.2⟩

/-! # The flips and "Y isn't erased" follow from positivity
`Word C`: everything that can be done to a pair of cells: the contact, and contacts of ONE of the two cells with a fresh partner (`Lm`, `Rm`), in any order.
No limit, no repetition without end, no turn, no mixing by coins and no sorting by answers is used. -/
abbrev M4 := Matrix (Fin 4) (Fin 4) ℝ
/-- A on the first cell, B on the second -/
def two (A B : M4) : Matrix Q Q ℝ := fun q c => A q.1 c.1 * B q.2 c.2
/-- what the contact does to its control if the target is a fresh cell with P = b, not looked at afterwards -/
def Lm (C : Matrix Q Q ℝ) (b : ℝ) : M4 := fun k c => C (k,0) (c,0) + b * C (k,0) (c,2)
/-- what the contact does to its target if the control is a fresh cell with X = a -/
def Rm (C : Matrix Q Q ℝ) (a : ℝ) : M4 := fun k c => C (0,k) (0,c) + a * C (0,k) (1,c)
inductive Word (C : Matrix Q Q ℝ) : Matrix Q Q ℝ → Prop
  | one : Word C 1
  | mul {W V} : Word C W → Word C V → Word C (W * V)
  | contact : Word C C
  | l1 {b} : pm b → Word C (two (Lm C b) 1)
  | l2 {b} : pm b → Word C (two 1 (Lm C b))
  | r1 {a} : pm a → Word C (two (Rm C a) 1)
  | r2 {a} : pm a → Word C (two 1 (Rm C a))
/-- the prescribed rows: total; X1, X2 (copy); P2, P1 (reciprocity). The other eleven are open. -/
structure Rows (C : Matrix Q Q ℝ) : Prop where
  c0 : ∀ c, C (0,0) c = if c = (0,0) then 1 else 0
  x1 : ∀ c, C (1,0) c = if c = (1,0) then 1 else 0
  x2 : ∀ c, C (0,1) c = if c = (1,1) then 1 else 0
  p2 : ∀ c, C (0,2) c = if c = (0,2) then 1 else 0
  p1 : ∀ c, C (2,0) c = if c = (2,2) then 1 else 0

theorem two_mul (A B A' B' : M4) : two A B * two A' B' = two (A * A') (B * B') := by
  ext q c; simp only [two, Matrix.mul_apply, Fintype.sum_prod_type, sum_mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
theorem two_one : two 1 1 = 1 := by
  ext q c; simp only [two, Matrix.one_apply, Prod.ext_iff]; split_ifs <;> simp_all
theorem row_sum {W : Q → ℝ} {r : Q} (h : ∀ c, W c = if c = r then 1 else 0) (f : Q → ℝ) : ∑ c, W c * f c = f r := by
  simp only [h, ite_mul, one_mul, zero_mul]; rw [sum_ite_eq']; simp

/-- the table after W, for the start "i has answer a, j has answer b" -/
def out (W : Matrix Q Q ℝ) (i : Fin 4) (a : ℝ) (j : Fin 4) (b : ℝ) (q : Q) : ℝ := ∑ c, W q c * (cs i a c.1 * cs j b c.2)
theorem out_mul (W V : Matrix Q Q ℝ) (i a j b q) : out (W * V) i a j b q = ∑ c, W q c * out V i a j b c := by
  simp only [out, Matrix.mul_apply, sum_mul, mul_sum]; rw [sum_comm]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
theorem out_two (A B : M4) (i a j b) (q : Q) : out (two A B) i a j b q = (∑ c, A q.1 c * cs i a c) * ∑ c, B q.2 c * cs j b c := by
  simp only [out, two, Fintype.sum_prod_type, sum_mul_sum]
  exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
theorem good_out {W : Matrix Q Q ℝ} (h : Good W) {k l i j : Fin 4} (hk : k ≠ 0) (hl : l ≠ 0) (hi : i ≠ 0) (hj : j ≠ 0) {s t a b : ℝ} (hs : pm s) (ht : pm t) (ha : pm a) (hb : pm b) :
    0 ≤ out W i a j b (0,0) + s * out W i a j b (k,0) + t * out W i a j b (0,l) + s * t * out W i a j b (k,l) := by
  have := h k l i j hk hl hi hj s t a b hs ht ha hb
  rw [← two_cells k l hk hl s t (out W i a j b)]
  refine this.trans_eq (sum_congr rfl fun q _ => ?_)
  rw [out, mul_sum]; exact sum_congr rfl fun c _ => by ring
theorem p1 : pm 1 := Or.inl rfl
theorem m1 : pm (-1) := Or.inr rfl
theorem pm_mul {a b : ℝ} (ha : pm a) (hb : pm b) : pm (a * b) := by rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp [pm]
theorem pm_neg {a : ℝ} (ha : pm a) : pm (-a) := by rcases ha with rfl | rfl <;> simp [pm]
theorem pm_sq {a : ℝ} (ha : pm a) : a * a = 1 := by rcases ha with rfl | rfl <;> norm_num

/-- one cell: nothing, X and P go to themselves with factors 1, e, f. Nothing is said about Y. -/
structure Sh (A : M4) (e f : ℝ) : Prop where
  h0 : ∀ c, A 0 c = if c = 0 then 1 else 0
  h1 : ∀ c, A 1 c = if c = 1 then e else 0
  h2 : ∀ c, A 2 c = if c = 2 then f else 0
theorem Sh.mul {A B : M4} {e f e' f'} (hA : Sh A e f) (hB : Sh B e' f') : Sh (A * B) (e * e') (f * f') := by
  constructor <;> intro c <;> rw [Matrix.mul_apply]
  · simp only [hA.h0, ite_mul, zero_mul, one_mul]; rw [sum_ite_eq']; simp [hB.h0]
  · simp only [hA.h1, ite_mul, zero_mul]; rw [sum_ite_eq']; simp [hB.h1]
  · simp only [hA.h2, ite_mul, zero_mul]; rw [sum_ite_eq']; simp [hB.h2]
theorem Sh.one : Sh 1 1 1 := by constructor <;> intro c <;> simp only [Matrix.one_apply, eq_comm]
theorem shL {C} (h : Rows C) (b : ℝ) : Sh (Lm C b) 1 b := by
  constructor <;> intro c <;> simp only [Lm, h.c0, h.x1, h.p1] <;> fin_cases c <;> simp
theorem shR {C} (h : Rows C) (a : ℝ) : Sh (Rm C a) a 1 := by
  constructor <;> intro c <;> simp only [Rm, h.c0, h.x2, h.p2] <;> fin_cases c <;> simp

/-- a certain answer a: the product with any other question is a times that question -/
theorem cert {a x y : ℝ} (ha : pm a) (h : ∀ s t, pm s → pm t → 0 ≤ 1 + s * a + t * x + s * t * y) : y = a * x := by
  rcases ha with rfl | rfl
  · have h1 := h (-1) 1 m1 p1; have h2 := h (-1) (-1) m1 m1; linarith
  · have h1 := h 1 1 p1 p1; have h2 := h 1 (-1) p1 m1; linarith
theorem out4 (W : Matrix Q Q ℝ) {i j : Fin 4} (hi : i ≠ 0) (hj : j ≠ 0) (a b : ℝ) (q : Q) :
    out W i a j b q = W q (0,0) + a * W q (i,0) + b * W q (0,j) + a * b * W q (i,j) := by
  rw [← two_cells i j hi hj a b (W q)]; exact sum_congr rfl fun c _ => by ring
section
variable {C : Matrix Q Q ℝ} (R : Rows C) (good : ∀ W, Word C W → Good W)
include R
theorem const {W} (hW : Word C W) : ∀ c, W (0,0) c = if c = (0,0) then 1 else 0 := by
  have t : ∀ {A B : M4}, (∀ c, A 0 c = if c = 0 then 1 else 0) → (∀ c, B 0 c = if c = 0 then 1 else 0) → ∀ c : Q, two A B (0,0) c = if c = (0,0) then 1 else 0 := by
    intro A B hA hB c; simp only [two, hA, hB, Prod.ext_iff]; split_ifs <;> simp_all
  induction hW with
  | one => intro c; simp only [Matrix.one_apply, eq_comm]
  | mul _ _ h1 h2 => intro c; rw [Matrix.mul_apply, row_sum h1]; exact h2 c
  | contact => exact R.c0
  | l1 _ => exact t (shL R _).h0 Sh.one.h0
  | l2 _ => exact t Sh.one.h0 (shL R _).h0
  | r1 _ => exact t (shR R _).h0 Sh.one.h0
  | r2 _ => exact t Sh.one.h0 (shR R _).h0
theorem out0 {W} (hW : Word C W) {i j : Fin 4} (hi : i ≠ 0) (hj : j ≠ 0) (a b) : out W i a j b (0,0) = 1 := by
  rw [out, row_sum (const R hW)]; simp [cs]
include good
theorem out_le {W} (hW : Word C W) {k l i j : Fin 4} (hk : k ≠ 0) (hl : l ≠ 0) (hi : i ≠ 0) (hj : j ≠ 0) {a b : ℝ} (ha : pm a) (hb : pm b) : |out W i a j b (k,l)| ≤ 1 := by
  have g := fun {s t} (hs : pm s) (ht : pm t) => good_out (good W hW) hk hl hi hj hs ht ha hb
  have h1 := g p1 p1; have h2 := g m1 m1; have h3 := g p1 m1; have h4 := g m1 p1
  rw [out0 R hW hi hj] at h1 h2 h3 h4
  rw [abs_le]; constructor <;> linarith
/-- after any word V do the contact and ask P of cell 1 with X of cell 2 -/
theorem ask {V} (hV : Word C V) {i j : Fin 4} (hi : i ≠ 0) (hj : j ≠ 0) {s t a b : ℝ} (hs : pm s) (ht : pm t) (ha : pm a) (hb : pm b) :
    0 ≤ 1 + t * out V i a j b (2,2) + s * out V i a j b (1,1) + t * s * ∑ c, C (2,1) c * out V i a j b c := by
  have := good_out (good _ (.mul .contact hV)) (k := 2) (l := 1) (by decide) (by decide) hi hj ht hs ha hb
  rwa [out0 R (.mul .contact hV) hi hj, out_mul, out_mul, out_mul, row_sum R.p1, row_sum R.x2] at this
/-- the rows for X1X2 and P1P2, as far as they are needed -/
theorem inPart : C (1,1) (0,1) = 1 ∧ C (2,2) (2,0) = 1 ∧ out C 2 1 1 1 (1,1) = 1 ∧ out C 2 1 1 1 (2,2) = 1 := by
  have n1 : (1 : Fin 4) ≠ 0 := by decide
  have n2 : (2 : Fin 4) ≠ 0 := by decide
  have gw : Word C C := .contact
  have x : ∀ {a b}, pm a → pm b → out C 1 a 1 b (1,1) = b := fun {a b} ha hb => by
    have e1 : out C 1 a 1 b (1,0) = a := by rw [out, row_sum R.x1]; simp [cs]
    have e2 : out C 1 a 1 b (0,1) = a * b := by rw [out, row_sum R.x2]; simp [cs]
    have := cert ha fun s t hs ht => by have := good_out (good C gw) (k := 1) (l := 1) n1 n1 n1 n1 hs ht ha hb; rwa [out0 R gw n1 n1, e1, e2] at this
    rw [this, ← mul_assoc, pm_sq ha, one_mul]
  have p : ∀ {a b}, pm a → pm b → out C 2 a 2 b (2,2) = a := fun {a b} ha hb => by
    have e1 : out C 2 a 2 b (0,2) = b := by rw [out, row_sum R.p2]; simp [cs]
    have e2 : out C 2 a 2 b (2,0) = a * b := by rw [out, row_sum R.p1]; simp [cs]
    have := cert (x := a * b) (y := out C 2 a 2 b (2,2)) hb fun s t hs ht => by have := good_out (good C gw) (k := 2) (l := 2) n2 n2 n2 n2 ht hs ha hb; rw [out0 R gw n2 n2, e1, e2] at this; rw [mul_comm s t]; linarith
    rw [this, mul_comm a b, ← mul_assoc, pm_sq hb, one_mul]
  have x1 := x p1 p1; have x2 := x p1 m1; have x3 := x m1 p1; have x4 := x m1 m1
  have q1 := p p1 p1; have q2 := p p1 m1; have q3 := p m1 p1; have q4 := p m1 m1
  rw [out4 _ n1 n1] at x1 x2 x3 x4
  rw [out4 _ n2 n2] at q1 q2 q3 q4
  have b := fun {k a b} (hk : k ≠ 0) (ha : pm a) (hb : pm b) => abs_le.1 (out_le R good gw (k := k) (l := k) (i := 2) (j := 1) hk hk n2 n1 ha hb)
  have a1 := b n1 p1 p1; have a2 := b n1 p1 m1; have a3 := b n1 m1 p1; have a4 := b n1 m1 m1
  have c1 := b n2 p1 p1; have c2 := b n2 p1 m1; have c3 := b n2 m1 p1; have c4 := b n2 m1 m1
  rw [out4 _ n2 n1] at a1 a2 a3 a4 c1 c2 c3 c4 ⊢
  rw [out4 _ n2 n1]
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩
end

/-! ## The family 1, P, P', PP' made with fresh partners -/
def Pm (C : Matrix Q Q ℝ) : M4 := Lm C 1 * Lm C (-1)
def Pm' (C : Matrix Q Q ℝ) : M4 := Rm C 1 * Rm C (-1)
def fam (C : Matrix Q Q ℝ) : Fin 4 → M4 := ![1, Pm C, Pm' C, Pm C * Pm' C]
def X4 : Fin 4 → ℝ := ![1, 1, -1, -1]
def Z4 : Fin 4 → ℝ := ![1, -1, 1, -1]
theorem X4pm (i) : pm (X4 i) := by fin_cases i <;> simp [X4, pm]
theorem Z4pm (i) : pm (Z4 i) := by fin_cases i <;> simp [Z4, pm]
theorem famSh {C} (R : Rows C) (i : Fin 4) : Sh (fam C i) (X4 i) (Z4 i) := by
  have a : Sh (Pm C) 1 (-1) := by simpa [Pm] using (shL R 1).mul (shL R (-1))
  have b : Sh (Pm' C) (-1) 1 := by simpa [Pm'] using (shR R 1).mul (shR R (-1))
  have c : Sh (Pm C * Pm' C) (-1) (-1) := by simpa using a.mul b
  fin_cases i
  exacts [Sh.one, a, b, c]
theorem word1 {C : Matrix Q Q ℝ} (i : Fin 4) : Word C (two (fam C i) 1) := by
  have a : Word C (two (Pm C) 1) := by have := Word.mul (Word.l1 (C := C) p1) (.l1 m1); rwa [two_mul, one_mul] at this
  have b : Word C (two (Pm' C) 1) := by have := Word.mul (Word.r1 (C := C) p1) (.r1 m1); rwa [two_mul, one_mul] at this
  have c : Word C (two (Pm C * Pm' C) 1) := by have := a.mul b; rwa [two_mul, one_mul] at this
  fin_cases i
  · change Word C (two 1 1); rw [two_one]; exact .one
  exacts [a, b, c]
theorem word2 {C : Matrix Q Q ℝ} (i : Fin 4) : Word C (two 1 (fam C i)) := by
  have a : Word C (two 1 (Pm C)) := by have := Word.mul (Word.l2 (C := C) p1) (.l2 m1); rwa [two_mul, one_mul] at this
  have b : Word C (two 1 (Pm' C)) := by have := Word.mul (Word.r2 (C := C) p1) (.r2 m1); rwa [two_mul, one_mul] at this
  have c : Word C (two 1 (Pm C * Pm' C)) := by have := a.mul b; rwa [two_mul, one_mul] at this
  fin_cases i
  · change Word C (two 1 1); rw [two_one]; exact .one
  exacts [a, b, c]
theorem wordF {C : Matrix Q Q ℝ} (i j : Fin 4) : Word C (two (fam C i) (fam C j)) := by
  have := (word1 (C := C) i).mul (word2 j); rwa [two_mul, one_mul, mul_one] at this
/-- summed with signs, everything but Y cancels -/
theorem famSum {C} (R : Rows C) (k d : Fin 4) (hk : k ≠ 3) : ∑ i, X4 i * Z4 i * fam C i k d = 0 := by
  have : k = 0 ∨ k = 1 ∨ k = 2 := by revert k; decide
  rw [Fin.sum_univ_four]
  rcases this with rfl | rfl | rfl
  · simp only [(famSh R _).h0]; split_ifs <;> simp [X4, Z4]
  · simp only [(famSh R _).h1]; split_ifs <;> simp [X4, Z4]
  · simp only [(famSh R _).h2]; split_ifs <;> simp [X4, Z4]

section
variable {C : Matrix Q Q ℝ} (R : Rows C) (good : ∀ W, Word C W → Good W)
include R good
/-- **Sixteen words.** Contact, flips made with fresh partners, contact again; start P = 1, X = 1; ask P1 and X2.
Each word forces new P1X2 = plus or minus 1. In the signed sum only Y1Y2 survives, so it must carry everything. -/
theorem sixteen : |C (2,1) (3,3)| = 1 ∧ ∀ i j, C (2,1) (3,3) * (X4 i * Z4 i * (X4 j * Z4 j) * out (two (fam C i) (fam C j) * C) 2 1 1 1 (3,3)) = 1 := by
  let H := C (2,1) (3,3)
  let o : Fin 4 → Fin 4 → Q → ℝ := fun i j => out (two (fam C i) (fam C j) * C) 2 1 1 1
  have oe : ∀ i j q, o i j q = ∑ d, two (fam C i) (fam C j) q d * out C 2 1 1 1 d := fun i j q => out_mul _ _ _ _ _ _ _
  have w11 : out C 2 1 1 1 (1,1) = 1 := (inPart R good).2.2.1
  have w22 : out C 2 1 1 1 (2,2) = 1 := (inPart R good).2.2.2
  have r11 : ∀ i j, o i j (1,1) = X4 i * X4 j := fun i j => by
    rw [oe, Fintype.sum_prod_type, sum_eq_single 1, sum_eq_single 1]
    · simp only [two, (famSh R _).h1, if_true, w11, mul_one]
    · intro d _ hd; simp only [two, (famSh R _).h1, if_neg hd]; ring
    · simp
    · intro d _ hd; exact sum_eq_zero fun d' _ => by simp only [two, (famSh R _).h1, if_neg hd]; ring
    · simp
  have r22 : ∀ i j, o i j (2,2) = Z4 i * Z4 j := fun i j => by
    rw [oe, Fintype.sum_prod_type, sum_eq_single 2, sum_eq_single 2]
    · simp only [two, (famSh R _).h2, if_true, w22, mul_one]
    · intro d _ hd; simp only [two, (famSh R _).h2, if_neg hd]; ring
    · simp
    · intro d _ hd; exact sum_eq_zero fun d' _ => by simp only [two, (famSh R _).h2, if_neg hd]; ring
    · simp
  have big : ∀ i j, 1 ≤ X4 i * Z4 i * (X4 j * Z4 j) * ∑ c, C (2,1) c * o i j c := fun i j => by
    have a := ask R good ((wordF i j).mul .contact) (i := 2) (j := 1) (by decide) (by decide) (pm_neg (pm_mul (X4pm i) (X4pm j))) (pm_neg (pm_mul (Z4pm i) (Z4pm j))) p1 p1
    change 0 ≤ 1 + _ * o i j (2,2) + _ * o i j (1,1) + _ * ∑ c, C (2,1) c * o i j c at a
    rw [r11, r22] at a
    have e1 := pm_sq (pm_mul (X4pm i) (X4pm j)); have e2 := pm_sq (pm_mul (Z4pm i) (Z4pm j))
    linarith
  have total : ∑ i, ∑ j, X4 i * Z4 i * (X4 j * Z4 j) * ∑ c, C (2,1) c * o i j c = ∑ i, ∑ j, H * (X4 i * Z4 i * (X4 j * Z4 j) * o i j (3,3)) := by
    have S : ∀ c, ∑ i, ∑ j, X4 i * Z4 i * (X4 j * Z4 j) * o i j c = ∑ d : Q, (∑ i, X4 i * Z4 i * fam C i c.1 d.1) * (∑ j, X4 j * Z4 j * fam C j c.2 d.2) * out C 2 1 1 1 d := fun c => by
      conv_lhs => simp only [oe, mul_sum, two]
      conv_lhs => enter [2, i]; rw [sum_comm]
      rw [sum_comm]; refine sum_congr rfl fun d _ => ?_
      rw [sum_mul_sum, sum_mul]; refine sum_congr rfl fun i _ => ?_
      rw [sum_mul]; exact sum_congr rfl fun j _ => by ring
    have z : ∀ c : Q, c ≠ (3,3) → ∑ i, ∑ j, X4 i * Z4 i * (X4 j * Z4 j) * o i j c = 0 := fun c hc => by
      rw [S]; refine sum_eq_zero fun d _ => ?_
      by_cases h : c.1 = 3
      · rw [famSum R c.2 d.2 fun h' => hc (Prod.ext h h')]; ring
      · rw [famSum R c.1 d.1 h]; ring
    calc _ = ∑ c, C (2,1) c * ∑ i, ∑ j, X4 i * Z4 i * (X4 j * Z4 j) * o i j c := by
          simp only [mul_sum]
          conv_lhs => enter [2, i]; rw [sum_comm]
          rw [sum_comm]; exact sum_congr rfl fun c _ => sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
      _ = C (2,1) (3,3) * ∑ i, ∑ j, X4 i * Z4 i * (X4 j * Z4 j) * o i j (3,3) := sum_eq_single _ (fun c _ hc => by rw [z c hc, mul_zero]) (by simp)
      _ = _ := by simp only [mul_sum]; rfl
  have hH : |H| ≤ 1 := entries (good _ .contact) (by rw [R.c0, if_pos rfl]) _ _
  have ho : ∀ i j, |o i j (3,3)| ≤ 1 := fun i j => out_le R good ((wordF i j).mul .contact) (by decide) (by decide) (by decide) (by decide) p1 p1
  have ab : ∀ {a : ℝ}, pm a → |a| = 1 := by rintro a (rfl | rfl) <;> simp
  have small : ∀ i j, H * (X4 i * Z4 i * (X4 j * Z4 j) * o i j (3,3)) ≤ 1 := fun i j => by
    refine (le_abs_self _).trans ?_
    rw [abs_mul, abs_mul, ab (pm_mul (pm_mul (X4pm i) (Z4pm i)) (pm_mul (X4pm j) (Z4pm j))), one_mul]
    exact mul_le_one₀ hH (abs_nonneg _) (ho i j)
  have eq : ∀ i j, H * (X4 i * Z4 i * (X4 j * Z4 j) * o i j (3,3)) = 1 := by
    have s0 : ∑ p : Q, (1 - H * (X4 p.1 * Z4 p.1 * (X4 p.2 * Z4 p.2) * o p.1 p.2 (3,3))) ≤ 0 := by
      rw [sum_sub_distrib, Fintype.sum_prod_type (f := fun p : Q => H * _), ← total]
      have : ∑ i : Fin 4, ∑ j : Fin 4, (1:ℝ) ≤ _ := sum_le_sum fun i _ => sum_le_sum fun j _ => big i j
      simp at this ⊢; linarith
    have nn : ∀ p ∈ (univ : Finset Q), 0 ≤ 1 - H * (X4 p.1 * Z4 p.1 * (X4 p.2 * Z4 p.2) * o p.1 p.2 (3,3)) := fun p _ => by linarith [small p.1 p.2]
    intro i j
    have := (sum_eq_zero_iff_of_nonneg nn).1 (le_antisymm s0 (sum_nonneg nn)) (i,j) (mem_univ _)
    linarith
  refine ⟨le_antisymm hH ?_, eq⟩
  have := congrArg abs (eq 0 0)
  rw [abs_mul, abs_mul, ab (pm_mul (pm_mul (X4pm _) (Z4pm _)) (pm_mul (X4pm _) (Z4pm _))), one_mul, abs_one] at this
  have b := mul_le_mul_of_nonneg_left (ho 0 0) (abs_nonneg H); linarith
end

theorem cast_m1 : ((-1 : ℤ) : ℝ) = -1 := by norm_num
theorem ch0 (i) : (ch i 0 : ℝ) = 1 := match i with | 0 | 1 | 2 | 3 => Int.cast_one
theorem ch1 (i) : (ch i 1 : ℝ) = X4 i := match i with | 0 | 1 => Int.cast_one | 2 | 3 => cast_m1
theorem ch2 (i) : (ch i 2 : ℝ) = Z4 i := match i with | 0 | 2 => Int.cast_one | 1 | 3 => cast_m1

theorem pick1 (m : Fin 4) (e : ℝ) (f : Fin 4 → ℝ) : ∑ d, (if d = m then e else 0) * f d = e * f m := by
  simp only [ite_mul, zero_mul]; rw [sum_ite_eq']; simp

theorem chi_sq : ∀ g r, chi g r * chi g r = 1 := by decide +kernel

section
variable {C : Matrix Q Q ℝ} (R : Rows C) (good : ∀ W, Word C W → Good W)
include R good
/-- if exactly one of X1X2, P1P2 is definite and the other even, new P1X2 is even -/
theorem null {V} (hV : Word C V) {i j : Fin 4} (hi : i ≠ 0) (hj : j ≠ 0) {a b : ℝ} (ha : pm a) (hb : pm b)
    (h : (out V i a j b (1,1) = 1 ∧ out V i a j b (2,2) = 0) ∨ (out V i a j b (1,1) = 0 ∧ out V i a j b (2,2) = 1)) : ∑ c, C (2,1) c * out V i a j b c = 0 := by
  have g := fun {s t} (hs : pm s) (ht : pm t) => ask R good hV hi hj hs ht ha hb
  rcases h with ⟨e1, e2⟩ | ⟨e1, e2⟩
  · have h1 := g m1 p1; have h2 := g m1 m1; rw [e1, e2] at h1 h2; linarith
  · have h1 := g p1 m1; have h2 := g m1 m1; rw [e1, e2] at h1 h2; linarith
/-- **No tilt.** A cell on which something was done has X = e (or P = e) and the other of the two even. Then Y is even, too. -/
theorem flat {A : M4} (w1 : Word C (two A 1)) (w2 : Word C (two 1 A)) {i k : Fin 4} (hi : i ≠ 0) (hk : k = 1 ∨ k = 2) {a e : ℝ} (ha : pm a) (he : pm e)
    (hv : ∀ l, l ≠ 3 → ∑ d, A l d * cs i a d = cs k e l) : ∑ d, A 3 d * cs i a d = 0 := by
  let v : Fin 4 → ℝ := fun l => ∑ d, A l d * cs i a d
  let v' : Fin 4 → ℝ := cs k e
  have k0 : k ≠ 0 := by rcases hk with rfl | rfl <;> decide
  have v'3 : v' 3 = 0 := by rcases hk with rfl | rfl <;> simp [v', cs]
  have idc : ∀ (j : Fin 4) (b : ℝ) (l : Fin 4), ∑ d, (1 : M4) l d * cs j b d = cs j b l := fun j b l => by simp [Matrix.one_apply]
  have w12 : Word C (two A A) := by have := w1.mul w2; rwa [two_mul, one_mul, mul_one] at this
  have w00 : Word C (two 1 1) := by rw [two_one]; exact .one
  have par : ∀ {f g : Fin 4 → ℝ}, (∀ l, l ≠ 3 → f l = v' l) → (∀ l, l ≠ 3 → g l = v' l) → (f 1 * g 1 = 1 ∧ f 2 * g 2 = 0) ∨ (f 1 * g 1 = 0 ∧ f 2 * g 2 = 1) := by
    intro f g hf hg
    rw [hf 1 (by decide), hg 1 (by decide), hf 2 (by decide), hg 2 (by decide)]
    rcases hk with rfl | rfl
    · left; simp [v', cs, pm_sq he]
    · right; simp [v', cs, pm_sq he]
  have e11 : ∑ c : Q, C (2,1) c * (v c.1 * v c.2) = 0 := by
    have := null R good w12 hi hi ha ha (by simp only [out_two]; exact par hv hv); simpa only [out_two] using this
  have e10 : ∑ c : Q, C (2,1) c * (v c.1 * v' c.2) = 0 := by
    have := null R good w1 hi k0 ha he (by simp only [out_two, idc]; exact par hv fun _ _ => rfl); simpa only [out_two, idc] using this
  have e01 : ∑ c : Q, C (2,1) c * (v' c.1 * v c.2) = 0 := by
    have := null R good w2 k0 hi he ha (by simp only [out_two, idc]; exact par (fun _ _ => rfl) hv); simpa only [out_two, idc] using this
  have e00 : ∑ c : Q, C (2,1) c * (v' c.1 * v' c.2) = 0 := by
    have := null R good w00 k0 k0 he he (by simp only [out_two, idc]; exact par (fun _ _ => rfl) fun _ _ => rfl); simpa only [out_two, idc] using this
  have tot : ∑ c : Q, C (2,1) c * ((v c.1 - v' c.1) * (v c.2 - v' c.2)) = 0 := by
    have : ∑ c : Q, C (2,1) c * ((v c.1 - v' c.1) * (v c.2 - v' c.2)) = ∑ c : Q, C (2,1) c * (v c.1 * v c.2) - ∑ c : Q, C (2,1) c * (v c.1 * v' c.2) - ∑ c : Q, C (2,1) c * (v' c.1 * v c.2) + ∑ c : Q, C (2,1) c * (v' c.1 * v' c.2) := by
      rw [← sum_sub_distrib, ← sum_sub_distrib, ← sum_add_distrib]; exact sum_congr rfl fun c _ => by ring
    rw [this, e11, e10, e01, e00]; ring
  rw [sum_eq_single (3,3)] at tot
  · simp only [v'3, sub_zero] at tot
    have H := (sixteen R good).1
    rcases mul_eq_zero.1 tot with h | h
    · rw [h] at H; norm_num at H
    · exact mul_self_eq_zero.1 h
  · intro c _ hc
    by_cases h : c.1 = 3
    · have h2 : c.2 ≠ 3 := fun h' => hc (Prod.ext h h')
      rw [show v c.2 = v' c.2 from hv _ h2]; ring
    · rw [show v c.1 = v' c.1 from hv _ h]; ring
  · simp
/-- so Y goes to a multiple of Y -/
theorem diag3 {A : M4} {e f : ℝ} (S : Sh A e f) (he : pm e) (hf : pm f) (w1 : Word C (two A 1)) (w2 : Word C (two 1 A)) : ∀ c, A 3 c = if c = 3 then A 3 3 else 0 := by
  have x : ∀ {a}, pm a → A 3 0 + a * A 3 1 = 0 := fun {a} ha => by
    have := flat R good w1 w2 (i := 1) (k := 1) (by decide) (.inl rfl) ha (pm_mul he ha) (fun l hl => by
      have : l = 0 ∨ l = 1 ∨ l = 2 := by revert l; decide
      rcases this with rfl | rfl | rfl
      · simp only [S.h0]; rw [pick1]; simp [cs]
      · simp only [S.h1]; rw [pick1]; simp [cs]
      · simp only [S.h2]; rw [pick1]; simp [cs])
    simp [cs, Fin.sum_univ_four] at this; linarith
  have p : ∀ {a}, pm a → A 3 0 + a * A 3 2 = 0 := fun {a} ha => by
    have := flat R good w1 w2 (i := 2) (k := 2) (by decide) (.inr rfl) ha (pm_mul hf ha) (fun l hl => by
      have : l = 0 ∨ l = 1 ∨ l = 2 := by revert l; decide
      rcases this with rfl | rfl | rfl
      · simp only [S.h0]; rw [pick1]; simp [cs]
      · simp only [S.h1]; rw [pick1]; simp [cs]
      · simp only [S.h2]; rw [pick1]; simp [cs])
    simp [cs, Fin.sum_univ_four] at this; linarith
  have a1 := x p1; have a2 := x m1; have b1 := p p1; have b2 := p m1
  intro c; fin_cases c <;> simp <;> linarith
/-- **Two uses of a fresh partner, with P = 1 and P = -1, reverse Y; and one use never shrinks Y.** `g`: factor of Y. -/
theorem reverse {A B : M4} {i0 : Fin 4} (S : Sh A 1 1 ∨ Sh A 1 (-1) ∨ Sh A (-1) 1) (S' : Sh B 1 1 ∨ Sh B 1 (-1) ∨ Sh B (-1) 1)
    (a1 : Word C (two A 1)) (a2 : Word C (two 1 A)) (b1 : Word C (two B 1)) (b2 : Word C (two 1 B)) (h : fam C i0 = A * B) (hi : X4 i0 * Z4 i0 = -1) :
    A 3 3 * B 3 3 = -1 ∧ |A 3 3| = 1 ∧ |B 3 3| = 1 ∧ (∀ c, A 3 c = if c = 3 then A 3 3 else 0) ∧ ∀ c, B 3 c = if c = 3 then B 3 3 else 0 := by
  have dg : ∀ {A : M4}, (Sh A 1 1 ∨ Sh A 1 (-1) ∨ Sh A (-1) 1) → Word C (two A 1) → Word C (two 1 A) → ∀ c, A 3 c = if c = 3 then A 3 3 else 0 := by
    rintro A (S | S | S) w1 w2
    exacts [diag3 R good S p1 p1 w1 w2, diag3 R good S p1 m1 w1 w2, diag3 R good S m1 p1 w1 w2]
  have dA := dg S a1 a2; have dB := dg S' b1 b2
  obtain ⟨hH, all⟩ := sixteen R good
  have o1 : ∀ {A : M4}, (∀ c, A 3 c = if c = 3 then A 3 3 else 0) → out (two A 1 * C) 2 1 1 1 (3,3) = A 3 3 * out C 2 1 1 1 (3,3) := fun {A} hA => by
    rw [out_mul, sum_eq_single (3,3)]
    · simp [two]
    · intro c _ hc
      by_cases h : c.1 = 3
      · have h2 : ¬ 3 = c.2 := fun h' => hc (Prod.ext h h'.symm)
        simp [two, h2]
      · simp only [two]; rw [hA, if_neg h]; ring
    · simp
  have dAB : (A * B) 3 3 = A 3 3 * B 3 3 := by rw [Matrix.mul_apply, sum_eq_single 3 (fun c _ hc => by rw [dA, if_neg hc, zero_mul]) (by simp)]
  have dAB' : ∀ c, (A * B) 3 c = if c = 3 then (A * B) 3 3 else 0 := fun c => by
    rw [dAB, Matrix.mul_apply, sum_eq_single 3 (fun c _ hc => by rw [dA, if_neg hc, zero_mul]) (by simp), dB]; split_ifs <;> simp
  have f0 : fam C 0 = 1 := rfl
  have z0 := all 0 0; have z1 := all i0 0
  have w0 : out (two (1 : M4) 1 * C) 2 1 1 1 (3,3) = out C 2 1 1 1 (3,3) := by rw [two_one, one_mul]
  rw [f0, w0] at z0
  rw [f0, h, o1 dAB', dAB, hi] at z1
  have x0 : X4 0 * Z4 0 = 1 := by simp [X4, Z4]
  rw [x0] at z0 z1
  set w := out C 2 1 1 1 (3,3)
  have hw : |w| = 1 := by
    have := congrArg abs z0; rw [abs_mul, hH] at this; simpa using this
  have pr : A 3 3 * B 3 3 = -1 := by
    have : C (2,1) (3,3) * w = 1 := by linarith
    have e : A 3 3 * B 3 3 * (C (2,1) (3,3) * w) = -1 := by linarith
    rwa [this, mul_one] at e
  have le : ∀ {A : M4}, (∀ c, A 3 c = if c = 3 then A 3 3 else 0) → Word C (two A 1) → |A 3 3| ≤ 1 := fun {A} hA wA => by
    have := out_le R good (wA.mul .contact) (k := 3) (l := 3) (i := 2) (j := 1) (by decide) (by decide) (by decide) (by decide) p1 p1
    rwa [o1 hA, abs_mul, hw, mul_one] at this
  have lA := le dA a1; have lB := le dB b1
  have ab : |A 3 3| * |B 3 3| = 1 := by rw [← abs_mul, pr]; simp
  have nA := abs_nonneg (A 3 3); have nB := abs_nonneg (B 3 3)
  exact ⟨pr, le_antisymm lA (by linarith [mul_le_mul_of_nonneg_left lB nA]), le_antisymm lB (by linarith [mul_le_mul_of_nonneg_right lA nB]), dA, dB⟩

/-- **Y isn't erased, and both flips are words.** -/
theorem flips : (∀ g, Word C (D g)) ∧ |C (3,0) (3,2)| = 1 ∧ |C (0,3) (1,3)| = 1 := by
  have l := reverse R good (A := Lm C 1) (B := Lm C (-1)) (i0 := 1) (.inl (shL R 1)) (.inr (.inl (shL R (-1)))) (.l1 p1) (.l2 p1) (.l1 m1) (.l2 m1) rfl (by simp [X4, Z4])
  have r := reverse R good (A := Rm C 1) (B := Rm C (-1)) (i0 := 2) (.inl (shR R 1)) (.inr (.inr (shR R (-1)))) (.r1 p1) (.r2 p1) (.r1 m1) (.r2 m1) rfl (by simp [X4, Z4])
  have key : ∀ {x y : ℝ}, (x + 1 * y) * (x + -1 * y) = -1 → |x + 1 * y| = 1 → |x + -1 * y| = 1 → |y| = 1 := by
    intro x y h h1 h2
    have e1 : (x + 1 * y) ^ 2 = 1 := by rw [← sq_abs, h1]; norm_num
    have e2 : (x + -1 * y) ^ 2 = 1 := by rw [← sq_abs, h2]; norm_num
    have : |y| ^ 2 = 1 := by rw [sq_abs]; linarith
    have n := abs_nonneg y
    rcases mul_eq_zero.1 (show (|y| - 1) * (|y| + 1) = 0 by linarith) with h | h <;> linarith
  have dm : ∀ {A B : M4} {i : Fin 4}, fam C i = A * B → A 3 3 * B 3 3 = -1 → (∀ c, A 3 c = if c = 3 then A 3 3 else 0) → (∀ c, B 3 c = if c = 3 then B 3 3 else 0) → ∀ c, fam C i 3 c = if c = 3 then -1 else 0 := by
    intro A B i h pr dA dB c
    rw [h, Matrix.mul_apply, sum_eq_single 3 (fun c _ hc => by rw [dA, if_neg hc, zero_mul]) (by simp), dB]
    split_ifs
    · exact pr
    · ring
  have f1 := dm (i := 1) rfl l.1 l.2.2.2.1 l.2.2.2.2
  have f2 := dm (i := 2) rfl r.1 r.2.2.2.1 r.2.2.2.2
  have f3 : ∀ c, fam C 3 3 c = if c = 3 then 1 else 0 := fun c => by
    change (fam C 1 * fam C 2) 3 c = _
    rw [Matrix.mul_apply, sum_eq_single 3 (fun c _ hc => by rw [f1, if_neg hc, zero_mul]) (by simp), f1, f2]; by_cases h : c = 3 <;> simp [h]
  have fd : ∀ i k c, fam C i k c = if k = c then (ch i k : ℝ) else 0 := by
    intro i k c
    have e : k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by revert k; decide
    rcases e with rfl | rfl | rfl | rfl
    · rw [(famSh R i).h0, ch0]; simp only [eq_comm]
    · rw [(famSh R i).h1, ch1]; simp only [eq_comm]
    · rw [(famSh R i).h2, ch2]; simp only [eq_comm]
    · match i with
      | 0 => change (1 : M4) 3 c = _; rw [Matrix.one_apply]; exact if_congr Iff.rfl Int.cast_one.symm rfl
      | 1 => exact (f1 c).trans (if_congr eq_comm cast_m1.symm rfl)
      | 2 => exact (f2 c).trans (if_congr eq_comm cast_m1.symm rfl)
      | 3 => exact (f3 c).trans (if_congr eq_comm Int.cast_one.symm rfl)
  refine ⟨fun g => ?_, key l.1 l.2.1 l.2.2.1, key r.1 r.2.1 r.2.2.1⟩
  have : D g = two (fam C g.1) (fam C g.2) := by
    ext q c; change _ = fam C g.1 q.1 c.1 * fam C g.2 q.2 c.2; rw [D, Matrix.diagonal_apply, fd, fd]
    by_cases h1 : q.1 = c.1
    · by_cases h2 : q.2 = c.2
      · rw [if_pos (Prod.ext h1 h2), if_pos h1, if_pos h2, chi]; push_cast; rfl
      · rw [if_neg fun e => h2 (congrArg Prod.snd e), if_neg h2, mul_zero]
    · rw [if_neg fun e => h1 (congrArg Prod.fst e), if_neg h1, zero_mul]
  rw [this]; exact wordF _ _

/-- **All named premises of the classification hold for the words.** -/
theorem premises : Premises {W | Word C W} C where
  one := .one
  mul _ hW _ hV := hW.mul hV
  good W hW := good W hW
  const W hW := const R hW
  hC := .contact
  x1 := R.x1
  x2 := R.x2
  xx := (inPart R good).1
  p2 := R.p2
  p1 := R.p1
  pp := (inPart R good).2.1
  flips := (flips R good).1
  y1 := (flips R good).2.1
  y2 := (flips R good).2.2
end

/-! # Any number of cells
A state of n cells is its table: one number for each choice of "nothing, X, P or Y" at every cell (separate questions fix the state).
The contact acts on two of the cells and leaves the questions put to the others alone. -/
abbrev Table (n : ℕ) := (Fin n → Fin 4) → ℝ
def act {n} (M : Matrix Q Q ℝ) (i j : Fin n) (σ : Table n) : Table n := fun k => ∑ c : Q, M (k i, k j) c * σ (Function.update (Function.update k i c.1) j c.2)
/-- bring one more, independent cell, on which question k0 has answer s and the other two are even -/
def bring {n} (σ : Table n) (k0 : Fin 4) (s : ℝ) : Table (n + 1) := fun k => σ (fun i => k i.castSucc) * cs k0 s (k (Fin.last n))
/-- the turn of one cell: X and P change places, Y goes to e times Y -/
def tn (a : Fin 4) : Fin 4 := if a = 1 then 2 else if a = 2 then 1 else a
def turn {n} (e : ℝ) (i : Fin n) (σ : Table n) : Table n := fun k => (if k i = 3 then e else 1) * σ (Function.update k i (tn (k i)))
/-- all tables that can be made. `Tn e`: the turn with Y -> eY is allowed (perhaps none is) -/
inductive Made (Tn : ℝ → Prop) (C : Matrix Q Q ℝ) : ∀ n, Table n → Prop
  | nothing : Made Tn C 0 fun _ => 1
  | turn {n σ e} {i : Fin n} : Tn e → Made Tn C n σ → Made Tn C n (turn e i σ)
  | bring {n σ k0 s} : Made Tn C n σ → k0 ≠ 0 → pm s → Made Tn C (n + 1) (bring σ k0 s)
  | contact {n σ} {i j : Fin n} : Made Tn C n σ → i ≠ j → Made Tn C n (act C i j σ)
/-- the table of two of the cells, the others not asked -/
def pr {n} (i j : Fin n) (σ : Table n) : Q → ℝ := fun c => σ fun m => if m = i then c.1 else if m = j then c.2 else 0
/-- **no negative chance**: 4 times the chance of answers s, t when k is asked at cell i and l at cell j -/
def NoNeg (Tn : ℝ → Prop) (C : Matrix Q Q ℝ) : Prop := ∀ n σ, Made Tn C n σ → ∀ i j : Fin n, i ≠ j → ∀ k l : Fin 4, k ≠ 0 → l ≠ 0 → ∀ s t, pm s → pm t →
  0 ≤ pr i j σ (0,0) + s * pr i j σ (k,0) + t * pr i j σ (0,l) + s * t * pr i j σ (k,l)

theorem pr_act {n} (M : Matrix Q Q ℝ) {i j : Fin n} (h : i ≠ j) (σ : Table n) (q : Q) : pr i j (act M i j σ) q = ∑ c, M q c * pr i j σ c := by
  simp only [pr, act, if_true, if_neg h.symm]
  refine sum_congr rfl fun c _ => congrArg (M q c * σ ·) (funext fun m => ?_)
  by_cases h2 : m = j
  · subst h2; simp [h.symm]
  · by_cases h1 : m = i
    · subst h1; simp [h2]
    · simp [Function.update, h1, h2]
theorem pr_swap {n} {i j : Fin n} (h : i ≠ j) (σ : Table n) (c : Q) : pr j i σ c = pr i j σ c.swap := by
  refine congrArg σ (funext fun m => ?_)
  by_cases h1 : m = i
  · subst h1; simp [h]
  · simp [h1]
def sw (M : Matrix Q Q ℝ) : Matrix Q Q ℝ := fun q c => M q.swap c.swap
theorem act_swap {n} (M : Matrix Q Q ℝ) {i j : Fin n} (h : i ≠ j) (σ : Table n) : act M j i σ = act (sw M) i j σ := by
  funext k; refine Fintype.sum_equiv (Equiv.prodComm _ _) _ _ fun c => ?_
  simp only [sw, Equiv.prodComm_apply, Prod.swap_swap, Prod.swap_prod_mk, Prod.fst_swap, Prod.snd_swap]
  rw [Function.update_comm h.symm]
/-- a fresh partner k0 = s, not looked at afterwards -/
def partner (M : Matrix Q Q ℝ) (k0 : Fin 4) (s : ℝ) : M4 := fun k c => M (k,0) (c,0) + s * M (k,0) (c,k0)
theorem pr_partner {n} (M : Matrix Q Q ℝ) {k0 : Fin 4} (hk : k0 ≠ 0) (s : ℝ) {i j : Fin n} (h : i ≠ j) (σ : Table n) (q : Q) :
    pr i.castSucc j.castSucc (act M i.castSucc (Fin.last n) (bring σ k0 s)) q = ∑ d, two (partner M k0 s) 1 q d * pr i j σ d := by
  have li : ∀ m : Fin n, Fin.last n ≠ m.castSucc := fun m => (Fin.castSucc_lt_last m).ne'
  have e : ∀ c : Q, bring σ k0 s (Function.update (Function.update (fun m => if m = i.castSucc then q.1 else if m = j.castSucc then q.2 else 0) i.castSucc c.1) (Fin.last n) c.2) = pr i j σ (c.1, q.2) * cs k0 s c.2 := fun c => by
    simp only [bring, pr, Function.update_self]
    congr 2; funext m
    rw [Function.update_of_ne (li m).symm]
    by_cases h1 : m = i
    · subst h1; simp
    · rw [Function.update_of_ne (fun e => h1 (Fin.castSucc_injective n e))]; simp [Fin.castSucc_inj, h1]
  have e' : pr i.castSucc j.castSucc (act M i.castSucc (Fin.last n) (bring σ k0 s)) q = ∑ c : Q, M (q.1, 0) c * (pr i j σ (c.1, q.2) * cs k0 s c.2) := by
    change ∑ c : Q, M (_, _) c * bring σ k0 s (Function.update (Function.update (fun m => if m = i.castSucc then q.1 else if m = j.castSucc then q.2 else 0) i.castSucc c.1) (Fin.last n) c.2) = _
    refine sum_congr rfl fun c _ => ?_
    rw [← e c]; simp only [if_true, if_neg (li _)]
  rw [e']
  rw [Fintype.sum_prod_type, Fintype.sum_prod_type]
  refine sum_congr rfl fun x _ => ?_
  have r : ∑ y, two (partner M k0 s) 1 q (x,y) * pr i j σ (x,y) = partner M k0 s q.1 x * pr i j σ (x, q.2) := by
    simp [two, Matrix.one_apply]
  rw [r, partner, ← one_cell k0 hk s fun y => M (q.1,0) (x,y), sum_mul]
  exact sum_congr rfl fun y _ => by ring

/-- every word on a pair can be carried out, with more and more fresh cells -/
theorem carry {Tn C W} (hW : Word C W) : ∀ {n} {σ : Table n}, Made Tn C n σ → ∀ {i j : Fin n}, i ≠ j →
    ∃ (m : ℕ) (σ' : Table m) (i' j' : Fin m), i' ≠ j' ∧ Made Tn C m σ' ∧ ∀ q, pr i' j' σ' q = ∑ c, W q c * pr i j σ c := by
  have inj : ∀ {n} {i j : Fin n}, i ≠ j → i.castSucc ≠ j.castSucc := fun h e => h (Fin.castSucc_injective _ e)
  have li : ∀ {n} (m : Fin n), m.castSucc ≠ Fin.last n := fun m => (Fin.castSucc_lt_last m).ne
  have flip : ∀ {A : M4} (f : Q → ℝ) (q : Q), ∑ d, two A 1 q.swap d * f d.swap = ∑ d, two 1 A q d * f d := fun {A} f q =>
    Fintype.sum_equiv (Equiv.prodComm _ _) _ _ fun d => by
      change A q.2 d.1 * (1 : M4) q.1 d.2 * f d.swap = (1 : M4) q.1 d.2 * A q.2 d.1 * f d.swap; ring
  induction hW with
  | one => intro n σ h i j hij; exact ⟨n, σ, i, j, hij, h, fun q => by simp [Matrix.one_apply]⟩
  | @mul W V _ _ h1 h2 =>
    intro n σ h i j hij
    obtain ⟨m, σ1, i1, j1, n1, r1, e1⟩ := h2 h hij
    obtain ⟨m', σ2, i2, j2, n2, r2, e2⟩ := h1 r1 n1
    refine ⟨m', σ2, i2, j2, n2, r2, fun q => ?_⟩
    simp only [e2, e1, Matrix.mul_apply, sum_mul, mul_sum]; rw [sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  | contact => intro n σ h i j hij; exact ⟨n, _, i, j, hij, .contact h hij, pr_act C hij σ⟩
  | @l1 b hb =>
    intro n σ h i j hij
    exact ⟨n + 1, _, _, _, inj hij, .contact (.bring h (by decide) hb) (li i), pr_partner C (by decide) b hij σ⟩
  | @l2 b hb =>
    intro n σ h i j hij
    refine ⟨n + 1, _, _, _, inj hij, .contact (.bring h (k0 := 2) (by decide) hb) (li j), fun q => ?_⟩
    rw [pr_swap (inj hij).symm, pr_partner C (by decide) b hij.symm σ]
    simp only [pr_swap hij]; exact flip _ q
  | @r1 a ha =>
    intro n σ h i j hij
    refine ⟨n + 1, _, _, _, inj hij, .contact (.bring h (k0 := 1) (by decide) ha) (li i).symm, fun q => ?_⟩
    rw [act_swap C (li i)]; exact pr_partner (sw C) (by decide) a hij σ q
  | @r2 a ha =>
    intro n σ h i j hij
    refine ⟨n + 1, _, _, _, inj hij, .contact (.bring h (k0 := 1) (by decide) ha) (li j).symm, fun q => ?_⟩
    rw [act_swap C (li j), pr_swap (inj hij).symm]; refine (pr_partner (sw C) (by decide) a hij.symm σ _).trans ?_
    simp only [pr_swap hij]; exact flip (A := Rm C a) _ q
theorem good_of_cells {Tn C} (h : NoNeg Tn C) : ∀ W, Word C W → Good W := by
  intro W hW k l i j hk hl hi hj s t a b hs ht ha hb
  have start : Made Tn C 2 (bring (bring (fun _ => 1) i a) j b) := .bring (.bring .nothing hi ha) hj hb
  obtain ⟨m, σ, i', j', ne, r, e⟩ := carry hW start (i := 0) (j := 1) (by decide)
  have := h m σ r i' j' ne k l hk hl s t hs ht
  rw [← two_cells k l hk hl s t (pr i' j' σ)] at this
  refine this.trans_eq (sum_congr rfl fun q _ => ?_)
  rw [e, mul_sum]; refine sum_congr rfl fun c _ => ?_
  have : pr (n := 2) 0 1 (bring (bring (fun _ => 1) i a) j b) c = cs i a c.1 * cs j b c.2 := by simp [pr, bring]
  rw [this]; ring

/-- **Theorem B, first half.** Separate questions fix the state of any number of cells (tables), the contact is a real 16 x 16 matrix,
its rows for total, X1, X2 (copy) and P2, P1 (reciprocity) are prescribed, and no chance for two questions to two cells is ever negative.
Then every question goes to plus or minus ONE question, along the exchange `pi`, and the signs are tied in pairs. No turn is needed (`Tn` may be empty). -/
theorem law {Tn : ℝ → Prop} {C : Matrix Q Q ℝ} (R : Rows C) (h : NoNeg Tn C) :
    (∀ r c, c ≠ pi r → C r c = 0) ∧ (∀ r, |C r (pi r)| = 1) ∧ C (1,2) (1,2) = 1 ∧
    C (3,2) (3,0) = C (3,0) (3,2) ∧ C (1,3) (0,3) = C (0,3) (1,3) ∧ C (2,1) (3,3) = C (3,3) (2,1) ∧ C (3,1) (2,3) = C (2,3) (3,1) :=
  classify (premises R (good_of_cells h))

/-! # The signs: three alike cells, two of them asked
A signed question to three cells is ((a1, a2, a3), minus?). Free are the signs e1 (y1-y1p2), e2 (y2-x1y2), u (p1x2-y1y2), v (y1x2-p1y2) and q (does the turn reverse Y?). `true` = minus. -/
abbrev SQ := (Fin 4 × Fin 4 × Fin 4) × Bool
structure Law where
  (q e1 e2 u v : Bool)
def sign (L : Law) (r : Q) : Bool :=
  if r = (3,0) ∨ r = (3,2) then L.e1 else if r = (0,3) ∨ r = (1,3) then L.e2
  else if r = (2,1) ∨ r = (3,3) then L.u else if r = (3,1) ∨ r = (2,3) then L.v else false
inductive Act | t1 | c12 | c21 | c13 | c31 | c23
  deriving DecidableEq
/-- signed question after the act -> before it; `cij`: control i, target j -/
def ask3 (L : Law) : Act → SQ → SQ
  | .t1, ((a,b,c),s) => ((tn a,b,c), xor s (L.q && a = 3))
  | .c12, ((a,b,c),s) => (((pi (a,b)).1,(pi (a,b)).2,c), xor s (sign L (a,b)))
  | .c21, ((a,b,c),s) => (((pi (b,a)).2,(pi (b,a)).1,c), xor s (sign L (b,a)))
  | .c13, ((a,b,c),s) => (((pi (a,c)).1,b,(pi (a,c)).2), xor s (sign L (a,c)))
  | .c31, ((a,b,c),s) => (((pi (c,a)).2,b,(pi (c,a)).1), xor s (sign L (c,a)))
  | .c23, ((a,b,c),s) => ((a,(pi (b,c)).1,(pi (b,c)).2), xor s (sign L (b,c)))
def avg (k : Fin 4 × Fin 4 × Fin 4) (x : SQ) : ℤ :=
  if (x.1.1 = 0 ∨ x.1.1 = k.1) ∧ (x.1.2.1 = 0 ∨ x.1.2.1 = k.2.1) ∧ (x.1.2.2 = 0 ∨ x.1.2.2 = k.2.2) then (if x.2 then -1 else 1) else 0
/-- ask l.1 at cell 1 and l.2.1 at cell 2 (or at cell 3, if l.2.2); i, j: which of the two are kept -/
def part (l : Fin 4 × Fin 4 × Bool) (i j : Bool) : SQ :=
  ((if i then l.1 else 0, if j && !l.2.2 then l.2.1 else 0, if j && l.2.2 then l.2.1 else 0), false)
def pn (g i : Bool) : ℤ := if g && i then -1 else 1
def back (L : Law) (w : List Act) (x : SQ) : SQ := w.foldl (fun x a => ask3 L a x) x
/-- 4 times the chance of the answers g (true = no) to l after the word w, start k -/
def chance4 (L : Law) (w : List Act) (l : Fin 4 × Fin 4 × Bool) (k : Fin 4 × Fin 4 × Fin 4) (g : Bool × Bool) : ℤ :=
  ∑ i, ∑ j, pn g.1 i * pn g.2 j * avg k (back L w (part l i j))
abbrev Test := List Act × (Fin 4 × Fin 4 × Bool) × (Fin 4 × Fin 4 × Fin 4) × (Bool × Bool)
/-- acts (the last one first), questions, start, answers looked for. No turn. -/
def tests : List Test :=
  [([.c12, .c13, .c12], (2, 1, false), (2, 1, 2), (true, true)),
   ([.c12, .c31, .c12], (2, 1, false), (2, 1, 1), (true, true)),
   ([.c12, .c13, .c21, .c23], (2, 1, true), (1, 2, 1), (true, true))]
/-- with the turn -/
def tests' : List Test :=
  [([.c12, .t1, .c12], (3, 3, false), (3, 1, 1), (false, true)), ([.c12, .t1, .c12], (3, 3, false), (3, 1, 1), (true, true))]
theorem three_signs : ∀ q e1 e2 u v : Bool, (∀ t ∈ tests, 0 ≤ chance4 ⟨q, e1, e2, u, v⟩ t.1 t.2.1 t.2.2.1 t.2.2.2) → e1 = false ∧ e2 = false ∧ v = false := by decide +kernel
theorem turn_sign : ∀ q u : Bool, (∀ t ∈ tests', 0 ≤ chance4 ⟨q, false, false, u, false⟩ t.1 t.2.1 t.2.2.1 t.2.2.2) → u = q := by decide +kernel
/-- control: the two rules pass all five -/
theorem pass : ∀ q : Bool, ∀ t ∈ tests ++ tests', 0 ≤ chance4 ⟨q, false, false, q, false⟩ t.1 t.2.1 t.2.2.1 t.2.2.2 := by decide +kernel
theorem no_turn : ∀ t ∈ tests, ∀ a ∈ t.1, a ≠ .t1 := by decide +kernel
theorem tests_ok : ∀ t ∈ tests ++ tests', (t.2.1.1 ≠ 0 ∧ t.2.1.2.1 ≠ 0) ∧ t.2.2.1.1 ≠ 0 ∧ t.2.2.1.2.1 ≠ 0 ∧ t.2.2.1.2.2 ≠ 0 := by decide +kernel

/-! The integers above are the chances of the real tables. -/
def bs (x : Bool) : ℝ := if x then -1 else 1
theorem bs_xor (x y : Bool) : bs (xor x y) = bs x * bs y := by cases x <;> cases y <;> simp [bs]
theorem bs_pm (x : Bool) : pm (bs x) := by cases x <;> simp [bs, pm]
def vl (σ : Table 3) (x : SQ) : ℝ := bs x.2 * σ ![x.1.1, x.1.2.1, x.1.2.2]
def carryOut (C : Matrix Q Q ℝ) (e : ℝ) : Act → Table 3 → Table 3
  | .t1 => turn e 0 | .c12 => act C 0 1 | .c21 => act C 1 0 | .c13 => act C 0 2 | .c31 => act C 2 0 | .c23 => act C 1 2
theorem step {C : Matrix Q Q ℝ} {L : Law} (hC : ∀ r c, C r c = if c = pi r then bs (sign L r) else 0) (a : Act) (σ : Table 3) (x : SQ) :
    vl (carryOut C (bs L.q) a σ) x = vl σ (ask3 L a x) := by
  obtain ⟨⟨a1, a2, a3⟩, s⟩ := x
  have one : ∀ (r : Q) (f : Q → ℝ), ∑ c, C r c * f c = bs (sign L r) * f (pi r) := fun r f => by
    simp only [hC, ite_mul, zero_mul]; rw [sum_ite_eq']; simp
  cases a
  · change bs s * ((if a1 = 3 then bs L.q else 1) * σ (Function.update ![a1,a2,a3] 0 (tn a1))) = bs (xor s (L.q && a1 = 3)) * σ ![tn a1, a2, a3]
    rw [bs_xor, show Function.update ![a1,a2,a3] 0 (tn a1) = ![tn a1, a2, a3] by funext m; fin_cases m <;> rfl]
    by_cases h : a1 = 3 <;> simp [h, bs]
  · change bs s * (∑ c : Q, C (a1,a2) c * σ (Function.update (Function.update ![a1,a2,a3] 0 c.1) 1 c.2)) = bs (xor s _) * σ ![(pi (a1,a2)).1, (pi (a1,a2)).2, a3]
    rw [one, bs_xor, mul_assoc]; congr 3; funext m; fin_cases m <;> rfl
  · change bs s * (∑ c : Q, C (a2,a1) c * σ (Function.update (Function.update ![a1,a2,a3] 1 c.1) 0 c.2)) = bs (xor s _) * σ ![(pi (a2,a1)).2, (pi (a2,a1)).1, a3]
    rw [one, bs_xor, mul_assoc]; congr 3; funext m; fin_cases m <;> rfl
  · change bs s * (∑ c : Q, C (a1,a3) c * σ (Function.update (Function.update ![a1,a2,a3] 0 c.1) 2 c.2)) = bs (xor s _) * σ ![(pi (a1,a3)).1, a2, (pi (a1,a3)).2]
    rw [one, bs_xor, mul_assoc]; congr 3; funext m; fin_cases m <;> rfl
  · change bs s * (∑ c : Q, C (a3,a1) c * σ (Function.update (Function.update ![a1,a2,a3] 2 c.1) 0 c.2)) = bs (xor s _) * σ ![(pi (a3,a1)).2, a2, (pi (a3,a1)).1]
    rw [one, bs_xor, mul_assoc]; congr 3; funext m; fin_cases m <;> rfl
  · change bs s * (∑ c : Q, C (a2,a3) c * σ (Function.update (Function.update ![a1,a2,a3] 1 c.1) 2 c.2)) = bs (xor s _) * σ ![a1, (pi (a2,a3)).1, (pi (a2,a3)).2]
    rw [one, bs_xor, mul_assoc]; congr 3; funext m; fin_cases m <;> rfl
def start3 (k : Fin 4 × Fin 4 × Fin 4) : Table 3 := bring (bring (bring (fun _ => 1) k.1 1) k.2.1 1) k.2.2 1
def run (C : Matrix Q Q ℝ) (e : ℝ) (k : Fin 4 × Fin 4 × Fin 4) : List Act → Table 3
  | [] => start3 k
  | a :: w => carryOut C e a (run C e k w)
theorem run_made {Tn C e} {k : Fin 4 × Fin 4 × Fin 4} (h : k.1 ≠ 0 ∧ k.2.1 ≠ 0 ∧ k.2.2 ≠ 0) (w : List Act) (he : ∀ a ∈ w, a = .t1 → Tn e) : Made Tn C 3 (run C e k w) := by
  induction w with
  | nil => exact .bring (.bring (.bring .nothing h.1 p1) h.2.1 p1) h.2.2 p1
  | cons a w ih =>
    have ih := ih fun a ha => he a (List.mem_cons_of_mem _ ha)
    cases a
    exacts [.turn (he _ List.mem_cons_self rfl) ih, .contact ih (by decide), .contact ih (by decide), .contact ih (by decide), .contact ih (by decide), .contact ih (by decide)]
theorem start_avg (k : Fin 4 × Fin 4 × Fin 4) (x : SQ) : vl (start3 k) x = avg k x := by
  obtain ⟨⟨a1, a2, a3⟩, s⟩ := x
  have c1 : ∀ k a : Fin 4, cs k 1 a = if a = 0 ∨ a = k then 1 else 0 := fun k a => by unfold cs; split_ifs <;> simp_all
  change bs s * (1 * cs k.1 1 a1 * cs k.2.1 1 a2 * cs k.2.2 1 a3) = _
  simp only [c1, avg, bs]
  by_cases h1 : a1 = 0 ∨ a1 = k.1 <;> by_cases h2 : a2 = 0 ∨ a2 = k.2.1 <;> by_cases h3 : a3 = 0 ∨ a3 = k.2.2 <;> cases s <;> simp [h1, h2, h3]
theorem run_vl {C : Matrix Q Q ℝ} {L : Law} (hC : ∀ r c, C r c = if c = pi r then bs (sign L r) else 0) (k : Fin 4 × Fin 4 × Fin 4) (w : List Act) :
    ∀ x, vl (run C (bs L.q) k w) x = avg k (back L w x) := by
  induction w with
  | nil => exact start_avg k
  | cons a w ih => intro x; exact (step hC a _ x).trans (ih _)
theorem four (l : Fin 4 × Fin 4 × Bool) (g : Bool × Bool) (σ : Table 3) :
    ∑ i, ∑ j, (pn g.1 i * pn g.2 j : ℝ) * vl σ (part l i j) =
    pr 0 (if l.2.2 then 2 else 1) σ (0,0) + bs g.1 * pr 0 (if l.2.2 then 2 else 1) σ (l.1,0) + bs g.2 * pr 0 (if l.2.2 then 2 else 1) σ (0,l.2.1) +
      bs g.1 * bs g.2 * pr 0 (if l.2.2 then 2 else 1) σ (l.1,l.2.1) := by
  have t : ∀ g : Bool, ((pn g true : ℤ) : ℝ) = bs g := fun g => by cases g <;> simp [pn, bs]
  have f : ∀ g : Bool, ((pn g false : ℤ) : ℝ) = 1 := fun g => by simp [pn]
  have q1 : ∀ c : Q, pr 0 1 σ c = σ ![c.1, c.2, 0] := fun c => congrArg σ (funext fun m => by fin_cases m <;> rfl)
  have q2 : ∀ c : Q, pr 0 2 σ c = σ ![c.1, 0, c.2] := fun c => congrArg σ (funext fun m => by fin_cases m <;> rfl)
  obtain ⟨a, b, w⟩ := l
  cases w <;> simp [t, f, vl, part, q1, q2, show bs false = 1 from rfl] <;> ring

/-- the two rules: every question goes to one question along `pi`; all signs plus, except P1X2 -> u Y1Y2 (and back) -/
def rule (u : ℝ) : Matrix Q Q ℝ := fun r c => if c = pi r then (if r = (2,1) ∨ r = (3,3) then u else 1) else 0
theorem sign_two : ∀ (q b : Bool) (r : Q), sign ⟨q, false, false, b, false⟩ r = if r = (2,1) ∨ r = (3,3) then b else false := by decide +kernel
theorem rule_sign (q b : Bool) : rule (bs b) = fun r c => if c = pi r then bs (sign ⟨q, false, false, b, false⟩ r) else 0 := by
  funext r c; rw [sign_two]; refine if_congr Iff.rfl ?_ rfl; split_ifs <;> rfl
/-- what a test says about the real contact -/
theorem test_real {Tn C} {L : Law} (h : NoNeg Tn C) (hC : ∀ r c, C r c = if c = pi r then bs (sign L r) else 0) (t : Test) (ht : t ∈ tests ++ tests')
    (hT : ∀ a ∈ t.1, a = .t1 → Tn (bs L.q)) : 0 ≤ chance4 L t.1 t.2.1 t.2.2.1 t.2.2.2 := by
  obtain ⟨⟨l1, l2⟩, k0⟩ := tests_ok t ht
  have p := h 3 _ (run_made k0 t.1 hT) 0 (if t.2.1.2.2 then 2 else 1) (by split_ifs <;> decide) _ _ l1 l2 _ _ (bs_pm t.2.2.2.1) (bs_pm t.2.2.2.2)
  rw [← four] at p; simp only [run_vl hC] at p
  unfold chance4; exact_mod_cast p

/-- **Theorem B.** Separate questions fix the state of any number of alike cells; the contact is a real 16 x 16 matrix with the prescribed rows `Rows`;
no chance for two questions to two different cells is negative, whatever contacts were made among any number of cells. Then the contact is one of exactly two matrices:
the ordinary rule (P1X2 -> Y1Y2) or the quantum rule (P1X2 -> -Y1Y2). No turn is used: `Tn` may be empty. -/
theorem exactly_two {Tn : ℝ → Prop} {C : Matrix Q Q ℝ} (R : Rows C) (h : NoNeg Tn C) : C = rule 1 ∨ C = rule (-1) := by
  obtain ⟨z, a, x1p2, e1, e2, uu, vv⟩ := law R h
  have bl : ∀ {x : ℝ}, |x| = 1 → ∃ b, x = bs b := fun {x} h => by
    rcases (abs_eq (by norm_num)).1 h with h | h
    exacts [⟨false, h⟩, ⟨true, h⟩]
  obtain ⟨b1, h1⟩ := bl (a (3,0)); obtain ⟨b2, h2⟩ := bl (a (0,3)); obtain ⟨b3, h3⟩ := bl (a (2,1)); obtain ⟨b4, h4⟩ := bl (a (3,1))
  change C (3,0) (3,2) = _ at h1; change C (0,3) (1,3) = _ at h2; change C (2,1) (3,3) = _ at h3; change C (3,1) (2,3) = _ at h4
  have main : ∀ r, C r (pi r) = bs (sign ⟨false, b1, b2, b3, b4⟩ r) := by
    have w : ∀ {r c}, C r c = (if c = c then 1 else 0) → C r c = bs false := fun h => by rw [h, if_pos rfl]; rfl
    exact fun r => match r with
      | (0,0) => w (R.c0 _) | (0,1) => w (R.x2 _) | (0,2) => w (R.p2 _) | (0,3) => h2
      | (1,0) => w (R.x1 _) | (1,1) => (inPart R (good_of_cells h)).1 | (1,2) => x1p2 | (1,3) => e2.trans h2
      | (2,0) => w (R.p1 _) | (2,1) => h3 | (2,2) => (inPart R (good_of_cells h)).2.1 | (2,3) => vv.symm.trans h4
      | (3,0) => h1 | (3,1) => h4 | (3,2) => e1.trans h1 | (3,3) => uu.symm.trans h3
  have hC : ∀ r c, C r c = if c = pi r then bs (sign ⟨false, b1, b2, b3, b4⟩ r) else 0 := fun r c => by
    split_ifs with hc
    · rw [hc]; exact main r
    · exact z r c hc
  obtain ⟨rfl, rfl, rfl⟩ := three_signs false b1 b2 b3 b4 fun t ht => test_real h hC t (List.mem_append_left _ ht) fun a ha e => absurd e (no_turn t ht a ha)
  have : C = rule (bs b3) := by rw [rule_sign false]; funext r c; exact hC r c
  cases b3
  exacts [.inl this, .inr this]
/-- **Corollary: an exact turn is tied to the rule.** If X <-> P, Y -> eY is an act, too, then e = 1 goes with the ordinary and e = -1 with the quantum rule. -/
theorem turn_tied {C : Matrix Q Q ℝ} {e : ℝ} (he : pm e) (R : Rows C) (h : NoNeg (· = e) C) : C = rule e := by
  obtain ⟨q, rfl⟩ : ∃ q, e = bs q := by
    rcases he with rfl | rfl
    exacts [⟨false, rfl⟩, ⟨true, rfl⟩]
  have k : ∀ b, C = rule (bs b) → b = q := fun b hb => turn_sign q b fun t ht =>
    test_real h (fun r c => by rw [hb, rule_sign q]) t (List.mem_append_right _ ht) fun _ _ _ => rfl
  rcases exactly_two R h with h | h
  · exact h.trans (congrArg (fun b => rule (bs b)) (k false h))
  · exact h.trans (congrArg (fun b => rule (bs b)) (k true h))

/-! # Both rules occur
For any number of cells, contacts and turns the ordinary and the quantum rule give no negative chance. A table is kept as: all entries are 0, 1 or -1, and two entries
that are not 0 fix the entry of their product, up to a sign counted by `e1` (0: digits; 1, 2, 3: the factors i, -1, -i in products of Pauli matrices). -/
abbrev Z := ZMod 4
/-- product of two questions to one cell: X times P is Y, and so on -/
def mu (a b : Fin 4) : Fin 4 := (![![0,1,2,3], ![1,0,3,2], ![2,3,0,1], ![3,2,1,0]] : Fin 4 → Fin 4 → Fin 4) a b
def e1 (q : Bool) (a b : Fin 4) : Z := if q then (![![0,0,0,0], ![0,0,1,3], ![0,3,0,1], ![0,1,3,0]] : Fin 4 → Fin 4 → Z) a b else 0
def dbl (b : Bool) : Z := if b then 2 else 0
/-- the minus sign of a rule -/
def ms (q : Bool) (r : Q) : Bool := if r = (2,1) ∨ r = (3,3) then q else false
def mt (q : Bool) (a : Fin 4) : Bool := if a = 3 then q else false
theorem dbl_xor : ∀ a b, dbl (xor a b) = dbl a + dbl b := by decide +kernel
theorem e1_z : ∀ q a, e1 q a a = 0 ∧ e1 q 0 a = 0 ∧ e1 q a 0 = 0 := by decide +kernel
theorem mu_z : ∀ a, mu a a = 0 ∧ mu 0 a = a ∧ mu a 0 = a := by decide +kernel
theorem mu_c : ∀ a b, mu a (mu a b) = b := by decide +kernel
theorem pi_mu : ∀ a b a' b', pi (mu a a', mu b b') = (mu (pi (a,b)).1 (pi (a',b')).1, mu (pi (a,b)).2 (pi (a',b')).2) := by decide +kernel
theorem pi_e : ∀ q a b a' b', e1 q (pi (a,b)).1 (pi (a',b')).1 + e1 q (pi (a,b)).2 (pi (a',b')).2 =
    e1 q a a' + e1 q b b' + (dbl (ms q (a,b)) + dbl (ms q (a',b')) + dbl (ms q (mu a a', mu b b'))) := by decide +kernel
theorem tn_mu : ∀ a b, tn (mu a b) = mu (tn a) (tn b) := by decide +kernel
theorem tn_e : ∀ q a b, e1 q (tn a) (tn b) = e1 q a b + (dbl (mt q a) + dbl (mt q b) + dbl (mt q (mu a b))) := by decide +kernel

def ee {n} (q : Bool) (k l : Fin n → Fin 4) : Z := ∑ m, e1 q (k m) (l m)
def mm {n} (k l : Fin n → Fin 4) : Fin n → Fin 4 := fun m => mu (k m) (l m)
structure Inv (q : Bool) {n} (σ : Table n) : Prop where
  tot : σ (fun _ => 0) = 1
  val : ∀ k, σ k = 0 ∨ σ k = 1 ∨ σ k = -1
  prod : ∀ k l, σ k ≠ 0 → σ l ≠ 0 → ∀ b, ee q k l = dbl b → σ (mm k l) = bs b * (σ k * σ l)
theorem bs_sq (b : Bool) : bs b * bs b = 1 := by cases b <;> simp [bs]
theorem Inv.move {q n} {σ σ' : Table n} (h : Inv q σ) (θ : (Fin n → Fin 4) → Fin n → Fin 4) (s : (Fin n → Fin 4) → Bool) (e : ∀ k, σ' k = bs (s k) * σ (θ k))
    (t0 : θ (fun _ => 0) = fun _ => 0) (s0 : s (fun _ => 0) = false) (tm : ∀ k l, θ (mm k l) = mm (θ k) (θ l))
    (te : ∀ k l, ee q (θ k) (θ l) = ee q k l + (dbl (s k) + dbl (s l) + dbl (s (mm k l)))) : Inv q σ' where
  tot := by rw [e, t0, s0, h.tot]; simp [bs]
  val k := by rw [e]; rcases h.val (θ k) with h | h | h <;> rw [h] <;> cases s k <;> simp [bs]
  prod k l hk hl b hb := by
    rw [e] at hk hl
    have := h.prod (θ k) (θ l) (right_ne_zero_of_mul hk) (right_ne_zero_of_mul hl) (xor b (xor (xor (s k) (s l)) (s (mm k l)))) (by rw [te, hb, dbl_xor, dbl_xor, dbl_xor])
    rw [e, e k, e l, tm, this, bs_xor, bs_xor, bs_xor]
    linear_combination (bs b * bs (s k) * bs (s l) * σ (θ k) * σ (θ l)) * bs_sq (s (mm k l))
theorem split {n} {i j : Fin n} (h : i ≠ j) (f g : Fin n → Z) (d : Z) (o : ∀ m, m ≠ i → m ≠ j → f m = g m) (p : f i + f j = g i + g j + d) : ∑ m, f m = ∑ m, g m + d := by
  have : ∑ m, (f m - g m) = (f i - g i) + (f j - g j) := sum_eq_add i j h (fun m _ hm => by rw [o m hm.1 hm.2, sub_self]) (by simp) (by simp)
  rw [sum_sub_distrib] at this; linear_combination this + p
def th {n} (i j : Fin n) (k : Fin n → Fin 4) : Fin n → Fin 4 := Function.update (Function.update k i (pi (k i, k j)).1) j (pi (k i, k j)).2
theorem th_i {n} {i j : Fin n} (h : i ≠ j) (k) : th i j k i = (pi (k i, k j)).1 := by rw [th, Function.update_of_ne h, Function.update_self]
theorem th_j {n} {i j : Fin n} (k) : th i j k j = (pi (k i, k j)).2 := by rw [th, Function.update_self]
theorem th_o {n} {i j m : Fin n} (h1 : m ≠ i) (h2 : m ≠ j) (k) : th i j k m = k m := by rw [th, Function.update_of_ne h2, Function.update_of_ne h1]
theorem Inv.contact {q n} {σ : Table n} (h : Inv q σ) {i j : Fin n} (hij : i ≠ j) : Inv q (act (rule (bs q)) i j σ) := by
  refine h.move (th i j) (fun k => ms q (k i, k j)) (fun k => ?_) ?_ rfl (fun k l => ?_) (fun k l => ?_)
  · simp only [act, rule, ite_mul, zero_mul]; rw [sum_ite_eq']; simp only [mem_univ, if_true]
    unfold ms; split_ifs <;> rfl
  · funext m
    by_cases h2 : m = j
    · subst h2; rw [th_j]; rfl
    · by_cases h1 : m = i
      · subst h1; rw [th_i hij]; rfl
      · rw [th_o h1 h2]
  · funext m
    by_cases h2 : m = j
    · subst h2; simp only [mm, th_j]; rw [pi_mu]
    · by_cases h1 : m = i
      · subst h1; simp only [mm, th_i hij]; rw [pi_mu]
      · simp only [mm, th_o h1 h2]
  · refine split hij _ _ _ (fun m h1 h2 => by rw [th_o h1 h2, th_o h1 h2]) ?_
    simp only [th_i hij, th_j]; exact pi_e q _ _ _ _
theorem Inv.turn {q n} {σ : Table n} (h : Inv q σ) (i : Fin n) : Inv q (turn (bs q) i σ) := by
  refine h.move (fun k => Function.update k i (tn (k i))) (fun k => mt q (k i)) (fun k => ?_) ?_ rfl (fun k l => ?_) (fun k l => ?_)
  · refine congrArg (fun x : ℝ => x * σ (Function.update k i (tn (k i)))) ?_; unfold mt; split_ifs <;> rfl
  · funext m; by_cases h1 : m = i
    · subst h1; rw [Function.update_self]; rfl
    · rw [Function.update_of_ne h1]
  · funext m; by_cases h1 : m = i
    · subst h1; simp only [mm, Function.update_self, tn_mu]
    · simp only [mm, Function.update_of_ne h1]
  · have : ∑ m, (e1 q (Function.update k i (tn (k i)) m) (Function.update l i (tn (l i)) m) - e1 q (k m) (l m)) = _ :=
      sum_eq_single i (fun m _ h1 => by rw [Function.update_of_ne h1, Function.update_of_ne h1, sub_self]) (by simp)
    rw [sum_sub_distrib, Function.update_self, Function.update_self, tn_e] at this
    simp only [ee, mm]; linear_combination this
theorem Inv.bring {q n} {σ : Table n} (h : Inv q σ) {k0 : Fin 4} (hk : k0 ≠ 0) {s : ℝ} (hs : pm s) : Inv q (bring σ k0 s) where
  tot := by simp only [Classify.bring]; rw [h.tot]; simp [cs]
  val k := by
    have : cs k0 s (k (Fin.last n)) = 0 ∨ cs k0 s (k (Fin.last n)) = 1 ∨ cs k0 s (k (Fin.last n)) = -1 := by
      unfold cs; rcases hs with rfl | rfl <;> split_ifs <;> simp
    simp only [Classify.bring]
    rcases h.val (fun i => k i.castSucc) with a | a | a <;> rcases this with b | b | b <;> rw [a, b] <;> simp
  prod k l a b c hc := by
    simp only [Classify.bring] at a b ⊢
    have z : ∀ x, cs k0 s x ≠ 0 → x = 0 ∨ x = k0 := fun x hx => by by_contra hn; exact hx (cs_zero _ _ _ hn)
    have ka := z _ (right_ne_zero_of_mul a); have kb := z _ (right_ne_zero_of_mul b)
    have e0 : e1 q (k (Fin.last n)) (l (Fin.last n)) = 0 := by
      rcases ka with r | r <;> rcases kb with r' | r' <;> rw [r, r'] <;> simp [e1_z]
    have m0 : cs k0 s (mu (k (Fin.last n)) (l (Fin.last n))) = cs k0 s (k (Fin.last n)) * cs k0 s (l (Fin.last n)) := by
      have c0 : cs k0 s 0 = 1 := by simp [cs]
      have c1 : cs k0 s k0 = s := by simp [cs, hk]
      rcases ka with r | r <;> rcases kb with r' | r' <;> rw [r, r'] <;> simp [mu_z, c0, c1, pm_sq hs]
    rw [ee, Fin.sum_univ_castSucc, e0, add_zero] at hc
    have := h.prod _ _ (left_ne_zero_of_mul a) (left_ne_zero_of_mul b) c hc
    change σ (mm (fun i => k i.castSucc) fun i => l i.castSucc) * cs k0 s (mu _ _) = _
    rw [this, m0]; ring
theorem Inv.made {q n} {σ : Table n} (h : Made (· = bs q) (rule (bs q)) n σ) : Inv q σ := by
  induction h with
  | nothing => exact ⟨rfl, fun _ => .inr (.inl rfl), fun k l _ _ b hb => by
      have : b = false := by
        cases b
        · rfl
        · exact absurd hb (by simp only [ee, univ_eq_empty, sum_empty]; decide)
      subst this; simp [bs]⟩
  | turn he _ ih => subst he; exact ih.turn _
  | bring _ hk hs ih => exact ih.bring hk hs
  | contact _ hij ih => exact ih.contact hij
theorem nonneg_three {a b c s t : ℝ} (hs : pm s) (ht : pm t) (ha : a = 0 ∨ a = 1 ∨ a = -1) (hb : b = 0 ∨ b = 1 ∨ b = -1) (hc : c = 0 ∨ c = 1 ∨ c = -1)
    (h1 : a ≠ 0 → b ≠ 0 → c = a * b) (h2 : a ≠ 0 → c ≠ 0 → b = a * c) (h3 : b ≠ 0 → c ≠ 0 → a = b * c) : 0 ≤ 1 + s * a + t * b + s * t * c := by
  have pz : ∀ {x : ℝ}, x = 0 ∨ x = 1 ∨ x = -1 → x ≠ 0 → pm x := fun h h0 => h.resolve_left h0
  have one : ∀ {x y : ℝ}, pm x → pm y → 0 ≤ 1 + x * y := fun hx hy => by rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> norm_num
  by_cases a0 : a = 0
  · by_cases b0 : b = 0
    · subst a0; subst b0
      by_cases c0 : c = 0
      · subst c0; norm_num
      · linarith [one (pm_mul hs ht) (pz hc c0)]
    · have c0 : c = 0 := by by_contra c0; have := h3 b0 c0; rw [a0] at this; exact mul_ne_zero b0 c0 this.symm
      rw [a0, c0]; linarith [one ht (pz hb b0)]
  · by_cases b0 : b = 0
    · have c0 : c = 0 := by by_contra c0; have := h2 a0 c0; rw [b0] at this; exact mul_ne_zero a0 c0 this.symm
      rw [b0, c0]; linarith [one hs (pz ha a0)]
    · rw [h1 a0 b0]; linarith [mul_nonneg (one hs (pz ha a0)) (one ht (pz hb b0))]
/-- **Both rules meet all premises, for any number of cells, with their turn.** -/
theorem both (q : Bool) : Rows (rule (bs q)) ∧ NoNeg (· = bs q) (rule (bs q)) := by
  refine ⟨⟨fun c => rfl, fun c => rfl, fun c => rfl, fun c => rfl, fun c => rfl⟩, fun n σ hσ i j hij k l _ _ s t hs ht => ?_⟩
  have I := Inv.made hσ
  let K : Q → Fin n → Fin 4 := fun c m => if m = i then c.1 else if m = j then c.2 else 0
  have ez : ∀ c d : Q, e1 q c.1 d.1 = 0 → e1 q c.2 d.2 = 0 → ee q (K c) (K d) = dbl false := fun c d h1 h2 =>
    sum_eq_zero fun m _ => by simp only [K]; split_ifs <;> simp [h1, h2, e1_z]
  have mz : ∀ c d : Q, mm (K c) (K d) = K (mu c.1 d.1, mu c.2 d.2) := fun c d => funext fun m => by simp only [mm, K]; split_ifs <;> simp [mu_z]
  have P : ∀ c d : Q, e1 q c.1 d.1 = 0 → e1 q c.2 d.2 = 0 → pr i j σ c ≠ 0 → pr i j σ d ≠ 0 → pr i j σ (mu c.1 d.1, mu c.2 d.2) = pr i j σ c * pr i j σ d := fun c d h1 h2 h3 h4 => by
    have := I.prod (K c) (K d) h3 h4 false (ez c d h1 h2); rw [mz] at this; rw [show bs false = 1 from rfl, one_mul] at this; exact this
  have p00 : pr i j σ (0,0) = 1 := (congrArg σ (funext fun m => by split_ifs <;> rfl)).trans I.tot
  rw [p00]
  refine nonneg_three hs ht (I.val _) (I.val _) (I.val _) (fun a b => ?_) (fun a b => ?_) (fun a b => ?_)
  · have := P (k,0) (0,l) (e1_z _ _).2.2 (e1_z _ _).2.1 a b; simpa [mu_z] using this
  · have := P (k,0) (k,l) (e1_z _ _).1 (e1_z _ _).2.1 a b; simpa [mu_z] using this
  · have := P (0,l) (k,l) (e1_z _ _).2.1 (e1_z _ _).1 a b; simpa [mu_z] using this
theorem fewer {T T' : ℝ → Prop} (h : ∀ e, T e → T' e) {C : Matrix Q Q ℝ} (g : NoNeg T' C) : NoNeg T C := fun n σ hσ => g n σ (by
  induction hσ with
  | nothing => exact .nothing
  | bring _ hk hs ih => exact .bring ih hk hs
  | turn he _ ih => exact .turn (h _ he) ih
  | contact _ hij ih => exact .contact ih hij)
/-- **Theorem B as an equivalence**, without turns: the prescribed rows and "no negative chance" hold for exactly these two matrices. -/
theorem exactly_two_iff {C : Matrix Q Q ℝ} : (Rows C ∧ NoNeg (fun _ => False) C) ↔ (C = rule 1 ∨ C = rule (-1)) := by
  constructor
  · exact fun h => exactly_two h.1 h.2
  · rintro (rfl | rfl)
    · exact ⟨(both false).1, fewer (fun _ h => h.elim) (both false).2⟩
    · exact ⟨(both true).1, fewer (fun _ h => h.elim) (both true).2⟩
theorem act_rule {n} (u : ℝ) {i j : Fin n} (h : i ≠ j) (σ : Table n) (q : Q) : pr i j (act (rule u) i j σ) q = (if q = (2,1) ∨ q = (3,3) then u else 1) * pr i j σ (pi q) := by
  rw [pr_act _ h, sum_eq_single (pi q)]
  · rw [rule, if_pos rfl]
  · intro c _ hc; rw [rule, if_neg hc, zero_mul]
  · simp
theorem pr_turn (e : ℝ) (σ : Table 2) (q : Q) : pr 0 1 (turn e 0 σ) q = (if q.1 = 3 then e else 1) * pr 0 1 σ (tn q.1, q.2) :=
  congrArg (_ * σ ·) (funext fun m => by fin_cases m <;> rfl)
/-- **The turn may reverse Y with ANY real factor e at first**: only e = 1 with the ordinary and e = -1 with the quantum rule remain. Start Y1 = Y2 = 1; contact, turn of cell 1, contact. -/
theorem turn_any {C : Matrix Q Q ℝ} {e : ℝ} (R : Rows C) (h : NoNeg (· = e) C) : pm e ∧ C = rule e := by
  obtain ⟨u, hu, rfl⟩ : ∃ u, pm u ∧ C = rule u := by
    rcases exactly_two R h with h | h
    exacts [⟨1, p1, h⟩, ⟨-1, m1, h⟩]
  have M : Made (· = e) (rule u) 2 (act (rule u) 0 1 (turn e 0 (act (rule u) 0 1 (bring (bring (fun _ => 1) 3 1) 3 1)))) :=
    .contact (.turn rfl (.contact (.bring (.bring .nothing (by decide) p1) (by decide) p1) (by decide))) (by decide)
  have st : ∀ c : Q, pr (n := 2) 0 1 (bring (bring (fun _ => 1) 3 1) 3 1) c = cs 3 1 c.1 * cs 3 1 c.2 := fun c => by simp [pr, bring]
  let τ : Table 2 := act (rule u) 0 1 (turn e 0 (act (rule u) 0 1 (bring (bring (fun _ => 1) 3 1) 3 1)))
  have v : ∀ q r t w : Q, pi q = r → (tn r.1, r.2) = t → pi t = w → pr 0 1 τ q =
      (if q = (2,1) ∨ q = (3,3) then u else 1) * ((if r.1 = 3 then e else 1) * ((if t = (2,1) ∨ t = (3,3) then u else 1) * (cs 3 1 w.1 * cs 3 1 w.2))) := by
    rintro q r t w rfl rfl rfl
    have ne : (0 : Fin 2) ≠ 1 := by decide
    rw [act_rule u ne, pr_turn, act_rule u ne, st]
  have v0 : pr 0 1 τ (0,0) = 1 := (v _ (0,0) (0,0) (0,0) rfl rfl rfl).trans (by simp [cs])
  have v1 : pr 0 1 τ (3,0) = e := (v _ (3,2) (3,2) (3,0) rfl rfl rfl).trans (by simp [cs])
  have v2 : pr 0 1 τ (0,1) = u := (v _ (1,1) (2,1) (3,3) rfl rfl rfl).trans (by simp [cs])
  have v3 : pr 0 1 τ (3,1) = 1 := (v _ (2,3) (1,3) (0,3) rfl rfl rfl).trans (by simp [cs])
  have := cert (x := e) (y := 1) hu fun s t hs ht => by
    have := h 2 τ M 0 1 (by decide) 3 1 (by decide) (by decide) t s ht hs
    rw [v0, v1, v2, v3] at this; rw [mul_comm s t]; linarith
  have : e = u := by rcases hu with rfl | rfl <;> linarith
  subst this; exact ⟨hu, rfl⟩
/-- **with a turn X <-> P, Y -> eY, e any real number** -/
theorem turn_iff {C : Matrix Q Q ℝ} {e : ℝ} : (Rows C ∧ NoNeg (· = e) C) ↔ (e = 1 ∨ e = -1) ∧ C = rule e := by
  constructor
  · exact fun h => turn_any h.1 h.2
  · rintro ⟨rfl | rfl, rfl⟩
    exacts [both false, both true]
end Classify
#print axioms Classify.exactly_two
#print axioms Classify.both
#print axioms Classify.exactly_two_iff
#print axioms Classify.turn_any
#print axioms Classify.turn_iff
