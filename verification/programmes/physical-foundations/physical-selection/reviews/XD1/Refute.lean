import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Algebra.Module.Prod
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

open Finset

/-! 1. A bath that is not given back. (x,p): first and second digits of all carriers in a contact,
`T` any one-to-one reaction (AND included), `e` digits of the bath, evenly spread and unread. -/

/-- the contact with its bath is one-to-one -/
def withBath {X P : Type*} [AddCommGroup P] (T : Equiv.Perm (X × P)) : Equiv.Perm ((X × P) × P) where
  toFun s := (((T s.1).1, (T s.1).2 + s.2), s.2)
  invFun s := (T.symm (s.1.1, s.1.2 - s.2), s.2)
  left_inv s := by simp
  right_inv s := by simp

/-- Whatever was known (`S`) before, afterwards every value q of the second digits is equally frequent,
together with every value y of the first digits. Nobody without the bath knows both. -/
theorem bath_hides {X P : Type*} [Fintype P] [AddCommGroup P] [DecidableEq X] [DecidableEq P]
    (T : Equiv.Perm (X × P)) (S : Finset (X × P)) (y : X) (q : P) :
    #{s ∈ S ×ˢ (univ : Finset P) | (withBath T s).1 = (y, q)} = #{w ∈ S | (T w).1 = y} := by
  refine card_bij' (fun s _ => s.1) (fun w _ => (w, q - (T w).2)) ?_ ?_ ?_ ?_
  · intro s h
    simp only [withBath, Equiv.coe_fn_mk, mem_filter, mem_product, mem_univ, and_true, Prod.mk.injEq] at h ⊢
    exact ⟨h.1, h.2.1⟩
  · intro w h
    simp only [withBath, Equiv.coe_fn_mk, mem_filter, mem_product, mem_univ, and_true, Prod.mk.injEq] at h ⊢
    exact ⟨h.1, h.2, add_sub_cancel _ _⟩
  · intro s h
    simp only [withBath, Equiv.coe_fn_mk, mem_filter, mem_product, mem_univ, and_true, Prod.mk.injEq] at h
    refine Prod.ext rfl ?_
    simp only [← h.2.2]; exact add_sub_cancel_left _ _
  · intro w _; rfl

/-! 2. The premises of `circle`, copied from the first report. -/

abbrev V := ℝ × ℝ × ℝ
def turnOver (s : V) : V := (s.1, -s.2.1, s.2.2)
def st (x z : ℝ) : V := (1, x, z)

structure Copy (K : Set (ℝ × ℝ)) where
  E : V →ₗ[ℝ] V →ₗ[ℝ] ℝ
  k : ℝ
  plainL : ∀ t ∈ K, ∀ i : ℝ, i = 1 ∨ i = -1 → E (st i 0) (st t.1 t.2) = 0
  plainR : ∀ t ∈ K, ∀ i : ℝ, i = 1 ∨ i = -1 → E (st t.1 t.2) (st i 0) = 0
  back : E (st 0 1) (st 0 1) + E (st 0 1) (turnOver (st 0 1)) = k
  branch : ∀ s ∈ K, ∀ t ∈ K, E (st s.1 s.2) (st t.1 t.2) ≤ (1 + s.1 * t.1) / 2

/-- Every set of carriers inside the circle passes, the toy set |x|+|z| ≤ 1 of definite digits included. -/
theorem inside_passes (K : Set (ℝ × ℝ)) (h : ∀ s ∈ K, s.1 ^ 2 + s.2 ^ 2 ≤ 1) : ∃ C : Copy K, C.k = 1 := by
  let E : V →ₗ[ℝ] V →ₗ[ℝ] ℝ := LinearMap.mk₂ ℝ (fun s t => s.2.2 * t.2.2 / 2)
    (by intros; simp only [Prod.snd_add]; ring) (by intros; simp only [Prod.smul_snd, smul_eq_mul]; ring)
    (by intros; simp only [Prod.snd_add]; ring) (by intros; simp only [Prod.smul_snd, smul_eq_mul]; ring)
  have e : ∀ s t, E s t = s.2.2 * t.2.2 / 2 := fun _ _ => rfl
  refine ⟨⟨E, 1, ?_, ?_, ?_, ?_⟩, rfl⟩
  · intro t _ i _; simp [e, st]
  · intro t _ i _; simp [e, st]
  · simp only [e, st, turnOver]; norm_num
  · intro s hs t ht
    have h1 := h s hs; have h2 := h t ht
    simp only [e, st]
    nlinarith [sq_nonneg (s.1 + t.1), sq_nonneg (s.2 - t.2)]

/-! 3. Steps that need not be the same each time: δ·d < 2 is possible. Four classes, δ = 1/3. -/

def p0 : Fin 4 → ℚ := ![2/3, 1/3, 0, 0]
def s1 : Equiv.Perm (Fin 4) := Equiv.swap 1 2
def s2 : Equiv.Perm (Fin 4) := Equiv.swap 0 2
def s3 : Equiv.Perm (Fin 4) := Equiv.swap 0 3
def loss (p : Fin 4 → ℚ) (s : Equiv.Perm (Fin 4)) : ℚ := ∑ i, max (p i - p (s i)) 0

theorem steps_vary : ∑ i, p0 i = 1 ∧ loss p0 s1 = 1/3 ∧ loss (p0 ∘ s1) s2 = 1/3 ∧
    loss (p0 ∘ s1 ∘ s2) s3 = 1/3 ∧ (∀ i, p0 i = 0 ∨ (p0 ∘ s1 ∘ s2 ∘ s3) i = 0) ∧
    (1/3 : ℚ) * Fintype.card (Fin 4) < 2 := by
  decide +kernel

#print axioms bath_hides
#print axioms inside_passes
#print axioms steps_vary
