import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Before breakdown

A trace is the ordered list of local cumulative doses and cumulative
load signals actually delivered to a single armed comparator. In particular
the two entries need not be measured at the same source tick.
-/

noncomputable section
namespace CommonReturn
set_option autoImplicit false

structure Sample where
  d : ℝ
  t : ℝ
  ht : 0 ≤ t

abbrev Trace := List Sample
abbrev Pair := Trace × Trace

def first (k g : ℝ) : Trace → Option ℕ
  | [] => none
  | p :: ps =>
    if g ≤ p.d - k * p.t then some 0 else (first k g ps).map Nat.succ

def edge (k g : ℝ) (ps : Trace) : Prop := (first k g ps).isSome

/-- A later decline cannot undo an earlier attainment. -/
theorem clock (k g : ℝ) (ps : Trace) (n : ℕ) (h : first k g ps = some n) :
    ∃ (pre : Trace) (p : Sample) (post : Trace),
      ps = pre ++ p :: post ∧ pre.length = n ∧
      (∀ q ∈ pre, q.d - k * q.t < g) ∧ g ≤ p.d - k * p.t := by
  induction ps generalizing n with
  | nil => simp [first] at h
  | cons p ps ih =>
    by_cases hp : g ≤ p.d - k * p.t
    · simp [first, hp] at h
      exact ⟨[], p, ps, rfl, h, by simp, hp⟩
    · cases e : first k g ps with
      | none => simp [first, hp, e] at h
      | some m =>
        simp [first, hp, e] at h
        obtain ⟨pre, q, post, he, hl, hpre, hq⟩ := ih m e
        refine ⟨p :: pre, q, post, ?_, ?_, ?_, hq⟩
        · rw [he]
          rfl
        · simpa only [List.length_cons, hl, Nat.succ_eq_add_one] using h
        · exact List.forall_mem_cons.mpr ⟨lt_of_not_ge hp, hpre⟩

private theorem any_cons {α : Type} (P : α → Prop) (x : α) (xs : List α) :
    (∃ w ∈ x :: xs, P w) ↔ P x ∨ ∃ w ∈ xs, P w := by
  simp [or_and_right, exists_or]

theorem attained (k g : ℝ) (ps : Trace) :
    edge k g ps ↔ ∃ p ∈ ps, g ≤ p.d - k * p.t := by
  induction ps with
  | nil => simp [edge, first]
  | cons p ps ih =>
    rw [any_cons, ← ih]
    by_cases h : g ≤ p.d - k * p.t <;> simp [edge, first, h]

/- Closed upper bounds on k, including vacuous and unavoidable events. -/
inductive Cut where
  | never
  | cap (r : ℝ)
  | always

open Cut

def allows (k : ℝ) : Cut → Prop
  | never => False
  | cap r => k ≤ r
  | always => True

def larger : Cut → Cut → Cut
  | always, _ | _, always => always
  | never, c | c, never => c
  | cap r, cap s => cap (max r s)

def smaller : Cut → Cut → Cut
  | never, _ | _, never => never
  | always, c | c, always => c
  | cap r, cap s => cap (min r s)

private theorem admitsL (k : ℝ) (c d : Cut) :
    allows k (larger c d) ↔ allows k c ∨ allows k d := by
  cases c <;> cases d <;> simp [larger, allows]

private theorem admitsS (k : ℝ) (c d : Cut) :
    allows k (smaller c d) ↔ allows k c ∧ allows k d := by
  cases c <;> cases d <;> simp [smaller, allows]

def peak {α : Type} (f : α → Cut) : List α → Cut
  | [] => never
  | x :: xs => larger (f x) (peak f xs)

private theorem admitsP {α : Type} (k : ℝ) (f : α → Cut) (xs : List α) :
    allows k (peak f xs) ↔ ∃ x ∈ xs, allows k (f x) := by
  induction xs with
  | nil => simp [peak, allows]
  | cons x xs ih => rw [peak, admitsL, ih, any_cons]

def limit (g : ℝ) (p : Sample) : Cut :=
  if p.t = 0 then (if g ≤ p.d then always else never) else cap ((p.d - g) / p.t)

private theorem admitLim (k g : ℝ) (p : Sample) :
    allows k (limit g p) ↔ g ≤ p.d - k * p.t := by
  by_cases ht : p.t = 0
  · by_cases h : g ≤ p.d <;> simp [limit, ht, h, allows]
  · rw [limit, if_neg ht, allows, le_div_iff₀ (lt_of_le_of_ne p.ht (Ne.symm ht))]
    constructor <;> intro h <;> linarith

