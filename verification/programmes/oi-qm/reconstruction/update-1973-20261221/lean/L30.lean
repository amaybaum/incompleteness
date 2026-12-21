import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Uniform late illumination of k out of n fixed sites. For one
   committed seed each bit is a potential response when lit. -/
namespace LateSubsets

def routes : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => routes n k + routes n (k+1)

def hot : List Bool → Nat
  | [] => 0
  | x :: xs => if x then hot xs+1 else hot xs

def cold : List Bool → Nat
  | [] => 0
  | x :: xs => if x then cold xs else cold xs+1

/-- Number of subsets of the requested size with no click.
    Omit the first station, or include it when it would be quiet. -/
def silent : List Bool → Nat → Nat
  | _, 0 => 1
  | [], _+1 => 0
  | x :: xs, k+1 => silent xs (k+1) + if x then 0 else silent xs k

/-- Number with exactly one lit click. For subsets containing the
    first site, a positive first bit requires silence in the rest. -/
def hits : List Bool → Nat → Nat
  | _, 0 => 0
  | [], _+1 => 0
  | x :: xs, k+1 => hits xs (k+1) + if x then silent xs k else hits xs k

theorem length (xs : List Bool) : hot xs + cold xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih => cases x <;> simp [hot,cold] <;> omega

theorem noClicks (xs : List Bool) (k : Nat) : silent xs k = routes (cold xs) k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons x xs ih =>
    cases k with
    | zero => simp [silent,routes]
    | succ k => cases x <;> simp [silent,cold,ih,routes,Nat.add_comm]

theorem oneClick (xs : List Bool) (r : Nat) : hits xs (r+1)=hot xs*routes (cold xs) r := by
  induction xs generalizing r with
  | nil => simp [hits,hot]
  | cons x xs ih =>
    cases x with
    | true => simp [hits,hot,cold,noClicks,ih,Nat.add_mul]
    | false =>
      cases r with
      | zero => simp [hits,hot,cold,routes,ih]
      | succ r =>
        rw [hits]
        simp only [Bool.false_eq_true,if_false,hot,cold]
        rw [ih,ih,routes,Nat.mul_add,Nat.add_comm]

theorem available {n k : Nat} (h : k ≤ n) : 0 < routes n k := by
  induction n generalizing k with
  | zero =>
    have : k = 0 := by omega
    rw [this]
    decide
  | succ n ih =>
    cases k with
    | zero => simp [routes]
    | succ k => rw [routes]; have := ih (k := k) (by omega); omega

theorem beyond {n k : Nat} (h : n < k) : routes n k=0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => rw [routes,ih (k := k) (by omega),ih (k := k+1) (by omega)]

theorem pascal (n k : Nat) : routes (n+1) (k+1) = routes n k + routes n (k+1) := by
  rw [routes]

/-- Count subsets with a distinguished member in two orders. -/
theorem marked (m r : Nat) :
    (r+1)*routes (m+1) (r+1) = (m+1)*routes m r := by
  induction m generalizing r with
  | zero => cases r <;> simp [routes]
  | succ m ih =>
    cases r with
    | zero =>
      have h := ih 0
      rw [routes]
      simp only [routes, Nat.zero_add,Nat.one_mul] at h ⊢
      omega
    | succ r =>
      calc
        _ = (r+1)*routes (m+1) (r+1) + routes (m+1) (r+1) +
            (r+1+1)*routes (m+1) (r+1+1) := by
            rw [pascal (m+1),Nat.mul_add,Nat.add_mul (r+1) 1,Nat.one_mul]
        _ = (m+1)*routes m r + routes (m+1) (r+1) + (m+1)*routes m (r+1) := by
            rw [ih,ih]
        _ = _ := by
            rw [pascal m,Nat.add_mul (m+1) 1,Nat.one_mul,Nat.mul_add]
            omega

theorem recurrence (m r : Nat) :
    (m+1)*routes m r + r*routes (m+1) r = (m+1)*routes (m+1) r := by
  cases r with
  | zero => simp [routes]
  | succ r =>
    rw [marked m r,pascal m r,Nat.mul_add]
    omega

/-- The illumination size in the next formulas is k=r+1. -/
def score (n r h : Nat) := h*routes (n-h) r

