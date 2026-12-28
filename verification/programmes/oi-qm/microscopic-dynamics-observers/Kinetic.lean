import Std

/-! Point collisions on a cubic lattice. Finite populations only.
No assumption on the trigger for a collision or on reversibility. -/
namespace Kinetic
structure V where
  x : Int
  y : Int
  z : Int
  deriving DecidableEq

def V.plus (u v : V) : V := ⟨u.x + v.x, u.y + v.y, u.z + v.z⟩
def sq (u : V) : Int := u.x*u.x + u.y*u.y + u.z*u.z
def dot (u v : V) : Int := u.x*v.x + u.y*v.y + u.z*v.z
def sqSep (u v : V) : Int :=
  (u.x-v.x)*(u.x-v.x) + (u.y-v.y)*(u.y-v.y) + (u.z-v.z)*(u.z-v.z)
def price (t : Int) (x v : V) : Int :=
  sq ⟨x.x-t*v.x, x.y-t*v.y, x.z-t*v.z⟩

theorem sq_nonneg (u : V) : 0 ≤ sq u := by
  have nn (x : Int) : 0 ≤ x*x := by
    by_cases h : 0 ≤ x
    · exact Int.mul_nonneg h h
    · have m : 0 ≤ -x := by omega
      have hsame : -x * -x = x*x := by grind
      rw [← hsame]
      exact Int.mul_nonneg m m
  exact Int.add_nonneg (Int.add_nonneg (nn u.x) (nn u.y)) (nn u.z)

def mom : List V → V
  | [] => ⟨0,0,0⟩
  | v::vs => v.plus (mom vs)

def energy : List V → Int
  | [] => 0
  | v::vs => sq v + energy vs

abbrev State := List (V × V)
def cloud (x : V) (vs : List V) : State := vs.map (fun v => (x,v))
def K (t : Int) : State → Int
  | [] => 0
  | (x,v)::tail => price t x v + K t tail

theorem price_eq (t : Int) (x : V) (vs : List V) :
    K t (cloud x vs) =
      (vs.length : Int) * sq x - 2*t * dot x (mom vs) + t*t * energy vs := by
  induction vs with
  | nil => simp [cloud, K, mom, dot, energy]
  | cons v vs ih =>
    change price t x v + K t (cloud x vs) = _
    rw [ih]
    simp only [price, sq, energy, dot, V.plus, mom, List.length_cons, Int.natCast_add,
      Int.natCast_one]
    grind

theorem combine (t : Int) (s u : State) : K t (s ++ u) = K t s + K t u := by
  induction s with
  | nil => simp [K]
  | cons a s ih =>
    rcases a with ⟨x,v⟩
    simp only [List.cons_append, K, ih, Int.add_assoc]

theorem perm (t : Int) {s u : State} (h : s.Perm u) : K t s = K t u := by
  induction h with
  | nil => rfl
  | cons a _ ih =>
    rcases a with ⟨x,v⟩
    simp only [K, ih]
  | swap a b =>
    rcases a with ⟨x,v⟩
    rcases b with ⟨y,w⟩
    simp only [K]
    omega
  | trans _ _ ih jh => exact ih.trans jh

inductive Scatter : State → State → Prop
  | here (x : V) (a b : List V) (n : a.length = b.length) (p : mom a = mom b)
      (e : energy a = energy b) : Scatter (cloud x a) (cloud x b)
  | reorder {a b : State} (h : a.Perm b) : Scatter a b
  | together {a b c d} : Scatter a b → Scatter c d → Scatter (a ++ c) (b ++ d)
  | chain {a b c} : Scatter a b → Scatter b c → Scatter a c


theorem collision (t : Int) {a b} (h : Scatter a b) : K t a = K t b := by
  induction h with
  | here x a b n p e => rw [price_eq, price_eq, n, p, e]
  | reorder h => exact perm t h
  | together _ _ ih jh => rw [combine, combine, ih, jh]
  | chain _ _ ih jh => exact ih.trans jh

def fly (a : State) : State := a.map fun (x,v) => (x.plus v, v)

theorem travel (t : Int) (a : State) : K (t+1) (fly a) = K t a := by
  induction a with
  | nil => rfl
  | cons a s ih =>
    rcases a with ⟨x,v⟩
    change price (t+1) (x.plus v) v + K (t+1) (fly s) = price t x v + K t s
    rw [ih]
    simp only [price, sq, V.plus]
    grind

def Law (s : Nat → State) : Prop := ∀ t, ∃ a, Scatter (s t) a ∧ s (t+1) = fly a

theorem invariant (s : Nat → State) (h : Law s) (t : Nat) : K t (s t) = K 0 (s 0) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    obtain ⟨a, hs, he⟩ := h t
    rw [he, Int.natCast_succ, travel, ← collision _ hs, ih]

theorem nonneg (t : Int) (s : State) : 0 ≤ K t s := by
  induction s with
  | nil => exact Int.le_refl _
  | cons a s ih =>
    rcases a with ⟨x,v⟩
    exact Int.add_nonneg (sq_nonneg _) ih

theorem expense (t : Int) (x u v : V) :
    t*t * sqSep u v ≤ 2*(price t x u + price t x v) := by
  let w : V := ⟨2*x.x-t*(u.x+v.x), 2*x.y-t*(u.y+v.y), 2*x.z-t*(u.z+v.z)⟩
  have a : 2*(price t x u + price t x v) = t*t * sqSep u v + sq w := by
    simp only [w, price, sq, sqSep]
    grind
  rw [a]
  have := sq_nonneg w
  omega

theorem encounter {s : Nat → State} (h : Law s) (t : Nat) (x u v : V)
    (l : State) (e : (s t).Perm ((x,u)::(x,v)::l)) :
    (t : Int)*t * sqSep u v ≤ 2 * K 0 (s 0) := by
  rw [← invariant _ h t, perm _ e]
  change _ ≤ 2*(price t x u + (price t x v + K t l))
  have := nonneg t l
  have := expense t x u v
  omega

theorem last_contact {s : Nat → State} (h : Law s) (t : Nat) (x u v : V)
    (l : State) (e : (s t).Perm ((x,u)::(x,v)::l)) (sep : 2 ≤ sqSep u v) :
    (t : Int)*t ≤ K 0 (s 0) := by
  have k := encounter h t x u v l e
  have ht : 0 ≤ (t : Int) := by omega
  have m := Int.mul_le_mul_of_nonneg_left sep (Int.mul_nonneg ht ht)
  omega

#print axioms Kinetic.price_eq
#print axioms Kinetic.collision
#print axioms Kinetic.invariant
#print axioms Kinetic.encounter
#print axioms Kinetic.last_contact
end Kinetic
