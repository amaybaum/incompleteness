import Separation

/- Equal single-coordinate marginals leave exactly one potentially visible
   contrast in a binary table. Its vanishing on response rows is an
   algebraic property. A lottery interpretation needs positivity. -/
open Lean.Grind Std Exclusion FiniteRun Separation
open AddCommGroup AddCommMonoid OrderedRing
namespace BinaryChannel
abbrev Bit := Fin 2
abbrev Cell := Bit × Bit
theorem bits : ∀ b : Bit, b = 0 ∨ b = 1 := by decide
def grid : Space Cell where
  pts := [(0,0),(0,1),(1,0),(1,1)]
  nd := by decide
  full := by
    rintro ⟨x,y⟩
    rcases bits x with rfl|rfl <;> rcases bits y with rfl|rfl <;> decide

variable {R Y I : Type}
section Algebra
variable [CommRing R]

def matched (u v : Cell → R) : Prop :=
  (∀ a, u (a,0) + u (a,1) = v (a,0) + v (a,1)) ∧
  (∀ b, u (0,b) + u (1,b) = v (0,b) + v (1,b))

def balanced (e : Cell → R) : Prop := e (0,0) + e (1,1) = e (0,1) + e (1,0)

theorem gap_factor (u v e : Cell → R) (h : matched u v) :
    ip grid u e - ip grid v e =
      (u (0,0) - v (0,0)) * ((e (0,0) + e (1,1)) - (e (0,1) + e (1,0))) := by
  have a := h.1 0
  have b := h.1 1
  have c := h.2 0
  simp only [ip,grid,tot]
  grind

theorem amplitude (u v : Cell → R) (h : matched u v) (diff : u ≠ v) :
    u (0,0) - v (0,0) ≠ 0 := by
  intro e
  have a := h.1 0
  have b := h.1 1
  have c := h.2 0
  apply diff
  funext ⟨x,y⟩
  rcases bits x with rfl|rfl <;> rcases bits y with rfl|rfl <;> grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem cancel_zero {a b : R} (ha : a ≠ 0) (eq : a * b = 0) : b = 0 := by
  apply Classical.byContradiction
  intro hb
  have hp := mul_pos (sq_pos ha) (sq_pos hb)
  rw [Semiring.pow_two,Semiring.pow_two] at hp
  have e : a * a * (b * b) = a * b * (a * b) := by grind
  rw [e, eq, Semiring.zero_mul] at hp
  exact Std.lt_irrefl hp

theorem row_test (u v e : Cell → R) (h : matched u v) (diff : u ≠ v) :
    ip grid u e = ip grid v e ↔ balanced e := by
  rw [← sub_eq_zero_iff, gap_factor _ _ _ h]
  constructor
  · intro eq
    exact sub_eq_zero_iff.mp (cancel_zero (amplitude _ _ h diff) eq)
  · intro eq
    unfold balanced at eq
    rw [eq, sub_self, Semiring.mul_zero]

theorem binary_test [DecidableEq Y] (M : Menu I Cell Y R) (u v : Cell → R)
    (h : matched u v) (diff : u ≠ v) :
    indistinguishable M (table grid u) (table grid v) ↔
      ∀ i, M.allowed i → ∀ y, balanced (row M i y) := by
  constructor
  · exact fun eq i hi y => (row_test _ _ _ h diff).mp (eq i hi y)
  · exact fun eq i hi y => (row_test _ _ _ h diff).mpr (eq i hi y)

def probability (t : Space Y) (g : Y → R) : Prop :=
  (∀ y, 0 ≤ g y) ∧ tot t.pts g = 1

def stochastic (t : Space Y) (K : Cell → Y → R) : Prop :=
  ∀ z, probability t (K z)

/-- A choice independent of the input. The two coordinate channels and
    the constant channel return whole transcripts. -/
