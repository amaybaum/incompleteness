import Mathlib
/-! Settings produced inside a closed cellular world with an independent start. -/
open MeasureTheory Set
open scoped ENNReal NNReal
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
noncomputable section
namespace ClosedWorld
attribute [local instance] Classical.propDecidable

variable {V Q : Type*} [MeasurableSpace Q]

/-- Take the cells of `U` from `t`, all others from `s`. -/
def mix (U : Set V) (t s : V → Q) : V → Q := fun i => if i ∈ U then t i else s i

theorem mix_measurable (U : Set V) : Measurable (fun x : (V → Q) × (V → Q) => mix U x.1 x.2) := by
  refine measurable_pi_iff.2 fun i => ?_
  by_cases h : i ∈ U
  · simp only [mix, h, if_true]; exact (measurable_pi_apply i).comp measurable_fst
  · simp only [mix, h, if_false]; exact (measurable_pi_apply i).comp measurable_snd

section Start
variable (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)]

/-- Independent start: each cell has its own law (it may be a certainty). Any number of cells. -/
abbrev start : Measure (V → Q) := Measure.infinitePi p

/-- Drawing the cells of `U` again does not change the law of an independent start. -/
theorem mix_law (U : Set V) : ((start p).prod (start p)).map (fun x => mix U x.1 x.2) = start p := by
  apply Measure.eq_infinitePi
  intro s t ht
  have hm : MeasurableSet (Set.pi (s : Set V) t) := .pi s.countable_toSet fun i _ => ht i
  rw [Measure.map_apply (mix_measurable U) hm]
  have e : (fun x : (V → Q) × (V → Q) => mix U x.1 x.2) ⁻¹' (Set.pi (s : Set V) t)
      = (Set.pi ((s.filter (· ∈ U) : Finset V) : Set V) t) ×ˢ
        (Set.pi ((s.filter (· ∉ U) : Finset V) : Set V) t) := by
    ext ⟨x, y⟩
    simp only [mem_preimage, Set.mem_pi, mem_prod, Finset.coe_filter, mem_ofPred_eq, Finset.mem_coe, mix]
    constructor
    · intro h
      exact ⟨fun i hi => by simpa [hi.2] using h i hi.1, fun i hi => by simpa [hi.2] using h i hi.1⟩
    · rintro ⟨h1, h2⟩ i hi
      by_cases hU : i ∈ U
      · simpa [hU] using h1 i ⟨hi, hU⟩
      · simpa [hU] using h2 i ⟨hi, hU⟩
  rw [e, Measure.prod_prod, Measure.infinitePi_pi _ (fun i _ => ht i),
    Measure.infinitePi_pi _ (fun i _ => ht i), Finset.prod_filter_mul_prod_filter_not]

/-- Mean over the cells of `U`, the others fixed. -/
def avg (U : Set V) (f : (V → Q) → ℝ) (s : V → Q) : ℝ := ∫ t, f (mix U t s) ∂(start p)

variable {p}
variable {f g : (V → Q) → ℝ} {U W : Set V}

theorem bdd_int {C : ℝ} {μ : Measure (V → Q)} [IsFiniteMeasure μ] (hf : Measurable f) (h : ∀ s, |f s| ≤ C) :
    Integrable f μ :=
  Integrable.of_bound hf.aestronglyMeasurable C (ae_of_all _ fun s => by simpa using h s)

theorem avg_measurable (hf : Measurable f) : Measurable (avg p U f) := by
  have h : StronglyMeasurable (fun x : (V → Q) × (V → Q) => f (mix U x.2 x.1)) :=
    (hf.comp ((mix_measurable U).comp measurable_swap)).stronglyMeasurable
  exact (h.integral_prod_right (ν := start p)).measurable

theorem mix_right_measurable (s : V → Q) : Measurable (fun t => mix U t s) :=
  (mix_measurable U).comp (measurable_id.prodMk measurable_const)

theorem avg_bdd {C : ℝ} (h : ∀ s, |f s| ≤ C) (s : V → Q) : |avg p U f s| ≤ C := by
  have := norm_integral_le_of_norm_le_const (μ := start p) (f := fun t => f (mix U t s)) (C := C)
    (ae_of_all _ fun t => by simpa using h _)
  simpa [avg] using this

theorem integral_avg {C : ℝ} (hf : Measurable f) (h : ∀ s, |f s| ≤ C) :
    ∫ s, avg p U f s ∂(start p) = ∫ s, f s ∂(start p) := by
  conv_rhs => rw [← mix_law p U]
  rw [integral_map (mix_measurable U).aemeasurable (hf.aestronglyMeasurable)]
  rw [integral_prod_symm]
  · rfl
  · exact Integrable.of_bound (hf.comp (mix_measurable U)).aestronglyMeasurable C
      (ae_of_all _ fun s => by simpa using h _)

theorem mix_off (t s : V → Q) : ∀ i ∈ Uᶜ, mix U t s i = s i := fun i hi => by
  have : i ∉ U := hi
  simp [mix, this]