def optimum (n r : Nat) := score n r (n/(r+1))

theorem difference {n h : Nat} (lt : h < n) (r : Nat) :
    (n-h)*score n r (h+1) + (h+1)*(r+1)*routes (n-h) r =
    (n-h)*score n r h + (n+1)*routes (n-h) r := by
  let m := n-(h+1)
  have d : n-h=m+1 := by unfold m; omega
  have step := congrArg (fun x => (h+1)*x) (recurrence m r)
  unfold score
  rw [d]
  change (m+1)*((h+1)*routes m r) + (h+1)*(r+1)*routes (m+1) r =
    (m+1)*(h*routes (m+1) r) + (n+1)*routes (m+1) r
  rw [show n+1=h+(m+1)+1 by omega]
  grind

theorem increase {n r h : Nat} (low : h < n/(r+1)) : score n r h ≤ score n r (h+1) := by
  have cap := Nat.div_le_self n (r+1)
  have high : h < n := by omega
  have le : (h+1)*(r+1)≤n := (Nat.le_div_iff_mul_le (Nat.succ_pos r)).mp (show h+1 ≤ n/(r+1) by omega)
  have t := Nat.mul_le_mul_right (routes (n-h) r) (show (h+1)*(r+1) ≤ n+1 by omega)
  have eq := difference high r
  apply Nat.le_of_mul_le_mul_left _ (show 0 < n-h by omega)
  omega

theorem decrease {n r h : Nat} (up : n/(r+1) ≤ h) (lt : h < n) :
    score n r (h+1) ≤ score n r h := by
  have le : n<(h+1)*(r+1) := (Nat.div_lt_iff_lt_mul (Nat.succ_pos r)).mp (show n/(r+1) < h+1 by omega)
  have t := Nat.mul_le_mul_right (routes (n-h) r) (show n+1 ≤ (h+1)*(r+1) by omega)
  have eq := difference lt r
  apply Nat.le_of_mul_le_mul_left _ (show 0 < n-h by omega)
  omega

theorem peak {n h : Nat} (cap : h ≤ n) (r : Nat) : score n r h ≤ optimum n r := by
  have lower : ∀ d : Nat, h+d ≤ n/(r+1) → score n r h ≤ score n r (h+d) := by
    intro d
    induction d with
    | zero => intro _; exact Nat.le_refl _
    | succ d ih =>
      intro hd
      exact Nat.le_trans (ih (by omega)) (increase (by omega))
  have upper : ∀ d : Nat, n/(r+1)+d ≤ n → score n r (n/(r+1)+d) ≤ optimum n r := by
    intro d
    induction d with
    | zero => intro _; exact Nat.le_refl _
    | succ d ih =>
      intro hd
      have cut : n/(r+1)+d < n := by omega
      exact Nat.le_trans (decrease (h := n/(r+1)+d) (by omega) cut) (ih (by omega))
  by_cases left : h ≤ n/(r+1)
  · have le := lower (n/(r+1)-h) (by omega)
    rw [show h+(n/(r+1)-h)=n/(r+1) by omega] at le
    exact le
  · have le := upper (h-n/(r+1)) (by omega)
    rw [show n/(r+1)+(h-n/(r+1))=h by omega] at le
    exact le

theorem cap (xs : List Bool) (r : Nat) : hits xs (r+1) ≤ optimum xs.length r := by
  have eq := length xs
  have top := peak (h := hot xs) (n := xs.length) (by omega) r
  unfold score at top
  rw [show xs.length-hot xs=cold xs by omega] at top
  rw [oneClick]
  exact top

theorem realize (a b : Nat) :
    ∃ xs : List Bool, hot xs=a ∧ cold xs=b := by
  induction a with
  | zero =>
    induction b with
    | zero => exact ⟨[],rfl,rfl⟩
    | succ b ih =>
      obtain ⟨xs,e,f⟩ := ih
      exact ⟨false::xs,by simp [hot,cold,e,f]⟩
  | succ a ih =>
    obtain ⟨xs,e,f⟩ := ih
    exact ⟨true::xs,by simp [hot,cold,e,f]⟩

