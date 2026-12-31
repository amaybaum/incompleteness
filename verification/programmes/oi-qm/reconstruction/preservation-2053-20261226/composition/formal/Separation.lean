import FiniteRun

/- The menu is held fixed. An arbitrary predicate specifies which tables
   can actually be prepared. Neither convexity nor closure under mixing
   is implicit in that predicate. -/
open Lean.Grind Std Exclusion FiniteRun
open AddCommGroup AddCommMonoid
namespace Separation
variable {I X Y Z R : Type} [CommRing R]

def difference (u v : X → R) (x : X) := u x - v x

def reachable (A : (X → R) → Prop) (d : X → R) : Prop :=
  ∃ u v, A u ∧ A v ∧ d = difference u v

/-- A joint law with specified marginals. A common companion marginal
    alone does not identify the joint law. -/
structure Coupling (u : Run X R) (r : Run Z R) where
  joint : Run (X × Z) R
  target : push joint Prod.fst = u
  companion : push joint Prod.snd = r

def independent (u : Run X R) (r : Run Z R) (hu : mass u = 1) (hr : mass r = 1) :
    Coupling u r where
  joint := product u r
  target := by
    apply run_ext
    intro f
    change u.eval (fun x => r.eval (fun _ => f x)) = u.eval f
    apply congrArg u.eval
    funext x
    have e := r.mult (f x) (fun _ => 1)
    unfold mass at hr
    simpa only [hr, Semiring.mul_one] using e
  companion := by
    apply run_ext
    intro f
    change u.eval (fun _ => r.eval f) = r.eval f
    have e := u.mult (r.eval f) (fun _ => 1)
    unfold mass at hu
    simpa only [hu, Semiring.mul_one] using e

/-- Marginalise a fixed independent environment. Its internal components
    may have any joint law. -/
def average (M : Menu I (X × Z) Y R) (r : Run Z R) : Menu I X Y R where
  allowed := M.allowed
  kernel i x := bind r fun z => M.kernel i (x,z)

variable [DecidableEq Y]
theorem product_comparison (M : Menu I (X × Z) Y R) (u v : Run X R) (r : Run Z R) :
    indistinguishable M (product u r) (product v r) ↔
    indistinguishable (average M r) u v := by rfl

def row (M : Menu I X Y R) (i : I) (y : Y) (x : X) := point (M.kernel i x) y

theorem event (s : Space X) (M : Menu I X Y R) (u : X → R) (i : I) (y : Y) :
    point (bind (table s u) (M.kernel i)) y = ip s u (row M i y) := rfl

/-- All finite linear combinations of response rows and the constant.
    These combinations need not themselves be physical measurements. -/
inductive Span (M : Menu I X Y R) : (X → R) → Prop where
  | one : Span M (fun _ => 1)
  | base (i : I) (hi : M.allowed i) (y : Y) : Span M (row M i y)
  | add {a b} : Span M a → Span M b → Span M (fun x => a x + b x)
  | mul (c : R) {a} : Span M a → Span M (fun x => c * a x)

def null (s : Space X) (M : Menu I X Y R) (d : X → R) : Prop :=
  ∀ r, Span M r → ip s d r = 0

theorem score_in_span (t : Space Y) (M : Menu I X Y R) (i : I) (hi : M.allowed i)
    (f : Y → R) : Span M (fun x => (M.kernel i x).eval f) := by
  have e : (fun x => (M.kernel i x).eval f) =
      (fun x => tot t.pts (fun y => f y * row M i y x)) := by
    funext x
    rw [expand t]
    apply congrArg (tot t.pts)
    funext y
    exact CommSemiring.mul_comm ..
  rw [e]
  generalize t.pts = l
  induction l with
  | nil =>
    have zero := Span.mul (0:R) (Span.one (M := M))
    simpa only [Semiring.zero_mul, tot] using zero
  | cons y l ih => exact Span.add (Span.mul (f y) (Span.base i hi y)) ih

