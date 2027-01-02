/-! CONTENTS THAT READING EMPTIES.  Core Lean.
Definite contents x, fresh digits d.  A question q gives an answer and new contents.
`Through`: an answer, once read, comes again after any readings that fit with it.
`After q y`: the contents y can occur right after a reading of q. -/
namespace Squeeze
structure World (X D Q : Type) where
  step : Q → D → X → Bool × X
variable {X D Q : Type} (W : World X D Q)
def World.ans (q : Q) (d : D) (x : X) : Bool := (W.step q d x).1
def World.nx (q : Q) (d : D) (x : X) : X := (W.step q d x).2
def World.go : List (Q × D) → X → X
  | [], x => x
  | p :: l, x => World.go l (W.nx p.1 p.2 x)
def Through (fits : Q → Q → Prop) : Prop :=
  ∀ x q d l e, (∀ p ∈ l, fits q p.1) → W.ans q e (W.go l (W.nx q d x)) = W.ans q d x
def After (q : Q) (y : X) : Prop := ∃ x d, W.nx q d x = y
variable {W} {fits : Q → Q → Prop}
/-- In contents that can occur after q, the answer to q is settled; no fitting reading and no fresh digit changes it, in any run. -/
theorem settled (T : Through W fits) {q : Q} {y : X} (h : After W q y) :
    ∃ b, ∀ l e, (∀ p ∈ l, fits q p.1) → W.ans q e (W.go l y) = b := by
  obtain ⟨x, d, rfl⟩ := h
  exact ⟨W.ans q d x, fun l e k => T x q d l e k⟩
/-- All questions but q0 settled: there is one list v of answers that every run of three fitting questions shows, if q0 comes first where it occurs. -/
theorem one_list [DecidableEq Q] (T : Through W fits) (δ : D) (q0 : Q) (y : X) (h : ∀ q, q ≠ q0 → After W q y) :
    ∃ v : Q → Bool, ∀ q1 q2 q3, q2 ≠ q0 → q3 ≠ q0 → fits q2 q1 → fits q3 q1 → fits q3 q2 →
      W.ans q1 δ y = v q1 ∧ W.ans q2 δ (W.nx q1 δ y) = v q2 ∧ W.ans q3 δ (W.nx q2 δ (W.nx q1 δ y)) = v q3 := by
  have k : ∀ q, ∃ b, (q = q0 → W.ans q0 δ y = b) ∧ (q ≠ q0 → ∀ l e, (∀ p ∈ l, fits q p.1) → W.ans q e (W.go l y) = b) := by
    intro q
    by_cases e : q = q0
    · exact ⟨_, fun _ => rfl, fun n => absurd e n⟩
    · obtain ⟨b, hb⟩ := settled T (h q e); exact ⟨b, fun n => absurd n e, fun _ => hb⟩
  refine ⟨fun q => Classical.choose (k q), fun q1 q2 q3 n2 n3 f21 f31 f32 => ⟨?_, ?_, ?_⟩⟩
  · by_cases e : q1 = q0
    · subst e; exact (Classical.choose_spec (k q1)).1 rfl
    · exact (Classical.choose_spec (k q1)).2 e [] δ (by simp)
  · exact (Classical.choose_spec (k q2)).2 n2 [(q1, δ)] δ (by simpa using f21)
  · exact (Classical.choose_spec (k q3)).2 n3 [(q1, δ), (q2, δ)] δ (by simp [f31, f32])
/-- answers of a run of three show the product w (true = minus) -/
def Right (W : World X D Q) (q1 q2 q3 : Q) (w : Bool) : Prop :=
  ∀ d y, (W.ans q1 d y ^^ W.ans q2 d (W.nx q1 d y) ^^ W.ans q3 d (W.nx q2 d (W.nx q1 d y))) = w

/-! ### The sign.  Nine comparisons (couple i, letter j); two fit if they share the couple or the letter. -/
abbrev Nine := Fin 3 × Fin 3
def fit9 (p q : Nine) : Prop := p ≠ q ∧ (p.1 = q.1 ∨ p.2 = q.2)
instance : ∀ p q, Decidable (fit9 p q) := fun _ _ => inferInstanceAs (Decidable (_ ∧ _))
/-- lines: couple i has the constant product t i; columns: one letter on three couples has product + ; in every order -/
structure Products (W : World X D Nine) (t : Fin 3 → Bool) : Prop where
  line : ∀ i a b c, a ≠ b → a ≠ c → b ≠ c → Right W (i, a) (i, b) (i, c) (t i)
  col : ∀ j a b c, a ≠ b → a ≠ c → b ≠ c → Right W (a, j) (b, j) (c, j) false
