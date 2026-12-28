import OIBridge.CellsNoRules

/-! # The record connects all sharp states

`OneRecord` assumes that laws connect the extreme states of a cell (`turn`). For a cell with at most three
numbers this is a conclusion, if the record arises gradually through contacts that leave the rest alone, and
has a start `w`, other than the two states of certainty, that stays quiet all the way (`FiveRecord`).

* `Plane.Way.all`: a gradual path of isometries of a plane that ends in the half turn gives every turn.
* `heart`: a body of states has a state, not extreme, that every symmetry keeps.
* `perfect`: a perfect record leaves the cell in a mixture of the two states of certainty.
* `connect`: gradual turns about two axes, one of them up to the half turn, connect all extreme states.
* `FiveRecord.connected`: laws of one cell take `a` to every extreme state.
* `FiveRecord.bits_of_five`: `n` cells are exactly `n` quantum bits.

One frame condition is stated openly: a law of one cell followed by a reading is a reading (`follow`). -/
namespace OIBridge.Cells
namespace World
open Module Set

/-! ### Turns of a plane that arise gradually -/
namespace Plane
variable {E : Type*} [AddCommGroup E] [Module ℝ E] {B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ}

/-- a path of linear laws that keep the scalar product `B` and the space `N`, which has at most two
perpendicular directions; the path starts from nothing -/
structure Way (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) (N : Submodule ℝ E) (R : unitInterval → (E ≃ₗ[ℝ] E)) : Prop where
  sy : ∀ x y, B x y = B y x
  pos : ∀ x, 0 ≤ B x x
  df : ∀ x, B x x = 0 → x = 0
  keep : ∀ t, ∀ n ∈ N, R t n ∈ N
  iso : ∀ t x y, B (R t x) (R t y) = B x y
  start : ∀ x, R 0 x = x
  cont : ∀ x y, Continuous fun t => B (R t x) y
  two : ∀ x ∈ N, ∀ y ∈ N, ∀ z ∈ N, B x y = 0 → B x z = 0 → B y z = 0 → x = 0 ∨ y = 0 ∨ z = 0

variable {N : Submodule ℝ E} {R : unitInterval → (E ≃ₗ[ℝ] E)}

