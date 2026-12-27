import GraphParity

/-!
# Parity-based window obstruction (L3)

The parity lemma of the initial-condition assessment (#914), in the kernel. On a finite graph with
a proper 2-colouring `κ`, the second-order update `BornGraph.step` maps a configuration whose
previous layer lies on one colour class and whose current layer lies on the other to one of the
same kind, with the classes exchanged. So at every time one entry of every site's pair is zero,
and every empirical law of the two-layer site window, under any weighting of any finite family of
(site, time) samples, is at total-variation distance at least `(q - 1)² / q²` from the uniform law
on `R × R`, `q = |R|`.

Scope: site-resolution two-layer windows of parity-separated seeds on properly 2-coloured finite
graphs. Nothing is said about the excited sector, coarser observation maps, odd tori or `ℤ^d`. No
premise is adopted.
-/

namespace ParitySeed

open BornGraph Finset Matrix

set_option autoImplicit false
set_option linter.unusedSectionVars false

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V} [DecidableRel G.Adj]
variable {R : Type*} [CommRing R]

/-- Layer 0 (previous) vanishes off colour class `a`, layer 1 (current) off class `a + 1`. -/
def Sep (κ : V → ZMod 2) (a : ZMod 2) (x : V → R × R) : Prop :=
  ∀ j, (κ j ≠ a → (x j).1 = 0) ∧ (κ j ≠ a + 1 → (x j).2 = 0)

theorem zmod2_ne_add_one {a b : ZMod 2} (h : b ≠ a + 1) : b = a := by
  revert a b; decide

theorem zmod2_add_one_add_one (a : ZMod 2) : a + 1 + 1 = a := by
  revert a; decide

theorem zmod2_ne_succ (a : ZMod 2) : a ≠ a + 1 := by
  revert a; decide

theorem zmod2_succ_ne (a : ZMod 2) : a + 1 ≠ a := by
  revert a; decide

theorem zmod2_of_ne {a b : ZMod 2} (h : b ≠ a) : b = a + 1 := by
  revert a b; decide

/-- One step exchanges the classes. -/
theorem sep_step (κ : V → ZMod 2) (hκ : ∀ u v, G.Adj u v → κ u ≠ κ v) {a : ZMod 2}
    {x : V → R × R} (h : Sep κ a x) : Sep κ (a + 1) (step G x) := by
  intro j
  refine ⟨fun hj => (h j).2 hj, fun hj => ?_⟩
  rw [zmod2_add_one_add_one] at hj
  -- `κ j = a + 1`: the previous value at `j` vanishes, and every neighbour has colour `a`.
  have hja : κ j = a + 1 := zmod2_of_ne hj
  have hp : (x j).1 = 0 := (h j).1 (by rw [hja]; exact zmod2_succ_ne a)
  have hsum : (G.adjMatrix R *ᵥ fun k => (x k).2) j = 0 := by
    simp only [Matrix.mulVec, dotProduct]
    refine Finset.sum_eq_zero fun k _ => ?_
    by_cases hk : G.Adj j k
    · have hkc : κ k = κ j + 1 := adj_colour κ hκ hk
      have : (x k).2 = 0 := (h k).2 (by rw [hkc, hja, zmod2_add_one_add_one]; exact zmod2_ne_succ a)
      rw [this, mul_zero]
    · rw [SimpleGraph.adjMatrix_apply, if_neg hk, zero_mul]
  show (G.adjMatrix R *ᵥ fun k => (x k).2) j - (x j).1 = 0
  rw [hsum, hp, sub_zero]

theorem sep_iterate (κ : V → ZMod 2) (hκ : ∀ u v, G.Adj u v → κ u ≠ κ v) {a : ZMod 2}
    {x : V → R × R} (h : Sep κ a x) (t : ℕ) : Sep κ (a + t) ((step G)^[t] x) := by
  induction t with
  | zero => simpa using h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    have := sep_step κ hκ ih
    simpa [Nat.cast_succ, add_assoc] using this

