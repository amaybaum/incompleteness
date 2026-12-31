import Std

/-!
A single finite menu for arbitrary deterministic encoders through k messages.
Events are predicates on preparations. The abstract tolerance includes
probability zero and also strict probability thresholds d and 2*d.
-/

namespace CommonMenu

abbrev Word := List Bool

variable {X Q : Type}

structure Tolerance (X : Type) where
  small : (X → Prop) → Prop
  acceptable : (X → Prop) → Prop
  whole : ¬ small (fun _ => True)
  subset : ∀ {a b}, (∀ x, a x → b x) → small b → small a
  cover : ∀ {a b c}, (∀ x, a x → b x ∨ c x) → small b → small c → acceptable a

def Limited (k : Nat) (enc : X → Word) : Prop :=
  ∃ book : List Word, book.length ≤ k ∧ ∀ x, enc x ∈ book

def missed (truth : X → Q → Bool) (qs : List Q) (book : List Word) (x : X) : Prop :=
  qs.map (truth x) ∉ book

def wrong (truth : X → Q → Bool) (enc : X → Word) (dec : Word → Q → Bool)
    (q : Q) (x : X) : Prop :=
  dec (enc x) q ≠ truth x q

def Persistent (t : Tolerance X) (truth : X → Q → Bool) (k : Nat) : Prop :=
  ∀ enc, Limited k enc → ∀ dec, ∃ q, ¬ t.acceptable (wrong truth enc dec q)

private theorem keepTail {book : List Word} {parent child : Word}
    (h₁ : true :: parent ∈ book) (h : child ∈ book) :
    child.tail ∈ (book.erase (false :: parent)).map List.tail := by
  apply List.mem_map.mpr
  by_cases eq : child = false :: parent
  · subst child
    exact ⟨true :: parent, (List.mem_erase_of_ne (by simp)).mpr h₁, rfl⟩
  · exact ⟨child, (List.mem_erase_of_ne eq).mpr h, rfl⟩

theorem menuOfLength [Nonempty Q] {t : Tolerance X} {truth : X → Q → Bool}
    {k : Nat} (fail : Persistent t truth k) (n : Nat) (bound : n ≤ k) :
    ∃ qs : List Q, qs.length = n ∧
      ∀ book : List Word, book.length ≤ n → ¬ t.small (missed truth qs book) := by
  classical
  induction n with
  | zero =>
    refine ⟨[], rfl, ?_⟩
    intro book size h
    have empty : book = [] := List.length_eq_zero_iff.mp (by omega)
    subst book
    exact t.whole (t.subset (by simp [missed]) h)
  | succ n ih =>
    obtain ⟨qs, len, hard⟩ := ih (by omega)
    by_cases next : ∃ q : Q, ∀ book : List Word,
        book.length ≤ n+1 → ¬ t.small (missed truth (q :: qs) book)
    · obtain ⟨q, hq⟩ := next
      exact ⟨q :: qs, by simp [len], hq⟩
    have easy : ∀ q : Q, ∃ book : List Word,
        book.length ≤ n+1 ∧ t.small (missed truth (q :: qs) book) := by
      intro q
      apply Classical.byContradiction
      intro no
      exact next ⟨q, fun book size h => no ⟨book, size, h⟩⟩
    let books := fun q => Classical.choose (easy q)
    have spec : ∀ q, (books q).length ≤ n+1 ∧
        t.small (missed truth (q :: qs) (books q)) :=
      fun q => Classical.choose_spec (easy q)
    -- A conflicting pair of children would leave only n distinct parents.
    have consistent : ∀ q parent, false :: parent ∈ books q → true :: parent ∉ books q := by
      intro q parent h₀ h₁
      apply hard (((books q).erase (false :: parent)).map List.tail)
      · rw [List.length_map, List.length_erase_of_mem h₀]
        have := (spec q).1
        omega
      · refine t.subset ?_ (spec q).2
        intro x bad good
        exact bad (keepTail h₁ good)
    -- The encoder uses one fixed book before the actual request is known.
    obtain ⟨q₀⟩ := ‹Nonempty Q›
    let base := (books q₀).map List.tail
    have existsFallback : ∃ w, w ∈ base := by
      apply Classical.byContradiction
      intro empty
      apply t.whole
      refine t.subset ?_ (spec q₀).2
      intro x _ good
      exact empty ⟨qs.map (truth x), List.mem_map.mpr ⟨_, good, rfl⟩⟩
    obtain ⟨fallback, inBase⟩ := existsFallback
    let enc := fun x => if qs.map (truth x) ∈ base then qs.map (truth x) else fallback
    have allowed : Limited k enc := by
      refine ⟨base, ?_, ?_⟩
      · simpa [base] using Nat.le_trans (spec q₀).1 bound
      · intro x
        simp only [enc]
        split <;> assumption
    let dec := fun (parent : Word) q => decide (true :: parent ∈ books q)
    obtain ⟨q, fails⟩ := fail enc allowed dec
    exfalso
    apply fails
    refine t.cover ?_ (spec q₀).2 (spec q).2
    intro x error
    by_cases baseMiss : missed truth (q₀ :: qs) (books q₀) x
    · exact Or.inl baseMiss
    right
    intro hit
    have oldHit : (q₀ :: qs).map (truth x) ∈ books q₀ := Classical.byContradiction baseMiss
    have e : enc x = qs.map (truth x) :=
      if_pos (List.mem_map.mpr ⟨_, oldHit, rfl⟩)
    apply error
    rw [e]
    change truth x q :: qs.map (truth x) ∈ books q at hit
    cases value : truth x q with
    | true =>
      rw [value] at hit
      exact decide_eq_true hit
    | false =>
      rw [value] at hit
      exact decide_eq_false (consistent q _ hit)

