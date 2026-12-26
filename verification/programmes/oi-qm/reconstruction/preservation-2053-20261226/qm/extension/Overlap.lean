import Extension

namespace Overlap
open Projective

variable {A O S T U I W : Type} {M : Machine S A O} {N : Machine T A O}
variable {K : Machine U A O} {f : U → S} {g : U → T}

def Marginal (law : Law U W) (f : U → S) (μ : Law S W) : Prop :=
  ∀ E, law (fun u => E (f u)) = μ E

-- The event can inspect the entire retained record, including downstream comparisons.
theorem common_events (F : Factors K M f) (G : Factors K N g)
    {law : Law U W} {μ : Law S W} {ν : Law T W}
    (X : Marginal law f μ) (Y : Marginal law g ν) (p : Policy A O)
    (k : Nat) (h : Hist A O) (E : Hist A O → Prop) :
    μ (fun s => E (play M p k s h)) = ν (fun t => E (play N p k t h)) := by
  rw [← X, ← Y]
  apply congrArg law
  funext u
  exact congrArg E ((play_factor F p k u h).symm.trans (play_factor G p k u h))

-- Hypothetical responses of a particular deterministic state after every action word.
def response (M : Machine S A O) (s : S) : List A → A → O
  | [] => M.out s
  | a :: w => response M (M.next s a) w

theorem factor_response (F : Factors K M f) (u : U) :
    response K u = response M (f u) := by
  funext w a
  induction w generalizing u with
  | nil => exact F.read u a
  | cons b w ih =>
    simp only [response, ih, F.move]

structure MatchState (M : Machine S A O) (N : Machine T A O) where
  left : S
  right : T
  agree : response M left = response N right

def synchronise (M : Machine S A O) (N : Machine T A O) :
    Machine (MatchState M N) A O where
  out z := M.out z.left
  next z a :=
    { left := M.next z.left a
      right := N.next z.right a
      agree := by
        funext w
        exact congrFun z.agree (a :: w) }

theorem sync_left (M : Machine S A O) (N : Machine T A O) :
    Factors (synchronise M N) M MatchState.left :=
  ⟨fun _ _ => rfl, fun _ _ => rfl⟩

theorem sync_right (M : Machine S A O) (N : Machine T A O) :
    Factors (synchronise M N) N MatchState.right :=
  ⟨fun z a => congrFun (congrFun z.agree []) a, fun _ _ => rfl⟩

-- The index i represents one prescribed pair of starts in a coupling.
theorem matched_iff (M : Machine S A O) (N : Machine T A O) (x : I → S) (y : I → T) :
    (∀ i, response M (x i) = response N (y i)) ↔
      ∃ (U : Type) (K : Machine U A O) (f : U → S) (g : U → T) (z : I → U),
        Factors K M f ∧ Factors K N g ∧ (∀ i, f (z i) = x i) ∧ (∀ i, g (z i) = y i) := by
  constructor
  · intro R
    exact ⟨MatchState M N, synchronise M N, MatchState.left, MatchState.right,
      fun i => ⟨x i,y i,R i⟩, sync_left M N, sync_right M N, fun _ => rfl, fun _ => rfl⟩
  · rintro ⟨U,K,f,g,z,F,G,L,R⟩ i
    rw [← L i, ← R i, ← factor_response F, ← factor_response G]

theorem covering_iff (M : Machine S A O) (N : Machine T A O) :
    ((∀ s, ∃ t, response M s = response N t) ∧
     (∀ t, ∃ s, response M s = response N t)) ↔
      ∃ (U : Type) (K : Machine U A O) (f : U → S) (g : U → T),
        Factors K M f ∧ Factors K N g ∧ (∀ s, ∃ u, f u = s) ∧ (∀ t, ∃ u, g u = t) := by
  constructor
  · rintro ⟨L,R⟩
    refine ⟨MatchState M N, synchronise M N, MatchState.left, MatchState.right,
      sync_left M N, sync_right M N, ?_, ?_⟩
    · intro s
      obtain ⟨t,h⟩ := L s
      exact ⟨⟨s,t,h⟩,rfl⟩
    · intro t
      obtain ⟨s,h⟩ := R t
      exact ⟨⟨s,t,h⟩,rfl⟩
  · rintro ⟨U,K,f,g,F,G,L,R⟩
    constructor
    · intro s
      obtain ⟨u,rfl⟩ := L s
      exact ⟨g u, (factor_response F u).symm.trans (factor_response G u)⟩
    · intro t
      obtain ⟨u,rfl⟩ := R t
      exact ⟨f u, (factor_response F u).symm.trans (factor_response G u)⟩

-- Integer numerators on two equally likely trials, with no conditioning.
noncomputable def count (x y : S) : Law S Nat := by
  classical
  exact fun E => (if E x then 1 else 0) + (if E y then 1 else 0)

def consume (invert : Bool) : Machine (Option Bool) Bool Bool where
  out s a :=
    match s with
    | none => false
    | some b => if invert && a then !b else b
  next _ _ := none

theorem terminal (p : Policy Bool Bool) (k : Nat) (h : Hist Bool Bool) :
    run (consume false) p k none h = run (consume true) p k none h := by
  induction k generalizing h with
  | zero => rfl
  | succ k ih =>
    simp only [run]
    cases p h with
    | none => exact ih h
    | some a => exact ih ((a,false)::h)

