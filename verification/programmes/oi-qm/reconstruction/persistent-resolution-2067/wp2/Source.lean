import Std

/- Local deterministic parts of SOURCE.md. An innovation and a setting
are fixed. No probability space, stationarity or access assumption is derived. -/
namespace StationarySource

/-- Index i is zero-based for setting and diagonal innovations. -/
theorem firstMismatch
    (x : Nat → Bool) (A C : Nat → Int → Bool)
    (localRule : ∀ n r, C n r =
       if A n r = x n then C (n+1) (r-1) else x n)
    (i k : Nat) (r : Int)
    (same : ∀ j : Nat, j < k → A (i+j) (r-j) = x (i+j))
    (last : A (i+k) (r-k) ≠ x (i+k)) :
    C i r = x (i+k) := by
  induction k generalizing i r with
  | zero =>
    simp at last
    rw [localRule, if_neg last, Nat.add_zero]
  | succ k ih =>
    have h0 := same 0 (by omega)
    simp at h0
    rw [localRule, if_pos h0]
    have he (j : Nat) : i+1+j = i+(j+1) := by omega
    have ht (j : Nat) : r-1-j = r-((j+1 : Nat) : Int) := by omega
    rw [← he k]
    apply ih
    · intro j hj
      rw [he, ht]
      exact same (j+1) (by omega)
    · rwa [he, ht]

theorem disjointInputs (s t n m : Int)
    (eq : (n, 2*s-n) = (m, 2*t-m)) : s = t := by
  have a := congrArg Prod.fst eq
  have b := congrArg Prod.snd eq
  simp at a b
  omega

/-- Delay 2n and the return link both take the advertised local inputs. -/
theorem timing (s n : Int) :
    (2*s-n)+2*n = 2*s+n ∧ 2*(s-1)+(n+1) = (2*s+n)-1 := by omega

/-- R_{s,n} gives the returning symbol, D_{s,n} the new payload.
The induction stops at the latest accepted request, regardless of the
previous state. -/
theorem response {P : Type} (accept : Nat → Bool) (data R : Nat → Nat → P)
    (load : ∀ s n, accept s = true → R s n = data s n)
    (pass : ∀ s n, accept (s+1) = false → R (s+1) n = R s (n+1))
    (s k n : Nat) (start : accept s = true)
    (quiet : ∀ i, 0 < i → i ≤ k → accept (s+i) = false) :
    R (s+k) n = data s (n+k) := by
  induction k generalizing n with
  | zero => exact load s n start
  | succ k ih =>
    have q := quiet (k+1) (by omega) (by omega)
    rw [← Nat.add_assoc] at q
    rw [← Nat.add_assoc, pass _ _ q, ih (n+1) (fun i h l => quiet i h (by omega))]
    congr 1
    omega

def digit (q : Int) (i : Nat) : Int :=
  if q ≥ i then 1 else if q ≤ -(i : Int) then -1 else 0

def update (q : Int) (i : Nat) : Int :=
  if digit q (i+1) = -1 then -1
  else if i = 1 then (if digit q 1 ≥ 0 then 1 else 0)
  else if digit q (i-1) = 1 then 1 else 0

/-- A positive carry uses the two adjacent input symbols or the first
two symbols at the tip, even for negative integers. -/
theorem signedCarry (q : Int) (i : Nat) (hi : 0 < i) :
    update q i = digit (q+1) i := by
  unfold update digit
  split <;> split <;> grind

/-- An active region grows at one site per step. The next site supplies
no pre-existing passive value to the growing region. This last assumption
is exactly the purge-before-read premise in PHYSICS.md. -/
theorem cone {S : Type} (left right : Nat → Nat → S)
    (origin : left 0 0 = right 0 0)
    (gate : ∀ t, (∀ j, j ≤ t → left t j = right t j) →
       ∀ j, j ≤ t+1 → left (t+1) j = right (t+1) j) :
    ∀ t j, j ≤ t → left t j = right t j := by
  intro t
  induction t with
  | zero =>
    intro j hj
    have : j = 0 := by omega
    rwa [this]
  | succ t ih => exact gate t ih

#print axioms firstMismatch
#print axioms disjointInputs
#print axioms timing
#print axioms response
#print axioms signedCarry
#print axioms cone
end StationarySource
