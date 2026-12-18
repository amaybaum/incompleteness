import Views

/-!
# Two physical starts

The first witness has seven nonzero stock values. Both use zero for every
opposite-sector position. The exact reads include the intervening lag cuts.
-/

namespace A3

def cH : Cal
  | .b_h1 => -1
  | .a_h2 => 1
  | .b_H => -1
  | .a_R => -1
  | .b_F => -1
  | .b_d2 => 2
  | .b_d4 => -2
  | _ => 0

def cU : Cal := fun _ => 0

theorem extract_H : extract cH = ⟨1, 0, -1, 0, 1, 0, 2, 2, 0⟩ := rfl
theorem extract_U : extract cU = ⟨0, 0, 0, 0, 0, 0, 0, 0, 0⟩ := rfl

theorem H_codes : ∀ x, (extract cH).j x = 4 + 3 * g (g (x + 1) + 1) ∧
    (extract cH).H₇ x = g (x + 1) + 1 := by
  rw [extract_H]
  decide

theorem U_codes : ∀ x, (extract cU).j x = -g x ∧ (extract cU).H₇ x = 0 ∧
    (extract cU).A x = 0 ∧ (extract cU).B x = 0 := by
  rw [extract_U]
  decide

theorem U_actuator (x y : K) : cur cU .F 7 x y = -y := by
  have tail : ∀ y, η cU y = -g y := by decide
  have d : (extract cU).D = 0 := rfl
  have cancel : ∀ a b : K, a + b - a = b := by decide
  rw [cur_F7_raw, Nine.raw, (U_codes x).2.2.1, (U_codes x).2.2.2, tail, d]
  simp only [zero_add, sub_zero, g_g, cancel, g_neg]

theorem archive_to_six (c : Cal) (hj : Bij (extract c).j) :
    ∀ t, 3 ≤ t → t ≤ 6 → R c .H t X := by
  intro t lo hi
  have e : t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 := by omega
  rcases e with (rfl | rfl | rfl | rfl)
  · exact (first_reads c).2.1
  · exact (R_H4_iff c).mpr (extract c).h_bij
  · exact (R_H5_iff c).mpr hj
  · exact (R_H6_iff c).mpr hj

theorem t3 : H cH := by
  refine ⟨first_reads cH, ?_⟩
  intro t lo hi
  by_cases ht : t = 7
  · rw [ht, R_H7_iff]
    apply bij_of_inj
    intro x y
    rw [(H_codes x).2, (H_codes y).2, add_right, g_eq_iff, add_right]
    exact id
  · apply archive_to_six cH _ t lo (by omega)
    apply bij_of_inj
    intro x y
    have scalar : ∀ a b : K, 3 * a = 3 * b ↔ a = b := by decide
    rw [(H_codes x).1, (H_codes y).1, add_left, scalar, g_eq_iff, add_right,
      g_eq_iff, add_right]
    exact id

theorem t4 : U cU := by
  refine ⟨first_reads cU, ignorant_Y cU, fun p => -p.1, ?_⟩
  intro x y
  change -cur cU .F 7 x y = y
  rw [U_actuator]
  exact (by decide : ∀ a : K, - -a = a) y

theorem U_archive_to_six : ∀ t, 3 ≤ t → t ≤ 6 → R cU .H t X := by
  apply archive_to_six
  apply bij_of_inj
  intro x y
  have scalar : ∀ a b : K, -a = -b ↔ a = b := by decide
  rw [(U_codes x).1, (U_codes y).1, scalar, g_eq_iff]
  exact id

private theorem zero_trace (t : Nat) : trace cU 0 0 t = fun _ => (0, 0) := by
  induction t with
  | zero => funext i; cases i <;> rfl
  | succ t ih =>
    rw [trace, ih]
    funext i
    cases i <;> rfl

private theorem zero_lags (x y : K) :
    (V cH .F 7 x y).2 = 0 ∧ (V cU .H 7 x y).2 = 0 := by
  have init : Agree true (initial cH x y) (initial cU 0 0) := by
    constructor <;> intro i <;> cases i <;> intro hi <;> first | rfl | contradiction
  have hf := (agree_trace _ _ _ _ _ _ _ init 7).2 .F rfl
  have hh := (opposite cU x y 0 0 7).2 .H rfl
  rw [zero_trace] at hf hh
  exact ⟨hf, hh⟩

theorem H_collision :
    V cH .F 7 0 1 = (0, 0) ∧ V cH .F 7 1 0 = (0, 0) := by
  have eq : cur cH .F 7 0 1 = 0 ∧ cur cH .F 7 1 0 = 0 := by
    rw [cur_F7_raw, cur_F7_raw, extract_H]
    decide
  exact ⟨Prod.ext eq.1 (zero_lags _ _).1, Prod.ext eq.2 (zero_lags _ _).1⟩

theorem U_collision :
    V cU .H 7 0 0 = (0, 0) ∧ V cU .H 7 1 0 = (0, 0) := by
  have eq : ∀ x, cur cU .H 7 x 0 = 0 :=
    fun x => (cur_H7 cU x 0).trans (U_codes x).2.1
  exact ⟨Prod.ext (eq 0) (zero_lags _ _).2, Prod.ext (eq 1) (zero_lags _ _).2⟩

theorem H_not_U : ¬ U cH := by
  intro u
  have same := H_collision.1.trans H_collision.2.symm
  exact (by decide : (1 : K) ≠ 0) ((R_iff _ _ _ _).mp u.2.2 0 1 1 0 same)

theorem U_no_archive : ¬ R cU .H 7 X := by
  intro r
  have same := U_collision.1.trans U_collision.2.symm
  exact (by decide : (0 : K) ≠ 1) ((R_iff _ _ _ _).mp r 0 0 1 0 same)

theorem U_not_H : ¬ H cU := fun h => U_no_archive (h.2 7 (by decide) (by decide))

#print axioms extract_H
#print axioms extract_U
#print axioms H_codes
#print axioms U_codes
#print axioms U_actuator
#print axioms archive_to_six
#print axioms t3
#print axioms t4
#print axioms U_archive_to_six
#print axioms zero_trace
#print axioms zero_lags
#print axioms H_collision
#print axioms U_collision
#print axioms H_not_U
#print axioms U_no_archive
#print axioms U_not_H

end A3