private theorem uncoveredError {truth : X → Q → Bool} (qs : List Q)
    {enc : X → Word} (dec : Word → Q → Bool) {book : List Word}
    (covers : ∀ x, enc x ∈ book) (x : X)
    (uncovered : missed truth qs (book.map (fun w => qs.map (dec w))) x) :
    ∃ q ∈ qs, wrong truth enc dec q x := by
  apply Classical.byContradiction
  intro no
  apply uncovered
  refine List.mem_map.mpr ⟨enc x, covers x, ?_⟩
  apply List.map_congr_left
  intro q member
  exact Classical.byContradiction fun err => no ⟨q, member, err⟩

theorem commonMenu [Nonempty Q] {t : Tolerance X} {truth : X → Q → Bool}
    {k : Nat} (fail : Persistent t truth k) :
    ∃ qs : List Q, qs.length = k ∧ ∀ enc, Limited k enc → ∀ dec,
      ¬ t.small (fun x => ∃ q ∈ qs, wrong truth enc dec q x) := by
  obtain ⟨qs, len, hard⟩ := menuOfLength fail k (Nat.le_refl k)
  refine ⟨qs, len, ?_⟩
  intro enc lim dec small
  obtain ⟨book, size, covers⟩ := lim
  apply hard (book.map (fun w => qs.map (dec w))) (by simpa using size)
  exact t.subset (uncoveredError qs dec covers) small

/-- A normalized monotone subadditive rational mass, sufficient for finite trials. -/
structure Mass (X : Type) where
  value : (X → Prop) → Rat
  whole : value (fun _ => True) = 1
  empty : value (fun _ => False) = 0
  subset : ∀ {a b}, (∀ x, a x → b x) → value a ≤ value b
  cover : ∀ {a b c}, (∀ x, a x → b x ∨ c x) → value a ≤ value b + value c

private theorem sumBound (m : Mass X) (e : Q → X → Prop) (qs : List Q) :
    m.value (fun x => ∃ q ∈ qs, e q x) ≤ (qs.map fun q => m.value (e q)).sum := by
  induction qs with
  | nil => simp [m.empty]
  | cons q qs ih =>
    simp only [List.map_cons, List.sum_cons]
    refine Rat.le_trans ?_ (Rat.add_le_add_left.mpr ih)
    apply m.cover
    intro x hit
    obtain ⟨r, hr, he⟩ := hit
    rcases List.mem_cons.mp hr with eq | inside
    · subst r
      exact Or.inl he
    · exact Or.inr ⟨r, inside, he⟩

