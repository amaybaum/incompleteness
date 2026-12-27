import Mathlib

/-!
# NLREACH-1060: kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (sections 6 and 9). Mathlib only.

* `chsh_pointwise`: restated from `OIBridge.Compose868.chsh_pointwise` (on `main`).
* `lrc_chsh_le_two` (L-RC): components with setting-independent weights, each determining its
  complete readouts and each no-signalling in them (`pointMass_ns_iff`), give |S| ≤ 2.
* `upd`, `NbrReading`, `upd_bijective`: the second-order update of ledger item (xiii) with an
  arbitrary local rule `F` on a graph; it is a bijection for every `F`.
* Section `W`: a native law of a non-additive neighbour-reading update on a triangle with site group
  `ZMod 4`, satisfying A5, arranged on a subgroup, selected by a herald on the non-wing site's
  complete record at the setting time, kick settings, complete detection, no-signalling in the
  complete readout states of every cell of every single-time refinement by the non-wing state at
  `t'' ≤ t`, and CHSH value 3 for one kick pair and 4 for another (`tnl_counterexample`). It
  refutes T-NL as posed in the plan.
* Section `R4`: on the `Z_2` ring with the rule `c_{i-1} ∧ ¬c_{i+1}`, a native law no-signalling in
  the complete readout states (law and herald component) with CHSH value 3, whose refinement by
  the complete non-wing state at `t'' = 1` signals (N1: the refinement clause of H-REC-R is used).

No premise of the framework is added or changed.
-/

namespace NLReach1060

open Finset

set_option autoImplicit false

/-! ## CHSH, pointwise -/

theorem chsh_pointwise {a₀ a₁ b₀ b₁ : ℝ} (ha₀ : |a₀| ≤ 1) (ha₁ : |a₁| ≤ 1) (hb₀ : |b₀| ≤ 1)
    (hb₁ : |b₁| ≤ 1) : |a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁| ≤ 2 := by
  have h : a₀ * b₀ + a₀ * b₁ + a₁ * b₀ - a₁ * b₁ = a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁) := by ring
  rw [h]
  calc |a₀ * (b₀ + b₁) + a₁ * (b₀ - b₁)|
      ≤ |a₀ * (b₀ + b₁)| + |a₁ * (b₀ - b₁)| := abs_add_le _ _
    _ = |a₀| * |b₀ + b₁| + |a₁| * |b₀ - b₁| := by rw [abs_mul, abs_mul]
    _ ≤ 1 * |b₀ + b₁| + 1 * |b₀ - b₁| :=
        add_le_add (mul_le_mul_of_nonneg_right ha₀ (abs_nonneg _))
          (mul_le_mul_of_nonneg_right ha₁ (abs_nonneg _))
    _ ≤ 2 := by
        rw [one_mul, one_mul]
        rw [abs_le] at hb₀ hb₁
        rcases abs_cases (b₀ + b₁) with ⟨h1, _⟩ | ⟨h1, _⟩ <;>
          rcases abs_cases (b₀ - b₁) with ⟨h2, _⟩ | ⟨h2, _⟩ <;>
          rw [h1, h2] <;> linarith [hb₀.1, hb₀.2, hb₁.1, hb₁.2]

/-! ## L-RC: refinements that determine the response table -/

/-- A point mass on a readout value is no-signalling exactly when the value does not move: the
marginal of `δ_u` equals that of `δ_v` iff `u = v` (P-3 for one wing). -/
theorem pointMass_ns_iff {Y : Type*} [DecidableEq Y] (u v : Y) :
    ((fun y => if u = y then (1 : ℝ) else 0) = fun y => if v = y then (1 : ℝ) else 0) ↔ u = v := by
  constructor
  · intro h
    by_contra hne
    have := congrFun h u
    rw [if_pos rfl, if_neg (Ne.symm hne)] at this
    norm_num at this
  · rintro rfl
    rfl

