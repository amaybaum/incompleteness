/-! FAR INFLUENCE THAT IS HIDDEN, AND WHAT EXPOSES IT.  Core Lean. -/
namespace Far
/-- one of the contents, answers definite: what the near (a) and the far (b) side answer for each pair of questions (x, y). Answers may depend on both questions. -/
structure Table where
  a : Bool → Bool → Bool
  b : Bool → Bool → Bool
def sg (b : Bool) : Int := if b then -1 else 1
def val (t : Table) : Int := sg (t.a false false ^^ t.b false false) + sg (t.a false true ^^ t.b false true) + sg (t.a true false ^^ t.b true false) - sg (t.a true true ^^ t.b true true)
/-- some answer of one side depends on the other side's question: whoever could prepare these contents could send a message -/
def leaks (t : Table) : Bool := (t.a false false != t.a false true) || (t.a true false != t.a true true) || (t.b false false != t.b true false) || (t.b false true != t.b true true)
theorem bits8 : ∀ p q r s p' q' r' s' : Bool, sg (p ^^ p') + sg (q ^^ q') + sg (r ^^ r') - sg (s ^^ s') ≤
    2 + 2 * (if ((p != q) || (r != s) || (p' != r') || (q' != s')) = true then 1 else 0) := by decide
theorem value_bound (t : Table) : val t ≤ 2 + 2 * (if leaks t then 1 else 0) := bits8 _ _ _ _ _ _ _ _
def total (l : List Table) : Int := (l.map val).foldr (· + ·) 0
def leaky (l : List Table) : Int := (l.map fun t => if leaks t then (1 : Int) else 0).foldr (· + ·) 0
/-- **share**: N equally likely contents with sum of values N·S: at least N(S − 2)/2 of them leak -/
theorem share (l : List Table) : total l ≤ 2 * l.length + 2 * leaky l := by
  induction l with
  | nil => decide
  | cons t l ih =>
    have h := value_bound t
    simp only [total, leaky, List.map_cons, List.foldr_cons, List.length_cons] at *
    omega
def cnt (f : Table → Bool) (l : List Table) : Int := (l.map fun t => if f t then (1 : Int) else 0).foldr (· + ·) 0
/-- silent: how often each side answers "1" doesn't depend on the other side's question -/
def Silent (l : List Table) : Prop := (∀ x, cnt (fun t => t.a x false) l = cnt (fun t => t.a x true) l) ∧ ∀ y, cnt (fun t => t.b false y) l = cnt (fun t => t.b true y) l
theorem cnt_append (f : Table → Bool) (l m : List Table) : cnt f (l ++ m) = cnt f l + cnt f m := by
  induction l with
  | nil => simp [cnt]
  | cons t l ih => simp only [cnt, List.cons_append, List.map_cons, List.foldr_cons] at *; omega
theorem cnt_copies (f : Table → Bool) (t : Table) (n : Nat) : cnt f (List.replicate n t) = if f t then (n : Int) else 0 := by
  induction n with
  | zero => simp [cnt]
  | succ n ih =>
    have : cnt f (List.replicate (n+1) t) = (if f t then (1:Int) else 0) + cnt f (List.replicate n t) := rfl
    rw [this, ih]; split <;> omega
/-- **Every departure of this kind is read, in proportion to its size, without any threshold.** Add n copies of leaking contents to a silent spread: some side's count of "1" now changes by exactly n with the other side's question. -/
theorem departure (l : List Table) (s : Silent l) (t : Table) (k : leaks t = true) (n : Nat) :
    (∃ x, (cnt (fun t => t.a x false) (l ++ List.replicate n t) - cnt (fun t => t.a x true) (l ++ List.replicate n t)).natAbs = n) ∨
    (∃ y, (cnt (fun t => t.b false y) (l ++ List.replicate n t) - cnt (fun t => t.b true y) (l ++ List.replicate n t)).natAbs = n) := by
  obtain ⟨sa, sb⟩ := s
  simp only [cnt_append, cnt_copies]
  simp only [leaks, Bool.or_eq_true, bne_iff_ne] at k
  rcases k with ((k | k) | k) | k
  · refine Or.inl ⟨false, ?_⟩; have h := sa false; revert k; cases t.a false false <;> cases t.a false true <;> simp <;> omega
  · refine Or.inl ⟨true, ?_⟩; have h := sa true; revert k; cases t.a true false <;> cases t.a true true <;> simp <;> omega
  · refine Or.inr ⟨false, ?_⟩; have h := sb false; revert k; cases t.b false false <;> cases t.b true false <;> simp <;> omega
  · refine Or.inr ⟨true, ?_⟩; have h := sb true; revert k; cases t.b false true <;> cases t.b true true <;> simp <;> omega
/-- **Silence that survives every spread means S ≤ 2.** If contents fix the answers and every spread over the contents in C is silent, then every spread over C has S ≤ 2. -/
theorem robust (C : Table → Prop) (h : ∀ l : List Table, (∀ t ∈ l, C t) → Silent l) : ∀ l : List Table, (∀ t ∈ l, C t) → total l ≤ 2 * l.length := by
  have no : ∀ t, C t → leaks t = false := by
    intro t c
    obtain ⟨ha, hb⟩ := h [t] (by simpa using c)
    have e : ∀ p q : Bool, ((if p then (1 : Int) else 0) + 0 = (if q then (1 : Int) else 0) + 0) → p = q := by decide
    have h1 := e _ _ (ha false); have h2 := e _ _ (ha true); have h3 := e _ _ (hb false); have h4 := e _ _ (hb true)
    simp [leaks, h1, h2, h3, h4]
  intro l hl
  have z : leaky l = 0 := by
    induction l with
    | nil => rfl
    | cons t l ih =>
      have := ih (fun t ht => hl t (List.mem_cons_of_mem _ ht))
      simp only [leaky, List.map_cons, List.foldr_cons] at *
      rw [no t (hl t List.mem_cons_self), this]; rfl
  have := share l; omega
/-- **Telephone.** Two couples with S = 4; the far side reads its two halves with letters s, t and finds c, d. The sum rule then fixes the near comparisons "X and X'" (p) and "Z and Z'" (q):
they agree exactly if s = t. If both can be read in one run, the near side reads off in every single run whether the far letters were equal. -/
theorem telephone (s t c d p q : Bool) (hp : p = (c ^^ d)) (hq : q = ((c ^^ s) ^^ (d ^^ t))) : (p == q) = (s == t) := by
  subst hp hq; revert s t c d; decide
#print axioms share
#print axioms departure
#print axioms robust
#print axioms telephone
end Far
