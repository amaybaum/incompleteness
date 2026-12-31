/-
L2_Main46 — Main §4.6, "Structural Exclusion of Observers from Fast-Mixing Regions". Lean 4.33.0, core only.
`K` is any linearly ordered field; the reals are the intended case, with `c = 1/e`. Norms enter through their squares.

PART A (refutation of the PRINTED theorem). Printed: "(EM) The local effective channel K_{Σ_loc(V)} mixes, with mixing
time τ_mix set by its (dissipative) spectral gap" and "for any partition V of bounded coupling-graph diameter ...
τ_B(V) ≤ τ_mix(Σ_loc(V)) + O(ε)", with Σ_loc(V) = what V reaches in at most τ_S/Δt steps.
  `Ring5.printed_theorem_fails`, `Ring5.tauB_pair`: five cells on a ring, two values, second-order nearest-neighbour rule,
     uniform law, τ_S = Δt. All non-trivial eigenvalues are 0 (K³ = 0), so the spectral mixing time is 0; τ_B ≥ 2Δt when
     V is the present value of cell 0, and τ_B = 3Δt exactly when V is the full pair of cell 0.
  `Ring5.rule`, `reached`, `reached_pair`, `reached_back`, `content`: Σ is what cell 0 reaches forwards, and what it depends
     on backwards, in one update.
  `Line.line_instance`: the same on the infinite line for every number r of updates; discrepancy > rΔt, so no fixed O(ε).
  `Sys.tauMix_gt`: with a norm-bound mixing time the printed inequality is safe, but τ_mix > τ_S always.
PART B (the CORRECTED theorem, proved on its own). `FinSys.corrected_theorem` (finite S, bijection φ, any φ-invariant
  weights, zero weights allowed), `FinSys.corrected_tauB`, `FinSys.corrected_events`; abstract form `Sys.selection`,
  `Sys.tauB_le_tauMix`, which also covers regions of an infinite lattice once L²(μ) is known to satisfy `Sys` (paper).
  `Sys.tauMix_of_rate`: τ_mix < τ(1+ln C)+Δt. Not empty: `Ring5.em_instance` (τ_mix = 3Δt), `Line.line_instance`.

DOES NOT SAY: that any physical region satisfies (EM); anything about the exact visible law beyond the iterated channel;
that ordered fields without square roots have norms (a, b, r below are given nonnegative roots); the identification of
finite combinations of characters with L² of the uniform law on the line (Plancherel) is a paper step.
CORRESPONDENCE: `sys.U f = f∘φ` = 𝒰_φ f; `condE` = P_Σ; `chan` = 𝒦_Σ; `iter n` = 𝒦_Σⁿ; `EM c N` = (EM) at N updates;
`Least (EM c) N` = "τ_mix(Σ) = NΔt"; `Settled` = "from n₀Δt on all correlations stay ≤ c‖f‖‖g‖"; `n/N` = ⌊nΔt/τ_mix⌋.
-/
set_option linter.unusedSectionVars false
open Lean.Grind
attribute [local instance] Semiring.natCast

/-! ## 1. Ordered-field facts -/
section Field0
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]

theorem sq_le_sq {x y : K} (h0 : 0 ≤ x) (h : x ≤ y) : x^2 ≤ y^2 := by
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ y - x by grind) (show 0 ≤ y + x by grind)
  grind

theorem abs_le_of_sq_le {x y : K} (h0 : 0 ≤ y) (h : x^2 ≤ y^2) : -y ≤ x ∧ x ≤ y := by
  constructor
  · apply Classical.byContradiction; intro hn
    have h1 := OrderedRing.mul_pos (show 0 < -x - y by grind) (show 0 < -x + y by grind)
    grind
  · apply Classical.byContradiction; intro hn
    have h1 := OrderedRing.mul_pos (show 0 < x - y by grind) (show 0 < x + y by grind)
    grind

theorem eq_zero_of_sq_le_zero {x : K} (h : x^2 ≤ 0) : x = 0 := by
  have := abs_le_of_sq_le (x := x) (y := 0) (by grind) (by grind)
  grind

theorem pow_nonneg' {c : K} (h : 0 ≤ c) (q : Nat) : 0 ≤ c^q := by
  induction q with
  | zero => have := OrderedRing.zero_le_one (R := K); grind
  | succ q ih => have := OrderedRing.mul_nonneg ih h; grind
end Field0

/-! ## 2. The abstract setting: observables, exact update, conditional expectation -/

/-- `H` = square-integrable observables with `ip f g = μ(f g)`; `lc x a y = x + a y`; `U f = f ∘ φ`;
`M f` = "`f` is a function of the content of Σ"; `P` = conditional expectation onto `M`. -/
structure Sys (K : Type) [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K]
    [OrderedRing K] (H : Type) where
  lc : H → K → H → H
  ip : H → H → K
  ip_symm : ∀ x y, ip x y = ip y x
  ip_lc : ∀ x a y z, ip (lc x a y) z = ip x z + a * ip y z
  ip_nonneg : ∀ x, 0 ≤ ip x x
  one : H
  ip_one : ip one one = 1
  U : H → H
  U_lc : ∀ x a y, U (lc x a y) = lc (U x) a (U y)
  U_ip : ∀ x y, ip (U x) (U y) = ip x y
  U_one : U one = one
  M : H → Prop
  M_one : M one
  M_lc : ∀ x a y, M x → M y → M (lc x a y)
  P : H → H
  P_lc : ∀ x a y, P (lc x a y) = lc (P x) a (P y)
  P_M : ∀ x, M (P x)
  P_ip : ∀ x m, M m → ip (P x) m = ip x m

namespace Sys
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]
variable {H : Type} (A : Sys K H)

theorem ip_lc_right (z x : H) (a : K) (y : H) : A.ip z (A.lc x a y) = A.ip z x + a * A.ip z y := by
  rw [A.ip_symm, A.ip_lc, A.ip_symm x, A.ip_symm y]

theorem nsq_lc (x : H) (a : K) (y : H) :
    A.ip (A.lc x a y) (A.lc x a y) = A.ip x x + 2 * a * A.ip x y + a^2 * A.ip y y := by
  rw [A.ip_lc, A.ip_lc_right, A.ip_lc_right, A.ip_symm y x]; grind

/-- Cauchy–Schwarz -/
theorem cs (x y : H) : (A.ip x y)^2 ≤ A.ip x x * A.ip y y := by
  have hx := A.ip_nonneg x
  have hy := A.ip_nonneg y
  have key : ∀ t, 0 ≤ A.ip x x + 2 * t * A.ip x y + t^2 * A.ip y y := fun t => by
    rw [← A.nsq_lc]; exact A.ip_nonneg _
  generalize A.ip x x = a at *
  generalize A.ip y y = b at *
  generalize A.ip x y = c at *
  by_cases hb : b = 0
  · by_cases hc : c = 0
    · rw [hb, hc]; grind
    · have h1 := key (-(a+1) * c⁻¹)
      have h2 := Field.mul_inv_cancel hc
      have h3 := OrderedRing.zero_le_one (R := K)
      have : a + 2 * (-(a+1) * c⁻¹) * c + (-(a+1) * c⁻¹)^2 * b = -a - 2 := by grind
      grind
  · have h1 := OrderedRing.mul_nonneg hy (key (-c * b⁻¹))
    have h2 := Field.mul_inv_cancel hb
    have : b * (a + 2 * (-c * b⁻¹) * c + (-c * b⁻¹)^2 * b) = a * b - c^2 := by grind
    grind

theorem null_ip {d : H} (h : A.ip d d ≤ 0) (z : H) : A.ip d z = 0 := by
  have h0 := A.ip_nonneg d
  have h1 := A.cs d z
  have h2 : A.ip d d = 0 := by grind
  rw [h2] at h1
  exact eq_zero_of_sq_le_zero (by grind)

/-- equality in `L²` (almost everywhere) -/
def Eqv (x y : H) : Prop := ∀ z, A.ip x z = A.ip y z

theorem eqv_of_null {x y : H} (h : A.ip (A.lc x (-1) y) (A.lc x (-1) y) ≤ 0) : A.Eqv x y := by
  intro z
  have := A.null_ip h z
  rw [A.ip_lc] at this; grind

theorem null_of_eqv {x y : H} (h : A.Eqv x y) : A.ip (A.lc x (-1) y) (A.lc x (-1) y) = 0 := by
  rw [A.ip_lc, h]; grind

theorem nsq_eqv {x y : H} (h : A.Eqv x y) : A.ip x x = A.ip y y := by
  rw [h x, A.ip_symm, h y]

/-- a linear contraction respects equality in `L²` -/
theorem congr_of_contr (L : H → H) (hl : ∀ x a y, L (A.lc x a y) = A.lc (L x) a (L y))
    (hc : ∀ x, A.ip (L x) (L x) ≤ A.ip x x) {x y : H} (h : A.Eqv x y) : A.Eqv (L x) (L y) := by
  apply A.eqv_of_null
  have h1 := hc (A.lc x (-1) y)
  rw [hl, A.null_of_eqv h] at h1
  exact h1

theorem P_contr (x : H) : A.ip (A.P x) (A.P x) ≤ A.ip x x := by
  have h1 := A.ip_nonneg (A.lc x (-1) (A.P x))
  rw [A.nsq_lc, ← A.P_ip x _ (A.P_M x)] at h1
  grind

theorem P_id {m : H} (h : A.M m) : A.Eqv (A.P m) m := by
  apply A.eqv_of_null
  have hd := A.M_lc _ (-1) _ (A.P_M m) h
  have h1 := A.P_ip m _ hd
  rw [A.ip_lc, h1]; grind

/-- the effective channel `K_Σ = P_Σ U_φ P_Σ` -/
def ch (x : H) : H := A.P (A.U (A.P x))

/-- its iterates `K_Σ^n` -/
def it : Nat → H → H
  | 0, x => x
  | n+1, x => A.ch (it n x)

/-- iterates of the exact update: `f ∘ φ^n` -/
def ex : Nat → H → H
  | 0, x => x
  | n+1, x => A.U (ex n x)

theorem ch_lc (x : H) (a : K) (y : H) : A.ch (A.lc x a y) = A.lc (A.ch x) a (A.ch y) := by
  simp only [ch, A.P_lc, A.U_lc]

theorem ch_contr (x : H) : A.ip (A.ch x) (A.ch x) ≤ A.ip x x := by
  have h1 := A.P_contr (A.U (A.P x))
  have h2 := A.P_contr x
  rw [A.U_ip] at h1
  unfold ch; grind

theorem ch_mean (x : H) : A.ip A.one (A.ch x) = A.ip A.one x := by
  have h : A.ip (A.U (A.P x)) A.one = A.ip (A.P x) A.one := by
    have := A.U_ip (A.P x) A.one
    rwa [A.U_one] at this
  rw [ch, A.ip_symm, A.P_ip _ _ A.M_one, h, A.P_ip _ _ A.M_one, A.ip_symm]

theorem it_lc (n : Nat) (x : H) (a : K) (y : H) : A.it n (A.lc x a y) = A.lc (A.it n x) a (A.it n y) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [it, ih, A.ch_lc]

theorem it_contr (n : Nat) (x : H) : A.ip (A.it n x) (A.it n x) ≤ A.ip x x := by
  induction n with
  | zero => simp only [it]; grind
  | succ n ih => have := A.ch_contr (A.it n x); simp only [it]; grind

theorem it_mean (n : Nat) (x : H) : A.ip A.one (A.it n x) = A.ip A.one x := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [it, A.ch_mean, ih]

