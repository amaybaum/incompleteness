import Mathlib
/-! DA2, part 1. Matter with depth. `W` = fine contents of ALL carriers (devices, halves, readers),
`mu` = the even law. One contact `e` shows one digit `d : D` and leaves new fine contents.
Hypothesis on ONE contact: it carries `mu` to (even digit) x `mu`.
Conclusion for EVERY plan of contacts with decisions: whatever has been shown, the fine contents
of all carriers still have the law `mu`. -/
open MeasureTheory
open scoped ENNReal
namespace DA2
set_option linter.unusedSectionVars false

inductive Plan (E D : Type*) | stop | meet (e : E) (k : D → Plan E D)

section General
variable {W E D : Type*} [MeasurableSpace W] [Fintype D] [MeasurableSpace D]
  [MeasurableSingletonClass D]

/-- the even law of one digit -/
noncomputable def even (D : Type*) [Fintype D] [MeasurableSpace D] : Measure D :=
  (Fintype.card D : ℝ≥0∞)⁻¹ • Measure.count

/-- notes shown, and all fine contents at the end -/
def run (step : E → W → D × W) : Plan E D → W → List D × W
  | .stop, u => ([], u)
  | .meet e k, u => let x := step e u; let y := run step (k x.1) x.2; (x.1 :: y.1, y.2)

/-- the same with a fresh even digit at each contact and even fine contents drawn at the end -/
noncomputable def avg (mu : Measure W) : Plan E D → (List D → W → ℝ≥0∞) → ℝ≥0∞
  | .stop, f => ∫⁻ u, f [] u ∂mu
  | .meet _ k, f => ∑ d, (Fintype.card D : ℝ≥0∞)⁻¹ * avg mu (k d) (fun l u => f (d :: l) u)

/-- **Nobody knows more than the notes.** For every plan with decisions and every question `f`
about notes and fine contents of all carriers together. -/
theorem even_given_all (mu : Measure W) [SFinite mu] (step : E → W → D × W)
    (h : ∀ e, MeasurePreserving (step e) mu ((even D).prod mu)) :
    ∀ (p : Plan E D) (f : List D → W → ℝ≥0∞), (∀ l, Measurable (f l)) →
      ∫⁻ u, f (run step p u).1 (run step p u).2 ∂mu = avg mu p f := by
  intro p
  induction p with
  | stop => intro f _; rfl
  | meet e k ih =>
    intro f hf
    have hrun : ∀ q : Plan E D, ∀ f : List D → W → ℝ≥0∞, (∀ l, Measurable (f l)) →
        Measurable fun u => f (run step q u).1 (run step q u).2 := by
      intro q
      induction q with
      | stop => intro f hf; exact hf []
      | meet e k ih2 =>
        intro f hf
        have : Measurable fun x : D × W => f (x.1 :: (run step (k x.1) x.2).1) (run step (k x.1) x.2).2 :=
          measurable_from_prod_countable_right fun d => ih2 d (fun l u => f (d :: l) u) fun l => hf _
        exact this.comp (h e).measurable
    let g : D × W → ℝ≥0∞ := fun x => f (x.1 :: (run step (k x.1) x.2).1) (run step (k x.1) x.2).2
    have hg : Measurable g :=
      measurable_from_prod_countable_right fun d => hrun (k d) (fun l u => f (d :: l) u) fun l => hf _
    have h1 : ∫⁻ u, g (step e u) ∂mu = ∫⁻ x, g x ∂((even D).prod mu) := (h e).lintegral_comp hg
    have : SFinite (even D) := by unfold even; infer_instance
    have h2 : ∫⁻ x, g x ∂((even D).prod mu) = ∑ d, (Fintype.card D : ℝ≥0∞)⁻¹ * ∫⁻ u, g (d, u) ∂mu := by
      rw [lintegral_prod _ hg.aemeasurable, even, lintegral_smul_measure, lintegral_count, tsum_fintype,
        smul_eq_mul, Finset.mul_sum]
    show ∫⁻ u, g (step e u) ∂mu = _
    rw [h1, h2]
    exact Finset.sum_congr rfl fun d _ => by
      rw [← ih d (fun l u => f (d :: l) u) (fun l => hf _)]

/-- **A start near the even law.** If the start has density `r` with respect to `mu` and `r` lies between
`1-ε` and `1+ε`, then for ever, for every plan, every chance is within the factor. No growth. -/
theorem near_even (mu : Measure W) [SFinite mu] (r : W → ℝ≥0∞) (hr : Measurable r) (c : ℝ≥0∞)
    (hc : ∀ u, r u ≤ c) (g : W → ℝ≥0∞) (hg : Measurable g) :
    ∫⁻ u, g u ∂(mu.withDensity r) ≤ c * ∫⁻ u, g u ∂mu := by
  rw [lintegral_withDensity_eq_lintegral_mul _ hr hg, ← lintegral_const_mul _ hg]
  exact lintegral_mono fun u => mul_le_mul_left (hc u) (g u)
end General

/-! The concrete contact: every carrier has an endless string of four-valued digits. The contact of
`i` and `j` uses up the upper digit of BOTH; its result depends on their sum. The used digits are shown here
completely (they may stay in the carriers as a "past" part): `D` = pairs of digits. -/
section Strings
variable {I : Type*} [Fintype I] [DecidableEq I]
instance : TopologicalSpace (ZMod 4) := ⊥
instance : DiscreteTopology (ZMod 4) := ⟨rfl⟩
instance : MeasurableSpace (ZMod 4) := ⊤
instance : BorelSpace (ZMod 4) := ⟨(borel_eq_top_of_discrete).symm⟩
abbrev Fine (I : Type*) := I → ℕ → ZMod 4
abbrev Two := ZMod 4 × ZMod 4

