/-- A box of two-valued digits `x : I → Bool` in surroundings `e : E`.
`f` is the next box, `g o` the next digit of outside place `o`; per tick it reads at most one box digit, `p o`. -/
structure Sys (I O : Type) where
  f : (I → Bool) → (O → Bool) → (I → Bool)
  g : O → Bool → (O → Bool) → Bool
  p : O → I

def Sys.step {I O} (s : Sys I O) (z : (I → Bool) × (O → Bool)) : (I → Bool) × (O → Bool) :=
  (s.f z.1 z.2, fun o => s.g o (z.1 (s.p o)) z.2)

def Sys.run {I O} (s : Sys I O) (z : (I → Bool) × (O → Bool)) : Nat → (I → Bool) × (O → Bool)
  | 0 => z
  | t + 1 => s.step (s.run z t)

/-- If the surroundings never differ between the two stored values, and the two values differ in every box
digit at every tick, then the surroundings never react to any box content at all. -/
theorem unseen {I O} (s : Sys I O) (a b x : I → Bool) (e : O → Bool)
    (same : ∀ t, (s.run (a, e) t).2 = (s.run (b, e) t).2)
    (diff : ∀ t i, (s.run (a, e) t).1 i ≠ (s.run (b, e) t).1 i) :
    ∀ t, (s.run (x, e) t).2 = (s.run (a, e) t).2 := by
  intro t
  induction t with
  | zero => rfl
  | succ t ih =>
    funext o
    have hs := congrFun (same (t + 1)) o
    simp only [Sys.run, Sys.step] at hs ⊢
    rw [ih]
    rw [← same t] at hs
    have hd := diff t (s.p o)
    revert hs hd
    cases (s.run (x, e) t).1 (s.p o) <;> cases (s.run (a, e) t).1 (s.p o) <;>
      cases (s.run (b, e) t).1 (s.p o) <;> simp_all

/-- Under a reversible law no wrong content is then ever repaired. -/
theorem never_repaired {I O} (s : Sys I O) (inj : ∀ y z, s.step y = s.step z → y = z)
    (a b x : I → Bool) (e : O → Bool)
    (same : ∀ t, (s.run (a, e) t).2 = (s.run (b, e) t).2)
    (diff : ∀ t i, (s.run (a, e) t).1 i ≠ (s.run (b, e) t).1 i) (hx : x ≠ a) :
    ∀ t, (s.run (x, e) t).1 ≠ (s.run (a, e) t).1 := by
  intro t h
  have key : ∀ t, s.run (x, e) t = s.run (a, e) t → x = a := by
    intro t
    induction t with
    | zero => intro h; exact congrArg Prod.fst h
    | succ t ih => intro h; exact ih (inj _ _ h)
  exact hx (key t (Prod.ext h (unseen s a b x e same diff t)))

#print axioms unseen
#print axioms never_repaired
