import SpreadsForever

/-!
# Independent starts lose every deviation from the even count (basic rule, `d ≥ 2`)

`Z` is a finite abelian group (e.g. `ZMod q`), `x t n ω` a random solution of the basic rule on `ℤ^d`. The
pairs `(x (-1) n, x 0 n)` of different cells are independent, their laws may differ from cell to cell, and
there is one `η > 0` such that every non-trivial character of every pair has a mean of size at most `1 - η`.

* `mean_to_zero` : the mean of every non-trivial finite character of the slices `T`, `T - 1` tends to zero
  as `T → ±∞`, along all ticks.
* `window_to_even` : for every finite window `B`, the probability of each content of the two slices on `B`
  tends to `|Z|^(-2|B|)`, its value in the even count.

What is NOT stated: no rate; nothing for `d = 1`; nothing for correlated starts.
-/

open Finset MeasureTheory ProbabilityTheory Filter Topology

namespace SpreadsForever
open BasicRuleForgets

section
variable {d : ℕ} {R : Type*} [AddCommGroup R]

lemma run_of {v : ℤ → (Fin d → ℤ) → R}
    (hv : ∀ t x, v (t + 1) x =
      ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) - v (t - 1) x) : Run hop v :=
  fun t x => by
    rw [hv, Fintype.sum_prod_type]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]

lemma of_run {v : ℤ → (Fin d → ℤ) → R} (hv : Run hop v) (t : ℤ) (x : Fin d → ℤ) : v (t + 1) x =
      ∑ i, (v t (x + Pi.single i 1) + v t (x - Pi.single i 1)) - v (t - 1) x := by
  rw [hv, Fintype.sum_prod_type]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fintype.sum_bool]; simp [hop, sub_eq_add_neg]

lemma fin_all {v : ℤ → (Fin d → ℤ) → R} (hv : Run hop v) (f0 : {x | v 0 x ≠ 0}.Finite)
    (f1 : {x | v (-1) x ≠ 0}.Finite) (t : ℤ) : {x | v t x ≠ 0}.Finite := by
  rcases le_total 0 t with ht | ht
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le ht
    have := (fin_fwd hv (t := 0) f0 (by simpa using f1) n).1
    rwa [zero_add] at this
  · obtain ⟨n, rfl⟩ : ∃ n : ℕ, t = -n := ⟨(-t).toNat, by omega⟩
    have := (fin_fwd (hv.rev 0) (t := 0) (by simpa using f1) (by simpa using f0) n).2
    rwa [show (0 : ℤ) - 1 - (0 + n - 1) = -n by ring] at this

/-- Every pair of slices is the start of a solution. -/
lemma exists_orbit (a b : (Fin d → ℤ) → R) : ∃ w : ℤ → (Fin d → ℤ) → R,
    Run hop w ∧ w 0 = a ∧ w (-1) = b := by
  have prev : ∀ t : ℤ, (FZ t (b, a)).1 = (FZ (t - 1) (b, a)).2 := fun t => by
    have h := FZ_add 1 (t - 1) (b, a)
    rw [add_sub_cancel, FZ_one] at h
    rw [h]; rfl
  refine ⟨fun t => (FZ t (b, a)).2, run_of fun t x => ?_, ?_, ?_⟩
  · have h := FZ_add 1 t (b, a)
    rw [FZ_one, add_comm] at h
    show (FZ (t + 1) (b, a)).2 x = _
    rw [h, ← prev]; rfl
  · show (FZ 0 (b, a)).2 = a
    rw [FZ_zero]
  · show (FZ (-1) (b, a)).2 = b
    rw [show (-1 : ℤ) = 0 - 1 by norm_num, ← prev, FZ_zero]

end

section
variable {d : ℕ} {Z : Type*} [AddCommGroup Z]

lemma ac_sum {ι : Type*} (ψ : AddChar Z ℂ) (s : Finset ι) (f : ι → Z) :
    ψ (∑ i ∈ s, f i) = ∏ i ∈ s, ψ (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.prod_insert ha, AddChar.map_add_eq_mul, ih]