theorem it_M (n : Nat) {x : H} (h : A.M x) : A.M (A.it n x) := by
  cases n with
  | zero => exact h
  | succ n => exact A.P_M _

theorem it_add (m n : Nat) (x : H) : A.it (m + n) x = A.it m (A.it n x) := by
  induction m with
  | zero => simp [it]
  | succ m ih => rw [Nat.succ_add]; simp only [it, ih]

/-- the channel fixes constants (almost everywhere): a consequence, not an assumption -/
theorem it_one (n : Nat) : A.Eqv (A.it n A.one) A.one := by
  apply A.eqv_of_null
  have h1 := A.it_contr n A.one
  have h2 := A.it_mean n A.one
  rw [A.ip_one] at h1 h2
  rw [A.nsq_lc, A.ip_symm _ A.one, h2, A.ip_one]
  grind

/-- `f - μ(f)` -/
def cen (f : H) : H := A.lc f (-(A.ip A.one f)) A.one

theorem cen_M {f : H} (h : A.M f) : A.M (A.cen f) := A.M_lc _ _ _ h A.M_one
theorem cen_mean (f : H) : A.ip A.one (A.cen f) = 0 := by
  rw [cen, A.ip_lc_right, A.ip_one]; grind
theorem cen_nsq (f : H) : A.ip (A.cen f) (A.cen f) = A.ip f f - (A.ip A.one f)^2 := by
  rw [cen, A.nsq_lc, A.ip_one, A.ip_symm f A.one]; grind

/-- the correlation `μ(g K^n f) - μ(g) μ(f)` -/
def corr (g : H) (n : Nat) (f : H) : K := A.ip g (A.it n f) - A.ip A.one g * A.ip A.one f

theorem corr_eq (g : H) (n : Nat) (f : H) : A.corr g n f = A.ip (A.it n (A.cen f)) g := by
  rw [cen, A.it_lc, A.ip_lc, A.it_one n g, corr, A.ip_symm g]; grind

theorem corr_sq_le {g f : H} {n : Nat} {e : K} (he : 0 ≤ e)
    (h : A.ip (A.it n (A.cen f)) (A.it n (A.cen f)) ≤ e * A.ip (A.cen f) (A.cen f)) :
    (A.corr g n f)^2 ≤ e * (A.ip f f * A.ip g g) := by
  rw [corr_eq]
  have h1 := A.cs (A.it n (A.cen f)) g
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right h (A.ip_nonneg g)
  have h3 : A.ip (A.cen f) (A.cen f) ≤ A.ip f f := by
    have := OrderedRing.sq_nonneg (a := A.ip A.one f)
    rw [A.cen_nsq]; grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right h3 (A.ip_nonneg g)
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left h4 he
  grind

