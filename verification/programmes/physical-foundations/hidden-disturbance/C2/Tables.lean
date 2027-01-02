/-! WHAT TABLES FIX, AND WHAT THEY LEAVE OPEN.  Core Lean. -/
namespace Tables
/-- a theory of chances: preparations S, acts Q with yes/no answers -/
structure Theory (S Q : Type) where
  c : S → Q → Bool → Rat
  n : S → Q → Bool → S
inductive Plan (Q : Type) | stop | go (q : Q) (f : Bool → Plan Q)
variable {S Q T : Type}
/-- chance of a record under a plan; each next act may be chosen by the record so far -/
def law (L : Theory S Q) : S → Plan Q → List Bool → Rat
  | _, .stop, [] => 1
  | s, .go q f, b :: r => L.c s q b * law L (L.n s q b) (f b) r
  | _, _, _ => 0
/-- an act sees only tables: chances and after-tables depend on the table alone -/
def SeesTables (L : Theory S Q) (τ : S → T) (q : Q) : Prop :=
  ∀ s s', τ s = τ s' → ∀ b, L.c s q b = L.c s' q b ∧ (L.c s q b ≠ 0 → τ (L.n s q b) = τ (L.n s' q b))
/-- **Closure.**  If every act on the list sees only tables, two preparations with one table give the same records under every plan, adaptive ones included. Whatever else the preparations contain stays out of every count. -/
theorem closure (L : Theory S Q) (τ : S → T) (h : ∀ q, SeesTables L τ q) : ∀ (p : Plan Q) s s', τ s = τ s' → ∀ r, law L s p r = law L s' p r := by
  intro p; induction p with
  | stop => intro s s' _ r; cases r <;> rfl
  | go q f ih =>
    intro s s' e r; cases r with
    | nil => rfl
    | cons b r =>
      obtain ⟨h1, h2⟩ := h q s s' e b
      show L.c s q b * _ = L.c s' q b * _
      by_cases z : L.c s q b = 0
      · rw [← h1, z, Rat.zero_mul, Rat.zero_mul]
      · rw [ih b _ _ (h2 z) r, h1]
/-- **The only door.**  If some plan tells two preparations with one table apart, then some act on the list doesn't see only tables. -/
theorem door (L : Theory S Q) (τ : S → T) {p : Plan Q} {s s' : S} {r : List Bool} (e : τ s = τ s') (d : law L s p r ≠ law L s' p r) :
    ∃ q, ¬ SeesTables L τ q := Classical.byContradiction fun k => d (closure L τ (fun q => Classical.byContradiction fun m => k ⟨q, m⟩) p s s' e r)
/-- Two bodies or couples far apart share a label: each side is fresh, or has been read with an answer. J on a side is a joint contact with the whole couple there. -/
inductive Side | fresh | read (letter ans : Bool) deriving DecidableEq
abbrev Lab := Side × Side
/-- chance of answer b when side `right?` is asked with letter x: a read side repeats; a fresh one is fair, unless the other side has been read (y, a): then b = a + xy -/
def jc (l : Lab) (right x b : Bool) : Rat :=
  let (me, other) := if right then (l.2, l.1) else l
  match me, other with
  | .read _ a, _ => if a = b then 1 else 0
  | .fresh, .fresh => 1/2
  | .fresh, .read y a => if (a ^^ (x && y)) = b then 1 else 0
def jn (l : Lab) (right x b : Bool) : Lab := match right with
  | true => match l.2 with | .fresh => (l.1, .read x b) | s => (l.1, s)
  | false => match l.1 with | .fresh => (.read x b, l.2) | s => (s, l.2)
/-- any theory L, with couples that also carry such a label, and the further acts J (inr) -/
def ext (L : Theory S Q) : Theory (S × Lab) (Q ⊕ (Bool × Bool)) where
  c := fun s q b => match q with | .inl q => L.c s.1 q b | .inr (r, x) => jc s.2 r x b
  n := fun s q b => match q with | .inl q => (L.n s.1 q b, s.2) | .inr (r, x) => (s.1, jn s.2 r x b)
def lift : Plan Q → Plan (Q ⊕ (Bool × Bool)) | .stop => .stop | .go q f => .go (.inl q) fun b => lift (f b)
/-- for the old acts nothing has changed, under any plan and for any label: every rule that the old theory obeys (turning, gentleness, sum rule, constant product) still holds -/
theorem old_unchanged (L : Theory S Q) : ∀ (p : Plan Q) s l r, law (ext L) (s, l) (lift p) r = law L s p r := by
  intro p; induction p with
  | stop => intro s l r; cases r <;> rfl
  | go q f ih => intro s l r; cases r with
    | nil => rfl
    | cons b r => show L.c s q b * _ = L.c s q b * _; rw [ih b]; rfl
/-- the new acts don't touch the table either -/
theorem label_acts_keep_table (L : Theory S Q) (s : S) (l : Lab) (j : Bool × Bool) (b : Bool) : ((ext L).n (s, l) (.inr j) b).1 = s := rfl
def two (r1 x1 r2 x2 : Bool) : Plan (Q ⊕ (Bool × Bool)) := .go (.inr (r1, x1)) fun _ => .go (.inr (r2, x2)) fun _ => .stop
/-- **S = 4 between couples**: left letter x, right letter y, in either order: answers a, b with a + b = xy, and a fair -/
theorem four (L : Theory S Q) (s : S) : ∀ x y a b : Bool,
    law (ext L) (s, .fresh, .fresh) (two false x true y) [a, b] = (if (a ^^ b) = (x && y) then 1/2 else 0) ∧
    law (ext L) (s, .fresh, .fresh) (two true y false x) [b, a] = (if (a ^^ b) = (x && y) then 1/2 else 0) := by
  intro x y a b
  simp only [two, law, ext]
  revert x y a b; decide +kernel
/-- silent and repeatable: whatever the left side does first, the right answer is fair, and read again it is the same -/
theorem silent : ∀ x y y' b b' : Bool,
    (jc (.fresh, .fresh) false x false * jc (jn (.fresh, .fresh) false x false) true y b * jc (jn (jn (.fresh, .fresh) false x false) true y b) true y' b' +
     jc (.fresh, .fresh) false x true * jc (jn (.fresh, .fresh) false x true) true y b * jc (jn (jn (.fresh, .fresh) false x true) true y b) true y' b') =
    jc (.fresh, .fresh) true y b * jc (jn (.fresh, .fresh) true y b) true y' b' := by decide +kernel
#print axioms closure
#print axioms door
#print axioms old_unchanged
#print axioms four
#print axioms silent
end Tables