/-- A worst-case probability floor of twice d forces a single menu with sum at least d. -/
theorem quantitativeTransfer [Nonempty Q] (m : Mass X) {truth : X → Q → Bool}
    {k : Nat} {d : Rat} (hd : d ≤ 1)
    (fail : ∀ enc, Limited k enc → ∀ dec, ∃ q, 2*d ≤ m.value (wrong truth enc dec q)) :
    ∃ qs : List Q, qs.length = k ∧ ∀ enc, Limited k enc → ∀ dec,
      d ≤ (qs.map fun q => m.value (wrong truth enc dec q)).sum := by
  let t : Tolerance X := {
    small := fun a => m.value a < d
    acceptable := fun a => m.value a < 2*d
    whole := by rw [m.whole]; exact Rat.not_lt.mpr hd
    subset := by
      intro a b sub h
      have := m.subset sub
      grind
    cover := by
      intro a b c cov hb hc
      have := m.cover cov
      grind }
  have h : Persistent t truth k := by
    intro enc lim dec
    obtain ⟨q, hq⟩ := fail enc lim dec
    exact ⟨q, Rat.not_lt.mpr hq⟩
  obtain ⟨qs, len, hard⟩ := commonMenu h
  exact ⟨qs, len, fun enc lim dec =>
    Rat.le_trans (Rat.not_lt.mp (hard enc lim dec)) (sumBound m _ qs)⟩

-- The qualitative theorem needs a positive minimum over finitely many
-- events. Only words of the menu length can occur as truth rows.
private def words : Nat → List Word
  | 0 => [[]]
  | n+1 => (words n).map (false :: ·) ++ (words n).map (true :: ·)

private theorem listed (w : Word) : w ∈ words w.length := by
  induction w with
  | nil => simp [words]
  | cons b w ih =>
    cases b <;> simp [words, ih]

private def subsets : List Word → List (List Word)
  | [] => [[]]
  | w :: ws => subsets ws ++ (subsets ws).map (w :: ·)

private theorem representative (ws book : List Word) :
    ∃ rep ∈ subsets ws, ∀ w, (w ∈ rep ↔ w ∈ ws ∧ w ∈ book) := by
  induction ws with
  | nil => exact ⟨[], by simp [subsets], by simp⟩
  | cons w ws ih =>
    obtain ⟨rep, member, agrees⟩ := ih
    by_cases hit : w ∈ book
    · refine ⟨w :: rep, List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨rep, member, rfl⟩)), ?_⟩
      intro a
      simp only [List.mem_cons, agrees]
      grind
    · refine ⟨rep, List.mem_append.mpr (Or.inl member), ?_⟩
      intro a
      simp only [List.mem_cons, agrees]
      grind

private theorem floorOnList {A : Type} (f : A → Rat) (l : List A) :
    ∃ d : Rat, 0 < d ∧ ∀ a ∈ l, 0 < f a → d ≤ f a := by
  induction l with
  | nil => exact ⟨1, by decide, by simp⟩
  | cons a l ih =>
    obtain ⟨d, pos, floor⟩ := ih
    by_cases smaller : 0 < f a ∧ f a < d
    · refine ⟨f a, smaller.1, ?_⟩
      intro b member hb
      rcases List.mem_cons.mp member with eq | inside
      · subst b
        grind
      · have := floor b inside hb
        grind
    · refine ⟨d, pos, ?_⟩
      intro b member hb
      rcases List.mem_cons.mp member with eq | inside
      · subst b
        grind
      · exact floor b inside hb

private theorem floorOnBooks (m : Mass X) (truth : X → Q → Bool) (qs : List Q) :
    ∃ d : Rat, 0 < d ∧ ∀ book, 0 < m.value (missed truth qs book) →
      d ≤ m.value (missed truth qs book) := by
  let ws := words qs.length
  obtain ⟨d, pos, floor⟩ := floorOnList (fun book => m.value (missed truth qs book)) (subsets ws)
  refine ⟨d, pos, ?_⟩
  intro book
  obtain ⟨rep, member, agrees⟩ := representative ws book
  have eq : missed truth qs book = missed truth qs rep := by
    funext x
    have row : qs.map (truth x) ∈ ws := by
      simpa [ws] using listed (qs.map (truth x))
    exact propext (not_congr ((agrees _).trans (and_iff_right row)).symm)
  rw [eq]
  exact floor rep member

