import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- Restricted routes with a shared potential response law. A separate
   scalar section studies a single terminal under passive attenuation. -/
namespace LocalTerminals

variable {R V S : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

section Clicks

def finish (a : V) : List V → V
  | [] => a
  | b :: rest => finish b rest

def along (P : V → V → Prop) (a : V) : List V → Prop
  | [] => True
  | b :: rest => P a b ∧ along P b rest

def cost (e : V → V → R) (a : V) : List V → R
  | [] => 0
  | b :: rest => e a b + cost e b rest

def flipN : Nat → Bool → Bool
  | 0, b => b
  | n+1, b => flipN n (!b)

def equalBits (f : V → Bool) (a b : V) : R := if f a = f b then 1 else 0

theorem oddFlip (k : Nat) (b : Bool) : flipN (2*k+1) b = !b := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [show 2*(k+1)+1 = (2*k+1)+1+1 by omega, flipN,flipN,Bool.not_not,ih]

/-- Any failure to alternate along a walk costs at least one unit. -/
theorem walk (f : V → Bool) (a : V) (xs : List V) :
    0 ≤ cost (equalBits (R := R) f) a xs ∧
    (flipN xs.length (f a) ≠ f (finish a xs) → 1 ≤ cost (equalBits (R := R) f) a xs) := by
  induction xs generalizing a with
  | nil => simp only [finish,cost,List.length_nil,flipN]; grind
  | cons b xs ih =>
    obtain ⟨n,h⟩ := ih b
    rw [cost,List.length_cons,flipN,finish]
    by_cases same : f a = f b
    · rw [show equalBits (R := R) f a b = 1 by simp [equalBits,same]]
      grind
    · have anti : (!f a) = f b := by
        cases ha : f a <;> cases hb : f b <;> grind
      rw [show equalBits (R := R) f a b = 0 by simp [equalBits,same],anti]
      grind

theorem oddWalk (f : V → Bool) {a : V} {xs : List V} {k : Nat}
    (closed : finish a xs = a) (odd : xs.length = 2*k+1) :
    1 ≤ cost (equalBits (R := R) f) a xs := by
  apply (walk f a xs).2
  rw [closed,odd,oddFlip]
  cases f a <;> decide

/-- A finite common distribution of all lit bits suffices. A hidden
    seed may encode preparation, private coins and shared randomness. -/
def mean (w g : S → R) : List S → R
  | [] => 0
  | s :: rest => w s*g s + mean w g rest

theorem monotone (w g h : S → R) (ss : List S) (nw : ∀ s, 0 ≤ w s)
    (le : ∀ s, g s ≤ h s) : mean w g ss ≤ mean w h ss := by
  induction ss with
  | nil => simp only [mean]; grind
  | cons s ss ih =>
    have t := mul_le_mul_of_nonneg_left (le s) (nw s)
    simp only [mean]
    grind

theorem addMean (w g h : S → R) (ss : List S) :
    mean w (fun s => g s+h s) ss = mean w g ss + mean w h ss := by
  induction ss with
  | nil => simp only [mean]; grind
  | cons s ss ih => simp only [mean]; grind

def failure (ss : List S) (w : S → R) (lit : S → V → Bool) (a b : V) :=
  mean w (fun s => equalBits (lit s) a b) ss

theorem interchange (ss : List S) (w : S → R) (lit : S → V → Bool) (a : V) (xs : List V) :
    mean w (fun s => cost (equalBits (lit s)) a xs) ss = cost (failure ss w lit) a xs := by
  induction xs generalizing a with
  | nil =>
    simp only [cost]
    induction ss with
    | nil => rfl
    | cons s ss ih => rw [mean,ih]; grind
  | cons b xs ih =>
    simp only [cost]
    rw [addMean,ih]
    rfl

theorem compare {a : V} {xs : List V} {f g : V → V → R}
    (localBound : along (fun i j => f i j ≤ g i j) a xs) :
    cost f a xs ≤ cost g a xs := by
  induction xs generalizing a with
  | nil => simp only [cost]; grind
  | cons b xs ih =>
    rw [along] at localBound
    have le := localBound.1
    have rest := ih localBound.2
    simp only [cost]
    grind

/-- e may be the sum of the actual failure probability and a bound
    on the TV error from a single law of all potential lit bits. -/
theorem obstruction {a : V} {xs : List V} {k : Nat} {ss : List S}
    {w : S → R} {lit : S → V → Bool} {e : V → V → R}
    (closed : finish a xs = a) (odd : xs.length = 2*k+1)
    (nw : ∀ s, 0 ≤ w s) (unit : mean w (fun _ => 1) ss = 1)
    (localBound : along (fun i j => failure ss w lit i j ≤ e i j) a xs) :
    1 ≤ cost e a xs := by
  have avg := monotone w (fun _ => 1)
      (fun s => cost (equalBits (lit s)) a xs) ss nw (fun s => oddWalk (lit s) closed odd)
  rw [unit,interchange] at avg
  have upper := compare localBound
  grind

/-- Success demands a valid click at exactly one lit station and a
    quiet third. An invalid slot cannot be repaired by bit filling. -/
def success (x y dark valid : Bool) := valid && (!dark) && (x != y)

theorem different (x y dark valid : Bool) (ok : success x y dark valid = true) :
    x ≠ y ∧ dark = false ∧ valid = true := by
  revert ok
  cases x <;> cases y <;> cases dark <;> cases valid <;> decide

theorem perturb {commonEqual actualEqual service error : R}
    (inclusion : service + actualEqual ≤ 1) (tv : commonEqual ≤ actualEqual+error) :
    commonEqual ≤ 1-service+error := by grind

/-- A triangle of the same three stations, with independent late
    choice of the pair. s,t,u are per-route attempted successes. -/
theorem triangle (a b c : V) {ss : List S} {w : S → R} {lit : S → V → Bool}
    {s t u x y z : R} (nw : ∀ i, 0 ≤ w i) (unit : mean w (fun _ => 1) ss = 1)
    (ab : failure ss w lit a b ≤ 1-s+x)
    (bc : failure ss w lit b c ≤ 1-t+y)
    (ca : failure ss w lit c a ≤ 1-u+z) :
    (s+t+u)/3 ≤ 2/3+(x+y+z)/3 := by
  have avg := monotone w (fun _ => 1)
      (fun i => cost (equalBits (lit i)) a [b,c,a]) ss nw
      (fun i => oddWalk (k := 1) (lit i) (a := a) (xs := [b,c,a]) rfl rfl)
  rw [unit,interchange] at avg
  simp only [cost] at avg
  grind

/-- A sufficient condition for strict separation in average success. -/
theorem separate {s m k l : R} (device : s ≤ 2/3+k)
    (target : 1-l ≤ m) (slack : l+k < 1/3) : s < m := by grind

theorem nominal {s m k l : R} (device : s ≤ 2/3+k)
    (target : 1-l ≤ m) (nk : k ≤ 1/30) (nl : l ≤ 1/10) :
    s ≤ 7/10 ∧ 9/10 ≤ m := by grind

/-- Uniformly choose one hot bit on a triangle. At any given pair
    the six equiprobable possibilities below also include a common
    fair choice of complement. -/
def averagePair (f : Bool → Bool → R) :=
  (f true false + f false true + f false false +
   f false true + f true false + f true true)/6

theorem fairPair :
    averagePair (fun x _ => if x then (1:R) else 0) = 1/2 ∧
    averagePair (fun _ y => if y then (1:R) else 0) = 1/2 ∧
    averagePair (fun x y => if success x y false true then (1:R) else 0) = 2/3 := by
  simp [averagePair,success]
  grind

/-- Four attempted cells 10,01,00,11 for the lit pair. No other
    reports occur in this sharpness construction. Transfer k mass
    from the failed cells to the equally likely singleton outcomes. -/
def record (k a b c d : R) := (1/3+k/2)*(a+b) + (1/6-k/2)*(c+d)

def close (k l e : R) : Prop :=
  ∀ a b c d : R, 0 ≤ a → a ≤ 1 → 0 ≤ b → b ≤ 1 → 0 ≤ c → c ≤ 1 → 0 ≤ d → d ≤ 1 →
    record l a b c d ≤ record k a b c d + e ∧
    record k a b c d ≤ record l a b c d + e

theorem common (a b c d : R) :
    averagePair (fun x y => if x then (if y then d else a) else (if y then b else c)) =
      record 0 a b c d := by
  simp only [averagePair,record,Bool.false_eq_true,↓reduceIte]
  grind

theorem exactDistance {k l e : R} (order : k ≤ l) : close k l e ↔ l-k ≤ e := by
  constructor
  · intro h
    have := h 1 1 0 0 (by grind) (by grind) (by grind) (by grind)
      (by grind) (by grind) (by grind) (by grind)
    unfold record at this
    grind
  · intro cap a b c d na ua nb ub nc uc nd ud
    have s := mul_le_mul_of_nonneg_left (show a+b-c-d ≤ 2 by grind) (show 0 ≤ l-k by grind)
    have t := mul_le_mul_of_nonneg_left (show -2 ≤ a+b-c-d by grind) (show 0 ≤ l-k by grind)
    unfold record
    grind

theorem sharp {k : R} (n : 0 ≤ k) (u : k ≤ 1/3) :
    0 ≤ 1/6-k/2 ∧ 0 ≤ 1/3+k/2 ∧ record k 1 1 1 1 = 1 ∧
    record k 1 1 0 0 = 2/3+k ∧ record k 1 0 0 1 = 1/2 ∧ record k 0 1 0 1 = 1/2 ∧
    (∀ e, close 0 k e ↔ k ≤ e) ∧ (∀ e, close k (1/3) e ↔ 1/3-k ≤ e) := by
  refine ⟨by grind,by grind,?_,?_,?_,?_,?_,?_⟩
  · unfold record; grind
  · unfold record; grind
  · unfold record; grind
  · unfold record; grind
  · intro e
    rw [exactDistance n]
    grind
  · exact fun _ => exactDistance u

def shared (f : Bool → Bool → Bool → R) :=
  (f true false false + f false true false + f false false true +
    f false true true + f true false true + f true true false)/6

theorem marginals (f : Bool → Bool → R) :
    shared (fun a b _ => f a b) = averagePair f ∧
    shared (fun _ b c => f b c) = averagePair f ∧
    shared (fun a _ c => f c a) = averagePair f := by
  unfold shared averagePair
  grind

theorem someRoute {s t u k : R} (cap : (s+t+u)/3 ≤ 2/3+k) :
    1/3-k ≤ 1-s ∨ 1/3-k ≤ 1-t ∨ 1/3-k ≤ 1-u := by grind

end Clicks

section Scalar
attribute [local instance] Semiring.natCast

/-- h is a single terminal event response minus the response in the
    dark. The domain is squared amplitude, normalized to [0,1]. -/
def Midpoint (h : R → R) (e : R) : Prop :=
  h 0 = 0 ∧ ∀ s t : R, 0 ≤ s → 0 ≤ t → s+t ≤ 1 →
    h s+h t-2*h ((s+t)/2) ≤ 2*e ∧ 2*h ((s+t)/2)-h s-h t ≤ 2*e

def residual (h : R → R) (t : R) := h t-2*t*h (1/2)

theorem doubling {h : R → R} {e t : R} (j : Midpoint h e) (nt : 0 ≤ t) (ut : t ≤ 1/2) :
    ∃ u : R, 0 ≤ u ∧ u ≤ 1/2 ∧
      2*residual h t ≤ residual h u + 2*e ∧ -2*residual h t ≤ -residual h u+2*e := by
  by_cases small : t ≤ 1/4
  · have a := j.2 0 (2*t) (by grind) (by grind) (by grind)
    rw [j.1,show (0+2*t)/2 = t by grind] at a
    refine ⟨2*t,?_⟩
    unfold residual
    grind
  · have a := j.2 (2*t-1/2) (1/2) (by grind) (by grind) (by grind)
    rw [show (2*t-1/2+1/2)/2 = t by grind] at a
    refine ⟨2*t-1/2,?_⟩
    unfold residual
    grind

/-- No continuity or attainment of extrema. A positive excess over b
    would grow at least linearly along an iterated choice of points. -/
theorem iterate (arch : ∀ a : R, ∃ n : Nat, a < (n:R))
    {f : R → R} {M b : R} (cap : ∀ t, 0 ≤ t → t ≤ 1/2 → f t ≤ M)
    (step : ∀ t, 0 ≤ t → t ≤ 1/2 → ∃ u, 0 ≤ u ∧ u ≤ 1/2 ∧ 2*f t ≤ f u+b)
    (t : R) (nt : 0 ≤ t) (ut : t ≤ 1/2) : f t ≤ b := by
  by_cases ok : f t ≤ b
  · exact ok
  · have pos : 0 < f t-b := by grind
    have path : ∀ n : Nat, ∃ u, 0 ≤ u ∧ u ≤ 1/2 ∧ f t+(n:R)*(f t-b) ≤ f u := by
      intro n
      induction n with
      | zero =>
        refine ⟨t,nt,ut,?_⟩
        rw [Semiring.natCast_zero]
        grind
      | succ n ih =>
        obtain ⟨u,nu,uu,lower⟩ := ih
        obtain ⟨v,nv,uv,advance⟩ := step u nu uu
        have k := mul_nonneg (natCast_nonneg (a := n) (R := R)) (show 0 ≤ f t-b by grind)
        refine ⟨v,nv,uv,?_⟩
        rw [Semiring.natCast_succ]
        grind
    obtain ⟨n,long⟩ := arch ((M-f t)/(f t-b))
    have reach := mul_lt_mul_of_pos_right long pos
    rw [Field.div_mul_cancel (Preorder.ne_of_gt pos)] at reach
    obtain ⟨u,nu,uu,lower⟩ := path n
    have upper := cap u nu uu
    grind

theorem lowerHalf (arch : ∀ a : R, ∃ n : Nat, a < (n:R))
    {h : R → R} {e : R} (j : Midpoint h e)
    (bounded : ∀ t, 0 ≤ t → t ≤ 1 → -1 ≤ h t ∧ h t ≤ 1)
    (t : R) (nt : 0 ≤ t) (ut : t ≤ 1/2) :
    residual h t ≤ 2*e ∧ -residual h t ≤ 2*e := by
  have cap : ∀ x, 0 ≤ x → x ≤ 1/2 → -2 ≤ residual h x ∧ residual h x ≤ 2 := by
    intro x nx ux
    have f := bounded x nx (by grind)
    obtain ⟨l,r⟩ := bounded (1/2) (by grind) (by grind)
    have a := mul_le_mul_of_nonneg_left l nx
    have b := mul_le_mul_of_nonneg_left r nx
    unfold residual
    grind
  constructor
  · apply iterate arch (f := residual h) (M := 2) _ _ t nt ut
    · exact fun x n u => (cap x n u).2
    · intro x n u
      obtain ⟨z,p,q,a,_⟩ := doubling j n u
      exact ⟨z,p,q,a⟩
  · apply iterate arch (f := fun z => -residual h z) (M := 2) _ _ t nt ut
    · intro x n u
      have := (cap x n u).1
      grind
    · intro x n u
      obtain ⟨z,p,q,_,a⟩ := doubling j n u
      exact ⟨z,p,q,by grind⟩

theorem scalar (arch : ∀ a : R, ∃ n : Nat, a < (n:R))
    {h : R → R} {e : R} (ne : 0 ≤ e) (j : Midpoint h e)
    (bounded : ∀ t, 0 ≤ t → t ≤ 1 → -1 ≤ h t ∧ h t ≤ 1)
    (t : R) (nt : 0 ≤ t) (ut : t ≤ 1) :
    h t-t*h 1 ≤ 6*e ∧ t*h 1-h t ≤ 6*e := by
  have res : residual h t ≤ 4*e ∧ -residual h t ≤ 4*e := by
    by_cases half : t ≤ 1/2
    · have := lowerHalf arch j bounded t nt half
      grind
    · have d := lowerHalf arch j bounded (1-t) (by grind) (by grind)
      have s := j.2 t (1-t) nt (by grind) (by grind)
      rw [show t+(1-t) = 1 by grind] at s
      unfold residual at *
      grind
  have endpts := j.2 0 1 (by grind) (by grind) (by grind)
  rw [j.1,show (0:R)+1 = 1 by grind] at endpts
  have l := mul_le_mul_of_nonneg_left endpts.1 nt
  have r := mul_le_mul_of_nonneg_left endpts.2 nt
  have b := mul_le_mul_of_nonneg_right ut ne
  unfold residual at res
  grind

/-- The comparison supplied on all attempts has prefix weight p.
    A positive common p is needed to recover a local response test. -/
theorem terminal (arch : ∀ a : R, ∃ n : Nat, a < (n:R))
    {f : R → R} {p e : R} (live : 0 < p) (ne : 0 ≤ e)
    (prob : ∀ t, 0 ≤ t → t ≤ 1 → 0 ≤ f t ∧ f t ≤ 1)
    (test : ∀ s t : R, 0 ≤ s → 0 ≤ t → s+t ≤ 1 →
      p*((f s+f t)/2) ≤ p*f ((s+t)/2)+p*e ∧
      p*f ((s+t)/2) ≤ p*((f s+f t)/2)+p*e)
    (t : R) (nt : 0 ≤ t) (ut : t ≤ 1) :
    f t-((1-t)*f 0+t*f 1) ≤ 6*e ∧ (1-t)*f 0+t*f 1-f t ≤ 6*e := by
  let h := fun x => f x-f 0
  have m : Midpoint h e := by
    refine ⟨by unfold h; grind,?_⟩
    intro a b na nb u
    obtain ⟨l,r⟩ := test a b na nb u
    dsimp only [h]
    constructor
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left live).mp
      grind
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_left live).mp
      grind
  have cap : ∀ x, 0 ≤ x → x ≤ 1 → -1 ≤ h x ∧ h x ≤ 1 := by
    intro x nx ux
    have dark := prob 0 (by grind) (by grind)
    have val := prob x nx ux
    unfold h
    grind
  have a := scalar arch ne m cap t nt ut
  unfold h at a
  grind

