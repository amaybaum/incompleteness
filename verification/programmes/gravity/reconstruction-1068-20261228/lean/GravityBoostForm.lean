import Mathlib

/-!
# No exact boost form for a stationary field on a lattice

Critic K1's "exact repair" (K1/REPORT-C.md, section 1), with weaker hypotheses: no derivative of
`F` is used, and mean-square continuity in time replaces a finite variance of the rate.
-/

open MeasureTheory ProbabilityTheory Filter Topology

noncomputable section

namespace GravityBoostForm

/-- Cells of the lattice `ℤ^d`. -/
abbrev Cell (d : ℕ) := Fin d → ℤ

/-- Squared Euclidean length of a lattice vector. -/
def nsq {d : ℕ} (x : Cell d) : ℝ := ∑ i, (x i : ℝ) ^ 2

/-- Cell at distance `n` along the axis `i`. -/
def axisCell {d : ℕ} (i : Fin d) (n : ℕ) : Cell d := Pi.single i (n : ℤ)

lemma nsq_axisCell {d : ℕ} (i : Fin d) (n : ℕ) : nsq (axisCell i n) = (n:ℝ) ^ 2 := by
  rw [nsq, Finset.sum_eq_single i]
  · simp [axisCell]
  · intro j _ hj; simp [axisCell, Pi.single_eq_of_ne hj]
  · simp

/-- **Statement about the function `C(x,t)` alone.**  Let `C : ℤ^d × ℝ → ℝ`, `d ≥ 1`, be bounded,
continuous in `t`, with second time differences `|C(x,t+h) - 2C(x,t) + C(x,t-h)| ≤ D(h)`,
`D(h) → 0` as `h → 0`, uniformly in `x` and `t` (for example `D(h) = w h²` when
`|∂²C/∂t²| ≤ w`).  If `C(x,t) = F(|x|² - c²t²)` for all cells `x` and all times `t`, `c > 0`, then
`F s = F 0` for **every real** `s`.
Nothing is assumed about `F`: no continuity, no derivatives, no bound.
Not stated: anything for approximate boost form, or for discrete time. -/
theorem boost_form_constant {d : ℕ} (hd : 0 < d) {C : Cell d → ℝ → ℝ} {F D : ℝ → ℝ} {v c : ℝ}
    (hc : 0 < c) (hF : ∀ x t, C x t = F (nsq x - c ^ 2 * t ^ 2)) (hv : ∀ x t, |C x t| ≤ v)
    (hcont : ∀ x, Continuous (C x)) (hD : Tendsto D (𝓝 0) (𝓝 0))
    (h2 : ∀ x t h, |C x (t + h) - 2 * C x t + C x (t - h)| ≤ D h) :
    ∀ s, F s = F 0 := by
  set y : ℕ → Cell d := axisCell ⟨0, hd⟩ with hy
  have hny : ∀ n, nsq (y n) = (n:ℝ) ^ 2 := nsq_axisCell _
  have hC : ∀ (n : ℕ) (a : ℝ), C (y n) (a / c) = F ((n:ℝ) ^ 2 - a ^ 2) := by
    intro n a; rw [hF, hny]; congr 1; field_simp
  have rep : ∀ (n : ℕ) (s : ℝ), s ≤ (n:ℝ) ^ 2 → F s = C (y n) (√((n:ℝ) ^ 2 - s) / c) := by
    intro n s hs
    rw [hC, Real.sq_sqrt (by linarith)]; congr 1; ring
  have big : ∀ s : ℝ, ∃ n : ℕ, s < (n:ℝ) ^ 2 := by
    intro s
    obtain ⟨n, hn⟩ := exists_nat_gt (max s 1)
    have a := (le_max_left _ _).trans_lt hn
    have b := (le_max_right _ _).trans_lt hn
    exact ⟨n, by nlinarith⟩
  have hFv : ∀ s, |F s| ≤ v := by
    intro s
    obtain ⟨n, hn⟩ := big s
    rw [rep n s hn.le]; exact hv _ _
  -- `F` is continuous because `C` is continuous in time
  have hFc : Continuous F := by
    refine continuous_iff_continuousAt.2 fun s₀ => ?_
    obtain ⟨n, hn⟩ := big s₀
    have hg : Continuous fun s : ℝ => C (y n) (√((n:ℝ) ^ 2 - s) / c) :=
      (hcont _).comp (by fun_prop)
    refine hg.continuousAt.congr ?_
    filter_upwards [Iio_mem_nhds hn] with s hs using (rep n s (le_of_lt hs)).symm
  -- midpoint identity, from ever more distant cells
  have mid : ∀ s u, F (s - u) - 2 * F s + F (s + u) = 0 := by
    intro s u
    set τ : ℕ → ℝ := fun n => √((n:ℝ) ^ 2 - s) with hτ
    have h1 : Tendsto (fun n : ℕ => (n:ℝ) ^ 2 - s) atTop atTop :=
      tendsto_atTop_add_const_right _ _
        ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)
    have hτt : Tendsto τ atTop atTop := Real.tendsto_sqrt_atTop.comp h1
    set e : ℕ → ℝ := fun n => u / (2 * τ n) with he
    have het : Tendsto e atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (hτt.const_mul_atTop two_pos)
    have hle : ∀ᶠ n in atTop,
        |F (s - u - e n ^ 2) - 2 * F s + F (s + u - e n ^ 2)| ≤ D (e n / c) := by
      filter_upwards [hτt.eventually_gt_atTop 0, h1.eventually_ge_atTop 0] with n hn hn'
      have hsq : τ n ^ 2 = (n:ℝ) ^ 2 - s := Real.sq_sqrt hn'
      have hte : 2 * τ n * e n = u := by simp only [he]; field_simp
      have := h2 (y n) (τ n / c) (e n / c)
      rw [← add_div, ← sub_div, hC, hC, hC] at this
      convert this using 4
      · congr 1; linear_combination hsq + hte
      · congr 2; linear_combination hsq
      · linear_combination hsq - hte
    have he2 : Tendsto (fun n => e n ^ 2) atTop (𝓝 0) := by simpa using het.pow 2
    have l1 : Tendsto (fun n => F (s - u - e n ^ 2)) atTop (𝓝 (F (s - u))) :=
      (hFc.tendsto _).comp (by simpa using he2.const_sub (s - u))
    have l2 : Tendsto (fun n => F (s + u - e n ^ 2)) atTop (𝓝 (F (s + u))) :=
      (hFc.tendsto _).comp (by simpa using he2.const_sub (s + u))
    have l3 := ((l1.sub_const (2 * F s)).add l2).abs
    have l4 : Tendsto (fun n => D (e n / c)) atTop (𝓝 0) :=
      hD.comp (by simpa using het.div_const c)
    exact abs_nonpos_iff.1 (le_of_tendsto_of_tendsto l3 l4 hle)
  intro s
  have ap : ∀ k : ℕ, F (k * s) = F 0 + k * (F s - F 0) ∧
      F ((k + 1 : ℕ) * s) = F 0 + (k + 1 : ℕ) * (F s - F 0) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      have := mid ((k + 1 : ℕ) * s) s
      have a : ((k + 1 : ℕ) : ℝ) * s - s = k * s := by push_cast; ring
      have b : ((k + 1 : ℕ) : ℝ) * s + s = ((k + 1 + 1 : ℕ) : ℝ) * s := by push_cast; ring
      rw [a, b, ih.1, ih.2] at this
      push_cast at this ⊢
      linarith
  by_contra hne
  have hpos : 0 < |F s - F 0| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨k, hk⟩ := exists_nat_gt (2 * v / |F s - F 0|)
  rw [div_lt_iff₀ hpos] at hk
  have h3 : (k:ℝ) * (F s - F 0) = F (k * s) - F 0 := by rw [(ap k).1]; ring
  have h4 : (k:ℝ) * |F s - F 0| = |F (k * s) - F 0| := by
    rw [← h3, abs_mul, Nat.abs_cast]
  have h5 := abs_sub (F (k * s)) (F 0)
  linarith [hFv (k * s), hFv 0]

