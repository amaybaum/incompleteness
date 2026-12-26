import Nodes
import Masks
import Local
/-! Global open and closed records. The continuation equation at a fork is
proved before specializing either the new contact or the integrand. -/
open Lean.Grind Std Join T9 T9Node T9Mask T9Local
namespace T9Circuit

structure Open (a : Layout) where
  aux : Layout
  p : Split a (.fork .single aux)
  prior : Mask aux

structure Closed (a : Layout) where
  out : Layout
  p : Split a out
  tests : Mask out

def atom : Open .single := ⟨.empty,one,()⟩
def double : Open two := ⟨.single,D,.skip⟩
def triple : Open three := ⟨two,T,.x 0,.y 0⟩

def Open.merge {a b : Layout} (l : Open a) (r : Open b) (p : Split two two) (m : Mark) :
    Open (.fork a b) where
  aux := .fork .single (.fork l.aux r.aux)
  p := follow (l.p.par r.p) (extend _ _ p)
  prior := (m,l.prior,r.prior)

def Open.seal {a : Layout} (o : Open a) (m : Mark) : Closed a where
  out := .fork .single o.aux
  p := o.p
  tests := (m,o.prior)

variable {R : Type} [Field R]

def Open.run {a : Layout} (o : Open a) (x y : Vec a) (k : Tab R) :=
  keep (meets o.aux o.prior (o.p.g x).2 (o.p.h y).2) (k (o.p.g x).1 (o.p.h y).1)

def Realizes (s : Supply R) (o : Open s.layout) (u : Tab R) : Prop :=
  ∀ k : Tab R, s.total (fun x y => o.run x y k) = sigma (fun x y => u x y * k x y)

/-- Sum over all input assignments with all earlier readings and a signed
function of the retained pair. The retained pair is a mathematical index. -/
def moment (s : Supply R) (o : Open s.layout) (k : Tab R) : R :=
  sumAll s.layout (fun x y =>
    let u := applyMat _ _ o.p.G x
    let v := applyMat _ _ o.p.H y
    if meets o.aux o.prior u.2 v.2 then s.joint x y * k u.1 v.1 else 0)

def projected (s : Supply R) (o : Open s.layout) (i j : Z) : R :=
  moment s o (fun x y => if x=i then if y=j then 1 else 0 else 0)

def cost (s : Supply R) (c : Closed s.layout) := fibre s c.out c.p.G c.p.H c.tests

theorem Realizes.weighted {s : Supply R} {o : Open s.layout} {u : Tab R}
    (h : Realizes s o u) (k : Tab R) :
    moment s o k = sigma (fun x y => u x y * k x y) := by
  rw [← h k,Supply.total_sum]
  unfold moment
  apply congrArg (sumAll s.layout)
  funext x y
  simp only [o.p.applyG,o.p.applyH,Open.run,keep,T9Fold.times_if]

theorem Realizes.cell {s : Supply R} {o : Open s.layout} {u : Tab R}
    (h : Realizes s o u) (i j : Z) :
    projected s o i j = u i j := by
  unfold projected
  rw [h.weighted,pickXY]

theorem cost_seal (s : Supply R) (o : Open s.layout) (m : Mark) :
    cost s (o.seal m) =
      s.total (fun x y => o.run x y (fun a b => keep (m.pass a b) 1)) := by
  unfold cost
  rw [fibre_total]
  apply congrArg (Supply.total s)
  funext x y
  unfold Open.seal Open.run
  rw [meets,meets,keep_and,keep_move]

def binary (p : Split two two) (m : Mark) (k : Tab R) (x y u v : Z) :=
  keep (m.pass (p.g (x,u)).2 (p.h (y,v)).2) (k (p.g (x,u)).1 (p.h (y,v)).1)

theorem keep_three (c a b : Bool) (v : R) :
    keep (c && (a && b)) v = keep a (keep b (keep c v)) := by
  cases c <;> cases a <;> cases b <;> rfl

theorem run_merge {a b : Layout} (l : Open a) (r : Open b) (p : Split two two)
    (m : Mark) (x y : Vec a) (u v : Vec b) (k : Tab R) :
    (l.merge r p m).run (x,u) (y,v) k =
      l.run x y (fun i j => r.run u v (binary p m k i j)) := by
  let X := p.g ((l.p.g x).1,(r.p.g u).1)
  let Y := p.h ((l.p.h y).1,(r.p.h v).1)
  exact keep_three (m.pass X.2 Y.2)
    (meets l.aux l.prior (l.p.g x).2 (l.p.h y).2)
    (meets r.aux r.prior (r.p.g u).2 (r.p.h v).2) (k X.1 Y.1)

/-- Compose arbitrary child widths and masks. Each substitution is made
inside the original finite sum over an independent occurrence block. -/
theorem combine {s t : Supply R} {l : Open s.layout} {r : Open t.layout} {u v : Tab R}
    (hl : Realizes s l u) (hr : Realizes t r v) (p : Split two two) (m : Mark)
    (k : Tab R) :
    (s.pair t).total (fun x y => (l.merge r p m).run x y k) =
    sigma (fun x y => u x y * sigma (fun a b => v a b * binary p m k x y a b)) := by
  rw [Supply.total]
  simp only [run_merge]
  have h (x y : Vec s.layout) :
      t.total (fun a b => l.run x y (fun i j => r.run a b (binary p m k i j))) =
      l.run x y (fun i j => sigma (fun a b => v a b * binary p m k i j a b)) := by
    unfold Open.run
    rw [Supply.total_keep]
    exact congrArg (keep _) (hr (binary p m k (l.p.g x).1 (l.p.h y).1))
  simp only [h]
  exact hl _

theorem atom_ok (w : Tab R) : Realizes (.leaf w) atom w := fun _ => rfl

theorem double_ok (w : Tab R) :
    Realizes (.pair (.leaf w) (.leaf w)) double (Join.pair w) := massD w

theorem triple_ok (w : Tab R) :
    Realizes (.pair (.leaf w) (.pair (.leaf w) (.leaf w))) triple (Join.triple w) := by
  intro k
  simp only [Supply.total,Open.run,triple,T,meets,keep_and,keep_x,keep_y]
  exact massT w k

end T9Circuit
