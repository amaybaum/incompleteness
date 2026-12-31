/-! W8. In clean calm space (zeros) an active region never grows: news by a front needs wrong cells on the way.
Raw rounded rule, q = 2, on Z^3, two slices; whatever the active region contains. -/
namespace Front
abbrev World := Nat → Int → Int → Int → Int
def S6 (X : World) (t : Nat) (x y z : Int) : Int :=
  X t (x-1) y z + X t (x+1) y z + X t x (y-1) z + X t x (y+1) z + X t x y (z-1) + X t x y (z+1)
def RuleAt (X : World) (t : Nat) (x y z : Int) : Prop :=
  X (t+2) x y z = ((S6 X (t+1) x y z + 1) / 3 - X t x y z) % 2
def Bit (X : World) : Prop := ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1
/-- `P` is a set of cells such that a cell outside it has at most one neighbour inside. -/
def Shut (P : Int → Int → Int → Prop) : Prop := ∀ x y z, ¬ P x y z →
  (¬ P (x+1) y z ∧ ¬ P x (y-1) z ∧ ¬ P x (y+1) z ∧ ¬ P x y (z-1) ∧ ¬ P x y (z+1)) ∨
  (¬ P (x-1) y z ∧ ¬ P x (y-1) z ∧ ¬ P x (y+1) z ∧ ¬ P x y (z-1) ∧ ¬ P x y (z+1)) ∨
  (¬ P (x-1) y z ∧ ¬ P (x+1) y z ∧ ¬ P x (y+1) z ∧ ¬ P x y (z-1) ∧ ¬ P x y (z+1)) ∨
  (¬ P (x-1) y z ∧ ¬ P (x+1) y z ∧ ¬ P x (y-1) z ∧ ¬ P x y (z-1) ∧ ¬ P x y (z+1)) ∨
  (¬ P (x-1) y z ∧ ¬ P (x+1) y z ∧ ¬ P x (y-1) z ∧ ¬ P x (y+1) z ∧ ¬ P x y (z+1)) ∨
  (¬ P (x-1) y z ∧ ¬ P (x+1) y z ∧ ¬ P x (y-1) z ∧ ¬ P x (y+1) z ∧ ¬ P x y (z-1))
/-- Nothing leaves a shut set. The law is needed outside it only. -/
theorem stays (P : Int → Int → Int → Prop) (hP : Shut P) (X : World) (bX : Bit X)
    (law : ∀ t x y z, ¬ P x y z → RuleAt X t x y z)
    (start : ∀ s < 2, ∀ x y z, ¬ P x y z → X s x y z = 0) :
    ∀ t x y z, ¬ P x y z → X t x y z = 0 := by
  have key : ∀ t, (∀ x y z, ¬ P x y z → X t x y z = 0) ∧ (∀ x y z, ¬ P x y z → X (t+1) x y z = 0) := by
    intro t
    induction t with
    | zero => exact ⟨start 0 (by omega), start 1 (by omega)⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have e := law t x y z h
      have o := ih.1 x y z h
      have b1 := bX (t+1) (x-1) y z
      have b2 := bX (t+1) (x+1) y z
      have b3 := bX (t+1) x (y-1) z
      have b4 := bX (t+1) x (y+1) z
      have b5 := bX (t+1) x y (z-1)
      have b6 := bX (t+1) x y (z+1)
      unfold RuleAt S6 at e
      rcases hP x y z h with ⟨a, b, c, d, f⟩ | ⟨a, b, c, d, f⟩ | ⟨a, b, c, d, f⟩ | ⟨a, b, c, d, f⟩ | ⟨a, b, c, d, f⟩ | ⟨a, b, c, d, f⟩ <;>
        (have a := ih.2 _ _ _ a; have b := ih.2 _ _ _ b; have c := ih.2 _ _ _ c; have d := ih.2 _ _ _ d
         have f := ih.2 _ _ _ f; show X (t+2) x y z = 0; omega)
  exact fun t => (key t).1
def Box (a b c d e f x y z : Int) : Prop := a ≤ x ∧ x ≤ b ∧ c ≤ y ∧ y ≤ d ∧ e ≤ z ∧ z ≤ f
theorem box_shut (a b c d e f : Int) : Shut (Box a b c d e f) := by
  intro x y z h
  by_cases h1 : x < a
  · right; left; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> (unfold Box; omega)
  by_cases h2 : b < x
  · left; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> (unfold Box; omega)
  by_cases h3 : y < c
  · right; right; right; left; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> (unfold Box; omega)
  by_cases h4 : d < y
  · right; right; left; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> (unfold Box; omega)
  by_cases h5 : z < e
  · right; right; right; right; right; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> (unfold Box; omega)
  by_cases h6 : f < z
  · right; right; right; right; left; refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> (unfold Box; omega)
  exact absurd ⟨by omega, by omega, by omega, by omega, by omega, by omega⟩ h
theorem half_shut (h : Int) : Shut (fun _ _ z => z ≤ h) := by intro x y z h; omega
/-- **A seed of any size and content stays in its box for ever, if all cells outside start as zero.** -/
theorem seed_never_grows (a b c d e f : Int) (X : World) (bX : Bit X) (law : ∀ t x y z, RuleAt X t x y z)
    (start : ∀ s < 2, ∀ x y z, ¬ Box a b c d e f x y z → X s x y z = 0) :
    ∀ t x y z, ¬ Box a b c d e f x y z → X t x y z = 0 :=
  stays _ (box_shut a b c d e f) X bX (fun t x y z _ => law t x y z) start
/-- The same for a whole active half-space: a flat front does not advance by one layer. -/
theorem flat_front_stands (h : Int) (X : World) (bX : Bit X) (law : ∀ t x y z, RuleAt X t x y z)
    (start : ∀ s < 2, ∀ x y z, h < z → X s x y z = 0) : ∀ t x y z, h < z → X t x y z = 0 := by
  intro t x y z hz
  exact stays _ (half_shut h) X bX (fun t x y z _ => law t x y z) (fun s hs x y z g => start s hs x y z (by omega)) t x y z (by omega)
/-- Local law at the front: a quiet cell (0 before) becomes 1 iff two, three or four neighbours are 1. -/
theorem wakes (X : World) (t : Nat) (x y z : Int) (law : RuleAt X t x y z) (o : X t x y z = 0) (bX : Bit X) :
    X (t+2) x y z = 1 ↔ 2 ≤ S6 X (t+1) x y z ∧ S6 X (t+1) x y z ≤ 4 := by
  have b1 := bX (t+1) (x-1) y z
  have b2 := bX (t+1) (x+1) y z
  have b3 := bX (t+1) x (y-1) z
  have b4 := bX (t+1) x (y+1) z
  have b5 := bX (t+1) x y (z-1)
  have b6 := bX (t+1) x y (z+1)
  unfold RuleAt at law; rw [o] at law
  have : 0 ≤ S6 X (t+1) x y z ∧ S6 X (t+1) x y z ≤ 6 := by unfold S6; omega
  omega
end Front
#print axioms Front.stays
#print axioms Front.seed_never_grows
#print axioms Front.flat_front_stands
#print axioms Front.wakes
