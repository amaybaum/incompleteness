/-
L3B_SpinorSpeed (Lean 4.33.0, core only)

PLAIN STATEMENT. Euclidean γ-matrices, a rotation by 90° in the plane μν acting on spinors by S = 1 + γ_μγ_ν (up to √2).
`cov1_iff` (any ring, 2 not a zero divisor, any γ with the Clifford relations): ψ̄ M_μ ∂_μ ψ is covariant exactly when
   M_μ = γ_μ X, one X for all μ, X commuting with all γ_μγ_ν.
`cov2_form`: ψ̄ M_{μν} D_μ D_ν ψ covariant ⇒ M_{μμ} = X, M_{μν} = γ_μγ_ν Y (μ ≠ ν): only D², σ·F and their γ_5 versions.
`even_dg` (4×4 matrices, chiral representation, i² = -1): such X is diag(a,a,b,b) = z + z'γ_5 (`dg_gamma5`).
`spinor`, `spinor_shell`: with a mass term the operator D has D·D' = (mn + ab p²)·1; for ab invertible the shell is
   E² = M² + p⃗², M² = mn/(ab).  The two chirality coefficients rescale the fields and the mass, not the speed.

DOES NOT SAY: anything on loops, renormalisation, remainders, doublers, or the existence of the weight (H-weight); that other
4×4 γ-matrices are equivalent to the chiral ones (Pauli's theorem); that S generates the double cover of the whole group (the
hypothesis uses only the 90° rotations, which generate G, so it is the weaker assumption).
MANUSCRIPT (SM §4, common limiting speed): `Cov` = "invariant under hypercubic rotations of positions and spinor indices" for
ψ̄ → ψ̄ S⁻¹, ψ → S ψ, written without the inverse; `kin` = the kinetic term at ∂_μ = i p_μ; `spinor_shell`: p_0 = iE.
-/
open Lean.Grind

/-! ### Part 1: any ring A with elements γ_0..γ_3 obeying the Clifford relations -/
section
variable {A : Type} [Ring A]

structure Cliff (γ : Fin 4 → A) : Prop where
  sq : ∀ i, γ i * γ i = 1
  anti : ∀ i j, i ≠ j → γ i * γ j = - (γ j * γ i)

/-- the 90° rotation R_{μν} on a vector: component μ becomes M_ν, component ν becomes -M_μ -/
def rot (μ ν : Fin 4) (M : Fin 4 → A) : Fin 4 → A := fun ρ => if ρ = μ then M ν else if ρ = ν then - M μ else M ρ
/-- covariance S⁻¹ M_ρ S = (R M)_ρ for all six (twelve oriented) rotations, S = 1 + γ_μγ_ν, multiplied by S -/
def Cov (γ M : Fin 4 → A) : Prop := ∀ μ ν, μ ≠ ν → ∀ ρ, M ρ * (1 + γ μ * γ ν) = (1 + γ μ * γ ν) * rot μ ν M ρ
/-- commutes with every γ_μγ_ν -/
def Even (γ : Fin 4 → A) (X : A) : Prop := ∀ μ ν, μ ≠ ν → X * (γ μ * γ ν) = γ μ * γ ν * X

variable (h2 : ∀ x : A, x + x = 0 → x = 0)

include h2 in
theorem two_step (B a b : A) (hB : B * B = -1) (e1 : a * (1 + B) = (1 + B) * b) (e2 : b * (1 + B) = (1 + B) * -a) :
    a * B = -(B * a) ∧ b = -(B * a) := by
  have k1 : a * B + B * a = 0 := by
    apply h2
    have : a * B + B * a + (a * B + B * a) = (a * (1 + B) - (1 + B) * b) * (1 + B) + (1 + B) * (b * (1 + B) - (1 + B) * -a)
        - a * (B * B - -1) - (B * B - -1) * a := by grind
    rw [this, e1, e2, hB]; grind
  have k2 : b + B * a = 0 := by
    apply h2
    have : b + B * a + (b + B * a) = -((1 - B) * ((a * (1 + B) - (1 + B) * b) - (a * B + B * a)))
        + (B * B - -1) * a + (B * B - -1) * b := by grind
    rw [this, e1, k1, hB]; grind
  constructor
  · have : a * B = (a * B + B * a) - B * a := by grind
    rw [this, k1]; grind
  · have : b = (b + B * a) - B * a := by grind
    rw [this, k2]; grind

theorem biv_sq {γ : Fin 4 → A} (C : Cliff γ) {i j : Fin 4} (h : i ≠ j) : (γ i * γ j) * (γ i * γ j) = -1 := by
  have : (γ i * γ j) * (γ i * γ j) = γ i * (γ j * γ i) * γ j := by grind
  rw [this, C.anti j i (Ne.symm h)]
  have : γ i * -(γ i * γ j) * γ j = -((γ i * γ i) * (γ j * γ j)) := by grind
  rw [this, C.sq, C.sq]; grind

