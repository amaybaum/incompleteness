/-- ball step: the second-order condition -(r*r) ≥ 0 switches the coupling to an invariant further number off -/
theorem no_coupling (r : Int) (h : 0 ≤ -(r*r)) : r = 0 := by
  have h0 : 0 ≤ r*r := by
    rcases Int.le_total 0 r with h | h
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos h h
  have : r*r = 0 := by omega
  rcases Int.mul_eq_zero.mp this with h | h <;> exact h
/- label world: every cell carries a flip bit (1→Y, V→V·Z). A contact flips two cells at once; readings see unflipped cells only. -/
def par : List Bool → Bool := List.foldr xor false
/-- C: if the number of flips is even and all other cells are unflipped (read or ignored), the last cell is unflipped too: any number of cells -/
theorem condC (b : Bool) (l : List Bool) (even : par (b :: l) = false) (h : ∀ x ∈ l, x = false) : b = false := by
  have : par l = false := by
    induction l with
    | nil => rfl
    | cons c l ih =>
      have hc := h c (by simp)
      have hl : ∀ x ∈ l, x = false := fun x hx => h x (by simp [hx])
      subst hc
      have e2 : par (b :: l) = false := by simpa [par] using even
      simpa [par] using ih e2 hl
  simpa [par] using (show xor b (par l) = false from even) |> fun h => by simpa [this] using h
#print axioms no_coupling
#print axioms condC
