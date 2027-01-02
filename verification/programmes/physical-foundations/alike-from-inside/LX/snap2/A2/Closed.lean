import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
/-! A CLOSED WORLD WITH DEFINITE ANSWERS HIDES NOTHING BUT TWINS.
X: all contents of everything that remains (bodies, devices, records, surroundings); any set, finite or not.
Act i: shows the answer `e i x`, fixed by the contents, and carries x to `T i x`.
The answer can be looked at and remembered WITHOUT changing anything in X ("passive notes"); this is an assumption about the notes.
`Plan f`: f is the indicator "this fixed sequence of acts shows this fixed row of answers"; plans that decide as they go have the same chances. -/
open Submodule
variable {X I R : Type} [DecidableEq R] (e : I → X → R) (T : I → X → X)
inductive Plan : (X → ℝ) → Prop
  | one : Plan fun _ => 1
  | step (i : I) (r : R) (f : X → ℝ) : Plan f → Plan fun x => if e i x = r then f (T i x) else 0
/-- V: all numbers that plans can show (weighted sums included). -/
def V : Submodule ℝ (X → ℝ) := span ℝ {f | Plan e T f}
theorem plan_mem {f} (h : Plan e T f) : f ∈ V e T := subset_span h
theorem seen_then {f} (i : I) (r : R) (h : f ∈ V e T) : (fun x => if e i x = r then f (T i x) else 0) ∈ V e T := by
  induction h using span_induction with
  | mem f h => exact plan_mem e T (.step i r f h)
  | zero => convert (V e T).zero_mem using 1; funext x; simp
  | add f g _ _ hf hg =>
    convert (V e T).add_mem hf hg using 1; funext x; by_cases c : e i x = r <;> simp [c]
  | smul a f _ hf =>
    convert (V e T).smul_mem a hf using 1; funext x; by_cases c : e i x = r <;> simp [c]
theorem after [Fintype R] {f} (i : I) (h : f ∈ V e T) : (fun x => f (T i x)) ∈ V e T := by
  have : (fun x => f (T i x)) = ∑ r : R, fun x => if e i x = r then f (T i x) else 0 := by
    funext x; simp
  rw [this]; exact (V e T).sum_mem fun r _ => seen_then e T i r h
