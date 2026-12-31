import Witness

/-! # Exact minimax error on the original five coordinates only -/
namespace Records.Source
open Std Lean.Grind Classical Setting
noncomputable section
variable {X K : Type} [Field K] [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K]
  [OrderedRing K] (S : Source X K)

theorem gate_masses (cal : S.Calibrated) :
    S.prob south S.gate = 43/480 ∧ ∀ side, S.prob (along K side) S.gate = 29/480 := by
  have i := S.wedge_ok (4/5) (3/5)
  have o := S.wedge_ok (12/13) (5/13)
  have eq (s : Vec K) : S.prob s S.gate =
      (69/1920)*S.prob s (S.wedge (4/5) (3/5)) +
      (949/1920)*(S.prob s (S.wedge (12/13) (5/13)) - S.prob s (S.wedge (4/5) (3/5))) := by
    unfold gate
    rw [S.prob_add _ (S.m.smul _ i) (S.m.smul _ (S.m.sub o i)), S.prob_scale _ _ i,
        S.prob_scale _ _ (S.m.sub o i), S.prob_sub _ o i]
  constructor
  · rw [eq, S.south_wedge cal (by grind) (by grind) (by grind),
        S.south_wedge cal (by grind) (by grind) (by grind)]
    grind
  · intro side
    rw [eq]
    have := S.along_wedge cal (a := 4/5) (b := 3/5) (by grind) side
    have := S.along_wedge cal (a := 12/13) (b := 5/13) (by grind) side
    grind

theorem paid_masses (cal : S.Calibrated) (side : Bool) :
    S.prob (cut (12/13) (5/13) side) (S.paid side) = 113/6240 := by
  rw [S.paid_transfer, (S.gate_masses cal).2 side, S.paid_formula]
  have i := S.slice_ok (4/5) (3/5) side
  have o := S.slice_ok (12/13) (5/13) side
  rw [S.prob_add _ (S.m.smul _ i) (S.m.smul _ (S.m.sub o i)), S.prob_scale _ _ i,
      S.prob_scale _ _ (S.m.sub o i), S.prob_sub _ o i]
  have := S.south_slice cal (a := 4/5) (b := 3/5) (by grind) (by grind) (by grind) side
  have := S.south_slice cal (a := 12/13) (b := 5/13) (by grind) (by grind) (by grind) side
  grind

theorem recorded (cal : S.Calibrated) :
    S.five S.attainer (12/13) (5/13) = ⟨113/6240,113/6240,29/480,29/480,43/480⟩ := by
  obtain ⟨q,r⟩ := S.gate_masses cal
  unfold five
  congr 1
  · exact S.paid_masses cal true
  · exact S.paid_masses cal false
  · exact r true
  · exact r false

theorem attained (cal : S.Calibrated) :
    (S.five S.attainer (12/13) (5/13)).within (required (12/13) (5/13)) (1/96) := by
  rw [S.recorded cal, reference]
  simp only [Five.within]
  grind [magnitude]

theorem sharp (cal : S.Calibrated) (e : K) :
    (∃ k : Kernel S.m, (S.five k (12/13) (5/13)).within (required (12/13) (5/13)) e) ↔
      1/96 ≤ e := by
  constructor
  · rintro ⟨k,h⟩
    exact S.lower96 k h
  · intro h
    refine ⟨S.attainer,?_⟩
    have got := S.attained cal
    unfold Five.within at *
    grind

/-- A different cell sum exposes the scope of this optimum. -/
theorem missed_marginal (cal : S.Calibrated) :
    S.prob east (S.attainer.p path true true) + S.prob east S.attainer.q = 29/480 ∧
    target (4/5 : K) (3/5) east path true true + target (4/5 : K) (3/5) east path true false = 2 := by
  constructor
  · change S.prob east (fun _ => 0) + S.prob east S.gate = 29/480
    rw [S.prob_const east_unit, show (0 : K) + S.prob east S.gate = S.prob east S.gate by grind]
    exact (S.gate_masses cal).2 true
  · simp only [target, east, sign, Bool.false_eq_true, ↓reduceIte]
    grind
end
end Records.Source

#print axioms Records.Source.gate_masses
#print axioms Records.Source.paid_masses
#print axioms Records.Source.recorded
#print axioms Records.Source.attained
#print axioms Records.Source.sharp
#print axioms Records.Source.missed_marginal
