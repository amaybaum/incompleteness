import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
import Mathlib.Algebra.MvPolynomial.PDeriv
import Mathlib.Algebra.MvPolynomial.Variables
import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finiteness
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic.LinearCombination

/-! From the two-digit law itself (O1) to the limit on what two separate regions can know. -/
namespace Chain
open Module

/-! ## 1. Linear algebra -/
section Abstract
variable {F V U : Type*} [Field F] [AddCommGroup V] [Module F V] [AddCommGroup U] [Module F U]
  [FiniteDimensional F V] [FiniteDimensional F U]

/-- `U`: carrier settings, `V`: all fine settings, `ρ`: carrier part, `e`: put zeros elsewhere.
`K`: known combinations; `K^⊥`: the settings on which they all read 0. `ZA`: end settings that show
nothing on region `A`. The carrier parts of those start settings that stay unseen at `A`, and the
same for `B`, have dimensions that add up to at least `dim U`. -/
theorem unseen_balance (w : LinearMap.BilinForm F V) (hw : w.IsAlt) (hnd : w.Nondegenerate)
    (wU : LinearMap.BilinForm F U) (hU : wU.IsAlt) (hUnd : wU.Nondegenerate)
    (ρ : V →ₗ[F] U) (e : U →ₗ[F] V) (he : ∀ u, ρ (e u) = u)
    (hadj : ∀ u v, w (e u) v = wU u (ρ v))
    (K : Submodule F V) (hK : ∀ k ∈ K, ρ k = 0) (hKK : ∀ k ∈ K, ∀ k' ∈ K, w k k' = 0)
    (M : V →ₗ[F] V) (hM : ∀ x y, w (M x) (M y) = w x y)
    (ZA ZB : Submodule F V) (hZ : w.orthogonal ZA ≤ ZB) :
    finrank F U ≤ finrank F ((w.orthogonal K ⊓ ZA.comap M).map ρ)
      + finrank F ((w.orthogonal K ⊓ ZB.comap M).map ρ) := by
  have hinj : Function.Injective M := by
    rw [injective_iff_map_eq_zero]
    intro v hv
    refine hnd.1 v fun u => ?_
    rw [← hM, hv, map_zero, LinearMap.zero_apply]
  have hsurj : Function.Surjective M := LinearMap.injective_iff_surjective.1 hinj
  set N := (w.orthogonal ZA).comap M with hN
  have h1 : w.orthogonal (K ⊔ N) ≤ w.orthogonal K ⊓ ZA.comap M := by
    intro m hm
    refine ⟨fun k hk => hm k (Submodule.mem_sup_left hk), ?_⟩
    change M m ∈ ZA
    rw [← LinearMap.BilinForm.orthogonal_orthogonal hnd hw.isRefl ZA]
    intro a ha
    obtain ⟨a0, rfl⟩ := hsurj a
    change w (M a0) (M m) = 0
    rw [hM]; exact hm a0 (Submodule.mem_sup_right ha)
  have h2 : w.orthogonal (w.orthogonal K ⊓ ZA.comap M) ≤ K ⊔ N := by
    have := LinearMap.BilinForm.orthogonal_le (B := w) h1
    rwa [LinearMap.BilinForm.orthogonal_orthogonal hnd hw.isRefl] at this
  have h3 : wU.orthogonal ((w.orthogonal K ⊓ ZA.comap M).map ρ)
      ≤ (w.orthogonal K ⊓ ZB.comap M).map ρ := by
    intro r hr
    have hr1 : e r ∈ K ⊔ N := h2 fun v hv => by
      change w v (e r) = 0
      rw [← hw.neg_eq, hadj, ← hU.neg_eq, neg_neg]
      exact hr _ (Submodule.mem_map_of_mem hv)
    obtain ⟨k, hk, a, ha, hka⟩ := Submodule.mem_sup.1 hr1
    refine ⟨a, ⟨fun k' hk' => ?_, hZ ha⟩, ?_⟩
    · change w k' a = 0
      have h5 : w k' (e r) = 0 := by
        rw [← hw.neg_eq, hadj, hK k' hk', map_zero, neg_zero]
      rw [← hka, map_add, hKK k' hk' k hk, zero_add] at h5
      exact h5
    · have := congrArg ρ hka
      rwa [map_add, hK k hk, zero_add, he] at this
  have h4 := Submodule.finrank_mono h3
  rw [LinearMap.BilinForm.finrank_orthogonal hUnd] at h4
  omega

end Abstract

/-! ## 2. The pairing of fine settings -/
abbrev F2 := ZMod 2
/-- One bit `x_f` and one bit `p_f` for each cell of `α`. -/
abbrev Fine (α : Type*) := (α → F2) × (α → F2)

section Pairing
variable {α : Type*} [Fintype α]