/-- At every time, one entry of every site's pair is zero. -/
theorem parity_zero_entry (κ : V → ZMod 2) (hκ : ∀ u v, G.Adj u v → κ u ≠ κ v) {a : ZMod 2}
    {x : V → R × R} (h : Sep κ a x) (t : ℕ) (j : V) :
    ((step G)^[t] x j).1 = 0 ∨ ((step G)^[t] x j).2 = 0 := by
  have hs := sep_iterate κ hκ h t j
  by_cases hc : κ j = a + t
  · right; exact hs.2 (by rw [hc]; exact zmod2_ne_succ _)
  · left; exact hs.1 hc

/-- Total-variation distance of two finite laws. -/
noncomputable def tv {α : Type*} [Fintype α] (p r : α → ℝ) : ℝ := (∑ a, |p a - r a|) / 2

/-- A law on `R × R` with no weight on pairs whose entries are both nonzero is at total-variation
distance at least `(q - 1)² / q²` from uniform. -/
theorem tv_ge_of_zero_entry [Fintype R] [DecidableEq R] (p : R × R → ℝ)
    (hp : (∀ z, 0 ≤ p z) ∧ ∑ z, p z = 1) (h0 : ∀ a b : R, a ≠ 0 → b ≠ 0 → p (a, b) = 0) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R : ℝ) ^ 2
      ≤ tv p (fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹) := by
  classical
  set q : ℝ := (Fintype.card R : ℝ) with hqdef
  have hq : (0 : ℝ) < q := by rw [hqdef]; exact_mod_cast Fintype.card_pos
  set u : ℝ := (q ^ 2)⁻¹
  set B : Finset (R × R) := univ.filter (fun z => z.1 ≠ 0 ∧ z.2 ≠ 0)
  have hB : (B.card : ℝ) = (q - 1) ^ 2 := by
    have : B = (univ.filter (fun a : R => a ≠ 0)) ×ˢ (univ.filter (fun b : R => b ≠ 0)) := by
      ext z; simp [B]
    rw [this, card_product, Finset.filter_ne' univ (0 : R), card_erase_of_mem (mem_univ _),
      card_univ]
    have h1 : 1 ≤ Fintype.card R := Fintype.card_pos
    push_cast [Nat.cast_sub h1]
    ring
  have hpB : ∀ z ∈ B, p z = 0 := fun z hz => by
    simp only [B, mem_filter] at hz; exact h0 z.1 z.2 hz.2.1 hz.2.2
  -- `∑ |p - u| ≥ ∑_B (u - p) + ∑_{Bᶜ} (p - u) = 2 u |B|`.
  have hsplit : ∑ z, |p z - u| = ∑ z ∈ B, |p z - u| + ∑ z ∈ Bᶜ, |p z - u| :=
    (sum_add_sum_compl B _).symm
  have h1 : ∑ z ∈ B, |p z - u| = B.card * u := by
    rw [sum_congr rfl (fun z hz => by rw [hpB z hz, zero_sub, abs_neg,
      abs_of_nonneg (by positivity)]), sum_const, nsmul_eq_mul]
  have h2 : ∑ z ∈ Bᶜ, (p z - u) ≤ ∑ z ∈ Bᶜ, |p z - u| :=
    sum_le_sum fun z _ => le_abs_self _
  have hpc : ∑ z ∈ Bᶜ, p z = 1 := by
    have := sum_add_sum_compl B p
    rw [sum_congr rfl hpB, sum_const_zero, zero_add, hp.2] at this
    exact this
  have hcard : (Bᶜ.card : ℝ) = q ^ 2 - (q - 1) ^ 2 := by
    rw [card_compl, Nat.cast_sub (card_le_univ B), ← hB, Fintype.card_prod]
    push_cast; ring
  have h3 : ∑ z ∈ Bᶜ, (p z - u) = 1 - (q ^ 2 - (q - 1) ^ 2) * u := by
    rw [sum_sub_distrib, hpc, sum_const, nsmul_eq_mul, hcard]
  have hu : q ^ 2 * u = 1 := by simp only [u]; field_simp
  unfold tv
  rw [hsplit, h1, hB]
  have : (q - 1) ^ 2 / q ^ 2 = (q - 1) ^ 2 * u := by simp only [u, div_eq_mul_inv]
  rw [this]
  nlinarith [h2, h3, hu]

