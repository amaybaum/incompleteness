import Steps
/-! LF, file 5: with one helper at a time the rules give every filter a + b·(±1 by the parity of S). -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
variable {𝒲 : ∀ n, Set (T n)} (h : World (-1) 𝒲)
theorem pick (a b : Bool) (f : Bool → Bool → ℂ) :
    (∑ p, ∑ q, if (p != a) = false ∧ (q != b) = false then f p q else 0) = f a b := by
  rw [sum2]; cases a <;> cases b <;> simp
include h
theorem cmp {n} {W : T n} (hW : W ∈ 𝒲 n) {i j : Fin n} (hij : i ≠ j) :
    ∃ V ∈ 𝒲 n, ∀ x y, M V x y = if (x i != x j) = false ∧ (y i != y j) = false then M W x y else 0 := by
  obtain ⟨V, hV, g⟩ := h.compare hW hij
  refine ⟨V false, hV false, mask hij g ?_ false⟩
  intro b w hf
  have ht : sb b ^ 2 = 1 := by cases b <;> simp [sb]
  have rep : ∀ w, ax (w i) → ax (w j) → V b (tw i j w) = sb b * V b w := by
    intro w hi hj; rw [g.prod b w ⟨fun _ => hj, fun _ => hi⟩, sg, if_pos hi, mul_one]
  have sw : ∀ w, tw j i w = tw i j w := by intro w; funext k; simp only [tw, or_comm]
  have ps := fun d hd => h.pos (d := d) (hV b) hd
  by_cases hi : ax (w i)
  · exact gone hij.symm ht (fun w a b' => by rw [sw, rep w b' a]) ps w (fun hj => hf ⟨fun _ => hj, fun _ => hi⟩) hi
  · by_cases hj : ax (w j)
    · exact gone hij ht rep ps w hi hj
    · exact absurd ⟨fun k => absurd k hi, fun k => absurd k hj⟩ hf
/-- A helper, two gentle comparisons and one turn of the helper give a controlled sign between the newest body and any other. -/
theorem sign_step {n} {W : T (n+1)} (hW : W ∈ 𝒲 (n+1)) (i : Fin n) :
    ∃ W' ∈ 𝒲 (n+1), ∀ x y, M W' x y = cs (x 0 && x i.succ) * cs (y 0 && y i.succ) * M W x y := by
  have hX : Dir (pX 1) := ⟨rfl, by simp only [pX]; norm_num⟩
  have r1 : ∀ p q, rh (pX 1) p q = 1 := by intro p q; unfold rh; rw [sumL]; cases p <;> cases q <;> simp [pX, si, cs]
  obtain ⟨V2, h2, e2⟩ := cmp h (h.prep hW hX) (i := 0) (j := i.succ.succ) (Fin.succ_ne_zero _).symm
  obtain ⟨V4, h4, e4⟩ := cmp h (h.turn h2) (i := 0) (j := 1) (by simp)
  refine ⟨_, h.scale (r := 4) (h.ask h4 hX) (by norm_num), fun x y => ?_⟩
  have s : ∀ U : T (n+1), M (fun w => 4 * U w) x y = 4 * M U x y := by
    intro U; unfold M; rw [mul_sum]; refine sum_congr rfl fun w _ => ?_; push_cast; ring
  rw [s, M_ask]
  have a4 : ∀ p q, M V4 (co p x) (co q y) = if (p != x 0) = false ∧ (q != y 0) = false then
      M (fun w => hs (w 0) * V2 (co (hl (w 0)) (tl w))) (co p x) (co q y) else 0 := fun p q => e4 _ _
  simp only [a4]; rw [pick, M_turn]
  have a2 : ∀ p q, cs (co (x 0) x 0 && p) * cs (co (y 0) y 0 && q) * M V2 (co p (tl (co (x 0) x))) (co q (tl (co (y 0) y)))
      = if (p != x i.succ) = false ∧ (q != y i.succ) = false then cs (x 0 && p) * cs (y 0 && q) * M W x y else 0 := by
    intro p q
    have : M V2 (co p (tl (co (x 0) x))) (co q (tl (co (y 0) y))) = if (p != x i.succ) = false ∧ (q != y i.succ) = false then
      M (fun w => W (tl w) * pX 1 (w 0)) (co p x) (co q y) else 0 := e2 _ _
    rw [this, mul_ite, mul_zero, M_prep, r1, mul_one]; rfl
  simp only [a2]; rw [pick]; ring
