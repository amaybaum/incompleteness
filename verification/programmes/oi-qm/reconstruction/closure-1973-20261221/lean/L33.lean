import Std

open Std Lean.Grind Lean.Grind.OrderedRing

/- A complete first sign s and second sign t. Encode the law by
   x = E s, y = E t and c = E st. All rates are unconditional. -/
namespace RetainedReads

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]

def unit (x : R) := 0 ≤ x ∧ x ≤ 1
def bias (x : R) := -1 ≤ x ∧ x ≤ 1
def within (a b d : R) := a ≤ b+d ∧ b ≤ a+d
def cell (x y c : R) := (1+x+y+c)/4
def law (x y c : R) :=
  0 ≤ cell x y c ∧ 0 ≤ cell x (-y) (-c) ∧
  0 ≤ cell (-x) y (-c) ∧ 0 ≤ cell (-x) (-y) c

def score (x y c a b j k : R) :=
  a*cell x y c+b*cell x (-y) (-c)+j*cell (-x) y (-c)+k*cell (-x) (-y) c

/-- All event scores, including randomization, for a common first law. -/
def tv (x y c Y C d : R) :=
  ∀ a b j k, unit a → unit b → unit j → unit k →
    within (score x y c a b j k) (score x Y C a b j k) d

theorem probabilities (x y c : R) :
    score x y c 1 1 1 1=1 ∧ score x y c 1 1 0 0=(1+x)/2 ∧
    score x y c 1 0 1 0=(1+y)/2 ∧ score x y c 1 0 0 1=(1+c)/2 := by
  unfold score cell
  grind

theorem complete {a b j k : R} (h : a+b+j+k=1) :
    let x := a+b-j-k
    let y := a-b+j-k
    let c := a-b-j+k
    cell x y c=a ∧ cell x (-y) (-c)=b ∧ cell (-x) y (-c)=j ∧ cell (-x) (-y) c=k := by
  unfold cell
  grind

theorem segment {x p q b : R} (h : bias x) (lo : p-q ≤ b) (hi : p+q ≤ b) :
    p+x*q ≤ b := by
  obtain ⟨s,t⟩ := h
  have l := mul_nonneg (show 0 ≤ 1-x by grind) (show 0 ≤ b-p+q by grind)
  have r := mul_nonneg (show 0 ≤ 1+x by grind) (show 0 ≤ b-p-q by grind)
  grind

theorem corner {x y c d e : R} (u : bias x) (v : bias y)
    (a : within c 0 (2*e)) (b : within d 0 (2*e)) :
    x*(c+d) + y*(c-d) ≤ 4*e := by
  unfold within at a b
  apply segment v
  · rw [show x*(c+d)-(c-d)= -(c-d)+x*(c+d) by grind]
    exact segment u (by grind) (by grind)
  · rw [show x*(c+d)+(c-d)= c-d+x*(c+d) by grind]
    exact segment u (by grind) (by grind)

theorem oneSide {x y c Y C e a b j k : R}
    (h : within y Y (2*e)) (g : within c C (2*e))
    (ha : unit a) (hb : unit b) (hj : unit j) (hk : unit k) :
    score x y c a b j k ≤ score x Y C a b j k+e := by
  unfold unit at *
  unfold within at *
  have u := corner (x := a-b) (y := j-k) (c := y-Y) (d := c-C) (e := e)
    (by unfold bias; grind) (by unfold bias; grind)
    (by unfold within; grind) (by unfold within; grind)
  have eq : 4*(score x y c a b j k - score x Y C a b j k) =
      (a-b)*(y-Y+(c-C))+(j-k)*(y-Y-(c-C)) := by unfold score cell; grind
  rw [← eq] at u
  grind

theorem tvRule (x y c Y C d : R) :
    tv x y c Y C d ↔ within y Y (2*d) ∧ within c C (2*d) := by
  constructor
  · intro h
    have z : unit (0:R) := by unfold unit; grind
    have o : unit (1:R) := by unfold unit; grind
    have t := h 1 0 1 0 o z o z
    have r := h 1 0 0 1 o z z o
    rw [(probabilities x y c).2.2.1,(probabilities x Y C).2.2.1] at t
    rw [(probabilities x y c).2.2.2,(probabilities x Y C).2.2.2] at r
    unfold within at *
    grind
  · rintro ⟨p,q⟩ a b j k ha hb hj hk
    exact ⟨oneSide p q ha hb hj hk,
      oneSide ⟨p.2,p.1⟩ ⟨q.2,q.1⟩ ha hb hj hk⟩

