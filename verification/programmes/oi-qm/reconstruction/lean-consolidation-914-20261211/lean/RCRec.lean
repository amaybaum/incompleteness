import PostQMS2

/-!
# RC-REC in the kernel (L2)

The RC-REC result (#914): in B1's own arrangement and update (`PostQMS2`), the masking bit `ω` is
copied at `t = 1`, before the settings, into the five non-wing neighbours of `P` (and into `A`);
for every setting-independent law of `ω` in a record cell, `B`'s readout at local setting `1` moves
with `A`'s setting by `2 ν(0) - 1`; and in each cell of the `t = 1` record at `(8, 1, 0)` the signal
is `±1` and `B`'s readout determines `a`.

What is certified is the finite evaluation and the algebra. That a pre-setting record cell at a
non-wing site is a legitimate conditioning event for no-signalling (H-REC-R, or the owner's
complete-record criterion), that cell weights do not depend on the settings ((xiv)), and B1's
arrangement itself are hypotheses of the reading, not of these theorems. Arrangement-relative; no
physical Bell claim. No premise is adopted.
-/

namespace RCRec

open PostQMS21060

set_option autoImplicit false

/-- The six neighbours of `P = (8, 0, 0)` on the side-9 torus; `A = (0, 0, 0)` is one of them. -/
def nbrsP : Finset Site := {(7, 0, 0), (0, 0, 0), (8, 1, 0), (8, 8, 0), (8, 0, 1), (8, 0, 8)}

/-- The five non-wing neighbours of `P`. -/
def recSites : Finset Site := nbrsP.erase siteA

theorem recSites_eq : recSites = {(7, 0, 0), (8, 1, 0), (8, 8, 0), (8, 0, 1), (8, 0, 8)} := by
  decide

theorem siteA_mem_nbrsP : siteA ∈ nbrsP := by decide

theorem siteB_not_mem_nbrsP : siteB ∉ nbrsP := by decide

/-- One step from the arranged state, at every site. -/
theorem b1_step_one (ω : Fin 2) (i : Site) :
    updT hB1 (x0 (hv ω)) i =
      if i = siteP then ((hv ω).2, 2)
      else if i ∈ nbrsP then (0, hB1 (hv ω).2) else (0, 0) := by
  revert ω i
  decide +kernel

/-- The record decoder on the current value: `0 ↦ 0`, otherwise `1`. -/
def dec (c : Q3) : Fin 2 := if c = 0 then 0 else 1

/-- Masking-bit propagation: each neighbour of `P` (the five non-wing ones and `A`) holds `ω` at
`t = 1`, exactly decoded by `dec`. -/
theorem b1_records_omega (ω : Fin 2) (n : Site) (hn : n ∈ nbrsP) :
    (updT hB1 (x0 (hv ω)) n).2 = (if ω = 0 then 0 else 2) ∧
    dec ((updT hB1 (x0 (hv ω)) n).2) = ω := by
  have hP : n ≠ siteP := by
    intro h; subst h; exact absurd hn (by decide)
  rw [b1_step_one, if_neg hP, if_pos hn]
  fin_cases ω <;> decide

/-- `B`'s response at local setting `1`: `β = 1` (readout `(0, 1)`) exactly when `ω = a`. -/
theorem b1_beta (ω a : Fin 2) : yB ω a 1 = (0, 1) ↔ ω = a := by
  obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, b11, -, b13⟩ := b1_table
  fin_cases ω <;> fin_cases a <;> simp_all

/-- The record-conditioned signal: for every law `ν` of `ω` (the setting-independent law in a
record cell), `B`'s marginal of `(0, 1)` at local setting `1` moves with `A`'s setting by
`2 ν(0) - 1`. -/
theorem b1_sig_formula (ν : Fin 2 → ℝ) (hν : PostQM1060.IsLaw ν) :
    PostQM1060.margB ν yB 0 1 (0, 1) - PostQM1060.margB ν yB 1 1 (0, 1) = 2 * ν 0 - 1 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, b11, -, b13⟩ := b1_table
  have hs : ν 0 + ν 1 = 1 := by simpa [Fin.sum_univ_two] using hν.2
  simp only [PostQM1060.margB, Fin.sum_univ_two, b01, b03, b11, b13]
  norm_num
  linarith

/-- The `t = 1` record at `(8, 1, 0)`: its current value. -/
def rec810 (ω : Fin 2) : Q3 := (updT hB1 (x0 (hv ω)) (8, 1, 0)).2

/-- `μB1` conditioned on the record value `c` at `(8, 1, 0)`. -/
noncomputable def cellLaw (c : Q3) : Fin 2 → ℝ :=
  fun ω => μB1 ω * (if rec810 ω = c then 1 else 0) /
    ∑ ω', μB1 ω' * (if rec810 ω' = c then 1 else 0)

theorem rec810_val (ω : Fin 2) : rec810 ω = if ω = 0 then 0 else 2 :=
  (b1_records_omega ω (8, 1, 0) (by decide)).1

theorem q3_two_ne_zero : (2 : Q3) ≠ 0 := by decide
theorem q3_zero_ne_two : (0 : Q3) ≠ 2 := by decide
theorem dec_zero : dec 0 = 0 := by decide
theorem dec_two : dec 2 = 1 := by decide

/-- In each nonempty cell the conditional law is the point mass at `ω = dec c`. -/
theorem cellLaw_eq (c : Q3) (hc : c = 0 ∨ c = 2) (ω : Fin 2) :
    cellLaw c ω = if ω = dec c then 1 else 0 := by
  rcases hc with rfl | rfl <;> fin_cases ω <;>
    simp [cellLaw, rec810_val, μB1, dec_zero, dec_two, Fin.sum_univ_two, q3_two_ne_zero,
      q3_zero_ne_two]

/-- Per-cell exposure: in each cell of the `(8, 1, 0)` record the conditional law is a law, the
signal of `B`'s readout `(0, 1)` at local setting `1` is `+1` (cell `c = 0`) or `-1` (cell
`c = 2`), and on the cell's support `B`'s readout at local setting `1` determines `a`. -/
theorem b1_cell_exposure (c : Q3) (hc : c = 0 ∨ c = 2) :
    PostQM1060.IsLaw (cellLaw c) ∧
    PostQM1060.margB (cellLaw c) yB 0 1 (0, 1) - PostQM1060.margB (cellLaw c) yB 1 1 (0, 1)
      = (if c = 0 then 1 else -1) ∧
    ∀ ω, cellLaw c ω ≠ 0 → ∀ a a' : Fin 2, yB ω a 1 = yB ω a' 1 → a = a' := by
  have hL : PostQM1060.IsLaw (cellLaw c) := by
    refine ⟨fun ω => by rw [cellLaw_eq c hc]; split_ifs <;> norm_num, ?_⟩
    rw [Fin.sum_univ_two, cellLaw_eq c hc, cellLaw_eq c hc]
    rcases hc with rfl | rfl <;> simp [dec_zero, dec_two]
  refine ⟨hL, ?_, ?_⟩
  · rw [b1_sig_formula _ hL, cellLaw_eq c hc]
    rcases hc with rfl | rfl <;> norm_num [dec_zero, dec_two, q3_two_ne_zero]
  · intro ω _ a a' h
    obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, b11, -, b13⟩ := b1_table
    fin_cases ω <;> fin_cases a <;> fin_cases a' <;> simp_all

theorem recSites_card : recSites.card = 5 := by decide

/-- The five non-wing neighbours of `P` hold `ω` at `t = 1`. -/
theorem b1_records_omega_recSites (ω : Fin 2) (n : Site) (hn : n ∈ recSites) :
    dec ((updT hB1 (x0 (hv ω)) n).2) = ω :=
  (b1_records_omega ω n (Finset.mem_of_mem_erase hn)).2

/-- Pointwise form: `P(β = 1 | a) = ν(a)` for every law of `ω`. -/
theorem b1_sig_pointwise (ν : Fin 2 → ℝ) (a : Fin 2) :
    PostQM1060.margB ν yB a 1 (0, 1) = ν a := by
  obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, b11, -, b13⟩ := b1_table
  fin_cases a <;> simp [PostQM1060.margB, Fin.sum_univ_two, b01, b03, b11, b13]

/-- The record at `(8, 1, 0)` together with `B`'s readout at local setting `1` determines `a`. -/
theorem b1_record_readout_decodes :
    ∃ d : Q3 → Q3 × Q3 → Fin 2, ∀ ω a : Fin 2, d (rec810 ω) (yB ω a 1) = a := by
  obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, b11, -, b13⟩ := b1_table
  refine ⟨fun c y => if y = (0, 1) then dec c else 1 - dec c, fun ω a => ?_⟩
  fin_cases ω <;> fin_cases a <;>
    simp [rec810_val, b01, b03, b11, b13, dec_zero, dec_two]

/-! ### Controls -/

/-- Countercontrol: `B`'s own site holds `(0, 0)` at `t = 1` for both values of `ω`, so its record
cell is the whole law and carries no signal (`b1_ns`): exposure is not automatic at every site. -/
theorem b1_wing_record_blind (ω : Fin 2) : updT hB1 (x0 (hv ω)) siteB = (0, 0) := by
  rw [b1_step_one, if_neg (by decide), if_neg siteB_not_mem_nbrsP]

/-- Countercontrol: `B`'s readout at local setting `1` alone does not determine `a` on the pooled
support, so the record is needed in `b1_record_readout_decodes`. -/
theorem b1_readout_alone_blind : yB 0 0 1 = yB 1 1 1 := by
  obtain ⟨-, -, -, -, -, -, -, -, -, b01, -, b03, -, b11, -, b13⟩ := b1_table
  rw [b01, b13]

theorem b1_wing_cell_no_signal (b : Fin 2) (y : Q3 × Q3) :
    PostQM1060.margB μB1 yB 0 b y = PostQM1060.margB μB1 yB 1 b y :=
  b1_ns.2 b y

/-- Supporting fact from the source (§2, "A: local"), not a control: `A`'s readout does not
depend on `b` for either `ω`. -/
theorem b1_A_local (ω a : Fin 2) : yA ω a 0 = yA ω a 1 := by
  obtain ⟨a00, a01, a02, a03, a10, a11, a12, a13, -⟩ := b1_table
  fin_cases ω <;> fin_cases a <;> simp_all

end RCRec

#print axioms RCRec.recSites_eq
#print axioms RCRec.b1_step_one
#print axioms RCRec.b1_records_omega
#print axioms RCRec.b1_beta
#print axioms RCRec.b1_sig_formula
#print axioms RCRec.cellLaw_eq
#print axioms RCRec.b1_cell_exposure
#print axioms RCRec.recSites_card
#print axioms RCRec.b1_records_omega_recSites
#print axioms RCRec.b1_sig_pointwise
#print axioms RCRec.b1_record_readout_decodes
#print axioms RCRec.b1_readout_alone_blind
#print axioms RCRec.b1_wing_record_blind
#print axioms RCRec.b1_wing_cell_no_signal
#print axioms RCRec.b1_A_local