theorem avg_mul_right (hg : DependsOn g Uᶜ) (s : V → Q) :
    avg p U (fun s => f s * g s) s = avg p U f s * g s := by
  unfold avg
  rw [← integral_mul_const]
  refine integral_congr_ae (ae_of_all _ fun t => ?_)
  change f _ * g _ = _
  rw [hg (mix_off t s)]

theorem avg_dep (hf : DependsOn f Wᶜ) : DependsOn (avg p U f) Wᶜ := by
  intro x y h
  unfold avg
  refine integral_congr_ae (ae_of_all _ fun t => hf fun i hi => ?_)
  by_cases hU : i ∈ U
  · simp [mix, hU]
  · simp [mix, hU, h i hi]

/-- Splitting: if `f` does not read `W` and `g` does not read `U`, the mean of `f g` splits given the rest. -/
theorem split {C D : ℝ} (hf : Measurable f) (hg : Measurable g) (bf : ∀ s, |f s| ≤ C) (bg : ∀ s, |g s| ≤ D)
    (df : DependsOn f Wᶜ) (dg : DependsOn g Uᶜ) :
    ∫ s, f s * g s ∂(start p) = ∫ s, avg p U f s * avg p W g s ∂(start p) := by
  have hC : ∀ s : V → Q, 0 ≤ C := fun s => (abs_nonneg _).trans (bf s)
  have b1 : ∀ s, |f s * g s| ≤ C * D := fun s => by
    rw [abs_mul]; exact mul_le_mul (bf s) (bg s) (abs_nonneg _) (hC s)
  rw [← integral_avg (U := U) (f := fun s => f s * g s) (hf.mul hg) b1]
  simp_rw [avg_mul_right dg]
  have b2 : ∀ s, |g s * avg p U f s| ≤ C * D := fun s => by
    rw [abs_mul, mul_comm]; exact mul_le_mul (avg_bdd bf s) (bg s) (abs_nonneg _) (hC s)
  have := integral_avg (p := p) (U := W) (f := fun s => g s * avg p U f s) (hg.mul (avg_measurable hf)) b2
  simp_rw [avg_mul_right (avg_dep (p := p) (U := U) df)] at this
  simp_rw [mul_comm (avg p U f _)]
  exact this.symm
end Start

/-! ### One run -/
def sg (b : Bool) : ℝ := if b then 1 else -1
def ind {σ : Type*} (a : (V → Q) → σ) (x : σ) (s : V → Q) : ℝ := if a s = x then 1 else 0

/-- Correlation in the runs whose setting records are `x` and `y` (0 if there are none). -/
def corr {σ τ : Type*} (μ : Measure (V → Q)) (a : (V → Q) → σ) (b : (V → Q) → τ) (q r : (V → Q) → Bool)
    (x : σ) (y : τ) : ℝ :=
  (∫ s, (sg (q s) * ind a x s) * (sg (r s) * ind b y s) ∂μ) / (∫ s, ind a x s * ind b y s ∂μ)

/-- The four CHSH sums: `m` is the place of the minus sign. -/
def chsh {σ τ : Type*} (μ : Measure (V → Q)) (a : (V → Q) → σ) (b : (V → Q) → τ) (q r : (V → Q) → Bool)
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) : ℝ :=
  ∑ i, ∑ j, (if (i, j) = m then -1 else 1) * corr μ a b q r (x i) (y j)