variable [DecidableLE R]

/-- Unit-error discontinuous profile, to be scaled to a probability. -/
def profile (t : R) :=
  if t ≤ 0 then 0 else if 1 ≤ t then 6 else if 1/2 ≤ t then 4-4*t else 2-4*t

theorem profileBound (t : R) : 0 ≤ profile t ∧ profile t ≤ 6 := by
  unfold profile
  split <;> grind

theorem restricted : Midpoint (profile (R := R)) 1 := by
  constructor
  · unfold profile
    split <;> grind
  · intro s t ns nt u
    unfold profile
    grind (splits := 24)

theorem scaled {e : R} (ne : 0 ≤ e) (ue : e ≤ 1/6) :
    Midpoint (fun t => e*profile t) e ∧ (∀ t, 0 ≤ e*profile t ∧ e*profile t ≤ 1) := by
  have j := restricted (R := R)
  constructor
  · constructor
    · change e*profile 0 = 0
      rw [j.1]
      grind
    · intro s t ns nt u
      obtain ⟨a,b⟩ := j.2 s t ns nt u
      have u := mul_le_mul_of_nonneg_left a ne
      have v := mul_le_mul_of_nonneg_left b ne
      grind
  · intro t
    obtain ⟨a,b⟩ := profileBound t
    have u := mul_le_mul_of_nonneg_left b ne
    exact ⟨mul_nonneg ne a,by grind⟩

