import OperationalF
import CharacterMatrix

/- Exact controls over two values. These are supplied mathematical
   experiments. Nothing here establishes the reachability of a protocol. -/
open Lean.Grind Std Exclusion FiniteRun OperationalF Separation BinaryChannel
open BinaryScores CharacterMatrix
namespace Controls

def bits2 : Space Bit where
  pts := [0,1]
  nd := by decide +kernel
  full := by decide +kernel

/-- A fresh label is drawn and its value copied to the content. -/
def source (q : Rat) (b : Bit) : Preparation Bit Rat where
  Label := Bit
  labels := bits2
  weight i := if i = b then q else 1-q
  component i z := if z = i then 1 else 0

def sample (q : Rat) (b : Bit) := draw bits2 (source q b)

def sumMenu (q : Rat) : Menu Bit Bit Bit Rat where
  allowed _ := True
  kernel b := withReferences (sample q b) 1 (fun x l => atom (pathSum x l))

theorem available (q : Rat) (b : Bit) : reads (sumMenu q) (sample q b) 1 :=
  ⟨b,_,id,True.intro,rfl,deterministic pathSum id 1 (fun _ _ _ => rfl)⟩

theorem detects (q : Rat) (h : mixed (source q 0) 0 ≠ mixed (source q 1) 0) :
    ¬indistinguishable (sumMenu q) (sample q 0) (sample q 1) := by
  intro eq
  have e := theorem_F bits2 bits2 (sumMenu q) (source q 0) (source q 1)
    0 0 (available q 0) (available q 1) eq
  exact h (congrFun e 0)

def bias : Rat := 3/4
def normalSample := sample bias

theorem ordinary_example :
    mass (normalSample 0) = 1 ∧ mass (normalSample 1) = 1 ∧
    ¬indistinguishable (sumMenu bias) (normalSample 0) (normalSample 1) ∧
    point (bind (normalSample 0) ((sumMenu bias).kernel 0)) 0 = 5/8 ∧
    point (bind (normalSample 1) ((sumMenu bias).kernel 0)) 0 = 3/8 :=
  ⟨by decide +kernel, by decide +kernel, detects bias (by decide +kernel), by decide +kernel, by decide +kernel⟩

theorem signed_example :
    mass (sample (3/2) 0) = 1 ∧ point (sample (3/2) 0) 1 < 0 ∧
    ¬indistinguishable (sumMenu (3/2)) (sample (3/2) 0) (sample (3/2) 1) :=
  ⟨by decide +kernel, by decide +kernel, detects (3/2) (by decide +kernel)⟩

/-- Taking the reference from the unknown preparation changes the test. -/
theorem changing_reference :
    ∀ z, point (bind (normalSample 0) ((sumMenu bias).kernel 0)) z =
         point (bind (normalSample 1) ((sumMenu bias).kernel 1)) z := by decide +kernel

/-- With only a uniform masking reference, both legal settings agree. -/
theorem uniform_mask :
    indistinguishable (sumMenu (1/2)) (normalSample 0) (normalSample 1) := by
  unfold indistinguishable
  change ∀ i : Bit, True → ∀ z : Bit, _ = _
  decide +kernel

/-- Couple the requested marginals so that the two sums are equiprobable. -/
def pairLaw (s t : Bit) : Run Cell Rat :=
  table grid (fun z =>
    ((if z.1 = s then 1 else 0) + (if z.2 = t then 1 else 0)) / 4)

theorem pair_first :
    ∀ s t : Bit, ∀ b, point (push (pairLaw s t) Prod.fst) b = point (normalSample s) b :=
  by decide +kernel

theorem pair_second :
    ∀ s t : Bit, ∀ b, point (push (pairLaw s t) Prod.snd) b = point (normalSample t) b :=
  by decide +kernel

def dependent (s t : Bit) : Coupling (normalSample s) (normalSample t) where
  joint := pairLaw s t
  target := from_points bits2 (pair_first s t)
  companion := from_points bits2 (pair_second s t)

theorem dependence_hides :
    (∀ s t z, point (push (dependent s t).joint (fun p => p.1 + p.2)) z = 1/2) ∧
    (∀ s t, point (dependent s t).joint (s,t) ≠
      point (product (normalSample s) (normalSample t)) (s,t)) := by decide +kernel

def corner (i z : Cell) : Rat := if i = z then 1 else 0

theorem corner_positive : stochastic grid corner := by
  rintro ⟨a,b⟩
  constructor
  · intro z
    unfold corner
    split <;> decide +kernel
  · rcases bits a with rfl|rfl <;> rcases bits b with rfl|rfl <;> decide +kernel

theorem corner_hidden : matched (evenSum corner) (oddSum corner) := by
  unfold matched
  decide +kernel

theorem corner_det :
    let m := trial (1/4) corner
    let d := corr m u x + corr m v y - 1
    0 < d^2 ∧ d^2 ≤ det (matrix m u v x y) :=
  determinant_bound _ (by decide +kernel) corner corner_positive corner_hidden (by decide +kernel)

def coordinate : Menu Bit Cell Bit Rat where
  allowed _ := True
  kernel b z := atom (if b = 0 then z.1 else z.2)

def evenHalf (z : Cell) := evenSum corner z / 2
def oddHalf (z : Cell) := oddSum corner z / 2

theorem parity_pair : matched evenHalf oddHalf ∧ evenHalf ≠ oddHalf := by
  constructor
  · unfold matched
    decide +kernel
  · intro h
    exact (by decide +kernel : evenHalf (0,0) ≠ oddHalf (0,0)) (congrFun h (0,0))

theorem local_equality :
    indistinguishable coordinate (table grid evenHalf) (table grid oddHalf) := by
  apply (binary_test coordinate _ _ parity_pair.1 parity_pair.2).mpr
  intro i _
  rcases bits i with rfl|rfl <;> unfold balanced <;> decide +kernel

theorem local_lottery : ∀ i, lottery bits2 (fun z => point (coordinate.kernel i z)) := by
  have hp : ∀ i, coordinate.allowed i →
      stochastic bits2 (fun z => point (coordinate.kernel i z)) := by
    rintro i _ ⟨a,b⟩
    rcases bits i with rfl|rfl <;> rcases bits a with rfl|rfl <;>
      rcases bits b with rfl|rfl <;> unfold probability <;> decide +kernel
  exact fun i => ((lottery_test bits2 coordinate hp _ _ parity_pair.1 parity_pair.2).mp
    local_equality) i True.intro

end Controls