theorem table_bound (A B : Bool → ℝ) (c d : ℝ) (hA : ∀ i, |A i| ≤ c) (hB : ∀ i, |B i| ≤ d) (m : Bool × Bool) :
    |∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i * B j)| ≤ 2 * (c * d) := by
  have a0 := abs_le.1 (hA false); have a1 := abs_le.1 (hA true)
  have b0 := abs_le.1 (hB false); have b1 := abs_le.1 (hB true)
  have hc : 0 ≤ c := (abs_nonneg _).trans (hA true)
  have key : ∀ a a' b b' : ℝ, |a| ≤ c → |a'| ≤ c → |b| ≤ d → |b'| ≤ d →
      |a * (b + b') + a' * (b - b')| ≤ 2 * (c * d) := by
    intro a a' b b' h1 h2 h3 h4
    have h5 : |b + b'| + |b - b'| ≤ 2 * d := by
      rcases abs_cases (b + b') with h | h <;> rcases abs_cases (b - b') with h' | h' <;>
      rcases abs_le.1 h3 with ⟨_, _⟩ <;> rcases abs_le.1 h4 with ⟨_, _⟩ <;> linarith
    calc |a * (b + b') + a' * (b - b')| ≤ |a| * |b + b'| + |a'| * |b - b'| := by
          rw [← abs_mul, ← abs_mul]; exact abs_add_le _ _
      _ ≤ c * |b + b'| + c * |b - b'| := by gcongr
      _ = c * (|b + b'| + |b - b'|) := by ring
      _ ≤ c * (2 * d) := by gcongr
      _ = _ := by ring
  rcases m with ⟨i, j⟩
  cases i <;> cases j <;> simp
  · have := key (A true) (A false) (B true) (B false) (hA _) (hA _) (hB _) (hB _)
    convert this using 2; ring
  · have := key (A true) (A false) (B false) (B true) (hA _) (hA _) (hB _) (hB _)
    convert this using 2; ring
  · have := key (A false) (A true) (B true) (B false) (hA _) (hA _) (hB _) (hB _)
    convert this using 2; ring
  · have := key (A false) (A true) (B false) (B true) (hA _) (hA _) (hB _) (hB _)
    convert this using 2; ring

theorem sg_abs (b : Bool) : |sg b| = 1 := by cases b <;> simp [sg]
theorem ind_nonneg {σ : Type*} (a : (V → Q) → σ) (x s) : 0 ≤ ind a x s := by unfold ind; split_ifs <;> simp
theorem ind_le {σ : Type*} (a : (V → Q) → σ) (x s) : |ind a x s| ≤ 1 := by unfold ind; split_ifs <;> simp
theorem sgind_le {σ : Type*} (a : (V → Q) → σ) (q : (V → Q) → Bool) (x s) : |sg (q s) * ind a x s| ≤ 1 := by
  rw [abs_mul, sg_abs, one_mul]; exact ind_le a x s

section OneRun
variable {σ τ : Type*} [MeasurableSpace σ] [MeasurableSingletonClass σ] [MeasurableSpace τ] [MeasurableSingletonClass τ]

theorem ind_meas {a : (V → Q) → σ} (ha : Measurable a) (x : σ) : Measurable (ind a x) :=
  Measurable.ite (ha (measurableSet_singleton x)) measurable_const measurable_const
theorem sg_meas {q : (V → Q) → Bool} (hq : Measurable q) : Measurable (fun s => sg (q s)) :=
  (measurable_of_countable sg).comp hq
theorem sgind_meas {a : (V → Q) → σ} {q : (V → Q) → Bool} (ha : Measurable a) (hq : Measurable q) (x : σ) :
    Measurable (fun s => sg (q s) * ind a x s) := (sg_meas hq).mul (ind_meas ha x)
omit [MeasurableSpace Q] [MeasurableSpace σ] [MeasurableSingletonClass σ] in
theorem dep_ind {a : (V → Q) → σ} {C : Set V} (h : DependsOn a C) (x : σ) : DependsOn (ind a x) C :=
  fun _ _ e => by simp [ind, h e]
omit [MeasurableSpace Q] [MeasurableSpace σ] [MeasurableSingletonClass σ] in
theorem dep_sgind {a : (V → Q) → σ} {q : (V → Q) → Bool} {C : Set V} (h : DependsOn a C) (h' : DependsOn q C) (x : σ) :
    DependsOn (fun s => sg (q s) * ind a x s) C :=
  fun _ _ e => by simp [ind, h e, h' e]

variable (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)]

theorem avg_sg_le {a : (V → Q) → σ} {q : (V → Q) → Bool} {U : Set V} (ha : Measurable a) (hq : Measurable q)
    (x : σ) (s : V → Q) : |avg p U (fun s => sg (q s) * ind a x s) s| ≤ avg p U (ind a x) s := by
  unfold avg
  refine (abs_integral_le_integral_abs).trans (le_of_eq ?_)
  refine integral_congr_ae (ae_of_all _ fun t => ?_)
  change |_ * _| = _
  rw [abs_mul, sg_abs, one_mul, abs_of_nonneg (ind_nonneg _ _ _)]

/-- **One run, any devices.** Independent start; wing A (setting `a`, answer `q`) does not read the cells `W`,
wing B does not read the cells `U`; what `U` contributes to the setting `a` makes its law the same whatever the other
cells are, and likewise `W` for `b`. Everything else may be shared without limit. Then every CHSH sum is at most 2. -/
theorem fresh_bell {a : (V → Q) → σ} {b : (V → Q) → τ} {q r : (V → Q) → Bool} {U W : Set V}
    (ma : Measurable a) (mb : Measurable b) (mq : Measurable q) (mr : Measurable r)
    (da : DependsOn a Wᶜ) (dq : DependsOn q Wᶜ) (db : DependsOn b Uᶜ) (dr : DependsOn r Uᶜ)
    (c : σ → ℝ) (d : τ → ℝ)
    (fa : ∀ x s, avg p U (ind a x) s = c x) (fb : ∀ y s, avg p W (ind b y) s = d y)
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) :
    |chsh (start p) a b q r x y m| ≤ 2 := by
  set A : Bool → (V → Q) → ℝ := fun i s => avg p U (fun s => sg (q s) * ind a (x i) s) s / c (x i) with hA
  set B : Bool → (V → Q) → ℝ := fun j s => avg p W (fun s => sg (r s) * ind b (y j) s) s / d (y j) with hB
  have mA : ∀ i, Measurable (A i) := fun i =>
    (avg_measurable ((sg_meas mq).mul (ind_meas ma _))).div_const _
  have mB : ∀ i, Measurable (B i) := fun i =>
    (avg_measurable ((sg_meas mr).mul (ind_meas mb _))).div_const _
  have bA : ∀ i s, |A i s| ≤ 1 := fun i s => by
    have h := avg_sg_le p (U := U) ma mq (x i) s
    rw [fa] at h
    rw [hA]; simp only [abs_div]
    exact div_le_one_of_le₀ (h.trans (le_abs_self _)) (abs_nonneg _)
  have bB : ∀ i s, |B i s| ≤ 1 := fun i s => by
    have h := avg_sg_le p (U := W) mb mr (y i) s
    rw [fb] at h
    rw [hB]; simp only [abs_div]
    exact div_le_one_of_le₀ (h.trans (le_abs_self _)) (abs_nonneg _)
  have e : ∀ i j, corr (start p) a b q r (x i) (y j) = ∫ s, A i s * B j s ∂(start p) := by
    intro i j
    unfold corr
    rw [split (U := U) (W := W) (sgind_meas ma mq _) (sgind_meas mb mr _)
        (sgind_le a q _) (sgind_le b r _) (dep_sgind da dq _) (dep_sgind db dr _),
      split (U := U) (W := W) (ind_meas ma _) (ind_meas mb _) (ind_le a _) (ind_le b _) (dep_ind da _) (dep_ind db _)]
    simp_rw [fa, fb]
    simp only [integral_const, probReal_univ, one_smul]
    rw [← integral_div]
    refine integral_congr_ae (ae_of_all _ fun s => ?_)
    simp only [hA, hB]
    rw [div_mul_div_comm]
  have ib : ∀ i j, Integrable (fun s => A i s * B j s) (start p) := fun i j =>
    bdd_int ((mA i).mul (mB j)) (C := 1) fun s => by
      rw [abs_mul]; exact mul_le_one₀ (bA i s) (abs_nonneg _) (bB j s)
  have e2 : chsh (start p) a b q r x y m
      = ∫ s, ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i s * B j s) ∂(start p) := by
    unfold chsh
    rw [integral_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ => (ib i j).const_mul _]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_finsetSum _ fun j _ => (ib i j).const_mul _]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [integral_const_mul, e]
  rw [e2]
  have := norm_integral_le_of_norm_le_const (μ := start p) (C := (2 : ℝ))
    (f := fun s => ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i s * B j s))
    (ae_of_all _ fun s => by
      have := table_bound (fun i => A i s) (fun j => B j s) 1 1 (fun i => bA i s) (fun j => bB j s) m
      simpa using this)
  simpa using this
end OneRun

/-! ### Many runs, one start: the budget -/
section Budget
variable (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)]

