/-! LIKENESS SELECTS NOTHING BY ITSELF.  Core Lean.
A theory of chances T: `V` its states with their weight, `step a o v` what is left of v after act a with answer o, `mass` the chance. T respects mixing: step and mass are additive.
Chances lie in any M with an associative sum: rational and real numbers are both covered. Nothing is assumed about the shape of V, the number of answers or acts, the links between bodies or the strength S.
Hidden world built on T: the contents are T's own states; a spread is a list of contents with weights. -/
namespace Own
structure Theory (V M A O : Type) where
  zero : V
  add : V → V → V
  step : A → O → V → V
  mzero : M
  madd : M → M → M
  mzero_add : ∀ x, madd mzero x = x
  madd_assoc : ∀ x y z, madd (madd x y) z = madd x (madd y z)
  mass : V → M
  step_zero : ∀ a o, step a o zero = zero
  step_add : ∀ a o u v, step a o (add u v) = add (step a o u) (step a o v)
  mass_zero : mass zero = mzero
  mass_add : ∀ u v, mass (add u v) = madd (mass u) (mass v)
variable {V M A O : Type} (T : Theory V M A O)
/-- the mixture T ascribes to a spread -/
def mix (l : List V) : V := l.foldr T.add T.zero
/-- a path of a plan: acts with the answers found; a plan that decides as it goes is a tree of paths -/
def run : List (A × O) → V → V | [], v => v | (a, o) :: w, v => run w (T.step a o v)
/-- the hidden world: every one of the contents goes its own way; the spread keeps what gave answer o -/
def hid (a : A) (o : O) (l : List V) : List V := l.map (T.step a o)
def hrun : List (A × O) → List V → List V | [], l => l | (a, o) :: w, l => hrun w (hid T a o l)
def count (l : List V) : M := (l.map T.mass).foldr T.madd T.mzero
/-- path whose acts all belong to the class B (everybody's acts, or only the near ones) -/
def In (B : A → Prop) (w : List (A × O)) : Prop := ∀ x ∈ w, B x.1
/-- alike for a class of acts: no plan tells the spreads apart -/
def Alike (B : A → Prop) (l m : List V) : Prop := ∀ w, In B w → count T (hrun T w l) = count T (hrun T w m)
/-- the same inside T -/
def Same (B : A → Prop) (u v : V) : Prop := ∀ w, In B w → T.mass (run T w u) = T.mass (run T w v)

theorem mix_hid (a : A) (o : O) (l : List V) : mix T (hid T a o l) = T.step a o (mix T l) := by
  induction l with
  | nil => exact (T.step_zero a o).symm
  | cons v l ih => show T.add _ (mix T (hid T a o l)) = _; rw [ih]; exact (T.step_add a o v _).symm
theorem mix_hrun : ∀ (w : List (A × O)) l, mix T (hrun T w l) = run T w (mix T l) := by
  intro w; induction w with
  | nil => intro l; rfl
  | cons x w ih => intro l; show mix T (hrun T w _) = run T w _; rw [ih, mix_hid]
theorem count_mix (l : List V) : count T l = T.mass (mix T l) := by
  induction l with
  | nil => exact T.mass_zero.symm
  | cons v l ih => show T.madd (T.mass v) (count T l) = T.mass (T.add v (mix T l)); rw [ih, T.mass_add]
/-- inhabitants count exactly the chances of T, for every path -/
theorem counts_are_T (w : List (A × O)) (l : List V) : count T (hrun T w l) = T.mass (run T w (mix T l)) := by rw [count_mix, mix_hrun]
/-- **T is complete for the inhabitants**: two spreads are alike exactly if T can't tell their mixtures apart -/
theorem complete (B : A → Prop) (l m : List V) : Alike T B l m ↔ Same T B (mix T l) (mix T m) := by
  constructor
  · intro h w i; rw [← counts_are_T, ← counts_are_T]; exact h w i
  · intro h w i; rw [counts_are_T, counts_are_T]; exact h w i
/-- likeness is kept by every admitted act, sorted by its answer -/
theorem kept_by_acts (B : A → Prop) {l m : List V} (h : Alike T B l m) (a : A) (o : O) (b : B a) : Alike T B (hid T a o l) (hid T a o m) :=
  fun w i => h ((a, o) :: w) (fun x hx => by cases hx with | head => exact b | tail _ hx => exact i x hx)
/-- and by mixing with anything -/
theorem kept_by_mixing (B : A → Prop) {l m : List V} (h : Alike T B l m) (k : List V) : Alike T B (k ++ l) (k ++ m) := by
  have e : ∀ w (p q : List V), hrun T w (p ++ q) = hrun T w p ++ hrun T w q := by
    intro w; induction w with
    | nil => intro p q; rfl
    | cons x w ih => intro p q; show hrun T w (List.map _ (p ++ q)) = _; rw [List.map_append]; exact ih _ _
  have c : ∀ p q : List V, count T (p ++ q) = T.madd (count T p) (count T q) := by
    intro p q; induction p with
    | nil => exact (T.mzero_add _).symm
    | cons v p ih => show T.madd (T.mass v) (count T (p ++ q)) = T.madd (T.madd (T.mass v) (count T p)) (count T q); rw [ih, T.madd_assoc]
  intro w i; rw [e, e, c, c, h w i]
/-- spread after an act whose answer isn't used (answers listed in `os`) -/
def unused (a : A) (os : List O) (l : List V) : List V := os.flatMap fun o => hid T a o l
/-- **Protection and silence in one line.** An unused act `a`, near or far, is hidden from the class B exactly if T says so. Contents may change in every run.
With B = all acts: hidden disturbance. With `a` a far act and B the near acts: silence, for plans of any length, with records and decisions. -/
theorem hidden_iff (B : A → Prop) (a : A) (os : List O) (l : List V) :
    Alike T B (unused T a os l) l ↔ Same T B (mix T (unused T a os l)) (mix T l) := complete T B _ l

/-! Helpers.  `join`: a body (states V) beside an independently prepared helper (states U); the whole has states W and its own theory TW, in which *every* joint act is allowed. -/
variable {U W C : Type} (TW : Theory W M C O) (join : V → U → W)
def pairs (l : List V) (k : List U) : List W := k.flatMap fun u => l.map fun v => join v u
/-- **Kept beside helpers**, for every joint plan, if T says so for each single state (`cons`); the theorem adds the step to spreads -/
theorem kept_beside (zl : ∀ u, join T.zero u = TW.zero) (al : ∀ v v' u, join (T.add v v') u = TW.add (join v u) (join v' u))
    (cons : ∀ v v', Same T (fun _ => True) v v' → ∀ u, Same TW (fun _ => True) (join v u) (join v' u))
    {l m : List V} (h : Alike T (fun _ => True) l m) (k : List U) : Alike TW (fun _ => True) (pairs join l k) (pairs join m k) := by
  have one : ∀ (u : U) (l : List V), mix TW (l.map fun v => join v u) = join (mix T l) u := by
    intro u l; induction l with
    | nil => exact (zl u).symm
    | cons v l ih => show TW.add _ (mix TW (l.map fun v => join v u)) = _; rw [ih]; exact (al _ _ _).symm
  induction k with
  | nil => intro w _; rfl
  | cons u k ih =>
    have a1 : Alike TW (fun _ => True) (l.map fun v => join v u) (m.map fun v => join v u) := by
      rw [complete, one, one]; exact cons _ _ ((complete T _ l m).1 h) u
    have swap : ∀ p q : List W, ∀ w, count TW (hrun TW w (p ++ q)) = TW.madd (count TW (hrun TW w p)) (count TW (hrun TW w q)) := by
      intro p q w
      have e : ∀ w (p q : List W), hrun TW w (p ++ q) = hrun TW w p ++ hrun TW w q := by
        intro w; induction w with
        | nil => intro p q; rfl
        | cons x w ih => intro p q; show hrun TW w (List.map _ (p ++ q)) = _; rw [List.map_append]; exact ih _ _
      rw [e]; generalize hrun TW w p = p'; generalize hrun TW w q = q'
      induction p' with
      | nil => exact (TW.mzero_add _).symm
      | cons v p ih => show TW.madd (TW.mass v) (count TW (p ++ q')) = TW.madd (TW.madd (TW.mass v) (count TW p)) (count TW q'); rw [ih, TW.madd_assoc]
    intro w i
    show count TW (hrun TW w ((l.map fun v => join v u) ++ pairs join l k)) = count TW (hrun TW w ((m.map fun v => join v u) ++ pairs join m k))
    rw [swap, swap, a1 w i, ih w i]
/-- **No selection.** For every theory of chances T there is a law `k` that acts on the contents ONE BY ONE and gives inhabitants exactly T's chances, on every path and for every spread. -/
theorem no_selection (T : Theory V M A O) : ∃ k : A → O → V → V, ∀ (w : List (A × O)) (l : List V),
    count T (w.foldl (fun l x => l.map (k x.1 x.2)) l) = T.mass (run T w (mix T l)) := by
  refine ⟨T.step, fun w l => ?_⟩
  rw [← counts_are_T]; congr 1
  induction w generalizing l with
  | nil => rfl
  | cons x w ih => exact ih _
#print axioms counts_are_T
#print axioms complete
#print axioms kept_by_acts
#print axioms kept_by_mixing
#print axioms hidden_iff
#print axioms kept_beside
#print axioms no_selection
end Own
