import Reduced
/-! Expansion of finite Generated expressions into unweighted record trees.
In a tree a retained coordinate can be reindexed cyclically. This encodes
an outcome offset. No physical permutation of x and y is a constructor.
Every binary node has two separate input lists, concatenated in order. -/
open Lean.Grind Std Distill Join SplitCompare Maximal SplitFilter SplitAxis
namespace Branches
open OrderedRing
variable {R : Type} [Field R]

def turn (u : Grid R) : Grid R :=
  ⟨⟨u.a.a,u.b.a,u.c.a⟩,⟨u.a.b,u.b.b,u.c.b⟩,⟨u.a.c,u.b.c,u.c.c⟩⟩
def rot (u : Grid R) : Grid R := ⟨u.b,u.c,u.a⟩
def roll (y : Bool) (u : Grid R) :=
  if y then turn (rot (turn u)) else rot u
def gate (y : Bool) (u v : Grid R) :=
  if y then turn (SplitFilter.cross (turn u) (turn v)) else SplitFilter.cross u v
def chain (y : Bool) (u : Grid R) (n : Nat) :=
  if y then turn (power (turn u) n) else power u n
def gadd (u v : Grid R) : Grid R := ⟨tsum u.a v.a, tsum u.b v.b, tsum u.c v.c⟩

/-- Open record trees with one retained wire. Both independent subtrees
in a gate have their own input occurrences, even for identical lists. -/
inductive Trace (S : Fam R) : Grid R → List (Tab R) → Prop where
  | pair (w : Tab R) : S w → Trace S (Join.mk (Join.pair w)) [w,w]
  | triple (w : Tab R) : S w → Trace S (Join.mk (Join.triple w)) [w,w,w]
  | step {u v a b} (y : Bool) :
      Trace S u a → Trace S v b → Trace S (gate y u v) (a ++ b)
  | relabel {u a} (y : Bool) : Trace S u a → Trace S (roll y u) a

/-- Single closed trees. The comparison adds a fresh final input. -/
inductive Record (S : Fam R) : R → List (Tab R) → Prop where
  | row0 {u a} : Trace S u a → Record S (mass u.a) a
  | row1 {u a} : Trace S u a → Record S (mass u.b) a
  | col1 {u a} : Trace S u a → Record S (mass (turn u).b) a
  | cmp {u a v} (i j : Z) :
      Trace S u a → S v → Record S (matchAt u (shift v i j)) (a ++ [v])

theorem trace_inputs {S : Fam R} {u a} (t : Trace S u a) :
    0 < a.length ∧ ∀ w ∈ a, S w := by
  induction t with
  | pair w h => simp [h]
  | triple w h => simp [h]
  | relabel _ _ ih => exact ih
  | step y _ _ i j =>
    constructor
    · rw [List.length_append]
      omega
    · intro w h
      exact (List.mem_append.mp h).elim (i.2 w) (j.2 w)

