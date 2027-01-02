import Mathlib.LinearAlgebra.Matrix.Gershgorin
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Data.Real.Basic
/-! A1.  What devices must lack. -/
open Finset BigOperators
namespace Devices
/-! ### Like devices.  X contents of the body, D of a device, K the one-to-one contact, finitely many contents.  Devices lie in a row, device n has contents `d n`. -/
section like
variable {X D A : Type*}
/-- contact of the body with device n -/
def meet (K : X × D → X × D) (n : ℕ) (z : X × (ℕ → D)) : X × (ℕ → D) := ((K (z.1, z.2 n)).1, Function.update z.2 n (K (z.1, z.2 n)).2)
/-- meet devices i, i+1, …, i+k−1 -/
def go (K : X × D → X × D) (i : ℕ) : ℕ → X × (ℕ → D) → X × (ℕ → D) | 0, z => z | k+1, z => meet K (i+k) (go K i k z)
/-- meet devices i+k−1, …, i -/
def back (K : X × D → X × D) (i : ℕ) : ℕ → X × (ℕ → D) → X × (ℕ → D) | 0, z => z | k+1, z => back K i k (meet K (i+k) z)
theorem go_body (K : X × D → X × D) (s : D) (i : ℕ) : ∀ k (z : X × (ℕ → D)), (∀ n, i ≤ n → z.2 n = s) →
    (go K i k z).1 = (fun y => (K (y, s)).1)^[k] z.1 ∧ (∀ n, n < i ∨ i + k ≤ n → (go K i k z).2 n = z.2 n) ∧
    ∀ j < k, (go K i k z).2 (i+j) = (K ((fun y => (K (y, s)).1)^[j] z.1, s)).2 := by
  intro k; induction k with
  | zero => intro z _; exact ⟨rfl, fun _ _ => rfl, fun j h => absurd h (Nat.not_lt_zero j)⟩
  | succ k ih =>
    intro z h; obtain ⟨a, b, c⟩ := ih z h
    have e : (go K i k z).2 (i+k) = s := by rw [b _ (Or.inr le_rfl)]; exact h _ (Nat.le_add_right i k)
    refine ⟨?_, ?_, ?_⟩
    · simp only [go, meet, e, a]; rw [Function.iterate_succ_apply']
    · intro n hn; simp only [go, meet]; rw [Function.update_of_ne (by omega)]; exact b n (by omega)
    · intro j hj; simp only [go, meet]
      by_cases q : j = k
      · subst q; rw [Function.update_self, e, a]
      · rw [Function.update_of_ne (by omega)]; exact c j (by omega)
/-- undoing looks only at the body and at the devices undone, and returns everything -/
theorem back_go (K L : X × D → X × D) (inv : ∀ z, L (K z) = z) (i : ℕ) : ∀ k (x : X) (d e : ℕ → D), (∀ n, n < i + k → e n = (go K i k (x, d)).2 n) →
    (back L i k ((go K i k (x, d)).1, e)).1 = x ∧ ∀ n, (back L i k ((go K i k (x, d)).1, e)).2 n = if n < i + k then d n else e n := by
  intro k; induction k with
  | zero => intro x d e h; refine ⟨rfl, fun n => ?_⟩; split_ifs with q; exacts [h n q, rfl]
  | succ k ih =>
    intro x d e h
    have en : e (i+k) = (K ((go K i k (x, d)).1, (go K i k (x, d)).2 (i+k))).2 := by rw [h _ (by omega)]; simp [go, meet]
    have m : meet L (i+k) ((go K i (k+1) (x, d)).1, e) = ((go K i k (x, d)).1, Function.update e (i+k) ((go K i k (x, d)).2 (i+k))) := by
      have : (go K i (k+1) (x, d)).1 = (K ((go K i k (x, d)).1, (go K i k (x, d)).2 (i+k))).1 := rfl
      simp only [meet, this, en]; rw [show ((K ((go K i k (x, d)).1, (go K i k (x, d)).2 (i+k))).1, (K ((go K i k (x, d)).1, (go K i k (x, d)).2 (i+k))).2) = K ((go K i k (x, d)).1, (go K i k (x, d)).2 (i+k)) from rfl, inv]
    have unt : ∀ k' (z : X × (ℕ → D)) n, (n < i ∨ i + k' ≤ n) → (go K i k' z).2 n = z.2 n := by
      intro k'; induction k' with
      | zero => intros; rfl
      | succ k' ih' => intro z n hn; simp only [go, meet]; rw [Function.update_of_ne (by omega)]; exact ih' z n (by omega)
    have r := ih x d (Function.update e (i+k) ((go K i k (x, d)).2 (i+k))) (by
      intro n hn; rw [Function.update_of_ne (by omega), h n (by omega)]; simp only [go, meet]; rw [Function.update_of_ne (by omega)])
    simp only [back]; rw [m]; refine ⟨r.1, fun n => ?_⟩
    rw [r.2 n]
    by_cases q : n < i + k
    · rw [if_pos q, if_pos (by omega)]
    · rw [if_neg q]; by_cases q' : n = i + k
      · subst q'; rw [Function.update_self, if_pos (by omega)]; exact unt k _ _ (Or.inr le_rfl)
      · rw [Function.update_of_ne q', if_neg (by omega)]
/-- **Like devices undo every kick.**  Finitely many contents, K one-to-one; whatever the (possibly unknown) contents s of the devices, if all have the same: there are numbers m and p ≥ 1, the same for every s,
so that the body meets m + p like devices and the first m contacts are undone in reverse order; then the body has exactly its old contents, the first m devices are as new,
and each of the other p carries the record of a fact a, provided the contact copies a onto a device with contents s and leaves a as it was. -/
theorem like_devices [Finite X] [Finite D] (K : Equiv.Perm (X × D)) (a : X → A) (r : D → D → A) :
    ∃ m p : ℕ, 0 < p ∧ ∀ s : D, (∀ y, a (K (y, s)).1 = a y ∧ r s (K (y, s)).2 = a y) → ∀ x : X,
      let z := back K.symm 0 m (go K 0 (m+p) (x, fun _ => s))
      z.1 = x ∧ (∀ n < m, z.2 n = s) ∧ ∀ n, m ≤ n → n < m + p → r s (z.2 n) = a x := by
  classical
  let φ : D → X → X := fun s y => (K (y, s)).1
  obtain ⟨m, n, hne, e⟩ := Finite.exists_ne_map_eq_of_infinite fun n : ℕ => fun s => (φ s)^[n]
  wlog h : m < n generalizing m n
  · exact this n m hne.symm e.symm (by omega)
  refine ⟨m, n - m, by omega, ?_⟩
  intro s cp x
  have hm : m + (n - m) = n := by omega
  rw [hm]
  have B := go_body K s 0 n (x, fun _ => s) (fun _ _ => rfl)
  have B' := go_body K s 0 m (x, fun _ => s) (fun _ _ => rfl)
  have same : (go K 0 n (x, fun _ => s)).1 = (go K 0 m (x, fun _ => s)).1 := by rw [B.1, B'.1]; exact (congrFun (congrFun e s) x).symm
  have R := back_go K K.symm (fun z => K.symm_apply_apply z) 0 m x (fun _ => s) (go K 0 n (x, fun _ => s)).2 (by
    intro k hk; have k' : k < m := by omega
    have c1 := B.2.2 k (by omega); have c2 := B'.2.2 k k'; rw [Nat.zero_add] at c1 c2; rw [c1, c2])
  rw [← same] at R
  have keep : ∀ j, a ((φ s)^[j] x) = a x := by intro j; induction j with | zero => rfl | succ j ih => rw [Function.iterate_succ_apply']; exact (cp _).1.trans ih
  refine ⟨R.1, fun k hk => ?_, fun k h1 h2 => ?_⟩
  · have := R.2 k; rw [if_pos (by omega)] at this; exact this
  · have := R.2 k; rw [if_neg (by omega)] at this; refine (congrArg (r s) this).trans ?_
    have c := B.2.2 k h2; rw [Nat.zero_add] at c; rw [c]; exact (cp _).2.trans (keep k)
/-- undoing needs no new ability: it is the same contact repeated -/
theorem undo_is_repeat [Finite X] [Finite D] (K : Equiv.Perm (X × D)) : ∃ n : ℕ, K ^ n = K⁻¹ := by
  refine ⟨orderOf K - 1, ?_⟩
  have h := orderOf_pos K
  rw [eq_inv_iff_mul_eq_one, ← pow_succ, Nat.sub_add_cancel h]; exact pow_orderOf_eq_one K
end like

/-! ### Undoable contacts and a record that doesn't kick -/
/-- **Nothing protected is read into an ordinary record by a contact that can be undone.**  Z: joint contents of body, device and anything else (links allowed), π: the body's own contents; the device's contents are spread as ρ given the body's.
U, V: admitted functions of the whole and of the body.  The contact u and its undoing keep U; the record is ordinary for the whole: r·U ⊆ U.  Then the fact read, as a chance function f of the body's contents, is ordinary. -/
theorem undo {X Z : Type*} [Fintype Z] (U : Submodule ℝ (Z → ℝ)) (V : Submodule ℝ (X → ℝ)) (π : Z → X) (ρ : X → Z → ℝ) (sup : ∀ x z, ρ x z ≠ 0 → π z = x)
    (lift : ∀ v ∈ V, v ∘ π ∈ U) (start : ∀ F ∈ U, (fun x => ∑ z, ρ x z * F z) ∈ V) (u : Equiv.Perm Z) (fwd : ∀ F ∈ U, F ∘ u ∈ U) (bwd : ∀ F ∈ U, F ∘ u.symm ∈ U)
    (r : Z → ℝ) (ord : ∀ F ∈ U, r * F ∈ U) : ∀ v ∈ V, (fun x => ∑ z, ρ x z * r (u z)) * v ∈ V := by
  intro v hv
  have h := start _ (fwd _ (ord _ (bwd _ (lift v hv))))
  convert h using 1; funext x; simp only [Pi.mul_apply, Finset.sum_mul, Function.comp]
  refine Finset.sum_congr rfl fun z _ => ?_
  by_cases q : ρ x z = 0
  · simp [q]
  · rw [Equiv.symm_apply_apply, sup x z q]; ring

/-! ### How small can a protecting kick be? -/
/-- A kick that leads every content x with a chance above one half to one content σ x, where σ is one-to-one, wipes nothing out.  σ = 1: the body is left alone in more than half of the runs.
General σ: the device has one of its contents with a chance above one half, and a device with this content moves the body's contents one-to-one. -/
theorem half {X : Type*} [Fintype X] [DecidableEq X] (M : Matrix X X ℝ) (σ : Equiv.Perm X) (pos : ∀ x y, 0 ≤ M x y) (one : ∀ x, ∑ y, M x y = 1) (h : ∀ x, 1/2 < M x (σ x)) : Function.Injective M.mulVecLin := by
  let N : Matrix X X ℝ := M.submatrix id σ
  have d : N.det ≠ 0 := det_ne_zero_of_sum_row_lt_diag fun k => by
    have t : ∑ y, N k y = 1 := (Equiv.sum_comp σ fun y => M k y).trans (one k)
    rw [← Finset.add_sum_erase _ _ (mem_univ k)] at t
    have n : ∑ j ∈ univ.erase k, ‖N k j‖ = ∑ j ∈ univ.erase k, N k j := Finset.sum_congr rfl fun j _ => Real.norm_of_nonneg (pos k (σ j))
    have hk : 1/2 < N k k := h k
    have hn : ‖N k k‖ = N k k := Real.norm_of_nonneg (pos k (σ k))
    rw [n, hn]; linarith
  have i := Matrix.mulVec_injective_of_isUnit ((Matrix.isUnit_iff_isUnit_det N).2 d.isUnit)
  have e : ∀ f : X → ℝ, N.mulVec (f ∘ σ) = M.mulVec f := fun f => funext fun x => Equiv.sum_comp σ fun y => M x y * f y
  intro f g hfg
  have := i (((e f).trans hfg).trans (e g).symm)
  funext x; simpa using congrFun this (σ.symm x)
/-- **The same for endless contents and any law.**  E: bounded functions of the contents (any Banach space), V a closed space of them, M the kick, P the sorting by an answer.  V is kept by M and by P∘M.
If ‖1 − M‖ < 1 (for a law with chances: every content is left alone in more than half of the runs, by a margin), then P keeps V: the fact is ordinary. -/
theorem gentle_ordinary {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] (V : Submodule ℝ E) (cV : IsClosed (V : Set E)) (M P : E →L[ℝ] E) (small : ‖1 - M‖ < 1)
    (kM : ∀ v ∈ V, M v ∈ V) (kP : ∀ v ∈ V, P (M v) ∈ V) : ∀ v ∈ V, P v ∈ V := by
  intro v hv
  let t := 1 - M
  have s : Summable fun n : ℕ => t ^ n := summable_geometric_of_norm_lt_one small
  have tV : ∀ n : ℕ, (t ^ n) v ∈ V := by
    intro n; induction n with
    | zero => simpa using hv
    | succ n ih => rw [pow_succ']; exact V.sub_mem ih (kM _ ih)
  have sv : HasSum (fun n : ℕ => (t ^ n) v) ((∑' n : ℕ, t ^ n) v) := (ContinuousLinearMap.apply ℝ E v).hasSum s.hasSum
  have w : (∑' n : ℕ, t ^ n) v ∈ V := by
    refine cV.mem_of_tendsto sv (Filter.Eventually.of_forall fun S => V.sum_mem fun n _ => tV n)
  have g : (1 - t) * ∑' n : ℕ, t ^ n = 1 := mul_neg_geom_series t small
  have e : M ((∑' n : ℕ, t ^ n) v) = v := by
    have := congrArg (fun f : E →L[ℝ] E => f v) g; simpa [t] using this
  have := kP _ w; rwa [e] at this
end Devices
#print axioms Devices.like_devices
#print axioms Devices.undo_is_repeat
#print axioms Devices.undo
#print axioms Devices.half
#print axioms Devices.gentle_ordinary
