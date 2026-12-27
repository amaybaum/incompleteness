/-! Branch A. All states of the product V → σ are allowed. e v s : energy of place v.
N v u : cell u feeds e v.  Sh u : cell u is read by the surface data. -/
universe u w
variable {V : Type u} {σ : Type w}

def tot (B : List V) (f : V → Int) : Int := (B.map f).sum

theorem tot_le (B : List V) (f g m : V → Int) (h : ∀ v ∈ B, m v + f v ≤ g v) :
    tot B m + tot B f ≤ tot B g := by
  induction B with
  | nil => simp [tot]
  | cons a t ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun v hv => h v (by simp [hv]))
    simp only [tot, List.map_cons, List.sum_cons] at *
    omega

theorem tot_nonneg (B : List V) (m : V → Int) (h : ∀ v ∈ B, 0 ≤ m v) : 0 ≤ tot B m := by
  have := tot_le B (fun _ => 0) m (fun _ => 0) (by intro v hv; simpa using h v hv)
  have z : tot B (fun _ => (0:Int)) = 0 := by
    clear this h; induction B with
    | nil => rfl
    | cons a t ih => simpa [tot] using ih
  omega

theorem le_tot (B : List V) (m : V → Int) (h : ∀ v ∈ B, 0 ≤ m v) (v : V) (hv : v ∈ B) :
    m v ≤ tot B m := by
  induction B with
  | nil => simp at hv
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := tot_nonneg t m (fun x hx => h x (by simp [hx]))
    have e : tot (a :: t) m = m a + tot t m := by simp [tot]
    rcases List.mem_cons.mp hv with rfl | hv'
    · omega
    · have := ih (fun x hx => h x (by simp [hx])) hv'
      omega

/-- Reading with spread ≤ δ bounds every single excess energy by δ. -/
theorem excess_le_error (e : V → (V → σ) → Int) (c : V → σ) (N : V → V → Prop)
    (loc : ∀ v s s', (∀ u, N v u → s u = s' u) → e v s = e v s')
    (pos : ∀ v s, e v c ≤ e v s) (δ : Int) (v : V) (B : List V) (hv : v ∈ B)
    (Sh : V → Prop) (far : ∀ u, N v u → ¬ Sh u)
    (read : ∀ s s', (∀ u, Sh u → s u = s' u) →
      tot B (fun x => e x s) - tot B (fun x => e x s') ≤ δ) (s : V → σ) :
    e v s - e v c ≤ δ := by
  classical
  let t : V → σ := fun u => if N v u then s u else c u
  have h1 : e v t = e v s := loc v t s (fun u hu => by simp [t, hu])
  have h2 := read t c (fun u hu => by
    have : ¬ N v u := fun h => far u h hu
    simp [t, this])
  have h3 := tot_le B (fun x => e x c) (fun x => e x t) (fun x => e x t - e x c)
    (fun x _ => by omega)
  have h4 := le_tot B (fun x => e x t - e x c) (fun x _ => by have := pos x t; omega) v hv
  omega

/-- Exact reading around every place: positive energy is constant on ALL states. -/
theorem positive_readable_constant (e : V → (V → σ) → Int) (c : V → σ) (N : V → V → Prop)
    (loc : ∀ v s s', (∀ u, N v u → s u = s' u) → e v s = e v s')
    (pos : ∀ v s, e v c ≤ e v s)
    (read : ∀ v, ∃ (B : List V) (Sh : V → Prop), v ∈ B ∧ (∀ u, N v u → ¬ Sh u) ∧
      ∀ s s', (∀ u, Sh u → s u = s' u) → tot B (fun x => e x s) = tot B (fun x => e x s')) :
    ∀ v s, e v s = e v c := by
  intro v s
  obtain ⟨B, Sh, hv, far, rd⟩ := read v
  have := excess_le_error e c N loc pos 0 v B hv Sh far
    (fun a b h => by have := rd a b h; omega) s
  have := pos v s
  omega

/-- Volume form: a planted state that looks calm at the surface has total excess ≤ δ. -/
theorem planted_le_error (e : V → (V → σ) → Int) (c t : V → σ) (B : List V) (m : V → Int)
    (Sh : V → Prop) (δ : Int) (calm : ∀ u, Sh u → t u = c u)
    (ex : ∀ v ∈ B, m v + e v c ≤ e v t)
    (read : ∀ s s', (∀ u, Sh u → s u = s' u) →
      tot B (fun x => e x s) - tot B (fun x => e x s') ≤ δ) : tot B m ≤ δ := by
  have h1 := tot_le B (fun x => e x c) (fun x => e x t) m ex
  have h2 := read t c calm
  omega

/-- Control: without positivity a nonconstant readable density exists (σ = Int, V = Int). -/
theorem signed_control : ∃ e : Int → (Int → Int) → Int,
    (∀ s, tot [1,2,3] (fun x => e x s) = s 4 - s 1) ∧ ∃ s, e 1 s ≠ e 1 (fun _ => 0) :=
  ⟨fun x s => s (x+1) - s x, by intro s; simp [tot]; omega, fun x => x, by decide⟩

#print axioms excess_le_error
#print axioms positive_readable_constant
#print axioms planted_le_error
#print axioms signed_control