/-- Every smaller nonnegative uniform coefficient fails, even for
    [0,1]-valued profiles with zero dark response. -/
theorem optimalConstant {c e : R} (nc : 0 ≤ c) (uc : c < 6)
    (pe : 0 < e) (ue : e ≤ 1/6) :
    ∃ h : R → R, Midpoint h e ∧ (∀ x, 0 ≤ h x ∧ h x ≤ 1) ∧
      ∃ t, 0 ≤ t ∧ t ≤ 1 ∧ c*e < t*h 1-h t := by
  obtain ⟨mh,bh⟩ := scaled (show 0 ≤ e by grind) ue
  let t := 1-(6-c)/20
  have lo : 1/2 ≤ t := by unfold t; grind
  have hi : t < 1 := by unfold t; grind
  refine ⟨_,mh,bh,t,by grind,by grind,?_⟩
  have endpoint : profile (1:R) = 6 := by unfold profile; split <;> grind
  have interior : profile t = 4-4*t := by unfold profile; split <;> grind
  rw [endpoint,interior]
  have p := mul_pos (show 0 < 6-c by grind) pe
  unfold t
  grind

end Scalar

#check finish
#print axioms finish
#check along
#print axioms along
#check cost
#print axioms cost
#check flipN
#print axioms flipN
#check equalBits
#print axioms equalBits
#check oddFlip
#print axioms oddFlip
#check walk
#print axioms walk
#check oddWalk
#print axioms oddWalk
#check mean
#print axioms mean
#check monotone
#print axioms monotone
#check addMean
#print axioms addMean
#check failure
#print axioms failure
#check interchange
#print axioms interchange
#check compare
#print axioms compare
#check obstruction
#print axioms obstruction
#check success
#print axioms success
#check different
#print axioms different
#check perturb
#print axioms perturb
#check triangle
#print axioms triangle
#check separate
#print axioms separate
#check nominal
#print axioms nominal
#check averagePair
#print axioms averagePair
#check fairPair
#print axioms fairPair
#check record
#print axioms record
#check close
#print axioms close
#check common
#print axioms common
#check exactDistance
#print axioms exactDistance
#check sharp
#print axioms sharp
#check shared
#print axioms shared
#check marginals
#print axioms marginals
#check someRoute
#print axioms someRoute
#check Midpoint
#print axioms Midpoint
#check residual
#print axioms residual
#check doubling
#print axioms doubling
#check iterate
#print axioms iterate
#check lowerHalf
#print axioms lowerHalf
#check scalar
#print axioms scalar
#check terminal
#print axioms terminal
#check profile
#print axioms profile
#check profileBound
#print axioms profileBound
#check restricted
#print axioms restricted
#check scaled
#print axioms scaled
#check optimalConstant
#print axioms optimalConstant

end LocalTerminals
