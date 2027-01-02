import ClosedWorld
/-! Repair of T2 and a check that its hypotheses are not empty. Builds on `ClosedWorld.lean` of the attacked line. -/
open MeasureTheory Set
noncomputable section
namespace ClosedWorld
attribute [local instance] Classical.propDecidable
variable {V Q : Type*} [MeasurableSpace Q]
variable (p : V → Measure Q) [∀ v, IsProbabilityMeasure (p v)]
variable {σ τ : Type*} [MeasurableSpace σ] [MeasurableSingletonClass σ] [MeasurableSpace τ] [MeasurableSingletonClass τ]

/-- **T2 repaired.** As `fresh_bell`, but (1) only for almost every start, so certain cells (a prepared laboratory) are
really covered; (2) `h`, `k`: chance that a usable run takes place on side A, side B, given all other cells: it may depend on
the shared cells in any way, but not on which setting comes out; (3) the chance of a setting may vary with the other
cells by a relative error `ε`. The four averages are over usable runs only. Then `|S| ≤ 2 + 16 ε`. -/
theorem fresh_bell_robust {a : (V → Q) → σ} {b : (V → Q) → τ} {q r : (V → Q) → Bool} {U W : Set V}
    (ma : Measurable a) (mb : Measurable b) (mq : Measurable q) (mr : Measurable r)
    (da : DependsOn a Wᶜ) (dq : DependsOn q Wᶜ) (db : DependsOn b Uᶜ) (dr : DependsOn r Uᶜ)
    (x : Bool → σ) (y : Bool → τ) (c d : Bool → ℝ) (hc : ∀ i, 0 < c i) (hd : ∀ j, 0 < d j)
    (h k : (V → Q) → ℝ) (mh : Measurable h) (mk : Measurable k)
    (h01 : ∀ s, 0 ≤ h s ∧ h s ≤ 1) (k01 : ∀ s, 0 ≤ k s ∧ k s ≤ 1) {ε : ℝ} (e0 : 0 ≤ ε) (e1 : ε ≤ 1)
    (fa : ∀ i, ∀ᵐ s ∂(start p), |avg p U (ind a (x i)) s - c i * h s| ≤ ε * (c i * h s))
    (fb : ∀ j, ∀ᵐ s ∂(start p), |avg p W (ind b (y j)) s - d j * k s| ≤ ε * (d j * k s))
    (m : Bool × Bool) :
    |chsh (start p) a b q r x y m| ≤ 2 + 16 * ε := by
  set α : Bool → (V → Q) → ℝ := fun i => avg p U (ind a (x i)) with hα
  set β : Bool → (V → Q) → ℝ := fun j => avg p W (ind b (y j)) with hβ
  set A : Bool → (V → Q) → ℝ := fun i => avg p U (fun s => sg (q s) * ind a (x i) s) with hA
  set B : Bool → (V → Q) → ℝ := fun j => avg p W (fun s => sg (r s) * ind b (y j) s) with hB
  set M : ℝ := ∫ s, h s * k s ∂(start p) with hM
  have mα : ∀ i, Measurable (α i) := fun i => avg_measurable (ind_meas ma _)
  have mβ : ∀ i, Measurable (β i) := fun i => avg_measurable (ind_meas mb _)
  have mA : ∀ i, Measurable (A i) := fun i => avg_measurable ((sg_meas mq).mul (ind_meas ma _))
  have mB : ∀ i, Measurable (B i) := fun i => avg_measurable ((sg_meas mr).mul (ind_meas mb _))
  have Aα : ∀ i s, |A i s| ≤ α i s := fun i s => avg_sg_le p ma mq (x i) s
  have Bβ : ∀ i s, |B i s| ≤ β i s := fun i s => avg_sg_le p mb mr (y i) s
  have α1 : ∀ i s, |α i s| ≤ 1 := fun i s => avg_bdd (ind_le a _) s
  have β1 : ∀ i s, |β i s| ≤ 1 := fun i s => avg_bdd (ind_le b _) s
  have α0 : ∀ i s, 0 ≤ α i s := fun i s => (abs_nonneg _).trans (Aα i s)
  have β0 : ∀ i s, 0 ≤ β i s := fun i s => (abs_nonneg _).trans (Bβ i s)
  have iAB : ∀ i j, Integrable (fun s => A i s * B j s) (start p) := fun i j =>
    bdd_int ((mA i).mul (mB j)) (C := 1) fun s => by
      rw [abs_mul]
      exact mul_le_one₀ ((Aα i s).trans (le_of_abs_le (α1 i s))) (abs_nonneg _) ((Bβ j s).trans (le_of_abs_le (β1 j s)))
  have iαβ : ∀ i j, Integrable (fun s => α i s * β j s) (start p) := fun i j =>
    bdd_int ((mα i).mul (mβ j)) (C := 1) fun s => by
      rw [abs_mul]; exact mul_le_one₀ (α1 i s) (abs_nonneg _) (β1 j s)
  have ihk : Integrable (fun s => h s * k s) (start p) := bdd_int (mh.mul mk) (C := 1) fun s => by
      rw [abs_mul, abs_of_nonneg (h01 s).1, abs_of_nonneg (k01 s).1]
      exact mul_le_one₀ (h01 s).2 (k01 s).1 (k01 s).2
  have M0 : 0 ≤ M := integral_nonneg fun s => mul_nonneg (h01 s).1 (k01 s).1
  -- number of usable runs with settings i, j
  set N : Bool → Bool → ℝ := fun i j => ∫ s, α i s * β j s ∂(start p) with hN
  set I : Bool → Bool → ℝ := fun i j => ∫ s, A i s * B j s ∂(start p) with hI
  have cor : ∀ i j, corr (start p) a b q r (x i) (y j) = I i j / N i j := by
    intro i j
    unfold corr
    rw [split (U := U) (W := W) (sgind_meas ma mq _) (sgind_meas mb mr _)
        (sgind_le a q _) (sgind_le b r _) (dep_sgind da dq _) (dep_sgind db dr _),
      split (U := U) (W := W) (ind_meas ma _) (ind_meas mb _) (ind_le a _) (ind_le b _) (dep_ind da _) (dep_ind db _)]
  have IN : ∀ i j, |I i j| ≤ N i j := fun i j => by
    refine (abs_integral_le_integral_abs).trans (integral_mono (iAB i j).abs (iαβ i j) fun s => ?_)
    change |A i s * B j s| ≤ _
    rw [abs_mul]; exact mul_le_mul (Aα i s) (Bβ j s) (abs_nonneg _) (α0 i s)
  have cd : ∀ i j, 0 < c i * d j := fun i j => mul_pos (hc i) (hd j)
  have Nup : ∀ i j, N i j ≤ (1 + ε) ^ 2 * (c i * d j) * M := fun i j => by
    rw [hM, ← integral_const_mul]
    refine integral_mono_ae (iαβ i j) (ihk.const_mul _) ?_
    filter_upwards [fa i, fb j] with s h1 h2
    have u1 : α i s ≤ (1 + ε) * (c i * h s) := by have := (abs_le.1 h1).2; simp only [hα]; linarith
    have u2 : β j s ≤ (1 + ε) * (d j * k s) := by have := (abs_le.1 h2).2; simp only [hβ]; linarith
    calc α i s * β j s ≤ ((1 + ε) * (c i * h s)) * ((1 + ε) * (d j * k s)) :=
          mul_le_mul u1 u2 (β0 j s) ((α0 i s).trans u1)
      _ = _ := by ring
  have Nlo : ∀ i j, (1 - ε) ^ 2 * (c i * d j) * M ≤ N i j := fun i j => by
    rw [hM, ← integral_const_mul]
    refine integral_mono_ae (ihk.const_mul _) (iαβ i j) ?_
    filter_upwards [fa i, fb j] with s h1 h2
    have u1 : (1 - ε) * (c i * h s) ≤ α i s := by have := (abs_le.1 h1).1; simp only [hα]; linarith
    have u2 : (1 - ε) * (d j * k s) ≤ β j s := by have := (abs_le.1 h2).1; simp only [hβ]; linarith
    have e1' : 0 ≤ 1 - ε := by linarith
    calc _ = ((1 - ε) * (c i * h s)) * ((1 - ε) * (d j * k s)) := by ring
      _ ≤ _ := mul_le_mul u1 u2 (mul_nonneg e1' (mul_nonneg (hd j).le (k01 s).1)) (α0 i s)
  rcases M0.eq_or_lt with hz | Mp
  · -- no usable runs at all
    have : ∀ i j, corr (start p) a b q r (x i) (y j) = 0 := fun i j => by
      rw [cor]
      have h1 := Nup i j; have h2 := Nlo i j
      rw [← hz, mul_zero] at h1 h2
      rw [le_antisymm h1 h2, div_zero]
    unfold chsh; simp only [this, mul_zero, Finset.sum_const_zero, abs_zero]; linarith
  · set P : ℝ := (1 + ε) ^ 2 with hP
    have Pp : 0 < P := by positivity
    have near : ∀ i j, |corr (start p) a b q r (x i) (y j) - I i j / (P * (c i * d j) * M)| ≤ 4 * ε := by
      intro i j
      rw [cor]
      have T0 : 0 < P * (c i * d j) * M := mul_pos (mul_pos Pp (cd i j)) Mp
      have hNT : N i j ≤ P * (c i * d j) * M := Nup i j
      have hl : (1 - 4 * ε) * (P * (c i * d j) * M) ≤ N i j := by
        refine le_trans ?_ (Nlo i j)
        have : (1 - 4 * ε) * P ≤ (1 - ε) ^ 2 := by rw [hP]; nlinarith [mul_nonneg e0 e0, mul_nonneg (mul_nonneg e0 e0) e0]
        have := mul_le_mul_of_nonneg_right this (mul_pos (cd i j) Mp).le
        linarith
      have N0 : 0 ≤ N i j := (abs_nonneg _).trans (IN i j)
      rcases N0.eq_or_lt with n0 | np
      · have : I i j = 0 := by have := IN i j; rw [← n0] at this; exact abs_eq_zero.1 (le_antisymm this (abs_nonneg _))
        rw [this]; simp; exact e0
      · have : I i j / N i j - I i j / (P * (c i * d j) * M) = I i j / N i j * (1 - N i j / (P * (c i * d j) * M)) := by
          field_simp
        rw [this, abs_mul]
        have b1 : |I i j / N i j| ≤ 1 := by
          rw [abs_div, abs_of_pos np]; exact (div_le_one np).2 (IN i j)
        have b2 : 0 ≤ 1 - N i j / (P * (c i * d j) * M) := by
          have := (div_le_one T0).2 hNT; linarith
        have b3 : 1 - N i j / (P * (c i * d j) * M) ≤ 4 * ε := by
          have := (le_div_iff₀ T0).2 hl; linarith
        rw [abs_of_nonneg b2]
        calc _ ≤ 1 * (1 - N i j / (P * (c i * d j) * M)) := mul_le_mul_of_nonneg_right b1 b2
          _ ≤ _ := by linarith
    have loc : |∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (I i j / (P * (c i * d j) * M))| ≤ 2 := by
      have e : ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (I i j / (P * (c i * d j) * M))
          = (P * M)⁻¹ * ∫ s, ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i s / c i * (B j s / d j)) ∂(start p) := by
        have ii : ∀ i j, Integrable (fun s => A i s / c i * (B j s / d j)) (start p) := fun i j => by
          have := (iAB i j).div_const (c i * d j)
          refine this.congr (ae_of_all _ fun s => ?_)
          change _ / _ = _ / _ * (_ / _); rw [div_mul_div_comm]
        rw [integral_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ => (ii i j).const_mul _, Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [integral_finsetSum _ fun j _ => (ii i j).const_mul _, Finset.mul_sum]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [integral_const_mul]
        have : ∫ s, A i s / c i * (B j s / d j) ∂(start p) = I i j / (c i * d j) := by
          simp only [hI]; rw [← integral_div]
          exact integral_congr_ae (ae_of_all _ fun s => div_mul_div_comm _ _ _ _)
        rw [this]
        have := (hc i).ne'; have := (hd j).ne'; have := Pp.ne'; have := Mp.ne'
        field_simp
      rw [e, abs_mul, abs_of_pos (inv_pos.2 (mul_pos Pp Mp))]
      have b : |∫ s, ∑ i, ∑ j, (if (i, j) = m then (-1 : ℝ) else 1) * (A i s / c i * (B j s / d j)) ∂(start p)|
          ≤ 2 * P * M := by
        rw [hM, ← integral_const_mul, ← Real.norm_eq_abs]
        refine norm_integral_le_of_norm_le (ihk.const_mul (2 * P)) ?_
        filter_upwards [fa true, fa false, fb true, fb false] with s h1 h2 h3 h4
        have ga : ∀ i, |A i s / c i| ≤ (1 + ε) * h s := by
          intro i
          have hf : |avg p U (ind a (x i)) s - c i * h s| ≤ ε * (c i * h s) := by cases i <;> assumption
          rw [abs_div, abs_of_pos (hc i), div_le_iff₀ (hc i)]
          have := (abs_le.1 hf).2; have := Aα i s; simp only [hα] at this; linarith
        have gb : ∀ i, |B i s / d i| ≤ (1 + ε) * k s := by
          intro i
          have hf : |avg p W (ind b (y i)) s - d i * k s| ≤ ε * (d i * k s) := by cases i <;> assumption
          rw [abs_div, abs_of_pos (hd i), div_le_iff₀ (hd i)]
          have := (abs_le.1 hf).2; have := Bβ i s; simp only [hβ] at this; linarith
        have := table_bound (fun i => A i s / c i) (fun j => B j s / d j) _ _ ga gb m
        rw [Real.norm_eq_abs]
        refine this.trans (le_of_eq ?_); rw [hP]; ring
      calc _ ≤ (P * M)⁻¹ * (2 * P * M) := mul_le_mul_of_nonneg_left b (inv_pos.2 (mul_pos Pp Mp)).le
        _ = 2 := by have := Pp.ne'; have := Mp.ne'; field_simp
    have key : ∀ i j, (if (i, j) = m then (-1 : ℝ) else 1) * corr (start p) a b q r (x i) (y j)
        ≤ (if (i, j) = m then (-1 : ℝ) else 1) * (I i j / (P * (c i * d j) * M)) + 4 * ε ∧
        (if (i, j) = m then (-1 : ℝ) else 1) * (I i j / (P * (c i * d j) * M)) - 4 * ε
        ≤ (if (i, j) = m then (-1 : ℝ) else 1) * corr (start p) a b q r (x i) (y j) := by
      intro i j
      have := abs_le.1 (near i j)
      split_ifs <;> constructor <;> linarith [this.1, this.2]
    have l := abs_le.1 loc
    unfold chsh
    simp only [Fintype.sum_bool] at l ⊢
    have k1 := key true true; have k2 := key true false; have k3 := key false true; have k4 := key false false
    exact abs_le.2 ⟨by linarith [k1.2, k2.2, k3.2, k4.2, l.1], by linarith [k1.1, k2.1, k3.1, k4.1, l.2]⟩

/-! ### The hypotheses are not empty: a real cellular law in an infinite world -/

/-- A fair two-valued cell `u` whose change always changes the setting makes the setting fair, whatever the other cells are. -/
theorem avg_flip (p : V → Measure Bool) [∀ v, IsProbabilityMeasure (p v)] (u : V) (hu : ∀ z, (p u).real {z} = 1 / 2)
    (a : (V → Bool) → Bool) (ha : DependsOn a univ)
    (flip : ∀ s t : V → Bool, (∀ v, v ≠ u → s v = t v) → s u ≠ t u → a s ≠ a t) (x : Bool) (s : V → Bool) :
    avg p {u} (ind a x) s = 1 / 2 := by
  obtain ⟨z, hz⟩ : ∃ z : Bool, ∀ t : V → Bool, a (mix {u} t s) = x ↔ t u = z := by
    let e : Bool → V → Bool := fun z i => if i = u then z else s i
    have he : ∀ t : V → Bool, mix {u} t s = e (t u) := fun t => by
      funext i; by_cases h : i = u <;> simp [mix, e, h]
    have hne : a (e true) ≠ a (e false) := flip _ _ (fun v hv => by simp [e, hv]) (by simp [e])
    by_cases h : a (e true) = x
    · refine ⟨true, fun t => ?_⟩
      rw [he]; cases ht : t u <;> simp [h]
      intro h'; exact hne (h.trans h'.symm)
    · refine ⟨false, fun t => ?_⟩
      rw [he]; cases ht : t u <;> simp [h]
      revert hne h; cases a (e true) <;> cases a (e false) <;> cases x <;> simp
  unfold avg
  have e1 : (fun t : V → Bool => ind a x (mix {u} t s)) = Set.indicator {t | t u = z} 1 := by
    funext t; simp only [ind, hz, Set.indicator, mem_ofPred_eq, Pi.one_apply]
  have ms : MeasurableSet {t : V → Bool | t u = z} := measurableSet_preimage (f := fun t : V → Bool => t u) (measurable_pi_apply u) (measurableSet_singleton z)
  rw [e1, integral_indicator_one ms, ← hu z]
  have := (measurePreserving_eval_infinitePi p u)
  rw [← this.map_eq, map_measureReal_apply (measurable_pi_apply u) (measurableSet_singleton z)]
  rfl

