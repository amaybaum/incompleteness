import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # An explicit store: Nisan's generator, with averages instead of bad shares -/
namespace Hash
open Finset

section Core
variable {E S : Type*} [Field E] [Fintype E] [DecidableEq E] [Fintype S] [DecidableEq S]

/-- the affine map with key `h = (a, b)` (`a = 0` allowed) -/
def hash (h : E × E) (z : E) : E := h.1 * z + h.2

omit [DecidableEq E] in
/-- two different places get independent, evenly spread values -/
theorem two_places (φ : E → ℚ) (z z' : E) (ne : z ≠ z') :
    ∑ h : E × E, φ (hash h z) * φ (hash h z') = (∑ u, φ u) ^ 2 := by
  have inj : Function.Injective fun h : E × E => (hash h z, hash h z') := by
    rintro ⟨a, b⟩ ⟨a', b'⟩ e
    simp only [hash, Prod.mk.injEq] at e
    have : (a - a') * (z - z') = 0 := by linear_combination e.1 - e.2
    rcases mul_eq_zero.1 this with h | h
    · have aa := sub_eq_zero.1 h; subst aa; rw [add_left_cancel e.1]
    · exact absurd (sub_eq_zero.1 h) ne
  have b : Function.Bijective fun h : E × E => (hash h z, hash h z') := Finite.injective_iff_bijective.1 inj
  rw [b.sum_comp (fun w : E × E => φ w.1 * φ w.2), Fintype.sum_prod_type, sq, Finset.sum_mul_sum]

omit [DecidableEq E] in
/-- one place gets evenly spread values -/
theorem one_place (φ : E → ℚ) (z : E) : ∑ h : E × E, φ (hash h z) = Fintype.card E * ∑ u, φ u := by
  rw [Fintype.sum_prod_type]
  simp only [hash]
  refine (Finset.sum_congr rfl fun a _ => Equiv.sum_comp (Equiv.addLeft (a * z)) φ).trans ?_
  rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

/-- **`hash_mix`.** For any sets `A`, `B`: the share of `z` in `A` with `a z + b` in `B` is the product of the two
shares, up to a second moment (mean over `a, b`) of at most `|A||B|/|E|³`, which is at most `1/|E|`. -/
theorem hash_mix (A B : Finset E) :
    ∑ h : E × E, (((A.filter fun z => hash h z ∈ B).card : ℚ) / Fintype.card E
      - (A.card : ℚ) / Fintype.card E * (B.card / Fintype.card E)) ^ 2 ≤ (A.card : ℚ) * B.card / Fintype.card E := by
  have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
  obtain ⟨φ, hφ⟩ : ∃ φ : E → ℚ, φ = fun u => (if u ∈ B then 1 else 0) - (B.card : ℚ) / Fintype.card E := ⟨_, rfl⟩
  have s1 : ∑ u : E, (if u ∈ B then (1 : ℚ) else 0) = B.card := by simp
  have s0 : ∑ u, φ u = 0 := by
    rw [hφ, Finset.sum_sub_distrib, s1, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_div_cancel₀ _ M.ne', sub_self]
  have s2 : ∑ u, φ u ^ 2 ≤ B.card := by
    have e : ∑ u, φ u ^ 2 = ∑ u, φ u * (if u ∈ B then (1 : ℚ) else 0) - (B.card : ℚ) / Fintype.card E * ∑ u, φ u := by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun u _ => by rw [hφ]; ring
    rw [e, s0, mul_zero, sub_zero, ← s1]
    refine Finset.sum_le_sum fun u _ => ?_
    have : 0 ≤ (B.card : ℚ) / Fintype.card E := by positivity
    rw [hφ]; dsimp only; split_ifs <;> linarith
  have x : ∀ h, ((A.filter fun z => hash h z ∈ B).card : ℚ) / Fintype.card E
      - (A.card : ℚ) / Fintype.card E * (B.card / Fintype.card E) = (∑ z ∈ A, φ (hash h z)) / Fintype.card E := by
    intro h
    rw [hφ, Finset.sum_sub_distrib, Finset.sum_boole, Finset.sum_const, nsmul_eq_mul]; ring
  simp only [x, div_pow]
  rw [← Finset.sum_div]
  have t : ∑ h : E × E, (∑ z ∈ A, φ (hash h z)) ^ 2 = A.card * (Fintype.card E * ∑ u, φ u ^ 2) := by
    simp only [sq, Finset.sum_mul_sum]
    rw [Finset.sum_comm]
    rw [Finset.sum_congr rfl fun z hz => (Finset.sum_comm.trans (Finset.sum_eq_single z
      (fun z' _ ne => by rw [two_places φ z z' ne.symm, s0]; norm_num) fun h => absurd hz h))]
    rw [Finset.sum_congr rfl fun z _ => one_place (fun u => φ u * φ u) z, Finset.sum_const, nsmul_eq_mul]
  rw [t, div_le_div_iff₀ (by positivity) M]
  have := mul_le_mul_of_nonneg_left s2 (by positivity : (0 : ℚ) ≤ A.card * Fintype.card E * Fintype.card E)
  nlinarith

/-- chance that `F` takes `p` to `q`, seed uniform -/
def mat (F : E → S → S) (p q : S) : ℚ := (univ.filter fun z => F z p = q).card / Fintype.card E

omit [DecidableEq E] [Fintype S] in
theorem mat_nonneg (F : E → S → S) (p q : S) : 0 ≤ mat F p q := by unfold mat; positivity

omit [DecidableEq E] in
theorem mat_sum (F : E → S → S) (p : S) : ∑ q, mat F p q = 1 := by
  have M : (Fintype.card E : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [mat]
  rw [← Finset.sum_div, ← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _),
    Finset.card_univ, div_self M]

/-- **One level.** First stretch reads `z`, second reads `a z + b`. On average over `(a, b)` the sum over `q` of the
differences to "both seeds fresh" is at most `δ`, if `|S|² ≤ δ² |E|`: only ONE factor `|S|`, for each start `p`. -/
theorem one_level (F G : E → S → S) (p : S) (δ : ℚ) (hδ : 0 ≤ δ) (big : (Fintype.card S : ℚ) ^ 2 ≤ δ ^ 2 * Fintype.card E) :
    ∑ h : E × E, ∑ q, |mat (fun z => G (hash h z) ∘ F z) p q - ∑ r, mat F p r * mat G r q|
      ≤ (Fintype.card E : ℚ) ^ 2 * δ := by
  have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
  let A : S → Finset E := fun r => univ.filter fun z => F z p = r
  let B : S → S → Finset E := fun r q => univ.filter fun z => G z r = q
  let Y : (E × E) × (S × S) → ℚ := fun i =>
    (((A i.2.1).filter fun z => hash i.1 z ∈ B i.2.1 i.2.2).card : ℚ) / Fintype.card E
      - ((A i.2.1).card : ℚ) / Fintype.card E * ((B i.2.1 i.2.2).card / Fintype.card E)
  have split : ∀ h q, mat (fun z => G (hash h z) ∘ F z) p q - ∑ r, mat F p r * mat G r q = ∑ r, Y (h, r, q) := by
    intro h q
    have first : mat (fun z => G (hash h z) ∘ F z) p q
        = ∑ r, (((A r).filter fun z => hash h z ∈ B r q).card : ℚ) / Fintype.card E := by
      rw [mat, ← Finset.sum_div, ← Nat.cast_sum]
      congr 2
      rw [Finset.card_eq_sum_card_fiberwise (f := fun z => F z p) (t := univ) fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _)]
      refine Finset.sum_congr rfl fun r _ => ?_
      congr 1; ext z
      simp only [A, B, Finset.mem_filter, Finset.mem_univ, true_and, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨h2, by rw [← h2]; exact h1⟩
      · rintro ⟨h1, h2⟩; exact ⟨by rw [h1]; exact h2, h1⟩
    simp only [Y]
    rw [Finset.sum_sub_distrib, ← first]; rfl
  have le : ∑ h : E × E, ∑ q, |mat (fun z => G (hash h z) ∘ F z) p q - ∑ r, mat F p r * mat G r q| ≤ ∑ i, |Y i| := by
    rw [Fintype.sum_prod_type (f := fun i => |Y i|)]
    refine Finset.sum_le_sum fun h _ => ?_
    rw [Fintype.sum_prod_type (f := fun i => |Y (h, i)|), Finset.sum_comm]
    refine Finset.sum_le_sum fun q _ => ?_
    rw [split]; exact Finset.abs_sum_le_sum_abs _ _
  have fibA : ∑ r, ((A r).card : ℚ) = Fintype.card E := by
    rw [← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _), Finset.card_univ]
  have fibB : ∀ r, ∑ q, ((B r q).card : ℚ) = Fintype.card E := fun r => by
    rw [← Nat.cast_sum, ← Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _), Finset.card_univ]
  have sq2 : ∑ i, |Y i| ^ 2 ≤ Fintype.card E := by
    simp only [sq_abs]
    rw [Fintype.sum_prod_type, Finset.sum_comm]
    calc _ ≤ ∑ i : S × S, ((A i.1).card : ℚ) * (B i.1 i.2).card / Fintype.card E :=
          Finset.sum_le_sum fun i _ => hash_mix (A i.1) (B i.1 i.2)
      _ = Fintype.card E := by
          rw [← Finset.sum_div, Fintype.sum_prod_type]
          simp only [← Finset.mul_sum, fibB]
          rw [← Finset.sum_mul, fibA, mul_div_assoc, div_self M.ne', mul_one]
  have cs := sq_sum_le_card_mul_sum_sq (s := (univ : Finset ((E × E) × (S × S)))) (f := fun i => |Y i|)
  rw [Finset.card_univ] at cs
  simp only [Fintype.card_prod, Nat.cast_mul] at cs
  refine le.trans ?_
  refine le_of_sq_le_sq ?_ (by positivity)
  calc _ ≤ ((Fintype.card E : ℚ) * Fintype.card E * (Fintype.card S * Fintype.card S)) * Fintype.card E :=
        cs.trans (mul_le_mul_of_nonneg_left sq2 (by positivity))
    _ = (Fintype.card E : ℚ) ^ 3 * (Fintype.card S : ℚ) ^ 2 := by ring
    _ ≤ (Fintype.card E : ℚ) ^ 3 * (δ ^ 2 * Fintype.card E) := mul_le_mul_of_nonneg_left big (by positivity)
    _ = _ := by ring

/-- the last key among `j + 1` summed first -/
theorem sum_last {X : Type*} [Fintype X] (j : ℕ) (φ : (Fin j → X) → X → ℚ) :
    ∑ h : Fin (j + 1) → X, φ (Fin.init h) (h (Fin.last j)) = ∑ h, ∑ x, φ h x := by
  rw [← Equiv.sum_comp (Fin.snocEquiv fun _ : Fin (j + 1) => X), Fintype.sum_prod_type, Finset.sum_comm]
  refine Finset.sum_congr rfl fun h _ => Finset.sum_congr rfl fun x _ => ?_
  have e : (Fin.snocEquiv fun _ : Fin (j + 1) => X) (x, h) = (Fin.snoc h x : Fin (j + 1) → X) := rfl
  rw [e, Fin.init_snoc, Fin.snoc_last]

/-- a stretch of `2^j` blocks from block `n` on, seed `z`; block `i` acts by `f i` -/
def stretch (f : ℕ → E → S → S) : (j : ℕ) → (Fin j → E × E) → ℕ → E → S → S
  | 0, _, n, z => f n z
  | j + 1, h, n, z => stretch f j (Fin.init h) (n + 2 ^ j) (hash (h (Fin.last j)) z) ∘ stretch f j (Fin.init h) n z

/-- the same with a fresh seed for every block -/
def free (f : ℕ → E → S → S) : ℕ → ℕ → S → S → ℚ
  | 0, n => mat (f n)
  | j + 1, n => fun p q => ∑ r, free f j n p r * free f j (n + 2 ^ j) r q

omit [DecidableEq E] in
theorem free_nonneg (f : ℕ → E → S → S) (j : ℕ) : ∀ n p q, 0 ≤ free f j n p q := by
  induction j with
  | zero => intro n p q; exact mat_nonneg _ _ _
  | succ j ih => intro n p q; exact Finset.sum_nonneg fun r _ => mul_nonneg (ih _ _ _) (ih _ _ _)

omit [DecidableEq E] in
theorem free_sum (f : ℕ → E → S → S) (j : ℕ) : ∀ n p, ∑ q, free f j n p q = 1 := by
  induction j with
  | zero => intro n p; exact mat_sum _ _
  | succ j ih =>
    intro n p
    simp only [free]
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, ih, mul_one]

/-- **All levels.** For ANY family `f` of maps and every start `p`: averaged over the keys of the `j` levels, the
difference to fresh seeds is at most `(2^j - 1) δ`, if `|S|² ≤ δ² |E|`. -/
theorem all_levels (f : ℕ → E → S → S) (δ : ℚ) (hδ : 0 ≤ δ) (big : (Fintype.card S : ℚ) ^ 2 ≤ δ ^ 2 * Fintype.card E)
    (j : ℕ) : ∀ n p, ∑ h : Fin j → E × E, ∑ q, |mat (stretch f j h n) p q - free f j n p q|
      ≤ ((Fintype.card E : ℚ) ^ 2) ^ j * ((2 ^ j - 1) * δ) := by
  induction j with
  | zero => intro n p; simp [stretch, free]
  | succ j ih =>
    intro n p
    have s := sum_last (X := E × E) j fun h x =>
      ∑ q, |mat (fun z => stretch f j h (n + 2 ^ j) (hash x z) ∘ stretch f j h n z) p q - free f (j + 1) n p q|
    refine (le_of_eq s).trans ?_
    have M : (0 : ℚ) < Fintype.card E := by exact_mod_cast Fintype.card_pos
    have each : ∀ h : Fin j → E × E, ∑ x : E × E,
        ∑ q, |mat (fun z => stretch f j h (n + 2 ^ j) (hash x z) ∘ stretch f j h n z) p q - free f (j + 1) n p q|
        ≤ (Fintype.card E : ℚ) ^ 2 * δ + (Fintype.card E : ℚ) ^ 2 *
          (∑ q, |mat (stretch f j h n) p q - free f j n p q|
            + ∑ r, free f j n p r * ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|) := by
      intro h
      have two : ∑ q, |∑ r, mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q - free f (j + 1) n p q|
          ≤ ∑ q, |mat (stretch f j h n) p q - free f j n p q|
            + ∑ r, free f j n p r * ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q| := by
        calc _ ≤ ∑ q, ∑ r, (|mat (stretch f j h n) p r - free f j n p r| * mat (stretch f j h (n + 2 ^ j)) r q
                + free f j n p r * |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|) := by
              refine Finset.sum_le_sum fun q _ => ?_
              rw [free, ← Finset.sum_sub_distrib]
              refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun r _ => ?_)
              rw [show mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q
                  - free f j n p r * free f j (n + 2 ^ j) r q
                  = (mat (stretch f j h n) p r - free f j n p r) * mat (stretch f j h (n + 2 ^ j)) r q
                  + free f j n p r * (mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q) by ring]
              refine (abs_add_le _ _).trans (le_of_eq ?_)
              rw [abs_mul, abs_mul, abs_of_nonneg (mat_nonneg _ _ _), abs_of_nonneg (free_nonneg _ _ _ _ _)]
          _ = _ := by
              rw [Finset.sum_comm]
              simp only [Finset.sum_add_distrib, ← Finset.mul_sum, mat_sum, mul_one]
      calc _ ≤ ∑ x : E × E, (∑ q, |mat (fun z => stretch f j h (n + 2 ^ j) (hash x z) ∘ stretch f j h n z) p q
                - ∑ r, mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q|
              + ∑ q, |∑ r, mat (stretch f j h n) p r * mat (stretch f j h (n + 2 ^ j)) r q - free f (j + 1) n p q|) := by
            refine Finset.sum_le_sum fun x _ => ?_
            rw [← Finset.sum_add_distrib]
            exact Finset.sum_le_sum fun q _ => abs_sub_le _ _ _
        _ ≤ _ := by
            rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Fintype.card_prod, Nat.cast_mul, ← sq]
            exact add_le_add (one_level _ _ p δ hδ big) (mul_le_mul_of_nonneg_left two (by positivity))
    refine (Finset.sum_le_sum fun h _ => each h).trans ?_
    have comm : ∑ h : Fin j → E × E, ∑ r, free f j n p r *
          ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|
        = ∑ r, free f j n p r * ∑ h : Fin j → E × E,
          ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q| := by
      rw [Finset.sum_comm]; simp only [← Finset.mul_sum]
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Finset.mul_sum, Finset.sum_add_distrib,
      comm]
    have c : ((Fintype.card (Fin j → E × E) : ℕ) : ℚ) = ((Fintype.card E : ℚ) ^ 2) ^ j := by
      rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_prod]; push_cast; ring
    have second : ∑ r, free f j n p r * ∑ h : Fin j → E × E,
        ∑ q, |mat (stretch f j h (n + 2 ^ j)) r q - free f j (n + 2 ^ j) r q|
        ≤ ((Fintype.card E : ℚ) ^ 2) ^ j * ((2 ^ j - 1) * δ) := by
      refine (Finset.sum_le_sum fun r _ => mul_le_mul_of_nonneg_left (ih (n + 2 ^ j) r) (free_nonneg _ _ _ _ _)).trans ?_
      rw [← Finset.sum_mul, free_sum, one_mul]
    rw [c]
    have := mul_le_mul_of_nonneg_left (add_le_add (ih n p) second) (by positivity : (0 : ℚ) ≤ (Fintype.card E : ℚ) ^ 2)
    refine (add_le_add_right this _).trans (le_of_eq ?_)
    ring

end Core
end Hash
