import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Does the same receiver distinguish the packet on the same histories?

Fix a readable first record. Rows are site 0 fresh edge contrasts between
packet and vacancy. Columns are acceptance of a matched pulse by deadline.
Each has two bits, short wait then long wait. The receiver contrast is
their bitwise conjunction under the transfer conditions in L5.md.
-/

noncomputable section
namespace WaitingService

inductive Pattern where
  | idle | short | long | both

open Pattern

abbrev Mass := Pattern → ℝ
abbrev Pairing := Pattern → Mass

def total (x : Mass) := x idle + x short + x long + x both

structure Joint (e b : Mass) (w : Pairing) : Prop where
  pos : ∀ i j, 0 ≤ w i j
  row : ∀ i, total (w i) = e i
  col : ∀ j, total (fun i => w i j) = b j

def loss (w : Pairing) := w short short + w short both + w both short
def gain (w : Pairing) := w long long + w long both + w both long

/-- Necessary inequalities with mass z successful at both waits,
p only at the short wait and q only at the long wait. -/
def Bounds (e b : Mass) (z p q : ℝ) :=
  0 ≤ z ∧ z ≤ e both ∧ z ≤ b both ∧
  e both ≤ b idle + z + p + q ∧ b both ≤ e idle + z + p + q ∧
  e short + e both ≤ b idle + b long + z + p ∧
  e long + e both ≤ b idle + b short + z + q

theorem necessary {e b : Mass} {w : Pairing} (h : Joint e b w) :
    Bounds e b (w both both) (loss w) (gain w) := by
  have r := h.row
  have c := h.col
  unfold total at r c
  unfold Bounds loss gain
  refine ⟨h.pos _ _, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith only [r both, h.pos both idle, h.pos both short, h.pos both long]
  · linarith only [c both, h.pos idle both, h.pos short both, h.pos long both]
  · linarith only [r both, c idle, h.pos idle idle, h.pos short idle, h.pos long idle,
      h.pos short short, h.pos short both, h.pos long long, h.pos long both]
  · linarith only [c both, r idle, h.pos idle idle, h.pos idle short, h.pos idle long,
      h.pos short short, h.pos both short, h.pos long long, h.pos both long]
  · linarith only [r short, r both, c idle, c long, h.pos idle idle,
      h.pos long idle, h.pos idle long, h.pos long long]
  · linarith only [r long, r both, c idle, c short, h.pos idle idle,
      h.pos short idle, h.pos idle short, h.pos short short]

/-- Pair single-wait responses with opposite windows first. -/
def fill (e b : Mass) (d x y : ℝ) : Pairing
  | idle, idle => b idle - (e both - d) - (e short - x) - (e long - y)
  | idle, short => b short - y
  | idle, long => b long - x
  | idle, both => b both - d
  | short, idle => e short - x
  | short, long => x
  | long, idle => e long - y
  | long, short => y
  | both, idle => e both - d
  | both, both => d
  | _, _ => 0

/-- Exact feasibility of no change at a common success mass d.
The marginals may have empty cells, and even zero total mass. -/
theorem steady {e b : Mass} (he : ∀ i, 0 ≤ e i) (hb : ∀ i, 0 ≤ b i)
    (hm : total e = total b) (d : ℝ) :
    (∃ w, Joint e b w ∧ w both both = d ∧ loss w = 0 ∧ gain w = 0) ↔
      Bounds e b d 0 0 := by
  constructor
  · rintro ⟨w, hw, hz, hp, hq⟩
    have h := necessary hw
    rw [hz, hp, hq] at h
    exact h
  rintro ⟨hd, de, db, herr, hbrr, hs, hl⟩
  unfold total at hm
  let x := min (e short) (b long)
  let y := min (e long) (b short)
  have free : 0 ≤ b idle - (e both - d) - (e short - x) - (e long - y) := by
    dsimp [x, y]
    rcases le_total (e short) (b long) with a | a
    · rw [min_eq_left a]
      rcases le_total (e long) (b short) with k | k
      · rw [min_eq_left k]
        linarith only [herr]
      · rw [min_eq_right k]
        linarith only [hl]
    · rw [min_eq_right a]
      rcases le_total (e long) (b short) with k | k
      · rw [min_eq_left k]
        linarith only [hs]
      · rw [min_eq_right k]
        linarith only [hbrr, hm]
  have px : 0 ≤ x := le_min (he short) (hb long)
  have py : 0 ≤ y := le_min (he long) (hb short)
  have sx : 0 ≤ e short - x := sub_nonneg.mpr (min_le_left _ _)
  have ly : 0 ≤ e long - y := sub_nonneg.mpr (min_le_left _ _)
  have sy : 0 ≤ b short - y := sub_nonneg.mpr (min_le_right _ _)
  have lx : 0 ≤ b long - x := sub_nonneg.mpr (min_le_right _ _)
  have ep := sub_nonneg.mpr de
  have bp := sub_nonneg.mpr db
  refine ⟨fill e b d x y, ?_, rfl, ?_, ?_⟩
  · constructor
    · intro i j
      cases i <;> cases j <;> simp only [fill] <;> first | assumption | exact le_rfl
    · intro i
      cases i <;> simp only [total, fill] <;> linarith only [hm]
    · intro j
      cases j <;> simp only [total, fill] <;> linarith only [hm]
  · simp [loss, fill]
  · simp [gain, fill]

end WaitingService
end

#print axioms WaitingService.necessary
#print axioms WaitingService.steady