include h2 in
/-- one-derivative bilinears: covariant M_μ are exactly γ_μ X with one X commuting with all γ_μγ_ν -/
theorem cov1_iff {γ : Fin 4 → A} (C : Cliff γ) (M : Fin 4 → A) :
    Cov γ M ↔ ∃ X, Even γ X ∧ ∀ μ, M μ = γ μ * X := by
  constructor
  · intro h
    have T : ∀ μ ν, μ ≠ ν → M μ * (γ μ * γ ν) = -(γ μ * γ ν * M μ) ∧ M ν = -(γ μ * γ ν * M μ) := by
      intro μ ν n
      have e1 := h μ ν n μ
      have e2 := h μ ν n ν
      simp only [rot, if_true, Ne.symm n, if_false] at e1 e2
      exact two_step h2 _ _ _ (biv_sq C n) e1 e2
    have S : ∀ μ ν, μ ≠ ν → γ ν * M ν = γ μ * M μ := by
      intro μ ν n
      rw [(T μ ν n).2, C.anti μ ν n]
      have : γ ν * -(-(γ ν * γ μ) * M μ) = (γ ν * γ ν) * (γ μ * M μ) := by grind
      rw [this, C.sq]; grind
    have S0 : ∀ μ, γ μ * M μ = γ 0 * M 0 := by
      intro μ; by_cases n : μ = 0
      · rw [n]
      · exact S 0 μ (Ne.symm n)
    refine ⟨γ 0 * M 0, ?_, ?_⟩
    · intro μ ν n
      rw [← S0 μ]
      have a1 : γ μ * M μ * (γ μ * γ ν) = γ μ * (M μ * (γ μ * γ ν)) := by grind
      have a2 : γ μ * -(γ μ * γ ν * M μ) = γ μ * -(γ μ * γ ν) * M μ := by grind
      have a3 : γ μ * γ ν * (γ μ * M μ) = γ μ * (γ ν * γ μ) * M μ := by grind
      rw [a1, (T μ ν n).1, a2, a3, C.anti ν μ (Ne.symm n)]
    · intro μ
      rw [← S0 μ]
      have : γ μ * (γ μ * M μ) = γ μ * γ μ * M μ := by grind
      rw [this, C.sq]; grind
  · rintro ⟨X, hX, hM⟩ μ ν n ρ
    have x := hX μ ν n
    have key : ∀ r s : A, r * (1 + γ μ * γ ν) = (1 + γ μ * γ ν) * s → r * X * (1 + γ μ * γ ν) = (1 + γ μ * γ ν) * (s * X) := by
      intro r s e
      have b1 : r * X * (1 + γ μ * γ ν) = r * (1 + γ μ * γ ν) * X + r * (X * (γ μ * γ ν) - γ μ * γ ν * X) := by grind
      rw [b1, e, x]; grind
    rw [hM ρ]
    have r1 : rot μ ν M ρ = rot μ ν γ ρ * X := by
      simp only [rot, hM]; split
      · rfl
      · split
        · grind
        · rfl
    rw [r1]; apply key
    have an := C.anti ν μ (Ne.symm n)
    by_cases h1 : ρ = μ
    · subst h1; simp only [rot, if_true]
      have : γ ρ * (1 + γ ρ * γ ν) = γ ρ + (γ ρ * γ ρ) * γ ν := by grind
      have t : (1 + γ ρ * γ ν) * γ ν = γ ν + γ ρ * (γ ν * γ ν) := by grind
      rw [this, t, C.sq, C.sq]; grind
    · by_cases h3 : ρ = ν
      · subst h3; simp only [rot, if_true, h1, if_false]
        have u : γ ρ * (1 + γ μ * γ ρ) = γ ρ + (γ ρ * γ μ) * γ ρ := by grind
        have t : (1 + γ μ * γ ρ) * -γ μ = - γ μ - γ μ * (γ ρ * γ μ) := by grind
        rw [u, t, an]
        have u : γ ρ + -(γ μ * γ ρ) * γ ρ = γ ρ - γ μ * (γ ρ * γ ρ) := by grind
        have t : -γ μ - γ μ * -(γ μ * γ ρ) = -γ μ + (γ μ * γ μ) * γ ρ := by grind
        rw [u, t, C.sq, C.sq]; grind
      · simp only [rot, h1, h3, if_false]
        have u : γ ρ * (1 + γ μ * γ ν) = γ ρ + (γ ρ * γ μ) * γ ν := by grind
        have t : (1 + γ μ * γ ν) * γ ρ = γ ρ + γ μ * (γ ν * γ ρ) := by grind
        rw [u, t, C.anti ρ μ h1, C.anti ν ρ (Ne.symm h3)]; grind
end

