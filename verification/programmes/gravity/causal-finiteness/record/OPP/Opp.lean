import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Fintype.Card
/-! A patch of constant finite capacity in a world whose update is ONTO (in particular a bijection).
    If the next content is a function of the present content (strict horizon, determined filling) nothing is ever lost,
    and there is no transient.  Conversely, if one content is lost, the next content is not a function of the present one. -/
namespace Opp
variable {X : Type*} {C : Type} (φ : X → X) (see : X → C) {G : C → C}

theorem no_transient [Finite C] (onto : Function.Surjective φ) (closed : ∀ x, see (φ x) = G (see x)) :
    ∃ p, 0 < p ∧ ∀ x, see (φ^[p] x) = see x := by
  let g : Set.range see → Set.range see := fun y => ⟨G y.1, by obtain ⟨_, x, rfl⟩ := y; exact ⟨φ x, closed x⟩⟩
  have sur : Function.Surjective g := by
    rintro ⟨_, x, rfl⟩
    obtain ⟨y, rfl⟩ := onto x
    exact ⟨⟨see y, y, rfl⟩, Subtype.ext (closed y).symm⟩
  let p := Equiv.ofBijective g ⟨Finite.injective_iff_surjective.2 sur, sur⟩
  have it : ∀ n x, see (φ^[n] x) = ((p ^ n) ⟨see x, x, rfl⟩ : Set.range see).1 := by
    intro n; induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [Function.iterate_succ_apply', closed, ih, pow_succ', Equiv.Perm.mul_apply]; rfl
  exact ⟨orderOf p, orderOf_pos p, fun x => by rw [it, pow_orderOf_eq_one, Equiv.Perm.one_apply]⟩

theorem no_loss [Finite C] (onto : Function.Surjective φ) (closed : ∀ x, see (φ x) = G (see x))
    {x y : X} (h : see (φ x) = see (φ y)) : see x = see y := by
  obtain ⟨p, hp, e⟩ := no_transient φ see onto closed
  obtain ⟨n, rfl⟩ : ∃ n, p = n + 1 := ⟨p - 1, by omega⟩
  have it : ∀ n x, see (φ^[n] x) = G^[n] (see x) := by
    intro n; induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [Function.iterate_succ_apply', closed, ih, Function.iterate_succ_apply']
  rw [← e x, ← e y, Function.iterate_succ_apply, Function.iterate_succ_apply, it, it, h]

/-- loss needs entry: a reversible world, a content that merges ⇒ the inflow is not fixed by the content -/
theorem loss_needs_inflow [Finite C] (onto : Function.Surjective φ) {x y : X}
    (h : see (φ x) = see (φ y)) (n : see x ≠ see y) : ¬ ∃ G : C → C, ∀ x, see (φ x) = G (see x) :=
  fun ⟨_, c⟩ => n (no_loss φ see onto c h)
end Opp
#print axioms Opp.no_transient
#print axioms Opp.no_loss
#print axioms Opp.loss_needs_inflow