/-- The run is won: answers equal, except for the setting pair (true, true), where they must differ. -/
def win (a b q r : (V → Q) → Bool) (s : V → Q) : Prop := xor (q s) (r s) = (a s && b s)
def wi (a b q r : (V → Q) → Bool) (s : V → Q) : ℝ := if win a b q r s then 1 else 0

theorem wi_eq (a b q r : (V → Q) → Bool) (s : V → Q) : wi a b q r s = 1 / 2 + 1 / 2 *
    ∑ i, ∑ j, (if (i, j) = (true, true) then (-1 : ℝ) else 1) * ((sg (q s) * ind a i s) * (sg (r s) * ind b j s)) := by
  unfold wi win ind sg
  cases a s <;> cases b s <;> cases q s <;> cases r s <;> simp <;> norm_num

theorem wi_meas {a b q r : (V → Q) → Bool} (ma : Measurable a) (mb : Measurable b) (mq : Measurable q)
    (mr : Measurable r) : Measurable (wi a b q r) := by
  have : Measurable fun s => (if xor (q s) (r s) = (a s && b s) then (1 : ℝ) else 0) :=
    (measurable_of_countable fun z : (Bool × Bool) × (Bool × Bool) =>
      (if xor z.1.1 z.1.2 = (z.2.1 && z.2.2) then (1 : ℝ) else 0)).comp ((mq.prodMk mr).prodMk (ma.prodMk mb))
  convert this using 2 with s
  unfold wi win; congr

theorem wi_bd (a b q r : (V → Q) → Bool) (s : V → Q) : 0 ≤ wi a b q r s ∧ wi a b q r s ≤ 1 := by
  unfold wi; split_ifs <;> simp

