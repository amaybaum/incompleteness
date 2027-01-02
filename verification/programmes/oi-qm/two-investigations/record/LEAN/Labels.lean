import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Group.AddChar
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # Labels of a cell's two digits can't both be stored outside the cell, if the known quantities have zero mutual pairing
A state is `(now, before)`, digits in a finite field `K`. The start of the WHOLE world, record cell included, is uniform on `z0 + W`. -/
namespace Labels
open Finset
variable {V K : Type*} [Fintype V] [DecidableEq V] [Field K]
abbrev State (V K : Type*) := (V → K) × (V → K)
def pair : LinearMap.BilinForm K (State V K) :=
  LinearMap.mk₂ K (fun z z' => ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n))
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
theorem pair_def (z z' : State V K) : pair z z' = ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n) := rfl
theorem pair_swap (z z' : State V K) : pair z z' = - pair z' z := by
  rw [pair_def, pair_def, ← sum_neg_distrib]; exact sum_congr rfl fun n _ => by ring
theorem pair_refl : (pair : LinearMap.BilinForm K (State V K)).IsRefl := fun a b h => by rw [pair_swap, h, neg_zero]
def one1 (n : V) : State V K := (Pi.single n 1, 0)
def one2 (n : V) : State V K := (0, Pi.single n 1)
theorem pair1 (n : V) (z : State V K) : pair (one1 n) z = z.2 n := by simp [pair_def, one1, Pi.single_apply]
theorem pair2 (n : V) (z : State V K) : pair (one2 n) z = - z.1 n := by simp [pair_def, one2, Pi.single_apply]
theorem pair_nondeg : (pair : LinearMap.BilinForm K (State V K)).Nondegenerate := by
  have l : ∀ z : State V K, (∀ y, pair y z = 0) → z = 0 := fun z h => by
    refine Prod.ext (funext fun n => ?_) (funext fun n => ?_)
    · have := h (one2 n); rw [pair2] at this; simpa using this
    · have := h (one1 n); rwa [pair1] at this
  exact ⟨fun z h => l z fun y => by rw [pair_swap, h, neg_zero], fun z h => l z h⟩

/-- `A`: the known quantities (`pair a`, a in A). If they have zero mutual pairing, and `W` contains everything paired to zero with `A`,
then `W` contains everything paired to zero with `W`. This last property is the premise of the theorems. -/
theorem class_of_known {A W : Submodule K (State V K)} (null : ∀ a ∈ A, ∀ b ∈ A, pair a b = 0) (h : pair.orthogonal A ≤ W) : pair.orthogonal W ≤ W := by
  have : pair.orthogonal W ≤ pair.orthogonal (pair.orthogonal A) := fun z hz l hl => hz l (h hl)
  rw [LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl] at this
  exact fun z hz => h fun a ha => null a ha z (this hz)

/-- **Key.** If every direction in `W` that is invisible in the cells `L` leaves `pair e` unchanged, then `e` = (known quantity) + (vector inside `L`). -/
theorem split {W : Submodule K (State V K)} {L : Set V} {e : State V K}
    (det : ∀ z ∈ W, (∀ n ∈ L, z.1 n = 0 ∧ z.2 n = 0) → pair e z = 0) :
    ∃ l ∈ pair.orthogonal W, ∃ a : State V K, (∀ n, n ∉ L → a.1 n = 0 ∧ a.2 n = 0) ∧ e = l + a := by
  let U : Submodule K (State V K) :=
    { carrier := {a | ∀ n, n ∉ L → a.1 n = 0 ∧ a.2 n = 0}
      zero_mem' := fun n _ => by simp
      add_mem' := fun ha hb n hn => by simp [ha n hn, hb n hn]
      smul_mem' := fun k a ha n hn => by simp [ha n hn] }
  have mem : e ∈ pair.orthogonal (pair.orthogonal (pair.orthogonal W ⊔ U)) := by
    intro z hz
    have z1 : z ∈ W := by
      rw [← LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl W]
      exact fun l hl => hz l (Submodule.mem_sup_left hl)
    rw [pair_swap, det z z1 fun n hn => ?_, neg_zero]
    have off : ∀ m, m ∉ L → m ≠ n := fun m hm f => hm (f ▸ hn)
    constructor
    · have := hz (one2 n) (Submodule.mem_sup_right fun m hm => by simp [one2, off m hm])
      rw [pair2] at this; simpa using this
    · have := hz (one1 n) (Submodule.mem_sup_right fun m hm => by simp [one1, off m hm])
      rwa [pair1] at this
  rw [LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl] at mem
  obtain ⟨l, hl, a, ha, rfl⟩ := Submodule.mem_sup.1 mem
  exact ⟨l, hl, a, ha, rfl⟩

/-- the digits held by the cells `L` -/
def look (L : Set V) (z : State V K) : L → K × K := fun n => (z.1 n, z.2 n)

section mean
variable [Fintype K] {𝕜 : Type*} [RCLike 𝕜]
open Classical in
/-- mean over the start: uniform on `z0 + W` -/
noncomputable def mean (z0 : State V K) (W : Submodule K (State V K)) (F : State V K → 𝕜) : 𝕜 := (∑ w : W, F (z0 + w)) / (Fintype.card W : 𝕜)

/-- if a direction `d` in `W` is invisible in `L` and moves `q` by an amount with character value ≠ 1, the score is zero -/
theorem mean_zero {z0 : State V K} {W : Submodule K (State V K)} {L : Set V} (a : (L → K × K) → 𝕜) (χ : AddChar K 𝕜) (q : State V K →ₗ[K] K)
    {d : State V K} (hd : d ∈ W) (inv : ∀ n ∈ L, d.1 n = 0 ∧ d.2 n = 0) (move : χ (q d) ≠ 1) : mean z0 W (fun z => a (look L z) * χ (q z)) = 0 := by
  classical
  have e : ∑ w : W, a (look L (z0 + w)) * χ (q (z0 + w)) = χ (q d) * ∑ w : W, a (look L (z0 + w)) * χ (q (z0 + w)) := by
    conv_lhs => rw [← Equiv.sum_comp (Equiv.addRight (⟨d, hd⟩ : W))]
    rw [mul_sum]
    refine sum_congr rfl fun w _ => ?_
    have s : look L (z0 + (((Equiv.addRight (⟨d, hd⟩ : W)) w : W) : State V K)) = look L (z0 + (w : State V K)) := funext fun n => by
      simp [look, inv n.1 n.2]
    have t : q (z0 + (((Equiv.addRight (⟨d, hd⟩ : W)) w : W) : State V K)) = q d + q (z0 + (w : State V K)) := by
      rw [← map_add]; congr 1; simp; abel
    rw [s, t, AddChar.map_add_eq_mul]; ring
  have z : ∑ w : W, a (look L (z0 + w)) * χ (q (z0 + w)) = 0 := by
    have : (1 - χ (q d)) * ∑ w : W, a (look L (z0 + w)) * χ (q (z0 + w)) = 0 := by rw [sub_mul, one_mul, ← e, sub_self]
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (Ne.symm move))
  unfold mean
  exact (congrArg (· / (Fintype.card W : 𝕜)) z).trans (zero_div _)

/-- a score that isn't zero forces: every direction invisible in `L` leaves `q` unchanged -/
theorem score_det {z0 : State V K} {W : Submodule K (State V K)} {L : Set V} {a : (L → K × K) → 𝕜} {χ : AddChar K 𝕜} (hχ : χ ≠ 1) {q : State V K →ₗ[K] K}
    (ne : mean z0 W (fun z => a (look L z) * χ (q z)) ≠ 0) : ∀ z ∈ W, (∀ n ∈ L, z.1 n = 0 ∧ z.2 n = 0) → q z = 0 := by
  intro z hz inv
  by_contra h
  obtain ⟨c, hc⟩ := AddChar.ne_one_iff.1 hχ
  refine ne (mean_zero a χ q (W.smul_mem (c * (q z)⁻¹) hz) (fun n hn => by simp [inv n hn]) ?_)
  rwa [map_smul, smul_eq_mul, mul_assoc, inv_mul_cancel₀ h, mul_one]

/-- the record's two digits as linear functions -/
def now (r : V) : State V K →ₗ[K] K := (LinearMap.proj r) ∘ₗ LinearMap.fst K _ _
def before (r : V) : State V K →ₗ[K] K := (LinearMap.proj r) ∘ₗ LinearMap.snd K _ _

variable {W : Submodule K (State V K)} (null : pair.orthogonal W ≤ W) (z0 : State V K) (r : V) {L1 L2 : Set V} (dis : Disjoint L1 L2)
  (h1 : r ∉ L1) (h2 : r ∉ L2) {χ ψ : AddChar K 𝕜} (hχ : χ ≠ 1) (hψ : ψ ≠ 1)
include null dis h1 h2 hχ hψ

/-- **One of the two scores is zero.** `a`: any function of the digits in L1, `b`: any function of the digits in L2. -/
theorem labels (a : (L1 → K × K) → 𝕜) (b : (L2 → K × K) → 𝕜) :
    mean z0 W (fun z => a (look L1 z) * χ (z.1 r)) = 0 ∨ mean z0 W (fun z => b (look L2 z) * ψ (z.2 r)) = 0 := by
  by_contra h
  rw [not_or] at h
  have d1 := score_det (q := now r) hχ h.1
  have d2 := score_det (q := before r) hψ h.2
  obtain ⟨l, hl, u, hu, e1⟩ := split (W := W) (L := L1) (e := one2 r) fun z hz i => by rw [pair2]; exact neg_eq_zero.2 (d1 z hz i)
  obtain ⟨l', hl', u', hu', e2⟩ := split (W := W) (L := L2) (e := one1 r) fun z hz i => by rw [pair1]; exact d2 z hz i
  have p0 : pair l l' = 0 := hl' l (null hl)
  have p1 : pair u u' = 0 := sum_eq_zero fun n _ => by
    by_cases hn : n ∈ L1
    · have := hu' n (Set.disjoint_left.1 dis hn); simp [this]
    · simp [hu n hn]
  have p2 : pair (one2 r) u' = 0 := by rw [pair2, (hu' r h2).1, neg_zero]
  have p3 : pair u (one1 r) = 0 := by rw [pair_swap, pair1, (hu r h1).2, neg_zero]
  have k1 : l = one2 r - u := eq_sub_of_add_eq e1.symm
  have k2 : l' = one1 r - u' := eq_sub_of_add_eq e2.symm
  rw [k1, k2] at p0
  simp only [map_sub, LinearMap.sub_apply] at p0
  rw [p1, p2, p3, pair2] at p0
  simp [one1] at p0
