import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.Set.Card
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false

/-! # Additive rule: when two questions about a cell exclude each other
A state is `(now, before)`, digits in a field `K` (for example Z/q, q prime). -/
namespace Exclude
open Finset
variable {V K : Type*} [Fintype V] [DecidableEq V] [Field K]
abbrev State (V K : Type*) := (V → K) × (V → K)

/-- the pairing: sum over cells of now * before' - before * now' -/
def pair : LinearMap.BilinForm K (State V K) :=
  LinearMap.mk₂ K (fun z z' => ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n))
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun a b c => by rw [← sum_add_distrib]; exact sum_congr rfl fun n _ => by simp; ring)
    (fun k a b => by rw [smul_sum]; exact sum_congr rfl fun n _ => by simp; ring)
theorem pair_def (z z' : State V K) : pair z z' = ∑ n, (z.1 n * z'.2 n - z.2 n * z'.1 n) := rfl
theorem pair_swap (z z' : State V K) : pair z z' = - pair z' z := by
  rw [pair_def, pair_def, ← sum_neg_distrib]; exact sum_congr rfl fun n _ => by ring
theorem pair_refl : (pair : LinearMap.BilinForm K (State V K)).IsRefl := fun a b h => by rw [pair_swap, h, neg_zero]

/-- the state with one digit 1: "now" at `n`, or "before" at `n` -/
def one1 (n : V) : State V K := (Pi.single n 1, 0)
def one2 (n : V) : State V K := (0, Pi.single n 1)
theorem pair1 (n : V) (z : State V K) : pair (one1 n) z = z.2 n := by
  simp [pair_def, one1, Pi.single_apply]
theorem pair2 (n : V) (z : State V K) : pair (one2 n) z = - z.1 n := by
  simp [pair_def, one2, Pi.single_apply]
theorem pair_nondeg : (pair : LinearMap.BilinForm K (State V K)).Nondegenerate := by
  have l : ∀ z : State V K, (∀ y, pair y z = 0) → z = 0 := fun z h => by
    refine Prod.ext (funext fun n => ?_) (funext fun n => ?_)
    · have := h (one2 n); rw [pair2] at this; simpa using this
    · have := h (one1 n); rwa [pair1] at this
  exact ⟨fun z h => l z fun y => by rw [pair_swap, h, neg_zero], fun z h => l z h⟩

/-! ## The general statement: any linear motion that keeps the pairing -/
section general
variable (M : State V K →ₗ[K] State V K) (keep : ∀ z z', pair (M z) (M z') = pair z z') (onto : Function.Surjective M)

/-- what region `R` holds later: both digits of all its cells -/
def look (R : Set V) (z : State V K) : R → K × K := fun n => ((M z).1 n, (M z).2 n)

/-- **Class of starts.** The start is `z0 + W`, all its elements equally likely. `cell`: every start of the record cells `C` occurs.
`null`: the known digits have zero mutual pairing, in the form: `W` contains everything that has zero pairing with `W`. -/
structure Class (C : Set V) (W : Submodule K (State V K)) : Prop where
  cell : ∀ n ∈ C, one1 n ∈ W ∧ one2 n ∈ W
  null : pair.orthogonal W ≤ W

variable {M} {C : Set V} {W : Submodule K (State V K)} (hW : Class C W)
include keep onto hW

/-- **Key.** If region `R` settles the question `pair e` (any function `g` as readout), there is a shift `d` of the START that moves the record along
`e`, moves the outside only within the unknown digits, and is later invisible outside `R`. -/
theorem key {R : Set V} {X : Type*} (g : (R → K × K) → X) (h : K → X) (hh : Function.Injective h) (z0 e : State V K) (he : e ∈ W)
    (sees : ∀ z, z - z0 ∈ W → g (look M R z) = h (pair e z)) (c : K) :
    ∃ d ∈ W, (∀ n ∈ C, d.1 n = c * e.1 n ∧ d.2 n = c * e.2 n) ∧ ∀ n, n ∉ R → (M d).1 n = 0 ∧ (M d).2 n = 0 := by
  let U : Submodule K (State V K) :=
    { carrier := {a | ∀ n, n ∉ R → (M a).1 n = 0 ∧ (M a).2 n = 0}
      zero_mem' := fun n _ => by simp
      add_mem' := fun ha hb n hn => by simp [ha n hn, hb n hn]
      smul_mem' := fun k a ha n hn => by simp [ha n hn] }
  have mem : e ∈ pair.orthogonal (pair.orthogonal (pair.orthogonal W ⊔ U)) := by
    intro z hz
    have z1 : z ∈ W := by
      rw [← LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl W]
      exact fun l hl => hz l (Submodule.mem_sup_left hl)
    have z2 : ∀ n : V, n ∈ R → (M z).1 n = 0 ∧ (M z).2 n = 0 := fun n hn => by
      have off : ∀ m, m ∉ R → m ≠ n := fun m hm f => hm (f ▸ hn)
      constructor
      · obtain ⟨a, ha⟩ := onto (one2 n)
        have := hz a (Submodule.mem_sup_right fun m hm => by rw [ha]; simp [one2, off m hm])
        rw [← keep, ha, pair2] at this; simpa using this
      · obtain ⟨a, ha⟩ := onto (one1 n)
        have := hz a (Submodule.mem_sup_right fun m hm => by rw [ha]; simp [one1, off m hm])
        rwa [← keep, ha, pair1] at this
    have s0 := sees z0 (by simp)
    have s1 := sees (z0 + z) (by simpa using z1)
    have same : look M R (z0 + z) = look M R z0 := funext fun n => by simp [look, z2 n.1 n.2]
    rw [same, s0] at s1
    have := hh s1
    rw [map_add] at this
    rw [pair_swap]; simpa using this
  rw [LinearMap.BilinForm.orthogonal_orthogonal pair_nondeg pair_refl] at mem
  obtain ⟨l, hl, a, ha, rfl⟩ := Submodule.mem_sup.1 mem
  have aW : a ∈ W := by simpa using W.sub_mem he (hW.null hl)
  refine ⟨c • a, W.smul_mem c aW, fun n hn => ?_, fun n hn => by simp [ha n hn]⟩
  have l1 := hl _ (hW.cell n hn).2
  have l2 := hl _ (hW.cell n hn).1
  rw [pair2] at l1; rw [pair1] at l2
  have l1' : l.1 n = 0 := by simpa using l1
  simp [l1', l2]

/-- **Strong exclusion, any functions as readouts.** If region `R` settles `pair e`, then for a region `S` without a cell in common with `R`, and for
every function `g'` of its content: the number of starts that give the value `y` is the same for the record `r` and for the record `r + c e`. -/
theorem blind {R S : Set V} (dis : Disjoint R S) {X Y : Type*} (g : (R → K × K) → X) (h : K → X) (hh : Function.Injective h) (z0 e : State V K)
    (he : e ∈ W) (sees : ∀ z, z - z0 ∈ W → g (look M R z) = h (pair e z)) (c : K) (g' : (S → K × K) → Y) (y : Y) (r : State V K) :
    {z : State V K | z - z0 ∈ W ∧ (∀ n ∈ C, z.1 n = r.1 n + c * e.1 n ∧ z.2 n = r.2 n + c * e.2 n) ∧ g' (look M S z) = y}.ncard
      = {z : State V K | z - z0 ∈ W ∧ (∀ n ∈ C, z.1 n = r.1 n ∧ z.2 n = r.2 n) ∧ g' (look M S z) = y}.ncard := by
  obtain ⟨d, dW, dC, dR⟩ := key keep onto hW g h hh z0 e he sees c
  have same : ∀ z, look M S (z + d) = look M S z := fun z => funext fun n => by
    simp [look, dR n.1 fun f => (Set.disjoint_left.1 dis f) n.2]
  refine Eq.trans ?_ (Set.ncard_image_of_injective _ (add_left_injective d))
  congr 1; ext z
  simp only [Set.mem_image, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨a, b, k⟩
    refine ⟨z - d, ⟨by simpa [sub_right_comm] using W.sub_mem a dW, fun n hn => ?_, by rw [← same, sub_add_cancel]; exact k⟩, by simp⟩
    simp [b n hn, dC n hn]
  · rintro ⟨z, ⟨a, b, k⟩, rfl⟩
    refine ⟨by simpa [add_sub_right_comm] using W.add_mem a dW, fun n hn => ?_, by rw [same]; exact k⟩
    simp [b n hn, dC n hn]

/-- **Exclusion.** Two regions without a common cell never settle `pair e` and `pair e'`, if these two questions are not paired to zero. -/
theorem never_both {R S : Set V} (dis : Disjoint R S) {X Y : Type*} (g : (R → K × K) → X) (h : K → X) (hh : Function.Injective h)
    (g' : (S → K × K) → Y) (h' : K → Y) (hh' : Function.Injective h') (z0 e e' : State V K) (he : e ∈ W) (he' : e' ∈ W)
    (inC : ∀ n, n ∉ C → e'.1 n = 0 ∧ e'.2 n = 0) (ne : pair e' e ≠ 0)
    (sees : ∀ z, z - z0 ∈ W → g (look M R z) = h (pair e z)) (sees' : ∀ z, z - z0 ∈ W → g' (look M S z) = h' (pair e' z)) : False := by
  obtain ⟨d, dW, dC, dR⟩ := key keep onto hW g h hh z0 e he sees 1
  have same : look M S (z0 + d) = look M S z0 := funext fun n => by
    simp [look, dR n.1 fun f => (Set.disjoint_left.1 dis f) n.2]
  have a := sees' (z0 + d) (by simpa using dW)
  rw [same, sees' z0 (by simp)] at a
  have b := hh' a
  rw [map_add] at b
  refine ne ?_
  have : pair e' d = pair e' e := sum_congr rfl fun n _ => by
    by_cases hn : n ∈ C
    · simp [dC n hn]
    · simp [inC n hn]
  rw [← this]; simpa using b
end general

/-! ## The additive rule on any finite graph with symmetric links -/
section law
variable (N : (V → K) →ₗ[K] (V → K))
/-- next = (sum over the neighbours, `N`) - before -/
def step : State V K →ₗ[K] State V K := (N ∘ₗ LinearMap.fst K _ _ - LinearMap.snd K _ _).prod (LinearMap.fst K _ _)
theorem step_apply (z : State V K) : step N z = (N z.1 - z.2, z.1) := rfl
def run : ℕ → State V K →ₗ[K] State V K
  | 0 => LinearMap.id
  | t + 1 => step N ∘ₗ run t

theorem run_keep (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (t : ℕ) (z z' : State V K) :
    pair (run N t z) (run N t z') = pair z z' := by
  induction t with
  | zero => rfl
  | succ t ih =>
    rw [← ih]
    show pair (step N _) (step N _) = _
    generalize run N t z = a; generalize run N t z' = b
    rw [pair_def, pair_def, step_apply, step_apply]
    have := sym a.1 b.1
    simp only [Pi.sub_apply, sum_sub_distrib, sub_mul, mul_sub] at this ⊢
    linear_combination this
theorem run_onto (t : ℕ) : Function.Surjective (run N t) := by
  induction t with
  | zero => exact fun z => ⟨z, rfl⟩
  | succ t ih =>
    intro z
    obtain ⟨a, ha⟩ := ih (z.2, N z.2 - z.1)
    exact ⟨a, by show step N (run N t a) = z; rw [ha, step_apply]; simp⟩

/-- which digit of an outside cell is known: `some true`: now, `some false`: before, `none`: neither -/
def free (o : V) (k : V → Option Bool) : Submodule K (State V K) where
  carrier := {z | ∀ n, n ≠ o → (k n = some true → z.1 n = 0) ∧ (k n = some false → z.2 n = 0)}
  zero_mem' := fun n _ => by simp
  add_mem' := fun ha hb n hn => ⟨fun h => by simp [(ha n hn).1 h, (hb n hn).1 h], fun h => by simp [(ha n hn).2 h, (hb n hn).2 h]⟩
  smul_mem' := fun c a ha n hn => ⟨fun h => by simp [(ha n hn).1 h], fun h => by simp [(ha n hn).2 h]⟩

/-- at most one digit known per outside cell, the record cell `o` arbitrary: this is an admitted class -/
theorem free_class (o : V) (k : V → Option Bool) : Class {o} (free o k : Submodule K (State V K)) where
  cell := by
    rintro n rfl
    exact ⟨fun m hm => by simp [one1, hm], fun m hm => by simp [one2, hm]⟩
  null := by
    intro l hl n hn
    constructor <;> intro h
    · have := hl (one2 n) fun m hm => ⟨fun _ => rfl, fun f => by
        have : m ≠ n := by rintro rfl; rw [h] at f; simp at f
        simp [one2, this]⟩
      rw [pair2] at this; simpa using this
    · have := hl (one1 n) fun m hm => ⟨fun f => by
        have : m ≠ n := by rintro rfl; rw [h] at f; simp at f
        simp [one1, this], fun _ => rfl⟩
      rwa [pair1] at this

variable (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (k : V → Option Bool) (z0 : State V K) (t : ℕ)
include sym

/-- x: the digit "now" of the record; p: its digit "before". **Additive rule, any time t: no two regions without a common cell give x and p.** -/
theorem additive_never_both {R S : Set V} (dis : Disjoint R S) (g g' : _ → K)
    (seesx : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g (look (run N t) R z) = z.1 o)
    (seesp : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g' (look (run N t) S z) = z.2 o) : False := by
  have hW := free_class (K := K) o k
  refine never_both (run_keep N sym t) (run_onto N t) hW dis g (fun a => -a) neg_injective g' id Function.injective_id z0 (one2 o) (one1 o)
    (hW.cell o rfl).2 (hW.cell o rfl).1 (fun n hn => ?_) ?_ (fun z hz => by rw [seesx z hz, pair2, neg_neg]) (fun z hz => by rw [seesp z hz, pair1]; rfl)
  · have : n ≠ o := hn
    simp [one1, this]
  · rw [pair1]; simp [one2]

/-- **The pair (x, p) is never a fact:** no two regions without a common cell each give the pair. -/
theorem pair_no_fact {R S : Set V} (dis : Disjoint R S) (g g' : _ → K × K)
    (h : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g (look (run N t) R z) = (z.1 o, z.2 o))
    (h' : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g' (look (run N t) S z) = (z.1 o, z.2 o)) : False :=
  additive_never_both N sym o k z0 t dis (fun a => (g a).1) (fun a => (g' a).2) (fun z hz => by rw [h z hz]) (fun z hz => by rw [h' z hz])

/-- **Strong exclusion, x read:** if a region gives x, every function of a region without a common cell has the same distribution for all p. -/
theorem x_hides_p {R S : Set V} (dis : Disjoint R S) (g : _ → K)
    (seesx : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g (look (run N t) R z) = z.1 o)
    {Y : Type*} (g' : _ → Y) (y : Y) (x p p' : K) :
    {z : State V K | z - z0 ∈ (free o k : Submodule K (State V K)) ∧ (z.1 o = x ∧ z.2 o = p) ∧ g' (look (run N t) S z) = y}.ncard
      = {z : State V K | z - z0 ∈ (free o k : Submodule K (State V K)) ∧ (z.1 o = x ∧ z.2 o = p') ∧ g' (look (run N t) S z) = y}.ncard := by
  have hW := free_class (K := K) o k
  have := blind (run_keep N sym t) (run_onto N t) hW dis g (fun a => -a) neg_injective z0 (one2 o) (hW.cell o rfl).2
    (fun z hz => by rw [seesx z hz, pair2, neg_neg]) (p - p') g' y (fun _ => x, fun _ => p')
  simpa [one2] using this

/-- **Strong exclusion, p read.** -/
theorem p_hides_x {R S : Set V} (dis : Disjoint R S) (g : _ → K)
    (seesp : ∀ z, z - z0 ∈ (free o k : Submodule K (State V K)) → g (look (run N t) R z) = z.2 o)
    {Y : Type*} (g' : _ → Y) (y : Y) (p x x' : K) :
    {z : State V K | z - z0 ∈ (free o k : Submodule K (State V K)) ∧ (z.1 o = x ∧ z.2 o = p) ∧ g' (look (run N t) S z) = y}.ncard
      = {z : State V K | z - z0 ∈ (free o k : Submodule K (State V K)) ∧ (z.1 o = x' ∧ z.2 o = p) ∧ g' (look (run N t) S z) = y}.ncard := by
  have hW := free_class (K := K) o k
  have := blind (run_keep N sym t) (run_onto N t) hW dis g id Function.injective_id z0 (one1 o) (hW.cell o rfl).1
    (fun z hz => by rw [seesp z hz, pair1]; rfl) (x - x') g' y (fun _ => x', fun _ => p)
  simpa [one1] using this
end law

/-! ## The six-neighbour sum on a closed cubic lattice (L x L x L cells, digits modulo a prime) -/
abbrev Box (L : ℕ) := ZMod L × ZMod L × ZMod L
def six (L : ℕ) (K : Type*) [Field K] : (Box L → K) →ₗ[K] (Box L → K) where
  toFun u n := u (n + (1,0,0)) + u (n - (1,0,0)) + u (n + (0,1,0)) + u (n - (0,1,0)) + u (n + (0,0,1)) + u (n - (0,0,1))
  map_add' u v := by funext n; simp; ring
  map_smul' c u := by funext n; simp; ring
theorem six_sym (L : ℕ) [NeZero L] (u v : Box L → K) : ∑ n, six L K u n * v n = ∑ n, u n * six L K v n := by
  have a : ∀ (u v : Box L → K) e, ∑ n, u (n + e) * v n = ∑ n, u n * v (n - e) := fun u v e =>
    Fintype.sum_equiv (Equiv.addRight e) _ _ fun n => by simp
  have b : ∀ (u v : Box L → K) e, ∑ n, u (n - e) * v n = ∑ n, u n * v (n + e) := fun u v e =>
    Fintype.sum_equiv (Equiv.subRight e) _ _ fun n => by simp
  simp only [six, LinearMap.coe_mk, AddHom.coe_mk, add_mul, mul_add, sum_add_distrib, a, b]
  ring
/-- the additive rule itself, q prime: x and p of a cell are never given by two regions without a common cell -/
theorem lattice (L q : ℕ) [NeZero L] [Fact q.Prime] (o : Box L) (k : Box L → Option Bool) (z0 : State (Box L) (ZMod q)) (t : ℕ)
    {R S : Set (Box L)} (dis : Disjoint R S) (g g' : _ → ZMod q)
    (seesx : ∀ z, z - z0 ∈ (free o k : Submodule (ZMod q) _) → g (look (run (six L (ZMod q)) t) R z) = z.1 o)
    (seesp : ∀ z, z - z0 ∈ (free o k : Submodule (ZMod q) _) → g' (look (run (six L (ZMod q)) t) S z) = z.2 o) : False :=
  additive_never_both _ (six_sym L) o k z0 t dis g g' seesx seesp

/-! ## Control 1: each question alone CAN be a fact in this class (closed lattice 4 x 4 x 4, every prime q, after two steps)
For x the digits "now" of the even and "before" of the odd cells are known (0), for p the other way round: never two known digits in one cell.
The two readers are the same single cells for both questions. -/
def kx (n : Box 4) : Option Bool := some (decide (Even (n.1 + n.2.1 + n.2.2).val))
def kp (n : Box 4) : Option Bool := some (!decide (Even (n.1 + n.2.1 + n.2.2).val))
theorem x_is_fact (q : ℕ) [Fact q.Prime] (z : State (Box 4) (ZMod q)) (hz : z ∈ (free 0 kx : Submodule (ZMod q) _)) :
    (run (six 4 (ZMod q)) 2 z).2 (1,0,0) = z.1 0 ∧ (run (six 4 (ZMod q)) 2 z).2 (3,0,0) = z.1 0 := by
  have a : ∀ n : Box 4, n ≠ 0 → kx n = some true → z.1 n = 0 := fun n h => (hz n h).1
  have b : ∀ n : Box 4, n ≠ 0 → kx n = some false → z.2 n = 0 := fun n h => (hz n h).2
  constructor
  · show (z.1 (2,0,0) + z.1 (0,0,0) + z.1 (1,1,0) + z.1 (1,3,0) + z.1 (1,0,1) + z.1 (1,0,3)) - z.2 (1,0,0) = z.1 (0,0,0)
    rw [a (2,0,0) (by decide) (by decide), a (1,1,0) (by decide) (by decide), a (1,3,0) (by decide) (by decide), a (1,0,1) (by decide) (by decide),
      a (1,0,3) (by decide) (by decide), b (1,0,0) (by decide) (by decide)]; ring
  · show (z.1 (0,0,0) + z.1 (2,0,0) + z.1 (3,1,0) + z.1 (3,3,0) + z.1 (3,0,1) + z.1 (3,0,3)) - z.2 (3,0,0) = z.1 (0,0,0)
    rw [a (2,0,0) (by decide) (by decide), a (3,1,0) (by decide) (by decide), a (3,3,0) (by decide) (by decide), a (3,0,1) (by decide) (by decide),
      a (3,0,3) (by decide) (by decide), b (3,0,0) (by decide) (by decide)]; ring
theorem p_is_fact (q : ℕ) [Fact q.Prime] (z : State (Box 4) (ZMod q)) (hz : z ∈ (free 0 kp : Submodule (ZMod q) _)) :
    -(run (six 4 (ZMod q)) 2 z).1 (1,0,0) = z.2 0 ∧ -(run (six 4 (ZMod q)) 2 z).1 (3,0,0) = z.2 0 := by
  have a : ∀ n : Box 4, kp n = some true → z.1 n = 0 := fun n h => (hz n (by rintro rfl; revert h; decide)).1 h
  have b : ∀ n : Box 4, n ≠ 0 → kp n = some false → z.2 n = 0 := fun n h => (hz n h).2
  have ne : ∀ n : Box 4, kp n = some false → six 4 (ZMod q) z.1 n = 0 := fun n h => by
    have nb : ∀ n : Box 4, kp n = some false → kp (n + (1,0,0)) = some true ∧ kp (n - (1,0,0)) = some true ∧ kp (n + (0,1,0)) = some true ∧
      kp (n - (0,1,0)) = some true ∧ kp (n + (0,0,1)) = some true ∧ kp (n - (0,0,1)) = some true := by decide
    obtain ⟨h1, h2, h3, h4, h5, h6⟩ := nb n h
    show z.1 _ + z.1 _ + z.1 _ + z.1 _ + z.1 _ + z.1 _ = 0
    rw [a _ h1, a _ h2, a _ h3, a _ h4, a _ h5, a _ h6]; ring
  have u : ∀ n : Box 4, n ≠ 0 → kp n = some false → (run (six 4 (ZMod q)) 1 z).1 n = 0 := fun n h h' => by
    show six 4 (ZMod q) z.1 n - z.2 n = 0; rw [ne n h', b n h h', sub_zero]
  have u0 : (run (six 4 (ZMod q)) 1 z).1 (0,0,0) = - z.2 0 := by
    show six 4 (ZMod q) z.1 0 - z.2 0 = _; rw [ne 0 (by decide), zero_sub]
  constructor
  · show -(((run (six 4 (ZMod q)) 1 z).1 (2,0,0) + (run (six 4 (ZMod q)) 1 z).1 (0,0,0) + (run (six 4 (ZMod q)) 1 z).1 (1,1,0) + (run (six 4 (ZMod q)) 1 z).1 (1,3,0)
      + (run (six 4 (ZMod q)) 1 z).1 (1,0,1) + (run (six 4 (ZMod q)) 1 z).1 (1,0,3)) - z.1 (1,0,0)) = z.2 0
    rw [u (2,0,0) (by decide) (by decide), u0, u (1,1,0) (by decide) (by decide), u (1,3,0) (by decide) (by decide), u (1,0,1) (by decide) (by decide),
      u (1,0,3) (by decide) (by decide), a (1,0,0) (by decide)]; ring
  · show -(((run (six 4 (ZMod q)) 1 z).1 (0,0,0) + (run (six 4 (ZMod q)) 1 z).1 (2,0,0) + (run (six 4 (ZMod q)) 1 z).1 (3,1,0) + (run (six 4 (ZMod q)) 1 z).1 (3,3,0)
      + (run (six 4 (ZMod q)) 1 z).1 (3,0,1) + (run (six 4 (ZMod q)) 1 z).1 (3,0,3)) - z.1 (3,0,0)) = z.2 0
    rw [u (2,0,0) (by decide) (by decide), u0, u (3,1,0) (by decide) (by decide), u (3,3,0) (by decide) (by decide), u (3,0,1) (by decide) (by decide),
      u (3,0,3) (by decide) (by decide), a (3,0,0) (by decide)]; ring

/-! ## Control 2: the limit of the theorem. x alone and p alone can BOTH be facts at one moment, in overlapping regions
An abstract linear motion that keeps the pairing, four cells, q = 2; not shown for the lattice rule. x: cells 0,1 and cells 2,3; p: cells 0,2 and cells 1,3. -/
def four : State (Fin 4) (ZMod 2) →ₗ[ZMod 2] State (Fin 4) (ZMod 2) where
  toFun z := (![z.1 0 + z.1 1 + z.1 2 + z.1 3, z.1 1 + z.1 2 + z.1 3, z.1 0 + z.1 1 + z.1 2, z.1 2],
    ![z.2 0 + z.2 1 + z.2 3, z.2 0 + z.2 1, z.2 1 + z.2 3, z.2 1 + z.2 2])
  map_add' a b := by ext i <;> fin_cases i <;> simp <;> ring
  map_smul' c a := by ext i <;> fin_cases i <;> simp <;> ring
def k4 : Fin 4 → Option Bool := ![none, some true, some false, none]
theorem four_keeps (z z' : State (Fin 4) (ZMod 2)) : pair (four z) (four z') = pair z z' := by
  have two : (2 : ZMod 2) = 0 := by decide
  simp only [pair_def, Fin.sum_univ_four, four, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val]
  ring_nf
  simp only [show (3 : ZMod 2) = 1 by decide, show (4 : ZMod 2) = 0 by decide, two, mul_zero, mul_one, add_zero, sub_zero]
theorem four_reads (z : State (Fin 4) (ZMod 2)) (hz : z ∈ (free 0 k4 : Submodule (ZMod 2) _)) :
    ((four z).1 0 + (four z).1 1 = z.1 0 ∧ (four z).1 2 + (four z).1 3 = z.1 0) ∧
    ((four z).2 0 + (four z).2 2 = z.2 0 ∧ (four z).2 1 + (four z).2 3 = z.2 0) := by
  have two : (2 : ZMod 2) = 0 := by decide
  have a : z.1 1 = 0 := (hz 1 (by decide)).1 rfl
  have b : z.2 2 = 0 := (hz 2 (by decide)).2 rfl
  simp only [four, LinearMap.coe_mk, AddHom.coe_mk, Matrix.cons_val, a, b]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> ring_nf <;> simp only [two, mul_zero, add_zero]

/-! ## Control 3: the same for the additive rule itself (closed lattice 4 x 4 x 4, q = 3, two steps), inside the class "one digit known per cell"
In ONE run x is given by two regions without a common cell, and p is given by two regions without a common cell. The x-regions overlap the p-regions. -/
section overlap
variable (N : (V → K) →ₗ[K] (V → K)) (sym : ∀ u v : V → K, ∑ n, N u n * v n = ∑ n, u n * N v n) (o : V) (k : V → Option Bool) (t : ℕ)
include sym
/-- a start `a` whose later content lies in `R`, and which differs from `e` only by partners of known digits, is a way to read `pair e` in `R` -/
theorem reads_of (a e : State V K) (R : Set V) (off : ∀ n, n ∉ R → (run N t a).1 n = 0 ∧ (run N t a).2 n = 0) (at_o : a.1 o = e.1 o ∧ a.2 o = e.2 o)
    (out : ∀ n, n ≠ o → e.1 n = 0 ∧ e.2 n = 0 ∧ (a.1 n = 0 ∨ k n = some false) ∧ (a.2 n = 0 ∨ k n = some true)) :
    ∃ g : (R → K × K) → K, ∀ z ∈ (free o k : Submodule K (State V K)), g (look (run N t) R z) = pair e z := by
  classical
  refine ⟨fun y => ∑ n, if h : n ∈ R then (run N t a).1 n * (y ⟨n, h⟩).2 - (run N t a).2 n * (y ⟨n, h⟩).1 else 0, fun z hz => ?_⟩
  have e1 : pair (run N t a) (run N t z) = pair e z := by
    rw [run_keep N sym, pair_def, pair_def]
    refine sum_congr rfl fun n _ => ?_
    by_cases h : n = o
    · subst h; rw [at_o.1, at_o.2]
    · obtain ⟨h1, h2, h3, h4⟩ := out n h
      have h5 : a.1 n * z.2 n = 0 := h3.elim (fun f => by rw [f, zero_mul]) fun f => by rw [(hz n h).2 f, mul_zero]
      have h6 : a.2 n * z.1 n = 0 := h4.elim (fun f => by rw [f, zero_mul]) fun f => by rw [(hz n h).1 f, mul_zero]
      rw [h1, h2, h5, h6]; ring
  rw [← e1, pair_def]
  refine sum_congr rfl fun n _ => ?_
  by_cases h : n ∈ R
  · rw [dif_pos h]; rfl
  · rw [dif_neg h, (off n h).1, (off n h).2]; ring
end overlap
/-- a table of 64 digits -/
def tab (s : List ℕ) (n : Box 4) : ZMod 3 := ((s.getD (16 * n.1.val + 4 * n.2.1.val + n.2.2.val) 0 : ℕ) : ZMod 3)
def ax : State (Box 4) (ZMod 3) := (tab [0,1,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,2,1,0,0,0,0,1,0,2,0,1,0,0,1,0,0,0,0,1,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0],
  tab [2,0,1,0,0,0,0,2,2,0,1,0,0,0,0,2,0,0,0,0,0,0,2,0,0,0,0,2,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0])
def ax2 : State (Box 4) (ZMod 3) := (tab [0,1,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,0,0,0,1,0,0,2,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0],
  tab [2,0,1,0,0,0,0,0,1,0,0,0,0,2,0,1,0,0,0,0,0,0,1,0,0,0,0,1,2,0,1,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
def ap : State (Box 4) (ZMod 3) := (tab [1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,1,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,2,0,0,0,0,0,0,0,0,0,0,0,2,0,2,1,0,2,0,0,0,0,0,0,0,1,0],
  tab [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,1,0,2,0,0,0,0,0,0,0,0])
def ap2 : State (Box 4) (ZMod 3) := (tab [1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,1,0,1,0,0,2,0,0,0,0,0,0],
  tab [0,0,0,1,0,0,2,0,0,0,0,0,1,0,0,0,2,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,2,0,0,0,0,0,1,0,0,0,1,0,2,0,0,0,0,2,0,0,0,0,0,0,0,0])
/-- one known digit per cell: "now" where the table has 1, "before" elsewhere -/
def kk (n : Box 4) : Option Bool := some (decide (tab [1,0,1,1,0,0,1,1,1,0,1,0,1,1,1,1,1,0,0,0,0,1,1,0,0,0,0,1,1,0,1,0,0,0,0,1,0,0,1,1,1,0,1,1,1,0,0,1,1,0,1,0,0,1,0,1,1,0,1,1,1,0,0,1] n = 1))
/-- the cells in which something of `a` is left after two steps -/
def later (a : State (Box 4) (ZMod 3)) : Set (Box 4) := {n | (run (six 4 (ZMod 3)) 2 a).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 a).2 n ≠ 0}
theorem off_later (a : State (Box 4) (ZMod 3)) (n : Box 4) (h : n ∉ later a) : (run (six 4 (ZMod 3)) 2 a).1 n = 0 ∧ (run (six 4 (ZMod 3)) 2 a).2 n = 0 := by
  simpa [later, not_or] using h
def outside (a e : State (Box 4) (ZMod 3)) : Prop := (a.1 0 = e.1 0 ∧ a.2 0 = e.2 0) ∧
  ∀ n, n ≠ 0 → e.1 n = 0 ∧ e.2 n = 0 ∧ (a.1 n = 0 ∨ kk n = some false) ∧ (a.2 n = 0 ∨ kk n = some true)
theorem overlapping_facts : ∃ R R' S S' : Set (Box 4), Disjoint R R' ∧ Disjoint S S' ∧
    ∃ (g : (R → ZMod 3 × ZMod 3) → ZMod 3) (g' : (R' → ZMod 3 × ZMod 3) → ZMod 3) (f : (S → ZMod 3 × ZMod 3) → ZMod 3) (f' : (S' → ZMod 3 × ZMod 3) → ZMod 3),
      ∀ z ∈ (free 0 kk : Submodule (ZMod 3) (State (Box 4) (ZMod 3))),
        g (look (run (six 4 (ZMod 3)) 2) R z) = z.1 0 ∧ g' (look (run (six 4 (ZMod 3)) 2) R' z) = z.1 0 ∧
        f (look (run (six 4 (ZMod 3)) 2) S z) = z.2 0 ∧ f' (look (run (six 4 (ZMod 3)) 2) S' z) = z.2 0 := by
  have c1 : outside ax (-one2 0) := by unfold outside; decide +kernel
  have c2 : outside ax2 (-one2 0) := by unfold outside; decide +kernel
  have c3 : outside ap (one1 0) := by unfold outside; decide +kernel
  have c4 : outside ap2 (one1 0) := by unfold outside; decide +kernel
  have d1 : ∀ n, ¬ (((run (six 4 (ZMod 3)) 2 ax).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ax).2 n ≠ 0) ∧
    ((run (six 4 (ZMod 3)) 2 ax2).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ax2).2 n ≠ 0)) := by decide +kernel
  have d2 : ∀ n, ¬ (((run (six 4 (ZMod 3)) 2 ap).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ap).2 n ≠ 0) ∧
    ((run (six 4 (ZMod 3)) 2 ap2).1 n ≠ 0 ∨ (run (six 4 (ZMod 3)) 2 ap2).2 n ≠ 0)) := by decide +kernel
  have rd := fun a e (c : outside a e) => reads_of (six 4 (ZMod 3)) (six_sym 4) 0 kk 2 a e (later a) (off_later a) c.1 c.2
  obtain ⟨g, hg⟩ := rd _ _ c1; obtain ⟨g', hg'⟩ := rd _ _ c2; obtain ⟨f, hf⟩ := rd _ _ c3; obtain ⟨f', hf'⟩ := rd _ _ c4
  refine ⟨later ax, later ax2, later ap, later ap2, Set.disjoint_left.2 fun n a b => d1 n ⟨a, b⟩, Set.disjoint_left.2 fun n a b => d2 n ⟨a, b⟩,
    g, g', f, f', fun z hz => ⟨?_, ?_, ?_, ?_⟩⟩
  · rw [hg z hz, map_neg, LinearMap.neg_apply, pair2, neg_neg]
  · rw [hg' z hz, map_neg, LinearMap.neg_apply, pair2, neg_neg]
  · rw [hf z hz, pair1]
  · rw [hf' z hz, pair1]
end Exclude
#print axioms Exclude.blind
#print axioms Exclude.never_both
#print axioms Exclude.additive_never_both
#print axioms Exclude.pair_no_fact
#print axioms Exclude.x_hides_p
#print axioms Exclude.p_hides_x
#print axioms Exclude.lattice
#print axioms Exclude.x_is_fact
#print axioms Exclude.p_is_fact
#print axioms Exclude.four_keeps
#print axioms Exclude.four_reads
#print axioms Exclude.overlapping_facts
