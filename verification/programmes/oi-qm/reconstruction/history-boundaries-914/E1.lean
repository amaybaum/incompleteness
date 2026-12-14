import Std

/-!
# A shared extreme in the rounded cubic rule

Use k = T - 1 - t and measure x from (T - 1)e towards -e.
The physical update runs from k + 1 and k to k - 1.
-/

namespace SharedExtreme

abbrev Slice := Int → Int → Int → Int
abbrev History := Int → Slice

def center (a : Int) : Int := (a + 32768) % 65536 - 32768
def kick (s p : Int) : Int := center ((s + 1) / 3 - p)
def step (p q : Slice) : Slice := fun x y z =>
  kick (q (x-1) y z + q (x+1) y z + q x (y-1) z +
        q x (y+1) z + q x y (z-1) + q x y (z+1)) (p x y z)

def Valid (u : Slice) : Prop := ∀ x y z, center (u x y z) = u x y z
def Legal (u : History) : Prop := ∀ k, u (k-1) = step (u (k+1)) (u k)

theorem inverse (p q : Slice) (hp : Valid p) : step (step p q) q = p := by
  funext x y z
  have h := hp x y z
  unfold step kick center at *
  omega

/-- One pair of successive slices, with the second at index n. -/
def pair (p q : Slice) : Nat → Slice × Slice
  | 0 => (p,q)
  | n+1 => let d := pair p q n
           (d.2, step d.1 d.2)

theorem pair_valid (p q : Slice) (hp : Valid p) (hq : Valid q) (n : Nat) :
    Valid (pair p q n).1 ∧ Valid (pair p q n).2 := by
  induction n with
  | zero => exact ⟨hp,hq⟩
  | succ n ih =>
    refine ⟨ih.2, ?_⟩
    intro x y z
    rw [pair]
    dsimp only [step, kick, center]
    omega

/-- Reverse iteration for k ≥ 0, physical forward iteration for k ≤ -1. -/
def history (p q : Slice) : History
  | .ofNat n => (pair p q n).2
  | .negSucc n => (pair q p n).2

theorem legal (p q : Slice) (hp : Valid p) (hq : Valid q) :
    Legal (history p q) := by
  intro k
  match k with
  | .ofNat n =>
    have h : history p q (Int.ofNat n - 1) = (pair p q n).1 := by
      cases n with
      | zero => rfl
      | succ m =>
        have e : Int.ofNat (m+1) - 1 = Int.ofNat m := by
          change (m : Int) + 1 - 1 = m
          omega
        rw [e]
        rfl
    rw [h]
    exact (inverse _ _ (pair_valid p q hp hq n).1).symm
  | .negSucc n =>
    have h : history p q (Int.negSucc n + 1) = (pair q p n).1 := by
      cases n <;> rfl
    rw [h]
    rfl

def Bit (l : Int) : Prop := l = 0 ∨ l = 1
def plain : Slice := fun _ y _ => if 0 < y then 1 else 0
def seed (T l r : Int) : Slice := fun x y z =>
  if x = 0 ∧ y = 0 ∧ z = 0 then l
  else if x = 2*T ∧ y = 0 ∧ z = 0 then r else plain x y z

theorem stationary : step plain plain = plain := by
  funext x y z
  unfold step plain kick center
  repeat' first | split | omega

def Inside (T k : Int) (q : Slice) : Prop :=
  ∀ x y z, k < x → x < 2*T-k → q x y z = plain x y z

def Front (T k l r : Int) (d : Slice × Slice) : Prop :=
  Inside T (k-1) d.1 ∧ Inside T k d.2 ∧
  d.2 k 0 0 = l ∧ d.2 (2*T-k) 0 0 = r

/-- Both axial neighbours are specified separately. All other inputs lie inside. -/
theorem axial {T k x l r : Int} {p q : Slice}
    (hp : Inside T (k-1) p) (hq : Inside T k q)
    (a : k < x) (b : x < 2*T-k) (hl : q (x-1) 0 0 = l) (hr : q (x+1) 0 0 = r) :
    step p q x 0 0 = kick (l+r+1) 0 := by
  unfold step
  rw [hl, hr, hq _ _ _ a b, hq _ _ _ a b, hq _ _ _ a b, hq _ _ _ a b,
      hp x 0 0 (by omega) (by omega)]
  simp [plain]

