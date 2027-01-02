/-! ONE COPY IS ENOUGH.  Core Lean.
Three places: a partner P (question x), a carrier C (question y: false = X, true = Z) and anything else K, which is read in one fixed way
(a copy, a memory, the maker's note, a catcher of waste, a majority of many weak traces).  Answers are Bool.
`p x y a b k` is the chance that P answers a, C answers b and K shows k. -/
namespace OneCopy
def sg (b : Bool) : Rat := if b then -1 else 1
def sum3 (f : Bool → Bool → Bool → Rat) : Rat :=
  f false false false + f false false true + f false true false + f false true true +
  f true false false + f true false true + f true true false + f true true true
structure Table where
  p : Bool → Bool → Bool → Bool → Bool → Rat
  nn : ∀ x y a b k, 0 ≤ p x y a b k
  one : ∀ x y, sum3 (p x y) = 1
/-- P's question can't be read by C and K together (needed only when C asks X) -/
def SilentP (T : Table) : Prop := ∀ b k, T.p false false false b k + T.p false false true b k = T.p true false false b k + T.p true false true b k
/-- C's question can't be read by P and K together -/
def SilentC (T : Table) : Prop := ∀ x a k, T.p x false a false k + T.p x false a true k = T.p x true a false k + T.p x true a true k
/-- chance that K shows something else than C's answer to Z, when P asks x -/
def miss (T : Table) (x : Bool) : Rat := T.p x true false false true + T.p x true false true false + T.p x true true false true + T.p x true true true false
def E (T : Table) (x y : Bool) : Rat := sum3 (fun a b k => sg a * sg b * T.p x y a b k)
def S (T : Table) : Rat := E T false false + E T false true + E T true false - E T true true
/-- **S ≤ 2 + 2(ε₀ + ε₁)**: if anything outside the carrier shows the answer to ONE of its two questions, missing with chances ε₀, ε₁ for the two questions of the partner -/
theorem one_copy (T : Table) (h1 : SilentP T) (h2 : SilentC T) : S T ≤ 2 + 2 * (miss T false + miss T true) := by
  have n := T.nn; have o := T.one
  have a1 := h1 false false; have a2 := h1 false true; have a3 := h1 true false; have a4 := h1 true true
  have c1 := h2 false false false; have c2 := h2 false false true; have c3 := h2 false true false; have c4 := h2 false true true
  have c5 := h2 true false false; have c6 := h2 true false true; have c7 := h2 true true false; have c8 := h2 true true true
  have o1 := o false false; have o2 := o false true; have o3 := o true false; have o4 := o true true
  have n0 := n false false; have n1 := n false true; have n2 := n true false; have n3 := n true true
  simp only [S, E, miss, sum3, sg] at *
  have f0 := n0 false false false; have f1 := n0 false false true; have f2 := n0 false true false; have f3 := n0 false true true
  have f4 := n0 true false false; have f5 := n0 true false true; have f6 := n0 true true false; have f7 := n0 true true true
  have g0 := n1 false false false; have g1 := n1 false false true; have g2 := n1 false true false; have g3 := n1 false true true
  have g4 := n1 true false false; have g5 := n1 true false true; have g6 := n1 true true false; have g7 := n1 true true true
  have h0 := n2 false false false; have h1 := n2 false false true; have h2 := n2 false true false; have h3 := n2 false true true
  have h4 := n2 true false false; have h5 := n2 true false true; have h6 := n2 true true false; have h7 := n2 true true true
  have i0 := n3 false false false; have i1 := n3 false false true; have i2 := n3 false true false; have i3 := n3 false true true
  have i4 := n3 true false false; have i5 := n3 true false true; have i6 := n3 true true false; have i7 := n3 true true true
  clear n o n0 n1 n2 n3
  simp at *
  grind
/-- a perfect copy, memory or foreknowledge of one answer: no Bell surplus with anybody -/
theorem perfect_copy (T : Table) (h1 : SilentP T) (h2 : SilentC T) (h : ∀ x, miss T x = 0) : S T ≤ 2 := by
  have := one_copy T h1 h2; rw [h, h] at this; grind
/-- the number: at S = 2 + 4d every copy, anywhere, misses in at least d of the runs (average over the partner's two questions) -/
theorem must_miss (T : Table) (h1 : SilentP T) (h2 : SilentC T) (d : Rat) (h : S T = 2 + 4 * d) : 2 * d ≤ miss T false + miss T true := by
  have := one_copy T h1 h2; grind
/-- the bound is reached for every ε between 0 and 1/2: mix an S = 4 table beside an unrelated K with a table of agreed answers -/
def mix (e : Rat) (x y a b k : Bool) : Rat :=
  (2*e) * (if (a ^^ b) = (x && y) then 1/4 else 0) + (1-2*e) * (if a = false ∧ b = false ∧ k = false then 1 else 0)
theorem reached (e : Rat) (h0 : 0 ≤ e) (h1 : e ≤ 1/2) : ∃ T : Table, SilentP T ∧ SilentC T ∧ miss T false = e ∧ miss T true = e ∧ S T = 2 + 4 * e := by
  refine ⟨⟨mix e, ?_, ?_⟩, ?_, ?_, ?_, ?_, ?_⟩
  · intro x y a b k; cases x <;> cases y <;> cases a <;> cases b <;> cases k <;> simp [mix] <;> grind
  · intro x y; cases x <;> cases y <;> simp [sum3, mix] <;> grind
  · intro b k; cases b <;> cases k <;> simp [mix] <;> grind
  · intro x a k; cases x <;> cases a <;> cases k <;> simp [mix] <;> grind
  · simp [miss, mix]; grind
  · simp [miss, mix]; grind
  · simp [S, E, sum3, sg, mix]; grind
/-- each kind of silence is needed: S = 4 beside a perfect copy of the answer to Z, if only one of them holds -/
def q1 (x y a b k : Bool) : Rat := if (a ^^ b) = (x && y) ∧ k = (a ^^ x) then 1/2 else 0
def q2 (x y a b k : Bool) : Rat := if (a ^^ b) = (x && y) then (if y then (if k = b then 1/2 else 0) else 1/4) else 0
theorem needs_P : ∃ T : Table, SilentC T ∧ (∀ x, miss T x = 0) ∧ S T = 4 := by
  refine ⟨⟨q1, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro x y a b k; cases x <;> cases y <;> cases a <;> cases b <;> cases k <;> simp [q1] <;> grind
  · intro x y; cases x <;> cases y <;> simp [sum3, q1] <;> grind
  · intro x a k; cases x <;> cases a <;> cases k <;> simp [q1] <;> grind
  · intro x; cases x <;> simp [miss, q1] <;> grind
  · simp [S, E, sum3, sg, q1]; grind
theorem needs_C : ∃ T : Table, SilentP T ∧ (∀ x, miss T x = 0) ∧ S T = 4 := by
  refine ⟨⟨q2, ?_, ?_⟩, ?_, ?_, ?_⟩
  · intro x y a b k; cases x <;> cases y <;> cases a <;> cases b <;> cases k <;> simp [q2] <;> grind
  · intro x y; cases x <;> cases y <;> simp [sum3, q2] <;> grind
  · intro b k; cases b <;> cases k <;> simp [q2] <;> grind
  · intro x; cases x <;> simp [miss, q2] <;> grind
  · simp [S, E, sum3, sg, q2]; grind
#print axioms needs_P
#print axioms needs_C
#print axioms one_copy
#print axioms perfect_copy
#print axioms must_miss
#print axioms reached
end OneCopy
