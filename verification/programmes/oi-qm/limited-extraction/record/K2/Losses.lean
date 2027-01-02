import Mathlib.GroupTheory.OrderOfElement
import Mathlib.GroupTheory.Perm.Finite
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Card
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! # How many lasting losses can a world bear? (S1/REPAIR.md section 2: L5, and L4' as counts) -/

namespace Losses
open Finset

/-- `U` (a record fixed by the start) can be read by insiders at time `t`: their view `A` of the
state after `t` steps settles it, for every start. -/
def Readable {World View R : Type*} (step : World → World) (A : World → View) (U : World → R)
    (t : ℕ) : Prop := ∃ f : View → R, ∀ w, U w = f (A (step^[t] w))

/-- **L5.** The whole world has finitely many states, is closed (one map `step`, the same at every
time) and different states have different successors. Then there is one return time `T > 0`, the
same for all insiders and all records, such that whatever is readable at time `t` is readable
again at `t + T`, and at `t + n T` for every `n`. -/
theorem no_loss_for_ever {World : Type*} [Finite World] (step : World → World)
    (one : Function.Injective step) :
    ∃ T, 0 < T ∧ ∀ {View R : Type} (A : World → View) (U : World → R) (t : ℕ),
      Readable step A U t → ∀ n, Readable step A U (t + n * T) := by
  classical
  cases nonempty_fintype World
  let e : Equiv.Perm World := Equiv.ofBijective step (Finite.injective_iff_bijective.mp one)
  have pow : ∀ n w, step^[n] w = (e ^ n) w := by
    intro n w
    rw [Equiv.Perm.coe_pow]; rfl
  refine ⟨orderOf e, orderOf_pos e, fun A U t ⟨f, hf⟩ n => ⟨f, fun w => ?_⟩⟩
  rw [hf w, pow, pow, pow_add, mul_comm n, pow_mul, pow_orderOf_eq_one, one_pow, mul_one]

/-- So a record that was ever readable isn't lost for good: after ANY time `s` there is a time at
which it is readable again. -/
theorem no_permanent_loss {World View R : Type} [Finite World] (step : World → World)
    (one : Function.Injective step) (A : World → View) (U : World → R) (t : ℕ)
    (h : Readable step A U t) (s : ℕ) : ∃ s' > s, Readable step A U s' := by
  obtain ⟨T, hT, r⟩ := no_loss_for_ever step one
  exact ⟨t + (s + 1) * T, by nlinarith, r A U t h (s + 1)⟩

/-- Control: "finite" is needed. In an endless row of two-valued cells that all move one place per
step (one-to-one and onto), an observer of cell 0 reads the record `w 0` at time 0 and never again. -/
theorem control_endless :
    let step : (ℤ → Bool) → (ℤ → Bool) := fun w x => w (x + 1)
    Function.Bijective step ∧ Readable step (fun w => w 0) (fun w => w 0) 0 ∧
      ∀ t, 0 < t → ¬ Readable step (fun w => w 0) (fun w => w 0) t := by
  intro step
  refine ⟨⟨fun a b h => ?_, fun b => ⟨fun x => b (x - 1), ?_⟩⟩, ⟨id, fun w => rfl⟩, ?_⟩
  · funext x
    have := congrFun h (x - 1)
    simpa [step] using this
  · funext x; simp [step]
  · rintro t ht ⟨f, hf⟩
    have it : ∀ (t : ℕ) (w : ℤ → Bool) (x : ℤ), step^[t] w x = w (x + t) := by
      intro t
      induction t with
      | zero => intro w x; simp
      | succ t ih =>
        intro w x
        rw [Function.iterate_succ_apply, ih]
        change w (x + t + 1) = _
        rw [show x + (t : ℤ) + 1 = x + ((t + 1 : ℕ) : ℤ) by push_cast; ring]
    have a := hf fun _ => false
    have b := hf fun x => decide (x = 0)
    simp only [it] at a b
    have : (0 : ℤ) + t ≠ 0 := by omega
    rw [decide_eq_false this, ← a] at b
    exact absurd b (by decide)

/-- Control: "one-to-one" is needed. A two-state world that forgets everything in one step. -/
theorem control_forgets : Readable (fun _ : Bool => false) id id 0 ∧
    ∀ t, 0 < t → ¬ Readable (fun _ : Bool => false) id (id : Bool → Bool) t := by
  refine ⟨⟨id, fun w => rfl⟩, ?_⟩
  rintro (_ | t) ht ⟨f, hf⟩
  · omega
  · have a := hf false
    have b := hf true
    simp only [Function.iterate_succ_apply] at a b
    rw [← a] at b
    exact absurd b (by decide)