/-- No quantitative margin is assumed. Each encoder and decoder can have its
own failing request with an arbitrarily small positive error probability. -/
theorem positiveTransfer [Nonempty Q] (m : Mass X) {truth : X → Q → Bool}
    {k : Nat}
    (fail : ∀ enc, Limited k enc → ∀ dec, ∃ q, 0 < m.value (wrong truth enc dec q)) :
    ∃ qs : List Q, qs.length = k ∧ ∃ d : Rat, 0 < d ∧
      ∀ enc, Limited k enc → ∀ dec, d ≤ (qs.map fun q => m.value (wrong truth enc dec q)).sum := by
  let t : Tolerance X := {
    small := fun a => m.value a ≤ 0
    acceptable := fun a => m.value a ≤ 0
    whole := by rw [m.whole]; decide
    subset := fun sub h => Rat.le_trans (m.subset sub) h
    cover := by
      intro a b c cov hb hc
      have := m.cover cov
      grind }
  have h : Persistent t truth k := by
    intro enc lim dec
    obtain ⟨q, hq⟩ := fail enc lim dec
    exact ⟨q, fun bad => (Rat.not_lt.mpr bad) hq⟩
  obtain ⟨qs, len, hard⟩ := menuOfLength h k (Nat.le_refl k)
  obtain ⟨d, pos, floor⟩ := floorOnBooks m truth qs
  refine ⟨qs, len, d, pos, ?_⟩
  intro enc lim dec
  obtain ⟨book, size, covers⟩ := lim
  let predictions := book.map (fun w => qs.map (dec w))
  have notZero : ¬m.value (missed truth qs predictions) ≤ 0 :=
    hard predictions (by simpa [predictions] using size)
  refine Rat.le_trans (floor predictions (by grind)) ?_
  refine Rat.le_trans ?_ (sumBound m (wrong truth enc dec) qs)
  exact m.subset (uncoveredError qs dec covers)

/-- One extension in the random audit. Fix any finite list of distinct
reference rows. An error on a new preparation implies that its extended
row differs from all the extended reference rows. -/
theorem extendRows (truth : X → Q → Bool) (qs : List Q) (xs : List X)
    (nonempty : ∃ y, y ∈ xs)
    (unique : ∀ y ∈ xs, ∀ z ∈ xs, qs.map (truth y) = qs.map (truth z) → y = z) :
    ∃ enc, Limited xs.length enc ∧ ∃ dec, ∀ x q, wrong truth enc dec q x →
      ∀ y ∈ xs, (q :: qs).map (truth x) ≠ (q :: qs).map (truth y) := by
  classical
  obtain ⟨y₀, member⟩ := nonempty
  let row := fun x => qs.map (truth x)
  let book := xs.map row
  let enc := fun x => if row x ∈ book then row x else row y₀
  let dec := fun w q => decide (∃ y ∈ xs, row y = w ∧ truth y q = true)
  refine ⟨enc, ⟨book, by simp [book], ?_⟩, dec, ?_⟩
  · intro x
    simp only [enc]
    split
    · assumption
    · exact List.mem_map.mpr ⟨y₀, member, rfl⟩
  · intro x q err y hy eq
    obtain ⟨headEq, rowEq⟩ := List.cons.inj eq
    have e : enc x = row x := if_pos (List.mem_map.mpr ⟨y, hy, rowEq.symm⟩)
    apply err
    rw [e, headEq]
    cases label : truth y q with
    | true => exact decide_eq_true ⟨y, hy, rowEq.symm, label⟩
    | false =>
      apply decide_eq_false
      rintro ⟨z, hz, ezy, bit⟩
      have yz := unique y hy z hz (rowEq.symm.trans ezy.symm)
      subst z
      exact Bool.false_ne_true (label.symm.trans bit)

end CommonMenu

#print axioms CommonMenu.menuOfLength
#print axioms CommonMenu.commonMenu
#print axioms CommonMenu.quantitativeTransfer
#print axioms CommonMenu.positiveTransfer
#print axioms CommonMenu.extendRows
