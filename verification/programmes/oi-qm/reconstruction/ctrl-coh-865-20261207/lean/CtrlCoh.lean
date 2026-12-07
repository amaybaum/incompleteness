/-
  CTRL-COH (#865): physically available coherent transformations.

  Kernel statements of the unit's targets, in the order fixed by the plan (§7):
  E1 (coarse image, forward direction; separation), E2 (i)-(ii), T2, T2' (sufficient
  direction), then T1. The derivations not formalized here are listed in RESULT.md.

  Reused kernel result: `OIBridge.EquivalenceChain.isPermMatrix_of_stochastic_inverse`.
-/
import Mathlib.Analysis.Convex.KreinMilman
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Convex.StdSimplex
import Mathlib.Analysis.LocallyConvex.WithSeminorms
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.Data.ZMod.QuotientGroup
import Mathlib.NumberTheory.Real.Irrational
import OIBridge.EquivalenceChain

namespace OIBridge.CtrlCoh

open Finset

/-! ## E1. Coarse image of a fine permutation under fibre-uniform preparations -/

section CoarseImage

variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] (c : X → Y)

/-- The fibre `F_y = c⁻¹(y)` of the coarse map. -/
def fibre (y : Y) : Finset X := {x | c x = y}

/-- The transport count `N_σ[y', y] = |σ(F_y) ∩ F_{y'}|`. -/
def tcount (σ : Equiv.Perm X) (y' y : Y) : ℕ := #{x ∈ fibre c y | c (σ x) = y'}

/-- Column marginal of the transport count: `∑_{y'} N_σ[y', y] = |F_y|`. -/
theorem tcount_colsum (σ : Equiv.Perm X) (y : Y) :
    ∑ y', tcount c σ y' y = #(fibre c y) :=
  (card_eq_sum_card_fiberwise (f := fun x => c (σ x)) (t := univ)
    (fun _ _ => mem_coe.2 (mem_univ _))).symm

/-- Row marginal of the transport count: `∑_y N_σ[y', y] = |F_{y'}|`. -/
theorem tcount_rowsum (σ : Equiv.Perm X) (y' : Y) :
    ∑ y, tcount c σ y' y = #(fibre c y') := by
  have h1 : #({x | c (σ x) = y'} : Finset X) = ∑ y, tcount c σ y' y := by
    rw [card_eq_sum_card_fiberwise (f := c) (t := univ)
      (fun _ _ => mem_coe.2 (mem_univ _))]
    refine sum_congr rfl fun y _ => ?_
    unfold tcount fibre
    congr 1
    ext x
    simp [and_comm]
  rw [← h1]
  refine card_bij (fun x _ => σ x) (fun x hx => by simpa [fibre] using hx)
    (fun _ _ _ _ h => σ.injective h) (fun z hz => ⟨σ.symm z, by simpa [fibre] using hz, by simp⟩)

/-- The coarse operation of `σ` under fibre-uniform preparations:
`A_σ[y', y] = |σ(F_y) ∩ F_{y'}| / |F_y|`. -/
def coarseOp (σ : Equiv.Perm X) (y' y : Y) : ℚ := (tcount c σ y' y : ℚ) / #(fibre c y)

