import Mathlib

set_option linter.unusedSectionVars false

open Finset

namespace Rounded

/-- A state: the pair (previous values `p`, present values `y`). -/
abbrev Cfg (V : Type*) := (V → ℤ) × (V → ℤ)

/-- Sum over the neighbours `n + v`, `v ∈ N`. -/
def S {V : Type*} [Add V] (N : Finset V) (y : V → ℤ) (n : V) : ℤ := ∑ v ∈ N, y (n + v)

/-- One time step `(p, y) ↦ (y, G (S y) - p)`. -/
def F {V : Type*} [Add V] (N : Finset V) (G : ℤ → ℤ) (c : Cfg V) : Cfg V :=
  (c.2, fun n => G (S N c.2 n) - c.1 n)

/-- The inverse step. -/
def Finv {V : Type*} [Add V] (N : Finset V) (G : ℤ → ℤ) (c : Cfg V) : Cfg V :=
  (fun n => G (S N c.1 n) - c.2 n, c.1)

section basics
variable {V : Type*} [AddCommGroup V] [DecidableEq V] {A : Type*} [AddCommGroup A]

def P (n : V) : Cfg V := (Pi.single n 1, 0)
def Y (n : V) : Cfg V := (0, Pi.single n 1)

/-- Finite changes. -/
def U (V : Type*) [AddCommGroup V] [DecidableEq V] : AddSubgroup (Cfg V) :=
  AddSubgroup.closure (Set.range P ∪ Set.range Y)

lemma P_mem (n : V) : P n ∈ U V := AddSubgroup.subset_closure (Or.inl ⟨n, rfl⟩)
lemma Y_mem (n : V) : Y n ∈ U V := AddSubgroup.subset_closure (Or.inr ⟨n, rfl⟩)

lemma F_Finv (N : Finset V) (G : ℤ → ℤ) (c : Cfg V) : F N G (Finv N G c) = c := by
  ext n <;> simp [F, Finv]

lemma S_add (N : Finset V) (y : V → ℤ) (σ : ℤ) (n s : V) :
    S N (y + σ • Pi.single n 1) s = S N y s + if n - s ∈ N then σ else 0 := by
  have h : ∀ v, (s + v = n) ↔ (v = n - s) := fun v => by
    rw [eq_sub_iff_add_eq, add_comm]
  simp [S, sum_add_distrib, Pi.single_apply, h]

lemma F_P (N : Finset V) (G : ℤ → ℤ) (c : Cfg V) (z : ℤ) (n : V) :
    F N G (c + z • P n) = F N G c + (-z) • Y n := by
  ext s <;> simp [F, P, Y]
  ring_nf

