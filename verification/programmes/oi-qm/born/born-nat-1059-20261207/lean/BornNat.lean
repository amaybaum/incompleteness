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

/-!
# Appendix (resumed run, AMEND-1 A9)

* `recMono_iff` (A9.1, the realized-history form of the label reduction): `V` is record-monomial
  iff the readout signature of every `v ∈ V` is a combination of the signatures of realized
  histories `l` whose class `Q_l` is nonzero (some `w ∈ V ⊓ Conc l` has mass 1).
* `g2_bij_counter` (A9.2): G2 fails for a bijection with probability preparations and an
  invariant span: on `Fin 4`, `e` = the swap of 2 and 3, readout `(1,0,0,1)`, preparations
  `δ₀` and `(δ₂+δ₃)/2`.
-/

namespace BornNat

open Submodule
open scoped Classical

section HistoryForm

variable {k : Type*} [Field k] {X R τ : Type*} [Fintype X] [Fintype R]

/-- **A9.1.** Record-monomiality in realized-history form. -/
theorem recMono_iff (ρ : τ → X → R) (V : Submodule k (X → k)) :
    RecMono ρ V ↔ ∀ v ∈ V, ∃ c : (τ → R) → k, ∀ t y,
      rd ρ t y v = ∑ l ∈ (Ls ρ).filter
        (fun l => l t = y ∧ ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1), c l := by
  constructor
  · intro hR v hv
    obtain ⟨u, hu, n, hn, hun⟩ := Submodule.mem_sup.1 (hR hv)
    obtain ⟨μ, hμ⟩ := (Submodule.mem_iSup_finset_iff_exists_sum _ u).1 hu
    refine ⟨fun l => mass (μ l : X → k), fun t y => ?_⟩
    have h1 : rd ρ t y v = ∑ l ∈ Ls ρ, rd ρ t y (μ l : X → k) := by
      rw [← hun, ← hμ, map_add, map_sum, (mem_NX.1 hn) t y, add_zero]
    rw [h1, Finset.sum_filter]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [rd_conc (μ l).2.2]
    by_cases hy : l t = y
    · by_cases hm : mass (μ l : X → k) = 0
      · simp [hm]
      · have hg : ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1 := by
          refine ⟨(mass (μ l : X → k))⁻¹ • (μ l : X → k), V.smul_mem _ (μ l).2.1,
            (Conc ρ l).smul_mem _ (μ l).2.2, ?_⟩
          rw [map_smul, smul_eq_mul, inv_mul_cancel₀ hm]
        simp [hy, hg]
    · have : ¬ y = l t := fun e => hy e.symm
      simp [hy, this]
  · intro h v hv
    obtain ⟨c, hc⟩ := h v hv
    have hG : ∀ l ∈ (Ls ρ).filter (fun l => ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1),
        ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1 := fun l hl => (Finset.mem_filter.1 hl).2
    choose! w hwV hwC hw1 using hG
    set u : X → k := ∑ l ∈ (Ls ρ).filter (fun l => ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1), c l • w l
    have hu : u ∈ ⨆ l ∈ Ls ρ, V ⊓ Conc ρ l := by
      refine Submodule.sum_mem _ fun l hl => ?_
      have hl' : l ∈ Ls ρ := (Finset.mem_filter.1 hl).1
      exact (le_iSup₂_of_le l hl' le_rfl : V ⊓ Conc ρ l ≤ ⨆ l ∈ Ls ρ, V ⊓ Conc ρ l)
        ⟨V.smul_mem _ (hwV l hl), (Conc ρ l).smul_mem _ (hwC l hl)⟩
    have hN : v - u ∈ NX ρ := by
      rw [mem_NX]
      intro t y
      rw [map_sub, hc t y, sub_eq_zero, map_sum, Finset.sum_filter, Finset.sum_filter]
      refine Finset.sum_congr rfl fun l hl => ?_
      by_cases hg : ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1
      · have hlG : l ∈ (Ls ρ).filter (fun l => ∃ w ∈ V, w ∈ Conc ρ l ∧ mass w = 1) :=
          Finset.mem_filter.2 ⟨hl, hg⟩
        rw [if_pos hg, map_smul, rd_conc (hwC l hlG), hw1 l hlG]
        by_cases hy : l t = y
        · simp [hy, hg]
        · have : ¬ y = l t := fun e => hy e.symm
          simp [hy, this]
      · simp [hg]
    have : v = u + (v - u) := by abel
    rw [this]
    exact add_mem (mem_sup_left hu) (mem_sup_right hN)

end HistoryForm

section BijectiveCounter

/-- The bijection of A9.2: it fixes 0 and 1 and exchanges 2 and 3. -/
def eSw : Equiv.Perm (Fin 4) := Equiv.swap 2 3

/-- The readout `r = (1, 0, 0, 1)`. -/
def rSw : Fin 4 → Bool := fun x => decide (x = 0 ∨ x = 3)

/-- The dynamical readouts `ρ t x = r (e^t x)`. -/
def ρSw : ℕ → Fin 4 → Bool := fun t x => rSw ((eSw ^ t) x)

/-- A vector on `Fin 4` by its four entries. -/
def v4 (a b c d : ℚ) : Fin 4 → ℚ := fun x => if x = 0 then a else if x = 1 then b else if x = 2 then c else d

/-- The preparation `(δ₂ + δ₃)/2`. -/
def hSw : Fin 4 → ℚ := v4 0 0 (1 / 2) (1 / 2)

/-- The span of the preparations `δ₀` and `(δ₂ + δ₃)/2`. -/
noncomputable def VSw : Submodule ℚ (Fin 4 → ℚ) := span ℚ {Pi.single 0 1, hSw}

theorem eSw_pow (t : ℕ) : eSw ^ t = if Even t then 1 else eSw := by
  induction t with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih]
    by_cases h : Even n
    · simp [h, Nat.even_add_one]
    · simp [h, Nat.even_add_one, eSw, Equiv.swap_mul_self]

