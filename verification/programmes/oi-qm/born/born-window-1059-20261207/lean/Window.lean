import Mathlib
import Parity
import GraphParity

/-!
# Pinned readout windows

The model class is `BornParity.T3.Model` (fields `hm` and `det`).

* `pinned_window` (G1, abstract form): if, for each site `i`, a list of events at times in the
  window, each depending only on the coordinates off `i` and certain on `x`, pins every
  preparation free at `i` into a set whose time-`t` slices determine `f t x`, then the readout
  at `t` acts on every `w ∈ S` that the window readouts fix at `x` as the indicator of `f t x`.
  `P_on_Spt'` derives BornParity's `P_on_Spt` from it (K-spec).
* `pinned_window_graph` (G1 on graphs): the pinned module `N_i^T = Pin G T i` and the pinned
  common image `ℓ^T_t` (`EllPin G T t`); `ℓ^T_t = 0` makes the readout at `t` diagonal on the
  vectors the readouts at `T` fix.
* L1 (`mem_pin01`, `pin01_image`): `N_i^{01}` and `C_t N_i^{01} = span{U_{t+1}, U_t, U_{t-1}} e_i`;
  `ell01_two_zero`: `ℓ^{01}_2 = 0` when every site has a site at distance at least three.
* L2 (`pin012_sub_D_of`, `pin012_sub_D_only_if`, `pin012_sub_D_iff`), over a field.
* W (`window_readouts_commute`): readouts at `s` and `t` commute on `S` from `det` at
  `{0, 1, 2, s, t}`, on a stated class of graphs; box products and tori as instances.
-/

namespace BornWindow

set_option linter.unusedSectionVars false

open BornParity.T3

section abstract

variable {R H ι A : Type*} [CommRing R] [AddCommGroup H] [Module R H]
  [Fintype ι] [DecidableEq ι] [Fintype A] [DecidableEq A]

/-- The product of the window events, in list order. -/
def prodEv (M : Model R H ι A) : List (ℕ × Finset (ι → A)) → Module.End R H
  | [] => 1
  | e :: l => (M.Q e.1).ev e.2 * prodEv M l

theorem prodEv_fix (M : Model R H ι A) (w : H) :
    ∀ l : List (ℕ × Finset (ι → A)), (∀ e ∈ l, (M.Q e.1).ev e.2 w = w) → prodEv M l w = w
  | [], _ => rfl
  | e :: l, h => by
    simp only [prodEv, Module.End.mul_apply]
    rw [prodEv_fix M w l fun e' he' => h e' (List.mem_cons_of_mem _ he'),
      h e List.mem_cons_self]

/-- On the support of a preparation free at `i`, the product of events that depend only on the
coordinates off `i` acts as the identity if each is certain on it, and as zero otherwise. -/
theorem prodEv_on_supp (M : Model R H ι A) (i : ι) (x : ι → A × A) :
    ∀ l : List (ℕ × Finset (ι → A)), (∀ e ∈ l, e.1 ∈ M.T ∧ M.OffDep e.1 i e.2) →
      ∀ u ∈ M.Supp i x,
        prodEv M l u = if ∀ e ∈ l, M.f e.1 x ∈ e.2 then u else 0
  | [], _, u, _ => by simp [prodEv]
  | e :: l, h, u, hu => by
    have ih := prodEv_on_supp M i x l (fun e' he' => h e' (List.mem_cons_of_mem _ he')) u hu
    obtain ⟨he, hoff⟩ := h e List.mem_cons_self
    simp only [prodEv, Module.End.mul_apply, ih, List.forall_mem_cons]
    by_cases hl : ∀ e ∈ l, M.f e.1 x ∈ e.2
    · rw [if_pos hl]
      by_cases hx : M.f e.1 x ∈ e.2
      · rw [if_pos ⟨hx, hl⟩]
        exact M.det e.1 he e.2 i x (fun x' hx' => (hoff x x' hx').2 hx) u hu
      · rw [if_neg (fun h' => hx h'.1)]
        exact M.det0 he (fun x' hx' h' => hx ((hoff x x' hx').1 h')) u hu
    · rw [if_neg hl, if_neg (fun h' => hl h'.2), map_zero]

/-- Pinning step: an event at time `t` that is certain on every fibre free at `i` through a
point pinned by the window events acts as the identity on each `w ∈ S` the window events fix. -/
theorem pin_core (M : Model R H ι A) (i : ι) (l : List (ℕ × Finset (ι → A)))
    (hl : ∀ e ∈ l, e.1 ∈ M.T ∧ M.OffDep e.1 i e.2) {t : ℕ} (ht : t ∈ M.T)
    (E : Finset (ι → A))
    (hE : ∀ x'', (∀ e ∈ l, M.f e.1 x'' ∈ e.2) → ∀ x' ∈ fib i x'', M.f t x' ∈ E)
    (w : H) (hw : w ∈ M.S) (hwl : ∀ e ∈ l, (M.Q e.1).ev e.2 w = w) :
    (M.Q t).ev E w = w := by
  have key : ∀ u ∈ M.S, (M.Q t).ev E (prodEv M l u) = prodEv M l u := by
    rw [M.hm i]
    refine eq_on_iSup _ ((M.Q t).ev E * prodEv M l) (prodEv M l) fun x'' u hu => ?_
    simp only [Module.End.mul_apply]
    rw [prodEv_on_supp M i x'' l hl u hu]
    split_ifs with hall
    · exact M.det t ht E i x'' (hE x'' hall) u hu
    · exact map_zero _
  have := key w hw
  rwa [prodEv_fix M w l hwl] at this

