import Mathlib
import Line
/-! q = 2. The striped background X_t(x,y,z) = (floor(t/2)+x+y) mod 2 and errors in many separated columns at once.
Uses `Line.lean` (rule, line rule, clearing in one column). -/
namespace Stripes
open Line

/-- the striped background -/
def bg (t : ℕ) (x y : ℤ) : ℤ := (((t/2 : ℕ) : ℤ) + x + y) % 2

theorem bg01 (t x y) : bg t x y = 0 ∨ bg t x y = 1 := by unfold bg; omega
theorem bg2 (t x y) : bg (t+2) x y = 1 - bg t x y := by unfold bg; omega
theorem bxp (t x y) : bg t (x+1) y = 1 - bg t x y := by unfold bg; omega
theorem bxm (t x y) : bg t (x-1) y = 1 - bg t x y := by unfold bg; omega
theorem byp (t x y) : bg t x (y+1) = 1 - bg t x y := by unfold bg; omega
theorem bym (t x y) : bg t x (y-1) = 1 - bg t x y := by unfold bg; omega

/-- stripes with the cells marked by `w` flipped -/
def fl (b : Bool) (v : ℤ) : ℤ := if b then 1 - v else v
def field (w : ℕ → ℤ → ℤ → ℤ → Bool) (t : ℕ) (x y z : ℤ) : ℤ := fl (w t x y z) (bg t x y)

/-- the four side neighbours of a column -/
def sides (C : ℤ → ℤ → Bool) (x y : ℤ) : ℕ :=
  (C (x-1) y).toNat + (C (x+1) y).toNat + (C x (y-1)).toNat + (C x (y+1)).toNat

/-- separated columns: no two members are neighbours, and no other column has more than two members beside it -/
def Separated (C : ℤ → ℤ → Bool) : Prop :=
  ∀ x y, (C x y = true → sides C x y = 0) ∧ (C x y = false → sides C x y ≤ 2)

/-- finite local check, member column: sides clean -/
theorem loc_in : ∀ (v o : Fin 2) (d l r : Bool),
    fl (xor d (l || r)) (1 - (o:ℤ)) =
      (((1-(v:ℤ)) + (1-(v:ℤ)) + (1-(v:ℤ)) + (1-(v:ℤ)) + fl l v + fl r v + 1)/3 - fl d o) % 2 := by decide

/-- finite local check, other column: at most two wrong sides -/
theorem loc_out : ∀ (v o : Fin 2) (a b c d : Bool), a.toNat + b.toNat + c.toNat + d.toNat ≤ 2 →
    1 - (o:ℤ) = ((fl a (1-(v:ℤ)) + fl b (1-(v:ℤ)) + fl c (1-(v:ℤ)) + fl d (1-(v:ℤ)) + v + v + 1)/3 - o) % 2 := by decide

theorem fin_of (t x y) : ∃ v : Fin 2, bg t x y = (v:ℤ) := by
  rcases bg01 t x y with h | h
  · exact ⟨0, by simpa using h⟩
  · exact ⟨1, by simpa using h⟩

/-- Errors that live in separated columns and obey the line rule in each: an exact solution on ℤ³. -/
theorem many_lines {C} (hC : Separated C) (w : ℕ → ℤ → ℤ → ℤ → Bool)
    (off : ∀ t x y z, C x y = false → w t x y z = false)
    (hw : ∀ x y, LineRule fun t z => w t x y z) : Rule (field w) := by
  intro t x y z
  obtain ⟨v, hv⟩ := fin_of (t+1) x y
  obtain ⟨o, ho⟩ := fin_of t x y
  have hl := hw x y t z
  simp only at hl
  unfold S6 field
  simp only [bg2, bxp, bxm, byp, bym, hv, ho]
  cases hc : C x y with
  | true =>
    have hs := (hC x y).1 hc
    unfold sides at hs
    have h1 : C (x-1) y = false := by cases h : C (x-1) y <;> simp_all
    have h2 : C (x+1) y = false := by cases h : C (x+1) y <;> simp_all
    have h3 : C x (y-1) = false := by cases h : C x (y-1) <;> simp_all
    have h4 : C x (y+1) = false := by cases h : C x (y+1) <;> simp_all
    rw [off _ _ _ _ h1, off _ _ _ _ h2, off _ _ _ _ h3, off _ _ _ _ h4, hl]
    simpa [fl] using loc_in v o (w t x y z) (w (t+1) x y (z-1)) (w (t+1) x y (z+1))
  | false =>
    have hs := (hC x y).2 hc
    unfold sides at hs
    have le : ∀ (a b : ℤ), (w (t+1) a b z).toNat ≤ (C a b).toNat := by
      intro a b
      cases h : C a b
      · simp [off _ _ _ _ h]
      · cases w (t+1) a b z <;> simp
    rw [off (t+2) _ _ _ hc, off (t+1) _ _ (z-1) hc, off (t+1) _ _ (z+1) hc, off t _ _ _ hc]
    have := loc_out v o (w (t+1) (x-1) y z) (w (t+1) (x+1) y z) (w (t+1) x (y-1) z) (w (t+1) x (y+1) z)
      (by have := le (x-1) y; have := le (x+1) y; have := le x (y-1); have := le x (y+1); omega)
    simpa [fl] using this

