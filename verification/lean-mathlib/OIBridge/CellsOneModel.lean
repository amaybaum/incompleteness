import OIBridge.CellsOne
import OIBridge.CellsGradualModel
import OIBridge.CellsClean

/-! # Control: quantum bits satisfy every hypothesis of `OneQuestion`

The laws of one cell are the unitary changes of one bit; for every sharp state there is one that takes the
first basis state to it. -/
set_option linter.unusedSimpArgs false
namespace OIBridge.Cells
namespace World
variable {W : World}

/-- in a world where single-cell readings are enough, a law of one cell that respects readings elsewhere
leaves the rest alone -/
theorem part_of_notes1 (N : W.Notes) (Z : W.Labels) (L0 : W.V → W.V)
    (L : ∀ s : Tree, W.E (W.comp W.cell (s.sys W)) → W.E (W.comp W.cell (s.sys W)))
    (nat : ∀ s (r : W.Read (s.sys W)), W.Local r → ∀ z, W.condR r (L s z) = L0 (W.condR r z))
    (s t : Tree) (r : W.Read (t.sys W)) (hr : W.Local r) (z : W.E ((Tree.node .leaf (.node s t)).sys W)) :
    W.condR r (Z.asc .leaf s t (L (.node s t) z)) = L s (W.condR r (Z.asc .leaf s t z)) := by
  have key : ∀ (q : W.Read (s.sys W)) z, W.condR q (W.condR r (Z.asc .leaf s t z)) =
      W.condR (s := W.cell) (t := W.comp (s.sys W) (t.sys W)) (W.joint q r) z := fun q z =>
    (Z.cond_assoc .leaf s t q r (Z.asc .leaf s t z)).symm.trans (congrArg _ (Z.csa_asc .leaf s t z))
  refine N _ _ _ _ fun e q _ hq => ?_
  refine (W.val_joint e q _).trans (Eq.trans ?_ (W.val_joint e q _).symm)
  refine (congrArg _ (key q _)).trans (Eq.trans ?_ (congrArg _ ((nat s q hq _).trans (congrArg L0 (key q z))).symm))
  exact congrArg _ (nat (.node s t) (W.joint q r) (.joint q r hq hr) z)
end World

namespace Qu
open Matrix Complex World
open scoped ComplexOrder Kronecker

theorem ext1 {κ : Type} [Fintype κ] [DecidableEq κ] {U : C2} (h : Uᴴ * U = 1) :
    (U ⊗ₖ (1 : Matrix κ κ ℂ))ᴴ * (U ⊗ₖ (1 : Matrix κ κ ℂ)) = 1 := by
  rw [conjTranspose_kronecker, ← mul_kronecker_mul, h, conjTranspose_one, one_mul, one_kronecker_one]

def uE {κ : Type} [Fintype κ] [DecidableEq κ] {U : C2} (h : Uᴴ * U = 1) : H (Fin 2 × κ) ≃ₗ[ℝ] H (Fin 2 × κ) :=
  cj (U ⊗ₖ (1 : Matrix κ κ ℂ)) (ext1 h)
theorem uE_nat {κ : Type} [Fintype κ] [DecidableEq κ] {U : C2} (h : Uᴴ * U = 1) (r : H κ) (z : H (Fin 2 × κ)) :
    pR r (uE h z) = cj U h (pR r z) :=
  Subtype.ext (pRm_conj (r : Matrix κ κ ℂ) U (z : Matrix (Fin 2 × κ) (Fin 2 × κ) ℂ))

noncomputable def uL {U : C2} (h : Uᴴ * U = 1) (s : Tree) : H (Fin 2 × I (s.sys QW)) ≃ₗ[ℝ] H (Fin 2 × I (s.sys QW)) := uE h
theorem uL_mem {U : C2} (h : Uᴴ * U = 1) (s : Tree) (x : H (Fin 2 × I (s.sys QW))) : uL h s x ∈ D _ ↔ x ∈ D _ :=
  cj_mem _ (ext1 h) x
theorem uL_nat {U : C2} (h : Uᴴ * U = 1) (s : Tree) (r : Rd (I (s.sys QW))) (z : H (Fin 2 × I (s.sys QW))) :
    pR r.1 (uL h s z) = cj U h (pR r.1 z) := uE_nat h r.1 z

/-- **A unitary change of one bit is a law of one cell.** -/
noncomputable def ulaw {U : C2} (h : Uᴴ * U = 1) : Law labels .leaf where
  L0 := cj (ι := Fin 2) U h
  mem0 := cj_mem (ι := Fin 2) U h
  L := uL h
  mem := uL_mem h
  nat s r _ z := uL_nat h s r z
  move s t τ z := by
    have e : rl (s := .node .leaf s) (t := .node .leaf t) (Equiv.sumCongr (Equiv.refl _) τ) =
        Equiv.prodCongr (Equiv.refl (Fin 2)) (rl τ) := by rw [rl_node, rl_refl]; rfl
    change uE h (ren (rl (s := .node .leaf s) (t := .node .leaf t) (Equiv.sumCongr (Equiv.refl _) τ)) z) =
      ren (rl (s := .node .leaf s) (t := .node .leaf t) (Equiv.sumCongr (Equiv.refl _) τ)) (uE h z)
    rw [e]; exact ren_cj (rl τ) U (ext1 h) (ext1 h) z
  part s t r hr z := part_of_notes1 qw_notes labels (fun x => cj (ι := Fin 2) U h x) (fun s x => uL h s x)
    (fun s r _ z => uL_nat h s r z) s t r hr z