/-- (EM) at `N` updates with factor `c` (the manuscript's `c = 1/e`), squared norms -/
def EM (c : K) (N : Nat) : Prop :=
  ∀ g, A.M g → A.ip A.one g = 0 → A.ip (A.it N g) (A.it N g) ≤ c^2 * A.ip g g

theorem decay_blocks {c : K} {N : Nat} (hEM : A.EM c N) {g : H} (hg : A.M g)
    (h0 : A.ip A.one g = 0) (q : Nat) :
    A.ip (A.it (q*N) g) (A.it (q*N) g) ≤ (c^q)^2 * A.ip g g := by
  induction q with
  | zero => simp only [Nat.zero_mul, it]; grind
  | succ q ih =>
    have e : (q+1)*N = N + q*N := by rw [Nat.succ_mul, Nat.add_comm]
    rw [e, A.it_add]
    have h1 := hEM _ (A.it_M (q*N) hg) (by rw [A.it_mean, h0])
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left ih (OrderedRing.sq_nonneg (a := c))
    have h3 : (c^(q+1))^2 = c^2 * (c^q)^2 := by rw [Semiring.pow_succ]; grind
    rw [h3]; grind

/-- THEOREM of §4.6 (corrected), squared form -/
theorem selection_sq {c : K} {N : Nat} (hEM : A.EM c N) {f : H} (hf : A.M f) (g : H) (n : Nat) :
    (A.corr g n f)^2 ≤ (c^(n/N))^2 * (A.ip f f * A.ip g g) := by
  apply A.corr_sq_le OrderedRing.sq_nonneg
  have e : n = n % N + n/N*N := by rw [Nat.mul_comm]; exact (Nat.mod_add_div n N).symm
  have h1 := A.decay_blocks hEM (A.cen_M hf) (A.cen_mean f) (n/N)
  have h2 := A.it_contr (n % N) (A.it (n/N*N) (A.cen f))
  rw [← A.it_add, ← e] at h2
  grind

/-- THEOREM of §4.6 (corrected), with norms: `a = ‖f‖`, `b = ‖g‖` are the nonnegative square roots -/
theorem selection {c : K} (hc : 0 ≤ c) {N : Nat} (hEM : A.EM c N) {f : H} (hf : A.M f) (g : H) (n : Nat)
    {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha2 : a^2 = A.ip f f) (hb2 : b^2 = A.ip g g) :
    -(c^(n/N) * a * b) ≤ A.ip g (A.it n f) - A.ip A.one g * A.ip A.one f ∧
      A.ip g (A.it n f) - A.ip A.one g * A.ip A.one f ≤ c^(n/N) * a * b := by
  apply abs_le_of_sq_le
  · exact OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (pow_nonneg' hc _) ha) hb
  · have h1 := A.selection_sq hEM hf g n
    unfold corr at h1
    have h2 : (c^(n/N) * a * b)^2 = (c^(n/N))^2 * (a^2 * b^2) := by grind
    rw [h2, ha2, hb2]; exact h1

/-- least natural number with a property -/
def Least (p : Nat → Prop) (n : Nat) : Prop := p n ∧ ∀ m, p m → n ≤ m

theorem exists_least {p : Nat → Prop} (n : Nat) (h : p n) : ∃ m, Least p m := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h1 : ∃ m, m < n ∧ p m
    · obtain ⟨m, hm, hp⟩ := h1; exact ih m hm hp
    · exact ⟨n, h, fun m hm => Classical.byContradiction fun hn => h1 ⟨m, by omega, hm⟩⟩

/-- from `n₀` updates on, all correlations of functions of `V` with functions of `Σ` are `≤ c‖f‖‖g‖` -/
def Settled (V : H → Prop) (c : K) (n₀ : Nat) : Prop :=
  ∀ n, n₀ ≤ n → ∀ f, V f → ∀ g, A.M g → (A.corr g n f)^2 ≤ c^2 * (A.ip f f * A.ip g g)

theorem settled_of_EM {V : H → Prop} (hV : ∀ f, V f → A.M f) {c : K} {N : Nat} (hEM : A.EM c N) :
    A.Settled V c N := by
  intro n hn f hf g _
  apply A.corr_sq_le OrderedRing.sq_nonneg
  have h1 := hEM _ (A.cen_M (hV f hf)) (A.cen_mean f)
  have h2 := A.it_contr (n - N) (A.it N (A.cen f))
  rw [← A.it_add, Nat.sub_add_cancel hn] at h2
  grind

/-- `τ_B(V) ≤ τ_mix(Σ)`: both least times exist and compare; `Δt` is the update step -/
theorem tauB_le_tauMix {V : H → Prop} (hV : ∀ f, V f → A.M f) {c : K} {N : Nat}
    (hN : Least (A.EM c) N) {Δt : K} (hΔ : 0 ≤ Δt) :
    ∃ nB, Least (A.Settled V c) nB ∧ (nB : K) * Δt ≤ (N : K) * Δt := by
  have h := A.settled_of_EM hV hN.1
  obtain ⟨nB, hB⟩ := exists_least N h
  exact ⟨nB, hB, OrderedRing.mul_le_mul_of_nonneg_right
    (OrderedRing.natCast_le_natCast_of_le _ _ (hB.2 _ h)) hΔ⟩

/-! ### functions that stay functions of Σ -/

theorem U_eqv {x y : H} (h : A.Eqv x y) : A.Eqv (A.U x) (A.U y) :=
  A.congr_of_contr A.U A.U_lc (fun x => by rw [A.U_ip]; grind) h
theorem Pr_eqv {x y : H} (h : A.Eqv x y) : A.Eqv (A.P x) (A.P y) :=
  A.congr_of_contr A.P A.P_lc A.P_contr h
theorem eqv_trans {x y z : H} (h : A.Eqv x y) (h' : A.Eqv y z) : A.Eqv x z :=
  fun w => (h w).trans (h' w)

/-- while `f∘φ^k` is a function of `Σ`, the iterated channel IS the exact update on `f` -/
theorem it_eq_ex {f : H} {r : Nat} (h : ∀ k, k ≤ r → A.M (A.ex k f)) :
    ∀ k, k ≤ r → A.Eqv (A.it k f) (A.ex k f) := by
  intro k
  induction k with
  | zero => intro _ z; rfl
  | succ k ih =>
    intro hk
    have h1 := A.eqv_trans (A.Pr_eqv (ih (by omega))) (A.P_id (h k (by omega)))
    exact A.eqv_trans (A.Pr_eqv (A.U_eqv h1)) (A.P_id (h (k+1) hk))

theorem ex_nsq (k : Nat) (f : H) : A.ip (A.ex k f) (A.ex k f) = A.ip f f := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [ex, A.U_ip, ih]

/-- `K_Σ^k` preserves the norm of `f` for `k ≤ r` -/
theorem norm_preserved {f : H} {r : Nat} (h : ∀ k, k ≤ r → A.M (A.ex k f)) {k : Nat} (hk : k ≤ r) :
    A.ip (A.it k f) (A.it k f) = A.ip f f := by
  rw [A.nsq_eqv (A.it_eq_ex h k hk), A.ex_nsq]

theorem ex_cen (k : Nat) (f : H) : A.ex k (A.cen f) = A.lc (A.ex k f) (-(A.ip A.one f)) A.one := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [ex, ih, A.U_lc, A.U_one]

/-- (i) if some non-constant `f` stays a function of `Σ` for `r` updates, then `τ_mix > r Δt`;
`τS < (r+1)Δt` is the meaning of `r = ⌊τ_S/Δt⌋` -/
theorem tauMix_gt {f : H} {r : Nat} (h : ∀ k, k ≤ r → A.M (A.ex k f))
    (hvar : (A.ip A.one f)^2 < A.ip f f) {c : K} (hc : 0 ≤ c) (hc1 : c < 1) {N : Nat} (hEM : A.EM c N) :
    r < N ∧ ∀ Δt τS : K, 0 ≤ Δt → τS < ((r+1 : Nat) : K) * Δt → τS < (N : K) * Δt := by
  have h1 : r < N := by
    apply Classical.byContradiction; intro hn
    have hs : ∀ k, k ≤ r → A.M (A.ex k (A.cen f)) := fun k hk => by
      rw [A.ex_cen]; exact A.M_lc _ _ _ (h k hk) A.M_one
    have hf : A.M f := h 0 (by omega)
    have h2 := hEM _ (A.cen_M hf) (A.cen_mean f)
    rw [A.norm_preserved hs (show N ≤ r by omega), A.cen_nsq] at h2
    have h3 := OrderedRing.mul_nonneg hc (show 0 ≤ 1 - c by grind)
    have h4 := OrderedRing.mul_pos (show 0 < 1 - c^2 by grind) (show 0 < A.ip f f - (A.ip A.one f)^2 by grind)
    grind
  refine ⟨h1, fun Δt τS hΔ hτ => ?_⟩
  have := OrderedRing.mul_le_mul_of_nonneg_right
    (OrderedRing.natCast_le_natCast_of_le (R := K) (r+1) N h1) hΔ
  grind

/-! ### events, and the conversion from a rate -/

/-- event bound: `f = 1_B`, `g = 1_A` (indicators: norm² = mean), `s = sqrt(μ(B)/μ(A))` -/
theorem event_bound {c : K} (hc : 0 ≤ c) {N : Nat} (hEM : A.EM c N) {f g : H} (hf : A.M f)
    (hfi : A.ip f f = A.ip A.one f) (hgi : A.ip g g = A.ip A.one g) (hA : 0 < A.ip A.one g)
    {s : K} (hs : 0 ≤ s) (hs2 : s^2 = A.ip A.one f / A.ip A.one g) (n : Nat) :
    -(c^(n/N) * s) ≤ A.ip g (A.it n f) / A.ip A.one g - A.ip A.one f ∧
      A.ip g (A.it n f) / A.ip A.one g - A.ip A.one f ≤ c^(n/N) * s := by
  apply abs_le_of_sq_le (OrderedRing.mul_nonneg (pow_nonneg' hc _) hs)
  have h1 := A.selection_sq hEM hf g n
  unfold corr at h1
  rw [hfi, hgi] at h1
  rw [Field.div_eq_mul_inv] at *
  generalize A.ip g (A.it n f) = j at *
  generalize A.ip A.one g = p at *
  generalize A.ip A.one f = b at *
  generalize c^(n/N) = d at *
  have hu := Field.mul_inv_cancel (show p ≠ 0 by grind)
  generalize p⁻¹ = u at *
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right h1 (OrderedRing.sq_nonneg (a := u))
  have e1 : (j - p*b)^2 * u^2 = (j*u - b)^2 := by
    have : (j - p*b) * u = j*u - b := by grind
    grind
  have e2 : d^2 * (b*p) * u^2 = (d*s)^2 := by
    have : d^2 * (b*p) * u^2 = d^2 * (b*u) * (p*u) := by grind
    rw [this, hu, ← hs2]; grind
  grind

/-- rate to time: `E x = e^{-x}`, `l = ln C`, `c = e^{-1}`, `n₀ = ⌈τ(1+ln C)/Δt⌉`. -/
theorem tauMix_of_rate (E : K → K) (hE0 : ∀ x, 0 ≤ E x) (hE : ∀ x y, x ≤ y → E y ≤ E x)
    {C l c τ Δt : K} (hC : 0 ≤ C) (hCl : C * E (1 + l) = c) (hτ : 0 < τ)
    (hrate : ∀ n g, A.M g → A.ip A.one g = 0 →
      A.ip (A.it n g) (A.it n g) ≤ (C * E ((n:K) * Δt / τ))^2 * A.ip g g)
    {n₀ : Nat} (h1 : τ * (1 + l) ≤ (n₀ : K) * Δt) (h2 : (n₀ : K) * Δt < τ * (1 + l) + Δt)
    (hΔ : 0 < Δt) {N : Nat} (hN : Least (A.EM c) N) : (N : K) * Δt < τ * (1 + l) + Δt := by
  have hEM : A.EM c n₀ := by
    intro g hg h0
    have h3 := hrate n₀ g hg h0
    have h4 : 1 + l ≤ (n₀ : K) * Δt / τ := by
      rw [Field.div_eq_mul_inv, Field.IsOrdered.le_mul_inv_iff_mul_le _ _ hτ]; grind
    have h5 := OrderedRing.mul_le_mul_of_nonneg_left (hE _ _ h4) hC
    rw [hCl] at h5
    have h6 := sq_le_sq (OrderedRing.mul_nonneg hC (hE0 _)) h5
    have h7 := OrderedRing.mul_le_mul_of_nonneg_right h6 (A.ip_nonneg g)
    grind
  have := OrderedRing.mul_le_mul_of_nonneg_right
    (OrderedRing.natCast_le_natCast_of_le (R := K) _ _ (hN.2 _ hEM)) (show 0 ≤ Δt by grind)
  grind
end Sys

/-! ## 3. Finite sums -/
section Sums
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]
variable {S : Type}

def sum (l : List S) (F : S → K) : K :=
  match l with
  | [] => 0
  | s :: l => F s + sum l F

theorem sum_congr {l : List S} {F G : S → K} (h : ∀ s, F s = G s) : sum l F = sum l G := by
  rw [show F = G from funext h]
theorem sum_zero (l : List S) : sum l (fun _ => (0:K)) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [sum, ih]; grind
theorem sum_lin (l : List S) (F G : S → K) (a : K) :
    sum l (fun s => F s + a * G s) = sum l F + a * sum l G := by
  induction l with
  | nil => simp only [sum]; grind
  | cons s l ih => simp only [sum, ih]; grind
theorem sum_mul (l : List S) (F : S → K) (a : K) : sum l (fun s => F s * a) = sum l F * a := by
  induction l with
  | nil => simp only [sum]; grind
  | cons s l ih => simp only [sum, ih]; grind
theorem sum_add (l : List S) (F G : S → K) : sum l (fun s => F s + G s) = sum l F + sum l G := by
  induction l with
  | nil => simp only [sum]; grind
  | cons s l ih => simp only [sum, ih]; grind
theorem sum_nonneg (l : List S) (F : S → K) (h : ∀ s, 0 ≤ F s) : 0 ≤ sum l F := by
  induction l with
  | nil => simp only [sum]; grind
  | cons s l ih => have := h s; simp only [sum]; grind
theorem term_le_sum {l : List S} {F : S → K} (h : ∀ s, 0 ≤ F s) {t : S} (ht : t ∈ l) : F t ≤ sum l F := by
  induction l with
  | nil => cases ht
  | cons s l ih =>
    have h1 := sum_nonneg l F h
    have h2 := h s
    simp only [sum]
    rcases List.mem_cons.1 ht with rfl | h3
    · grind
    · have := ih h3; grind
theorem sum_comm {T : Type} (l : List S) (m : List T) (F : S → T → K) :
    sum l (fun s => sum m (fun t => F s t)) = sum m (fun t => sum l (fun s => F s t)) := by
  induction l with
  | nil => simp only [sum, sum_zero]
  | cons s l ih => simp only [sum, ih, sum_add]
theorem sum_notin [DecidableEq S] {l : List S} {t : S} (ht : t ∉ l) (G : S → K) :
    sum l (fun s => if s = t then G s else 0) = 0 := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    rw [List.mem_cons, _root_.not_or] at ht
    have h1 : ¬ s = t := fun h => ht.1 h.symm
    simp only [sum, ih ht.2, if_neg h1]; grind
theorem sum_delta [DecidableEq S] {l : List S} (hn : l.Nodup) {t : S} (ht : t ∈ l) (G : S → K) :
    sum l (fun s => if s = t then G s else 0) = G t := by
  induction l with
  | nil => cases ht
  | cons s l ih =>
    rw [List.nodup_cons] at hn
    by_cases h : s = t
    · subst h; simp only [sum, sum_notin hn.1, if_true]; grind
    · have h2 : t ∈ l := by
        rcases List.mem_cons.1 ht with h3 | h3
        · exact absurd h3.symm h
        · exact h3
      simp only [sum, ih hn.2 h2, if_neg h]; grind
/-- a bijection permutes the terms -/
theorem sum_bij {l : List S} (hn : l.Nodup) (hm : ∀ s, s ∈ l) (φ ψ : S → S)
    (h1 : ∀ s, ψ (φ s) = s) (h2 : ∀ s, φ (ψ s) = s) (F : S → K) :
    sum l (fun s => F (φ s)) = sum l F := by
  classical
  have e1 : ∀ s, F (φ s) = sum l (fun t => if t = φ s then F t else 0) :=
    fun s => (sum_delta hn (hm _) F).symm
  rw [sum_congr e1, sum_comm]
  apply sum_congr; intro t
  have e2 : ∀ s, (if t = φ s then F t else 0) = (if s = ψ t then (fun _ => F t) s else 0) := by
    intro s
    by_cases h : t = φ s
    · rw [if_pos h, if_pos (by rw [h, h1])]
    · rw [if_neg h, if_neg (fun h' => h (by rw [h', h2]))]
  rw [sum_congr e2, sum_delta hn (hm _)]
end Sums

/-! ## 4. Finite deterministic reversible systems -/

/-- finite state set `S` (listed once each in `els`), bijection `φ` with inverse `ψ`, `φ`-invariant probability
weights `w` (zero weights allowed), `π s` = the content of `Σ` in the state `s`. -/
structure FinSys (K : Type) [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K]
    [OrderedRing K] (S C : Type) where
  els : List S
  nodup : els.Nodup
  mem : ∀ s, s ∈ els
  φ : S → S
  ψ : S → S
  left : ∀ s, ψ (φ s) = s
  right : ∀ s, φ (ψ s) = s
  w : S → K
  w_nonneg : ∀ s, 0 ≤ w s
  w_sum : sum els w = 1
  w_inv : ∀ s, w (φ s) = w s
  π : S → C

namespace FinSys
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]
variable {S C : Type} [DecidableEq C] (B : FinSys K S C)

/-- `μ(f)` -/
def mean (f : S → K) : K := sum B.els (fun s => B.w s * f s)
/-- `‖f‖²` in `L²(μ)` -/
def nsq (f : S → K) : K := B.mean (fun s => f s * f s)
/-- `P_Σ`: `μ`-conditional expectation; on cells of weight 0 the value is 0 (`0⁻¹ = 0`) -/
def condE (f : S → K) : S → K := fun s =>
  sum B.els (fun t => if B.π t = B.π s then B.w t * f t else 0) *
    (sum B.els (fun t => if B.π t = B.π s then B.w t else 0))⁻¹
/-- `K_Σ = P_Σ U_φ P_Σ` -/
def chan (f : S → K) : S → K := B.condE (fun s => B.condE f (B.φ s))
/-- `K_Σ^n` -/
def iter : Nat → (S → K) → S → K
  | 0, f => f
  | n+1, f => B.chan (iter n f)
/-- `f` is a function of the content of `Σ` -/
def FunOf {D : Type} (ρ : S → D) (f : S → K) : Prop := ∀ s t, ρ s = ρ t → f s = f t

theorem condE_ip (f m : S → K) (hm : FunOf B.π m) :
    B.mean (fun s => B.condE f s * m s) = B.mean (fun s => f s * m s) := by
  have e1 : ∀ s, B.w s * (B.condE f s * m s) = sum B.els (fun t =>
      (if B.π t = B.π s then B.w s else 0) *
        (B.w t * f t * m t * (sum B.els (fun u => if B.π u = B.π t then B.w u else 0))⁻¹)) := by
    intro s
    have : ∀ t, (if B.π t = B.π s then B.w s else 0) *
        (B.w t * f t * m t * (sum B.els (fun u => if B.π u = B.π t then B.w u else 0))⁻¹)
        = (if B.π t = B.π s then B.w t * f t else 0) *
          ((sum B.els (fun u => if B.π u = B.π s then B.w u else 0))⁻¹ * m s * B.w s) := by
      intro t
      by_cases h : B.π t = B.π s
      · simp only [h, hm _ _ h]; grind
      · simp only [if_neg h]; grind
    rw [sum_congr this, sum_mul, condE]; grind
  unfold mean
  rw [sum_congr e1, sum_comm]
  apply sum_congr; intro t
  have hc : ∀ s, (if B.π t = B.π s then B.w s else 0) = (if B.π s = B.π t then B.w s else 0) := by
    intro s; by_cases h : B.π t = B.π s
    · rw [if_pos h, if_pos h.symm]
    · rw [if_neg h, if_neg (fun h' => h h'.symm)]
  rw [sum_mul, sum_congr hc]
  have hle := term_le_sum (F := fun u => if B.π u = B.π t then B.w u else 0)
    (fun u => by
      show 0 ≤ if B.π u = B.π t then B.w u else 0
      have := B.w_nonneg u
      by_cases h : B.π u = B.π t
      · rw [if_pos h]; exact this
      · rw [if_neg h]; grind) (B.mem t)
  simp only [if_true] at hle
  have h0 := B.w_nonneg t
  generalize sum B.els (fun u => if B.π u = B.π t then B.w u else 0) = W at *
  by_cases hW : W = 0
  · have : B.w t = 0 := by grind
    rw [this]; grind
  · have := Field.mul_inv_cancel hW
    grind

/-- the finite system satisfies every clause of the abstract setting -/
def sys : Sys K (S → K) where
  lc x a y := fun s => x s + a * y s
  ip x y := B.mean (fun s => x s * y s)
  ip_symm x y := by unfold mean; apply sum_congr; intro s; grind
  ip_lc x a y z := by
    unfold mean; rw [← sum_lin]; apply sum_congr; intro s; grind
  ip_nonneg x := by
    apply sum_nonneg; intro s
    have := OrderedRing.mul_nonneg (B.w_nonneg s) (OrderedRing.sq_nonneg (a := x s))
    grind
  one := fun _ => 1
  ip_one := by
    refine Eq.trans (sum_congr ?_) B.w_sum; intro s
    show B.w s * (1 * 1) = B.w s; grind
  U f := fun s => f (B.φ s)
  U_lc _ _ _ := rfl
  U_ip x y := by
    unfold mean
    rw [← sum_bij B.nodup B.mem B.φ B.ψ B.left B.right (fun s => B.w s * (x s * y s))]
    apply sum_congr; intro s; rw [B.w_inv]
  U_one := rfl
  M := FunOf B.π
  M_one _ _ _ := rfl
  M_lc x a y hx hy := by intro s t h; show x s + a * y s = x t + a * y t; rw [hx s t h, hy s t h]
  P := B.condE
  P_lc x a y := by
    funext s
    have : ∀ t, (if B.π t = B.π s then B.w t * (x t + a * y t) else 0)
        = (if B.π t = B.π s then B.w t * x t else 0) + a * (if B.π t = B.π s then B.w t * y t else 0) := by
      intro t; by_cases h : B.π t = B.π s
      · simp only [if_pos h]; grind
      · simp only [if_neg h]; grind
    simp only [condE]; rw [sum_congr this, sum_lin]; grind
  P_M x := by intro s t h; simp only [condE, h]
  P_ip := B.condE_ip

theorem it_iter (n : Nat) (f : S → K) : B.sys.it n f = B.iter n f := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [Sys.it, iter, ih]; rfl

theorem mean_one_mul (f : S → K) : B.mean (fun s => 1 * f s) = B.mean f := by
  unfold mean; apply sum_congr; intro s; grind

/-- (EM) at `N` updates: `‖K^N g‖² ≤ c²‖g‖²` for every centred function `g` of `Σ` -/
def EM (c : K) (N : Nat) : Prop :=
  ∀ g, FunOf B.π g → B.mean g = 0 → B.nsq (B.iter N g) ≤ c^2 * B.nsq g

theorem em_iff (c : K) (N : Nat) : B.EM c N ↔ B.sys.EM c N := by
  unfold EM Sys.EM
  constructor
  · intro h g hg h0; rw [B.it_iter]; exact h g hg ((B.mean_one_mul g).symm.trans h0)
  · intro h g hg h0
    have := h g hg ((B.mean_one_mul g).trans h0); rw [B.it_iter] at this; exact this

/-- CORRECTED THEOREM, finite case, in plain sums. `a = ‖f‖`, `b = ‖g‖`, `c = 1/e`, `τ_mix = NΔt`. -/
theorem corrected_theorem {c : K} (hc : 0 ≤ c) {N : Nat} (hEM : B.EM c N)
    {f g : S → K} (hf : FunOf B.π f) (n : Nat)
    {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) (ha2 : a^2 = B.nsq f) (hb2 : b^2 = B.nsq g) :
    -(c^(n/N) * a * b) ≤ B.mean (fun s => g s * B.iter n f s) - B.mean g * B.mean f ∧
      B.mean (fun s => g s * B.iter n f s) - B.mean g * B.mean f ≤ c^(n/N) * a * b := by
  have h := B.sys.selection hc ((B.em_iff c N).1 hEM) hf g n ha hb ha2 hb2
  rw [B.it_iter] at h
  rw [← B.mean_one_mul f, ← B.mean_one_mul g]
  exact h

/-- `n₀` updates suffice for the correlations of `V` (content `ρ`) to stay at or below `c‖f‖‖g‖` -/
def Settled {D : Type} (ρ : S → D) (c : K) (n₀ : Nat) : Prop :=
  ∀ n, n₀ ≤ n → ∀ f, FunOf ρ f → ∀ g, FunOf B.π g →
    (B.mean (fun s => g s * B.iter n f s) - B.mean g * B.mean f)^2 ≤ c^2 * (B.nsq f * B.nsq g)

/-- `τ_B(V) ≤ τ_mix(Σ)` for `V ⊆ Σ` (the content of `Σ` fixes that of `V`) -/
theorem corrected_tauB {D : Type} (ρ : S → D) (hV : ∀ s t, B.π s = B.π t → ρ s = ρ t)
    {c : K} {N : Nat} (hN : Sys.Least (B.EM c) N) {Δt : K} (hΔ : 0 ≤ Δt) :
    ∃ nB, Sys.Least (B.Settled ρ c) nB ∧ (nB : K) * Δt ≤ (N : K) * Δt := by
  have hN' : Sys.Least (B.sys.EM c) N :=
    ⟨(B.em_iff c N).1 hN.1, fun m hm => hN.2 m ((B.em_iff c m).2 hm)⟩
  have hS : ∀ n₀, B.sys.Settled (FunOf ρ) c n₀ ↔ B.Settled ρ c n₀ := by
    intro n₀
    have key : ∀ g n f, B.sys.corr g n f = B.mean (fun s => g s * B.iter n f s) - B.mean g * B.mean f := by
      intro g n f
      rw [← B.mean_one_mul f, ← B.mean_one_mul g, ← B.it_iter]; rfl
    unfold Settled Sys.Settled
    simp only [key]; exact Iff.rfl
  obtain ⟨nB, hB, hle⟩ := B.sys.tauB_le_tauMix (V := FunOf ρ)
    (fun f hf s t h => hf s t (hV s t h)) hN' hΔ
  exact ⟨nB, ⟨(hS nB).1 hB.1, fun m hm => hB.2 m ((hS m).2 hm)⟩, hle⟩

/-- event bound, finite case: `f`, `g` indicators of events `E` (of `V`) and `A` (of `Σ`), `μ(A) > 0`,
`s = sqrt(μ(E)/μ(A))`; `μ(1_A K^n 1_E)/μ(A)` is `Pr(X_n ∈ E | X_0 ∈ A)` for the chain generated by `K_Σ` -/
theorem corrected_events {c : K} (hc : 0 ≤ c) {N : Nat} (hEM : B.EM c N)
    {f g : S → K} (hf : FunOf B.π f) (hf1 : ∀ s, f s = 0 ∨ f s = 1) (hg1 : ∀ s, g s = 0 ∨ g s = 1)
    (hA : 0 < B.mean g) {r : K} (hr : 0 ≤ r) (hr2 : r^2 = B.mean f / B.mean g) (n : Nat) :
    -(c^(n/N) * r) ≤ B.mean (fun s => g s * B.iter n f s) / B.mean g - B.mean f ∧
      B.mean (fun s => g s * B.iter n f s) / B.mean g - B.mean f ≤ c^(n/N) * r := by
  have ind : ∀ h : S → K, (∀ s, h s = 0 ∨ h s = 1) → B.sys.ip h h = B.sys.ip B.sys.one h := by
    intro h hh; show B.mean _ = B.mean _
    unfold mean; apply sum_congr; intro s
    show B.w s * (h s * h s) = B.w s * (1 * h s)
    rcases hh s with e | e <;> rw [e] <;> grind
  rw [← B.mean_one_mul f, ← B.mean_one_mul g] at *
  have h := B.sys.event_bound hc ((B.em_iff c N).1 hEM) hf (ind f hf1) (ind g hg1) hA hr hr2 n
  rw [B.it_iter] at h
  exact h
end FinSys

/-! ## 5. The instance: five cells on a ring, two values, `x_{t+1}(i) = x_t(i+1) + x_t(i-1) - x_{t-1}(i)` mod 2 -/
section Prod
variable {S T : Type}
def prodL (l : List S) (m : List T) : List (S × T) := l.flatMap (fun s => m.map (fun t => (s, t)))
theorem mem_prodL {l : List S} {m : List T} (hl : ∀ s, s ∈ l) (hm : ∀ t, t ∈ m) (p : S × T) :
    p ∈ prodL l m :=
  List.mem_flatMap.2 ⟨p.1, hl _, List.mem_map.2 ⟨p.2, hm _, rfl⟩⟩
theorem nodup_prodL {l : List S} {m : List T} (hl : l.Nodup) (hm : m.Nodup) : (prodL l m).Nodup := by
  unfold prodL List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro s _
    rw [List.pairwise_map]
    exact List.Pairwise.imp (fun h h' => h (Prod.mk.inj h').2) hm
  · refine List.Pairwise.imp ?_ hl
    intro a b hab x hx y hy hxy
    obtain ⟨_, _, rfl⟩ := List.mem_map.1 hx
    obtain ⟨_, _, rfl⟩ := List.mem_map.1 hy
    exact hab (Prod.mk.inj hxy).1
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]
theorem sum_append (l l' : List S) (F : S → K) : sum (l ++ l') F = sum l F + sum l' F := by
  induction l with
  | nil => simp only [List.nil_append, sum]; grind
  | cons s l ih => simp only [List.cons_append, sum, ih]; grind