theorem ρSw_apply (t : ℕ) (x : Fin 4) :
    ρSw t x = if Even t then rSw x else rSw (eSw x) := by
  unfold ρSw; rw [eSw_pow]; split_ifs <;> rfl

theorem rd_four (t : ℕ) (y : Bool) (v : Fin 4 → ℚ) :
    rd ρSw t y v = (if ρSw t 0 = y then v 0 else 0) + (if ρSw t 1 = y then v 1 else 0) +
      (if ρSw t 2 = y then v 2 else 0) + (if ρSw t 3 = y then v 3 else 0) := by
  rw [rd_apply, Finset.sum_filter, Fin.sum_univ_four]
  congr

theorem single_mem_Conc {k : Type*} [Field k] {X R τ : Type*} [Fintype X] [DecidableEq X]
    (ρ : τ → X → R) (x : X) : (Pi.single x (1 : k) : X → k) ∈ Conc ρ (lab ρ x) := by
  rw [mem_Conc]
  intro t y hy
  rw [rd_apply]
  refine Finset.sum_eq_zero fun z hz => ?_
  have hz' : ρ t z = y := (Finset.mem_filter.1 hz).2
  have : z ≠ x := by rintro rfl; exact hy hz'.symm
  simp [this]

theorem mem_VSw {v : Fin 4 → ℚ} :
    v ∈ VSw ↔ ∃ a b : ℚ, a • (Pi.single 0 1 : Fin 4 → ℚ) + b • hSw = v :=
  Submodule.mem_span_pair

theorem vSw_eq (a b : ℚ) : a • (Pi.single 0 1 : Fin 4 → ℚ) + b • hSw = v4 a 0 (b / 2) (b / 2) := by
  funext x; fin_cases x <;> simp [hSw, v4] <;> ring

theorem lab_mem_Ls (x : Fin 4) : lab ρSw x ∈ Ls ρSw :=
  Finset.mem_image.2 ⟨x, Finset.mem_univ _, rfl⟩

theorem push_single0 : push (k := ℚ) eSw (Pi.single 0 1) = Pi.single 0 1 := by
  funext x; fin_cases x <;> simp [push, LinearMap.funLeft_apply, eSw, Equiv.swap_apply_def]

