import ClosedWorld
/-! The Bell limit from measurement independence alone. No independent start, no finite world, no reversible law is used.
`chsh`, `corr`, `sg`, `ind`, `Law`, `Rec` are those of `ClosedWorld.lean` (#2149). -/
open MeasureTheory Set
open scoped ENNReal
set_option linter.unusedSectionVars false
noncomputable section
namespace ClosedWorld
attribute [local instance] Classical.propDecidable

/-- **The core.** `E i j`: the runs with setting pair `(i, j)`. `l`: everything the two answers can depend on apart from
the settings. In the runs of `E i j` the product of the answers is `A i (l) · B j (l)`, and the law of `l` is the same
law `ν` for all four pairs. Then every CHSH sum is at most 2. -/
theorem bell_core {Ω Λ : Type*} [MeasurableSpace Ω] [MeasurableSpace Λ] (μ : Measure Ω) [IsFiniteMeasure μ]
    (ν : Measure Λ) [IsProbabilityMeasure ν] {l : Ω → Λ} (ml : Measurable l) {E : Bool → Bool → Set Ω}
    (mE : ∀ i j, MeasurableSet (E i j)) (pos : ∀ i j, μ (E i j) ≠ 0) (f : Ω → ℝ) {A B : Bool → Λ → ℝ}
    (mA : ∀ i, Measurable (A i)) (mB : ∀ j, Measurable (B j)) (bA : ∀ i z, |A i z| ≤ 1) (bB : ∀ j z, |B j z| ≤ 1)
    (hf : ∀ i j, ∀ ω ∈ E i j, f ω = A i (l ω) * B j (l ω))
    (same : ∀ i j, (μ.restrict (E i j)).map l = μ (E i j) • ν) (m : Bool × Bool) :
    |∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * ((∫ ω in E i j, f ω ∂μ) / μ.real (E i j))| ≤ 2 := by
  have e : ∀ i j, (∫ ω in E i j, f ω ∂μ) / μ.real (E i j) = ∫ z, A i z * B j z ∂ν := fun i j => by
    rw [setIntegral_congr_fun (mE i j) (hf i j)]
    have h := integral_map (μ := μ.restrict (E i j)) ml.aemeasurable
      (f := fun z => A i z * B j z) ((mA i).mul (mB j)).aestronglyMeasurable
    rw [← h, same, integral_smul_measure, smul_eq_mul]
    have : μ.real (E i j) ≠ 0 := by
      simpa [Measure.real, ENNReal.toReal_eq_zero_iff, measure_ne_top] using pos i j
    change μ.real (E i j) * _ / _ = _
    field_simp
  simp_rw [e]
  have ib : ∀ i j, Integrable (fun z => A i z * B j z) ν := fun i j =>
    Integrable.of_bound ((mA i).mul (mB j)).aestronglyMeasurable 1 (ae_of_all _ fun z => by
      rw [Real.norm_eq_abs, abs_mul]; exact mul_le_one₀ (bA i z) (abs_nonneg _) (bB j z))
  have e2 : ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * ∫ z, A i z * B j z ∂ν
      = ∫ z, ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i z * B j z) ∂ν := by
    rw [integral_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ => (ib i j).const_mul _]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [integral_finsetSum _ fun j _ => (ib i j).const_mul _]
    exact Finset.sum_congr rfl fun j _ => (integral_const_mul _ _).symm
  rw [e2]
  have := norm_integral_le_of_norm_le_const (μ := ν) (C := (2 : ℝ))
    (f := fun z => ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i z * B j z)) (ae_of_all _ fun z => by
      have := table_bound (fun i => A i z) (fun j => B j z) 1 1 (fun i => bA i z) (fun j => bB j z) m
      simpa using this)
  simpa using this

variable {V Q : Type*} [MeasurableSpace Q]
variable {σ τ Λ : Type*} [MeasurableSpace σ] [MeasurableSingletonClass σ] [MeasurableSpace τ] [MeasurableSingletonClass τ]
  [MeasurableSpace Λ] [MeasurableSingletonClass Λ]