/-- Every number that can be shown before the act can still be shown after it. -/
theorem nothing_lost [Fintype R] [FiniteDimensional ℝ (V e T)] (i : I) (onto : Function.Surjective (T i)) {g} (hg : g ∈ V e T) :
    ∃ f ∈ V e T, ∀ x, f (T i x) = g x := by
  let U : V e T →ₗ[ℝ] V e T :=
    { toFun := fun f => ⟨fun x => f.1 (T i x), after e T i f.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have inj : Function.Injective U := fun f g h => by
    apply Subtype.ext; funext x; obtain ⟨y, rfl⟩ := onto x
    exact congrFun (congrArg Subtype.val h) y
  obtain ⟨f, hf⟩ := LinearMap.injective_iff_surjective.1 inj ⟨g, hg⟩
  exact ⟨f.1, f.2, fun x => congrFun (congrArg Subtype.val hf) x⟩
/-- **No erasure, without any assumption on notes, looks or answers.** W: any finite-dimensional space of numbers that can be shown,
with "first act, then look" allowed. Waves as contents with their quantum chances are included. -/
theorem no_erasure_general (W : Submodule ℝ (X → ℝ)) [FiniteDimensional ℝ W] (t : X → X) (onto : Function.Surjective t)
    (stable : ∀ f ∈ W, (fun x => f (t x)) ∈ W) (μ ν : (X → ℝ) →ₗ[ℝ] ℝ)
    (h : ∀ f ∈ W, μ (fun x => f (t x)) = ν (fun x => f (t x))) : ∀ g ∈ W, μ g = ν g := by
  let U : W →ₗ[ℝ] W :=
    { toFun := fun f => ⟨fun x => f.1 (t x), stable f.1 f.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have inj : Function.Injective U := fun f g h => by
    apply Subtype.ext; funext x; obtain ⟨y, rfl⟩ := onto x
    exact congrFun (congrArg Subtype.val h) y
  intro g hg; obtain ⟨f, hf⟩ := LinearMap.injective_iff_surjective.1 inj ⟨g, hg⟩
  have := h f.1 f.2; rwa [show (fun x => f.1 (t x)) = g from congrArg Subtype.val hf] at this
/-- **No erasure.** If two spreads (any linear averages) agree in all plans after an act, they already agreed before it. -/
theorem no_erasure [Fintype R] [FiniteDimensional ℝ (V e T)] (i : I) (onto : Function.Surjective (T i)) (μ ν : (X → ℝ) →ₗ[ℝ] ℝ)
    (h : ∀ f, Plan e T f → μ (fun x => f (T i x)) = ν (fun x => f (T i x))) : ∀ g, Plan e T g → μ g = ν g := by
  have all : ∀ f ∈ V e T, μ (fun x => f (T i x)) = ν (fun x => f (T i x)) := fun f hf => by
    induction hf using span_induction with
    | mem f p => exact h f p
    | zero => exact (map_zero μ).trans (map_zero ν).symm
    | add f g _ _ hf hg => exact (map_add μ _ _).trans ((congrArg₂ _ hf hg).trans (map_add ν _ _).symm)
    | smul a f _ hf => exact (map_smul μ a _).trans ((congrArg _ hf).trans (map_smul ν a _).symm)
  intro g pg; obtain ⟨f, hf, q⟩ := nothing_lost e T i onto (plan_mem e T pg)
  have := all f hf; rwa [show (fun x => f (T i x)) = g from funext q] at this
/-- The product of two showable numbers is showable: accessible counts are as rich as an ordinary (classical) description. -/
theorem products [Fintype R] [FiniteDimensional ℝ (V e T)] (onto : ∀ i, Function.Surjective (T i)) {f g}
    (hf : f ∈ V e T) (hg : g ∈ V e T) : (fun x => f x * g x) ∈ V e T := by
  have key : ∀ p, Plan e T p → ∀ g ∈ V e T, (fun x => p x * g x) ∈ V e T := by
    intro p hp; induction hp with
    | one => intro g hg; simpa using hg
    | step i r p _ ih =>
      intro g hg; obtain ⟨f, hf, q⟩ := nothing_lost e T i (onto i) hg
      convert seen_then e T i r (ih f hf) using 1; funext x
      by_cases c : e i x = r <;> simp [c, q]
  induction hf using span_induction with
  | mem f h => exact key f h g hg
  | zero => convert (V e T).zero_mem using 1; funext x; simp
  | add a b _ _ ha hb => convert (V e T).add_mem ha hb using 1; funext x; simp [add_mul]
  | smul c a _ ha => convert (V e T).smul_mem c ha using 1; funext x; simp [mul_assoc]
/-- x and y are twins: no plan tells them apart. -/
def Twins (x y : X) : Prop := ∀ f, Plan e T f → f x = f y
theorem zero_one {f} (h : Plan e T f) (x : X) : f x = 0 ∨ f x = 1 := by
  induction h generalizing x with
  | one => exact .inr rfl
  | step i r f _ ih => by_cases c : e i x = r <;> simp [c, ih]
open Classical in
/-- **Only twins.** Closed world, definite answers, every act reaches all contents, finitely many independent accessible numbers.
Then two spreads that no plan tells apart give the same weight to every class of twins: no genuine likeness. -/
theorem only_twins [Fintype R] [fd : FiniteDimensional ℝ (V e T)] (onto : ∀ i, Function.Surjective (T i)) (μ ν : (X → ℝ) →ₗ[ℝ] ℝ)
    (alike : ∀ f, Plan e T f → μ f = ν f) (x : X) :
    μ (fun y => if Twins e T x y then 1 else 0) = ν (fun y => if Twins e T x y then 1 else 0) := by
  have all : ∀ f ∈ V e T, μ f = ν f := fun f hf => by
    induction hf using span_induction with
    | mem f p => exact alike f p
    | zero => rw [map_zero, map_zero]
    | add f g _ _ hf hg => rw [map_add, map_add, hf, hg]
    | smul a f _ hf => rw [map_smul, map_smul, hf]
  apply all
  obtain ⟨s, hs, sp⟩ := (fg_span_iff_fg_span_finset_subset {f | Plan e T f}).1 ((fg_iff_finiteDimensional (V e T)).2 fd)
  have one : (fun _ : X => (1 : ℝ)) ∈ V e T := plan_mem e T .one
  let u : (X → ℝ) → X → ℝ := fun f y => 1 - (f y - f x) * (f y - f x)
  have hu : ∀ f ∈ s, u f ∈ V e T := fun f hf => by
    have d : (fun y => f y - f x) ∈ V e T := by
      convert (V e T).sub_mem (plan_mem e T (hs hf)) ((V e T).smul_mem (f x) one) using 1; funext y; simp
    exact (V e T).sub_mem one (products e T onto d d)
  have hp : (fun y => ∏ f ∈ s, u f y) ∈ V e T := by
    have : ∀ t : Finset (X → ℝ), t ⊆ s → (fun y => ∏ f ∈ t, u f y) ∈ V e T := by
      intro t; induction t using Finset.induction_on with
      | empty => intro _; simpa using one
      | insert a t ha ih =>
        intro h; convert products e T onto (hu a (h (by simp))) (ih fun z hz => h (by simp [hz])) using 1
        funext y; rw [Finset.prod_insert ha]
    exact this s (Finset.Subset.refl s)
  convert hp using 1; funext y
  by_cases tw : Twins e T x y
  · rw [if_pos tw]; symm; apply Finset.prod_eq_one; intro f hf; simp [u, tw f (hs hf)]
  · rw [if_neg tw]; symm
    have : ∃ f ∈ s, f y ≠ f x := by
      by_contra c; push Not at c; apply tw; intro f pf
      have m : f ∈ span ℝ (s : Set (X → ℝ)) := sp ▸ subset_span pf
      clear pf
      induction m using span_induction with
      | mem f h => exact (c f h).symm
      | zero => rfl
      | add a b _ _ ha hb => simp only [Pi.add_apply, ha, hb]
      | smul r a _ ha => simp only [Pi.smul_apply, ha]
    obtain ⟨f, hf, ne⟩ := this
    apply Finset.prod_eq_zero hf
    rcases zero_one e T (hs hf) x with a | a <;> rcases zero_one e T (hs hf) y with b | b <;> simp_all [u]
open Classical in
/-- For finitely many contents nothing need be assumed about the accessible numbers. -/
theorem only_twins_finite [Fintype R] [Finite X] (onto : ∀ i, Function.Surjective (T i)) (μ ν : (X → ℝ) →ₗ[ℝ] ℝ)
    (alike : ∀ f, Plan e T f → μ f = ν f) (x : X) :
    μ (fun y => if Twins e T x y then 1 else 0) = ν (fun y => if Twins e T x y then 1 else 0) :=
  only_twins e T onto μ ν alike x

/-! ONE BODY IN SUCH A WORLD.  x: contents of the body AND of all devices used later. p true, p false: the spread of x after a first
reading q (or m), split by its answer; what was lost with the first device doesn't matter. Acts m and k are later readings. -/
/-- chance that the next reading j answers differently from the recorded first answer -/
def Dc (e : I → X → Bool) (p : Bool → (X → ℝ) →ₗ[ℝ] ℝ) (j : I) : ℝ :=
  p true (fun x => if e j x = false then 1 else 0) + p false (fun x => if e j x = true then 1 else 0)
/-- **Hiding from people who keep what they use is impossible.** If the spreads after an unused q and after an unused m are alike in all
plans on the body and the later devices, then the counts obey the triangle rule (up to the repeat error of m).
Positivity on all functions restricts this version to spreads on finitely many contents; `keepers` in ../AX/Joint.lean asks it on V only. -/
theorem closed_triangle (e : I → X → Bool) (T : I → X → X) [FiniteDimensional ℝ (V e T)] (onto : ∀ i, Function.Surjective (T i))
    (p p' : Bool → (X → ℝ) →ₗ[ℝ] ℝ) (pos : ∀ b f, (∀ x, 0 ≤ f x) → 0 ≤ p b f) (pos' : ∀ b f, (∀ x, 0 ≤ f x) → 0 ≤ p' b f)
    (alike : ∀ f, Plan e T f → p true f + p false f = p' true f + p' false f) (m k : I) :
    Dc e p k ≤ Dc e p m + Dc e p' k + Dc e p' m := by
  have all : ∀ f ∈ V e T, p true f + p false f = p' true f + p' false f := fun f hf => by
    induction hf using span_induction with
    | mem f h => exact alike f h
    | zero => simp
    | add f g _ _ hf hg => simp only [map_add]; linarith
    | smul a f _ hf => simp only [map_smul, smul_eq_mul, ← mul_add, hf]
  have A : ∀ (i : I) (b : Bool), (fun x => if e i x = b then (1 : ℝ) else 0) ∈ V e T := fun i b => plan_mem e T (.step i b _ .one)
  have c := all _ ((V e T).add_mem (products e T onto (A m true) (A k false)) (products e T onto (A m false) (A k true)))
  have mono : ∀ b f g, (∀ x, f x ≤ g x) → p b f ≤ p b g := fun b f g h => by
    have := pos b (g - f) fun x => sub_nonneg.2 (h x); rw [map_sub] at this; linarith
  have mono' : ∀ b f g, (∀ x, f x ≤ g x) → p' b f ≤ p' b g := fun b f g h => by
    have := pos' b (g - f) fun x => sub_nonneg.2 (h x); rw [map_sub] at this; linarith
  let d : X → ℝ := (fun x => (if e m x = true then (1 : ℝ) else 0) * if e k x = false then 1 else 0) + fun x => (if e m x = false then (1 : ℝ) else 0) * if e k x = true then 1 else 0
  have c : p true d + p false d = p' true d + p' false d := c
  let n : I → Bool → X → ℝ := fun i b x => if e i x = b then 1 else 0
  have a1 : p true (n k false) ≤ p true (n m false) + p true d := by
    rw [← map_add]; apply mono; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  have a2 : p false (n k true) ≤ p false (n m true) + p false d := by
    rw [← map_add]; apply mono; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  have a3 : p' true d ≤ p' true (n k false) + p' true (n m false) := by
    rw [← map_add]; apply mono'; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  have a4 : p' false d ≤ p' false (n k true) + p' false (n m true) := by
    rw [← map_add]; apply mono'; intro x; simp only [n, d, Pi.add_apply]; cases e m x <;> cases e k x <;> norm_num
  simp only [Dc]; change p true (n k false) + p false (n k true) ≤ (p true (n m false) + p false (n m true)) + (p' true (n k false) + p' false (n k true)) + (p' true (n m false) + p' false (n m true))
  linarith

/-! COUNTER-WORLD: two bits, definite answers, finitely many contents, but each reading clears the other bit (not onto). -/
def e2 (i : Bool) (x : Bool × Bool) : Bool := if i then x.1 else x.2
def T2 (i : Bool) (x : Bool × Bool) : Bool × Bool := if i then (x.1, false) else (false, x.2)
theorem forgetting_hides {f} (h : Plan e2 T2 f) : f (false, false) + f (true, true) = f (false, true) + f (true, false) := by
  cases h with
  | one => rfl
  | step i r f _ => cases i <;> cases r <;> simp [e2, T2]
theorem forgetting_no_twins : ∀ x y, Twins e2 T2 x y → x = y := by
  intro ⟨a, b⟩ ⟨c, d⟩ h
  have p := h _ (.step true true _ .one); have q := h _ (.step false true _ .one)
  revert p q; cases a <;> cases b <;> cases c <;> cases d <;> simp [e2]
#print axioms no_erasure_general
#print axioms no_erasure
#print axioms products
#print axioms only_twins
#print axioms only_twins_finite
#print axioms closed_triangle
#print axioms forgetting_hides
#print axioms forgetting_no_twins