/-- One further run, whatever happened before (`f`): the chance to win is at most `1/2 + κ²`. -/
theorem next_run {a b q r : (V → Q) → Bool} {U W : Set V} {f : (V → Q) → ℝ} {C κ : ℝ}
    (ma : Measurable a) (mb : Measurable b) (mq : Measurable q) (mr : Measurable r) (mf : Measurable f)
    (da : DependsOn a Wᶜ) (dq : DependsOn q Wᶜ) (db : DependsOn b Uᶜ) (dr : DependsOn r Uᶜ)
    (fU : DependsOn f Uᶜ) (fW : DependsOn f Wᶜ) (f0 : ∀ s, 0 ≤ f s) (fC : ∀ s, f s ≤ C)
    (fa : ∀ x s, avg p U (ind a x) s ≤ κ) (fb : ∀ x s, avg p W (ind b x) s ≤ κ) :
    ∫ s, f s * wi a b q r s ∂(start p) ≤ (1 / 2 + κ ^ 2) * ∫ s, f s ∂(start p) := by
  have fA : ∀ s, |f s| ≤ C := fun s => by rw [abs_of_nonneg (f0 s)]; exact fC s
  set A : Bool → (V → Q) → ℝ := fun i => avg p U (fun s => sg (q s) * ind a i s)
  set B : Bool → (V → Q) → ℝ := fun j => avg p W (fun s => sg (r s) * ind b j s)
  have mA : ∀ i, Measurable (A i) := fun i => avg_measurable ((sg_meas mq).mul (ind_meas ma _))
  have mB : ∀ i, Measurable (B i) := fun i => avg_measurable ((sg_meas mr).mul (ind_meas mb _))
  have bA : ∀ i s, |A i s| ≤ κ := fun i s => (avg_sg_le p ma mq i s).trans (fa i s)
  have bB : ∀ i s, |B i s| ≤ κ := fun i s => (avg_sg_le p mb mr i s).trans (fb i s)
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
  refine integral_mono ?_ (i0.const_mul _) (fun s => ?_)
  · have h1 : (fun s => f s * (1 / 2 + 1 / 2 * ∑ i, ∑ j, σ' i j * (A i s * B j s)))
        = fun s => 1 / 2 * f s + 1 / 2 * ∑ i, ∑ j, σ' i j * (f s * (A i s * B j s)) := by
      funext s; simp only [Fintype.sum_bool]; ring
    rw [h1]
    exact (i0.const_mul _).add ((integrable_finsetSum _ fun i _ =>
      integrable_finsetSum _ fun j _ => (i2 i j).const_mul _).const_mul _)
  · have := (abs_le.1 (table_bound (fun i => A i s) (fun j => B j s) κ κ (fun i => bA i s) (fun j => bB j s) (true, true))).2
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
  fa : ∀ k x s, avg p (U k) (ind (a k) x) s ≤ κ
  fb : ∀ k x s, avg p (W k) (ind (b k) x) s ≤ κ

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

/-- Quantum-like score (85 % won, the quantum value is 85.36 %; mean CHSH 2.8): at most `K · (14/25)^N` of the worlds in `20 N` runs. -/
theorem Runs.budget_quantum (R : Runs p (1 / 2)) (μ : Measure (V → Q)) (K : ℝ≥0) (hμ : μ ≤ K • start p) (N : ℕ) :
    μ.real {s | 17 * N ≤ R.wins (20 * N) s} ≤ K * (14 / 25) ^ N := by
  refine (R.budget μ K hμ (X := 17 / 9) (by norm_num) _ _).trans (mul_le_mul_of_nonneg_left ?_ K.2)
  rw [pow_mul, pow_mul, ← div_pow]
  exact pow_le_pow_left₀ (by positivity) (by norm_num) N

/-- A start conditioned on an event of positive chance obeys the hypothesis with `K = 1/chance`. -/
theorem cond_le (E : Set (V → Q)) (hE : start p E ≠ 0) :
    ProbabilityTheory.cond (start p) E ≤ ((start p E).toNNReal)⁻¹ • start p := by
  intro s
  have h0 : start p E ≠ ⊤ := measure_ne_top _ _
  rw [ProbabilityTheory.cond, Measure.smul_apply, Measure.smul_apply, ENNReal.smul_def, ENNReal.coe_inv
    (by simpa [ENNReal.toNNReal_eq_zero_iff, h0] using hE), ENNReal.coe_toNNReal h0]
  simp only [smul_eq_mul]
  gcongr
  exact Measure.restrict_le_self
end Budget

/-! ### Cellular laws -/
section Cells
/-- A local law: the next value of cell `v` is a function of the values of finitely many cells `reads v`. -/
structure Law (V Q : Type*) where
  step : (V → Q) → V → Q
  reads : V → Finset V
  loc : ∀ v, DependsOn (fun s => step s v) (reads v : Set V)

/-- All start cells that can matter for the region `R` after `T` ticks. -/
def Law.past (L : Law V Q) : ℕ → Finset V → Finset V
  | 0, R => R
  | T + 1, R => L.past T (R.biUnion L.reads)

theorem Law.past_spec (L : Law V Q) (T : ℕ) : ∀ (R : Finset V) (s t : V → Q),
    (∀ v ∈ L.past T R, s v = t v) → ∀ v ∈ R, L.step^[T] s v = L.step^[T] t v := by
  induction T with
  | zero => intro R s t h v hv; exact h v hv
  | succ T ih =>
    intro R s t h v hv
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
    exact L.loc v fun u hu => ih _ s t h u (Finset.mem_biUnion.2 ⟨v, hv, hu⟩)

/-- A record: read at tick `T` from the finite region `R`, in any way. -/
structure Rec (V Q β : Type*) where
  T : ℕ
  R : Finset V
  read : (V → Q) → β
  dep : DependsOn read (R : Set V)

def Rec.val {β : Type*} (c : Rec V Q β) (L : Law V Q) (s : V → Q) : β := c.read (L.step^[c.T] s)
def Rec.past {β : Type*} (c : Rec V Q β) (L : Law V Q) : Finset V := L.past c.T c.R

theorem Rec.val_dep {β : Type*} (c : Rec V Q β) (L : Law V Q) : DependsOn (c.val L) (c.past L : Set V) :=
  fun s t h => c.dep fun v hv => L.past_spec _ _ s t h v hv

theorem dep_meas [Finite Q] [MeasurableSingletonClass Q] {β : Type*} [MeasurableSpace β] {f : (V → Q) → β}
    {C : Finset V} (h : DependsOn f (C : Set V)) : Measurable f := by
  by_cases hβ : Nonempty (V → Q)
  · obtain ⟨s0⟩ := hβ
    have : f = (fun u : C → Q => f fun v => if hv : v ∈ C then u ⟨v, hv⟩ else s0 v) ∘ fun s (v : C) => s v := by
      funext s
      exact h fun v hv => by have : v ∈ C := hv; simp [this]
    rw [this]
    exact (measurable_of_countable _).comp (measurable_pi_iff.2 fun v => measurable_pi_apply _)
  · exact fun _ _ => by
      convert MeasurableSet.empty
      ext s; exact (hβ ⟨s⟩).elim

variable [Finite Q] [MeasurableSingletonClass Q]
variable {σ τ : Type*} [MeasurableSpace σ] [MeasurableSingletonClass σ] [MeasurableSpace τ] [MeasurableSingletonClass τ]
variable (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)]

theorem compl_of_disjoint {β : Type*} {f : (V → Q) → β} {C : Finset V} {U : Set V} (h : DependsOn f (C : Set V))
    (hd : ∀ v ∈ C, v ∉ U) : DependsOn f Uᶜ := h.mono fun v hv => hd v hv

theorem avg_own {β : Type*} {U : Set V} (f : (V → Q) → ℝ) (hf : DependsOn f U) (s : V → Q) :
    avg p U f s = ∫ t, f t ∂(start p) := by
  unfold avg
  exact integral_congr_ae (ae_of_all _ fun t => hf fun i hi => by simp [mix, hi])

/-- **Main theorem, first form.** Any local law, finitely many values per cell, any number of cells, independent start,
settings and answers all made inside by any devices. If the past of each setting record is disjoint from the past of
both records of the other wing, every CHSH sum of the recorded data is at most 2. -/
theorem closed_bell (L : Law V Q) (a : Rec V Q σ) (b : Rec V Q τ) (q r : Rec V Q Bool)
    (h1 : Disjoint (a.past L) (b.past L)) (h2 : Disjoint (a.past L) (r.past L)) (h3 : Disjoint (b.past L) (q.past L))
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) :
    |chsh (start p) (a.val L) (b.val L) (q.val L) (r.val L) x y m| ≤ 2 := by
  have nd : ∀ {C D : Finset V}, Disjoint C D → ∀ v ∈ C, v ∉ (D : Set V) := fun h v hv hv' =>
    Finset.disjoint_left.1 h hv hv'
  exact fresh_bell p (U := (a.past L : Set V)) (W := (b.past L : Set V))
    (dep_meas (a.val_dep L)) (dep_meas (b.val_dep L)) (dep_meas (q.val_dep L)) (dep_meas (r.val_dep L))
    (compl_of_disjoint (a.val_dep L) (nd h1)) (compl_of_disjoint (q.val_dep L) (nd h3.symm))
    (compl_of_disjoint (b.val_dep L) (nd h1.symm)) (compl_of_disjoint (r.val_dep L) (nd h2.symm))
    (fun x => ∫ t, ind (a.val L) x t ∂(start p)) (fun y => ∫ t, ind (b.val L) y t ∂(start p))
    (fun x s => avg_own (β := ℝ) p _ (dep_ind (a.val_dep L) x) s)
    (fun y s => avg_own (β := ℝ) p _ (dep_ind (b.val_dep L) y) s) x y m

