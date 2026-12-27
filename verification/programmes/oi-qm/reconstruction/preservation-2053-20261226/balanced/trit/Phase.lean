import Interface
open Lean.Grind Std Join T9 T9Mask Quantum Scope
namespace Transport
variable {R : Type} [Field R]

def va : (a : Layout) → Vec a → Vec a → Vec a
| .empty,_,_ => ()
| .single,x,y => x+y
| .fork a b,x,y => (va a x.1 y.1,va b x.2 y.2)

theorem disp (a : Layout) (x y z : Vec a) :
    dot a (va a x y) z = dot a x z + dot a y z := by
  induction a with
  | empty => rfl
  | single => simp only [va,dot]; grind
  | fork _ _ ih jh => simp only [va,dot,ih,jh]; grind

theorem trans {a b : Layout} (p : Split a b) (x y : Vec a) :
    p.g (va a x y) = va b (p.g x) (p.g y) := by
  have e : get b (p.g (va a x y)) = get b (va b (p.g x) (p.g y)) := by
    funext k
    rw [← dot_basis,← dot_basis,disp]
    have d (u : Vec a) : dot b (p.g u) (basis b k) = dot a u (p.hi (basis b k)) := by
      rw [← p.dual,p.hr]
    rw [d,d,d,disp]
  have f := congrArg (pack b) e
  simpa only [pack_get] using f

theorem pMul (r h : R) (hr : r*r=3) (hh : h+h=1) (u v : Z) :
    mul (phase r h u) (phase r h v) = phase r h (u+v) := by
  have e : 4*h*h=1 := by have := congrArg (fun t => t*t) hh; grind
  have f : r*r*(4*h*h)=3 := by rw [hr,e]; grind
  have g : r*(4*h*h)=r := by rw [e]; grind
  have cases3 : ∀ t : Z, t=0 ∨ t=1 ∨ t=2 := by decide
  rcases cases3 u with rfl | rfl | rfl <;> rcases cases3 v with rfl | rfl | rfl <;>
    simp only [phase,plus3,mul] <;> congr 1 <;> grind

open scoped Classical
theorem atPair (r h : R) (hr : r*r=3) (hh : h+h=1)
    (a : Layout) (x y i j : Vec a) :
    base r h a x y i j =
      (if va a i j = va a x x then phase r h (dot a i y - dot a j y) else (0,0)) := by
  induction a with
  | empty => simp only [va,base,dot,↓reduceIte]; rfl
  | single =>
    have e : ∀ a b c : Z, (a-b)*c = a*c-b*c := by decide
    simp only [base,atom,e,dot,va]
    split <;> rename_i hq <;> simp only [hq,↓reduceIte]
  | fork a b ih jh =>
    have e : ∀ a b c d : Z, a+b-(c+d)=(a-c)+(b-d) := by decide
    simp only [base,tens,ih,jh,va,Prod.mk.injEq,dot,e,← pMul r h hr hh]
    split <;> split <;> simp_all only [true_and,false_and,ite_true,ite_false]
    all_goals simp only [mul]; congr 1 <;> grind

def push {a b : Layout} (p : Split a b) (M : Quantum.Mat R (Vec a)) :
    Quantum.Mat R (Vec b) := fun i j => M (p.gi i) (p.gi j)

theorem atom_push (r h : R) (hr : r*r=3) (hh : h+h=1) {a b : Layout} (p : Split a b)
    (x y : Vec a) :
    push p (base r h a x y) = base r h b (p.g x) (p.h y) := by
  funext i j
  have key (i j : Vec a) : push p (base r h a x y) (p.g i) (p.g j) =
      base r h b (p.g x) (p.h y) (p.g i) (p.g j) := by
    have e (v w : Vec a) : p.g v=p.g w ↔ v=w := by
      refine ⟨fun d => ?_,fun d => congrArg _ d⟩
      simpa only [p.gl] using congrArg p.gi d
    simp only [push,p.gl,atPair r h hr hh,← trans,e,p.dual]
  simpa only [p.gr] using key (p.gi i) (p.gi j)

theorem psd_push {a b : Layout} (p : Split a b) (M : Quantum.Mat R (Vec a)) (g : Gram M) :
    Gram (push p M) := by
  induction g with
  | rank v => exact Gram.rank (fun i => v (p.gi i))
  | sum _ _ ih jh => exact Gram.sum ih jh

theorem pull {a b : Layout} (p : Split a b) (f : Quantum.Mat R (Vec b) → R) (l : Lin f) :
    Lin (fun M => f (push p M)) :=
  ⟨fun _ _ => l.plusL _ _, fun _ _ => l.scaleL _ _⟩
end Transport
