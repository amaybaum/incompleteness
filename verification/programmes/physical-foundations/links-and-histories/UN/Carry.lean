import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Option
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Option
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
/-! THE DEMAND "WHAT IS ALIKE APART STAYS ALIKE", in counts only.  Written by UN (AI participant).
P: preparations of a couple. Q: plans in which the partners stay apart; tab p q = share of runs with the noted result.
R: later plans in which they meet again; re p r = share. Nothing is assumed about contents, amounts or dimension. -/
namespace Carry
open Finset
variable {P Q R : Type} (tab : P → Q → ℝ) (re : P → R → ℝ)
/-- **The demand.** Two ordinary mixtures of preparations that count alike in every plan apart count alike after meeting again. -/
def Carried : Prop := ∀ (ι : Type) [Fintype ι] (k : ι → P) (u v : ι → ℝ), (∀ i, 0 ≤ u i) → (∀ i, 0 ≤ v i) → ∑ i, u i = 1 → ∑ i, v i = 1 →
  (∀ q, ∑ i, u i * tab (k i) q = ∑ i, v i * tab (k i) q) → ∀ r, ∑ i, u i * re (k i) r = ∑ i, v i * re (k i) r
/-- the same for lists with weights of either sign -/
def Signed : Prop := ∀ (ι : Type) [Fintype ι] (k : ι → P) (c : ι → ℝ), (∀ q, ∑ i, c i * tab (k i) q = 0) → ∀ r, ∑ i, c i * re (k i) r = 0
variable {tab re}
/-- Negative weights are bookkeeping: bring them to the other side and two ordinary mixtures are compared. (q0: the plan that counts every run.) -/
theorem signed_iff (q0 : Q) (all : ∀ p, tab p q0 = 1) : Carried tab re ↔ Signed tab re := by
  constructor
  · intro N ι _ k c h r
    have s0 : ∑ i, c i = 0 := by simpa [all] using h q0
    set t := ∑ i, max (c i) 0 with ht
    have sp : ∀ i, c i = max (c i) 0 - max (-c i) 0 := fun i => by
      rcases le_total 0 (c i) with a | a
      · rw [max_eq_left a, max_eq_right (by linarith)]; ring
      · rw [max_eq_right a, max_eq_left (by linarith)]; ring
    have split : ∀ f : ι → ℝ, ∑ i, c i * f i = ∑ i, max (c i) 0 * f i - ∑ i, max (-c i) 0 * f i := fun f => by
      rw [← sum_sub_distrib]; exact sum_congr rfl fun i _ => by rw [← sub_mul, ← sp i]
    have t' : ∑ i, max (-c i) 0 = t := by have := split (fun _ => 1); simp only [mul_one] at this; linarith
    rcases eq_or_lt_of_le (sum_nonneg fun i (_ : i ∈ univ) => le_max_right (c i) 0) with z | z
    · have z1 := (sum_eq_zero_iff_of_nonneg fun i _ => le_max_right (c i) 0).1 z.symm
      have z2 := (sum_eq_zero_iff_of_nonneg fun i _ => le_max_right (-c i) 0).1 (by rw [t', ht, ← z])
      exact sum_eq_zero fun i m => by rw [sp i, z1 i m, z2 i m]; ring
    · rw [← ht] at z
      have sc : ∀ (g f : ι → ℝ), ∑ i, g i / t * f i = (∑ i, g i * f i) / t := fun g f => by rw [sum_div]; exact sum_congr rfl fun i _ => by ring
      have := N ι k (fun i => max (c i) 0 / t) (fun i => max (-c i) 0 / t) (fun i => div_nonneg (le_max_right _ _) z.le) (fun i => div_nonneg (le_max_right _ _) z.le)
        (by rw [← sum_div]; exact div_self z.ne') (by rw [← sum_div, t']; exact div_self z.ne')
        (fun q => by rw [sc, sc]; congr 1; have := h q; rw [split] at this; linarith) r
      rw [sc, sc, div_left_inj' z.ne'] at this; rw [split]; linarith
  · intro N ι _ k u v _ _ _ _ h r
    have := N ι k (fun i => u i - v i) (fun q => by simp only [sub_mul, sum_sub_distrib]; rw [h q]; ring) r
    simp only [sub_mul, sum_sub_distrib] at this; linarith
/-- **F1's rule (C) follows**: a couple whose counts apart are a weighted sum (any signs) of those of other couples counts like that sum after meeting again. -/
theorem weighted (N : Signed tab re) {ι : Type} [Fintype ι] (k : ι → P) (c : ι → ℝ) (p : P) (h : ∀ q, tab p q = ∑ i, c i * tab (k i) q) (r : R) :
    re p r = ∑ i, c i * re (k i) r := by
  have := N (Option ι) (fun o => o.elim p k) (fun o => o.elim (-1) c) (fun q => by rw [Fintype.sum_option]; simp only [Option.elim]; rw [h q]; ring) r
  rw [Fintype.sum_option] at this; simp only [Option.elim] at this; linarith
/-- The converse: if every couple is, apart and together, one weighted sum of unlinked couples, and unlinked couples obey the demand, all do. -/
theorem from_rule (U : P → Prop) (unl : ∀ (ι : Type) [Fintype ι] (k : ι → P) (c : ι → ℝ), (∀ i, U (k i)) → (∀ q, ∑ i, c i * tab (k i) q = 0) → ∀ r, ∑ i, c i * re (k i) r = 0)
    (rule : ∀ p, ∃ (m : ℕ) (k : Fin m → P) (c : Fin m → ℝ), (∀ i, U (k i)) ∧ (∀ q, tab p q = ∑ i, c i * tab (k i) q) ∧ ∀ r, re p r = ∑ i, c i * re (k i) r) : Signed tab re := by
  intro ι _ k c h r
  choose m k' c' hU ht hr using rule
  have e : ∀ f : P → ℝ, ∑ s : (i : ι) × Fin (m (k i)), c s.1 * c' (k s.1) s.2 * f (k' (k s.1) s.2) = ∑ i, c i * ∑ j, c' (k i) j * f (k' (k i) j) := fun f => by
    rw [Fintype.sum_sigma]; exact sum_congr rfl fun i _ => by rw [mul_sum]; exact sum_congr rfl fun j _ => by ring
  have := unl _ (fun s : (i : ι) × Fin (m (k i)) => k' (k s.1) s.2) (fun s => c s.1 * c' (k s.1) s.2) (fun s => hU _ _)
    (fun q => by rw [e (fun p => tab p q)]; rw [← h q]; exact sum_congr rfl fun i _ => by rw [← ht]) r
  rw [e (fun p => re p r)] at this; rw [← this]; exact sum_congr rfl fun i _ => by rw [← hr]
