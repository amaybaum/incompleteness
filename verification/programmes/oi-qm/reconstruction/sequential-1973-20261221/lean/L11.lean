import Std

open Std Lean.Grind

/- A finite thermal budget. The test needs a common count of additive
   contributions and an independently controlled upper bound on their sum. -/
namespace ThermalBudget
attribute [local instance] Semiring.natCast

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]

/-- Signed hot-minus-cold energy change at one frequency. -/
def change (w x y : R) : R := w * y - w * x

/-- The energy defect associated with the zero-coefficient balance residual. -/
def defect (w x y : R) : R := w * (2*x*y - x^2) / x

theorem residual (w x y : R) (hx : 0 < x) :
    defect w x y = 2*w*y - w*x := by
  unfold defect
  have h := Field.div_mul_cancel (x := w * (2*x*y - x^2)) (Preorder.ne_of_gt hx)
  grind

theorem invariant (w x y : R) (hx : 0 < x) (h : 2*x*y = x^2) :
    2*w*y = w*x := by
  have g := residual w x y hx
  unfold defect at g
  rw [h] at g
  grind

theorem allowance (w x y X Y u v : R) (hx : 0 < x) (hy : 0 < y)
    (hot : -u ≤ defect w y Y) (cold : defect w x X ≤ v) :
    change w x y - (u + v) ≤ change (2*w) X Y := by
  rw [residual w y Y hy] at hot
  rw [residual w x X hx] at cold
  unfold change
  grind

