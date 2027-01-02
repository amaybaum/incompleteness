import Std

namespace HorizonArea

/-- The sum of the first n terms, indexed from zero. -/
def rows (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => rows a n + a n

theorem rows_bound (a : Nat → Nat) (n m : Nat) (h : ∀ j, j < n → a j ≤ m) :
    rows a n ≤ n * m := by
  induction n with
  | zero => simp [rows]
  | succ n ih =>
    rw [rows, Nat.succ_mul]
    exact Nat.add_le_add (ih fun j hj => h j (by omega)) (h n (by omega))

/-- Adaptive input tree with total q-ary price at most B per branch, L leaves.
    A fork with d transmitted symbols has n possible responses. -/
inductive Fits (q : Nat) : Nat → Nat → Prop
  | stop (B : Nat) : Fits q B 1
  | ask (d n B : Nat) (a : Nat → Nat) (arity : n ≤ q^d)
      (sub : ∀ j, j < n → Fits q B (a j)) : Fits q (d+B) (rows a n)

theorem transcript {q B L : Nat} (hq : q ≥ 1) (tree : Fits q B L) :
    L ≤ q^B := by
  induction tree with
  | stop B => exact Nat.pow_pos hq
  | ask d n b a har _ ih =>
    rw [Nat.pow_add]
    exact Nat.le_trans (rows_bound a n _ ih) (Nat.mul_le_mul_right _ har)

/-- Positions relative to the centre of a cubic causal diamond. -/
def inside (n t x y z : Int) : Prop :=
  -t ≤ x ∧ x ≤ t ∧ -t ≤ y ∧ y ≤ t ∧ -t ≤ z ∧ z ≤ t ∧
  t - 6*n ≤ x ∧ x ≤ 6*n-t ∧ t - 6*n ≤ y ∧ y ≤ 6*n-t ∧
  t - 6*n ≤ z ∧ z ≤ 6*n-t

def pos (n i t : Int) : Int := t - 2*(n+i)

theorem passage (n i y z t : Int) (i0 : 0 ≤ i) (i1 : i < n)
    (y0 : 0 ≤ y) (y1 : y < n) (z0 : 0 ≤ z) (z1 : z < n) :
    inside n t (pos n i t) y z ↔ n+i ≤ t ∧ t ≤ 4*n+i := by
  unfold inside pos
  omega

theorem faces (n i : Int) (i0 : 0 ≤ i) (i1 : i < n) :
    pos n i (n+i) = -(n+i) ∧ n+i < 3*n ∧ 3*n < 4*n+i ∧
    pos n i (4*n+i) = 6*n-(4*n+i) := by
  unfold pos
  omega

abbrev Field := Int → Int → Int → Bool
def run (u : Field) (t x y z : Int) : Bool := u (x-t) y z

theorem shift (u : Field) (t x y z : Int) :
    run u (t+1) x y z = run u t (x-1) y z := by
  unfold run
  rw [show x-(t+1) = x-1-t by omega]

theorem inverse (u : Field) (t x y z : Int) :
    run (run u t) (-t) x y z = u x y z := by
  unfold run
  rw [show x- -t-t = x by omega]

def encode (n : Int) (msg : Field) (x y z : Int) : Bool :=
  if x % 2 = 0 ∧ 0 ≤ (-x)/2-n ∧ (-x)/2-n < n ∧
      0 ≤ y ∧ y < n ∧ 0 ≤ z ∧ z < n then msg ((-x)/2-n) y z else false

theorem decode (n i y z t : Int) (msg : Field) (i0 : 0 ≤ i) (i1 : i < n)
    (y0 : 0 ≤ y) (y1 : y < n) (z0 : 0 ≤ z) (z1 : z < n) :
    run (encode n msg) t (pos n i t) y z = msg i y z := by
  unfold run encode pos
  split
  · rw [show (-(t-2*(n+i)-t))/2-n = i by omega]
  · omega

/-- A cubic number of bits outruns any fixed multiple K of 216n²+2. -/
theorem exceeds (K n : Nat) (h : 218*K < n) :
    K * (216 * (n*n) + 2) < n * (n*n) := by
  have p : 0 < n*n := Nat.mul_pos (by omega) (by omega)
  have q : 216*(n*n)+2 ≤ 218*(n*n) := by omega
  apply Nat.lt_of_le_of_lt (Nat.mul_le_mul_left K q)
  rw [← Nat.mul_assoc, Nat.mul_comm K 218]
  exact Nat.mul_lt_mul_of_pos_right h p

/-- A deterministic predictor, arbitrary previous layer and column. -/
abbrev Predict (C : Type) := Nat → (C → Bool) → C → Bool

def layers {C : Type} (p : Predict C) (seed : C → Bool)
    (err : Nat → C → Bool) : Nat → C → Bool
  | 0 => seed
  | i+1 => fun c => (p i (layers p seed err i) c) ^^ (err i c)

def recover {C : Type} (p : Predict C) (records : Nat → C → Bool)
    (i : Nat) (c : C) : Bool :=
  (p i (records i) c) ^^ (records (i+1) c)

theorem recover_err {C : Type} (p : Predict C) (seed : C → Bool)
    (err : Nat → C → Bool) (i : Nat) (c : C) :
    recover p (layers p seed err) i c = err i c := by
  unfold recover
  rw [layers]
  dsimp only
  cases p i (layers p seed err i) c <;> cases err i c <;> rfl

theorem reconstruct {C : Type} (p : Predict C) (records : Nat → C → Bool)
    (i : Nat) : layers p (records 0) (recover p records) i = records i := by
  induction i with
  | zero => rfl
  | succ j ih =>
    rw [layers, ih]
    funext c
    unfold recover
    cases p j (records j) c <;> cases records (j+1) c <;> rfl

#print axioms recover_err
#print axioms reconstruct
#print axioms transcript
#print axioms passage
#print axioms faces
#print axioms shift
#print axioms inverse
#print axioms decode
#print axioms exceeds
end HorizonArea