/-- **Second form: fresh cells.** The pasts may overlap without limit. It is enough that some cells `U` outside the past
of wing B give the setting `a` a law that does not depend on the other cells, and likewise `W` for `b`. -/
theorem closed_bell_fresh (L : Law V Q) (a : Rec V Q σ) (b : Rec V Q τ) (q r : Rec V Q Bool) (U W : Set V)
    (ua : ∀ v ∈ a.past L, v ∉ W) (uq : ∀ v ∈ q.past L, v ∉ W) (ub : ∀ v ∈ b.past L, v ∉ U) (ur : ∀ v ∈ r.past L, v ∉ U)
    (c : σ → ℝ) (d : τ → ℝ)
    (fa : ∀ x s, avg p U (ind (a.val L) x) s = c x) (fb : ∀ y s, avg p W (ind (b.val L) y) s = d y)
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) :
    |chsh (start p) (a.val L) (b.val L) (q.val L) (r.val L) x y m| ≤ 2 :=
  fresh_bell p (U := U) (W := W)
    (dep_meas (a.val_dep L)) (dep_meas (b.val_dep L)) (dep_meas (q.val_dep L)) (dep_meas (r.val_dep L))
    (compl_of_disjoint (a.val_dep L) ua) (compl_of_disjoint (q.val_dep L) uq)
    (compl_of_disjoint (b.val_dep L) ub) (compl_of_disjoint (r.val_dep L) ur) c d fa fb x y m