theorem attains (n r : Nat) :
    ∃ xs : List Bool, xs.length=n ∧ hits xs (r+1)=optimum n r := by
  obtain ⟨xs,h,c⟩ := realize (n/(r+1)) (n-n/(r+1))
  have len := length xs
  have le := Nat.div_le_self n (r+1)
  refine ⟨xs,by omega,?_⟩
  rw [oneClick,h,c]
  rfl

/-- A neighboring active count ties when (h+1)k=n+1. -/
theorem tie {n r h : Nat} (lt : h<n) (eq : (h+1)*(r+1)=n+1) :
    score n r h = score n r (h+1) := by
  have e := difference lt r
  rw [eq] at e
  have pos : 0<n-h := by omega
  apply Nat.le_antisymm <;> apply Nat.le_of_mul_le_mul_left _ pos <;> omega

/-- Delete one of the hot or cold sites. Each surviving successful
    k-subset has n+1−k different deletions that leave it intact. -/
theorem deletion {n h : Nat} (pos : 0<h) (hi : h≤n) (r : Nat) :
    h*score n r (h-1)+(n+1-h)*score n r h+(r+1)*score (n+1) r h =
      (n+1)*score (n+1) r h := by
  let b := n-h
  let a := h-1
  have step := congrArg (fun x => (a+1)*x) (recurrence b r)
  have u : n+1-h=b+1 := by unfold b; omega
  have v : n-(h-1)=b+1 := by unfold b; omega
  unfold score
  rw [u,v]
  change h*(a*routes (b+1) r)+(b+1)*(h*routes b r)+(r+1)*(h*routes (b+1) r) =
    (n+1)*(h*routes (b+1) r)
  rw [show h=a+1 by unfold a; omega, show n+1=(a+1)+(b+1) by unfold a b; omega]
  grind

theorem shrink {n r : Nat} (two : 0<r) (fit : r+1≤n) :
    (n-r)*optimum (n+1) r ≤ (n+1)*optimum n r := by
  let h := (n+1)/(r+1)
  have pos : 0<h := by
    change 1 ≤ (n+1)/(r+1)
    apply (Nat.le_div_iff_mul_le (Nat.succ_pos r)).mpr
    rw [Nat.one_mul]
    omega
  have hi : h≤n := by
    have e : (n+1)/(r+1)<n+1 := by
      apply (Nat.div_lt_iff_lt_mul (Nat.succ_pos r)).mpr
      rw [Nat.mul_succ]
      have := Nat.mul_pos (show 0<n+1 by omega) two
      omega
    unfold h
    omega
  have a := Nat.mul_le_mul_left h (peak (n := n) (h := h-1) (by omega) r)
  have b := Nat.mul_le_mul_left (n+1-h) (peak hi r)
  have d := deletion pos hi r
  have e : (n-r)*score (n+1) r h+(r+1)*score (n+1) r h=(n+1)*score (n+1) r h := by
    rw [← Nat.add_mul,show n-r+(r+1)=n+1 by omega]
  have f : h*optimum n r+(n+1-h)*optimum n r=(n+1)*optimum n r := by
    rw [← Nat.add_mul,show h+(n+1-h)=n+1 by omega]
  change (n-r)*score (n+1) r h ≤ (n+1)*optimum n r
  omega

theorem shrinkDenom {n r : Nat} (fit : r+1≤n) :
    (n-r)*routes (n+1) (r+1) = (n+1)*routes n (r+1) := by
  have eq := recurrence n (r+1)
  have e : (n-r)*routes (n+1) (r+1)+(r+1)*routes (n+1) (r+1)=
      (n+1)*routes (n+1) (r+1) := by
    rw [← Nat.add_mul,show n-r+(r+1)=n+1 by omega]
  omega

/-- In particular, for fixed k≥2 adding sites never helps the
    optimal average. This comparison allows ties. -/
theorem monotone {n r : Nat} (two : 0<r) (fit : r+1≤n) :
    optimum (n+1) r*routes n (r+1) ≤ optimum n r*routes (n+1) (r+1) := by
  apply Nat.le_of_mul_le_mul_left _ (show 0<n-r by omega)
  calc
    _ = ((n-r)*optimum (n+1) r)*routes n (r+1) := by rw [Nat.mul_assoc]
    _ ≤ ((n+1)*optimum n r)*routes n (r+1) := Nat.mul_le_mul_right _ (shrink two fit)
    _ = ((n+1)*routes n (r+1))*optimum n r := by rw [Nat.mul_right_comm]
    _ = ((n-r)*routes (n+1) (r+1))*optimum n r := by rw [shrinkDenom fit]
    _ = _ := by rw [Nat.mul_right_comm,Nat.mul_assoc]

