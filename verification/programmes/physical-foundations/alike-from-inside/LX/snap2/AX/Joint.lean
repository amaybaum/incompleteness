import Mathlib.MeasureTheory.Measure.Real
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
/-! AX. ONE STATEMENT FOR THE FOUR "NOTE, UNDO, ASK AGAIN" ARGUMENTS, and repairs. -/
open MeasureTheory
section both
variable {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
theorem tri (P : Measure Ω) [IsFiniteMeasure P] (x y z : Ω → Bool) : P.real {w | x w ≠ z w} ≤ P.real {w | x w ≠ y w} + P.real {w | y w ≠ z w} :=
  (measureReal_mono fun w (h : x w ≠ z w) => by by_cases e : x w = y w; exacts [Or.inr fun f => h (e.trans f), Or.inl e]).trans (measureReal_union_le _ _)
/-- **Both answers from one plan.** Runs P: first answer a (to q), then ONE plan that gives two answers m, k. Runs Q: first answer b (to m), then the same plan.
Nothing is said about contents, size, chance, reversibility, devices. η: how far the plan itself tells the two kinds of runs apart (by "m ≠ k"). -/
theorem both (P : Measure Ω) [IsFiniteMeasure P] (Q : Measure Ω') [IsFiniteMeasure Q] (a m k : Ω → Bool) (b m' k' : Ω' → Bool) (η : ℝ)
    (alike : P.real {w | m w ≠ k w} ≤ Q.real {w | m' w ≠ k' w} + η) :
    P.real {w | a w ≠ k w} ≤ P.real {w | a w ≠ m w} + Q.real {w | b w ≠ m' w} + Q.real {w | b w ≠ k' w} + η := by
  have h1 := tri P a m k; have h2 := tri Q m' b k'
  have e : {w | m' w ≠ b w} = {w | b w ≠ m' w} := by ext w; exact ne_comm
  rw [e] at h2; linarith
/-- **The price.** p01 …: the usual chances of change. If the two kinds of runs are alike for the plan up to η, its four counts miss the usual ones by at least the excess. -/
theorem both_price (P : Measure Ω) [IsFiniteMeasure P] (Q : Measure Ω') [IsFiniteMeasure Q] (a m k : Ω → Bool) (b m' k' : Ω' → Bool) (η p01 p02 p11 p12 : ℝ)
    (alike : P.real {w | m w ≠ k w} ≤ Q.real {w | m' w ≠ k' w} + η) :
    p02 - p01 - p12 - p11 - η ≤ |p02 - P.real {w | a w ≠ k w}| + |P.real {w | a w ≠ m w} - p01| + |Q.real {w | b w ≠ m' w} - p11| + |Q.real {w | b w ≠ k' w} - p12| := by
  have h := both P Q a m k b m' k' η alike
  have := le_abs_self (p02 - P.real {w | a w ≠ k w}); have := le_abs_self (P.real {w | a w ≠ m w} - p01)
  have := le_abs_self (Q.real {w | b w ≠ m' w} - p11); have := le_abs_self (Q.real {w | b w ≠ k' w} - p12); linarith
end both

section ordinary
variable {X I O : Type*}
/-- **Erasure, sharper.** V: finitely many independent accessible numbers, any contents. The answer may come by chance (`w o x`: chance of o), as long as, given the contents,
the movement M doesn't depend on which answer is shown. If M makes no SEEN difference unseen (one-to-one on V only), then each answer can be known without spoiling anything. -/
theorem erasure_seen [Fintype O] (V : Submodule ℝ (X → ℝ)) [FiniteDimensional ℝ V] (w : O → X → ℝ) (tot : ∀ x, ∑ o, w o x = 1) (M : (X → ℝ) →ₗ[ℝ] (X → ℝ))
    (inj : ∀ v ∈ V, M v = 0 → v = 0) (cl : ∀ o, ∀ v ∈ V, (fun x => w o x * M v x) ∈ V) (o : O) : ∀ v ∈ V, (fun x => w o x * v x) ∈ V := by
  have MV : ∀ v ∈ V, M v ∈ V := fun v hv => by
    have : M v = ∑ o, fun x => w o x * M v x := by funext x; simp [Finset.sum_apply, ← Finset.sum_mul, tot]
    rw [this]; exact V.sum_mem fun o _ => cl o v hv
  have i : Function.Injective (M.restrict MV) := (injective_iff_map_eq_zero _).2 fun v h => Subtype.ext (inj v.1 v.2 (congrArg Subtype.val h))
  intro v hv; obtain ⟨u, hu⟩ := LinearMap.injective_iff_surjective.1 i ⟨v, hv⟩
  have e : M u.1 = v := congrArg Subtype.val hu
  have := cl o u.1 u.2; rwa [e] at this
/-- **Keepers, with answers by chance.** Acts carry contents definitely and onto; answers yes with chance f i x; notes are passive (`cl`). Then the triangle rule holds for spreads
p (after unused q) and p' (after unused m) that are alike on V. Positivity is asked on V only, so endless spreads are really covered. -/
theorem keepers (V : Submodule ℝ (X → ℝ)) [FiniteDimensional ℝ V] (one : (fun _ => 1) ∈ V) (f : I → X → ℝ) (f0 : ∀ i x, 0 ≤ f i x) (f1 : ∀ i x, f i x ≤ 1) (T : I → X → X)
    (onto : ∀ i, Function.Surjective (T i)) (cl : ∀ i, ∀ v ∈ V, (fun x => f i x * v (T i x)) ∈ V) (cl' : ∀ i, ∀ v ∈ V, (fun x => (1 - f i x) * v (T i x)) ∈ V)
    (p p' : Bool → (X → ℝ) →ₗ[ℝ] ℝ) (pos : ∀ b, ∀ v ∈ V, (∀ x, 0 ≤ v x) → 0 ≤ p b v) (pos' : ∀ b, ∀ v ∈ V, (∀ x, 0 ≤ v x) → 0 ≤ p' b v)
    (alike : ∀ v ∈ V, p true v + p false v = p' true v + p' false v) (m k : I) :
    let D := fun (r : Bool → (X → ℝ) →ₗ[ℝ] ℝ) j => r true (fun x => 1 - f j x) + r false (f j)
    D p k ≤ D p m + D p' k + D p' m := by
  intro D
  have A : ∀ i, ∀ v ∈ V, (fun x => f i x * v x) ∈ V := fun i v hv => by
    refine erasure_seen V (fun (b : Bool) x => if b then f i x else 1 - f i x) (by simp) (LinearMap.funLeft ℝ ℝ (T i)) ?_ ?_ true v hv
    · intro u _ h; funext x; obtain ⟨y, rfl⟩ := onto i x; exact congrFun h y
    · intro b u hu; cases b; exacts [cl' i u hu, cl i u hu]
  have F : ∀ i, f i ∈ V := fun i => by simpa using A i _ one
  have G : ∀ i, (fun x => 1 - f i x) ∈ V := fun i => V.sub_mem one (F i)
  let d : X → ℝ := fun x => f m x * (1 - f k x) + f k x * (1 - f m x)
  have hd : d ∈ V := V.add_mem (A m _ (G k)) (A k _ (G m))
  have mono : ∀ (r : Bool → (X → ℝ) →ₗ[ℝ] ℝ), (∀ b, ∀ v ∈ V, (∀ x, 0 ≤ v x) → 0 ≤ r b v) → ∀ b u v w, u ∈ V → v ∈ V → w ∈ V → (∀ x, u x ≤ v x + w x) → r b u ≤ r b v + r b w := by
    intro r h b u v w hu hv hw l
    have := h b (v + w - u) (V.sub_mem (V.add_mem hv hw) hu) fun x => by simpa using l x
    rw [map_sub, map_add] at this; linarith
  have n1 := fun i x => mul_nonneg (f0 i x) (f0 k x); have c := alike d hd
  have b1 := mono p pos true _ _ _ (G k) (G m) hd fun x => by
    have := mul_nonneg (f0 k x) (sub_nonneg.2 (f1 m x)); simp only [d]; nlinarith [f0 m x, f1 m x, f0 k x, f1 k x, mul_nonneg (sub_nonneg.2 (f1 m x)) (sub_nonneg.2 (f1 k x)), mul_nonneg (f0 m x) (f0 k x)]
  have b2 := mono p pos false _ _ _ (F k) (F m) hd fun x => by
    simp only [d]; nlinarith [mul_nonneg (f0 m x) (sub_nonneg.2 (f1 k x))]
  have b3 := mono p' pos' true _ _ _ hd (G k) (G m) fun x => by
    simp only [d]; nlinarith [mul_nonneg (sub_nonneg.2 (f1 m x)) (sub_nonneg.2 (f1 k x))]
  have b4 := mono p' pos' false _ _ _ hd (F k) (F m) fun x => by
    simp only [d]; nlinarith [mul_nonneg (f0 m x) (f0 k x)]
  simp only [D]; linarith
/-- A2's `closed_triangle` asks for averages that are positive on ALL functions. Then at most finitely many single contents have a weight: in every endless row some content has none. -/
theorem positive_on_all (L : (X → ℝ) →ₗ[ℝ] ℝ) (pos : ∀ f, (∀ x, 0 ≤ f x) → 0 ≤ L f) (s : ℕ → X) (inj : Function.Injective s) :
    ∃ n, L (Function.extend s (Pi.single n 1) 0) = 0 := by
  by_contra c; push Not at c
  let u : ℕ → X → ℝ := fun n => Function.extend s (Pi.single n 1) 0
  have us : ∀ n j, u n (s j) = (Pi.single n 1 : ℕ → ℝ) j := fun n j => inj.extend_apply _ _ _
  have un : ∀ n x, (¬ ∃ j, s j = x) → u n x = 0 := fun n x h => Function.extend_apply' _ _ _ h
  have u0 : ∀ n x, 0 ≤ u n x := fun n x => by
    by_cases h : ∃ j, s j = x
    · obtain ⟨j, rfl⟩ := h; rw [us]; by_cases e : j = n <;> simp [e]
    · rw [un n x h]
  have cp : ∀ n, 0 < L (u n) := fun n => lt_of_le_of_ne (pos _ (u0 n)) (Ne.symm (c n))
  let g : X → ℝ := Function.extend s (fun n => (L (u n))⁻¹) 0
  have gs : ∀ j, g (s j) = (L (u j))⁻¹ := fun j => inj.extend_apply _ _ _
  have big : ∀ N : ℕ, (N : ℝ) ≤ L g := fun N => by
    have h := pos (g - ∑ n ∈ Finset.range N, (L (u n))⁻¹ • u n) fun x => by
      simp only [Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, sub_nonneg]
      by_cases h : ∃ j, s j = x
      · obtain ⟨j, rfl⟩ := h; rw [gs]; simp only [us, Pi.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_range]
        split_ifs; exacts [le_rfl, (inv_pos.2 (cp j)).le]
      · rw [Finset.sum_eq_zero fun n _ => by rw [un n x h, mul_zero]]
        have : g x = 0 := Function.extend_apply' _ _ _ h
        rw [this]
    rw [map_sub, map_sum] at h; simp only [map_smul, smul_eq_mul, inv_mul_cancel₀ (cp _).ne', Finset.sum_const, Finset.card_range, nsmul_eq_mul, mul_one] at h; linarith
  obtain ⟨N, hN⟩ := exists_nat_gt (L g); exact absurd (big N) (not_le.2 hN)
end ordinary
#print axioms both
#print axioms both_price
#print axioms erasure_seen
#print axioms keepers
#print axioms positive_on_all
