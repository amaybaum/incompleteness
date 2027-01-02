import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Logic.Equiv.Bool
import Mathlib.Tactic

/-!
# Finite values with an exact positive pair energy: the smallest disturbance freezes

`A n m` is the number of links between the cells `n` and `m`; values in a finite abelian group.
* `local_energy` : an exact pair energy is kept cell by cell.
* `freezes` : the smallest disturbance never leaves its cell; `net_freezes` : the periodic net `(ZMod L)^d`,
  `d ≥ 2`, `L ≥ 3`.
* `odd_blind` : an exact odd quantity doesn't see the smallest steps.
-/

open Finset

namespace AngleLaw

/-! ### (5) Finite values with an exact pair energy -/

section finite
variable {V G : Type*} [Fintype V] [AddCommGroup G] [Fintype G] {A : V → V → ℕ}
  {F : (V → G) → V → G → G} {e : G → ℝ}

/-- The terms of the energy that belong to cell `n`. -/
def h (A : V → V → ℕ) (e : G → ℝ) (x : V → G) (n : V) (v : G) : ℝ := ∑ m, (A n m : ℝ) * e (x m - v)

/-- **The energy is kept cell by cell.** `F x n` is the update of cell `n`: it may depend on all present
values `x`, and is one-to-one in the previous value of the cell. If the pair energy is kept for all
states, then every cell keeps its own part. -/
theorem local_energy (hA : ∀ n m, A n m = A m n) (heven : ∀ g, e (-g) = e g)
    (hF : ∀ x n, Function.Bijective (F x n))
    (hE : ∀ x y : V → G, ∑ n, ∑ m, (A n m : ℝ) * e (F x m (y m) - x n) =
      ∑ n, ∑ m, (A n m : ℝ) * e (x m - y n)) (x : V → G) (n : V) (v : G) :
    h A e x n (F x n v) = h A e x n v := by
  classical
  let φ : V → G → ℝ := fun n v => h A e x n (F x n v) - h A e x n v
  have S : ∀ y : V → G, ∑ k, φ k (y k) = 0 := fun y => by
    show ∑ k, (h A e x k (F x k (y k)) - h A e x k (y k)) = 0
    rw [Finset.sum_sub_distrib, sub_eq_zero]
    refine Eq.trans ?_ (hE x y)
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun m _ => ?_
    rw [hA k m, ← heven, neg_sub]
  have const : ∀ w, φ n w = φ n v := fun w => by
    have h1 : ∀ w, φ n w + ∑ k ∈ univ.erase n, φ k 0 = 0 := fun w => by
      refine Eq.trans ?_ (S (Function.update 0 n w))
      rw [← Finset.add_sum_erase _ _ (mem_univ n), Function.update_self]
      congr 1
      refine Finset.sum_congr rfl fun k hk => ?_
      rw [Function.update_of_ne (Finset.ne_of_mem_erase hk)]; rfl
    linarith [h1 w, h1 v]
  have total : ∑ w, φ n w = 0 := by
    show ∑ w, (h A e x n (F x n w) - h A e x n w) = 0
    rw [Finset.sum_sub_distrib, (hF x n).sum_comp fun w => h A e x n w, sub_self]
  rw [Finset.sum_congr rfl fun w _ => const w, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at total
  have hc : (Fintype.card G : ℝ) ≠ 0 := Nat.cast_ne_zero.2 Fintype.card_ne_zero
  exact sub_eq_zero.1 ((mul_eq_zero.1 total).resolve_left hc)

variable [DecidableEq V] {D : ℕ} {a : G} {c : V}

omit [Fintype G] in
lemma h_single (hD : ∀ n, ∑ m, A n m = D) (heven : ∀ g, e (-g) = e g) (b : G) (n : V) (v : G) :
    h A e (Pi.single c b) n v = (A n c : ℝ) * e (b - v) + ((D : ℝ) - A n c) * e v := by
  have h1 : (D : ℝ) = A n c + ∑ m ∈ univ.erase c, (A n m : ℝ) := by
    rw [← hD n, Finset.add_sum_erase _ (fun m => (A n m : ℝ)) (mem_univ c), Nat.cast_sum]
  unfold h
  rw [← Finset.add_sum_erase _ _ (mem_univ c), Pi.single_eq_same, h1, add_sub_cancel_left,
    Finset.sum_mul]
  congr 1
  refine Finset.sum_congr rfl fun m hm => ?_
  rw [Pi.single_apply, if_neg (Finset.ne_of_mem_erase hm), zero_sub, heven]

/-- The disturbance after one and after two ticks. -/
lemma two_ticks (hA : ∀ n m, A n m = A m n) (hD : ∀ n, ∑ m, A n m = D) (hc : ∀ n, 2 * A n c < D)
    (e0 : e 0 = 0) (heven : ∀ g, e (-g) = e g) (hpos : ∀ g, g ≠ 0 → 0 < e g)
    (hF : ∀ x n, Function.Bijective (F x n))
    (hE : ∀ x y : V → G, ∑ n, ∑ m, (A n m : ℝ) * e (F x m (y m) - x n) =
      ∑ n, ∑ m, (A n m : ℝ) * e (x m - y n))
    {b : G} (hb : b ≠ 0) (hmin : ∀ g, g ≠ 0 → e b ≤ e g) :
    (∀ n, F (Pi.single c b) n 0 = 0) ∧
      ∃ b', e b' = e b ∧ ∀ n, F 0 n ((Pi.single c b : V → G) n) = (Pi.single c b' : V → G) n := by
  have L := local_energy hA heven hF hE
  have hbp := hpos b hb
  have hc' : ∀ n, 2 * (A n c : ℝ) < D := fun n => by exact_mod_cast hc n
  have zero : ∀ v, e v = 0 → v = 0 := fun v hv => by
    by_contra hne; exact (hpos v hne).ne' hv
  have enn : ∀ v, 0 ≤ e v := fun v => by
    by_cases hv : v = 0
    · rw [hv, e0]
    · exact (hpos v hv).le
  have hDp : (0 : ℝ) < D := lt_of_le_of_lt (by positivity) (hc' c)
  constructor
  · intro n
    by_contra hne
    have h1 := L (Pi.single c b) n 0
    rw [h_single hD heven, h_single hD heven, sub_zero, e0, mul_zero, add_zero] at h1
    have h2 := mul_nonneg (Nat.cast_nonneg (α := ℝ) (A n c)) (enn (b - F (Pi.single c b) n 0))
    have h3 := mul_le_mul_of_nonneg_left (hmin _ hne)
      (show (0 : ℝ) ≤ D - A n c by have := hc' n; have := Nat.cast_nonneg (α := ℝ) (A n c); linarith)
    linarith [mul_pos (sub_pos.2 (hc' n)) hbp]
  · have hz : ∀ n v, e (F 0 n v) = e v := fun n v => by
      have h1 := L (Pi.single c (0 : G)) n v
      rw [h_single hD heven, h_single hD heven, zero_sub, zero_sub, heven, heven,
        Pi.single_zero] at h1
      have h2 : (D : ℝ) * e (F 0 n v) = D * e v := by linarith
      exact mul_left_cancel₀ hDp.ne' h2
    refine ⟨F 0 c b, hz c b, fun n => ?_⟩
    by_cases hn : n = c
    · subst hn; rw [Pi.single_eq_same, Pi.single_eq_same]
    · rw [Pi.single_apply, if_neg hn, Pi.single_apply, if_neg hn]
      exact zero _ (by rw [hz, e0])

/-- **(5) The smallest disturbance stays in its cell for ever.** Values in a finite abelian group `G`; pair
energy `e` even, `e 0 = 0`, positive otherwise; update cell by cell, one-to-one in the previous value; the
energy `∑ₙ ∑ₘ A n m e(x m - y n)` is kept for all states. Every cell has `D` links, and fewer than half of
the links of any cell lead to `c` (for a graph: `D ≥ 3`). Start: before = 0 everywhere, now = 0 except the
value `a` of smallest energy at `c`. Then at all even ticks everything is 0, and at all odd ticks only `c`
is disturbed, by a value of the same smallest energy. -/
theorem freezes (hA : ∀ n m, A n m = A m n) (hD : ∀ n, ∑ m, A n m = D) (hc : ∀ n, 2 * A n c < D)
    (e0 : e 0 = 0) (heven : ∀ g, e (-g) = e g) (hpos : ∀ g, g ≠ 0 → 0 < e g)
    (hF : ∀ x n, Function.Bijective (F x n))
    (hE : ∀ x y : V → G, ∑ n, ∑ m, (A n m : ℝ) * e (F x m (y m) - x n) =
      ∑ n, ∑ m, (A n m : ℝ) * e (x m - y n))
    (ha : a ≠ 0) (hmin : ∀ g, g ≠ 0 → e a ≤ e g) (x : ℕ → V → G) (x0 : x 0 = 0)
    (x1 : x 1 = Pi.single c a) (hx : ∀ t n, x (t + 2) n = F (x (t + 1)) n (x t n)) (k : ℕ) :
    x (2 * k) = 0 ∧ ∃ b, b ≠ 0 ∧ e b = e a ∧ x (2 * k + 1) = Pi.single c b := by
  induction k with
  | zero => exact ⟨x0, a, ha, rfl, x1⟩
  | succ k ih =>
    obtain ⟨h0, b, hb, hbe, h1⟩ := ih
    obtain ⟨t1, b', hb', t2⟩ := two_ticks (c := c) hA hD hc e0 heven hpos hF hE hb
      (fun g hg => by rw [hbe]; exact hmin g hg)
    have h2 : x (2 * (k + 1)) = 0 := by
      funext n
      show x (2 * k + 2) n = 0
      rw [hx, h1, h0]; exact t1 n
    refine ⟨h2, b', fun h => ?_, hb'.trans hbe, ?_⟩
    · rw [h, e0] at hb'; exact (hpos b hb).ne hb'
    · funext n
      show x (2 * k + 1 + 2) n = _
      rw [hx, show 2 * k + 1 + 1 = 2 * (k + 1) by ring, h2, h1]; exact t2 n

/-- **An exact odd quantity doesn't see the smallest steps** (hypotheses as in `freezes`). -/
theorem odd_blind (hA : ∀ n m, A n m = A m n) (hD : ∀ n, ∑ m, A n m = D) (hc : ∀ n, 2 * A n c < D)
    (e0 : e 0 = 0) (heven : ∀ g, e (-g) = e g) (hpos : ∀ g, g ≠ 0 → 0 < e g)
    (hF : ∀ x n, Function.Bijective (F x n))
    (hE : ∀ x y : V → G, ∑ n, ∑ m, (A n m : ℝ) * e (F x m (y m) - x n) =
      ∑ n, ∑ m, (A n m : ℝ) * e (x m - y n))
    (ha : a ≠ 0) (hmin : ∀ g, g ≠ 0 → e a ≤ e g) {s : G → ℝ} (hodd : ∀ g, s (-g) = -s g)
    (hS : ∀ x y : V → G, ∑ n, ∑ m, (A n m : ℝ) * s (F x m (y m) - x n) =
      ∑ n, ∑ m, (A n m : ℝ) * s (x m - y n)) : s a = 0 := by
  have t1 := (two_ticks (c := c) hA hD hc e0 heven hpos hF hE ha hmin).1
  have s0 : s 0 = 0 := by have := hodd 0; rw [neg_zero] at this; linarith
  have h1 := hS (Pi.single c a) 0
  have l : ∀ n m : V, (A n m : ℝ) * s (F (Pi.single c a) m ((0 : V → G) m) - (Pi.single c a : V → G) n) =
      if n = c then -((A n m : ℝ) * s a) else 0 := fun n m => by
    rw [Pi.zero_apply, t1, zero_sub, hodd, Pi.single_apply]
    split_ifs <;> simp [s0]
  have r : ∀ n m : V, (A n m : ℝ) * s ((Pi.single c a : V → G) m - (0 : V → G) n) =
      if m = c then (A n m : ℝ) * s a else 0 := fun n m => by
    rw [Pi.zero_apply, sub_zero, Pi.single_apply]
    split_ifs <;> simp [s0]
  simp only [l, r] at h1
  rw [Finset.sum_comm] at h1
  simp only [Finset.sum_ite_eq', mem_univ, if_true] at h1
  have hDs : ∑ m, (A c m : ℝ) * s a = D * s a := by
    rw [← Finset.sum_mul, ← hD c, Nat.cast_sum]
  have hDs' : ∑ n, (A n c : ℝ) * s a = D * s a := by
    rw [← hDs]; exact Finset.sum_congr rfl fun n _ => by rw [hA n c]
  rw [Finset.sum_neg_distrib, hDs, hDs'] at h1
  have hDp : (0 : ℝ) < D := by
    have : 0 < D := by have := hc c; omega
    exact_mod_cast this
  have : (D : ℝ) * s a = 0 := by linarith
  exact (mul_eq_zero.1 this).resolve_left hDp.ne'

end finite

/-! ### The periodic net -/

section net
variable {d L : ℕ}

/-- The `2 d` steps. -/
def hop (l : Fin d × Bool) : Fin d → ZMod L := if l.2 then Pi.single l.1 1 else -Pi.single l.1 1

/-- Nearest neighbours on the periodic net `(ZMod L)^d`, counted by steps. -/
def net (d L : ℕ) (n m : Fin d → ZMod L) : ℕ := #{l : Fin d × Bool | n + hop l = m}

lemma hop_apply (i j : Fin d) (b : Bool) :
    (hop (i, b) : Fin d → ZMod L) j = if j = i then (if b then 1 else -1) else 0 := by
  cases b <;> by_cases h : j = i <;> simp [hop, h]

lemma net_symm (n m : Fin d → ZMod L) : net d L n m = net d L m n := by
  unfold net
  refine Finset.card_equiv ((Equiv.refl _).prodCongr Equiv.boolNot) fun l => ?_
  have h : (hop ((Equiv.refl (Fin d)).prodCongr Equiv.boolNot l) : Fin d → ZMod L) = -hop l := by
    obtain ⟨i, b⟩ := l
    cases b
    · show (Pi.single i 1 : Fin d → ZMod L) = - -Pi.single i 1
      rw [neg_neg]
    · show -(Pi.single i 1 : Fin d → ZMod L) = -Pi.single i 1
      rfl
  rw [mem_filter, mem_filter, h]
  simp only [mem_univ, true_and]
  constructor
  · rintro rfl; exact add_neg_cancel_right _ _
  · rintro rfl; exact neg_add_cancel_right _ _

variable [NeZero L]

lemma net_sum {R : Type*} [CommSemiring R] (f : (Fin d → ZMod L) → R) (n : Fin d → ZMod L) :
    ∑ m, (net d L n m : R) * f m = ∑ l : Fin d × Bool, f (n + hop l) := by
  simp only [net, Finset.natCast_card_filter, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  simp only [ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, mem_univ, if_true]

lemma net_degree (n : Fin d → ZMod L) : ∑ m, net d L n m = 2 * d := by
  have h := net_sum (R := ℕ) (fun _ => 1) n
  simp only [mul_one, Nat.cast_id] at h
  rw [h]; simp [mul_comm]

variable [Fact (2 < L)]

omit [NeZero L] in
lemma one_ne : (1 : ZMod L) ≠ 0 := fun h => ZMod.neg_one_ne_one (n := L) (by rw [h, neg_zero])

omit [NeZero L] in
lemma net_le_one (n m : Fin d → ZMod L) : net d L n m ≤ 1 := by
  refine Finset.card_le_one.2 fun l hl l' hl' => ?_
  rw [mem_filter] at hl hl'
  have h := add_left_cancel (hl.2.trans hl'.2.symm)
  obtain ⟨i, b⟩ := l
  obtain ⟨j, b'⟩ := l'
  have h1 := congrFun h i
  rw [hop_apply, hop_apply, if_pos rfl] at h1
  by_cases hij : i = j
  · subst hij
    rw [if_pos rfl] at h1
    cases b <;> cases b'
    · rfl
    · exact absurd h1 ZMod.neg_one_ne_one
    · exact absurd h1.symm ZMod.neg_one_ne_one
    · rfl
  · rw [if_neg hij] at h1
    cases b
    · exact absurd (neg_eq_zero.1 (show (-1 : ZMod L) = 0 from h1)) one_ne
    · exact absurd h1 one_ne

/-- F3's Theorem 3 on the periodic net, `d ≥ 2`, `L ≥ 3`. -/
theorem net_freezes (hd : 2 ≤ d) {G : Type*} [AddCommGroup G] [Fintype G]
    {F : ((Fin d → ZMod L) → G) → (Fin d → ZMod L) → G → G} {e : G → ℝ} (e0 : e 0 = 0)
    (heven : ∀ g, e (-g) = e g) (hpos : ∀ g, g ≠ 0 → 0 < e g)
    (hF : ∀ x n, Function.Bijective (F x n))
    (hE : ∀ x y : (Fin d → ZMod L) → G, ∑ n, ∑ m, (net d L n m : ℝ) * e (F x m (y m) - x n) =
      ∑ n, ∑ m, (net d L n m : ℝ) * e (x m - y n))
    {a : G} (ha : a ≠ 0) (hmin : ∀ g, g ≠ 0 → e a ≤ e g) (c : Fin d → ZMod L)
    (x : ℕ → (Fin d → ZMod L) → G) (x0 : x 0 = 0) (x1 : x 1 = Pi.single c a)
    (hx : ∀ t n, x (t + 2) n = F (x (t + 1)) n (x t n)) (k : ℕ) :
    x (2 * k) = 0 ∧ ∃ b, b ≠ 0 ∧ e b = e a ∧ x (2 * k + 1) = Pi.single c b :=
  freezes net_symm net_degree (fun n => by have := net_le_one n c; omega) e0 heven hpos hF hE ha hmin
    x x0 x1 hx k

end net

end AngleLaw

#print axioms AngleLaw.local_energy
#print axioms AngleLaw.freezes
#print axioms AngleLaw.odd_blind
#print axioms AngleLaw.net_freezes
