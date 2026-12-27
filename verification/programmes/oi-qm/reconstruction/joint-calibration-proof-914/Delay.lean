import Exchange

/-!
# The regular returns determine the delay

This module uses only the return at x ≠ t. It requires no archive decoder
and does not substitute a completed permutation for the physical return.
-/

namespace A3.Nine

/-- The non-opposite pair determines g(y), including cases where a drive
    input is zero. For an opposite pair at nonzero y the two offsets
    must be 2y and -2y in some order. -/
theorem return_scalar : ∀ a b y : K, g (a + y) + g (b + y) = g y →
    (a + b ≠ 0 → g y = -(a + b) * (a * a + b * b)) ∧
    (a + b = 0 → y ≠ 0 → a ≠ y ∧ (a = 2*y ∨ b = 2*y) ∧
      (a = -(2*y) ∨ b = -(2*y))) := by decide

def leftOffset (n : Nine) (t x : K) : K := n.δ x - n.f t
def rightOffset (n : Nine) (t x : K) : K := n.j x - n.f t

/-- Read the first non-opposite regular pair. If every regular pair
    is opposite, use zero. -/
def inferDrive (n : Nine) (t : K) : List K → K
  | [] => 0
  | x :: xs =>
    let a := n.leftOffset t x
    let b := n.rightOffset t x
    if x ≠ t ∧ a + b ≠ 0 then -(a + b) * (a * a + b * b)
    else n.inferDrive t xs

def delay (n : Nine) (t : K) : K := g (n.inferDrive t symbols) - n.f t

variable (n : Nine) (t : K)
  (R : ∀ x, x ≠ t → g (n.δ x + n.D) + g (n.j x + n.D) = g (n.f t + n.D))

include R in
private theorem centered (x : K) (hx : x ≠ t) :
    g (n.leftOffset t x + (n.f t + n.D)) + g (n.rightOffset t x + (n.f t + n.D)) =
      g (n.f t + n.D) := by
  rw [leftOffset, rightOffset, ← add_assoc, ← add_assoc (n.j x - n.f t),
      sub_add, sub_add]
  exact R x hx

include R in
private theorem drive_cases (xs : List K) :
    n.inferDrive t xs = g (n.f t + n.D) ∨
      (n.inferDrive t xs = 0 ∧
       ∀ x ∈ xs, x ≠ t → n.leftOffset t x + n.rightOffset t x = 0) := by
  induction xs with
  | nil => exact Or.inr ⟨rfl, fun _ h => nomatch h⟩
  | cons x xs ih =>
    simp only [inferDrive]
    split
    · rename_i h
      exact Or.inl (((return_scalar _ _ _ (centered n t R x h.1)).1 h.2).symm)
    · rename_i h
      rcases ih with done | ⟨zero, rest⟩
      · exact Or.inl done
      · refine Or.inr ⟨zero, ?_⟩
        intro z hz hzt
        rcases List.mem_cons.mp hz with rfl | mem
        · exact Classical.byContradiction fun ne => h ⟨hzt, ne⟩
        · exact rest _ mem hzt

private theorem add_offset : ∀ a b : K, a + b - a = b := by decide

/-- A nonzero offset in the first actuator code is realized at a regular input. -/
theorem regular_offset (b : K) (hb : b ≠ 0) :
    ∃ x, x ≠ t ∧ n.f x - n.f t = b := by
  obtain ⟨x, hx⟩ := n.f_bij.2 (n.f t + b)
  have e : n.f x - n.f t = b := by rw [hx, add_offset]
  refine ⟨x, ?_, e⟩
  intro eq
  rw [eq, sub_self] at e
  exact hb e.symm

/- If every regular pair is opposite, a nonzero y would require two
    different inputs with j=f. The first arm admits just one. -/
include R in
theorem opposite_forces_zero
    (all : ∀ x, x ≠ t → n.leftOffset t x + n.rightOffset t x = 0) :
    n.f t + n.D = 0 := by
  apply Classical.byContradiction
  intro hy
  let y := n.f t + n.D
  have pair (x) (hx : x ≠ t) :=
    (return_scalar _ _ _ (centered n t R x hx)).2 (all x hx) hy
  have misaligned : n.w ≠ n.u := by
    intro eq
    obtain ⟨x, hx, ex⟩ := n.regular_offset t y hy
    apply (pair x hx).1
    rw [leftOffset, (n.delta_iff x).mpr eq]
    exact ex
  have realize (b : K) (hb : b ≠ 0)
      (either : ∀ x, x ≠ t → n.leftOffset t x = b ∨ n.rightOffset t x = b) :
      ∃ x, n.s x = n.u ∧ n.f x - n.f t = b := by
    obtain ⟨x, hx, ex⟩ := n.regular_offset t b hb
    refine ⟨x, (n.j_iff x).mp ?_, ex⟩
    rcases either x hx with left | right
    · exact False.elim (misaligned ((n.delta_iff x).mp
        ((sub_right _ _ _).mp (left.trans ex.symm))))
    · exact (sub_right _ _ _).mp (right.trans ex.symm)
  have separation : ∀ a : K, a ≠ 0 → 2*a ≠ 0 ∧ -(2*a) ≠ 0 ∧ 2*a ≠ -(2*a) := by decide
  obtain ⟨hp, hm, ne⟩ := separation y hy
  obtain ⟨p, ep, fp⟩ := realize (2*y) hp (fun x hx => (pair x hx).2.1)
  obtain ⟨m, em, fm⟩ := realize (-(2*y)) hm (fun x hx => (pair x hx).2.2)
  have same := ep.trans em.symm
  rw [s, s, sub_right, g_eq_iff, add_right] at same
  rw [same] at fp
  exact ne (fp.symm.trans fm)

include R in
theorem drive_forced : n.inferDrive t symbols = g (n.f t + n.D) := by
  rcases drive_cases n t R symbols with done | ⟨zero, all⟩
  · exact done
  · rw [zero, opposite_forces_zero n t R (fun x => all x (mem_symbols x)), g_zero]

/- The right-hand side reads no unknown delay coordinate. -/
include R in
theorem forced : n.D = ({ n with D := 0 } : Nine).delay t := by
  change n.D = n.delay t
  rw [delay, drive_forced n t R, g_g, add_offset]

#print axioms return_scalar
#print axioms centered
#print axioms drive_cases
#print axioms add_offset
#print axioms regular_offset
#print axioms opposite_forces_zero
#print axioms drive_forced
#check forced
#print axioms forced

end A3.Nine
