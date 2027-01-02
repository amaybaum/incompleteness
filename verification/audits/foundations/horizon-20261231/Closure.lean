import Std

/- A bounded patch need not have permanent cell addresses. We only charge
   input sets that force the *whole* word, including later observations. -/
namespace HorizonClosure
variable {X Y : Type} (F : X → X) (readout : X → Y)

def advance (x : X) : Nat → X
  | 0 => x
  | n+1 => F (advance x n)

theorem plus (x : X) (a b : Nat) :
    advance F x (a+b) = advance F (advance F x a) b := by
  induction b with
  | zero => rfl
  | succ n ih => exact congrArg F ih

def Match (L : Nat) (x y : X) : Prop :=
  ∀ t : Nat, t < L → readout (advance F x t) = readout (advance F y t)

def Good (L w : Nat) (mass : (X → Prop) → Nat) (x : X) : Prop :=
  ∃ P : X → Prop, w ≤ mass P ∧ ∀ y, P y → Match F readout L x y

/-- The witnesses can be different for every past. No list of addresses is fixed. -/
theorem collision (L w k : Nat) (mass : (X → Prop) → Nat)
    (pos : 0 < w) (cap : ∀ E, mass E ≤ k*w)
    (add : ∀ E D, (∀ x, E x → D x → False) → mass E + mass D ≤ mass (fun x => E x ∨ D x))
    (u : Nat → X) (h : ∀ i, i ≤ k → Good F readout L w mass (u i)) :
    ∃ i j : Nat, i < j ∧ j ≤ k ∧ Match F readout L (u i) (u j) := by
  apply Classical.byContradiction
  intro none
  have pack : ∀ n, n ≤ k+1 → ∃ E : X → Prop, n*w ≤ mass E ∧
      ∀ y, E y → ∃ i, i < n ∧ Match F readout L (u i) y := by
    intro n
    induction n with
    | zero =>
      intro _
      exact ⟨fun _ => False, by simp, fun _ h => False.elim h⟩
    | succ n ih =>
      intro b
      obtain ⟨E, size, covers⟩ := ih (by omega)
      obtain ⟨D, weight, predicts⟩ := h n (by omega)
      have sep : ∀ y, E y → D y → False := by
        intro y hy dy
        obtain ⟨i, ilt, eq⟩ := covers y hy
        exact none ⟨i, n, ilt, by omega, fun t ht => (eq t ht).trans ((predicts y dy t ht).symm)⟩
      refine ⟨fun y => E y ∨ D y, ?_, ?_⟩
      · rw [Nat.succ_mul]
        exact Nat.le_trans (Nat.add_le_add size weight) (add E D sep)
      · intro y hy
        cases hy with
        | inl ey =>
          obtain ⟨i, ilt, eq⟩ := covers y ey
          exact ⟨i, by omega, eq⟩
        | inr dy => exact ⟨n, by omega, predicts y dy⟩
  obtain ⟨E, size, _⟩ := pack (k+1) (by omega)
  have := cap E
  rw [Nat.succ_mul] at size
  omega

/-- If all k+1 windows along a single trajectory are heavy, the visible
    result at k returns after P. No stationary measure or onto map used here. -/
theorem localReturn (w k p : Nat) (mass : (X → Prop) → Nat)
    (pos : 0 < w) (cap : ∀ E, mass E ≤ k*w)
    (add : ∀ E D, (∀ x, E x → D x → False) → mass E + mass D ≤ mass (fun x => E x ∨ D x))
    (period : ∀ d, 0 < d → d ≤ k → d ∣ p)
    (x : X) (h : ∀ i, i ≤ k → Good F readout (k+p) w mass (advance F x i)) :
    readout (advance F x k) = readout (advance F x (k+p)) := by
  obtain ⟨i,j,ij,jk,eq⟩ := collision F readout (k+p) w k mass pos cap add (advance F x) h
  obtain ⟨m, em⟩ := period (j-i) (by omega) (by omega)
  have step : ∀ n, (j-i)*n ≤ p →
      readout (advance F x k) = readout (advance F x (k+(j-i)*n)) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.mul_succ]
      intro le
      apply (ih (by omega)).trans
      have key := eq (k+(j-i)*n-i) (by omega)
      rw [← plus, ← plus, show i + (k+(j-i)*n-i) = k+(j-i)*n by omega,
          show j + (k+(j-i)*n-i) = k+((j-i)*n+(j-i)) by omega] at key
      exact key
  exact em.symm ▸ step m (Nat.le_of_eq em.symm)

theorem commonReturn (w k p : Nat) (mass : (X → Prop) → Nat)
    (pos : 0 < w) (cap : ∀ E, mass E ≤ k*w)
    (add : ∀ E D, (∀ x, E x → D x → False) → mass E + mass D ≤ mass (fun x => E x ∨ D x))
    (period : ∀ d, 0 < d → d ≤ k → d ∣ p)
    (h : ∀ y, Good F readout (k+p) w mass y)
    (onto : ∀ y, ∃ x, F x = y) (y : X) :
    readout y = readout (advance F y p) := by
  have back : ∀ n (z : X), ∃ x, advance F x n = z := by
    intro n
    induction n with
    | zero => exact fun z => ⟨z, rfl⟩
    | succ n ih =>
      intro z
      obtain ⟨a, ha⟩ := onto z
      obtain ⟨x, hx⟩ := ih a
      exact ⟨x, by rw [advance, hx, ha]⟩
  obtain ⟨x, hx⟩ := back k y
  have key := localReturn F readout w k p mass pos cap add period x (fun _ _ => h _)
  rw [plus, hx] at key
  exact key

#print axioms collision
#print axioms localReturn
#print axioms commonReturn
end HorizonClosure
