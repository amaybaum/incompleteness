import Std
open Lean.Grind Std Lean.Grind.OrderedRing
namespace Many
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
variable {V : Type} [Add V] [Sub V]

abbrev Ix (n : Nat) := Fin n → Bool

def prepend {n : Nat} (b : Bool) (i : Ix n) : Ix (n+1) :=
  fun k => Fin.cases b i k

def rest {n : Nat} (i : Ix (n+1)) : Ix n := fun k => i k.succ

def agg : (n : Nat) → (Ix n → R) → R
  | 0, f => f (fun _ => false)
  | n+1, f => agg n (fun i => f (prepend false i)) + agg n (fun i => f (prepend true i))

def width : Nat → R
  | 0 => 1
  | n+1 => width n + width n

def sgn : (n : Nat) → Ix n → Ix n → R
  | 0, _, _ => 1
  | n+1, i, j => if i 0 && j 0 then -sgn n (rest i) (rest j) else sgn n (rest i) (rest j)

def walsh : (n : Nat) → (Ix n → V) → Ix n → V
  | 0, f, _ => f (fun _ => false)
  | n+1, f, i =>
    let x := walsh n (fun j => f (prepend false j)) (rest i)
    let y := walsh n (fun j => f (prepend true j)) (rest i)
    if i 0 then x-y else x+y

structure Frame (V R : Type) [Add V] [Sub V] [Field R] [LE R] where
  B : V → V → R
  plus : ∀ p x y, B p (x+y) = B p x + B p y
  minus : ∀ p x y, B p (x-y) = B p x - B p y
  quad : ∀ x y, B (x+y) (x+y) + B (x-y) (x-y) = 2*(B x x + B y y)
  bound : ∀ (p q : V) (t : R), 2*t*B p q ≤ t*t*B p p + B q q

theorem tail {n : Nat} (b : Bool) (i : Ix n) : rest (prepend b i) = i := by
  funext k
  simp [rest,prepend]

theorem initial {n : Nat} (b : Bool) (i : Ix n) : prepend b i 0 = b := by
  simp [prepend]

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem agg_lin (n : Nat) (a b : R) (f g : Ix n → R) :
    agg n (fun i => a*f i + b*g i) = a*agg n f + b*agg n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [agg]
    rw [ih,ih]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem agg_const (n : Nat) (a : R) : agg n (fun _ => a) = width n * a := by
  induction n with
  | zero => rw [agg,width]; grind
  | succ n ih => rw [agg,ih,width]; grind

theorem mono (n : Nat) (f g : Ix n → R) (h : ∀ i, f i ≤ g i) :
    agg n f ≤ agg n g := by
  induction n with
  | zero => exact h _
  | succ n ih =>
    rw [agg,agg]
    have a := ih (fun i => f (prepend true i)) _ (fun i => h (prepend true i))
    have b := ih (fun i => f (prepend false i)) _ (fun i => h (prepend false i))
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem energy (q : Frame V R) (n : Nat) (f : Ix n → V) :
    agg n (fun i => q.B (walsh n f i) (walsh n f i)) =
    width n * agg n (fun i => q.B (f i) (f i)) := by
  induction n with
  | zero => simp only [agg,walsh,width]; grind
  | succ n ih =>
    let a := fun j => f (prepend false j)
    let b := fun j => f (prepend true j)
    let x := walsh n a
    let y := walsh n b
    rw [agg,agg,width]
    simp only [walsh,initial,tail,Bool.false_eq_true,↓reduceIte]
    change agg n (fun i => q.B (x i+y i) (x i+y i)) +
          agg n (fun i => q.B (x i-y i) (x i-y i)) = _
    have eq : (fun i => 1*q.B (x i+y i) (x i+y i) + 1*q.B (x i-y i) (x i-y i)) =
        (fun i => 2*q.B (x i) (x i) + 2*q.B (y i) (y i)) := by
      funext i
      have p := q.quad (x i) (y i)
      grind
    have h := congrArg (agg n) eq
    rw [agg_lin,agg_lin] at h
    dsimp [x,y,a,b] at h ⊢
    rw [ih,ih] at h
    grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem scored (q : Frame V R) (n : Nat) (f : Ix n → V) (p : V) (i : Ix n)
    (h : ∀ j, 2*q.B p (f j) = sgn n i j) :
    2*q.B p (walsh n f i) = width n := by
  -- signed induction is needed for the negative half
  suffices key : ∀ k (g : Ix k → V) (r : Ix k) (t : R),
      (∀ j, 2*q.B p (g j) = t*sgn k r j) → 2*q.B p (walsh k g r) = t*width k by
    have w := key n f i 1 (fun j => by rw [h]; grind)
    grind
  intro k
  induction k with
  | zero =>
    intro g r t e
    rw [walsh,e,sgn,width]
  | succ k ih =>
    intro g r t e
    have e0 := ih (fun j => g (prepend false j)) (rest r) t (by
      intro j
      rw [e,sgn,tail,initial]
      simp)
    rw [walsh,width]
    cases u : r 0 with
    | false =>
      have e1 := ih (fun j => g (prepend true j)) (rest r) t (by
        intro j
        rw [e,sgn,tail,initial,u]
        simp)
      simp only [Bool.false_eq_true,↓reduceIte,q.plus]
      grind
    | true =>
      have e1 := ih (fun j => g (prepend true j)) (rest r) (-t) (by
        intro j
        rw [e,sgn,tail,initial,u]
        simp only [Bool.and_self,↓reduceIte]
        grind)
      simp only [↓reduceIte,q.minus]
      grind

theorem impossible (q : Frame V R) (p f : Ix 3 → V)
    (P : ∀ i, q.B (p i) (p i) ≤ 1) (F : ∀ i, q.B (f i) (f i) ≤ 1) :
    ¬ ∀ i j, 2*q.B (p i) (f j) = sgn 3 i j := by
  intro hit
  have A := mono 3 (fun _ => (3:R)*width 3) (fun i => 9*1 + 1*q.B (walsh 3 f i) (walsh 3 f i)) (by
    intro i
    have e := scored q 3 f (p i) i (hit i)
    have b := q.bound (p i) (walsh 3 f i) 3
    have a := P i
    grind)
  rw [agg_const,agg_lin,agg_const,energy] at A
  have B := mono 3 (fun i => q.B (f i) (f i)) (fun _ => 1) F
  rw [agg_const] at B
  have w : (width 3:R)=8 := by simp only [width]; grind
  rw [w] at A B
  grind

end Many