/-! ### Two derivatives with spinor indices: ψ̄ M_{μν} D_μ D_ν ψ, no symmetry in μν assumed -/
theorem fa4 {P : Fin 4 → Prop} (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3) : ∀ i, P i
  | 0 => h0 | 1 => h1 | 2 => h2 | 3 => h3

section
variable {A : Type} [Ring A]
theorem nc (a b c d m : A) : -(-(a * b) * -(c * d)) * m = -(a * (b * c) * d * m) := by
  first
  | grind
  | simp only [Ring.neg_mul, Ring.mul_neg, AddCommGroup.neg_neg, Semiring.mul_assoc]
def Cov2 (γ : Fin 4 → A) (M : Fin 4 → Fin 4 → A) : Prop := ∀ μ ν, μ ≠ ν → ∀ ρ σ,
  M ρ σ * (1 + γ μ * γ ν) = (1 + γ μ * γ ν) * rot μ ν (fun r => rot μ ν (M r) σ) ρ

variable (h2 : ∀ x : A, x + x = 0 → x = 0)
include h2 in
theorem two_same (B a b : A) (hB : B * B = -1) (e1 : a * (1 + B) = (1 + B) * b) (e2 : b * (1 + B) = (1 + B) * a) :
    a * B = B * a ∧ a = b := by
  have k1 : a * B - B * a = 0 := by
    apply h2
    have : a * B - B * a + (a * B - B * a) = (a * (1 + B) - (1 + B) * b) * (1 + B) + (1 + B) * (b * (1 + B) - (1 + B) * a)
        - a * (B * B - -1) + (B * B - -1) * a := by grind
    rw [this, e1, e2, hB]; grind
  have k2 : a - b = 0 := by
    apply h2
    have : a - b + (a - b) = (1 - B) * ((a * (1 + B) - (1 + B) * b) - (a * B - B * a)) + (B * B - -1) * (a - b) := by grind
    rw [this, e1, k1, hB]; grind
  constructor
  · have : a * B = (a * B - B * a) + B * a := by grind
    rw [this, k1]; grind
  · have : a = (a - b) + b := by grind
    rw [this, k2]; grind

/-- commuting with γ_0γ_k is enough -/
theorem even_of {γ : Fin 4 → A} (C : Cliff γ) (X : A) (h : ∀ k, k ≠ 0 → X * (γ 0 * γ k) = γ 0 * γ k * X) : Even γ X := by
  intro μ ν n
  by_cases a : μ = 0
  · subst a; exact h ν (Ne.symm n)
  · by_cases b : ν = 0
    · subst b; rw [C.anti μ 0 a]
      have := h μ a
      have e : X * -(γ 0 * γ μ) = -(X * (γ 0 * γ μ)) := by grind
      rw [e, this]; grind
    · have g : γ μ * γ ν = -(γ 0 * γ μ * (γ 0 * γ ν)) := by
        have : γ 0 * γ μ * (γ 0 * γ ν) = γ 0 * (γ μ * γ 0) * γ ν := by grind
        rw [this, C.anti μ 0 a]
        have : γ 0 * -(γ 0 * γ μ) * γ ν = -((γ 0 * γ 0) * (γ μ * γ ν)) := by grind
        rw [this, C.sq]; grind
      rw [g]
      have : X * -(γ 0 * γ μ * (γ 0 * γ ν)) = -(X * (γ 0 * γ μ) * (γ 0 * γ ν)) := by grind
      rw [this, h μ a]
      have : γ 0 * γ μ * X * (γ 0 * γ ν) = γ 0 * γ μ * (X * (γ 0 * γ ν)) := by grind
      rw [this, h ν b]; grind

