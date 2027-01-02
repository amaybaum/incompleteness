import Contact

/- One physical receiver for a sequence of individually specified inputs.
   Import only the preceding checkpoint's native rule and cube lemma. -/
namespace SupplyTrain
open PhysicalContact

abbrev Word := Int → Bool
abbrev Tag := Int → Int → Int → Bool

def total (b : Field) (x y z : Int) :=
  b (x+1) y z + b (x-1) y z + b x (y+1) z + b x (y-1) z +
  b x y (z+1) + b x y (z-1)

def Sparse (h : Tag) := ∀ x y z, total (fun i j k => (h i j k).toNat) x y z ≤ 1

def tag : Tag := fun x y z =>
  if (x=0 ∨ x=1) ∧ y=0 ∧ z=0 then true else false

theorem sparse : Sparse tag := by
  intro x y z
  simp only [total,tag]
  repeat first | (solve | omega) | (solve | decide) | split

def val (b h : Bool) : Nat := (b ^^ h).toNat
def frame (u : Word) (h : Tag) (t : Int) : Field :=
  fun x y z => val (u (x+y+z+t)) (h x y z)

theorem dev (b h : Bool) : val b h ≤ b.toNat + h.toNat ∧
    b.toNat ≤ val b h + h.toNat := by
  cases b <;> cases h <;> decide

theorem rounded (a b h : Bool) (s : Nat)
    (hi : s ≤ 3*a.toNat + 3*b.toNat + 1)
    (lo : 3*a.toNat + 3*b.toNat ≤ s + 1) :
    cell s (val b h) = val a h := by
  cases a <;> cases b <;> cases h <;> simp [val,cell] at * <;> omega

theorem travels (u : Word) (h : Tag) (hs : Sparse h) (t : Int) :
    step (frame u h (t-1)) (frame u h t) = frame u h (t+1) := by
  funext x y z
  let a := u (x+y+z+(t+1))
  let b := u (x+y+z+(t-1))
  have p := dev a (h (x+1) y z)
  have q := dev a (h x (y+1) z)
  have r := dev a (h x y (z+1))
  have l := dev b (h (x-1) y z)
  have m := dev b (h x (y-1) z)
  have n := dev b (h x y (z-1))
  have k := hs x y z
  simp only [total] at k
  unfold step frame
  rw [show x+1+y+z+t=x+y+z+(t+1) by omega, show x-1+y+z+t=x+y+z+(t-1) by omega,
      show x+(y+1)+z+t=x+y+z+(t+1) by omega, show x+(y-1)+z+t=x+y+z+(t-1) by omega,
      show x+y+(z+1)+t=x+y+z+(t+1) by omega, show x+y+(z-1)+t=x+y+z+(t-1) by omega]
  apply rounded a b
  all_goals unfold a b at *; omega

