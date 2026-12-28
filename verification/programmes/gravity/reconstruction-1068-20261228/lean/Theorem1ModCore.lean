import Theorem1

/-!
# The rounded rule with values mod `q`

Values in `ZMod q`; the rule uses the representatives `0, …, q-1`.  Lattice: the infinite net,
states that differ at finitely many cells are compared.  Densities may differ from cell to cell.
-/

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

open Finset

namespace RoundedMod
open Rounded (IsRounding IsNbr)

section grp
variable {X : Type*} [AddCommGroup X] {A : Type*} [AddCommGroup A]

/-- Mixed difference. -/
def M (E : X → A) (c u v : X) : A := E (c + u + v) - E (c + u) - E (c + v) + E c

/-- `u` and `v` do not interact. -/
def Ind (E : X → A) (u v : X) : Prop := ∀ c, M E c u v = 0

lemma M_symm (E : X → A) (c u v : X) : M E c u v = M E c v u := by
  unfold M; rw [add_right_comm c u v]; abel

lemma M_add_left (E : X → A) (c u u' v : X) :
    M E c (u + u') v = M E c u v + M E (c + u) u' v := by
  unfold M
  rw [← add_assoc c u u', add_right_comm c u v]; abel

lemma M_add_right (E : X → A) (c u v v' : X) :
    M E c u (v + v') = M E c u v + M E (c + v) u v' := by
  rw [M_symm, M_add_left, M_symm, M_symm E (c + v)]

lemma M_zero (E : X → A) (c v : X) : M E c 0 v = 0 := by simp [M]

lemma M_zero' (E : X → A) (c v : X) : M E c v 0 = 0 := by simp [M]

lemma Ind.symm {E : X → A} {u v : X} (h : Ind E u v) : Ind E v u := fun c => by
  rw [M_symm]; exact h c

def IndS (E : X → A) (u : X) : AddSubgroup X where
  carrier := {v | Ind E u v}
  zero_mem' := fun c => by simp [M]
  add_mem' := fun {a b} ha hb c => by rw [M_add_right, ha c, hb (c + a), add_zero]
  neg_mem' := fun {a} ha c => by
    have := ha (c + -a)
    have h2 := M_add_right E c u (-a) a
    rw [this, add_zero, neg_add_cancel, M_symm, M_zero] at h2
    exact h2.symm

lemma Ind.zsmul_right {E : X → A} {u v : X} (h : Ind E u v) (z : ℤ) : Ind E u (z • v) :=
  (IndS E u).zsmul_mem h z

lemma Ind.zsmul_left {E : X → A} {u v : X} (h : Ind E u v) (z : ℤ) : Ind E (z • u) v :=
  (h.symm.zsmul_right z).symm

/-- A mixed difference does not feel a cell that ignores one of its two partners. -/
lemma M_shift {E : X → A} {v g : X} (h : Ind E v g) (c u : X) : M E (c + g) u v = M E c u v := by
  have h1 := M_add_left E c u g v
  have h2 := M_add_left E c g u v
  rw [h.symm _, add_zero] at h1
  rw [h.symm _, zero_add, add_comm g u, h1] at h2
  exact h2.symm

lemma M_multiples {E : X → A} {c u v : X} (h : ∀ z : ℤ, M E (c + z • v) u v = 0) (z : ℤ) :
    M E c u (z • v) = 0 := by
  induction z using Int.induction_on with
  | zero => rw [zero_smul, M_zero']
  | succ i ih => rw [add_smul, one_smul, M_add_right, ih, h, add_zero]
  | pred i ih =>
    have h1 := M_add_right E c u ((-(i : ℤ) - 1) • v) v
    rwa [← add_one_zsmul, sub_add_cancel, ih, h, add_zero, eq_comm] at h1

/-- Going once round the cycle of `q` values. -/
lemma cyc {q : ℕ} [NeZero q] (φ : X → A) (a : X → ZMod q) (g : X) (hga : ∀ x, a (x + g) = a x + 1)
    (hg : q • g = 0) (h : ∀ x, (a x).val + 1 < q → φ (x + g) = φ x) (x : X) :
    φ (x + g) = φ x := by
  by_cases hx : (a x).val + 1 < q
  · exact h x hx
  have hq := NeZero.pos q
  have hx' : a x + 1 = 0 := by
    have h1 : (a x).val + 1 = q := by have := ZMod.val_lt (a x); omega
    rw [← ZMod.natCast_zmod_val (a x)]
    exact_mod_cast (congrArg (Nat.cast : ℕ → ZMod q) h1).trans (ZMod.natCast_self q)
  have ha : ∀ k : ℕ, a (x + g + k • g) = k := by
    intro k
    induction k with
    | zero => simp [hga, hx']
    | succ k ih => rw [succ_nsmul, ← add_assoc, hga, ih]; push_cast; rfl
  have key : ∀ k : ℕ, k < q → φ (x + g + k • g) = φ (x + g) := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      rw [succ_nsmul, ← add_assoc, h _ (by rw [ha, ZMod.val_natCast_of_lt (by omega)]; exact hk),
        ih (by omega)]
  have h2 := key (q - 1) (by omega)
  rwa [add_assoc, ← succ_nsmul', Nat.sub_add_cancel hq, hg, add_zero, eq_comm] at h2

end grp

/-- A state: previous and present values, mod `q`. -/
abbrev Cfg (q : ℕ) (V : Type*) := (V → ZMod q) × (V → ZMod q)

/-- Sum of the representatives `0, …, q-1` of the neighbours' values. -/
def S {q : ℕ} {V : Type*} [Add V] (N : Finset V) (y : V → ZMod q) (n : V) : ℤ :=
  ∑ v ∈ N, ((y (n + v)).val : ℤ)

/-- One time step `(p, y) ↦ (y, G (S y) - p)` mod `q`. -/
def F {q : ℕ} {V : Type*} [Add V] (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) : Cfg q V :=
  (c.2, fun n => ((G (S N c.2 n) : ℤ) : ZMod q) - c.1 n)

/-- The inverse step. -/
def Finv {q : ℕ} {V : Type*} [Add V] (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) : Cfg q V :=
  (fun n => ((G (S N c.1 n) : ℤ) : ZMod q) - c.2 n, c.1)

section basics
variable {q : ℕ} [NeZero q] {V : Type*} [AddCommGroup V] [DecidableEq V]
  {A : Type*} [AddCommGroup A]

def P (n : V) : Cfg q V := (Pi.single n 1, 0)
def Y (n : V) : Cfg q V := (0, Pi.single n 1)

lemma F_Finv (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) : F N G (Finv N G c) = c := by
  ext n <;> simp [F, Finv]

lemma Finv_F (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) : Finv N G (F N G c) = c := by
  ext n <;> simp [F, Finv]

lemma zs (z : ℤ) (n : V) : z • (Pi.single n 1 : V → ZMod q) = Pi.single n (z : ZMod q) := by
  ext s; by_cases h : s = n <;> simp [Pi.single_apply, h]

lemma addY_fst (c : Cfg q V) (z : ℤ) (k : V) : (c + z • Y k).1 = c.1 := by simp [Y]
lemma addP_snd (c : Cfg q V) (z : ℤ) (k : V) : (c + z • P k).2 = c.2 := by simp [P]
lemma addY_snd (c : Cfg q V) (z : ℤ) (k : V) :
    (c + z • Y k).2 = c.2 + Pi.single k (z : ZMod q) := by
  rw [← zs]; rfl
lemma addP_fst (c : Cfg q V) (z : ℤ) (k : V) :
    (c + z • P k).1 = c.1 + Pi.single k (z : ZMod q) := by
  rw [← zs]; rfl
lemma addY_ne (c : Cfg q V) (z : ℤ) {k s : V} (h : s ≠ k) : (c + z • Y k).2 s = c.2 s := by
  rw [addY_snd]; simp [h]
lemma addY_self (c : Cfg q V) (z : ℤ) (k : V) : (c + z • Y k).2 k = c.2 k + z := by
  rw [addY_snd]; simp
lemma addP_ne (c : Cfg q V) (z : ℤ) {k s : V} (h : s ≠ k) : (c + z • P k).1 s = c.1 s := by
  rw [addP_fst]; simp [h]
lemma addP_self (c : Cfg q V) (z : ℤ) (k : V) : (c + z • P k).1 k = c.1 k + z := by
  rw [addP_fst]; simp

/-- Change of the representative of `y k` when `z` is added. -/
def dv (c : Cfg q V) (k : V) (z : ℤ) : ℤ := ((c.2 k + (z : ZMod q)).val : ℤ) - ((c.2 k).val : ℤ)

lemma dv_eq (c : Cfg q V) (k : V) (z : ℕ) (h : (c.2 k).val + z < q) : dv c k z = z := by
  unfold dv
  have hz : ((z : ZMod q)).val = z := ZMod.val_natCast_of_lt (by omega)
  rw [Int.cast_natCast, ZMod.val_add_of_lt (by rw [hz]; exact h), hz]; push_cast; ring

lemma S_Y (N : Finset V) (c : Cfg q V) (z : ℤ) (k s : V) :
    S N (c + z • Y k).2 s = S N c.2 s + if k - s ∈ N then dv c k z else 0 := by
  have h : ∀ v ∈ N, (((c + z • Y k).2 (s + v)).val : ℤ) =
      ((c.2 (s + v)).val : ℤ) + if v = k - s then dv c k z else 0 := by
    intro v _
    by_cases hv : v = k - s
    · subst hv
      rw [add_sub_cancel, addY_self, if_pos rfl, dv]; ring
    · rw [addY_ne _ _ (fun hh => hv (by rw [← hh]; abel)), if_neg hv, add_zero]
  unfold S
  rw [Finset.sum_congr rfl h, Finset.sum_add_distrib, Finset.sum_ite_eq']

lemma F_P (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) (z : ℤ) (n : V) :
    F N G (c + z • P n) = F N G c + (-z) • Y n := by
  refine Prod.ext ?_ ?_
  · rw [addY_fst]; exact addP_snd c z n
  · rw [addY_snd]
    funext s
    show ((G (S N (c + z • P n).2 s) : ℤ) : ZMod q) - (c + z • P n).1 s = _
    rw [addP_snd, addP_fst]
    show _ = ((G (S N c.2 s) : ℤ) : ZMod q) - c.1 s + (Pi.single n ((-z : ℤ) : ZMod q) : V → ZMod q) s
    by_cases h : s = n
    · subst h; simp; ring
    · simp [h]

lemma F_Y (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) (z : ℤ) (n : V) :
    F N G (c + z • Y n) = F N G c + (z • P n +
      ∑ v ∈ N, (G (S N c.2 (n - v) + dv c n z) - G (S N c.2 (n - v))) • Y (n - v)) := by
  have h : ∀ s v : V, (s = n - v) ↔ (v = n - s) := fun s v => by
    constructor <;> rintro rfl <;> abel
  ext s
  · simp [F, P, Y, Prod.fst_sum]
  · have h1 := S_Y N c z n s
    show ((G (S N (c + z • Y n).2 s) : ℤ) : ZMod q) - (c + z • Y n).1 s = _
    rw [h1, addY_fst]
    simp only [F, P, Y, Prod.snd_add, Prod.smul_snd, Prod.snd_sum, Pi.add_apply,
      Finset.sum_apply, Pi.smul_apply, Pi.single_apply, h, smul_zero, Pi.zero_apply, zero_add]
    simp only [zsmul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq']
    split_ifs with h2
    · rw [sub_sub_cancel]; push_cast; ring
    · rw [add_zero, add_zero]

/-- Finite changes. -/
def U (q : ℕ) (V : Type*) : AddSubgroup (Cfg q V) where
  carrier := {u | {n | u.1 n ≠ 0 ∨ u.2 n ≠ 0}.Finite}
  zero_mem' := by simp
  add_mem' := fun {a b} ha hb => by
    refine (Set.Finite.union ha hb).subset fun n hn => ?_
    by_contra hh
    simp only [Set.mem_union, Set.mem_setOf_eq, not_or, not_not] at hh hn
    simp [hh.1.1, hh.1.2, hh.2.1, hh.2.2] at hn
  neg_mem' := fun {a} ha => by simpa using ha

lemma P_mem (n : V) : P n ∈ U q V :=
  (Set.finite_singleton n).subset fun s hs => by
    by_contra hn
    rw [Set.mem_singleton_iff] at hn
    simp [P, hn] at hs

lemma Y_mem (n : V) : Y n ∈ U q V :=
  (Set.finite_singleton n).subset fun s hs => by
    by_contra hn
    rw [Set.mem_singleton_iff] at hn
    simp [Y, hn] at hs

lemma U_le {T : AddSubgroup (Cfg q V)} (h1 : ∀ n, P n ∈ T) (h2 : ∀ n, Y n ∈ T) : U q V ≤ T := by
  intro u hu
  have hu' : {n | u.1 n ≠ 0 ∨ u.2 n ≠ 0}.Finite := hu
  have : u = ∑ n ∈ hu'.toFinset, (((u.1 n).val : ℤ) • P n + ((u.2 n).val : ℤ) • Y n) := by
    have hh : ∀ s, s ∉ hu'.toFinset → u.1 s = 0 ∧ u.2 s = 0 := fun s hs => by
      rw [Set.Finite.mem_toFinset] at hs
      simpa only [Set.mem_setOf_eq, not_or, not_not] using hs
    ext s
    · simp only [P, Y, Prod.fst_sum, Prod.fst_add, Prod.smul_fst, Finset.sum_apply, Pi.add_apply,
        Pi.smul_apply, Pi.single_apply, smul_zero, add_zero, Pi.zero_apply]
      simp only [zsmul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Int.cast_natCast,
        ZMod.natCast_zmod_val]
      split_ifs with hs
      · rfl
      · exact (hh s hs).1
    · simp only [P, Y, Prod.snd_sum, Prod.snd_add, Prod.smul_snd, Finset.sum_apply, Pi.add_apply,
        Pi.smul_apply, Pi.single_apply, smul_zero, zero_add, Pi.zero_apply]
      simp only [zsmul_eq_mul, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Int.cast_natCast,
        ZMod.natCast_zmod_val]
      split_ifs with hs
      · rfl
      · exact (hh s hs).2
  rw [this]
  exact T.sum_mem fun n _ => T.add_mem (T.zsmul_mem (h1 n) _) (T.zsmul_mem (h2 n) _)

lemma F_mem (N : Finset V) (G : ℤ → ℤ) {u : Cfg q V} (hu : u ∈ U q V) (c : Cfg q V) :
    F N G (c + u) - F N G c ∈ U q V := by
  have h1 : (⋃ v ∈ N, (fun n => n + v) ⁻¹' {n | u.1 n ≠ 0 ∨ u.2 n ≠ 0}).Finite :=
    N.finite_toSet.biUnion fun v _ => Set.Finite.preimage (add_left_injective v).injOn hu
  refine (Set.Finite.union hu h1).subset fun n hn => ?_
  by_contra hh
  simp only [Set.mem_union, Set.mem_iUnion, Set.mem_preimage, Set.mem_setOf_eq, not_exists, not_or,
    not_not] at hh
  have h2 : S N (c.2 + u.2) n = S N c.2 n := Finset.sum_congr rfl fun v hv => by
    rw [Pi.add_apply, (hh.2 v hv).2, add_zero]
  simp [F, h2, hh.1.1, hh.1.2] at hn

/-- `E` after a step changes as `κ` of its change before the step, for all finite changes. -/
def Cons (N : Finset V) (G : ℤ → ℤ) (κ : A ≃+ A) (E : Cfg q V → A) : Prop :=
  ∀ c, ∀ u ∈ U q V, E (F N G (c + u)) - E (F N G c) = κ (E (c + u) - E c)

lemma M_F {N : Finset V} {G : ℤ → ℤ} {κ : A ≃+ A} {E : Cfg q V → A} (hE : Cons N G κ E)
    {c u v u' v' : Cfg q V} (hu : u ∈ U q V) (hv : v ∈ U q V) (h1 : F N G (c + u) = F N G c + u')
    (h2 : F N G (c + v) = F N G c + v') (h3 : F N G (c + u + v) = F N G (c + u) + v') :
    M E (F N G c) u' v' = κ (M E c u v) := by
  have a := hE c u hu
  have b := hE c v hv
  have d := hE c (u + v) ((U q V).add_mem hu hv)
  rw [← add_assoc, h3, h1] at d
  rw [h1] at a
  rw [h2] at b
  have e : M E c u v = (E (c + u + v) - E c) - (E (c + u) - E c) - (E (c + v) - E c) := by
    unfold M; abel
  rw [e, map_sub, map_sub, ← a, ← b, ← d]
  unfold M; abel

/-- Time reversal and reflection carry conserved quantities to conserved quantities. -/
lemma Cons.rev {N : Finset V} {G : ℤ → ℤ} {κ : A ≃+ A} {E : Cfg q V → A} (hE : Cons N G κ E)
    (ρ : Cfg q V →+ Cfg q V) (hρ : ∀ c, F N G (ρ (F N G c)) = ρ c)
    (hU : ∀ u ∈ U q V, ρ u ∈ U q V) : Cons N G κ.symm (fun c => E (ρ c)) := by
  intro c u hu
  have h := hE (ρ (F N G c)) _ (hU _ (F_mem N G hu c))
  rw [← map_add, add_sub_cancel, hρ, hρ] at h
  exact (κ.symm_apply_eq.2 h).symm

lemma M_comp (E : Cfg q V → A) (ρ : Cfg q V →+ Cfg q V) (c u v : Cfg q V) :
    M (fun c => E (ρ c)) c u v = M E (ρ c) (ρ u) (ρ v) := by
  simp only [M, map_add]

/-- Time reversal. -/
def swp : Cfg q V →+ Cfg q V := (AddEquiv.prodComm (M := V → ZMod q) (N := V → ZMod q)).toAddMonoidHom

/-- Time reversal together with the reflection `x ↦ -x`. -/
def sig : Cfg q V →+ Cfg q V where
  toFun c := (fun s => c.2 (-s), fun s => c.1 (-s))
  map_zero' := rfl
  map_add' _ _ := rfl

lemma sig_P (n : V) : sig (P n : Cfg q V) = Y (-n) := by
  ext s <;> simp [sig, P, Y, Pi.single_apply, neg_eq_iff_eq_neg]
lemma sig_Y (n : V) : sig (Y n : Cfg q V) = P (-n) := by
  ext s <;> simp [sig, P, Y, Pi.single_apply, neg_eq_iff_eq_neg]
lemma sig_sig (c : Cfg q V) : sig (sig c) = c := by
  ext s <;> simp [sig]

lemma swp_mem (u : Cfg q V) (hu : u ∈ U q V) : swp u ∈ U q V :=
  Set.Finite.subset hu fun _ hn => Or.symm hn

lemma sig_mem (u : Cfg q V) (hu : u ∈ U q V) : sig u ∈ U q V :=
  (Set.Finite.preimage neg_injective.injOn hu).subset fun _ hn => Or.symm hn

lemma S_neg {N : Finset V} (hs : ∀ v ∈ N, -v ∈ N) (y : V → ZMod q) (s : V) :
    S N (fun x => y (-x)) s = S N y (-s) := by
  unfold S
  refine Finset.sum_nbij' (fun v => -v) (fun v => -v) hs hs (by simp) (by simp) fun v _ => ?_
  show ((y (-(s + v))).val : ℤ) = _
  rw [neg_add]

lemma F_sig {N : Finset V} (hs : ∀ v ∈ N, -v ∈ N) (G : ℤ → ℤ) (c : Cfg q V) :
    F N G (sig c) = sig (Finv N G c) := by
  refine Prod.ext rfl (funext fun s => ?_)
  show ((G (S N (fun x => c.1 (-x)) s) : ℤ) : ZMod q) - c.2 (-s) = _
  rw [S_neg hs]; rfl

lemma F_swp (N : Finset V) (G : ℤ → ℤ) (c : Cfg q V) : F N G (swp (F N G c)) = swp c :=
  F_Finv N G (swp c)

lemma F_sig_F {N : Finset V} (hs : ∀ v ∈ N, -v ∈ N) (G : ℤ → ℤ) (c : Cfg q V) :
    F N G (sig (F N G c)) = sig c := by
  rw [F_sig hs, Finv_F]

end basics

section rounding
variable {C : ℕ} {G : ℤ → ℤ}

lemma cross_res (hG : IsRounding C G) (K : ℤ) : ∃ b : ℕ, b < C ∧ G (b + K + 1) = G (b + K) + 1 := by
  by_contra hn
  push Not at hn
  have h1 : ∀ k : ℕ, k ≤ C → G (k + K) = G K := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      have := hG.unit (k + K)
      have h2 := hn k (by omega)
      have h3 := ih (by omega)
      push_cast
      rw [show (k : ℤ) + 1 + K = k + K + 1 by ring]; omega
  have h2 := h1 C le_rfl
  rw [add_comm, hG.step] at h2; omega

lemma flat_two (hG : IsRounding C G) (s : ℤ) : G (s + 1) = G s ∨ G (s + 1 + 1) = G (s + 1) := by
  have h1 := hG.unit s
  have h2 := hG.unit (s + 1)
  have h3 := hG.mono (show s + 1 + 1 ≤ s + C by have := hG.two_le; omega)
  rw [hG.step] at h3; omega

lemma lip (hG : IsRounding C G) (s : ℤ) (k : ℕ) : G (s + k) ≤ G s + k := by
  induction k with
  | zero => simp
  | succ k ih => have := hG.unit (s + k); push_cast; rw [← add_assoc]; omega

variable {q : ℕ} [NeZero q]

/-- Members of `Z` that are not followed by a member one higher (without wrap). -/
def ends (Z : Finset (ZMod q)) : Finset (ZMod q) := Z.filter fun z => ¬ (z.val + 1 < q ∧ z + 1 ∈ Z)

lemma val_succ {z : ZMod q} (h : z.val + 1 < q) : (z + 1).val = z.val + 1 := by
  have h1 : ((1 : ℕ) : ZMod q).val = 1 := ZMod.val_natCast_of_lt (by omega)
  rw [Nat.cast_one] at h1
  rw [ZMod.val_add_of_lt (by rw [h1]; exact h), h1]

lemma eq_neg_one {z : ZMod q} (h : ¬ z.val + 1 < q) : z = -1 := by
  have h1 : z.val + 1 = q := by have := ZMod.val_lt z; omega
  rw [eq_neg_iff_add_eq_zero, ← ZMod.natCast_zmod_val z]
  exact_mod_cast (congrArg (Nat.cast : ℕ → ZMod q) h1).trans (ZMod.natCast_self q)

/-- One step of the rounding map on one value. -/
def rmap (G : ℤ → ℤ) (K : ℤ) (u : ZMod q) (z : ZMod q) : ZMod q := ((G (z.val + K) : ℤ) : ZMod q) - u

/-- A step creates at most one new end. -/
lemma ends_image (hG : IsRounding C G) (K : ℤ) (u : ZMod q) (Z : Finset (ZMod q)) :
    (ends (Z.image (rmap G K u))).card ≤ (ends Z).card + 1 := by
  have hsub : ends (Z.image (rmap G K u)) ⊆ insert (-1) ((ends Z).image (rmap G K u)) := by
    intro z' hz'
    obtain ⟨h1, h2⟩ := mem_filter.1 hz'
    by_cases h3 : z'.val + 1 < q
    swap
    · rw [eq_neg_one h3]; exact mem_insert_self _ _
    refine mem_insert_of_mem ?_
    obtain ⟨z0, hz0, hz0'⟩ := mem_image.1 h1
    obtain ⟨z, hz, hmax⟩ := (Z.filter fun z => rmap G K u z = z').exists_max_image ZMod.val
      ⟨z0, mem_filter.2 ⟨hz0, hz0'⟩⟩
    obtain ⟨hzZ, hzz'⟩ := mem_filter.1 hz
    refine mem_image.2 ⟨z, mem_filter.2 ⟨hzZ, ?_⟩, hzz'⟩
    rintro ⟨h4, h5⟩
    have h6 : (((z + 1).val : ℤ)) + K = z.val + K + 1 := by rw [val_succ h4]; push_cast; ring
    rcases hG.unit (z.val + K) with h | h
    · have := hmax (z + 1) (mem_filter.2 ⟨h5, by
        rw [← hzz', rmap, rmap, h6, sub_eq_zero.1 h]⟩)
      rw [val_succ h4] at this; omega
    · refine h2 ⟨h3, mem_image.2 ⟨z + 1, h5, ?_⟩⟩
      rw [← hzz', rmap, rmap, h6, show G (z.val + K + 1) = G (z.val + K) + 1 by omega]
      push_cast; ring
  exact (card_le_card hsub).trans ((card_insert_le _ _).trans
    (Nat.add_le_add_right card_image_le 1))

/-- A step keeps at least one value in `C`. -/
lemma card_image_rmap (hG : IsRounding C G) (K : ℤ) (u : ZMod q) (Z : Finset (ZMod q)) :
    Z.card ≤ C * (Z.image (rmap G K u)).card := by
  refine card_le_mul_card_image Z C fun a ha => ?_
  obtain ⟨x0, hx0, hx0'⟩ := mem_image.1 ha
  obtain ⟨z, hz, hmin⟩ := (Z.filter fun z => rmap G K u z = a).exists_min_image ZMod.val
    ⟨x0, mem_filter.2 ⟨hx0, hx0'⟩⟩
  have hza := (mem_filter.1 hz).2
  have : ∀ x ∈ Z.filter fun z => rmap G K u z = a, x.val ∈ Finset.Ico z.val (z.val + C) := by
    intro x hx
    refine Finset.mem_Ico.2 ⟨hmin x hx, ?_⟩
    by_contra hlt
    have hxa := (mem_filter.1 hx).2
    rw [← hza, rmap, rmap, sub_left_inj, eq_comm, ZMod.intCast_eq_intCast_iff_dvd_sub] at hxa
    have h1 := hG.mono (show (z.val : ℤ) + K + C ≤ x.val + K by omega)
    rw [hG.step] at h1
    have h2 := lip hG (z.val + K) (x.val - z.val)
    rw [show (z.val : ℤ) + K + ((x.val - z.val : ℕ) : ℤ) = x.val + K by
      have := hmin x hx; omega] at h2
    have h3 := Int.le_of_dvd (by omega) hxa
    have h4 := ZMod.val_lt x
    omega
  calc _ ≤ (Finset.Ico z.val (z.val + C)).card :=
        card_le_card_of_injOn ZMod.val this (ZMod.val_injective q).injOn
    _ = C := by simp

end rounding

section order
variable {q : ℕ} [NeZero q] {V : Type*} [AddCommGroup V] [LinearOrder V] [IsOrderedAddMonoid V]
  {A : Type*} [AddCommGroup A] {N : Finset V} {e : V} {C : ℕ} {G : ℤ → ℤ} {κ : A ≃+ A}

/-- No `y`-`y` (and `p`-`p`) interaction beyond distance `δ`, no `p`-`y` interaction beyond `D`. -/
structure Lead (δ D : V) (E : Cfg q V → A) : Prop where
  yy : ∀ a b : V, δ < a - b → Ind E (Y a) (Y b)
  pp : ∀ a b : V, δ < a - b → Ind E (P a) (P b)
  py : ∀ a b : V, D < a - b → Ind E (P a) (Y b)
  yp : ∀ a b : V, D < a - b → Ind E (Y a) (P b)

lemma dv_P (c : Cfg q V) (z w : ℤ) (k n : V) : dv (c + z • P n) k w = dv c k w := by
  unfold dv; rw [addP_snd]

/-- Transport of the leading interaction by one step. -/
lemma core (hN : IsNbr N e) {E : Cfg q V → A} (hE : Cons N G κ E) {δ D : V} (hL : Lead δ D E)
    (hδD : δ + e ≤ D) (c : Cfg q V) (n : V) (z z1 : ℤ)
    (hcr : G (S N c.2 n + dv c (n + e) z1) - G (S N c.2 n) = 1)
    (hcomm : ∀ v ∈ N, G (S N (c + z1 • Y (n + e)).2 (n - D - v) + dv c (n - D) z)
        - G (S N (c + z1 • Y (n + e)).2 (n - D - v))
      = G (S N c.2 (n - D - v) + dv c (n - D) z) - G (S N c.2 (n - D - v)))
    (hne : n - D ≠ n + e) :
    M E (F N G c) (z1 • P (n + e))
        ((G (S N c.2 (n - D + e) + dv c (n - D) z) - G (S N c.2 (n - D + e))) • Y (n - D + e))
      = κ (M E c (P n) (z • Y (n - D))) := by
  have he := hN.pos
  set m := n - D with hm
  set d : V → ℤ := fun v => G (S N c.2 (m - v) + dv c m z) - G (S N c.2 (m - v)) with hd
  set d' : V → ℤ := fun v => G (S N c.2 (n + e - v) + dv c (n + e) z1) - G (S N c.2 (n + e - v))
    with hd'
  set w : Cfg q V := z • P m + ∑ v ∈ N, d v • Y (m - v) with hw
  set r : Cfg q V := ∑ v ∈ N.erase e, d' v • Y (n + e - v) with hr
  have h1 : F N G (c + ((1 : ℤ) • P n + z1 • Y (n + e))) = F N G c + (z1 • P (n + e) + r) := by
    rw [← add_assoc, F_Y, F_P, addP_snd, dv_P, ← add_sum_erase N _ hN.mem, add_sub_cancel_right, hcr]
    rw [hr, neg_smul, one_smul]; abel
  have h2 : F N G (c + z • Y m) = F N G c + w := F_Y N G c z m
  have h3 : F N G (c + ((1 : ℤ) • P n + z1 • Y (n + e)) + z • Y m) =
      F N G (c + ((1 : ℤ) • P n + z1 • Y (n + e))) + w := by
    rw [F_Y, hw]
    congr 2
    refine sum_congr rfl fun v hv => ?_
    rw [show c + ((1 : ℤ) • P n + z1 • Y (n + e)) = c + z1 • Y (n + e) + (1 : ℤ) • P n by abel,
      addP_snd, dv_P]
    rw [show dv (c + z1 • Y (n + e)) m z = dv c m z by unfold dv; rw [addY_ne _ _ hne], hcomm v hv]
  have hA := M_F hE ((U q V).add_mem ((U q V).zsmul_mem (P_mem n) _)
    ((U q V).zsmul_mem (Y_mem (n + e)) _)) ((U q V).zsmul_mem (Y_mem m) _) h1 h2 h3
  have hB : Ind E (z1 • Y (n + e)) (z • Y m) :=
    ((hL.yy _ _ (by grind)).zsmul_left _).zsmul_right _
  rw [M_add_left E c, hB _, add_zero, one_smul] at hA
  have hlt : ∀ v ∈ N.erase e, v < e := fun v hv =>
    lt_of_le_of_ne (hN.le v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
  have hgt : ∀ v ∈ N.erase (-e), -e < v := fun v hv =>
    lt_of_le_of_ne (hN.ge v (mem_of_mem_erase hv)) (ne_of_mem_erase hv).symm
  have hrw : Ind E r w := by
    refine Ind.symm ((IndS E w).sum_mem fun v hv => ?_)
    have hve := hlt v hv
    refine (IndS E w).zsmul_mem (Ind.symm ?_) _
    refine (IndS E (Y (n + e - v))).add_mem ((IndS E _).zsmul_mem (hL.yp _ _ (by grind)) _)
      ((IndS E _).sum_mem fun v' hv' => (IndS E _).zsmul_mem (hL.yy _ _ ?_) _)
    have := hN.ge v' hv'
    grind
  rw [M_add_left, hrw _, add_zero] at hA
  have hw2 : w = d (-e) • Y (m + e) + (z • P m + ∑ v ∈ N.erase (-e), d v • Y (m - v)) := by
    rw [hw, ← add_sum_erase N _ hN.neg_mem, sub_neg_eq_add]; abel
  have hP : Ind E (z1 • P (n + e)) (z • P m + ∑ v ∈ N.erase (-e), d v • Y (m - v)) := by
    refine Ind.zsmul_left ?_ _
    refine (IndS E (P (n + e))).add_mem ((IndS E _).zsmul_mem (hL.pp _ _ (by grind)) _)
      ((IndS E _).sum_mem fun v hv => (IndS E _).zsmul_mem (hL.py _ _ ?_) _)
    have := hgt v hv
    grind
  rw [hw2, M_add_right, hP _, add_zero] at hA
  simpa only [hd, sub_neg_eq_add] using hA

/-- Transport with a unit step of the near partner; the far partner may change in any way. -/
lemma transport (hN : IsNbr N e) {E : Cfg q V → A} (hE : Cons N G κ E) {δ D : V}
    (hL : Lead δ D E) (hδD : δ + e ≤ D) (heD : e < D) (c : Cfg q V) (n : V) (z : ℤ)
    (h1 : (c.2 (n + e)).val + 1 < q) (h2 : G (S N c.2 n + 1) = G (S N c.2 n) + 1) :
    M E (F N G c) (P (n + e))
        ((G (S N c.2 (n - D + e) + dv c (n - D) z) - G (S N c.2 (n - D + e))) • Y (n - D + e))
      = κ (M E c (P n) (z • Y (n - D))) := by
  have he := hN.pos
  have hdv : dv c (n + e) 1 = 1 := by exact_mod_cast dv_eq c (n + e) 1 h1
  have := core hN hE hL hδD c n z 1 (by rw [hdv, h2]; ring) (fun v hv => by
    rw [S_Y, if_neg, add_zero]
    intro hh
    have h3 := hN.le _ hh
    have h4 := hN.ge v hv
    grind) (by grind)
  rwa [one_smul] at this

/-- Set the present value at `k` to `t`. -/
def sy (c : Cfg q V) (k : V) (t : ℕ) : Cfg q V := c + ((t : ℤ) - ((c.2 k).val : ℤ)) • Y k

lemma sy_self (c : Cfg q V) (k : V) (t : ℕ) : (sy c k t).2 k = t := by
  rw [sy, addY_self]; push_cast; rw [ZMod.natCast_zmod_val]; ring

lemma sy_ne (c : Cfg q V) {k s : V} (t : ℕ) (h : s ≠ k) : (sy c k t).2 s = c.2 s := addY_ne _ _ h

lemma sy_fst (c : Cfg q V) (k : V) (t : ℕ) : (sy c k t).1 = c.1 := addY_fst _ _ _

lemma M_sy {E : Cfg q V → A} {m k : V} (h : Ind E (Y m) (Y k)) (c u : Cfg q V) (t : ℕ) :
    M E (sy c k t) u (Y m) = M E c u (Y m) := M_shift (h.zsmul_right _) c u

/-- Split off the neighbour `v₀` from the sum. -/
lemma S_erase (y : V → ZMod q) (s : V) {v₀ : V} (h : v₀ ∈ N) :
    S N y s = ((y (s + v₀)).val : ℤ) + ∑ v ∈ N.erase v₀, ((y (s + v)).val : ℤ) := by
  unfold S; rw [add_sum_erase N (fun v => ((y (s + v)).val : ℤ)) h]

/-- Short windows: the far step can always be made flat. -/
lemma kill0 (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) {E : Cfg q V → A}
    (hE : Cons N G κ E) {δ D : V} (hL : Lead δ D E) (hδ : 0 ≤ δ) (hδD : δ + e ≤ D)
    (hδ2 : δ < e + e) (c : Cfg q V) (n : V) (hc : (c.2 (n - D)).val + 1 < q) :
    M E c (P n) (Y (n - D)) = 0 := by
  have he := hN.pos
  set m := n - D with hm
  set c1 := sy c (n + e) 0 with hc1
  set K := ∑ v ∈ N.erase e, ((c1.2 (m + e + v)).val : ℤ) with hK
  obtain ⟨t, ht, hflat⟩ : ∃ t : ℕ, t ≤ 1 ∧ G (t + K + 1) = G (t + K) := by
    rcases flat_two hG K with h | h
    · exact ⟨0, by omega, by simpa using h⟩
    · exact ⟨1, le_rfl, by rw [show ((1 : ℕ) : ℤ) + K = K + 1 by push_cast; ring]; exact h⟩
  set c2 := sy c1 (m + e + e) t with hc2
  have hvt : ((t : ZMod q)).val = t := ZMod.val_natCast_of_lt (by omega)
  have hM : M E c2 (P n) (Y m) = M E c (P n) (Y m) := by
    rw [hc2, M_sy (hL.yy _ _ (by grind)).symm, hc1, M_sy (hL.yy _ _ (by grind)).symm]
  have hy : (c2.2 (n + e)).val ≤ 1 := by
    by_cases h : n + e = m + e + e
    · rw [h, hc2, sy_self, hvt]; exact ht
    · rw [hc2, sy_ne _ _ h, hc1, sy_self]; simp
  have hym : c2.2 m = c.2 m := by
    rw [hc2, sy_ne _ _ (by grind), hc1, sy_ne _ _ (by grind)]
  have hS : S N c2.2 (m + e) = t + K := by
    rw [S_erase _ _ hN.mem, hc2, sy_self, hvt, hK]
    congr 1
    refine sum_congr rfl fun v hv => ?_
    rw [sy_ne _ _ (fun h => (ne_of_mem_erase hv) (add_left_cancel h))]
  have hdC : dv c2 (n + e) C = C := dv_eq _ _ _ (by omega)
  have hd1 : dv c2 m 1 = 1 := by exact_mod_cast dv_eq c2 m 1 (by rw [hym]; exact hc)
  have := core hN hE hL hδD c2 n 1 C (by rw [hdC, hG.step]; ring) (fun v hv => by
    rw [S_Y]
    split_ifs
    · rw [hdC, add_right_comm, hG.step, hG.step]; ring
    · rw [add_zero]) (by grind)
  rw [hd1, hS, hflat, sub_self, zero_smul, M_zero', one_smul, hM] at this
  exact (κ.map_eq_zero_iff.1 this.symm)

/-- Make the near step cross by choice of the next cell. -/
lemma prep (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) (c : Cfg q V) (n : V) :
    ∃ b : ℕ, b < C ∧ ((sy c (n + e) b).2 (n + e)).val + 1 < q ∧
      G (S N (sy c (n + e) b).2 n + 1) = G (S N (sy c (n + e) b).2 n) + 1 := by
  obtain ⟨b, hb, h⟩ := cross_res hG (∑ v ∈ N.erase e, ((c.2 (n + v)).val : ℤ))
  have hv : ((b : ZMod q)).val = b := ZMod.val_natCast_of_lt (by omega)
  refine ⟨b, hb, by rw [sy_self, hv]; omega, ?_⟩
  have hS : S N (sy c (n + e) b).2 n = b + ∑ v ∈ N.erase e, ((c.2 (n + v)).val : ℤ) := by
    rw [S_erase _ _ hN.mem, sy_self, hv]
    congr 1
    refine sum_congr rfl fun v hv => ?_
    rw [sy_ne _ _ (fun h => (ne_of_mem_erase hv) (add_left_cancel h))]
  rw [hS]; exact h

/-- `c` and `c₀` agree behind the front `f`. -/
structure Agr (e f : V) (c c₀ : Cfg q V) : Prop where
  y : ∀ s, s < f → c.2 s = c₀.2 s
  p : ∀ s, s ≤ f - e → c.1 s = c₀.1 s

lemma Agr.step (hN : IsNbr N e) {f : V} {c c₀ : Cfg q V} (h : Agr e f c c₀) :
    Agr e (f - e) (F N G c) (F N G c₀) ∧ (F N G c).2 (f - e) =
      rmap G (∑ v ∈ N.erase e, ((c₀.2 (f - e + v)).val : ℤ)) (c₀.1 (f - e)) (c.2 f) := by
  have he := hN.pos
  refine ⟨⟨fun s hs => ?_, fun s hs => h.y s (by grind)⟩, ?_⟩
  · have hS : S N c.2 s = S N c₀.2 s := sum_congr rfl fun v hv => by
      rw [h.y (s + v) (by have := hN.le v hv; grind)]
    show ((G (S N c.2 s) : ℤ) : ZMod q) - c.1 s = ((G (S N c₀.2 s) : ℤ) : ZMod q) - c₀.1 s
    rw [hS, h.p s hs.le]
  · have hS : S N c.2 (f - e) = ((c.2 f).val : ℤ) + ∑ v ∈ N.erase e, ((c₀.2 (f - e + v)).val : ℤ) := by
      rw [S_erase _ _ hN.mem, sub_add_cancel]
      congr 1
      refine sum_congr rfl fun v hv => ?_
      have : v < e := lt_of_le_of_ne (hN.le v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
      rw [h.y _ (by grind)]
    show ((G (S N c.2 (f - e)) : ℤ) : ZMod q) - c.1 (f - e) = _
    rw [hS, h.p _ le_rfl]; rfl

/-- The far unit step at `m` does not wrap during the next `i` steps (or dies before). -/
def LF (N : Finset V) (G : ℤ → ℤ) (e : V) : ℕ → Cfg q V → V → Prop
  | 0, c, m => (c.2 m).val + 1 < q
  | i + 1, c, m => (c.2 m).val + 1 < q ∧
      (G (S N c.2 (m + e) + 1) ≠ G (S N c.2 (m + e)) → LF N G e i (F N G c) (m + e))

lemma LF.head {i : ℕ} {c : Cfg q V} {m : V} (h : LF N G e i c m) : (c.2 m).val + 1 < q := by
  cases i with
  | zero => exact h
  | succ i => exact h.1

lemma two_succ (e : V) (i : ℕ) : (2 * (i + 1)) • e = (2 * i) • e + e + e := by
  rw [show 2 * (i + 1) = 2 * i + 1 + 1 by ring, succ_nsmul, succ_nsmul]

lemma nn (hN : IsNbr N e) (i : ℕ) : 0 ≤ (2 * i) • e := nsmul_nonneg hN.pos.le _

/-- `LF` reads the state only between `m` and `m + 2 i e`. -/
lemma LF_congr (hN : IsNbr N e) (i : ℕ) : ∀ (c c' : Cfg q V) (m f : V), m + (2 * i) • e < f →
    (∀ s, m ≤ s → s < f → c.2 s = c'.2 s) → (∀ s, m < s → s < f - e → c.1 s = c'.1 s) →
    LF N G e i c m → LF N G e i c' m := by
  have he := hN.pos
  induction i with
  | zero =>
    intro c c' m f hf hy _ h
    show (c'.2 m).val + 1 < q
    rw [← hy m le_rfl (by simpa using hf)]; exact h
  | succ i ih =>
    intro c c' m f hf hy hp h
    have h0 := nn hN i
    rw [two_succ] at hf
    have hS : ∀ s, m + e ≤ s → s < f - e → S N c.2 s = S N c'.2 s := fun s h1 h2 =>
      sum_congr rfl fun v hv => by
        have := hN.le v hv
        have := hN.ge v hv
        rw [hy (s + v) (by grind) (by grind)]
    refine ⟨by rw [← hy m le_rfl (by grind)]; exact h.1, fun hx => ?_⟩
    rw [← hS (m + e) le_rfl (by grind)] at hx
    refine ih (F N G c) (F N G c') (m + e) (f - e) (by grind) (fun s h1 h2 => ?_)
      (fun s h1 h2 => hy s (by grind) (by grind)) (h.2 hx)
    show ((G (S N c.2 s) : ℤ) : ZMod q) - c.1 s = ((G (S N c'.2 s) : ℤ) : ZMod q) - c'.1 s
    rw [hS s h1 h2, hp s (by grind) h2]

/-- A family of states that agree behind the front `f`, with a rich set `Z` of values at `f`:
some member has no leading interaction. -/
lemma family (hN : IsNbr N e) (hG : IsRounding C G) (hq : C + 2 ≤ q) {E : Cfg q V → A}
    (hE : Cons N G κ E) {δ D : V} (hL : Lead δ D E) (hδ : 0 ≤ δ) (hδD : δ + e ≤ D) (heD : e < D)
    {τ : Type*} (i : ℕ) : ∀ (c : τ → Cfg q V) (c₀ : Cfg q V) (n f : V) (Z : Finset (ZMod q)),
      f = n - D + (2 * (i + 1)) • e → (∀ t, Agr e f (c t) c₀) →
      (∀ z ∈ Z, ∃ t, (c t).2 f = z) → ((ends Z).card + i) * C ^ i < Z.card → f < n + e →
      LF N G e i c₀ (n - D) → ∃ t, M E (c t) (P n) (Y (n - D)) = 0 := by
  have he := hN.pos
  have hC : 0 < C := by have := hG.two_le; omega
  induction i with
  | zero =>
    intro c c₀ n f Z hf hA hZ hcard hfn hLF
    have hf' : f = n - D + e + e := by rw [hf, two_succ]; simp [add_assoc]
    set m := n - D with hm
    -- two adjacent values
    obtain ⟨z, hz, hz1, hz2⟩ : ∃ z ∈ Z, z.val + 1 < q ∧ z + 1 ∈ Z := by
      by_contra hn
      push Not at hn
      have : ends Z = Z := filter_true_of_mem fun z hz => fun h => hn z hz h.1 h.2
      rw [this] at hcard; simp at hcard
    obtain ⟨t1, ht1⟩ := hZ z hz
    obtain ⟨t2, ht2⟩ := hZ (z + 1) hz2
    set K := ∑ v ∈ N.erase e, ((c₀.2 (m + e + v)).val : ℤ) with hK
    have flat : ∀ t, G ((((c t).2 f).val : ℤ) + K + 1) = G (((c t).2 f).val + K) →
        M E (c t) (P n) (Y m) = 0 := by
      intro t ht
      obtain ⟨b, -, hb1, hb2⟩ := prep hN hG hq (c t) n
      have h1 := transport hN hE hL hδD heD (sy (c t) (n + e) b) n 1 hb1 hb2
      rw [← hm] at h1
      have hS : S N (sy (c t) (n + e) b).2 (m + e) = ((c t).2 f).val + K := by
        rw [S_erase _ _ hN.mem, ← hf', sy_ne _ _ (by grind), hK]
        congr 1
        refine sum_congr rfl fun v hv => ?_
        have : v < e := lt_of_le_of_ne (hN.le v (mem_of_mem_erase hv)) (ne_of_mem_erase hv)
        rw [sy_ne _ _ (by grind), (hA t).y _ (by grind)]
      have hy : (sy (c t) (n + e) b).2 m = c₀.2 m := by
        rw [sy_ne _ _ (by grind), (hA t).y _ (by grind)]
      have hd : dv (sy (c t) (n + e) b) m 1 = 1 := by
        exact_mod_cast dv_eq (sy (c t) (n + e) b) m 1 (by rw [hy]; exact hLF.head)
      rw [hS, hd, ht, sub_self, zero_smul, M_zero', one_smul,
        M_sy (hL.yy _ _ (by grind)).symm] at h1
      exact κ.map_eq_zero_iff.1 h1.symm
    rcases flat_two hG (z.val + K) with h | h
    · exact ⟨t1, flat t1 (by rw [ht1]; exact h)⟩
    · refine ⟨t2, flat t2 ?_⟩
      rw [ht2, val_succ hz1]
      push_cast
      rw [show (z.val : ℤ) + 1 + K = z.val + K + 1 by ring]; exact h
  | succ i ih =>
    intro c c₀ n f Z hf hA hZ hcard hfn hLF
    have h0 := nn hN i
    have hf' : f = n - D + e + e + ((2 * i) • e + e + e) := by
      rw [hf, two_succ e (i + 1), two_succ]; abel
    have hZne : Z.Nonempty := card_pos.1 (Nat.zero_le _ |>.trans_lt hcard)
    set m := n - D with hm
    choose b hb0 hb1 hb2 using fun t => prep hN hG hq (c t) n
    set c' : τ → Cfg q V := fun t => sy (c t) (n + e) (b t) with hc'
    have hA' : ∀ t, Agr e f (c' t) c₀ := fun t =>
      ⟨fun s hs => by rw [hc']; simp only; rw [sy_ne _ _ (by grind)]; exact (hA t).y s hs,
       fun s hs => by rw [hc']; simp only; rw [sy_fst]; exact (hA t).p s hs⟩
    set s0 := S N c₀.2 (m + e) with hs0
    have hT : ∀ t, M E (F N G (c' t)) (P (n + e)) ((G (s0 + 1) - G s0) • Y (m + e)) =
        κ (M E (c t) (P n) (Y m)) := by
      intro t
      have h1 := transport hN hE hL hδD heD (c' t) n 1 (hb1 t) (hb2 t)
      rw [← hm] at h1
      have hS : S N (c' t).2 (m + e) = s0 := sum_congr rfl fun v hv => by
        have := hN.le v hv
        rw [(hA' t).y _ (by grind)]
      have hd : dv (c' t) m 1 = 1 := by
        exact_mod_cast dv_eq (c' t) m 1 (by rw [(hA' t).y _ (by grind)]; exact hLF.head)
      rw [hS, hd, one_smul, hc'] at h1
      simp only at h1
      rwa [M_sy (hL.yy _ _ (by grind)).symm] at h1
    rcases hG.unit s0 with h | h
    · obtain ⟨z, hz⟩ := hZne
      obtain ⟨t, -⟩ := hZ z hz
      refine ⟨t, κ.map_eq_zero_iff.1 ?_⟩
      rw [← hT, h, zero_smul, M_zero']
    · rw [h] at hT
      simp only [one_smul] at hT
      set K := ∑ v ∈ N.erase e, ((c₀.2 (f - e + v)).val : ℤ) with hK
      have hmD : m + e = n + e - D := by rw [hm]; abel
      obtain ⟨t, ht⟩ := ih (fun t => F N G (c' t)) (F N G c₀) (n + e) (f - e)
        (Z.image (rmap G K (c₀.1 (f - e)))) (by rw [hf, hm, two_succ e (i + 1)]; abel)
        (fun t => ((hA' t).step hN).1)
        (fun z' hz' => by
          obtain ⟨z, hz, rfl⟩ := mem_image.1 hz'
          obtain ⟨t, ht⟩ := hZ z hz
          refine ⟨t, ?_⟩
          have h1 := ((hA' t).step (G := G) hN).2
          rw [h1, hc']; simp only
          rw [sy_ne _ _ hfn.ne, ht])
        (by
          have h1 := ends_image hG K (c₀.1 (f - e)) Z
          have h2 := card_image_rmap hG K (c₀.1 (f - e)) Z
          have h3 := hcard.trans_le h2
          rw [pow_succ, ← mul_assoc, mul_comm _ C] at h3
          refine lt_of_le_of_lt (Nat.mul_le_mul_right _ ?_) (lt_of_mul_lt_mul_left h3 (Nat.zero_le C))
          omega)
        (by grind)
        (by rw [← hmD]; exact hLF.2 (by rw [← hs0]; omega))
      refine ⟨t, κ.map_eq_zero_iff.1 ?_⟩
      rw [← hT, hmD]; exact ht

/-- **Lemma N.**  If the far unit step does not wrap during `i + 1` steps, the leading interaction
is zero. -/
lemma lemmaN (hN : IsNbr N e) (hG : IsRounding C G) (i : ℕ)
    (hq : (i + 2) * C ^ (i + 1) + C + 1 ≤ q) {E : Cfg q V → A} (hE : Cons N G κ E) {δ D : V}
    (hL : Lead δ D E) (hδ : 0 ≤ δ) (hδD : δ + e ≤ D) (hδi : δ < (2 * (i + 1 + 1)) • e)
    (hDi : (2 * (i + 1)) • e + e ≤ D) (c : Cfg q V) (n : V) (hLF : LF N G e (i + 1) c (n - D)) :
    M E c (P n) (Y (n - D)) = 0 := by
  have he := hN.pos
  have h0 := nn hN i
  have hC : 2 ≤ C := by have := hG.two_le; omega
  have hpow : 1 ≤ C ^ i := Nat.one_le_pow _ _ (by omega)
  have hq2 : C + 2 ≤ q := by
    have : 1 ≤ (i + 2) * C ^ (i + 1) := Nat.mul_pos (by omega) (pow_pos (by omega) _)
    omega
  have heD : e < D := by rw [two_succ] at hDi; grind
  set m := n - D with hm
  set f := m + (2 * (i + 1 + 1)) • e with hf
  have hf' : f = m + e + e + ((2 * i) • e + e + e) := by rw [hf, two_succ, two_succ]; abel
  have hfn : f ≤ n + e := by
    rw [two_succ] at hDi; rw [hf', hm]; grind
  set T := (q - 1) / C with hT
  have hTC : C * T ≤ q - 1 := Nat.mul_div_le _ _
  have hTbig : (i + 2) * C ^ i < T := by
    refine Nat.lt_of_succ_le ((Nat.le_div_iff_mul_le (by omega)).2 ?_)
    calc ((i + 2) * C ^ i + 1) * C = (i + 2) * C ^ (i + 1) + C := by ring
      _ ≤ q - 1 := by omega
  -- the prepared family
  have hfam : ∃ b₀ : ℕ, b₀ < C ∧ ∀ t : Fin T, ∃ c' : Cfg q V, Agr e f c' c ∧
      c'.2 f = ((b₀ + C * t : ℕ) : ZMod q) ∧ (c'.2 (n + e)).val + 1 < q ∧
      G (S N c'.2 n + 1) = G (S N c'.2 n) + 1 ∧ M E c' (P n) (Y m) = M E c (P n) (Y m) := by
    have hyf : Ind E (Y m) (Y f) := (hL.yy _ _ (by rw [hf]; grind)).symm
    have hlt : ∀ (b₀ : ℕ), b₀ < C → ∀ t : Fin T, b₀ + C * t + 1 < q := fun b₀ hb t => by
      have h1 : C * (t + 1) ≤ C * T := Nat.mul_le_mul_left _ t.2
      rw [Nat.mul_add, mul_one] at h1; omega
    by_cases hc : n + e = f
    · obtain ⟨b, hb, h⟩ := cross_res hG (∑ v ∈ N.erase e, ((c.2 (n + v)).val : ℤ))
      refine ⟨b, hb, fun t => ⟨sy c f (b + C * t), ⟨fun s hs => sy_ne _ _ hs.ne, fun s _ => by
        rw [sy_fst]⟩, sy_self _ _ _, ?_, ?_, M_sy hyf _ _ _⟩⟩
      · rw [hc, sy_self, ZMod.val_natCast_of_lt (by have := hlt b hb t; omega)]; exact hlt b hb t
      · have hS : S N (sy c f (b + C * t)).2 n =
            b + ∑ v ∈ N.erase e, ((c.2 (n + v)).val : ℤ) + C * (t : ℕ) := by
          rw [S_erase _ _ hN.mem, hc, sy_self,
            ZMod.val_natCast_of_lt (by have := hlt b hb t; omega)]
          rw [sum_congr rfl fun v hv => by
            rw [sy_ne _ _ (by rw [← hc]; exact fun h => (ne_of_mem_erase hv) (add_left_cancel h))]]
          push_cast; ring
        rw [hS, add_right_comm, hG.step_mul, hG.step_mul, h]; ring
    · have hfn' : f < n + e := lt_of_le_of_ne hfn (Ne.symm hc)
      refine ⟨0, by omega, fun t => ?_⟩
      obtain ⟨b, -, hb1, hb2⟩ := prep hN hG hq2 (sy c f (0 + C * t)) n
      refine ⟨_, ⟨fun s hs => ?_, fun s _ => ?_⟩, ?_, hb1, hb2, ?_⟩
      · rw [sy_ne _ _ (by grind), sy_ne _ _ hs.ne]
      · rw [sy_fst, sy_fst]
      · rw [sy_ne _ _ hfn'.ne, sy_self]
      · rw [M_sy (hL.yy _ _ (by grind)).symm, M_sy hyf]
  obtain ⟨b₀, hb₀, hfam⟩ := hfam
  choose c' hA hyf hb1 hb2 hM using hfam
  have hTpos : 0 < T := by omega
  set s0 := S N c.2 (m + e) with hs0
  have hTr : ∀ t, M E (F N G (c' t)) (P (n + e)) ((G (s0 + 1) - G s0) • Y (m + e)) =
      κ (M E c (P n) (Y m)) := by
    intro t
    have h1 := transport hN hE hL hδD heD (c' t) n 1 (hb1 t) (hb2 t)
    rw [← hm] at h1
    have hS : S N (c' t).2 (m + e) = s0 := sum_congr rfl fun v hv => by
      have := hN.le v hv
      rw [(hA t).y _ (by grind)]
    have hd : dv (c' t) m 1 = 1 := by
      exact_mod_cast dv_eq (c' t) m 1 (by rw [(hA t).y _ (by grind)]; exact hLF.head)
    rwa [hS, hd, one_smul, hM] at h1
  rcases hG.unit s0 with h | h
  · refine κ.map_eq_zero_iff.1 ?_
    rw [← hTr ⟨0, hTpos⟩, h, zero_smul, M_zero']
  · rw [h] at hTr
    simp only [one_smul] at hTr
    have hmD : m + e = n + e - D := by rw [hm]; abel
    set K := ∑ v ∈ N.erase e, ((c.2 (f - e + v)).val : ℤ) with hK
    set u := c.1 (f - e) with hu
    set g : ℕ → ZMod q := fun t => ((G (b₀ + K) : ℤ) : ZMod q) - u + t with hg
    have hval : ∀ t : Fin T, (F N G (c' t)).2 (f - e) = g t := by
      intro t
      rw [((hA t).step hN).2, hyf, rmap, ZMod.val_natCast_of_lt (by
        have h1 : C * (t + 1) ≤ C * T := Nat.mul_le_mul_left _ t.2
        rw [Nat.mul_add, mul_one] at h1; omega)]
      rw [show ((b₀ + C * t : ℕ) : ℤ) + K = b₀ + K + C * (t : ℕ) by push_cast; ring, hG.step_mul, hg]
      push_cast; ring
    have hTq : T ≤ q - 1 := Nat.div_le_self _ _
    have hinj : Set.InjOn g (Finset.range T) := by
      intro a ha b hb hab
      have ha' := Finset.mem_range.1 ha
      have hb' := Finset.mem_range.1 hb
      have h1 := congrArg ZMod.val (add_left_cancel hab)
      rwa [ZMod.val_natCast_of_lt (by omega), ZMod.val_natCast_of_lt (by omega)] at h1
    have hends : (ends ((Finset.range T).image g)).card ≤ 2 := by
      have : ends ((Finset.range T).image g) ⊆ {-1, g (T - 1)} := by
        intro z hz
        obtain ⟨h1, h2⟩ := mem_filter.1 hz
        obtain ⟨t, ht, rfl⟩ := mem_image.1 h1
        rw [mem_insert, mem_singleton]
        by_cases h3 : (g t).val + 1 < q
        · right
          by_cases h4 : t + 1 < T
          · exact absurd ⟨h3, mem_image.2 ⟨t + 1, Finset.mem_range.2 h4, by
              rw [hg]; push_cast; ring⟩⟩ h2
          · rw [show t = T - 1 by have := Finset.mem_range.1 ht; omega]
        · left; exact eq_neg_one h3
      exact (card_le_card this).trans card_le_two
    obtain ⟨t, ht⟩ := family hN hG hq2 hE hL hδ hδD heD i (fun t => F N G (c' t)) (F N G c) (n + e)
      (f - e) ((Finset.range T).image g) (by rw [hf, hm, two_succ e (i + 1)]; abel)
      (fun t => ((hA t).step hN).1)
      (fun z hz => by
        obtain ⟨t, ht, rfl⟩ := mem_image.1 hz
        exact ⟨⟨t, Finset.mem_range.1 ht⟩, hval _⟩)
      (by
        rw [card_image_of_injOn hinj, card_range]
        refine lt_of_le_of_lt (Nat.mul_le_mul_right _ ?_) hTbig
        omega)
      (by grind) (by rw [← hmD]; exact hLF.2 (by rw [← hs0]; omega))
    refine κ.map_eq_zero_iff.1 ?_
    rw [← hTr t, hmD]; exact ht


end order
end RoundedMod