/-- Any empirical two-layer site window of a parity-separated seed, over any finite family of
(site, time) samples with any weighting, is at total-variation distance at least `(q - 1)² / q²`
from uniform. -/
theorem parity_window_tv [Fintype R] [DecidableEq R] (κ : V → ZMod 2)
    (hκ : ∀ u v, G.Adj u v → κ u ≠ κ v) {a : ZMod 2} {x : V → R × R} (h : Sep κ a x)
    {Ω : Type*} [Fintype Ω] (w : Ω → ℝ) (hw : (∀ o, 0 ≤ w o) ∧ ∑ o, w o = 1) (s : Ω → V × ℕ) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R : ℝ) ^ 2
      ≤ tv (fun z => ∑ o, if (step G)^[(s o).2] x (s o).1 = z then w o else 0)
           (fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹) := by
  classical
  apply tv_ge_of_zero_entry
  · refine ⟨fun z => sum_nonneg fun o _ => by split_ifs <;> [exact hw.1 o; exact le_refl 0], ?_⟩
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
    exact hw.2
  · intro b c hb hc
    refine sum_eq_zero fun o _ => ?_
    rw [if_neg]
    intro he
    rcases parity_zero_entry κ hκ h (s o).2 (s o).1 with h1 | h2
    · exact hb (by rw [he] at h1; exact h1)
    · exact hc (by rw [he] at h2; exact h2)


/-! ### Any update matrix that respects the colouring

`mstep A` is the second-order update `(prev, cur) ↦ (cur, A cur − prev)`; `BornGraph.step G` is
`mstep (G.adjMatrix R)`, and the selected rule on the torus `(ZMod L)^d` is `mstep (torusS d L)`. -/

section Matrix

variable {W : Type*} [Fintype W] [DecidableEq W]

/-- The second-order update with matrix `A` and no on-site term. -/
def mstep (A : Matrix W W R) (x : W → R × R) : W → R × R :=
  fun i => ((x i).2, (A *ᵥ fun k => (x k).2) i - (x i).1)

theorem step_eq_mstep (x : V → R × R) : step G x = mstep (G.adjMatrix R) x := rfl

/-- One step exchanges the classes, for any `A` supported on pairs of different colour. -/
theorem msep_step (κ : W → ZMod 2) (A : Matrix W W R) (hA : ∀ j k, A j k ≠ 0 → κ j ≠ κ k)
    {a : ZMod 2} {x : W → R × R} (h : Sep κ a x) : Sep κ (a + 1) (mstep A x) := by
  intro j
  refine ⟨fun hj => (h j).2 hj, fun hj => ?_⟩
  rw [zmod2_add_one_add_one] at hj
  have hja : κ j = a + 1 := zmod2_of_ne hj
  have hp : (x j).1 = 0 := (h j).1 (by rw [hja]; exact zmod2_succ_ne a)
  have hsum : (A *ᵥ fun k => (x k).2) j = 0 := by
    simp only [Matrix.mulVec, dotProduct]
    refine Finset.sum_eq_zero fun k _ => ?_
    by_cases hk : A j k = 0
    · rw [hk, zero_mul]
    · have hkc : κ k ≠ a + 1 := by rw [← hja]; exact (hA j k hk).symm
      rw [(h k).2 hkc, mul_zero]
  show (A *ᵥ fun k => (x k).2) j - (x j).1 = 0
  rw [hsum, hp, sub_zero]

theorem msep_iterate (κ : W → ZMod 2) (A : Matrix W W R) (hA : ∀ j k, A j k ≠ 0 → κ j ≠ κ k)
    {a : ZMod 2} {x : W → R × R} (h : Sep κ a x) (t : ℕ) :
    Sep κ (a + t) ((mstep A)^[t] x) := by
  induction t with
  | zero => simpa using h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    have := msep_step κ A hA ih
    simpa [Nat.cast_succ, add_assoc] using this

theorem mparity_zero_entry (κ : W → ZMod 2) (A : Matrix W W R)
    (hA : ∀ j k, A j k ≠ 0 → κ j ≠ κ k) {a : ZMod 2} {x : W → R × R} (h : Sep κ a x) (t : ℕ)
    (j : W) : ((mstep A)^[t] x j).1 = 0 ∨ ((mstep A)^[t] x j).2 = 0 := by
  have hs := msep_iterate κ A hA h t j
  by_cases hc : κ j = a + t
  · right; exact hs.2 (by rw [hc]; exact zmod2_ne_succ _)
  · left; exact hs.1 hc

