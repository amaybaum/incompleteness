import OIBridge.CellsBasic
import OIBridge.Decide

/-! # An undoable decision about a record leaves no finite list of complete states: inside the frame

A control cell, a cell and a recorder. `Decision` lists what a decision about a record does; there is no
undoing, no `Exact` and no local tomography in it. `Quiet` says that the control still tells `n` from `n'`
with certainty after a decision in which nothing happens either way.

* `Decision.filters`: from these, the filters of `OIBridge.Decide`.
* `Decision.not_finite`: the states of a cell are not the mixtures of finitely many states.
* `Decision.quiet_of_undoing`: `Quiet` follows when the decision can be undone. -/
namespace OIBridge.Cells
namespace World
open OIBridge.Decide
variable {W : World}

/-- A decision, taken by a control cell, about whether a record of a cell is made. -/
structure Decision (W : World) where
  /-- a question with certain answers `a` and `a'`, each given with certainty by one state only -/
  e : W.Read W.cell
  a : W.V
  a' : W.V
  a_mem : a ∈ W.K
  a'_mem : a' ∈ W.K
  yes : W.val e a = 1
  no : W.val e a' = 0
  yes_only : ∀ x ∈ W.K, W.val e x = 1 → x = a
  no_only : ∀ x ∈ W.K, W.val e x = 0 → x = a'
  /-- two more states with the same even mixture, undecided about the question -/
  n : W.V
  n' : W.V
  n_mem : n ∈ W.K
  n'_mem : n' ∈ W.K
  mix : n + n' = a + a'
  half : W.val e n = 1 / 2
  /-- the recorder: two states told apart with certainty by the reading `s` -/
  s : W.Read W.cell
  r : W.V
  r' : W.V
  r_mem : r ∈ W.K
  r'_mem : r' ∈ W.K
  s_r : W.val s r = 1
  s_r' : W.val s r' = 0
  /-- the record -/
  g : W.P → W.P
  g_a : g (W.prod a r) = W.prod a r
  g_a' : g (W.prod a' r) = W.prod a' r'
  g_keeps : ∀ x ∈ W.K, W.val e (W.condR (W.one _) (g (W.prod x r))) = W.val e x
  /-- the decision: on `a` nothing happens, on `a'` the record is made -/
  D : W.E (W.comp W.cell (W.comp W.cell W.cell)) →ₗ[ℝ] W.E (W.comp W.cell (W.comp W.cell W.cell))
  D_mem : ∀ z ∈ W.Ω _, D z ∈ W.Ω _
  D_a : ∀ x ∈ W.K, D (W.prod a (W.prod x r)) = W.prod a (W.prod x r)
  D_a' : ∀ x ∈ W.K, D (W.prod a' (W.prod x r)) = W.prod a' (g (W.prod x r))
  D_keeps : ∀ y ∈ W.K, ∀ x ∈ W.K,
    W.val e (W.condR (W.one _) (D (W.prod y (W.prod x r)))) = W.val e y