theorem unit_ex (pos : ∀ x, 0 ≤ B x x) (df : ∀ x, B x x = 0 → x = 0) {n : E} (hN : n ∈ N) (h : n ≠ 0) :
    ∃ s : ℝ, 0 < s ∧ s * s = B n n ∧ ∃ m ∈ N, B m m = 1 ∧ n = s • m := by
  have hp : 0 < B n n := lt_of_le_of_ne (pos n) fun e => h (df n e.symm)
  have hs := Real.sqrt_pos.2 hp
  have h2 := Real.mul_self_sqrt hp.le
  refine ⟨_, hs, h2, (√(B n n))⁻¹ • n, N.smul_mem _ hN, ?_, by rw [smul_smul, mul_inv_cancel₀ hs.ne', one_smul]⟩
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
  rw [← h2]; field_simp
  simp [Real.sqrt_mul_self hs.le]

theorem Way.frame (w : Way B N R) {n0 : E} (h0 : n0 ∈ N) (h1 : B n0 n0 = 1) :
    (∀ n ∈ N, n = B n n0 • n0) ∨ ∃ n1 ∈ N, B n1 n1 = 1 ∧ B n0 n1 = 0 ∧ ∀ n ∈ N, n = B n n0 • n0 + B n n1 • n1 := by
  by_cases h : ∀ n ∈ N, n = B n n0 • n0
  · exact .inl h
  push Not at h
  obtain ⟨n, hn, hne⟩ := h
  obtain ⟨s, hs, -, n1, m1, u1, e⟩ := unit_ex w.pos w.df (N := N) (n := n - B n n0 • n0) (N.sub_mem hn (N.smul_mem _ h0))
    (sub_ne_zero.2 hne)
  have o : B n0 n1 = 0 := by
    have : B n0 (n - B n n0 • n0) = 0 := by rw [map_sub, map_smul, h1, w.sy n0 n]; simp
    rw [e, map_smul, smul_eq_mul] at this
    exact (mul_eq_zero.1 this).resolve_left hs.ne'
  have o' : B n1 n0 = 0 := (w.sy _ _).trans o
  refine .inr ⟨n1, m1, u1, o, fun k hk => ?_⟩
  have a0 : B n0 (k - (B k n0 • n0 + B k n1 • n1)) = 0 := by
    simp only [map_sub, map_add, map_smul, h1, o, w.sy n0 k, smul_eq_mul]; ring
  have a1 : B n1 (k - (B k n0 • n0 + B k n1 • n1)) = 0 := by
    simp only [map_sub, map_add, map_smul, u1, o', w.sy n1 k, smul_eq_mul]; ring
  rcases w.two n0 h0 n1 m1 _ (N.sub_mem hk (N.add_mem (N.smul_mem _ h0) (N.smul_mem _ m1))) o a0 a1 with h | h | h
  · rw [h] at h1; simp at h1
  · rw [h] at u1; simp at u1
  · exact sub_eq_zero.1 h

/-- the path never turns the plane over -/
theorem Way.turned (w : Way B N R) {n0 n1 : E} (h0 : n0 ∈ N) (h1 : n1 ∈ N) (u0 : B n0 n0 = 1) (u1 : B n1 n1 = 1)
    (o : B n0 n1 = 0) (sp : ∀ n ∈ N, n = B n n0 • n0 + B n n1 • n1) (t) :
    R t n0 = B (R t n0) n0 • n0 + B (R t n0) n1 • n1 ∧ R t n1 = -B (R t n0) n1 • n0 + B (R t n0) n0 • n1 ∧
      B (R t n0) n0 * B (R t n0) n0 + B (R t n0) n1 * B (R t n0) n1 = 1 := by
  have o' : B n1 n0 = 0 := (w.sy _ _).trans o
  have e0 := fun t => sp _ (w.keep t _ h0)
  have e1 := fun t => sp _ (w.keep t _ h1)
  have key : ∀ t, B (R t n0) n0 * B (R t n0) n0 + B (R t n0) n1 * B (R t n0) n1 = 1 ∧
      B (R t n1) n0 * B (R t n1) n0 + B (R t n1) n1 * B (R t n1) n1 = 1 ∧
      B (R t n0) n0 * B (R t n1) n0 + B (R t n0) n1 * B (R t n1) n1 = 0 := by
    intro t
    have i0 := w.iso t n0 n0
    have i1 := w.iso t n1 n1
    have i2 := w.iso t n0 n1
    rw [u0] at i0; rw [u1] at i1; rw [o] at i2
    have f : ∀ x y : E, x ∈ N → y ∈ N → B x y = B x n0 * B y n0 + B x n1 * B y n1 := fun x y hx hy => by
      conv_lhs => rw [sp y hy]
      simp only [map_add, map_smul, smul_eq_mul]; ring
    exact ⟨(f _ _ (w.keep t _ h0) (w.keep t _ h0)).symm.trans i0, (f _ _ (w.keep t _ h1) (w.keep t _ h1)).symm.trans i1,
      (f _ _ (w.keep t _ h0) (w.keep t _ h1)).symm.trans i2⟩
  let d : unitInterval → ℝ := fun t => B (R t n0) n0 * B (R t n1) n1 - B (R t n0) n1 * B (R t n1) n0
  have hd : Continuous d := ((w.cont n0 n0).mul (w.cont n1 n1)).sub ((w.cont n0 n1).mul (w.cont n1 n0))
  have d2 : ∀ t, d t * d t = 1 := fun t => by
    obtain ⟨k1, k2, k3⟩ := key t
    simp only [d]
    linear_combination (B (R t n1) n0 * B (R t n1) n0 + B (R t n1) n1 * B (R t n1) n1) * k1 + k2 -
      (B (R t n0) n0 * B (R t n1) n0 + B (R t n0) n1 * B (R t n1) n1) * k3
  have d0 : d 0 = 1 := by simp only [d, w.start, u0, u1, o, o']; norm_num
  have dt : d t = 1 := by
    rcases mul_self_eq_one_iff.1 (d2 t) with h | h
    · exact h
    obtain ⟨s, hs⟩ := mem_range_of_exists_le_of_exists_ge hd ⟨t, by rw [h]; norm_num⟩ ⟨0, by rw [d0]; norm_num⟩ (c := (0 : ℝ))
    have := d2 s; rw [hs] at this; norm_num at this
  obtain ⟨k1, k2, k3⟩ := key t
  simp only [d] at dt
  have f1 : B (R t n1) n1 = B (R t n0) n0 := by
    linear_combination -B (R t n1) n1 * k1 + B (R t n0) n0 * dt + B (R t n0) n1 * k3
  have f0 : B (R t n1) n0 = -B (R t n0) n1 := by
    linear_combination -B (R t n1) n0 * k1 - B (R t n0) n1 * dt + B (R t n0) n0 * k3
  exact ⟨e0 t, by rw [← f0, ← f1]; exact e1 t, k1⟩

/-- if one direction of the plane stays, the plane stays -/
theorem Way.still (w : Way B N R) {t} {n : E} (hn : n ∈ N) (h : n ≠ 0) (hR : R t n = n) : ∀ m ∈ N, R t m = m := by
  obtain ⟨s, hs, -, n0, h0, u0, rfl⟩ := unit_ex w.pos w.df hn h
  have hR : R t n0 = n0 := by
    rw [map_smul] at hR; exact smul_right_injective _ hs.ne' hR
  intro m hm
  rcases w.frame h0 u0 with g | ⟨n1, h1, u1, o, sp⟩
  · rw [g m hm, map_smul, hR]
  · obtain ⟨-, e, -⟩ := w.turned h0 h1 u0 u1 o sp t
    rw [hR, u0, o, neg_zero, zero_smul, zero_add, one_smul] at e
    rw [sp m hm, map_add, map_smul, map_smul, hR, e]

/-- a path that ends in the half turn contains, with its inverses, every turn of the plane -/
theorem Way.all (w : Way B N R) {t1} (hR : ∀ n ∈ N, R t1 n = -n) {ν κ : E} (hν : ν ∈ N) (hκ : κ ∈ N)
    (h : B ν ν = B κ κ) : ∃ t, R t ν = κ ∨ (R t).symm ν = κ := by
  by_cases z : ν = 0
  · subst z
    have : κ = 0 := w.df _ (by rw [← h]; simp)
    exact ⟨0, .inl (by rw [this, map_zero])⟩
  obtain ⟨s, hs, s2, n0, h0, u0, rfl⟩ := unit_ex w.pos w.df hν z
  rw [← s2] at h
  rcases w.frame h0 u0 with g | ⟨n1, h1, u1, o, sp⟩
  · have e := g κ hκ
    set x := B κ n0
    rw [e] at h
    simp only [map_smul, LinearMap.smul_apply, u0, smul_eq_mul, mul_one] at h
    rcases mul_self_eq_mul_self_iff.1 h with k | k
    · exact ⟨0, .inl (by rw [w.start, e, k])⟩
    · exact ⟨t1, .inl (by rw [hR _ hν, e, k, neg_smul, neg_neg])⟩
  have o' : B n1 n0 = 0 := (w.sy _ _).trans o
  have e := sp κ hκ
  set x := B κ n0
  set y := B κ n1
  rw [e] at h
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, u0, u1, o, o', smul_eq_mul] at h
  have hc := w.cont n0 n0
  obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge hc (c := x / s)
    ⟨t1, by rw [hR _ h0, map_neg, LinearMap.neg_apply, u0, le_div_iff₀ hs]; nlinarith [mul_self_nonneg y]⟩
    ⟨0, by rw [w.start, u0, div_le_one hs]; nlinarith [mul_self_nonneg y]⟩
  obtain ⟨a0, a1, a2⟩ := w.turned h0 h1 u0 u1 o sp t
  simp only at ht
  rw [ht] at a0 a1 a2
  set σ := B (R t n0) n1
  have hx : s * (x / s) = x := mul_div_cancel₀ _ hs.ne'
  have hσ : (s * σ) * (s * σ) = y * y := by
    linear_combination s * s * a2 + h - (s * (x / s) + x) * hx
  refine ⟨t, ?_⟩
  rcases mul_self_eq_mul_self_iff.1 hσ with k | k
  · left; rw [map_smul, a0, smul_add, smul_smul, smul_smul, hx, k, ← e]
  · right
    rw [LinearEquiv.symm_apply_eq, e, map_add, map_smul, map_smul, a0, a1]
    have c0 : x * (x / s) - y * σ = s := by
      have : y = -(s * σ) := by linarith
      rw [this]; linear_combination s * a2 - (x / s) * hx
    have c1 : x * σ + y * (x / s) = 0 := by
      have : y = -(s * σ) := by linarith
      rw [this]; linear_combination -σ * hx
    calc s • n0 = (x * (x / s) - y * σ) • n0 + (x * σ + y * (x / s)) • n1 := by rw [c0, c1]; simp
      _ = _ := by module
end Plane


/-! ### Bodies of states -/
section body
variable {W : World}

theorem inner_pt {m x : W.V} (hm : m ∈ W.K) (h : ¬ W.Sharp m) (hx : x ∈ W.K) :
    ∃ y ∈ W.K, ∃ s t : ℝ, 0 < s ∧ 0 < t ∧ s + t = 1 ∧ s • x + t • y = m := by
  by_contra h'
  refine h ⟨hm, mem_frontier_of_stop hm hx fun ε hε hy => h' ⟨_, hy, ε / (1 + ε), 1 / (1 + ε), by positivity,
    by positivity, by field_simp; ring, ?_⟩⟩
  have : (1 + ε) ≠ 0 := by positivity
  match_scalars <;> field_simp <;> ring

theorem cont2 {E T : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace T]
    (B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ) {f g : T → E} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun t => B (f t) (g t) := by
  let B' : E →L[ℝ] E →L[ℝ] ℝ :=
    ((LinearMap.toContinuousLinearMap (𝕜 := ℝ) (E := E) (F' := ℝ)).toLinearMap ∘ₗ B).toContinuousLinearMap
  exact (B'.continuous.comp hf).clm_apply hg

/-- the point of `A` nearest to a fixed point stays under all isometries that keep `A` -/
theorem near_fix {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    {B : E →ₗ[ℝ] E →ₗ[ℝ] ℝ} (sy : ∀ x y, B x y = B y x) (pos : ∀ x, 0 ≤ B x x) (df : ∀ x, B x x = 0 → x = 0)
    {A : Set E} (hA : IsCompact A) (hv : Convex ℝ A) (hn : A.Nonempty) (c : E) :
    ∃ p ∈ A, ∀ L : E ≃ₗ[ℝ] E, L c = c → (∀ x y, B (L x) (L y) = B x y) → (∀ y ∈ A, L y ∈ A) → L p = p := by
  obtain ⟨p, hp, hm⟩ := hA.exists_isMinOn hn
    (cont2 B (continuous_id.sub continuous_const : Continuous fun y : E => y - c)
      (continuous_id.sub continuous_const : Continuous fun y : E => y - c)).continuousOn
  refine ⟨p, hp, fun L hc hB hL => ?_⟩
  have h1 : B (L p - c) (L p - c) = B (p - c) (p - c) := by
    rw [← hB (p - c) (p - c), map_sub L, hc]
  have h2 : B (p - c) (p - c) ≤ B ((1/2 : ℝ) • p + (1/2 : ℝ) • L p - c) ((1/2 : ℝ) • p + (1/2 : ℝ) • L p - c) :=
    hm (hv hp (hL p hp) (by norm_num) (by norm_num) (by norm_num))
  refine sub_eq_zero.1 (df _ (le_antisymm ?_ (pos _)))
  have e : (1/2 : ℝ) • p + (1/2 : ℝ) • L p - c = (1/2 : ℝ) • (p - c) + (1/2 : ℝ) • (L p - c) := by module
  have e' : L p - p = (L p - c) - (p - c) := by abel
  rw [e] at h2; rw [e']
  generalize L p - c = x at *
  generalize p - c = y at *
  have := sy x y
  simp only [map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply, LinearMap.smul_apply, smul_eq_mul]
    at h2 ⊢
  linarith

/-- **The heart.** A body with more than one state has a state, not extreme, that every symmetry keeps. -/
theorem heart {a a' m : W.V} (ha : a ∈ W.K) (ha' : a' ∈ W.K) (ne : a ≠ a') (hm : m ∈ W.K) (hs : ¬ W.Sharp m) :
    ∃ c ∈ W.K, c ∉ W.K.extremePoints ℝ ∧ ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → L c = c := by
  obtain ⟨B, sy, pos, df, hi⟩ := Pair.exists_form (W := W) W.cell
  have hin : m ∈ intrinsicInterior ℝ W.K := by
    by_contra h
    exact hs ⟨hm, by rw [← intrinsicClosure_sdiff_intrinsicInterior]; exact ⟨subset_intrinsicClosure hm, h⟩⟩
  obtain ⟨y, hy, rfl⟩ := mem_intrinsicInterior.1 hin
  let γ : ℝ × W.K × W.K → affineSpan ℝ W.K := fun q =>
    ⟨q.1 • ((q.2.1 : W.V) -ᵥ (q.2.2 : W.V)) +ᵥ (y : W.V), AffineSubspace.smul_vsub_vadd_mem _ _
      (subset_affineSpan ℝ _ q.2.1.2) (subset_affineSpan ℝ _ q.2.2.2) y.2⟩
  have hγ : Continuous γ := by
    refine Continuous.subtype_mk ?_ _
    simp only [vsub_eq_sub, vadd_eq_add]; fun_prop
  let U : Set (affineSpan ℝ W.K) := interior ((↑) ⁻¹' W.K)
  have hopen : IsOpen (γ ⁻¹' U) := isOpen_interior.preimage hγ
  haveI : CompactSpace W.K := isCompact_iff_compactSpace.1 (W.Ω_compact _)
  have ev := (isCompact_univ (X := W.K × W.K)).eventually_forall_of_forall_eventually (x₀ := (0 : ℝ))
    (P := fun r q => γ (r, q) ∈ U) fun q _ => by
      have h0 : γ (0, q) ∈ U := by
        have : γ (0, q) = y := Subtype.ext (by simp [γ])
        rw [this]; exact hy
      exact hopen.mem_nhds (x := ((0 : ℝ), q)) h0
  obtain ⟨ε, hε, hr⟩ := Metric.eventually_nhds_iff.1 ev
  have hr := hr (y := ε / 2) (by rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]; linarith)
  set r := ε / 2
  have r0 : 0 < r := by positivity
  have hr : ∀ x ∈ W.K, ∀ x' ∈ W.K, r • (x - x') + (y : W.V) ∈ W.K := fun x hx x' hx' =>
    interior_subset (s := ((↑) ⁻¹' W.K : Set (affineSpan ℝ W.K))) (hr (⟨x, hx⟩, ⟨x', hx'⟩) trivial)
  let A : Set W.V := {z | ∀ x ∈ W.K, ∀ x' ∈ W.K, r • (x - x') + z ∈ W.K}
  have AK : A ⊆ W.K := fun z hz => by have := hz a ha a ha; simpa using this
  have cl : IsClosed A := by
    simp only [A, Set.ofPred_forall]
    exact isClosed_iInter fun x => isClosed_iInter fun _ => isClosed_iInter fun x' => isClosed_iInter fun _ =>
      (W.Ω_compact _).isClosed.preimage (continuous_const.add continuous_id)
  have cv : Convex ℝ A := fun z hz z' hz' s t hs ht hst x hx x' hx' => by
    have := W.Ω_convex _ (hz x hx x' hx') (hz' x hx x' hx') hs ht hst
    have e : r • (x - x') + (s • z + t • z') = s • (r • (x - x') + z) + t • (r • (x - x') + z') := by
      have : t = 1 - s := by linarith
      rw [this]; module
    rw [e]; exact this
  -- a vector that all symmetries keep
  have hinj : Function.Injective B := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx; exact df x (by rw [hx]; rfl)
  obtain ⟨c0, h0⟩ : ∃ c0, B c0 = W.u W.cell :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq (K := ℝ) (V := W.V)).symm).1 hinj _
  obtain ⟨p, hp, hf⟩ := near_fix sy pos df ((W.Ω_compact _).of_isClosed_subset cl AK) cv ⟨y, hr⟩ c0
  refine ⟨p, AK hp, fun hx => ?_, fun L hL => hf L ?_ (hi L hL) fun z hz x hx x' hx' => ?_⟩
  · have h1 := hp a ha a' ha'
    have h2 := hp a' ha' a ha
    have := (mem_extremePoints.1 hx).2 _ h1 _ h2 ⟨1/2, 1/2, by norm_num, by norm_num, by norm_num, by module⟩
    have h3 : r • (a - a') = 0 := by simpa using this.1
    exact ne (sub_eq_zero.1 ((smul_eq_zero.1 h3).resolve_left r0.ne'))
  · refine hinj (LinearMap.ext fun x => ?_)
    obtain ⟨z, rfl⟩ := L.surjective x
    rw [hi L hL, h0, u_sym hL]
  · obtain ⟨x, rfl⟩ := L.surjective x
    obtain ⟨x', rfl⟩ := L.surjective x'
    rw [← map_sub, ← map_smul, ← map_add, hL]
    exact hz x ((hL x).1 hx) x' ((hL x').1 hx')

/-- a scalar product that all symmetries keep and in which `u` is the height along the heart -/
theorem good_form {c : W.V} (hc : W.u _ c = 1) (fx : ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → L c = c) :
    ∃ B : W.V →ₗ[ℝ] W.V →ₗ[ℝ] ℝ, (∀ x y, B x y = B y x) ∧ (∀ x, 0 ≤ B x x) ∧ (∀ x, B x x = 0 → x = 0) ∧
      (∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → ∀ x y, B (L x) (L y) = B x y) ∧ ∀ x, B c x = W.u _ x := by
  obtain ⟨B, sy, pos, df, hi⟩ := Pair.exists_form (W := W) W.cell
  let q : W.V →ₗ[ℝ] W.V := LinearMap.id - (W.u _).smulRight c
  have hq : ∀ x, q x = x - W.u _ x • c := fun x => rfl
  let B' : W.V →ₗ[ℝ] W.V →ₗ[ℝ] ℝ := B.compl₁₂ q q + (LinearMap.mul ℝ ℝ).compl₁₂ (W.u _) (W.u _)
  have hB : ∀ x y, B' x y = B (q x) (q y) + W.u _ x * W.u _ y := fun x y => rfl
  refine ⟨B', fun x y => ?_, fun x => ?_, fun x h => ?_, fun L hL x y => ?_, fun x => ?_⟩
  · rw [hB, hB, sy, mul_comm]
  · rw [hB]; exact add_nonneg (pos _) (mul_self_nonneg _)
  · rw [hB] at h
    have h1 := pos (q x)
    have h2 := mul_self_nonneg (W.u _ x)
    have h3 := df _ (le_antisymm (by linarith) h1)
    have h4 : W.u _ x = 0 := mul_self_eq_zero.1 (le_antisymm (by linarith) h2)
    rw [hq, h4, zero_smul, sub_zero] at h3; exact h3
  · have : ∀ x, q (L x) = L (q x) := fun x => by rw [hq, hq, u_sym hL, map_sub, map_smul, fx L hL]
    rw [hB, hB, this, this, hi L hL, u_sym hL, u_sym hL]
  · have : q c = 0 := by rw [hq, hc, one_smul, sub_self]
    rw [hB, this, map_zero, hc, one_mul]; simp

theorem ext_sym (L : W.V ≃ₗ[ℝ] W.V) (hL : ∀ x, L x ∈ W.K ↔ x ∈ W.K) {k : W.V} (hk : k ∈ W.K.extremePoints ℝ) :
    L k ∈ W.K.extremePoints ℝ := by
  rw [mem_extremePoints] at hk ⊢
  refine ⟨(hL k).2 hk.1, fun x hx y hy h => ?_⟩
  obtain ⟨x, rfl⟩ := L.surjective x
  obtain ⟨y, rfl⟩ := L.surjective y
  obtain ⟨s, t, hs, ht, hst, h⟩ := h
  have := hk.2 x ((hL x).1 hx) y ((hL y).1 hy) ⟨s, t, hs, ht, hst, L.injective (by simpa using h)⟩
  rw [this.1, this.2]; exact ⟨rfl, rfl⟩

theorem sharp_ext {a a' k : W.V} (ha : a ∈ W.K) (ha' : a' ∈ W.K) (ne : a ≠ a') (hk : k ∈ W.K.extremePoints ℝ) :
    W.Sharp k := by
  by_contra h
  have key : ∀ x ∈ W.K, x = k := fun x hx => by
    obtain ⟨y, hy, s, t, hs, ht, hst, e⟩ := inner_pt hk.1 h hx
    exact ((mem_extremePoints.1 hk).2 x hx y hy ⟨s, t, hs, ht, hst, e⟩).1
  exact ne ((key a ha).trans (key a' ha').symm)

/-- on a ray that starts in the body there is only one extreme state besides the start -/
theorem ray_one {o v : W.V} (ho : o ∈ W.K) {s : ℝ} (hs : 0 < s) (hv : v ≠ 0) (h1 : o + v ∈ W.K.extremePoints ℝ)
    (h2 : o + s • v ∈ W.K.extremePoints ℝ) : s = 1 := by
  rcases lt_trichotomy s 1 with h | h | h
  · have := (mem_extremePoints.1 h2).2 o ho _ h1.1 ⟨1 - s, s, by linarith, hs, by ring, by module⟩
    have e : v = s • v := by simpa using this.2
    have e : (1 - s) • v = 0 := by rw [sub_smul, one_smul, ← e, sub_self]
    exact absurd ((smul_eq_zero.1 e).resolve_left (by linarith)) hv
  · exact h
  · have := (mem_extremePoints.1 h1).2 o ho _ h2.1 ⟨1 - 1/s, 1/s, by rw [sub_pos, div_lt_one hs]; exact h, by positivity,
      by ring, by match_scalars <;> field_simp <;> ring⟩
    exact absurd (by simpa using this.1 : v = 0) hv

/-- at most two extreme states lie on a line -/
theorem line_two {c d : W.V} (hd : d ≠ 0) {s1 s2 s3 : ℝ} (h1 : c + s1 • d ∈ W.K.extremePoints ℝ)
    (h2 : c + s2 • d ∈ W.K.extremePoints ℝ) (h3 : c + s3 • d ∈ W.K.extremePoints ℝ) : s1 = s2 ∨ s1 = s3 ∨ s2 = s3 := by
  have key : ∀ {s1 s2 s3 : ℝ}, c + s1 • d ∈ W.K.extremePoints ℝ → c + s2 • d ∈ W.K.extremePoints ℝ →
      c + s3 • d ∈ W.K.extremePoints ℝ → s1 < s2 → s2 < s3 → False := by
    intro s1 s2 s3 h1 h2 h3 h h'
    have h0 : s3 - s1 ≠ 0 := by linarith
    have := (mem_extremePoints.1 h2).2 _ h1.1 _ h3.1 ⟨(s3 - s2) / (s3 - s1), (s2 - s1) / (s3 - s1),
      div_pos (by linarith) (by linarith), div_pos (by linarith) (by linarith), by field_simp; ring, by
        match_scalars <;> field_simp <;> ring⟩
    have e : (s1 - s2) • d = 0 := by
      have := sub_eq_zero.2 this.1
      rw [← this]; module
    exact hd ((smul_eq_zero.1 e).resolve_left (by linarith))
  by_contra hne
  push Not at hne
  obtain ⟨n1, n2, n3⟩ := hne
  rcases lt_or_gt_of_ne n1 with h | h <;> rcases lt_or_gt_of_ne n2 with h' | h' <;> rcases lt_or_gt_of_ne n3 with h'' | h''
  · exact key h1 h2 h3 h h''
  · exact key h1 h3 h2 h' h''
  · linarith
  · exact key h3 h1 h2 h' h
  · exact key h2 h1 h3 h h'
  · linarith
  · exact key h2 h3 h1 h'' h'
  · exact key h3 h2 h1 h'' h

/-- the far end of the line from `w` through `c` -/
theorem far {w c : W.V} (hw : w ∈ W.K) (hc : c ∈ W.K) (ne : c ≠ w) {B : W.V →ₗ[ℝ] W.V →ₗ[ℝ] ℝ}
    (pos : ∀ x, 0 ≤ B x x) (df : ∀ x, B x x = 0 → x = 0) :
    ∃ s : ℝ, 0 < s ∧ W.Sharp (w + s • (c - w)) := by
  set d := c - w
  have hd : d ≠ 0 := sub_ne_zero.2 ne
  have h0 : 0 < B d d := lt_of_le_of_ne (pos d) fun e => hd (df d e.symm)
  let S : Set ℝ := {s | w + s • d ∈ W.K}
  have cS : IsClosed S := (W.Ω_compact _).isClosed.preimage (by fun_prop)
  have hl : Continuous fun y : W.V => (B d d)⁻¹ * B d (y - w) :=
    continuous_const.mul (cont2 B continuous_const (continuous_id.sub continuous_const))
  have sub : S ⊆ (fun y : W.V => (B d d)⁻¹ * B d (y - w)) '' W.K := fun s hs => ⟨_, hs, by
    simp only [add_sub_cancel_left, map_smul, smul_eq_mul]; field_simp⟩
  have one : (1 : ℝ) ∈ S := by change w + (1 : ℝ) • d ∈ W.K; rw [one_smul, add_sub_cancel]; exact hc
  obtain ⟨s, hs, hm⟩ := (((W.Ω_compact _).image hl).of_isClosed_subset cS sub).exists_isMaxOn ⟨1, one⟩ continuousOn_id
  have s1 : (1 : ℝ) ≤ s := hm one
  refine ⟨s, by linarith, hs, mem_frontier_of_stop hs hw fun ε hε h => ?_⟩
  have : s + ε * s ∈ S := by
    change w + (s + ε * s) • d ∈ W.K
    convert h using 1; module
  have : s + ε * s ≤ s := hm this
  nlinarith

/-- three perpendicular directions and one more don't fit into three numbers -/
theorem two_perp (h3 : finrank ℝ W.V0 ≤ 3) {B : W.V →ₗ[ℝ] W.V →ₗ[ℝ] ℝ} (sy : ∀ x y, B x y = B y x)
    (df : ∀ x, B x x = 0 → x = 0) (φ : W.V →ₗ[ℝ] ℝ) {v : W.V} (hv : W.u _ v = 0) (hφ : φ v ≠ 0) :
    ∀ x ∈ LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker φ, ∀ y ∈ LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker φ,
      ∀ z ∈ LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker φ,
      B x y = 0 → B x z = 0 → B y z = 0 → x = 0 ∨ y = 0 ∨ z = 0 := by
  rintro x ⟨hx, hx'⟩ y ⟨hy, hy'⟩ z ⟨hz, hz'⟩ xy xz yz
  rw [SetLike.mem_coe, LinearMap.mem_ker] at hx hx' hy hy' hz hz'
  by_contra hne
  push Not at hne
  obtain ⟨n1, n2, n3⟩ := hne
  let g : Fin 4 → W.V0 := ![⟨x, hx⟩, ⟨y, hy⟩, ⟨z, hz⟩, ⟨v, hv⟩]
  have li : LinearIndependent ℝ g := by
    rw [Fintype.linearIndependent_iff]
    intro k hk
    have hk := congrArg Subtype.val hk
    simp only [Fin.sum_univ_four, g] at hk
    have hk : k 0 • x + k 1 • y + k 2 • z + k 3 • v = 0 := hk
    have k3 : k 3 = 0 := by
      have := congrArg φ hk
      simp only [map_add, map_smul, hx', hy', hz', smul_eq_mul, map_zero] at this
      exact (mul_eq_zero.1 (by linarith : k 3 * φ v = 0)).resolve_right hφ
    rw [k3, zero_smul, add_zero] at hk
    have f : ∀ {q : W.V}, q ≠ 0 → ∀ {r : ℝ}, r * B q q = 0 → r = 0 := fun hq r h =>
      (mul_eq_zero.1 h).resolve_right fun h => hq (df _ h)
    have k0 : k 0 = 0 := f n1 (by
      have := congrArg (B x) hk
      simpa only [map_add, map_smul, xy, xz, smul_eq_mul, map_zero, mul_zero, add_zero] using this)
    have k1 : k 1 = 0 := f n2 (by
      have := congrArg (B y) hk
      simpa only [map_add, map_smul, (sy y x).trans xy, yz, smul_eq_mul, map_zero, mul_zero, add_zero, zero_add] using this)
    have k2 : k 2 = 0 := f n3 (by
      have := congrArg (B z) hk
      simpa only [map_add, map_smul, (sy z x).trans xz, (sy z y).trans yz, smul_eq_mul, map_zero, mul_zero, zero_add]
        using this)
    intro i; fin_cases i; exacts [k0, k1, k2, k3]
  have := li.fintype_card_le_finrank
  rw [Fintype.card_fin] at this
  omega
end body


/-! ### Slices of a contact -/
section slices
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {W : World} {Z : W.Labels}

theorem zero_of {a a' : W.V} (ha : a ∈ W.K) (ha' : a' ∈ W.K) (hs : ¬ W.Sharp ((1/2 : ℝ) • a + (1/2 : ℝ) • a'))
    (φ : W.V →ₗ[ℝ] ℝ) (pos : ∀ x ∈ W.K, 0 ≤ φ x) (h : φ a = 0) (h' : φ a' = 0) : ∀ x ∈ W.K, φ x = 0 := by
  intro x hx
  obtain ⟨y, hy, s, t, s0, t0, -, e⟩ := inner_pt (W.Ω_convex _ ha ha' (by norm_num) (by norm_num) (by norm_num)) hs hx
  have := congrArg φ e
  simp only [map_add, map_smul, h, h', smul_eq_mul] at this
  nlinarith [pos x hx, mul_nonneg t0.le (pos y hy), mul_nonneg s0.le (pos x hx)]

theorem through {a a' z : W.V} (ha : a ∈ W.K) (ha' : a' ∈ W.K) (hs : ¬ W.Sharp ((1/2 : ℝ) • a + (1/2 : ℝ) • a'))
    (f : W.V →ₗ[ℝ] W.V) (fK : ∀ x ∈ W.K, f x ∈ W.K) (hz : z ∈ W.K.extremePoints ℝ) (h : f a = z) (h' : f a' = z) :
    ∀ x ∈ W.K, f x = z := by
  intro x hx
  obtain ⟨y, hy, s, t, s0, t0, st, e⟩ := inner_pt (W.Ω_convex _ ha ha' (by norm_num) (by norm_num) (by norm_num)) hs hx
  have := congrArg f e
  simp only [map_add, map_smul, h, h'] at this
  exact ((mem_extremePoints.1 hz).2 _ (fK x hx) _ (fK y hy) ⟨s, t, s0, t0, st, this.trans (by module)⟩).1

/-- a contact that keeps the chances of `e` acts on the recorder as a law of one cell, while the cell is in a
state of certainty -/
theorem law_slice (hU : W.Unlinked) {e : W.Read W.cell} {b : W.V} (hb : W.Sharp b)
    (only : ∀ x ∈ W.K, W.val e x = W.val e b → x = b) (C : W.Contact) (hC : Coherent Z C)
    (hk : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val e (W.condR (W.one _) (C.g x)) = W.val e (W.condR (W.one _) x)) :
    ∃ T : Law Z .leaf, ∀ y : W.V, C.g (W.prod b y) = W.prod b ((T.L0 : W.V ≃ₗ[ℝ] W.V) y) := by
  have hk' : ∀ x ∈ W.Ω (W.comp W.cell W.cell),
      W.val e (W.condR (W.one _) (C.g.symm x)) = W.val e (W.condR (W.one _) x) := fun x hx => by
    have := hk (C.g.symm x) (by rw [← C.g_mem, LinearEquiv.apply_symm_apply]; exact hx)
    rw [LinearEquiv.apply_symm_apply] at this; exact this.symm
  have spl : ∀ z ∈ W.Ω (W.comp W.cell W.cell), W.val e (W.condR (W.one _) z) = W.val e b →
      ∃ σ ∈ W.K, z = W.prod b σ := fun z hz h => hU.left hz hb (only _ (W.condR_one_mem hz) h)
  let M : Law Z .two := (Law.ofContact C hC).conj (Equiv.sumComm _ _)
  have M0 : ∀ z, M.L0 z = Z.com .leaf .leaf (C.g (Z.com .leaf .leaf z)) := fun z => rfl
  have M1 : ∀ z, M.inv.L0 z = Z.com .leaf .leaf (C.g.symm (Z.com .leaf .leaf z)) := fun z =>
    (LinearEquiv.symm_apply_eq _).2 (by rw [M0, Z.com_com, LinearEquiv.apply_symm_apply, Z.com_com])
  have cp : ∀ x y : W.V, Z.com .leaf .leaf (W.prod x y) = W.prod y x := fun x y =>
    Z.com_prod (s := .leaf) (t := .leaf) x y
  obtain ⟨D, hD, -⟩ := Law.drop (M := M) (b := .leaf) (c := .leaf) (Rigid.sharp hU hb) (Rigid.sharp hU hb)
    (fun y hy => by
      have hm := W.prod_mem hb.1 hy
      obtain ⟨σ, hσ, h⟩ := spl _ ((C.g_mem _).2 hm) (by rw [hk _ hm]; exact congrArg _ (margL_prod b hy))
      refine (congrArg _ (?_ : _ = W.prod σ b)).trans (margR_prod hσ b)
      rw [M0]; refine (congrArg (fun q => Z.com .leaf .leaf (C.g q)) (cp y b)).trans ?_
      exact (congrArg _ h).trans (cp b σ))
    (fun y hy => by
      have hm := W.prod_mem hb.1 hy
      obtain ⟨σ, hσ, h⟩ := spl _ ((by rw [← C.g_mem, LinearEquiv.apply_symm_apply]; exact hm : C.g.symm (W.prod b y) ∈ _))
        (by rw [hk' _ hm]; exact congrArg _ (margL_prod b hy))
      refine (congrArg _ (?_ : _ = W.prod σ b)).trans (margR_prod hσ b)
      rw [M1]; refine (congrArg (fun q => Z.com .leaf .leaf (C.g.symm q)) (cp y b)).trans ?_
      exact (congrArg _ h).trans (cp b σ))
  refine ⟨D, fun y => ?_⟩
  have h := hD y
  rw [M0] at h
  have h := congrArg (Z.com .leaf .leaf) h
  rw [Z.com_com] at h
  refine (congrArg C.g (cp y b)).symm.trans (h.trans (cp _ _))

/-- a perfect record leaves the cell in a mixture of the two states of certainty -/
theorem perfect {e f : W.Read W.cell} {a a' : W.V} (ha : a ∈ W.K) (ha' : a' ∈ W.K)
    (hs : ¬ W.Sharp ((1/2 : ℝ) • a + (1/2 : ℝ) • a')) (yes : W.val e a = 1) (no : W.val e a' = 0)
    (yes_only : ∀ x ∈ W.K, W.val e x = 1 → x = a) (no_only : ∀ x ∈ W.K, W.val e x = 0 → x = a') (C : W.Contact)
    (hk : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val e (W.condR (W.one _) (C.g x)) = W.val e (W.condR (W.one _) x))
    {y s s' : W.V} (hy : y ∈ W.K) (h1 : C.g (W.prod a y) = W.prod a s) (h2 : C.g (W.prod a' y) = W.prod a' s')
    (f1 : W.val f s = 1) (f2 : W.val f s' = 0) (us : W.u _ s = 1) (x : W.V) :
    W.condR (W.one _) (C.g (W.prod x y)) = W.val e x • a + (W.u _ x - W.val e x) • a' := by
  let Φ : W.V →ₗ[ℝ] W.P := C.g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip y
  have hΦ : ∀ x ∈ W.K, Φ x ∈ W.Ω (W.comp W.cell W.cell) := fun x hx => (C.g_mem _).2 (W.prod_mem hx hy)
  have pos : ∀ (p q : W.Read W.cell), ∀ x ∈ W.K, 0 ≤ (W.val p ∘ₗ W.condR q ∘ₗ Φ) x := fun p q x hx => by
    change 0 ≤ W.val p (W.condR q (Φ x))
    rw [← W.val_joint]; exact W.val_nonneg _ (hΦ x hx)
  have e1 : Φ a = W.prod a s := h1
  have e2 : Φ a' = W.prod a' s' := h2
  have z1 := zero_of ha ha' hs (W.val (W.compl e) ∘ₗ W.condR f ∘ₗ Φ) (pos _ _)
    (by change W.val (W.compl e) (W.condR f (Φ a)) = 0
        rw [e1, W.condR_prod, W.val_compl, f1, one_smul, LinearMap.sub_apply, yes, W.Ω_unit ha, sub_self])
    (by change W.val (W.compl e) (W.condR f (Φ a')) = 0
        rw [e2, W.condR_prod, f2, zero_smul, map_zero])
  have z2 := zero_of ha ha' hs (W.val e ∘ₗ W.condR (W.compl f) ∘ₗ Φ) (pos _ _)
    (by change W.val e (W.condR (W.compl f) (Φ a)) = 0
        rw [e1, W.condR_prod, W.val_compl, LinearMap.sub_apply, f1, us, sub_self, zero_smul, map_zero])
    (by change W.val e (W.condR (W.compl f) (Φ a')) = 0
        rw [e2, W.condR_prod, map_smul, no, smul_zero])
  refine LinearMap.congr_fun (ext_states (f := W.condR (W.one _) ∘ₗ Φ)
    (g := (W.val e).smulRight a + (W.u _ - W.val e).smulRight a') fun x hx => ?_) x
  change W.condR (W.one _) (Φ x) = W.val e x • a + (W.u _ x - W.val e x) • a'
  have c1 : W.val (W.compl e) (W.condR f (Φ x)) = 0 := z1 x hx
  have c2 : W.val e (W.condR (W.compl f) (Φ x)) = 0 := z2 x hx
  obtain ⟨p, -, y1, hy1, k1⟩ := W.condR_mem f (hΦ x hx)
  obtain ⟨q, -, y2, hy2, k2⟩ := W.condR_mem (W.compl f) (hΦ x hx)
  have k1 : W.condR f (Φ x) = p • a := by
    rw [k1, W.val_compl, LinearMap.sub_apply, map_smul, map_smul, W.Ω_unit hy1, ← smul_sub, smul_eq_mul] at c1
    rcases mul_eq_zero.1 c1 with h | h
    · rw [k1, h, zero_smul, zero_smul]
    · rw [k1, yes_only y1 hy1 (by linarith)]
  have k2 : W.condR (W.compl f) (Φ x) = q • a' := by
    rw [k2, map_smul, smul_eq_mul] at c2
    rcases mul_eq_zero.1 c2 with h | h
    · rw [k2, h, zero_smul, zero_smul]
    · rw [k2, no_only y2 hy2 h]
  have k : W.condR (W.one _) (Φ x) = p • a + q • a' := by
    rw [← k1, ← k2, W.condR_compl]; abel
  have k3 : W.val e (W.condR (W.one _) (Φ x)) = W.val e x :=
    (hk _ (W.prod_mem hx hy)).trans (congrArg _ (margL_prod x hy))
  have k4 := W.Ω_unit (W.condR_one_mem (hΦ x hx))
  rw [k] at k3 k4
  simp only [map_add, map_smul, yes, no, W.Ω_unit ha, W.Ω_unit ha', smul_eq_mul, mul_one, mul_zero, add_zero] at k3 k4
  rw [k, W.Ω_unit hx, ← k3, show q = 1 - p by linarith]
end slices

/-! ### Two gradual turns connect all extreme states -/
section connect
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {W : World} {Z : W.Labels}

/-- `H` turns gradually about the axis of `e` and ends in the half turn. `V` turns gradually about the axis of
`w`, and something moves. Then laws take `a` to every extreme state. -/
theorem connect (h3 : finrank ℝ W.V0 ≤ 3) {e : W.Read W.cell} {a a' c w : W.V} (ha : a ∈ W.K.extremePoints ℝ)
    (ha' : a' ∈ W.K.extremePoints ℝ) (yes : W.val e a = 1) (no : W.val e a' = 0)
    (yes_only : ∀ x ∈ W.K, W.val e x = 1 → x = a) (no_only : ∀ x ∈ W.K, W.val e x = 0 → x = a')
    (hc : c ∈ W.K) (hx : c ∉ W.K.extremePoints ℝ)
    (fx : ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → L c = c)
    {B : W.V →ₗ[ℝ] W.V →ₗ[ℝ] ℝ} (sy : ∀ x y, B x y = B y x) (pos : ∀ x, 0 ≤ B x x) (df : ∀ x, B x x = 0 → x = 0)
    (hi : ∀ L : W.V ≃ₗ[ℝ] W.V, (∀ x, L x ∈ W.K ↔ x ∈ W.K) → ∀ x y, B (L x) (L y) = B x y)
    (hBc : ∀ x, B c x = W.u _ x) (hw : w ∈ W.K.extremePoints ℝ) (wa : w ≠ a) (wa' : w ≠ a')
    (H V : unitInterval → Law Z .leaf)
    (Ha : ∀ t, ((H t).L0 : W.V ≃ₗ[ℝ] W.V) a = a) (Ha' : ∀ t, ((H t).L0 : W.V ≃ₗ[ℝ] W.V) a' = a')
    (He : ∀ t (x : W.V), W.val e (((H t).L0 : W.V ≃ₗ[ℝ] W.V) x) = W.val e x)
    (H0 : ∀ x : W.V, ((H 0).L0 : W.V ≃ₗ[ℝ] W.V) x = x)
    (H1 : ∀ n : W.V, W.u _ n = 0 → W.val e n = 0 → ((H 1).L0 : W.V ≃ₗ[ℝ] W.V) n = -n)
    (Hc : ∀ x y : W.V, Continuous fun t => B (((H t).L0 : W.V ≃ₗ[ℝ] W.V) x) y)
    (V0 : ∀ x : W.V, ((V 0).L0 : W.V ≃ₗ[ℝ] W.V) x = x)
    (Vc : ∀ x y : W.V, Continuous fun t => B (((V t).L0 : W.V ≃ₗ[ℝ] W.V) x) y)
    (Vf : ∀ x : W.V, ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) x = x → W.u _ x = 1 → ∃ s : ℝ, x = c + s • (w - c)) :
    ∀ b ∈ W.K.extremePoints ℝ, ∃ M : Law Z .leaf, (M.L0 : W.V ≃ₗ[ℝ] W.V) a = b := by
  have uc := W.Ω_unit hc
  have ua := W.Ω_unit ha.1
  have ua' := W.Ω_unit ha'.1
  have fc := fun M : Law Z .leaf => fx M.L0 M.mem0
  have is := fun M : Law Z .leaf => hi M.L0 M.mem0
  have ne : a ≠ a' := fun h => by rw [h, no] at yes; norm_num at yes
  have ac : a - c ≠ 0 := fun h => hx (by rw [← sub_eq_zero.1 h]; exact ha)
  obtain ⟨v, hv⟩ : ∃ v, v = a - c := ⟨_, rfl⟩
  rw [← hv] at ac
  have Mv' : ∀ M : Law Z .leaf, (M.L0 : W.V ≃ₗ[ℝ] W.V) v = (M.L0 : W.V ≃ₗ[ℝ] W.V) a - c := fun M => by
    rw [hv, map_sub, fc]
  have uv : W.u _ v = 0 := by rw [hv, map_sub, ua, uc, sub_self]
  have r0 : 0 < B v v := lt_of_le_of_ne (pos v) fun e => ac (df v e.symm)
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ρ = B v v := ⟨_, rfl⟩
  rw [← hρ] at r0
  have cv : B v c = 0 := by rw [sy, hBc, uv]
  -- the centre lies between `a` and `a'`
  obtain ⟨β, hβ, vβ⟩ : ∃ β : ℝ, β ≠ 0 ∧ v = β • (a - a') := by
    have e1 : W.val e (c - (W.val e c • a + (1 - W.val e c) • a')) = 0 := by
      simp only [map_sub, map_add, map_smul, yes, no, smul_eq_mul]; ring
    have e2 : W.u _ (c - (W.val e c • a + (1 - W.val e c) • a')) = 0 := by
      simp only [map_sub, map_add, map_smul, uc, ua, ua', smul_eq_mul]; ring
    have h := H1 _ e2 e1
    rw [map_sub, map_add, map_smul, map_smul, fc, Ha, Ha'] at h
    replace h : c - (W.val e c • a + (1 - W.val e c) • a') = 0 := by
      have h2 := add_eq_zero_iff_eq_neg.2 h
      rw [← two_smul ℝ] at h2
      exact (smul_eq_zero.1 h2).resolve_left two_ne_zero
    rw [sub_eq_zero] at h
    have : v = (1 - W.val e c) • (a - a') := by rw [hv]; nth_rewrite 1 [h]; module
    exact ⟨_, fun h0 => ac (by rw [this, h0, zero_smul]), this⟩
  have ev : W.val e v = β := by rw [vβ, map_smul, map_sub, yes, no, smul_eq_mul]; ring
  have ec : W.val e c = 1 - β := by rw [← ev, hv, map_sub, yes]; ring
  have Hv : ∀ t, ((H t).L0 : W.V ≃ₗ[ℝ] W.V) v = v := fun t => by rw [hv, map_sub, Ha, fc]
  have perp : ∀ n, W.u _ n = 0 → W.val e n = 0 → B v n = 0 := fun n h h' => by
    have := is (H 1) v n
    rw [Hv, H1 n h h', map_neg] at this; linarith
  have lev0 : ∀ y, W.u _ y = 0 → W.val e y * ρ = β * B v y ∧ B v y = W.val e y * B v (a - a') := fun y hy => by
    have h := perp (y - W.val e y • (a - a')) (by simp [hy, ua, ua']) (by simp [yes, no])
    rw [map_sub, map_smul, smul_eq_mul, sub_eq_zero] at h
    refine ⟨?_, h⟩
    rw [h, hρ]; nth_rewrite 2 [vβ]; rw [map_smul, smul_eq_mul]; ring
  have half : ∀ y, W.u _ y = 0 → ((H 1).L0 : W.V ≃ₗ[ℝ] W.V) y = (2 * (B v y / ρ)) • v - y := fun y hy => by
    have h := H1 (y - W.val e y • (a - a')) (by simp [hy, ua, ua']) (by simp [yes, no])
    rw [map_sub, map_smul, map_sub, Ha, Ha'] at h
    have h' : W.val e y = B v y / ρ * β := by
      rw [div_mul_eq_mul_div, eq_div_iff r0.ne', (lev0 y hy).1]; ring
    have e2 : (2 * (B v y / ρ)) • v = (2 * W.val e y) • (a - a') := by
      rw [h']; generalize B v y / ρ = q; rw [vβ]; module
    rw [e2]
    have := sub_eq_iff_eq_add.1 h
    rw [this]; module
  have lev : ∀ x, W.u _ x = 1 → W.val e x = 1 - β + β * (B v x / ρ) := fun x hx => by
    have h := (lev0 (x - c) (by rw [map_sub, hx, uc, sub_self])).1
    rw [map_sub, map_sub, cv, ec, sub_zero] at h
    field_simp; linarith
  let R : ℝ → Prop := fun k => ∃ M : Law Z .leaf, B v ((M.L0 : W.V ≃ₗ[ℝ] W.V) a) / ρ = k
  have va : B v a = ρ := by
    have : a = v + c := by rw [hv]; abel
    nth_rewrite 1 [this]; rw [map_add, cv, add_zero, hρ]
  -- a law `M` gives all heights down to twice the angle
  have star : ∀ k, R k → ∀ k', 2 * k * k - 1 ≤ k' → k' ≤ 1 → R k' := by
    rintro k ⟨M, hM⟩ k' h1 h2
    have hk : B v ((M.L0 : W.V ≃ₗ[ℝ] W.V) a) = k * ρ := by rw [← hM]; field_simp
    set m := (M.L0 : W.V ≃ₗ[ℝ] W.V).symm v with hm
    have Mm : (M.L0 : W.V ≃ₗ[ℝ] W.V) m = v := LinearEquiv.apply_symm_apply _ _
    have Mc : (M.L0 : W.V ≃ₗ[ℝ] W.V).symm c = c := (LinearEquiv.symm_apply_eq _).2 (fc M).symm
    have ma : (M.L0 : W.V ≃ₗ[ℝ] W.V).symm a = c + m := by
      rw [hm, hv, map_sub, Mc]; abel
    have um : W.u _ m = 0 := by rw [← u_sym M.mem0 m, Mm, uv]
    have mc : B c m = 0 := by rw [hBc, um]
    have mv : B v m = k * ρ := by
      rw [← is M, Mm, Mv', map_sub, LinearMap.sub_apply, hBc, uv, sub_zero, sy, hk]
    have mm : B m m = ρ := by rw [← is M, Mm, hρ]
    let h : unitInterval → ℝ := fun t => B (((H t).L0 : W.V ≃ₗ[ℝ] W.V) ((M.L0 : W.V ≃ₗ[ℝ] W.V).symm a)) m / ρ
    have ch : Continuous h := (Hc _ _).div_const _
    have hh0 : h 0 = 1 := by
      simp only [h]; rw [H0, ma, map_add, LinearMap.add_apply, mc, mm, zero_add, div_self r0.ne']
    have hh1 : h 1 = 2 * k * k - 1 := by
      simp only [h]
      rw [ma, map_add, fc, half m um, mv, map_add, map_sub, map_smul, LinearMap.add_apply, LinearMap.sub_apply,
        LinearMap.smul_apply, mc, mm, mv, smul_eq_mul]
      field_simp; ring
    obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge ch (c := k') ⟨1, by rw [hh1]; exact h1⟩ ⟨0, by rw [hh0]; exact h2⟩
    refine ⟨M.comp ((H t).comp M.inv), ?_⟩
    rw [← ht]
    change B v ((M.L0 : W.V ≃ₗ[ℝ] W.V) (((H t).L0 : W.V ≃ₗ[ℝ] W.V) ((M.L0 : W.V ≃ₗ[ℝ] W.V).symm a))) / ρ = _
    simp only [h]
    nth_rewrite 1 [← Mm]
    rw [is M, sy]
  -- the first step
  have base : ∃ k, k < 1 ∧ ∀ k', k ≤ k' → k' ≤ 1 → R k' := by
    refine ⟨B v (((V 1).L0 : W.V ≃ₗ[ℝ] W.V) a) / ρ, ?_, fun k' h1 h2 => ?_⟩
    · rw [div_lt_one r0]
      by_contra h
      push Not at h
      set x := ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) a
      have hx' : x - c = ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) v := by rw [hv, map_sub, fc]
      have n1 : B (x - c) (x - c) = ρ := by rw [hx', is, hρ]
      have n2 : B v (x - c) = B v x := by rw [map_sub, cv, sub_zero]
      have h0 : x - c - v = 0 := df _ (le_antisymm (by
        have := sy (x - c) v
        simp only [map_sub, LinearMap.sub_apply] at n1 n2 this ⊢
        have e3 : B v v = ρ := hρ.symm
        linarith) (pos _))
      have fa : ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) a = a := by
        have : x = a := by
          have := sub_eq_zero.1 h0
          rw [hv] at this; exact sub_left_injective this
        exact this
      have hv0 : ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) v = v := by rw [hv, map_sub, fc, fa]
      have fa' : ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) a' = a' := by
        have : a' = a - β⁻¹ • v := by rw [vβ, smul_smul, inv_mul_cancel₀ hβ, one_smul]; abel
        rw [this, map_sub, map_smul, hv0, fa]
      obtain ⟨s1, h1⟩ := Vf a fa ua
      obtain ⟨s2, h2⟩ := Vf a' fa' ua'
      have wc : w - c ≠ 0 := fun h => hx (by rw [← sub_eq_zero.1 h]; exact hw)
      have h3 : w = c + (1 : ℝ) • (w - c) := by module
      rcases line_two wc (h1 ▸ ha) (h2 ▸ ha') (h3 ▸ hw) with h | h | h
      · exact ne (by rw [h1, h2, h])
      · exact wa (by rw [h1, h]; exact h3)
      · exact wa' (by rw [h2, h]; exact h3)
    · have ch : Continuous fun t => B (((V t).L0 : W.V ≃ₗ[ℝ] W.V) a) v / ρ := (Vc _ _).div_const _
      obtain ⟨t, ht⟩ := mem_range_of_exists_le_of_exists_ge ch (c := k') ⟨1, by rw [sy]; exact h1⟩
        ⟨0, by rw [V0, sy, va, div_self r0.ne']; exact h2⟩
      simp only at ht
      exact ⟨V t, by rw [sy]; exact ht⟩
  -- doubling
  obtain ⟨k0, hk0, hR⟩ := base
  have dbl : ∀ n : ℕ, R 0 ∨ ∃ k, 0 < k ∧ R k ∧ 2 ^ n * (1 - k0) ≤ 1 - k := by
    intro n
    induction n with
    | zero =>
      rcases le_or_gt k0 0 with h | h
      · exact .inl (hR 0 h (by norm_num))
      · exact .inr ⟨k0, h, hR k0 le_rfl hk0.le, by simp⟩
    | succ n ih =>
      rcases ih with h | ⟨k, hk, hr, hn⟩
      · exact .inl h
      · rcases le_or_gt (2 * k * k - 1) 0 with h | h
        · exact .inl (star k hr 0 h (by norm_num))
        · have p2 : 0 < (2 : ℝ) ^ n * (1 - k0) := mul_pos (by positivity) (by linarith)
          refine .inr ⟨_, h, star k hr _ le_rfl (by nlinarith), ?_⟩
          rw [pow_succ]; nlinarith
  have R0 : R 0 := by
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / (1 - k0)) (one_lt_two (α := ℝ))
    rcases dbl n with h | ⟨k, hk, -, h⟩
    · exact h
    · rw [div_lt_iff₀ (by linarith)] at hn; linarith
  have Rall : ∀ k, -1 ≤ k → k ≤ 1 → R k := fun k h h' => star 0 R0 k (by linarith) h'
  -- the half turn over: `a'` is the opposite of `a`
  have hβ2 : β = 1 / 2 := by
    obtain ⟨M, hM⟩ := Rall (-1) le_rfl (by norm_num)
    have hM : B v ((M.L0 : W.V ≃ₗ[ℝ] W.V) a) = -ρ := by rw [div_eq_iff r0.ne'] at hM; linarith
    have Mv : (M.L0 : W.V ≃ₗ[ℝ] W.V) v = -v := by
      have n1 : B ((M.L0 : W.V ≃ₗ[ℝ] W.V) v) ((M.L0 : W.V ≃ₗ[ℝ] W.V) v) = ρ := (is M _ _).trans hρ.symm
      have n2 : B v ((M.L0 : W.V ≃ₗ[ℝ] W.V) v) = -ρ := by
        rw [Mv', map_sub, cv, sub_zero, hM]
      refine eq_neg_of_add_eq_zero_left (df _ (le_antisymm ?_ (pos _)))
      have := sy ((M.L0 : W.V ≃ₗ[ℝ] W.V) v) v
      simp only [map_add, LinearMap.add_apply]
      have e3 : B v v = ρ := hρ.symm
      linarith
    have m1 : (M.L0 : W.V ≃ₗ[ℝ] W.V) a = c - v := by
      have : a = c + v := by rw [hv]; abel
      nth_rewrite 1 [this]; rw [map_add, fc, Mv]; abel
    have m2 : (M.L0 : W.V ≃ₗ[ℝ] W.V) a' = c - v + β⁻¹ • v := by
      have : a' = a - β⁻¹ • v := by rw [vβ, smul_smul, inv_mul_cancel₀ hβ, one_smul]; abel
      rw [this, map_sub, map_smul, Mv, m1]; module
    have p1 := W.val_nonneg e ((M.mem0 _).2 ha.1)
    have p2 := val_le_one e ((M.mem0 _).2 ha'.1)
    replace p1 : 0 ≤ W.val e (c - v) := by rw [← m1]; exact p1
    replace p2 : W.val e (c - v + β⁻¹ • v) ≤ 1 := by rw [← m2]; exact p2
    rw [map_sub, ec, ev] at p1
    rw [map_add, map_sub, map_smul, ec, ev, smul_eq_mul, inv_mul_cancel₀ hβ] at p2
    linarith
  -- turning about the axis of `e`
  have way : Plane.Way B (LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker (W.val e)) fun t => ((H t).L0 : W.V ≃ₗ[ℝ] W.V) :=
    { sy := sy, pos := pos, df := df
      keep := fun t n hn => ⟨by
        have := hn.1; rw [SetLike.mem_coe, LinearMap.mem_ker] at this ⊢
        exact (u_sym (H t).mem0 n).trans this, by
        have := hn.2; rw [SetLike.mem_coe, LinearMap.mem_ker] at this ⊢
        exact (He t n).trans this⟩
      iso := fun t => is (H t), start := H0, cont := Hc
      two := two_perp h3 sy df (W.val e) (v := a - a') (by simp [ua, ua']) (by simp [yes, no]) }
  intro b hb
  have eb : W.val e b = 1 - β + β * (B v b / ρ) := lev b (W.Ω_unit hb.1)
  have b0 := W.val_nonneg e hb.1
  have b1 := val_le_one e hb.1
  obtain ⟨M, hM⟩ := Rall (B v b / ρ) (by rw [eb, hβ2] at b0; linarith) (by rw [eb, hβ2] at b1; linarith)
  have hx1 : (M.L0 : W.V ≃ₗ[ℝ] W.V) a ∈ W.K.extremePoints ℝ := ext_sym _ M.mem0 ha
  have ee : W.val e ((M.L0 : W.V ≃ₗ[ℝ] W.V) a) = W.val e b := by rw [lev _ (W.Ω_unit hx1.1), eb, hM]
  set x := (M.L0 : W.V ≃ₗ[ℝ] W.V) a with hxd
  rcases eq_or_lt_of_le b0 with h0 | h0
  · exact ⟨M, by rw [no_only b hb.1 h0.symm]; exact no_only x hx1.1 (ee.trans h0.symm)⟩
  rcases eq_or_lt_of_le b1 with h1 | h1
  · exact ⟨M, by rw [yes_only b hb.1 h1]; exact yes_only x hx1.1 (ee.trans h1)⟩
  set ε := W.val e b
  set o := ε • a + (1 - ε) • a' with ho
  have oK : o ∈ W.K := W.Ω_convex _ ha.1 ha'.1 h0.le (by linarith) (by ring)
  have on : o ∉ W.K.extremePoints ℝ := fun h => by
    have := (mem_extremePoints.1 h).2 a ha.1 a' ha'.1 ⟨ε, 1 - ε, h0, by linarith, by ring, rfl⟩
    exact ne (this.1.trans this.2.symm)
  have Ho : ∀ t, ((H t).L0 : W.V ≃ₗ[ℝ] W.V) o = o := fun t => by rw [ho, map_add, map_smul, map_smul, Ha, Ha']
  have uo : W.u _ o = 1 := W.Ω_unit oK
  have eo : W.val e o = ε := by rw [ho, map_add, map_smul, map_smul, yes, no]; simp
  have n1 : x - o ≠ 0 := fun h => on (by rw [← sub_eq_zero.1 h]; exact hx1)
  have n2 : b - o ≠ 0 := fun h => on (by rw [← sub_eq_zero.1 h]; exact hb)
  have q1 : 0 < B (x - o) (x - o) := lt_of_le_of_ne (pos _) fun h => n1 (df _ h.symm)
  have q2 : 0 < B (b - o) (b - o) := lt_of_le_of_ne (pos _) fun h => n2 (df _ h.symm)
  set s := √(B (x - o) (x - o) / B (b - o) (b - o))
  have s0 : 0 < s := Real.sqrt_pos.2 (div_pos q1 q2)
  have s2 : s * s = B (x - o) (x - o) / B (b - o) (b - o) := Real.mul_self_sqrt (div_pos q1 q2).le
  have mx : x - o ∈ LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker (W.val e) :=
    ⟨LinearMap.mem_ker.2 (by rw [map_sub, W.Ω_unit hx1.1, uo, sub_self]),
      LinearMap.mem_ker.2 (by rw [map_sub, ee, eo, sub_self])⟩
  have mb : b - o ∈ LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker (W.val e) :=
    ⟨LinearMap.mem_ker.2 (by rw [map_sub, W.Ω_unit hb.1, uo, sub_self]),
      LinearMap.mem_ker.2 (by rw [map_sub, eo, sub_self])⟩
  have fin : ∀ N : Law Z .leaf, (N.L0 : W.V ≃ₗ[ℝ] W.V) o = o → (N.L0 : W.V ≃ₗ[ℝ] W.V) (x - o) = s • (b - o) →
      ((N.comp M).L0 : W.V ≃ₗ[ℝ] W.V) a = b := fun N No h => by
    have h' : (N.L0 : W.V ≃ₗ[ℝ] W.V) x = o + s • (b - o) := by
      rw [map_sub, No] at h; rw [← h]; abel
    have hs := ray_one oK s0 n2 (by rw [add_sub_cancel]; exact hb) (h' ▸ ext_sym _ N.mem0 hx1)
    change (N.L0 : W.V ≃ₗ[ℝ] W.V) x = b
    rw [h', hs, one_smul, add_sub_cancel]
  obtain ⟨t, ht | ht⟩ := way.all (t1 := 1) (fun n hn => H1 n (LinearMap.mem_ker.1 hn.1) (LinearMap.mem_ker.1 hn.2)) mx
    (Submodule.smul_mem _ s mb) (by
      simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]
      rw [← mul_assoc, s2, div_mul_cancel₀ _ q2.ne'])
  · exact ⟨_, fin (H t) (Ho t) ht⟩
  · exact ⟨_, fin (H t).inv ((LinearEquiv.symm_apply_eq _).2 (Ho t).symm) ht⟩
end connect

/-! ### The record -/
section record
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys
variable {W : World}

/-- **One question, one gradual record with a quiet start, at most three numbers.** Nothing is said about laws
that connect the states of a cell. -/
structure FiveRecord (W : World) (Z : W.Labels) where
  /-- a cell has at most three numbers -/
  small : finrank ℝ W.V0 ≤ 3
  /-- one reading of a cell, with two certain answers, each given by one state only -/
  e : W.Read W.cell
  a : W.V
  a' : W.V
  a_mem : a ∈ W.K
  a'_mem : a' ∈ W.K
  yes : W.val e a = 1
  no : W.val e a' = 0
  yes_only : ∀ x ∈ W.K, W.val e x = 1 → x = a
  no_only : ∀ x ∈ W.K, W.val e x = 0 → x = a'
  /-- a cell is more than a classical bit -/
  not_segment : ∀ p q, W.K ≠ segment ℝ p q
  /-- a cell in a boundary state is linked to nothing -/
  unlinked : W.Unlinked
  /-- a law of one cell followed by a reading is a reading -/
  follow : ∀ (M : Law Z .leaf) (f : W.Read W.cell), ∃ f' : W.Read W.cell,
    ∀ x : W.V, W.val f' x = W.val f ((M.L0 : W.V ≃ₗ[ℝ] W.V) x)
  /-- the contact, which can be undone and leaves the rest alone -/
  G : W.Contact
  coh : Coherent Z G
  /-- the start that records, and the reading of the record -/
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (G.g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (G.g (W.prod a' r))) = 0
  /-- the contact arises gradually, through contacts that leave the rest alone and keep the chances of `e` -/
  path : unitInterval → W.Contact
  path_coh : ∀ t, Coherent Z (path t)
  cont : ∀ x, Continuous fun t => (path t).g x
  start : ∀ x, (path 0).g x = x
  finish : ∀ x, (path 1).g x = G.g x
  path_keeps : ∀ t, ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val e (W.condR (W.one _) ((path t).g x)) = W.val e (W.condR (W.one _) x)
  /-- the start that stays quiet all the way, and isn't one of the two states of certainty -/
  w : W.V
  w_sharp : W.Sharp w
  w_ne : w ≠ a
  w_ne' : w ≠ a'
  quiet : ∀ t, W.condL (W.one _) ((path t).g (W.prod a w)) = W.condL (W.one _) ((path t).g (W.prod a' w))

variable {Z : W.Labels} (O : FiveRecord W Z)

namespace FiveRecord

/-- **The record connects all extreme states.** -/
theorem connected : ∀ b ∈ W.K.extremePoints ℝ, ∃ M : Law Z .leaf, (M.L0 : W.V ≃ₗ[ℝ] W.V) O.a = b := by
  have hU := O.unlinked
  have ex : ∀ {b}, W.Sharp b → b ∈ W.K.extremePoints ℝ := fun hb =>
    extreme_of_unlinked hU O.a_mem O.a'_mem O.yes O.no hb
  obtain ⟨a, ha⟩ : ∃ a, a = O.a := ⟨_, rfl⟩
  obtain ⟨a', ha'⟩ : ∃ a', a' = O.a' := ⟨_, rfl⟩
  obtain ⟨w, hw⟩ : ∃ w, w = O.w := ⟨_, rfl⟩
  have am := O.a_mem; have am' := O.a'_mem; have yes := O.yes; have no := O.no
  have yes_only := O.yes_only; have no_only := O.no_only
  have rec_yes := O.rec_yes; have rec_no := O.rec_no; have quiet := O.quiet
  have wS := O.w_sharp; have wa := O.w_ne; have wa' := O.w_ne'
  rw [← ha] at am yes yes_only rec_yes quiet wa ⊢
  rw [← ha'] at am' no no_only rec_no quiet wa'
  rw [← hw] at quiet wS wa wa'
  obtain ⟨e, he⟩ : ∃ e, e = O.e := ⟨_, rfl⟩
  have keeps := O.path_keeps
  rw [← he] at yes no yes_only no_only keeps
  have ne : a ≠ a' := fun h => by rw [h, no] at yes; norm_num at yes
  have aS : W.Sharp a := ⟨am, mem_frontier_of_stop am am' fun ε hε h => by
    have := val_le_one e h
    rw [map_add, map_smul, map_sub, yes, no, smul_eq_mul] at this; linarith⟩
  have aS' : W.Sharp a' := ⟨am', mem_frontier_of_stop am' am fun ε hε h => by
    have := W.val_nonneg e h
    rw [map_add, map_smul, map_sub, yes, no, smul_eq_mul] at this; linarith⟩
  have mid : ¬ W.Sharp ((1/2 : ℝ) • a + (1/2 : ℝ) • a') := fun h => by
    have := (mem_extremePoints.1 (ex h)).2 a am a' am' ⟨1/2, 1/2, by norm_num, by norm_num, by norm_num, rfl⟩
    exact ne (this.1.trans this.2.symm)
  obtain ⟨c, hc, hx, fx⟩ := heart am am' ne (W.Ω_convex _ am am' (by norm_num) (by norm_num) (by norm_num)) mid
  have uc := W.Ω_unit hc
  obtain ⟨B, sy, pos, df, hi, hBc⟩ := good_form uc fx
  have is := fun M : Law Z .leaf => hi M.L0 M.mem0
  have fc := fun M : Law Z .leaf => fx M.L0 M.mem0
  have wc : c ≠ w := fun h => hx (by rw [h]; exact ex wS)
  have shL : ∀ (M : Law Z .leaf) {b : W.V}, W.Sharp b → W.Sharp ((M.L0 : W.V ≃ₗ[ℝ] W.V) b) := fun M b hb =>
    sharp_ext am am' ne (ext_sym _ M.mem0 (ex hb))
  -- what the recorder does while the cell is in `a`, and while it is in `a'`
  choose T hT using fun t => law_slice hU aS (fun x hx h => yes_only x hx (h.trans yes)) (O.path t) (O.path_coh t)
    (keeps t)
  choose T' hT' using fun t => law_slice hU aS' (fun x hx h => no_only x hx (h.trans no)) (O.path t) (O.path_coh t)
    (keeps t)
  have cT : ∀ {b : W.V} (hb : b ∈ W.K) (S : unitInterval → Law Z .leaf)
      (_ : ∀ t (y : W.V), (O.path t).g (W.prod b y) = W.prod b (((S t).L0 : W.V ≃ₗ[ℝ] W.V) y)) (y : W.V),
      Continuous fun t => ((S t).L0 : W.V ≃ₗ[ℝ] W.V) y := fun {b} hb S hS y => by
    have : (fun t => ((S t).L0 : W.V ≃ₗ[ℝ] W.V) y) = fun t => W.condL (W.one W.cell) ((O.path t).g (W.prod b y)) := by
      funext t; rw [hS]; exact (margR_prod hb _).symm
    rw [this]
    exact (LinearMap.continuous_of_finiteDimensional (W.condL (W.one W.cell))).comp (O.cont _)
  have T0 : ∀ {b : W.V} (hb : b ∈ W.K) (S : unitInterval → Law Z .leaf)
      (_ : ∀ t (y : W.V), (O.path t).g (W.prod b y) = W.prod b (((S t).L0 : W.V ≃ₗ[ℝ] W.V) y)) (y : W.V),
      ((S 0).L0 : W.V ≃ₗ[ℝ] W.V) y = y := fun {b} hb S hS y => by
    have h := hS 0 y
    rw [O.start] at h
    exact (margR_prod hb _).symm.trans ((congrArg _ h.symm).trans (margR_prod hb y))
  have Tw : ∀ t, ((T t).L0 : W.V ≃ₗ[ℝ] W.V) w = ((T' t).L0 : W.V ≃ₗ[ℝ] W.V) w := fun t => by
    have h := quiet t
    rw [hT, hT'] at h
    exact (margR_prod am _).symm.trans (h.trans (margR_prod am' _))
  let V : unitInterval → Law Z .leaf := fun t => (T t).inv.comp (T' t)
  have hV : ∀ t x, ((V t).L0 : W.V ≃ₗ[ℝ] W.V) x = ((T t).L0 : W.V ≃ₗ[ℝ] W.V).symm (((T' t).L0 : W.V ≃ₗ[ℝ] W.V) x) :=
    fun _ _ => rfl
  have TV : ∀ t x, ((T t).L0 : W.V ≃ₗ[ℝ] W.V) (((V t).L0 : W.V ≃ₗ[ℝ] W.V) x) = ((T' t).L0 : W.V ≃ₗ[ℝ] W.V) x :=
    fun t x => LinearEquiv.apply_symm_apply _ _
  have Vw : ∀ t, ((V t).L0 : W.V ≃ₗ[ℝ] W.V) w = w := fun t =>
    (LinearEquiv.symm_apply_eq _).2 (Tw t).symm
  have V0 : ∀ x, ((V 0).L0 : W.V ≃ₗ[ℝ] W.V) x = x := fun x =>
    (LinearEquiv.symm_apply_eq _).2 ((T0 am' T' hT' x).trans (T0 am T hT x).symm)
  have cV : ∀ x y : W.V, Continuous fun t => B (((V t).L0 : W.V ≃ₗ[ℝ] W.V) x) y := fun x y => by
    have : (fun t => B (((V t).L0 : W.V ≃ₗ[ℝ] W.V) x) y) =
        fun t => B (((T' t).L0 : W.V ≃ₗ[ℝ] W.V) x) (((T t).L0 : W.V ≃ₗ[ℝ] W.V) y) := by
      funext t; rw [← is (T t), TV]
    rw [this]; exact cont2 B (cT am' T' hT' x) (cT am T hT y)
  have r1 : W.val O.f (((T 1).L0 : W.V ≃ₗ[ℝ] W.V) O.r) = 1 := by
    rw [← O.finish, hT] at rec_yes
    exact (congrArg _ (margR_prod am _)).symm.trans rec_yes
  have r0 : W.val O.f (((T' 1).L0 : W.V ≃ₗ[ℝ] W.V) O.r) = 0 := by
    rw [← O.finish, hT'] at rec_no
    exact (congrArg _ (margR_prod am' _)).symm.trans rec_no
  -- the axis of `V`
  have dw : w - c ≠ 0 := fun h => wc (sub_eq_zero.1 h).symm
  have ud : W.u _ (w - c) = 0 := by rw [map_sub, W.Ω_unit wS.1, uc, sub_self]
  have Vd : ∀ t, ((V t).L0 : W.V ≃ₗ[ℝ] W.V) (w - c) = w - c := fun t => by rw [map_sub, Vw, fc]
  have d0 : B (w - c) (w - c) ≠ 0 := fun h => dw (df _ h)
  have wayV : Plane.Way B (LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker (B (w - c)))
      fun t => ((V t).L0 : W.V ≃ₗ[ℝ] W.V) :=
    { sy := sy, pos := pos, df := df
      keep := fun t n hn => ⟨by
        have := hn.1; rw [SetLike.mem_coe, LinearMap.mem_ker] at this ⊢
        exact (u_sym (V t).mem0 n).trans this, by
        have := hn.2; rw [SetLike.mem_coe, LinearMap.mem_ker] at this ⊢
        have h := is (V t) (w - c) n
        rw [Vd] at h; exact h.trans this⟩
      iso := fun t => is (V t), start := V0, cont := cV
      two := two_perp O.small sy df (B (w - c)) ud d0 }
  have Vf : ∀ x : W.V, ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) x = x → W.u _ x = 1 → ∃ s : ℝ, x = c + s • (w - c) := by
    intro x h1 ux
    set s := B (w - c) (x - c) / B (w - c) (w - c)
    refine ⟨s, ?_⟩
    set n := x - c - s • (w - c)
    have nm : n ∈ LinearMap.ker (W.u W.cell) ⊓ LinearMap.ker (B (w - c)) :=
      ⟨LinearMap.mem_ker.2 (by simp only [n]; rw [map_sub, map_smul, map_sub, ux, uc, ud]; simp),
        LinearMap.mem_ker.2 (by
          have : B (w - c) n = B (w - c) (x - c) - s * B (w - c) (w - c) := by
            simp only [n]; rw [map_sub (B (w - c)), map_smul, smul_eq_mul]
          rw [this, div_mul_cancel₀ _ d0, sub_self])⟩
    have Vn : ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) n = n := by
      simp only [n]; rw [map_sub, map_smul, Vd, map_sub, h1, fc]
    by_contra hne
    have n0 : n ≠ 0 := fun h => hne (by rw [← sub_eq_zero, ← h]; simp only [n]; abel)
    have st := wayV.still nm n0 Vn
    -- then `V` does nothing at all
    have all : ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) O.r = O.r := by
      set q := B (w - c) (O.r - c) / B (w - c) (w - c)
      have := st (O.r - c - q • (w - c)) ⟨LinearMap.mem_ker.2 (by
        rw [map_sub, map_smul, map_sub, W.Ω_unit O.r_sharp.1, uc, ud]; simp), LinearMap.mem_ker.2 (by
          rw [map_sub (B (w - c)), map_smul, smul_eq_mul, div_mul_cancel₀ _ d0, sub_self])⟩
      rw [map_sub, map_smul, Vd, map_sub, fc] at this
      exact sub_left_injective (sub_left_injective this)
    have := TV 1 O.r
    rw [all] at this; rw [← this, r1] at r0; norm_num at r0
  -- a quiet start gives a law of the cell
  have qu : ∀ {ζ : W.V}, W.Sharp ζ → (∀ t, ((T t).L0 : W.V ≃ₗ[ℝ] W.V) ζ = ((T' t).L0 : W.V ≃ₗ[ℝ] W.V) ζ) →
      ∃ D : unitInterval → Law Z .leaf, (∀ t x, (O.path t).g (W.prod x ζ) =
          W.prod (((D t).L0 : W.V ≃ₗ[ℝ] W.V) x) (((T t).L0 : W.V ≃ₗ[ℝ] W.V) ζ)) ∧
        (∀ t, ((D t).L0 : W.V ≃ₗ[ℝ] W.V) a = a) ∧ (∀ t, ((D t).L0 : W.V ≃ₗ[ℝ] W.V) a' = a') ∧
        (∀ t x, W.val e (((D t).L0 : W.V ≃ₗ[ℝ] W.V) x) = W.val e x) ∧
        (∀ x, ((D 0).L0 : W.V ≃ₗ[ℝ] W.V) x = x) ∧ ∀ x, Continuous fun t => ((D t).L0 : W.V ≃ₗ[ℝ] W.V) x := by
    intro ζ hζ hq
    have go : ∀ t, ∃ D : Law Z .leaf, ∀ x : W.V, (O.path t).g (W.prod x ζ) =
        W.prod ((D.L0 : W.V ≃ₗ[ℝ] W.V) x) (((T t).L0 : W.V ≃ₗ[ℝ] W.V) ζ) := by
      intro t
      set z := ((T t).L0 : W.V ≃ₗ[ℝ] W.V) ζ with hz
      have zS : W.Sharp z := shL _ hζ
      let C := O.path t
      have g1 : C.g (W.prod a ζ) = W.prod a z := hT t ζ
      have g2 : C.g (W.prod a' ζ) = W.prod a' z := by rw [hz, hq]; exact hT' t ζ
      obtain ⟨D, hD, -⟩ := Law.drop (M := Law.ofContact C (O.path_coh t)) (b := .leaf) (c := .leaf)
        (Rigid.sharp hU hζ) (Rigid.sharp hU zS)
        (through am am' mid (W.condL (W.one W.cell) ∘ₗ C.g.toLinearMap ∘ₗ (W.prod (s := W.cell) (t := W.cell)).flip ζ)
          (fun x hx => W.condL_one_mem ((C.g_mem _).2 (W.prod_mem hx hζ.1))) (ex zS)
          ((congrArg _ g1).trans (margR_prod am _)) ((congrArg _ g2).trans (margR_prod am' _)))
        (through am am' mid (W.condL (W.one W.cell) ∘ₗ C.g.symm.toLinearMap ∘ₗ
            (W.prod (s := W.cell) (t := W.cell)).flip z)
          (fun x hx => W.condL_one_mem ((by
            rw [← C.g_mem]; change C.g (C.g.symm _) ∈ _
            rw [LinearEquiv.apply_symm_apply]; exact W.prod_mem hx zS.1 : C.g.symm (W.prod x z) ∈ W.Ω _))) (ex hζ)
          ((congrArg _ ((LinearEquiv.symm_apply_eq _).2 g1.symm)).trans (margR_prod am _))
          ((congrArg _ ((LinearEquiv.symm_apply_eq _).2 g2.symm)).trans (margR_prod am' _)))
      exact ⟨D, hD⟩
    choose D hD using go
    have zK : ∀ t, ((T t).L0 : W.V ≃ₗ[ℝ] W.V) ζ ∈ W.K := fun t => (shL _ hζ).1
    have Dm : ∀ t x, ((D t).L0 : W.V ≃ₗ[ℝ] W.V) x = W.condR (W.one W.cell) ((O.path t).g (W.prod x ζ)) := fun t x => by
      rw [hD]; exact (margL_prod _ (zK t)).symm
    refine ⟨D, hD, fun t => ?_, fun t => ?_, fun t x => ?_, fun x => ?_, fun x => ?_⟩
    · rw [Dm, hT]; exact margL_prod _ (zK t)
    · rw [Dm, hT']; exact margL_prod _ (by rw [← hq]; exact zK t)
    · refine LinearMap.congr_fun (ext_states (f := W.val e ∘ₗ ((D t).L0 : W.V ≃ₗ[ℝ] W.V).toLinearMap) (g := W.val e)
        fun x hx => ?_) x
      change W.val e (((D t).L0 : W.V ≃ₗ[ℝ] W.V) x) = _
      rw [Dm]; exact (keeps t _ (W.prod_mem hx hζ.1)).trans (congrArg _ (margL_prod x hζ.1))
    · rw [Dm, O.start]; exact margL_prod _ hζ.1
    · simp only [Dm]
      exact (LinearMap.continuous_of_finiteDimensional (W.condR (W.one W.cell))).comp (O.cont _)
  -- the two ends of the quiet axis
  obtain ⟨s, s0, wS'⟩ := far wS.1 hc wc pos df
  set w' := w + s • (c - w) with hw'
  have Tw' : ∀ t, ((T t).L0 : W.V ≃ₗ[ℝ] W.V) w' = ((T' t).L0 : W.V ≃ₗ[ℝ] W.V) w' := fun t => by
    rw [hw', map_add, map_smul, map_sub, map_add, map_smul, map_sub, fc, fc, Tw]
  obtain ⟨D, hD, Da, Da', De, D0, Dc⟩ := qu wS Tw
  obtain ⟨E, hE, Ea, Ea', Ee, E0, Ec⟩ := qu wS' Tw'
  -- a quiet mean of recording starts
  let v : ℕ → W.V := fun k => (((V 1).pow k).L0 : W.V ≃ₗ[ℝ] W.V) O.r
  have vs : ∀ k, ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) (v k) = v (k + 1) := fun k => rfl
  let S := Submodule.span ℝ (range v)
  have VS : ∀ y ∈ S, ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) y ∈ S := fun y hy => by
    have : S ≤ S.comap ((V 1).L0 : W.V ≃ₗ[ℝ] W.V).toLinearMap := Submodule.span_le.2 (by
      rintro _ ⟨k, rfl⟩; exact Submodule.subset_span ⟨k + 1, (vs k).symm⟩)
    exact this hy
  have lost : ∀ n, W.u _ n = 0 → W.val e n = 0 → ∀ y ∈ S,
      W.condR (W.one W.cell) ((O.path 1).g (W.prod n y)) = 0 := by
    intro n un en
    have : S ≤ LinearMap.ker (W.condR (W.one W.cell) ∘ₗ (O.path 1).g.toLinearMap ∘ₗ W.prod n) :=
      Submodule.span_le.2 (by
        rintro _ ⟨k, rfl⟩
        rw [SetLike.mem_coe, LinearMap.mem_ker]
        let N := (T 1).comp (((V 1).pow k).inv.comp (T 1).inv)
        obtain ⟨f', hf'⟩ := O.follow N O.f
        have N1 : ∀ y, (N.L0 : W.V ≃ₗ[ℝ] W.V) (((T 1).L0 : W.V ≃ₗ[ℝ] W.V) y) =
            ((T 1).L0 : W.V ≃ₗ[ℝ] W.V) ((((V 1).pow k).L0 : W.V ≃ₗ[ℝ] W.V).symm y) := fun y =>
          congrArg (fun q => ((T 1).L0 : W.V ≃ₗ[ℝ] W.V) ((((V 1).pow k).L0 : W.V ≃ₗ[ℝ] W.V).symm q))
            (LinearEquiv.symm_apply_apply _ _)
        have pc : ∀ k, ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) (v k) =
            (((V 1).pow k).L0 : W.V ≃ₗ[ℝ] W.V) (((V 1).L0 : W.V ≃ₗ[ℝ] W.V) O.r) := by
          intro k
          simp only [v]; rw [Law.pow_L0]
          exact LinearEquiv.congr_fun (pow_mul_comm' ((V 1).L0 : W.V ≃ₗ[ℝ] W.V) k).symm O.r
        have h := perfect am am' mid yes no yes_only no_only (O.path 1) (keeps 1) (f := f') (y := v k)
          (shL _ O.r_sharp).1 (hT 1 _) (hT' 1 _)
          (by rw [hf', N1]; exact (congrArg (fun q => W.val O.f (((T 1).L0 : W.V ≃ₗ[ℝ] W.V) q))
                (LinearEquiv.symm_apply_apply _ _)).trans r1)
          (by rw [hf', ← TV, N1, pc]
              exact (congrArg (fun q => W.val O.f (((T 1).L0 : W.V ≃ₗ[ℝ] W.V) q))
                (LinearEquiv.symm_apply_apply _ _)).trans ((congrArg _ (TV 1 O.r)).trans r0))
          (W.Ω_unit (shL _ (shL _ O.r_sharp)).1) n
        rw [un, en] at h
        exact h.trans (by simp))
    exact fun y hy => this hy
  obtain ⟨p, ⟨pK, pS⟩, hp⟩ := near_fix sy pos df (A := W.K ∩ S)
    ((W.Ω_compact _).inter_right (Submodule.closed_of_finiteDimensional S))
    ((W.Ω_convex _).inter S.convex) ⟨O.r, O.r_sharp.1, Submodule.subset_span ⟨0, rfl⟩⟩ c
  have hp := hp (V 1).L0 (fc _) (is _) fun y hy => ⟨((V 1).mem0 y).2 hy.1, VS y hy.2⟩
  obtain ⟨q, hq⟩ := Vf p hp (W.Ω_unit pK)
  obtain ⟨μ, hμ⟩ : ∃ μ : ℝ, p = (1 - μ) • w + μ • w' := ⟨(1 - q) / s, by
    rw [hq, hw']; match_scalars <;> field_simp <;> ring⟩
  have rel : ∀ n, W.u _ n = 0 → W.val e n = 0 →
      (1 - μ) • ((D 1).L0 : W.V ≃ₗ[ℝ] W.V) n + μ • ((E 1).L0 : W.V ≃ₗ[ℝ] W.V) n = 0 := fun n un en => by
    have h := lost n un en p pS
    rw [hμ, map_add, map_smul, map_smul, map_add, map_smul, map_smul, hD, hE, map_add, map_smul, map_smul] at h
    rw [← h]
    exact congrArg₂ (· + ·) (congrArg _ (margL_prod _ (shL _ wS).1).symm) (congrArg _ (margL_prod _ (shL _ wS').1).symm)
  obtain ⟨n0, un, en, hn⟩ : ∃ n, W.u _ n = 0 ∧ W.val e n = 0 ∧ n ≠ 0 := by
    by_contra h
    push Not at h
    refine O.not_segment a a' (Set.Subset.antisymm (fun x hx => ?_) ((W.Ω_convex _).segment_subset am am'))
    have h0 := h (x - (W.val e x • a + (1 - W.val e x) • a'))
      (by simp only [map_sub, map_add, map_smul, W.Ω_unit hx, W.Ω_unit am, W.Ω_unit am', smul_eq_mul]; ring)
      (by simp only [map_sub, map_add, map_smul, yes, no, smul_eq_mul]; ring)
    exact ⟨W.val e x, 1 - W.val e x, W.val_nonneg e hx, sub_nonneg.2 (val_le_one e hx), by ring, (sub_eq_zero.1 h0).symm⟩
  have hμ2 : μ = 1 / 2 := by
    have h := eq_neg_of_add_eq_zero_left (rel n0 un en)
    have h2 := congrArg (fun x => B x x) h
    simp only [map_neg, map_smul, LinearMap.neg_apply, LinearMap.smul_apply, smul_eq_mul, is] at h2
    have h3 : 0 < B n0 n0 := lt_of_le_of_ne (pos _) fun h => hn (df _ h.symm)
    have h4 : (1 - 2 * μ) * B n0 n0 = 0 := by linear_combination h2
    have := (mul_eq_zero.1 h4).resolve_right h3.ne'
    linarith
  have opp : ∀ n, W.u _ n = 0 → W.val e n = 0 →
      ((E 1).L0 : W.V ≃ₗ[ℝ] W.V) n = -((D 1).L0 : W.V ≃ₗ[ℝ] W.V) n := fun n un en => by
    have h := rel n un en
    rw [hμ2, show (1 : ℝ) - 1/2 = 1/2 by norm_num, ← smul_add] at h
    exact eq_neg_of_add_eq_zero_right ((smul_eq_zero.1 h).resolve_left (by norm_num))
  let H : unitInterval → Law Z .leaf := fun t => (D t).inv.comp (E t)
  have DH : ∀ t x, ((D t).L0 : W.V ≃ₗ[ℝ] W.V) (((H t).L0 : W.V ≃ₗ[ℝ] W.V) x) = ((E t).L0 : W.V ≃ₗ[ℝ] W.V) x :=
    fun t x => LinearEquiv.apply_symm_apply _ _
  refine connect O.small (ex aS) (ex aS') yes no yes_only no_only hc hx fx sy pos df hi hBc (ex wS) wa wa' H V
    (fun t => (LinearEquiv.symm_apply_eq _).2 ((Ea t).trans (Da t).symm))
    (fun t => (LinearEquiv.symm_apply_eq _).2 ((Ea' t).trans (Da' t).symm))
    (fun t x => by rw [← De t, DH, Ee])
    (fun x => (LinearEquiv.symm_apply_eq _).2 ((E0 x).trans (D0 x).symm))
    (fun n un en => (LinearEquiv.symm_apply_eq _).2 ((opp n un en).trans (map_neg _ _).symm))
    (fun x y => ?_) V0 cV Vf
  have : (fun t => B (((H t).L0 : W.V ≃ₗ[ℝ] W.V) x) y) =
      fun t => B (((E t).L0 : W.V ≃ₗ[ℝ] W.V) x) (((D t).L0 : W.V ≃ₗ[ℝ] W.V) y) := by
    funext t; rw [← is (D t), DH]
  rw [this]; exact cont2 B (Ec x) (Dc y)

/-- the record of `CellsOne`, with `turn` proved -/
theorem toOne : ∃ P : OneRecord W Z, P.e = O.e ∧ P.a = O.a :=
  ⟨{ e := O.e, a := O.a, a' := O.a', a_mem := O.a_mem, a'_mem := O.a'_mem, yes := O.yes, no := O.no
     yes_only := O.yes_only, no_only := O.no_only, not_segment := O.not_segment, unlinked := O.unlinked
     turn := fun k hk => by
       obtain ⟨M, hM⟩ := O.connected k hk
       obtain ⟨f, hf⟩ := O.follow M.inv O.e
       exact ⟨M, f, hM, fun x => (hf _).trans (congrArg _ (LinearEquiv.symm_apply_apply _ _))⟩
     G := O.G, coh := O.coh
     keeps := fun x hx => by rw [← O.finish]; exact O.path_keeps 1 x hx
     r := O.r, r_sharp := O.r_sharp, f := O.f, rec_yes := O.rec_yes, rec_no := O.rec_no
     w := O.w, w_sharp := O.w_sharp
     none := by rw [← O.finish, ← O.finish]; exact O.quiet 1
     path := O.path, cont := O.cont, start := O.start, finish := O.finish, path_keeps := O.path_keeps }, rfl, rfl⟩

/-- **Quantum bits from one gradual record.** A cell has at most three numbers; a cell in a boundary state is
linked to nothing; one question has two certain answers; one contact records it, arises gradually through
contacts that keep the question, and has a start that stays quiet all the way and is neither `a` nor `a'`.
Then single-cell readings are enough for every group, and `n` cells are exactly `n` quantum bits. That laws
connect the states of a cell is a conclusion. -/
theorem bits_of_five : ∃ X : W.Exact, X.e O.a = O.e ∧ W.Notes ∧ AreBits X := by
  obtain ⟨P, h1, h2⟩ := O.toOne
  obtain ⟨X, h⟩ := P.bits_of_record
  rw [h1, h2] at h; exact ⟨X, h⟩
end FiveRecord
end record

end World
end OIBridge.Cells

#print axioms OIBridge.Cells.World.heart
#print axioms OIBridge.Cells.World.connect
#print axioms OIBridge.Cells.World.FiveRecord.connected
#print axioms OIBridge.Cells.World.FiveRecord.bits_of_five