/-! ## L4' as a count -/

/-- **L4'.** At some time the state consists of the insiders' part `A w` and the outside `O w`,
and together they settle the start `w` (one-to-one). The outside has finitely many states. `U` is
ANY record, or the joint record of any number of runs, fixed by the start. Then for every view `a`
of the insiders at most as many values of `U` are still possible as the outside has states. -/
theorem joint_loss {World View Out R : Type*} [Finite Out] (A : World → View) (O : World → Out)
    (one : Function.Injective fun w => (A w, O w)) (U : World → R) (a : View) :
    {u | ∃ w, A w = a ∧ U w = u}.Finite ∧ {u | ∃ w, A w = a ∧ U w = u}.ncard ≤ Nat.card Out := by
  classical
  have inj : Set.InjOn O {w | A w = a} := fun v hv w hw h =>
    one (Prod.ext ((show A v = a from hv).trans (show A w = a from hw).symm) h)
  have f1 : {w | A w = a}.Finite := Set.Finite.of_finite_image (Set.toFinite _) inj
  have e : {u | ∃ w, A w = a ∧ U w = u} = U '' {w | A w = a} := rfl
  rw [e]
  refine ⟨f1.image U, (Set.ncard_image_le f1).trans ?_⟩
  rw [← inj.ncard_image, ← Set.ncard_univ]
  exact Set.ncard_le_ncard (Set.subset_univ _) (Set.toFinite _)

/-- If each of `K` records keeps at least `G` possible values even when all earlier ones are given
back, at least `G ^ K` joint records are possible. -/
theorem many_joint {R : Type*} [DecidableEq R] (G : ℕ) :
    ∀ (K : ℕ) (P : Finset (Fin K → R)), P.Nonempty →
      (∀ p ∈ P, ∀ k : Fin K, G ≤ ((P.filter fun q => ∀ j < k, q j = p j).image fun q => q k).card) →
      G ^ K ≤ P.card := by
  intro K
  induction K with
  | zero => intro P hP _; simpa using hP.card_pos
  | succ K ih =>
    intro P hP hG
    obtain ⟨p0, h0⟩ := hP
    have first : G ≤ (P.image fun q => q 0).card := by
      have := hG p0 h0 0
      simpa using this
    have fib : ∀ r ∈ P.image (fun q => q 0), G ^ K ≤ (P.filter fun q => q 0 = r).card := by
      intro r hr
      obtain ⟨p1, h1, e1⟩ := Finset.mem_image.mp hr
      have inj : Set.InjOn (fun q : Fin (K + 1) → R => Fin.tail q)
          (P.filter fun q => q 0 = r : Finset (Fin (K + 1) → R)) := by
        intro x hx y hy h
        have hx' := (Finset.mem_filter.mp hx).2
        have hy' := (Finset.mem_filter.mp hy).2
        rw [← Fin.cons_self_tail x, ← Fin.cons_self_tail y, hx', hy']
        exact congrArg _ h
      rw [← Finset.card_image_of_injOn inj]
      apply ih
      · exact ⟨Fin.tail p1, Finset.mem_image.mpr ⟨p1, Finset.mem_filter.mpr ⟨h1, e1⟩, rfl⟩⟩
      · intro p hp k
        obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hp
        obtain ⟨hxP, hx0⟩ := Finset.mem_filter.mp hx
        refine (hG x hxP k.succ).trans (Finset.card_le_card ?_)
        intro u hu
        obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hu
        obtain ⟨hqP, hqx⟩ := Finset.mem_filter.mp hq
        refine Finset.mem_image.mpr ⟨Fin.tail q, Finset.mem_filter.mpr ⟨Finset.mem_image.mpr
          ⟨q, Finset.mem_filter.mpr ⟨hqP, ?_⟩, rfl⟩, ?_⟩, rfl⟩
        · rw [hqx 0 (Fin.succ_pos k), hx0]
        · intro j hj
          exact hqx j.succ (Fin.succ_lt_succ_iff.mpr hj)
    calc G ^ (K + 1) = G * G ^ K := by rw [pow_succ, mul_comm]
      _ ≤ (P.image fun q => q 0).card * G ^ K := Nat.mul_le_mul_right _ first
      _ = ∑ r ∈ P.image (fun q => q 0), G ^ K := by simp
      _ ≤ ∑ r ∈ P.image (fun q => q 0), (P.filter fun q => q 0 = r).card := Finset.sum_le_sum fib
      _ = P.card := (Finset.card_eq_sum_card_image _ _).symm

