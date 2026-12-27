import Std

/-!
# Uncertain aggregate reference charge and a lower heat bound

Use the low orientation at one port of H3. Its reference levels 2,4,6
occur a,b,c times, with respective old gap 3 counts i,j,k. One-contact
count P and two-contact count Q use these same integer starts.

Charge in excess of a level-12 reference, in steps of two gap units,
lies in [L,U]. At least h starts have the large sharing loss. H3 supplies
the hit rules. The conversion from physical records is analytical.
-/

namespace ReferenceLogs
set_option autoImplicit false

def allowed (q L U h P Q : Nat) : Prop :=
  ∃ a b c i j k : Nat,
    a+b+c = q ∧ i ≤ a ∧ j ≤ b ∧ k ≤ c ∧
    L ≤ 5*a+4*b+3*c ∧ 5*a+4*b+3*c ≤ U ∧
    h+i ≤ a+k ∧ P = i+j+k ∧ Q = a+j

variable {q L U h P Q w : Nat}

/-- x and y are the high-loss changes from miss to hit and hit to miss.
No pairing of different populations is needed for the converse. -/
theorem joint :
    allowed q L U h P Q ↔
      L ≤ U ∧ ∃ x y : Nat, h ≤ x+y ∧ x ≤ Q ∧ Q+y ≤ q ∧
        3*q+Q+x ≤ U ∧ L+y ≤ 4*q+Q ∧ P+x = Q+y := by
  constructor
  · rintro ⟨a, b, c, i, j, k, g⟩
    exact ⟨by omega, a-i, k, by omega⟩
  · rintro ⟨hl, x, y, g⟩
    let a := max x (L+y-4*q)
    let c := max y (4*q+x-U)
    have fits : x ≤ a ∧ a ≤ Q ∧ y ≤ c ∧ Q+c ≤ q ∧
        L+c ≤ 4*q+a ∧ 4*q+a ≤ U+c := by
      dsimp [a, c]
      omega
    exact ⟨a, q-a-c, c, a-x, Q-a, y, by omega⟩

/-- Eliminate the unspecified sham count while retaining all integer
restrictions on the two-contact count. -/
theorem two :
    (∃ P, allowed q L U h P Q) ↔
      L ≤ U ∧ Q ≤ q ∧ h ≤ q ∧ 3*q+Q ≤ U ∧ L ≤ 4*q+Q ∧
      h+L ≤ 4*q+2*Q ∧ 2*q+2*Q+h ≤ U := by
  constructor
  · rintro ⟨P, ok⟩
    obtain ⟨hl, x, y, g⟩ := joint.mp ok
    omega
  · intro g
    let x := min Q (U-3*q-Q)
    let y := min (q-Q) (4*q+Q-L)
    have fits : h ≤ x+y ∧ x ≤ Q ∧ Q+y ≤ q ∧
        3*q+Q+x ≤ U ∧ L+y ≤ 4*q+Q := by
      dsimp [x, y]
      omega
    exact ⟨Q+y-x, joint.mpr ⟨g.1, x, y, by omega⟩⟩

/-- The centered charge constraint is |a-c| ≤ w. -/
def centered (q w h P Q : Nat) : Prop :=
  allowed q (4*q-w) (4*q+w) h P Q

/-- Natural subtraction clips each deficit at zero. -/
theorem bounds (ok : centered q w h P Q) :
    let m := (2*h+1-q-w)/2
    let d := (h+1-w)/2
    h ≤ q ∧ m ≤ P ∧ P+m ≤ q ∧ d ≤ Q ∧ Q+d ≤ q := by
  obtain ⟨hl, x, y, g⟩ := joint.mp ok
  omega

/-- Sharp marginal extrema, each with a common-history partner.
The two hypotheses also suffice for nonempty support. -/
theorem attain (cap : h ≤ q) (fit : 2*((h+1-w)/2) ≤ q) :
    let m := (2*h+1-q-w)/2
    let d := (h+1-w)/2
    centered q w h m (h-m) ∧ centered q w h (q-m) (q-h+m) ∧
    centered q w h (h-d) d ∧ centered q w h (q-h+d) (q-d) := by
  let m := (2*h+1-q-w)/2
  let d := (h+1-w)/2
  refine ⟨joint.mpr ⟨by omega, h-m, m, ?_⟩,
    joint.mpr ⟨by omega, m, h-m, ?_⟩,
    joint.mpr ⟨by omega, d, h-d, ?_⟩,
    joint.mpr ⟨by omega, h-d, d, ?_⟩⟩
  all_goals dsimp [m, d] <;> omega

#print axioms joint
#print axioms two
#print axioms bounds
#print axioms attain

end ReferenceLogs