/-- L-RC. A law that is a mixture, with weights `w` that do not depend on the settings ((xiv)),
of components `l` in each of which the complete readouts `yA l a b`, `yB l a b` are determined,
and each component no-signalling in the complete readout states (for a point mass this is
`yA l a 0 = yA l a 1` and `yB l 0 b = yB l 1 b`, `pointMass_ns_iff`), satisfies |S| ≤ 2 for all
outcome functions with values in [-1, 1], which may also depend on the local setting. -/
theorem lrc_chsh_le_two {Λ YA YB : Type*} [Fintype Λ] (w : Λ → ℝ) (hw : ∀ l, 0 ≤ w l)
    (hs : ∑ l, w l = 1) (yA : Λ → Fin 2 → Fin 2 → YA) (yB : Λ → Fin 2 → Fin 2 → YB)
    (hA : ∀ l a, yA l a 0 = yA l a 1) (hB : ∀ l b, yB l 0 b = yB l 1 b)
    (qA : Fin 2 → YA → ℝ) (qB : Fin 2 → YB → ℝ) (hqA : ∀ a y, |qA a y| ≤ 1)
    (hqB : ∀ b y, |qB b y| ≤ 1) :
    |(∑ l, w l * (qA 0 (yA l 0 0) * qB 0 (yB l 0 0))) + (∑ l, w l * (qA 0 (yA l 0 1) * qB 1 (yB l 0 1)))
      + (∑ l, w l * (qA 1 (yA l 1 0) * qB 0 (yB l 1 0)))
      - (∑ l, w l * (qA 1 (yA l 1 1) * qB 1 (yB l 1 1)))| ≤ 2 := by
  set c : Λ → ℝ := fun l =>
    qA 0 (yA l 0 0) * qB 0 (yB l 0 0) + qA 0 (yA l 0 0) * qB 1 (yB l 0 1)
      + qA 1 (yA l 1 0) * qB 0 (yB l 0 0) - qA 1 (yA l 1 0) * qB 1 (yB l 0 1) with hc
  have hsum : (∑ l, w l * (qA 0 (yA l 0 0) * qB 0 (yB l 0 0)))
      + (∑ l, w l * (qA 0 (yA l 0 1) * qB 1 (yB l 0 1)))
      + (∑ l, w l * (qA 1 (yA l 1 0) * qB 0 (yB l 1 0)))
      - (∑ l, w l * (qA 1 (yA l 1 1) * qB 1 (yB l 1 1))) = ∑ l, w l * c l := by
    simp only [← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [← hA l 0, ← hA l 1, ← hB l 0, ← hB l 1]
    simp only [hc]
    ring
  rw [hsum]
  have hcl : ∀ l, |c l| ≤ 2 := fun l =>
    chsh_pointwise (hqA 0 _) (hqA 1 _) (hqB 0 _) (hqB 1 _)
  calc |∑ l, w l * c l| ≤ ∑ l, |w l * c l| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ l, w l * |c l| := by
        refine Finset.sum_congr rfl fun l _ => ?_
        rw [abs_mul, abs_of_nonneg (hw l)]
    _ ≤ ∑ l, w l * 2 := Finset.sum_le_sum fun l _ => mul_le_mul_of_nonneg_left (hcl l) (hw l)
    _ = 2 := by rw [← Finset.sum_mul, hs, one_mul]

/-! ## The update of ledger form (xiii) with an arbitrary local rule -/

section Update

variable {V G : Type} [AddCommGroup G]

/-- Current values. -/
def cur (x : V → G × G) : V → G := fun i => (x i).2

/-- One step of ledger form (xiii): `(p_i, c_i) ↦ (c_i, F_i(c) - p_i)`. -/
def upd (F : V → (V → G) → G) (x : V → G × G) : V → G × G :=
  fun i => ((x i).2, F i (cur x) - (x i).1)

/-- `F i` reads only the current values at the neighbours of `i`. With `¬ nb i i` (A5) it does
not read the site's own value. -/
def NbrReading (nb : V → V → Prop) (F : V → (V → G) → G) : Prop :=
  ∀ i (c c' : V → G), (∀ j, nb i j → c j = c' j) → F i c = F i c'

/-- The inverse step `(c_i, n_i) ↦ (F_i(c) - n_i, c_i)`. -/
def updInv (F : V → (V → G) → G) (y : V → G × G) : V → G × G :=
  fun i => (F i (fun j => (y j).1) - (y i).2, (y i).1)

/-- The update is a bijection for every local rule `F` (so the uniform law on a set of states is
carried to the uniform law on its image). -/
theorem upd_bijective (F : V → (V → G) → G) : Function.Bijective (upd F) := by
  refine Function.bijective_iff_has_inverse.mpr ⟨updInv F, fun x => ?_, fun y => ?_⟩
  · have hc : (fun j => (upd F x j).1) = cur x := rfl
    funext i
    refine Prod.ext ?_ rfl
    show F i (fun j => (upd F x j).1) - (F i (cur x) - (x i).1) = (x i).1
    rw [hc, sub_sub_cancel]
  · have hc : cur (updInv F y) = fun j => (y j).1 := rfl
    funext i
    refine Prod.ext rfl ?_
    show F i (cur (updInv F y)) - (F i (fun j => (y j).1) - (y i).2) = (y i).2
    rw [hc, sub_sub_cancel]

end Update

/-! ## W: a counterexample to T-NL

Site group `ZMod 4`; the triangle `A = 0`, `B = 1`, `C = 2` (each site's neighbours are the other
two). `F_A(c) = c_B` if `c_C = 1`, else `0`; `F_B(c) = c_A` if `c_C = 1`, else `0`;
`F_C(c) = c_B - g(c_A)` with `g = (3, 1, 0, 2)`, a non-affine bijection. Initial law: uniform on
the subgroup `x_A(-1) = x_B(-1) = 0`, `C`'s pair `= (0, 0)`, parametrised by `u = x_A(0)` and
`v = x_B(0)`. Herald: `C`'s complete pair at `t' = 1` equals `(0, 1)`. Settings at `t = 1`: a kick
on the pair of `A` when `a = 1` and on the pair of `B` when `b = 1`. Readouts: the
complete pairs of `A` and `B` one step later (inside the graph cone). Refinements: `C`'s complete
pair at `t'' = 0` and at `t'' = 1` (`C` is the whole non-wing region). -/

section W

abbrev Z4 := ZMod 4
abbrev StW := Fin 3 → Z4 × Z4

def gW : Z4 → Z4 := Matrix.vecCons 3 (Matrix.vecCons 1 (Matrix.vecCons 0 (Matrix.vecCons 2 Matrix.vecEmpty)))

theorem gW_bijective : Function.Bijective gW := by decide

theorem gW_nonaffine : ∀ m c : Z4, ∃ x, gW x ≠ m * x + c := by decide

/-- The triangle. -/
def nbW (i j : Fin 3) : Prop := i ≠ j

def FW : Fin 3 → (Fin 3 → Z4) → Z4
  | 0, c => if c 2 = 1 then c 1 else 0
  | 1, c => if c 2 = 1 then c 0 else 0
  | 2, c => c 1 - gW (c 0)

theorem FW_nbrReading : NbrReading nbW FW := by
  intro i c c' h
  fin_cases i
  · simp only [FW, h 1 (by simp [nbW]), h 2 (by simp [nbW])]
  · simp only [FW, h 0 (by simp [nbW]), h 2 (by simp [nbW])]
  · simp only [FW, h 0 (by simp [nbW]), h 1 (by simp [nbW])]

theorem nbW_irrefl : ∀ i, ¬ nbW i i := fun _ h => h rfl

/-- `F_C` is not additive. -/
theorem FW_not_additive : ∃ c c' : Fin 3 → Z4, FW 2 (c + c') ≠ FW 2 c + FW 2 c' :=
  ⟨Matrix.vecCons 1 (Matrix.vecCons 0 (Matrix.vecCons 0 Matrix.vecEmpty)), Matrix.vecCons 1 (Matrix.vecCons 0 (Matrix.vecCons 0 Matrix.vecEmpty)), by decide⟩

/-- The arranged subgroup. -/
def arrW : AddSubgroup StW where
  carrier := {x | (x 0).1 = 0 ∧ (x 1).1 = 0 ∧ x 2 = 0}
  add_mem' := by
    rintro x y ⟨h0, h1, h2⟩ ⟨k0, k1, k2⟩
    refine ⟨?_, ?_, ?_⟩
    · show (x 0).1 + (y 0).1 = 0
      rw [h0, k0, add_zero]
    · show (x 1).1 + (y 1).1 = 0
      rw [h1, k1, add_zero]
    · show x 2 + y 2 = 0
      rw [h2, k2, add_zero]
  zero_mem' := ⟨rfl, rfl, rfl⟩
  neg_mem' := by
    rintro x ⟨h0, h1, h2⟩
    refine ⟨?_, ?_, ?_⟩
    · show -(x 0).1 = 0
      rw [h0, neg_zero]
    · show -(x 1).1 = 0
      rw [h1, neg_zero]
    · show -(x 2) = 0
      rw [h2, neg_zero]

/-- The parametrisation of the arranged subgroup. -/
def x0 (u v : Z4) : StW := Matrix.vecCons (0, u) (Matrix.vecCons (0, v) (Matrix.vecCons (0, 0) Matrix.vecEmpty))

theorem x0_mem (u v : Z4) : x0 u v ∈ arrW := ⟨rfl, rfl, rfl⟩

theorem arrW_eq (x : StW) (hx : x ∈ arrW) : x = x0 (x 0).2 (x 1).2 := by
  obtain ⟨h0, h1, h2⟩ := hx
  funext i
  fin_cases i
  · exact Prod.ext h0 rfl
  · exact Prod.ext h1 rfl
  · exact h2

theorem x0_injective : Function.Injective (fun p : Z4 × Z4 => x0 p.1 p.2) := by
  intro p q h
  have h0 := congrArg (fun x : StW => (x 0).2) h
  have h1 := congrArg (fun x : StW => (x 1).2) h
  exact Prod.ext h0 h1

/-- The kick `k` on the pair of site `s` when the setting is `1`. -/
def kick (s : Fin 3) (k : Z4 × Z4) (a : Fin 2) : StW := fun i => if i = s ∧ a = 1 then k else 0

/-- The complete pair of site `s` one step after the setting at `t = 1`, with kicks `kA` on `A`
and `kB` on `B`. -/
def readout (kA kB : Z4 × Z4) (s : Fin 3) (a b : Fin 2) (x : StW) : Z4 × Z4 :=
  upd FW (upd FW x + kick 0 kA a + kick 1 kB b) s

/-- The herald on `C`'s complete record at `t' = 1`. -/
def herald (x : StW) : Bool := decide (upd FW x 2 = (0, 1))

theorem herald_iff (u v : Z4) : herald (x0 u v) = true ↔ v = gW u + 1 := by
  revert u v
  decide

/-- The herald selects four of the sixteen arranged states. -/
theorem w_card : ((univ : Finset (Z4 × Z4)).filter fun p => herald (x0 p.1 p.2) = true).card = 4 := by
  decide

/-- Counts of a wing's readout value `y` in the cell `w` of `C`'s complete pair at time `tt`
(`tt = 0, 1`), on the herald-selected law (sum over the arranged subgroup's parameters). -/
def cellCount (kA kB : Z4 × Z4) (s : Fin 3) (tt : Fin 2) (w : Z4 × Z4) (a b : Fin 2) (y : Z4 × Z4) :
    ℕ :=
  ((univ : Finset (Z4 × Z4)).filter fun p =>
      herald (x0 p.1 p.2) = true ∧
        (if tt = 0 then x0 p.1 p.2 2 else upd FW (x0 p.1 p.2) 2) = w ∧
          readout kA kB s a b (x0 p.1 p.2) = y).card

/-- H-REC-R with kicks `kA`, `kB`: in every cell of `C`'s complete pair at `t'' = 0` and at
`t'' = 1`, wing `A`'s complete readout is distributed independently of `b`, and `B`'s
independently of `a`. -/
def NoSignal (kA kB : Z4 × Z4) : Prop :=
  (∀ tt w a y, cellCount kA kB 0 tt w a 0 y = cellCount kA kB 0 tt w a 1 y) ∧
    (∀ tt w b y, cellCount kA kB 1 tt w 0 b y = cellCount kA kB 1 tt w 1 b y)

instance (kA kB : Z4 × Z4) : Decidable (NoSignal kA kB) := by
  unfold NoSignal
  infer_instance

/-- Correlator (times 4) with kicks `kA`, `kB` and outcome functions `fA`, `fB` of the complete
readout pairs. -/
def corrW (kA kB : Z4 × Z4) (fA fB : Z4 × Z4 → ℤ) (a b : Fin 2) : ℤ :=
  ∑ p : Z4 × Z4, if herald (x0 p.1 p.2) = true then
    fA (readout kA kB 0 a b (x0 p.1 p.2)) * fB (readout kA kB 1 a b (x0 p.1 p.2)) else 0

def chshW (kA kB : Z4 × Z4) (fA fB : Z4 × Z4 → ℤ) : ℤ :=
  corrW kA kB fA fB 0 0 + corrW kA kB fA fB 0 1 + corrW kA kB fA fB 1 0 - corrW kA kB fA fB 1 1

/-- `f3` of the second component (NPREP's C3 outcome function). -/
def f3 (y : Z4 × Z4) : ℤ := (Matrix.vecCons 1 (Matrix.vecCons (-1) (Matrix.vecCons 1 (Matrix.vecCons 1 Matrix.vecEmpty))) : Fin 4 → ℤ) y.2

/-- Kicks `(3, 1)` on both wings: CHSH `12 / 4 = 3` (C3's value). -/
theorem w_ns_three : NoSignal (3, 1) (3, 1) := by decide

theorem w_chsh_three : chshW (3, 1) (3, 1) f3 f3 = 12 := by decide

/-- Outcome functions of the complete readout pairs for the kicks `(0, 1)` on `A`, `(0, 2)` on `B`. -/
def fA4 (y : Z4 × Z4) : ℤ :=
  if y.1 = 0 then (if y.2 = 0 ∨ y.2 = 1 then 1 else -1) else (if y.2 = 0 ∨ y.2 = 2 then 1 else -1)

def fB4 (y : Z4 × Z4) : ℤ :=
  if y.1 = 0 then (if y.2 = 0 ∨ y.2 = 1 then 1 else -1) else (if y.2 = 0 ∨ y.2 = 1 then -1 else 1)

/-- Kicks `(0, 1)` on `A` and `(0, 2)` on `B`: CHSH `16 / 4 = 4`, the algebraic maximum. -/
theorem w_ns_four : NoSignal (0, 1) (0, 2) := by decide

theorem w_chsh_four : chshW (0, 1) (0, 2) fA4 fB4 = 16 := by decide

/-- `3 > 2√2`. -/
theorem three_gt_tsirelson : 2 * Real.sqrt 2 < 3 := by
  have h : Real.sqrt 2 < 3 / 2 := by
    rw [Real.sqrt_lt' (by norm_num)]
    norm_num
  linarith

/-- T-NL fails: the rule reads neighbours only (A5), `F_C` is not additive, the initial law is
uniform on a subgroup (parametrised by `x0`), the herald on `C`'s complete record at
`t' = t = 1` selects the four states `v = g(u) + 1`, and for two kick pairs every cell of `C`'s
complete pair at `t'' = 0` and `t'' = 1` is no-signalling in the complete readout states, with
CHSH value `12 / 4 = 3 > 2√2` and `16 / 4 = 4`. -/
theorem tnl_counterexample :
    NbrReading nbW FW ∧ (∀ i, ¬ nbW i i) ∧ (∃ c c' : Fin 3 → Z4, FW 2 (c + c') ≠ FW 2 c + FW 2 c') ∧
      (∀ x ∈ arrW, x = x0 (x 0).2 (x 1).2) ∧ (∀ u v, herald (x0 u v) = true ↔ v = gW u + 1) ∧
      ((univ : Finset (Z4 × Z4)).filter fun p => herald (x0 p.1 p.2) = true).card = 4 ∧
      (NoSignal (3, 1) (3, 1) ∧ chshW (3, 1) (3, 1) f3 f3 = 12 ∧ 2 * Real.sqrt 2 < 3) ∧
      (NoSignal (0, 1) (0, 2) ∧ chshW (0, 1) (0, 2) fA4 fB4 = 16) :=
  ⟨FW_nbrReading, nbW_irrefl, FW_not_additive, arrW_eq, herald_iff, w_card,
    ⟨w_ns_three, w_chsh_three, three_gt_tsirelson⟩, ⟨w_ns_four, w_chsh_four⟩⟩

end W

/-! ## R4: H-REC-R is needed on the `Z_2` ring (N1)

The ring of six sites, site group `ZMod 2`, the translation-invariant rule `F_i(c) = c_{i-1} ∧ ¬c_{i+1}`
(rule 4 of `comp/e6.py`), wing `A` at site 0 and `B` at site 3. Arranged: sites 2 and 5 zero;
herald: the complete pairs of sites 1 and 4 at `t' = 0` equal `(0, 1)` and `(1, 0)`. The selected
law is uniform on the sixteen values of the wing pairs. Setting time `t = 2`, kicks `(1, 0)` on
`A` and `(1, 1)` on `B`, readout three steps later. The law is no-signalling in the complete
readout states (so are its herald components: the herald set is one record value) and reaches
CHSH `48 / 16 = 3`; the refinement by the complete non-wing state at `t'' = 1` signals. -/

section R4

abbrev Z2 := ZMod 2
abbrev StR := Fin 6 → Z2 × Z2

def nbR (i j : Fin 6) : Prop := j = i - 1 ∨ j = i + 1

def FR (i : Fin 6) (c : Fin 6 → Z2) : Z2 := c (i - 1) * (1 - c (i + 1))

theorem FR_nbrReading : NbrReading nbR FR := by
  intro i c c' h
  simp only [FR, h (i - 1) (Or.inl rfl), h (i + 1) (Or.inr rfl)]

theorem nbR_irrefl : ∀ i, ¬ nbR i i := by
  unfold nbR
  decide

/-- The herald-selected states, by the wing pairs. -/
def xR (p : (Z2 × Z2) × (Z2 × Z2)) : StR :=
  Matrix.vecCons p.1 (Matrix.vecCons (0, 1) (Matrix.vecCons (0, 0) (Matrix.vecCons p.2 (Matrix.vecCons (1, 0) (Matrix.vecCons (0, 0) Matrix.vecEmpty)))))

theorem xR_law (x : StR) :
    (x 2 = 0 ∧ x 5 = 0 ∧ x 1 = (0, 1) ∧ x 4 = (1, 0)) ↔ x = xR (x 0, x 3) := by
  constructor
  · rintro ⟨h2, h5, h1, h4⟩
    funext i
    fin_cases i <;> simp [xR, h1, h2, h4, h5] <;> rfl
  · intro h
    rw [h]
    exact ⟨rfl, rfl, rfl, rfl⟩

def kickR (s : Fin 6) (k : Z2 × Z2) (a : Fin 2) : StR := fun i => if i = s ∧ a = 1 then k else 0

def roR (s : Fin 6) (a b : Fin 2) (x : StR) : Z2 × Z2 :=
  ((upd FR)^[3] ((upd FR)^[2] x + kickR 0 (1, 0) a + kickR 3 (1, 1) b)) s

/-- Counts of a wing's readout value in the cell `w` of the complete non-wing state (sites
1, 2, 4, 5) at time `tt`. -/
def cellR (tt : ℕ) (w : (Z2 × Z2) × (Z2 × Z2) × (Z2 × Z2) × (Z2 × Z2)) (s : Fin 6) (a b : Fin 2)
    (y : Z2 × Z2) : ℕ :=
  ((univ : Finset ((Z2 × Z2) × (Z2 × Z2))).filter fun p =>
      (let z := (upd FR)^[tt] (xR p); (z 1, z 2, z 4, z 5)) = w ∧ roR s a b (xR p) = y).card

def lawR (s : Fin 6) (a b : Fin 2) (y : Z2 × Z2) : ℕ :=
  ((univ : Finset ((Z2 × Z2) × (Z2 × Z2))).filter fun p => roR s a b (xR p) = y).card

theorem r4_law_ns :
    (∀ a y, lawR 0 a 0 y = lawR 0 a 1 y) ∧ (∀ b y, lawR 3 0 b y = lawR 3 1 b y) := by
  decide

def fR (y : Z2 × Z2) : ℤ := if y.1 = y.2 then 1 else -1

def corrR (a b : Fin 2) : ℤ := ∑ p : (Z2 × Z2) × (Z2 × Z2), fR (roR 0 a b (xR p)) * fR (roR 3 a b (xR p))

theorem r4_chsh : corrR 0 0 + corrR 0 1 + corrR 1 0 - corrR 1 1 = 48 := by
  decide

/-- The refinement by the complete non-wing state at `t'' = 1` signals. -/
theorem r4_refinement_signals : ∃ w a y, cellR 1 w 0 a 0 y ≠ cellR 1 w 0 a 1 y :=
  ⟨((1, 1), (0, 1), (0, 1), (0, 0)), 1, (1, 0), by decide⟩

end R4

end NLReach1060

#print axioms NLReach1060.pointMass_ns_iff
#print axioms NLReach1060.lrc_chsh_le_two
#print axioms NLReach1060.upd_bijective
#print axioms NLReach1060.gW_bijective
#print axioms NLReach1060.gW_nonaffine
#print axioms NLReach1060.tnl_counterexample
#print axioms NLReach1060.FR_nbrReading
#print axioms NLReach1060.nbR_irrefl
#print axioms NLReach1060.xR_law
#print axioms NLReach1060.r4_law_ns
#print axioms NLReach1060.r4_chsh
#print axioms NLReach1060.r4_refinement_signals
