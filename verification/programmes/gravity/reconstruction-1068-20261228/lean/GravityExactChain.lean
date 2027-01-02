import Mathlib

/-!
# A whole-number chain with exact additive energy and energy exchange (K1's variant)

Cells form a ring `ZMod L` with `L` even, or the whole line `ℤ`.  Each cell holds two whole numbers
`(x, z)`.  With `P, Q` the second differences of `x` and `z` at a cell, one cell move changes them
to `(Q, -P)` if `P` and `Q` have equal parity, else to `(-P, -Q)`.  A step moves all even cells,
then all odd cells.  Source: K1/REPORT-D9.md, section 4.  Last section: D9, section 4, abstractly.
-/

open Filter

namespace GravityExactChain

/-- Second difference. -/
def sd (l c r : ℤ) : ℤ := l + r - 2 * c

/-- New content of a cell with content `c` between neighbours `l` and `r`. -/
def cell (l c r : ℤ × ℤ) : ℤ × ℤ :=
  let P := sd l.1 c.1 r.1
  let Q := sd l.2 c.2 r.2
  if 2 ∣ P - Q then (c.1 + (P - Q) / 2, c.2 + (P + Q) / 2) else (c.1 + P, c.2 + Q)

/-- Inverse cell move. -/
def cellInv (l c r : ℤ × ℤ) : ℤ × ℤ :=
  let P := sd l.1 c.1 r.1
  let Q := sd l.2 c.2 r.2
  if 2 ∣ P - Q then (c.1 + (P + Q) / 2, c.2 + (Q - P) / 2) else (c.1 + P, c.2 + Q)

lemma cell_pos {l c r : ℤ × ℤ} (h : 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2) :
    cell l c r = (c.1 + (sd l.1 c.1 r.1 - sd l.2 c.2 r.2) / 2, c.2 + (sd l.1 c.1 r.1 + sd l.2 c.2 r.2) / 2) := if_pos h

lemma cell_neg {l c r : ℤ × ℤ} (h : ¬ 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2) :
    cell l c r = (c.1 + sd l.1 c.1 r.1, c.2 + sd l.2 c.2 r.2) := if_neg h

lemma cellInv_pos {l c r : ℤ × ℤ} (h : 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2) :
    cellInv l c r = (c.1 + (sd l.1 c.1 r.1 + sd l.2 c.2 r.2) / 2, c.2 + (sd l.2 c.2 r.2 - sd l.1 c.1 r.1) / 2) := if_pos h

lemma cellInv_neg {l c r : ℤ × ℤ} (h : ¬ 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2) :
    cellInv l c r = (c.1 + sd l.1 c.1 r.1, c.2 + sd l.2 c.2 r.2) := if_neg h

/-- The cell move does what the rule says to the second differences. -/
theorem cell_spec (l c r : ℤ × ℤ) :
    (sd l.1 (cell l c r).1 r.1, sd l.2 (cell l c r).2 r.2) =
      if 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2 then (sd l.2 c.2 r.2, -sd l.1 c.1 r.1)
      else (-sd l.1 c.1 r.1, -sd l.2 c.2 r.2) := by
  by_cases h : 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2
  · rw [if_pos h, cell_pos h]
    simp only [sd] at h ⊢
    exact Prod.ext (by simp only; omega) (by simp only; omega)
  · rw [if_neg h, cell_neg h]
    simp only [sd] at h ⊢
    exact Prod.ext (by simp only; omega) (by simp only; omega)

lemma cellInv_cell (l c r : ℤ × ℤ) : cellInv l (cell l c r) r = c := by
  by_cases h : 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2
  · rw [cell_pos h, cellInv_pos (by simp only [sd] at h ⊢; omega)]
    simp only [sd] at h ⊢
    exact Prod.ext (by simp only; omega) (by simp only; omega)
  · rw [cell_neg h, cellInv_neg (by simp only [sd] at h ⊢; omega)]
    simp only [sd] at h ⊢
    exact Prod.ext (by simp only; omega) (by simp only; omega)

