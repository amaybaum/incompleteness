import Access
namespace BoxReturn
open PhysicalContact
abbrev Site := Int × Int × Int
abbrev State := Field × Field

def bounded (r : Int) (a : Field) :=
  (∀ x y z, a x y z ≤ 1) ∧ (∀ x y z, ¬ Box r x y z → a x y z = 0)

theorem confined (r : Int) (a b : Field) (ha : bounded r a) (hb : bounded r b) :
    bounded r (step a b) := by
  constructor
  · intro x y z
    unfold step cell
    omega
  intro x y z h
  rw [step,ha.2 x y z h,cell]
  have l := hb.1
  have q := hb.2
  unfold Box at h q
  by_cases i : x < -r ∨ r < x
  · rw [q x (y+1) z (by omega), q x (y-1) z (by omega), q x y (z+1) (by omega),
        q x y (z-1) (by omega)]
    rcases i with i|i
    · rw [q (x-1) y z (by omega)]
      have := l (x+1) y z
      omega
    · rw [q (x+1) y z (by omega)]
      have := l (x-1) y z
      omega
  rw [q (x+1) y z (by omega), q (x-1) y z (by omega)]
  by_cases j : y < -r ∨ r < y
  · rw [q x y (z+1) (by omega), q x y (z-1) (by omega)]
    rcases j with j|j
    · rw [q x (y-1) z (by omega)]
      have := l x (y+1) z
      omega
    · rw [q x (y+1) z (by omega)]
      have := l x (y-1) z
      omega
  rw [q x (y+1) z (by omega), q x (y-1) z (by omega)]
  by_cases k : z < -r
  · rw [q x y (z-1) (by omega)]
    have := l x y (z+1)
    omega
  rw [q x y (z+1) (by omega)]
  have := l x y (z-1)
  omega

def Good (r : Int) (w : State) := bounded r w.1 ∧ bounded r w.2
def tick (w : State) : State := (w.2, step w.1 w.2)
theorem reverse (r : Int) (w : State) (h : Good r w) :
    step (tick w).2 (tick w).1 = w.1 := by
  funext x y z
  simp only [tick,step,cell]
  have := h.1.1 x y z
  omega

theorem inject (r : Int) (w v : State) (hw : Good r w) (hv : Good r v)
    (e : tick w = tick v) : w = v :=
  Prod.ext (by rw [← reverse r w hw, ← reverse r v hv,e]) (congrArg Prod.fst e)

def enc (w : State) : List Site → Nat
  | [] => 0
  | (x,y,z)::ps => w.1 x y z + 2*w.2 x y z + 4*enc w ps

theorem bound (r : Int) (w : State) (hw : Good r w) (s : List Site) :
    enc w s < 4^s.length := by
  induction s with
  | nil => simp [enc]
  | cons p s ih =>
    obtain ⟨x,y,z⟩ := p
    have := hw.1.1 x y z
    have := hw.2.1 x y z
    rw [enc, List.length_cons, Nat.pow_succ]
    omega

theorem decode (r : Int) (w v : State) (hw : Good r w) (hv : Good r v)
    (s : List Site) (he : enc w s = enc v s) (x y z : Int) (h : (x,y,z) ∈ s) :
    w.1 x y z = v.1 x y z ∧ w.2 x y z = v.2 x y z := by
  induction s with
  | nil => simp at h
  | cons p s ih =>
    obtain ⟨i,j,k⟩ := p
    rw [enc, enc] at he
    have := hw.1.1 i j k
    have := hw.2.1 i j k
    have := hv.1.1 i j k
    have := hv.2.1 i j k
    rcases List.mem_cons.mp h with h|h
    · simp only [Prod.mk.injEq] at h
      obtain ⟨rfl,rfl,rfl⟩ := h
      omega
    · exact ih (by omega) h


def Cover (r : Int) (s : List Site) := ∀ x y z, Box r x y z → (x,y,z) ∈ s

theorem faithful (r : Int) (s : List Site) (hs : Cover r s)
    (w v : State) (hw : Good r w) (hv : Good r v) (he : enc w s = enc v s) :
    w = v := by
  have p : ∀ x y z, w.1 x y z = v.1 x y z ∧ w.2 x y z = v.2 x y z := by
    intro x y z
    by_cases h : Box r x y z
    · exact decode r w v hw hv s he x y z (hs x y z h)
    · rw [hw.1.2 x y z h, hw.2.2 x y z h, hv.1.2 x y z h, hv.2.2 x y z h]
      exact ⟨rfl,rfl⟩
  apply Prod.ext
  · funext x y z; exact (p x y z).1
  · funext x y z; exact (p x y z).2

