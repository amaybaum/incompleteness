import Distill
import Dichotomy
/- Link the spectral criteria to the two literal unnormalised seeds and the X/Y protocol. -/
open Lean.Grind Std Distill
namespace Join
abbrev Z := Fin 3
abbrev Tab (R : Type) := Z → Z → R
variable {R : Type} [Field R]
def sum3 (f : Z → R) := f 0 + f 1 + f 2
def sigma (w : Tab R) := sum3 fun i => sum3 (w i)
def mk (w : Tab R) : Grid R :=
  let r (i : Z) : Row R := ⟨w i 0,w i 1,w i 2⟩
  ⟨r 0,r 1,r 2⟩
def square (w : Tab R) := sigma fun i j => w i j * w i j
def cube (w : Tab R) := sigma fun i j => w i j * w i j * w i j
def lines (w : Tab R) := sum3 fun i =>
  w i 0*w i 1*w i 2 + w 0 i*w 1 i*w 2 i +
  w 0 i*w 1 (i+1)*w 2 (i+2) + w 0 i*w 1 (i+2)*w 2 (i+1)

/-- Both outputs include the sign change of the y component. -/
def pair (w : Tab R) (i j : Z) :=
  sigma fun x y => w x y * w (x+i) (y-j)
def triple (w : Tab R) (i j : Z) :=
  sigma fun x y => w x y * w (x+i) (y-j) * w (x-i) (y+j)

theorem plus3 (x y : Z) : x+y =
    match x,y with
    | 0,0 => 0 | 0,1 => 1 | 0,2 => 2 | 1,0 => 1 | 1,1 => 2 | 1,2 => 0
    | 2,0 => 2 | 2,1 => 0 | 2,2 => 1 := by revert x y; decide
theorem minus3 (x y : Z) : x-y =
    match x,y with
    | 0,0 => 0 | 0,1 => 2 | 0,2 => 1 | 1,0 => 1 | 1,1 => 0 | 1,2 => 2
    | 2,0 => 2 | 2,1 => 1 | 2,2 => 0 := by revert x y; decide

set_option maxHeartbeats 800000 in
theorem pair_id (w : Tab R) :
    let v := mk (pair w)
    v.a.a = square w ∧ v.a.b = v.a.c ∧ mass v.b = mass v.c ∧
    total v = sigma w * sigma w := by
  simp only [total,mass,mk,square,pair,sigma,sum3,plus3,minus3]
  grind

set_option maxHeartbeats 800000 in
theorem triple_id (w : Tab R) :
    let v := mk (triple w)
    v.a.a = cube w ∧ v.a.b = v.a.c ∧ mass v.b = mass v.c ∧
    total v = cube w + 6*lines w := by
  simp only [total,mass,mk,cube,triple,sigma,sum3,lines,plus3,minus3]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
theorem nn {w : Tab R} (h : ∀ i j, 0 ≤ w i j) : 0 ≤ sigma w := by
  have z (f : Z → R) (hf : ∀ i, 0 ≤ f i) : 0 ≤ sum3 f := by
    have := hf 0
    have := hf 1
    have := hf 2
    unfold sum3; grind
  exact z _ fun i => z _ (h i)

omit [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] [LT R] in
theorem nnGrid {w : Tab R} (h : ∀ i j, 0 ≤ w i j) : valid (mk w) :=
  ⟨⟨h _ _, h _ _, h _ _⟩,⟨h _ _, h _ _, h _ _⟩,⟨h _ _, h _ _, h _ _⟩⟩

def grows (w : Grid R) (K : R) : Prop :=
  ∃ n m : Nat, 0 < n ∧ 0 < m ∧
    let out := agree (agree w n) m
    0 < total out ∧ K*(total out-out.a.a) ≤ 3*total out

theorem ready (arch : Arch R) {w : Grid R} {K : R} (v : valid w)
    (hb : w.a.b = w.a.c) (ha : mass w.b = mass w.c)
    (h : mass w.b < w.a.a-w.a.b) (hk : 3 ≤ K) : grows w K := by
  have eq : w = ⟨⟨w.a.a,w.a.b,w.a.b⟩,w.b,w.c⟩ := by rw [hb]; cases w with
    | mk x y z => cases x; simp only at hb; simp only; grind
  have okA : ok (⟨w.a.a,w.a.b,w.a.b⟩ : Row R) := ⟨v.1.1,v.1.2.1,v.1.2.1⟩
  rw [eq]
  exact distill arch okA v.2.1 v.2.2 rfl ha.symm h hk

theorem prepare (arch : Arch R) (w : Tab R) (ordinary : ∀ i j, 0 ≤ w i j)
    (norm : sigma w = 1) (outside : ¬(3*square w ≤ 1 ∧ cube w ≤ 3*lines w))
    (K : R) (hk : 3 ≤ K) :
    grows (mk (pair w)) K ∨ grows (mk (triple w)) K := by
  obtain ⟨pd,bd,ed,td⟩ := pair_id w
  obtain ⟨pt,bt,et,tt⟩ := triple_id w
  rw [norm,Semiring.mul_one] at td
  unfold total at td tt
  rw [← ed] at td
  rw [← et] at tt
  have D : (mk (pair w)).a.a + 2*(mk (pair w)).a.b + 2*mass (mk (pair w)).b = 1 := by
    unfold mass at td ⊢; grind
  have T : (mk (triple w)).a.a + 2*(mk (triple w)).a.b + 2*mass (mk (triple w)).b =
      cube w+6*lines w := by unfold mass at tt ⊢; grind
  rcases seed pd D pt T outside with h|h
  · have good : ∀ i j, 0 ≤ pair w i j := fun _ _ =>
      nn fun _ _ => OrderedRing.mul_nonneg (ordinary _ _) (ordinary _ _)
    exact .inl (ready arch (nnGrid good) bd ed h hk)
  · have good : ∀ i j, 0 ≤ triple w i j := fun _ _ =>
      nn fun _ _ => OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (ordinary _ _)
        (ordinary _ _)) (ordinary _ _)
    exact .inr (ready arch (nnGrid good) bt et h hk)

#print axioms pair_id
#print axioms triple_id
#print axioms prepare
end Join