def lottery (t : Space Y) (K : Cell → Y → R) : Prop :=
  ∃ (a b c : R) (A B : Bit → Y → R) (C : Y → R),
    0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ a + b + c = 1 ∧
    (∀ x, probability t (A x)) ∧ (∀ y, probability t (B y)) ∧ probability t C ∧
    ∀ x y w, K (x,y) w = a * A x w + b * B y w + c * C w

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem lottery_balanced (t : Space Y) (K : Cell → Y → R) (h : lottery t K) :
    ∀ w, balanced (fun z => K z w) := by
  obtain ⟨a,b,c,A,B,C,_,_,_,_,_,_,_,e⟩ := h
  intro w
  unfold balanced
  simp only [e]
  grind

theorem positive_total (l : List Y) (g : Y → R) (h : ∀ y, 0 ≤ g y) :
    0 ≤ tot l g := by
  induction l with
  | nil => exact Std.le_refl _
  | cons a l ih =>
    have := h a
    rw [tot]
    grind

theorem zero_total (t : Space Y) (g : Y → R) (h : ∀ y, 0 ≤ g y)
    (hz : tot t.pts g = 0) : ∀ y, g y = 0 := by
  have aux (l : List Y) (e : tot l g = 0) : ∀ y ∈ l, g y = 0 := by
    induction l with
    | nil => simp
    | cons a l ih =>
      have := h a
      have := positive_total l g h
      rw [tot] at e
      intro y hy
      rcases List.mem_cons.mp hy with rfl|hy
      · grind
      · exact ih (by grind) y hy
  exact fun y => aux _ hz _ (t.full y)

variable [DecidableLE R]

def wing (a b : R) (x : Bit) : R :=
  if x = 0 then (if b ≤ a then a - b else 0) else (if a ≤ b then b - a else 0)

def across (K : Cell → Y → R) (x : Bit) (w : Y) : R :=
  wing (K (0,0) w) (K (1,0) w) x

def down (K : Cell → Y → R) (y : Bit) (w : Y) : R :=
  wing (K (0,0) w) (K (0,1) w) y

def fixedPart (K : Cell → Y → R) (w : Y) : R :=
  K (0,0) w - across K 0 w - down K 0 w

theorem wing_nn (a b : R) (x : Bit) : 0 ≤ wing a b x := by
  unfold wing
  split <;> split <;> grind

theorem wing_diff (a b : R) : wing a b 1 - wing a b 0 = b - a := by
  unfold wing
  rw [if_neg (by decide : (1:Bit) ≠ 0),if_pos rfl]
  split <;> split <;> grind

theorem fixed_nn (t : Space Y) (K : Cell → Y → R) (p : stochastic t K)
    (e : ∀ w, balanced (fun z => K z w)) (w : Y) : 0 ≤ fixedPart K w := by
  have a := (p (0,0)).1 w
  have b := (p (0,1)).1 w
  have c := (p (1,0)).1 w
  have d := (p (1,1)).1 w
  have h := e w
  unfold balanced at h
  unfold fixedPart across down wing
  simp only [if_pos]
  split <;> split <;> grind

