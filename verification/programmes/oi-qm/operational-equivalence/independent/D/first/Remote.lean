/-!
A standalone proof in Lean's core language. Entries may be complex.
Rows of the joint matrix use (retained, read) order. All sums run over
explicit lists. No hypothesis about selective dynamics of the read part.
-/
namespace Remote

class Scalars (C : Type) extends Add C, Mul C, Zero C, One C where
  zeroAdd : ∀ a : C, 0 + a = a
  addZero : ∀ a : C, a + 0 = a
  addAssoc : ∀ a b c : C, a + b + c = a + (b + c)
  addComm : ∀ a b : C, a + b = b + a
  mulZero : ∀ a : C, a * 0 = 0
  mulOne : ∀ a : C, a * 1 = a
  zeroMul : ∀ a : C, 0 * a = 0
  mulAssoc : ∀ a b c : C, a * b * c = a * (b * c)
  mulComm : ∀ a b : C, a * b = b * a
  mulAdd : ∀ a b c : C, a * (b + c) = a * b + a * c

open Scalars
variable {C I J P : Type} [Scalars C]
abbrev Mat (I C : Type) := I → I → C

def total : List I → (I → C) → C
  | [], _ => 0
  | a :: xs, f => f a + total xs f

theorem sum_eq (xs : List I) {f g : I → C} (h : ∀ a, f a = g a) :
    total xs f = total xs g := congrArg _ (funext h)

theorem sum_zero (xs : List I) : total xs (fun _ => (0 : C)) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [total, ih, zeroAdd]

theorem sum_add (xs : List I) (f g : I → C) :
    total xs (fun a => f a + g a) = total xs f + total xs g := by
  induction xs with
  | nil => exact (zeroAdd _).symm
  | cons a xs ih =>
    rw [total, total, total, ih]
    rw [addAssoc, ← addAssoc (g a), addComm (g a) (total xs f), addAssoc, addAssoc]

theorem times_sum (xs : List I) (f : I → C) (c : C) :
    c * total xs f = total xs (fun a => c * f a) := by
  induction xs with
  | nil => exact mulZero _
  | cons a xs ih => rw [total, total, mulAdd, ih]

theorem sum_times (xs : List I) (f : I → C) (c : C) :
    total xs f * c = total xs (fun a => f a * c) := by
  rw [mulComm, times_sum]
  exact sum_eq xs (fun _ => mulComm _ _)

theorem swap (xs : List I) (ys : List J) (f : I → J → C) :
    total xs (fun x => total ys (f x)) = total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil => exact (sum_zero ys).symm
  | cons a xs ih =>
    simp only [total, sum_add, ih]

def pair (xs : List I) (D E : Mat I C) : C :=
  total xs (fun i => total xs (fun j => D i j * E j i))

def joint (xs : List I) (ys : List J) (D : Mat (I × J) C) (E : Mat I C) (F : Mat J C) : C :=
  total xs (fun i => total ys (fun a => total xs (fun j => total ys (fun b =>
    D (i,a) (j,b) * (E j i * F b a)))))

/-- Entry expansion of the partial trace after left multiplication by I ⊗ F. -/
def cut (ys : List J) (F : Mat J C) (D : Mat (I × J) C) : Mat I C :=
  fun i j => total ys (fun a => total ys (fun b => F a b * D (i,b) (j,a)))

theorem dual (xs : List I) (ys : List J) (D : Mat (I × J) C) (E : Mat I C) (F : Mat J C) :
    pair xs (cut ys F D) E = joint xs ys D E F := by
  unfold pair joint cut
  apply sum_eq
  intro i
  rw [← swap xs ys (fun j a => total ys (fun b => D (i,a) (j,b) * (E j i * F b a)))]
  apply sum_eq
  intro j
  simp only [sum_times]
  rw [swap ys ys]
  apply sum_eq
  intro a
  apply sum_eq
  intro b
  rw [mulComm (F b a), mulAssoc, mulComm (F b a)]

/-- No division needed. Each matrix unit will be synthesized in this
    algebraic span. Its terms need not be laboratory operations. -/