theorem no_list : ∀ t0 t1 t2 : Bool, (t0 ^^ t1 ^^ t2) = true → ∀ v0 v1 v2 v3 v4 v5 v6 v7 v8 : Bool,
  ¬((v0 ^^ v1 ^^ v2) = t0 ∧ (v3 ^^ v4 ^^ v5) = t1 ∧ (v6 ^^ v7 ^^ v8) = t2 ∧ (v0 ^^ v3 ^^ v6) = false ∧ (v1 ^^ v4 ^^ v7) = false ∧ (v2 ^^ v5 ^^ v8) = false) := by decide
theorem order3 : ∀ x : Fin 3, ∃ a b c : Fin 3, a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ b ≠ x ∧ c ≠ x ∧
   ∀ f : Fin 3 → Bool, (f a ^^ f b ^^ f c) = (f 0 ^^ f 1 ^^ f 2) := by
  intro x
  have h : x = 0 ∨ x = 1 ∨ x = 2 := by revert x; decide
  rcases h with rfl | rfl | rfl
  · exact ⟨0, 1, 2, by decide, by decide, by decide, by decide, by decide, fun f => rfl⟩
  · exact ⟨1, 0, 2, by decide, by decide, by decide, by decide, by decide, fun f => by cases f 0 <;> cases f 1 <;> cases f 2 <;> rfl⟩
  · exact ⟨2, 0, 1, by decide, by decide, by decide, by decide, by decide, fun f => by cases f 0 <;> cases f 1 <;> cases f 2 <;> rfl⟩
