import Std

/-!
# The installed two-slice dynamics

The graph, external labels, calibration, timing and observation interface are
supplied data. This file also defines the nine extracted values and the candidate
port formulas. Their relation to the trace is a proof obligation.
-/

namespace A3

abbrev K := Fin 5

def g (x : K) : K := x * x * x

def Injective (f : K → K) : Prop := ∀ ⦃a b⦄, f a = f b → a = b
def Onto (f : K → K) : Prop := ∀ y, ∃ x, f x = y
def Bij (f : K → K) : Prop := Injective f ∧ Onto f

inductive Site where
  | S | h1 | h2 | H | R | F | f1 | f2 | d1 | d2 | d3 | d4 | d5 | Y
  deriving DecidableEq

/-- Edges of the three paths, listed once each. -/
def paths : List (Site × Site) := [
  (.S, .h1), (.h1, .h2), (.h2, .H), (.H, .R), (.R, .F),
  (.S, .f1), (.f1, .f2), (.f2, .F),
  (.F, .d1), (.d1, .d2), (.d2, .d3), (.d3, .d4), (.d4, .d5), (.d5, .Y)]

def Adj (i j : Site) : Prop := (i, j) ∈ paths ∨ (j, i) ∈ paths

def neighbors : Site → List Site
  | .S  => [.h1, .f1]
  | .h1 => [.S, .h2]
  | .h2 => [.h1, .H]
  | .H  => [.h2, .R]
  | .R  => [.H, .F]
  | .F  => [.f2, .R, .d1]
  | .f1 => [.S, .f2]
  | .f2 => [.f1, .F]
  | .d1 => [.F, .d2]
  | .d2 => [.d1, .d3]
  | .d3 => [.d2, .d4]
  | .d4 => [.d3, .d5]
  | .d5 => [.d4, .Y]
  | .Y  => [.d5]

def degree : Site → Nat
  | .F => 3
  | .Y => 1
  | _ => 2

def color : Site → Bool
  | .S | .h2 | .f2 | .R | .d1 | .d3 | .d5 => false
  | _ => true

inductive Stock where
  | a_h1 | a_h2 | a_H | a_R | a_F | a_f1 | a_f2 | a_d1 | a_d2 | a_d3 | a_d4 | a_d5 | a_Y
  | b_S | b_h1 | b_h2 | b_H | b_R | b_F | b_f1 | b_f2 | b_d1 | b_d2 | b_d3 | b_d4 | b_d5
  deriving DecidableEq

abbrev Cal := Stock → K

inductive Input where
  | first | second | fixed (slot : Stock)
  deriving DecidableEq

/-- The first argument is true for a lag. -/
def source : Bool → Site → Input
  | false, .S => .first
  | false, .h1 => .fixed .a_h1
  | false, .h2 => .fixed .a_h2
  | false, .H => .fixed .a_H
  | false, .R => .fixed .a_R
  | false, .F => .fixed .a_F
  | false, .f1 => .fixed .a_f1
  | false, .f2 => .fixed .a_f2
  | false, .d1 => .fixed .a_d1
  | false, .d2 => .fixed .a_d2
  | false, .d3 => .fixed .a_d3
  | false, .d4 => .fixed .a_d4
  | false, .d5 => .fixed .a_d5
  | false, .Y => .fixed .a_Y
  | true, .S => .fixed .b_S
  | true, .h1 => .fixed .b_h1
  | true, .h2 => .fixed .b_h2
  | true, .H => .fixed .b_H
  | true, .R => .fixed .b_R
  | true, .F => .fixed .b_F
  | true, .f1 => .fixed .b_f1
  | true, .f2 => .fixed .b_f2
  | true, .d1 => .fixed .b_d1
  | true, .d2 => .fixed .b_d2
  | true, .d3 => .fixed .b_d3
  | true, .d4 => .fixed .b_d4
  | true, .d5 => .fixed .b_d5
  | true, .Y => .second

def supply (c : Cal) (x y : K) : Input → K
  | .first => x
  | .second => y
  | .fixed j => c j

abbrev Pair := K × K
abbrev Slice := Site → Pair