/-- On slices 0 and 1 `X` equals the stripes except for 0/1 values at |z| ≤ L in the columns of `C`. -/
def StartsNear (C : ℤ → ℤ → Bool) (X : ℕ → ℤ → ℤ → ℤ → ℤ) (L : ℕ) : Prop :=
  ∀ s < 2, (∀ x y z : ℤ, ¬ (C x y = true ∧ |z| ≤ L) → X s x y z = bg s x y) ∧
    ∀ x y z, X s x y z = 0 ∨ X s x y z = 1

/-- **Many errors at once.** Any errors in any number of separated columns: the other columns never change, and
every layer |z| ≤ N equals the stripes exactly from tick 3(L+N)+12 on. -/
theorem many_errors_leave {C X L} (hC : Separated C) (hX : Rule X) (h : StartsNear C X L) :
    (∀ t x y z, C x y = false → X t x y z = bg t x y) ∧
    ∀ N : ℕ, ∀ t ≥ 3*(L+N)+12, ∀ x y z : ℤ, |z| ≤ N → X t x y z = bg t x y := by
  let e : ℕ → ℤ → ℤ → ℤ → Bool := fun s x y z => decide (X s x y z ≠ bg s x y)
  let w : ℕ → ℤ → ℤ → ℤ → Bool := fun t x y z => line (e 0 x y) (e 1 x y) t z
  have out : ∀ s < 2, ∀ x y z : ℤ, ¬ (C x y = true ∧ |z| ≤ L) → e s x y z = false := by
    intro s hs x y z hn
    simp [e, (h s hs).1 x y z hn]
  have wl : ∀ x y, LineRule fun t z => w t x y z := fun x y => line_rule _ _
  have zero : ∀ t, ∀ a b : ℤ → Bool, (∀ z, a z = false) → (∀ z, b z = false) →
      ∀ z, line a b t z = false ∧ line a b (t+1) z = false := by
    intro t a b ha hb
    induction t with
    | zero => intro z; exact ⟨ha z, hb z⟩
    | succ n ih =>
      intro z
      refine ⟨(ih z).2, ?_⟩
      have r := line_rule a b n z
      rw [r, (ih z).1, (ih (z-1)).2, (ih (z+1)).2]; rfl
  have off : ∀ (t : ℕ) (x y z : ℤ), C x y = false → w t x y z = false := by
    intro t x y z hc
    exact (zero t _ _ (fun z => out 0 (by norm_num) x y z (by simp [hc]))
      (fun z => out 1 (by norm_num) x y z (by simp [hc])) z).1
  have start : ∀ s < 2, ∀ x y z : ℤ, X s x y z = fl (e s x y z) (bg s x y) := by
    intro s hs x y z
    have a := (h s hs).2 x y z
    have b := bg01 s x y
    by_cases q : X s x y z = bg s x y
    · simp [e, fl, q]
    · simp only [e, fl, q, ne_eq, not_false_eq_true, decide_true, ite_true]; omega
  have eq : ∀ t, X t = field w t := unique hX (many_lines hC w off wl)
    (by funext x y z; exact start 0 (by norm_num) x y z)
    (by funext x y z; exact start 1 (by norm_num) x y z)
  refine ⟨fun t x y z hc => by rw [eq t]; simp [field, fl, off t x y z hc], fun N t ht x y z hz => ?_⟩
  have c : w t x y z = false := clears_explicit (wl x y) L N
    (fun z hz => out 0 (by norm_num) x y z (by rintro ⟨-, q⟩; omega))
    (fun z hz => out 1 (by norm_num) x y z (by rintro ⟨-, q⟩; omega)) t ht z hz
  rw [eq t]; simp [field, fl, c]

/-- The columns with x and y even are separated: a quarter of all columns can carry signals and be cleared at once. -/
theorem quarter : Separated fun x y => decide (x % 2 = 0 ∧ y % 2 = 0) := by
  intro x y
  have hx : x % 2 = 0 ∨ x % 2 = 1 := by omega
  have hy : y % 2 = 0 ∨ y % 2 = 1 := by omega
  have a1 : (x-1) % 2 = 1 - x % 2 := by omega
  have a2 : (x+1) % 2 = 1 - x % 2 := by omega
  have a3 : (y-1) % 2 = 1 - y % 2 := by omega
  have a4 : (y+1) % 2 = 1 - y % 2 := by omega
  unfold sides
  rcases hx with hx | hx <;> rcases hy with hy | hy <;> simp [a1, a2, a3, a4, hx, hy]

/-- Every single error is a special case, and the background itself solves the rule. -/
theorem bg_rule : Rule fun t x y _ => bg t x y := by
  have h := many_lines (C := fun _ _ => false) (by intro x y; simp [sides]) (fun _ _ _ _ => false)
    (by simp) (by intro x y t z; rfl)
  have e : field (fun _ _ _ _ => false) = fun t x y _ => bg t x y := by
    funext t x y z; simp [field, fl]
  exact e ▸ h

end Stripes
#print axioms Stripes.many_lines
#print axioms Stripes.many_errors_leave
#print axioms Stripes.quarter
#print axioms Stripes.bg_rule
