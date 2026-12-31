import Std

/- Binary nearest-neighbour dynamics in three dimensions. A bit mask is
   used only to state an explicit candidate orbit, never in rule step. -/
namespace PhysicalPrepare

abbrev Field := Int → Int → Int → Nat

def cell (s p : Nat) := ((s+1)/3 + p) % 2

def step (a b : Field) (x y z : Int) :=
  cell (b (x+1) y z + b (x-1) y z + b x (y+1) z + b x (y-1) z +
    b x y (z+1) + b x y (z-1)) (a x y z)

def run (a b : Field) : Nat → Field × Field
  | 0 => (a,b)
  | t+1 => let w := run a b t; (w.2, step w.1 w.2)

def inside (x y z : Int) : Prop := -1 ≤ x ∧ x ≤ 1 ∧ -1 ≤ y ∧ y ≤ 1 ∧ z = 0

instance (x y z : Int) : Decidable (inside x y z) := by unfold inside; infer_instance

def patch (m : Nat) (x y z : Int) : Nat :=
  if inside x y z then (m >>> (x+1 + 3*(y+1)).toNat) % 2 else 0

theorem bit (m : Nat) (x y z : Int) : patch m x y z ≤ 1 := by
  unfold patch
  split <;> omega

theorem confined (m n : Nat) (x y z : Int) (h : ¬inside x y z) :
    step (patch m) (patch n) x y z = 0 := by
  have f (u v w : Int) (a : ¬inside u v w) : patch n u v w = 0 := by simp [patch,a]
  have pm : patch m x y z = 0 := by simp [patch,h]
  rw [step,pm,cell]
  unfold inside at h
  by_cases hz : z=0
  · rw [f x y (z+1) (by unfold inside; omega), f x y (z-1) (by unfold inside; omega)]
    by_cases hx : -1 ≤ x ∧ x ≤ 1
    · rw [f (x+1) y z (by unfold inside; omega), f (x-1) y z (by unfold inside; omega)]
      by_cases hy : y < -1
      · rw [f x (y-1) z (by unfold inside; omega)]
        have := bit n x (y+1) z
        omega
      · rw [f x (y+1) z (by unfold inside; omega)]
        have := bit n x (y-1) z
        omega
    · rw [f x (y+1) z (by unfold inside; omega), f x (y-1) z (by unfold inside; omega)]
      by_cases hx' : x < -1
      · rw [f (x-1) y z (by unfold inside; omega)]
        have := bit n (x+1) y z
        omega
      · rw [f (x+1) y z (by unfold inside; omega)]
        have := bit n (x-1) y z
        omega
  · rw [f (x+1) y z (by unfold inside; omega), f (x-1) y z (by unfold inside; omega),
        f x (y+1) z (by unfold inside; omega), f x (y-1) z (by unfold inside; omega)]
    by_cases g : z < 0
    · rw [f x y (z-1) (by unfold inside; omega)]
      have := bit n x y (z+1)
      omega
    · rw [f x y (z+1) (by unfold inside; omega)]
      have := bit n x y (z-1)
      omega

def masks (b : Bool) : List Nat :=
  if b then [69,10,84,160,324,0,324,160,84,10,69,0]
  else [5,2,5,0,5,2,5,0,5,2,5,0]

def frame (b : Bool) (t : Nat) := patch ((masks b)[t%12]?.getD 0)

set_option maxHeartbeats 1600000 in
theorem table : ∀ (b : Bool) (k : Fin 12) (i j : Fin 3),
    step (frame b (k.val+11)) (frame b k.val) (i.val-1 : Int) (j.val-1 : Int) 0 =
    frame b (k.val+1) (i.val-1 : Int) (j.val-1 : Int) 0 := by decide +kernel


theorem valid (b : Bool) (t : Nat) :
    step (frame b (t+11)) (frame b t) = frame b (t+1) := by
  funext x y z
  by_cases h : inside x y z
  · unfold inside at h
    obtain ⟨_,_,_,_,rfl⟩ := h
    have a := table b ⟨t%12,by omega⟩ ⟨(x+1).toNat,by omega⟩ ⟨(y+1).toNat,by omega⟩
    simp only [show ((x+1).toNat : Int)-1=x by omega,show ((y+1).toNat : Int)-1=y by omega] at a
    unfold frame at a ⊢
    rw [show (t%12+11)%12=(t+11)%12 by omega, show (t%12+1)%12=(t+1)%12 by omega,
        Nat.mod_mod] at a
    exact a
  · unfold frame
    rw [confined _ _ _ _ _ h]
    simp [patch,h]

