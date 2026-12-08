/-
  CTRL-COH-2 (#865): non-affine native rules and approximate continuity.

  Kernel statements in the order fixed by the plan (§2): the support lemma, E0, T-B (i)-(ii),
  the translation identity of §1 and the conjugation identities, the primitivity sub-lemma (both
  directions, separately), and the T-D step lemma (controlled-flip commutator). The derivations
  not formalized here are listed in RESULT.md.
-/
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.Perm.Cycle.Type
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Abel

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

namespace OIBridge.CtrlCoh2

open Finset Equiv

/-! ## T-D (i). Support lemma -/

section Support

variable {α : Type*}

/-- The set of points a permutation moves. -/
def mov (g : Perm α) : Set α := {x | g x ≠ x}

/-- `Mov([a, b]) ⊆ (Mov a ∪ b·Mov a) ∩ (Mov b ∪ a·Mov b)`, with `[a, b] = a b a⁻¹ b⁻¹`. -/
theorem mov_commutator_subset (a b : Perm α) :
    mov (a * b * a⁻¹ * b⁻¹) ⊆ (mov a ∪ b '' mov a) ∩ (mov b ∪ a '' mov b) := by
  intro x hx
  simp only [mov, Set.mem_ofPred_eq, Perm.coe_mul, Function.comp_apply] at hx
  refine ⟨?_, ?_⟩
  · by_contra h
    simp only [Set.mem_union, Set.mem_image, mov, Set.mem_ofPred_eq, not_or, not_exists,
      not_and, not_not] at h
    obtain ⟨h1, h2⟩ := h
    have h3 : a (b⁻¹ x) = b⁻¹ x := by
      by_contra h4
      exact h2 _ h4 (by simp)
    have h5 : a⁻¹ (b⁻¹ x) = b⁻¹ x := by
      rw [Perm.inv_eq_iff_eq]; exact h3.symm
    apply hx
    rw [h5]; simp [h1]
  · by_contra h
    simp only [Set.mem_union, Set.mem_image, mov, Set.mem_ofPred_eq, not_or, not_exists,
      not_and, not_not] at h
    obtain ⟨h1, h2⟩ := h
    have h3 : b (a⁻¹ x) = a⁻¹ x := by
      by_contra h4
      exact h2 _ h4 (by simp)
    have h6 : b⁻¹ x = x := by rw [Perm.inv_eq_iff_eq]; exact h1.symm
    apply hx
    rw [h6, h3]; simp

end Support

/-! ## E0 and T-B. Points leaving their fibre -/

section Fibres

variable {X Y : Type*} [Fintype X] [DecidableEq X] [DecidableEq Y] (cg : X → Y)

/-- The fibre `F_y` of the coarse map. -/
def fibre (y : Y) : Finset X := {x | cg x = y}

/-- The number of points of `F_y` that `σ` sends out of `F_y`. Under fibre-uniform (H-res)
preparations, `d₀(σ, id) = max_y leave σ y / |F_y|`, and the coarse operation of `σ` is the
identity exactly when every `leave σ y` is `0`. -/
def leave (σ : Perm X) (y : Y) : ℕ := #{x ∈ fibre cg y | cg (σ x) ≠ y}

theorem leave_pos_iff (σ : Perm X) : (∃ y, 0 < leave cg σ y) ↔ ∃ x, cg (σ x) ≠ cg x := by
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨x, hx⟩ := Finset.card_pos.mp hy
    simp only [fibre, Finset.mem_filter, Finset.mem_univ, true_and] at hx
    exact ⟨x, by rw [hx.1]; exact hx.2⟩
  · rintro ⟨x, hx⟩
    refine ⟨cg x, Finset.card_pos.mpr ⟨x, ?_⟩⟩
    simp [fibre, hx]

variable {cg}

/-- The 3-cycle `a ↦ b ↦ c ↦ a` with `a` in one fibre and `b, c` in another sends exactly one
point out of each of the two fibres and none out of any other fibre. -/
theorem leave_threeCycle_le_one {a b c : X} (hab : cg a ≠ cg b) (hbc : b ≠ c)
    (hcb : cg c = cg b) (y : Y) : leave cg (swap a c * swap a b) y ≤ 1 := by
  have ha_b : a ≠ b := fun h => hab (by rw [h])
  have ha_c : a ≠ c := fun h => hab (by rw [h, hcb])
  rw [leave, Finset.card_le_one]
  intro u hu v hv
  simp only [fibre, Finset.mem_filter, Finset.mem_univ, true_and] at hu hv
  have key : ∀ w, cg w = y → cg ((swap a c * swap a b) w) ≠ y → w = a ∨ w = c := by
    intro w hw hne
    by_cases h1 : w = a
    · exact Or.inl h1
    by_cases h2 : w = c
    · exact Or.inr h2
    exfalso
    by_cases h3 : w = b
    · subst h3
      apply hne
      simp [Perm.coe_mul, swap_apply_right, swap_apply_left, ← hw, hcb]
    · apply hne
      rw [Perm.coe_mul, Function.comp_apply, swap_apply_of_ne_of_ne h1 h3,
        swap_apply_of_ne_of_ne h1 h2, hw]
  rcases key u hu.1 hu.2 with rfl | rfl <;> rcases key v hv.1 hv.2 with rfl | rfl
  · rfl
  · exact absurd (hu.1.trans hv.1.symm) (by rw [hcb]; exact hab)
  · exact absurd (hv.1.trans hu.1.symm) (by rw [hcb]; exact hab)
  · rfl

theorem leave_threeCycle_pos {a b c : X} (hab : cg a ≠ cg b) (hbc : b ≠ c) :
    0 < leave cg (swap a c * swap a b) (cg a) := by
  have ha_b : a ≠ b := fun h => hab (by rw [h])
  refine Finset.card_pos.mpr ⟨a, Finset.mem_filter.mpr ⟨by simp [fibre], ?_⟩⟩
  rw [Perm.coe_mul, Function.comp_apply, swap_apply_left,
    swap_apply_of_ne_of_ne (Ne.symm ha_b) hbc]
  exact Ne.symm hab

theorem threeCycle_mem_alt {a b c : X} (hab : cg a ≠ cg b) (hbc : b ≠ c) (hcb : cg c = cg b) :
    swap a c * swap a b ∈ alternatingGroup X := by
  have ha_b : a ≠ b := fun h => hab (by rw [h])
  have ha_c : a ≠ c := fun h => hab (by rw [h, hcb])
  exact (Perm.isThreeCycle_swap_mul_swap_same ha_c ha_b hbc.symm).mem_alternatingGroup

/-- **E0** (one direction). If every coarse-nontrivial element of `G` moves a fraction at least
`κ` of some fibre (`δ ≥ κ`), and every fibre has more than `1/κ` points, then `G` contains no
permutation that sends at most one point out of each fibre and some point out of some fibre; in
particular not the 3-cycle above, so `G` does not contain the alternating group. -/
theorem e0_not_mem (G : Subgroup (Perm X)) (κ : ℚ)
    (hδ : ∀ σ ∈ G, (∃ y, 0 < leave cg σ y) → ∃ y, κ * #(fibre cg y) ≤ leave cg σ y)
    (hsize : ∀ y, 1 < κ * #(fibre cg y)) (σ : Perm X)
    (hle : ∀ y, leave cg σ y ≤ 1) (hpos : ∃ y, 0 < leave cg σ y) : σ ∉ G := by
  intro hσ
  obtain ⟨y, hy⟩ := hδ σ hσ hpos
  have h1 : (leave cg σ y : ℚ) ≤ 1 := by exact_mod_cast hle y
  linarith [hsize y]

theorem e0_not_alt (G : Subgroup (Perm X)) (κ : ℚ)
    (hδ : ∀ σ ∈ G, (∃ y, 0 < leave cg σ y) → ∃ y, κ * #(fibre cg y) ≤ leave cg σ y)
    (hsize : ∀ y, 1 < κ * #(fibre cg y)) {a b c : X} (hab : cg a ≠ cg b) (hbc : b ≠ c)
    (hcb : cg c = cg b) : ¬ alternatingGroup X ≤ G := by
  intro hle
  exact e0_not_mem G κ hδ hsize _ (leave_threeCycle_le_one hab hbc hcb)
    ⟨_, leave_threeCycle_pos hab hbc⟩ (hle (threeCycle_mem_alt hab hbc hcb))

/-- **T-B (i)**. If `Alt(X) ≤ G` and two fibres exist, one with two points, then `G` has a
coarse-nontrivial element that sends at most one point out of each fibre; hence
`δ ≤ max_y 1/|F_y|`. -/
theorem tb_one (G : Subgroup (Perm X)) (hG : alternatingGroup X ≤ G) {a b c : X}
    (hab : cg a ≠ cg b) (hbc : b ≠ c) (hcb : cg c = cg b) :
    ∃ σ ∈ G, (∃ y, 0 < leave cg σ y) ∧ ∀ y, leave cg σ y ≤ 1 :=
  ⟨_, hG (threeCycle_mem_alt hab hbc hcb), ⟨_, leave_threeCycle_pos hab hbc⟩,
    leave_threeCycle_le_one hab hbc hcb⟩

/-- The transport count `N_σ[y', y] = |σ(F_y) ∩ F_{y'}|` (as in CTRL-COH). -/
def tcount (σ : Perm X) (y' y : Y) : ℕ := #{x ∈ fibre cg y | cg (σ x) = y'}

theorem swap_fibre {x x' : X} (h : cg x = cg x') (z : X) : cg (swap x x' z) = cg z := by
  by_cases h1 : z = x
  · subst h1; simp [h]
  by_cases h2 : z = x'
  · subst h2; simp [h]
  rw [swap_apply_of_ne_of_ne h1 h2]

theorem tcount_mul_swap (σ : Perm X) {x x' : X} (h : cg x = cg x') :
    tcount (cg := cg) (σ * swap x x') = tcount (cg := cg) σ := by
  funext y' y
  unfold tcount
  apply Finset.card_nbij' (fun z => swap x x' z) (fun z => swap x x' z)
  · intro z hz
    rw [Finset.mem_coe, Finset.mem_filter] at hz ⊢
    simp only [fibre, Finset.mem_filter, Finset.mem_univ, true_and, Perm.coe_mul,
      Function.comp_apply] at hz ⊢
    exact ⟨by rw [swap_fibre h]; exact hz.1, hz.2⟩
  · intro z hz
    rw [Finset.mem_coe, Finset.mem_filter] at hz ⊢
    simp only [fibre, Finset.mem_filter, Finset.mem_univ, true_and, Perm.coe_mul,
      Function.comp_apply, swap_apply_self] at hz ⊢
    exact ⟨by rw [swap_fibre h]; exact hz.1, hz.2⟩
  · intro z _; simp
  · intro z _; simp

/-- **T-B (ii)**, parity step. If some fibre has two distinct points, every transport count of a
permutation is the transport count of an even permutation. With the converse of E1 (CTRL-COH,
paper), every lattice point of the transport polytope is `A_σ` for some `σ ∈ Alt(X)`. -/
theorem exists_alt_same_tcount (σ : Perm X) {x x' : X} (hne : x ≠ x') (h : cg x = cg x') :
    ∃ τ ∈ alternatingGroup X, tcount (cg := cg) τ = tcount (cg := cg) σ := by
  rcases Int.units_eq_one_or (Perm.sign σ) with hs | hs
  · exact ⟨σ, Perm.mem_alternatingGroup.mpr hs, rfl⟩
  · refine ⟨σ * swap x x', ?_, tcount_mul_swap σ h⟩
    rw [Perm.mem_alternatingGroup, Perm.sign_mul, hs, Perm.sign_swap hne]
    rfl

end Fibres

/-! ## §1 translation identity and conjugation identities (second-order rules) -/

section SecondOrder

variable {V : Type*} [AddCommGroup V] (F : V → V)

/-- One native step `(x(t-1), x(t)) ↦ (x(t), F(x(t)) - x(t-1))`. -/
def step (s : V × V) : V × V := (s.2, F s.2 - s.1)

/-- Its inverse. -/
def stepInv (s : V × V) : V × V := (F s.1 - s.2, s.1)

theorem stepInv_step (s : V × V) : stepInv F (step F s) = s := by
  simp [step, stepInv]

theorem step_stepInv (s : V × V) : step F (stepInv F s) = s := by
  simp [step, stepInv]

/-- A current-layer map controlled by the previous layer, `c ↦ c + f(p)`. -/
def cmap (f : V → V) (s : V × V) : V × V := (s.1, s.2 + f s.1)

/-- A previous-layer map controlled by the current layer, `p ↦ p + g(c)`. -/
def pmap (g : V → V) (s : V × V) : V × V := (s.1 + g s.2, s.2)

/-- A current-layer map controlled by the current layer, `c ↦ c + h(c)`. -/
def smap (h : V → V) (s : V × V) : V × V := (s.1, s.2 + h s.2)

/-- `φ⁻¹ ∘ C[f] ∘ φ = P[-f]`. -/
theorem conj_cmap (f : V → V) (s : V × V) :
    stepInv F (cmap f (step F s)) = pmap (fun v => - f v) s := by
  simp only [step, stepInv, cmap, pmap]
  ext <;> simp; abel

/-- The translation identity of plan §1: `φ⁻¹ ∘ τ^c_d ∘ φ = τ^p_{-d}`. -/
theorem translation_identity (d : V) (s : V × V) :
    stepInv F (cmap (fun _ => d) (step F s)) = (s.1 - d, s.2) := by
  rw [conj_cmap]; simp [pmap, sub_eq_add_neg]

/-- `φ ∘ S[h] ∘ φ⁻¹ : (p, c) ↦ (p + h(p), c + F(p + h(p)) - F(p))`. -/
theorem conj_smap (h : V → V) (s : V × V) :
    step F (smap h (stepInv F s)) = (s.1 + h s.1, s.2 + (F (s.1 + h s.1) - F s.1)) := by
  simp only [step, stepInv, smap]
  ext <;> simp; abel

end SecondOrder

/-! ## T-C sub-lemma. Blocks of a group containing the translations -/

section Primitivity

variable {V : Type*} [AddCommGroup V]

/-- A block for a set `G` of permutations: each image is the block or disjoint from it. -/
def IsBlk (G : Set (Perm V)) (B : Set V) : Prop :=
  ∀ g ∈ G, g '' B = B ∨ Disjoint (g '' B) B

/-- The coset partition of `U` is preserved by `g`. -/
def PreservesCosets (g : Perm V) (U : AddSubgroup V) : Prop :=
  ∀ x u, u ∈ U → g (x + u) - g x ∈ U

/-- (→) For a group containing every translation, a block containing `0` is an additive
subgroup. -/
theorem block_isSubgroup (G : Subgroup (Perm V)) (hT : ∀ d : V, Equiv.addLeft d ∈ G)
    {B : Set V} (hB : IsBlk (G : Set (Perm V)) B) (h0 : (0 : V) ∈ B) :
    ∃ U : AddSubgroup V, (U : Set V) = B := by
  have hshift : ∀ b ∈ B, (Equiv.addLeft b) '' B = B := by
    intro b hb
    rcases hB _ (hT b) with h | h
    · exact h
    · exfalso
      exact Set.disjoint_left.mp h ⟨0, h0, by simp⟩ hb
  refine ⟨{ carrier := B, zero_mem' := h0, add_mem' := ?_, neg_mem' := ?_ }, rfl⟩
  · intro a b ha hb
    have : a + b ∈ (Equiv.addLeft a) '' B := ⟨b, hb, rfl⟩
    rwa [hshift a ha] at this
  · intro a ha
    rcases hB _ (hT (-a)) with h | h
    · have : -a + a ∈ (Equiv.addLeft (-a)) '' B := ⟨a, ha, rfl⟩
      rw [h] at this
      have h' : -a + 0 ∈ (Equiv.addLeft (-a)) '' B := ⟨0, h0, rfl⟩
      rw [h] at h'
      simpa using h'
    · exfalso
      exact Set.disjoint_left.mp h ⟨a, ha, by simp⟩ h0

/-- (→, system form) For a group containing every translation, the block system of a block
`U` (a subgroup) is its coset partition, and every element of `G` preserves it. -/
theorem block_preservesCosets (G : Subgroup (Perm V)) (hT : ∀ d : V, Equiv.addLeft d ∈ G)
    (U : AddSubgroup V) (hB : IsBlk (G : Set (Perm V)) U) (g : Perm V) (hg : g ∈ G) :
    PreservesCosets g U := by
  intro x u hu
  -- h = τ_{-g x} ∘ g ∘ τ_x lies in G and fixes 0, so it maps U onto U
  set h : Perm V := Equiv.addLeft (-g x) * g * Equiv.addLeft x with hh
  have hG : h ∈ G := G.mul_mem (G.mul_mem (hT _) hg) (hT _)
  have h0 : h 0 = 0 := by simp [hh]
  rcases hB h hG with he | he
  · have : h u ∈ h '' (U : Set V) := ⟨u, hu, rfl⟩
    rw [he] at this
    simpa [hh, add_comm, sub_eq_add_neg] using this
  · exfalso
    exact Set.disjoint_left.mp he ⟨0, U.zero_mem, h0⟩ U.zero_mem

/-- (←) If every element of the group `G` preserves the coset partition of `U`, then `U` is a
block. -/
theorem cosets_isBlock (G : Subgroup (Perm V)) (U : AddSubgroup V)
    (hP : ∀ g ∈ G, PreservesCosets g U) : IsBlk (G : Set (Perm V)) (U : Set V) := by
  intro g hg
  by_cases h : g 0 ∈ U
  · left
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      have h1 := hP g hg 0 u hu
      simp only [zero_add] at h1
      simpa using U.add_mem h1 h
    · intro hz
      have hgi : g⁻¹ ∈ G := G.inv_mem hg
      have h2 := hP g⁻¹ hgi (g 0) (z - g 0) (U.sub_mem hz h)
      simp only [add_sub_cancel] at h2
      rw [show g⁻¹ (g 0) = 0 by simp, sub_zero] at h2
      exact ⟨g⁻¹ z, h2, by simp⟩
  · right
    rw [Set.disjoint_left]
    rintro _ ⟨u, hu, rfl⟩ hgu
    apply h
    have h1 := hP g hg 0 u hu
    simp only [zero_add] at h1
    simpa using U.sub_mem hgu h1

end Primitivity

/-! ## T-D (iii). Controlled-flip commutator -/

section ControlledFlip

variable {ι : Type*} [DecidableEq ι]

/-- The controlled flip `T_{i,h} : x ↦ x + h(x) e_i` on `ι → ZMod 2`. -/
def tflip (i : ι) (h : (ι → ZMod 2) → ZMod 2) (x : ι → ZMod 2) : ι → ZMod 2 :=
  Function.update x i (x i + h x)

/-- `h` does not read coordinate `i`. -/
def Indep (h : (ι → ZMod 2) → ZMod 2) (i : ι) : Prop :=
  ∀ x a, h (Function.update x i a) = h x

/-- **Controlled-flip commutator.** For `i ≠ j` and `g, h` reading neither `x_i` nor `x_j`,
`T_{i, x_j g} ∘ T_{j, h} ∘ T_{i, x_j g} ∘ T_{j, h} = T_{i, h g}`. -/
theorem tflip_comm (i j : ι) (hij : i ≠ j) (g h : (ι → ZMod 2) → ZMod 2)
    (hgi : Indep g i) (hgj : Indep g j) (hhi : Indep h i) (hhj : Indep h j) :
    tflip i (fun x => x j * g x) ∘ tflip j h ∘ tflip i (fun x => x j * g x) ∘ tflip j h =
      tflip i (fun x => h x * g x) := by
  have hg1 : ∀ y a, g (Function.update y i a) = g y := hgi
  have hg2 : ∀ y a, g (Function.update y j a) = g y := hgj
  have hh1 : ∀ y a, h (Function.update y i a) = h y := hhi
  have hh2 : ∀ y a, h (Function.update y j a) = h y := hhj
  funext x
  simp only [Function.comp_apply, tflip, Function.update_self, Function.update_of_ne hij,
    Function.update_of_ne (Ne.symm hij), hg1, hg2, hh1, hh2]
  funext k
  simp only [Function.update_apply]
  by_cases hk : k = i
  · subst hk
    simp only [if_true, if_neg hij]
    generalize x k = a; generalize x j = b; generalize h x = c; generalize g x = d
    revert a b c d; decide
  · by_cases hkj : k = j
    · subst hkj
      simp only [if_neg hk, if_true]
      generalize x i = a; generalize x k = b; generalize h x = c; generalize g x = d
      revert a b c d; decide
    · simp [hk, hkj]

end ControlledFlip

end OIBridge.CtrlCoh2

#print axioms OIBridge.CtrlCoh2.mov_commutator_subset
#print axioms OIBridge.CtrlCoh2.leave_pos_iff
#print axioms OIBridge.CtrlCoh2.e0_not_mem
#print axioms OIBridge.CtrlCoh2.e0_not_alt
#print axioms OIBridge.CtrlCoh2.tb_one
#print axioms OIBridge.CtrlCoh2.exists_alt_same_tcount
#print axioms OIBridge.CtrlCoh2.conj_cmap
#print axioms OIBridge.CtrlCoh2.translation_identity
#print axioms OIBridge.CtrlCoh2.conj_smap
#print axioms OIBridge.CtrlCoh2.block_isSubgroup
#print axioms OIBridge.CtrlCoh2.block_preservesCosets
#print axioms OIBridge.CtrlCoh2.cosets_isBlock
#print axioms OIBridge.CtrlCoh2.tflip_comm