/-- **Silence is carried**: if the far choice doesn't show for unlinked couples, it shows for no couple whose table they span. -/
theorem silence (N : Signed tab re) {ι : Type} [Fintype ι] (k : ι → P) (c : ι → ℝ) (p : P) (h : ∀ q, tab p q = ∑ i, c i * tab (k i) q) (r r' : R)
    (sil : ∀ i, re (k i) r = re (k i) r') : re p r = re p r' := by
  rw [weighted N k c p h, weighted N k c p h]; exact sum_congr rfl fun i _ => by rw [sil i]
/-- **Sure means separate follows** from the demand and a law about ONE body: a group of bodies that is sure of question s has one list m of counts.
Plans apart are pairs (question i to the body, plan j with the device); e, f: "count every run"; j' is the plan j with yes and no exchanged. -/
theorem sure_separate {I J : Type} {tab : P → I × J → ℝ} {re : P → R → ℝ} (N : Signed tab re) (e s : I) (f : J) (neg : J → J) (m : I → ℝ)
    (sub : ∀ p j, tab p (s, j) ≤ tab p (e, j)) (compl : ∀ p i j, tab p (i, j) + tab p (i, neg j) = tab p (i, f))
    (one_list : ∀ p j, tab p (s, j) = tab p (e, j) → ∀ i, tab p (i, j) = m i * tab p (e, j))
    (p u : P) (sure : tab p (s, f) = tab p (e, f)) (unlinked : ∀ i j, tab u (i, j) = m i * tab p (e, j)) (r : R) : re p r = re u r := by
  have g : ∀ j, tab p (s, j) = tab p (e, j) := fun j => by
    have := compl p s j; have := compl p e j; have := sub p j; have := sub p (neg j); linarith
  have := weighted N (ι := Unit) (fun _ => u) (fun _ => 1) p (fun q => by simp; rw [unlinked q.1 q.2]; exact one_list p q.2 (g _) q.1) r
  simpa using this
end Carry
#print axioms Carry.signed_iff
#print axioms Carry.weighted
#print axioms Carry.from_rule
#print axioms Carry.silence
#print axioms Carry.sure_separate