theorem powerBound {z : R} (h : bias z) : unit (z*z) := by
  unfold bias at h
  have t := mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1+z by grind)
  unfold unit
  by_cases s : 0 ≤ z
  · have := mul_nonneg s s
    grind
  · have := mul_nonneg_of_nonpos_of_nonpos (show z ≤ 0 by grind) (show z ≤ 0 by grind)
    grind

/-- Conditional independence on the unchanged delivery. -/
theorem product (g z : R) :
    cell (g*z) z (g*(z*z)) = ((1+g*z)/2)*((1+z)/2) ∧
    cell (g*z) (-z) (-(g*(z*z))) = ((1+g*z)/2)*((1-z)/2) ∧
    cell (-(g*z)) z (-(g*(z*z))) = ((1-g*z)/2)*((1+z)/2) ∧
    cell (-(g*z)) (-z) (g*(z*z)) = ((1-g*z)/2)*((1-z)/2) := by
  unfold cell
  grind

theorem antipodal (g z a b j k : R) :
    (score (g*z) z (g*(z*z)) a b j k+
      score (g*(-z)) (-z) (g*((-z)*(-z))) a b j k)/2 =
      score 0 0 (g*(z*z)) a b j k := by
  unfold score cell
  grind

theorem separation {g u v : R} (p : 0 ≤ g) (q : v*v ≤ u*u) (d : R) :
    tv 0 0 (g*(u*u)) 0 (g*(v*v)) d ↔ g*(u*u-v*v)/2 ≤ d := by
  rw [tvRule]
  have k := mul_le_mul_of_nonneg_left q p
  unfold within
  grind

theorem benchmarks {g : R} (p : 0 ≤ g) (d : R) :
    (tv 0 0 g 0 0 d ↔ g/2 ≤ d) ∧
    (tv 0 0 (16*g/25) 0 (9*g/25) d ↔ 7*g/50 ≤ d) ∧
    cell 0 0 g=(1+g)/4 ∧ cell 0 0 (-g)=(1-g)/4 ∧ cell (0:R) 0 0=1/4 := by
  rw [tvRule,tvRule]
  unfold cell within
  grind

/-- Four possibly different tables at +z, -z and the two balanced
    controls. Only their specified probabilities are compared. -/
theorem necessary {g d e r yp cp yn cn yu cu yv cv : R}
    (plus : law g yp cp) (minus : law (-g) yn cn)
    (p : tv g yp cp 1 g d) (n : tv (-g) yn cn (-1) g d)
    (u : tv 0 yu cu 0 0 d) (v : tv 0 yv cv 0 0 d)
    (p2 : within yp 1 (2*r)) (n2 : within yn (-1) (2*r))
    (matchup : tv 0 ((yp+yn)/2) ((cp+cn)/2) ((yu+yv)/2) ((cu+cv)/2) e) :
    g/2-e ≤ 2*d ∧ g/2-e ≤ d+r := by
  have a := plus.2.2.2
  have b := minus.1
  have i := ((tvRule _ _ _ _ _ _).mp p).2.2
  have j := ((tvRule _ _ _ _ _ _).mp n).2.2
  have k := ((tvRule _ _ _ _ _ _).mp u).2.1
  have l := ((tvRule _ _ _ _ _ _).mp v).2.1
  have t := ((tvRule _ _ _ _ _ _).mp matchup).2.1
  unfold cell at a b
  unfold within at p2 n2
  grind

/-- D is the amount of correlation gap to remove in TV units.
    Allow a of that cost to enter the second marginal. -/
def post (a z : R) := (1-2*a)*z
def corr (g D a q : R) := (g-2*D)*q+2*D-2*a