/-- When nothing happens either way, the control still tells `n` from `n'`. -/
structure Decision.Quiet (d : W.Decision) (q : W.Read W.cell) : Prop where
  yes : W.val q (W.condR (W.one _) (d.D (W.prod d.n (W.prod d.a d.r)))) = 1
  no : W.val q (W.condR (W.one _) (d.D (W.prod d.n' (W.prod d.a d.r)))) = 0

section small
theorem val_compl' {s} (r : W.Read s) (x) : W.val (W.compl r) x = W.u s x - W.val r x := by
  rw [W.val_compl]; rfl
/-- a result with chance zero leaves nothing -/
theorem condL_zero {s t} (q : W.Read s) {z : W.E (W.comp s t)} (hz : z ∈ W.Ω _)
    (h : W.val q (W.condR (W.one t) z) = 0) : W.condL q z = 0 := by
  obtain ⟨p, -, y, hy, e⟩ := W.condL_mem q hz
  have := W.val_joint' q (W.one t) z
  rw [h, W.val_one, e, map_smul, W.Ω_unit hy, smul_eq_mul, mul_one] at this
  rw [e, this, zero_smul]
end small

namespace Decision
variable (d : W.Decision)

/-- multiples of states of a cell -/
def Mul (W : World) (w : W.V) : Prop := ∃ t : ℝ, 0 ≤ t ∧ ∃ z ∈ W.K, w = t • z

theorem Mul.e_nonneg {w : W.V} (h : Mul W w) (e : W.Read W.cell) : 0 ≤ W.val e w := by
  obtain ⟨t, ht, z, hz, rfl⟩ := h
  rw [map_smul, smul_eq_mul]; exact mul_nonneg ht (W.val_nonneg e hz)

theorem only_a {w : W.V} (h : Mul W w) (h0 : W.val (W.compl d.e) w = 0) : w = W.u _ w • d.a := by
  obtain ⟨t, ht, z, hz, rfl⟩ := h
  rw [val_compl', map_smul, map_smul, smul_eq_mul, smul_eq_mul, W.Ω_unit hz] at h0
  rw [map_smul, W.Ω_unit hz, smul_eq_mul, mul_one]
  rcases eq_or_ne t 0 with rfl | h
  · simp
  · rw [d.yes_only z hz (mul_left_cancel₀ h (by linarith))]
theorem only_a' {w : W.V} (h : Mul W w) (h0 : W.val d.e w = 0) : w = W.u _ w • d.a' := by
  obtain ⟨t, ht, z, hz, rfl⟩ := h
  rw [map_smul, smul_eq_mul] at h0
  rw [map_smul, W.Ω_unit hz, smul_eq_mul, mul_one]
  rcases eq_or_ne t 0 with rfl | h
  · simp
  · rw [d.no_only z hz ((mul_eq_zero.1 h0).resolve_left h)]

theorem half' : W.val d.e d.n' = 1 / 2 := by
  have := congrArg (W.val d.e) d.mix
  rw [map_add, map_add, d.half, d.yes, d.no] at this; linarith

/-- A result that comes with `a` only leaves, for `n`, one half of `a`. -/
theorem half_of (P Q : W.V →ₗ[ℝ] W.V) (hP : ∀ x ∈ W.K, Mul W (P x)) (hQ : ∀ x ∈ W.K, Mul W (Q x))
    (Pa : P d.a = d.a) (Pa' : P d.a' = 0) (Qa : Q d.a = 0) (Qa' : Q d.a' = d.a')
    (h : W.val d.e (P d.n) + W.val d.e (Q d.n) = 1 / 2) : P d.n = (1 / 2 : ℝ) • d.a := by
  have mP : P d.n + P d.n' = d.a := by rw [← map_add, d.mix, map_add, Pa, Pa', add_zero]
  have mQ : Q d.n + Q d.n' = d.a' := by rw [← map_add, d.mix, map_add, Qa, Qa', zero_add]
  have p0 : W.val (W.compl d.e) (P d.n) = 0 := by
    have := congrArg (W.val (W.compl d.e)) mP
    rw [map_add, val_compl' _ d.a, W.Ω_unit d.a_mem, d.yes] at this
    linarith [(hP _ d.n_mem).e_nonneg (W.compl d.e), (hP _ d.n'_mem).e_nonneg (W.compl d.e)]
  have q0 : W.val d.e (Q d.n) = 0 := by
    have := congrArg (W.val d.e) mQ
    rw [map_add, d.no] at this
    linarith [(hQ _ d.n_mem).e_nonneg d.e, (hQ _ d.n'_mem).e_nonneg d.e]
  rw [d.only_a (hP _ d.n_mem) p0]
  rw [val_compl'] at p0
  congr 1; linarith

/-- control `y`, cell `x`, recorder ready -/
noncomputable def T : W.V →ₗ[ℝ] W.V →ₗ[ℝ] W.E (W.comp W.cell (W.comp W.cell W.cell)) :=
  (W.prod (s := W.cell) (t := W.comp W.cell W.cell)).compl₂ ((W.prod (s := W.cell) (t := W.cell)).flip d.r)
theorem T_apply (y x) : d.T y x = W.prod y (W.prod x d.r) := rfl
theorem T_mem {y x} (hy : y ∈ W.K) (hx : x ∈ W.K) : d.D (d.T y x) ∈ W.Ω _ :=
  d.D_mem _ (W.prod_mem hy (W.prod_mem hx d.r_mem))

theorem condL_unit {s t} (y : W.E t) {x : W.E s} (hx : x ∈ W.Ω s) : W.condL (W.one s) (W.prod x y) = y := by
  rw [W.condL_prod, W.val_one, W.Ω_unit hx, one_smul]
theorem condR_unit {s t} {y : W.E t} (x : W.E s) (hy : y ∈ W.Ω t) : W.condR (W.one t) (W.prod x y) = x := by
  rw [W.condR_prod, W.val_one, W.Ω_unit hy, one_smul]

/-- the record of `n`, when the recorder shows `r` -/
theorem rec_n : W.condR d.s (d.g (W.prod d.n d.r)) = (1 / 2 : ℝ) • d.a := by
  let G : W.V →ₗ[ℝ] W.P := W.condL (W.one _) ∘ₗ d.D ∘ₗ d.T d.a'
  have hG : ∀ x ∈ W.K, G x = d.g (W.prod x d.r) := fun x hx =>
    (congrArg (W.condL (W.one _)) (d.D_a' x hx)).trans (condL_unit _ d.a'_mem)
  have hm : ∀ x ∈ W.K, G x ∈ W.Ω _ := fun x hx => W.condL_one_mem (d.T_mem d.a'_mem hx)
  have k := d.half_of (W.condR d.s ∘ₗ G) (W.condR (W.compl d.s) ∘ₗ G)
    (fun x hx => W.condR_mem _ (hm x hx)) (fun x hx => W.condR_mem _ (hm x hx))
    (by change W.condR d.s (G d.a) = _; rw [hG _ d.a_mem, d.g_a, W.condR_prod, d.s_r, one_smul])
    (by change W.condR d.s (G d.a') = _; rw [hG _ d.a'_mem, d.g_a', W.condR_prod, d.s_r', zero_smul])
    (by change W.condR (W.compl d.s) (G d.a) = _
        rw [hG _ d.a_mem, d.g_a, W.condR_prod, val_compl', d.s_r, W.Ω_unit d.r_mem, sub_self, zero_smul])
    (by change W.condR (W.compl d.s) (G d.a') = _
        rw [hG _ d.a'_mem, d.g_a', W.condR_prod, val_compl', d.s_r', W.Ω_unit d.r'_mem, sub_zero, one_smul])
    (by change W.val d.e (W.condR d.s (G d.n)) + W.val d.e (W.condR (W.compl d.s) (G d.n)) = _
        rw [W.condR_compl, map_sub, add_sub_cancel, hG _ d.n_mem, d.g_keeps _ d.n_mem, d.half])
  change W.condR d.s (G d.n) = _ at k
  rwa [hG _ d.n_mem] at k

/-- the control `n`, when the cell is `a'` and the recorder shows `r` -/
theorem ctl_n : W.condR (W.joint (W.one _) d.s) (d.D (d.T d.n d.a')) = (1 / 2 : ℝ) • d.a := by
  let J : W.Read (W.comp W.cell W.cell) := W.joint (W.one _) d.s
  let H : W.V →ₗ[ℝ] W.E (W.comp W.cell (W.comp W.cell W.cell)) := d.D ∘ₗ d.T.flip d.a'
  have hm : ∀ y ∈ W.K, H y ∈ W.Ω _ := fun y hy => d.T_mem hy d.a'_mem
  have Ha : H d.a = W.prod d.a (W.prod d.a' d.r) := d.D_a _ d.a'_mem
  have Ha' : H d.a' = W.prod d.a' (W.prod d.a' d.r') := (d.D_a' _ d.a'_mem).trans (by rw [d.g_a'])
  have J1 : W.val J (W.prod d.a' d.r) = 1 := by
    rw [W.val_joint, W.condR_prod, d.s_r, one_smul, W.val_one, W.Ω_unit d.a'_mem]
  have J0 : W.val J (W.prod d.a' d.r') = 0 := by
    rw [W.val_joint, W.condR_prod, d.s_r', zero_smul, map_zero]
  exact d.half_of (W.condR J ∘ₗ H) (W.condR (W.compl J) ∘ₗ H)
    (fun x hx => W.condR_mem _ (hm x hx)) (fun x hx => W.condR_mem _ (hm x hx))
    (by change W.condR J (H d.a) = _; rw [Ha, W.condR_prod, J1, one_smul])
    (by change W.condR J (H d.a') = _; rw [Ha', W.condR_prod, J0, zero_smul])
    (by change W.condR (W.compl J) (H d.a) = _
        rw [Ha, W.condR_prod, val_compl', J1, W.Ω_unit (W.prod_mem d.a'_mem d.r_mem), sub_self, zero_smul])
    (by change W.condR (W.compl J) (H d.a') = _
        rw [Ha', W.condR_prod, val_compl', J0, W.Ω_unit (W.prod_mem d.a'_mem d.r'_mem), sub_zero, one_smul])
    (by change W.val d.e (W.condR J (H d.n)) + W.val d.e (W.condR (W.compl J) (H d.n)) = _
        rw [W.condR_compl, map_sub, add_sub_cancel]
        exact (d.D_keeps _ d.n_mem _ d.a'_mem).trans d.half)

/-- the cell, after a decision with control `y`, when the control says `q` and the recorder shows `r` -/
noncomputable def F (q : W.Read W.cell) : W.V →ₗ[ℝ] W.V →ₗ[ℝ] W.V :=
  d.T.compr₂ (W.condR d.s ∘ₗ W.condL q ∘ₗ d.D)
theorem F_apply (q y x) : d.F q y x = W.condR d.s (W.condL q (d.D (d.T y x))) := rfl

theorem F_mul (q) {y x} (hy : y ∈ W.K) (hx : x ∈ W.K) : Mul W (d.F q y x) := by
  obtain ⟨t, ht, z, hz, h⟩ := W.condL_mem q (d.T_mem hy hx)
  obtain ⟨t', ht', z', hz', h'⟩ := W.condR_mem d.s hz
  exact ⟨t * t', mul_nonneg ht ht', z', hz', by rw [F_apply, h, map_smul, h', smul_smul]⟩

theorem F_a (q) {x} (hx : x ∈ W.K) : d.F q d.a x = W.val q d.a • x := by
  rw [F_apply, T_apply, d.D_a x hx, W.condL_prod, map_smul, W.condR_prod, d.s_r, one_smul]
theorem F_a' (q) {x} (hx : x ∈ W.K) :
    d.F q d.a' x = W.val q d.a' • W.condR d.s (d.g (W.prod x d.r)) := by
  rw [F_apply, T_apply, d.D_a' x hx, W.condL_prod, map_smul]
theorem F_mix (q) (x) : d.F q d.n x + d.F q d.n' x = d.F q d.a x + d.F q d.a' x := by
  rw [← LinearMap.add_apply, ← LinearMap.add_apply, ← map_add, ← map_add, d.mix]

variable {d}
variable {q : W.Read W.cell}

theorem Quiet.sum (hq : d.Quiet q) : W.val q d.a + W.val q d.a' = 1 := by
  let L : W.V →ₗ[ℝ] ℝ := W.val q ∘ₗ W.condR (W.one _) ∘ₗ d.D ∘ₗ d.T.flip d.a
  have h1 : L d.n = 1 := hq.yes
  have h2 : L d.n' = 0 := hq.no
  have h3 : L d.a = W.val q d.a := by
    change W.val q (W.condR _ (d.D (W.prod _ (W.prod _ _)))) = _
    rw [d.D_a _ d.a_mem, condR_unit _ (W.prod_mem d.a_mem d.r_mem)]
  have h4 : L d.a' = W.val q d.a' := by
    change W.val q (W.condR _ (d.D (W.prod _ (W.prod _ _)))) = _
    rw [d.D_a' _ d.a_mem, d.g_a, condR_unit _ (W.prod_mem d.a_mem d.r_mem)]
  rw [← h3, ← h4, ← map_add, ← d.mix, map_add, h1, h2, add_zero]

theorem F_n'_a (hq : d.Quiet q) : d.F q d.n' d.a = 0 := by
  rw [F_apply, condL_zero q (d.T_mem d.n'_mem d.a_mem) hq.no, map_zero]
theorem F_n_a (hq : d.Quiet q) : d.F q d.n d.a = d.a := by
  have := d.F_mix q d.a
  rwa [F_n'_a hq, add_zero, d.F_a q d.a_mem, d.F_a' q d.a_mem, d.g_a, W.condR_prod, d.s_r, one_smul, ← add_smul,
    hq.sum, one_smul] at this

theorem F_a'_a' : d.F q d.a' d.a' = 0 := by
  rw [d.F_a' q d.a'_mem, d.g_a', W.condR_prod, d.s_r', zero_smul, smul_zero]
theorem F_n_a' : d.F q d.n d.a' = (W.val q d.a / 2) • d.a' := by
  have m := congrArg (W.val d.e) (d.F_mix q d.a')
  rw [F_a'_a', add_zero, d.F_a q d.a'_mem, map_add, map_smul, d.no, smul_zero] at m
  have h1 := (d.F_mul q d.n_mem d.a'_mem).e_nonneg d.e
  have h2 := (d.F_mul q d.n'_mem d.a'_mem).e_nonneg d.e
  rw [d.only_a' (d.F_mul q d.n_mem d.a'_mem) (by linarith)]
  congr 1
  have h3 := W.val_joint' q (W.joint (W.one _) d.s) (d.D (d.T d.n d.a'))
  rw [d.ctl_n, W.val_joint, W.val_one, map_smul, smul_eq_mul] at h3
  rw [F_apply, h3]; ring
theorem F_n'_a' : d.F q d.n' d.a' = (W.val q d.a / 2) • d.a' := by
  have := d.F_mix q d.a'
  rw [F_a'_a', add_zero, d.F_a q d.a'_mem, F_n_a'] at this
  rw [eq_sub_of_add_eq' this, ← sub_smul]; congr 1; ring

variable (d) in
/-- the difference of `n` and the even mixture -/
noncomputable def v : W.V := d.n - (1 / 2 : ℝ) • (d.a + d.a')
theorem v_n : (1 / 2 : ℝ) • (d.a + d.a') + d.v = d.n := by rw [v]; abel
theorem v_n' : (1 / 2 : ℝ) • (d.a + d.a') - d.v = d.n' := by
  rw [v, ← d.mix]; module
theorem v_e : W.val d.e d.v = 0 := by
  rw [v, map_sub, map_smul, map_add, d.half, d.yes, d.no]; norm_num
theorem v_c : W.val (W.compl d.e) d.v = 0 := by
  rw [val_compl', v_e, v, map_sub, map_smul, map_add, W.Ω_unit d.n_mem, W.Ω_unit d.a_mem, W.Ω_unit d.a'_mem]
  norm_num

/-- up to a drift towards `a'` the filter multiplies the difference by `p` -/
theorem F_n_v_drift (hq : d.Quiet q) : ∃ τ : ℝ, d.F q d.n d.v = W.val q d.a • d.v + τ • d.a' := by
  have h0 : W.val d.e (d.F q d.n' d.n) = 0 := by
    have m : d.F q d.n' d.n + d.F q d.n' d.n' = d.F q d.n' d.a + d.F q d.n' d.a' := by
      rw [← map_add, ← map_add, d.mix]
    have m := congrArg (W.val d.e) m
    rw [F_n'_a hq, F_n'_a', zero_add, map_add, map_smul, d.no, smul_zero] at m
    linarith [(d.F_mul q d.n'_mem d.n_mem).e_nonneg d.e, (d.F_mul q d.n'_mem d.n'_mem).e_nonneg d.e]
  have h1 := d.only_a' (d.F_mul q d.n'_mem d.n_mem) h0
  generalize W.u W.cell (d.F q d.n' d.n) = c at h1
  have h2 := d.F_mix q d.n
  rw [h1, d.F_a q d.n_mem, d.F_a' q d.n_mem, d.rec_n] at h2
  have h3 := hq.sum
  refine ⟨W.val q d.a / 4 - c, ?_⟩
  have h4 : W.val q d.a' = 1 - W.val q d.a := by linarith
  have h5 : d.F q d.n d.v = d.F q d.n d.n - (1 / 2 : ℝ) • (d.a + (W.val q d.a / 2) • d.a') := by
    rw [v, map_sub, map_smul, map_add, F_n_a hq, F_n_a']
  rw [h5, eq_sub_of_add_eq h2, h4, v]; module

/-- repeated filters allow no drift -/
theorem F_n_v (hq : d.Quiet q) (hp : 0 < W.val q d.a) : d.F q d.n d.v = W.val q d.a • d.v := by
  obtain ⟨τ, h⟩ := F_n_v_drift hq
  have ga := F_n_a hq
  have ga' := F_n_a' (d := d) (q := q)
  have gm : ∀ w, Mul W w → Mul W (d.F q d.n w) := by
    rintro w ⟨t, ht, z, hz, rfl⟩
    obtain ⟨t', ht', z', hz', h'⟩ := d.F_mul q d.n_mem hz
    exact ⟨t * t', mul_nonneg ht ht', z', hz', by rw [map_smul, h', smul_smul]⟩
  generalize d.F q d.n = G at h ga ga' gm
  generalize W.val q d.a = p at *
  obtain ⟨l, rfl⟩ : ∃ l, τ = l * (p / 2) := ⟨τ / (p / 2), by field_simp⟩
  have run : ∀ σ : ℝ, Mul W ((1 / 2 : ℝ) • (d.a + d.a') + σ • d.v) → ∀ k : ℕ, 0 ≤ 1 / 2 - σ * l + σ * l * 2 ^ k := by
    intro σ hσ k
    have hk : Mul W ((1 / 2 : ℝ) • d.a + ((1 / 2 - σ * l) * (p / 2) ^ k + σ * l * p ^ k) • d.a' + (σ * p ^ k) • d.v) := by
      induction k with
      | zero => convert hσ using 1; simp only [pow_zero]; module
      | succ k ih =>
        convert gm _ ih using 1
        simp only [map_add, map_smul, ga, ga', h]; module
    have h1 := hk.e_nonneg (W.compl d.e)
    have h2 : W.val (W.compl d.e) d.a = 0 := by rw [val_compl', W.Ω_unit d.a_mem, d.yes, sub_self]
    have h3 : W.val (W.compl d.e) d.a' = 1 := by rw [val_compl', W.Ω_unit d.a'_mem, d.no, sub_zero]
    simp only [map_add, map_smul, h2, h3, v_c, smul_eq_mul, mul_zero, mul_one, zero_add, add_zero] at h1
    have h4 : p ^ k = (p / 2) ^ k * 2 ^ k := by rw [← mul_pow]; congr 1; ring
    rw [h4] at h1
    have h5 : 0 < (p / 2) ^ k := pow_pos (by linarith) k
    refine nonneg_of_mul_nonneg_right (a := (p / 2) ^ k) ?_ h5
    linarith
  have one : ∀ {w : W.V}, w ∈ W.K → Mul W w := fun {w} hw => ⟨1, zero_le_one, w, hw, (one_smul _ _).symm⟩
  have r1 := run 1 (by rw [one_smul, v_n]; exact one d.n_mem)
  have r2 := run (-1) (by rw [neg_one_smul, ← sub_eq_add_neg, v_n']; exact one d.n'_mem)
  have l0 : l = 0 := by
    by_contra hl
    obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (1 + 1 / |l|) (one_lt_two (α := ℝ))
    have hl' := abs_pos.2 hl
    have h6 : 1 < |l| * (2 ^ k - 1) := by
      have := mul_lt_mul_of_pos_left (sub_lt_sub_right hk 1) hl'
      rwa [add_sub_cancel_left, mul_one_div_cancel hl'.ne'] at this
    have a1 := r1 k
    have a2 := r2 k
    rcases abs_cases l with ⟨e, _⟩ | ⟨e, _⟩ <;> rw [e] at h6 <;> linarith
  rw [h, l0, zero_mul, zero_smul, add_zero]

theorem v_ne (hq : d.Quiet q) : d.v ≠ 0 := fun h => by
  have e : d.n = d.n' := by rw [← v_n, ← v_n' (d := d), h, add_zero, sub_zero]
  have h1 := hq.yes
  rw [e, hq.no] at h1
  norm_num at h1

/-- **The filters of a decision.** -/
noncomputable def filters (hq : d.Quiet q) (hp : 0 < W.val q d.a) :
    Filters W.K (W.val d.e) (W.u W.cell) d.a d.a' d.v (W.val q d.a) where
  F := d.F q
  pos y hy x hx := d.F_mul q hy hx
  unit x hx := W.Ω_unit hx
  chance x hx := ⟨W.val_nonneg _ hx, by
    have := W.val_nonneg (W.compl d.e) hx
    rw [val_compl', W.Ω_unit hx] at this; linarith⟩
  yes := d.yes
  no := d.no
  yes_only := d.yes_only
  ua := d.a_mem
  ua' := d.a'_mem
  n_mem := by rw [v_n]; exact d.n_mem
  n'_mem := by rw [v_n']; exact d.n'_mem
  half := v_e
  ne := v_ne hq
  hp := hp
  n_a := by rw [v_n]; exact F_n_a hq
  n_a' := by rw [v_n]; exact F_n_a'
  n_v := by rw [v_n]; exact F_n_v hq hp

variable (d) in
/-- `n` and `n'` exchanged -/
def swap : W.Decision := { d with
  n := d.n', n' := d.n, n_mem := d.n'_mem, n'_mem := d.n_mem
  mix := by rw [add_comm]; exact d.mix
  half := d.half' }
theorem Quiet.swap (hq : d.Quiet q) : d.swap.Quiet (W.compl q) where
  yes := (val_compl' q _).trans ((congrArg₂ (· - ·)
    (W.Ω_unit (W.condR_one_mem (d.T_mem d.n'_mem d.a_mem))) hq.no).trans (sub_zero _))
  no := (val_compl' q _).trans ((congrArg₂ (· - ·)
    (W.Ω_unit (W.condR_one_mem (d.T_mem d.n_mem d.a_mem))) hq.yes).trans (sub_self _))

/-- **No finite list of complete states.** A decision about a record whose control stays quiet when nothing
happens either way rules out that every state of a cell is a mixture of finitely many. -/
theorem not_finite (hq : d.Quiet q) (S : Finset W.V) : W.K ≠ convexHull ℝ (S : Set W.V) := by
  rcases (W.val_nonneg q d.a_mem).lt_or_eq with hp | hp
  · exact (filters hq hp).not_finite_hull S
  · refine (filters hq.swap ?_).not_finite_hull S
    change 0 < W.val (W.compl q) d.a
    rw [val_compl', ← hp, W.Ω_unit d.a_mem]; norm_num

/-- What undoing adds. `B` takes the decision back; "fresh cell and recorder in `a`, `r`, then `B`, then the
reading `f` of the control" is itself a reading `q` of the control; and a control beside a cell certainly in
`a` and a recorder certainly in `r` is not linked to them. -/
structure Undoable (d : W.Decision) where
  B : W.E (W.comp W.cell (W.comp W.cell W.cell)) →ₗ[ℝ] W.E (W.comp W.cell (W.comp W.cell W.cell))
  back : ∀ z, B (d.D z) = z
  /-- the question of `n` and `n'` -/
  f : W.Read W.cell
  f_n : W.val f d.n = 1
  f_n' : W.val f d.n' = 0
  q : W.Read W.cell
  q_eq : ∀ y ∈ W.K, W.val q y = W.val f (W.condR (W.one _) (B (W.prod y (W.prod d.a d.r))))
  apart : ∀ z ∈ W.Ω (W.comp W.cell (W.comp W.cell W.cell)), W.val (W.joint d.e d.s) (W.condL (W.one _) z) = 1 →
    ∃ y ∈ W.K, z = W.prod y (W.prod d.a d.r)

/-- **An undoable decision is quiet.** -/
theorem quiet_of_undoing (b : Undoable d) : d.Quiet b.q := by
  let J : W.Read (W.comp W.cell W.cell) := W.joint d.e d.s
  let L : W.V →ₗ[ℝ] ℝ := W.val J ∘ₗ W.condL (W.one _) ∘ₗ d.D ∘ₗ d.T.flip d.a
  have j : W.val J (W.prod d.a d.r) = 1 := by rw [W.val_joint, W.condR_prod, d.s_r, one_smul, d.yes]
  have h3 : L d.a = 1 := by
    change W.val J (W.condL _ (d.D (W.prod _ (W.prod _ _)))) = _
    rw [d.D_a _ d.a_mem, condL_unit _ d.a_mem, j]
  have h4 : L d.a' = 1 := by
    change W.val J (W.condL _ (d.D (W.prod _ (W.prod _ _)))) = _
    rw [d.D_a' _ d.a_mem, d.g_a, condL_unit _ d.a'_mem, j]
  have le : ∀ y ∈ W.K, L y ≤ 1 := fun y hy => by
    have m := W.condL_one_mem (d.T_mem hy d.a_mem)
    have := W.val_nonneg (W.compl J) m
    rw [val_compl', W.Ω_unit m] at this
    change W.val J (W.condL _ (d.D (d.T y d.a))) ≤ 1
    linarith
  have s : L d.n + L d.n' = 2 := by rw [← map_add, d.mix, map_add, h3, h4]; norm_num
  have key : ∀ y ∈ W.K, L y = 1 → W.val b.q (W.condR (W.one _) (d.D (W.prod y (W.prod d.a d.r)))) = W.val b.f y := by
    intro y hy h
    obtain ⟨w, hw, e⟩ := b.apart _ (d.T_mem hy d.a_mem) h
    have e : d.D (W.prod y (W.prod d.a d.r)) = W.prod w (W.prod d.a d.r) := e
    have ha := W.prod_mem d.a_mem d.r_mem
    rw [e, condR_unit _ ha, b.q_eq w hw, ← e, b.back, condR_unit _ ha]
  exact ⟨(key _ d.n_mem (by linarith [le _ d.n_mem, le _ d.n'_mem])).trans b.f_n,
    (key _ d.n'_mem (by linarith [le _ d.n_mem, le _ d.n'_mem])).trans b.f_n'⟩

/-- **An undoable decision about a record leaves no finite list of complete states.** -/
theorem not_finite_of_undoing (b : Undoable d) (S : Finset W.V) : W.K ≠ convexHull ℝ (S : Set W.V) :=
  not_finite (quiet_of_undoing b) S

end Decision
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Decision.not_finite
#print axioms OIBridge.Cells.World.Decision.not_finite_of_undoing