theorem record_inputs {S : Fam R} {p a} (t : Record S p a) :
    0 < a.length ∧ ∀ w ∈ a, S w := by
  cases t with
  | row0 h | row1 h | col1 h => exact trace_inputs h
  | cmp i j h hv =>
    constructor
    · simp
    · intro w hw
      rcases List.mem_append.mp hw with h'|h'
      · exact (trace_inputs h).2 w h'
      · rw [List.mem_singleton.mp h']; exact hv

theorem gate_add (y : Bool) (u v w : Grid R) :
    gate y (gadd u v) w = gadd (gate y u w) (gate y v w) := by
  cases y <;> simp [gate,gadd,turn,SplitFilter.cross,tsum,join] <;> grind

theorem gate_scale (y : Bool) (k : R) (u v : Grid R) :
    gate y (mulGrid k u) v = mulGrid k (gate y u v) := by
  cases y <;> simp [gate,mulGrid,turn,SplitFilter.cross,scale,join] <;> grind

theorem gate_comm (y : Bool) (u v : Grid R) : gate y u v = gate y v u := by
  cases y <;> simp [gate,turn,SplitFilter.cross,join] <;> grind

theorem chain_one (y : Bool) (u : Grid R) : chain y u 1 = u := by
  have one (r : Row R) : repeatRow r 1 = r := by
    cases r
    simp [repeatRow,join,Semiring.one_mul,Semiring.zero_mul] <;> grind
  cases y <;> simp [chain,power,one,turn]

theorem chain_next (y : Bool) (u : Grid R) (n : Nat) :
    chain y u (n+1) = gate y (chain y u n) u := by cases y <;> rfl

theorem split_filter (u : Grid R) (e f : R) :
    SplitFilter.filter u e f =
      let z := gate false u u
      gadd (gadd (mulGrid (nm u.b) u) (mulGrid e z))
        (gadd (mulGrid f (gadd (roll true z) (roll true (roll true z))))
          (gate false z u)) := by
  simp [SplitFilter.filter,blend,gadd,gate,mulGrid,SplitFilter.cross,roll,turn,rot,
    shifts,tsum,scale,Semiring.add_comm]

/-- A single y reading after three shifted x inputs. The identity
is applied before expanding the three independent occurrences. -/
theorem split_cycle (u : Grid R) : SplitAxis.offset u =
    mass (turn (gate false (gate false u (roll false u))
      (roll false (roll false u)))).b := by
  simp [SplitAxis.offset,mass,turn,gate,roll,rot,SplitFilter.cross,join]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
variable {S : Fam R}

/-- A finite nonnegative sum of tree values. No equal-width constraint. -/
inductive Cone (S : Fam R) : Grid R → Prop where
  | leaf {u a} : Trace S u a → Cone S u
  | add {u v} : Cone S u → Cone S v → Cone S (gadd u v)
  | mul {u} (k : R) : 0 ≤ k → Cone S u → Cone S (mulGrid k u)

inductive SumOf (S : Fam R) : R → Prop where
  | leaf {p a} : Record S p a → SumOf S p
  | add {p q} : SumOf S p → SumOf S q → SumOf S (p+q)
  | mul {p} (k : R) : 0 ≤ k → SumOf S p → SumOf S (k*p)

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem gate_cone {u v : Grid R} (y : Bool) (h : Cone S u) (k : Cone S v) :
    Cone S (gate y u v) := by
  induction h with
  | leaf t =>
    induction k with
    | leaf s => exact .leaf (.step y t s)
    | add _ _ i j => rw [gate_comm,gate_add]; rw [gate_comm] at i j; exact .add i j
    | mul a ha _ i => rw [gate_comm,gate_scale]; rw [gate_comm] at i; exact .mul a ha i
  | add _ _ i j => rw [gate_add]; exact .add i j
  | mul a ha _ i => rw [gate_scale]; exact .mul a ha i

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem roll_cone {u : Grid R} (y : Bool) (h : Cone S u) : Cone S (roll y u) := by
  cases y <;> induction h with
  | leaf t => exact .leaf (.relabel _ t)
  | add _ _ i j => exact .add i j
  | mul a ha _ i => exact .mul a ha i

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem chain_cone {u : Grid R} (y : Bool) (h : Cone S u) {n : Nat} (hn : 0<n) :
    Cone S (chain y u n) := by
  cases n with
  | zero => omega
  | succ k =>
    induction k with
    | zero => rw [chain_one]; exact h
    | succ k ih => rw [chain_next]; exact gate_cone y (ih (by omega)) h

theorem expand_grid {u : Grid R} (h : Generated.Output S u) : Cone S u := by
  induction h with
  | d w hw => exact .leaf (.pair w hw)
  | t w hw => exact .leaf (.triple w hw)
  | scale k _ hk i => exact .mul _ (le_of_lt hk) i
  | filter e f _ he hf i =>
    have z := gate_cone false i i
    rw [split_filter]
    exact .add (.add (.mul _ (norm_nn _) i) (.mul e he z))
      (.add (.mul f hf (.add (roll_cone true z) (roll_cone true (roll_cone true z))))
      (gate_cone false z i))
  | xn n _ hn i => exact chain_cone false i hn
  | y2 _ i => exact chain_cone true i (show 0<2 by decide)
  | mix n _ _ hn i j => exact gate_cone false i (chain_cone false j hn)

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem close_cone (f : Grid R → R)
    (endpt : ∀ u a, Trace S u a → ∃ b, Record S (f u) b)
    (hf : ∀ u v, f (gadd u v) = f u + f v)
    (sf : ∀ k u, f (mulGrid k u) = k * f u)
    {u : Grid R} (h : Cone S u) : SumOf S (f u) := by
  induction h with
  | leaf t => exact .leaf (endpt _ _ t).choose_spec
  | add _ _ i j => rw [hf]; exact .add i j
  | mul a ha _ i => rw [sf]; exact .mul a ha i

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem close_y {u : Grid R} (h : Cone S u) : SumOf S (mass (turn u).b) :=
  close_cone (fun w => mass (turn w).b) (fun _ _ t => ⟨_,.col1 t⟩)
    (by intros; simp only [turn,gadd,tsum,mass]; grind)
    (by intros; simp only [turn,mulGrid,scale,mass]; grind) h

/-- All scalar expression constructors are expanded. -/
theorem expand {p : R} (h : Generated.Result S p) : SumOf S p := by
  cases h with
  | r0 t =>
    exact close_cone (fun w => mass w.a) (fun _ _ z => ⟨_,.row0 z⟩)
      (by intros; simp only [gadd,tsum,mass]; grind)
      (by intros; simp only [mulGrid,scale,mass]; grind) (expand_grid t)
  | r1 t =>
    exact close_cone (fun w => mass w.b) (fun _ _ z => ⟨_,.row1 z⟩)
      (by intros; simp only [gadd,tsum,mass]; grind)
      (by intros; simp only [mulGrid,scale,mass]; grind) (expand_grid t)
  | read n t hn => exact close_y (chain_cone false (expand_grid t) hn)
  | cycle t =>
    rw [split_cycle]
    have i := expand_grid t
    exact close_y (gate_cone false (gate_cone false i (roll_cone false i))
      (roll_cone false (roll_cone false i)))
  | @compare w v i j n m t hv hn hm =>
    exact close_cone (fun u => matchAt u (shift v i j)) (fun _ _ z => ⟨_,.cmp i j z hv⟩)
      (by intros; simp only [gadd,tsum,matchAt,dot]; grind)
      (by intros; simp only [mulGrid,scale,matchAt,dot]; grind)
      (chain_cone true (chain_cone false (expand_grid t) hn) hm)

theorem nonneg (h : ∀ p a, Record S p a → 0 ≤ p) {p : R} (k : SumOf S p) :
    0 ≤ p := by
  induction k with
  | leaf t => exact h _ _ t
  | add _ _ i j => grind
  | mul a ha _ i => exact mul_nonneg ha i

theorem extract {p : R} (k : Generated.Result S p) (neg : p < 0) :
    ∃ q a, Record S q a ∧ q < 0 := by
  apply Classical.byContradiction
  intro h
  exact Std.not_lt.mpr (nonneg (fun q a t => Std.not_lt.mp (fun l => h ⟨q,a,t,l⟩))
    (expand k)) neg

def One (w : Tab R) :=
  ∀ p a, Record (fun u => u=w) p a → 0 ≤ p

theorem reduced (arch : Distill.Arch R) (T : Fam R) (norm : ∀ w, T w → sigma w=1)
    (solo : ∀ w, T w → One w) (mixed : Reduced.CrossPass T) :
    Maximal.below T ord ∨ Maximal.below T quant :=
  Reduced.necessity arch T norm
    (fun w hw _ h => nonneg (solo w hw) (expand h)) mixed
end Branches
