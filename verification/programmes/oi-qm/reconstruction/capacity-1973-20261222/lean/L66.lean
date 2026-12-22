import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Columns correspond to compatible transcript events. P i t is the mass
   of column t on input i. Joint prior weights can be absorbed in P.
   For unweighted conditional rows the score is n times uniform success. -/
namespace FiniteGuess

variable {I T U : Type} {R : Type} [Field R]

def total (xs : List T) (f : T → R) : R :=
  match xs with
  | [] => 0
  | x::rest => f x + total rest f

theorem plus (xs : List T) (f g : T → R) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total, ih]; grind

theorem scale (xs : List T) (f : T → R) (a : R) :
    total xs (fun x => a * f x) = a * total xs f := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total, ih]; grind

theorem agree (xs : List T) {f g : T → R} (h : ∀ x ∈ xs, f x = g x) :
    total xs f = total xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [total]
    rw [h x (by simp), ih (fun z hz => h z (by simp [hz]))]

theorem swap (xs : List T) (ys : List U) (f : T → U → R) :
    total xs (fun x => total ys (f x)) =
    total ys (fun y => total xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    simp only [total]
    induction ys with
    | nil => rfl
    | cons y ys ih => simp only [total]; grind
  | cons x xs ih =>
    simp only [total, ih]
    exact (plus ys (f x) (fun y => total xs (fun z => f z y))).symm

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem mono (xs : List T) {f g : T → R} (h : ∀ x ∈ xs, f x ≤ g x) :
    total xs f ≤ total xs g := by
  induction xs with
  | nil => exact le_refl _
  | cons x xs ih =>
    have ht := ih (fun z hz => h z (by simp [hz]))
    have hx := h x (by simp)
    simp only [total]
    grind

def kernel (xs : List T) (ys : List U) (K : T → U → R) :=
  ∀ x ∈ xs, (∀ y ∈ ys, 0 ≤ K x y) ∧ total ys (K x) = 1

def push (xs : List T) (P : I → T → R) (K : T → U → R) (i : I) (y : U) :=
  total xs (fun x => P i x * K x y)

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem mass (xs : List T) (ys : List U) (p : T → R)
    {K : T → U → R} (h : kernel xs ys K) :
    total ys (fun y => total xs (fun x => p x * K x y)) = total xs p := by
  rw [← swap xs ys (fun x y => p x * K x y)]
  apply agree
  intro x hx
  rw [scale ys (K x), (h x hx).2]
  grind

theorem composite {is : List I} {xs : List T} {ys : List U}
    {P : I → T → R} {K : T → U → R} (hp : kernel is xs P) (hk : kernel xs ys K) :
    kernel is ys (push xs P K) := by
  intro i hi
  constructor
  · intro y hy
    have h : ∀ x ∈ xs, 0 ≤ P i x * K x y :=
      fun x hx => mul_nonneg ((hp i hi).1 x hx) ((hk x hx).1 y hy)
    unfold push
    clear hp hk hi
    induction xs with
    | nil => exact le_refl _
    | cons x xs ih =>
      have ht := ih (fun z hz => h z (by simp [hz]))
      have hx := h x (by simp)
      simp only [total]
      grind
  · exact (mass xs ys (P i) hk).trans (hp i hi).2

variable [DecidableLE R]

def pick (f : I → R) (a : I) : List I → I
  | [] => a
  | i::is => if f i ≤ f (pick f a is) then pick f a is else i

omit [Field R] [OrderedRing R] in
theorem top (f : I → R) (a : I) (is : List I) :
    pick f a is ∈ a::is ∧ ∀ i ∈ a::is, f i ≤ f (pick f a is) := by
  induction is with
  | nil => simp [pick]
  | cons b is ih =>
    obtain ⟨h,hmax⟩ := ih
    rw [pick]
    simp only [List.mem_cons] at *
    split <;> grind

def best (a : I) (is : List I) (P : I → T → R) (x : T) :=
  pick (fun i => P i x) a is

def score (xs : List T) (P : I → T → R) (d : T → I) :=
  total xs (fun x => P (d x) x)

def optimum (a : I) (is : List I) (xs : List T) (P : I → T → R) :=
  score xs P (best a is P)

theorem bayes (a : I) (is : List I) (xs : List T) (P : I → T → R) :
    (∀ x, best a is P x ∈ a::is) ∧
    score xs P (best a is P) = optimum a is xs P ∧
    (∀ d : T → I, (∀ x ∈ xs, d x ∈ a::is) → score xs P d ≤ optimum a is xs P) := by
  refine ⟨fun x => (top (fun i => P i x) a is).1, rfl, ?_⟩
  intro d hd
  exact mono xs (fun x hx => (top (fun i => P i x) a is).2 _ (hd x hx))

/-- If D assigns a probability distribution over guesses to each transcript,
    its correct mass cannot exceed the deterministic optimum. -/
theorem randomized (a : I) (is : List I) (xs : List T) (P : I → T → R)
    {D : T → I → R} (h : kernel xs (a::is) D) :
    total xs (fun x => total (a::is) (fun i => P i x * D x i)) ≤
    optimum a is xs P := by
  apply mono
  intro x hx
  have h1 : total (a::is) (fun i => P (best a is P x) x * D x i) =
      P (best a is P x) x := by
    rw [scale (a::is) (D x), (h x hx).2]
    grind
  exact le_trans (mono (a::is) (fun i hi => mul_le_mul_of_nonneg_right
    ((top (fun j => P j x) a is).2 i hi) ((h x hx).1 i hi))) (le_of_eq h1)

/-- A common stochastic continuation can retain copies, add randomness
    or collapse outcomes. Input-dependent additional supplies are excluded. -/
theorem postprocess (a : I) (is : List I) (xs : List T) (ys : List U)
    (P : I → T → R) {K : T → U → R} (h : kernel xs ys K) :
    optimum a is ys (push xs P K) ≤ optimum a is xs P := by
  let d := best a is (push xs P K)
  let m := fun x => P (best a is P x) x
  have b : ∀ y ∈ ys, push xs P K (d y) y ≤ total xs (fun x => m x * K x y) := by
    intro y hy
    apply mono
    intro x hx
    exact mul_le_mul_of_nonneg_right
      ((top (fun i => P i x) a is).2 (d y) ((bayes a is ys (push xs P K)).1 y))
      ((h x hx).1 y hy)
  exact le_trans (mono ys b) (le_of_eq (mass xs ys m h))

def reveal (i x : Bool) : Rat := if i = x then 1 else 0
def erase (_ : Bool) (_ : Unit) : Rat := 1

theorem strictLoss :
    kernel [false,true] [false,true] reveal ∧
    kernel [false,true] [()] erase ∧
    optimum false [true] [false,true] reveal = 2 ∧
    optimum false [true] [()] (push [false,true] reveal erase) = 1 := by
  refine ⟨?_,?_,?_,?_⟩
  · simp [kernel,total,reveal] <;> grind
  · simp [kernel,total,erase] <;> grind
  · simp [optimum, score, total, best, pick, reveal] <;> grind
  · simp [optimum, score, total, best, pick, reveal, push, erase] <;> grind

#check total
#print axioms total
#check plus
#print axioms plus
#check scale
#print axioms scale
#check agree
#print axioms agree
#check swap
#print axioms swap
#check mono
#print axioms mono
#check kernel
#print axioms kernel
#check push
#print axioms push
#check mass
#print axioms mass
#check composite
#print axioms composite
#check pick
#print axioms pick
#check top
#print axioms top
#check best
#print axioms best
#check score
#print axioms score
#check optimum
#print axioms optimum
#check bayes
#print axioms bayes
#check randomized
#print axioms randomized
#check postprocess
#print axioms postprocess
#check reveal
#print axioms reveal
#check erase
#print axioms erase
#check strictLoss
#print axioms strictLoss

end FiniteGuess
