import OIBridge.CellsBits

/-! # The states of a row are the density matrices

`states_eq` is the identification for rows of any length, and `six_principles` the statement from
the principles alone. -/

namespace OIBridge.Cells
open Matrix Complex
open scoped ComplexOrder
variable {N : ℕ}

theorem trace_pr_mul (ψ : Ix N → ℂ) (M : Mt N) : (pr ψ * M).trace = star ψ ⬝ᵥ (M *ᵥ ψ) := by
  rw [pr, trace_mul_comm, mul_vecMulVec, trace_vecMulVec, dotProduct_comm]

theorem herm_real {M : Mt N} (hM : Mᴴ = M) (ψ : Ix N → ℂ) :
    (((pr ψ * M).trace.re : ℝ) : ℂ) = (pr ψ * M).trace := by
  refine Complex.conj_eq_iff_re.1 ?_
  have h := Matrix.trace_conjTranspose (pr ψ * M)
  rw [conjTranspose_mul, hM, pr_star, trace_mul_comm] at h
  exact h.symm

/-- A Hermitian matrix with nonnegative numbers on all pure states is positive. -/
theorem psd_of {M : Mt N} (hM : Mᴴ = M) (h : ∀ ψ ∈ unitv N, 0 ≤ (pr ψ * M).trace.re) : M.PosSemidef := by
  refine .of_dotProduct_mulVec_nonneg hM fun v => ?_
  rw [← trace_pr_mul, ← herm_real hM, Complex.zero_le_real]
  by_cases hv : v = 0
  · subst hv; simp [pr]
  -- scale to a unit vector
  set s : ℝ := ∑ b, ‖v b‖ ^ 2 with hs
  have h1 : star v ⬝ᵥ v = (s : ℂ) := by
    simp only [dotProduct, Pi.star_apply, hs]
    push_cast
    exact Finset.sum_congr rfl fun b _ => by rw [mul_comm]; exact Complex.mul_conj' _
  have hs0 : 0 < s := by
    obtain ⟨b, hb⟩ := Function.ne_iff.1 hv
    exact Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨b, Finset.mem_univ b, pow_pos (norm_pos_iff.2 hb) 2⟩
  have hq : (Real.sqrt s : ℂ) * Real.sqrt s = s := by rw [← ofReal_mul, Real.mul_self_sqrt hs0.le]
  have hq0 : (Real.sqrt s : ℂ) ≠ 0 := ofReal_ne_zero.2 (Real.sqrt_pos.2 hs0).ne'
  have e : pr v = (s : ℂ) • pr ((Real.sqrt s : ℂ)⁻¹ • v) := by
    simp only [pr, star_smul, smul_vecMulVec, vecMulVec_smul, smul_smul, RCLike.star_def, map_inv₀, conj_ofReal]
    rw [← hq]; field_simp; simp
  have hu : (Real.sqrt s : ℂ)⁻¹ • v ∈ unitv N := by
    change star _ ⬝ᵥ _ = _
    simp only [star_smul, smul_dotProduct, dotProduct_smul, h1, smul_eq_mul, RCLike.star_def, map_inv₀, conj_ofReal]
    rw [← hq]; field_simp
  rw [e, Matrix.smul_mul, trace_smul, smul_eq_mul, Complex.re_ofReal_mul]
  exact mul_nonneg hs0.le (h _ hu)

