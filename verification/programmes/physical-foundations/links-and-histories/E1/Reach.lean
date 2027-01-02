import Time
import Mathlib.Algebra.Module.Rat
import Mathlib.Algebra.Module.Prod
/-! Which amounts of (body, device) can be made from "yes, blank", and is silence on these enough? Yes, if the
device has an even recombiner of its own. `silent_limit` is EX's theorem (EX/Time.lean). -/
namespace E1L
abbrev Q4 := ℚ × ℚ × ℚ × ℚ
/-- energies 3,3,1,1 (ways yes-up, yes-down, no-up, no-down) -/
noncomputable def eQ (v : Q4) : ℝ := (3*(v.1:ℝ)^2 + 3*(v.2.1:ℝ)^2 + (v.2.2.1:ℝ)^2 + (v.2.2.2:ℝ)^2) / 4
/-- amounts that can be made, up to a common factor: collision 3:1 of the body, contact ("no" turns the device over),
turning the device over, and the device's even recombiner (factor 1/√2 left out) -/
inductive Made : Q4 → Prop
  | start : Made (1,0,0,0)
  | body {a b c d : ℚ} : Made (a,b,c,d) → Made ((a+c)/2, (b+d)/2, (3*a-c)/2, (3*b-d)/2)
  | contact {a b c d : ℚ} : Made (a,b,c,d) → Made (a,b,d,c)
  | over {a b c d : ℚ} : Made (a,b,c,d) → Made (b,a,d,c)
  | mix {a b c d : ℚ} : Made (a,b,c,d) → Made ((a+b)/2, (a-b)/2, (c+d)/2, (c-d)/2)

theorem smulQ {F : Q4 → ℝ} (h : NoLoss F) (q : ℚ) (x y : Q4) : D F (q • x) y = q * D F x y := by
  have := map_rat_smul (hom h y) q x
  simpa [hom, Rat.smul_def] using this

/-- a count that obeys "nothing lost" and vanishes on all amounts that can be made vanishes everywhere -/
theorem made_enough {F : Q4 → ℝ} (h : NoLoss F) (z : ∀ s, Made s → F s = 0) (s : Q4) : F s = 0 := by
  have ex : ∀ a b c d : ℚ, F (a,b,c,d) = a^2 * F (1,0,0,0) + b^2 * F (0,1,0,0) + c^2 * F (0,0,1,0) + d^2 * F (0,0,0,1)
      + 2*a*b * D F (1,0,0,0) (0,1,0,0) + 2*a*c * D F (1,0,0,0) (0,0,1,0) + 2*a*d * D F (1,0,0,0) (0,0,0,1)
      + 2*b*c * D F (0,1,0,0) (0,0,1,0) + 2*b*d * D F (0,1,0,0) (0,0,0,1) + 2*c*d * D F (0,0,1,0) (0,0,0,1) := by
    intro a b c d
    have e : ((a,b,c,d) : Q4) = a • (1,0,0,0) + b • (0,1,0,0) + c • (0,0,1,0) + d • (0,0,0,1) := by ext <;> simp
    have r : ∀ x y t : Q4, D F x (y+t) = D F x y + D F x t := by intro x y t; rw [symm, add h, symm y, symm t]
    have sr : ∀ (q : ℚ) (x y : Q4), D F x (q • y) = q * D F x y := by intro q x y; rw [symm, smulQ h, symm]
    rw [e, ← self h]
    simp only [add h, r, smulQ h, sr, self h]
    rw [symm (0,1,0,0) (1,0,0,0), symm (0,0,1,0) (1,0,0,0), symm (0,0,0,1) (1,0,0,0), symm (0,0,1,0) (0,1,0,0),
      symm (0,0,0,1) (0,1,0,0), symm (0,0,0,1) (0,0,1,0)]
    ring
  have m0 := Made.start
  have m1 := m0.body
  have m2 := m0.over
  have m3 := m0.mix
  have m4 := m1.contact
  have m5 := m1.over
  have m6 := m1.mix
  have m7 := m4.body
  have m8 := m4.over
  have m9 := m8.mix
  have z0 := z _ m0; have z1 := z _ m1; have z2 := z _ m2; have z3 := z _ m3; have z4 := z _ m4
  have z5 := z _ m5; have z6 := z _ m6; have z7 := z _ m7; have z8 := z _ m8; have z9 := z _ m9
  rw [ex] at z1 z3 z4 z5 z6 z7 z8 z9
  norm_num [z0, z2] at z1 z3 z4 z5 z6 z7 z8 z9
  obtain ⟨a, b, c, d⟩ := s
  have k2 : F (0,0,1,0) = 0 := by linarith
  have k3 : F (0,0,0,1) = 0 := by linarith
  have k01 : D F (1,0,0,0) (0,1,0,0) = 0 := by linarith
  have k02 : D F (1,0,0,0) (0,0,1,0) = 0 := by linarith
  have k03 : D F (1,0,0,0) (0,0,0,1) = 0 := by linarith
  have k12 : D F (0,1,0,0) (0,0,1,0) = 0 := by linarith
  have k13 : D F (0,1,0,0) (0,0,0,1) = 0 := by linarith
  have k23 : D F (0,0,1,0) (0,0,0,1) = 0 := by linarith
  rw [ex, z0, z2, k2, k3, k01, k02, k03, k12, k13, k23]; ring

theorem diff_noLoss {w : Q4 → ℝ} (h : NoLoss w) (A A' : Q4 →+ Q4) : NoLoss fun s => w (s + A s) - w (s + A' s) := by
  intro x y
  have p := h (x + A x) (y + A y); have q := h (x + A' x) (y + A' y)
  simp only [map_add, map_sub]
  rw [show x+y+(A x+A y) = x+A x+(y+A y) by abel, show x-y+(A x-A y) = x+A x-(y+A y) by abel,
    show x+y+(A' x+A' y) = x+A' x+(y+A' y) by abel, show x-y+(A' x-A' y) = x+A' x-(y+A' y) by abel]
  linarith

/-- Acts of its own in every context; silence only for the amounts that can be MADE. Then S ≤ 2√2. -/
theorem made_limit (s : Q4) (one : eQ s = 1) (A B : Bool → Bool → (Q4 →+ Q4))
    (a : ∀ x y, Act eQ (A x y)) (b : ∀ x y, Act eQ (B x y))
    (silentA : ∀ x s, Made s → eQ (s + A x false s) = eQ (s + A x true s))
    (silentB : ∀ y s, Made s → eQ (s + B false y s) = eQ (s + B true y s)) :
    corr eQ s (A false false) (B false false) + corr eQ s (A false true) (B false true) + corr eQ s (A true false) (B true false)
      - corr eQ s (A true true) (B true true) ≤ 2 * √2 := by
  have h : NoLoss eQ := by intro x y; simp [eQ]; ring
  have pos : ∀ x, 0 ≤ eQ x := by intro x; unfold eQ; positivity
  exact silent_limit h pos s one A B a b
    (fun x s => sub_eq_zero.mp (made_enough (diff_noLoss h (A x false) (A x true)) (fun s m => sub_eq_zero.mpr (silentA x s m)) s))
    (fun y s => sub_eq_zero.mp (made_enough (diff_noLoss h (B false y) (B true y)) (fun s m => sub_eq_zero.mpr (silentB y s m)) s))
end E1L
#print axioms E1L.made_enough
#print axioms E1L.made_limit
