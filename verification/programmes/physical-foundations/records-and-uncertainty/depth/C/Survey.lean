import Std

/- A trial leaves an outcome in a disjoint protected log.
   The state returned by the trial includes everything still acted on.
   The log semantics below is an explicit assumption of the recovery result. -/
namespace Retained
variable {S I O : Type}

def batch (run : I → S → O × S) : List I → S → List O × S
  | [], x => ([], x)
  | i :: rest, x =>
    let r := run i x
    let b := batch run rest r.2
    (r.1 :: b.1, b.2)

theorem batch_append (run : I → S → O × S) (is js : List I) (x : S) :
    batch run (is ++ js) x =
      ((batch run is x).1 ++ (batch run js (batch run is x).2).1,
       (batch run js (batch run is x).2).2) := by
  induction is generalizing x with
  | nil => simp [batch]
  | cons i is ih => simp [batch, ih]

/-- E is any relation identifying states equivalent for the desired task.
    A trial may destroy a distinction only if it has reported it. -/
def Keeps (E : S → S → Prop) (run : I → S → O × S) : Prop :=
  ∀ i s t, (run i s).1 = (run i t).1 → E (run i s).2 (run i t).2 → E s t

def Respects (E : S → S → Prop) (run : I → S → O × S) : Prop :=
  ∀ i s t, E s t → (run i s).1 = (run i t).1 ∧ E (run i s).2 (run i t).2

theorem keeps_batch {E : S → S → Prop} {run : I → S → O × S}
    (h : Keeps E run) : Keeps E (batch run) := by
  intro is
  induction is with
  | nil => simp [batch]
  | cons i is ih =>
    intro s t o p
    simp only [batch, List.cons.injEq] at o p
    exact h i _ _ o.1 (ih _ _ o.2 p)

theorem respects_batch {E : S → S → Prop} {run : I → S → O × S}
    (h : Respects E run) : Respects E (batch run) := by
  intro is
  induction is with
  | nil => simp [batch]
  | cons i is ih =>
    intro s t e
    obtain ⟨o,p⟩ := h i s t e
    obtain ⟨l,r⟩ := ih _ _ p
    simp only [batch, List.cons.injEq]
    exact ⟨⟨o,l⟩,r⟩

/-- Finite survey without a reset. A nonadaptive list of at most N-1
    trials discriminates any N starting states modulo E. -/
theorem distinguish {E : S → S → Prop} {run : I → S → O × S}
    (eqv : Equivalence E) (safe : Keeps E run) (resp : Respects E run)
    (separate : ∀ s t, ¬ E s t → ∃ i, (run i s).1 ≠ (run i t).1)
    (xs : List S) :
    ∃ is : List I, is.length ≤ xs.length - 1 ∧
      ∀ s ∈ xs, ∀ t ∈ xs, (batch run is s).1 = (batch run is t).1 → E s t := by
  classical
  induction xs with
  | nil => exact ⟨[], by simp, by simp⟩
  | cons x xs ih =>
    obtain ⟨is,hlen,old⟩ := ih
    suffices ∃ js : List I, js.length ≤ (x :: xs).length - 1 ∧
        (∀ s ∈ xs, ∀ t ∈ xs, (batch run js s).1 = (batch run js t).1 → E s t) ∧
        (∀ t ∈ xs, (batch run js x).1 = (batch run js t).1 → E x t) by
      obtain ⟨js,l,o,n⟩ := this
      refine ⟨js,l,?_⟩
      intro s hs t ht h
      rcases List.mem_cons.mp hs with rfl | hs2 <;>
        rcases List.mem_cons.mp ht with rfl | ht2
      · exact eqv.refl _
      · exact n _ ht2 h
      · exact eqv.symm (n _ hs2 h.symm)
      · exact o _ hs2 _ ht2 h
    by_cases done : ∀ t ∈ xs, (batch run is x).1 = (batch run is t).1 → E x t
    · exact ⟨is, by simp only [List.length_cons]; omega, old, done⟩
    simp only [Classical.not_forall] at done
    obtain ⟨y,hy,same,diff⟩ := done
    have ny : xs.length ≠ 0 := by
      intro hz
      simp [List.length_eq_zero_iff.mp hz] at hy
    have diff' : ¬ E (batch run is x).2 (batch run is y).2 :=
      fun h => diff (keeps_batch safe is _ _ same h)
    obtain ⟨i,hi⟩ := separate _ _ diff'
    have split (s t : S) (e : (batch run (is ++ [i]) s).1 = (batch run (is ++ [i]) t).1) :
        (batch run is s).1 = (batch run is t).1 ∧
        (run i (batch run is s).2).1 = (run i (batch run is t).2).1 := by
      simp only [batch_append, batch] at e
      have h := congrArg List.reverse e
      rw [and_comm]
      simpa [List.reverse_append] using h
    refine ⟨is ++ [i], by simp only [List.length_append, List.length_cons, List.length_nil]; omega,
      fun s hs t ht h => old s hs t ht (split s t h).1, ?_⟩
    intro t ht h
    obtain ⟨e,r⟩ := split _ _ h
    have ty : E t y := old _ ht _ hy (e.symm.trans same)
    have post := (respects_batch resp is _ _ ty).2
    exact (hi (r.trans (resp i _ _ post).1)).elim

