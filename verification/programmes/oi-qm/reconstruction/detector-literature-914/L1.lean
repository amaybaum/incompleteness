import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# A common phase at two sites

For collinear cross terms use one real cosine in the closed interval.
At a present site the margin is the squared scaled coupling minus the
squared detuning. Use zero margin on vacancy. A candidate request is
strict, a miss uses the negated margin and allows equality. The field
and normalization hypotheses of L1.md enter before this calculation.
-/

noncomputable section
namespace Aperture
set_option autoImplicit false

structure Request where
  base : ℝ
  slope : ℝ
  strict : Bool

def cut (strict : Bool) (a b : ℝ) : Prop :=
  a < b ∨ strict = false ∧ a = b

def sat (p : Request) (x : ℝ) : Prop :=
  cut p.strict 0 (p.base + p.slope * x)

def box (x : ℝ) : Prop := -1 ≤ x ∧ x ≤ 1

def alone (p : Request) : Prop := sat p (-1) ∨ sat p 1

def joint (p q : Request) : Prop := ∃ x, box x ∧ sat p x ∧ sat q x

/-- An extra test only when the first signed margin increases and the second decreases. -/
def compatible (p q : Request) : Prop :=
  0 < p.slope → q.slope < 0 →
    cut (p.strict || q.strict) (-p.base / p.slope) (q.base / -q.slope)

variable {p q : Request} {x y : ℝ}

theorem miss (a b x : ℝ) : sat ⟨-a, -b, false⟩ x ↔ ¬sat ⟨a, b, true⟩ x := by
  simp [sat, cut]
  constructor
  · rintro (h | h) <;> linarith
  · intro h
    rcases lt_or_eq_of_le h with k | k
    · exact Or.inl (by linarith)
    · exact Or.inr (by linarith)

private theorem grow (s : sat p x) (m : p.slope * x ≤ p.slope * y) : sat p y := by
  have h := add_le_add_right m p.base
  rcases s with s | ⟨e, s⟩
  · exact Or.inl (lt_of_lt_of_le s h)
  · rcases lt_or_eq_of_le h with j | j
    · exact Or.inl (s.trans_lt j)
    · exact Or.inr ⟨e, s.trans j⟩

private theorem high (a : alone p) (h : 0 ≤ p.slope) : sat p 1 := by
  rcases a with l | r
  · exact grow l (mul_le_mul_of_nonneg_left (by linarith) h)
  · exact r

private theorem low (a : alone p) (h : p.slope ≤ 0) : sat p (-1) := by
  rcases a with l | r
  · exact l
  · exact grow r (mul_le_mul_of_nonpos_left (by linarith) h)

theorem one (p : Request) : (∃ x, box x ∧ sat p x) ↔ alone p := by
  constructor
  · rintro ⟨x, h, s⟩
    rcases le_total p.slope 0 with n | m
    · exact Or.inl (grow s (mul_le_mul_of_nonpos_left h.1 n))
    · exact Or.inr (grow s (mul_le_mul_of_nonneg_left h.2 m))
  · rintro (l | r)
    · exact ⟨-1, ⟨le_rfl, by linarith⟩, l⟩
    · exact ⟨1, ⟨by linarith, le_rfl⟩, r⟩