lemma ac_fin {w : (Fin d → ℤ) → AddChar Z ℂ} (h : {n | w n ≠ 0}.Finite) (y : (Fin d → ℤ) → Z) :
    Function.HasFiniteMulSupport fun n => w n (y n) :=
  h.subset fun n hn h0 => hn (by show w n (y n) = 1; rw [h0]; rfl)

lemma ac_inv (ψ : AddChar Z ℂ) (z : Z) : ψ z * ψ (-z) = 1 := by
  rw [← AddChar.map_add_eq_mul, add_neg_cancel, AddChar.map_zero_eq_one]

/-- The step operator is symmetric for the pairing of characters with values. -/
lemma symm_step {w : (Fin d → ℤ) → AddChar Z ℂ} (h : {n | w n ≠ 0}.Finite) (y : (Fin d → ℤ) → Z) :
    ∏ᶠ n, ((∏ l, w (n + hop l) (y n)) * ∏ l, w n (-y (n + hop l))) = 1 := by
  have h1 : ∀ l : Fin d × Bool, {n | w (n + hop l) ≠ 0}.Finite := fun l =>
    h.preimage (add_left_injective (hop l)).injOn
  have f1 : ∀ l : Fin d × Bool, Function.HasFiniteMulSupport fun n => w (n + hop l) (y n) :=
    fun l => ac_fin (h1 l) y
  have f2 : ∀ l : Fin d × Bool, Function.HasFiniteMulSupport fun n => w n (-y (n + hop l)) :=
    fun l => ac_fin h _
  have F : ∀ g : Fin d × Bool → (Fin d → ℤ) → ℂ, (∀ l, Function.HasFiniteMulSupport (g l)) →
      Function.HasFiniteMulSupport fun n => ∏ l, g l n := fun g hg => by
    refine (Set.finite_iUnion hg).subset fun n hn => ?_
    by_contra hcon
    rw [Set.mem_iUnion] at hcon
    push Not at hcon
    exact hn (Finset.prod_eq_one fun l _ => by simpa using hcon l)
  rw [finprod_mul_distrib (F _ f1) (F _ f2), finprod_prod_comm _ _ fun l _ => f1 l,
    finprod_prod_comm _ _ fun l _ => f2 l]
  have e1 : ∀ l : Fin d × Bool, ∏ᶠ n, w (n + hop l) (y n) = ∏ᶠ n, w n (y (n + hop (l.1, !l.2))) :=
    fun l => by
      refine Eq.trans ?_ (finprod_comp_equiv (Equiv.addRight (hop l))
        (f := fun n => w n (y (n + hop (l.1, !l.2)))))
      refine finprod_congr fun n => ?_
      have : n + hop l + hop (l.1, !l.2) = n := by
        obtain ⟨i, b⟩ := l
        cases b <;> simp [hop, add_assoc]
      show _ = w (n + hop l) (y (n + hop l + hop (l.1, !l.2)))
      rw [this]
  have e2 : ∏ l : Fin d × Bool, ∏ᶠ n, w (n + hop l) (y n) = ∏ l, ∏ᶠ n, w n (y (n + hop l)) := by
    rw [Finset.prod_congr rfl fun l _ => e1 l]
    exact Equiv.prod_comp ((Equiv.refl (Fin d)).prodCongr Equiv.boolNot)
      fun l => ∏ᶠ n, w n (y (n + hop l))
  rw [e2, ← Finset.prod_mul_distrib]
  refine Finset.prod_eq_one fun l _ => ?_
  rw [← finprod_mul_distrib (ac_fin h _) (f2 l)]
  rw [finprod_congr fun n => ac_inv (w n) (y (n + hop l)), finprod_one]

