import Alike
import Contacts
import Devices
import Closed
import Pairs
/- LX: weakened and dropped hypotheses, counterexamples. With Mathlib. -/
open Finset BigOperators
namespace LX
/-! A1, `erasure` without "nothing wiped out": the square. a = first bit, the reading renews the second. -/
noncomputable def wipe : (Bool × Bool → ℝ) →ₗ[ℝ] (Bool × Bool → ℝ) where
  toFun f x := (f (x.1, true) + f (x.1, false)) / 2
  map_add' f g := by funext x; simp only [Pi.add_apply]; ring
  map_smul' c f := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring
theorem wiping_protects : (∀ o, ∀ v ∈ Contacts.square, (fun x => (if x.1 = o then 1 else 0) * wipe v x) ∈ Contacts.square) ∧
    ¬ Alike.Ordinary Contacts.square (fun x => if x.1 = true then 1 else 0) ∧ ¬ Function.Injective wipe := by
  refine ⟨fun o v _ => ?_, fun h => ?_, fun h => ?_⟩
  · change _ = _; cases o <;> simp [wipe]
  · have k := h (fun x => if x.2 = true then 1 else 0) (by change _ = _; simp)
    change _ = _ at k; simp at k
  · have := @h (fun x => if x.2 then 1 else -1) 0 (by funext x; simp [wipe]); have := congrFun this (true, true); simp at this
/-! A1, `no_contact` without "one-to-one": the contact copies the first bit onto the device and clears the rest. -/
def copyClear (z : (Bool × Bool) × (Bool × Bool)) : (Bool × Bool) × (Bool × Bool) := ((z.1.1, true), (z.2.1, z.1.1))
theorem copying_allowed : (∀ f ∈ Contacts.square, ∀ g ∈ Contacts.square, ∀ y, (fun x => f (copyClear (x, y)).1 * g (copyClear (x, y)).2) ∈ Contacts.square) ∧
    (∀ f ∈ Contacts.square, ∀ g ∈ Contacts.square, ∀ x, (fun y => f (copyClear (x, y)).1 * g (copyClear (x, y)).2) ∈ Contacts.square) ∧
    ¬ ∃ φ ψ : Bool × Bool → Bool × Bool, (∀ x y, copyClear (x, y) = (φ x, ψ y)) ∨ ∀ x y, copyClear (x, y) = (ψ y, φ x) := by
  refine ⟨fun f _ g _ y => by change _ = _; simp only [copyClear], fun f _ g _ x => by change _ = _; simp only [copyClear], ?_⟩
  rintro ⟨φ, ψ, h | h⟩
  · have a := congrArg Prod.snd (h (true, true) (true, true)); have b := congrArg Prod.snd (h (false, true) (true, true))
    have := a.trans b.symm; simp [copyClear] at this
  · have a := congrArg Prod.fst (h (true, true) (true, true)); have b := congrArg Prod.fst (h (false, true) (true, true))
    have := a.trans b.symm; simp [copyClear] at this
/-! A2, `common_source` bounds n copies by the best test of ONE copy's contents, not by the best PLAN. Two bits, each reading clears the other.
No plan on one body tells {00, 11} from {01, 10}; two bodies with the same contents, each read once, tell them apart for sure. -/
def both (l : List (Bool × Bool)) : ℝ := match l with | [x, y] => if e2 true x = e2 false y then 1 else 0 | _ => 0
theorem common_source_amplifies :
    (∀ f, Plan e2 T2 f → (f (false, false) + f (true, true)) / 2 = (f (false, true) + f (true, false)) / 2) ∧
    (both (List.replicate 2 (false, false)) + both (List.replicate 2 (true, true))) / 2 = 1 ∧
    (both (List.replicate 2 (false, true)) + both (List.replicate 2 (true, false))) / 2 = 0 := by
  refine ⟨fun f h => by rw [forgetting_hides h], ?_, ?_⟩ <;> simp [both, e2, List.replicate]