private theorem rise (h : 0 < p.slope) :
    sat p x ↔ cut p.strict (-p.base / p.slope) x := by
  unfold sat cut
  rw [div_lt_iff₀ h, div_eq_iff h.ne']
  apply or_congr
  · constructor <;> intro j <;> linarith
  · apply and_congr_right
    intro _
    constructor <;> intro j <;> linarith

private theorem fall (h : p.slope < 0) :
    sat p x ↔ cut p.strict x (p.base / -p.slope) := by
  have hn : 0 < -p.slope := neg_pos.mpr h
  unfold sat cut
  rw [lt_div_iff₀ hn, eq_div_iff hn.ne']
  apply or_congr
  · constructor <;> intro j <;> linarith
  · apply and_congr_right
    intro _
    constructor <;> intro j <;> linarith

private theorem necessary (u : sat p x) (v : sat q x) : compatible p q := by
  intro hp hq
  rcases (rise hp).mp u with l | ⟨s, l⟩ <;>
    rcases (fall hq).mp v with r | ⟨t, r⟩
  · exact Or.inl (lt_trans l r)
  · exact Or.inl (l.trans_eq r)
  · exact Or.inl (l.trans_lt r)
  · exact Or.inr ⟨by rw [s, t]; rfl, l.trans r⟩

private theorem between {a b : ℝ} {s t : Bool}
    (ha : cut s a 1) (hb : cut t (-1) b) (hc : cut (s || t) a b) :
    ∃ x, box x ∧ cut s a x ∧ cut t x b := by
  by_cases l : a < -1
  · exact ⟨-1, ⟨le_rfl, by linarith⟩, Or.inl l, hb⟩
  by_cases r : 1 < b
  · exact ⟨1, ⟨by linarith, le_rfl⟩, ha, Or.inl r⟩
  rcases hc with g | ⟨e, g⟩
  · exact ⟨(a+b)/2, ⟨by linarith, by linarith⟩, Or.inl (by linarith), Or.inl (by linarith)⟩
  · have both : s = false ∧ t = false := by simpa using e
    exact ⟨a, ⟨by linarith, by linarith⟩, Or.inr ⟨both.1, rfl⟩, Or.inr ⟨both.2, g⟩⟩

private theorem opposite (a : alone p) (b : alone q) (h : compatible p q)
    (u : 0 < p.slope) (v : q.slope < 0) : joint p q := by
  obtain ⟨x, hx, l, r⟩ := between ((rise u).mp (high a u.le))
    ((fall v).mp (low b v.le)) (h u v)
  exact ⟨x, hx, (rise u).mpr l, (fall v).mpr r⟩

/-- Exact endpoint and compatibility test for both requests on one input. -/
theorem two (p q : Request) :
    joint p q ↔ alone p ∧ alone q ∧ compatible p q ∧ compatible q p := by
  constructor
  · rintro ⟨x, h, u, v⟩
    exact ⟨(one p).mp ⟨x, h, u⟩, (one q).mp ⟨x, h, v⟩, necessary u v, necessary v u⟩
  · rintro ⟨a, b, h, k⟩
    by_cases both : 0 ≤ p.slope ∧ 0 ≤ q.slope
    · exact ⟨1, ⟨by linarith, le_rfl⟩, high a both.1, high b both.2⟩
    by_cases down : p.slope ≤ 0 ∧ q.slope ≤ 0
    · exact ⟨-1, ⟨le_rfl, by linarith⟩, low a down.1, low b down.2⟩
    rcases le_total p.slope 0 with n | m
    · have u := lt_of_not_ge (fun z => down ⟨n, z⟩)
      have v := lt_of_not_ge (fun z => both ⟨z, u.le⟩)
      obtain ⟨x, hx, s, t⟩ := opposite b a k u v
      exact ⟨x, hx, t, s⟩
    · have v := lt_of_not_ge (fun z => both ⟨m, z⟩)
      have u := lt_of_not_ge (fun z => down ⟨z, v.le⟩)
      exact opposite a b h u v

private theorem gap (a : alone p) (b : alone q) (s : p.strict = true)
    (t : q.strict = true) (h : ¬compatible p q) :
    ∃ x, box x ∧ ¬sat p x ∧ ¬sat q x := by
  have u : 0 < p.slope := by
    by_contra z
    exact h (fun k _ => (z k).elim)
  have v : q.slope < 0 := by
    by_contra z
    exact h (fun _ k => (z k).elim)
  have rev : q.base / -q.slope ≤ -p.base / p.slope :=
    le_of_not_gt (fun k => h (fun _ _ => Or.inl k))
  have l := (rise u).mp (high a u.le)
  have r := (fall v).mp (low b v.le)
  simp [cut, s, t] at l r
  refine ⟨-p.base / p.slope, ⟨r.le.trans rev, l.le⟩, ?_, ?_⟩
  · rw [rise u]
    simp [cut, s]
  · rw [fall v]
    simpa [cut, t] using rev

/-- Over the whole closed cosine range, two individually accessible strict
candidates cannot give exactly one candidate everywhere. -/
theorem overlap_or_miss (a : alone p) (b : alone q) (s : p.strict = true)
    (t : q.strict = true) :
    joint p q ∨ ∃ x, box x ∧ ¬sat p x ∧ ¬sat q x := by
  by_cases h : compatible p q
  · by_cases k : compatible q p
    · exact Or.inl ((two p q).mpr ⟨a, b, h, k⟩)
    · obtain ⟨x, hx, l, r⟩ := gap b a t s k
      exact Or.inr ⟨x, hx, r, l⟩
  · exact Or.inr (gap a b s t h)

#print axioms miss
#print axioms one
#print axioms two
#print axioms overlap_or_miss

end Aperture
