import OIBridge.CellsPauli

/-! # Which words can be generated, and which pure states can be reached -/

namespace OIBridge.Cells
open Matrix Complex
variable {N : ℕ}

/-- the unitary `cos θ + i sin θ H` -/
noncomputable def ex (θ : ℝ) (H : Mt N) : Mt N := (Real.cos θ : ℂ) • 1 + ((Real.sin θ : ℂ) * I) • H

theorem ex_star {H : Mt N} (h : Hᴴ = H) (θ) : (ex θ H)ᴴ = ex (-θ) H := by
  simp [ex, h, Matrix.conjTranspose_smul, -Complex.ofReal_cos, -Complex.ofReal_sin]

theorem ex_add {H : Mt N} (h : H * H = 1) (a b) : ex a H * ex b H = ex (a + b) H := by
  simp only [ex, Real.cos_add, Real.sin_add, add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, h]
  push_cast
  have hI : I * I = -1 := I_mul_I
  match_scalars
  · linear_combination (Complex.sin a * Complex.sin b) * hI
  · ring

theorem ex_unitary {H : Mt N} (h : Hᴴ = H) (h2 : H * H = 1) (θ) : (ex θ H)ᴴ * ex θ H = 1 := by
  rw [ex_star h, ex_add h2]; simp [ex]

theorem ex_unitary' {H : Mt N} (h : Hᴴ = H) (h2 : H * H = 1) (θ) : ex θ H * (ex θ H)ᴴ = 1 := by
  rw [ex_star h, ex_add h2]; simp [ex]

/-- a quarter law turns an anticommuting matrix into the product -/
theorem quarter_conj {H S : Mt N} (h : Hᴴ = H) (h2 : H * H = 1) (hs : S * H = -(H * S)) {t : ℝ}
    (ht : t = 1 ∨ t = -1) :
    ex (t * (Real.pi / 4)) H * S * (ex (t * (Real.pi / 4)) H)ᴴ = ((t : ℂ) * I) • (H * S) := by
  set V := ex (t * (Real.pi / 4)) H with hV
  have e1 : S * Vᴴ = V * S := by
    rw [hV, ex_star h]
    simp only [ex, Real.cos_neg, Real.sin_neg, mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul, mul_one, one_mul, hs]
    push_cast; module
  have e2 : V * V = ((t : ℂ) * I) • H := by
    rw [hV, ex_add h2, ← mul_add, show Real.pi / 4 + Real.pi / 4 = Real.pi / 2 by ring]
    rcases ht with rfl | rfl <;> simp [ex]
  rw [mul_assoc, e1, ← mul_assoc, e2, Matrix.smul_mul]

/-- a quarter law carries one generator to the product -/
theorem ex_conj {H S : Mt N} (h : Hᴴ = H) (h2 : H * H = 1) (hs : S * H = -(H * S)) {t : ℝ}
    (ht : t = 1 ∨ t = -1) (θ : ℝ) :
    ex (t * (Real.pi / 4)) H * ex θ S * (ex (t * (Real.pi / 4)) H)ᴴ = ex θ (((t : ℂ) * I) • (H * S)) := by
  have e3 := ex_unitary' h h2 (t * (Real.pi / 4))
  conv_lhs => rw [ex.eq_def θ]
  rw [mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul, mul_one, e3, Matrix.mul_smul, Matrix.smul_mul,
    quarter_conj h h2 hs ht, ex]

/-- a set of unitaries closed under product and inverse -/
structure Closed (A : Set (Mt N)) : Prop where
  mul : ∀ {U V}, U ∈ A → V ∈ A → U * V ∈ A
  star : ∀ {U}, U ∈ A → Uᴴ ∈ A

/-- the words that generate a whole one-parameter family inside `A` -/
def Gen (A : Set (Mt N)) : Set (Fin N → Fin 4) := {f | ∀ θ, ex θ (Pw f) ∈ A}

