import Views

/-!
# From physical starts to the port equations

All trace equalities below quantify over both labels. No representative
calibration is substituted for the original one. The single change of
second-label coordinate for a calibration works for every first label.
-/

namespace A3

section Trace

variable (c : Cal) (x y : K)

theorem cur_w : cur c .H 1 x y = (extract c).w := rfl
theorem cur_z : cur c .F 1 x y = (extract c).z := rfl
theorem cur_C : cur c .R 2 x y = (extract c).C := rfl
theorem cur_d : cur c .d1 2 x y = (extract c).d := rfl
theorem cur_D : cur c .d2 3 x y = (extract c).D := rfl
theorem cur_η : cur c .d3 4 x y = η c y := rfl
theorem cur_e : cur c .d1 4 x y = (extract c).e x := rfl

theorem cur_r : cur c .h1 1 x y = (extract c).r x := rfl
theorem cur_s : cur c .f1 1 x y = (extract c).s x := rfl
theorem cur_V₂ : cur c .S 2 x y = (extract c).V₂ x := rfl
theorem cur_P₂ : cur c .h2 2 x y = (extract c).P₂ x := rfl
theorem cur_Q₂ : cur c .f2 2 x y = (extract c).Q₂ x := rfl
theorem cur_α : cur c .h1 3 x y = (extract c).α x := rfl
theorem cur_β : cur c .f1 3 x y = (extract c).β x := rfl
theorem cur_L : cur c .h2 4 x y = (extract c).L x := rfl
theorem cur_M : cur c .f2 4 x y = (extract c).M x := rfl
theorem cur_T : cur c .R 4 x y = (extract c).T x := rfl
theorem cur_Z : cur c .S 4 x y = (extract c).Z x := rfl
theorem cur_γ : cur c .h1 5 x y = (extract c).γ x := rfl
theorem cur_δ : cur c .f1 5 x y = (extract c).δ x := rfl
theorem cur_R₆ : cur c .R 6 x y = (extract c).R₆ x := rfl
theorem cur_A : cur c .f2 6 x y + cur c .R 6 x y = (extract c).A x := rfl

theorem cur_F7 : cur c .F 7 x y = (extract c).F₇ x (η c y) := by
  have swap : ∀ a b d : K, a + (b - d) = a - d + b := by decide
  rw [cur_F7_raw, Nine.raw, swap, swap, Nine.F₇]

end Trace

theorem Nine.e_bij (n : Nine) : Bij n.e := by
  apply bij_of_inj
  intro x x' he
  apply n.f_bij.1
  simpa only [Nine.e, sub_right, g_eq_iff, add_right] using he

theorem eta_bij (c : Cal) : Bij (η c) := by
  apply bij_of_inj
  intro y y' he
  simpa only [η, sub_right, g_eq_iff, add_left, sub_left] using he

/-- The quantifier over t is independent of x, as the coordinate t = η(c,y)
    is bijective at fixed c and does not use x. -/
theorem U_iff (c : Cal) :
    U c ↔ ∃ l : K → K, Bij l ∧ ∀ x t, (extract c).F₇ x t = l t := by
  have rr := R_iff_slot c .F 7 Y' (fun z => ⟨0, z, rfl⟩)
  constructor
  · intro hu
    obtain ⟨l, hl, h⟩ := rr.mp hu.2.2
    have eq (x y : K) : (extract c).F₇ x (η c y) = l y :=
      (cur_F7 c x y).symm.trans (h x y)
    refine ⟨(extract c).F₇ 0, bij_of_inj ?_, ?_⟩
    · intro a b
      obtain ⟨y, rfl⟩ := (eta_bij c).2 a
      obtain ⟨y', rfl⟩ := (eta_bij c).2 b
      intro he
      rw [eq, eq] at he
      exact congrArg _ (hl.1 he)
    · intro x t
      obtain ⟨y, rfl⟩ := (eta_bij c).2 t
      rw [eq, eq]
  · rintro ⟨l, hl, h⟩
    refine ⟨first_reads c, ignorant_Y c, rr.mpr ⟨fun y => l (η c y), bij_of_inj ?_, ?_⟩⟩
    · intro y y' he
      exact (eta_bij c).1 (hl.1 he)
    · intro x y
      exact (cur_F7 c x y).trans (h _ _)

theorem H_iff (c : Cal) :
    H c ↔ Bij (extract c).j ∧ Bij (extract c).H₇ := by
  constructor
  · intro h
    exact ⟨(R_H5_iff c).mp (h.2 5 (by decide) (by decide)),
      (R_H7_iff c).mp (h.2 7 (by decide) (by decide))⟩
  · rintro ⟨hj, hf⟩
    refine ⟨first_reads c, ?_⟩
    intro t lo hi
    have cuts : t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 ∨ t = 7 := by omega
    rcases cuts with (rfl | rfl | rfl | rfl | rfl)
    · exact (first_reads c).2.1
    · exact (R_H4_iff c).mpr (extract c).h_bij
    · exact (R_H5_iff c).mpr hj
    · exact (R_H6_iff c).mpr hj
    · exact (R_H7_iff c).mpr hf

/-- Explicit inverse relabelings for any two physical starts with
    the same nine coordinates. The earlier prefix values may differ. -/
theorem relabel (c c' : Cal) (he : extract c = extract c') :
    ∃ r s : K → K, (∀ y, s (r y) = y) ∧ (∀ y, r (s y) = y) ∧
      (∀ y, η c' (r y) = η c y) ∧
      ∀ x y, cur c' .F 7 x (r y) = cur c .F 7 x y := by
  let r := fun y => ((eta_bij c').2 (η c y)).choose
  let s := fun y => ((eta_bij c).2 (η c' y)).choose
  have hr (y) : η c' (r y) = η c y := ((eta_bij c').2 _).choose_spec
  have hs (y) : η c (s y) = η c' y := ((eta_bij c).2 _).choose_spec
  refine ⟨r, s, ?_, ?_, hr, ?_⟩
  · exact fun y => (eta_bij c).1 ((hs _).trans (hr y))
  · exact fun y => (eta_bij c').1 ((hr _).trans (hs y))
  · intro x y
    rw [cur_F7, cur_F7, hr, he]

theorem services (c c' : Cal) (he : extract c = extract c') :
    (P c ↔ P c') ∧ (H c ↔ H c') ∧ (U c ↔ U c') ∧ (J c ↔ J c') := by
  have h : H c ↔ H c' := by rw [H_iff, H_iff, he]
  have u : U c ↔ U c' := by rw [U_iff, U_iff, he]
  exact ⟨⟨fun _ => first_reads _, fun _ => first_reads _⟩, h, u, and_congr h u⟩

#print axioms cur_w
#print axioms cur_z
#print axioms cur_C
#print axioms cur_d
#print axioms cur_D
#print axioms cur_η
#print axioms cur_e
#print axioms cur_r
#print axioms cur_s
#print axioms cur_V₂
#print axioms cur_P₂
#print axioms cur_Q₂
#print axioms cur_α
#print axioms cur_β
#print axioms cur_L
#print axioms cur_M
#print axioms cur_T
#print axioms cur_Z
#print axioms cur_γ
#print axioms cur_δ
#print axioms cur_R₆
#print axioms cur_A
#print axioms cur_F7
#print axioms Nine.e_bij
#print axioms eta_bij
#print axioms U_iff
#print axioms H_iff
#print axioms relabel
#print axioms services

end A3