include h2 in
/-- two-derivative bilinears: M_{μν} = X on the diagonal, γ_μγ_ν Y off it, X and Y commuting with all γ_μγ_ν -/
theorem cov2_form {γ : Fin 4 → A} (C : Cliff γ) (M : Fin 4 → Fin 4 → A) (h : Cov2 γ M) :
    ∃ X Y, Even γ X ∧ Even γ Y ∧ ∀ μ ν, M μ ν = if μ = ν then X else γ μ * γ ν * Y := by
  -- diagonal
  have D : ∀ μ ν, μ ≠ ν → M μ μ * (γ μ * γ ν) = γ μ * γ ν * M μ μ ∧ M μ μ = M ν ν := by
    intro μ ν n
    have e1 := h μ ν n μ μ
    have e2 := h μ ν n ν ν
    simp only [rot, if_true, Ne.symm n, if_false] at e1 e2
    have nn : - -M μ μ = M μ μ := by grind
    rw [nn] at e2
    exact two_same h2 _ _ _ (biv_sq C n) e1 e2
  have O : ∀ μ ν, μ ≠ ν → M μ ν * (γ μ * γ ν) = γ μ * γ ν * M μ ν ∧ M μ ν = - M ν μ := by
    intro μ ν n
    have e1 := h μ ν n μ ν
    have e2 := h μ ν n ν μ
    simp only [rot, if_true, Ne.symm n, if_false] at e1 e2
    have e2' : -M ν μ * (1 + γ μ * γ ν) = (1 + γ μ * γ ν) * M μ ν := by
      have : -M ν μ * (1 + γ μ * γ ν) = -(M ν μ * (1 + γ μ * γ ν)) := by grind
      rw [this, e2]; grind
    exact two_same h2 _ _ _ (biv_sq C n) e1 e2'
  -- rotating the first index from μ to ρ, ν fixed
  have R : ∀ μ ρ ν, μ ≠ ρ → ν ≠ μ → ν ≠ ρ →
      M μ ν * (γ μ * γ ρ) = -(γ μ * γ ρ * M μ ν) ∧ M ρ ν = -(γ μ * γ ρ * M μ ν) := by
    intro μ ρ ν n a b
    have e1 := h μ ρ n μ ν
    have e2 := h μ ρ n ρ ν
    simp only [rot, if_true, Ne.symm n, a, b, if_false] at e1 e2
    exact two_step h2 _ _ _ (biv_sq C n) e1 e2
  let y : Fin 4 → Fin 4 → A := fun μ ν => γ ν * γ μ * M μ ν
  have ym : ∀ μ ν, γ μ * γ ν * y μ ν = M μ ν := by
    intro μ ν
    have : γ μ * γ ν * (γ ν * γ μ * M μ ν) = γ μ * (γ ν * γ ν) * γ μ * M μ ν := by grind
    show γ μ * γ ν * (γ ν * γ μ * M μ ν) = _
    rw [this, C.sq]
    have : γ μ * 1 * γ μ * M μ ν = γ μ * γ μ * M μ ν := by grind
    rw [this, C.sq]; grind
  have y1 : ∀ μ ρ ν, μ ≠ ρ → ν ≠ μ → ν ≠ ρ → y ρ ν = y μ ν := by
    intro μ ρ ν n a b
    show γ ν * γ ρ * M ρ ν = γ ν * γ μ * M μ ν
    rw [(R μ ρ ν n a b).2, C.anti μ ρ n]
    have : γ ν * γ ρ * -(-(γ ρ * γ μ) * M μ ν) = γ ν * (γ ρ * γ ρ) * γ μ * M μ ν := by grind
    rw [this, C.sq]; grind
  have y2 : ∀ μ ν, μ ≠ ν → y ν μ = y μ ν := by
    intro μ ν n
    show γ μ * γ ν * M ν μ = γ ν * γ μ * M μ ν
    rw [(O μ ν n).2, C.anti μ ν n]; grind
  have Y0 : ∀ μ ν, μ ≠ ν → y μ ν = y 0 1 := by
    have a2 : y 2 1 = y 0 1 := y1 0 2 1 (by decide) (by decide) (by decide)
    have a3 : y 3 1 = y 0 1 := y1 0 3 1 (by decide) (by decide) (by decide)
    have b1 : y 1 2 = y 0 1 := (y2 2 1 (by decide)).trans a2
    have b2 : y 1 3 = y 0 1 := (y2 3 1 (by decide)).trans a3
    have b3 : y 0 2 = y 0 1 := (y1 1 0 2 (by decide) (by decide) (by decide)).trans b1
    have b4 : y 3 2 = y 0 1 := (y1 1 3 2 (by decide) (by decide) (by decide)).trans b1
    have b5 : y 0 3 = y 0 1 := (y1 1 0 3 (by decide) (by decide) (by decide)).trans b2
    have b6 : y 1 0 = y 0 1 := y2 0 1 (by decide)
    have b7 : y 2 0 = y 0 1 := (y2 0 2 (by decide)).trans b3
    have b8 : y 3 0 = y 0 1 := (y2 0 3 (by decide)).trans b5
    have b9 : y 2 3 = y 0 1 := (y2 3 2 (by decide)).trans b4
    apply fa4 <;> apply fa4 <;> intro n <;> first | exact absurd rfl n | assumption | rfl
  refine ⟨M 0 0, y 0 1, even_of C _ (fun k n => (D 0 k (Ne.symm n)).1), even_of C _ ?_, ?_⟩
  · intro k n
    by_cases k1 : k = 1
    · subst k1
      show γ 1 * γ 0 * M 0 1 * (γ 0 * γ 1) = γ 0 * γ 1 * (γ 1 * γ 0 * M 0 1)
      have e := (O 0 1 (by decide)).1
      have : γ 1 * γ 0 * M 0 1 * (γ 0 * γ 1) = γ 1 * γ 0 * (M 0 1 * (γ 0 * γ 1)) := by grind
      rw [this, e, C.anti 1 0 (by decide)]; grind
    · have e := (R 0 k 1 (Ne.symm n) (by decide) (Ne.symm k1)).1
      show γ 1 * γ 0 * M 0 1 * (γ 0 * γ k) = γ 0 * γ k * (γ 1 * γ 0 * M 0 1)
      have t1 : γ 1 * γ 0 * M 0 1 * (γ 0 * γ k) = γ 1 * γ 0 * (M 0 1 * (γ 0 * γ k)) := by grind
      have t2 : γ 1 * γ 0 * -(γ 0 * γ k * M 0 1) = -(γ 1 * (γ 0 * γ 0) * γ k * M 0 1) := by grind
      have t3 : γ 0 * γ k * (γ 1 * γ 0 * M 0 1) = γ 0 * (γ k * γ 1) * γ 0 * M 0 1 := by grind
      rw [t1, e, t2, t3, C.sq, C.anti k 1 k1]
      have t4 : γ 0 * -(γ 1 * γ k) * γ 0 * M 0 1 = -((γ 0 * γ 1) * (γ k * γ 0)) * M 0 1 := by grind
      rw [t4, C.anti 0 1 (by decide), C.anti k 0 n]
      have t5 : -(-(γ 1 * γ 0) * -(γ 0 * γ k)) * M 0 1 = -(γ 1 * (γ 0 * γ 0) * γ k * M 0 1) := nc _ _ _ _ _
      rw [t5, C.sq]
  · intro μ ν
    by_cases n : μ = ν
    · subst n; simp only [if_true]
      by_cases m : μ = 0
      · rw [m]
      · exact (D 0 μ (Ne.symm m)).2.symm
    · simp only [n, if_false]; rw [← Y0 μ ν n, ym]
