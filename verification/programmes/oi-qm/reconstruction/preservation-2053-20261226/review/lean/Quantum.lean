/- Formal matrix-side closure and converse. A complex number is a pair
   (a,b) representing a + i b. Gram = finite sum of rank-one positive matrices.
   The change of coordinates between matrices and phase space is on paper. -/
open Lean.Grind Std
namespace Quantum
variable {R : Type} [Field R] {I J : Type}
abbrev C (R : Type) := R × R
def add (u v : C R) : C R := (u.1+v.1,u.2+v.2)
def mul (u v : C R) : C R := (u.1*v.1-u.2*v.2,u.1*v.2+u.2*v.1)
def star (u : C R) : C R := (u.1,-u.2)
def s (l : List I) (f : I → C R) : C R :=
  match l with
  | [] => (0,0)
  | i::t => add (f i) (s t f)
theorem sAdd (l : List I) (f g : I → C R) :
    s l (fun i => add (f i) (g i)) = add (s l f) (s l g) := by
  induction l with
  | nil => simp only [s,add]; congr 1 <;> grind
  | cons i t ih => simp only [s,ih]; simp only [add]; congr 1 <;> grind

theorem sMul (l : List I) (u : C R) (f : I → C R) :
    s l (fun i => mul (f i) u) = mul (s l f) u := by
  induction l with
  | nil => simp only [s,mul]; congr 1 <;> grind
  | cons i t ih => simp only [s,ih]; simp only [add,mul]; congr 1 <;> grind

theorem sStar (l : List I) (u : C R) (f : I → C R) :
    s l (fun i => mul u (star (f i))) = mul u (star (s l f)) := by
  induction l with
  | nil => simp only [s,mul,star]; congr 1 <;> grind
  | cons i t ih => simp only [s,ih]; simp only [add,mul,star]; congr 1 <;> grind

abbrev Mat (R I : Type) := I → I → C R
def pureM (v : I → C R) : Mat R I := fun i j => mul (v i) (star (v j))
def plus (A B : Mat R I) : Mat R I := fun i j => add (A i j) (B i j)
inductive Gram : Mat R I → Prop
  | rank (v : I → C R) : Gram (pureM v)
  | sum {A B : Mat R I} : Gram A → Gram B → Gram (plus A B)

def tens (A : Mat R I) (B : Mat R J) : Mat R (I × J) :=
  fun i j => mul (A i.1 j.1) (B i.2 j.2)
def send (l : List I) (K : J → I → C R) (A : Mat R I) : Mat R J :=
  fun i j => s l fun x => s l fun y => mul (mul (K i x) (A x y)) (star (K j y))

theorem product {A : Mat R I} {B : Mat R J} (ha : Gram A) (hb : Gram B) :
    Gram (tens A B) := by
  induction ha with
  | rank v =>
    induction hb with
    | rank w =>
      have hh : tens (pureM v) (pureM w) = pureM (fun i => mul (v i.1) (w i.2)) := by
        funext i j
        simp only [tens,pureM,mul,star]; congr 1 <;> grind
      rw [hh]; exact .rank _
    | @sum A B _ _ ih jh =>
      have hh : tens (pureM v) (plus A B) = plus (tens (pureM v) A) (tens (pureM v) B) := by
        funext i j
        simp only [tens,plus,mul,add]; congr 1 <;> grind
      rw [hh]; exact .sum ih jh
  | @sum U V _ _ ih jh =>
    have hh : tens (plus U V) B = plus (tens U B) (tens V B) := by
      funext i j
      simp only [tens,plus,mul,add]; congr 1 <;> grind
    rw [hh]; exact .sum ih jh

theorem post {A : Mat R I} (ha : Gram A) (l : List I) (K : J → I → C R) :
    Gram (send l K A) := by
  induction ha with
  | rank v =>
    let w := fun j => s l fun i => mul (K j i) (v i)
    have hh : send l K (pureM v) = pureM w := by
      funext i j
      have e (x y : I) : mul (mul (K i x) (pureM v x y)) (star (K j y)) =
          mul (mul (K i x) (v x)) (star (mul (K j y) (v y))) := by
        simp only [pureM,mul,star]; congr 1 <;> grind
      simp only [send,e,sStar,sMul]; rfl
    rw [hh]; exact .rank _
  | @sum U V _ _ ih jh =>
    have hh : send l K (plus U V) = plus (send l K U) (send l K V) := by
      funext i j
      have e (x y : I) : mul (mul (K i x) (plus U V x y)) (star (K j y)) =
          add (mul (mul (K i x) (U x y)) (star (K j y))) (mul (mul (K i x) (V x y)) (star (K j y))) := by
        simp only [plus,add,mul]; congr 1 <;> grind
      simp only [send,e,sAdd]; rfl
    rw [hh]; exact .sum ih jh

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem diagonal {A : Mat R I} (h : Gram A) (i : I) : 0 ≤ (A i i).1 := by
  induction h with
  | rank v =>
    have := OrderedRing.sq_nonneg (a := (v i).1)
    have := OrderedRing.sq_nonneg (a := (v i).2)
    simp only [pureM,mul,star]; grind
  | sum _ _ ih jh => simp only [plus,add]; grind

theorem off {A : Mat R I} (h : Gram A) (i j : I) :
    2*(A i j).1 ≤ (A i i).1 + (A j j).1 := by
  induction h with
  | rank v =>
    have ha := OrderedRing.sq_nonneg (a := (v i).1 - (v j).1)
    have hb := OrderedRing.sq_nonneg (a := (v i).2 - (v j).2)
    simp only [pureM,mul,star]; grind
  | sum _ _ ih jh => simp only [plus,add]; grind

/-- Twice the real 12 entry plus the 00 entry is three times the
    unnormalised Wigner weight p at the origin. Translate to test any cell. -/
theorem upper {A : Mat R (Fin 3)} (h : Gram A) {p mass : R}
    (tr : mass = (A 0 0).1 + (A 1 1).1 + (A 2 2).1)
    (pt : 3*p = (A 0 0).1 + 2*(A 1 2).1) : 3*p ≤ mass := by
  have := off h 1 2
  grind

theorem impossible {A : Mat R (Fin 3)} (h : Gram A) {p mass : R}
    (tr : mass = (A 0 0).1 + (A 1 1).1 + (A 2 2).1)
    (pt : 3*p = (A 0 0).1 + 2*(A 1 2).1) (pos : 0 < mass)
    (accurate : 6*(mass-p) ≤ 3*mass) : False := by
  have := upper h tr pt
  grind
#print axioms product
#print axioms post
#print axioms diagonal
#print axioms upper
#print axioms impossible
end Quantum
