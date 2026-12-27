import OIBridge.DenseOrbit

/-!
# FINCAP-1 (#1070): finite test families and the product-test cone of the ball

The statements are those registered in §3.1 of this directory's `PLAN.md`.
-/

namespace OIBridge.FinCapCone

open Set KInfFoundations OrbitGeneration TransitiveBody CompositeDimension CompositeInterface
open EffectSpace K2Guard Filter Topology

/-! ### Auxiliary lemmas (unregistered) -/

/-- The unit sphere of `Fin d → ℝ`. -/
def usphere (d : ℕ) : Set (Fin d → ℝ) := {p | ∑ j, p j ^ 2 = 1}

/-- A unit vector with first coordinate `t`, for `2 ≤ d` and `t ∈ [-1, 1]`. -/
noncomputable def circ (d : ℕ) (t : ℝ) : Fin d → ℝ :=
  fun j => if j.val = 0 then t else if j.val = 1 then Real.sqrt (1 - t ^ 2) else 0

theorem circ_mem {d : ℕ} (hd : 2 ≤ d) {t : ℝ} (ht : t ∈ Icc (-1 : ℝ) 1) :
    circ d t ∈ usphere d := by
  obtain ⟨n, rfl⟩ : ∃ n, d = n + 2 := ⟨d - 2, by omega⟩
  have h1 : 0 ≤ 1 - t ^ 2 := by nlinarith [ht.1, ht.2]
  show ∑ j, circ (n + 2) t j ^ 2 = 1
  rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
  have hz : ∀ i : Fin n, circ (n + 2) t i.succ.succ = 0 := by
    intro i
    simp [circ, Fin.val_succ]
  simp only [hz]
  simp [circ, Real.sq_sqrt h1]

theorem usphere_infinite {d : ℕ} (hd : 2 ≤ d) : (usphere d).Infinite := by
  have hinj : InjOn (circ d) (Icc (-1 : ℝ) 1) := by
    intro s _ t _ h
    have := congrFun h ⟨0, by omega⟩
    simpa [circ] using this
  exact Set.infinite_of_injOn_mapsTo hinj (fun t ht => circ_mem hd ht)
    (Set.Icc_infinite (by norm_num))

theorem sharpEff_injective {d : ℕ} : Function.Injective (sharpEff (d := d)) := by
  intro b c h
  funext i
  have h1 := congrArg (fun e : (Fin d → ℝ) →ᵃ[ℝ] ℝ => e (Pi.single i 1)) h
  simp only [sharpEff_apply] at h1
  have hb : ∑ j, b j / 2 * (Pi.single i (1 : ℝ) : Fin d → ℝ) j = b i / 2 := by
    rw [Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp)]
    simp
  have hc : ∑ j, c j / 2 * (Pi.single i (1 : ℝ) : Fin d → ℝ) j = c i / 2 := by
    rw [Finset.sum_eq_single i (fun j _ hj => by simp [hj]) (by simp)]
    simp
  rw [hb, hc] at h1
  linarith

theorem sharpFamily_infinite {d : ℕ} (hd : 2 ≤ d) : (sharpFamily d).Infinite := by
  have h : sharpEff '' usphere d ⊆ sharpFamily d := by
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨b, hb, rfl⟩
  exact ((usphere_infinite hd).image sharpEff_injective.injOn).mono h

