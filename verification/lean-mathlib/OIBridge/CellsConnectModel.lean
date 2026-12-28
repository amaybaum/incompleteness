import OIBridge.CellsConnect
import OIBridge.CellsOneModel

/-! # Control: quantum bits satisfy every hypothesis of `FiveRecord` -/
set_option linter.unusedSimpArgs false
namespace OIBridge.Cells.Qu
open Matrix Complex World
open scoped ComplexOrder Kronecker

/-- every linear map with values between `0` and `1` on the states of a bit is a reading -/
theorem read_ex (φ : H (Fin 2) →ₗ[ℝ] ℝ) (h0 : ∀ x ∈ D (Fin 2), 0 ≤ φ x) (h1 : ∀ x ∈ D (Fin 2), φ x ≤ 1) :
    ∃ r : Rd (Fin 2), ∀ x, pair r.m x = φ x := by
  let P : H (Fin 2) →ₗ[ℝ] Module.Dual ℝ (H (Fin 2)) :=
    { toFun := fun E => pair (E : C2)
      map_add' := fun x y => LinearMap.ext fun z => by
        change (((x : C2) + (y : C2)) * (z : C2)).trace.re = _ + _
        rw [add_mul, trace_add, Complex.add_re]; rfl
      map_smul' := fun c x => LinearMap.ext fun z => by
        change ((c • (x : C2)) * (z : C2)).trace.re = c • (((x : C2) * (z : C2)).trace.re)
        rw [Matrix.smul_mul, trace_smul, Complex.smul_re] }
  have inj : Function.Injective P := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro x hx
    have h : pair (x : C2) x = 0 := LinearMap.congr_fun hx x
    have h2 := real_trace x x
    rw [h] at h2
    refine Subtype.ext ((Matrix.trace_conjTranspose_mul_self_eq_zero_iff (A := (x : C2))).1 ?_)
    rw [herm]; simpa using h2
  obtain ⟨E, hE⟩ := (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
    (Subspace.dual_finrank_eq (K := ℝ) (V := H (Fin 2))).symm).1 inj φ
  have hE : ∀ x, pair (E : C2) x = φ x := fun x => LinearMap.congr_fun hE x
  have psd : ∀ F : H (Fin 2), (∀ x ∈ D (Fin 2), 0 ≤ pair (F : C2) x) → (F : C2).PosSemidef := by
    intro F hF
    refine .of_dotProduct_mulVec_nonneg (herm F) fun v => ?_
    have hv := Matrix.posSemidef_vecMulVec_self_star v
    let y : H (Fin 2) := ⟨vecMulVec v (star v), hv.1⟩
    obtain ⟨p, hp, z, hz, e⟩ := scale (y := y) hv
    have t : star v ⬝ᵥ ((F : C2) *ᵥ v) = ((F : C2) * (y : C2)).trace := by
      change _ = ((F : C2) * vecMulVec v (star v)).trace
      rw [mul_vecMulVec, trace_vecMulVec, dotProduct_comm]
    rw [t, real_trace, e, map_smul, Complex.zero_le_real]
    exact mul_nonneg hp (hF z hz)
  have e1 : ∀ x ∈ D (Fin 2), pair ((oneH - E : H (Fin 2)) : C2) x = 1 - φ x := fun x hx => by
    have : pair ((oneH - E : H (Fin 2)) : C2) x = pair (1 : C2) x - pair (E : C2) x := pair_sub _ _ x
    rw [this, hE, pair_one]
    have : tr x = 1 := by change (x : C2).trace.re = 1; rw [hx.2]; rfl
    rw [this]
  exact ⟨⟨E, psd E fun x hx => by rw [hE]; exact h0 x hx,
    psd (oneH - E) fun x hx => by rw [e1 x hx]; linarith [h1 x hx]⟩, hE⟩

theorem cvc_coh {a v : C2} (h : Pj a) (hs : aᴴ = a) (hv : vᴴ * v = 1) : Coherent labels (cvc h hs hv) where
  move s t τ z := by
    have e : rl (s := .node .two s) (t := .node .two t) (Equiv.sumCongr (Equiv.refl _) τ) =
        Equiv.prodCongr (Equiv.refl (Fin 2 × Fin 2)) (rl τ) := by rw [rl_node, rl_refl]; rfl
    change cvE h hs hv (ren (rl (s := .node .two s) (t := .node .two t) (Equiv.sumCongr (Equiv.refl _) τ)) z) =
      ren (rl (s := .node .two s) (t := .node .two t) (Equiv.sumCongr (Equiv.refl _) τ)) (cvE h hs hv z)
    rw [e]; exact ren_cj (rl τ) (CV a v) (CV_ext h hs hv) (CV_ext h hs hv) z
  part s t r hr z := part_of_notes qw_notes labels _ s t r hr z

theorem turn_pl (t : ℝ) : turn t * pl = pl := by
  have h2 : (1 - pl) * pl = 0 := by rw [sub_mul, one_mul, pl_pj.1, sub_self]
  rw [turn, add_mul, Matrix.smul_mul, h2, smul_zero, add_zero, pl_pj.1]

theorem CV_pl (a x : C2) (hs : aᴴ = a) (t : ℝ) : CV a (turn t) * (x ⊗ₖ pl) * (CV a (turn t))ᴴ = x ⊗ₖ pl := by
  have h3 : pl * (turn t)ᴴ = pl := by
    have := congrArg conjTranspose (turn_pl t)
    rwa [conjTranspose_mul, pl_star] at this
  rw [CV_star hs, CV, CV]
  simp only [add_mul, mul_add, ← mul_kronecker_mul, one_mul, mul_one, turn_pl, h3]
  simp only [← add_kronecker]
  congr 1; noncomm_ring