/-- **How many at once.** `K` records, fixed by the start; for the insiders' view `a` each keeps at
least `G` possible values even when all earlier ones are given back. Then the outside has at least
`G ^ K` states: `K ≤ log Q / log G`. -/
theorem losses_at_once {World View Out R : Type*} [Finite Out] {K : ℕ} (A : World → View)
    (O : World → Out) (one : Function.Injective fun w => (A w, O w)) (U : World → Fin K → R)
    (a : View) (G : ℕ) (possible : ∃ w, A w = a)
    (still : ∀ w, A w = a → ∀ k : Fin K,
      G ≤ {u | ∃ w', A w' = a ∧ (∀ j < k, U w' j = U w j) ∧ U w' k = u}.ncard) :
    G ^ K ≤ Nat.card Out := by
  classical
  obtain ⟨fin, le⟩ := joint_loss A O one U a
  rw [Set.ncard_eq_toFinset_card _ fin] at le
  refine le_trans (many_joint G K fin.toFinset ?_ ?_) le
  · obtain ⟨w, hw⟩ := possible
    exact ⟨U w, by simpa using ⟨w, hw, rfl⟩⟩
  · intro p hp k
    obtain ⟨w, hw, rfl⟩ : ∃ w, A w = a ∧ U w = p := by simpa using hp
    refine (still w hw k).trans (le_of_eq ?_)
    rw [← Set.ncard_coe_finset]
    congr 1
    ext u
    simp only [Set.mem_ofPred_eq, Finset.coe_image, Set.mem_image, Finset.mem_coe,
      Finset.mem_filter, Set.Finite.mem_toFinset]
    constructor
    · rintro ⟨w', h1, h2, h3⟩
      exact ⟨U w', ⟨⟨w', h1, rfl⟩, h2⟩, h3⟩
    · rintro ⟨_, ⟨⟨w', h1, rfl⟩, h2⟩, h3⟩
      exact ⟨w', h1, h2, h3⟩

/-- Example: the bound is reached. `K` two-valued records all outside, nothing inside. -/
theorem example_reached (K : ℕ) :
    Function.Injective (fun w : Fin K → Bool => ((), w)) ∧
    (∀ w : Fin K → Bool, ∀ k : Fin K,
      2 ≤ {u | ∃ w' : Fin K → Bool, () = () ∧ (∀ j < k, w' j = w j) ∧ w' k = u}.ncard) ∧
    2 ^ K = Nat.card (Fin K → Bool) := by
  refine ⟨fun a b h => (Prod.ext_iff.mp h).2, fun w k => ?_, by simp⟩
  have : {u | ∃ w' : Fin K → Bool, () = () ∧ (∀ j < k, w' j = w j) ∧ w' k = u} = Set.univ := by
    ext u
    simp only [Set.mem_ofPred_eq, Set.mem_univ, iff_true, true_and]
    exact ⟨Function.update w k u, fun j hj => Function.update_of_ne hj.ne _ _, by simp⟩
  rw [this, Set.ncard_univ]
  simp

/-- Control: single losses may NOT be added. One hidden two-valued cell `e`; the insiders hold
`K` cells `U k xor e`. Each single record is wholly open for them (both values possible) for any
number `K`, but at most two joint records are possible: one caught digit gives back all. -/
theorem control_single_losses (K : ℕ) (a : Fin K → Bool) :
    let A : (Fin K → Bool) × Bool → Fin K → Bool := fun w k => xor (w.1 k) w.2
    Function.Injective (fun w : (Fin K → Bool) × Bool => (A w, w.2)) ∧
    (∀ k u, ∃ w, A w = a ∧ w.1 k = u) ∧
    {U | ∃ w, A w = a ∧ w.1 = U}.ncard ≤ 2 := by
  intro A
  have one : Function.Injective (fun w : (Fin K → Bool) × Bool => (A w, w.2)) := by
    rintro ⟨u, e⟩ ⟨v, f⟩ h
    obtain ⟨h1, h2⟩ := Prod.ext_iff.mp h
    simp only at h1 h2
    subst h2
    refine Prod.ext (funext fun k => ?_) rfl
    have := congrFun h1 k
    simpa [A] using this
  refine ⟨one, fun k u => ⟨(fun j => xor (a j) (xor (a k) u), xor (a k) u), ?_, ?_⟩, ?_⟩
  · funext j; simp [A]
  · simp
  · simpa using (joint_loss A (fun w => w.2) one (fun w => w.1) a).2

end Losses

#print axioms Losses.no_loss_for_ever
#print axioms Losses.no_permanent_loss
#print axioms Losses.control_endless
#print axioms Losses.control_forgets
#print axioms Losses.joint_loss
#print axioms Losses.many_joint
#print axioms Losses.losses_at_once
#print axioms Losses.example_reached
#print axioms Losses.control_single_losses