theorem sum_map (l : List S) (h : S → T) (F : T → K) : sum (l.map h) F = sum l (fun s => F (h s)) := by
  induction l with
  | nil => rfl
  | cons s l ih => simp only [List.map_cons, sum, ih]
theorem sum_prodL (l : List S) (m : List T) (F : S × T → K) :
    sum (prodL l m) F = sum l (fun s => sum m (fun t => F (s, t))) := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    simp only [prodL, List.flatMap_cons, sum_append, sum_map, sum] at *
    rw [ih]
end Prod

namespace Ring5
def bb : List Bool := [false, true]
theorem bb_mem (b : Bool) : b ∈ bb := by cases b <;> simp [bb]
theorem bb_nodup : bb.Nodup := by decide

/-- content of `Σ`: present values of cells 0, 1, 4 and the previous value of cell 0, in the order (x0, y0, x1, x4) -/
abbrev Cont := Bool × Bool × Bool × Bool
/-- the other six values, in the order (x2, y1, x3, y4, y2, y3); `x` present, `y` previous -/
abbrev Rest := Bool × Bool × Bool × Bool × Bool × Bool
abbrev St := Cont × Rest

/-- present value of cell `i` -/
def cur : St → Fin 5 → Bool
  | ((x0, _, x1, x4), (x2, _, x3, _, _, _)), i =>
    match i with | 0 => x0 | 1 => x1 | 2 => x2 | 3 => x3 | 4 => x4
