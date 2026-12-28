p='CellsDim.lean'; s=open(p).read()
def seg(s,a,b,new):
    assert s.count(a)==1,(a,s.count(a)); i=s.index(a); j=s.index(b,i); return s[:i]+new+s[j:]
s=seg(s,"  let s : ℝ := Real.sqrt 2 / 2\n","  have ha := C.sharp_pt (hen 0)\n",'''  let β := (3/5 : ℝ) • e 0 + (4/5 : ℝ) • e 1
  have hβ : ‖β‖ = 1 := by
    have : ‖β‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq]
      simp only [β, real_inner_smul_left, real_inner_smul_right, inner_add_left, inner_add_right, he]
      norm_num
    nlinarith [norm_nonneg β]
''')
s=s.replace("  -- the two directions `e 2`, `e 3` are left alone, `e 0` is reversed\n","  -- the two directions `e 2`, `e 3` are left alone, `e 0` isn't\n")
s=seg(s,"  have R0 : C.vec (R (C.pt 1 (e 0)))","  have hc : X.c =",'''  have R0 : inner ℝ (C.vec (R (C.pt 1 (e 0)))) (e 0) = (-527/625 : ℝ) := by
    rw [vR]
    simp only [C.vec_pt, β, inner_sub_left, inner_add_right, inner_add_left, real_inner_smul_left,
      real_inner_smul_right, he]
    norm_num
''')
s=s.replace("  have hcK := Exact.c_mem (X := X)\n","",1)
s=seg(s,"  have hLs : ∀ x, L.symm x ∈ W.Ω _","  have spl :",'''  have hLs : ∀ x, L.symm x ∈ W.Ω _ ↔ x ∈ W.Ω _ := fun x => by rw [← hL]; simp
  have k2 : ∀ x ∈ W.Ω _, margL x = v 1 2 → margL (L.symm x) = v 1 2 :=
    keeps_of_center (X := X) hU hLs (hv 1 2 (.inl rfl))
      (by rw [LinearEquiv.symm_apply_eq]; exact (Lv 1 2 (.inl rfl)).symm)
''')
i=s.index("  have cv : ∀ j, X.c = "); j=s.index("include Gs hU in\n/-- **Two or three numbers.** -/")
s=s[:i]+'''  -- the partner goes the same way for both ends of the direction `e 2`: compare with the ends of `e 3`
  let S := U L (v 1 2)
  have same : ∀ y, U L (v (-1) 2) y = S y := fun y => by
    have h5 : W.prod (v 1 2) (U L (v 1 2) y) + W.prod (v (-1) 2) (U L (v (-1) 2) y) =
        W.prod (v 1 3) (U L (v 1 3) y) + W.prod (v (-1) 3) (U L (v (-1) 3) y) := by
      rw [← spl 1 2 (.inl rfl) (.inl rfl), ← spl (-1) 2 (.inr rfl) (.inl rfl), ← spl 1 3 (.inl rfl) (.inr rfl),
        ← spl (-1) 3 (.inr rfl) (.inr rfl), ← map_add, ← map_add, ← LinearMap.add_apply, ← LinearMap.add_apply,
        ← map_add, ← map_add, show v 1 2 + v (-1) 2 = v 1 3 + v (-1) 3 from C.ext (by simp [v]) (by simp [v])]
    have rd : ∀ s, (s = 1 ∨ s = -1) → ∀ t j, W.val (X.e (v s 2)) (v t j) = (1 + if j = 2 then s * t else 0) / 2 :=
      fun s hs t j => by
        rw [C.val_e (Gs (hv s 2 hs)) (hv s 2 hs) hU]
        simp [v, real_inner_smul_left, real_inner_smul_right, he, mul_comm]
    have h6 : ∀ s, (s = 1 ∨ s = -1) →
        U L (v s 2) y = (1/2 : ℝ) • U L (v 1 3) y + (1/2 : ℝ) • U L (v (-1) 3) y := fun s hs => by
      have h7 := congrArg (W.condL (X.e (v s 2))) h5
      simp only [map_add, W.condL_prod, rd s hs] at h7
      rcases hs with rfl | rfl <;> norm_num at h7 ⊢ <;> exact h7
    rw [h6 _ (.inr rfl)]; exact (h6 _ (.inl rfl)).symm
  -- choose an output at right angles to `w`; the partner leaves in it, whatever the cell
  obtain ⟨p, hp0, hp⟩ : ∃ p, p ≠ 0 ∧ inner ℝ p (C.vec w) = 0 := by
    by_cases h0 : inner ℝ (e 0) (C.vec w) = 0
    · exact ⟨e 0, fun h => by simpa [h] using hen 0, h0⟩
    refine ⟨inner ℝ (e 1) (C.vec w) • e 0 - inner ℝ (e 0) (C.vec w) • e 1, fun h => h0 ?_, by
      rw [inner_sub_left, real_inner_smul_left, real_inner_smul_left]; ring⟩
    simpa [inner_sub_left, real_inner_smul_left, he] using congrArg (inner ℝ · (e 1)) h
  have hq : W.Sharp (C.pt 1 (‖p‖⁻¹ • p)) :=
    C.sharp_pt (by rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hp0)])
  set q := C.pt 1 (‖p‖⁻¹ • p) with hqe
  let T := U L.symm (v 1 2)
  have ST : ∀ y, S (T y) = y := fun y => by
    simpa using U_symm_U (g := L.symm) hLs hU (hv 1 2 (.inl rfl)) k2 y
  have Tc : T X.c = X.c := by
    have h1 : S X.c = X.c := (congrArg margR (Lv 1 2 (.inl rfl))).trans (margR_prod (hv 1 2 (.inl rfl)).1 _)
    have h2 : T (S X.c) = X.c := U_symm_U hL hU (hv 1 2 (.inl rfl)) (k1 1 2 (.inl rfl) (.inl rfl)) _
    rwa [h1] at h2
  have out : ∀ {q}, W.Sharp q → ∀ x, L (W.prod x (T q)) = W.prod (margL (L (W.prod x (T q)))) q := fun {q} hq =>
    neutral (X := X) hL hU (hv 1 2 (.inl rfl)) (U_mem hLs (hv 1 2 (.inl rfl)).1 hq.1) hq (ST q)
      (by rw [show X.opp (v 1 2) = v (-1) 2 from C.ext (by simp [v, X.u_c]; norm_num) (by simp [v])]
          exact (same _).trans (ST q))
  have h3 : L (W.prod (C.pt 1 (e 0)) X.c) = (1/2 : ℝ) • L (W.prod (C.pt 1 (e 0)) (T q)) +
      (1/2 : ℝ) • L (W.prod (C.pt 1 (e 0)) (T (X.opp q))) := by
    rw [← map_smul, ← map_smul, ← map_add, ← map_smul, ← map_smul, ← map_add, ← map_smul T, ← map_smul T, ← map_add T,
      show (1/2 : ℝ) • q + (1/2 : ℝ) • X.opp q = X.c by module, Tc]
  rw [Lc, out hq, out (X.opp_sharp hq)] at h3
  -- compare the parts along `w`
  have a3 : W.val (X.e w) q = 1 / 2 := by
    rw [C.val_e (Gs hw) hw hU, hqe, C.u_pt, C.vec_pt, real_inner_smul_left, hp]; simp
  have a4 : W.val (X.e w) (X.opp q) = 1 / 2 := by
    rw [map_sub, map_smul, Exact.val_c (X := X) hw, a3]; norm_num
  have h4 := congrArg (fun t => (2 : ℝ) • W.condR (X.e w) t - W.condR (W.one _) t) h3
  simp only [map_add, map_smul, W.condR_prod, W.val_one, X.yes hw, show W.val (X.e w) (X.opp w) = 0 from X.no hw,
    a3, a4, W.Ω_unit hw.1, W.Ω_unit (X.opp_sharp hw).1, W.Ω_unit hq.1, W.Ω_unit (X.opp_sharp hq).1] at h4
  have h5 : C.pt 1 (e 0) = R (C.pt 1 (e 0)) := by linear_combination (exp := 1) (2 : ℝ) • h4
  have h6 := congrArg (fun t => inner ℝ (C.vec t) (e 0)) h5
  simp only [R0, C.vec_pt, he] at h6
  norm_num at h6

'''+s[j:]
s=seg(s,"  have ind : LinearIndependent ℝ v := by","  have := ind.fintype_card_le_finrank",'''  have ind : LinearIndependent ℝ v := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hd : (Matrix.of fun i j => inner ℝ (v j) (v i) : Matrix (Fin 3) (Fin 3) ℝ).det ≠ 0 :=
      det_ne_zero_of_sum_row_lt_diag fun i => by
        simp only [Matrix.of_apply, hn, Real.norm_eq_abs, abs_one]
        refine (Finset.sum_lt_sum_of_nonempty (Finset.card_pos.1 (by simp)) fun j hj =>
          hin i j (Finset.ne_of_mem_erase hj).symm).trans_eq (by simp)
    exact congrFun (Matrix.eq_zero_of_mulVec_eq_zero hd (funext fun i => by
      simpa [Matrix.mulVec, dotProduct, sum_inner, real_inner_smul_left, mul_comm] using
        congrArg (inner ℝ · (v i)) hc))
''')
open(p,'w').write(s)
