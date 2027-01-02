import Std
namespace PhysicalRenew

abbrev Field := Int → Int → Int → Nat

def cell (s p : Nat) := ((s + 1) / 3 + p) % 2
def step (a b : Field) (x y z : Int) :=
  cell (b (x+1) y z + b (x-1) y z + b x (y+1) z + b x (y-1) z +
    b x y (z+1) + b x y (z-1)) (a x y z)

structure Reg where
  s : Bool
  p : Bool
  a : Bool
  e : Bool
  deriving DecidableEq

def axis (r : Reg) (x : Int) : Nat :=
  if x=0 then r.s.toNat else if x=1 then r.p.toNat else
  if x=2 then r.a.toNat else if x=3 then r.e.toNat else 0

def line (r : Reg) : Field := fun x y z =>
  if y=0 ∧ z=0 then axis r x else 0

def tick (a b : Reg) : Reg :=
  ⟨a.s, a.p ^^ (b.s && b.a), a.a ^^ (b.p && b.e), a.e⟩

theorem low (r : Reg) (x : Int) : axis r x ≤ 1 := by
  have h : ∀ b : Bool, b.toNat ≤ 1 := by decide
  unfold axis
  repeat first | apply h | split | decide

theorem single (p b : Bool) : cell b.toNat p.toNat = p.toNat := by
  cases p <;> cases b <;> decide

theorem pair (p u v : Bool) :
    cell (u.toNat + v.toNat) p.toNat = (p ^^ (v && u)).toNat := by
  cases p <;> cases u <;> cases v <;> decide

/-- Exact embedding in three dimensions including every exterior cell. -/
theorem embed (a b : Reg) : step (line a) (line b) = line (tick a b) := by
  funext x y z
  by_cases h : y=0 ∧ z=0
  · obtain ⟨rfl,rfl⟩ := h
    simp [step,line]
    by_cases h0 : x=0
    · subst x; simp [axis,tick,single]
    by_cases h1 : x=1
    · subst x; simp [axis,tick,pair]
    by_cases h2 : x=2
    · subst x; simp [axis,tick,pair]
    by_cases h3 : x=3
    · subst x; simp [axis,tick,single]
    have u := low b (x+1)
    have v := low b (x-1)
    have w : axis b (x+1) = 0 ∨ axis b (x-1) = 0 := by
      unfold axis
      repeat first | (solve | omega) | split
    have zero : ∀ r : Reg, axis r x = 0 := by intro r; simp [axis,h0,h1,h2,h3]
    rw [zero a,zero (tick a b)]
    unfold cell
    omega
  · have u := low b x
    simp [step,line,h,cell]
    repeat first | (solve | omega) | split


def world : Nat → Field × Field → Field × Field
  | 0, w => w
  | n+1, w => let q := world n w; (q.2, step q.1 q.2)

def bench : Nat → Reg × Reg → Reg × Reg
  | 0, w => w
  | n+1, w => let q := bench n w; (q.2, tick q.1 q.2)

def realize (w : Reg × Reg) : Field × Field := (line w.1, line w.2)

theorem confined (n : Nat) (w : Reg × Reg) :
    world n (realize w) = realize (bench n w) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [world,ih,bench]; simp only [realize,embed]

def ready (x y : Bool) : Reg × Reg := (⟨y,false,true,true⟩,⟨x,false,true,true⟩)

theorem six (x y : Bool) : bench 6 (ready x y) = ready x y := by
  cases x <;> cases y <;> decide

theorem addTime (n m : Nat) (w : Reg × Reg) :
    bench (n+m) w = bench m (bench n w) := by
  induction m with
  | zero => rfl
  | succ m ih => rw [← Nat.add_assoc,bench,ih]; rfl

theorem everyCycle (x y : Bool) (k : Nat) :
    bench (6*k) (ready x y) = ready x y := by
  induction k with
  | zero => rfl
  | succ k ih => rw [Nat.mul_succ,addTime,ih,six]

theorem renewed (x y : Bool) (k : Nat) :
    world (6*k) (realize (ready x y)) = realize (ready x y) := by
  rw [confined,everyCycle]

theorem measured (x y : Bool) (k : Nat) :
    (world (6*k+1) (realize (ready x y))).2 1 0 0 = x.toNat ∧
    (world (6*k+2) (realize (ready x y))).2 2 0 0 = (!x).toNat ∧
    (world (6*k+2) (realize (ready x y))).2 1 0 0 = y.toNat ∧
    (world (6*k+3) (realize (ready x y))).2 2 0 0 = (!y).toNat := by
  simp only [confined,addTime (6*k),everyCycle]
  cases x <;> cases y <;> decide