/-- previous value of cell `i` -/
def prev : St → Fin 5 → Bool
  | ((_, y0, _, _), (_, y1, _, y4, y2, y3)), i =>
    match i with | 0 => y0 | 1 => y1 | 2 => y2 | 3 => y3 | 4 => y4

def φ : St → St
  | ((x0, y0, x1, x4), (x2, y1, x3, y4, y2, y3)) =>
    ((((x1 ^^ x4) ^^ y0), x0, ((x2 ^^ x0) ^^ y1), ((x0 ^^ x3) ^^ y4)),
     (((x3 ^^ x1) ^^ y2), x1, ((x4 ^^ x2) ^^ y3), x4, x2, x3))
def ψ : St → St
  | ((x0, y0, x1, x4), (x2, y1, x3, y4, y2, y3)) =>
    ((y0, (x0 ^^ (y1 ^^ y4)), y1, y4),
     (y2, (x1 ^^ (y2 ^^ y0)), y3, (x4 ^^ (y0 ^^ y3)), (x2 ^^ (y3 ^^ y1)), (x3 ^^ (y4 ^^ y2))))

/-- `φ` is the second-order nearest-neighbour rule on the ring `ℤ/5` (addition mod 2 is `^^`; `i+4 = i-1`) -/
theorem rule (s : St) (i : Fin 5) :
    cur (φ s) i = ((cur s (i+1) ^^ cur s (i+4)) ^^ prev s i) ∧ prev (φ s) i = cur s i := by
  obtain ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩ := s
  match i with
  | 0 => exact ⟨rfl, rfl⟩
  | 1 => exact ⟨rfl, rfl⟩
  | 2 => exact ⟨rfl, rfl⟩
  | 3 => exact ⟨rfl, rfl⟩
  | 4 => exact ⟨rfl, rfl⟩

theorem xcan1 (p y : Bool) : ((p ^^ y) ^^ p) = y := by cases p <;> cases y <;> rfl
theorem xcan2 (p y : Bool) : (p ^^ (y ^^ p)) = y := by cases p <;> cases y <;> rfl
theorem ψφ (s : St) : ψ (φ s) = s := by
  obtain ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩ := s
  simp only [φ, ψ, xcan1]
theorem φψ (s : St) : φ (ψ s) = s := by
  obtain ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩ := s
  simp only [φ, ψ, xcan2]

def lC : List Cont := prodL bb (prodL bb (prodL bb bb))
def lR : List Rest := prodL bb (prodL bb (prodL bb (prodL bb (prodL bb bb))))

variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]

/-- the uniform law on the 1024 states; `Σ` = the four values `Cont` -/
def ring : FinSys K St Cont where
  els := prodL lC lR
  nodup := nodup_prodL
    (nodup_prodL bb_nodup (nodup_prodL bb_nodup (nodup_prodL bb_nodup bb_nodup)))
    (nodup_prodL bb_nodup (nodup_prodL bb_nodup (nodup_prodL bb_nodup (nodup_prodL bb_nodup
      (nodup_prodL bb_nodup bb_nodup)))))
  mem := mem_prodL
    (mem_prodL bb_mem (mem_prodL bb_mem (mem_prodL bb_mem bb_mem)))
    (mem_prodL bb_mem (mem_prodL bb_mem (mem_prodL bb_mem (mem_prodL bb_mem (mem_prodL bb_mem bb_mem)))))
  φ := φ
  ψ := ψ
  left := ψφ
  right := φψ
  w := fun _ => (1024 : K)⁻¹
  w_nonneg := fun _ => by
    have h : (0:K) < 1024 := by have := OrderedRing.zero_le_one (R := K); grind
    have := Field.IsOrdered.inv_pos_iff.2 h
    grind
  w_sum := by simp only [lC, lR, sum_prodL, bb, sum]; grind
  w_inv := fun _ => rfl
  π := Prod.fst

/-- average over the values outside `Σ` -/
theorem condE_ring (f : St → K) (c : Cont) (d : Rest) :
    (ring (K := K)).condE f (c, d) = sum lR (fun d' => f (c, d')) * (64 : K)⁻¹ := by
  have hd : ∀ G : St → K, sum (prodL lC lR) (fun t => if t.1 = c then G t else 0)
      = sum lR (fun d' => G (c, d')) := by
    intro G
    rw [sum_prodL]
    have : ∀ s, sum lR (fun t => if s = c then G (s, t) else 0)
        = if s = c then sum lR (fun d' => G (s, d')) else 0 := by
      intro s; by_cases h : s = c
      · simp only [if_pos h]
      · simp only [if_neg h, sum_zero]
    show sum lC (fun s => sum lR (fun t => if s = c then G (s, t) else 0)) = _
    rw [sum_congr this]
    exact sum_delta (nodup_prodL bb_nodup (nodup_prodL bb_nodup (nodup_prodL bb_nodup bb_nodup)))
      (mem_prodL bb_mem (mem_prodL bb_mem (mem_prodL bb_mem bb_mem)) c) (fun s => sum lR (fun d' => G (s, d')))
  show sum (prodL lC lR) (fun t => if t.1 = c then (1024:K)⁻¹ * f t else 0) *
    (sum (prodL lC lR) (fun t => if t.1 = c then (1024:K)⁻¹ else 0))⁻¹ = _
  rw [hd, hd]
  have e : sum lR (fun _ : Rest => (1024:K)⁻¹) = (16:K)⁻¹ := by
    simp only [lR, sum_prodL, bb, sum]; grind
  rw [e]
  have e2 : sum lR (fun d' => (1024:K)⁻¹ * f (c, d')) = sum lR (fun d' => f (c, d')) * (1024:K)⁻¹ := by
    rw [← sum_mul]; apply sum_congr; intro; grind
  rw [e2]; grind

/-- the channel on functions of `Σ`: the two outer present values are replaced by fresh fair bits -/
def T (F : Cont → K) : Cont → K
  | (x0, y0, x1, x4) => (F (((x1 ^^ x4) ^^ y0), x0, false, false) + F (((x1 ^^ x4) ^^ y0), x0, false, true)
      + F (((x1 ^^ x4) ^^ y0), x0, true, false) + F (((x1 ^^ x4) ^^ y0), x0, true, true)) * (4:K)⁻¹

theorem chan_ring (F : Cont → K) : (ring (K := K)).chan (fun s => F s.1) = fun s => T F s.1 := by
  have h1 : (ring (K := K)).condE (fun s => F s.1) = fun s => F s.1 := by
    funext ⟨c, d⟩
    rw [condE_ring]
    simp only [lR, sum_prodL, bb, sum]; grind
  funext ⟨⟨x0, y0, x1, x4⟩, d⟩
  unfold FinSys.chan
  rw [h1, condE_ring]
  show sum lR (fun d' => F (φ ((x0, y0, x1, x4), d')).1) * (64:K)⁻¹ = _
  simp only [lR, sum_prodL, bb, sum, φ, T]
  cases x0 <;> simp <;> grind

/-- after three steps nothing is left but the mean -/
theorem T3 (F : Cont → K) (c : Cont) : T (T (T F)) c = sum lC F * (16:K)⁻¹ := by
  obtain ⟨x0, y0, x1, x4⟩ := c
  simp only [T, lC, sum_prodL, bb, sum]
  generalize ((x1 ^^ x4) ^^ y0) = p
  cases p <;> cases x0 <;> simp <;> grind
end Ring5

namespace Ring5
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]
open FinSys (FunOf)

def flip0 : St → St
  | ((x0, y0, x1, x4), d) => ((!x0, y0, x1, x4), d)
/-- `Σ = Σ_loc(V)` for `V = {present value of cell 0}` and one update (`τ_S = Δt`): changing the bit of `V` changes,
one update later, exactly the present values of cells 1, 4 and the previous value of cell 0. -/
theorem reached (s : St) (i : Fin 5) :
    cur (φ (flip0 s)) i = (cur (φ s) i ^^ decide (i = 1 ∨ i = 4)) ∧
    prev (φ (flip0 s)) i = (prev (φ s) i ^^ decide (i = 0)) := by
  obtain ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩ := s
  match i with
  | 0 => simp [cur, prev, φ, flip0]
  | 1 => simp [cur, prev, φ, flip0]
  | 2 => simp [cur, prev, φ, flip0]
  | 3 => simp [cur, prev, φ, flip0]
  | 4 => simp [cur, prev, φ, flip0]

def flipP : St → St
  | ((x0, y0, x1, x4), d) => ((x0, !y0, x1, x4), d)
/-- the same for `V` = the full pair of cell 0: changing its previous value changes only its own present value -/
theorem reached_pair (s : St) (i : Fin 5) :
    cur (φ (flipP s)) i = (cur (φ s) i ^^ decide (i = 0)) ∧ prev (φ (flipP s)) i = prev (φ s) i := by
  obtain ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩ := s
  match i with
  | 0 => simp [cur, prev, φ, flipP]
  | 1 => simp [cur, prev, φ, flipP]
  | 2 => simp [cur, prev, φ, flipP]
  | 3 => simp [cur, prev, φ, flipP]
  | 4 => simp [cur, prev, φ, flipP]
/-- backward reading: the content of cell 0 after one update is this function of the previous value of cell 0 and the
present values of cells 1, 4 and 0, and of nothing else; each of the first three inputs always matters. -/
theorem reached_back (s : St) :
    cur (φ s) 0 = ((cur s 1 ^^ cur s 4) ^^ prev s 0) ∧ prev (φ s) 0 = cur s 0 ∧
    (∀ a b y : Bool, ((!a ^^ b) ^^ y) = !((a ^^ b) ^^ y) ∧ ((a ^^ !b) ^^ y) = !((a ^^ b) ^^ y) ∧
      ((a ^^ b) ^^ !y) = !((a ^^ b) ^^ y)) :=
  ⟨(rule s 0).1, (rule s 0).2, by decide⟩
/-- `Σ` is exactly those four values -/
theorem content (s : St) : (ring (K := K)).π s = (cur s 0, prev s 0, cur s 1, cur s 4) := rfl

theorem as_fun {g : St → K} (hg : FunOf (ring (K := K)).π g) :
    ∃ F : Cont → K, g = fun s => F s.1 :=
  ⟨fun c => g (c, (false, false, false, false, false, false)), funext fun s => hg s _ rfl⟩

theorem mean_ring (F : Cont → K) : (ring (K := K)).mean (fun s => F s.1) = sum lC F * (16:K)⁻¹ := by
  show sum (prodL lC lR) (fun s => (1024:K)⁻¹ * F s.1) = _
  rw [sum_prodL, ← sum_mul]
  apply sum_congr; intro c
  simp only [lR, sum_prodL, bb, sum]; grind

/-- the channel is nilpotent on centred functions of `Σ`: spectral radius 0, spectral mixing time 0 -/
theorem nilpotent {g : St → K} (hg : FunOf (ring (K := K)).π g) (h0 : (ring (K := K)).mean g = 0) (s : St) :
    (ring (K := K)).iter 3 g s = 0 := by
  obtain ⟨F, rfl⟩ := as_fun hg
  rw [mean_ring] at h0
  simp only [FinSys.iter, chan_ring, T3, h0]

theorem T_smul (F : Cont → K) (a : K) : T (fun c => a * F c) = fun c => a * T F c := by
  funext ⟨x0, y0, x1, x4⟩; simp only [T]; grind

