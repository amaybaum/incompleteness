-- Probabilities are written as integers out of N. Agreement for sure of two factorised
-- readings (f for A, e for B) makes both readings definite, and equal.
theorem definite (N f e : Int) (hN : 0 < N) (f0 : 0 ≤ f) (f1 : f ≤ N) (e0 : 0 ≤ e) (e1 : e ≤ N)
    (h : f*(N-e) + e*(N-f) = 0) : (f = 0 ∧ e = 0) ∨ (f = N ∧ e = N) := by
  have a : 0 ≤ f*(N-e) := Int.mul_nonneg f0 (by omega)
  have b : 0 ≤ e*(N-f) := Int.mul_nonneg e0 (by omega)
  have a' : f*(N-e) = 0 := by omega
  have b' : e*(N-f) = 0 := by omega
  rcases Int.mul_eq_zero.mp a' with x | x <;> rcases Int.mul_eq_zero.mp b' with y | y <;> omega

-- weighted disagreement of a finite mixture of factorised hidden states (weight, f, e)
def dis (N : Int) : List (Nat × Int × Int) → Int
  | [] => 0
  | (p,f,e) :: l => (p:Int) * (f*(N-e) + e*(N-f)) + dis N l

def ok (N : Int) (c : Nat × Int × Int) : Prop := 0 ≤ c.2.1 ∧ c.2.1 ≤ N ∧ 0 ≤ c.2.2 ∧ c.2.2 ≤ N

theorem term_nonneg (N : Int) (c : Nat × Int × Int) (h : ok N c) :
    0 ≤ c.2.1*(N-c.2.2) + c.2.2*(N-c.2.1) := by
  obtain ⟨a,b,c',d⟩ := h
  have := Int.mul_nonneg a (show 0 ≤ N - c.2.2 by omega)
  have := Int.mul_nonneg c' (show 0 ≤ N - c.2.1 by omega)
  omega

theorem dis_nonneg (N : Int) : ∀ l : List (Nat × Int × Int), (∀ c ∈ l, ok N c) → 0 ≤ dis N l
  | [], _ => Int.le_refl 0
  | c :: l, h => by
    have h1 := term_nonneg N c (h c (List.mem_cons_self ..))
    have h2 := dis_nonneg N l (fun d hd => h d (List.mem_cons_of_mem _ hd))
    have h3 := Int.mul_nonneg (Int.ofNat_nonneg c.1) h1
    show 0 ≤ (c.1:Int) * (c.2.1*(N-c.2.2) + c.2.2*(N-c.2.1)) + dis N l
    omega

/-- In a mixture of products whose two records agree for sure, every member with positive
weight has a definite record on both sides. -/
theorem mixture_definite (N : Int) (hN : 0 < N) : ∀ l : List (Nat × Int × Int),
    (∀ c ∈ l, ok N c) → dis N l = 0 → ∀ c ∈ l, 0 < c.1 →
    (c.2.1 = 0 ∧ c.2.2 = 0) ∨ (c.2.1 = N ∧ c.2.2 = N)
  | [], _, _, c, hc, _ => by cases hc
  | d :: l, h, h0, c, hc, hp => by
    have h1 := term_nonneg N d (h d (List.mem_cons_self ..))
    have hl : ∀ x ∈ l, ok N x := fun x hx => h x (List.mem_cons_of_mem _ hx)
    have h2 := dis_nonneg N l hl
    have h3 := Int.mul_nonneg (Int.ofNat_nonneg d.1) h1
    have h0' : (d.1:Int) * (d.2.1*(N-d.2.2) + d.2.2*(N-d.2.1)) + dis N l = 0 := h0
    rcases List.mem_cons.mp hc with rfl | hc
    · have hz : (c.1:Int) * (c.2.1*(N-c.2.2) + c.2.2*(N-c.2.1)) = 0 := by omega
      rcases Int.mul_eq_zero.mp hz with x | x
      · omega
      · obtain ⟨a,b,c',e⟩ := h c (List.mem_cons_self ..)
        exact definite N _ _ hN a b c' e x
    · exact mixture_definite N hN l hl (by omega) c hc hp

#print axioms mixture_definite
