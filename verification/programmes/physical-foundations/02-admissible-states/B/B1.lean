def it {X : Type} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => it f n (f x)
theorem it_add {X : Type} (f : X → X) (m n : Nat) (x : X) : it f (m+n) x = it f n (it f m x) := by
  induction m generalizing x with
  | zero => simp [it]
  | succ m ih => rw [Nat.succ_add]; simp only [it]; exact ih (f x)
/-- violation v never grows and, when positive, falls at some later tick: every recurring state has v = 0 -/
theorem recurring_obeys {X : Type} (f : X → X) (v : X → Nat)
    (mono : ∀ x, v (f x) ≤ v x) (falls : ∀ x, 0 < v x → ∃ t, v (it f t x) < v x)
    (x : X) (k : Nat) (hk : 0 < k) (ret : it f k x = x) : v x = 0 := by
  have mon : ∀ n y, v (it f n y) ≤ v y := by
    intro n; induction n with
    | zero => intro y; exact Nat.le_refl _
    | succ n ih => intro y; exact Nat.le_trans (ih (f y)) (mono y)
  have per : ∀ n, it f (n*k) x = x := by
    intro n; induction n with
    | zero => simp [it]
    | succ n ih => rw [Nat.succ_mul, it_add, ih, ret]
  cases Nat.eq_zero_or_pos (v x) with
  | inl h => exact h
  | inr h =>
    obtain ⟨t, ht⟩ := falls x h
    have hle : t ≤ t*k := Nat.le_mul_of_pos_right t hk
    have h1 : it f (t*k) x = it f (t*k - t) (it f t x) := by
      rw [← it_add]; congr 1; omega
    have h2 := mon (t*k - t) (it f t x)
    rw [← h1, per t] at h2
    omega
/-- an odd function of the two slices that is never negative vanishes -/
theorem odd_nonneg {Z : Type} (q : Z → Z → Int) (odd : ∀ a b, q b a = - q a b)
    (pos : ∀ a b, 0 ≤ q a b) (a b : Z) : q a b = 0 := by
  have h1 := pos a b; have h2 := pos b a; have h3 := odd a b; omega
/-- a whole-number quantity changing by the same amount c every tick, forwards and backwards, and never negative, does not change -/
theorem steady_flow (e : Int → Int) (c : Int) (h : ∀ t, e (t+1) = e t + c) (pos : ∀ t, 0 ≤ e t) : c = 0 := by
  have up : ∀ n : Nat, e n = e 0 + n*c := by
    intro n; induction n with
    | zero => simp
    | succ n ih => have := h n; push_cast; rw [this, ih, Int.add_mul]; omega
  have dn : ∀ n : Nat, e (-(n:Int)) = e 0 - n*c := by
    intro n; induction n with
    | zero => simp
    | succ n ih =>
      have := h (-((n:Int)+1)); rw [show -((n:Int)+1)+1 = -(n:Int) by omega, ih] at this
      push_cast; rw [Int.add_mul]; omega
  have h0 := pos 0
  have hN : ((e 0).toNat + 1 : Nat) = e 0 + 1 := by omega
  have a := pos ((e 0).toNat+1 : Nat); rw [up, hN] at a
  have b := pos (-(((e 0).toNat+1 : Nat):Int)); rw [dn, hN] at b
  have key : ∀ d : Int, 1 ≤ d → e 0 + 1 ≤ (e 0 + 1)*d := fun d hd => by
    have := Int.mul_le_mul_of_nonneg_left hd (show (0:Int) ≤ e 0 + 1 by omega); omega
  rcases Int.lt_trichotomy c 0 with hc | hc | hc
  · have := key (-c) (by omega); rw [Int.mul_neg] at this; omega
  · exact hc
  · have := key c (by omega); omega
#print axioms recurring_obeys
#print axioms odd_nonneg
#print axioms steady_flow
