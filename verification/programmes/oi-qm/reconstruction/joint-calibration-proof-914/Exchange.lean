import Ports

/-!
# Reciprocal turns

The local swap of the two operand sums requires only an involutive drive,
symmetric addition and lag subtraction. Both alignment tests are pointwise.
-/

namespace A3

/-- One turn, with the common operand on the right of the outer sum. -/
theorem exchange (G : K → K) (inv : ∀ u, G (G u) = u) (a b t d : K) :
    G (a + (G (b + t) - d)) - b = t ↔ a = d := by
  rw [sub_eq_iff, add_comm t b]
  calc
    _ ↔ a + (G (b + t) - d) = G (b + t) :=
      ⟨fun h => (inv _).symm.trans (congrArg G h),
        fun h => (congrArg G h).trans (inv _)⟩
    _ ↔ a = d := by
      have cancel : ∀ u v w : K, u + (v - w) = v ↔ u = w := by decide
      exact cancel _ _ _

/-- The same turn with the reciprocal ordering of the two outer ports. -/
theorem exchange' (a b t d : K) : g (g (b + t) - d + a) - b = t ↔ a = d := by
  rw [add_comm (g (b + t) - d) a, exchange g g_g]

theorem exchange'' (a b t d : K) : g (g (t + b) - d + a) - b = t ↔ a = d := by
  rw [add_comm t b, exchange']

theorem Nine.delta_iff (n : Nine) (x : K) : n.δ x = n.f x ↔ n.w = n.u := by
  calc
    n.δ x = n.f x ↔ n.Z x = n.Q₂ x := exchange g g_g _ (n.β x) (n.f x) (n.Q₂ x)
    _ ↔ n.α x = n.s x := exchange g g_g _ (n.V₂ x) (n.Q₂ x) (n.s x)
    _ ↔ n.P₂ x = x := exchange' _ (n.r x) (n.s x) x
    _ ↔ n.w = n.u := exchange'' _ n.p x n.u

theorem Nine.j_iff (n : Nine) (x : K) : n.j x = n.f x ↔ n.s x = n.u := by
  calc
    n.j x = n.f x ↔ n.L x = n.C := exchange g g_g _ (n.h x) (n.f x) n.C
    _ ↔ n.α x = n.w := exchange g g_g _ (n.P₂ x) n.C n.w
    _ ↔ n.V₂ x = n.p := exchange g g_g _ (n.r x) n.w n.p
    _ ↔ n.s x = n.u := exchange' _ x n.p n.u

#print axioms exchange
#print axioms exchange'
#print axioms exchange''
#print axioms Nine.delta_iff
#print axioms Nine.j_iff

end A3
