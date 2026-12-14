import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-!
# A common first choice on histories with two committed edges

Each site carries its actual first service table (own pass, other pass).
Its later counts use the assigned wait for testing that site after both
leads pass. Interchanging the two waits changes these later fields.
All timing, source and readiness implications are conditional inputs.
-/

noncomputable section
namespace JointUse

structure Site where
  first : Bool → Bool → ℕ
  earliest : ℝ
  close : ℝ
  isolated : close < earliest → ∀ own, first own true = first own false
  packet : ℕ
  vacancy : ℕ
  preserved : Prop
  fresh : Prop
  rearmed : Prop
  alternative : Prop
  powered : Prop
  origin : first true true = 0 → packet = 1 → vacancy = 0 → preserved →
    fresh ∨ alternative
  recover : fresh → rearmed
  capacity : first true true = 0 → packet = 1 → powered

def soleOrTimely (x : Site) (n : ℕ) :=
  x.first true false = n ∨ x.earliest ≤ x.close

theorem timing (x : Site) (n : ℕ) (h : x.first true true = n) :
    soleOrTimely x n := by
  rcases le_or_gt x.earliest x.close with ht | ht
  · exact Or.inr ht
  · exact Or.inl ((x.isolated ht true).symm.trans h)

def wins (x y : Site) := x.first true true = 1 ∧ y.first true true = 0

def scores (x y : Site) :=
  wins x y ∧ y.packet = 1 ∧ y.vacancy = 0 ∧ y.preserved

def eligible (x y : Site) :=
  soleOrTimely x 1 ∧ soleOrTimely y 0 ∧ (y.rearmed ∨ y.alternative) ∧ y.powered

theorem necessary (x y : Site) (h : scores x y) : eligible x y := by
  obtain ⟨⟨hx, hy⟩, hp, hv, hr⟩ := h
  exact ⟨timing x 1 hx, timing y 0 hy, (y.origin hy hp hv hr).imp_left y.recover,
    y.capacity hy hp⟩

variable {ι : Type*} (D : Finset ι) (w : ι → ℝ)

def mass (P : ι → Prop) : ℝ := by
  classical
  exact ∑ i ∈ D, if P i then w i else 0

def tally (test : Site → Site → Prop) (x y : ι → Site) :=
  mass D w (fun i => test (x i) (y i))

def ceiling (x y : ι → Site) :=
  min (tally D w wins x y) (tally D w eligible x y)

def overlap (x y : ι → Site) :=
  mass D w (fun i => eligible (x i) (y i) ∧ eligible (y i) (x i))

theorem marginal (hw : ∀ i ∈ D, 0 ≤ w i) (x y : ι → Site) :
    tally D w scores x y ≤ ceiling D w x y := by
  classical
  have bound (test : Site → Site → Prop) (h : ∀ a b, scores a b → test a b) :
      tally D w scores x y ≤ tally D w test x y := by
    unfold tally mass
    apply Finset.sum_le_sum
    intro i hi
    by_cases hs : scores (x i) (y i)
    · simp [hs, h _ _ hs]
    · rw [if_neg hs]
      split
      · exact hw i hi
      · exact le_rfl
  exact le_min (bound wins (fun _ _ h => h.1)) (bound eligible necessary)

/-- Both entries use exactly the same first table on each weighted history. -/
theorem common (hw : ∀ i ∈ D, 0 ≤ w i) (x y : ι → Site) :
    tally D w scores x y + tally D w scores y x ≤
      min (ceiling D w x y + ceiling D w y x)
        (tally D w eligible x y + tally D w eligible y x - overlap D w x y) := by
  classical
  refine le_min (add_le_add (marginal D w hw x y) (marginal D w hw y x))
    (le_sub_iff_add_le.mpr ?_)
  unfold tally overlap mass
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i hi
  by_cases ha : scores (x i) (y i)
  · have hb : ¬scores (y i) (x i) := by
      intro h
      exact Nat.one_ne_zero (ha.1.1.symm.trans h.1.2)
    simp [ha, hb, necessary _ _ ha]
  · by_cases hb : scores (y i) (x i)
    · simp [ha, hb, necessary _ _ hb, add_comm]
    · simp only [if_neg ha, if_neg hb, zero_add]
      by_cases e : eligible (x i) (y i)
      · simp [e, hw i hi]
      · simp only [e, false_and, if_false, zero_add]
        split
        · exact hw i hi
        · exact le_rfl

