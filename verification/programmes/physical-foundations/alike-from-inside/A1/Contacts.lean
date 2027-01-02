import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Data.Fintype.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finite.Prod
import Mathlib.Tactic
/-! A1.  Own contents, a one-to-one contact, likeness kept beside every content of the partner ⇒ the contact only turns and exchanges. -/
namespace Contacts
variable {X : Type*}
/-- one content i alone against k and l: then the partners of i and j agree -/
theorem step (V : Submodule ℝ (X → ℝ)) (one : (1 : X → ℝ) ∈ V) (sep : ∀ a b : X, (∀ f ∈ V, f a = f b) → a = b) (three : ∀ a b c : X, a ≠ b → a ≠ c → ∃ f ∈ V, f a = 1 ∧ f b = 0 ∧ f c = 0)
    (ci cj ck cl : ℝ) (nz : ci ≠ 0) (i j k l i' j' k' l' : X) (R : ∀ f ∈ V, ∀ g ∈ V, ci * (f i * g i') + cj * (f j * g j') + ck * (f k * g k') + cl * (f l * g l') = 0) (hk : i ≠ k) (hl : i ≠ l) : i' = j' := by
  obtain ⟨f, hf, f1, f2, f3⟩ := three _ _ _ hk hl
  have S : ∀ g ∈ V, ci * g i' + cj * f j * g j' = 0 := by
    intro g hg; have r := R f hf g hg; rw [f1, f2, f3] at r; linear_combination r
  have s1 : ci + cj * f j = 0 := by simpa using S 1 one
  refine sep _ _ fun g hg => ?_
  have t := S g hg
  have : ci * (g i' - g j') = 0 := by linear_combination t - g j' * s1
  exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left nz)
/-- Four contents tied by one relation with weights ≠ 0 at the first two go to places of the table of which the first two lie on one line (same first or same second entry).
`three`: no three contents on a line — any one of three can be singled out by an admitted function. -/
theorem four (V : Submodule ℝ (X → ℝ)) (one : (1 : X → ℝ) ∈ V) (sep : ∀ a b : X, (∀ f ∈ V, f a = f b) → a = b) (three : ∀ a b c : X, a ≠ b → a ≠ c → ∃ f ∈ V, f a = 1 ∧ f b = 0 ∧ f c = 0)
    (c0 c1 c2 c3 : ℝ) (n0 : c0 ≠ 0) (n1 : c1 ≠ 0) (u0 u1 u2 u3 w0 w1 w2 w3 : X)
    (R : ∀ f ∈ V, ∀ g ∈ V, c0 * (f u0 * g w0) + c1 * (f u1 * g w1) + c2 * (f u2 * g w2) + c3 * (f u3 * g w3) = 0)
    (d02 : u0 = u2 → w0 ≠ w2) (d03 : u0 = u3 → w0 ≠ w3) : u0 = u1 ∨ w0 = w1 := by
  by_contra c; push Not at c; obtain ⟨hu, hw⟩ := c
  have S := step V one sep three
  have both : u0 = u2 → u0 = u3 → False := fun h2 h3 =>
    hw (S c1 c0 c2 c3 n1 u1 u0 u2 u3 w1 w0 w2 w3 (fun f hf g hg => by linear_combination R f hf g hg) (fun e => hu (by rw [e, h2])) (fun e => hu (by rw [e, h3]))).symm
  by_cases h2 : u0 = u2
  · exact both h2 (by_contra fun h3 => d02 h2 (S c0 c2 c1 c3 n0 u0 u2 u1 u3 w0 w2 w1 w3 (fun f hf g hg => by linear_combination R f hf g hg) hu h3))
  · by_cases h3 : u0 = u3
    · exact d03 h3 (S c0 c3 c1 c2 n0 u0 u3 u1 u2 w0 w3 w1 w2 (fun f hf g hg => by linear_combination R f hf g hg) hu h2)
    · exact hw (S c0 c1 c2 c3 n0 u0 u1 u2 u3 w0 w1 w2 w3 R h2 h3)