section process
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- Cauchy–Schwarz for covariances. -/
lemma cov_sq_le {U V : Ω → ℝ} (hU : MemLp U 2 P) (hV : MemLp V 2 P) :
    cov[U, V; P] ^ 2 ≤ Var[U; P] * Var[V; P] := by
  have h : ∀ l : ℝ, 0 ≤ Var[V; P] * (l * l) + 2 * cov[U, V; P] * l + Var[U; P] := by
    intro l
    have := variance_nonneg (U + l • V) P
    rw [variance_add hU (hV.const_smul l), variance_smul, covariance_smul_right] at this
    linarith
  have := discrim_le_zero h
  rw [discrim] at this
  linarith

/-- A random field on `ℤ^d` with continuous time and finite variances whose covariances don't
change under shifts in space and time.  Means are not restricted. -/
structure Stationary {d : ℕ} (X : Cell d → ℝ → Ω → ℝ) (P : Measure Ω) : Prop where
  memLp : ∀ x t, MemLp (X x t) 2 P
  shift : ∀ x y t s, cov[X (x + y) (t + s), X y s; P] = cov[X x t, X 0 0; P]

/-- **No exact boost form for a stationary field on a lattice.**  `X x t` is a random field on
`ℤ^d`, `d ≥ 1`, `t ∈ ℝ`, with finite variances and covariances invariant under shifts in space and
time, continuous in mean square in time (`Var[X₀(h) - X₀(0)] → 0`; a finite variance of the rate
implies this, see `mean_square_continuous_of_rate`).  Suppose
`Cov(X_x(t), X_0(0)) = F(|x|² - c²t²)` for all `x`, `t`, with some `c > 0` and any function `F`.
Then (1) `F` has the same value at every real number, so all covariances are equal; (2) if the
equal-time covariances tend to 0 along some sequence of cells, every `X x t` is almost surely equal
to its mean.
Not stated: anything about approximate boost form, discrete time, or states without a finite
variance. -/
theorem no_exact_boost_form {d : ℕ} (hd : 0 < d) {X : Cell d → ℝ → Ω → ℝ} (hX : Stationary X P)
    (hms : Tendsto (fun h => Var[X 0 h - X 0 0; P]) (𝓝 0) (𝓝 0))
    {F : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hF : ∀ x t, cov[X x t, X 0 0; P] = F (nsq x - c ^ 2 * t ^ 2)) :
    (∀ s, F s = F 0) ∧
    ((∃ y : ℕ → Cell d, Tendsto (fun n => cov[X (y n) 0, X 0 0; P]) atTop (𝓝 0)) →
      ∀ x t, ∀ᵐ ω ∂P, X x t ω = ∫ ω', X x t ω' ∂P) := by
  set C : Cell d → ℝ → ℝ := fun x t => cov[X x t, X 0 0; P] with hCdef
  have hm := hX.memLp
  have hvar : ∀ x t, Var[X x t; P] = C 0 0 := by
    intro x t
    rw [← covariance_self (hm x t).aemeasurable]
    simpa using hX.shift 0 x 0 t
  have h00 : 0 ≤ C 0 0 := hvar 0 0 ▸ variance_nonneg _ _
  have hdiff : ∀ x t h, Var[X x (t + h) - X x t; P] = 2 * C 0 0 - 2 * C 0 h := by
    intro x t h
    rw [variance_sub (hm _ _) (hm _ _), hvar, hvar]
    have : cov[X x (t + h), X x t; P] = C 0 h := by
      have := hX.shift 0 x h t
      rwa [zero_add, add_comm h t] at this
    rw [this]; ring
  set D : ℝ → ℝ := fun h => Var[X 0 h - X 0 0; P] with hDdef
  have hDh : ∀ x t h, Var[X x (t + h) - X x t; P] = D h := by
    intro x t h
    rw [hdiff]
    have := hdiff 0 0 h
    rw [zero_add] at this
    exact this.symm
  have hD0 : ∀ h, 0 ≤ D h := fun h => variance_nonneg _ _
  have hv : ∀ x t, |C x t| ≤ C 0 0 := by
    intro x t
    have := cov_sq_le (hm x t) (hm 0 0)
    rw [hvar, hvar] at this
    exact abs_le_of_sq_le_sq (by rw [sq (C 0 0)]; exact this) h00
  have hcont : ∀ x, Continuous (C x) := by
    intro x
    refine continuous_iff_continuousAt.2 fun t => ?_
    have hb : ∀ h, |C x (t + h) - C x t| ≤ √(D h * C 0 0) := by
      intro h
      refine Real.abs_le_sqrt ?_
      have := cov_sq_le ((hm x (t + h)).sub (hm x t)) (hm 0 0)
      rwa [covariance_sub_left (hm _ _) (hm _ _) (hm _ _), hDh, hvar] at this
    have hs : Tendsto (fun h => √(D h * C 0 0)) (𝓝 0) (𝓝 0) := by
      have := (Real.continuous_sqrt.tendsto _).comp (hms.mul_const (C 0 0))
      simpa [Function.comp_def] using this
    have h1 : Tendsto (fun h => C x (t + h) - C x t) (𝓝 0) (𝓝 0) :=
      squeeze_zero_norm (fun h => by rw [Real.norm_eq_abs]; exact hb h) hs
    have h2 : Tendsto (fun h => C x (t + h)) (𝓝 0) (𝓝 (C x t)) := by
      simpa using h1.add_const (C x t)
    have h3 : Tendsto (fun s : ℝ => s - t) (𝓝 t) (𝓝 0) := by
      have : Continuous fun s : ℝ => s - t := by fun_prop
      simpa using this.tendsto t
    simpa [ContinuousAt, Function.comp_def] using h2.comp h3
  have h2 : ∀ x t h, |C x (t + h) - 2 * C x t + C x (t - h)| ≤ D h := by
    intro x t h
    have e1 : cov[X x (t + h), X 0 h; P] = C x t := by simpa using hX.shift x 0 t h
    have e2 : cov[X x t, X 0 h; P] = C x (t - h) := by simpa using hX.shift x 0 (t - h) h
    have key := cov_sq_le ((hm x (t + h)).sub (hm x t)) ((hm 0 h).sub (hm 0 0))
    rw [covariance_sub_sub (hm _ _) (hm _ _) (hm _ _) (hm _ _), e1, e2, hDh] at key
    refine abs_le_of_sq_le_sq ?_ (hD0 h)
    calc (C x (t + h) - 2 * C x t + C x (t - h)) ^ 2
        = (C x t - C x (t + h) - C x (t - h) + C x t) ^ 2 := by ring
      _ ≤ D h * D h := key
      _ = D h ^ 2 := by ring
  have hconst := boost_form_constant hd hc hF hv hcont hms h2
  refine ⟨hconst, fun ⟨y, hy⟩ x t => ?_⟩
  have hF0 : F 0 = 0 := by
    refine tendsto_nhds_unique ?_ hy
    refine tendsto_const_nhds.congr fun n => ?_
    rw [hF]; exact (hconst _).symm
  refine ae_eq_integral_of_variance_eq_zero (hm x t) ?_
  rw [hvar]
  show cov[X 0 0, X 0 0; P] = 0
  rw [hF, hconst, hF0]