theorem cells {g D a z : R} (strength : unit g) (h : bias z)
    (cap : 2*D ≤ g) (low : 0 ≤ a) (high : 2*a ≤ D) :
    0 ≤ cell (g*z) (post a z) (corr g D a (z*z)) ∧
    0 ≤ cell (g*z) (-(post a z)) (-(corr g D a (z*z))) := by
  unfold bias at h
  unfold unit at strength
  have m := mul_nonneg (show 0 ≤ g-2*D by grind) (show 0 ≤ 1+z by grind)
  have p := mul_nonneg (show 0 ≤ 1+z by grind) (show 0 ≤ 1+2*D-2*a+(g-2*D)*z by grind)
  have n := mul_nonneg (show 0 ≤ 1-z by grind) (show 0 ≤ 1-2*D+(g-2*D)*z by grind)
  have k := mul_nonneg low (show 0 ≤ 1+z by grind)
  unfold cell post corr
  grind

theorem positive {g D a z : R} (strength : unit g) (h : bias z)
    (cap : 2*D ≤ g) (low : 0 ≤ a) (high : 2*a ≤ D) :
    law (g*z) (post a z) (corr g D a (z*z)) := by
  have p := cells strength h cap low high
  have n := cells strength (z := -z) (by unfold bias at *; grind) cap low high
  unfold law
  unfold cell post corr at *
  grind

theorem errors {g D a z : R} (h : bias z) (low : 0 ≤ a) (high : 2*a ≤ D) :
    within (post a z) z (2*a) ∧
    tv (g*z) (post a z) (corr g D a (z*z)) z (g*(z*z)) (D-a) := by
  have q := powerBound h
  unfold bias at h
  unfold unit at q
  have t := mul_nonneg low (show 0 ≤ 1-z by grind)
  have u := mul_nonneg low (show 0 ≤ 1+z by grind)
  have v := mul_nonneg (show 0 ≤ D by grind) q.1
  have w := mul_nonneg (show 0 ≤ D by grind) (show 0 ≤ 1-z*z by grind)
  rw [tvRule]
  unfold within post corr
  grind

/-- A lottery uses pairs (weight, height). -/
def avg (f : R → R) : List (R × R) → R
  | [] => 0
  | x :: xs => x.1*f x.2 + avg f xs

def mass (xs : List (R × R)) := avg (fun _ => 1) xs
def first (xs : List (R × R)) := avg (fun z => z) xs
def second (xs : List (R × R)) := avg (fun z => z*z) xs

def allowed (xs : List (R × R)) :=
  mass xs=1 ∧ ∀ i ∈ xs, 0 ≤ i.1 ∧ bias i.2

theorem range (xs : List (R × R)) (h : ∀ i ∈ xs, 0 ≤ i.1 ∧ bias i.2) :
    0 ≤ second xs ∧ second xs ≤ mass xs := by
  unfold second mass
  induction xs with
  | nil => simp only [avg]; grind
  | cons i is ih =>
    have t := ih (fun j hj => h j (by simp [hj]))
    obtain ⟨w,k⟩ := h i (by simp)
    have u := powerBound k
    have p := mul_nonneg w u.1
    have q := mul_le_mul_of_nonneg_left u.2 w
    simp only [avg]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem combined (g D a : R) (xs : List (R × R)) :
    avg (fun z => g*z) xs=g*first xs ∧
    avg (post a) xs=post a (first xs) ∧
    avg (fun z => corr g D a (z*z)) xs=(g-2*D)*second xs+(2*D-2*a)*mass xs := by
  unfold post first corr second mass
  induction xs with
  | nil => simp only [avg]; grind
  | cons i is ih =>
    simp only [avg]
    grind

