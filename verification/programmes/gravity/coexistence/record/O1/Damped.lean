import Mathlib
/-! The price of an isotropic wave with damping, dispersion, a finite band of wave numbers and a non-moving (heat) part.
`S r k / k = sin(kr)/(kr)` is the mean of `cos(k n·x)` over directions `n`, `|x| = r`.  Weights `m i` at distances `r i`. -/
open Real MeasureTheory intervalIntegral
namespace Damped

noncomputable def S (r k : ℝ) : ℝ := if r = 0 then k else sin (k*r) / r

theorem S_deriv (r k : ℝ) : HasDerivAt (S r) (cos (k*r)) k := by
  by_cases h : r = 0
  · subst h
    have e : S 0 = fun k => k := by funext k; simp [S]
    rw [e, mul_zero, cos_zero]; exact hasDerivAt_id' k
  · have e : S r = fun k => sin (k*r) / r := by funext k; simp [S, h]
    rw [e]
    have := ((hasDerivAt_id k).mul_const r).sin.div_const r
    refine HasDerivAt.congr_deriv this ?_
    simp only [id, one_mul]; field_simp

theorem S_cont (r : ℝ) : Continuous (S r) :=
  continuous_iff_continuousAt.2 fun k => (S_deriv r k).continuousAt

theorem S_le {r k : ℝ} (hk : 0 ≤ k) : |S r k| ≤ 1*k := by
  rw [one_mul]
  by_cases h : r = 0
  · simp [S, h, abs_of_nonneg hk]
  · have a : |sin (k*r)| ≤ |k*r| := abs_sin_le_abs
    have p : 0 < |r| := abs_pos.2 h
    simp only [S, h, if_false, abs_div]
    rw [div_le_iff₀ p]
    rwa [abs_mul, abs_of_nonneg hk] at a

/-- the direction mean, in the height coordinate `u` (Archimedes: `u = n·x/|x|` is uniform on [-1,1]) -/
theorem mean_height {a : ℝ} (ha : a ≠ 0) : (1/2) * ∫ u in (-1:ℝ)..1, cos (a*u) = sin a / a := by
  rw [intervalIntegral.integral_comp_mul_left (fun x => cos x) ha, integral_cos]
  simp only [smul_eq_mul, mul_one, mul_neg, sin_neg]; field_simp; ring