omit [IsProbabilityMeasure P] in
/-- If the difference quotients at time 0 have bounded variance (in particular if the field has a
mean-square derivative at time 0, a rate with finite variance), then the field is continuous in mean
square at time 0. -/
theorem mean_square_continuous_of_rate {d : ℕ} {X : Cell d → ℝ → Ω → ℝ} {w : ℝ}
    (hw : ∀ᶠ h in 𝓝[≠] (0:ℝ), Var[h⁻¹ • (X 0 h - X 0 0); P] ≤ w) :
    Tendsto (fun h => Var[X 0 h - X 0 0; P]) (𝓝 0) (𝓝 0) := by
  have hz : Var[X 0 0 - X 0 0; P] = 0 := by rw [sub_self]; exact variance_zero P
  have hb : ∀ᶠ h in 𝓝 (0:ℝ), Var[X 0 h - X 0 0; P] ≤ h ^ 2 * |w| := by
    rw [eventually_nhdsWithin_iff] at hw
    filter_upwards [hw] with h hh
    by_cases h0 : h = 0
    · subst h0; rw [hz]; positivity
    · have := hh h0
      rw [variance_smul, inv_pow, inv_mul_eq_div, div_le_iff₀ (by positivity)] at this
      nlinarith [le_abs_self w, sq_nonneg h]
  refine squeeze_zero' (Eventually.of_forall fun h => variance_nonneg _ _) hb ?_
  have : Continuous fun h : ℝ => h ^ 2 * |w| := by fun_prop
  simpa using this.tendsto 0

