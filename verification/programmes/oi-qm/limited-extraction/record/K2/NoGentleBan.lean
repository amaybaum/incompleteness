import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Finite
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Subsemigroup.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

/-! # No principle about contacts alone can forbid the gentle contact (S1/PRINCIPLE.md, Theorem 4)

State `(z, b, e)`: `z` the system, with everything the contact touches; `b` a fact cell; `e` a second
fact cell (values in a commutative group). An allowed contact is a one-to-one map of all states. -/
namespace NoGentleBan

variable {Z B E : Type*} [AddCommGroup E]

/-- a contact of system and first fact cell, seen as a map of all states: it doesn't touch `e` -/
def onSystem (c : Equiv.Perm (Z × B)) : Equiv.Perm (Z × B × E) where
  toFun s := ((c (s.1, s.2.1)).1, (c (s.1, s.2.1)).2, s.2.2)
  invFun s := ((c.symm (s.1, s.2.1)).1, (c.symm (s.1, s.2.1)).2, s.2.2)
  left_inv s := by simp
  right_inv s := by simp

/-- add to `e` a quantity `k` of system and first fact; change nothing else -/
def addTo (k : Z → B → E) : Equiv.Perm (Z × B × E) where
  toFun s := (s.1, s.2.1, s.2.2 + k s.1 s.2.1)
  invFun s := (s.1, s.2.1, s.2.2 - k s.1 s.2.1)
  left_inv s := by simp
  right_inv s := by simp

/-- copying the fact `g b` to the second fact cell, without any other change -/
def copy (g : B → E) : Equiv.Perm (Z × B × E) := addTo fun _ b => g b

