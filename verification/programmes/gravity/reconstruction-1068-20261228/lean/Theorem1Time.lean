import Theorem1

/-!
# Time-dependent quantities for the rounded rule

Extension of `Theorem1.lean`: the densities may depend on the tick `t`, with one window for all
ticks, and the total change is carried from `t` to `t + 1` by the rule.
-/

set_option linter.unusedSectionVars false

open Finset

namespace Rounded

section order
variable {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
  {A : Type*} [AddCommGroup A]

/-- `E₁` after a step changes exactly as `E₀` before it, for all finite changes. -/
def Cons2 (N : Finset V) (G : ℤ → ℤ) (E₀ E₁ : Cfg V → A) : Prop :=
  ∀ c, ∀ u ∈ U V, E₁ (F N G (c + u)) - E₁ (F N G c) = E₀ (c + u) - E₀ c

lemma M_F2 {N : Finset V} {G : ℤ → ℤ} {E₀ E₁ : Cfg V → A} (hE : Cons2 N G E₀ E₁)
    {c u v u' v' : Cfg V} (hu : u ∈ U V) (hv : v ∈ U V) (h1 : F N G (c + u) = F N G c + u')
    (h2 : F N G (c + v) = F N G c + v') (h3 : F N G (c + u + v) = F N G (c + u) + v') :
    M E₁ (F N G c) u' v' = M E₀ c u v := by
  have a := hE c u hu
  have b := hE c v hv
  have d := hE c (u + v) ((U V).add_mem hu hv)
  rw [← add_assoc, h3, h1] at d
  rw [h1] at a
  rw [h2] at b
  unfold M
  rw [sub_eq_iff_eq_add] at a b d
  rw [a, b, d]; abel

/-- No interaction ahead of the leading distance `D`. -/
structure Lead (e D : V) (E : Cfg V → A) : Prop where
  yy : ∀ a b : V, D - e < a - b → Ind E (Y a) (Y b)
  pp : ∀ a b : V, D - e < a - b → Ind E (P a) (P b)
  py : ∀ a b : V, D < a - b → Ind E (P a) (Y b)
  yp : ∀ a b : V, D < a - b → Ind E (Y a) (P b)

/-- Transport law between two ticks. -/
lemma transport2 {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E₀ E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons2 N G E₀ E) {D : V}
    (hL : Lead e D E) (hyy₀ : ∀ a b : V, D - e < a - b → Ind E₀ (Y a) (Y b)) (c : Cfg V) (σ b : ℤ) (n : V) :
    M E c (σ • P n) (b • Y (n - D)) =
      - M E₀ (Finv N G (c + σ • P n))
        ((-(G (S N c.1 (n - e) + σ) - G (S N c.1 (n - e)))) • P (n - e))
        ((C * b) • Y (n - D - e)) := by
  obtain ⟨hyy, hpp, hpy, hyp⟩ := hL
  set m := n - D - e with hm
  set d : V → ℤ := fun v => G (S N c.1 (n - v) + σ) - G (S N c.1 (n - v)) with hd
  set w : Cfg V := (C * b) • P m + ∑ v ∈ N, b • Y (m - v) with hw
  have he := hN.pos
  have hY : ∀ x : Cfg V, F N G (x + (C * b) • Y m) = F N G x + w := fun x => by
    rw [F_Y, hw]
    congr 2
    exact sum_congr rfl fun v _ => by rw [hG.step_mul]; congr 1; ring
  -- step A
  have hA : M E c (σ • P n + ∑ v ∈ N, d v • Y (n - v)) w = 0 := by
    have h1 := M_F2 hE (c := Finv N G c) (u := σ • Y n) (v := (C * b) • Y m)
      ((U V).zsmul_mem (Y_mem _) _) ((U V).zsmul_mem (Y_mem _) _) (F_Y N G _ σ n) (hY _) (hY _)
    rw [F_Finv] at h1
    rw [show (∑ v ∈ N, d v • Y (n - v) : Cfg V) = ∑ v ∈ N, (G (S N (Finv N G c).2 (n - v) + σ)
      - G (S N (Finv N G c).2 (n - v))) • Y (n - v) from rfl, h1]
    refine ((hyy₀ n m ?_).zsmul_left _).zsmul_right _ _
    rw [show n - m = (D - e) + (e + e) by rw [hm]; abel]
    exact lt_add_of_pos_right _ (add_pos he he)
  -- step B
  have hrest : Ind E (∑ v ∈ N.erase e, d v • Y (n - v)) w := by
    refine Ind.symm ((IndS E w).sum_mem fun v hv => ?_)
    have hve : v < e := lt_of_le_of_ne (hN.le v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
    refine (IndS E w).zsmul_mem (Ind.symm ?_) _
    refine (IndS E (Y (n - v))).add_mem ((IndS E _).zsmul_mem (hyp _ _ ?_) _)
      (sum_mem fun v' hv' => (IndS E _).zsmul_mem (hyy _ _ ?_) _)
    · rw [show n - v - m = D + (e - v) by rw [hm]; abel]
      exact lt_add_of_pos_right _ (sub_pos.2 hve)
    · rw [show n - v - (m - v') = D - e + ((e - v) + (v' - -e)) by rw [hm]; abel]
      exact lt_add_of_pos_right _ (add_pos_of_pos_of_nonneg (sub_pos.2 hve)
        (sub_nonneg.2 (hN.ge v' hv')))
  have hB : M E c (σ • P n + d e • Y (n - e)) w = 0 := by
    rw [← add_sum_erase N _ hN.mem, ← add_assoc, M_add_left, hrest _, add_zero] at hA
    exact hA
  rw [M_add_left] at hB
  -- step D
  have hD : M E c (σ • P n) w = M E c (σ • P n) (b • Y (n - D)) := by
    have hw2 : w = b • Y (n - D) + ((C * b) • P m + ∑ v ∈ N.erase (-e), b • Y (m - v)) := by
      rw [hw, ← add_sum_erase N _ hN.neg_mem, show m - -e = n - D by rw [hm]; abel]
      abel
    have : Ind E (σ • P n) ((C * b) • P m + ∑ v ∈ N.erase (-e), b • Y (m - v)) := by
      refine Ind.zsmul_left ?_ _
      refine (IndS E (P n)).add_mem ((IndS E _).zsmul_mem (hpp _ _ ?_) _)
        (sum_mem fun v' hv' => (IndS E _).zsmul_mem (hpy _ _ ?_) _)
      · rw [show n - m = (D - e) + (e + e) by rw [hm]; abel]
        exact lt_add_of_pos_right _ (add_pos he he)
      · have hve : -e < v' := lt_of_le_of_ne (hN.ge v' (mem_of_mem_erase hv'))
          (ne_of_mem_erase hv').symm
        rw [show n - (m - v') = D + (v' - -e) by rw [hm]; abel]
        exact lt_add_of_pos_right _ (sub_pos.2 hve)
    rw [hw2, M_add_right, this _, add_zero]
  -- step E
  have hEE : M E (c + σ • P n) (d e • Y (n - e)) w =
      M E₀ (Finv N G (c + σ • P n)) ((-(d e)) • P (n - e)) ((C * b) • Y m) := by
    have h1 := M_F2 hE (c := Finv N G (c + σ • P n)) (u := (-(d e)) • P (n - e))
      (v := (C * b) • Y m) ((U V).zsmul_mem (P_mem _) _) ((U V).zsmul_mem (Y_mem _) _)
      (F_P N G _ _ _) (hY _) (hY _)
    rwa [F_Finv, neg_neg] at h1
  rw [hD, hEE] at hB
  exact eq_neg_of_add_eq_zero_left hB

/-- As `front`, along a chain of functionals going back in time. -/
lemma front2 {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} (hN : IsNbr N e)
    (hG : IsRounding C G) {D : V} (i : ℕ) :
    ∀ E : ℕ → Cfg V → A, (∀ j ≤ i, Cons2 N G (E (j + 1)) (E j)) →
      (∀ j ≤ i + 1, Lead e D (E j)) → ∀ (j n : V), n = j + (2 * (i + 1)) • e → ∀ σ : ℤ, (σ = 0 ∨ σ = 1 ∨ σ = -1) → ∀ (b : ℤ)
      (c : ℤ → Cfg V), (∀ t s, j < s → (c t).1 s = (c 0).1 s) → (∀ x, ∃ t, (c t).1 j = x) →
      (∀ t s, j ≤ s → (c t).2 s = (c 0).2 s) →
      ∃ t, M (E 0) (c t) (σ • P n) (b • Y (n - D)) = 0 := by
  have he := hN.pos
  have hgt : ∀ (j v : V), v ∈ N.erase (-e) → j < j + e + v := fun j v hv => by
    have : -e < v := lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
    rw [add_assoc]
    exact lt_add_of_pos_right _ (by rw [add_comm]; exact neg_lt_iff_pos_add.1 this)
  induction i with
  | zero =>
    intro E hE hL j n hn σ hσ b c h1 h2 h3
    have hn' : n - e = j + e := by rw [hn]; simp only [zero_add, mul_one, two_nsmul]; abel
    obtain ⟨s, hs⟩ : ∃ s, G (s + σ) - G s = 0 := by
      obtain ⟨s, hs⟩ := hG.flat
      rcases hσ with rfl | rfl | rfl
      · exact ⟨s, by simp⟩
      · exact ⟨s, hs⟩
      · exact ⟨s + 1, by rw [add_neg_cancel_right]; omega⟩
    obtain ⟨t, ht⟩ := h2 (s - ∑ v ∈ N.erase (-e), (c 0).1 (j + e + v))
    refine ⟨t, ?_⟩
    have hS : S N (c t).1 (n - e) = s := by
      rw [hn', S_split hN, ht, sum_congr rfl fun v hv => h1 t _ (hgt j v hv)]; ring
    rw [transport2 hN hG (hE 0 (Nat.zero_le _)) (hL 0 (Nat.zero_le _)) (hL 1 (by omega)).yy, hS, hs, neg_zero, zero_smul, M_zero, neg_zero]
  | succ i ih =>
    intro E hE hL j n hn σ hσ b c h1 h2 h3
    have hn' : n - e = j + e + (2 * (i + 1)) • e := by
      rw [hn, show 2 * (i + 1 + 1) = 2 * (i + 1) + 1 + 1 by ring, succ_nsmul, succ_nsmul]; abel
    have hjn : ∀ v ∈ N, j < n - e + v := fun v hv => by
      rw [hn', show j + e + (2 * (i + 1)) • e + v = j + ((v - -e) + (2 * (i + 1)) • e) by abel]
      exact lt_add_of_pos_right _ (add_pos_of_nonneg_of_pos (sub_nonneg.2 (hN.ge v hv))
        (nsmul_pos he (by omega)))
    have hS : ∀ t, S N (c t).1 (n - e) = S N (c 0).1 (n - e) := fun t =>
      sum_congr rfl fun v hv => h1 t _ (hjn v hv)
    set d := G (S N (c 0).1 (n - e) + σ) - G (S N (c 0).1 (n - e)) with hd
    have hd3 : -d = 0 ∨ -d = 1 ∨ -d = -1 := by
      rcases hσ with rfl | rfl | rfl
      · left; simp [hd]
      · have := hG.unit (S N (c 0).1 (n - e)); omega
      · have := hG.unit (S N (c 0).1 (n - e) + -1)
        rw [neg_add_cancel_right] at this; omega
    have hP : ∀ t s, (c t + σ • P n).1 s = (c t).1 s + (σ • P n : Cfg V).1 s := fun _ _ => rfl
    suffices H : ∃ t, M (E 1) (Finv N G (c t + σ • P n)) ((-d) • P (n - e))
        ((C * b) • Y (n - e - D)) = 0 by
      obtain ⟨t, ht⟩ := H
      refine ⟨t, ?_⟩
      rw [transport2 hN hG (hE 0 (Nat.zero_le _)) (hL 0 (Nat.zero_le _)) (hL 1 (by omega)).yy, hS, ← hd, sub_right_comm, ht, neg_zero]
    refine ih (fun j => E (j + 1)) (fun j hj => hE (j + 1) (by omega))
      (fun j hj => hL (j + 1) (by omega)) (j + e) (n - e) hn' (-d) hd3 (C * b)
      (fun t => Finv N G (c t + σ • P n)) (fun t s hs => ?_) (fun x => ?_) (fun t s hs => ?_)
    · have hS2 : S N (c t + σ • P n).1 s = S N (c 0 + σ • P n).1 s :=
        sum_congr rfl fun v hv => by
          rw [hP, hP, h1 t]
          calc j = j + e + -e := by abel
            _ < s + -e := by gcongr
            _ ≤ s + v := by gcongr; exact hN.ge v hv
      have h4 : (c t).2 s = (c 0).2 s := h3 t s (((lt_add_of_pos_right j he).trans hs).le)
      show G _ - ((c t).2 s + (σ • P n : Cfg V).2 s) = G _ - ((c 0).2 s + (σ • P n : Cfg V).2 s)
      rw [hS2, h4]
    · set K := (σ • P n : Cfg V).1 j + ∑ v ∈ N.erase (-e), (c 0 + σ • P n).1 (j + e + v) with hK
      obtain ⟨y, hy⟩ := hG.surj (x + (c 0 + σ • P n).2 (j + e))
      obtain ⟨t, ht⟩ := h2 (y - K)
      refine ⟨t, ?_⟩
      have h4 : (c t).2 (j + e) = (c 0).2 (j + e) := h3 t _ (lt_add_of_pos_right j he).le
      have hS2 : S N (c t + σ • P n).1 (j + e) = y := by
        rw [S_split hN, hP, ht, sum_congr rfl fun v hv => show (c t + σ • P n).1 (j + e + v) =
          (c 0 + σ • P n).1 (j + e + v) by rw [hP, hP, h1 t _ (hgt j v hv)], hK]
        ring
      show G _ - ((c t).2 (j + e) + (σ • P n : Cfg V).2 (j + e)) = x
      rw [hS2, hy, h4]
      show x + ((c 0).2 (j + e) + (σ • P n : Cfg V).2 (j + e)) - _ = x
      ring
    · have h5 : j < s := (lt_add_of_pos_right j he).trans_le hs
      show (c t + σ • P n).1 s = (c 0 + σ • P n).1 s
      rw [hP, hP, h1 t s h5]

/-- As `kill`, along a chain of functionals going back in time. -/
lemma kill2 {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : ℕ → Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) {D : V} {k : ℕ} (hk : D - e < k • e)
    (hE : ∀ j ≤ k, Cons2 N G (E (j + 1)) (E j)) (hL : ∀ j ≤ k + 1, Lead e D (E j)) (n : V) : Ind (E 0) (P n) (Y (n - D)) := by
  intro c
  have he := hN.pos
  set j := n - (2 * (k + 1)) • e with hj
  have hjn : j < n := sub_lt_self _ (nsmul_pos he (by omega))
  have hI : Ind (E 0) (P n) (P j) := (hL 0 (Nat.zero_le _)).pp _ _ (by
    rw [hj, sub_sub_cancel]
    exact hk.trans (nsmul_lt_nsmul_left he (by omega)))
  have hj' : ∀ t s, (c + t • P j : Cfg V).1 s = c.1 s + if s = j then t else 0 := fun t s => by
    simp [P, Pi.single_apply]
  obtain ⟨t, ht⟩ := front2 hN hG k E hE hL j n (by rw [hj]; abel) 1 (by simp) 1
    (fun t => c + t • P j) (fun t s hs => by rw [hj', hj', if_neg hs.ne', if_neg hs.ne'])
    (fun x => ⟨x - c.1 j, by rw [hj', if_pos rfl]; ring⟩) (fun t s _ => by simp [P])
  rw [one_smul, one_smul] at ht
  have h1 := M_add_right (E 0) c (P n) (t • P j) (Y (n - D))
  have h2 := M_add_right (E 0) c (P n) (Y (n - D)) (t • P j)
  rw [hI.zsmul_right t _, ht, add_comm (t • P j)] at h1
  rw [hI.zsmul_right t _, h1] at h2
  simpa using h2.symm

lemma Cons2.swap {N : Finset V} {G : ℤ → ℤ} {E₀ E₁ : Cfg V → A} (hE : Cons2 N G E₀ E₁) :
    Cons2 N G (fun c => E₁ c.swap) (fun c => E₀ c.swap) := by
  intro c u hu
  have h := hE (F N G c).swap _ (swap_mem (F_mem N G hu c))
  have h1 : F N G (F N G c).swap = c.swap := F_Finv N G c.swap
  have h2 : F N G (F N G (c + u)).swap = (c + u).swap := F_Finv N G (c + u).swap
  have h3 : (F N G c).swap + (F N G (c + u) - F N G c).swap = (F N G (c + u)).swap := by
    rw [← Prod.swap_add, add_sub_cancel]
  rw [h3, h1, h2] at h
  exact h.symm

lemma Ind_pp_iff2 {N : Finset V} {G : ℤ → ℤ} {E₀ E₁ : Cfg V → A} (hE : Cons2 N G E₀ E₁) (a b : V) :
    Ind E₀ (P a) (P b) ↔ Ind E₁ (Y a) (Y b) := by
  have key : ∀ c, M E₁ (F N G c) ((-1 : ℤ) • Y a) ((-1 : ℤ) • Y b) = M E₀ c (P a) (P b) := by
    intro c
    have h : ∀ (x : Cfg V) n, F N G (x + P n) = F N G x + (-1 : ℤ) • Y n := fun x n => by
      have := F_P N G x 1 n; rwa [one_smul] at this
    exact M_F2 hE (P_mem a) (P_mem b) (h c a) (h c b) (h _ b)
  constructor
  · intro h
    have h1 : Ind E₁ ((-1 : ℤ) • Y a) ((-1 : ℤ) • Y b) := fun c => by
      rw [← F_Finv N G c, key]; exact h _
    simpa using (h1.zsmul_left (-1)).zsmul_right (-1)
  · intro h c
    rw [← key]; exact (h.zsmul_left _).zsmul_right _ _

/-- `y`-`y` interactions at distance `δ` need `p`-`y` interactions at distance `δ + e` one tick
earlier or in the same tick. -/
lemma yy_step {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E₀ E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons2 N G E₀ E) (a b : V)
    (hm : ∀ a' b' : V, a - b < a' - b' → Ind E (Y a') (Y b'))
    (h1 : Ind E₀ (P a) (Y (b - e))) (h1' : Ind E (Y a) (P (b - e))) : Ind E (Y a) (Y b) := by
  set w : Cfg V := (C * 1) • P (b - e) + ∑ v ∈ N, (1 : ℤ) • Y (b - e - v) with hw
  have hY : ∀ x : Cfg V, F N G (x + (C * 1) • Y (b - e)) = F N G x + w := fun x => by
    rw [F_Y, hw]
    congr 2
    exact sum_congr rfl fun v _ => by rw [hG.step_mul]; congr 1; ring
  have h2 : Ind E (Y a) w := by
    have h3 : Ind E ((-1 : ℤ) • Y a) w := fun c => by
      have := M_F2 hE (c := Finv N G c) (u := (1 : ℤ) • P a) (v := (C * 1) • Y (b - e))
        ((U V).zsmul_mem (P_mem _) _) ((U V).zsmul_mem (Y_mem _) _)
        (F_P N G _ _ _) (hY _) (hY _)
      rw [F_Finv] at this
      rw [this]
      exact (h1.zsmul_left _).zsmul_right _ _
    simpa using h3.zsmul_left (-1)
  rw [hw, ← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add, sub_add_cancel, one_smul] at h2
  have h4 : Ind E (Y a) (∑ v ∈ N.erase (-e), (1 : ℤ) • Y (b - e - v)) :=
    (IndS E (Y a)).sum_mem fun v hv => (IndS E _).zsmul_mem (hm _ _ (by
      have hve : -e < v := lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv))
        (ne_of_mem_erase hv).symm
      rw [show a - (b - e - v) = a - b + (v - -e) by abel]
      exact lt_add_of_pos_right _ (sub_pos.2 hve))) _
  have h5 := (IndS E (Y a)).sub_mem ((IndS E (Y a)).sub_mem h2 (h1'.zsmul_right (C * 1))) h4
  rwa [add_sub_cancel_left, add_sub_cancel_right] at h5

/-- One starting tick serves all distances beyond `D`. -/
lemma unif (R : Finset V) (Φ : ℕ → V → Prop) (hR : ∀ t v, v ∉ R → Φ t v) (Q : V → Prop)
    (h : ∀ v, Q v → ∃ T, ∀ t ≥ T, Φ t v) : ∃ T, ∀ t ≥ T, ∀ v, Q v → Φ t v := by
  classical
  choose! T hT using h
  refine ⟨R.sup T, fun t ht v hv => ?_⟩
  by_cases hvR : v ∈ R
  · exact hT v hv t ((Finset.le_sup hvR).trans ht)
  · exact hR t v hvR

lemma exMax' (R : Finset V) (Q : V → Prop) (hR : ∀ v, Q v → v ∈ R) (h : ∃ v, Q v) :
    ∃ v, Q v ∧ ∀ v', v < v' → ¬ Q v' := by
  classical
  obtain ⟨a, ha⟩ := h
  obtain ⟨x, hx, hmax⟩ := (R.filter Q).exists_max_image id ⟨a, mem_filter.2 ⟨hR a ha, ha⟩⟩
  exact ⟨x, (mem_filter.1 hx).2, fun v' hlt hQ' =>
    absurd (hmax _ (mem_filter.2 ⟨hR v' hQ', hQ'⟩)) (not_le.2 hlt)⟩

/-- From some tick on, no interactions are left. -/
lemma all_ind2 {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : ℕ → Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : ∀ t, Cons2 N G (E t) (E (t + 1))) (R : Finset V)
    (hR : ∀ t a b, a - b ∉ R →
      Ind (E t) (Y a) (Y b) ∧ Ind (E t) (P a) (Y b) ∧ Ind (E t) (Y a) (P b)) :
    ∃ T, ∀ t ≥ T, ∀ a b,
      Ind (E t) (Y a) (Y b) ∧ Ind (E t) (P a) (Y b) ∧ Ind (E t) (Y a) (P b) := by
  have he := hN.pos
  let Φ : ℕ → V → Prop := fun t v => ∀ a b, a - b = v → Ind (E t) (Y a) (Y b)
  let Ψ : ℕ → V → Prop := fun t v => ∀ a b, a - b = v →
    Ind (E t) (P a) (Y b) ∧ Ind (E t) (Y a) (P b)
  have hΦR : ∀ t v, v ∉ R → Φ t v := fun t v hv a b hab => (hR t a b (hab ▸ hv)).1
  have hΨR : ∀ t v, v ∉ R → Ψ t v := fun t v hv a b hab => (hR t a b (hab ▸ hv)).2
  have both : ∀ D : V, (∀ v, D - e < v → ∃ T, ∀ t ≥ T, Φ t v) →
      (∀ v, D < v → ∃ T, ∀ t ≥ T, Ψ t v) → ∃ T, ∀ t ≥ T, Ψ t D := by
    intro D h1 h2
    obtain ⟨T1, hT1⟩ := unif R Φ hΦR _ h1
    obtain ⟨T2, hT2⟩ := unif R Ψ hΨR _ h2
    obtain ⟨k, hk⟩ := hN.arch (D - e)
    have hL : ∀ t ≥ max T1 T2, Lead e D (E t) := fun t ht =>
      ⟨fun a b h => hT1 t (le_of_max_le_left ht) _ h a b rfl,
       fun a b h => (Ind_pp_iff2 (hE t) a b).2
        (hT1 (t + 1) ((le_of_max_le_left ht).trans (Nat.le_succ t)) _ h a b rfl),
       fun a b h => (hT2 t (le_of_max_le_right ht) _ h a b rfl).1,
       fun a b h => (hT2 t (le_of_max_le_right ht) _ h a b rfl).2⟩
    refine ⟨max T1 T2 + k + 1, fun t ht a b hab => ?_⟩
    have hb : b = a - D := by rw [← hab, sub_sub_cancel]
    subst hb
    constructor
    · refine kill2 (E := fun j => E (t - j)) hN hG hk (fun j hj => ?_)
        (fun j hj => hL _ (by omega)) a
      have := hE (t - (j + 1))
      rwa [show t - (j + 1) + 1 = t - j by omega] at this
    · intro c
      refine kill2 (E := fun j c => E (t + j) c.swap) hN hG hk (fun j _ => (hE (t + j)).swap)
        (fun j _ => ?_) a c.swap
      have h := hL (t + j) (by omega)
      exact ⟨fun a b h' c => h.pp a b h' c.swap, fun a b h' c => h.yy a b h' c.swap,
        fun a b h' c => h.yp a b h' c.swap, fun a b h' c => h.py a b h' c.swap⟩
  have hΨmax : (∃ v, ¬ ∃ T, ∀ t ≥ T, Ψ t v) → ∃ D, (¬ ∃ T, ∀ t ≥ T, Ψ t D) ∧
      ∀ v, D < v → ∃ T, ∀ t ≥ T, Ψ t v := fun h => by
    obtain ⟨D, h1, h2⟩ := exMax' R (fun v => ¬ ∃ T, ∀ t ≥ T, Ψ t v)
      (fun v h => by by_contra hn; exact h ⟨0, fun t _ => hΨR t v hn⟩) h
    exact ⟨D, h1, fun v hv => not_not.1 (h2 v hv)⟩
  have yy : ∀ v, ∃ T, ∀ t ≥ T, Φ t v := by
    by_contra hn
    push Not at hn
    obtain ⟨δ, h1, h2⟩ := exMax' R (fun v => ¬ ∃ T, ∀ t ≥ T, Φ t v)
      (fun v h => by by_contra hn; exact h ⟨0, fun t _ => hΦR t v hn⟩)
      (by obtain ⟨v, hv⟩ := hn; exact ⟨v, by push Not; exact hv⟩)
    simp only [not_not] at h2
    by_cases hQ : ∃ T, ∀ t ≥ T, Ψ t (δ + e)
    · obtain ⟨T1, hT1⟩ := hQ
      obtain ⟨T2, hT2⟩ := unif R Φ hΦR _ h2
      refine h1 ⟨max T1 T2 + 1, fun t ht a b hab => ?_⟩
      obtain ⟨t, rfl⟩ : ∃ s, t = s + 1 := ⟨t - 1, by omega⟩
      have hd : a - (b - e) = δ + e := by rw [← hab]; abel
      exact yy_step hN hG (hE t) a b
        (fun a' b' h => hT2 (t + 1) (by omega) _ (hab ▸ h) a' b' rfl)
        (hT1 t (by omega) a (b - e) hd).1 (hT1 (t + 1) (by omega) a (b - e) hd).2
    · obtain ⟨D, hD1, hD2⟩ := hΨmax ⟨_, hQ⟩
      have hle : δ + e ≤ D := by
        by_contra hlt
        exact hQ (hD2 _ (not_le.1 hlt))
      exact hD1 (both D (fun v hv => h2 v ((le_sub_iff_add_le.2 hle).trans_lt hv)) hD2)
  have py : ∀ v, ∃ T, ∀ t ≥ T, Ψ t v := by
    by_contra hn
    push Not at hn
    obtain ⟨D, hD1, hD2⟩ := hΨmax (by obtain ⟨v, hv⟩ := hn; exact ⟨v, by push Not; exact hv⟩)
    exact hD1 (both D (fun v _ => yy v) hD2)
  obtain ⟨T1, hT1⟩ := unif R Φ hΦR (fun _ => True) (fun v _ => yy v)
  obtain ⟨T2, hT2⟩ := unif R Ψ hΨR (fun _ => True) (fun v _ => py v)
  exact ⟨max T1 T2, fun t ht a b => ⟨hT1 t (le_of_max_le_left ht) _ trivial a b rfl,
    hT2 t (le_of_max_le_right ht) _ trivial a b rfl⟩⟩

lemma shift_of_ind {N : Finset V} {G : ℤ → ℤ} {E₀ E₁ : Cfg V → A} (hE : Cons2 N G E₀ E₁)
    (H₀ : ∀ a b, Ind E₀ (Y a) (Y b) ∧ Ind E₀ (P a) (Y b) ∧ Ind E₀ (Y a) (P b))
    (H₁ : ∀ a b, Ind E₁ (Y a) (Y b)) (x w d : Cfg V) (hw : w ∈ U V) (hd : d ∈ U V) :
    E₀ (x + d + w) - E₀ (x + d) = E₀ (x + w) - E₀ x := by
  have hP : ∀ n, U V ≤ IndS E₀ (P n) := fun n =>
    U_le (fun m => (Ind_pp_iff2 hE n m).2 (H₁ n m)) (fun m => (H₀ n m).2.1)
  have hY : ∀ n, U V ≤ IndS E₀ (Y n) := fun n =>
    U_le (fun m => (H₀ n m).2.2) (fun m => (H₀ n m).1)
  have := U_le (T := IndS E₀ d) (fun n => Ind.symm (hP n hd)) (fun n => Ind.symm (hY n hd)) hw x
  unfold M at this
  rw [← sub_eq_zero, ← this]; abel

lemma single_Y {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E₀ E₁ : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons2 N G E₀ E₁)
    (hsh₀ : ∀ x w d, w ∈ U V → d ∈ U V → E₀ (x + d + w) - E₀ (x + d) = E₀ (x + w) - E₀ x)
    (hsh₁ : ∀ x w d, w ∈ U V → d ∈ U V → E₁ (x + d + w) - E₁ (x + d) = E₁ (x + w) - E₁ x) :
    ∀ m c, E₁ (c + Y m) = E₁ c := by
  have he := hN.pos
  have hb : ∀ m c, E₁ (c + Y m) = E₁ c := by
    intro m c
    set c0 := Finv N G c with hc0
    set K := S N c0.2 m with hK
    set x : ℤ → Cfg V := fun t => c0 + t • Y (m - e) with hx
    have hS : ∀ t, ∀ v ∈ N, S N (x t).2 (m + e - v) =
        S N c0.2 (m + e - v) + if v = e then t else 0 := by
      intro t v hv
      have h1 : (x t).2 = c0.2 + t • Pi.single (m - e) 1 := rfl
      rw [h1, S_add]
      congr 1
      refine if_congr ⟨fun h => ?_, fun h => ?_⟩ rfl rfl
      · have h2 := hN.ge _ h
        rw [show m - e - (m + e - v) = (v - e) + -e by abel] at h2
        exact le_antisymm (hN.le v hv) (sub_nonneg.1 ((le_add_iff_nonneg_left _).1 h2))
      · rw [h, show m - e - (m + e - e) = -e by abel]; exact hN.neg_mem
    set w : Cfg V := P (m + e) + ∑ v ∈ N.erase e,
      (G (S N c0.2 (m + e - v) + 1) - G (S N c0.2 (m + e - v))) • Y (m + e - v) with hw
    have hwU : w ∈ U V := (U V).add_mem (P_mem _)
      ((U V).sum_mem fun v _ => (U V).zsmul_mem (Y_mem _) _)
    have hF : ∀ t, F N G (x t + Y (m + e)) =
        F N G (x t) + (w + (G (K + t + 1) - G (K + t)) • Y m) := by
      intro t
      have h1 := F_Y N G (x t) 1 (m + e)
      rw [one_smul, one_smul, ← add_sum_erase N _ hN.mem, hS t e hN.mem, if_pos rfl,
        add_sub_cancel_right] at h1
      rw [h1, hw, sum_congr rfl fun v hv => by
        rw [hS t v (mem_of_mem_erase hv), if_neg (ne_of_mem_erase hv), add_zero]]
      abel
    have hE1 : ∀ t, E₁ (c + (w + (G (K + t + 1) - G (K + t)) • Y m)) - E₁ c =
        E₀ (c0 + Y (m + e)) - E₀ c0 := by
      intro t
      have h1 := hE (x t) _ (Y_mem (m + e))
      rw [hF, hsh₀ c0 _ _ (Y_mem _) ((U V).zsmul_mem (Y_mem _) _)] at h1
      rw [← h1]
      have h2 : F N G (x t) = c + (F N G (x t) - F N G c0) := by
        rw [hc0, F_Finv]; abel
      rw [h2]
      exact (hsh₁ c _ _ ((U V).add_mem hwU ((U V).zsmul_mem (Y_mem _) _))
        (F_mem N G ((U V).zsmul_mem (Y_mem _) _) c0)).symm
    obtain ⟨s1, hs1⟩ := hG.flat
    obtain ⟨s2, hs2⟩ := hG.cross
    have e1 := hE1 (s1 - K)
    have e2 := hE1 (s2 - K)
    rw [add_sub_cancel, hs1, zero_smul, add_zero] at e1
    rw [add_sub_cancel, hs2, one_smul, ← e1, sub_left_inj, ← add_assoc] at e2
    have h3 := hsh₁ c (Y m) w (Y_mem m) hwU
    rw [e2, sub_self] at h3
    exact (sub_eq_zero.1 h3.symm)
  exact hb

lemma const_on_U2 {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : ℕ → Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : ∀ t, Cons2 N G (E t) (E (t + 1))) (R : Finset V)
    (hR : ∀ t a b, a - b ∉ R →
      Ind (E t) (Y a) (Y b) ∧ Ind (E t) (P a) (Y b) ∧ Ind (E t) (Y a) (P b)) :
    ∀ t c, ∀ u ∈ U V, E t (c + u) = E t c := by
  obtain ⟨T, hT⟩ := all_ind2 hN hG hE R hR
  have hsh : ∀ t ≥ T, ∀ x w d, w ∈ U V → d ∈ U V →
      E t (x + d + w) - E t (x + d) = E t (x + w) - E t x := fun t ht x w d hw hd =>
    shift_of_ind (hE t) (hT t ht) (fun a b => (hT (t + 1) (by omega) a b).1) x w d hw hd
  have hb : ∀ t ≥ T, ∀ m c, E (t + 1) (c + Y m) = E (t + 1) c := fun t ht =>
    single_Y hN hG (hE t) (hsh t ht) (hsh (t + 1) (by omega))
  have ha : ∀ t ≥ T, ∀ n c, E t (c + P n) = E t c := by
    intro t ht n c
    have h1 := hE t c _ (P_mem n)
    have h2 := F_P N G c 1 n
    rw [one_smul] at h2
    have h3 := hb t ht n (F N G c + (-1 : ℤ) • Y n)
    rw [add_assoc, ← add_one_zsmul, neg_add_cancel, zero_smul, add_zero] at h3
    rw [h2, ← h3, sub_self] at h1
    exact sub_eq_zero.1 h1.symm
  have late : ∀ c, ∀ u ∈ U V, E (T + 1) (c + u) = E (T + 1) c := by
    intro c u hu
    revert c
    exact U_le (T := { carrier := {u | ∀ c, E (T + 1) (c + u) = E (T + 1) c}
                       zero_mem' := fun c => by rw [add_zero]
                       add_mem' := fun {a b} ha hb c => by rw [← add_assoc, hb, ha]
                       neg_mem' := fun {a} ha c => by
                         rw [← ha (c + -a), neg_add_cancel_right] })
      (ha (T + 1) (by omega)) (hb T le_rfl) hu
  have back : ∀ t, (∀ c, ∀ u ∈ U V, E (t + 1) (c + u) = E (t + 1) c) →
      ∀ c, ∀ u ∈ U V, E t (c + u) = E t c := by
    intro t h c u hu
    have h1 := h (F N G c) _ (F_mem N G hu c)
    rw [add_sub_cancel] at h1
    have h2 := hE t c u hu
    rw [h1, sub_self] at h2
    exact sub_eq_zero.1 h2.symm
  have down : ∀ s t, T + 1 = t + s → ∀ c, ∀ u ∈ U V, E t (c + u) = E t c := by
    intro s
    induction s with
    | zero => intro t h; obtain rfl : t = T + 1 := by omega
              exact late
    | succ s ih => intro t h; exact back t (ih (t + 1) (by omega))
  intro t
  by_cases h : t ≤ T + 1
  · exact down (T + 1 - t) t (by omega)
  · intro c u hu
    obtain ⟨s, rfl⟩ : ∃ s, t = s + 1 := ⟨t - 1, by omega⟩
    revert c
    exact U_le (T := { carrier := {u | ∀ c, E (s + 1) (c + u) = E (s + 1) c}
                       zero_mem' := fun c => by rw [add_zero]
                       add_mem' := fun {a b} ha hb c => by rw [← add_assoc, hb, ha]
                       neg_mem' := fun {a} ha c => by
                         rw [← ha (c + -a), neg_add_cancel_right] })
      (ha (s + 1) (by omega)) (hb s (by omega)) hu

/-- **General form with explicit time.** As `no_conserved_general`, for densities `h t` that may
change with the tick `t = 0, 1, 2, …`, all with the same finite window. -/
theorem no_conserved_general_time {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} (hN : IsNbr N e)
    (hG : IsRounding C G) (h : ℕ → V → Cfg V → A) (R : Finset V) (hl : ∀ t, LocalOn R (h t))
    (hcons : ∀ t c c', FinDiff c c' → tot (h (t + 1)) (F N G c) (F N G c') = tot (h t) c c')
    (t : ℕ) (c c' : Cfg V) (hd : FinDiff c c') : tot (h t) c c' = 0 := by
  choose E hE using fun t => exists_pot (hl t)
  have hC : ∀ t, Cons2 N G (E t) (E (t + 1)) := fun t c u hu => by
    have h1 : FinDiff c (c + u) := finDiff_iff.2 (by rwa [add_sub_cancel_left])
    rw [hE t _ _ h1, hE (t + 1) _ _ (finDiff_iff.2 (F_mem N G hu c)), hcons t _ _ h1]
  have hp : ∀ a s : V, s ≠ a → (P a : Cfg V).1 s = 0 ∧ (P a : Cfg V).2 s = 0 := fun a s hs => by
    simp [P, hs]
  have hy : ∀ a s : V, s ≠ a → (Y a : Cfg V).1 s = 0 ∧ (Y a : Cfg V).2 s = 0 := fun a s hs => by
    simp [Y, hs]
  have := const_on_U2 hN hG hC (Finset.image₂ (fun x y => x - y) R R)
    (fun t a b hab => ⟨pot_ind (hl t) (hE t) (Y_mem a) (hy a) (hy b) hab,
      pot_ind (hl t) (hE t) (P_mem a) (hp a) (hy b) hab,
      pot_ind (hl t) (hE t) (Y_mem a) (hy a) (hp b) hab⟩)
    t c (c' - c) (finDiff_iff.1 hd)
  rw [← hE t _ _ hd, ← this, add_sub_cancel, sub_self]

end order

/-! ### The lattice `ℤ^d` -/

/-- **Theorem 1 with explicit time.**
Setting as in `rounded_rule_no_conserved_quantity`: `ℤ^d`, `d ≥ 1`, whole-number values, rule
`x' = ⌊(S x + r)/C⌋ - x_before`, `C ≥ 2`, any `r`.
Statement: let `h t n` be densities that may also depend on the tick `t = 0, 1, 2, …`, all with the
same finite window `R`. Suppose that for every tick `t` and all pairs of states differing at
finitely many cells, the total change measured with `h (t+1)` after the step equals the total change
measured with `h t` before it. Then the total change measured with `h t` is zero, for every `t` and
all such pairs.
What it does NOT state: nothing if the window grows with `t` (any quantity can be carried along
with the inverse rule, and its window then grows); nothing for values mod `q`, or for quantities that are not
sums of finite-window densities. -/
theorem rounded_rule_no_time_dependent_quantity {d : ℕ} (hd : 1 ≤ d) {C : ℤ} (hC : 2 ≤ C) (r : ℤ)
    {A : Type*} [AddCommGroup A] (h : ℕ → (Fin d → ℤ) → Cfg (Fin d → ℤ) → A)
    (R : Finset (Fin d → ℤ)) (hlocal : ∀ t, LocalOn R (h t))
    (hcons : ∀ t c c', FinDiff c c' →
      tot (h (t + 1)) (step C r c) (step C r c') = tot (h t) c c') :
    ∀ t c c', FinDiff c c' → tot (h t) c c' = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  have hF : step C r = F (nbr (k + 1)) (fun s => ⌊((s + r : ℤ) : ℚ) / C⌋) := by
    funext c; unfold step F; simp only [S_nbr]
  rw [hF] at hcons
  exact no_conserved_general_time (V := Lex (Fin (k + 1) → ℤ)) (isNbr_nbr k)
    (isRounding_floor hC r) h R hlocal hcons

/-- The same with ticks `t ∈ ℤ`; same scope and limits. -/
theorem rounded_rule_no_time_dependent_quantity_int {d : ℕ} (hd : 1 ≤ d) {C : ℤ} (hC : 2 ≤ C)
    (r : ℤ) {A : Type*} [AddCommGroup A] (h : ℤ → (Fin d → ℤ) → Cfg (Fin d → ℤ) → A)
    (R : Finset (Fin d → ℤ)) (hlocal : ∀ t, LocalOn R (h t))
    (hcons : ∀ t c c', FinDiff c c' →
      tot (h (t + 1)) (step C r c) (step C r c') = tot (h t) c c') :
    ∀ t c c', FinDiff c c' → tot (h t) c c' = 0 := by
  intro t c c' hcc
  have := rounded_rule_no_time_dependent_quantity hd hC r (fun s : ℕ => h (t + s)) R
    (fun s => hlocal _) (fun s c c' hcc => by
      have := hcons (t + s) c c' hcc
      rwa [add_assoc] at this) 0 c c' hcc
  simpa using this

lemma step_finDiff {d : ℕ} (C r : ℤ) {c c' : Cfg (Fin d → ℤ)} (hd : FinDiff c c') :
    FinDiff (step C r c) (step C r c') := by
  have hF : ∀ x : Cfg (Fin d → ℤ), step C r x =
      F (nbr d) (fun s => ⌊((s + r : ℤ) : ℚ) / C⌋) x := fun x => by
    unfold step F; simp only [S_nbr]
  rw [hF, hF, finDiff_iff]
  have := F_mem (nbr d) (fun s => ⌊((s + r : ℤ) : ℚ) / C⌋) (finDiff_iff.1 hd) c
  rwa [add_sub_cancel] at this

/-- If `h` has a finite window, so has `h` read after one step. -/
lemma LocalOn.comp_step {d : ℕ} (C r : ℤ) {A : Type*} [AddCommGroup A]
    {h : (Fin d → ℤ) → Cfg (Fin d → ℤ) → A} {R : Finset (Fin d → ℤ)} (hl : LocalOn R h) :
    LocalOn (R ∪ Finset.image₂ (fun x y => x + y) R (nbr d)) (fun n c => h n (step C r c)) := by
  intro n c c' hh
  refine hl n _ _ fun v hv => ?_
  have h1 := hh v (Finset.mem_union_left _ hv)
  refine ⟨h1.2, ?_⟩
  have h2 : S (nbr d) c.2 (n + v) = S (nbr d) c'.2 (n + v) := Finset.sum_congr rfl fun w hw => by
    rw [add_assoc]
    exact (hh (v + w) (Finset.mem_union_right _ (Finset.mem_image₂.2 ⟨v, hv, w, hw, rfl⟩))).2
  rw [S_nbr, S_nbr] at h2
  simp only [step, h1.1, h2]

lemma LocalOn.comp_iterate {d : ℕ} (C r : ℤ) {A : Type*} [AddCommGroup A]
    {h : (Fin d → ℤ) → Cfg (Fin d → ℤ) → A} {R : Finset (Fin d → ℤ)} (hl : LocalOn R h) (j : ℕ) :
    ∃ R', LocalOn R' (fun n c => h n ((step C r)^[j] c)) := by
  induction j with
  | zero => exact ⟨R, hl⟩
  | succ j ih =>
    obtain ⟨R', h'⟩ := ih
    exact ⟨R' ∪ Finset.image₂ (fun x y => x + y) R' (nbr d), h'.comp_step C r⟩

/-- **Nothing is kept by `k` steps.** Same setting. If the total change of finite-window densities
`h` is the same before and after `k` steps of the rounded rule, for one fixed `k ≥ 1` and all pairs
of states differing at finitely many cells, then it is always zero.
What it does NOT state: nothing for `k` that depends on the state, or for periodic orbits, where
functions of the orbit are of course kept. -/
theorem rounded_rule_no_quantity_kept_by_k_steps {d : ℕ} (hd : 1 ≤ d) {C : ℤ} (hC : 2 ≤ C) (r : ℤ)
    {k : ℕ} (hk : 1 ≤ k) {A : Type*} [AddCommGroup A]
    (h : (Fin d → ℤ) → Cfg (Fin d → ℤ) → A) (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' →
      tot h ((step C r)^[k] c) ((step C r)^[k] c') = tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 := by
  choose Q hQ using fun j => hlocal.comp_iterate C r j
  -- at tick `t`, read `h` after the steps that are missing to the next multiple of `k`
  let j : ℕ → ℕ := fun t => k - 1 - t % k
  have key := rounded_rule_no_time_dependent_quantity hd hC r
    (fun t n c => h n ((step C r)^[j t] c)) ((Finset.range k).biUnion Q)
    (fun t n c c' hh => hQ (j t) n c c' fun v hv => hh v
      (Finset.mem_biUnion.2 ⟨j t, Finset.mem_range.2 (by simp only [j]; omega), hv⟩))
    (fun t c c' hcc => by
      show tot h ((step C r)^[j (t + 1)] (step C r c)) ((step C r)^[j (t + 1)] (step C r c')) =
        tot h ((step C r)^[j t] c) ((step C r)^[j t] c')
      have hlt := Nat.mod_lt t hk
      rw [← Function.iterate_succ_apply, ← Function.iterate_succ_apply]
      by_cases hw : t % k + 1 = k
      · have h0 : (t + 1) % k = 0 := by
          have := Nat.div_add_mod t k
          rw [show t + 1 = k * (t / k + 1) by rw [Nat.mul_add, mul_one]; omega]
          exact Nat.mul_mod_right _ _
        have h1 : j (t + 1) + 1 = k := by simp only [j, h0]; omega
        have h2 : j t = 0 := by simp only [j]; omega
        rw [Nat.succ_eq_add_one, h1, h2]
        exact hcons c c' hcc
      · have h0 : (t + 1) % k = t % k + 1 := by
          have := Nat.div_add_mod t k
          rw [show t + 1 = (t % k + 1) + k * (t / k) by omega, Nat.add_mul_mod_self_left]
          exact Nat.mod_eq_of_lt (by omega)
        have h1 : j (t + 1) + 1 = j t := by simp only [j, h0]; omega
        rw [Nat.succ_eq_add_one, h1])
  intro c c' hcc
  have h2 := key (k - 1) c c' hcc
  have h3 : j (k - 1) = 0 := by
    simp only [j]; rw [Nat.mod_eq_of_lt (by omega)]; omega
  simpa only [h3, Function.iterate_zero, id_eq] using h2

/-- **Nothing alternates in sign.** Same setting. If one step turns the total change of finite-window
densities `h` into its negative, for all pairs of states differing at finitely many cells, then it
is always zero. Same limits as `rounded_rule_no_conserved_quantity`. -/
theorem rounded_rule_no_alternating_quantity {d : ℕ} (hd : 1 ≤ d) {C : ℤ} (hC : 2 ≤ C) (r : ℤ)
    {A : Type*} [AddCommGroup A] (h : (Fin d → ℤ) → Cfg (Fin d → ℤ) → A)
    (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (step C r c) (step C r c') = -tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 :=
  rounded_rule_no_quantity_kept_by_k_steps hd hC r (k := 2) (by norm_num) h R hlocal
    fun c c' hcc => by
      show tot h (step C r (step C r c)) (step C r (step C r c')) = _
      rw [hcons _ _ (step_finDiff C r hcc), hcons c c' hcc, neg_neg]

end Rounded

#print axioms Rounded.no_conserved_general_time
#print axioms Rounded.rounded_rule_no_time_dependent_quantity
#print axioms Rounded.rounded_rule_no_time_dependent_quantity_int
#print axioms Rounded.rounded_rule_no_quantity_kept_by_k_steps
#print axioms Rounded.rounded_rule_no_alternating_quantity