/-- An affine map nonnegative on the ball has no zero strictly inside it unless it is
nonnegative everywhere. -/
theorem no_interior_zero {d : ℕ} {a : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (ha : ∀ x ∈ eball d, 0 ≤ a x)
    {m : Fin d → ℝ} (hm : ∑ j, m j ^ 2 < 1) (ham : a m = 0) {y : Fin d → ℝ} (hy : a y < 0) :
    False := by
  have hc : Continuous fun s : ℝ => ∑ j, ((1 - s) * m j + s * y j) ^ 2 := by fun_prop
  have h0 : (fun s : ℝ => ∑ j, ((1 - s) * m j + s * y j) ^ 2) 0 < 1 := by simpa using hm
  have hev : ∀ᶠ s in 𝓝[>] (0 : ℝ), ∑ j, ((1 - s) * m j + s * y j) ^ 2 < 1 ∧ 0 < s :=
    ((hc.tendsto 0).eventually_lt_const h0 |>.filter_mono nhdsWithin_le_nhds).and
      self_mem_nhdsWithin
  obtain ⟨s, hs1, hs0⟩ := hev.exists
  have hmem : AffineMap.lineMap m y s ∈ eball d := by
    rw [mem_eball]
    refine le_of_lt (lt_of_eq_of_lt (Finset.sum_congr rfl fun j _ => ?_) hs1)
    rw [AffineMap.lineMap_apply_module]
    simp [smul_eq_mul]
  have hval := ha _ hmem
  rw [AffineMap.apply_lineMap, AffineMap.lineMap_apply_module, ham, smul_eq_mul,
    smul_eq_mul] at hval
  nlinarith

/-- A nonconstant affine map nonnegative on the ball vanishes at most at one unit vector. -/
theorem sphere_zero_unique {d : ℕ} {a : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (ha : ∀ x ∈ eball d, 0 ≤ a x)
    {y : Fin d → ℝ} (hy : a y < 0) {p q : Fin d → ℝ} (hp : p ∈ usphere d) (hq : q ∈ usphere d)
    (hap : a p = 0) (haq : a q = 0) : p = q := by
  by_contra hpq
  obtain ⟨j, hj⟩ : ∃ j, p j ≠ q j := by
    by_contra h
    push Not at h
    exact hpq (funext h)
  set m := AffineMap.lineMap p q (1 / 2 : ℝ) with hm_def
  have hmj : ∀ i, m i ^ 2 = p i ^ 2 / 2 + q i ^ 2 / 2 - (p i - q i) ^ 2 / 4 := by
    intro i
    rw [hm_def, AffineMap.lineMap_apply_module]
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  have hpos : 0 < ∑ i, (p i - q i) ^ 2 :=
    lt_of_lt_of_le (by have := sub_ne_zero.mpr hj; positivity)
      (Finset.single_le_sum (fun i _ => sq_nonneg (p i - q i)) (Finset.mem_univ j))
  have hsum : ∑ i, m i ^ 2 = 1 - (∑ i, (p i - q i) ^ 2) / 4 := by
    rw [Finset.sum_congr rfl fun i _ => hmj i, Finset.sum_sub_distrib, Finset.sum_add_distrib,
      ← Finset.sum_div, ← Finset.sum_div, ← Finset.sum_div]
    have hp' : ∑ i, p i ^ 2 = 1 := hp
    have hq' : ∑ i, q i ^ 2 = 1 := hq
    rw [hp', hq']
    ring
  have ham : a m = 0 := by
    rw [hm_def, AffineMap.apply_lineMap, hap, haq, AffineMap.lineMap_same_apply]
  exact no_interior_zero ha (by rw [hsum]; linarith) ham hy

/-- The slice `x ↦ prodState x 0` of DIM-1's maximal cone lies over the ball. -/
theorem mem_eball_of_prodState_mem {d : ℕ} {x : Fin d → ℝ}
    (hx : prodState x 0 ∈ maxCone (eball d)) : x ∈ eball d := by
  rw [mem_eball]
  by_contra hgt
  push Not at hgt
  set s := ∑ j, x j ^ 2 with hs_def
  set r := Real.sqrt s with hr_def
  have hr1 : 1 < r := by
    rw [hr_def, show (1 : ℝ) = Real.sqrt 1 from Real.sqrt_one.symm]
    exact Real.sqrt_lt_sqrt zero_le_one hgt
  have hr0 : 0 < r := lt_trans zero_lt_one hr1
  have hrr : r ^ 2 = s := Real.sq_sqrt (by linarith)
  set b : Fin d → ℝ := fun j => -x j / r with hb_def
  have hb : ∑ j, b j ^ 2 = 1 := by
    have : ∀ j, b j ^ 2 = x j ^ 2 / r ^ 2 := fun j => by rw [hb_def]; ring
    rw [Finset.sum_congr rfl fun j _ => this j, ← Finset.sum_div, ← hs_def, hrr]
    exact div_self (by linarith)
  have hval := hx (sharpEff b) (unitEff d) (sharpEff_isEffectOn hb) (isEffectOn_unitEff _)
  rw [prodEffVal_prodState, unitEff_apply, mul_one, sharpEff_apply] at hval
  have hsum : ∑ j, b j / 2 * x j = -(s / (2 * r)) := by
    have : ∀ j, b j / 2 * x j = -(x j ^ 2 / (2 * r)) := fun j => by rw [hb_def]; ring
    rw [Finset.sum_congr rfl fun j _ => this j, Finset.sum_neg_distrib, ← Finset.sum_div]
  rw [hsum, ← hrr] at hval
  have : r ^ 2 / (2 * r) = r / 2 := by field_simp
  rw [this] at hval
  linarith

theorem bit_family_eq :
    ({sharpEff (fun _ => 1), sharpEff (fun _ => -1)} : Set ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ))
      = sharpFamily 1 := by
  ext e
  constructor
  · rintro (rfl | rfl)
    · exact ⟨fun _ => 1, by simp, rfl⟩
    · exact ⟨fun _ => -1, by simp, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    simp only [Fin.sum_univ_one] at hb
    have hb' : b = fun _ => b 0 := funext fun i => by rw [Subsingleton.elim i 0]
    have : b 0 = 1 ∨ b 0 = -1 := by
      have : (b 0 - 1) * (b 0 + 1) = 0 := by nlinarith
      rcases mul_eq_zero.mp this with h | h
      · left; linarith
      · right; linarith
    rcases this with h | h
    · left; rw [hb', h]
    · right; rw [hb', h]; exact Set.mem_singleton _

/-! ### Registered statements (`PLAN.md` §3.1) -/

-- T-A1core (T): the closed ball is not cut out by finitely many affine half-spaces, d ≥ 2.
theorem eball_ne_halfspaces {d : ℕ} (hd : 2 ≤ d) (F : Finset ((Fin d → ℝ) →ᵃ[ℝ] ℝ)) :
    {x : Fin d → ℝ | ∀ a ∈ F, 0 ≤ a x} ≠ eball d := by
  intro hS
  have hnn : ∀ a ∈ F, ∀ x ∈ eball d, 0 ≤ a x := by
    intro a ha x hx
    rw [← hS] at hx
    exact hx a ha
  have hex : ∀ p ∈ usphere d, ∃ a ∈ F, a p = 0 ∧ ∃ y, a y < 0 := by
    intro p hp
    by_contra hcon
    push Not at hcon
    have hpb : p ∈ eball d := by rw [mem_eball]; exact le_of_eq hp
    have hev : ∀ a ∈ F, ∀ᶠ t in 𝓝 (0 : ℝ), 0 ≤ a (AffineMap.lineMap p ((2 : ℝ) • p) t) := by
      intro a ha
      rcases (hnn a ha p hpb).lt_or_eq with hpos | hzero
      · have hc : Tendsto (fun t : ℝ => (1 - t) * a p + t * a ((2 : ℝ) • p)) (𝓝 0)
            (𝓝 (a p)) := by
          have hcont : Continuous fun t : ℝ => (1 - t) * a p + t * a ((2 : ℝ) • p) := by
            fun_prop
          simpa using hcont.tendsto (0 : ℝ)
        filter_upwards [hc.eventually_const_lt hpos] with t ht
        rw [AffineMap.apply_lineMap, AffineMap.lineMap_apply_module, smul_eq_mul, smul_eq_mul]
        exact ht.le
      · exact Eventually.of_forall fun t => hcon a ha hzero.symm _
    have hall := (Filter.eventually_all_finset F).mpr hev
    obtain ⟨t, ht, ht0⟩ :=
      ((hall.filter_mono nhdsWithin_le_nhds).and (self_mem_nhdsWithin :
        ∀ᶠ t in 𝓝[>] (0 : ℝ), t ∈ Ioi 0)).exists
    have hin : AffineMap.lineMap p ((2 : ℝ) • p) t ∈ eball d := by
      rw [← hS]
      exact ht
    rw [mem_eball] at hin
    have hcoord : ∀ j, (AffineMap.lineMap p ((2 : ℝ) • p) t) j ^ 2 = (1 + t) ^ 2 * p j ^ 2 := by
      intro j
      rw [AffineMap.lineMap_apply_module]
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      ring
    rw [Finset.sum_congr rfl fun j _ => hcoord j, ← Finset.mul_sum] at hin
    have hp' : ∑ j, p j ^ 2 = 1 := hp
    rw [hp'] at hin
    have : (0 : ℝ) < t := ht0
    nlinarith
  classical
  let φ : (Fin d → ℝ) → (Fin d → ℝ) →ᵃ[ℝ] ℝ :=
    fun p => if h : p ∈ usphere d then Classical.choose (hex p h) else unitEff d
  have hφ : ∀ p (h : p ∈ usphere d), φ p ∈ F ∧ φ p p = 0 ∧ ∃ y, φ p y < 0 := by
    intro p h
    simp only [φ, dif_pos h]
    exact Classical.choose_spec (hex p h)
  have hmaps : MapsTo φ (usphere d) (F : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)) :=
    fun p h => (hφ p h).1
  have hinj : InjOn φ (usphere d) := by
    intro p hp q hq hpq
    obtain ⟨hpF, hp0, y, hy⟩ := hφ p hp
    obtain ⟨-, hq0, -⟩ := hφ q hq
    rw [← hpq] at hq0
    exact sphere_zero_unique (hnn _ hpF) hy hp hq hp0 hq0
  exact Set.infinite_of_injOn_mapsTo hinj hmaps (usphere_infinite hd) F.finite_toSet

-- T-A1 (T): no finite family of tests gives the ball's product-test cone, d ≥ 2.
theorem finite_avail_cone_ne {d : ℕ} (hd : 2 ≤ d) {A : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (hA : A.Finite) : maxConeOf A ≠ maxCone (eball d) := by
  intro h
  classical
  let F : Finset ((Fin d → ℝ) →ᵃ[ℝ] ℝ) :=
    (hA.toFinset ×ˢ hA.toFinset).image fun ef => (ef.2 0) • ef.1
  have hF : ∀ e ∈ A, ∀ f ∈ A, (f 0) • e ∈ F := fun e he f hf =>
    Finset.mem_image.mpr ⟨(e, f), Finset.mem_product.mpr
      ⟨hA.mem_toFinset.mpr he, hA.mem_toFinset.mpr hf⟩, rfl⟩
  have hval : ∀ e f : (Fin d → ℝ) →ᵃ[ℝ] ℝ, ∀ x : Fin d → ℝ,
      ((f 0) • e) x = prodEffVal e f (prodState x 0) := by
    intro e f x
    rw [prodEffVal_prodState, AffineMap.coe_smul, Pi.smul_apply, smul_eq_mul, mul_comm]
  apply eball_ne_halfspaces hd F
  ext x
  constructor
  · intro hx
    apply mem_eball_of_prodState_mem
    rw [← h]
    intro e he f hf
    rw [← hval]
    exact hx _ (hF e he f hf)
  · intro hx
    have hc : prodState x 0 ∈ maxConeOf A := by
      rw [h]
      exact prodState_mem_maxCone hx zero_mem_eball
    intro a ha
    obtain ⟨⟨e, f⟩, hmem, rfl⟩ := Finset.mem_image.mp ha
    obtain ⟨he, hf⟩ := Finset.mem_product.mp hmem
    rw [hval]
    exact hc e (hA.mem_toFinset.mp he) f (hA.mem_toFinset.mp hf)

-- T-A1c (T, corollaries): exact K1 needs infinitely many available tests.
theorem avail_infinite_of_cone_eq {d : ℕ} (hd : 2 ≤ d) {A : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (h : maxConeOf A = maxCone (eball d)) : A.Infinite := by
  exact fun hA => finite_avail_cone_ne hd hA h
theorem avail_infinite_of_V4 {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} {avail : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)}
    (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) (hV4 : SeedOrbitAvailable G r avail) : avail.Infinite := by
  exact (sharpFamily_infinite hd).mono (sharpFamily_subset_avail hG hP1 hK hV4)
theorem seedOrbit_infinite {d : ℕ} (hd : 2 ≤ d) {G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))}
    {r : (Fin d → ℝ) →ᵃ[ℝ] ℝ} (hG : PreservesBody (eball d) G) (hP1 : SharpSeed (eball d) r)
    (hK : BoundaryTransitive (eball d) G) : (seedOrbit G r).Infinite := by
  exact (sharpFamily_infinite hd).mono (sharpFamily_subset_seedOrbit hG hP1 hK)

-- C-A1 (CC): at d = 1 two tests suffice, so `2 ≤ d` is load-bearing in T-A1 and T-A1core.
theorem bit_cone_finite :
    maxConeOf ({sharpEff (fun _ => 1), sharpEff (fun _ => -1)} : Set ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ))
      = maxCone (eball 1) := by
  rw [bit_family_eq]
  exact maxConeOf_sharpFamily (by norm_num)
theorem eball_one_halfspaces :
    ∃ F : Finset ((Fin 1 → ℝ) →ᵃ[ℝ] ℝ), {x : Fin 1 → ℝ | ∀ a ∈ F, 0 ≤ a x} = eball 1 := by
  classical
  refine ⟨{sharpEff (fun _ => 1), sharpEff (fun _ => -1)}, ?_⟩
  ext x
  simp only [Finset.mem_insert, Finset.mem_singleton, forall_eq_or_imp, forall_eq,
    Set.mem_ofPred_eq, mem_eball, sharpEff_apply, Fin.sum_univ_one]
  constructor
  · rintro ⟨h1, h2⟩
    nlinarith
  · intro h
    constructor <;> nlinarith [sq_nonneg (x 0 - 1), sq_nonneg (x 0 + 1)]

-- C-A2 (C, existing): an infinite family, and a countable one, attain equality.
--   `maxConeOf_sharpFamily` (EffectSpace:549), `countable_seedOrbit_cone` (DenseOrbit:403),
--   re-checked by `#print axioms` in this file.

-- C-A3 (C, non-vacuity of T-A1c): the hypotheses of `avail_infinite_of_V4` hold together at
-- every d ≥ 2, with `fullAut d`, the seed `sharpEff (axisVec _)` and `sharpUnitFamily d`
-- (from `not_fullEffects_of_orbit`, EffectSpace:762).
theorem v4_hyps_jointly {d : ℕ} (hd : 2 ≤ d) :
    ∃ (G : Set ((Fin d → ℝ) ≃ᵃ[ℝ] (Fin d → ℝ))) (r : (Fin d → ℝ) →ᵃ[ℝ] ℝ)
      (avail : Set ((Fin d → ℝ) →ᵃ[ℝ] ℝ)),
      PreservesBody (eball d) G ∧ SharpSeed (eball d) r ∧ BoundaryTransitive (eball d) G ∧
        SeedOrbitAvailable G r avail ∧ EffectsOn (eball d) avail := by
  obtain ⟨h1, h2, h3, h4, -, h6, -, -⟩ := not_fullEffects_of_orbit (by omega : 0 < d)
  exact ⟨_, _, _, h1, h2, h3, h4, h6⟩

end OIBridge.FinCapCone

#print axioms OIBridge.FinCapCone.eball_ne_halfspaces
#print axioms OIBridge.FinCapCone.finite_avail_cone_ne
#print axioms OIBridge.FinCapCone.avail_infinite_of_cone_eq
#print axioms OIBridge.FinCapCone.avail_infinite_of_V4
#print axioms OIBridge.FinCapCone.seedOrbit_infinite
#print axioms OIBridge.FinCapCone.bit_cone_finite
#print axioms OIBridge.FinCapCone.eball_one_halfspaces
#print axioms OIBridge.EffectSpace.maxConeOf_sharpFamily
#print axioms OIBridge.DenseOrbit.countable_seedOrbit_cone
#print axioms OIBridge.FinCapCone.v4_hyps_jointly
