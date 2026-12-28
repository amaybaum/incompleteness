import Mathlib.LinearAlgebra.SesquilinearForm.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic

/-! # What protects a restriction on knowledge: a conserved form and a balanced start

A whole is described by a module `V` of linear functions of its hidden state, with a form `ω`. A set of
functions whose values are certain is a submodule `K` (*knowledge*). It is *balanced* if `ω` is zero on it.

* `Conserves.balanced`, `Conserves.gram`: a law that conserves `ω` keeps knowledge balanced, and never
  creates a pair of known functions whose value of `ω` was not already there at the start.
* `rest_gram`: the same given written records, in one branch of an experiment, where the records fix which
  steps are taken. Whatever an observer knows for certain of the rest, given records that are compatible
  with each other, has the table of `ω` of functions known at the start. The records' compatibility is an
  assumption, and only certain knowledge is covered.
* `lattice_conserves` (on states, for finitely many sites): the second-order lattice law `x' = A x - y`, `y' = x` with symmetric `A` conserves
  such a form, over every commutative ring; over two elements this is `x' = A x + y`.
* `copy_breaks`: one copy without back-action does not conserve it.
* `sharp_limit`: a common hidden state of two separated cells that answer two complementary questions
  alike allows a third question `b` with correlations `α`, `β` only if `|α| + |β| ≤ 1`.
* `tilt`: perfect records, a visible link and sharp questions at every small tilt cannot all come from
  common hidden states with free choices.
* `additive_gap`: from a balanced start an additive law gives additive answers no Bell value strictly between
  `2` and `3`, even if each side depends on the other side's setting. -/
namespace OIBridge.Balance

section form
variable {F V : Type*} [CommRing F] [AddCommGroup V] [Module F V] (ω : V →ₗ[F] V →ₗ[F] F)

/-- the known functions are pairwise compatible -/
def Balanced (K : Submodule F V) : Prop := ∀ f ∈ K, ∀ g ∈ K, ω f g = 0

/-- a law conserves the form -/
def Conserves (A : V →ₗ[F] V) : Prop := ∀ f g, ω (A f) (A g) = ω f g

variable {ω}

theorem Conserves.comp {A B : V →ₗ[F] V} (hA : Conserves ω A) (hB : Conserves ω B) :
    Conserves ω (A ∘ₗ B) := fun f g => (hA _ _).trans (hB f g)

/-- any sequence of such laws; in one branch of an experiment the steps are fixed by the records -/
theorem conserves_run (L : List (V →ₗ[F] V)) (h : ∀ A ∈ L, Conserves ω A) :
    Conserves ω (L.foldr (fun A B => A ∘ₗ B) LinearMap.id) := by
  induction L with
  | nil => exact fun _ _ => rfl
  | cons A L ih =>
    exact (h A (by simp)).comp (ih fun B hB => h B (by simp [hB]))

theorem Conserves.balanced {A : V →ₗ[F] V} (hA : Conserves ω A) {K : Submodule F V} (hK : Balanced ω K) :
    Balanced ω (K.map A) := by
  rintro _ ⟨f, hf, rfl⟩ _ ⟨g, hg, rfl⟩
  rw [hA]; exact hK f hf g hg

/-- **Nothing new.** Every table of values of `ω` among functions known later was there at the start. -/
theorem Conserves.gram {A : V →ₗ[F] V} (hA : Conserves ω A) {K : Submodule F V} {ι : Type*} (f : ι → V)
    (hf : ∀ i, f i ∈ K.map A) : ∃ v : ι → V, (∀ i, v i ∈ K) ∧ ∀ i j, ω (v i) (v j) = ω (f i) (f j) := by
  choose v hv e using hf
  exact ⟨v, hv, fun i j => by rw [← e i, ← e j, hA]⟩

