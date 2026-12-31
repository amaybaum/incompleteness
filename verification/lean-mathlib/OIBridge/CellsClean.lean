import OIBridge.CellsFew
import OIBridge.CellsRepeat

/-! # Contacts that add no uncertainty can be undone -/
open Filter Topology
namespace OIBridge.Cells
namespace World
open Module
variable {W : World}

/-- fully known states: those that are not mixtures -/
abbrev Known (W : World) (s : W.Sys) : Set (W.E s) := Set.extremePoints ℝ (W.Ω s)

theorem noFlat (X : W.Exact) {a : W.V} (ha : W.Sharp a) : Flat.NoFlat W a :=
  Flat.noFlat_of_question (X.e a) (X.yes ha) (X.yes_only ha)

theorem sharp_known (X : W.Exact) {a : W.V} (ha : W.Sharp a) : a ∈ Known W W.cell := by
  rw [mem_extremePoints]
  refine ⟨ha.1, fun x hx y hy h => ?_⟩
  obtain ⟨s, t, hs, ht, hst, e⟩ := h
  exact noFlat X ha x hx y hy s t hs ht hst e

theorem known_sharp (X : W.Exact) {y : W.V} (hy : y ∈ Known W W.cell) : W.Sharp y := by
  by_contra hn
  obtain ⟨p, hp, q, hq, hne⟩ := X.exists_ne
  have hv : W.u _ (p - q) = 0 := by rw [map_sub, W.Ω_unit hp, W.Ω_unit hq, sub_self]
  rw [mem_extremePoints] at hy
  obtain ⟨s, hs, h1⟩ := Blank.push hy.1 hn hv
  obtain ⟨t, ht, h2⟩ := Blank.push (v := -(p - q)) hy.1 hn (by rw [map_neg, hv, neg_zero])
  have h3 := (hy.2 _ h1 _ h2 ⟨t / (s + t), s / (s + t), by positivity, by positivity, by field_simp; ring, by
    have : t / (s + t) * s - s / (s + t) * t = 0 := by ring
    have h4 : t / (s + t) + s / (s + t) = 1 := by field_simp; ring
    calc _ = (t / (s + t) + s / (s + t)) • y + (t / (s + t) * s - s / (s + t) * t) • (p - q) := by module
      _ = y := by rw [h4, this]; module⟩).1
  have h5 : s • (p - q) = 0 := by simpa using h3
  exact hne (sub_eq_zero.1 ((smul_eq_zero.1 h5).resolve_left hs.ne'))

theorem margL' {s t : W.Sys} {x : W.E s} (hx : x ∈ W.Ω s) (y : W.E t) : W.condL (W.one s) (W.prod x y) = y := by
  rw [W.condL_prod, W.val_one, W.Ω_unit hx, one_smul]
theorem margR' {s t : W.Sys} (x : W.E s) {y : W.E t} (hy : y ∈ W.Ω t) : W.condR (W.one t) (W.prod x y) = x := by
  rw [W.condR_prod, W.val_one, W.Ω_unit hy, one_smul]

theorem known_right {s t : W.Sys} {x : W.E s} {y : W.E t} (hx : x ∈ W.Ω s) (hy : y ∈ W.Ω t)
    (h : W.prod x y ∈ Known W (W.comp s t)) : y ∈ Known W t := by
  rw [mem_extremePoints] at h ⊢
  refine ⟨hy, fun y1 h1 y2 h2 hm => ?_⟩
  obtain ⟨p, q, hp, hq, hpq, e⟩ := hm
  have := h.2 _ (W.prod_mem hx h1) _ (W.prod_mem hx h2) ⟨p, q, hp, hq, hpq, by
    rw [← e, map_add, map_smul, map_smul]⟩
  exact ⟨by simpa [margL' hx] using congrArg (W.condL (W.one s)) this.1,
    by simpa [margL' hx] using congrArg (W.condL (W.one s)) this.2⟩

theorem known_left {s t : W.Sys} {x : W.E s} {y : W.E t} (hx : x ∈ W.Ω s) (hy : y ∈ W.Ω t)
    (h : W.prod x y ∈ Known W (W.comp s t)) : x ∈ Known W s := by
  rw [mem_extremePoints] at h ⊢
  refine ⟨hx, fun y1 h1 y2 h2 hm => ?_⟩
  obtain ⟨p, q, hp, hq, hpq, e⟩ := hm
  have := h.2 _ (W.prod_mem h1 hy) _ (W.prod_mem h2 hy) ⟨p, q, hp, hq, hpq, by
    rw [← e, map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply, LinearMap.smul_apply]⟩
  exact ⟨by simpa [margR' _ hy] using congrArg (W.condR (W.one t)) this.1,
    by simpa [margR' _ hy] using congrArg (W.condR (W.one t)) this.2⟩

theorem prod_known (X : W.Exact) (hU : W.Unlinked) {R : W.Sys} {a : W.V} (ha : W.Sharp a) {y : W.E R}
    (hy : y ∈ Known W R) : W.prod a y ∈ Known W (W.comp W.cell R) := by
  rw [mem_extremePoints] at hy ⊢
  refine ⟨W.prod_mem ha.1 hy.1, fun z1 h1 z2 h2 hm => ?_⟩
  obtain ⟨p, q, hp, hq, hpq, e⟩ := hm
  have e1 := congrArg (W.condR (W.one R)) e
  rw [map_add, map_smul, map_smul, margR' _ hy.1] at e1
  obtain ⟨m1, m2⟩ := noFlat X ha _ (W.condR_one_mem h1) _ (W.condR_one_mem h2) p q hp hq hpq e1
  obtain ⟨y1, k1, rfl⟩ := hU.left h1 ha m1
  obtain ⟨y2, k2, rfl⟩ := hU.left h2 ha m2
  have e2 := congrArg (W.condL (W.one W.cell)) e
  rw [map_add, map_smul, map_smul, margL' ha.1, margL' ha.1, margL' ha.1] at e2
  obtain ⟨n1, n2⟩ := hy.2 _ k1 _ k2 ⟨p, q, hp, hq, hpq, e2⟩
  rw [n1, n2]; exact ⟨rfl, rfl⟩

theorem known_equiv {s t : W.Sys} (e : W.E s ≃ₗ[ℝ] W.E t) (he : ∀ x, e x ∈ W.Ω t ↔ x ∈ W.Ω s)
    {x : W.E t} (hx : x ∈ Known W t) : e.symm x ∈ Known W s := by
  rw [mem_extremePoints] at hx ⊢
  refine ⟨by rw [← he]; simpa using hx.1, fun y1 h1 y2 h2 hm => ?_⟩
  obtain ⟨p, q, hp, hq, hpq, h⟩ := hm
  obtain ⟨n1, n2⟩ := hx.2 _ ((he _).2 h1) _ ((he _).2 h2) ⟨p, q, hp, hq, hpq, by
    rw [← map_smul, ← map_smul, ← map_add, h, LinearEquiv.apply_symm_apply]⟩
  rw [← n1, LinearEquiv.symm_apply_apply]; refine ⟨rfl, ?_⟩
  apply e.injective; rw [n2, n1]

/-! ## Laws of a cell that keep it sharp -/
section cell
variable (X : W.Exact) {T : Module.End ℝ W.V} (hT : ∀ x ∈ W.K, T x ∈ W.K) (hs : ∀ x, W.Sharp x → W.Sharp (T x))
include X

theorem c_not_sharp : ¬ W.Sharp X.c := fun h => by
  have h1 := X.yes h; rw [Exact.val_c (X := X) h] at h1; norm_num at h1

theorem c_mid (x : W.V) : X.c = (1 / 2 : ℝ) • x + (1 / 2 : ℝ) • X.opp x := by simp only [Exact.opp]; module

include hT in
theorem const_of_c (h : W.Sharp (T X.c)) {x : W.V} (hx : x ∈ W.K) : T x = T X.c := by
  refine (noFlat X h _ (hT _ hx) _ (hT _ (Exact.opp_mem (X := X) hx)) (1 / 2) (1 / 2) (by norm_num)
    (by norm_num) (by norm_num) ?_).1
  rw [← map_smul, ← map_smul, ← map_add, ← c_mid X x]

include hT in
theorem u_T (x : W.V) : W.u _ (T x) = W.u _ x := by
  have : W.u _ ∘ₗ T = W.u _ := ext_states fun x hx => by
    change W.u _ (T x) = _; rw [W.Ω_unit (hT x hx), W.Ω_unit hx]
  exact LinearMap.congr_fun this x

include hT hs in
/-- such a law forgets everything or nothing -/
theorem const_or_injective : (∃ s ∈ W.K, ∀ x ∈ W.K, T x = s) ∨ Function.Injective T := by
  by_cases h : Function.Injective T
  · exact .inr h
  left
  rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff] at h
  push Not at h
  obtain ⟨v, hv, h0⟩ := h
  rw [LinearMap.mem_ker] at hv
  obtain ⟨a, ha⟩ := X.exists_sharp
  obtain ⟨t, -, hz⟩ := Blank.ray X ha h0 (by rw [← u_T X hT, hv, map_zero])
  have h1 := hs _ hz
  rw [map_add, map_smul, hv, smul_zero, add_zero] at h1
  exact ⟨_, h1.1, fun x hx => const_of_c X hT h1 hx⟩

include hT hs in
/-- a law that forgets nothing reaches every state -/
theorem onto (hi : Function.Injective T) {y : W.V} (hy : y ∈ W.K) : ∃ x ∈ W.K, T x = y := by
  have hc := Exact.c_mem (X := X)
  obtain ⟨a, ha⟩ := X.exists_sharp
  have hTc : ¬ W.Sharp (T X.c) := fun h => c_not_sharp X (by rw [← hi (const_of_c X hT h ha.1)]; exact ha)
  by_cases h : y = T X.c
  · exact ⟨_, hc, h.symm⟩
  obtain ⟨v, hv⟩ := (LinearMap.injective_iff_surjective.1 hi) (y - T X.c)
  have h0 : v ≠ 0 := fun h' => h (by rw [h', map_zero] at hv; exact (sub_eq_zero.1 hv.symm))
  have hu : W.u _ v = 0 := by
    rw [← u_T X hT, hv, map_sub, W.Ω_unit hy, W.Ω_unit (hT _ hc), sub_self]
  obtain ⟨t, ht, hz⟩ := Blank.ray X ha h0 hu
  by_cases h1 : 1 ≤ t
  · refine ⟨X.c + v, ?_, by rw [map_add, hv]; abel⟩
    have := W.Ω_convex _ hc hz.1 (a := 1 - t⁻¹) (b := t⁻¹) (by rw [sub_nonneg]; exact inv_le_one_of_one_le₀ h1)
      (by positivity) (by ring)
    convert this using 1
    have : t⁻¹ * t = 1 := inv_mul_cancel₀ ht.ne'
    calc X.c + v = X.c + (t⁻¹ * t) • v := by rw [this, one_smul]
      _ = _ := by module
  · push Not at h1
    have h2 := hs _ hz
    exact absurd ((noFlat X h2 _ (hT _ hc) _ hy (1 - t) t (by linarith) ht (by ring) (by
      rw [map_add, map_smul, hv]; module)).1 ▸ h2) hTc

end cell
end World
end OIBridge.Cells
