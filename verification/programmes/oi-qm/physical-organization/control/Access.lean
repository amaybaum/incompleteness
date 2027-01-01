import Port
import Restart
open Front

namespace Access

/- Every node sets the next pair *together with* this request.
   Only its children may depend on this answer. -/
inductive Menu where
  | stop
  | node (restart : Bool) (q : Command) (next : Bool → Menu)

def physically (u v : F) : Menu → List Int
  | .stop => []
  | .node rn q next =>
      let a := (if rn then Restart.first else first) u v q.nextX q.nextY q.askY
      let b := (if rn then Restart.second else second) u v q.nextX q.nextY q.askY
      let d := b 0 0 0
      d :: physically (shift a) (shift b) (next (d == 1))

def predict (x y b : Bool) : Menu → List Int
  | .stop => []
  | .node rn q next =>
      let d := (rn || b) && read x y q.askY
      bit d :: predict q.nextX q.nextY d (next d)

theorem exactBit (b : Bool) : (bit b == 1) = b := by cases b <;> rfl

theorem suffix (t : Menu) {u v : F} {x y b : Bool}
    (h : Ready u v x y (bit b) 0) :
    physically u v t = predict x y b t := by
  induction t generalizing u v x y b with
  | stop => rfl
  | node rn q next ih =>
    cases rn
    · have hh := relay h q.nextX q.nextY q.askY
      rw [logical] at hh
      simp only [physically,predict,Bool.false_or,Bool.false_eq_true,if_false,
        response h,logical,exactBit,ih _ hh]
    · have hh := Restart.relay h q.nextX q.nextY q.askY
      rw [Restart.restart] at hh
      simp only [physically,predict,Bool.true_or,Bool.true_and,if_true,
        Restart.response h,Restart.restart,exactBit,ih _ hh]

structure Prep where
  h : Bool
  x : Bool
  y : Bool

def answer (s : Prep) (extra j : Bool) :=
  (!extra || s.h) && read s.x s.y j

def experiment (s : Prep) (extra : Bool) (q : Command) (next : Bool → Menu) :=
  let w := step brake (seed s.h)
  let d := writeData w s.x s.y
  let u := step (seed s.h) d
  let v := step d u
  let v' := if extra then change v else v
  let a := first u v' q.nextX q.nextY q.askY
  let b := second u v' q.nextX q.nextY q.askY
  let l := b 0 0 0
  l :: physically (shift a) (shift b) (next (l == 1))

def expansion (q : Command) (next : Bool → Menu) (b : Bool) :=
  bit b :: predict q.nextX q.nextY b (next b)

theorem factor (s : Prep) (extra : Bool) (q : Command) (next : Bool → Menu) :
    experiment s extra q next = expansion q next (answer s extra q.askY) := by
  unfold experiment
  rw [Front.measure]
  have h := build s.h s.x s.y
  have use : Ready (mid1 s.h s.x s.y)
      (if extra then change (mid2 s.h s.x s.y) else mid2 s.h s.x s.y)
      s.x s.y (bit (!s.h) - bit extra) (-bit s.h) := by
    cases extra
    · simpa [bit] using h
    · exact changed h
  have d : output s.x s.y q.askY (bit (!s.h) - bit extra) (-bit s.h) =
      bit (answer s extra q.askY) := by
    rcases s with ⟨f,x,y⟩
    cases f <;> cases x <;> cases y <;> cases extra <;> cases q.askY <;> rfl
  have hh := relay use q.nextX q.nextY q.askY
  rw [d] at hh
  let w := if extra then change (mid2 s.h s.x s.y) else mid2 s.h s.x s.y
  let a := first (mid1 s.h s.x s.y) w q.nextX q.nextY q.askY
  let b := second (mid1 s.h s.x s.y) w q.nextX q.nextY q.askY
  change b 0 0 0 :: physically (shift a) (shift b) (next (b 0 0 0 == 1)) = _
  have hit : b 0 0 0 = bit (answer s extra q.askY) := (response use _ _ _).trans d
  rw [hit,exactBit,suffix _ hh]
  rfl

/- Natural weights are common-denominator masses. The retained passive
   reference can be correlated arbitrarily with the launch. -/
variable {R : Type}
abbrev Law (R : Type) := List (R × Prep × Nat)

def mass (ref : R → Bool) (test : Prep → Bool) : Law R → Nat
  | [] => 0
  | (r,s,k)::xs => (if ref r && test s then k else 0) + mass ref test xs

def sameTable (extraAllowed : Bool) (P Q : Law R) :=
  ∀ (ref : R → Bool) (e j b : Bool), (e = true → extraAllowed = true) →
    mass ref (fun s => answer s e j == b) P =
    mass ref (fun s => answer s e j == b) Q

def sameTests (extraAllowed : Bool) (P Q : Law R) :=
  ∀ (ref : R → Bool) (e : Bool) (q : Command) (next : Bool → Menu)
    (t : List Int → Bool), (e = true → extraAllowed = true) →
    mass ref (fun s => t (experiment s e q next)) P =
    mass ref (fun s => t (experiment s e q next)) Q

theorem bins (P : Law R) (ref : R → Bool) (g : Prep → Bool) (u : Bool → Bool) :
    mass ref (fun s => u (g s)) P =
      (if u false then mass ref (fun s => g s == false) P else 0) +
      (if u true then mass ref (fun s => g s == true) P else 0) := by
  induction P with
  | nil => simp [mass]
  | cons a xs ih =>
    rcases a with ⟨r,s,k⟩
    simp only [mass,ih]
    by_cases e : g s = true <;> by_cases l : u false = true <;>
      by_cases r1 : u true = true <;> simp [e,l,r1] <;> omega

theorem minimal (e : Bool) (P Q : Law R) : sameTests e P Q ↔ sameTable e P Q := by
  constructor
  · intro eq ref m j b hm
    have h := eq ref m ⟨j,false,false⟩ (fun _ => .stop)
      (fun l => ((l.headD 0 == 1) == b)) hm
    simpa only [factor,expansion,List.headD_cons,exactBit] using h
  · intro eq ref m q next t hm
    let g := fun s => answer s m q.askY
    let u := fun b => t (expansion q next b)
    simp only [factor]
    rw [bins P ref g u,bins Q ref g u]
    rw [show mass ref (fun s => g s == false) P = _ from eq ref m q.askY false hm,
        show mass ref (fun s => g s == true) P = _ from eq ref m q.askY true hm]

#print axioms suffix
#print axioms factor
#print axioms minimal
end Access
