import BinaryRows

/- Ordered-ring bounds on the actual response tables. No sign symmetry,
   independent errors or absence of cross-talk is required. -/
namespace GainBounds
open Lean.Grind BinaryRows
variable {R : Type} [CommRing R] [LE R] [LT R] [Std.LawfulOrderLT R]
  [Std.IsLinearOrder R] [OrderedRing R]

def Within (z d : R) : Prop := z ≤ d ∧ -z ≤ d

theorem row_bounds {p : Row R} (h : p.Valid) : Within p.fst 1 ∧ Within p.snd 1 := by
  unfold Within
  unfold Row.Valid at h
  grind

/-- Uniform input gives a+b ≤ 1+c even before parity hiding. -/
theorem diagonal {p : Table R} (h : p.Valid) :
    p.A.left + p.B.right ≤ 1 + p.C.mixed := by
  have e₁ := (h true true).2.2.2
  have e₂ := (h true false).2.2.1
  have e₃ := (h false true).2.1
  have e₄ := (h false false).1
  simp [Table.eval, Column.eval, sign] at e₁ e₂ e₃ e₄
  grind

theorem envelope {f : Column R} (h : ∀ x y, Within (f.eval x y) 1) :
    Within f.right (1-f.left) ∧ Within f.left (1-f.right) := by
  have e₁ := h true true
  have e₂ := h true false
  have e₃ := h false true
  have e₄ := h false false
  simp [Within, Column.eval, sign] at e₁ e₂ e₃ e₄
  unfold Within
  grind

theorem cross {p : Table R} (h : p.Valid) :
    Within p.A.right (1-p.A.left) ∧ Within p.B.left (1-p.B.right) :=
  ⟨(envelope (f := p.A) (fun x y => (row_bounds (h x y)).1)).1,
   (envelope (f := p.B) (fun x y => (row_bounds (h x y)).2)).2⟩

theorem cancel_pos {x y : R} (h : x*y = 0) (p : 0 < y) : x = 0 := by
  by_cases hx : 0 < x
  · have c := OrderedRing.mul_pos hx p
    grind
  by_cases hj : x < 0
  · have c := OrderedRing.mul_pos (show 0 < -x by grind) p
    grind
  grind

theorem force_match {p k : Table R} (hp : p.Valid) (hm : p.Match)
    (ha : 1 < p.A.left + p.B.right) (ho : (through p k).Match) : k.Match := by
  have h := diagonal hp
  have pc : 0 < p.C.mixed := by grind
  rcases hm with ⟨m,n⟩
  simp only [Table.Match, through, Column.after, m, n] at ho
  exact ⟨cancel_pos (by grind) pc, cancel_pos (by grind) pc⟩

theorem force_hidden {p k : Table R} (hp : p.Valid) (hm : p.Match)
    (ha : 1 < p.A.left + p.B.right) (ho : (through p k).Hidden) : k.Hidden := by
  have h := diagonal hp
  have pc : 0 < p.C.mixed := by grind
  have e := force_match hp hm ha (k := k) ⟨ho.1, ho.2.1⟩
  rcases hm with ⟨m,n⟩
  have h₃ := ho.2.2
  simp only [through, Column.after, m, n] at h₃
  exact ⟨e.1, e.2, cancel_pos (by grind) pc⟩

theorem prod_bound {x y a b : R} (h : Within x a) (j : Within y b) : x*y ≤ a*b := by
  unfold Within at *
  have c := OrderedRing.mul_nonneg (show 0 ≤ a-x by grind) (show 0 ≤ b+y by grind)
  have d := OrderedRing.mul_nonneg (show 0 ≤ a+x by grind) (show 0 ≤ b-y by grind)
  grind

theorem estimates {p k : Table R} (hp : p.Valid) (hk : k.Valid) (hm : k.Match) :
    (through p k).A.left ≤ k.A.left*p.A.left + (1-k.A.left)*(1-p.B.right) ∧
    (through p k).B.right ≤ k.B.right*p.B.right + (1-k.B.right)*(1-p.A.left) := by
  have h₁ := prod_bound (cross hk).1 (cross hp).2
  have h₂ := prod_bound (cross hk).2 (cross hp).1
  rcases hm with ⟨m,n⟩
  simp only [through, Column.after, m, n]
  grind

/-- Signed parity leakage only costs its positive part. -/
theorem leaked_cap {p k : Table R} (hp : p.Valid) (hk : k.Valid) (hm : p.Match)
    (ha : 1 < p.A.left + p.B.right) {δ : R} (hδ : 0 ≤ δ)
    (hl : (through p k).C.mixed ≤ δ) :
    (k.A.left+k.B.right-1)*(p.A.left+p.B.right-1) ≤ δ := by
  have d := diagonal hp
  have e := diagonal hk
  rcases hm with ⟨m,n⟩
  simp only [through, Column.after, m, n] at hl
  by_cases hj : k.A.left+k.B.right ≤ 1
  · have c := OrderedRing.mul_nonneg (show 0 ≤ 1-k.A.left-k.B.right by grind)
        (show 0 ≤ p.A.left+p.B.right-1 by grind)
    grind
  have c := OrderedRing.mul_nonneg (show 0 ≤ k.C.mixed by grind)
      (show 0 ≤ p.C.mixed-(p.A.left+p.B.right-1) by grind)
  have g := OrderedRing.mul_nonneg (show 0 ≤ k.C.mixed-(k.A.left+k.B.right-1) by grind)
      (show 0 ≤ p.A.left+p.B.right-1 by grind)
  grind

/-- Only the two indicated scores are needed. The swapped preparation
    need not obey the auxiliary hiding conditions used at the first. -/
theorem swapped {p q k : Table R} (hp : p.Valid) (hq : q.Valid) (hk : k.Valid)
    (hm : p.Match) (ha : 1 < p.A.left + p.B.right)
    (ho : (through p k).Match) (h₁ : q.A.left = p.B.right) (h₂ : q.B.right = p.A.left)
    {δ : R} (hδ : 0 ≤ δ) (hl : (through p k).C.mixed ≤ δ) :
    (through q k).A.left + (through p k).B.right ≤ 1+p.B.right-p.A.left+δ := by
  have m := force_match hp hm ha ho
  have l := leaked_cap hp hk hm ha hδ hl
  have e := (estimates hq hk m).1
  have f := (estimates hp hk m).2
  rw [h₁, h₂] at e
  grind

theorem calibration_gap {p q k : Table R} (hp : p.Valid) (hq : q.Valid) (hk : k.Valid)
    (hm : p.Match) (ha : 1 < p.A.left + p.B.right)
    (ho : (through p k).Match) (h₁ : q.A.left = p.B.right) (h₂ : q.B.right = p.A.left)
    {δ u v ε₁ ε₂ : R} (hδ : 0 ≤ δ) (hl : (through p k).C.mixed ≤ δ)
    (hu : q.A.left*u ≤ (through q k).A.left+ε₁)
    (hv : p.B.right*v ≤ (through p k).B.right+ε₂) :
    p.B.right*(u+v) ≤ 1+p.B.right-p.A.left+δ+ε₁+ε₂ := by
  have c := swapped hp hq hk hm ha ho h₁ h₂ hδ hl
  rw [h₁] at hu
  grind

theorem strict_gap {a b : R} (ha : a < 1) (hb : b < a) (h : a*a+b*b = 1) :
    1+b-a < b*(a+b) := by
  have c := OrderedRing.mul_pos (show 0 < a-b by grind) (show 0 < 1-a by grind)
  grind

end GainBounds