/-- G1, abstract form. For each site `i`, `W i` lists events at times of the window, each
depending only on the coordinates off `i` and certain on `x`. If every outcome at time `t` that,
for each `i`, is the slice of a point of a fibre free at `i` through a configuration the events
of `W i` pin, equals `f t x` (the pinned common image is trivial), then the readout at `t` acts
on each `w ∈ S` fixed by the window readouts at `x` as the indicator of `f t x`. -/
theorem pinned_window (M : Model R H ι A) (W : ι → List (ℕ × Finset (ι → A)))
    (hW : ∀ i, ∀ e ∈ W i, e.1 ∈ M.T ∧ M.OffDep e.1 i e.2) {t : ℕ} (ht : t ∈ M.T)
    (x : ι → A × A) (hx : ∀ i, ∀ e ∈ W i, M.f e.1 x ∈ e.2)
    (hℓ : ∀ y, (∀ i, ∃ x'', (∀ e ∈ W i, M.f e.1 x'' ∈ e.2) ∧ ∃ x' ∈ fib i x'', M.f t x' = y) →
      y = M.f t x)
    (w : H) (hw : w ∈ M.S) (hwW : ∀ i, ∀ e ∈ W i, (M.Q e.1).P (M.f e.1 x) w = w) (y : ι → A) :
    (M.Q t).P y w = if y = M.f t x then w else 0 := by
  classical
  let E : ι → Finset (ι → A) := fun i => Finset.univ.filter fun y =>
    ∃ x'', (∀ e ∈ W i, M.f e.1 x'' ∈ e.2) ∧ ∃ x' ∈ fib i x'', M.f t x' = y
  have hG : ∀ i, (M.Q t).ev (E i) w = w := by
    intro i
    refine pin_core M i (W i) (hW i) ht (E i) (fun x'' hx'' x' hx' => ?_) w hw fun e he => ?_
    · simp only [E, Finset.mem_filter, Finset.mem_univ, true_and]
      exact ⟨x'', hx'', x', hx', rfl⟩
    · rw [← hwW i e he, ← Module.End.mul_apply, PVM.ev_mul_P _ (hx i e he)]
  have hz : ∀ y', y' ≠ M.f t x → (M.Q t).P y' w = 0 := by
    intro y' hy'
    by_cases hall : ∀ i, y' ∈ E i
    · exact absurd (hℓ y' fun i => by simpa [E] using hall i) hy'
    · simp only [not_forall] at hall
      obtain ⟨i, hi⟩ := hall
      rw [← hG i, ← Module.End.mul_apply, PVM.P_mul_ev_of_not _ hi, LinearMap.zero_apply]
  split_ifs with hy
  · subst hy
    have := (M.Q t).sum_apply w
    rwa [Finset.sum_eq_single (M.f t x) (fun y' _ hy' => hz y' hy') (by simp)] at this
  · exact hz y hy

theorem P_eq_fixed' {Y : Type*} [Fintype Y] [DecidableEq Y] (Q : PVM R H (ι → Y)) (y : ι → Y) :
    Q.P y = Q.ev (Finset.univ.filter fun z => ∀ k ∈ (Finset.univ : Finset ι), z k = y k) := by
  rw [← Q.ev_singleton]
  congr 1
  ext z
  simp [funext_iff]

/-- K-spec: BornParity's `P_on_Spt` (T3 (d)) follows from `pinned_window` with the window
`{t0, t1}` and, at each site `i`, the events fixing the coordinates off `i`. -/
theorem P_on_Spt' (M : Model R H ι A) {t0 t1 : ℕ} (h0 : t0 ∈ M.T) (h1 : t1 ∈ M.T)
    (hc : ∀ x, M.f t0 x = fun k => (x k).2) (hp : ∀ x, M.f t1 x = fun k => (x k).1)
    {t : ℕ} (ht : t ∈ M.T) (hℓ : M.EllTrivial t) (x : ι → A × A)
    (w : H) (hw : w ∈ M.Spt t0 t1 x) (y : ι → A) :
    (M.Q t).P y w = if y = M.f t x then w else 0 := by
  classical
  rw [Model.mem_Spt] at hw
  obtain ⟨hwS, hwk⟩ := hw
  let Bc : ι → Finset (ι → A) := fun i =>
    Finset.univ.filter fun z => ∀ k ∈ Finset.univ.erase i, z k = (x k).2
  let Bp : ι → Finset (ι → A) := fun i =>
    Finset.univ.filter fun z => ∀ k ∈ Finset.univ.erase i, z k = (x k).1
  let W : ι → List (ℕ × Finset (ι → A)) := fun i => [(t0, Bc i), (t1, Bp i)]
  have offc : ∀ i, M.OffDep t0 i (Bc i) := by
    intro i z z' hz'
    simp only [Bc, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, hc]
    exact forall_congr' fun k => by
      constructor
      · intro h hk; rw [← h hk, hz' k hk.1]
      · intro h hk; rw [← h hk, hz' k hk.1]
  have offp : ∀ i, M.OffDep t1 i (Bp i) := by
    intro i z z' hz'
    simp only [Bp, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, hp]
    exact forall_congr' fun k => by
      constructor
      · intro h hk; rw [← h hk, hz' k hk.1]
      · intro h hk; rw [← h hk, hz' k hk.1]
  have hW : ∀ i, ∀ e ∈ W i, e.1 ∈ M.T ∧ M.OffDep e.1 i e.2 := by
    intro i e he
    simp only [W, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl
    · exact ⟨h0, offc i⟩
    · exact ⟨h1, offp i⟩
  have hx : ∀ i, ∀ e ∈ W i, M.f e.1 x ∈ e.2 := by
    intro i e he
    simp only [W, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl
    · simp [Bc, hc]
    · simp [Bp, hp]
  have hPc : (M.Q t0).P (M.f t0 x) w = w := by
    rw [P_eq_fixed', hc]
    exact PVM.ev_forall_fixed _ (fun k => (x k).2) w _ fun k _ => (hwk k).1
  have hPp : (M.Q t1).P (M.f t1 x) w = w := by
    rw [P_eq_fixed', hp]
    exact PVM.ev_forall_fixed _ (fun k => (x k).1) w _ fun k _ => (hwk k).2
  refine pinned_window M W hW ht x hx (fun y' hy' => hℓ x y' fun i => ?_) w hwS
    (fun i e he => ?_) y
  · obtain ⟨x'', hx'', x', hx', rfl⟩ := hy' i
    refine ⟨x', fib_trans (fun k hk => ?_) hx', rfl⟩
    have hcx := hx'' (t0, Bc i) (by simp [W])
    have hpx := hx'' (t1, Bp i) (by simp [W])
    simp only [Bc, Bp, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase, hc,
      hp] at hcx hpx
    exact Prod.ext (hpx k ⟨hk, trivial⟩) (hcx k ⟨hk, trivial⟩)
  · simp only [W, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl
    · exact hPc
    · exact hPp

end abstract

/-! ### G1 on graphs: pinned modules and the pinned common image -/

section graph

open BornGraph Matrix

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R]

/-- The pinned module `N_i^T`: configuration differences whose slice at each time of `T` lies in
the image of the site-`i` directions. -/
def Pin (T : Finset ℕ) (i : V) : Set (V → R × R) := {d | ∀ s ∈ T, slice G s d ∈ Img G i s}

/-- The pinned common image `ℓ^T_t = ⋂_i C_t N_i^T` is zero. -/
def EllPin (T : Finset ℕ) (t : ℕ) : Prop :=
  ∀ g : V → R, (∀ i, ∃ d ∈ Pin (R := R) G T i, slice G t d = g) → g = 0

theorem zero_mem_img (i : V) (t : ℕ) : (0 : V → R) ∈ Img G i t :=
  (mem_Img G i t 0).2 ⟨0, 0, fun j => by simp⟩

theorem img_sub {i : V} {t : ℕ} {g h : V → R} (hg : g ∈ Img G i t) (hh : h ∈ Img G i t) :
    g - h ∈ Img G i t := by
  obtain ⟨a, b, hab⟩ := (mem_Img G i t g).1 hg
  obtain ⟨a', b', hab'⟩ := (mem_Img G i t h).1 hh
  exact (mem_Img G i t _).2 ⟨a - a', b - b', fun j => by simp only [Pi.sub_apply, hab, hab']; ring⟩

theorem img_add {i : V} {t : ℕ} {g h : V → R} (hg : g ∈ Img G i t) (hh : h ∈ Img G i t) :
    g + h ∈ Img G i t := by
  obtain ⟨a, b, hab⟩ := (mem_Img G i t g).1 hg
  obtain ⟨a', b', hab'⟩ := (mem_Img G i t h).1 hh
  exact (mem_Img G i t _).2 ⟨a + a', b + b', fun j => by simp only [Pi.add_apply, hab, hab']; ring⟩

theorem slice_sub (t : ℕ) (x z : V → R × R) : slice G t (x - z) = slice G t x - slice G t z := by
  have := iterate_add G t z (x - z)
  rw [add_sub_cancel] at this
  funext j
  simp only [slice, Pi.sub_apply, this, Pi.add_apply, Prod.snd_add]
  ring

/-- G1 on graphs. Readouts are slices at the times of `T ∪ {t}`; `det` holds there. If
`ℓ^T_t = 0`, the readout at `t` acts as the indicator of `C_t x` on every `w ∈ S` that the
readouts at `T` fix at `x`. No commutation and no decomposition of `S` is assumed. -/
theorem pinned_window_graph [Fintype R] [DecidableEq R] {𝕜 H : Type*} [CommRing 𝕜]
    [AddCommGroup H] [Module 𝕜 H] (M : Model 𝕜 H V R) (T : Finset ℕ) {t : ℕ}
    (hf : ∀ s, (s ∈ T ∨ s = t) → M.f s = slice G s) (hT : ∀ s ∈ T, s ∈ M.T) (ht : t ∈ M.T)
    (hℓ : EllPin (R := R) G T t) (x : V → R × R) (w : H) (hw : w ∈ M.S)
    (hwT : ∀ s ∈ T, (M.Q s).P (slice G s x) w = w) (y : V → R) :
    (M.Q t).P y w = if y = slice G t x then w else 0 := by
  classical
  have hft := hf t (Or.inr rfl)
  let W : V → List (ℕ × Finset (V → R)) := fun i =>
    T.toList.map fun s => (s, Finset.univ.filter fun z => z - slice G s x ∈ Img G i s)
  have memW : ∀ i e, e ∈ W i →
      ∃ s ∈ T, e = (s, Finset.univ.filter fun z => z - slice G s x ∈ Img G i s) := by
    intro i e he
    simp only [W, List.mem_map, Finset.mem_toList] at he
    obtain ⟨s, hs, rfl⟩ := he
    exact ⟨s, hs, rfl⟩
  have hW : ∀ i, ∀ e ∈ W i, e.1 ∈ M.T ∧ M.OffDep e.1 i e.2 := by
    intro i e he
    obtain ⟨s, hs, rfl⟩ := memW i e he
    refine ⟨hT s hs, fun z z' hz' => ?_⟩
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf s (Or.inl hs)]
    have hd := slice_fib G s i z z' hz'
    constructor
    · intro h
      have := img_sub G h hd
      rwa [show slice G s z' - slice G s x - (slice G s z' - slice G s z) =
        slice G s z - slice G s x by abel] at this
    · intro h
      have := img_add G h hd
      rwa [show slice G s z - slice G s x + (slice G s z' - slice G s z) =
        slice G s z' - slice G s x by abel] at this
  have hx : ∀ i, ∀ e ∈ W i, M.f e.1 x ∈ e.2 := by
    intro i e he
    obtain ⟨s, hs, rfl⟩ := memW i e he
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf s (Or.inl hs), sub_self]
    exact zero_mem_img G i s
  have key := pinned_window M W hW ht x hx (fun y' hy' => ?_) w hw (fun i e he => ?_) y
  · rwa [hft] at key
  · rw [hft]
    have h0 := hℓ (y' - slice G t x) fun i => by
      obtain ⟨x'', hx'', x', hx', hy⟩ := hy' i
      refine ⟨x' - x, fun s hs => ?_, ?_⟩
      · have h1 := slice_fib G s i x'' x' hx'
        have h2 := hx'' _ (List.mem_map.2 ⟨s, Finset.mem_toList.2 hs, rfl⟩)
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf s (Or.inl hs)] at h2
        rw [slice_sub]
        have := img_add G h1 h2
        rwa [show slice G s x' - slice G s x'' + (slice G s x'' - slice G s x) =
          slice G s x' - slice G s x by abel] at this
      · rw [slice_sub, ← hy, hft]
    exact sub_eq_zero.1 h0
  · obtain ⟨s, hs, rfl⟩ := memW i e he
    simp only [hf s (Or.inl hs)]
    exact hwT s hs

/-- `ℓ^T_t = 0` whenever every pinned module is the module of single-site directions and
`ℓ_t = 0`. -/
theorem ellPin_of_sub_D (T : Finset ℕ) (t : ℕ)
    (hD : ∀ i, ∀ d ∈ Pin (R := R) G T i, ∀ k, k ≠ i → d k = 0)
    (hℓ : ∀ g : V → R, (∀ i, g ∈ Img G i t) → g = 0) : EllPin (R := R) G T t := by
  intro g hg
  refine hℓ g fun i => ?_
  obtain ⟨d, hd, rfl⟩ := hg i
  refine ⟨(d i).1, (d i).2, ?_⟩
  congr 1
  funext k
  by_cases hk : k = i
  · subst hk; simp [BornGraph.single]
  · simp [BornGraph.single, hk, hD i d hd k hk]

/-! ### L1 and L2: the pinned modules of the windows `{0, 1}` and `{0, 1, 2}` -/

/-- The unit vector at `i`. -/
def unitv (i : V) : V → R := Pi.single i 1

theorem col_apply (M : Matrix V V R) (i j : V) : (M *ᵥ unitv i) j = M j i := by
  simp [unitv, Matrix.mulVec_single]

/-- The slice in matrix form: `C_t (p, c) = U_{t+1} c - U_t p`, for every configuration. -/
theorem slice_eq (t : ℕ) (d : V → R × R) :
    slice G t d = U G (t + 1) *ᵥ (fun k => (d k).2) - U G t *ᵥ (fun k => (d k).1) := by
  induction t using Nat.strong_induction_on with
  | _ t ih =>
    match t, ih with
    | 0, _ =>
      funext j
      simp [slice, Matrix.one_mulVec]
    | 1, _ =>
      funext j
      simp [slice, step, U_two, Matrix.one_mulVec]
    | (t + 2), ih =>
      have hv : slice G (t + 2) d = G.adjMatrix R *ᵥ slice G (t + 1) d - slice G t d :=
        funext fun j => slice_two_step G d t j
      have e3 : (U G (t + 2 + 1) : Matrix V V R) = G.adjMatrix R * U G (t + 2) - U G (t + 1) :=
        U_succ_succ G (t + 1)
      have e2 : (U G (t + 2) : Matrix V V R) = G.adjMatrix R * U G (t + 1) - U G t :=
        U_succ_succ G t
      rw [hv, ih (t + 1) (by omega), ih t (by omega), e3, e2]
      simp only [Matrix.sub_mulVec, Matrix.mulVec_sub, ← Matrix.mulVec_mulVec, Matrix.mul_sub]
      abel

theorem img_iff (i : V) (t : ℕ) (g : V → R) :
    g ∈ Img G i t ↔ ∃ a b : R, g = b • (U G (t + 1) *ᵥ unitv i) - a • (U G t *ᵥ unitv i) := by
  rw [mem_Img]
  constructor
  · rintro ⟨a, b, h⟩
    exact ⟨a, b, funext fun j => by simp [h j, col_apply]⟩
  · rintro ⟨a, b, rfl⟩
    exact ⟨a, b, fun j => by simp [col_apply]⟩

theorem U_mul_A (t : ℕ) :
    (U G (t + 1) : Matrix V V R) * G.adjMatrix R = U G (t + 2) + U G t := by
  rw [← (commute_A_U G (t + 1)).eq, U_succ_succ]
  abel

/-- L1, first part: `N_i^{01} = {(α e_i + γ A e_i, β e_i)}`, over any commutative ring. -/
theorem mem_pin01 (i : V) (d : V → R × R) :
    d ∈ Pin G {0, 1} i ↔ ∃ α β γ : R,
      (fun k => (d k).1) = α • unitv i + γ • (G.adjMatrix R *ᵥ unitv i) ∧
        (fun k => (d k).2) = β • unitv i := by
  have s0 := slice_eq G 0 d
  have s1 := slice_eq G 1 d
  simp only [zero_add, U_one, U_zero, Matrix.one_mulVec, Matrix.zero_mulVec, sub_zero] at s0
  rw [show (1 + 1 : ℕ) = 2 from rfl, U_two, U_one, Matrix.one_mulVec] at s1
  constructor
  · intro hd
    obtain ⟨a0, b0, h0⟩ := (img_iff G i 0 _).1 (hd 0 (by simp))
    obtain ⟨a1, b1, h1⟩ := (img_iff G i 1 _).1 (hd 1 (by simp))
    simp only [zero_add, U_one, U_zero, Matrix.one_mulVec, Matrix.zero_mulVec, smul_zero,
      sub_zero] at h0
    rw [show (1 + 1 : ℕ) = 2 from rfl, U_two, U_one, Matrix.one_mulVec] at h1
    rw [s0] at h0
    rw [s1, h0] at h1
    refine ⟨a1, b0, b0 - b1, ?_, h0⟩
    have hp : (fun k => (d k).1) = G.adjMatrix R *ᵥ (b0 • unitv i) -
        (b1 • (G.adjMatrix R *ᵥ unitv i) - a1 • unitv i) := by rw [← h1]; abel
    rw [hp, Matrix.mulVec_smul]
    module
  · rintro ⟨α, β, γ, hp, hc⟩ s hs
    simp only [Finset.mem_insert, Finset.mem_singleton] at hs
    rcases hs with rfl | rfl
    · refine (img_iff G i 0 _).2 ⟨0, β, ?_⟩
      simp only [zero_add, U_one, U_zero, Matrix.one_mulVec, Matrix.zero_mulVec, smul_zero,
        sub_zero, s0, hc]
    · refine (img_iff G i 1 _).2 ⟨α, β - γ, ?_⟩
      rw [show (1 + 1 : ℕ) = 2 from rfl, U_two, U_one, Matrix.one_mulVec, s1, hp, hc,
        Matrix.mulVec_smul]
      module

/-- The slices of a point of `N_i^{01}`. -/
theorem slice_pin01 (i : V) (d : V → R × R) (α β γ : R)
    (hp : (fun k => (d k).1) = α • unitv i + γ • (G.adjMatrix R *ᵥ unitv i))
    (hc : (fun k => (d k).2) = β • unitv i) (t : ℕ) :
    slice G (t + 1) d = (β - γ) • (U G (t + 2) *ᵥ unitv i) - α • (U G (t + 1) *ᵥ unitv i) -
      γ • (U G t *ᵥ unitv i) := by
  rw [slice_eq, hp, hc, Matrix.mulVec_smul, Matrix.mulVec_add, Matrix.mulVec_smul,
    Matrix.mulVec_smul, Matrix.mulVec_mulVec, U_mul_A, Matrix.add_mulVec]
  module

/-- L1: `C_{t+1} N_i^{01} = span{U_{t+2} e_i, U_{t+1} e_i, U_t e_i}`, over any commutative
ring. -/
theorem pin01_image (i : V) (t : ℕ) (g : V → R) :
    (∃ d ∈ Pin G {0, 1} i, slice G (t + 1) d = g) ↔
      ∃ a b c : R, g = a • (U G (t + 2) *ᵥ unitv i) + b • (U G (t + 1) *ᵥ unitv i) +
        c • (U G t *ᵥ unitv i) := by
  constructor
  · rintro ⟨d, hd, rfl⟩
    obtain ⟨α, β, γ, hp, hc⟩ := (mem_pin01 G i d).1 hd
    refine ⟨β - γ, -α, -γ, ?_⟩
    rw [slice_pin01 G i d α β γ hp hc t]
    module
  · rintro ⟨a, b, c, rfl⟩
    let d : V → R × R := fun k =>
      (((-b) • unitv i + (-c) • (G.adjMatrix R *ᵥ unitv i) : V → R) k,
        ((a - c) • unitv i : V → R) k)
    have hp : (fun k => (d k).1) = (-b) • unitv i + (-c) • (G.adjMatrix R *ᵥ unitv i) := rfl
    have hc : (fun k => (d k).2) = (a - c) • unitv i := rfl
    refine ⟨d, (mem_pin01 G i d).2 ⟨-b, a - c, -c, hp, hc⟩, ?_⟩
    rw [slice_pin01 G i d (-b) (a - c) (-c) hp hc t]
    module

/-- Site `i` is at distance at least three from site `j`. -/
def Far (j i : V) : Prop := j ≠ i ∧ ¬ G.Adj j i ∧ ∀ k, ¬ (G.Adj j k ∧ G.Adj k i)

theorem sq_apply_far {j i : V} (h : Far G j i) : (G.adjMatrix R * G.adjMatrix R) j i = 0 := by
  rw [Matrix.mul_apply]
  refine Finset.sum_eq_zero fun k _ => ?_
  simp only [SimpleGraph.adjMatrix_apply]
  by_cases h1 : G.Adj j k
  · by_cases h2 : G.Adj k i
    · exact absurd ⟨h1, h2⟩ (h.2.2 k)
    · simp [h2]
  · simp [h1]

/-- `ℓ^{01}_2 = 0` when every site has a site at distance at least three, over any commutative
ring. -/
theorem ell01_two_zero (hfar : ∀ j, ∃ i, Far G j i) : EllPin (R := R) G {0, 1} 2 := by
  intro g hg
  funext j
  obtain ⟨i, hfi⟩ := hfar j
  obtain ⟨a, b, c, rfl⟩ := (pin01_image G i 1 g).1 (hg i)
  have e3 : (U G (1 + 2) : Matrix V V R) = G.adjMatrix R * G.adjMatrix R - 1 := by
    show G.adjMatrix R * U G 2 - U G 1 = _
    rw [U_two, U_one]
  simp only [Pi.add_apply, Pi.smul_apply, col_apply, e3, show (1 + 1 : ℕ) = 2 from rfl, U_two,
    U_one, Matrix.sub_apply, sq_apply_far G hfi, Matrix.one_apply_ne hfi.1,
    SimpleGraph.adjMatrix_apply, if_neg hfi.2.1, smul_eq_mul, Pi.zero_apply]
  ring

/-- `A^2 e_i ∈ span{e_i, A e_i}`. -/
def InSpan2 (i : V) : Prop :=
  ∃ u v : R, G.adjMatrix R *ᵥ (G.adjMatrix R *ᵥ unitv i) = u • unitv i + v • (G.adjMatrix R *ᵥ unitv i)

theorem sq_col_self (i : V) : (G.adjMatrix R *ᵥ (G.adjMatrix R *ᵥ unitv i)) i = G.degree i := by
  rw [Matrix.mulVec_mulVec, col_apply, SimpleGraph.adjMatrix_mul_self_apply_self]

theorem U3_col (i : V) : (U G 3 : Matrix V V R) *ᵥ unitv i =
    G.adjMatrix R *ᵥ (G.adjMatrix R *ᵥ unitv i) - unitv i := by
  show (G.adjMatrix R * U G 2 - U G 1) *ᵥ unitv i = _
  rw [U_two, U_one, Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.mulVec_mulVec]

theorem pin_mono {T T' : Finset ℕ} (h : T ⊆ T') {i : V} {d : V → R × R} (hd : d ∈ Pin G T' i) :
    d ∈ Pin G T i := fun s hs => hd s (h hs)

end graph

section field

open BornGraph Matrix

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [Field R]

/-- L2, "if" direction: over a field, `N_i^{012} = D_i` when `A^2 e_i ∉ span{e_i, A e_i}`, or
`deg i = 1` in the field, or `i` is isolated. -/
theorem pin012_sub_D_of (i : V)
    (h : ¬ InSpan2 (R := R) G i ∨ (G.degree i : R) = 1 ∨ ∀ k, ¬ G.Adj i k) :
    ∀ d ∈ Pin (R := R) G {0, 1, 2} i, ∀ k, k ≠ i → d k = 0 := by
  intro d hd k hk
  obtain ⟨α, β, γ, hp, hc⟩ := (mem_pin01 G i d).1
    (pin_mono G (by intro s; simp only [Finset.mem_insert, Finset.mem_singleton]; omega) hd)
  obtain ⟨a, b, hab⟩ := (img_iff G i 2 _).1 (hd 2 (by simp))
  rw [slice_pin01 G i d α β γ hp hc 1] at hab
  simp only [Nat.reduceAdd] at hab
  rw [U3_col, U_two, U_one, Matrix.one_mulVec] at hab
  set X := G.adjMatrix R *ᵥ (G.adjMatrix R *ᵥ unitv i)
  set Y := G.adjMatrix R *ᵥ unitv i
  have hE : ∀ j, (β - γ) * (X j - unitv i j) - α * Y j - γ * unitv i j =
      b * (X j - unitv i j) - a * Y j := fun j => by
    have := congrFun hab j
    simpa only [Pi.sub_apply, Pi.smul_apply, smul_eq_mul] using this
  have hYi : Y i = 0 := by simp [Y, col_apply]
  have hei : unitv i i = (1 : R) := by simp [unitv]
  have hXi : X i = G.degree i := sq_col_self G i
  have hiE := hE i
  rw [hYi, hei, hXi] at hiE
  have hγY : γ * Y k = 0 := by
    rcases h with h | h | h
    · by_cases hD : β - γ - b = 0
      · have : γ = 0 := by linear_combination -hiE + ((G.degree i : R) - 1) * hD
        rw [this, zero_mul]
      · exact absurd ⟨(β - γ - b + γ) / (β - γ - b), (α - a) / (β - γ - b), funext fun j => by
          simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
          field_simp
          linear_combination hE j⟩ h
    · have : γ = 0 := by rw [h] at hiE; linear_combination -hiE
      rw [this, zero_mul]
    · have : Y k = 0 := by
        simp only [Y, col_apply, SimpleGraph.adjMatrix_apply]
        rw [if_neg fun h' => h k h'.symm]
      rw [this, mul_zero]
  have hek : unitv i k = (0 : R) := by simp [unitv, hk]
  have h1 := congrFun hp k
  have h2 := congrFun hc k
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, hek, mul_zero, zero_add] at h1 h2
  exact Prod.ext (by rw [h1]; exact hγY) h2

/-- L2, "only if" direction: over a field, if `A^2 e_i ∈ span{e_i, A e_i}`, `deg i ≠ 1` in the
field and `i` has a neighbour, then `(A e_i, 0) ∈ N_i^{012}` and it is not supported at `i`. -/
theorem pin012_witness (i : V) (hs : InSpan2 (R := R) G i) (hdeg : (G.degree i : R) ≠ 1)
    {k : V} (hk : G.Adj i k) :
    (fun j => ((G.adjMatrix R *ᵥ unitv i) j, (0 : R))) ∈ Pin (R := R) G {0, 1, 2} i ∧
      (fun j => ((G.adjMatrix R *ᵥ unitv i) j, (0 : R))) k ≠ 0 := by
  obtain ⟨u, v, huv⟩ := hs
  set d : V → R × R := fun j => ((G.adjMatrix R *ᵥ unitv i) j, (0 : R))
  set X := G.adjMatrix R *ᵥ (G.adjMatrix R *ᵥ unitv i)
  set Y := G.adjMatrix R *ᵥ unitv i
  have hu : u = G.degree i := by
    have := congrFun huv i
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul] at this
    have hXi : X i = G.degree i := sq_col_self G i
    rw [hXi, show Y i = 0 by simp [Y, col_apply], show unitv i i = (1 : R) by
      simp [unitv]] at this
    linear_combination -this
  have hu1 : 1 - u ≠ 0 := fun h' => hdeg (by rw [← hu]; linear_combination -h')
  have hc : (fun j => (d j).2) = 0 := rfl
  have hp : (fun j => (d j).1) = Y := rfl
  have hsl : ∀ t, slice G t d = -(U G t *ᵥ Y) := fun t => by
    rw [slice_eq, hc, hp, Matrix.mulVec_zero, zero_sub]
  refine ⟨fun s hs => ?_, fun h' => ?_⟩
  · simp only [Finset.mem_insert, Finset.mem_singleton] at hs
    rcases hs with rfl | rfl | rfl
    · rw [hsl, U_zero, Matrix.zero_mulVec, neg_zero]
      exact zero_mem_img G i 0
    · refine (img_iff G i 1 _).2 ⟨0, -1, ?_⟩
      rw [hsl, U_one, Matrix.one_mulVec, show (1 + 1 : ℕ) = 2 from rfl, U_two]
      module
    · refine (img_iff G i 2 _).2 ⟨u / (1 - u) * v + v, u / (1 - u), ?_⟩
      rw [hsl, U_two, show (2 + 1 : ℕ) = 3 from rfl, U3_col]
      funext j
      have hj := congrFun huv j
      simp only [Pi.neg_apply, Pi.sub_apply, Pi.smul_apply, Pi.add_apply, smul_eq_mul] at hj ⊢
      change -X j = u / (1 - u) * (X j - unitv i j) - (u / (1 - u) * v + v) * Y j
      rw [hj]
      field_simp
      ring
  · have := congrArg Prod.fst h'
    simp only [d, Prod.fst_zero, col_apply, SimpleGraph.adjMatrix_apply, if_pos hk.symm] at this
    exact one_ne_zero this

theorem pin012_sub_D_only_if (i : V)
    (h : ∀ d ∈ Pin (R := R) G {0, 1, 2} i, ∀ k, k ≠ i → d k = 0) :
    ¬ InSpan2 (R := R) G i ∨ (G.degree i : R) = 1 ∨ ∀ k, ¬ G.Adj i k := by
  by_contra hn
  simp only [not_or, not_not, not_forall] at hn
  obtain ⟨hs, hdeg, k, hk⟩ := hn
  obtain ⟨hd, hne⟩ := pin012_witness G i hs hdeg hk
  exact hne (h _ hd k (G.ne_of_adj hk).symm)

/-- L2 (iff, over a field): `N_i^{012} = D_i` exactly when `A^2 e_i ∉ span{e_i, A e_i}`, or
`deg i = 1` in the field, or `i` is isolated. Directions: `pin012_sub_D_of` and
`pin012_sub_D_only_if`. -/
theorem pin012_sub_D_iff (i : V) :
    (∀ d ∈ Pin (R := R) G {0, 1, 2} i, ∀ k, k ≠ i → d k = 0) ↔
      ¬ InSpan2 (R := R) G i ∨ (G.degree i : R) = 1 ∨ ∀ k, ¬ G.Adj i k :=
  ⟨pin012_sub_D_only_if G i, pin012_sub_D_of G i⟩

end field

/-! ### W: commuting readouts from the window `{0, 1, 2, s, t}` -/

section window

open BornGraph Matrix

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [Field R] [Fintype R] [DecidableEq R]
variable {𝕜 H : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- `ℓ^{012}_t = 0` at every `t`, from L2 at every site and the parity theorem. -/
theorem ell012_zero (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y)
    (hL2 : ∀ i, ¬ InSpan2 (R := R) G i ∨ (G.degree i : R) = 1 ∨ ∀ k, ¬ G.Adj i k) (t : ℕ) :
    EllPin (R := R) G {0, 1, 2} t :=
  ellPin_of_sub_D G _ t (fun i => pin012_sub_D_of G i (hL2 i))
    (common_image_trivial G κ hκ hpart t)

theorem P_fixed_of_Spt01 (M : Model 𝕜 H V R) (x : V → R × R) (w : H) (hw : w ∈ Spt01 G M x) :
    w ∈ M.S ∧ (M.Q 0).P (slice G 0 x) w = w ∧ (M.Q 1).P (slice G 1 x) w = w := by
  simp only [Spt01, Submodule.mem_inf, Submodule.mem_iInf, LinearMap.mem_eqLocus,
    LinearMap.id_apply] at hw
  obtain ⟨hwS, hk⟩ := hw
  refine ⟨hwS, ?_, ?_⟩
  · rw [P_eq_fixed']
    exact PVM.ev_forall_fixed _ (slice G 0 x) w _ fun k _ => (hk k).1
  · rw [P_eq_fixed']
    exact PVM.ev_forall_fixed _ (slice G 1 x) w _ fun k _ => (hk k).2

/-- The bootstrap: on each joint eigenspace of the short window, the readout at `2` is fixed by
G1 with `T = {0, 1}` (`ℓ^{01}_2 = 0`), and then the readout at `r` by G1 with `T = {0, 1, 2}`
(`ℓ^{012}_r = 0`). -/
theorem window_diag (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y) (hfar : ∀ j, ∃ i, Far G j i)
    (hL2 : ∀ i, ¬ InSpan2 (R := R) G i ∨ (G.degree i : R) = 1 ∨ ∀ k, ¬ G.Adj i k)
    (M : Model 𝕜 H V R) {r : ℕ}
    (hf : ∀ s, (s = 0 ∨ s = 1 ∨ s = 2 ∨ s = r) → M.f s = slice G s)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (h2 : 2 ∈ M.T) (hr : r ∈ M.T)
    (x : V → R × R) (w : H) (hw : w ∈ Spt01 G M x) (y : V → R) :
    (M.Q r).P y w = if y = slice G r x then w else 0 := by
  obtain ⟨hwS, hP0, hP1⟩ := P_fixed_of_Spt01 G M x w hw
  have hP2 : (M.Q 2).P (slice G 2 x) w = w := by
    have := pinned_window_graph G M {0, 1} (t := 2)
      (fun s hs => hf s (by simp only [Finset.mem_insert, Finset.mem_singleton] at hs; omega))
      (fun s hs => by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hs
        rcases hs with rfl | rfl
        · exact h0
        · exact h1)
      h2 (ell01_two_zero G hfar) x w hwS (fun s hs => by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hs
        rcases hs with rfl | rfl
        · exact hP0
        · exact hP1) (slice G 2 x)
    rwa [if_pos rfl] at this
  exact pinned_window_graph G M {0, 1, 2} (t := r)
    (fun s hs => hf s (by simp only [Finset.mem_insert, Finset.mem_singleton] at hs; omega))
    (fun s hs => by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hs
      rcases hs with rfl | rfl | rfl
      · exact h0
      · exact h1
      · exact h2)
    hr (ell012_zero G κ hκ hpart hL2 r) x w hwS (fun s hs => by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hs
      rcases hs with rfl | rfl | rfl
      · exact hP0
      · exact hP1
      · exact hP2) y

/-- W. On a graph with a proper 2-colouring without singleton classes, B's window condition,
a site at distance at least three from every site, and L2's condition at every site, over a
finite field: under `hm` and `det` at `{0, 1, 2, s, t}` (readouts are the slices there), the
readouts at `s` and `t` commute on `S`. -/
theorem window_readouts_commute (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y) (hcond : ∀ k l, ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ G.Adj l i)
    (hfar : ∀ j, ∃ i, Far G j i)
    (hL2 : ∀ i, ¬ InSpan2 (R := R) G i ∨ (G.degree i : R) = 1 ∨ ∀ k, ¬ G.Adj i k)
    (M : Model 𝕜 H V R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = 2 ∨ r = s ∨ r = t) → M.f r = slice G r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (h2 : 2 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T)
    (y y' : V → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  have hf0 : ∀ x, M.f 0 x = fun k => (x k).2 := fun x => by rw [hf 0 (by omega)]; rfl
  have hf1 : ∀ x, M.f 1 x = slice G 1 x := fun x => by rw [hf 1 (by omega)]
  have hacts : ∀ r, (∀ q, (q = 0 ∨ q = 1 ∨ q = 2 ∨ q = r) → M.f q = slice G q) → r ∈ M.T →
      ∀ z x, Acts01 ((M.Q r).P z) (Spt01 G M x) := by
    intro r hfr hr z x
    by_cases hz : z = slice G r x
    · exact Or.inl fun v hv => by
        rw [window_diag G κ hκ hpart hfar hL2 M hfr h0 h1 h2 hr x v hv, if_pos hz]
    · exact Or.inr fun v hv => by
        rw [window_diag G κ hκ hpart hfar hL2 M hfr h0 h1 h2 hr x v hv, if_neg hz]
  intro w hw
  exact eq_on_iSup _ ((M.Q s).P y * (M.Q t).P y') ((M.Q t).P y' * (M.Q s).P y)
    (fun x => (hacts s (fun q hq => hf q (by omega)) hs y x).comm
      (hacts t (fun q hq => hf q (by omega)) ht y' x)) w
    (S_le_iSup_Spt01 G M h0 h1 hf0 hf1 hcond hw)

end window

/-! ### The class of W: box products and tori -/

section box

open BornGraph Matrix

variable {V : Type*} [Fintype V] [DecidableEq V] {G : SimpleGraph V}
variable {W : Type*} [Fintype W] [DecidableEq W] {H : SimpleGraph W}

omit [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W] in
/-- Every site of `G □ H` has a site at distance at least three, when every site of `G` has a
site at distance at least two and `H` has at least two sites. -/
theorem box_far (hG : ∀ a, ∃ a', a ≠ a' ∧ ¬ G.Adj a a') (hH : ∀ b : W, ∃ b', b ≠ b') :
    ∀ j, ∃ i, Far (G.boxProd H) j i := by
  rintro ⟨a, b⟩
  obtain ⟨a', ha, hna⟩ := hG a
  obtain ⟨b', hb⟩ := hH b
  refine ⟨(a', b'), fun h => ha (congrArg Prod.fst h), fun h => ?_, fun ⟨k1, k2⟩ ⟨h1, h2⟩ => ?_⟩
  · rcases SimpleGraph.boxProd_adj.1 h with ⟨h', -⟩ | ⟨-, h'⟩
    · exact hna h'
    · exact ha h'
  · rcases SimpleGraph.boxProd_adj.1 h1 with ⟨g1, e1⟩ | ⟨g1, e1⟩ <;>
      rcases SimpleGraph.boxProd_adj.1 h2 with ⟨g2, e2⟩ | ⟨g2, e2⟩ <;> simp only at g1 e1 g2 e2
    · exact hb (e1.trans e2)
    · subst e2; exact hna g1
    · subst e1; exact hna g2
    · exact ha (e1.trans e2)

omit [Fintype V] [DecidableEq V] in
/-- B's window condition from a far site at every site and no isolated site. -/
theorem hcond_of_far [DecidableRel G.Adj] (hfar : ∀ j, ∃ i, Far G j i)
    (hnb : ∀ a, ∃ a', G.Adj a a') : ∀ k l, ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ G.Adj l i := by
  intro k l
  obtain ⟨i, hli, hadj, hcn⟩ := hfar l
  by_cases hik : i = k
  · subst hik
    obtain ⟨i', hi'⟩ := hnb i
    refine ⟨i', (G.ne_of_adj hi').symm, fun h => ?_, fun h => hcn i' ⟨h, hi'.symm⟩⟩
    subst h; exact hadj hi'.symm
  · exact ⟨i, hik, Ne.symm hli, hadj⟩

/-- L2's first alternative on box products: over a ring with `2 ≠ 0`, if neither factor has an
isolated site, `A^2 e_i ∉ span{e_i, A e_i}` at every site (a diagonal neighbour has two common
neighbours). -/
theorem box_not_inSpan2 {R : Type*} [CommRing R] [DecidableRel G.Adj] [DecidableRel H.Adj]
    [DecidableRel (G.boxProd H).Adj] (h2 : (2 : R) ≠ 0)
    (n₁ : ∀ a, ∃ a', G.Adj a a') (n₂ : ∀ b, ∃ b', H.Adj b b') (i : V × W) :
    ¬ InSpan2 (R := R) (G.boxProd H) i := by
  rintro ⟨u, v, huv⟩
  obtain ⟨a, b⟩ := i
  obtain ⟨a1, ha⟩ := n₁ a
  obtain ⟨b1, hb⟩ := n₂ b
  have hj := congrFun huv (a1, b1)
  have hne : (a1, b1) ≠ (a, b) := fun h => G.ne_of_adj ha (congrArg Prod.fst h).symm
  have hnadj : ¬ (G.boxProd H).Adj (a1, b1) (a, b) := by
    intro h
    rcases SimpleGraph.boxProd_adj.1 h with ⟨-, h'⟩ | ⟨-, h'⟩
    · exact H.ne_of_adj hb h'.symm
    · exact G.ne_of_adj ha h'.symm
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, col_apply, Matrix.mulVec_mulVec,
    SimpleGraph.adjMatrix_apply, if_neg hnadj, mul_zero, add_zero] at hj
  rw [show unitv (a, b) (a1, b1) = (0 : R) by simp [unitv, hne], mul_zero,
    Matrix.mul_apply] at hj
  rw [Finset.sum_eq_add_of_mem (a, b1) (a1, b) (Finset.mem_univ _) (Finset.mem_univ _)
    (fun h => G.ne_of_adj ha (congrArg Prod.fst h)) ?_] at hj
  · have e1 : (G.boxProd H).Adj (a1, b1) (a, b1) :=
      SimpleGraph.boxProd_adj.2 (Or.inl ⟨ha.symm, rfl⟩)
    have e2 : (G.boxProd H).Adj (a, b1) (a, b) := SimpleGraph.boxProd_adj.2 (Or.inr ⟨hb.symm, rfl⟩)
    have e3 : (G.boxProd H).Adj (a1, b1) (a1, b) := SimpleGraph.boxProd_adj.2 (Or.inr ⟨hb.symm, rfl⟩)
    have e4 : (G.boxProd H).Adj (a1, b) (a, b) := SimpleGraph.boxProd_adj.2 (Or.inl ⟨ha.symm, rfl⟩)
    simp only [SimpleGraph.adjMatrix_apply, if_pos e1, if_pos e2, if_pos e3, if_pos e4,
      mul_one] at hj
    exact h2 (by rw [← one_add_one_eq_two]; exact hj)
  · rintro ⟨m1, m2⟩ - ⟨hm1, hm2⟩
    simp only [SimpleGraph.adjMatrix_apply]
    by_cases g1 : (G.boxProd H).Adj (a1, b1) (m1, m2)
    · by_cases g2 : (G.boxProd H).Adj (m1, m2) (a, b)
      · exfalso
        rcases SimpleGraph.boxProd_adj.1 g1 with ⟨c1, d1⟩ | ⟨c1, d1⟩ <;>
          rcases SimpleGraph.boxProd_adj.1 g2 with ⟨c2, d2⟩ | ⟨c2, d2⟩ <;>
          simp only at c1 d1 c2 d2
        · exact H.ne_of_adj hb (d1.trans d2).symm
        · subst d1 d2; exact hm1 rfl
        · subst d1 d2; exact hm2 rfl
        · exact G.ne_of_adj ha (d1.trans d2).symm
      · rw [if_neg g2, mul_zero]
    · rw [if_neg g1, zero_mul]

end box

section torus

open BornGraph

open Fin.CommRing in
/-- Mathlib's `cycleGraph (n + 4)`: the site two steps on is at distance at least two. -/
theorem cyc_far2 (n : ℕ) (a : Fin (n + 2 + 2)) :
    ∃ a', a ≠ a' ∧ ¬ (SimpleGraph.cycleGraph (n + 2 + 2)).Adj a a' := by
  have hz : ∀ m : ℕ, 0 < m → m < 4 → ((m : ℕ) : Fin (n + 2 + 2)) ≠ 0 := by
    intro m hm0 hm4 h
    rw [Fin.natCast_eq_zero] at h
    have := Nat.le_of_dvd hm0 h
    omega
  refine ⟨a + 2, fun h => ?_, fun h => ?_⟩
  · exact hz 2 (by norm_num) (by norm_num) (by push_cast; linear_combination -h)
  · rw [SimpleGraph.cycleGraph_adj] at h
    rcases h with h | h
    · exact hz 3 (by norm_num) (by norm_num) (by push_cast; linear_combination -h)
    · exact hz 1 (by norm_num) (by norm_num) (by push_cast; linear_combination h)

theorem cyc_two (n : ℕ) (b : Fin (n + 2 + 2)) : ∃ b', b ≠ b' := by
  obtain ⟨b', hb'⟩ := cyc_neighbour (n + 2) b
  exact ⟨b', (SimpleGraph.cycleGraph (n + 2 + 2)).ne_of_adj hb'⟩

variable {R : Type*} [Field R] [Fintype R] [DecidableEq R]
variable {𝕜 H : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- W on two-dimensional tori with all sides even and at least four, over a finite field of
characteristic other than two. -/
theorem torus2_window_readouts_commute (n₁ n₂ : ℕ) (he₁ : Even (n₁ + 4)) (he₂ : Even (n₂ + 4))
    [DecidableRel ((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))).Adj]
    (h2 : (2 : R) ≠ 0)
    (M : Model 𝕜 H (Fin (n₁ + 4) × Fin (n₂ + 4)) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = 2 ∨ r = s ∨ r = t) →
      M.f r = slice ((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
        (SimpleGraph.cycleGraph (n₂ + 2 + 2))) r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (h2T : 2 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T)
    (y y' : Fin (n₁ + 4) × Fin (n₂ + 4) → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  classical
  have hfar := box_far (G := SimpleGraph.cycleGraph (n₁ + 2 + 2))
    (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_far2 n₁) (cyc_two n₂)
  have hnb := box_neighbour (SimpleGraph.cycleGraph (n₁ + 2 + 2)) (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_neighbour (n₁ + 2))
  exact window_readouts_commute _ _ (box_colouring _ (cycColour_proper (n₁ + 2) he₁)
      (cycColour_proper (n₂ + 2) he₂))
    (box_partner _ (cycColour_proper (n₁ + 2) he₁) (cycColour_proper (n₂ + 2) he₂)
      (cyc_neighbour (n₁ + 2)) (cyc_neighbour (n₂ + 2)))
    (hcond_of_far hfar hnb) hfar
    (fun i => Or.inl (box_not_inSpan2 h2 (cyc_neighbour (n₁ + 2)) (cyc_neighbour (n₂ + 2)) i))
    M hf h0 h1 h2T hs ht y y'

/-- W on three-dimensional tori with all sides even and at least four, over a finite field of
characteristic other than two. -/
theorem torus3_window_readouts_commute (n₁ n₂ n₃ : ℕ) (he₁ : Even (n₁ + 4))
    (he₂ : Even (n₂ + 4)) (he₃ : Even (n₃ + 4))
    [DecidableRel (((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))).boxProd (SimpleGraph.cycleGraph (n₃ + 2 + 2))).Adj]
    (h2 : (2 : R) ≠ 0)
    (M : Model 𝕜 H ((Fin (n₁ + 4) × Fin (n₂ + 4)) × Fin (n₃ + 4)) R) {s t : ℕ}
    (hf : ∀ r, (r = 0 ∨ r = 1 ∨ r = 2 ∨ r = s ∨ r = t) →
      M.f r = slice (((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
        (SimpleGraph.cycleGraph (n₂ + 2 + 2))).boxProd (SimpleGraph.cycleGraph (n₃ + 2 + 2))) r)
    (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T) (h2T : 2 ∈ M.T) (hs : s ∈ M.T) (ht : t ∈ M.T)
    (y y' : (Fin (n₁ + 4) × Fin (n₂ + 4)) × Fin (n₃ + 4) → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  classical
  have hfar2 := box_far (G := SimpleGraph.cycleGraph (n₁ + 2 + 2))
    (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_far2 n₁) (cyc_two n₂)
  have hnb2 := box_neighbour (SimpleGraph.cycleGraph (n₁ + 2 + 2)) (H := SimpleGraph.cycleGraph (n₂ + 2 + 2)) (cyc_neighbour (n₁ + 2))
  have hfar := box_far (G := (SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))) (H := SimpleGraph.cycleGraph (n₃ + 2 + 2))
    (fun j => by obtain ⟨i, h, h', -⟩ := hfar2 j; exact ⟨i, h, h'⟩) (cyc_two n₃)
  have hnb := box_neighbour ((SimpleGraph.cycleGraph (n₁ + 2 + 2)).boxProd
      (SimpleGraph.cycleGraph (n₂ + 2 + 2))) (H := SimpleGraph.cycleGraph (n₃ + 2 + 2)) hnb2
  have hc12 := box_colouring _ (cycColour_proper (n₁ + 2) he₁) (cycColour_proper (n₂ + 2) he₂)
  exact window_readouts_commute _ _ (box_colouring _ hc12 (cycColour_proper (n₃ + 2) he₃))
    (box_partner _ hc12 (cycColour_proper (n₃ + 2) he₃) hnb2 (cyc_neighbour (n₃ + 2)))
    (hcond_of_far hfar hnb) hfar
    (fun i => Or.inl (box_not_inSpan2 h2 hnb2 (cyc_neighbour (n₃ + 2)) i))
    M hf h0 h1 h2T hs ht y y'

end torus

/-! ### K-C4: W's distance hypothesis excludes C4, the stars and `K_{3,3}` -/

section exclusions

/-- In a complete bipartite graph with both sides nonempty, no site is at distance three or more
from another. -/
theorem kbip_not_far (α β : Type*) [Nonempty α] [Nonempty β] (j i : α ⊕ β) :
    ¬ Far (completeBipartiteGraph α β) j i := by
  rintro ⟨hne, hadj, hcn⟩
  obtain ⟨a⟩ := ‹Nonempty α›
  obtain ⟨b⟩ := ‹Nonempty β›
  rcases j with j | j <;> rcases i with i | i
  · exact hcn (Sum.inr b) ⟨by simp, by simp⟩
  · exact hadj (by simp)
  · exact hadj (by simp)
  · exact hcn (Sum.inl a) ⟨by simp, by simp⟩

theorem K33_excluded : ¬ ∀ j, ∃ i, Far (completeBipartiteGraph (Fin 3) (Fin 3)) j i := fun h => by
  obtain ⟨i, hi⟩ := h (Sum.inl 0)
  exact kbip_not_far _ _ _ _ hi

/-- The star `K_{1,m+1}`. -/
theorem star_excluded (m : ℕ) : ¬ ∀ j, ∃ i, Far (completeBipartiteGraph Unit (Fin (m + 1))) j i :=
  fun h => by
    obtain ⟨i, hi⟩ := h (Sum.inl ())
    exact kbip_not_far _ _ _ _ hi

theorem C4_excluded : ¬ ∀ j, ∃ i, Far (SimpleGraph.cycleGraph 4) j i := fun h => by
  obtain ⟨i, hne, hadj, hcn⟩ := h 0
  have key : ∀ i : Fin 4, i ≠ 0 → ¬ (SimpleGraph.cycleGraph (2 + 2)).Adj 0 i →
      ∃ k, (SimpleGraph.cycleGraph (2 + 2)).Adj 0 k ∧ (SimpleGraph.cycleGraph (2 + 2)).Adj k i := by
    simp only [SimpleGraph.cycleGraph_adj]
    decide
  obtain ⟨k, hk⟩ := key i (Ne.symm hne) hadj
  exact hcn k hk

end exclusions

end BornWindow


#print axioms BornWindow.pinned_window
#print axioms BornWindow.P_on_Spt'
#print axioms BornWindow.pinned_window_graph
#print axioms BornWindow.ellPin_of_sub_D
#print axioms BornWindow.mem_pin01
#print axioms BornWindow.pin01_image
#print axioms BornWindow.ell01_two_zero
#print axioms BornWindow.pin012_sub_D_of
#print axioms BornWindow.pin012_sub_D_only_if
#print axioms BornWindow.pin012_sub_D_iff
#print axioms BornWindow.ell012_zero
#print axioms BornWindow.window_diag
#print axioms BornWindow.window_readouts_commute
#print axioms BornWindow.box_far
#print axioms BornWindow.hcond_of_far
#print axioms BornWindow.box_not_inSpan2
#print axioms BornWindow.torus2_window_readouts_commute
#print axioms BornWindow.torus3_window_readouts_commute
#print axioms BornWindow.kbip_not_far
#print axioms BornWindow.K33_excluded
#print axioms BornWindow.star_excluded
#print axioms BornWindow.C4_excluded
