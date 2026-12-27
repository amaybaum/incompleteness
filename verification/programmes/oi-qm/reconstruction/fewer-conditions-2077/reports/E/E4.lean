/- First order, whole pair, over Rat, any index type I with at least two axes. Self-contained.
   `one_cell` and `bilinear_zero` are taken from the coordinator's R0/First.lean.
   Z p q r s = coefficient with which the number (r of cell 1, s of cell 2) feeds the number (p of cell 1, q of cell 2);
   none = "the number 1", some i = axis i. So Z none (some k) (some i) (some l): correlation (i,l) feeds reading k of cell 2, etc. -/
def Rate2 {I : Type} (x00 : Rat) (x0 y : I → Rat) (m : I → I → Rat) (i j : I) (c s : Rat) : Rat :=
  x00 + (c * x0 i + s * x0 j) - (c * y i + s * y j)
    - (c * c * m i i + c * s * (m i j + m j i) + s * s * m j j)
theorem one_cell {I : Type} (x00 : Rat) (x0 y : I → Rat) (m : I → I → Rat)
    (h : ∀ i j c s, i ≠ j → c * c + s * s = 1 → Rate2 x00 x0 y m i j c s = 0) :
    ∀ i j, i ≠ j → x0 i = y i ∧ m i i = x00 ∧ m i j = - m j i := by
  intro i j hij
  have h1 := h i j 1 0 hij (by decide +kernel)
  have h2 := h i j (-1) 0 hij (by decide +kernel)
  have h3 := h i j 0 1 hij (by decide +kernel)
  have h4 := h i j 0 (-1) hij (by decide +kernel)
  have h5 := h i j (3/5) (4/5) hij (by decide +kernel)
  have h6 := h i j (-3/5) (-4/5) hij (by decide +kernel)
  simp only [Rate2] at h1 h2 h3 h4 h5 h6
  refine ⟨?_, ?_, ?_⟩ <;> grind
theorem bilinear_zero (n00 p q r : Rat)
    (h : ∀ c b : Rat, c * c = 1 → b * b = 1 → n00 + c * p + b * q + c * b * r = 0) :
    n00 = 0 ∧ p = 0 ∧ q = 0 ∧ r = 0 := by
  have h1 := h 1 1 (by decide +kernel) (by decide +kernel)
  have h2 := h 1 (-1) (by decide +kernel) (by decide +kernel)
  have h3 := h (-1) 1 (by decide +kernel) (by decide +kernel)
  have h4 := h (-1) (-1) (by decide +kernel) (by decide +kernel)
  refine ⟨?_, ?_, ?_, ?_⟩ <;> grind

variable {I : Type}
abbrev PairMap (I : Type) := Option I → Option I → Option I → Option I → Rat
/-- cell-1 rate with cell 2 read out in slot q and prepared in slot s -/
def W (Z : PairMap I) (q s : Option I) (i j : I) (c d : Rat) : Rat :=
  Rate2 (Z none q none s) (fun a => Z none q (some a) s) (fun a => Z (some a) q none s) (fun a b => Z (some a) q (some b) s) i j c d
/-- The outcome "(not a) on cell 1, (t e_q) on cell 2" has rate 0 on a x (u e_s), a = c e_i + d e_j on the unit circle, t,u = ±1.
    (Four times the rate; it is 0 because the outcome is impossible on the state and the law runs both ways in time.) -/
def Excl (Z : PairMap I) : Prop := ∀ i j c d, i ≠ j → c * c + d * d = 1 → ∀ q s t u, t * t = 1 → u * u = 1 →
  W Z none none i j c d + t * W Z (some q) none i j c d + u * W Z none (some s) i j c d + t * u * W Z (some q) (some s) i j c d = 0
/-- the same with the cells exchanged -/
def swap (Z : PairMap I) : PairMap I := fun p q r s => Z q p s r

theorem slots (Z : PairMap I) (h : Excl Z) (i j : I) (c d : Rat) (hij : i ≠ j) (hc : c * c + d * d = 1) (q s : Option I) :
    W Z q s i j c d = 0 := by
  have key := fun q s => bilinear_zero _ _ _ _ (fun t u ht hu => h i j c d hij hc q s t u ht hu)
  cases q with
  | none => cases s with
    | none => exact (key i i).1
    | some s => exact (key i s).2.2.1
  | some q => cases s with
    | none => exact (key q i).2.1
    | some s => exact (key q s).2.2.2

/-- every slot of cell 2 carries a (multiple of 1) + turn + boost on cell 1 -/
theorem cell1 (Z : PairMap I) (h : Excl Z) (q s : Option I) (i j : I) (hij : i ≠ j) :
    Z none q (some i) s = Z (some i) q none s ∧ Z (some i) q (some i) s = Z none q none s ∧
    Z (some i) q (some j) s = - Z (some j) q (some i) s :=
  one_cell _ _ _ _ (fun i j c d hij hc => slots Z h i j c d hij hc q s) i j hij

