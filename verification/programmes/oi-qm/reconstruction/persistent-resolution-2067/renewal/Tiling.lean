import Std

/-! Integer tiling and rational comparison steps for the copying tests.
The input tiles need not be in decreasing order. -/
namespace Renewal

def inside (a w z : Nat) : Nat := if a ≤ z ∧ z < a+w then 1 else 0

def hits (a z : Nat) : List Nat → Nat
  | [] => 0
  | w :: ws => inside a w z + hits (a+w) z ws

/-- Count all ways the short interval can produce a given minimum. -/
theorem cover (ws : List Nat) (a z : Nat) :
    hits a z ws = inside a ws.sum z := by
  induction ws generalizing a with
  | nil => simp [inside,hits,show ¬ (a ≤ z ∧ z < a) by omega]
  | cons w ws ih =>
    rw [hits, ih, List.sum_cons]
    unfold inside
    split <;> split <;> split <;> omega

/-- Taking the largest power first and the remainder next gives an
integer width partition. Each bit position is used at most once. -/
def tiles (w : Nat) : Nat → List Nat
  | 0 => []
  | k+1 =>
    if w < 2^k then tiles w k
    else 2^k :: tiles (w-2^k) k

theorem digits (w k : Nat) (hw : w < 2^k) :
    (tiles w k).sum = w ∧ (tiles w k).Nodup ∧
      ∀ u, u ∈ tiles w k → ∃ j < k, u = 2^j := by
  induction k generalizing w with
  | zero =>
    simp only [Nat.pow_zero] at hw
    have : w = 0 := by omega
    simp [tiles,this]
  | succ k ih =>
    rw [tiles]
    split
    · rename_i h
      obtain ⟨sm,nd,mem⟩ := ih w h
      refine ⟨sm,nd,?_⟩
      intro u hu
      obtain ⟨j,lt,p⟩ := mem u hu
      exact ⟨j,by omega,p⟩
    · rename_i h
      rw [Nat.pow_succ] at hw
      obtain ⟨sm,nd,mem⟩ := ih (w-2^k) (by omega)
      refine ⟨by rw [List.sum_cons, sm]; omega,List.nodup_cons.mpr ⟨?_,nd⟩,?_⟩
      · intro occurs
        obtain ⟨j,lt,e⟩ := mem _ occurs
        have smaller : (2:Nat)^j < 2^k := Nat.pow_lt_pow_right (by omega) lt
        omega
      · intro u hu
        rcases List.mem_cons.mp hu with h|a
        · exact ⟨k,by omega,h⟩
        · obtain ⟨j,lt,p⟩ := mem u a
          exact ⟨j,by omega,p⟩

/-- Given the range and the within-range offsets of the rows of an
ordered output tuple, the only remaining degree of freedom is the
minimum, with W-range possible values. -/
theorem uniqueMinimum (k W range z : Nat) (size : W < 2^k) :
    hits 0 z (tiles (W-range) k) = if z + range < W then 1 else 0 := by
  rw [cover, (digits _ k (by omega)).1]
  unfold inside
  split <;> split <;> omega

/-- Contraction on the two equally weighted setting mixtures, given
their computed input and ordered-pair gaps. -/
theorem mixture (h gap ε : Rat) (contract : gap ≤ h/2)
    (close : 3*h/4 ≤ gap + 2*ε) : h/8 ≤ ε := by grind

/-- Three hypotheses, one event. -/
theorem corners (h p q r ε : Rat) (cover : p ≤ q+r)
    (center : h*h/2 ≤ p+ε) (left : q ≤ ε) (right : r ≤ ε) :
    h*h/6 ≤ ε := by grind

/-- The bounded-line comparison after integrating the phase bound. -/
theorem phases (m h p : Rat) (many : 1 < m)
    (budget : p*(m-1) ≤ (m-1)*(1-h/2)) :
    h/2 ≤ 1-p := by
  have hmul : (m-1)*p ≤ (m-1)*(1-h/2) := by grind
  have hle := Rat.le_of_mul_le_mul_left hmul (by grind)
  grind

/- A whole continuum of trimmed window budgets. Setting the test
width equal to the putative mass avoids any square-root assumption. -/
theorem cutoff (h p : Rat) (size : 0 < h)
    (pos : 0 ≤ p) (cap : p ≤ 1)
    (budget : ∀ s : Rat, 0 < s → s < h →
      p*(1+h-2*s) ≤ (1-h)*(1-h/2)+2*(h-s)*(1-s)) :
    p*p ≤ 1-h := by
  by_cases small : p ≤ 1-h
  · have low := Rat.mul_le_mul_of_nonneg_left cap pos
    grind
  · have step := budget ((1+h-p)/2) (by grind) (by grind)
    grind

/-- Algebra of the two end-cell margins. In the upper half the
deficit from the raw cap law is bounded by a completed square. -/
theorem capMargin (h s a : Rat) :
    4*((h-s)*a-(h-s)*(1-s)) + (2*s-(1+h-a))*(2*s-(1+h-a)) =
    (h+a-1)*(h+a-1) := by grind

#print axioms cover
#print axioms digits
#print axioms uniqueMinimum
#print axioms mixture
#print axioms corners
#print axioms phases
#print axioms cutoff
#print axioms capMargin

end Renewal
