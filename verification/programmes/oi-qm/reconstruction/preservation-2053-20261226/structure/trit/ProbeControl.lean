import Records
/- Control of all offsets, both directions, all positive widths. -/
open Lean.Grind Std Distill Join SplitCompare Maximal Branches Records
namespace ProbeControl
variable {R : Type} [Field R]

def point : Tab R := Family.iso 1 0
def movedTab (w : Tab R) (a b : Z) : Tab R := fun x y => w (x+a) (y+b)
def signed (t : R) (r s : Z) : Tab R := movedTab (Family.iso (-2*t) t) (0-r) (0-s)

theorem signed_value (t : R) (r s i j : Z) :
    signed t r s i j = if i=r ∧ j=s then -2*t else t := by
  have e : ∀ i r : Z, (i+(0-r)=0) ↔ i=r := by decide
  simp only [signed,movedTab,Family.iso,e]

theorem moved_total (w : Tab R) (a b : Z) : sigma (movedTab w a b) = sigma w := by
  unfold movedTab
  simp only [sigma,moved]
  exact moved (fun x => sum3 (w x)) a

theorem pair_shift (w : Tab R) (a b : Z) : Join.pair (movedTab w a b) = Join.pair w := by
  have f : ∀ x i a : Z, x+i+a=x+a+i := by decide
  have g : ∀ y j b : Z, y-j+b=y+b-j := by decide
  funext i j
  have p := moved_total (fun x y => w x y * w (x+i) (y-j)) a b
  unfold movedTab at p
  unfold Join.pair movedTab
  simp only [f _ i a, g _ j b]
  exact p

theorem triple_shift (w : Tab R) (a b : Z) : Join.triple (movedTab w a b) = Join.triple w := by
  have f : ∀ x i a : Z, x+i+a=x+a+i := by decide
  have g : ∀ y j b : Z, y-j+b=y+b-j := by decide
  funext i j
  have p := moved_total (fun x y => w x y * w (x+i) (y-j) * w (x-i) (y+j)) a b
  unfold movedTab at p
  unfold Join.triple movedTab
  simp only [f _ i a, g _ j b, g _ i a, f _ j b]
  exact p

theorem pair_signed (t : R) (r s : Z) :
    Join.pair (signed t r s) = Family.iso (12*t*t) (3*t*t) := by
  unfold signed
  rw [pair_shift]
  funext i j
  rcases abc i with rfl|rfl|rfl <;> rcases abc j with rfl|rfl|rfl <;>
    simp [Join.pair,sigma,sum3,Family.iso,plus3,minus3] <;> grind

theorem triple_signed (t : R) (r s : Z) :
    Join.triple (signed t r s) = Family.iso 0 0 := by
  unfold signed
  rw [triple_shift]
  funext i j
  rcases abc i with rfl|rfl|rfl <;> rcases abc j with rfl|rfl|rfl <;>
    simp [Join.triple,sigma,sum3,Family.iso,plus3,minus3] <;> grind

theorem triple_point : Join.triple (point (R:=R)) = point := by
  funext i j
  rcases abc i with rfl|rfl|rfl <;> rcases abc j with rfl|rfl|rfl <;>
    simp [Join.triple,sigma,sum3,point,Family.iso,plus3,minus3] <;> grind

theorem fixed_row {p : R} (hp : p*p=p) {n : Nat} (hn : 0<n) :
    repeatRow (⟨p,0,0⟩ : Row R) n = ⟨p,0,0⟩ := by
  cases n with
  | zero => omega
  | succ n =>
    induction n with
    | zero => simp [repeatRow,join] <;> grind
    | succ n ih => rw [repeatRow,ih (by omega)]; simp [join] <;> grind

theorem fixed_grid {p : R} (hp : p*p=p) {n : Nat} (hn : 0<n) :
    agree (Join.mk (Family.iso p 0)) n = Join.mk (Family.iso p 0) := by
  have z := fixed_row (p:=(0:R)) (by grind) hn
  simp [agree,Join.mk,Family.iso,fixed_row hp hn,z]

theorem forward (v : Tab R) (i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    Reduced.probe point v i j n m = v i j := by
  have hp : (1:R)*1=1 := by grind
  unfold Reduced.probe
  rw [triple_point,point,fixed_grid hp hn,fixed_grid hp hm,literal,Family.compare_id]
  grind

theorem reverse (v : Tab R) (t : R) (r s i j : Z) {n m : Nat} (hn : 0<n) (hm : 0<m) :
    Reduced.probe (signed t r s) v i j n m = 0 := by
  have hp : (0:R)*0=0 := by grind
  unfold Reduced.probe
  rw [triple_signed,fixed_grid hp hn,fixed_grid hp hm,literal,Family.compare_id]
  grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem point_side : ord (point (R:=R)) ∧ ¬ quant (point (R:=R)) := by
  refine ⟨⟨?_,?_⟩,?_⟩
  · simp [point,sigma,sum3,Family.iso]; grind
  · intro i j; unfold point Family.iso; split <;> grind
  · intro hq
    have p := hq.2.1
    simp [point,square,sigma,sum3,Family.iso] at p
    grind

theorem signed_side {t : R} (ht : 6*t=1) (r s : Z) :
    quant (signed t r s) ∧ ¬ ord (signed t r s) := by
  have norm : sigma (signed t r s) = 1 := by
    rw [signed,moved_total]; simp [sigma,sum3,Family.iso]; grind
  have e : 36*t*t=1 := by have := congrArg (fun x => x*x) ht; grind
  have p := (pair_id (signed t r s)).1
  rw [pair_signed] at p
  change 12*t*t = _ at p
  obtain ⟨_,_,_,q⟩ := triple_id (signed t r s)
  have c := (triple_id (signed t r s)).1
  rw [triple_signed] at q c
  change 0 = _ at c
  simp [total,mass,Join.mk,Family.iso] at q
  refine ⟨⟨norm,by unfold Family.Q; grind⟩,?_⟩
  intro hs
  have z := hs.2 r s
  rw [signed_value,if_pos ⟨rfl,rfl⟩] at z
  grind

theorem all_offsets (r s : Z) :
    ∃ t : R, 0<t ∧ 6*t=1 ∧ ord (point (R:=R)) ∧ ¬quant (point (R:=R)) ∧
      quant (signed t r s) ∧ ¬ord (signed t r s) ∧
      ∀ i j n m, 0<n → 0<m →
        Reduced.probe (signed t r s) point i j n m = 0 ∧
        Reduced.probe point (signed t r s) i j n m = (if i=r ∧ j=s then -2*t else t) := by
  let t : R := 1/6
  have h : 6*t=1 := by
    have e := Field.div_mul_cancel (x:=(1:R)) (show (6:R) ≠ 0 by grind)
    unfold t
    grind
  exact ⟨t,by grind,h,point_side.1,point_side.2,(signed_side h r s).1,(signed_side h r s).2,
    fun i j _ _ hn hm => ⟨reverse _ _ _ _ _ _ hn hm,
      (forward _ _ _ hn hm).trans (signed_value _ _ _ _ _)⟩⟩
end ProbeControl
