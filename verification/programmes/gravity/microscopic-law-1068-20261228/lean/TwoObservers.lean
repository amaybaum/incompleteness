import BasicRuleIndependence

/-!
# Two observers who record for ever: exact independence (basic rule, even count)

* `relation_splits` : the algebraic core. Spacetime `ι → ℤ` with at least three axes, coefficients in any
  abelian group, the operator `P G x = ∑ σ_j (G (x + e_j) + G (x - e_j))` with signs `σ_j = ±1`. If
  `P G = f₁ + f₂` with finite supports, and `f₁`, `f₂` live over two squares of `W × W` points in the plane
  of two axes, at offset at least `7 W`, then already `f₁ = P G₁` (so `f₂ = P (G - G₁)`).
* `values_independent` : the values of a run on two finite sets of spacetime points, each over such a
  square (any two of the `d + 1` axes, the tick axis included, `d ≥ 2`), are independent.
* `two_records` : the main case. Two regions of width `W` along two spatial axes, at offset at least
  `7 W` along one of them: the records during any two finite sets of ticks are independent.

The proof differs from the paper version after its step 2: one path of non-zero places replaces the two
later steps, and the constant is 7 instead of 6.

What is NOT stated: nothing for three or more observers, for other starting distributions, for the rounded
rule; the constant isn't claimed to be the best one; infinitely many ticks at once aren't treated as one
random variable (every finite set of ticks is covered, with the same distance).
-/

open Finset MeasureTheory ProbabilityTheory

namespace TwoObservers

/-! ### The algebraic core -/

section core
variable {V R κ : Type*} [AddCommGroup V] [AddCommGroup R] [Fintype κ] {st : κ → V} {η : κ → ℤ}

/-- The operator with steps `st` and signs `η`. -/
def P (st : κ → V) (η : κ → ℤ) (G : V → R) (x : V) : R := ∑ l, η l • G (x + st l)

/-- `A` is the coordinate along the axis with the steps `p` (up) and `m` (down). -/
structure Axis (st : κ → V) (A : V →+ ℤ) (p m : κ) : Prop where
  up : A (st p) = 1
  down : A (st m) = -1
  opp : st m = -st p
  rest : ∀ l, l ≠ p → l ≠ m → A (st l) = 0

/-- `A` doesn't see the steps `r`, `s`. -/
def Blind (st : κ → V) (A : V →+ ℤ) (r s : κ) : Prop := A (st r) = 0 ∧ A (st s) = 0

variable {A B C : V →+ ℤ} {p m q n r s : κ} {G : V → R}

omit [Fintype κ] in
lemma Axis.neg (h : Axis st A p m) : Axis st (-A) m p where
  up := by rw [AddMonoidHom.neg_apply, h.down]; rfl
  down := by rw [AddMonoidHom.neg_apply, h.up]
  opp := by rw [h.opp, neg_neg]
  rest l h1 h2 := by rw [AddMonoidHom.neg_apply, h.rest l h2 h1]; rfl

omit [Fintype κ] in
lemma Blind.neg (h : Blind st A r s) : Blind st (-A) r s := by
  constructor
  · rw [AddMonoidHom.neg_apply, h.1]; rfl
  · rw [AddMonoidHom.neg_apply, h.2]; rfl

omit [Fintype κ] in
lemma Blind.swap (h : Blind st A r s) : Blind st A s r := ⟨h.2, h.1⟩

omit [Fintype κ] in
lemma Axis.vals (h : Axis st A p m) (l : κ) :
    (l = p ∧ A (st l) = 1) ∨ (l = m ∧ A (st l) = -1) ∨ (l ≠ p ∧ l ≠ m ∧ A (st l) = 0) := by
  by_cases h1 : l = p
  · exact Or.inl ⟨h1, h1 ▸ h.up⟩
  · by_cases h2 : l = m
    · exact Or.inr (Or.inl ⟨h2, h2 ▸ h.down⟩)
    · exact Or.inr (Or.inr ⟨h1, h2, h.rest l h1 h2⟩)

lemma single_term (hη : ∀ l, η l = 1 ∨ η l = -1) {z : V} (j : κ)
    (h : ∀ l, l ≠ j → G (z + st l) = 0) (hz : P st η G z = 0) : G (z + st j) = 0 := by
  unfold P at hz
  rw [Finset.sum_eq_single j (fun l _ hl => by rw [h l hl, smul_zero]) (by simp)] at hz
  rcases hη j with e | e <;> simpa [e] using hz