theorem gen_mul {A : Set (Mt N)} (hA : Closed A) {f g k : Fin N → Fin 4} {z : ℂ} (hz : z = I ∨ z = -I)
    (h : Pw f * Pw g = z • Pw k) {t : ℝ} (ht : t = 1 ∨ t = -1) (hf : ex (t * (Real.pi / 4)) (Pw f) ∈ A)
    (hg : g ∈ Gen A) : k ∈ Gen A := by
  have h1 : Pw g * Pw f = -(Pw f * Pw g) := by
    have := congrArg conjTranspose h
    rw [conjTranspose_mul, Pw_star, Pw_star, conjTranspose_smul, Pw_star] at this
    rw [this, h]
    rcases hz with rfl | rfl <;> simp
  have key : ∀ θ, ex θ (((t : ℂ) * I) • (Pw f * Pw g)) ∈ A := fun θ => by
    rw [← ex_conj (Pw_star f) (Pw_sq f) h1 ht θ]
    exact hA.mul (hA.mul hf (hg θ)) (hA.star hf)
  intro θ
  have hI : I * I = -1 := I_mul_I
  have : ∃ s : ℝ, (s = 1 ∨ s = -1) ∧ ((t : ℂ) * I) • (Pw f * Pw g) = (s : ℂ) • Pw k := by
    rw [h, smul_smul]
    rcases ht with rfl | rfl <;> rcases hz with rfl | rfl
    · exact ⟨-1, .inr rfl, by congr 1; push_cast; linear_combination hI⟩
    · exact ⟨1, .inl rfl, by congr 1; push_cast; linear_combination -hI⟩
    · exact ⟨1, .inl rfl, by congr 1; push_cast; linear_combination -hI⟩
    · exact ⟨-1, .inr rfl, by congr 1; push_cast; linear_combination hI⟩
  obtain ⟨s, hs, e⟩ := this
  have := key (s * θ)
  rw [e] at this
  convert this using 1
  rcases hs with rfl | rfl
  · simp
  · simp [ex, -Complex.ofReal_cos, -Complex.ofReal_sin]

/-- the word with letter `a` at `i`, `b` at `j`, nothing elsewhere -/
def two (i j : Fin N) (a b : Fin 4) : Fin N → Fin 4 := Function.update (Function.update 0 i a) j b

theorem gen_letter {A : Set (Mt N)} (hA : Closed A)
    (h1 : ∀ i a, a ≠ 0 → (Function.update 0 i a : Fin N → Fin 4) ∈ Gen A) {g : Fin N → Fin 4} (hg : g ∈ Gen A) (i : Fin N)
    (hi : g i ≠ 0) {d : Fin 4} (hd : d ≠ 0) : Function.update g i d ∈ Gen A := by
  by_cases h : d = g i
  · rw [h, Function.update_eq_self]; exact hg
  have t : ∀ b d : Fin 4, b ≠ 0 → d ≠ 0 → d ≠ b → xo d b ≠ 0 ∧ xo (xo d b) b = d := by decide
  obtain ⟨t1, t2⟩ := t (g i) d hi hd h
  have t3 : ∀ b d : Fin 4, b ≠ 0 → d ≠ 0 → d ≠ b → ph (xo d b) b = I ∨ ph (xo d b) b = -I := by
    intro b d hb hd h
    fin_cases b <;> fin_cases d <;> first | exact absurd rfl hb | exact absurd rfl hd | exact absurd rfl h | simp [xo, ph]
  have e := Pw_single g i (xo d (g i))
  rw [t2] at e
  exact gen_mul hA (t3 _ _ hi hd h) e (.inl rfl) (h1 i _ t1 _) hg