theorem full (n : Nat) : routes n n=1 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pascal,ih,beyond (show n<n+1 by omega)]

theorem omitOne (n : Nat) : routes (n+1) n=n+1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [pascal,ih,full]

theorem firstSpare {r : Nat} (two : 0<r) :
    optimum (r+2) r=r+1 ∧ routes (r+2) (r+1)=r+2 := by
  have j : 1 ≤ (r+2)/(r+1) := by
    apply (Nat.le_div_iff_mul_le (Nat.succ_pos r)).mpr
    rw [Nat.one_mul]
    omega
  have k : (r+2)/(r+1)<2 := by
    apply (Nat.div_lt_iff_lt_mul (Nat.succ_pos r)).mpr
    rw [Nat.two_mul]
    omega
  unfold optimum score
  rw [show (r+2)/(r+1)=1 by omega, Nat.one_mul,show r+2-1=r+1 by omega,omitOne]
  exact ⟨rfl,omitOne (r+1)⟩

/-- Once a spare site is possible the failure fraction is at
    least 1/(k+1) for every k≥2. -/
theorem spare {n r : Nat} (two : 0<r) (extra : r+2 ≤ n) :
    (r+2)*optimum n r ≤ (r+1)*routes n (r+1) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases base : n+1 = r+2
    · obtain ⟨a,b⟩ := firstSpare two
      rw [base,a,b,Nat.mul_comm]
      exact Nat.le_refl _
    · have e := ih (by omega)
      have m := monotone (n := n) two (by omega)
      apply Nat.le_of_mul_le_mul_right _ (available (n := n) (k := r+1) (by omega))
      rw [Nat.mul_assoc]
      calc
        _ ≤ (r+2)*(optimum n r*routes (n+1) (r+1)) := Nat.mul_le_mul_left _ m
        _ = ((r+2)*optimum n r)*routes (n+1) (r+1) := by rw [Nat.mul_assoc]
        _ ≤ ((r+1)*routes n (r+1))*routes (n+1) (r+1) := Nat.mul_le_mul_right _ e
        _ = _ := by rw [Nat.mul_right_comm]

theorem strict {n r : Nat} (two : 0<r) (extra : r+2 ≤ n) :
    optimum n r < routes n (r+1) := by
  have e := spare two extra
  have p := available (n := n) (k := r+1) (by omega)
  rw [show r+2=r+1+1 by omega,Nat.add_mul (r+1) 1,Nat.one_mul] at e
  by_cases le : routes n (r+1) ≤ optimum n r
  · have := Nat.mul_le_mul_left (r+1) le
    omega
  · omega

theorem fiveAndSix :
    routes 5 3=10 ∧ optimum 5 2=6 ∧ score 5 2 1=score 5 2 2 ∧
    routes 6 3=20 ∧ optimum 6 2=12 := by decide

variable {R S : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

def mean (w f : S → R) : List S → R
  | [] => 0
  | i :: is => w i*f i+mean w f is

def chance (n r : Nat) (xs : List Bool) : R :=
  (hits xs (r+1) : R)/(routes n (r+1) : R)

def bound (n r : Nat) : R := (optimum n r : R)/(routes n (r+1) : R)

theorem denom {n r : Nat} (fit : r+1 ≤ n) : (0:R)<(routes n (r+1) : R) := by
  have t := natCast_lt_natCast_of_lt (R := R) _ _ (available fit)
  rw [Semiring.natCast_zero] at t
  exact t

theorem fixedSeed {n r : Nat} (fit : r+1 ≤ n) {xs : List Bool} (len : xs.length=n) :
    chance (R := R) n r xs ≤ bound n r := by
  have c := cap xs r
  rw [len] at c
  have p := denom (R := R) fit
  have nz := Preorder.ne_of_gt p
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right p).mp
  unfold chance bound
  rw [Field.div_mul_cancel nz,Field.div_mul_cancel nz]
  exact natCast_le_natCast_of_le _ _ c

