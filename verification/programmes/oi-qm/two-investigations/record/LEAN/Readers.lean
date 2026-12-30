import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Group.AddChar
import Mathlib.Analysis.RCLike.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # Two separate notes about one cell: total score at most 1, unsharp readings included
A state is `(now, before)`, digits in a finite field `K`. The start is uniform on `z0 + W`; all digits of the record cell are free. The notes are any
functions of what two regions without a common cell hold at one later moment. -/
namespace Readers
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

/-- what region `R` holds after the motion `M`: both digits of all its cells -/
def look (M : State V K →ₗ[K] State V K) (R : Set V) (z : State V K) : R → K × K := fun n => ((M z).1 n, (M z).2 n)
section general
variable [Fintype K] {𝕜 : Type*} [RCLike 𝕜]
open Classical in
/-- mean over the start: uniform on `z0 + W` -/
noncomputable def mean (z0 : State V K) (W : Submodule K (State V K)) (F : State V K → 𝕜) : 𝕜 := (∑ w : W, F (z0 + w)) / (Fintype.card W : 𝕜)

/-- a score that isn't zero forces: every direction invisible in `R` later leaves `q` unchanged -/
theorem score_det {M : State V K →ₗ[K] State V K} {z0 : State V K} {W : Submodule K (State V K)} {R : Set V} {a : (R → K × K) → 𝕜} {χ : AddChar K 𝕜} (hχ : χ ≠ 1)
    {q : State V K →ₗ[K] K} (ne : mean z0 W (fun z => a (look M R z) * χ (q z)) ≠ 0) : ∀ d ∈ W, (∀ n ∈ R, (M d).1 n = 0 ∧ (M d).2 n = 0) → q d = 0 := by
  classical
  intro y hy inv0
  by_contra h
  obtain ⟨c, hc⟩ := AddChar.ne_one_iff.1 hχ
  refine ne ?_
  have hd : (c * (q y)⁻¹) • y ∈ W := W.smul_mem _ hy
  have inv : ∀ n ∈ R, (M ((c * (q y)⁻¹) • y)).1 n = 0 ∧ (M ((c * (q y)⁻¹) • y)).2 n = 0 := fun n hn => by simp [inv0 n hn]
  have move : χ (q ((c * (q y)⁻¹) • y)) ≠ 1 := by rwa [map_smul, smul_eq_mul, mul_assoc, inv_mul_cancel₀ h, mul_one]
  generalize (c * (q y)⁻¹) • y = d at hd inv move
  have e : ∑ w : W, a (look M R (z0 + w)) * χ (q (z0 + w)) = χ (q d) * ∑ w : W, a (look M R (z0 + w)) * χ (q (z0 + w)) := by
    conv_lhs => rw [← Equiv.sum_comp (Equiv.addRight (⟨d, hd⟩ : W))]
    rw [mul_sum]
    refine sum_congr rfl fun w _ => ?_
    have v : z0 + (((Equiv.addRight (⟨d, hd⟩ : W)) w : W) : State V K) = d + (z0 + (w : State V K)) := by simp; abel
    have s : look M R (d + (z0 + (w : State V K))) = look M R (z0 + (w : State V K)) := funext fun n => by
      simp only [look, map_add M d]
      exact Prod.ext (by simp [inv n.1 n.2]) (by simp [inv n.1 n.2])
    rw [v, s, map_add, AddChar.map_add_eq_mul]; ring
  have z : ∑ w : W, a (look M R (z0 + w)) * χ (q (z0 + w)) = 0 := by
    have : (1 - χ (q d)) * ∑ w : W, a (look M R (z0 + w)) * χ (q (z0 + w)) = 0 := by rw [sub_mul, one_mul, ← e, sub_self]
    exact (mul_eq_zero.1 this).resolve_left (sub_ne_zero.2 (Ne.symm move))
  unfold mean
  exact (congrArg (· / (Fintype.card W : 𝕜)) z).trans (zero_div _)

def now (r : V) : State V K →ₗ[K] K := (LinearMap.proj r) ∘ₗ LinearMap.fst K _ _
def before (r : V) : State V K →ₗ[K] K := (LinearMap.proj r) ∘ₗ LinearMap.snd K _ _