/-- Two sites coupled by `A` never both carry a nonzero current value. -/
theorem mparity_adjacent_zero (κ : W → ZMod 2) (A : Matrix W W R)
    (hA : ∀ j k, A j k ≠ 0 → κ j ≠ κ k) {a : ZMod 2} {x : W → R × R} (h : Sep κ a x) (t : ℕ)
    {j k : W} (hjk : A j k ≠ 0) :
    ((mstep A)^[t] x j).2 = 0 ∨ ((mstep A)^[t] x k).2 = 0 := by
  have hs := msep_iterate κ A hA h t
  have hne := hA j k hjk
  by_cases hc : κ j = a + t + 1
  · right; exact (hs k).2 (by rw [← hc]; exact hne.symm)
  · left; exact (hs j).2 hc

end Matrix

/-! ### The selected rule on the torus `(ZMod L)^d`, `L` even -/

section Torus

variable (d L : ℕ) [NeZero L]

/-- The neighbour sum `S` of the selected rule: `(S y) n = ∑_j (y (n + e_j) + y (n − e_j))`. -/
def torusS : Matrix (Fin d → ZMod L) (Fin d → ZMod L) R := fun n m =>
  ∑ j : Fin d, ((if m = n + Pi.single j 1 then 1 else 0) + (if m = n - Pi.single j 1 then 1 else 0))

