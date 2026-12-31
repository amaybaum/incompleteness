import Std

/- A bounded decision procedure for exact identification on all branches
   of a finite experiment with protected records. The residual state S
   includes the remaining equipment and can restrict which acts are legal. -/
namespace Disclosure

structure World (S I O : Type) where
  legal : I → S → Prop
  out : I → S → O
  post : I → S → S

inductive Tree (I O : Type)
  | stop
  | test (i : I) (k : O → Tree I O)

variable {S I O : Type} {m : World S I O} {E : S → S → Prop}

def hearing (m : World S I O) : Tree I O → S → List O
  | .stop, _ => []
  | .test i k, s => m.out i s :: hearing m (k (m.out i s)) (m.post i s)

def child (m : World S I O) (K : S → Prop) (i : I) (o : O) (z : S) : Prop :=
  ∃ s, K s ∧ m.out i s = o ∧ m.post i s = z

def budget (m : World S I O) : Nat → (S → Prop) → Tree I O → Prop
  | _, _, .stop => True
  | 0, _, .test _ _ => False
  | n+1, K, .test i k =>
    (∀ s, K s → m.legal i s) ∧ ∀ o, budget m n (child m K i o) (k o)

def congruent (m : World S I O) (E : S → S → Prop) : Prop :=
  ∀ i s t, m.legal i s → m.legal i t → E s t →
    m.out i s = m.out i t ∧ E (m.post i s) (m.post i t)

def separates (m : World S I O) (E : S → S → Prop)
    (K : S → Prop) (p : Tree I O) : Prop :=
  ∀ s, K s → ∀ t, K t → hearing m p s = hearing m p t → E s t

def settled (E : S → S → Prop) (K : S → Prop) : Prop :=
  ∀ s, K s → ∀ t, K t → E s t

def safe (m : World S I O) (E : S → S → Prop) (K : S → Prop) (i : I) : Prop :=
  ∀ s, K s → ∀ t, K t → m.out i s = m.out i t → E (m.post i s) (m.post i t) → E s t

/-- The search uses only sets of current candidate states and remaining depth. -/
def good (m : World S I O) (E : S → S → Prop) : Nat → (S → Prop) → Prop
  | 0, K => settled E K
  | n+1, K => settled E K ∨ ∃ i, (∀ s, K s → m.legal i s) ∧ safe m E K i ∧
      ∀ o, good m E n (child m K i o)

theorem indistinct (h : congruent m E) {n : Nat} {K : S → Prop} {p : Tree I O}
    (b : budget m n K p) (s : S) (hs : K s) (t : S) (ht : K t) (e : E s t) :
    hearing m p s = hearing m p t := by
  induction n generalizing K p s t with
  | zero =>
    cases p with
    | stop => rfl
    | test => exact False.elim b
  | succ n ih =>
    cases p with
    | stop => rfl
    | test i k =>
      obtain ⟨ok,more⟩ := b
      obtain ⟨obs,post⟩ := h i s t (ok s hs) (ok t ht) e
      have hs' : child m K i (m.out i t) (m.post i s) := ⟨s,hs,obs,rfl⟩
      have ht' : child m K i (m.out i t) (m.post i t) := ⟨t,ht,rfl,rfl⟩
      have equal := ih (more (m.out i t)) _ hs' _ ht' post
      simp only [hearing, obs, equal]

/-- The criterion is necessary and sufficient, with no assumption of
    a common inverse, permutation actions, or a universal safe test set. -/