/-- Finitely many states: a set closed under "one after the other" contains the inverse of each of
its members. -/
theorem inverse_allowed {S : Type*} [Finite S] (G : Set (Equiv.Perm S))
    (closed : ∀ g ∈ G, ∀ h ∈ G, h * g ∈ G) (g : Equiv.Perm S) (hg : g ∈ G) : g⁻¹ ∈ G := by
  have pow : ∀ n : ℕ, g ^ (n + 1) ∈ G := by
    intro n
    induction n with
    | zero => simpa using hg
    | succ n ih => rw [pow_succ']; exact closed _ ih _ hg
  have pos := orderOf_pos g
  have : g⁻¹ = g ^ ((2 * orderOf g - 2) + 1) := by
    rw [inv_eq_iff_mul_eq_one, ← pow_succ', show 2 * orderOf g - 2 + 1 + 1 = orderOf g * 2 by omega,
      pow_mul, pow_orderOf_eq_one, one_pow]
  rw [this]; exact pow _

/-- **The no-go.** Finitely many states of `(z, b, e)`. `G` is a set of allowed one-to-one maps with
* `closed`: two allowed ones done one after the other are allowed;
* `reads`: some contact `c` of system and first fact cell, which doesn't touch `e`, is allowed, and
  if the fact cell was clean (`b₀`) then afterwards it shows `f z`, read by `g`;
* `copies`: adding the fact `g b` to `e`, nothing else changed, is allowed.
Then an allowed map leaves system and first fact cell exactly as they were, for ALL states, and
adds `f z` to `e` whenever the first cell is clean: the gentle contact. -/
theorem gentle_allowed [Finite Z] [Finite B] [Finite E] (G : Set (Equiv.Perm (Z × B × E)))
    (closed : ∀ g ∈ G, ∀ h ∈ G, h * g ∈ G)
    (c : Equiv.Perm (Z × B)) (b₀ : B) (g : B → E) (f : Z → E)
    (reads : onSystem c ∈ G) (shows : ∀ z, g (c (z, b₀)).2 = f z) (copies : copy g ∈ G) :
    ∃ h ∈ G, (∀ z b e, (h (z, b, e)).1 = z ∧ (h (z, b, e)).2.1 = b) ∧
      ∀ z e, h (z, b₀, e) = (z, b₀, e + f z) := by
  refine ⟨(onSystem c)⁻¹ * (copy g * onSystem c),
    closed _ (closed _ reads _ copies) _ (inverse_allowed G closed _ reads), ?_, ?_⟩
  · intro z b e
    have : ((onSystem c)⁻¹ * (copy g * onSystem c) : Equiv.Perm (Z × B × E)) (z, b, e)
        = (z, b, e + g (c (z, b)).2) := by
      rw [Equiv.Perm.mul_apply, Equiv.Perm.inv_eq_iff_eq]
      rfl
    rw [this]; exact ⟨rfl, rfl⟩
  · intro z e
    rw [Equiv.Perm.mul_apply, Equiv.Perm.inv_eq_iff_eq]
    simp [onSystem, copy, addTo, shows]

/-- **Corollary.** A property `P` of contacts (a symmetry, a conserved quantity, a pairing, locality,
anything) that passes from two contacts to their succession, and holds for the reading contact and
for the copying of facts, holds for a gentle contact too. So no such property forbids it. -/
theorem no_ban [Finite Z] [Finite B] [Finite E] (P : Equiv.Perm (Z × B × E) → Prop)
    (passes : ∀ g h, P g → P h → P (h * g))
    (c : Equiv.Perm (Z × B)) (b₀ : B) (g : B → E) (f : Z → E)
    (reads : P (onSystem c)) (shows : ∀ z, g (c (z, b₀)).2 = f z) (copies : P (copy g)) :
    ¬ ∀ h, (∀ z e, h (z, b₀, e) = (z, b₀, e + f z)) → ¬ P h := by
  intro ban
  obtain ⟨h, hP, _, hh⟩ := gentle_allowed {k | P k} (fun g hg h hh => passes g h hg hh) c b₀ g f
    reads shows copies
  exact ban h hh hP

/-! ### Example and controls: `z`, `b`, `e` two-valued, the contact exchanges `z` and `b` -/

/-- exchange of system and fact cell: a clean fact cell shows `z` afterwards, the system is taken -/
def swap : Equiv.Perm (ZMod 2 × ZMod 2) := Equiv.prodComm _ _

/-- The hypotheses can be met without putting the gentle contact in by hand: `G` = all maps that can
be made from the exchange and the copy. -/
theorem example_swap : ∃ h ∈ Subsemigroup.closure
      ({onSystem swap, copy id} : Set (Equiv.Perm (ZMod 2 × ZMod 2 × ZMod 2))),
    ∀ z e : ZMod 2, h (z, 0, e) = (z, 0, e + z) := by
  obtain ⟨h, hG, _, hh⟩ := gentle_allowed
    (Subsemigroup.closure ({onSystem swap, copy id} : Set (Equiv.Perm (ZMod 2 × ZMod 2 × ZMod 2)))
      : Set _) (fun g hg h hh => mul_mem hh hg) swap 0 id id
    (Subsemigroup.subset_closure (by simp)) (fun z => rfl) (Subsemigroup.subset_closure (by simp))
  exact ⟨h, hG, hh⟩

/-- Control 1: without the copying of facts the conclusion fails. `{1, exchange}` is closed, reads
`z` into a clean cell, and contains no gentle contact. -/
theorem control_no_copy :
    let G : Set (Equiv.Perm (ZMod 2 × ZMod 2 × ZMod 2)) := {1, onSystem swap}
    (∀ g ∈ G, ∀ h ∈ G, h * g ∈ G) ∧ onSystem swap ∈ G ∧ (∀ z, id (swap (z, 0)).2 = z) ∧
      ¬ ∃ h ∈ G, ∀ z e : ZMod 2, h (z, 0, e) = (z, 0, e + z) := by
  intro G
  have sq : (onSystem swap : Equiv.Perm (ZMod 2 × ZMod 2 × ZMod 2)) * onSystem swap = 1 := by
    ext s <;> rfl
  refine ⟨?_, by simp [G], fun z => rfl, ?_⟩
  · rintro g (rfl | rfl) h (rfl | rfl) <;> simp [G, sq]
  · rintro ⟨h, rfl | rfl, hh⟩
    · exact absurd (hh 1 0) (by decide)
    · exact absurd (hh 1 0) (by decide)

/-- the reading contact of control 2: exchange, and a counter in the system goes up by one for good
(something moves on at every reading) -/
def swapAndLeave : Equiv.Perm ((ZMod 2 × ℤ) × ZMod 2) where
  toFun s := ((s.2, s.1.2 + 1), s.1.1)
  invFun s := ((s.2, s.1.2 - 1), s.1.1)
  left_inv s := by simp
  right_inv s := by simp

/-- Control 2: finitely many states are needed. With an endless counter there is a closed set with
the reading contact AND the copy, and no gentle contact in it: what has left isn't brought back. -/
theorem control_endless : ∃ G : Set (Equiv.Perm ((ZMod 2 × ℤ) × ZMod 2 × ZMod 2)),
    (∀ g ∈ G, ∀ h ∈ G, h * g ∈ G) ∧ onSystem swapAndLeave ∈ G ∧ copy id ∈ G ∧
      (∀ z, id (swapAndLeave (z, 0)).2 = z.1) ∧
      ¬ ∃ h ∈ G, ∀ z e, h (z, 0, e) = (z, 0, e + z.1) := by
  have sq : (copy id : Equiv.Perm ((ZMod 2 × ℤ) × ZMod 2 × ZMod 2)) * copy id = 1 := by
    ext ⟨z, b, e⟩ : 1
    have : ∀ b e : ZMod 2, e + b + b = e := by decide
    simp [copy, addTo, this]
  have keep : ∀ s, ((copy id : Equiv.Perm ((ZMod 2 × ℤ) × ZMod 2 × ZMod 2)) s).1 = s.1 := fun s => rfl
  refine ⟨{h | h = 1 ∨ h = copy id ∨ ∃ k > 0, ∀ s, (h s).1.2 = s.1.2 + k}, ?_, ?_, ?_, fun z => rfl, ?_⟩
  · rintro g (rfl | rfl | ⟨k, hk, hg⟩) h (rfl | rfl | ⟨l, hl, hh⟩)
    · left; rfl
    · right; left; rfl
    · right; right; exact ⟨l, hl, hh⟩
    · right; left; rfl
    · left; exact sq
    · right; right; exact ⟨l, hl, fun s => by rw [Equiv.Perm.mul_apply, hh, keep]⟩
    · right; right; exact ⟨k, hk, hg⟩
    · right; right; exact ⟨k, hk, fun s => by rw [Equiv.Perm.mul_apply, keep, hg]⟩
    · right; right; exact ⟨k + l, by omega, fun s => by rw [Equiv.Perm.mul_apply, hh, hg, add_assoc]⟩
  · right; right; exact ⟨1, one_pos, fun s => rfl⟩
  · right; left; rfl
  · rintro ⟨h, rfl | rfl | ⟨k, hk, hg⟩, hh⟩
    · have := hh (1, 0) 0
      simp at this
    · have := hh (1, 0) 0
      simp [copy, addTo] at this
    · have a := hg ((1, 0), 0, 0)
      rw [hh] at a
      simp at a
      omega

end NoGentleBan

#print axioms NoGentleBan.inverse_allowed
#print axioms NoGentleBan.gentle_allowed
#print axioms NoGentleBan.no_ban
#print axioms NoGentleBan.example_swap
#print axioms NoGentleBan.control_no_copy
#print axioms NoGentleBan.control_endless
