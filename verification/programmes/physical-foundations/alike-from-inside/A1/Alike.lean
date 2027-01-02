import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Matrix.Gershgorin
import Mathlib.Analysis.Normed.Ring.Units
/-! A1.  Likeness of spreads as linear algebra.  X: contents (finite where said).  V: functions of the contents spanned by the chances of all admitted plans.
Spreads and differences of spreads are functions δ : X → ℝ; `Unseen V δ`: no admitted plan sees the difference. -/
open Finset BigOperators
namespace Alike
variable {X Y Z : Type*} [Fintype X] [Fintype Y] [Fintype Z]
def pair (δ f : X → ℝ) : ℝ := ∑ x, δ x * f x
def Unseen (V : Submodule ℝ (X → ℝ)) (δ : X → ℝ) : Prop := ∀ f ∈ V, pair δ f = 0

/-- a function that every unseen difference leaves alone belongs to V -/
theorem mem_of_unseen (V : Submodule ℝ (X → ℝ)) (f : X → ℝ) (h : ∀ δ, Unseen V δ → pair δ f = 0) : f ∈ V := by
  classical
  by_contra c
  obtain ⟨φ, hφ, h0⟩ := Submodule.exists_le_ker_of_notMem c
  let δ : X → ℝ := fun x => φ (Pi.single x 1)
  have key : ∀ g : X → ℝ, pair δ g = φ g := by
    intro g
    have : g = ∑ x, g x • (Pi.single x (1:ℝ) : X → ℝ) := by
      funext y; simp [Finset.sum_apply, Pi.single_apply]
    conv_rhs => rw [this]
    rw [map_sum]; simp [pair, δ, mul_comm]
  exact hφ ((key f).symm.trans (h δ fun g hg => by rw [key]; exact h0 hg))

/-- **Survival.**  J: what is done to spreads (time, a reading with its answer, adding a helper, joining, storing), J': the same for functions, V, W: admitted functions before and after.
Every unseen difference stays unseen ⟺ every later count, read back to the start, was admitted at the start. -/
theorem survives_iff (V : Submodule ℝ (X → ℝ)) (W : Submodule ℝ (Z → ℝ)) (J : (X → ℝ) → (Z → ℝ)) (J' : (Z → ℝ) → (X → ℝ)) (adj : ∀ δ g, pair (J δ) g = pair δ (J' g)) :
    (∀ δ, Unseen V δ → Unseen W (J δ)) ↔ ∀ g ∈ W, J' g ∈ V :=
  ⟨fun h g hg => mem_of_unseen V _ fun δ hδ => by rw [← adj]; exact h δ hδ g hg, fun h δ hδ g hg => by rw [adj]; exact hδ _ (h g hg)⟩

