import OIBridge.CellsQSharp
import OIBridge.CellsChain

/-! # Quantum bits satisfy the six principles -/

set_option linter.unusedSectionVars false

namespace OIBridge.Cells.Qu
open Matrix Complex
open scoped ComplexOrder Kronecker

/-! ## The contact that makes a record -/

def sx : C2 := !![0, 1; 1, 0]
def k0 : C2 := !![1, 0; 0, 0]
noncomputable def pl : C2 := !![1 / 2, 1 / 2; 1 / 2, 1 / 2]

theorem sx_sq : sx * sx = 1 := by ext i j; fin_cases i <;> fin_cases j <;> simp [sx, Matrix.mul_apply, Fin.sum_univ_two]
theorem sx_star : sxᴴ = sx := by ext i j; fin_cases i <;> fin_cases j <;> simp [sx, conjTranspose_apply]
theorem k0_star : k0ᴴ = k0 := by ext i j; fin_cases i <;> fin_cases j <;> simp [k0, conjTranspose_apply]
theorem pl_star : plᴴ = pl := by ext i j; fin_cases i <;> fin_cases j <;> simp [pl, conjTranspose_apply]
theorem k0_pj : Pj k0 := ⟨by ext i j; fin_cases i <;> fin_cases j <;> simp [k0, Matrix.mul_apply, Fin.sum_univ_two],
  by simp [k0, Matrix.trace, Fin.sum_univ_two]⟩