/-- **Nothing new, given the records.** `M` are the written records: compatible with each other and with
every function in `R`, the rest. A function of the rest is known, given the records, if it is a sum of a
function known without them and of records. Known functions of the rest have a table of values of `ω` that
was there at the start. -/
theorem rest_gram {A : V →ₗ[F] V} (hA : Conserves ω A) {K M R : Submodule F V} (hM : Balanced ω M)
    (hMR : ∀ m ∈ M, ∀ r ∈ R, ω m r = 0 ∧ ω r m = 0) {ι : Type*} (f : ι → V)
    (hR : ∀ i, f i ∈ R) (hf : ∀ i, f i ∈ K.map A ⊔ M) :
    ∃ v : ι → V, (∀ i, v i ∈ K) ∧ ∀ i j, ω (v i) (v j) = ω (f i) (f j) := by
  have : ∀ i, ∃ v ∈ K, ∃ m ∈ M, A v + m = f i := fun i => by
    obtain ⟨_, ⟨v, hv, rfl⟩, m, hm, e⟩ := Submodule.mem_sup.1 (hf i)
    exact ⟨v, hv, m, hm, e⟩
  choose v hv m hm e using this
  refine ⟨v, hv, fun i j => ?_⟩
  have ev : ∀ i, A (v i) = f i - m i := fun i => by rw [← e i]; abel
  rw [← hA, ev, ev]
  simp only [map_sub, LinearMap.sub_apply, (hMR _ (hm i) _ (hR j)).1, (hMR _ (hm j) _ (hR i)).2,
    hM _ (hm i) _ (hm j), sub_zero]

/-- **The protection.** From a balanced start nobody ever knows two functions of the rest with a nonzero
value of `ω`, whatever records they have written and used. -/
theorem protected_rest {A : V →ₗ[F] V} (hA : Conserves ω A) {K M R : Submodule F V} (hK : Balanced ω K)
    (hM : Balanced ω M) (hMR : ∀ m ∈ M, ∀ r ∈ R, ω m r = 0 ∧ ω r m = 0) :
    Balanced ω ((K.map A ⊔ M) ⊓ R) := by
  intro f hf g hg
  obtain ⟨v, hv, e⟩ := rest_gram hA hM hMR ![f, g] (by intro i; fin_cases i; exacts [hf.2, hg.2])
    (by intro i; fin_cases i; exacts [hf.1, hg.1])
  have := e 0 1
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one] at this
  rw [← this]; exact hK _ (hv 0) _ (hv 1)
end form

section lattice
variable {F ι : Type*} [CommRing F] [Fintype ι]
open Matrix

/-- the form that pairs the present slice of one state with the previous slice of the other -/
def slices (s t : (ι → F) × (ι → F)) : F := s.1 ⬝ᵥ t.2 - s.2 ⬝ᵥ t.1

/-- the lattice law of second order -/
def latticeStep (A : Matrix ι ι F) (s : (ι → F) × (ι → F)) : (ι → F) × (ι → F) := (A *ᵥ s.1 - s.2, s.1)

/-- **The lattice law conserves the form** for every symmetric rule. -/
theorem lattice_conserves (A : Matrix ι ι F) (hA : A.IsSymm) (s t) :
    slices (latticeStep A s) (latticeStep A t) = slices s t := by
  have h : (A *ᵥ s.1) ⬝ᵥ t.1 = s.1 ⬝ᵥ (A *ᵥ t.1) := by
    rw [dotProduct_mulVec, ← mulVec_transpose, hA.eq]
  simp only [slices, latticeStep, sub_dotProduct, dotProduct_sub, h]
  ring

/-- over two elements this is the rule "sum of the neighbours, plus the previous value" -/
theorem latticeStep_two (A : Matrix ι ι (ZMod 2)) (s) : latticeStep A s = (A *ᵥ s.1 + s.2, s.1) := by
  have : ∀ x y : ZMod 2, x - y = x + y := by decide
  ext i <;> simp [latticeStep, this]

