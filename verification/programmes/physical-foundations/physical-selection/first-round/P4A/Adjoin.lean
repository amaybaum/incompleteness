/-! Adding a sector: a law L (reversible) is kept unchanged when any sector M that L drives is adjoined.
So every condition of the form "some start of the world contains such observers" survives,
while "all kinds share one speed" can fail. Core Lean only. -/
namespace Adjoin

def iter {X : Type _} (f : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => f (iter f n x)

/-- The joint law: the first sector runs alone, the second may read the first. -/
def joint {A B : Type _} (f : A → A) (g : A → B → B) : A × B → A × B :=
  fun s => (f s.1, g s.1 s.2)

theorem joint_fst {A B : Type _} (f : A → A) (g : A → B → B) (n : Nat) (s : A × B) :
    (iter (joint f g) n s).1 = iter f n s.1 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [iter, joint] at *; rw [ih]

/-- The joint law is reversible when both parts are. -/
theorem joint_reversible {A B : Type _} (f f' : A → A) (g g' : A → B → B)
    (h1 : ∀ a, f' (f a) = a) (h2 : ∀ a, f (f' a) = a)
    (k1 : ∀ a b, g' a (g a b) = b) (k2 : ∀ a b, g a (g' a b) = b) :
    ∃ inv : A × B → A × B, (∀ s, inv (joint f g s) = s) ∧ (∀ s, joint f g (inv s) = s) := by
  refine ⟨fun s => (f' s.1, g' (f' s.1) s.2), ?_, ?_⟩
  · intro s; simp [joint, h1, k1]
  · intro s; simp [joint, h2, k2]

/-- Any condition on the history of some start survives the added sector. -/
theorem observers_survive {A B : Type _} (f : A → A) (g : A → B → B) (b0 : B)
    (O : (Nat → A) → Prop) (h : ∃ a, O (fun n => iter f n a)) :
    ∃ s : A × B, O (fun n => (iter (joint f g) n s).1) := by
  obtain ⟨a, ha⟩ := h
  refine ⟨(a, b0), ?_⟩
  have : (fun n => (iter (joint f g) n (a, b0)).1) = fun n => iter f n a := by
    funext n; exact joint_fst f g n (a, b0)
  rw [this]; exact ha

/-- A signal field that moves c cells per tick. -/
def mv (c : Int) (u : Int → Bool) : Int → Bool := fun x => u (x - c)

theorem mv_iter (c : Int) (n : Nat) (u : Int → Bool) (x : Int) :
    iter (mv c) n u x = u (x - n * c) := by
  induction n generalizing x with
  | zero => simp [iter]
  | succ n ih =>
    simp only [iter, mv]; rw [ih]; congr 1
    have : ((n + 1 : Nat) : Int) * c = n * c + c := by
      rw [Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

/-- Two sectors, one with speed 1 and one with speed 2, under one reversible law. -/
theorem two_speeds (u w : Int → Bool) (n : Nat) (x : Int) :
    (iter (joint (mv 1) (fun _ => mv 2)) n (u, w)).1 x = u (x - n) ∧
    (iter (joint (mv 1) (fun _ => mv 2)) n (u, w)).2 x = w (x - n * 2) := by
  constructor
  · rw [joint_fst, mv_iter]; simp
  · have h : ∀ n, (iter (joint (mv 1) (fun _ => mv 2)) n (u, w)).2 = iter (mv 2) n w := by
      intro n; induction n with
      | zero => rfl
      | succ n ih => simp [iter, joint] at *; rw [ih]
    rw [h, mv_iter]
/-- Two-way contact: `G` may exchange anything between the sectors, but leaves the second alone at `b0`.
Every history of the first sector still occurs. -/
theorem two_way {A B : Type _} (f : A → A) (g : A → B → B) (G : A × B → A × B) (b0 : B)
    (hg : ∀ a, g a b0 = b0) (hG : ∀ a, G (a, b0) = (a, b0)) (n : Nat) (a : A) :
    iter (fun s => G (joint f g s)) n (a, b0) = (iter f n a, b0) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter]; rw [ih]; simp [joint, hg, hG]
end Adjoin
#print axioms Adjoin.joint_reversible
#print axioms Adjoin.observers_survive
#print axioms Adjoin.two_speeds
#print axioms Adjoin.two_way
