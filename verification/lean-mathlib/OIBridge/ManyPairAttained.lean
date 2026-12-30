import OIBridge.ManyPairCeiling
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Sqrt
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
/-!
# The bound on the CHSH values of many pairs is attained for every number of pairs

`ManyPairCeiling.parity_bound` (exact worlds, all `N` pairs) says `m * ∑ S_i ≤ N² + N - 2 + 2 m²` for whole numbers `m` with
`N - m` odd.  Here a world with `N` pairs is built for every `N ≥ 2` in which every pair has the same value and this is an equality.

* `lawWorld` : a world from any finite law of sign lists `U` whose signs at two different places have mean product `1/2`.
  Hidden: far answers `q`, uniform on all lists, and `U`, independent of `q`.  Near answers: `q_i U_i` when asked x,
  `(-1)^(σ i) q_i U_i` when asked p.
* `far_uniform`, `x_uniform`, `p_uniform` : in `lawWorld` the far answers of all pairs together, the near x answers of all
  pairs together, and the near p answers of all pairs together are uniform, for every list `σ` of far questions.
* `notes_uniform`, `product_fair` : in a comparison the two notes together are uniform and the product of the two far answers is
  fair, for every `σ`.
* `attained` : equality in the bound, for every `N ≥ 2`.
* `attained_least` : each value is the least of the bounds over all allowed `m`.
* `attained_max` : no exact world with `N` pairs has a larger sum of values.

Not stated: that the near answers depend only on what is present at the near wing (`p` uses `σ`, as `World` allows); that such a
comparison exists in a given dynamics; anything about joint comparisons of three or more pairs.
-/
open Finset
namespace ManyPairCeiling

section Law
variable {I L : Type*} [Fintype I] [DecidableEq I] [Fintype L]

/-- weights of a comparison: `a`, `b` say whether the x note, the p note misses the relation to the far answers -/
noncomputable def cmp (a b : Bool) : ℝ := if a then (if b then 0 else 1 / 8) else (if b then 1 / 8 else 1 / 4)

theorem fit (a b : Bool) : sg a * sg (xor a b) = sg b := by cases a <;> cases b <;> simp [sg]
theorem fit' (a s b : Bool) : sg a * sg (xor a (xor s b)) = sg s * sg b := by cases a <;> cases b <;> cases s <;> simp [sg]

theorem card_ask_pos : (0:ℝ) < Fintype.card (Ask I) := by exact_mod_cast Fintype.card_pos

theorem sum_law (μ : L → ℝ) (f : L → ℝ) :
    ∑ h : Ask I × L, μ h.2 / Fintype.card (Ask I) * f h.2 = ∑ l, μ l * f l := by
  have C := (card_ask_pos (I := I)).ne'
  rw [Fintype.sum_prod_type]; simp only [sum_const, card_univ, nsmul_eq_mul, mul_sum]
  exact sum_congr rfl fun l _ => by field_simp

