/-! V2.  Three small statements (core Lean). -/
namespace Small
/-- **Showing under unlimited errors needs a copy outside.**  A m = states (outside, observer) that occur just before the errors when the message is m.
If the errors can turn any observer state into any other, and after the next reversible step the observer alone shows m, then no state e of the outside
occurs with two messages: the outside alone already determined m. -/
theorem showing_needs_copy {E O M : Type} (A : M → E × O → Prop) (U : E × O → E × O) (show' : O → M)
    (shows : ∀ m e o, A m (e, o) → ∀ o', show' (U (e, o')).2 = m) {m m' : M} {e : E} {o o' : O} (h : A m (e, o)) (h' : A m' (e, o')) : m = m' :=
  (shows m e o h o).symm.trans (shows m' e o' h' o)

/-- **The observer may choose what it keeps.**  Q = what it wants to know of its error history, brought up to date by g.  World = (kept, error just met, list outside).
The step is one-to-one, the kept part is the chosen summary for ever, and nothing but errors and old summaries goes out. -/
def step {Q Err : Type} (g : Q → Err → Q) (p : Q × Err × List (Q × Err)) : Q × List (Q × Err) := (g p.1 p.2.1, (p.1, p.2.1) :: p.2.2)
theorem step_one_to_one {Q Err : Type} (g : Q → Err → Q) (p p') (h : step g p = step g p') : p = p' := by
  obtain ⟨q, e, l⟩ := p; obtain ⟨q', e', l'⟩ := p'
  simp only [step, Prod.mk.injEq, List.cons.injEq] at h
  obtain ⟨_, ⟨rfl, rfl⟩, rfl⟩ := h; rfl
def run {Q Err : Type} (g : Q → Err → Q) (q : Q) (e : Nat → Err) : Nat → Q × List (Q × Err)
  | 0 => (q, [])
  | n+1 => step g ((run g q e n).1, e n, (run g q e n).2)
def history {Err : Type} (e : Nat → Err) : Nat → List Err
  | 0 => []
  | n+1 => history e n ++ [e n]
theorem summary_kept {Q Err : Type} (g : Q → Err → Q) (q : Q) (e : Nat → Err) (n) : (run g q e n).1 = (history e n).foldl g q := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [run, step, history, List.foldl_append, List.foldl_cons, List.foldl_nil, ih]
end Small
#print axioms Small.showing_needs_copy
#print axioms Small.step_one_to_one
#print axioms Small.summary_kept