/-- Next value = sum (mod 2) of the cell and its two neighbours, on the infinite line. -/
def sum3 : Law ℤ Bool where
  step s v := xor (s (v - 1)) (xor (s v) (s (v + 1)))
  reads v := {v - 1, v, v + 1}
  loc v s t h := by
    have h1 := h (v - 1) (by simp); have h2 := h v (by simp); have h3 := h (v + 1) (by simp)
    simp only [h1, h2, h3]

/-- The value of cell `v` at tick 2. -/
def at2 (v : ℤ) : Rec ℤ Bool Bool := ⟨2, {v}, fun s => s v, fun _ _ h => h v (by simp)⟩

theorem at2_val (v : ℤ) (s : ℤ → Bool) : (at2 v).val sum3 s = xor (s (v - 2)) (xor (s v) (s (v + 2))) := by
  have e1 : v - 1 - 1 = v - 2 := by ring
  have e2 : v + 1 + 1 = v + 2 := by ring
  have e3 : v - 1 + 1 = v := by ring
  have e4 : v + 1 - 1 = v := by ring
  change sum3.step (sum3.step s) v = _
  simp only [sum3, e1, e2, e3, e4]
  cases s (v - 2) <;> cases s (v - 1) <;> cases s v <;> cases s (v + 1) <;> cases s (v + 2) <;> rfl