/-- the same form on two cells with entries `(q₁, p₁)`, `(q₂, p₂)`; a copy `q₂ += q₁` without the
back-action on `p₁` does not conserve it, with the back-action it does -/
theorem copy_breaks :
    (∃ s t : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2),
      slices (![s.1 0, s.1 1 + s.1 0], s.2) (![t.1 0, t.1 1 + t.1 0], t.2) ≠ slices s t) ∧
    ∀ s t : (Fin 2 → ZMod 2) × (Fin 2 → ZMod 2),
      slices (![s.1 0, s.1 1 + s.1 0], ![s.2 0 - s.2 1, s.2 1])
        (![t.1 0, t.1 1 + t.1 0], ![t.2 0 - t.2 1, t.2 1]) = slices s t := by
  refine ⟨⟨(![1, 0], ![0, 0]), (![0, 0], ![0, 1]), ?_⟩, fun s t => ?_⟩
  · simp [slices, dotProduct, Fin.sum_univ_two]
  · simp only [slices, dotProduct, Fin.sum_univ_two, cons_val_zero, cons_val_one]; ring
end lattice

section limit
variable {Λ : Type*} [Fintype Λ]

/-- mean value over a common hidden state -/
def mean (p : Λ → ℝ) (f : Λ → ℝ) : ℝ := ∑ l, p l * f l

