import NLReach
import NPrep

/-!
# OI-POSTQM-1060, stage 1: kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (section 3, T1 and T2). Imports
NLREACH's `NLReach` (`pointMass_ns_iff`, `lrc_chsh_le_two`, `upd_bijective`) and NPREP's `NPrep`
(`ns_iff`, `weighted_chsh_le_two`, `coset_chsh_le_two`, `leap`, `leapIter`, `regionRec`).

* T1 (robust no-signalling is locality): `rob_imp_local` (⇒), `local_imp_ns_all` (⇐),
  `rob_iff_local`, `rob_chsh_le_two`; sharp companion `admixture_sig`; instance `t1_instance`.
* T2 (pad transfer, readout level): `pad_local_model` (⇒, with `pad_witness`), `pad_local_imp_ns` (⇐),
  `pad_transfer_iff`, `pad_chsh_le_two`.
* T2, A5 composition: `a5_cell_bound` (any herald set, no-signalling in one cell of a
  record that refines the herald), `a5_single_herald_bound` (single-value herald under NS-obs),
  `herald_factors` (a non-wing herald at `t' ≤ t` factors through the non-wing history).
* T2-H certificate: `stab_local_chsh` (a law invariant under translations carrying the remote
  shifts is local for outcome functions that may depend on the local setting).

No premise of the framework is added or changed.
-/

namespace PostQM1060

open Finset NLReach1060 NPrep1060

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-! ## T1: robust no-signalling is locality -/

section T1

variable {Ω YA YB : Type*} [Fintype Ω] [DecidableEq Ω] [DecidableEq YA] [DecidableEq YB]

/-- Marginal of wing `A`'s complete readout under the weights `ν` at settings `(a, b)`; the
weights do not depend on the settings ((xiv)). -/
def margA (ν : Ω → ℝ) (yA : Ω → Fin 2 → Fin 2 → YA) (a b : Fin 2) (y : YA) : ℝ :=
  ∑ ω, ν ω * (if yA ω a b = y then 1 else 0)

def margB (ν : Ω → ℝ) (yB : Ω → Fin 2 → Fin 2 → YB) (a b : Fin 2) (y : YB) : ℝ :=
  ∑ ω, ν ω * (if yB ω a b = y then 1 else 0)

/-- NS-obs: neither wing's complete readout marginal depends on the remote setting. -/
def NSobs (ν : Ω → ℝ) (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB) : Prop :=
  (∀ a y, margA ν yA a 0 y = margA ν yA a 1 y) ∧ (∀ b y, margB ν yB 0 b y = margB ν yB 1 b y)

def IsLaw (ν : Ω → ℝ) : Prop := (∀ ω, 0 ≤ ν ω) ∧ ∑ ω, ν ω = 1

/-- ROB: no-signalling at every law on the support `Ω` within distance `ε` of `μ`. -/
def ROB (μ : Ω → ℝ) (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB) : Prop :=
  ∃ ε > 0, ∀ ν, IsLaw ν → (∀ ω, |ν ω - μ ω| < ε) → NSobs ν yA yB

/-- The state's response table is local. -/
def LocalTable (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB) (ω : Ω) : Prop :=
  (∀ a, yA ω a 0 = yA ω a 1) ∧ ∀ b, yB ω 0 b = yB ω 1 b

/-- Admixture of the point mass at `s` with weight `ε`. -/
def mix (ε : ℝ) (μ : Ω → ℝ) (s : Ω) : Ω → ℝ := fun ω => (1 - ε) * μ ω + ε * if ω = s then 1 else 0

