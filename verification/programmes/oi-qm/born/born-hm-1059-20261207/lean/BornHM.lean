import Mathlib
import Parity
import GraphParity
import Window

/-!
# Full mixture consistency and the pinned window

The model class is `BornParity.T3.Model` (fields `hm` and `det`). Full HM enters through its
support form `HM2`: for `i ≠ j`, the support of a preparation free at `i` lies in the span of the
supports of the preparations free at `j` whose fibres partition the fibre free at `{i, j}`.

* `supp_le_pin` (R, first step): under a `T`-diagonal decomposition `S_x`, `det` on `T` puts
  `Supp_i(x)` in the block of `x + N_i^T`.
* `refine_supp` (R): under `HM2` and independence, `K ↦ K_i ∩ ⋂_{j ≠ i} (D_i + K_j)` preserves
  "every `Supp_i(x)` lies in the block of `x + K_i`".
* `fh` (FH): with independent `S_x ≤ S`, `D_i ≤ K_i`, supports in the blocks of `x + K_i`, `det`
  at `t` and `⋂_i C_t K_i = 0`, the readout at `t` acts on `S_x` as the indicator of `C_t x`.
  `fh_spec` is FH at `K_i = N_i^T` (K-spec).
* `K_eq_D_of`, `K_eq_D_only_if` (TW): the one-round module at `T = {0, 1}` equals `D_i` exactly
  under `TwinCond`, over any commutative ring (nontrivial for "only if").
* `fh_graph`, `fw_readouts_commute` (FW) and instances.
* `classical_meets` (K-nonvac).
-/

namespace BornHM

set_option linter.unusedSectionVars false

open BornParity.T3 BornGraph BornWindow Matrix

/-! ### Blocks of an independent family -/

section blocks

variable {𝕜 H X : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- The block of a predicate: the span of the `S_z` with `P z`. -/
def blk (Sx : X → Submodule 𝕜 H) (P : X → Prop) : Submodule 𝕜 H := ⨆ (z) (_ : P z), Sx z

theorem blk_mono (Sx : X → Submodule 𝕜 H) {P Q : X → Prop} (h : ∀ z, P z → Q z) :
    blk Sx P ≤ blk Sx Q :=
  iSup₂_le fun z hz => le_iSup₂_of_le (f := fun z (_ : Q z) => Sx z) z (h z hz) le_rfl

theorem le_blk (Sx : X → Submodule 𝕜 H) {P : X → Prop} {z : X} (h : P z) : Sx z ≤ blk Sx P :=
  le_iSup₂_of_le (f := fun z (_ : P z) => Sx z) z h le_rfl

theorem blk_disjoint [Fintype X] {Sx : X → Submodule 𝕜 H} (hind : iSupIndep Sx)
    {P Q : X → Prop} (h : ∀ z, P z → Q z → False) : Disjoint (blk Sx P) (blk Sx Q) := by
  classical
  have e : ∀ R : X → Prop, blk Sx R = (Finset.univ.filter R).sup Sx := fun R => by
    rw [Finset.sup_eq_iSup]
    simp [blk]
  rw [e, e]
  refine (iSupIndep_iff_supIndep_univ.1 hind).disjoint_sup_sup (Finset.subset_univ _)
    (Finset.subset_univ _) ?_
  rw [Finset.disjoint_left]
  intro z hp hq
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp hq
  exact h z hp hq

/-- The blocks of an independent family intersect in the block of the conjunction. -/
theorem blk_inf [Fintype X] {Sx : X → Submodule 𝕜 H} (hind : iSupIndep Sx) (P Q : X → Prop) :
    blk Sx P ⊓ blk Sx Q ≤ blk Sx (fun z => P z ∧ Q z) := by
  have hsplit : blk Sx P ≤ blk Sx (fun z => P z ∧ Q z) ⊔ blk Sx (fun z => P z ∧ ¬ Q z) := by
    refine iSup₂_le fun z hz => ?_
    by_cases hq : Q z
    · exact le_sup_of_le_left (le_blk Sx ⟨hz, hq⟩)
    · exact le_sup_of_le_right (le_blk Sx ⟨hz, hq⟩)
  have ha : blk Sx (fun z => P z ∧ Q z) ≤ blk Sx Q := blk_mono Sx fun z h => h.2
  calc blk Sx P ⊓ blk Sx Q
      ≤ (blk Sx (fun z => P z ∧ Q z) ⊔ blk Sx (fun z => P z ∧ ¬ Q z)) ⊓ blk Sx Q :=
        inf_le_inf_right _ hsplit
    _ = blk Sx (fun z => P z ∧ Q z) ⊔ blk Sx (fun z => P z ∧ ¬ Q z) ⊓ blk Sx Q :=
        sup_inf_assoc_of_le _ ha
    _ = blk Sx (fun z => P z ∧ Q z) := by
        rw [(blk_disjoint hind fun z h h' => h.2 h').eq_bot, sup_bot_eq]

theorem le_blk_finset [Fintype X] {Sx : X → Submodule 𝕜 H} (hind : iSupIndep Sx)
    {ι : Type*} (N : Submodule 𝕜 H) (P : X → Prop) (Q : ι → X → Prop) (s : Finset ι)
    (hP : N ≤ blk Sx P) (hQ : ∀ j ∈ s, N ≤ blk Sx (Q j)) :
    N ≤ blk Sx (fun z => P z ∧ ∀ j ∈ s, Q j z) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact hP.trans (blk_mono Sx fun z h => ⟨h, fun j hj => absurd hj (by simp)⟩)
  | insert a s ha ih =>
    have h1 := ih fun j hj => hQ j (Finset.mem_insert_of_mem hj)
    have h2 := hQ a (Finset.mem_insert_self a s)
    refine (le_inf h1 h2).trans ((blk_inf hind _ _).trans (blk_mono Sx fun z h => ⟨h.1.1, ?_⟩))
    intro j hj
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact h.2
    · exact h.1.2 j hj

/-- Independence from a family of endomorphisms acting as the identity on `N x` and as zero on
every other `N x'`. -/
theorem indep_of_proj {N : X → Submodule 𝕜 H} (pr : X → Module.End 𝕜 H)
    (h1 : ∀ x, ∀ w ∈ N x, pr x w = w) (h0 : ∀ x x', x' ≠ x → ∀ w ∈ N x', pr x w = 0) :
    iSupIndep N := by
  rw [iSupIndep_def]
  intro x
  rw [Submodule.disjoint_def]
  intro w hw hw'
  have hz : ∀ v ∈ ⨆ (j) (_ : j ≠ x), N j, pr x v = 0 := by
    intro v hv
    refine Submodule.iSup_induction _ (motive := fun v => pr x v = 0) hv (fun j v hv => ?_)
      (map_zero _) (fun a b ha hb => by rw [map_add, ha, hb, add_zero])
    exact Submodule.iSup_induction _ (motive := fun v => pr x v = 0) hv
      (fun hj u hu => h0 x j hj u hu) (map_zero _) (fun a b ha hb => by rw [map_add, ha, hb, add_zero])
  rw [← h1 x w hw]
  exact hz w hw'

end blocks

/-! ### The pinned and refined modules on graphs -/

section graph

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R]

/-- `D_i`: the configuration differences supported at `i`. -/
def D (i : V) : AddSubgroup (V → R × R) where
  carrier := {d | ∀ k, k ≠ i → d k = 0}
  add_mem' := fun {a b} ha hb k hk => by simp [ha k hk, hb k hk]
  zero_mem' := fun _ _ => rfl
  neg_mem' := fun {a} ha k hk => by simp [ha k hk]

theorem slice_zero (t : ℕ) : slice G t (0 : V → R × R) = 0 := by
  have := slice_sub G t (0 : V → R × R) 0
  rwa [sub_self, sub_self] at this

theorem slice_add (t : ℕ) (a b : V → R × R) : slice G t (a + b) = slice G t a + slice G t b := by
  have := slice_sub G t (a + b) b
  rw [add_sub_cancel_right] at this
  rw [this]; abel

theorem mem_D_eq_single {i : V} {d : V → R × R} (hd : d ∈ D (R := R) i) :
    d = BornGraph.single i (d i).1 (d i).2 := by
  funext k
  by_cases hk : k = i
  · subst hk; simp [BornGraph.single]
  · rw [show d k = 0 from hd k hk]
    ext <;> simp [BornGraph.single, hk]

theorem slice_D_mem_img {i : V} {d : V → R × R} (hd : d ∈ D (R := R) i) (t : ℕ) :
    slice G t d ∈ Img G i t :=
  ⟨(d i).1, (d i).2, by rw [← mem_D_eq_single hd]⟩

/-- `N_i^T` as an additive subgroup. -/
def PinSub (T : Finset ℕ) (i : V) : AddSubgroup (V → R × R) where
  carrier := Pin G T i
  add_mem' := fun {a b} ha hb s hs => by
    rw [slice_add]; exact img_add G (ha s hs) (hb s hs)
  zero_mem' := fun s _ => by rw [slice_zero]; exact zero_mem_img G i s
  neg_mem' := fun {a} ha s hs => by
    have := slice_sub G s 0 a
    rw [zero_sub, slice_zero, zero_sub] at this
    rw [this, ← zero_sub]
    exact img_sub G (zero_mem_img G i s) (ha s hs)

theorem D_le_pin (T : Finset ℕ) (i : V) : D (R := R) i ≤ PinSub G T i :=
  fun _ hd s _ => slice_D_mem_img G hd s

/-- One round of the refinement: `K_i ∩ ⋂_{j ≠ i} (D_i + K_j)`. -/
def refineK (K : V → Set (V → R × R)) (i : V) : Set (V → R × R) :=
  {d | d ∈ K i ∧ ∀ j, j ≠ i → ∃ e ∈ K j, ∀ k, k ≠ i → d k = e k}

/-- The one-round module `K_i = N_i^T ∩ ⋂_{j ≠ i} (D_i + N_j^T)`. -/
def Kone (T : Finset ℕ) : V → Set (V → R × R) := refineK (Pin (R := R) G T)

/-- NS, first part: `⋂_i K_i = ⋂_i N_i^T` for any family refined once. -/
theorem iInter_refineK (K : V → Set (V → R × R)) (d : V → R × R) :
    (∀ i, d ∈ refineK K i) ↔ ∀ i, d ∈ K i :=
  ⟨fun h i => (h i).1, fun h i => ⟨h i, fun j _ => ⟨d, h j, fun _ _ => rfl⟩⟩⟩

end graph

/-! ### R and FH -/

section model

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R] [Fintype R] [DecidableEq R]
variable {𝕜 H : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- A `T`-diagonal decomposition of `S`, labelled by configurations. -/
structure Decomp (M : Model 𝕜 H V R) (T : Finset ℕ) (Sx : (V → R × R) → Submodule 𝕜 H) :
    Prop where
  le : M.S ≤ ⨆ x, Sx x
  sub : ∀ x, Sx x ≤ M.S
  ind : iSupIndep Sx
  diag : ∀ s ∈ T, ∀ x, ∀ w ∈ Sx x, ∀ y, (M.Q s).P y w = if y = slice G s x then w else 0

/-- The support form of full HM. -/
def HM2 (M : Model 𝕜 H V R) : Prop :=
  ∀ i j, i ≠ j → ∀ x, M.Supp i x ≤ ⨆ (x') (_ : x' ∈ fib i x), M.Supp j x'

theorem ev_on_diag {Y : Type*} [Fintype Y] [DecidableEq Y] (Q : PVM 𝕜 H Y) (y0 : Y) (w : H)
    (h : ∀ y, Q.P y w = if y = y0 then w else 0) (B : Finset Y) :
    Q.ev B w = if y0 ∈ B then w else 0 := by
  simp only [PVM.ev, LinearMap.sum_apply, h, Finset.sum_ite_eq']

theorem prodEv_on_Sx (M : Model 𝕜 H V R) (T : Finset ℕ) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hd : Decomp G M T Sx) (z : V → R × R) :
    ∀ l : List (ℕ × Finset (V → R)), (∀ e ∈ l, e.1 ∈ T) → ∀ u ∈ Sx z,
      prodEv M l u = if ∀ e ∈ l, slice G e.1 z ∈ e.2 then u else 0
  | [], _, u, _ => by simp [prodEv]
  | e :: l, h, u, hu => by
    have ih := prodEv_on_Sx M T Sx hd z l (fun e' he' => h e' (List.mem_cons_of_mem _ he')) u hu
    simp only [prodEv, Module.End.mul_apply, ih, List.forall_mem_cons]
    by_cases hl : ∀ e ∈ l, slice G e.1 z ∈ e.2
    · rw [if_pos hl, ev_on_diag (M.Q e.1) (slice G e.1 z) u
        (hd.diag e.1 (h e List.mem_cons_self) z u hu)]
      by_cases hx : slice G e.1 z ∈ e.2
      · rw [if_pos hx, if_pos ⟨hx, hl⟩]
      · rw [if_neg hx, if_neg (fun h' => hx h'.1)]
    · rw [if_neg hl, if_neg (fun h' => hl h'.2), map_zero]