theorem at2_past (c v : ℤ) (h : v ∈ (at2 c).past sum3) : c - 2 ≤ v ∧ v ≤ c + 2 := by
  simp only [Rec.past, at2, Law.past, Finset.mem_biUnion, sum3, Finset.mem_insert, Finset.mem_singleton] at h
  obtain ⟨w, ⟨x, rfl, h1⟩, h2⟩ := h
  omega

/-- Settings: cells 0 and 3 at tick 2; answers: cells 1 and 2 at tick 2. All pasts overlap. Only the two rim cells
-2 and 5 need be fair; every other cell may have any law. -/
theorem sum3_bell (p : ℤ → Measure Bool) [∀ v, IsProbabilityMeasure (p v)]
    (h1 : ∀ z, (p (-2)).real {z} = 1 / 2) (h2 : ∀ z, (p 5).real {z} = 1 / 2) (m : Bool × Bool) :
    |chsh (start p) ((at2 0).val sum3) ((at2 3).val sum3) ((at2 1).val sum3) ((at2 2).val sum3) id id m| ≤ 2 := by
  refine closed_bell_fresh p sum3 (at2 0) (at2 3) (at2 1) (at2 2) {-2} {5} ?_ ?_ ?_ ?_
    (fun _ => 1 / 2) (fun _ => 1 / 2) (fun x s => avg_flip p _ h1 _ (fun _ _ h => ?_) ?_ x s)
    (fun x s => avg_flip p _ h2 _ (fun _ _ h => ?_) ?_ x s) id id m
  · intro v hv h; have := at2_past 0 v hv; simp only [mem_singleton_iff] at h; omega
  · intro v hv h; have := at2_past 1 v hv; simp only [mem_singleton_iff] at h; omega
  · intro v hv h; have := at2_past 3 v hv; simp only [mem_singleton_iff] at h; omega
  · intro v hv h; have := at2_past 2 v hv; simp only [mem_singleton_iff] at h; omega
  · rw [funext fun v => h v (mem_univ v)]
  · intro s t h h' e
    rw [at2_val, at2_val] at e
    have a1 := h 0 (by decide); have a2 := h 2 (by decide)
    norm_num at e; rw [a1, a2] at e
    revert e h'; cases s (-2) <;> cases t (-2) <;> cases t 0 <;> cases t 2 <;> simp
  · rw [funext fun v => h v (mem_univ v)]
  · intro s t h h' e
    rw [at2_val, at2_val] at e
    have a1 := h 1 (by decide); have a2 := h 3 (by decide)
    norm_num at e; rw [a1, a2] at e
    revert e h'; cases s 5 <;> cases t 5 <;> cases t 1 <;> cases t 3 <;> simp

theorem sum3_overlap : ¬ Disjoint ((at2 0).past sum3) ((at2 3).past sum3) := by
  refine Finset.not_disjoint_iff.2 ⟨2, ?_, ?_⟩ <;>
  simp only [Rec.past, at2, Law.past, Finset.mem_biUnion, sum3, Finset.mem_insert, Finset.mem_singleton]
  · exact ⟨1, ⟨0, rfl, by norm_num⟩, by norm_num⟩
  · exact ⟨2, ⟨3, rfl, by norm_num⟩, by norm_num⟩
end ClosedWorld
#print axioms ClosedWorld.fresh_bell_robust
#print axioms ClosedWorld.sum3_bell
#print axioms ClosedWorld.sum3_overlap