inductive Span (E : P → Mat I C) : Mat I C → Prop where
  | basic (p : P) : Span E (E p)
  | zero : Span E (fun _ _ => 0)
  | plus {A B} : Span E A → Span E B → Span E (fun i j => A i j + B i j)
  | scale (c : C) {A} : Span E A → Span E (fun i j => A i j * c)

theorem extend (xs : List I) (D D' : Mat I C) (E : P → Mat I C)
    (h : ∀ p, pair xs D (E p) = pair xs D' (E p)) {A} (ha : Span E A) :
    pair xs D A = pair xs D' A := by
  induction ha with
  | basic p => exact h p
  | zero => simp only [pair, mulZero, sum_zero]
  | plus _ _ ih ik =>
    unfold pair at *
    simp only [mulAdd, sum_add, ih, ik]
  | scale c _ ih =>
    unfold pair at *
    simp only [← mulAssoc, ← sum_times, ih]

theorem extract [DecidableEq I] (xs : List I) (a : I) (v : C) :
    xs.Nodup → a ∈ xs → total xs (fun i => if i = a then v else 0) = v := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    intro hd hm
    obtain ⟨hn, ht⟩ := List.nodup_cons.mp hd
    rcases List.mem_cons.mp hm with h | h
    · subst x
      have away (ys : List I) (h : a ∉ ys) :
          total ys (fun i => if i = a then v else 0) = 0 := by
        induction ys with
        | nil => rfl
        | cons y ys hy =>
          have he : y ≠ a := fun e => h (List.mem_cons.mpr (.inl e.symm))
          rw [total, if_neg he, zeroAdd, hy (fun H => h (List.mem_cons.mpr (.inr H)))]
      rw [total, if_pos rfl, away _ hn, addZero]
    · have ne : x ≠ a := fun e => hn (e.symm ▸ h)
      rw [total, if_neg ne, zeroAdd, ih ht h]

def unit [DecidableEq I] (a b : I) : Mat I C :=
  fun i j => if i = a then if j = b then 1 else 0 else 0

theorem unit_read [DecidableEq I] (xs : List I) (hd : xs.Nodup) (hc : ∀ a, a ∈ xs)
    (D : Mat I C) (a b : I) : pair xs D (unit b a) = D a b := by
  unfold pair unit
  refine Eq.trans ?_ (extract xs a (D a b) hd (hc a))
  apply sum_eq
  intro i
  by_cases hi : i = a
  · subst i
    simp only []
    refine Eq.trans ?_ (extract xs b (D a b) hd (hc b))
    apply sum_eq
    intro j
    by_cases hj : j = b <;> simp [hj, mulOne, mulZero]
  · simp [hi, mulZero, sum_zero]

theorem separate [DecidableEq I] (xs : List I) (hd : xs.Nodup) (hc : ∀ a, a ∈ xs)
    (E : P → Mat I C) (frame : ∀ a b, Span E (unit a b)) (D D' : Mat I C)
    (h : ∀ p, pair xs D (E p) = pair xs D' (E p)) : D = D' := by
  funext a b
  have eq := extend xs D D' E h (frame b a)
  rwa [unit_read xs hd hc, unit_read xs hd hc] at eq

/-- Probe weights plus the joint-reading rule determine the entire retained matrix. -/
theorem remote [DecidableEq I] (xs : List I) (hd : xs.Nodup) (hc : ∀ a, a ∈ xs)
    (ys : List J) (E : P → Mat I C) (frame : ∀ a b, Span E (unit a b))
    (F : Mat J C) (D : Mat (I × J) C) (out : Mat I C)
    (after before : P → C)
    (bornOut : ∀ p, after p = pair xs out (E p))
    (bornIn : ∀ p, before p = joint xs ys D (E p) F)
    (valJoint : ∀ p, before p = after p) :
    out = cut ys F D := by
  apply separate xs hd hc E frame
  intro p
  rw [dual, ← bornIn, valJoint, bornOut]
end Remote

#print axioms Remote.dual
#print axioms Remote.separate
#print axioms Remote.remote

namespace Remote
open Scalars
variable {C I J P Q : Type} [Scalars C]

def tensor (A : Mat I C) (B : Mat J C) : Mat (I × J) C :=
  fun i j => A i.1 j.1 * B i.2 j.2

def product (E : P → Mat I C) (F : Q → Mat J C) : P × Q → Mat (I × J) C :=
  fun p => tensor (E p.1) (F p.2)

theorem plus_times (a b c : C) : (a + b) * c = a * c + b * c := by
  rw [mulComm, mulAdd, mulComm c, mulComm c]

theorem scale_times (a b c : C) : a * b * c = a * c * b := by
  rw [mulAssoc, mulComm b, mulAssoc]

theorem span_product {E : P → Mat I C} {F : Q → Mat J C}
    {A B} (ha : Span E A) (hb : Span F B) : Span (product E F) (tensor A B) := by
  induction ha with
  | basic p =>
    induction hb with
    | basic q => exact Span.basic (p,q)
    | zero => unfold tensor; simp only [mulZero]; exact Span.zero
    | plus _ _ h k => unfold tensor; simp only [mulAdd]; exact .plus h k
    | scale c _ h => unfold tensor; simp only [← mulAssoc]; exact .scale c h
  | zero => unfold tensor; simp only [zeroMul]; exact Span.zero
  | plus _ _ h k => unfold tensor; simp only [plus_times]; exact .plus h k
  | scale c _ h =>
    unfold tensor
    simp only [scale_times _ c]
    exact .scale c h

theorem frame_product [DecidableEq I] [DecidableEq J] {E : P → Mat I C} {F : Q → Mat J C}
    (he : ∀ a b, Span E (unit a b)) (hf : ∀ a b, Span F (unit a b))
    (a b : I × J) : Span (product E F) (unit a b) := by
  have hu : unit (C := C) a b = tensor (unit a.1 b.1) (unit a.2 b.2) := by
    funext x y
    by_cases h : x.1 = a.1 <;> by_cases k : x.2 = a.2 <;>
      by_cases h' : y.1 = b.1 <;> by_cases k' : y.2 = b.2 <;>
      simp [unit, tensor, Prod.ext_iff, h, k, h', k', mulZero, mulOne]
  rw [hu]
  exact span_product (he _ _) (hf _ _)

inductive Probe where
  | z0 | z1 | x | y

def balanced (h u v : C) : Mat Bool C := fun a b =>
  if a = b then h else if a then v else u

/-- h = 1/2, n = -1 and t = i in the complex interpretation.
    The Y+ ket is (1,i)/√2, hence its 01 entry is -i/2. -/
def four (h n t : C) : Probe → Mat Bool C
  | .z0 => unit false false
  | .z1 => unit true true
  | .x => balanced h h h
  | .y => balanced h (h * (t * n)) (h * t)

theorem frame_four (h n t : C) (half : h + h = 1) (neg : h + h * n = 0)
    (sq : t * t = n) (nn : n * n = 1) (a b : Bool) :
    Span (four h n t) (unit a b) := by
  have diag := Span.scale (h * n) (Span.plus (Span.basic (E := four h n t) .z0) (Span.basic .z1))
  have x := Span.plus (Span.basic .x) diag
  have y := Span.plus (Span.basic .y) diag
  have e : t * (n * t) = 1 := by rw [mulComm n, ← mulAssoc, sq, nn]
  have en : t * (n * (t * n)) = n := by rw [← mulAssoc n, ← mulAssoc, e, mulComm, mulOne]
  have ne : t * (t * n) = 1 := by rw [← mulAssoc, sq, nn]
  have oneTimes (a : C) : 1 * a = a := by rw [mulComm, mulOne]
  cases a <;> cases b
  · exact Span.basic (E := four h n t) .z0
  · have k := Span.plus x (Span.scale t y)
    suffices he : (unit false true : Mat Bool C) =
        fun i j => (four h n t .x i j + (four h n t .z0 i j + four h n t .z1 i j) * (h * n)) +
          (four h n t .y i j + (four h n t .z0 i j + four h n t .z1 i j) * (h * n)) * t by
      rw [he]
      exact k
    funext i j
    cases i <;> cases j <;>
      simp [four, unit, balanced, addZero, zeroAdd, oneTimes, mulOne, zeroMul, neg, half, mulAssoc, sq, e]
  · have k := Span.plus x (Span.scale (t * n) y)
    suffices he : (unit true false : Mat Bool C) =
        fun i j => (four h n t .x i j + (four h n t .z0 i j + four h n t .z1 i j) * (h * n)) +
          (four h n t .y i j + (four h n t .z0 i j + four h n t .z1 i j) * (h * n)) * (t * n) by
      rw [he]
      exact k
    funext i j
    cases i <;> cases j <;>
      simp [four, unit, balanced, addZero, zeroAdd, oneTimes, mulOne, zeroMul, neg, half, mulAssoc, en, ne]
  · exact Span.basic (E := four h n t) .z1
end Remote

#print axioms Remote.frame_four
#print axioms Remote.frame_product

namespace Remote
open Scalars
variable {C I J : Type} [Scalars C]

def ident [DecidableEq I] : Mat I C := fun i j => if i = j then 1 else 0
def trace (xs : List I) (D : Mat I C) := total xs (fun i => D i i)
def plus (A B : Mat I C) : Mat I C := fun i j => A i j + B i j
def scale (p : C) (A : Mat I C) : Mat I C := fun i j => p * A i j
def forget (ys : List J) (D : Mat (I × J) C) : Mat I C :=
  fun i j => total ys (fun a => D (i,a) (j,a))

theorem trace_pair [DecidableEq I] (xs : List I) (hd : xs.Nodup) (hc : ∀ i, i ∈ xs)
    (D : Mat I C) : pair xs D ident = trace xs D := by
  unfold pair trace ident
  apply sum_eq
  intro i
  refine Eq.trans ?_ (extract xs i (D i i) hd (hc i))
  apply sum_eq
  intro j
  by_cases h : j = i <;> simp [h, mulZero, mulOne]

theorem mass [DecidableEq I] (xs : List I) (hd : xs.Nodup) (hc : ∀ i, i ∈ xs)
    (ys : List J) (D : Mat (I × J) C) (F : Mat J C) :
    trace xs (cut ys F D) = joint xs ys D ident F := by
  rw [← trace_pair xs hd hc, dual]

theorem ignore [DecidableEq J] (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (D : Mat (I × J) C) : cut ys ident D = forget ys D := by
  funext i j
  unfold cut ident forget
  apply sum_eq
  intro a
  refine Eq.trans ?_ (extract ys a (D (i,a) (j,a)) hd (hc a))
  apply sum_eq
  intro b
  rw [mulComm]
  by_cases h : b = a
  · simp [h, mulOne]
  · simp [h, Ne.symm h, mulZero]

theorem complementary [DecidableEq J] (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (D : Mat (I × J) C) (F G : Mat J C) (sumFG : plus F G = ident) :
    plus (cut ys F D) (cut ys G D) = forget ys D := by
  rw [← ignore ys hd hc, ← sumFG]
  funext i j
  simp only [cut, plus, plus_times, sum_add]

theorem total_mass [DecidableEq J] (xs : List I) (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (D : Mat (I × J) C) (F G : Mat J C) (sumFG : plus F G = ident) :
    trace xs (cut ys F D) + trace xs (cut ys G D) =
      total xs (fun i => total ys (fun a => D (i,a) (i,a))) := by
  have h := congrArg (trace xs) (complementary ys hd hc D F G sumFG)
  simpa only [trace, plus, forget, sum_add] using h

/-- The cone witness is the image of condR_mem, with a trace-one state. -/
theorem cone_mass (xs : List I) (D A : Mat I C) (p : C) (hd : D = scale p A) (ha : trace xs A = 1) :
    trace xs D = p := by
  subst D
  unfold trace at *
  unfold scale
  rw [← times_sum, ha, mulOne]

theorem cone_zero (xs : List I) (D A : Mat I C) (p : C) (hd : D = scale p A) (ha : trace xs A = 1)
    (hz : trace xs D = 0) : D = fun _ _ => 0 := by
  rw [cone_mass xs D A p hd ha] at hz
  rw [hd, hz]
  funext i j
  exact zeroMul _

section Measured
variable [DecidableEq J]

/-- A separate assumption for the *full* readout, beyond remote agreement. -/
def supported (k : J) (Y : Mat (I × J) C) : Prop :=
  ∀ i j a b, ¬(a = k ∧ b = k) → Y (i,a) (j,b) = 0

def insertAt (k : J) (X : Mat I C) : Mat (I × J) C :=
  fun u v => if u.2 = k ∧ v.2 = k then X u.1 v.1 else 0

theorem recover (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (k : J) (X : Mat I C) : forget ys (insertAt k X) = X := by
  funext i j
  simpa only [forget, insertAt, and_self] using extract ys k (X i j) hd (hc k)

theorem supported_unique (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (k : J) (Y : Mat (I × J) C) (hs : supported k Y) :
    Y = insertAt k (forget ys Y) := by
  let X : Mat I C := fun i j => Y (i,k) (j,k)
  have e : Y = insertAt k X := by
    funext u v
    obtain ⟨i,a⟩ := u
    obtain ⟨j,b⟩ := v
    by_cases h : a = k ∧ b = k
    · obtain ⟨rfl, rfl⟩ := h
      simp [insertAt, X]
    · exact (hs i j a b h).trans (if_neg h).symm
  rw [e, recover ys hd hc]

theorem picked (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (k : J) (D : Mat (I × J) C) :
    cut ys (unit k k) D = fun i j => D (i,k) (j,k) := by
  funext i j
  unfold cut unit
  refine Eq.trans ?_ (extract ys k (D (i,k) (j,k)) hd (hc k))
  apply sum_eq
  intro a
  by_cases h : a = k
  · subst a
    simp only []
    refine Eq.trans ?_ (extract ys k (D (i,k) (j,k)) hd (hc k))
    apply sum_eq
    intro b
    rw [mulComm]
    by_cases e : b = k <;> simp [e, mulZero, mulOne]
  · simp [h, zeroMul, sum_zero]

/-- With the support hypothesis and the remote reduction on products,
    the whole matrix on products matches the selector lifted by identity. -/
theorem local_on_products (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (k : J) (op : Mat (I × J) C → Mat (I × J) C)
    (hs : ∀ X Y, supported k (op (tensor X Y)))
    (hr : ∀ X Y, forget ys (op (tensor X Y)) = cut ys (unit k k) (tensor X Y))
    (X : Mat I C) (Y : Mat J C) :
    op (tensor X Y) = tensor X (fun a b => if a = k ∧ b = k then Y k k else 0) := by
  rw [supported_unique ys hd hc k _ (hs X Y), hr, picked ys hd hc]
  funext u v
  by_cases h : u.2 = k ∧ v.2 = k <;> simp [tensor, insertAt, h, mulZero]

/-- A retained pointer reset to any value has exactly the same remote output. -/
theorem reset (ys : List J) (hd : ys.Nodup) (hc : ∀ a, a ∈ ys)
    (k l : J) (D : Mat (I × J) C) :
    forget ys (insertAt l (cut ys (unit k k) D)) = cut ys (unit k k) D :=
  recover ys hd hc _ _
end Measured
end Remote
#print axioms Remote.mass
#print axioms Remote.complementary
#print axioms Remote.total_mass
#print axioms Remote.cone_zero
#print axioms Remote.local_on_products
#print axioms Remote.reset

namespace Remote
open Scalars
variable {C I J R P : Type} [Scalars C]

/-- The input order is ((system, spectator), read). To slice first on
    the spectator, relabel the two final factors in both matrix indices. -/
def move (D : Mat ((I × R) × J) C) : Mat ((I × J) × R) C :=
  fun i j => D ((i.1.1,i.2),i.1.2) ((j.1.1,j.2),j.1.2)

theorem swap_blocks (rs : List R) (ys : List J) (f : R → R → J → J → C) :
    total rs (fun a => total rs (fun b => total ys (fun c => total ys (f a b c)))) =
    total ys (fun c => total ys (fun d => total rs (fun a => total rs (fun b => f a b c d)))) := by
  have e (a : R) :
      total rs (fun b => total ys (fun c => total ys (f a b c))) =
      total ys (fun c => total ys (fun d => total rs (fun b => f a b c d))) := by
    rw [swap rs ys]
    apply sum_eq
    intro c
    exact swap rs ys (fun b d => f a b c d)
  rw [sum_eq rs e, swap rs ys]
  apply sum_eq
  intro c
  exact swap rs ys (fun a d => total rs (fun b => f a b c d))

/-- Conditioning on the spectator commutes with a destructive local read
    of the other factor. No assumption of independent initial states. -/
theorem slices (rs : List R) (ys : List J) (G : Mat R C) (F : Mat J C)
    (D : Mat ((I × R) × J) C) :
    cut rs G (cut ys F D) = cut ys F (cut rs G (move D)) := by
  funext i j
  simp only [cut, times_sum, move]
  rw [swap_blocks rs ys]
  apply sum_eq
  intro c
  apply sum_eq
  intro d
  apply sum_eq
  intro a
  apply sum_eq
  intro b
  rw [← mulAssoc, mulComm (G a b), mulAssoc]

/-- A spectator which evolves before the read has an explicitly transported
    effect. The required duality is an extra physical premise for that clock. -/
theorem evolved_slices (rs : List R) (ys : List J) (G : Mat R C) (F : Mat J C)
    (D : Mat ((I × R) × J) C)
    (evolve : Mat ((I × R) × J) C → Mat ((I × R) × J) C)
    (pull : Mat R C → Mat R C)
    (evolution : cut rs G (move (evolve D)) = cut rs (pull G) (move D)) :
    cut rs G (cut ys F (evolve D)) = cut ys F (cut rs (pull G) (move D)) := by
  rw [slices, evolution]

/-- Agreement of all reference slices from a spanning set of effects
    suffices for equality of joint outputs. -/
theorem from_slices [DecidableEq R] (rs : List R) (hd : rs.Nodup) (hc : ∀ a, a ∈ rs)
    (G : P → Mat R C) (frame : ∀ a b, Span G (unit a b))
    (D D' : Mat (I × R) C) (h : ∀ p, cut rs (G p) D = cut rs (G p) D') : D = D' := by
  have e (A : Mat (I × R) C) (i j : I) (g : Mat R C) :
      cut rs g A i j = pair rs (fun a b => A (i,a) (j,b)) g := by
    unfold cut pair
    rw [swap rs rs]
    apply sum_eq
    intro a
    apply sum_eq
    intro b
    exact mulComm _ _
  funext u v
  obtain ⟨i,a⟩ := u
  obtain ⟨j,b⟩ := v
  have w : (fun a b => D (i,a) (j,b)) = (fun a b => D' (i,a) (j,b)) := by
    apply separate rs hd hc G frame
    intro p
    rw [← e D i j, ← e D' i j, h p]
  exact congrFun (congrFun w a) b

/-- A physical update matching its independently checked reference slices
    has the predicted whole retained branch on that input. -/
theorem transfer [DecidableEq R] (rs : List R) (hd : rs.Nodup) (hc : ∀ a, a ∈ rs)
    (G : P → Mat R C) (frame : ∀ a b, Span G (unit a b))
    (ys : List J) (F : Mat J C) (D : Mat ((I × R) × J) C) (out : Mat (I × R) C)
    (evolve : Mat ((I × R) × J) C → Mat ((I × R) × J) C) (pull : Mat R C → Mat R C)
    (motion : ∀ p, cut rs (G p) (move (evolve D)) = cut rs (pull (G p)) (move D))
    (physical : ∀ p, cut rs (G p) out = cut ys F (cut rs (pull (G p)) (move D))) :
    out = cut ys F (evolve D) := by
  apply from_slices rs hd hc G frame
  intro p
  exact (physical p).trans (evolved_slices _ _ _ _ _ _ _ (motion p)).symm
end Remote
#print axioms Remote.slices
#print axioms Remote.evolved_slices
#print axioms Remote.from_slices
#print axioms Remote.transfer

namespace Remote
open Scalars
variable {C I J P Q S Z : Type} [Scalars C]

/-- A fixed choice of both state maps and effects, with the same test labels.
    Joint Born is in retained-first product indices after the one relabelling. -/
structure Row (xs : List I) (ys : List J) (P Q S Z : Type) (C : Type) [Scalars C] where
  rho : S → Mat I C
  rhoJoint : Z → Mat (I × J) C
  eff : P → Mat I C
  effRight : Q → Mat J C
  val : P → S → C
  valJoint : P → Q → Z → C
  condR : Q → Z → S
  outcome : ∀ e f z, valJoint e f z = val e (condR f z)
  born : ∀ e x, val e x = pair xs (rho x) (eff e)
  bornJoint : ∀ e f z, valJoint e f z = joint xs ys (rhoJoint z) (eff e) (effRight f)

variable {xs : List I} {ys : List J}
theorem Row.condition [DecidableEq I] (M : Row xs ys P Q S Z C)
    (hd : xs.Nodup) (hc : ∀ i, i ∈ xs) (frame : ∀ a b, Span M.eff (unit a b))
    (f : Q) (z : Z) :
    M.rho (M.condR f z) = cut ys (M.effRight f) (M.rhoJoint z) :=
  remote xs hd hc ys _ frame _ _ _ (fun e => M.val e (M.condR f z))
    (fun e => M.valJoint e f z) (fun e => M.born e _) (fun e => M.bornJoint e f z)
    (fun e => M.outcome e f z)

theorem pair_comm (xs : List I) (D E : Mat I C) : pair xs D E = pair xs E D := by
  unfold pair
  rw [swap xs xs]
  apply sum_eq
  intro i
  apply sum_eq
  intro j
  exact mulComm _ _

/-- Complementarity can be recovered for arbitrary witnesses from the
    complementary probability law on a spanning family of *inputs*. -/
theorem effect_sum [DecidableEq J] (hd : ys.Nodup) (hc : ∀ i, i ∈ ys)
    (A : P → Mat J C) (frame : ∀ a b, Span A (unit a b))
    (F G : Mat J C) (h : ∀ p, pair ys (A p) F + pair ys (A p) G = trace ys (A p)) :
    plus F G = ident := by
  apply separate ys hd hc A frame
  intro p
  rw [pair_comm, pair_comm ys ident, trace_pair ys hd hc, ← h]
  simp only [pair, plus, mulAdd, sum_add]

theorem Row.branches [DecidableEq I] [DecidableEq J] (M : Row xs ys P Q S Z C)
    (hd : xs.Nodup) (hc : ∀ i, i ∈ xs) (jd : ys.Nodup) (jc : ∀ j, j ∈ ys)
    (frame : ∀ a b, Span M.eff (unit a b)) (f g : Q) (z : Z)
    (sumFG : plus (M.effRight f) (M.effRight g) = ident) :
    let A := M.rho (M.condR f z)
    let B := M.rho (M.condR g z)
    plus A B = forget ys (M.rhoJoint z) ∧
    trace xs A + trace xs B = total xs (fun i => total ys (fun a => M.rhoJoint z (i,a) (i,a))) := by
  dsimp only
  rw [M.condition hd hc frame f, M.condition hd hc frame g]
  exact ⟨complementary _ jd jc _ _ _ sumFG, total_mass _ _ jd jc _ _ _ sumFG⟩

theorem Row.substitute [DecidableEq I] (M : Row xs ys P Q S Z C)
    (hd : xs.Nodup) (hc : ∀ i, i ∈ xs) (frame : ∀ a b, Span M.eff (unit a b))
    (z z' : Z) (f : Q) (h : M.rhoJoint z = M.rhoJoint z') :
    M.rho (M.condR f z) = M.rho (M.condR f z') := by
  rw [M.condition hd hc frame f z, M.condition hd hc frame f z', h]
end Remote
#print axioms Remote.Row.condition
#print axioms Remote.effect_sum
#print axioms Remote.Row.branches
#print axioms Remote.Row.substitute
