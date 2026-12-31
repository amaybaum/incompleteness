import Mathlib

/-! Second reading of Lemma Q and Theorem X. One cell: body `K` in directions `E`, centre 0.
A state `x` is carried as `(1,x)`. Pairs live in `W`, hidden pair numbers allowed. -/
namespace D2
set_option linter.unusedSectionVars false
open Module TensorProduct
open scoped InnerProductSpace
variable {E W : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup W] [NormedSpace ℝ W] [FiniteDimensional ℝ W]

/-- total chance 1 in front -/
def j (x : E) : ℝ × E := (1, x)

omit [FiniteDimensional ℝ E] in
theorem j_mix (a : ℝ) (x y : E) : j (a • x + (1 - a) • y) = a • j x + (1 - a) • j y := by
  simp [j]

/-- The frame, as named inputs. -/
structure Frame (K : Set E) (P : Set W) (β : (ℝ × E) →ₗ[ℝ] (ℝ × E) →ₗ[ℝ] W)
    (m₁ m₂ : W →ₗ[ℝ] ℝ × E) (G : Subgroup (E ≃ₗᵢ[ℝ] E)) (L : Subgroup (W ≃ₗ[ℝ] W)) : Prop where
  conv : Convex ℝ K
  comp : IsCompact K
  inner : (0 : E) ∈ interior K
  convP : Convex ℝ P
  /-- F1: products, faithful in both factors, with the right parts -/
  prod : ∀ x ∈ K, ∀ y ∈ K, β (j x) (j y) ∈ P
  inj : Function.Injective (TensorProduct.lift β)
  part₁ : ∀ u v, m₁ (β u v) = v.1 • u
  part₂ : ∀ u v, m₂ (β u v) = u.1 • v
  state₁ : ∀ ω ∈ P, ∃ x ∈ K, m₁ ω = j x
  state₂ : ∀ ω ∈ P, ∃ x ∈ K, m₂ ω = j x
  /-- condition (1), for either cell -/
  unl₁ : ∀ ω ∈ P, ∀ x ∈ frontier K, m₁ ω = j x → ∃ y ∈ K, ω = β (j x) (j y)
  unl₂ : ∀ ω ∈ P, ∀ y ∈ frontier K, m₂ ω = j y → ∃ x ∈ K, ω = β (j x) (j y)
  /-- `L`: undoable laws of a pair; `G`: undoable laws of a cell -/
  law : ∀ C ∈ L, ∀ ω ∈ P, C ω ∈ P
  cell : ∀ g ∈ G, ∀ x ∈ K, g x ∈ K
  left : ∀ g ∈ G, ∃ C ∈ L, ∀ x y, C (β (j x) (j y)) = β (j (g x)) (j y)
  right : ∀ g ∈ G, ∃ C ∈ L, ∀ x y, C (β (j x) (j y)) = β (j x) (j (g y))
  /-- F3: a contact that leaves a fresh sharp cell as it is acts on the other as a one-cell law -/
  fresh₁ : ∀ C ∈ L, ∀ b ∈ frontier K, (∀ y ∈ K, ∃ y' ∈ K, C (β (j b) (j y)) = β (j b) (j y')) →
    ∃ g ∈ G, ∀ y, C (β (j b) (j y)) = β (j b) (j (g y))
  fresh₂ : ∀ C ∈ L, ∀ b ∈ frontier K, (∀ x ∈ K, ∃ x' ∈ K, C (β (j x) (j b)) = β (j x') (j b)) →
    ∃ g ∈ G, ∀ x, C (β (j x) (j b)) = β (j (g x)) (j b)

variable {K : Set E} {P : Set W} {β : (ℝ × E) →ₗ[ℝ] (ℝ × E) →ₗ[ℝ] W}
    {m₁ m₂ : W →ₗ[ℝ] ℝ × E} {G : Subgroup (E ≃ₗᵢ[ℝ] E)} {L : Subgroup (W ≃ₗ[ℝ] W)}

/-- exchange of the two cells -/
theorem Frame.swap (F : Frame K P β m₁ m₂ G L) : Frame K P β.flip m₂ m₁ G L where
  conv := F.conv
  comp := F.comp
  inner := F.inner
  convP := F.convP
  prod x hx y hy := F.prod y hy x hx
  inj := by
    have : TensorProduct.lift β.flip
        = (TensorProduct.lift β) ∘ₗ (TensorProduct.comm ℝ (ℝ × E) (ℝ × E)).toLinearMap := by
      ext <;> simp
    rw [this]
    exact F.inj.comp (TensorProduct.comm ℝ _ _).injective
  part₁ u v := F.part₂ v u
  part₂ u v := F.part₁ v u
  state₁ := F.state₂
  state₂ := F.state₁
  unl₁ := F.unl₂
  unl₂ := F.unl₁
  law := F.law
  cell := F.cell
  left g hg := let ⟨C, hC, h⟩ := F.right g hg; ⟨C, hC, fun x y => h y x⟩
  right g hg := let ⟨C, hC, h⟩ := F.left g hg; ⟨C, hC, fun x y => h y x⟩
  fresh₁ := F.fresh₂
  fresh₂ := F.fresh₁

theorem Frame.subset (F : Frame K P β m₁ m₂ G L) {s : E} (hs : s ∈ frontier K) : s ∈ K :=
  F.comp.isClosed.frontier_subset hs

theorem Frame.ne_zero (F : Frame K P β m₁ m₂ G L) {s : E} (hs : s ∈ frontier K) : s ≠ 0 := by
  rintro rfl
  exact hs.2 F.inner

theorem j_inj {x y : E} (h : j x = j y) : x = y := congrArg Prod.snd h