theorem push_hSw : push (k := ℚ) eSw hSw = hSw := by
  funext x; fin_cases x <;> simp [push, LinearMap.funLeft_apply, eSw, Equiv.swap_apply_def, hSw, v4]

/-- **A9.2.** G2 fails for a bijection with probability preparations and an invariant span. -/
theorem g2_bij_counter :
    VSw.map (push (k := ℚ) eSw) ≤ VSw ∧ VSw ⊓ NX ρSw = ⊥ ∧ RecMono ρSw VSw ∧ ¬ Cond ρSw VSw := by
  have hd : (Pi.single 0 1 : Fin 4 → ℚ) ∈ VSw := subset_span (by simp)
  have hh : hSw ∈ VSw := subset_span (by simp)
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [Submodule.map_le_iff_le_comap]
    refine Submodule.span_le.2 ?_
    rintro v (rfl | rfl)
    · show push eSw (Pi.single 0 1) ∈ VSw
      rw [push_single0]; exact hd
    · show push eSw hSw ∈ VSw
      rw [push_hSw]; exact hh
  · rw [eq_bot_iff]
    rintro v ⟨hv, hn⟩
    obtain ⟨a, b, rfl⟩ := mem_VSw.1 hv
    have h1 := (mem_NX.1 hn) 0 true
    have h2 := (mem_NX.1 hn) 0 false
    rw [vSw_eq] at h1 h2 ⊢
    simp [rd_four, ρSw_apply, rSw, v4] at h1 h2
    rw [Submodule.mem_bot]
    have hb : b = 0 := by linarith
    have ha : a = 0 := by linarith
    funext x; fin_cases x <;> simp [ha, hb, v4]
  · intro v hv
    obtain ⟨a, b, rfl⟩ := mem_VSw.1 hv
    set w : Fin 4 → ℚ := hSw - (1 / 2 : ℚ) • Pi.single 0 1 with hw
    have hwV : w ∈ VSw := sub_mem hh (VSw.smul_mem _ hd)
    have hwe : w = v4 (-1 / 2) 0 (1 / 2) (1 / 2) := by
      rw [hw]; funext x; fin_cases x <;> norm_num [hSw, v4]
    have hwC : w ∈ Conc ρSw (lab ρSw 1) := by
      rw [mem_Conc]
      intro t y hy
      have h1 : lab ρSw 1 t = false := by
        simp only [lab, ρSw_apply]; split_ifs <;> rfl
      rw [h1] at hy
      have hy' : y = true := by simpa using hy
      subst hy'
      rw [rd_four, hwe]
      by_cases ht : Even t <;> simp [ρSw_apply, ht, rSw, eSw, Equiv.swap_apply_def, v4] <;> norm_num
    have hdC := single_mem_Conc (k := ℚ) ρSw (0 : Fin 4)
    have key : a • (Pi.single 0 1 : Fin 4 → ℚ) + b • hSw =
        (a + b / 2) • (Pi.single 0 1 : Fin 4 → ℚ) + b • w := by
      rw [vSw_eq, hwe]; funext x; fin_cases x <;> simp [v4] <;> ring
    rw [key]
    refine mem_sup_left (add_mem ?_ ?_)
    · exact (le_iSup₂_of_le (lab ρSw 0) (lab_mem_Ls 0) le_rfl :
        VSw ⊓ Conc ρSw (lab ρSw 0) ≤ ⨆ l ∈ Ls ρSw, VSw ⊓ Conc ρSw l)
        ⟨VSw.smul_mem _ hd, (Conc ρSw _).smul_mem _ hdC⟩
    · exact (le_iSup₂_of_le (lab ρSw 1) (lab_mem_Ls 1) le_rfl :
        VSw ⊓ Conc ρSw (lab ρSw 1) ≤ ⨆ l ∈ Ls ρSw, VSw ⊓ Conc ρSw l)
        ⟨VSw.smul_mem _ hwV, (Conc ρSw _).smul_mem _ hwC⟩
  · intro hC
    obtain ⟨u, hu, n, hn, hun⟩ := Submodule.mem_sup.1 (hC (lab ρSw 2) (lab_mem_Ls 2) hSw hh)
    obtain ⟨a, b, rfl⟩ := mem_VSw.1 hu
    have h1 := (mem_NX.1 hn) 0 false
    have h2 := (mem_NX.1 hn) 1 false
    simp [rd_four, ρSw_apply, rSw, eSw, Equiv.swap_apply_def] at h1 h2
    have e2 := congrFun hun 2
    have e3 := congrFun hun 3
    have l32 : lab ρSw 3 ≠ lab ρSw 2 := by
      intro h; have := congrFun h 0; simp [lab, ρSw_apply, rSw] at this
    rw [vSw_eq] at e2 e3
    simp [ind_apply, l32, hSw, v4] at e2 e3
    linarith

