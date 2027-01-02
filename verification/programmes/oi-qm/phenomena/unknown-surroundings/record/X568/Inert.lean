import Return
/-! X568 on W6: the stored bit acts on nothing.  Change the stored cells s = (1,1,4m) of the endless ring at will; no other cell of space ever notices. -/
namespace Return
def IsS (x y z : Int) : Prop := x = 1 ∧ y = 1 ∧ z % 4 = 0
theorem near (x y z : Int) (c : ¬ IsS x y z) : (T x y (z%4) ≠ 2 ∨ (x = 1 ∧ y = 1 ∧ (z%4 = 1 ∨ z%4 = 3))) ∨
    (¬ IsS (x-1) y z ∧ ¬ IsS (x+1) y z ∧ ¬ IsS x (y-1) z ∧ ¬ IsS x (y+1) z ∧ ¬ IsS x y (z-1) ∧ ¬ IsS x y (z+1)) := by
  unfold IsS at *
  by_cases a : x = 1 ∧ y = 1
  · by_cases b : z%4 = 1 ∨ z%4 = 3
    · exact .inl (.inr ⟨a.1, a.2, b⟩)
    · right; omega
  · by_cases r : z%4 = 0 ∧ (x = 0 ∧ y = 1 ∨ x = 2 ∧ y = 1 ∨ x = 1 ∧ y = 0 ∨ x = 1 ∧ y = 2)
    · left; left; rw [r.1]
      rcases r.2 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide
    · right; omega
theorem inert (A B A' B' : Slice) (h : Ring All A B) (e : ∀ x y z, ¬ IsS x y z → A' x y z = A x y z ∧ B' x y z = B x y z) :
    ∀ t x y z, ¬ IsS x y z → run A' B' t x y z = run A B t x y z := by
  have ns : ∀ x y z, T x y (z%4) ≠ 2 → ¬ IsS x y z := by
    rintro x y z a ⟨rfl, rfl, b⟩; rw [b] at a; exact a (by decide)
  have h' : Ring All A' B' := fun x y z a => ⟨fun i => by rw [(e x y z (ns x y z a)).1]; exact (h x y z a).1 i, fun i => by rw [(e x y z (ns x y z a)).2]; exact (h x y z a).2 i⟩
  have key : ∀ t, (∀ x y z, ¬ IsS x y z → run A' B' t x y z = run A B t x y z) ∧ (∀ x y z, ¬ IsS x y z → run A' B' (t+1) x y z = run A B (t+1) x y z) := by
    intro t
    induction t with
    | zero => exact ⟨fun x y z c => (e x y z c).1, fun x y z c => (e x y z c).2⟩
    | succ t ih =>
      refine ⟨ih.2, fun x y z c => ?_⟩
      show xor (run A' B' t x y z) (F (S (run A' B' (t+1)) x y z)) = xor (run A B t x y z) (F (S (run A B (t+1)) x y z))
      rw [ih.1 x y z c]
      rcases near x y z c with q | ⟨q1, q2, q3, q4, q5, q6⟩
      · rw [fires all _ t x y z trivial (fun x y z a i => ring all A' B' h' (t+1) x y z a i) q, fires all _ t x y z trivial (fun x y z a i => ring all A B h (t+1) x y z a i) q]
      · unfold S; rw [ih.2 _ _ _ q1, ih.2 _ _ _ q2, ih.2 _ _ _ q3, ih.2 _ _ _ q4, ih.2 _ _ _ q5, ih.2 _ _ _ q6]
  exact fun t => (key t).1
end Return
#print axioms Return.inert
