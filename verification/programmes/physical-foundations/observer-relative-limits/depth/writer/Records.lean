import Std

/- Common finite records, at ordinal precision n (for instance error at most
   1/(n+1)). Readability at this precision is a predicate on the *same*
   record producer. Arbitrary finite parallel table decoding and the passage
   from coordinate to tuple loss are hypotheses in the paper, not Lean axioms. -/
namespace Records
variable {R F : Type} (readable : R → F → Nat → Prop)

def feasible (l : List F) : Prop :=
  ∀ n, ∃ r, ∀ f ∈ l, readable r f n

def combine : Prop :=
  ∀ l h, feasible readable l → feasible readable h → feasible readable (l++h)

def relevant (f : F) : Prop := ∀ n, ∃ r, readable r f n

def lists : Prop :=
  ∀ l : List F, (∀ f ∈ l, relevant readable f) → feasible readable l

theorem combination [Nonempty R] : combine readable ↔ lists readable := by
  constructor
  · intro h l
    induction l with
    | nil =>
      intro _ _
      exact ⟨Classical.choice (inferInstance : Nonempty R), by simp⟩
    | cons a t ih =>
      intro hl
      have ha := hl a (.head t)
      have one : feasible readable [a] := by
        intro n
        obtain ⟨r, hr⟩ := ha n
        exact ⟨r, by simpa using hr⟩
      exact h [a] t one (ih fun f hf => hl f (.tail _ hf))
  · intro all l k hl hk
    apply all
    intro f hf n
    rcases List.mem_append.mp hf with h|h
    · obtain ⟨r, hr⟩ := hl n
      exact ⟨r, hr _ h⟩
    · obtain ⟨r, hr⟩ := hk n
      exact ⟨r, hr _ h⟩

def singleSequence : Prop :=
  ∃ s : Nat → R, ∀ f, relevant readable f →
    ∀ n, ∃ m, ∀ j ≥ m, readable (s j) f n

/-- Density in an operational form: every reliable fact at any fixed
precision can be decoded via one sufficiently accurate member of the list. -/
def dense (a : Nat → F) : Prop :=
  (∀ i, relevant readable (a i)) ∧ ∀ f, relevant readable f →
    ∀ n, ∃ i k, ∀ r, readable r (a i) k → readable r f n

theorem diagonal (a : Nat → F) (h : dense readable a)
    (mono : ∀ r f n m, n ≤ m → readable r f m → readable r f n)
    (all : lists readable) : singleSequence readable := by
  have u : ∀ j, ∃ r, ∀ i < j, readable r (a i) j := by
    intro j
    obtain ⟨r, hr⟩ := all ((List.range j).map a) (by
      intro f hf
      obtain ⟨i, _, eq⟩ := List.mem_map.mp hf
      exact eq ▸ h.1 i) j
    exact ⟨r, fun i hi => hr _ (List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩)⟩
  let s (j : Nat) := Classical.choose (u j)
  refine ⟨s, ?_⟩
  intro f hf n
  obtain ⟨i,k,hik⟩ := h.2 f hf n
  refine ⟨i+k+1, ?_⟩
  intro j hj
  apply hik
  exact mono _ _ _ j (by omega) (Classical.choose_spec (u j) i (by omega))

theorem cofinal (h : singleSequence readable) : lists readable := by
  obtain ⟨s, hs⟩ := h
  have cover : ∀ l : List F, (∀ f ∈ l, relevant readable f) →
       ∀ n, ∃ m, ∀ j ≥ m, ∀ f ∈ l, readable (s j) f n := by
    intro l
    induction l with
    | nil => exact fun _ _ => ⟨0, by simp⟩
    | cons a t ih =>
      intro hl n
      obtain ⟨p, hp⟩ := hs a (hl a (.head t)) n
      obtain ⟨q, hq⟩ := ih (fun f hf => hl f (.tail _ hf)) n
      refine ⟨p+q, ?_⟩
      intro j hj f hf
      rcases List.mem_cons.mp hf with e|e
      · exact e.symm ▸ hp j (by omega)
      · exact hq j (by omega) f e
  intro l hl n
  obtain ⟨m,hm⟩ := cover l hl n
  exact ⟨s m, hm m (Nat.le_refl _)⟩

theorem characterization [Nonempty R] (a : Nat → F) (h : dense readable a)
    (mono : ∀ r f n m, n ≤ m → readable r f m → readable r f n) :
    combine readable ↔ singleSequence readable :=
  (combination readable).trans ⟨diagonal readable a h mono, cofinal readable⟩

#print axioms combination
#print axioms diagonal
#print axioms cofinal
#print axioms characterization
end Records