/-- every eigenvalue on centred functions of `Σ` is 0 -/
theorem eigen_zero {g : St → K} (hg : FunOf (ring (K := K)).π g) (h0 : (ring (K := K)).mean g = 0)
    (l : K) (he : ∀ s, (ring (K := K)).chan g s = l * g s) (hn : ∃ s, g s ≠ 0) : l = 0 := by
  obtain ⟨F, rfl⟩ := as_fun hg
  rw [mean_ring] at h0
  have e : T F = fun c => l * F c := by
    funext c
    have := he (c, (false, false, false, false, false, false))
    rwa [chan_ring] at this
  obtain ⟨s, hs⟩ := hn
  have h3 := T3 F s.1
  rw [e, T_smul, e, T_smul, T_smul, e, h0] at h3
  have h3 : l * (l * (l * F s.1)) = 0 := h3.trans (by grind)
  apply Classical.byContradiction; intro hl
  have h4 := Field.mul_inv_cancel hl
  have : F s.1 = l⁻¹ * l⁻¹ * l⁻¹ * (l * (l * (l * F s.1))) := by grind
  apply hs; show F s.1 = 0
  rw [this, h3]; grind

def χ (b : Bool) : K := if b then -1 else 1
theorem χ_sq (b : Bool) : (χ b : K) * χ b = 1 := by cases b <;> simp [χ] <;> grind

/-- function of `V`: the sign of the present value of cell 0 -/
def fV (s : St) : K := χ (cur s 0)
/-- function of the hidden sector: sign of (present value 1 + present value 4 + previous value 0) -/
def gB (s : St) : K := χ ((cur s 1 ^^ cur s 4) ^^ prev s 0)
/-- function of cell 0, previous value -/
def fP (s : St) : K := χ (prev s 0)
/-- content of the hidden sector `S ∖ V`: all nine other values -/
def hid (s : St) : (Fin 4 → Bool) × (Fin 5 → Bool) := ((fun i => cur s i.succ), prev s)

theorem gB_eq (s : St) : gB (K := K) s = fV (φ s) := rfl
theorem step1 (s : St) : (ring (K := K)).iter 1 fV s = gB s := by
  have : (fV : St → K) = fun s => (fun c : Cont => χ c.1) s.1 := by
    funext ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩; rfl
  obtain ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩ := s
  rw [this]
  refine (congrFun (chan_ring (fun c : Cont => (χ c.1 : K))) _).trans ?_
  simp only [T, gB, cur, prev]; grind

theorem unit_nsq (f : St → K) (h : ∀ s, f s * f s = 1) : (ring (K := K)).mean (fun s => f s * f s) = 1 := by
  refine Eq.trans ?_ (ring (K := K)).w_sum
  unfold FinSys.mean; apply sum_congr; intro s
  show (ring (K := K)).w s * (f s * f s) = (ring (K := K)).w s
  rw [h]; grind

theorem mean_fV : (ring (K := K)).mean fV = 0 := by
  have : (fV : St → K) = fun s => (fun c : Cont => χ c.1) s.1 := by
    funext ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩; rfl
  rw [this]; refine (mean_ring (fun c : Cont => (χ c.1 : K))).trans ?_
  simp only [lC, sum_prodL, bb, sum, χ]; simp; grind
theorem mean_gB : (ring (K := K)).mean gB = 0 := by
  have : (gB : St → K) = fun s => (fun c : Cont => χ ((c.2.2.1 ^^ c.2.2.2) ^^ c.2.1)) s.1 := by
    funext ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩; rfl
  rw [this]; refine (mean_ring (fun c : Cont => (χ ((c.2.2.1 ^^ c.2.2.2) ^^ c.2.1) : K))).trans ?_
  simp only [lC, sum_prodL, bb, sum, χ]; simp; grind
theorem mean_fP : (ring (K := K)).mean fP = 0 := by
  have : (fP : St → K) = fun s => (fun c : Cont => χ c.2.1) s.1 := by
    funext ⟨⟨x0, y0, x1, x4⟩, ⟨x2, y1, x3, y4, y2, y3⟩⟩; rfl
  rw [this]; refine (mean_ring (fun c : Cont => (χ c.2.1 : K))).trans ?_
  simp only [lC, sum_prodL, bb, sum, χ]; simp; grind

/-- PART A. The PRINTED theorem fails. In this system every non-trivial eigenvalue of `K_Σ` on functions of
`Σ = Σ_loc(V)` is 0 and `K_Σ³ = 0` on centred functions, so the mixing time set by the spectral gap is 0; yet a
centred unit function of `V` and a centred unit function of the hidden sector inside `Σ` have correlation exactly 1
after one update, so for every threshold `c < 1` the memory time of `V` is at least two updates. -/
theorem printed_theorem_fails :
    (∀ g, FunOf (ring (K := K)).π g → (ring (K := K)).mean g = 0 → ∀ s, (ring (K := K)).iter 3 g s = 0) ∧
    (∀ g, FunOf (ring (K := K)).π g → (ring (K := K)).mean g = 0 → ∀ l : K,
      (∀ s, (ring (K := K)).chan g s = l * g s) → (∃ s, g s ≠ 0) → l = 0) ∧
    FunOf (fun s => cur s 0) (fV : St → K) ∧ FunOf hid (gB : St → K) ∧ FunOf (ring (K := K)).π (gB : St → K) ∧
    (ring (K := K)).mean fV = 0 ∧ (ring (K := K)).mean gB = 0 ∧
    (ring (K := K)).nsq fV = 1 ∧ (ring (K := K)).nsq gB = 1 ∧
    (ring (K := K)).mean (fun s => gB s * (ring (K := K)).iter 1 fV s) = 1 ∧
    (∀ c : K, 0 ≤ c → c < 1 → ∀ nB, (ring (K := K)).Settled (fun s => cur s 0) c nB → 2 ≤ nB) := by
  have hV : FunOf (fun s => cur s 0) (fV : St → K) := fun s t h => by
    show χ (cur s 0) = χ (cur t 0); rw [show cur s 0 = cur t 0 from h]
  have hS : FunOf (ring (K := K)).π (gB : St → K) := by
    intro ⟨c, d⟩ ⟨c', d'⟩ h
    have h' : c = c' := h
    subst h'; rfl
  have hc : (ring (K := K)).mean (fun s => gB s * (ring (K := K)).iter 1 fV s) = 1 := by
    rw [show (fun s => gB s * (ring (K := K)).iter 1 fV s) = fun s => (gB s : K) * gB s from
      funext fun s => by rw [step1]]
    exact unit_nsq gB (fun s => χ_sq _)
  have n1 := unit_nsq (K := K) fV (fun s => χ_sq _)
  have n2 := unit_nsq (K := K) gB (fun s => χ_sq _)
  refine ⟨fun g hg h0 => nilpotent hg h0, fun g hg h0 l => eigen_zero hg h0 l, hV, ?_, hS,
    mean_fV, mean_gB, n1, n2, hc, ?_⟩
  · intro s t h
    have h0 := Prod.mk.inj (show hid s = hid t from h)
    have h1 : prev s 0 = prev t 0 := congrFun h0.2 0
    have h2 := h0.1
    have h3 : cur s 1 = cur t 1 := congrFun h2 0
    have h4 : cur s 4 = cur t 4 := congrFun h2 3
    show χ _ = χ _; rw [h1, h3, h4]
  · intro c hc0 hc1 nB hB
    apply Classical.byContradiction; intro hn
    have h := hB 1 (by omega) fV hV gB hS
    unfold FinSys.nsq at h
    rw [hc, mean_fV, n1, n2] at h
    have h3 := OrderedRing.mul_nonneg hc0 (show 0 ≤ 1 - c by grind)
    grind

/-- functions of the full pair of cell 0 stay functions of `Σ` for two updates -/
theorem stays_fP : ∀ k, k ≤ 2 → (ring (K := K)).sys.M ((ring (K := K)).sys.ex k fP) := by
  intro k hk ⟨d, e⟩ ⟨d', e'⟩ h
  have h' : d = d' := h
  subst h'
  match k, hk with
  | 0, _ => rfl
  | 1, _ => rfl
  | 2, _ => rfl

/-- PART B, non-emptiness. The same system satisfies (EM) for every `0 ≤ c < 1` with least time exactly 3 updates:
`τ_mix = 3Δt` in the corrected definition. -/
theorem em_instance {c : K} (hc : 0 ≤ c) (hc1 : c < 1) : Sys.Least ((ring (K := K)).EM c) 3 := by
  constructor
  · intro g hg h0
    have : (ring (K := K)).nsq ((ring (K := K)).iter 3 g) = 0 := by
      refine Eq.trans ?_ (sum_zero (ring (K := K)).els)
      unfold FinSys.nsq FinSys.mean; apply sum_congr; intro s
      show (ring (K := K)).w s * ((ring (K := K)).iter 3 g s * (ring (K := K)).iter 3 g s) = 0
      rw [nilpotent hg h0]; grind
    rw [this]
    exact OrderedRing.mul_nonneg OrderedRing.sq_nonneg ((ring (K := K)).sys.ip_nonneg g)
  · intro m hm
    have hv : ((ring (K := K)).sys.ip (ring (K := K)).sys.one fP)^2 < (ring (K := K)).sys.ip fP fP := by
      show ((ring (K := K)).mean (fun s => 1 * fP s))^2 < (ring (K := K)).mean (fun s => fP s * fP s)
      rw [FinSys.mean_one_mul, mean_fP, unit_nsq fP (fun s => χ_sq _)]
      have := OrderedRing.zero_lt_one (R := K); grind
    exact ((ring (K := K)).sys.tauMix_gt stays_fP hv hc hc1 (((ring (K := K)).em_iff c m).1 hm)).1

/-- `V` = the full pair of cell 0: `τ_B(V) = 3Δt` exactly, against a spectral mixing time 0; and the corrected bound
`τ_B ≤ τ_mix` is attained. -/
theorem tauB_pair {c : K} (hc : 0 ≤ c) (hc1 : c < 1) :
    Sys.Least ((ring (K := K)).Settled (fun s => (cur s 0, prev s 0)) c) 3 := by
  have hV : ∀ s t, (ring (K := K)).π s = (ring (K := K)).π t → (cur s 0, prev s 0) = (cur t 0, prev t 0) := by
    intro s t h; rw [content, content] at h
    have h1 := Prod.mk.inj h
    rw [h1.1, (Prod.mk.inj h1.2).1]
  have low : ∀ m, (ring (K := K)).Settled (fun s => (cur s 0, prev s 0)) c m → 3 ≤ m := by
    intro m hm
    apply Classical.byContradiction; intro hn
    have hf : FunOf (fun s => (cur s 0, prev s 0)) (fP : St → K) := by
      intro s t h; show χ (prev s 0) = χ (prev t 0)
      rw [show prev s 0 = prev t 0 from (Prod.mk.inj h).2]
    have h := hm 2 (by omega) fP hf _ (stays_fP 2 (by omega))
    have hc2 : (ring (K := K)).mean (fun s => (ring (K := K)).sys.ex 2 fP s * (ring (K := K)).iter 2 fP s) = 1 := by
      rw [← FinSys.it_iter]
      show (ring (K := K)).sys.ip ((ring (K := K)).sys.ex 2 fP) ((ring (K := K)).sys.it 2 fP) = 1
      rw [Sys.ip_symm, Sys.it_eq_ex _ stays_fP 2 (by omega), Sys.ex_nsq]
      exact unit_nsq fP (fun s => χ_sq _)
    have n1 : (ring (K := K)).nsq fP = 1 := unit_nsq fP (fun s => χ_sq _)
    have n2 : (ring (K := K)).nsq ((ring (K := K)).sys.ex 2 fP) = 1 :=
      ((ring (K := K)).sys.ex_nsq 2 fP).trans n1
    rw [hc2, mean_fP, n1, n2] at h
    have h3 := OrderedRing.mul_nonneg hc (show 0 ≤ 1 - c by grind)
    grind
  refine ⟨?_, low⟩
  obtain ⟨nB, h1, h2⟩ := (ring (K := K)).corrected_tauB _ hV (em_instance hc hc1) (Δt := 1)
    OrderedRing.zero_le_one
  have h3 := low nB h1.1
  have : nB ≤ 3 := OrderedRing.le_of_natCast_le_natCast (R := K) nB 3 (by grind)
  obtain rfl : nB = 3 := by omega
  exact h1.1
