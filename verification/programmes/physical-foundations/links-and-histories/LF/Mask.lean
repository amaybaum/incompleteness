import Gone
/-! LF, file 3: the sorted table, written as an array, is a masked one. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
/-! From here on: the array of numbers that belongs to a table. It is only a way of writing the table (`back` in Main reads the table off again). -/
def cs (b : Bool) : ℂ := if b then -1 else 1
def si : L → Bool → Bool → ℂ
  | no, a, b => if a = b then 1 else 0 | Z, a, b => if a = b then cs a else 0
  | X, a, b => if a = b then 0 else 1 | Y, a, b => if a = b then 0 else -Complex.I * cs a
abbrev Bits (n : ℕ) := Fin n → Bool
def Ker {n} (w : Word n) (x y : Bits n) : ℂ := ∏ k, si (w k) (x k) (y k)
def M {n} (W : T n) (x y : Bits n) : ℂ := ∑ w, (W w : ℂ) * Ker w x y
def pc : L → ℂ | no => 1 | Z => 1 | X => -Complex.I | Y => Complex.I
def ph (a : L) (p : Bool) : ℂ := pc a * cs p
theorem si_fl (a : L) (p q : Bool) : si (fl a) p q = ph a p * si a p q := by
  have h : cs p * cs p = 1 := by cases p <;> simp [cs]
  have hI := Complex.I_mul_I
  cases a <;> by_cases e : p = q <;> simp only [si, fl, ph, pc, e, if_true, if_false, mul_zero, mul_one, one_mul]
  · linear_combination (-1 : ℂ) * h + cs p * cs p * hI
  · rw [e] at h; exact h.symm
theorem sg_ph {a b : L} (h : ax a ↔ ax b) (p q : Bool) : (sg (-1) a b : ℂ) * (ph a p * ph b q) = cs p * cs q := by
  have : (sg (-1) a b : ℂ) * (pc a * pc b) = 1 := by
    cases a <;> cases b <;> first | exact absurd h (by decide) | simp [sg, ax, pc]
  unfold ph; linear_combination cs p * cs q * this
theorem si_ax {a : L} {p q : Bool} (h : si a p q ≠ 0) : ax a ↔ p = q := by
  cases a <;> by_cases e : p = q <;> simp [si, ax, e] at h ⊢
theorem ker_tw {n} {i j : Fin n} (hij : i ≠ j) (w x y) : Ker (tw i j w) x y = ph (w i) (x i) * ph (w j) (x j) * Ker w x y := by
  have : ∀ k, si (tw i j w k) (x k) (y k) = (if k = i ∨ k = j then ph (w k) (x k) else 1) * si (w k) (x k) (y k) := by
    intro k; simp only [tw]; split
    · exact si_fl _ _ _
    · simp
  simp only [Ker, this, prod_mul_distrib]; congr 1
  rw [prod_eq_mul i j hij (fun k _ h => by simp [h.1, h.2]) (by simp) (by simp)]; simp
theorem ker_zero {n} {w : Word n} {x y : Bits n} (k) (h : si (w k) (x k) (y k) = 0) : Ker w x y = 0 := prod_eq_zero (mem_univ k) h
/-- entries of the array where a word doesn't vanish -/
theorem ker_fits {n} {i j : Fin n} {w : Word n} {x y : Bits n} (h : Ker w x y ≠ 0) : fits i j w ↔ (x i != x j) = (y i != y j) := by
  have a := si_ax fun q => h (ker_zero i q)
  have b := si_ax fun q => h (ker_zero j q)
  unfold fits; rw [a, b]; generalize x i = x1, y i = y1, x j = x2, y j = y2
  revert x1 y1 x2 y2; decide
/-- **The comparison is a mask** on the array: only entries whose two letters agree with the answer stay, unchanged. -/
theorem mask {n} {i j : Fin n} (hij : i ≠ j) {W : T n} {V : Bool → T n} (g : Gentle (-1) i j W V)
    (hz : ∀ b w, ¬ fits i j w → V b w = 0) (b : Bool) (x y : Bits n) :
    M (V b) x y = if (x i != x j) = b ∧ (y i != y j) = b then M W x y else 0 := by
  by_cases E : (x i != x j) = (y i != y j)
  · have bad : ∀ b', (x i != x j) ≠ b' → M (V b') x y = 0 := by
      intro b' hb
      have : M (V b') x y = -M (V b') x y := by
        conv_lhs => unfold M; rw [← sum_tw i j]
        unfold M; rw [← sum_neg_distrib]; refine sum_congr rfl fun w _ => ?_
        by_cases hf : fits i j w
        · rw [g.prod b' w hf, ker_tw hij]; unfold fits at hf
          have a := sg_ph hf (x i) (x j)
          have c : (sb b' : ℂ) * (cs (x i) * cs (x j)) = -1 := by
            revert hb; generalize x i = x1, x j = x2
            cases x1 <;> cases x2 <;> cases b' <;> simp [sb, cs]
          push_cast; linear_combination (V b' w : ℂ) * Ker w x y * c + (V b' w : ℂ) * Ker w x y * sb b' * a
        · rw [hz b' w hf, hz b' _ (by unfold fits at *; rwa [tw_i, tw_j, ax_fl, ax_fl])]; simp
      exact self_eq_neg.1 this
    have all : M (V false) x y + M (V true) x y = M W x y := by
      unfold M; rw [← sum_add_distrib]; refine sum_congr rfl fun w _ => ?_
      by_cases hf : fits i j w
      · rw [← g.keep w hf]; push_cast; ring
      · have : Ker w x y = 0 := by by_contra h; exact hf ((ker_fits h).2 E)
        simp [this]
    by_cases h : (x i != x j) = b
    · rw [if_pos ⟨h, E ▸ h⟩, ← all]; subst h
      cases h : (x i != x j)
      · rw [bad true (by rw [h]; decide), add_zero]
      · rw [bad false (by rw [h]; decide), zero_add]
    · rw [if_neg (fun k => h k.1)]; exact bad b h
  · rw [if_neg (fun h => E (h.1.trans h.2.symm))]
    refine sum_eq_zero fun w _ => ?_
    by_cases hf : fits i j w
    · have : Ker w x y = 0 := by by_contra h; exact E ((ker_fits h).1 hf)
      rw [this, mul_zero]
    · rw [hz b w hf]; simp
end Tab
