import Std

/- An arbitrary update on a field of bits, extended by a waste conveyor
and an independent innovation conveyor. Index zero is the active port.
The theorem proves invertibility. It makes no graph or randomness claim. -/
namespace ReversibleBelts

abbrev Field (I : Type) := I → Bool
structure World (I : Type) where
  work : Field I
  belt : Int → Field I
  noise : Int → Field I

variable {I : Type} (rule : Field I → Field I → Field I)

def forward (w : World I) : World I where
  work := fun j => w.belt 0 j ^^ rule w.work (w.noise 0) j
  belt := fun i => if i = 1 then w.work else w.belt (i-1)
  noise := fun i => w.noise (i-1)

def backward (w : World I) : World I where
  work := w.belt 1
  belt := fun i => if i = 0 then (fun j => w.work j ^^ rule (w.belt 1) (w.noise 1) j)
                   else w.belt (i+1)
  noise := fun i => w.noise (i+1)

private theorem cancel (a b : Bool) : ((a ^^ b) ^^ b) = a := by
  cases a <;> cases b <;> rfl

theorem left (w : World I) : backward rule (forward rule w) = w := by
  cases w with
  | mk x b r =>
    simp only [backward, forward, if_true, Int.sub_self]
    congr 1
    · funext i
      by_cases h : i = 0
      · simp [h]
      · have h' : i+1 ≠ 1 := by omega
        simp [h, h']
    · funext i
      simp

theorem right (w : World I) : forward rule (backward rule w) = w := by
  cases w with
  | mk x b r =>
    simp only [forward, backward, if_true, Int.zero_add]
    congr 1
    · funext j
      exact cancel _ _
    · funext i
      by_cases h : i = 1
      · simp [h]
      · have h' : i-1 ≠ 0 := by omega
        simp [h, h']
    · funext i
      simp

def run : Nat → World I → World I
  | 0, w => w
  | n+1, w => forward rule (run n w)

theorem shifted (w : World I) (n : Nat) (i : Int) (h : i ≤ 0) :
    (run rule n w).belt i = w.belt (i-n) := by
  induction n generalizing i with
  | zero => simp [run]
  | succ n ih =>
    have e : i-1-(n : Int) = i-((n+1 : Nat) : Int) := by omega
    simp only [run, forward, if_neg (show i ≠ 1 by omega)]
    rw [ih (i-1) (by omega), e]

theorem clean (w : World I) (n : Nat)
    (h : ∀ i, i ≤ 0 → w.belt i = fun _ => false) :
    (run rule (n+1) w).work =
      rule (run rule n w).work ((run rule n w).noise 0) := by
  funext j
  change ((run rule n w).belt 0 j ^^ _) = _
  rw [shifted rule w n 0 (by omega), h _ (by omega)]
  simp

#print axioms left
#print axioms right
#print axioms clean
end ReversibleBelts
