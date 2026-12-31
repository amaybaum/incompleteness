import Mathlib
/-! The price of isotropy. A finite signed sum of cells at distances `r i` with weights `m i` whose spherical mean
transform equals `cos (k T)` up to `ε`, for all wave numbers 0 ≤ k ≤ κ, has total weight at least about κT(1-2ε)/8.
Nothing is assumed about the background: no period, no homogeneity, no rule. -/
open Real MeasureTheory intervalIntegral
namespace Price

/-- `k · sin(k r)/(k r)`: `k` times the mean of `cos (k n·x)` over all directions `n`, for `|x| = r`. -/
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

theorem S_zero (r : ℝ) : S r 0 = 0 := by simp [S]

theorem S_le {r k : ℝ} (hk : 0 ≤ k) : |S r k| ≤ k := by
  by_cases h : r = 0
  · simp [S, h, abs_of_nonneg hk]
  · have a : |sin (k*r)| ≤ |k*r| := abs_sin_le_abs
    have p : 0 < |r| := abs_pos.2 h
    simp only [S, h, if_false, abs_div]
    rw [div_le_iff₀ p]
    rwa [abs_mul, abs_of_nonneg hk] at a

/-- one cell contributes at most `2κ/T`, wherever it is -/
theorem one_cell {T κ : ℝ} (hT : 0 < T) (hκ : 0 ≤ κ) (r : ℝ) :
    |∫ k in (0:ℝ)..κ, cos (k*T) * S r k| ≤ 2*κ/T := by
  have d1 : ∀ k : ℝ, HasDerivAt (fun k => sin (k*T) / T) (cos (k*T)) k := by
    intro k
    have := ((hasDerivAt_id k).mul_const T).sin.div_const T
    refine HasDerivAt.congr_deriv this ?_
    simp only [id, one_mul]; field_simp
  have c1 : Continuous fun k : ℝ => cos (k*T) := by fun_prop
  have c2 : Continuous fun k : ℝ => cos (k*r) := by fun_prop
  have ip := integral_deriv_mul_eq_sub (a := 0) (b := κ)
    (u := fun k => sin (k*T) / T) (v := S r) (u' := fun k => cos (k*T)) (v' := fun k => cos (k*r))
    (fun x _ => d1 x) (fun x _ => S_deriv r x) (c1.intervalIntegrable _ _) (c2.intervalIntegrable _ _)
  have c3 : Continuous fun k : ℝ => sin (k*T) / T * cos (k*r) := by fun_prop
  have i1 : IntervalIntegrable (fun k => cos (k*T) * S r k) volume 0 κ := (c1.mul (S_cont r)).intervalIntegrable _ _
  have i2 : IntervalIntegrable (fun k => sin (k*T) / T * cos (k*r)) volume 0 κ := c3.intervalIntegrable _ _
  rw [intervalIntegral.integral_add i1 i2, S_zero] at ip
  have b1 : |sin (κ*T) / T * S r κ| ≤ κ/T := by
    rw [abs_mul, abs_div, abs_of_pos hT]
    have a := abs_sin_le_one (κ*T)
    have b := S_le (r := r) hκ
    calc |sin (κ*T)| / T * |S r κ| ≤ 1/T * κ := by gcongr
      _ = κ/T := by ring
  have b2 : |∫ k in (0:ℝ)..κ, sin (k*T) / T * cos (k*r)| ≤ κ/T := by
    have := intervalIntegral.norm_integral_le_of_norm_le_const (a := (0:ℝ)) (b := κ) (C := 1/T)
      (f := fun k => sin (k*T) / T * cos (k*r)) (by
        intro k _
        rw [Real.norm_eq_abs, abs_mul, abs_div, abs_of_pos hT]
        have a := abs_sin_le_one (k*T)
        have b := abs_cos_le_one (k*r)
        calc |sin (k*T)| / T * |cos (k*r)| ≤ 1/T * 1 := by gcongr
          _ = 1/T := by ring)
    rw [Real.norm_eq_abs, sub_zero, abs_of_nonneg hκ] at this
    calc _ ≤ _ := this
      _ = κ/T := by ring
  have e : ∫ k in (0:ℝ)..κ, cos (k*T) * S r k
      = sin (κ*T) / T * S r κ - ∫ k in (0:ℝ)..κ, sin (k*T) / T * cos (k*r) := by
    simp only [mul_zero, sub_zero] at ip; linarith
  rw [e]
  calc _ ≤ _ := abs_sub _ _
    _ ≤ κ/T + κ/T := add_le_add b1 b2
    _ = 2*κ/T := by ring