/-- **Finite variance and finite variance of the rate** (the form in which K1 states it). -/
theorem no_exact_boost_form_of_rate {d : ℕ} (hd : 0 < d) {X : Cell d → ℝ → Ω → ℝ}
    (hX : Stationary X P) {w : ℝ}
    (hw : ∀ᶠ h in 𝓝[≠] (0:ℝ), Var[h⁻¹ • (X 0 h - X 0 0); P] ≤ w)
    {F : ℝ → ℝ} {c : ℝ} (hc : 0 < c)
    (hF : ∀ x t, cov[X x t, X 0 0; P] = F (nsq x - c ^ 2 * t ^ 2)) :
    (∀ s, F s = F 0) ∧
    ((∃ y : ℕ → Cell d, Tendsto (fun n => cov[X (y n) 0, X 0 0; P]) atTop (𝓝 0)) →
      ∀ x t, ∀ᵐ ω ∂P, X x t ω = ∫ ω', X x t ω' ∂P) :=
  no_exact_boost_form hd hX (mean_square_continuous_of_rate hw) hc hF

/-- **The hypotheses can be met**, by exactly the case that remains: one random variable, the same
at all cells and times. -/
example {d : ℕ} {ξ : Ω → ℝ} (hξ : MemLp ξ 2 P) :
    Stationary (fun (_ : Cell d) (_ : ℝ) => ξ) P ∧
    Tendsto (fun _ : ℝ => Var[ξ - ξ; P]) (𝓝 0) (𝓝 0) ∧
    ∀ (x : Cell d) (t : ℝ), cov[ξ, ξ; P] = (fun _ : ℝ => cov[ξ, ξ; P]) (nsq x - 1 ^ 2 * t ^ 2) := by
  refine ⟨⟨fun _ _ => hξ, fun _ _ _ _ => rfl⟩, ?_, fun _ _ => rfl⟩
  rw [sub_self, variance_zero]; exact tendsto_const_nhds

/-! ### How far a field must miss the boost form -/