end Retained

namespace Retained

/- Reading a result can backreact on the arena. The plain transition
   has no copy. A tap records the result and has its own transition. -/
structure Apparatus (S A O : Type) where
  signal : A → S → O
  plain : A → S → S
  tap : A → S → S

inductive Plan (A O : Type)
  | stop
  | silent (a : A) (tail : Plan A O)
  | read (a : A) (tail : O → Plan A O)

variable {S A O : Type}

def play (m : Apparatus S A O) : Plan A O → S → List O × S
  | .stop, s => ([], s)
  | .silent a p, s => play m p (m.plain a s)
  | .read a p, s =>
    let o := m.signal a s
    let r := play m (p o) (m.tap a s)
    (o :: r.1, r.2)

def chain : Plan A O → Plan A O → Plan A O
  | .stop, q => q
  | .silent a p, q => .silent a (chain p q)
  | .read a p, q => .read a (fun o => chain (p o) q)

theorem play_chain (m : Apparatus S A O) (p q : Plan A O) (s : S) :
    play m (chain p q) s =
      ((play m p s).1 ++ (play m q (play m p s).2).1,
       (play m q (play m p s).2).2) := by
  induction p generalizing s with
  | stop => simp [chain, play]
  | silent a p ih => simp [chain, play, ih]
  | read a p ih => simp [chain, play, ih]

def blind (a : A) : Nat → Plan A O
  | 0 => .stop
  | n + 1 => .silent a (blind a n)

def iterate (f : S → S) : Nat → S → S
  | 0, s => s
  | n + 1, s => iterate f n (f s)

theorem play_blind (m : Apparatus S A O) (a : A) (n : Nat) (s : S) :
    play m (blind a n) s = ([], iterate (m.plain a) n s) := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih => simp [play, blind, iterate, ih]

/-- Per-action power, stability of the relation, and ability to capture a
    signal without changing the residual class compared with plain execution. -/
structure CopyPower (m : Apparatus S A O) (E : S → S → Prop) (k : A → Nat) : Prop where
  eqv : Equivalence E
  stable : ∀ a s t, E s t → E (m.plain a s) (m.plain a t)
  visible : ∀ a s t, E s t → m.signal a s = m.signal a t
  copy : ∀ a s, E (m.tap a s) (m.plain a s)
  periodic : ∀ a s, E (iterate (m.plain a) (k a) (m.plain a s)) s

variable {m : Apparatus S A O} {E : S → S → Prop} {k : A → Nat}

theorem stable_iter (p : CopyPower m E k) (a : A) (n : Nat) (s t : S)
    (h : E s t) : E (iterate (m.plain a) n s) (iterate (m.plain a) n t) := by
  induction n generalizing s t with
  | zero => exact h
  | succ n ih => exact ih _ _ (p.stable _ _ _ h)

theorem respects_play (h : CopyPower m E k) : Respects E (play m) := by
  intro p
  induction p with
  | stop => simp [play]
  | silent a p ih =>
    intro s t same
    exact ih _ _ (h.stable a s t same)
  | read a p ih =>
    intro s t same
    have vis := h.visible a s t same
    have back := h.eqv.trans (h.copy a s)
      (h.eqv.trans (h.stable a s t same) (h.eqv.symm (h.copy a t)))
    obtain ⟨o,e⟩ := ih (m.signal a t) _ _ back
    simp only [play, vis, o, e, and_self]

/-- Visit the policy tree forward. After every selected subtree returns,
    reverse the current action using silent positive powers. -/
def replay (k : A → Nat) : Plan A O → Plan A O
  | .stop => .stop
  | .silent a p => .silent a (chain (replay k p) (blind a (k a)))
  | .read a p => .read a (fun o => chain (replay k (p o)) (blind a (k a)))

