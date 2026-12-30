import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.Card
/-!
# Return, loss and horizons for a finite region of an unbounded deterministic world

`X` : states of the world, of any cardinality.  `φ` : one update.  `see : X → C` : content of a region, `C` finite.

* `common_return_iff` : all contents come back after one common number of updates, for every state of the world,
  if and only if the content is a function of a finite summary that updates itself.
* `patch_recurs`      : if the next content is a function of the present content (nothing enters: a strict event horizon),
  the content is periodic from some time on, with one start and one period for all states of the world.
* `patch_loses`       : in that case two states with equal content at one time have equal content at all later times.
* `patch_count`       : and the number of contents that still occur never grows.
* `inside`, `outside` : comoving steps at most `k / a s` (speed `k`, scale factor `a`).  Whatever speed `v ≤ k` the observer has,
  the places that can still reach it from time `t` on are the ball of radius `k * χ t` about its limit position
  (up to the bounding sphere), `χ t = Σ 1 / a (t+s)`.  So a larger finite speed gives a horizon `k` times as large.
* `no_horizon`        : if `Σ 1 / a` diverges (a static lattice: `a = 1`), everything reaches an observer at rest.
* `all_speeds`        : without a bound on the speed everything reaches the observer in one step, for every `a`.
-/
open Filter Topology Finset
namespace Horizon

section content
variable {X : Type*} {C : Type} (φ : X → X) (see : X → C)

theorem common_return_iff [Finite C] (onto : Function.Surjective φ) :
    (∃ n, 0 < n ∧ ∀ x, see (φ^[n] x) = see x) ↔
    ∃ (K : Type) (_ : Finite K) (e : X → K) (σ : K → K) (out : K → C), (∀ x, e (φ x) = σ (e x)) ∧ ∀ x, out (e x) = see x := by
  constructor
  · rintro ⟨n, hn, h⟩
    refine ⟨Fin n → C, inferInstance, fun x i => see (φ^[i] x),
      fun f i => if hi : i.val + 1 < n then f ⟨i.val+1, hi⟩ else f ⟨0, hn⟩, fun f => f ⟨0, hn⟩, fun x => ?_, fun x => rfl⟩
    funext i
    by_cases hi : i.val + 1 < n
    · simp only [hi, dif_pos]; rw [Function.iterate_succ_apply]
    · have : i.val + 1 = n := by omega
      simp only [hi, dif_neg, not_false_eq_true]
      rw [← Function.iterate_succ_apply, Nat.succ_eq_add_one, this, h]; rfl
  · rintro ⟨K, _, e, σ, out, he, ho⟩
    let g : Set.range e → Set.range e := fun y => ⟨σ y.1, by obtain ⟨_, x, rfl⟩ := y; exact ⟨φ x, he x⟩⟩
    have sur : Function.Surjective g := by
      rintro ⟨_, x, rfl⟩
      obtain ⟨y, rfl⟩ := onto x
      exact ⟨⟨e y, y, rfl⟩, Subtype.ext (he y).symm⟩
    let p := Equiv.ofBijective g ⟨Finite.injective_iff_surjective.2 sur, sur⟩
    have it : ∀ n x, e (φ^[n] x) = ((p ^ n) ⟨e x, x, rfl⟩ : Set.range e).1 := by
      intro n; induction n with
      | zero => intro x; rfl
      | succ n ih => intro x; rw [Function.iterate_succ_apply', he, ih, pow_succ', Equiv.Perm.mul_apply]; rfl
    refine ⟨orderOf p, orderOf_pos p, fun x => ?_⟩
    rw [← ho, it, pow_orderOf_eq_one, Equiv.Perm.one_apply, ho]

variable {G : C → C} (closed : ∀ x, see (φ x) = G (see x))
include closed
theorem patch_iter (t : ℕ) (x : X) : see (φ^[t] x) = G^[t] (see x) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [Function.iterate_succ_apply', closed, ih, Function.iterate_succ_apply']

theorem patch_recurs [Finite C] : ∃ T p, 0 < p ∧ ∀ t, T ≤ t → ∀ x, see (φ^[t+p] x) = see (φ^[t] x) := by
  obtain ⟨i, j, ne, e⟩ := Finite.exists_ne_map_eq_of_infinite fun n : ℕ => G^[n]
  wlog h : i < j generalizing i j
  · exact this j i ne.symm e.symm (by omega)
  refine ⟨i, j - i, by omega, fun t ht x => ?_⟩
  rw [patch_iter φ see closed, patch_iter φ see closed]
  obtain ⟨s, rfl⟩ := Nat.exists_eq_add_of_le ht
  have : i + s + (j - i) = s + j := by omega
  rw [this, Nat.add_comm i s, Function.iterate_add_apply, Function.iterate_add_apply]
  exact congrArg _ (congrFun e _).symm

theorem patch_loses {x y : X} {t : ℕ} (h : see (φ^[t] x) = see (φ^[t] y)) (s : ℕ) :
    see (φ^[t+s] x) = see (φ^[t+s] y) := by
  rw [Nat.add_comm, Function.iterate_add_apply, Function.iterate_add_apply, patch_iter φ see closed, h, ← patch_iter φ see closed]

