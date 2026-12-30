/-!
Two small facts used in the third repair round (see README).
`F n`: with `n` ones among the six neighbours the cell changes its digit.
-/
def F (n : Nat) : Bool := n == 2 || n == 3 || n == 4

/-- Top-end lemma. A cell `c` holds the same digits in both contents. Below it they hold `a` and `!a`;
`p`, `q` are the ones among its other five neighbours. If `c` acts alike in both contents, and a change of the
digit below would be passed on in both, then `p` and `q` differ by exactly three. -/
theorem top_end (a : Bool) (p q : Fin 6)
    (same : F (p.val + a.toNat) = F (q.val + (!a).toNat))
    (passA : F (p.val + a.toNat) ≠ F (p.val + (!a).toNat))
    (passB : F (q.val + (!a).toNat) ≠ F (q.val + a.toNat)) :
    p.val = q.val + 3 ∨ q.val = p.val + 3 := by
  revert a p q; decide

/-- Changed cells of a free column: `now` is the half that was updated last, `before` the other half. -/
structure Col where
  now : Int → Bool
  before : Int → Bool

/-- One tick in a free column: a cell changes its status if the cell above or below is changed. -/
def step (s : Col) : Col :=
  ⟨fun z => xor (s.before z) (s.now (z - 1) || s.now (z + 1)), s.now⟩

/-- `h` is the highest changed cell, and it belongs to the half updated last. -/
def Top (h : Int) (s : Col) : Prop :=
  s.now h = true ∧ ∀ z, h < z → s.now z = false ∧ s.before z = false

theorem top_rises {h : Int} {s : Col} (t : Top h s) : Top (h + 1) (step s) := by
  obtain ⟨a, b⟩ := t
  refine ⟨?_, fun z hz => ⟨?_, (b z (by omega)).1⟩⟩
  · show xor (s.before (h + 1)) (s.now (h + 1 - 1) || s.now (h + 1 + 1)) = true
    rw [(b (h + 1) (by omega)).2, show h + 1 - 1 = h by omega, a]; rfl
  · show xor (s.before z) (s.now (z - 1) || s.now (z + 1)) = false
    rw [(b z (by omega)).2, (b (z - 1) (by omega)).1, (b (z + 1) (by omega)).1]; rfl

def run : Nat → Col → Col
  | 0, s => s
  | n + 1, s => step (run n s)

theorem top_after {h : Int} {s : Col} (t : Top h s) (n : Nat) : Top (h + n) (run n s) := by
  induction n with
  | zero => simpa [run] using t
  | succ n ih =>
    have := top_rises ih
    rwa [show h + ((n + 1 : Nat) : Int) = h + n + 1 by omega]

/-- In a free column such a damage never returns, however long one waits. -/
theorem never_returns {h : Int} {s : Col} (t : Top h s) {n : Nat} (hn : 0 < n) : run n s ≠ s := by
  intro e
  have := (top_after t n).1
  rw [e, (t.2 (h + n) (by omega)).1] at this
  exact absurd this (by decide)

/-- Damage in the middle of a free column is highest-cell damage as soon as its top cell was updated last;
in particular a single changed cell. -/
theorem single (h : Int) : Top h ⟨fun z => decide (z = h), fun _ => false⟩ :=
  ⟨by simp, fun z hz => ⟨by simp; omega, rfl⟩⟩

#print axioms top_end
#print axioms never_returns
#print axioms single