theorem Frame.right_inj (F : Frame K P β m₁ m₂ G L) {x y y' : E}
    (h : β (j x) (j y) = β (j x) (j y')) : y = y' := by
  have := congrArg m₂ h
  simp only [F.part₂, j, one_smul] at this
  exact j_inj this

/-- **Boundary states are extreme.** -/
theorem Frame.ext (F : Frame K P β m₁ m₂ G L) {s x y : E} (hs : s ∈ frontier K)
    (hx : x ∈ K) (hy : y ∈ K) {a : ℝ} (h0 : 0 < a) (h1 : a < 1)
    (h : a • x + (1 - a) • y = s) : x = s := by
  have h0K : (0:E) ∈ K := interior_subset F.inner
  have hsK := F.subset hs
  set ω := a • β (j x) (j s) + (1 - a) • β (j y) (j 0) with hω
  have hP : ω ∈ P := F.convP (F.prod x hx s hsK) (F.prod y hy 0 h0K) h0.le (by linarith) (by ring)
  have hm : m₁ ω = j s := by
    rw [hω, map_add, map_smul, map_smul, F.part₁, F.part₁, ← h, j_mix]; simp [j]
  obtain ⟨z, _, hz⟩ := F.unl₁ ω hP s hs hm
  have hz2 : j z = a • j s + (1 - a) • j (0:E) := by
    have := congrArg m₂ hz
    rw [hω, map_add, map_smul, map_smul, F.part₂, F.part₂, F.part₂] at this
    simpa [j] using this.symm
  have key : β (j x - j y) (j s - j 0) = 0 := by
    have e : ω = β (a • j x + (1 - a) • j y) (a • j s + (1 - a) • j (0:E)) := by
      rw [hz, hz2, ← h, j_mix]
    have e2 : (a * (1 - a)) • β (j x - j y) (j s - j 0) = 0 := by
      have e3 := sub_eq_zero.mpr e
      rw [hω] at e3
      simp only [map_add, map_smul, map_sub, LinearMap.add_apply, LinearMap.smul_apply,
        LinearMap.sub_apply] at e3 ⊢
      rw [← e3]
      module
    exact (smul_eq_zero.mp e2).resolve_left (mul_pos h0 (by linarith)).ne'
  have t : (j x - j y) ⊗ₜ[ℝ] (j s - j (0:E)) = 0 := F.inj (by simpa using key)
  have t' : j x - j y = 0 ∨ j s - j (0:E) = 0 := by
    by_contra hn
    push Not at hn
    obtain ⟨φ, hφ⟩ : ∃ φ : Module.Dual ℝ (ℝ × E), φ (j x - j y) ≠ 0 := by
      by_contra hall
      push Not at hall
      exact hn.1 ((Module.forall_dual_apply_eq_zero_iff ℝ _).mp hall)
    have := congrArg ((TensorProduct.lid ℝ (ℝ × E)).toLinearMap ∘ₗ LinearMap.rTensor (ℝ × E) φ) t
    simp only [LinearMap.comp_apply, LinearMap.rTensor_tmul, LinearEquiv.coe_coe, TensorProduct.lid_tmul,
      map_zero] at this
    exact (smul_eq_zero.mp this).elim hφ hn.2
  rcases t' with h2 | h2
  · have : x = y := j_inj (sub_eq_zero.mp h2)
    subst this; rw [← h]; module
  · exact absurd (j_inj (sub_eq_zero.mp h2)) (F.ne_zero hs)

theorem Frame.nhds0 (F : Frame K P β m₁ m₂ G L) : K ∈ nhds (0:E) := mem_interior_iff_mem_nhds.mp F.inner

/-- on every ray there is one boundary state -/
theorem Frame.ray (F : Frame K P β m₁ m₂ G L) {e : E} (he : e ≠ 0) :
    ∃ r : ℝ, 0 < r ∧ r • e ∈ frontier K := by
  have hg : 0 < gauge K e :=
    (gauge_pos (absorbent_nhds_zero F.nhds0) (NormedSpace.isVonNBounded_iff ℝ |>.mpr F.comp.isBounded)).mpr he
  refine ⟨(gauge K e)⁻¹, inv_pos.mpr hg, ?_⟩
  rw [← gauge_eq_one_iff_mem_frontier F.conv F.nhds0, gauge_smul_of_nonneg (inv_pos.mpr hg).le]
  exact inv_mul_cancel₀ hg.ne'

theorem Frame.ray_unique (F : Frame K P β m₁ m₂ G L) {s t : E} (hs : s ∈ frontier K)
    (ht : t ∈ frontier K) {r : ℝ} (hr : 0 < r) (h : t = r • s) : t = s := by
  have h1 := (gauge_eq_one_iff_mem_frontier F.conv F.nhds0).mpr hs
  have h2 := (gauge_eq_one_iff_mem_frontier F.conv F.nhds0).mpr ht
  rw [h, gauge_smul_of_nonneg hr.le, h1] at h2
  have : r = 1 := by simpa using h2
  rw [h, this, one_smul]

/-- the other end of the line through the centre -/
theorem Frame.opp (F : Frame K P β m₁ m₂ G L) {s : E} (hs : s ∈ frontier K) :
    ∃ a : ℝ, 0 < a ∧ (-a) • s ∈ frontier K := by
  obtain ⟨r, h, h'⟩ := F.ray (neg_ne_zero.mpr (F.ne_zero hs))
  exact ⟨r, h, by simpa using h'⟩

theorem exists_dual {s t : E} (h : LinearIndependent ℝ ![s, t]) (a b : ℝ) :
    ∃ l : E →ₗ[ℝ] ℝ, l s = a ∧ l t = b := by
  obtain ⟨g, hg⟩ := (Fintype.linearCombination ℝ ![s, t]).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr h.fintypeLinearCombination_injective)
  refine ⟨(Fintype.linearCombination ℝ ![a, b]).comp g, ?_, ?_⟩
  · have := LinearMap.congr_fun hg (Pi.single 0 1)
    simp [Fintype.linearCombination_apply] at this
    simp [this, Fintype.linearCombination_apply]
  · have := LinearMap.congr_fun hg (Pi.single 1 1)
    simp [Fintype.linearCombination_apply] at this
    simp [this, Fintype.linearCombination_apply]

/-- **Two lines through the centre.** If a linear map attaches a partner to each of the four ends,
the partners of `s` and `t` agree. -/
theorem Frame.lines (F : Frame K P β m₁ m₂ G L) (Φ : (ℝ × E) →ₗ[ℝ] W) (B : E ≃ₗᵢ[ℝ] E) (ρ : E → E)
    {s t : E} {a c : ℝ} (ha : 0 < a) (hc : 0 < c) (hi : LinearIndependent ℝ ![s, t])
    (h : ∀ z ∈ ({s, (-a) • s, t, (-c) • t} : Set E), Φ (j z) = β (j (B z)) (j (ρ z))) :
    ρ s = ρ t := by
  have hi' : LinearIndependent ℝ ![B s, B t] := by
    rw [LinearIndependent.pair_iff] at hi ⊢
    intro p q h
    exact hi p q (B.injective (by simpa using h))
  obtain ⟨l, hl1, hl2⟩ := exists_dual hi' a⁻¹ c⁻¹
  let φ : (ℝ × E) →ₗ[ℝ] ℝ := LinearMap.fst ℝ ℝ E + l.comp (LinearMap.snd ℝ ℝ E)
  have hφ : ∀ x, φ (j x) = 1 + l x := fun x => by simp [φ, j]
  let S : (ℝ × E) ⊗[ℝ] (ℝ × E) →ₗ[ℝ] (ℝ × E) :=
    (TensorProduct.lid ℝ (ℝ × E)).toLinearMap ∘ₗ LinearMap.rTensor (ℝ × E) φ
  have hS : ∀ u v, S (u ⊗ₜ v) = φ u • v := fun u v => by simp [S]
  have e0 : ∀ (z : E) (d : ℝ), 0 < d → (d / (1 + d)) • j z + (1 / (1 + d)) • j ((-d) • z) = j (0:E) := by
    intro z d hd
    have : (1:ℝ) + d ≠ 0 := by positivity
    simp only [j, Prod.smul_mk, Prod.mk_add_mk, smul_smul, ← add_smul]
    congr 1
    · simp; field_simp; ring
    · have : d / (1 + d) + 1 / (1 + d) * -d = 0 := by ring
      rw [this, zero_smul]
  have rel : (a / (1 + a)) • (j (B s) ⊗ₜ[ℝ] j (ρ s)) + (1 / (1 + a)) • (j (B ((-a) • s)) ⊗ₜ[ℝ] j (ρ ((-a) • s)))
      = (c / (1 + c)) • (j (B t) ⊗ₜ[ℝ] j (ρ t)) + (1 / (1 + c)) • (j (B ((-c) • t)) ⊗ₜ[ℝ] j (ρ ((-c) • t))) := by
    apply F.inj
    rw [map_add, map_add, map_smul (TensorProduct.lift β), map_smul (TensorProduct.lift β),
      map_smul (TensorProduct.lift β), map_smul (TensorProduct.lift β)]
    simp only [TensorProduct.lift.tmul]
    rw [← h s (by simp), ← h ((-a) • s) (by simp), ← h t (by simp), ← h ((-c) • t) (by simp),
      ← map_smul, ← map_smul, ← map_add, e0 s a ha, ← map_smul, ← map_smul, ← map_add, e0 t c hc]
  have r2 := congrArg S rel
  simp only [map_add, map_smul, hS, hφ, hl1, hl2, smul_eq_mul] at r2
  have z1 : 1 + -a * a⁻¹ = 0 := by field_simp; ring
  have z2 : 1 + -c * c⁻¹ = 0 := by field_simp; ring
  rw [z1, z2, smul_smul, smul_smul (c / (1 + c))] at r2
  have q1 : a / (1 + a) * (1 + a⁻¹) = 1 := by field_simp; ring
  have q2 : c / (1 + c) * (1 + c⁻¹) = 1 := by field_simp; ring
  rw [q1, q2] at r2
  simp only [one_smul, zero_smul, smul_zero, add_zero] at r2
  exact j_inj r2

/-- a mixture of two different boundary states is inner: any state is part of it -/
theorem Frame.mid (F : Frame K P β m₁ m₂ G L) {b b' : E} (hb : b ∈ frontier K) (hb' : b' ∈ frontier K)
    (hne : b ≠ b') (x : E) :
    ∃ a : ℝ, 0 < a ∧ a < 1 ∧ ∃ y ∈ K, a • x + (1 - a) • y = (1/2:ℝ) • b + (1 - 1/2:ℝ) • b' := by
  set c := (1/2:ℝ) • b + (1 - 1/2:ℝ) • b' with hc
  have hcK : c ∈ K := F.conv (F.subset hb) (F.subset hb') (by norm_num) (by norm_num) (by norm_num)
  have hci : c ∈ interior K := by
    by_contra hn
    have hcf : c ∈ frontier K := ⟨subset_closure hcK, hn⟩
    have h1 := F.ext hcf (F.subset hb) (F.subset hb') (by norm_num) (by norm_num) hc.symm
    apply hne
    have : (1/2:ℝ) • (b - b') = 0 := by
      have : b - c = 0 := sub_eq_zero.mpr h1
      rw [← this, hc]; module
    exact sub_eq_zero.mp ((smul_eq_zero.mp this).resolve_left (by norm_num))
  have hcont : Filter.Tendsto (fun e : ℝ => c + e • (c - x)) (nhds 0) (nhds c) := by
    have : Continuous (fun e : ℝ => c + e • (c - x)) := by fun_prop
    simpa using this.tendsto 0
  have hev := hcont.eventually (mem_interior_iff_mem_nhds.mp hci)
  obtain ⟨d, hd, hball⟩ := Metric.eventually_nhds_iff.mp hev
  have hK : c + (d/2) • (c - x) ∈ K := hball (by simp [abs_of_pos hd]; linarith)
  refine ⟨(d/2)/(1 + d/2), by positivity, by rw [div_lt_one (by positivity)]; linarith, _, hK, ?_⟩
  have h2 : (1 + d/2) ≠ 0 := by positivity
  have h3 : 1 - (d/2)/(1 + d/2) = 1/(1 + d/2) := by field_simp; ring
  rw [h3]
  have h4 : c = ((d/2)/(1 + d/2) + 1/(1+d/2)) • c := by
    rw [← add_div, add_comm, div_self h2, one_smul]
  conv_rhs => rw [h4]
  match_scalars <;> field_simp <;> ring

/-- A recorder state quiet beside two sharp cell states is quiet beside every cell state,
and the cell is changed by a one-cell law. -/
theorem Frame.quiet (F : Frame K P β m₁ m₂ G L) {C : W ≃ₗ[ℝ] W} (hC : C ∈ L) {b b' s s' : E}
    (hb : b ∈ frontier K) (hb' : b' ∈ frontier K) (hne : b ≠ b') (hs : s ∈ frontier K)
    (hs' : s' = s)
    (h : C (β (j b) (j s)) = β (j b) (j s')) (h' : C (β (j b') (j s)) = β (j b') (j s')) :
    ∃ B ∈ G, ∀ x, C (β (j x) (j s)) = β (j (B x)) (j s) := by
  subst hs'
  apply F.fresh₂ C hC s' hs
  intro x hx
  obtain ⟨a, h0, h1, y, hy, hxy⟩ := F.mid hb hb' hne x
  obtain ⟨u, hu, hu'⟩ := F.state₂ _ (F.law C hC _ (F.prod x hx s' (F.subset hs)))
  obtain ⟨v, hv, hv'⟩ := F.state₂ _ (F.law C hC _ (F.prod y hy s' (F.subset hs)))
  have e : a • C (β (j x) (j s')) + (1 - a) • C (β (j y) (j s'))
      = β (j ((1/2:ℝ) • b + (1 - 1/2:ℝ) • b')) (j s') := by
    have l : ∀ (d : ℝ) (p q : E), C (β (j (d • p + (1 - d) • q)) (j s'))
        = d • C (β (j p) (j s')) + (1 - d) • C (β (j q) (j s')) := by
      intro d p q; rw [j_mix]; simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]
    rw [← l, hxy, l, h, h', j_mix]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply]
  have e2 := congrArg m₂ e
  rw [map_add, map_smul, map_smul, hu', hv', ← j_mix, F.part₂] at e2
  have e3 : a • u + (1 - a) • v = s' := by simpa [j] using e2
  have := F.ext hs hu hv h0 h1 e3
  subst this
  exact F.unl₂ _ (F.law C hC _ (F.prod x hx u (F.subset hs))) u hs hu'

/-- `C` keeps the recorder beside `b` and turns it by `g` beside `b'`. -/
def Turns (β : (ℝ × E) →ₗ[ℝ] (ℝ × E) →ₗ[ℝ] W) (C : W ≃ₗ[ℝ] W) (b b' : E) (g : E ≃ₗᵢ[ℝ] E) : Prop :=
  (∀ y, C (β (j b) (j y)) = β (j b) (j y)) ∧ ∀ y, C (β (j b') (j y)) = β (j b') (j (g y))

omit [FiniteDimensional ℝ E] in
theorem indep_of {s t : E} (hs : s ≠ 0) (h : ∀ r : ℝ, t ≠ r • s) : LinearIndependent ℝ ![s, t] := by
  rw [LinearIndependent.pair_iff' hs]
  exact fun a => (h a).symm

/-- **Second half of Q.** If the start "centre" only turns the cell, the recorder isn't turned. -/
theorem Frame.centre (F : Frame K P β m₁ m₂ G L) {C : W ≃ₗ[ℝ] W} (hC : C ∈ L) {b b' : E}
    (hb : b ∈ frontier K) (hb' : b' ∈ frontier K) {g B : E ≃ₗᵢ[ℝ] E} (hB : B ∈ G)
    (ht : Turns β C b b' g) (h0 : ∀ x, C (β (j x) (j 0)) = β (j (B x)) (j 0))
    (hdim : ∀ b : E, ∃ v : E, ∀ r : ℝ, v ≠ r • b) : g = 1 := by
  have hBf : ∀ x ∈ frontier K, B x ∈ frontier K := by
    intro x hx
    refine ⟨subset_closure (F.cell B hB x (F.subset hx)), fun hi => hx.2 ?_⟩
    rw [mem_interior_iff_mem_nhds] at hi ⊢
    have := B.continuous.continuousAt.preimage_mem_nhds hi
    refine Filter.mem_of_superset this fun z hz => ?_
    have := F.cell _ (G.inv_mem hB) _ hz
    simpa using this
  -- it is enough to look at boundary starts
  suffices H : ∀ r ∈ frontier K, g r = r by
    ext z
    by_cases hz : z = 0
    · simp [hz]
    obtain ⟨c, hc, h⟩ := F.ray hz
    have := H _ h
    rw [map_smul] at this
    exact smul_right_injective E hc.ne' this
  intro r hr
  obtain ⟨a, ha, hr'⟩ := F.opp hr
  have hsplit : (a/(1+a)) • r + (1 - a/(1+a)) • ((-a) • r) = 0 := by
    have : (1:ℝ) + a ≠ 0 := by positivity
    rw [smul_smul, ← add_smul]
    have : a/(1+a) + (1 - a/(1+a)) * -a = 0 := by field_simp; ring
    rw [this, zero_smul]
  have ha0 : 0 < a/(1+a) := by positivity
  have ha1 : a/(1+a) < 1 := by rw [div_lt_one (by positivity)]; linarith
  -- a sharp cell is turned by `B` and stays unlinked
  have key : ∀ x ∈ frontier K, ∃ y ∈ K, C (β (j x) (j r)) = β (j (B x)) (j y) := by
    intro x hx
    obtain ⟨u, hu, hu'⟩ := F.state₁ _ (F.law C hC _ (F.prod x (F.subset hx) r (F.subset hr)))
    obtain ⟨v, hv, hv'⟩ := F.state₁ _ (F.law C hC _ (F.prod x (F.subset hx) _ (F.subset hr')))
    have e : (a/(1+a)) • C (β (j x) (j r)) + (1 - a/(1+a)) • C (β (j x) (j ((-a) • r)))
        = β (j (B x)) (j 0) := by
      rw [← h0, ← hsplit, j_mix]
      simp only [map_add, map_smul]
    have e2 := congrArg m₁ e
    rw [map_add, map_smul, map_smul, hu', hv', ← j_mix, F.part₁] at e2
    have e3 : (a/(1+a)) • u + (1 - a/(1+a)) • v = B x := by simpa [j] using e2
    have := F.ext (hBf x hx) hu hv ha0 ha1 e3
    exact F.unl₁ _ (F.law C hC _ (F.prod x (F.subset hx) r (F.subset hr))) _ (hBf x hx) (by rw [hu', this])
  choose! ρ _ hρ using key
  have pair : ∀ s ∈ frontier K, ∀ t ∈ frontier K, (∀ q : ℝ, t ≠ q • s) → ρ s = ρ t := by
    intro s hs t ht hst
    obtain ⟨d, hd, hd'⟩ := F.opp hs
    obtain ⟨c, hc, hc'⟩ := F.opp ht
    refine F.lines (C.toLinearMap ∘ₗ β.flip (j r)) B ρ hd hc (indep_of (F.ne_zero hs) hst) ?_
    intro z hz
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hz
    rcases hz with h | h | h | h <;> rw [h]
    exacts [hρ _ hs, hρ _ hd', hρ _ ht, hρ _ hc']
  have same : ρ b = ρ b' := by
    by_cases h : ∀ q : ℝ, b' ≠ q • b
    · exact pair b hb b' hb' h
    push Not at h
    obtain ⟨q, hq⟩ := h
    obtain ⟨v, hv⟩ := hdim b
    have hv0 : v ≠ 0 := fun h => hv 0 (by simp [h])
    obtain ⟨c, hc, hcv⟩ := F.ray hv0
    have h1 : ∀ p : ℝ, c • v ≠ p • b := fun p h => hv (c⁻¹ * p) (by
      rw [mul_smul, ← h, smul_smul, inv_mul_cancel₀ hc.ne', one_smul])
    have hq0 : q ≠ 0 := fun h => F.ne_zero hb' (by simp [hq, h])
    have h2 : ∀ p : ℝ, c • v ≠ p • b' := fun p h => h1 (p * q) (by rw [h, hq, smul_smul])
    rw [pair b hb _ hcv h1, pair b' hb' _ hcv h2]
  have part : ∀ x ∈ frontier K, ∀ y, C (β (j x) (j r)) = β (j x) (j y) → ρ x = y := by
    intro x hx y h
    have h2 := hρ x hx
    rw [h] at h2
    have h3 := congrArg m₂ h2
    rw [F.part₂, F.part₂] at h3
    simpa [j] using h3.symm
  rw [← part b' hb' _ (ht.2 r), ← same, part b hb _ (ht.1 r)]

/-- **Lemma Q, for every turn.** A turn of the recorder that leaves a plane quiet is no turn. -/
theorem Frame.no_quiet_plane (F : Frame K P β m₁ m₂ G L) {C : W ≃ₗ[ℝ] W} (hC : C ∈ L) {b b' : E}
    (hb : b ∈ frontier K) (hb' : b' ∈ frontier K) (hne : b ≠ b') {g : E ≃ₗᵢ[ℝ] E}
    (ht : Turns β C b b' g) {u v : E} (hi : LinearIndependent ℝ ![u, v]) (hu : g u = u) (hv : g v = v) :
    g = 1 := by
  have hq : ∀ s ∈ frontier K, g s = s → ∃ B ∈ G, ∀ x, C (β (j x) (j s)) = β (j (B x)) (j s) := by
    intro s hs hgs
    exact F.quiet hC hb hb' hne hs rfl (ht.1 s) (by rw [ht.2, hgs])
  have hu0 : u ≠ 0 := hi.ne_zero 0
  have hv0 : v ≠ 0 := hi.ne_zero 1
  obtain ⟨c, hc, hs⟩ := F.ray hu0
  obtain ⟨d, hd, htt⟩ := F.ray hv0
  obtain ⟨a, ha, hs'⟩ := F.opp hs
  obtain ⟨e, he, ht'⟩ := F.opp htt
  have hst : LinearIndependent ℝ ![c • u, d • v] := by
    rw [LinearIndependent.pair_iff] at hi ⊢
    intro p q h
    rw [smul_smul, smul_smul] at h
    have := hi _ _ h
    exact ⟨(mul_eq_zero.mp this.1).resolve_right hc.ne', (mul_eq_zero.mp this.2).resolve_right hd.ne'⟩
  obtain ⟨B, hB, hB'⟩ := hq _ hs (by rw [map_smul, hu])
  have hfix : ∀ s ∈ frontier K, g s = s → ∀ x, ∃ y, C (β (j x) (j s)) = β (j y) (j s) :=
    fun s h h' x => let ⟨B, _, hB⟩ := hq s h h'; ⟨B x, hB x⟩
  choose! R hR using hfix
  have g1 : g (c • u) = c • u := by rw [map_smul, hu]
  have g2 : g ((-a) • c • u) = (-a) • c • u := by rw [map_smul, g1]
  have g3 : g (d • v) = d • v := by rw [map_smul, hv]
  have g4 : g ((-e) • d • v) = (-e) • d • v := by rw [map_smul, g3]
  -- both ends of the first line turn the cell alike
  obtain ⟨B2, _, hB2'⟩ := hq _ hs' g2
  obtain ⟨B3, _, hB3'⟩ := hq _ htt g3
  have hl : ∀ (x s t : E) (a c : ℝ), 0 < a → 0 < c → s ∈ frontier K → (-a) • s ∈ frontier K → t ∈ frontier K →
      (-c) • t ∈ frontier K → g s = s → g t = t → LinearIndependent ℝ ![s, t] → R s x = R t x := by
    intro x s t a c ha hc h1 h2 h3 h4 e1 e2 hi
    refine F.swap.lines (C.toLinearMap ∘ₗ β (j x)) (LinearIsometryEquiv.refl ℝ E) (fun s => R s x) ha hc hi ?_
    intro z hz
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hz
    rcases hz with h | h | h | h <;> rw [h]
    exacts [hR _ h1 e1 x, hR _ h2 (by rw [map_smul, e1]) x, hR _ h3 e2 x,
      hR _ h4 (by rw [map_smul, e2]) x]
  have hst' : LinearIndependent ℝ ![(-a) • c • u, d • v] := by
    rw [LinearIndependent.pair_iff] at hst ⊢
    intro p q h
    rw [smul_smul] at h
    have := hst _ _ h
    exact ⟨(mul_eq_zero.mp this.1).resolve_right (by linarith), this.2⟩
  have r1 : ∀ x, B x = B2 x := by
    intro x
    have k1 : R (c • u) x = B x := j_inj (by
      have := congrArg m₁ ((hR _ hs g1 x).symm.trans (hB' x)); simpa [F.part₁, j] using this)
    have k2 : R ((-a) • c • u) x = B2 x := j_inj (by
      have := congrArg m₁ ((hR _ hs' g2 x).symm.trans (hB2' x)); simpa [F.part₁, j] using this)
    rw [← k1, ← k2, hl x _ _ a e ha he hs hs' htt ht' g1 g3 hst]
    symm
    refine hl x _ _ a⁻¹ e (inv_pos.mpr ha) he hs' ?_ htt ht' g2 g3 hst'
    have : (-a⁻¹) • (-a) • c • u = c • u := by rw [smul_smul]; simp [ha.ne']
    rw [this]; exact hs
  refine F.centre hC hb hb' hB ht ?_ ?_
  · intro x
    have hz : j (0:E) = (a/(1+a)) • j (c • u) + (1 - a/(1+a)) • j ((-a) • c • u) := by
      rw [← j_mix, smul_smul (1 - a/(1+a)), ← add_smul]
      have : a/(1+a) + (1 - a/(1+a)) * -a = 0 := by
        have : (1:ℝ) + a ≠ 0 := by positivity
        field_simp; ring
      rw [this, zero_smul]
    rw [hz]
    simp only [map_add, map_smul, hB', hB2', ← r1]
  · intro b
    by_contra hn
    push Not at hn
    obtain ⟨p, hp⟩ := hn u
    obtain ⟨q, hq⟩ := hn v
    have := (LinearIndependent.pair_iff.mp hi) q (-p) (by rw [hp, hq, smul_smul, smul_smul, ← add_smul]; ring_nf; simp)
    exact hu0 (by rw [hp, neg_eq_zero.mp this.2, zero_smul])

/-! ## From Q to three numbers -/

/-- the turns of the recorder made by contacts that keep it beside `b` -/
def Frame.N (_ : Frame K P β m₁ m₂ G L) (b b' : E) : Subgroup (E ≃ₗᵢ[ℝ] E) where
  carrier := {g | ∃ C ∈ L, Turns β C b b' g}
  one_mem' := ⟨1, L.one_mem, fun _ => rfl, fun _ => rfl⟩
  mul_mem' := by
    rintro g h ⟨C, hC, h1, h2⟩ ⟨D, hD, h3, h4⟩
    exact ⟨C * D, L.mul_mem hC hD, fun y => by simp [h3, h1], fun y => by simp [h4, h2]⟩
  inv_mem' := by
    rintro g ⟨C, hC, h1, h2⟩
    refine ⟨C⁻¹, L.inv_mem hC, fun y => ?_, fun y => ?_⟩
    · exact C.symm_apply_eq.mpr (h1 y).symm
    · refine C.symm_apply_eq.mpr ?_
      rw [h2]; simp

theorem Frame.N_conj (F : Frame K P β m₁ m₂ G L) {b b' : E} {g Y : E ≃ₗᵢ[ℝ] E}
    (hg : g ∈ F.N b b') (hY : Y ∈ G) : Y * g * Y⁻¹ ∈ F.N b b' := by
  obtain ⟨C, hC, h1, h2⟩ := hg
  obtain ⟨R, hR, h3⟩ := F.right Y hY
  obtain ⟨S, hS, h4⟩ := F.right Y⁻¹ (G.inv_mem hY)
  refine ⟨R * C * S, L.mul_mem (L.mul_mem hR hC) hS, fun y => ?_, fun y => ?_⟩
  · simp [h4, h1, h3]
  · simp [h4, h2, h3]

omit [FiniteDimensional ℝ E] in
theorem pow_formula (X : E ≃ₗᵢ[ℝ] E) (v : E) (θ : ℝ) (h : X (X v) = (2 * Real.cos θ) • X v - v) (n : ℕ) :
    Real.sin θ • (X ^ n) v = Real.sin (n * θ) • X v - Real.sin (n * θ - θ) • v := by
  induction n with
  | zero => simp
  | succ n ih =>
    have e : (X ^ (n+1)) v = X ((X ^ n) v) := by rw [pow_succ']; rfl
    rw [e, ← map_smul, ih, map_sub, map_smul, map_smul, h]
    have h1 : ((n + 1 : ℕ) : ℝ) * θ = n * θ + θ := by push_cast; ring
    have h2 : Real.sin (n * θ - θ) = 2 * Real.cos θ * Real.sin (n * θ) - Real.sin (n * θ + θ) := by
      rw [Real.sin_sub, Real.sin_add]; ring
    rw [h1, h2, add_sub_cancel_right]
    module

/-- the least value of `⟪X v, v⟫` on unit vectors -/
noncomputable def low (X : E ≃ₗᵢ[ℝ] E) : ℝ := sInf ((fun v => ⟪X v, v⟫_ℝ) '' Metric.sphere (0:E) 1)

theorem low_spec [Nontrivial E] (X : E ≃ₗᵢ[ℝ] E) :
    ∃ v : E, ‖v‖ = 1 ∧ ⟪X v, v⟫_ℝ = low X ∧ ∀ u : E, low X * ‖u‖ ^ 2 ≤ ⟪X u, u⟫_ℝ := by
  have hc : IsCompact (Metric.sphere (0:E) 1) := isCompact_sphere 0 1
  have hf : Continuous (fun v : E => ⟪X v, v⟫_ℝ) := X.continuous.inner continuous_id
  have hne : (Metric.sphere (0:E) 1).Nonempty := NormedSpace.sphere_nonempty.mpr zero_le_one
  have him := hc.image hf
  obtain ⟨v, hv, hv'⟩ := him.sInf_mem (hne.image _)
  refine ⟨v, by simpa using hv, hv', fun u => ?_⟩
  by_cases hu : u = 0
  · simp [hu]
  have hn : ‖u‖ ≠ 0 := norm_ne_zero_iff.mpr hu
  have : low X ≤ ⟪X (‖u‖⁻¹ • u), ‖u‖⁻¹ • u⟫_ℝ :=
    csInf_le him.bddBelow ⟨_, by simp [norm_smul, hn], rfl⟩
  rw [map_smul, inner_smul_left, inner_smul_right] at this
  simp only [conj_trivial] at this
  have h2 : ‖u‖⁻¹ * (‖u‖⁻¹ * ⟪X u, u⟫_ℝ) = ⟪X u, u⟫_ℝ / ‖u‖ ^ 2 := by field_simp
  rw [h2, le_div_iff₀ (by positivity)] at this
  exact this

/-- the minimising vector moves in a plane -/
theorem low_plane [Nontrivial E] (X : E ≃ₗᵢ[ℝ] E) :
    ∃ v : E, ‖v‖ = 1 ∧ ⟪X v, v⟫_ℝ = low X ∧ X (X v) = (2 * low X) • X v - v := by
  obtain ⟨v, hv, h1, h2⟩ := low_spec X
  refine ⟨v, hv, h1, ?_⟩
  have key : ∀ u, ⟪X v, u⟫_ℝ + ⟪X u, v⟫_ℝ - 2 * low X * ⟪v, u⟫_ℝ = 0 := by
    intro u
    set B := ⟪X v, u⟫_ℝ + ⟪X u, v⟫_ℝ - 2 * low X * ⟪v, u⟫_ℝ with hB
    set q := ⟪X u, u⟫_ℝ - low X * ‖u‖ ^ 2 with hq
    have hq0 : 0 ≤ q := sub_nonneg.mpr (h2 u)
    have hs : ∀ s : ℝ, 0 ≤ s * B + s ^ 2 * q := by
      intro s
      have := h2 (v + s • u)
      rw [← real_inner_self_eq_norm_sq] at this
      simp only [map_add, map_smul, inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
        conj_trivial, h1] at this
      rw [real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, hv, real_inner_comm v u] at this
      rw [hB, hq]
      nlinarith [this]
    have h3 := hs (-B / (q + 1))
    have h4 : (-B / (q + 1)) * B + (-B / (q + 1)) ^ 2 * q = -(B / (q+1)) ^ 2 := by
      have : q + 1 ≠ 0 := by positivity
      field_simp; ring
    rw [h4] at h3
    have h5 : B / (q + 1) = 0 := by nlinarith [sq_nonneg (B / (q+1))]
    exact (div_eq_zero_iff.mp h5).resolve_right (by positivity)
  have h3 : X v + X.symm v - (2 * low X) • v = 0 := by
    refine ext_inner_right ℝ fun u => ?_
    have e : ⟪X.symm v, u⟫_ℝ = ⟪X u, v⟫_ℝ := by
      rw [← X.inner_map_map, X.apply_symm_apply, real_inner_comm]
    rw [inner_sub_left, inner_add_left, inner_smul_left, e, inner_zero_left]
    simpa using key u
  have h4 := congrArg X h3
  simp only [map_sub, map_add, map_smul, X.apply_symm_apply, map_zero] at h4
  rw [← sub_eq_zero, ← h4]; module

omit [FiniteDimensional ℝ E] in
theorem indep_XV (X : E ≃ₗᵢ[ℝ] E) {v : E} (hv : ‖v‖ = 1) {a : ℝ} (h : ⟪X v, v⟫_ℝ = a) (h0 : 0 ≤ a)
    (h1 : a < 1) : LinearIndependent ℝ ![v, X v] := by
  refine indep_of (norm_ne_zero_iff.mp (by rw [hv]; norm_num)) fun r hr => ?_
  have e1 : r = a := by
    rw [← h, hr, inner_smul_left, real_inner_self_eq_norm_sq, hv]; simp
  have e2 : ‖X v‖ = |r| := by rw [hr, norm_smul, hv, mul_one, Real.norm_eq_abs]
  rw [X.norm_map, hv, e1, abs_of_nonneg h0] at e2
  linarith

/-- **Half turn.** A continuous path of turns, none of which but 1 fixes a plane, all fixing `w`,
passes through a turn a power of which is a half turn; and there are at least three numbers. -/
theorem half_turn [Nontrivial E] (N : Subgroup (E ≃ₗᵢ[ℝ] E))
    (hN : ∀ g ∈ N, ∀ u v : E, LinearIndependent ℝ ![u, v] → g u = u → g v = v → g = 1)
    (X : ℝ → E ≃ₗᵢ[ℝ] E) (hX : ∀ t, X t ∈ N) {w : E} (hw : w ≠ 0) (hXw : ∀ t, X t w = w)
    (hc : Continuous fun p : ℝ × E => ⟪X p.1 p.2, p.2⟫_ℝ) (h0 : X 0 = 1) {t₁ : ℝ} (h1 : X t₁ ≠ 1) :
    (∃ J ∈ N, J ≠ 1 ∧ J * J = 1 ∧ J w = w) ∧ 3 ≤ finrank ℝ E := by
  have hcl : Continuous fun t => low (X t) :=
    (isCompact_sphere (0:E) 1).continuous_sInf (f := fun t v => ⟪X t v, v⟫_ℝ) hc
  have l0 : low (X 0) = 1 := by
    obtain ⟨v, hv, h, _⟩ := low_spec (X 0)
    rw [← h, h0]; simp [hv]
  have l1 : low (X t₁) < 1 := by
    by_contra hn
    push Not at hn
    obtain ⟨_, _, _, h⟩ := low_spec (X t₁)
    apply h1
    ext u
    have h2 := h u
    have h3 : ‖u‖^2 ≤ ⟪X t₁ u, u⟫_ℝ := le_trans (by nlinarith [sq_nonneg ‖u‖]) h2
    have h4 : ‖X t₁ u - u‖ ^ 2 ≤ 0 := by
      rw [norm_sub_sq_real, (X t₁).norm_map]; linarith
    have h5 : ‖X t₁ u - u‖ = 0 := by nlinarith [norm_nonneg (X t₁ u - u)]
    exact sub_eq_zero.mp (norm_eq_zero.mp h5)
  -- a small dyadic angle
  have ht : Filter.Tendsto (fun k : ℕ => Real.cos (Real.pi / 2 * (1/2:ℝ) ^ k)) Filter.atTop (nhds 1) := by
    have h2 : Filter.Tendsto (fun k : ℕ => Real.pi / 2 * (1/2:ℝ) ^ k) Filter.atTop (nhds (Real.pi/2 * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).const_mul _
    have := (Real.continuous_cos.tendsto _).comp h2
    simpa [Function.comp_def] using this
  obtain ⟨k, hk⟩ := (ht.eventually (lt_mem_nhds l1)).exists
  set θ := Real.pi / 2 * (1/2:ℝ) ^ k with hθ
  have p1 : 0 < θ := by positivity
  have p2 : θ ≤ Real.pi / 2 := by
    have : (1/2:ℝ) ^ k ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    have hp := Real.pi_pos
    rw [hθ]; nlinarith
  have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi p1 (by linarith [Real.pi_pos])
  have hcos0 : 0 ≤ Real.cos θ := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) p2
  have hcos1 : Real.cos θ < 1 := by nlinarith [Real.sin_sq_add_cos_sq θ]
  obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge hcl ⟨t₁, hk.le⟩ ⟨0, by rw [l0]; exact hcos1.le⟩
  obtain ⟨v, hv, e1, e2⟩ := low_plane (X t)
  simp only at ht
  rw [ht] at e1 e2
  have hi := indep_XV (X t) hv e1 hcos0 hcos1
  set n := 2 ^ (k+1) with hn
  have hnθ : ((n:ℕ):ℝ) * θ = Real.pi := by
    rw [hn, hθ]; push_cast
    have : (2:ℝ)^(k+1) * (1/2)^k = 2 := by rw [pow_succ, one_div, inv_pow]; field_simp
    linear_combination (Real.pi/2) * this
  have hJv : (X t ^ n) v = -v := by
    have := pow_formula (X t) v θ e2 n
    rw [hnθ, Real.sin_pi, Real.sin_pi_sub] at this
    have h2 : Real.sin θ • ((X t ^ n) v + v) = 0 := by rw [smul_add, this]; module
    exact eq_neg_of_add_eq_zero_left ((smul_eq_zero.mp h2).resolve_left hs.ne')
  have hJX : (X t ^ n) (X t v) = - X t v := by
    have : (X t ^ n) (X t v) = X t ((X t ^ n) v) := by
      change (X t ^ n * X t) v = (X t * X t ^ n) v
      rw [← pow_succ, ← pow_succ']
    rw [this, hJv, map_neg]
  have hJw : ∀ n : ℕ, (X t ^ n) w = w := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ]; change (X t ^ n) (X t w) = w; rw [hXw, ih]
  have hJN : X t ^ n ∈ N := N.pow_mem (hX t) n
  refine ⟨⟨X t ^ n, hJN, ?_, ?_, hJw n⟩, ?_⟩
  · intro h
    rw [h] at hJv
    have h3 : v = -v := hJv
    have h4 : v = 0 := by
      have : (2:ℝ) • v = 0 := by rw [two_smul]; nth_rewrite 2 [h3]; exact add_neg_cancel v
      exact (smul_eq_zero.mp this).resolve_left two_ne_zero
    rw [h4] at hv; simp at hv
  · refine hN _ (N.mul_mem hJN hJN) v (X t v) hi ?_ ?_
    · change (X t ^ n) ((X t ^ n) v) = v
      rw [hJv, map_neg, hJv, neg_neg]
    · change (X t ^ n) ((X t ^ n) (X t v)) = X t v
      rw [hJX, map_neg, hJX, neg_neg]
  · have h3 : LinearIndependent ℝ ![v, X t v, w] := by
      rw [LinearIndependent.pair_iff] at hi
      rw [Fintype.linearIndependent_iff]
      intro g hg
      simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons] at hg
      have h5 := congrArg (X t ^ n) hg
      simp only [map_add, map_smul, hJv, hJX, hJw, map_zero] at h5
      have h6 : (2 * g 2) • w = 0 := by
        have := congrArg₂ (· + ·) hg h5
        simp only [add_zero] at this
        rw [← this]; module
      have h7 : g 2 = 0 := by
        have := (smul_eq_zero.mp h6).resolve_right hw
        linarith
      rw [h7, zero_smul, add_zero] at hg
      have := hi _ _ hg
      intro i; fin_cases i
      · exact this.1
      · exact this.2
      · exact h7
    simpa using h3.fintype_card_le_finrank

/-- Two half turns about different lines leave at most three numbers. -/
theorem at_most_three (N : Subgroup (E ≃ₗᵢ[ℝ] E))
    (hN : ∀ g ∈ N, ∀ u v : E, LinearIndependent ℝ ![u, v] → g u = u → g v = v → g = 1)
    {J : E ≃ₗᵢ[ℝ] E} (hJ : J ∈ N) (h1 : J ≠ 1) (h2 : J * J = 1) {w : E} (hJw : J w = w)
    {Y : E ≃ₗᵢ[ℝ] E} (hc : Y * J * Y⁻¹ ∈ N) (hY : LinearIndependent ℝ ![w, Y w]) : finrank ℝ E ≤ 3 := by
  have hw : w ≠ 0 := hY.ne_zero 0
  have JJ : ∀ z, J (J z) = z := fun z => congrArg (fun g : E ≃ₗᵢ[ℝ] E => g z) h2
  have sa : ∀ x y, ⟪J x, y⟫_ℝ = ⟪x, J y⟫_ℝ := fun x y => by rw [← J.inner_map_map, JJ]
  have neg : ∀ z, ⟪z, w⟫_ℝ = 0 → J z = -z := by
    intro z hz
    by_contra hne
    have hf : J (z + J z) = z + J z := by rw [map_add, JJ, add_comm]
    have hin : ⟪z + J z, w⟫_ℝ = 0 := by rw [inner_add_left, sa, hJw, hz, add_zero]
    refine h1 (hN J hJ w (z + J z) (indep_of hw fun r hr => ?_) hJw hf)
    rw [hr, inner_smul_left, real_inner_self_eq_norm_sq] at hin
    simp only [conj_trivial, mul_eq_zero, pow_eq_zero_iff, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, norm_eq_zero, hw, or_false] at hin
    rw [hin, zero_smul] at hr
    exact hne (eq_neg_of_add_eq_zero_right hr)
  by_contra hgt
  push Not at hgt
  let S := Submodule.span ℝ (Set.range ![w, Y w])
  have hS : finrank ℝ S ≤ 2 := by
    have := finrank_range_le_card (R := ℝ) ![w, Y w]
    rwa [Fintype.card_fin] at this
  have hSo : 1 < finrank ℝ Sᗮ := by
    have := S.finrank_add_finrank_orthogonal
    omega
  have : Nontrivial Sᗮ := Module.nontrivial_of_finrank_pos (R := ℝ) (by omega)
  obtain ⟨x, hx⟩ := exists_ne (0 : Sᗮ)
  obtain ⟨y, hxy⟩ := exists_linearIndependent_pair_of_one_lt_finrank hSo hx
  have fixd : ∀ z ∈ Sᗮ, (J * (Y * J * Y⁻¹)) z = z := by
    intro z hz
    rw [Submodule.mem_orthogonal'] at hz
    have z1 : ⟪z, w⟫_ℝ = 0 := hz _ (Submodule.subset_span ⟨0, rfl⟩)
    have z2 : ⟪z, Y w⟫_ℝ = 0 := hz _ (Submodule.subset_span ⟨1, rfl⟩)
    have z3 : ⟪Y⁻¹ z, w⟫_ℝ = 0 := by
      rw [← z2, ← Y.inner_map_map]; congr 1; exact Y.apply_symm_apply z
    change J (Y (J (Y⁻¹ z))) = z
    rw [neg _ z3, map_neg]
    have : Y (Y⁻¹ z) = z := Y.apply_symm_apply z
    rw [this, map_neg, neg _ z1, neg_neg]
  have hi : LinearIndependent ℝ ![(x:E), (y:E)] := by
    rw [LinearIndependent.pair_iff] at hxy ⊢
    intro p q h
    exact hxy p q (Subtype.ext (by simpa using h))
  have hM := hN _ (N.mul_mem hJ hc) _ _ hi (fixd _ x.2) (fixd _ y.2)
  -- then both half turns agree, against different lines
  have h5 : J (Y w) = Y w := by
    have h6 : (J * (Y * J * Y⁻¹)) (Y w) = Y w := by rw [hM]; rfl
    have h7 : (J * (Y * J * Y⁻¹)) (Y w) = J (Y w) := by
      change J (Y (J (Y⁻¹ (Y w)))) = _
      have : Y⁻¹ (Y w) = w := Y.symm_apply_apply w
      rw [this, hJw]
    rw [← h7, h6]
  exact h1 (hN J hJ _ _ hY hJw h5)
/-! ## The theorem -/

omit [FiniteDimensional ℝ E] in
theorem cont_joint [FiniteDimensional ℝ E] (A : ℝ → E ≃ₗᵢ[ℝ] E) (h : ∀ v, Continuous fun t => A t v) :
    Continuous fun p : ℝ × E => A p.1 p.2 := by
  let b := stdOrthonormalBasis ℝ E
  have : (fun p : ℝ × E => A p.1 p.2) = fun p => ∑ i, ⟪b i, p.2⟫_ℝ • A p.1 (b i) := by
    ext p
    conv_lhs => rw [← b.sum_repr p.2]
    simp [map_sum, b.repr_apply_apply]
  rw [this]
  refine continuous_finsetSum _ fun i _ => ?_
  exact (continuous_const.inner continuous_snd).smul ((h (b i)).comp continuous_fst)

/-- **One gradual contact.** `b, b'` sharp, different, left alone; the recorder is turned differently;
the sharp `w ≠ b, b'` ends in the same state for both, all the way. -/
structure Contact (K : Set E) (β : (ℝ × E) →ₗ[ℝ] (ℝ × E) →ₗ[ℝ] W) (L : Subgroup (W ≃ₗ[ℝ] W))
    (b b' w : E) (C : ℝ → W ≃ₗ[ℝ] W) : Prop where
  hb : b ∈ frontier K
  hb' : b' ∈ frontier K
  hw : w ∈ frontier K
  ne : b ≠ b'
  wb : w ≠ b
  wb' : w ≠ b'
  law : ∀ t, C t ∈ L
  cont : ∀ ω, Continuous fun t => C t ω
  start : C 0 = 1
  stay : ∀ t, ∀ y ∈ K, ∃ y' ∈ K, C t (β (j b) (j y)) = β (j b) (j y')
  stay' : ∀ t, ∀ y ∈ K, ∃ y' ∈ K, C t (β (j b') (j y)) = β (j b') (j y')
  quiet : ∀ t, ∃ s, C t (β (j b) (j w)) = β (j b) (j s) ∧ C t (β (j b') (j w)) = β (j b') (j s)
  turns : ∃ t y s s', C t (β (j b) (j y)) = β (j b) (j s) ∧ C t (β (j b') (j y)) = β (j b') (j s') ∧ s ≠ s'

theorem Frame.indep_or (F : Frame K P β m₁ m₂ G L) {b b' w : E} (hb : b ∈ frontier K)
    (hb' : b' ∈ frontier K) (hw : w ∈ frontier K) (ne : b ≠ b') (wb : w ≠ b) (wb' : w ≠ b') :
    LinearIndependent ℝ ![w, b] ∨ LinearIndependent ℝ ![w, b'] := by
  by_contra hn
  push Not at hn
  have key : ∀ c ∈ frontier K, w ≠ c → ¬ LinearIndependent ℝ ![w, c] → ∃ r : ℝ, r < 0 ∧ c = r • w := by
    intro c hc hwc h
    have : ∃ r : ℝ, c = r • w := by
      by_contra h2; push Not at h2; exact h (indep_of (F.ne_zero hw) h2)
    obtain ⟨r, hr⟩ := this
    refine ⟨r, ?_, hr⟩
    by_contra h0
    push Not at h0
    rcases h0.lt_or_eq with h0 | h0
    · exact hwc (F.ray_unique hw hc h0 hr).symm
    · exact F.ne_zero hc (by rw [hr, ← h0, zero_smul])
  obtain ⟨r, hr, e⟩ := key b hb wb hn.1
  obtain ⟨r', hr', e'⟩ := key b' hb' wb' hn.2
  refine ne (F.ray_unique hb' hb (div_pos_of_neg_of_neg hr hr') ?_)
  rw [e, e', smul_smul, div_mul_cancel₀ _ hr'.ne]

/-- everything the contact gives: a path of turns about `w`, and a path of one-cell laws moving `w` -/
theorem Frame.harvest (F : Frame K P β m₁ m₂ G L) {b b' w : E} {C : ℝ → W ≃ₗ[ℝ] W}
    (H : Contact K β L b b' w C) :
    ∃ X Y : ℝ → E ≃ₗᵢ[ℝ] E, (∀ t, X t ∈ F.N b' b) ∧ (∀ t, X t ∈ G) ∧ (∀ t, X t w = w) ∧
      (Continuous fun p : ℝ × E => ⟪X p.1 p.2, p.2⟫_ℝ) ∧ X 0 = 1 ∧ (∃ t, X t ≠ 1) ∧
      (∀ t, Y t ∈ G) ∧ Y 0 = 1 ∧ (Continuous fun t => ⟪Y t w, w⟫_ℝ) ∧
      ∃ t, LinearIndependent ℝ ![w, Y t w] := by
  have hw0 := F.ne_zero H.hw
  choose Vp hVp hVp' using fun t => F.fresh₁ (C t) (H.law t) b H.hb (H.stay t)
  choose Vm hVm hVm' using fun t => F.fresh₁ (C t) (H.law t) b' H.hb' (H.stay' t)
  have cont2 : ∀ x : E, ∀ A : ℝ → E ≃ₗᵢ[ℝ] E, (∀ t y, C t (β (j x) (j y)) = β (j x) (j (A t y))) →
      ∀ y, Continuous fun t => A t y := by
    intro x A hA y
    have h1 : (fun t => A t y) = fun t => (m₂ (C t (β (j x) (j y)))).2 := by
      ext t; rw [hA, F.part₂]; simp [j]
    rw [h1]
    exact continuous_snd.comp ((LinearMap.continuous_of_finiteDimensional m₂).comp (H.cont _))
  have cp := cont_joint Vp (cont2 b Vp hVp')
  have cm := cont_joint Vm (cont2 b' Vm hVm')
  let X : ℝ → E ≃ₗᵢ[ℝ] E := fun t => (Vm t)⁻¹ * Vp t
  have hVw : ∀ t, Vp t w = Vm t w := by
    intro t
    obtain ⟨s, h1, h2⟩ := H.quiet t
    rw [hVp'] at h1; rw [hVm'] at h2
    rw [F.right_inj h1, F.right_inj h2]
  have hXw : ∀ t, X t w = w := fun t => by
    change (Vm t).symm (Vp t w) = w
    rw [hVw, LinearIsometryEquiv.symm_apply_apply]
  have hXc : Continuous fun p : ℝ × E => ⟪X p.1 p.2, p.2⟫_ℝ := by
    have : (fun p : ℝ × E => ⟪X p.1 p.2, p.2⟫_ℝ) = fun p => ⟪Vp p.1 p.2, Vm p.1 p.2⟫_ℝ := by
      ext p
      rw [← (Vm p.1).inner_map_map]
      congr 1
      exact (Vm p.1).apply_symm_apply _
    rw [this]; exact cp.inner cm
  have V0 : ∀ x : E, ∀ A : E ≃ₗᵢ[ℝ] E, (∀ y, C 0 (β (j x) (j y)) = β (j x) (j (A y))) → A = 1 := by
    intro x A hA; ext y
    have := hA y; rw [H.start] at this
    exact (F.right_inj this).symm
  have hX0 : X 0 = 1 := by
    change (Vm 0)⁻¹ * Vp 0 = 1
    rw [V0 b _ (hVp' 0), V0 b' _ (hVm' 0)]; simp
  have hX1 : ∃ t, X t ≠ 1 := by
    obtain ⟨t, y, s, s', h1, h2, h3⟩ := H.turns
    refine ⟨t, fun h => h3 ?_⟩
    rw [hVp'] at h1; rw [hVm'] at h2
    rw [← F.right_inj h1, ← F.right_inj h2]
    have : Vp t = Vm t := (inv_mul_eq_one.mp h).symm
    rw [this]
  choose R hR hR' using fun t => F.right _ (G.inv_mem (hVm t))
  let D : ℝ → W ≃ₗ[ℝ] W := fun t => R t * C t
  have hD : ∀ t, D t ∈ L := fun t => L.mul_mem (hR t) (H.law t)
  have hT : ∀ t, Turns β (D t) b' b (X t) := by
    intro t
    refine ⟨fun y => ?_, fun y => ?_⟩
    · change R t (C t _) = _
      rw [hVm', hR']
      congr 2
      exact (Vm t).symm_apply_apply y
    · change R t (C t _) = _
      rw [hVp', hR']; rfl
  have hXG : ∀ t, X t ∈ G := fun t => G.mul_mem (G.inv_mem (hVm t)) (hVp t)
  -- the other reading: `w` and its opposite are quiet
  obtain ⟨a, ha, hwo⟩ := F.opp H.hw
  set w' := (-a) • w with hw'
  have hXw' : ∀ t, X t w' = w' := fun t => by rw [hw', map_smul, hXw]
  have quiet : ∀ s ∈ frontier K, (∀ t, X t s = s) → ∀ t, ∃ B ∈ G, ∀ x, D t (β (j x) (j s)) = β (j (B x)) (j s) :=
    fun s hs h t => F.quiet (hD t) H.hb' H.hb H.ne.symm hs rfl ((hT t).1 s) (by rw [(hT t).2, h])
  choose B hB hB1 using quiet w H.hw hXw
  choose B' hB' hB1' using quiet w' hwo hXw'
  have fixb : ∀ s : E, ∀ A : E ≃ₗᵢ[ℝ] E, ∀ t, X t s = s → (∀ x, D t (β (j x) (j s)) = β (j (A x)) (j s)) →
      A b = b ∧ A b' = b' := by
    intro s A t hs hA
    have l : ∀ {x y : E}, β (j x) (j s) = β (j y) (j s) → x = y := fun h => F.swap.right_inj h
    exact ⟨l (by rw [← hA, (hT t).2, hs]), l (by rw [← hA, (hT t).1])⟩
  have contB : ∀ s : E, ∀ A : ℝ → E ≃ₗᵢ[ℝ] E, (∀ t x, D t (β (j x) (j s)) = β (j (A t x)) (j s)) →
      (∀ x, Continuous fun t => A t x) ∧ A 0 = 1 := by
    intro s A hA
    have h1 : ∀ t x, C t (β (j x) (j s)) = β (j (A t x)) (j (Vm t s)) := by
      intro t x
      apply (R t).injective
      rw [hR']
      have : ((Vm t)⁻¹ : E ≃ₗᵢ[ℝ] E) (Vm t s) = s := (Vm t).symm_apply_apply s
      rw [this]; exact hA t x
    have h2 : ∀ t x, A t x = (m₁ (C t (β (j x) (j s)))).2 := by
      intro t x; rw [h1, F.part₁]; simp [j]
    refine ⟨fun x => ?_, ?_⟩
    · simp_rw [h2]
      exact continuous_snd.comp ((LinearMap.continuous_of_finiteDimensional m₁).comp (H.cont _))
    · ext x
      rw [h2, H.start]
      change (m₁ (β (j x) (j s))).2 = x
      rw [F.part₁]; simp [j]
  obtain ⟨cB, B0⟩ := contB w B hB1
  obtain ⟨cB', B0'⟩ := contB w' B' hB1'
  let Y : ℝ → E ≃ₗᵢ[ℝ] E := fun t => (B' t)⁻¹ * B t
  have hYi : ∀ t, ⟪Y t w, w⟫_ℝ = ⟪B t w, B' t w⟫_ℝ := by
    intro t
    rw [← (B' t).inner_map_map]
    congr 1
    exact (B' t).apply_symm_apply _
  have hYc : Continuous fun t => ⟪Y t w, w⟫_ℝ := by
    simp_rw [hYi]; exact (cB w).inner (cB' w)
  have hY0 : Y 0 = 1 := by change (B' 0)⁻¹ * B 0 = 1; rw [B0, B0']; simp
  refine ⟨X, Y, fun t => ⟨D t, hD t, hT t⟩, hXG, hXw, hXc, hX0, hX1,
    fun t => G.mul_mem (G.inv_mem (hB' t)) (hB t), hY0, hYc, ?_⟩
  by_contra hn
  push Not at hn
  obtain ⟨t₁, ht₁⟩ := hX1
  apply ht₁
  have hp : 0 < ‖w‖ ^ 2 := by positivity
  -- `Y t w` stays on the line, hence at `w`
  have line : ∀ t, ∃ r : ℝ, Y t w = r • w := by
    intro t; by_contra h2; push Not at h2; exact hn t (indep_of hw0 h2)
  have sq : ∀ t, Y t w = w ∨ ⟪Y t w, w⟫_ℝ < 0 := by
    intro t
    obtain ⟨r, hr⟩ := line t
    have h1 : ‖w‖ = |r| * ‖w‖ := by
      conv_lhs => rw [← (Y t).norm_map w, hr, norm_smul, Real.norm_eq_abs]
    have h2 : |r| = 1 := by
      have := norm_pos_iff.mpr hw0
      exact (mul_right_cancel₀ this.ne' (by rw [one_mul]; exact h1)).symm
    rcases (abs_eq zero_le_one).mp h2 with h | h
    · left; rw [hr, h, one_smul]
    · right; rw [hr, h, inner_smul_left, real_inner_self_eq_norm_sq]; simpa using hp
  have hYw : ∀ t, Y t w = w := by
    intro t
    refine (sq t).resolve_right fun hneg => ?_
    have h0 : (0:ℝ) ≤ ⟪Y 0 w, w⟫_ℝ := by rw [hY0]; exact real_inner_self_nonneg
    obtain ⟨s, hs⟩ := mem_range_of_exists_le_of_exists_ge hYc ⟨t, hneg.le⟩ ⟨0, h0⟩
    rcases sq s with h | h
    · simp only [h, real_inner_self_eq_norm_sq] at hs; linarith
    · simp only at hs; linarith
  obtain ⟨S, hS, hS'⟩ := F.left _ (G.inv_mem (hB' t₁))
  have hww : w' ≠ w := by
    intro h
    have : (1 + a) • w = 0 := by
      have h3 : w - w' = 0 := by rw [h, sub_self]
      rw [← h3, hw']; module
    rcases smul_eq_zero.mp this with h | h
    · linarith
    · exact hw0 h
  have hsw : Turns β.flip (S * D t₁) w' w (Y t₁) := by
    refine ⟨fun x => ?_, fun x => ?_⟩
    · change S (D t₁ (β (j x) (j w'))) = β (j x) (j w')
      rw [hB1', hS']
      congr 3
      exact (B' t₁).symm_apply_apply x
    · change S (D t₁ (β (j x) (j w))) = β (j (Y t₁ x)) (j w)
      rw [hB1, hS']; rfl
  obtain ⟨f1, f2⟩ := fixb w (B t₁) t₁ (hXw t₁) (hB1 t₁)
  obtain ⟨f3, f4⟩ := fixb w' (B' t₁) t₁ (hXw' t₁) (hB1' t₁)
  have fY : ∀ c, B t₁ c = c → B' t₁ c = c → Y t₁ c = c := by
    intro c h1 h2
    change (B' t₁).symm (B t₁ c) = c
    rw [h1]; exact (B' t₁).symm_apply_eq.mpr h2.symm
  have indep := F.indep_or H.hb H.hb' H.hw H.ne H.wb H.wb'
  have hY1 : Y t₁ = 1 := by
    rcases indep with h | h
    · exact F.swap.no_quiet_plane (L.mul_mem hS (hD t₁)) hwo H.hw hww hsw h (hYw t₁) (fY b f1 f3)
    · exact F.swap.no_quiet_plane (L.mul_mem hS (hD t₁)) hwo H.hw hww hsw h (hYw t₁) (fY b' f2 f4)
  have hBB : B' t₁ = B t₁ := inv_mul_eq_one.mp hY1
  refine F.centre (hD t₁) H.hb' H.hb (hB t₁) (hT t₁) ?_ ?_
  · intro x
    have hz : j (0:E) = (a/(1+a)) • j w + (1 - a/(1+a)) • j w' := by
      rw [← j_mix, hw', smul_smul (1 - a/(1+a)), ← add_smul]
      have : a/(1+a) + (1 - a/(1+a)) * -a = 0 := by
        have : (1:ℝ) + a ≠ 0 := by positivity
        field_simp; ring
      rw [this, zero_smul]
    rw [hz]
    simp only [map_add, map_smul, hB1, hB1', hBB]
  · intro c
    by_contra h2
    push Not at h2
    have two : ∀ d : E, ¬ LinearIndependent ℝ ![w, d] := by
      intro d hi
      obtain ⟨p, hp⟩ := h2 w
      obtain ⟨q, hq⟩ := h2 d
      have := (LinearIndependent.pair_iff.mp hi) q (-p)
        (by rw [hp, hq, smul_smul, smul_smul, ← add_smul]; ring_nf; simp)
      exact hw0 (by rw [hp, neg_eq_zero.mp this.2, zero_smul])
    exact indep.elim (two b) (two b')

/-- **Theorem X, first half: cells have three numbers.** -/
theorem Frame.three_numbers (F : Frame K P β m₁ m₂ G L) {b b' w : E} {C : ℝ → W ≃ₗ[ℝ] W}
    (H : Contact K β L b b' w C) : finrank ℝ E = 3 := by
  obtain ⟨X, Y, hX, _, hXw, hc, h0, ⟨t₁, h1⟩, hY, _, _, t, hi⟩ := F.harvest H
  have : Nontrivial E := ⟨w, 0, F.ne_zero H.hw⟩
  have hN : ∀ g ∈ F.N b' b, ∀ u v : E, LinearIndependent ℝ ![u, v] → g u = u → g v = v → g = 1 := by
    rintro g ⟨D, hD, hT⟩ u v hi hu hv
    exact F.no_quiet_plane hD H.hb' H.hb H.ne.symm hT hi hu hv
  obtain ⟨⟨J, hJ, j1, j2, j3⟩, h3⟩ := half_turn (F.N b' b) hN X hX (F.ne_zero H.hw) hXw hc h0 h1
  exact le_antisymm (at_most_three (F.N b' b) hN hJ j1 j2 j3 (F.N_conj hJ (hY t)) hi) h3
/-! ## A ball, and all sharp states reached -/

/-- in three numbers, two vectors at right angles to `x, w` of equal length agree up to sign -/
theorem up_to_sign (h3 : finrank ℝ E = 3) {x w p q : E} (hx : x ≠ 0) (hw : w ≠ 0) (hxw : ⟪x, w⟫_ℝ = 0)
    (p1 : ⟪p, x⟫_ℝ = 0) (p2 : ⟪p, w⟫_ℝ = 0) (q1 : ⟪q, x⟫_ℝ = 0) (q2 : ⟪q, w⟫_ℝ = 0) (hn : ‖p‖ = ‖q‖) :
    p = q ∨ p = -q := by
  by_cases hq : q = 0
  · left; rw [hq, norm_zero, norm_eq_zero] at hn; rw [hn, hq]
  let S := Submodule.span ℝ (Set.range ![x, w])
  have hi : LinearIndependent ℝ ![x, w] := by
    refine indep_of hx fun r hr => hw ?_
    have : ⟪w, w⟫_ℝ = 0 := by nth_rewrite 1 [hr]; rw [inner_smul_left, hxw, mul_zero]
    exact inner_self_eq_zero.mp this
  have hS : finrank ℝ S = 2 := by simpa using finrank_span_eq_card hi
  have hSo : finrank ℝ Sᗮ = 1 := by
    have := S.finrank_add_finrank_orthogonal; omega
  have mem : ∀ z : E, ⟪z, x⟫_ℝ = 0 → ⟪z, w⟫_ℝ = 0 → z ∈ Sᗮ := by
    intro z h1 h2
    rw [Submodule.mem_orthogonal']
    intro u hu
    refine Submodule.span_induction (p := fun u _ => ⟪z, u⟫_ℝ = 0) ?_ (by simp) ?_ ?_ hu
    · rintro _ ⟨i, rfl⟩; fin_cases i
      · exact h1
      · exact h2
    · intro a b _ _ ha hb; rw [inner_add_right, ha, hb, add_zero]
    · intro r a _ ha; rw [inner_smul_right, ha, mul_zero]
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (⟨q, mem q q1 q2⟩ : Sᗮ)
    (fun h => hq (congrArg Subtype.val h))).mp hSo ⟨p, mem p p1 p2⟩
  have hc' : c • q = p := congrArg Subtype.val hc
  have hcn : |c| = 1 := by
    have h1 : |c| * ‖q‖ = ‖q‖ := by rw [← Real.norm_eq_abs, ← norm_smul, hc', hn]
    exact mul_right_cancel₀ (norm_ne_zero_iff.mpr hq) (by rw [h1, one_mul])
  rcases (abs_eq zero_le_one).mp hcn with h | h
  · left; rw [← hc', h, one_smul]
  · right; rw [← hc', h, neg_one_smul]

/-- **All turns about `w`.** The path supplies every turn about its axis. -/
theorem circle [Nontrivial E] (h3 : finrank ℝ E = 3) (N : Subgroup (E ≃ₗᵢ[ℝ] E))
    (X : ℝ → E ≃ₗᵢ[ℝ] E) (hX : ∀ t, X t ∈ N) {w : E} (hw : w ≠ 0) (hXw : ∀ t, X t w = w)
    (hc : Continuous fun p : ℝ × E => ⟪X p.1 p.2, p.2⟫_ℝ) (h0 : X 0 = 1) {t₁ : ℝ} (h1 : X t₁ ≠ 1)
    {x x' : E} (hxw : ⟪x, w⟫_ℝ = 0) (hxw' : ⟪x', w⟫_ℝ = 0) (hn : ‖x‖ = ‖x'‖) :
    ∃ g ∈ N, g w = w ∧ g x = x' := by
  by_cases hx : x = 0
  · refine ⟨1, N.one_mem, rfl, ?_⟩
    rw [hx, norm_zero] at hn
    rw [hx, norm_eq_zero.mp hn.symm]; rfl
  have hx2 : 0 < ‖x‖ := norm_pos_iff.mpr hx
  have hcl : Continuous fun t => low (X t) :=
    (isCompact_sphere (0:E) 1).continuous_sInf (f := fun t v => ⟪X t v, v⟫_ℝ) hc
  have l0 : low (X 0) = 1 := by
    obtain ⟨v, hv, h, _⟩ := low_spec (X 0)
    rw [← h, h0]; simp [hv]
  have l1 : low (X t₁) < 1 := by
    by_contra hn
    push Not at hn
    obtain ⟨_, _, _, h⟩ := low_spec (X t₁)
    apply h1
    ext u
    have h2 := h u
    have h3 : ‖u‖^2 ≤ ⟪X t₁ u, u⟫_ℝ := le_trans (by nlinarith [sq_nonneg ‖u‖]) h2
    have h4 : ‖X t₁ u - u‖ ^ 2 ≤ 0 := by
      rw [norm_sub_sq_real, (X t₁).norm_map]; linarith
    have h5 : ‖X t₁ u - u‖ = 0 := by nlinarith [norm_nonneg (X t₁ u - u)]
    exact sub_eq_zero.mp (norm_eq_zero.mp h5)
  set φ := InnerProductGeometry.angle x x' with hφ
  have hin : ⟪x, x'⟫_ℝ = Real.cos φ * ‖x‖ ^ 2 := by
    rw [hφ, ← InnerProductGeometry.cos_angle_mul_norm_mul_norm, ← hn, sq]
  by_cases hφ0 : φ = 0
  · refine ⟨1, N.one_mem, rfl, ?_⟩
    rw [hφ0, Real.cos_zero, one_mul] at hin
    have h4 : ‖x - x'‖ ^ 2 = 0 := by rw [norm_sub_sq_real, hin, ← hn]; ring
    exact sub_eq_zero.mp (norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h4))
  have hφp : 0 < φ := lt_of_le_of_ne (InnerProductGeometry.angle_nonneg _ _) (Ne.symm hφ0)
  have hφπ : φ ≤ Real.pi := InnerProductGeometry.angle_le_pi _ _
  have ht : Filter.Tendsto (fun k : ℕ => Real.cos (φ / ((k + 2 : ℕ) : ℝ))) Filter.atTop (nhds 1) := by
    have h2 : Filter.Tendsto (fun k : ℕ => φ / ((k + 2 : ℕ) : ℝ)) Filter.atTop (nhds 0) :=
      (tendsto_const_div_atTop_nhds_zero_nat φ).comp (Filter.tendsto_add_atTop_nat 2)
    have := (Real.continuous_cos.tendsto _).comp h2
    simpa [Function.comp_def] using this
  obtain ⟨k, hk⟩ := (ht.eventually (lt_mem_nhds l1)).exists
  set n := k + 2 with hndef
  set θ := φ / (n : ℝ) with hθ
  have hnpos : (2:ℝ) ≤ n := by rw [hndef]; push_cast; linarith [(Nat.cast_nonneg k : (0:ℝ) ≤ k)]
  have p1 : 0 < θ := by positivity
  have p2 : θ ≤ Real.pi / 2 := by
    rw [hθ, div_le_div_iff₀ (by linarith) (by norm_num)]
    nlinarith [Real.pi_pos]
  have hs : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi p1 (by linarith [Real.pi_pos])
  have hcos0 : 0 ≤ Real.cos θ := Real.cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith) p2
  have hcos1 : Real.cos θ < 1 := by nlinarith [Real.sin_sq_add_cos_sq θ]
  obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge hcl ⟨t₁, hk.le⟩ ⟨0, by rw [l0]; exact hcos1.le⟩
  obtain ⟨v, hv, e1, e2⟩ := low_plane (X t)
  simp only at ht
  rw [ht] at e1 e2
  have hi := indep_XV (X t) hv e1 hcos0 hcos1
  have hnθ : (n:ℝ) * θ = φ := by rw [hθ]; field_simp
  -- `v` and `X v` are at right angles to `w`
  have v1 : ⟪v, w⟫_ℝ = 0 := by
    have a1 : ∀ z, ⟪X t z, w⟫_ℝ = ⟪z, w⟫_ℝ := fun z => by
      conv_lhs => rw [← hXw t]
      exact (X t).inner_map_map z w
    have a2 := congrArg (fun z => ⟪z, w⟫_ℝ) e2
    simp only [inner_sub_left, inner_smul_left, a1, conj_trivial] at a2
    have a3 : (2 - 2 * Real.cos θ) * ⟪v, w⟫_ℝ = 0 := by linarith
    exact (mul_eq_zero.mp a3).resolve_left (by linarith)
  have v2 : ⟪X t v, w⟫_ℝ = 0 := by
    conv_lhs => rw [← hXw t]
    rw [(X t).inner_map_map, v1]
  have hb : LinearIndependent ℝ ![v, X t v, w] := by
    rw [LinearIndependent.pair_iff] at hi
    rw [Fintype.linearIndependent_iff]
    intro g hg
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at hg
    have h7 : g 2 = 0 := by
      have := congrArg (fun z => ⟪z, w⟫_ℝ) hg
      simp only [inner_add_left, inner_smul_left, v1, v2, mul_zero, zero_add, inner_zero_left,
        conj_trivial] at this
      exact (mul_eq_zero.mp this).resolve_right (inner_self_ne_zero.mpr hw)
    rw [h7, zero_smul, add_zero] at hg
    have := hi _ _ hg
    intro i; fin_cases i
    · exact this.1
    · exact this.2
    · exact h7
  have hspan := hb.span_eq_top_of_card_eq_finrank (by simp [h3])
  have hrec : ∀ z, ⟪z, w⟫_ℝ = 0 → X t (X t z) = (2 * Real.cos θ) • X t z - z := by
    intro z hz
    have hzz : z ∈ Submodule.span ℝ (Set.range ![v, X t v, w]) := by rw [hspan]; trivial
    obtain ⟨g, hg⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hzz
    simp only [Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons] at hg
    have h7 : g 2 = 0 := by
      have := congrArg (fun z => ⟪z, w⟫_ℝ) hg
      simp only [inner_add_left, inner_smul_left, v1, v2, mul_zero, zero_add,
        conj_trivial, hz] at this
      exact (mul_eq_zero.mp this).resolve_right (inner_self_ne_zero.mpr hw)
    rw [h7, zero_smul, add_zero] at hg
    have e3 : X t (X t (X t v)) = (2 * Real.cos θ) • X t (X t v) - X t v := by
      conv_lhs => rw [e2]
      rw [map_sub, map_smul]
    rw [← hg]
    simp only [map_add, map_smul, e3]
    rw [e2]; module
  have hinv : ∀ z, ⟪z, w⟫_ℝ = 0 → (X t)⁻¹ ((X t)⁻¹ z) = (2 * Real.cos θ) • (X t)⁻¹ z - z := by
    intro z hz
    apply (X t).injective; apply (X t).injective
    have i1 : ∀ z, X t ((X t)⁻¹ z) = z := fun z => (X t).apply_symm_apply z
    rw [i1, i1, map_sub, map_smul, i1, map_sub, map_smul, hrec z hz]; module
  have hwn : ∀ n : ℕ, (X t ^ n) w = w := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ]; change (X t ^ n) (X t w) = w; rw [hXw, ih]
  have f1 := pow_formula (X t) x θ (hrec x hxw) n
  have f2 := pow_formula (X t)⁻¹ x θ (hinv x hxw) n
  rw [hnθ] at f1 f2
  have hsum : X t x + (X t)⁻¹ x = (2 * Real.cos θ) • x := by
    apply (X t).injective
    have i1 : X t ((X t)⁻¹ x) = x := (X t).apply_symm_apply x
    rw [map_add, i1, hrec x hxw, map_smul]; module
  have hPQ : (X t ^ n) x + ((X t)⁻¹ ^ n) x = (2 * Real.cos φ) • x := by
    have h5 : Real.sin θ • ((X t ^ n) x + ((X t)⁻¹ ^ n) x) = Real.sin θ • ((2 * Real.cos φ) • x) := by
      rw [smul_add, f1, f2]
      have : Real.sin φ • X t x - Real.sin (φ - θ) • x + (Real.sin φ • (X t)⁻¹ x - Real.sin (φ - θ) • x)
          = Real.sin φ • (X t x + (X t)⁻¹ x) - (2 * Real.sin (φ - θ)) • x := by module
      rw [this, hsum, Real.sin_sub]; module
    exact smul_right_injective E hs.ne' h5
  have hself : ⟪((X t)⁻¹ ^ n) x, x⟫_ℝ = ⟪(X t ^ n) x, x⟫_ℝ := by
    rw [← (X t ^ n).inner_map_map]
    have : (X t ^ n) (((X t)⁻¹ ^ n) x) = x := by
      change (X t ^ n * (X t)⁻¹ ^ n) x = x
      rw [inv_pow, mul_inv_cancel]; rfl
    rw [this, real_inner_comm]
  have hPx : ⟪(X t ^ n) x, x⟫_ℝ = Real.cos φ * ‖x‖ ^ 2 := by
    have := congrArg (fun z => ⟪z, x⟫_ℝ) hPQ
    simp only [inner_add_left, inner_smul_left, hself, conj_trivial, real_inner_self_eq_norm_sq] at this
    linarith
  have hPw : ⟪(X t ^ n) x, w⟫_ℝ = 0 := by
    conv_lhs => rw [← hwn n]
    rw [(X t ^ n).inner_map_map, hxw]
  have hcase := up_to_sign (x := x) (w := w) (p := x' - Real.cos φ • x) (q := (X t ^ n) x - Real.cos φ • x)
    h3 hx hw hxw
    (by rw [inner_sub_left, inner_smul_left, real_inner_comm, hin, real_inner_self_eq_norm_sq]; simp)
    (by rw [inner_sub_left, inner_smul_left, hxw', hxw]; simp)
    (by rw [inner_sub_left, inner_smul_left, hPx, real_inner_self_eq_norm_sq]; simp)
    (by rw [inner_sub_left, inner_smul_left, hPw, hxw]; simp)
    (by
      have e : ‖x' - Real.cos φ • x‖ ^ 2 = ‖(X t ^ n) x - Real.cos φ • x‖ ^ 2 := by
        rw [norm_sub_sq_real, norm_sub_sq_real, (X t ^ n).norm_map, inner_smul_right, inner_smul_right,
          hPx, real_inner_comm, hin, hn]
      exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp e)
  rcases hcase with h | h
  · exact ⟨X t ^ n, N.pow_mem (hX t) n, hwn n, (sub_left_injective h).symm⟩
  · refine ⟨(X t)⁻¹ ^ n, N.pow_mem (N.inv_mem (hX t)) n, ?_, ?_⟩
    · rw [inv_pow]; exact (X t ^ n).symm_apply_eq.mpr (hwn n).symm
    · have h6 : ((X t)⁻¹ ^ n) x = (2 * Real.cos φ) • x - (X t ^ n) x := by rw [← hPQ]; abel
      rw [h6]
      have h7 : x' = Real.cos φ • x + -((X t ^ n) x - Real.cos φ • x) := by rw [← h]; abel
      rw [h7]; module

/-- **Theorem X, second half: the body is a ball and one-cell laws reach every sharp state from every other;
every turn about every axis is made by a contact that leaves `b, b'` alone.** -/
theorem Frame.ball (F : Frame K P β m₁ m₂ G L) {b b' w : E} {C : ℝ → W ≃ₗ[ℝ] W}
    (H : Contact K β L b b' w C) :
    K = Metric.closedBall 0 ‖w‖ ∧ (∀ s ∈ frontier K, ∀ s' ∈ frontier K, ∃ g ∈ G, g s = s') ∧
    ∀ s ∈ frontier K, ∀ x x' : E, ⟪x, s⟫_ℝ = 0 → ⟪x', s⟫_ℝ = 0 → ‖x‖ = ‖x'‖ →
      ∃ g ∈ F.N b' b, g s = s ∧ g x = x' := by
  have h3 := F.three_numbers H
  obtain ⟨X, Y, hX, hXG, hXw, hc, h0, ⟨t₁, h1⟩, hY, hY0, hYc, t, hi⟩ := F.harvest H
  have hw := F.ne_zero H.hw
  have hwn : 0 < ‖w‖ := norm_pos_iff.mpr hw
  have : Nontrivial E := ⟨w, 0, hw⟩
  -- the orbit of `w` in its sphere
  let O : Set (Metric.sphere (0:E) ‖w‖) := {u | ∃ g ∈ G, g w = u}
  set δ := ⟪Y t w, w⟫_ℝ with hδ
  have hδ1 : δ < ‖w‖ ^ 2 := by
    refine lt_of_le_of_ne (by simpa [sq] using real_inner_le_norm (Y t w) w) fun h => ?_
    have h4 : ‖Y t w - w‖ ^ 2 = 0 := by rw [norm_sub_sq_real, ← hδ, h, (Y t).norm_map]; ring
    have h5 := sub_eq_zero.mp (norm_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp h4))
    have := (LinearIndependent.pair_iff.mp hi) 1 (-1) (by rw [h5]; module)
    exact one_ne_zero this.1
  have near : ∀ u u' : Metric.sphere (0:E) ‖w‖, u ∈ O → δ < ⟪(u':E), (u:E)⟫_ℝ → u' ∈ O := by
    rintro u u' ⟨g, hg, hgu⟩ hlt
    have hu' : ‖(u':E)‖ = ‖w‖ := by simpa using u'.2
    set z := g⁻¹ (u':E) with hz
    have hgz : g z = u' := g.apply_symm_apply _
    have hzn : ‖z‖ = ‖w‖ := by rw [hz, LinearIsometryEquiv.norm_map, hu']
    have hzw : ⟪z, w⟫_ℝ = ⟪(u':E), (u:E)⟫_ℝ := by rw [← hgu, ← hgz, g.inner_map_map]
    obtain ⟨s, hs⟩ := mem_range_of_exists_le_of_exists_ge hYc ⟨t, (hzw ▸ hlt).le⟩
      ⟨0, by
        have q1 := real_inner_le_norm z w
        have q2 : (1 : E ≃ₗᵢ[ℝ] E) w = w := rfl
        simp only [hY0, q2, real_inner_self_eq_norm_sq]
        rw [hzn] at q1; rw [sq]; exact q1⟩
    simp only at hs
    set c := ⟪z, w⟫_ℝ / ‖w‖ ^ 2 with hcdef
    have hcw : c * ‖w‖ ^ 2 = ⟪z, w⟫_ℝ := by rw [hcdef]; field_simp
    have o1 : ⟪Y s w - c • w, w⟫_ℝ = 0 := by
      rw [inner_sub_left, inner_smul_left, hs, real_inner_self_eq_norm_sq]; simp [hcw]
    have o2 : ⟪z - c • w, w⟫_ℝ = 0 := by
      rw [inner_sub_left, inner_smul_left, real_inner_self_eq_norm_sq]; simp [hcw]
    have o3 : ‖Y s w - c • w‖ = ‖z - c • w‖ := by
      have e : ‖Y s w - c • w‖ ^ 2 = ‖z - c • w‖ ^ 2 := by
        rw [norm_sub_sq_real, norm_sub_sq_real, (Y s).norm_map, inner_smul_right, inner_smul_right, hs, hzn]
      exact (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).mp e
    obtain ⟨r, hr, r1, r2⟩ := circle h3 G X hXG hw hXw hc h0 h1 o1 o2 o3
    refine ⟨g * r * Y s, G.mul_mem (G.mul_mem hg hr) (hY s), ?_⟩
    change g (r (Y s w)) = u'
    have : r (Y s w) = z := by
      rw [map_sub, map_smul, r1] at r2
      exact sub_left_injective r2
    rw [this, hgz]
  have hop : IsOpen O := by
    rw [isOpen_iff_mem_nhds]
    intro u hu
    have hcn : Continuous fun u' : Metric.sphere (0:E) ‖w‖ => ⟪(u':E), (u:E)⟫_ℝ :=
      continuous_subtype_val.inner continuous_const
    have huu : δ < ⟪(u:E), (u:E)⟫_ℝ := by
      rw [real_inner_self_eq_norm_sq]; have : ‖(u:E)‖ = ‖w‖ := by simpa using u.2
      rw [this]; exact hδ1
    exact Filter.mem_of_superset ((isOpen_lt continuous_const hcn).mem_nhds huu) fun u' h => near u u' hu h
  have hcl : IsClosed O := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro u hu
    have hcn : Continuous fun u' : Metric.sphere (0:E) ‖w‖ => ⟪(u:E), (u':E)⟫_ℝ :=
      continuous_const.inner continuous_subtype_val
    have huu : δ < ⟪(u:E), (u:E)⟫_ℝ := by
      rw [real_inner_self_eq_norm_sq]; have : ‖(u:E)‖ = ‖w‖ := by simpa using u.2
      rw [this]; exact hδ1
    exact Filter.mem_of_superset ((isOpen_lt continuous_const hcn).mem_nhds huu)
      fun u' h h' => hu (near u' u h' h)
  have hpre : PreconnectedSpace (Metric.sphere (0:E) ‖w‖) := by
    refine Subtype.preconnectedSpace (isPreconnected_sphere ?_ 0 ‖w‖)
    rw [← finrank_eq_rank, h3]; norm_num
  have huniv : O = Set.univ := IsClopen.eq_univ ⟨hcl, hop⟩ ⟨⟨w, by simp⟩, 1, G.one_mem, rfl⟩
  have reach : ∀ u : E, ‖u‖ = ‖w‖ → ∃ g ∈ G, g w = u := by
    intro u hu
    have : (⟨u, by simpa using hu⟩ : Metric.sphere (0:E) ‖w‖) ∈ O := by rw [huniv]; trivial
    exact this
  have keepF : ∀ g ∈ G, g w ∈ frontier K := by
    intro g hg
    refine ⟨subset_closure (F.cell g hg w (F.subset H.hw)), fun hin => H.hw.2 ?_⟩
    rw [mem_interior_iff_mem_nhds] at hin ⊢
    refine Filter.mem_of_superset (g.continuous.continuousAt.preimage_mem_nhds hin) fun z hz => ?_
    have := F.cell _ (G.inv_mem hg) _ hz
    simpa using this
  have hfr : ∀ s ∈ frontier K, ‖s‖ = ‖w‖ := by
    intro s hs
    have hs0 : 0 < ‖s‖ := norm_pos_iff.mpr (F.ne_zero hs)
    obtain ⟨g, hg, hgs⟩ := reach ((‖w‖ / ‖s‖) • s) (by rw [norm_smul]; simp; field_simp)
    have h5 := keepF g hg
    rw [hgs] at h5
    have := F.ray_unique hs h5 (r := ‖w‖ / ‖s‖) (by positivity) rfl
    rw [← this, norm_smul]; simp; field_simp
  have hback : ∀ s : E, ‖s‖ = ‖w‖ → s ∈ frontier K := by
    intro s hs
    obtain ⟨g, hg, hgs⟩ := reach s hs
    rw [← hgs]; exact keepF g hg
  refine ⟨?_, ?_, ?_⟩
  · ext x
    rw [mem_closedBall_zero_iff]
    by_cases hx : x = 0
    · simp [hx, interior_subset F.inner]
    have hxn : 0 < ‖x‖ := norm_pos_iff.mpr hx
    have hg : gauge K x = ‖x‖ / ‖w‖ := by
      have h5 := (gauge_eq_one_iff_mem_frontier F.conv F.nhds0).mpr
        (hback ((‖w‖ / ‖x‖) • x) (by rw [norm_smul]; simp; field_simp))
      rw [gauge_smul_of_nonneg (by positivity)] at h5
      simp only [smul_eq_mul] at h5
      field_simp at h5 ⊢
      linarith
    have := gauge_le_one_iff_mem_closure F.conv F.nhds0 (x := x)
    rw [F.comp.isClosed.closure_eq] at this
    rw [← this, hg, div_le_one hwn]
  · intro s hs s' hs'
    obtain ⟨g, hg, e⟩ := reach s (hfr s hs)
    obtain ⟨g', hg', e'⟩ := reach s' (hfr s' hs')
    refine ⟨g' * g⁻¹, G.mul_mem hg' (G.inv_mem hg), ?_⟩
    change g' (g⁻¹ s) = s'
    have : g⁻¹ s = w := by rw [← e]; exact g.symm_apply_apply w
    rw [this, e']
  · intro s hs x x' h5 h6 h7
    obtain ⟨g, hg, e⟩ := reach s (hfr s hs)
    have e2 : g⁻¹ s = w := by rw [← e]; exact g.symm_apply_apply w
    have e3 : ∀ z, ⟪g⁻¹ z, w⟫_ℝ = ⟪z, s⟫_ℝ := fun z => by rw [← e2, LinearIsometryEquiv.inner_map_map]
    obtain ⟨r, hr, r1, r2⟩ := circle h3 (F.N b' b) X hX hw hXw hc h0 h1
      (x := g⁻¹ x) (x' := g⁻¹ x') (by rw [e3, h5]) (by rw [e3, h6])
      (by rw [LinearIsometryEquiv.norm_map, LinearIsometryEquiv.norm_map, h7])
    refine ⟨g * r * g⁻¹, F.N_conj hr hg, ?_, ?_⟩
    · change g (r (g⁻¹ s)) = s
      rw [e2, r1, e]
    · change g (r (g⁻¹ x)) = x'
      rw [r2]; exact g.apply_symm_apply x'
#print axioms Frame.no_quiet_plane
#print axioms Frame.three_numbers
#print axioms Frame.ball
end D2