/-! ### Two bodies -/
def prod (f : X → ℝ) (g : Y → ℝ) : X × Y → ℝ := fun p => f p.1 * g p.2
/-- what tables of separate answers can tell -/
def Tab (V : Submodule ℝ (X → ℝ)) (W : Submodule ℝ (Y → ℝ)) : Submodule ℝ (X × Y → ℝ) := Submodule.span ℝ {h | ∃ f ∈ V, ∃ g ∈ W, h = prod f g}
omit [Fintype Y] in
theorem slices_tab (V : Submodule ℝ (X → ℝ)) (W : Submodule ℝ (Y → ℝ)) (h : X × Y → ℝ) (h1 : ∀ y, (fun x => h (x, y)) ∈ V) (h2 : ∀ x, (fun y => h (x, y)) ∈ W) : h ∈ Tab V W := by
  classical
  obtain ⟨φ, hφ⟩ := V.subtype.exists_leftInverse_of_injective (by simp)
  let b := Module.finBasis ℝ V
  let c : Fin (Module.finrank ℝ V) → Y → ℝ := fun i y => b.repr (φ fun x => h (x, y)) i
  have e : h = ∑ i, prod (b i : X → ℝ) (c i) := by
    funext p; obtain ⟨x, y⟩ := p
    have a : φ (fun x => h (x, y)) = ⟨_, h1 y⟩ := by simpa using LinearMap.congr_fun hφ ⟨_, h1 y⟩
    have r := congrArg (fun v : V => (v : X → ℝ) x) (b.sum_repr (φ fun x => h (x, y)))
    simp only [a] at r
    simp only [Finset.sum_apply, prod, c, a]
    rw [← r]; simp only [Submodule.coe_sum, Submodule.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  rw [e]
  refine Submodule.sum_mem _ fun i _ => Submodule.subset_span ⟨b i, (b i).2, c i, ?_, rfl⟩
  have : c i = ∑ x, (b.repr (φ (Pi.single x 1)) i) • (fun y => h (x, y)) := by
    funext y
    have s : (fun x => h (x, y)) = ∑ x, h (x, y) • (Pi.single x (1:ℝ) : X → ℝ) := by funext z; simp [Finset.sum_apply, Pi.single_apply]
    simp only [c]; rw [s]; simp only [map_sum, map_smul, Finsupp.coe_finsetSum, Finsupp.coe_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]; exact Finset.sum_congr rfl fun x _ => mul_comm _ _
  rw [this]; exact Submodule.sum_mem _ fun x _ => Submodule.smul_mem _ _ (h2 x)
/-- a body's difference δ beside a helper with contents y, and the other way round -/
def beside [DecidableEq Y] (δ : X → ℝ) (y : Y) : X × Y → ℝ := fun p => δ p.1 * if p.2 = y then 1 else 0
def beside' [DecidableEq X] (x : X) (δ : Y → ℝ) : X × Y → ℝ := fun p => (if p.1 = x then 1 else 0) * δ p.2
/-- **Congruence ⟺ tables.**  U: what joint plans on two bodies can tell.  Differences unseen on one body stay unseen beside every content of the other, on both sides, exactly if U tells nothing that tables of separate answers don't tell. -/
theorem congruence_iff [DecidableEq X] [DecidableEq Y] (V : Submodule ℝ (X → ℝ)) (W : Submodule ℝ (Y → ℝ)) (U : Submodule ℝ (X × Y → ℝ)) :
    ((∀ δ, Unseen V δ → ∀ y, Unseen U (beside δ y)) ∧ (∀ δ, Unseen W δ → ∀ x, Unseen U (beside' x δ))) ↔ U ≤ Tab V W := by
  have a1 : ∀ (δ : X → ℝ) (y : Y) (h : X × Y → ℝ), pair (beside δ y) h = pair δ fun x => h (x, y) := by
    intro δ y h; simp [pair, beside, Fintype.sum_prod_type]
  have a2 : ∀ (δ : Y → ℝ) (x : X) (h : X × Y → ℝ), pair (beside' x δ) h = pair δ fun y => h (x, y) := by
    intro δ x h; simp [pair, beside', Fintype.sum_prod_type]
  constructor
  · rintro ⟨h1, h2⟩ u hu
    exact slices_tab V W u (fun y => mem_of_unseen V _ fun δ hδ => by rw [← a1]; exact h1 δ hδ y u hu) (fun x => mem_of_unseen W _ fun δ hδ => by rw [← a2]; exact h2 δ hδ x u hu)
  · intro h; constructor
    · intro δ hδ y u hu; rw [a1]
      have := h hu; clear hu
      induction this using Submodule.span_induction with
      | mem _ m => obtain ⟨f, hf, g, _, rfl⟩ := m; have := hδ (g y • f) (V.smul_mem _ hf); simpa [pair, prod, mul_comm] using this
      | zero => simp [pair]
      | add _ _ _ _ p q => simp only [pair, Pi.add_apply, mul_add, Finset.sum_add_distrib] at p q ⊢; rw [p, q, add_zero]
      | smul c _ _ p => simp only [pair, Pi.smul_apply, smul_eq_mul] at p ⊢; rw [Finset.sum_congr rfl fun x _ => mul_left_comm (δ x) c _, ← Finset.mul_sum, p, mul_zero]
    · intro δ hδ x u hu; rw [a2]
      have := h hu; clear hu
      induction this using Submodule.span_induction with
      | mem _ m => obtain ⟨f, _, g, hg, rfl⟩ := m; have := hδ (f x • g) (W.smul_mem _ hg); simpa [pair, prod, mul_comm] using this
      | zero => simp [pair]
      | add _ _ _ _ p q => simp only [pair, Pi.add_apply, mul_add, Finset.sum_add_distrib] at p q ⊢; rw [p, q, add_zero]
      | smul c _ _ p => simp only [pair, Pi.smul_apply, smul_eq_mul] at p ⊢; rw [Finset.sum_congr rfl fun y _ => mul_left_comm (δ y) c _, ← Finset.mul_sum, p, mul_zero]
omit [Fintype X] in
/-- **Pairs suffice.**  An act on two bodies that keeps tables of separate answers keeps them beside any bystanders (contents S of any kind, described by any functions B): so the test on pairs settles every network of pair contacts. -/
theorem pairs_suffice {S : Type*} (V : Submodule ℝ (X → ℝ)) (T : (X × X → ℝ) →ₗ[ℝ] (X × X → ℝ)) (hT : ∀ f ∈ V, ∀ g ∈ V, T (prod f g) ∈ Tab V V) (B : Submodule ℝ (S → ℝ))
    (F : (X × X) × S → ℝ) (hF : F ∈ Submodule.span ℝ {h | ∃ f ∈ V, ∃ g ∈ V, ∃ b ∈ B, h = prod (prod f g) b}) :
    (fun p => T (fun q => F (q, p.2)) p.1) ∈ Submodule.span ℝ {h : (X × X) × S → ℝ | ∃ f ∈ V, ∃ g ∈ V, ∃ b ∈ B, h = prod (prod f g) b} := by
  induction hF using Submodule.span_induction with
  | mem _ m =>
    obtain ⟨f, hf, g, hg, b, hb, rfl⟩ := m
    have e : (fun p : (X × X) × S => T (fun q => prod (prod f g) b (q, p.2)) p.1) = prod (T (prod f g)) b := by
      funext p
      have : (fun q => prod (prod f g) b (q, p.2)) = b p.2 • prod f g := by funext q; simp [prod, mul_comm]
      rw [this, map_smul]; simp [prod, mul_comm]
    rw [e]; have t := hT f hf g hg; generalize T (prod f g) = t' at t
    induction t using Submodule.span_induction with
    | mem _ m => obtain ⟨f', hf', g', hg', rfl⟩ := m; exact Submodule.subset_span ⟨f', hf', g', hg', b, hb, rfl⟩
    | zero => convert Submodule.zero_mem _ using 1; funext p; simp [prod]
    | add a c _ _ p q => convert Submodule.add_mem _ p q using 1; funext p; simp [prod, add_mul]
    | smul r a _ p => convert Submodule.smul_mem _ r p using 1; funext p; simp [prod, mul_assoc]
  | zero => convert Submodule.zero_mem _ using 1; funext p; exact congrFun (map_zero T) p.1
  | add a c _ _ p q => convert Submodule.add_mem _ p q using 1; funext p; exact congrFun (map_add T (fun q => a (q, p.2)) (fun q => c (q, p.2))) p.1
  | smul r a _ p => convert Submodule.smul_mem _ r p using 1; funext p; exact congrFun (map_smul T r (fun q => a (q, p.2))) p.1

/-! ### Ordinary facts -/
/-- f is ordinary: the joint count "f, and then an undisturbed plan" is a weighted sum of admitted counts.  That a plan learns f without a trace isn't claimed. -/
def Ordinary (V : Submodule ℝ (X → ℝ)) (f : X → ℝ) : Prop := ∀ v ∈ V, f * v ∈ V
omit [Fintype X] in
/-- contents are alike: no admitted plan tells them apart -/
def AlikeC (V : Submodule ℝ (X → ℝ)) (x y : X) : Prop := ∀ v ∈ V, v x = v y
/-- **Lumping.**  If ordinary facts tell apart whatever can be told apart, then V is everything that respects the lumps: two spreads are alike exactly if they give every lump the same weight.  No genuine likeness, and the classes form a simplex. -/
theorem lumping [DecidableEq X] (V : Submodule ℝ (X → ℝ)) (one : (1 : X → ℝ) ∈ V) (sep : ∀ x y, ¬ AlikeC V x y → ∃ f, Ordinary V f ∧ f x ≠ f y) (g : X → ℝ) (hg : ∀ x y, AlikeC V x y → g x = g y) : g ∈ V := by
  classical
  -- ordinary facts are closed under products, sums, multiples
  have omul : ∀ s : Finset X, ∀ F : X → X → ℝ, (∀ y ∈ s, Ordinary V (F y)) → (∏ y ∈ s, F y) ∈ V := by
    intro s; induction s using Finset.induction_on with
    | empty => intro F _; simpa using one
    | insert a s ha ih => intro F h; rw [Finset.prod_insert ha]; exact h a (by simp) _ (ih F fun y hy => h y (by simp [hy]))
  have ind : ∀ x, ∃ d ∈ V, d x = 1 ∧ (∀ y, ¬ AlikeC V x y → d y = 0) := by
    intro x
    choose! f hf using fun y (h : ¬ AlikeC V x y) => sep x y h
    let s := univ.filter fun y => ¬ AlikeC V x y
    let F : X → X → ℝ := fun y z => (f y z - f y y) / (f y x - f y y)
    refine ⟨∏ y ∈ s, F y, omul s F ?_, ?_, ?_⟩
    · intro y hy v hv
      have o := (hf y (by simpa [s] using hy)).1 v hv
      have : F y * v = (f y x - f y y)⁻¹ • (f y * v - f y y • v) := by funext z; simp [F]; ring
      rw [this]; exact V.smul_mem _ (V.sub_mem o (V.smul_mem _ hv))
    · rw [Finset.prod_apply]; refine Finset.prod_eq_one fun y hy => ?_
      exact div_self (sub_ne_zero.2 (hf y (by simpa [s] using hy)).2)
    · intro y hy; rw [Finset.prod_apply]; exact Finset.prod_eq_zero (i := y) (by simpa [s] using hy) (by simp [F])
  choose d hd d1 d0 using ind
  have rfl' : ∀ x, AlikeC V x x := fun x v _ => rfl
  have alik : ∀ x y, AlikeC V x y → d x y = 1 := fun x y h => by rw [← h _ (hd x)]; exact d1 x
  let c : X → ℝ := fun x => ∑ z, d z x
  have cpos : ∀ x, c x ≠ 0 := by
    intro x
    have v01 : ∀ z, d z x = if AlikeC V z x then 1 else 0 := fun z => by split_ifs with h; exacts [alik z x h, d0 z x h]
    have : c x = ∑ z, if AlikeC V z x then (1:ℝ) else 0 := Finset.sum_congr rfl fun z _ => v01 z
    rw [this]; refine ne_of_gt (Finset.sum_pos' (fun z _ => by split_ifs <;> norm_num) ⟨x, mem_univ x, by simp [rfl' x]⟩)
  have : g = ∑ x, (g x / c x) • d x := by
    funext y; rw [Finset.sum_apply]
    have : ∀ x, ((g x / c x) • d x) y = (g y / c y) * d x y := by
      intro x; by_cases h : AlikeC V x y
      · have : c x = c y := Finset.sum_congr rfl fun z _ => h _ (hd z)
        simp [hg x y h, this]
      · simp [d0 x y h]
    rw [Finset.sum_congr rfl fun x _ => this x, ← Finset.mul_sum]; exact (div_mul_cancel₀ _ (cpos y)).symm
  rw [this]; exact V.sum_mem fun x _ => V.smul_mem _ (hd x)

omit [Fintype X] in
/-- **Erasure.**  After a reading the contents have moved by M (chances `M x y`, dice allowed).  `w o x`: chance of the answer o at contents x; settled answers are the case 0 or 1.
Given the contents, answer and movement are independent, so that V is closed under v ↦ w_o·M v (for settled answers this is automatic: the movement may then depend on the answer).
If the movement makes no difference unseen that could be seen before (M one-to-one on V), every answer is ordinary.  V finite-dimensional, e.g. finitely many contents; no reversibility, no sharp devices.
This sharper form (one-to-one on V only, answers by chance) is due to the opponent AX. -/
theorem erasure {O : Type*} [Fintype O] (V : Submodule ℝ (X → ℝ)) [FiniteDimensional ℝ V] (w : O → X → ℝ) (tot : ∀ x, ∑ o, w o x = 1) (M : (X → ℝ) →ₗ[ℝ] (X → ℝ))
    (inj : ∀ v ∈ V, M v = 0 → v = 0) (cl : ∀ o, ∀ v ∈ V, (fun x => w o x * M v x) ∈ V) (o : O) : Ordinary V (w o) := by
  have MV : V.map M ≤ V := by
    rintro _ ⟨v, hv, rfl⟩
    have : M v = ∑ o, fun x => w o x * M v x := by funext x; simp [Finset.sum_apply, ← Finset.sum_mul, tot]
    rw [this]; exact V.sum_mem fun o _ => cl o v hv
  have i : Function.Injective (M.domRestrict V) := (injective_iff_map_eq_zero _).2 fun v h => Subtype.ext (inj v.1 v.2 h)
  have e : V.map M = V := Submodule.eq_of_le_of_finrank_eq MV (by
    rw [← LinearMap.range_domRestrict]; exact LinearMap.finrank_range_of_inj i)
  intro v hv; rw [← e] at hv; obtain ⟨u, hu, rfl⟩ := hv; exact cl o u hu
/-- **First test, for laws whose kicks make no seen difference unseen.**  Finitely many contents; three questions with settled answers `a q`; answers repeat; an unused reading of the body in spread μ is seen by no plan.
Then the chances of different answers in the three two-step runs obey the triangle rule — which 1/4, 1/4, 3/4 (directions 0°, 60°, 120°) break. -/
theorem first_test {Q : Type*} (V : Submodule ℝ (X → ℝ)) (one : (1 : X → ℝ) ∈ V) (a : Q → X → Bool) (M : Q → X → X → ℝ) (inj : ∀ q, ∀ v ∈ V, (fun x => ∑ y, M q x y * v y) = 0 → v = 0)
    (cl : ∀ q o, ∀ v ∈ V, (fun x => (if a q x = o then 1 else 0) * ∑ y, M q x y * v y) ∈ V) (rep : ∀ q x y, M q x y ≠ 0 → a q y = a q x)
    (μ : X → ℝ) (pos : ∀ x, 0 ≤ μ x) (still : ∀ q, ∀ v ∈ V, ∑ x, μ x * ∑ y, M q x y * v y = ∑ x, μ x * v x) (q m k : Q) :
    let dif := fun q m => ∑ x, μ x * ∑ y, M q x y * (if a q x = a m y then 0 else 1)
    dif q k ≤ dif q m + dif m k := by
  intro dif
  let L : Q → (X → ℝ) →ₗ[ℝ] (X → ℝ) := fun q =>
    { toFun := fun f x => ∑ y, M q x y * f y
      map_add' := by intro f g; funext x; simp [mul_add, Finset.sum_add_distrib]
      map_smul' := by intro c f; funext x; simp [Finset.mul_sum, mul_left_comm] }
  have ord : ∀ q o, Ordinary V (fun x => if a q x = o then 1 else 0) := fun q o =>
    erasure V (fun o x => if a q x = o then 1 else 0) (by simp) (L q) (fun v hv h => inj q v hv h) (cl q) o
  have inV : ∀ q m, (fun x => if a q x = a m x then (0:ℝ) else 1) ∈ V := by
    intro q m
    have h1 := ord q true _ (by simpa using ord m false _ one)
    have h2 := ord q false _ (by simpa using ord m true _ one)
    convert V.add_mem h1 h2 using 1; funext x
    simp only [Pi.add_apply, Pi.mul_apply]; cases a q x <;> cases a m x <;> simp
  have val : ∀ q m, dif q m = ∑ x, μ x * (if a q x = a m x then 0 else 1) := by
    intro q m; rw [← still q _ (inV q m)]
    refine Finset.sum_congr rfl fun x _ => congrArg _ (Finset.sum_congr rfl fun y _ => ?_)
    by_cases z : M q x y = 0
    · simp [z]
    · rw [rep q x y z]
  rw [val, val, val, ← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun x _ => ?_
  rw [← mul_add]; refine mul_le_mul_of_nonneg_left ?_ (pos x)
  cases a q x <;> cases a m x <;> cases a k x <;> norm_num
end Alike
#print axioms Alike.mem_of_unseen
#print axioms Alike.survives_iff
#print axioms Alike.slices_tab
#print axioms Alike.congruence_iff
#print axioms Alike.pairs_suffice
#print axioms Alike.lumping
#print axioms Alike.erasure
#print axioms Alike.first_test