theorem follows (u : Word) (n : Nat) :
    run (frame u tag (-1)) (frame u tag 0) n =
      (frame u tag (n-1), frame u tag n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [run, ih]
    simp only [travels u tag sparse, Int.natCast_succ, Int.add_sub_cancel]


def Loaded (a b : Field) (u : Word) (T : Nat) : Prop :=
  Agree (T+1 : Int) a (frame u tag (-1)) ∧ Agree (T+1 : Int) b (frame u tag 0)

theorem finite (a b : Field) (u : Word) (T n : Nat) (hl : Loaded a b u T) (ht : n ≤ T) :
    Agree 1 (run a b n).1 (frame u tag (n-1)) ∧
    Agree 1 (run a b n).2 (frame u tag n) := by
  have p := cone _ _ _ _ _ hl.1 hl.2 n
  rw [follows] at p
  exact ⟨fun x y z g => p.1 x y z (by unfold Box at *; omega),
    fun x y z g => p.2 x y z (by unfold Box at *; omega)⟩

def poke (w : Field) (p : Bool) : Field := fun x y z =>
  if x=0 ∧ y=1 ∧ z=0 then p.toNat else w x y z

/-- A single neighbouring cell determines what the target does even when
    the preceding data are not zero. The intervention is only diagnostic. -/
theorem transfer (a b : Field) (u : Word) (T n : Nat) (hl : Loaded a b u T)
    (ht : n+1 ≤ T) :
    (run a b n).2 0 1 0 = (u (n+1)).toNat ∧
    (run a b (n+1)).2 0 0 0 = (!u (n+1)).toNat ∧
    ∀ p, step (run a b n).1 (poke (run a b n).2 p) 0 0 0 = (!p).toNat := by
  obtain ⟨g,h⟩ := finite a b u T n hl (by omega)
  refine ⟨?_, ?_, ?_⟩
  · rw [h 0 1 0 (by unfold Box; decide)]
    simp [frame,tag,val,Int.add_comm]
  · rw [(finite a b u T (n+1) hl ht).2 0 0 0 (by unfold Box; decide)]
    simp [frame,tag,val]
  · intro p
    simp [step,poke,g 0 0 0 (by unfold Box; decide),
      h 1 0 0 (by unfold Box; decide), h (-1) 0 0 (by unfold Box; decide),
      h 0 (-1) 0 (by unfold Box; decide), h 0 0 1 (by unfold Box; decide),
      h 0 0 (-1) (by unfold Box; decide)]
    simp only [frame, show (1:Int)+0+0+n=n+1 by omega, show (-1:Int)+0+0+n=n-1 by omega,
      show (0:Int)+0+1+n=n+1 by omega, show (0:Int)+0+(-1)+n=n-1 by omega,
      show (0:Int)+(-1)+0+n=n-1 by omega, show (0:Int)+0+0+(n-1)=n-1 by omega]
    cases u (n+1) <;> cases u (n-1) <;> cases p <;> decide


def train (bits : Nat → Bool) (i : Int) : Bool :=
  if 0 ≤ i ∧ i%5=2 then bits (i.toNat / 5) else false

def Ready (w : Field × Field) : Prop :=
  ∀ x y z, Box 1 x y z → -1 ≤ x+y+z → x+y+z ≤ 1 →
    w.1 x y z = (tag x y z).toNat ∧ w.2 x y z = (tag x y z).toNat

theorem blank (bits : Nat → Bool) (j : Nat) (i : Int)
    (l : 5*(j:Int)-2 ≤ i) (r : i ≤ 5*(j:Int)+1) : train bits i = false := by
  unfold train
  split <;> first | omega | rfl

theorem reset (a b : Field) (bits : Nat → Bool) (m j : Nat)
    (hl : Loaded a b (train bits) (5*m)) (hj : j ≤ m) :
    Ready (run a b (5*j)) := by
  intro x y z h l r
  obtain ⟨p,q⟩ := finite a b (train bits) (5*m) (5*j) hl (by omega)
  rw [p x y z h, q x y z h]
  unfold frame
  rw [blank bits j _ (by omega) (by omega), blank bits j _ (by omega) (by omega)]
  cases tag x y z <;> decide

theorem fresh (a b : Field) (bits : Nat → Bool) (m j : Nat)
    (hl : Loaded a b (train bits) (5*m)) (hj : j < m) :
    Ready (run a b (5*j)) ∧
    (run a b (5*j+1)).2 0 1 0 = (bits j).toNat ∧
    (run a b (5*j+2)).2 0 0 0 = (!bits j).toNat ∧
    (∀ p, step (run a b (5*j+1)).1 (poke (run a b (5*j+1)).2 p) 0 0 0 = (!p).toNat) ∧
    Ready (run a b (5*(j+1))) := by
  have k := transfer a b (train bits) (5*m) (5*j+1) hl (by omega)
  have ht : train bits ((↑(5*j+1) : Int)+1) = bits j := by
    unfold train
    split
    · congr 1
      omega
    · omega
  rw [ht] at k
  exact ⟨reset a b bits m j hl (by omega), k.1, k.2.1, k.2.2,
    reset a b bits m (j+1) hl (by omega)⟩

end SupplyTrain
#print axioms SupplyTrain.sparse
#print axioms SupplyTrain.travels
#print axioms SupplyTrain.finite
#print axioms SupplyTrain.transfer
#print axioms SupplyTrain.reset
#print axioms SupplyTrain.fresh
