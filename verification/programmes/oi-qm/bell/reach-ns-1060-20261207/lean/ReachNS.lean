import NLReach

/-!
# REACH-NS-1060: kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (sections 4 and 7). Imports
NLREACH's module `NLReach` (`chsh_pointwise`, `lrc_chsh_le_two`, `upd`, `cur`, `NbrReading`, and
the witnesses W and R4).

* Abstract laws with a record map: T-RS (`trs_chsh_le_two`), the R-det bound through L-RC
  (`rdet_chsh_le_two`), N-NEC direction 1 (`nnec_dir1`), R-det implies R-tab (`rdet_rtab`).
* The lattice: L-REACH (`lreach`, `injA_of_reads`, `injB_of_reads`, `lreach_sum`), its failure at
  `t = 1` for every rule (`rpair_fails_t1`), T-RP (`trp_general`, `trp`) and the reference sum rule
  (`trp_sum`).
* Sharpness witnesses: W (drop H-REACH), R4 (drop history-form H-REC-R), measurement dependence,
  incomplete detection, the single-time pad, and N-NEC direction 2 (`nnec_dir2_fails`).

No premise of the framework is added or changed; H-REACH enters only as a hypothesis.
-/

namespace ReachNS1060

open Finset NLReach1060

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-- A family of readouts: a state and the two settings give a readout value. -/
abbrev Rd (Ω Y : Type*) := Ω → Fin 2 → Fin 2 → Y

section Abstract

variable {Ω R YA YB : Type*} [Fintype Ω] [DecidableEq R] [DecidableEq YA] [DecidableEq YB]

/-- Mass of the record cell `ρ`. -/
def cellMass {K : Type*} [CommSemiring K] (μ : Ω → K) (r : Ω → R) (ρ : R) : K :=
  ∑ ω, if r ω = ρ then μ ω else 0

/-- No-signalling in every record cell, in the complete readout states. -/
def CellNS {K : Type*} [CommSemiring K] (μ : Ω → K) (r : Ω → R) (yA : Rd Ω YA) (yB : Rd Ω YB) :
    Prop :=
  (∀ ρ a y, (∑ ω, if r ω = ρ ∧ yA ω a 0 = y then μ ω else 0) =
      ∑ ω, if r ω = ρ ∧ yA ω a 1 = y then μ ω else 0) ∧
    ∀ ρ b y, (∑ ω, if r ω = ρ ∧ yB ω 0 b = y then μ ω else 0) =
      ∑ ω, if r ω = ρ ∧ yB ω 1 b = y then μ ω else 0

/-- R-tab in the cell `ρ`: the wings' response tables are independent given the record. -/
def RTabCell {K : Type*} [CommSemiring K] (μ : Ω → K) (r : Ω → R) (yA : Rd Ω YA) (yB : Rd Ω YB)
    (ρ : R) : Prop :=
  ∀ τ σ, cellMass μ r ρ * (∑ ω, if r ω = ρ ∧ yA ω = τ ∧ yB ω = σ then μ ω else 0) =
    (∑ ω, if r ω = ρ ∧ yA ω = τ then μ ω else 0) * ∑ ω, if r ω = ρ ∧ yB ω = σ then μ ω else 0

/-- R-det: on the support, the record determines both response tables. -/
def RDet {K : Type*} [CommSemiring K] (μ : Ω → K) (r : Ω → R) (yA : Rd Ω YA) (yB : Rd Ω YB) :
    Prop :=
  ∀ ω ω', μ ω ≠ 0 → μ ω' ≠ 0 → r ω = r ω' → yA ω = yA ω' ∧ yB ω = yB ω'

/-- Neither response table at `ω` depends on the remote setting. -/
def LocalAt (yA : Rd Ω YA) (yB : Rd Ω YB) (ω : Ω) : Prop :=
  (∀ a, yA ω a 0 = yA ω a 1) ∧ ∀ b, yB ω 0 b = yB ω 1 b

variable (μ : Ω → ℝ) (r : Ω → R) (yA : Rd Ω YA) (yB : Rd Ω YB) (qA : Fin 2 → YA → ℝ)
  (qB : Fin 2 → YB → ℝ)

def chshTerm (ω : Ω) : ℝ :=
  qA 0 (yA ω 0 0) * qB 0 (yB ω 0 0) + qA 0 (yA ω 0 1) * qB 1 (yB ω 0 1)
    + qA 1 (yA ω 1 0) * qB 0 (yB ω 1 0) - qA 1 (yA ω 1 1) * qB 1 (yB ω 1 1)

/-- The CHSH value of the law `μ` with outcome functions `qA`, `qB`. -/
def chsh : ℝ := ∑ ω, μ ω * chshTerm yA yB qA qB ω

/-- The CHSH sum restricted to the cell `ρ`. -/
def cellCHSH (ρ : R) : ℝ := ∑ ω, if r ω = ρ then μ ω * chshTerm yA yB qA qB ω else 0

theorem sum_fibre {Z : Type*} [Fintype Z] [DecidableEq Z] (P : Ω → Prop) [DecidablePred P]
    (g : Ω → Z) (h : Ω → ℝ) :
    (∑ ω, if P ω then h ω else 0) = ∑ z, ∑ ω, if P ω ∧ g ω = z then h ω else 0 := by
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun ω _ => ?_
  by_cases hP : P ω <;> simp [hP]

theorem sum_fibre_mul {Z : Type*} [Fintype Z] [DecidableEq Z] (P : Ω → Prop) [DecidablePred P]
    (g : Ω → Z) (f : Z → ℝ) :
    (∑ ω, if P ω then μ ω * f (g ω) else 0) =
      ∑ z, (∑ ω, if P ω ∧ g ω = z then μ ω else 0) * f z := by
  rw [sum_fibre P g]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun ω _ => ?_
  by_cases hP : P ω <;> by_cases hg : g ω = z <;> simp [hP, hg]

theorem sum_cells [Fintype R] (h : Ω → ℝ) : ∑ ω, h ω = ∑ ρ, ∑ ω, if r ω = ρ then h ω else 0 := by
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun ω _ => by rw [Finset.sum_ite_eq]; simp

theorem abs_cell_le (hμ : ∀ ω, 0 ≤ μ ω) (ρ : R) (t : Ω → ℝ) (c : ℝ) (ht : ∀ ω, |t ω| ≤ c) :
    |∑ ω, if r ω = ρ then μ ω * t ω else 0| ≤ c * cellMass μ r ρ := by
  unfold cellMass
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun ω _ => ?_)
  by_cases h : r ω = ρ
  · simp only [h, if_true, abs_mul, abs_of_nonneg (hμ ω)]
    nlinarith [ht ω, hμ ω]
  · simp [h]

theorem abs_chshTerm_le (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) (ω : Ω) :
    |chshTerm yA yB qA qB ω| ≤ 4 := by
  have hp : ∀ a b (u : YA) (v : YB), |qA a u * qB b v| ≤ 1 := fun a b u v => by
    rw [abs_mul]; exact mul_le_one₀ (hqA a u) (abs_nonneg _) (hqB b v)
  have h1 := hp 0 0 (yA ω 0 0) (yB ω 0 0)
  have h2 := hp 0 1 (yA ω 0 1) (yB ω 0 1)
  have h3 := hp 1 0 (yA ω 1 0) (yB ω 1 0)
  have h4 := hp 1 1 (yA ω 1 1) (yB ω 1 1)
  unfold chshTerm
  rw [abs_le] at h1 h2 h3 h4 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2, h3.1, h3.2, h4.1, h4.2]