lemma cell_cellInv (l c r : ℤ × ℤ) : cell l (cellInv l c r) r = c := by
  by_cases h : 2 ∣ sd l.1 c.1 r.1 - sd l.2 c.2 r.2
  · rw [cellInv_pos h, cell_pos (by simp only [sd] at h ⊢; omega)]
    simp only [sd] at h ⊢
    exact Prod.ext (by simp only; omega) (by simp only; omega)
  · rw [cellInv_neg h, cell_neg (by simp only [sd] at h ⊢; omega)]
    simp only [sd] at h ⊢
    exact Prod.ext (by simp only; omega) (by simp only; omega)

/-- Twice the energy of the link between contents `a` and `b`. -/
def link (a b : ℤ × ℤ) : ℤ := (b.1 - a.1) ^ 2 + (b.2 - a.2) ^ 2

/-- A cell move keeps the energy of the two links at the cell. -/
lemma link_cell (l c r : ℤ × ℤ) :
    link l (cell l c r) + link (cell l c r) r = link l c + link c r := by
  obtain ⟨l1, l2⟩ := l
  obtain ⟨c1, c2⟩ := c
  obtain ⟨r1, r2⟩ := r
  by_cases h : 2 ∣ sd l1 c1 r1 - sd l2 c2 r2
  · rw [cell_pos h]
    simp only [sd, link] at h ⊢
    obtain ⟨m, hm⟩ := h
    have h1 : (l1 + r1 - 2 * c1 - (l2 + r2 - 2 * c2)) / 2 = m := by omega
    have h2 : (l1 + r1 - 2 * c1 + (l2 + r2 - 2 * c2)) / 2 = m + (l2 + r2 - 2 * c2) := by omega
    simp only [h1, h2]
    obtain rfl : l1 = 2 * c1 - r1 + (l2 + r2 - 2 * c2) + 2 * m := by linarith
    ring
  · rw [cell_neg h]
    simp only [sd, link]
    ring

/-! ### The chain -/

section chain
variable {R : Type*} [CommRing R] (ρ : R →+* ZMod 2)

/-- Move all cells of parity `k` with the cell move `g`; the others rest. -/
def half (g : ℤ × ℤ → ℤ × ℤ → ℤ × ℤ → ℤ × ℤ) (k : ZMod 2) (s : R → ℤ × ℤ) : R → ℤ × ℤ :=
  fun i => if ρ i = k then g (s (i - 1)) (s i) (s (i + 1)) else s i

/-- One step: even cells, then odd cells. -/
def step (s : R → ℤ × ℤ) : R → ℤ × ℤ := half ρ cell 1 (half ρ cell 0 s)

/-- One step back: odd cells, then even cells, with the inverse cell move. -/
def back (s : R → ℤ × ℤ) : R → ℤ × ℤ := half ρ cellInv 0 (half ρ cellInv 1 s)

lemma par (z k : ZMod 2) : (z - 1 = k ↔ ¬ z = k) ∧ (z + 1 = k ↔ ¬ z = k) := by
  revert z k; decide

lemma half_half {g g' : ℤ × ℤ → ℤ × ℤ → ℤ × ℤ → ℤ × ℤ} (h : ∀ l c r, g' l (g l c r) r = c)
    (k : ZMod 2) (s : R → ℤ × ℤ) : half ρ g' k (half ρ g k s) = s := by
  funext i
  by_cases hi : ρ i = k
  · have h1 : ¬ ρ (i - 1) = k := by rw [map_sub, map_one, (par _ _).1]; exact not_not.2 hi
    have h2 : ¬ ρ (i + 1) = k := by rw [map_add, map_one, (par _ _).2]; exact not_not.2 hi
    simp only [half, if_pos hi, if_neg h1, if_neg h2, h]
  · simp only [half, if_neg hi]

/-- **One-to-one, with explicit inverse.** -/
theorem back_step (s : R → ℤ × ℤ) : back ρ (step ρ s) = s ∧ step ρ (back ρ s) = s := by
  constructor
  · rw [back, step, half_half ρ cellInv_cell, half_half ρ cellInv_cell]
  · rw [back, step, half_half ρ cell_cellInv, half_half ρ cell_cellInv]

