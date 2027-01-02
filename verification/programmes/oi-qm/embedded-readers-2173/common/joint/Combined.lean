import StripeUse

/-!
Joint verification using A's formal open-axis embedding and terminal recurrence.
For a raw time t, the slice index is t+6 and the drive index t+4.
Addresses are normalized to the positive orientation before reflection.
gen.py checks the correspondence of the list below with additions.json.
-/
set_option maxHeartbeats 5000000
set_option maxRecDepth 8192
namespace Unified
open StripeWake StripeWake.Bins

abbrev K := Fin 3

def script (k : K) : List (Nat × Nat) :=
-- BEGIN TABLE
  if k.val = 0 then
    [(10, put 126 7 + put 128 2 + put 130 1 + put 134 1),
    (11, put 127 7 + put 131 7),
    (12, put 126 7 + put 130 1 + put 134 6),
    (13, put 127 1 + put 133 2),
    (15, put 129 7 + put 131 1),
    (17, put 129 6 + put 131 7),
    (19, put 129 7 + put 131 7),
    (20, put 130 7),
    (22, put 124 7 + put 126 1 + put 128 7),
    (23, put 127 7),
    (24, put 124 7 + put 126 1 + put 128 7),
    (25, put 127 7 + put 131 1),
    (26, put 128 7),
    (27, put 131 1),
    (32, put 136 7),
    (33, put 135 7),
    (34, put 134 7 + put 136 7),
    (35, put 133 7 + put 135 7),
    (36, put 134 6 + put 136 1 + put 138 7),
    (37, put 133 7),
    (38, put 132 1 + put 134 6 + put 136 2 + put 138 7),
    (41, put 129 7 + put 133 1),
    (42, put 132 7 + put 134 1 + put 136 7),
    (43, put 129 7 + put 131 1 + put 133 2),
    (44, put 126 1 + put 128 7),
    (45, put 131 1 + put 133 1),
    (47, put 131 7),
    (48, put 126 7 + put 128 1 + put 132 7),
    (50, put 132 7 + put 134 7 + put 136 1),
    (51, put 131 1 + put 133 2),
    (52, put 132 7 + put 136 1),
    (53, put 133 1 + put 135 1),
    (54, put 134 1 + put 136 1),
    (55, put 135 1),
    (56, put 136 1),
    (58, put 126 7 + put 128 2),
    (61, put 129 7),
    (62, put 126 1 + put 128 7 + put 130 7),
    (63, put 129 7 + put 133 7),
    (65, put 127 7 + put 129 7 + put 133 7),
    (66, put 128 1 + put 130 1),
    (67, put 127 7 + put 129 6 + put 131 7),
    (68, put 128 1 + put 130 2 + put 132 1),
    (69, put 127 2 + put 129 6 + put 131 6 + put 133 2),
    (70, put 126 6 + put 128 1 + put 130 1 + put 132 7)]
  else if k.val = 1 then
    [(10, put 126 7 + put 128 2 + put 130 1 + put 134 1),
    (11, put 127 7 + put 131 7),
    (12, put 126 7 + put 130 1 + put 134 6),
    (13, put 127 1 + put 133 2),
    (15, put 129 7 + put 131 1),
    (17, put 127 7 + put 129 6),
    (18, put 128 1 + put 130 7),
    (19, put 127 7 + put 129 6),
    (20, put 126 1 + put 130 7),
    (21, put 129 7),
    (22, put 130 7),
    (23, put 133 7),
    (24, put 126 7 + put 128 1 + put 130 6 + put 134 1),
    (25, put 131 1 + put 133 7),
    (26, put 130 7 + put 132 7 + put 134 1),
    (27, put 131 1),
    (32, put 136 7),
    (33, put 135 7),
    (34, put 134 7 + put 136 7),
    (35, put 133 7 + put 135 7),
    (36, put 134 6 + put 136 1 + put 138 7),
    (37, put 133 7),
    (38, put 132 1 + put 134 6 + put 136 2 + put 138 7),
    (41, put 129 7 + put 133 1),
    (42, put 132 7 + put 134 1 + put 136 7),
    (43, put 129 7 + put 131 1 + put 133 2),
    (44, put 126 1 + put 128 7),
    (45, put 131 1 + put 133 1),
    (47, put 131 7),
    (48, put 126 7 + put 128 1 + put 132 7),
    (50, put 132 7 + put 134 7 + put 136 1),
    (51, put 131 1 + put 133 2),
    (52, put 132 7 + put 136 1),
    (53, put 133 1 + put 135 1),
    (54, put 134 1 + put 136 1),
    (55, put 135 1),
    (56, put 136 1),
    (58, put 124 7 + put 126 1 + put 128 2 + put 132 1 + put 134 7),
    (59, put 127 7 + put 131 1),
    (60, put 124 7 + put 126 1 + put 128 2 + put 130 7),
    (61, put 127 7),
    (62, put 130 6 + put 134 1),
    (63, put 127 7 + put 129 1),
    (64, put 130 7),
    (65, put 131 2),
    (66, put 128 1),
    (67, put 129 7),
    (68, put 128 1 + put 130 2 + put 132 1),
    (69, put 127 2 + put 129 6 + put 131 6 + put 133 2),
    (70, put 126 6 + put 128 1 + put 130 1 + put 132 7)]
  else if k.val = 2 then
    [(10, put 126 7 + put 128 2 + put 130 1 + put 134 1),
    (11, put 127 7 + put 131 7),
    (12, put 126 7 + put 130 1 + put 134 6),
    (13, put 127 1 + put 133 2),
    (15, put 131 1),
    (16, put 130 1),
    (17, put 129 7),
    (18, put 132 7),
    (19, put 129 7),
    (20, put 130 7 + put 132 7),
    (21, put 127 1 + put 131 7),
    (22, put 128 7 + put 130 7),
    (23, put 127 1 + put 129 1 + put 131 7),
    (24, put 130 6 + put 134 1),
    (26, put 130 7 + put 132 7 + put 134 1),
    (27, put 131 1),
    (32, put 136 7),
    (33, put 135 7),
    (34, put 134 7 + put 136 7),
    (35, put 133 7 + put 135 7),
    (36, put 134 6 + put 136 1 + put 138 7),
    (37, put 133 7),
    (38, put 132 1 + put 134 6 + put 136 2 + put 138 7),
    (41, put 129 7 + put 133 1),
    (42, put 132 7 + put 134 1 + put 136 7),
    (43, put 129 7 + put 131 1 + put 133 2),
    (44, put 126 1 + put 128 7),
    (45, put 131 1 + put 133 1),
    (47, put 131 7),
    (48, put 126 7 + put 128 1 + put 132 7),
    (50, put 132 7 + put 134 7 + put 136 1),
    (51, put 131 1 + put 133 2),
    (52, put 132 7 + put 136 1),
    (53, put 133 1 + put 135 1),
    (54, put 134 1 + put 136 1),
    (55, put 135 1),
    (56, put 136 1),
    (58, put 126 7 + put 128 1),
    (60, put 130 7),
    (61, put 127 7 + put 131 7),
    (62, put 126 1 + put 128 7 + put 130 7 + put 132 1),
    (63, put 127 6 + put 129 1 + put 131 7),
    (64, put 128 7 + put 130 1),
    (65, put 127 6 + put 129 2),
    (66, put 130 1),
    (67, put 127 7 + put 131 7),
    (68, put 128 1 + put 130 2 + put 132 1),
    (69, put 127 2 + put 129 6 + put 131 6 + put 133 2),
    (70, put 126 6 + put 128 1 + put 130 1 + put 132 7)]
  else []