def initial (c : Cal) (x y : K) (i : Site) : Pair :=
  (supply c x y (source false i), supply c x y (source true i))

def total (a : Site → K) : List Site → K
  | [] => 0
  | i :: rest => rest.foldl (fun s j => s + a j) (a i)

def step (v : Slice) (i : Site) : Pair :=
  (g (total (fun j => (v j).1) (neighbors i)) - (v i).2, (v i).1)

def trace (c : Cal) (x y : K) : Nat → Slice
  | 0 => initial c x y
  | t + 1 => step (trace c x y t)

def V (c : Cal) (i : Site) (t : Nat) (x y : K) : Pair := trace c x y t i
def cur (c : Cal) (i : Site) (t : Nat) (x y : K) : K := (V c i t x y).1

def X (x _ : K) : K := x
def Y' (_ y : K) : K := y

def Reads (view : K → K → Pair) (q : K → K → K) : Prop :=
  ∃ decode : Pair → K, ∀ x y, decode (view x y) = q x y

def R (c : Cal) (i : Site) (t : Nat) (q : K → K → K) : Prop :=
  Reads (V c i t) q

/-- An ordered joint history at all cuts strictly before s. -/
def L (c : Cal) (s : Nat) (x y : K) (t : Fin s) : Pair × Pair :=
  (V c .H t.val x y, V c .F t.val x y)

def I_X (c : Cal) (s : Nat) : Prop := ∀ y x x', L c s x y = L c s x' y
def I_Y (c : Cal) (s : Nat) : Prop := ∀ x y y', L c s x y = L c s x y'

def P (c : Cal) : Prop := I_X c 3 ∧ R c .H 3 X ∧ R c .F 3 X
def H (c : Cal) : Prop := P c ∧ ∀ t, 3 ≤ t → t ≤ 7 → R c .H t X
def U (c : Cal) : Prop := P c ∧ I_Y c 7 ∧ R c .F 7 Y'
def J (c : Cal) : Prop := H c ∧ U c

structure Nine where
  p : K
  q : K
  u : K
  v : K
  w : K
  z : K
  C : K
  d : K
  D : K

/-- Stock calculations before the incoming labels reach these tail entries. -/
def I (c : Cal) := g (c .a_d1 + c .a_d3) - c .b_d2
def K₁ (c : Cal) := g (c .a_d3 + c .a_d5) - c .b_d4
def N (c : Cal) := g (I c + K₁ c) - c .a_d3

def extract (c : Cal) : Nine :=
  let w := g (c .a_h2 + c .a_R) - c .b_H
  let z := g (c .a_f2 + c .a_R + c .a_d1) - c .b_F
  let d := g (z + I c) - c .a_d1
  ⟨c .a_h2, c .a_f2, c .b_h1, c .b_f1, w, z, g (w + z) - c .a_R,
    d, g (d + N c) - I c⟩

def η (c : Cal) (y : K) : K :=
  let E := g (K₁ c + (g (c .a_d5) - y)) - c .a_d5
  let G := g (N c + E) - K₁ c
  g ((extract c).D + G) - N c

namespace Nine

variable (n : Nine) (x : K)

def r := g (x + n.p) - n.u
def s := g (x + n.q) - n.v
def V₂ := g (n.r x + n.s x) - x
def P₂ := g (n.r x + n.w) - n.p
def Q₂ := g (n.s x + n.z) - n.q
def h := g (n.P₂ x + n.C) - n.w
def f := g (n.Q₂ x + n.C + n.d) - n.z
def α := g (n.V₂ x + n.P₂ x) - n.r x
def β := g (n.V₂ x + n.Q₂ x) - n.s x
def L := g (n.α x + n.h x) - n.P₂ x
def M := g (n.β x + n.f x) - n.Q₂ x
def T := g (n.h x + n.f x) - n.C
def Z := g (n.α x + n.β x) - n.V₂ x
def j := g (n.L x + n.T x) - n.h x
def γ := g (n.Z x + n.L x) - n.α x
def δ := g (n.Z x + n.M x) - n.β x
def e := g (n.f x + n.D) - n.d
def B := g (n.M x + n.T x + n.e x) - n.f x
def R₆ := g (n.j x + n.B x) - n.T x
def A := (g (n.δ x + n.B x) - n.M x) + n.R₆ x
def H₇ := g (g (n.γ x + n.j x) - n.L x + n.R₆ x) - n.j x
def F₇ (t : K) := g (n.A x - n.e x + g (n.B x - n.D + g (n.e x + t))) - n.B x

