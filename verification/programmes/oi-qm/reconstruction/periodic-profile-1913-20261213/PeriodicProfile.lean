import OIBridge.CombRealization
import Mathlib.Algebra.Ring.Periodic
import Mathlib.Data.Finite.Prod
import Mathlib.Data.Int.Interval
import Mathlib.Data.Int.LeastGreatest
import Mathlib.Order.Monotone.Basic

/-! Exact recurrence of an orbit and rigidity of a periodic profile on the integer line. -/

namespace PeriodicProfile

open OIBridge.CombRealization

/-- A finite description distinguishing all visited states and injectivity on those
states give a positive period from time zero. The ambient state space may be infinite. -/
theorem periodic_of_finite_description {X C : Type*} [Finite C]
    (z : ℕ → X) (T : X → X) (step : ∀ t, z (t + 1) = T (z t))
    (inj : Set.InjOn T (Set.range z))
    (code : Set.range z → C) (faithful : Function.Injective code) :
    ∃ p : ℕ, 0 < p ∧ Function.Periodic z p := by
  let _ : Finite (Set.range z) := Finite.of_injective code faithful
  have closed : Set.MapsTo T (Set.range z) (Set.range z) := by
    rintro _ ⟨t, rfl⟩
    exact ⟨t + 1, step t⟩
  let g : Set.range z → Set.range z := fun x => ⟨T x, closed x.property⟩
  have hg : Function.Injective g := fun x y h =>
    Subtype.ext (inj x.property y.property (congrArg Subtype.val h))
  let start : Set.range z := ⟨z 0, 0, rfl⟩
  have trace : ∀ t, (orbit g start t).val = z t := by
    intro t
    induction t with
    | zero => rw [orbit_zero]
    | succ t ih =>
      rw [orbit_succ]
      exact (congrArg T ih).trans (step t).symm
  obtain ⟨p, hp, ret⟩ := exists_return hg start
  refine ⟨p, hp, ?_⟩
  intro t
  induction t with
  | zero => rw [Nat.zero_add, ← trace p, ret]
  | succ t ih =>
    rw [Nat.succ_add]
    exact (step (t + p)).trans ((congrArg T ih).trans (step t).symm)

/-- The sites that ever vary have a common upper bound. If a constant right
neighbour forces one direction of change for all time, periodicity forces stasis. -/
theorem rigid_of_periodic {A : Type*} [PartialOrder A] (f : ℕ → ℤ → A)
    {p : ℕ} (hp : 0 < p) (period : Function.Periodic f p)
    (bound : ∃ b : ℤ, ∀ i, (∃ t, f t i ≠ f 0 i) → i ≤ b)
    (direction : ∀ i, (∀ t, f t (i + 1) = f 0 (i + 1)) →
      Monotone (fun t => f t i) ∨ Antitone (fun t => f t i)) :
    ∀ t, f t = f 0 := by
  intro t
  funext i
  by_contra change
  obtain ⟨j, ⟨n, hn⟩, last⟩ := Int.exists_greatest_of_bdd bound ⟨i, t, change⟩
  have right : ∀ k, f k (j + 1) = f 0 (j + 1) := by
    intro k
    by_contra h
    have := last (j + 1) ⟨k, h⟩
    omega
  have next : ∀ k, f (k + 1) j = f k j := by
    intro k
    have lo : k ≤ k + 1 := Nat.le_succ k
    have hi : k + 1 ≤ k + p := Nat.add_le_add_left hp k
    have eq := congrFun (period k) j
    rcases direction j right with up | down
    · exact le_antisymm ((up hi).trans eq.le) (up lo)
    · exact le_antisymm (down lo) (eq.ge.trans (down hi))
  have fixed : ∀ k, f k j = f 0 j := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => exact (next k).trans ih
  exact hn (fixed n)

#print axioms periodic_of_finite_description
#print axioms rigid_of_periodic

namespace W2

/-- The wire phase is part of the state even when all digits are fixed. -/
def phase (t : ℕ) : Fin 4 := ⟨t % 4, Nat.mod_lt t (by decide)⟩

/-- Older sites update using floor division in ℤ. The remaining sites carry.
The ternary restriction is imposed on the trajectory, with no clipping at a boundary. -/
def update (q : Fin 4) (u : ℤ → ℤ) (x : ℤ) : ℤ :=
  if (x - (q.val : ℤ)) % 2 = 1 then
    u x + (u (x - 1) - u (x + 1) + 1) / 3
  else u x

private def step (s : Fin 4 × (ℤ → ℤ)) : Fin 4 × (ℤ → ℤ) :=
  (phase (s.1.val + 1), update s.1 s.2)