omit [DecidableLE R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem add_parts_of_difference (a b c d s u t v : R)
    (eq : a+d=b+c) (ex : u-s=c-a) (ey : v-t=b-a) :
    a = s+t+(a-s-t) ∧ b = s+v+(a-s-t) ∧ c = u+t+(a-s-t) ∧ d = u+v+(a-s-t) := by
  grind

theorem add_parts (K : Cell → Y → R) (e : ∀ w, balanced (fun z => K z w)) (x y : Bit) (w : Y) :
    K (x,y) w = across K x w + down K y w + fixedPart K w := by
  have h := add_parts_of_difference _ _ _ _ _ _ _ _ (e w)
    (wing_diff (K (0,0) w) (K (1,0) w)) (wing_diff (K (0,0) w) (K (0,1) w))
  rcases bits x with rfl|rfl <;> rcases bits y with rfl|rfl
  · exact h.1
  · exact h.2.1
  · exact h.2.2.1
  · exact h.2.2.2

theorem parts_mass (t : Space Y) (K : Cell → Y → R) (p : stochastic t K)
    (e : ∀ w, balanced (fun z => K z w)) (x y : Bit) :
    tot t.pts (across K x) + tot t.pts (down K y) + tot t.pts (fixedPart K) = 1 := by
  rw [← Exclusion.split, ← Exclusion.split, ← (p (x,y)).2]
  exact congrArg (tot t.pts) (funext fun w => (add_parts K e x y w).symm)
end Algebra

section Mixtures
variable [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- A zero-weight part can be assigned any already available probability
    table. The choice does not affect any transcript weight. -/
theorem normalise_part (t : Space Y) (g q : Y → R) (h : ∀ w, 0 ≤ g w)
    (fallback : probability t q) :
    ∃ f, probability t f ∧ ∀ w, tot t.pts g * f w = g w := by
  by_cases z : tot t.pts g = 0
  · exact ⟨q, fallback, fun w => by rw [z, Semiring.zero_mul, zero_total t g h z w]⟩
  let f (w : Y) := g w / tot t.pts g
  have e (w : Y) : tot t.pts g * f w = g w := by
    rw [CommSemiring.mul_comm]
    exact Field.div_mul_cancel z
  refine ⟨f, ⟨?_,?_⟩, e⟩
  · intro w
    have hp := Std.lt_of_le_of_ne (positive_total t.pts g h) (Ne.symm z)
    by_cases neg : f w < 0
    · have := mul_lt_mul_of_pos_left neg hp
      rw [e, Semiring.mul_zero] at this
      have := h w
      grind
    · grind
  · apply sub_eq_zero_iff.mp
    apply cancel_zero z
    rw [msub, ← scale, Semiring.mul_one]
    simp only [e, sub_self]

variable [DecidableLE R]

theorem decompose (t : Space Y) (K : Cell → Y → R) (p : stochastic t K)
    (e : ∀ w, balanced (fun z => K z w)) : lottery t K := by
  have left x := normalise_part t (across K x) _ (fun _ => wing_nn _ _ _) (p (0,0))
  have right y := normalise_part t (down K y) _ (fun _ => wing_nn _ _ _) (p (0,0))
  obtain ⟨C, cprob, cpart⟩ := normalise_part t _ _ (fixed_nn t K p e) (p (0,0))
  let A x := Classical.choose (left x)
  let B y := Classical.choose (right y)
  have ax (x : Bit) : tot t.pts (across K 0) = tot t.pts (across K x) := by
    have := parts_mass t K p e x 0
    have := parts_mass t K p e 0 0
    grind
  have by' (y : Bit) : tot t.pts (down K 0) = tot t.pts (down K y) := by
    have := parts_mass t K p e 0 y
    have := parts_mass t K p e 0 0
    grind
  refine ⟨_,_,_, A, B, C,
    positive_total _ (across K 0) (fun _ => wing_nn _ _ _),
    positive_total _ (down K 0) (fun _ => wing_nn _ _ _),
    positive_total _ _ (fixed_nn t K p e), parts_mass t K p e 0 0,
    fun x => (Classical.choose_spec (left x)).1,
    fun y => (Classical.choose_spec (right y)).1, cprob, ?_⟩
  intro x y w
  rw [ax x, by' y, cpart, (Classical.choose_spec (left x)).2 w,
    (Classical.choose_spec (right y)).2 w]
  exact add_parts K e x y w

theorem lottery_test [DecidableEq Y] (t : Space Y) (M : Menu I Cell Y R)
    (p : ∀ i, M.allowed i → stochastic t (fun z => point (M.kernel i z)))
    (u v : Cell → R) (h : matched u v) (diff : u ≠ v) :
    indistinguishable M (table grid u) (table grid v) ↔
      ∀ i, M.allowed i → lottery t (fun z => point (M.kernel i z)) := by
  rw [binary_test M u v h diff]
  exact ⟨fun e i hi => decompose t _ (p i hi) (e i hi),
    fun e i hi => lottery_balanced t _ (e i hi)⟩

end Mixtures
end BinaryChannel