theorem patch_count [Finite C] (t : ℕ) :
    (Set.range fun x => see (φ^[t+1] x)).ncard ≤ (Set.range fun x => see (φ^[t] x)).ncard := by
  have : (Set.range fun x => see (φ^[t+1] x)) = G '' Set.range fun x => see (φ^[t] x) := by
    rw [← Set.range_comp]; congr 1; funext x
    simp only [Function.comp, Function.iterate_succ_apply', closed]
  rw [this]; exact Set.ncard_image_le (Set.toFinite _)
end content

section cones
variable {E : Type*} [PseudoMetricSpace E]
/-- a change at `x` at time `t` can arrive at the observer `p` at some later time, with steps at most `k / a s` -/
def Reaches (k : ℝ) (a : ℕ → ℝ) (p : ℕ → E) (t : ℕ) (x : E) : Prop :=
  ∃ n, dist x (p (t+n)) ≤ ∑ s ∈ range n, k * (1 / a (t+s))
noncomputable def χ (a : ℕ → ℝ) (t : ℕ) : ℝ := ∑' s, 1 / a (t+s)

variable {k v : ℝ} {a : ℕ → ℝ} {p : ℕ → E} {L : E}

theorem tail (sm : Summable fun s => 1 / a s) (t : ℕ) : Summable fun s => 1 / a (t+s) := by
  simpa only [Nat.add_comm t] using (summable_nat_add_iff t).2 sm

theorem inside (sm : Summable fun s => 1 / a s) (lim : Tendsto p atTop (𝓝 L)) {t : ℕ} {x : E}
    (h : dist x L < k * χ a t) : Reaches k a p t x := by
  have l1 : Tendsto (fun n => dist x (p (t+n))) atTop (𝓝 (dist x L)) :=
    tendsto_const_nhds.dist (lim.comp (tendsto_atTop_mono (fun n => Nat.le_add_left n t) tendsto_id))
  have l2 : Tendsto (fun n => ∑ s ∈ range n, k * (1 / a (t+s))) atTop (𝓝 (k * χ a t)) :=
    ((tail sm t).hasSum.mul_left k).tendsto_sum_nat
  obtain ⟨n, hn⟩ := (l1.eventually_lt l2 h).exists
  exact ⟨n, hn.le⟩

theorem outside (pos : ∀ s, 0 < a s) (sm : Summable fun s => 1 / a s) (vk : v ≤ k)
    (slow : ∀ s, dist (p s) (p (s+1)) ≤ v * (1 / a s)) (lim : Tendsto p atTop (𝓝 L)) {t : ℕ} {x : E}
    (h : Reaches k a p t x) : dist x L ≤ k * χ a t := by
  obtain ⟨n, hn⟩ := h
  have st : ∀ s, dist (p s) (p s.succ) ≤ k * (1 / a s) := fun s =>
    (slow s).trans (mul_le_mul_of_nonneg_right vk (one_div_pos.2 (pos s)).le)
  have d := dist_le_tsum_of_dist_le_of_tendsto _ st (sm.mul_left k) lim (t+n)
  have e := ((tail sm t).mul_left k).sum_add_tsum_nat_add n
  have e2 : (∑' s, k * (1 / a (t+n+s))) = ∑' s, k * (1 / a (t+(s+n))) :=
    tsum_congr fun s => by rw [show t+n+s = t+(s+n) by omega]
  calc dist x L ≤ dist x (p (t+n)) + dist (p (t+n)) L := dist_triangle _ _ _
    _ ≤ ∑ s ∈ range n, k * (1 / a (t+s)) + ∑' s, k * (1 / a (t+(s+n))) := add_le_add hn (d.trans_eq e2)
    _ = k * χ a t := by rw [e, tsum_mul_left]; rfl

theorem no_horizon (pos : ∀ s, 0 < a s) (dv : ¬ Summable fun s => 1 / a s) (hk : 0 < k) (o : E) (t : ℕ) (x : E) :
    Reaches k a (fun _ => o) t x := by
  have dv' : ¬ Summable fun s => k * (1 / a (t+s)) := fun h => dv <| (summable_nat_add_iff t).1 <| by
    simpa only [Nat.add_comm t] using (summable_mul_left_iff hk.ne').1 h
  have l := (not_summable_iff_tendsto_nat_atTop_of_nonneg
    fun s => mul_nonneg hk.le (one_div_pos.2 (pos (t+s))).le).1 dv'
  exact (l.eventually_ge_atTop (dist x o)).exists

theorem all_speeds (pos : ∀ s, 0 < a s) (t : ℕ) (x : E) : ∃ k, Reaches k a p t x :=
  ⟨dist x (p (t+1)) * a t, 1, by have := (pos t).ne'; simp [this]⟩
end cones
end Horizon
#print axioms Horizon.common_return_iff
#print axioms Horizon.patch_recurs
#print axioms Horizon.patch_loses
#print axioms Horizon.patch_count
#print axioms Horizon.inside
#print axioms Horizon.outside
#print axioms Horizon.no_horizon
#print axioms Horizon.all_speeds