theorem null_on_generators (s : Space X) (M : Menu I X Y R) (d : X → R) :
    null s M d ↔ tot s.pts d = 0 ∧
      ∀ i, M.allowed i → ∀ y, ip s d (row M i y) = 0 := by
  constructor
  · intro h
    refine ⟨?_, fun i hi y => h _ (Span.base i hi y)⟩
    simpa only [ip, Semiring.mul_one] using h _ Span.one
  · rintro ⟨h0,h⟩ r hr
    induction hr with
    | one => simpa only [ip, Semiring.mul_one] using h0
    | base i hi y => exact h i hi y
    | @add a b _ _ ha hb =>
      change (table s d).eval (fun x => a x + b x) = 0
      rw [Run.plus]
      change ip s d a + ip s d b = 0
      rw [ha, hb, zero_add]
    | @mul c a _ ha =>
      change (table s d).eval (fun x => c * a x) = 0
      rw [Run.mult]
      exact (congrArg (c * ·) ha).trans (Semiring.mul_zero _)

theorem gap (s : Space X) (u v r : X → R) :
    ip s (difference u v) r = ip s u r - ip s v r := by
  unfold ip difference
  rw [← Exclusion.sub]
  apply congrArg (tot s.pts)
  funext x
  grind

theorem criterion (s : Space X) (M : Menu I X Y R) (u v : X → R) :
    null s M (difference u v) ↔
    tot s.pts u = tot s.pts v ∧ indistinguishable M (table s u) (table s v) := by
  rw [null_on_generators]
  unfold indistinguishable
  have e : tot s.pts (difference u v) = tot s.pts u - tot s.pts v := Exclusion.sub _ _ _
  simp only [event, gap, e, sub_eq_zero_iff]

theorem equivalence (s : Space X) (M : Menu I X Y R) (u v : X → R)
    (mass_eq : tot s.pts u = tot s.pts v) :
    indistinguishable M (table s u) (table s v) ↔ null s M (difference u v) :=
  ⟨fun h => (criterion s M u v).mpr ⟨mass_eq,h⟩, fun h => ((criterion s M u v).mp h).2⟩

def separates (s : Space X) (M : Menu I X Y R) (A : (X → R) → Prop) : Prop :=
  ∀ u v, A u → A v → indistinguishable M (table s u) (table s v) → u = v

theorem restricted (s : Space X) (M : Menu I X Y R) (A : (X → R) → Prop)
    (norm : ∀ u, A u → tot s.pts u = 1) :
    separates s M A ↔ ∀ d, reachable A d → null s M d → d = (fun _ => 0) := by
  constructor
  · rintro h _ ⟨u,v,hu,hv,rfl⟩ hd
    have he := h u v hu hv ((criterion s M u v).mp hd).2
    subst v
    funext x
    exact sub_self _
  · intro h u v hu hv same
    have hd := (equivalence s M u v ((norm u hu).trans (norm v hv).symm)).mp same
    have he := h _ ⟨u,v,hu,hv,rfl⟩ hd
    exact funext fun x => sub_eq_zero_iff.mp (congrFun he x)

theorem joint_criterion [DecidableEq X] [DecidableEq Z] (s : Space (X × Z))
    (M : Menu I (X × Z) Y R) {u v : Run X R} {r : Run Z R}
    (j : Coupling u r) (k : Coupling v r) :
    indistinguishable M j.joint k.joint ↔
      null s M (difference (point j.joint) (point k.joint)) := by
  have rep (m : Run (X × Z) R) : table s (point m) = m :=
    from_points s (congrFun (point_table s (point m)))
  have total (m : Run (X × Z) R) : tot s.pts (point m) = mass (push m Prod.snd) := by
    change tot s.pts (point m) = m.eval (fun _ => 1)
    rw [expand s m]
    simp only [Semiring.mul_one]
  have he : tot s.pts (point j.joint) = tot s.pts (point k.joint) := by
    rw [total, total, j.companion, k.companion]
  simpa only [rep] using equivalence s M _ _ he

end Separation