/-- Sum over indices strictly below n. -/
def total (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => total f n + f n

/-- At n≥1 the last summand is zero. No edge error beyond n−2 contributes. -/
def weighted (e : Nat → R) (n : Nat) : R :=
  total (fun j : Nat => ((n:R) - 1 - (j:R)) * e j) n

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem totalAdd (f g : Nat → R) (n : Nat) :
    total (fun j => f j + g j) n = total f n + total g n := by
  induction n with
  | zero => simp [total, Semiring.add_zero]
  | succ n ih => simp only [total, ih]; grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem nextWeight (e : Nat → R) (n : Nat) :
    weighted e (n+1) = weighted e n + total e n := by
  unfold weighted
  rw [total, Semiring.natCast_succ, ← totalAdd]
  have h : (fun j : Nat => ((n:R)+1-1-(j:R))*e j) =
      (fun j : Nat => ((n:R)-1-(j:R))*e j + e j) := by
    funext j
    grind
  rw [h]
  grind

/-- The freely signed candidate saturating all lower constraints. -/
def envelope (d : R) (e : Nat → R) (j : Nat) : R := d - total e j

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem sumEnvelope (d : R) (e : Nat → R) (n : Nat) :
    total (envelope d e) n = (n:R)*d - weighted e n := by
  induction n with
  | zero => simp only [weighted, total, Semiring.natCast_zero]; grind
  | succ n ih =>
    rw [total, ih, nextWeight, Semiring.natCast_succ]
    unfold envelope
    grind

/-- Only the n−1 available edges are required. The empty case needs no edge. -/
def Edges (u e : Nat → R) (n : Nat) : Prop :=
  ∀ j, j+1 < n → u j - e j ≤ u (j+1)

theorem pointwise (u e : Nat → R) (d : R) (n : Nat) (start : d ≤ u 0)
    (edges : Edges u e n) (j : Nat) (hj : j < n) :
    envelope d e j ≤ u j := by
  unfold envelope
  induction j with
  | zero => rw [total]; grind
  | succ j ih =>
    have a := edges j hj
    have b := ih (by omega)
    rw [total]
    grind

theorem totalMono (u v : Nat → R) (n : Nat) (h : ∀ j, j < n → u j ≤ v j) :
    total u n ≤ total v n := by
  induction n with
  | zero => rw [total, total]; grind
  | succ n ih =>
    have a := ih (fun j hj => h j (by omega))
    have b := h n (by omega)
    rw [total, total]
    grind

theorem robust (u e : Nat → R) (d B : R) (n : Nat) (start : d ≤ u 0)
    (edges : Edges u e n) (cap : total u n ≤ B) :
    (n:R)*d - weighted e n ≤ B := by
  have a := totalMono (envelope d e) u n (pointwise u e d n start edges)
  rw [sumEnvelope] at a
  grind

/-- Sharp with only the one-sided inequalities, including an upper budget. -/
theorem feasible (e : Nat → R) (d B : R) (n : Nat) :
    (∃ u, d ≤ u 0 ∧ Edges u e n ∧ total u n ≤ B) ↔
    (n:R)*d - weighted e n ≤ B := by
  constructor
  · rintro ⟨u, a, b, c⟩
    exact robust u e d B n a b c
  · intro h
    refine ⟨envelope d e, ?_, ?_, ?_⟩
    · unfold envelope; rw [total]; grind
    · intro j _
      unfold envelope
      rw [total]
      grind
    · rw [sumEnvelope]; exact h

theorem exactChain (u : Nat → R) (d B : R) (n : Nat) (start : d ≤ u 0)
    (same : ∀ j, j+1 < n → u j = u (j+1)) (cap : total u n ≤ B) :
    (n:R)*d ≤ B := by
  have s : Edges u (fun _ => 0) n := by
    intro j hj
    have a := same j hj
    grind
  have h := robust u (fun _ => 0) d B n start s cap
  have z : ∀ k, total (fun _ => (0:R)) k = 0 := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih => rw [total, ih]; grind
  unfold weighted at h
  simp only [Semiring.mul_zero, z] at h
  grind

/-- Positive actions are required on the contributing lower links. -/
theorem thermal (w cold hot : Nat → R) (d B : R) (n : Nat)
    (links : ∀ j, j+1 < n → w (j+1) = 2*w j ∧ 0 < cold j ∧ 0 < hot j ∧
      2*cold j*cold (j+1) = cold j ^ 2 ∧ 2*hot j*hot (j+1) = hot j ^ 2)
    (start : d ≤ change (w 0) (cold 0) (hot 0))
    (cap : total (fun j => change (w j) (cold j) (hot j)) n ≤ B) :
    (n:R)*d ≤ B := by
  apply exactChain _ d B n start _ cap
  intro j hj
  obtain ⟨a, b, c, f, g⟩ := links j hj
  have h := invariant (w j) _ _ b f
  have k := invariant (w j) _ _ c g
  unfold change
  rw [a, h, k]

theorem finiteWitness (arch : ∀ x : R, ∃ n : Nat, x < (n:R))
    (d B : R) (hd : 0 < d) : ∃ n : Nat, B < (n:R)*d := by
  obtain ⟨n, h⟩ := arch (B/d)
  have g := OrderedRing.mul_lt_mul_of_pos_right h hd
  rw [Field.div_mul_cancel (Preorder.ne_of_gt hd)] at g
  exact ⟨n, g⟩

/-- A second, sharper rule when every thermal increment must be nonnegative. -/
def clipped [DecidableLE R] (d : R) (e : Nat → R) (j : Nat) : R :=
  if envelope d e j ≤ 0 then 0 else envelope d e j

theorem nonnegative [DecidableLE R] (e : Nat → R) (d B : R) (n : Nat)
    (errors : ∀ j, j+1 < n → 0 ≤ e j) :
    (∃ u, d ≤ u 0 ∧ Edges u e n ∧ (∀ j, j < n → 0 ≤ u j) ∧ total u n ≤ B) ↔
    total (clipped d e) n ≤ B := by
  constructor
  · rintro ⟨u, a, b, c, g⟩
    have h : ∀ j, j < n → clipped d e j ≤ u j := by
      intro j hj
      unfold clipped
      split
      · exact c j hj
      · exact pointwise u e d n a b j hj
    have k := totalMono (clipped d e) u n h
    grind
  · intro cap
    refine ⟨clipped d e, ?_, ?_, ?_, cap⟩
    · unfold clipped envelope; rw [total]; split <;> grind
    · intro j hj
      have p := errors j hj
      unfold clipped envelope
      rw [total]
      split <;> split <;> grind
    · intro j _
      unfold clipped
      split <;> grind


/-- A nonuniform audit can omit modes by assigning them zero weight.
    The missing contribution is bounded below by −C. The edge assumptions
    still cover all links to counted modes. -/
theorem audit (u e c : Nat → R) (d B C other : R) (n : Nat) (start : d ≤ u 0)
    (edges : Edges u e n) (weights : ∀ j, j < n → 0 ≤ c j)
    (hidden : -C ≤ other) (cap : total (fun j => c j * u j) n + other ≤ B) :
    total (fun j => c j * envelope d e j) n ≤ B + C := by
  have h := totalMono (fun j => c j * envelope d e j) (fun j => c j * u j) n
    (fun j hj => OrderedRing.mul_le_mul_of_nonneg_left
      (pointwise u e d n start edges j hj) (weights j hj))
  grind

/-- One-sided hot and cold energy defects suffice simultaneously. -/
theorem thermalWindow (w cold hot u v : Nat → R) (d B : R) (n : Nat)
    (links : ∀ j, j+1 < n → w (j+1) = 2*w j ∧ 0 < cold j ∧ 0 < hot j ∧
      -u j ≤ defect (w j) (hot j) (hot (j+1)) ∧
      defect (w j) (cold j) (cold (j+1)) ≤ v j)
    (start : d ≤ change (w 0) (cold 0) (hot 0))
    (cap : total (fun j => change (w j) (cold j) (hot j)) n ≤ B) :
    (n:R)*d - weighted (fun j => u j + v j) n ≤ B := by
  refine robust (fun j => change (w j) (cold j) (hot j)) _ _ _ _ start ?_ cap
  intro j hj
  obtain ⟨a, b, c, f, g⟩ := links j hj
  dsimp only
  rw [a]
  exact allowance _ _ _ _ _ _ _ b c f g
#check change
#print axioms change
#check defect
#print axioms defect
#check residual
#print axioms residual
#check invariant
#print axioms invariant
#check allowance
#print axioms allowance
#check total
#print axioms total
#check weighted
#print axioms weighted
#check totalAdd
#print axioms totalAdd
#check nextWeight
#print axioms nextWeight
#check envelope
#print axioms envelope
#check sumEnvelope
#print axioms sumEnvelope
#check Edges
#print axioms Edges
#check pointwise
#print axioms pointwise
#check totalMono
#print axioms totalMono
#check robust
#print axioms robust
#check feasible
#print axioms feasible
#check exactChain
#print axioms exactChain
#check thermal
#print axioms thermal
#check finiteWitness
#print axioms finiteWitness
#check clipped
#print axioms clipped
#check nonnegative
#print axioms nonnegative
#check audit
#print axioms audit
#check thermalWindow
#print axioms thermalWindow

end ThermalBudget
