import Mathlib
import Export
/-! U5, part 1.  Closed reversible world, no random numbers.  O = states of the observer, In/Out = states of what arrives / leaves in one tick.
One tick is a one-to-one map O × In ≃ O × Out.  Everything uncertain is an unknown start (weights p). -/
set_option linter.unusedSectionVars false
namespace Stream
open Finset Forget Export
variable {S X Y M O V B : Type*} [Fintype S] [Fintype X] [Fintype Y] [Fintype M] [Fintype O] [Fintype V] [Fintype B]
  [DecidableEq X] [DecidableEq Y] [DecidableEq M] [DecidableEq O] [DecidableEq V] [DecidableEq B]

/-- law of a quantity m of the start -/
noncomputable def law (p : S → ℝ) (m : S → X) (x : X) : ℝ := ∑ s, if m s = x then p s else 0
theorem law_nonneg (p : S → ℝ) (hp : ∀ s, 0 ≤ p s) (m : S → X) (x) : 0 ≤ law p m x := sum_nonneg fun s _ => by split_ifs; exacts [hp s, le_rfl]
theorem law_total (p : S → ℝ) (m : S → X) : ∑ x, law p m x = ∑ s, p s := by unfold law; rw [sum_comm]; simp
theorem le_law (p : S → ℝ) (hp : ∀ s, 0 ≤ p s) (m : S → X) (s) : p s ≤ law p m (m s) := by
  have := single_le_sum (f := fun s' => if m s' = m s then p s' else 0) (fun s' _ => by split_ifs; exacts [hp s', le_rfl]) (mem_univ s)
  simpa [law] using this
/-- a quantity is never more uncertain than what it is computed from -/
theorem H_law_le (p : S → ℝ) (hp : ∀ s, 0 ≤ p s) (m : S → X) : H (law p m) ≤ H p := by
  unfold H
  have e : ∑ x, law p m x * Real.log (law p m x) = ∑ s, p s * Real.log (law p m (m s)) := by
    have : ∀ x, law p m x * Real.log (law p m x) = ∑ s, if m s = x then p s * Real.log (law p m x) else 0 := by
      intro x; conv_lhs => rw [show law p m x * Real.log (law p m x) = (∑ s, if m s = x then p s else 0) * Real.log (law p m x) from rfl]
      rw [sum_mul]; exact sum_congr rfl fun s _ => by split_ifs <;> simp
    simp only [this]; rw [sum_comm]; simp
  rw [e]
  refine neg_le_neg (sum_le_sum fun s _ => ?_)
  rcases (hp s).eq_or_lt with h | h
  · rw [← h]; simp
  · exact mul_le_mul_of_nonneg_left (Real.log_le_log h (le_law p hp m s)) h.le
omit [Fintype X] [DecidableEq X] in
theorem H_equiv {S X : Type*} [Fintype S] [Fintype X] (e : S ≃ X) (g : X → ℝ) : H (fun s => g (e s)) = H g := by unfold H; rw [e.sum_comp fun x => g x * Real.log (g x)]

/-- entropy of a pair ≤ entropy of one half + log(size of the other) -/
theorem H_pair_le [Nonempty O] [Nonempty V] (f : O × V → ℝ) (hf : ∀ q, 0 ≤ f q) (one : ∑ q, f q = 1) :
    H f ≤ H (fun v => ∑ o, f (o, v)) + Real.log (Fintype.card O) := by
  let g : V × O → ℝ := fun q => f (q.2, q.1)
  have g1 : ∑ q, g q = 1 := by rw [← one]; exact (Equiv.prodComm V O).sum_comp f
  have a : H g = H f := H_equiv (Equiv.prodComm V O) f
  have c := chain g
  have d : 0 ≤ ∑ v, J (fun o => g (v, o)) := sum_nonneg fun v _ => J_nonneg _ fun _ => hf _
  have h1 : (Fintype.card V : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have h2 : (Fintype.card O : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [J_eq g g1, J_eq _ (by rw [← Fintype.sum_prod_type]; exact g1), Fintype.card_prod, Nat.cast_mul, Real.log_mul h1 h2, a] at c
  show H f ≤ H (fun v => ∑ o, g (v, o)) + _
  linarith

/-- what two quantities of the start tell about each other -/
noncomputable def told (p : S → ℝ) (m : S → X) (n : S → Y) : ℝ := H (law p m) + H (law p n) - H (law p fun s => (m s, n s))

variable (p : S → ℝ)
/-- **The outgoing stream knows the past.**  Φ: start (observer and everything that came in) ↦ (observer now, everything that left), one-to-one.
m : any quantity fixed by the start, e.g. the list of all states the observer has gone through.
What the outside tells about m is at least H(m) − log|O|. -/
theorem past_is_outside [Nonempty O] [Nonempty V] (hp : ∀ s, 0 ≤ p s) (one : ∑ s, p s = 1) (Φ : S ≃ O × V) (m : S → M) :
    H (law p m) - Real.log (Fintype.card O) ≤ told p m fun s => (Φ s).2 := by
  let f : O × V → ℝ := fun q => p (Φ.symm q)
  have f1 : ∑ q, f q = 1 := by rw [← one]; exact Φ.symm.sum_comp p
  have a := H_pair_le f (fun _ => hp _) f1
  have b : H f = H p := H_equiv Φ.symm p
  have c := H_law_le p hp fun s => (m s, (Φ s).2)
  have d : law p (fun s => (Φ s).2) = fun v => ∑ o, f (o, v) := by
    funext v; unfold law
    rw [← Φ.symm.sum_comp, Fintype.sum_prod_type]
    refine sum_congr rfl fun o _ => ?_
    simp [f]
  unfold told; rw [d]; linarith

/-- **Exact count**: for every complete outgoing record exactly |O| starts remain possible -/
theorem candidates (Φ : S ≃ O × V) (v : V) : Nat.card {s // (Φ s).2 = v} = Nat.card O := by
  refine Nat.card_congr ⟨fun s => (Φ s.1).1, fun o => ⟨Φ.symm (o, v), by simp⟩, ?_, ?_⟩
  · rintro ⟨s, rfl⟩; simp
  · intro o; simp
/-- observer in a known state now: the record is complete, it fixes the whole start -/
theorem known_now (Φ : S ≃ O × V) {s s' : S} (h : (Φ s).1 = (Φ s').1) (h' : (Φ s).2 = (Φ s').2) : s = s' := Φ.injective (Prod.ext h h')

/-! ### A stream of arrivals -/
section streams
variable {I U : Type*} [Fintype I] [Fintype U] [DecidableEq I] [DecidableEq U]
/-- T ticks; at each tick a fresh arrival meets the observer once and leaves for good -/
def stream : (T : ℕ) → (φ : ℕ → O × I ≃ O × U) → O × (Fin T → I) ≃ O × (Fin T → U)
  | 0, _ => (Equiv.refl O).prodCongr (Equiv.ofUnique _ _)
  | T+1, φ =>
    { toFun := fun q => ((stream T (fun t => φ (t+1)) ((φ 0 (q.1, q.2 0)).1, Fin.tail q.2)).1,
        Fin.cons (φ 0 (q.1, q.2 0)).2 (stream T (fun t => φ (t+1)) ((φ 0 (q.1, q.2 0)).1, Fin.tail q.2)).2)
      invFun := fun q => (((φ 0).symm (((stream T fun t => φ (t+1)).symm (q.1, Fin.tail q.2)).1, q.2 0)).1,
        Fin.cons ((φ 0).symm (((stream T fun t => φ (t+1)).symm (q.1, Fin.tail q.2)).1, q.2 0)).2 ((stream T fun t => φ (t+1)).symm (q.1, Fin.tail q.2)).2)
      left_inv := fun q => by simp
      right_inv := fun q => by simp }
/-- the states the observer goes through -/
def visited : (T : ℕ) → (φ : ℕ → O × I ≃ O × U) → O × (Fin T → I) → (Fin (T+1) → O)
  | 0, _, q => fun _ => q.1
  | T+1, φ, q => Fin.cons q.1 (visited T (fun t => φ (t+1)) ((φ 0 (q.1, q.2 0)).1, Fin.tail q.2))
/-- **Own history leaves.**  Whatever the laws φ and whatever the (possibly dependent) arrivals: the outgoing stream tells about the list of the
observer's own states at least its entropy minus log|O|. -/
theorem own_history_leaves [Nonempty O] [Nonempty U] (T : ℕ) (φ : ℕ → O × I ≃ O × U) (p : O × (Fin T → I) → ℝ) (hp : ∀ s, 0 ≤ p s) (one : ∑ s, p s = 1) :
    H (law p (visited T φ)) - Real.log (Fintype.card O) ≤ told p (visited T φ) fun s => (stream T φ s).2 :=
  past_is_outside p hp one (stream T φ) (visited T φ)
end streams

/-! ### One tick: the order account -/
section order
variable {I U : Type*} [Fintype I] [Fintype U] (φ : O × I ≃ O × U) (f : O → ℝ) (u : I → ℝ)
/-- law of (observer, what leaves) after the tick; arrival independent of the observer -/
noncomputable def after (q : O × U) : ℝ := f (φ.symm q).1 * u (φ.symm q).2
noncomputable def info (g : O × U → ℝ) : ℝ := J g - J (fun a => ∑ b, g (a, b)) - J (fun b => ∑ a, g (a, b))
theorem info_nonneg [Nonempty O] [Nonempty U] (g : O × U → ℝ) (hg : ∀ q, 0 ≤ g q) : 0 ≤ info g := by
  unfold info; rw [chain]; have := marg_le g hg; linarith
/-- order before + order that arrives = order of the observer + order visible in what leaves + tie between the two -/
theorem order_account [Nonempty O] [Nonempty I] (f1 : ∑ o, f o = 1) (u1 : ∑ i, u i = 1) :
    J f + J u = J (fun o => ∑ v, after φ f u (o, v)) + J (fun v => ∑ o, after φ f u (o, v)) + info (after φ f u) := by
  have : J (after φ f u) = J f + J u := by
    rw [← J_prod f u f1 u1]; exact J_equiv φ.symm fun q => f q.1 * u q.2
  unfold info; rw [this]; ring
/-- **Fully unknown arrival: harm = trace.**  The observer never gains order, and it loses none exactly if what leaves is as random as what came
and is unrelated to the observer. -/
theorem harmless_iff [Nonempty O] [Nonempty I] [Nonempty U] (hf : ∀ o, 0 ≤ f o) (f1 : ∑ o, f o = 1) :
    let g := after φ f fun _ => 1 / Fintype.card I
    J (fun o => ∑ v, g (o, v)) ≤ J f ∧
    (J (fun o => ∑ v, g (o, v)) = J f ↔ J (fun v => ∑ o, g (o, v)) = 0 ∧ info g = 0) := by
  intro g
  have hI : (Fintype.card I : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have a := order_account φ f (fun _ => 1 / (Fintype.card I : ℝ)) f1 (by simp)
  rw [J_const] at a
  have hg : ∀ q, 0 ≤ g q := fun q => mul_nonneg (hf _) (by positivity)
  have b := info_nonneg g hg
  have c : 0 ≤ J (fun v => ∑ o, g (o, v)) := J_nonneg _ fun _ => sum_nonneg fun _ _ => hg _
  change J f + 0 = J (fun o => ∑ v, g (o, v)) + J (fun v => ∑ o, g (o, v)) + info g at a
  exact ⟨by linarith, fun h => ⟨by linarith, by linarith⟩, fun h => by linarith [h.1, h.2]⟩
end order

/-- **Unknown influence enters through the surface only.**  X = states of a region, b = values of its b neighbour cells, σ b one-to-one.  Any joint law, any
correlation: the entropy of the region changes by at most log|B| per tick. -/
theorem surface [Nonempty B] [Nonempty X] (σ : B → Equiv.Perm X) (f : B × X → ℝ) (hf : ∀ q, 0 ≤ f q) (one : ∑ q, f q = 1) :
    H (fun x => ∑ b, f (b, (σ b).symm x)) ≤ H (fun x => ∑ b, f (b, x)) + Real.log (Fintype.card B) := by
  let e : B × X ≃ B × X := { toFun := fun q => (q.1, σ q.1 q.2), invFun := fun q => (q.1, (σ q.1).symm q.2), left_inv := fun _ => by simp, right_inv := fun _ => by simp }
  have a := H_pair_le f hf one
  have b := H_law_le f hf fun q => σ q.1 q.2
  have c : law f (fun q => σ q.1 q.2) = fun x => ∑ b, f (b, (σ b).symm x) := by
    funext x; unfold law; rw [Fintype.sum_prod_type]
    refine sum_congr rfl fun b _ => ?_
    rw [← (σ b).symm.sum_comp]; simp
  rw [c] at b; linarith
/-- **The total entropy of the outside hardly moves.**  Any closed one-to-one evolution Φ of observer and outside, any start, any correlation:
the outside gains at most log|O|, however long the time.  (Apply it to Φ⁻¹ for the loss.) -/
theorem outside_total [Nonempty O] [Nonempty V] (f : O × V → ℝ) (hf : ∀ q, 0 ≤ f q) (one : ∑ q, f q = 1) (Φ : O × V ≃ O × V) :
    H (law f fun q => (Φ q).2) ≤ H (fun v => ∑ o, f (o, v)) + Real.log (Fintype.card O) :=
  (H_law_le f hf _).trans (H_pair_le f hf one)
end Stream
#print axioms Stream.past_is_outside
#print axioms Stream.own_history_leaves
#print axioms Stream.candidates
#print axioms Stream.known_now
#print axioms Stream.order_account
#print axioms Stream.harmless_iff
#print axioms Stream.surface
#print axioms Stream.outside_total