/-- Here x tests site 0 at the long wait, y tests site 1 at the short
wait and early records a fresh edge at site 0 on the short continuation.
The third term charges losses of site 0 response between waits.
The final term permits other physical origins for a powered contrast. -/
theorem diagnostic (hw : ∀ i ∈ D, 0 ≤ w i) (x y : ι → Site) (early : ι → Prop) :
    tally D w scores x y + tally D w scores y x ≤
      mass D w (fun i => (x i).fresh) +
      mass D w (fun i => (y i).fresh ∧ ¬early i) +
      mass D w (fun i => early i ∧ ¬(x i).fresh) +
      mass D w (fun i => (x i).alternative ∨ (y i).alternative) := by
  classical
  unfold tally mass
  rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
    ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i hi
  have pos (p : Prop) : 0 ≤ (if p then w i else 0) := by
    split
    · exact hw i hi
    · exact le_rfl
  have cover (a b c d : Prop) (h : a ∨ b ∨ c ∨ d) :
      w i ≤ (if a then w i else 0) + (if b then w i else 0) +
        (if c then w i else 0) + (if d then w i else 0) := by
    rcases h with h | h | h | h <;> rw [if_pos h] <;>
      linarith only [pos a, pos b, pos c, pos d]
  by_cases p : scores (x i) (y i)
  · have nq : ¬scores (y i) (x i) := fun q => Nat.one_ne_zero (p.1.1.symm.trans q.1.2)
    rw [if_pos p, if_neg nq, add_zero]
    apply cover
    rcases (y i).origin p.1.2 p.2.1 p.2.2.1 p.2.2.2 with hit | alt
    · by_cases he : early i
      · by_cases hx : (x i).fresh
        · exact Or.inl hx
        · exact Or.inr (Or.inr (Or.inl ⟨he, hx⟩))
      · exact Or.inr (Or.inl ⟨hit, he⟩)
    · exact Or.inr (Or.inr (Or.inr (Or.inr alt)))
  · rw [if_neg p, zero_add]
    by_cases q : scores (y i) (x i)
    · rw [if_pos q]
      apply cover
      rcases (x i).origin q.1.2 q.2.1 q.2.2.1 q.2.2.2 with hit | alt
      · exact Or.inl hit
      · exact Or.inr (Or.inr (Or.inr (Or.inl alt)))
    · rw [if_neg q]
      exact add_nonneg (add_nonneg (add_nonneg (pos _) (pos _)) (pos _)) (pos _)

/-- Accounting only. Allocate target credits using mass a eligible only
for 0, b only for 1 and c for either. The variables u and v charge
disjoint portions of c. Physical implementability is a separate test. -/
theorem allocate (a b c x y : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (∃ u v : ℝ, 0 ≤ u ∧ u ≤ x ∧ 0 ≤ v ∧ v ≤ y ∧ u + v ≤ c ∧
      x - u ≤ a ∧ y - v ≤ b) ↔
    x ≤ a + c ∧ y ≤ b + c ∧ x + y ≤ a + b + c := by
  constructor
  · rintro ⟨u, v, hu, _, hv, _, hc', ha', hb'⟩
    exact ⟨by linarith, by linarith, by linarith⟩
  · rintro ⟨p, q, r⟩
    refine ⟨max 0 (x - a), max 0 (y - b), le_max_left _ _,
      max_le hx (by linarith), le_max_left _ _, max_le hy (by linarith),
      ?_, ?_, ?_⟩
    · rw [← le_sub_iff_add_le]
      apply max_le
      · have ht : max 0 (y - b) ≤ c := max_le hc (by linarith)
        exact sub_nonneg.mpr ht
      · rw [le_sub_iff_add_le, add_comm, ← le_sub_iff_add_le]
        exact max_le (by linarith) (by linarith)
    · linarith only [le_max_right (0 : ℝ) (x - a)]
    · linarith only [le_max_right (0 : ℝ) (y - b)]

#print axioms timing
#print axioms necessary
#print axioms marginal
#print axioms common
#print axioms diagnostic
#print axioms allocate

end JointUse
end