/-- The conserved pairing of a solution `w` in characters with a solution `y` in values. -/
noncomputable def pairing (w : ℤ → (Fin d → ℤ) → AddChar Z ℂ) (y : ℤ → (Fin d → ℤ) → Z) (s : ℤ) : ℂ :=
  ∏ᶠ n, w s n (y (s - 1) n) * w (s - 1) n (-y s n)

lemma pairing_const {w : ℤ → (Fin d → ℤ) → AddChar Z ℂ} {y : ℤ → (Fin d → ℤ) → Z} (hw : Run hop w)
    (hy : Run hop y) (fw : ∀ t, {n | w t n ≠ 0}.Finite) (s : ℤ) : pairing w y s = pairing w y 0 := by
  have h : ∀ s, pairing w y (s + 1) = pairing w y s := fun s => by
    have e : ∀ n, w (s + 1) n (y (s + 1 - 1) n) * w (s + 1 - 1) n (-y (s + 1) n) =
        (w s n (y (s - 1) n) * w (s - 1) n (-y s n)) *
          ((∏ l, w s (n + hop l) (y s n)) * ∏ l, w s n (-y s (n + hop l))) := fun n => by
      have e1 : (∑ l, w s (n + hop l) - w (s - 1) n) (y s n) =
          (∏ l, w s (n + hop l) (y s n)) * w (s - 1) n (-y s n) := by
        rw [sub_eq_add_neg (∑ l, w s (n + hop l)), AddChar.add_apply, AddChar.neg_apply,
          AddChar.sum_apply]
      have e2 : w s n (-(∑ l, y s (n + hop l) - y (s - 1) n)) =
          w s n (y (s - 1) n) * ∏ l, w s n (-y s (n + hop l)) := by
        rw [neg_sub, sub_eq_add_neg (y (s - 1) n), ← Finset.sum_neg_distrib,
          AddChar.map_add_eq_mul, ac_sum]
      rw [add_sub_cancel_right, hw s n, hy s n, e1, e2]
      ring
    unfold pairing
    have f1 := ac_fin (fw s) (y (s - 1))
    have f2 := ac_fin (fw (s - 1)) fun n => -y s n
    rw [finprod_congr e, finprod_mul_distrib, symm_step (fw s), mul_one]
    · exact (f1.union f2).subset (Function.mulSupport_mul _ _)
    · refine ((fw s).union (Set.finite_iUnion fun l : Fin d × Bool =>
        (fw s).preimage (add_left_injective (hop l)).injOn)).subset fun n hn => ?_
      by_contra hcon
      simp only [Set.mem_union, Set.mem_iUnion, not_or, not_exists, Set.mem_preimage,
        Set.mem_ofPred_eq, not_not] at hcon
      refine hn ?_
      show (∏ l, w s (n + hop l) (y s n)) * ∏ l, w s n (-y s (n + hop l)) = 1
      simp [hcon.1, hcon.2]
  induction s using Int.induction_on with
  | zero => rfl
  | succ i hi => rw [h, hi]
  | pred i hi => rw [← h, sub_add_cancel, hi]

variable [Fintype Z] [MeasurableSpace Z] [MeasurableSingletonClass Z] {Ω : Type*} [MeasurableSpace Ω]

