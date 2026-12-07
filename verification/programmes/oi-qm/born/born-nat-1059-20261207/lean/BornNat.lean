import Mathlib

/-!
# BORN-NAT (#1059): record conditioning and record-monomial actions

Hilbert-free setting. `X` is a finite configuration set, `k` a field, `ρ : τ → X → R` a family of
readouts (for a dynamics `f` and a site readout `r`, `ρ t x = r (f^[t] x)`). The readout of a
vector `v : X → k` at `t` with outcome `y` is `rd ρ t y v = ∑ {x | ρ t x = y}, v x`.

* `NX` : the vectors with every readout zero (unreadable vectors).
* `lab x` : the record history of `x`; `Ls` : the realized histories; `ind l v` : `v` restricted
  to the atom of `l`; `Conc l` : the vectors whose readouts are concentrated on the history `l`.
* `RecMono V` : `V ≤ (⨆ l ∈ Ls, V ⊓ Conc l) ⊔ NX`, that is, every class of `V/(V ⊓ NX)` is a sum
  of classes with deterministic record history (`∑_λ Q_λ = Q`).
* `Cond V` : `ind l V ≤ V ⊔ NX` for every realized `l` (closure under record conditioning,
  modulo unreadable vectors).

Results.
* `g1` (G1) : `Cond V → RecMono V`.
* `g2_of_indep`, `exists_counter_of_not_indep`, `g2_iff` (G2 and its sharp form): the converse
  `RecMono V → Cond V` holds for every `V` iff the realized histories have linearly independent
  signatures (`Indep`); otherwise a counterexample exists.
* `g3`, `g3_points` (G3) : spans closed under record conditioning, in particular spans of point
  laws, satisfy `Cond`.
* `g4_pow`, `g4_quot`, `g4_gen` (G4) : for a bijection, the push-forward has finite order on every
  invariant subspace and on every quotient by an invariant subspace, and maps the orbit set of a
  preparation set onto itself; `NX_inv` : the unreadable vectors are invariant.
* `g5`, `g5_iff` (G5) : with `V ⊓ NX = 0` the inclusion descends to `Q` and reproduces every readout
  with `{0,1}`-valued response functions; it descends iff `V ⊓ NX = 0`.
* `psd_eq_zero_of_span` : a positive semidefinite matrix whose quadratic form vanishes on a
  spanning family is zero (the certificate used in the exponent analysis).
-/

namespace BornNat

open Submodule
open scoped Classical

section Records

variable {k : Type*} [Field k] {X R τ : Type*} [Fintype X]

/-- Readout at time `t`, outcome `y`. -/
noncomputable def rd (ρ : τ → X → R) (t : τ) (y : R) : (X → k) →ₗ[k] k where
  toFun v := ∑ x ∈ Finset.univ.filter (fun x => ρ t x = y), v x
  map_add' v w := by simp [Finset.sum_add_distrib]
  map_smul' c v := by simp [Finset.mul_sum]

theorem rd_apply (ρ : τ → X → R) (t : τ) (y : R) (v : X → k) :
    rd ρ t y v = ∑ x ∈ Finset.univ.filter (fun x => ρ t x = y), v x := rfl

/-- Total mass. -/
noncomputable def mass : (X → k) →ₗ[k] k where
  toFun v := ∑ x, v x
  map_add' v w := by simp [Finset.sum_add_distrib]
  map_smul' c v := by simp [Finset.mul_sum]

theorem mass_apply (v : X → k) : mass v = ∑ x, v x := rfl

/-- Unreadable vectors. -/
noncomputable def NX (ρ : τ → X → R) : Submodule k (X → k) :=
  ⨅ t, ⨅ y, LinearMap.ker (rd ρ t y)

theorem mem_NX {ρ : τ → X → R} {v : X → k} : v ∈ NX ρ ↔ ∀ t y, rd ρ t y v = 0 := by
  simp [NX, mem_iInf]

/-- Record history of a point. -/
def lab (ρ : τ → X → R) (x : X) : τ → R := fun t => ρ t x