/-- **The limit for a third question.** Two separated cells answer from a common hidden state with chances
`p`. The first cell answers `Q` or `b`, the second `Q'` or `P'`, all `±1`. If `Q` always agrees with
`Q'` and has correlation `0` with `P'`, then `b` has correlations `α`, `β` with `Q'`, `P'`
only if `|α| + |β| ≤ 1`. -/
theorem sharp_limit (p Q b Q' P' : Λ → ℝ) (hp : ∀ l, 0 ≤ p l) (h1 : ∑ l, p l = 1)
    (hQ : ∀ l, Q l = 1 ∨ Q l = -1) (hb : ∀ l, b l = 1 ∨ b l = -1)
    (hQ' : ∀ l, Q' l = 1 ∨ Q' l = -1) (hP' : ∀ l, P' l = 1 ∨ P' l = -1)
    (agree : mean p (fun l => Q l * Q' l) = 1) (free : mean p (fun l => Q l * P' l) = 0) :
    |mean p (fun l => b l * Q' l)| + |mean p (fun l => b l * P' l)| ≤ 1 := by
  -- `Q' P'` has mean zero
  have z : mean p (fun l => Q' l * P' l) = 0 := by
    have h0 : ∑ l, p l * (1 - Q l * Q' l) = 0 := by
      have : ∑ l, p l * (1 - Q l * Q' l) = ∑ l, p l - mean p (fun l => Q l * Q' l) := by
        rw [mean, ← Finset.sum_sub_distrib]; exact Finset.sum_congr rfl fun l _ => by ring
      rw [this, h1, agree]; ring
    have h2 : ∀ l, p l * (1 - Q l * Q' l) = 0 := fun l => by
      refine (Finset.sum_eq_zero_iff_of_nonneg fun l _ => ?_).1 h0 l (Finset.mem_univ l)
      refine mul_nonneg (hp l) ?_
      rcases hQ l with h | h <;> rcases hQ' l with h' | h' <;> rw [h, h'] <;> norm_num
    rw [← free, mean, mean]
    refine Finset.sum_congr rfl fun l _ => ?_
    have := h2 l
    rcases hQ l with h | h <;> rcases hQ' l with h' | h' <;> rw [h, h'] at this <;> rw [h, h'] <;>
      first | rfl | rw [show p l = 0 by linarith, zero_mul, zero_mul]
  have key : ∀ s t : ℝ, (s = 1 ∨ s = -1) → (t = 1 ∨ t = -1) →
      s * mean p (fun l => b l * Q' l) + t * mean p (fun l => b l * P' l) ≤ 1 := by
    intro s t hs ht
    have e : s * mean p (fun l => b l * Q' l) + t * mean p (fun l => b l * P' l) =
        ∑ l, p l * (b l * (s * Q' l + t * P' l)) := by
      rw [mean, mean, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun l _ => by ring
    have e' : (1 : ℝ) = ∑ l, p l * (1 + s * t * (Q' l * P' l)) := by
      have : ∑ l, p l * (1 + s * t * (Q' l * P' l)) = ∑ l, p l + s * t * mean p (fun l => Q' l * P' l) := by
        rw [mean, Finset.mul_sum, ← Finset.sum_add_distrib]; exact Finset.sum_congr rfl fun l _ => by ring
      rw [this, z, h1]; ring
    rw [e, e']
    refine Finset.sum_le_sum fun l _ => mul_le_mul_of_nonneg_left ?_ (hp l)
    rcases hb l with h | h <;> rcases hQ' l with h' | h' <;> rcases hP' l with h'' | h'' <;>
      rcases hs with rfl | rfl <;> rcases ht with rfl | rfl <;> rw [h, h', h''] <;> norm_num
  rcases abs_cases (mean p (fun l => b l * Q' l)) with ⟨h, -⟩ | ⟨h, -⟩ <;>
    rcases abs_cases (mean p (fun l => b l * P' l)) with ⟨h', -⟩ | ⟨h', -⟩ <;> rw [h, h']
  · simpa using key 1 1 (.inl rfl) (.inl rfl)
  · simpa using key 1 (-1) (.inl rfl) (.inr rfl)
  · simpa using key (-1) 1 (.inr rfl) (.inl rfl)
  · simpa using key (-1) (-1) (.inr rfl) (.inr rfl)

/-- Bell's inequality in the form of Clauser, Horne, Shimony and Holt -/
theorem chsh (p a n r b : Λ → ℝ) (hp : ∀ l, 0 ≤ p l) (h1 : ∑ l, p l = 1) (ha : ∀ l, |a l| ≤ 1)
    (hn : ∀ l, |n l| ≤ 1) (hr : ∀ l, |r l| ≤ 1) (hb : ∀ l, |b l| ≤ 1) :
    mean p (fun l => a l * r l) + mean p (fun l => a l * b l) + mean p (fun l => n l * b l) -
      mean p (fun l => n l * r l) ≤ 2 := by
  have e : mean p (fun l => a l * r l) + mean p (fun l => a l * b l) + mean p (fun l => n l * b l) -
      mean p (fun l => n l * r l) = ∑ l, p l * (a l * (r l + b l) + n l * (b l - r l)) := by
    simp only [mean]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun l _ => by ring
  have e' : (2 : ℝ) = ∑ l, p l * 2 := by rw [← Finset.sum_mul, h1, one_mul]
  rw [e, e']
  refine Finset.sum_le_sum fun l _ => mul_le_mul_of_nonneg_left ?_ (hp l)
  have h2 : ∀ x y : ℝ, |x| ≤ 1 → x * y ≤ |y| := fun x y hx => by
    calc x * y ≤ |x * y| := le_abs_self _
      _ = |x| * |y| := abs_mul _ _
      _ ≤ 1 * |y| := mul_le_mul_of_nonneg_right hx (abs_nonneg _)
      _ = |y| := one_mul _
  have h3 := h2 _ (r l + b l) (ha l)
  have h4 := h2 _ (b l - r l) (hn l)
  have h5 := abs_le.1 (hr l)
  have h6 := abs_le.1 (hb l)
  rcases abs_cases (r l + b l) with ⟨h, -⟩ | ⟨h, -⟩ <;> rcases abs_cases (b l - r l) with ⟨h', -⟩ | ⟨h', -⟩ <;>
    rw [h] at h3 <;> rw [h'] at h4 <;> linarith

/-- **A sharp question at a small tilt.** The recorder's question `r` always agrees with the question `a`
of the cell, and the questions `n` of the cell and `w` of the recorder at right angles have correlation
`γ`. If for every small angle the recorder also answers the question tilted from `r` towards `w`, with the
correlations `cos` and `γ sin`, and everything comes from common hidden states with free choices, then
`γ = 0`: the link is not visible. -/
theorem tilt (γ δ : ℝ) (hδ : 0 < δ) (h : ∀ θ, 0 < θ → θ < δ → ∃ (Λ : Type) (_ : Fintype Λ) (p a n r b : Λ → ℝ),
      (∀ l, 0 ≤ p l) ∧ ∑ l, p l = 1 ∧ (∀ l, |a l| ≤ 1) ∧ (∀ l, |n l| ≤ 1) ∧ (∀ l, |r l| ≤ 1) ∧ (∀ l, |b l| ≤ 1) ∧
      mean p (fun l => a l * r l) = 1 ∧ mean p (fun l => n l * r l) = 0 ∧
      mean p (fun l => a l * b l) = Real.cos θ ∧ mean p (fun l => n l * b l) = γ * Real.sin θ) : γ = 0 := by
  have key : ∀ θ, 0 < θ → θ < δ → |γ| * Real.sin θ ≤ 1 - Real.cos θ ∨ Real.sin θ < 0 := by
    intro θ h0 h1
    by_cases hs : Real.sin θ < 0
    · exact .inr hs
    refine .inl ?_
    obtain ⟨Λ, _, p, a, n, r, b, hp, hs1, ha, hn, hr, hb, e1, e2, e3, e4⟩ := h θ h0 h1
    have c1 := chsh p a n r b hp hs1 ha hn hr hb
    have c2 := chsh p a (fun l => -n l) r b hp hs1 ha (fun l => by rw [abs_neg]; exact hn l) hr hb
    have m : ∀ f : Λ → ℝ, mean p (fun l => -n l * f l) = -mean p (fun l => n l * f l) := fun f => by
      simp only [mean]; rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun l _ => by ring
    rw [m, m] at c2
    rw [e1, e2, e3, e4] at c1 c2
    rcases abs_cases γ with ⟨g, -⟩ | ⟨g, -⟩ <;> rw [g] <;> linarith
  by_contra hγ
  have hg : 0 < |γ| := abs_pos.2 hγ
  -- a tilt smaller than `|γ|`
  let θ := min (δ / 2) (min 1 |γ|)
  have t0 : 0 < θ := lt_min (by linarith) (lt_min one_pos hg)
  have t1 : θ ≤ 1 := (min_le_right _ _).trans (min_le_left _ _)
  have t2 : θ ≤ |γ| := (min_le_right _ _).trans (min_le_right _ _)
  have t3 : θ < δ := (min_le_left _ _).trans_lt (by linarith)
  have s1 := Real.sin_gt_sub_cube t0
  have s2 := Real.one_sub_sq_div_two_le_cos (x := θ)
  have s3 : θ * (3 / 4) ≤ Real.sin θ := by nlinarith [mul_pos t0 t0, mul_nonneg t0.le (sub_nonneg.2 (mul_le_one₀ t1 t0.le t1))]
  rcases key θ t0 t3 with k | k
  · have : |γ| * (θ * (3 / 4)) ≤ θ ^ 2 / 2 := by
      have := mul_le_mul_of_nonneg_left s3 hg.le
      linarith
    nlinarith [mul_pos hg t0, mul_le_mul_of_nonneg_right t2 t0.le]
  · linarith [mul_pos t0 (show (0 : ℝ) < 3 / 4 by norm_num)]
end limit

section even
variable {G : Type*} [AddCommGroup G] [Fintype G]

/-- mean of the sign `(-1) ^ (L s + c)` over all start states `s`, each equally likely -/
noncomputable def signMean (L : G →+ ZMod 2) (c : ZMod 2) : ℝ :=
  (∑ s, if L s + c = 0 then (1 : ℝ) else -1) / Fintype.card G

/-- **All or nothing.** From a balanced start an additive law gives additive answers only the
correlations `1`, `-1` and `0`. -/
theorem signMean_mem (L : G →+ ZMod 2) (c : ZMod 2) :
    signMean L c = 1 ∨ signMean L c = -1 ∨ signMean L c = 0 := by
  have hc : (Fintype.card G : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have two : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  by_cases h : ∀ s, L s = 0
  · rcases two c with rfl | rfl
    · refine .inl ?_
      rw [signMean, div_eq_one_iff_eq hc]; simp [h]
    · refine .inr (.inl ?_)
      rw [signMean, div_eq_iff hc]; simp [h]
  · refine .inr (.inr ?_)
    push Not at h
    obtain ⟨t, ht⟩ := h
    have ht1 : L t = 1 := (two _).resolve_left ht
    rw [signMean, div_eq_zero_iff]; left
    have e : ∑ s, (if L s + c = 0 then (1 : ℝ) else -1) = ∑ s, (if L (s + t) + c = 0 then (1 : ℝ) else -1) :=
      (Equiv.sum_comp (Equiv.addRight t) fun s => if L s + c = 0 then (1 : ℝ) else -1).symm
    have e' : ∀ s, (if L (s + t) + c = 0 then (1 : ℝ) else -1) = -(if L s + c = 0 then (1 : ℝ) else -1) := fun s => by
      rw [map_add, ht1]
      have k : ∀ x c : ZMod 2, (if x + 1 + c = 0 then (1 : ℝ) else -1) = -(if x + c = 0 then (1 : ℝ) else -1) := by
        intro x c
        rcases two x with rfl | rfl <;> rcases two c with rfl | rfl <;>
          simp [show (1 : ZMod 2) + 1 = 0 by decide]
      exact k _ _
    simp only [e', Finset.sum_neg_distrib] at e
    linarith

/-- **Additive laws from a balanced start miss the quantum value, whatever is wired to what.** "Balanced"
here means uniform on a finite group. For every
choice of settings the product of the two answers is an additive function of the start, plus a constant;
it may depend on both settings in any way, so remote influence is allowed. Then the Bell value never lies
strictly between `2` and `3`; in particular it is not `2 √2`. -/
theorem additive_gap (L : Fin 2 → Fin 2 → G →+ ZMod 2) (c : Fin 2 → Fin 2 → ZMod 2) :
    ¬ (2 < signMean (L 0 0) (c 0 0) + signMean (L 0 1) (c 0 1) + signMean (L 1 0) (c 1 0) - signMean (L 1 1) (c 1 1) ∧
      signMean (L 0 0) (c 0 0) + signMean (L 0 1) (c 0 1) + signMean (L 1 0) (c 1 0) - signMean (L 1 1) (c 1 1) < 3) := by
  rintro ⟨h1, h2⟩
  rcases signMean_mem (L 0 0) (c 0 0) with a | a | a <;> rcases signMean_mem (L 0 1) (c 0 1) with b | b | b <;>
    rcases signMean_mem (L 1 0) (c 1 0) with d | d | d <;> rcases signMean_mem (L 1 1) (c 1 1) with e | e | e <;>
    rw [a, b, d, e] at h1 h2 <;> revert h1 h2 <;> norm_num
end even

end OIBridge.Balance

#print axioms OIBridge.Balance.rest_gram
#print axioms OIBridge.Balance.protected_rest
#print axioms OIBridge.Balance.lattice_conserves
#print axioms OIBridge.Balance.copy_breaks
#print axioms OIBridge.Balance.sharp_limit
#print axioms OIBridge.Balance.tilt
#print axioms OIBridge.Balance.additive_gap