end Ring5

/-! ## 6. Any distance `r`, on the infinite line: no pattern stays inside a window -/
/-- A linear pattern `a n` (coefficients of a character after `n` updates; hop `α` invertible, any commutative ring)
that stays inside `[-r, r]` for `4r+3` updates is zero. -/
theorem no_pattern_stays {R : Type} [CommRing R] (α β : R) (hu : β * α = 1) (r : Nat) (a : Nat → Int → R)
    (hrule : ∀ n i, a (n+2) i = α * (a (n+1) (i+1) + a (n+1) (i-1)) - a n i)
    (hin : ∀ n, n ≤ 4*r+3 → ∀ i : Int, (r < i ∨ i < -r) → a n i = 0) : ∀ i, a 0 i = 0 ∧ a 1 i = 0 := by
  have peel : ∀ k n : Nat, k ≤ n → n + k ≤ 4*r+3 → ∀ i : Int, (r:Int) - k < i → a n i = 0 := by
    intro k
    induction k with
    | zero => intro n _ h i hi; exact hin n (by omega) i (Or.inl (by omega))
    | succ k ih =>
      intro n h1 h2 i hi
      by_cases h : (r:Int) - k < i
      · exact ih n (by omega) (by omega) i h
      · obtain ⟨m, rfl⟩ : ∃ m, n = m+1 := ⟨n-1, by omega⟩
        have e := hrule m (i+1)
        rw [ih (m+2) (by omega) (by omega) (i+1) (by omega), ih m (by omega) (by omega) (i+1) (by omega),
          ih (m+1) (by omega) (by omega) (i+1+1) (by omega), show i+1-1 = i by omega] at e
        have : a (m+1) i = β * (α * (0 + a (m+1) i) - 0) := by grind
        rw [this, ← e]; grind
  have z : ∀ n, 2*r+1 ≤ n → n ≤ 2*r+2 → ∀ i, a n i = 0 := by
    intro n h1 h2 i
    by_cases h : i < -(r:Int)
    · exact hin n (by omega) i (Or.inr h)
    · exact peel (2*r+1) n h1 (by omega) i (by omega)
  have back : ∀ k, k ≤ 2*r+1 → ∀ i, a (2*r+1-k) i = 0 ∧ a (2*r+1-k+1) i = 0 := by
    intro k
    induction k with
    | zero => intro _ i; exact ⟨z _ (by omega) (by omega) i, z _ (by omega) (by omega) i⟩
    | succ k ih =>
      intro hk i
      have h0 := ih (by omega)
      obtain ⟨m, hm⟩ : ∃ m, 2*r+1-k = m+1 := ⟨2*r+1-k-1, by omega⟩
      rw [show 2*r+1-(k+1) = m by omega]
      rw [hm] at h0
      refine ⟨?_, (h0 i).1⟩
      have e := hrule m i
      rw [(h0 i).2, (h0 (i+1)).1, (h0 (i-1)).1] at e
      grind
  intro i
  have := back (2*r+1) (by omega) i
  rwa [show 2*r+1-(2*r+1) = 0 by omega] at this

/-! ### the infinite line in Fourier form
An observable is a finite combination of characters. A character of the configurations (present, previous) is a pair
of coefficient functions `(u, v)`: the phase of `Σ_i u i * present i + v i * previous i`. Under the uniform law
distinct characters are orthonormal (paper step, Plancherel); the update sends the character `(u,v)` to
`(α N u + v, -u)`, and `P_Σ` keeps exactly the characters living in `Σ`. For two values (`R = ℤ/2`) characters are
real and this is `L²(μ)` restricted to finite combinations. -/
namespace Line
section
variable {K : Type} [Field K] [LE K] [LT K] [Std.LawfulOrderLT K] [Std.IsLinearOrder K] [OrderedRing K]
variable {R : Type} [CommRing R]

theorem sum_congr_mem {S : Type} {l : List S} {F G : S → K} (h : ∀ s, s ∈ l → F s = G s) : sum l F = sum l G := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    simp only [sum]
    rw [h s List.mem_cons_self, ih (fun t ht => h t (List.mem_cons_of_mem _ ht))]
theorem sum_filter {S : Type} (l : List S) (p : S → Prop) [DecidablePred p] (F : S → K) :
    sum (l.filter (fun s => decide (p s))) F = sum l (fun s => if p s then F s else 0) := by
  induction l with
  | nil => rfl
  | cons s l ih =>
    by_cases h : p s
    · rw [List.filter_cons_of_pos (by simpa using h)]; simp only [sum, ih, if_pos h]
    · rw [List.filter_cons_of_neg (by simpa using h)]; simp only [sum, ih, if_neg h]; grind
theorem exists_cover {S : Type} (l : List S) : ∃ D : List S, D.Nodup ∧ ∀ s, s ∈ l → s ∈ D := by
  classical
  induction l with
  | nil => exact ⟨[], List.nodup_nil, fun s h => h⟩
  | cons s l ih =>
    obtain ⟨D, h1, h2⟩ := ih
    by_cases h : s ∈ D
    · exact ⟨D, h1, fun t ht => (List.mem_cons.1 ht).elim (fun e => e ▸ h) (h2 t)⟩
    · exact ⟨s :: D, List.nodup_cons.2 ⟨h, h1⟩, fun t ht => (List.mem_cons.1 ht).elim
        (fun e => e ▸ List.mem_cons_self) (fun h' => List.mem_cons_of_mem _ (h2 t h'))⟩

abbrev Form (R : Type) := (Int → R) × (Int → R)
def zf : Form R := (fun _ => 0, fun _ => 0)
/-- the update on characters -/
def Uf (α : R) (p : Form R) : Form R := (fun i => α * (p.1 (i+1) + p.1 (i-1)) + p.2 i, fun i => - p.1 i)
def Un (α : R) : Nat → Form R → Form R
  | 0, p => p
  | n+1, p => Uf α (Un α n p)
/-- the character lives in `Σ_r`: present values of the cells `|i| ≤ r`, previous values of the cells `|i| ≤ r-1`.
This is the set reached from the present value of cell 0 in at most `r` updates, forwards and backwards. -/
def Win (r : Nat) (p : Form R) : Prop :=
  ∀ i : Int, ((r < i ∨ i < -r) → p.1 i = 0) ∧ ((r ≤ i ∨ i ≤ -r) → p.2 i = 0)

theorem Uf_inj {α : R} {p q : Form R} (h : Uf α p = Uf α q) : p = q := by
  have h1 : ∀ i, p.1 i = q.1 i := fun i => by
    have : - p.1 i = - q.1 i := congrFun (Prod.mk.inj h).2 i
    grind
  have h2 : ∀ i, p.2 i = q.2 i := fun i => by
    have : α * (p.1 (i+1) + p.1 (i-1)) + p.2 i = α * (q.1 (i+1) + q.1 (i-1)) + q.2 i :=
      congrFun (Prod.mk.inj h).1 i
    rw [h1, h1] at this; grind
  exact Prod.ext (funext h1) (funext h2)
theorem Uf_zf (α : R) : Uf α zf = zf := by
  refine Prod.ext (funext fun i => ?_) (funext fun i => ?_)
  · show α * (0 + 0) + 0 = (0:R); grind
  · show - (0:R) = 0; grind
theorem Un_zf (α : R) (n : Nat) : Un α n zf = zf := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Un, ih, Uf_zf]

abbrev Obs (R K : Type) := List (Form R × K)
open Classical in
noncomputable def ipL (x y : Obs R K) : K := sum x (fun p => sum y (fun q => if p.1 = q.1 then p.2 * q.2 else 0))
open Classical in
noncomputable def coef (x : Obs R K) (χ : Form R) : K := sum x (fun q => if χ = q.1 then q.2 else 0)

open Classical in
theorem inner_eq (y : Obs R K) (χ : Form R) (a : K) :
    sum y (fun q => if χ = q.1 then a * q.2 else 0) = coef y χ * a := by
  unfold coef; rw [← sum_mul]; apply sum_congr; intro q
  by_cases h : χ = q.1
  · simp only [if_pos h]; grind
  · simp only [if_neg h]; grind
theorem ipL_eq (x y : Obs R K) : ipL x y = sum x (fun p => coef y p.1 * p.2) := by
  unfold ipL; apply sum_congr; intro p; exact inner_eq y p.1 p.2

open Classical in
theorem ipL_nonneg (x : Obs R K) : 0 ≤ ipL x x := by
  obtain ⟨D, hD, hc⟩ := exists_cover (x.map Prod.fst)
  have e : ipL x x = sum D (fun χ => coef x χ * coef x χ) := by
    rw [ipL_eq]
    have e1 : ∀ p, p ∈ x → coef x p.1 * p.2
        = sum D (fun χ => if χ = p.1 then (fun χ => coef x χ * p.2) χ else 0) := fun p hp =>
      (sum_delta hD (hc _ (List.mem_map.2 ⟨p, hp, rfl⟩)) (fun χ => coef x χ * p.2)).symm
    rw [sum_congr_mem e1, sum_comm]
    apply sum_congr; intro χ
    have : ∀ p : Form R × K, (if χ = p.1 then (fun χ => coef x χ * p.2) χ else 0)
        = (if χ = p.1 then p.2 else 0) * coef x χ := by
      intro p; by_cases h : χ = p.1
      · simp only [if_pos h]; grind
      · simp only [if_neg h]; grind
    rw [sum_congr this, sum_mul]; rfl
  rw [e]
  apply sum_nonneg; intro χ
  have := OrderedRing.sq_nonneg (a := coef x χ)
  grind

def scale (a : K) (p : Form R × K) : Form R × K := (p.1, a * p.2)
def push (α : R) (p : Form R × K) : Form R × K := (Uf α p.1, p.2)