/-- **No contact.**  Finitely many contents that can be told apart, no three on a line, any two of them in a relation of four (corners of a polygon with at least four corners, of an octahedron, of a cube …).
K one-to-one on pairs; read back through K, products of admitted functions are again tables of admitted functions (written as: all slices are admitted).
Then K turns each body by itself, or exchanges them and turns each: nothing is read, copied or linked. -/
theorem no_contact [Finite X] [Nontrivial X] (V : Submodule ℝ (X → ℝ)) (one : (1 : X → ℝ) ∈ V) (sep : ∀ a b : X, (∀ f ∈ V, f a = f b) → a = b)
    (three : ∀ a b c : X, a ≠ b → a ≠ c → ∃ f ∈ V, f a = 1 ∧ f b = 0 ∧ f c = 0)
    (circ : ∀ a b : X, a ≠ b → ∃ z : Fin 4 → X, ∃ c : Fin 4 → ℝ, Function.Injective z ∧ (∀ i, c i ≠ 0) ∧ z 0 = a ∧ z 1 = b ∧ ∀ f ∈ V, c 0 * f (z 0) + c 1 * f (z 1) + c 2 * f (z 2) + c 3 * f (z 3) = 0)
    (K : Equiv.Perm (X × X)) (k1 : ∀ f ∈ V, ∀ g ∈ V, ∀ y, (fun x => f (K (x, y)).1 * g (K (x, y)).2) ∈ V) (k2 : ∀ f ∈ V, ∀ g ∈ V, ∀ x, (fun y => f (K (x, y)).1 * g (K (x, y)).2) ∈ V) :
    ∃ φ ψ : X → X, (∀ x y, K (x, y) = (φ x, ψ y)) ∨ ∀ x y, K (x, y) = (ψ y, φ x) := by
  classical
  have line : ∀ F : X → X × X, Function.Injective F → (∀ f ∈ V, ∀ g ∈ V, (fun x => f (F x).1 * g (F x).2) ∈ V) → (∀ a b, (F a).1 = (F b).1) ∨ ∀ a b, (F a).2 = (F b).2 := by
    intro F inj kF
    have two : ∀ a b, (F a).1 = (F b).1 ∨ (F a).2 = (F b).2 := by
      intro a b; by_cases h : a = b
      · exact Or.inl (by rw [h])
      · obtain ⟨z, c, zi, nz, z0, z1, R⟩ := circ a b h
        have h := four V one sep three _ _ _ _ (nz 0) (nz 1) _ _ _ _ _ _ _ _ (fun f hf g hg => R _ (kF f hf g hg))
          (fun e1 e2 => absurd (zi (inj (Prod.ext e1 e2))) (by decide)) (fun e1 e2 => absurd (zi (inj (Prod.ext e1 e2))) (by decide))
        rwa [z0, z1] at h
    by_contra c; push Not at c; obtain ⟨⟨a, b, h1⟩, ⟨a', b', h2⟩⟩ := c
    have t1 := (two a b).resolve_left h1; have t2 := (two a' b').resolve_right h2
    rcases two a a' with e | e <;> rcases two a b' with e' | e'
    · rcases two b a' with q | q
      · exact h1 (e.trans q.symm)
      · rcases two b b' with q' | q'
        · exact h1 (e'.trans q'.symm)
        · exact h2 (q.symm.trans q')
    · rcases two b a' with q | q
      · exact h1 (e.trans q.symm)
      · exact h2 (q.symm.trans (t1.symm.trans e'))
    · rcases two b b' with q | q
      · exact h1 (e'.trans q.symm)
      · exact h2 (e.symm.trans (t1.trans q))
    · exact h2 (e.symm.trans e')
  have L1 := fun y => line (fun x => K (x, y)) (fun a b h => (Prod.mk.inj (K.injective h)).1) (fun f hf g hg => k1 f hf g hg y)
  have L2 := fun x => line (fun y => K (x, y)) (fun a b h => (Prod.mk.inj (K.injective h)).2) (fun f hf g hg => k2 f hf g hg x)
  obtain ⟨o, o', hoo⟩ := exists_pair_ne X
  -- a full horizontal and a full vertical line can't lie in the same line of the table
  have no1 : ∀ x y, (∀ a b, (K (a, y)).1 = (K (b, y)).1) → (∀ a b, (K (x, a)).1 = (K (x, b)).1) → False := by
    intro x y h1 h2
    have sur : Function.Surjective fun a => (K (a, y)).2 := Finite.surjective_of_injective fun a b h => (Prod.mk.inj (K.injective (Prod.ext (h1 a b) h))).1
    obtain ⟨y', hy⟩ := exists_ne y
    obtain ⟨a, ha⟩ := sur (K (x, y')).2
    exact hy (Prod.mk.inj (K.injective (Prod.ext ((h1 a x).trans (h2 y y')) ha))).2.symm
  have no2 : ∀ x y, (∀ a b, (K (a, y)).2 = (K (b, y)).2) → (∀ a b, (K (x, a)).2 = (K (x, b)).2) → False := by
    intro x y h1 h2
    have sur : Function.Surjective fun a => (K (a, y)).1 := Finite.surjective_of_injective fun a b h => (Prod.mk.inj (K.injective (Prod.ext h (h1 a b)))).1
    obtain ⟨y', hy⟩ := exists_ne y
    obtain ⟨a, ha⟩ := sur (K (x, y')).1
    exact hy (Prod.mk.inj (K.injective (Prod.ext ha ((h1 a x).trans (h2 y y'))))).2.symm
  refine ⟨?_, ?_, ?_⟩
  · exact fun x => if ∀ y a b, (K (a, y)).2 = (K (b, y)).2 then (K (x, o)).1 else (K (x, o)).2
  · exact fun y => if ∀ y a b, (K (a, y)).2 = (K (b, y)).2 then (K (o, y)).2 else (K (o, y)).1
  · by_cases h : ∀ y a b, (K (a, y)).2 = (K (b, y)).2
    · left; intro x y; simp only [if_pos h]
      have q : ∀ a b, (K (x, a)).1 = (K (x, b)).1 := (L2 x).resolve_right fun q => no2 x y (h y) q
      exact Prod.ext (q y o) (h y x o)
    · right; intro x y; simp only [if_neg h]
      push Not at h; obtain ⟨y0, a, b, hab⟩ := h
      have p0 := (L1 y0).resolve_right fun q => hab (q a b)
      have q : ∀ x, ∀ a b, (K (x, a)).2 = (K (x, b)).2 := fun x => (L2 x).resolve_left fun q => no1 x y0 p0 q
      have p := (L1 y).resolve_right fun r => no2 x y r (q x)
      exact Prod.ext (p x o) (q x y o)
/-- the square meets the assumptions on V -/
def square : Submodule ℝ (Bool × Bool → ℝ) where
  carrier := {f | f (true, true) + f (false, false) = f (true, false) + f (false, true)}
  add_mem' := by intro a b h k; simp only [Set.mem_ofPred_eq, Pi.add_apply] at *; linarith
  zero_mem' := by simp
  smul_mem' := by intro r a h; simp only [Set.mem_ofPred_eq, Pi.smul_apply, smul_eq_mul] at *; rw [← mul_add, h, mul_add]
theorem square_three (a b c : Bool × Bool) (h1 : a ≠ b) (h2 : a ≠ c) : ∃ f ∈ square, f a = 1 ∧ f b = 0 ∧ f c = 0 := by
  let s : Bool × Bool → ℝ := fun x => if x.1 = x.2 then 1 else -1
  by_cases hbc : b = c
  · subst hbc
    obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b
    by_cases q : a1 = b1
    · refine ⟨fun x => if x.2 = a2 then 1 else 0, ?_, by simp, ?_, ?_⟩
      · cases a2 <;> simp [square]
      all_goals have : b2 ≠ a2 := fun e => h1 (by rw [q, e])
      all_goals simp [this]
    · refine ⟨fun x => if x.1 = a1 then 1 else 0, ?_, by simp, ?_, ?_⟩
      · cases a1 <;> simp [square]
      all_goals simp [Ne.symm q]
  · refine ⟨fun x => if x = a then 1 else if x = b ∨ x = c then 0 else -(s a * s x), ?_, by simp, by simp [h1.symm], by simp [h2.symm]⟩
    obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b; obtain ⟨c1, c2⟩ := c
    revert h1 h2 hbc
    cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases c1 <;> cases c2 <;> simp [square, s]
def fourth (a b : Bool × Bool) : Bool × Bool := if a.1 ^^ b.1 then (if a.2 ^^ b.2 then (true, false) else (false, true)) else (true, false)
def corners (a b : Bool × Bool) : Fin 4 → Bool × Bool := ![a, b, (a.1 ^^ (fourth a b).1, a.2 ^^ (fourth a b).2), (b.1 ^^ (fourth a b).1, b.2 ^^ (fourth a b).2)]
theorem corners_inj : ∀ a1 a2 b1 b2 : Bool, (a1, a2) ≠ (b1, b2) → ∀ i j, corners (a1, a2) (b1, b2) i = corners (a1, a2) (b1, b2) j → i = j := by decide
theorem square_circ (a b : Bool × Bool) (h : a ≠ b) : ∃ z : Fin 4 → Bool × Bool, ∃ c : Fin 4 → ℝ, Function.Injective z ∧ (∀ i, c i ≠ 0) ∧ z 0 = a ∧ z 1 = b ∧
    ∀ f ∈ square, c 0 * f (z 0) + c 1 * f (z 1) + c 2 * f (z 2) + c 3 * f (z 3) = 0 := by
  refine ⟨corners a b, fun i => if (corners a b i).1 = (corners a b i).2 then 1 else -1, fun i j => corners_inj _ _ _ _ h i j, fun i => by dsimp only; split_ifs <;> norm_num, rfl, rfl, fun f hf => ?_⟩
  have hf' : f (true, true) + f (false, false) = f (true, false) + f (false, true) := hf
  obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b; revert h
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> simp [corners, fourth] <;> linarith
theorem square_sep (a b : Bool × Bool) (h : ∀ f ∈ square, f a = f b) : a = b := by
  by_contra c; obtain ⟨f, hf, f1, f2, _⟩ := square_three a b b c c; rw [h f hf, f2] at f1; exact zero_ne_one f1
theorem square_one : (1 : Bool × Bool → ℝ) ∈ square := by change (1:ℝ) + 1 = 1 + 1; rfl
/-- two bodies whose classes form a square: no one-to-one contact reads, copies or links them, if likeness is to hold beside every content of the partner -/
theorem square_no_contact (K : Equiv.Perm ((Bool × Bool) × (Bool × Bool))) (k1 : ∀ f ∈ square, ∀ g ∈ square, ∀ y, (fun x => f (K (x, y)).1 * g (K (x, y)).2) ∈ square)
    (k2 : ∀ f ∈ square, ∀ g ∈ square, ∀ x, (fun y => f (K (x, y)).1 * g (K (x, y)).2) ∈ square) :
    ∃ φ ψ : Bool × Bool → Bool × Bool, (∀ x y, K (x, y) = (φ x, ψ y)) ∨ ∀ x y, K (x, y) = (ψ y, φ x) :=
  no_contact square square_one square_sep square_three square_circ K k1 k2
end Contacts
#print axioms Contacts.four
#print axioms Contacts.no_contact
#print axioms Contacts.square_three
#print axioms Contacts.square_circ
#print axioms Contacts.square_no_contact
