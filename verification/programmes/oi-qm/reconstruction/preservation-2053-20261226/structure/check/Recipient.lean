import Access
/- A task H is fixed before choosing how to label the inputs. An enabled pair
   of local stations is one example. H need not be locally observable.
   Reaching the task and implementing the two response maps are separate. -/
namespace Recipient
variable {A B : Type}

def exactTask (H : A → B → Bool) (f : Bool → A) (g : Bool → B) :=
  ∀ x y, H (f x) (g y) = (x == y)

def nested (H : A → B → Bool) :=
  ∀ a a', (∀ b, H a b = true → H a' b = true) ∨
           (∀ b, H a' b = true → H a b = true)

def orient (a a' : A) (x : Bool) := if x then a' else a

theorem notNested_iff (H : A → B → Bool) :
    ¬ nested H ↔ ∃ f g, exactTask H f g := by
  constructor
  · intro bad
    obtain ⟨a,t⟩ := Classical.not_forall.mp bad
    obtain ⟨a',k⟩ := Classical.not_forall.mp t
    obtain ⟨b,h⟩ := Classical.not_forall.mp (fun u => k (Or.inl u))
    obtain ⟨b',j⟩ := Classical.not_forall.mp (fun u => k (Or.inr u))
    have z : H a b = true := Classical.byContradiction fun r => h (fun e => False.elim (r e))
    have z' : H a' b' = true := Classical.byContradiction fun r => j (fun e => False.elim (r e))
    refine ⟨orient a a',orient b b',?_⟩
    intro x y
    cases x <;> cases y <;> simp [orient,z,z',show H a b' ≠ true from fun e => j fun _ => e,
      show H a' b ≠ true from fun e => h fun _ => e]
  · rintro ⟨f,g,m⟩ hn
    rcases hn (f false) (f true) with l|r
    · have e := l (g false) (m false false)
      rw [m true false] at e
      contradiction
    · have e := r (g true) (m true true)
      rw [m false true] at e
      contradiction

def hit (H : A → B → Bool) (f : Bool → A) (g : Bool → B) :=
  (H (f false) (g false)).toNat + (!H (f false) (g true)).toNat +
  (!H (f true) (g false)).toNat + (H (f true) (g true)).toNat

theorem perfect (H : A → B → Bool) (f : Bool → A) (g : Bool → B) :
    exactTask H f g ↔ hit H f g = 4 := by
  constructor
  · intro e
    unfold exactTask at e
    simp only [hit,e]
    decide
  · intro k
    unfold hit at k
    generalize p : H (f false) (g false) = a at k
    generalize q : H (f false) (g true) = b at k
    generalize r : H (f true) (g false) = c at k
    generalize s : H (f true) (g true) = d at k
    have u : a = true ∧ b = false ∧ c = false ∧ d = true := by
      cases a <;> cases b <;> cases c <;> cases d <;> first | decide | contradiction
    obtain ⟨rfl,rfl,rfl,rfl⟩ := u
    intro x y
    cases x <;> cases y <;> assumption

theorem cap (H : A → B → Bool) (h : nested H) (f : Bool → A) (g : Bool → B) :
    hit H f g ≤ 3 := by
  have b : hit H f g ≠ 4 :=
    fun e => ((notNested_iff H).mpr ⟨f,g,(perfect H f g).mpr e⟩) h
  have small (x : Bool) : x.toNat ≤ 1 := by cases x <;> decide
  have h1 := small (H (f false) (g false))
  have h2 := small (!H (f false) (g true))
  have h3 := small (!H (f true) (g false))
  have h4 := small (H (f true) (g true))
  unfold hit at b ⊢
  omega

theorem averaged (H : A → B → Bool) (h : nested H)
    (l : List ((Bool → A) × (Bool → B))) :
    (l.map (fun p => hit H p.1 p.2)).sum ≤ 3 * l.length := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have := cap H h p.1 p.2
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem both_nested : nested (fun i j => i && j) := by
  intro a b
  cases a <;> cases b <;> decide

theorem sharp : hit (fun i j => i && j) id id = 3 := by decide

theorem relational : exactTask (fun i j => i == j) id id := fun _ _ => rfl

theorem application (f g : Bool → Bool) :
    hit (fun x y => decide (Access.result (x,y) (true,true) = (true,true))) f g ≤ 3 := by
  apply cap
  have z : (fun x y => decide (Access.result (x,y) (true,true) = (true,true))) =
      (fun i j => i && j) := by funext x y; cases x <;> cases y <;> decide
  rw [z]
  exact both_nested

end Recipient