/-- Anything that varies slowly in `k` is nearly invisible to the test wave: one cell, wherever it is, and a heat mode. -/
theorem osc {ω v P P' : ℝ → ℝ} {t κ0 κ h : ℝ} (ht : 0 < t) (hκ : κ0 ≤ κ)
    (dω : ∀ k, HasDerivAt ω (v k) k) (cv : Continuous v) (dP : ∀ k, HasDerivAt P (P' k) k) (cP : Continuous P')
    (b0 : ∀ k ∈ Set.Icc κ0 κ, |P k| ≤ h*k) (b1 : ∀ k ∈ Set.Icc κ0 κ, |P' k| ≤ h) :
    |∫ k in κ0..κ, v k * cos (ω k * t) * P k| ≤ 2*h*κ/t := by
  have cω : Continuous ω := continuous_iff_continuousAt.2 fun k => (dω k).continuousAt
  have cP0 : Continuous P := continuous_iff_continuousAt.2 fun k => (dP k).continuousAt
  have d1 : ∀ k : ℝ, HasDerivAt (fun k => sin (ω k*t) / t) (v k * cos (ω k*t)) k := by
    intro k
    have := ((dω k).mul_const t).sin.div_const t
    refine HasDerivAt.congr_deriv this ?_
    field_simp
  have c1 : Continuous fun k : ℝ => v k * cos (ω k*t) := by fun_prop
  have ip := integral_deriv_mul_eq_sub (a := κ0) (b := κ) (u := fun k => sin (ω k*t) / t) (v := P)
    (u' := fun k => v k * cos (ω k*t)) (v' := P')
    (fun x _ => d1 x) (fun x _ => dP x) (c1.intervalIntegrable _ _) (cP.intervalIntegrable _ _)
  have i1 : IntervalIntegrable (fun k => v k * cos (ω k*t) * P k) volume κ0 κ := (c1.mul cP0).intervalIntegrable _ _
  have c3 : Continuous fun k : ℝ => sin (ω k*t) / t * P' k := by fun_prop
  rw [intervalIntegral.integral_add i1 (c3.intervalIntegrable _ _)] at ip
  have sb : ∀ k, |sin (ω k*t) / t| ≤ 1/t := by
    intro k; rw [abs_div, abs_of_pos ht]; gcongr; exact abs_sin_le_one _
  have e1 : κ ∈ Set.Icc κ0 κ := ⟨hκ, le_rfl⟩
  have e0 : κ0 ∈ Set.Icc κ0 κ := ⟨le_rfl, hκ⟩
  have t1 : |sin (ω κ*t) / t * P κ| ≤ 1/t * (h*κ) := by
    rw [abs_mul]; exact mul_le_mul (sb _) (b0 _ e1) (abs_nonneg _) (by positivity)
  have t0 : |sin (ω κ0*t) / t * P κ0| ≤ 1/t * (h*κ0) := by
    rw [abs_mul]; exact mul_le_mul (sb _) (b0 _ e0) (abs_nonneg _) (by positivity)
  have t2 : |∫ k in κ0..κ, sin (ω k*t) / t * P' k| ≤ 1/t*h * (κ-κ0) := by
    have := intervalIntegral.norm_integral_le_of_norm_le_const (a := κ0) (b := κ) (C := 1/t*h)
      (f := fun k => sin (ω k*t) / t * P' k) (by
        intro k hk
        rw [Set.uIoc_of_le hκ] at hk
        rw [Real.norm_eq_abs, abs_mul]
        exact mul_le_mul (sb _) (b1 _ ⟨hk.1.le, hk.2⟩) (abs_nonneg _) (by positivity))
    rwa [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.2 hκ)] at this
  have e : 2*h*κ/t = 1/t*(h*κ) + 1/t*(h*κ0) + 1/t*h*(κ-κ0) := by ring
  rw [e]
  rw [abs_le] at *
  constructor <;> linarith [t1.1, t1.2, t0.1, t0.2, t2.1, t2.2]

/-- **The price of a wave, general form.** On the band `[κ0,κ]` the direction-averaged response is
`P k / k + A k · cos(ω k · t)` up to `ε`; `P` is any slowly varying part, `A ≥ a` the surviving amplitude, `ω' = v ≥ 0`. -/
theorem price {ι : Type*} (s : Finset ι) (m r : ι → ℝ) {ω v P P' A : ℝ → ℝ} {t κ0 κ h a ε : ℝ}
    (ht : 0 < t) (h0 : 0 ≤ κ0) (hκ : κ0 ≤ κ) (ha : 0 ≤ a)
    (dω : ∀ k, HasDerivAt ω (v k) k) (cv : Continuous v) (hv : ∀ k ∈ Set.Icc κ0 κ, 0 ≤ v k)
    (dP : ∀ k, HasDerivAt P (P' k) k) (cP : Continuous P')
    (b0 : ∀ k ∈ Set.Icc κ0 κ, |P k| ≤ h*k) (b1 : ∀ k ∈ Set.Icc κ0 κ, |P' k| ≤ h)
    (hA : ∀ k ∈ Set.Icc κ0 κ, a ≤ A k)
    (H : ∀ k ∈ Set.Icc κ0 κ, |∑ i ∈ s, m i * S (r i) k - (P k + k * (A k * cos (ω k * t)))| ≤ ε * k) :
    (a/2 - ε) * (∫ k in κ0..κ, v k * k) - a*κ/(2*t) - 2*h*κ/t ≤ 2*κ/t * ∑ i ∈ s, |m i| := by
  have cω : Continuous ω := continuous_iff_continuousAt.2 fun k => (dω k).continuousAt
  have cP0 : Continuous P := continuous_iff_continuousAt.2 fun k => (dP k).continuousAt
  have cR : Continuous fun k : ℝ => v k * cos (ω k*t) * ∑ i ∈ s, m i * S (r i) k := by
    have := fun i => S_cont (r i)
    fun_prop
  have up : |∫ k in κ0..κ, v k * cos (ω k*t) * ∑ i ∈ s, m i * S (r i) k| ≤ 2*κ/t * ∑ i ∈ s, |m i| := by
    have e : ∫ k in κ0..κ, v k * cos (ω k*t) * ∑ i ∈ s, m i * S (r i) k
        = ∑ i ∈ s, m i * ∫ k in κ0..κ, v k * cos (ω k*t) * S (r i) k := by
      simp_rw [Finset.mul_sum, ← intervalIntegral.integral_const_mul]
      rw [intervalIntegral.integral_finsetSum]
      · refine Finset.sum_congr rfl fun i _ => intervalIntegral.integral_congr fun k _ => ?_
        ring
      · intro i _
        have := S_cont (r i)
        exact Continuous.intervalIntegrable (by fun_prop) _ _
    rw [e, Finset.mul_sum]
    refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [abs_mul, mul_comm]
    refine mul_le_mul_of_nonneg_right ?_ (abs_nonneg _)
    have := osc (h := 1) ht hκ dω cv (S_deriv (r i)) (by fun_prop)
      (fun k hk => S_le (h0.trans hk.1)) (fun k _ => abs_cos_le_one _)
    simpa using this
  have hp := osc ht hκ dω cv dP cP b0 b1
  have two := osc (P := fun k => k) (P' := fun _ => 1) (h := 1) (t := 2*t) (by positivity) hκ dω cv
    (fun k => hasDerivAt_id' k) continuous_const
    (fun k hk => by rw [abs_of_nonneg (h0.trans hk.1), one_mul]) (fun k _ => by simp)
  have cT : Continuous fun k : ℝ => v k * cos (ω k*t) * P k := by fun_prop
  have c2 : Continuous fun k : ℝ => v k * cos (ω k*(2*t)) * k := by fun_prop
  have ck : Continuous fun k : ℝ => v k * k := by fun_prop
  have lo : ∫ k in κ0..κ, ((a/2-ε) * (v k * k) + a/2 * (v k * cos (ω k*(2*t)) * k))
      ≤ ∫ k in κ0..κ, (v k * cos (ω k*t) * (∑ i ∈ s, m i * S (r i) k) - v k * cos (ω k*t) * P k) := by
    refine integral_mono_on hκ (Continuous.intervalIntegrable (by fun_prop) _ _)
      ((cR.sub cT).intervalIntegrable _ _) fun k hk => ?_
    have k0 := h0.trans hk.1
    have vk := hv k hk
    have c : cos (ω k*(2*t)) = 2*cos (ω k*t)^2 - 1 := by rw [← cos_two_mul]; ring_nf
    have x := H k hk
    set R := ∑ i ∈ s, m i * S (r i) k
    set C := cos (ω k*t)
    have y : -(ε*k) ≤ C * (R - (P k + k*(A k*C))) := by
      have : |C * (R - (P k + k*(A k*C)))| ≤ 1*(ε*k) := by
        rw [abs_mul]; exact mul_le_mul (abs_cos_le_one _) x (abs_nonneg _) (by norm_num)
      linarith [(abs_le.1 this).1]
    have z : a*(k*C^2) ≤ A k*(k*C^2) := mul_le_mul_of_nonneg_right (hA k hk) (by positivity)
    rw [c]
    have f : v k * (a*(k*C^2) - ε*k) ≤ v k * (C*R - C*P k) := by
      apply mul_le_mul_of_nonneg_left _ vk
      nlinarith
    calc _ = v k * (a*(k*C^2) - ε*k) := by ring
      _ ≤ _ := f
      _ = _ := by ring
  rw [intervalIntegral.integral_sub (cR.intervalIntegrable _ _) (cT.intervalIntegrable _ _),
    intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
    intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul] at lo
  have w := mul_le_mul_of_nonneg_left (abs_le.1 two).1 (by positivity : 0 ≤ a/2)
  have q : a/2 * -(2*1*κ/(2*t)) = -(a*κ/(2*t)) := by field_simp
  rw [q] at w
  linarith [(abs_le.1 up).2, (abs_le.1 hp).1]

/-- **Damped sound beside a heat mode**: response `h·exp(-D k² t) + b·exp(-Γ k² t)·cos(c k t)`, error `ε`, asked for only at
the wave numbers with `2 Γ k² t ≤ 1`.  The weight of changed cells grows at least like `√t`. -/
theorem damped_sound {ι : Type*} (s : Finset ι) (m r : ι → ℝ) {c Γ D b h t ε : ℝ}
    (ht : 0 < t) (hc : 0 ≤ c) (hΓ : 0 < Γ) (hD : 0 ≤ D) (hb : 0 ≤ b) (hh : 0 ≤ h)
    (H : ∀ k, 0 ≤ k → 2*Γ*k^2*t ≤ 1 → |∑ i ∈ s, m i * S (r i) k
      - k * (h * exp (-(D*k^2*t)) + b * exp (-(Γ*k^2*t)) * cos (c*k*t))| ≤ ε * k) :
    c * √(t/(2*Γ)) * (b*exp (-(1/2)) - 2*ε)/8 - b/4 - h ≤ ∑ i ∈ s, |m i| := by
  set κ := √(1/(2*Γ*t)) with hκd
  have hκ : 0 < κ := by positivity
  have sq : κ^2 = 1/(2*Γ*t) := Real.sq_sqrt (by positivity)
  have band : ∀ k ∈ Set.Icc 0 κ, 2*Γ*k^2*t ≤ 1 := by
    intro k hk
    have : k^2 ≤ κ^2 := pow_le_pow_left₀ hk.1 hk.2 2
    rw [sq] at this
    have e : 2*Γ*(1/(2*Γ*t))*t = 1 := by field_simp
    calc 2*Γ*k^2*t ≤ 2*Γ*(1/(2*Γ*t))*t := by gcongr
      _ = 1 := e
  have dP : ∀ k, HasDerivAt (fun k => k*(h*exp (-(D*k^2*t)))) (h*(exp (-(D*k^2*t))*(1-2*(D*k^2*t)))) k := by
    intro k
    have g : HasDerivAt (fun k : ℝ => -(D*k^2*t)) (-(D*(2*k)*t)) k := by
      have := ((hasDerivAt_pow 2 k).const_mul (-D)).mul_const t
      refine (this.congr_deriv ?_).congr_of_eventuallyEq (.of_forall fun k => ?_)
      · simp
      · simp
    refine HasDerivAt.congr_deriv ((hasDerivAt_id' k).mul (g.exp.const_mul h)) ?_
    ring
  have p := price s m r (ω := fun k => c*k) (v := fun _ => c) (P := fun k => k*(h*exp (-(D*k^2*t))))
    (A := fun k => b*exp (-(Γ*k^2*t))) (a := b*exp (-(1/2))) (κ0 := 0) (κ := κ) (h := h) (ε := ε) ht le_rfl hκ.le
    (by positivity) (fun k => by simpa using (hasDerivAt_id' k).const_mul c) continuous_const (fun _ _ => hc) dP
    (by fun_prop)
    (by
      intro k hk
      have k0 := hk.1
      rw [abs_of_nonneg (by positivity), mul_comm h k]
      apply mul_le_mul_of_nonneg_left _ k0
      have : exp (-(D*k^2*t)) ≤ 1 := exp_le_one_iff.2 (by have : 0 ≤ D*k^2*t := by positivity
                                                          linarith)
      nlinarith)
    (by
      intro k hk
      have x0 : 0 ≤ D*k^2*t := by positivity
      set x := D*k^2*t
      rw [abs_mul, abs_of_nonneg hh]
      have e1 : 1 + x ≤ exp x := by linarith [add_one_le_exp x]
      have e2 : exp (-x) * exp x = 1 := by rw [← exp_add]; simp
      have ep := exp_pos (-x)
      have e4 : 1 + 2*x ≤ 2 * exp x + 0 := by linarith
      have up : |exp (-x)*(1-2*x)| ≤ 1 := by
        rw [abs_le]
        constructor
        · have q : x ≤ exp (x-1) := by linarith [add_one_le_exp (x-1)]
          have q2 : exp (x-1) = exp x * exp (-1) := by rw [← exp_add]; ring_nf
          have q3 : exp (-1) ≤ 1/2 := by
            have : (2:ℝ) ≤ exp 1 := by linarith [add_one_le_exp (1:ℝ)]
            rw [exp_neg]; rw [inv_eq_one_div]; exact one_div_le_one_div_of_le (by norm_num) this
          have q4 : 2*x ≤ exp x := by nlinarith [exp_pos x]
          nlinarith
        · nlinarith
      calc h*|exp (-x)*(1-2*x)| ≤ h*1 := mul_le_mul_of_nonneg_left up hh
        _ = h := mul_one h)
    (by
      intro k hk
      apply mul_le_mul_of_nonneg_left _ hb
      apply exp_le_exp.2
      have := band k hk
      linarith)
    (by
      intro k hk
      have := H k hk.1 (band k hk)
      rw [show k * (h * exp (-(D*k^2*t)) + b * exp (-(Γ*k^2*t)) * cos (c*k*t))
        = k*(h*exp (-(D*k^2*t))) + k*(b*exp (-(Γ*k^2*t))*cos (c*k*t)) by ring] at this
      exact this)
  rw [intervalIntegral.integral_const_mul, integral_id] at p
  have tk : √(t/(2*Γ)) = κ*t := by
    have : t/(2*Γ) = (κ*t)^2 := by rw [mul_pow, sq]; field_simp
    rw [this, Real.sqrt_sq (by positivity)]
  rw [tk]
  have pos : 0 < 2*κ/t := by positivity
  have E1 : exp (-(1/2):ℝ) ≤ 1 := exp_le_one_iff.2 (by norm_num)
  refine le_of_mul_le_mul_left (le_trans ?_ p) pos
  have id1 : (b*exp (-(1/2))/2 - ε) * (c*((κ^2-0^2)/2)) - b*exp (-(1/2))*κ/(2*t) - 2*h*κ/t
     = 2*κ/t * (c*(κ*t)*(b*exp (-(1/2)) - 2*ε)/8 - b*exp (-(1/2))/4 - h) := by field_simp; ring
  rw [id1]
  apply mul_le_mul_of_nonneg_left _ pos.le
  nlinarith

/-- **No bounded number for damped sound.** If the damped law holds at all times with an error below 0.3 of the sound
amplitude, the weight of changed cells exceeds every bound at all late times. -/
theorem damped_unbounded {ι : ℝ → Type*} (s : ∀ t, Finset (ι t)) (m r : ∀ t, ι t → ℝ) {c Γ D b h ε : ℝ}
    (hc : 0 < c) (hΓ : 0 < Γ) (hD : 0 ≤ D) (hb : 0 ≤ b) (hh : 0 ≤ h) (hε : 2*ε < b*exp (-(1/2)))
    (H : ∀ t, 0 < t → ∀ k, 0 ≤ k → 2*Γ*k^2*t ≤ 1 → |∑ i ∈ s t, m t i * S (r t i) k
      - k * (h * exp (-(D*k^2*t)) + b * exp (-(Γ*k^2*t)) * cos (c*k*t))| ≤ ε * k) (B : ℝ) :
    ∃ t0, ∀ t, t0 < t → B < ∑ i ∈ s t, |m t i| := by
  set g := b*exp (-(1/2)) - 2*ε
  have hg : 0 < g := by simp only [g]; linarith
  set N := (|B| + b/4 + h)*8/(c*g)
  have hN : 0 ≤ N := by positivity
  refine ⟨2*Γ*N^2, fun t h1 => ?_⟩
  have ht : 0 < t := lt_of_le_of_lt (by positivity) h1
  have p := damped_sound (s t) (m t) (r t) ht hc.le hΓ hD hb hh (H t ht)
  have q : N < √(t/(2*Γ)) := by
    apply Real.lt_sqrt_of_sq_lt
    rw [lt_div_iff₀ (by positivity)]; linarith
  have q2 : c*N*g/8 < c*√(t/(2*Γ))*g/8 := by gcongr
  have q3 : c*N*g/8 = |B| + b/4 + h := by simp only [N]; field_simp
  linarith [le_abs_self B]

end Damped
#print axioms Damped.mean_height
#print axioms Damped.price
#print axioms Damped.damped_sound
#print axioms Damped.damped_unbounded
