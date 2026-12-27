import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
At one edge stage, the rows of a coupling are indexed by the
background-only pair and the columns by the partner-only pair.
The full pair is their bitwise union. No independence is imposed.
-/

noncomputable section

namespace Partner

structure Row where
  idle : ℝ
  left : ℝ
  right : ℝ
  both : ℝ
  ni : 0 ≤ idle
  nl : 0 ≤ left
  nr : 0 ≤ right
  nb : 0 ≤ both

def Row.mass (w : Row) := w.idle + w.left + w.right + w.both

/-- All sixteen atom weights, grouped by background-only outcome.
The last equation counts partner-only doubles across all rows. -/
def Coupled (b f : Row) (d : ℝ) : Prop :=
  ∃ o l r s : Row,
    o.mass = b.idle ∧ l.mass = b.left ∧ r.mass = b.right ∧ s.mass = b.both ∧
    o.idle = f.idle ∧
    o.left + l.idle + l.left = f.left ∧
    o.right + r.idle + r.right = f.right ∧
    o.both + l.right + l.both + r.left + r.both + s.mass = f.both ∧
    o.both + l.both + r.both + s.both = d

def Ordered (b f : Row) : Prop :=
  f.idle ≤ b.idle ∧ f.idle + f.left ≤ b.idle + b.left ∧
  f.idle + f.right ≤ b.idle + b.right ∧ b.both ≤ f.both

theorem splitSum {a b c e t : ℝ} (ac : a ≤ c) (be : b ≤ e)
    (low : a + b ≤ t) (high : t ≤ c + e) :
    ∃ u v : ℝ, a ≤ u ∧ u ≤ c ∧ b ≤ v ∧ v ≤ e ∧ u + v = t := by
  let u := max a (t - e)
  have hi : u ≤ c := max_le ac (by linarith only [high])
  have ub : u ≤ t - b := max_le (by linarith only [low]) (by linarith only [be])
  have ue : t - e ≤ u := le_max_right _ _
  exact ⟨u, t - u, le_max_left _ _, hi, by linarith only [ub],
    by linarith only [ue], by linarith only [hi]⟩

/-- Allocate the full doubles across rows 00, 10, 01 and 11, using
the least possible mass x in row 00. Singletons must still fit. -/
theorem allocate {b f : Row} (hb : b.mass = 1) (hf : f.mass = 1)
    (h : Ordered b f) :
    ∃ y z : ℝ, 0 ≤ y ∧ y ≤ b.left ∧ b.left - y ≤ f.left ∧
      0 ≤ z ∧ z ≤ b.right ∧ b.right - z ≤ f.right ∧
      y + z = f.both - b.both - max 0 (b.idle + f.both - 1) := by
  obtain ⟨hi, hl, hr, ht⟩ := h
  unfold Row.mass at hb hf
  let x := max 0 (b.idle + f.both - 1)
  let u := max 0 (b.left - f.left)
  let v := max 0 (b.right - f.right)
  have hu : u ≤ b.left := max_le b.nl (sub_le_self _ f.nl)
  have hv : v ≤ b.right := max_le b.nr (sub_le_self _ f.nr)
  have va : v ≤ f.both - b.both :=
    max_le (by linarith only [ht]) (by linarith only [hb, hf, hl])
  have vb : v ≤ f.both - b.both - (b.left - f.left) :=
    max_le (by linarith only [hb, hf, hr]) (by linarith only [hb, hf, hi])
  have uv : u ≤ f.both - b.both - v :=
    max_le (by linarith only [va]) (by linarith only [vb])
  have hx : x ≤ f.both - b.both - (u + v) :=
    max_le (by linarith only [uv]) (by linarith only [hb, hu, hv])
  have lx : b.idle + f.both - 1 ≤ x := le_max_right _ _
  obtain ⟨y, z, uy, yl, vz, zr, e⟩ := splitSum hu hv
    (show u + v ≤ f.both - b.both - x by linarith only [hx])
    (by linarith only [hb, lx])
  obtain ⟨ny, ly⟩ := max_le_iff.mp uy
  obtain ⟨nz, rz⟩ := max_le_iff.mp vz
  exact ⟨y, z, ny, yl, by linarith only [ly], nz, zr, by linarith only [rz], e⟩

/-- Sharp range of the partner-only double weight, including both endpoints. -/
theorem sharp {b f : Row} (hb : b.mass = 1) (hf : f.mass = 1) (d : ℝ) :
    Coupled b f d ↔ Ordered b f ∧ max 0 (b.idle + f.both - 1) ≤ d ∧ d ≤ f.both := by
  constructor
  · rintro ⟨o, l, r, s, ho, hl, hr, hs, a, c, e, j, t⟩
    unfold Row.mass at ho hl hr hs j hf
    refine ⟨⟨?_, ?_, ?_, ?_⟩, max_le ?_ ?_, ?_⟩
    · linarith only [ho, a, o.nl, o.nr, o.nb]
    · linarith only [ho, hl, a, c, o.nr, o.nb, l.nr, l.nb]
    · linarith only [ho, hr, a, e, o.nl, o.nb, r.nl, r.nb]
    · linarith only [hs, j, o.nb, l.nr, l.nb, r.nl, r.nb]
    · linarith only [t, o.nb, l.nb, r.nb, s.nb]
    · linarith only [ho, hf, a, c, e, t, l.ni, l.nl, r.ni, r.nr, l.nb, r.nb, s.nb]
    · linarith only [j, t, l.nr, r.nl, s.ni, s.nl, s.nr]
  rintro ⟨h, low, high⟩
  let x := max 0 (b.idle + f.both - 1)
  have nx : 0 ≤ x := le_max_left _ _
  obtain ⟨y, z, ny, yl, ly, nz, zr, rz, yz⟩ := allocate hb hf h
  change y + z = f.both - b.both - x at yz
  obtain ⟨p, w, np, py, nw, wz, pw⟩ := splitSum ny (add_nonneg nz b.nb)
    (show 0 + 0 ≤ d - x by linarith only [low]) (by linarith only [high, yz])
  obtain ⟨q, t, nq, qz, nt, tb, qt⟩ := splitSum nz b.nb
    (by linarith only [nw]) wz
  let o : Row := ⟨f.idle, f.left - (b.left - y), f.right - (b.right - z), x,
    f.ni, sub_nonneg.mpr ly, sub_nonneg.mpr rz, nx⟩
  let l : Row := ⟨0, b.left - y, y - p, p, le_refl _, sub_nonneg.mpr yl,
    sub_nonneg.mpr py, np⟩
  let r : Row := ⟨0, z - q, b.right - z, q, le_refl _, sub_nonneg.mpr qz,
    sub_nonneg.mpr zr, nq⟩
  let s : Row := ⟨b.both - t, 0, 0, t, sub_nonneg.mpr tb, le_refl _, le_refl _, nt⟩
  refine ⟨o, l, r, s, ?_⟩
  unfold Row.mass at hb hf
  dsimp only [Row.mass, o, l, r, s]
  exact ⟨by linarith only [hb, hf, yz], by linarith only [py], by linarith only [qz],
    by linarith only [tb], rfl, by linarith only [yl], by linarith only [zr],
    by linarith only [yz], by linarith only [pw, qt]⟩

end Partner

end

#print axioms Partner.splitSum
#print axioms Partner.allocate
#print axioms Partner.sharp