/-- The probability that the coarse test `t` fires after `σ`, for the uniform law on `F_y`. -/
def coarseProb (σ : Equiv.Perm X) (y : Y) (t : Finset Y) : ℚ :=
  (#{x ∈ fibre c y | c (σ x) ∈ t} : ℚ) / #(fibre c y)

/-- The coarse statistics of `σ` under a fibre-uniform preparation are read from `A_σ`. -/
theorem coarseProb_eq_sum (σ : Equiv.Perm X) (y : Y) (t : Finset Y) :
    coarseProb c σ y t = ∑ y' ∈ t, coarseOp c σ y' y := by
  unfold coarseProb coarseOp
  rw [← sum_div]
  congr 1
  rw [card_eq_sum_card_fiberwise (f := fun x => c (σ x)) (t := t)
    (fun x hx => by simp only [coe_filter, Set.mem_ofPred_eq] at hx; exact hx.2)]
  push_cast
  refine sum_congr rfl fun y' hy' => ?_
  unfold tcount
  congr 2
  ext x
  constructor
  · intro h; simp only [mem_filter] at h ⊢; exact ⟨h.1.1, h.2⟩
  · intro h; simp only [mem_filter] at h ⊢; exact ⟨⟨h.1, h.2 ▸ hy'⟩, h.2⟩

/-- **E1, forward direction.** The coarse operation of every fine permutation is a lattice
point of the transport polytope with marginals `(|F_y|)`: `N_σ` is a nonnegative integer
matrix with column sums `|F_y|` and row sums `|F_{y'}|`, and `A_σ = N_σ / |F_y|`. -/
theorem coarseOp_transport (σ : Equiv.Perm X) :
    (∀ y, ∑ y', tcount c σ y' y = #(fibre c y)) ∧
    (∀ y', ∑ y, tcount c σ y' y = #(fibre c y')) ∧
    (∀ y' y, coarseOp c σ y' y * #(fibre c y) = tcount c σ y' y ∨ #(fibre c y) = 0) := by
  refine ⟨tcount_colsum c σ, tcount_rowsum c σ, fun y' y => ?_⟩
  by_cases h : #(fibre c y) = 0
  · exact Or.inr h
  · left
    unfold coarseOp
    have : ((#(fibre c y) : ℕ) : ℚ) ≠ 0 := by exact_mod_cast h
    field_simp

/-- Each column of `A_σ` with a nonempty fibre is a probability vector. -/
theorem coarseOp_column (σ : Equiv.Perm X) (y : Y) (hy : (fibre c y).Nonempty) :
    (∀ y', 0 ≤ coarseOp c σ y' y) ∧ ∑ y', coarseOp c σ y' y = 1 := by
  refine ⟨fun y' => by unfold coarseOp; positivity, ?_⟩
  unfold coarseOp
  rw [← sum_div, ← Nat.cast_sum, tcount_colsum]
  have : ((#(fibre c y) : ℕ) : ℚ) ≠ 0 := by exact_mod_cast hy.card_pos.ne'
  exact div_self this

/-- **E1, mixtures.** For a mixture of fibre-uniform preparations with weights `w`, the
difference of test probabilities is the `w`-average of the fibre differences, so its size is at
most the largest fibre difference: the maximum defining `d₀` is attained on single fibres. -/
theorem hres_mixture_le {ι : Type*} (s : Finset ι) (w D : ι → ℚ) (hw : ∀ i ∈ s, 0 ≤ w i)
    (h1 : ∑ i ∈ s, w i = 1) (B : ℚ) (hB : ∀ i ∈ s, |D i| ≤ B) :
    |∑ i ∈ s, w i * D i| ≤ B := by
  calc |∑ i ∈ s, w i * D i| ≤ ∑ i ∈ s, |w i * D i| := abs_sum_le_sum_abs _ _
    _ = ∑ i ∈ s, w i * |D i| := sum_congr rfl fun i hi => by rw [abs_mul, abs_of_nonneg (hw i hi)]
    _ ≤ ∑ i ∈ s, w i * B := sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (hB i hi) (hw i hi)
    _ = B := by rw [← sum_mul, h1, one_mul]

/-! ### E1, separation: point-mass preparations -/

/-- The outcome of the coarse test `t` after `σ`, for the point mass at `x`. -/
def ptProb (σ : Equiv.Perm X) (x : X) (t : Finset Y) : ℚ := if c (σ x) ∈ t then 1 else 0

/-- The point-mass operational distance `d_pt(σ, τ)`: the largest difference of coarse test
probabilities over point-mass preparations and coarse tests. -/
def dpt [Nonempty X] (σ τ : Equiv.Perm X) : ℚ :=
  (univ : Finset (X × Finset Y)).sup' univ_nonempty
    (fun p => |ptProb c σ p.1 p.2 - ptProb c τ p.1 p.2|)

/-- **E1, separation.** `d_pt(σ, id)` is `0` when `c ∘ σ = c` and `1` otherwise. -/
theorem dpt_id [Nonempty X] (σ : Equiv.Perm X) :
    dpt c σ 1 = if (∀ x, c (σ x) = c x) then 0 else 1 := by
  unfold dpt
  split_ifs with h
  · refine le_antisymm (sup'_le _ _ fun p _ => ?_) ?_
    · show |ptProb c σ p.1 p.2 - ptProb c 1 p.1 p.2| ≤ 0
      have e : ptProb c σ p.1 p.2 = ptProb c 1 p.1 p.2 := by unfold ptProb; rw [h p.1]; rfl
      rw [e, sub_self, abs_zero]
    · obtain ⟨x⟩ := ‹Nonempty X›
      exact le_trans (abs_nonneg _)
        (le_sup' (fun p : X × Finset Y => |ptProb c σ p.1 p.2 - ptProb c 1 p.1 p.2|)
          (mem_univ (x, (∅ : Finset Y))))
  · push Not at h
    obtain ⟨x, hx⟩ := h
    refine le_antisymm (sup'_le _ _ fun p _ => ?_) ?_
    · unfold ptProb; split_ifs <;> norm_num
    · refine le_trans ?_ (le_sup' (fun p : X × Finset Y =>
        |ptProb c σ p.1 p.2 - ptProb c 1 p.1 p.2|) (mem_univ (x, ({c x} : Finset Y))))
      simp [ptProb, hx]

/-- **E1, separation (fine records).** With the identity coarse map the distance is the
fine-record distance `d_fine`, and `d_fine(σ, id) = 1` for every `σ ≠ id`. -/
theorem dfine_id [Nonempty X] (σ : Equiv.Perm X) :
    dpt (id : X → X) σ 1 = if σ = 1 then 0 else 1 := by
  rw [dpt_id]
  congr 1
  simp only [id, Equiv.Perm.ext_iff, Equiv.Perm.coe_one]

end CoarseImage

/-! ## T2 and E2(i): affine maps of a polytope that preserve a finite generating set -/

section Polytope

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Two affine maps that agree on `s` agree on its convex hull. -/
theorem eqOn_convexHull {f g : V →ᵃ[ℝ] V} {s : Set V} (h : s.EqOn f g) :
    (convexHull ℝ s).EqOn f g :=
  (AffineMap.eqOn_affineSpan h).mono (convexHull_subset_affineSpan s)

/-- Restrictions to `conv S` of affine maps that send a finite set `S` into itself form a
finite set. -/
theorem finite_restrict_of_mapsTo {S : Set V} (hS : S.Finite) (G : Set (V →ᵃ[ℝ] V))
    (hG : ∀ g ∈ G, Set.MapsTo g S S) :
    ((fun g : V →ᵃ[ℝ] V => (convexHull ℝ S).restrict g) '' G).Finite := by
  have : Finite S := hS.to_subtype
  let ψ : ((convexHull ℝ S) → V) → (S → V) :=
    fun r p => r ⟨p.1, subset_convexHull ℝ S p.2⟩
  refine Set.Finite.of_finite_image (f := ψ) ?_ ?_
  · refine (Set.finite_range (fun φ : S → S => fun p => (φ p : V))).subset ?_
    rintro _ ⟨_, ⟨g, hg, rfl⟩, rfl⟩
    exact ⟨fun p => ⟨g p, hG g hg p.2⟩, rfl⟩
  · rintro _ ⟨g, hg, rfl⟩ _ ⟨g', hg', rfl⟩ h
    funext ⟨x, hx⟩
    have hS' : S.EqOn g g' := fun p hp => congrFun h ⟨p, hp⟩
    exact eqOn_convexHull hS' hx

/-- **T2, pointwise obstruction.** Single-microstate responses `e : H → V` on an arbitrary
(possibly infinite) hidden carrier `H`, with finitely many distinct responses; preparations are
their mixtures, `K = conv (range e)`. If every available map is affine and induced pointwise,
`g (e h) = e (σ_g h)`, the maps it induces on `K` form a finite set. -/
theorem pointwise_obstruction {H : Type*} (e : H → V) (hE : (Set.range e).Finite)
    (G : Set (V →ᵃ[ℝ] V)) (hpt : ∀ g ∈ G, ∃ σ : H → H, ∀ h, g (e h) = e (σ h)) :
    ((fun g : V →ᵃ[ℝ] V => (convexHull ℝ (Set.range e)).restrict g) '' G).Finite := by
  refine finite_restrict_of_mapsTo hE G fun g hg => ?_
  obtain ⟨σ, hσ⟩ := hpt g hg
  rintro _ ⟨h, rfl⟩
  exact ⟨σ h, (hσ h).symm⟩

/-- An affine bijection of `C` (inverse `h` on `C`) sends extreme points of `C` to extreme
points of `C`. -/
theorem mapsTo_extremePoints {C : Set V} {g h : V →ᵃ[ℝ] V} (hg : Set.MapsTo g C C)
    (hh : Set.MapsTo h C C) (hhg : ∀ x ∈ C, h (g x) = x) (hgh : ∀ x ∈ C, g (h x) = x) :
    Set.MapsTo g (C.extremePoints ℝ) (C.extremePoints ℝ) := by
  intro x hx
  rw [mem_extremePoints] at hx ⊢
  refine ⟨hg hx.1, fun a ha b hb hab => ?_⟩
  have hseg : x ∈ openSegment ℝ (h a) (h b) := by
    rw [← image_openSegment]
    exact ⟨g x, hab, hhg x hx.1⟩
  obtain ⟨h1, h2⟩ := hx.2 (h a) (hh ha) (h b) (hh hb) hseg
  exact ⟨by rw [← h1, hgh a ha], by rw [← h2, hgh b hb]⟩

/-- A polytope is the convex hull of its extreme points. -/
theorem convexHull_extremePoints_of_finite {S : Set V} (hS : S.Finite) :
    convexHull ℝ ((convexHull ℝ S).extremePoints ℝ) = convexHull ℝ S := by
  have hfin : ((convexHull ℝ S).extremePoints ℝ).Finite := hS.subset extremePoints_convexHull_subset
  have hcl : IsClosed (convexHull ℝ ((convexHull ℝ S).extremePoints ℝ)) :=
    (hfin.isCompact_convexHull (𝕜 := ℝ)).isClosed
  rw [← hcl.closure_eq]
  exact closure_convexHull_extremePoints (hS.isCompact_convexHull (𝕜 := ℝ))
    (convex_convexHull ℝ S)

/-- **E2(i) and T2' (sufficient direction).** Let `K = conv S` with `S` finite, and let `G` be
a set of affine maps sending `K` into `K` that is a group under composition on `K`, with its
own identity `e` (not assumed to be the identity of `K`) and inverses. Then the maps `G`
induces on `K` form a finite set. -/
theorem polytope_group_finite {S : Set V} (hS : S.Finite) (G : Set (V →ᵃ[ℝ] V))
    (hK : ∀ g ∈ G, Set.MapsTo g (convexHull ℝ S) (convexHull ℝ S))
    (e : V →ᵃ[ℝ] V) (he : e ∈ G)
    (hunit : ∀ g ∈ G, ∀ x ∈ convexHull ℝ S, g (e x) = g x ∧ e (g x) = g x)
    (hinv : ∀ g ∈ G, ∃ h ∈ G, ∀ x ∈ convexHull ℝ S, g (h x) = e x ∧ h (g x) = e x) :
    ((fun g : V →ᵃ[ℝ] V => (convexHull ℝ S).restrict g) '' G).Finite := by
  set K := convexHull ℝ S
  -- the polytope `C = e(K)` on which `G` acts by affine bijections
  set C := convexHull ℝ (e '' S)
  have hCK : C = e '' K := (AffineMap.image_convexHull e S).symm
  have hee : ∀ x ∈ K, e (e x) = e x := fun x hx => (hunit e he x hx).1
  have hmapC : ∀ g ∈ G, Set.MapsTo g C C := by
    intro g hg x hx
    rw [hCK] at hx ⊢
    obtain ⟨y, hy, rfl⟩ := hx
    exact ⟨g y, hK g hg hy, by rw [(hunit g hg y hy).2, (hunit g hg y hy).1]⟩
  have hidC : ∀ x ∈ C, e x = x := by
    intro x hx
    rw [hCK] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    exact hee y hy
  have hCsubK : C ⊆ K := by
    rw [hCK]; rintro _ ⟨y, hy, rfl⟩; exact hK e he hy
  set E := C.extremePoints ℝ
  have hEfin : E.Finite := (hS.image e).subset extremePoints_convexHull_subset
  have hEC : convexHull ℝ E = C := convexHull_extremePoints_of_finite (hS.image e)
  -- every element of `G` permutes `E`
  have hmapE : ∀ g ∈ G, Set.MapsTo g E E := by
    intro g hg
    obtain ⟨h, hh, hgh⟩ := hinv g hg
    exact mapsTo_extremePoints (hmapC g hg) (hmapC h hh)
      (fun x hx => by rw [(hgh x (hCsubK hx)).2, hidC x hx])
      (fun x hx => by rw [(hgh x (hCsubK hx)).1, hidC x hx])
  have hfinE := finite_restrict_of_mapsTo hEfin G hmapE
  rw [hEC] at hfinE
  refine Set.Finite.of_finite_image (f := fun r : K → V => fun p : C => r ⟨p.1, hCsubK p.2⟩)
    ?_ ?_
  · refine hfinE.subset ?_
    rintro _ ⟨_, ⟨g, hg, rfl⟩, rfl⟩
    exact ⟨g, hg, rfl⟩
  · rintro _ ⟨g, hg, rfl⟩ _ ⟨g', hg', rfl⟩ h
    funext ⟨x, hx⟩
    have hex : e x ∈ C := by rw [hCK]; exact ⟨x, hx, rfl⟩
    have : g (e x) = g' (e x) := congrFun h ⟨e x, hex⟩
    show g x = g' x
    rw [← (hunit g hg x hx).1, ← (hunit g' hg' x hx).1]
    exact this

/-- **T2' (sufficient direction), finite carrier.** When `K` is the image of the probability
simplex of a finite carrier `ι` under an affine map (finitely many tests read linearly from
the law), every group of affine maps of `K` acts through a finite set of maps. -/
theorem finiteCarrier_group_finite {ι : Type*} [Fintype ι] [DecidableEq ι]
    (L : (ι → ℝ) →ᵃ[ℝ] V) (G : Set (V →ᵃ[ℝ] V))
    (hK : ∀ g ∈ G, Set.MapsTo g (L '' stdSimplex ℝ ι) (L '' stdSimplex ℝ ι))
    (e : V →ᵃ[ℝ] V) (he : e ∈ G)
    (hunit : ∀ g ∈ G, ∀ x ∈ L '' stdSimplex ℝ ι, g (e x) = g x ∧ e (g x) = g x)
    (hinv : ∀ g ∈ G, ∃ h ∈ G, ∀ x ∈ L '' stdSimplex ℝ ι, g (h x) = e x ∧ h (g x) = e x) :
    ((fun g : V →ᵃ[ℝ] V => (L '' stdSimplex ℝ ι).restrict g) '' G).Finite := by
  have hKeq : L '' stdSimplex ℝ ι =
      convexHull ℝ (L '' Set.range fun i j : ι => if i = j then (1 : ℝ) else 0) := by
    rw [← convexHull_basis_eq_stdSimplex, AffineMap.image_convexHull]
  rw [hKeq] at hK hunit hinv ⊢
  exact polytope_group_finite ((Set.finite_range _).image L) G hK e he hunit hinv

end Polytope

/-! ## E2(ii): fibre-uniform preparations give the full simplex; the shift family `T_s` -/

section Simplex

variable {X Y : Type*} [Fintype X] [DecidableEq X] [Fintype Y] [DecidableEq Y] (c : X → Y)

/-- The fibre-uniform mixture with coarse weights `w`. -/
noncomputable def hresLaw (w : Y → ℝ) (x : X) : ℝ := w (c x) / #(fibre c (c x))

/-- Coarse record statistics of a law on `X`. -/
def coarsePush (μ : X → ℝ) (y : Y) : ℝ := ∑ x ∈ fibre c y, μ x

/-- **E2(ii).** With every fibre nonempty, the coarse statistics of the fibre-uniform mixture
with weights `w` are `w`; hence the coarse state space of the fibre-uniform class is the whole
simplex `Δ(Y)`, a polytope, for every window. -/
theorem coarsePush_hresLaw (hsurj : Function.Surjective c) (w : Y → ℝ) :
    coarsePush c (hresLaw c w) = w := by
  funext y
  unfold coarsePush hresLaw
  have hne : (fibre c y).Nonempty := by
    obtain ⟨x, hx⟩ := hsurj y; exact ⟨x, by simp [fibre, hx]⟩
  have : ∀ x ∈ fibre c y, w (c x) / (#(fibre c (c x)) : ℝ) = w y / #(fibre c y) := by
    intro x hx; simp only [fibre, mem_filter, mem_univ, true_and] at hx; rw [hx]
  rw [sum_congr rfl this, sum_const, nsmul_eq_mul]
  have hc : (#(fibre c y) : ℝ) ≠ 0 := by exact_mod_cast hne.card_pos.ne'
  field_simp

theorem coarseStates_eq_simplex (hsurj : Function.Surjective c) :
    (fun w : Y → ℝ => coarsePush c (hresLaw c w)) '' stdSimplex ℝ Y = stdSimplex ℝ Y := by
  simp [coarsePush_hresLaw c hsurj]

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The partial shift `T_s = (1 - s) I + s P_σ` (row convention). -/
def shiftFamily (σ : Equiv.Perm n) (s : ℝ) : Matrix n n ℝ := (1 - s) • 1 + s • σ.permMatrix ℝ

theorem permMatrix_apply' (σ : Equiv.Perm n) (i j : n) :
    σ.permMatrix ℝ i j = if σ i = j then 1 else 0 := by
  simp [PEquiv.toMatrix_apply]

theorem shiftFamily_mem (σ : Equiv.Perm n) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    shiftFamily σ s ∈ Matrix.rowStochastic ℝ n := by
  have := (Matrix.convex_rowStochastic (R := ℝ) (n := n))
    (by
      have h1m := Matrix.permMatrix_mem_rowStochastic (R := ℝ) (σ := (1 : Equiv.Perm n))
      rwa [Matrix.permMatrix_one] at h1m)
    (Matrix.permMatrix_mem_rowStochastic (σ := σ))
    (by linarith : 0 ≤ 1 - s) h0 (by ring)
  simpa [shiftFamily] using this

/-- **E2(ii) witness, no inverse.** If `σ` moves some index and `0 < s < 1`, then `T_s` has no
row-stochastic inverse on either side; that is, `T_s` is not an affine bijection of the
simplex. Reuses `isPermMatrix_of_stochastic_inverse`. -/
theorem shiftFamily_not_invertible (σ : Equiv.Perm n) {i : n} (hi : σ i ≠ i) {s : ℝ}
    (h0 : 0 < s) (h1 : s < 1) (B : Matrix n n ℝ) (hB : B ∈ Matrix.rowStochastic ℝ n) :
    ¬ (shiftFamily σ s * B = 1 ∨ B * shiftFamily σ s = 1) := by
  intro hinv
  obtain ⟨τ, hτ⟩ := EquivalenceChain.isPermMatrix_of_stochastic_inverse
    (shiftFamily_mem σ h0.le h1.le) hB hinv
  have hii := congrFun (congrFun hτ i) i
  simp only [shiftFamily, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply_eq,
    permMatrix_apply', hi, if_false, smul_eq_mul, mul_zero, add_zero, mul_one] at hii
  split_ifs at hii <;> linarith

/-- **E2(ii) witness, no group law.** If `σ` moves `i`, then
`(T_s T_t)[i, σ i] = s + t - 2 s t`, so `T_s T_t ≠ T_{s+t}` whenever `s t ≠ 0`. -/
theorem shiftFamily_mul_apply (σ : Equiv.Perm n) {i : n} (hi : σ i ≠ i) (s t : ℝ) :
    (shiftFamily σ s * shiftFamily σ t) i (σ i) = s + t - 2 * s * t := by
  have hP : (σ.permMatrix ℝ * σ.permMatrix ℝ) i (σ i) = 0 := by
    rw [← Matrix.permMatrix_mul, permMatrix_apply']
    rw [Equiv.Perm.mul_apply, if_neg]
    exact fun h => hi (σ.injective h)
  simp only [shiftFamily, Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul,
    Matrix.one_mul, Matrix.mul_one, Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, hP,
    Matrix.one_apply, permMatrix_apply', hi, if_true, if_false, Ne.symm hi]
  ring

theorem shiftFamily_not_semigroup (σ : Equiv.Perm n) {i : n} (hi : σ i ≠ i) {s t : ℝ}
    (hs : s ≠ 0) (ht : t ≠ 0) :
    shiftFamily σ s * shiftFamily σ t ≠ shiftFamily σ (s + t) := by
  intro h
  have h1 := congrFun (congrFun h i) (σ i)
  rw [shiftFamily_mul_apply σ hi] at h1
  simp only [shiftFamily, Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply,
    permMatrix_apply', Ne.symm hi, if_true, if_false, smul_eq_mul, mul_zero, mul_one,
    zero_add] at h1
  have : s * t = 0 := by linarith
  exact (mul_ne_zero hs ht) this

end Simplex

/-! ## T1: the dichotomy in a compact group -/

section Dichotomy

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
  [T2Space G]

/-- **T1.** In a compact Hausdorff group, the identity is isolated in the closure of a
subgroup `H` exactly when `H` is finite. Forward: the closure is a compact subgroup in which
`{1}` is open, hence discrete and finite. Converse: a finite subgroup is closed, and the
complement of its nonidentity elements is an open neighbourhood of `1`. -/
theorem isolated_iff_finite (H : Subgroup G) :
    (∃ U ∈ nhds (1 : G), U ∩ closure (H : Set G) ⊆ {1}) ↔ (H : Set G).Finite := by
  constructor
  · rintro ⟨U, hU, hUH⟩
    set C := H.topologicalClosure
    have hCc : (C : Set G) = closure (H : Set G) := Subgroup.topologicalClosure_coe
    have hcomp : IsCompact (C : Set G) := by rw [hCc]; exact isClosed_closure.isCompact
    have hopen : IsOpen ({1} : Set C) := by
      refine ⟨interior U, isOpen_interior, ?_⟩
      ext ⟨x, hx⟩
      simp only [Set.mem_preimage, Set.mem_singleton_iff]
      constructor
      · intro hxU
        have : x ∈ U ∩ closure (H : Set G) := ⟨interior_subset hxU, hCc ▸ hx⟩
        exact Subtype.ext (hUH this)
      · intro h1
        have : x = 1 := congrArg Subtype.val h1
        subst this
        exact mem_interior_iff_mem_nhds.2 hU
    have hdisc : DiscreteTopology C := discreteTopology_of_isOpen_singleton_one hopen
    have hfin := hcomp.finite (isDiscrete_iff_discreteTopology.mpr hdisc)
    exact hfin.subset (hCc ▸ subset_closure)
  · intro hfin
    refine ⟨((H : Set G) \ {1})ᶜ, ?_, ?_⟩
    · exact ((hfin.diff).isClosed.isOpen_compl).mem_nhds (by simp)
    · rintro x ⟨hx1, hxH⟩
      rw [hfin.isClosed.closure_eq] at hxH
      by_contra hne
      exact hx1 ⟨hxH, hne⟩

end Dichotomy

/-! ## T3 (rotation part): infinite subgroups of the rotation group are dense -/

/-- **T3, rotation part.** Every infinite subgroup of the circle of angles `ℝ / 2πℤ` is dense.
The angles of the subgroup form a subgroup of `ℝ` containing `2π`; by `dense_or_cyclic` it is
dense, or cyclic, in which case its generator has finite order on the circle and the subgroup
is finite. Generators at angles in `πℚ` are covered; no irrationality is assumed. -/
theorem angle_subgroup_dense (H : AddSubgroup Real.Angle) (hinf : (H : Set Real.Angle).Infinite) :
    Dense (H : Set Real.Angle) := by
  set A := H.comap Real.Angle.coeHom
  have hsurj : Function.Surjective ((↑) : ℝ → Real.Angle) :=
    fun θ => Real.Angle.induction_on θ fun x => ⟨x, rfl⟩
  have himg : ((↑) : ℝ → Real.Angle) '' (A : Set ℝ) = H := by
    ext θ
    constructor
    · rintro ⟨x, hx, rfl⟩; exact hx
    · intro hθ
      obtain ⟨x, rfl⟩ := hsurj θ
      exact ⟨x, hθ, rfl⟩
  rcases AddSubgroup.dense_or_cyclic A with hd | ⟨a, ha⟩
  · rw [← himg]
    exact hsurj.denseRange.dense_image Real.Angle.continuous_coe hd
  · exfalso
    apply hinf
    have h2pi : (2 * Real.pi : ℝ) ∈ A := by
      show ((2 * Real.pi : ℝ) : Real.Angle) ∈ H
      rw [Real.Angle.coe_two_pi]; exact H.zero_mem
    rw [ha, AddSubgroup.mem_closure_singleton] at h2pi
    obtain ⟨k, hk⟩ := h2pi
    have hk0 : k ≠ 0 := by
      rintro rfl; simp at hk
    have hfo : IsOfFinAddOrder (a : Real.Angle) := by
      rw [isOfFinAddOrder_iff_zsmul_eq_zero]
      exact ⟨k, hk0, by rw [← Real.Angle.coe_zsmul, hk, Real.Angle.coe_two_pi]⟩
    refine (finite_zmultiples.2 hfo).subset ?_
    rw [← himg, ha]
    rintro _ ⟨x, hx, rfl⟩
    rw [SetLike.mem_coe, AddSubgroup.mem_closure_singleton] at hx
    obtain ⟨n, rfl⟩ := hx
    exact ⟨n, (Real.Angle.coe_zsmul n a).symm⟩

/-- **Countermodel (d) and control D2(i): the planted rotation has infinite order.** Rotation of
the circle by `α` with `α / π` irrational: no nonzero multiple of `α` is a multiple of `2π`. -/
theorem rotation_infinite_order {α : ℝ} (hα : Irrational (α / Real.pi)) (n : ℤ) (hn : n ≠ 0) :
    n • (α : Real.Angle) ≠ 0 := by
  rw [← Real.Angle.coe_zsmul]
  intro h0
  obtain ⟨k, hk⟩ := Real.Angle.coe_eq_zero_iff.1 h0
  apply hα
  refine ⟨(2 * k / n : ℚ), ?_⟩
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  simp only [zsmul_eq_mul] at hk
  push_cast
  rw [div_eq_div_iff hn' Real.pi_ne_zero]
  linarith

/-! ## Axiom audit -/

#print axioms coarseOp_transport
#print axioms coarseProb_eq_sum
#print axioms coarseOp_column
#print axioms hres_mixture_le
#print axioms dpt_id
#print axioms dfine_id
#print axioms pointwise_obstruction
#print axioms polytope_group_finite
#print axioms finiteCarrier_group_finite
#print axioms coarsePush_hresLaw
#print axioms coarseStates_eq_simplex
#print axioms shiftFamily_not_invertible
#print axioms shiftFamily_not_semigroup
#print axioms isolated_iff_finite
#print axioms angle_subgroup_dense
#print axioms rotation_infinite_order

end OIBridge.CtrlCoh