theorem Law.step_meas (L : Law V Q) (n : ℕ) : Measurable (L.step^[n]) :=
  Measurable.iterate (measurable_pi_iff.2 fun v => dep_meas (L.loc v)) n

theorem chsh_map (μ : Measure (V → Q)) {Φ : (V → Q) → (V → Q)} (hΦ : Measurable Φ) {a : (V → Q) → σ} {b : (V → Q) → τ}
    {q r : (V → Q) → Bool} (ma : Measurable a) (mb : Measurable b) (mq : Measurable q) (mr : Measurable r)
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) :
    chsh μ (a ∘ Φ) (b ∘ Φ) (q ∘ Φ) (r ∘ Φ) x y m = chsh (μ.map Φ) a b q r x y m := by
  unfold chsh corr
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  rw [integral_map (f := fun s => (sg (q s) * ind a (x i) s) * (sg (r s) * ind b (y j) s)) hΦ.aemeasurable
      ((sgind_meas ma mq _).mul (sgind_meas mb mr _)).aestronglyMeasurable,
    integral_map (f := fun s => ind a (x i) s * ind b (y j) s) hΦ.aemeasurable
      ((ind_meas ma _).mul (ind_meas mb _)).aestronglyMeasurable]
  rfl

/-- In a finite world a reversible law keeps the uniform independent start at every tick. -/
theorem uniform_kept [Fintype V] (L : Law V Q) (hL : Function.Bijective L.step) (c : ℝ≥0∞) (hp : ∀ v x, p v {x} = c)
    (n : ℕ) : (start p).map (L.step^[n]) = start p := by
  have : Countable (V → Q) := Finite.to_countable
  refine Measure.ext_of_singleton fun t => ?_
  rw [Measure.map_apply (L.step_meas n) (measurableSet_singleton t)]
  obtain ⟨s, hs⟩ := (hL.iterate n).2 t
  have e : L.step^[n] ⁻¹' {t} = {s} := by
    ext u; simp only [mem_preimage, mem_singleton_iff, ← hs]; exact (hL.iterate n).1.eq_iff
  have h : ∀ u : V → Q, start p {u} = c ^ Fintype.card V := fun u => by
    rw [start, Measure.infinitePi_singleton_of_fintype]; simp [hp]
  rw [e, h, h]

