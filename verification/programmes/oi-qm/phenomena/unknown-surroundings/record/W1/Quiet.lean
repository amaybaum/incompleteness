/-! Raw rounded rule on ℤ³, two values per cell.  Unknown surroundings that never reach a device.
`calm`: background B in which every cell has 0, 3 or 6 ones among its six neighbours.  A set K such that every cell outside K has at most one
neighbour in K contains all differences for ever.  `columns`: the same on stripes for sets of columns with threshold three.  -/
namespace Quiet
abbrev World := Nat → Int → Int → Int → Int
def S6 (X : World) (t : Nat) (x y z : Int) : Int := X t (x-1) y z + X t (x+1) y z + X t x (y-1) z + X t x (y+1) z + X t x y (z-1) + X t x y (z+1)
/-- X(t+2) = (⌊(sum+1)/3⌋ − X(t)) mod 2 -/
def Rule (X : World) : Prop := ∀ t x y z, X (t+2) x y z = ((S6 X (t+1) x y z + 1) / 3 - X t x y z) % 2
def Bit (X : World) : Prop := ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1
/-- number of the six neighbours that lie in K, written as a sum of indicator values k -/
def nb (k : Int → Int → Int → Int) (x y z : Int) : Int := k (x-1) y z + k (x+1) y z + k x (y-1) z + k x (y+1) z + k x y (z-1) + k x y (z+1)