omit [IsProbabilityMeasure P] in
lemma Stationary.var_eq {d : ℕ} {X : Cell d → ℝ → Ω → ℝ} (hX : Stationary X P) (x : Cell d)
    (t : ℝ) : Var[X x t; P] = Var[X 0 0; P] := by
  rw [← covariance_self (hX.memLp x t).aemeasurable, ← covariance_self (hX.memLp 0 0).aemeasurable]
  simpa using hX.shift 0 x 0 t

/-- Covariances change little over a short time, uniformly in the distance. -/
lemma Stationary.cov_time {d : ℕ} {X : Cell d → ℝ → Ω → ℝ} (hX : Stationary X P) (x : Cell d)
    (t h : ℝ) : |cov[X x (t + h), X 0 0; P] - cov[X x t, X 0 0; P]|
      ≤ √(Var[X 0 h - X 0 0; P] * Var[X 0 0; P]) := by
  have hm := hX.memLp
  have e : Var[X x (t + h) - X x t; P] = Var[X 0 h - X 0 0; P] := by
    have := hX.shift 0 x h t
    rw [zero_add, add_comm h t] at this
    rw [variance_sub (hm _ _) (hm _ _), variance_sub (hm _ _) (hm _ _), hX.var_eq, hX.var_eq x t,
      hX.var_eq 0 h, this]
  refine Real.abs_le_sqrt ?_
  have := cov_sq_le ((hm x (t + h)).sub (hm x t)) (hm 0 0)
  rwa [covariance_sub_left (hm _ _) (hm _ _) (hm _ _), e] at this

