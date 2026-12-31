/-! Raw rounded rule on ℤ³, two values per cell.  Diagonal layers around a set P of columns whose content is arbitrary.
`outside_safe`: if of every outside cell the two x neighbours or the two y neighbours lie outside P, the layers stay exact for ever, whatever happens
inside P (P need not even obey the rule).  `rod_in_layers`: an exact 3×4 rod of stripes in diagonal layers is an exact solution. -/
namespace Mix
abbrev World := Nat → Int → Int → Int → Int
def S6 (X : World) (t : Nat) (x y z : Int) : Int := X t (x-1) y z + X t (x+1) y z + X t x (y-1) z + X t x (y+1) z + X t x y (z-1) + X t x y (z+1)
def RuleAt (X : World) (t : Nat) (x y z : Int) : Prop := X (t+2) x y z = ((S6 X (t+1) x y z + 1) / 3 - X t x y z) % 2
def Bit (X : World) : Prop := ∀ t x y z, X t x y z = 0 ∨ X t x y z = 1
def diag : World := fun t x y z => ((t:Int) / 2 + (x+y+z) / 2) % 2
def str : World := fun t x y _ => ((t:Int) / 2 + x + y) % 2
theorem d01 (t x y z) : diag t x y z = 0 ∨ diag t x y z = 1 := by unfold diag; omega
theorem s01 (t x y z) : str t x y z = 0 ∨ str t x y z = 1 := by unfold str; omega
theorem px (t x y z) : diag t (x-1) y z + diag t (x+1) y z = 1 := by unfold diag; omega
theorem py (t x y z) : diag t x (y-1) z + diag t x (y+1) z = 1 := by unfold diag; omega
theorem pz (t x y z) : diag t x y (z-1) + diag t x y (z+1) = 1 := by unfold diag; omega
theorem d2 (t x y z) : diag (t+2) x y z = 1 - diag t x y z := by unfold diag; omega
theorem s2 (t x y z) : str (t+2) x y z = 1 - str t x y z := by unfold str; omega
theorem last (m o : Int) (h : 2 ≤ m ∧ m ≤ 4) (a : o = 0 ∨ o = 1) : ((m + 1) / 3 - o) % 2 = 1 - o := by omega

theorem outside_safe (P : Int → Int → Prop) (X : World) (bX : Bit X) (law : ∀ t x y z, ¬ P x y → RuleAt X t x y z)
    (pair : ∀ x y, ¬ P x y → (¬ P (x-1) y ∧ ¬ P (x+1) y) ∨ (¬ P x (y-1) ∧ ¬ P x (y+1)))
    (start : ∀ x y z, ¬ P x y → X 0 x y z = diag 0 x y z ∧ X 1 x y z = diag 1 x y z) :
    ∀ t x y z, ¬ P x y → X t x y z = diag t x y z := by
  have key : ∀ t, (∀ x y z, ¬ P x y → X t x y z = diag t x y z) ∧ (∀ x y z, ¬ P x y → X (t+1) x y z = diag (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z h => (start x y z h).1, fun x y z h => (start x y z h).2⟩
    | succ n ih =>
      refine ⟨ih.2, fun x y z h => ?_⟩
      have r := law n x y z h
      unfold RuleAt at r
      show X (n+2) x y z = diag (n+2) x y z
      rw [r, d2, ih.1 x y z h]
      refine last _ _ ?_ (d01 ..)
      unfold S6
      rw [ih.2 x y (z-1) h, ih.2 x y (z+1) h]
      have e := pz (n+1) x y z
      have b1 := bX (n+1) (x-1) y z; have b2 := bX (n+1) (x+1) y z; have b3 := bX (n+1) x (y-1) z; have b4 := bX (n+1) x (y+1) z
      rcases pair x y h with ⟨u, v⟩ | ⟨u, v⟩
      · have e2 := px (n+1) x y z; rw [ih.2 _ _ _ u, ih.2 _ _ _ v]; omega
      · have e2 := py (n+1) x y z; rw [ih.2 _ _ _ u, ih.2 _ _ _ v]; omega
  exact fun t => (key t).1

def Rod (x y : Int) : Prop := -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 2
instance (x y) : Decidable (Rod x y) := by unfold Rod; infer_instance
theorem rod_pair (x y : Int) (h : ¬ Rod x y) : (¬ Rod (x-1) y ∧ ¬ Rod (x+1) y) ∨ (¬ Rod x (y-1) ∧ ¬ Rod x (y+1)) := by
  unfold Rod at *; omega
def mix : World := fun t x y z => if Rod x y then str t x y z else diag t x y z
theorem mix01 : Bit mix := by intro t x y z; unfold mix; split; exact s01 ..; exact d01 ..
theorem m_in {t x y z} (h : Rod x y) : mix t x y z = str t x y z := by unfold mix; exact ite_eq_left h
theorem m_out {t x y z} (h : ¬ Rod x y) : mix t x y z = diag t x y z := by unfold mix; exact ite_eq_right h
theorem rod_in_layers : ∀ t x y z, RuleAt mix t x y z := by
  intro t x y z
  unfold RuleAt
  have b1 := mix01 (t+1) (x-1) y z; have b2 := mix01 (t+1) (x+1) y z; have b3 := mix01 (t+1) x (y-1) z; have b4 := mix01 (t+1) x (y+1) z
  by_cases h : Rod x y
  · rw [m_in h, m_in h, s2]
    refine (last _ _ ?_ (s01 ..)).symm
    unfold S6
    rw [m_in h, m_in h]
    have zz : str (t+1) x y (z-1) = str (t+1) x y z ∧ str (t+1) x y (z+1) = str (t+1) x y z := ⟨rfl, rfl⟩
    have sv := s01 (t+1) x y z
    have hx : (Rod (x-1) y ∨ Rod (x+1) y) ∧ (Rod x (y-1) ∨ Rod x (y+1)) := by unfold Rod at *; omega
    have a1 : str (t+1) (x-1) y z = 1 - str (t+1) x y z := by unfold str; omega
    have a2 : str (t+1) (x+1) y z = 1 - str (t+1) x y z := by unfold str; omega
    have a3 : str (t+1) x (y-1) z = 1 - str (t+1) x y z := by unfold str; omega
    have a4 : str (t+1) x (y+1) z = 1 - str (t+1) x y z := by unfold str; omega
    rcases hx with ⟨p | p, q | q⟩ <;> rw [m_in p, m_in q] <;> omega
  · rw [m_out h, m_out h, d2]
    refine (last _ _ ?_ (d01 ..)).symm
    unfold S6
    rw [m_out h, m_out h]
    have e := pz (t+1) x y z
    rcases rod_pair x y h with ⟨u, v⟩ | ⟨u, v⟩
    · have e2 := px (t+1) x y z; rw [m_out u, m_out v]; omega
    · have e2 := py (t+1) x y z; rw [m_out u, m_out v]; omega
end Mix
#print axioms Mix.outside_safe
#print axioms Mix.rod_in_layers
