import Mathlib.Tactic.Common
import Mathlib.Tactic.IntervalCases
import Mathlib.Data.Nat.Bitwise
import Mathlib.Data.List.Basic
set_option maxRecDepth 100000

/-! # Copies that send a question to a question
Two cells, separate questions fix the state (regime L). PICTURE: a question AFTER the act is written by a question BEFORE it, up to a sign.
Numbers of the 15 questions: x1 p1 y1 = 0 1 2, x2 p2 y2 = 3 4 5, products (k1)(l2) = 6 + 3k + l (k, l = 0 1 2 for x p y).
A signed question is 2 * number + (1 if reversed). Line m = 0..8: the question k = m/3 at cell 1 and l = m%3 at cell 2, with their product. -/
namespace Signed

/-! ## Chances -/
/-- lines that contain a question, as bits -/
def nb (q : ℕ) : ℕ := [7, 56, 448, 73, 146, 292, 1, 2, 4, 8, 16, 32, 64, 128, 256].getD q 0
theorem nb_ok : ∀ q < 15, ∀ m < 9, (nb q).testBit m = (q == m / 3 || q == 3 + m % 3 || q == 6 + m) := by decide +kernel
/-- three signed questions asked together (two and their product) give no negative chance at any start with one definite question per cell -/
def fair (a b c : ℕ) : Bool :=
  let A := nb (a / 2); let B := nb (b / 2); let C := nb (c / 2); let all := A &&& B &&& C
  ((A &&& B) ||| (A &&& C) ||| (B &&& C)) == all && (all == 0 || (a + b + c) % 2 == 0)
