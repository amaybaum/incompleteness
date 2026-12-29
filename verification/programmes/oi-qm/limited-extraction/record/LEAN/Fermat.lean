import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-! # Computing with facts gives the gentle contact (S2/BOTH-NO.md, Theorem N2)

Cells `(x, p)`: the fact cell `B`, the target `C`, scratch cells `S 0, S 1, ...`. -/
namespace Fermat

inductive Cell
  | B
  | C
  | S (n : ℕ)
  deriving DecidableEq

open Cell

variable {R : Type*} [CommRing R]

/-- a state: the `x` and the `p` of every cell -/
abbrev State (R : Type*) := (Cell → R) × (Cell → R)

/-- **write**: `x_j += x_i`, with its kick `p_i -= p_j` -/
def write (i j : Cell) (h : i ≠ j) : Equiv.Perm (State R) where
  toFun z := (fun k => z.1 k + if k = j then z.1 i else 0, fun k => z.2 k - if k = i then z.2 j else 0)
  invFun z := (fun k => z.1 k - if k = j then z.1 i else 0, fun k => z.2 k + if k = i then z.2 j else 0)
  left_inv z := by ext k <;> by_cases hk : k = i <;> by_cases hj : k = j <;> simp_all [Ne.symm h]
  right_inv z := by ext k <;> by_cases hk : k = i <;> by_cases hj : k = j <;> simp_all [Ne.symm h]

/-- **product**: `x_c += x_a x_b`, with its kicks `p_a -= x_b p_c`, `p_b -= x_a p_c` -/
def prod (a b c : Cell) (ha : a ≠ c) (hb : b ≠ c) : Equiv.Perm (State R) where
  toFun z := (fun k => z.1 k + if k = c then z.1 a * z.1 b else 0,
    fun k => z.2 k - (if k = a then z.1 b * z.2 c else 0) - if k = b then z.1 a * z.2 c else 0)
  invFun z := (fun k => z.1 k - if k = c then z.1 a * z.1 b else 0,
    fun k => z.2 k + (if k = a then z.1 b * z.2 c else 0) + if k = b then z.1 a * z.2 c else 0)
  left_inv z := by
    ext k
    · simp [ha, hb]
    · simp only [if_neg ha, if_neg hb, if_neg (Ne.symm ha), if_neg (Ne.symm hb), add_zero, sub_zero]; ring
  right_inv z := by
    ext k
    · simp [ha, hb]
    · simp only [if_neg ha, if_neg hb, if_neg (Ne.symm ha), if_neg (Ne.symm hb), add_zero, sub_zero]; ring

/-- fill the scratch cells: `S 0 += b`, `S 1 += b * S 0`, ..., `S n += b * S (n-1)` -/
def fill : ℕ → Equiv.Perm (State R)
  | 0 => write B (S 0) (by simp)
  | n + 1 => prod B (S n) (S (n + 1)) (by simp) (by simp) * fill n

/-- the word: fill, one product into `C`, un-fill -/
def word (n : ℕ) : Equiv.Perm (State R) :=
  (fill n)⁻¹ * (prod B (S n) C (by simp) (by simp) * fill n)