theorem exact_depth (h : congruent m E) (n : Nat) (K : S → Prop) :
    good m E n K ↔ ∃ p, budget m n K p ∧ separates m E K p := by
  induction n generalizing K with
  | zero =>
    constructor
    · intro done
      exact ⟨.stop, trivial, fun s hs t ht _ => done s hs t ht⟩
    · rintro ⟨p,b,d⟩
      cases p with
      | stop => exact fun s hs t ht => d s hs t ht rfl
      | test => exact False.elim b
  | succ n ih =>
    constructor
    · intro ready
      rcases ready with done | ⟨i,ok,keep,next⟩
      · exact ⟨.stop, trivial, fun s hs t ht _ => done s hs t ht⟩
      · have choices := fun o => (ih _).mp (next o)
        let k (o : O) := Classical.choose (choices o)
        have chosen (o : O) :
            budget m n (child m K i o) (k o) ∧ separates m E (child m K i o) (k o) :=
          Classical.choose_spec (choices o)
        refine ⟨.test i k, ⟨ok, fun o => (chosen o).1⟩, ?_⟩
        intro s hs t ht logs
        simp only [hearing, List.cons.injEq] at logs
        obtain ⟨obs,more⟩ := logs
        rw [obs] at more
        apply keep s hs t ht obs
        exact (chosen (m.out i t)).2 _ ⟨s,hs,obs,rfl⟩ _ ⟨t,ht,rfl,rfl⟩ more
    · rintro ⟨p,b,d⟩
      cases p with
      | stop => exact Or.inl (fun s hs t ht => d s hs t ht rfl)
      | test i k =>
        obtain ⟨ok,more⟩ := b
        refine Or.inr ⟨i,ok,?_,?_⟩
        · intro s hs t ht obs post
          have hs' : child m K i (m.out i t) (m.post i s) := ⟨s,hs,obs,rfl⟩
          have ht' : child m K i (m.out i t) (m.post i t) := ⟨t,ht,rfl,rfl⟩
          have same := indistinct h (more (m.out i t)) _ hs' _ ht' post
          apply d s hs t ht
          simp only [hearing, obs, same]
        · intro o
          refine (ih _).mpr ⟨k o,more o,?_⟩
          rintro _ ⟨s,hs,os,rfl⟩ _ ⟨t,ht,ot,rfl⟩ heard
          exact (h i s t (ok s hs) (ok t ht)
            (d s hs t ht (by simp only [hearing, os, ot, heard]))).2

#print axioms indistinct
#print axioms exact_depth

end Disclosure

/- A distinct control model. A decision tree can choose a different word
   on each branch. When is the final branch already accounted for by a
   fixed-word analysis? Force the word even on starts that would refuse it.
   All such frozen experiments must be feasible for the intended use. -/
namespace Disclosure
variable {S I O L V D : Type}

def word (m : World S I O) : Tree I O → S → List I
  | .stop, _ => []
  | .test i k, s => i :: word m (k (m.out i s)) (m.post i s)

def fixed (m : World S I O) : List I → S → List O × S
  | [], s => ([], s)
  | i :: is, s =>
    let p := fixed m is (m.post i s)
    (m.out i s :: p.1, p.2)

theorem first_divergence (m : World S I O) (p : Tree I O) (s t : S) :
    (fixed m (word m p s) s).1 = (fixed m (word m p s) t).1 ↔
    hearing m p s = hearing m p t := by
  induction p generalizing s t with
  | stop => simp [word, fixed, hearing]
  | test i k ih =>
    by_cases e : m.out i s = m.out i t
    · simp only [word, fixed, hearing, e, List.cons.injEq, true_and, ih]
    · simp [word, fixed, hearing, e]

theorem same_word (m : World S I O) (p : Tree I O) (s t : S)
    (h : hearing m p s = hearing m p t) : word m p s = word m p t := by
  induction p generalizing s t with
  | stop => rfl
  | test i k ih =>
    simp only [hearing, List.cons.injEq] at h
    obtain ⟨obs,more⟩ := h
    rw [obs] at more
    simp only [word, obs, ih _ _ _ more]

/-- The observation on the forced word must determine all consulted readings,
    including when an off-path start is made to execute that word. -/
theorem protected_branch (m : World S I O) (p : Tree I O) (view : S → S → V)
    (saved : ∀ s t,
      view s (fixed m (word m p s) s).2 = view s (fixed m (word m p s) t).2 →
      (fixed m (word m p s) s).1 = (fixed m (word m p s) t).1)
    (s t : S)
    (e : view s (fixed m (word m p s) s).2 = view s (fixed m (word m p s) t).2) :
    hearing m p s = hearing m p t ∧ word m p s = word m p t := by
  have h := (first_divergence m p s t).mp (saved s t e)
  exact ⟨h, same_word m p s t h⟩