/- Both neighbours of an updating site carry, so its increment can be cancelled. -/
private theorem update_injective (q : Fin 4) : Function.Injective (update q) := by
  intro u v h
  have carry : ∀ i : ℤ, (i - (q.val : ℤ)) % 2 ≠ 1 → u i = v i := by
    intro i hi
    simpa only [update, if_neg hi] using congrFun h i
  funext i
  by_cases hi : (i - (q.val : ℤ)) % 2 = 1
  · have left := carry (i - 1) (by omega)
    have right := carry (i + 1) (by omega)
    have eq := congrFun h i
    simp only [update, if_pos hi, left, right] at eq
    exact add_right_cancel eq
  · exact carry i hi

private theorem step_injective : Function.Injective step := by
  rintro ⟨q, u⟩ ⟨r, v⟩ h
  have same : q = r := by
    have : (q.val + 1) % 4 = (r.val + 1) % 4 := congrArg (fun s => s.1.val) h
    apply Fin.ext
    omega
  subst r
  exact Prod.ext rfl (update_injective q (congrArg Prod.snd h))

private theorem periodic_digits (d : ℕ → ℤ → ℤ)
    (law : ∀ t, d (t + 1) = update (phase t) (d t))
    (ternary : ∀ t i, 0 ≤ d t i ∧ d t i ≤ 2)
    (I : Finset ℤ) (outside : ∀ t i, i ∉ I → d t i = 0) :
    ∃ p : ℕ, 0 < p ∧ Function.Periodic d p := by
  let z : ℕ → Fin 4 × (ℤ → ℤ) := fun t => (phase t, d t)
  have evolution : ∀ t, z (t + 1) = step (z t) := by
    intro t
    refine Prod.ext ?_ (law t)
    apply Fin.ext
    change (t + 1) % 4 = (t % 4 + 1) % 4
    rw [Nat.mod_add_mod]
  have digit : ∀ s : Set.range z, ∀ i, (s.val.2 i).toNat < 3 := by
    rintro ⟨_, t, rfl⟩ i
    change (d t i).toNat < 3
    have := ternary t i
    omega
  let code : Set.range z → Fin 4 × (↥I → Fin 3) := fun s =>
    (s.val.1, fun i => ⟨(s.val.2 i).toNat, digit s i⟩)
  have faithful : Function.Injective code := by
    rintro ⟨_, t, rfl⟩ ⟨_, u, rfl⟩ h
    apply Subtype.ext
    have phase_eq := congrArg Prod.fst h
    refine Prod.ext phase_eq ?_
    funext i
    change d t i = d u i
    by_cases hi : i ∈ I
    · have eq : (d t i).toNat = (d u i).toNat :=
        congrArg (fun c => (c.2 ⟨i, hi⟩).val) h
      have ht := ternary t i
      have hu := ternary u i
      omega
    · exact (outside t i hi).trans (outside u i hi).symm
  obtain ⟨p, hp, per⟩ :=
    periodic_of_finite_description z step evolution step_injective.injOn code faithful
  exact ⟨p, hp, per.comp Prod.snd⟩

/- The two directions overlap at right digit one, where the increment is zero. -/
private theorem signs (q : Fin 4) (u : ℤ → ℤ) (i : ℤ)
    (left : 0 ≤ u (i - 1) ∧ u (i - 1) ≤ 2) :
    (u (i + 1) ≤ 1 → u i ≤ update q u i) ∧
    (1 ≤ u (i + 1) → update q u i ≤ u i) := by
  unfold update
  split <;> omega

/-- Every trajectory of the reduced W2 law that stays ternary and vanishes
outside one fixed finite interval has a time-independent digit profile. -/
theorem rigid (d : ℕ → ℤ → ℤ)
    (law : ∀ t, d (t + 1) = update (phase t) (d t))
    (ternary : ∀ t i, 0 ≤ d t i ∧ d t i ≤ 2)
    (lo hi : ℤ) (outside : ∀ t i, i ∉ Finset.Icc lo hi → d t i = 0) :
    ∀ t, d t = d 0 := by
  obtain ⟨p, hp, per⟩ := periodic_digits d law ternary (Finset.Icc lo hi) outside
  refine rigid_of_periodic d hp per ⟨hi, ?_⟩ ?_
  · rintro i ⟨t, h⟩
    by_contra gt
    have hx : i ∉ Finset.Icc lo hi := fun hx => gt (Finset.mem_Icc.mp hx).2
    exact h ((outside t i hx).trans (outside 0 i hx).symm)
  · intro i right
    have drive (t : ℕ) := signs (phase t) (d t) i (ternary t (i - 1))
    rcases le_total (d 0 (i + 1)) 1 with low | high
    · left
      apply monotone_nat_of_le_succ
      intro t
      rw [law t]
      exact (drive t).1 ((right t).le.trans low)
    · right
      apply antitone_nat_of_succ_le
      intro t
      rw [law t]
      exact (drive t).2 (high.trans (right t).ge)

#print axioms rigid

end W2

end PeriodicProfile