def score (g : ℝ) (ps : Trace) := peak (limit g) ps
def joint (g : ℝ) (p : Pair) := smaller (score g p.1) (score g p.2)

theorem edge_iff (k g : ℝ) (ps : Trace) :
    edge k g ps ↔ allows k (score g ps) := by
  simp only [attained, score, admitsP, admitLim]

/-- Supply all vacancy cells, all distinct same-start cell pairs, and all
distinct-site pairs on the two alternative starts. No maximizer is wired in. -/
theorem interval (k g : ℝ) (vac : List Trace) (rivals choices : List Pair) :
    ((∀ x ∈ vac, ¬ edge k g x) ∧
     (∀ p ∈ rivals, ¬ (edge k g p.1 ∧ edge k g p.2)) ∧
     (∃ p ∈ choices, edge k g p.1 ∧ edge k g p.2)) ↔
    ¬ allows k (larger (peak (score g) vac) (peak (joint g) rivals)) ∧
      allows k (peak (joint g) choices) := by
  simp only [admitsL, admitsP, joint, admitsS, edge_iff, not_or, not_exists, not_and,
    and_assoc]

/- The weak illuminated flank and the central cell in the one-patch data.
Repeated samples and all-zero prefixes are omitted for flag tests only. -/
def side : Trace := [⟨1, 1, zero_le_one⟩, ⟨1, 2, zero_le_two⟩]
def mid : Trace := [⟨0, 1, zero_le_one⟩, ⟨1, 2, zero_le_two⟩]

theorem weak (k g : ℝ) (hg : 0 < g) :
    edge k g side ∧ ¬ edge k g mid ↔ 1 - 2 * k < g ∧ g ≤ 1 - k := by
  simp only [attained, side, mid, any_cons, List.not_mem_nil, false_and,
    exists_false, or_false, not_or, not_le]
  constructor
  · rintro ⟨h | h, _, ht⟩ <;> constructor <;> linarith
  · rintro ⟨h, h'⟩
    exact ⟨Or.inl (by linarith), by linarith, by linarith⟩

/-- Each strong pair consists of its centre and one flank. Only one common
central sample, a pointwise flank envelope and one attained endpoint are needed. -/
theorem whole (k g : ℝ) (hk : 0 ≤ k) (hg : 0 < g) (strong : List Pair)
    (early : ∀ r ∈ strong, ∃ p ∈ r.1, p.d = 1 ∧ p.t = 1)
    (envelope : ∀ r ∈ strong, ∀ p ∈ r.2, 0 ≤ p.d ∧ p.d ≤ 3 ∧ 2 * p.d ≤ p.t)
    (witness : ∃ r ∈ strong, ∃ p ∈ r.2, p.d = 3 ∧ p.t = 6) :
    ((edge k g side ∧ ¬ edge k g mid) ∧
       ∀ r ∈ strong, ¬ (edge k g r.1 ∧ edge k g r.2)) ↔
      3 * (1 - 2 * k) < g ∧ g ≤ 1 - k := by
  rw [weak k g hg]
  constructor
  · rintro ⟨⟨_, hs⟩, quiet⟩
    obtain ⟨r, hr, p, hp, hd, ht⟩ := witness
    obtain ⟨c, hc, cd, ct⟩ := early r hr
    refine ⟨lt_of_not_ge ?_, hs⟩
    intro h
    apply quiet r hr
    rw [attained, attained]
    exact ⟨⟨c, hc, by rw [cd, ct]; linarith⟩, ⟨p, hp, by rw [hd, ht]; linarith⟩⟩
  · rintro ⟨hw, hs⟩
    refine ⟨⟨by linarith, hs⟩, ?_⟩
    rintro r hr ⟨_, event⟩
    obtain ⟨p, hp, hit⟩ := (attained _ _ _).mp event
    obtain ⟨dl, du, tot⟩ := envelope r hr p hp
    have tk := mul_le_mul_of_nonneg_left tot hk
    rcases le_total 0 (1 - 2 * k) with h | h
    · linarith only [hw, hit, tk, mul_le_mul_of_nonneg_right du h]
    · linarith only [hg, hit, tk, mul_nonpos_of_nonneg_of_nonpos dl h]

