import Copies
/-! No reading without disturbance, rounded rule, q = 2, stripes, ANY other wrong cells anywhere (any device, any number of devices).
A signal runs up a column for ever without delay, echo or stop.  Then erasing it gives another solution of the rule, equal everywhere else:
nothing outside the column ever depends on whether the signal was there. -/
namespace NoTrace
open Copies

variable {w : Nat → Int → Int → Int → Bool} {x0 y0 z0 : Int}
/-- the same world without the contents of the column -/
def erase (w : Nat → Int → Int → Int → Bool) (x0 y0 : Int) (t : Nat) (x y z : Int) : Bool := if x = x0 ∧ y = y0 then false else w t x y z
/-- wrong side neighbours of the column at slice t, height z -/
def side (w : Nat → Int → Int → Int → Bool) (x0 y0 : Int) (t : Nat) (z : Int) : Nat :=
  kk (w t (x0-1) y0 z) (w t (x0+1) y0 z) (w t x0 (y0-1) z) (w t x0 (y0+1) z)

theorem zero4 : ∀ a b c d : Bool, kk a b c d = 0 → a = false ∧ b = false ∧ c = false ∧ d = false := by decide
theorem off (t x y z) (h : ¬ (x = x0 ∧ y = y0)) : erase w x0 y0 t x y z = w t x y z := ite_eq_right h
theorem on (t z) : erase w x0 y0 t x0 y0 z = false := ite_eq_left ⟨rfl, rfl⟩

section
variable (hw : ∀ t x y z, LawAt w t x y z) (free : ∀ t z, w t x0 y0 z = decide (z = z0 + t)) (no4 : ∀ t z, side w x0 y0 t z ≤ 3)
include hw free no4

/-- a signal that goes on undelayed has no wrong cell beside it, one cell ahead and one cell behind; and the column never starts anything -/
theorem clean (t : Nat) : side w x0 y0 (t+1) (z0+t+2) = 0 ∧ side w x0 y0 (t+1) (z0+t) = 0 ∧ ∀ z, side w x0 y0 (t+1) z < 3 := by
  have l : ∀ z, w (t+2) x0 y0 z = xor (w t x0 y0 z) (decide ((w (t+1) x0 y0 (z-1)).toNat + (w (t+1) x0 y0 (z+1)).toNat > side w x0 y0 (t+1) z ∨
      side w x0 y0 (t+1) z ≥ (w (t+1) x0 y0 (z-1)).toNat + (w (t+1) x0 y0 (z+1)).toNat + 3)) := fun z => hw t x0 y0 z
  have a := l (z0+t+2); have b := l (z0+t)
  simp only [free] at a b l
  have na := no4 (t+1) (z0+t+2); have nb := no4 (t+1) (z0+t)
  rw [show decide (z0+t+2 = z0+((t+2:Nat):Int)) = true by simp; omega, show decide (z0+t+2 = z0+(t:Int)) = false by simp; omega,
    show decide (z0+t+2-1 = z0+((t+1:Nat):Int)) = true by simp; omega, show decide (z0+t+2+1 = z0+((t+1:Nat):Int)) = false by simp; omega] at a
  rw [show decide (z0+(t:Int) = z0+((t+2:Nat):Int)) = false by simp; omega, show decide True = true from rfl,
    show decide (z0+t-1 = z0+((t+1:Nat):Int)) = false by simp; omega, show decide (z0+t+1 = z0+((t+1:Nat):Int)) = true by simp; omega] at b
  simp at a b
  have a0 : side w x0 y0 (t+1) (z0+t+2) = 0 := by omega
  have b0 : side w x0 y0 (t+1) (z0+t) = 0 := by omega
  refine ⟨a0, b0, fun z => ?_⟩
  by_cases h1 : z = z0+t+2
  · subst h1; omega
  by_cases h2 : z = z0+t
  · subst h2; omega
  have c := l z
  rw [show decide (z = z0+((t+2:Nat):Int)) = false by simp; omega, show decide (z = z0+(t:Int)) = false by simp; omega,
    show decide (z-1 = z0+((t+1:Nat):Int)) = false by simp; omega, show decide (z+1 = z0+((t+1:Nat):Int)) = false by simp; omega] at c
  simp at c; omega

