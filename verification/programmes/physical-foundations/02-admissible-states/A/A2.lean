/-! P3b: no condition on how the registers h are defined. B: cube, P ⊆ places with lumps, D: surface links. -/
universe u
variable {V L S : Type u}
def tot (B : List V) (f : V → Int) : Int := (B.map f).sum
theorem tot_ge (B : List V) (f : V → Int) (k : Int) (P : V → Bool) (h0 : ∀ v ∈ B, 0 ≤ f v)
    (h1 : ∀ v ∈ B, P v = true → k ≤ f v) : (B.countP P : Int) * k ≤ tot B f := by
  induction B with
  | nil => simp [tot]
  | cons a t ih =>
    have i := ih (fun v hv => h0 v (by simp [hv])) (fun v hv => h1 v (by simp [hv]))
    have a0 := h0 a (by simp)
    have a1 := h1 a (by simp)
    have e : tot (a :: t) f = f a + tot t f := by simp [tot]
    rw [List.countP_cons, e]
    by_cases hp : P a = true
    · have := a1 hp
      simp only [hp, if_true, Int.natCast_add, Int.add_mul]; simp; omega
    · simp [hp]; omega
theorem flux_le (D : List V) (f : V → Int) (K : Int) (h : ∀ l ∈ D, f l ≤ K) :
    tot D f ≤ (D.length : Int) * K := by
  induction D with
  | nil => simp [tot]
  | cons a t ih =>
    have i := ih (fun v hv => h v (by simp [hv]))
    have a0 := h a (by simp)
    have e : tot (a :: t) f = f a + tot t f := by simp [tot]
    rw [e, List.length_cons, Int.natCast_add, Int.add_mul]; simp; omega
/-- `flux l s` = signed register at l in state s, bounded by K, otherwise arbitrary. -/
theorem bounded_flux_no_volume (e : V → S → Int) (flux : V → S → Int) (B D : List V) (K δ ε : Int)
    (P : V → Bool) (pos : ∀ v ∈ B, ∀ s, 0 ≤ e v s) (bd : ∀ l ∈ D, ∀ s, flux l s ≤ K)
    (law : ∀ s, tot B (fun v => e v s) ≤ tot D (fun l => flux l s) + δ)
    (t : S) (planted : ∀ v ∈ B, P v = true → ε ≤ e v t) :
    (B.countP P : Int) * ε ≤ (D.length : Int) * K + δ := by
  have a := tot_ge B (fun v => e v t) ε P (fun v hv => pos v hv t) planted
  have b := flux_le D (fun l => flux l t) K (fun l hl => bd l hl t)
  have := law t
  omega
#print axioms bounded_flux_no_volume