end BijectiveCounter

#print axioms recMono_iff
#print axioms g2_bij_counter

end BornNat

/-!
# Appendix (AMEND-2 B7, B13 item 4): non-negative record classes

`RecMonoSet ρ V C` : `V ≤ (⨆ l ∈ Ls, span (C ∩ Conc l)) ⊔ NX`. `RecMonoPt` takes `C` = the
non-negative vectors of `V`, `RecMonoPrep` the cone of the orbits `T^t μ`, `μ ∈ P`. `RecMono` is
unchanged. (P1) `recMonoSet_recMono`; `recMonoPrep_pt`. (P2) `conc_nonneg_eq_zero`. (P3) refuted
for both notions by `p3_counter`; (P4) refuted for both by `p4_counter`; (P5) `p5_pt`, `p5_prep`.
-/

namespace BornNat

open Submodule
open scoped Classical

section NonNeg

variable {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k] {X R τ : Type*} [Fintype X]

/-- Record classes generated by the vectors of `C`. -/
def RecMonoSet (ρ : τ → X → R) (V : Submodule k (X → k)) (C : Set (X → k)) : Prop :=
  V ≤ (⨆ l ∈ Ls ρ, span k (C ∩ ((Conc ρ l : Submodule k (X → k)) : Set (X → k)))) ⊔ NX ρ

/-- `RecMono⁺pt`: classes generated by the non-negative vectors of `V`. -/
def RecMonoPt (ρ : τ → X → R) (V : Submodule k (X → k)) : Prop :=
  RecMonoSet ρ V {v | v ∈ V ∧ 0 ≤ v}

/-- The cone of the orbits `T^t μ`, `μ ∈ P`. -/
def orbCone (T : Module.End k (X → k)) (P : Set (X → k)) : PointedCone k (X → k) :=
  PointedCone.hull k {v | ∃ μ ∈ P, ∃ t : ℕ, v = (T ^ t) μ}

/-- `RecMono⁺prep`: classes generated by the preparation-orbit cone. -/
def RecMonoPrep (ρ : τ → X → R) (V : Submodule k (X → k)) (T : Module.End k (X → k))
    (P : Set (X → k)) : Prop :=
  RecMonoSet ρ V (orbCone T P)

omit [LinearOrder k] [IsStrictOrderedRing k] in theorem recMonoSet_mono {ρ : τ → X → R} {V : Submodule k (X → k)} {C D : Set (X → k)}
    (hCD : C ⊆ D) (h : RecMonoSet ρ V C) : RecMonoSet ρ V D :=
  h.trans (sup_le_sup_right (iSup₂_mono fun _ _ => span_mono
    (Set.inter_subset_inter_left _ hCD)) _)
omit [LinearOrder k] [IsStrictOrderedRing k] in
/-- **P1.** Any `C ⊆ V` generates classes inside the signed ones. -/
theorem recMonoSet_recMono {ρ : τ → X → R} {V : Submodule k (X → k)} {C : Set (X → k)}
    (hC : C ⊆ V) (h : RecMonoSet ρ V C) : RecMono ρ V :=
  h.trans (sup_le_sup_right (iSup₂_mono fun _ _ => span_le.2 fun _ hv => Submodule.mem_inf.2 ⟨hC hv.1, hv.2⟩) _)

