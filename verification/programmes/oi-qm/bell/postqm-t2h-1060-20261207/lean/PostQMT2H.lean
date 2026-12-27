import PostQM

/-!
# OI-POSTQM-1060 T2-H: kernel statements

Kernel part of the unit plan `PLAN.md` in the parent directory (section 3). Imports stage 1's
`PostQM` (with NLREACH's `NLReach` and NPREP's `NPrep`), unchanged.

* `t2h_p1_bound` (fallback P1): a herald set that is a union of cosets of a subgroup `H₀` of the
  record, with the remote kicks' effects on each wing's complete readout reproduced by an initial
  perturbation in `K₀ ∩ ρ⁻¹ H₀`, gives `|S| ≤ 2` (hypotheses H1–H4).
* `t2h_stab_imp_ns` (T2H-S, ⇐, readout level): a readout law invariant under the translations
  `(p b + tA a, tB b + q a)` has NS-obs.
* `t2h_ns_imp_inv` (T2H-N, ⇒) and `t2h_inv_imp_ns` (T2H-N, ⇐): for the law uniform on `c + K₀`
  with herald `f ∘ ρ` and an additive readout `YA`, NS-obs of that wing under the remote shift is
  invariance under the shift of the herald's class counts modulo `N_A = YA (K₀ ⊓ ker ρ)`
  (`hCount_inv`: the herald-weighted readout law is `N_A`-invariant). With
  `YA = (regionRec F RA d).comp (leapIter F t)` and the shifts of `ro_split`, this is NS-obs of the
  native law.
* `t2h_general_ce`: hypotheses H1–H5 without H6 (additive `F` with zero diagonal, not translation
  invariant) reach CHSH 3 with NS-obs, computed from the update.
* `t2h_hyp_instance`: a two-value herald instance of H1–H6 with NS-obs, B's kick moving A's
  complete readout.

No premise of the framework is added or changed.
-/

namespace PostQMT2H1060

open Finset NLReach1060 NPrep1060 PostQM1060

set_option autoImplicit false

noncomputable section

open scoped Classical

section P1

variable {ι Q : Type} [AddCommGroup Q] [Fintype ι] [Fintype Q]
variable (F : (ι → Q) →+ (ι → Q)) (t d : ℕ) (K₀ : AddSubgroup (ι → Q × Q)) (c₀ : ι → Q × Q)
  (RA RB : Set ι) (κ μ : Fin 2 → ι → Q × Q)

