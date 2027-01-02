/-! One common functional for all four choices of settings. Core Lean.
Any symmetric additive D with the right weights: exactly "no signals". Diagonal and not negative: exactly
"ordinary memory carried by the two parts". -/
set_option linter.unusedSectionVars false
namespace E1C
open Lean.Grind
variable {R : Type _} [CommRing R]
/-- a history: answers a0, a1, b0, b1 to all four questions -/
abbrev H := Bool × Bool × Bool × Bool
def ans1 (x : Bool) (h : H) : Bool := if x then h.2.1 else h.1
def ans2 (y : Bool) (h : H) : Bool := if y then h.2.2.2 else h.2.2.1
abbrev Ev := H → Bool
def cell (x y a b : Bool) : Ev := fun h => ans1 x h == a && ans2 y h == b
def or' (A B : Ev) : Ev := fun h => A h || B h
def apart (A B : Ev) : Prop := ∀ h, (A h && B h) = false
abbrev Table (R) := Bool → Bool → Bool → Bool → R

/-- one common functional: symmetric, additive, right weights in all four contexts, no interference
between different recorded answers of one context -/
structure Common (P : Table R) (D : Ev → Ev → R) : Prop where
  symm : ∀ A B, D A B = D B A
  add : ∀ A B C, apart A B → D (or' A B) C = D A C + D B C
  weight : ∀ x y a b, D (cell x y a b) (cell x y a b) = P x y a b
  recorded : ∀ x y a b a' b', (a, b) ≠ (a', b') → D (cell x y a b) (cell x y a' b') = 0

def sgn (a : Bool) : R := if a then 1 else -1
def all : List H := [(true,true,true,true),(true,true,true,false),(true,true,false,true),(true,true,false,false),
 (true,false,true,true),(true,false,true,false),(true,false,false,true),(true,false,false,false),
 (false,true,true,true),(false,true,true,false),(false,true,false,true),(false,true,false,false),
 (false,false,true,true),(false,false,true,false),(false,false,false,true),(false,false,false,false)]
def av1 (P : Table R) (x : Bool) : R :=
  P x false true true + P x false true false - P x false false true - P x false false false
def av2 (P : Table R) (y : Bool) : R :=
  P false y true true + P false y false true - P false y true false - P false y false false
def av (P : Table R) (x y : Bool) : R :=
  P x y true true + P x y false false - P x y true false - P x y false true
/-- a signed weight for each history; u stands for 1/16 -/
def q (u : R) (P : Table R) (h : H) : R :=
  u * (1 + sgn h.1 * av1 P false + sgn h.2.1 * av1 P true + sgn h.2.2.1 * av2 P false + sgn h.2.2.2 * av2 P true
   + sgn h.1 * sgn h.2.2.1 * av P false false + sgn h.1 * sgn h.2.2.2 * av P false true
   + sgn h.2.1 * sgn h.2.2.1 * av P true false + sgn h.2.1 * sgn h.2.2.2 * av P true true)
def sumOn (g : H → R) (A : Ev) : List H → R | [] => 0 | h :: l => (if A h then g h else 0) + sumOn g A l
/-- the functional with a weight g on single histories and nothing off the diagonal -/
def diag (g : H → R) (A B : Ev) : R := sumOn g (fun h => A h && B h) all

theorem sumOn_or (g : H → R) (A B : Ev) (h : apart A B) (l : List H) :
    sumOn g (or' A B) l = sumOn g A l + sumOn g B l := by
  induction l with
  | nil => simp only [sumOn]; grind
  | cons k l ih =>
    have := h k
    simp only [sumOn, ih, or']
    by_cases hA : A k = true <;> by_cases hB : B k = true <;> simp_all <;> grind
theorem sumOn_none (g : H → R) (l : List H) : sumOn g (fun _ => false) l = 0 := by
  induction l with | nil => rfl | cons k l ih => simp only [sumOn, ih]; simp; grind

theorem diag_common (P : Table R) (g : H → R) (w : ∀ x y a b, sumOn g (cell x y a b) all = P x y a b) :
    Common P (diag g) where
  symm A B := by unfold diag; congr 1; funext k; exact Bool.and_comm _ _
  add A B C hab := by
    unfold diag
    rw [← sumOn_or _ _ _ (by intro k; have := hab k; cases hA : A k <;> cases hB : B k <;> simp_all)]
    congr 1; funext k; simp only [or']; cases A k <;> cases B k <;> cases C k <;> rfl
  weight x y a b := by rw [← w]; unfold diag; congr 1; funext k; simp
  recorded x y a b a' b' hne := by
    unfold diag
    rw [show (fun h => cell x y a b h && cell x y a' b' h) = (fun _ => false) from ?_, sumOn_none]
    funext k; simp only [cell]
    cases ans1 x k <;> cases ans2 y k <;> cases a <;> cases b <;> cases a' <;> cases b' <;> simp_all

structure NoSignal (P : Table R) : Prop where
  one : ∀ x y, P x y true true + P x y true false + P x y false true + P x y false false = 1
  left : ∀ x a, P x true a true + P x true a false = P x false a true + P x false a false
  right : ∀ y b, P true y true b + P true y false b = P false y true b + P false y false b

/-- Every table without signals has a common functional. Nothing about the strength of agreement is used. -/
theorem always (u : R) (hu : 16 * u = 1) (P : Table R) (h : NoSignal P) : Common P (diag (q u P)) := by
  apply diag_common
  intro x y a b
  have o := h.one x y; have l := h.left x true; have l' := h.left x false
  have r := h.right y true; have r' := h.right y false
  cases x <;> cases y <;> cases a <;> cases b <;>
    simp [sumOn, all, cell, ans1, ans2, q, sgn, av1, av2, av] <;> grind

/-- Conversely a common functional forbids signals (here: from the second side to the first). -/
theorem only (P : Table R) (D) (c : Common P D) (x a : Bool) :
    P x true a true + P x true a false = P x false a true + P x false a false := by
  have key : ∀ y, D (fun h => ans1 x h == a) (fun h => ans1 x h == a) = P x y a true + P x y a false := by
    intro y
    have e : (fun h => ans1 x h == a) = or' (cell x y a true) (cell x y a false) := by
      funext h; simp only [or', cell]; cases ans1 x h <;> cases a <;> cases ans2 y h <;> rfl
    have ap : apart (cell x y a true) (cell x y a false) := by
      intro h; simp only [cell]; cases ans1 x h <;> cases a <;> cases ans2 y h <;> rfl
    have z := c.recorded x y a true a false (by simp)
    have z' := c.symm (cell x y a false) (cell x y a true)
    rw [e, c.add _ _ _ ap, c.symm (cell x y a true), c.symm (cell x y a false), c.add _ _ _ ap, c.add _ _ _ ap,
      c.weight, c.weight, z', z]; grind
  rw [← key true, ← key false]

/-- the box with S = 4 (v = 1/2) -/
def box (v : R) : Table R := fun x y a b => if (a == b) == !(x && y) then v else 0
def S (P : Table R) : R := av P false false + av P false true + av P true false - av P true true
theorem box_has_one (u v : R) (hu : 16*u = 1) (hv : 2*v = 1) :
    Common (box v) (diag (q u (box v))) ∧ S (box v) = 4 := by
  refine ⟨always u hu _ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro x y; cases x <;> cases y <;> simp [box] <;> grind
  · intro x y; cases x <;> cases y <;> simp [box] <;> grind
  · intro x y; cases x <;> cases y <;> simp [box] <;> grind
  · simp [box, av, S]; grind

/-! ### Ordinary memory -/
section order
variable [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
/-- contents of the couple at the cut: how often, and for each part the chance of "true" for each of its questions -/
structure Mem (R) where (p : R) (α : Bool → R) (β : Bool → R)
def ch (c : R) (a : Bool) : R := if a then c else 1 - c
def own (x y a b : Bool) : List (Mem R) → R
  | [] => 0 | m :: l => m.p * (ch (m.α x) a * ch (m.β y) b) + own x y a b l
def OwnMemory (P : Table R) : Prop := ∃ l : List (Mem R),
  (∀ m ∈ l, 0 ≤ m.p ∧ (∀ x, 0 ≤ m.α x ∧ m.α x ≤ 1) ∧ (∀ y, 0 ≤ m.β y ∧ m.β y ≤ 1)) ∧
  ∀ x y a b, P x y a b = own x y a b l
def weigh (h : H) : List (Mem R) → R
  | [] => 0
  | m :: l => m.p * (ch (m.α false) h.1 * ch (m.α true) h.2.1 * ch (m.β false) h.2.2.1 * ch (m.β true) h.2.2.2) + weigh h l

theorem ch_pos (c : R) (h : 0 ≤ c ∧ c ≤ 1) (a : Bool) : 0 ≤ ch c a := by cases a <;> simp [ch] <;> grind
theorem weigh_pos (h : H) (l : List (Mem R))
    (hl : ∀ m ∈ l, 0 ≤ m.p ∧ (∀ x, 0 ≤ m.α x ∧ m.α x ≤ 1) ∧ (∀ y, 0 ≤ m.β y ∧ m.β y ≤ 1)) : 0 ≤ weigh h l := by
  induction l with
  | nil => simp only [weigh]; grind
  | cons m l ih =>
    have i := ih (fun k hk => hl k (List.mem_cons_of_mem _ hk))
    obtain ⟨p, hα, hβ⟩ := hl m List.mem_cons_self
    have := OrderedRing.mul_nonneg p (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (OrderedRing.mul_nonneg
      (ch_pos _ (hα false) h.1) (ch_pos _ (hα true) h.2.1)) (ch_pos _ (hβ false) h.2.2.1)) (ch_pos _ (hβ true) h.2.2.2))
    simp only [weigh]; grind
theorem sumOn_add (f g : H → R) (A : Ev) (l : List H) : sumOn (fun h => f h + g h) A l = sumOn f A l + sumOn g A l := by
  induction l with
  | nil => simp only [sumOn]; grind
  | cons k l ih => simp only [sumOn, ih]; cases A k <;> simp <;> grind
theorem weigh_cell (x y a b : Bool) (l : List (Mem R)) : sumOn (fun h => weigh h l) (cell x y a b) all = own x y a b l := by
  induction l with
  | nil => simp only [weigh, own]; cases x <;> cases y <;> cases a <;> cases b <;> simp [sumOn, all, cell, ans1, ans2] <;> grind
  | cons m l ih =>
    simp only [weigh, own, sumOn_add, ih]; congr 1
    cases x <;> cases y <;> cases a <;> cases b <;> simp [sumOn, all, cell, ans1, ans2, ch] <;> grind

/-- The process through the cut is explained by ordinary memory in the two parts (of any kind, with chance)
exactly if the common functional can be chosen diagonal and not negative. -/
theorem memory_iff (P : Table R) : OwnMemory P ↔ ∃ g : H → R, (∀ h, 0 ≤ g h) ∧ Common P (diag g) := by
  constructor
  · rintro ⟨l, hl, e⟩
    exact ⟨fun h => weigh h l, fun h => weigh_pos h l hl, diag_common P _ (fun x y a b => by rw [weigh_cell, e])⟩
  · rintro ⟨g, pos, c⟩
    have ww : ∀ x y a b, sumOn g (cell x y a b) all = P x y a b := by
      intro x y a b; rw [← c.weight]; unfold diag; congr 1; funext k; simp
    let one : Bool → R := fun a => if a then 1 else 0
    refine ⟨all.map (fun h => ⟨g h, fun x => one (ans1 x h), fun y => one (ans2 y h)⟩), ?_, ?_⟩
    · intro m hm
      obtain ⟨h, _, rfl⟩ := List.mem_map.mp hm
      have o1 := OrderedRing.zero_lt_one (R := R)
      refine ⟨pos h, fun x => ?_, fun y => ?_⟩
      · show 0 ≤ one (ans1 x h) ∧ one (ans1 x h) ≤ 1
        cases ans1 x h <;> simp [one] <;> grind
      · show 0 ≤ one (ans2 y h) ∧ one (ans2 y h) ≤ 1
        cases ans2 y h <;> simp [one] <;> grind
    · intro x y a b
      rw [← ww]
      cases x <;> cases y <;> cases a <;> cases b <;> simp [own, all, sumOn, cell, ans1, ans2, ch, one] <;> grind
/-- … and then S is at most 2. -/
theorem memory_two (P : Table R) (one : P false false true true + P false false true false + P false false false true
      + P false false false false = 1) (h : OwnMemory P) : S P ≤ 2 := by
  obtain ⟨g, pos, c⟩ := (memory_iff P).mp h
  have ww : ∀ x y a b, P x y a b = sumOn g (cell x y a b) all := by
    intro x y a b; rw [← c.weight]; unfold diag; congr 1; funext k; simp
  have p := fun a b c d => pos (a, b, c, d)
  simp only [S, av, ww] at one ⊢
  simp [sumOn, all, cell, ans1, ans2] at one ⊢
  have := p true true true true; have := p true true true false; have := p true true false true
  have := p true true false false; have := p true false true true; have := p true false true false
  have := p true false false true; have := p true false false false; have := p false true true true
  have := p false true true false; have := p false true false true; have := p false true false false
  have := p false false true true; have := p false false true false; have := p false false false true
  have := p false false false false
  grind
end order
end E1C
#print axioms E1C.always
#print axioms E1C.only
#print axioms E1C.box_has_one
#print axioms E1C.memory_iff
#print axioms E1C.memory_two
