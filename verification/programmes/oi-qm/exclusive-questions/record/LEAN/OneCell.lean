import Mathlib.Algebra.Group.Pi.Basic
import Mathlib.Data.Finset.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel
set_option linter.unusedVariables false

/-! # Additive rule, infinite cubic lattice, any commutative group: one site known at two moments is enough
The record is the cell at the origin, x = "now", p = "before". "Slice": all digits "now" outside the record are known (`k`), all "before" are arbitrary. -/
namespace OneCell
variable {K : Type*} [AddCommGroup K]
abbrev Site := ℤ × ℤ × ℤ
abbrev State (K : Type*) := (Site → K) × (Site → K)
def six (h : Site → K) (n : Site) : K :=
  h (n.1 + 1, n.2.1, n.2.2) + h (n.1 - 1, n.2.1, n.2.2) + h (n.1, n.2.1 + 1, n.2.2) + h (n.1, n.2.1 - 1, n.2.2)
    + h (n.1, n.2.1, n.2.2 + 1) + h (n.1, n.2.1, n.2.2 - 1)
def step (z : State K) : State K := (fun n => six z.1 n - z.2 n, z.1)
/-- what region `R` holds after two steps: both digits of its cells -/
def look (R : Finset Site) (z : State K) : R → K × K := fun n => ((step (step z)).1 n, (step (step z)).2 n)
/-- `R` settles the quantity `f` for all starts in `Start`, with any function as readout -/
def Gives {O : Type*} (Start : State K → Prop) (R : Finset Site) (f : State K → O) : Prop :=
  ∃ g : (R → K × K) → O, ∀ z, Start z → g (look R z) = f z

def Slice (k : Site → K) (z : State K) : Prop := ∀ n, n ≠ (0,0,0) → z.1 n = k n
/-- `n` with its neighbours, without `m` -/
def ball (n m : Site) : Finset Site :=
  ({n, (n.1 + 1, n.2.1, n.2.2), (n.1 - 1, n.2.1, n.2.2), (n.1, n.2.1 + 1, n.2.2), (n.1, n.2.1 - 1, n.2.2), (n.1, n.2.1, n.2.2 + 1), (n.1, n.2.1, n.2.2 - 1)} : Finset Site).erase m
def A : Finset Site := insert (1,0,0) (ball (0,1,0) (0,0,0))
def B : Finset Site := ball (2,0,0) (1,0,0) ∪ ball (0,-1,0) (0,0,0)

/-- if `m` is a neighbour of `n`, then `ball n m` gives the value `m` had after ONE step, minus the first value at `n` -/
theorem ball_gives {n m : Site} {R : Finset Site} (sub : ball n m ⊆ R) (self : n ∈ R)
    (nb : m ∈ ({(n.1 + 1, n.2.1, n.2.2), (n.1 - 1, n.2.1, n.2.2), (n.1, n.2.1 + 1, n.2.2), (n.1, n.2.1 - 1, n.2.2), (n.1, n.2.1, n.2.2 + 1), (n.1, n.2.1, n.2.2 - 1)} : Finset Site))
    (Start : State K → Prop) : Gives Start R fun z => (step z).1 m - z.1 n := by
  classical
  refine ⟨fun y => (y ⟨n, self⟩).1 - six (fun j => if h : j ∈ R ∧ j ≠ m then (y ⟨j, h.1⟩).2 else 0) n, fun z _ => ?_⟩
  have inR : ∀ j ∈ ({(n.1 + 1, n.2.1, n.2.2), (n.1 - 1, n.2.1, n.2.2), (n.1, n.2.1 + 1, n.2.2), (n.1, n.2.1 - 1, n.2.2), (n.1, n.2.1, n.2.2 + 1), (n.1, n.2.1, n.2.2 - 1)} : Finset Site),
      (if h : j ∈ R ∧ j ≠ m then (look R z ⟨j, h.1⟩).2 else 0) = if j = m then 0 else (step z).1 j := fun j hj => by
    by_cases e : j = m
    · simp [e]
    · have : j ∈ R := sub (Finset.mem_erase.2 ⟨e, Finset.mem_insert_of_mem hj⟩)
      rw [dif_pos ⟨this, e⟩, if_neg e]; rfl
  show six (step z).1 n - z.1 n - six _ n = (step z).1 m - z.1 n
  generalize (step z).1 = u at *
  unfold six
  simp only []
  rw [inR _ (by simp), inR _ (by simp), inR _ (by simp), inR _ (by simp), inR _ (by simp), inR _ (by simp)]
  simp only [Finset.mem_insert, Finset.mem_singleton] at nb
  rcases nb with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [Prod.ext_iff, show ∀ a : ℤ, a + 1 ≠ a - 1 by intro a; omega, show ∀ a : ℤ, a - 1 ≠ a + 1 by intro a; omega] <;> abel

/-- after one step the record's site holds `known - p` -/
theorem zero_after (k : Site → K) (z : State K) (h : Slice k z) : (step z).1 (0,0,0) = six k (0,0,0) - z.2 (0,0,0) := by
  show six z.1 (0,0,0) - _ = _
  unfold six; simp only []
  rw [h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide), h _ (by decide)]
/-- and its neighbour e1 holds `x + known`, if "before" of e1 is known -/
theorem one_after (k : Site → K) (z : State K) (h : Slice k z) :
    (step z).1 (1,0,0) = z.1 (0,0,0) + (six (fun n => if n = (0,0,0) then 0 else k n) (1,0,0) - z.2 (1,0,0)) := by
  show six z.1 (1,0,0) - _ = _
  unfold six; simp only []
  rw [h _ (by decide), h ((1 : ℤ), (0 : ℤ) + 1, (0 : ℤ)) (by decide), h ((1 : ℤ), (0 : ℤ) - 1, (0 : ℤ)) (by decide), h ((1 : ℤ), (0 : ℤ), (0 : ℤ) + 1) (by decide),
    h ((1 : ℤ), (0 : ℤ), (0 : ℤ) - 1) (by decide)]
  simp; abel