/-- the same for one line -/
def loc (x y z e : Bool) : Bool := ((x && y || x && z || y && z) == (x && y && z)) && (!(x && y && z) || e)
theorem fair_iff (a b c : ℕ) : fair a b c = true ↔ ∀ m, loc ((nb (a / 2)).testBit m) ((nb (b / 2)).testBit m) ((nb (c / 2)).testBit m) ((a + b + c) % 2 == 0) = true := by
  simp only [fair, loc, Bool.and_eq_true, beq_iff_eq, Bool.or_eq_true]
  constructor
  · rintro ⟨h1, h2⟩ m
    have k := congrArg (fun n => Nat.testBit n m) h1
    simp only [Nat.testBit_or, Nat.testBit_and] at k
    refine ⟨k, ?_⟩
    rcases h2 with h2 | h2
    · left; have := congrArg (fun n => Nat.testBit n m) h2
      simp only [Nat.testBit_and, Nat.zero_testBit] at this; simp only [this, Bool.not_false]
    · exact Or.inr h2
  · intro h
    refine ⟨Nat.eq_of_testBit_eq fun m => ?_, ?_⟩
    · simp only [Nat.testBit_or, Nat.testBit_and]; exact (h m).1
    · by_cases e : (a + b + c) % 2 = 0
      · exact Or.inr e
      · left; refine Nat.eq_of_testBit_eq fun m => ?_
        have := (h m).2.resolve_right e
        simp only [Nat.testBit_and, Nat.zero_testBit]; simpa only [Bool.not_eq_true'] using this
def pm : List ℤ := [1, -1]
def sg (b : Bool) : ℤ := if b then -1 else 1
/-- value of a question at the start "k has answer s0, l has answer t0": 0 not fixed, 1 = k, 2 = l, 3 = their product -/
def vl (s0 t0 : ℤ) (k : Fin 4) : ℤ := if k = 0 then 0 else if k = 1 then s0 else if k = 2 then t0 else s0 * t0
/-! ## Acts -/
/-- an act given by the list of images of the 15 questions; 31 = unknown -/
def ap (l : List ℕ) (a : ℕ) : ℕ := if a = 31 then 31 else if l.getD (a / 2) 31 = 31 then 31 else l.getD (a / 2) 31 ^^^ (a % 2)
/-- turn of cell 1: x and p change places; `r`: does it reverse y? -/
def turn1 (r : Bool) : List ℕ := if r then [2,0,5,6,8,10,18,20,22,12,14,16,25,27,29] else [2,0,4,6,8,10,18,20,22,12,14,16,24,26,28]
def turn2 (r : Bool) : List ℕ := if r then [0,2,4,8,6,11,14,12,17,20,18,23,26,24,29] else [0,2,4,8,6,10,14,12,16,20,18,22,26,24,28]
/-- the two cells change places -/
def sw : List ℕ := [6,8,10,0,2,4,12,18,24,14,20,26,16,22,28]
/-- 0, 1: turns; 2: the copy; 3: the copy with the cells exchanged -/
def act (r : Bool) (l : List ℕ) (h a : ℕ) : ℕ :=
  if h = 0 then ap (turn1 r) a else if h = 1 then ap (turn2 r) a else if h = 2 then ap l a else ap sw (ap l (ap sw a))
def run (r : Bool) (l : List ℕ) (w : List ℕ) (a : ℕ) : ℕ := w.foldl (fun a h => act r l h a) a
/-- **the demand**: after every word of acts (numbers below `B`: 3 = turns and copy, 4 = also the copy the other way) no chance is negative -/
def Good (r : Bool) (B : ℕ) (l : List ℕ) : Prop := ∀ w : List ℕ, (∀ h ∈ w, h < B) → ∀ m < 9,
  fair (run r l w (2 * (m / 3))) (run r l w (2 * (3 + m % 3))) (run r l w (2 * (6 + m))) = true
/-- a reversible act: 15 signed questions, no two the same -/
structure Act (l : List ℕ) : Prop where
  len : l.length = 15
  lt : ∀ q < 15, l.getD q 31 < 30
  inj : ∀ i < 15, ∀ j < 15, i ≠ j → l.getD i 31 / 2 ≠ l.getD j 31 / 2

/-! ## A checked search -/
def Agree (P l : List ℕ) : Prop := ∀ q, P.getD q 31 = 31 ∨ P.getD q 31 = l.getD q 31
theorem ap_agree {P l : List ℕ} (h : Agree P l) {a b : ℕ} (e : a = 31 ∨ a = b) : ap P a = 31 ∨ ap P a = ap l b := by
  rcases e with rfl | rfl
  · left; simp [ap]
  · unfold ap; rcases h (a / 2) with k | k
    · left; rw [if_pos k]; split_ifs <;> rfl
    · right; rw [k]
theorem run_agree {r : Bool} {P l : List ℕ} (h : Agree P l) (w : List ℕ) : ∀ {a b : ℕ}, (a = 31 ∨ a = b) → run r P w a = 31 ∨ run r P w a = run r l w b := by
  induction w with
  | nil => intro a b e; exact e
  | cons g w ih =>
    intro a b e; refine ih ?_
    have s : ∀ t, Agree t t := fun t q => Or.inr rfl
    show act r P g a = 31 ∨ act r P g a = act r l g b
    unfold act; split_ifs
    exacts [ap_agree (s _) e, ap_agree (s _) e, ap_agree h e, ap_agree (s _) (ap_agree h (ap_agree (s _) e))]
def pass (r : Bool) (P : List ℕ) (t : List ℕ × ℕ) : Bool :=
  let a := run r P t.1 (2 * (t.2 / 3)); let b := run r P t.1 (2 * (3 + t.2 % 3)); let c := run r P t.1 (2 * (6 + t.2))
  a == 31 || b == 31 || c == 31 || fair a b c
def allowed (B : ℕ) (t : List ℕ × ℕ) : Bool := t.1.all (· < B) && decide (t.2 < 9)
theorem pass_of_good {r B} {P l : List ℕ} (g : Good r B l) (h : Agree P l) (t) (ht : allowed B t = true) : pass r P t = true := by
  simp only [allowed, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at ht
  have k := g t.1 ht.1 t.2 ht.2
  simp only [pass, Bool.or_eq_true, beq_iff_eq]
  rcases run_agree (r := r) h t.1 (Or.inr (rfl : 2 * (t.2 / 3) = _)) with e | e
  · exact Or.inl (Or.inl (Or.inl e))
  rcases run_agree (r := r) h t.1 (Or.inr (rfl : 2 * (3 + t.2 % 3) = _)) with e' | e'
  · exact Or.inl (Or.inl (Or.inr e'))
  rcases run_agree (r := r) h t.1 (Or.inr (rfl : 2 * (6 + t.2) = _)) with e'' | e''
  · exact Or.inl (Or.inr e'')
  rw [e, e', e'']; exact Or.inr k

/-- search tree: L law found; N question, tests; children C .. (C .. E) for the values that survive the tests -/
inductive T | L | E | N (q : ℕ) (ts : List (List ℕ × ℕ)) (k : T) | C (a b : T)
open T
def dup (P : List ℕ) (v : ℕ) : Bool := P.any fun u => u != 31 && u / 2 == v / 2
def alive (r : Bool) (B : ℕ) (P : List ℕ) (q : ℕ) (ts : List (List ℕ × ℕ)) (v : ℕ) : Bool :=
  !dup P v && !ts.any fun t => allowed B t && !pass r (P.set q v) t
def chk (r : Bool) (B : ℕ) (laws : List (List ℕ)) : T → Option (ℕ × List ℕ) → List ℕ → Bool
  | L, none, P => laws.contains P && P.all (· != 31)
  | N q ts k, none, P => P.getD q 0 == 31 && chk r B laws k (some (q, (List.range 30).filter (alive r B P q ts))) P
  | C a b, some (q, v :: vs), P => chk r B laws a none (P.set q v) && chk r B laws b (some (q, vs)) P
  | E, some (_, []), _ => true
  | _, _, _ => false

theorem getD_set (P : List ℕ) (q v i d : ℕ) (h : q < P.length) : (P.set q v).getD i d = if i = q then v else P.getD i d := by
  simp only [List.getD_eq_getElem?_getD, List.getElem?_set]
  by_cases e : q = i
  · subst e; simp [h]
  · simp [e, Ne.symm e]
theorem sound {r B laws} {l : List ℕ} (A : Act l) (g : Good r B l) : ∀ (t : T) (mode : Option (ℕ × List ℕ)) (P : List ℕ), P.length = 15 → Agree P l → chk r B laws t mode P = true →
    match mode with
    | none => l ∈ laws
    | some (q, vs) => P.getD q 0 = 31 → l.getD q 31 ∈ vs → l ∈ laws := by
  intro t
  induction t with
  | L =>
    intro mode P len ag c
    rcases mode with _ | ⟨q, vs⟩
    · simp only [chk, Bool.and_eq_true, List.contains_iff_mem, List.all_eq_true, bne_iff_ne] at c
      have : l = P := by
        refine List.ext_getElem (by rw [A.len, len]) fun i h1 h2 => ?_
        have := (ag i).resolve_left (by rw [List.getD_eq_getElem _ _ h2]; exact c.2 _ (List.getElem_mem h2))
        rw [List.getD_eq_getElem _ _ h2, List.getD_eq_getElem _ _ h1] at this; exact this.symm
      rw [this]; exact c.1
    · simp [chk] at c
  | E =>
    intro mode P len ag c
    rcases mode with _ | ⟨q, _ | ⟨v, vs⟩⟩
    · simp [chk] at c
    · intro _ h; simp at h
    · simp [chk] at c
  | N q ts k ih =>
    intro mode P len ag c
    rcases mode with _ | ⟨q', vs⟩
    swap
    · simp [chk] at c
    simp only [chk, Bool.and_eq_true, beq_iff_eq] at c
    have hq : q < 15 := by
      by_contra h
      rw [List.getD_eq_default _ _ (by omega)] at c; simp at c
    refine ih _ P len ag c.2 c.1 (List.mem_filter.2 ⟨List.mem_range.2 (A.lt q hq), ?_⟩)
    have ag' : Agree (P.set q (l.getD q 31)) l := fun i => by
      rw [getD_set _ _ _ _ _ (by omega)]; split_ifs with e
      · subst e; exact Or.inr rfl
      · exact ag i
    simp only [alive, Bool.and_eq_true, Bool.not_eq_true']
    constructor
    · rw [Bool.eq_false_iff]; intro d
      simp only [dup, List.any_eq_true, Bool.and_eq_true, bne_iff_ne, beq_iff_eq] at d
      obtain ⟨u, hu, h1, h2⟩ := d
      obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hu
      have gi : P.getD i 31 = P[i] := List.getD_eq_getElem _ _ hi
      have := (ag i).resolve_left (by rw [gi]; exact h1)
      rw [gi] at this; rw [this] at h2
      refine A.inj i (by omega) q hq ?_ h2
      rintro rfl
      have : P.getD i 0 = P[i] := List.getD_eq_getElem _ _ hi
      exact h1 (this.symm.trans c.1)
    · rw [Bool.eq_false_iff]; intro d
      simp only [List.any_eq_true, Bool.and_eq_true, Bool.not_eq_true'] at d
      obtain ⟨t, _, h1, h2⟩ := d
      rw [pass_of_good g ag' t h1] at h2; exact absurd h2 (by simp)
  | C a b iha ihb =>
    intro mode P len ag c
    rcases mode with _ | ⟨q, _ | ⟨v, vs⟩⟩
    · simp [chk] at c
    · simp [chk] at c
    · simp only [chk, Bool.and_eq_true] at c
      intro hq h
      have hq' : q < P.length := by
        by_contra h; rw [List.getD_eq_default _ _ (by omega)] at hq; simp at hq
      rcases List.mem_cons.1 h with e | e
      · refine iha none (P.set q v) (by simp [len]) (fun i => ?_) c.1
        rw [getD_set _ _ _ _ _ hq']; split_ifs with e'
        · subst e'; exact Or.inr e.symm
        · exact ag i
      · exact ihb _ P len ag c.2 hq e

/-- PUT IN (copy of the shown digit x): x1 stays, x2 becomes x1x2 and back. With Z1: p2 stays, p1 becomes p1p2 and back. -/
structure CopyZ1 (l : List ℕ) : Prop extends Act l where
  x1 : l.getD 0 31 = 0
  x2 : l.getD 3 31 = 12
  xx : l.getD 6 31 = 6
  p2 : l.getD 4 31 = 8
  p1 : l.getD 1 31 = 20
  pp : l.getD 10 31 = 2
def start : List ℕ := [0, 20, 31, 12, 8, 31, 6, 31, 31, 31, 2, 31, 31, 31, 31]
theorem start_agree {l} (c : CopyZ1 l) : Agree start l := by
  intro q
  by_cases h : q < 15
  · have := c.x1; have := c.x2; have := c.xx; have := c.p2; have := c.p1; have := c.pp
    interval_cases q <;> simp_all [start]
  · left; exact List.getD_eq_default _ _ (by simp [start]; omega)

def quantum4 : List (List ℕ) := [[0,20,26,12,8,16,6,14,10,28,2,25,23,4,18], [0,20,27,12,8,17,6,14,11,28,2,24,22,5,18], [0,20,26,12,8,16,6,14,10,29,2,24,22,4,19], [0,20,27,12,8,17,6,14,11,29,2,25,23,5,19]]
def ordinary4 : List (List ℕ) := [[0,20,26,12,8,16,6,14,10,28,2,24,22,4,18], [0,20,27,12,8,17,6,14,11,28,2,25,23,5,18], [0,20,26,12,8,16,6,14,10,29,2,25,23,4,19], [0,20,27,12,8,17,6,14,11,29,2,24,22,5,19]]
def twenty : List (List ℕ) := [[0,20,18,12,8,16,6,14,10,4,2,26,28,22,24], [0,20,18,12,8,17,6,14,11,4,2,26,28,22,24], [0,20,18,12,8,16,6,14,10,4,2,27,29,23,25], [0,20,18,12,8,17,6,14,11,4,2,27,29,23,25], [0,20,19,12,8,16,6,14,10,5,2,26,29,22,25], [0,20,19,12,8,17,6,14,11,5,2,26,29,22,25], [0,20,19,12,8,16,6,14,10,5,2,27,28,23,24], [0,20,19,12,8,17,6,14,11,5,2,27,28,23,24], [0,20,26,12,8,18,6,14,24,10,2,28,16,4,22], [0,20,27,12,8,18,6,14,24,10,2,28,16,5,22], [0,20,26,12,8,18,6,14,25,10,2,29,17,4,23], [0,20,27,12,8,18,6,14,25,10,2,29,17,5,23], [0,20,26,12,8,19,6,14,24,11,2,29,16,4,23], [0,20,27,12,8,19,6,14,24,11,2,29,16,5,23], [0,20,26,12,8,19,6,14,25,11,2,28,17,4,22], [0,20,27,12,8,19,6,14,25,11,2,28,17,5,22], [0,20,26,12,8,16,6,14,10,28,2,24,22,4,18], [0,20,27,12,8,17,6,14,11,28,2,25,23,5,18], [0,20,26,12,8,16,6,14,10,29,2,25,23,4,19], [0,20,27,12,8,17,6,14,11,29,2,24,22,5,19]]
def tree2 : T := (N 7 [([2],1)] (C (N 9 [([3,2],1)] (C (N 5 [([3,2],1)] (C (N 2 [([3,3],1)] E) E)) (C (N 5 [([3,2],1)] (C (N 2 [([3,3],1)] E) E)) (C (N 5 [([3,3],1)] (C (N 2 [([3,2],1)] E) E)) (C (N 5 [([3,3],1)] (C (N 2 [([3,2],1)] E) E)) (C (N 8 [([3,3],1)] (C (N 13 [([3,1,0,2],1)] E) E)) (C (N 8 [([3,3],1)] (C (N 13 [([3,1,0,2],1)] E) E)) (C (N 8 [([3,1,0,3],1)] (C (N 13 [([3,2],1)] E) E)) (C (N 8 [([3,1,0,3],1)] (C (N 13 [([3,2],1)] E) E)) (C (N 8 [([3,2],1)] (C (N 13 [([3,0,3],1),([3,1,0,3],1)] E) E)) (C (N 8 [([3,2],1)] (C (N 13 [([3,0,3],1),([3,1,0,3],1)] E) E)) (C (N 8 [([3,0,2],1),([3,1,0,2],1)] (C (N 13 [([3,3],1)] E) E)) (C (N 8 [([3,0,2],1),([3,1,0,2],1)] (C (N 13 [([3,3],1)] E) E)) (C (N 14 [([3,3],1)] (C (N 5 [] (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,0,3],8)] E) (C (N 2 [([3],8),([3,0,3],8)] E) E))) (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,0,3],8)] E) (C (N 2 [([3],8),([3,0,3],8)] E) E))) (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,1,2],8)] (C (N 13 [([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))) E)) (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,1,2],8)] (C (N 13 [([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))) E)) (C (N 8 [([2],2)] (C (N 2 [([3,0,3],8)] (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 13 [([3],5)] (C (N 11 [([2,1,2],5)] (C (N 12 [([3,3],2)] (C L E)) E)) E)) (C (N 12 [([3],2),([3,0,3],8),([3,1,0,3],2)] E) E))))))) E)) (C (N 8 [([2],2)] (C (N 2 [([3,0,3],8)] (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 12 [([3],2),([3,1,0,3],2),([3,0,3],8)] E) (C (N 13 [([3],5)] (C (N 11 [([2,1,2],5)] (C (N 12 [([3,3],2)] (C L E)) E)) E)) E))))))) E)) (C (N 8 [([2],2)] (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,0,2],8),([3],5)] E) (C (N 2 [([3],5),([3,0,2],8)] E) E))) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,1,3],8),([3],5)] E) (C (N 2 [([3],5),([3,1,3],8)] E) E))) (C (N 12 [([2,1,0,2],2),([2,1,0,3],2)] E) (C (N 12 [([2,1,0,2],2),([2,1,0,3],2)] E) E))))))) (C (N 8 [([2],2)] (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,1,3],8),([3],5)] E) (C (N 2 [([3],5),([3,1,3],8)] E) E))) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,0,2],8),([3],5)] E) (C (N 2 [([3],5),([3,0,2],8)] E) E))) (C (N 12 [([2,1,0,3],2),([2,1,0,2],2)] E) (C (N 12 [([2,1,0,3],2),([2,1,0,2],2)] E) E))))))) (C (N 8 [([2],2)] (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 11 [([2],5),([2,0,3],2)] E) (C (N 11 [([2],5),([2,0,3],2)] E) E))))) (C (N 8 [([2],2)] (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 11 [([2],5),([2,0,3],2)] E) (C (N 11 [([2],5),([2,0,3],2)] E) E))))) (C (N 8 [([2],2)] (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) E))))) (C (N 8 [([2],2)] (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) E))))) E))))))))))))) E)) (C (N 14 [([3,3],1)] (C (N 5 [] (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,0,3],8)] E) (C (N 2 [([3],8),([3,0,3],8)] E) E))) (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,0,3],8)] E) (C (N 2 [([3],8),([3,0,3],8)] E) E))) (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,1,2],8)] (C (N 13 [([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))) E)) (C (N 8 [([2],2)] (C (N 2 [([3],8),([3,1,2],8)] (C (N 13 [([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))) E)) (C (N 8 [([2],2)] (C (N 2 [([3,0,3],8)] (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 13 [([3],5)] (C (N 11 [([2,1,2],5)] (C (N 12 [([3,3],2)] (C L E)) E)) E)) (C (N 12 [([3],2),([3,1,0,3],2),([3,0,3],8)] E) E))))))) E)) (C (N 8 [([2],2)] (C (N 2 [([3,0,3],8)] (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2,0,3],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 13 [([3],5),([3,2],5)] E) (C (N 12 [([3],2),([3,0,3],8),([3,1,0,3],2)] E) (C (N 13 [([3],5)] (C (N 11 [([2,1,2],5)] (C (N 12 [([3,3],2)] (C L E)) E)) E)) E))))))) E)) (C (N 8 [([2],2)] (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,1,3],8),([3],5)] E) (C (N 2 [([3],5),([3,1,3],8)] E) E))) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,0,2],8),([3],5)] E) (C (N 2 [([3],5),([3,0,2],8)] E) E))) (C (N 12 [([2,1,0,2],2),([2,1,0,3],2)] E) (C (N 12 [([2,1,0,2],2),([2,1,0,3],2)] E) E))))))) (C (N 8 [([2],2)] (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 2 [([3],8),([2,0,2,1,2],2),([2,0,2],2)] E) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,0,2],8),([3],5)] E) (C (N 2 [([3],5),([3,0,2],8)] E) E))) (C (N 13 [([2,3],2),([2,3,0,3],2),([2,3,1,2,1,2],2)] (C (N 2 [([3,1,3],8),([3],5)] E) (C (N 2 [([3],5),([3,1,3],8)] E) E))) (C (N 12 [([2,1,0,3],2),([2,1,0,2],2)] E) (C (N 12 [([2,1,0,3],2),([2,1,0,2],2)] E) E))))))) (C (N 8 [([2],2)] (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 11 [([2],5),([2,0,3],2)] E) (C (N 11 [([2],5),([2,0,3],2)] E) E))))) (C (N 8 [([2],2)] (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 13 [([2,3,0,2],2),([2,3],2),([2,3,1,3,1,3,0,2],2)] (C (N 2 [([3],5)] E) (C (N 2 [([3],5)] E) E))) (C (N 11 [([2],5),([2,0,3],2)] E) (C (N 11 [([2],5),([2,0,3],2)] E) E))))) (C (N 8 [([2],2)] (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) E))))) (C (N 8 [([2],2)] (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 13 [([2,1,3,2],2),([2,1,3],2)] (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) (C (N 11 [([2],5),([2,3],2),([2,2],2)] E) E))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) (C (N 2 [([3],8),([3,0,2],8)] (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 12 [([3,3],2),([3,0,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) (C (N 13 [([3],5),([3,1,3],8)] E) E))))) E))))) E))))))))))))) E)) E))))))))))))))) E))
/-- **Turn doesn't reverse y, copies in both directions: exactly four laws.** -/
theorem plain {l} (c : CopyZ1 l) (g : Good false 4 l) : l ∈ ordinary4 :=
  sound (laws := ordinary4) c.toAct g tree2 none start rfl (start_agree c) (by decide +kernel)
end Signed
#print axioms Signed.fair_iff
#print axioms Signed.plain
