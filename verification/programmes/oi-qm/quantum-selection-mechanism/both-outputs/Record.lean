import Std

/- The half exchange. Use rational upper approximations t to 1/sqrt(2)
   so the hypotheses have actual rational examples. -/
namespace SharedRecord

theorem square (a : Rat) : 0 ≤ a*a := by
  by_cases ha : 0 ≤ a
  · exact Rat.mul_nonneg ha ha
  · have h : 0 ≤ -a := by grind
    have t := Rat.mul_nonneg h h
    grind only

theorem paired (a b d g z k s : Rat)
    (hz : 4*z = 4-a*a-b*b) (hk : 2*k = a*b)
    (hs : 2*s = a*a+b*b)
    (pair : g*(z*z-k*k) = z*(1+d*d-a*a-b*b)-2*k*(d-a*b)) :
    (z*z-k*k)*(g*z-(1-2*s)) =
    (z*d-k)*(z*d-k)+a*a*b*b*(1-s) := by
  have eq : z*(g*(z*z-k*k)) = z*(z*(1+d*d-a*a-b*b)-2*k*(d-a*b)) :=
    congrArg (fun x => z*x) pair
  grind only

theorem cost (a b d g z k s : Rat)
    (hz : 4*z = 4-a*a-b*b) (hk : 2*k = a*b)
    (hs : 2*s = a*a+b*b)
    (pair : g*(z*z-k*k) = z*(1+d*d-a*a-b*b)-2*k*(d-a*b))
    (low : 2*s < 1) (pos : 0 < z*z-k*k) :
    1-2*s ≤ g*(1-s/2) := by
  have eq := paired a b d g z k s hz hk hs pair
  have ok : 0 ≤ 1-s := by grind
  have nn := Rat.mul_nonneg (square (a*b)) ok
  have dd := square (z*d-k)
  have mz : z=1-s/2 := by grind
  rw [← mz]
  apply Classical.byContradiction
  intro bad
  have neg : g*z-(1-2*s) < 0 := by grind
  have lt := Rat.mul_lt_mul_of_pos_left neg pos
  grind only

theorem chord (t g : Rat)
    (lo : 11 ≤ 16*t) (hi : 4*t ≤ 3) (root : 1 ≤ 2*t*t)
    (hg : 0 ≤ g) (hg1 : g ≤ 1) :
    2+g ≤ (4-g)*((1-g)*t+g)*((1-g)*t+g) := by
  have aux : 0 ≤ 3-4*t := by grind
  have r := Rat.mul_nonneg aux hg
  have q : 0 ≤ 16*t-11+(3-4*t)*g := by grind
  have l1 : 0 ≤ 1-g := by grind
  have l2 : 0 ≤ 4-g := by grind
  have z : 0 ≤ 2*t*t-1 := by grind
  have e1 := Rat.mul_nonneg (Rat.mul_nonneg l2 (square (1-g))) z
  have e2 := Rat.mul_nonneg (Rat.mul_nonneg hg l1) q
  grind only

theorem atom (t g s v : Rat)
    (lo : 11 ≤ 16*t) (hi : 4*t ≤ 3) (root : 1 ≤ 2*t*t)
    (hg : 0 ≤ g) (hs : 0 ≤ s)
    (recovery : v*v ≤ 1-s)
    (tv : 2*s < 1 → 1-2*s ≤ g*(1-s/2)) :
    v ≤ (1-g)*t+g := by
  by_cases hb : g ≤ 1
  · have cg := chord t g lo hi root hg hb
    have pos : 0 < 4-g := by grind
    have step := Rat.mul_le_mul_of_nonneg_left recovery (show 0 ≤ 4-g by grind)
    have middle : (4-g)*(1-s) ≤ 2+g := by
      by_cases b : 2*s < 1
      · have h := tv b
        grind
      · have w := Rat.mul_le_mul_of_nonneg_left (show 1-s ≤ 1/2 by grind)
                  (show 0 ≤ 4-g by grind)
        grind
    have da := Rat.mul_nonneg (show 0 ≤ 1-g by grind) (show 0 ≤ t by grind)
    let u := (1-g)*t+g
    have hu : 0 ≤ u := by unfold u; grind
    apply Classical.byContradiction
    intro bad
    have hh : 0 < v-u := by unfold u; grind
    have hv : 0 < v+u := by grind
    have lt := Rat.mul_pos pos (Rat.mul_pos hh hv)
    unfold u at lt
    grind only
  · have lt := Rat.mul_nonneg (show 0 ≤ g-1 by grind) (show 0 ≤ 1-t by grind)
    have hv : v ≤ 1 := by
      apply Classical.byContradiction
      intro bad
      have hp := Rat.mul_pos (show 0 < v-1 by grind) (show 0 < v+1 by grind)
      grind
    grind

#print axioms square
#print axioms paired
#print axioms cost
#print axioms chord
#print axioms atom
end SharedRecord
