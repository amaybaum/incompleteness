import ClosedWorld
/-! T4 with the fairness of the settings asked only for almost every start (so certain cells are allowed). The text is that of
the attacked file with four small changes; no new idea. -/
open MeasureTheory Set
open scoped ENNReal NNReal
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
noncomputable section
namespace ClosedWorld.AE
open ClosedWorld
attribute [local instance] Classical.propDecidable
variable {V Q : Type*} [MeasurableSpace Q]
variable (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)]
/-- One further run, whatever happened before (`f`): the chance to win is at most `1/2 + κ²`. -/
theorem next_run {a b q r : (V → Q) → Bool} {U W : Set V} {f : (V → Q) → ℝ} {C κ : ℝ}
    (ma : Measurable a) (mb : Measurable b) (mq : Measurable q) (mr : Measurable r) (mf : Measurable f)
    (da : DependsOn a Wᶜ) (dq : DependsOn q Wᶜ) (db : DependsOn b Uᶜ) (dr : DependsOn r Uᶜ)
    (fU : DependsOn f Uᶜ) (fW : DependsOn f Wᶜ) (f0 : ∀ s, 0 ≤ f s) (fC : ∀ s, f s ≤ C)
    (fa : ∀ x, ∀ᵐ s ∂(start p), avg p U (ind a x) s ≤ κ) (fb : ∀ x, ∀ᵐ s ∂(start p), avg p W (ind b x) s ≤ κ) :
    ∫ s, f s * wi a b q r s ∂(start p) ≤ (1 / 2 + κ ^ 2) * ∫ s, f s ∂(start p) := by
  have fA : ∀ s, |f s| ≤ C := fun s => by rw [abs_of_nonneg (f0 s)]; exact fC s
  set A : Bool → (V → Q) → ℝ := fun i => avg p U (fun s => sg (q s) * ind a i s)
  set B : Bool → (V → Q) → ℝ := fun j => avg p W (fun s => sg (r s) * ind b j s)
  have mA : ∀ i, Measurable (A i) := fun i => avg_measurable ((sg_meas mq).mul (ind_meas ma _))
  have mB : ∀ i, Measurable (B i) := fun i => avg_measurable ((sg_meas mr).mul (ind_meas mb _))
  have bA : ∀ i, ∀ᵐ s ∂(start p), |A i s| ≤ κ := fun i => (fa i).mono fun s h => (avg_sg_le p ma mq i s).trans h
  have bB : ∀ i, ∀ᵐ s ∂(start p), |B i s| ≤ κ := fun i => (fb i).mono fun s h => (avg_sg_le p mb mr i s).trans h
  have bA1 : ∀ i s, |A i s| ≤ 1 := fun i s => avg_bdd (sgind_le a q i) s
  have bB1 : ∀ i s, |B i s| ≤ 1 := fun i s => avg_bdd (sgind_le b r i) s
  have hC : ∀ s : V → Q, 0 ≤ C := fun s => (f0 s).trans (fC s)
  have g1 : ∀ i s, |f s * (sg (q s) * ind a i s)| ≤ C := fun i s => by
    rw [abs_mul]; exact (mul_le_of_le_one_right (abs_nonneg _) (sgind_le a q i s)).trans (fA s)
  have mg : ∀ i, Measurable fun s => f s * (sg (q s) * ind a i s) := fun i =>
    mf.mul ((sg_meas mq).mul (ind_meas ma _))
  have e : ∀ i j, ∫ s, f s * ((sg (q s) * ind a i s) * (sg (r s) * ind b j s)) ∂(start p)
      = ∫ s, f s * (A i s * B j s) ∂(start p) := by
    intro i j
    have h0 : (fun s => f s * ((sg (q s) * ind a i s) * (sg (r s) * ind b j s)))
        = fun s => (f s * (sg (q s) * ind a i s)) * (sg (r s) * ind b j s) := by funext s; ring
    rw [h0, split (U := U) (W := W) (mg i) (sgind_meas mb mr j) (g1 i) (sgind_le b r j)
      (fun x y h => by rw [fW h]; congr 1; exact dep_sgind da dq i h) (dep_sgind db dr j)]
    refine integral_congr_ae (ae_of_all _ fun s => ?_)
    have := avg_mul_right (p := p) (U := U) (f := fun s => sg (q s) * ind a i s) fU s
    simp only [mul_comm _ (f _)] at this
    simp only [this]; simp only [A, B]; ring
  have i1 : ∀ i j, Integrable (fun s => f s * ((sg (q s) * ind a i s) * (sg (r s) * ind b j s))) (start p) :=
    fun i j => bdd_int (mf.mul (((sg_meas mq).mul (ind_meas ma _)).mul ((sg_meas mr).mul (ind_meas mb _))))
      (C := C) fun s => by
        rw [abs_mul, abs_mul]
        exact (mul_le_of_le_one_right (abs_nonneg _)
          (mul_le_one₀ (sgind_le a q i s) (abs_nonneg _) (sgind_le b r j s))).trans (fA s)
  have i2 : ∀ i j, Integrable (fun s => f s * (A i s * B j s)) (start p) :=
    fun i j => bdd_int (mf.mul ((mA i).mul (mB j))) (C := C) fun s => by
        rw [abs_mul, abs_mul]
        exact (mul_le_of_le_one_right (abs_nonneg _)
          (mul_le_one₀ (bA1 i s) (abs_nonneg _) (bB1 j s))).trans (fA s)
  have i0 : Integrable f (start p) := bdd_int mf fA
  let σ' : Bool → Bool → ℝ := fun i j => if (i, j) = (true, true) then (-1 : ℝ) else 1
  have sumint : ∀ F : Bool → Bool → (V → Q) → ℝ, (∀ i j, Integrable (fun s => f s * F i j s) (start p)) →
      ∫ s, f s * (1 / 2 + 1 / 2 * ∑ i, ∑ j, σ' i j * F i j s) ∂(start p)
        = 1 / 2 * ∫ s, f s ∂(start p) + 1 / 2 * ∑ i, ∑ j, σ' i j * ∫ s, f s * F i j s ∂(start p) := by
    intro F hF
    have h1 : ∀ s, f s * (1 / 2 + 1 / 2 * ∑ i, ∑ j, σ' i j * F i j s)
        = 1 / 2 * f s + 1 / 2 * ∑ i, ∑ j, σ' i j * (f s * F i j s) := fun s => by
      simp only [Fintype.sum_bool]; ring
    simp_rw [h1]
    rw [integral_add (i0.const_mul _) ((integrable_finsetSum _ fun i _ =>
      integrable_finsetSum _ fun j _ => (hF i j).const_mul _).const_mul _), integral_const_mul, integral_const_mul,
      integral_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ => (hF i j).const_mul _]
    congr 2
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_finsetSum _ fun j _ => (hF i j).const_mul _]
    exact Finset.sum_congr rfl fun j _ => integral_const_mul _ _
  simp_rw [wi_eq]
  rw [sumint _ i1]
  simp_rw [e]
  rw [← sumint _ i2, ← integral_const_mul]
  refine integral_mono_ae ?_ (i0.const_mul _) ?_
  · have h1 : (fun s => f s * (1 / 2 + 1 / 2 * ∑ i, ∑ j, σ' i j * (A i s * B j s)))
        = fun s => 1 / 2 * f s + 1 / 2 * ∑ i, ∑ j, σ' i j * (f s * (A i s * B j s)) := by
      funext s; simp only [Fintype.sum_bool]; ring
    rw [h1]
    exact (i0.const_mul _).add ((integrable_finsetSum _ fun i _ =>
      integrable_finsetSum _ fun j _ => (i2 i j).const_mul _).const_mul _)
  · filter_upwards [bA true, bA false, bB true, bB false] with s h1 h2 h3 h4
    have := (abs_le.1 (table_bound (fun i => A i s) (fun j => B j s) κ κ (fun i => by cases i <;> assumption) (fun j => by cases j <;> assumption) (true, true))).2
    change f s * _ ≤ _ * f s
    rw [mul_comm (1 / 2 + κ ^ 2)]
    refine mul_le_mul_of_nonneg_left ?_ (f0 s)
    simp only [σ']
    nlinarith

/-- Runs `0, 1, 2, …` in one world. Wing A of run `k` does not read `W k`, wing B does not read `U k`, and
earlier runs read neither (these cells are *fresh*). Given all other cells, each setting is fair up to `κ - 1/2`. -/
structure Runs (κ : ℝ) where
  (a b q r : ℕ → (V → Q) → Bool)
  (U W : ℕ → Set V)
  ma : ∀ k, Measurable (a k)
  mb : ∀ k, Measurable (b k)
  mq : ∀ k, Measurable (q k)
  mr : ∀ k, Measurable (r k)
  da : ∀ k, DependsOn (a k) (W k)ᶜ
  dq : ∀ k, DependsOn (q k) (W k)ᶜ
  db : ∀ k, DependsOn (b k) (U k)ᶜ
  dr : ∀ k, DependsOn (r k) (U k)ᶜ
  old : ∀ k, ∀ j < k, ∀ C ∈ [U k, W k], DependsOn (a j) Cᶜ ∧ DependsOn (b j) Cᶜ ∧ DependsOn (q j) Cᶜ ∧ DependsOn (r j) Cᶜ
  fa : ∀ k x, ∀ᵐ s ∂(start p), avg p (U k) (ind (a k) x) s ≤ κ
  fb : ∀ k x, ∀ᵐ s ∂(start p), avg p (W k) (ind (b k) x) s ≤ κ

variable {p} {κ : ℝ}
def Runs.w (R : Runs p κ) (k : ℕ) : (V → Q) → ℝ := wi (R.a k) (R.b k) (R.q k) (R.r k)
/-- Number of runs won among the first `n`. -/
def Runs.wins (R : Runs p κ) (n : ℕ) (s : V → Q) : ℕ :=
  ((Finset.range n).filter fun k => win (R.a k) (R.b k) (R.q k) (R.r k) s).card
def Runs.P (R : Runs p κ) (X : ℝ) (n : ℕ) (s : V → Q) : ℝ := ∏ k ∈ Finset.range n, (1 + (X - 1) * R.w k s)

theorem Runs.P_eq (R : Runs p κ) (X : ℝ) (n : ℕ) (s : V → Q) : R.P X n s = X ^ R.wins n s := by
  unfold Runs.P Runs.wins Runs.w wi
  rw [Finset.card_filter, ← Finset.prod_pow_eq_pow_sum]
  refine Finset.prod_congr rfl fun k _ => ?_
  split_ifs <;> simp

theorem Runs.P_meas (R : Runs p κ) (X : ℝ) (n : ℕ) : Measurable (R.P X n) :=
  Finset.measurable_fun_prod _ fun k _ =>
    ((wi_meas (R.ma k) (R.mb k) (R.mq k) (R.mr k)).const_mul _).const_add _

theorem Runs.P_dep (R : Runs p κ) (X : ℝ) (n : ℕ) (C : Set V) (hC : C ∈ [R.U n, R.W n]) :
    DependsOn (R.P X n) Cᶜ := by
  intro x y h
  unfold Runs.P
  refine Finset.prod_congr rfl fun k hk => ?_
  obtain ⟨h1, h2, h3, h4⟩ := R.old n k (Finset.mem_range.1 hk) C hC
  have e : R.w k x = R.w k y := by
    unfold Runs.w wi win; rw [h1 h, h2 h, h3 h, h4 h]
  rw [e]

theorem Runs.moment (R : Runs p κ) {X : ℝ} (hX : 1 ≤ X) (n : ℕ) :
    ∫ s, R.P X n s ∂(start p) ≤ (1 + (X - 1) * (1 / 2 + κ ^ 2)) ^ n := by
  induction n with
  | zero => simp [Runs.P]
  | succ n ih =>
    have X0 : 0 ≤ X := by linarith
    have f0 : ∀ s, 0 ≤ R.P X n s := fun s => by rw [R.P_eq]; positivity
    have fC : ∀ s, R.P X n s ≤ X ^ n := fun s => by
      rw [R.P_eq]
      refine pow_le_pow_right₀ hX ?_
      exact (Finset.card_filter_le _ _).trans (by simp)
    have fA : ∀ s, |R.P X n s| ≤ X ^ n := fun s => by rw [abs_of_nonneg (f0 s)]; exact fC s
    have i0 : Integrable (R.P X n) (start p) := bdd_int (R.P_meas X n) fA
    have mw : Measurable (R.w n) := wi_meas (R.ma n) (R.mb n) (R.mq n) (R.mr n)
    have i1 : Integrable (fun s => R.P X n s * R.w n s) (start p) :=
      bdd_int ((R.P_meas X n).mul mw) (C := X ^ n) fun s => by
        rw [abs_mul, abs_of_nonneg (show 0 ≤ R.w n s from (wi_bd _ _ _ _ s).1)]
        exact (mul_le_of_le_one_right (abs_nonneg _) (wi_bd _ _ _ _ s).2).trans (fA s)
    have h := next_run p (U := R.U n) (W := R.W n) (R.ma n) (R.mb n) (R.mq n) (R.mr n) (R.P_meas X n)
      (R.da n) (R.dq n) (R.db n) (R.dr n) (R.P_dep X n _ (by simp)) (R.P_dep X n _ (by simp)) f0 fC (R.fa n) (R.fb n)
    have e : ∀ s, R.P X (n + 1) s = R.P X n s + (X - 1) * (R.P X n s * R.w n s) := fun s => by
      unfold Runs.P; rw [Finset.prod_range_succ]; ring
    simp_rw [e]
    rw [integral_add i0 (i1.const_mul _), integral_const_mul]
    have h' := mul_le_mul_of_nonneg_left h (by linarith : 0 ≤ X - 1)
    have g0 : 0 ≤ 1 + (X - 1) * (1 / 2 + κ ^ 2) := by
      have : 0 ≤ (X - 1) * (1 / 2 + κ ^ 2) := mul_nonneg (by linarith) (by positivity)
      linarith
    calc _ ≤ (1 + (X - 1) * (1 / 2 + κ ^ 2)) * ∫ s, R.P X n s ∂(start p) := by
          change _ + (X - 1) * ∫ s, R.P X n s * wi _ _ _ _ s ∂(start p) ≤ _
          linarith
      _ ≤ _ := by rw [pow_succ, mul_comm]; exact mul_le_mul_of_nonneg_right ih g0

/-- **The budget theorem.** Let the true start `μ` be any law with `μ ≤ K · (some independent start)`; for instance
an independent start conditioned on any event of chance `1/K` (a conserved total, a parity law, a condition on the
future). Then the share of worlds in which at least `m` of `n` runs are won is at most `K (1+(X-1)(1/2+κ²))ⁿ / Xᵐ`,
for every `X ≥ 1`; with fair settings κ = 1/2 and the bracket is `(1+3X)/4`. -/
theorem Runs.budget (R : Runs p κ) (μ : Measure (V → Q)) (K : ℝ≥0) (hμ : μ ≤ K • start p)
    {X : ℝ} (hX : 1 ≤ X) (n m : ℕ) :
    μ.real {s | m ≤ R.wins n s} ≤ K * ((1 + (X - 1) * (1 / 2 + κ ^ 2)) ^ n / X ^ m) := by
  have X0 : 0 < X := by linarith
  have h1 : (start p).real {s | m ≤ R.wins n s} ≤ (1 + (X - 1) * (1 / 2 + κ ^ 2)) ^ n / X ^ m := by
    rw [le_div_iff₀ (by positivity), mul_comm]
    have f0 : ∀ s, 0 ≤ R.P X n s := fun s => by rw [R.P_eq]; positivity
    have i0 : Integrable (R.P X n) (start p) := bdd_int (R.P_meas X n) (C := X ^ n) fun s => by
      rw [abs_of_nonneg (f0 s), R.P_eq]
      exact pow_le_pow_right₀ hX ((Finset.card_filter_le _ _).trans (by simp))
    refine le_trans ?_ ((mul_meas_ge_le_integral_of_nonneg (ae_of_all _ f0) i0 (X ^ m)).trans (R.moment hX n))
    refine mul_le_mul_of_nonneg_left (measureReal_mono fun s hs => ?_) (by positivity)
    change X ^ m ≤ R.P X n s
    rw [R.P_eq]; exact pow_le_pow_right₀ hX hs
  refine le_trans ?_ (mul_le_mul_of_nonneg_left h1 K.2)
  have h2 := hμ {s | m ≤ R.wins n s}
  have h3 := ENNReal.toReal_mono (measure_ne_top (K • start p) _) h2
  simpa [Measure.real] using h3

end ClosedWorld.AE
#print axioms ClosedWorld.AE.Runs.budget