/-- **Third form: a world of any age, wings out of reach.** Cells lie in a metric space and a cell reads only within
distance `ρ`. At tick `t₀` the state has independent cells (for instance at the start; or at every tick, if the law keeps
an independent start, as a reversible law keeps the uniform one). The records are read `a.T, b.T, q.T, r.T` ticks later.
Whatever happened before `t₀`: if the setting regions are farther from the other wing's regions than the
influence can travel, every CHSH sum is at most 2. -/
theorem any_age_bell [PseudoMetricSpace V] (L : Law V Q) {ρ : ℝ} (hρ : 0 ≤ ρ) (reach : ∀ v, ∀ u ∈ L.reads v, dist u v ≤ ρ)
    (μ : Measure (V → Q)) (t₀ : ℕ) (hμ : μ.map (L.step^[t₀]) = start p)
    (a : Rec V Q σ) (b : Rec V Q τ) (q r : Rec V Q Bool)
    (h1 : ∀ u ∈ a.R, ∀ v ∈ b.R, ρ * a.T + ρ * b.T < dist u v)
    (h2 : ∀ u ∈ a.R, ∀ v ∈ r.R, ρ * a.T + ρ * r.T < dist u v)
    (h3 : ∀ u ∈ b.R, ∀ v ∈ q.R, ρ * b.T + ρ * q.T < dist u v)
    (x : Bool → σ) (y : Bool → τ) (m : Bool × Bool) :
    |chsh μ (a.val L ∘ L.step^[t₀]) (b.val L ∘ L.step^[t₀]) (q.val L ∘ L.step^[t₀]) (r.val L ∘ L.step^[t₀]) x y m| ≤ 2 := by
  have ball : ∀ (T : ℕ) (R : Finset V), ∀ u ∈ L.past T R, ∃ v ∈ R, dist u v ≤ ρ * T := by
    intro T
    induction T with
    | zero => intro R u hu; exact ⟨u, hu, by simp⟩
    | succ T ih =>
      intro R u hu
      obtain ⟨w, hw, h⟩ := ih _ u hu
      obtain ⟨v, hv, hw⟩ := Finset.mem_biUnion.1 hw
      refine ⟨v, hv, (dist_triangle u w v).trans ?_⟩
      have := reach v w hw
      push_cast; linarith
  have dj : ∀ (T T' : ℕ) (R R' : Finset V),
      (∀ u ∈ R, ∀ v ∈ R', ρ * T + ρ * T' < dist u v) → Disjoint (L.past T R) (L.past T' R') := by
    intro T T' R R' h
    refine Finset.disjoint_left.2 fun w hw hw' => ?_
    obtain ⟨u, hu, h1⟩ := ball _ _ w hw
    obtain ⟨v, hv, h2⟩ := ball _ _ w hw'
    have := h u hu v hv
    have := dist_triangle_left u v w
    linarith
  rw [chsh_map μ (L.step_meas t₀) (dep_meas (a.val_dep L)) (dep_meas (b.val_dep L)) (dep_meas (q.val_dep L))
    (dep_meas (r.val_dep L)), hμ]
  exact closed_bell p L a b q r (dj _ _ _ _ h1) (dj _ _ _ _ h2) (dj _ _ _ _ h3) x y m

/-- Runs in one cellular world, for the budget theorem: `U k`, `W k` are fresh cells of the two settings of run `k`. -/
def Runs.ofCells {κ : ℝ} (L : Law V Q) (a b q r : ℕ → Rec V Q Bool) (U W : ℕ → Set V)
    (hA : ∀ k, ∀ v ∈ W k, v ∉ (a k).past L ∧ v ∉ (q k).past L)
    (hB : ∀ k, ∀ v ∈ U k, v ∉ (b k).past L ∧ v ∉ (r k).past L)
    (hold : ∀ k, ∀ j < k, ∀ v, v ∈ U k ∨ v ∈ W k →
      v ∉ (a j).past L ∧ v ∉ (b j).past L ∧ v ∉ (q j).past L ∧ v ∉ (r j).past L)
    (fa : ∀ k x s, avg p (U k) (ind ((a k).val L) x) s ≤ κ)
    (fb : ∀ k x s, avg p (W k) (ind ((b k).val L) x) s ≤ κ) : Runs p κ where
  a k := (a k).val L
  b k := (b k).val L
  q k := (q k).val L
  r k := (r k).val L
  U := U
  W := W
  ma k := dep_meas ((a k).val_dep L)
  mb k := dep_meas ((b k).val_dep L)
  mq k := dep_meas ((q k).val_dep L)
  mr k := dep_meas ((r k).val_dep L)
  da k := compl_of_disjoint ((a k).val_dep L) fun v h h' => (hA k v h').1 h
  dq k := compl_of_disjoint ((q k).val_dep L) fun v h h' => (hA k v h').2 h
  db k := compl_of_disjoint ((b k).val_dep L) fun v h h' => (hB k v h').1 h
  dr k := compl_of_disjoint ((r k).val_dep L) fun v h h' => (hB k v h').2 h
  old k j hj C hC := by
    have hv : ∀ v ∈ C, v ∈ U k ∨ v ∈ W k := by
      intro v hv
      rcases List.mem_cons.1 hC with rfl | h
      · exact Or.inl hv
      · rw [List.mem_singleton.1 h] at hv; exact Or.inr hv
    exact ⟨compl_of_disjoint ((a j).val_dep L) fun v h h' => (hold k j hj v (hv v h')).1 h,
      compl_of_disjoint ((b j).val_dep L) fun v h h' => (hold k j hj v (hv v h')).2.1 h,
      compl_of_disjoint ((q j).val_dep L) fun v h h' => (hold k j hj v (hv v h')).2.2.1 h,
      compl_of_disjoint ((r j).val_dep L) fun v h h' => (hold k j hj v (hv v h')).2.2.2 h⟩
  fa := fa
  fb := fb
end Cells
end ClosedWorld
#print axioms ClosedWorld.fresh_bell
#print axioms ClosedWorld.Runs.budget
#print axioms ClosedWorld.Runs.budget_quantum
#print axioms ClosedWorld.cond_le
#print axioms ClosedWorld.closed_bell
#print axioms ClosedWorld.closed_bell_fresh
#print axioms ClosedWorld.any_age_bell
#print axioms ClosedWorld.Runs.ofCells
#print axioms ClosedWorld.uniform_kept
