import Std
namespace PhysicalEquivalent

/- A station is a pointer and a target. A fresh blank slot carries
   the spent pointer away at the use command. -/
abbrev Station := Bool × Bool
structure Slot where
  data : Bool
  write : Bool
  use : Bool
  waste : Bool

def gate (s : Station) (c : Slot) : Station × Slot :=
  let p := s.1 ^^ (c.write && c.data)
  if c.use then ((c.waste, s.2 ^^ p), { c with waste := p })
  else ((p,s.2), c)

def undo (s : Station) (c : Slot) : Station × Slot :=
  if c.use then ((c.waste ^^ (c.write && c.data), s.2 ^^ c.waste), { c with waste := s.1 })
  else ((s.1 ^^ (c.write && c.data),s.2),c)

theorem reversible (s : Station) (c : Slot) :
    undo (gate s c).1 (gate s c).2 = (s,c) ∧ gate (undo s c).1 (undo s c).2 = (s,c) := by
  rcases s with ⟨p,y⟩
  rcases c with ⟨x,w,a,h⟩
  cases a <;> cases w <;> cases p <;> cases y <;> cases x <;> cases h <;> exact ⟨rfl,rfl⟩

def idle (b : Bool) : Slot := ⟨b,false,false,false⟩
def mark (b : Bool) : Slot := ⟨b,true,false,false⟩
def fire : Slot := ⟨false,false,true,false⟩

def play (s : Station) : List Slot → Station
  | [] => s
  | c::cs => play (gate s c).1 cs

theorem quiet (s : Station) (xs : List Bool) (cs : List Slot) :
    play s (xs.map idle ++ cs) = play s cs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simpa [play,gate,idle] using ih

theorem query (pre post : List Bool) (b : Bool) :
    let slots := pre.map idle ++ (mark b :: (post.map idle ++ [fire]))
    play (false,false) slots = (false,b) := by
  dsimp only
  rw [quiet,play,quiet]
  cases b <;> rfl

theorem cause (p x : Bool) :
    (gate (p,false) {fire with data := x}).1 = (false,p) := by
  cases p <;> rfl

/- For a finite list of prediction words the sum of their weighted Hamming
   profiles on the full cube is exactly additive. -/
abbrev Word := List Bool

def cube : Nat → List Word
  | 0 => [[]]
  | n+1 => (cube n).map (true :: ·) ++ (cube n).map (false :: ·)

def weight (a b : Nat) : Word → Word → Nat
  | [], [] => 1
  | x::xs, y::ys => (if x == y then a else b) * weight a b xs ys
  | _, _ => 0

def total (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

theorem factor (xs : List α) (f : α → Nat) (a : Nat) :
    total xs (fun x => a*f x) = a * total xs f := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [total,List.map_cons,List.sum_cons,Nat.mul_add] at *; rw [ih]

theorem profile (a b : Nat) (y : Word) :
    total (cube y.length) (fun x => weight a b x y) = (a+b)^y.length := by
  induction y with
  | nil => simp [total,cube,weight]
  | cons v vs ih =>
    simp only [List.length_cons,cube,total,List.map_append,List.sum_append,List.map_map,
      Function.comp_def,weight]
    cases v
    · change total (cube vs.length) (fun x => b*weight a b x vs) +
        total (cube vs.length) (fun x => a*weight a b x vs) = _
      rw [factor,factor,ih,Nat.pow_succ,Nat.mul_comm (_^_),Nat.add_mul,Nat.add_comm]
    · change total (cube vs.length) (fun x => a*weight a b x vs) +
        total (cube vs.length) (fun x => b*weight a b x vs) = _
      rw [factor,factor,ih,Nat.pow_succ,Nat.mul_comm (_^_),Nat.add_mul]

theorem plus (xs : List α) (f g : α → Nat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih => simp only [total,List.map_cons,List.sum_cons] at *; omega

def cover (a b : Nat) (ys : List Word) (x : Word) :=
  total ys (fun y => weight a b x y)

theorem mass (a b n : Nat) (ys : List Word) (h : ∀ y ∈ ys, y.length = n) :
    total (cube n) (cover a b ys) = ys.length * (a+b)^n := by
  induction ys with
  | nil =>
    have zero (xs : List Word) : total xs (cover a b []) = 0 := by
      induction xs with
      | nil => rfl
      | cons x xs ih => change 0 + total xs (cover a b []) = 0; simp [ih]
    simpa using zero (cube n)
  | cons y ys ih =>
    have len := h y (by simp)
    have key := profile a b y
    rw [len] at key
    change total (cube n) (fun x => weight a b x y + cover a b ys x) = _
    rw [plus,key,ih (fun z hz => h z (by simp [hz])),List.length_cons,Nat.succ_mul,Nat.add_comm]

theorem cube_length (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [cube,ih,Nat.pow_succ]; omega

theorem lower (xs : List α) (f : α → Nat) (t : Nat) (h : ∀ x ∈ xs, t ≤ f x) :
    xs.length * t ≤ total xs f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have k := ih (fun z hz => h z (by simp [hz]))
    have hx := h x (by simp)
    simp only [total,List.map_cons,List.sum_cons,List.length_cons,Nat.succ_mul] at *
    omega

theorem budget (a b n t : Nat) (ys : List Word) (h : ∀ y ∈ ys, y.length = n)
    (ht : ∀ x ∈ cube n, t ≤ cover a b ys x) :
    2^n * t ≤ ys.length * (a+b)^n := by
  have k := lower (cube n) (cover a b ys) t ht
  rwa [cube_length,mass a b n ys h] at k

end PhysicalEquivalent
#print axioms PhysicalEquivalent.reversible
#print axioms PhysicalEquivalent.query
#print axioms PhysicalEquivalent.cause
#print axioms PhysicalEquivalent.profile
#print axioms PhysicalEquivalent.budget