/-- FIRST-ORDER NORMAL FORM. A = turn 1, C = turn 2, P = turn x turn, Q = turn x boost, R = boost x turn: nothing else.
    Only extra hypothesis: normalisation (nothing feeds the number 1). -/
theorem normal_form (Z : PairMap I) (two : ∀ i : I, ∃ j, i ≠ j) (h1 : Excl Z) (h2 : Excl (swap Z))
    (norm : ∀ r s, Z none none r s = 0) :
    -- the centre stays fixed (derived)
    (∀ p q, Z p q none none = 0) ∧
    -- no cross-feeding of one-cell readings, no boosts
    (∀ i k, Z (some i) none none (some k) = 0 ∧ Z none (some k) (some i) none = 0) ∧
    -- Q: correlation -> cell 1 and cell 1 -> correlation are the same antisymmetric numbers
    (∀ i j m, Z (some i) (some m) (some j) none = Z (some i) none (some j) (some m)) ∧
    (∀ i j m, Z (some i) none (some j) (some m) = - Z (some j) none (some i) (some m)) ∧
    -- R: mirrored
    (∀ p k l, Z (some p) (some k) none (some l) = Z none (some k) (some p) (some l)) ∧
    (∀ p k l, Z none (some k) (some p) (some l) = - Z none (some l) (some p) (some k)) ∧
    -- A, C antisymmetric
    (∀ i j, Z (some i) none (some j) none = - Z (some j) none (some i) none) ∧
    (∀ k l, Z none (some k) none (some l) = - Z none (some l) none (some k)) ∧
    -- correlation -> correlation: A and C on the diagonals, the rest (P) antisymmetric in both pairs
    (∀ i j k, Z (some i) (some k) (some j) (some k) = Z (some i) none (some j) none) ∧
    (∀ i k l, Z (some i) (some k) (some i) (some l) = Z none (some k) none (some l)) ∧
    (∀ i j k l, i ≠ j → Z (some i) (some k) (some j) (some l) = - Z (some j) (some k) (some i) (some l)) ∧
    (∀ i j k l, k ≠ l → Z (some i) (some k) (some j) (some l) = - Z (some i) (some l) (some j) (some k)) := by
  have a1 : ∀ q s i, Z none q (some i) s = Z (some i) q none s := fun q s i => (two i).elim fun j e => (cell1 Z h1 q s i j e).1
  have a2 : ∀ q s i, Z (some i) q (some i) s = Z none q none s := fun q s i => (two i).elim fun j e => (cell1 Z h1 q s i j e).2.1
  have a3 : ∀ q s i j, i ≠ j → Z (some i) q (some j) s = - Z (some j) q (some i) s := fun q s i j e => (cell1 Z h1 q s i j e).2.2
  have b1 : ∀ p r k, Z p none r (some k) = Z p (some k) r none := fun p r k => (two k).elim fun j e => (cell1 (swap Z) h2 p r k j e).1
  have b2 : ∀ p r k, Z p (some k) r (some k) = Z p none r none := fun p r k => (two k).elim fun j e => (cell1 (swap Z) h2 p r k j e).2.1
  have b3 : ∀ p r k l, k ≠ l → Z p (some k) r (some l) = - Z p (some l) r (some k) := fun p r k l e => (cell1 (swap Z) h2 p r k l e).2.2
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro p q
    cases p with
    | none => cases q with
      | none => exact norm _ _
      | some k => rw [← b1]; exact norm _ _
    | some i => cases q with
      | none => rw [← a1]; exact norm _ _
      | some k => rw [← a1, ← b1]; exact norm _ _
  · intro i k; exact ⟨by rw [← a1]; exact norm _ _, by rw [← b1]; exact norm _ _⟩
  · intro i j m; exact (b1 _ _ _).symm
  · intro i j m
    by_cases e : i = j
    · subst e; rw [a2, norm]; rfl
    · exact a3 _ _ _ _ e
  · intro p k l; exact (a1 _ _ _).symm
  · intro p k l
    by_cases e : k = l
    · subst e; rw [b2, norm]; rfl
    · exact b3 _ _ _ _ e
  · intro i j
    by_cases e : i = j
    · subst e; rw [a2, norm]; rfl
    · exact a3 _ _ _ _ e
  · intro k l
    by_cases e : k = l
    · subst e; rw [b2, norm]; rfl
    · exact b3 _ _ _ _ e
  · intro i j k; exact b2 _ _ _
  · intro i k l; exact a2 _ _ _
  · intro i j k l e; exact a3 _ _ _ _ e
  · intro i j k l e; exact b3 _ _ _ _ e
#print axioms normal_form
