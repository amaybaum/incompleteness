import Exclusion

/- Event weights, mixtures and complete transcripts.  A run is evaluated on
   arbitrary scores. With a finite enumeration we prove that the weights
   of individual outcomes already determine every such evaluation. -/

open Lean.Grind Std Exclusion
open AddCommGroup AddCommMonoid
namespace FiniteRun
variable {A B X Y I R : Type} [CommRing R]

structure Run (X R : Type) [CommRing R] where
  eval : (X → R) → R
  plus : ∀ f g, eval (fun x => f x + g x) = eval f + eval g
  mult : ∀ a f, eval (fun x => a * f x) = a * eval f

def atom (x : X) : Run X R where
  eval f := f x
  plus _ _ := rfl
  mult _ _ := rfl

def table (s : Space X) (u : X → R) : Run X R where
  eval := ip s u
  plus f g := by
    unfold ip
    rw [← Exclusion.split]
    apply congrArg (tot s.pts)
    funext x
    grind
  mult a f := by
    unfold ip
    rw [← scale]
    apply congrArg (tot s.pts)
    funext x
    grind

def bind (m : Run X R) (k : X → Run Y R) : Run Y R where
  eval f := m.eval fun x => (k x).eval f
  plus f g := by simp only [Run.plus]
  mult a f := by simp only [Run.mult]

def push (m : Run X R) (p : X → Y) : Run Y R :=
  bind m fun x => atom (p x)

def product (m : Run X R) (n : Run Y R) : Run (X × Y) R :=
  bind m fun x => push n (fun y => (x,y))

def mass (m : Run X R) : R := m.eval (fun _ => 1)

theorem mass_product (m : Run X R) (n : Run Y R) :
    mass (product m n) = mass m * mass n := by
  change m.eval (fun _ => mass n) = _
  have e := m.mult (mass n) (fun _ => 1)
  simpa only [Semiring.mul_one, Semiring.one_mul, mass, CommSemiring.mul_comm] using e

theorem eval_zero (m : Run X R) : m.eval (fun _ => 0) = 0 := by
  simpa only [Semiring.zero_mul] using m.mult 0 (fun _ => 1)

theorem through (m : Run X R) (l : List Y) (f : X → Y → R) :
    m.eval (fun x => tot l (f x)) = tot l (fun y => m.eval (fun x => f x y)) := by
  induction l with
  | nil => exact eval_zero m
  | cons y ys ih => simp only [tot, m.plus, ih]

theorem run_ext {m n : Run X R} (e : ∀ f, m.eval f = n.eval f) : m = n := by
  cases m
  cases n
  have h := funext e
  congr

def point [DecidableEq X] (m : Run X R) (x : X) : R :=
  m.eval (fun z => if z = x then 1 else 0)

theorem single [DecidableEq X] (s : Space X) (x : X) (f : X → R) :
    tot s.pts (fun z => if z = x then f z else 0) = f x := by
  have miss (l : List X) (h : x ∉ l) :
      tot l (fun z => if z = x then f z else 0) = 0 := by
    induction l with
    | nil => rfl
    | cons a l ih =>
      simp only [List.mem_cons, _root_.not_or] at h
      rw [tot, if_neg (Ne.symm h.1), ih h.2, zero_add]
  obtain ⟨l,nd,full⟩ := s
  have h := full x
  change tot l _ = _
  clear full
  induction l with
  | nil => simp at h
  | cons a l ih =>
    obtain ⟨na,nn⟩ := List.nodup_cons.mp nd
    rcases List.mem_cons.mp h with e|e
    · subst a
      rw [tot, if_pos rfl, miss l na, add_zero]
    · have ne : a ≠ x := fun eq => na (eq ▸ e)
      rw [tot, if_neg ne, zero_add, ih nn e]

theorem point_table [DecidableEq X] (s : Space X) (u : X → R) :
    point (table s u) = u := by
  funext x
  change tot s.pts (fun z => u z * (if z = x then 1 else 0)) = u x
  refine Eq.trans ?_ (single s x u)
  apply congrArg (tot s.pts)
  funext z
  by_cases h : z = x <;> simp [h, Semiring.mul_zero, Semiring.mul_one]

