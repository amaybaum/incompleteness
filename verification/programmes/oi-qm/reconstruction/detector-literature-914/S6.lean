import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Which earlier joint count is compatible with two local transition tables?

Use four binary variables i = X_t, j = Y_r, k = Y_t and l = X_r.
The given tables measure (i,k), (k,j), (i,l) and (l,j), with (i,l)
the candidate earlier pair. Two triple distributions must agree on
the unmeasured cross count (i,j). All weights may be zero.
-/

noncomputable section

namespace StageOverlap

set_option autoImplicit false

abbrev Vec := Bool → ℝ
abbrev Pair := Bool → Vec
abbrev Triple := Bool → Pair
abbrev Quad := Bool → Bool → Pair

def total (x : Vec) := x false + x true

def column (a : Pair) (j : Bool) : Vec := fun i => a i j

structure Match (x y : Vec) : Prop where
  posX : ∀ i, 0 ≤ x i
  posY : ∀ j, 0 ≤ y j
  mass : total x = total y

structure Joint (x y : Vec) (w : Pair) : Prop where
  pos : ∀ i j, 0 ≤ w i j
  row : ∀ i, total (w i) = x i
  col : ∀ j, total (column w j) = y j

def lo (x y : Vec) := max 0 (y true - x false)
def hi (x y : Vec) := min (x true) (y true)

private theorem Joint.mass {x y : Vec} {w : Pair} (h : Joint x y w) :
    total x = total y := by
  unfold total
  rw [← h.row, ← h.row, ← h.col, ← h.col]
  unfold total column
  ac_rfl

private theorem Joint.bounds {x y : Vec} {w : Pair} (h : Joint x y w) :
    lo x y ≤ w true true ∧ w true true ≤ hi x y := by
  have a := h.row false
  have b := h.row true
  have c := h.col true
  simp only [total, column] at a b c
  exact ⟨max_le (h.pos _ _) (by linarith only [a, c, h.pos false false]),
    le_min (by linarith only [b, h.pos true false]) (by linarith only [c, h.pos false true])⟩

private theorem ordered {x y : Vec} (h : Match x y) : lo x y ≤ hi x y := by
  have m := h.mass
  unfold total at m
  exact max_le (le_min (h.posX _) (h.posY _))
    (le_min (by linarith only [m, h.posY false]) (sub_le_self _ (h.posX _)))

def fill (x y : Vec) (z : ℝ) : Pair
  | false, false => x false - y true + z
  | false, true => y true - z
  | true, false => x true - z
  | true, true => z

private theorem filled {x y : Vec} {z : ℝ} (h : Match x y)
    (a : lo x y ≤ z) (b : z ≤ hi x y) : Joint x y (fill x y z) := by
  have m := h.mass
  unfold total at m
  obtain ⟨u, v⟩ := max_le_iff.mp a
  obtain ⟨s, t⟩ := le_min_iff.mp b
  constructor
  · intro i j
    cases i <;> cases j <;> simp only [fill] <;> linarith only [u, v, s, t]
  · intro i
    cases i <;> simp only [fill, total] <;> linarith
  · intro j
    cases j <;> simp only [column, total, fill] <;> linarith

def Path (a b : Pair) := ∀ k, Match (column a k) (b k)

def Slices (a b : Pair) (w : Triple) := ∀ k, Joint (column a k) (b k) (w k)

def cross (w : Triple) (i j : Bool) := w false i j + w true i j

def lower (a b : Pair) :=
  lo (column a false) (b false) + lo (column a true) (b true)

def upper (a b : Pair) :=
  hi (column a false) (b false) + hi (column a true) (b true)