end

/-! ### Part 2: 4×4 matrices over a commutative ring K with i² = -1, chiral representation -/
@[ext] structure Mat (K : Type) where
  e : Fin 4 → Fin 4 → K

section
variable {K : Type} [CommRing K]
attribute [local instance] Semiring.natCast Ring.intCast

def Dg (x : K) : Mat K := ⟨fun i j => if i = j then x else 0⟩
instance : Add (Mat K) := ⟨fun a b => ⟨fun i j => a.e i j + b.e i j⟩⟩
instance : Mul (Mat K) := ⟨fun a b => ⟨fun i j => a.e i 0 * b.e 0 j + a.e i 1 * b.e 1 j + a.e i 2 * b.e 2 j + a.e i 3 * b.e 3 j⟩⟩
instance : Neg (Mat K) := ⟨fun a => ⟨fun i j => - a.e i j⟩⟩
instance : Sub (Mat K) := ⟨fun a b => ⟨fun i j => a.e i j - b.e i j⟩⟩
instance : NatCast (Mat K) := ⟨fun n => Dg (n : K)⟩
instance : IntCast (Mat K) := ⟨fun n => Dg (n : K)⟩
instance (n : Nat) : OfNat (Mat K) n := ⟨Dg (OfNat.ofNat n)⟩
instance : SMul Nat (Mat K) := ⟨fun n a => (n : Mat K) * a⟩
instance : SMul Int (Mat K) := ⟨fun n a => (n : Mat K) * a⟩
def mpow (a : Mat K) : Nat → Mat K | 0 => 1 | n+1 => mpow a n * a
instance : HPow (Mat K) Nat (Mat K) := ⟨mpow⟩

theorem add_e (a b : Mat K) (i j) : (a + b).e i j = a.e i j + b.e i j := rfl
theorem mul_e (a b : Mat K) (i j) : (a * b).e i j = a.e i 0 * b.e 0 j + a.e i 1 * b.e 1 j + a.e i 2 * b.e 2 j + a.e i 3 * b.e 3 j := rfl
theorem neg_e (a : Mat K) (i j) : (-a).e i j = - a.e i j := rfl
theorem sub_e (a b : Mat K) (i j) : (a - b).e i j = a.e i j - b.e i j := rfl
theorem Dg_e (x : K) (i j) : (Dg x).e i j = if i = j then x else 0 := rfl
theorem zero_e (i j) : (0 : Mat K).e i j = 0 := by show (if i = j then (0:K) else 0) = 0; split <;> rfl
theorem one_e (i j) : (1 : Mat K).e i j = if i = j then 1 else 0 := rfl

theorem mext {a b : Mat K} (h : ∀ i j, a.e i j = b.e i j) : a = b := by
  cases a; cases b; congr; funext i j; exact h i j
theorem Dg_mul (x : K) (a : Mat K) (i j) : (Dg x * a).e i j = x * a.e i j := by
  revert i; apply fa4 <;> simp [mul_e, Dg_e] <;> grind