theorem pl_pj : Pj pl := ⟨by ext i j; fin_cases i <;> fin_cases j <;> simp [pl, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num,
  by simp [pl, Matrix.trace, Fin.sum_univ_two]; norm_num⟩
theorem sx_pl : sx * pl = pl := by ext i j; fin_cases i <;> fin_cases j <;> simp [sx, pl, Matrix.mul_apply, Fin.sum_univ_two]
theorem pl_sx : pl * sx = pl := by ext i j; fin_cases i <;> fin_cases j <;> simp [sx, pl, Matrix.mul_apply, Fin.sum_univ_two]

/-- the controlled flip: the partner is flipped if the answer is "no" -/
def CX (a : C2) : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := a ⊗ₖ (1 : C2) + (1 - a) ⊗ₖ sx

theorem CX_star {a : C2} (hs : aᴴ = a) : (CX a)ᴴ = CX a := by
  rw [CX, conjTranspose_add, conjTranspose_kronecker, conjTranspose_kronecker, conjTranspose_sub, conjTranspose_one, hs, sx_star]

theorem CX_conj {a : C2} (hs : aᴴ = a) (x y : C2) : CX a * (x ⊗ₖ y) * (CX a)ᴴ =
    (a * x * a) ⊗ₖ y + (a * x * (1 - a)) ⊗ₖ (y * sx) + ((1 - a) * x * a) ⊗ₖ (sx * y) + ((1 - a) * x * (1 - a)) ⊗ₖ (sx * y * sx) := by
  rw [CX_star hs, CX]
  simp only [add_mul, mul_add, ← mul_kronecker_mul, one_mul, mul_one]
  abel

theorem CX_unit {a : C2} (h : Pj a) (hs : aᴴ = a) : (CX a)ᴴ * CX a = 1 := by
  have h1 : a * (1 - a) = 0 := by rw [mul_sub, mul_one, h.1, sub_self]
  have h2 : (1 - a) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
  rw [CX_star hs, CX]
  simp only [add_mul, mul_add, ← mul_kronecker_mul, one_mul, mul_one, h.1, h.not.1, h1, h2, zero_kronecker, sx_sq, add_zero, zero_add]
  rw [← add_kronecker, add_sub_cancel, one_kronecker_one]

section rules
variable {a : C2} (h : Pj a) (hs : aᴴ = a)
include h hs

theorem CX_yes (y : C2) : CX a * (a ⊗ₖ y) * (CX a)ᴴ = a ⊗ₖ y := by
  have h1 : a * (1 - a) = 0 := by rw [mul_sub, mul_one, h.1, sub_self]
  have h2 : (1 - a) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
  rw [CX_conj hs]; simp [h.1, h1, h2]

theorem CX_no (y : C2) : CX a * ((1 - a) ⊗ₖ y) * (CX a)ᴴ = (1 - a) ⊗ₖ (sx * y * sx) := by
  have h1 : a * (1 - a) = 0 := by rw [mul_sub, mul_one, h.1, sub_self]
  have h2 : (1 - a) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
  rw [CX_conj hs, h1]; simp only [h.not.1, h2, zero_mul, zero_kronecker, zero_add]

/-- a partner in `pl` changes nothing -/
theorem CX_pl (x : C2) : CX a * (x ⊗ₖ pl) * (CX a)ᴴ = x ⊗ₖ pl := by
  rw [CX_conj hs, pl_sx, sx_pl, pl_sx, ← add_kronecker, ← add_kronecker, ← add_kronecker]
  congr 1; noncomm_ring

/-- a partner in the opposite state gives the half turn -/
theorem CX_mi (x : C2) : CX a * (x ⊗ₖ (1 - pl)) * (CX a)ᴴ = ((2 • a - 1) * x * (2 • a - 1)) ⊗ₖ (1 - pl) := by
  have e1 : (1 - pl) * sx = -((1 - pl)) := by ext i j; fin_cases i <;> fin_cases j <;> simp [sx, pl, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num
  have e2 : sx * (1 - pl) = -((1 - pl)) := by ext i j; fin_cases i <;> fin_cases j <;> simp [sx, pl, Matrix.mul_apply, Fin.sum_univ_two] <;> norm_num
  rw [CX_conj hs, e2, e1, neg_mul, e1, neg_neg]
  have n : ∀ (u v : C2), u ⊗ₖ (-v) = (-u) ⊗ₖ v := fun u v => by ext; simp
  rw [n, n, ← add_kronecker, ← add_kronecker, ← add_kronecker]
  congr 1; noncomm_ring

/-- the answer is kept -/
theorem CX_keeps (x : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) :
    (a * pRm (1 : C2) (CX a * x * (CX a)ᴴ)).trace = (a * pRm (1 : C2) x).trace := by
  have h1 : a * (1 - a) = 0 := by rw [mul_sub, mul_one, h.1, sub_self]
  have h2 : (1 - a) * a = 0 := by rw [sub_mul, one_mul, h.1, sub_self]
  have hc : (CX a)ᴴ * (a ⊗ₖ (1 : C2)) = (a ⊗ₖ (1 : C2)) * (CX a)ᴴ := by
    rw [CX_star hs, CX]; simp only [add_mul, mul_add, ← mul_kronecker_mul, one_mul, mul_one, h1, h2]
  rw [trace_pRm, trace_pRm, ← mul_assoc, ← mul_assoc, trace_mul_comm, ← mul_assoc, ← mul_assoc, hc, mul_assoc _ _ (CX a), CX_unit h hs, mul_one]
end rules

theorem ctE_unit {κ : Type} [Fintype κ] [DecidableEq κ] {a : C2} (h : Pj a) (hs : aᴴ = a) :
    (CX a ⊗ₖ (1 : Matrix κ κ ℂ))ᴴ * (CX a ⊗ₖ (1 : Matrix κ κ ℂ)) = 1 := by
  rw [conjTranspose_kronecker, ← mul_kronecker_mul, CX_unit h hs, conjTranspose_one, one_mul, one_kronecker_one]

/-- the contact when the pair is linked to a further system -/
def ctE {κ : Type} [Fintype κ] [DecidableEq κ] {a : C2} (h : Pj a) (hs : aᴴ = a) :
    H ((Fin 2 × Fin 2) × κ) ≃ₗ[ℝ] H ((Fin 2 × Fin 2) × κ) := cj (CX a ⊗ₖ (1 : Matrix κ κ ℂ)) (ctE_unit h hs)

theorem ctE_nat {κ : Type} [Fintype κ] [DecidableEq κ] {a : C2} (h : Pj a) (hs : aᴴ = a) (r : H κ) (z : H ((Fin 2 × Fin 2) × κ)) :
    pR r (ctE h hs z) = cj (CX a) (CX_unit h hs) (pR r z) :=
  Subtype.ext (pRm_conj (r : Matrix κ κ ℂ) (CX a) (z : Matrix ((Fin 2 × Fin 2) × κ) ((Fin 2 × Fin 2) × κ) ℂ))

def ctR {a : C2} (h : Pj a) (hs : aᴴ = a) (R : Tr) : H ((Fin 2 × Fin 2) × I R) ≃ₗ[ℝ] H ((Fin 2 × Fin 2) × I R) := ctE h hs
theorem ctR_mem {a : C2} (h : Pj a) (hs : aᴴ = a) (R : Tr) (x : H ((Fin 2 × Fin 2) × I R)) : ctR h hs R x ∈ D _ ↔ x ∈ D _ :=
  cj_mem _ (ctE_unit h hs) x
theorem ctR_nat {a : C2} (h : Pj a) (hs : aᴴ = a) (R : Tr) (r : Rd (I R)) (z : H ((Fin 2 × Fin 2) × I R)) :
    pR r.1 (ctR h hs R z) = cj (CX a) (CX_unit h hs) (pR r.1 z) := ctE_nat h hs r.1 z

/-- the contact -/
def ctc {a : C2} (h : Pj a) (hs : aᴴ = a) : QW.Contact where
  g := cj (ι := Fin 2 × Fin 2) (CX a) (CX_unit h hs)
  g_mem := cj_mem (ι := Fin 2 × Fin 2) (CX a) (CX_unit h hs)
  ext := ctR h hs
  ext_mem := ctR_mem h hs
  natural R r _ z := ctR_nat h hs R r z

/-! ## The principles -/

/-- a Hermitian projector as a state and as a reading -/
def st (a : C2) (hs : aᴴ = a) : H (Fin 2) := ⟨a, hs⟩

theorem not_star {a : C2} (hs : aᴴ = a) : (1 - a)ᴴ = 1 - a := by rw [conjTranspose_sub, conjTranspose_one, hs]

open Classical in
/-- the question of a state -/
noncomputable def ask (a : H (Fin 2)) : Rd (Fin 2) :=
  if h : (a : C2).PosSemidef ∧ (1 - (a : C2)).PosSemidef then (⟨a, h⟩ : Rd (Fin 2)) else rdOne

theorem ask_m {a : H (Fin 2)} (h : Pj (a : C2)) : (ask a).m = a := by
  have : ask a = (⟨a, ⟨h.psd (herm a), h.not.psd (not_star (herm a))⟩⟩ : Rd (Fin 2)) := dif_pos ⟨h.psd (herm a), h.not.psd (not_star (herm a))⟩
  rw [this]; rfl

/-- the centre -/
noncomputable def ctr : H (Fin 2) := ⟨(2 : ℝ)⁻¹ • 1, by change (_)ᴴ = _; rw [conjTranspose_smul, conjTranspose_one]; simp⟩

theorem opp_coe (a : H (Fin 2)) : (((2 : ℝ) • ctr - a : H (Fin 2)) : C2) = 1 - a := by
  change (2 : ℝ) • ((2 : ℝ)⁻¹ • (1 : C2)) - (a : C2) = _
  rw [smul_smul]; norm_num

theorem ask_val {a : H (Fin 2)} (h : Pj (a : C2)) (x : H (Fin 2)) : pair (ask a).m x = ((a : C2) * x).trace.re := by
  rw [ask_m h]; rfl

theorem trace_of_re {a x : H (Fin 2)} {p : ℝ} (h : ((a : C2) * x).trace.re = p) : ((a : C2) * (x : C2)).trace = p := by
  rw [real_trace, ← h]; rfl

theorem not_segment (p q : H (Fin 2)) (hK : D (Fin 2) = segment ℝ p q) : False := by
  have mem : ∀ {b : C2} (h : Pj b) (hs : bᴴ = b), ∃ t : ℝ, b = (p : C2) + t • ((q : C2) - p) := by
    intro b h hs
    have : st b hs ∈ segment ℝ p q := by rw [← hK]; exact ⟨h.psd hs, h.2⟩
    rw [segment_eq_image'] at this
    obtain ⟨t, -, e⟩ := this
    exact ⟨t, (congrArg Subtype.val e).symm⟩
  obtain ⟨t0, e0⟩ := mem k0_pj k0_star
  obtain ⟨t1, e1⟩ := mem k0_pj.not (not_star k0_star)
  obtain ⟨t2, e2⟩ := mem pl_pj pl_star
  have z0 := congrArg (fun m : C2 => (m 0 0).re) e0
  have z1 := congrArg (fun m : C2 => (m 0 0).re) e1
  have x0 := congrArg (fun m : C2 => (m 0 1).re) e0
  have x1 := congrArg (fun m : C2 => (m 0 1).re) e1
  have x2 := congrArg (fun m : C2 => (m 0 1).re) e2
  simp [k0, pl] at z0 z1 x0 x1 x2
  have ht : t0 - t1 ≠ 0 := fun h => by
    have : t0 = t1 := sub_eq_zero.1 h
    subst this; linarith
  have hd : ((q : C2) 0 1).re - ((p : C2) 0 1).re = 0 := by
    have : (t0 - t1) * (((q : C2) 0 1).re - ((p : C2) 0 1).re) = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left ht
  rw [hd, mul_zero] at x0 x2; linarith

section ex
variable {a : H (Fin 2)} (ha : QW.Sharp a)
include ha
theorem x_yes : pair (ask a).m a = 1 := by
  have h := (sharp_iff a).1 ha
  rw [ask_val h, h.1, h.2]; rfl
theorem x_yes_only {x : H (Fin 2)} (hx : x ∈ D (Fin 2)) (hv : pair (ask a).m x = 1) : x = a := by
  have h := (sharp_iff a).1 ha
  rw [ask_val h] at hv
  exact Subtype.ext (certain1 h (herm a) hx.1 hx.2 (by rw [trace_of_re hv]; simp))
theorem x_opp : QW.Sharp ((2 : ℝ) • ctr - a : H (Fin 2)) :=
  (sharp_iff _).2 (by rw [opp_coe]; exact ((sharp_iff a).1 ha).not)
theorem x_no : pair (ask a).m ((2 : ℝ) • ctr - a) = 0 := by
  have h := (sharp_iff a).1 ha
  rw [ask_val h, opp_coe, mul_sub, mul_one, h.1, sub_self]; simp
theorem x_no_only {x : H (Fin 2)} (hx : x ∈ D (Fin 2)) (hv : pair (ask a).m x = 0) : x = (2 : ℝ) • ctr - a := by
  have h := (sharp_iff a).1 ha
  rw [ask_val h] at hv
  refine Subtype.ext (Eq.trans ?_ (opp_coe a).symm)
  exact certain1 h.not (not_star (herm a)) hx.1 hx.2 (by rw [sub_mul, trace_sub, one_mul, hx.2, trace_of_re hv]; simp)
end ex

/-- principle 1 -/
noncomputable def exact : QW.Exact where
  not_segment p q hK := not_segment p q hK
  c := ctr
  e := ask
  yes ha := x_yes ha
  yes_only ha _ hx hv := x_yes_only ha hx hv
  opp_sharp ha := x_opp ha
  no ha := x_no ha
  no_only ha _ hx hv := x_no_only ha hx hv

/-! ### Records -/

theorem k0_sharp : QW.Sharp (st k0 k0_star) := (sharp_iff _).2 k0_pj
theorem pl_sharp : QW.Sharp (st pl pl_star) := (sharp_iff _).2 pl_pj

/-- `1`, as a Hermitian matrix -/
def oneH {ι : Type} [DecidableEq ι] : H ι := ⟨1, conjTranspose_one⟩

section rec
variable {a : H (Fin 2)} (ha : QW.Sharp a)

/-- the contact of the question of `a` -/
noncomputable abbrev gg : H (Fin 2 × Fin 2) ≃ₗ[ℝ] H (Fin 2 × Fin 2) :=
  cj (CX (a : C2)) (CX_unit ((sharp_iff a).1 ha) (herm a))

theorem gg_yes (y : H (Fin 2)) : gg ha (kr a y) = kr a y :=
  Subtype.ext (CX_yes ((sharp_iff a).1 ha) (herm a) y)
theorem gg_pl (x : H (Fin 2)) : gg ha (kr x (st pl pl_star)) = kr x (st pl pl_star) :=
  Subtype.ext (CX_pl ((sharp_iff a).1 ha) (herm a) x)
theorem gg_no : gg ha (kr ((2 : ℝ) • ctr - a) (st k0 k0_star)) = kr ((2 : ℝ) • ctr - a) (st (1 - k0) (not_star k0_star)) := by
  refine Subtype.ext ?_
  change CX (a : C2) * ((((2 : ℝ) • ctr - a : H (Fin 2)) : C2) ⊗ₖ k0) * (CX (a : C2))ᴴ = (((2 : ℝ) • ctr - a : H (Fin 2)) : C2) ⊗ₖ (1 - k0)
  rw [opp_coe, CX_no ((sharp_iff a).1 ha) (herm a)]
  congr 1
  ext i j; fin_cases i <;> fin_cases j <;> simp [sx, k0, Matrix.mul_apply, Fin.sum_univ_two]

theorem pL_kr_one {x : H (Fin 2)} (hx : (x : C2).trace = 1) (y : H (Fin 2)) : pL oneH (kr x y) = y := by
  rw [pL_kr]
  have : pair ((oneH : H (Fin 2)) : C2) x = 1 := by rw [pair_apply]; change ((1 : C2) * (x : C2)).trace.re = 1; rw [one_mul, hx]; rfl
  rw [this, one_smul]

theorem pR_kr_one {y : H (Fin 2)} (hy : (y : C2).trace = 1) (x : H (Fin 2)) : pR oneH (kr x y) = x := by
  rw [pR_kr]
  have : pair ((oneH : H (Fin 2)) : C2) y = 1 := by rw [pair_apply]; change ((1 : C2) * (y : C2)).trace.re = 1; rw [one_mul, hy]; rfl
  rw [this, one_smul]

theorem gg_keeps (x : H (Fin 2 × Fin 2)) : pair (ask a).m (pR oneH (gg ha x)) = pair (ask a).m (pR oneH x) := by
  have h := (sharp_iff a).1 ha
  rw [ask_val h, ask_val h]
  exact congrArg Complex.re (CX_keeps h (herm a) (x : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ))

/-- principle 2 -/
noncomputable def rec : World.Record exact (show QW.V from a) where
  toContact := ctc ((sharp_iff a).1 ha) (herm a)
  keeps x _ := gg_keeps ha x
  r := st k0 k0_star
  r_sharp := k0_sharp
  f := ask (st k0 k0_star)
  rec_yes := by
    have e : pL oneH (gg ha (kr a (st k0 k0_star))) = st k0 k0_star := by rw [gg_yes, pL_kr_one ha.1.2]
    exact (congrArg (pair (ask (st k0 k0_star)).m) e).trans (x_yes k0_sharp)
  rec_no := by
    have e : pL oneH (gg ha (kr ((2 : ℝ) • ctr - a) (st k0 k0_star))) = (2 : ℝ) • ctr - st k0 k0_star := by
      rw [gg_no, pL_kr_one (x_opp ha).1.2]; exact Subtype.ext (opp_coe (st k0 k0_star)).symm
    exact (congrArg (pair (ask (st k0 k0_star)).m) e).trans (x_no k0_sharp)
  w := st pl pl_star
  w_sharp := pl_sharp
  none := by
    have e : pL oneH (gg ha (kr a (st pl pl_star))) = pL oneH (gg ha (kr ((2 : ℝ) • ctr - a) (st pl pl_star))) := by
      rw [gg_pl, gg_pl, pL_kr_one ha.1.2, pL_kr_one (x_opp ha).1.2]
    exact e
end rec

end OIBridge.Cells.Qu