/-- **Quantum bits satisfy every hypothesis of `FiveRecord`.** -/
noncomputable def fiveRecord : FiveRecord QW labels :=
  let hp := (sharp_iff _).1 k0_sharp
  { small := by
      obtain ⟨H, g, -, hg, ⟨γ⟩⟩ := oneQuestion.toOneRecord.ground_of_one
      exact (three_of_gradual H oneQuestion.toOneRecord.a_sharp g hg γ).le
    e := exact.e (st k0 k0_star : H (Fin 2))
    a := (st k0 k0_star : H (Fin 2))
    a' := exact.opp (st k0 k0_star : H (Fin 2))
    a_mem := k0_sharp.1
    a'_mem := (exact.opp_sharp k0_sharp).1
    yes := exact.yes k0_sharp
    no := exact.no k0_sharp
    yes_only := exact.yes_only k0_sharp
    no_only := exact.no_only k0_sharp
    not_segment := exact.not_segment
    unlinked := unlinked
    follow := fun M f => read_ex (QW.val f ∘ₗ (M.L0 : QW.V ≃ₗ[ℝ] QW.V).toLinearMap)
      (fun x hx => QW.val_nonneg f ((M.mem0 x).2 hx)) (fun x hx => World.val_le_one f ((M.mem0 x).2 hx))
    G := (rec k0_sharp).toContact
    coh := ctc_coh ((sharp_iff _).1 k0_sharp) (herm _)
    r := (rec k0_sharp).r
    r_sharp := (rec k0_sharp).r_sharp
    f := (rec k0_sharp).f
    rec_yes := (rec k0_sharp).rec_yes
    rec_no := (rec k0_sharp).rec_no
    path := fun t => cvc hp (herm _) (turn_unit t)
    path_coh := fun t => cvc_coh hp (herm _) (turn_unit t)
    cont := fun x => by
      obtain ⟨X, Y, Z, e⟩ := CV_parts (herm (st k0 k0_star)) x
      have : (fun t : unitInterval => (cvc hp (herm _) (turn_unit t)).g x) =
          fun t : unitInterval => X + Real.cos (Real.pi * t) • Y + Real.sin (Real.pi * t) • Z :=
        funext fun t => e t (CV_unit hp k0_star (turn_unit t))
      rw [this]
      have c1 : Continuous fun t : unitInterval => Real.cos (Real.pi * t) := by fun_prop
      have c2 : Continuous fun t : unitInterval => Real.sin (Real.pi * t) := by fun_prop
      exact (continuous_const.add (c1.smul continuous_const)).add (c2.smul continuous_const)
    start := fun x => by
      refine Subtype.ext ?_
      change CV k0 (turn ((0 : unitInterval) : ℝ)) * _ * (CV k0 (turn ((0 : unitInterval) : ℝ)))ᴴ = _
      have : CV k0 (turn ((0 : unitInterval) : ℝ)) = 1 := by
        rw [Set.Icc.coe_zero, turn_zero, CV, ← add_kronecker, add_sub_cancel, one_kronecker_one]
      rw [this, conjTranspose_one, one_mul, mul_one]
    finish := fun x => by
      refine Subtype.ext ?_
      change CV k0 (turn ((1 : unitInterval) : ℝ)) * _ * (CV k0 (turn ((1 : unitInterval) : ℝ)))ᴴ = _
      rw [Set.Icc.coe_one, turn_one]; rfl
    path_keeps := fun t x _ => cv_keeps k0_sharp (turn_unit t) (CV_unit hp k0_star (turn_unit t)) x
    w := (st pl pl_star : H (Fin 2))
    w_sharp := pl_sharp
    w_ne := fun h => by
      have := congrArg (fun m : H (Fin 2) => ((m : C2) 0 1).re) h
      simp [st, pl, k0] at this
    w_ne' := fun h => by
      have h2 : pl = 1 - k0 := (congrArg (fun m : H (Fin 2) => (m : C2)) h).trans (opp_coe (st k0 k0_star))
      have := congrArg (fun m : C2 => (m 0 1).re) h2
      simp [pl, k0] at this
    quiet := fun t => by
      have g : ∀ x : H (Fin 2), cj (CV k0 (turn t)) (CV_unit hp k0_star (turn_unit t)) (kr x (st pl pl_star)) =
          kr x (st pl pl_star) := fun x => Subtype.ext (CV_pl k0 x k0_star t)
      have e : pL oneH (cj (CV k0 (turn t)) (CV_unit hp k0_star (turn_unit t)) (kr (st k0 k0_star) (st pl pl_star))) =
          pL oneH (cj (CV k0 (turn t)) (CV_unit hp k0_star (turn_unit t))
            (kr ((2 : ℝ) • ctr - st k0 k0_star) (st pl pl_star))) := by
        rw [g, g, pL_kr_one k0_sharp.1.2, pL_kr_one (x_opp k0_sharp).1.2]
      exact e }

/-- **Control.** All hypotheses of `bits_of_five` hold together. -/
theorem five_record_holds : ∃ (W : World) (Z : W.Labels), Nonempty (FiveRecord W Z) := ⟨QW, labels, ⟨fiveRecord⟩⟩
end OIBridge.Cells.Qu
#print axioms OIBridge.Cells.Qu.five_record_holds