/-- A convex set with all pure states contains all density matrices. -/
theorem density_mem {S : Set (Mt N)} (hS : Convex ℝ S) (h : ∀ ψ ∈ unitv N, pr ψ ∈ S) {D : Mt N}
    (hD : D.PosSemidef) (h1 : D.trace = 1) : D ∈ S := by
  let hH := hD.1
  let U : Mt N := hH.eigenvectorUnitary
  have hU : Uᴴ * U = 1 := Unitary.coe_star_mul_self hH.eigenvectorUnitary
  have e : D = ∑ i, hH.eigenvalues i • pr (U *ᵥ Pi.single i 1) := by
    conv_lhs => rw [hH.spectral_theorem, Unitary.conjStarAlgAut_apply]
    have : (diagonal (RCLike.ofReal ∘ hH.eigenvalues) : Mt N) = ∑ i, hH.eigenvalues i • pr (Pi.single i 1) := by
      ext a b
      simp only [Matrix.sum_apply, Matrix.smul_apply, pr, vecMulVec_apply, Pi.star_apply, diagonal_apply, Function.comp]
      by_cases hab : a = b
      · subst hab
        rw [Finset.sum_eq_single a] <;> simp +contextual [eq_comm]
      · rw [if_neg hab, Finset.sum_eq_zero]
        intro i _
        by_cases ha : a = i
        · subst ha; simp [Ne.symm hab]
        · simp [Pi.single_apply, ha]
    rw [this]
    change U * _ * Uᴴ = _
    simp only [Finset.mul_sum, Finset.sum_mul, Matrix.mul_smul, Matrix.smul_mul, pr_conj]
  rw [e]
  refine hS.sum_mem (fun i _ => hD.eigenvalues_nonneg i) ?_ fun i _ => h _ (unitv_conj hU ?_)
  · have := hH.trace_eq_sum_eigenvalues
    rw [h1] at this
    have h2 : ((1 : ℝ) : ℂ) = ((∑ i, hH.eigenvalues i : ℝ) : ℂ) := by push_cast; exact this
    exact (Complex.ofReal_injective h2).symm
  · change star (Pi.single i 1 : Ix N → ℂ) ⬝ᵥ Pi.single i 1 = 1; simp

theorem ten_sum (c : Fin N → Fin 4 → ℂ) :
    (ten fun i => ∑ k, c i k • sg k) = ∑ f : Fin N → Fin 4, (∏ i, c i (f i)) • Pw f := by
  ext a b
  simp only [ten, Pw, Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, ← Finset.prod_mul_distrib]
  exact Fintype.prod_sum fun i k => c i k * sg k (a i) (b i)

theorem ten_single (a : Ix N) : (ten fun i => Matrix.single (a i) (a i) 1) = pr (Pi.single a 1) := by
  ext b c
  simp only [ten, pr, vecMulVec_apply, Pi.star_apply, Matrix.single_apply, Pi.single_apply]
  by_cases h : b = a ∧ c = a
  · obtain ⟨rfl, rfl⟩ := h; simp
  · have : ∃ i, ¬(a i = b i ∧ a i = c i) := by
      by_contra h'; push Not at h'
      exact h ⟨funext fun i => (h' i).1.symm, funext fun i => (h' i).2.symm⟩
    obtain ⟨i, hi⟩ := this
    rw [Finset.prod_eq_zero (Finset.mem_univ i) (if_neg hi)]
    rcases not_and_or.1 h with h | h <;> simp [h]

namespace World
open Module
variable {W : World}
namespace Setting
variable (S : W.Setting)

/-- the matrix of a reading of one cell -/
noncomputable def eff (r : W.Read W.cell) : Matrix (Fin 2) (Fin 2) ℂ := ∑ k, (W.val r (S.bs k) : ℂ) • sg k

theorem val_co (r : W.Read W.cell) : W.val r = ∑ k, W.val r (S.bs k) • S.co k := LinearMap.ext fun v => by
  conv_lhs => rw [S.eta v]
  simp [map_sum, LinearMap.sum_apply, mul_comm]

