import Std

/-!
# When a fresh response needs both flanks

The oracle is the current at the addressed site and tick. A prepared auxiliary
state fixes an arbitrary finite list of adaptive response trees. Each path
records its queries with the returned values and ends in a response bit.
The bridge from the three lattice histories is in S3.md.
-/

namespace FlankCover

/-- The three sites in increasing x, through tick four. -/
abbrev Address := Fin 3 × Fin 5
abbrev Screen := Address → Int
def L : Address := (0, 4)
def R : Address := (2, 4)

def signal (q : Address) : Int :=
  if q.2.val < 3 then 0 else if q.2.val = 3 then 1 else 3

def change (q : Address) (x : Screen) (i : Address) : Int :=
  if i = q then 1 else x i

def minus := change R signal
def plus := change L signal

inductive Reader where
  | stop (response : Bool)
  | ask (q : Address) (next : Int → Reader)

structure Trace where
  log : List (Address × Int)
  response : Bool

def run (s : Screen) : Reader → Trace
  | .stop b => ⟨[], b⟩
  | .ask q k =>
    let tail := run s (k (s q))
    ⟨(q, s q) :: tail.log, tail.response⟩

def used (s : Screen) (d : Reader) : List Address :=
  (run s d).log.map Prod.fst

/-- Agreement on just the addresses actually used on one run suffices. -/
theorem same_trace (s t : Screen) (d : Reader)
    (h : ∀ i ∈ used s d, s i = t i) : run s d = run t d := by
  induction d with
  | stop => rfl
  | ask q k ih =>
    have hq := h q (by simp [used, run])
    have hk := ih (s q) (by
      intro i hi
      exact h i (by simp [used, run, show i ∈ (run s (k (s q))).log.map Prod.fst from hi]))
    simp only [run, ← hq, hk]

abbrev Bank := List Reader

def hit (b : Bank) (s : Screen) : Prop :=
  ∃ d ∈ b, (run s d).response = true

/-- At least one affirmative path on the signal missed q. -/
def omitted (b : Bank) (q : Address) : Prop :=
  ∃ d ∈ b, (run signal d).response = true ∧ q ∉ used signal d

/-- Every affirmative witness on a positive signal read both final flanks. -/
def joint (b : Bank) : Prop :=
  hit b signal ∧ ∀ d ∈ b, (run signal d).response = true →
    L ∈ used signal d ∧ R ∈ used signal d

def overlap (b : Bank) := omitted b L ∧ omitted b R

theorem false_edge (b : Bank) (q : Address) (h : omitted b q) :
    hit b (change q signal) := by
  obtain ⟨d, hd, yes, skip⟩ := h
  have hh : run signal d = run (change q signal) d := by
    apply same_trace
    intro i hi
    have hne : i ≠ q := by
      intro he
      exact skip (he ▸ hi)
    simp [change, hne]
  exact ⟨d, hd, hh ▸ yes⟩

theorem forcing (b : Bank) (hs : hit b signal) (hm : ¬hit b minus)
    (hp : ¬hit b plus) : joint b := by
  refine ⟨hs, ?_⟩
  intro d hd yes
  constructor
  · by_cases h : L ∈ used signal d
    · exact h
    · exact False.elim (hp (false_edge b L ⟨d, hd, yes, h⟩))
  · by_cases h : R ∈ used signal d
    · exact h
    · exact False.elim (hm (false_edge b R ⟨d, hd, yes, h⟩))

noncomputable def mark (p : Prop) : Nat := by
  classical
  exact if p then 1 else 0

/-- Pointwise inequality with an overlap correction. The witnesses for
the two omissions may be different readers. -/
theorem bound (b : Bank) :
    mark (hit b signal) + mark (overlap b) ≤
    mark (hit b minus) + mark (hit b plus) + mark (joint b) := by
  classical
  by_cases h : overlap b
  · have hm : hit b minus := false_edge b R h.2
    have hp : hit b plus := false_edge b L h.1
    simp only [mark, if_pos h, if_pos hm, if_pos hp]
    split <;> split <;> omega
  · by_cases hs : hit b signal
    · by_cases hm : hit b minus
      · simp only [mark, if_neg h, if_pos hs, if_pos hm]
        omega
      · by_cases hp : hit b plus
        · simp only [mark, if_neg h, if_pos hs, if_neg hm, if_pos hp]
          omega
        · have hj := forcing b hs hm hp
          simp [mark, h, hs, hm, hp, hj]
    · simp [mark, h, hs]

/-- Repetitions allow arbitrary finite rational mixtures of the same starts. -/
noncomputable def count (p : Bank → Prop) : List Bank → Nat
  | [] => 0
  | b :: bs => mark (p b) + count p bs

theorem budget (bs : List Bank) :
    count (fun b => hit b signal) bs + count overlap bs ≤
    count (fun b => hit b minus) bs + count (fun b => hit b plus) bs + count joint bs := by
  induction bs with
  | nil => exact Nat.le_refl 0
  | cons b bs ih =>
    simp only [count]
    have h := bound b
    omega

/-! Concrete routes. The extra electronics below are conditional. -/

/-- First edge from a gap of ten with a two-tick square-law drive.
Include two ticks of delivery delay. -/
def arrive (a b : Int) : Option Nat :=
  if 10 ≤ a*a then some 5 else if 10 ≤ a*a+b*b then some 6 else none

def line (j : Fin 3) (k : Option Nat → Reader) : Reader :=
  .ask (j, 3) fun a => .ask (j, 4) fun b => k (arrive a b)

/-- One service slot with a capacity-one register. -/
def service (edge gate armed : Bool) (n : Nat) : Nat :=
  if edge && gate && armed && n == 0 then n+1 else n

def prepared (edge : Bool) : Reader :=
  .stop (service edge true true 0 == 1)

def direct (j : Fin 3) : Reader := line j fun p => prepared p.isSome

/-- At most one delivered pulse on each line. Zero timing tolerance. -/
def pair : Reader := line 0 fun p => line 2 fun q =>
  prepared (p.isSome && p == q)

def outputs (d : Reader) :=
  ((run signal d).response, (run minus d).response, (run plus d).response)

theorem route_table :
    outputs (direct 0) = (true, true, false) ∧
    outputs (direct 2) = (true, false, true) ∧
    outputs pair = (true, false, false) ∧
    outputs (.stop false) = (false, false, false) := by decide

theorem route_cost :
    R ∉ used signal (direct 0) ∧ L ∉ used signal (direct 2) ∧
    L ∈ used signal pair ∧ R ∈ used signal pair := by decide

#print axioms same_trace
#print axioms false_edge
#print axioms forcing
#print axioms bound
#print axioms budget
#print axioms route_table
#print axioms route_cost

end FlankCover
