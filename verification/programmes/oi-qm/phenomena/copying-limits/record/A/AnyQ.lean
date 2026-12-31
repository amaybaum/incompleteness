/- A: the rounded rule on Z^3 for EVERY alphabet size q ≥ 3, quiet known surroundings (background 0).
   One cell with arbitrary state (p,c): three cells on the + side determine it at tick 2, and so do three cells on the - side. Core Lean only. -/
namespace CopyQ
abbrev Sl := Int → Int → Int → Int
def R (m : Int) : Int := (m+1) / 3
def step (q : Int) (P C : Sl) : Sl := fun x y z =>
  (R (C (x+1) y z + C (x-1) y z + C x (y+1) z + C x (y-1) z + C x y (z+1) + C x y (z-1)) - P x y z) % q
/-- the cell at 0; auxiliary cells at distance two: value 1 at ±2e₂ and 2 at ±2e₃ now, -1 and -2 (mod q) one tick before -/
def cur (c : Int) : Sl := fun x y z =>
  if x = 0 ∧ y = 0 ∧ z = 0 then c else if x = 0 ∧ z = 0 ∧ (y = 2 ∨ y = -2) then 1 else if x = 0 ∧ y = 0 ∧ (z = 2 ∨ z = -2) then 2 else 0
def old (q p : Int) : Sl := fun x y z =>
  if x = 0 ∧ y = 0 ∧ z = 0 then p else if x = 0 ∧ z = 0 ∧ (y = 2 ∨ y = -2) then q-1 else if x = 0 ∧ y = 0 ∧ (z = 2 ∨ z = -2) then q-2 else 0

/-- readings: older slot (tick 1) and newer slot (tick 2) of the six neighbours -/
theorem readings (q p c : Int) (hq : 3 ≤ q) (_hp : 0 ≤ p ∧ p < q) (hc : 0 ≤ c ∧ c < q) :
    let X1 := step q (old q p) (cur c); let X2 := step q (cur c) X1
    (X1 1 0 0 = R c ∧ X1 0 1 0 = R (c+1) ∧ X1 0 0 1 = R (c+2)) ∧ (X1 (-1) 0 0 = R c ∧ X1 0 (-1) 0 = R (c+1) ∧ X1 0 0 (-1) = R (c+2)) ∧
    (X2 1 0 0 = R ((-p) % q) ∧ X2 0 1 0 = R ((-p) % q + 1) ∧ X2 0 0 1 = R ((-p) % q + 2)) ∧
    (X2 (-1) 0 0 = R ((-p) % q) ∧ X2 0 (-1) 0 = R ((-p) % q + 1) ∧ X2 0 0 (-1) = R ((-p) % q + 2)) := by
  have e1 : (0 - (q-1)) % q = 1 := by
    rw [show (0 - (q-1) : Int) = 1 + q * (-1) by omega, Int.add_mul_emod_self_left]; exact Int.emod_eq_of_lt (by omega) (by omega)
  have e2 : (0 - (q-2)) % q = 2 := by
    rw [show (0 - (q-2) : Int) = 2 + q * (-1) by omega, Int.add_mul_emod_self_left]; exact Int.emod_eq_of_lt (by omega) (by omega)
  have b0 : 0 ≤ (-p) % q := Int.emod_nonneg _ (by omega)
  have b1 : (-p) % q < q := Int.emod_lt_of_pos _ (by omega)
  have s : ∀ m : Int, 0 ≤ m → m ≤ q+1 → R m % q = R m := by
    intro m h1 h2; unfold R; exact Int.emod_eq_of_lt (by omega) (by omega)
  have R0 : R 0 = 0 := by decide
  have z0 : (0:Int) % q = 0 := Int.zero_emod q
  simp only [Int.zero_sub] at e1 e2
  simp [step, cur, old, R0, e1, e2]
  simp only [Int.add_comm 1, Int.add_comm 2]
  repeat' apply And.intro
  all_goals exact s _ (by omega) (by omega)

/-- the three readings add up to c+1, and likewise fix p -/
theorem three (c : Int) : R c + R (c+1) + R (c+2) = c + 1 := by unfold R; omega
theorem older (q p : Int) (hp : 0 ≤ p ∧ p < q) : (-((-p) % q)) % q = p := by
  rw [Int.neg_emod_eq_sub_emod, Int.sub_emod, Int.emod_emod_of_dvd _ (Int.dvd_refl q), ← Int.sub_emod, show q - -p = p + q * 1 by omega, Int.add_mul_emod_self_left]
  exact Int.emod_eq_of_lt hp.1 hp.2
/-- one neighbour alone is never enough: over any q consecutive arguments, q ≥ 3, the reading repeats a value -/
theorem one_is_not_enough (m : Int) : R m = R (m+1) ∨ R (m+1) = R (m+2) := by unfold R; omega
end CopyQ
#print axioms CopyQ.readings
#print axioms CopyQ.three
#print axioms CopyQ.older
