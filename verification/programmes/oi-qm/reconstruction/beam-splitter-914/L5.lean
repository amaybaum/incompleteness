import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two fresh commands and one receiver

An additive action table inside four intervals, with separate bounds X and Y
on the changes permitted by each command. The conversion to a finite
population of response histories and the physical limits are in L5.md.
-/

noncomputable section

namespace ArmAccess

abbrev Table := Bool → Bool → ℝ

structure Fits (lo hi : Table) (X Y : ℝ) (f : Table) : Prop where
  lower : ∀ i j, lo i j ≤ f i j
  upper : ∀ i j, f i j ≤ hi i j
  first : ∀ i j, f i j ≤ f (!i) j + X
  second : ∀ i j, f i j ≤ f i (!j) + Y
  balance : ∀ i j, f i j + f (!i) (!j) = f (!i) j + f i (!j)

structure Checks (lo hi : Table) (X Y : ℝ) : Prop where
  cell : ∀ i j, lo i j ≤ hi i j
  first : ∀ i j, lo i j ≤ hi (!i) j + X
  second : ∀ i j, lo i j ≤ hi i (!j) + Y
  both : ∀ i j, lo i j ≤ hi (!i) (!j) + X + Y
  opposite : ∀ i j, lo i j + lo (!i) (!j) ≤ hi (!i) j + hi i (!j)

variable {lo hi : Table} {X Y : ℝ}

/-- Tighten the lower endpoints along the second direction. -/
def raised (lo : Table) (Y : ℝ) : Table :=
  fun i j => max (lo i j) (lo i (!j) - Y)