theorem margA_mix (ε : ℝ) (μ : Ω → ℝ) (s : Ω) (yA : Ω → Fin 2 → Fin 2 → YA) (a b : Fin 2) (y : YA) :
    margA (mix ε μ s) yA a b y = (1 - ε) * margA μ yA a b y + ε * if yA s a b = y then 1 else 0 := by
  simp only [margA, mix, add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum, ite_mul,
    one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

theorem margB_mix (ε : ℝ) (μ : Ω → ℝ) (s : Ω) (yB : Ω → Fin 2 → Fin 2 → YB) (a b : Fin 2) (y : YB) :
    margB (mix ε μ s) yB a b y = (1 - ε) * margB μ yB a b y + ε * if yB s a b = y then 1 else 0 := by
  simp only [margB, mix, add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum, ite_mul,
    one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- Sharp companion: at a no-signalling law the admixture of `δ_s` with weight `ε` signals by
exactly `ε` times the point mass's signal, in every readout value. -/
theorem admixture_sig (ε : ℝ) (μ : Ω → ℝ) (s : Ω) (yA : Ω → Fin 2 → Fin 2 → YA)
    (yB : Ω → Fin 2 → Fin 2 → YB) (h : NSobs μ yA yB) :
    (∀ a y, margA (mix ε μ s) yA a 0 y - margA (mix ε μ s) yA a 1 y =
      ε * ((if yA s a 0 = y then 1 else 0) - if yA s a 1 = y then 1 else 0)) ∧
    ∀ b y, margB (mix ε μ s) yB 0 b y - margB (mix ε μ s) yB 1 b y =
      ε * ((if yB s 0 b = y then 1 else 0) - if yB s 1 b = y then 1 else 0) := by
  refine ⟨fun a y => ?_, fun b y => ?_⟩
  · rw [margA_mix, margA_mix, h.1 a y]; ring
  · rw [margB_mix, margB_mix, h.2 b y]; ring

/-- T1, ⇒ (linearity and P-3): robust no-signalling at a law forces a local table at every state
of the support. -/
theorem rob_imp_local (μ : Ω → ℝ) (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB)
    (hμ : IsLaw μ) (hR : ROB μ yA yB) (s : Ω) : LocalTable yA yB s := by
  obtain ⟨ε, hε, hN⟩ := hR
  have hle : ∀ ω, μ ω ≤ 1 := fun ω => hμ.2 ▸ Finset.single_le_sum (fun i _ => hμ.1 i) (mem_univ ω)
  set t := ε / (ε + 2) with ht
  have ht0 : 0 < t := div_pos hε (by linarith)
  have ht1 : t < ε := by rw [ht, div_lt_iff₀ (by linarith)]; nlinarith
  have ht2 : t ≤ 1 := by rw [ht, div_le_one (by linarith)]; linarith
  have hν : IsLaw (mix t μ s) := by
    refine ⟨fun ω => ?_, ?_⟩
    · have := hμ.1 ω
      simp only [mix]; split_ifs <;> nlinarith
    · simp only [mix, Finset.sum_add_distrib, ← Finset.mul_sum, hμ.2, Finset.sum_ite_eq',
        Finset.mem_univ, if_true]; ring
  have hd : ∀ ω, |mix t μ s ω - μ ω| < ε := by
    intro ω
    have h1 := hμ.1 ω; have h2 := hle ω
    have e : mix t μ s ω - μ ω = t * ((if ω = s then 1 else 0) - μ ω) := by simp only [mix]; ring
    rw [e, abs_mul, abs_of_pos ht0]
    have : |(if ω = s then (1 : ℝ) else 0) - μ ω| ≤ 1 := by
      rw [abs_le]; split_ifs <;> constructor <;> linarith
    nlinarith [abs_nonneg ((if ω = s then (1 : ℝ) else 0) - μ ω)]
  have hNμ := hN μ hμ (fun ω => by simp [hε])
  have hNν := hN _ hν hd
  have key := admixture_sig t μ s yA yB hNμ
  refine ⟨fun a => ?_, fun b => ?_⟩
  · refine (pointMass_ns_iff _ _).1 (funext fun y => ?_)
    have := (key.1 a y).symm
    rw [hNν.1 a y, sub_self] at this
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left ht0.ne')
  · refine (pointMass_ns_iff _ _).1 (funext fun y => ?_)
    have := (key.2 b y).symm
    rw [hNν.2 b y, sub_self] at this
    exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left ht0.ne')

/-- T1, ⇐: local tables at every state give no-signalling at every law on the support. -/
theorem local_imp_ns_all (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB)
    (hL : ∀ s, LocalTable yA yB s) (ν : Ω → ℝ) : NSobs ν yA yB :=
  ⟨fun a y => by simp only [margA, (hL _).1 a], fun b y => by simp only [margB, (hL _).2 b]⟩

theorem rob_iff_local (μ : Ω → ℝ) (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB)
    (hμ : IsLaw μ) : ROB μ yA yB ↔ ∀ s, LocalTable yA yB s :=
  ⟨fun h => rob_imp_local μ yA yB hμ h, fun h => ⟨1, one_pos, fun ν _ _ => local_imp_ns_all yA yB h ν⟩⟩

/-- T1, bound: under ROB every law on the support has |S| ≤ 2, for outcome functions into
[-1, 1] that may depend on the local setting. -/
theorem rob_chsh_le_two (μ : Ω → ℝ) (yA : Ω → Fin 2 → Fin 2 → YA) (yB : Ω → Fin 2 → Fin 2 → YB)
    (hμ : IsLaw μ) (hR : ROB μ yA yB) (ν : Ω → ℝ) (hν : IsLaw ν) (qA : Fin 2 → YA → ℝ)
    (qB : Fin 2 → YB → ℝ) (hqA : ∀ a y, |qA a y| ≤ 1) (hqB : ∀ b y, |qB b y| ≤ 1) :
    |(∑ l, ν l * (qA 0 (yA l 0 0) * qB 0 (yB l 0 0))) + (∑ l, ν l * (qA 0 (yA l 0 1) * qB 1 (yB l 0 1)))
      + (∑ l, ν l * (qA 1 (yA l 1 0) * qB 0 (yB l 1 0)))
      - (∑ l, ν l * (qA 1 (yA l 1 1) * qB 1 (yB l 1 1)))| ≤ 2 :=
  have hL := rob_imp_local μ yA yB hμ hR
  lrc_chsh_le_two ν hν.1 hν.2 yA yB (fun l => (hL l).1) (fun l => (hL l).2) qA qB hqA hqB

/-- Instance of T1's hypotheses: constant tables, uniform law on two states. -/
theorem t1_instance :
    IsLaw (fun _ : Fin 2 => (1 / 2 : ℝ)) ∧
      ROB (fun _ : Fin 2 => (1 / 2 : ℝ)) (fun ω (_ _ : Fin 2) => ω) (fun ω (_ _ : Fin 2) => ω) :=
  ⟨⟨fun _ => by norm_num, by simp⟩,
    (rob_iff_local _ _ _ ⟨fun _ => by norm_num, by simp⟩).2
      fun _ => ⟨fun _ => rfl, fun _ => rfl⟩⟩

end T1


/-! ## T2: pad transfer (coset law, kick settings, additive readouts) -/

noncomputable section

open scoped Classical

section T2

variable {X YA' YB' : Type*} [AddCommGroup X] [Fintype X] [AddCommGroup YA'] [AddCommGroup YB']

/-- NS-obs for the law uniform on `c + K`: wing readouts `YA (c + κ a + μ b + k)`. -/
def PadNS (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (c : X) (κ μ : Fin 2 → X) : Prop :=
  (∀ a y, margCount K YA (c + κ a + μ 0) y = margCount K YA (c + κ a + μ 1) y) ∧
    ∀ b y, margCount K YB (c + κ 0 + μ b) y = margCount K YB (c + κ 1 + μ b) y

/-- Bell-local in the complete readouts: the joint readout law at every setting pair is that of
local responses `A a k`, `B b k` under the same setting-independent law on `K`. -/
def PadLocal (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (c : X) (κ μ : Fin 2 → X) : Prop :=
  ∃ (A : Fin 2 → K → YA') (B : Fin 2 → K → YB'), ∀ a b (h : YA' → YB' → ℕ),
    ∑ k : K, h (YA (c + κ a + μ b + k)) (YB (c + κ a + μ b + k)) = ∑ k : K, h (A a k) (B b k)

theorem pad_witness (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (c : X) (κ μ : Fin 2 → X)
    (h : PadNS K YA YB c κ μ) :
    (∀ b, ∃ m ∈ K, YA m = YA (μ b - μ 0)) ∧ ∀ a, ∃ n ∈ K, YB n = YB (κ a - κ 0) := by
  refine ⟨Fin.forall_fin_two.2 ⟨⟨0, K.zero_mem, by simp⟩, ?_⟩,
    Fin.forall_fin_two.2 ⟨⟨0, K.zero_mem, by simp⟩, ?_⟩⟩
  · obtain ⟨m, hm, e⟩ := (ns_iff K YA (c + κ 0 + μ 1) (c + κ 0 + μ 0)).1 fun y => (h.1 0 y).symm
    exact ⟨m, hm, by rw [e]; congr 1; abel⟩
  · obtain ⟨n, hn, e⟩ := (ns_iff K YB (c + κ 1 + μ 0) (c + κ 0 + μ 0)).1 fun y => (h.2 0 y).symm
    exact ⟨n, hn, by rw [e]; congr 1; abel⟩

/-- The local model of the coset law (as `weighted_local_model`, at the level of complete readouts). -/
theorem pad_local_model (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (c : X) (κ μ : Fin 2 → X)
    (hA : ∀ b, ∃ m ∈ K, YA m = YA (μ b - μ 0)) (hB : ∀ a, ∃ n ∈ K, YB n = YB (κ a - κ 0)) :
    PadLocal K YA YB c κ μ := by
  choose m hmK hmY using hA
  choose n hnK hnY using hB
  refine ⟨fun a k => YA (c + κ 0 + μ 0 + k + (κ a - κ 0) - n a),
    fun b k => YB (c + κ 0 + μ 0 + k + (μ b - μ 0) - m b), fun a b h => ?_⟩
  refine Fintype.sum_equiv (Equiv.addRight (⟨n a + m b, K.add_mem (hnK a) (hmK b)⟩ : K)) _ _ ?_
  intro k
  simp only [Equiv.coe_addRight, AddSubgroup.coe_add]
  have eA : c + κ 0 + μ 0 + ((k : X) + (n a + m b)) + (κ a - κ 0) - n a =
      (c + κ a + μ b + k) + (m b - (μ b - μ 0)) := by abel
  have eB : c + κ 0 + μ 0 + ((k : X) + (n a + m b)) + (μ b - μ 0) - m b =
      (c + κ a + μ b + k) + (n a - (κ a - κ 0)) := by abel
  have zA : YA (m b - (μ b - μ 0)) = 0 := by rw [map_sub, hmY, sub_self]
  have zB : YB (n a - (κ a - κ 0)) = 0 := by rw [map_sub, hnY, sub_self]
  rw [eA, eB, map_add YA (c + κ a + μ b + k), zA, add_zero, map_add YB (c + κ a + μ b + k), zB,
    add_zero]

/-- T2, ⇐: a local model of the complete readouts gives NS-obs. -/
theorem pad_local_imp_ns (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (c : X)
    (κ μ : Fin 2 → X) (h : PadLocal K YA YB c κ μ) : PadNS K YA YB c κ μ := by
  obtain ⟨A, B, hE⟩ := h
  refine ⟨fun a y => ?_, fun b y => ?_⟩
  · simp only [margCount, Finset.card_filter]
    rw [hE a 0 fun u _ => if u = y then 1 else 0, hE a 1 fun u _ => if u = y then 1 else 0]
  · simp only [margCount, Finset.card_filter]
    rw [hE 0 b fun _ v => if v = y then 1 else 0, hE 1 b fun _ v => if v = y then 1 else 0]

/-- T2 (pad transfer): for a coset law with additive response to kicks, NS-obs iff Bell-local in
the complete readouts; no graph-distance hypothesis. -/
theorem pad_transfer_iff (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (c : X)
    (κ μ : Fin 2 → X) : PadNS K YA YB c κ μ ↔ PadLocal K YA YB c κ μ :=
  ⟨fun h => pad_local_model K YA YB c κ μ (pad_witness K YA YB c κ μ h).1
    (pad_witness K YA YB c κ μ h).2, pad_local_imp_ns K YA YB c κ μ⟩

theorem pad_chsh_le_two (K : AddSubgroup X) (YA : X →+ YA') (YB : X →+ YB') (qA : YA' → ℝ)
    (qB : YB' → ℝ) (hqA : ∀ y, |qA y| ≤ 1) (hqB : ∀ y, |qB y| ≤ 1) (c : X) (κ μ : Fin 2 → X)
    (h : PadNS K YA YB c κ μ) :
    |corrW K (fun _ => 1) YA YB qA qB c (κ 0) (μ 0) + corrW K (fun _ => 1) YA YB qA qB c (κ 0) (μ 1) +
        corrW K (fun _ => 1) YA YB qA qB c (κ 1) (μ 0) -
        corrW K (fun _ => 1) YA YB qA qB c (κ 1) (μ 1)| ≤ 2 * Fintype.card K :=
  coset_chsh_le_two K YA YB qA qB hqA hqB c κ μ (pad_witness K YA YB c κ μ h).1
    (pad_witness K YA YB c κ μ h).2

end T2

/-! ## T2: the A5 composition (ledger form (xiii) with additive `F`) -/

section A5

variable {ι Q : Type} [AddCommGroup Q] [Fintype ι] [Fintype Q]

/-- No-signalling in one cell of a record `hist` gives the witness in `K ⊓ ker hist`. -/
theorem cell_witness {H Y : Type*} [AddCommGroup H] [AddCommGroup Y] [DecidableEq H] [DecidableEq Y] (K : AddSubgroup (ι → Q × Q))
    (c : ι → Q × Q) (hist : (ι → Q × Q) →+ H) (G : (ι → Q × Q) →+ Y) (s₀ s₁ : Y) (k₁ : K)
    (h : ∀ y, (univ.filter fun k : K => hist (c + k) = hist (c + k₁) ∧ G (c + k) + s₀ = y).card =
      (univ.filter fun k : K => hist (c + k) = hist (c + k₁) ∧ G (c + k) + s₁ = y).card) :
    ∃ m ∈ K ⊓ hist.ker, G m = s₀ - s₁ := by
  have h0 : 0 < (univ.filter fun k : K =>
      hist (c + k) = hist (c + k₁) ∧ G (c + k) + s₀ = G (c + k₁) + s₀).card :=
    Finset.card_pos.2 ⟨k₁, by simp⟩
  rw [h] at h0
  obtain ⟨k₂, hk⟩ := Finset.card_pos.1 h0
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
  refine ⟨(k₂ : ι → Q × Q) - k₁, AddSubgroup.mem_inf.2 ⟨K.sub_mem k₂.2 k₁.2, ?_⟩, ?_⟩
  · rw [AddMonoidHom.mem_ker, show (k₂ : ι → Q × Q) - k₁ = (c + k₂) - (c + k₁) by abel, map_sub, hk.1,
      sub_self]
  · have e := hk.2
    rw [map_add, map_add, add_assoc, add_assoc] at e
    rw [map_sub, sub_eq_sub_iff_add_eq_add, add_left_cancel e, add_comm]

theorem leap_bijective (F : (ι → Q) →+ (ι → Q)) : Function.Bijective (leap ⇑F) := by
  have : leap ⇑F = upd (fun i c => F c i) := rfl
  rw [this]; exact upd_bijective _

/-- The complete readout of region `R`, `d` steps after kicks `κ a`, `μ b` added at time `t`. -/
def ro (F : (ι → Q) →+ (ι → Q)) (t d : ℕ) (R : Set ι) (κ μ : Fin 2 → ι → Q × Q) (x : ι → Q × Q)
    (a b : Fin 2) : R → Q × Q :=
  regionRec F R d (leapIter F t x + κ a + μ b)

/-- The complete non-wing history: region `N`'s states at times `0, …, t`. -/
def histRec (F : (ι → Q) →+ (ι → Q)) (N : Set ι) (t : ℕ) :
    (ι → Q × Q) →+ (Fin (t + 1) → N → Q × Q) :=
  AddMonoidHom.pi fun s : Fin (t + 1) => regionRec F N s

/-- A herald on region `P ⊆ N` at time `t' ≤ t` is a function of the history over `N`. -/
theorem herald_factors (F : (ι → Q) →+ (ι → Q)) (N P : Set ι) (hPN : P ⊆ N) (t t' : ℕ)
    (ht : t' ≤ t) : (histRec F N t).ker ≤ (regionRec F P t').ker := by
  intro x hx
  rw [AddMonoidHom.mem_ker] at hx ⊢
  funext i
  have := congrFun (congrFun hx ⟨t', Nat.lt_succ_of_le ht⟩) ⟨i.1, hPN i.2⟩
  simpa [histRec, regionRec_apply] using this

variable (F : (ι → Q) →+ (ι → Q)) (t d : ℕ) (K₀ : AddSubgroup (ι → Q × Q)) (c₀ : ι → Q × Q)
  (RA RB : Set ι) (κ μ : Fin 2 → ι → Q × Q)

/-- No-signalling of the complete readouts in the cell of `hist` containing `c₀ + k₁`. -/
def CellNS {H : Type*} [AddCommGroup H] (hist : (ι → Q × Q) →+ H) (k₁ : K₀) : Prop :=
  (∀ a y, (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧ ro F t d RA κ μ (c₀ + k) a 0 = y).card =
    (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧ ro F t d RA κ μ (c₀ + k) a 1 = y).card) ∧
  ∀ b y, (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧ ro F t d RB κ μ (c₀ + k) 0 b = y).card =
    (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧ ro F t d RB κ μ (c₀ + k) 1 b = y).card

/-- Native correlator (times the weight): initial law uniform on `c₀ + K₀`, herald weight `w`. -/
def nCorr (w : (ι → Q × Q) → ℝ) (qA : (RA → Q × Q) → ℝ) (qB : (RB → Q × Q) → ℝ) (a b : Fin 2) : ℝ :=
  ∑ k : K₀, w (c₀ + k) * (qA (ro F t d RA κ μ (c₀ + k) a b) * qB (ro F t d RB κ μ (c₀ + k) a b))

theorem ro_eq (R : Set ι) (κ' μ' : Fin 2 → ι → Q × Q) (hκ : ∀ a, leapIter F t (κ' a) = κ a)
    (hμ : ∀ b, leapIter F t (μ' b) = μ b) (x : ι → Q × Q) (a b : Fin 2) :
    ro F t d R κ μ x a b = ((regionRec F R d).comp (leapIter F t)) (x + κ' a + μ' b) := by
  simp only [ro, AddMonoidHom.comp_apply, map_add, hκ, hμ]

theorem ro_split (R : Set ι) (x : ι → Q × Q) (a b : Fin 2) :
    ro F t d R κ μ x a b = ((regionRec F R d).comp (leapIter F t)) x + (regionRec F R d (κ a) + regionRec F R d (μ b)) := by
  simp only [ro, AddMonoidHom.comp_apply, map_add, add_assoc]

/-- T2, A5 composition. Additive update (A5), initial law uniform on `c₀ + K₀`, kick settings at
`t`, complete readouts `d` steps later at any graph distance, a herald `f` of an additive record
`ρ`, and a record `hist` refining it. If the complete readouts do not signal in one `hist`-cell
of the coset (herald-selected or not), `|S| ≤ 2` for the herald-selected law, for every herald. -/
theorem a5_cell_bound {H R : Type*} [AddCommGroup H] [AddCommGroup R] (hist : (ι → Q × Q) →+ H)
    (ρ : (ι → Q × Q) →+ R) (href : hist.ker ≤ ρ.ker) (f : R → Bool) (qA : (RA → Q × Q) → ℝ)
    (qB : (RB → Q × Q) → ℝ) (hqA : ∀ y, |qA y| ≤ 1) (hqB : ∀ y, |qB y| ≤ 1) (k₁ : K₀)
    (hNS : CellNS F t d K₀ c₀ RA RB κ μ hist k₁) :
    let w : (ι → Q × Q) → ℝ := fun x => if f (ρ x) then 1 else 0
    |nCorr F t d K₀ c₀ RA RB κ μ w qA qB 0 0 + nCorr F t d K₀ c₀ RA RB κ μ w qA qB 0 1 +
      nCorr F t d K₀ c₀ RA RB κ μ w qA qB 1 0 - nCorr F t d K₀ c₀ RA RB κ μ w qA qB 1 1| ≤
      2 * ∑ k : K₀, w (c₀ + k) := by
  intro w
  have hsurj := (leap_bijective F).iterate t |>.2
  choose κ' hκ' using fun a => hsurj (κ a)
  choose μ' hμ' using fun b => hsurj (μ b)
  have LA : ∀ z, leapIter F t z = (leap ⇑F)^[t] z := fun _ => rfl
  have h1 : ∀ y, (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧
      ((regionRec F RA d).comp (leapIter F t)) (c₀ + k) +
        (regionRec F RA d (κ 0) + regionRec F RA d (μ 0)) = y).card =
      (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧
      ((regionRec F RA d).comp (leapIter F t)) (c₀ + k) +
        (regionRec F RA d (κ 0) + regionRec F RA d (μ 1)) = y).card := fun y => by
    have := hNS.1 0 y; simp only [ro_split] at this; exact this
  have h2 : ∀ y, (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧
      ((regionRec F RB d).comp (leapIter F t)) (c₀ + k) +
        (regionRec F RB d (κ 0) + regionRec F RB d (μ 0)) = y).card =
      (univ.filter fun k : K₀ => hist (c₀ + k) = hist (c₀ + k₁) ∧
      ((regionRec F RB d).comp (leapIter F t)) (c₀ + k) +
        (regionRec F RB d (κ 1) + regionRec F RB d (μ 0)) = y).card := fun y => by
    have := hNS.2 0 y; simp only [ro_split] at this; exact this
  obtain ⟨m, hm, hmY⟩ := cell_witness K₀ c₀ hist ((regionRec F RA d).comp (leapIter F t))
    (regionRec F RA d (κ 0) + regionRec F RA d (μ 0)) (regionRec F RA d (κ 0) + regionRec F RA d (μ 1)) k₁ h1
  obtain ⟨n, hn, hnY⟩ := cell_witness K₀ c₀ hist ((regionRec F RB d).comp (leapIter F t))
    (regionRec F RB d (κ 0) + regionRec F RB d (μ 0)) (regionRec F RB d (κ 1) + regionRec F RB d (μ 0)) k₁ h2
  have hA : ∀ b, ∃ m ∈ K₀ ⊓ hist.ker, ((regionRec F RA d).comp (leapIter F t)) m =
      ((regionRec F RA d).comp (leapIter F t)) (μ' b - μ' 0) := by
    refine Fin.forall_fin_two.2 ⟨⟨0, zero_mem _, by simp⟩, ⟨-m, neg_mem hm, ?_⟩⟩
    rw [map_neg, hmY, map_sub]
    simp only [AddMonoidHom.comp_apply, LA, hμ']
    abel
  have hB : ∀ a, ∃ n ∈ K₀ ⊓ hist.ker, ((regionRec F RB d).comp (leapIter F t)) n =
      ((regionRec F RB d).comp (leapIter F t)) (κ' a - κ' 0) := by
    refine Fin.forall_fin_two.2 ⟨⟨0, zero_mem _, by simp⟩, ⟨-n, neg_mem hn, ?_⟩⟩
    rw [map_neg, hnY, map_sub]
    simp only [AddMonoidHom.comp_apply, LA, hκ']
    abel
  have hc : ∀ a b, nCorr F t d K₀ c₀ RA RB κ μ w qA qB a b = corrW K₀ w ((regionRec F RA d).comp (leapIter F t))
      ((regionRec F RB d).comp (leapIter F t)) qA qB c₀ (κ' a) (μ' b) := by
    intro a b
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [ro_eq F t d κ μ RA κ' μ' hκ' hμ', ro_eq F t d κ μ RB κ' μ' hκ' hμ',
      show c₀ + (k : ι → Q × Q) + κ' a + μ' b = c₀ + κ' a + μ' b + k by abel]
  simp only [hc]
  refine weighted_chsh_le_two K₀ (K₀ ⊓ hist.ker) inf_le_left w (fun x => ?_) (fun x m' hm' => ?_)
    _ _ qA qB hqA hqB c₀ κ' μ' hA hB
  · simp only [w]; split_ifs <;> norm_num
  · have : ρ m' = 0 := href (AddSubgroup.mem_inf.1 hm').2
    simp only [w, map_add, this, add_zero]


/-- T2, single-value herald under NS-obs: the herald-selected law is one `ρ`-cell, and its NS-obs
is the hypothesis of `a5_cell_bound` with `hist = ρ`. -/
theorem a5_single_herald_bound {R : Type*} [AddCommGroup R] [DecidableEq R] (ρ : (ι → Q × Q) →+ R)
    (r₀ : R) (k₁ : K₀) (hk₁ : ρ (c₀ + k₁) = r₀) (qA : (RA → Q × Q) → ℝ) (qB : (RB → Q × Q) → ℝ)
    (hqA : ∀ y, |qA y| ≤ 1) (hqB : ∀ y, |qB y| ≤ 1)
    (hNS : (∀ a y, (univ.filter fun k : K₀ => ρ (c₀ + k) = r₀ ∧ ro F t d RA κ μ (c₀ + k) a 0 = y).card =
        (univ.filter fun k : K₀ => ρ (c₀ + k) = r₀ ∧ ro F t d RA κ μ (c₀ + k) a 1 = y).card) ∧
      ∀ b y, (univ.filter fun k : K₀ => ρ (c₀ + k) = r₀ ∧ ro F t d RB κ μ (c₀ + k) 0 b = y).card =
        (univ.filter fun k : K₀ => ρ (c₀ + k) = r₀ ∧ ro F t d RB κ μ (c₀ + k) 1 b = y).card) :
    let w : (ι → Q × Q) → ℝ := fun x => if decide (ρ x = r₀) then 1 else 0
    |nCorr F t d K₀ c₀ RA RB κ μ w qA qB 0 0 + nCorr F t d K₀ c₀ RA RB κ μ w qA qB 0 1 +
      nCorr F t d K₀ c₀ RA RB κ μ w qA qB 1 0 - nCorr F t d K₀ c₀ RA RB κ μ w qA qB 1 1| ≤
      2 * ∑ k : K₀, w (c₀ + k) := by
  have h : CellNS F t d K₀ c₀ RA RB κ μ ρ k₁ := by unfold CellNS; simp only [hk₁]; exact hNS
  exact a5_cell_bound F t d K₀ c₀ RA RB κ μ ρ ρ le_rfl (fun r => decide (r = r₀)) qA qB hqA hqB k₁ h

end A5

end


/-! ## T2-H certificate: translation-invariant readout laws -/

section Stab

variable {YA YB : Type*} [AddCommGroup YA] [AddCommGroup YB] [Fintype YA] [Fintype YB]

/-- A readout law `ν` with remote shifts `p b` (on `A`) and `q a` (on `B`), invariant under the
translations `(p b + tA a, tB b + q a)`, is local: |S| ≤ 2 for outcome functions into [-1, 1] that
may depend on the local setting (local shifts are absorbed by them). -/
theorem stab_local_chsh (ν : YA × YB → ℝ) (h0 : ∀ y, 0 ≤ ν y) (h1 : ∑ y, ν y = 1)
    (p tA : Fin 2 → YA) (q tB : Fin 2 → YB) (hst : ∀ a b y, ν (y + (p b + tA a, tB b + q a)) = ν y)
    (qA : Fin 2 → YA → ℝ) (qB : Fin 2 → YB → ℝ) (hqA : ∀ a y, |qA a y| ≤ 1)
    (hqB : ∀ b y, |qB b y| ≤ 1) :
    let E := fun a b => ∑ y, ν y * (qA a (y.1 + p b) * qB b (y.2 + q a))
    |E 0 0 + E 0 1 + E 1 0 - E 1 1| ≤ 2 := by
  intro E
  have hE : ∀ a b, E a b = ∑ y, ν y * (qA a (y.1 - tA a) * qB b (y.2 - tB b)) := by
    intro a b
    refine (Fintype.sum_equiv (Equiv.subRight (p b + tA a, tB b + q a)) _ _ fun y => ?_).symm
    simp only [Equiv.subRight_apply, Prod.fst_sub, Prod.snd_sub]
    have := hst a b (y - (p b + tA a, tB b + q a))
    rw [sub_add_cancel] at this
    rw [← this, show y.1 - (p b + tA a) + p b = y.1 - tA a by abel,
      show y.2 - (tB b + q a) + q a = y.2 - tB b by abel]
  simp only [hE]
  exact lrc_chsh_le_two ν h0 h1 (fun l a _ => l.1 - tA a) (fun l _ b => l.2 - tB b)
    (fun _ _ => rfl) (fun _ _ => rfl) qA qB hqA hqB

end Stab

end PostQM1060

#print axioms PostQM1060.admixture_sig
#print axioms PostQM1060.rob_imp_local
#print axioms PostQM1060.local_imp_ns_all
#print axioms PostQM1060.rob_iff_local
#print axioms PostQM1060.rob_chsh_le_two
#print axioms PostQM1060.t1_instance
#print axioms PostQM1060.pad_local_model
#print axioms PostQM1060.pad_local_imp_ns
#print axioms PostQM1060.pad_transfer_iff
#print axioms PostQM1060.pad_chsh_le_two
#print axioms PostQM1060.herald_factors
#print axioms PostQM1060.a5_cell_bound
#print axioms PostQM1060.a5_single_herald_bound
#print axioms PostQM1060.stab_local_chsh