/-- **Local.**  The new content of cell `i` depends only on the cells `i-2, …, i+2`. -/
theorem step_local (s s' : R → ℤ × ℤ) (i : R)
    (h : ∀ j ∈ ({i - 1 - 1, i - 1, i, i + 1, i + 1 + 1} : Set R), s j = s' j) :
    step ρ s i = step ρ s' i := by
  have a := h (i - 1 - 1) (by simp)
  have b := h (i - 1) (by simp)
  have c := h i (by simp)
  have d := h (i + 1) (by simp)
  have f := h (i + 1 + 1) (by simp)
  simp only [step, half, sub_add_cancel, add_sub_cancel_right, a, b, c, d, f]

/-- Twice the energy of the link from cell `i` to cell `i+1`. -/
def en (s : R → ℤ × ℤ) (i : R) : ℤ := link (s i) (s (i + 1))

/-- What a half step does to the energy of a link is compensated at one neighbouring link. -/
lemma en_half (k : ZMod 2) (s : R → ℤ × ℤ) (i : R) (hi : ρ i = k) :
    en (half ρ cell k s) (i - 1) - en s (i - 1) = -(en (half ρ cell k s) i - en s i) := by
  have h1 : ¬ ρ (i - 1) = k := by rw [map_sub, map_one, (par _ _).1]; exact not_not.2 hi
  have h2 : ¬ ρ (i + 1) = k := by rw [map_add, map_one, (par _ _).2]; exact not_not.2 hi
  have := link_cell (s (i - 1)) (s i) (s (i + 1))
  simp only [en, half, sub_add_cancel, if_pos hi, if_neg h1, if_neg h2]
  linarith

/-- The two links at a cell of parity `k`, exchanged. -/
def swapLink (k : ZMod 2) : Equiv.Perm R :=
  Function.Involutive.toPerm (fun i => if ρ i = k then i - 1 else i + 1) (by
    intro i
    by_cases hi : ρ i = k
    · have h1 : ¬ ρ (i - 1) = k := by rw [map_sub, map_one, (par _ _).1]; exact not_not.2 hi
      simp only [if_pos hi, if_neg h1, sub_add_cancel]
    · have h2 : ρ (i + 1) = k := by rw [map_add, map_one, (par _ _).2]; exact hi
      simp only [if_neg hi, if_pos h2, add_sub_cancel_right])

lemma en_half_swap (k : ZMod 2) (s : R → ℤ × ℤ) (i : R) :
    en (half ρ cell k s) (swapLink ρ k i) - en s (swapLink ρ k i)
      = -(en (half ρ cell k s) i - en s i) := by
  change en _ (if ρ i = k then i - 1 else i + 1) - en _ (if ρ i = k then i - 1 else i + 1) = _
  by_cases hi : ρ i = k
  · simp only [if_pos hi]; exact en_half ρ k s i hi
  · have h2 : ρ (i + 1) = k := by rw [map_add, map_one, (par _ _).2]; exact hi
    have := en_half ρ k s (i + 1) h2
    rw [add_sub_cancel_right] at this
    simp only [if_neg hi]; linarith

/-- **Exact energy on a finite ring.**  The sum over all links of
`(x_{i+1}-x_i)² + (z_{i+1}-z_i)²` is the same after a step, for every state. -/
theorem energy_kept [Fintype R] (s : R → ℤ × ℤ) : ∑ i, en (step ρ s) i = ∑ i, en s i := by
  have h : ∀ k (s : R → ℤ × ℤ), ∑ i, en (half ρ cell k s) i = ∑ i, en s i := by
    intro k s
    have h1 := Equiv.sum_comp (swapLink ρ k) fun i => en (half ρ cell k s) i - en s i
    simp only [en_half_swap, Finset.sum_neg_distrib, Finset.sum_sub_distrib] at h1
    linarith
  rw [step, h, h]

/-- States differing at finitely many cells. -/
def FinDiff (s s' : R → ℤ × ℤ) : Prop := {i | s i ≠ s' i}.Finite

lemma FinDiff.shift {s s' : R → ℤ × ℤ} (h : FinDiff s s') (a : R) :
    {i | s (i + a) ≠ s' (i + a)}.Finite := h.preimage (add_left_injective a).injOn

lemma FinDiff.half {s s' : R → ℤ × ℤ} (h : FinDiff s s') (k : ZMod 2) :
    FinDiff (half ρ cell k s) (half ρ cell k s') := by
  refine ((h.shift (-1)).union (h.union (h.shift 1))).subset fun i hi => ?_
  by_contra hn
  simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not, ← sub_eq_add_neg] at hn
  exact hi (by simp only [GravityExactChain.half, hn.1, hn.2.1, hn.2.2])

lemma FinDiff.en {s s' : R → ℤ × ℤ} (h : FinDiff s s') :
    (Function.support fun i => en s' i - en s i).Finite := by
  refine (h.union (h.shift 1)).subset fun i hi => ?_
  by_contra hn
  simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at hn
  exact hi (by simp only [GravityExactChain.en, hn.1, hn.2, sub_self])

/-- **Exact energy on an infinite chain, as differences.**  For two states that differ at finitely
many cells, the difference of their energies is the same after a step.  All sums are finite sums
(first two parts). -/
theorem energy_difference_kept {s s' : R → ℤ × ℤ} (h : FinDiff s s') :
    (Function.support fun i => en s' i - en s i).Finite ∧
    (Function.support fun i => en (step ρ s') i - en (step ρ s) i).Finite ∧
    ∑ᶠ i, (en (step ρ s') i - en (step ρ s) i) = ∑ᶠ i, (en s' i - en s i) := by
  have key : ∀ k {s s' : R → ℤ × ℤ}, FinDiff s s' →
      ∑ᶠ i, (en (half ρ cell k s') i - en (half ρ cell k s) i) = ∑ᶠ i, (en s' i - en s i) := by
    intro k s s' h
    have f1 := (h.half ρ k).en
    have f2 := h.en
    set d : R → ℤ := fun i => (en (half ρ cell k s') i - en (half ρ cell k s) i)
      - (en s' i - en s i) with hd
    have h1 := finsum_comp_equiv (swapLink ρ k) (f := d)
    have h2 : ∀ i, d (swapLink ρ k i) = -d i := fun i => by
      have a := en_half_swap ρ k s i
      have b := en_half_swap ρ k s' i
      simp only [hd]; linarith
    rw [finsum_congr h2, finsum_neg_distrib] at h1
    have h3 : ∑ᶠ i, d i = 0 := by linarith
    rw [hd, finsum_sub_distrib f1 f2] at h3
    linarith
  exact ⟨h.en, ((h.half ρ 0).half ρ 1).en, by rw [step, step, key 1 (h.half ρ 0), key 0 h]⟩

end chain

/-- The ring of `L` cells, `L` even, and the line `ℤ` are both covered. -/
theorem ring_and_line :
    (∀ (L : ℕ) [NeZero L] (hL : 2 ∣ L) (s : ZMod L → ℤ × ℤ),
      ∑ i, en (step (ZMod.castHom hL (ZMod 2)) s) i = ∑ i, en s i) ∧
    ∀ s s' : ℤ → ℤ × ℤ, FinDiff s s' →
      ∑ᶠ i, (en (step (Int.castRingHom (ZMod 2)) s') i - en (step (Int.castRingHom (ZMod 2)) s) i)
        = ∑ᶠ i, (en s' i - en s i) :=
  ⟨fun _ _ hL s => energy_kept (ZMod.castHom hL (ZMod 2)) s,
    fun _ _ h => (energy_difference_kept (Int.castRingHom (ZMod 2)) h).2.2⟩

/-! ### The kinds exchange energy -/

/-- Twice the energy of the kind `x`, and of the kind `z`, on a ring of four cells. -/
def enX (s : ZMod 4 → ℤ × ℤ) : ℤ := ∑ i, ((s (i + 1)).1 - (s i).1) ^ 2
def enZ (s : ZMod 4 → ℤ × ℤ) : ℤ := ∑ i, ((s (i + 1)).2 - (s i).2) ^ 2

/-- Parity on the ring of four cells. -/
def ρ4 : ZMod 4 →+* ZMod 2 := ZMod.castHom (by decide) (ZMod 2)

/-- One cell with `x = 2`, everything else 0. -/
def bump : ZMod 4 → ℤ × ℤ := fun i => if i = 1 then (2, 0) else (0, 0)

/-- **Energy passes from one kind to the other.**  Ring of four cells, start `x = (0,2,0,0)`,
`z = 0`: twice the energies are (8, 0) before and (4, 4) after one step. -/
theorem energy_exchanged :
    enX bump = 8 ∧ enZ bump = 0 ∧ enX (step ρ4 bump) = 4 ∧ enZ (step ρ4 bump) = 4 := by
  decide

/-! ### D9, section 4: recurrence or unlimited growth -/

/-- **Periodic or unlimited growth.**  `T` is one-to-one from `X` onto `X`, and only finitely many
points have `E ≤ C`, for each `C`.  Then every orbit is periodic, or `E (Tⁿ x) → ∞` for `n → +∞`
and for `n → -∞`.
In D9, `X` is the set of states up to the shifts that cost no energy.  `E` need not be kept.
Not stated: which case occurs, or any speed of growth. -/
theorem periodic_or_unbounded {X : Type*} (T : Equiv.Perm X) (E : X → ℝ)
    (hE : ∀ C, {x | E x ≤ C}.Finite) (x : X) :
    x ∈ Function.periodicPts T ∨
      (Tendsto (fun n : ℤ => E ((T ^ n) x)) atTop atTop ∧
        Tendsto (fun n : ℤ => E ((T ^ n) x)) atBot atTop) := by
  by_cases hp : x ∈ Function.periodicPts T
  · exact Or.inl hp
  right
  have lt : ∀ m n : ℤ, m < n → (T ^ m) x ≠ (T ^ n) x := by
    intro m n hmn h
    refine hp ⟨(n - m).toNat, by omega, ?_⟩
    have h1 : (T ^ (n - m)) x = x := by
      rw [sub_eq_neg_add, zpow_add, Equiv.Perm.mul_apply, ← h, ← Equiv.Perm.mul_apply, ← zpow_add,
        neg_add_cancel, zpow_zero, Equiv.Perm.one_apply]
    rw [← Int.toNat_of_nonneg (show 0 ≤ n - m by omega), zpow_natCast] at h1
    rwa [Function.IsPeriodicPt, Function.IsFixedPt, ← Equiv.Perm.coe_pow]
  have hinj : Function.Injective fun n : ℤ => (T ^ n) x := by
    intro m n h
    rcases lt_trichotomy m n with h' | h' | h'
    · exact absurd h (lt m n h')
    · exact h'
    · exact absurd h.symm (lt n m h')
  have hc : Tendsto (fun n : ℤ => E ((T ^ n) x)) cofinite atTop := by
    refine tendsto_atTop.2 fun C => ?_
    have := ((hE C).preimage hinj.injOn).compl_mem_cofinite
    filter_upwards [this] with n hn
    have hn' : ¬ E ((T ^ n) x) ≤ C := hn
    exact (not_le.1 hn').le
  rw [Int.cofinite_eq] at hc
  exact ⟨hc.mono_left le_sup_right, hc.mono_left le_sup_left⟩

end GravityExactChain

#print axioms GravityExactChain.cell_spec
#print axioms GravityExactChain.back_step
#print axioms GravityExactChain.step_local
#print axioms GravityExactChain.energy_kept
#print axioms GravityExactChain.energy_difference_kept
#print axioms GravityExactChain.ring_and_line
#print axioms GravityExactChain.energy_exchanged
#print axioms GravityExactChain.periodic_or_unbounded