/-- **Every non-trivial finite character loses its mean.** Setting: `d ≥ 2`, `Z` a finite abelian group,
`x` a random solution of the basic rule; the pairs `(x (-1) n, x 0 n)` are independent; for one `η > 0` and
all cells `n` every non-trivial character of the pair has a mean of size at most `1 - η`.
Statement: let `φ`, `ψ` be finitely supported families of characters of `Z`, not all trivial. Then the mean
of `∏ₙ φₙ(x T n) ψₙ(x (T-1) n)` tends to `0` as `T → +∞` and as `T → -∞`. -/
theorem mean_to_zero (hd : 2 ≤ d) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (x : ℤ → (Fin d → ℤ) → Ω → Z)
    (hx : ∀ t n ω, x (t + 1) n ω =
      ∑ i, (x t (n + Pi.single i 1) ω + x t (n - Pi.single i 1) ω) - x (t - 1) n ω)
    (mx : ∀ t n, Measurable (x t n)) (hind : iIndepFun (fun n ω => (x (-1) n ω, x 0 n ω)) μ)
    {η : ℝ} (h0 : 0 < η) (hη : ∀ n (φ ψ : AddChar Z ℂ), (φ ≠ 0 ∨ ψ ≠ 0) →
      ‖∫ ω, φ (x 0 n ω) * ψ (x (-1) n ω) ∂μ‖ ≤ 1 - η)
    (φ ψ : (Fin d → ℤ) → AddChar Z ℂ) (fφ : {n | φ n ≠ 0}.Finite) (fψ : {n | ψ n ≠ 0}.Finite)
    (hne : ∃ n, φ n ≠ 0 ∨ ψ n ≠ 0) :
    Tendsto (fun T : ℤ => ∫ ω, ∏ᶠ n, φ n (x T n ω) * ψ n (x (T - 1) n ω) ∂μ) cofinite (𝓝 0) := by
  classical
  obtain ⟨w, hw, w0, w1⟩ := exists_orbit ψ fun n => -φ n
  have f0 : {n | w 0 n ≠ 0}.Finite := by rw [w0]; exact fψ
  have f1 : {n | w (-1) n ≠ 0}.Finite := by
    rw [w1]; exact fφ.subset fun n hn h => hn (by show -φ n = 0; rw [h, neg_zero])
  have fw := fin_all hw f0 f1
  have hη1 : 0 ≤ 1 - η := by
    obtain ⟨n, hn⟩ := hne
    exact (norm_nonneg _).trans (hη n _ _ hn)
  let S : ℤ → Set (Fin d → ℤ) := fun t => {n | w t n ≠ 0 ∨ w (t - 1) n ≠ 0}
  have hS : ∀ t, (S t).Finite := fun t => (fw t).union (fw (t - 1))
  -- the mean at tick `T` is a product of means at tick 0
  have main : ∀ T : ℤ, ‖∫ ω, ∏ᶠ n, φ n (x T n ω) * ψ n (x (T - 1) n ω) ∂μ‖ ≤
      (1 - η) ^ (S (-T)).ncard := fun T => by
    let g : (Fin d → ℤ) → Z × Z → ℂ := fun n p => (-w (-T - 1) n) p.2 * w (-T) n p.1
    have e : ∀ ω, ∏ᶠ n, φ n (x T n ω) * ψ n (x (T - 1) n ω) =
        ∏ i : (hS (-T)).toFinset, g i (x (-1) i ω, x 0 i ω) := fun ω => by
      have hshift : Run hop fun t => w (t - T) := fun t n => by
        have := hw (t - T) n
        show w (t + 1 - T) n = ∑ l, w (t - T) (n + hop l) - w (t - 1 - T) n
        rw [show t + 1 - T = t - T + 1 by ring, show t - 1 - T = t - T - 1 by ring]
        exact this
      have hy : Run hop fun t n => x t n ω := run_of fun t n => hx t n ω
      have h := pairing_const hshift hy (fun t => fw (t - T)) T
      unfold pairing at h
      simp only [sub_self, zero_sub] at h
      rw [w0, show T - 1 - T = -1 by ring, w1] at h
      rw [Finset.prod_coe_sort (hS (-T)).toFinset fun n => g n (x (-1) n ω, x 0 n ω),
        ← finprod_eq_prod_of_mulSupport_subset]
      · refine Eq.trans (finprod_congr fun n => ?_) (h.trans (finprod_congr fun n => ?_))
        · rw [AddChar.neg_apply, neg_neg, mul_comm]
        · show _ = (-w (-T - 1) n) (x 0 n ω) * w (-T) n (x (-1) n ω)
          rw [AddChar.neg_apply, mul_comm, show -1 - T = -T - 1 by ring]
      · intro n hn
        rw [Set.Finite.coe_toFinset]
        by_contra hcon
        have h1 : w (-T) n = 0 ∧ w (-T - 1) n = 0 := by
          constructor <;> · by_contra h2; exact hcon (by first | exact Or.inl h2 | exact Or.inr h2)
        refine hn ?_
        show (-w (-T - 1) n) (x 0 n ω) * w (-T) n (x (-1) n ω) = 1
        rw [h1.1, h1.2]; simp
    rw [integral_congr_ae (Eventually.of_forall e)]
    have hp := (hind.precomp (g := fun i : (hS (-T)).toFinset => (i : Fin d → ℤ))
      Subtype.val_injective).integral_fun_prod_comp (f := fun i : (hS (-T)).toFinset => g i)
      (fun i => ((mx (-1) i).prodMk (mx 0 i)).aemeasurable)
      (fun i => (measurable_of_finite _).aestronglyMeasurable)
    rw [hp, norm_prod]
    refine (Finset.prod_le_prod (fun _ _ => norm_nonneg _) (g := fun _ => 1 - η) fun i _ => ?_).trans ?_
    · have hi : w (-T) i ≠ 0 ∨ w (-T - 1) i ≠ 0 := (hS (-T)).mem_toFinset.1 i.2
      exact hη i _ _ (hi.symm.imp_left neg_ne_zero.2)
    · rw [Finset.prod_const, Finset.card_univ, Fintype.card_coe, ← Set.ncard_eq_toFinset_card _ (hS (-T))]
  have hq : ∀ χ : AddChar Z ℂ, Fintype.card Z • χ = 0 := fun χ => by
    ext z
    rw [AddChar.nsmul_apply, ← AddChar.map_nsmul_eq_pow, card_nsmul_eq_zero,
      AddChar.map_zero_eq_one, AddChar.zero_apply]
  have hcount : Tendsto (fun T : ℤ => (S (-T)).ncard) cofinite atTop := by
    refine tendsto_atTop.2 fun K => ?_
    rw [eventually_cofinite]
    have hs := spreads hd Fintype.card_pos hq w (of_run hw) f0 f1 (by
      obtain ⟨n, hn | hn⟩ := hne
      · exact ⟨-1, n, by rw [w1]; exact neg_ne_zero.2 hn⟩
      · exact ⟨0, n, by rw [w0]; exact hn⟩) K
    refine (hs.preimage (f := fun T : ℤ => -T) neg_injective.injOn).subset fun T hT => ?_
    exact (not_le.1 hT).le
  rw [tendsto_zero_iff_norm_tendsto_zero]
  exact squeeze_zero (fun _ => norm_nonneg _) main
    ((tendsto_pow_atTop_nhds_zero_of_lt_one hη1 (by linarith)).comp hcount)