end Nine

/- Modular arithmetic. All scalar identities are bounded kernel checks. -/

theorem operations : ∀ a b : K,
    (a + b).val = (a.val + b.val) % 5 ∧
    (a - b).val = (a.val + 5 - b.val) % 5 ∧
    (-a).val = (5 - a.val) % 5 ∧
    (a * b).val = (a.val * b.val) % 5 ∧
    (g a).val = a.val ^ 3 % 5 := by decide

theorem g_zero : g 0 = 0 := by decide
theorem g_g : ∀ x : K, g (g x) = x := by decide
theorem g_neg : ∀ x : K, g (-x) = -g x := by decide
theorem g_mul : ∀ a b : K, g (a * b) = g a * g b := by decide
theorem g_inj {x y : K} (h : g x = g y) : x = y := by
  simpa only [g_g] using congrArg g h

theorem g_eq_iff (x y : K) : g x = g y ↔ x = y := ⟨g_inj, congrArg g⟩

theorem add_sub : ∀ a b : K, a + b - b = a := by decide
theorem sub_add : ∀ a b : K, a - b + b = a := by decide
theorem sub_eq_iff : ∀ a b c : K, a - b = c ↔ a = c + b := by decide
theorem add_left : ∀ a b c : K, a + b = a + c ↔ b = c := by decide
theorem add_right : ∀ a b c : K, a + c = b + c ↔ a = b := by decide
theorem add_comm : ∀ a b : K, a + b = b + a := by decide
theorem add_assoc : ∀ a b c : K, a + b + c = a + (b + c) := by decide
theorem sub_self : ∀ a : K, a - a = 0 := by decide
theorem zero_add : ∀ a : K, 0 + a = a := by decide
theorem add_zero : ∀ a : K, a + 0 = a := by decide
theorem sub_zero : ∀ a : K, a - 0 = a := by decide

/- The initialization has a two-sided inverse on slot names. -/

def position : Input → Bool × Site
  | .first => (false, .S)
  | .second => (true, .Y)
  | .fixed .a_h1 => (false, .h1)
  | .fixed .a_h2 => (false, .h2)
  | .fixed .a_H => (false, .H)
  | .fixed .a_R => (false, .R)
  | .fixed .a_F => (false, .F)
  | .fixed .a_f1 => (false, .f1)
  | .fixed .a_f2 => (false, .f2)
  | .fixed .a_d1 => (false, .d1)
  | .fixed .a_d2 => (false, .d2)
  | .fixed .a_d3 => (false, .d3)
  | .fixed .a_d4 => (false, .d4)
  | .fixed .a_d5 => (false, .d5)
  | .fixed .a_Y => (false, .Y)
  | .fixed .b_S => (true, .S)
  | .fixed .b_h1 => (true, .h1)
  | .fixed .b_h2 => (true, .h2)
  | .fixed .b_H => (true, .H)
  | .fixed .b_R => (true, .R)
  | .fixed .b_F => (true, .F)
  | .fixed .b_f1 => (true, .f1)
  | .fixed .b_f2 => (true, .f2)
  | .fixed .b_d1 => (true, .d1)
  | .fixed .b_d2 => (true, .d2)
  | .fixed .b_d3 => (true, .d3)
  | .fixed .b_d4 => (true, .d4)
  | .fixed .b_d5 => (true, .d5)

theorem position_source (b : Bool) (i : Site) : position (source b i) = (b, i) := by
  cases b <;> cases i <;> rfl

theorem source_position (a : Input) : source (position a).1 (position a).2 = a := by
  cases a with
  | fixed j => cases j <;> rfl
  | _ => rfl

