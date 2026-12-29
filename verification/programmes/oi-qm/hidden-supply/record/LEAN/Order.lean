import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! # Repairs run out in a closed world

`B`: the block. `M`: everything else, in ONE known state at the start (all clean digits, probes, notes).
`H`: a hidden store. `D`: the damages, each a one-to-one map of the block. -/
namespace Order
open Finset

variable {B M D H : Type*}

/-- State after `k` cycles. Cycle `i`: damage `w i` hits the block, then the world makes its step `g i`, any
one-to-one map of block and rest together (it isn't told the damage; facts are part of the rest). -/
def after (dmg : D → Equiv.Perm B) (g : ℕ → Equiv.Perm (B × M)) (z : B × M) (w : ℕ → D) : ℕ → B × M
  | 0 => z
  | k + 1 => g k (dmg (w k) (after dmg g z w k).1, (after dmg g z w k).2)

/-- **The final state tells every damage and the start**, if the block is back after every cycle and the damages
differ on the block's start state. -/
theorem nothing_forgotten (dmg : D → Equiv.Perm B) (g : ℕ → Equiv.Perm (B × M)) (K : ℕ) (Z : Set (B × M))
    (differ : ∀ z ∈ Z, ∀ d d', dmg d z.1 = dmg d' z.1 → d = d')
    (repaired : ∀ z ∈ Z, ∀ w, ∀ k ≤ K, (after dmg g z w k).1 = z.1)
    (z z' : B × M) (hz : z ∈ Z) (hz' : z' ∈ Z) (w w' : ℕ → D) :
    ∀ k ≤ K, after dmg g z w k = after dmg g z' w' k → z = z' ∧ ∀ i < k, w i = w' i := by
  intro k
  induction k with
  | zero => intro _ e; exact ⟨e, fun i hi => absurd hi (by omega)⟩
  | succ k ih =>
    intro hk e
    have b : z.1 = z'.1 := by rw [← repaired z hz w _ hk, e, repaired z' hz' w' _ hk]
    have e' := (g k).injective e
    rw [repaired z hz w k (by omega), repaired z' hz' w' k (by omega), ← b, Prod.mk.injEq] at e'
    have d := differ z hz _ _ e'.1
    have same : after dmg g z w k = after dmg g z' w' k :=
      Prod.ext (by rw [repaired z hz w k (by omega), repaired z' hz' w' k (by omega), b]) e'.2
    obtain ⟨h1, h2⟩ := ih (by omega) same
    refine ⟨h1, fun i hi => ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with h | rfl
    · exact h2 i h
    · exact d

variable [Fintype D] [Fintype M] [Nonempty D]

/-- **Repairs run out.** If the block is back in its start state after each of `K` cycles, whatever the damages
were, then `D^K ≤ |M|`: the rest needs at least the digits of all damages, clean at the start. -/
theorem repairs_run_out (dmg : D → Equiv.Perm B) (g : ℕ → Equiv.Perm (B × M)) (K : ℕ) (b0 : B) (m0 : M)
    (differ : ∀ d d', dmg d b0 = dmg d' b0 → d = d')
    (repaired : ∀ w, ∀ k ≤ K, (after dmg g (b0, m0) w k).1 = b0) :
    Fintype.card D ^ K ≤ Fintype.card M := by
  classical
  let ext (w : Fin K → D) : ℕ → D := fun i => if h : i < K then w ⟨i, h⟩ else Classical.arbitrary D
  have inj : Function.Injective fun w : Fin K → D => (after dmg g (b0, m0) (ext w) K).2 := by
    intro w w' e
    have := (nothing_forgotten dmg g K {(b0, m0)} (by rintro _ rfl; exact differ) (by rintro _ rfl; exact repaired)
      _ _ rfl rfl (ext w) (ext w') K le_rfl
      (Prod.ext (by rw [repaired _ K le_rfl, repaired _ K le_rfl]) e)).2
    funext i
    simpa [ext] using this i i.2
  simpa using Fintype.card_le_of_injective _ inj

/-- **Unknown digits can't replace clean ones.** The same with a hidden store `H`, as large as you like, that
may take part in every step: if the repair works for EVERY content of the store, still `D^K ≤ |M|`, `M` being
the clean rest without the store. -/
theorem store_does_not_help [Fintype H] [Nonempty H] (dmg : D → Equiv.Perm B)
    (g : ℕ → Equiv.Perm (B × (H × M))) (K : ℕ) (b0 : B) (m0 : M)
    (differ : ∀ d d', dmg d b0 = dmg d' b0 → d = d')
    (repaired : ∀ h w, ∀ k ≤ K, (after dmg g (b0, (h, m0)) w k).1 = b0) :
    Fintype.card D ^ K ≤ Fintype.card M := by
  classical
  let ext (w : Fin K → D) : ℕ → D := fun i => if h : i < K then w ⟨i, h⟩ else Classical.arbitrary D
  have inj : Function.Injective fun v : (Fin K → D) × H => (after dmg g (b0, (v.2, m0)) (ext v.1) K).2 := by
    rintro ⟨w, h⟩ ⟨w', h'⟩ e
    have := nothing_forgotten dmg g K {z | ∃ h, z = (b0, (h, m0))}
      (by rintro _ ⟨h, rfl⟩; exact differ) (by rintro _ ⟨h, rfl⟩; exact repaired h)
      _ _ ⟨h, rfl⟩ ⟨h', rfl⟩ (ext w) (ext w') K le_rfl
      (Prod.ext (by rw [repaired _ _ K le_rfl, repaired _ _ K le_rfl]) e)
    refine Prod.ext (funext fun i => ?_) ?_
    · simpa [ext] using this.2 i i.2
    · simpa using congrArg (fun z => z.2.1) this.1
  have := Fintype.card_le_of_injective _ inj
  simp only [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin] at this
  rw [mul_comm (Fintype.card H)] at this
  exact Nat.le_of_mul_le_mul_right this Fintype.card_pos

/-! ### Reached; and why "back at the end only" isn't enough -/

/-- damages of one bit: nothing, or turned over -/
def flip (d : ZMod 2) : Equiv.Perm (ZMod 2) := Equiv.addRight d

/-- two clean bits; cycle `i` exchanges the block with clean bit `i` -/
def swap2 (i : ℕ) : Equiv.Perm (ZMod 2 × (ZMod 2 × ZMod 2)) :=
  if i = 0 then ⟨fun z => (z.2.1, (z.1, z.2.2)), fun z => (z.2.1, (z.1, z.2.2)), fun _ => rfl, fun _ => rfl⟩
  else ⟨fun z => (z.2.2, (z.2.1, z.1)), fun z => (z.2.2, (z.2.1, z.1)), fun _ => rfl, fun _ => rfl⟩

/-- **Reached**: two damages, two cycles, `|M| = 4 = 2^2`. -/
theorem reached (w : ℕ → ZMod 2) : ∀ k ≤ 2, (after flip swap2 (0, (0, 0)) w k).1 = 0 := by
  intro k hk
  have : k = 0 ∨ k = 1 ∨ k = 2 := by omega
  rcases this with rfl | rfl | rfl <;> simp [after, swap2, flip]

/-- wait in cycle 0, exchange with the only clean bit in cycle 1 -/
def late (i : ℕ) : Equiv.Perm (ZMod 2 × ZMod 2) := if i = 0 then 1 else Equiv.prodComm _ _

/-- **Control: "back at the end" isn't enough.** One clean bit (`|M| = 2`), two cycles, `2^2 = 4` damage
sequences; the block is back at the end every time, because damages may cancel while one waits. -/
theorem control_late (w : ℕ → ZMod 2) : (after flip late (0, 0) w 2).1 = 0 := by
  simp [after, late, flip]

/-! ### Full disorder -/

/-- **Full disorder stays full disorder**: all states of the closed world equally likely; after any one-to-one
change every state is hit by exactly one start. -/
theorem disorder_stays {X : Type*} [Fintype X] [DecidableEq X] (g : Equiv.Perm X) (z : X) :
    (univ.filter fun x => g x = z).card = 1 := by
  rw [Finset.card_eq_one]; exact ⟨g.symm z, by ext x; simp [Equiv.eq_symm_apply]⟩

/-- **so no record can be written**: divide the world in any way into memory `R` and the rest `Y`. At every time
memory and rest are independent, both evenly spread: `r` with `y` has chance `1/(|R| |Y|)`, always. -/
theorem no_record {R Y : Type*} [Fintype R] [Fintype Y] [DecidableEq R] [DecidableEq Y] [Nonempty R] [Nonempty Y]
    (steps : List (Equiv.Perm (R × Y))) (r : R) (y : Y) :
    ((univ.filter fun x => steps.prod x = (r, y)).card : ℚ) / Fintype.card (R × Y)
      = 1 / Fintype.card R * (1 / Fintype.card Y) := by
  rw [disorder_stays, Fintype.card_prod]; push_cast; ring

end Order

#print axioms Order.nothing_forgotten
#print axioms Order.repairs_run_out
#print axioms Order.store_does_not_help
#print axioms Order.reached
#print axioms Order.control_late
#print axioms Order.disorder_stays
#print axioms Order.no_record
