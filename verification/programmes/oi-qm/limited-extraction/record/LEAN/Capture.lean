import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Order.OrderIsoNat
import Mathlib.Algebra.Order.Group.Unbundled.Int

/-! `X`: states of the WHOLE world (waste that flew off is part of the state).
`G`: the group of shifts.  `f`: one step of the law, one-to-one, the same everywhere
(it commutes with shifts).  No finiteness of `X`, no topology, no locality is used. -/
namespace Capture
variable {G X : Type*} [Group G] [MulAction G X]

/-- `C` is finite up to shifts: finitely many patterns `D` such that each member of `C`
is a shifted copy of one of them. -/
def FiniteUpToShifts (G : Type*) {X : Type*} [Group G] [MulAction G X] (C : Set X) : Prop :=
  ∃ D : Finset X, ∀ c ∈ C, ∃ d ∈ D, ∃ g : G, c = g • d

theorem iterate_smul {f : X → X} (hf : ∀ (g : G) x, f (g • x) = g • f x) (n : ℕ) (g : G) (x : X) :
    f^[n] (g • x) = g • f^[n] x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, hf, ih, ← Function.iterate_succ_apply]

/-- If from time `T` on the state stays in a set that is finite up to shifts, the state is a
travelling (or resting) pattern: after some `n > 0` steps it is a shifted copy of itself. -/
theorem travelling {f : X → X} (hinj : Function.Injective f)
    (hf : ∀ (g : G) x, f (g • x) = g • f x) {C : Set X} (hC : FiniteUpToShifts G C)
    {x : X} {T : ℕ} (hx : ∀ t, T ≤ t → f^[t] x ∈ C) :
    ∃ n, 0 < n ∧ ∃ g : G, f^[n] x = g • x := by
  classical
  obtain ⟨D, hD⟩ := hC
  choose! pat hpat sh hsh using hD
  obtain ⟨a, b, hab, he⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem
    (f := fun t => pat (f^[T + t] x)) (t := (D : Set X))
    (fun t => hpat _ (hx _ (Nat.le_add_right _ _))) D.finite_toSet
  refine ⟨b - a, by omega, ?_⟩
  have ha := hsh _ (hx (T + a) (Nat.le_add_right _ _))
  have hb := hsh _ (hx (T + b) (Nat.le_add_right _ _))
  set g := sh (f^[T + b] x) * (sh (f^[T + a] x))⁻¹ with hg
  refine ⟨g, hinj.iterate (T + a) ?_⟩
  rw [iterate_smul hf, ← Function.iterate_add_apply, show T + a + (b - a) = T + b by omega, hb, ← he,
    hg, mul_smul]
  congr 1
  exact (inv_smul_eq_iff.2 ha).symm

/-- **No capture.** If from some time on the state stays in `C` (finite up to shifts), then the
start itself already was a shifted copy of a member of `C`. -/
theorem captured_from_start {f : X → X} (hinj : Function.Injective f)
    (hf : ∀ (g : G) x, f (g • x) = g • f x) {C : Set X} (hC : FiniteUpToShifts G C)
    {x : X} {T : ℕ} (hx : ∀ t, T ≤ t → f^[t] x ∈ C) :
    ∃ g : G, g • x ∈ C := by
  obtain ⟨n, hn, g, hg⟩ := travelling hinj hf hC hx
  have key : ∀ k : ℕ, ∃ h : G, f^[n * k] x = h • x := by
    intro k
    induction k with
    | zero => exact ⟨1, by simp⟩
    | succ k ih =>
      obtain ⟨h, hh⟩ := ih
      exact ⟨g * h, by rw [Nat.mul_succ, Function.iterate_add_apply, hg, iterate_smul hf, hh,
        mul_smul]⟩
  obtain ⟨h, hh⟩ := key T
  exact ⟨h, hh ▸ hx (n * T) (Nat.le_mul_of_pos_left T hn)⟩

