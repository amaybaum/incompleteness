import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Pi
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.Ring

/-!
# First recovery of the total current on a ternary wave ring

This module starts at the closed-form observation rows for initial previous
slice zero. The archived dynamics and specialization are described separately.
The row is an indexed sum: coincident endpoints are counted twice.
-/

open Finset
noncomputable section
namespace WaveSpan

abbrev K := ZMod 3
abbrev Site (h : ℕ) := ZMod (2 * h)
abbrev Current (h : ℕ) := Site h → K
abbrev Row (h : ℕ) := Current h →ₗ[K] K

def E (h : ℕ) (i : Site h) : Row h := LinearMap.proj i

/-- Integer offset, reduced only at the site label. -/
def offset (h t j : ℕ) : Site h := ((t : ℤ) - 2 * (j : ℤ) : ℤ)

/-- Retained current reading at the origin at cut t. -/
def H (h t : ℕ) : Row h :=
  ∑ j ∈ range (t + 1), E h (offset h t j)

/-- The sum of the initially loaded currents. -/
def S (h : ℕ) [NeZero (2 * h)] : Row h := ∑ i : Site h, E h i

def rows (h T : ℕ) : Set (Row h) := {L | ∃ t ≤ T, H h t = L}

def spike (h : ℕ) : Current h := fun i => if i = h then 1 else 0

theorem antipode_neg (h : ℕ) : -(h : Site h) = h := by
  apply neg_eq_of_add_eq_zero_left
  rw [← Nat.cast_add, ← two_mul, ZMod.natCast_self]

theorem offset_avoids (h t j : ℕ) (ht : t < h) (hj : j ≤ t) :
    offset h t j ≠ (h : Site h) := by
  have hp : 0 < t + h - 2*j := by omega
  have hb : t + h - 2*j < 2*h := by omega
  intro he
  have hz : ((t + h - 2*j : ℕ) : Site h) = 0 := by
    calc
      _ = offset h t j + (h : Site h) := by
        unfold offset
        rw [Nat.cast_sub (by omega : 2*j ≤ t+h)]
        push_cast
        ring
      _ = 0 := by rw [he, ← Nat.cast_add, ← two_mul, ZMod.natCast_self]
  have hv := ZMod.val_natCast_of_lt hb
  rw [hz, ZMod.val_zero] at hv
  exact hp.ne hv

theorem spike_early (h t : ℕ) (ht : t < h) : H h t (spike h) = 0 := by
  rw [H, LinearMap.sum_apply]
  refine Finset.sum_eq_zero fun j hj => ?_
  exact if_neg (offset_avoids h t j ht (Nat.lt_succ_iff.mp (mem_range.mp hj)))

theorem spike_sum (h : ℕ) [NeZero (2*h)] : S h (spike h) = 1 := by
  simp [S, E, LinearMap.sum_apply, spike]

/-- The antipode annihilates all earlier row combinations, but separates the sum. -/
theorem separating_current (h T : ℕ) [NeZero (2*h)] (ht : T < h) :
    (∀ L ∈ Submodule.span K (rows h T), L (spike h) = 0) ∧ S h (spike h) = 1 := by
  let ev : Row h →ₗ[K] K := LinearMap.applyₗ (spike h)
  have hle : Submodule.span K (rows h T) ≤ LinearMap.ker ev := by
    apply Submodule.span_le.mpr
    rintro L ⟨t, hT, rfl⟩
    exact LinearMap.mem_ker.mpr (spike_early h t (lt_of_le_of_lt hT ht))
  exact ⟨fun _ hL => LinearMap.mem_ker.mp (hle hL), spike_sum h⟩

theorem earlier_nonmembership (h T : ℕ) [NeZero (2*h)] (ht : T < h) :
    S h ∉ Submodule.span K (rows h T) := by
  intro hm
  obtain ⟨hz, ho⟩ := separating_current h T ht
  exact zero_ne_one ((hz (S h) hm).symm.trans ho)

/-- Pair consecutive summands without any parity condition on the number of pairs. -/
private theorem interleave {M : Type} [AddCommMonoid M] (f : ℕ → M) (n : ℕ) :
    (∑ i ∈ range (2*n), f i) =
    (∑ j ∈ range n, f (2*j)) + (∑ j ∈ range n, f (2*j+1)) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.mul_succ, sum_range_succ f (2*n+1), sum_range_succ f (2*n), ih,
      sum_range_succ (fun j => f (2*j)), sum_range_succ (fun j => f (2*j+1))]
    ac_rfl