/-- **One of the two scores is zero.** `g`: any function of what R holds later, `h`: any function of what S holds at the same moment. -/
theorem readers (M : State V K →ₗ[K] State V K) (keep : ∀ z z', pair (M z) (M z') = pair z z') (onto : Function.Surjective M)
    {W : Submodule K (State V K)} (null : pair.orthogonal W ≤ W) (z0 : State V K) (r : V) (rec1 : one1 r ∈ W) (rec2 : one2 r ∈ W)
    {R S : Set V} (dis : Disjoint R S) {χ ψ : AddChar K 𝕜} (hχ : χ ≠ 1) (hψ : ψ ≠ 1) (g : (R → K × K) → 𝕜) (h : (S → K × K) → 𝕜) :
    mean z0 W (fun z => g (look M R z) * χ (z.1 r)) = 0 ∨ mean z0 W (fun z => h (look M S z) * ψ (z.2 r)) = 0 := by
  by_contra no
  rw [not_or] at no
  have nR := score_det (q := now r) hχ no.1
  have nS := score_det (q := before r) hψ no.2
  have back : ∀ l ∈ pair.orthogonal (W.map M), ∃ k ∈ pair.orthogonal W, M k = l := fun l hl => by
    obtain ⟨k, rfl⟩ := onto l
    exact ⟨k, fun z hz => by have := hl (M z) ⟨z, hz, rfl⟩; rwa [keep] at this, rfl⟩
  obtain ⟨l, hl, a, ha, e1⟩ := split (W := W.map M) (L := R) (e := M (one2 r)) (by
    rintro _ ⟨z, hz, rfl⟩ i; rw [keep, pair2]; exact neg_eq_zero.2 (nR z hz i))
  obtain ⟨l', hl', b, hb, e2⟩ := split (W := W.map M) (L := S) (e := M (one1 r)) (by
    rintro _ ⟨z, hz, rfl⟩ i; rw [keep, pair1]; exact nS z hz i)
  obtain ⟨k, hk, rfl⟩ := back l hl
  obtain ⟨k', hk', rfl⟩ := back l' hl'
  have p1 : pair a b = 0 := sum_eq_zero fun n _ => by
    by_cases hn : n ∈ R
    · have := hb n (Set.disjoint_left.1 dis hn); simp [this]
    · simp [ha n hn]
  have ka : a = M (one2 r) - M k := eq_sub_of_add_eq' e1.symm
  have kb : b = M (one1 r) - M k' := eq_sub_of_add_eq' e2.symm
  have q1 : pair (one2 r) k' = 0 := hk' _ rec2
  have q2 : pair k (one1 r) = 0 := by rw [pair_swap, hk _ rec1, neg_zero]
  have q3 : pair k k' = 0 := hk' _ (null hk)
  rw [ka, kb] at p1
  simp only [map_sub, LinearMap.sub_apply, keep] at p1
  rw [q1, q2, q3, pair2] at p1
  simp [one1] at p1

theorem mean_le (z0 : State V K) (W : Submodule K (State V K)) (F : State V K → 𝕜) (h : ∀ z, ‖F z‖ ≤ 1) : ‖mean z0 W F‖ ≤ 1 := by
  classical
  have pos : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  unfold mean
  rw [norm_div, RCLike.norm_natCast, div_le_one pos]
  exact (norm_sum_le _ _).trans ((sum_le_sum fun w _ => h _).trans (by simp))

/-- **Mixtures.** Kind i has chance `w i`, its own motion, start, regions and functions of size at most 1: |alpha| + |beta| <= 1. -/
theorem readers_mix {ι : Type*} [Fintype ι] (w : ι → ℝ) (pos : ∀ i, 0 ≤ w i) (tot : ∑ i, w i = 1)
    (M : ι → State V K →ₗ[K] State V K) (keep : ∀ i z z', pair (M i z) (M i z') = pair z z') (onto : ∀ i, Function.Surjective (M i))
    (W : ι → Submodule K (State V K)) (null : ∀ i, pair.orthogonal (W i) ≤ W i) (z0 : ι → State V K) (r : V) (rec1 : ∀ i, one1 r ∈ W i) (rec2 : ∀ i, one2 r ∈ W i)
    (R S : ι → Set V) (dis : ∀ i, Disjoint (R i) (S i)) {χ ψ : AddChar K 𝕜} (hχ : χ ≠ 1) (hψ : ψ ≠ 1)
    (g : ∀ i, (R i → K × K) → 𝕜) (h : ∀ i, (S i → K × K) → 𝕜) (hg : ∀ i y, ‖g i y‖ ≤ 1) (hh : ∀ i y, ‖h i y‖ ≤ 1) :
    ‖∑ i, (w i : 𝕜) * mean (z0 i) (W i) (fun z => g i (look (M i) (R i) z) * χ (z.1 r))‖ +
      ‖∑ i, (w i : 𝕜) * mean (z0 i) (W i) (fun z => h i (look (M i) (S i) z) * ψ (z.2 r))‖ ≤ 1 := by
  have c : ∀ (φ : AddChar K 𝕜) x, ‖φ x‖ ≤ 1 := fun φ x => (AddChar.norm_apply φ x).le
  refine (add_le_add (norm_sum_le _ _) (norm_sum_le _ _)).trans ?_
  rw [← sum_add_distrib, ← tot]
  refine sum_le_sum fun i _ => ?_
  rw [norm_mul, norm_mul, RCLike.norm_ofReal, abs_of_nonneg (pos i), ← mul_add]
  have A := mean_le (z0 i) (W i) (fun z => g i (look (M i) (R i) z) * χ (z.1 r)) fun z => by rw [norm_mul]; exact mul_le_one₀ (hg i _) (norm_nonneg _) (c _ _)
  have B := mean_le (z0 i) (W i) (fun z => h i (look (M i) (S i) z) * ψ (z.2 r)) fun z => by rw [norm_mul]; exact mul_le_one₀ (hh i _) (norm_nonneg _) (c _ _)
  refine (mul_le_mul_of_nonneg_left ?_ (pos i)).trans (mul_one _).le
  rcases readers (M i) (keep i) (onto i) (null i) (z0 i) r (rec1 i) (rec2 i) (dis i) hχ hψ (g i) (h i) with e | e
  · rw [e, norm_zero, zero_add]; exact B
  · rw [e, norm_zero, add_zero]; exact A