/-- **(1) p is a fact in the slice:** two regions without a common cell, six cells each -/
theorem slice_p (k : Site → K) : Gives (Slice k) (ball (0,1,0) (0,0,0)) (fun z => z.2 (0,0,0)) ∧ Gives (Slice k) (ball (0,-1,0) (0,0,0)) (fun z => z.2 (0,0,0)) ∧
    Disjoint (ball (0,1,0) (0,0,0)) (ball (0,-1,0) (0,0,0)) := by
  refine ⟨?_, ?_, by decide⟩
  · obtain ⟨g, hg⟩ := ball_gives (K := K) (n := (0,1,0)) (m := (0,0,0)) (Finset.Subset.refl _) (by decide) (by decide) (Slice k)
    refine ⟨fun y => six k (0,0,0) - k (0,1,0) - g y, fun z hz => ?_⟩
    simp only [hg z hz, zero_after k z hz, hz (0,1,0) (by decide)]; abel
  · obtain ⟨g, hg⟩ := ball_gives (K := K) (n := (0,-1,0)) (m := (0,0,0)) (Finset.Subset.refl _) (by decide) (by decide) (Slice k)
    refine ⟨fun y => six k (0,0,0) - k (0,-1,0) - g y, fun z hz => ?_⟩
    simp only [hg z hz, zero_after k z hz, hz (0,-1,0) (by decide)]; abel

/-- **(2) With ONE more known digit, "before" of the neighbour e1, the PAIR (x, p) is one fact:** `A` and `B` have no common cell, and each gives
both digits, at one moment, for every record and every choice of all other digits "before". -/
theorem one_cell (k : Site → K) (b : K) :
    Gives (fun z => Slice k z ∧ z.2 (1,0,0) = b) A (fun z => (z.1 (0,0,0), z.2 (0,0,0))) ∧
    Gives (fun z => Slice k z ∧ z.2 (1,0,0) = b) B (fun z => (z.1 (0,0,0), z.2 (0,0,0))) ∧ Disjoint A B := by
  refine ⟨?_, ?_, by decide⟩
  · obtain ⟨g, hg⟩ := ball_gives (K := K) (n := (0,1,0)) (m := (0,0,0)) (R := A) (by decide) (by decide) (by decide) (Slice k)
    refine ⟨fun y => ((y ⟨(1,0,0), by decide⟩).2 - (six (fun n => if n = (0,0,0) then 0 else k n) (1,0,0) - b), six k (0,0,0) - k (0,1,0) - g y), fun z hz => ?_⟩
    refine Prod.ext ?_ ?_
    · show (step z).1 (1,0,0) - _ = _
      rw [one_after k z hz.1, hz.2]; abel
    · simp only [hg z hz.1, zero_after k z hz.1, hz.1 (0,1,0) (by decide)]; abel
  · obtain ⟨g, hg⟩ := ball_gives (K := K) (n := (0,-1,0)) (m := (0,0,0)) (R := B) (by decide) (by decide) (by decide) (Slice k)
    obtain ⟨g', hg'⟩ := ball_gives (K := K) (n := (2,0,0)) (m := (1,0,0)) (R := B) (by decide) (by decide) (by decide) (Slice k)
    refine ⟨fun y => (g' y + k (2,0,0) - (six (fun n => if n = (0,0,0) then 0 else k n) (1,0,0) - b), six k (0,0,0) - k (0,-1,0) - g y), fun z hz => ?_⟩
    refine Prod.ext ?_ ?_
    · simp only [hg' z hz.1, one_after k z hz.1, hz.2, hz.1 (2,0,0) (by decide)]; abel
    · simp only [hg z hz.1, zero_after k z hz.1, hz.1 (0,-1,0) (by decide)]; abel

/-- **(3)** every record and every choice `y` of the other digits "before" occurs in the class -/
theorem every_choice {K : Type*} (k y : Site → K) (x p b : K) : ∃ z : State K, (Slice k z ∧ z.2 (1,0,0) = b) ∧ z.1 (0,0,0) = x ∧ z.2 (0,0,0) = p ∧
    ∀ n, n ≠ (0,0,0) → n ≠ (1,0,0) → z.2 n = y n :=
  ⟨(fun n => if n = (0,0,0) then x else k n, fun n => if n = (0,0,0) then p else if n = (1,0,0) then b else y n),
    ⟨fun n h => if_neg h, by simp⟩, rfl, rfl, fun n h h' => by simp [h, h']⟩

/-- control: these two regions don't give x in the slice alone: two starts, "before" of e1 different too, look the same in `A` but differ in x (q = 2) -/
theorem slice_not_x : ¬ Gives (K := ZMod 2) (Slice fun _ => 0) A (fun z => z.1 (0,0,0)) := by
  rintro ⟨g, h⟩
  -- change x, and "before" of the six neighbours of the record: after one step both starts have the same digits "now"
  let z : State (ZMod 2) := (fun _ => 0, fun _ => 0)
  let z' : State (ZMod 2) := (fun n => if n = (0,0,0) then 1 else 0,
    fun n => if n ∈ ball (0,0,0) (0,0,0) then 1 else 0)
  have a := h z (fun n _ => rfl)
  have b := h z' (fun n hn => if_neg hn)
  have e : look A z = look A z' := by decide
  rw [e] at a
  exact absurd (a.symm.trans b) (by decide)
end OneCell
#print axioms OneCell.slice_p
#print axioms OneCell.one_cell
#print axioms OneCell.every_choice
#print axioms OneCell.slice_not_x
