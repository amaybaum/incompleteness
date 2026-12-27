-- Algebraic core of Theorem 3, square (gbit) side: a 3x3 integer matrix having all four
-- vertices (1,±1,±1) as eigenvectors is scalar.  So a rate "depending on b" cannot depend on b.
theorem square_indecomposable
  (a b c d e f g h i p q r s : Int)
  (h1 : a+b+c = p ∧ d+e+f = p ∧ g+h+i = p)
  (h2 : a+b-c = q ∧ d+e-f = q ∧ g+h-i = -q)
  (h3 : a-b-c = r ∧ d-e-f = -r ∧ g-h-i = -r)
  (h4 : a-b+c = s ∧ d-e+f = -s ∧ g-h+i = s) :
  p = q ∧ q = r ∧ r = s ∧ a = p ∧ e = p ∧ i = p ∧ b = 0 ∧ c = 0 ∧ d = 0 ∧ f = 0 ∧ g = 0 ∧ h = 0 := by
  omega

-- Control: the bit (segment) (1,±1) does admit a nonscalar one, rates 0 and 2.
theorem bit_decomposable : ∃ a b c d p q : Int,
  (a+b = p ∧ c+d = p) ∧ (a-b = q ∧ c-d = -q) ∧ p ≠ q :=
  ⟨1, 1, 1, 1, 2, 0, by decide⟩

-- Core of Theorem 1: a path among finitely many hidden states along which a quantity is
-- multiplied by z each step revisits a state, so z^k fixes it for some 0<k≤n.
theorem no_inj (n : Nat) : ∀ f : Nat → Nat, (∀ k, k ≤ n → f k < n) →
    ∃ i j, i < j ∧ j ≤ n ∧ f i = f j := by
  induction n with
  | zero => intro f h; exact absurd (h 0 (Nat.le_refl 0)) (Nat.not_lt_zero _)
  | succ n ih =>
    intro f h
    by_cases hx : ∃ i, i < n+1 ∧ f i = f (n+1)
    · obtain ⟨i, hi, he⟩ := hx
      exact ⟨i, n+1, hi, Nat.le_refl _, he⟩
    · have hne : ∀ i, i < n+1 → f i ≠ f (n+1) := fun i hi he => hx ⟨i, hi, he⟩
      have hl := h (n+1) (Nat.le_refl _)
      obtain ⟨i, j, hij, hj, he⟩ := ih (fun k => if f k = n then f (n+1) else f k) (by
        intro k hk
        have h1 := h k (by omega)
        have h2 := hne k (by omega)
        show (if f k = n then f (n+1) else f k) < n
        split <;> omega)
      refine ⟨i, j, hij, by omega, ?_⟩
      have h1 := hne i (by omega)
      have h2 := hne j (by omega)
      have he' : (if f i = n then f (n+1) else f i) = (if f j = n then f (n+1) else f j) := he
      split at he' <;> split at he' <;> omega

theorem finite_period {V : Type} (z : V → V) (n : Nat) (x : Nat → V) (path : Nat → Nat)
    (inj : ∀ a b, z a = z b → a = b)
    (hp : ∀ k, k ≤ n → path k < n) (hz : ∀ k, x (path (k+1)) = z (x (path k))) :
    ∃ k, 0 < k ∧ k ≤ n ∧ Nat.repeat z k (x (path 0)) = x (path 0) := by
  obtain ⟨i, j, hij, hj, he⟩ := no_inj n path hp
  have hr : ∀ k, x (path k) = Nat.repeat z k (x (path 0)) := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => rw [hz, ih]; rfl
  have cancel : ∀ m k v, Nat.repeat z (m+k) v = Nat.repeat z m v → Nat.repeat z k v = v := by
    intro m; induction m with
    | zero => intro k v h; simpa [Nat.repeat] using h
    | succ m ih =>
      intro k v h
      apply ih k v
      apply inj
      have e : m+1+k = (m+k)+1 := by omega
      rw [e] at h; exact h
  refine ⟨j-i, by omega, by omega, cancel i (j-i) _ ?_⟩
  rw [show i+(j-i) = j by omega, ← hr, ← hr, he]

#print axioms square_indecomposable
#print axioms bit_decomposable
#print axioms finite_period