open scoped Classical in
noncomputable def count : List S → (S → Prop) → Nat
  | [], _ => 0
  | s :: xs, f => (if f s then 1 else 0) + count xs f

theorem count_empty (xs : List S) (f : S → Prop) (none : ∀ s, ¬ f s) :
    count xs f = 0 := by
  induction xs with
  | nil => rfl
  | cons s xs ih => simp [count, none s, ih]

/-- Uniform finite sampling, allowing repeated starts as integer weights.
    The branch bound is inherited for every trial with an external view
    satisfying the frozen-word implication. c = 2 gives the half ceiling. -/
theorem transfer (xs : List S) (c : Nat) (leaf : S → L)
    (view : L → S → V) (target : L → S → D)
    (closed : ∀ s t, view (leaf s) s = view (leaf s) t → leaf s = leaf t)
    (bound : ∀ a v d,
      c * count xs (fun t => view a t = v ∧ target a t = d) ≤
          count xs (fun t => view a t = v))
    (a : L) (v : V) (d : D) :
    c * count xs (fun t => leaf t = a ∧ view a t = v ∧ target a t = d) ≤
        count xs (fun t => leaf t = a ∧ view a t = v) := by
  classical
  by_cases occurs : ∃ s, leaf s = a ∧ view a s = v
  · obtain ⟨s,sa,sv⟩ := occurs
    have inside (t : S) (tv : view a t = v) : leaf t = a := by
      have e : view (leaf s) s = view (leaf s) t := by rw [sa, sv, tv]
      exact (closed s t e).symm.trans sa
    have e1 : (fun t => leaf t = a ∧ view a t = v ∧ target a t = d) =
        (fun t => view a t = v ∧ target a t = d) :=
      funext fun t => propext ⟨And.right,fun h => ⟨inside t h.1,h⟩⟩
    have e2 : (fun t => leaf t = a ∧ view a t = v) = (fun t => view a t = v) :=
      funext fun t => propext ⟨And.right,fun h => ⟨inside t h,h⟩⟩
    rw [e1,e2]
    exact bound a v d
  · have none : ∀ t, ¬ (leaf t = a ∧ view a t = v ∧ target a t = d) :=
      fun t h => occurs ⟨t,h.1,h.2.1⟩
    rw [count_empty xs _ none, Nat.mul_zero]
    exact Nat.zero_le _

/-- Application to an adaptive schedule. A leaf records the readings and
    the word. Its designated view and target see only the final state. -/
def path (m : World S I O) (p : Tree I O) (s : S) : List O × List I :=
  (hearing m p s, word m p s)

def atCut (m : World S I O) (value : (List O × List I) → S → V)
    (a : List O × List I) (s : S) : V := value a (fixed m a.2 s).2

theorem retained_bound (m : World S I O) (p : Tree I O) (xs : List S) (c : Nat)
    (view : (List O × List I) → S → V) (target : (List O × List I) → S → D)
    (saved : ∀ s t, atCut m view (path m p s) s = atCut m view (path m p s) t →
      (fixed m (word m p s) s).1 = (fixed m (word m p s) t).1)
    (bound : ∀ a v d,
      c * count xs (fun t => atCut m view a t = v ∧ atCut m target a t = d) ≤
          count xs (fun t => atCut m view a t = v))
    (a : List O × List I) (v : V) (d : D) :
    c * count xs (fun t => path m p t = a ∧ atCut m view a t = v ∧ atCut m target a t = d) ≤
        count xs (fun t => path m p t = a ∧ atCut m view a t = v) := by
  refine transfer xs c (path m p) (atCut m view) (atCut m target) ?_ bound a v d
  intro s t obs
  have h := protected_branch m p (fun x => view (path m p x)) saved s t obs
  exact Prod.ext h.1 h.2

#print axioms first_divergence
#print axioms protected_branch
#print axioms transfer
#print axioms retained_bound
end Disclosure
