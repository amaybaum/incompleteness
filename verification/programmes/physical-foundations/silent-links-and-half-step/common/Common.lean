import Mathlib
open Finset Matrix

/-! ## One arrow from silence: S > 2 forces that asking one question disturbs the other -/
def sg (b : Bool) : ℝ := if b then -1 else 1

/-- `N x a b c`: chance of A's answer `a` to `x` and of B's notes `b` (question 0) and then `c` (question 1, asked second).
B's two notes are silent. `e x`: correlation of A's answer with question 1 asked ALONE.
Then S - 2 is at most the disturbance of question 1 by question 0. No law, state space or reversibility is assumed. -/
theorem kick (N : Bool → Bool → Bool → Bool → ℝ) (pos : ∀ x a b c, 0 ≤ N x a b c)
    (one : ∑ a, ∑ b, ∑ c, N false a b c = 1)
    (silent : ∀ b c, ∑ a, N false a b c = ∑ a, N true a b c) (e : Bool → ℝ) :
    let E0 := fun x => ∑ a, ∑ b, ∑ c, sg a * sg b * N x a b c
    let E1 := fun x => ∑ a, ∑ b, ∑ c, sg a * sg c * N x a b c
    E0 false + e false + E0 true - e true ≤ 2 + |e false - E1 false| + |e true - E1 true| := by
  intro E0 E1
  have h1 := le_abs_self (e false - E1 false)
  have h2 := neg_abs_le (e true - E1 true)
  have key : E0 false + E1 false + E0 true - E1 true ≤ 2 := by
    have s1 := silent false false; have s2 := silent false true
    have s3 := silent true false; have s4 := silent true true
    simp only [E0, E1, sg, Fintype.sum_bool] at *
    have p := pos
    simp only [Bool.forall_bool] at p
    norm_num at *
    linarith [p.1.1.1.1, p.1.1.1.2, p.1.1.2.1, p.1.1.2.2, p.1.2.1.1, p.1.2.1.2, p.1.2.2.1, p.1.2.2.2,
      p.2.1.1.1, p.2.1.1.2, p.2.1.2.1, p.2.1.2.2, p.2.2.1.1, p.2.2.1.2, p.2.2.2.1, p.2.2.2.2]
  linarith

/-! ## Capacity from a common white mixture; no word about links, signs or half-steps -/
/-- If every preparation is at most `n` times one common mixture, a test names at most `n` of them (graded form). -/
theorem white_capacity {I R : Type*} [Fintype I] [Fintype R] [DecidableEq I] (P : I → R → ℝ) (μ : R → ℝ) (n : ℝ)
    (one : ∑ r, μ r = 1) (le : ∀ i r, P i r ≤ n * μ r) (guess : R → I) :
    ∑ i, ∑ r, (if guess r = i then P i r else 0) ≤ n := by
  rw [sum_comm]
  calc ∑ r, ∑ i, (if guess r = i then P i r else 0) = ∑ r, P (guess r) r := by simp
    _ ≤ ∑ r, n * μ r := sum_le_sum fun r _ => le _ r
    _ = n := by rw [← mul_sum, one, mul_one]

/-- `Told P`: one test names the preparation with certainty. It depends on which records can occur, not on how often. -/
def Told {I R : Type*} (P : I → R → ℝ) : Prop := ∃ guess : R → I, ∀ i r, P i r ≠ 0 → guess r = i
theorem uneven_same {I R : Type*} (P Q : I → R → ℝ) (h : ∀ i r, P i r = 0 ↔ Q i r = 0) : Told P ↔ Told Q := by
  simp only [Told, ne_eq, h]

/-! ## Silence of the pair law for EVERY relation T: no sign, no half-step, no determinant enters -/
/-- A asks `n` on her half with an uneven digit (chance 1/2+e). Chance of B's + for direction `m`. -/
theorem far_question (T : Matrix (Fin 3) (Fin 3) ℝ) (n m : Fin 3 → ℝ) (e : ℝ) :
    (1/2 + e) * ((1 + m ⬝ᵥ (T *ᵥ n)) / 2) + (1/2 - e) * ((1 + m ⬝ᵥ (T *ᵥ (-n))) / 2) = 1/2 + e * (m ⬝ᵥ (T *ᵥ n)) := by
  rw [mulVec_neg, dotProduct_neg]; ring