theorem strictBound {n r : Nat} (two : 0<r) (extra : r+2≤n) :
    bound (R := R) n r < 1 := by
  have c := natCast_lt_natCast_of_lt (R := R) _ _ (strict two extra)
  have p := denom (R := R) (n := n) (r := r) (by omega)
  have nz := Preorder.ne_of_gt p
  have e : bound n r*(routes n (r+1) : R) = (optimum n r:R) := Field.div_mul_cancel nz
  by_cases h : bound (R := R) n r < 1
  · exact h
  · have f := mul_le_mul_of_nonneg_right (show 1≤bound (R := R) n r by grind)
      (show (0:R) ≤ (routes n (r+1) : R) by grind)
    grind

theorem commonCap (ss : List S) (w : S → R) (bits : S → List Bool) {n r : Nat}
    (fit : r+1≤n) (lengths : ∀ s, (bits s).length=n) (nw : ∀ s, 0≤w s) :
    mean w (fun s => chance n r (bits s)) ss ≤ mean w (fun _ => 1) ss * bound n r := by
  induction ss with
  | nil => simp only [mean]; grind
  | cons i is ih =>
    have h := mul_le_mul_of_nonneg_left (fixedSeed fit (lengths i)) (nw i)
    simp only [mean]
    grind

/-- success requires one lit click and all other reports valid,
    quiet and on time. Filling failed lit bits cannot turn a true
    success into a failure of the exactly-one-lit event. -/
theorem robust (ss : List S) (w : S → R) (bits : S → List Bool) {n r : Nat}
    (fit : r+1≤n) (lengths : ∀ s, (bits s).length=n) (nw : ∀ s, 0≤w s)
    (unit : mean w (fun _ => 1) ss=1) {success eligible err : R}
    (event : success≤eligible)
    (comparison : eligible ≤ mean w (fun s => chance n r (bits s)) ss+err) :
    success ≤ bound n r+err := by
  have h := commonCap ss w bits fit lengths nw
  rw [unit,Semiring.one_mul] at h
  grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem optimumService (n r : Nat) :
    ∃ xs : List Bool, xs.length=n ∧ chance (R := R) n r xs=bound n r := by
  obtain ⟨xs,len,h⟩ := attains n r
  refine ⟨xs,len,?_⟩
  unfold chance bound
  rw [h]

theorem price {n r : Nat} {success err faults : R}
    (localCap : success≤bound n r+err) (goal : 1-faults≤success) :
    1-bound n r≤err+faults := by grind

#check routes
#print axioms routes
#check hot
#print axioms hot
#check cold
#print axioms cold
#check silent
#print axioms silent
#check hits
#print axioms hits
#check length
#print axioms length
#check noClicks
#print axioms noClicks
#check oneClick
#print axioms oneClick
#check available
#print axioms available
#check beyond
#print axioms beyond
#check pascal
#print axioms pascal
#check marked
#print axioms marked
#check recurrence
#print axioms recurrence
#check score
#print axioms score
#check optimum
#print axioms optimum
#check difference
#print axioms difference
#check increase
#print axioms increase
#check decrease
#print axioms decrease
#check peak
#print axioms peak
#check cap
#print axioms cap
#check realize
#print axioms realize
#check attains
#print axioms attains
#check tie
#print axioms tie
#check deletion
#print axioms deletion
#check shrink
#print axioms shrink
#check shrinkDenom
#print axioms shrinkDenom
#check monotone
#print axioms monotone
#check full
#print axioms full
#check omitOne
#print axioms omitOne
#check firstSpare
#print axioms firstSpare
#check spare
#print axioms spare
#check strict
#print axioms strict
#check fiveAndSix
#print axioms fiveAndSix
#check mean
#print axioms mean
#check chance
#print axioms chance
#check bound
#print axioms bound
#check denom
#print axioms denom
#check fixedSeed
#print axioms fixedSeed
#check strictBound
#print axioms strictBound
#check commonCap
#print axioms commonCap
#check robust
#print axioms robust
#check optimumService
#print axioms optimumService
#check price
#print axioms price

end LateSubsets
