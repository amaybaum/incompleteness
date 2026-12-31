import Std

/-!
Binary second-order propagation. A site has one forward neighbour
and a list of other neighbours. The two initial slices have indices
0 (previous) and 1 (current). Tick t at a probe means slice t+1.
-/
namespace BinaryWave

variable {V : Type}

structure Space (V : Type) where
  up : V → V
  rest : V → List V
  height : V → Int
  color : V → Nat
  rise : ∀ i, height (up i) = height i + 1
  low : ∀ i j, j ∈ rest i → height j ≤ height i
  flip : ∀ i, (color (up i)) % 2 ≠ color i % 2
  flipRest : ∀ i j, j ∈ rest i → color j % 2 ≠ color i % 2

def parity (f : V → Bool) : List V → Bool
  | [] => false
  | i::xs => f i ^^ parity f xs

theorem par_eq {f g : V → Bool} (xs : List V)
    (h : ∀ j, j ∈ xs → f j = g j) : parity f xs = parity g xs := by
  induction xs with
  | nil => rfl
  | cons i tail ih =>
    rw [parity, parity, h i (by simp), ih (by intros; apply h; simp_all)]

def Evolves (S : Space V) (x : Nat → V → Bool) : Prop :=
  ∀ t i, x (t+2) i = (x (t+1) (S.up i) ^^ parity (x (t+1)) (S.rest i) ^^ x t i)

def along (S : Space V) : Nat → V → V
  | 0, i => i
  | t+1, i => along S t (S.up i)

variable {S : Space V} {x y : Nat → V → Bool}

theorem front (ex : Evolves S x) (ey : Evolves S y)
    (prev : ∀ i, x 0 i = y 0 i) (b : Int)
    (same : ∀ i, S.height i < b → x 1 i = y 1 i) (t : Nat) :
    (∀ i, S.height i + t ≤ b → x t i = y t i) ∧
    (∀ i, S.height i + t < b → x (t+1) i = y (t+1) i) ∧
    (∀ i, S.height i + t = b →
      (x (t+1) i ^^ y (t+1) i) =
      (x 1 (along S t i) ^^ y 1 (along S t i))) := by
  induction t with
  | zero =>
    exact ⟨fun i _ => prev i, fun i h => same i (by omega), fun _ _ => rfl⟩
  | succ t ih =>
    have sides (i : V) (h : S.height i + t + 1 ≤ b) :
        parity (x (t+1)) (S.rest i) = parity (y (t+1)) (S.rest i) := by
      apply par_eq
      intro j hj
      have u := S.low i j hj
      exact ih.2.1 j (by omega)
    refine ⟨fun i h => ih.2.1 i (by omega), ?_, ?_⟩
    · intro i h
      have rise := S.rise i
      rw [ex t i, ey t i, ih.1 i (by omega), sides i (by omega), ih.2.1 (S.up i) (by omega)]
    · intro i h
      have rise := S.rise i
      have cancel (a b c d : Bool) :
          ((a ^^ c ^^ d) ^^ (b ^^ c ^^ d)) = (a ^^ b) := by
        cases a <;> cases b <;> cases c <;> cases d <;> rfl
      rw [ex t i, ey t i, ih.1 i (by omega), sides i (by omega), cancel, along]
      exact ih.2.2 (S.up i) (by omega)

/-- An initial change confined to the even colour cannot affect any
odd tick read from that colour. -/
theorem otherPhase (ex : Evolves S x) (ey : Evolves S y)
    (prev : ∀ i, x 0 i = y 0 i)
    (same : ∀ i, S.color i % 2 = 1 → x 1 i = y 1 i) (t : Nat) :
    (∀ i, (S.color i + t) % 2 = 0 → x t i = y t i) ∧
    (∀ i, (S.color i + t) % 2 = 1 → x (t+1) i = y (t+1) i) := by
  induction t with
  | zero => exact ⟨fun i _ => prev i, fun i h => same i (by omega)⟩
  | succ t ih =>
    refine ⟨fun i h => ih.2 i (by omega), ?_⟩
    intro i h
    have side : parity (x (t+1)) (S.rest i) = parity (y (t+1)) (S.rest i) := by
      apply par_eq
      intro j hj
      have u := S.flipRest i j hj
      exact ih.2 j (by omega)
    have f := S.flip i
    rw [ex t i, ey t i, ih.1 i (by omega), side, ih.2 (S.up i) (by omega)]

/-- The six-neighbour cubic instance on the infinite grid. -/
abbrev Site := Int × Int × Int

def cube : Space Site where
  up := fun (a,b,c) => (a+1,b,c)
  rest := fun (a,b,c) => [(a-1,b,c),(a,b+1,c),(a,b-1,c),(a,b,c+1),(a,b,c-1)]
  height := Prod.fst
  color := fun (a,b,c) => ((a+b+c)%2).toNat
  rise := by intro i; rfl
  low := by
    rintro ⟨a,b,c⟩ j hj
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    rcases hj with rfl|rfl|rfl|rfl|rfl <;> simp <;> omega
  flip := by rintro ⟨a,b,c⟩; dsimp; omega
  flipRest := by
    rintro ⟨a,b,c⟩ j hj
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hj
    rcases hj with rfl|rfl|rfl|rfl|rfl <;> dsimp <;> omega

theorem odd {x y : Nat → Site → Bool} (ex : Evolves cube x) (ey : Evolves cube y)
    (prev : ∀ i, x 0 i = y 0 i)
    (same : ∀ i, cube.color i % 2 = 1 → x 1 i = y 1 i) (j : Nat) :
    x (2*j+1+1) (0,0,0) = y (2*j+1+1) (0,0,0) := by
  apply (otherPhase ex ey prev same (2*j+1)).2
  change (0 + (2*j+1)) % 2 = 1
  omega

#print axioms front
#print axioms otherPhase
#print axioms cube
#print axioms odd

end BinaryWave