/-- R, first step: `det` on `T` puts `Supp_i(x)` in the block of `x + N_i^T`. -/
theorem supp_le_pin (M : Model 𝕜 H V R) (T : Finset ℕ) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hd : Decomp G M T Sx) (hf : ∀ s ∈ T, M.f s = slice G s) (hT : ∀ s ∈ T, s ∈ M.T)
    (i : V) (x : V → R × R) :
    M.Supp i x ≤ blk Sx (fun z => z - x ∈ Pin (R := R) G T i) := by
  classical
  let W : List (ℕ × Finset (V → R)) :=
    T.toList.map fun s => (s, Finset.univ.filter fun y => y - slice G s x ∈ Img G i s)
  have memW : ∀ e ∈ W, ∃ s ∈ T, e = (s, Finset.univ.filter fun y => y - slice G s x ∈ Img G i s) := by
    intro e he
    simp only [W, List.mem_map, Finset.mem_toList] at he
    obtain ⟨s, hs, rfl⟩ := he
    exact ⟨s, hs, rfl⟩
  have hWT : ∀ e ∈ W, e.1 ∈ T := fun e he => by
    obtain ⟨s, hs, rfl⟩ := memW e he; exact hs
  have hblk : ∀ u ∈ ⨆ z, Sx z, prodEv M W u ∈ blk Sx (fun z => z - x ∈ Pin (R := R) G T i) := by
    intro u hu
    refine Submodule.iSup_induction Sx (motive := fun u =>
      prodEv M W u ∈ blk Sx (fun z => z - x ∈ Pin (R := R) G T i)) hu (fun z u hu => ?_)
      (by simp) (fun a b ha hb => by rw [map_add]; exact add_mem ha hb)
    rw [prodEv_on_Sx G M T Sx hd z W hWT u hu]
    split_ifs with hall
    · refine le_blk Sx (fun s hs => ?_) hu
      have := hall _ (List.mem_map.2 ⟨s, Finset.mem_toList.2 hs, rfl⟩)
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at this
      rwa [slice_sub]
    · exact Submodule.zero_mem _
  intro w hw
  have hfix : prodEv M W w = w := by
    refine prodEv_fix M w W fun e he => ?_
    obtain ⟨s, hs, rfl⟩ := memW e he
    refine M.det s (hT s hs) _ i x (fun x' hx' => ?_) w hw
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf s hs]
    exact slice_fib G s i x x' hx'
  rw [← hfix]
  exact hblk w (hd.le (M.supp_le i x hw))

