import Mathlib
import Parity

/-!
# Common slice images on coupling graphs

Graph update `(p, c) ↦ (c, A c - p)` on a finite simple graph `G` with adjacency matrix `A`,
coefficients in a commutative ring `R`. `Img G i t` is the set of time-`t` slices of the
configurations supported at site `i`, and `ℓ_t = ⋂_i Img G i t`.

* `common_image_zero`: for a proper 2-colouring, every `g ∈ ℓ_t` vanishes at each site whose
  colour class has a second site. Hence `ℓ_t = 0` for every `t` on every graph with a proper
  2-colouring whose classes have no singleton (`common_image_trivial`), over every commutative
  ring. The proof uses the parity support of the Chebyshev matrices and the Cassini identity
  `U_{t+1}^2 - U_t U_{t+2} = 1`.
* `ell_trivial_iff`: for every graph with a proper 2-colouring and every nontrivial commutative
  ring, `ℓ_t = 0` at every time if and only if no site is adjacent to all other sites.
* K-ring: on `cycleGraph (n + 3)` the graph update is the ring update of `Parity.lean`, the images
  coincide, the graph theorem gives the even-ring theorem, and the odd-ring vector transfers.
* K-star: on `K_{1,m}` the centre vector lies in `ℓ_1`, and no proper 2-colouring of a star gives
  its centre a partner.
* Box products of 2-colourable graphs without isolated sites; tori with even sides, `d = 2, 3`.
* The `T3.Model` instance on graphs: readouts commute on `S` and on `⨆ m, U^m S`.
* Short window: on graphs where every pair `k, l` has a site off `N[l] ∪ {k}`, the coordinate
  readouts `c_k` at time `0` and `(A c - p)_l` at time `1` commute on `S`, and `S` is spanned
  by their joint eigenspaces.
-/

namespace BornGraph

set_option linter.unusedSectionVars false

open Matrix

variable {V : Type*} [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj]
variable {R : Type*} [CommRing R]

/-- The graph update `(p, c) ↦ (c, A c - p)`: `OIBridge.SecondOrderCircuit.leap` with drive
`F c = A *ᵥ c`. -/
def step (x : V → R × R) : V → R × R :=
  fun i => ((x i).2, (G.adjMatrix R *ᵥ fun k => (x k).2) i - (x i).1)

/-- The current slice at time `t`. -/
def slice (t : ℕ) (x : V → R × R) : V → R := fun j => ((step G)^[t] x j).2

/-- A configuration supported at `i`, with previous value `a` and current value `b`. -/
def single (i : V) (a b : R) : V → R × R :=
  fun j => (a * (if j = i then 1 else 0), b * (if j = i then 1 else 0))

/-- The image at time `t` of the directions supported at `i`. -/
def Img (i : V) (t : ℕ) : Set (V → R) := {g | ∃ a b : R, slice G t (single i a b) = g}

/-- Chebyshev matrices: `U 0 = 0`, `U 1 = 1`, `U (n+2) = A U (n+1) - U n`. -/
def U : ℕ → Matrix V V R
  | 0 => 0
  | 1 => 1
  | (n + 2) => G.adjMatrix R * U (n + 1) - U n

@[simp] theorem U_zero : (U G 0 : Matrix V V R) = 0 := rfl
@[simp] theorem U_one : (U G 1 : Matrix V V R) = 1 := rfl
theorem U_succ_succ (n : ℕ) : (U G (n + 2) : Matrix V V R) = G.adjMatrix R * U G (n + 1) - U G n :=
  rfl

theorem U_two : (U G 2 : Matrix V V R) = G.adjMatrix R := by
  show G.adjMatrix R * 1 - 0 = _
  rw [mul_one, sub_zero]

theorem commute_A_U (n : ℕ) : Commute (G.adjMatrix R) (U G n) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => exact Commute.zero_right _
    | 1, _ => exact Commute.one_right _
    | (n + 2), ih =>
      rw [U_succ_succ]
      exact ((Commute.refl _).mul_right (ih (n + 1) (by omega))).sub_right (ih n (by omega))

theorem commute_U (m n : ℕ) : Commute (U G m : Matrix V V R) (U G n) := by
  induction m using Nat.strong_induction_on with
  | _ m ih =>
    match m, ih with
    | 0, _ => exact Commute.zero_left _
    | 1, _ => exact Commute.one_left _
    | (m + 2), ih =>
      rw [U_succ_succ]
      exact ((commute_A_U G n).mul_left (ih (m + 1) (by omega))).sub_left (ih m (by omega))

/-- Cassini identity: `U (n+1) U (n+1) - U n U (n+2) = 1`. -/
theorem cassini (n : ℕ) :
    (U G (n + 1) * U G (n + 1) - U G n * U G (n + 2) : Matrix V V R) = 1 := by
  induction n with
  | zero => simp [U_succ_succ]
  | succ n ih =>
    have hX : (U G (n + 2) : Matrix V V R) = G.adjMatrix R * U G (n + 1) - U G n := rfl
    have hY : (U G (n + 1 + 2) : Matrix V V R) = G.adjMatrix R * U G (n + 2) - U G (n + 1) := rfl
    have hc2 : (U G n : Matrix V V R) * U G (n + 2) = U G (n + 2) * U G n :=
      (commute_U G n (n + 2)).eq
    have e1 : (U G (n + 2) * U G (n + 2) : Matrix V V R) =
        U G (n + 2) * (G.adjMatrix R * U G (n + 1) - U G n) := by rw [← hX]
    have h3 : (U G (n + 2) * (G.adjMatrix R * U G (n + 1)) : Matrix V V R) =
        U G (n + 1) * (G.adjMatrix R * U G (n + 2)) := by
      rw [← mul_assoc, ← (commute_A_U G (n + 2)).eq, mul_assoc, (commute_U G (n + 2) (n + 1)).eq,
        ← mul_assoc, (commute_A_U G (n + 1)).eq, mul_assoc]
    rw [hc2] at ih
    rw [show n + 1 + 1 = n + 2 from rfl, hY, e1, mul_sub, mul_sub, h3, ← ih]
    abel

/-! ### Closed form of the slices of single-site directions -/

theorem step_fst (x : V → R × R) (j : V) : (step G x j).1 = (x j).2 := rfl

theorem slice_two_step (x : V → R × R) (t : ℕ) (j : V) :
    ((step G)^[t + 2] x j).2 =
      (G.adjMatrix R *ᵥ fun k => ((step G)^[t + 1] x k).2) j - ((step G)^[t] x j).2 := by
  rw [Function.iterate_succ_apply' (step G) (t + 1), Function.iterate_succ_apply' (step G) t]
  rfl