/-- The non-negative vectors of `V`, as a pointed cone. -/
def posPart (V : Submodule k (X → k)) : PointedCone k (X → k) where
  carrier := {v | v ∈ V ∧ 0 ≤ v}
  add_mem' ha hb := ⟨V.add_mem ha.1 hb.1, add_nonneg ha.2 hb.2⟩
  zero_mem' := ⟨V.zero_mem, le_rfl⟩
  smul_mem' c _ hv := ⟨V.smul_mem (c : k) hv.1, fun x => mul_nonneg c.2 (hv.2 x)⟩

omit [Fintype X] in theorem orbCone_le {V : Submodule k (X → k)} {T : Module.End k (X → k)} {P : Set (X → k)}
    (hP : P ⊆ V) (hP0 : ∀ μ ∈ P, 0 ≤ μ) (hV : V.map T ≤ V) (hT : ∀ v, 0 ≤ v → 0 ≤ T v) :
    orbCone T P ≤ posPart V := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨μ, hμ, t, rfl⟩
  induction t with
  | zero => exact ⟨by simpa using hP hμ, by simpa using hP0 μ hμ⟩
  | succ n ih =>
    rw [pow_succ', Module.End.mul_apply]
    exact ⟨hV ⟨_, ih.1, rfl⟩, hT _ ih.2⟩

/-- `RecMono⁺prep` implies `RecMono⁺pt` (preparations non-negative and in `V`, `V` invariant). -/
theorem recMonoPrep_pt {ρ : τ → X → R} {V : Submodule k (X → k)} {T : Module.End k (X → k)}
    {P : Set (X → k)} (hP : P ⊆ V) (hP0 : ∀ μ ∈ P, 0 ≤ μ) (hV : V.map T ≤ V)
    (hT : ∀ v, 0 ≤ v → 0 ≤ T v) (h : RecMonoPrep ρ V T P) : RecMonoPt ρ V :=
  recMonoSet_mono (fun _ hv => orbCone_le hP hP0 hV hT hv) h

/-- **P2.** A non-negative vector of `Conc l` vanishes off the atom of `l`. -/
theorem conc_nonneg_eq_zero {ρ : τ → X → R} {l : τ → R} {v : X → k} (hv : 0 ≤ v)
    (hc : v ∈ Conc ρ l) (x : X) (hx : lab ρ x ≠ l) : v x = 0 := by
  obtain ⟨t, ht⟩ : ∃ t, ρ t x ≠ l t := by
    by_contra h; push Not at h; exact hx (funext h)
  have h0 := (mem_Conc.1 hc) t (ρ t x) ht
  rw [rd_apply] at h0
  exact (Finset.sum_eq_zero_iff_of_nonneg (fun z _ => hv z)).1 h0 x
    (Finset.mem_filter.2 ⟨Finset.mem_univ _, rfl⟩)

end NonNeg

section Examples

theorem single_nonneg (i : Fin 4) : (0 : Fin 4 → ℚ) ≤ Pi.single i 1 := Pi.single_nonneg.2 zero_le_one

theorem lab_ne (i j : Fin 4) (t : ℕ) (h : ρSw t i ≠ ρSw t j) : lab ρSw i ≠ lab ρSw j :=
  fun e => h (congrFun e t)

/-- The span of `δ₀, δ₁, (δ₂+δ₃)/2`. -/
noncomputable def V3 : Submodule ℚ (Fin 4 → ℚ) := span ℚ {Pi.single 0 1, Pi.single 1 1, hSw}

theorem mem_V3 {v : Fin 4 → ℚ} (h : v ∈ V3) :
    ∃ a b c : ℚ, v = v4 (a + c / 2) (b + c / 2) 0 0 + c • (hSw - v4 (1 / 2) (1 / 2) 0 0) := by
  obtain ⟨a, z, hz, rfl⟩ := Submodule.mem_span_insert.1 h
  obtain ⟨b, c, rfl⟩ := Submodule.mem_span_pair.1 hz
  refine ⟨a, b, c, ?_⟩
  funext x; fin_cases x <;> simp [hSw, v4] <;> ring

theorem p3_NX (c : ℚ) : c • (hSw - v4 (1 / 2) (1 / 2) 0 0) ∈ NX ρSw := by
  rw [mem_NX]; intro t y
  rw [rd_four]
  by_cases ht : Even t <;> cases y <;>
    simp [ρSw_apply, ht, rSw, eSw, Equiv.swap_apply_def, hSw, v4]

theorem p3_set {C : Set (Fin 4 → ℚ)} (h0 : Pi.single 0 1 ∈ C) (h1 : Pi.single 1 1 ∈ C) :
    RecMonoSet ρSw V3 C := by
  unfold RecMonoSet
  intro v hv
  obtain ⟨a, b, c, rfl⟩ := mem_V3 hv
  have e : v4 (a + c / 2) (b + c / 2) 0 0 = (a + c / 2) • (Pi.single 0 1 : Fin 4 → ℚ) +
      (b + c / 2) • Pi.single 1 1 := by funext x; fin_cases x <;> simp [v4]
  refine add_mem (mem_sup_left ?_) (mem_sup_right (p3_NX c))
  rw [e]
  refine add_mem (smul_mem _ _ ?_) (smul_mem _ _ ?_)
  · exact (le_iSup₂_of_le (lab ρSw 0) (lab_mem_Ls 0) le_rfl :
      span ℚ (C ∩ ((Conc ρSw (lab ρSw 0) : Submodule ℚ _) : Set _)) ≤ _) (subset_span ⟨h0, single_mem_Conc ρSw 0⟩)
  · exact (le_iSup₂_of_le (lab ρSw 1) (lab_mem_Ls 1) le_rfl :
      span ℚ (C ∩ ((Conc ρSw (lab ρSw 1) : Submodule ℚ _) : Set _)) ≤ _) (subset_span ⟨h1, single_mem_Conc ρSw 1⟩)

/-- **P3 refuted.** A bijection, probability preparations and an invariant span that is
`RecMono⁺prep` and `RecMono⁺pt` but violates `Cond`. -/
theorem p3_counter :
    V3.map (push (k := ℚ) eSw) ≤ V3 ∧
      RecMonoPrep ρSw V3 (push eSw) {Pi.single 0 1, Pi.single 1 1, hSw} ∧
      RecMonoPt ρSw V3 ∧ ¬ Cond ρSw V3 := by
  have g0 : (Pi.single 0 1 : Fin 4 → ℚ) ∈ V3 := subset_span (by simp)
  have g1 : (Pi.single 1 1 : Fin 4 → ℚ) ∈ V3 := subset_span (by simp)
  have gh : hSw ∈ V3 := subset_span (by simp)
  have p1 : push (k := ℚ) eSw (Pi.single 1 1) = Pi.single 1 1 := by
    funext x; fin_cases x <;> simp [push, LinearMap.funLeft_apply, eSw, Equiv.swap_apply_def]
  refine ⟨?_, p3_set ?_ ?_, p3_set ⟨g0, single_nonneg 0⟩ ⟨g1, single_nonneg 1⟩, ?_⟩
  · rw [Submodule.map_le_iff_le_comap]
    refine Submodule.span_le.2 ?_
    rintro v (rfl | rfl | rfl)
    · exact show push eSw _ ∈ V3 by rw [push_single0]; exact g0
    · exact show push eSw _ ∈ V3 by rw [p1]; exact g1
    · exact show push eSw _ ∈ V3 by rw [push_hSw]; exact gh
  · exact PointedCone.subset_hull ⟨Pi.single 0 1, by simp, 0, by simp⟩
  · exact PointedCone.subset_hull ⟨Pi.single 1 1, by simp, 0, by simp⟩
  · intro hC
    obtain ⟨u, hu, n, hn, hun⟩ := Submodule.mem_sup.1 (hC (lab ρSw 2) (lab_mem_Ls 2) hSw gh)
    obtain ⟨a, b, c, rfl⟩ := mem_V3 hu
    have h1 := (mem_NX.1 hn) 0 false
    have h2 := (mem_NX.1 hn) 1 false
    simp [rd_four, ρSw_apply, rSw, eSw, Equiv.swap_apply_def] at h1 h2
    have l12 : lab ρSw 1 ≠ lab ρSw 2 := lab_ne 1 2 1 (by decide)
    have l32 : lab ρSw 3 ≠ lab ρSw 2 := lab_ne 3 2 0 (by decide)
    have e1 := congrFun hun 1
    have e2 := congrFun hun 2
    have e3 := congrFun hun 3
    simp [ind_apply, l12, l32, hSw, v4] at e1 e2 e3
    linarith

/-- **P5.** The span of `g2_bij_counter` is not `RecMono⁺pt`. -/
theorem p5_pt : ¬ RecMonoPt ρSw VSw := by
  intro h
  unfold RecMonoPt RecMonoSet at h
  have hh : hSw ∈ VSw := subset_span (by simp)
  have hle : (⨆ l ∈ Ls ρSw, span ℚ ({v | v ∈ VSw ∧ 0 ≤ v} ∩
      ((Conc ρSw l : Submodule ℚ (Fin 4 → ℚ)) : Set (Fin 4 → ℚ)))) ≤
      span ℚ {Pi.single 0 1} := by
    refine iSup₂_le fun l _ => span_le.2 ?_
    rintro v ⟨⟨hv, h0⟩, hc⟩
    obtain ⟨a, b, rfl⟩ := mem_VSw.1 hv
    have hb : b = 0 := by
      by_cases hl : lab ρSw 2 = l
      · have := conc_nonneg_eq_zero h0 hc 3 (hl ▸ lab_ne 3 2 0 (by decide))
        rw [vSw_eq] at this; simp [v4] at this; exact this
      · have := conc_nonneg_eq_zero h0 hc 2 hl
        rw [vSw_eq] at this; simp [v4] at this; exact this
    subst hb
    exact mem_span_singleton.2 ⟨a, by simp⟩
  obtain ⟨u, hu, n, hn, hun⟩ := Submodule.mem_sup.1 (h hh)
  obtain ⟨a, rfl⟩ := mem_span_singleton.1 (hle hu)
  have h1 := (mem_NX.1 hn) 0 false
  simp [rd_four, ρSw_apply, rSw] at h1
  have e1 := congrFun hun 1
  have e2 := congrFun hun 2
  simp [hSw, v4] at e1 e2
  linarith

/-- **P5** for the preparation-mixture notion. -/
theorem p5_prep : ¬ RecMonoPrep ρSw VSw (push eSw) {Pi.single 0 1, hSw} := fun h =>
  p5_pt (recMonoPrep_pt (by rintro v (rfl | rfl) <;> exact subset_span (by simp))
    (by rintro v (rfl | rfl); exacts [single_nonneg 0, fun x => by fin_cases x <;> norm_num [hSw, v4]])
    (by rw [Submodule.map_le_iff_le_comap]; refine span_le.2 ?_; rintro v (rfl | rfl)
        · exact show push eSw _ ∈ VSw by rw [push_single0]; exact subset_span (by simp)
        · exact show push eSw _ ∈ VSw by rw [push_hSw]; exact subset_span (by simp))
    (fun _ h _ => h _) h)

/-- The identity on `Fin 4` with readout `(0,0,1,1)` at every time. -/
def ρId : ℕ → Fin 4 → Bool := fun _ x => decide (x = 2 ∨ x = 3)

/-- The span of `(δ₀+δ₂)/2` and `δ₃`. -/
noncomputable def V4 : Submodule ℚ (Fin 4 → ℚ) := span ℚ {v4 (1 / 2) 0 (1 / 2) 0, Pi.single 3 1}

theorem rd_Id (t : ℕ) (y : Bool) (v : Fin 4 → ℚ) :
    rd ρId t y v = if y = false then v 0 + v 1 else v 2 + v 3 := by
  rw [rd_apply, Finset.sum_filter, Fin.sum_univ_four]; cases y <;> simp [ρId]
set_option linter.unnecessarySeqFocus false in
/-- **P4 refuted.** `Cond` holds while `RecMono⁺pt` and `RecMono⁺prep` fail. -/
theorem p4_counter : Cond ρId V4 ∧ ¬ RecMonoPt ρId V4 ∧
    ¬ RecMonoPrep ρId V4 1 {v4 (1 / 2) 0 (1 / 2) 0, Pi.single 3 1} := by
  have hN : ∀ c : ℚ, v4 0 0 c (-c) ∈ NX ρId := fun c => mem_NX.2 fun t y => by
    rw [rd_Id]; cases y <;> simp [v4]
  have g : ∀ a b : ℚ, a • v4 (1 / 2) 0 (1 / 2) 0 + b • (Pi.single 3 1 : Fin 4 → ℚ) ∈ V4 :=
    fun a b => add_mem (smul_mem _ _ (subset_span (by simp))) (smul_mem _ _ (subset_span (by simp)))
  have key : ∀ z x, lab ρId z = lab ρId x ↔ ρId 0 z = ρId 0 x :=
    fun z x => ⟨fun e => congrFun e 0, fun e => funext fun _ => e⟩
  have hpt : ¬ RecMonoPt ρId V4 := by
    intro h; unfold RecMonoPt RecMonoSet at h
    have hle : (⨆ l ∈ Ls ρId, span ℚ ({v | v ∈ V4 ∧ 0 ≤ v} ∩
        ((Conc ρId l : Submodule ℚ (Fin 4 → ℚ)) : Set (Fin 4 → ℚ)))) ≤ span ℚ {Pi.single 3 1} := by
      refine iSup₂_le fun l _ => span_le.2 ?_
      rintro v ⟨⟨hv, h0⟩, hc⟩
      obtain ⟨a, b, rfl⟩ := mem_span_pair.1 hv
      have ha : a = 0 := by
        by_cases hl : lab ρId 0 = l
        · simpa [v4] using conc_nonneg_eq_zero h0 hc 2 (hl ▸ by simp [key, ρId])
        · simpa [v4] using conc_nonneg_eq_zero h0 hc 0 hl
      subst ha; exact mem_span_singleton.2 ⟨b, by simp⟩
    obtain ⟨u, hu, n, hn, hun⟩ := mem_sup.1 (h (g 1 0))
    obtain ⟨β, rfl⟩ := mem_span_singleton.1 (hle hu)
    have h1 := (mem_NX.1 hn) 0 false
    have e0 := congrFun hun 0; have e1 := congrFun hun 1
    rw [rd_Id] at h1; simp [v4] at h1 e0 e1; linarith
  refine ⟨?_, hpt, fun h => hpt (recMonoPrep_pt ?_ ?_ ?_ (fun _ h => h) h)⟩
  · intro l hl v hv
    obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hl
    obtain ⟨a, b, rfl⟩ := mem_span_pair.1 hv
    fin_cases x <;> [refine mem_sup.2 ⟨_, g a (-(a / 2)), _, hN (-(a / 2)), ?_⟩;
      refine mem_sup.2 ⟨_, g a (-(a / 2)), _, hN (-(a / 2)), ?_⟩;
      refine mem_sup.2 ⟨_, g 0 (b + a / 2), _, hN (a / 2), ?_⟩;
      refine mem_sup.2 ⟨_, g 0 (b + a / 2), _, hN (a / 2), ?_⟩] <;>
    (funext z; fin_cases z <;> simp [ind_apply, key, ρId, v4] <;> ring)
  · rintro v (rfl | rfl) <;> exact subset_span (by simp)
  · rintro v (rfl | rfl)
    · intro z; fin_cases z <;> simp [v4, Fin.ext_iff]
    · exact single_nonneg 3
  · rintro _ ⟨w, hw, rfl⟩; exact hw

end Examples

#print axioms recMonoSet_recMono
#print axioms recMonoPrep_pt
#print axioms conc_nonneg_eq_zero
#print axioms p3_counter
#print axioms p4_counter
#print axioms p5_pt
#print axioms p5_prep

end BornNat