/-- R: under `HM2` and independence, one round of the refinement preserves the block
property. -/
theorem refine_supp (M : Model 𝕜 H V R) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hind : iSupIndep Sx) (hm2 : HM2 M) (K : V → Set (V → R × R))
    (hK : ∀ i x, M.Supp i x ≤ blk Sx (fun z => z - x ∈ K i)) (i : V) (x : V → R × R) :
    M.Supp i x ≤ blk Sx (fun z => z - x ∈ refineK K i) := by
  classical
  have hj : ∀ j ∈ Finset.univ.erase i, M.Supp i x ≤
      blk Sx (fun z => ∃ e ∈ K j, ∀ k, k ≠ i → (z - x) k = e k) := by
    intro j hj
    have hji : j ≠ i := Finset.ne_of_mem_erase hj
    refine (hm2 i j hji.symm x).trans (iSup₂_le fun x' hx' => (hK j x').trans
      (blk_mono Sx fun z hz => ⟨z - x', hz, fun k hk => ?_⟩))
    simp [hx' k hk]
  refine (le_blk_finset hind _ _ _ _ (hK i x) hj).trans (blk_mono Sx fun z h => ⟨h.1, ?_⟩)
  intro j hji
  exact h.2 j (Finset.mem_erase.2 ⟨hji, Finset.mem_univ _⟩)

/-- FH. With independent `S_x ≤ S`, `D_i ≤ K_i`, every `Supp_i(x)` in the block of `x + K_i`,
`det` at `t` and `⋂_i C_t K_i = 0`, the readout at `t` acts on `S_x` as the indicator of
`C_t x`. -/
theorem fh (M : Model 𝕜 H V R) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hsub : ∀ x, Sx x ≤ M.S) (hind : iSupIndep Sx) (K : V → AddSubgroup (V → R × R))
    (hDK : ∀ i, D (R := R) i ≤ K i)
    (hK : ∀ i x, M.Supp i x ≤ blk Sx (fun z => z - x ∈ K i))
    {t : ℕ} (hft : M.f t = slice G t) (ht : t ∈ M.T)
    (hℓ : ∀ g : V → R, (∀ i, ∃ d ∈ K i, slice G t d = g) → g = 0)
    (x : V → R × R) (w : H) (hw : w ∈ Sx x) (y : V → R) :
    (M.Q t).P y w = if y = slice G t x then w else 0 := by
  classical
  -- step 1: `S_x` lies in the span of the supports over the class `x + K_i`
  have step1 : ∀ i, w ∈ ⨆ (x') (_ : x' - x ∈ K i), M.Supp i x' := by
    intro i
    let P : (V → R × R) → Prop := fun z => z - x ∈ K i
    have hS : M.S = (⨆ (x') (_ : x' - x ∈ K i), M.Supp i x') ⊔
        ⨆ (x') (_ : ¬ x' - x ∈ K i), M.Supp i x' := by
      rw [M.hm i]; exact iSup_split _ _
    have hc : (⨆ (x') (_ : x' - x ∈ K i), M.Supp i x') ≤ blk Sx P :=
      iSup₂_le fun x' hx' => (hK i x').trans (blk_mono Sx fun z hz => by
        have := add_mem hz hx'
        rwa [sub_add_sub_cancel] at this)
    have hr : (⨆ (x') (_ : ¬ x' - x ∈ K i), M.Supp i x') ≤ blk Sx (fun z => ¬ P z) :=
      iSup₂_le fun x' hx' => (hK i x').trans (blk_mono Sx fun z hz hzx => hx' (by
        have := sub_mem hzx hz
        rwa [sub_sub_sub_cancel_left] at this))
    have hwP : w ∈ blk Sx P := le_blk Sx (P := P) (z := x)
      (show x - x ∈ K i by rw [sub_self]; exact zero_mem _) hw
    have hle : blk Sx P ⊓ M.S ≤ ⨆ (x') (_ : x' - x ∈ K i), M.Supp i x' := by
      rw [hS, inf_comm, sup_inf_assoc_of_le _ hc]
      refine sup_le le_rfl ((inf_le_inf_right _ hr).trans ?_)
      rw [(blk_disjoint hind fun z h h' => h h').eq_bot]
      exact bot_le
    exact hle ⟨hwP, hsub x hw⟩
  -- step 2: the events `C_t z - C_t x ∈ C_t K_i` fix `w`
  let E : V → Finset (V → R) := fun i => Finset.univ.filter fun y =>
    ∃ d ∈ K i, slice G t d = y - slice G t x
  have hE : ∀ i, (M.Q t).ev (E i) w = w := by
    intro i
    refine Submodule.iSup_induction _ (motive := fun v => (M.Q t).ev (E i) v = v) (step1 i)
      (fun x' v hv => ?_) (map_zero _) (fun a b ha hb => by rw [map_add, ha, hb])
    refine Submodule.iSup_induction _ (motive := fun v => (M.Q t).ev (E i) v = v) hv
      (fun hx' u hu => ?_) (map_zero _) (fun a b ha hb => by rw [map_add, ha, hb])
    refine M.det t ht (E i) i x' (fun x'' hx'' => ?_) u hu
    simp only [E, Finset.mem_filter, Finset.mem_univ, true_and, hft]
    refine ⟨x'' - x, ?_, slice_sub G t x'' x⟩
    have hD : x'' - x' ∈ D (R := R) i := fun k hk => by simp [hx'' k hk]
    have := add_mem (hDK i hD) hx'
    rwa [sub_add_sub_cancel] at this
  -- step 3: as in G1
  have hz : ∀ y', y' ≠ slice G t x → (M.Q t).P y' w = 0 := by
    intro y' hy'
    by_cases hall : ∀ i, y' ∈ E i
    · refine absurd (sub_eq_zero.1 (hℓ (y' - slice G t x) fun i => ?_)) hy'
      have := hall i
      simp only [E, Finset.mem_filter, Finset.mem_univ, true_and] at this
      exact this
    · simp only [not_forall] at hall
      obtain ⟨i, hi⟩ := hall
      rw [← hE i, ← Module.End.mul_apply, PVM.P_mul_ev_of_not _ hi, LinearMap.zero_apply]
  split_ifs with hy
  · subst hy
    have := (M.Q t).sum_apply w
    rwa [Finset.sum_eq_single (slice G t x) (fun y' _ hy' => hz y' hy') (by simp)] at this
  · exact hz y hy

/-- K-spec: FH at `K_i = N_i^T` on a `T`-diagonal decomposition. -/
theorem fh_spec (M : Model 𝕜 H V R) (T : Finset ℕ) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hd : Decomp G M T Sx) {t : ℕ} (hf : ∀ s, (s ∈ T ∨ s = t) → M.f s = slice G s)
    (hT : ∀ s ∈ T, s ∈ M.T) (ht : t ∈ M.T) (hℓ : EllPin (R := R) G T t)
    (x : V → R × R) (w : H) (hw : w ∈ Sx x) (y : V → R) :
    (M.Q t).P y w = if y = slice G t x then w else 0 :=
  fh G M Sx hd.sub hd.ind (PinSub G T) (D_le_pin G T)
    (supp_le_pin G M T Sx hd (fun s hs => hf s (Or.inl hs)) hT) (hf t (Or.inr rfl)) ht hℓ x w hw y

/-- The same statement from BORN-WINDOW's `pinned_window_graph`. -/
theorem fh_spec' (M : Model 𝕜 H V R) (T : Finset ℕ) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hd : Decomp G M T Sx) {t : ℕ} (hf : ∀ s, (s ∈ T ∨ s = t) → M.f s = slice G s)
    (hT : ∀ s ∈ T, s ∈ M.T) (ht : t ∈ M.T) (hℓ : EllPin (R := R) G T t)
    (x : V → R × R) (w : H) (hw : w ∈ Sx x) (y : V → R) :
    (M.Q t).P y w = if y = slice G t x then w else 0 :=
  pinned_window_graph G M T hf hT ht hℓ x w (hd.sub x hw)
    (fun s hs => by rw [hd.diag s hs x w hw, if_pos rfl]) y

end model


/-! ### TW: the one-round module at `T = {0, 1}` -/

section twin

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R]

/-- The twin predicate: `i` is isolated, or some `j ≠ i` has `N(i) ⊄ {j}` and
`N(i) \ {j} ≠ N(j) \ {i}`. -/
def TwinCond (i : V) : Prop :=
  (∀ k, ¬ G.Adj i k) ∨
    ∃ j, j ≠ i ∧ ¬ G.neighborSet i ⊆ {j} ∧ G.neighborSet i \ {j} ≠ G.neighborSet j \ {i}

/-- A decidable form of the twin predicate. -/
def TwinCondD (i : V) : Prop :=
  (∀ k, ¬ G.Adj i k) ∨
    ∃ j, j ≠ i ∧ (∃ k, G.Adj i k ∧ k ≠ j) ∧ ∃ k, k ≠ i ∧ k ≠ j ∧ ¬ (G.Adj i k ↔ G.Adj j k)

theorem twinCond_of_D (i : V) (h : TwinCondD G i) : TwinCond G i := by
  rcases h with h | ⟨j, hji, ⟨k, hk, hkj⟩, k', hk'i, hk'j, hk'⟩
  · exact Or.inl h
  refine Or.inr ⟨j, hji, fun hs => hkj (hs hk), fun heq => hk' ⟨fun ha => ?_, fun hb => ?_⟩⟩
  · have : k' ∈ G.neighborSet j \ {i} := heq ▸ ⟨ha, hk'j⟩
    exact this.1
  · have : k' ∈ G.neighborSet i \ {j} := heq.symm ▸ ⟨hb, hk'i⟩
    exact this.1

/-- A site with a site at distance at least three and a neighbour meets the twin predicate. -/
theorem twinCond_of_far (i : V) (hfar : ∃ j, Far G i j) (hnb : ∃ k, G.Adj i k) :
    TwinCond G i := by
  obtain ⟨j, hij, hadj, hcn⟩ := hfar
  obtain ⟨k, hk⟩ := hnb
  have hkj : k ≠ j := fun h => hadj (h ▸ hk)
  refine Or.inr ⟨j, Ne.symm hij, fun hs => hkj (hs hk), fun heq => ?_⟩
  have : k ∈ G.neighborSet j \ {i} := heq ▸ ⟨hk, hkj⟩
  exact hcn k ⟨hk, this.1.symm⟩

theorem pin01_off (i : V) (d : V → R × R) (hd : d ∈ Pin (R := R) G {0, 1} i) :
    ∃ γ : R, ∀ k, k ≠ i → d k = (γ * G.adjMatrix R k i, 0) := by
  obtain ⟨α, β, γ, hp, hc⟩ := (mem_pin01 G i d).1 hd
  refine ⟨γ, fun k hk => Prod.ext ?_ ?_⟩
  · have := congrFun hp k
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this
    rw [this]
    simp [unitv, Pi.single_apply, hk]
  · have := congrFun hc k
    simp only [Pi.smul_apply, smul_eq_mul] at this
    rw [this]
    simp [unitv, hk]

/-- TW, "if": under the twin predicate, `K_i ⊆ D_i` at `T = {0, 1}`, over any commutative
ring. -/
theorem K_eq_D_of (i : V) (h : TwinCond G i) :
    ∀ d ∈ Kone (R := R) G {0, 1} i, ∀ k, k ≠ i → d k = 0 := by
  intro d hd
  obtain ⟨γ, hγ⟩ := pin01_off G i d hd.1
  suffices hg : γ = 0 ∨ ∀ k, ¬ G.Adj i k by
    intro k hk
    rw [hγ k hk]
    rcases hg with hg | hg
    · simp [hg]
    · have : ¬ G.Adj k i := fun h' => hg k h'.symm
      simp [SimpleGraph.adjMatrix_apply, this]
  rcases h with hiso | ⟨j, hji, hsub, hne⟩
  · exact Or.inr hiso
  left
  obtain ⟨e, he, hde⟩ := hd.2 j hji
  obtain ⟨γ', hγ'⟩ := pin01_off G j e he
  have key : ∀ k, k ≠ i → k ≠ j → γ * G.adjMatrix R k i = γ' * G.adjMatrix R k j := by
    intro k hki hkj
    have := hde k hki
    rw [hγ k hki, hγ' k hkj] at this
    exact congrArg Prod.fst this
  have hdist : ∃ k, k ≠ i ∧ k ≠ j ∧ ¬ (G.Adj i k ↔ G.Adj j k) := by
    by_contra hc
    push Not at hc
    apply hne
    ext k
    simp only [Set.mem_sdiff, SimpleGraph.mem_neighborSet, Set.mem_singleton_iff]
    by_cases hki : k = i
    · subst hki; simp
    · by_cases hkj : k = j
      · subst hkj; simp
      · simp only [hc k hki hkj, hki, hkj, not_false_eq_true, and_true]
  obtain ⟨k0, hk0i, hk0j, hk0⟩ := hdist
  have e0 := key k0 hk0i hk0j
  by_cases ha : G.Adj i k0
  · have hb : ¬ G.Adj k0 j := fun hb => hk0 ⟨fun _ => hb.symm, fun _ => ha⟩
    have ha' : G.Adj k0 i := ha.symm
    simpa [SimpleGraph.adjMatrix_apply, ha', hb] using e0
  · have hb : G.Adj k0 j := by
      by_contra hb
      exact hk0 ⟨fun h' => absurd h' ha, fun h' => absurd h'.symm hb⟩
    have ha' : ¬ G.Adj k0 i := fun h' => ha h'.symm
    have hγ'0 : γ' = 0 := by simpa [SimpleGraph.adjMatrix_apply, ha', hb] using e0.symm
    obtain ⟨k1, hk1, hk1j⟩ := Set.not_subset.1 hsub
    have hk1i : k1 ≠ i := (G.ne_of_adj hk1).symm
    have hk1j' : k1 ≠ j := by simpa using hk1j
    have e1 := key k1 hk1i hk1j'
    have hk1' : G.Adj k1 i := (show G.Adj i k1 from hk1).symm
    simpa [SimpleGraph.adjMatrix_apply, hk1', hγ'0] using e1

/-- TW, "only if": over a nontrivial commutative ring, if `K_i ⊆ D_i` at `T = {0, 1}` then the
twin predicate holds. Witness: `(A e_i, 0) ∈ K_i \ D_i` otherwise. -/
theorem K_eq_D_only_if [Nontrivial R] (i : V)
    (h : ∀ d ∈ Kone (R := R) G {0, 1} i, ∀ k, k ≠ i → d k = 0) : TwinCond G i := by
  by_contra hn
  unfold TwinCond at hn
  push Not at hn
  obtain ⟨⟨k, hk⟩, hj⟩ := hn
  let d : V → R × R := fun k => (G.adjMatrix R k i, 0)
  have hdpin : d ∈ Pin (R := R) G {0, 1} i :=
    (mem_pin01 G i d).2 ⟨0, 0, 1, funext fun k => by
      show G.adjMatrix R k i =
        (((0 : R) • unitv i + (1 : R) • (G.adjMatrix R *ᵥ unitv i) : V → R)) k
      rw [zero_smul, one_smul, zero_add, BornWindow.col_apply],
      funext fun k => by show (0 : R) = (((0 : R) • unitv i : V → R)) k; simp⟩
  have hdK : d ∈ Kone (R := R) G {0, 1} i := by
    refine ⟨hdpin, fun j hji => ?_⟩
    by_cases hs : G.neighborSet i ⊆ {j}
    · refine ⟨fun k => (G.adjMatrix R j i * unitv j k, 0), (mem_pin01 G j _).2
        ⟨G.adjMatrix R j i, 0, 0, funext fun k => by
          simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, zero_mul, add_zero],
          funext fun k => by show (0 : R) = (((0 : R) • unitv j : V → R)) k; simp⟩,
        fun k hki => ?_⟩
      by_cases hkj : k = j
      · subst hkj; simp [d, unitv]
      · have : ¬ G.Adj k i := fun ha => hkj (hs (show G.Adj i k from ha.symm))
        simp [d, unitv, hkj, SimpleGraph.adjMatrix_apply, this]
    · have heq := hj j hji hs
      refine ⟨fun k => (G.adjMatrix R j i * unitv j k + G.adjMatrix R k j, 0), (mem_pin01 G j _).2
        ⟨G.adjMatrix R j i, 0, 1, funext fun k => by
          simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, one_mul, BornWindow.col_apply],
          funext fun k => by show (0 : R) = (((0 : R) • unitv j : V → R)) k; simp⟩,
        fun k hki => ?_⟩
      by_cases hkj : k = j
      · subst hkj; simp [d, unitv]
      · have hiff : G.Adj k i ↔ G.Adj k j := by
          have := congrArg (k ∈ ·) heq
          simp only [Set.mem_sdiff, SimpleGraph.mem_neighborSet, Set.mem_singleton_iff, hki,
            hkj, not_false_eq_true, and_true, eq_iff_iff] at this
          rw [G.adj_comm k i, G.adj_comm k j]
          exact this
        simp [d, unitv, hkj, SimpleGraph.adjMatrix_apply, hiff]
  have h0 := h d hdK k (G.ne_of_adj hk).symm
  have h1 : (d k).1 = 1 := by simp [d, SimpleGraph.adjMatrix_apply, hk.symm]
  rw [h0] at h1
  exact zero_ne_one h1

theorem K_eq_D_iff [Nontrivial R] (i : V) :
    (∀ d ∈ Kone (R := R) G {0, 1} i, ∀ k, k ≠ i → d k = 0) ↔ TwinCond G i :=
  ⟨K_eq_D_only_if G i, K_eq_D_of G i⟩

/-- Under the twin predicate at every site, `ℓ^K_t = 0` whenever `ℓ_t = 0`. -/
theorem ellK_of_ell (htw : ∀ i, TwinCond G i) (t : ℕ)
    (hℓ : ∀ g : V → R, (∀ i, g ∈ Img G i t) → g = 0) (g : V → R)
    (hg : ∀ i, ∃ d ∈ Kone (R := R) G {0, 1} i, slice G t d = g) : g = 0 :=
  hℓ g fun i => by
    obtain ⟨d, hd, rfl⟩ := hg i
    exact slice_D_mem_img G (fun k hk => K_eq_D_of G i (htw i) d hd k hk) t

end twin

/-! ### FW -/

section fw

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R] [Fintype R] [DecidableEq R]
variable {𝕜 H : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- FH with R and TW on graphs, under a `{0, 1}`-diagonal decomposition: with the twin predicate
at every site, `HM2`, `det` at `{0, 1, t}` and `ℓ_t = 0`, the readout at `t` acts on each `S_x`
as the indicator of `C_t x`. -/
theorem fh_graph (M : Model 𝕜 H V R) (Sx : (V → R × R) → Submodule 𝕜 H)
    (hd : Decomp G M {0, 1} Sx) (hm2 : HM2 M) (htw : ∀ i, TwinCond G i) {t : ℕ}
    (hf : ∀ s, (s = 0 ∨ s = 1 ∨ s = t) → M.f s = slice G s)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (ht : t ∈ M.T)
    (hℓ : ∀ g : V → R, (∀ i, g ∈ Img G i t) → g = 0)
    (x : V → R × R) (w : H) (hw : w ∈ Sx x) (y : V → R) :
    (M.Q t).P y w = if y = slice G t x then w else 0 := by
  have hR0 := supp_le_pin G M {0, 1} Sx hd
    (fun s hs => hf s (by simp only [Finset.mem_insert, Finset.mem_singleton] at hs; omega))
    (fun s hs => by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hs
      rcases hs with rfl | rfl
      · exact h0
      · exact h1)
  have hR := refine_supp M Sx hd.ind hm2 (Pin (R := R) G {0, 1}) hR0
  refine fh G M Sx hd.sub hd.ind D (fun _ => le_rfl)
    (fun i x => (hR i x).trans (blk_mono Sx fun z hz =>
      fun k hk => K_eq_D_of G i (htw i) (z - x) hz k hk))
    (hf t (by omega)) ht (fun g hg => hℓ g fun i => ?_) x w hw y
  obtain ⟨d, hd', rfl⟩ := hg i
  exact slice_D_mem_img G hd' t

theorem P_diag_of_fixed {Y : Type*} [Fintype Y] [DecidableEq Y] (Q : PVM 𝕜 H Y) (y0 : Y) (w : H)
    (h : Q.P y0 w = w) (y : Y) : Q.P y w = if y = y0 then w else 0 := by
  split_ifs with hy
  · subst hy; exact h
  · rw [← h, ← Module.End.mul_apply, Q.orth y y0 hy, LinearMap.zero_apply]

theorem P_fixed_Spt01 (M : Model 𝕜 H V R) (x : V → R × R) (w : H) (hw : w ∈ Spt01 G M x) :
    w ∈ M.S ∧ (M.Q 0).P (slice G 0 x) w = w ∧ (M.Q 1).P (slice G 1 x) w = w := by
  simp only [Spt01, Submodule.mem_inf, Submodule.mem_iInf, LinearMap.mem_eqLocus,
    LinearMap.id_apply] at hw
  obtain ⟨hwS, hk⟩ := hw
  refine ⟨hwS, ?_, ?_⟩
  · rw [P_eq_fixed']
    exact PVM.ev_forall_fixed _ (slice G 0 x) w _ fun k _ => (hk k).1
  · rw [P_eq_fixed']
    exact PVM.ev_forall_fixed _ (slice G 1 x) w _ fun k _ => (hk k).2

/-- The labels `(C_0 x, C_1 x)` are injective. -/
theorem slice01_inj {x x' : V → R × R} (h0 : slice G 0 x' = slice G 0 x)
    (h1 : slice G 1 x' = slice G 1 x) : x' = x := by
  have hc : (fun k => (x' k).2) = fun k => (x k).2 := h0
  funext k
  refine Prod.ext ?_ (congrFun hc k)
  have := congrFun h1 k
  simp only [slice, Function.iterate_one, step] at this
  rw [hc] at this
  exact sub_right_inj.1 this

/-- BORN-GRAPH's joint eigenspaces of the short window are a `{0, 1}`-diagonal decomposition. -/
theorem spt01_decomp (hcond : ∀ k l, ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ G.Adj l i) (M : Model 𝕜 H V R)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hf0 : M.f 0 = slice G 0) (hf1 : M.f 1 = slice G 1) :
    Decomp G M {0, 1} (Spt01 G M) where
  le := S_le_iSup_Spt01 G M h0 h1 (fun x => by rw [hf0]; rfl) (fun x => by rw [hf1]) hcond
  sub := fun _ => inf_le_left
  ind := by
    refine indep_of_proj (fun x => (M.Q 0).P (slice G 0 x) * (M.Q 1).P (slice G 1 x))
      (fun x w hw => ?_) (fun x x' hne w hw => ?_)
    · obtain ⟨-, hp0, hp1⟩ := P_fixed_Spt01 G M x w hw
      rw [Module.End.mul_apply, hp1, hp0]
    · obtain ⟨-, hp0, hp1⟩ := P_fixed_Spt01 G M x' w hw
      rw [Module.End.mul_apply]
      by_cases e1 : slice G 1 x = slice G 1 x'
      · have e0 : slice G 0 x ≠ slice G 0 x' := fun e0 => hne (slice01_inj G e0.symm e1.symm)
        rw [e1, hp1, ← hp0, ← Module.End.mul_apply, (M.Q 0).orth _ _ e0, LinearMap.zero_apply]
      · have hz : (M.Q 1).P (slice G 1 x) w = 0 := by
          rw [← hp1, ← Module.End.mul_apply, (M.Q 1).orth _ _ e1, LinearMap.zero_apply]
        rw [hz, map_zero]
  diag := by
    intro s hs x w hw y
    obtain ⟨-, hp0, hp1⟩ := P_fixed_Spt01 G M x w hw
    simp only [Finset.mem_insert, Finset.mem_singleton] at hs
    rcases hs with rfl | rfl
    · exact P_diag_of_fixed _ _ w hp0 y
    · exact P_diag_of_fixed _ _ w hp1 y

/-- FW. On graphs with B's window condition and the twin predicate at every site, under `HM2`
and `det` at `{0, 1, s, t}` with `ℓ_s = ℓ_t = 0`, the readouts at `s` and `t` commute on `S`.
Over any finite commutative ring. -/
theorem fw_readouts_commute (hcond : ∀ k l, ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ G.Adj l i)
    (htw : ∀ i, TwinCond G i) (M : Model 𝕜 H V R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = s ∨ r = t) → M.f r = slice G r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T) (hm2 : HM2 M)
    (hℓs : ∀ g : V → R, (∀ i, g ∈ Img G i s) → g = 0)
    (hℓt : ∀ g : V → R, (∀ i, g ∈ Img G i t) → g = 0) (y y' : V → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  have hd := spt01_decomp G hcond M h0 h1 (hf 0 (by omega)) (hf 1 (by omega))
  have hacts : ∀ r, (∀ q, (q = 0 ∨ q = 1 ∨ q = r) → M.f q = slice G q) → r ∈ M.T →
      (∀ g : V → R, (∀ i, g ∈ Img G i r) → g = 0) → ∀ z x, Acts01 ((M.Q r).P z) (Spt01 G M x) := by
    intro r hfr hr hℓr z x
    by_cases hz : z = slice G r x
    · exact Or.inl fun v hv => by
        rw [fh_graph G M _ hd hm2 htw hfr h0 h1 hr hℓr x v hv, if_pos hz]
    · exact Or.inr fun v hv => by
        rw [fh_graph G M _ hd hm2 htw hfr h0 h1 hr hℓr x v hv, if_neg hz]
  intro w hw
  exact eq_on_iSup _ ((M.Q s).P y * (M.Q t).P y') ((M.Q t).P y' * (M.Q s).P y)
    (fun x => (hacts s (fun q hq => hf q (by omega)) hs hℓs y x).comm
      (hacts t (fun q hq => hf q (by omega)) ht hℓt y' x)) w (hd.le hw)

end fw

/-! ### FW instances -/

section instances

variable {R : Type*} [CommRing R] [Fintype R] [DecidableEq R]
variable {𝕜 H : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- FW on two-dimensional tori with all sides even and at least four, over any finite
commutative ring, for every pair of times. -/
theorem torus2_fw (n₁ n₂ : ℕ) (he₁ : Even (n₁ + 4)) (he₂ : Even (n₂ + 4))
    [DecidableRel ((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))).Adj]
    (M : Model 𝕜 H (Fin (n₁ + 4) × Fin (n₂ + 4)) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = s ∨ r = t) →
      M.f r = slice ((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
        (SimpleGraph.cycleGraph (n₂ + 2 + 2))) r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T) (hm2 : HM2 M)
    (y y' : Fin (n₁ + 4) × Fin (n₂ + 4) → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  classical
  have hfar := box_far (G := SimpleGraph.cycleGraph (n₁ + 2 + 2))
    (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_far2 n₁) (cyc_two n₂)
  have hnb := box_neighbour (SimpleGraph.cycleGraph (n₁ + 2 + 2))
    (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_neighbour (n₁ + 2))
  exact fw_readouts_commute _ (hcond_of_far hfar hnb) (fun i => twinCond_of_far _ i (hfar i) (hnb i))
    M hf h0 h1 hs ht hm2 (torus2_common_image_trivial (n₁ + 2) (n₂ + 2) he₁ he₂ s)
    (torus2_common_image_trivial (n₁ + 2) (n₂ + 2) he₁ he₂ t) y y'

/-- FW on three-dimensional tori with all sides even and at least four, over any finite
commutative ring, for every pair of times. -/
theorem torus3_fw (n₁ n₂ n₃ : ℕ) (he₁ : Even (n₁ + 4)) (he₂ : Even (n₂ + 4))
    (he₃ : Even (n₃ + 4))
    [DecidableRel (((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))).boxProd (SimpleGraph.cycleGraph (n₃ + 2 + 2))).Adj]
    (M : Model 𝕜 H ((Fin (n₁ + 4) × Fin (n₂ + 4)) × Fin (n₃ + 4)) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = s ∨ r = t) →
      M.f r = slice (((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
        (SimpleGraph.cycleGraph (n₂ + 2 + 2))).boxProd (SimpleGraph.cycleGraph (n₃ + 2 + 2))) r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T) (hm2 : HM2 M)
    (y y' : (Fin (n₁ + 4) × Fin (n₂ + 4)) × Fin (n₃ + 4) → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  classical
  have hfar2 := box_far (G := SimpleGraph.cycleGraph (n₁ + 2 + 2))
    (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_far2 n₁) (cyc_two n₂)
  have hnb2 := box_neighbour (SimpleGraph.cycleGraph (n₁ + 2 + 2))
    (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_neighbour (n₁ + 2))
  have hfar := box_far (G := (SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))) (H := SimpleGraph.cycleGraph (n₃ + 2 + 2))
    (fun j => by obtain ⟨i, h, h', -⟩ := hfar2 j; exact ⟨i, h, h'⟩) (cyc_two n₃)
  have hnb := box_neighbour ((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))) (H := SimpleGraph.cycleGraph (n₃ + 2 + 2)) hnb2
  exact fw_readouts_commute _ (hcond_of_far hfar hnb) (fun i => twinCond_of_far _ i (hfar i) (hnb i))
    M hf h0 h1 hs ht hm2 (torus3_common_image_trivial (n₁ + 2) (n₂ + 2) (n₃ + 2) he₁ he₂ he₃ s)
    (torus3_common_image_trivial (n₁ + 2) (n₂ + 2) (n₃ + 2) he₁ he₂ he₃ t) y y'

/-- A graph on `Fin n` from a symmetric, loopless Boolean table. -/
def graphOf {n : ℕ} (b : Fin n → Fin n → Bool) (hs : ∀ a c, b a c = b c a)
    (hl : ∀ a, b a a = false) : SimpleGraph (Fin n) where
  Adj a c := b a c = true
  symm := ⟨fun a c (h : b a c = true) => by rw [hs]; exact h⟩
  loopless := ⟨fun a (h : b a a = true) => by rw [hl] at h; exact Bool.false_ne_true h⟩

instance {n : ℕ} (b : Fin n → Fin n → Bool) (hs : ∀ a c, b a c = b c a)
    (hl : ∀ a, b a a = false) : DecidableRel (graphOf b hs hl).Adj :=
  fun a c => inferInstanceAs (Decidable (b a c = true))

/-- `K_{3,3}`: sites `0, 1, 2` on one side and `3, 4, 5` on the other. -/
abbrev K33 : SimpleGraph (Fin 6) :=
  graphOf (fun a c => decide (a.val < 3) != decide (c.val < 3)) (by decide) (by decide)

/-- The cube: sites `0, …, 7`, adjacent when their binary labels differ in one bit. -/
abbrev cube : SimpleGraph (Fin 8) :=
  graphOf (fun a c => (if a.val % 2 = c.val % 2 then 0 else 1) +
      (if a.val / 2 % 2 = c.val / 2 % 2 then 0 else 1) +
      (if a.val / 4 % 2 = c.val / 4 % 2 then 0 else 1) == 1) (by decide) (by decide)

/-- FW on `K_{3,3}`, over any finite commutative ring, for every pair of times. -/
theorem K33_fw (M : Model 𝕜 H (Fin 6) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = s ∨ r = t) → M.f r = slice K33 r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T) (hm2 : HM2 M)
    (y y' : Fin 6 → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  let κ : Fin 6 → ZMod 2 := fun a => if a.val < 3 then 0 else 1
  have hκ : ∀ a b, K33.Adj a b → κ a ≠ κ b := by decide
  have hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y := by decide
  exact fw_readouts_commute K33 (by decide) (fun i => twinCond_of_D K33 i (by revert i; unfold TwinCondD; decide))
    M hf h0 h1 hs ht hm2 (common_image_trivial K33 κ hκ hpart s)
    (common_image_trivial K33 κ hκ hpart t) y y'

/-- FW on the cube, over any finite commutative ring, for every pair of times. -/
theorem cube_fw (M : Model 𝕜 H (Fin 8) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = s ∨ r = t) → M.f r = slice cube r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T) (hm2 : HM2 M)
    (y y' : Fin 8 → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  let κ : Fin 8 → ZMod 2 := fun a => if (a.val % 2 + a.val / 2 % 2 + a.val / 4 % 2) % 2 = 0
    then 0 else 1
  have hκ : ∀ a b, cube.Adj a b → κ a ≠ κ b := by decide
  have hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y := by decide
  exact fw_readouts_commute cube (by decide) (fun i => twinCond_of_D cube i (by revert i; unfold TwinCondD; decide))
    M hf h0 h1 hs ht hm2 (common_image_trivial cube κ hκ hpart s)
    (common_image_trivial cube κ hκ hpart t) y y'

/-- FW on C6, over any finite commutative ring, for every pair of times. -/
theorem C6_fw [DecidableRel (SimpleGraph.cycleGraph 6).Adj] (M : Model 𝕜 H (Fin 6) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = s ∨ r = t) → M.f r = slice (SimpleGraph.cycleGraph 6) r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T) (hm2 : HM2 M)
    (y y' : Fin 6 → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  let κ : Fin 6 → ZMod 2 := fun a => if a.val % 2 = 0 then 0 else 1
  have hκ : ∀ a b, (SimpleGraph.cycleGraph 6).Adj a b → κ a ≠ κ b := by
    simp only [SimpleGraph.cycleGraph_adj]; decide
  have hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y := by decide
  have hcond : ∀ k l, ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ (SimpleGraph.cycleGraph 6).Adj l i := by
    simp only [SimpleGraph.cycleGraph_adj]; decide
  have htw : ∀ i, TwinCond (SimpleGraph.cycleGraph 6) i := fun i => twinCond_of_D _ i (by
    revert i; simp only [TwinCondD, SimpleGraph.cycleGraph_adj]; decide)
  exact fw_readouts_commute _ hcond htw M hf h0 h1 hs ht hm2
    (common_image_trivial _ κ hκ hpart s) (common_image_trivial _ κ hκ hpart t) y y'

/-- C4, given a `{0, 1}`-diagonal decomposition (B's window condition fails on C4): under `HM2`
and `det` at `{0, 1, t}`, the readout at `t` is diagonal on each `S_x`, at every `t`; and
`ℓ^K_t = 0` at every `t`, over any commutative ring. -/
theorem C4_fh [DecidableRel (SimpleGraph.cycleGraph 4).Adj] (M : Model 𝕜 H (Fin 4) R)
    (Sx : (Fin 4 → R × R) → Submodule 𝕜 H) (hd : Decomp (SimpleGraph.cycleGraph 4) M {0, 1} Sx)
    (hm2 : HM2 M) {t : ℕ}
    (hf : ∀ s, (s = 0 ∨ s = 1 ∨ s = t) → M.f s = slice (SimpleGraph.cycleGraph 4) s)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (ht : t ∈ M.T)
    (x : Fin 4 → R × R) (w : H) (hw : w ∈ Sx x) (y : Fin 4 → R) :
    (M.Q t).P y w = if y = slice (SimpleGraph.cycleGraph 4) t x then w else 0 := by
  let κ : Fin 4 → ZMod 2 := fun a => if a.val % 2 = 0 then 0 else 1
  have hκ : ∀ a b, (SimpleGraph.cycleGraph 4).Adj a b → κ a ≠ κ b := by
    simp only [SimpleGraph.cycleGraph_adj]; decide
  have hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y := by decide
  have htw : ∀ i, TwinCond (SimpleGraph.cycleGraph 4) i := fun i => twinCond_of_D _ i (by
    revert i; simp only [TwinCondD, SimpleGraph.cycleGraph_adj]; decide)
  exact fh_graph _ M Sx hd hm2 htw hf h0 h1 ht
    (common_image_trivial _ κ hκ hpart t) x w hw y

theorem C4_ellK [DecidableRel (SimpleGraph.cycleGraph 4).Adj] {R : Type*} [CommRing R] (t : ℕ)
    (g : Fin 4 → R)
    (hg : ∀ i, ∃ d ∈ Kone (R := R) (SimpleGraph.cycleGraph 4) {0, 1} i,
      slice (SimpleGraph.cycleGraph 4) t d = g) : g = 0 := by
  let κ : Fin 4 → ZMod 2 := fun a => if a.val % 2 = 0 then 0 else 1
  have hκ : ∀ a b, (SimpleGraph.cycleGraph 4).Adj a b → κ a ≠ κ b := by
    simp only [SimpleGraph.cycleGraph_adj]; decide
  have hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y := by decide
  have htw : ∀ i, TwinCond (SimpleGraph.cycleGraph 4) i := fun i => twinCond_of_D _ i (by
    revert i; simp only [TwinCondD, SimpleGraph.cycleGraph_adj]; decide)
  exact ellK_of_ell _ htw t (common_image_trivial _ κ hκ hpart t) g hg

end instances

/-! ### K-nonvac: the classical model -/

section classical

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R] [Fintype R] [DecidableEq R]
variable (𝕜 : Type*) [CommRing 𝕜]

/-- The classical readout at `t`: multiplication by the indicator of `C_t z = y`. -/
def clP (t : ℕ) (y : V → R) : Module.End 𝕜 ((V → R × R) → 𝕜) where
  toFun φ z := if slice G t z = y then φ z else 0
  map_add' φ ψ := by funext z; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c φ := by
    funext z; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; split_ifs <;> simp

theorem clP_apply (t : ℕ) (y : V → R) (φ : (V → R × R) → 𝕜) (z : V → R × R) :
    clP G 𝕜 t y φ z = if slice G t z = y then φ z else 0 := rfl

def clQ (t : ℕ) : PVM 𝕜 ((V → R × R) → 𝕜) (V → R) where
  P := clP G 𝕜 t
  idem y := LinearMap.ext fun φ => funext fun z => by
    simp only [Module.End.mul_apply, clP_apply]; split_ifs <;> rfl
  orth y y' h := LinearMap.ext fun φ => funext fun z => by
    simp only [Module.End.mul_apply, clP_apply, LinearMap.zero_apply, Pi.zero_apply]
    split_ifs with h1 h2 <;> first | rfl | exact absurd (h1.symm.trans h2) h
  total := LinearMap.ext fun φ => funext fun z => by
    simp only [LinearMap.sum_apply, Finset.sum_apply, clP_apply, Module.End.one_apply,
      Finset.sum_ite_eq, Finset.mem_univ, if_true]

theorem clQ_ev (t : ℕ) (B : Finset (V → R)) (φ : (V → R × R) → 𝕜) (z : V → R × R) :
    (clQ G 𝕜 t).ev B φ z = if slice G t z ∈ B then φ z else 0 := by
  simp only [PVM.ev, clQ, LinearMap.sum_apply, Finset.sum_apply, clP_apply, Finset.sum_ite_eq]

/-- The functions supported on `F`. -/
def clSupp (F : Set (V → R × R)) : Submodule 𝕜 ((V → R × R) → 𝕜) where
  carrier := {φ | ∀ z, z ∉ F → φ z = 0}
  add_mem' ha hb z hz := by simp [ha z hz, hb z hz]
  zero_mem' _ _ := rfl
  smul_mem' c φ h z hz := by simp [h z hz]

theorem single_mem_clSupp {F : Set (V → R × R)} {z : V → R × R} (hz : z ∈ F) (a : 𝕜) :
    Pi.single z a ∈ clSupp 𝕜 F := fun z' hz' => by
  have : z' ≠ z := fun h => hz' (h ▸ hz)
  simp [this]

theorem eq_sum_single (φ : (V → R × R) → 𝕜) : φ = ∑ z, Pi.single z (φ z) :=
  (Finset.univ_sum_single φ).symm

/-- The classical model: point basis, classical readouts at every time, supports the functions on
the fibres, `S` everything. -/
def clModel : Model 𝕜 ((V → R × R) → 𝕜) V R where
  Q := clQ G 𝕜
  f := slice G
  T := Set.univ
  Supp i x := clSupp 𝕜 (fib i x)
  S := ⊤
  hm i := by
    refine le_antisymm (fun φ _ => ?_) le_top
    rw [eq_sum_single 𝕜 φ]
    exact Submodule.sum_mem _ fun z _ =>
      Submodule.mem_iSup_of_mem z (single_mem_clSupp 𝕜 (show z ∈ fib i z from fun _ _ => rfl) _)
  det t _ B i x hB w hw := by
    funext z
    rw [clQ_ev]
    by_cases hz : z ∈ fib i x
    · rw [if_pos (hB z hz)]
    · rw [hw z hz]; simp

/-- K-nonvac: the classical model carries a `T`-diagonal decomposition for every `T` (the
functions supported at one configuration) and meets `HM2`; its `hm` and `det` (at every time)
are fields of the model. -/
theorem classical_meets (T : Finset ℕ) :
    Decomp G (clModel (R := R) G 𝕜) T (fun x => clSupp 𝕜 ({x} : Set (V → R × R))) ∧
      HM2 (clModel (R := R) G 𝕜) := by
  refine ⟨⟨fun φ _ => ?_, fun _ => le_top, ?_, ?_⟩, ?_⟩
  · rw [eq_sum_single 𝕜 φ]
    exact Submodule.sum_mem _ fun z _ =>
      Submodule.mem_iSup_of_mem z
        (single_mem_clSupp 𝕜 (show z ∈ ({z} : Set (V → R × R)) from rfl) _)
  · refine indep_of_proj (fun x => LinearMap.single 𝕜 (fun _ => 𝕜) x ∘ₗ LinearMap.proj x)
      (fun x w hw => ?_) (fun x x' hne w hw => ?_)
    · funext z
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_proj,
        Function.eval, LinearMap.coe_single]
      by_cases hz : z = x
      · subst hz; simp
      · rw [Pi.single_eq_of_ne hz, hw z hz]
    · have : w x = 0 := hw x hne.symm
      simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.coe_proj,
        Function.eval, LinearMap.coe_single, this, Pi.single_zero]
  · intro s _ x w hw y
    funext z
    show clP G 𝕜 s y w z = _
    rw [clP_apply]
    by_cases hz : z = x
    · subst hz
      by_cases hy : y = slice G s z
      · simp [hy]
      · simp [hy, Ne.symm hy]
    · have : w z = 0 := hw z hz
      split_ifs <;> simp [this]
  · intro i j _ x φ hφ
    rw [eq_sum_single 𝕜 φ]
    refine Submodule.sum_mem _ fun z _ => ?_
    by_cases hz : z ∈ fib i x
    · exact Submodule.mem_iSup_of_mem z (Submodule.mem_iSup_of_mem hz
        (single_mem_clSupp 𝕜 (show z ∈ fib j z from fun _ _ => rfl) _))
    · rw [show φ z = 0 from hφ z hz, Pi.single_zero]
      exact Submodule.zero_mem _

end classical

end BornHM

#print axioms BornHM.blk_inf
#print axioms BornHM.indep_of_proj
#print axioms BornHM.iInter_refineK
#print axioms BornHM.supp_le_pin
#print axioms BornHM.refine_supp
#print axioms BornHM.fh
#print axioms BornHM.fh_spec
#print axioms BornHM.fh_spec'
#print axioms BornHM.twinCond_of_D
#print axioms BornHM.twinCond_of_far
#print axioms BornHM.K_eq_D_of
#print axioms BornHM.K_eq_D_only_if
#print axioms BornHM.K_eq_D_iff
#print axioms BornHM.ellK_of_ell
#print axioms BornHM.fh_graph
#print axioms BornHM.spt01_decomp
#print axioms BornHM.fw_readouts_commute
#print axioms BornHM.torus2_fw
#print axioms BornHM.torus3_fw
#print axioms BornHM.K33_fw
#print axioms BornHM.cube_fw
#print axioms BornHM.C6_fw
#print axioms BornHM.C4_fh
#print axioms BornHM.C4_ellK
#print axioms BornHM.classical_meets