-- END TABLE

def paid (k : K) (a b : Bool) (n : Nat) : Nat :=
  if n < 5 then sends a b n
  else ((script k).lookup n).getD 0

def initialR := 3*unit + put 148 2 - put 144 1

def evolve (k : K) (a b : Bool) : Nat → Nat × Nat × Bool
| 0 => (initialR,secondRow,true)
| n+1 =>
  let z := evolve k a b n
  (z.2.1, tick z.1 z.2.1 (paid k a b n), z.2.2 && small z.1)

def strip (k : K) (a b : Bool) (n : Nat) := (evolve k a b n).1
def row (k : K) (a b : Bool) (n : Nat) := view (strip k a b n)
def archive (a b : Bool) (n : Nat) : Row := fun w => 6 - path (!a) (!b) (n-60) w

def trace (k : K) (a b : Bool) (n : Nat) :=
  if n < 71 then row k a b n else archive a b n

def request (k : K) (a b : Bool) (n : Nat) (w : Int) : Int :=
  if n < 71 ∧ -128 ≤ w ∧ w < 128 then
    (lane (paid k a b n) (w+128).toNat : Int)
  else 0

theorem legal : ∀ k : K, ∀ a b : Bool, ∀ i : Fin 71, tight (paid k a b i.val) := by
  unfold tight
  decide +kernel