def chi {n} (S : Finset (Fin n)) (x : Bits n) : ℂ := ∏ k ∈ S, cs (x k)
def cp (p : Bool) (z : ℂ) : ℂ := if p then z else 1
theorem signs {n} {W : T (n+1)} (hW : W ∈ 𝒲 (n+1)) (S : Finset (Fin n)) :
    ∃ W' ∈ 𝒲 (n+1), ∀ x y, M W' x y = cp (x 0) (chi S (tl x)) * cp (y 0) (chi S (tl y)) * M W x y := by
  induction S using Finset.induction_on with
  | empty => exact ⟨W, hW, fun x y => by simp [chi, cp]⟩
  | insert i S hi ih =>
    obtain ⟨V, hV, e⟩ := ih; obtain ⟨V', hV', e'⟩ := sign_step h hV i
    refine ⟨V', hV', fun x y => ?_⟩
    rw [e', e]; unfold chi; rw [prod_insert hi, prod_insert hi]
    have c : ∀ (p q : Bool) (z : ℂ), cs (p && q) * cp p z = cp p (cs q * z) := by intro p q z; cases p <;> simp [cs, cp]
    have a := c (x 0) (x i.succ) (∏ k ∈ S, cs (tl x k)); have b := c (y 0) (y i.succ) (∏ k ∈ S, cs (tl y k))
    show _ = cp (x 0) (cs (x i.succ) * _) * cp (y 0) (cs (y i.succ) * _) * _
    rw [← a, ← b]; ring
omit h in
/-- every pair of complex numbers, not both 0, is a direction, up to a factor -/
theorem spin (a b : ℂ) (hab : a ≠ 0 ∨ b ≠ 0) : ∃ d, Dir d ∧ ∃ r : ℝ, 0 < r ∧
    ∀ p q, (r : ℂ) * rh d p q = (if p then b else a) * (starRingEnd ℂ) (if q then b else a) := by
  have hN : 0 < a.re^2 + a.im^2 + b.re^2 + b.im^2 := by
    rcases hab with k | k
    · rcases not_and_or.1 (fun q => k (Complex.ext q.1 q.2)) with q | q <;> have := sq_pos_of_ne_zero q <;> positivity
    · rcases not_and_or.1 (fun q => k (Complex.ext q.1 q.2)) with q | q <;> have := sq_pos_of_ne_zero q <;> positivity
  generalize hNN : a.re^2 + a.im^2 + b.re^2 + b.im^2 = N at hN
  refine ⟨fun | no => 1 | X => 2*(a.re*b.re + a.im*b.im)/N | Y => 2*(a.re*b.im - a.im*b.re)/N | Z => (a.re*a.re+a.im*a.im-b.re*b.re-b.im*b.im)/N, ⟨rfl, ?_⟩, N/2, by positivity, ?_⟩
  · dsimp only; field_simp; rw [← hNN]; ring
  · have hN' : N ≠ 0 := hN.ne'
    intro p q; unfold rh; rw [sumL]; apply Complex.ext <;> cases p <;> cases q <;>
      simp [si, cs] <;> field_simp <;> (try rw [← hNN]) <;> ring
/-- **Filter.** Any a + b·χ_S acts on the array from both sides, inside the world. -/
theorem filter {n} {W : T n} (hW : W ∈ 𝒲 n) (S : Finset (Fin n)) (a b : ℂ) (hab : a ≠ 0 ∨ b ≠ 0) :
    ∃ W' ∈ 𝒲 n, ∀ x y, M W' x y = (a + b * chi S x) * (starRingEnd ℂ) (a + b * chi S y) * M W x y := by
  have hX : Dir (pX 1) := ⟨rfl, by simp only [pX]; norm_num⟩
  obtain ⟨d, hd, r, hr, e⟩ := spin a b hab
  obtain ⟨V, hV, e'⟩ := signs h (h.prep hW hd) S
  refine ⟨_, h.scale (r := 2*r) (h.ask hV hX) (by positivity), fun x y => ?_⟩
  have s : ∀ U : T n, M (fun w => 2*r * U w) x y = 2*r * M U x y := by
    intro U; unfold M; rw [mul_sum]; refine sum_congr rfl fun w _ => ?_; push_cast; ring
  have rl : ∀ y : Bits n, (starRingEnd ℂ) (chi S y) = chi S y := by
    intro y; unfold chi; rw [map_prod]; exact prod_congr rfl fun k _ => by cases y k <;> simp [cs]
  have a1 : ∀ p q, M V (co p x) (co q y) = cp p (chi S x) * cp q (chi S y) * (M W x y * rh d p q) := by
    intro p q; rw [e', M_prep]; rfl
  rw [s, M_ask, sum2]; simp only [a1]
  have e1 := e false false; have e2 := e false true; have e3 := e true false; have e4 := e true true
  simp only [if_true, Bool.false_eq_true, if_false] at e1 e2 e3 e4
  rw [map_add, map_mul, rl]; simp only [cp, if_true, Bool.false_eq_true, if_false]
  linear_combination M W x y * (e1 + chi S y * e2 + chi S x * e3 + chi S x * chi S y * e4)
end Tab