theorem gen_link {A : Set (Mt N)} (hA : Closed A) {t : ℝ} (ht : t = 1 ∨ t = -1)
    (h2 : ∀ i j, i ≠ j → ex (t * (Real.pi / 4)) (Pw (two i j 1 3)) ∈ A) {g : Fin N → Fin 4} (hg : g ∈ Gen A)
    {i j : Fin N} (hij : i ≠ j) (hi : g i = 2) (hj : g j = 0) :
    Function.update (Function.update g i 3) j 3 ∈ Gen A := by
  have h0 : ∀ x, ph 0 x = 1 ∧ xo 0 x = x := fun x => by fin_cases x <;> simp [ph, xo]
  have ti : two i j 1 3 i = 1 := by simp [two, Function.update_of_ne hij]
  have tj : two i j 1 3 j = 3 := by simp [two]
  have tk : ∀ k, k ≠ i → k ≠ j → two i j 1 3 k = 0 := fun k h1 h2 => by
    simp [two, Function.update_of_ne h1, Function.update_of_ne h2]
  refine gen_mul hA (z := I) (.inl rfl) (f := two i j 1 3) ?_ ht (h2 i j hij) hg
  rw [Pw_mul]
  congr 1
  · rw [Finset.prod_eq_single i]
    · rw [ti, hi]; rfl
    · intro k _ hk
      by_cases hkj : k = j
      · subst hkj; rw [tj, hj]; rfl
      · rw [tk k hk hkj]; exact (h0 _).1
    · simp
  · congr 1; funext k
    by_cases hkj : k = j
    · subst hkj; rw [tj, hj]; simp; rfl
    by_cases hk : k = i
    · subst hk; rw [ti, hi, Function.update_of_ne hij]; simp; rfl
    · rw [tk k hk hkj, Function.update_of_ne hkj, Function.update_of_ne hk]; exact (h0 _).2

/-- **One-cell turns and one quarter law on two cells generate every word.** -/
theorem gen_all {A : Set (Mt N)} (hA : Closed A)
    (h1 : ∀ i a, a ≠ 0 → (Function.update 0 i a : Fin N → Fin 4) ∈ Gen A) {t : ℝ} (ht : t = 1 ∨ t = -1)
    (h2 : ∀ i j, i ≠ j → ex (t * (Real.pi / 4)) (Pw (two i j 1 3)) ∈ A) :
    ∀ f : Fin N → Fin 4, f ≠ 0 → f ∈ Gen A := by
  have main : ∀ (m : ℕ) (f : Fin N → Fin 4), (Finset.univ.filter fun k => f k ≠ 0).card = m → f ≠ 0 → f ∈ Gen A := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
    intro f hm hf
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hf
    have hi : f i ≠ 0 := hi
    by_cases hs : ∀ k, k ≠ i → f k = 0
    · have : f = (Function.update 0 i (f i) : Fin N → Fin 4) := by
        funext k
        by_cases hk : k = i
        · subst hk; simp
        · rw [Function.update_of_ne hk, hs k hk]; rfl
      rw [this]; exact h1 i _ hi
    push Not at hs
    obtain ⟨j, hji, hj⟩ := hs
    let g := Function.update (Function.update f i 2) j 0
    have gi : g i = 2 := by simp [g, Function.update_of_ne hji.symm]
    have gj : g j = 0 := by simp [g]
    have gk : ∀ k, k ≠ i → k ≠ j → g k = f k := fun k a b => by
      simp [g, Function.update_of_ne a, Function.update_of_ne b]
    have hg : g ∈ Gen A := by
      refine ih _ ?_ g rfl fun h => ?_
      · rw [← hm]
        refine Finset.card_lt_card (Finset.ssubset_iff_subset_ne.2 ⟨fun k hk => ?_, fun h => ?_⟩)
        · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
          by_cases a : k = i
          · subst a; exact hi
          by_cases b : k = j
          · subst b; exact hj
          rwa [gk k a b] at hk
        · have : j ∈ Finset.univ.filter fun k => f k ≠ 0 := by simp [hj]
          rw [← h] at this; simp [gj] at this
      · rw [h] at gi; exact absurd (show (0 : Fin 4) = 2 from gi) (by decide)
    have l1 := gen_link hA ht h2 hg hji.symm gi gj
    have l2 := gen_letter hA h1 l1 i (by rw [Function.update_of_ne hji.symm]; simp) hi
    have l3 := gen_letter hA h1 l2 j (by rw [Function.update_of_ne hji]; simp) hj
    convert l3 using 1
    funext k
    by_cases b : k = j
    · subst b; simp
    by_cases a : k = i
    · subst a; rw [Function.update_of_ne b]; simp
    · rw [Function.update_of_ne b, Function.update_of_ne a, Function.update_of_ne b, Function.update_of_ne a, gk k a b]
  exact fun f hf => main _ f rfl hf

end OIBridge.Cells