end general

/-! ## Bits: q = 2, signs -/
/-- (-1)^x -/
noncomputable def sgn : AddChar (ZMod 2) ℝ where
  toFun x := if x = 0 then 1 else -1
  map_zero_eq_one' := by simp
  map_add_eq_mul' := by
    have two : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
    intro x y; rcases two x with rfl | rfl <;> rcases two y with rfl | rfl <;> simp [show (1 : ZMod 2) + 1 = 0 by decide]
theorem sgn_ne : sgn ≠ 1 := AddChar.ne_one_iff.2 ⟨1, by show (if (1 : ZMod 2) = 0 then (1 : ℝ) else -1) ≠ 1; norm_num⟩
theorem sq (x : ZMod 2) : sgn x * sgn x = 1 := by rw [← AddChar.map_add_eq_mul, (by revert x; decide : x + x = 0), AddChar.map_zero_eq_one]
/-! ## The additive rule on any finite graph with symmetric links -/
section law
variable (N : (V → K) →ₗ[K] (V → K))
/-- next = (sum over the neighbours, `N`) - before -/
def step : State V K →ₗ[K] State V K := (N ∘ₗ LinearMap.fst K _ _ - LinearMap.snd K _ _).prod (LinearMap.fst K _ _)
theorem step_apply (z : State V K) : step N z = (N z.1 - z.2, z.1) := rfl
def run : ℕ → State V K →ₗ[K] State V K
  | 0 => LinearMap.id
  | t + 1 => step N ∘ₗ run t

