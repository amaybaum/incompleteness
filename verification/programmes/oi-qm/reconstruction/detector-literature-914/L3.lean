import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-!
A finite list of weighted gates. Each row may include all previous exposures.
No independence, local response or monotone acceptance assumption enters the
service correction. The initial deficit is a separate input to any application.
-/

noncomputable section

namespace Triggered

set_option autoImplicit false

variable {ι : Type}

def bit (b : Bool) : ℝ := if b then 1 else 0

def total (f : ι → ℝ) : List (ι × ℝ) → ℝ
  | [] => 0
  | a :: as => a.2 * f a.1 + total f as

structure Gates (ι : Type) where
  rows : List (ι × ℝ)
  nonneg : ∀ a ∈ rows, 0 ≤ a.2
  normalized : total (fun _ => 1) rows = 1

structure Stage (ι : Type) where
  t : ι → Bool
  r : ι → Bool

def Stage.both (x : Stage ι) (i : ι) := x.t i && x.r i

def gain (x y : ι → Bool) (i : ι) := !x i && y i

namespace Gates

variable (w : Gates ι)

def mean (f : ι → ℝ) := total f w.rows

def p (x : ι → Bool) := w.mean (fun i => bit (x i))

private theorem add (f g : ι → ℝ) :
    w.mean (fun i => f i + g i) = w.mean f + w.mean g := by
  unfold mean
  generalize w.rows = l
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    simp only [total, ih, mul_add]
    ac_rfl

private theorem mono {f g : ι → ℝ} (h : ∀ i, f i ≤ g i) :
    w.mean f ≤ w.mean g := by
  suffices ∀ l : List (ι × ℝ), (∀ a ∈ l, 0 ≤ a.2) → total f l ≤ total g l from
    this w.rows w.nonneg
  intro l
  induction l with
  | nil =>
    intro _
    exact le_refl _
  | cons a l ih =>
    intro hw
    exact add_le_add (mul_le_mul_of_nonneg_left (h a.1) (hw a (by simp)))
      (ih (fun b hb => hw b (List.mem_cons_of_mem _ hb)))

private theorem positive (x : ι → Bool) : 0 ≤ w.p x := by
  have h : w.mean (fun _ => 0) = 0 := by
    unfold mean
    generalize w.rows = l
    induction l with
    | nil => rfl
    | cons a l ih => simp [total, ih]
  rw [← h]
  exact w.mono (fun i => by cases x i <;> simp [bit])

private theorem gain_le (x y : ι → Bool) : w.p (gain x y) ≤ w.p y := by
  apply w.mono
  intro i
  cases hx : x i <;> cases hy : y i <;> simp [gain, bit, hx, hy]

/-- Every actual event is retained or gained. -/
theorem balance (x y : ι → Bool) :
    w.p x = w.p y - w.p (gain x y) + w.p (gain y x) := by
  have h : (fun i => bit (x i) + bit (gain x y i)) =
      (fun i => bit (y i) + bit (gain y x i)) := by
    funext i
    cases hx : x i <;> cases hy : y i <;> simp [gain, bit, hx, hy]
  have e := congrArg w.mean h
  rw [w.add, w.add] at e
  unfold p
  linarith only [e]

/-- Losing a double requires at least one single to disappear. -/
theorem cover (x y : Stage ι) :
    w.p (gain y.both x.both) ≤ w.p (gain y.t x.t) + w.p (gain y.r x.r) := by
  unfold p
  rw [← w.add]
  apply w.mono
  intro i
  by_cases h : gain y.both x.both i = true
  · simp [gain, Stage.both] at h
    obtain ⟨h, ht, hr⟩ := h
    cases yt : y.t i <;> cases yr : y.r i <;>
      simp [gain, Stage.both, bit, ht, hr, yt, yr] at h ⊢
  · have hb (v : Bool) : 0 ≤ bit v := by cases v <;> simp [bit]
    rw [show bit (gain y.both x.both i) = 0 by simp [bit, h]]
    exact add_nonneg (hb _) (hb _)

def deficit (x : Stage ι) := w.p x.t * w.p x.r - w.p x.both

def charge (x y : Stage ι) :=
  let a := w.p y.t
  let b := w.p y.r
  let g := w.p (gain x.t y.t)
  let h := w.p (gain x.r y.r)
  b * g + a * h - g * h + (1 - min (a - g) (b - h)) * w.p (gain y.both x.both)

private theorem account (a b g h u v l : ℝ)
    (ha : g ≤ a) (hb : h ≤ b) (hu : 0 ≤ u) (hv : 0 ≤ v) (hl : l ≤ u + v) :
    a * b - (a - g + u) * (b - h + v) + l ≤
      b * g + a * h - g * h + (1 - min (a - g) (b - h)) * l := by
  have hm := le_min (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)
  linarith only [mul_le_mul_of_nonneg_left hl hm,
    mul_le_mul_of_nonneg_right (min_le_left (a - g) (b - h)) hv,
    mul_le_mul_of_nonneg_right (min_le_right (a - g) (b - h)) hu, mul_nonneg hu hv]

/-- The charge needs final singles, gains and double losses only. -/
theorem step (x y : Stage ι) : w.deficit y ≤ w.deficit x + w.charge x y := by
  have h := account _ _ _ _ _ _ _ (w.gain_le x.t y.t) (w.gain_le x.r y.r)
    (w.positive (gain y.t x.t)) (w.positive (gain y.r x.r)) (w.cover x y)
  unfold deficit charge
  rw [w.balance x.t y.t, w.balance x.r y.r]
  linarith only [h, w.balance x.both y.both, w.positive (gain x.both y.both)]

/-- Raw edges to qualifying stops to actual singles, then coincidence veto.
No implication between a coincidence and the two singles is assumed. -/
theorem registered (R A S : Stage ι) (C : ι → Bool) :
    w.p S.t * w.p S.r - w.p C ≤ w.deficit R + w.charge R A +
      w.charge A S + w.p (gain C S.both) := by
  have h := w.step A S
  unfold deficit at h
  have k := w.step R A
  unfold deficit at k ⊢
  linarith only [h, k, w.balance S.both C, w.positive (gain S.both C)]

end Gates

#print axioms Gates.balance
#print axioms Gates.cover
#print axioms Gates.step
#print axioms Gates.registered

end Triggered

end