end mean

theorem mean_le [Fintype K] {𝕜 : Type*} [RCLike 𝕜] (z0 : State V K) (W : Submodule K (State V K)) (F : State V K → 𝕜) (h : ∀ z, ‖F z‖ ≤ 1) : ‖mean z0 W F‖ ≤ 1 := by
  classical
  have pos : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  unfold mean
  rw [norm_div, RCLike.norm_natCast, div_le_one pos]
  exact (norm_sum_le _ _).trans ((sum_le_sum fun w _ => h _).trans (by simp))

/-- **Mixtures.** Kind i of start has chance `w i`, its own known quantities, its own cells for the labels and its own label functions, of size at most 1.
Then |alpha| + |beta| <= 1. -/
theorem labels_mix [Fintype K] {𝕜 ι : Type*} [RCLike 𝕜] [Fintype ι] (w : ι → ℝ) (pos : ∀ i, 0 ≤ w i) (tot : ∑ i, w i = 1)
    (W : ι → Submodule K (State V K)) (null : ∀ i, pair.orthogonal (W i) ≤ W i) (z0 : ι → State V K) (r : V) (L1 L2 : ι → Set V)
    (dis : ∀ i, Disjoint (L1 i) (L2 i)) (h1 : ∀ i, r ∉ L1 i) (h2 : ∀ i, r ∉ L2 i) {χ ψ : AddChar K 𝕜} (hχ : χ ≠ 1) (hψ : ψ ≠ 1)
    (a : ∀ i, (L1 i → K × K) → 𝕜) (b : ∀ i, (L2 i → K × K) → 𝕜) (ha : ∀ i y, ‖a i y‖ ≤ 1) (hb : ∀ i y, ‖b i y‖ ≤ 1) :
    ‖∑ i, (w i : 𝕜) * mean (z0 i) (W i) (fun z => a i (look (L1 i) z) * χ (z.1 r))‖ +
      ‖∑ i, (w i : 𝕜) * mean (z0 i) (W i) (fun z => b i (look (L2 i) z) * ψ (z.2 r))‖ ≤ 1 := by
  have c : ∀ (φ : AddChar K 𝕜) x, ‖φ x‖ ≤ 1 := fun φ x => (AddChar.norm_apply φ x).le
  refine (add_le_add (norm_sum_le _ _) (norm_sum_le _ _)).trans ?_
  rw [← sum_add_distrib, ← tot]
  refine sum_le_sum fun i _ => ?_
  rw [norm_mul, norm_mul, RCLike.norm_ofReal, abs_of_nonneg (pos i), ← mul_add]
  have A := mean_le (z0 i) (W i) (fun z => a i (look (L1 i) z) * χ (z.1 r)) fun z => by rw [norm_mul]; exact mul_le_one₀ (ha i _) (norm_nonneg _) (c _ _)
  have B := mean_le (z0 i) (W i) (fun z => b i (look (L2 i) z) * ψ (z.2 r)) fun z => by rw [norm_mul]; exact mul_le_one₀ (hb i _) (norm_nonneg _) (c _ _)
  refine (mul_le_mul_of_nonneg_left ?_ (pos i)).trans (mul_one _).le
  rcases labels (null i) (z0 i) r (dis i) (h1 i) (h2 i) hχ hψ (a i) (b i) with h | h
  · rw [h, norm_zero, zero_add]; exact B
  · rw [h, norm_zero, add_zero]; exact A