theorem torusS_mulVec (y : (Fin d → ZMod L) → R) (n : Fin d → ZMod L) :
    (torusS (R := R) d L *ᵥ y) n = ∑ j : Fin d, (y (n + Pi.single j 1) + y (n - Pi.single j 1)) := by
  simp only [Matrix.mulVec, dotProduct, torusS, Finset.sum_mul, add_mul, ite_mul, one_mul,
    zero_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
  simp

/-- The parity colouring `κ n = n₁ + … + n_d` mod 2, defined for `L` even. -/
def torusColour (hL : 2 ∣ L) (n : Fin d → ZMod L) : ZMod 2 :=
  ∑ j, ZMod.castHom hL (ZMod 2) (n j)

theorem torusColour_add (hL : 2 ∣ L) (n : Fin d → ZMod L) (j : Fin d) (s : ZMod L)
    (hs : ZMod.castHom hL (ZMod 2) s = 1) :
    torusColour d L hL (n + Pi.single j s) = torusColour d L hL n + 1 := by
  simp only [torusColour, Pi.add_apply, map_add, Finset.sum_add_distrib]
  congr 1
  rw [Finset.sum_eq_single j (fun i _ hi => by simp [hi]) (by simp)]
  simpa using hs

theorem torusS_colour (hL : 2 ∣ L) (n m : Fin d → ZMod L) (h : torusS (R := R) d L n m ≠ 0) :
    torusColour d L hL n ≠ torusColour d L hL m := by
  obtain ⟨j, -, hj⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  have h2 : ∀ a b : ZMod 2, b = a + 1 → a ≠ b := by decide
  by_cases h1 : m = n + Pi.single j 1
  · apply h2; rw [h1]; exact torusColour_add d L hL n j 1 (map_one _)
  · by_cases h3 : m = n - Pi.single j 1
    · apply h2
      rw [h3, sub_eq_add_neg, ← Pi.single_neg]
      exact torusColour_add d L hL n j (-1) (by rw [map_neg, map_one]; decide)
    · simp [h1, h3] at hj

/-- One step of the selected rule on an even torus exchanges the parity classes. -/
theorem torus_sep_step (hL : 2 ∣ L) {a : ZMod 2} {x : (Fin d → ZMod L) → R × R}
    (h : Sep (torusColour d L hL) a x) :
    Sep (torusColour d L hL) (a + 1) (mstep (torusS d L) x) :=
  msep_step _ _ (torusS_colour d L hL) h

end Torus

/-! ### Windows containing a site's pair, and two coupled sites -/

/-- The law of `f` under `p`. -/
def pushL {α β : Type*} [Fintype α] [DecidableEq β] (f : α → β) (p : α → ℝ) : β → ℝ :=
  fun b => ∑ a, if f a = b then p a else 0

/-- Total variation does not increase under a map. -/
theorem tv_push_le {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β] (f : α → β)
    (p r : α → ℝ) : tv (pushL f p) (pushL f r) ≤ tv p r := by
  unfold tv pushL
  apply div_le_div_of_nonneg_right _ (by norm_num)
  calc ∑ b, |∑ a, (if f a = b then p a else 0) - ∑ a, (if f a = b then r a else 0)|
      = ∑ b, |∑ a, (if f a = b then p a - r a else 0)| := by
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [← Finset.sum_sub_distrib]
        congr 1
        refine Finset.sum_congr rfl fun a _ => ?_
        split_ifs <;> simp
    _ ≤ ∑ b, ∑ a, |if f a = b then p a - r a else 0| :=
        Finset.sum_le_sum fun b _ => Finset.abs_sum_le_sum_abs _ _
    _ = ∑ a, |p a - r a| := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun a _ => ?_
        rw [Finset.sum_eq_single (f a) (fun b _ hb => by simp [Ne.symm hb]) (by simp)]
        simp

/-- A window law on `Wd → R × R` (`Wd` any finite window) that puts no weight on configurations
whose pair at `w₀` has both entries nonzero is at total-variation distance at least
`(q - 1)² / q²` from uniform. -/
theorem window_tv_ge [Fintype R] [DecidableEq R] {Wd : Type*} [Fintype Wd] [DecidableEq Wd]
    (w₀ : Wd) (p : (Wd → R × R) → ℝ) (hp : (∀ y, 0 ≤ p y) ∧ ∑ y, p y = 1)
    (h0 : ∀ y : Wd → R × R, (y w₀).1 ≠ 0 → (y w₀).2 ≠ 0 → p y = 0) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R : ℝ) ^ 2
      ≤ tv p (fun _ => ((Fintype.card (Wd → R × R) : ℝ))⁻¹) := by
  classical
  refine le_trans ?_ (tv_push_le (fun y : Wd → R × R => y w₀) _ _)
  have hu : pushL (fun y : Wd → R × R => y w₀) (fun _ => ((Fintype.card (Wd → R × R) : ℝ))⁻¹) =
      fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹ := by
    funext z
    simp only [pushL]
    rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
    -- the fibre of `y ↦ y w₀` over `z` has `|R × R|^(|Wd| - 1)` points
    have hfib : ((Finset.univ.filter fun y : Wd → R × R => y w₀ = z).card : ℝ) *
        (Fintype.card R : ℝ) ^ 2 = Fintype.card (Wd → R × R) := by
      have e : (Finset.univ.filter fun y : Wd → R × R => y w₀ = z).card =
          Fintype.card ({w // w ≠ w₀} → R × R) := by
        rw [← Fintype.card_subtype]
        refine Fintype.card_congr ?_
        exact
          { toFun := fun y w => y.1 w.1
            invFun := fun g => ⟨fun w => if hw : w = w₀ then z else g ⟨w, hw⟩, by simp⟩
            left_inv := fun y => by
              refine Subtype.ext (funext fun w => ?_)
              by_cases hw : w = w₀
              · subst hw; simp [y.2]
              · simp [hw]
            right_inv := fun g => by funext w; simp [w.2] }
      have e2 : Fintype.card (Wd → R × R) =
          Fintype.card ({w // w ≠ w₀} → R × R) * Fintype.card (R × R) := by
        rw [← Fintype.card_prod]
        exact Fintype.card_congr (Equiv.piSplitAt w₀ _ |>.trans (Equiv.prodComm _ _))
      rw [e, Fintype.card_prod] at *
      rw [e2]; push_cast; ring
    have hq : (0 : ℝ) < (Fintype.card R : ℝ) := by exact_mod_cast Fintype.card_pos
    have hf0 : ((Finset.univ.filter fun y : Wd → R × R => y w₀ = z).card : ℝ) ≠ 0 := by
      have : 0 < (Finset.univ.filter fun y : Wd → R × R => y w₀ = z).card :=
        Finset.card_pos.2 ⟨fun _ => z, by simp⟩
      exact_mod_cast this.ne'
    rw [← hfib]; field_simp
  rw [hu]
  apply tv_ge_of_zero_entry
  · refine ⟨fun z => Finset.sum_nonneg fun y _ => by split_ifs <;> [exact hp.1 y; exact le_refl 0],
      ?_⟩
    simp only [pushL]
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
    exact hp.2
  · intro b c hb hc
    refine Finset.sum_eq_zero fun y _ => ?_
    split_ifs with hy
    · have hy' : y w₀ = (b, c) := hy
      exact h0 y (by rw [hy']; exact hb) (by rw [hy']; exact hc)
    · rfl

/-- Every sampled window containing a site's pair: samples `s o = (anchor, time)`, window maps
`ι o : Wd → W` sending `w₀` to the anchor, observation the restriction of the configuration. -/
theorem mparity_window_ext_tv [Fintype R] [DecidableEq R] {W : Type*} [Fintype W] [DecidableEq W]
    (κ : W → ZMod 2) (A : Matrix W W R) (hA : ∀ j k, A j k ≠ 0 → κ j ≠ κ k) {a : ZMod 2}
    {x : W → R × R} (h : Sep κ a x) {Wd : Type*} [Fintype Wd] [DecidableEq Wd] (w₀ : Wd)
    {Ω : Type*} [Fintype Ω] (w : Ω → ℝ) (hw : (∀ o, 0 ≤ w o) ∧ ∑ o, w o = 1)
    (ι : Ω → Wd → W) (t : Ω → ℕ) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R : ℝ) ^ 2
      ≤ tv (fun y : Wd → R × R => ∑ o, if (fun v => (mstep A)^[t o] x (ι o v)) = y then w o else 0)
           (fun _ => ((Fintype.card (Wd → R × R) : ℝ))⁻¹) := by
  classical
  apply window_tv_ge w₀
  · refine ⟨fun y => Finset.sum_nonneg fun o _ => by split_ifs <;> [exact hw.1 o; exact le_refl 0],
      ?_⟩
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
    exact hw.2
  · intro y hb hc
    refine Finset.sum_eq_zero fun o _ => ?_
    rw [if_neg]
    intro he
    rcases mparity_zero_entry κ A hA h (t o) (ι o w₀) with h1 | h2
    · exact hb (by rw [← he]; exact h1)
    · exact hc (by rw [← he]; exact h2)

/-- The one-layer window on two coupled sites: samples `(j, k, t)` with `A j k ≠ 0`; the law of
the current pair `(cur j, cur k)` is at total-variation distance at least `(q - 1)² / q²` from
uniform. -/
theorem mparity_adjacent_tv [Fintype R] [DecidableEq R] {W : Type*} [Fintype W] [DecidableEq W]
    (κ : W → ZMod 2) (A : Matrix W W R) (hA : ∀ j k, A j k ≠ 0 → κ j ≠ κ k) {a : ZMod 2}
    {x : W → R × R} (h : Sep κ a x) {Ω : Type*} [Fintype Ω] (w : Ω → ℝ)
    (hw : (∀ o, 0 ≤ w o) ∧ ∑ o, w o = 1) (s : Ω → W × W × ℕ) (hs : ∀ o, A (s o).1 (s o).2.1 ≠ 0) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R : ℝ) ^ 2
      ≤ tv (fun z : R × R => ∑ o, if (((mstep A)^[(s o).2.2] x (s o).1).2,
              ((mstep A)^[(s o).2.2] x (s o).2.1).2) = z then w o else 0)
           (fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹) := by
  classical
  apply tv_ge_of_zero_entry
  · refine ⟨fun z => Finset.sum_nonneg fun o _ => by split_ifs <;> [exact hw.1 o; exact le_refl 0],
      ?_⟩
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
    exact hw.2
  · intro b c hb hc
    refine Finset.sum_eq_zero fun o _ => ?_
    rw [if_neg]
    intro he
    obtain ⟨e1, e2⟩ := Prod.mk.inj he
    rcases mparity_adjacent_zero κ A hA h (s o).2.2 (hs o) with h1 | h2
    · exact hb (e1 ▸ h1)
    · exact hc (e2 ▸ h2)

/-- The selected rule on an even torus `(ZMod L)^d`: every sampled two-layer site window of a
parity-separated seed is at total-variation distance at least `(q - 1)² / q²` from uniform. -/
theorem parity_torus [Fintype R] [DecidableEq R] (d L : ℕ) [NeZero L] (hL : 2 ∣ L) {a : ZMod 2}
    {x : (Fin d → ZMod L) → R × R} (h : Sep (torusColour d L hL) a x)
    {Ω : Type*} [Fintype Ω] (w : Ω → ℝ) (hw : (∀ o, 0 ≤ w o) ∧ ∑ o, w o = 1)
    (s : Ω → (Fin d → ZMod L) × ℕ) :
    ((Fintype.card R : ℝ) - 1) ^ 2 / (Fintype.card R : ℝ) ^ 2
      ≤ tv (fun z => ∑ o, if (mstep (torusS d L))^[(s o).2] x (s o).1 = z then w o else 0)
           (fun _ => ((Fintype.card R : ℝ) ^ 2)⁻¹) := by
  classical
  apply tv_ge_of_zero_entry
  · refine ⟨fun z => Finset.sum_nonneg fun o _ => by split_ifs <;> [exact hw.1 o; exact le_refl 0],
      ?_⟩
    rw [Finset.sum_comm]
    simp only [Finset.sum_ite_eq, Finset.mem_univ, if_true]
    exact hw.2
  · intro b c hb hc
    refine Finset.sum_eq_zero fun o _ => ?_
    rw [if_neg]
    intro he
    rcases mparity_zero_entry _ _ (torusS_colour d L hL) h (s o).2 (s o).1 with h1 | h2
    · exact hb (by rw [he] at h1; exact h1)
    · exact hc (by rw [he] at h2; exact h2)

/-! ### Controls -/

/-- Countercontrol: a seed with both layers on the same site (hence the same class) is not
parity-separated for any `a`, and its `t = 0` pair has both entries nonzero. -/
theorem sep_fails_same_class [Nontrivial R] (κ : V → ZMod 2) (i : V) (a : ZMod 2) :
    ¬ Sep κ a (fun j => if j = i then ((1 : R), (1 : R)) else 0) := by
  intro h
  have := h i
  simp only [if_true] at this
  by_cases hi : κ i = a
  · exact one_ne_zero (this.2 (by rw [hi]; exact zmod2_ne_succ a))
  · exact one_ne_zero (this.1 hi)

/-- The bound is attained at `q = 2`: the law uniform on the three pairs with a zero entry has
total-variation distance exactly `1/4` from uniform. -/
theorem tv_bound_attained :
    tv (fun z : ZMod 2 × ZMod 2 => if z = (1, 1) then 0 else (1 : ℝ) / 3)
      (fun _ => ((Fintype.card (ZMod 2) : ℝ) ^ 2)⁻¹) = 1 / 4 ∧
    ((Fintype.card (ZMod 2) : ℝ) - 1) ^ 2 / (Fintype.card (ZMod 2) : ℝ) ^ 2 = 1 / 4 := by
  refine ⟨?_, by norm_num [ZMod.card]⟩
  simp only [tv, ZMod.card, Fintype.sum_prod_type]
  have e : ∀ f : ZMod 2 → ℝ, ∑ z, f z = f 0 + f 1 := fun f => Fin.sum_univ_two f
  rw [e]; simp only [e]
  have h10 : (1 : ZMod 2) ≠ 0 := by decide
  simp
  norm_num [abs_of_pos, abs_of_neg]

end ParitySeed

#print axioms ParitySeed.sep_step
#print axioms ParitySeed.sep_iterate
#print axioms ParitySeed.parity_zero_entry
#print axioms ParitySeed.tv_ge_of_zero_entry
#print axioms ParitySeed.parity_window_tv
#print axioms ParitySeed.msep_step
#print axioms ParitySeed.mparity_adjacent_zero
#print axioms ParitySeed.torusS_mulVec
#print axioms ParitySeed.torusS_colour
#print axioms ParitySeed.torus_sep_step
#print axioms ParitySeed.tv_push_le
#print axioms ParitySeed.window_tv_ge
#print axioms ParitySeed.mparity_window_ext_tv
#print axioms ParitySeed.mparity_adjacent_tv
#print axioms ParitySeed.parity_torus
#print axioms ParitySeed.sep_fails_same_class
#print axioms ParitySeed.tv_bound_attained
