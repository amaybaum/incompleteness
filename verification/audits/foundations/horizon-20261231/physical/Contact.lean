import Std
/- A finite experiment in the original six-neighbour rounded rule, q=2.
   The time-zero data segment lies on z=1, x+y=D. Receiver, target and
   enable are consecutive cells on the z-axis at 0, -1 and -2. -/
namespace PhysicalContact
abbrev Field := Int → Int → Int → Nat
def cell (s p : Nat) := ((s+1)/3 + p) % 2
def step (a b : Field) (x y z : Int) :=
  cell (b (x+1) y z + b (x-1) y z + b x (y+1) z + b x (y-1) z +
    b x y (z+1) + b x y (z-1)) (a x y z)
def run (a b : Field) : Nat → Field × Field
  | 0 => (a,b)
  | t+1 => let w := run a b t; (w.2, step w.1 w.2)

def base (e : Bool) (x y z : Int) : Nat :=
  if x=0 ∧ y=0 ∧ (z= -1 ∨ (z= -2 ∧ e = true)) then 1 else 0
def start (D : Nat) (f : Int → Bool) (e : Bool) : Field := fun x y z =>
  if z = 1 ∧ x+y = (D:Int) then (f x).toNat else base e x y z

def allOn (f : Int → Bool) : Nat → Int → Bool
  | 0, x => f x
  | n+1, x => allOn f n (x+1) && allOn f n x

theorem and_spec (f : Int → Bool) (t : Nat) (x : Int) :
    allOn f t x = true ↔ ∀ i : Int, x ≤ i → i ≤ x+t → f i = true := by
  induction t generalizing x with
  | zero =>
    rw [allOn]
    constructor
    · intro h i a b
      rwa [show i=x by omega]
    · intro h
      exact h x (by omega) (by omega)
  | succ t ih =>
    rw [allOn, Bool.and_eq_true, ih, ih]
    constructor
    · rintro ⟨p,q⟩ i h l
      by_cases j : i = x
      · exact q i h (by omega)
      · exact p i (by omega) (by omega)
    · intro h
      exact ⟨fun i a b => h i (by omega) (by omega), fun i a b => h i a (by omega)⟩

def wave (D : Nat) (f : Int → Bool) (e : Bool) := run (base e) (start D f e)

theorem bounded (D : Nat) (f : Int → Bool) (e : Bool) (t : Nat) (x y z : Int) :
    (wave D f e t).2 x y z ≤ 1 := by
  cases t with
  | zero =>
    simp only [wave,run,start,base]
    split
    · cases f x <;> decide
    · split <;> decide
  | succ t =>
    simp only [wave,run,step,cell]
    omega

def Front (D : Nat) (f : Int → Bool) (e : Bool) (t : Nat) : Prop :=
  (∀ x y z, z ≠ 1 → (wave D f e t).2 x y z = base e x y z) ∧
  (∀ x y z, z ≠ 1 → (wave D f e t).1 x y z = base e x y z) ∧
  (∀ x y, x+y < (D:Int)-t → (wave D f e t).2 x y 1 = 0) ∧
  (∀ x y, x+y ≤ (D:Int)-t → (wave D f e t).1 x y 1 = 0) ∧
  (∀ x y, x+y = (D:Int)-t → (wave D f e t).2 x y 1 = (allOn f t x).toNat)

theorem back (D : Nat) (f : Int → Bool) (e : Bool) (t : Nat) (ht : t < D)
    (h : Front D f e t) (x y z : Int) (hz : z ≠ 1) :
    step (wave D f e t).1 (wave D f e t).2 x y z = base e x y z := by
  obtain ⟨u,v,w,_⟩ := h
  rw [step, u _ _ _ hz, u _ _ _ hz, u _ _ _ hz, u _ _ _ hz, v _ _ _ hz]
  have low := bounded D f e t x y 1
  by_cases j : z = 2
  · subst z
    rw [u x y _ (by decide)]
    simp [base,cell]
    omega
  by_cases k : z = 0
  · subst z
    rw [u x y _ (by decide : (0:Int)-1 ≠ 1)]
    by_cases g : x=0 ∧ y=0
    · obtain ⟨rfl,rfl⟩ := g
      rw [show (0:Int)+1 = 1 from rfl, w 0 0 (by omega)]
      simp [base,cell]
    · simp [base,cell,g]
      omega
  rw [u x y _ (by omega : z+1 ≠ 1), u x y _ (by omega : z-1 ≠ 1)]
  unfold base cell
  repeat first | (solve | omega) | split

theorem front (D : Nat) (f : Int → Bool) (e : Bool) (t : Nat) (ht : t ≤ D) :
    Front D f e t := by
  induction t with
  | zero =>
    simp only [Front, wave, run, start, allOn, Int.natCast_zero, Int.sub_zero]
    refine ⟨?_, fun _ _ _ _ => trivial, ?_, ?_, ?_⟩
    · intro x y z hz; simp [hz]
    · intro x y h; simp [show x+y ≠ D by omega, base]
    · intro x y _; simp [base]
    · intro x y h; simp [h]
  | succ t ih =>
    have h := ih (by omega)
    have u := h.1
    have w := h.2.2.1
    have l := h.2.2.2.1
    have r := h.2.2.2.2
    change (∀ x y z, z ≠ 1 → step (wave D f e t).1 (wave D f e t).2 x y z = base e x y z) ∧ _
    refine ⟨back D f e t ht h, u, ?_, ?_, ?_⟩
    · intro x y a
      change step (wave D f e t).1 (wave D f e t).2 x y 1 = 0
      rw [step, w _ _ (by omega), w _ _ (by omega), w _ _ (by omega), w _ _ (by omega),
        u x y _ (by decide : (1:Int)+1 ≠ 1), u x y _ (by decide : (1:Int)-1 ≠ 1), l _ _ (by omega)]
      simp [base,cell]
    · intro x y a
      exact w x y (by omega)
    · intro x y a
      change step (wave D f e t).1 (wave D f e t).2 x y 1 = _
      rw [step, r _ _ (by omega), w _ _ (by omega), r _ _ (by omega), w _ _ (by omega),
        u x y _ (by decide : (1:Int)+1 ≠ 1), u x y _ (by decide : (1:Int)-1 ≠ 1), l _ _ (by omega), allOn]
      simp [base,cell]
      cases allOn f t (x+1) <;> cases allOn f t x <;> decide