/-- **An undisturbed signal leaves no trace.** -/
theorem no_trace (start : side w x0 y0 0 (z0+1) = 0) : ∀ t x y z, LawAt (erase w x0 y0) t x y z := by
  intro t x y z
  have cl := clean hw free no4
  by_cases col : x = x0 ∧ y = y0
  · obtain ⟨rfl, rfl⟩ := col
    have k := (cl t).2.2 z
    unfold LawAt; dsimp only
    rw [on, on, on, on, off _ _ _ _ (by omega), off _ _ _ _ (by omega), off _ _ _ _ (by omega), off _ _ _ _ (by omega)]
    unfold side at k; simp; omega
  · have L := hw t x y z
    unfold LawAt at L ⊢; dsimp only at L ⊢
    rw [off _ _ _ _ col, off _ _ _ _ col, off _ _ _ _ col, off _ _ _ _ col]
    -- is (x,y) beside the column at the height of the signal?
    by_cases adj : (x = x0+1 ∧ y = y0 ∨ x = x0-1 ∧ y = y0 ∨ x = x0 ∧ y = y0+1 ∨ x = x0 ∧ y = y0-1) ∧ z = z0+t+1
    · obtain ⟨adj, hz⟩ := adj
      have s1 := (cl t).1; have s2 := (cl t).2.1; have s3 := (cl (t+1)).2.1
      have s4 : side w x0 y0 t (z0+t+1) = 0 := by
        cases t with
        | zero => simpa using start
        | succ t => have := (cl t).1; rwa [show z0+(t:Int)+2 = z0+((t+1:Nat):Int)+1 by omega] at this
      rw [show z0+((t+1:Nat):Int) = z0+t+1 by omega] at s3
      obtain ⟨a1, a2, a3, a4⟩ := zero4 _ _ _ _ s1
      obtain ⟨b1, b2, b3, b4⟩ := zero4 _ _ _ _ s2
      obtain ⟨c1, c2, c3, c4⟩ := zero4 _ _ _ _ s3
      obtain ⟨d1, d2, d3, d4⟩ := zero4 _ _ _ _ s4
      have gen : ∀ p q r s : Bool, (false = xor false (decide (false.toNat + false.toNat > kk p q r s ∨ kk p q r s ≥ false.toNat + false.toNat + 3))) →
          (false = xor false (decide (false.toNat + false.toNat > kk false q r s ∨ kk false q r s ≥ false.toNat + false.toNat + 3))) ∧
          (false = xor false (decide (false.toNat + false.toNat > kk p false r s ∨ kk p false r s ≥ false.toNat + false.toNat + 3))) ∧
          (false = xor false (decide (false.toNat + false.toNat > kk p q false s ∨ kk p q false s ≥ false.toNat + false.toNat + 3))) ∧
          (false = xor false (decide (false.toNat + false.toNat > kk p q r false ∨ kk p q r false ≥ false.toNat + false.toNat + 3))) := by decide
      subst hz
      rw [show z0+(t:Int)+1-1 = z0+t by omega, show z0+(t:Int)+1+1 = z0+t+2 by omega] at L ⊢
      rcases adj with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · rw [show x0+1-1 = x0 by omega] at L ⊢
        rw [c2, d2, b2, a2] at L ⊢
        rw [on, off _ _ _ _ (by omega), off _ _ _ _ (by omega), off _ _ _ _ (by omega)]
        exact (gen _ _ _ _ L).1
      · rw [show x0-1+1 = x0 by omega] at L ⊢
        rw [c1, d1, b1, a1] at L ⊢
        rw [on, off _ _ _ _ (by omega), off _ _ _ _ (by omega), off _ _ _ _ (by omega)]
        exact (gen _ _ _ _ L).2.1
      · rw [show y0+1-1 = y0 by omega] at L ⊢
        rw [c4, d4, b4, a4] at L ⊢
        rw [on, off _ _ _ _ (by omega), off _ _ _ _ (by omega), off _ _ _ _ (by omega)]
        exact (gen _ _ _ _ L).2.2.1
      · rw [show y0-1+1 = y0 by omega] at L ⊢
        rw [c3, d3, b3, a3] at L ⊢
        rw [on, off _ _ _ _ (by omega), off _ _ _ _ (by omega), off _ _ _ _ (by omega)]
        exact (gen _ _ _ _ L).2.2.2
    · -- otherwise the column shows nothing here anyway
      have same : ∀ x' y', (x' = x-1 ∧ y' = y ∨ x' = x+1 ∧ y' = y ∨ x' = x ∧ y' = y-1 ∨ x' = x ∧ y' = y+1) → erase w x0 y0 (t+1) x' y' z = w (t+1) x' y' z := by
        intro x' y' h
        by_cases e : x' = x0 ∧ y' = y0
        · obtain ⟨rfl, rfl⟩ := e
          rw [on, free]; symm; simp; intro hz; apply adj; omega
        · exact off _ _ _ _ e
      rw [same _ _ (.inl ⟨rfl, rfl⟩), same _ _ (.inr (.inl ⟨rfl, rfl⟩)), same _ _ (.inr (.inr (.inl ⟨rfl, rfl⟩))), same _ _ (.inr (.inr (.inr ⟨rfl, rfl⟩)))]
      exact L