/-! ## Bits: q = 2, signs -/
/-- (-1)^x -/
noncomputable def sgn : AddChar (ZMod 2) ℝ where
  toFun x := if x = 0 then 1 else -1
  map_zero_eq_one' := by simp
  map_add_eq_mul' := by
    have two : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
    intro x y; rcases two x with rfl | rfl <;> rcases two y with rfl | rfl <;> simp [show (1 : ZMod 2) + 1 = 0 by decide]
theorem sgn_ne : sgn ≠ 1 := AddChar.ne_one_iff.2 ⟨1, by show (if (1 : ZMod 2) = 0 then (1 : ℝ) else -1) ≠ 1; norm_num⟩
/-- **q = 2, sign-valued label functions, alpha = mean of a (-1)^x, beta = mean of b (-1)^p, every finite mixture: |alpha| + |beta| <= 1** -/
theorem bits {ι : Type*} [Fintype ι] (w : ι → ℝ) (pos : ∀ i, 0 ≤ w i) (tot : ∑ i, w i = 1)
    (W : ι → Submodule (ZMod 2) (State V (ZMod 2))) (null : ∀ i, pair.orthogonal (W i) ≤ W i) (z0 : ι → State V (ZMod 2)) (r : V) (L1 L2 : ι → Set V)
    (dis : ∀ i, Disjoint (L1 i) (L2 i)) (h1 : ∀ i, r ∉ L1 i) (h2 : ∀ i, r ∉ L2 i)
    (a : ∀ i, (L1 i → ZMod 2 × ZMod 2) → ℝ) (b : ∀ i, (L2 i → ZMod 2 × ZMod 2) → ℝ) (ha : ∀ i y, a i y = 1 ∨ a i y = -1) (hb : ∀ i y, b i y = 1 ∨ b i y = -1) :
    |∑ i, w i * mean (z0 i) (W i) (fun z => a i (look (L1 i) z) * sgn (z.1 r))| + |∑ i, w i * mean (z0 i) (W i) (fun z => b i (look (L2 i) z) * sgn (z.2 r))| ≤ 1 :=
  labels_mix w pos tot W null z0 r L1 L2 dis h1 h2 sgn_ne sgn_ne a b (fun i y => by rcases ha i y with h | h <;> simp [h]) (fun i y => by rcases hb i y with h | h <;> simp [h])