end PhysicalContact

namespace PhysicalContact
theorem write_bit (D : Nat) (f : Int → Bool) (e : Bool) :
    (wave D f e (D+1)).2 0 0 0 = (allOn f D 0).toNat := by
  have h := front D f e D (by omega)
  have u := h.1
  have v := h.2.1
  have w := h.2.2.2.2 0 0 (by omega)
  change step (wave D f e D).1 (wave D f e D).2 0 0 0 = _
  simp only [step, Int.zero_add, Int.zero_sub, u _ _ 0 (by decide),
    u _ _ (-1) (by decide), v _ _ 0 (by decide), w]
  cases allOn f D 0 <;> simp [base,cell]

theorem below (D : Nat) (f : Int → Bool) (e : Bool) (x y z : Int) (hz : z < 0) :
    (wave D f e (D+1)).2 x y z = base e x y z := by
  have h := front D f e D (by omega)
  have u := h.1
  change step (wave D f e D).1 (wave D f e D).2 x y z = _
  rw [step, u _ _ _ (by omega : z ≠ 1), u _ _ _ (by omega : z ≠ 1),
    u _ _ _ (by omega : z ≠ 1), u _ _ _ (by omega : z ≠ 1),
    u x y _ (by omega : z+1 ≠ 1), u x y _ (by omega : z-1 ≠ 1),
    h.2.1 _ _ _ (by omega : z ≠ 1)]
  unfold base cell
  repeat first | (solve | omega) | split

theorem act (D : Nat) (f : Int → Bool) (e : Bool) :
    (wave D f e (D+2)).2 0 0 (-1) = (!(e && allOn f D 0)).toNat := by
  change step (wave D f e (D+1)).1 (wave D f e (D+1)).2 0 0 (-1) = _
  have h : (wave D f e (D+1)).1 0 0 (-1) = 1 := by
    change (wave D f e D).2 0 0 (-1) = _
    rw [(front D f e D (by omega)).1 0 0 (-1) (by decide)]
    simp [base]
  rw [step, h, show (-1:Int)+1 = 0 by decide, write_bit]
  simp only [below D f e _ _ (-1) (by decide), below D f e _ _ (-1-1) (by decide)]
  cases e <;> cases allOn f D 0 <;> decide

def Box (r x y z : Int) := -r ≤ x ∧ x ≤ r ∧ -r ≤ y ∧ y ≤ r ∧ -r ≤ z ∧ z ≤ r

def Agree (r : Int) (a b : Field) := ∀ x y z, Box r x y z → a x y z = b x y z

theorem cone (r : Int) (a b c d : Field) (ha : Agree r a c) (hb : Agree r b d)
    (n : Nat) : Agree (r-n) (run a b n).1 (run c d n).1 ∧
      Agree (r-n) (run a b n).2 (run c d n).2 := by
  induction n with
  | zero => simpa [run] using And.intro ha hb
  | succ n ih =>
    obtain ⟨u,v⟩ := ih
    constructor
    · intro x y z h
      exact v x y z (by unfold Box at *; omega)
    · intro x y z h
      simp only [run,step]
      rw [u x y z (by unfold Box at *; omega), v (x+1) y z (by unfold Box at *; omega),
        v (x-1) y z (by unfold Box at *; omega), v x (y+1) z (by unfold Box at *; omega),
        v x (y-1) z (by unfold Box at *; omega), v x y (z+1) (by unfold Box at *; omega),
        v x y (z-1) (by unfold Box at *; omega)]

/-- No assumption on the exterior. The record survives in the older slot
    as the target changes, and the enable register can veto its use. -/
theorem measurement (D : Nat) (f : Int → Bool) (e : Bool) (a b : Field)
    (ha : Agree (D+3 : Int) a (base e)) (hb : Agree (D+3 : Int) b (start D f e)) :
    (run a b (D+2)).1 0 0 0 = (allOn f D 0).toNat ∧
    (run a b (D+2)).2 0 0 (-1) = (!(e && allOn f D 0)).toNat := by
  have h := cone _ _ _ _ _ ha hb (D+2)
  constructor
  · exact (h.1 0 0 0 (by unfold Box; omega)).trans (write_bit D f e)
  · exact (h.2 0 0 (-1) (by unfold Box; omega)).trans (act D f e)
end PhysicalContact
#print axioms PhysicalContact.and_spec
#print axioms PhysicalContact.front
#print axioms PhysicalContact.write_bit
#print axioms PhysicalContact.act
#print axioms PhysicalContact.cone
#print axioms PhysicalContact.measurement