/-- Realized record histories. -/
noncomputable def Ls (ρ : τ → X → R) : Finset (τ → R) := Finset.univ.image (lab ρ)

/-- Restriction to the atom of a history. -/
noncomputable def ind (ρ : τ → X → R) (l : τ → R) : (X → k) →ₗ[k] (X → k) where
  toFun v x := if lab ρ x = l then v x else 0
  map_add' v w := by funext x; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c v := by funext x; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> simp

omit [Fintype X] in
theorem ind_apply (ρ : τ → X → R) (l : τ → R) (v : X → k) (x : X) :
    ind ρ l v x = if lab ρ x = l then v x else 0 := rfl

/-- Vectors whose readouts are concentrated on the history `l`. -/
noncomputable def Conc (ρ : τ → X → R) (l : τ → R) : Submodule k (X → k) :=
  ⨅ t, ⨅ y, ⨅ (_ : y ≠ l t), LinearMap.ker (rd ρ t y)

theorem mem_Conc {ρ : τ → X → R} {l : τ → R} {v : X → k} :
    v ∈ Conc ρ l ↔ ∀ t y, y ≠ l t → rd ρ t y v = 0 := by
  simp [Conc, mem_iInf]

/-- Every class of `V/(V ⊓ NX)` is a sum of classes with a deterministic realized history. -/
def RecMono (ρ : τ → X → R) (V : Submodule k (X → k)) : Prop :=
  V ≤ (⨆ l ∈ Ls ρ, V ⊓ Conc ρ l) ⊔ NX ρ

/-- Closure of `V` under record conditioning, modulo unreadable vectors. -/
def Cond (ρ : τ → X → R) (V : Submodule k (X → k)) : Prop :=
  ∀ l ∈ Ls ρ, ∀ v ∈ V, ind ρ l v ∈ V ⊔ NX ρ

theorem sum_ind (ρ : τ → X → R) (v : X → k) : ∑ l ∈ Ls ρ, ind ρ l v = v := by
  funext x
  rw [Finset.sum_apply]
  simp only [ind_apply]
  rw [Finset.sum_ite_eq]
  simp [Ls]

theorem ind_mem_Conc (ρ : τ → X → R) (l : τ → R) (v : X → k) : ind ρ l v ∈ Conc ρ l := by
  rw [mem_Conc]
  intro t y hy
  rw [rd_apply]
  refine Finset.sum_eq_zero fun x hx => ?_
  rw [ind_apply, if_neg]
  rintro rfl
  exact hy ((Finset.mem_filter.1 hx).2.symm)

theorem NX_le_Conc (ρ : τ → X → R) (l : τ → R) : (NX ρ : Submodule k (X → k)) ≤ Conc ρ l := by
  intro v hv
  rw [mem_NX] at hv
  rw [mem_Conc]
  exact fun t y _ => hv t y

/-- **G1.** Closure under record conditioning gives a record-monomial action. -/
theorem g1 (ρ : τ → X → R) (V : Submodule k (X → k)) (h : Cond ρ V) : RecMono ρ V := by
  intro v hv
  rw [← sum_ind ρ v]
  refine Submodule.sum_mem _ fun l hl => ?_
  obtain ⟨w, hw, n, hn, hwn⟩ := Submodule.mem_sup.1 (h l hl v hv)
  have hwC : w ∈ Conc ρ l := by
    have : w = ind ρ l v - n := by rw [← hwn]; abel
    rw [this]
    exact sub_mem (ind_mem_Conc ρ l v) (NX_le_Conc ρ l hn)
  rw [← hwn]
  refine add_mem (mem_sup_left ?_) (mem_sup_right hn)
  exact (le_iSup₂_of_le l hl le_rfl : V ⊓ Conc ρ l ≤ ⨆ l ∈ Ls ρ, V ⊓ Conc ρ l) ⟨hw, hwC⟩

/-- **G3.** A span closed under record conditioning satisfies `Cond`. -/
theorem g3 (ρ : τ → X → R) (V : Submodule k (X → k)) (h : ∀ l, V.map (ind ρ l) ≤ V) :
    Cond ρ V :=
  fun l _ v hv => mem_sup_left (h l ⟨v, hv, rfl⟩)