theorem expand [DecidableEq X] (s : Space X) (m : Run X R) (f : X → R) :
    m.eval f = tot s.pts (fun x => point m x * f x) := by
  have h : f = fun z => tot s.pts
      (fun x => f x * (if z = x then 1 else 0)) := by
    funext z
    refine Eq.trans (single s z f).symm ?_
    apply congrArg (tot s.pts)
    funext x
    by_cases q : z = x
    · simp only [q, if_pos, Semiring.mul_one]
    · simp only [if_neg q, if_neg (Ne.symm q), Semiring.mul_zero]
  calc
    m.eval f = m.eval (fun z => tot s.pts (fun x => f x *
        (if z = x then 1 else 0))) := congrArg m.eval h
    _ = _ := by
      rw [through]
      apply congrArg (tot s.pts)
      funext x
      rw [m.mult, CommSemiring.mul_comm]
      rfl

theorem from_points [DecidableEq X] (s : Space X) {m n : Run X R}
    (same : ∀ x, point m x = point n x) : m = n := by
  apply run_ext
  intro f
  rw [expand s m, expand s n, funext same]

theorem point_product [DecidableEq X] [DecidableEq Y]
    (m : Run X R) (n : Run Y R) (x : X) (y : Y) :
    point (product m n) (x,y) = point m x * point n y := by
  have h (a : X) (b : Y) :
      (if (a,b) = (x,y) then (1:R) else 0) =
      (if a = x then 1 else 0) * (if b = y then 1 else 0) := by
    by_cases ha : a = x <;> simp [ha, Semiring.one_mul, Semiring.zero_mul]
  change m.eval (fun a => n.eval (fun b => if (a,b) = (x,y) then 1 else 0)) = _
  simp only [h, n.mult]
  unfold point
  rw [CommSemiring.mul_comm, ← m.mult]
  apply congrArg m.eval
  funext a
  exact CommSemiring.mul_comm ..

/-- The label may be of a different type for every preparation. -/
structure Preparation (X R : Type) where
  Label : Type
  labels : Space Label
  weight : Label → R
  component : Label → X → R

def mixed (p : Preparation X R) (x : X) : R :=
  tot p.labels.pts fun i => p.weight i * p.component i x

def draw (s : Space X) (p : Preparation X R) : Run X R :=
  bind (table p.labels p.weight) fun i => table s (p.component i)

theorem mixed_draw [DecidableEq X] (s : Space X) (p : Preparation X R) :
    point (draw s p) = mixed p := by
  funext x
  change tot p.labels.pts (fun i => p.weight i * point (table s (p.component i)) x) = _
  simp only [point_table, mixed]

theorem draw_table [DecidableEq X] (s : Space X) (p : Preparation X R) :
    draw s p = table s (mixed p) := by
  apply from_points s
  intro x
  rw [mixed_draw, point_table]

theorem normalised (s : Space X) (p : Preparation X R)
    (w : tot p.labels.pts p.weight = 1)
    (c : ∀ i, tot s.pts (p.component i) = 1) : mass (draw s p) = 1 := by
  change tot p.labels.pts (fun i => p.weight i *
    tot s.pts (fun x => p.component i x * 1)) = 1
  simpa only [Semiring.mul_one, c] using w

/-- A setting can specify an entire adaptive strategy. Y includes all
    outputs of interest, also failures and any surviving earlier notes.
    The admissibility predicate can restrict settings by resources. -/
structure Menu (I X Y R : Type) [CommRing R] where
  allowed : I → Prop
  kernel : I → X → Run Y R

def indistinguishable [DecidableEq Y] (M : Menu I X Y R) (u v : Run X R) : Prop :=
  ∀ i, M.allowed i → ∀ y, point (bind u (M.kernel i)) y = point (bind v (M.kernel i)) y

theorem all_scores [DecidableEq Y] (t : Space Y) (M : Menu I X Y R) (u v : Run X R) :
    indistinguishable M u v ↔
      ∀ i, M.allowed i → ∀ f, (bind u (M.kernel i)).eval f =
                              (bind v (M.kernel i)).eval f := by
  constructor
  · intro eq i hi f
    rw [from_points t (eq i hi)]
  · intro eq i hi y
    exact eq i hi (fun a => if a = y then 1 else 0)

end FiniteRun