/-! A2, `closed_triangle`: positivity is needed only for numbers that can be shown (so spreads over endless contents are covered). -/
theorem closed_triangle' {X I : Type} (e : I → X → Bool) (T : I → X → X) [FiniteDimensional ℝ (V e T)] (onto : ∀ i, Function.Surjective (T i))
    (p p' : Bool → (X → ℝ) →ₗ[ℝ] ℝ) (pos : ∀ b, ∀ f ∈ V e T, (∀ x, 0 ≤ f x) → 0 ≤ p b f) (pos' : ∀ b, ∀ f ∈ V e T, (∀ x, 0 ≤ f x) → 0 ≤ p' b f)
    (alike : ∀ f, Plan e T f → p true f + p false f = p' true f + p' false f) (m k : I) :
    Dc e p k ≤ Dc e p m + Dc e p' k + Dc e p' m := by
  have all : ∀ f ∈ V e T, p true f + p false f = p' true f + p' false f := fun f hf => by
    induction hf using Submodule.span_induction with
    | mem f h => exact alike f h
    | zero => simp
    | add f g _ _ hf hg => simp only [map_add]; linarith
    | smul a f _ hf => simp only [map_smul, smul_eq_mul, ← mul_add, hf]
  let n : I → Bool → X → ℝ := fun i b x => if e i x = b then 1 else 0
  have A : ∀ (i : I) (b : Bool), n i b ∈ V e T := fun i b => plan_mem e T (.step i b _ .one)
  let d : X → ℝ := (fun x => n m true x * n k false x) + fun x => n m false x * n k true x
  have dV : d ∈ V e T := (V e T).add_mem (products e T onto (A m true) (A k false)) (products e T onto (A m false) (A k true))
  have c := all _ dV
  have mono : ∀ b f g, f ∈ V e T → g ∈ V e T → (∀ x, f x ≤ g x) → p b f ≤ p b g := fun b f g hf hg h => by
    have := pos b (g - f) ((V e T).sub_mem hg hf) fun x => sub_nonneg.2 (h x); rw [map_sub] at this; linarith
  have mono' : ∀ b f g, f ∈ V e T → g ∈ V e T → (∀ x, f x ≤ g x) → p' b f ≤ p' b g := fun b f g hf hg h => by
    have := pos' b (g - f) ((V e T).sub_mem hg hf) fun x => sub_nonneg.2 (h x); rw [map_sub] at this; linarith
  have a1 : p true (n k false) ≤ p true (n m false) + p true d := by
    rw [← map_add]; refine mono _ _ _ (A k false) ((V e T).add_mem (A m false) dV) ?_; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  have a2 : p false (n k true) ≤ p false (n m true) + p false d := by
    rw [← map_add]; refine mono _ _ _ (A k true) ((V e T).add_mem (A m true) dV) ?_; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  have a3 : p' true d ≤ p' true (n k false) + p' true (n m false) := by
    rw [← map_add]; refine mono' _ _ _ dV ((V e T).add_mem (A k false) (A m false)) ?_; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  have a4 : p' false d ≤ p' false (n k true) + p' false (n m true) := by
    rw [← map_add]; refine mono' _ _ _ dV ((V e T).add_mem (A k true) (A m true)) ?_; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  simp only [Dc]; change p true (n k false) + p false (n k true) ≤ (p true (n m false) + p false (n m true)) + (p' true (n k false) + p' false (n k true)) + (p' true (n m false) + p' false (n m true))
  linarith
/-! B1, `only_opposites` without "every look turns over": four points on a ring, J = opposite, look = "even place". Alike spreads then differ in what opposites DON'T share. -/
def Ring : Subgroup (Equiv.Perm (Fin 4)) where
  carrier := {g | ∀ x, g (x + 2) = g x + 2}
  mul_mem' {a b} ha hb x := by simp only [Set.mem_ofPred_eq, Equiv.Perm.mul_apply] at *; rw [hb, ha]
  one_mem' x := rfl
  inv_mem' {a} ha x := by rw [Equiv.Perm.inv_eq_iff_eq, ha]; simp
instance : DecidablePred (· ∈ Ring) := fun g => inferInstanceAs (Decidable (∀ x, g (x + 2) = g x + 2))
theorem look_must_turn_over : (∀ u v v' : Fin 4, v ≠ u → v ≠ u + 2 → v' ≠ u → v' ≠ u + 2 → ∃ g : Ring, g • u = u ∧ g • v = v') ∧
    (∀ u a : Fin 4, ∃ g : Ring, g • u = a) ∧ ∃ q δ : Fin 4 → ℤ, (∃ a b, q a ≠ q b) ∧ ∑ w, δ w = 0 ∧ (∀ g : Ring, ∑ w, δ w * q (g • w) = 0) ∧ ∃ u, δ u ≠ δ (u + 2) := by
  refine ⟨by decide, by decide, fun x => if x = 0 ∨ x = 2 then 1 else 0, fun x => if x = 0 then 1 else if x = 2 then -1 else 0, by decide, by decide, by decide, by decide⟩
/-! A1: the first test and the limit ½ joined (the report's sentence uses both). -/
theorem first_test_half {X : Type*} [Fintype X] [DecidableEq X] {Q : Type*} (V : Submodule ℝ (X → ℝ)) (one : (1 : X → ℝ) ∈ V) (a : Q → X → Bool) (M : Q → Matrix X X ℝ)
    (p0 : ∀ q x y, 0 ≤ M q x y) (p1 : ∀ q x, ∑ y, M q x y = 1) (calm : ∀ q x, 1/2 < M q x x)
    (cl : ∀ q o, ∀ v ∈ V, (fun x => (if a q x = o then 1 else 0) * ∑ y, M q x y * v y) ∈ V) (rep : ∀ q x y, M q x y ≠ 0 → a q y = a q x)
    (μ : X → ℝ) (pos : ∀ x, 0 ≤ μ x) (still : ∀ q, ∀ v ∈ V, ∑ x, μ x * ∑ y, M q x y * v y = ∑ x, μ x * v x) (q m k : Q) :
    (∑ x, μ x * ∑ y, M q x y * (if a q x = a k y then 0 else 1)) ≤ (∑ x, μ x * ∑ y, M q x y * (if a q x = a m y then 0 else 1)) + ∑ x, μ x * ∑ y, M m x y * (if a m x = a k y then 0 else 1) :=
  Alike.first_test V one a M (fun q v _ h => Devices.half (M q) 1 (p0 q) (p1 q) (fun x => calm q x) (h.trans (by funext x; simp))) cl rep μ pos still q m k
end LX
#print axioms LX.wiping_protects
#print axioms LX.copying_allowed
#print axioms LX.common_source_amplifies
#print axioms LX.closed_triangle'
#print axioms LX.look_must_turn_over
#print axioms LX.first_test_half