theorem mulVec_col (M : Matrix V V R) (a b : R) (P Q : Matrix V V R) (i j : V) :
    (M *ᵥ fun k => b * P k i - a * Q k i) j = b * (M * P) j i - a * (M * Q) j i := by
  simp only [mulVec, dotProduct, mul_apply, Finset.mul_sum, ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun k _ => by ring

theorem cur_single (i : V) (a b : R) (t : ℕ) (j : V) :
    ((step G)^[t] (single i a b) j).2 = b * U G (t + 1) j i - a * U G t j i := by
  induction t using Nat.strong_induction_on generalizing j with
  | _ t ih =>
    match t, ih with
    | 0, _ =>
      show ((single i a b) j).2 = _
      simp [single, Matrix.one_apply]
    | 1, _ =>
      show (G.adjMatrix R *ᵥ fun k => (single i a b k).2) j - (single i a b j).1 = _
      simp [single, U_succ_succ, Matrix.one_apply, mulVec, dotProduct]
    | (t + 2), ih =>
      rw [slice_two_step]
      have e : (fun k => ((step G)^[t + 1] (single i a b) k).2) =
          fun k => b * U G (t + 2) k i - a * U G (t + 1) k i :=
        funext fun k => ih (t + 1) (by omega) k
      rw [e, mulVec_col, ih t (by omega), U_succ_succ G (t + 1), U_succ_succ G t]
      simp only [Matrix.sub_apply]
      ring

theorem mem_Img (i : V) (t : ℕ) (g : V → R) :
    g ∈ Img G i t ↔ ∃ a b : R, ∀ j, g j = b * U G (t + 1) j i - a * U G t j i := by
  constructor
  · rintro ⟨a, b, rfl⟩
    exact ⟨a, b, fun j => cur_single G i a b t j⟩
  · rintro ⟨a, b, h⟩
    exact ⟨a, b, funext fun j => (cur_single G i a b t j).trans (h j).symm⟩

/-! ### Parity support -/

section parity

variable {G} (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
include hκ

omit [DecidableRel G.Adj] in
theorem adj_colour {a b : V} (h : G.Adj a b) : κ b = κ a + 1 := by
  have := hκ a b h
  generalize κ a = x at this ⊢; generalize κ b = y at this ⊢
  revert x y; decide

/-- The column `U n · v` vanishes off the sites of colour `κ v + n + 1`. -/
theorem U_parity (n : ℕ) (j v : V) (hj : κ j ≠ κ v + n + 1) : (U G n j v : R) = 0 := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    match n, ih with
    | 0, _ => rfl
    | 1, _ =>
      rw [U_one, Matrix.one_apply_ne]
      rintro rfl
      apply hj
      push_cast
      generalize κ j = x; revert x; decide
    | (n + 2), ih =>
      rw [U_succ_succ, Matrix.sub_apply, Matrix.mul_apply]
      have hn : κ j ≠ κ v + n + 1 := by
        intro h; apply hj; rw [h]; push_cast
        generalize κ v = x; generalize (n : ZMod 2) = c; revert x c; decide
      rw [ih n (by omega) j hn, sub_zero]
      refine Finset.sum_eq_zero fun k _ => ?_
      rw [SimpleGraph.adjMatrix_apply]
      split_ifs with hjk
      · rw [ih (n + 1) (by omega) k ?_, mul_zero]
        rw [adj_colour κ hκ hjk]
        intro h; apply hn; push_cast at h
        generalize κ v = x at h ⊢; generalize (n : ZMod 2) = c at h ⊢
        generalize κ j = y at h ⊢; revert x c y; decide
      · rw [zero_mul]

end parity

/-! ### The vanishing theorem -/

/-- Abstract form: if `g` is, on a set `C` of sites, a multiple of each column `z v`, and the
columns have a right inverse on `C`, then `g` vanishes at every site of `C` with a second site
in `C`. -/
theorem zero_of_right_inverse {W : Type*} [Fintype W] [DecidableEq W] (C : W → Prop) (z c : W → W → R)
    (lam : W → R) (g : W → R) (hg : ∀ v x, C x → g x = lam v * z v x)
    (hc : ∀ x x', C x → C x' → ∑ v, z v x * c v x' = if x = x' then 1 else 0)
    {x y : W} (hx : C x) (hy : C y) (hxy : x ≠ y) : g y = 0 := by
  have key : ∀ v, g y * z v x = g x * z v y := by
    intro v; rw [hg v x hx, hg v y hy]; ring
  calc g y = g y * ∑ v, z v x * c v x := by rw [hc x x hx hx, if_pos rfl, mul_one]
    _ = ∑ v, g x * z v y * c v x := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun v _ => by rw [← mul_assoc, key]
    _ = g x * ∑ v, z v y * c v x := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun v _ => by rw [mul_assoc]
    _ = 0 := by rw [hc y x hy hx, if_neg (Ne.symm hxy), mul_zero]

/-- For a proper 2-colouring `κ`, every `g` in the image of every site at time `t` vanishes at
each site whose colour class contains a second site. Any commutative coefficient ring. -/
theorem common_image_zero (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b) (t : ℕ)
    (g : V → R) (hall : ∀ i, g ∈ Img G i t) {x y : V} (hxy : x ≠ y) (hcol : κ x = κ y) :
    g y = 0 := by
  classical
  choose a b hab using fun i => (mem_Img G i t g).1 (hall i)
  set col := κ y
  have flip : ∀ v x, κ x ≠ κ v + (t : ZMod 2) → κ x ≠ κ v + ((t + 1 : ℕ) : ZMod 2) + 1 := by
    intro v x h h'; apply h; rw [h']; push_cast
    generalize κ v = p; generalize (t : ZMod 2) = c; revert p c; decide
  have same : ∀ v x, κ x = κ v + (t : ZMod 2) → κ x ≠ κ v + (t : ZMod 2) + 1 := by
    intro v x h h'; rw [h] at h'
    generalize κ v = p at h'; generalize (t : ZMod 2) = c at h'; revert p c; decide
  refine zero_of_right_inverse (fun x => κ x = col)
    (fun v x => U G (t + 1) x v + U G t x v)
    (fun v x' => if κ v + (t : ZMod 2) = col then U G (t + 1) v x' else -U G (t + 2) v x')
    (fun v => if κ v + (t : ZMod 2) = col then b v else -a v) g ?_ ?_ hcol rfl hxy
  · intro v x hx
    rw [hab v x]
    split_ifs with hv
    · rw [U_parity κ hκ t x v (same v x (hx.trans hv.symm))]; ring
    · rw [U_parity κ hκ (t + 1) x v (flip v x fun h => hv (h.symm.trans hx))]; ring
  · intro x x' hx _
    have hC := congrFun (congrFun (cassini (R := R) G t) x) x'
    rw [Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply, ← Finset.sum_sub_distrib] at hC
    rw [Matrix.one_apply] at hC
    rw [← hC]
    refine Finset.sum_congr rfl fun v _ => ?_
    split_ifs with hv
    · rw [U_parity κ hκ t x v (same v x (hx.trans hv.symm))]; ring
    · rw [U_parity κ hκ (t + 1) x v (flip v x fun h => hv (h.symm.trans hx))]; ring

/-- `ℓ_t = 0` at every time on every graph with a proper 2-colouring in which every site has a
second site of its colour. -/
theorem common_image_trivial (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y) (t : ℕ) (g : V → R) (hall : ∀ i, g ∈ Img G i t) :
    g = 0 := by
  funext y
  obtain ⟨x, hxy, hc⟩ := hpart y
  exact common_image_zero G κ hκ t g hall hxy hc

/-! ### K-ring: the cycle reproduces the ring -/

section ring

/-- Mathlib's `cycleGraph (n + 3)`, with its vertex type `Fin (n + 3)` read as `ZMod (n + 3)`
(definitionally equal), so that the ring operations of `Parity.lean` apply. -/
def Cyc (n : ℕ) : SimpleGraph (ZMod (n + 3)) := SimpleGraph.cycleGraph (n + 3)

theorem cyc_adj_iff {n : ℕ} (j k : ZMod (n + 3)) :
    (Cyc n).Adj j k ↔ k = j - 1 ∨ k = j + 1 := by
  show (SimpleGraph.cycleGraph (n + 3)).Adj j k ↔ _
  show j - k = 1 ∨ k - j = 1 ↔ _
  constructor
  · rintro (h | h)
    · left; linear_combination -h
    · right; linear_combination h
  · rintro (h | h)
    · left; rw [h]; ring
    · right; rw [h]; ring

theorem cyc_mulVec {n : ℕ} [DecidableRel (Cyc n).Adj]
    (c : ZMod (n + 3) → R) (j : ZMod (n + 3)) :
    ((Cyc n).adjMatrix R *ᵥ c) j = c (j - 1) + c (j + 1) := by
  rw [SimpleGraph.adjMatrix_mulVec_apply]
  have hne : j - 1 ≠ j + 1 := by
    intro h
    apply BornParity.two_ne_zero_of_three_le (L := n + 3) (by omega)
    linear_combination -h
  have e : (Cyc n).neighborFinset j = {j - 1, j + 1} := by
    ext k
    simp only [SimpleGraph.mem_neighborFinset, cyc_adj_iff, Finset.mem_insert,
      Finset.mem_singleton]
  rw [e, Finset.sum_pair hne]

/-- On `cycleGraph (n + 3)` the graph update is the ring update `BornParity.stepR`. -/
theorem step_cycle {n : ℕ} [DecidableRel (Cyc n).Adj]
    (x : ZMod (n + 3) → R × R) :
    step (Cyc n) x = BornParity.stepR x := by
  funext j
  simp only [step, BornParity.stepR]
  rw [cyc_mulVec]

/-- K-ring: on `cycleGraph (n + 3)` the graph images are the ring images. -/
theorem img_cycle {n : ℕ} [DecidableRel (Cyc n).Adj]
    (i : ZMod (n + 3)) (t : ℕ) :
    Img (R := R) (Cyc n) i t = BornParity.Img i t := by
  have hs : step (R := R) (Cyc n) = BornParity.stepR :=
    funext step_cycle
  have h1 : (single i : R → R → ZMod (n + 3) → R × R) = BornParity.single i := by
    funext a b j; simp [single, BornParity.single, BornParity.δ]
  have hsl : ∀ x, slice (R := R) (Cyc n) t x = fun j => (BornParity.stepR^[t] x j).2 := by
    intro x; unfold slice; rw [hs]
  ext g
  simp only [Img, BornParity.Img, h1, hsl, Set.mem_ofPred_eq]

/-- K-ring: the graph theorem, applied to the even cycle, gives the even-ring theorem of
`Parity.lean` (`BornParity.common_image_trivial_of_even`). -/
theorem cycle_even_from_graph {n : ℕ} [DecidableRel (Cyc n).Adj]
    (he : Even (n + 3)) (t : ℕ) (g : ZMod (n + 3) → R)
    (hall : ∀ i, g ∈ BornParity.Img i t) : g = 0 := by
  have h2 : 2 ∣ n + 3 := even_iff_two_dvd.1 he
  have h20 := BornParity.two_ne_zero_of_three_le (L := n + 3) (by omega)
  let κ : ZMod (n + 3) → ZMod 2 := BornParity.par h2
  refine common_image_trivial (Cyc n) κ ?_ ?_ t g
    fun i => by rw [img_cycle]; exact hall i
  · intro a b hab
    rcases (cyc_adj_iff a b).1 hab with h | h <;> subst h <;>
      simp only [κ, map_sub, map_add, map_one] <;>
      generalize BornParity.par h2 a = x <;> revert x <;> decide
  · intro y
    refine ⟨y + 2, fun h => h20 (by linear_combination h), ?_⟩
    simp only [κ, map_add, map_ofNat]
    generalize BornParity.par h2 y = x; revert x; decide

/-- K-odd in the kernel: on the odd cycle `2m + 3` the all-ones vector lies in the graph image of
every site at time `m + 1` (from `BornParity.ones_mem_Img_of_odd`). -/
theorem cycle_ones_mem_Img_of_odd (m : ℕ) [DecidableRel (Cyc (2 * m)).Adj]
    (i : ZMod (2 * m + 3)) :
    (fun _ => (1 : R)) ∈ Img (Cyc (2 * m)) i (m + 1) := by
  rw [img_cycle]
  exact BornParity.ones_mem_Img_of_odd (m + 1) i

end ring

/-! ### Universal vertices: the exact condition, and K-star -/

section universal

variable {G}

/-- A site adjacent to every other site (in a 2-coloured graph, the centre of a star) puts its
point vector in the image of every site at time `1`. -/
theorem universal_mem_Img (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b) (y : V)
    (huniv : ∀ v, v ≠ y → G.Adj v y) (v : V) :
    (fun j => if j = y then (1 : R) else 0) ∈ Img G v 1 := by
  rw [mem_Img]
  by_cases hv : v = y
  · subst hv
    refine ⟨-1, 0, fun j => ?_⟩
    rw [U_one, Matrix.one_apply]
    split_ifs <;> ring
  · refine ⟨0, 1, fun j => ?_⟩
    rw [show (1 + 1 : ℕ) = 2 from rfl, U_two, one_mul, zero_mul, sub_zero,
      SimpleGraph.adjMatrix_apply]
    by_cases hj : j = y
    · subst hj; rw [if_pos rfl, if_pos (huniv v hv).symm]
    · rw [if_neg hj, if_neg]
      intro hjv
      have h1 := hκ j v hjv
      have h2 := hκ v y (huniv v hv)
      have h3 := hκ j y (huniv j hj)
      revert h1 h2 h3
      generalize κ j = a; generalize κ v = b; generalize κ y = c
      revert a b c; decide

/-- A universal site has no second site of its colour. -/
theorem universal_no_partner (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b) (y : V)
    (huniv : ∀ v, v ≠ y → G.Adj v y) : ¬ ∃ x, x ≠ y ∧ κ x = κ y :=
  fun ⟨x, hx, hc⟩ => hκ x y (huniv x hx) hc

/-- The column of an isolated site stays at that site. -/
theorem U_isolated {v : V} (hv : ∀ k, ¬ G.Adj k v) (n : ℕ) (j : V) (hj : j ≠ v) :
    (U G n j v : R) = 0 := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    match n, ih with
    | 0, _ => rfl
    | 1, _ => exact Matrix.one_apply_ne hj
    | (n + 2), ih =>
      rw [U_succ_succ, Matrix.sub_apply, Matrix.mul_apply, ih n (by omega) j hj, sub_zero]
      refine Finset.sum_eq_zero fun k _ => ?_
      by_cases hk : k = v
      · subst hk; rw [SimpleGraph.adjMatrix_apply, if_neg (hv j), zero_mul]
      · rw [ih (n + 1) (by omega) k hk, mul_zero]

/-- Exact characterization. For a graph with a proper 2-colouring, over a nontrivial commutative
ring: `ℓ_t = 0` at every time if and only if no site is adjacent to all other sites. -/
theorem ell_trivial_iff [Nontrivial R] (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b) :
    (∀ (t : ℕ) (g : V → R), (∀ i, g ∈ Img G i t) → g = 0) ↔
      ¬ ∃ y, ∀ v, v ≠ y → G.Adj v y := by
  constructor
  · rintro H ⟨y, hy⟩
    have := H 1 _ (universal_mem_Img κ hκ y hy)
    simpa using congrFun this y
  · intro H t g hall
    funext y
    by_cases hp : ∃ x, x ≠ y ∧ κ x = κ y
    · obtain ⟨x, hxy, hc⟩ := hp
      exact common_image_zero G κ hκ t g hall hxy hc
    · push Not at hp H
      obtain ⟨v, hvy, hnadj⟩ := H y
      by_cases hiso : ∃ w, G.Adj v w
      · exfalso
        obtain ⟨w, hw⟩ := hiso
        have hwy : w ≠ y := by rintro rfl; exact hnadj hw
        have h1 := hκ v w hw
        have h2 := hp v hvy
        have h3 := hp w hwy
        revert h1 h2 h3
        generalize κ v = a; generalize κ w = b; generalize κ y = c
        revert a b c; decide
      · push Not at hiso
        obtain ⟨a, b, hab⟩ := (mem_Img G v t g).1 (hall v)
        rw [hab y, U_isolated (fun k h => hiso k h.symm) (t + 1) y hvy.symm,
          U_isolated (fun k h => hiso k h.symm) t y hvy.symm]
        simp

end universal

section star

variable (m : ℕ) [DecidableRel (completeBipartiteGraph Unit (Fin m)).Adj]

/-- The colouring of `K_{1,m}` by side. -/
def starColour : Unit ⊕ Fin m → ZMod 2 := fun v => if v.isLeft then 0 else 1

theorem starColour_proper :
    ∀ a b, (completeBipartiteGraph Unit (Fin m)).Adj a b → starColour m a ≠ starColour m b := by
  rintro (a | a) (b | b) h <;> simp_all [completeBipartiteGraph, starColour]

theorem star_universal : ∀ v, v ≠ Sum.inl () → (completeBipartiteGraph Unit (Fin m)).Adj v
    (Sum.inl ()) := by
  rintro (⟨⟩ | k) h
  · exact absurd rfl h
  · simp [completeBipartiteGraph]

/-- K-star: on `K_{1,m}` the centre vector lies in `ℓ_1`. -/
theorem star_ell_ne_zero [Nontrivial R] :
    ∃ g : Unit ⊕ Fin m → R, g ≠ 0 ∧ ∀ v, g ∈ Img (completeBipartiteGraph Unit (Fin m)) v 1 :=
  ⟨_, fun h => by simpa using congrFun h (Sum.inl ()),
    universal_mem_Img (starColour m) (starColour_proper m) _ (star_universal m)⟩

/-- K-star: no proper 2-colouring of a star gives its centre a partner, so the hypotheses of
`common_image_trivial` exclude every star. -/
theorem star_no_partner (κ : Unit ⊕ Fin m → ZMod 2)
    (hκ : ∀ a b, (completeBipartiteGraph Unit (Fin m)).Adj a b → κ a ≠ κ b) :
    ¬ ∃ x, x ≠ Sum.inl () ∧ κ x = κ (Sum.inl ()) :=
  universal_no_partner κ hκ _ (star_universal m)

end star

/-! ### Tori -/

section torus

variable {W : Type*} [Fintype W] [DecidableEq W] {H : SimpleGraph W} [DecidableRel H.Adj]

/-- The colouring of a box product by the sum of the factor colours. -/
def boxColour (κ₁ : V → ZMod 2) (κ₂ : W → ZMod 2) (x : V × W) : ZMod 2 := κ₁ x.1 + κ₂ x.2

omit [DecidableRel G.Adj] [DecidableRel H.Adj] in
/-- `boxColour` is a proper 2-colouring of `G □ H`. -/
theorem box_colouring {κ₁ : V → ZMod 2} {κ₂ : W → ZMod 2}
    (h₁ : ∀ a b, G.Adj a b → κ₁ a ≠ κ₁ b) (h₂ : ∀ a b, H.Adj a b → κ₂ a ≠ κ₂ b) :
    ∀ a b, (G.boxProd H).Adj a b → boxColour κ₁ κ₂ a ≠ boxColour κ₁ κ₂ b := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ h
  unfold boxColour
  rcases SimpleGraph.boxProd_adj.1 h with ⟨ha, hb⟩ | ⟨hb, ha⟩
  · simp only at ha hb ⊢; subst hb
    rw [adj_colour κ₁ h₁ ha]
    generalize κ₁ a = x; generalize κ₂ b = y; revert x y; decide
  · simp only at ha hb ⊢; subst ha
    rw [adj_colour κ₂ h₂ hb]
    generalize κ₁ a = x; generalize κ₂ b = y; revert x y; decide

omit [DecidableRel G.Adj] [DecidableRel H.Adj] in
/-- Every site of `G □ H` has a second site of its `boxColour` when no factor has an isolated
site. -/
theorem box_partner {κ₁ : V → ZMod 2} {κ₂ : W → ZMod 2}
    (h₁ : ∀ a b, G.Adj a b → κ₁ a ≠ κ₁ b) (h₂ : ∀ a b, H.Adj a b → κ₂ a ≠ κ₂ b)
    (n₁ : ∀ a, ∃ a', G.Adj a a') (n₂ : ∀ b, ∃ b', H.Adj b b') (y : V × W) :
    ∃ x, x ≠ y ∧ boxColour κ₁ κ₂ x = boxColour κ₁ κ₂ y := by
  obtain ⟨a', ha⟩ := n₁ y.1
  obtain ⟨b', hb⟩ := n₂ y.2
  refine ⟨(a', b'), fun h => G.ne_of_adj ha (congrArg Prod.fst h).symm, ?_⟩
  unfold boxColour
  simp only
  rw [adj_colour κ₁ h₁ ha, adj_colour κ₂ h₂ hb]
  generalize κ₁ y.1 = x; generalize κ₂ y.2 = z; revert x z; decide

omit [DecidableRel G.Adj] [DecidableRel H.Adj] in
theorem box_neighbour (n₁ : ∀ a, ∃ a', G.Adj a a') (y : V × W) :
    ∃ x, (G.boxProd H).Adj y x := by
  obtain ⟨a', ha⟩ := n₁ y.1
  exact ⟨(a', y.2), SimpleGraph.boxProd_adj.2 (Or.inl ⟨ha, rfl⟩)⟩

omit [DecidableRel G.Adj] [DecidableRel H.Adj] in
/-- Box products: if `G` and `H` have proper 2-colourings and no isolated site, then
`ℓ_t(G □ H) = 0` at every time, over every commutative ring. -/
theorem box_common_image_trivial {κ₁ : V → ZMod 2} {κ₂ : W → ZMod 2}
    (h₁ : ∀ a b, G.Adj a b → κ₁ a ≠ κ₁ b) (h₂ : ∀ a b, H.Adj a b → κ₂ a ≠ κ₂ b)
    (n₁ : ∀ a, ∃ a', G.Adj a a') (n₂ : ∀ b, ∃ b', H.Adj b b') [DecidableRel (G.boxProd H).Adj]
    (t : ℕ) (g : V × W → R) (hall : ∀ i, g ∈ Img (G.boxProd H) i t) : g = 0 :=
  common_image_trivial _ (boxColour κ₁ κ₂) (box_colouring G h₁ h₂)
    (box_partner G h₁ h₂ n₁ n₂) t g hall

/-- Parity colouring of an even cycle (from `cycleGraph.bicoloring_of_even`). -/
def cycColour (n : ℕ) (he : Even (n + 2)) (u : Fin (n + 2)) : ZMod 2 :=
  if SimpleGraph.cycleGraph.bicoloring_of_even (n + 2) he u then 0 else 1

theorem cycColour_proper (n : ℕ) (he : Even (n + 2)) :
    ∀ a b, (SimpleGraph.cycleGraph (n + 2)).Adj a b → cycColour n he a ≠ cycColour n he b := by
  intro a b h
  have := (SimpleGraph.cycleGraph.bicoloring_of_even (n + 2) he).valid h
  unfold cycColour
  revert this
  cases SimpleGraph.cycleGraph.bicoloring_of_even (n + 2) he a <;>
    cases SimpleGraph.cycleGraph.bicoloring_of_even (n + 2) he b <;> decide

theorem cyc_neighbour (n : ℕ) (a : Fin (n + 2)) : ∃ a', (SimpleGraph.cycleGraph (n + 2)).Adj a a' :=
  ⟨a + 1, Or.inr (add_sub_cancel_left a 1)⟩

/-- Two-dimensional tori with even sides: `ℓ_t = 0` at every time, any commutative ring. -/
theorem torus2_common_image_trivial (n₁ n₂ : ℕ) (he₁ : Even (n₁ + 2)) (he₂ : Even (n₂ + 2))
    [DecidableRel ((SimpleGraph.cycleGraph (n₁ + 2)).boxProd (SimpleGraph.cycleGraph (n₂ + 2))).Adj]
    (t : ℕ) (g : Fin (n₁ + 2) × Fin (n₂ + 2) → R)
    (hall : ∀ i, g ∈ Img ((SimpleGraph.cycleGraph (n₁ + 2)).boxProd (SimpleGraph.cycleGraph (n₂ + 2))) i t) : g = 0 :=
  box_common_image_trivial _ (cycColour_proper n₁ he₁) (cycColour_proper n₂ he₂)
    (cyc_neighbour n₁) (cyc_neighbour n₂) t g hall

/-- Three-dimensional tori with even sides: `ℓ_t = 0` at every time, any commutative ring. -/
theorem torus3_common_image_trivial (n₁ n₂ n₃ : ℕ) (he₁ : Even (n₁ + 2)) (he₂ : Even (n₂ + 2))
    (he₃ : Even (n₃ + 2))
    [DecidableRel (((SimpleGraph.cycleGraph (n₁ + 2)).boxProd (SimpleGraph.cycleGraph (n₂ + 2))).boxProd (SimpleGraph.cycleGraph (n₃ + 2))).Adj]
    (t : ℕ) (g : (Fin (n₁ + 2) × Fin (n₂ + 2)) × Fin (n₃ + 2) → R)
    (hall : ∀ i, g ∈ Img (((SimpleGraph.cycleGraph (n₁ + 2)).boxProd (SimpleGraph.cycleGraph (n₂ + 2))).boxProd (SimpleGraph.cycleGraph (n₃ + 2))) i t) : g = 0 :=
  box_common_image_trivial ((SimpleGraph.cycleGraph (n₁ + 2)).boxProd (SimpleGraph.cycleGraph (n₂ + 2)))
    (box_colouring _ (cycColour_proper n₁ he₁) (cycColour_proper n₂ he₂))
    (cycColour_proper n₃ he₃)
    (box_neighbour _ (cyc_neighbour n₁)) (cyc_neighbour n₃) t g hall

end torus

/-! ### The `T3.Model` instance on graphs -/

section model

theorem step_add (x z : V → R × R) : step G (x + z) = step G x + step G z := by
  have e : (fun k => ((x + z) k).2) = (fun k => (x k).2) + fun k => (z k).2 := rfl
  funext j
  simp only [step]
  rw [e, Matrix.mulVec_add]
  ext <;> simp only [step, Pi.add_apply, Prod.fst_add, Prod.snd_add]
  ring

theorem iterate_add (t : ℕ) (x z : V → R × R) :
    (step G)^[t] (x + z) = (step G)^[t] x + (step G)^[t] z := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
      Function.iterate_succ_apply', ih, step_add]

theorem sub_eq_single (i : V) (x x' : V → R × R) (h : ∀ k, k ≠ i → x' k = x k) :
    x' - x = single i ((x' i).1 - (x i).1) ((x' i).2 - (x i).2) := by
  funext k
  by_cases hk : k = i
  · subst hk; ext <;> simp [single]
  · ext <;> simp [single, hk, h k hk]

theorem slice_fib (t : ℕ) (i : V) (x x' : V → R × R) (h : ∀ k, k ≠ i → x' k = x k) :
    slice G t x' - slice G t x ∈ Img G i t := by
  refine ⟨(x' i).1 - (x i).1, (x' i).2 - (x i).2, ?_⟩
  rw [← sub_eq_single i x x' h]
  funext j
  have := congrFun (iterate_add G t x (x' - x)) j
  rw [add_sub_cancel] at this
  simp only [slice, Pi.sub_apply, this, Pi.add_apply, Prod.snd_add]
  ring

/-- `ℓ_t = 0` in the slice form that `T3.Model.EllTrivial` uses. -/
theorem graph_ellTrivial (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y) (t : ℕ) (x : V → R × R) (y : V → R)
    (hy : ∀ i, ∃ x', (∀ k, k ≠ i → x' k = x k) ∧ slice G t x' = y) : y = slice G t x := by
  have h0 := common_image_trivial G κ hκ hpart t (y - slice G t x) fun i => by
    obtain ⟨x', hx', rfl⟩ := hy i
    exact slice_fib G t i x x' hx'
  exact sub_eq_zero.1 h0

/-- The inverse update `(p, c) ↦ (A p - c, p)`. -/
def stepInv (x : V → R × R) : V → R × R :=
  fun j => ((G.adjMatrix R *ᵥ fun k => (x k).1) j - (x j).2, (x j).1)

/-- The update as a permutation of the configuration space. -/
def stepPerm : Equiv.Perm (V → R × R) where
  toFun := step G
  invFun := stepInv G
  left_inv x := by funext j; simp only [step, stepInv]; ext <;> simp
  right_inv x := by funext j; simp only [step, stepInv]; ext <;> simp

/-- Over a finite coefficient ring the update is periodic, and `p` is read on the slice at
`P - 1`. -/
theorem exists_period [Fintype R] [DecidableEq R] :
    ∃ P, 0 < P ∧ ∀ x : V → R × R, slice G (P - 1) x = fun k => (x k).1 := by
  refine ⟨orderOf (stepPerm (R := R) G), orderOf_pos _, fun x => ?_⟩
  have hP := pow_orderOf_eq_one (stepPerm (R := R) G)
  have hx : (step G)^[orderOf (stepPerm (R := R) G)] x = x := by
    have h1 : (⇑(stepPerm (R := R) G ^ orderOf (stepPerm (R := R) G))) x = x := by
      rw [hP]; rfl
    rw [Equiv.Perm.coe_pow] at h1
    exact h1
  obtain ⟨m, hm⟩ : ∃ m, orderOf (stepPerm (R := R) G) = m + 1 :=
    Nat.exists_eq_succ_of_ne_zero (orderOf_pos _).ne'
  rw [hm] at hx ⊢
  funext k
  conv_rhs => rw [← hx]
  rw [Function.iterate_succ_apply']
  rfl

omit [DecidableRel G.Adj] in
theorem three_sites (h3 : 3 ≤ Fintype.card V) (k l : V) : ∃ i, i ≠ k ∧ i ≠ l := by
  by_contra H
  simp only [not_exists, not_and_or, not_not] at H
  have hsub : (Finset.univ : Finset V) ⊆ {k, l} := fun i _ => by
    rcases H i with h | h <;> simp [h]
  have := (Finset.card_le_card hsub).trans (Finset.card_insert_le _ _)
  rw [Finset.card_univ] at this
  simp at this
  omega

/-- T3 on graphs. For a graph with a proper 2-colouring in which every site has a second site
of its colour, at least three sites and a finite commutative coefficient ring, under HM (weakest
instance) and DQ (i) at every time, the readouts at any two times commute on `S`. -/
theorem graph_readouts_commute [Fintype R] [DecidableEq R] {𝕜 H : Type*} [CommRing 𝕜]
    [AddCommGroup H] [Module 𝕜 H] (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y) (h3 : 3 ≤ Fintype.card V)
    (M : BornParity.T3.Model 𝕜 H V R) (hf : M.f = slice G) (hT : ∀ t, t ∈ M.T)
    (s t : ℕ) (y y' : V → R) :
    ∀ w ∈ M.S, (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  have : Nonempty V := Fintype.card_pos_iff.1 (by omega)
  obtain ⟨P, -, hP⟩ := exists_period (R := R) G
  have hc : ∀ x, M.f 0 x = fun k => (x k).2 := fun x => by rw [hf]; rfl
  have hp : ∀ x, M.f (P - 1) x = fun k => (x k).1 := fun x => by rw [hf]; exact hP x
  have hℓ : ∀ r, M.EllTrivial r := fun r x y hy => by
    rw [hf] at hy ⊢
    exact graph_ellTrivial G κ hκ hpart r x y fun i => by
      obtain ⟨x', hx', e⟩ := hy i
      exact ⟨x', hx', e⟩
  exact BornParity.T3.Model.readouts_commute (hT 0) (hT (P - 1)) hc hp (three_sites h3)
    (hT s) (hT t) (hℓ s) (hℓ t) y y'

/-- The same on `⨆ m, U^m S`, for readouts of the form `U^{-t} P_y U^t`. -/
theorem graph_readouts_commute_K [Fintype R] [DecidableEq R] {𝕜 H : Type*} [CommRing 𝕜]
    [AddCommGroup H] [Module 𝕜 H] (κ : V → ZMod 2) (hκ : ∀ a b, G.Adj a b → κ a ≠ κ b)
    (hpart : ∀ y, ∃ x, x ≠ y ∧ κ x = κ y) (h3 : 3 ≤ Fintype.card V)
    (M : BornParity.T3.Model 𝕜 H V R) (hf : M.f = slice G) (hT : ∀ t, t ∈ M.T)
    (P : (V → R) → Module.End 𝕜 H) (Uop : (Module.End 𝕜 H)ˣ)
    (hQ : ∀ t y, (M.Q t).P y = BornParity.T3.heis Uop t (P y)) (s t : ℕ) (y y' : V → R) :
    ∀ w ∈ ⨆ m : ℕ, M.S.map ((Uop ^ m : (Module.End 𝕜 H)ˣ) : Module.End 𝕜 H),
      (M.Q s).P y ((M.Q t).P y' w) = (M.Q t).P y' ((M.Q s).P y w) := by
  simp only [hQ]
  refine BornParity.T3.commute_on_orbit P Uop M.S (fun s t y y' w hw => ?_) s t y y'
  have := graph_readouts_commute G κ hκ hpart h3 M hf hT s t y y' w hw
  simpa only [hQ] using this

end model

/-! ### Short window: T3 (c) from the readouts at times `0` and `1` -/

section window

open BornParity.T3

variable {𝕜 H : Type*} [CommRing 𝕜] [AddCommGroup H] [Module 𝕜 H]

/-- A sufficient condition for the window condition: every closed neighbourhood leaves at least
two sites out. -/
theorem window_cond_of_card (hdeg : ∀ l, (G.neighborFinset l).card + 2 < Fintype.card V)
    (k l : V) : ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ G.Adj l i := by
  by_contra H
  simp only [not_exists, not_and_or, not_not] at H
  have hsub : (Finset.univ : Finset V) ⊆ insert k (insert l (G.neighborFinset l)) := by
    intro i _
    rcases H i with h | h | h
    · simp [h]
    · simp [h]
    · simp [SimpleGraph.mem_neighborFinset, h]
  have := (Finset.card_le_card hsub).trans ((Finset.card_insert_le _ _).trans
    (Nat.succ_le_succ (Finset.card_insert_le _ _)))
  have := hdeg l
  rw [Finset.card_univ] at *
  omega

/-- The slice at time `1` at `l` does not depend on site `i` when `i ∉ N[l]`. -/
theorem slice_one_off {i l : V} (hil : i ≠ l) (hadj : ¬ G.Adj l i) (x x' : V → R × R)
    (hx' : ∀ k, k ≠ i → x' k = x k) : slice G 1 x' l = slice G 1 x l := by
  simp only [slice, Function.iterate_one, step, SimpleGraph.adjMatrix_mulVec_apply]
  rw [hx' l (Ne.symm hil)]
  congr 1
  refine Finset.sum_congr rfl fun u hu => ?_
  rw [hx' u]
  rintro rfl
  exact hadj ((SimpleGraph.mem_neighborFinset _ _ _).1 hu)

/-- An event fixing coordinates of one readout maps `S` to `S` and commutes on `S` with `E`, when
each coordinate event does. -/
theorem fixed_ev [Fintype R] [DecidableEq R] (Q : PVM 𝕜 H (V → R)) (S : Submodule 𝕜 H)
    (E : Module.End 𝕜 H)
    (hmap : ∀ k a, ∀ w ∈ S, Q.ev (Finset.univ.filter fun z => z k = a) w ∈ S)
    (hc : ∀ k a, ∀ w ∈ S, E (Q.ev (Finset.univ.filter fun z => z k = a) w) =
      Q.ev (Finset.univ.filter fun z => z k = a) (E w))
    (y : V → R) (K : Finset V) :
    (∀ w ∈ S, Q.ev (Finset.univ.filter fun z => ∀ k ∈ K, z k = y k) w ∈ S) ∧
      ∀ w ∈ S, E (Q.ev (Finset.univ.filter fun z => ∀ k ∈ K, z k = y k) w) =
        Q.ev (Finset.univ.filter fun z => ∀ k ∈ K, z k = y k) (E w) := by
  induction K using Finset.induction_on with
  | empty =>
    simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true, Finset.filter_true,
      Q.ev_univ, Module.End.one_apply]
    exact ⟨fun w hw => hw, trivial⟩
  | insert k0 K hk0 ih =>
    have e : (Finset.univ.filter fun z : V → R => ∀ k ∈ insert k0 K, z k = y k) =
        (Finset.univ.filter fun z => z k0 = y k0) ∩
          (Finset.univ.filter fun z => ∀ k ∈ K, z k = y k) := by
      ext z; simp
    rw [e, ← Q.ev_mul_ev]
    refine ⟨fun w hw => hmap k0 _ _ (ih.1 w hw), fun w hw => ?_⟩
    simp only [Module.End.mul_apply]
    rw [hc k0 _ _ (ih.1 w hw), ih.2 w hw]

theorem P_eq_fixed [Fintype R] [DecidableEq R] (Q : PVM 𝕜 H (V → R)) (y : V → R) :
    Q.P y = Q.ev (Finset.univ.filter fun z => ∀ k ∈ (Finset.univ : Finset V), z k = y k) := by
  rw [← Q.ev_singleton]
  congr 1
  ext z
  simp [funext_iff]

theorem coord_P [Fintype R] [DecidableEq R] (Q : PVM 𝕜 H (V → R)) (y : V → R) (k : V) (w : H) :
    Q.ev (Finset.univ.filter fun z => z k = y k) (Q.P y w) = Q.P y w := by
  rw [← Q.ev_singleton, ← Module.End.mul_apply, Q.ev_mul_ev]
  congr 2
  ext z
  simp only [Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and,
    Finset.mem_singleton]
  constructor
  · exact fun h => h.2
  · rintro rfl; exact ⟨rfl, rfl⟩

variable [Fintype R] [DecidableEq R] (M : Model 𝕜 H V R) (h0 : 0 ∈ M.T) (h1 : 1 ∈ M.T)
  (hf0 : ∀ x, M.f 0 x = fun k => (x k).2) (hf1 : ∀ x, M.f 1 x = slice G 1 x)
  (hcond : ∀ k l, ∃ i, i ≠ k ∧ i ≠ l ∧ ¬ G.Adj l i)

/-- Joint eigenspace in `S` of `c_k` read at time `0` and `(A c - p)_k` read at time `1`. -/
def Spt01 (x : V → R × R) : Submodule 𝕜 H :=
  M.S ⊓ ⨅ k, (LinearMap.eqLocus (M.coordEv 0 k (x k).2) LinearMap.id ⊓
    LinearMap.eqLocus (M.coordEv 1 k (slice G 1 x k)) LinearMap.id)

include hf0 in
theorem offDep0 {i k : V} (hik : i ≠ k) (a : R) :
    M.OffDep 0 i (Finset.univ.filter fun z => z k = a) := by
  intro x x' hx'
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf0, hx' k (Ne.symm hik)]

include hf1 in
theorem offDep1 {i l : V} (hil : i ≠ l) (hadj : ¬ G.Adj l i) (b : R) :
    M.OffDep 1 i (Finset.univ.filter fun z => z l = b) := by
  intro x x' hx'
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf1,
    slice_one_off G hil hadj x x' hx']

include h0 h1 hf0 hf1 hcond in
/-- Short window, commutation: `c_k` at time `0` and `(A c - p)_l` at time `1` commute on `S`. -/
theorem coord_comm01 (k l : V) (a b : R) :
    ∀ w ∈ M.S, M.coordEv 0 k a (M.coordEv 1 l b w) = M.coordEv 1 l b (M.coordEv 0 k a w) := by
  obtain ⟨i, hik, hil, hadj⟩ := hcond k l
  exact M.comm_S h0 h1 (offDep0 M hf0 hik a) (offDep1 G M hf1 hil hadj b)

include h0 h1 hf0 hf1 hcond in
/-- Short window, decomposition (T3 (c) from times `0` and `1`): `S` is spanned by the joint
eigenspaces of the `2n` coordinate readouts `c_k` (time `0`) and `(A c - p)_k` (time `1`). -/
theorem S_le_iSup_Spt01 : M.S ≤ ⨆ x, Spt01 G M x := by
  have map0 : ∀ k a, ∀ w ∈ M.S, M.coordEv 0 k a w ∈ M.S := fun k a => by
    obtain ⟨i, hik, -, -⟩ := hcond k k
    exact M.mapsTo_S h0 (offDep0 M hf0 hik a)
  have map1 : ∀ l b, ∀ w ∈ M.S, M.coordEv 1 l b w ∈ M.S := fun l b => by
    obtain ⟨i, -, hil, hadj⟩ := hcond l l
    exact M.mapsTo_S h1 (offDep1 G M hf1 hil hadj b)
  have P0 : ∀ y, (∀ w ∈ M.S, (M.Q 0).P y w ∈ M.S) ∧ ∀ l b, ∀ w ∈ M.S,
      M.coordEv 1 l b ((M.Q 0).P y w) = (M.Q 0).P y (M.coordEv 1 l b w) := by
    intro y
    refine ⟨fun w hw => ?_, fun l b w hw => ?_⟩
    · rw [P_eq_fixed]
      exact (fixed_ev (M.Q 0) M.S 1 map0 (fun _ _ _ _ => rfl) y _).1 w hw
    · rw [P_eq_fixed]
      exact (fixed_ev (M.Q 0) M.S (M.coordEv 1 l b) map0
        (fun k a v hv => (coord_comm01 G M h0 h1 hf0 hf1 hcond k l a b v hv).symm) y _).2 w hw
  have P1 : ∀ y, ∀ w ∈ M.S, (M.Q 1).P y w ∈ M.S := by
    intro y w hw
    rw [P_eq_fixed]
    exact (fixed_ev (M.Q 1) M.S 1 map1 (fun _ _ _ _ => rfl) y _).1 w hw
  intro w hw
  have hexp : w = ∑ y0, ∑ y1, (M.Q 0).P y0 ((M.Q 1).P y1 w) := by
    simp_rw [← map_sum, (M.Q 1).sum_apply, (M.Q 0).sum_apply]
  rw [hexp]
  refine Submodule.sum_mem _ fun y0 _ => Submodule.sum_mem _ fun y1 _ => ?_
  let x : V → R × R := fun k => ((G.adjMatrix R *ᵥ y0) k - y1 k, y0 k)
  have hs1 : ∀ k, slice G 1 x k = y1 k := by
    intro k
    simp only [slice, Function.iterate_one, step, x]
    ring
  apply Submodule.mem_iSup_of_mem x
  simp only [Spt01, Submodule.mem_inf, Submodule.mem_iInf, LinearMap.mem_eqLocus,
    LinearMap.id_apply]
  have hv : (M.Q 1).P y1 w ∈ M.S := P1 y1 w hw
  refine ⟨(P0 y0).1 _ hv, fun k => ⟨?_, ?_⟩⟩
  · exact coord_P (M.Q 0) y0 k _
  · rw [hs1, (P0 y0).2 k (y1 k) _ hv]
    show (M.Q 0).P y0 ((M.Q 1).ev _ ((M.Q 1).P y1 w)) = _
    rw [coord_P (M.Q 1) y1 k w]

end window

end BornGraph

#print axioms BornGraph.cassini
#print axioms BornGraph.U_parity
#print axioms BornGraph.common_image_zero
#print axioms BornGraph.common_image_trivial
#print axioms BornGraph.img_cycle
#print axioms BornGraph.cycle_even_from_graph
#print axioms BornGraph.cycle_ones_mem_Img_of_odd
#print axioms BornGraph.universal_mem_Img
#print axioms BornGraph.U_isolated
#print axioms BornGraph.ell_trivial_iff
#print axioms BornGraph.star_ell_ne_zero
#print axioms BornGraph.star_no_partner
#print axioms BornGraph.box_common_image_trivial
#print axioms BornGraph.torus2_common_image_trivial
#print axioms BornGraph.torus3_common_image_trivial
#print axioms BornGraph.graph_readouts_commute
#print axioms BornGraph.graph_readouts_commute_K
#print axioms BornGraph.window_cond_of_card
#print axioms BornGraph.coord_comm01
#print axioms BornGraph.S_le_iSup_Spt01