/-- The cross count's interval is the sum of the two slice intervals. -/
theorem interval {a b : Pair} (h : Path a b) (z : ℝ) :
    (∃ w, Slices a b w ∧ cross w true true = z) ↔
      lower a b ≤ z ∧ z ≤ upper a b := by
  constructor
  · rintro ⟨w, hw, rfl⟩
    have f := (hw false).bounds
    have t := (hw true).bounds
    exact ⟨add_le_add f.1 t.1, add_le_add f.2 t.2⟩
  rintro ⟨low, high⟩
  let p := max (lo (column a false) (b false)) (z - hi (column a true) (b true))
  have lf : lo (column a false) (b false) ≤ p := le_max_left _ _
  have ht : z - p ≤ hi (column a true) (b true) := by
    linarith only [show z - hi (column a true) (b true) ≤ p from le_max_right _ _]
  have hf : p ≤ hi (column a false) (b false) := by
    unfold upper at high
    exact max_le (ordered (h false)) (by linarith only [high])
  have lt : lo (column a true) (b true) ≤ z - p := by
    unfold lower at low
    have r : p ≤ z - lo (column a true) (b true) :=
      max_le (by linarith only [low]) (sub_le_sub_left (ordered (h true)) z)
    linarith only [r]
  let w : Triple := fun k => fill (column a k) (b k) (if k then z - p else p)
  refine ⟨w, ?_, ?_⟩
  · intro k
    cases k
    · exact filled (h false) lf hf
    · exact filled (h true) lt ht
  · simp [cross, w, fill]

private theorem endpoints {a b : Pair} {w : Triple} (h : Slices a b w) :
    Joint (fun i => total (a i)) (fun j => total (column b j)) (cross w) := by
  constructor
  · exact fun i j => add_nonneg ((h false).pos i j) ((h true).pos i j)
  · intro i
    change _ = a i false + a i true
    rw [show a i false = _ from ((h false).row i).symm,
      show a i true = _ from ((h true).row i).symm]
    simp only [total, cross]
    ac_rfl
  · intro j
    change _ = b false j + b true j
    rw [← (h false).col j, ← (h true).col j]
    simp only [total, column, cross]
    ac_rfl

private theorem unique {x y : Vec} {p q : Pair} (a : Joint x y p) (b : Joint x y q)
    (h : p true true = q true true) : ∀ i j, p i j = q i j := by
  have r := (a.row true).trans (b.row true).symm
  have s := (a.col true).trans (b.col true).symm
  have t := (a.row false).trans (b.row false).symm
  simp only [total, column] at r s t
  intro i j
  cases i <;> cases j <;> linarith only [r, s, t, h]

def Extension (a b c d : Pair) :=
  ∃ (u v : Triple) (w : Quad), Slices a b u ∧ Slices c d v ∧
    ∀ i j, Joint (fun k => u k i j) (fun l => v l i j) (fun k l => w k l i j)

/-- A single nonnegative four-variable law exists exactly when the
two candidate ranges for the unmeasured cross count intersect. -/
theorem compatible {a b c d : Pair} (p : Path a b) (q : Path c d)
    (r : ∀ i, total (a i) = total (c i))
    (s : ∀ j, total (column b j) = total (column d j)) :
    Extension a b c d ↔
      max (lower a b) (lower c d) ≤ min (upper a b) (upper c d) := by
  constructor
  · rintro ⟨u, v, _, hu, hv, hw⟩
    have e : cross u true true = cross v true true := (hw true true).mass
    have f := (interval p _).mp ⟨u, hu, rfl⟩
    have g := (interval q _).mp ⟨v, hv, e.symm⟩
    exact (max_le f.1 g.1).trans (le_min f.2 g.2)
  intro h
  let z := max (lower a b) (lower c d)
  obtain ⟨u, hu, eu⟩ := (interval p z).mpr ⟨le_max_left _ _, h.trans (min_le_left _ _)⟩
  obtain ⟨v, hv, ev⟩ := (interval q z).mpr ⟨le_max_right _ _, h.trans (min_le_right _ _)⟩
  have h₁ := endpoints hu
  have h₂ := endpoints hv
  rw [funext r, funext s] at h₁
  have eq := unique h₁ h₂ (eu.trans ev.symm)
  let x (i j k : Bool) := u k i j
  let y (i j l : Bool) := v l i j
  refine ⟨u, v, fun k l i j => fill (x i j) (y i j) (hi (x i j) (y i j)) k l,
    hu, hv, ?_⟩
  intro i j
  have m : Match (x i j) (y i j) :=
    ⟨fun k => (hu k).pos i j, fun l => (hv l).pos i j, eq i j⟩
  exact filled m (ordered m) (le_refl _)

end StageOverlap

end

#print axioms StageOverlap.interval
#print axioms StageOverlap.compatible