/-! ## Controls: three cells; cell 0 is the record -/
/-- the start on which exactly one quantity `pair v` is known, to be 0 -/
def known1 (v : State (Fin 3) (ZMod 2)) : Submodule (ZMod 2) (State (Fin 3) (ZMod 2)) := pair.orthogonal (Submodule.span (ZMod 2) {v})
theorem known1_null (v : State (Fin 3) (ZMod 2)) : pair.orthogonal (known1 v) ≤ known1 v := by
  refine class_of_known (A := Submodule.span (ZMod 2) {v}) ?_ le_rfl
  have s : pair v v = 0 := by rw [pair_def]; exact sum_eq_zero fun n _ => by ring
  intro a ha b hb
  obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 ha
  obtain ⟨c', rfl⟩ := Submodule.mem_span_singleton.1 hb
  simp [s]
theorem known1_iff (v z : State (Fin 3) (ZMod 2)) : z ∈ known1 v → pair v z = 0 := fun h => h v (Submodule.mem_span_singleton_self v)
theorem mean_one (W : Submodule (ZMod 2) (State (Fin 3) (ZMod 2))) (F : State (Fin 3) (ZMod 2) → ℝ) (h : ∀ z ∈ W, F z = 1) : mean 0 W F = 1 := by
  classical
  have e : ∀ w : W, F (0 + (w : State (Fin 3) (ZMod 2))) = 1 := fun w => by rw [zero_add]; exact h _ w.2
  unfold mean
  simp only [e, sum_const, card_univ, nsmul_eq_mul, mul_one]
  exact div_self (by exact_mod_cast Fintype.card_ne_zero)