/-- A compares her half with a carrier in direction `d`; the four relations add up to zero. -/
theorem far_comparison (T : Matrix (Fin 3) (Fin 3) ℝ) (K : Fin 4 → Matrix (Fin 3) (Fin 3) ℝ) (z : ∑ v, K v = 0) (d m : Fin 3 → ℝ) :
    ∑ v, (1/4 : ℝ) * ((1 + m ⬝ᵥ ((T * K v) *ᵥ d)) / 2) = 1/2 := by
  have : ∑ v, m ⬝ᵥ ((T * K v) *ᵥ d) = 0 := by
    rw [← dotProduct_sum, ← sum_mulVec, ← mul_sum, z]; simp
  simp only [mul_div_assoc', ← sum_div, ← mul_sum, sum_add_distrib, this]; norm_num

/-! ## Signed exchanges of three axes: (permutation, sign of each row) -/
abbrev G := Equiv.Perm (Fin 3) × (Fin 3 → Bool)
def ent (g : G) (i j : Fin 3) : ℤ := if g.1 i = j then (if g.2 i then -1 else 1) else 0
def gmul (g h : G) : G := (g.1.trans h.1, fun i => xor (g.2 i) (h.2 (g.1 i)))
/-- four times the chance that a pair linked by `g` is found linked by `h` -/
def ch (g h : G) : ℤ := 1 + ∑ i, ∑ j, ent g i j * ent h i j
def par (g : G) : Bool := xor (xor (g.2 0) (g.2 1)) (g.2 2)
def odd (g : G) : Bool := decide (Equiv.Perm.sign g.1 = -1)
def toy (g : G) : Bool := !par g                        -- product of the three signs is +
def quant (g : G) : Bool := xor (par g) (odd g)         -- determinant -1
def H : G := (Equiv.swap 0 2, ![true, false, false])     -- half-step: order x,y,z
def M : G := (Equiv.swap 0 2, ![false, false, false])
def full : G := (1, ![true, true, true])

theorem mul_ok : ∀ g h : G, ∀ i j, ent (gmul g h) i j = ∑ k, ent g i k * ent h k j := by decide +kernel
/-- both lists of relations have chances that are never negative -/
theorem both_positive : (∀ g h : G, toy g → toy h → 0 ≤ ch g h) ∧ (∀ g h : G, quant g → quant h → 0 ≤ ch g h) := by decide +kernel
/-- the half-step keeps the quantum list, the mirror keeps the toy list -/
theorem kept : (∀ g : G, quant g → quant (gmul H g)) ∧ (∀ g : G, toy g → toy (gmul M g)) := by decide +kernel
/-- exchanged, each spoils the other list at once -/
theorem spoilt : (∃ g h : G, toy g ∧ toy h ∧ ch (gmul H g) h < 0) ∧ (∃ g h : G, quant g ∧ quant h ∧ ch (gmul M g) h < 0) := by decide +kernel
/-- signs of the lines XX,ZZ,YY and ZX,XZ,YY: equal in the toy list, opposite in the quantum list -/
theorem line_signs : (∀ g : G, toy g → (g.1 = 1 ∨ g.1 = Equiv.swap 0 2) → par g = false) ∧
    (∀ g : G, quant g → (g.1 = 1 → par g = true) ∧ (g.1 = Equiv.swap 0 2 → par g = false)) := by decide +kernel
/-- Any list of relations closed under half-step, mirror and double turns has a negative chance: H and M cannot both act
where a complete comparison names the relation and there is no further mark. -/
theorem not_both (L : G → Prop) (hH : ∀ g, L g → L (gmul H g)) (hM : ∀ g, L g → L (gmul M g))
    (hV : ∀ v g : G, v.1 = 1 → par v = false → L g → L (gmul v g)) (pos : ∀ g h, L g → L h → 0 ≤ ch g h) : ∀ g, ¬ L g := by
  intro g hg
  have k := pos _ _ (hV (1, ![true, true, false]) _ (by decide) (by decide) (hH _ (hM g hg))) hg
  have : ∀ g : G, ch (gmul (1, ![true, true, false]) (gmul H (gmul M g))) g < 0 ∨ ch (gmul (1, ![false, true, true]) (gmul H (gmul M g))) g < 0 := by decide +kernel
  have k2 := pos _ _ (hV (1, ![false, true, true]) _ (by decide) (by decide) (hH _ (hM g hg))) hg
  rcases this g with h | h <;> omega

#print axioms kick
#print axioms white_capacity
#print axioms uneven_same
#print axioms far_question
#print axioms far_comparison
#print axioms mul_ok
#print axioms both_positive
#print axioms kept
#print axioms spoilt
#print axioms line_signs
#print axioms not_both