theorem abs_chshTerm_local (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) (ω : Ω)
    (h : LocalAt yA yB ω) : |chshTerm yA yB qA qB ω| ≤ 2 := by
  unfold chshTerm
  rw [← h.1 0, ← h.1 1, ← h.2 0, ← h.2 1]
  exact chsh_pointwise (hqA _ _) (hqA _ _) (hqB _ _) (hqB _ _)

variable [Fintype YA] [Fintype YB]

/-- Under R-tab in a cell, the cell's expectation of a function of A's table times a function of
B's table factorizes. -/
theorem cell_factor (ρ : R) (h : RTabCell μ r yA yB ρ) (F : (Fin 2 → Fin 2 → YA) → ℝ)
    (G : (Fin 2 → Fin 2 → YB) → ℝ) :
    cellMass μ r ρ * (∑ ω, if r ω = ρ then μ ω * (F (yA ω) * G (yB ω)) else 0) =
      (∑ ω, if r ω = ρ then μ ω * F (yA ω) else 0) * ∑ ω, if r ω = ρ then μ ω * G (yB ω) else 0 := by
  have hJ : (∑ ω, if r ω = ρ then μ ω * (F (yA ω) * G (yB ω)) else 0) =
      ∑ τ, ∑ σ, (∑ ω, if r ω = ρ ∧ yA ω = τ ∧ yB ω = σ then μ ω else 0) * (F τ * G σ) := by
    rw [sum_fibre (fun ω => r ω = ρ) yA]
    refine Finset.sum_congr rfl fun τ _ => ?_
    rw [sum_fibre (fun ω => r ω = ρ ∧ yA ω = τ) yB]
    refine Finset.sum_congr rfl fun σ _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun ω _ => ?_
    by_cases h1 : r ω = ρ <;> by_cases h2 : yA ω = τ <;> by_cases h3 : yB ω = σ <;>
      simp [h1, h2, h3]
  rw [hJ, sum_fibre_mul μ (fun ω => r ω = ρ) yA F, sum_fibre_mul μ (fun ω => r ω = ρ) yB G,
    Finset.sum_mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun τ _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun σ _ => ?_
  rw [← mul_assoc, h τ σ]
  ring

/-- T-RS in one cell: no-signalling and R-tab in the cell `ρ` give `|S_ρ| ≤ 2 m_ρ`. -/
theorem cell_bound_rtab (hμ : ∀ ω, 0 ≤ μ ω) (hNS : CellNS μ r yA yB) (ρ : R)
    (hT : RTabCell μ r yA yB ρ) (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) :
    |cellCHSH μ r yA yB qA qB ρ| ≤ 2 * cellMass μ r ρ := by
  set m := cellMass μ r ρ with hm
  have hm0 : 0 ≤ m := Finset.sum_nonneg fun ω _ => by split_ifs <;> simp [hμ ω]
  -- the cell's marginal expectations do not depend on the remote setting
  set αA : Fin 2 → ℝ := fun a => ∑ ω, if r ω = ρ then μ ω * qA a (yA ω a 0) else 0 with hαA
  set αB : Fin 2 → ℝ := fun b => ∑ ω, if r ω = ρ then μ ω * qB b (yB ω 0 b) else 0 with hαB
  have hA : ∀ a b, (∑ ω, if r ω = ρ then μ ω * qA a (yA ω a b) else 0) = αA a := fun a b => by
    simp only [hαA]
    rw [sum_fibre_mul μ _ (fun ω => yA ω a b), sum_fibre_mul μ _ (fun ω => yA ω a 0)]
    refine Finset.sum_congr rfl fun y _ => ?_
    fin_cases b
    · rfl
    · simp only [Fin.mk_one]; rw [hNS.1 ρ a y]
  have hB : ∀ a b, (∑ ω, if r ω = ρ then μ ω * qB b (yB ω a b) else 0) = αB b := fun a b => by
    simp only [hαB]
    rw [sum_fibre_mul μ _ (fun ω => yB ω a b), sum_fibre_mul μ _ (fun ω => yB ω 0 b)]
    refine Finset.sum_congr rfl fun y _ => ?_
    fin_cases a
    · rfl
    · simp only [Fin.mk_one]; rw [hNS.2 ρ b y]
  have hE : ∀ a b, m * (∑ ω, if r ω = ρ then μ ω * (qA a (yA ω a b) * qB b (yB ω a b)) else 0)
      = αA a * αB b := fun a b => by
    rw [hm, cell_factor μ r yA yB ρ hT (fun τ => qA a (τ a b)) (fun σ => qB b (σ a b)), hA, hB]
  have hsplit : cellCHSH μ r yA yB qA qB ρ =
      (∑ ω, if r ω = ρ then μ ω * (qA 0 (yA ω 0 0) * qB 0 (yB ω 0 0)) else 0)
      + (∑ ω, if r ω = ρ then μ ω * (qA 0 (yA ω 0 1) * qB 1 (yB ω 0 1)) else 0)
      + (∑ ω, if r ω = ρ then μ ω * (qA 1 (yA ω 1 0) * qB 0 (yB ω 1 0)) else 0)
      - (∑ ω, if r ω = ρ then μ ω * (qA 1 (yA ω 1 1) * qB 1 (yB ω 1 1)) else 0) := by
    unfold cellCHSH chshTerm
    simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun ω _ => by split_ifs <;> ring
  have hαAb : ∀ a, |αA a| ≤ m := fun a => by
    simpa [hαA] using abs_cell_le μ r hμ ρ (fun ω => qA a (yA ω a 0)) 1 (fun ω => hqA a _)
  have hαBb : ∀ b, |αB b| ≤ m := fun b => by
    simpa [hαB] using abs_cell_le μ r hμ ρ (fun ω => qB b (yB ω 0 b)) 1 (fun ω => hqB b _)
  rcases hm0.lt_or_eq with hpos | hzero
  · have key : m * cellCHSH μ r yA yB qA qB ρ = m * m * ((αA 0 / m) * (αB 0 / m)
        + (αA 0 / m) * (αB 1 / m) + (αA 1 / m) * (αB 0 / m) - (αA 1 / m) * (αB 1 / m)) := by
      rw [hsplit, mul_sub, mul_add, mul_add, hE, hE, hE, hE]
      field_simp
    have hb : ∀ z, |z| ≤ m → |z / m| ≤ 1 := fun z hz => by
      rw [abs_div, abs_of_pos hpos, div_le_one hpos]; exact hz
    have hc := chsh_pointwise (hb _ (hαAb 0)) (hb _ (hαAb 1)) (hb _ (hαBb 0)) (hb _ (hαBb 1))
    have h1 : m * |cellCHSH μ r yA yB qA qB ρ| ≤ m * (2 * m) := by
      rw [← abs_of_pos hpos, ← abs_mul, key, abs_mul, abs_mul, abs_of_pos hpos]
      nlinarith [abs_nonneg (αA 0 / m * (αB 0 / m) + αA 0 / m * (αB 1 / m) + αA 1 / m * (αB 0 / m)
        - αA 1 / m * (αB 1 / m))]
    exact le_of_mul_le_mul_left h1 hpos
  · have := abs_cell_le μ r hμ ρ _ 4 (abs_chshTerm_le yA yB qA qB hqA hqB)
    rw [← hm, ← hzero, mul_zero] at this
    rw [← hzero, mul_zero]
    simpa [cellCHSH] using this

/-- A cell whose positive-weight states all have local response tables gives `|S_ρ| ≤ 2 m_ρ`. -/
theorem cell_bound_local (hμ : ∀ ω, 0 ≤ μ ω) (ρ : R) (hL : ∀ ω, r ω = ρ → μ ω ≠ 0 → LocalAt yA yB ω)
    (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) :
    |cellCHSH μ r yA yB qA qB ρ| ≤ 2 * cellMass μ r ρ := by
  unfold cellCHSH cellMass
  rw [Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun ω _ => ?_)
  by_cases h : r ω = ρ
  · simp only [h, if_true, abs_mul, abs_of_nonneg (hμ ω)]
    by_cases h0 : μ ω = 0
    · simp [h0]
    · nlinarith [abs_chshTerm_local yA yB qA qB hqA hqB ω (hL ω h h0), hμ ω]
  · simp [h]

theorem chsh_le_of_cells [Fintype R] (hs : ∑ ω, μ ω = 1)
    (h : ∀ ρ, |cellCHSH μ r yA yB qA qB ρ| ≤ 2 * cellMass μ r ρ) : |chsh μ yA yB qA qB| ≤ 2 := by
  have hm : ∑ ρ, cellMass μ r ρ = 1 := by unfold cellMass; rw [← sum_cells r μ, hs]
  unfold chsh
  rw [sum_cells r]
  calc |∑ ρ, cellCHSH μ r yA yB qA qB ρ| ≤ ∑ ρ, |cellCHSH μ r yA yB qA qB ρ| :=
        Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ ρ, 2 * cellMass μ r ρ := Finset.sum_le_sum fun ρ _ => h ρ
    _ = 2 := by rw [← Finset.mul_sum, hm, mul_one]

/-- T-RS. Weights `μ` that do not depend on the settings ((xiv)), deterministic readouts, a record
map `r`: no-signalling and R-tab in every record cell give `|S_CHSH| ≤ 2` for all outcome functions
into `[-1, 1]`. -/
theorem trs_chsh_le_two [Fintype R] (hμ : ∀ ω, 0 ≤ μ ω) (hs : ∑ ω, μ ω = 1)
    (hNS : CellNS μ r yA yB) (hT : ∀ ρ, RTabCell μ r yA yB ρ) (hqA : ∀ a y, |qA a y| ≤ 1)
    (hqB : ∀ b y, |qB b y| ≤ 1) : |chsh μ yA yB qA qB| ≤ 2 :=
  chsh_le_of_cells μ r yA yB qA qB hs fun ρ =>
    cell_bound_rtab μ r yA yB qA qB hμ hNS ρ (hT ρ) hqA hqB

/-- N-NEC, direction 1. Under (xiv) and no-signalling in every record cell, `|S_CHSH| > 2` forces a
cell in which R-tab fails and a positive-weight state whose response table depends on the remote
setting. -/
theorem nnec_dir1 [Fintype R] (hμ : ∀ ω, 0 ≤ μ ω) (hs : ∑ ω, μ ω = 1) (hNS : CellNS μ r yA yB)
    (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) (h : 2 < |chsh μ yA yB qA qB|) :
    ∃ ρ, ¬ RTabCell μ r yA yB ρ ∧ ∃ ω, r ω = ρ ∧ μ ω ≠ 0 ∧ ¬ LocalAt yA yB ω := by
  by_contra hc
  push Not at hc
  refine absurd (chsh_le_of_cells μ r yA yB qA qB hs fun ρ => ?_) (not_le.mpr h)
  by_cases hT : RTabCell μ r yA yB ρ
  · exact cell_bound_rtab μ r yA yB qA qB hμ hNS ρ hT hqA hqB
  · exact cell_bound_local μ r yA yB qA qB hμ ρ (hc ρ hT) hqA hqB

/-- R-det and no-signalling in every cell make each positive-weight state's tables local. -/
theorem rdet_local (hμ : ∀ ω, 0 ≤ μ ω) (hD : RDet μ r yA yB) (hNS : CellNS μ r yA yB) (ω : Ω)
    (hω : μ ω ≠ 0) : LocalAt yA yB ω := by
  have hpos : 0 < μ ω := lt_of_le_of_ne (hμ ω) (Ne.symm hω)
  have pick : ∀ (P : Ω → Prop) [DecidablePred P], 0 < (∑ ω', if P ω' then μ ω' else 0) →
      ∃ ω', P ω' ∧ μ ω' ≠ 0 := by
    intro P _ hP
    obtain ⟨ω', _, hlt⟩ := Finset.exists_lt_of_sum_lt (f := fun _ => (0 : ℝ)) (by simpa using hP)
    by_cases hc : P ω'
    · simp only [hc, if_true] at hlt; exact ⟨ω', hc, ne_of_gt hlt⟩
    · simp [hc] at hlt
  have lower : ∀ (P : Ω → Prop) [DecidablePred P], P ω → μ ω ≤ ∑ ω', if P ω' then μ ω' else 0 := by
    intro P _ hP
    simpa [hP] using Finset.single_le_sum (f := fun ω' => if P ω' then μ ω' else 0)
      (fun ω' _ => by split_ifs <;> simp [hμ ω']) (Finset.mem_univ ω)
  constructor
  · intro a
    have h0 := lower (fun ω' => r ω' = r ω ∧ yA ω' a 0 = yA ω a 0) ⟨rfl, rfl⟩
    rw [hNS.1 (r ω) a (yA ω a 0)] at h0
    obtain ⟨ω', ⟨hr, hy⟩, hμ'⟩ := pick _ (lt_of_lt_of_le hpos h0)
    rw [← hy, (hD ω ω' hω hμ' hr.symm).1]
  · intro b
    have h0 := lower (fun ω' => r ω' = r ω ∧ yB ω' 0 b = yB ω 0 b) ⟨rfl, rfl⟩
    rw [hNS.2 (r ω) b (yB ω 0 b)] at h0
    obtain ⟨ω', ⟨hr, hy⟩, hμ'⟩ := pick _ (lt_of_lt_of_le hpos h0)
    rw [← hy, (hD ω ω' hω hμ' hr.symm).2]

/-- R-det and no-signalling in every record cell give `|S_CHSH| ≤ 2`, through NLREACH's
`lrc_chsh_le_two` with one component per state. -/
theorem rdet_chsh_le_two (hμ : ∀ ω, 0 ≤ μ ω) (hs : ∑ ω, μ ω = 1) (hD : RDet μ r yA yB)
    (hNS : CellNS μ r yA yB) (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) :
    |chsh μ yA yB qA qB| ≤ 2 := by
  let yA' : Rd Ω YA := fun ω a b => if μ ω = 0 then yA ω a 0 else yA ω a b
  let yB' : Rd Ω YB := fun ω a b => if μ ω = 0 then yB ω 0 b else yB ω a b
  have hL := rdet_local μ r yA yB hμ hD hNS
  have hA' : ∀ ω a, yA' ω a 0 = yA' ω a 1 := fun ω a => by
    by_cases h0 : μ ω = 0
    · simp [yA', h0]
    · simp only [yA', h0, if_false]; exact (hL ω h0).1 a
  have hB' : ∀ ω b, yB' ω 0 b = yB' ω 1 b := fun ω b => by
    by_cases h0 : μ ω = 0
    · simp [yB', h0]
    · simp only [yB', h0, if_false]; exact (hL ω h0).2 b
  have e : ∀ ω a b, μ ω * (qA a (yA' ω a b) * qB b (yB' ω a b)) =
      μ ω * (qA a (yA ω a b) * qB b (yB ω a b)) := fun ω a b => by
    by_cases h0 : μ ω = 0 <;> simp [yA', yB', h0]
  have hl := lrc_chsh_le_two μ hμ hs yA' yB' hA' hB' qA qB hqA hqB
  simp only [e] at hl
  unfold chsh chshTerm
  simp only [mul_add, mul_sub, Finset.sum_add_distrib, Finset.sum_sub_distrib]
  exact hl

/-- R-det implies R-tab in every cell. -/
theorem rdet_rtab (hD : RDet μ r yA yB) (ρ : R) : RTabCell μ r yA yB ρ := by
  intro τ σ
  have congr_cond : ∀ (P Q : Ω → Prop) [DecidablePred P] [DecidablePred Q],
      (∀ ω, r ω = ρ → μ ω ≠ 0 → (P ω ↔ Q ω)) →
      (∑ ω, if r ω = ρ ∧ P ω then μ ω else 0) = ∑ ω, if r ω = ρ ∧ Q ω then μ ω else 0 := by
    intro P Q _ _ hPQ
    refine Finset.sum_congr rfl fun ω _ => ?_
    by_cases hr : r ω = ρ
    · by_cases h0 : μ ω = 0
      · simp [h0]
      · simp [hr, hPQ ω hr h0]
    · simp [hr]
  have const : ∀ (c : Prop) [Decidable c],
      (∑ ω, if r ω = ρ ∧ c then μ ω else 0) = if c then cellMass μ r ρ else 0 := by
    intro c _; by_cases hc : c <;> simp [hc, cellMass]
  by_cases hex : ∃ ω₀, r ω₀ = ρ ∧ μ ω₀ ≠ 0
  · obtain ⟨ω₀, hr₀, h₀⟩ := hex
    have hs : ∀ ω, r ω = ρ → μ ω ≠ 0 → yA ω = yA ω₀ ∧ yB ω = yB ω₀ := fun ω hr h =>
      hD ω ω₀ h h₀ (hr.trans hr₀.symm)
    rw [congr_cond (fun ω => yA ω = τ ∧ yB ω = σ) (fun _ => yA ω₀ = τ ∧ yB ω₀ = σ)
        (fun ω hr h => by rw [(hs ω hr h).1, (hs ω hr h).2]),
      congr_cond (fun ω => yA ω = τ) (fun _ => yA ω₀ = τ) (fun ω hr h => by rw [(hs ω hr h).1]),
      congr_cond (fun ω => yB ω = σ) (fun _ => yB ω₀ = σ) (fun ω hr h => by rw [(hs ω hr h).2]),
      const, const, const]
    by_cases h1 : yA ω₀ = τ <;> by_cases h2 : yB ω₀ = σ <;> simp [h1, h2]
  · push Not at hex
    have zero : ∀ (P : Ω → Prop) [DecidablePred P], (∑ ω, if r ω = ρ ∧ P ω then μ ω else 0) = 0 :=
      fun P _ => Finset.sum_eq_zero fun ω _ => by
        by_cases h : r ω = ρ ∧ P ω
        · simp [h, hex ω h.1]
        · simp [h]
    have hm : cellMass μ r ρ = 0 := by simpa [cellMass] using zero (fun _ => True)
    rw [hm, zero (fun ω => yA ω = τ), zero (fun ω => yB ω = σ)]
    simp

end Abstract

/-! ## The lattice: record reach (L-REACH) and T-RP -/

section Lattice

variable {V G : Type} [DecidableEq V] [AddCommGroup G] (F : V → (V → G) → G) (A B : V)

/-- The state after `s` steps of ledger form (xiii). -/
def traj (x : V → G × G) (s : ℕ) : V → G × G := (upd F)^[s] x

theorem traj_succ (x : V → G × G) (s : ℕ) (i : V) :
    traj F x (s + 1) i = ((traj F x s i).2, F i (cur (traj F x s)) - (traj F x s i).1) := by
  simp only [traj, Function.iterate_succ_apply']; rfl

/-- R-pair for the states `x`, `x'`: if their complete non-wing histories over `t'' ≤ t` agree, so
do both wings' complete pairs at `t`. -/
def RPair (t : ℕ) (x x' : V → G × G) : Prop :=
  (∀ s ≤ t, ∀ i, i ≠ A → i ≠ B → traj F x s i = traj F x' s i) →
    traj F x t A = traj F x' t A ∧ traj F x t B = traj F x' t B

/-- L-REACH (semantic form). If a site `jA` outside the wings has a rule whose value, for fixed
non-wing inputs, determines `A`'s value, and a site `jB` outside the wings has a rule whose value,
for fixed non-wing inputs and `A`'s value, determines `B`'s value, then R-pair holds for every pair
of states at every `t ≥ 2`. No restriction on reads of a site's own value and no non-adjacency of
the wings is used. -/
theorem lreach (jA jB : V) (hjA : jA ≠ A ∧ jA ≠ B) (hjB : jB ≠ A ∧ jB ≠ B)
    (injA : ∀ c c' : V → G, (∀ i, i ≠ A → i ≠ B → c i = c' i) → F jA c = F jA c' → c A = c' A)
    (injB : ∀ c c' : V → G, (∀ i, i ≠ A → i ≠ B → c i = c' i) → c A = c' A →
      F jB c = F jB c' → c B = c' B)
    (n : ℕ) (x x' : V → G × G) : RPair F A B (n + 2) x x' := by
  intro h
  -- a rule's value at a non-wing site is read off the non-wing history
  have hF : ∀ s, s + 1 ≤ n + 2 → ∀ j, j ≠ A → j ≠ B →
      F j (cur (traj F x s)) = F j (cur (traj F x' s)) := by
    intro s hs j hA hB
    have h1 := congrArg Prod.snd (h (s + 1) hs j hA hB)
    rw [traj_succ, traj_succ, congrArg Prod.fst (h s (by omega) j hA hB)] at h1
    exact sub_left_inj.mp h1
  -- every current value at `s ≤ t - 1` is then reached
  have hcur : ∀ s, s + 1 ≤ n + 2 → cur (traj F x s) = cur (traj F x' s) := by
    intro s hs
    have hnw : ∀ i, i ≠ A → i ≠ B → cur (traj F x s) i = cur (traj F x' s) i := fun i hA hB =>
      congrArg Prod.snd (h s (by omega) i hA hB)
    have hAv := injA _ _ hnw (hF s hs jA hjA.1 hjA.2)
    have hBv := injB _ _ hnw hAv (hF s hs jB hjB.1 hjB.2)
    funext i
    by_cases hA : i = A
    · rw [hA]; exact hAv
    · by_cases hB : i = B
      · rw [hB]; exact hBv
      · exact hnw i hA hB
  have hwing : ∀ w, traj F x (n + 2) w = traj F x' (n + 2) w := by
    intro w
    rw [traj_succ F x (n + 1) w, traj_succ F x' (n + 1) w]
    have c1 := hcur (n + 1) le_rfl
    have p1 : (traj F x (n + 1) w).1 = (traj F x' (n + 1) w).1 := by
      rw [traj_succ F x n w, traj_succ F x' n w]; exact congrFun (hcur n (by omega)) w
    rw [c1, p1]
    exact Prod.ext (congrFun c1 w) rfl
  exact ⟨hwing A, hwing B⟩

/-- The syntactic criterion for the first wing: `jA` does not read `B`, and its rule is injective in
`A`'s value for fixed other inputs. -/
theorem injA_of_reads (nb : V → V → Prop) (hF : NbrReading nb F) (jA : V) (hB : ¬ nb jA B)
    (hinj : ∀ c, Function.Injective fun g => F jA (Function.update c A g)) (c c' : V → G)
    (hc : ∀ i, i ≠ A → i ≠ B → c i = c' i) (he : F jA c = F jA c') : c A = c' A := by
  have e1 : F jA c = F jA (Function.update c' A (c A)) := by
    refine hF jA c _ fun j hj => ?_
    by_cases hjA : j = A
    · subst hjA; simp
    · simp [Function.update_of_ne hjA, hc j hjA (fun h => hB (h ▸ hj))]
  exact hinj c' (show F jA (Function.update c' A (c A)) = F jA (Function.update c' A (c' A)) by
    rw [← e1, Function.update_eq_self, he])

/-- The syntactic criterion for the second wing: `jB`'s rule is injective in `B`'s value for fixed
other inputs (it may read `A`, which comes earlier in the order). -/
theorem injB_of_reads (nb : V → V → Prop) (hF : NbrReading nb F) (jB : V)
    (hinj : ∀ c, Function.Injective fun g => F jB (Function.update c B g)) (c c' : V → G)
    (hc : ∀ i, i ≠ A → i ≠ B → c i = c' i) (hA : c A = c' A) (he : F jB c = F jB c') : c B = c' B := by
  have e1 : F jB c = F jB (Function.update c' B (c B)) := by
    refine hF jB c _ fun j _ => ?_
    by_cases hjB : j = B
    · subst hjB; simp
    · by_cases hjA : j = A
      · subst hjA; simp [Function.update_of_ne hjB, hA]
      · simp [Function.update_of_ne hjB, hc j hjA hjB]
  exact hinj c' (show F jB (Function.update c' B (c B)) = F jB (Function.update c' B (c' B)) by
    rw [← e1, Function.update_eq_self, he])

/-- The reference rule of ledger item (xiii): `F_j(c) = Σ_{k ∈ N j} c_k`. -/
def sumRule (N : V → Finset V) : V → (V → G) → G := fun j c => ∑ k ∈ N j, c k

/-- L-REACH for the sum rule on any graph: `A` has a neighbour `jA` outside the wings with
`B ∉ N jA`, and `B` has a neighbour `jB` outside the wings. -/
theorem lreach_sum (N : V → Finset V) (jA jB : V) (hjA : jA ≠ A ∧ jA ≠ B) (hjB : jB ≠ A ∧ jB ≠ B)
    (hAin : A ∈ N jA) (hBout : B ∉ N jA) (hBin : B ∈ N jB) (n : ℕ) (x x' : V → G × G) :
    RPair (sumRule N) A B (n + 2) x x' := by
  have hnb : NbrReading (fun j k => k ∈ N j) (sumRule (G := G) N) :=
    fun _ _ _ h => Finset.sum_congr rfl fun k hk => h k hk
  have hinj : ∀ j w, w ∈ N j → ∀ c : V → G,
      Function.Injective fun g => sumRule N j (Function.update c w g) := fun j w hw c g g' h => by
    simp only [sumRule, Finset.sum_update_of_mem hw] at h
    exact add_right_cancel h
  exact lreach (sumRule N) A B jA jB hjA hjB
    (injA_of_reads _ A B _ hnb jA hBout (hinj jA A hAin))
    (injB_of_reads _ A B _ hnb jB (hinj jB B hBin)) n x x'

/-- `t ≥ 2` is needed, for every rule: at `t = 1`, changing `A`'s initial previous value leaves the
non-wing history over `t'' ≤ 1` unchanged and changes `A`'s pair at `t = 1`. -/
theorem rpair_fails_t1 (g : G) (hg : g ≠ 0) (x : V → G × G) :
    ¬ RPair F A B 1 x (Function.update x A ((x A).1 + g, (x A).2)) := by
  set x' := Function.update x A ((x A).1 + g, (x A).2) with hx'
  intro h
  have hc : cur x' = cur x := by
    funext i
    by_cases hi : i = A
    · subst hi; simp [cur, hx']
    · simp [cur, hx', Function.update_of_ne hi]
  have hhist : ∀ s ≤ 1, ∀ i, i ≠ A → i ≠ B → traj F x s i = traj F x' s i := by
    intro s hs i hA _
    have hx : x' i = x i := by simp [hx', Function.update_of_ne hA]
    interval_cases s
    · simp [traj, hx]
    · rw [show (1 : ℕ) = 0 + 1 from rfl, traj_succ F x 0 i, traj_succ F x' 0 i]
      simp only [traj, Function.iterate_zero, id, hx, hc]
  have := congrArg Prod.snd (h hhist).1
  rw [show (1 : ℕ) = 0 + 1 from rfl, traj_succ F x 0 A, traj_succ F x' 0 A] at this
  simp only [traj, Function.iterate_zero, id] at this
  rw [hc] at this
  simp only [hx', Function.update_self, sub_right_inj] at this
  exact hg (by simpa using this.symm)

variable [Fintype V] [Fintype G] [DecidableEq G]

/-- The complete non-wing history over `t'' ≤ t` (the wing entries are blanked). -/
def nwHist (t : ℕ) (x : V → G × G) : Fin (t + 1) → V → G × G :=
  fun s i => if i = A ∨ i = B then 0 else traj F x s i

/-- H-REACH: R-pair on the support of the law `μ`. -/
def HReach (t : ℕ) (μ : (V → G × G) → ℝ) : Prop := ∀ x x', μ x ≠ 0 → μ x' ≠ 0 → RPair F A B t x x'

/-- H-REACH gives R-det for every readout that is a function of the state at `t` and the
settings. -/
theorem hreach_rdet {YA YB : Type*} (t : ℕ) (μ : (V → G × G) → ℝ) (hR : HReach F A B t μ)
    (ψA : Rd (V → G × G) YA) (ψB : Rd (V → G × G) YB) :
    RDet μ (nwHist F A B t) (fun x => ψA (traj F x t)) (fun x => ψB (traj F x t)) := by
  intro x x' hx hx' hh
  have hs : ∀ s ≤ t, ∀ i, i ≠ A → i ≠ B → traj F x s i = traj F x' s i := fun s hs i hA hB => by
    simpa [nwHist, hA, hB] using congrFun (congrFun hh ⟨s, Nat.lt_succ_of_le hs⟩) i
  have hw := hR x x' hx hx' hs
  have heq : traj F x t = traj F x' t := by
    funext i
    by_cases hA : i = A
    · rw [hA]; exact hw.1
    · by_cases hB : i = B
      · rw [hB]; exact hw.2
      · exact hs t le_rfl i hA hB
  simp only [heq]; exact ⟨trivial, trivial⟩

/-- T-RP (general readouts). Finite `V` and `G`; any rule `F` of ledger form (xiii); any law `μ` of
the initial states that does not depend on the settings ((xiv)), arranged sets and pre-setting
heralds included; readouts that are deterministic functions of the state at the setting time `t`
and the settings (every run yields both outcomes). H-REACH and no-signalling in every cell of the
complete non-wing history over `t'' ≤ t` give `|S_CHSH| ≤ 2` for all outcome functions into
`[-1, 1]`. -/
theorem trp_general {YA YB : Type*} [DecidableEq YA] [DecidableEq YB] [Fintype YA] [Fintype YB]
    (t : ℕ) (μ : (V → G × G) → ℝ) (hμ : ∀ x, 0 ≤ μ x) (hs : ∑ x, μ x = 1)
    (hR : HReach F A B t μ) (ψA : Rd (V → G × G) YA) (ψB : Rd (V → G × G) YB)
    (hNS : CellNS μ (nwHist F A B t) (fun x => ψA (traj F x t)) (fun x => ψB (traj F x t)))
    (qA : Fin 2 → YA → ℝ) (qB : Fin 2 → YB → ℝ) (hqA : ∀ a y, |qA a y| ≤ 1)
    (hqB : ∀ b y, |qB b y| ≤ 1) :
    |chsh μ (fun x => ψA (traj F x t)) (fun x => ψB (traj F x t)) qA qB| ≤ 2 :=
  rdet_chsh_le_two μ (nwHist F A B t) _ _ qA qB hμ hs (hreach_rdet F A B t μ hR ψA ψB) hNS hqA hqB

/-- Kick settings at `t` on the wing pairs and the complete pair of the wing `w` after the common
delay `k`, as a function of the state at `t`. -/
def kickReadout (k : ℕ) (kA kB : G × G) (w : V) (z : V → G × G) (a b : Fin 2) : G × G :=
  traj F (z + (fun i => if i = A ∧ a = 1 then kA else 0) + fun i => if i = B ∧ b = 1 then kB else 0)
    k w

/-- T-RP as posed: kick settings on the wing pairs at `t`, complete readout pairs after a common
delay `k`. -/
theorem trp (t k : ℕ) (kA kB : G × G) (μ : (V → G × G) → ℝ) (hμ : ∀ x, 0 ≤ μ x)
    (hs : ∑ x, μ x = 1) (hR : HReach F A B t μ)
    (hNS : CellNS μ (nwHist F A B t) (fun x => kickReadout F A B k kA kB A (traj F x t))
      (fun x => kickReadout F A B k kA kB B (traj F x t)))
    (qA qB : Fin 2 → G × G → ℝ) (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) :
    |chsh μ (fun x => kickReadout F A B k kA kB A (traj F x t))
      (fun x => kickReadout F A B k kA kB B (traj F x t)) qA qB| ≤ 2 :=
  trp_general F A B t μ hμ hs hR _ _ hNS qA qB hqA hqB

/-- Corollary of L-REACH and T-RP for the reference sum rule on a finite graph in which `A` has a
neighbour `jA` outside the wings with `B ∉ N jA` and `B` has a neighbour `jB` outside the wings: at
every `t ≥ 2` and for every initial law, no-signalling in every cell of the complete non-wing
history gives `|S_CHSH| ≤ 2`. -/
theorem trp_sum (N : V → Finset V) (jA jB : V) (hjA : jA ≠ A ∧ jA ≠ B) (hjB : jB ≠ A ∧ jB ≠ B)
    (hAin : A ∈ N jA) (hBout : B ∉ N jA) (hBin : B ∈ N jB) (n k : ℕ) (kA kB : G × G)
    (μ : (V → G × G) → ℝ) (hμ : ∀ x, 0 ≤ μ x) (hs : ∑ x, μ x = 1)
    (hNS : CellNS μ (nwHist (sumRule N) A B (n + 2))
      (fun x => kickReadout (sumRule N) A B k kA kB A (traj (sumRule N) x (n + 2)))
      (fun x => kickReadout (sumRule N) A B k kA kB B (traj (sumRule N) x (n + 2))))
    (qA qB : Fin 2 → G × G → ℝ) (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) :
    |chsh μ (fun x => kickReadout (sumRule N) A B k kA kB A (traj (sumRule N) x (n + 2)))
      (fun x => kickReadout (sumRule N) A B k kA kB B (traj (sumRule N) x (n + 2))) qA qB| ≤ 2 :=
  trp (sumRule N) A B (n + 2) k kA kB μ hμ hs
    (fun x x' _ _ => lreach_sum A B N jA jB hjA hjB hAin hBout hBin n x x') hNS qA qB hqA hqB

end Lattice

/-! ## Uniform laws: counts and weights -/

section Counts

variable {Ω R YA YB : Type*} [Fintype Ω] [DecidableEq R] [DecidableEq YA] [DecidableEq YB]

theorem cast_ind (c : ℝ) (μ : Ω → ℕ) (P : Ω → Prop) [DecidablePred P] :
    (∑ ω, if P ω then c * (μ ω : ℝ) else 0) = c * ((∑ ω, if P ω then μ ω else 0 : ℕ) : ℝ) := by
  push_cast
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun ω _ => by split_ifs <;> simp

/-- Weights `c · μ`, `c ≠ 0` (a uniform law on a support given by counts `μ`), satisfy
no-signalling in every cell exactly when the counts do. -/
theorem cellNS_cast (c : ℝ) (hc : c ≠ 0) (μ : Ω → ℕ) (r : Ω → R) (yA : Rd Ω YA) (yB : Rd Ω YB) :
    CellNS (fun ω => c * (μ ω : ℝ)) r yA yB ↔ CellNS μ r yA yB := by
  unfold CellNS
  simp only [cast_ind, mul_right_inj' hc, Nat.cast_inj]

/-- The same for R-tab in a cell. -/
theorem rtabCell_cast (c : ℝ) (hc : c ≠ 0) (μ : Ω → ℕ) (r : Ω → R) (yA : Rd Ω YA) (yB : Rd Ω YB)
    (ρ : R) : RTabCell (fun ω => c * (μ ω : ℝ)) r yA yB ρ ↔ RTabCell μ r yA yB ρ := by
  unfold RTabCell cellMass
  simp only [cast_ind]
  refine forall_congr' fun τ => forall_congr' fun σ => ?_
  rw [show ∀ a b d e : ℝ, c * a * (c * b) = c * d * (c * e) ↔ a * b = d * e from fun a b d e => by
    constructor
    · intro h; exact mul_left_cancel₀ (mul_ne_zero hc hc) (by linear_combination h)
    · intro h; linear_combination c * c * h]
  exact_mod_cast Iff.rfl

/-- A record constant on the support: no-signalling of the law gives it in every cell. -/
theorem cellNS_of_const {K : Type*} [CommSemiring K] (μ : Ω → K) (r : Ω → R) (ρ₀ : R)
    (hc : ∀ ω, μ ω ≠ 0 → r ω = ρ₀) (yA : Rd Ω YA) (yB : Rd Ω YB)
    (hA : ∀ a y, (∑ ω, if yA ω a 0 = y then μ ω else 0) = ∑ ω, if yA ω a 1 = y then μ ω else 0)
    (hB : ∀ b y, (∑ ω, if yB ω 0 b = y then μ ω else 0) = ∑ ω, if yB ω 1 b = y then μ ω else 0) :
    CellNS μ r yA yB := by
  have red : ∀ ρ (P : Ω → Prop) [DecidablePred P], (∑ ω, if r ω = ρ ∧ P ω then μ ω else 0) =
      if ρ = ρ₀ then ∑ ω, if P ω then μ ω else 0 else 0 := by
    intro ρ P _
    split_ifs with hρ
    · exact Finset.sum_congr rfl fun ω _ => by
        by_cases h0 : μ ω = 0 <;> simp [h0, hc ω, hρ]
    · exact Finset.sum_eq_zero fun ω _ => by
        by_cases h0 : μ ω = 0 <;> simp [h0, hc ω, Ne.symm hρ]
  exact ⟨fun ρ a y => by rw [red, red, hA], fun ρ b y => by rw [red, red, hB]⟩

end Counts

/-! ## Sharpness witnesses -/

section Witness

set_option synthInstance.maxSize 1000

/-- Drop H-REACH: W (NLREACH), as counts on the sixteen arranged states (the herald-selected law). -/
def wMu (p : Z4 × Z4) : ℕ := if herald (x0 p.1 p.2) = true then 1 else 0

/-- `C`'s complete history over `t'' ≤ t = 1` (`C` is the whole non-wing region). -/
def wHist (p : Z4 × Z4) : (Z4 × Z4) × (Z4 × Z4) := (x0 p.1 p.2 2, upd FW (x0 p.1 p.2) 2)

def wY (kA kB : Z4 × Z4) (s : Fin 3) (p : Z4 × Z4) (a b : Fin 2) : Z4 × Z4 :=
  readout kA kB s a b (x0 p.1 p.2)

theorem w_history_constant :
    ∀ p : Z4 × Z4, herald (x0 p.1 p.2) = true → wHist p = ((0, 0), (0, 1)) := by decide

/-- W satisfies history-form H-REC-R for both kick pairs (CHSH 3 and 4: `w_chsh_three`,
`w_chsh_four`). -/
theorem w_history_ns :
    CellNS wMu wHist (wY (3, 1) (3, 1) 0) (wY (3, 1) (3, 1) 1) ∧
      CellNS wMu wHist (wY (0, 1) (0, 2) 0) (wY (0, 1) (0, 2) 1) := by
  have hc : ∀ p, wMu p ≠ 0 → wHist p = ((0, 0), (0, 1)) := fun p hp =>
    w_history_constant p (by by_contra h; simp [wMu, h] at hp)
  constructor <;> refine cellNS_of_const _ _ _ hc _ _ ?_ ?_ <;> decide

/-- W fails H-REACH: two selected states with the same history and different `A` pairs at `t`. -/
theorem w_rpair_fails : herald (x0 0 0) = true ∧ herald (x0 1 2) = true ∧
    ¬ RPair FW 0 1 1 (x0 0 0) (x0 1 2) := by
  refine ⟨by decide, by decide, fun h => ?_⟩
  have := congrArg Prod.fst (h (by decide)).1
  revert this; decide

/-- W fails R-tab in its history cell, for both kick pairs. -/
theorem w_rtab_fails :
    ¬ RTabCell wMu wHist (wY (3, 1) (3, 1) 0) (wY (3, 1) (3, 1) 1) ((0, 0), (0, 1)) ∧
      ¬ RTabCell wMu wHist (wY (0, 1) (0, 2) 0) (wY (0, 1) (0, 2) 1) ((0, 0), (0, 1)) := by
  constructor <;> intro h
  · have := h (wY (3, 1) (3, 1) 0 (0, 0)) (wY (3, 1) (3, 1) 1 (0, 0)); revert this; decide
  · have := h (wY (0, 1) (0, 2) 0 (0, 0)) (wY (0, 1) (0, 2) 1 (0, 0)); revert this; decide

/-- Drop history-form H-REC-R: R4 (NLREACH). On its support (the sixteen wing pairs) R-pair holds
at `t = 2`, and a cell of the complete non-wing history over `t'' ≤ 2` signals (CHSH 3:
`r4_chsh`). -/
def r4NW (z : StR) : (Z2 × Z2) × (Z2 × Z2) × (Z2 × Z2) × (Z2 × Z2) := (z 1, z 2, z 4, z 5)

def r4Hist (p : (Z2 × Z2) × (Z2 × Z2)) :=
  (r4NW (xR p), r4NW (upd FR (xR p)), r4NW (upd FR (upd FR (xR p))))

theorem r4_rpair : ∀ p q, r4Hist p = r4Hist q →
    upd FR (upd FR (xR p)) 0 = upd FR (upd FR (xR q)) 0 ∧
      upd FR (upd FR (xR p)) 3 = upd FR (upd FR (xR q)) 3 := by
  decide

theorem r4_history_signals : ¬ CellNS (fun _ => (1 : ℕ)) r4Hist (fun p a b => roR 0 a b (xR p))
    (fun p a b => roR 3 a b (xR p)) := by
  intro h
  have := h.1 (((0, 1), (0, 0), (1, 0), (0, 0)), ((1, 0), (0, 1), (0, 1), (0, 0)),
    ((0, 1), (1, 0), (1, 0), (0, 1))) 1 (0, 1)
  revert this; decide

/-- Outcomes `±1` as `(-1)^y`. -/
def sgn (y : Fin 2) : ℤ := if y = 0 then 1 else -1

/-- Drop (xiv): states `(λ, α)`, weights `[α = a]` (they depend on the setting `a`), `y_A = λ`,
`y_B = λ + α b`. Each readout depends on the state and the local setting only, both marginals are
uniform for every setting pair, and CHSH is `8 / 2 = 4`. -/
def mdW (a : Fin 2) (ω : Fin 2 × Fin 2) : ℕ := if ω.2 = a then 1 else 0

theorem md_witness :
    (∀ a y : Fin 2, (∑ ω : Fin 2 × Fin 2, if ω.1 = y then mdW a ω else 0) = 1) ∧
    (∀ a b y : Fin 2, (∑ ω : Fin 2 × Fin 2, if ω.1 + ω.2 * b = y then mdW a ω else 0) = 1) ∧
    (∑ a : Fin 2, ∑ b : Fin 2, (if a = 1 ∧ b = 1 then -1 else 1) *
      ∑ ω : Fin 2 × Fin 2, (mdW a ω : ℤ) * (sgn ω.1 * sgn (ω.1 + ω.2 * b))) = 8 := by
  decide

/-- Drop complete detection: `(λ, α, β)` uniform and independent of the settings; `A` registers
iff `a = α` and reads `λ`, `B` registers iff `b = β` and reads `λ + αβ`. On the coincidences each
wing's outcome is uniform for every setting pair, and CHSH is `8 / 2 = 4`. -/
theorem detection_witness :
    (∀ a b y : Fin 2, (∑ ω : Fin 2 × Fin 2 × Fin 2,
      if (ω.2.1 = a ∧ ω.2.2 = b) ∧ ω.1 = y then 1 else 0) = 1) ∧
    (∀ a b y : Fin 2, (∑ ω : Fin 2 × Fin 2 × Fin 2,
      if (ω.2.1 = a ∧ ω.2.2 = b) ∧ ω.1 + ω.2.1 * ω.2.2 = y then 1 else 0) = 1) ∧
    (∑ a : Fin 2, ∑ b : Fin 2, (if a = 1 ∧ b = 1 then -1 else 1) * ∑ ω : Fin 2 × Fin 2 × Fin 2,
      (if ω.2.1 = a ∧ ω.2.2 = b then sgn ω.1 * sgn (ω.1 + ω.2.1 * ω.2.2) else 0)) = 8 := by
  decide

/-- History form weakened to single-time cells (the pad of T-RP): records `r₁`, `r₂` at two
times, uniform; `y_A = r₁ + r₂`, `y_B = r₁ + r₂ + ab`. Every cell of `r₁` alone and of `r₂` alone
is no-signalling, R-det holds in the history cells `(r₁, r₂)`, a history cell signals, and CHSH is
`16 / 4 = 4`. -/
def padA (ω : Fin 2 × Fin 2) (_ _ : Fin 2) : Fin 2 := ω.1 + ω.2

def padB (ω : Fin 2 × Fin 2) (a b : Fin 2) : Fin 2 := ω.1 + ω.2 + a * b

theorem pad_witness :
    CellNS (fun _ => (1 : ℕ)) Prod.fst padA padB ∧ CellNS (fun _ => (1 : ℕ)) Prod.snd padA padB ∧
      RDet (fun _ => (1 : ℕ)) id padA padB ∧ ¬ CellNS (fun _ => (1 : ℕ)) id padA padB ∧
      (∑ a : Fin 2, ∑ b : Fin 2, (if a = 1 ∧ b = 1 then -1 else 1) *
        ∑ ω : Fin 2 × Fin 2, sgn (padA ω a b) * sgn (padB ω a b)) = 16 := by
  refine ⟨by unfold CellNS; decide, by unfold CellNS; decide, ?_, by unfold CellNS; decide,
    by decide⟩
  intro ω ω' _ _ h
  simp only [id] at h
  subst h; exact ⟨rfl, rfl⟩

/-- N-NEC, direction 2 fails: `u` uniform, `y_A = u + b`, `y_B = u`. No-signalling holds, R-tab
fails and `A`'s table depends on the remote setting, yet `|S_CHSH| ≤ 2` for all outcome functions
into `[-1, 1]`. -/
def nA (u : Fin 2) (_ b : Fin 2) : Fin 2 := u + b

def nB (u : Fin 2) (_ _ : Fin 2) : Fin 2 := u

theorem nnec_dir2_fails :
    CellNS (fun _ => (1 : ℕ)) (fun _ => ()) nA nB ∧
      ¬ RTabCell (fun _ => (1 : ℕ)) (fun _ => ()) nA nB () ∧ (∃ u, ¬ LocalAt nA nB u) ∧
      ∀ (qA qB : Fin 2 → Fin 2 → ℝ), (∀ a y, |qA a y| ≤ 1) → (∀ b y, |qB b y| ≤ 1) →
        |chsh (fun _ => (1 / 2 : ℝ)) nA nB qA qB| ≤ 2 := by
  refine ⟨by unfold CellNS; decide, fun h => ?_, ⟨0, fun h => ?_⟩, fun qA qB hqA hqB => ?_⟩
  · have := h (nA 0) (nB 1); revert this; decide
  · have := h.1 0; revert this; decide
  · have h0 := chsh_pointwise (hqA 0 0) (hqA 1 0) (hqB 0 0) (hqB 1 1)
    have h1 := chsh_pointwise (hqA 0 1) (hqA 1 1) (hqB 0 1) (hqB 1 0)
    have e : chsh (fun _ => (1 / 2 : ℝ)) nA nB qA qB =
        ((qA 0 0 * qB 0 0 + qA 0 0 * qB 1 1 + qA 1 0 * qB 0 0 - qA 1 0 * qB 1 1)
          + (qA 0 1 * qB 0 1 + qA 0 1 * qB 1 0 + qA 1 1 * qB 0 1 - qA 1 1 * qB 1 0)) / 2 := by
      simp only [chsh, chshTerm, nA, nB, Fin.sum_univ_two]
      have e1 : (0 : Fin 2) + 1 = 1 := rfl
      have e2 : (1 : Fin 2) + 1 = 0 := rfl
      simp only [add_zero, e1, e2]
      ring
    rw [e, abs_div, abs_two, div_le_iff₀ two_pos]
    rw [abs_le] at h0 h1 ⊢
    constructor <;> linarith [h0.1, h0.2, h1.1, h1.2]

end Witness

end ReachNS1060

#print axioms ReachNS1060.trs_chsh_le_two
#print axioms ReachNS1060.nnec_dir1
#print axioms ReachNS1060.rdet_chsh_le_two
#print axioms ReachNS1060.rdet_rtab
#print axioms ReachNS1060.lreach
#print axioms ReachNS1060.injA_of_reads
#print axioms ReachNS1060.injB_of_reads
#print axioms ReachNS1060.lreach_sum
#print axioms ReachNS1060.rpair_fails_t1
#print axioms ReachNS1060.trp_general
#print axioms ReachNS1060.trp
#print axioms ReachNS1060.trp_sum
#print axioms ReachNS1060.cellNS_cast
#print axioms ReachNS1060.rtabCell_cast
#print axioms ReachNS1060.w_history_ns
#print axioms ReachNS1060.w_rpair_fails
#print axioms ReachNS1060.w_rtab_fails
#print axioms ReachNS1060.r4_rpair
#print axioms ReachNS1060.r4_history_signals
#print axioms ReachNS1060.md_witness
#print axioms ReachNS1060.detection_witness
#print axioms ReachNS1060.pad_witness
#print axioms ReachNS1060.nnec_dir2_fails