/-- **The probabilities are those of the trace rule.** -/
theorem born (n) (r : Fin (n + 1) → W.Read W.cell) (x) :
    (W.val (W.jr n r) x : ℂ) = (S.R n x * ten fun i => S.eff (r i)).trace := by
  rw [← S.F_val]
  have e : (fun i => W.val (r i)) = fun i => ∑ k, W.val (r i) (S.bs k) • S.co k := funext fun i => S.val_co (r i)
  rw [e, MultilinearMap.map_sum]
  simp only [MultilinearMap.map_smul_univ, eff]
  rw [ten_sum, Matrix.mul_sum, trace_sum, LinearMap.sum_apply]
  push_cast
  refine Finset.sum_congr rfl fun f _ => ?_
  rw [Matrix.mul_smul, trace_smul, trace_mul_comm, S.R_trace, LinearMap.smul_apply]
  simp [T]

/-- the sharp states of the third direction -/
noncomputable def zs (a : Fin 2) : W.V := S.bs 0 + (0 : ℝ) • S.bs 1 + (0 : ℝ) • S.bs 2 + (if a = 0 then 1 else -1 : ℝ) • S.bs 3

theorem zs_sharp (a) : W.Sharp (S.zs a) := S.sharp3 (by fin_cases a <;> norm_num)

/-- The question of a sharp state has the numbers of that state. -/
theorem val_sharp {a : W.V} (ha : W.Sharp a) (k) : W.val (S.Q.X.e a) (S.bs k) = S.co k a / 2 := by
  have hu : W.u _ a = 1 := W.Ω_unit ha.1
  rw [S.C.val_e (S.Q.G ha) ha S.Q.unlinked]
  refine Fin.cases ?_ (fun i => ?_) k
  · simp [bs, co, S.Q.X.u_c, hu]
  · simp [bs, co, EuclideanSpace.inner_single_left]

theorem eff_sharp {a : W.V} (ha : W.Sharp a) : S.eff (S.Q.X.e a) = ∑ k, ((S.co k a / 2 : ℝ) : ℂ) • sg k := by
  simp only [eff, S.val_sharp ha]

theorem eff_zs (a) : S.eff (S.Q.X.e (S.zs a)) = Matrix.single a a 1 := by
  rw [S.eff_sharp (S.zs_sharp a)]
  simp only [zs, map_add, map_smul, S.co_bs, Fin.sum_univ_four]
  fin_cases a <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [sg] <;> norm_num

/-- a row of independent cells -/
noncomputable def rowst : ∀ n, (Fin (n + 1) → W.V) → W.E (W.chain n)
  | 0, v => v 0
  | n + 1, v => W.prod (v 0) (rowst n fun i => v i.succ)

omit S in
theorem rowst_mem : ∀ n (v : Fin (n + 1) → W.V), (∀ i, v i ∈ W.K) → rowst n v ∈ W.Ω (W.chain n)
  | 0, _, h => h 0
  | n + 1, _, h => W.prod_mem (h 0) (rowst_mem n _ fun i => h i.succ)

theorem F_rowst : ∀ n (φ : Fin (n + 1) → Dual ℝ W.V) (v : Fin (n + 1) → W.V),
    S.F n φ (rowst n v) = ∏ i, φ i (v i)
  | 0, φ, v => (S.F_zero φ (v 0)).trans (by simp)
  | n + 1, φ, v => by
    rw [Fin.prod_univ_succ, ← F_rowst n (fun i => φ i.succ) fun i => v i.succ]
    refine (S.F_succ n φ _).trans ?_
    have : S.cL (φ 0) (rowst (n + 1) v) = φ 0 (v 0) • rowst n fun i => v i.succ := S.cL_prod _ _ _
    rw [this, map_smul, smul_eq_mul]

/-- the basis states are states of the row -/
theorem basis_state (n) (a : Ix (n + 1)) : pr (Pi.single a 1) = S.R n (rowst n fun i => S.zs (a i)) := by
  refine S.R_eq n _ _ fun f => ?_
  rw [← ten_single, Pw, ten_mul, ten_trace, T, S.F_rowst]
  push_cast
  refine Finset.prod_congr rfl fun i _ => ?_
  generalize f i = k; generalize a i = b
  rw [trace_mul_single]
  simp only [zs, map_add, map_smul, S.co_bs]
  fin_cases k <;> fin_cases b <;> simp [sg]