def meet (e : I × I) : Fine I →+ Two × Fine I where
  toFun u := ((u e.1 0, u e.2 0), fun m n => if m = e.1 ∨ m = e.2 then u m (n+1) else u m n)
  map_zero' := by ext <;> simp
  map_add' u v := by
    ext
    · simp
    · simp
    · simp; split_ifs <;> rfl

omit [Fintype I] in
lemma meet_cont (e : I × I) : Continuous (meet e) := by
  refine Continuous.prodMk (by fun_prop) ?_
  refine continuous_pi fun m => continuous_pi fun n => ?_
  by_cases h : m = e.1 ∨ m = e.2
  · simp only [h, if_true]; fun_prop
  · simp only [h, if_false]; fun_prop

omit [Fintype I] in
lemma meet_surj (e : I × I) (h : e.1 ≠ e.2) : Function.Surjective (meet e) := by
  rintro ⟨⟨a, b⟩, v⟩
  refine ⟨fun m n => if m = e.1 then (match n with | 0 => a | n+1 => v m n) else
    if m = e.2 then (match n with | 0 => b | n+1 => v m n) else v m n, ?_⟩
  ext
  · simp [meet]
  · simp [meet, h.symm]
  · rename_i m n
    by_cases h1 : m = e.1
    · simp [meet, h1]
    · by_cases h2 : m = e.2 <;> simp [meet, h1, h2]

omit [Fintype I] in
/-- nothing is lost: used digits and what is left fix the fine contents before the contact -/
lemma meet_inj (e : I × I) : Function.Injective (meet e) := by
  intro u v he
  have h1 : u e.1 0 = v e.1 0 := congrArg (fun x => x.1.1) he
  have h2 : u e.2 0 = v e.2 0 := congrArg (fun x => x.1.2) he
  have h3 : ∀ m n, (if m = e.1 ∨ m = e.2 then u m (n+1) else u m n) =
      if m = e.1 ∨ m = e.2 then v m (n+1) else v m n :=
    fun m n => congrFun (congrFun (congrArg Prod.snd he) m) n
  funext m n
  by_cases hm : m = e.1 ∨ m = e.2
  · cases n with
    | zero => rcases hm with rfl | rfl <;> assumption
    | succ n => simpa [hm] using h3 m n
  · simpa [hm] using h3 m n

noncomputable def mu (I : Type*) [Fintype I] : Measure (Fine I) := Measure.addHaarMeasure ⊤
instance : IsProbabilityMeasure (mu I) :=
  ⟨by unfold mu; simpa using Measure.addHaarMeasure_self (K₀ := (⊤ : TopologicalSpace.PositiveCompacts (Fine I)))⟩
instance : (mu I).IsAddHaarMeasure := by unfold mu; infer_instance

lemma even_add : (even Two).IsAddHaarMeasure := by
  have : (Measure.count : Measure Two).IsAddHaarMeasure :=
    { lt_top_of_isCompact := fun K _ => Measure.count_apply_lt_top.2 K.toFinite
      map_add_left_eq_self := fun g => by
        ext s hs
        rw [Measure.map_apply (measurable_const_add g) hs, Measure.count_apply_finite _ (Set.toFinite _),
          Measure.count_apply_finite _ s.toFinite]
        congr 1
        rw [← Set.ncard_eq_toFinset_card, ← Set.ncard_eq_toFinset_card]
        exact Set.ncard_preimage_of_injective_subset_range (add_right_injective g)
          fun x _ => ⟨-g + x, by simp⟩
      open_pos := fun U _ ⟨x, hx⟩ h0 => by
        have := Measure.count_eq_zero_iff.1 h0
        simp [this] at hx }
  unfold even
  exact Measure.IsAddHaarMeasure.smul _ (by simp) (by simp)

instance : IsProbabilityMeasure (even Two) := ⟨by
  simp [even, Measure.count_univ, ZMod.card]
  exact ENNReal.inv_mul_cancel (by norm_num) (by norm_num)⟩

theorem meet_even (e : I × I) (h : e.1 ≠ e.2) :
    MeasurePreserving (meet e) (mu I) ((even Two).prod (mu I)) := by
  have := even_add
  exact AddMonoidHom.measurePreserving (meet_cont e) (meet_surj e h) (by simp)

/-- **All plans for the concrete law.** Even if all used digits are shown, all unused digits of all carriers
stay even and independent, whoever met whom by whatever decisions. -/
theorem strings_even (p : Plan {e : I × I // e.1 ≠ e.2} Two)
    (f : List Two → Fine I → ℝ≥0∞) (hf : ∀ l, Measurable (f l)) :
    ∫⁻ u, f (run (fun e => meet e.1) p u).1 (run (fun e => meet e.1) p u).2 ∂(mu I) = avg (mu I) p f :=
  even_given_all _ _ (fun e => meet_even e.1 e.2) p f hf
end Strings

/-- **Blanking.** If one local act is one-to-one and brings two different known records to the same visible value,
then its hidden parts afterwards never agree: the hidden part tells the old record to whoever keeps a note. -/
theorem blank_is_known {R U : Type*} (blank : R × U → U) (h : Function.Injective blank) {r r' : R} (hr : r ≠ r') :
    Disjoint (Set.range fun u => blank (r, u)) (Set.range fun u => blank (r', u)) := by
  rw [Set.disjoint_left]
  rintro _ ⟨u, rfl⟩ ⟨u', e⟩
  exact hr (congrArg Prod.fst (h e)).symm
end DA2
#print axioms DA2.even_given_all
#print axioms DA2.strings_even
#print axioms DA2.meet_inj
#print axioms DA2.near_even
#print axioms DA2.blank_is_known
