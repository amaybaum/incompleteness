/- C1: K against the rest forces volume growth. States of n cells = lists of length n. -/
def KeepsP {α : Type} (p : Nat) (C : List α → Prop) (n : Nat) : Prop :=
  ∀ pre y post, (pre ++ y :: post).length = n → C (pre ++ y :: post) →
    ∃ f : Fin p → α, (∀ u v, f u = f v → u = v) ∧ ∀ v, C (pre ++ f v :: post)

theorem many_states {α : Type} (p : Nat) : ∀ (n : Nat) (C : List α → Prop) (x : List α),
    x.length = n → C x → KeepsP p C n →
    ∃ g : List (Fin p) → List α,
      (∀ w, w.length = n → C (g w) ∧ (g w).length = n) ∧
      (∀ w w', w.length = n → w'.length = n → g w = g w' → w = w') := by
  intro n
  induction n with
  | zero =>
    intro C x hx hC _
    refine ⟨fun _ => x, fun w _ => ⟨hC, hx⟩, ?_⟩
    intro w w' h h' _
    rw [List.eq_nil_of_length_eq_zero h, List.eq_nil_of_length_eq_zero h']
  | succ n ih =>
    intro C x hx hC hK
    cases x with
    | nil => simp at hx
    | cons y ys =>
      have hys : ys.length = n := by simpa using hx
      obtain ⟨f, finj, hf⟩ := hK [] y ys (by simpa using hys) hC
      have step : ∀ v : Fin p, ∃ g : List (Fin p) → List α,
          (∀ w, w.length = n → C (f v :: g w) ∧ (g w).length = n) ∧
          (∀ w w', w.length = n → w'.length = n → g w = g w' → w = w') := by
        intro v
        refine ih (fun zs => C (f v :: zs)) ys hys (hf v) ?_
        intro pre z post hl hc
        exact hK (f v :: pre) z post (by simpa using hl) hc
      refine ⟨fun w => match w with
        | [] => []
        | v :: w' => f v :: (Classical.choose (step v)) w', ?_, ?_⟩
      · intro w hw
        cases w with
        | nil => simp at hw
        | cons v w' =>
          have := (Classical.choose_spec (step v)).1 w' (by simpa using hw)
          exact ⟨this.1, by simp [this.2]⟩
      · intro w w' hw hw' h
        cases w with
        | nil => simp at hw
        | cons v t =>
          cases w' with
          | nil => simp at hw'
          | cons v' t' =>
            simp only [List.cons.injEq] at h
            have e := finj _ _ h.1
            subst e
            have := (Classical.choose_spec (step v)).2 t t' (by simpa using hw) (by simpa using hw') h.2
            rw [this]

/- C2: flux that counts its own energy grows geometrically.
   E r = energy in the cube Q_r, b r = number of links with non-zero flux leaving Q_r. -/
theorem flux_grows (K : Nat) (E b : Nat → Nat)
    (gauss : ∀ r, E r ≤ K * b r) (own : ∀ r, E r + b (r+1) ≤ E (r+2)) (mono : ∀ r, E r ≤ E (r+1))
    (r0 j : Nat) : (K+1)^j * E r0 ≤ K^j * E (r0 + 2*j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have h1 : (K+1) * E (r0+2*j) ≤ K * E (r0+2*j+2) := by
      have a := gauss (r0+2*j+1); have b' := own (r0+2*j); have c := mono (r0+2*j)
      have d := Nat.mul_le_mul_left K b'
      rw [Nat.mul_add] at d; rw [Nat.add_mul, Nat.one_mul]; omega
    calc (K+1)^(j+1) * E r0 = (K+1) * ((K+1)^j * E r0) := by rw [Nat.pow_succ, Nat.mul_comm ((K+1)^j), Nat.mul_assoc]
      _ ≤ (K+1) * (K^j * E (r0+2*j)) := Nat.mul_le_mul_left _ ih
      _ = K^j * ((K+1) * E (r0+2*j)) := by rw [← Nat.mul_assoc, ← Nat.mul_assoc, Nat.mul_comm (K+1)]
      _ ≤ K^j * (K * E (r0+2*j+2)) := Nat.mul_le_mul_left _ h1
      _ = K^(j+1) * E (r0+2*(j+1)) := by rw [Nat.pow_succ, Nat.mul_assoc]; rfl

/- C3: doubling. A kept class stays kept, and the copy holds everything. -/
theorem doubled_kept {X : Type} (φ : X → X) (C : X → Prop) (h : ∀ x, C x → C (φ x)) :
    ∀ z : X × X, (C z.1 ∧ z.1 = z.2) → (C (φ z.1) ∧ φ z.1 = φ z.2) :=
  fun z hz => ⟨h _ hz.1, by rw [hz.2]⟩

#print axioms many_states
#print axioms flux_grows
#print axioms doubled_kept
