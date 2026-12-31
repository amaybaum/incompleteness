/-! What `Blind.lean` of P1B does not say. Core Lean only. Definitions copied from there. -/
structure Obs (S I O : Type) where
  start : S
  out : S → O
  next : S → I → S
abbrev World (I O : Type) := List (O × I) → O → I → Prop
variable {S I O : Type}
inductive Reach (M : Obs S I O) (W : World I O) : S → List (O × I) → Prop
  | nil : Reach M W M.start []
  | step {s t i} : Reach M W s t → W t (M.out s) i → Reach M W (M.next s i) ((M.out s, i) :: t)
def Lasts (M : Obs S I O) (W : World I O) (V : List (O × I) → Prop) := ∀ s t, Reach M W s t → V t

/-- A world that never answers passes every service that the empty record passes:
"lasts" says nothing goes wrong, not that anything goes on. -/
theorem silent (M : Obs S I O) (V) (h : V []) : Lasts M (fun _ _ _ => False) V := by
  intro s t r; cases r with
  | nil => exact h
  | step _ w => exact w.elim

/-- "Something happens" is not of that form: it holds in an answering world, fails in a silent one. -/
theorem goes_on (M : Obs S I O) (i : I) :
    (∃ s t, Reach M (fun _ _ _ => True) s t ∧ t ≠ []) ∧
    ¬ ∃ s t, Reach M (fun _ _ _ => False) s t ∧ t ≠ [] := by
  refine ⟨⟨_, _, .step (i := i) .nil trivial, by simp⟩, ?_⟩
  rintro ⟨s, t, r, h⟩
  cases r with
  | nil => exact h rfl
  | step _ w => exact w
#print axioms silent
#print axioms goes_on