theorem mul_Dg (x : K) (a : Mat K) (i j) : (a * Dg x).e i j = x * a.e i j := by
  revert j; apply fa4 <;> simp [mul_e, Dg_e] <;> grind

instance : Ring (Mat K) where
  add_zero a := mext fun i j => by rw [add_e, zero_e]; grind
  add_comm a b := mext fun i j => by simp only [add_e]; grind
  add_assoc a b c := mext fun i j => by simp only [add_e]; grind
  mul_assoc a b c := mext fun i j => by simp only [mul_e]; grind
  mul_one a := mext fun i j => (mul_Dg 1 a i j).trans (by grind)
  one_mul a := mext fun i j => (Dg_mul 1 a i j).trans (by grind)
  left_distrib a b c := mext fun i j => by simp only [mul_e, add_e]; grind
  right_distrib a b c := mext fun i j => by simp only [mul_e, add_e]; grind
  zero_mul a := mext fun i j => by simp only [mul_e, zero_e]; grind
  mul_zero a := mext fun i j => by simp only [mul_e, zero_e]; grind
  pow_zero a := rfl
  pow_succ a n := rfl
  ofNat_succ n := mext fun i j => by
    show (if i = j then (OfNat.ofNat (n+1) : K) else 0) = (if i = j then (OfNat.ofNat n : K) else 0) + (if i = j then 1 else 0)
    split
    · exact Semiring.ofNat_succ n
    · grind
  ofNat_eq_natCast n := mext fun i j => by
    show (if i = j then (OfNat.ofNat n : K) else 0) = (if i = j then (n : K) else 0)
    split
    · exact Semiring.ofNat_eq_natCast n
    · rfl
  nsmul_eq_natCast_mul n a := rfl
  neg_add_cancel a := mext fun i j => by rw [add_e, neg_e, zero_e]; grind
  sub_eq_add_neg a b := mext fun i j => by rw [add_e, neg_e, sub_e]; grind
  neg_zsmul i a := mext fun k l => by
    show (Dg ((-i : Int) : K) * a).e k l = -(Dg (i : K) * a).e k l
    rw [Dg_mul, Dg_mul, Ring.intCast_neg]; grind
  zsmul_natCast_eq_nsmul n a := by
    show Dg (((n : Int)) : K) * a = Dg (n : K) * a
    rw [Ring.intCast_natCast]
  intCast_ofNat n := by
    show Dg ((OfNat.ofNat n : Int) : K) = Dg (OfNat.ofNat n)
    rw [Ring.intCast_ofNat]
  intCast_neg i := mext fun k l => by
    show (if k = l then ((-i : Int) : K) else 0) = -(if k = l then (i : K) else 0)
    split
    · exact Ring.intCast_neg i
    · grind

def v4 {T : Type} (a b c d : T) : Fin 4 → T := fun x => if x = 0 then a else if x = 1 then b else if x = 2 then c else d
theorem v0 {T : Type} (a b c d : T) : v4 a b c d 0 = a := rfl
theorem v1 {T : Type} (a b c d : T) : v4 a b c d 1 = b := rfl
theorem v2 {T : Type} (a b c d : T) : v4 a b c d 2 = c := rfl
theorem v3 {T : Type} (a b c d : T) : v4 a b c d 3 = d := rfl
def mat (a b c d : Fin 4 → K) : Mat K := ⟨v4 a b c d⟩

/-- γ_0 = [[0,1],[1,0]], γ_k = [[0,-iσ_k],[iσ_k,0]] -/
def gam (i : K) : Fin 4 → Mat K := v4
  (mat (v4 0 0 1 0) (v4 0 0 0 1) (v4 1 0 0 0) (v4 0 1 0 0))
  (mat (v4 0 0 0 (-i)) (v4 0 0 (-i) 0) (v4 0 i 0 0) (v4 i 0 0 0))
  (mat (v4 0 0 0 (-1)) (v4 0 0 1 0) (v4 0 1 0 0) (v4 (-1) 0 0 0))
  (mat (v4 0 0 (-i) 0) (v4 0 0 0 i) (v4 i 0 0 0) (v4 0 (-i) 0 0))
/-- diag(a,a,b,b): the coefficient a on one chirality, b on the other -/
def dg (a b : K) : Mat K := mat (v4 a 0 0 0) (v4 0 a 0 0) (v4 0 0 b 0) (v4 0 0 0 b)

/-- each γ_μ has one nonzero entry per row: row r, column pc μ r, value cf μ r -/
def pc : Fin 4 → Fin 4 → Fin 4 := v4 (v4 2 3 0 1) (v4 3 2 1 0) (v4 3 2 1 0) (v4 2 3 0 1)
def cf (i : K) : Fin 4 → Fin 4 → K := v4 (v4 1 1 1 1) (v4 (-i) (-i) i i) (v4 (-1) 1 1 (-1)) (v4 (-i) i i (-i))
theorem gam_e (i : K) : ∀ μ r k, (gam i μ).e r k = if k = pc μ r then cf i μ r else 0 := by
  apply fa4 <;> apply fa4 <;> apply fa4 <;> rfl