/-- Descending through a complete period starting at any residue. -/
theorem whole_period (h : ℕ) [NeZero (2*h)] (a : Site h) :
    (∑ j ∈ range (2*h), E h (a - j)) = S h := by
  refine sum_bij (fun j _ => a - (j : Site h)) (fun _ _ => mem_univ _) ?_ ?_
    (fun _ _ => rfl)
  · intro i hi j hj he
    have hc : (i : Site h) = j := by
      simpa only [sub_sub_cancel] using congrArg (fun x => a-x) he
    have hv := congrArg ZMod.val hc
    rwa [ZMod.val_natCast_of_lt (mem_range.mp hi), ZMod.val_natCast_of_lt (mem_range.mp hj)] at hv
  · intro i _
    refine ⟨(a-i).val, mem_range.mpr (ZMod.val_lt _), ?_⟩
    rw [ZMod.natCast_zmod_val, sub_sub_cancel]

/-- Cut h counts the same antipodal current at each of the two endpoints. -/
theorem doubled_endpoint (h : ℕ) (hh : 3 ≤ h) :
    H h h = H h (h-2) + E h h + E h h := by
  have hl : offset h h 0 = h := by simp [offset]
  have hr : offset h h h = h := by
    unfold offset
    rw [show (h : ℤ) - 2 * h = -(h : ℤ) by ring, Int.cast_neg, Int.cast_natCast]
    exact antipode_neg h
  have hm (j : ℕ) : offset h h (j+1) = offset h (h-2) j := by
    unfold offset
    rw [Int.ofNat_sub (by omega : 2 ≤ h)]
    congr 1
    push_cast
    ring
  have hrange : range h = range ((h-2+1)+1) := by congr 1; omega
  unfold H
  rw [sum_range_succ, hr, hrange, sum_range_succ', hl]
  simp_rw [hm]

/-- Interleaving the two preceding rows leaves exactly one missing residue. -/
theorem preceding_rows (h : ℕ) [NeZero (2*h)] (hh : 3 ≤ h) :
    S h = H h (h-1) + (H h (h-2) + E h h) := by
  let a : Site h := (h : Site h) - 1
  have he (j : ℕ) : a - ((2*j : ℕ) : Site h) = offset h (h-1) j := by
    unfold a offset
    rw [Int.ofNat_sub (by omega : 1 ≤ h)]
    push_cast
    ring
  have ho (j : ℕ) : a - ((2*j+1 : ℕ) : Site h) = offset h (h-2) j := by
    unfold a offset
    rw [Int.ofNat_sub (by omega : 2 ≤ h)]
    push_cast
    ring
  have hend : offset h (h-2) (h-1) = h := by
    unfold offset
    rw [Int.ofNat_sub (by omega : 2 ≤ h), Int.ofNat_sub (by omega : 1 ≤ h)]
    push_cast
    exact (show (h : Site h) - 2 - 2*(h-1) = -h by ring).trans (antipode_neg h)
  rw [← whole_period h a, interleave]
  simp_rw [he, ho]
  have hodd : (∑ j ∈ range h, E h (offset h (h-2) j)) = H h (h-2) + E h h := by
    rw [show range h = range ((h-1)+1) by congr 1; omega, sum_range_succ, hend, H,
      show h-2+1 = h-1 by omega]
  rw [hodd]
  unfold H
  rw [show h-1+1 = h by omega]

/-- Exact recovery from three local reads at the first possible cut. -/
theorem wave_sum_identity (h : ℕ) [NeZero (2*h)] (hh : 3 ≤ h) :
    S h = H h (h-1) + (2 : K)⁻¹ • (H h h + H h (h-2)) := by
  have hd : H h h + H h (h-2) = (2 : K) • (H h (h-2) + E h h) := by
    rw [doubled_endpoint h hh, two_smul]
    ac_rfl
  have hn : (2 : K) ≠ 0 := by decide
  rw [preceding_rows h hh, hd, inv_smul_smul₀ hn]

/-- Earlier rows miss one residue. At and after cut h the three witnesses
remain in the retained prefix. The upper time bound is unnecessary. -/
theorem wave_sum_mem_span_iff (h T : ℕ) [NeZero (2*h)] (hh : 3 ≤ h) :
    S h ∈ Submodule.span K (rows h T) ↔ h ≤ T := by
  constructor
  · intro hmem
    exact le_of_not_gt fun ht => earlier_nonmembership h T ht hmem
  · intro ht
    have hin (t : ℕ) (hle : t ≤ T) : H h t ∈ Submodule.span K (rows h T) :=
      Submodule.subset_span ⟨t, hle, rfl⟩
    rw [wave_sum_identity h hh]
    exact Submodule.add_mem _ (hin (h-1) (by omega))
      (Submodule.smul_mem _ _ (Submodule.add_mem _ (hin h ht) (hin (h-2) (by omega))))

end WaveSpan

#print axioms WaveSpan.separating_current
#print axioms WaveSpan.earlier_nonmembership
#print axioms WaveSpan.doubled_endpoint
#print axioms WaveSpan.preceding_rows
#print axioms WaveSpan.wave_sum_identity
#print axioms WaveSpan.wave_sum_mem_span_iff
