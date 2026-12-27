-- One deterministic hidden strategy. For each of two settings a laboratory shows
-- 0: no carrier, 1: one carrier with value -1, 2: one carrier with value +1, 3: two carriers.
def cnt : Fin 4 → Nat | 0 => 0 | 1 => 1 | 2 => 1 | 3 => 2
def val : Fin 4 → Int | 0 => 0 | 1 => -1 | 2 => 1 | 3 => 0      -- only one-click runs scored
def all' : Fin 4 → Int | 0 => 1 | 1 => -1 | 2 => 1 | 3 => 1     -- every run scored

/-- Conserved total 2 for every setting pair: a lab's count can't depend on its own setting. -/
theorem count_setting_free (nA nB : Bool → Nat) (h : ∀ x y, nA x + nB y = 2) :
    nA true = nA false ∧ nB true = nB false := by
  have a := h true true; have b := h true false; have c := h false true; omega

/-- With conserved total the selected runs obey 2 in every strategy. -/
theorem selected_le_two : ∀ a0 a1 b0 b1 : Fin 4,
    (cnt a0 + cnt b0 = 2 ∧ cnt a0 + cnt b1 = 2 ∧ cnt a1 + cnt b0 = 2 ∧ cnt a1 + cnt b1 = 2) →
    val a0 * val b0 + val a0 * val b1 + val a1 * val b0 - val a1 * val b1 ≤ 2 *
      (if cnt a0 = 1 then 1 else 0) := by decide

/-- Scoring every run needs no conservation at all. -/
theorem all_runs_le_two : ∀ a0 a1 b0 b1 : Fin 4,
    all' a0 * all' b0 + all' a0 * all' b1 + all' a1 * all' b0 - all' a1 * all' b1 ≤ 2 := by decide

/-- Without conservation a selected strategy exceeds its share: 3 scored terms, no minus term. -/
theorem loophole : ∃ a0 a1 b0 b1 : Fin 4,
    val a0 * val b0 + val a0 * val b1 + val a1 * val b0 - val a1 * val b1 = 1 ∧
    cnt a1 = 1 ∧ cnt b1 = 0 ∧ cnt a0 = 0 := ⟨0, 2, 2, 0, by decide⟩
#print axioms count_setting_free
#print axioms selected_le_two
#print axioms all_runs_le_two
#print axioms loophole
