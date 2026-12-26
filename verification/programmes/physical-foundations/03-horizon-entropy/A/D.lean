/-- Descent bound: if every state of `X` (energy E+δ) is sent by `f` into `Y` (energy E)
and no state of `Y` is hit more than `M` times, then |X| ≤ M|Y|. -/
theorem descent_bound {α β : Type} [DecidableEq β] (f : α → β) (M : Nat) :
    ∀ (Y : List β) (X : List α), (∀ x ∈ X, f x ∈ Y) →
      (∀ y ∈ Y, X.countP (fun x => decide (f x = y)) ≤ M) → X.length ≤ M * Y.length := by
  intro Y
  induction Y with
  | nil =>
    intro X h _
    cases X with
    | nil => simp
    | cons a t => exact absurd (h a (by simp)) (by simp)
  | cons y Y ih =>
    intro X h hM
    let X' := X.filter (fun x => !decide (f x = y))
    have h1 : X'.length ≤ M * Y.length := by
      apply ih X'
      · intro x hx
        have hx' := List.mem_filter.mp hx
        have := h x hx'.1
        simp at hx'
        rcases List.mem_cons.mp this with e | e
        · exact absurd e hx'.2
        · exact e
      · intro z hz
        have := hM z (List.mem_cons_of_mem _ hz)
        refine Nat.le_trans ?_ this
        exact List.Sublist.countP_le List.filter_sublist
    have h2 := hM y (by simp)
    have h3 : X.length = X.countP (fun x => decide (f x = y)) + X'.length := by
      rw [List.length_eq_countP_add_countP (p := fun x => decide (f x = y))]
      congr 1
      rw [List.countP_eq_length_filter]
      congr 2
      funext x; simp
    rw [List.length_cons, Nat.mul_succ]
    omega

/-- One system with concave entropy: last step times E is at most the whole energy-dependent entropy. -/
theorem concave_slope (s : Nat → Int) (hc : ∀ n, s (n+2) - s (n+1) ≤ s (n+1) - s n) :
    ∀ n : Nat, ((n : Int) + 1) * (s (n+1) - s n) ≤ s (n+1) - s 0 := by
  intro n
  induction n with
  | zero => simp
  | succ k ih =>
    have h := hc k
    have h' : ((k : Int) + 1) * (s (k+2) - s (k+1)) ≤ ((k : Int) + 1) * (s (k+1) - s k) :=
      Int.mul_le_mul_of_nonneg_left h (by omega)
    have e : ((k + 1 : Nat) : Int) + 1 = ((k : Int) + 1) + 1 := by omega
    rw [e, Int.add_mul, Int.one_mul]
    show _ + (s (k+2) - s (k+1)) ≤ s (k+2) - s 0
    have : (((k : Int) + 1) * (s (k + 1 + 1) - s (k + 1))) = (((k : Int) + 1) * (s (k + 2) - s (k + 1))) := rfl
    omega

/-- Double: if s(E) - s(0) = b E^2 on the family point and s is concave there, E * slope ≤ b E^2,
while the family slope b(E+1)^2 - bE^2 exceeds 2 b E. -/
theorem half_slope (s : Nat → Int) (hc : ∀ n, s (n+2) - s (n+1) ≤ s (n+1) - s n)
    (b : Int) (n : Nat) (hf : s (n+1) - s 0 = b * (((n : Int) + 1) * ((n : Int) + 1))) :
    s (n+1) - s n ≤ b * ((n : Int) + 1) := by
  have h := concave_slope s hc n
  rw [hf] at h
  have e : b * (((n : Int) + 1) * ((n : Int) + 1)) = ((n : Int) + 1) * (b * ((n : Int) + 1)) := by
    rw [← Int.mul_assoc, Int.mul_comm]
  rw [e] at h
  exact Int.le_of_mul_le_mul_left h (by omega)
#print axioms descent_bound
#print axioms concave_slope
#print axioms half_slope
