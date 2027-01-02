import Contact
namespace PhysicalContact

def data (d : Int) (u : Int → Bool) (x : Int) : Nat :=
  if x%2=0 ∧ 2≤x ∧ x≤d then (!u x).toNat else 0

def rail (d k : Int) (u : Int → Bool) (x z : Int) : Nat :=
  if z=1 then (if x=k then 1 else 0)
  else if z=2 then data d u x else 0

def mask (d k : Int) (u : Int → Bool) (x : Int) :=
  if 0≤x ∧ x≤d then (if x=k then u k else true) else false

def prior (d : Int) (e : Bool) : Field := fun x y z =>
  base e x y z + if x+y+z=d+1 ∧ z=1 ∧ 0≤x ∧ x≤d then 1 else 0

def loaded (d k : Int) (u : Int → Bool) (e : Bool) : Field := fun x y z =>
  base e x y z + if x+y+z=d+2 then rail d k u x z else 0

theorem select (d k : Int) (u : Int → Bool) (hk : 2 ≤ k) (hd : k ≤ d)
    (he : k%2=0) (x z : Int) :
    cell (rail d k u (x+1) z + rail d k u x z + rail d k u x (z+1))
      (if z=1 ∧ 0≤x ∧ x≤d then 1 else 0) =
    (if z=1 then (mask d k u x).toNat else 0) := by
  by_cases h : z=1
  · subst z
    simp [rail,mask,data,cell]
    by_cases a : x=k
    · subst x
      cases u k <;> simp [he,hk,hd,show 0≤k by omega]
      all_goals repeat first | (solve | omega) | split
    by_cases t : x+1=k
    · have odd : x%2≠0 := by omega
      simp [odd, a, t, show 0≤x by omega, show x≤d by omega]
    by_cases b : 0≤x <;> by_cases c : x≤d <;> cases u x <;> simp [a,b,c,t]
    all_goals repeat first | (solve | omega) | split
  by_cases h' : z=2
  · subst z
    simp [rail,data,cell]
    cases u (x+1) <;> cases u x <;> simp
    all_goals repeat first | (solve | omega) | split
  simp [rail, h, h', show z+1≠2 by omega, cell]
  repeat first | (solve | omega) | split


theorem emptyBase (e : Bool) (x y z : Int) (h : 0 ≤ x+y+z) : base e x y z = 0 := by
  unfold base
  split <;> omega

theorem quiet (e : Bool) (x y z : Int) : step (base e) (base e) x y z = base e x y z := by
  unfold step base cell
  repeat first | (solve | omega) | split

def Half (r : Int) (a b : Field) := ∀ x y z, x+y+z ≤ r → a x y z = b x y z

theorem behind (d k : Int) (u : Int → Bool) (e : Bool) :
    Half (d+1) (loaded d k u e) (base e) := by
  intro x y z h
  simp [loaded, show x+y+z ≠ d+2 by omega]

theorem first (d : Nat) (k : Int) (u : Int → Bool) (e : Bool)
    (hk : 2 ≤ k) (hd : k ≤ d) (he : k%2=0) :
    Half (d+1) (step (prior d e) (loaded d k u e)) (start d (mask d k u) e) := by
  intro x y z h
  have g := behind d k u e
  by_cases a : x+y+z=(d:Int)+1
  · rw [step, g (x-1) y z (by omega), g x (y-1) z (by omega), g x y (z-1) (by omega)]
    unfold loaded prior start
    rw [emptyBase e (x+1) y z (by omega), emptyBase e (x-1) y z (by omega),
      emptyBase e x (y+1) z (by omega), emptyBase e x (y-1) z (by omega),
      emptyBase e x y (z+1) (by omega), emptyBase e x y (z-1) (by omega),
      emptyBase e x y z (by omega)]
    simp only [show x+1+y+z=(d:Int)+2 by omega, show x+(y+1)+z=(d:Int)+2 by omega,
      show x+y+(z+1)=(d:Int)+2 by omega, a, ite_true, Nat.zero_add, Nat.add_zero, true_and,
      show (z=1 ∧ x+y=(d:Int)) ↔ z=1 by omega]
    exact select d k u hk hd he x z
  · rw [step, g (x+1) y z (by omega), g (x-1) y z (by omega), g x (y+1) z (by omega),
        g x (y-1) z (by omega), g x y (z+1) (by omega), g x y (z-1) (by omega)]
    simp only [prior, a, false_and, ite_false, Nat.add_zero, start,
      show ¬(z=1 ∧ x+y=(d:Int)) by omega]
    exact quiet e x y z


theorem move (a b : Field) (n : Nat) : run a b (n+1) = run b (step a b) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [run, ih]; rfl

theorem halfCone (r : Int) (a b c d : Field) (ha : Half r a c) (hb : Half r b d)
    (n : Nat) : Half (r-n) (run a b n).1 (run c d n).1 ∧
      Half (r-n) (run a b n).2 (run c d n).2 := by
  induction n with
  | zero => simpa [run] using And.intro ha hb
  | succ n ih =>
    obtain ⟨u,v⟩ := ih
    constructor
    · intro x y z h
      exact v x y z (by omega)
    · intro x y z h
      simp only [run,step]
      rw [u x y z (by omega), v (x+1) y z (by omega), v (x-1) y z (by omega),
        v x (y+1) z (by omega), v x (y-1) z (by omega), v x y (z+1) (by omega),
        v x y (z-1) (by omega)]

theorem picked (d : Nat) (k : Int) (u : Int → Bool) (hk : 2≤k) (hd : k≤d) :
    allOn (mask d k u) d 0 = u k := by
  apply Bool.eq_iff_iff.mpr
  rw [and_spec]
  constructor
  · intro h
    have p := h k (by omega) (by omega)
    simpa [mask,hd,show 0≤k by omega] using p
  · intro h i a b
    simp [mask,a,show i≤d by omega,h]

theorem readAction (d : Nat) (k : Int) (u : Int → Bool) (e : Bool)
    (hk : 2≤k) (hd : k≤d) (he : k%2=0) (a b : Field)
    (ha : Agree (d+4 : Int) a (prior d e))
    (hb : Agree (d+4 : Int) b (loaded d k u e)) :
    (run a b (d+3)).1 0 0 0 = (u k).toNat ∧
    (run a b (d+3)).2 0 0 (-1) = (!(e && u k)).toNat := by
  have h := cone _ _ _ _ _ ha hb (d+3)
  have v := halfCone _ _ _ _ _ (behind d k u e) (first d k u e hk hd he)
  rw [h.1 0 0 0 (by unfold Box; omega), h.2 0 0 (-1) (by unfold Box; omega),
      move _ _ (d+2)]
  constructor
  · exact ((v (d+1)).2 0 0 0 (by omega)).trans
      ((write_bit d (mask d k u) e).trans (by rw [picked d k u hk hd]))
  · exact ((v (d+2)).2 0 0 (-1) (by omega)).trans
      ((act d (mask d k u) e).trans (by rw [picked d k u hk hd]))

end PhysicalContact
#print axioms PhysicalContact.select
#print axioms PhysicalContact.first
#print axioms PhysicalContact.halfCone
#print axioms PhysicalContact.picked
#print axioms PhysicalContact.readAction


namespace PhysicalContact

def bits (m : Nat) (x : Int) : Bool := m.testBit ((x.toNat - 2) / 2)

def target (n m j : Nat) : Nat :=
  let d := 2*n
  let k := 2*(j:Int)+2
  (run (prior d true) (loaded d k (bits m) true) (d+3)).2 0 0 (-1)

theorem targetBit (n m j : Nat) (h : j<n) : target n m j = (!m.testBit j).toNat := by
  have p := (readAction (2*n) (2*(j:Int)+2) (bits m) true (by omega)
    (by omega) (by omega) _ _ (fun _ _ _ _ => rfl) (fun _ _ _ _ => rfl)).2
  simp only [bits,show ((2*(j:Int)+2).toNat-2)/2 = j by omega, Bool.true_and] at p
  exact p

theorem count (s k : Nat) (f : Fin s → Fin k) (h : ∀ i j, f i = f j → i=j) : s ≤ k := by
  induction s generalizing k with
  | zero => omega
  | succ s ih =>
    let last := (f (Fin.last s)).val
    have hl : last < k := (f (Fin.last s)).isLt
    let v := fun i : Fin s => (f i.castSucc).val
    have hv : ∀ i, v i < k := fun i => (f i.castSucc).isLt
    have hn : ∀ i, v i ≠ last := by
      intro i hi
      have p := h i.castSucc (Fin.last s) (Fin.ext hi)
      have q := congrArg Fin.val p
      simp at q
      omega
    let g : Fin s → Fin (k-1) := fun i =>
      ⟨if v i < last then v i else v i - 1, by
        have := hn i
        have := hv i
        split <;> omega⟩
    have u := ih (k-1) g (by
      intro i j he
      have p := congrArg Fin.val he
      simp only [g] at p
      have hi := hn i
      have hj := hn j
      have eq : v i = v j := by split at p <;> split at p <;> omega
      have q := h i.castSucc j.castSucc (Fin.ext eq)
      exact Fin.ext (congrArg (@Fin.val (s+1)) q))
    omega

/-- The simulated output is the physical target itself. The question is
    supplied to the decoder only. Every data-bearing route is charged. -/
theorem exactCapacity (n k : Nat) (enc : Fin (2^n) → Fin k) (dec : Fin k → Fin n → Nat)
    (sim : ∀ m j, dec (enc m) j = target n m.val j.val) : 2^n ≤ k := by
  apply count _ _ enc
  intro a b he
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i<n
  · have v := sim a ⟨i,hi⟩
    rw [he, sim] at v
    simp only [targetBit n _ i hi] at v
    cases pa : a.val.testBit i <;> cases pb : b.val.testBit i <;>
      simp [pa,pb] at v ⊢
  · have l : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le a.isLt l),
      Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le b.isLt l)]