theorem gam_mul (i : K) (μ ν r k : Fin 4) :
    (gam i μ * gam i ν).e r k = if k = pc ν (pc μ r) then cf i μ r * cf i ν (pc μ r) else 0 := by
  simp only [mul_e, gam_e]
  generalize pc μ r = q; generalize cf i μ r = z
  revert q; apply fa4 <;> simp <;> grind

theorem gam_cliff (i : K) (hi : i * i = -1) : Cliff (gam i) := by
  constructor
  · intro μ; refine mext fun r k => ?_
    have p : ∀ μ r, pc μ (pc μ r) = r := by decide +kernel
    have z : ∀ μ r, cf i μ r * cf i μ (pc μ r) = 1 := by
      apply fa4 <;> apply fa4 <;> simp [cf, pc, v0, v1, v2, v3] <;> grind
    rw [gam_mul, p, z, one_e]
    by_cases h : k = r
    · subst h; rfl
    · rw [if_neg h, if_neg (Ne.symm h)]
  · intro μ ν n; refine mext fun r k => ?_
    have p : ∀ μ ν r, pc ν (pc μ r) = pc μ (pc ν r) := by decide +kernel
    have z : ∀ μ ν, μ ≠ ν → ∀ r, cf i μ r * cf i ν (pc μ r) = -(cf i ν r * cf i μ (pc ν r)) := by
      apply fa4 <;> apply fa4 <;> intro h <;> first | exact absurd rfl h | (apply fa4 <;> simp [cf, pc, v0, v1, v2, v3] <;> grind)
    rw [neg_e, gam_mul, gam_mul, p μ ν r, z μ ν n r]
    split
    · rfl
    · grind

/-- a 4×4 matrix commuting with all γ_μγ_ν is a number on each chirality -/
theorem even_dg (h2 : ∀ x : K, x + x = 0 → x = 0) (i : K) (hi : i * i = -1) (X : Mat K) (h : Even (gam i) X) :
    X = dg (X.e 0 0) (X.e 2 2) := by
  have q := fun k n a b => congrFun (congrFun (congrArg Mat.e (h 0 k n)) a) b
  simp only [mul_e] at q
  have k3 := q 3 (by decide)
  have k1 := q 1 (by decide)
  have k2 := q 2 (by decide)
  have x01 : X.e 0 1 = 0 := by apply h2; have := k3 0 1; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x02 : X.e 0 2 = 0 := by apply h2; have := k3 0 2; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x10 : X.e 1 0 = 0 := by apply h2; have := k3 1 0; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x13 : X.e 1 3 = 0 := by apply h2; have := k3 1 3; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x20 : X.e 2 0 = 0 := by apply h2; have := k3 2 0; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x23 : X.e 2 3 = 0 := by apply h2; have := k3 2 3; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x31 : X.e 3 1 = 0 := by apply h2; have := k3 3 1; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have x32 : X.e 3 2 = 0 := by apply h2; have := k3 3 2; simp [gam, mat, v0, v1, v2, v3] at this; grind
  have a1 := k1 0 2
  have a2 := k2 0 2
  have b1 := k1 2 0
  have b2 := k2 2 0
  have c1 := k2 0 1
  have c2 := k2 2 3
  simp [gam, mat, v0, v1, v2, v3] at a1 a2 b1 b2 c1 c2
  have x03 : X.e 0 3 = 0 := by apply h2; grind
  have x12 : X.e 1 2 = 0 := by apply h2; grind
  have x30 : X.e 3 0 = 0 := by apply h2; grind
  have x21 : X.e 2 1 = 0 := by apply h2; grind
  have x11 : X.e 1 1 = X.e 0 0 := by grind
  have x33 : X.e 3 3 = X.e 2 2 := by grind
  refine mext ?_
  apply fa4 <;> apply fa4 <;> simp [dg, mat, v0, v1, v2, v3, *]

/-- the block matrix with rows (0, Q), (R, 0): action of Σ iu p_μ γ_μ, times diag(a,a,b,b) -/
def kin (i : K) (M : Fin 4 → Mat K) (p : Fin 4 → K) : Mat K :=
  Dg (i * p 0) * M 0 + Dg (i * p 1) * M 1 + Dg (i * p 2) * M 2 + Dg (i * p 3) * M 3