theorem basis_question (n) (a : Ix (n + 1)) {x} (hx : x ∈ W.Ω (W.chain n)) :
    0 ≤ (pr (Pi.single a 1) * S.R n x).trace.re := by
  have h := S.born n (fun i => S.Q.X.e (S.zs (a i))) x
  simp only [S.eff_zs, ten_single] at h
  rw [trace_mul_comm, ← h, Complex.ofReal_re]
  exact W.val_nonneg _ hx

/-- every pure state belongs to the row -/
theorem pure_state (n) {ψ : Ix (n + 3) → ℂ} (hψ : ψ ∈ unitv (n + 3)) : pr ψ ∈ S.R (n + 2) '' W.Ω (W.chain (n + 2)) := by
  refine reach ?_ (fun f hf θ D => ?_) (fun a => ?_) hψ
  · exact ((W.Ω_compact _).image (S.R (n + 2)).continuous_of_finiteDimensional).isClosed
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨-, Φ, h1, h2⟩ := S.al_all n f hf θ
    exact ⟨Φ x, (h1 x).2 hx, h2 x⟩
  · exact ⟨_, rowst_mem _ _ fun i => (S.zs_sharp _).1, (S.basis_state _ a).symm⟩

/-- every pure state is a question whose probability is never negative -/
theorem pure_question (n) {ψ : Ix (n + 3) → ℂ} (hψ : ψ ∈ unitv (n + 3)) {x} (hx : x ∈ W.Ω (W.chain (n + 2))) :
    0 ≤ (pr ψ * S.R (n + 2) x).trace.re := by
  let A : Set (Mt (n + 3)) := {D | ∀ x ∈ W.Ω (W.chain (n + 2)), 0 ≤ (D * S.R (n + 2) x).trace.re}
  suffices h : pr ψ ∈ A from h x hx
  refine reach (S := A) ?_ (fun f hf θ D hD x hx => ?_) (fun a x hx => S.basis_question (n + 2) a hx) hψ
  · have : A = ⋂ x ∈ W.Ω (W.chain (n + 2)), {D | 0 ≤ (D * S.R (n + 2) x).trace.re} := by ext; simp [A]
    rw [this]
    exact isClosed_biInter fun x _ => isClosed_le continuous_const
      (Complex.continuous_re.comp (continuous_id.matrix_mul continuous_const).matrix_trace)
  · obtain ⟨-, Φ, h1, h2⟩ := (S.al_closed (n + 2)).star (S.al_all n f hf θ)
    have := hD (Φ x) ((h1 x).2 hx)
    rw [h2, conjTranspose_conjTranspose] at this
    have e : (D * ((ex θ (Pw f))ᴴ * S.R (n + 2) x * ex θ (Pw f))).trace =
        (ex θ (Pw f) * D * (ex θ (Pw f))ᴴ * S.R (n + 2) x).trace := by
      rw [← mul_assoc, trace_mul_comm]; simp only [mul_assoc]
    rwa [e] at this

/-! ## From a longer row to a shorter one -/

omit S in
theorem sum_cons {N : ℕ} {M : Type*} [AddCommMonoid M] (F : Ix (N + 1) → M) :
    ∑ a, F a = ∑ b : Fin 2, ∑ c : Ix N, F (Fin.cons b c) := by
  rw [← (Fin.consEquiv fun _ : Fin (N + 1) => Fin 2).sum_comp, Fintype.sum_prod_type]; rfl

omit S in
/-- the first system left out -/
theorem Pw_cons_zero {N : ℕ} (g : Fin N → Fin 4) (a b : Fin 2) (c d : Ix N) :
    Pw (Fin.cons 0 g : Fin (N + 1) → Fin 4) (Fin.cons a c) (Fin.cons b d) = if a = b then Pw g c d else 0 := by
  have : sg 0 = 1 := rfl
  simp [Pw, ten, Fin.prod_univ_succ, this, Matrix.one_apply]