theorem sq (x : ZMod 2) : sgn x * sgn x = 1 := by rw [← AddChar.map_add_eq_mul, (by revert x; decide : x + x = 0), AddChar.map_zero_eq_one]
theorem two_eq {x y : ZMod 2} (h : - x - y = 0) : x = y := by revert x y; decide
/-- alpha = 1 occurs: known is x + now(1); label = now(1) -/
theorem alpha_one : ∃ W : Submodule (ZMod 2) (State (Fin 3) (ZMod 2)), pair.orthogonal W ≤ W ∧ mean 0 W (fun z => sgn (z.1 1) * sgn (z.1 0)) = 1 := by
  refine ⟨known1 (one2 0 + one2 1), known1_null _, mean_one _ _ fun z hz => ?_⟩
  have := known1_iff _ z hz
  rw [map_add, LinearMap.add_apply, pair2, pair2, ← sub_eq_add_neg] at this
  rw [two_eq this]; exact sq _
/-- beta = 1 occurs: known is p + now(2); label = now(2) -/
theorem beta_one : ∃ W : Submodule (ZMod 2) (State (Fin 3) (ZMod 2)), pair.orthogonal W ≤ W ∧ mean 0 W (fun z => sgn (z.1 2) * sgn (z.2 0)) = 1 := by
  refine ⟨known1 (one1 0 + one2 2), known1_null _, mean_one _ _ fun z hz => ?_⟩
  have := known1_iff _ z hz
  rw [map_add, LinearMap.add_apply, pair1, pair2] at this
  rw [show z.1 2 = z.2 0 from (by revert this; generalize z.2 0 = u; generalize z.1 2 = v; revert u v; decide)]; exact sq _
/-- **the class doesn't hide the parity:** label a = now(1), label b = now(2), and the product of the signs of a and b is read off the record cell alone, with certainty -/
theorem parity_open : ∃ W : Submodule (ZMod 2) (State (Fin 3) (ZMod 2)), pair.orthogonal W ≤ W ∧
    mean 0 W (fun z => (sgn (z.1 1) * sgn (z.1 2)) * sgn (z.1 0 + z.2 0)) = 1 := by
  refine ⟨known1 (one2 0 + one1 0 + one2 1 + one2 2), known1_null _, mean_one _ _ fun z hz => ?_⟩
  have := known1_iff _ z hz
  simp only [map_add, LinearMap.add_apply, pair1, pair2] at this
  rw [← AddChar.map_add_eq_mul, show z.1 1 + z.1 2 = z.1 0 + z.2 0 from (by
    revert this; generalize z.2 0 = u; generalize z.1 2 = v; generalize z.1 1 = s; generalize z.1 0 = t; revert u v s t; decide)]
  exact sq _
/-- **"No common cell" is needed:** if ONE other cell stores both labels (a = its "now", b = its "before"), alpha = 1 and beta = 1 together -/
theorem same_cell : ∃ W : Submodule (ZMod 2) (State (Fin 3) (ZMod 2)), pair.orthogonal W ≤ W ∧
    mean 0 W (fun z => sgn (z.1 1) * sgn (z.1 0)) = 1 ∧ mean 0 W (fun z => sgn (z.2 1) * sgn (z.2 0)) = 1 := by
  let W : Submodule (ZMod 2) (State (Fin 3) (ZMod 2)) :=
    { carrier := {z | z.1 1 = z.1 0 ∧ z.2 1 = z.2 0}
      zero_mem' := ⟨rfl, rfl⟩
      add_mem' := fun ha hb => ⟨by simp [ha.1, hb.1], by simp [ha.2, hb.2]⟩
      smul_mem' := fun c a ha => ⟨by simp [ha.1], by simp [ha.2]⟩ }
  refine ⟨W, fun l hl => ⟨?_, ?_⟩, mean_one W _ fun z hz => ?_, mean_one W _ fun z hz => ?_⟩
  · have := hl (one2 0 + one2 1) ⟨by simp [one2], by simp [one2]⟩
    rw [map_add, LinearMap.add_apply, pair2, pair2, ← sub_eq_add_neg] at this
    exact (two_eq this).symm
  · have := hl (one1 0 + one1 1) ⟨by simp [one1], by simp [one1]⟩
    rw [map_add, LinearMap.add_apply, pair1, pair1] at this
    revert this; generalize l.2 0 = u; generalize l.2 1 = v; revert u v; decide
  · rw [hz.1]; exact sq _
  · rw [hz.2]; exact sq _
end Labels
#print axioms Labels.class_of_known
#print axioms Labels.labels
#print axioms Labels.labels_mix
#print axioms Labels.bits
#print axioms Labels.alpha_one
#print axioms Labels.beta_one
#print axioms Labels.parity_open
#print axioms Labels.same_cell
