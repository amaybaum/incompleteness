import QMR.States

/-! Coordinator, own attempt: a mutual recording contact has a blank start. -/

namespace QMR
namespace World
open Module
variable {W : World}

/-- exchange of the two cells of a pair -/
structure Swap (W : World) where
  s : W.P ≃ₗ[ℝ] W.P
  mem : ∀ x, s x ∈ W.Ω _ ↔ x ∈ W.Ω _
  left : ∀ x, margL (s x) = margR x
  right : ∀ x, margR (s x) = margL x

/-- one-cell symmetries acting on both cells of a pair -/
structure Loc (W : World) where
  A : W.V ≃ₗ[ℝ] W.V
  A_mem : ∀ x, A x ∈ W.K ↔ x ∈ W.K
  h : W.P ≃ₗ[ℝ] W.P
  mem : ∀ x, h x ∈ W.Ω _ ↔ x ∈ W.Ω _
  left : ∀ x, margL (h x) = A (margL x)

/-- the contact looks the same from both sides, up to what each cell does by itself -/
def Mutual (S : W.Swap) (g : W.P ≃ₗ[ℝ] W.P) : Prop :=
  ∃ I O : W.Loc, ∀ x, S.s (g x) = O.h (g (I.h (S.s x)))

/-- the contact leaves one question of the recorder unchanged -/
def KeepsRight (X : W.Exact) (g : W.P ≃ₗ[ℝ] W.P) : Prop :=
  ∃ w z, W.Sharp w ∧ W.Sharp z ∧ ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val (X.e z) (margR (g x)) = W.val (X.e w) (margR x)

/-- **blank start from a question kept on the recorder's side** -/
theorem blank_of_keepsRight (X : W.Exact) (g : W.P ≃ₗ[ℝ] W.P) (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    (h : KeepsRight X g) : ∃ w z, W.Sharp w ∧ W.Sharp z ∧ ∀ x ∈ W.K, margR (g (W.prod x w)) = z := by
  obtain ⟨w, z, hw, hz, k⟩ := h
  refine ⟨w, z, hw, hz, fun x hx => ?_⟩
  have hp := W.prod_mem hx hw.1
  refine X.yes_only hz _ (W.condL_one_mem ((hg _).2 hp)) ?_
  have := k _ hp
  rw [margR_prod hx] at this
  exact this.trans (X.yes hw)

/-- **blank start from a mutual contact**; only principle 1 and `keeps` are used -/
theorem blank_of_mutual (X : W.Exact) (S : W.Swap) (g : W.P ≃ₗ[ℝ] W.P) (hg : ∀ x, g x ∈ W.Ω _ ↔ x ∈ W.Ω _)
    {a : W.V} (ha : W.Sharp a)
    (keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x))
    (h : Mutual S g) : ∃ w z, W.Sharp w ∧ W.Sharp z ∧ ∀ x ∈ W.K, margR (g (W.prod x w)) = z := by
  obtain ⟨I, O, h⟩ := h
  have hw : W.Sharp (I.A.symm a) := Exact.sym_sharp (X := X) I.A.symm (fun x => by rw [← I.A_mem]; simp) ha
  refine ⟨I.A.symm a, O.A a, hw, Exact.sym_sharp (X := X) O.A O.A_mem ha, fun x hx => ?_⟩
  have hp := W.prod_mem hx hw.1
  have hy : I.h (S.s (W.prod x (I.A.symm a))) ∈ W.Ω _ := (I.mem _).2 ((S.mem _).2 hp)
  have e1 : margL (I.h (S.s (W.prod x (I.A.symm a)))) = a := by
    rw [I.left, S.left, margR_prod hx]; simp
  have e2 : margL (g (I.h (S.s (W.prod x (I.A.symm a))))) = a := by
    refine X.yes_only ha _ (W.condR_one_mem ((hg _).2 hy)) ?_
    rw [keeps _ hy, e1, X.yes ha]
  rw [← S.left, h, O.left, e2]

/-- requirements a, b, c, e, f: a record that can be undone, without a blank start -/
structure Bare (X : W.Exact) (a : W.V) extends W.Contact where
  keeps : ∀ x ∈ W.Ω (W.comp W.cell W.cell), W.val (X.e a) (margL (g x)) = W.val (X.e a) (margL x)
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (margR (g (W.prod a r))) = 1
  rec_no : W.val f (margR (g (W.prod ((2 : ℝ) • X.c - a) r))) = 0

theorem Bare.full {X : W.Exact} {a : W.V} (ha : W.Sharp a) (G : W.Bare X a)
    (h : KeepsRight X G.g ∨ ∃ S : W.Swap, Mutual S G.g) : ∃ R : Record X a, R.toContact = G.toContact := by
  have : ∃ w z, W.Sharp w ∧ W.Sharp z ∧ ∀ x ∈ W.K, margR (G.g (W.prod x w)) = z := by
    rcases h with h | ⟨S, h⟩
    · exact blank_of_keepsRight X G.g G.g_mem h
    · exact blank_of_mutual X S G.g G.g_mem ha G.keeps h
  obtain ⟨w, z, hw, -, k⟩ := this
  exact ⟨{ G with w := w, w_sharp := hw, none := (k a ha.1).trans (k _ (X.opp_sharp ha).1).symm }, rfl⟩
end World
end QMR
#print axioms QMR.World.blank_of_mutual
#print axioms QMR.World.Bare.full
