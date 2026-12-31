import Std

/- Explicit synthesis of a fixed word for each prescribed difference.
   The schedule uses the mathematical difference, never an observation
   of which row is present. Pivot exchange at the end gives a pure p. -/
namespace Compile

abbrev Slot := Bool × Bool
inductive Gate where | a | b | f | r
def step (g : Gate) (v : Slot × Slot) : Slot × Slot :=
  let ((x,u),(y,w)) := v
  match g with
  | .a => ((u,x),(y,w))
  | .b => ((x,u),(w,y))
  | .f => ((x,u ^^ w),(y ^^ x,w))
  | .r => ((x ^^ y,u),(y,w ^^ u))

def path : Slot → Slot → List Gate
  | (false,false), (false,false) => []
  | (false,false), (false,true) => [.b, .r, .f]
  | (false,false), (true,false) => [.r, .f]
  | (false,false), (true,true) => [.f, .r, .f]
  | (false,true), (false,false) => [.a]
  | (false,true), (false,true) => [.r, .a]
  | (false,true), (true,false) => [.a, .f]
  | (false,true), (true,true) => [.r, .f]
  | (true,false), (false,false) => []
  | (true,false), (false,true) => [.b, .f]
  | (true,false), (true,false) => [.f]
  | (true,false), (true,true) => [.f, .r]
  | (true,true), (false,false) => []
  | (true,true), (false,true) => [.r]
  | (true,true), (true,false) => [.f]
  | (true,true), (true,true) => [.f, .b, .f]

def applyPair (w : List Gate) (a b : Slot) :=
  w.foldl (fun v g => step g v) (a,b)

def nz (a : Slot) := a.1 || a.2
def charge (a : Slot) := a.1 && a.2
def empty : Slot := (false,false)
def acc (a b : Slot) : Slot := (nz a || nz b,charge a ^^ charge b)

theorem combine (a b : Slot) :
    applyPair (path a b) a b = (acc a b,empty) := by
  rcases a with ⟨x,u⟩
  rcases b with ⟨y,v⟩
  revert x u y v
  decide

theorem ac (a b : Slot) : nz (acc a b) = (nz a || nz b) ∧
    charge (acc a b) = (charge a ^^ charge b) ∧ (path a b).length ≤ 3 := by
  rcases a with ⟨x,u⟩
  rcases b with ⟨y,v⟩
  revert x u y v
  decide

def plan : Slot → List Slot → List (List Gate)
  | _, [] => []
  | a, b::bs => path a b :: plan (acc a b) bs

def total : Slot → List Slot → Slot
  | a, [] => (nz a,charge a)
  | a, b::bs =>
    let t := total b bs
    (nz a || t.1,charge a ^^ t.2)

def scan : List (List Gate) → Slot → List Slot → Slot × List Slot
  | w::ws, a, b::bs =>
    let v := applyPair w a b
    let r := scan ws v.1 bs
    (r.1,v.2 :: r.2)
  | _, a, bs => (a,bs)

theorem sum (a b : Slot) (bs : List Slot) :
    total (acc a b) bs = total a (b::bs) := by
  obtain ⟨e,h,_⟩ := ac a b
  cases bs <;> simp [total,e,h,Bool.or_assoc]

theorem compiler (a : Slot) (bs : List Slot) :
    let result := scan (plan a bs) a bs
    (nz result.1,charge result.1) = total a bs ∧
      result.2 = List.replicate bs.length empty ∧
      (plan a bs).flatten.length ≤ 3 * bs.length := by
  induction bs generalizing a with
  | nil => simp [scan,plan,total]
  | cons b bs ih =>
    obtain ⟨e,h,f⟩ := ih (acc a b)
    have g := (ac a b).2.2
    simp only [plan,scan,combine,List.length_cons,List.flatten_cons,List.length_append]
    exact ⟨e.trans (sum a b bs), by rw [h,List.replicate_succ], by omega⟩

def finish (a : Slot) : Bool := a.1
def play (w : List (List Gate)) (swap : Bool) (a : Slot) (bs : List Slot) :=
  let v := scan w a bs
  (if swap then (v.1.2,v.1.1) else v.1,v.2)

theorem synth (a : Slot) (bs : List Slot) (d : total a bs = (true,false)) :
    ∃ (w : List (List Gate)) (swap : Bool),
    w.flatten.length ≤ 3 * bs.length ∧
    play w swap a bs = ((false,true),List.replicate bs.length empty) := by
  obtain ⟨e,h,f⟩ := compiler a bs
  have k := e.trans d
  generalize he : scan (plan a bs) a bs = r at *
  refine ⟨plan a bs,finish r.1,f,?_⟩
  unfold play
  simp only [he,h]
  have z : ∀ x : Slot, (nz x,charge x) = (true,false) →
      (if finish x then (x.2,x.1) else x) = (false,true) := by
    rintro ⟨x,y⟩
    revert x y
    decide
  rw [z r.1 k]

#print axioms combine
#print axioms compiler
#print axioms synth
end Compile