/-- **Every finite window approaches the even count.** Setting as in `mean_to_zero`. For every finite set
`B` of cells and every content `g` of the two slices on `B`, the probability that the slices `T-1`, `T` show
`g` on `B` tends to `1 / |Z|^(2|B|)`, as `T → +∞` and as `T → -∞`, along all ticks. -/
theorem window_to_even (hd : 2 ≤ d) (μ : Measure Ω) [IsProbabilityMeasure μ]
    (x : ℤ → (Fin d → ℤ) → Ω → Z)
    (hx : ∀ t n ω, x (t + 1) n ω =
      ∑ i, (x t (n + Pi.single i 1) ω + x t (n - Pi.single i 1) ω) - x (t - 1) n ω)
    (mx : ∀ t n, Measurable (x t n)) (hind : iIndepFun (fun n ω => (x (-1) n ω, x 0 n ω)) μ)
    {η : ℝ} (h0 : 0 < η) (hη : ∀ n (φ ψ : AddChar Z ℂ), (φ ≠ 0 ∨ ψ ≠ 0) →
      ‖∫ ω, φ (x 0 n ω) * ψ (x (-1) n ω) ∂μ‖ ≤ 1 - η)
    (B : Finset (Fin d → ℤ)) (g : B → Z × Z) :
    Tendsto (fun T : ℤ => μ.real {ω | ∀ n : B, (x (T - 1) n ω, x T n ω) = g n}) cofinite
      (𝓝 (1 / (Fintype.card Z : ℝ) ^ (2 * #B))) := by
  classical
  let G := B → Z × Z
  let st : ℤ → Ω → G := fun T ω n => (x (T - 1) n ω, x T n ω)
  have mst : ∀ T, Measurable (st T) := fun T =>
    measurable_pi_lambda _ fun n => (mx (T - 1) n).prodMk (mx T n)
  have mθ : ∀ (θ : AddChar G ℂ) T, Integrable (fun ω => θ (st T ω)) μ := fun θ T =>
    Integrable.of_bound ((measurable_of_finite θ).comp (mst T)).aestronglyMeasurable 1
      (Eventually.of_forall fun ω => (θ.norm_apply _).le)
  have hθ : ∀ θ : AddChar G ℂ, θ ≠ 0 →
      Tendsto (fun T => ∫ ω, θ (st T ω) ∂μ) cofinite (𝓝 0) := fun θ hne => by
    let φ : (Fin d → ℤ) → AddChar Z ℂ := fun n => if h : n ∈ B then
      θ.compAddMonoidHom ((AddMonoidHom.single (fun _ : B => Z × Z) ⟨n, h⟩).comp
        (AddMonoidHom.inr Z Z)) else 0
    let ψ : (Fin d → ℤ) → AddChar Z ℂ := fun n => if h : n ∈ B then
      θ.compAddMonoidHom ((AddMonoidHom.single (fun _ : B => Z × Z) ⟨n, h⟩).comp
        (AddMonoidHom.inl Z Z)) else 0
    have hφ : ∀ (n : B) z, φ n z = θ (Pi.single n (0, z)) := fun n z => by
      show (dite _ _ _ : AddChar Z ℂ) z = _
      rw [dif_pos n.2]; rfl
    have hψ : ∀ (n : B) z, ψ n z = θ (Pi.single n (z, 0)) := fun n z => by
      show (dite _ _ _ : AddChar Z ℂ) z = _
      rw [dif_pos n.2]; rfl
    have oφ : ∀ n, n ∉ B → φ n = 0 := fun n hn => dif_neg hn
    have oψ : ∀ n, n ∉ B → ψ n = 0 := fun n hn => dif_neg hn
    have key : ∀ s : G, θ s = ∏ n : B, φ n (s n).2 * ψ n (s n).1 := fun s => by
      conv_lhs => rw [← Finset.univ_sum_single s]
      rw [ac_sum]
      refine Finset.prod_congr rfl fun n _ => ?_
      rw [hφ, hψ, ← AddChar.map_add_eq_mul, ← Pi.single_add]
      congr 2; ext <;> simp
    have h := mean_to_zero hd μ x hx mx hind h0 hη φ ψ
      (B.finite_toSet.subset fun n hn => by by_contra hc; exact hn (oφ n hc))
      (B.finite_toSet.subset fun n hn => by by_contra hc; exact hn (oψ n hc)) (by
        by_contra hcon
        push Not at hcon
        refine hne (DFunLike.ext _ _ fun s => ?_)
        rw [key s, AddChar.zero_apply]
        refine Finset.prod_eq_one fun n _ => ?_
        rw [(hcon n).1, (hcon n).2]; simp)
    refine h.congr fun T => integral_congr_ae (Eventually.of_forall fun ω => ?_)
    show ∏ᶠ n, φ n (x T n ω) * ψ n (x (T - 1) n ω) = θ (st T ω)
    rw [key, finprod_eq_prod_of_mulSupport_subset (s := B),
      ← Finset.prod_coe_sort B fun n => φ n (x T n ω) * ψ n (x (T - 1) n ω)]
    intro n hn
    by_contra hc
    refine hn ?_
    show φ n (x T n ω) * ψ n (x (T - 1) n ω) = 1
    rw [oφ n hc, oψ n hc]; simp
  have hc0 : (Fintype.card G : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hP : ∀ T : ℤ, (μ.real {ω | ∀ n : B, (x (T - 1) n ω, x T n ω) = g n} : ℂ) =
      (Fintype.card G : ℂ)⁻¹ * ∑ θ : AddChar G ℂ, θ (-g) * ∫ ω, θ (st T ω) ∂μ := fun T => by
    have hset : {ω | ∀ n : B, (x (T - 1) n ω, x T n ω) = g n} = st T ⁻¹' {g} := by
      ext ω
      show (∀ n : B, st T ω n = g n) ↔ st T ω = g
      exact funext_iff.symm
    have hm : MeasurableSet (st T ⁻¹' {g}) := mst T (Set.toFinite _).measurableSet
    have h1 : ∀ ω, ∑ θ : AddChar G ℂ, θ (-g) * θ (st T ω) =
        (st T ⁻¹' {g}).indicator (fun _ => (Fintype.card G : ℂ)) ω := fun ω => by
      rw [Finset.sum_congr rfl fun θ _ => (AddChar.map_add_eq_mul θ (-g) (st T ω)).symm,
        AddChar.sum_apply_eq_ite]
      by_cases h : st T ω = g
      · rw [if_pos (by rw [h, neg_add_cancel]), Set.indicator_of_mem (by exact h)]
      · rw [if_neg (fun h' => h (neg_add_eq_zero.1 h').symm), Set.indicator_of_notMem (by exact h)]
    have h2 : ∑ θ : AddChar G ℂ, θ (-g) * ∫ ω, θ (st T ω) ∂μ =
        μ.real (st T ⁻¹' {g}) • (Fintype.card G : ℂ) := by
      rw [← integral_indicator_const _ hm, ← integral_congr_ae (Eventually.of_forall h1),
        integral_finsetSum _ fun θ _ => (mθ θ T).const_mul _]
      exact Finset.sum_congr rfl fun θ _ => (integral_const_mul _ _).symm
    rw [h2, hset, Complex.real_smul]
    field_simp
  have hlim : ∀ s : Finset (AddChar G ℂ), Tendsto (fun T : ℤ => ∑ θ ∈ s, θ (-g) * ∫ ω, θ (st T ω) ∂μ)
      cofinite (𝓝 (∑ θ ∈ s, if θ = 0 then 1 else 0)) := fun s => by
    induction s using Finset.induction_on with
    | empty => simp
    | insert θ s hs ih =>
      simp only [Finset.sum_insert hs]
      refine Tendsto.add ?_ ih
      by_cases h : θ = 0
      · subst h; simp
      · rw [if_neg h]; simpa using (hθ θ h).const_mul (θ (-g))
  have h3 := (hlim Finset.univ).const_mul (Fintype.card G : ℂ)⁻¹
  rw [Finset.sum_ite_eq' , if_pos (Finset.mem_univ _), mul_one] at h3
  have h4 := (Complex.continuous_re.tendsto _).comp (h3.congr fun T => (hP T).symm)
  have hcard : ((Fintype.card G : ℂ)⁻¹).re = 1 / (Fintype.card Z : ℝ) ^ (2 * #B) := by
    have : Fintype.card G = Fintype.card Z ^ (2 * #B) := by
      rw [Fintype.card_fun, Fintype.card_prod, Fintype.card_coe, pow_mul, sq]
    rw [this, one_div, ← Complex.ofReal_natCast, ← Complex.ofReal_inv, Complex.ofReal_re]
    push_cast; rfl
  rw [hcard] at h4
  exact h4.congr fun T => Complex.ofReal_re _

end

end SpreadsForever

#print axioms SpreadsForever.mean_to_zero
#print axioms SpreadsForever.window_to_even
