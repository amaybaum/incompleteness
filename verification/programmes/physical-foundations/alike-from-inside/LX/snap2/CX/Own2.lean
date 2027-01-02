/-! CX: C2's theorem 1 with the gaps closed.  Core Lean.
(1) Chances in any `M` with an associative sum (real numbers included; C2's file has rational chances only, and quantum theory at 45° isn't rational).
(2) A law on contents of any kind `C`, where one of the contents may split into several; `φ c` is the state of T that belongs to c. C2's world is C = V, no splitting.
(3) The existence statement says that the law acts on the contents one by one. -/
namespace Own2
structure Theory (V M A O : Type) where
  zero : V
  add : V → V → V
  zero_add : ∀ v, add zero v = v
  add_zero : ∀ v, add v zero = v
  add_assoc : ∀ u v w, add (add u v) w = add u (add v w)
  step : A → O → V → V
  step_zero : ∀ a o, step a o zero = zero
  step_add : ∀ a o u v, step a o (add u v) = add (step a o u) (step a o v)
  mzero : M
  madd : M → M → M
  mass : V → M
  mass_zero : mass zero = mzero
  mass_add : ∀ u v, mass (add u v) = madd (mass u) (mass v)
variable {V M A O C : Type} (T : Theory V M A O) (φ : C → V) (K : A → O → C → List C)
def mix (l : List C) : V := l.foldr (fun c v => T.add (φ c) v) T.zero
/-- the law: every one of the contents by itself, chance weights carried by the contents -/
def law (a : A) (o : O) (l : List C) : List C := l.flatMap (K a o)
def run : List (A × O) → V → V | [], v => v | (a, o) :: w, v => run w (T.step a o v)
def hrun : List (A × O) → List C → List C | [], l => l | (a, o) :: w, l => hrun w (law K a o l)
def count (l : List C) : M := l.foldr (fun c m => T.madd (T.mass (φ c)) m) T.mzero
theorem mix_append (p q : List C) : mix T φ (p ++ q) = T.add (mix T φ p) (mix T φ q) := by
  induction p with
  | nil => exact (T.zero_add _).symm
  | cons c p ih => show T.add _ (mix T φ (p ++ q)) = _; rw [ih]; exact (T.add_assoc ..).symm
theorem count_mix (l : List C) : count T φ l = T.mass (mix T φ l) := by
  induction l with
  | nil => exact T.mass_zero.symm
  | cons c l ih => show T.madd _ (count T φ l) = T.mass (T.add _ _); rw [ih, T.mass_add]; rfl
/-- `fits`: what becomes of one of the contents, averaged, is what T says of its state -/
theorem counts_are_T (fits : ∀ a o c, mix T φ (K a o c) = T.step a o (φ c)) (w : List (A × O)) :
    ∀ l, count T φ (hrun K w l) = T.mass (run T w (mix T φ l)) := by
  have one : ∀ a o l, mix T φ (law K a o l) = T.step a o (mix T φ l) := by
    intro a o l; induction l with
    | nil => exact (T.step_zero a o).symm
    | cons c l ih => show mix T φ (K a o c ++ law K a o l) = _; rw [mix_append, ih, fits]; exact (T.step_add ..).symm
  induction w with
  | nil => intro l; exact count_mix T φ l
  | cons x w ih => intro l; show count T φ (hrun K w _) = T.mass (run T w _); rw [ih, one]
/-- two spreads are alike for all plans exactly if T can't tell their mixtures apart -/
theorem complete (fits : ∀ a o c, mix T φ (K a o c) = T.step a o (φ c)) (l m : List C) :
    (∀ w, count T φ (hrun K w l) = count T φ (hrun K w m)) ↔ ∀ w, T.mass (run T w (mix T φ l)) = T.mass (run T w (mix T φ m)) := by
  simp only [counts_are_T T φ K fits]
/-- **No selection**, with the law acting on the contents one by one -/
theorem no_selection : ∃ k : A → O → V → List V, ∀ w (l : List V), count T id (hrun k w l) = T.mass (run T w (mix T id l)) :=
  ⟨fun a o v => [T.step a o v], counts_are_T T id _ fun a o v => T.add_zero (T.step a o v)⟩
/-- The three clauses of C2's `no_selection` are also met by an act that looks at the spread as a whole: it throws the contents away and puts T's state in their place. So those clauses don't say that the contents have a law of their own. -/
theorem clauses_too_weak (a : A) (o : O) : ∃ act : List V → List V, (∀ l, act l = [T.step a o (mix T id l)]) ∧
    ∀ l, count T id (act l) = T.mass (T.step a o (mix T id l)) :=
  ⟨fun l => [T.step a o (mix T id l)], fun _ => rfl, fun l => by
    rw [count_mix]; show T.mass (T.add (T.step a o (mix T id l)) T.zero) = _; rw [T.add_zero]⟩
/-- In the world "contents = all of T's states" even one ordinary bit has different spreads that are alike and hold no two alike contents: {fair} and {½·0, ½·1}. Two bits of weight (p, q); question a = true asks the bit. -/
def bit : Theory (Int × Int) Int Unit Bool where
  zero := (0, 0)
  add u v := (u.1 + v.1, u.2 + v.2)
  zero_add v := by simp
  add_zero v := by simp
  add_assoc u v w := by simp [Int.add_assoc]
  step _ o v := if o then (0, v.2) else (v.1, 0)
  step_zero _ o := by cases o <;> rfl
  step_add _ o u v := by cases o <;> simp
  mzero := 0
  madd := (· + ·)
  mass v := v.1 + v.2
  mass_zero := rfl
  mass_add u v := by simp only; omega
theorem bit_has_it : ∀ w, count bit id (hrun (fun a o v => [bit.step a o v]) w [(1, 1)]) = count bit id (hrun (fun a o v => [bit.step a o v]) w [(1, 0), (0, 1)]) := by
  intro w
  have f : ∀ a o (v : Int × Int), mix bit id [bit.step a o v] = bit.step a o (id v) := fun a o v => bit.add_zero _
  rw [counts_are_T bit id _ f, counts_are_T bit id _ f]; rfl
#print axioms counts_are_T
#print axioms complete
#print axioms no_selection
#print axioms clauses_too_weak
#print axioms bit_has_it
end Own2
