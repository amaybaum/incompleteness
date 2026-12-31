/-! Rounded rule on Z^3 with two values per cell, quiet (all-zero) surroundings:
`new = floor((sum of six neighbours + 1)/3) - old  mod 2`.
Two groups of marks with two empty layers between them never influence each other. Core Lean only. -/
namespace Apart
abbrev Slice := Int → Int → Int → Nat

def nb (v : Slice) (x y z : Int) : Nat :=
  v (x-1) y z + v (x+1) y z + v x (y-1) z + v x (y+1) z + v x y (z-1) + v x y (z+1)

/-- on values 0,1: minus the old value is plus the old value modulo 2 -/
def next (u v : Slice) : Slice := fun x y z => ((nb v x y z + 1) / 3 + u x y z) % 2

def L (v : Slice) : Prop := (∀ x y z, v x y z ≤ 1) ∧ ∀ x y z, 0 < x → v x y z = 0
def R (v : Slice) : Prop := (∀ x y z, v x y z ≤ 1) ∧ ∀ x y z, x < 3 → v x y z = 0
def add (v w : Slice) : Slice := fun x y z => v x y z + w x y z

theorem left_stays {u v : Slice} (hu : L u) (hv : L v) : L (next u v) := by
  refine ⟨fun x y z => by unfold next; omega, fun x y z hx => ?_⟩
  have a := hv.1 (x-1) y z
  have b := hv.2 (x+1) y z (by omega)
  have c := hv.2 x (y-1) z hx; have d := hv.2 x (y+1) z hx
  have e := hv.2 x y (z-1) hx; have f := hv.2 x y (z+1) hx
  have g := hu.2 x y z hx
  unfold next nb; omega

theorem right_stays {u v : Slice} (hu : R u) (hv : R v) : R (next u v) := by
  refine ⟨fun x y z => by unfold next; omega, fun x y z hx => ?_⟩
  have a := hv.1 (x+1) y z
  have b := hv.2 (x-1) y z (by omega)
  have c := hv.2 x (y-1) z hx; have d := hv.2 x (y+1) z hx
  have e := hv.2 x y (z-1) hx; have f := hv.2 x y (z+1) hx
  have g := hu.2 x y z hx
  unfold next nb; omega

theorem next_add {u1 v1 u2 v2 : Slice} (h1 : L u1) (k1 : L v1) (h2 : R u2) (k2 : R v2) :
    next (add u1 u2) (add v1 v2) = add (next u1 v1) (next u2 v2) := by
  funext x y z
  by_cases hx : 0 < x
  · have l0 := (left_stays h1 k1).2 x y z hx
    have c := k1.2 x (y-1) z hx; have d := k1.2 x (y+1) z hx
    have e := k1.2 x y (z-1) hx; have f := k1.2 x y (z+1) hx
    have b := k1.2 (x+1) y z (by omega); have g := h1.2 x y z hx
    by_cases h3 : 3 ≤ x
    · have a := k1.2 (x-1) y z (by omega)
      simp only [add, l0]; simp only [next, nb, add]; simp only [a, b, c, d, e, f, g]; simp
    · have r0 := (right_stays h2 k2).2 x y z (by omega)
      have c' := k2.2 x (y-1) z (by omega); have d' := k2.2 x (y+1) z (by omega)
      have e' := k2.2 x y (z-1) (by omega); have f' := k2.2 x y (z+1) (by omega)
      have b' := k2.2 (x-1) y z (by omega); have g' := h2.2 x y z (by omega)
      have m1 := k1.1 (x-1) y z; have m2 := k2.1 (x+1) y z
      have one : v1 (x-1) y z = 0 ∨ v2 (x+1) y z = 0 := by
        by_cases h1' : x = 1
        · right; exact k2.2 _ _ _ (by omega)
        · left; exact k1.2 _ _ _ (by omega)
      simp only [add, l0, r0]; simp only [next, nb, add]; simp only [b, c, d, e, f, g, b', c', d', e', f', g']
      omega
  · have r0 := (right_stays h2 k2).2 x y z (by omega)
    have a' := k2.2 (x-1) y z (by omega); have b' := k2.2 (x+1) y z (by omega)
    have c' := k2.2 x (y-1) z (by omega); have d' := k2.2 x (y+1) z (by omega)
    have e' := k2.2 x y (z-1) (by omega); have f' := k2.2 x y (z+1) (by omega)
    have g' := h2.2 x y z (by omega)
    simp only [add, r0]; simp only [next, nb, add]; simp only [a', b', c', d', e', f', g']; simp

def run : Nat → Slice × Slice → Slice × Slice
  | 0, s => s
  | n+1, s => ((run n s).2, next (run n s).1 (run n s).2)

/-- For all time the joint history is the sum of the two separate histories. -/
theorem no_force {u1 v1 u2 v2 : Slice} (h1 : L u1) (k1 : L v1) (h2 : R u2) (k2 : R v2) (n : Nat) :
    (run n (add u1 u2, add v1 v2)).1 = add (run n (u1, v1)).1 (run n (u2, v2)).1 ∧
    (run n (add u1 u2, add v1 v2)).2 = add (run n (u1, v1)).2 (run n (u2, v2)).2 := by
  have inv : ∀ n, L (run n (u1, v1)).1 ∧ L (run n (u1, v1)).2 ∧ R (run n (u2, v2)).1 ∧ R (run n (u2, v2)).2 := by
    intro n; induction n with
    | zero => exact ⟨h1, k1, h2, k2⟩
    | succ n ih => exact ⟨ih.2.1, left_stays ih.1 ih.2.1, ih.2.2.2, right_stays ih.2.2.1 ih.2.2.2⟩
  induction n with
  | zero => exact ⟨rfl, rfl⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    simp only [run]; rw [ih.1, ih.2]
    exact next_add (inv n).1 (inv n).2.1 (inv n).2.2.1 (inv n).2.2.2
end Apart
#print axioms Apart.no_force
