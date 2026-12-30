import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Matrix.Diagonal
import Mathlib.Data.Real.Basic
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

/-! # All linear contacts with give and take
Two cells, separate questions fix the state. A question is a pair (k, l): what is asked at cell 1 and at cell 2; 0 nothing, 1 x, 2 p, 3 y.
An act is a real 16 x 16 matrix: row = question AFTER the act, written by questions BEFORE it. "First V, then W" is `W * V`.
Nothing says that a question goes to a question. -/
namespace Classify
open Finset Matrix
abbrev Q := Fin 4 × Fin 4

/-- step 1 of the paper proof: its three conditions contradict each other -/
theorem step1 (A B F : ℝ) (h1 : B * F + A ^ 2 = 1) (h2 : A * (B + F) = 1) (h3 : |A| + |B| ≤ 1 - |A| - |F|) : False := by
  have a := abs_nonneg A; have b := abs_nonneg B; have f := abs_nonneg F
  have : A * (B + F) ≤ |A| * (|B| + |F|) := (le_abs_self _).trans (by rw [abs_mul]; exact mul_le_mul_of_nonneg_left (abs_add_le B F) a)
  nlinarith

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

/-! ## Bounded, reversible, with flips: nothing but the exchange is left (steps 5b and 6) -/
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

/-- **No invariant scalar product has to be assumed**: closed under products, reversible, entries at most 1 in size, all flips are acts. -/
theorem only_pi (G : Set (Matrix Q Q ℝ)) (mul : ∀ W ∈ G, ∀ V ∈ G, W * V ∈ G) (inv : ∀ W ∈ G, ∃ V ∈ G, W * V = 1) (bd : ∀ W ∈ G, ∀ r c, |W r c| ≤ 1)
    (fl : ∀ g, D g ∈ G) (C : Matrix Q Q ℝ) (hC : C ∈ G) (big : ∀ r, |C r (pi r)| = 1) (r c : Q) (hc : c ≠ pi r) : C r c = 0 := by
  have up : ∀ W ∈ G, ∀ r, n W r ≤ 16 := fun W hW r => by
    have : n W r ≤ ∑ _c : Q, (1 : ℝ) := sum_le_sum fun c _ => by have := bd W hW r c; rw [← sq_abs]; nlinarith [abs_nonneg (W r c)]
    simpa using this
  have low : ∀ W ∈ G, ∀ r, 1 / 16 ≤ n W r := fun W hW r => by
    obtain ⟨V, hV, e⟩ := inv W hW
    have e1 : ∑ k, W r k * V k r = 1 := by have := congrFun (congrFun e r) r; simpa [Matrix.mul_apply] using this
    have cs := sum_mul_sq_le_sq_mul_sq univ (fun k => W r k) (fun k => V k r)
    rw [e1] at cs
    have v : ∑ k, V k r ^ 2 ≤ 16 := by
      have : ∑ k, V k r ^ 2 ≤ ∑ _c : Q, (1 : ℝ) := sum_le_sum fun c _ => by have := bd V hV c r; rw [← sq_abs]; nlinarith [abs_nonneg (V c r)]
      simpa using this
    have p : 0 ≤ n W r := sum_nonneg fun _ _ => sq_nonneg _
    have : 1 ≤ n W r * ∑ k, V k r ^ 2 := by simpa [n] using cs
    nlinarith
  have ne : Nonempty G := ⟨⟨C, hC⟩⟩
  let w : Q → ℝ := fun r => ⨆ W : G, n W.1 r
  have bdd : ∀ r, BddAbove (Set.range fun W : G => n W.1 r) := fun r => ⟨16, by rintro _ ⟨W, rfl⟩; exact up W.1 W.2 r⟩
  have step : ∀ r, ∀ W ∈ G, ∑ k, C r k ^ 2 * n W k ≤ w r := by
    intro r W hW
    have a := flip_average C W r
    have b : ∑ g, n (C * (D g * W)) r ≤ ∑ _g : Q, w r := sum_le_sum fun g _ => le_ciSup (bdd r) ⟨C * (D g * W), mul _ hC _ (mul _ (fl g) _ hW)⟩
    rw [a] at b; simp at b; linarith
  have one : ∀ r, C r (pi r) ^ 2 = 1 := fun r => by rw [← sq_abs, big]; norm_num
  have nn : ∀ W r k, 0 ≤ C r k ^ 2 * n W k := fun W r k => mul_nonneg (sq_nonneg _) (sum_nonneg fun _ _ => sq_nonneg _)
  have back : w (pi r) ≤ w r - C r c ^ 2 / 16 := by
    refine ciSup_le fun W => ?_
    have a := step r W.1 W.2
    have b : C r (pi r) ^ 2 * n W.1 (pi r) + C r c ^ 2 * n W.1 c ≤ ∑ k, C r k ^ 2 * n W.1 k := by
      rw [← sum_pair (f := fun k => C r k ^ 2 * n W.1 k) hc.symm]
      exact sum_le_sum_of_subset_of_nonneg (subset_univ _) fun k _ _ => nn _ _ _
    rw [one] at b
    nlinarith [low W.1 W.2 c, sq_nonneg (C r c)]
  have forth : w r ≤ w (pi r) := by
    refine ciSup_le fun W => ?_
    have a := step (pi r) W.1 W.2
    have b := single_le_sum (f := fun k => C (pi r) k ^ 2 * n W.1 k) (fun k _ => nn _ _ _) (mem_univ (pi (pi r)))
    simp only [pi_pi] at b
    have := one (pi r); rw [pi_pi] at this; rw [this, one_mul] at b
    exact b.trans a
  have : C r c ^ 2 ≤ 0 := by linarith
  exact pow_eq_zero_iff (two_ne_zero) |>.1 (le_antisymm this (sq_nonneg _))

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
  /-- acts can be done one after the other -/
  mul : ∀ W ∈ G, ∀ V ∈ G, W * V ∈ G
  /-- and undone -/
  inv : ∀ W ∈ G, ∃ V ∈ G, W * V = 1
  /-- no negative chance, for any word -/
  good : ∀ W ∈ G, Good W
  /-- the constant stays -/
  const : ∀ W ∈ G, ∀ c, W (0,0) c = if c = (0,0) then 1 else 0
  /-- copy: x1 stays, x2 and x1x2 change places -/
  hC : C ∈ G
  x1 : ∀ c, C (1,0) c = if c = (1,0) then 1 else 0
  x2 : ∀ c, C (0,1) c = if c = (1,1) then 1 else 0
  xx : ∀ c, C (1,1) c = if c = (0,1) then 1 else 0
  /-- Z1: p2 stays, p1 and p1p2 change places -/
  p2 : ∀ c, C (0,2) c = if c = (0,2) then 1 else 0
  p1 : ∀ c, C (2,0) c = if c = (2,2) then 1 else 0
  pp : ∀ c, C (2,2) c = if c = (2,0) then 1 else 0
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

/-- the sixteen main entries (steps 5a), from their positivity alone -/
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
    ((P.xx _).trans (if_pos rfl)) ((P.p2 _).trans (if_pos rfl)) ((P.p1 _).trans (if_pos rfl)) ((P.pp _).trans (if_pos rfl)) P.y1 P.y2
  exact ⟨fun r c hc => only_pi G P.mul P.inv bd P.flips C P.hC key.1 r c hc, key.1, key.2.1, key.2.2.1, key.2.2.2.1, key.2.2.2.2.1, key.2.2.2.2.2⟩
end Classify
#print axioms Classify.step1
#print axioms Classify.only_pi
#print axioms Classify.entries
#print axioms Classify.classify