theorem tighten (hy : 0 ≤ Y) (h : Checks lo hi X Y) :
    (∀ i j, raised lo Y i j ≤ raised lo Y i (!j) + Y) ∧
    (∀ i j, raised lo Y i j ≤ hi i j) ∧
    (∀ i j, raised lo Y i j ≤ hi (!i) j + X) ∧
    (∀ i j, raised lo Y i j + raised lo Y (!i) (!j) ≤ hi (!i) j + hi i (!j)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro i j
    unfold raised
    rw [Bool.not_not]
    exact max_le
      (by linarith only [le_max_right (lo i (!j)) (lo i j - Y)])
      (by linarith only [hy, le_max_left (lo i (!j)) (lo i j - Y)])
  · intro i j
    have a := h.second i (!j)
    rw [Bool.not_not] at a
    exact max_le (h.cell i j) (by linarith only [a])
  · intro i j
    have a := h.both i (!j)
    rw [Bool.not_not] at a
    exact max_le (h.first i j) (by linarith only [a])
  · intro i j
    have a := h.second (!i) (!j)
    rw [Bool.not_not] at a
    unfold raised
    rw [Bool.not_not, max_def, max_def]
    split <;> split <;> linarith only
      [h.opposite i j, a, h.second i j, h.cell i (!j), h.cell (!i) j, hy]

/-- Select a single signed change from first command false to true. -/
theorem shift {g : Table} (hx : 0 ≤ X)
    (cell : ∀ i j, g i j ≤ hi i j)
    (first : ∀ i j, g i j ≤ hi (!i) j + X)
    (opp : ∀ i j, g i j + g (!i) (!j) ≤ hi (!i) j + hi i (!j)) :
    ∃ s : ℝ, -X ≤ s ∧ s ≤ X ∧
      (∀ j, g true j - hi false j ≤ s) ∧ (∀ j, s ≤ hi true j - g false j) := by
  have upper (j : Bool) : g true j - hi false j ≤ X := by
    have a := first true j
    rw [Bool.not_true] at a
    linarith only [a]
  have cross (j k : Bool) : g true k - hi false k ≤ hi true j - g false j := by
    by_cases e : k = j
    · subst k
      linarith only [cell false j, cell true j]
    · have hk : k = !j := by cases j <;> cases k <;> simp at e ⊢
      rw [hk]
      have a := opp false j
      rw [Bool.not_false] at a
      linarith only [a]
  refine ⟨max (-X) (max (g true false - hi false false) (g true true - hi false true)),
    le_max_left _ _, max_le (by linarith only [hx]) (max_le (upper _) (upper _)), ?_, ?_⟩
  · intro j
    cases j
    · exact le_max_of_le_right (le_max_left _ _)
    · exact le_max_of_le_right (le_max_right _ _)
  · intro j
    have a := first false j
    rw [Bool.not_false] at a
    exact max_le (by linarith only [a]) (max_le (cross j _) (cross j _))

/-- The five families of endpoint comparisons are necessary and sufficient. -/
theorem criterion (hx : 0 ≤ X) (hy : 0 ≤ Y) :
    (∃ f, Fits lo hi X Y f) ↔ Checks lo hi X Y := by
  constructor
  · rintro ⟨f, h⟩
    constructor
    · exact fun i j => (h.lower i j).trans (h.upper i j)
    · intro i j
      linarith only [h.lower i j, h.first i j, h.upper (!i) j]
    · intro i j
      linarith only [h.lower i j, h.second i j, h.upper i (!j)]
    · intro i j
      linarith only [h.lower i j, h.first i j, h.second (!i) j, h.upper (!i) (!j)]
    · intro i j
      linarith only [h.lower i j, h.lower (!i) (!j), h.upper (!i) j, h.upper i (!j),
        h.balance i j]
  · intro h
    obtain ⟨vert, cell, first, opp⟩ := tighten hy h
    obtain ⟨s, sl, su, ls, us⟩ := shift hx cell first opp
    let g := raised lo Y
    let t := fun j => max (g false j) (g true j - s)
    have init (i j : Bool) : lo i j ≤ g i j := le_max_left _ _
    have bl (j) : g false j ≤ t j := le_max_left _ _
    have tl (j) : g true j - s ≤ t j := le_max_right _ _
    have bu (j) : t j ≤ hi false j :=
      max_le (cell false j) (by linarith only [ls j])
    have tu (j) : t j ≤ hi true j - s :=
      max_le (by linarith only [us j]) (by linarith only [cell true j])
    have tv (j) : t j ≤ t (!j) + Y :=
      max_le (by linarith only [vert false j, bl (!j)]) (by linarith only [vert true j, tl (!j)])
    refine ⟨fun i j => if i then t j + s else t j, ⟨?_, ?_, ?_, ?_, ?_⟩⟩
    · intro i j
      refine (init i j).trans ?_
      cases i
      · exact bl j
      · change g true j ≤ t j + s
        linarith only [tl j]
    · intro i j
      cases i
      · exact bu j
      · change t j + s ≤ hi true j
        linarith only [tu j]
    · intro i j
      cases i
      · change t j ≤ t j + s + X
        linarith only [sl]
      · change t j + s ≤ t j + X
        linarith only [su]
    · intro i j
      cases i
      · exact tv j
      · change t j + s ≤ t (!j) + s + Y
        linarith only [tv j]
    · intro i j
      cases i
      · change t j + (t (!j) + s) = t j + s + t (!j)
        ac_rfl
      · change t j + s + t (!j) = t j + (t (!j) + s)
        ac_rfl

/-- Lower bound from the two opposite corners a,d versus b,c. -/
def demand (a d b c : ℝ) : ℝ :=
  max ((a + d - b - c) / 2)
    (max (a - b - c) (max (d - b - c) (max (a + d - 1 - b) (a + d - 1 - c))))

theorem overlap {a d b c E : ℝ} (ha : a ≤ 1) (hd : d ≤ 1)
    (hb : 0 ≤ b) (hc : 0 ≤ c) (he : E ≤ 1) :
    max 0 (a - E) + max 0 (d - E) ≤ min b (1 - E) + min c (1 - E) ↔
    demand a d b c ≤ E := by
  unfold demand
  simp only [max_le_iff]
  constructor
  · intro h
    refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;>
      linarith only [h, le_max_left (0 : ℝ) (a - E), le_max_right (0 : ℝ) (a - E),
        le_max_left (0 : ℝ) (d - E), le_max_right (0 : ℝ) (d - E),
        min_le_left b (1 - E), min_le_right b (1 - E),
        min_le_left c (1 - E), min_le_right c (1 - E)]
  · rintro ⟨u, v, w, z, k⟩
    rw [max_def, max_def, min_def, min_def]
    split <;> split <;> split <;> split <;> linarith only [ha, hd, hb, hc, he, u, v, w, z, k]

theorem direction {p q r E : ℝ} (hp : p ≤ 1) (hq : 0 ≤ q) (hr : 0 ≤ r) (he : E ≤ 1) :
    max 0 (p - E) ≤ min q (1 - E) + r ↔ p - q - r ≤ E := by
  constructor
  · intro h
    linarith only [h, le_max_right (0 : ℝ) (p - E), min_le_left q (1 - E)]
  · intro h
    rw [max_def, min_def]
    split <;> split <;> linarith only [hp, hq, hr, he, h]

def floorAt (p : Table) (X Y : ℝ) (i j : Bool) : ℝ :=
  max (demand (p i j) (p (!i) (!j)) (p (!i) j) (p i (!j)))
    (max (p i j - p (!i) j - X)
      (max (p i j - p i (!j) - Y) (p i j - p (!i) (!j) - (X + Y))))

/-- Exact lower bounds on the common exceptional mass E for the additive remainder. -/
theorem action {p : Table} {E : ℝ} (hx : 0 ≤ X) (hy : 0 ≤ Y)
    (h0 : 0 ≤ E) (he : E ≤ 1) (hl : ∀ i j, 0 ≤ p i j) (hu : ∀ i j, p i j ≤ 1) :
    (∃ f, Fits (fun i j => max 0 (p i j - E)) (fun i j => min (p i j) (1 - E)) X Y f) ↔
    ∀ i j, floorAt p X Y i j ≤ E := by
  rw [criterion hx hy]
  have pairCheck (i j : Bool) :=
    overlap (hu i j) (hu (!i) (!j)) (hl (!i) j) (hl i (!j)) he
  have xCheck (i j : Bool) := direction (hu i j) (hl (!i) j) hx he
  have yCheck (i j : Bool) := direction (hu i j) (hl i (!j)) hy he
  have xyCheck (i j : Bool) := direction (hu i j) (hl (!i) (!j)) (add_nonneg hx hy) he
  simp only [floorAt, max_le_iff]
  constructor
  · intro h i j
    have a := h.both i j
    rw [add_assoc] at a
    exact ⟨(pairCheck i j).mp (h.opposite i j), (xCheck i j).mp (h.first i j),
      (yCheck i j).mp (h.second i j), (xyCheck i j).mp a⟩
  · intro h
    constructor
    · intro i j
      exact max_le (le_min (hl i j) (sub_nonneg.mpr he))
        (le_min (sub_le_self _ h0) (by linarith only [hu i j]))
    · exact fun i j => (xCheck i j).mpr (h i j).2.1
    · exact fun i j => (yCheck i j).mpr (h i j).2.2.1
    · intro i j
      rw [add_assoc]
      exact (xyCheck i j).mpr (h i j).2.2.2
    · exact fun i j => (pairCheck i j).mpr (h i j).1

#print axioms ArmAccess.tighten
#print axioms ArmAccess.shift
#print axioms ArmAccess.criterion
#print axioms ArmAccess.overlap
#print axioms ArmAccess.direction
#print axioms ArmAccess.action

end ArmAccess