open Classical in
/-- the abstract setting for the infinite line, `Σ = Σ_r` -/
noncomputable def line (α : R) (r : Nat) : Sys K (Obs R K) where
  lc x a y := x ++ y.map (scale a)
  ip := ipL
  ip_symm x y := by
    unfold ipL; rw [sum_comm]; apply sum_congr; intro q; apply sum_congr; intro p
    by_cases h : p.1 = q.1
    · simp only [if_pos h, if_pos h.symm]; grind
    · rw [if_neg h, if_neg (fun h' => h h'.symm)]
  ip_lc x a y z := by
    simp only [ipL_eq, sum_append, sum_map]
    have : ∀ p : Form R × K, coef z (scale a p).1 * (scale a p).2 = coef z p.1 * p.2 * a := by
      intro p; show coef z p.1 * (a * p.2) = _; grind
    rw [sum_congr this, sum_mul]; grind
  ip_nonneg := ipL_nonneg
  one := [(zf, 1)]
  ip_one := by simp only [ipL, sum, if_true]; grind
  U x := x.map (push α)
  U_lc x a y := by simp only [List.map_append, List.map_map]; rfl
  U_ip x y := by
    simp only [ipL, sum_map]
    apply sum_congr; intro p; apply sum_congr; intro q
    by_cases h : p.1 = q.1
    · simp only [push, h, if_true]
    · have h2 : ¬ (push α p).1 = (push α q).1 := fun h' => h (Uf_inj h')
      rw [if_neg h, if_neg h2]
  U_one := by show [(Uf α zf, (1:K))] = _; rw [Uf_zf]
  M x := ∀ p, p ∈ x → Win r p.1
  M_one p hp := by
    rw [List.mem_singleton] at hp; subst hp; exact fun _ => ⟨fun _ => rfl, fun _ => rfl⟩
  M_lc x a y hx hy p hp := by
    rcases List.mem_append.1 hp with h | h
    · exact hx p h
    · obtain ⟨q, hq, rfl⟩ := List.mem_map.1 h; exact hy q hq
  P x := x.filter (fun p => decide (Win r p.1))
  P_lc x a y := by rw [List.filter_append, List.filter_map]; rfl
  P_M x p hp := by simpa using (List.mem_filter.1 hp).2
  P_ip x m hm := by
    simp only [ipL_eq]
    rw [sum_filter x (fun p => Win r p.1)]
    apply sum_congr; intro p
    by_cases h : Win r p.1
    · rw [if_pos h]
    · rw [if_neg h]
      have : coef m p.1 = 0 := by
        refine Eq.trans ?_ (sum_zero m)
        unfold coef; apply sum_congr_mem; intro q hq
        rw [if_neg (fun h' : p.1 = q.1 => h (by rw [h']; exact hm q hq))]
      rw [this]; grind

theorem path (α : R) (r : Nat) {x : Obs R K} (hx : (line α r).M x) (n : Nat) :
    ∀ p, p ∈ (line α r).it n x → ∃ q, q ∈ x ∧ p.1 = Un α n q.1 ∧ ∀ k, k ≤ n → Win r (Un α k q.1) := by
  induction n with
  | zero =>
    intro p hp
    refine ⟨p, hp, rfl, fun k hk => ?_⟩
    obtain rfl : k = 0 := by omega
    exact hx p hp
  | succ n ih =>
    intro p hp
    have hw : Win r p.1 := (line α r).P_M _ p hp
    obtain ⟨p', hp', rfl⟩ := List.mem_map.1 (List.mem_filter.1 hp).1
    obtain ⟨q, hq, h1, h2⟩ := ih p' (List.mem_filter.1 hp').1
    have e : (push α p').1 = Un α (n+1) q.1 := by show Uf α p'.1 = _; rw [h1]; rfl
    refine ⟨q, hq, e, fun k hk => ?_⟩
    by_cases h : k = n+1
    · subst h; rw [← e]; exact hw
    · exact h2 k (by omega)

theorem stays_zero {α β : R} (hu : β * α = 1) {r : Nat} {q : Form R}
    (h : ∀ k, k ≤ 4*r+3 → Win r (Un α k q)) : q = zf := by
  have h1 := no_pattern_stays α β hu r (fun n => (Un α n q).1)
    (fun n i => by
      show α * ((Un α (n+1) q).1 (i+1) + (Un α (n+1) q).1 (i-1)) + -(Un α n q).1 i = _
      grind)
    (fun n hn i hi => (h n hn i).1 hi)
  refine Prod.ext (funext fun i => (h1 i).1) (funext fun i => ?_)
  have h2 : α * (q.1 (i+1) + q.1 (i-1)) + q.2 i = 0 := (h1 i).2
  have h3 : q.1 (i+1) = 0 := (h1 (i+1)).1
  have h4 : q.1 (i-1) = 0 := (h1 (i-1)).1
  show q.2 i = 0
  rw [h3, h4] at h2; grind

/-- nilpotency on the infinite line, every radius, every invertible hop -/
theorem line_nilpotent {α β : R} (hu : β * α = 1) (r : Nat) {g : Obs R K} (hg : (line α r).M g)
    (h0 : (line α r).ip (line α r).one g = 0) :
    (line α r).ip ((line α r).it (4*r+3) g) ((line α r).it (4*r+3) g) = 0 := by
  have hz : ∀ p, p ∈ (line α r).it (4*r+3) g → p.1 = zf := by
    intro p hp
    obtain ⟨q, _, h1, h2⟩ := path α r hg _ p hp
    rw [h1, stays_zero hu h2, Un_zf]
  have hm := (line α r).it_mean (4*r+3) g
  rw [h0] at hm
  generalize (line α r).it (4*r+3) g = y at *
  have hs : coef y zf = 0 := by
    have : ipL [(zf, (1:K))] y = 0 := hm
    rw [ipL_eq] at this; simp only [sum] at this; grind
  show ipL y y = 0
  rw [ipL_eq]
  refine Eq.trans (sum_congr_mem fun p hp => ?_) (sum_zero y)
  rw [hz p hp, hs]; grind

/-- the character of the present value of cell 0 -/
def d0 : Form R := (fun i => if i = 0 then 1 else 0, fun _ => 0)
theorem win_grow (α : R) (n : Nat) : Win n (Un α n (d0 : Form R)) := by
  induction n with
  | zero =>
    intro i
    refine ⟨fun hi => ?_, fun _ => rfl⟩
    have : i ≠ 0 := by omega
    show (if i = 0 then (1:R) else 0) = 0; rw [if_neg this]
  | succ n ih =>
    intro i
    constructor
    · intro hi
      show α * ((Un α n d0).1 (i+1) + (Un α n d0).1 (i-1)) + (Un α n d0).2 i = 0
      rw [(ih (i+1)).1 (by omega), (ih (i-1)).1 (by omega), (ih i).2 (by omega)]; grind
    · intro hi
      show -(Un α n d0).1 i = 0
      rw [(ih i).1 (by omega)]; grind

/-- If `2α² = 1` (for instance `α = 2`, `β = 4` in `ℤ/7`), the present value of cell 0 is, after two updates, a function
of the hidden sector alone even when `V` is the FULL PAIR of cell 0: neither coordinate of cell 0 enters. -/
theorem hidden_pair {α : R} (h : 2 * α^2 = 1) :
    (Un α 2 (d0 : Form R)).1 0 = 0 ∧ (Un α 2 (d0 : Form R)).2 0 = 0 := by
  constructor
  · show α * ((α * (0 + 1) + 0) + (α * (1 + 0) + 0)) + -(1:R) = 0; grind
  · show -(α * (0 + 0) + (0:R)) = 0; grind
example : (2 * 2^2 : Fin 7) = 1 ∧ (4 * 2 : Fin 7) = 1 := by decide

/-- PART A for every `r`, on the infinite line; also a second family of instances of (EM).
`f` depends on the present value of cell 0 only and stays a function of `Σ_r` for `r` updates. -/
theorem line_instance {α β : R} (hu : β * α = 1) (h1 : (1:R) ≠ 0) (r : Nat) :
    let A : Sys K (Obs R K) := line α r
    let f : Obs R K := [(d0, 1)]
    (∀ g, A.M g → A.ip A.one g = 0 → A.ip (A.it (4*r+3) g) (A.it (4*r+3) g) = 0) ∧
    A.ip A.one f = 0 ∧ A.ip f f = 1 ∧
    (∀ k, k ≤ r → A.ex k f = [(Un α k d0, 1)] ∧ A.M (A.ex k f) ∧ A.ip A.one (A.ex k f) = 0 ∧
      A.ip (A.ex k f) (A.ex k f) = 1 ∧ A.ip (A.ex k f) (A.it k f) = 1) ∧
    (∀ c : K, 0 ≤ c → c < 1 → A.EM c (4*r+3) ∧ (∀ N, A.EM c N → r < N) ∧
      (∀ n₀, A.Settled (fun h => h = f) c n₀ → r < n₀)) := by
  intro A f
  have hd : (zf : Form R) ≠ d0 := fun h => h1 (by
    have : (0:R) = if (0:Int) = 0 then 1 else 0 := congrFun (Prod.mk.inj h).1 0
    rw [if_pos rfl] at this; exact this.symm)
  have m0 : A.ip A.one f = 0 := by
    show ipL [(zf, (1:K))] [(d0, 1)] = 0
    simp only [ipL, sum, if_neg hd]; grind
  have n0 : A.ip f f = 1 := by
    show ipL [(d0, (1:K))] [(d0, 1)] = 1
    simp only [ipL, sum, if_true]; grind
  have ex_f : ∀ k, A.ex k f = [(Un α k d0, 1)] := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => simp only [Sys.ex, ih]; rfl
  have hM : ∀ k, k ≤ r → A.M (A.ex k f) := by
    intro k hk p hp
    rw [ex_f, List.mem_singleton] at hp
    subst hp
    intro i
    exact ⟨fun hi => (win_grow α k i).1 (by omega), fun hi => (win_grow α k i).2 (by omega)⟩
  have hm : ∀ k, A.ip A.one (A.ex k f) = 0 := by
    intro k; induction k with
    | zero => exact m0
    | succ k ih =>
      have h := A.U_ip A.one (A.ex k f)
      rw [A.U_one] at h; exact h.trans ih
  have hc : ∀ k, k ≤ r → A.ip (A.ex k f) (A.it k f) = 1 := by
    intro k hk
    rw [A.ip_symm, A.it_eq_ex hM k hk, A.ex_nsq, n0]
  have hnil : ∀ g, A.M g → A.ip A.one g = 0 → A.ip (A.it (4*r+3) g) (A.it (4*r+3) g) = 0 :=
    fun g hg h0 => line_nilpotent hu r hg h0
  refine ⟨hnil, m0, n0, fun k hk => ⟨ex_f k, hM k hk, hm k, by rw [A.ex_nsq, n0], hc k hk⟩,
    fun c hc0 hc1 => ⟨?_, ?_, ?_⟩⟩
  · intro g hg h0
    rw [hnil g hg h0]
    exact OrderedRing.mul_nonneg OrderedRing.sq_nonneg (A.ip_nonneg g)
  · intro N hN
    have hv : (A.ip A.one f)^2 < A.ip f f := by
      rw [m0, n0]; have := OrderedRing.zero_lt_one (R := K); grind
    exact (A.tauMix_gt hM hv hc0 hc1 hN).1
  · intro n₀ hS
    apply Classical.byContradiction; intro hn
    have h := hS r (by omega) f rfl _ (hM r (Nat.le_refl r))
    unfold Sys.corr at h
    rw [hc r (Nat.le_refl r), hm, m0, n0, A.ex_nsq, n0] at h
    have := OrderedRing.mul_nonneg hc0 (show 0 ≤ 1 - c by grind)
    grind
end
end Line

#print axioms Sys.selection
#print axioms Sys.tauB_le_tauMix
#print axioms Sys.tauMix_gt
#print axioms Sys.tauMix_of_rate
#print axioms FinSys.corrected_theorem
#print axioms FinSys.corrected_tauB
#print axioms FinSys.corrected_events
#print axioms Ring5.rule
#print axioms Ring5.reached
#print axioms Ring5.printed_theorem_fails
#print axioms Ring5.em_instance
#print axioms no_pattern_stays
#print axioms Ring5.reached_pair
#print axioms Ring5.reached_back
#print axioms Ring5.tauB_pair
#print axioms Line.line_instance
#print axioms Line.hidden_pair