omit [Fintype X] in
theorem ind_single (ρ : τ → X → R) (l : τ → R) (x : X) :
    ind ρ l (Pi.single x (1 : k)) = if lab ρ x = l then Pi.single x 1 else 0 := by
  funext z
  rw [ind_apply]
  by_cases hz : z = x
  · subst hz; split_ifs <;> simp
  · split_ifs <;> simp [hz]

/-- **G3** for point laws: the span of the point laws on any set `S` satisfies `Cond`; with
`S = univ` this is the classical permutation rule with all point laws (N1). -/
theorem g3_points (ρ : τ → X → R) (S : Set X) :
    Cond ρ (span k ((fun x => (Pi.single x (1 : k) : X → k)) '' S)) := by
  refine g3 ρ _ fun l => ?_
  rw [Submodule.map_span_le]
  rintro _ ⟨x, hx, rfl⟩
  rw [ind_single]
  split_ifs
  · exact subset_span ⟨x, hx, rfl⟩
  · exact zero_mem _

/-- Linear independence of the signatures of the realized histories. -/
def Indep (k : Type*) [Field k] (ρ : τ → X → R) : Prop :=
  ∀ c : (τ → R) → k, (∀ t y, ∑ l ∈ (Ls ρ).filter (fun l => l t = y), c l = 0) →
    ∀ l ∈ Ls ρ, c l = 0

variable [Fintype R]

theorem mass_eq_sum_rd (ρ : τ → X → R) (t : τ) (v : X → k) :
    mass v = ∑ y, rd ρ t y v := by
  rw [mass_apply]
  simp only [rd_apply]
  exact (Finset.sum_fiberwise Finset.univ (fun x => ρ t x) v).symm

theorem rd_conc {ρ : τ → X → R} {l : τ → R} {v : X → k} (hv : v ∈ Conc ρ l) (t : τ) (y : R) :
    rd ρ t y v = if y = l t then mass v else 0 := by
  rw [mem_Conc] at hv
  split_ifs with h
  · subst h
    rw [mass_eq_sum_rd ρ t v, Finset.sum_eq_single (l t)]
    · intro b _ hb; exact hv t b hb
    · simp
  · exact hv t y h