theorem replay_ok (h : CopyPower m E k) (p : Plan A O) (s : S) :
    (play m (replay k p) s).1 = (play m p s).1 ∧ E (play m (replay k p) s).2 s := by
  induction p generalizing s with
  | stop => exact ⟨rfl, h.eqv.refl s⟩
  | silent a p ih =>
    obtain ⟨log,post⟩ := ih (m.plain a s)
    simp only [replay, play, play_chain, play_blind, List.append_nil]
    exact ⟨log, h.eqv.trans (stable_iter h a (k a) _ _ post) (h.periodic a s)⟩
  | read a p ih =>
    obtain ⟨log,post⟩ := ih (m.signal a s) (m.tap a s)
    simp only [replay, play, play_chain, play_blind, List.append_nil]
    have restore := h.eqv.trans post (h.copy a s)
    exact ⟨congrArg (List.cons _) log,
      h.eqv.trans (stable_iter h a (k a) _ _ restore) (h.periodic a s)⟩

theorem recover_all (h : CopyPower m E k) (ps : List (Plan A O)) (s : S) :
    (batch (play m) (ps.map (replay k)) s).1 = ps.map (fun p => (play m p s).1) ∧
    E (batch (play m) (ps.map (replay k)) s).2 s := by
  induction ps generalizing s with
  | nil => exact ⟨rfl, h.eqv.refl _⟩
  | cons p ps ih =>
    obtain ⟨log,post⟩ := replay_ok h p s
    obtain ⟨ls,last⟩ := ih (play m (replay k p) s).2
    simp only [List.map_cons, batch, List.cons.injEq]
    refine ⟨⟨log,ls.trans ?_⟩, h.eqv.trans last post⟩
    exact List.map_congr_left (fun q _ => (respects_play h q _ _ post).1)

end Retained

namespace Retained
variable {S A O I P : Type} {m : Apparatus S A O} {k : A → Nat}

/-- Operational equality includes all ancillary equipment in S. -/
def Future (m : Apparatus S A O) (s t : S) : Prop :=
  ∀ p, (play m p s).1 = (play m p t).1

theorem copy_by_tests
    (save : ∀ a s, Future m (m.tap a s) (m.plain a s))
    (period : ∀ a s, Future m (iterate (m.plain a) (k a) (m.plain a s)) s) :
    CopyPower m (Future m) k := by
  refine ⟨⟨fun _ _ => rfl, fun h q => (h q).symm, fun h g q => (h q).trans (g q)⟩,
    fun a _ _ e p => e (.silent a p), ?_, save, period⟩
  intro a s t e
  have o := e (.read a (fun _ => .stop))
  simpa [play] using o

theorem batch_map (run : I → S → O × S) (f : P → I) (ps : List P) (x : S) :
    batch run (ps.map f) x = batch (fun p => run (f p)) ps x := by
  induction ps generalizing x with
  | nil => rfl
  | cons p ps ih => simp [batch, ih]

/-- Physical menu, bounded in number of tests. The survey applies from
    every start, restoring its future class, and diagnoses among xs. -/
theorem diagnose (h : CopyPower m (Future m) k) (xs : List S) :
    ∃ ps : List (Plan A O), ps.length ≤ xs.length - 1 ∧
      (∀ s, Future m (batch (play m) ps s).2 s) ∧
      ∀ s ∈ xs, ∀ t ∈ xs,
        (batch (play m) ps s).1 = (batch (play m) ps t).1 → Future m s t := by
  classical
  let test (p : Plan A O) := play m (replay k p)
  have good : Keeps (Future m) test := by
    intro p s t _ post
    exact h.eqv.trans (h.eqv.symm (replay_ok h p s).2)
      (h.eqv.trans post (replay_ok h p t).2)
  have resp : Respects (Future m) test :=
    fun p s t same => respects_play h (replay k p) s t same
  have sep : ∀ s t, ¬ Future m s t → ∃ p, (test p s).1 ≠ (test p t).1 := by
    intro s t diff
    obtain ⟨p,ne⟩ := Classical.not_forall.mp diff
    exact ⟨p, fun eq => ne (((replay_ok h p s).1.symm.trans eq).trans (replay_ok h p t).1)⟩
  obtain ⟨ps,l,d⟩ := distinguish h.eqv good resp sep xs
  refine ⟨ps.map (replay k), by simpa using l, fun s => (recover_all h ps s).2, ?_⟩
  intro s hs t ht e
  rw [batch_map, batch_map] at e
  exact d _ hs _ ht e

#print axioms distinguish
#print axioms replay_ok
#print axioms recover_all
#print axioms copy_by_tests
#print axioms diagnose
end Retained