/-- a·(one chirality) + b·(the other) is z + z'γ_5, z = (a+b)/2, z' = (b-a)/2 -/
theorem dg_gamma5 (i half a b : K) (hi : i * i = -1) (hh : half + half = 1) :
    dg a b = Dg (half * (a + b)) + Dg (half * (b - a)) * (gam i 0 * gam i 1 * (gam i 2 * gam i 3)) := by
  have g5 : gam i 0 * gam i 1 * (gam i 2 * gam i 3) = dg (-1) 1 := by
    refine mext ?_ <;> apply fa4 <;> apply fa4 <;> rw [mul_e] <;> simp only [gam_mul] <;>
      simp [pc, cf, dg, mat, v0, v1, v2, v3] <;> grind
  rw [g5]; refine mext ?_
  apply fa4 <;> apply fa4 <;> rw [add_e, Dg_mul] <;> simp [Dg_e, dg, mat, v0, v1, v2, v3] <;> grind

/-- SPINORS. A covariant one-derivative bilinear with 4×4 matrices M_μ has two coefficients a, b, one per chirality;
a covariant constant term N has two, m and n; with ∂_μ → iu p_μ the operator D = Σ iu p_μ M_μ + N satisfies
D·D' = (m n + a b p²)·1, so a, b, m, n enter the shell only through the mass M² = m n/(a b) -/
theorem spinor (h2 : ∀ x : K, x + x = 0 → x = 0) (i : K) (hi : i * i = -1) (M : Fin 4 → Mat K) (N : Mat K)
    (hM : Cov (gam i) M) (hN : ∀ μ ν, μ ≠ ν → N * (1 + gam i μ * gam i ν) = (1 + gam i μ * gam i ν) * N) :
    ∃ a b m n : K, (∀ μ, M μ = gam i μ * dg a b) ∧ N = dg m n ∧
      ∀ p, (kin i M p + N) * (dg n m - kin i M p)
        = Dg (m * n + a * b * (p 0 * p 0 + p 1 * p 1 + p 2 * p 2 + p 3 * p 3)) := by
  have m2 : ∀ x : Mat K, x + x = 0 → x = 0 := fun x h => mext fun r k => by
    rw [zero_e]; apply h2; rw [← add_e, h, zero_e]
  obtain ⟨X, hX, hMX⟩ := (cov1_iff m2 (gam_cliff i hi) M).1 hM
  have hNe : Even (gam i) N := by
    intro μ ν n
    have e := hN μ ν n
    have : N * (gam i μ * gam i ν) = N * (1 + gam i μ * gam i ν) - N := by grind
    rw [this, e]; grind
  refine ⟨X.e 0 0, X.e 2 2, N.e 0 0, N.e 2 2, ?_, even_dg h2 i hi N hNe, ?_⟩
  · intro μ; rw [hMX μ, ← even_dg h2 i hi X hX]
  · intro p
    rw [even_dg h2 i hi N hNe]
    have g : ∀ μ, M μ = gam i μ * dg (X.e 0 0) (X.e 2 2) := by intro μ; rw [hMX μ, ← even_dg h2 i hi X hX]
    simp only [kin, g]
    generalize X.e 0 0 = a, X.e 2 2 = b, N.e 0 0 = m, N.e 2 2 = n, p 0 = p0, p 1 = p1, p 2 = p2, p 3 = p3
    have kk : Dg (i * p0) * (gam i 0 * dg a b) + Dg (i * p1) * (gam i 1 * dg a b) + Dg (i * p2) * (gam i 2 * dg a b)
        + Dg (i * p3) * (gam i 3 * dg a b)
        = mat (v4 0 0 (b * (i * p0 + p3)) (b * (p1 - i * p2))) (v4 0 0 (b * (p1 + i * p2)) (b * (i * p0 - p3)))
          (v4 (a * (i * p0 - p3)) (a * (i * p2 - p1)) 0 0) (v4 (a * (-p1 - i * p2)) (a * (i * p0 + p3)) 0 0) := by
      refine mext ?_
      apply fa4 <;> apply fa4 <;> simp only [add_e, Dg_mul] <;>
        simp [mul_e, gam, dg, mat, v0, v1, v2, v3] <;> grind
    rw [kk]; refine mext ?_
    apply fa4 <;> apply fa4 <;> simp [mul_e, add_e, sub_e, Dg_e, dg, mat, v0, v1, v2, v3] <;> grind

/-- SPEED, spinors: at p_0 = iE the scalar m n + a b p² vanishes exactly when E² = M² + p⃗² -/
theorem spinor_shell (i a b m n w E p1 p2 p3 : K) (hi : i * i = -1) (hw : w * (a * b) = 1) :
    m * n + a * b * (i * E * (i * E) + p1 * p1 + p2 * p2 + p3 * p3) = 0
      ↔ E * E = m * n * w + (p1 * p1 + p2 * p2 + p3 * p3) := by
  constructor <;> intro e <;> grind
end

#print axioms cov1_iff
#print axioms cov2_form
#print axioms gam_cliff
#print axioms even_dg
#print axioms dg_gamma5
#print axioms spinor
#print axioms spinor_shell