/-- **Strip.** A bound for `α A + β B` on the source improves by `β` on the solution. -/
lemma strip (hη : ∀ l, η l = 1 ∨ η l = -1) (hA : Axis st A p m) (hB : Axis st B q n)
    (hAB : Blind st A q n) (hBA : Blind st B p m) {α β M : ℤ} (h1 : -β ≤ α) (h2 : α ≤ β) (h3 : 0 < β)
    (hfin : {x | G x ≠ 0}.Finite) (hM : ∀ x, P st η G x ≠ 0 → α * A x + β * B x ≤ M) (x : V)
    (hx : G x ≠ 0) : α * A x + β * B x + β ≤ M := by
  obtain ⟨y, hy, hmax⟩ := Set.exists_max_image _
    (fun x => toLex (α * A x + β * B x, B x)) hfin ⟨x, hx⟩
  have hle : ∀ z, G z ≠ 0 → α * A z + β * B z < α * A y + β * B y ∨
      α * A z + β * B z = α * A y + β * B y ∧ B z ≤ B y := fun z hz =>
    Prod.Lex.toLex_le_toLex.1 (hmax z hz)
  have h4 : α * A y + β * B y + β ≤ M := by
    have h := hM (y + st q) (fun h0 => hy (by
      have := single_term hη n (z := y + st q) (fun l hl => by
        by_contra hne
        have h := hle _ hne
        rw [map_add, map_add, map_add, map_add, hAB.1, hB.up] at h
        rcases hA.vals l with ⟨rfl, e⟩ | ⟨rfl, e⟩ | ⟨h5, h6, e⟩
        · rw [e, hBA.1] at h; rcases h with h | ⟨h, h'⟩ <;> linarith
        · rw [e, hBA.2] at h; rcases h with h | ⟨h, h'⟩ <;> linarith
        · rw [e] at h
          rcases hB.vals l with ⟨rfl, e'⟩ | ⟨h7, -⟩ | ⟨-, -, e'⟩
          · rw [e'] at h; rcases h with h | ⟨h, h'⟩ <;> linarith
          · exact hl h7
          · rw [e'] at h; rcases h with h | ⟨h, h'⟩ <;> linarith) h0
      rwa [hB.opp, add_neg_cancel_right] at this))
    rw [map_add, map_add, hAB.1, hB.up] at h
    linarith
  rcases hle x hx with h | ⟨h, -⟩ <;> linarith

/-- **Path.** `A` is used as time. Where there is no source, a non-zero place with the largest `C` moves
on by one step up in `C` per layer, and stays non-zero. -/
lemma path (hη : ∀ l, η l = 1 ∨ η l = -1) (hA : Axis st A p m) (hC : Axis st C r s)
    (hAC : Blind st A r s) (hCA : Blind st C p m) {a : ℤ} {N : ℕ}
    (hz : ∀ x, a ≤ A x → A x < a + N → P st η G x = 0) {x₀ : V} (hx₀ : G x₀ ≠ 0) (ha : A x₀ = a)
    (hmax : ∀ x, G x ≠ 0 → (A x = a ∨ A x = a - 1) → C x ≤ C x₀) (k : ℕ) : k ≤ N →
    G (x₀ + k • (st p + st r)) ≠ 0 ∧
      ∀ x, G x ≠ 0 → (A x = a + k ∨ A x = a + k - 1) → C x ≤ C x₀ + k := by
  induction k with
  | zero => intro _; simpa using ⟨hx₀, hmax⟩
  | succ k ih =>
    intro hk
    obtain ⟨i1, i2⟩ := ih (by omega)
    obtain ⟨y, hy⟩ : ∃ y, y = x₀ + k • (st p + st r) := ⟨_, rfl⟩
    have hAy : A y = a + k := by
      rw [hy, map_add, map_nsmul, map_add, hA.up, hAC.1, ha]; simp
    have hCy : C y = C x₀ + k := by
      rw [hy, map_add, map_nsmul, map_add, hC.up, hCA.1]; simp
    rw [← hy] at i1
    constructor
    · intro h0
      rw [succ_nsmul, ← add_assoc, ← hy] at h0
      refine i1 ?_
      have := single_term hη s (z := y + st r) (fun l hl => by
        by_cases hlp : l = p
        · rw [hlp, add_assoc, add_comm (st r)]; exact h0
        by_contra hne
        have e1 : 0 ≤ C (st l) := by
          rcases hC.vals l with ⟨-, e⟩ | ⟨h, -⟩ | ⟨-, -, e⟩
          · omega
          · exact absurd h hl
          · omega
        have h := i2 _ hne (by
          rw [map_add, map_add, hAy, hAC.1]
          rcases hA.vals l with ⟨h, -⟩ | ⟨-, e⟩ | ⟨-, -, e⟩
          · exact absurd h hlp
          · right; omega
          · left; omega)
        rw [map_add, map_add, hCy, hC.up] at h
        omega) (hz _ (by rw [map_add, hAy, hAC.1]; omega) (by rw [map_add, hAy, hAC.1]; omega))
      rwa [hC.opp, add_neg_cancel_right] at this
    · intro x hx hxa
      rcases hxa with hxa | hxa
      · by_contra hlt
        refine hx ?_
        push_cast at hxa hlt
        have := single_term hη p (z := x + st m) (fun l hl => by
          by_contra hne
          have e1 : -1 ≤ C (st l) := by
            rcases hC.vals l with ⟨-, e⟩ | ⟨-, e⟩ | ⟨-, -, e⟩ <;> omega
          have h := i2 _ hne (by
            rw [map_add, map_add, hxa, hA.down]
            rcases hA.vals l with ⟨h, -⟩ | ⟨-, e⟩ | ⟨-, -, e⟩
            · exact absurd h hl
            · right; omega
            · left; omega)
          rw [map_add, map_add, hCA.2] at h
          omega) (hz _ (by rw [map_add, hxa, hA.down]; omega) (by rw [map_add, hxa, hA.down]; omega))
        rwa [hA.opp, neg_add_cancel_right] at this
      · have := i2 x hx (Or.inl (by push_cast at hxa; omega))
        push_cast; omega

/-- The core with the axes turned so that the offset is `(m₁, m₂)` with `0 ≤ m₂ ≤ m₁`. -/
lemma core_turned (hη : ∀ l, η l = 1 ∨ η l = -1) (hA : Axis st A p m) (hB : Axis st B q n)
    (hC : Axis st C r s) (hAB : Blind st A q n) (hAC : Blind st A r s) (hBA : Blind st B p m)
    (hBC : Blind st B r s) (hCA : Blind st C p m) {W : ℕ} (hW : 0 < W) {a b m₁ m₂ : ℤ}
    (h7 : 7 * W ≤ m₁) (h0 : 0 ≤ m₂) (h01 : m₂ ≤ m₁) {f₁ f₂ : V → R} (hfin : {x | G x ≠ 0}.Finite)
    (hG : ∀ x, P st η G x = f₁ x + f₂ x)
    (h1 : ∀ x, f₁ x ≠ 0 → (a ≤ A x ∧ A x < a + W) ∧ b ≤ B x ∧ B x < b + W)
    (h2 : ∀ x, f₂ x ≠ 0 → (a + m₁ ≤ A x ∧ A x < a + m₁ + W) ∧ b + m₂ ≤ B x ∧ B x < b + m₂ + W) :
    ∃ G₁ : V → R, {x | G₁ x ≠ 0}.Finite ∧ ∀ x, P st η G₁ x = f₁ x := by
  have hm : 0 < m₁ := by omega
  have f1z : ∀ x, a + W ≤ A x → f₁ x = 0 := fun x hx => by
    by_contra h; have := h1 x h; omega
  have f2z : ∀ x, A x < a + m₁ → f₂ x = 0 := fun x hx => by
    by_contra h; have := h2 x h; omega
  have hz : ∀ x, a + W ≤ A x → A x < a + m₁ → P st η G x = 0 := fun x hx hx' => by
    rw [hG, f1z x hx, f2z x hx', add_zero]
  have hor : ∀ x, P st η G x ≠ 0 → f₁ x ≠ 0 ∨ f₂ x ≠ 0 := fun x hx => by
    by_contra h; push Not at h; exact hx (by rw [hG, h.1, h.2, add_zero])
  have hup := strip hη hA hB hAB hBA (α := -m₂) (β := m₁) (M := m₁ * (b + W - 1) - m₂ * a)
    (by omega) (by omega) hm hfin fun x hx => by
      rcases hor x hx with h | h
      · obtain ⟨⟨u1, u2⟩, u3, u4⟩ := h1 x h
        nlinarith [mul_nonneg hm.le (show 0 ≤ b + W - 1 - B x by omega),
          mul_nonneg h0 (show 0 ≤ A x - a by omega)]
      · obtain ⟨⟨u1, u2⟩, u3, u4⟩ := h2 x h
        nlinarith [mul_nonneg hm.le (show 0 ≤ b + m₂ + W - 1 - B x by omega),
          mul_nonneg h0 (show 0 ≤ A x - a - m₁ by omega)]
  have hlo := strip hη hA hB.neg hAB.swap hBA.neg (α := m₂) (β := m₁)
    (M := m₂ * (a + W - 1) - m₁ * b) (by omega) (by omega) hm hfin fun x hx => by
      rw [AddMonoidHom.neg_apply]
      rcases hor x hx with h | h
      · obtain ⟨⟨u1, u2⟩, u3, u4⟩ := h1 x h
        nlinarith [mul_nonneg hm.le (show 0 ≤ B x - b by omega),
          mul_nonneg h0 (show 0 ≤ a + W - 1 - A x by omega)]
      · obtain ⟨⟨u1, u2⟩, u3, u4⟩ := h2 x h
        nlinarith [mul_nonneg hm.le (show 0 ≤ B x - b - m₂ by omega),
          mul_nonneg h0 (show 0 ≤ a + m₁ + W - 1 - A x by omega)]
  have hstr : ∀ x y, G x ≠ 0 → G y ≠ 0 →
      m₁ * (B x - B y) - m₂ * (A x - A y) ≤ m₁ * W + m₂ * W - 3 * m₁ - m₂ := fun x y hx hy => by
    have e1 := hup x hx
    have e2 := hlo y hy
    rw [AddMonoidHom.neg_apply] at e2
    linarith
  obtain ⟨a₀, ha₀⟩ : ∃ a₀, a₀ = a + 4 * W := ⟨_, rfl⟩
  by_cases hne : ∃ x, G x ≠ 0 ∧ (A x = a₀ ∨ A x = a₀ - 1)
  · exfalso
    have key : ∀ (D : V →+ ℤ) (r s : κ), Axis st D r s → Blind st A r s → Blind st D p m →
        ∃ x y, G x ≠ 0 ∧ G y ≠ 0 ∧ (A y = A x + 3 * W ∨ A y = A x - 3 * W) ∧
          D y = D x + 3 * W ∧ ∀ E : V →+ ℤ, Blind st E p m → E (st r) = 0 → E y = E x := by
      intro D r s hD hAD hDA
      have hfin' : {x | G x ≠ 0 ∧ (A x = a₀ ∨ A x = a₀ - 1)}.Finite := hfin.subset fun x hx => hx.1
      obtain ⟨x₀, ⟨hx₀, hx₀'⟩, hmax⟩ := Set.exists_max_image _ D hfin' hne
      rcases hx₀' with h | h
      · have := (path hη hA hD hAD hDA (N := 3 * W)
          (fun x h3 h4 => hz x (by omega) (by push_cast at h4; omega)) hx₀ h
          (fun x h3 h4 => hmax x ⟨h3, h4⟩) (3 * W) le_rfl).1
        refine ⟨x₀, _, hx₀, this, Or.inl ?_, ?_, fun E hE hE' => ?_⟩
        · rw [map_add, map_nsmul, map_add, hA.up, hAD.1]; simp
        · rw [map_add, map_nsmul, map_add, hD.up, hDA.1]; simp
        · rw [map_add, map_nsmul, map_add, hE.1, hE']; simp
      · have := (path hη hA.neg hD hAD.neg hDA.swap (N := 3 * W) (a := -(a₀ - 1))
          (fun x h3 h4 => by
            rw [AddMonoidHom.neg_apply] at h3 h4
            push_cast at h4
            exact hz x (by omega) (by omega)) hx₀ (by rw [AddMonoidHom.neg_apply, h])
          (fun x h3 h4 => hmax x ⟨h3, by rw [AddMonoidHom.neg_apply] at h4; omega⟩)
          (3 * W) le_rfl).1
        refine ⟨x₀, _, hx₀, this, Or.inr ?_, ?_, fun E hE hE' => ?_⟩
        · rw [map_add, map_nsmul, map_add, hA.down, hAD.1]; simp; ring
        · rw [map_add, map_nsmul, map_add, hD.up, hDA.2]; simp
        · rw [map_add, map_nsmul, map_add, hE.2, hE']; simp
    have hWp : (0 : ℤ) < W := by exact_mod_cast hW
    rcases le_total m₁ (2 * m₂) with hs | hs
    · obtain ⟨x, y, hx, hy, h3, -, h5⟩ := key C r s hC hAC hCA
      have h6 := h5 B hBA hBC.1
      have e := mul_nonneg (show 0 ≤ 2 * m₂ - m₁ by omega) hWp.le
      rcases h3 with h3 | h3
      · have h7 := hstr x y hx hy
        rw [h6, h3] at h7; nlinarith
      · have h7 := hstr y x hy hx
        rw [h6, h3] at h7; nlinarith
    · obtain ⟨x, y, hx, hy, h3, h4, -⟩ := key B q n hB hAB hBA
      have h7 := hstr y x hy hx
      have e := mul_nonneg (show 0 ≤ m₁ - 2 * m₂ by omega) hWp.le
      have e' := mul_nonneg h0 hWp.le
      rcases h3 with h3 | h3
      · rw [h4, h3] at h7; nlinarith
      · rw [h4, h3] at h7; nlinarith
  · have hne' : ∀ x, (A x = a₀ ∨ A x = a₀ - 1) → G x = 0 := fun x hx => by
      by_contra h; exact hne ⟨x, h, hx⟩
    refine ⟨fun x => if A x < a₀ then G x else 0, hfin.subset fun x hx h => hx (by simp [h]), ?_⟩
    intro x
    by_cases hx : A x < a₀
    · have e0 : f₁ x = P st η G x := by rw [hG, f2z x (by omega), add_zero]
      rw [e0]
      refine Finset.sum_congr rfl fun l _ => ?_
      by_cases h : A (x + st l) < a₀
      · simp only [if_pos h]
      · simp only [if_neg h]
        rw [hne' (x + st l)]
        left
        rw [map_add] at h ⊢
        rcases hA.vals l with ⟨-, e⟩ | ⟨-, e⟩ | ⟨-, -, e⟩ <;> omega
    · rw [f1z x (by omega)]
      refine Finset.sum_eq_zero fun l _ => ?_
      by_cases h : A (x + st l) < a₀
      · simp only [if_pos h]
        rw [hne' (x + st l), smul_zero]
        right
        rw [map_add] at h ⊢
        rcases hA.vals l with ⟨-, e⟩ | ⟨-, e⟩ | ⟨-, -, e⟩ <;> omega
      · simp only [if_neg h, smul_zero]

end core

/-! ### The core on `ι → ℤ` -/

section axes
variable {ι R : Type*} [Fintype ι] [DecidableEq ι] [AddCommGroup R]

/-- The unit steps in spacetime. -/
def step (l : ι × Bool) : ι → ℤ := if l.2 then Pi.single l.1 1 else -Pi.single l.1 1

/-- The coordinate along axis `j`. -/
def crd (j : ι) : (ι → ℤ) →+ ℤ := Pi.evalAddMonoidHom (fun _ => ℤ) j

/-- `P G x = ∑_j σ_j (G (x + e_j) + G (x - e_j))`. -/
def Pσ (σ : ι → ℤ) (G : (ι → ℤ) → R) : (ι → ℤ) → R := P step (fun l => σ l.1) G

omit [Fintype ι] in
lemma crd_step (a j : ι) (b : Bool) :
    crd a (step (j, b)) = if a = j then (if b then 1 else -1) else 0 := by
  cases b <;> by_cases h : a = j <;> simp [crd, step, h]

omit [Fintype ι] in
lemma axis_crd (a : ι) : Axis step (crd a) (a, true) (a, false) where
  up := by simp [crd_step]
  down := by simp [crd_step]
  opp := by simp [step]
  rest := fun ⟨i, b⟩ h1 h2 => by
    rw [crd_step]; cases b <;> by_cases h : a = i <;> simp_all

omit [Fintype ι] in
/-- An axis, turned so that the second place lies above the first one. -/
lemma turned (i : ι) (W : ℕ) (p p' : ℤ) : ∃ (A : (ι → ℤ) →+ ℤ) (b : Bool) (a : ℤ),
    Axis step A (i, b) (i, !b) ∧ (∀ j, i ≠ j → ∀ b', A (step (j, b')) = 0) ∧
    (∀ x, p ≤ x i ∧ x i < p + W → a ≤ A x ∧ A x < a + W) ∧
    ∀ x, p' ≤ x i ∧ x i < p' + W → a + |p' - p| ≤ A x ∧ A x < a + |p' - p| + W := by
  have e : ∀ x : ι → ℤ, crd i x = x i := fun _ => rfl
  rcases le_total 0 (p' - p) with h | h
  · rw [abs_of_nonneg h]
    refine ⟨crd i, true, p, axis_crd i, fun j hj b' => ?_, fun x hx => ?_, fun x hx => ?_⟩
    · rw [crd_step, if_neg hj]
    · rw [e]; omega
    · rw [e]; omega
  · rw [abs_of_nonpos h]
    refine ⟨-crd i, false, -p - W + 1, (axis_crd i).neg, fun j hj b' => ?_, fun x hx => ?_,
      fun x hx => ?_⟩
    · rw [AddMonoidHom.neg_apply, crd_step, if_neg hj]; rfl
    · rw [AddMonoidHom.neg_apply, e]; omega
    · rw [AddMonoidHom.neg_apply, e]; omega

/-- **Core of Theorem A.** Spacetime `ι → ℤ`, at least three axes (`i`, `k`, `l` different), signs
`σ_j = ±1`, coefficients in any abelian group `R` (e.g. `ZMod q`, any `q`, or any commutative ring). `G` has
finite support and `P G = f₁ + f₂`. In the plane of the axes `i`, `k`, the supports of `f₁` and `f₂` lie over
the squares `p + [0,W)²` and `p' + [0,W)²` (no condition on the other axes), and the offset `p' - p` is at
least `7 W` along `i` or along `k`. Then `f₁ = P G₁` with `G₁` of finite support: both parts of the relation
are trivial by themselves. -/
theorem relation_splits {σ : ι → ℤ} (hσ : ∀ j, σ j = 1 ∨ σ j = -1) {i k l : ι} (hik : i ≠ k)
    (hil : i ≠ l) (hkl : k ≠ l) {W : ℕ} (p p' : ι → ℤ)
    (hfar : 7 * W ≤ |p' i - p i| ∨ 7 * W ≤ |p' k - p k|) {G f₁ f₂ : (ι → ℤ) → R}
    (hfin : {x | G x ≠ 0}.Finite) (hG : ∀ x, Pσ σ G x = f₁ x + f₂ x)
    (h1 : ∀ x, f₁ x ≠ 0 → (p i ≤ x i ∧ x i < p i + W) ∧ p k ≤ x k ∧ x k < p k + W)
    (h2 : ∀ x, f₂ x ≠ 0 → (p' i ≤ x i ∧ x i < p' i + W) ∧ p' k ≤ x k ∧ x k < p' k + W) :
    ∃ G₁ : (ι → ℤ) → R, {x | G₁ x ≠ 0}.Finite ∧ ∀ x, Pσ σ G₁ x = f₁ x := by
  rcases Nat.eq_zero_or_pos W with hW | hW
  · refine ⟨fun _ => 0, by simp, fun x => ?_⟩
    have : f₁ x = 0 := by
      by_contra h; have := h1 x h; subst hW; push_cast at this; omega
    rw [this]; simp [Pσ, P]
  have main : ∀ i k : ι, i ≠ k → i ≠ l → k ≠ l → 7 * W ≤ |p' i - p i| →
      |p' k - p k| ≤ |p' i - p i| →
      (∀ x, f₁ x ≠ 0 → (p i ≤ x i ∧ x i < p i + W) ∧ p k ≤ x k ∧ x k < p k + W) →
      (∀ x, f₂ x ≠ 0 → (p' i ≤ x i ∧ x i < p' i + W) ∧ p' k ≤ x k ∧ x k < p' k + W) →
      ∃ G₁ : (ι → ℤ) → R, {x | G₁ x ≠ 0}.Finite ∧ ∀ x, Pσ σ G₁ x = f₁ x := by
    intro i k hik hil hkl hfar hle h1 h2
    obtain ⟨A, bA, a, hA, hA0, hA1, hA2⟩ := turned i W (p i) (p' i)
    obtain ⟨B, bB, b, hB, hB0, hB1, hB2⟩ := turned k W (p k) (p' k)
    have hC0 : ∀ j, l ≠ j → ∀ b', crd l (step (j, b')) = 0 := fun j hj b' => by
      rw [crd_step, if_neg hj]
    exact core_turned (fun l => hσ l.1) hA hB (axis_crd l) ⟨hA0 k hik _, hA0 k hik _⟩
      ⟨hA0 l hil _, hA0 l hil _⟩ ⟨hB0 i hik.symm _, hB0 i hik.symm _⟩
      ⟨hB0 l hkl _, hB0 l hkl _⟩ ⟨hC0 i hil.symm _, hC0 i hil.symm _⟩ hW hfar (abs_nonneg _) hle
      hfin hG (fun x hx => ⟨hA1 x (h1 x hx).1, hB1 x (h1 x hx).2⟩)
      (fun x hx => ⟨hA2 x (h2 x hx).1, hB2 x (h2 x hx).2⟩)
  rcases le_total |p' k - p k| |p' i - p i| with h | h
  · exact main i k hik hil hkl (hfar.elim id fun h' => h'.trans h) h h1 h2
  · exact main k i hik.symm hkl hil (hfar.elim (fun h' => h'.trans h) id) h
      (fun x hx => (h1 x hx).symm) (fun x hx => (h2 x hx).symm)

/-! ### Pairing with functions on spacetime -/

variable {Z D : Type*} [AddCommGroup Z] [AddCommGroup D]

/-- Moving `P` from one side of the pairing to the other. -/
lemma pair_P (σ : ι → ℤ) {G : (ι → ℤ) → Z →+ D} (hfin : {x | G x ≠ 0}.Finite) (h : (ι → ℤ) → Z) :
    ∑ᶠ x, (Pσ σ G x) (h x) = ∑ᶠ x, G x (Pσ σ h x) := by
  have e1 : ∀ x, (Pσ σ G x) (h x) = ∑ l : ι × Bool, σ l.1 • G (x + step l) (h x) := fun x => by
    simp [Pσ, P, AddMonoidHom.finsetSum_apply]
  have e2 : ∀ x, G x (Pσ σ h x) = ∑ l : ι × Bool, σ l.1 • G x (h (x + step l)) := fun x => by
    simp [Pσ, P, map_sum, map_zsmul]
  simp only [e1, e2]
  rw [finsum_sum_comm, finsum_sum_comm]
  · refine Fintype.sum_equiv ((Equiv.refl ι).prodCongr Equiv.boolNot) _ _ fun ⟨j, b⟩ => ?_
    refine (finsum_congr fun x => ?_).trans (finsum_comp_equiv (Equiv.addRight (step (j, b)))
      (f := fun x => σ j • G x (h (x + step (j, !b)))))
    have : x + step (j, b) + step (j, !b) = x := by cases b <;> simp [step]
    simp [this]
  · intro l _
    refine hfin.subset fun x hx h0 => hx ?_
    simp [h0]
  · intro l _
    refine (hfin.preimage (add_left_injective (step l)).injOn).subset fun x hx h0 => hx ?_
    have : G (x + step l) = 0 := h0
    simp [this]

end axes

/-! ### Relations between the values of a run -/

section runs
open BasicRuleForgets BasicRuleIndependence
variable {d : ℕ} {Z R D : Type*} [AddCommGroup Z] [AddCommGroup R] [AddCommGroup D]

/-- Points of spacetime: the entry `none` is the tick, the entry `some i` the `i`-th coordinate. -/
abbrev Pt (d : ℕ) := Option (Fin d) → ℤ

/-- The signs of the basic rule: `+` for the tick axis, `-` for the axes of space. -/
def sg (o : Option (Fin d)) : ℤ := o.elim 1 fun _ => -1

lemma sg_unit (o : Option (Fin d)) : sg o = 1 ∨ sg o = -1 := by cases o <;> simp [sg]

/-- The value at the point `v` of the run that has the state `c` at tick 0 (any tick, also negative). -/
def value (v : Pt d) : Cf d Z →+ Z :=
  ((Pi.evalAddMonoidHom (fun _ => Z) fun i => v (some i)).comp (AddMonoidHom.snd _ _)).comp
    (FZ (v none)).toAddMonoidHom

lemma value_eq (v : Pt d) (c : Cf d Z) : value v c = (FZ (v none) c).2 fun i => v (some i) := rfl

lemma FZ_prev (t : ℤ) (c : Cf d Z) : (FZ t c).1 = (FZ (t - 1) c).2 := by
  have h := FZ_add 1 (t - 1) c
  rw [add_sub_cancel, FZ_one] at h
  rw [h]; rfl

/-- The values of a run solve the equation without source. -/
lemma run_eq (c : Cf d Z) (v : Pt d) : Pσ sg (fun v => value v c) v = 0 := by
  have h := FZ_add 1 (v none) c
  rw [FZ_one] at h
  have h1 : (FZ (1 + v none) c).2 (fun i => v (some i)) =
      ∑ i, ((FZ (v none) c).2 ((fun i => v (some i)) + Pi.single i 1) +
        (FZ (v none) c).2 ((fun i => v (some i)) - Pi.single i 1)) -
        (FZ (v none - 1) c).2 (fun i => v (some i)) := by
    rw [h, ← FZ_prev]; rfl
  have n1 : ∀ b : Bool, (v + step ((none : Option (Fin d)), b)) none = v none + if b then 1 else -1 := fun b => by
    cases b <;> simp [step]
  have n2 : ∀ b : Bool, (fun i : Fin d => (v + step ((none : Option (Fin d)), b)) (some i)) = fun i => v (some i) := fun b => by
    funext i; cases b <;> simp [step]
  have n3 : ∀ (i : Fin d) b, (v + step (some i, b)) none = v none := fun i b => by
    cases b <;> simp [step]
  have n4 : ∀ i : Fin d, (fun j => (v + step (some i, true)) (some j)) =
      (fun i => v (some i)) + Pi.single i 1 := fun i => by
    funext j; simp [step, Pi.single_apply]
  have n5 : ∀ i : Fin d, (fun j => (v + step (some i, false)) (some j)) =
      (fun i => v (some i)) - Pi.single i 1 := fun i => by
    funext j; simp [step, Pi.single_apply, sub_eq_add_neg]
  unfold Pσ P
  rw [Fintype.sum_prod_type, Fintype.sum_option]
  simp only [Fintype.sum_bool, value_eq, n1, n2, n3, n4, n5, sg, Option.elim, if_true, one_smul,
    neg_smul]
  rw [add_comm (v none) 1, h1]
  simp only [Bool.false_eq_true, if_false, ← sub_eq_add_neg, ← neg_add', Finset.sum_neg_distrib]
  abel

/-- `f` is an image of `P` up to a rest on the ticks `0` and `-1`. -/
def Red (d : ℕ) (R : Type*) [AddCommGroup R] : AddSubgroup (Pt d → R) where
  carrier := {f | ∃ G r : Pt d → R, {x | G x ≠ 0}.Finite ∧ {x | r x ≠ 0}.Finite ∧
    (∀ x, r x ≠ 0 → x none = 0 ∨ x none = -1) ∧ f = Pσ sg G + r}
  zero_mem' := ⟨0, 0, by simp, by simp, by simp, by funext x; simp [Pσ, P]⟩
  add_mem' := by
    rintro _ _ ⟨G, r, h1, h2, h3, rfl⟩ ⟨G', r', h1', h2', h3', rfl⟩
    refine ⟨G + G', r + r', (h1.union h1').subset ?_, (h2.union h2').subset ?_, ?_, ?_⟩
    · intro x hx; by_contra h; simp only [Set.mem_union, not_or] at h
      exact hx (by rw [Pi.add_apply, not_not.1 h.1, not_not.1 h.2, add_zero])
    · intro x hx; by_contra h; simp only [Set.mem_union, not_or] at h
      exact hx (by rw [Pi.add_apply, not_not.1 h.1, not_not.1 h.2, add_zero])
    · intro x hx
      by_cases h : r x = 0
      · exact h3' x fun h' => hx (by rw [Pi.add_apply, h, h', add_zero])
      · exact h3 x h
    · funext x
      simp only [Pσ, P, Pi.add_apply, smul_add, Finset.sum_add_distrib]; abel
  neg_mem' := by
    rintro _ ⟨G, r, h1, h2, h3, rfl⟩
    refine ⟨-G, -r, h1.subset fun x hx h => hx (by rw [Pi.neg_apply, h, neg_zero]),
      h2.subset fun x hx h => hx (by rw [Pi.neg_apply, h, neg_zero]),
      fun x hx => h3 x fun h => hx (by rw [Pi.neg_apply, h, neg_zero]), ?_⟩
    funext x
    simp only [Pσ, P, Pi.add_apply, Pi.neg_apply, smul_neg, Finset.sum_neg_distrib]; abel

lemma P_single (w : Pt d) (φ : R) :
    Pσ sg (Pi.single w φ) = ∑ l, sg l.1 • (Pi.single (w - step l) φ : Pt d → R) := by
  funext x
  simp only [Pσ, P, Finset.sum_apply, Pi.smul_apply, Pi.single_apply, eq_sub_iff_add_eq]

lemma finite_single (w : Pt d) (φ : R) : {x | (Pi.single w φ : Pt d → R) x ≠ 0}.Finite :=
  (Set.finite_singleton w).subset fun x hx => by
    by_contra h; exact hx (by rw [Pi.single_apply]; exact if_neg h)

/-- If all other neighbours of `w` are fine, so is the last one. -/
lemma red_step (w : Pt d) (φ : R) (l₀ : Option (Fin d) × Bool)
    (h : ∀ l, l ≠ l₀ → (Pi.single (w - step l) φ : Pt d → R) ∈ Red d R) :
    (Pi.single (w - step l₀) φ : Pt d → R) ∈ Red d R := by
  have h1 : Pσ sg (Pi.single w φ : Pt d → R) ∈ Red d R :=
    ⟨Pi.single w φ, 0, finite_single w φ, by simp, by simp, by simp⟩
  rw [P_single, ← Finset.add_sum_erase _ _ (Finset.mem_univ l₀)] at h1
  have h2 := (Red d R).sub_mem h1 ((Red d R).sum_mem (t := Finset.univ.erase l₀)
    (f := fun l => sg l.1 • (Pi.single (w - step l) φ : Pt d → R)) fun l hl =>
      (Red d R).zsmul_mem (h l (Finset.ne_of_mem_erase hl)) _)
  rw [add_sub_cancel_right] at h2
  rcases sg_unit l₀.1 with e | e
  · rwa [e, one_smul] at h2
  · rw [e, neg_smul, one_smul] at h2; simpa using (Red d R).neg_mem h2

lemma red_single (N : ℕ) : ∀ (v : Pt d) (φ : R), -(N : ℤ) - 1 ≤ v none → v none ≤ N →
    (Pi.single v φ : Pt d → R) ∈ Red d R := by
  have tick : ∀ l : Option (Fin d) × Bool, (l = (none, true) ∧ step l none = 1) ∨
      (l = (none, false) ∧ step l none = -1) ∨
      (l ≠ (none, true) ∧ l ≠ (none, false) ∧ step l none = 0) := fun ⟨o, b⟩ => by
    cases o <;> cases b <;> simp [step]
  induction N with
  | zero =>
    intro v φ h1 h2
    refine ⟨0, Pi.single v φ, by simp, finite_single v φ, fun x hx => ?_, by
      funext x; simp [Pσ, P]⟩
    have : x = v := by by_contra h; exact hx (by rw [Pi.single_apply]; exact if_neg h)
    subst this; push_cast at h1 h2; omega
  | succ N ih =>
    intro v φ h1 h2
    push_cast at h1 h2
    by_cases h3 : v none = N + 1
    · have := red_step (v + step (none, false)) φ (none, false) fun l hl => by
        have e' : step ((none, false) : Option (Fin d) × Bool) none = -1 := by simp [step]
        refine ih _ φ ?_ ?_ <;>
        · rw [Pi.sub_apply, Pi.add_apply, h3, e']
          rcases tick l with ⟨-, e⟩ | ⟨e, -⟩ | ⟨-, -, e⟩
          · omega
          · exact absurd e hl
          · omega
      rwa [add_sub_cancel_right] at this
    by_cases h4 : v none = -(N : ℤ) - 2
    · have := red_step (v + step (none, true)) φ (none, true) fun l hl => by
        have e' : step ((none, true) : Option (Fin d) × Bool) none = 1 := by simp [step]
        refine ih _ φ ?_ ?_ <;>
        · rw [Pi.sub_apply, Pi.add_apply, h4, e']
          rcases tick l with ⟨e, -⟩ | ⟨-, e⟩ | ⟨-, -, e⟩
          · exact absurd e hl
          · omega
          · omega
      rwa [add_sub_cancel_right] at this
    exact ih v φ (by omega) (by omega)

/-- **Dictionary.** A finite linear relation that holds in every run is a multiple of the rule. -/
lemma relation_is_multiple {f : Pt d → Z →+ D} (hf : {x | f x ≠ 0}.Finite)
    (h0 : ∀ c : Cf d Z, ∑ᶠ v, f v (value v c) = 0) :
    ∃ G : Pt d → Z →+ D, {x | G x ≠ 0}.Finite ∧ ∀ x, Pσ sg G x = f x := by
  classical
  have h1 : f ∈ Red d (Z →+ D) := by
    have : f = ∑ v ∈ hf.toFinset, Pi.single v (f v) := by
      funext x
      rw [Finset.sum_apply]
      simp only [Pi.single_apply]
      rw [Finset.sum_ite_eq]
      by_cases h : f x = 0 <;> simp [h]
    rw [this]
    exact sum_mem fun v _ => red_single (v none).natAbs v _ (by omega) (by omega)
  obtain ⟨G, r, hG, hr, hr', rfl⟩ := h1
  refine ⟨G, hG, fun x => ?_⟩
  have h2 : ∀ c : Cf d Z, ∑ᶠ v, r v (value v c) = 0 := fun c => by
    have h3 := pair_P sg hG fun v => value v c
    simp only [run_eq, map_zero, finsum_zero] at h3
    have h4 := h0 c
    have h5 : ∀ v, (Pσ sg G + r) v (value v c) - r v (value v c) = Pσ sg G v (value v c) := fun v => by
      rw [Pi.add_apply, AddMonoidHom.add_apply, add_sub_cancel_right]
    simp only [← h5] at h3
    rw [finsum_sub_distrib (hf.subset fun v hv h => hv (by
        show (Pσ sg G + r) v (value v c) = 0
        rw [show (Pσ sg G + r) v = 0 from h]; rfl))
      (hr.subset fun v hv h => hv (by
        show r v (value v c) = 0
        rw [show r v = 0 from h]; rfl)), h4, zero_sub, neg_eq_zero] at h3
    exact h3
  have same : ∀ u v : Pt d, u none = v none → (fun i => u (some i)) = (fun i => v (some i)) → u = v :=
    fun u v e1 e2 => by
      funext o; cases o with
      | none => exact e1
      | some i => exact congrFun e2 i
  have v0 : ∀ (u : Pt d) (c : Cf d Z), u none = 0 → value u c = c.2 fun i => u (some i) :=
    fun u c hu => by rw [value_eq, hu, FZ_zero]
  have v1 : ∀ (u : Pt d) (c : Cf d Z), u none = -1 → value u c = c.1 fun i => u (some i) :=
    fun u c hu => by
      have := FZ_prev 0 c
      rw [FZ_zero, zero_sub] at this
      rw [value_eq, hu, this]
  have hr0 : r x = 0 := by
    by_contra hx
    apply hx
    ext z
    rcases hr' x hx with h | h
    · have h3 := h2 (ey (fun i => x (some i)) z)
      rw [finsum_eq_single _ x fun u hu => ?_, v0 x _ h] at h3
      · simpa [ey] using h3
      · by_cases h4 : r u = 0
        · rw [h4]; rfl
        rcases hr' u h4 with h5 | h5
        · rw [v0 u _ h5]
          have : (fun i => u (some i)) ≠ fun i => x (some i) := fun e => hu (same u x (h5.trans h.symm) e)
          simp [ey, this]
        · rw [v1 u _ h5]; simp [ey]
    · have h3 := h2 (ep (fun i => x (some i)) z)
      rw [finsum_eq_single _ x fun u hu => ?_, v1 x _ h] at h3
      · simpa [ep] using h3
      · by_cases h4 : r u = 0
        · rw [h4]; rfl
        rcases hr' u h4 with h5 | h5
        · rw [v0 u _ h5]; simp [ep]
        · rw [v1 u _ h5]
          have : (fun i => u (some i)) ≠ fun i => x (some i) := fun e => hu (same u x (h5.trans h.symm) e)
          simp [ep, this]
  rw [Pi.add_apply, hr0, add_zero]

/-- The values on a finite set of points. -/
def values (U : Finset (Pt d)) : Cf d Z →+ (U → Z) where
  toFun c := fun u => value u.1 c
  map_zero' := by funext u; exact map_zero _
  map_add' c c' := by funext u; exact map_add _ c c'

/-- The value `z` at the point `v`, as contents of `U` (zero if `v ∉ U`). -/
def spot (U : Finset (Pt d)) (v : Pt d) : Z →+ (U → Z) where
  toFun z := fun u => if u.1 = v then z else 0
  map_zero' := by funext u; simp
  map_add' z z' := by funext u; by_cases h : u.1 = v <;> simp [h]

lemma spot_out {U : Finset (Pt d)} {v : Pt d} (h : v ∉ U) : spot (Z := Z) U v = 0 := by
  ext z u
  have : u.1 ≠ v := fun e => h (e ▸ u.2)
  simp [spot, this]

lemma sum_spot (U : Finset (Pt d)) (θ : (U → Z) →+ D) (c : Cf d Z) :
    ∑ᶠ v, (θ.comp (spot U v)) (value v c) = θ (values U c) := by
  rw [finsum_eq_sum_of_support_subset (s := U) _ fun v hv => by
    by_contra h
    exact hv (by
      show θ (spot U v (value v c)) = 0
      rw [spot_out h]; exact map_zero θ)]
  show ∑ v ∈ U, θ (spot U v (value v c)) = _
  rw [← map_sum]
  congr 1
  funext u
  rw [Finset.sum_apply]
  simp [spot, values]

/-- **Any contents that can occur on `U` and any that can occur on `U'` can occur together.** -/
theorem occur_together {i k l : Option (Fin d)} (hik : i ≠ k) (hil : i ≠ l) (hkl : k ≠ l) {W : ℕ}
    (p p' : Pt d) (hfar : 7 * W ≤ |p' i - p i| ∨ 7 * W ≤ |p' k - p k|) (U U' : Finset (Pt d))
    (h1 : ∀ x ∈ U, (p i ≤ x i ∧ x i < p i + W) ∧ p k ≤ x k ∧ x k < p k + W)
    (h2 : ∀ x ∈ U', (p' i ≤ x i ∧ x i < p' i + W) ∧ p' k ≤ x k ∧ x k < p' k + W) (c c' : Cf d Z) :
    ∃ e : Cf d Z, values U e = values U c ∧ values U' e = values U' c' := by
  let Φ : Cf d Z →+ (U → Z) × (U' → Z) := (values U).prod (values U')
  let π := QuotientAddGroup.mk' Φ.range
  have hπ : ∀ y, π y = 0 ↔ y ∈ Φ.range := fun y => QuotientAddGroup.eq_zero_iff y
  let θ := π.comp (AddMonoidHom.inl (U → Z) (U' → Z))
  let θ' := π.comp (AddMonoidHom.inr (U → Z) (U' → Z))
  have s1 : ∀ v, θ.comp (spot U v) ≠ 0 → v ∈ U := fun v hv => by
    by_contra h; exact hv (by rw [spot_out h, AddMonoidHom.comp_zero])
  have s2 : ∀ v, θ'.comp (spot U' v) ≠ 0 → v ∈ U' := fun v hv => by
    by_contra h; exact hv (by rw [spot_out h, AddMonoidHom.comp_zero])
  have f1 : {v | θ.comp (spot U v) ≠ 0}.Finite := U.finite_toSet.subset s1
  have f2 : {v | θ'.comp (spot U' v) ≠ 0}.Finite := U'.finite_toSet.subset s2
  have h3 : ∀ c, θ (values U c) + θ' (values U' c) = 0 := fun c => by
    show π (values U c, 0) + π (0, values U' c) = 0
    rw [← map_add, Prod.mk_add_mk, add_zero, zero_add]
    exact (hπ _).2 ⟨c, rfl⟩
  obtain ⟨G, hG, hG'⟩ := relation_is_multiple
    (f := fun v => θ.comp (spot U v) + θ'.comp (spot U' v))
    ((f1.union f2).subset fun v hv => by
      by_contra h
      simp only [Set.mem_union, not_or] at h
      exact hv (by
        show θ.comp (spot U v) + θ'.comp (spot U' v) = 0
        rw [not_not.1 h.1, not_not.1 h.2]
        exact add_zero (0 : Z →+ ((U → Z) × (U' → Z)) ⧸ Φ.range)))
    (fun c => by
      simp only [AddMonoidHom.add_apply]
      rw [finsum_add_distrib, sum_spot, sum_spot, h3]
      · exact f1.subset fun v hv h => hv (by
          show (θ.comp (spot U v)) (value v c) = 0
          rw [show θ.comp (spot U v) = 0 from h]; rfl)
      · exact f2.subset fun v hv h => hv (by
          show (θ'.comp (spot U' v)) (value v c) = 0
          rw [show θ'.comp (spot U' v) = 0 from h]; rfl))
  obtain ⟨G₁, h4, h5⟩ := relation_splits sg_unit hik hil hkl p p' hfar hG hG'
    (fun x hx => h1 x (s1 x hx)) (fun x hx => h2 x (s2 x hx))
  have h6 : ∀ c, ((values U c, 0) : (U → Z) × (U' → Z)) ∈ Φ.range := fun c => by
    have h7 := pair_P sg h4 fun v => value v c
    simp only [run_eq, map_zero, finsum_zero, h5] at h7
    rw [sum_spot] at h7
    exact (hπ _).1 h7
  obtain ⟨e, he⟩ := Φ.range.add_mem (Φ.range.sub_mem (h6 c) (h6 c')) (⟨c', rfl⟩ : Φ c' ∈ Φ.range)
  have he' : ((values U e, values U' e) : (U → Z) × (U' → Z)) = (values U c, values U' c') := by
    refine he.trans ?_
    show ((values U c, 0) - (values U c', 0) + (values U c', values U' c') : (U → Z) × (U' → Z)) = _
    simp
  exact ⟨e, congrArg Prod.fst he', congrArg Prod.snd he'⟩

/-! ### Independence -/

variable [Fintype Z] [MeasurableSpace Z] [MeasurableSingletonClass Z]

lemma meas_FZ (t : ℤ) : Measurable (FZ t : Cf d Z → Cf d Z) := by
  have hinv : Measurable (FE.symm : Cf d Z → Cf d Z) := by
    refine Measurable.prodMk (measurable_pi_lambda _ fun x => Measurable.sub ?_ ?_) measurable_fst
    · exact Finset.measurable_fun_sum _ fun i _ =>
        ((measurable_pi_apply _).comp measurable_fst).add ((measurable_pi_apply _).comp measurable_fst)
    · exact (measurable_pi_apply _).comp measurable_snd
  induction t using Int.induction_on with
  | zero =>
    have : (FZ 0 : Cf d Z → Cf d Z) = id := funext FZ_zero
    rw [this]; exact measurable_id
  | succ n ih =>
    have : (FZ ((n : ℤ) + 1) : Cf d Z → Cf d Z) = bstep ∘ FZ (n : ℤ) := by
      funext c; rw [add_comm, FZ_add, FZ_one]; rfl
    rw [this]; exact meas_bstep.comp ih
  | pred n ih =>
    have : (FZ (-(n : ℤ) - 1) : Cf d Z → Cf d Z) = FE.symm ∘ FZ (-(n : ℤ)) := by
      funext c
      have h := FZ_add 1 (-(n : ℤ) - 1) c
      rw [add_sub_cancel, FZ_one] at h
      show _ = FE.symm (FZ (-(n : ℤ)) c)
      rw [h, AddEquiv.symm_apply_apply]
    rw [this]; exact hinv.comp ih

lemma meas_values (U : Finset (Pt d)) : Measurable (values (Z := Z) U) :=
  measurable_pi_lambda _ fun u =>
    show Measurable fun c : Cf d Z => (FZ (u.1 none) c).2 fun i => u.1 (some i) from
      (measurable_pi_apply _).comp (measurable_snd.comp (meas_FZ _))

/-- **Theorem A, any two axes** (values in any finite abelian group). Basic rule on `ℤ^d`, `d ≥ 2`, even
count at tick 0 (hence at all ticks). `i ≠ k` are two of the `d + 1` axes of spacetime, the tick axis
included. `U`, `U'` are finite sets of spacetime points; over the plane of `i`, `k` they lie in the squares
`p + [0,W)²` and `p' + [0,W)²`, with offset at least `7 W` along `i` or along `k`. No condition on the other
axes. Then the values on `U` and the values on `U'` are independent. (Two spatial axes: records of two
regions. Tick axis and one spatial axis: slabs of thickness `W`.) -/
theorem values_independent (hd : 2 ≤ d) {i k : Option (Fin d)} (hik : i ≠ k) {W : ℕ} (p p' : Pt d)
    (hfar : 7 * W ≤ |p' i - p i| ∨ 7 * W ≤ |p' k - p k|) (U U' : Finset (Pt d))
    (h1 : ∀ x ∈ U, (p i ≤ x i ∧ x i < p i + W) ∧ p k ≤ x k ∧ x k < p k + W)
    (h2 : ∀ x ∈ U', (p' i ≤ x i ∧ x i < p' i + W) ∧ p' k ≤ x k ∧ x k < p' k + W) :
    IndepFun (fun c => values U c) (fun c => values U' c) (evenCount d Z) := by
  classical
  obtain ⟨l, -, hl⟩ : ∃ l ∈ (Finset.univ : Finset (Option (Fin d))), l ∉ ({i, k} : Finset _) :=
    Finset.exists_mem_notMem_of_card_lt_card (by
      refine lt_of_le_of_lt Finset.card_le_two ?_
      rw [Finset.card_univ, Fintype.card_option, Fintype.card_fin]; omega)
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hl
  have hj := occur_together (Z := Z) hik (Ne.symm hl.1) (Ne.symm hl.2) p p' hfar U U' h1 h2
  let _ : Fintype (values (Z := Z) U).range := Fintype.ofFinite _
  let _ : Fintype (values (Z := Z) U').range := Fintype.ofFinite _
  have key := indep_of_onto (ν := evenCount d Z) evenCount_even (values (Z := Z) U).rangeRestrict
    (values (Z := Z) U').rangeRestrict ((meas_values U).subtype_mk) ((meas_values U').subtype_mk)
    (by
      rintro ⟨_, c, rfl⟩ ⟨_, c', rfl⟩
      obtain ⟨e, h3, h4⟩ := hj c c'
      exact ⟨e, Subtype.ext h3, Subtype.ext h4⟩)
  exact key.comp measurable_subtype_coe measurable_subtype_coe

/-- The point at tick `t` and cell `x`. -/
def pt (t : ℕ) (x : Fin d → ℤ) : Pt d := fun o => o.elim (t : ℤ) x

/-- **Two observers (main case of Theorem A).** Basic rule on `ℤ^d` with values in `ZMod q`, any `q ≥ 1`,
even count at the start. `a ≠ b` are two axes of space. `B`, `B'` are finite regions of any shape; along `a`
and `b` they lie in the squares `p + [0,W)²` and `p' + [0,W)²`, whose offset is at least `7 W` along `a` or
along `b`. `I`, `I'` are any finite sets of ticks, as long as one likes; the distance needn't grow with them.
Then the record of `B` during the ticks `I` and the record of `B'` during the ticks `I'` are
independent. -/
theorem two_records {q : ℕ} [NeZero q] {a b : Fin d} (hab : a ≠ b) {W : ℕ} (p p' : Fin d → ℤ)
    (hfar : 7 * W ≤ |p' a - p a| ∨ 7 * W ≤ |p' b - p b|) (B B' : Finset (Fin d → ℤ))
    (hB : ∀ x ∈ B, (p a ≤ x a ∧ x a < p a + W) ∧ p b ≤ x b ∧ x b < p b + W)
    (hB' : ∀ x ∈ B', (p' a ≤ x a ∧ x a < p' a + W) ∧ p' b ≤ x b ∧ x b < p' b + W)
    (I I' : Finset ℕ) :
    IndepFun (fun c => fun u : I × B => (bstep^[u.1.1] c).2 u.2.1)
      (fun c => fun u : I' × B' => (bstep^[u.1.1] c).2 u.2.1) (evenCount d (ZMod q)) := by
  classical
  have hd : 2 ≤ d := by
    have h1 := a.2; have h2 := b.2
    by_contra h
    exact hab (Fin.ext (by omega))
  let img : Finset ℕ → Finset (Fin d → ℤ) → Finset (Pt d) := fun I B =>
    (I ×ˢ B).image fun u => pt u.1 u.2
  have hm : ∀ (I : Finset ℕ) (B : Finset (Fin d → ℤ)) (u : I × B), pt u.1.1 u.2.1 ∈ img I B :=
    fun I B u => Finset.mem_image.2 ⟨(u.1.1, u.2.1), Finset.mem_product.2 ⟨u.1.2, u.2.2⟩, rfl⟩
  have key := values_independent (Z := ZMod q) hd (i := some a) (k := some b) (by simpa using hab)
    (W := W) (pt 0 p) (pt 0 p') hfar (img I B) (img I' B')
    (fun x hx => by
      obtain ⟨u, hu, rfl⟩ := Finset.mem_image.1 hx
      exact hB _ (Finset.mem_product.1 hu).2)
    (fun x hx => by
      obtain ⟨u, hu, rfl⟩ := Finset.mem_image.1 hx
      exact hB' _ (Finset.mem_product.1 hu).2)
  have h3 := key.comp (φ := fun r (u : I × B) => r ⟨pt u.1.1 u.2.1, hm I B u⟩)
    (ψ := fun r (u : I' × B') => r ⟨pt u.1.1 u.2.1, hm I' B' u⟩) Measurable.of_discrete
    Measurable.of_discrete
  have h4 : ∀ (I : Finset ℕ) (B : Finset (Fin d → ℤ)),
      (fun c : Cf d (ZMod q) => fun u : I × B => (bstep^[u.1.1] c).2 u.2.1) =
        (fun r (u : I × B) => r ⟨pt u.1.1 u.2.1, hm I B u⟩) ∘ fun c => values (img I B) c :=
    fun I B => by
      funext c u
      show _ = (FZ ((u.1.1 : ℕ) : ℤ) c).2 u.2.1
      rw [FZ_iter]
  rw [h4, h4]
  exact h3

end runs

end TwoObservers

#print axioms TwoObservers.relation_splits
#print axioms TwoObservers.occur_together
#print axioms TwoObservers.values_independent
#print axioms TwoObservers.two_records