lemma F_Y (N : Finset V) (G : ℤ → ℤ) (c : Cfg V) (σ : ℤ) (n : V) :
    F N G (c + σ • Y n) = F N G c + (σ • P n +
      ∑ v ∈ N, (G (S N c.2 (n - v) + σ) - G (S N c.2 (n - v))) • Y (n - v)) := by
  have h : ∀ s v : V, (s = n - v) ↔ (v = n - s) := fun s v => by
    constructor <;> rintro rfl <;> abel
  ext s
  · simp [F, P, Y, Prod.fst_sum]
  · have := S_add N c.2 σ n s
    simp only [F, P, Y, Prod.snd_add, Prod.smul_snd, this, Prod.snd_sum, Pi.add_apply,
      Finset.sum_apply, Pi.smul_apply, Pi.single_apply, h, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', smul_zero, Pi.zero_apply, Prod.fst_add, Prod.smul_fst, add_zero, zero_add]
    split_ifs with h1
    · rw [sub_sub_cancel]; ring_nf
    · ring_nf

/-- Mixed difference. -/
def M (E : Cfg V → A) (c u v : Cfg V) : A := E (c + u + v) - E (c + u) - E (c + v) + E c

/-- `u` and `v` do not interact. -/
def Ind (E : Cfg V → A) (u v : Cfg V) : Prop := ∀ c, M E c u v = 0

lemma M_symm (E : Cfg V → A) (c u v : Cfg V) : M E c u v = M E c v u := by
  unfold M; rw [add_right_comm c u v]; abel

lemma M_add_left (E : Cfg V → A) (c u u' v : Cfg V) :
    M E c (u + u') v = M E c u v + M E (c + u) u' v := by
  unfold M
  rw [← add_assoc c u u', add_right_comm c u v]; abel

lemma M_add_right (E : Cfg V → A) (c u v v' : Cfg V) :
    M E c u (v + v') = M E c u v + M E (c + v) u v' := by
  rw [M_symm, M_add_left, M_symm, M_symm E (c + v)]

lemma M_zero (E : Cfg V → A) (c v : Cfg V) : M E c 0 v = 0 := by simp [M]

lemma Ind.symm {E : Cfg V → A} {u v : Cfg V} (h : Ind E u v) : Ind E v u := fun c => by
  rw [M_symm]; exact h c

/-- Everything that does not interact with `u` is a subgroup. -/
def IndS (E : Cfg V → A) (u : Cfg V) : AddSubgroup (Cfg V) where
  carrier := {v | Ind E u v}
  zero_mem' := fun c => by simp [M]
  add_mem' := fun {a b} ha hb c => by rw [M_add_right, ha c, hb (c + a), add_zero]
  neg_mem' := fun {a} ha c => by
    have := ha (c + -a)
    have h2 := M_add_right E c u (-a) a
    rw [this, add_zero, neg_add_cancel, M_symm, M_zero] at h2
    exact h2.symm

lemma mem_IndS {E : Cfg V → A} {u v : Cfg V} : v ∈ IndS E u ↔ Ind E u v := Iff.rfl

lemma Ind.zsmul_right {E : Cfg V → A} {u v : Cfg V} (h : Ind E u v) (z : ℤ) : Ind E u (z • v) :=
  (IndS E u).zsmul_mem h z

lemma Ind.zsmul_left {E : Cfg V → A} {u v : Cfg V} (h : Ind E u v) (z : ℤ) : Ind E (z • u) v :=
  (h.symm.zsmul_right z).symm

/-- `E` changes by the same amount before and after a step, for all finite changes. -/
def Cons (N : Finset V) (G : ℤ → ℤ) (E : Cfg V → A) : Prop :=
  ∀ c, ∀ u ∈ U V, E (F N G (c + u)) - E (F N G c) = E (c + u) - E c

lemma M_F {N : Finset V} {G : ℤ → ℤ} {E : Cfg V → A} (hE : Cons N G E) {c u v u' v' : Cfg V}
    (hu : u ∈ U V) (hv : v ∈ U V) (h1 : F N G (c + u) = F N G c + u')
    (h2 : F N G (c + v) = F N G c + v') (h3 : F N G (c + u + v) = F N G (c + u) + v') :
    M E (F N G c) u' v' = M E c u v := by
  have a := hE c u hu
  have b := hE c v hv
  have d := hE c (u + v) ((U V).add_mem hu hv)
  rw [← add_assoc, h3, h1] at d
  rw [h1] at a
  rw [h2] at b
  unfold M
  rw [sub_eq_iff_eq_add] at a b d
  rw [a, b, d]; abel

lemma U_le {T : AddSubgroup (Cfg V)} (h1 : ∀ n, P n ∈ T) (h2 : ∀ n, Y n ∈ T) : U V ≤ T := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro _ (⟨n, rfl⟩ | ⟨n, rfl⟩)
  exacts [h1 n, h2 n]

lemma swap_mem {u : Cfg V} (hu : u ∈ U V) : u.swap ∈ U V :=
  U_le (T := (U V).comap (AddEquiv.prodComm (M := V → ℤ) (N := V → ℤ)).toAddMonoidHom)
    (fun n => Y_mem n) (fun n => P_mem n) hu

/-- Finite changes stay finite under a step. -/
lemma F_mem (N : Finset V) (G : ℤ → ℤ) {u : Cfg V} (hu : u ∈ U V) (c : Cfg V) :
    F N G (c + u) - F N G c ∈ U V := by
  revert c
  refine U_le (T := { carrier := {u | ∀ c, F N G (c + u) - F N G c ∈ U V}
                      zero_mem' := fun c => by simp [(U V).zero_mem]
                      add_mem' := fun {a b} ha hb c => by
                        have := (U V).add_mem (hb (c + a)) (ha c)
                        rwa [sub_add_sub_cancel, add_assoc] at this
                      neg_mem' := fun {a} ha c => by
                        have := (U V).neg_mem (ha (c + -a))
                        rwa [neg_add_cancel_right, neg_sub] at this }) ?_ ?_ hu
  · intro n c
    have := F_P N G c 1 n
    rw [one_smul] at this
    rw [this, add_sub_cancel_left]
    exact (U V).zsmul_mem (Y_mem _) _
  · intro n c
    have := F_Y N G c 1 n
    rw [one_smul] at this
    rw [this, add_sub_cancel_left]
    exact (U V).add_mem ((U V).zsmul_mem (P_mem _) _)
      ((U V).sum_mem fun v _ => (U V).zsmul_mem (Y_mem _) _)

end basics

section order
variable {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
  {A : Type*} [AddCommGroup A]

/-- The rounding function: non-decreasing, and `C` units of input give exactly one of output. -/
structure IsRounding (C : ℤ) (G : ℤ → ℤ) : Prop where
  two_le : 2 ≤ C
  mono : Monotone G
  step : ∀ s, G (s + C) = G s + 1

lemma IsRounding.step_mul {C : ℤ} {G : ℤ → ℤ} (h : IsRounding C G) (s b : ℤ) :
    G (s + C * b) = G s + b := by
  induction b using Int.induction_on with
  | zero => simp
  | succ i ih =>
    have := h.step (s + C * i)
    rw [show s + C * ((i : ℤ) + 1) = s + C * i + C by ring, this, ih]; ring
  | pred i ih =>
    have := h.step (s + C * (-(i : ℤ) - 1))
    rw [show s + C * (-(i : ℤ) - 1) + C = s + C * (-(i : ℤ)) by ring, ih] at this
    linarith

lemma IsRounding.surj {C : ℤ} {G : ℤ → ℤ} (h : IsRounding C G) (b : ℤ) : ∃ s, G s = b :=
  ⟨0 + C * (b - G 0), by rw [h.step_mul]; ring⟩

lemma IsRounding.unit {C : ℤ} {G : ℤ → ℤ} (h : IsRounding C G) (s : ℤ) :
    G (s + 1) - G s = 0 ∨ G (s + 1) - G s = 1 := by
  have h1 := h.mono (show s ≤ s + 1 by omega)
  have h2 := h.mono (show s + 1 ≤ s + C by have := h.two_le; omega)
  rw [h.step] at h2; omega

lemma IsRounding.flat {C : ℤ} {G : ℤ → ℤ} (h : IsRounding C G) : ∃ s, G (s + 1) - G s = 0 := by
  by_contra hn
  push Not at hn
  have h1 := (h.unit 0).resolve_left (hn 0)
  have h2 := (h.unit (0 + 1)).resolve_left (hn _)
  have h3 := h.mono (show (0 : ℤ) + 1 + 1 ≤ 0 + C by have := h.two_le; omega)
  rw [h.step] at h3; omega

lemma IsRounding.cross {C : ℤ} {G : ℤ → ℤ} (h : IsRounding C G) : ∃ s, G (s + 1) - G s = 1 := by
  by_contra hn
  push Not at hn
  have h1 : ∀ k : ℕ, G k = G 0 := by
    intro k
    induction k with
    | zero => simp
    | succ k ih => have := (h.unit k).resolve_right (hn _); push_cast; omega
  have h2 := h1 C.toNat
  have h3 := h.step 0
  rw [Int.toNat_of_nonneg (by have := h.two_le; omega)] at h2
  rw [zero_add] at h3; omega

/-- Neighbour set: `e` and `-e` are its largest and smallest members. -/
structure IsNbr (N : Finset V) (e : V) : Prop where
  pos : 0 < e
  mem : e ∈ N
  neg_mem : -e ∈ N
  le : ∀ v ∈ N, v ≤ e
  ge : ∀ v ∈ N, -e ≤ v
  arch : ∀ v : V, ∃ k : ℕ, v < k • e

/-- Transport law: the leading interaction moves by one cell per step. -/
lemma transport {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons N G E) {D : V}
    (hyy : ∀ a b : V, D - e < a - b → Ind E (Y a) (Y b))
    (hpp : ∀ a b : V, D - e < a - b → Ind E (P a) (P b))
    (hpy : ∀ a b : V, D < a - b → Ind E (P a) (Y b))
    (hyp : ∀ a b : V, D < a - b → Ind E (Y a) (P b)) (c : Cfg V) (σ b : ℤ) (n : V) :
    M E c (σ • P n) (b • Y (n - D)) =
      - M E (Finv N G (c + σ • P n))
        ((-(G (S N c.1 (n - e) + σ) - G (S N c.1 (n - e)))) • P (n - e))
        ((C * b) • Y (n - D - e)) := by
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
    have h1 := M_F hE (c := Finv N G c) (u := σ • Y n) (v := (C * b) • Y m)
      ((U V).zsmul_mem (Y_mem _) _) ((U V).zsmul_mem (Y_mem _) _) (F_Y N G _ σ n) (hY _) (hY _)
    rw [F_Finv] at h1
    rw [show (∑ v ∈ N, d v • Y (n - v) : Cfg V) = ∑ v ∈ N, (G (S N (Finv N G c).2 (n - v) + σ)
      - G (S N (Finv N G c).2 (n - v))) • Y (n - v) from rfl, h1]
    refine ((hyy n m ?_).zsmul_left _).zsmul_right _ _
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
      M E (Finv N G (c + σ • P n)) ((-(d e)) • P (n - e)) ((C * b) • Y m) := by
    have h1 := M_F hE (c := Finv N G (c + σ • P n)) (u := (-(d e)) • P (n - e))
      (v := (C * b) • Y m) ((U V).zsmul_mem (P_mem _) _) ((U V).zsmul_mem (Y_mem _) _)
      (F_P N G _ _ _) (hY _) (hY _)
    rwa [F_Finv, neg_neg] at h1
  rw [hD, hEE] at hB
  exact eq_neg_of_add_eq_zero_left hB

lemma S_split {N : Finset V} {e : V} (hN : IsNbr N e) (f : V → ℤ) (j : V) :
    S N f (j + e) = f j + ∑ v ∈ N.erase (-e), f (j + e + v) := by
  unfold S
  rw [← add_sum_erase N _ hN.neg_mem, add_neg_cancel_right]

/-- A family of states that differ only behind a front at `j`, with every value taken at `j`:
some member has no leading interaction at `n = j + 2 (i+1) e`. -/
lemma front {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons N G E) {D : V}
    (hyy : ∀ a b : V, D - e < a - b → Ind E (Y a) (Y b))
    (hpp : ∀ a b : V, D - e < a - b → Ind E (P a) (P b))
    (hpy : ∀ a b : V, D < a - b → Ind E (P a) (Y b))
    (hyp : ∀ a b : V, D < a - b → Ind E (Y a) (P b)) (i : ℕ) :
    ∀ (j n : V), n = j + (2 * (i + 1)) • e → ∀ σ : ℤ, (σ = 0 ∨ σ = 1 ∨ σ = -1) → ∀ (b : ℤ)
      (c : ℤ → Cfg V), (∀ t s, j < s → (c t).1 s = (c 0).1 s) → (∀ x, ∃ t, (c t).1 j = x) →
      (∀ t s, j ≤ s → (c t).2 s = (c 0).2 s) →
      ∃ t, M E (c t) (σ • P n) (b • Y (n - D)) = 0 := by
  have he := hN.pos
  have hgt : ∀ (j v : V), v ∈ N.erase (-e) → j < j + e + v := fun j v hv => by
    have : -e < v := lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
    rw [add_assoc]
    exact lt_add_of_pos_right _ (by rw [add_comm]; exact neg_lt_iff_pos_add.1 this)
  induction i with
  | zero =>
    intro j n hn σ hσ b c h1 h2 h3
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
    rw [transport hN hG hE hyy hpp hpy hyp, hS, hs, neg_zero, zero_smul, M_zero, neg_zero]
  | succ i ih =>
    intro j n hn σ hσ b c h1 h2 h3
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
    suffices H : ∃ t, M E (Finv N G (c t + σ • P n)) ((-d) • P (n - e))
        ((C * b) • Y (n - e - D)) = 0 by
      obtain ⟨t, ht⟩ := H
      refine ⟨t, ?_⟩
      rw [transport hN hG hE hyy hpp hpy hyp, hS, ← hd, sub_right_comm, ht, neg_zero]
    refine ih (j + e) (n - e) hn' (-d) hd3 (C * b)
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

/-- The leading `p`-`y` interaction vanishes. -/
lemma kill {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons N G E) {D : V}
    (hyy : ∀ a b : V, D - e < a - b → Ind E (Y a) (Y b))
    (hpp : ∀ a b : V, D - e < a - b → Ind E (P a) (P b))
    (hpy : ∀ a b : V, D < a - b → Ind E (P a) (Y b))
    (hyp : ∀ a b : V, D < a - b → Ind E (Y a) (P b)) (n : V) : Ind E (P n) (Y (n - D)) := by
  intro c
  have he := hN.pos
  obtain ⟨k, hk⟩ := hN.arch (D - e)
  set j := n - (2 * (k + 1)) • e with hj
  have hjn : j < n := sub_lt_self _ (nsmul_pos he (by omega))
  have hI : Ind E (P n) (P j) := hpp _ _ (by
    rw [hj, sub_sub_cancel]
    exact hk.trans (nsmul_lt_nsmul_left he (by omega)))
  have hj' : ∀ t s, (c + t • P j : Cfg V).1 s = c.1 s + if s = j then t else 0 := fun t s => by
    simp [P, Pi.single_apply]
  obtain ⟨t, ht⟩ := front hN hG hE hyy hpp hpy hyp k j n (by rw [hj]; abel) 1 (by simp) 1
    (fun t => c + t • P j) (fun t s hs => by rw [hj', hj', if_neg hs.ne', if_neg hs.ne'])
    (fun x => ⟨x - c.1 j, by rw [hj', if_pos rfl]; ring⟩) (fun t s _ => by simp [P])
  rw [one_smul, one_smul] at ht
  have h1 := M_add_right E c (P n) (t • P j) (Y (n - D))
  have h2 := M_add_right E c (P n) (Y (n - D)) (t • P j)
  rw [hI.zsmul_right t _, ht, add_comm (t • P j)] at h1
  rw [hI.zsmul_right t _, h1] at h2
  simpa using h2.symm

/-- Time reversal turns a conserved quantity into a conserved quantity. -/
lemma Cons.swap {N : Finset V} {G : ℤ → ℤ} {E : Cfg V → A} (hE : Cons N G E) :
    Cons N G (fun c => E c.swap) := by
  intro c u hu
  have h := hE (F N G c).swap _ (swap_mem (F_mem N G hu c))
  have h1 : F N G (F N G c).swap = c.swap := F_Finv N G c.swap
  have h2 : F N G (F N G (c + u)).swap = (c + u).swap := F_Finv N G (c + u).swap
  have h3 : (F N G c).swap + (F N G (c + u) - F N G c).swap = (F N G (c + u)).swap := by
    rw [← Prod.swap_add, add_sub_cancel]
  rw [h3, h1, h2] at h
  exact h.symm

lemma Ind_pp_iff {N : Finset V} {G : ℤ → ℤ} {E : Cfg V → A} (hE : Cons N G E) (a b : V) :
    Ind E (P a) (P b) ↔ Ind E (Y a) (Y b) := by
  have key : ∀ c, M E (F N G c) ((-1 : ℤ) • Y a) ((-1 : ℤ) • Y b) = M E c (P a) (P b) := by
    intro c
    have h : ∀ (x : Cfg V) n, F N G (x + P n) = F N G x + (-1 : ℤ) • Y n := fun x n => by
      have := F_P N G x 1 n; rwa [one_smul] at this
    exact M_F hE (P_mem a) (P_mem b) (h c a) (h c b) (h _ b)
  constructor
  · intro h
    have h1 : Ind E ((-1 : ℤ) • Y a) ((-1 : ℤ) • Y b) := fun c => by
      rw [← F_Finv N G c, key]; exact h _
    simpa using (h1.zsmul_left (-1)).zsmul_right (-1)
  · intro h c
    rw [← key]; exact (h.zsmul_left _).zsmul_right _ _

/-- A non-empty relation of bounded range has a pair at the leading distance. -/
lemma exMax (R : Finset V) (Q : V → V → Prop) (hR : ∀ a b, Q a b → a - b ∈ R)
    (h : ∃ a b, Q a b) : ∃ a b, Q a b ∧ ∀ a' b', a - b < a' - b' → ¬ Q a' b' := by
  classical
  obtain ⟨a, b, hab⟩ := h
  obtain ⟨x, hx, hmax⟩ := (R.filter fun v => ∃ a b, a - b = v ∧ Q a b).exists_max_image id
    ⟨a - b, mem_filter.2 ⟨hR a b hab, a, b, rfl, hab⟩⟩
  obtain ⟨-, a, b, rfl, hQ⟩ := mem_filter.1 hx
  exact ⟨a, b, hQ, fun a' b' hlt hQ' =>
    absurd (hmax _ (mem_filter.2 ⟨hR a' b' hQ', a', b', rfl, hQ'⟩)) (not_le.2 hlt)⟩

/-- All interactions vanish. -/
lemma all_ind {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons N G E) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b)) (a b : V) :
    Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b) := by
  have he := hN.pos
  have both : ∀ D : V, (∀ a b : V, D - e < a - b → Ind E (Y a) (Y b)) →
      (∀ a b : V, D < a - b → ¬ (¬ Ind E (P a) (Y b) ∨ ¬ Ind E (Y a) (P b))) →
      ∀ n, Ind E (P n) (Y (n - D)) ∧ Ind E (Y n) (P (n - D)) := by
    intro D hyy hQ n
    have hpp : ∀ a b : V, D - e < a - b → Ind E (P a) (P b) := fun a b h =>
      (Ind_pp_iff hE a b).2 (hyy a b h)
    have hpy : ∀ a b : V, D < a - b → Ind E (P a) (Y b) := fun a b h => by
      have := hQ a b h; tauto
    have hyp : ∀ a b : V, D < a - b → Ind E (Y a) (P b) := fun a b h => by
      have := hQ a b h; tauto
    refine ⟨kill hN hG hE hyy hpp hpy hyp n, fun c => ?_⟩
    exact kill (E := fun c => E c.swap) hN hG hE.swap (fun a b h c => hpp a b h c.swap)
      (fun a b h c => hyy a b h c.swap) (fun a b h c => hyp a b h c.swap)
      (fun a b h c => hpy a b h c.swap) n c.swap
  have hQR : ∀ a b, (¬ Ind E (P a) (Y b) ∨ ¬ Ind E (Y a) (P b)) → a - b ∈ R := fun a b h => by
    by_contra hn; have := hR a b hn; tauto
  have yy : ∀ a b, Ind E (Y a) (Y b) := by
    by_contra hn
    push Not at hn
    obtain ⟨a, b, hab, hm⟩ := exMax R (fun a b => ¬ Ind E (Y a) (Y b))
      (fun a b h => by by_contra hn; exact h (hR a b hn).1) hn
    simp only [not_not] at hm
    by_cases hQ : ∃ a' b', (¬ Ind E (P a') (Y b') ∨ ¬ Ind E (Y a') (P b')) ∧
        a - b + e ≤ a' - b'
    · obtain ⟨a', b', h1, h2⟩ := hQ
      obtain ⟨a1, b1, hq, hmax⟩ := exMax R _ hQR ⟨a', b', h1⟩
      have hD : a - b + e ≤ a1 - b1 := by
        by_contra hlt
        exact hmax a' b' ((not_le.1 hlt).trans_le h2) h1
      have := both (a1 - b1) (fun x y h => hm x y ((le_sub_iff_add_le.2 hD).trans_lt h)) hmax a1
      rw [sub_sub_cancel] at this
      tauto
    · have h1 : Ind E (P a) (Y (b - e)) ∧ Ind E (Y a) (P (b - e)) := by
        by_contra h
        exact hQ ⟨a, b - e, by tauto, le_of_eq (by abel)⟩
      apply hab
      set w : Cfg V := (C * 1) • P (b - e) + ∑ v ∈ N, (1 : ℤ) • Y (b - e - v) with hw
      have hY : ∀ x : Cfg V, F N G (x + (C * 1) • Y (b - e)) = F N G x + w := fun x => by
        rw [F_Y, hw]
        congr 2
        exact sum_congr rfl fun v _ => by rw [hG.step_mul]; congr 1; ring
      have h2 : Ind E (Y a) w := by
        have h3 : Ind E ((-1 : ℤ) • Y a) w := fun c => by
          have := M_F hE (c := Finv N G c) (u := (1 : ℤ) • P a) (v := (C * 1) • Y (b - e))
            ((U V).zsmul_mem (P_mem _) _) ((U V).zsmul_mem (Y_mem _) _)
            (F_P N G _ _ _) (hY _) (hY _)
          rw [F_Finv] at this
          rw [this]
          exact (h1.1.zsmul_left _).zsmul_right _ _
        simpa using h3.zsmul_left (-1)
      rw [hw, ← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add, sub_add_cancel, one_smul] at h2
      have h4 : Ind E (Y a) (∑ v ∈ N.erase (-e), (1 : ℤ) • Y (b - e - v)) :=
        (IndS E (Y a)).sum_mem fun v hv => (IndS E _).zsmul_mem (hm _ _ (by
          have hve : -e < v := lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv))
            (ne_of_mem_erase hv).symm
          rw [show a - (b - e - v) = a - b + (v - -e) by abel]
          exact lt_add_of_pos_right _ (sub_pos.2 hve))) _
      have h5 := (IndS E (Y a)).sub_mem ((IndS E (Y a)).sub_mem h2 (h1.2.zsmul_right (C * 1))) h4
      rwa [add_sub_cancel_left, add_sub_cancel_right] at h5
  refine ⟨yy a b, ?_⟩
  by_contra hn
  obtain ⟨a1, b1, hq, hmax⟩ := exMax R _ hQR ⟨a, b, by tauto⟩
  have := both (a1 - b1) (fun x y _ => yy x y) hmax a1
  rw [sub_sub_cancel] at this
  tauto

/-- An interaction-free conserved quantity does not change at all. -/
lemma const_on_U {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} {E : Cfg V → A} (hN : IsNbr N e)
    (hG : IsRounding C G) (hE : Cons N G E) (R : Finset V)
    (hR : ∀ a b, a - b ∉ R → Ind E (Y a) (Y b) ∧ Ind E (P a) (Y b) ∧ Ind E (Y a) (P b))
    (c u : Cfg V) (hu : u ∈ U V) : E (c + u) = E c := by
  have he := hN.pos
  have H := all_ind hN hG hE R hR
  have hP : ∀ n, U V ≤ IndS E (P n) := fun n =>
    U_le (fun m => (Ind_pp_iff hE n m).2 (H n m).1) (fun m => (H n m).2.1)
  have hY : ∀ n, U V ≤ IndS E (Y n) := fun n => U_le (fun m => (H n m).2.2) (fun m => (H n m).1)
  have hUU : ∀ u ∈ U V, U V ≤ IndS E u := fun u hu =>
    U_le (fun n => Ind.symm (hP n hu)) (fun n => Ind.symm (hY n hu))
  have hsh : ∀ x w d, w ∈ U V → d ∈ U V → E (x + d + w) - E (x + d) = E (x + w) - E x := by
    intro x w d hw hd
    have := hUU d hd hw x
    unfold M at this
    rw [← sub_eq_zero, ← this]; abel
  have hb : ∀ m c, E (c + Y m) = E c := by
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
    have hE1 : ∀ t, E (c + (w + (G (K + t + 1) - G (K + t)) • Y m)) - E c =
        E (c0 + Y (m + e)) - E c0 := by
      intro t
      have h1 := hE (x t) _ (Y_mem (m + e))
      rw [hF, hsh c0 _ _ (Y_mem _) ((U V).zsmul_mem (Y_mem _) _)] at h1
      rw [← h1]
      have h2 : F N G (x t) = c + (F N G (x t) - F N G c0) := by
        rw [hc0, F_Finv]; abel
      rw [h2]
      exact (hsh c _ _ ((U V).add_mem hwU ((U V).zsmul_mem (Y_mem _) _))
        (F_mem N G ((U V).zsmul_mem (Y_mem _) _) c0)).symm
    obtain ⟨s1, hs1⟩ := hG.flat
    obtain ⟨s2, hs2⟩ := hG.cross
    have e1 := hE1 (s1 - K)
    have e2 := hE1 (s2 - K)
    rw [add_sub_cancel, hs1, zero_smul, add_zero] at e1
    rw [add_sub_cancel, hs2, one_smul, ← e1, sub_left_inj, ← add_assoc] at e2
    have h3 := hsh c (Y m) w (Y_mem m) hwU
    rw [e2, sub_self] at h3
    exact (sub_eq_zero.1 h3.symm)
  have ha : ∀ n c, E (c + P n) = E c := by
    intro n c
    have h1 := hE c _ (P_mem n)
    have h2 := F_P N G c 1 n
    rw [one_smul] at h2
    have h3 := hb n (F N G c + (-1 : ℤ) • Y n)
    rw [add_assoc, ← add_one_zsmul, neg_add_cancel, zero_smul, add_zero] at h3
    rw [h2, ← h3, sub_self] at h1
    exact sub_eq_zero.1 h1.symm
  revert c
  exact U_le (T := { carrier := {u | ∀ c, E (c + u) = E c}
                     zero_mem' := fun c => by rw [add_zero]
                     add_mem' := fun {a b} ha hb c => by rw [← add_assoc, hb, ha]
                     neg_mem' := fun {a} ha c => by
                       rw [← ha (c + -a), neg_add_cancel_right] }) ha hb hu

end order

section densities
variable {V : Type*} [AddCommGroup V] {A : Type*} [AddCommGroup A]

/-- Two states that differ at finitely many cells only. -/
def FinDiff (c c' : Cfg V) : Prop := {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}.Finite

/-- Total change `∑ₙ (hₙ c' - hₙ c)` of the densities `h` from state `c` to state `c'`. -/
noncomputable def tot (h : V → Cfg V → A) (c c' : Cfg V) : A := ∑ᶠ n, (h n c' - h n c)

/-- `hₙ` depends only on the values in the window `n + R`. -/
def LocalOn (R : Finset V) (h : V → Cfg V → A) : Prop :=
  ∀ n c c', (∀ v ∈ R, c.1 (n + v) = c'.1 (n + v) ∧ c.2 (n + v) = c'.2 (n + v)) → h n c = h n c'

lemma FinDiff.refl (c : Cfg V) : FinDiff c c := by simp [FinDiff]

lemma FinDiff.symm {c c' : Cfg V} (h : FinDiff c c') : FinDiff c' c := by
  unfold FinDiff at *; simpa only [ne_comm] using h

lemma FinDiff.trans {a b c : Cfg V} (h : FinDiff a b) (h' : FinDiff b c) : FinDiff a c := by
  refine (Set.Finite.union h h').subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_not] at hh hn
  rw [hh.1.1, hh.1.2, hh.2.1, hh.2.2] at hn
  simp at hn

lemma supp_fin {R : Finset V} {h : V → Cfg V → A} (hl : LocalOn R h) {c c' : Cfg V}
    (hd : FinDiff c c') : (Function.support fun n => h n c' - h n c).Finite := by
  have : (⋃ v ∈ R, (fun n => n + v) ⁻¹' {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}).Finite :=
    R.finite_toSet.biUnion fun v _ => Set.Finite.preimage (add_left_injective v).injOn hd
  refine this.subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_iUnion, Set.mem_preimage, Set.mem_setOf_eq, not_exists, not_or, not_not] at hh
  exact hn (sub_eq_zero.2 (hl n c c' hh).symm)

lemma tot_add {R : Finset V} {h : V → Cfg V → A} (hl : LocalOn R h) {a b c : Cfg V}
    (h1 : FinDiff a b) (h2 : FinDiff b c) : tot h a c = tot h a b + tot h b c := by
  unfold tot
  rw [← finsum_add_distrib (supp_fin hl h1) (supp_fin hl h2)]
  exact finsum_congr fun n => by abel

lemma finDiff_iff [DecidableEq V] {c c' : Cfg V} : FinDiff c c' ↔ c' - c ∈ U V := by
  constructor
  · intro h0
    have h : {n | c.1 n ≠ c'.1 n ∨ c.2 n ≠ c'.2 n}.Finite := h0
    have : c' - c = ∑ n ∈ h.toFinset,
        ((c'.1 n - c.1 n) • P n + (c'.2 n - c.2 n) • Y n) := by
      have hh : ∀ s, s ∉ h.toFinset → c.1 s = c'.1 s ∧ c.2 s = c'.2 s := fun s hs => by
        rw [Set.Finite.mem_toFinset] at hs
        simpa only [Set.mem_setOf_eq, not_or, not_not] using hs
      ext s
      · simp only [P, Y, Prod.fst_sum, Prod.fst_add, Prod.smul_fst, Finset.sum_apply, Pi.add_apply,
          Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, smul_zero,
          add_zero, Pi.zero_apply, Finset.sum_ite_eq, Prod.fst_sub, Pi.sub_apply]
        split_ifs with hs
        · rfl
        · rw [(hh s hs).1, sub_self]
      · simp only [P, Y, Prod.snd_sum, Prod.snd_add, Prod.smul_snd, Finset.sum_apply, Pi.add_apply,
          Pi.smul_apply, Pi.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero, smul_zero,
          zero_add, Pi.zero_apply, Finset.sum_ite_eq, Prod.snd_sub, Pi.sub_apply]
        split_ifs with hs
        · rfl
        · rw [(hh s hs).2, sub_self]
    rw [this]
    exact (U V).sum_mem fun n _ => (U V).add_mem ((U V).zsmul_mem (P_mem _) _)
      ((U V).zsmul_mem (Y_mem _) _)
  · intro h
    have key : ∀ u ∈ U V, ∀ c, FinDiff c (c + u) := by
      have : U V ≤ { carrier := {u | ∀ c, FinDiff c (c + u)}
                     zero_mem' := fun c => by rw [add_zero]; exact FinDiff.refl c
                     add_mem' := fun {a b} ha hb c => by
                       rw [← add_assoc]; exact (ha c).trans (hb _)
                     neg_mem' := fun {a} ha c => by
                       have := (ha (c + -a)).symm
                       rwa [neg_add_cancel_right] at this } := by
        refine (AddSubgroup.closure_le _).2 ?_
        rintro _ (⟨n, rfl⟩ | ⟨n, rfl⟩) c <;>
        · refine (Set.finite_singleton n).subset fun s hs => ?_
          by_contra hn
          rw [Set.mem_singleton_iff] at hn
          simp [P, Y, hn] at hs
      exact this
    have := key _ h c
    rwa [add_sub_cancel] at this

/-- A potential for the total change. -/
lemma exists_pot {R : Finset V} {h : V → Cfg V → A} (hl : LocalOn R h) :
    ∃ E : Cfg V → A, ∀ c c', FinDiff c c' → E c' - E c = tot h c c' := by
  let r : Setoid (Cfg V) := ⟨FinDiff, FinDiff.refl, FinDiff.symm, FinDiff.trans⟩
  refine ⟨fun c => tot h (Quotient.mk r c).out c, fun c c' hd => ?_⟩
  have h1 : Quotient.mk r c = Quotient.mk r c' := Quotient.sound hd
  have h2 : FinDiff (Quotient.mk r c').out c := by
    rw [← h1]; exact Quotient.exact (Quotient.out_eq (Quotient.mk r c))
  show tot h (Quotient.mk r c').out c' - tot h (Quotient.mk r c).out c = _
  rw [h1, tot_add hl h2 hd, add_sub_cancel_left]

lemma pot_ind [DecidableEq V] {R : Finset V} {h : V → Cfg V → A} (hl : LocalOn R h)
    {E : Cfg V → A} (hE : ∀ c c', FinDiff c c' → E c' - E c = tot h c c') {u v : Cfg V}
    (hu : u ∈ U V) {a b : V} (hua : ∀ s, s ≠ a → u.1 s = 0 ∧ u.2 s = 0)
    (hvb : ∀ s, s ≠ b → v.1 s = 0 ∧ v.2 s = 0)
    (hab : a - b ∉ Finset.image₂ (fun x y => x - y) R R) : Ind E u v := by
  intro c
  have h1 := hE (c + v) (c + v + u) (finDiff_iff.2 (by rwa [add_sub_cancel_left]))
  have h2 := hE c (c + u) (finDiff_iff.2 (by rwa [add_sub_cancel_left]))
  have h3 : tot h (c + v) (c + v + u) = tot h c (c + u) := by
    refine finsum_congr fun k => ?_
    have hU : (∀ w ∈ R, k + w ≠ a) → ∀ x : Cfg V, h k (x + u) = h k x := fun hk x =>
      hl k _ _ fun w hw => by simp [(hua _ (hk w hw)).1, (hua _ (hk w hw)).2]
    have hV : (∀ w ∈ R, k + w ≠ b) → ∀ x : Cfg V, h k (x + v) = h k x := fun hk x =>
      hl k _ _ fun w hw => by simp [(hvb _ (hk w hw)).1, (hvb _ (hk w hw)).2]
    by_cases hk : ∀ w ∈ R, k + w ≠ a
    · rw [hU hk, hU hk, sub_self, sub_self]
    · push Not at hk
      obtain ⟨w, hw, hwa⟩ := hk
      have hk' : ∀ w ∈ R, k + w ≠ b := fun w' hw' hb => hab
        (Finset.mem_image₂.2 ⟨w, hw, w', hw', by rw [← hwa, ← hb]; abel⟩)
      rw [add_right_comm, hV hk', hV hk']
  unfold M
  rw [add_right_comm, ← sub_eq_zero.2 h3, ← h1, ← h2]; abel

end densities

/-- **General form.** Cells form an abelian group `V` with a translation-invariant total order;
`N` is a finite set of neighbours whose largest and smallest members are `e` and `-e`, and every
cell lies below some multiple of `e` (`IsNbr`). `G` is any non-decreasing function with
`G (s + C) = G s + 1`, `C ≥ 2` (`IsRounding`). Rule: `(p, y) ↦ (y, G (S y) - p)`. If densities `h`
with one finite window have the same total change before and after a step, for all pairs of states
differing at finitely many cells, then this total change is always zero.
What it does NOT state: anything for `C = 1` (no rounding), for values mod `q`, or for quantities
that are not sums of densities with one finite window. -/
theorem no_conserved_general {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
    {A : Type*} [AddCommGroup A] {N : Finset V} {e : V} {C : ℤ} {G : ℤ → ℤ} (hN : IsNbr N e)
    (hG : IsRounding C G) (h : V → Cfg V → A) (R : Finset V) (hl : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (F N G c) (F N G c') = tot h c c')
    (c c' : Cfg V) (hd : FinDiff c c') : tot h c c' = 0 := by
  obtain ⟨E, hE⟩ := exists_pot hl
  have hC : Cons N G E := fun c u hu => by
    have h1 : FinDiff c (c + u) := finDiff_iff.2 (by rwa [add_sub_cancel_left])
    rw [hE _ _ h1, hE _ _ (finDiff_iff.2 (F_mem N G hu c)), hcons _ _ h1]
  have hp : ∀ a s : V, s ≠ a → (P a : Cfg V).1 s = 0 ∧ (P a : Cfg V).2 s = 0 := fun a s hs => by
    simp [P, hs]
  have hy : ∀ a s : V, s ≠ a → (Y a : Cfg V).1 s = 0 ∧ (Y a : Cfg V).2 s = 0 := fun a s hs => by
    simp [Y, hs]
  have := const_on_U hN hG hC (Finset.image₂ (fun x y => x - y) R R)
    (fun a b hab => ⟨pot_ind hl hE (Y_mem a) (hy a) (hy b) hab,
      pot_ind hl hE (P_mem a) (hp a) (hy b) hab, pot_ind hl hE (Y_mem a) (hy a) (hp b) hab⟩)
    c (c' - c) (finDiff_iff.1 hd)
  rw [← hE _ _ hd, ← this, add_sub_cancel, sub_self]

/-! ### The lattice `ℤ^d` -/

/-- The `2d` nearest neighbours of the origin of `ℤ^d`. -/
def nbr (d : ℕ) : Finset (Fin d → ℤ) :=
  Finset.univ.image (fun i => Pi.single i (1 : ℤ)) ∪
    Finset.univ.image (fun i => -Pi.single i (1 : ℤ))

/-- Sum of the values at the `2d` nearest neighbours of `n`. -/
def nsum {d : ℕ} (y : (Fin d → ℤ) → ℤ) (n : Fin d → ℤ) : ℤ :=
  ∑ i, (y (n + Pi.single i 1) + y (n - Pi.single i 1))

/-- The rounded rule `(p, y) ↦ (y, ⌊(S y + r) / c⌋ - p)` on `ℤ^d`, `p` the previous and `y` the
present values. -/
def step {d : ℕ} (C r : ℤ) (c : Cfg (Fin d → ℤ)) : Cfg (Fin d → ℤ) :=
  (c.2, fun n => ⌊((nsum c.2 n + r : ℤ) : ℚ) / C⌋ - c.1 n)

/-- The rule without rounding `(p, y) ↦ (y, S y - p)` on `ℤ^d`. -/
def linStep {d : ℕ} (c : Cfg (Fin d → ℤ)) : Cfg (Fin d → ℤ) :=
  (c.2, fun n => nsum c.2 n - c.1 n)

lemma S_nbr {d : ℕ} (y : (Fin d → ℤ) → ℤ) (n : Fin d → ℤ) : S (nbr d) y n = nsum y n := by
  have inj : Function.Injective (fun i : Fin d => (Pi.single i (1 : ℤ) : Fin d → ℤ)) := by
    intro i j hij
    by_contra hne
    have := congrFun hij i
    simp [Pi.single_apply, hne] at this
  unfold S nbr nsum
  rw [Finset.sum_union, Finset.sum_image inj.injOn,
    Finset.sum_image (fun i _ j _ h => inj (neg_injective h)), ← Finset.sum_add_distrib]
  · simp only [sub_eq_add_neg]
  · rw [Finset.disjoint_left]
    intro x hx hx'
    simp only [Finset.mem_image, Finset.mem_univ, true_and] at hx hx'
    obtain ⟨i, rfl⟩ := hx
    obtain ⟨j, hj⟩ := hx'
    have := congrFun hj i
    simp only [Pi.neg_apply, Pi.single_apply, if_true] at this
    split_ifs at this <;> omega

lemma isRounding_floor {C : ℤ} (hC : 2 ≤ C) (r : ℤ) :
    IsRounding C (fun s => ⌊((s + r : ℤ) : ℚ) / C⌋) where
  two_le := hC
  mono := fun a b hab => by
    have h0 : (0 : ℚ) < C := by exact_mod_cast (by omega : 0 < C)
    have h1 : ((a + r : ℤ) : ℚ) ≤ ((b + r : ℤ) : ℚ) := by exact_mod_cast (by omega)
    exact Int.floor_le_floor (div_le_div_of_nonneg_right h1 h0.le)
  step := fun s => by
    have h0 : (C : ℚ) ≠ 0 := by exact_mod_cast (by omega : C ≠ 0)
    rw [← Int.floor_add_one]
    congr 1
    push_cast
    field_simp
    ring

lemma isNbr_nbr (k : ℕ) :
    IsNbr (V := Lex (Fin (k + 1) → ℤ)) (nbr (k + 1)) (toLex (Pi.single 0 1)) := by
  have hmem : ∀ v ∈ nbr (k + 1), (∃ i, v = Pi.single i 1) ∨ ∃ i, v = -Pi.single i 1 := by
    intro v hv
    simp only [nbr, Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and] at hv
    rcases hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
    exacts [Or.inl ⟨i, rfl⟩, Or.inr ⟨i, rfl⟩]
  have lt0 : ∀ a b : Fin (k + 1) → ℤ, a 0 < b 0 → toLex a < toLex b := fun a b h =>
    ⟨0, fun j hj => absurd hj (by simp), h⟩
  have h0 : (Pi.single 0 1 : Fin (k + 1) → ℤ) 0 = 1 := Pi.single_eq_same 0 1
  have hne : ∀ i : Fin (k + 1), i ≠ 0 → (Pi.single i 1 : Fin (k + 1) → ℤ) 0 = 0 := fun i hi =>
    Pi.single_eq_of_ne (Ne.symm hi) 1
  have hnn : ∀ i : Fin (k + 1), 0 ≤ (Pi.single i 1 : Fin (k + 1) → ℤ) 0 := fun i => by
    by_cases hi : i = 0
    · subst hi; omega
    · rw [hne i hi]
  have hn : ∀ i : Fin (k + 1), (-Pi.single i 1 : Fin (k + 1) → ℤ) 0 =
      -(Pi.single i 1 : Fin (k + 1) → ℤ) 0 := fun i => rfl
  refine ⟨lt0 0 (Pi.single 0 1) (by rw [h0]; exact zero_lt_one), ?_, ?_, ?_, ?_, ?_⟩
  · exact Finset.mem_union_left _ (Finset.mem_image.2 ⟨0, Finset.mem_univ _, rfl⟩)
  · exact Finset.mem_union_right _ (Finset.mem_image.2 ⟨0, Finset.mem_univ _, rfl⟩)
  · intro v hv
    rcases hmem v hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
    · by_cases hi : i = 0
      · subst hi; exact le_refl _
      · exact (lt0 (Pi.single i 1) (Pi.single 0 1) (by rw [h0, hne i hi]; exact zero_lt_one)).le
    · exact (lt0 (-Pi.single i 1) (Pi.single 0 1) (by have := hnn i; rw [h0, hn]; omega)).le
  · intro v hv
    rcases hmem v hv with ⟨i, rfl⟩ | ⟨i, rfl⟩
    · exact (lt0 (-Pi.single 0 1) (Pi.single i 1) (by have := hnn i; rw [hn, h0]; omega)).le
    · by_cases hi : i = 0
      · subst hi; exact le_refl _
      · exact (lt0 (-Pi.single 0 1) (-Pi.single i 1) (by rw [hn, hn, h0, hne i hi]; omega)).le
  · intro v
    refine ⟨(v 0).toNat + 1, lt0 v (((v 0).toNat + 1) • Pi.single 0 1) ?_⟩
    simp only [Pi.smul_apply, Pi.single_eq_same, nsmul_eq_mul, mul_one]
    push_cast
    have := Int.self_le_toNat (v 0)
    omega

/-- **Theorem 1 (the rounded rule has no additive conserved quantity).**
Setting: whole-number values on `ℤ^d`, `d ≥ 1`; rule `x' = ⌊(S x + r)/C⌋ - x_before`, `S` the sum
over the `2d` nearest neighbours, `C ≥ 2` and `r` any whole numbers. A state is `(p, y)`: the values
one step ago and now.
Statement: let `h n` be any densities, one per cell, with values in any abelian group, where `h n`
depends only on the values in the window `n + R` (`R` finite, the same for all cells). Suppose that,
for all pairs of states differing at finitely many cells, the total change `∑ₙ (hₙ c' - hₙ c)` is
the same before and after one step. Then this total change is zero for all such pairs.
Not assumed: translation invariance, polynomial form, any size bound on `h`.
What it does NOT state: nothing about a rule on values mod `q`; nothing about quantities of
unbounded range, non-additive or time-dependent ones, or ones conserved only on part of the states
or only on average; it does not say that each `hₙ` is constant (`hₙ` may be a spatial divergence);
nothing about how different totals of infinitely differing states compare.
See also: `Theorem1Time.lean` (time-dependent quantities), `Theorem1Mod.lean` and
`Theorem1ModTorus.lean` (values mod `q`). Quote it together with `linear_rule_conserves_energy`,
which shows that the hypotheses can be met by a total that is not zero. -/
theorem rounded_rule_no_conserved_quantity {d : ℕ} (hd : 1 ≤ d) {C : ℤ} (hC : 2 ≤ C) (r : ℤ)
    {A : Type*} [AddCommGroup A] (h : (Fin d → ℤ) → Cfg (Fin d → ℤ) → A)
    (R : Finset (Fin d → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (step C r c) (step C r c') = tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, d = k + 1 := ⟨d - 1, by omega⟩
  have hF : step C r = F (nbr (k + 1)) (fun s => ⌊((s + r : ℤ) : ℚ) / C⌋) := by
    funext c; unfold step F; simp only [S_nbr]
  rw [hF] at hcons
  exact no_conserved_general (V := Lex (Fin (k + 1) → ℤ)) (isNbr_nbr k) (isRounding_floor hC r)
    h R hlocal hcons

/-- **The case `d = 3`, `c = 3`, `r = 1`** of `rounded_rule_no_conserved_quantity`; same scope and
same limits. -/
theorem OI_rule_no_conserved_quantity {A : Type*} [AddCommGroup A]
    (h : (Fin 3 → ℤ) → Cfg (Fin 3 → ℤ) → A) (R : Finset (Fin 3 → ℤ)) (hlocal : LocalOn R h)
    (hcons : ∀ c c', FinDiff c c' → tot h (step 3 1 c) (step 3 1 c') = tot h c c') :
    ∀ c c', FinDiff c c' → tot h c c' = 0 :=
  rounded_rule_no_conserved_quantity (by norm_num) (by norm_num) 1 h R hlocal hcons

/-- The energy density `p² + y² - p · S y`. -/
def energy {d : ℕ} (n : Fin d → ℤ) (c : Cfg (Fin d → ℤ)) : ℤ :=
  c.1 n ^ 2 + c.2 n ^ 2 - c.1 n * nsum c.2 n

lemma energy_local (d : ℕ) : LocalOn (insert 0 (nbr d)) (energy (d := d)) := by
  intro n c c' hh
  have h0 := hh 0 (Finset.mem_insert_self _ _)
  rw [add_zero] at h0
  have h1 : S (nbr d) c.2 n = S (nbr d) c'.2 n :=
    Finset.sum_congr rfl fun v hv => (hh v (Finset.mem_insert_of_mem hv)).2
  rw [S_nbr, S_nbr] at h1
  unfold energy
  rw [h0.1, h0.2, h1]

lemma linStep_finDiff {d : ℕ} {c c' : Cfg (Fin d → ℤ)} (hd : FinDiff c c') :
    FinDiff (linStep c) (linStep c') := by
  have hF : ∀ x : Cfg (Fin d → ℤ), linStep x = F (nbr d) (fun s => s) x := fun x => by
    unfold linStep F; simp only [S_nbr]
  rw [hF, hF, finDiff_iff]
  have := F_mem (nbr d) (fun s => s) (finDiff_iff.1 hd) c
  rwa [add_sub_cancel] at this

/-- The energy current in direction `u`, for present values `y` and next values `z`. -/
def cur {V : Type*} [Add V] (u : V) (y z : V → ℤ) (n : V) : ℤ :=
  y (n + u) * z n - y n * z (n + u)

lemma energy_step {d : ℕ} (x : Cfg (Fin d → ℤ)) (n : Fin d → ℤ) :
    energy n (linStep x) - energy n x =
      ∑ i, (cur (Pi.single i 1) x.2 (linStep x).2 n -
        cur (Pi.single i 1) x.2 (linStep x).2 (n - Pi.single i 1)) := by
  have h1 : energy n (linStep x) - energy n x =
      nsum x.2 n * (linStep x).2 n - x.2 n * nsum (linStep x).2 n := by
    simp only [energy, linStep]; ring
  rw [h1, nsum, nsum, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp only [cur, sub_add_cancel]; ring

lemma sum_cur {V : Type*} [AddCommGroup V] (u : V) {y y' z z' : V → ℤ}
    (hy : {n | y n ≠ y' n}.Finite) (hz : {n | z n ≠ z' n}.Finite) :
    (Function.support fun n => (cur u y' z' n - cur u y z n) -
      (cur u y' z' (n - u) - cur u y z (n - u))).Finite ∧
    ∑ᶠ n, ((cur u y' z' n - cur u y z n) - (cur u y' z' (n - u) - cur u y z (n - u))) = 0 := by
  have hfin : (Function.support fun n => cur u y' z' n - cur u y z n).Finite := by
    have hy2 := hy.preimage (add_left_injective u).injOn
    have hz2 := hz.preimage (add_left_injective u).injOn
    refine ((hy.union hy2).union (hz.union hz2)).subset fun n hn => ?_
    by_contra hh
    simp only [Set.mem_union, Set.mem_preimage, Set.mem_setOf_eq, not_or, not_not] at hh
    exact hn (by simp only [cur, hh.1.1, hh.1.2, hh.2.1, hh.2.2, sub_self])
  have hfin' : (Function.support fun n => cur u y' z' (n - u) - cur u y z (n - u)).Finite :=
    hfin.preimage (sub_left_injective (b := u)).injOn
  refine ⟨(hfin.union hfin').subset fun n hn => ?_, ?_⟩
  · by_contra hh
    simp only [Set.mem_union, Function.mem_support, not_or, not_not] at hh
    exact hn (by simp only [hh.1, hh.2, sub_self])
  · rw [finsum_sub_distrib hfin hfin', sub_eq_zero]
    exact (finsum_comp_equiv (Equiv.subRight u) (f := fun n => cur u y' z' n - cur u y z n)).symm

lemma energy_conserved {d : ℕ} {c c' : Cfg (Fin d → ℤ)} (hd : FinDiff c c') :
    tot energy (linStep c) (linStep c') = tot energy c c' := by
  have hd' := linStep_finDiff hd
  have hs : ∀ {x x' : Cfg (Fin d → ℤ)}, FinDiff x x' → {n | x.2 n ≠ x'.2 n}.Finite :=
    fun h => Set.Finite.subset h fun n hn => Or.inr hn
  rw [← sub_eq_zero]
  unfold tot
  rw [← finsum_sub_distrib (supp_fin (energy_local d) hd') (supp_fin (energy_local d) hd)]
  have hc : ∀ n, energy n (linStep c') - energy n (linStep c) - (energy n c' - energy n c) =
      ∑ i, ((cur (Pi.single i 1) c'.2 (linStep c').2 n - cur (Pi.single i 1) c.2 (linStep c).2 n) -
        (cur (Pi.single i 1) c'.2 (linStep c').2 (n - Pi.single i 1) -
          cur (Pi.single i 1) c.2 (linStep c).2 (n - Pi.single i 1))) := by
    intro n
    rw [sub_sub_sub_comm, energy_step, energy_step, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => sub_sub_sub_comm _ _ _ _
  rw [finsum_congr hc, finsum_sum_comm _ _ fun i _ => (sum_cur _ (hs hd) (hs hd')).1]
  exact Finset.sum_eq_zero fun i _ => (sum_cur _ (hs hd) (hs hd')).2

/-- **Contrast (the theorem is not vacuous).** For the rule without rounding, `x' = S x - x_before`
on `ℤ^d`, the densities `p² + y² - p · S y` satisfy exactly the hypotheses of
`rounded_rule_no_conserved_quantity`: finite window, and the same total change before and after a
step for all pairs of states differing at finitely many cells. Their total change is not always
zero.
What it does NOT state: that this is the only conserved quantity, or that it is positive. -/
theorem linear_rule_conserves_energy {d : ℕ} :
    (∃ R : Finset (Fin d → ℤ), LocalOn R energy) ∧
    (∀ c c' : Cfg (Fin d → ℤ), FinDiff c c' →
      tot energy (linStep c) (linStep c') = tot energy c c') ∧
    ∃ c c' : Cfg (Fin d → ℤ), FinDiff c c' ∧ tot energy c c' ≠ 0 := by
  refine ⟨⟨_, energy_local d⟩, fun c c' hd => energy_conserved hd, 0, P 0, ?_, ?_⟩
  · exact finDiff_iff.2 (by rw [sub_zero]; exact P_mem 0)
  · have h1 : tot energy (0 : Cfg (Fin d → ℤ)) (P 0) = 1 := by
      unfold tot
      rw [finsum_eq_single _ 0 fun n hn => by simp [energy, P, nsum, hn]]
      simp [energy, P, nsum]
    rw [h1]; exact one_ne_zero

/-- **Sharpness.** With `C = 1`, `r = 0` the rounded rule is the rule without rounding, for which
`linear_rule_conserves_energy` holds. So the hypothesis `2 ≤ C` can't be weakened to `1 ≤ C`.
It does NOT treat `C ≤ 0`. -/
theorem step_one_zero {d : ℕ} (c : Cfg (Fin d → ℤ)) : step 1 0 c = linStep c := by
  unfold step linStep
  simp only [add_zero, Int.cast_one, div_one, Int.floor_intCast]

end Rounded

#print axioms Rounded.no_conserved_general
#print axioms Rounded.rounded_rule_no_conserved_quantity
#print axioms Rounded.OI_rule_no_conserved_quantity
#print axioms Rounded.linear_rule_conserves_energy
#print axioms Rounded.step_one_zero