def replacePointer (f : Field) (v : Bool) : Field := fun x y z =>
  if x=1 ∧ y=0 ∧ z=0 then v.toNat else f x y z

/-- The pointer at either write determines its own following action.
    This is an intervention for diagnosis, outside the free trajectory. -/
theorem mediated (x y v : Bool) (k i : Nat) (hi : i=1 ∨ i=2) :
    let w := world (6*k+i) (realize (ready x y))
    step w.1 (replacePointer w.2 v) 2 0 0 = (!v).toNat := by
  simp only [confined,addTime (6*k),everyCycle]
  rcases hi with rfl | rfl <;> cases x <;> cases y <;> cases v <;> decide


/- Diagnostic relaxation. Prescribe sample S at each date, and keep E=1.
   Only the two interior registers and their one-tick memory are updated. -/
abbrev Inside := (Bool × Bool) × (Bool × Bool)
def clear : Inside := ((false,true),(false,true))

def drive (q : Inside) (s : Bool) : Inside :=
  (q.2, q.1.1 ^^ (s && q.2.2), q.1.2 ^^ q.2.1)

def inside (w : Reg × Reg) : Inside := ((w.1.p,w.1.a),(w.2.p,w.2.a))

theorem drivenLaw (a b : Reg) (h : b.e = true) :
    inside (b,tick a b) = drive (inside (a,b)) b.s := by
  simp [inside,tick,drive,h]

theorem replay (x y u v w z : Bool) :
    drive (drive (drive (drive (drive (drive clear x) y) u) v) w) z = clear ↔
    (u=true → x=true) ∧ (v=true → y=true) ∧ w=x ∧ z=y := by
  revert x y u v w z
  decide

theorem earliest (u v w : Bool) :
    let q1 := drive clear true
    let q2 := drive q1 true
    let q3 := drive q2 u
    let q4 := drive q3 v
    let q5 := drive q4 w
    q1 ≠ clear ∧ q2 ≠ clear ∧ q3 ≠ clear ∧ q4 ≠ clear ∧ q5 ≠ clear := by
  revert u v w
  decide

end PhysicalRenew

#print axioms PhysicalRenew.embed
#print axioms PhysicalRenew.confined
#print axioms PhysicalRenew.renewed
#print axioms PhysicalRenew.measured
#print axioms PhysicalRenew.mediated
#print axioms PhysicalRenew.drivenLaw
#print axioms PhysicalRenew.replay
#print axioms PhysicalRenew.earliest

namespace PhysicalRenew

def Fits (a : Field) (r : Reg) := ∀ x y z, x ≤ 5 → a x y z = line r x y z
def Binary (a : Field) := ∀ x y z, a x y z ≤ 1

theorem separate (a b : Field) (u v : Reg) (ha : Fits a u) (hb : Fits b v) (bb : Binary b) :
    Fits (step a b) (tick u v) := by
  intro x y z h
  by_cases edge : x=5
  · subst x
    rw [step, hb _ _ _ (by decide : (5:Int)-1 ≤ 5), hb 5 (y+1) z (by decide),
      hb 5 (y-1) z (by decide), hb 5 y (z+1) (by decide), hb 5 y (z-1) (by decide),
      ha 5 y z (by decide)]
    simp [line,axis,cell]
    have t := bb 6 y z
    omega
  rw [← embed,step,step,ha x y z h,hb (x+1) y z (by omega),hb (x-1) y z (by omega),
    hb x (y+1) z h,hb x (y-1) z h,hb x y (z+1) h,hb x y (z-1) h]

theorem isolated (n : Nat) (a b : Field) (u v : Reg)
    (ha : Fits a u) (hb : Fits b v) (bb : Binary b) :
    Fits (world n (a,b)).1 (bench n (u,v)).1 ∧
    Fits (world n (a,b)).2 (bench n (u,v)).2 ∧ Binary (world n (a,b)).2 := by
  induction n with
  | zero => exact ⟨ha,hb,bb⟩
  | succ n ih =>
    obtain ⟨p,q,r⟩ := ih
    rw [world,bench]
    refine ⟨q,separate _ _ _ _ p q r,?_⟩
    intro x y z
    change cell _ _ ≤ 1
    unfold cell
    omega

end PhysicalRenew
#print axioms PhysicalRenew.isolated