omit [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem pooling (g a b j k : R) (Y C : R → R) (xs : List (R × R)) :
    avg (fun z => score (g*z) (Y z) (C z) a b j k) xs =
      score (g*first xs) (avg Y xs) (avg C xs) a b j k +
        (mass xs-1)*(a+b+j+k)/4 := by
  unfold score cell first mass
  induction xs with
  | nil => simp only [avg]; grind
  | cons i is ih =>
    simp only [avg]
    rw [ih]
    grind

/-- Paired comparisons of arbitrary finite mixtures having equal mean
    height. This includes every pair with the same full mean triple. -/
def stable (g e : R) (Y C : R → R) :=
  ∀ xs ys, allowed xs → allowed ys → first xs=first ys →
    tv (g*first xs) (avg Y xs) (avg C xs) (avg Y ys) (avg C ys) e

theorem witness {g D e : R} (cap : 2*D ≤ g) (gap : g-2*D ≤ 2*e) (a : R) :
    stable g e (post a) (fun z => corr g D a (z*z)) := by
  intro xs ys hx hy eq
  have u := range xs hx.2
  have v := range ys hy.2
  have t := combined g D a xs
  have w := combined g D a ys
  have q := hx.1
  have r := hy.1
  have p := mul_nonneg (show 0 ≤ g-2*D by grind) (show 0 ≤ 1+second xs-second ys by grind)
  have n := mul_nonneg (show 0 ≤ g-2*D by grind) (show 0 ≤ 1+second ys-second xs by grind)
  rw [tvRule,t.2.1,t.2.2,w.2.1,w.2.2,eq,q,r]
  unfold within
  grind

def feasible (g d e r : R) :=
  ∃ Y C : R → R, stable g e Y C ∧ ∀ z, bias z →
    law (g*z) (Y z) (C z) ∧ within (Y z) z (2*r) ∧ tv (g*z) (Y z) (C z) z (g*(z*z)) d

def opposite (z : R) : List (R × R) := [(1/2,z),(1/2,-z)]

theorem fair {z : R} (p : bias z) (f : R → R) :
    allowed (opposite z) ∧ first (opposite z)=0 ∧ avg f (opposite z)=(f z+f (-z))/2 := by
  refine ⟨⟨?_,?_⟩,?_,?_⟩
  · simp only [mass,opposite,avg]; grind
  · intro i hi
    simp only [opposite,List.mem_cons,List.not_mem_nil,or_false] at hi
    rcases hi with rfl | rfl <;> simp only <;> unfold bias at * <;> grind
  · simp only [first,opposite,avg]; grind
  · simp only [opposite,avg]; grind

theorem lower {g d e r : R} (ok : feasible g d e r) :
    g/2-e ≤ 2*d ∧ g/2-e ≤ d+r := by
  obtain ⟨Y,C,all,each⟩ := ok
  have p : bias (1:R) := by unfold bias; grind
  have n : bias (-1:R) := by unfold bias; grind
  have z : bias (0:R) := by unfold bias; grind
  have h := each 1 p
  have k := each (-1) n
  have l := each 0 z
  rw [Semiring.mul_one,Semiring.mul_one,Semiring.mul_one] at h
  rw [show g*(-1) = -g by grind,show (-1:R)*(-1)=1 by grind,Semiring.mul_one] at k
  rw [Semiring.mul_zero,Semiring.mul_zero,Semiring.mul_zero] at l
  obtain ⟨ph,pz,py⟩ := fair p Y
  obtain ⟨zh,zz,zy⟩ := fair z Y
  have match0 := all _ _ ph zh (pz.trans zz.symm)
  rw [pz,Semiring.mul_zero,py,zy,(fair p C).2.2,(fair z C).2.2,AddCommGroup.neg_zero] at match0
  exact necessary h.1 k.1 h.2.2 k.2.2 l.2.2 l.2.2 h.2.1 k.2.1 match0

theorem budget {g d e r : R} (strength : unit g) (nd : 0 ≤ d) (ne : 0 ≤ e) (nr : 0 ≤ r)
    (b₁ : g/2-e ≤ 2*d) (b₂ : g/2-e ≤ d+r) :
    ∃ D a, 2*D ≤ g ∧ g-2*D ≤ 2*e ∧ 0 ≤ a ∧ 2*a ≤ D ∧ a ≤ r ∧ D-a ≤ d := by
  unfold unit at strength
  by_cases h : g/2 ≤ e
  · exact ⟨0,0,by grind⟩
  · by_cases a : r ≤ (g/2-e)/2
    · exact ⟨g/2-e,r,by grind⟩
    · exact ⟨g/2-e,(g/2-e)/2,by grind⟩

theorem minimax {g d e r : R} (strength : unit g) (nd : 0 ≤ d) (ne : 0 ≤ e) (nr : 0 ≤ r) :
    feasible g d e r ↔ g/2-e ≤ 2*d ∧ g/2-e ≤ d+r := by
  constructor
  · exact lower
  · rintro ⟨b₁,b₂⟩
    obtain ⟨D,a,cap,gap,lo,hi,marg,joint⟩ := budget strength nd ne nr b₁ b₂
    refine ⟨post a,fun z => corr g D a (z*z),witness cap gap a,?_⟩
    intro z h
    refine ⟨positive strength h cap lo hi,?_⟩
    have k := errors (g := g) h lo hi
    rw [tvRule] at k ⊢
    unfold within at *
    grind

theorem exactCosts {d : R} (nd : 0 ≤ d) :
    (feasible 1 d 0 0 ↔ 1/2 ≤ d) ∧ (feasible 1 d 0 (1/4) ↔ 1/4 ≤ d) := by
  have s : unit (1:R) := by unfold unit; grind
  have z : (0:R) ≤ 0 := by grind
  rw [minimax s nd z z,minimax s nd z (by grind)]
  grind

/-- Correlating the second sign can keep both marginal means.
    At unit first strength this is exact sign reuse. -/
theorem reused {g z : R} (strength : unit g) (h : bias z) :
    law (g*z) z g ∧ cell z z 1=(1+z)/2 ∧ cell z (-z) (-1)=0 ∧
    cell (-z) z (-1)=0 ∧ cell (-z) (-z) 1=(1-z)/2 := by
  have s := strength.1
  have valid := positive strength h (D := g/2) (a := 0) (by grind) (by grind) (by grind)
  have p : post 0 z=z := by unfold post; grind
  have q : corr g (g/2) 0 (z*z)=g := by unfold corr; grind
  rw [p,q] at valid
  refine ⟨valid,?_⟩
  unfold cell
  grind

def leak (g q : R) := g*(1-q*(1-q)/2)

theorem legalLeak {g z : R} (strength : unit g) (h : bias z) :
    law (g*z) z (leak g (z*z)) := by
  have s := strength.1
  have u := powerBound h
  have q := mul_nonneg s u.1
  have b := mul_le_mul_of_nonneg_left u.2 s
  let D := (g-g*(z*z)/2)/2
  have v := positive strength h (D := D) (a := 0)
    (by unfold D; grind) (by grind) (by unfold D; grind)
  have p : post 0 z=z := by unfold post; grind
  have k : corr g D 0 (z*z)=leak g (z*z) := by unfold corr D leak; grind
  rw [p,k] at v
  exact v

theorem twoTestsMiss {g : R} (p : 0 ≤ g) (d : R) :
    leak g 0=leak g 1 ∧ leak g (9/25)=leak g (16/25) ∧
    (tv 0 0 (leak g 0) 0 (leak g (1/2)) d ↔ g/16 ≤ d) := by
  rw [tvRule]
  unfold within leak
  grind

#check unit
#print axioms unit
#check bias
#print axioms bias
#check within
#print axioms within
#check cell
#print axioms cell
#check law
#print axioms law
#check score
#print axioms score
#check tv
#print axioms tv
#check probabilities
#print axioms probabilities
#check complete
#print axioms complete
#check segment
#print axioms segment
#check corner
#print axioms corner
#check oneSide
#print axioms oneSide
#check tvRule
#print axioms tvRule
#check powerBound
#print axioms powerBound
#check product
#print axioms product
#check antipodal
#print axioms antipodal
#check separation
#print axioms separation
#check benchmarks
#print axioms benchmarks
#check necessary
#print axioms necessary
#check post
#print axioms post
#check corr
#print axioms corr
#check cells
#print axioms cells
#check positive
#print axioms positive
#check errors
#print axioms errors
#check avg
#print axioms avg
#check mass
#print axioms mass
#check first
#print axioms first
#check second
#print axioms second
#check allowed
#print axioms allowed
#check range
#print axioms range
#check combined
#print axioms combined
#check pooling
#print axioms pooling
#check stable
#print axioms stable
#check witness
#print axioms witness
#check feasible
#print axioms feasible
#check opposite
#print axioms opposite
#check fair
#print axioms fair
#check lower
#print axioms lower
#check budget
#print axioms budget
#check minimax
#print axioms minimax
#check exactCosts
#print axioms exactCosts
#check reused
#print axioms reused
#check leak
#print axioms leak
#check legalLeak
#print axioms legalLeak
#check twoTestsMiss
#print axioms twoTestsMiss

end RetainedReads
