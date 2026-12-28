/- toy cell = (x,z); half turn about x: z -> not z. It has a one-to-one square root, but none that keeps x. -/
def half (s : Bool × Bool) : Bool × Bool := (s.1, !s.2)
def root (s : Bool × Bool) : Bool × Bool := (!s.1, xor s.2 s.1)
theorem root_sq : ∀ s, root (root s) = half s := by
  rintro ⟨x, z⟩; cases x <;> cases z <;> rfl
theorem no_keeping_root (g : Bool → Bool → Bool) : ¬ ∀ x z, g x (g x z) = !z := by
  intro h; have a := h true true; have b := h true false; clear h
  cases e : g true true <;> cases f : g true false <;> simp_all
#print axioms root_sq
#print axioms no_keeping_root
