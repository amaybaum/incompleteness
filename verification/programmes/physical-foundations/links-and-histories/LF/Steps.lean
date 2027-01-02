import Mask
/-! LF, file 4: the rules of the world, and what helpers, comparisons and single answers can filter. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
def co {n} {α : Type} (a : α) (w : Fin n → α) : Fin (n+1) → α := Fin.cons a w
def tl {n} {α : Type} (w : Fin (n+1) → α) : Fin n → α := fun k => w k.succ
/-- half turn about the axis between X and Z: X and Z change places, Y is reversed -/
def hl : L → L | no => no | X => Z | Z => X | Y => Y
def hs : L → ℝ | Y => -1 | _ => 1
/-- **The rules.** `𝒲 n`: all tables, with weights, that n bodies can have. `s`: the constant product XX·YY·ZZ. -/
structure World (s : ℝ) (𝒲 : ∀ n, Set (T n)) : Prop where
  /-- weights matter only up to a common factor -/
  scale : ∀ {n} {W : T n} {r : ℝ}, W ∈ 𝒲 n → 0 < r → (fun w => r * W w) ∈ 𝒲 n
  /-- a fresh body, sure along any direction, can be added -/
  prep : ∀ {n} {W : T n} {d}, W ∈ 𝒲 n → Dir d → (fun w => W (tl w) * d (w 0)) ∈ 𝒲 (n+1)
  /-- a body can be asked along any direction; the runs with yes are again a preparation of the others -/
  ask : ∀ {n} {W : T (n+1)} {d}, W ∈ 𝒲 (n+1) → Dir d → (fun w => ∑ a, W (co a w) * d a) ∈ 𝒲 n
  /-- a body can be turned so that X and Z change places -/
  turn : ∀ {n} {W : T (n+1)}, W ∈ 𝒲 (n+1) → (fun w => hs (w 0) * W (co (hl (w 0)) (tl w))) ∈ 𝒲 (n+1)
  /-- any two bodies, linked or not, can be compared gently -/
  compare : ∀ {n} {W : T n} {i j : Fin n}, W ∈ 𝒲 n → i ≠ j → ∃ V, (∀ b, V b ∈ 𝒲 n) ∧ Gentle s i j W V
  /-- no chance is negative: every body asked along any direction -/
  pos : ∀ {n} {W : T n} {d : Fin n → L → ℝ}, W ∈ 𝒲 n → (∀ k, Dir (d k)) → 0 ≤ ev W d

theorem sumW {n} {α M : Type} [Fintype α] [DecidableEq α] [AddCommMonoid M] (f : (Fin (n+1) → α) → M) : ∑ w, f w = ∑ a, ∑ w, f (co a w) := by
  rw [← (Fin.consEquiv (fun _ => α)).sum_comp f, Fintype.sum_prod_type]; rfl
theorem ker_co {n} (a : L) (w : Word n) (x y : Bits (n+1)) : Ker (co a w) x y = si a (x 0) (y 0) * Ker w (tl x) (tl y) := by
  unfold Ker; rw [Fin.prod_univ_succ]; rfl
/-- the 2×2 array of a direction -/
def rh (d : L → ℝ) (p q : Bool) : ℂ := ∑ a, (d a : ℂ) * si a p q
theorem M_prep {n} (W : T n) (d : L → ℝ) (x y : Bits (n+1)) :
    M (fun w => W (tl w) * d (w 0)) x y = M W (tl x) (tl y) * rh d (x 0) (y 0) := by
  unfold M rh; rw [sumW, sum_comm, sum_mul]; refine sum_congr rfl fun w _ => ?_
  rw [mul_sum]; refine sum_congr rfl fun a _ => ?_
  rw [ker_co]; show ((W w * d a : ℝ) : ℂ) * _ = _; push_cast; ring
theorem sum2 (f : Bool → Bool → ℂ) : ∑ p, ∑ q, f p q = f false false + f false true + f true false + f true true := by
  simp only [Fintype.sum_bool]; ring
theorem M_ask {n} (W : T (n+1)) (x y : Bits n) :
    M (fun w => ∑ a, W (co a w) * pX 1 a) x y = 1/2 * ∑ p, ∑ q, M W (co p x) (co q y) := by
  have h : ∀ p q, M W (co p x) (co q y) = ∑ w, ∑ a, (W (co a w) : ℂ) * (si a p q * Ker w x y) := by
    intro p q; unfold M; rw [sumW, sum_comm]; refine sum_congr rfl fun w _ => sum_congr rfl fun a _ => ?_; rw [ker_co]; rfl
  rw [sum2, h, h, h, h, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, mul_sum]; unfold M
  refine sum_congr rfl fun w _ => ?_
  rw [sumL, sumL, sumL, sumL]; dsimp only; rw [sumL]; simp only [pX, si, cs]; push_cast; simp; ring
theorem M_turn {n} (W : T (n+1)) (x y : Bits (n+1)) :
    M (fun w => hs (w 0) * W (co (hl (w 0)) (tl w))) x y = 1/2 * ∑ p, ∑ q, cs (x 0 && p) * cs (y 0 && q) * M W (co p (tl x)) (co q (tl y)) := by
  have h : ∀ p q, M W (co p (tl x)) (co q (tl y)) = ∑ w, ∑ a, (W (co a w) : ℂ) * (si a p q * Ker w (tl x) (tl y)) := by
    intro p q; unfold M; rw [sumW, sum_comm]; refine sum_congr rfl fun w _ => sum_congr rfl fun a _ => ?_; rw [ker_co]; rfl
  rw [sum2, h, h, h, h]; simp only [mul_sum]; rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib, mul_sum]; unfold M
  rw [sumW, sum_comm]; refine sum_congr rfl fun w _ => ?_
  rw [sumL, sumL, sumL, sumL, sumL]; simp only [ker_co]
  show ((hs no * W (co (hl no) w) : ℝ) : ℂ) * _ + ((hs X * W (co (hl X) w) : ℝ) : ℂ) * _ + ((hs Y * W (co (hl Y) w) : ℝ) : ℂ) * _ + ((hs Z * W (co (hl Z) w) : ℝ) : ℂ) * _ = _
  simp only [hs, hl]
  generalize Ker w (tl x) (tl y) = K, W (co no w) = A, W (co X w) = B, W (co Y w) = C, W (co Z w) = D
  cases x 0 <;> cases y 0 <;> simp [si, cs] <;> ring
end Tab