theorem closed (r : Int) (a b : Field) (h : Good r (a,b)) (n : Nat) :
    Good r (run a b n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact ⟨ih.2, confined r _ _ ih.1 ih.2⟩

theorem cancel (r : Int) (a b : Field) (h : Good r (a,b)) (n m : Nat)
    (e : run a b (n+m) = run a b m) : run a b n = (a,b) := by
  induction m with
  | zero => exact e
  | succ m ih =>
    exact ih (inject r _ _ (closed r a b h (n+m)) (closed r a b h m) e)

theorem pigeon (k : Nat) (f : Fin (k+1) → Fin k) :
    ∃ i j, i.val < j.val ∧ f i = f j := by
  apply Classical.byContradiction
  intro hf
  have t := count _ _ f (by
    intro i j e
    rcases Nat.lt_trichotomy i.val j.val with h|h|h
    · exact False.elim (hf ⟨i,j,h,e⟩)
    · exact Fin.ext h
    · exact False.elim (hf ⟨j,i,h,e.symm⟩))
  omega

/-- For any chosen stride, there is a complete return within 4^V strides.
    Take stride larger than any proposed settling time, or a large multiple
    of a detection period to revisit the faulty phase. -/
theorem revisit (r : Int) (s : List Site) (hs : Cover r s) (a b : Field)
    (h : Good r (a,b)) (stride : Nat) :
    ∃ n : Nat, 1 ≤ n ∧ n ≤ 4^s.length ∧ run a b (n*stride) = (a,b) := by
  let f : Fin (4^s.length+1) → Fin (4^s.length) := fun i =>
    ⟨enc (run a b (i.val*stride)) s, bound r _ (closed r a b h _) s⟩
  obtain ⟨i,j,lt,eq⟩ := pigeon _ f
  have e := faithful r s hs _ _ (closed r a b h (i.val*stride))
    (closed r a b h (j.val*stride)) (congrArg Fin.val eq)
  refine ⟨j.val-i.val, by omega, by omega, cancel r a b h _ (i.val*stride) ?_⟩
  rw [← Nat.add_mul, Nat.sub_add_cancel (by omega : i.val ≤ j.val)]
  exact e.symm
end BoxReturn
#print axioms BoxReturn.confined
#print axioms BoxReturn.reverse
#print axioms BoxReturn.faithful
#print axioms BoxReturn.revisit

namespace BoxReturn
open PhysicalContact
def again (w : State) (n : Nat) := run w.1 w.2 n

theorem add (w : State) (t u : Nat) : again w (t+u) = again (again w t) u := by
  induction u with
  | zero => rfl
  | succ u ih =>
    change tick (again w (t+u)) = tick (again (again w t) u)
    rw [ih]

theorem repeatReturn (w : State) (t : Nat) (h : again w t = w) (k : Nat) :
    again w (k*t) = w := by
  induction k with
  | zero => simp [again,run]
  | succ k ih => rw [Nat.succ_mul, add, ih, h]

/-- A finite list may include the clean launch and all permitted damaged
    launches. One schedule revisits every start with its own faults intact. -/
theorem common (r : Int) (s : List Site) (hs : Cover r s) (ws : List State)
    (hw : ∀ w ∈ ws, Good r w) :
    ∃ t, 0 < t ∧ t ≤ (4^s.length)^ws.length ∧
      ∀ w ∈ ws, ∀ k : Nat, again w (k*t) = w := by
  induction ws with
  | nil => exact ⟨1, by decide, by simp, by simp⟩
  | cons w ws ih =>
    obtain ⟨t,hp,ht,hr⟩ := ih (fun v hv => hw v (List.mem_cons_of_mem w hv))
    obtain ⟨n,hn,hb,hq⟩ := revisit r s hs w.1 w.2 (hw w (by simp)) t
    refine ⟨n*t, Nat.mul_pos hn hp, ?_, ?_⟩
    · rw [List.length_cons, Nat.pow_succ, Nat.mul_comm]
      exact Nat.mul_le_mul ht hb
    intro v hv k
    rcases List.mem_cons.mp hv with eq|mem
    · subst v
      exact repeatReturn w _ hq k
    · rw [← Nat.mul_assoc]
      exact hr v mem _

theorem budget (r : Int) (s : List Site) (hs : Cover r s)
    (m : Nat) (init : Fin (2^m) → State) (hw : ∀ i, Good r (init i))
    (unique : ∀ i j, init i = init j → i=j) : 2^m ≤ 4^s.length := by
  let f : Fin (2^m) → Fin (4^s.length) := fun i =>
    ⟨enc (init i) s, bound r _ (hw i) s⟩
  exact count _ _ f (fun i j h =>
    unique i j (faithful r s hs _ _ (hw i) (hw j) (congrArg Fin.val h)))
end BoxReturn
#print axioms BoxReturn.common
#print axioms BoxReturn.budget