theorem guard : ∀ k : K, ∀ a b : Bool, (evolve k a b 73).2.2 = true := by
  decide +kernel

theorem aligned : ∀ k : K, ∀ a b : Bool, ∀ t : Fin 2, ∀ j : Fin 256,
    lane (strip k a b (71+t.val)) j.val + lane (pack (!a) (!b) (11+t.val)) j.val = 6 := by
  decide +kernel

def ask (k : K) (a b : Bool) : Nat :=
  if k.val = 0 then a.toNat else if k.val = 1 then b.toNat else (xor a b).toNat

theorem readings : ∀ k : K, ∀ a b : Bool,
    let r := row k a b
    r 15 1 = 3-(a.toNat : Int) ∧ r 15 3 = 4-(b.toNat : Int) ∧
    r 27 1 = 3+(ask k a b : Int) ∧ r 28 2 = 3+(ask k a b : Int) ∧
    r 41 3 = 3+(ask k a b : Int) := by decide +kernel

theorem fresh : ∀ k : K, ∀ a b : Bool, ∀ n : Fin 15,
    paid k a b n.val = paid 0 a b n.val := by decide +kernel

theorem prior (k : K) (a b : Bool) (n : Nat) (h : n ≤ 16) :
    trace k a b n = trace 0 a b n := by
  have eq (m : Nat) (hm : m ≤ 15) : evolve k a b m = evolve 0 a b m := by
    induction m with
    | zero => rfl
    | succ m ih =>
      have z := fresh k a b ⟨m,by omega⟩
      dsimp only at z
      simp only [evolve,ih (by omega),z]
  unfold trace row strip
  rw [if_pos (by omega),if_pos (by omega)]
  rcases Nat.eq_zero_or_pos n with j|j
  · subst n
    rfl
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  simp only [evolve,eq m (by omega)]

variable (k : K) (a b : Bool)

theorem limited (n : Nat) :
    tight (strip k a b n) ∧ tight (strip k a b (n+1)) := by
  induction n with
  | zero =>
    change tight initialR ∧ tight secondRow
    unfold tight
    decide +kernel
  | succ n ih =>
    exact ⟨ih.2,tightOfMask _⟩

theorem well (n : Nat) (hn : n ≤ 72) :
    valid (row k a b n) ∧ row k a b n (-128) = 3 ∧ row k a b n 127 = 3 := by
  have chain (j : Nat) (h : (evolve k a b j).2.2 = true) (t : n < j) :
      small (strip k a b n) = true := by
    induction j with
    | zero => omega
    | succ j ih =>
      change ((evolve k a b j).2.2 && small (strip k a b j)) = true at h
      simp only [Bool.and_eq_true] at h
      have e := h
      by_cases q : n = j
      · exact q.symm ▸ e.2
      · exact ih e.1 (by omega)
  exact guardOK _ (limited k a b n).1 (chain 73 (guard k a b) (by omega))

