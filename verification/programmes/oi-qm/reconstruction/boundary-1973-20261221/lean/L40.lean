import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Fixed threshold inspections on a recovered packet.
   The event may even see the exogenous inspection tape. -/
namespace SpentAddresses

variable {R Ω : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def unit (x : R) := 0 ≤ x ∧ x ≤ 1

def averages (E : (Ω → R) → R) :=
  (∀ a, E (fun _ => a) = a) ∧
  (∀ u v, E (fun w => u w + v w) = E u + E v) ∧
  (∀ u v, (∀ w, u w ≤ v w) → E u ≤ E v)

def address (r t : Nat) : Bool := decide (r < t)

def win (r : Ω → Nat) (t : Nat) (w : Ω) : R :=
  if address (r w) t then 1 else 0

def change (r : Ω → Nat) (a b : Nat) (w : Ω) : R :=
  if address (r w) a = address (r w) b then 0 else 1

def readouts (r : Nat → Ω → Nat) (t : Nat) (w : Ω) : Nat → List Bool
  | 0 => []
  | n+1 => address (r n w) t :: readouts r t w n

def calls : Nat → R
  | 0 => 0
  | n+1 => calls n + 1

def rate (E : (Ω → R) → R) (r : Nat → Ω → Nat) (n t : Nat)
    (F : Ω → List Bool → R) := E (fun w => F w (readouts r t w n))

variable {E : (Ω → R) → R} {r : Nat → Ω → Nat} {n a b : Nat} {d : R}

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem interval (h : averages E) (v : Ω → Nat) (ab : a ≤ b) :
    E (change v a b) + E (win v a) = E (win v b) := by
  rw [← h.2.1]
  apply congrArg E
  funext w
  unfold change win address
  by_cases i : v w < a
  · have j : v w < b := by omega
    simp [i,j]
    <;> grind
  · by_cases j : v w < b <;> simp [i,j] <;> grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem reverseChange (v : Ω → Nat) (x y : Nat) :
    (change v x y : Ω → R) = change v y x := by
  funext w
  unfold change
  split <;> grind

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem bounded (h : averages E) (v : Ω → R) (p : ∀ w, unit (v w)) :
    unit (E v) := by
  have i := h.2.2 (fun _ => 0) v (fun w => (p w).1)
  have j := h.2.2 v (fun _ => 1) (fun w => (p w).2)
  rw [h.1] at i j
  exact ⟨i,j⟩

/-- Fix the earlier entries to their values under the second threshold.
    No conditional fairness or inter-call independence enters this induction. -/
theorem coupling (h : averages E) (p : ∀ i, i < n → E (change (r i) a b) ≤ d)
    (F : Ω → List Bool → R) (f : ∀ w l, unit (F w l)) :
    rate E r n a F ≤ rate E r n b F + calls n*d := by
  induction n generalizing F with
  | zero => simp only [rate,readouts,calls]; grind
  | succ n ih =>
    let G := fun w l => F w (address (r n w) b :: l)
    have i := ih (fun j k => p j (by omega)) G (fun w _ => f w _)
    let u := fun w => F w (readouts r a w (n+1))
    let v := fun w => G w (readouts r a w n)
    have j : E u ≤ E v + E (change (r n) a b) := by
      rw [← h.2.1]
      apply h.2.2
      intro w
      have l := (f w (readouts r a w (n+1))).2
      have k := (f w (address (r n w) b :: readouts r a w n)).1
      simp only [u,v,G,change,readouts] at *
      split <;> grind
    have q := p n (by omega)
    change E u ≤ rate E r n b G + calls (n+1)*d
    change E v ≤ rate E r n b G + calls n*d at i
    rw [calls]
    grind

def calibration (E : (Ω → R) → R) (v : Ω → Nat) :=
  E (win v 2)=2/16 ∧ E (win v 4)=4/16 ∧ E (win v 10)=10/16 ∧ E (win v 12)=12/16

theorem narrow (h : averages E) (v : Ω → Nat) (k : calibration E v)
    (t : (a=2 ∧ b=4) ∨ (a=12 ∧ b=10)) : E (change v a b) = 1/8 := by
  obtain ⟨i,j,u,z⟩ := k
  rcases t with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · have := interval h v (show 2 ≤ 4 by decide)
    grind
  · rw [reverseChange]
    have := interval h v (show 10 ≤ 12 by decide)
    grind

theorem fewer (cost : n < 8) : (calls n : R) ≤ 7 := by
  have : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 := by omega
  rcases this with H|H|H|H|H|H|H|H <;> rw [H] <;> simp only [calls] <;> grind

/- Permit any first-sign channel satisfying the weighted dominance
   inequalities on the two components used in the coupling. -/
def blend (p A B : R) := p*A+(1-p)*B

def covers (p q : R) := unit p ∧ unit q ∧ 2*p ≤ 5*q ∧ 2*(1-p) ≤ 5*(1-q)

theorem ideal {g : R} (h : unit g) :
    covers ((1+g)/2) ((5+3*g)/10) := by
  unfold covers unit
  unfold unit at h
  grind

theorem weighted {A B C D p q u X Y : R} (h : covers p q)
    (c : unit C) (e : unit D) (x : unit X) (y : unit Y)
    (i : A ≤ C+u ∧ C ≤ A+u) (j : B ≤ D+u ∧ D ≤ B+u) :
    let L := (blend p A B + 2*X)/3
    let T := (5*blend q C D + Y)/6
    3*(L-T) ≤ 2+u ∧ 3*(T-L) ≤ 2+u := by
  obtain ⟨⟨hp,kp⟩,_,hc,hd⟩ := h
  have m : 0 ≤ 1-p := by grind
  have a₁ := mul_le_mul_of_nonneg_left i.1 hp
  have a₂ := mul_le_mul_of_nonneg_left i.2 hp
  have b₁ := mul_le_mul_of_nonneg_left j.1 m
  have b₂ := mul_le_mul_of_nonneg_left j.2 m
  have v : 0 ≤ 5*q-2*p := by grind
  have w : 0 ≤ 5*(1-q)-2*(1-p) := by grind
  have c₁ := mul_nonneg v c.1
  have c₂ := mul_le_mul_of_nonneg_left c.2 v
  have d₁ := mul_nonneg w e.1
  have d₂ := mul_le_mul_of_nonneg_left e.2 w
  dsimp only [blend]
  unfold unit at x y
  grind

theorem tilt {p q X Y : R} (h : averages E) (s : covers p q)
    (c : ∀ i, i < n → E (change (r i) a b) ≤ d)
    (F : Bool → Ω → List Bool → R) (f : ∀ l w v, unit (F l w v))
    (x : unit X) (y : unit Y) :
    let Z := blend p (rate E r n a (F true)) (rate E r n a (F false))
    let U := blend q (rate E r n b (F true)) (rate E r n b (F false))
    let L := (Z+2*X)/3
    let T := (5*U+Y)/6
    3*(L-T) ≤ 2+calls n*d ∧ 3*(T-L) ≤ 2+calls n*d := by
  have e : ∀ i, i < n → E (change (r i) b a) ≤ d := by
    intro i m
    rw [reverseChange]
    exact c i m
  exact weighted s (bounded h _ (fun z => f true z _)) (bounded h _ (fun z => f false z _))
    x y ⟨coupling h c _ (f true), coupling h e _ (f true)⟩
    ⟨coupling h c _ (f false), coupling h e _ (f false)⟩

theorem seven {p q X Y : R} (h : averages E) (k : ∀ i, i < n → calibration E (r i))
    (t : (a=2 ∧ b=4) ∨ (a=12 ∧ b=10)) (s : covers p q)
    (F : Bool → Ω → List Bool → R) (f : ∀ l w v, unit (F l w v))
    (x : unit X) (y : unit Y) :
    let Z := blend p (rate E r n a (F true)) (rate E r n a (F false))
    let U := blend q (rate E r n b (F true)) (rate E r n b (F false))
    let L := (Z+2*X)/3
    let T := (5*U+Y)/6
    3*(L-T) ≤ 2+calls n/8 ∧ 3*(T-L) ≤ 2+calls n/8 ∧
      (n<8 → L-T ≤ 23/24 ∧ T-L ≤ 23/24) := by
  have c : ∀ i, i < n → E (change (r i) a b) ≤ 1/8 := by
    intro i m
    rw [narrow h _ (k i m) t]
    grind
  have w := tilt h s c F f x y
  dsimp only at *
  refine ⟨by grind,by grind,?_⟩
  intro l
  have bnd : (calls n : R) ≤ 7 := fewer l
  grind

/- Three types of seven-position deck. Select a type with weights 1,5,42,
   then a uniform cyclic shift and a uniform residue in 0,...,11. -/
def base (i p : Nat) :=
  if i=0 then (if p<6 then 4 else 7)
  else if i=1 then (if p<3 then 4 else 7)
  else if p=0 then 0 else if p=1 then 2 else if p=2 then 4 else
       if p=3 then 7 else if p=4 then 10 else 12

def spin (z b : Nat) :=
  b + z % (if b=4 ∨ b=7 then 3 else if b=12 then 4 else 2)

def deck (i z j u : Nat) := spin z (base i ((u+j)%7))

def hits (v : Nat → Nat → Nat) (u k t : Nat) := (readouts v t u k).count true

def profile (v : Nat → Nat → Nat) (u k : Nat) :=
  (hits v u k 2, hits v u k 4, hits v u k 7, hits v u k 10, hits v u k 12)

def target (i : Nat) : Nat × Nat × Nat × Nat × Nat :=
  if i=0 then (0,0,6,7,7) else if i=1 then (0,0,3,7,7) else (1,2,3,4,5)

/-- Every position gets each slot once. -/
theorem sevenRotation (j p : Nat) (h : p<7) :
    ∃ u, u<7 ∧ (u+j)%7=p ∧ ∀ v, v<7 → (v+j)%7=p → v=u := by
  by_cases k : j%7 ≤ p
  · exact ⟨p-j%7,by omega,by omega,by intros; omega⟩
  · exact ⟨p+7-j%7,by omega,by omega,by intros; omega⟩

theorem alternatives (i p : Nat) :
    base i p=0 ∨ base i p=2 ∨ base i p=4 ∨ base i p=7 ∨ base i p=10 ∨ base i p=12 := by
  unfold base
  grind

theorem rankRange (i z j u : Nat) : deck i z j u < 16 := by
  unfold deck
  rcases alternatives i ((u+j)%7) with H|H|H|H|H|H <;> rw [H] <;> simp [spin] <;> omega

theorem stable (i z j u t : Nat) (h : t=2 ∨ t=4 ∨ t=7 ∨ t=10 ∨ t=12) :
    address (deck i z j u) t = address (deck i 0 j u) t := by
  unfold address deck
  apply decide_eq_decide.mpr
  rcases alternatives i ((u+j)%7) with H|H|H|H|H|H <;> rw [H] <;> simp [spin] <;> omega

theorem same (i z k u t : Nat) (h : t=2 ∨ t=4 ∨ t=7 ∨ t=10 ∨ t=12) :
    hits (deck i z) u k t = hits (deck i 0) u k t := by
  have eq : readouts (deck i z) t u k = readouts (deck i 0) t u k := by
    induction k with
    | zero => rfl
    | succ k ih => rw [readouts,readouts,stable i z k u t h,ih]
  unfold hits
  rw [eq]

theorem table : ∀ (i : Fin 3) (u : Fin 7), profile (deck i.val 0) u.val 7 = target i.val := by
  decide

theorem sevenCounts (i : Fin 3) (u : Fin 7) (z : Nat) :
    profile (deck i.val z) u.val 7 = target i.val := by
  unfold profile
  rw [same _ _ _ _ 2 (by decide),same _ _ _ _ 4 (by decide),same _ _ _ _ 7 (by decide),
      same _ _ _ _ 10 (by decide),same _ _ _ _ 12 (by decide)]
  exact table i u

def multiplicity (i t : Nat) :=
  ((List.range 7).map (fun p =>
    ((List.range 12).map (fun z => spin z (base i p))).count t)).sum

/-- Counts across type tickets, slots and residues. -/
theorem uniform : ∀ t : Fin 16,
    16*(multiplicity 0 t.val + 5*multiplicity 1 t.val + 42*multiplicity 2 t.val) =
      (1+5+42)*7*12 := by
  decide

def cyclic (j u : Nat) := (u+2*j)%16

theorem eightRotation (j p : Nat) (h : p<16) :
    ∃ u, u<16 ∧ cyclic j u=p ∧ ∀ v, v<16 → cyclic j v=p → v=u := by
  unfold cyclic
  by_cases k : (2*j)%16 ≤ p
  · exact ⟨p-(2*j)%16,by omega,by omega,by intros; omega⟩
  · exact ⟨p+16-(2*j)%16,by omega,by omega,by intros; omega⟩

theorem eightCounts : ∀ u : Fin 16,
    profile cyclic u.val 8 = (1,2,3,5,6) ∨ profile cyclic u.val 8 = (1,2,4,5,6) := by
  decide

/- The three events are fixed functions of count. Their order is the
   positive-index tilt, negative-index tilt, and equator against poles. -/
def answers (Q : Nat → Bool) (P : Nat × Nat × Nat × Nat × Nat) :=
  let (a,b,c,d,e) := P
  (Q a,Q b,Q c,Q d,Q e)

def classify (z : Bool) (P : Nat × Nat × Nat × Nat × Nat) :=
  let X := fun k => decide (k=3 ∨ k=if z then 6 else 4)
  let L := fun k => X k || k==1
  let M := fun k => X k || k==(if z then 5 else 6)
  (answers L P,answers M P,answers X P)

def verdict (b : Bool) :=
  ((b,false,true,false,false),
   (false,false,true,false,b),
   (false,false,true,false,false))

theorem sevenTests (i : Fin 3) (u : Fin 7) (z : Nat) :
    classify true (profile (deck i.val z) u.val 7) = verdict (i.val == 2) := by
  rw [sevenCounts]
  have q : i.val=0 ∨ i.val=1 ∨ i.val=2 := by omega
  rcases q with H|H|H <;> rw [H] <;> rfl

theorem eightTests (u : Fin 16) :
    classify false (profile cyclic u.val 8) = verdict true := by
  rcases eightCounts u with h|h <;> rw [h] <;> decide

theorem scores (p q : R) :
    let X : R := (1+5+42)/48
    let P : R := (1*0+5*0+42*1)/48
    X=1 ∧ (blend p P P + 2*X)/3=23/24 ∧ (blend p X X + 2*X)/3=1 ∧
          (5*blend q 0 0 + 0)/6=0 := by
  dsimp only [blend]
  grind

#check unit
#print axioms unit
#check averages
#print axioms averages
#check address
#print axioms address
#check win
#print axioms win
#check change
#print axioms change
#check readouts
#print axioms readouts
#check calls
#print axioms calls
#check rate
#print axioms rate
#check interval
#print axioms interval
#check reverseChange
#print axioms reverseChange
#check bounded
#print axioms bounded
#check coupling
#print axioms coupling
#check calibration
#print axioms calibration
#check narrow
#print axioms narrow
#check fewer
#print axioms fewer
#check blend
#print axioms blend
#check covers
#print axioms covers
#check ideal
#print axioms ideal
#check weighted
#print axioms weighted
#check tilt
#print axioms tilt
#check seven
#print axioms seven
#check base
#print axioms base
#check spin
#print axioms spin
#check deck
#print axioms deck
#check hits
#print axioms hits
#check profile
#print axioms profile
#check target
#print axioms target
#check sevenRotation
#print axioms sevenRotation
#check alternatives
#print axioms alternatives
#check rankRange
#print axioms rankRange
#check stable
#print axioms stable
#check same
#print axioms same
#check table
#print axioms table
#check sevenCounts
#print axioms sevenCounts
#check multiplicity
#print axioms multiplicity
#check uniform
#print axioms uniform
#check cyclic
#print axioms cyclic
#check eightRotation
#print axioms eightRotation
#check eightCounts
#print axioms eightCounts
#check answers
#print axioms answers
#check classify
#print axioms classify
#check verdict
#print axioms verdict
#check sevenTests
#print axioms sevenTests
#check eightTests
#print axioms eightTests
#check scores
#print axioms scores

end SpentAddresses