omit S in
theorem trace_marg {N : ℕ} (f : Fin N → Fin 4) (M : Mt (N + 1)) :
    (Pw f * ∑ a : Fin 2, M.submatrix (Fin.cons a) (Fin.cons a)).trace =
      (Pw (Fin.cons 0 f : Fin (N + 1) → Fin 4) * M).trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.sum_apply, Matrix.submatrix_apply]
  simp only [sum_cons, Pw_cons_zero, ite_mul, zero_mul, Finset.mul_sum]
  have e : ∀ (a : Fin 2) (c : Ix N), (∑ b : Fin 2, ∑ d : Ix N,
      if a = b then Pw f c d * M (Fin.cons b d) (Fin.cons a c) else 0) =
      ∑ d, Pw f c d * M (Fin.cons a d) (Fin.cons a c) := fun a c => by
    rw [Finset.sum_eq_single a] <;> simp +contextual [eq_comm]
  simp only [e]
  rw [Finset.sum_comm (s := (Finset.univ : Finset (Fin 2)))]
  exact Finset.sum_congr rfl fun c _ => Finset.sum_comm

omit S in
/-- a density matrix is the marginal of a longer one -/
theorem exists_longer {N : ℕ} {D : Mt N} (h1 : D.PosSemidef) (h2 : D.trace = 1) :
    ∃ M : Mt (N + 1), M.PosSemidef ∧ M.trace = 1 ∧ ∑ a : Fin 2, M.submatrix (Fin.cons a) (Fin.cons a) = D := by
  let B : Matrix (Ix (N + 1)) (Ix N) ℂ := fun a c => if a 0 = 0 ∧ Fin.tail a = c then 1 else 0
  have hB1 : ∀ (a : Fin 2) (c d : Ix N), B (Fin.cons a c) d = if a = 0 ∧ c = d then 1 else 0 := fun a c d => by
    simp [B]
  have hB : ∀ (a b : Fin 2) (c d : Ix N), (B * D * Bᴴ) (Fin.cons a c) (Fin.cons b d) =
      if a = 0 ∧ b = 0 then D c d else 0 := by
    intro a b c d
    simp only [Matrix.mul_apply, conjTranspose_apply, hB1]
    by_cases ha : a = 0 <;> by_cases hb : b = 0 <;> simp [ha, hb]
  refine ⟨B * D * Bᴴ, h1.mul_mul_conjTranspose_same B, ?_, ?_⟩
  · rw [← h2]; simp only [Matrix.trace, Matrix.diag]
    rw [sum_cons]; simp [hB]
  · rw [Fin.sum_univ_two]; ext c d; simp [hB]

omit S in
theorem u_marg {n} (x : W.E (W.comp W.cell (W.chain n))) : W.u _ (W.condL (W.one _) x) = W.u _ x := by
  have hs : x ∈ Submodule.span ℝ (W.Ω (W.comp W.cell (W.chain n))) := by rw [W.Ω_span]; trivial
  induction hs using Submodule.span_induction with
  | mem x hx => rw [W.Ω_unit (W.condL_one_mem hx), W.Ω_unit hx]
  | zero => simp
  | add x y _ _ h1 h2 => rw [map_add, map_add, map_add, h1, h2]
  | smul c x _ h1 => rw [map_smul, map_smul, map_smul, h1]

theorem T_marg (n) (f : Fin (n + 1) → Fin 4) (y : W.E (W.comp W.cell (W.chain n))) :
    S.T (n + 1) (Fin.cons 0 f) y = S.T n f (W.condL (W.one _) y) := by
  have h0 : S.co 0 = W.val (W.one _) := (W.val_one _).symm
  rw [T_cons, h0]
  refine (S.F_succ n _ y).trans ?_
  exact congrArg (S.T n f) (S.cL_val (W.one _) y)