/-- what filling does to the cells that matter, if the scratch starts at 0 -/
theorem fill_facts (n : ℕ) (z : State R) (h0 : ∀ j, z.1 (S j) = 0) :
    (fill n z).1 B = z.1 B ∧ (∀ j ≤ n, (fill n z).1 (S j) = z.1 B ^ (j + 1)) ∧
    (∀ j > n, (fill n z).1 (S j) = 0) ∧ (fill n z).2 C = z.2 C := by
  induction n with
  | zero =>
    refine ⟨by simp [fill, write], fun j hj => ?_, fun j hj => ?_, by simp [fill, write]⟩
    · obtain rfl : j = 0 := by omega
      simp [fill, write, h0]
    · have : j ≠ 0 := by omega
      simp [fill, write, h0, this]
  | succ n ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    have e : fill (n + 1) z = prod B (S n) (S (n + 1)) (by simp) (by simp) (fill n z) := rfl
    rw [e]
    refine ⟨by simp [prod, h1], fun j hj => ?_, fun j hj => ?_, by simp [prod, h4]⟩
    · by_cases hj' : j = n + 1
      · subst hj'
        simp only [prod, Equiv.coe_fn_mk, if_true, h1, h2 n le_rfl, h3 (n + 1) (by omega)]
        ring
      · have := h2 j (by omega)
        simp [prod, hj', this]
    · have a : j ≠ n + 1 := by omega
      simp [prod, a, h3 j (by omega)]

/-- a state with `e` added to `x_C` and `δ` added to the `p`s -/
def nudge (e : R) (δ : Cell → R) (z : State R) : State R :=
  (fun k => z.1 k + if k = C then e else 0, fun k => z.2 k + δ k)

/-- how a kick `δ (S n)` on the last scratch cell runs back through the un-filling -/
def spread (n : ℕ) (b g : R) : Cell → R
  | B => (n + 1) * b ^ n * g
  | C => 0
  | S j => if j < n then b ^ (n - j) * g else 0

theorem unfill_nudge (n : ℕ) (e : R) (δ : Cell → R) (z : State R)
    (hz : ∀ j ≤ n, z.1 (S j) = z.1 B ^ (j + 1)) (hδ : ∀ j < n, δ (S j) = 0) :
    (fill n)⁻¹ (nudge e δ z)
      = nudge e (fun k => δ k + spread n (z.1 B) (δ (S n)) k) ((fill n)⁻¹ z) := by
  induction n generalizing δ z with
  | zero =>
    change (write B (S 0) _).symm _ = nudge _ _ ((write B (S 0) _).symm z)
    ext k <;> rcases k with _ | _ | j <;> simp [write, nudge, spread] <;> ring
  | succ n ih =>
    have e1 : ∀ y : State R, (fill (n + 1))⁻¹ y
        = (fill n)⁻¹ ((prod B (S n) (S (n + 1)) (by simp) (by simp)).symm y) := fun y => by
      rw [fill, mul_inv_rev]; rfl
    rw [e1, e1]
    set z' := (prod B (S n) (S (n + 1)) (by simp) (by simp)).symm z with hz'
    have zB : z'.1 B = z.1 B := by simp [hz', prod]
    have zS : ∀ j ≤ n, z'.1 (S j) = z'.1 B ^ (j + 1) := by
      intro j hj
      have : j ≠ n + 1 := by omega
      rw [zB, ← hz j (by omega)]
      simp [hz', prod, this]
    let δ' : Cell → R := fun k => δ k + (if k = B then z.1 B ^ (n + 1) * δ (S (n + 1)) else 0)
      + if k = S n then z.1 B * δ (S (n + 1)) else 0
    have s1 : (prod B (S n) (S (n + 1)) (by simp) (by simp)).symm (nudge e δ z) = nudge e δ' z' := by
      ext k
      · rcases k with _ | _ | j <;> simp [prod, nudge, hz']
      · rcases k with _ | _ | j
        · simp [prod, nudge, hz', δ', hz n (by omega)]; ring
        · simp [prod, nudge, hz', δ']
        · by_cases hj : j = n
          · subst hj; simp [prod, nudge, hz', δ']; ring
          · simp [prod, nudge, hz', δ', hj]
    rw [s1, ih δ' z' zS fun j hj => by
      have : j ≠ n := by omega
      simp [δ', hδ j (by omega), this]]
    congr 1
    funext k
    have dn : δ' (S n) = z.1 B * δ (S (n + 1)) := by simp [δ', hδ n (by omega)]
    rw [dn, zB]
    rcases k with _ | _ | j
    · simp [δ', spread]; ring
    · simp [δ', spread]
    · by_cases hj : j = n
      · subst hj; simp [δ', spread]
      · by_cases hj' : j < n
        · have a : j < n + 1 := by omega
          have b : n + 1 - j = (n - j) + 1 := by omega
          simp only [δ', spread, hj, hj', a, if_true, b, S.injEq, if_false, reduceCtorEq, add_zero, pow_succ]
          ring
        · have a : ¬ j < n + 1 := by omega
          simp [δ', spread, hj, hj', a]

/-- **The word, over any commutative ring.** Start with all scratch `x` equal to 0, everything else
arbitrary (all `p` unknown, for instance). The word of `2 n + 3` contacts adds `b ^ (n + 2)` to `x_C`
and changes no other `x`: the scratch is back at 0. `p_C` is unchanged, and `p_B` is kicked by the
derivative, `- (n + 2) b ^ (n + 1) p_C`. Scratch `p`s are kicked. -/
theorem word_facts (n : ℕ) (z : State R) (h0 : ∀ j, z.1 (S j) = 0) :
    (word n z).1 = (fun k => z.1 k + if k = C then z.1 B ^ (n + 2) else 0) ∧
    (word n z).2 B = z.2 B - (n + 2) * z.1 B ^ (n + 1) * z.2 C ∧
    (word n z).2 C = z.2 C ∧
    ∀ j, (word n z).2 (S j) = z.2 (S j) - if j ≤ n then z.1 B ^ (n + 1 - j) * z.2 C else 0 := by
  obtain ⟨h1, h2, -, h4⟩ := fill_facts n z h0
  let δ : Cell → R := fun k => (if k = B then -(z.1 B ^ (n + 1) * z.2 C) else 0)
    + if k = S n then -(z.1 B * z.2 C) else 0
  have m : prod B (S n) C (by simp) (by simp) (fill n z) = nudge (z.1 B ^ (n + 2)) δ (fill n z) := by
    ext k
    · rcases k with _ | _ | j <;> simp [prod, nudge, h1, h2 n le_rfl]; ring
    · rcases k with _ | _ | j
      · simp [prod, nudge, δ, h2 n le_rfl, h4]; ring
      · simp [prod, nudge, δ]
      · by_cases hj : j = n
        · subst hj; simp [prod, nudge, δ, h1, h4]; ring
        · simp [prod, nudge, δ, hj]
  have w : word n z = nudge (z.1 B ^ (n + 2))
      (fun k => δ k + spread n (z.1 B) (-(z.1 B * z.2 C)) k) z := by
    change (fill n)⁻¹ (prod B (S n) C (by simp) (by simp) (fill n z)) = _
    rw [m, unfill_nudge n _ δ _ (fun j hj => by rw [h2 j hj, h1]) fun j hj => by
      have : j ≠ n := by omega
      simp [δ, this], show (fill n)⁻¹ (fill n z) = z from (fill n).symm_apply_apply z, h1]
    simp [δ]
  rw [w]
  refine ⟨rfl, ?_, by simp [nudge, δ, spread], fun j => ?_⟩
  · simp [nudge, δ, spread]; ring
  · by_cases hj : j = n
    · subst hj; simp [nudge, δ, spread]; ring
    · by_cases hj' : j < n
      · have a : j ≤ n := by omega
        have b : n + 1 - j = (n - j) + 1 := by omega
        simp [nudge, δ, spread, hj, hj', a, b, pow_succ]; ring
      · have a : ¬ j ≤ n := by omega
        simp [nudge, δ, spread, hj, hj', a]

/-- **Theorem N2, every prime `q`.** With `2 q - 1` contacts (going back counted as one each):
`x_C += x_B`; every other `x` as before, scratch at 0 again; neither `p_B` nor `p_C` changed. So the
fact in `B` is copied and `B` feels nothing, although nobody knows any `p`. -/
theorem gentle_copy (q : ℕ) [Fact q.Prime] (z : State (ZMod q)) (h0 : ∀ j, z.1 (S j) = 0) :
    (word (q - 2) z).1 = (fun k => z.1 k + if k = C then z.1 B else 0) ∧
    (word (q - 2) z).2 B = z.2 B ∧ (word (q - 2) z).2 C = z.2 C := by
  have two : 2 ≤ q := (Fact.out : q.Prime).two_le
  obtain ⟨h1, h2, h3, -⟩ := word_facts (q - 2) z h0
  have e : q - 2 + 2 = q := by omega
  refine ⟨?_, ?_, h3⟩
  · rw [h1, e, ZMod.pow_card]
  · rw [h2]
    have : ((q - 2 : ℕ) : ZMod q) + 2 = 0 := by
      have := congrArg (Nat.cast : ℕ → ZMod q) e
      push_cast at this
      rw [this, ZMod.natCast_self]
    rw [this]; ring

/-- **Going back is a succession of the same contacts**: over `ZMod q` each contact done `q` times is
nothing, so its undoing is the contact done `q - 1` times more. -/
theorem contacts_return (q : ℕ) :
    (∀ (i j : Cell) (h : i ≠ j), (write i j h : Equiv.Perm (State (ZMod q))) ^ q = 1) ∧
    ∀ (a b c : Cell) (ha : a ≠ c) (hb : b ≠ c),
      (prod a b c ha hb : Equiv.Perm (State (ZMod q))) ^ q = 1 := by
  constructor
  · intro i j h
    have run : ∀ (m : ℕ) (z : State (ZMod q)), ((write i j h) ^ m) z
        = (fun k => z.1 k + if k = j then m * z.1 i else 0,
           fun k => z.2 k - if k = i then m * z.2 j else 0) := by
      intro m z
      induction m with
      | zero => simp
      | succ m ih =>
        rw [pow_succ', Equiv.Perm.mul_apply, ih]
        ext k
        · by_cases hk : k = j <;> simp [write, h, hk]; ring
        · by_cases hk : k = i <;> simp [write, Ne.symm h, hk]; ring
    ext z : 1
    rw [run]; simp
  · intro a b c ha hb
    have run : ∀ (m : ℕ) (z : State (ZMod q)), ((prod a b c ha hb) ^ m) z
        = (fun k => z.1 k + if k = c then m * (z.1 a * z.1 b) else 0,
           fun k => z.2 k - (if k = a then m * (z.1 b * z.2 c) else 0)
            - if k = b then m * (z.1 a * z.2 c) else 0) := by
      intro m z
      induction m with
      | zero => simp
      | succ m ih =>
        rw [pow_succ', Equiv.Perm.mul_apply, ih]
        ext k
        · by_cases hk : k = c <;> simp [prod, ha, hb, hk]; ring
        · simp only [prod, Equiv.coe_fn_mk, if_neg ha, if_neg hb, if_neg (Ne.symm ha),
            if_neg (Ne.symm hb), add_zero, sub_zero]
          split_ifs <;> push_cast <;> ring
    ext z : 1
    rw [run]; simp

/-- Control: the exponent matters. One product more, `x_C += b ^ (q + 1)`, kicks `p_B` by `- b p_C`,
like any plain reading (`write B C` kicks it by `- p_C`). -/
theorem control_kicks (q : ℕ) [Fact q.Prime] (z : State (ZMod q)) (h0 : ∀ j, z.1 (S j) = 0) :
    (word (q - 1) z).2 B = z.2 B - z.1 B * z.2 C ∧
    (write B C (by simp) z).2 B = z.2 B - z.2 C := by
  have two : 2 ≤ q := (Fact.out : q.Prime).two_le
  refine ⟨?_, by simp [write]⟩
  have e : q - 1 + 1 = q := by omega
  rw [(word_facts (q - 1) z h0).2.1, e, ZMod.pow_card]
  have : ((q - 1 : ℕ) : ZMod q) + 1 = 0 := by
    have := congrArg (Nat.cast : ℕ → ZMod q) e
    push_cast at this
    rw [this, ZMod.natCast_self]
  linear_combination (-(z.1 B * z.2 C)) * this

end Fermat

#print axioms Fermat.word_facts
#print axioms Fermat.gentle_copy
#print axioms Fermat.contacts_return
#print axioms Fermat.control_kicks