/-- a unitary change that takes the first basis state to a given sharp state -/
theorem exists_unitary {k : C2} (h : Pj k) (hs : kᴴ = k) : ∃ U : C2, Uᴴ * U = 1 ∧ U * k0 * Uᴴ = k := by
  have tr : k 1 1 = 1 - k 0 0 := by
    have := h.2; rw [Matrix.trace_fin_two] at this; linear_combination this
  have st1 : k 1 0 = (starRingEnd ℂ) (k 0 1) := (star_entry hs 0 1).symm
  have r0 : k 0 0 = (((k 0 0).re : ℝ) : ℂ) := (Complex.conj_eq_iff_real.1 (star_entry hs 0 0)).elim fun r hr => by
    rw [hr, Complex.ofReal_re]
  have dt := h.det
  rw [tr, st1] at dt
  generalize ht : (k 0 0).re = t at r0
  rw [r0] at dt tr
  generalize hz : k 0 1 = z at st1 dt
  have nz : z * (starRingEnd ℂ) z = ((Complex.normSq z : ℝ) : ℂ) := Complex.mul_conj z
  have dr : t * (1 - t) = Complex.normSq z := by
    have := dt.trans nz; exact_mod_cast this
  have ek : k = !![(t : ℂ), z; (starRingEnd ℂ) z, 1 - t] := by
    ext i j; fin_cases i <;> fin_cases j
    exacts [r0, hz, st1, tr]
  rcases eq_or_ne t 0 with t0 | t0
  · have z0 : z = 0 := Complex.normSq_eq_zero.1 (by rw [← dr, t0, zero_mul])
    refine ⟨!![0, 1; 1, 0], ?_, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply]
    · rw [ek, t0, z0]
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply, k0]
  · have tp : 0 < t := by
      have := Complex.normSq_nonneg z
      rcases lt_or_gt_of_ne t0 with h | h
      · nlinarith
      · exact h
    obtain ⟨c, hc⟩ : ∃ c : ℝ, c * c * t = 1 := ⟨(Real.sqrt t)⁻¹, by
      rw [← mul_inv, Real.mul_self_sqrt tp.le, inv_mul_cancel₀ t0]⟩
    have hc' : (c : ℂ) * c * t = 1 := by exact_mod_cast hc
    refine ⟨!![c * t, c * z; c * (starRingEnd ℂ) z, -(c * t)], ?_, ?_⟩
    · ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply]
      · linear_combination hc' - (c : ℂ) ^ 2 * dt
      · ring
      · ring
      · linear_combination hc' - (c : ℂ) ^ 2 * dt
    · rw [ek]
      ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, conjTranspose_apply, k0]
      · linear_combination (t : ℂ) * hc'
      · linear_combination z * hc'
      · linear_combination (starRingEnd ℂ) z * hc'
      · linear_combination (1 - (t : ℂ)) * hc' - (c : ℂ) ^ 2 * dt

theorem turned {k : H (Fin 2)} (hk : QW.Sharp k) {U : C2} (h : Uᴴ * U = 1) (e : U * k0 * Uᴴ = (k : C2)) (x : H (Fin 2)) :
    pair (ask k).m (cj U h x) = pair (ask (st k0 k0_star)).m x := by
  rw [ask_val ((sharp_iff k).1 hk), ask_val k0_pj, cj_coe, ← e]
  have : U * k0 * Uᴴ * (U * (x : C2) * Uᴴ) = U * (k0 * x) * Uᴴ := by
    rw [show U * k0 * Uᴴ * (U * (x : C2) * Uᴴ) = U * k0 * (Uᴴ * U) * x * Uᴴ by simp only [mul_assoc], h, mul_one, mul_assoc U]
  rw [this, trace_mul_comm, ← mul_assoc, h, one_mul]; rfl

theorem turn_ex {k : H (Fin 2)} (hk : QW.Sharp k) : ∃ (U : C2) (h : Uᴴ * U = 1),
    cj U h (st k0 k0_star) = k ∧ ∀ x, pair (ask k).m (cj U h x) = pair (ask (st k0 k0_star)).m x := by
  obtain ⟨U, h, e⟩ := exists_unitary ((sharp_iff k).1 hk) (herm k)
  exact ⟨U, h, Subtype.ext e, turned hk h e⟩

/-- **Quantum bits satisfy every hypothesis.** -/
noncomputable def oneQuestion : OneQuestion QW labels :=
  let γ := (rec_gradual k0_sharp).some
  { e := exact.e (st k0 k0_star : H (Fin 2))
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
    turn := fun k hk => by
      obtain ⟨U, h, e1, e2⟩ := turn_ex (known_sharp exact hk)
      exact ⟨ulaw h, ask k, e1, e2⟩
    G := (rec k0_sharp).toContact
    coh := ctc_coh ((sharp_iff _).1 k0_sharp) (herm _)
    keeps := (rec k0_sharp).keeps
    r := (rec k0_sharp).r
    r_sharp := (rec k0_sharp).r_sharp
    f := (rec k0_sharp).f
    rec_yes := (rec k0_sharp).rec_yes
    rec_no := (rec k0_sharp).rec_no
    w := (rec k0_sharp).w
    w_sharp := (rec k0_sharp).w_sharp
    none := (rec k0_sharp).none
    path := γ.path
    cont := γ.cont
    start := γ.start
    finish := γ.finish
    path_keeps := γ.keeps
    rules := count_alike }

/-- without the two general rules -/
theorem one_record_holds : ∃ (W : World) (Z : W.Labels), Nonempty (OneRecord W Z) := ⟨QW, labels, ⟨oneQuestion.toOneRecord⟩⟩
theorem one_question_holds : ∃ (W : World) (Z : W.Labels), Nonempty (OneQuestion W Z) := ⟨QW, labels, ⟨oneQuestion⟩⟩
end Qu
end OIBridge.Cells
#print axioms OIBridge.Cells.Qu.one_question_holds
