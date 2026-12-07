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

end graph

end BornWindow

#print axioms BornWindow.pinned_window
#print axioms BornWindow.P_on_Spt'
#print axioms BornWindow.pinned_window_graph
#print axioms BornWindow.ellPin_of_sub_D