/-- the runs whose settings read `x` and `y` -/
def runs (a : (V → Q) → σ) (b : (V → Q) → τ) (x : σ) (y : τ) : Set (V → Q) := {s | a s = x ∧ b s = y}

/-- **Measurement independence** for the four setting pairs used: the relative frequency of any value `u` of `l` is the same
in the runs of each pair. (Cross-multiplied, so nothing is divided by zero.) Runs with other or no settings don't enter. -/
def SameRest (μ : Measure (V → Q)) (a : (V → Q) → σ) (b : (V → Q) → τ) (l : (V → Q) → Λ) (x : Bool → σ) (y : Bool → τ) :
    Prop := ∀ i j i' j' u, μ (runs a b (x i) (y j) ∩ l ⁻¹' {u}) * μ (runs a b (x i') (y j')) =
      μ (runs a b (x i') (y j') ∩ l ⁻¹' {u}) * μ (runs a b (x i) (y j))

/-- The usual wording: given any value of `l`, the chances of the setting pairs are always the same. -/
theorem sameRest_of_chances {μ : Measure (V → Q)} {a : (V → Q) → σ} {b : (V → Q) → τ} {l : (V → Q) → Λ}
    {x : Bool → σ} {y : Bool → τ}
    (h : ∀ i j u, μ (runs a b (x i) (y j) ∩ l ⁻¹' {u}) = μ (runs a b (x i) (y j)) * μ (l ⁻¹' {u})) :
    SameRest μ a b l x y := fun i j i' j' u => by rw [h, h]; ring

/-- Enough: the setting pair is independent of the rest. The settings may still be correlated with each other, and the
rest may be correlated inside itself without limit. -/
theorem sameRest_of_indep {μ : Measure (V → Q)} {a : (V → Q) → σ} {b : (V → Q) → τ} {l : (V → Q) → Λ}
    (h : ProbabilityTheory.IndepFun (fun s => (a s, b s)) l μ) (x : Bool → σ) (y : Bool → τ) : SameRest μ a b l x y :=
  sameRest_of_chances fun i j u => by
    have e : runs a b (x i) (y j) = (fun s => (a s, b s)) ⁻¹' {(x i, y j)} := by ext s; simp [runs]
    rw [e]
    exact h.measure_inter_preimage_eq_mul _ _ (measurableSet_singleton _) (measurableSet_singleton _)

theorem runs_meas {a : (V → Q) → σ} {b : (V → Q) → τ} (ma : Measurable a) (mb : Measurable b) (x : σ) (y : τ) :
    MeasurableSet (runs a b x y) :=
  (ma (measurableSet_singleton x)).inter (mb (measurableSet_singleton y))

theorem corr_runs (μ : Measure (V → Q)) {a : (V → Q) → σ} {b : (V → Q) → τ} (ma : Measurable a) (mb : Measurable b)
    (q r : (V → Q) → Bool) (x : σ) (y : τ) :
    corr μ a b q r x y = (∫ s in runs a b x y, sg (q s) * sg (r s) ∂μ) / μ.real (runs a b x y) := by
  have mE := runs_meas ma mb x y
  unfold corr
  congr 1
  · rw [← integral_indicator mE]
    refine integral_congr_ae (ae_of_all _ fun s => ?_)
    by_cases h1 : a s = x <;> by_cases h2 : b s = y <;> simp [indicator, runs, ind, h1, h2]
  · rw [← integral_indicator_one mE]
    refine integral_congr_ae (ae_of_all _ fun s => ?_)
    by_cases h1 : a s = x <;> by_cases h2 : b s = y <;> simp [indicator, runs, ind, h1, h2]

/-- **Bell from measurement independence.** Any law `μ` of the world. Answer `q` is fixed by setting `a` and the rest `l`,
answer `r` by setting `b` and the rest `l`. Each setting pair occurs. The rest has the same law in the runs of each pair.
Then every CHSH sum is at most 2. Nothing is asked of the correlations inside the rest. -/
theorem bell_rest [Countable Λ] (μ : Measure (V → Q)) [IsFiniteMeasure μ] {a : (V → Q) → σ} {b : (V → Q) → τ}
    {q r : (V → Q) → Bool} {l : (V → Q) → Λ} (ma : Measurable a) (mb : Measurable b) (ml : Measurable l)
    (hq : ∀ s t, a s = a t → l s = l t → q s = q t) (hr : ∀ s t, b s = b t → l s = l t → r s = r t)
    (x : Bool → σ) (y : Bool → τ) (pos : ∀ i j, μ (runs a b (x i) (y j)) ≠ 0) (mi : SameRest μ a b l x y)
    (m : Bool × Bool) : |chsh μ a b q r x y m| ≤ 2 := by
  let A : Bool → Λ → ℝ := fun i z => if h : ∃ s, a s = x i ∧ l s = z then sg (q h.choose) else 1
  let B : Bool → Λ → ℝ := fun j z => if h : ∃ s, b s = y j ∧ l s = z then sg (r h.choose) else 1
  have hA : ∀ i s, a s = x i → A i (l s) = sg (q s) := fun i s h => by
    have e : ∃ t, a t = x i ∧ l t = l s := ⟨s, h, rfl⟩
    simp only [A, dif_pos e]
    rw [hq _ s (e.choose_spec.1.trans h.symm) e.choose_spec.2]
  have hB : ∀ j s, b s = y j → B j (l s) = sg (r s) := fun j s h => by
    have e : ∃ t, b t = y j ∧ l t = l s := ⟨s, h, rfl⟩
    simp only [B, dif_pos e]
    rw [hr _ s (e.choose_spec.1.trans h.symm) e.choose_spec.2]
  let E0 := runs a b (x true) (y true)
  have mE := fun i j => runs_meas ma mb (x i) (y j)
  have t0 : μ E0 ≠ ⊤ := measure_ne_top _ _
  let ν : Measure Λ := (μ E0)⁻¹ • (μ.restrict E0).map l
  have : IsProbabilityMeasure ν := ⟨by
    change (μ E0)⁻¹ * (μ.restrict E0).map l univ = 1
    rw [Measure.map_apply ml .univ, preimage_univ, Measure.restrict_apply_univ]
    exact ENNReal.inv_mul_cancel (pos true true) t0⟩
  have hsum : chsh μ a b q r x y m = ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) *
      ((∫ s in runs a b (x i) (y j), sg (q s) * sg (r s) ∂μ) / μ.real (runs a b (x i) (y j))) := by
    unfold chsh; simp_rw [corr_runs μ ma mb]
  rw [hsum]
  refine bell_core μ ν ml mE pos _ (A := A) (B := B) (fun _ => measurable_of_countable _) (fun _ => measurable_of_countable _)
    (fun i z => ?_) (fun j z => ?_) (fun i j s hs => ?_) (fun i j => ?_) m
  · simp only [A]; split_ifs <;> simp [sg_abs]
  · simp only [B]; split_ifs <;> simp [sg_abs]
  · rw [hA i s hs.1, hB j s hs.2]
  · refine Measure.ext_of_singleton fun u => ?_
    have mu : MeasurableSet (l ⁻¹' {u}) := ml (measurableSet_singleton u)
    rw [Measure.map_apply ml (measurableSet_singleton u), Measure.restrict_apply mu]
    change _ = μ _ * ((μ E0)⁻¹ * (μ.restrict E0).map l {u})
    rw [Measure.map_apply ml (measurableSet_singleton u), Measure.restrict_apply mu, inter_comm, inter_comm _ E0]
    have h := mi i j true true u
    have h2 : μ (runs a b (x i) (y j) ∩ l ⁻¹' {u}) = μ (runs a b (x i) (y j) ∩ l ⁻¹' {u}) * (μ E0 * (μ E0)⁻¹) := by
      rw [ENNReal.mul_inv_cancel (pos true true) t0, mul_one]
    rw [h2, ← mul_assoc, h]; ring

/-! ### A local law, cut at the tick at which the settings stand -/
section Cut
variable [Finite Q] [MeasurableSingletonClass Q]

/-- full contents of a finite set of cells -/
def cont (S : Finset V) (s : V → Q) : S → Q := fun v => s v
theorem cont_meas (S : Finset V) : Measurable (cont (Q := Q) S) := measurable_pi_iff.2 fun _ => measurable_pi_apply _

/-- the rest: all cells that can matter for one of the two answers and hold no setting -/
def rest (L : Law V Q) (q r : Rec V Q Bool) (SA SB : Finset V) : Finset V := (q.past L ∪ r.past L) \ (SA ∪ SB)

theorem rest_free {L : Law V Q} {q r : Rec V Q Bool} {SA SB : Finset V} {v : V} (h : v ∈ rest L q r SA SB) :
    v ∉ SA ∧ v ∉ SB := by
  have := (Finset.mem_sdiff.1 h).2
  exact ⟨fun k => this (Finset.mem_union_left _ k), fun k => this (Finset.mem_union_right _ k)⟩

/-- **Any local law, any correlated start.** Tick 0 is the tick at which the settings stand in the cells `SA` and `SB`.
`μ` is any law of the whole world at that tick, whatever history produced it. The answers are read later, in any way, from
finite regions. Hypotheses: (locality and timing) the cells that can matter for `q` don't meet `SB`, those for `r` don't
meet `SA`; (preparation) each of the four pairs of contents occurs; (setting independence) the contents of the rest have
the same law for the four pairs; (accounting) `corr` counts every run with the given pair of contents. -/
theorem bell_cut (L : Law V Q) (μ : Measure (V → Q)) [IsFiniteMeasure μ] (SA SB : Finset V) (q r : Rec V Q Bool)
    (hq : Disjoint (q.past L) SB) (hr : Disjoint (r.past L) SA) (x : Bool → SA → Q) (y : Bool → SB → Q)
    (pos : ∀ i j, μ (runs (cont SA) (cont SB) (x i) (y j)) ≠ 0)
    (mi : SameRest μ (cont SA) (cont SB) (cont (rest L q r SA SB)) x y) (m : Bool × Bool) :
    |chsh μ (cont SA) (cont SB) (q.val L) (r.val L) x y m| ≤ 2 := by
  refine bell_rest μ (cont_meas SA) (cont_meas SB) (cont_meas _) (fun s t h1 h2 => ?_) (fun s t h1 h2 => ?_) x y pos mi m
  · refine q.val_dep L fun v hv => ?_
    have hv : v ∈ q.past L := hv
    by_cases h : v ∈ SA
    · exact congrFun h1 ⟨v, h⟩
    · exact congrFun h2 ⟨v, by simp [rest, hv, h, Finset.disjoint_left.1 hq hv]⟩
  · refine r.val_dep L fun v hv => ?_
    have hv : v ∈ r.past L := hv
    by_cases h : v ∈ SB
    · exact congrFun h1 ⟨v, h⟩
    · exact congrFun h2 ⟨v, by simp [rest, hv, h, Finset.disjoint_left.1 hr hv]⟩

/-- An independent start has independent settings (for disjoint setting cells it is the special case, not the hypothesis). -/
theorem sameRest_start (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)] (SA SB N : Finset V) (h : Disjoint (SA ∪ SB) N)
    (x : Bool → SA → Q) (y : Bool → SB → Q) : SameRest (start p) (cont SA) (cont SB) (cont N) x y := by
  refine sameRest_of_indep ?_ x y
  have i := ProbabilityTheory.iIndepFun_infinitePi (P := p) (X := fun _ x => x) fun _ => measurable_id
  have := i.indepFun_finset (SA ∪ SB) N h fun v => measurable_pi_apply v
  exact this.comp (φ := fun f : (SA ∪ SB : Finset V) → Q =>
    ((fun v : SA => f ⟨v, Finset.mem_union_left _ v.2⟩), (fun v : SB => f ⟨v, Finset.mem_union_right _ v.2⟩)))
    (ψ := id) (measurable_of_countable _) measurable_id
end Cut
end ClosedWorld
