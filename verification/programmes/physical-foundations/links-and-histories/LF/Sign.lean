import Steps
/-! LF, file 8: the constant product is -1. Three bodies sure in X, three gentle comparisons; no chance below 0. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
theorem half {n} {s : ℝ} (hs : s ^ 2 = 1) {i j : Fin n} {W : T n} {V} (g : Gentle s i j W V) {w : Word n} (hw : fits i j w) :
    V false w = 1/2 * (W w + sg s (w i) (w j) * W (tw i j w)) ∧ V true w = 1/2 * (W w - sg s (w i) (w j) * W (tw i j w)) := by
  have hw' : fits i j (tw i j w) := by unfold fits at *; rwa [tw_i, tw_j, ax_fl, ax_fl]
  have a := g.keep w hw; have b := g.keep _ hw'; have c := g.prod false w hw; have d := g.prod true w hw
  have e : sg s (w i) (w j) ^ 2 = 1 := by unfold sg; split_ifs <;> simp [hs]
  have f0 : sb false = 1 := rfl
  have f1 : sb true = -1 := rfl
  rw [f0] at c; rw [f1] at d; rw [c, d] at b
  constructor
  · linear_combination 1/2 * a + sg s (w i) (w j) / 2 * b - (V false w - V true w)/2 * e
  · linear_combination 1/2 * a - sg s (w i) (w j) / 2 * b + (V false w - V true w)/2 * e
def wd (a b c : L) (o : Word 0) : Word 3 := co a (co b (co c o))
theorem t01 (a b c o) : tw 0 1 (wd a b c o) = wd (fl a) (fl b) c o := by funext k; match k with | 0 => rfl | 1 => rfl | 2 => rfl
theorem t12 (a b c o) : tw 1 2 (wd a b c o) = wd a (fl b) (fl c) o := by funext k; match k with | 0 => rfl | 1 => rfl | 2 => rfl
theorem t02 (a b c o) : tw 0 2 (wd a b c o) = wd (fl a) b (fl c) o := by funext k; match k with | 0 => rfl | 1 => rfl | 2 => rfl
/-- **An even world that obeys the rules doesn't exist**, if bodies can be prepared at all. -/
theorem not_even {𝒲 : ∀ n, Set (T n)} (h : World 1 𝒲) (start : (fun _ => 1) ∈ 𝒲 0) : False := by
  have hp : Dir (pX 1) := ⟨rfl, by simp only [pX]; norm_num⟩
  have hm : Dir (pX (-1)) := ⟨rfl, by simp only [pX]; norm_num⟩
  have o : Word 0 := fun k => k.elim0
  obtain ⟨V1, h1, g1⟩ := h.compare (h.prep (h.prep (h.prep start hp) hp) hp) (i := 0) (j := 1) (by decide)
  obtain ⟨V2, h2, g2⟩ := h.compare (h1 false) (i := 1) (j := 2) (by decide)
  obtain ⟨V3, h3, g3⟩ := h.compare (h2 false) (i := 0) (j := 2) (by decide)
  have H1 := fun (w : Word 3) hw => (half (one_pow 2) g1 (w := w) hw).1
  have H2 := fun (w : Word 3) hw => (half (one_pow 2) g2 (w := w) hw).1
  have H3 := fun (w : Word 3) hw => (half (one_pow 2) g3 (w := w) hw).2
  have f1 : ∀ a b c, (ax a ↔ ax b) → V1 false (wd a b c o) = 1/2 * (1 * pX 1 c * pX 1 b * pX 1 a + sg 1 a b * (1 * pX 1 c * pX 1 (fl b) * pX 1 (fl a))) := by
    intro a b c k; have := H1 (wd a b c o) k; rw [t01] at this; exact this
  have f2 : ∀ a b c, (ax b ↔ ax c) → V2 false (wd a b c o) = 1/2 * (V1 false (wd a b c o) + sg 1 b c * V1 false (wd a (fl b) (fl c) o)) := by
    intro a b c k; have := H2 (wd a b c o) k; rw [t12] at this; exact this
  have f3 : ∀ a b c, (ax a ↔ ax c) → V3 true (wd a b c o) = 1/2 * (V2 false (wd a b c o) - sg 1 a c * V2 false (wd (fl a) b (fl c) o)) := by
    intro a b c k; have := H3 (wd a b c o) k; rw [t02] at this; exact this
  have e0 : V3 true (wd no no no o) = 0 := by
    rw [f3 _ _ _ (by decide), f2 _ _ _ (by decide), f2 _ _ _ (by decide)]; simp only [fl]
    rw [f1 _ _ _ (by decide), f1 _ _ _ (by decide), f1 _ _ _ (by decide), f1 _ _ _ (by decide)]; simp [fl, pX, sg, ax]
  have e1 : V3 true (wd X X X o) = 1/4 := by
    rw [f3 _ _ _ (by decide), f2 _ _ _ (by decide), f2 _ _ _ (by decide)]; simp only [fl]
    rw [f1 _ _ _ (by decide), f1 _ _ _ (by decide), f1 _ _ _ (by decide), f1 _ _ _ (by decide)]; simp [fl, pX, sg, ax]; norm_num
  have p : ∀ x y z : ℝ, Dir (pX x) → Dir (pX y) → Dir (pX z) →
      0 ≤ ∑ c, (∑ b, (∑ a, V3 true (wd a b c o) * pX x a) * pX y b) * pX z c := by
    intro x y z a b c
    have q := h.pos (d := fun _ => pX 1) (h.ask (h.ask (h.ask (h3 true) a) b) c) (fun _ => hp)
    unfold ev at q; rw [Fintype.sum_eq_single o (fun w hw => absurd (Subsingleton.elim w o) hw), Fin.prod_univ_zero, mul_one] at q
    exact q
  have a := p _ _ _ hm hm hm; have b := p _ _ _ hm hp hp; have c := p _ _ _ hp hm hp; have d := p _ _ _ hp hp hm
  simp only [sumL, pX, mul_zero, add_zero, mul_one] at a b c d
  rw [e0, e1] at a b c d; linarith
/-- **The sign.** The constant product needn't be given as -1: with the same rules for s = 1 or s = -1, only -1 is possible. -/
theorem sign {s : ℝ} (hs : s ^ 2 = 1) {𝒲 : ∀ n, Set (T n)} (h : World s 𝒲) (start : (fun _ => 1) ∈ 𝒲 0) : s = -1 := by
  rcases mul_eq_zero.1 (show (s - 1) * (s + 1) = 0 by linear_combination hs) with k | k
  · have k : s = 1 := by linarith
    subst k; exact (not_even h start).elim
  · linarith
end Tab
#print axioms Tab.sign
