import Std

/-!
Each leaf contains two nonnegative integer weights. The certificate uses
natural arithmetic, so rational input probabilities may be scaled once.
The lower bound holds even without requiring the tests to be affine.
-/

namespace StockSurvey

inductive Survey where
  | line (a b : Nat)
  | split (l r : Survey)

namespace Survey

def pairs : Survey → Nat
  | line _ _ => 1
  | split l r => pairs l + pairs r

def cost : Survey → Nat
  | line a b => min a b
  | split l r => cost l + cost r

def capped (t : Nat) : Survey → Nat
  | line a b => min a t + min b t
  | split l r => capped t l + capped t r

def straddles (t : Nat) : Survey → Prop
  | line a b => min a b ≤ t ∧ t ≤ max a b
  | split l r => straddles t l ∧ straddles t r

theorem bound (s : Survey) (t : Nat) :
    s.capped t ≤ s.cost + t * s.pairs := by
  induction s with
  | line a b =>
    simp only [capped, cost, pairs, Nat.mul_one]
    omega
  | split l r hl hr =>
    simp only [capped, cost, pairs, Nat.mul_add]
    omega

theorem sharp_iff (s : Survey) (t : Nat) :
    s.capped t = s.cost + t * s.pairs ↔ s.straddles t := by
  induction s with
  | line a b =>
    simp only [capped, cost, pairs, Nat.mul_one, straddles]
    omega
  | split l r hl hr =>
    have ll := l.bound t
    have rr := r.bound t
    simp only [capped, cost, pairs, Nat.mul_add, straddles, ← hl, ← hr]
    omega

theorem compare (s ref : Survey) (t : Nat) (clean : ref.straddles t)
    (sameCount : s.pairs = ref.pairs) (sameCap : s.capped t = ref.capped t) :
    ref.cost ≤ s.cost ∧ (ref.cost = s.cost ↔ s.straddles t) := by
  have hr := (ref.sharp_iff t).mpr clean
  have h := s.bound t
  rw [← s.sharp_iff t, sameCap, sameCount] at *
  omega

end Survey

/-! The witness consists of the seven-digit labels carrying one unit each. -/

def supported : List Nat :=
  [0, 7, 11, 13, 14, 15, 19, 21, 22, 23, 25, 26, 27, 28, 29, 30,
   35, 37, 38, 39, 41, 42, 43, 44, 45, 46, 49, 50, 51, 52, 53, 54,
   56, 57, 58, 60, 63, 75, 77, 78, 83, 85, 86, 89, 90, 91, 92, 93,
   94, 99, 101, 102, 105, 106, 107, 108, 109, 110, 113, 114, 115, 116, 117, 118]

def parity7 (x : Nat) : Nat :=
  (x + x / 2 + x / 4 + x / 8 + x / 16 + x / 32 + x / 64) % 2

def highCount (row : Nat) : Nat :=
  supported.foldl (fun c x => c + parity7 (x &&& row)) 0

theorem in_range : supported.length = 64 ∧ supported.Nodup ∧
    supported.all (· < 128) = true := by
  decide +kernel

theorem unequal : ∀ i : Fin 127, highCount (i.val + 1) ≠ 32 := by
  decide +kernel

/-- Any root split whose child totals are those of the indicated test
    loses at least one unit. Orient the high-parity child to the left. -/
theorem obstructed (i : Fin 127) (l r : Survey)
    (left : l.pairs = 32) (right : r.pairs = 32)
    (high : l.capped 1 = highCount (i.val + 1))
    (all : l.capped 1 + r.capped 1 = 64) :
    1 ≤ (Survey.split l r).cost := by
  have lb := l.bound 1
  have rb := r.bound 1
  have h := unequal i
  simp only [Nat.one_mul] at lb rb
  simp only [Survey.cost]
  omega

/-- Positive indices number the nodes like a binary heap. -/
def rows : List Nat :=
  [0, 65, 1, 9, 6, 8, 6, 3, 8, 2, 2, 18, 17, 2, 16, 1,
   16, 16, 24, 24, 20, 16, 4, 2, 2, 1, 16, 16, 5, 4, 4, 20,
   2, 32, 32, 2, 32, 8, 32, 8, 32, 4, 4, 32, 2, 32, 4, 32,
   32, 1, 32, 2, 32, 1, 32, 1, 32, 1, 32, 1, 16, 16, 32, 4]

def mask : Nat := 0x7e7e687e686800977e7ee87ee8e881

def weight (x : Nat) : Nat := if mask.testBit x then 1 else 0

theorem same_support : supported = (List.range 128).filter mask.testBit := by
  decide +kernel

def twiceFixed (d : Nat) : Nat :=
  supported.foldl (fun z x => z + weight (x ^^^ d)) 0

theorem best_fixed :
    twiceFixed 9 = 30 ∧ ∀ i : Fin 127, 30 ≤ twiceFixed (i.val + 1) := by
  decide +kernel

/-- A malformed leaf or missing command rejects the program. -/
def replay (pay : Nat → Nat) : Nat → Nat → List Nat → Option Nat
  | 0, _, [a,b] => some (min (pay a) (pay b))
  | 0, _, _ => none
  | d+1, i, xs => do
    let row ← rows[i]?
    let lo ← replay pay d (2*i) (xs.filter (fun x => parity7 (x &&& row) == 0))
    let hi ← replay pay d (2*i+1) (xs.filter (fun x => parity7 (x &&& row) == 1))
    return lo + hi

theorem achieved : replay weight 6 1 (List.range 128) = some 1 := by
  decide +kernel

/-- The same support with all seven marginal laws fair. -/
def countSix (x : Nat) : Nat :=
  x % 2 + (x / 2) % 2 + (x / 4) % 2 + (x / 8) % 2 +
    (x / 16) % 2 + (x / 32) % 2

def weighted (x : Nat) : Nat :=
  if weight x = 0 then 0
  else if x = 0 then 9
  else if 64 ≤ x ∧ countSix x = 3 then 2
  else 1

def total (pay : Nat → Nat) : Nat :=
  (List.range 128).foldl (fun z x => z + pay x) 0

theorem fair_stock :
    (∀ i : Fin 128, min (weighted i.val) 1 = weight i.val) ∧
    total weighted = 90 ∧
    ∀ j : Fin 7, total (fun x => if x.testBit j.val then weighted x else 0) = 45 := by
  decide +kernel

theorem fair_program : replay weighted 6 1 (List.range 128) = some 1 ∧
    total (fun x => min (weighted x) (weighted (x ^^^ 11))) = 30 := by
  decide +kernel

end StockSurvey

#print axioms StockSurvey.Survey.bound
#print axioms StockSurvey.Survey.sharp_iff
#print axioms StockSurvey.Survey.compare
#print axioms StockSurvey.in_range
#print axioms StockSurvey.unequal
#print axioms StockSurvey.obstructed
#print axioms StockSurvey.same_support
#print axioms StockSurvey.best_fixed
#print axioms StockSurvey.achieved
#print axioms StockSurvey.fair_stock
#print axioms StockSurvey.fair_program
