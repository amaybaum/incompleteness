/-! F: critic's Lean checks for investigation 2a (core Lean, no Mathlib). -/

/- 1. Links in the two exchanged directions 0 = x, 1 = w, values in any non-commuting group-like R.
   The coupling multiplies the squares and doesn't enter: the statement serves every coupling. -/
abbrev Net := Int × Int
abbrev Link (R : Type) := Fin 2 → Net → R   -- the two exchanged directions 0 = x, 1 = w

/-- plaquette in the (x,w) plane -/
def plaq {R : Type} [Mul R] (inv : R → R) (U : Link R) (n : Net) : R :=
  U 0 n * U 1 (n.1+1, n.2) * inv (U 0 (n.1, n.2+1)) * inv (U 1 n)
/-- exchange: axes and link directions together -/
def swp {R : Type} (U : Link R) : Link R := fun μ n => U (1-μ) (n.2, n.1)

/-- the exchange sends a square to the reversed square, for non-commuting link values -/
theorem plaq_swap {R : Type} [Mul R] (inv : R → R)
    (assoc : ∀ a b c : R, a*b*c = a*(b*c)) (invinv : ∀ a, inv (inv a) = a)
    (invmul : ∀ a b, inv (a*b) = inv b * inv a) (U : Link R) (n : Net) :
    plaq inv (swp U) n = inv (plaq inv U (n.2, n.1)) := by
  simp [plaq, swp, invmul, invinv, assoc]

/-- 2. Free step: matter m (link in the short direction, k along x) and light a: one second-order step each.
   `swapS` exchanges them; it commutes with the step for every κ. -/
structure St where (a a' m m' : Int → Int)
def step (κ κ' : Int) (s : St) : St :=
  ⟨fun x => 2*s.a x - s.a' x + κ*(s.a (x+1) - 2*s.a x + s.a (x-1)), s.a,
   fun x => 2*s.m x - s.m' x + κ'*(s.m (x+1) - 2*s.m x + s.m (x-1)), s.m⟩
def swapS (s : St) : St := ⟨s.m, s.m', s.a, s.a'⟩

/-- exchange is a symmetry of the free pair exactly when the two strengths agree -/
theorem swap_step_iff (κ κ' : Int) :
    (∀ s, swapS (step κ κ' s) = step κ κ' (swapS s)) ↔ κ = κ' := by
  constructor
  · intro h
    have h1 := congrArg (fun t => t.a 1) (h ⟨fun x => if x = 0 then 1 else 0, fun _ => 0,
      fun x => if x = 0 then 1 else 0, fun _ => 0⟩)
    simp [swapS, step] at h1
    omega
  · intro h; subst h; intro s; rfl

/-- 3. A cone in 2+1 that IS kept by t ↔ x, with timelike normals of both slices (cross term allowed).
   Inverse form 8(w+k)^2 - (w-k)^2 - q^2: value at (1,0,0) and (0,1,0) is positive, at (0,0,1) and (1,-1,0) negative. -/
def Qd (w k q : Int) : Int := 8*((w+k)*(w+k)) - (w-k)*(w-k) - q*q
theorem tilted_cone_swap : (∀ w k q, Qd k w q = Qd w k q) ∧ 0 < Qd 1 0 0 ∧ 0 < Qd 0 1 0
    ∧ Qd 0 0 1 < 0 ∧ Qd 1 (-1) 0 < 0 := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro w k q
  have e : (k-w)*(k-w) = (w-k)*(w-k) := by
    rw [show k - w = -(w-k) by omega, Int.neg_mul_neg]
  simp only [Qd, e, Int.add_comm k w]

#print axioms plaq_swap
#print axioms swap_step_iff
#print axioms tilted_cone_swap
