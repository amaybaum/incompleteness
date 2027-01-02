/- A local transmission identity in the eight-level axial reduction.
   Negative times are relative to a right-going encounter. -/
namespace Scatter

def pulse (z t : Int) : Int :=
  let k := 3*z-t
  let v := if k = 0 then 1 else if k = 2 then -2 else
           if k = 4 then 2 else if k = 6 then -1 else 0
  if t%2 = 0 then -v else v

def osc (t : Int) : Int :=
  if t % 4 = 0 then 1 else if t % 4 = 2 then -1 else 0

def correction (z t : Int) : Int :=
  if t ≤ -12 then (if z = 0 then osc t else 0)
  else if t ≥ -6 then (if z = -4 then osc t else 0)
  else if z = -12-t ∧ t ≤ -8 then 1
  else if z = -10-t ∧ -10 ≤ t then -1
  else 0

def field (z t : Int) := pulse z t + correction z t

def valid (x : Int → Int → Int) (z t : Int) : Prop :=
  x z (t+1) + x z (t-1) = (1+x (z-1) t+x (z+1) t)/3

instance (x : Int → Int → Int) (z t : Int) : Decidable (valid x z t) := by
  unfold valid
  infer_instance

theorem encounter :
    ∀ k : Fin 7, ∀ i : Fin 13, valid field (i.val-8 : Int) (k.val-12 : Int) := by
  decide +kernel

/-- The pulse outside the interaction zone has a finite local identity.
    The index is k = 3*z-t. All summands vanish outside -3 through 9. -/
def f (k : Int) : Int :=
  if k = 0 then 1 else if k = 2 then -2 else
  if k = 4 then 2 else if k = 6 then -1 else 0

def free (k : Int) : Prop :=
  -f (k-1) - f (k+1) = (1+f (k-3)+f (k+3))/3

instance (k : Int) : Decidable (free k) := by unfold free; infer_instance

theorem freeStep (k : Int) : free k := by
  by_cases bound : -3 ≤ k ∧ k ≤ 9
  · have table : ∀ i : Fin 13, free (i.val-3 : Int) := by decide +kernel
    let i : Fin 13 := ⟨(k+3).toNat, by omega⟩
    have eq : (i.val-3 : Int) = k := by dsimp [i]; omega
    exact eq ▸ table i
  · have zero : ∀ j : Int, (j < 0 ∨ 6 < j) → f j = 0 := by
      intro j h
      unfold f
      split <;> try omega
    unfold free
    rw [zero (k-1) (by omega), zero (k+1) (by omega),
        zero (k-3) (by omega), zero (k+3) (by omega)]
    decide

#print axioms encounter
#print axioms freeStep

def testSite (m : Int) := 168 + 272*m

/-- Separation in the repeating phase, for any positive station index.
    Relative to the primary round start. -/
theorem window (m L : Int) (positive : 1 ≤ m) (bit : L = 310 ∨ L = 514) :
    let z := testSite m
    let c := L + 52 - 4*m
    let d := 1628*(m+1) + 310
    let write := c+3*z-2
    let eraseT := d-3*(z-4)-2
    let read := 812*m+968
    write % 4 = 0 ∧ eraseT % 4 = 0 ∧ read % 4 = 0 ∧
    1628 < read ∧ eraseT-1628+800 < write ∧ write+300 < eraseT ∧
    (L = 310 → write+104 = read) ∧ (L = 514 → read+100 = write) := by
  unfold testSite
  omega

theorem unlimited (h : Int) (hh : 0 ≤ h) :
    let m := 1+404*h
    (812*m+1432)%1616 = 628 ∧
    1 ≤ (812*m+1432)/1616 ∧ (812*m+1432)/1616 ≤ m := by omega

#print axioms window
#print axioms unlimited
end Scatter