def reindex (p : Policy Bool Bool) (h : Hist Bool Bool) (b : Bool) : Bool :=
  match p h with
  | some true => !b
  | _ => b

theorem consume_path (p : Policy Bool Bool) (k : Nat) (h : Hist Bool Bool) (b : Bool) :
    play (consume false) p k (some b) h =
    play (consume true) p k (some (reindex p h b)) h := by
  cases k with
  | zero => rfl
  | succ k =>
    cases hp : p h with
    | none => simp only [play, halted _ p h hp]
    | some a =>
      unfold play
      cases a <;> cases b <;> simp only [run, hp, reindex]
      all_goals exact congrArg Prod.fst (terminal p k _)

theorem consume_all_events (p : Policy Bool Bool) (k : Nat)
    (h : Hist Bool Bool) (E : Hist Bool Bool → Prop) :
    count (some false) (some true) (fun s => E (play (consume false) p k s h)) =
    count (some false) (some true) (fun t => E (play (consume true) p k t h)) := by
  classical
  simp only [count, consume_path]
  cases hp : p h with
  | none => simp only [reindex, hp]
  | some a =>
    cases a
    · simp only [reindex, hp]
    · simp only [reindex, hp, Bool.not_false, Bool.not_true]
      exact Nat.add_comm _ _

-- The right projection cannot even reach a live start.
theorem no_live_right {K : Machine U Bool Bool} {f g : U → Option Bool}
    (F : Factors K (consume false) f) (G : Factors K (consume true) g) (u : U) :
    g u = none := by
  have same : (consume false).out (f u) false = (consume false).out (f u) true := by
    cases f u <;> rfl
  rw [← F.read, ← F.read, G.read, G.read] at same
  cases hg : g u with
  | none => rfl
  | some b =>
    rw [hg] at same
    cases b <;> contradiction

theorem no_consuming_refinement {K : Machine U Bool Bool} {f g : U → Option Bool}
    (F : Factors K (consume false) f) (G : Factors K (consume true) g) (law : Law U Nat)
    (zero : law (fun _ => False) = 0) :
    ¬ Marginal law g (count (some false) (some true)) := by
  intro H
  have empty : (fun u => g u ≠ none) = (fun _ => False) := by
    funext u
    simp only [no_live_right F G u, ne_eq, not_true_eq_false]
  have bad := H (fun t => t ≠ none)
  change law (fun u => g u ≠ none) = _ at bad
  rw [empty, zero] at bad
  simp [count] at bad

-- Ask for a note, then use the public read action on the returned system.
def follow : Policy Bool Bool
  | [] => some true
  | [_] => some false
  | _ => none

def agreeRecord (h : Hist Bool Bool) : Prop := h = [(false,true),(true,true)]

-- The first note is a fresh fair bit and the second bit is independent of it.
-- This is a classical two-step record dictionary, not a matrix calculation.
def compareReturn (dephase : Bool) : Machine (Bool × Bool) Bool Bool where
  out x a := if a then x.1 else x.2
  next x a := (x.1, if a && !dephase then true else x.2)

noncomputable def four : Law (Bool × Bool) Nat :=
  fun E => count (false,false) (false,true) E + count (true,false) (true,true) E

theorem equal_first (p : Policy Bool Bool) (E : Hist Bool Bool → Prop) :
    four (fun s => E (play (compareReturn false) p 1 s [])) =
    four (fun s => E (play (compareReturn true) p 1 s [])) := by
  apply congrArg four
  funext s
  apply congrArg E
  simp only [play, run]
  cases p [] <;> rfl

theorem positive_note (d : Bool) :
    four (fun s => play (compareReturn d) follow 1 s [] = [(true,true)]) = 2 := by
  simp [four, count, play, run, compareReturn, follow]

theorem return_counts :
    four (fun s => agreeRecord (play (compareReturn false) follow 2 s [])) = 2 ∧
    four (fun s => agreeRecord (play (compareReturn true) follow 2 s [])) = 1 := by
  simp [four, count, agreeRecord, play, run, compareReturn, follow]

theorem return_conflict {K : Machine U Bool Bool} {f g : U → Bool × Bool}
    (F : Factors K (compareReturn false) f) (G : Factors K (compareReturn true) g)
    (law : Law U Nat) (X : Marginal law f four) (Y : Marginal law g four) : False := by
  have bad := common_events F G X Y follow 2 [] agreeRecord
  rw [return_counts.1, return_counts.2] at bad
  contradiction

-- Even the separate second marginal can remain unchanged when the note matters.
def remember (flip : Bool) : Machine Bool Bool Bool where
  out b _ := b
  next b a := if a && flip then !b else b

theorem note_marginals (flip : Bool) :
    count false true (fun b => play (remember flip) follow 1 b [] = [(true,true)]) = 1 ∧
    count false true (fun b => ∃ a, play (remember flip) follow 2 b [] =
      [(false,true),(true,a)]) = 1 := by
  cases flip <;> simp [count, play, run, remember, follow]

theorem note_joint :
    count false true (fun b => agreeRecord (play (remember false) follow 2 b [])) = 1 ∧
    count false true (fun b => agreeRecord (play (remember true) follow 2 b [])) = 0 := by
  simp [count, agreeRecord, play, run, remember, follow]

end Overlap