theorem possible_gap (g : ℝ) (hg : 0 < g) :
    (∃ k : ℝ, 0 ≤ k ∧ 3 * (1 - 2 * k) < g ∧ g ≤ 1 - k) ↔ g < 3 / 5 := by
  constructor
  · rintro ⟨k, _, h, h'⟩
    linarith
  · intro h
    exact ⟨1 - g, by linarith, by linarith, by linarith⟩

/- The same negative flank in strong R and B, retaining the three
samples at which its local dose rises. The full load differs. -/
def inR : Trace :=
  [⟨1, 3, by linarith⟩, ⟨2, 4, by linarith⟩, ⟨3, 6, by linarith⟩]

def inB : Trace :=
  [⟨1, 3, by linarith⟩, ⟨2, 5, by linarith⟩, ⟨3, 11, by linarith⟩]

theorem fixed_local (k g : ℝ) (hg : 0 < g) :
    inR.map Sample.d = inB.map Sample.d ∧
    ((edge k g inR ∧ ¬ edge k g inB) ↔
      2 - 5 * k < g ∧ 3 - 11 * k < g ∧ g ≤ 3 - 6 * k) := by
  refine ⟨rfl, ?_⟩
  simp only [attained, inR, inB, any_cons, List.not_mem_nil, false_and, exists_false,
    or_false, not_or, not_le]
  constructor
  · rintro ⟨h | h | h, h₁, h₂, h₃⟩ <;> exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨h₂, h₃, hr⟩
    exact ⟨Or.inr (Or.inr (by linarith)), by linarith, by linarith, by linarith⟩

/- For two ordered edges let x,y be disjoint local charges at the
respective crossings and s,t the common totals by those times.
A and B bound the local charges. This relaxation drops the optical history. -/
def canOrder (k g A B : ℝ) : Prop :=
  ∃ x y s t : ℝ, 0 ≤ x ∧ 0 ≤ y ∧ x ≤ A ∧ y ≤ B ∧
    x ≤ s ∧ s ≤ t ∧ x + y ≤ t ∧ g ≤ x - k * s ∧ g ≤ y - k * t

theorem costs (k g A B : ℝ) (hk : 0 ≤ k) (hk' : k < 1) (hg : 0 < g) :
    canOrder k g A B ↔ g ≤ (1 - k) * A ∧ g ≤ (1 - k)^2 * B := by
  have ha : 0 < 1 - k := by linarith
  constructor
  · rintro ⟨x, y, s, t, _, _, hA, hB, hs, _, ht, h₁, h₂⟩
    have firstCost : g ≤ (1 - k) * x := by
      linarith only [h₁, mul_le_mul_of_nonneg_left hs hk]
    have rest : g + k * x ≤ (1 - k) * y := by
      linarith only [h₂, mul_le_mul_of_nonneg_left ht hk]
    refine ⟨firstCost.trans (mul_le_mul_of_nonneg_left hA ha.le), ?_⟩
    linarith only [mul_le_mul_of_nonneg_left rest ha.le,
      mul_le_mul_of_nonneg_left firstCost hk, mul_le_mul_of_nonneg_left hB (sq_nonneg (1-k))]
  · rintro ⟨hA, hB⟩
    let x := g / (1 - k)
    have xp : 0 ≤ x := div_nonneg hg.le ha.le
    have hx : (1 - k) * x = g := mul_div_cancel₀ g ha.ne'
    have xa : x ≤ A := by
      apply le_of_mul_le_mul_left _ ha
      exact hx.le.trans hA
    have bp : 0 ≤ B := by
      apply le_of_mul_le_mul_left _ (mul_pos ha ha)
      linarith
    refine ⟨x, B, x, x+B, xp, bp, xa, le_rfl, le_rfl, by linarith, le_rfl, by linarith, ?_⟩
    apply le_of_mul_le_mul_left _ ha
    linarith only [hB, congrArg (fun z : ℝ => k * z) hx]

end CommonReturn
end

#print axioms CommonReturn.clock
#print axioms CommonReturn.attained
#print axioms CommonReturn.edge_iff
#print axioms CommonReturn.interval
#print axioms CommonReturn.weak
#print axioms CommonReturn.whole
#print axioms CommonReturn.possible_gap
#print axioms CommonReturn.fixed_local
#print axioms CommonReturn.costs
