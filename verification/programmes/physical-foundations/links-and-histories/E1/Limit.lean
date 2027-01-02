import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
/-! The same law "no run is lost when two ways are recombined", for ways of a couple, gives S ≤ 2√2.
Amounts: any commutative group. No wave, no square, no inner product is assumed. -/
namespace E1L
variable {G : Type*} [AddCommGroup G]
def NoLoss (w : G → ℝ) : Prop := ∀ x y, w (x+y) + w (x-y) = 2 * w x + 2 * w y
noncomputable def D (w : G → ℝ) (x y : G) : ℝ := (w (x+y) - w x - w y) / 2
variable {w : G → ℝ}
theorem add (h : NoLoss w) (x x' y : G) : D w (x+x') y = D w x y + D w x' y := by
  have a := h (x+x') y
  have b := h (x-y) x'
  have c := h x (x'+y)
  have d := h x y
  rw [show x-y+x' = x+x'-y by abel] at b
  rw [show x+(x'+y) = x+x'+y by abel, show x-(x'+y) = x-y-x' by abel] at c
  unfold D; linarith
theorem symm (x y : G) : D w x y = D w y x := by unfold D; rw [add_comm x y]; ring
theorem self (h : NoLoss w) (x : G) : D w x x = w x := by
  have a := h x x; have z := h 0 0; simp at a z; unfold D; linarith
noncomputable def hom (h : NoLoss w) (y : G) : G →+ ℝ := AddMonoidHom.mk' (fun x => D w x y) (fun a b => add h a b y)
theorem smul (h : NoLoss w) (m : ℤ) (x y : G) : D w (m • x) y = m * D w x y := by
  have := map_zsmul (hom h y) m x; simpa [hom] using this
theorem comb (h : NoLoss w) (m n : ℤ) (x y : G) :
    w (m • x + n • y) = m^2 * w x + 2*m*n * D w x y + n^2 * w y := by
  rw [← self h, add h, symm (m • x), symm (n • y), add h, add h, smul h, smul h, smul h, smul h,
    symm x (m • x), symm y (m • x), symm x (n • y), symm y (n • y), smul h, smul h, smul h, smul h,
    self h, self h, symm y x]; ring

/-- share of runs leaving at exit a of an act A and exit b of an act B (a, b = 1 or -1) -/
noncomputable def port (w : G → ℝ) (s : G) (A B : G →+ G) (a b : ℤ) : ℝ :=
  w (s + a • A s + b • B s + (a*b) • A (B s)) / 16
noncomputable def corr (w : G → ℝ) (s : G) (A B : G →+ G) : ℝ :=
  port w s A B 1 1 + port w s A B (-1) (-1) - port w s A B 1 (-1) - port w s A B (-1) 1

/-- an act with two exits: done twice it changes nothing, and it loses nothing -/
structure Act (w : G → ℝ) (A : G →+ G) : Prop where
  twice : ∀ x, A (A x) = x
  keeps : ∀ x, w (A x) = w x

theorem corr_eq (h : NoLoss w) (s : G) (A B : G →+ G) (hA : Act w A) (hB : Act w B)
    (far : ∀ x, A (B x) = B (A x)) : corr w s A B = D w (A s) (B s) := by
  have kA : ∀ x y, D w (A x) (A y) = D w x y := by
    intro x y; unfold D; rw [← map_add, hA.keeps, hA.keeps, hA.keeps]
  have kB : ∀ x y, D w (B x) (B y) = D w x y := by
    intro x y; unfold D; rw [← map_add, hB.keeps, hB.keeps, hB.keeps]
  have e1 : D w s (A (B s)) = D w (A s) (B s) := by rw [← kA, hA.twice]
  have e2 : D w (A s) (A (B s)) = D w s (B s) := kA _ _
  have e3 : D w (B s) (A (B s)) = D w s (A s) := by rw [far, kB]
  have full : ∀ x y z t : G, w (x+y+z+t) = w x + w y + w z + w t
      + 2 * (D w x y + D w x z + D w x t + D w y z + D w y t + D w z t) := by
    intro x y z t
    have p := add h x y z; have q := add h (x+y) z t; have r := add h x y t
    unfold D at *; linarith
  have neg : ∀ x y, D w (-x) y = - D w x y := by intro x y; have := smul h (-1) x y; simpa using this
  have neg' : ∀ x y, D w x (-y) = - D w x y := by intro x y; rw [symm, neg, symm]
  have wn : ∀ x, w (-x) = w x := by intro x; rw [← self h, neg, neg', self h]; ring
  unfold corr port
  simp only [one_smul, neg_smul, mul_one, mul_neg, neg_neg, full, neg, neg', wn]
  rw [e1, e2, e3]; ring

/-- One count function on the ways of a couple; two acts on each side; acts on different sides don't
mind the order; nothing is lost; no count is negative. Then S ≤ 2√2. -/
theorem limit (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (one : w s = 1) (A0 A1 B0 B1 : G →+ G)
    (a0 : Act w A0) (a1 : Act w A1) (b0 : Act w B0) (b1 : Act w B1)
    (f00 : ∀ x, A0 (B0 x) = B0 (A0 x)) (f01 : ∀ x, A0 (B1 x) = B1 (A0 x))
    (f10 : ∀ x, A1 (B0 x) = B0 (A1 x)) (f11 : ∀ x, A1 (B1 x) = B1 (A1 x)) :
    corr w s A0 B0 + corr w s A0 B1 + corr w s A1 B0 - corr w s A1 B1 ≤ 2 * √2 := by
  rw [corr_eq h s _ _ a0 b0 f00, corr_eq h s _ _ a0 b1 f01, corr_eq h s _ _ a1 b0 f10, corr_eq h s _ _ a1 b1 f11]
  have key : ∀ m n : ℤ, (m*n : ℝ) * (D w (A0 s) (B0 s) + D w (A0 s) (B1 s) + D w (A1 s) (B0 s) - D w (A1 s) (B1 s))
      ≤ m^2 + 2*n^2 := by
    intro m n
    have p := pos (m • A0 s + (-n) • (B0 s + B1 s))
    have q := pos (m • A1 s + (-n) • (B0 s - B1 s))
    rw [comb h, a0.keeps, one] at p
    rw [comb h, a1.keeps, one] at q
    have l := h (B0 s) (B1 s)
    rw [b0.keeps, b1.keeps, one] at l
    have u : D w (A0 s) (B0 s + B1 s) = D w (A0 s) (B0 s) + D w (A0 s) (B1 s) := by
      rw [symm, add h, symm (B0 s), symm (B1 s)]
    have v : D w (A1 s) (B0 s - B1 s) = D w (A1 s) (B0 s) - D w (A1 s) (B1 s) := by
      have := smul h (-1) (B1 s) (A1 s)
      rw [symm, sub_eq_add_neg, add h, show -(B1 s) = (-1:ℤ) • B1 s by simp, this, symm (B0 s), symm (B1 s)]
      push_cast; ring
    rw [u] at p; rw [v] at q; push_cast at p q
    nlinarith
  by_contra hc
  push Not at hc
  set S := D w (A0 s) (B0 s) + D w (A0 s) (B1 s) + D w (A1 s) (B0 s) - D w (A1 s) (B1 s) with hS
  obtain ⟨t, ht1, ht2⟩ := exists_rat_btwn (show √2 < S - √2 by linarith)
  have r0 : (0:ℝ) < √2 := Real.sqrt_pos.mpr (by norm_num)
  have rr : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have k := key t.num t.den
  have dpos : (0:ℝ) < t.den := by exact_mod_cast t.den_pos
  have te : (t:ℝ) * t.den = t.num := by exact_mod_cast Rat.mul_den_eq_num t
  push_cast at k
  rw [← te] at k
  have k2 : (t:ℝ) * S ≤ t^2 + 2 := by
    have : (t.den:ℝ)^2 * ((t:ℝ) * S) ≤ (t.den:ℝ)^2 * (t^2 + 2) := by nlinarith
    exact le_of_mul_le_mul_left this (by positivity)
  nlinarith

/-! ### A model with S > 2: the uncopied test
Ways of body and device: (yes, up), (yes, down), (no, up), (no, down), along 60°. Energies as for two balls
of masses 3 and 1. The body was prepared yes along 0° (equal velocities 1, 1); the contact, a mere
rearrangement of ways, sent "no" to "down". -/
abbrev V := ℝ × ℝ × ℝ × ℝ
noncomputable def e (v : V) : ℝ := (3*v.1^2 + 3*v.2.1^2 + v.2.2.1^2 + v.2.2.2^2) / 4
def start : V := (1, 0, 0, 1)
/-- body asked along 0°: the collision of masses 3 and 1, for "up" and "down" alike -/
noncomputable def ask0 : V →+ V := AddMonoidHom.mk'
  (fun v => ((v.1+v.2.2.1)/2, (v.2.1+v.2.2.2)/2, (3*v.1-v.2.2.1)/2, (3*v.2.1-v.2.2.2)/2))
  (by intro a b; ext <;> simp <;> ring)
/-- body asked along 120°: the same with the second velocity reversed before and after -/
noncomputable def ask120 : V →+ V := AddMonoidHom.mk'
  (fun v => ((v.1-v.2.2.1)/2, (v.2.1-v.2.2.2)/2, (-3*v.1-v.2.2.1)/2, (-3*v.2.1-v.2.2.2)/2))
  (by intro a b; ext <;> simp <;> ring)
/-- device looked at -/
def look : V →+ V := AddMonoidHom.mk' (fun v => (v.1, -v.2.1, v.2.2.1, -v.2.2.2)) (by intro a b; ext <;> simp <;> ring)
/-- device recombined: up and down exchanged -/
def flip : V →+ V := AddMonoidHom.mk' (fun v => (v.2.1, v.1, v.2.2.2, v.2.2.1)) (by intro a b; ext <;> simp)

theorem model : NoLoss e ∧ (∀ x, 0 ≤ e x) ∧ e start = 1 ∧ Act e ask0 ∧ Act e ask120 ∧ Act e look ∧ Act e flip ∧
    (∀ x, ask0 (look x) = look (ask0 x)) ∧ (∀ x, ask0 (flip x) = flip (ask0 x)) ∧
    (∀ x, ask120 (look x) = look (ask120 x)) ∧ (∀ x, ask120 (flip x) = flip (ask120 x)) := by
  refine ⟨?_, ?_, ?_, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · intro x y; simp [e]; ring
  · intro x; unfold e; positivity
  · simp [e, start]; norm_num
  all_goals intro x
  all_goals first
    | (simp [e, ask0, ask120, look, flip]; done)
    | (simp [e, ask0, ask120, look, flip]; ring1)
    | (ext <;> simp [ask0, ask120, look] <;> ring_nf)
theorem model_value : corr e start ask0 look = 1/2 ∧ corr e start ask120 look = 1/2 ∧
    corr e start ask0 flip = 3/4 ∧ corr e start ask120 flip = -3/4 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [corr, port, e, start, ask0, ask120, look, flip] <;> norm_num
end E1L
#print axioms E1L.limit
#print axioms E1L.model
#print axioms E1L.model_value