theorem run_keep (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (t : ℕ) (z z' : State V K) :
    pair (run N t z) (run N t z') = pair z z' := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [← ih]
    show pair (step N _) (step N _) = _
    generalize run N t z = a; generalize run N t z' = b
    rw [pair_def, pair_def, step_apply, step_apply]
    have := sym a.1 b.1
    simp only [Pi.sub_apply, sum_sub_distrib, sub_mul, mul_sub] at this ⊢
    linear_combination this
theorem run_onto (t : ℕ) : Function.Surjective (run N t) := by
  induction t with
  | zero => exact fun z => ⟨z, rfl⟩
  | succ t ih =>
    intro z
    obtain ⟨a, ha⟩ := ih (z.2, N z.2 - z.1)
    exact ⟨a, by show step N (run N t a) = z; rw [ha, step_apply]; simp⟩

/-- which digit of an outside cell is known: `some true`: now, `some false`: before, `none`: neither -/
def free (o : V) (k : V → Option Bool) : Submodule K (State V K) where
  carrier := {z | ∀ n, n ≠ o → (k n = some true → z.1 n = 0) ∧ (k n = some false → z.2 n = 0)}
  zero_mem' := fun n _ => by simp
  add_mem' := fun ha hb n hn => ⟨fun h => by simp [(ha n hn).1 h, (hb n hn).1 h], fun h => by simp [(ha n hn).2 h, (hb n hn).2 h]⟩
  smul_mem' := fun c a ha n hn => ⟨fun h => by simp [(ha n hn).1 h], fun h => by simp [(ha n hn).2 h]⟩


variable (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (k : V → Option Bool) (z0 : State V K) (t : ℕ)
include sym
theorem free_null : pair.orthogonal (free o k : Submodule K (State V K)) ≤ free o k := by
  intro l hl n hn
  constructor <;> intro h
  · have := hl (one2 n) fun m hm => ⟨fun _ => rfl, fun f => by
      have : m ≠ n := by rintro rfl; rw [h] at f; simp at f
      simp [one2, this]⟩
    rw [pair2] at this; simpa using this
  · have := hl (one1 n) fun m hm => ⟨fun f => by
      have : m ≠ n := by rintro rfl; rw [h] at f; simp at f
      simp [one1, this], fun _ => rfl⟩
    rwa [pair1] at this
end law
/-- **The additive rule, q = 2:** any finite graph with symmetric links; the record cell `o` uniform and unknown; in kind i of start at most one digit known
per other cell (`k i`, values from `z0 i`), all else uniform; read at time `t i`. Notes g, h: any functions with values in [-1, 1]. |alpha| + |beta| <= 1. -/
theorem additive_readers {ι : Type*} [Fintype ι] (w : ι → ℝ) (pos : ∀ i, 0 ≤ w i) (tot : ∑ i, w i = 1) (N : (V → ZMod 2) →ₗ[ZMod 2] (V → ZMod 2))
    (sym : ∀ u v : V → ZMod 2, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (k : ι → V → Option Bool) (z0 : ι → State V (ZMod 2)) (t : ι → ℕ)
    (R S : ι → Set V) (dis : ∀ i, Disjoint (R i) (S i)) (g : ∀ i, (R i → ZMod 2 × ZMod 2) → ℝ) (h : ∀ i, (S i → ZMod 2 × ZMod 2) → ℝ)
    (hg : ∀ i y, |g i y| ≤ 1) (hh : ∀ i y, |h i y| ≤ 1) :
    |∑ i, w i * mean (z0 i) (free o (k i)) (fun z => g i (look (run N (t i)) (R i) z) * sgn (z.1 o))| +
      |∑ i, w i * mean (z0 i) (free o (k i)) (fun z => h i (look (run N (t i)) (S i) z) * sgn (z.2 o))| ≤ 1 :=
  readers_mix w pos tot (fun i => run N (t i)) (fun i => run_keep N sym (t i)) (fun i => run_onto N (t i)) (fun i => free o (k i)) (fun i => free_null N sym o (k i)) z0 o
    (fun i m hm => by simp [one1, hm]) (fun i m hm => by simp [one2, hm]) R S dis sgn_ne sgn_ne g h hg hh

/-- **Control:** a region that holds everything gives alpha = 1 and beta = 1, for every start of this form, at every time -/
theorem outside (N : (V → ZMod 2) →ₗ[ZMod 2] (V → ZMod 2)) (sym : ∀ u v : V → ZMod 2, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (t : ℕ)
    (z0 : State V (ZMod 2)) (W : Submodule (ZMod 2) (State V (ZMod 2))) : ∃ g h : (↥(Set.univ : Set V) → ZMod 2 × ZMod 2) → ℝ, (∀ y, |g y| ≤ 1) ∧ (∀ y, |h y| ≤ 1) ∧
    mean z0 W (fun z => g (look (run N t) Set.univ z) * sgn (z.1 o)) = 1 ∧ mean z0 W (fun z => h (look (run N t) Set.univ z) * sgn (z.2 o)) = 1 := by
  classical
  have inj : Function.Injective (run (K := ZMod 2) N t) := fun a b e => by
    have : ∀ y, pair y (a - b) = 0 := fun y => by rw [← run_keep N sym t, map_sub, e, sub_self, map_zero]
    exact sub_eq_zero.1 (pair_nondeg.2 _ this)
  let u : (↥(Set.univ : Set V) → ZMod 2 × ZMod 2) → State V (ZMod 2) := fun y =>
    Function.invFun (run (K := ZMod 2) N t) (fun n => (y ⟨n, trivial⟩).1, fun n => (y ⟨n, trivial⟩).2)
  have hu : ∀ z, u (look (run N t) Set.univ z) = z := fun z => Function.leftInverse_invFun inj z
  have b : ∀ x, |sgn x| ≤ 1 := fun x => (AddChar.norm_apply sgn x).le
  have m : ∀ F : State V (ZMod 2) → ℝ, (∀ z, F z = 1) → mean z0 W F = 1 := fun F hF => by
    unfold mean
    simp only [hF, sum_const, card_univ, nsmul_eq_mul, mul_one]
    exact div_self (by exact_mod_cast Fintype.card_ne_zero)
  exact ⟨fun y => sgn ((u y).1 o), fun y => sgn ((u y).2 o), fun y => b _, fun y => b _, m _ fun z => by dsimp only; rw [hu]; exact sq _, m _ fun z => by dsimp only; rw [hu]; exact sq _⟩
end Readers
#print axioms Readers.readers
#print axioms Readers.readers_mix
#print axioms Readers.additive_readers
#print axioms Readers.outside