theorem calm (X B : World) (hX : Rule X) (hB : Rule B) (bX : Bit X) (bB : Bit B)
    (three : ∀ t x y z, S6 B t x y z = 0 ∨ S6 B t x y z = 3 ∨ S6 B t x y z = 6)
    (k : Int → Int → Int → Int) (k01 : ∀ x y z, k x y z = 0 ∨ k x y z = 1)
    (closed : ∀ x y z, k x y z = 0 → nb k x y z ≤ 1)
    (start : ∀ x y z, k x y z = 0 → X 0 x y z = B 0 x y z ∧ X 1 x y z = B 1 x y z) :
    ∀ t x y z, k x y z = 0 → X t x y z = B t x y z := by
  have key : ∀ t, (∀ x y z, k x y z = 0 → X t x y z = B t x y z) ∧ (∀ x y z, k x y z = 0 → X (t+1) x y z = B (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z h => (start x y z h).1, fun x y z h => (start x y z h).2⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have c := closed x y z h
      have o := ih.1 x y z h
      have d : ∀ x' y' z', (X (n+1) x' y' z' - B (n+1) x' y' z' ≤ k x' y' z') ∧ (B (n+1) x' y' z' - X (n+1) x' y' z' ≤ k x' y' z') := by
        intro x' y' z'
        rcases k01 x' y' z' with h' | h'
        · have := ih.2 x' y' z' h'; omega
        · have := bX (n+1) x' y' z'; have := bB (n+1) x' y' z'; omega
      have e1 := hX n x y z
      have e2 := hB n x y z
      have s := three (n+1) x y z
      have d1 := d (x-1) y z; have d2 := d (x+1) y z; have d3 := d x (y-1) z; have d4 := d x (y+1) z; have d5 := d x y (z-1); have d6 := d x y (z+1)
      show X (n+2) x y z = B (n+2) x y z
      rw [e1, e2, o]
      unfold S6 at *; unfold nb at c
      have : (X (n+1) (x-1) y z + X (n+1) (x+1) y z + X (n+1) x (y-1) z + X (n+1) x (y+1) z + X (n+1) x y (z-1) + X (n+1) x y (z+1) + 1) / 3
           = (B (n+1) (x-1) y z + B (n+1) (x+1) y z + B (n+1) x (y-1) z + B (n+1) x (y+1) z + B (n+1) x y (z-1) + B (n+1) x y (z+1) + 1) / 3 := by omega
      rw [this]
  exact fun t => (key t).1

/-- two calm backgrounds: empty space, and diagonal layers (which tick) -/
def empty : World := fun _ _ _ _ => 0
def diag : World := fun t x y z => ((t:Int) / 2 + (x+y+z) / 2) % 2
theorem empty_calm : Rule empty ∧ Bit empty ∧ ∀ t x y z, S6 empty t x y z = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> intros <;> simp [Rule, Bit, S6, empty]
theorem diag_calm : Rule diag ∧ Bit diag ∧ ∀ t x y z, S6 diag t x y z = 3 := by
  have s : ∀ t x y z, S6 diag t x y z = 3 := by intro t x y z; unfold S6 diag; omega
  refine ⟨?_, ?_, s⟩
  · intro t x y z; rw [s]; unfold diag; omega
  · intro t x y z; unfold diag; omega

/-- stripes -/
def str : World := fun t x y _ => ((t:Int) / 2 + x + y) % 2
theorem s01 (t x y z) : str t x y z = 0 ∨ str t x y z = 1 := by unfold str; omega
theorem sxm (t x y z) : str t (x-1) y z = 1 - str t x y z := by unfold str; omega
theorem sxp (t x y z) : str t (x+1) y z = 1 - str t x y z := by unfold str; omega
theorem sym (t x y z) : str t x (y-1) z = 1 - str t x y z := by unfold str; omega
theorem syp (t x y z) : str t x (y+1) z = 1 - str t x y z := by unfold str; omega
theorem szz (t x y z z') : str t x y z' = str t x y z := rfl
theorem st2 (t x y z) : str (t+2) x y z = 1 - str t x y z := by unfold str; omega
theorem str_rule : Rule str := by
  intro t x y z
  unfold S6
  rw [st2, sxm, sxp, sym, syp, szz (t+1) x y z (z-1), szz (t+1) x y z (z+1)]
  have a := s01 t x y z
  rcases s01 (t+1) x y z with b | b <;> rw [b] <;> omega
/-- wrong cells on stripes never leave a set of columns in which every outside column has at most two side neighbours -/
theorem columns (X : World) (hX : Rule X) (bX : Bit X) (k : Int → Int → Int) (k01 : ∀ x y, k x y = 0 ∨ k x y = 1)
    (closed : ∀ x y, k x y = 0 → k (x-1) y + k (x+1) y + k x (y-1) + k x (y+1) ≤ 2)
    (start : ∀ x y z, k x y = 0 → X 0 x y z = str 0 x y z ∧ X 1 x y z = str 1 x y z) :
    ∀ t x y z, k x y = 0 → X t x y z = str t x y z := by
  have key : ∀ t, (∀ x y z, k x y = 0 → X t x y z = str t x y z) ∧ (∀ x y z, k x y = 0 → X (t+1) x y z = str (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z h => (start x y z h).1, fun x y z h => (start x y z h).2⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have c := closed x y h
      have d : ∀ x' y', (X (n+1) x' y' z - str (n+1) x' y' z ≤ k x' y') ∧ (str (n+1) x' y' z - X (n+1) x' y' z ≤ k x' y') := by
        intro x' y'
        rcases k01 x' y' with h' | h'
        · have := ih.2 x' y' z h'; omega
        · have := bX (n+1) x' y' z; have := s01 (n+1) x' y' z; omega
      have d1 := d (x-1) y; have d2 := d (x+1) y; have d3 := d x (y-1); have d4 := d x (y+1)
      rw [sxm] at d1; rw [sxp] at d2; rw [sym] at d3; rw [syp] at d4
      have b1 := bX (n+1) (x-1) y z; have b2 := bX (n+1) (x+1) y z; have b3 := bX (n+1) x (y-1) z; have b4 := bX (n+1) x (y+1) z
      have a := s01 n x y z
      show X (n+2) x y z = str (n+2) x y z
      rw [hX n x y z, ih.1 x y z h, st2]
      unfold S6
      rw [ih.2 x y (z-1) h, ih.2 x y (z+1) h, szz (n+1) x y z (z-1), szz (n+1) x y z (z+1)]
      rcases s01 (n+1) x y z with b | b <;> rw [b] at d1 d2 d3 d4 ⊢ <;> omega
  exact fun t => (key t).1

/-- **Copying.**  One column of stripes with a train of upward movers: any word w without two ones at distance two runs unchanged.
So the record of a fixed site is w itself, read backwards. -/
def e (w : Int → Int) (t : Nat) (x y z : Int) : Int := if x = 0 ∧ y = 0 then w (z - t) else 0
def train (w : Int → Int) : World := fun t x y z => (str t x y z + e w t x y z) % 2
theorem copied (w : Int → Int) (w01 : ∀ u, w u = 0 ∨ w u = 1) (gap : ∀ u, w u = 1 → w (u+2) = 0) : Rule (train w) := by
  intro t x y z
  unfold S6 train
  rw [st2, sxm, sxp, sym, syp, szz (t+1) x y z (z-1), szz (t+1) x y z (z+1)]
  have a := s01 t x y z
  by_cases h : x = 0 ∧ y = 0
  · obtain ⟨rfl, rfl⟩ := h
    have p := w01 (z - (t+2:Nat)); have q := w01 (z - (t:Nat)); have g := gap (z - (t+2:Nat))
    rw [show z - ((t+2:Nat):Int) + 2 = z - (t:Nat) by omega] at g
    have e1 : e w (t+2) 0 0 z = w (z - (t+2:Nat)) := by simp [e]
    have e2 : e w t 0 0 z = w (z - (t:Nat)) := by simp [e]
    have e3 : e w (t+1) 0 0 (z-1) = w (z - (t+2:Nat)) := by simp only [e, and_self, ite_true]; congr 1; omega
    have e4 : e w (t+1) 0 0 (z+1) = w (z - (t:Nat)) := by simp only [e, and_self, ite_true]; congr 1; omega
    have n1 : e w (t+1) (0-1) 0 z = 0 := by simp [e]
    have n2 : e w (t+1) (0+1) 0 z = 0 := by simp [e]
    have n3 : e w (t+1) 0 (0-1) z = 0 := by simp [e]
    have n4 : e w (t+1) 0 (0+1) z = 0 := by simp [e]
    rw [e1, e2, e3, e4, n1, n2, n3, n4]
    rcases p with p | p
    · rw [p]; rcases q with q | q <;> rw [q] <;> rcases s01 (t+1) 0 0 z with b | b <;> rw [b] <;> omega
    · rw [g p, p]; rcases s01 (t+1) 0 0 z with b | b <;> rw [b] <;> omega
  · have o : ∀ t' z', e w t' x y z' = 0 := by intro t' z'; unfold e; exact ite_eq_right h
    have m := w01 (z-(t+1:Nat))
    have r : ∀ x' y', e w (t+1) x' y' z = if x' = 0 ∧ y' = 0 then w (z-(t+1:Nat)) else 0 := fun _ _ => rfl
    rw [o, o, o, o, r, r, r, r]
    generalize w (z-(t+1:Nat)) = v at m ⊢
    by_cases h1 : x - 1 = 0 ∧ y = 0
    · rw [ite_eq_left h1, ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]
      rcases s01 (t+1) x y z with b | b <;> rw [b] <;> rcases m with m | m <;> rw [m] <;> omega
    · by_cases h2 : x + 1 = 0 ∧ y = 0
      · rw [ite_eq_right h1, ite_eq_left h2, ite_eq_right (by omega), ite_eq_right (by omega)]
        rcases s01 (t+1) x y z with b | b <;> rw [b] <;> rcases m with m | m <;> rw [m] <;> omega
      · by_cases h3 : x = 0 ∧ y - 1 = 0
        · rw [ite_eq_right h1, ite_eq_right h2, ite_eq_left h3, ite_eq_right (by omega)]
          rcases s01 (t+1) x y z with b | b <;> rw [b] <;> rcases m with m | m <;> rw [m] <;> omega
        · by_cases h4 : x = 0 ∧ y + 1 = 0
          · rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_left h4]
            rcases s01 (t+1) x y z with b | b <;> rw [b] <;> rcases m with m | m <;> rw [m] <;> omega
          · rw [ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4]
            rcases s01 (t+1) x y z with b | b <;> rw [b] <;> omega
end Quiet
#print axioms Quiet.calm
#print axioms Quiet.empty_calm
#print axioms Quiet.diag_calm
#print axioms Quiet.str_rule
#print axioms Quiet.columns
#print axioms Quiet.copied