/-- `<a,b> = Σ (a.x b.p - a.p b.x)`. -/
def pair (α : Type*) [Fintype α] : LinearMap.BilinForm F2 (Fine α) :=
  LinearMap.mk₂ F2 (fun a b => ∑ i, (a.1 i * b.2 i - a.2 i * b.1 i))
    (fun a a' b => by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
    (fun c a b => by
      rw [smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by
        simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)
    (fun a b b' => by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun i _ => by simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply]; ring)
    (fun c a b => by
      rw [smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by
        simp only [Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul]; ring)

theorem pair_apply (a b : Fine α) : pair α a b = ∑ i, (a.1 i * b.2 i - a.2 i * b.1 i) := rfl

theorem pair_alt : (pair α).IsAlt := fun a => by
  rw [pair_apply]; exact Finset.sum_eq_zero fun i _ => by ring

variable [DecidableEq α]

theorem pair_single_x (b : Fine α) (i : α) : pair α (Pi.single i 1, 0) b = b.2 i := by
  simp [pair_apply, Pi.single_apply]

theorem pair_single_p (b : Fine α) (i : α) : pair α (0, Pi.single i 1) b = - b.1 i := by
  simp [pair_apply, Pi.single_apply]

theorem pair_nondeg : (pair α).Nondegenerate := by
  have h : ∀ b : Fine α, (∀ a, pair α a b = 0) → b = 0 := by
    intro b hb
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
    · have := hb (0, Pi.single i 1); rw [pair_single_p, neg_eq_zero] at this; exact this
    · have := hb (Pi.single i 1, 0); rw [pair_single_x] at this; exact this
  refine ⟨fun a ha => h a fun b => ?_, h⟩
  rw [← pair_alt.neg_eq, ha, neg_zero]

end Pairing

/-! ## 3. The law: cells `(x,p)` with `x, p ∈ Z_4` -/
abbrev Z4 := ZMod 4
abbrev State (ι : Type*) := (ι → Z4) × (ι → Z4)

section Law
open MvPolynomial
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- The contacts of the law. -/
inductive Step (ι : Type*)
  /-- write with kick: `x_y += f(x)`, `p_j -= (∂f/∂x_j) p_y`; `f` does not contain `x_y` -/
  | contact (y : ι) (f : MvPolynomial ι Z4) (hf : y ∉ f.vars)
  /-- quarter turn of cell `i`: `(x,p) ↦ (p,-x)` -/
  | turn (i : ι)
  /-- cells change places -/
  | move (σ : Equiv.Perm ι)

noncomputable def Step.act : Step ι → State ι → State ι
  | contact y f _, z => (fun i => z.1 i + if i = y then eval z.1 f else 0,
      fun j => z.2 j - eval z.1 (pderiv j f) * z.2 y)
  | turn i, z => (fun j => if j = i then z.2 j else z.1 j, fun j => if j = i then - z.1 j else z.2 j)
  | move σ, z => (fun j => z.1 (σ j), fun j => z.2 (σ j))

omit [Fintype ι] in
/-- Every contact is one-to-one on ALL states. -/
theorem Step.act_injective (s : Step ι) : Function.Injective s.act := by
  cases s with
  | contact y f hf =>
    rintro ⟨x, p⟩ ⟨x', p'⟩ h
    have h1 : ∀ i, x i + (if i = y then eval x f else 0) = x' i + if i = y then eval x' f else 0 :=
      fun i => congrFun (congrArg Prod.fst h) i
    have h2 : ∀ j, p j - eval x (pderiv j f) * p y = p' j - eval x' (pderiv j f) * p' y :=
      fun j => congrFun (congrArg Prod.snd h) j
    have hne : ∀ i, i ≠ y → x i = x' i := fun i hi => by simpa [hi] using h1 i
    have hev : eval x f = eval x' f :=
      hom_congr_vars (f₁ := eval x) (f₂ := eval x') (by ext; simp)
        (fun i hi _ => by simpa using hne i (fun e => hf (e ▸ hi))) rfl
    have hx : x = x' := funext fun i => by
      by_cases hi : i = y
      · have := h1 i; rw [if_pos hi, if_pos hi, hev] at this; exact add_right_cancel this
      · exact hne i hi
    subst hx
    have hpy : p y = p' y := by
      have := h2 y; rw [pderiv_eq_zero_of_notMem_vars hf] at this; simpa using this
    refine Prod.ext rfl (funext fun j => ?_)
    have := h2 j; rw [hpy] at this; exact sub_left_injective this
  | turn i =>
    rintro ⟨x, p⟩ ⟨x', p'⟩ h
    have h1 : ∀ j, (if j = i then p j else x j) = if j = i then p' j else x' j :=
      fun j => congrFun (congrArg Prod.fst h) j
    have h2 : ∀ j, (if j = i then - x j else p j) = if j = i then - x' j else p' j :=
      fun j => congrFun (congrArg Prod.snd h) j
    refine Prod.ext (funext fun j => ?_) (funext fun j => ?_) <;> by_cases hj : j = i
    · simpa [hj] using h2 j
    · simpa [hj] using h1 j
    · simpa [hj] using h1 j
    · simpa [hj] using h2 j
  | move σ =>
    rintro ⟨x, p⟩ ⟨x', p'⟩ h
    refine Prod.ext (funext fun j => ?_) (funext fun j => ?_)
    · have : x (σ (σ.symm j)) = x' (σ (σ.symm j)) :=
        congrFun (congrArg Prod.fst h) (σ.symm j)
      rwa [Equiv.apply_symm_apply] at this
    · have : p (σ (σ.symm j)) = p' (σ (σ.symm j)) :=
        congrFun (congrArg Prod.snd h) (σ.symm j)
      rwa [Equiv.apply_symm_apply] at this

/-- A run: any list of contacts, first one first. -/
noncomputable def run (L : List (Step ι)) (z : State ι) : State ι := L.foldl (fun z s => s.act z) z

def coarse : Z4 →+* F2 := ZMod.castHom (by decide) F2
/-- `dbl b = 2b`. -/
def dbl : F2 →+ Z4 := AddMonoidHom.mk' (fun b => if b = 0 then 0 else 2) (by decide)
theorem dbl_inj : Function.Injective dbl := by
  intro a b; revert a b; decide
theorem mul_dbl : ∀ (r : Z4) (b : F2), r * dbl b = dbl (coarse r * b) := by decide
theorem dbl_mul_dbl : ∀ a b : F2, dbl a * dbl b = 0 := by decide

/-- Change the fine digits of `z` by `w`. -/
def shift (z : State ι) (w : Fine ι) : State ι :=
  (fun i => z.1 i + dbl (w.1 i), fun i => z.2 i + dbl (w.2 i))

theorem eval_shift (p : MvPolynomial ι Z4) (c : ι → Z4) (w : ι → F2) :
    eval (fun i => c i + dbl (w i)) p
      = eval c p + dbl (∑ j, coarse (eval c (pderiv j p)) * w j) := by
  induction p using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq =>
    simp only [map_add, hp, hq, add_mul, Finset.sum_add_distrib]; ring
  | mul_X p i hp =>
    have hs : ∑ j, coarse (eval c (pderiv j (p * X i))) * w j
        = coarse (c i) * (∑ j, coarse (eval c (pderiv j p)) * w j) + coarse (eval c p) * w i := by
      simp only [pderiv_mul, map_add, map_mul, eval_X, add_mul, Finset.sum_add_distrib,
        Finset.mul_sum]
      congr 1
      · exact Finset.sum_congr rfl fun j _ => by ring
      · rw [Finset.sum_eq_single i]
        · simp
        · intro j _ hj; simp [pderiv_X, Ne.symm hj]
        · simp
    rw [hs, map_mul, map_mul, hp, eval_X, eval_X, map_add, ← mul_dbl, ← mul_dbl]
    linear_combination dbl_mul_dbl (∑ j, coarse (eval c (pderiv j p)) * w j) (w i)

omit [Fintype ι] in
theorem pderiv_comm (i j : ι) (p : MvPolynomial ι Z4) :
    pderiv i (pderiv j p) = pderiv j (pderiv i p) := by
  induction p using MvPolynomial.induction_on with
  | C a => simp
  | add p q hp hq => simp only [map_add, hp, hq]
  | mul_X p k hp =>
    have hX : ∀ a b : ι, pderiv a (pderiv b (X k : MvPolynomial ι Z4)) = 0 := by
      intro a b
      by_cases h : k = b
      · subst h; simp
      · simp [pderiv_X_of_ne h]
    simp only [pderiv_mul, map_add, hp, hX]; ring

/-- The contact identity: writing and kicking keep the pairing. `a`: slopes, `H`: symmetric table of
second slopes. -/
theorem kick_keeps (y : ι) (a : ι → F2) (H : ι → ι → F2) (hsym : ∀ i j, H i j = H j i)
    (ha : a y = 0) (hH : ∀ k, H y k = 0) (d d' : Fine ι) :
    pair ι (fun i => d.1 i + if i = y then ∑ j, a j * d.1 j else 0,
        fun j => d.2 j - a j * d.2 y - ∑ k, H j k * d.1 k)
      (fun i => d'.1 i + if i = y then ∑ j, a j * d'.1 j else 0,
        fun j => d'.2 j - a j * d'.2 y - ∑ k, H j k * d'.1 k) = pair ι d d' := by
  have key : ∀ d d' : Fine ι, ∑ i, (d.1 i + if i = y then ∑ j, a j * d.1 j else 0) *
      (d'.2 i - a i * d'.2 y - ∑ k, H i k * d'.1 k)
      = ∑ i, d.1 i * d'.2 i - ∑ i, ∑ k, H i k * d.1 i * d'.1 k := by
    intro d d'
    have p : ∀ i, (d.1 i + if i = y then ∑ j, a j * d.1 j else 0) *
        (d'.2 i - a i * d'.2 y - ∑ k, H i k * d'.1 k)
        = d.1 i * d'.2 i - a i * d.1 i * d'.2 y - ∑ k, H i k * d.1 i * d'.1 k
          + if i = y then (∑ j, a j * d.1 j) * d'.2 y else 0 := by
      intro i
      have e2 : ∑ k, H i k * d.1 i * d'.1 k = d.1 i * ∑ k, H i k * d'.1 k := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => by ring
      rw [e2]
      split_ifs with h
      · subst h
        have e3 : ∑ k, H i k * d'.1 k = 0 := Finset.sum_eq_zero fun k _ => by rw [hH, zero_mul]
        rw [e3, ha]; ring
      · ring
    rw [Finset.sum_congr rfl fun i _ => p i, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      Finset.sum_sub_distrib, Finset.sum_ite_eq', if_pos (Finset.mem_univ y), Finset.sum_mul]
    ring
  have k1 := key d d'
  have k2 := key d' d
  have e3 : ∑ i, ∑ k, H i k * d'.1 i * d.1 k = ∑ i, ∑ k, H i k * d.1 i * d'.1 k := by
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => by rw [hsym]; ring
  rw [e3] at k2
  rw [pair_apply, pair_apply, Finset.sum_sub_distrib, Finset.sum_sub_distrib]
  simp only [mul_comm (_ - _ - _) (_ + _)]
  rw [k1, k2]
  simp only [mul_comm (d.2 _)]
  ring

/-- **One contact moves the fine digits linearly and keeps the pairing**; the linear map `M` depends
on the state only through `z`, not on the fine change `w`. -/
theorem step_fine (s : Step ι) (z : State ι) : ∃ M : Fine ι →ₗ[F2] Fine ι,
    (∀ w, s.act (shift z w) = shift (s.act z) (M w)) ∧ ∀ a b, pair ι (M a) (M b) = pair ι a b := by
  cases s with
  | contact y f hf =>
    have hy : pderiv y f = 0 := pderiv_eq_zero_of_notMem_vars hf
    let a : ι → F2 := fun j => coarse (eval z.1 (pderiv j f))
    let H : ι → ι → F2 := fun j k => coarse (z.2 y) * coarse (eval z.1 (pderiv k (pderiv j f)))
    refine ⟨(AddMonoidHom.mk' (fun d : Fine ι =>
      ((fun i => d.1 i + if i = y then ∑ j, a j * d.1 j else 0,
        fun j => d.2 j - a j * d.2 y - ∑ k, H j k * d.1 k) : Fine ι)) ?_).toZModLinearMap 2, ?_, ?_⟩
    · intro d d'
      refine Prod.ext (funext fun i => ?_) (funext fun j => ?_)
      · simp only [Prod.fst_add, Pi.add_apply, mul_add, Finset.sum_add_distrib]
        split_ifs <;> ring
      · simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, mul_add, Finset.sum_add_distrib]; ring
    · intro d
      refine Prod.ext (funext fun i => ?_) (funext fun j => ?_)
      · change z.1 i + dbl (d.1 i) + (if i = y then eval (fun i => z.1 i + dbl (d.1 i)) f else 0)
          = z.1 i + (if i = y then eval z.1 f else 0)
            + dbl (d.1 i + if i = y then ∑ j, a j * d.1 j else 0)
        rw [eval_shift, map_add]
        split_ifs
        · ring
        · rw [map_zero]; ring
      · change z.2 j + dbl (d.2 j) - eval (fun i => z.1 i + dbl (d.1 i)) (pderiv j f)
            * (z.2 y + dbl (d.2 y))
          = z.2 j - eval z.1 (pderiv j f) * z.2 y
            + dbl (d.2 j - a j * d.2 y - ∑ k, H j k * d.1 k)
        have hHs : ∑ k, H j k * d.1 k
            = coarse (z.2 y) * ∑ k, coarse (eval z.1 (pderiv k (pderiv j f))) * d.1 k := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun k _ => mul_assoc _ _ _
        rw [eval_shift, hHs, map_sub, map_sub, ← mul_dbl, ← mul_dbl]
        linear_combination - dbl_mul_dbl
          (∑ k, coarse (eval z.1 (pderiv k (pderiv j f))) * d.1 k) (d.2 y)
    · intro d d'
      refine kick_keeps y a H (fun i j => ?_) ?_ (fun k => ?_) d d'
      · simp only [H, pderiv_comm i j]
      · simp only [a, hy, map_zero]
      · simp only [H, hy, map_zero, mul_zero]
  | turn i =>
    have hn : ∀ b : F2, dbl (-b) = - dbl b := map_neg dbl
    refine ⟨(AddMonoidHom.mk' (fun d : Fine ι =>
      ((fun j => if j = i then d.2 j else d.1 j,
        fun j => if j = i then - d.1 j else d.2 j) : Fine ι)) ?_).toZModLinearMap 2, ?_, ?_⟩
    · intro d d'
      refine Prod.ext (funext fun j => ?_) (funext fun j => ?_) <;>
        simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply] <;> split_ifs <;> ring
    · intro d
      refine Prod.ext (funext fun j => ?_) (funext fun j => ?_)
      · change (if j = i then z.2 j + dbl (d.2 j) else z.1 j + dbl (d.1 j))
          = (if j = i then z.2 j else z.1 j) + dbl (if j = i then d.2 j else d.1 j)
        split_ifs <;> rfl
      · change (if j = i then - (z.1 j + dbl (d.1 j)) else z.2 j + dbl (d.2 j))
          = (if j = i then - z.1 j else z.2 j) + dbl (if j = i then - d.1 j else d.2 j)
        split_ifs
        · rw [hn]; ring
        · rfl
    · intro d d'
      change ∑ j, ((if j = i then d.2 j else d.1 j) * (if j = i then - d'.1 j else d'.2 j)
        - (if j = i then - d.1 j else d.2 j) * (if j = i then d'.2 j else d'.1 j)) = _
      rw [pair_apply]
      exact Finset.sum_congr rfl fun j _ => by split_ifs <;> ring
  | move σ =>
    refine ⟨(AddMonoidHom.mk' (fun d : Fine ι =>
      ((fun j => d.1 (σ j), fun j => d.2 (σ j)) : Fine ι)) fun _ _ => rfl).toZModLinearMap 2,
      fun _ => rfl, fun d d' => ?_⟩
    exact Equiv.sum_comp σ fun i => d.1 i * d'.2 i - d.2 i * d'.1 i

/-- The same for a run of any length. -/
theorem run_fine (L : List (Step ι)) (z : State ι) : ∃ M : Fine ι →ₗ[F2] Fine ι,
    (∀ w, run L (shift z w) = shift (run L z) (M w)) ∧ ∀ a b, pair ι (M a) (M b) = pair ι a b := by
  induction L generalizing z with
  | nil => exact ⟨LinearMap.id, fun _ => rfl, fun _ _ => rfl⟩
  | cons s L ih =>
    obtain ⟨M, h1, h2⟩ := step_fine s z
    obtain ⟨M', h1', h2'⟩ := ih (s.act z)
    refine ⟨M' ∘ₗ M, fun w => ?_, fun a b => ?_⟩
    · change run L (s.act (shift z w)) = shift (run L (s.act z)) (M' (M w))
      rw [h1, h1']
    · rw [LinearMap.comp_apply, LinearMap.comp_apply, h2', h2]

end Law

/-! ## 4. The limit -/
section Limit
open MvPolynomial
variable {κ η : Type*} [Fintype κ] [DecidableEq κ] [Fintype η] [DecidableEq η]

/-- Two states look the same to whoever holds the cells of `P`. -/
def SameOn {ι : Type*} (P : Finset ι) (z z' : State ι) : Prop :=
  ∀ i ∈ P, z.1 i = z'.1 i ∧ z.2 i = z'.2 i

/-- Allowed fine starts. `κ`: carriers, `η`: all other cells. Carriers: both fine bits free. Other
cells: fine bit of `x` fixed (to the value it has in the reference state `z`), fine bit of `p` free. -/
def Start (w : Fine (κ ⊕ η)) : Prop := ∀ h : η, w.1 (Sum.inr h) = 0

instance : DecidablePred (Start (κ := κ) (η := η)) := fun _ => inferInstanceAs (Decidable (∀ _, _))

/-- The carriers' fine bits: `2 * card κ` bits. -/
def carrier : Fine (κ ⊕ η) →ₗ[F2] Fine κ where
  toFun w := (fun k => w.1 (Sum.inl k), fun k => w.2 (Sum.inl k))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

/-- Put zeros on the other cells. -/
def extend : Fine κ →ₗ[F2] Fine (κ ⊕ η) where
  toFun u := (Sum.elim u.1 0, Sum.elim u.2 0)
  map_add' u v := by ext i <;> rcases i with i | i <;> simp
  map_smul' c u := by ext i <;> rcases i with i | i <;> simp

/-- The known combinations. -/
def Known (κ η : Type*) : Submodule F2 (Fine (κ ⊕ η)) where
  carrier := {v | v.1 = 0 ∧ ∀ k, v.2 (Sum.inl k) = 0}
  zero_mem' := ⟨rfl, fun _ => rfl⟩
  add_mem' := by
    rintro a b ⟨h1, h2⟩ ⟨h3, h4⟩
    exact ⟨by simp [h1, h3], fun k => by simp [h2, h4]⟩
  smul_mem' := by
    rintro c a ⟨h1, h2⟩
    exact ⟨by simp [h1], fun k => by simp [h2]⟩

/-- Fine changes that show nothing on `P`. -/
def Blank {ι : Type*} (P : Finset ι) : Submodule F2 (Fine ι) where
  carrier := {v | ∀ i ∈ P, v.1 i = 0 ∧ v.2 i = 0}
  zero_mem' := fun _ _ => ⟨rfl, rfl⟩
  add_mem' := by
    intro a b ha hb i hi
    exact ⟨by simp [(ha i hi).1, (hb i hi).1], by simp [(ha i hi).2, (hb i hi).2]⟩
  smul_mem' := by
    intro c a ha i hi
    exact ⟨by simp [(ha i hi).1], by simp [(ha i hi).2]⟩

theorem mem_known_orthogonal (w : Fine (κ ⊕ η)) :
    w ∈ (pair (κ ⊕ η)).orthogonal (Known κ η) ↔ Start w := by
  constructor
  · intro h i
    have := h (0, Pi.single (Sum.inr i) 1) ⟨rfl, fun k => by simp⟩
    change pair _ _ w = 0 at this
    rwa [pair_single_p, neg_eq_zero] at this
  · rintro h v ⟨h1, h2⟩
    change pair _ v w = 0
    rw [pair_apply, Fintype.sum_sum_type]
    simp [h1, h2, h _]

theorem blank_orthogonal {ι : Type*} [Fintype ι] [DecidableEq ι] {P Q : Finset ι}
    (h : Disjoint P Q) : (pair ι).orthogonal (Blank P) ≤ Blank Q := by
  intro v hv i hi
  have hiP : i ∉ P := fun h' => Finset.disjoint_left.1 h h' hi
  constructor
  · have := hv (0, Pi.single i 1) fun j hj =>
      ⟨rfl, Pi.single_eq_of_ne (by rintro rfl; exact hiP hj) _⟩
    change pair _ _ v = 0 at this
    rwa [pair_single_p, neg_eq_zero] at this
  · have := hv (Pi.single i 1, 0) fun j hj =>
      ⟨Pi.single_eq_of_ne (by rintro rfl; exact hiP hj) _, rfl⟩
    change pair _ _ v = 0 at this
    rwa [pair_single_x] at this

/-- The end state of a run that starts at `z` with fine digits changed by `w`. -/
noncomputable def final (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (w : Fine (κ ⊕ η)) :
    State (κ ⊕ η) := run L (shift z w)

/-- Structure: for each region the starts that look alike at the end differ by the elements of a
fixed subspace, and the carrier parts of the two subspaces are large together. -/
theorem unseen_spaces (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P Q : Finset (κ ⊕ η))
    (hPQ : Disjoint P Q) : ∃ YP YQ : Submodule F2 (Fine (κ ⊕ η)),
      (∀ w w', Start w → ((Start w' ∧ SameOn P (final L z w') (final L z w)) ↔ w' - w ∈ YP)) ∧
      (∀ w w', Start w → ((Start w' ∧ SameOn Q (final L z w') (final L z w)) ↔ w' - w ∈ YQ)) ∧
      2 * Fintype.card κ ≤ finrank F2 (YP.map carrier) + finrank F2 (YQ.map carrier) := by
  obtain ⟨M, hM, hpair⟩ := run_fine L z
  have hmem : ∀ (R : Finset (κ ⊕ η)) (w w' : Fine (κ ⊕ η)), Start w →
      ((Start w' ∧ SameOn R (final L z w') (final L z w)) ↔
        w' - w ∈ (pair (κ ⊕ η)).orthogonal (Known κ η) ⊓ (Blank R).comap M) := by
    intro R w w' hw
    rw [Submodule.mem_inf, mem_known_orthogonal]
    refine and_congr (forall_congr' fun h => ?_) ?_
    · rw [Prod.fst_sub, Pi.sub_apply, hw h, sub_zero]
    · change SameOn R (run L (shift z w')) (run L (shift z w)) ↔ M (w' - w) ∈ Blank R
      rw [hM, hM, map_sub]
      refine forall_congr' fun i => forall_congr' fun _ => ?_
      simp only [shift, add_right_inj, dbl_inj.eq_iff, Prod.fst_sub, Prod.snd_sub, Pi.sub_apply,
        sub_eq_zero]
  refine ⟨_, _, hmem P, hmem Q, ?_⟩
  have h := unseen_balance (pair (κ ⊕ η)) pair_alt pair_nondeg (pair κ) pair_alt pair_nondeg
    carrier extend (fun _ => rfl)
    (fun u v => by
      rw [pair_apply, pair_apply, Fintype.sum_sum_type]
      simp [extend, carrier])
    (Known κ η) (fun k hk => Prod.ext (funext fun i => congrFun hk.1 _) (funext hk.2))
    (fun k hk k' hk' => by
      rw [pair_apply]; exact Finset.sum_eq_zero fun i _ => by simp [hk.1, hk'.1])
    M hpair (Blank P) (Blank Q) (blank_orthogonal hPQ)
  have hf : finrank F2 (Fine κ) = 2 * Fintype.card κ := by
    rw [Module.finrank_prod, Module.finrank_fintype_fun_eq_card, two_mul]
  rwa [hf] at h

/-- Carrier settings that remain possible for somebody who holds the region `P` at the end, and who
knows the law, the run, all coarse digits of the start and the fine `x` bit of every other cell;
`w` is the true start. -/
def Left (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P : Finset (κ ⊕ η)) (w : Fine (κ ⊕ η)) :
    Set (Fine κ) := {u | ∃ w', (Start w' ∧ SameOn P (final L z w') (final L z w)) ∧ carrier w' = u}

omit [Fintype η] in
theorem left_card (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P : Finset (κ ⊕ η))
    (Y : Submodule F2 (Fine (κ ⊕ η)))
    (hY : ∀ w w', Start w → ((Start w' ∧ SameOn P (final L z w') (final L z w)) ↔ w' - w ∈ Y))
    (w : Fine (κ ⊕ η)) (hw : Start w) :
    (Left L z P w).ncard = 2 ^ finrank F2 (Y.map carrier) := by
  have h1 : Left L z P w = (fun u => u + carrier w) '' (Y.map carrier : Set (Fine κ)) := by
    ext u
    constructor
    · rintro ⟨w', h, rfl⟩
      exact ⟨carrier (w' - w), ⟨_, (hY w w' hw).1 h, rfl⟩, by simp⟩
    · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
      exact ⟨y + w, (hY w _ hw).2 (by simpa using hy), by simp⟩
  rw [h1, Set.ncard_image_of_injective _ (add_left_injective _), ← Nat.card_coe_set_eq]
  change Nat.card (Y.map (carrier : Fine (κ ⊕ η) →ₗ[F2] Fine κ)) = _
  rw [Module.natCard_eq_pow_finrank (K := F2), Nat.card_zmod]

/-- **Main theorem (O1, Theorem 2, for the law itself).** After ANY run of the law, for ANY two
separate regions `P`, `Q` and every start: the numbers of carrier settings still possible for the
holder of `P` and for the holder of `Q` multiply to at least `4 ^ card κ`, the number of all carrier
settings. -/
theorem limit (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P Q : Finset (κ ⊕ η))
    (hPQ : Disjoint P Q) (w : Fine (κ ⊕ η)) (hw : Start w) :
    4 ^ Fintype.card κ ≤ (Left L z P w).ncard * (Left L z Q w).ncard := by
  obtain ⟨YP, YQ, h1, h2, h3⟩ := unseen_spaces L z P Q hPQ
  rw [left_card L z P YP h1 w hw, left_card L z Q YQ h2 w hw, ← pow_add,
    show 4 = 2 ^ 2 from rfl, ← pow_mul]
  exact Nat.pow_le_pow_right (by norm_num) h3

/-- **The remaining settings are equally likely** (all allowed starts being equally likely): each
setting still possible comes from the same number of starts. -/
theorem flat (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P : Finset (κ ⊕ η))
    (w : Fine (κ ⊕ η)) (hw : Start w) (u u' : Fine κ) (hu : u ∈ Left L z P w)
    (hu' : u' ∈ Left L z P w) :
    {w' | (Start w' ∧ SameOn P (final L z w') (final L z w)) ∧ carrier w' = u}.ncard
      = {w' | (Start w' ∧ SameOn P (final L z w') (final L z w)) ∧ carrier w' = u'}.ncard := by
  obtain ⟨Y, _, hY, -, -⟩ := unseen_spaces L z P ∅ (Finset.disjoint_empty_right P)
  obtain ⟨a, ha, rfl⟩ := hu
  obtain ⟨b, hb, rfl⟩ := hu'
  have hba : b - a ∈ Y := by
    have := Y.sub_mem ((hY w b hw).1 hb) ((hY w a hw).1 ha)
    simpa using this
  rw [← Set.ncard_image_of_injective _ (add_left_injective (b - a))]
  congr 1
  ext v
  constructor
  · rintro ⟨v, ⟨hv, hc⟩, rfl⟩
    refine ⟨(hY w _ hw).2 ?_, by simp [hc]⟩
    have := Y.add_mem ((hY w v hw).1 hv) hba
    simpa [add_sub_right_comm] using this
  · rintro ⟨hv, hc⟩
    refine ⟨v - (b - a), ⟨(hY w _ hw).2 ?_, by simp [hc]⟩, by simp⟩
    have := Y.sub_mem ((hY w v hw).1 hv) hba
    rwa [sub_right_comm] at this

/-- **What is held in two places.** `GP` is a guess of all `2 * card κ` carrier bits made from region
`P` alone, `GQ` one made from `Q` alone, and they always agree (e.g. both are read off a transcript
that was copied into both regions). Then the guess is right for at most a fraction `2 ^ (- card κ)` of
the allowed starts. -/
theorem copied_guess (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P Q : Finset (κ ⊕ η))
    (hPQ : Disjoint P Q) (GP GQ : State (κ ⊕ η) → Fine κ)
    (hP : ∀ a b, SameOn P a b → GP a = GP b) (hQ : ∀ a b, SameOn Q a b → GQ a = GQ b)
    (hG : ∀ w, Start w → GP (final L z w) = GQ (final L z w)) :
    2 ^ Fintype.card κ * {w | Start w ∧ GP (final L z w) = carrier w}.ncard
      ≤ {w : Fine (κ ⊕ η) | Start w}.ncard := by
  obtain ⟨YP, YQ, h1, h2, h3⟩ := unseen_spaces L z P Q hPQ
  have main : ∀ (R : Finset (κ ⊕ η)) (Y : Submodule F2 (Fine (κ ⊕ η)))
      (_ : ∀ w w', Start w → ((Start w' ∧ SameOn R (final L z w') (final L z w)) ↔ w' - w ∈ Y))
      (_ : ∀ w w', Start w → Start w' → SameOn R (final L z w') (final L z w) →
        GP (final L z w') = GP (final L z w))
      (_ : Fintype.card κ ≤ finrank F2 (Y.map (carrier (κ := κ) (η := η)))),
      2 ^ Fintype.card κ * {w | Start w ∧ GP (final L z w) = carrier w}.ncard
        ≤ {w : Fine (κ ⊕ η) | Start w}.ncard := by
    intro R Y hY hGR hdim
    refine le_trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) hdim)) ?_
    have hc : Nat.card (Y.map (carrier (κ := κ) (η := η)))
        = 2 ^ finrank F2 (Y.map (carrier (κ := κ) (η := η))) := by
      rw [Module.natCard_eq_pow_finrank (K := F2), Nat.card_zmod]
    rw [← hc, ← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq, ← Nat.card_prod]
    have hlift : ∀ u : Y.map (carrier (κ := κ) (η := η)), ∃ y ∈ Y, carrier y = u.1 := fun u => u.2
    choose lift hl1 hl2 using hlift
    have hmove : ∀ (u) (w : {w | Start w ∧ GP (final L z w) = carrier w}),
        Start (w.1 + lift u) ∧ SameOn R (final L z (w.1 + lift u)) (final L z w.1) := fun u w =>
      (hY w.1 _ w.2.1).2 (by simpa using hl1 u)
    refine Nat.card_le_card_of_injective
      (fun q => (⟨q.2.1 + lift q.1, (hmove q.1 q.2).1⟩ : {w : Fine (κ ⊕ η) | Start w})) ?_
    rintro ⟨u, w⟩ ⟨u', w'⟩ h
    have h' : w.1 + lift u = w'.1 + lift u' := congrArg Subtype.val h
    have e1 := hGR _ _ w.2.1 (hmove u w).1 (hmove u w).2
    have e2 := hGR _ _ w'.2.1 (hmove u' w').1 (hmove u' w').2
    rw [w.2.2] at e1; rw [w'.2.2, ← h', e1] at e2
    have e3 := congrArg carrier h'
    rw [map_add, map_add, e2, hl2, hl2] at e3
    have hu : u = u' := Subtype.ext (add_left_cancel e3)
    subst hu
    exact Prod.ext rfl (Subtype.ext (add_right_cancel h'))
  rcases (by omega : Fintype.card κ ≤ finrank F2 (YP.map carrier) ∨
      Fintype.card κ ≤ finrank F2 (YQ.map carrier)) with h | h
  · exact main P YP h1 (fun w w' _ _ hs => hP _ _ hs) h
  · exact main Q YQ h2
      (fun w w' hw hw' hs => by rw [hG w hw, hG w' hw']; exact hQ _ _ hs) h

end Limit

/-! ## 5. The same limit in bits (Shannon information, uniform start) -/
section Info
variable {Ω A B K : Type*} [DecidableEq A] [DecidableEq B] [DecidableEq K]

/-- Mutual information, in bits, of `f` and `g` when `ω` is drawn evenly from the finite set `s`:
mean of `log₂ ( P(f,g) / (P(f) P(g)) )`, with `P` written as (count) / (size of `s`). -/
noncomputable def info (s : Finset Ω) (f : Ω → A) (g : Ω → B) : ℝ :=
  (∑ ω ∈ s, Real.logb 2 (((s.card : ℝ) * (s.filter fun v => f v = f ω ∧ g v = g ω).card)
    / ((s.filter fun v => f v = f ω).card * (s.filter fun v => g v = g ω).card))) / s.card

theorem info_congr (s : Finset Ω) (f : Ω → A) (g g' : Ω → B) (h : ∀ ω ∈ s, g ω = g' ω) :
    info s f g = info s f g' := by
  unfold info
  congr 1
  refine Finset.sum_congr rfl fun ω hω => ?_
  have e1 : (s.filter fun v => f v = f ω ∧ g v = g ω) = s.filter fun v => f v = f ω ∧ g' v = g' ω :=
    Finset.filter_congr fun v hv => by rw [h v hv, h ω hω]
  have e2 : (s.filter fun v => g v = g ω) = s.filter fun v => g' v = g' ω :=
    Finset.filter_congr fun v hv => by rw [h v hv, h ω hω]
  rw [e1, e2]

/-- Processing a reading does not raise the information. -/
theorem info_processing (s : Finset Ω) (f : Ω → A) (g : Ω → B) (h : B → K) :
    info s f (fun ω => h (g ω)) ≤ info s f g := by
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp [info]
  have hS : (0 : ℝ) < s.card := by exact_mod_cast hs.card_pos
  unfold info
  refine div_le_div_of_nonneg_right ?_ hS.le
  -- counts
  let a : A → K → ℝ := fun u k => (s.filter fun v => f v = u ∧ h (g v) = k).card
  let b : K → ℝ := fun k => (s.filter fun v => h (g v) = k).card
  let c : A → B → ℝ := fun u y => (s.filter fun v => f v = u ∧ g v = y).card
  let e : B → ℝ := fun y => (s.filter fun v => g v = y).card
  let φ : A → ℝ := fun u => (s.filter fun v => f v = u).card
  have pos : ∀ ω ∈ s, 0 < a (f ω) (h (g ω)) ∧ 0 < b (h (g ω)) ∧ 0 < c (f ω) (g ω) ∧ 0 < e (g ω)
      ∧ 0 < φ (f ω) := by
    intro ω hω
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
      exact Nat.cast_pos.2 (Finset.card_pos.2 ⟨ω, Finset.mem_filter.2 ⟨hω, by simp⟩⟩)
  have hln : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hterm : ∀ ω ∈ s, Real.logb 2 ((s.card : ℝ) * a (f ω) (h (g ω)) / (φ (f ω) * b (h (g ω))))
      + (1 - e (g ω) * a (f ω) (h (g ω)) / (c (f ω) (g ω) * b (h (g ω)))) / Real.log 2
      ≤ Real.logb 2 ((s.card : ℝ) * c (f ω) (g ω) / (φ (f ω) * e (g ω))) := by
    intro ω hω
    obtain ⟨h1, h2, h3, h4, h5⟩ := pos ω hω
    unfold Real.logb
    rw [← add_div]
    refine div_le_div_of_nonneg_right ?_ hln.le
    have h6 : 0 < e (g ω) * a (f ω) (h (g ω)) / (c (f ω) (g ω) * b (h (g ω))) := by positivity
    have h7 := Real.log_le_sub_one_of_pos h6
    have h8 : Real.log ((s.card : ℝ) * a (f ω) (h (g ω)) / (φ (f ω) * b (h (g ω))))
        = Real.log ((s.card : ℝ) * c (f ω) (g ω) / (φ (f ω) * e (g ω)))
          + Real.log (e (g ω) * a (f ω) (h (g ω)) / (c (f ω) (g ω) * b (h (g ω)))) := by
      rw [← Real.log_mul (by positivity) h6.ne']
      congr 1; field_simp
    linarith
  have hcount : ∑ ω ∈ s, e (g ω) * a (f ω) (h (g ω)) / (c (f ω) (g ω) * b (h (g ω))) ≤ s.card := by
    have h1 : ∑ ω ∈ s, e (g ω) * a (f ω) (h (g ω)) / (c (f ω) (g ω) * b (h (g ω)))
        = ∑ q ∈ s.image (fun ω => (f ω, g ω)), e q.2 * a q.1 (h q.2) / b (h q.2) := by
      rw [Finset.sum_comp (fun q : A × B => e q.2 * a q.1 (h q.2) / (c q.1 q.2 * b (h q.2)))
        (fun ω => (f ω, g ω))]
      refine Finset.sum_congr rfl fun q hq => ?_
      obtain ⟨ω, hω, rfl⟩ := Finset.mem_image.1 hq
      obtain ⟨h1, h2, h3, h4, h5⟩ := pos ω hω
      have : ((s.filter fun v => (f v, g v) = (f ω, g ω)).card : ℝ) = c (f ω) (g ω) := by
        simp only [c, Prod.mk.injEq]
      rw [nsmul_eq_mul, this]; field_simp
    have h2 : s.image (fun ω => (f ω, g ω)) ⊆ s.image f ×ˢ s.image g := by
      intro q hq
      obtain ⟨ω, hω, rfl⟩ := Finset.mem_image.1 hq
      exact Finset.mem_product.2 ⟨Finset.mem_image_of_mem _ hω, Finset.mem_image_of_mem _ hω⟩
    have h3 : ∀ y ∈ s.image g, ∑ u ∈ s.image f, e y * a u (h y) / b (h y) = e y := by
      intro y hy
      obtain ⟨ω, hω, rfl⟩ := Finset.mem_image.1 hy
      have hb := (pos ω hω).2.1
      have : ∑ u ∈ s.image f, a u (h (g ω)) = b (h (g ω)) := by
        simp only [a, b]
        rw [← Nat.cast_sum, Finset.card_eq_sum_card_fiberwise (f := f) (t := s.image f)
          (s := s.filter fun v => h (g v) = h (g ω))
          (fun v hv => Finset.mem_image_of_mem _ (Finset.mem_filter.1 hv).1)]
        refine congrArg _ (Finset.sum_congr rfl fun u _ => ?_)
        rw [Finset.filter_filter]
        exact congrArg _ (Finset.filter_congr fun v _ => and_comm)
      rw [← Finset.sum_div, ← Finset.mul_sum, this]; field_simp
    have h4 : ∑ y ∈ s.image g, e y = s.card := by
      simp only [e]
      rw [← Nat.cast_sum, ← Finset.card_eq_sum_card_image]
    rw [h1, ← h4, ← Finset.sum_congr rfl h3, ← Finset.sum_product_right']
    exact Finset.sum_le_sum_of_subset_of_nonneg h2 fun q _ _ => by positivity
  have hsum := Finset.sum_le_sum hterm
  rw [Finset.sum_add_distrib, ← Finset.sum_div, Finset.sum_sub_distrib, Finset.sum_const,
    nsmul_eq_mul, mul_one] at hsum
  have : 0 ≤ ((s.card : ℝ) - ∑ ω ∈ s, e (g ω) * a (f ω) (h (g ω))
      / (c (f ω) (g ω) * b (h (g ω)))) / Real.log 2 := div_nonneg (by linarith) hln.le
  change ∑ ω ∈ s, Real.logb 2 ((s.card : ℝ) * a (f ω) (h (g ω)) / (φ (f ω) * b (h (g ω))))
    ≤ ∑ ω ∈ s, Real.logb 2 ((s.card : ℝ) * c (f ω) (g ω) / (φ (f ω) * e (g ω)))
  linarith

variable {κ η : Type*} [Fintype κ] [DecidableEq κ] [Fintype η] [DecidableEq η]

/-- All allowed starts. -/
def Starts (κ η : Type*) [Fintype κ] [DecidableEq κ] [Fintype η] [DecidableEq η] :
    Finset (Fine (κ ⊕ η)) := Finset.univ.filter Start

/-- What the holder of `P` reads: the cells of `P`, zeros elsewhere. -/
def readOn {ι : Type*} [DecidableEq ι] (P : Finset ι) (z : State ι) : State ι :=
  (fun i => if i ∈ P then z.1 i else 0, fun i => if i ∈ P then z.2 i else 0)

theorem readOn_eq {ι : Type*} [DecidableEq ι] (P : Finset ι) (z z' : State ι) :
    readOn P z = readOn P z' ↔ SameOn P z z' := by
  constructor
  · intro h i hi
    have h1 := congrFun (congrArg Prod.fst h) i
    have h2 := congrFun (congrArg Prod.snd h) i
    simpa [readOn, hi] using And.intro h1 h2
  · intro h
    refine Prod.ext (funext fun i => ?_) (funext fun i => ?_) <;>
      by_cases hi : i ∈ P
    · simp [readOn, hi, (h i hi).1]
    · simp [readOn, hi]
    · simp [readOn, hi, (h i hi).2]
    · simp [readOn, hi]

/-- starts that read like `w` at `P` = (carrier settings left) * (those with `w`'s carrier setting) -/
theorem count_split (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P : Finset (κ ⊕ η))
    (w : Fine (κ ⊕ η)) (hw : Start w) :
    ((Starts κ η).filter fun v => readOn P (final L z v) = readOn P (final L z w)).card
      = (Left L z P w).ncard * ((Starts κ η).filter fun v => carrier v = carrier w ∧
          readOn P (final L z v) = readOn P (final L z w)).card := by
  classical
  set T := (Starts κ η).filter fun v => readOn P (final L z v) = readOn P (final L z w) with hT
  have hmem : ∀ v, v ∈ T ↔ Start v ∧ SameOn P (final L z v) (final L z w) := fun v => by
    simp [hT, Starts, readOn_eq]
  have hLeft : Left L z P w = ↑(T.image (carrier (κ := κ) (η := η))) := by
    ext u; simp [Left, hmem]
  have hfib : ∀ u, {w' | (Start w' ∧ SameOn P (final L z w') (final L z w)) ∧ carrier w' = u}.ncard
      = (T.filter fun v => carrier v = u).card := fun u => by
    rw [← Set.ncard_coe_finset]; congr 1; ext v; simp [hmem]
  have hwT : w ∈ T := (hmem w).2 ⟨hw, fun _ _ => ⟨rfl, rfl⟩⟩
  rw [Finset.card_eq_sum_card_image (carrier (κ := κ) (η := η)) T, hLeft, Set.ncard_coe_finset,
    ← smul_eq_mul, ← Finset.sum_const]
  refine Finset.sum_congr rfl fun u hu => ?_
  have h1 := flat L z P w hw u (carrier w) (by rw [hLeft]; exact hu)
    (by rw [hLeft]; exact Finset.mem_image_of_mem _ hwT)
  rw [hfib, hfib] at h1
  rw [h1, hT, Finset.filter_filter]
  exact congrArg _ (Finset.filter_congr fun v _ => and_comm)

theorem info_term (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P : Finset (κ ⊕ η))
    (w : Fine (κ ⊕ η)) (hw : w ∈ Starts κ η) :
    Real.logb 2 ((((Starts κ η).card : ℝ) * ((Starts κ η).filter fun v => carrier v = carrier w ∧
        readOn P (final L z v) = readOn P (final L z w)).card)
      / (((Starts κ η).filter fun v => carrier v = carrier w).card *
        ((Starts κ η).filter fun v => readOn P (final L z v) = readOn P (final L z w)).card))
      = 2 * Fintype.card κ - Real.logb 2 (Left L z P w).ncard := by
  have hws : Start w := (Finset.mem_filter.1 hw).2
  have h1 := count_split L z P w hws
  have h2 := count_split L z ∅ w hws
  have hr : ∀ v, readOn ∅ (final L z v) = readOn ∅ (final L z w) := fun v => by simp [readOn]
  have hall : Left L z ∅ w = Set.univ := by
    refine Set.eq_univ_of_forall fun u => ⟨extend u, ⟨fun h => rfl, by simp [SameOn]⟩, rfl⟩
  have hn : (Set.univ : Set (Fine κ)).ncard = 4 ^ Fintype.card κ := by
    rw [Set.ncard_univ, Nat.card_eq_fintype_card]
    simp [Fintype.card_prod, ← mul_pow, ZMod.card]
  simp only [hr, and_true, Finset.filter_true] at h2
  rw [hall, hn] at h2
  have hJ : 0 < ((Starts κ η).filter fun v => carrier v = carrier w ∧
      readOn P (final L z v) = readOn P (final L z w)).card :=
    Finset.card_pos.2 ⟨w, Finset.mem_filter.2 ⟨hw, rfl, rfl⟩⟩
  have hu : 0 < ((Starts κ η).filter fun v => carrier v = carrier w).card :=
    Finset.card_pos.2 ⟨w, Finset.mem_filter.2 ⟨hw, rfl⟩⟩
  have hl : 0 < (Left L z P w).ncard := by
    rcases Nat.eq_zero_or_pos (Left L z P w).ncard with h | h
    · rw [h, zero_mul] at h1
      exact absurd (Finset.card_eq_zero.1 h1)
        (Finset.Nonempty.ne_empty ⟨w, Finset.mem_filter.2 ⟨hw, rfl⟩⟩)
    · exact h
  rw [h1, h2]
  push_cast
  have hJ' : (0 : ℝ) < ((Starts κ η).filter fun v => carrier v = carrier w ∧
      readOn P (final L z v) = readOn P (final L z w)).card := by exact_mod_cast hJ
  have hu' : (0 : ℝ) < ((Starts κ η).filter fun v => carrier v = carrier w).card := by
    exact_mod_cast hu
  have hl' : (0 : ℝ) < (Left L z P w).ncard := by exact_mod_cast hl
  generalize (((Starts κ η).filter fun v => carrier v = carrier w ∧
      readOn P (final L z v) = readOn P (final L z w)).card : ℝ) = J at *
  generalize (((Starts κ η).filter fun v => carrier v = carrier w).card : ℝ) = n at *
  generalize ((Left L z P w).ncard : ℝ) = l at *
  rw [show (4 : ℝ) ^ Fintype.card κ * n * J / (n * (l * J)) = 4 ^ Fintype.card κ / l by field_simp,
    Real.logb_div (by positivity) hl'.ne', show (4 : ℝ) = 2 ^ 2 by norm_num, ← pow_mul,
    Real.logb_pow, Real.logb_self_eq_one (by norm_num)]
  push_cast; ring

/-- **Main theorem in bits.** All allowed starts equally likely. After any run, for any two separate
regions: (bits about the carriers in `P`) + (bits about the carriers in `Q`) `≤ 2 * card κ`. -/
theorem limit_bits (L : List (Step (κ ⊕ η))) (z : State (κ ⊕ η)) (P Q : Finset (κ ⊕ η))
    (hPQ : Disjoint P Q) :
    info (Starts κ η) carrier (fun w => readOn P (final L z w))
      + info (Starts κ η) carrier (fun w => readOn Q (final L z w)) ≤ 2 * Fintype.card κ := by
  have hS : (0 : ℝ) < (Starts κ η).card := by
    exact_mod_cast Finset.card_pos.2 ⟨0, Finset.mem_filter.2 ⟨Finset.mem_univ _, fun _ => rfl⟩⟩
  unfold info
  rw [← add_div, div_le_iff₀ hS, ← Finset.sum_add_distrib, mul_comm, ← nsmul_eq_mul]
  refine Finset.sum_le_card_nsmul _ _ _ fun w hw => ?_
  rw [info_term L z P w hw, info_term L z Q w hw]
  have h := limit L z P Q hPQ w (Finset.mem_filter.1 hw).2
  have h0 : 0 < (Left L z P w).ncard * (Left L z Q w).ncard :=
    lt_of_lt_of_le (by positivity) h
  have hp := Nat.pos_of_mul_pos_right h0
  have hq := Nat.pos_of_mul_pos_left h0
  have h3 : (2 : ℝ) * Fintype.card κ
      ≤ Real.logb 2 (Left L z P w).ncard + Real.logb 2 (Left L z Q w).ncard := by
    rw [← Real.logb_mul (by positivity) (by positivity)]
    rw [Real.le_logb_iff_rpow_le (by norm_num) (by positivity)]
    rw [Real.rpow_mul (by norm_num)]
    norm_num
    exact_mod_cast h
  linarith

/-- **A transcript held in two places** (`N` can be read off region `P` and also off region `Q`)
carries at most `card κ` of the `2 * card κ` fine bits of the carriers. -/
theorem copied_transcript_bits {T : Type*} [DecidableEq T] (L : List (Step (κ ⊕ η)))
    (z : State (κ ⊕ η)) (P Q : Finset (κ ⊕ η)) (hPQ : Disjoint P Q) (N : Fine (κ ⊕ η) → T)
    (fP fQ : State (κ ⊕ η) → T) (hP : ∀ w, Start w → N w = fP (readOn P (final L z w)))
    (hQ : ∀ w, Start w → N w = fQ (readOn Q (final L z w))) :
    info (Starts κ η) carrier N ≤ Fintype.card κ := by
  have h1 := info_processing (Starts κ η) (carrier (κ := κ) (η := η))
    (fun w => readOn P (final L z w)) fP
  have h2 := info_processing (Starts κ η) (carrier (κ := κ) (η := η))
    (fun w => readOn Q (final L z w)) fQ
  rw [← info_congr (Starts κ η) carrier N _ fun w hw => hP w (Finset.mem_filter.1 hw).2] at h1
  rw [← info_congr (Starts κ η) carrier N _ fun w hw => hQ w (Finset.mem_filter.1 hw).2] at h2
  linarith [limit_bits L z P Q hPQ]

end Info

/-! ## 6. Examples and controls: one carrier `c`, one supply cell `h` -/
section Examples
open MvPolynomial
abbrev Two := Unit ⊕ Unit
abbrev c : Two := Sum.inl ()
abbrev h : Two := Sum.inr ()

/-- `x_h += x_c`, kick `p_c -= p_h`. -/
noncomputable def copyX : Step Two := .contact h (X c) (by
  have : Nontrivial Z4 := ⟨0, 1, by decide⟩
  rw [vars_X]; decide)

/-- The bound is reached: after one contact both separate regions `{h}` and `{c}` fix the
fine `x` bit of the carrier. -/
theorem copy_reached (z : State Two) (w w' : Fine Two) (hw : Start w) (hw' : Start w') :
    (SameOn {h} (final [copyX] z w) (final [copyX] z w') → w.1 c = w'.1 c) ∧
    (SameOn {c} (final [copyX] z w) (final [copyX] z w') → w.1 c = w'.1 c) := by
  have h1 := hw (); have h2 := hw' ()
  constructor <;> intro hs
  · have := (hs h (by simp)).1
    simp [final, run, copyX, Step.act, shift, h1, h2] at this
    exact dbl_inj this
  · have := (hs c (by simp)).1
    simp [final, run, copyX, Step.act, shift] at this
    exact dbl_inj this

/-- The other fine bit alone can be had just as well: turn the carrier first. -/
theorem other_bit (z : State Two) (w w' : Fine Two) (hw : Start w) (hw' : Start w') :
    SameOn {h} (final [.turn c, copyX] z w) (final [.turn c, copyX] z w') → w.2 c = w'.2 c := by
  have h1 := hw (); have h2 := hw' ()
  intro hs
  have := (hs h (by simp)).1
  simp [final, run, copyX, Step.act, shift, h1, h2] at this
  exact dbl_inj this

/-- **Control: with a fully known supply cell the limit fails.** If the fine `p` bit of `h` is fixed
too, then after the same contact `{h}` still fixes `x_c` and `{c}` fixes BOTH fine bits: 1 + 2 > 2. -/
theorem control_known_supply (z : State Two) (w w' : Fine Two) (hw : Start w) (hw' : Start w')
    (hp : w.2 h = w'.2 h) :
    (SameOn {h} (final [copyX] z w) (final [copyX] z w') → w.1 c = w'.1 c) ∧
    (SameOn {c} (final [copyX] z w) (final [copyX] z w') → carrier w = carrier w') := by
  refine ⟨(copy_reached z w w' hw hw').1, fun hs => ?_⟩
  have h1 := (copy_reached z w w' hw hw').2 hs
  have := (hs c (by simp)).2
  simp [final, run, copyX, Step.act, shift, hp] at this
  exact Prod.ext (funext fun _ => h1) (funext fun _ => dbl_inj this)

end Examples
end Chain
#print axioms Chain.Step.act_injective
#print axioms Chain.limit
#print axioms Chain.flat
#print axioms Chain.copied_guess
#print axioms Chain.limit_bits
#print axioms Chain.copied_transcript_bits
#print axioms Chain.copy_reached
#print axioms Chain.control_known_supply