/-- **Odd sign: every content lacks at least two of the nine comparisons** ("lacks": can't occur right after that reading). -/
theorem odd_lacks_two {W : World X D Nine} (T : Through W fit9) (δ : D) {t : Fin 3 → Bool} (P : Products W t)
    (odd : (t 0 ^^ t 1 ^^ t 2) = true) (y : X) (q0 : Nine) : ¬ ∀ q, q ≠ q0 → After W q y := by
  intro h
  obtain ⟨v, hv⟩ := one_list T δ q0 y h
  have L : ∀ i, (v (i, 0) ^^ v (i, 1) ^^ v (i, 2)) = t i := by
    intro i
    obtain ⟨a, b, c, ab, ac, bc, bx, cx, sym⟩ := order3 q0.2
    have r := P.line i a b c ab ac bc δ y
    obtain ⟨e1, e2, e3⟩ := hv (i, a) (i, b) (i, c) (fun e => bx (by rw [← e])) (fun e => cx (by rw [← e]))
      ⟨fun e => ab (congrArg Prod.snd e).symm, Or.inl rfl⟩ ⟨fun e => ac (congrArg Prod.snd e).symm, Or.inl rfl⟩ ⟨fun e => bc (congrArg Prod.snd e).symm, Or.inl rfl⟩
    rw [e1, e2, e3] at r; rw [← r]; exact (sym fun j => v (i, j)).symm
  have C : ∀ j, (v (0, j) ^^ v (1, j) ^^ v (2, j)) = false := by
    intro j
    obtain ⟨a, b, c, ab, ac, bc, bx, cx, sym⟩ := order3 q0.1
    have r := P.col j a b c ab ac bc δ y
    obtain ⟨e1, e2, e3⟩ := hv (a, j) (b, j) (c, j) (fun e => bx (by rw [← e])) (fun e => cx (by rw [← e]))
      ⟨fun e => ab (congrArg Prod.fst e).symm, Or.inr rfl⟩ ⟨fun e => ac (congrArg Prod.fst e).symm, Or.inr rfl⟩ ⟨fun e => bc (congrArg Prod.fst e).symm, Or.inr rfl⟩
    rw [e1, e2, e3] at r; rw [← r]; exact (sym fun i => v (i, j)).symm
  exact no_list _ _ _ odd _ _ _ _ _ _ _ _ _ ⟨L 0, L 1, L 2, C 0, C 1, C 2⟩

/-! ### Three parted bodies.  Single questions (body, letter): false = X, true = Y.  Questions to different bodies fit. -/
abbrev Six := Fin 3 × Bool
def fit3 (p q : Six) : Prop := p.1 ≠ q.1
/-- the four tests after gentle comparison, results "agree": XXX = +, XYY = YXY = YYX = -; here with any three starting signs r, s, t that make the product odd -/
structure Tests (W : World X D Six) (w : Fin 4 → Bool) : Prop where
  right : ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c → ∀ l : Fin 3 → Bool, ∀ k, (k, l) ∈ [(0, fun _ => false), (1, fun i => i != 0), (2, fun i => i != 1), (3, fun i => i != 2)] →
    Right W (a, l a) (b, l b) (c, l c) (w k)
theorem no_six : ∀ x0 x1 x2 y0 y1 y2 w0 w1 w2 w3 : Bool, (w0 ^^ w1 ^^ w2 ^^ w3) = true →
  ¬((x0 ^^ x1 ^^ x2) = w0 ∧ (x0 ^^ y1 ^^ y2) = w1 ∧ (y0 ^^ x1 ^^ y2) = w2 ∧ (y0 ^^ y1 ^^ x2) = w3) := by decide
/-- **Every content that passes the four tests lacks at least two of the six single questions.** -/
theorem three_lack_two {W : World X D Six} (T : Through W fit3) (δ : D) {w : Fin 4 → Bool} (P : Tests W w)
    (odd : (w 0 ^^ w 1 ^^ w 2 ^^ w 3) = true) (y : X) (q0 : Six) : ¬ ∀ q, q ≠ q0 → After W q y := by
  intro h
  obtain ⟨v, hv⟩ := one_list T δ q0 y h
  have L : ∀ (l : Fin 3 → Bool) k, (k, l) ∈ [((0 : Fin 4), fun _ => false), (1, fun i => i != 0), (2, fun i => i != 1), (3, fun i => i != 2)] →
      (v (0, l 0) ^^ v (1, l 1) ^^ v (2, l 2)) = w k := by
    intro l k m
    obtain ⟨a, b, c, ab, ac, bc, bx, cx, sym⟩ := order3 q0.1
    have r := P.right a b c ab ac bc l k m δ y
    obtain ⟨e1, e2, e3⟩ := hv (a, l a) (b, l b) (c, l c) (fun e => bx (by rw [← e])) (fun e => cx (by rw [← e])) (fun e => ab e.symm) (fun e => ac e.symm) (fun e => bc e.symm)
    rw [e1, e2, e3] at r; rw [← r]; exact (sym fun i => v (i, l i)).symm
  have a := L _ 0 (.head _); have b := L _ 1 (.tail _ (.head _)); have c := L _ 2 (.tail _ (.tail _ (.head _))); have d := L _ 3 (.tail _ (.tail _ (.tail _ (.head _))))
  exact no_six _ _ _ _ _ _ _ _ _ _ odd ⟨a, b, c, d⟩

/-! ### The link.  Far questions A x, near questions B y; A fits with B. -/
inductive Far | A (x : Bool) | B (y : Bool) deriving DecidableEq
def fitAB : Far → Far → Prop | .A _, .B _ => True | .B _, .A _ => True | _, _ => False
def sg (b : Bool) : Int := if b then -1 else 1
theorem bell : ∀ a0 a1 b0 b1 : Bool, sg a0 * sg b0 + sg a0 * sg b1 + sg a1 * sg b0 - sg a1 * sg b1 ≤ 2 := by decide
/-- value of the contents y in the four tests: A asked first, then B -/
def value (W : World X D Far) (d : D) (y : X) : Int :=
  let r := fun x z => sg (W.ans (.A x) d y) * sg (W.ans (.B z) d (W.nx (.A x) d y))
  r false false + r false true + r true false - r true true
/-- **If both near answers have the standing of answers already read, the far question doesn't matter and the value is at most 2, whatever the law does at a distance.**
(`Through` beside the far contact is what silence gives: near answers that repeat must go on repeating when something is done far away.) -/
theorem settled_near {W : World X D Far} (T : Through W fitAB) (d : D) (y : X) (h : ∀ z, After W (.B z) y) : value W d y ≤ 2 := by
  obtain ⟨b0, h0⟩ := settled T (h false); obtain ⟨b1, h1⟩ := settled T (h true)
  have e0 : ∀ x, W.ans (.B false) d (W.nx (.A x) d y) = b0 := fun x => h0 [(.A x, d)] d (by simp [fitAB])
  have e1 : ∀ x, W.ans (.B true) d (W.nx (.A x) d y) = b1 := fun x => h1 [(.A x, d)] d (by simp [fitAB])
  simp only [value, e0, e1]; exact bell _ _ _ _
theorem sg_le (a b : Bool) : sg a * sg b ≤ 1 ∧ -1 ≤ sg a * sg b := by cases a <;> cases b <;> decide
theorem value_four (W : World X D Far) (d : D) (y : X) : value W d y ≤ 4 := by
  simp only [value]
  have a := sg_le (W.ans (.A false) d y) (W.ans (.B false) d (W.nx (.A false) d y)); have b := sg_le (W.ans (.A false) d y) (W.ans (.B true) d (W.nx (.A false) d y))
  have c := sg_le (W.ans (.A true) d y) (W.ans (.B false) d (W.nx (.A true) d y)); have e := sg_le (W.ans (.A true) d y) (W.ans (.B true) d (W.nx (.A true) d y))
  omega
/-- A preparation: runs (contents, digit).  Sum of values ≤ 2·(runs) + 2·(runs whose contents lack a near question). So their share is at least (S − 2)/2. -/
theorem share {W : World X D Far} (T : Through W fitAB) (lack : X → Nat) (hl : ∀ y, (∀ z, After W (.B z) y) ∨ lack y = 1) :
    ∀ r : List (X × D), (r.map fun p => value W p.2 p.1).sum ≤ 2 * (r.length : Int) + 2 * ((r.map fun p => lack p.1).sum : Nat) := by
  intro r; induction r with
  | nil => simp
  | cons p r ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rcases hl p.1 with h | h
    · have := settled_near T p.2 p.1 h; omega
    · have := value_four W p.2 p.1; omega

/-! ### A spread that a reading keeps -/
/-- w: how often each of the contents occurs; xs: all contents, ds: equally likely digits -/
def Kept [DecidableEq X] (W : World X D Q) (xs : List X) (ds : List D) (w : X → Nat) (q : Q) : Prop :=
  ∀ y, w y * ds.length = (xs.map fun x => (ds.map fun d => if W.nx q d x = y then w x else 0).sum).sum
theorem sum_pos : ∀ l : List Nat, 0 < l.sum → ∃ a ∈ l, 0 < a := by
  intro l; induction l with
  | nil => simp
  | cons a l ih =>
    intro h; rw [List.sum_cons] at h
    by_cases k : 0 < a
    · exact ⟨a, by simp, k⟩
    · obtain ⟨b, m, p⟩ := ih (by omega); exact ⟨b, by simp [m], p⟩
theorem kept_after [DecidableEq X] {W : World X D Q} {xs : List X} {ds : List D} {w : X → Nat} {q : Q}
    (k : Kept W xs ds w q) (ne : 0 < ds.length) {y : X} (p : 0 < w y) : After W q y := by
  have h : 0 < (xs.map fun x => (ds.map fun d => if W.nx q d x = y then w x else 0).sum).sum := by rw [← k y]; exact Nat.mul_pos p ne
  obtain ⟨a, m, pa⟩ := sum_pos _ h
  obtain ⟨x, _, rfl⟩ := List.mem_map.1 m
  obtain ⟨b, m, pb⟩ := sum_pos _ pa
  obtain ⟨d, _, rfl⟩ := List.mem_map.1 m
  by_cases e : W.nx q d x = y
  · exact ⟨x, d, e⟩
  · simp [e] at pb
/-- **No spread of contents is kept by all nine comparisons (not even by eight) if the sign is odd.** -/
theorem odd_no_equilibrium [DecidableEq X] {W : World X D Nine} (T : Through W fit9) (δ : D) {t : Fin 3 → Bool} (P : Products W t)
    (odd : (t 0 ^^ t 1 ^^ t 2) = true) {xs : List X} {ds : List D} (ne : 0 < ds.length) {w : X → Nat} (q0 : Nine)
    (k : ∀ q, q ≠ q0 → Kept W xs ds w q) : ∀ y, w y = 0 := by
  intro y; apply Classical.byContradiction; intro h
  exact odd_lacks_two T δ P odd y q0 fun q n => kept_after (k q n) ne (by omega)
/-- **A spread kept by the two near contacts: value at most 2 for all its contents, hence for every preparation sorted out of it.** -/
theorem equilibrium_two [DecidableEq X] {W : World X D Far} (T : Through W fitAB) {xs : List X} {ds : List D} (ne : 0 < ds.length) {w : X → Nat}
    (k : ∀ z, Kept W xs ds w (.B z)) (d : D) (y : X) (p : 0 < w y) : value W d y ≤ 2 :=
  settled_near T d y fun z => kept_after (k z) ne p
/-- **A spread kept by the comparison q gives the sum rule in every run.** g y: product of the two single answers if they are read now; `conf`: readings after q bear it out.
Then for all contents of the spread the comparison shows exactly that product, and doesn't change it. No gentleness is assumed. -/
theorem kept_gives_rule [DecidableEq X] {W : World X D Q} (T : Through W fits) {xs : List X} {ds : List D} (ne : 0 < ds.length) {w : X → Nat} {q : Q}
    (k : Kept W xs ds w q) (g : X → Bool) (conf : ∀ x d, g (W.nx q d x) = W.ans q d x) (y : X) (p : 0 < w y) (d : D) : W.ans q d y = g y ∧ g (W.nx q d y) = g y := by
  obtain ⟨x, e, rfl⟩ := kept_after k ne p
  have r := T x q e [] d (by simp)
  have r' : W.ans q d (W.nx q e x) = W.ans q e x := r
  exact ⟨by rw [r', conf], by rw [conf, r', conf]⟩
/-- CX: the three-body statement for ONE content y that passes the tests (C2's version asks that *all* contents of the world pass). -/
theorem three_lack_two_local {W : World X D Six} (T : Through W fit3) (δ : D) {w : Fin 4 → Bool} (y : X)
    (P : ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c → ∀ l : Fin 3 → Bool, ∀ k, (k, l) ∈ [((0 : Fin 4), fun _ => false), (1, fun i => i != 0), (2, fun i => i != 1), (3, fun i => i != 2)] →
      (W.ans (a, l a) δ y ^^ W.ans (b, l b) δ (W.nx (a, l a) δ y) ^^ W.ans (c, l c) δ (W.nx (b, l b) δ (W.nx (a, l a) δ y))) = w k)
    (odd : (w 0 ^^ w 1 ^^ w 2 ^^ w 3) = true) (q0 : Six) : ¬ ∀ q, q ≠ q0 → After W q y := by
  intro h
  obtain ⟨v, hv⟩ := one_list T δ q0 y h
  have L : ∀ (l : Fin 3 → Bool) k, (k, l) ∈ [((0 : Fin 4), fun _ => false), (1, fun i => i != 0), (2, fun i => i != 1), (3, fun i => i != 2)] →
      (v (0, l 0) ^^ v (1, l 1) ^^ v (2, l 2)) = w k := by
    intro l k m
    obtain ⟨a, b, c, ab, ac, bc, bx, cx, sym⟩ := order3 q0.1
    have r := P a b c ab ac bc l k m
    obtain ⟨e1, e2, e3⟩ := hv (a, l a) (b, l b) (c, l c) (fun e => bx (by rw [← e])) (fun e => cx (by rw [← e])) (fun e => ab e.symm) (fun e => ac e.symm) (fun e => bc e.symm)
    rw [e1, e2, e3] at r; rw [← r]; exact (sym fun i => v (i, l i)).symm
  have a := L _ 0 (.head _); have b := L _ 1 (.tail _ (.head _)); have c := L _ 2 (.tail _ (.tail _ (.head _))); have d := L _ 3 (.tail _ (.tail _ (.tail _ (.head _))))
  exact no_six _ _ _ _ _ _ _ _ _ _ odd ⟨a, b, c, d⟩
/-- CX: kept_gives_rule without the silent premise that the product of the single answers is a function of the contents: g may use fresh digits. -/
theorem kept_gives_rule_digits {E : Type} [DecidableEq X] {W : World X D Q} {fits : Q → Q → Prop} (T : Through W fits) {xs : List X} {ds : List D} (ne : 0 < ds.length) {w : X → Nat} {q : Q}
    (k : Kept W xs ds w q) (g : E → X → Bool) (conf : ∀ u x d, g u (W.nx q d x) = W.ans q d x) (y : X) (p : 0 < w y) (d : D) (u u' : E) : W.ans q d y = g u y ∧ g u' (W.nx q d y) = g u y := by
  obtain ⟨x, e, rfl⟩ := kept_after k ne p
  have r : W.ans q d (W.nx q e x) = W.ans q e x := T x q e [] d (by simp)
  exact ⟨by rw [r, conf], by rw [conf, r, conf]⟩
#print axioms three_lack_two_local
#print axioms kept_gives_rule_digits
end Squeeze