/-- **G2** under independent signatures. -/
theorem g2_of_indep (ρ : τ → X → R) (hI : Indep k ρ) (V : Submodule k (X → k))
    (hR : RecMono ρ V) : Cond ρ V := by
  intro l0 hl0 v hv
  obtain ⟨u, hu, n, hn, hun⟩ := Submodule.mem_sup.1 (hR hv)
  obtain ⟨μ, hμ⟩ := (Submodule.mem_iSup_finset_iff_exists_sum _ u).1 hu
  set w : (τ → R) → X → k := fun l => (μ l : X → k)
  have hwV : ∀ l, w l ∈ V := fun l => (μ l).2.1
  have hwC : ∀ l, w l ∈ Conc ρ l := fun l => (μ l).2.2
  set c : (τ → R) → k := fun l => mass (ind ρ l v) - mass (w l)
  have hc : ∀ t y, ∑ l ∈ (Ls ρ).filter (fun l => l t = y), c l = 0 := by
    intro t y
    have h1 : rd ρ t y v = ∑ l ∈ Ls ρ, rd ρ t y (ind ρ l v) := by
      conv_lhs => rw [← sum_ind ρ v]
      rw [map_sum]
    have h2 : rd ρ t y v = ∑ l ∈ Ls ρ, rd ρ t y (w l) := by
      rw [← hun, ← hμ, map_add, map_sum, (mem_NX.1 hn) t y, add_zero]
    have h3 : ∑ l ∈ Ls ρ, (rd ρ t y (ind ρ l v) - rd ρ t y (w l)) = 0 := by
      rw [Finset.sum_sub_distrib, ← h1, ← h2, sub_self]
    rw [Finset.sum_filter]
    refine (Finset.sum_congr rfl fun l _ => ?_).trans h3
    rw [rd_conc (ind_mem_Conc ρ l v), rd_conc (hwC l)]
    by_cases h : l t = y
    · simp [h, c]
    · have h' : ¬ y = l t := fun e => h e.symm
      simp [h, h']
  have hc0 := hI c hc l0 hl0
  have hN : ind ρ l0 v - w l0 ∈ NX ρ := by
    rw [mem_NX]
    intro t y
    rw [map_sub, rd_conc (ind_mem_Conc ρ l0 v), rd_conc (hwC l0)]
    split_ifs
    · simpa [c, sub_eq_zero] using hc0
    · simp
  have : ind ρ l0 v = w l0 + (ind ρ l0 v - w l0) := by abel
  rw [this]
  exact add_mem (mem_sup_left (hwV l0)) (mem_sup_right hN)

theorem mass_NX [Nonempty τ] {ρ : τ → X → R} {v : X → k} (hv : v ∈ NX ρ) : mass v = 0 := by
  obtain ⟨t⟩ := ‹Nonempty τ›
  rw [mass_eq_sum_rd ρ t v]
  exact Finset.sum_eq_zero fun y _ => (mem_NX.1 hv) t y

/-- **G2 is false in general**: dependent signatures give a subspace that is record-monomial
and not closed under record conditioning. -/
theorem exists_counter_of_not_indep [Nonempty τ] (ρ : τ → X → R) (h : ¬ Indep k ρ) :
    ∃ V : Submodule k (X → k), RecMono ρ V ∧ ¬ Cond ρ V := by
  unfold Indep at h
  push Not at h
  obtain ⟨c, hc, l1, hl1, hc1⟩ := h
  have hs : ∀ l ∈ Ls ρ, ∃ x, lab ρ x = l := by
    intro l hl
    obtain ⟨x, _, hx⟩ := Finset.mem_image.1 hl
    exact ⟨x, hx⟩
  have : Nonempty X := ⟨(hs l1 hl1).choose⟩
  choose! s hs' using hs
  set u : X → k := ∑ l ∈ Ls ρ, c l • (Pi.single (s l) (1 : k) : X → k)
  have hu : u ∈ NX ρ := by
    rw [mem_NX]
    intro t y
    rw [map_sum, ← hc t y, Finset.sum_filter]
    refine Finset.sum_congr rfl fun l hl => ?_
    rw [map_smul, rd_apply, Finset.sum_pi_single']
    have : ρ t (s l) = l t := by
      have := congrFun (hs' l hl) t
      simpa [lab] using this
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, this, smul_eq_mul]
    split_ifs <;> simp
  refine ⟨span k {u}, ?_, ?_⟩
  · intro v hv
    exact mem_sup_right ((span_singleton_le_iff_mem u _).2 hu hv)
  · intro hC
    have hle : span k {u} ⊔ NX ρ = NX ρ := sup_eq_right.2 ((span_singleton_le_iff_mem u _).2 hu)
    have hm := hC l1 hl1 u (subset_span rfl)
    rw [hle] at hm
    have h0 := mass_NX hm
    have : mass (ind ρ l1 u) = c l1 := by
      simp only [u, map_sum, map_smul, ind_single]
      rw [Finset.sum_eq_single l1]
      · rw [hs' l1 hl1, if_pos rfl, mass_apply]
        simp
      · intro l hl hne
        rw [hs' l hl, if_neg hne]
        simp
      · intro h; exact absurd hl1 h
    exact hc1 (this ▸ h0)

/-- **G2, sharp form.** The converse of G1 holds for every subspace iff the realized histories
have independent signatures. -/
theorem g2_iff [Nonempty τ] (ρ : τ → X → R) :
    Indep k ρ ↔ ∀ V : Submodule k (X → k), RecMono ρ V → Cond ρ V := by
  constructor
  · exact fun hI V => g2_of_indep ρ hI V
  · intro hV
    by_contra h
    obtain ⟨V, h1, h2⟩ := exists_counter_of_not_indep (k := k) ρ h
    exact h2 (hV V h1)

end Records

section Dynamics

variable {k : Type*} [Field k] {X R : Type*} [Fintype X]

/-- Push-forward along a bijection: `(push e v) x = v (e⁻¹ x)`. -/
noncomputable def push (e : Equiv.Perm X) : (X → k) →ₗ[k] (X → k) :=
  LinearMap.funLeft k k e.symm

omit [Fintype X] in
theorem push_pow_apply (e : Equiv.Perm X) (n : ℕ) (v : X → k) (x : X) :
    ((push (k := k) e) ^ n) v x = v (((e ^ n)⁻¹ : Equiv.Perm X) x) := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
    have key : ∀ (w : X → k) (z : X), push e w z = w (e.symm z) := fun _ _ => rfl
    rw [pow_succ', Module.End.mul_apply, key, ih]
    simp [pow_succ', mul_inv_rev, Equiv.Perm.mul_apply, Equiv.Perm.inv_def]

/-- **G4.** For a bijection the push-forward has finite order. -/
theorem g4_pow (e : Equiv.Perm X) :
    0 < orderOf e ∧ (push (k := k) e) ^ orderOf e = 1 := by
  refine ⟨orderOf_pos e, ?_⟩
  refine LinearMap.ext fun v => funext fun x => ?_
  rw [push_pow_apply, pow_orderOf_eq_one]
  simp

/-- **G4** on a quotient `W/N` by an invariant subspace: the induced map has finite order, hence
is invertible. -/
theorem g4_quot {M : Type*} [AddCommGroup M] [Module k M] (g : M →ₗ[k] M) (n : ℕ)
    (hg : g ^ n = 1) (N : Submodule k M) (hN : N ≤ N.comap g) :
    (N.mapQ N g hN) ^ n = 1 := by
  rw [← Submodule.mapQ_pow N hN n]
  ext x
  simp [hg]

/-- **G4.** The orbit set of a preparation set is mapped onto itself. -/
theorem g4_gen (e : Equiv.Perm X) (P : Set (X → k)) :
    push e '' (⋃ t : ℕ, ((push (k := k) e) ^ t) '' P) = ⋃ t : ℕ, ((push (k := k) e) ^ t) '' P := by
  have hn := g4_pow (k := k) e
  apply le_antisymm
  · rintro _ ⟨_, ⟨_, ⟨t, rfl⟩, μ, hμ, rfl⟩, rfl⟩
    refine Set.mem_iUnion.2 ⟨t + 1, μ, hμ, ?_⟩
    rw [pow_succ', Module.End.mul_apply]
  · rintro _ ⟨_, ⟨t, rfl⟩, μ, hμ, rfl⟩
    refine ⟨((push (k := k) e) ^ (t + orderOf e - 1)) μ,
      Set.mem_iUnion.2 ⟨t + orderOf e - 1, μ, hμ, rfl⟩, ?_⟩
    rw [← Module.End.mul_apply, ← pow_succ', Nat.sub_add_cancel (by omega), pow_add, hn.2,
      mul_one]

/-- The unreadable vectors of the dynamical readouts are invariant under the push-forward. -/
theorem NX_inv (e : Equiv.Perm X) (r : X → R) :
    NX (fun t x => r ((e ^ t) x)) ≤ (NX (fun t x => r ((e ^ t) x))).comap (push (k := k) e) := by
  intro v hv
  rw [mem_comap, mem_NX]
  rw [mem_NX] at hv
  intro t y
  rw [← hv (t + 1) y, rd_apply, rd_apply]
  refine Finset.sum_nbij' (fun x => e.symm x) (fun x => e x) ?_ ?_ ?_ ?_ ?_
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    rw [pow_succ, Equiv.Perm.mul_apply, Equiv.apply_symm_apply]; exact hx
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
    rw [pow_succ, Equiv.Perm.mul_apply] at hx; exact hx
  · intro x _; simp
  · intro x _; simp
  · intro x _; simp [push, LinearMap.funLeft_apply]

end Dynamics

section Embedding

variable {k : Type*} [Field k] {X R τ : Type*} [Fintype X]

/-- `N = V ⊓ NX`, as a subspace of `V`. -/
noncomputable def Nsub (ρ : τ → X → R) (V : Submodule k (X → k)) : Submodule k V :=
  (NX ρ).comap V.subtype

/-- **G5.** If `V ⊓ NX = 0`, the inclusion descends to `Q = V/N`; each readout on `Q` is the
pairing of the embedded vector with the `{0,1}`-valued response function of `{ρ t · = y}`, and
the embedding maps each state `[v]` to `v` itself, a nonnegative vector when `v` is. -/
theorem g5 (ρ : τ → X → R) (V : Submodule k (X → k)) (h : Nsub ρ V = ⊥) :
    ∃ ι : (V ⧸ Nsub ρ V) →ₗ[k] (X → k),
      (∀ v : V, ι ((Nsub ρ V).mkQ v) = v) ∧
      ∀ (t : τ) (y : R) (v : V),
        rd ρ t y (v : X → k) = ∑ x, (if ρ t x = y then (1 : k) else 0) * ι ((Nsub ρ V).mkQ v) x := by
  refine ⟨(Nsub ρ V).liftQ V.subtype (by rw [h]; exact bot_le), fun v => by simp, ?_⟩
  intro t y v
  rw [rd_apply, Finset.sum_filter]
  refine Finset.sum_congr rfl fun x _ => ?_
  simp

/-- **G5, iff.** The inclusion descends to `Q` exactly when `V ⊓ NX = 0`. -/
theorem g5_iff (ρ : τ → X → R) (V : Submodule k (X → k)) :
    (∃ ι : (V ⧸ Nsub ρ V) →ₗ[k] (X → k), ∀ v : V, ι ((Nsub ρ V).mkQ v) = v) ↔ Nsub ρ V = ⊥ := by
  constructor
  · rintro ⟨ι, hι⟩
    rw [eq_bot_iff]
    intro v hv
    have : (v : X → k) = 0 := by
      rw [← hι v, Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero _).2 hv, map_zero]
    exact (Submodule.mem_bot k).2 (Subtype.ext this)
  · intro h
    obtain ⟨ι, hι, _⟩ := g5 ρ V h
    exact ⟨ι, hι⟩

end Embedding

section Certificate

open Matrix
open scoped ComplexOrder

variable {𝕜 : Type*} [RCLike 𝕜] {n : Type*} [Fintype n]

/-- A positive semidefinite matrix whose quadratic form vanishes on a spanning family is zero. -/
theorem psd_eq_zero_of_span {A : Matrix n n 𝕜} (hA : A.PosSemidef) {ι : Type*} (a : ι → n → 𝕜)
    (hspan : span 𝕜 (Set.range a) = ⊤) (h0 : ∀ i, star (a i) ⬝ᵥ A *ᵥ a i = 0) : A = 0 := by
  have hker : ∀ i, A *ᵥ a i = 0 := fun i => (hA.dotProduct_mulVec_zero_iff (a i)).1 (h0 i)
  have hall : ∀ v : n → 𝕜, A *ᵥ v = 0 := by
    intro v
    have hv : v ∈ span 𝕜 (Set.range a) := by rw [hspan]; trivial
    induction hv using Submodule.span_induction with
    | mem x hx => obtain ⟨i, rfl⟩ := hx; exact hker i
    | zero => simp
    | add x y _ _ hx hy => rw [Matrix.mulVec_add, hx, hy, add_zero]
    | smul c x _ hx => rw [Matrix.mulVec_smul, hx, smul_zero]
  ext i j
  have := congrFun (hall (Pi.single j 1)) i
  simpa [Matrix.mulVec_single] using this

end Certificate

#print axioms g1
#print axioms g2_of_indep
#print axioms exists_counter_of_not_indep
#print axioms g2_iff
#print axioms g3
#print axioms g3_points
#print axioms g4_pow
#print axioms g4_quot
#print axioms g4_gen
#print axioms NX_inv
#print axioms g5
#print axioms g5_iff
#print axioms psd_eq_zero_of_span

end BornNat