/-- The world of a law `μ` of sign lists `u` with mean product `1/2` at different places. -/
noncomputable def lawWorld (μ : L → ℝ) (u : L → I → Bool) (μ0 : ∀ l, 0 ≤ μ l) (μ1 : ∑ l, μ l = 1)
    (half : ∀ i j, i ≠ j → ∑ l, μ l * (sg (u l i) * sg (u l j)) = 1 / 2) : World I (Ask I × L) 0 0 where
  mX := fun _ h => μ h.2 / Fintype.card (Ask I)
  mP := fun _ h => μ h.2 / Fintype.card (Ask I)
  aX := fun _ h => h.1
  x := fun _ h i => xor (h.1 i) (u h.2 i)
  aP := fun _ h => h.1
  p := fun σ h i => xor (h.1 i) (xor (σ i) (u h.2 i))
  w := fun σ i j n => cmp (xor n.1 n.2.2) (xor (xor n.2.1 n.2.2) (xor (σ i) (σ j)))
  X0 := fun _ h => div_nonneg (μ0 _) (Nat.cast_nonneg _)
  X1 := fun _ => by simpa [μ1] using sum_law (I := I) μ fun _ => 1
  P0 := fun _ h => div_nonneg (μ0 _) (Nat.cast_nonneg _)
  P1 := fun _ => by simpa [μ1] using sum_law (I := I) μ fun _ => 1
  w0 := fun _ _ _ n => by unfold cmp; split_ifs <;> norm_num
  w1 := fun σ i j => by
    cases σ i <;> cases σ j <;> simp [Fintype.sum_prod_type, cmp] <;> norm_num
  keepX := fun σ i j h => by
    have a : ∑ h : Ask I × L, μ h.2 / Fintype.card (Ask I) * ((sg (h.1 i) * sg (xor (h.1 i) (u h.2 i))) *
        (sg (h.1 j) * sg (xor (h.1 j) (u h.2 j)))) = 1 / 2 := by
      rw [← half i j h, ← sum_law (I := I) μ fun l => sg (u l i) * sg (u l j)]
      exact sum_congr rfl fun h _ => by simp only [fit]
    rw [a]; cases σ i <;> cases σ j <;> simp [Fintype.sum_prod_type, cmp, sg] <;> norm_num
  keepP := fun σ i j h => by
    have a : ∑ h : Ask I × L, μ h.2 / Fintype.card (Ask I) * ((sg (h.1 i) * sg (xor (h.1 i) (xor (σ i) (u h.2 i)))) *
        (sg (h.1 j) * sg (xor (h.1 j) (xor (σ j) (u h.2 j))))) = sg (σ i) * sg (σ j) * (1 / 2) := by
      rw [← half i j h, ← sum_law (I := I) μ fun l => sg (u l i) * sg (u l j), mul_sum]
      exact sum_congr rfl fun h _ => by simp only [fit']; ring
    rw [a]; cases σ i <;> cases σ j <;> simp [Fintype.sum_prod_type, cmp, sg] <;> norm_num
  silent := fun σ τ i j _ => by
    cases σ i <;> cases σ j <;> cases τ i <;> cases τ j <;> simp [Fintype.sum_prod_type, cmp, sg] <;> norm_num

variable (μ : L → ℝ) (u : L → I → Bool) (μ0 : ∀ l, 0 ≤ μ l) (μ1 : ∑ l, μ l = 1)
    (half : ∀ i j, i ≠ j → ∑ l, μ l * (sg (u l i) * sg (u l j)) = 1 / 2)

/-- The value of a pair is four times the mean of its sign. -/
theorem S_lawWorld (i : I) : S (lawWorld μ u μ0 μ1 half) i = 4 * ∑ l, μ l * sg (u l i) := by
  have C := (card_ask_pos (I := I)).ne'
  have X : ∑ h : Ask I × L, μ h.2 / Fintype.card (Ask I) * (sg (h.1 i) * sg (xor (h.1 i) (u h.2 i)))
      = ∑ l, μ l * sg (u l i) := by
    rw [← sum_law (I := I) μ fun l => sg (u l i)]
    exact sum_congr rfl fun h _ => by simp only [fit]
  have P : ∀ σ : Ask I, sg (σ i) * ∑ h : Ask I × L, μ h.2 / Fintype.card (Ask I) * (sg (h.1 i) * sg (xor (h.1 i) (xor (σ i) (u h.2 i))))
      = ∑ l, μ l * sg (u l i) := fun σ => by
    rw [← sum_law (I := I) μ fun l => sg (u l i), mul_sum]
    refine sum_congr rfl fun h _ => ?_
    simp only [fit']; linear_combination (μ h.2 / Fintype.card (Ask I) * sg (u h.2 i)) * sgs (σ i)
  unfold S; simp only [lawWorld, X, P, sum_const, card_univ, nsmul_eq_mul]
  field_simp; ring

theorem unif (μ1 : ∑ l, μ l = 1) (r : L → Ask I) (t : Ask I) :
    ∑ h : Ask I × L, (if (fun i => xor (h.1 i) (r h.2 i)) = t then μ h.2 / Fintype.card (Ask I) else 0)
      = 1 / Fintype.card (Ask I) := by
  rw [Fintype.sum_prod_type_right]
  have : ∀ l, ∑ q : Ask I, (if (fun i => xor (q i) (r l i)) = t then μ l / Fintype.card (Ask I) else 0) = μ l / Fintype.card (Ask I) := by
    intro l
    have k : ∀ q : Ask I, ((fun i => xor (q i) (r l i)) = t) ↔ (q = fun i => xor (t i) (r l i)) := fun q =>
      ⟨fun h => by subst h; funext i; simp, fun h => by subst h; funext i; simp⟩
    simp only [k, sum_ite_eq', mem_univ, if_true]
  simp only [this, ← sum_div, μ1]

/-- The far answers of all pairs together are uniform, whatever is asked (runs with x; the runs with p are the same). -/
theorem far_uniform (σ t : Ask I) : ∑ h, (if (lawWorld μ u μ0 μ1 half).aX σ h = t then (lawWorld μ u μ0 μ1 half).mX σ h else 0)
    = 1 / Fintype.card (Ask I) := by simpa [lawWorld] using unif μ μ1 (fun _ _ => false) t
/-- The near answers to x of all pairs together are uniform, whatever the far questions. -/
theorem x_uniform (σ t : Ask I) : ∑ h, (if (lawWorld μ u μ0 μ1 half).x σ h = t then (lawWorld μ u μ0 μ1 half).mX σ h else 0)
    = 1 / Fintype.card (Ask I) := unif μ μ1 u t
/-- The near answers to p of all pairs together are uniform, whatever the far questions. -/
theorem p_uniform (σ t : Ask I) : ∑ h, (if (lawWorld μ u μ0 μ1 half).p σ h = t then (lawWorld μ u μ0 μ1 half).mP σ h else 0)
    = 1 / Fintype.card (Ask I) := unif μ μ1 (fun l i => xor (σ i) (u l i)) t
/-- The two notes of a comparison together are uniform, whatever the far questions. -/
theorem notes_uniform (σ : Ask I) (i j : I) (a b : Bool) : ∑ c, (lawWorld μ u μ0 μ1 half).w σ i j (a, b, c) = 1 / 4 := by
  cases h : σ i <;> cases h' : σ j <;> cases a <;> cases b <;> simp [lawWorld, cmp, h, h'] <;> norm_num
/-- The product of the two far answers is fair in a comparison, whatever the far questions. -/
theorem product_fair (σ : Ask I) (i j : I) (c : Bool) : ∑ a, ∑ b, (lawWorld μ u μ0 μ1 half).w σ i j (a, b, c) = 1 / 2 := by
  cases h : σ i <;> cases h' : σ j <;> cases c <;> simp [lawWorld, cmp, h, h'] <;> norm_num
end Law

section Perm
variable {N : ℕ}
open Equiv

theorem perm_one (g : Fin N → ℝ) (i : Fin N) : (N:ℝ) * ∑ π : Perm (Fin N), g (π i) = Fintype.card (Perm (Fin N)) * ∑ k, g k := by
  have a : ∀ i', ∑ π : Perm (Fin N), g (π i') = ∑ π : Perm (Fin N), g (π i) := fun i' => by
    rw [← Equiv.sum_comp (Equiv.mulRight (swap i i')) fun π : Perm (Fin N) => g (π i')]
    exact sum_congr rfl fun π _ => by simp
  have b : ∑ i', ∑ π : Perm (Fin N), g (π i') = (N:ℝ) * ∑ π : Perm (Fin N), g (π i) := by simp [a]
  rw [← b, sum_comm]; simp only [fun π : Perm (Fin N) => Equiv.sum_comp π g, sum_const, card_univ, nsmul_eq_mul]