end

/-- the marks are determined by the two start slices -/
theorem determined {w v : Nat → Int → Int → Int → Bool} (hw : ∀ t x y z, LawAt w t x y z) (hv : ∀ t x y z, LawAt v t x y z)
    (s0 : ∀ x y z, w 0 x y z = v 0 x y z) (s1 : ∀ x y z, w 1 x y z = v 1 x y z) : ∀ t x y z, w t x y z = v t x y z := by
  have both : ∀ t, (∀ x y z, w t x y z = v t x y z) ∧ (∀ x y z, w (t+1) x y z = v (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨s0, s1⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z => ?_⟩
      have a := hw t x y z; have b := hv t x y z
      unfold LawAt at a b; dsimp only at a b
      rw [show t+1+1 = t+2 by omega, a, b]
      simp only [ih.1, ih.2]
  exact fun t => (both t).1

/-- **Every reading disturbs.** `w`: world with the signal, `v`: the world that starts the same but without it.
If at any later tick any cell outside the column differs, then the signal did not simply run on: it was delayed, stopped, doubled or echoed. -/
theorem reading_disturbs {w v : Nat → Int → Int → Int → Bool} (hw : ∀ t x y z, LawAt w t x y z) (hv : ∀ t x y z, LawAt v t x y z)
    (no4 : ∀ t z, side w x0 y0 t z ≤ 3) (start : side w x0 y0 0 (z0+1) = 0)
    (s0 : ∀ x y z, v 0 x y z = erase w x0 y0 0 x y z) (s1 : ∀ x y z, v 1 x y z = erase w x0 y0 1 x y z)
    (seen : ∃ t x y z, ¬ (x = x0 ∧ y = y0) ∧ w t x y z ≠ v t x y z) : ¬ ∀ t z, w t x0 y0 z = decide (z = z0 + t) := by
  intro free
  obtain ⟨t, x, y, z, h, d⟩ := seen
  have := determined hv (no_trace hw free no4 start) s0 s1 t x y z
  rw [off _ _ _ _ h] at this
  exact d this.symm
end NoTrace
#print axioms NoTrace.no_trace
#print axioms NoTrace.reading_disturbs
