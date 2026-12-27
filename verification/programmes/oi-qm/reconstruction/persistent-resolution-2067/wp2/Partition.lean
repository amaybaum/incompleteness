import Std

/-!
Finite peak bound of BOUNDS.md, section 3, on a grid of total length
4*h. The largest part is separated out as L. The lengths need not be
powers of two. All smaller dyadic widths together contribute at least
min(h,x) to a part of length x. We combine that contribution with the
quarter and half widths.
-/
namespace PreparationPartition

def bill (h x : Nat) : Nat := min (2*h) x + 2 * min h x

def spent (h : Nat) (xs : List Nat) := (xs.map fun x => x-h).sum

theorem smallScales (x : Nat) (ws : List Nat) :
    min ws.sum x ≤ (ws.map fun w => min w x).sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    simp only [List.sum_cons, List.map_cons]
    omega

theorem threeTerms (h x : Nat) (ws : List Nat) (tail : h ≤ ws.sum) :
    bill h x ≤ min (2*h) x + min h x + (ws.map fun w => min w x).sum := by
  have s := smallScales x ws
  unfold bill
  omega

private theorem coarse (h : Nat) (xs : List Nat) :
    spent h xs ≤ xs.sum - h := by
  induction xs with
  | nil => simp [spent]
  | cons a xs ih =>
    unfold spent at *
    simp only [List.map_cons, List.sum_cons]
    omega

private theorem limited (h : Nat) (xs : List Nat)
    (height : ∀ x ∈ xs, x ≤ 2*h) (mass : xs.sum ≤ 3*h) :
    spent h xs ≤ h := by
  induction xs with
  | nil => simp [spent]
  | cons a xs ih =>
    have ha := height a (by simp)
    simp only [List.sum_cons] at mass
    specialize ih (fun x hx => height x (by simp [hx])) (by omega)
    have hc := coarse h xs
    unfold spent at *
    simp only [List.map_cons, List.sum_cons]
    omega

private theorem identity (h : Nat) (xs : List Nat)
    (height : ∀ x ∈ xs, x ≤ 2*h) :
    (xs.map (bill h)).sum + 2 * spent h xs = 3 * xs.sum := by
  induction xs with
  | nil => simp [spent]
  | cons a xs ih =>
    have ha := height a (by simp)
    specialize ih (fun x hx => height x (by simp [hx]))
    unfold spent at *
    simp only [List.map_cons, List.sum_cons]
    unfold bill at *
    omega

private theorem cheapest (h : Nat) (xs : List Nat)
    (height : ∀ x ∈ xs, x ≤ 2*h) :
    2 * xs.sum ≤ (xs.map (bill h)).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := height a (by simp)
    specialize ih (fun x hx => height x (by simp [hx]))
    simp only [List.map_cons, List.sum_cons]
    unfold bill at *
    omega

/-- One partition pays twice the mass outside the largest piece. -/
theorem sharp (h L : Nat) (rest : List Nat) (mass : L + rest.sum = 4*h)
    (largest : ∀ x ∈ rest, x ≤ L) :
    4*h + 2*rest.sum ≤ bill h L + (rest.map (bill h)).sum := by
  by_cases big : 2*h ≤ L
  · have bounded : ∀ x ∈ rest, x ≤ 2*h := by
      intro x hx
      have part (xs : List Nat) (hm : x ∈ xs) : x ≤ xs.sum := by
        induction xs with
        | nil => simp at hm
        | cons a xs ih =>
          rw [List.sum_cons]
          rcases List.mem_cons.mp hm with e | e
          · omega
          · specialize ih e
            omega
      have := part rest hx
      omega
    have c := cheapest h rest bounded
    unfold bill at *
    omega
  · have bounded : ∀ x ∈ rest, x ≤ 2*h :=
      fun x hx => Nat.le_trans (largest x hx) (by omega)
    have eq := identity h rest bounded
    by_cases med : h ≤ L
    · have b := limited h rest bounded (by omega)
      unfold bill at *
      omega
    · have no : spent h rest = 0 := by
        unfold spent
        have z : rest.map (fun x => x-h) = rest.map (fun _ => 0) := by
          apply List.map_congr_left
          intro x hx
          have := largest x hx
          omega
        rw [z]
        have zero (xs : List Nat) : (xs.map fun _ => (0 : Nat)).sum = 0 := by
          induction xs with
          | nil => rfl
          | cons a xs ih => simp [ih]
        exact zero rest
      unfold bill at *
      omega

theorem peak (h L t : Nat) (rest : List Nat) (mass : L + rest.sum = 4*h)
    (largest : ∀ x ∈ rest, x ≤ L) :
    4*h + 2*(min t L + (rest.map (min t)).sum - t) ≤
      bill h L + (rest.map (bill h)).sum := by
  have b := sharp h L rest mass largest
  have le (xs : List Nat) : (xs.map (min t)).sum ≤ xs.sum := by
    induction xs with
    | nil => simp
    | cons a xs ih =>
      simp only [List.map_cons, List.sum_cons]
      omega
  specialize le rest
  omega

#print axioms threeTerms
#print axioms sharp
#print axioms peak
end PreparationPartition
