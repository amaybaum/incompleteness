import Retained

/-!
# A bounded first-hit law

A column records the two unconditional first-hit masses at one tick.
Lists start at tick one and are padded by zeros whenever a branch ends.
A start already absorbed is charged separately at tick zero.
-/
namespace Records.Race
open Std Lean.Grind Classical
noncomputable section

structure Tick (K : Type) where
  pos : K
  neg : K

variable {K : Type} [Field K]

def Tick.scale (r : Tick K) : Tick K := ⟨r.pos/2,r.neg/2⟩
def Tick.mid (r s : Tick K) : Tick K := ⟨(r.pos+s.pos)/2,(r.neg+s.neg)/2⟩
def Tick.pay (g : K → K) (r : Tick K) := r.pos*g 1 + r.neg*g 0
def Tick.mass (r : Tick K) := r.pos + r.neg

def blend : List (Tick K) → List (Tick K) → List (Tick K)
  | [], ys => ys.map Tick.scale
  | x::xs, [] => (x::xs).map Tick.scale
  | x::xs, y::ys => x.mid y :: blend xs ys

def done (w : K) : Prop := w = 0 ∨ w = 1
def active (w : K) : K := if done w then 0 else 1
def terminal (w : K) : Tick K := ⟨if w = 1 then 1 else 0, if w = 0 then 1 else 0⟩

variable [LT K]

def up (w : K) := w + lower w (1-w)
def down (w : K) := w - lower w (1-w)

/-- Every still-live node branches with two equal weights. A stopped
node is retained, never tested for a second first hit. -/
def stopped (g : K → K) : Nat → K → K
  | 0, w => g w
  | n+1, w => if done w then g w else (stopped g n (up w)+stopped g n (down w))/2

def timeline : Nat → K → List (Tick K)
  | 0, _ => []
  | n+1, w => if done w then [] else
      (terminal (up w)).mid (terminal (down w)) ::
        blend (timeline n (up w)) (timeline n (down w))

variable [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem tick_bounds {w : K} (lo : 0 ≤ w) (hi : w ≤ 1) :
    0 ≤ up w ∧ up w ≤ 1 ∧ 0 ≤ down w ∧ down w ≤ 1 ∧
    (up w = 1 ∨ down w = 0) := by
  grind [up,down,lower]

theorem tick_mean (w a b : K) :
    ((up w*a+(1-up w)*b) + (down w*a+(1-down w)*b))/2 =
    w*a+(1-w)*b := by
  unfold up down
  grind

theorem neutral (n : Nat) (w a b : K) :
    stopped (fun x => x*a+(1-x)*b) n w = w*a+(1-w)*b := by
  induction n generalizing w with
  | zero => rfl
  | succ n ih =>
    rw [stopped,ih,ih,tick_mean]
    grind

theorem stopped_const (n : Nat) (w a : K) : stopped (fun _ => a) n w = a := by
  induction n generalizing w with
  | zero => rfl
  | succ n ih => rw [stopped,ih,ih]; grind

omit [LT K] [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem scale_pay (g : K → K) (xs : List (Tick K)) :
    tally (xs.map Tick.scale) (Tick.pay g) = tally xs (Tick.pay g)/2 := by
  induction xs with
  | nil => simp only [List.map_nil,tally]; grind
  | cons x xs ih =>
    simp only [List.map_cons,tally,ih,Tick.scale,Tick.pay]
    grind

omit [LT K] [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem blend_pay (g : K → K) (xs ys : List (Tick K)) :
    tally (blend xs ys) (Tick.pay g) = (tally xs (Tick.pay g)+tally ys (Tick.pay g))/2 := by
  induction xs generalizing ys with
  | nil => rw [blend,scale_pay,tally]; grind
  | cons x xs ih =>
    cases ys with
    | nil => rw [blend,scale_pay]; simp only [tally]; grind
    | cons y ys =>
      rw [blend,tally,ih]; simp only [tally]
      simp only [Tick.pay,Tick.mid]
      grind

theorem terminal_pay (g : K → K) (w : K) :
    Tick.pay g (terminal w) + active w * g w = g w := by
  have := Field.zero_ne_one (α := K)
  grind [Tick.pay,terminal,active,done]

/-- At any deadline, the total value is the sum over first hits and
the value still carried by surviving states. This also covers time zero. -/
theorem accounting (n : Nat) (g : K → K) (w : K) :
    stopped g n w = Tick.pay g (terminal w) +
      tally (timeline n w) (Tick.pay g) + stopped (fun x => active x*g x) n w := by
  induction n generalizing w with
  | zero =>
    simp only [stopped,timeline,tally]
    have := terminal_pay g w
    grind
  | succ n ih =>
    by_cases t : done w
    · simp only [stopped,timeline,if_pos t,tally]
      have := terminal_pay g w
      grind
    · simp only [stopped,timeline,if_neg t,tally,blend_pay]
      have ew : Tick.pay g (terminal w) = 0 := by
        have := terminal_pay g w
        rw [active,if_neg t] at this
        grind
      have eu := ih (up w)
      have ed := ih (down w)
      rw [ew]
      unfold Tick.pay Tick.mid at *
      grind

theorem coverage (n : Nat) (w : K) (live : ¬done w) :
    tally (timeline n w) Tick.mass + stopped active n w = 1 := by
  have h := accounting n (fun _ => 1) w
  have eq : Tick.pay (fun _ : K => 1) = Tick.mass := by
    funext r
    unfold Tick.pay Tick.mass
    grind
  have zero : (terminal w).mass = 0 := by grind [Tick.mass,terminal,done]
  simp only [eq,zero,stopped_const,Semiring.mul_one] at h
  grind

theorem residual_bounds (n : Nat) (w : K) :
    0 ≤ stopped active n w ∧ stopped active n w ≤ 1 := by
  induction n generalizing w with
  | zero => simp only [stopped]; grind [active]
  | succ n ih =>
    have := ih (up w)
    have := ih (down w)
    rw [stopped]
    grind [active]

omit [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem empty_timeline (n : Nat) {w : K} (h : done w) : timeline n w = [] := by
  cases n
  · rfl
  · rw [timeline, if_pos h]

omit [LT K] [LE K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem blend_right (xs : List (Tick K)) : blend xs [] = xs.map Tick.scale := by
  cases xs <;> rfl
end
end Records.Race

#print axioms Records.Race.tick_bounds
#print axioms Records.Race.tick_mean
#print axioms Records.Race.neutral
#print axioms Records.Race.blend_pay
#print axioms Records.Race.accounting
#print axioms Records.Race.coverage
#print axioms Records.Race.residual_bounds
