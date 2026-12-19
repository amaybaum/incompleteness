import Wedges

/-! # A complete causal kernel on two nested southern wedges -/
namespace Records.Source
open Std Lean.Grind Classical Setting
noncomputable section
variable {X K : Type} [Field K] [LE K] [LT K] (S : Source X K)

/-- First-plus mass. The outer-minus-inner term has its own weight. -/
def gate (i : X) :=
  (69/1920)*S.wedge (4/5) (3/5) i +
  (949/1920)*(S.wedge (12/13) (5/13) i - S.wedge (4/5) (3/5) i)

def paid (side : Bool) (i : X) := S.gate i * S.read east side i

/-- After a first minus always report a late plus. After a first plus
report path minus or use the stored transverse sign. -/
def answer (j : Setting) (b t : Bool) (i : X) : K :=
  if b then
    match j with
    | .path => if t then 0 else S.gate i
    | .cross => S.paid t i
  else if t then 1-S.gate i else 0

theorem gate_ok : S.m.ok S.gate :=
  S.m.add (S.m.smul _ (S.wedge_ok _ _))
    (S.m.smul _ (S.m.sub (S.wedge_ok _ _) (S.wedge_ok _ _)))

theorem paid_ok (side : Bool) : S.m.ok (S.paid side) :=
  S.m.mul S.gate_ok (S.read_ok _ _)

theorem answer_ok (j : Setting) (b t : Bool) : S.m.ok (S.answer j b t) := by
  cases b
  · cases t
    · exact S.m.const 0
    · exact S.m.sub (S.m.const 1) S.gate_ok
  · cases j
    · cases t
      · exact S.gate_ok
      · exact S.m.const 0
    · exact S.paid_ok t

variable [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem nested (i : X) :
    S.wedge (4/5) (3/5) i ≤ S.wedge (12/13) (5/13) i := by
  rw [S.wedge_formula,S.wedge_formula]
  have h : 0 ≤ magnitude (S.dir i).x := by grind [magnitude]
  grind [hit]

theorem gate_range (i : X) : 0 ≤ S.gate i ∧ S.gate i ≤ 1 := by
  have := S.nested i
  have := S.wedge_binary (4/5) (3/5) i
  have := S.wedge_binary (12/13) (5/13) i
  unfold gate
  grind

theorem answer_pos (j : Setting) (b t : Bool) (i : X) : 0 ≤ S.answer j b t i := by
  have := S.gate_range i
  have h : 0 ≤ S.paid t i := nonnegMul (S.gate_range i).1 (S.read_nonneg east t i)
  cases j <;> simp only [answer] <;> grind

omit [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem answer_row (j : Setting) (b : Bool) (i : X) :
    S.answer j b true i + S.answer j b false i = if b then S.gate i else 1-S.gate i := by
  have := S.read_sum east i
  cases j <;> cases b <;> simp only [answer,paid,Bool.false_eq_true,↓reduceIte] <;> grind

def attainer : Kernel S.m where
  p := S.answer
  ok := S.answer_ok
  pos := S.answer_pos
  full := by
    intro j i
    rw [S.answer_row, S.answer_row]
    grind
  committed := by
    intro b i
    rw [S.answer_row, S.answer_row]

theorem paid_formula (side : Bool) :
    S.paid side = fun i =>
      (69/1920)*S.slice (4/5) (3/5) side i +
      (949/1920)*(S.slice (12/13) (5/13) side i - S.slice (4/5) (3/5) side i) := by
  funext i
  unfold paid gate
  rw [S.wedge_formula,S.wedge_formula,S.slice_formula,S.slice_formula]
  grind

theorem gate_support {i : X} (h : S.gate i ≠ 0) :
    0 < (12/13)*(-(S.dir i).z) - (5/13)*magnitude (S.dir i).x := by
  have n := S.nested i
  have b := S.wedge_binary (4/5) (3/5) i
  have w : S.wedge (12/13) (5/13) i ≠ 0 := by unfold gate at h; grind
  rw [S.wedge_formula] at w
  grind [hit]

/-- Each side uses the smaller tilted density on its active support. -/
theorem paid_support {i : X} {side : Bool} (h : S.paid side i ≠ 0) :
    S.r (cut (12/13) (5/13) side) i =
      (12/13)*S.r south i - (5/13)*S.r (along K side) i := by
  unfold paid at h
  have g : S.gate i ≠ 0 := by intro z; rw [z,Semiring.zero_mul] at h; contradiction
  have p := S.gate_support g
  have t : S.read east side i ≠ 0 := by intro z; rw [z,Semiring.mul_zero] at h; contradiction
  have x : dot (along K side) (S.dir i) = magnitude (S.dir i).x := by
    cases side <;> simp only [read,H,east_dot,west_dot,along,Bool.false_eq_true,
      ↓reduceIte] at t ⊢ <;> grind [hit,magnitude]
  have nonneg : 0 ≤ magnitude (S.dir i).x := by grind [magnitude]
  have z : 0 < -(S.dir i).z := by grind
  unfold r
  rw [cut_dot, south_dot, x]
  grind [positive]

theorem along_paid (side : Bool) (i : X) :
    S.r (along K side) i * S.paid side i = S.r (along K side) i * S.gate i := by
  unfold paid r
  cases side <;> simp only [read,H,along,east_dot,west_dot,Bool.false_eq_true,
    ↓reduceIte] <;> grind [hit,positive]

theorem paid_transfer (side : Bool) :
    S.prob (cut (12/13) (5/13) side) (S.paid side) =
      (12/13)*S.prob south (S.paid side) - (5/13)*S.prob (along K side) S.gate := by
  have eq : (fun i => S.r (cut (12/13) (5/13) side) i * S.paid side i) =
      fun i => (12/13)*(S.r south i * S.paid side i) -
        (5/13)*(S.r (along K side) i * S.gate i) := by
    funext i
    rw [← S.along_paid]
    by_cases h : S.paid side i = 0
    · rw [h]
      grind
    · rw [S.paid_support h]
      grind
  have p := S.m.mul (S.rok south) (S.paid_ok side)
  have r := S.m.mul (S.rok (along K side)) S.gate_ok
  unfold prob
  rw [eq, S.m.diff (S.m.smul _ p) (S.m.smul _ r), S.m.scale _ p, S.m.scale _ r]
end
end Records.Source

#print axioms Records.Source.nested
#print axioms Records.Source.attainer
#print axioms Records.Source.paid_support
#print axioms Records.Source.paid_transfer