/-- **Every boost form is missed by at least a quarter of the point variance** (C3, item 3(ii)).
`X` is a random field on `ℤ^d`, `d ≥ 1`, `t` real, with finite variances and covariances invariant
under shifts in space and time, continuous in mean square in time.  Let `F` be any function and
`|Cov(X_x(t), X_0(0)) - F(|x|² - c²t²)| ≤ ε` for all `x`, `t`.  Then (1) `F` varies by at most `2ε`
over all real numbers; (2) if the equal-time covariances tend to 0 along some sequence of cells,
`ε ≥ Var(X_0(0)) / 4`.
Not stated: where the misfit sits (the proof uses cells at unbounded distance, close to the cone),
or anything about a bounded region of space and time. -/
theorem boost_misfit {d : ℕ} (hd : 0 < d) {X : Cell d → ℝ → Ω → ℝ} (hX : Stationary X P)
    (hms : Tendsto (fun h => Var[X 0 h - X 0 0; P]) (𝓝 0) (𝓝 0))
    {F : ℝ → ℝ} {c ε : ℝ} (hc : 0 < c)
    (hF : ∀ x t, |cov[X x t, X 0 0; P] - F (nsq x - c ^ 2 * t ^ 2)| ≤ ε) :
    (∀ s s', |F s - F s'| ≤ 2 * ε) ∧
    ((∃ y : ℕ → Cell d, Tendsto (fun n => cov[X (y n) 0, X 0 0; P]) atTop (𝓝 0)) →
      Var[X 0 0; P] / 4 ≤ ε) := by
  have hvar : ∀ s s', |F s - F s'| ≤ 2 * ε := by
    intro s s'
    set y : ℕ → Cell d := axisCell ⟨0, hd⟩
    set τ : ℝ → ℕ → ℝ := fun s n => √((n:ℝ) ^ 2 - s) with hτ
    have h1 : ∀ s : ℝ, Tendsto (fun n : ℕ => (n:ℝ) ^ 2 - s) atTop atTop := fun s =>
      tendsto_atTop_add_const_right _ _
        ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop)
    have hτt : ∀ s, Tendsto (τ s) atTop atTop := fun s => Real.tendsto_sqrt_atTop.comp (h1 s)
    have hdiff : Tendsto (fun n => τ s n - τ s' n) atTop (𝓝 0) := by
      have : Tendsto (fun n => (s' - s) / (τ s n + τ s' n)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop ((hτt s).atTop_add_atTop (hτt s'))
      refine this.congr' ?_
      filter_upwards [(hτt s).eventually_gt_atTop 0, (hτt s').eventually_gt_atTop 0,
        (h1 s).eventually_ge_atTop 0, (h1 s').eventually_ge_atTop 0] with n a b a' b'
      have e1 : τ s n ^ 2 = (n:ℝ) ^ 2 - s := Real.sq_sqrt a'
      have e2 : τ s' n ^ 2 = (n:ℝ) ^ 2 - s' := Real.sq_sqrt b'
      rw [div_eq_iff (by positivity)]; linear_combination e2 - e1
    set ω : ℕ → ℝ := fun n => √(Var[X 0 ((τ s n - τ s' n) / c) - X 0 0; P] * Var[X 0 0; P])
    have hω : Tendsto ω atTop (𝓝 0) := by
      have a := (hms.comp (by simpa using hdiff.div_const c :
        Tendsto (fun n => (τ s n - τ s' n) / c) atTop (𝓝 0))).mul_const (Var[X 0 0; P])
      have b := (Real.continuous_sqrt.tendsto _).comp a
      rwa [zero_mul, Real.sqrt_zero] at b
    have hlim : Tendsto (fun n => 2 * ε + ω n) atTop (𝓝 (2 * ε)) := by
      simpa using hω.const_add (2 * ε)
    refine ge_of_tendsto hlim ?_
    filter_upwards [(h1 s).eventually_ge_atTop 0, (h1 s').eventually_ge_atTop 0] with n a b
    have e : ∀ s, 0 ≤ (n:ℝ) ^ 2 - s → nsq (y n) - c ^ 2 * (τ s n / c) ^ 2 = s := by
      intro s hs
      have : τ s n ^ 2 = (n:ℝ) ^ 2 - s := Real.sq_sqrt hs
      rw [nsq_axisCell, div_pow, this]; field_simp; ring
    have p := hF (y n) (τ s n / c)
    have q := hF (y n) (τ s' n / c)
    rw [e s a] at p
    rw [e s' b] at q
    have r := hX.cov_time (y n) (τ s' n / c) ((τ s n - τ s' n) / c)
    rw [← add_div, add_sub_cancel] at r
    have p' := abs_le.1 p
    have q' := abs_le.1 q
    have r' := abs_le.1 r
    exact abs_le.2 ⟨by linarith [p'.1, p'.2, q'.1, q'.2, r'.1, r'.2],
      by linarith [p'.1, p'.2, q'.1, q'.2, r'.1, r'.2]⟩
  refine ⟨hvar, fun ⟨y, hy⟩ => ?_⟩
  have h0 := hF 0 0
  rw [covariance_self (hX.memLp 0 0).aemeasurable] at h0
  have hl : Tendsto (fun n => 4 * ε + cov[X (y n) 0, X 0 0; P]) atTop (𝓝 (4 * ε)) := by
    simpa using hy.const_add (4 * ε)
  have : Var[X 0 0; P] ≤ 4 * ε := by
    refine ge_of_tendsto' hl fun n => ?_
    have a := (abs_le.1 (hF (y n) 0)).1
    have b := (abs_le.1 h0).2
    have q := (abs_le.1 (hvar (nsq (0 : Cell d) - c ^ 2 * 0 ^ 2)
      (nsq (y n) - c ^ 2 * 0 ^ 2))).2
    linarith
  linarith

end process

/-! ### The constant 1/4 is best possible in one dimension -/

section sharp

/-- `exp(-u²/2)`. -/
def bell (u : ℝ) : ℝ := Real.exp (-(u ^ 2 / 2))

lemma integral_cos_gaussian (u : ℝ) : ∫ k, Real.cos (k * u) ∂(gaussianReal 0 1) = bell u := by
  have h := charFun_gaussianReal (μ := 0) (v := 1) u
  rw [charFun_apply_real] at h
  have hi : Integrable (fun k : ℝ => Complex.exp (u * k * Complex.I)) (gaussianReal 0 1) := by
    refine Integrable.of_bound (C := 1) (by fun_prop) (Eventually.of_forall fun k => ?_)
    rw [← Complex.ofReal_mul, Complex.norm_exp_ofReal_mul_I]
  have h2 := congrArg Complex.re h
  have h3 : (∫ k : ℝ, Complex.exp (u * k * Complex.I) ∂(gaussianReal 0 1)).re
      = ∫ k : ℝ, (Complex.exp (u * k * Complex.I)).re ∂(gaussianReal 0 1) :=
    (integral_re hi).symm
  rw [h3] at h2
  have h4 : (Complex.exp (u * (0:ℝ) * Complex.I - ((1 : NNReal) : ℝ) * u ^ 2 / 2)).re = bell u := by
    rw [bell, ← Complex.exp_ofReal_re]; congr 2; push_cast; ring
  rw [h4] at h2
  rw [← h2]
  congr 1; funext k
  rw [← Complex.ofReal_mul, Complex.exp_ofReal_mul_I_re, mul_comm]

/-- Three fair signs. -/
abbrev Signs := Bool × Bool × Bool

def sg (b : Bool) : ℝ := if b then 1 else -1

/-- Fair distribution of the three signs. -/
def fair : Measure Signs := (8 : ENNReal)⁻¹ • Measure.count

instance : IsProbabilityMeasure fair := by
  refine ⟨?_⟩
  rw [fair, Measure.smul_apply, Measure.count_univ, smul_eq_mul]
  have : ENat.toENNReal (ENat.card Signs) = 8 := by
    rw [ENat.card_eq_coe_fintype_card]; rfl
  rw [this]; exact ENNReal.inv_mul_cancel (by norm_num) (by norm_num)

lemma integral_fair (f : Signs → ℝ) : ∫ w, f w ∂fair = (∑ w, f w) / 8 := by
  rw [fair, integral_smul_measure, integral_count, smul_eq_mul, ENNReal.toReal_inv,
    ENNReal.toReal_ofNat]
  ring

/-- Random wave: wave number `k` normal, direction, and the signs of its two components fair.
The first sign is the direction of travel. -/
def wave (c : ℝ) (x : Cell 1) (t : ℝ) (w : ℝ × Signs) : ℝ :=
  sg w.2.2.1 * Real.cos (w.1 * (x 0 - sg w.2.1 * c * t))
    + sg w.2.2.2 * Real.sin (w.1 * (x 0 - sg w.2.1 * c * t))

def waveP : Measure (ℝ × Signs) := (gaussianReal 0 1).prod fair

instance : IsProbabilityMeasure waveP := by unfold waveP; infer_instance

lemma wave_meas (c : ℝ) (x : Cell 1) (t : ℝ) : Measurable (wave c x t) := by
  have h : Measurable sg := measurable_of_countable _
  unfold wave
  fun_prop

lemma abs_sg (b : Bool) : |sg b| = 1 := by cases b <;> simp [sg]

lemma wave_bound (c : ℝ) (x : Cell 1) (t : ℝ) (w : ℝ × Signs) : |wave c x t w| ≤ 2 := by
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_mul, abs_sg, abs_sg]
  linarith [Real.abs_cos_le_one (w.1 * (x 0 - sg w.2.1 * c * t)),
    Real.abs_sin_le_one (w.1 * (x 0 - sg w.2.1 * c * t))]

lemma wave_memLp (c : ℝ) (x : Cell 1) (t : ℝ) : MemLp (wave c x t) 2 waveP :=
  MemLp.of_bound (wave_meas c x t).aestronglyMeasurable 2
    (Eventually.of_forall fun w => by rw [Real.norm_eq_abs]; exact wave_bound c x t w)

lemma wave_cov (c : ℝ) (x y : Cell 1) (t s : ℝ) : cov[wave c x t, wave c y s; waveP]
    = (bell ((x 0 - y 0 : ℝ) - c * (t - s)) + bell ((x 0 - y 0 : ℝ) + c * (t - s))) / 2 := by
  have hmean : ∀ x t, ∫ w, wave c x t w ∂waveP = 0 := by
    intro x t
    rw [waveP, integral_prod _ ((wave_memLp c x t).integrable (by norm_num))]
    have : ∀ k, ∫ w, wave c x t (k, w) ∂fair = 0 := by
      intro k
      rw [integral_fair]
      simp only [wave, Fintype.sum_prod_type, Fintype.sum_bool, sg]
      simp
      ring
    simp only [this, integral_zero]
  rw [covariance_eq_sub (wave_memLp c x t) (wave_memLp c y s), hmean, hmean, mul_zero, sub_zero]
  have hi : Integrable (wave c x t * wave c y s) waveP :=
    (wave_memLp c x t).integrable_mul (wave_memLp c y s)
  rw [waveP, integral_prod _ hi]
  have : ∀ k, ∫ w, (wave c x t * wave c y s) (k, w) ∂fair
      = (Real.cos (k * ((x 0 - y 0 : ℝ) - c * (t - s)))
        + Real.cos (k * ((x 0 - y 0 : ℝ) + c * (t - s)))) / 2 := by
    intro k
    have a : k * ((x 0 - y 0 : ℝ) - c * (t - s))
      = k * (x 0 - 1 * c * t) - k * (y 0 - 1 * c * s) := by ring
    have b : k * ((x 0 - y 0 : ℝ) + c * (t - s))
      = k * (x 0 - (-1) * c * t) - k * (y 0 - (-1) * c * s) := by ring
    rw [integral_fair, a, b, Real.cos_sub, Real.cos_sub]
    simp only [wave, Fintype.sum_prod_type, Fintype.sum_bool, sg, Pi.mul_apply, if_true,
      Bool.false_eq_true, if_false]
    ring
  simp only [this]
  have ci : ∀ u : ℝ, Integrable (fun k => Real.cos (k * u)) (gaussianReal 0 1) := fun u =>
    Integrable.of_bound (C := 1) (by fun_prop)
      (Eventually.of_forall fun k => by rw [Real.norm_eq_abs]; exact Real.abs_cos_le_one _)
  rw [integral_div, integral_add (ci _) (ci _), integral_cos_gaussian, integral_cos_gaussian]

/-- The two travelling bells stay within 1/4 of a function of `u v = x² - c²t²`. -/
lemma bell_near (u v : ℝ) :
    |(bell u + bell v) / 2 - (1 / 4 + Real.exp (-(|u * v| / 2)) / 2)| ≤ 1 / 4 := by
  wlog h : |u| ≤ |v| generalizing u v
  · have := this v u (le_of_not_ge h)
    rwa [mul_comm v u, add_comm (bell v)] at this
  have h1 : u ^ 2 ≤ |u * v| := by
    rw [abs_mul, ← sq_abs u, sq]; exact mul_le_mul_of_nonneg_left h (abs_nonneg _)
  have h2 : |u * v| ≤ v ^ 2 := by
    rw [abs_mul, ← sq_abs v, sq]; exact mul_le_mul_of_nonneg_right h (abs_nonneg _)
  have a : Real.exp (-(|u * v| / 2)) ≤ bell u := Real.exp_le_exp.2 (by linarith)
  have b : bell v ≤ Real.exp (-(|u * v| / 2)) := Real.exp_le_exp.2 (by linarith)
  have a' : bell u ≤ 1 := Real.exp_le_one_iff.2 (by nlinarith [sq_nonneg u])
  have b' : 0 < bell v := Real.exp_pos _
  exact abs_le.2 ⟨by linarith, by linarith⟩

lemma bell_cont : Continuous bell := by unfold bell; fun_prop

lemma bell_zero : bell 0 = 1 := by simp [bell]

/-- **The constant 1/4 can't be improved in one dimension.**  For every `c > 0` there is a field on
`ℤ` that meets all hypotheses of `boost_misfit`, has point variance 1 and fading correlations, and
stays within `1/4` of a boost form at all `x` and `t`: a mixture of waves running left and right at
speed `c`.
Not stated: the best constant in two or more dimensions. -/
theorem misfit_sharp (c : ℝ) :
    Stationary (wave c) waveP ∧
    Tendsto (fun h => Var[wave c 0 h - wave c 0 0; waveP]) (𝓝 0) (𝓝 0) ∧
    Var[wave c 0 0; waveP] = 1 ∧
    Tendsto (fun n => cov[wave c (axisCell 0 n) 0, wave c 0 0; waveP]) atTop (𝓝 0) ∧
    ∃ F : ℝ → ℝ, ∀ x t,
      |cov[wave c x t, wave c 0 0; waveP] - F (nsq x - c ^ 2 * t ^ 2)| ≤ 1 / 4 := by
  have hv : ∀ x t, Var[wave c x t; waveP] = 1 := by
    intro x t
    rw [← covariance_self (wave_meas c x t).aemeasurable, wave_cov]
    simp [bell_zero]
  refine ⟨⟨wave_memLp c, fun x y t s => ?_⟩, ?_, hv 0 0, ?_, ?_⟩
  · rw [wave_cov, wave_cov]; simp
  · have e : ∀ h, Var[wave c 0 h - wave c 0 0; waveP]
        = 2 - (bell (-(c * h)) + bell (c * h)) := by
      intro h
      rw [variance_sub (wave_memLp _ _ _) (wave_memLp _ _ _), hv, hv, wave_cov]
      simp; ring
    simp only [e]
    have hc : Continuous fun h : ℝ => 2 - (bell (-(c * h)) + bell (c * h)) :=
      continuous_const.sub ((bell_cont.comp (by fun_prop)).add (bell_cont.comp (by fun_prop)))
    have := hc.tendsto 0
    simp only [mul_zero, neg_zero, bell_zero] at this
    norm_num at this
    exact this
  · have e : ∀ n : ℕ, cov[wave c (axisCell 0 n) 0, wave c 0 0; waveP] = bell n := by
      intro n
      rw [wave_cov]; simp [axisCell]
    simp only [e, bell]
    refine Real.tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp ?_)
    exact ((tendsto_pow_atTop two_ne_zero).comp tendsto_natCast_atTop_atTop).atTop_div_const
      two_pos
  · refine ⟨fun s => 1 / 4 + Real.exp (-(|s| / 2)) / 2, fun x t => ?_⟩
    have := bell_near ((x 0 : ℝ) - c * t) ((x 0 : ℝ) + c * t)
    have e : ((x 0 : ℝ) - c * t) * ((x 0 : ℝ) + c * t) = nsq x - c ^ 2 * t ^ 2 := by
      simp [nsq]; ring
    rw [e] at this
    rw [wave_cov]; simpa using this

end sharp

end GravityBoostForm

#print axioms GravityBoostForm.boost_form_constant
#print axioms GravityBoostForm.no_exact_boost_form
#print axioms GravityBoostForm.mean_square_continuous_of_rate
#print axioms GravityBoostForm.no_exact_boost_form_of_rate
#print axioms GravityBoostForm.boost_misfit
#print axioms GravityBoostForm.misfit_sharp