end PhysicalContact
#print axioms PhysicalContact.targetBit
#print axioms PhysicalContact.exactCapacity

namespace PhysicalContact

def replaceP (b : Field) (v : Bool) : Field := fun x y z =>
  if x=0 ∧ y=0 ∧ z=0 then v.toNat else b x y z

/-- Diagnostic intervention on the pointer just before the final step.
    No override is applied in the autonomous experiment. -/
theorem mediated (d : Nat) (k : Int) (u : Int → Bool) (e v : Bool)
    (hk : 2≤k) (hd : k≤d) (he : k%2=0) (a b : Field)
    (ha : Agree (d+4 : Int) a (prior d e))
    (hb : Agree (d+4 : Int) b (loaded d k u e)) :
    step (run a b (d+2)).1 (replaceP (run a b (d+2)).2 v) 0 0 (-1) =
      (!(e && v)).toNat := by
  have h := cone _ _ _ _ _ ha hb (d+2)
  have w := halfCone _ _ _ _ _ (behind d k u e) (first d k u e hk hd he) (d+1)
  have g (x y z : Int) (hz : z < 0) (hs : x+y+z≤0) (hx : Box 2 x y z) :
      (run a b (d+2)).2 x y z = base e x y z := by
    rw [h.2 x y z (by unfold Box at *; omega), move _ _ (d+1), w.2 x y z (by omega)]
    exact below d _ e x y z hz
  have t : (run a b (d+2)).1 0 0 (-1) = 1 := by
    rw [h.1 0 0 (-1) (by unfold Box; omega), move _ _ (d+1), w.1 0 0 (-1) (by omega)]
    exact ((front d (mask d k u) e d (by omega)).1 0 0 (-1) (by decide)).trans (by simp [base])
  simp only [step, replaceP, t]
  simp [g 1 0 (-1) (by decide) (by decide) (by unfold Box; decide),
    g (-1) 0 (-1) (by decide) (by decide) (by unfold Box; decide),
    g 0 1 (-1) (by decide) (by decide) (by unfold Box; decide),
    g 0 (-1) (-1) (by decide) (by decide) (by unfold Box; decide),
    g 0 0 (-2) (by decide) (by decide) (by unfold Box; decide)]
  cases e <;> cases v <;> decide

end PhysicalContact
#print axioms PhysicalContact.mediated