theorem T_zero : ∀ n (x : W.E (W.chain n)), S.T n 0 x = W.u _ x
  | 0, _ => rfl
  | n + 1, x => by
    have e : (0 : Fin (n + 2) → Fin 4) = Fin.cons 0 0 := by
      funext i; refine Fin.cases rfl (fun i => ?_) i; simp
    rw [e]
    exact (S.T_marg n 0 x).trans ((T_zero n _).trans (u_marg x))

theorem R_marg (n) (y : W.E (W.chain (n + 1))) :
    S.R n (W.condL (W.one _) y) = ∑ a : Fin 2, (S.R (n + 1) y).submatrix (Fin.cons a) (Fin.cons a) :=
  (S.R_eq n _ _ fun f => (trace_marg f _).trans
    ((S.R_trace (n + 1) y _).trans (congrArg (fun r : ℝ => (r : ℂ)) (S.T_marg n f y)))).symm

/-- the identification for one length -/
def Exactly (n : ℕ) : Prop := S.R n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}

theorem R_one (n) {x} (hx : x ∈ W.Ω (W.chain n)) : (S.R n x).trace = 1 := by
  have h := S.R_trace n x 0
  rw [show (Pw (0 : Fin (n + 1) → Fin 4)) = 1 from Pw_zero, one_mul] at h
  rw [h, S.T_zero, W.Ω_unit hx]; simp

theorem exactly_long (n) : S.Exactly (n + 2) := by
  apply Set.eq_of_subset_of_subset
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨psd_of (S.R_star _ x) fun ψ hψ => S.pure_question n hψ hx, S.R_one _ hx⟩
  · rintro D ⟨h1, h2⟩
    exact density_mem ((W.Ω_convex _).linear_image (S.R (n + 2))) (fun ψ hψ => S.pure_state n hψ) h1 h2

theorem exactly_down (n) (h : S.Exactly (n + 1)) : S.Exactly n := by
  apply Set.eq_of_subset_of_subset
  · rintro _ ⟨x, hx, rfl⟩
    refine ⟨?_, S.R_one _ hx⟩
    have hy : W.prod (S.zs 0) x ∈ W.Ω (W.chain (n + 1)) := W.prod_mem (S.zs_sharp 0).1 hx
    have hp : (S.R (n + 1) (W.prod (S.zs 0) x)).PosSemidef := (h.subset ⟨_, hy, rfl⟩).1
    have e : W.condL (W.one W.cell) (W.prod (S.zs 0) x) = x := by
      rw [W.condL_prod, W.val_one, W.Ω_unit (S.zs_sharp 0).1, one_smul]
    have h2 := S.R_marg n (W.prod (S.zs 0) x)
    rw [e, Fin.sum_univ_two] at h2
    rw [h2]
    exact (hp.submatrix _).add (hp.submatrix _)
  · rintro D ⟨h1, h2⟩
    obtain ⟨M, m1, m2, m3⟩ := exists_longer h1 h2
    obtain ⟨y, hy, e⟩ := h.superset ⟨m1, m2⟩
    exact ⟨W.condL (W.one _) y, W.condL_one_mem hy, by rw [S.R_marg, e, m3]⟩

theorem exactly (n) : S.Exactly n := S.exactly_down n (S.exactly_down _ (S.exactly_long n))