theorem join (n : Nat) (hn : n ≤ 72) : trace k a b n = row k a b n := by
  unfold trace
  split
  · rfl
  rename_i h
  funext w
  unfold archive row
  rw [(represents _ _ _ (by omega)).1]
  by_cases hw : -128 ≤ w ∧ w < 128
  · obtain ⟨m,hm,rfl⟩ : ∃ m, m < 2 ∧ n = 71+m := ⟨n-71,by omega,by omega⟩
    have y := aligned k a b ⟨m,hm⟩ ⟨(w+128).toNat,by omega⟩
    dsimp only at y
    rw [show 71+m-60=11+m by omega]
    simp only [view,if_pos hw]
    omega
  simp [view,hw]

theorem early (n : Nat) (hn : n < 71) :
    row k a b (n+2) = step (row k a b n) (row k a b (n+1)) (request k a b n) := by
  funext w
  let x := strip k a b n
  let y := strip k a b (n+1)
  let d := paid k a b n
  have ⟨tx,ty⟩ := limited k a b n
  change view (tick x y d) w = cell (view x w) (request k a b n w)
    (view y (w-1)) (view y (w+1))
  by_cases hw : -128 ≤ w ∧ w < 128
  · let i := (w+128).toNat
    have hi : i < 256 := by dsimp [i]; omega
    have g : tight d := legal k a b ⟨n,hn⟩
    have h := tickLane x y d i tx ty g hi
    have ht := (limits x tx).1 i hi
    have hs := shiftLane y ty i hi
    rw [show (i:Int)-128=w by dsimp [i]; omega] at hs
    unfold cell
    rw [show view (tick x y d) w = (lane (tick x y d) i : Int) by simp [view,hw,i],
        show view x w = (lane x i : Int) by simp [view,hw,i],
        show request k a b n w = (lane d i : Int) by simp [request,hn,hw,i,d],h]
    omega
  have e := (well k a b (n+1) (by omega)).2
  have outY (p : Int) (hp : p ≤ -128 ∨ 127 ≤ p) : view y p = 3 := by
    by_cases l : p = -128
    · exact l.symm ▸ e.1
    by_cases r : p = 127
    · exact r.symm ▸ e.2
    simp [view,show ¬(-128 ≤ p ∧ p < 128) by omega]
  rw [outY (w-1) (by omega),outY (w+1) (by omega)]
  simp [request,hw,view,cell]

theorem validAll (n : Nat) : valid (trace k a b n) := by
  by_cases hn : n < 71
  · rw [join _ _ _ _ (by omega)]
    exact (well k a b _ (by omega)).1
  intro w
  have e := (eternal _ (checked (!a) (!b)) (free (!a) (!b)) (n-60)).1 w
  rw [trace,if_neg hn,archive]
  omega

theorem rule (n : Nat) :
    trace k a b (n+2) = step (trace k a b n) (trace k a b (n+1)) (request k a b n) := by
  by_cases hn : n < 71
  · rw [join _ _ _ _ (by omega),join _ _ _ n (by omega),
        join _ _ _ (n+1) (by omega),early k a b n hn]
  funext w
  have e := congrFun (free (!a) (!b) (n-60) (by omega)) w
  have good := (eternal _ (checked (!a) (!b)) (free (!a) (!b)) (n-60+2)).1 w
  unfold step cell blank at e
  simp only [trace,if_neg hn,if_neg (show ¬n+2<71 by omega),
    if_neg (show ¬n+1<71 by omega),step,cell,archive,request,
    if_neg (show ¬(n<71 ∧ -128 ≤ w ∧ w<128) by omega),
    show n+2-60=n-60+2 by omega,show n+1-60=n-60+1 by omega]
  omega

def setting (m : K) (x y : Bool) : Field :=
  fun n i j w => paint (request m x y n w) i j

theorem lift : Law (liftField (trace k a b)) (setting k a b) := by
  intro n i j w
  have h₁ := validAll k a b (n+2) w
  have h₂ := cancel (trace k a b (n+1) w - 3) i j
  have h₃ := congrFun (rule k a b n) w
  unfold step cell at h₃
  unfold neighbours liftField setting
  have hp : ∀ x, paint x i j = if (i+j)%4 = 0 then if j%2 = 0 then x else -x else 0 :=
    fun _ => rfl
  simp only [hp]
  split <;> first | (split <;> omega) | omega