def blank : Field := fun _ _ _ => 0

def seed (b : Bool) : Field :=
  fun x y z => if z = 0 ∧ ((y = -1 ∧ (x = -1 ∨ x = 1)) ∨
                          (b=true ∧ x = -1 ∧ y=1)) then 1 else 0

theorem start (b : Bool) : (blank, seed b) = (frame b 11,frame b 0) := by
  apply Prod.ext
  · funext x y z
    change 0 = frame b 11 x y z
    have zero : (masks b)[11%12]?.getD 0 = 0 := by cases b <;> decide
    unfold frame
    rw [zero]
    simp [patch]
  · funext x y z
    by_cases h : inside x y z
    · have finite : ∀ (v : Bool) (i j : Fin 3),
          seed v (i.val-1 : Int) (j.val-1 : Int) 0 =
          frame v 0 (i.val-1 : Int) (j.val-1 : Int) 0 := by decide +kernel
      unfold inside at h
      obtain ⟨_,_,_,_,rfl⟩ := h
      have a := finite b ⟨(x+1).toNat,by omega⟩ ⟨(y+1).toNat,by omega⟩
      rw [show ((x+1).toNat : Int)-1=x by omega,show ((y+1).toNat : Int)-1=y by omega] at a
      exact a
    · simp only [seed,frame,patch,ite_eq_right h]
      unfold inside at h
      split <;> omega

theorem orbit (b : Bool) (t : Nat) :
    run blank (seed b) t = (frame b (t+11), frame b t) := by
  induction t with
  | zero => exact start b
  | succ t ih =>
    rw [run,ih]
    simp only [valid]
    have g : frame b (t+1+11) = frame b t := by
      unfold frame
      rw [show (t+1+11)%12=t%12 by omega]
    rw [g]

theorem restored (b : Bool) (n : Nat) :
    run blank (seed b) (12*n) = (blank, seed b) := by
  rw [orbit,start]
  unfold frame
  rw [show (12*n+11)%12=11%12 by omega, show 12*n%12=0%12 by omega]


def replace (b : Field) (x₀ y₀ : Int) (v : Bool) : Field :=
  fun x y z => if x=x₀ ∧ y=y₀ ∧ z=0 then v.toNat else b x y z

def pass (b : Bool) (n : Nat) := run blank (seed b) n

theorem measure (b : Bool) :
    (pass b 0).2 0 (-1) 0 = 0 ∧ (pass b 0).2 0 0 0 = 0 ∧ (pass b 0).2 1 0 0 = 0 ∧
    (pass b 1).2 0 (-1) 0 = 1 ∧ (pass b 1).2 (-1) 0 0 = b.toNat ∧
    (pass b 1).2 0 0 0 = 0 ∧ (pass b 1).2 1 0 0 = 0 ∧
    (pass b 2).2 0 0 0 = b.toNat ∧ (pass b 2).2 1 0 0 = 0 ∧
    (pass b 3).1 0 0 0 = b.toNat ∧ (pass b 3).2 1 0 0 = b.toNat := by
  simp only [pass, orbit]
  cases b <;> decide +kernel

theorem causal (b v : Bool) :
    step (pass b 1).1 (replace (pass b 1).2 0 (-1) v) 0 0 0 = (b && v).toNat ∧
    step (pass b 2).1 (replace (pass b 2).2 0 0 v) 1 0 0 = v.toNat := by
  simp only [pass,orbit]
  cases b <;> cases v <;> decide +kernel

/-- On the all-zero older slice, at most one present excitation cannot
    create a ready bit anywhere at the first tick. -/
theorem single (a c d : Int) :
    step blank (fun x y z => if x=a ∧ y=c ∧ z=d then 1 else 0) = blank := by
  funext x y z
  simp only [step,blank,cell]
  repeat first | (solve | omega) | split

end PhysicalPrepare
#print axioms PhysicalPrepare.confined
#print axioms PhysicalPrepare.orbit
#print axioms PhysicalPrepare.restored
#print axioms PhysicalPrepare.measure
#print axioms PhysicalPrepare.causal
#print axioms PhysicalPrepare.single