/-- the matrix of a reading lies between `0` and `1` -/
theorem eff_psd (r : W.Read W.cell) : (S.eff r).PosSemidef := by
  have hs : (ten fun _ : Fin 1 => S.eff r)ᴴ = ten fun _ : Fin 1 => S.eff r := by
    rw [ten_star]; congr 1; funext _; simp [eff, conjTranspose_sum, conjTranspose_smul, sg_star]
  have h : (ten fun _ : Fin 1 => S.eff r).PosSemidef := by
    refine psd_of hs fun ψ hψ => ?_
    have h1 : pr ψ ∈ S.R 0 '' W.Ω (W.chain 0) := by
      rw [S.exactly 0]
      refine ⟨?_, pr_trace hψ⟩
      rw [← pr_sq hψ]; nth_rewrite 1 [← pr_star ψ]; exact Matrix.posSemidef_conjTranspose_mul_self _
    obtain ⟨x, hx, e⟩ := h1
    rw [← e, ← S.born 0 (fun _ => r) x, Complex.ofReal_re]
    exact W.val_nonneg _ hx
  convert h.submatrix (fun (a : Fin 2) (_ : Fin 1) => a) using 1
  ext a b; simp [ten]

theorem eff_compl (r : W.Read W.cell) : S.eff (W.compl r) = 1 - S.eff r := by
  have h : ∀ k, W.u _ (S.bs k) = if k = 0 then 1 else 0 := fun k => by
    rw [show W.u W.cell = S.co 0 from rfl, S.co_bs]; simp [eq_comm]
  have h1 : sg 0 = 1 := rfl
  simp [eff, W.val_compl, h, sub_smul, Finset.sum_sub_distrib, h1]

/-- the question of a sharp state has the matrix of that state -/
theorem eff_question {a : W.V} (ha : W.Sharp a) : (ten fun _ : Fin 1 => S.eff (S.Q.X.e a)) = S.R 0 a := by
  refine S.R_eq 0 _ _ fun f => ?_
  rw [Pw, ten_mul, ten_trace, Fin.prod_univ_one, S.eff_sharp ha, Matrix.mul_sum, trace_sum]
  have e : S.T 0 f a = S.co (f 0) a := rfl
  rw [e]; generalize f 0 = k
  simp only [Matrix.mul_smul, trace_smul, sg_mul, sg_trace, xo_eq_zero, smul_ite, smul_zero, Finset.sum_ite_eq,
    Finset.mem_univ, if_true, (xo_self _).2]
  simp

end Setting

/-- **The six principles give `n` quantum bits.** For every world with the six principles there are
a matrix for each state of a row of `n + 1` cells and a matrix for each reading of a cell such that:
different states have different matrices; the matrices of the states are exactly the density
matrices of `n + 1` quantum bits; readings of the cells have the probabilities of the trace rule;
the matrix of a reading lies between `0` and `1`; and the question of a sharp state has the matrix
of that state. -/
theorem six_principles (Q : W.Principles) (Z : W.Regroup) :
    ∃ (ρ : ∀ n, W.E (W.chain n) →ₗ[ℝ] Mt (n + 1)) (eff : W.Read W.cell → Matrix (Fin 2) (Fin 2) ℂ),
      (∀ n, Function.Injective (ρ n)) ∧
      (∀ n, ρ n '' W.Ω (W.chain n) = {D | D.PosSemidef ∧ D.trace = 1}) ∧
      (∀ n (r : Fin (n + 1) → W.Read W.cell) (x : W.E (W.chain n)),
        (W.val (W.jr n r) x : ℂ) = (ρ n x * ten fun i => eff (r i)).trace) ∧
      (∀ r, (eff r).PosSemidef ∧ (1 - eff r).PosSemidef) ∧
      ∀ a, W.Sharp a → (ten fun _ : Fin 1 => eff (Q.X.e a)) = ρ 0 a := by
  obtain ⟨C⟩ := exists_coord Q.X (fun ha => Q.G ha) Q.unlinked
  rw [dim_eq_three Q] at C
  let S : W.Setting := ⟨Q, Z, C⟩
  exact ⟨S.R, S.eff, S.R_inj, S.exactly, fun n r x => S.born n r x,
    fun r => ⟨S.eff_psd r, by rw [← S.eff_compl]; exact S.eff_psd _⟩, fun a ha => S.eff_question ha⟩

end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.six_principles
