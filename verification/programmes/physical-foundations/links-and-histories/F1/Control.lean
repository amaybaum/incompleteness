/-! THE CONTROL WITH S = 4 (owner's supplement, section 8), exact.  Core Lean.  Written by F1.
Numbers a+bi with whole a, b. V2 = 2V and U2 = 2U are whole, so chances are (size squared)/4 for one step, /16 for two steps.
Places: 0,1,2,3 = (a,b) = 00,01,10,11.  Level: a stated model; nothing about a physical origin. -/
namespace Control
structure G where (re im : Int) deriving DecidableEq
def G.add (x y : G) : G := ⟨x.re+y.re, x.im+y.im⟩
def G.mul (x y : G) : G := ⟨x.re*y.re-x.im*y.im, x.re*y.im+x.im*y.re⟩
def G.sq (x : G) : Int := x.re*x.re+x.im*x.im
abbrev Mat := Fin 4 → Fin 4 → G
def sum4 (f : Fin 4 → G) : G := ((f 0).add (f 1)).add ((f 2).add (f 3))
def mul (A B : Mat) : Mat := fun i j => sum4 fun k => (A i k).mul (B k j)
def hi (i : Fin 4) : Bool := i.val / 2 == 1          -- a
def lo (i : Fin 4) : Bool := i.val % 2 == 1          -- b
def sgn (p : Bool) : G := if p then ⟨-1,0⟩ else ⟨1,0⟩
/-- 2 (H⊗H) -/
def HH : Mat := fun i j => (sgn (hi i && hi j)).mul (sgn (lo i && lo j))
/-- 2 V = diag(1,i,i,1) · 2(H⊗H) -/
def V2 : Mat := fun i j => (if hi i == lo i then (⟨1,0⟩ : G) else ⟨0,1⟩).mul (HH i j)
/-- I⊗X^(xy) exchanges b -/
def flip (p : Bool) (i : Fin 4) : Fin 4 := if p then (match i with | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 2) else i
/-- 2 U_xy -/
def U2 (x y : Bool) : Mat := fun i j => HH (flip (x && y) i) j
/-- two steps: chance x 16 of place i, started at place j -/
def P16 (x y : Bool) (i j : Fin 4) : Int := (mul (U2 x y) V2 i j).sq
/-- V and U are proper reversible acts: columns have length 1 and are at right angles -/
def conjT (A : Mat) : Mat := fun i j => ⟨(A j i).re, -(A j i).im⟩
theorem proper : ∀ x y : Bool, ∀ i j, mul (conjT (U2 x y)) (U2 x y) i j = (if i = j then ⟨4,0⟩ else ⟨0,0⟩) ∧ mul (conjT V2) V2 i j = (if i = j then ⟨4,0⟩ else ⟨0,0⟩) := by decide
/-- Every single chance of V and of every U is 1/4. -/
theorem single : ∀ x y : Bool, ∀ i j, (V2 i j).sq = 1 ∧ (U2 x y i j).sq = 1 := by decide
/-- Multiplying the chances of the two steps (a division in between, or full loss of coherence) gives 1/4 everywhere. -/
theorem divided : ∀ x y : Bool, ∀ i j, (U2 x y i 0).sq*(V2 0 j).sq + (U2 x y i 1).sq*(V2 1 j).sq + (U2 x y i 2).sq*(V2 2 j).sq + (U2 x y i 3).sq*(V2 3 j).sq = 4 := by decide
/-- From EVERY start (a0,b0): the answers agree up to the parity a0+b0+xy, each of the two such pairs with chance 1/2. -/
theorem coherent : ∀ x y : Bool, ∀ i j, P16 x y i j = if (hi i ^^ lo i) = ((hi j ^^ lo j) ^^ (x && y)) then 8 else 0 := by decide
/-- Side A's and side B's own chances are 1/2 from every start, for all settings: nothing local shows the other's setting or start. -/
theorem own_sides : ∀ x y : Bool, ∀ j, (P16 x y 0 j + P16 x y 1 j = 8 ∧ P16 x y 2 j + P16 x y 3 j = 8) ∧ (P16 x y 0 j + P16 x y 2 j = 8 ∧ P16 x y 1 j + P16 x y 3 j = 8) := by decide
def sg (i : Fin 4) : Int := if hi i == lo i then 1 else -1
def E (W : Fin 4 → Int) : Int := sg 0 * W 0 + sg 1 * W 1 + sg 2 * W 2 + sg 3 * W 3
/-- S x 16 of a family of tables -/
def S (W : Bool → Bool → Fin 4 → Int) : Int := E (W false false) + E (W false true) + E (W true false) - E (W true true)
theorem S_coherent : S (fun x y i => P16 x y i 0) = 4*16 := by decide
theorem S_starts : ∀ j, S (fun x y i => P16 x y i j) = 4*16 ∨ S (fun x y i => P16 x y i j) = -(4*16) := by decide
theorem S_fixed : S (fun _ _ i => P16 false false i 0) = 2*16 := by decide
theorem S_dephased : S (fun _ _ _ => 4) = 0 := by decide
/-- Mixture: n parts of the state after V, k parts of the even mixture of all places. S = 4 n/(n+k), that is 4v. -/
theorem S_mixed (n k : Int) : S (fun x y i => n * P16 x y i 0 + k * 4) = n * (4*16) := by
  have h : ∀ x y : Bool, P16 x y 0 0 = (if x && y then 0 else 8) ∧ P16 x y 1 0 = (if x && y then 8 else 0) ∧ P16 x y 2 0 = (if x && y then 8 else 0) ∧ P16 x y 3 0 = (if x && y then 0 else 8) := by decide
  have g : sg 0 = 1 ∧ sg 1 = -1 ∧ sg 2 = -1 ∧ sg 3 = 1 := by decide
  simp only [S, E, fun x y => (h x y).1, fun x y => (h x y).2.1, fun x y => (h x y).2.2.1, fun x y => (h x y).2.2.2, g.1, g.2.1, g.2.2.1, g.2.2.2]
  simp; omega
/-- THE SECOND STEP USED TWICE, settings unchanged: a always returns, b returns or flips according to xy. So side B's own count shows x if y = 1. -/
theorem twice : ∀ x y : Bool, ∀ i j, (mul (U2 x y) (U2 x y) i j).sq = if i = flip (x && y) j then 16 else 0 := by decide
/-- Nothing but the half step H on B's own side before the second step does the same. HB = H on b times 2, up to a length √2: chances /8. -/
def HB : Mat := fun i j => if hi i = hi j then sgn (lo i && lo j) else ⟨0,0⟩
theorem own_half_step : ∀ x y : Bool, ∀ i j, (mul (U2 x y) HB i j).sq = if lo i = (lo j ^^ (x && y)) then 4 else 0 := by decide
/-- The fixed family H⊗H used twice shows nothing of the sort: control. -/
theorem fixed_twice : ∀ i j, (mul (U2 false false) (U2 false false) i j).sq = if i = j then 16 else 0 := by decide
#print axioms proper
#print axioms coherent
#print axioms own_sides
#print axioms S_coherent
#print axioms S_mixed
#print axioms twice
#print axioms own_half_step
end Control
