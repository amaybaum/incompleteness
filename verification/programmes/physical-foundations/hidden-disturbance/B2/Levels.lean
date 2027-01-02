/-! B2.  Levels of gentleness.  Core Lean.
States may be anything: spreads over endless contents, unnormalised after sorting.  `step a o s`: what is left of s after act a with answer o.  `mass`: its chance. -/
namespace Levels
universe u
structure World (S A O V : Type u) where
  step : A → O → S → S
  mass : S → V
variable {S A O V : Type u} (W : World S A O V)
/-- a plan path: acts with the answers found.  Adaptive plans are trees of such paths -/
def run : List (A × O) → S → S
  | [], s => s
  | (a, o) :: w, s => run w (W.step a o s)
/-- no plan made of these acts tells s from t -/
def Same (s t : S) : Prop := ∀ w, W.mass (run W w s) = W.mass (run W w t)
/-- **G6 exactly.**  A contact C (answer not used) is hidden from every plan on a class P ⟺ some relation "twins" holds between C s and s, makes chances equal, and is kept by every act and every find. -/
theorem hidden_gives_twins (C : S → S) (P : S → Prop) (h : ∀ s, P s → Same W (C s) s) :
    ∃ R : S → S → Prop, (∀ s, P s → R (C s) s) ∧ (∀ s t, R s t → W.mass s = W.mass t) ∧ (∀ s t, R s t → ∀ a o, R (W.step a o s) (W.step a o t)) :=
  ⟨Same W, h, fun _ _ k => k [], fun _ _ k a o w => k ((a, o) :: w)⟩
theorem twins_give_hidden (C : S → S) (P : S → Prop) (R : S → S → Prop) (r : ∀ s, P s → R (C s) s) (m : ∀ s t, R s t → W.mass s = W.mass t)
    (k : ∀ s t, R s t → ∀ a o, R (W.step a o s) (W.step a o t)) : ∀ s, P s → Same W (C s) s := by
  have key : ∀ w s t, R s t → W.mass (run W w s) = W.mass (run W w t) := by
    intro w; induction w with
    | nil => exact m
    | cons x w ih => intro s t h; exact ih _ _ (k s t h x.1 x.2)
  exact fun s p w => key w _ _ (r s p)
/-- plans in which C may be slipped in anywhere, any number of times (none) -/
def runC (C : S → S) : List (Option (A × O)) → S → S
  | [], s => s
  | none :: w, s => runC C w (C s)
  | some (a, o) :: w, s => runC C w (W.step a o s)
/-- hidden once, on a class closed under the acts and under C ⇒ hidden at every place and any number of times -/
theorem anywhere (C : S → S) (P : S → Prop) (h : ∀ s, P s → Same W (C s) s) (cl : ∀ s, P s → P (C s)) (cs : ∀ s a o, P s → P (W.step a o s)) :
    ∀ w s, P s → W.mass (runC W C w s) = W.mass (run W (w.filterMap id) s) := by
  intro w; induction w with
  | nil => intro s _; rfl
  | cons x w ih =>
    intro s p; cases x with
    | none => exact (ih (C s) (cl s p)).trans (h s p _)
    | some x => exact ih _ (cs s x.1 x.2 p)
/-- one level, one test: G4 ⇒ G5 if the class is closed under C -/
def rep (C : S → S) : Nat → S → S | 0, s => s | n+1, s => rep C n (C s)
theorem closed_repeats (C : S → S) (P : S → Prop) (t : S → V) (h : ∀ s, P s → t (C s) = t s) (cl : ∀ s, P s → P (C s)) : ∀ n s, P s → t (rep C n s) = t s := by
  intro n; induction n with
  | zero => intro s _; rfl
  | succ n ih => intro s p; exact (ih _ (cl s p)).trans (h s p)
/-- near ⇒ beside records and distant answers, if sorting by them can be exchanged with C and gives admitted preparations -/
theorem closed_sorting (C sort : S → S) (P : S → Prop) (t : S → V) (h : ∀ s, P s → t (C s) = t s) (ex : ∀ s, sort (C s) = C (sort s)) (cs : ∀ s, P s → P (sort s)) :
    ∀ s, P s → t (sort (C s)) = t (sort s) := fun s p => by rw [ex]; exact h _ (cs s p)

/-! ### Small worlds: states are lists of equally likely contents -/
/-- G6 without G0: contents (bit, was it read?).  C turns an unread bit over; reading shows the bit and marks it -/
inductive Act | ask | touch
def C1 : Bool × Bool → Bool × Bool := fun s => (s.1 ^^ !s.2, s.2)
def W1 : World (List (Bool × Bool)) Act Bool Nat where
  step a o s := match a with
    | .ask => s.filterMap fun x => if x.1 = o then some (x.1, true) else none
    | .touch => if o then s.map C1 else []
  mass := List.length
theorem touch_hidden : Same W1 ([(false, false), (true, false)].map C1) [(false, false), (true, false)] := by
  refine twins_give_hidden W1 (List.map C1) (· = [(false, false), (true, false)]) List.Perm ?_ (fun _ _ h => h.length_eq) ?_ _ rfl
  · intro s h; subst h; exact List.Perm.swap _ _ _
  · intro s t h a o; cases a with
    | ask => exact h.filterMap _
    | touch => cases o with
      | true => exact h.map _
      | false => exact List.Perm.refl _
theorem touch_changes_every_run : ∀ x ∈ [(false, false), (true, false)], (C1 x).1 ≠ x.1 := by decide
/-- G0 for first-asked answers and G2 on ALL contents, without G3: contents (a, b, flag); asking a turns b over if the flag is up -/
def C2 : Bool × Bool × Bool → Bool × Bool × Bool := fun s => (s.1, s.2.1, true)
def askA (s : Bool × Bool × Bool) : Bool × (Bool × Bool × Bool) := (s.1, (s.1, s.2.1 ^^ s.2.2, s.2.2))
def askB (s : Bool × Bool × Bool) : Bool × (Bool × Bool × Bool) := (s.2.1, (s.1 ^^ s.2.2, s.2.1, s.2.2))
theorem single_fine_joint_not : (∀ a b f, (askA (C2 (a, b, f))).1 = (askA (a, b, f)).1 ∧ (askB (C2 (a, b, f))).1 = (askB (a, b, f)).1) ∧
    (askB (askA (C2 (false, false, false))).2).1 ≠ (askB (askA (false, false, false)).2).1 := by decide
end Levels
#print axioms Levels.hidden_gives_twins
#print axioms Levels.twins_give_hidden
#print axioms Levels.anywhere
#print axioms Levels.closed_repeats
#print axioms Levels.closed_sorting
#print axioms Levels.touch_hidden
#print axioms Levels.touch_changes_every_run
#print axioms Levels.single_fine_joint_not