/-- The same at every time: every past state (`f^[s] x' = x`) and every later state was, up to a
shift, in `C`. -/
theorem captured_always {f : X → X} (hinj : Function.Injective f)
    (hf : ∀ (g : G) x, f (g • x) = g • f x) {C : Set X} (hC : FiniteUpToShifts G C)
    {x : X} {T : ℕ} (hx : ∀ t, T ≤ t → f^[t] x ∈ C) :
    (∀ s x', f^[s] x' = x → ∃ g : G, g • x' ∈ C) ∧ (∀ s, ∃ g : G, g • f^[s] x ∈ C) := by
  constructor
  · rintro s x' rfl
    refine captured_from_start hinj hf hC (T := T + s) fun t ht => ?_
    have := hx (t - s) (by omega)
    rwa [← Function.iterate_add_apply, show t - s + s = t by omega] at this
  · intro s
    refine captured_from_start hinj hf hC (T := T) fun t ht => ?_
    rw [← Function.iterate_add_apply]; exact hx _ (by omega)

/-- Other reading: if `C` is closed under shifts and the state is outside `C` at the start, it is
outside `C` again and again, for ever. -/
theorem leaves_again {f : X → X} (hinj : Function.Injective f)
    (hf : ∀ (g : G) x, f (g • x) = g • f x) {C : Set X} (hC : FiniteUpToShifts G C)
    (hCs : ∀ (g : G), ∀ c ∈ C, g • c ∈ C) {x : X} (hx : x ∉ C) (T : ℕ) :
    ∃ t, T ≤ t ∧ f^[t] x ∉ C := by
  by_contra h
  push Not at h
  obtain ⟨g, hg⟩ := captured_from_start hinj hf hC h
  exact hx (by simpa using hCs g⁻¹ _ hg)

/-! ### Examples and controls -/

/-- Shifts of the integer line acting on patterns `ℤ → Bool`. -/
instance lineShift : MulAction (Multiplicative ℤ) (ℤ → Bool) where
  smul g c := fun i => c (i - g.toAdd)
  one_smul c := by funext i; change c (i - 0) = c i; rw [sub_zero]
  mul_smul g h c := by
    funext i; change c (i - (g.toAdd + h.toAdd)) = c (i - g.toAdd - h.toAdd); rw [sub_sub]

/-- Hypotheses can be met: law "everything moves one place to the right", `C` = the patterns with
exactly one occupied place (infinitely many, finite up to shifts), start = the place `0` occupied. -/
example : ∃ (f : (ℤ → Bool) → (ℤ → Bool)) (C : Set (ℤ → Bool)) (x : ℤ → Bool),
    Function.Injective f ∧ (∀ (g : Multiplicative ℤ) y, f (g • y) = g • f y) ∧
    FiniteUpToShifts (Multiplicative ℤ) C ∧ ∀ t, 0 ≤ t → f^[t] x ∈ C := by
  refine ⟨fun c i => c (i - 1), {c | ∃ n : ℤ, c = fun i => decide (i = n)},
    fun i => decide (i = 0), ?_, ?_, ⟨{fun i => decide (i = 0)}, ?_⟩, ?_⟩
  · intro c c' h; funext i; have := congrFun h (i + 1); simpa using this
  · intro g y; funext i; change y (i - 1 - g.toAdd) = y (i - g.toAdd - 1); congr 1; omega
  · rintro _ ⟨n, rfl⟩
    refine ⟨_, Finset.mem_singleton_self _, Multiplicative.ofAdd n, ?_⟩
    funext i; change decide (i = n) = decide (i - n = 0); congr 1; simp [sub_eq_zero]
  · rintro t -
    refine ⟨t, ?_⟩
    induction t with
    | zero => rfl
    | succ t ih =>
      rw [Function.iterate_succ_apply', ih]; funext i; simp [sub_eq_iff_eq_add]

/-- Control 1: a law that is not one-to-one can capture (here: everything falls to `0`). -/
example : ∃ (f : ℕ → ℕ) (C : Set ℕ) (x : ℕ), C.Finite ∧ (∀ t, 1 ≤ t → f^[t] x ∈ C) ∧ x ∉ C :=
  ⟨fun _ => 0, {0}, 1, Set.finite_singleton 0, fun t ht => by
    obtain ⟨s, rfl⟩ : ∃ s, t = s + 1 := ⟨t - 1, by omega⟩
    rw [Function.iterate_succ_apply']; rfl, by simp⟩

/-- A resting marker and a mover on the line: positions `(a, b)`; shifts move both. -/
structure Pair where
  (a b : ℤ)

instance pairShift : MulAction (Multiplicative ℤ) Pair where
  smul g s := ⟨s.a + g.toAdd, s.b + g.toAdd⟩
  one_smul s := by change Pair.mk (s.a + 0) (s.b + 0) = s; simp
  mul_smul g h s := by
    change Pair.mk (s.a + (g.toAdd + h.toAdd)) (s.b + (g.toAdd + h.toAdd))
      = Pair.mk (s.a + h.toAdd + g.toAdd) (s.b + h.toAdd + g.toAdd)
    congr 1 <;> omega

/-- Control 2: "finite up to shifts" is needed. The law `(a,b) ↦ (a,b+1)` is one-to-one and
commutes with shifts. From time 1 on the state is for ever in `C = {mover to the right of the
marker}`, but no shifted copy of the start `(0,0)` is in `C`. So something that flies away without
limit does allow a lasting change; `C` has infinitely many patterns (all distances). -/
theorem control_waste : ∃ (f : Pair → Pair) (C : Set Pair) (x : Pair), Function.Injective f ∧
    (∀ (g : Multiplicative ℤ) y, f (g • y) = g • f y) ∧ (∀ t, 1 ≤ t → f^[t] x ∈ C) ∧
    ∀ g : Multiplicative ℤ, g • x ∉ C := by
  refine ⟨fun s => ⟨s.a, s.b + 1⟩, {s | s.a < s.b}, ⟨0, 0⟩, ?_, ?_, ?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨a', b'⟩ h; simpa using h
  · intro g y
    change Pair.mk (y.a + g.toAdd) (y.b + g.toAdd + 1) = Pair.mk (y.a + g.toAdd) (y.b + 1 + g.toAdd)
    congr 1; omega
  · have : ∀ t : ℕ, (fun s : Pair => Pair.mk s.a (s.b + 1))^[t] ⟨0, 0⟩ = ⟨0, t⟩ := by
      intro t
      induction t with
      | zero => rfl
      | succ t ih => rw [Function.iterate_succ_apply', ih]; simp
    intro t ht
    rw [this]; exact Int.natCast_pos.2 ht
  · intro g h
    change (0 : ℤ) + g.toAdd < 0 + g.toAdd at h
    omega

end Capture
#print axioms Capture.travelling
#print axioms Capture.captured_from_start
#print axioms Capture.captured_always
#print axioms Capture.leaves_again

#print axioms Capture.control_waste