def witness (m : K) (u v r : Bool) := mirror r (liftField (trace m u v))

def word (u v : Bool) := 6 - code (!u) (!v)

theorem wordTable : ∀ p q u v : Bool,
    (word p q = word u v ↔ p = u ∧ q = v) ∧
    ((15+word p q)/3-2)%8 = 3 + ((xor p q).toNat : Int) := by
  decide +kernel

theorem useForever (r : Bool) (i : Nat) :
    let n := 163+20*i
    let x := witness k a b r
    x (n+1) 0 0 (sign r 16) = word a b ∧
    x (n+2) 0 0 (sign r 17) = 3 + ((xor a b).toNat : Int) ∧
    ∀ p q, contact x n r (word p q) = 3 + ((xor p q).toNat : Int) := by
  let n := 163+20*i
  let x := witness k a b r
  have ⟨h,g,j⟩ := memory (!a) (!b) i
  have facts :
      x (n+1) 0 0 (sign r 16) = word a b ∧ x n 0 0 (sign r 17) = 2 ∧
      neighbours x (n+1) 0 0 (sign r 17) = 14+word a b := by
    cases r <;>
      simp [x,n,witness,mirror,liftField,sign,neighbours,trace,archive,paint,
        word,show ¬163+20*i<71 by omega,show ¬163+20*i+1<71 by omega,
        show 163+20*i-60=103+20*i by omega,show 163+20*i+1-60=104+20*i by omega,h,g,j]
      <;> omega
  have law : Law x (mirror r (setting k a b)) := mirrorLaw _ _ _ (lift k a b)
  have zero : mirror r (setting k a b) n 0 0 (sign r 17) = 0 := by
    simp [mirror,setting,request,paint,show ¬ n < 71 by dsimp [n]; omega]
  obtain ⟨cg,pr,nh⟩ := facts
  change x (n+1) 0 0 _ = _ ∧ x (n+2) 0 0 _ = _ ∧ ∀ p q, contact x n r _ = _
  refine ⟨cg,?_,?_⟩
  · rw [law,pr,nh,zero,Int.add_zero,show 1+(14+word a b)=15+word a b by omega]
    exact (wordTable a b a b).2
  intro p q
  unfold contact
  rw [nh,cg,show 1+(14+word a b-word a b+word p q)=15+word p q by omega,pr]
  exact (wordTable p q a b).2

theorem delivered (r : Bool) (x : Field)
    (h : Law x (mirror r (setting k a b)))
    (start0 : x 0 = witness k a b r 0) (start1 : x 1 = witness k a b r 1) :
    x 15 0 0 (sign r 1) = 3-(a.toNat : Int) ∧
    x 15 0 0 (sign r 3) = 4-(b.toNat : Int) ∧
    x 27 0 0 (sign r 1) = 3+(ask k a b : Int) ∧
    x 28 0 0 (sign r 2) = 3+(ask k a b : Int) ∧
    x 41 0 0 (sign r 3) = 3+(ask k a b : Int) ∧
    ∀ i : Nat, x (163+20*i+1) 0 0 (sign r 16) = word a b ∧
      x (163+20*i+2) 0 0 (sign r 17) = 3 + ((xor a b).toNat : Int) ∧
      ∀ p q, contact x (163+20*i) r (word p q) = 3 + ((xor p q).toNat : Int) := by
  have e : x = witness k a b r := funext fun n =>
    (unique _ _ _ h (mirrorLaw _ _ _ (lift k a b)) start0 start1 n).1
  subst x
  have earlyAt (n : Nat) (z : Int) (hn : n < 71) :
      witness k a b r n 0 0 (sign r z) = row k a b n z := by
    cases r <;> simp [witness,mirror,liftField,sign,trace,hn,paint] <;> omega
  rw [earlyAt _ _ (by decide),earlyAt _ _ (by decide),earlyAt _ _ (by decide),
      earlyAt _ _ (by decide),earlyAt _ _ (by decide)]
  have ⟨u,v,g,l,t⟩ := readings k a b
  exact ⟨u,v,g,l,t,useForever k a b r⟩

end Unified