theorem advance {T k l r : Int} {p q : Slice}
    (hl : Bit l) (hr : Bit r) (h : Front T k l r (p,q)) (hk : k+1 < T) :
    Front T (k+1) l r (q, step p q) := by
  obtain ⟨hp,hq,al,ar⟩ := h
  dsimp only at hp hq al ar
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [show k + 1 - 1 = k by omega]
    exact hq
  · intro x y z a b
    change step p q x y z = plain x y z
    conv => rhs; rw [← stationary]
    unfold step
    rw [hq (x-1) _ _ (by omega) (by omega), hq (x+1) _ _ (by omega) (by omega),
        hq x _ _ (by omega) (by omega), hq x _ _ (by omega) (by omega),
        hq x _ _ (by omega) (by omega), hq x _ _ (by omega) (by omega),
        hp x _ _ (by omega) (by omega)]
  · have e : q (k+1-1) 0 0 = l := by rw [show k+1-1 = k by omega, al]
    have f : q (k+1+1) 0 0 = 0 := hq _ _ _ (by omega) (by omega)
    exact (axial hp hq (by omega) (by omega) e f).trans (by
      rcases hl with g | g <;> rw [g] <;> decide)
  · have e : q (2*T-(k+1)-1) 0 0 = 0 := hq _ _ _ (by omega) (by omega)
    have f : q (2*T-(k+1)+1) 0 0 = r := by rw [show 2*T-(k+1)+1 = 2*T-k by omega, ar]
    exact (axial hp hq (by omega) (by omega) e f).trans (by
      rcases hr with g | g <;> rw [g] <;> decide)

theorem propagate (T l r : Int) (hl : Bit l) (hr : Bit r) (n : Nat) (hn : (n:Int) < T) :
    Front T n l r (pair plain (seed T l r) n) := by
  induction n with
  | zero =>
    change Front T 0 l r (plain,seed T l r)
    refine ⟨fun _ _ _ _ _ => rfl, ?_, ?_, ?_⟩
    · intro x y z a b
      change seed T l r x y z = plain x y z
      simp [seed, show x ≠ 0 by omega, show x ≠ 2*T by omega]
    · rfl
    · change seed T l r (2*T-0) 0 0 = r
      simp [seed, show 2*T ≠ 0 by omega]
  | succ n ih => exact advance hl hr (ih (by omega)) (by omega)

def trial (n : Nat) (l r : Int) : History := history plain (seed (n+1 : Int) l r)
def A (n : Nat) (u : History) := u n n 0 0
def B (n : Nat) (u : History) := u (n+1) (n+1) 0 0

/-- Here n = T - 1. The two inward fronts meet at B. -/
theorem table (n : Nat) (l r : Int) (hl : Bit l) (hr : Bit r) :
    Legal (trial n l r) ∧ A n (trial n l r) = l ∧
    B n (trial n l r) = kick (l+r+1) 0 := by
  refine ⟨legal _ _ ?_ ?_, ?_⟩
  · intro x y z
    unfold plain center
    split <;> decide
  · intro x y z
    unfold seed plain center Bit at *
    repeat' first | split | omega
  · obtain ⟨hp,hq,a,b⟩ := propagate (n+1 : Int) l r hl hr n (by omega)
    refine ⟨a, ?_⟩
    have m := axial (x := (n+1 : Int)) (l := l) (r := r) hp hq (by omega) (by omega)
    apply m
    · rw [show (n+1 : Int)-1 = n by omega, a]
    · rw [show (n+1 : Int)+1 = 2*(n+1 : Int)-n by omega, b]

def DifferOnly (u v : History) : Prop :=
  u (-1) = v (-1) ∧ u 0 0 0 0 ≠ v 0 0 0 0 ∧
  ∀ x y z, (x ≠ 0 ∨ y ≠ 0 ∨ z ≠ 0) → u 0 x y z = v 0 x y z

theorem witnesses (n : Nat) (r : Int) (hr : Bit r) :
    ∃ u v, Legal u ∧ Legal v ∧ DifferOnly u v ∧
      A n u = 0 ∧ A n v = 1 ∧ B n u = r ∧ B n v = 1 := by
  obtain ⟨hu,au,bu⟩ := table n 0 r (Or.inl rfl) hr
  obtain ⟨hv,av,bv⟩ := table n 1 r (Or.inr rfl) hr
  refine ⟨_, _, hu, hv, ⟨rfl, ?_, ?_⟩, au, av, bu.trans ?_, bv.trans ?_⟩
  · exact (by decide : (0:Int) ≠ 1)
  · intro x y z h
    change seed (n+1 : Int) 0 r x y z = seed (n+1 : Int) 1 r x y z
    have a : ¬(x = 0 ∧ y = 0 ∧ z = 0) := by omega
    simp only [seed, if_neg a]
  · rcases hr with e | e <;> rw [e] <;> decide
  · rcases hr with e | e <;> rw [e] <;> decide

theorem equality_changes (n : Nat) :
    ∃ u v, Legal u ∧ Legal v ∧ DifferOnly u v ∧ A n u ≠ B n u ∧ A n v = B n v := by
  obtain ⟨u,v,h,j,d,a,b,c,e⟩ := witnesses n 1 (Or.inr rfl)
  exact ⟨u,v,h,j,d,by omega,by omega⟩

#print axioms legal
#print axioms propagate
#print axioms table
#print axioms witnesses
#print axioms equality_changes

end SharedExtreme