theorem perm_two (g : Fin N → ℝ) (g1 : ∀ k, g k * g k = 1) (i j : Fin N) (h : i ≠ j) :
    (N:ℝ) * (N - 1) * ∑ π : Perm (Fin N), g (π i) * g (π j) = Fintype.card (Perm (Fin N)) * ((∑ k, g k) ^ 2 - N) := by
  have a : ∀ j' ∈ univ.erase i, ∑ π : Perm (Fin N), g (π i) * g (π j') = ∑ π : Perm (Fin N), g (π i) * g (π j) := fun j' h' => by
    rw [← Equiv.sum_comp (Equiv.mulRight (swap j j')) fun π : Perm (Fin N) => g (π i) * g (π j')]
    refine sum_congr rfl fun π _ => ?_
    simp [swap_apply_of_ne_of_ne h (ne_of_mem_erase h').symm]
  have b : ∑ j', ∑ π : Perm (Fin N), g (π i) * g (π j') = Fintype.card (Perm (Fin N)) + (N - 1) * ∑ π : Perm (Fin N), g (π i) * g (π j) := by
    rw [← add_sum_erase _ _ (mem_univ i), sum_congr rfl a, sum_const, card_erase_of_mem (mem_univ i), card_univ, nsmul_eq_mul, Fintype.card_fin,
      Nat.cast_sub (by have := i.pos; omega)]
    simp [g1]
  have c : ∑ j', ∑ π : Perm (Fin N), g (π i) * g (π j') = (∑ k, g k) * ∑ π : Perm (Fin N), g (π i) := by
    rw [sum_comm, mul_sum]; refine sum_congr rfl fun π _ => ?_
    rw [← mul_sum, Equiv.sum_comp π g, mul_comm]
  have d := perm_one g i
  linear_combination (-(N:ℝ)) * b + (N:ℝ) * c + (∑ k, g k) * d

/-- the list with minus signs at the first `k` places -/
def base (k : ℕ) (i : Fin N) : Bool := decide (i.val < k)
theorem sum_base (k : ℕ) (h : k ≤ N) : ∑ i : Fin N, sg (base k i) = (N:ℝ) - 2 * k := by
  have : ∀ i : Fin N, sg (base k i) = 1 - 2 * (if i.val < k then 1 else 0 : ℝ) := fun i => by
    by_cases q : i.val < k <;> simp [base, sg, q]; norm_num
  simp only [this, sum_sub_distrib, ← mul_sum]
  rw [Fin.sum_univ_eq_sum_range (fun i => if i < k then (1:ℝ) else 0) N, sum_boole]
  have : (range N).filter (· < k) = range k := by ext x; simp; omega
  rw [this]; simp

/-- the whole number that gives the least bound -/
theorem level (N : ℕ) (hN : 2 ≤ N) : ∃ m : ℕ, 0 < m ∧ (N + m) % 2 = 1 ∧ m + 1 ≤ N ∧
    2 * ((m:ℤ) - 1) ^ 2 ≤ N ^ 2 + N ∧ (N:ℤ) ^ 2 + N ≤ 2 * ((m:ℤ) + 1) ^ 2 := by
  obtain ⟨T, hT⟩ : ∃ T, N * (N + 1) = 2 * T := (Nat.even_mul_succ_self N).two_dvd
  have a := Nat.sqrt_le T; have b := Nat.sqrt_lt_self (n := T) (by nlinarith); have c := Nat.lt_succ_sqrt T
  set r := Nat.sqrt T
  have r0 : 0 < r := Nat.sqrt_pos.2 (by nlinarith)
  zify at hT a c r0 hN
  have fin : ∀ m : ℕ, 0 < m → (N + m) % 2 = 1 → 2 * ((m:ℤ) - 1) ^ 2 ≤ N ^ 2 + N → m + 1 ≤ N := by
    intro m m0 od le; by_contra q
    have q' : N ≤ m - 1 := by omega
    have : (N:ℤ) ≤ (m:ℤ) - 1 := by omega
    nlinarith
  rcases Nat.mod_two_eq_zero_or_one (N + r) with e | o
  · have h : 2 * (((r + 1 : ℕ):ℤ) - 1) ^ 2 ≤ N ^ 2 + N := by push_cast; nlinarith
    exact ⟨r + 1, by omega, by omega, fin _ (by omega) (by omega) h, h, by push_cast; nlinarith⟩
  · have h : 2 * ((r:ℤ) - 1) ^ 2 ≤ N ^ 2 + N := by nlinarith
    exact ⟨r, by omega, o, fin _ (by omega) o h, h, by nlinarith⟩

/-- **Attainment.** For every `N ≥ 2` there is an exact world with `N` pairs, all with the same value, and equality in `parity_bound`. -/
theorem attained (N : ℕ) (hN : 2 ≤ N) : ∃ m : ℕ, 0 < m ∧ (N + m) % 2 = 1 ∧ ∃ (H : Type) (_ : Fintype H) (W : World (Fin N) H 0 0),
    (∀ i, (m:ℝ) * (N * S W i) = (N:ℝ) ^ 2 + N - 2 + 2 * (m:ℝ) ^ 2) ∧
    (∀ σ t : Ask (Fin N), ∑ h, (if W.aX σ h = t then W.mX σ h else 0) = 1 / 2 ^ N ∧ ∑ h, (if W.aP σ h = t then W.mP σ h else 0) = 1 / 2 ^ N ∧
      ∑ h, (if W.x σ h = t then W.mX σ h else 0) = 1 / 2 ^ N ∧ ∑ h, (if W.p σ h = t then W.mP σ h else 0) = 1 / 2 ^ N) ∧
    (∀ σ i j a b, ∑ c, W.w σ i j (a, b, c) = 1 / 4) := by
  obtain ⟨m, m0, od, mN, lo, hi⟩ := level N hN
  refine ⟨m, m0, od, ?_⟩
  have M0 : (0:ℝ) < m := by exact_mod_cast m0
  have N2 : (2:ℝ) ≤ N := by exact_mod_cast hN
  have lo' : 2 * ((m:ℝ) - 1) ^ 2 ≤ (N:ℝ) ^ 2 + N := by exact_mod_cast lo
  have hi' : (N:ℝ) ^ 2 + N ≤ 2 * ((m:ℝ) + 1) ^ 2 := by exact_mod_cast hi
  obtain ⟨k, hk⟩ : ∃ k, N = 2 * k + m + 1 := ⟨(N - m - 1) / 2, by omega⟩
  set F : ℝ := (Fintype.card (Perm (Fin N)) : ℝ) with hF
  have F0 : (0:ℝ) < F := by rw [hF]; exact_mod_cast Fintype.card_pos
  -- chance of the level `m + 1`
  set q : ℝ := (((N:ℝ) ^ 2 + N) / 2 - ((m:ℝ) - 1) ^ 2) / (4 * m)
  have qe : 4 * m * q = ((N:ℝ) ^ 2 + N) / 2 - ((m:ℝ) - 1) ^ 2 := by simp only [q]; field_simp
  have q0 : 0 ≤ q := div_nonneg (by linarith) (by linarith)
  have q1 : 0 ≤ 1 - q := by
    have : 4 * m * q ≤ 4 * m * 1 := by rw [qe]; nlinarith
    linarith [le_of_mul_le_mul_left this (by linarith)]
  let μ : Bool × Perm (Fin N) → ℝ := fun l => (if l.1 then q else 1 - q) / F
  let u : Bool × Perm (Fin N) → Fin N → Bool := fun l i => base (if l.1 then k else k + 1) (l.2 i)
  have s1 : ∑ i : Fin N, sg (base k i) = (m:ℝ) + 1 := by
    rw [sum_base k (by omega)]; have : (N:ℝ) = 2 * k + m + 1 := by exact_mod_cast hk
    linarith
  have s2 : ∑ i : Fin N, sg (base (k + 1) i) = (m:ℝ) - 1 := by
    rw [sum_base (k + 1) (by omega)]; have : (N:ℝ) = 2 * k + m + 1 := by exact_mod_cast hk
    push_cast; linarith
  have split : ∀ f : Bool × Perm (Fin N) → ℝ, ∑ l, μ l * f l = q / F * ∑ π, f (true, π) + (1 - q) / F * ∑ π, f (false, π) := fun f => by
    simp [Fintype.sum_prod_type, μ, mul_sum]
  have μ0 : ∀ l, 0 ≤ μ l := fun l => div_nonneg (by split_ifs <;> assumption) F0.le
  have μ1 : ∑ l, μ l = 1 := by
    have := split fun _ => 1
    simp only [mul_one, sum_const, card_univ, nsmul_eq_mul] at this
    rw [this]; change q / F * F + (1 - q) / F * F = 1; field_simp; ring
  have half : ∀ i j, i ≠ j → ∑ l, μ l * (sg (u l i) * sg (u l j)) = 1 / 2 := by
    intro i j h
    have A := perm_two (fun a => sg (base k a)) (fun _ => sgs _) i j h
    have B := perm_two (fun a => sg (base (k + 1) a)) (fun _ => sgs _) i j h
    rw [s1] at A; rw [s2] at B
    rw [split]; simp only [u, if_true, Bool.false_eq_true, if_false]
    have c : (N:ℝ) * (N - 1) ≠ 0 := mul_ne_zero (by linarith) (by linarith)
    refine mul_left_cancel₀ c ?_
    have : (N:ℝ) * (N - 1) * (q / F * ∑ π : Perm (Fin N), sg (base k (π i)) * sg (base k (π j)) +
        (1 - q) / F * ∑ π : Perm (Fin N), sg (base (k + 1) (π i)) * sg (base (k + 1) (π j)))
        = q / F * (F * (((m:ℝ) + 1) ^ 2 - N)) + (1 - q) / F * (F * (((m:ℝ) - 1) ^ 2 - N)) := by
      rw [← A, ← B]; ring
    rw [this]; field_simp; linear_combination 2 * qe
  refine ⟨Ask (Fin N) × (Bool × Perm (Fin N)), inferInstance, lawWorld μ u μ0 μ1 half, fun i => ?_, fun σ t => ?_, fun σ i j a b => notes_uniform ..⟩
  · have A := perm_one (fun a => sg (base k a)) i
    have B := perm_one (fun a => sg (base (k + 1) a)) i
    rw [s1] at A; rw [s2] at B
    rw [S_lawWorld, split]; simp only [u, if_true, Bool.false_eq_true, if_false]
    have : (N:ℝ) * (4 * (q / F * ∑ π : Perm (Fin N), sg (base k (π i)) + (1 - q) / F * ∑ π : Perm (Fin N), sg (base (k + 1) (π i))))
        = 4 * (q / F * (F * ((m:ℝ) + 1)) + (1 - q) / F * (F * ((m:ℝ) - 1))) := by
      rw [← A, ← B]; ring
    rw [this]; field_simp; linear_combination 2 * qe
  · have c : (Fintype.card (Ask (Fin N)) : ℝ) = 2 ^ N := by simp [Ask]
    rw [← c]
    exact ⟨far_uniform μ u μ0 μ1 half σ t, far_uniform μ u μ0 μ1 half σ t, x_uniform μ u μ0 μ1 half σ t, p_uniform μ u μ0 μ1 half σ t⟩

/-- **Each value is the least of the bounds** `(N² + N - 2 + 2 k²) / (k N)`, `k` a positive whole number with `N - k` odd. -/
theorem attained_least (N : ℕ) (hN : 2 ≤ N) : ∃ (H : Type) (_ : Fintype H) (W : World (Fin N) H 0 0), ∀ i,
    IsLeast {b : ℝ | ∃ k : ℤ, 0 < k ∧ Odd ((N:ℤ) - k) ∧ b = ((N:ℝ) ^ 2 + N - 2 + 2 * (k:ℝ) ^ 2) / (k * N)} (S W i) := by
  obtain ⟨m, m0, od, H, iH, W, h, -⟩ := attained N hN
  have M0 : (0:ℝ) < m := by exact_mod_cast m0
  have N0 : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  refine ⟨H, iH, W, fun i => ⟨⟨m, by exact_mod_cast m0, ?_, ?_⟩, ?_⟩⟩
  · rw [Int.odd_iff]; omega
  · rw [Int.cast_natCast, ← h i]; field_simp
  · rintro b ⟨k, k0, ko, rfl⟩
    have K0 : (0:ℝ) < k := by exact_mod_cast k0
    have := parity_bound W univ k (by simpa using ko)
    have same : ∀ j, S W j = S W i := fun j => by
      have := (h j).trans (h i).symm
      exact mul_left_cancel₀ N0.ne' (mul_left_cancel₀ M0.ne' this)
    simp only [same, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul] at this
    rw [le_div_iff₀ (by positivity)]; linarith