/-- the wave itself contributes about `κ²/4` -/
theorem wave_part {T κ : ℝ} (hT : 0 < T) (hκ : 0 ≤ κ) :
    κ^2/4 - κ/(4*T) - 1/(4*T^2) ≤ ∫ k in (0:ℝ)..κ, cos (k*T) * (k * cos (k*T)) := by
  have d : ∀ k : ℝ, HasDerivAt (fun k => k^2/4 + k*sin (2*k*T)/(4*T) + cos (2*k*T)/(8*T^2))
      (cos (k*T) * (k*cos (k*T))) k := by
    intro k
    have l : HasDerivAt (fun k : ℝ => 2*k*T) (2*T) k := by
      have := ((hasDerivAt_id k).const_mul 2).mul_const T
      simpa using this
    have h1 := ((hasDerivAt_pow 2 k).div_const 4)
    have h2 := ((hasDerivAt_id' k).mul l.sin).div_const (4*T)
    have h3 := l.cos.div_const (8*T^2)
    refine HasDerivAt.congr_deriv ((h1.add h2).add h3) ?_
    have c : cos (2*k*T) = 2*cos (k*T)^2 - 1 := by rw [← cos_two_mul]; ring_nf
    rw [c]; field_simp; ring
  have c : Continuous fun k : ℝ => cos (k*T) * (k*cos (k*T)) := by fun_prop
  rw [integral_eq_sub_of_hasDerivAt (fun x _ => d x) (c.intervalIntegrable _ _)]
  have s1 := neg_one_le_sin (2*κ*T)
  have s2 := neg_one_le_cos (2*κ*T)
  have p1 : -(κ/(4*T)) ≤ κ*sin (2*κ*T)/(4*T) := by
    rw [← neg_div]; gcongr; nlinarith
  have p2 : -(1/(8*T^2)) ≤ cos (2*κ*T)/(8*T^2) := by
    rw [← neg_div]; gcongr
  have p3 : (1:ℝ)/(4*T^2) = 1/(8*T^2) + 1/(8*T^2) := by field_simp; norm_num
  simp only [mul_zero, zero_mul, cos_zero, sin_zero, zero_div]
  rw [p3]
  have : (0:ℝ)^2/4 = 0 := by norm_num
  linarith

/-- **The price of isotropy.** -/
theorem price {ι : Type*} (s : Finset ι) (m r : ι → ℝ) {T κ ε : ℝ} (hT : 0 < T) (hκ : 0 ≤ κ)
    (h : ∀ k ∈ Set.Icc 0 κ, |∑ i ∈ s, m i * S (r i) k - k * cos (k*T)| ≤ ε * k) :
    κ^2/4 - κ/(4*T) - 1/(4*T^2) - ε*κ^2/2 ≤ 2*κ/T * ∑ i ∈ s, |m i| := by
  have cS : Continuous fun k : ℝ => cos (k*T) * ∑ i ∈ s, m i * S (r i) k := by
    have := fun i => S_cont (r i)
    fun_prop
  have cW : Continuous fun k : ℝ => cos (k*T) * (k*cos (k*T)) := by fun_prop
  have up : |∫ k in (0:ℝ)..κ, cos (k*T) * ∑ i ∈ s, m i * S (r i) k| ≤ 2*κ/T * ∑ i ∈ s, |m i| := by
    have e : ∫ k in (0:ℝ)..κ, cos (k*T) * ∑ i ∈ s, m i * S (r i) k
        = ∑ i ∈ s, m i * ∫ k in (0:ℝ)..κ, cos (k*T) * S (r i) k := by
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
    exact mul_le_mul_of_nonneg_right (one_cell hT hκ (r i)) (abs_nonneg _)
  have df : ∫ k in (0:ℝ)..κ, (cos (k*T) * (k*cos (k*T)) - cos (k*T) * ∑ i ∈ s, m i * S (r i) k)
      ≤ ∫ k in (0:ℝ)..κ, ε*k := by
    refine integral_mono_on hκ ((cW.sub cS).intervalIntegrable _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _) fun k hk => ?_
    have a := h k hk
    have b := abs_cos_le_one (k*T)
    rw [← mul_sub]
    calc _ ≤ |cos (k*T) * (k*cos (k*T) - ∑ i ∈ s, m i * S (r i) k)| := le_abs_self _
      _ = |cos (k*T)| * |∑ i ∈ s, m i * S (r i) k - k*cos (k*T)| := by rw [abs_mul, abs_sub_comm]
      _ ≤ 1 * (ε*k) := mul_le_mul b a (abs_nonneg _) (by norm_num)
      _ = ε*k := one_mul _
  rw [intervalIntegral.integral_sub (cW.intervalIntegrable _ _) (cS.intervalIntegrable _ _),
    intervalIntegral.integral_const_mul, integral_id] at df
  have w := wave_part hT hκ
  have := le_abs_self (∫ k in (0:ℝ)..κ, cos (k*T) * ∑ i ∈ s, m i * S (r i) k)
  have z : ε * ((κ^2 - 0^2)/2) = ε*κ^2/2 := by ring
  rw [z] at df
  linarith

/-- In numbers of cells: every changed cell weighs at most `q-1`; `M` is the (mean) number of changed cells and
`n = κT` the distance travelled in units of the shortest wave (over 2π). -/
theorem cells {ι : Type*} (s : Finset ι) (m r : ι → ℝ) {T κ ε M Q : ℝ} (hT : 0 < T) (hκ : 0 < κ)
    (hM : ∑ i ∈ s, |m i| ≤ Q*M)
    (h : ∀ k ∈ Set.Icc 0 κ, |∑ i ∈ s, m i * S (r i) k - k * cos (k*T)| ≤ ε * k) :
    (κ*T)*(1-2*ε)/8 - 1/8 - 1/(8*(κ*T)) ≤ Q*M := by
  have a := price s m r hT hκ.le h
  have p : 0 < 2*κ/T := by positivity
  have b : (2*κ/T)*((κ*T)*(1-2*ε)/8 - 1/8 - 1/(8*(κ*T))) = κ^2/4 - κ/(4*T) - 1/(4*T^2) - ε*κ^2/2 := by
    field_simp; ring
  rw [← b] at a
  exact (le_of_mul_le_mul_left a p).trans hM

/-- **No bounded number.** If the wave law holds with error ε < 1/2 at arbitrarily large κT, no bound on the
weight of changed cells holds. -/
theorem unbounded {ι : ℕ → Type*} (s : ∀ j, Finset (ι j)) (m r : ∀ j, ι j → ℝ) (T κ : ℕ → ℝ) {ε : ℝ}
    (hε : ε < 1/2) (hT : ∀ j, 0 < T j) (hκ : ∀ j, 0 < κ j)
    (big : ∀ B : ℝ, ∃ j, B ≤ κ j * T j)
    (h : ∀ j, ∀ k ∈ Set.Icc 0 (κ j),
      |∑ i ∈ s j, m j i * S (r j i) k - k * cos (k * T j)| ≤ ε * k) (B : ℝ) :
    ∃ j, B < ∑ i ∈ s j, |m j i| := by
  obtain ⟨j, hj⟩ := big (max 1 ((8*B+8)/(1-2*ε)))
  refine ⟨j, ?_⟩
  have a := cells (Q := 1) (M := ∑ i ∈ s j, |m j i|) (s j) (m j) (r j) (hT j) (hκ j) (by simp) (h j)
  rw [one_mul] at a
  have n1 : 1 ≤ κ j * T j := (le_max_left _ _).trans hj
  have n2 := (le_max_right _ _).trans hj
  have e : 0 < 1-2*ε := by linarith
  rw [div_le_iff₀ e] at n2
  have n3 : 1/(8*(κ j * T j)) ≤ 1/8 := by
    apply div_le_div_of_nonneg_left <;> linarith
  linarith

/-- **Kick.** If one error changes the mean total level by `b t` at tick `t`, at least `b t/(q-1)` cells differ on average. -/
theorem kick {ι : Type*} (s : Finset ι) (m : ι → ℝ) {b t M Q : ℝ} (hM : ∑ i ∈ s, |m i| ≤ Q*M)
    (h : ∑ i ∈ s, m i = b*t) : b*t ≤ Q*M :=
  h ▸ ((le_abs_self _).trans (Finset.abs_sum_le_sum_abs _ _)).trans hM

end Price
#print axioms Price.cells
#print axioms Price.unbounded
#print axioms Price.kick