theorem stock_count :
    ∃ slots : List Stock, slots.length = 26 ∧ slots.Nodup ∧ ∀ j, j ∈ slots := by
  refine ⟨[.a_h1, .a_h2, .a_H, .a_R, .a_F, .a_f1, .a_f2, .a_d1, .a_d2,
    .a_d3, .a_d4, .a_d5, .a_Y, .b_S, .b_h1, .b_h2, .b_H, .b_R, .b_F,
    .b_f1, .b_f2, .b_d1, .b_d2, .b_d3, .b_d4, .b_d5], rfl, by decide, ?_⟩
  intro j
  cases j <;> decide

set_option maxHeartbeats 1200000 in
theorem edges (i j : Site) : j ∈ neighbors i ↔ Adj i j := by
  unfold Adj
  cases i <;> cases j <;> decide

theorem degrees (i : Site) :
    (neighbors i).Nodup ∧ (neighbors i).length = degree i ∧ i ∉ neighbors i := by
  cases i <;> decide

theorem bipartite (i j : Site) (h : j ∈ neighbors i) : color j = !color i := by
  cases i <;> simp only [neighbors, List.mem_cons, List.not_mem_nil, or_false] at h <;>
    rcases h with (rfl | rfl | rfl) <;> rfl

/-- Independent list sum of all neighbor currents, each counted once. -/
theorem sum_eq (a : Site → K) (i : Site) :
    total a (neighbors i) = ((neighbors i).map a).sum := by
  cases i <;> simp [total, neighbors, List.sum_cons, add_assoc]

/-- The usual leap on pairs ordered as (lag,current), with this drive. -/
def leap (v : Slice) (i : Site) : Pair :=
  ((v i).2, g (((neighbors i).map (fun j => (v j).2)).sum) - (v i).1)

theorem step_swap (v : Slice) (i : Site) :
    (step v i).swap = leap (fun j => (v j).swap) i := by
  unfold step leap
  rw [sum_eq]
  rfl

/-- The specification lists the two initial slices and each update
    independently of the recursive implementation. -/
def Obeys (c : Cal) (x y : K) (z : Nat → Slice) : Prop :=
  (∀ i, z 0 i = (supply c x y (source false i), supply c x y (source true i))) ∧
  ∀ t, t < 7 → ∀ i,
    (z (t+1) i).1 = g (((neighbors i).map (fun j => (z t j).1)).sum) - (z t i).2 ∧
    (z (t+1) i).2 = (z t i).1

theorem obeys (c : Cal) (x y : K) : Obeys c x y (trace c x y) := by
  refine ⟨fun _ => rfl, ?_⟩
  intro t _ i
  rw [trace, step, sum_eq]
  exact ⟨rfl, rfl⟩

theorem unique_trace (c : Cal) (x y : K) (z : Nat → Slice) (hz : Obeys c x y z)
    (t : Nat) (ht : t ≤ 7) : z t = trace c x y t := by
  induction t with
  | zero => exact funext hz.1
  | succ t ih =>
    funext i
    obtain ⟨a, b⟩ := hz.2 t ht i
    rw [ih (by omega)] at a b
    obtain ⟨a', b'⟩ := (obeys c x y).2 t ht i
    exact Prod.ext (a.trans a'.symm) (b.trans b'.symm)

theorem t1 (c : Cal) (x y : K) :
    Obeys c x y (trace c x y) ∧
    ∀ z, Obeys c x y z → ∀ t, t ≤ 7 → z t = trace c x y t :=
  ⟨obeys c x y, unique_trace c x y⟩

#print axioms operations
#print axioms g_zero
#print axioms g_inj
#print axioms g_g
#print axioms g_neg
#print axioms g_mul
#print axioms g_eq_iff
#print axioms add_sub
#print axioms sub_add
#print axioms sub_eq_iff
#print axioms add_left
#print axioms add_right
#print axioms add_comm
#print axioms add_assoc
#print axioms sub_self
#print axioms zero_add
#print axioms add_zero
#print axioms sub_zero
#print axioms position_source
#print axioms source_position
#print axioms stock_count
#print axioms edges
#print axioms degrees
#print axioms bipartite
#print axioms sum_eq
#print axioms step_swap
#print axioms obeys
#print axioms unique_trace
#print axioms t1

end A3