/-- Fallback P1 (generalized certificate). Additive update (A5), initial law uniform on
`c₀ + K₀`, kick settings at `t`, complete readouts `d` steps later, a herald `f` of an additive
record `ρ` whose set `f⁻¹(true)` is a union of cosets of `H₀`. If each remote kick's effect on the
remote wing's complete readout equals the effect of an initial perturbation in `K₀ ∩ ρ⁻¹ H₀`,
then `|S| ≤ 2` for the herald-selected law. -/
theorem t2h_p1_bound {R : Type*} [AddCommGroup R] (ρ : (ι → Q × Q) →+ R) (H₀ : AddSubgroup R)
    (f : R → Bool) (hf : ∀ r, ∀ h ∈ H₀, f (r + h) = f r) (qA : (RA → Q × Q) → ℝ)
    (qB : (RB → Q × Q) → ℝ) (hqA : ∀ y, |qA y| ≤ 1) (hqB : ∀ y, |qB y| ≤ 1)
    (hA : ∃ m ∈ K₀ ⊓ H₀.comap ρ, regionRec F RA d (leapIter F t m) = regionRec F RA d (μ 1 - μ 0))
    (hB : ∃ n ∈ K₀ ⊓ H₀.comap ρ, regionRec F RB d (leapIter F t n) = regionRec F RB d (κ 1 - κ 0)) :
    let w : (ι → Q × Q) → ℝ := fun x => if f (ρ x) then 1 else 0
    |nCorr F t d K₀ c₀ RA RB κ μ w qA qB 0 0 + nCorr F t d K₀ c₀ RA RB κ μ w qA qB 0 1 +
      nCorr F t d K₀ c₀ RA RB κ μ w qA qB 1 0 - nCorr F t d K₀ c₀ RA RB κ μ w qA qB 1 1| ≤
      2 * ∑ k : K₀, w (c₀ + k) := by
  intro w
  have hsurj := (leap_bijective F).iterate t |>.2
  choose κ' hκ' using fun a => hsurj (κ a)
  choose μ' hμ' using fun b => hsurj (μ b)
  have LA : ∀ z, leapIter F t z = (leap ⇑F)^[t] z := fun _ => rfl
  obtain ⟨m, hm, hmY⟩ := hA
  obtain ⟨n, hn, hnY⟩ := hB
  have hA' : ∀ b, ∃ m ∈ K₀ ⊓ H₀.comap ρ, ((regionRec F RA d).comp (leapIter F t)) m =
      ((regionRec F RA d).comp (leapIter F t)) (μ' b - μ' 0) := by
    refine Fin.forall_fin_two.2 ⟨⟨0, zero_mem _, by simp⟩, ⟨m, hm, ?_⟩⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, hmY, map_sub (leapIter F t), LA (μ' 1),
      LA (μ' 0), hμ', hμ']
  have hB' : ∀ a, ∃ n ∈ K₀ ⊓ H₀.comap ρ, ((regionRec F RB d).comp (leapIter F t)) n =
      ((regionRec F RB d).comp (leapIter F t)) (κ' a - κ' 0) := by
    refine Fin.forall_fin_two.2 ⟨⟨0, zero_mem _, by simp⟩, ⟨n, hn, ?_⟩⟩
    rw [AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, hnY, map_sub (leapIter F t), LA (κ' 1),
      LA (κ' 0), hκ', hκ']
  have hc : ∀ a b, nCorr F t d K₀ c₀ RA RB κ μ w qA qB a b = corrW K₀ w ((regionRec F RA d).comp
      (leapIter F t)) ((regionRec F RB d).comp (leapIter F t)) qA qB c₀ (κ' a) (μ' b) := by
    intro a b
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [ro_eq F t d κ μ RA κ' μ' hκ' hμ', ro_eq F t d κ μ RB κ' μ' hκ' hμ',
      show c₀ + (k : ι → Q × Q) + κ' a + μ' b = c₀ + κ' a + μ' b + k by abel]
  simp only [hc]
  refine weighted_chsh_le_two K₀ (K₀ ⊓ H₀.comap ρ) inf_le_left w (fun x => ?_) (fun x m' hm' => ?_)
    _ _ qA qB hqA hqB c₀ κ' μ' hA' hB'
  · simp only [w]; split_ifs <;> norm_num
  · have : ρ m' ∈ H₀ := AddSubgroup.mem_comap.1 (AddSubgroup.mem_inf.1 hm').2
    simp only [w, map_add, hf _ _ this]

end P1

end

section StabNS

variable {YA YB : Type*} [AddCommGroup YA] [AddCommGroup YB] [Fintype YA] [Fintype YB]
  [DecidableEq YA] [DecidableEq YB]

/-- T2H-S, ⇐ (readout level): a law `ν` invariant under the translations
`(p b + tA a, tB b + q a)` has NS-obs: each wing's readout marginal at settings `(a, b)` does not
depend on the remote setting. -/
theorem t2h_stab_imp_ns (ν : YA × YB → ℝ) (p tA : Fin 2 → YA) (q tB : Fin 2 → YB)
    (hst : ∀ a b y, ν (y + (p b + tA a, tB b + q a)) = ν y) :
    (∀ z, ∑ y, ν y * (if y.1 + p 0 = z then 1 else 0) = ∑ y, ν y * (if y.1 + p 1 = z then 1 else 0)) ∧
    ∀ z, ∑ y, ν y * (if y.2 + q 0 = z then 1 else 0) = ∑ y, ν y * (if y.2 + q 1 = z then 1 else 0) := by
  have key : ∀ a b (g : YA × YB → ℝ), ∑ y, ν y * g (y.1 + p b, y.2 + q a) =
      ∑ y, ν y * g (y.1 - tA a, y.2 - tB b) := by
    intro a b g
    refine (Fintype.sum_equiv (Equiv.subRight (p b + tA a, tB b + q a)) _ _ fun y => ?_).symm
    simp only [Equiv.subRight_apply, Prod.fst_sub, Prod.snd_sub]
    have := hst a b (y - (p b + tA a, tB b + q a))
    rw [sub_add_cancel] at this
    rw [← this, show y.1 - (p b + tA a) + p b = y.1 - tA a by abel,
      show y.2 - (tB b + q a) + q a = y.2 - tB b by abel]
  refine ⟨fun z => ?_, fun z => ?_⟩
  · have h0 := key 0 0 fun u => if u.1 = z then 1 else 0
    have h1 := key 0 1 fun u => if u.1 = z then 1 else 0
    simp only at h0 h1
    rw [h0, h1]
  · have h0 := key 0 0 fun u => if u.2 = z then 1 else 0
    have h1 := key 1 0 fun u => if u.2 = z then 1 else 0
    simp only at h0 h1
    rw [h0, h1]

end StabNS

/-! ## T2H-N: NS-obs as invariance of the herald's class counts -/

section ClassNS

open scoped Classical

variable {X R Y : Type*} [AddCommGroup X] [Fintype X] [AddCommGroup R] [AddCommGroup Y]
variable (K₀ : AddSubgroup X) (ρ : X →+ R) (f : R → Bool) (YA : X →+ Y) (c : X)

/-- Herald-weighted count of the readout value `y` (the law uniform on `c + K₀`, herald `f ∘ ρ`). -/
noncomputable def hCount (y : Y) : ℕ :=
  (univ.filter fun k : K₀ => f (ρ (c + k)) = true ∧ YA (c + k) = y).card

/-- The herald-weighted readout law is invariant under `N_A = YA (K₀ ⊓ ker ρ)`. -/
theorem hCount_inv (n : X) (hn : n ∈ K₀ ⊓ ρ.ker) (y : Y) :
    hCount K₀ ρ f YA c (y + YA n) = hCount K₀ ρ f YA c y := by
  have hn0 : ρ n = 0 := (AddSubgroup.mem_inf.1 hn).2
  unfold hCount
  rw [Finset.card_filter, Finset.card_filter]
  refine (Fintype.sum_equiv (Equiv.addRight (⟨n, (AddSubgroup.mem_inf.1 hn).1⟩ : K₀)) _ _ ?_).symm
  intro k
  simp only [Equiv.coe_addRight, AddSubgroup.coe_add, ← add_assoc, map_add, hn0, add_zero,
    add_left_inj]

/-- Class count of `y`: the herald-weighted count summed over the class `y + N_A`, each element of
`K₀ ⊓ ker ρ` once. -/
noncomputable def classCount (y : Y) : ℕ :=
  ∑ n : (K₀ ⊓ ρ.ker : AddSubgroup X), hCount K₀ ρ f YA c (y + YA n)

theorem classCount_eq (y : Y) :
    classCount K₀ ρ f YA c y = Fintype.card (K₀ ⊓ ρ.ker : AddSubgroup X) * hCount K₀ ρ f YA c y := by
  unfold classCount
  rw [Finset.sum_congr rfl fun (n : (K₀ ⊓ ρ.ker : AddSubgroup X)) _ => hCount_inv K₀ ρ f YA c (n : X) n.2 y]
  simp

theorem shifted_count (s y : Y) :
    (univ.filter fun k : K₀ => f (ρ (c + k)) = true ∧ YA (c + k) + s = y).card =
      hCount K₀ ρ f YA c (y - s) := by
  unfold hCount
  congr 1
  ext k
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, eq_sub_iff_add_eq]

/-- T2H-N, ⇒: NS-obs of one wing (remote shift `s₁ - s₀`) gives invariance of its class counts. -/
theorem t2h_ns_imp_inv (s₀ s₁ : Y)
    (h : ∀ y, (univ.filter fun k : K₀ => f (ρ (c + k)) = true ∧ YA (c + k) + s₀ = y).card =
      (univ.filter fun k : K₀ => f (ρ (c + k)) = true ∧ YA (c + k) + s₁ = y).card) (y : Y) :
    classCount K₀ ρ f YA c (y + (s₁ - s₀)) = classCount K₀ ρ f YA c y := by
  rw [classCount_eq, classCount_eq]
  have := h (y + s₁)
  rw [shifted_count, shifted_count, show y + s₁ - s₀ = y + (s₁ - s₀) by abel, add_sub_cancel_right]
    at this
  rw [this]

/-- T2H-N, ⇐: invariance of the class counts under the remote shift gives NS-obs of that wing. -/
theorem t2h_inv_imp_ns (s₀ s₁ : Y)
    (h : ∀ y, classCount K₀ ρ f YA c (y + (s₁ - s₀)) = classCount K₀ ρ f YA c y) (y : Y) :
    (univ.filter fun k : K₀ => f (ρ (c + k)) = true ∧ YA (c + k) + s₀ = y).card =
      (univ.filter fun k : K₀ => f (ρ (c + k)) = true ∧ YA (c + k) + s₁ = y).card := by
  rw [shifted_count, shifted_count]
  have hpos : 0 < Fintype.card (K₀ ⊓ ρ.ker : AddSubgroup X) := Fintype.card_pos
  have := h (y - s₁)
  rw [classCount_eq, classCount_eq, show y - s₁ + (s₁ - s₀) = y - s₀ by abel] at this
  exact Nat.eq_of_mul_eq_mul_left hpos this

end ClassNS

/-! ## Countercontrol `t2h_general_ce`: H1–H5 without H6 reach CHSH 3 -/

section GeneralCE

abbrev Z4 := ZMod 4

/-- The coupling matrix (zero diagonal: no site reads its own value; not translation invariant). -/
def ceM (i j : Fin 4) : Z4 :=
  Matrix.vecCons (Matrix.vecCons 0 (Matrix.vecCons 2 (Matrix.vecCons 1 (Matrix.vecCons 1 Matrix.vecEmpty))))
    (Matrix.vecCons (Matrix.vecCons 2 (Matrix.vecCons 0 (Matrix.vecCons 3 (Matrix.vecCons 0 Matrix.vecEmpty))))
    (Matrix.vecCons (Matrix.vecCons 1 (Matrix.vecCons 2 (Matrix.vecCons 0 (Matrix.vecCons 1 Matrix.vecEmpty))))
    (Matrix.vecCons (Matrix.vecCons 0 (Matrix.vecCons 1 (Matrix.vecCons 1 (Matrix.vecCons 0 Matrix.vecEmpty))))
      Matrix.vecEmpty))) i j

/-- The additive update `F(c) = M c` (A5). -/
def ceF : (Fin 4 → Z4) →+ (Fin 4 → Z4) :=
  AddMonoidHom.mk' (fun c i => ceM i 0 * c 0 + ceM i 1 * c 1 + ceM i 2 * c 2 + ceM i 3 * c 3)
    fun c c' => by funext i; simp only [Pi.add_apply]; ring

/-- Pre-setting state: site 2 holds `v`, the other sites `0`; `K₀` is the pair of site 2 and
`c₀ = 0`, so the uniform law on `K₀` is parametrized by `v`. Kicks `(0, 1)` on the pairs of sites
0 (setting `a`) and 1 (setting `b`) at `t = 0`. -/
def ceInit (v : Z4 × Z4) (a b : Fin 2) : Fin 4 → Z4 × Z4 :=
  Pi.single (2 : Fin 4) v + (if a = 1 then Pi.single (0 : Fin 4) ((0, 1) : Z4 × Z4) else 0) +
    (if b = 1 then Pi.single (1 : Fin 4) ((0, 1) : Z4 × Z4) else 0)

/-- Complete readouts of sites 0 and 1, three steps after the kicks, from the update itself. -/
def ceRO (v : Z4 × Z4) (a b : Fin 2) : (Z4 × Z4) × (Z4 × Z4) :=
  (leapIter ceF 3 (ceInit v a b) 0, leapIter ceF 3 (ceInit v a b) 1)

/-- The herald set: values of site 2's pre-setting pair (record `regionRec ceF {2} 0`). -/
def ceH : Finset (Z4 × Z4) := {(0, 0), (0, 1), (1, 1), (1, 2)}

def ceFA (y : Z4 × Z4) : ℤ := if y = (2, 3) ∨ y = (3, 1) then -1 else 1
def ceFB (y : Z4 × Z4) : ℤ := if y = (1, 3) ∨ y = (2, 0) then -1 else 1

/-- Selects one of four values by the setting pair. -/
def cell {α : Type} (a b : Fin 2) (x00 x01 x10 x11 : α) : α :=
  if a = 0 then (if b = 0 then x00 else x01) else (if b = 0 then x10 else x11)

/-- The readout table on the herald set (checked against the update in `ce_table`). -/
def ceT (v : Z4 × Z4) (a b : Fin 2) : (Z4 × Z4) × (Z4 × Z4) :=
  if v = (0, 0) then cell a b ((0, 0), (0, 0)) ((3, 1), (1, 3)) ((0, 1), (3, 2)) ((3, 2), (0, 1))
  else if v = (0, 1) then cell a b ((3, 1), (2, 0)) ((2, 2), (3, 3)) ((3, 2), (1, 2)) ((2, 3), (2, 1))
  else if v = (1, 1) then cell a b ((2, 2), (3, 2)) ((1, 3), (0, 1)) ((2, 3), (2, 0)) ((1, 0), (3, 3))
  else if v = (1, 2) then cell a b ((1, 3), (1, 2)) ((0, 0), (2, 1)) ((1, 0), (0, 0)) ((0, 1), (1, 3))
  else ((0, 0), (0, 0))

theorem ce_table : ∀ v ∈ ceH, ∀ a b, ceRO v a b = ceT v a b := by decide +kernel

theorem ceT_props :
    (∀ a : Fin 2, ∀ y, (ceH.filter fun v => (ceT v a 0).1 = y).card =
      (ceH.filter fun v => (ceT v a 1).1 = y).card) ∧
    (∀ b : Fin 2, ∀ y, (ceH.filter fun v => (ceT v 0 b).2 = y).card =
      (ceH.filter fun v => (ceT v 1 b).2 = y).card) ∧
    (∑ v ∈ ceH, ceFA (ceT v 0 0).1 * ceFB (ceT v 0 0).2) + (∑ v ∈ ceH, ceFA (ceT v 0 1).1 * ceFB (ceT v 0 1).2) +
      (∑ v ∈ ceH, ceFA (ceT v 1 0).1 * ceFB (ceT v 1 0).2) - (∑ v ∈ ceH, ceFA (ceT v 1 1).1 * ceFB (ceT v 1 1).2) = 12 := by
  decide +kernel

/-- Correlator times `|H|`, fixed (setting-independent) outcome functions. -/
def ceE (a b : Fin 2) : ℤ := ∑ v ∈ ceH, ceFA (ceRO v a b).1 * ceFB (ceRO v a b).2

/-- `t2h_general_ce`: zero diagonal (ledger (xi), no own-site term), not translation invariant
(H6 fails), herald set not a coset, NS-obs of the herald-weighted complete readouts, and
CHSH = 3 (`12 / 4`) with fixed outcome functions into `{±1}`. -/
theorem t2h_general_ce :
    (∀ i, ceM i i = 0) ∧ ceM 0 1 ≠ ceM 1 2 ∧
    (∃ u ∈ ceH, ∃ v ∈ ceH, u + v - (0, 0) ∉ ceH) ∧
    (∀ a : Fin 2, ∀ y, (ceH.filter fun v => (ceRO v a 0).1 = y).card =
      (ceH.filter fun v => (ceRO v a 1).1 = y).card) ∧
    (∀ b : Fin 2, ∀ y, (ceH.filter fun v => (ceRO v 0 b).2 = y).card =
      (ceH.filter fun v => (ceRO v 1 b).2 = y).card) ∧
    ceE 0 0 + ceE 0 1 + ceE 1 0 - ceE 1 1 = 12 := by
  obtain ⟨h1, h2, h3⟩ := ceT_props
  have fA : ∀ a b y, (ceH.filter fun v => (ceRO v a b).1 = y) = ceH.filter fun v => (ceT v a b).1 = y :=
    fun a b y => Finset.filter_congr fun v hv => by rw [ce_table v hv]
  have fB : ∀ a b y, (ceH.filter fun v => (ceRO v a b).2 = y) = ceH.filter fun v => (ceT v a b).2 = y :=
    fun a b y => Finset.filter_congr fun v hv => by rw [ce_table v hv]
  refine ⟨by decide, by decide, ⟨(0, 1), by decide, (0, 1), by decide, by decide⟩,
    fun a y => ?_, fun b y => ?_, ?_⟩
  · rw [fA a 0 y, fA a 1 y]; exact h1 a y
  · rw [fB 0 b y, fB 1 b y]; exact h2 b y
  · have e : ∀ a b, ceE a b = ∑ v ∈ ceH, ceFA (ceT v a b).1 * ceFB (ceT v a b).2 :=
      fun a b => Finset.sum_congr rfl fun v hv => by rw [ce_table v hv]
    rw [e, e, e, e]; exact h3

end GeneralCE

/-! ## Instance `t2h_hyp_instance`: a two-value herald meeting H1–H6 with NS-obs -/

section HypInstance

/-- The stage-1 rule class (H6) on the ring `Z_4` of four sites: `F_i = α c_(i-1) + β c_(i+1)`
(translation invariant, no own-site term). -/
def ringF (α β : Z4) : (Fin 4 → Z4) →+ (Fin 4 → Z4) :=
  AddMonoidHom.mk' (fun c i => α * c (i - 1) + β * c (i + 1)) fun c c' => by
    funext i; simp only [Pi.add_apply]; ring

/-- Herald site 1; the other sites arranged at `0`; kicks `(0, 1)` on the pairs of the wings 0
(setting `a`) and 2 (setting `b`) at `t = 0`. -/
def hiInit (v : Z4 × Z4) (a b : Fin 2) : Fin 4 → Z4 × Z4 :=
  Pi.single (1 : Fin 4) v + (if a = 1 then Pi.single (0 : Fin 4) ((0, 1) : Z4 × Z4) else 0) +
    (if b = 1 then Pi.single (2 : Fin 4) ((0, 1) : Z4 × Z4) else 0)

/-- Complete readouts of the wings 0 and 2, two steps later, rule `α = β = 1`. -/
def hiRO (v : Z4 × Z4) (a b : Fin 2) : (Z4 × Z4) × (Z4 × Z4) :=
  (leapIter (ringF 1 1) 2 (hiInit v a b) 0, leapIter (ringF 1 1) 2 (hiInit v a b) 2)

def hiH : Finset (Z4 × Z4) := {(0, 0), (2, 0)}

def hiT (v : Z4 × Z4) (a b : Fin 2) : (Z4 × Z4) × (Z4 × Z4) :=
  if v = (0, 0) then cell a b ((0, 0), (0, 0)) ((0, 2), (0, 1)) ((0, 1), (0, 2)) ((0, 3), (0, 3))
  else if v = (2, 0) then cell a b ((0, 2), (0, 2)) ((0, 0), (0, 3)) ((0, 3), (0, 0)) ((0, 1), (0, 1))
  else ((0, 0), (0, 0))

theorem hi_table : ∀ v ∈ hiH, ∀ a b, hiRO v a b = hiT v a b := by decide +kernel

theorem hiT_props :
    (∀ a : Fin 2, ∀ y, (hiH.filter fun v => (hiT v a 0).1 = y).card =
      (hiH.filter fun v => (hiT v a 1).1 = y).card) ∧
    (∀ b : Fin 2, ∀ y, (hiH.filter fun v => (hiT v 0 b).2 = y).card =
      (hiH.filter fun v => (hiT v 1 b).2 = y).card) := by
  decide +kernel

/-- `t2h_hyp_instance`: the hypotheses H1–H6 with NS-obs hold at a two-value herald, and B's kick
moves A's complete readout (the remote shift is nonzero). -/
theorem t2h_hyp_instance :
    hiH.card = 2 ∧ (∃ v ∈ hiH, (hiRO v 0 0).1 ≠ (hiRO v 0 1).1) ∧
    (∀ a : Fin 2, ∀ y, (hiH.filter fun v => (hiRO v a 0).1 = y).card =
      (hiH.filter fun v => (hiRO v a 1).1 = y).card) ∧
    (∀ b : Fin 2, ∀ y, (hiH.filter fun v => (hiRO v 0 b).2 = y).card =
      (hiH.filter fun v => (hiRO v 1 b).2 = y).card) := by
  obtain ⟨h1, h2⟩ := hiT_props
  have fA : ∀ a b y, (hiH.filter fun v => (hiRO v a b).1 = y) = hiH.filter fun v => (hiT v a b).1 = y :=
    fun a b y => Finset.filter_congr fun v hv => by rw [hi_table v hv]
  have fB : ∀ a b y, (hiH.filter fun v => (hiRO v a b).2 = y) = hiH.filter fun v => (hiT v a b).2 = y :=
    fun a b y => Finset.filter_congr fun v hv => by rw [hi_table v hv]
  refine ⟨by decide, ⟨(0, 0), by decide, ?_⟩, fun a y => ?_, fun b y => ?_⟩
  · rw [hi_table _ (by decide), hi_table _ (by decide)]; decide
  · rw [fA a 0 y, fA a 1 y]; exact h1 a y
  · rw [fB 0 b y, fB 1 b y]; exact h2 b y

end HypInstance

end PostQMT2H1060

#print axioms PostQMT2H1060.t2h_p1_bound
#print axioms PostQMT2H1060.t2h_stab_imp_ns
#print axioms PostQMT2H1060.t2h_ns_imp_inv
#print axioms PostQMT2H1060.t2h_inv_imp_ns
#print axioms PostQMT2H1060.t2h_general_ce
#print axioms PostQMT2H1060.t2h_hyp_instance