/-- **No exact world with `N` pairs does better in total.** -/
theorem attained_max (N : ℕ) (hN : 2 ≤ N) : ∃ (H : Type) (_ : Fintype H) (W : World (Fin N) H 0 0), (∀ i j, S W i = S W j) ∧
    ∀ (H' : Type*) (_ : Fintype H') (W' : World (Fin N) H' 0 0), ∑ i, S W' i ≤ ∑ i, S W i := by
  obtain ⟨m, m0, od, H, iH, W, h, -⟩ := attained N hN
  have M0 : (0:ℝ) < m := by exact_mod_cast m0
  have N0 : (0:ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have same : ∀ i j, S W i = S W j := fun i j => mul_left_cancel₀ N0.ne' (mul_left_cancel₀ M0.ne' ((h i).trans (h j).symm))
  refine ⟨H, iH, W, same, fun H' _ W' => ?_⟩
  have b := parity_bound W' univ m (by rw [Int.odd_iff]; simp; omega)
  have i0 : Fin N := ⟨0, by omega⟩
  simp only [fun i => same i i0, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  refine le_of_mul_le_mul_left ?_ M0
  rw [h i0]; simp only [card_univ, Fintype.card_fin, Int.cast_natCast] at b; linarith
end Perm
end ManyPairCeiling

#print axioms ManyPairCeiling.attained
#print axioms ManyPairCeiling.attained_least
#print axioms ManyPairCeiling.attained_max
