import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel

/-! # A law that adds cannot choose

**Scope.** The states of the whole form a commutative group. One tick is an additive law followed by a
constant shift; law and shift may be different at every tick. A register is an additive function of the
state plus a constant, and the inputs are written into the state additively. Then the effect of a change
does not depend on the rest of the state (`effect_independent`), so no register can hold "`h` if `c = 0`,
`r` if `c = 1`" (`no_choice`). Nothing is said about laws that are not of this form, about registers that
are not additive, or about readings by chance.

* `perm_two_bits_affine`: all 24 one-to-one maps on two bits have this form, so a choice needs three bits;
  `perm_three_bits_not_affine`: on three bits some one-to-one map does not have it.
* `cross_reversible`: a one-to-one law with a real collision, not of this form (`cross_not_affine`). -/
namespace OIBridge.Gate

variable {V : Type*} [AddCommGroup V]

/-- An additive map has no double difference: the joint effect of `a` and `b` is the sum of the two. -/
theorem double_difference_eq_zero {W : Type*} [AddCommGroup W] (F : V →+ W) (s a b : V) :
    F (s + a + b) - F (s + a) - F (s + b) + F s = 0 := by
  simp only [map_add]; abel

/-- the state after `t` ticks; tick `n` applies the additive law `U n` and then the shift `k n` -/
def run (U : ℕ → V →+ V) (k : ℕ → V) : ℕ → V → V
  | 0, x => x
  | t + 1, x => U t (run U k t x) + k t

/-- **The effect of a change does not depend on the rest**, after any number of ticks. -/
theorem effect_independent (U : ℕ → V →+ V) (k : ℕ → V) (t : ℕ) (s s' a : V) :
    run U k t (s + a) - run U k t s = run U k t (s' + a) - run U k t s' := by
  induction t with
  | zero => simp [run]
  | succ t ih =>
    have h : ∀ x y, run U k (t + 1) x - run U k (t + 1) y = U t (run U k t x - run U k t y) := fun x y => by
      simp only [run, map_sub]; abel
    rw [h, h, ih]

/-- The same for a register that is an additive function of the state plus a constant. -/
theorem register_independent {W : Type*} [AddCommGroup W] (U : ℕ → V →+ V) (k : ℕ → V) (R : V →+ W)
    (c : W) (t : ℕ) (s s' a : V) :
    (R (run U k t (s + a)) + c) - (R (run U k t s) + c) =
      (R (run U k t (s' + a)) + c) - (R (run U k t s') + c) := by
  rw [add_sub_add_right_eq_sub, add_sub_add_right_eq_sub, ← map_sub, ← map_sub, effect_independent]

/-- **No choice.** Write three bits additively into any start state `s`, run any additive laws with shifts,
and read any additive register plus a constant: it does not hold `h` when `c = 0` and `r` when `c = 1`. -/
theorem no_choice (E : ZMod 2 × ZMod 2 × ZMod 2 →+ V) (s : V) (U : ℕ → V →+ V) (k : ℕ → V) (t : ℕ)
    (R : V →+ ZMod 2) (q : ZMod 2) :
    ¬ ∀ c h r, R (run U k t (s + E (c, h, r))) + q = (1 + c) * h + c * r := by
  intro H
  have e : s + E (1, 1, 0) = (s + E (1, 0, 0)) + E (0, 1, 0) := by
    rw [add_assoc, ← map_add]; rfl
  have h0 : s + E (0, 0, 0) = s := by rw [show ((0, 0, 0) : ZMod 2 × ZMod 2 × ZMod 2) = 0 from rfl]; simp
  have i := register_independent U k R q t (s + E (1, 0, 0)) s (E (0, 1, 0))
  have d := H 0 0 0
  rw [h0] at d
  rw [← e, H 1 1 0, H 1 0 0, H 0 1 0, d] at i
  revert i; decide

/-- **All 24 one-to-one maps on two bits are affine**: an additive map plus a constant. -/
theorem perm_two_bits_affine (e : Equiv.Perm (ZMod 2 × ZMod 2)) :
    ∃ F : ZMod 2 × ZMod 2 →+ ZMod 2 × ZMod 2, ∀ x, e x = F x + e 0 := by
  have h : ∀ e : Equiv.Perm (Fin 2 × Fin 2), ∀ x y, e (x + y) - e 0 = (e x - e 0) + (e y - e 0) := by decide
  exact ⟨AddMonoidHom.mk' (fun x => e x - e 0) (h e), fun x => (sub_add_cancel _ _).symm⟩

theorem card_perm_two_bits : Fintype.card (Equiv.Perm (ZMod 2 × ZMod 2)) = 24 := by
  rw [Fintype.card_perm]; rfl

/-- exchange `h` and `r` when `c = 1` -/
def cswap (x : ZMod 2 × ZMod 2 × ZMod 2) : ZMod 2 × ZMod 2 × ZMod 2 := if x.1 = 1 then (x.1, x.2.2, x.2.1) else x

/-- Control: on three bits the choice is possible, by a one-to-one map that is its own inverse. -/
theorem perm_three_bits_not_affine : (∀ x, cswap (cswap x) = x) ∧
    ¬ ∃ F : ZMod 2 × ZMod 2 × ZMod 2 →+ ZMod 2 × ZMod 2 × ZMod 2, ∀ x, cswap x = F x + cswap 0 := by
  refine ⟨by decide, ?_⟩
  rintro ⟨F, h⟩
  have h1 : cswap (1, 1, 0) + cswap 0 = cswap (1, 0, 0) + cswap (0, 1, 0) := by
    rw [h (1, 1, 0), h (1, 0, 0), h (0, 1, 0), show ((1, 1, 0) : ZMod 2 × ZMod 2 × ZMod 2) =
      (1, 0, 0) + (0, 1, 0) from rfl, map_add]
    abel
  revert h1; decide

/-! ### A collision that is not additive -/

/-- a site of the cross rule: movers `E W N S` and a resting bit `s` -/
abbrev Site := Bool × Bool × Bool × Bool × Bool

/-- The collision: when exactly one of `E, W` and exactly one of `N, S` is present, the resting bit flips;
otherwise, with the resting bit present, all movers turn round. -/
def crossC : Site → Site
  | (E, W, N, S, s) => if (E ^^ W) && (N ^^ S) then (E, W, N, S, !s) else if s then (W, E, S, N, s) else (E, W, N, S, s)

/-- all movers turn round -/
def crossV : Site → Site
  | (E, W, N, S, s) => (W, E, S, N, s)

/-- **The cross rule runs backwards by itself**: collide, turn all movers round, collide, turn round again,
and the site is as before. So the collision is one-to-one. -/
theorem cross_reversible : ∀ c, crossV (crossC (crossV (crossC c))) = c := by decide

theorem crossC_injective : Function.Injective crossC := fun x y h => by
  rw [← cross_reversible x, h, cross_reversible]

/-- Its resting bit is not an affine function of the site: the effect of `E` depends on `N`. -/
theorem cross_not_affine : ((crossC (true, false, true, false, false)).2.2.2.2 ^^
    (crossC (true, false, false, false, false)).2.2.2.2 ^^ (crossC (false, false, true, false, false)).2.2.2.2 ^^
    (crossC (false, false, false, false, false)).2.2.2.2) = true := by decide

end OIBridge.Gate

#print axioms OIBridge.Gate.effect_independent
#print axioms OIBridge.Gate.no_choice
#print axioms OIBridge.Gate.perm_two_bits_affine
#print axioms OIBridge.Gate.perm_three_bits_not_affine
#print axioms OIBridge.Gate.cross_reversible
