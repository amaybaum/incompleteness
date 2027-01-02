import Theorem1ModCore

/-!
# The rounded rule mod `q`: mirror image, going round the wraps, and the induction
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open Finset

namespace RoundedMod
open Rounded (IsRounding IsNbr)

section order
variable {q : ℕ} [NeZero q] {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
  {A : Type*} [AddCommGroup A] {N : Finset V} {e : V} {C : ℕ} {G : ℤ → ℤ} {κ : A ≃+ A}

lemma Lead.sig {E : Cfg q V → A} {δ D : V} (hL : Lead δ D E) :
    Lead δ D (fun c => E (RoundedMod.sig c)) := by
  refine ⟨fun a b h c => ?_, fun a b h c => ?_, fun a b h c => ?_, fun a b h c => ?_⟩
  · rw [M_comp, sig_Y, sig_Y]; exact (hL.pp (-b) (-a) (by grind)).symm _
  · rw [M_comp, sig_P, sig_P]; exact (hL.yy (-b) (-a) (by grind)).symm _
  · rw [M_comp, sig_P, sig_Y]; exact (hL.py (-b) (-a) (by grind)).symm _
  · rw [M_comp, sig_P, sig_Y]; exact (hL.yp (-b) (-a) (by grind)).symm _

/-- **Lemma N'** (mirror image): if the near unit step does not wrap during `i + 1` backward steps,
the leading interaction is zero. -/
lemma lemmaN' (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G) (i : ℕ)
    (hq : (i + 2) * C ^ (i + 1) + C + 1 ≤ q) {E : Cfg q V → A} (hE : Cons N G κ E) {δ D : V}
    (hL : Lead δ D E) (hδ : 0 ≤ δ) (hδD : δ + e ≤ D) (hδi : δ < (2 * (i + 1 + 1)) • e)
    (hDi : (2 * (i + 1)) • e + e ≤ D) (c : Cfg q V) (n : V) (hLF : LF N G e (i + 1) (sig c) (-n)) :
    M E c (P n) (Y (n - D)) = 0 := by
  have h := lemmaN hN hG i hq (hE.rev sig (F_sig_F hs G) sig_mem) hL.sig hδ hδD hδi hDi (sig c)
    (-(n - D)) (by rw [show -(n - D) - D = -n by abel]; exact hLF)
  rwa [show -(n - D) - D = -n by abel, M_comp, sig_sig, sig_P, sig_Y, neg_neg, neg_neg,
    M_symm] at h

/-- **Going round the wraps.** -/
lemma wraps (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G) (i : ℕ)
    (hq : (i + 2) * C ^ (i + 1) + C + 1 ≤ q) {E : Cfg q V → A} (hE : Cons N G κ E) {δ D : V}
    (hL : Lead δ D E) (hδ : 0 ≤ δ) (hδD : δ + e ≤ D) (hδi : δ < (2 * (i + 1 + 1)) • e)
    (hDi : (2 * (i + 1)) • e + e ≤ D) (s : ℕ) : s ≤ i + 1 → ∀ (c : Cfg q V) (n : V),
    LF N G e (i + 1 - s) (sig c) (-n) → M E c (P n) (Y (n - D)) = 0 := by
  have he := hN.pos
  have h0 := nn hN i
  have hC : 2 ≤ C := by have := hG.two_le; omega
  have hq2 : C + 2 ≤ q := by
    have : 1 ≤ (i + 2) * C ^ (i + 1) := Nat.mul_pos (by omega) (pow_pos (by omega) _)
    omega
  have hDi' := hDi
  rw [two_succ] at hDi'
  induction s with
  | zero => intro _ c n h; exact lemmaN' hN hs hG i hq hE hL hδ hδD hδi hDi c n h
  | succ s ih =>
    intro hsi c n h
    set k := i + 1 - (s + 1) with hk
    have hk1 : i + 1 - s = k + 1 := by omega
    rw [hk1] at ih
    obtain ⟨b, -, hb1, hb2⟩ := prep hN hG hq2 c n
    set c' := sy c (n + e) b with hc'
    have h1 := transport hN hE hL hδD (by grind) c' n 1 hb1 hb2
    rw [M_multiples (fun z => ?_), one_smul, hc', M_sy (hL.yy _ _ (by grind)).symm] at h1
    · exact κ.map_eq_zero_iff.1 h1.symm
    · rw [show n - D + e = n + e - D by abel]
      refine ih (by omega) _ (n + e) ⟨?_, fun _ => ?_⟩
      · show (((F N G c' + z • Y (n + e - D)).1 (- -(n + e))).val) + 1 < q
        rw [neg_neg, addY_fst]; exact hb1
      · have h2 : F N G c' + z • Y (n + e - D) = F N G (c' + (-z) • P (n + e - D)) := by
          rw [F_P, neg_neg]
        rw [F_sig hs, h2, Finv_F, show -(n + e) + e = -n by abel]
        have hk2 : (2 * k) • e ≤ (2 * i) • e := nsmul_le_nsmul_left he.le (by omega)
        refine LF_congr hN k (sig c) _ (-n) (-n + (D - e)) (by grind) (fun s h3 h4 => ?_)
          (fun s h3 h4 => ?_) h
        · show c.1 (-s) = (c' + (-z) • P (n + e - D)).1 (-s)
          rw [addP_ne _ _ (by grind), hc', sy_fst]
        · show c.2 (-s) = (c' + (-z) • P (n + e - D)).2 (-s)
          rw [addP_snd, hc', sy_ne _ _ (by grind)]

lemma q_P (n : V) : q • (P n : Cfg q V) = 0 := by
  ext s <;> simp [P]
lemma q_Y (n : V) : q • (Y n : Cfg q V) = 0 := by
  ext s <;> simp [Y]

/-- The leading `p`-`y` interaction vanishes. -/
lemma kill (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G) {E : Cfg q V → A}
    (hE : Cons N G κ E) {δ D : V} (hL : Lead δ D E) (hδ : 0 ≤ δ) (hδD : δ + e ≤ D) (j : ℕ)
    (hδj : δ < (2 * (j + 1)) • e) (hq : (j + 1) * C ^ j + C + 1 ≤ q) (n : V) :
    Ind E (P n) (Y (n - D)) := by
  have hC : 2 ≤ C := by have := hG.two_le; omega
  induction j with
  | zero =>
    intro c
    rw [two_succ, mul_zero, zero_smul, zero_add] at hδj
    have := cyc (fun c => E (c + P n) - E c) (fun c : Cfg q V => c.2 (n - D)) (Y (n - D))
      (fun x => by simpa using addY_self x 1 (n - D)) (q_Y _) (fun x hx => by
        have h := kill0 hN hG (by simp at hq; omega) hE hL hδ hδD hδj x n hx
        rw [← sub_eq_zero, ← h]; unfold M
        rw [add_right_comm x (Y (n - D)) (P n)]; abel) c
    rw [← sub_eq_zero] at this
    rw [← this]; unfold M
    rw [add_right_comm c (Y (n - D)) (P n)]; abel
  | succ j ih =>
    by_cases h : δ < (2 * (j + 1)) • e
    · refine ih h (le_trans ?_ hq)
      have : (j + 1) * C ^ j ≤ (j + 1 + 1) * C ^ (j + 1) :=
        Nat.mul_le_mul (by omega) (Nat.pow_le_pow_right (by omega) (by omega))
      omega
    · intro c
      have hD : (2 * (j + 1)) • e + e ≤ D := by
        have := not_lt.1 h; grind
      have := cyc (fun c => E (c + Y (n - D)) - E c) (fun c : Cfg q V => c.1 n) (P n)
        (fun x => by simpa using addP_self x 1 n) (q_P _) (fun x hx => by
          have h := wraps hN hs hG j hq hE hL hδ hδD hδj hD (j + 1) le_rfl x n (by
            rw [Nat.sub_self]
            show (x.1 (- -n)).val + 1 < q
            rw [neg_neg]; exact hx)
          rw [← sub_eq_zero, ← h]; unfold M; abel) c
      rw [← sub_eq_zero] at this
      rw [← this]; unfold M; abel

lemma Ind_pp_iff {E : Cfg q V → A} (hE : Cons N G κ E) (a b : V) :
    Ind E (P a) (P b) ↔ Ind E (Y a) (Y b) := by
  have key : ∀ c, M E (F N G c) ((-1 : ℤ) • Y a) ((-1 : ℤ) • Y b) = κ (M E c (P a) (P b)) := by
    intro c
    have h : ∀ (x : Cfg q V) n, F N G (x + P n) = F N G x + (-1 : ℤ) • Y n := fun x n => by
      have := F_P N G x 1 n; rwa [one_smul] at this
    exact M_F hE (P_mem a) (P_mem b) (h c a) (h c b) (h _ b)
  constructor
  · intro h
    have h1 : Ind E ((-1 : ℤ) • Y a) ((-1 : ℤ) • Y b) := fun c => by
      rw [← F_Finv N G c, key, h _, map_zero]
    simpa using (h1.zsmul_left (-1)).zsmul_right (-1)
  · intro h c
    exact κ.map_eq_zero_iff.1 (by rw [← key]; exact (h.zsmul_left _).zsmul_right _ _)

lemma yy_step (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 1 ≤ q) {E : Cfg q V → A}
    (hE : Cons N G κ E) (a b : V) (hm : ∀ a' b' : V, a - b < a' - b' → Ind E (Y a') (Y b'))
    (h1 : Ind E (P a) (Y (b - e))) (h1' : Ind E (Y a) (P (b - e))) : Ind E (Y a) (Y b) := by
  intro c0
  set c1 := c0 + (-((c0.1 (b - e)).val : ℤ)) • P (b - e) with hc1
  have h0 : c1.1 (b - e) = 0 := by
    rw [hc1, addP_self]; push_cast; rw [ZMod.natCast_zmod_val]; ring
  have hM : M E c1 (Y a) (Y b) = M E c0 (Y a) (Y b) := by
    rw [M_symm, hc1, M_shift (h1'.zsmul_right _), M_symm]
  rw [← hM]
  set w : Cfg q V := (C : ℤ) • P (b - e) + ∑ v ∈ N, (1 : ℤ) • Y (b - e - v) with hw
  have hY : ∀ x : Cfg q V, x.2 (b - e) = 0 → F N G (x + (C : ℤ) • Y (b - e)) = F N G x + w :=
    fun x hx => by
      have hd : dv x (b - e) C = C := dv_eq _ _ _ (by rw [hx, ZMod.val_zero]; omega)
      rw [F_Y, hw, hd]
      congr 2
      exact sum_congr rfl fun v _ => by rw [hG.step]; congr 1; ring
  have h3 : M E c1 (Y a) w = 0 := by
    have := M_F hE (c := Finv N G c1) (u := (-1 : ℤ) • P a) (v := (C : ℤ) • Y (b - e))
      ((U q V).zsmul_mem (P_mem _) _) ((U q V).zsmul_mem (Y_mem _) _)
      (F_P N G _ _ _) (hY _ h0) (hY _ (by rw [addP_snd]; exact h0))
    rw [F_Finv, neg_neg, one_smul] at this
    rw [this, (h1.zsmul_left _).zsmul_right _ _, map_zero]
  have hw2 : w = Y b + ((C : ℤ) • P (b - e) + ∑ v ∈ N.erase (-e), (1 : ℤ) • Y (b - e - v)) := by
    rw [hw, ← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add, sub_add_cancel, one_smul]; abel
  have h4 : Ind E (Y a) ((C : ℤ) • P (b - e) + ∑ v ∈ N.erase (-e), (1 : ℤ) • Y (b - e - v)) :=
    (IndS E (Y a)).add_mem (h1'.zsmul_right _)
      ((IndS E (Y a)).sum_mem fun v hv => (IndS E _).zsmul_mem (hm _ _ (by
        have hve : -e < v := lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv))
          (ne_of_mem_erase hv).symm
        grind)) _)
  rwa [hw2, M_add_right, h4 _, add_zero] at h3

/-- No two present values interact. -/
lemma all_yy (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G) {E : Cfg q V → A}
    (hE : Cons N G κ E) (j : ℕ) (hq : (j + 1) * C ^ j + C + 1 ≤ q) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b))
    (hW : ∀ a b, (2 * (j + 1)) • e + e ≤ a - b → Ind E (P a) (Y b) ∧ Ind E (Y a) (P b)) (a b : V) :
    Ind E (Y a) (Y b) := by
  have he := hN.pos
  revert a b
  by_contra hn
  push Not at hn
  obtain ⟨a, b, hab, hm⟩ := Rounded.exMax R (fun a b => ¬ Ind E (Y a) (Y b))
    (fun a b h => by by_contra hn; exact h (hR a b hn).1) hn
  simp only [not_not] at hm
  have hδ : 0 ≤ a - b := by
    by_contra h
    exact hab (hm b a (by grind)).symm
  have hQR : ∀ a b, (¬ Ind E (P a) (Y b) ∨ ¬ Ind E (Y a) (P b)) → a - b ∈ R := fun a b h => by
    by_contra hn; have := hR a b hn; exact h.elim (fun h => h this.2.1) (fun h => h this.2.2)
  by_cases hQ : Ind E (P a) (Y (b - e)) ∧ Ind E (Y a) (P (b - e))
  · exact hab (yy_step hN hG (by omega) hE a b hm hQ.1 hQ.2)
  · obtain ⟨a1, b1, hq1, hmax⟩ := Rounded.exMax R _ hQR ⟨a, b - e, not_and_or.1 hQ⟩
    have hD : a - b + e ≤ a1 - b1 := by
      by_contra hlt
      exact hmax a (b - e) (by grind) (not_and_or.1 hQ)
    have hδj : a - b < (2 * (j + 1)) • e := by
      by_contra hlt
      have := hW a1 b1 (by grind)
      exact hq1.elim (fun h => h this.1) (fun h => h this.2)
    have hL : Lead (a - b) (a1 - b1) E :=
      ⟨hm, fun x y h => (Ind_pp_iff hE x y).2 (hm x y h),
        fun x y h => not_not.1 fun h' => hmax x y h (Or.inl h'),
        fun x y h => not_not.1 fun h' => hmax x y h (Or.inr h')⟩
    have hL' : Lead (a - b) (a1 - b1) (fun c => E (swp c)) :=
      ⟨fun x y h c => by rw [M_comp]; exact hL.pp x y h _,
       fun x y h c => by rw [M_comp]; exact hL.yy x y h _,
       fun x y h c => by rw [M_comp]; exact hL.yp x y h _,
       fun x y h c => by rw [M_comp]; exact hL.py x y h _⟩
    have k1 := kill hN hs hG hE hL hδ hD j hδj hq a1
    have k2 : Ind E (Y a1) (P (a1 - (a1 - b1))) := fun c => by
      have := kill hN hs hG (hE.rev swp (F_swp N G) swp_mem) hL' hδ hD j hδj hq a1 (swp c)
      rw [M_comp] at this; exact this
    rw [sub_sub_cancel] at k1 k2
    exact hq1.elim (fun h => h k1) (fun h => h k2)

/-- `E` does not change under finite changes. -/
lemma const_on_U (hN : IsNbr N e) (hs : ∀ v ∈ N, -v ∈ N) (hG : IsRounding C G) {E : Cfg q V → A}
    (hE : Cons N G κ E) (htor : ∀ a : A, q • a = 0 → a = 0) (j : ℕ)
    (hq : (j + 1) * C ^ j + C + 1 ≤ q) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b))
    (hW : ∀ a b, (2 * (j + 1)) • e + e ≤ a - b → Ind E (P a) (Y b) ∧ Ind E (Y a) (P b))
    (c u : Cfg q V) (hu : u ∈ U q V) : E (c + u) = E c := by
  have hy : ∀ n c, E (c + Y n) = E c := by
    intro n c
    have hI := all_yy hN hs hG hE j hq R hR hW n n
    have h1 : ∀ k : ℕ, E (c + k • Y n + Y n) - E (c + k • Y n) = E (c + Y n) - E c := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        have := hI (c + k • Y n)
        unfold M at this
        rw [succ_nsmul, ← add_assoc, ← ih, ← sub_eq_zero, ← this]; abel
    have h2 : ∀ k : ℕ, E (c + k • Y n) = E c + k • (E (c + Y n) - E c) := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
        rw [succ_nsmul, ← add_assoc, ← sub_add_cancel (E (c + k • Y n + Y n)) (E (c + k • Y n)),
          h1, ih, succ_nsmul]; abel
    have h3 := h2 q
    rw [q_Y, add_zero, left_eq_add] at h3
    exact sub_eq_zero.1 (htor _ h3)
  have hp : ∀ n c, E (c + P n) = E c := by
    intro n c
    have h1 := hE c _ (P_mem n)
    have h2 := F_P N G c 1 n
    rw [one_smul] at h2
    have h3 := hy n (F N G c + (-1 : ℤ) • Y n)
    rw [add_assoc, ← add_one_zsmul, neg_add_cancel, zero_smul, add_zero] at h3
    rw [h2, ← h3, sub_self, eq_comm, κ.map_eq_zero_iff] at h1
    exact sub_eq_zero.1 h1
  revert c
  exact U_le (T := { carrier := {u | ∀ c, E (c + u) = E c}
                     zero_mem' := fun c => by rw [add_zero]
                     add_mem' := fun {a b} ha hb c => by rw [← add_assoc, hb, ha]
                     neg_mem' := fun {a} ha c => by
                       rw [← ha (c + -a), neg_add_cancel_right] }) hp hy hu

end order

end RoundedMod
