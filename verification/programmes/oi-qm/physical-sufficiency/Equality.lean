import SharpnessIff

/-!
# The averaged score at fixed sharpness

B,S,X,C are raw successes. The two nonnegative components of a Peak
are scaled excesses for S and X at the upper endpoint. At the lower
endpoint both components have their signs reversed.
-/
namespace Sequential
namespace Equality
open Std Lean.Grind
variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def PairData (B C Q : K) := ∃ S X, Measured K B S X Q ∧ 2*C=S+X

/-- The two cases of the boundary. The first applies up to and including
the threshold. The second has an active crossed-score bound. -/
def Peak (B Q u v : K) :=
  0 ≤ u ∧ 0 ≤ v ∧
  ((2*squared B ≤ Q ∧ u=v ∧ 2*(v*v)+Q=4) ∨
   (Q < 2*squared B ∧ u*u=2-Q+squared B ∧ v*v=2-squared B))

theorem peakExists (rt : Roots K) (iv : Inverses K) {B Q : K}
    (lo : squared B ≤ Q) (hi : Q ≤ 2) : ∃ u v, Peak B Q u v := by
  by_cases low : 2*squared B ≤ Q
  · obtain ⟨p,_,_⟩ := baseExists rt iv
    obtain ⟨v,nv,vv⟩ := rt _ (nnMul p.hn (show 0 ≤ 4-Q by grind))
    have := half p (4-Q)
    exact ⟨v,v,nv,nv,.inl ⟨low,rfl,by grind⟩⟩
  have nn : 0 ≤ squared B := sq _
  obtain ⟨u,nu,uu⟩ := rt (2-Q+squared B) (by grind)
  obtain ⟨v,nv,vv⟩ := rt (2-squared B) (by grind)
  exact ⟨u,v,nu,nv,.inr ⟨by grind,uu,vv⟩⟩

theorem peakFacts {B Q u v : K} (lo : squared B ≤ Q) (hi : Q ≤ 2)
    (h : Peak B Q u v) :
    0 < u ∧ v ≤ u ∧ squared B+v*v ≤ 2 ∧ u*u ≤ 2 ∧ u*u+v*v+Q=4 ∧
    (u=v ∨ squared B+v*v=2) := by
  have nn : 0 ≤ squared B := sq _
  obtain ⟨nu,nv,d⟩ := h
  have vv : v*v ≤ u*u := by
    rcases d with ⟨_,e,_⟩|d
    · rw [e]; grind
    · grind
  have vu := reflect nu vv
  have sum : u*u+v*v+Q=4 := by
    rcases d with ⟨_,e,_⟩|d
    · rw [e]; grind
    · grind
  have positive : 0 < u := by
    by_cases pos : 0 < u
    · exact pos
    have z : u=0 := by grind
    rw [z] at vv sum
    grind
  exact ⟨positive,vu,by grind,by grind,sum,by grind⟩

theorem zeroSquare {a : K} (h : a*a ≤ 0) : a=0 := by
  have l := reflect (a:=a) (b:=0) (by grind) (by grind)
  have r := reflect (a:=-a) (b:=0) (by grind) (by grind)
  grind

/-- Supporting line at the candidate point. The squared distance
remainder also identifies the individual scores in the equality case. -/
theorem support {B Q u v s x : K} (lo : squared B ≤ Q) (hi : Q ≤ 2)
    (h : Peak B Q u v) (cross : squared B+x*x ≤ 2) (disk : s*s+x*x+Q ≤ 4) :
    s+x ≤ u+v ∧ (s+x=u+v → s=u ∧ x=v) := by
  obtain ⟨up,vu,_,_,sum,bound⟩ := peakFacts lo hi h
  have gap : 0 ≤ (u-v)*(v-x) := by
    rcases bound with e|e
    · rw [e]; grind
    have xv := reflect h.2.1 (a:=x) (by grind)
    exact nnMul (by grind) (by grind)
  have a := sq (s-u)
  have b := sq (x-v)
  constructor
  · by_cases pos : 0 < s+x-(u+v)
    · have := OrderedRing.mul_pos up pos
      grind
    grind
  intro e
  have z : u*(s+x-(u+v))=0 := by rw [e]; grind
  have i := zeroSquare (a:=s-u) (by grind)
  have j := zeroSquare (a:=x-v) (by grind)
  grind

theorem signedSupport (rt : Roots K) (iv : Inverses K) {B S X Q u v t : K}
    (m : Measured K B S X Q) (pk : Peak B Q u v) (sg : t*t=1) :
    t*(4*S-2)+t*(4*X-2) ≤ u+v ∧
    (t*(4*S-2)+t*(4*X-2)=u+v → t*(4*S-2)=u ∧ t*(4*X-2)=v) := by
  obtain ⟨cross,_,lo,hi,disk⟩ := sharpness rt iv m
  have e (w : K) : t*(4*w-2)*(t*(4*w-2))=squared w := by
    have i : t*t*squared w=squared w := by rw [sg]; grind
    unfold squared at i ⊢
    grind
  apply support lo hi pk
  · rw [e]; exact cross
  · rw [e,e]; exact disk

theorem endpoint (rt : Roots K) (iv : Inverses K) {B S X Q u v t : K}
    (lo : squared B ≤ Q) (hi : Q ≤ 2) (pk : Peak B Q u v) (sg : t*t=1)
    (hs : 4*S-2=t*u) (hx : 4*X-2=t*v) : Measured K B S X Q := by
  obtain ⟨_,_,cross,ss,disk,_⟩ := peakFacts lo hi pk
  have i (a : K) : t*t*(a*a)=a*a := by rw [sg]; grind
  have a := i u
  have b := i v
  rw [sharpnessIff rt iv]
  have s : squared S=u*u := by unfold squared; rw [hs]; grind
  have x : squared X=v*v := by unfold squared; rw [hx]; grind
  rw [s,x]
  grind

theorem pairIffPeak (rt : Roots K) (iv : Inverses K) {B C Q u v : K}
    (pk : Peak B Q u v) : PairData B C Q ↔
    squared B ≤ Q ∧ Q ≤ 2 ∧ 4-u-v ≤ 8*C ∧ 8*C ≤ 4+u+v := by
  constructor
  · rintro ⟨S,X,h,hc⟩
    obtain ⟨lo,hi,_⟩ := measuredBound rt iv h
    have a := (signedSupport rt iv h pk (t:=1) (by grind)).1
    have b := (signedSupport rt iv h pk (t:=-1) (by grind)).1
    exact ⟨lo,hi,by grind,by grind⟩
  rintro ⟨lo,hi,l,h⟩
  obtain ⟨_,r,_⟩ := baseExists rt iv
  let s := r.q*(2+u)
  let x := r.q*(2+v)
  have a : 4*s-2=u := by
    have e : 4*r.q*(2+u)=2+u := by rw [r.hq]; grind
    unfold s
    grind
  have b : 4*x-2=v := by
    have e : 4*r.q*(2+v)=2+v := by rw [r.hq]; grind
    unfold x
    grind
  have upper := endpoint rt iv lo hi pk (S:=s) (X:=x) (t:=1) (by grind) (by grind) (by grind)
  have lower := endpoint rt iv lo hi pk (S:=1-s) (X:=1-x) (t:=-1) (by grind) (by grind) (by grind)
  obtain ⟨f,g,nf,ng,fg,w⟩ := segment iv (a:=1-s+(1-x)) (b:=s+x) (x:=2*C) (by grind) (by grind)
  have m := Measured.mix f g nf ng fg lower upper
  rw [Converse.stationary fg B,Converse.stationary fg Q] at m
  exact ⟨_,_,m,by grind⟩

/-- Unconditional projection, with the radical definitions in Peak. -/
theorem pairIff (rt : Roots K) (iv : Inverses K) (B C Q : K) :
    PairData B C Q ↔ squared B ≤ Q ∧ Q ≤ 2 ∧
    ∃ u v, Peak B Q u v ∧ 4-u-v ≤ 8*C ∧ 8*C ≤ 4+u+v := by
  constructor
  · intro h
    obtain ⟨S,X,m,hc⟩ := h
    obtain ⟨lo,hi,_⟩ := measuredBound rt iv m
    obtain ⟨u,v,pk⟩ := peakExists rt iv lo hi
    exact ⟨lo,hi,u,v,pk,((pairIffPeak rt iv pk).1 ⟨S,X,m,hc⟩).2.2⟩
  rintro ⟨lo,hi,u,v,pk,w⟩
  exact (pairIffPeak rt iv pk).2 ⟨lo,hi,w⟩

theorem endpointIff (rt : Roots K) (iv : Inverses K) {B S X C Q u v t : K}
    (pk : Peak B Q u v) (hc : 2*C=S+X) (sg : t*t=1) (edge : t*(8*C-4)=u+v) :
    Measured K B S X Q ↔
      squared B ≤ Q ∧ Q ≤ 2 ∧ 4*S-2=t*u ∧ 4*X-2=t*v := by
  constructor
  · intro m
    have ee : 8*C-4=4*S-2+(4*X-2) := by grind
    rw [ee] at edge
    obtain ⟨l,h⟩ := (signedSupport rt iv m pk sg).2 (by grind)
    have id (z : K) : t*(t*z)=z := by
      have a : t*t*z=z := by rw [sg]; grind
      grind
    obtain ⟨lo,hi,_⟩ := measuredBound rt iv m
    exact ⟨lo,hi,by rw [← l,id],by rw [← h,id]⟩
  rintro ⟨lo,hi,s,x⟩
  exact endpoint rt iv lo hi pk sg s x

/-- The sharp Q-only ceiling holds with equality precisely for these
matched and crossed scores and these first scores. -/
theorem ceilingIff (rt : Roots K) (iv : Inverses K) {B S X Q C : K}
    (hc : 2*C=S+X) (eq : 2*squared C+Q=4) :
    Measured K B S X Q ↔ S=C ∧ X=C ∧ 2*squared B ≤ Q ∧ Q ≤ 2 := by
  constructor
  · intro m
    obtain ⟨cross,_,_,hi,disk⟩ := sharpness rt iv m
    have d : 2*squared C+2*((2*S-2*X)*(2*S-2*X))=squared S+squared X := by
      unfold squared
      rw [show 4*C-2=2*(S+X)-2 by grind]
      grind
    have z := zeroSquare (a:=2*S-2*X) (by grind)
    have e : X=C := by grind
    rw [e] at cross
    exact ⟨by grind,e,by grind,hi⟩
  rintro ⟨rfl,rfl,lo,hi⟩
  rw [sharpnessIff rt iv]
  have nn : 0 ≤ squared B := sq _
  grind

theorem plateauIff (rt : Roots K) (iv : Inverses K) {B C Q : K}
    (eq : 2*squared C+Q=4) :
    PairData B C Q ↔ 2*squared B ≤ Q ∧ Q ≤ 2 := by
  constructor
  · rintro ⟨S,X,h,hc⟩
    exact ((ceilingIff rt iv hc eq).1 h).2.2
  intro h
  have hc : 2*C=C+C := by grind
  exact ⟨C,C,(ceilingIff rt iv hc eq).2 ⟨rfl,rfl,h⟩,hc⟩

/-- Both signs of the optimal second excess exist for every allowed Q.
At either extreme the entire interval of first scores is identified. -/
theorem bestSecond (rt : Roots K) (iv : Inverses K) {Q : K} (nz : 0 ≤ Q) (hi : Q ≤ 2) :
    ∃ C, 0 ≤ 4*C-2 ∧ 2*squared C+Q=4 ∧
      (∀ b c, PairData b c Q → 1-C ≤ c ∧ c ≤ C) ∧
      (∀ b, PairData b C Q ↔ 2*squared b ≤ Q) ∧
      (∀ b, PairData b (1-C) Q ↔ 2*squared b ≤ Q) ∧ (∃ b, PairData b C Q ∧ PairData b (1-C) Q) := by
  obtain ⟨p,r,_⟩ := baseExists rt iv
  obtain ⟨v,nv,vv⟩ := rt _ (nnMul p.hn (show 0 ≤ 4-Q by grind))
  let C := r.q*(2+v)
  have raw : 4*C-2=v := by
    have e : 4*r.q*(2+v)=2+v := by rw [r.hq]; grind
    unfold C
    grind
  have eq : 2*squared C+Q=4 := by
    have := half p (4-Q)
    unfold squared
    rw [raw]
    grind
  have eq' : 2*squared (1-C)+Q=4 := by unfold squared at eq ⊢; grind
  have h (b : K) : PairData b C Q ↔ 2*squared b ≤ Q := by rw [plateauIff rt iv eq]; grind
  have l (b : K) : PairData b (1-C) Q ↔ 2*squared b ≤ Q := by rw [plateauIff rt iv eq']; grind
  have n : 0 ≤ 4*C-2 := by grind
  have center : 2*squared p.h ≤ Q := by
    have z : 4*p.h-2=0 := by have := p.two; grind
    unfold squared
    rw [z]; grind
  refine ⟨C,n,eq,?_,h,l,p.h,(h p.h).2 center,(l p.h).2 center⟩
  rintro b c ⟨S,X,m,hc⟩
  have e := secondCeiling rt iv m hc
  have a : squared c ≤ squared C := by grind
  exact centerBounds n a

/-- A node on a path whose selected branches all have positive weight.
Siblings may have zero weight. The relation includes its starting node,
so a claim about every such node applies to each positive leaf. -/
inductive Present (b s x q : K) : K → K → K → K → Prop
  | start (m : Measured K b s x q) : Present b s x q b s x q
  | left {B S X Q r t y z : K} (a c : K) (ha : 0 < a) (hc : 0 ≤ c) (sum : a+c=1)
    (path : Present b s x q B S X Q) (rest : Measured K r t y z) :
    Present b s x q (a*B+c*r) (a*S+c*t) (a*X+c*y) (a*Q+c*z)

theorem Present.right {b s x q B S X Q r t y z : K}
    (a c : K) (ha : 0 ≤ a) (hc : 0 < c) (sum : a+c=1)
    (rest : Measured K r t y z) (path : Present b s x q B S X Q) :
    Present b s x q (a*r+c*B) (a*t+c*S) (a*y+c*X) (a*z+c*Q) := by
  have e (u v : K) : a*u+c*v=c*v+a*u := by grind
  rw [e,e,e,e]
  exact Present.left c a hc ha (by grind) path rest

theorem Present.measured {b s x q B S X Q : K} (path : Present b s x q B S X Q) :
    Measured K b s x q ∧ Measured K B S X Q := by
  induction path with
  | start h => exact ⟨h,h⟩
  | left a c ha hc sum _ rest ih =>
    exact ⟨ih.1,Measured.mix a c (by grind) hc sum ih.2 rest⟩

theorem Present.vanish {b s x q B S X Q : K} (path : Present b s x q B S X Q)
    (F : K → K → K → K → K)
    (nn : ∀ i j k l, Measured K i j k l → 0 ≤ F i j k l)
    (aff : ∀ a c i j k l r t y z, a+c=1 →
      F (a*i+c*r) (a*j+c*t) (a*k+c*y) (a*l+c*z) = a*F i j k l+c*F r t y z)
    (zero : F B S X Q=0) : F b s x q=0 := by
  induction path with
  | start h => exact zero
  | @left B S X Q r t y z a c ha hc sum path rest ih =>
    apply ih
    rw [aff _ _ _ _ _ _ _ _ _ _ sum] at zero
    have u := nn B S X Q path.measured.2
    have v := nnMul hc (nn r t y z rest)
    by_cases pos : 0 < F B S X Q
    · have := OrderedRing.mul_pos ha pos
      grind
    grind

/-- Saturating the aggregate energy forces every positive node to
have the root's S, X and Q. No statement about its two separate
lengths is needed. -/
theorem Present.energy (rt : Roots K) (iv : Inverses K) {b s x q B S X Q : K}
    (path : Present b s x q B S X Q) (full : squared S+squared X+Q=4) :
    s=S ∧ x=X ∧ q=Q := by
  let F := fun (_ j k l : K) => 4-squared j-squared k-l+
    (4*j-4*S)*(4*j-4*S)+(4*k-4*X)*(4*k-4*X)
  have zz : F b s x q=0 := by
    apply path.vanish
    · intro i j k l m
      have := (measuredBound rt iv m).2.2
      have := sq (4*j-4*S)
      have := sq (4*k-4*X)
      unfold F
      grind
    · intro a c i j k l r t y z one
      rw [show c=1-a by grind]
      unfold F squared
      grind
    · unfold F
      grind
  have bd := (measuredBound rt iv path.measured.1).2.2
  have a := sq (4*s-4*S)
  have c := sq (4*x-4*X)
  unfold F at zz
  have l := zeroSquare (a:=4*s-4*S) (by grind)
  have h := zeroSquare (a:=4*x-4*X) (by grind)
  have e : s=S := by grind
  have f : x=X := by grind
  refine ⟨e,f,?_⟩
  rw [e,f] at zz
  grind

theorem Present.crossed (rt : Roots K) (iv : Inverses K) {b s x q B S X Q : K}
    (path : Present b s x q B S X Q) (full : squared B+squared X=2) :
    b=B ∧ x=X := by
  let F := fun (i _ k _ : K) => 2-squared i-squared k+
    (4*i-4*B)*(4*i-4*B)+(4*k-4*X)*(4*k-4*X)
  have zz : F b s x q=0 := by
    apply path.vanish
    · intro i j k l m
      have := (sharpness rt iv m).1
      have := sq (4*i-4*B)
      have := sq (4*k-4*X)
      unfold F
      grind
    · intro a c i j k l r t y z one
      rw [show c=1-a by grind]
      unfold F squared
      grind
    · unfold F
      grind
  have bd := (sharpness rt iv path.measured.1).1
  have a := sq (4*b-4*B)
  have c := sq (4*x-4*X)
  unfold F at zz
  have l := zeroSquare (a:=4*b-4*B) (by grind)
  have h := zeroSquare (a:=4*x-4*X) (by grind)
  grind

theorem Present.ceiling (rt : Roots K) (iv : Inverses K) {b s x q B S X Q C : K}
    (path : Present b s x q B S X Q) (hc : 2*C=S+X) (eq : 2*squared C+Q=4) :
    s=C ∧ x=C ∧ q=Q ∧ 2*squared b ≤ Q ∧ (2*squared B=Q → b=B) := by
  obtain ⟨ms,mm⟩ := path.measured
  obtain ⟨l,h,_,_⟩ := (ceilingIff rt iv hc eq).1 mm
  have e : squared S+squared X+Q=4 := by rw [l,h]; grind
  obtain ⟨a,d,f⟩ := path.energy rt iv e
  have g := (sharpness rt iv ms).1
  rw [d,h] at g
  refine ⟨a.trans l,d.trans h,f,by grind,?_⟩
  intro full
  exact (path.crossed rt iv (by rw [h]; grind)).1

/-- On the upper and lower curves at fixed B,Q, the first score is
also forced at every positive node once the crossed bound is active. -/
theorem Present.endpoint (rt : Roots K) (iv : Inverses K)
    {b s x q B S X Q C u v t : K}
    (path : Present b s x q B S X Q) (pk : Peak B Q u v)
    (hc : 2*C=S+X) (sg : t*t=1) (edge : t*(8*C-4)=u+v) :
    s=S ∧ x=X ∧ q=Q ∧ (Q ≤ 2*squared B → b=B) ∧
    (2*squared B ≤ Q → 2*squared b ≤ Q) := by
  obtain ⟨ms,mm⟩ := path.measured
  obtain ⟨lo,hi,sa,xa⟩ := (endpointIff rt iv pk hc sg edge).1 mm
  have scaleSq (w y : K) (e : 4*w-2=t*y) : squared w=y*y := by
    have i : t*t*(y*y)=y*y := by rw [sg]; grind
    unfold squared
    rw [e]
    grind
  have ss := scaleSq S u sa
  have xx := scaleSq X v xa
  have disk := (peakFacts lo hi pk).2.2.2.2.1
  obtain ⟨a,d,f⟩ := path.energy rt iv (by grind)
  have g := (sharpness rt iv ms).1
  rw [d,xx] at g
  have cases := pk.2.2
  refine ⟨a,d,f,?_,?_⟩
  · intro high
    apply (path.crossed rt iv _).1
    grind
  · intro low
    grind

theorem inside (iv : Inverses K) {b r B S X Q : K}
    (hb : Measured K b S X Q) (hr : Measured K r S X Q)
    (order : (b ≤ B ∧ B < r) ∨ (r < B ∧ B ≤ b)) :
    Present b S X Q B S X Q := by
  rcases order with ⟨lo,hi⟩|⟨lo,hi⟩
  · obtain ⟨a,c,ha,hc,tot,e⟩ := segment iv lo (Preorder.le_of_lt hi)
    have p : 0 < a := by
      by_cases pos : 0 < a
      · exact pos
      have u : a=0 := by grind
      have v : c=1 := by grind
      rw [u,v] at e
      grind
    have h := Present.left a c p hc tot (Present.start hb) hr
    rwa [e,Converse.stationary tot,Converse.stationary tot,Converse.stationary tot] at h
  · obtain ⟨a,c,ha,hc,tot,e⟩ := segment iv (Preorder.le_of_lt lo) hi
    have p : 0 < c := by
      by_cases pos : 0 < c
      · exact pos
      have v : c=0 := by grind
      have u : a=1 := by grind
      rw [u,v] at e
      grind
    have h := Present.right a c ha p tot hr (Present.start hb)
    rwa [e,Converse.stationary tot,Converse.stationary tot,Converse.stationary tot] at h

/-- Exact positive-component possibilities on the Q-only ceiling.
Present allows a component to be a subtree. The reverse implication
constructs such a decomposition and does not prescribe a single trial
for every possible component. -/
theorem presentIff (rt : Roots K) (iv : Inverses K) {b s x q B C Q : K}
    (m : PairData B C Q) (eq : 2*squared C+Q=4) :
    Present b s x q B C C Q ↔
    s=C ∧ x=C ∧ q=Q ∧ 2*squared b ≤ Q ∧ (2*squared B=Q → b=B) := by
  have hc : 2*C=C+C := by grind
  constructor
  · intro path
    exact path.ceiling rt iv hc eq
  rintro ⟨e,f,g,small,tip⟩
  rw [e,f,g]
  obtain ⟨lo,hi⟩ := (plateauIff rt iv eq).1 m
  have realize (z : K) (h : 2*squared z ≤ Q) : Measured K z C C Q :=
    (ceilingIff rt iv hc eq).2 ⟨rfl,rfl,h,hi⟩
  have hb := realize b small
  by_cases same : 2*squared B=Q
  · rw [← tip same]
    exact Present.start hb
  obtain ⟨p,r,_⟩ := baseExists rt iv
  have nn : 0 ≤ Q := by have h : 0 ≤ squared B := sq _; grind
  obtain ⟨a,na,aa⟩ := rt _ (nnMul p.hn nn)
  let z := r.q*(2+a)
  have sign : 4*z-2=a := by
    have i : 4*r.q*(2+a)=2+a := by rw [r.hq]; grind
    unfold z; grind
  have high : 2*squared z=Q := by
    have i := half p Q
    unfold squared
    rw [sign]; grind
  have low : 2*squared (1-z)=Q := by unfold squared at high ⊢; grind
  have sqle : squared B ≤ squared z := by grind
  obtain ⟨l,h⟩ := centerBounds (x:=B) (y:=z) (by grind) sqle
  have ll : 1-z < B := by
    by_cases ok : 1-z < B
    · exact ok
    rw [show 1-z=B by grind] at low
    grind
  have hh : B < z := by
    by_cases ok : B < z
    · exact ok
    rw [show z=B by grind] at high
    grind
  by_cases left : b ≤ B
  · exact inside iv hb (realize z (by grind)) (.inl ⟨left,hh⟩)
  exact inside iv hb (realize (1-z) (by grind)) (.inr ⟨ll,by grind⟩)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem normalized (r : Setup K) (z : K) :
    2*(r.d*(4*z-2)*(r.d*(4*z-2))) = squared z := by
  have i : 2*(r.d*r.d)*squared z=squared z := by rw [r.hd]; grind
  unfold squared at i ⊢
  grind

/-- Simultaneous saturation of the energy and crossed constraints is
obtainable with a single gate pair at each setting and no common seed. -/
theorem oneTrial (rt : Roots K) (iv : Inverses K) (p : Half K) (r : Setup K)
    {B S X Q : K} (m : Measured K B S X Q)
    (full : squared S+squared X+Q=4) (tight : squared B+squared X=2) :
    Converse.Fixed p r Q 0 B S X := by
  obtain ⟨_,ss,_,hi,_⟩ := sharpness rt iv m
  have bb := normalized r B
  have aa := normalized r S
  have cc := normalized r X
  obtain ⟨t,_,tt⟩ := rt (1-r.d*(4*S-2)*(r.d*(4*S-2))) (by grind)
  have k := Converse.allCorners rt iv p r (r.d*(4*B-2)) t (r.d*(4*S-2)) (r.d*(4*X-2))
    (by grind) (by grind) (by grind)
  have e : 2*(r.d*(4*B-2)*(r.d*(4*B-2))+t*t)=Q := by grind
  rwa [e,invert,invert,invert] at k

/-- Every energy-saturating score point has a depth-one realization. -/
theorem twoTrials (rt : Roots K) (iv : Inverses K) (p : Half K) (r : Setup K)
    {B S X Q : K} (m : Measured K B S X Q) (full : squared S+squared X+Q=4) :
    Converse.Fixed p r Q 1 B S X := by
  obtain ⟨cross,ss,_,hi,_⟩ := sharpness rt iv m
  have nn : 0 ≤ squared B := sq _
  have aa := normalized r S
  have cc := normalized r X
  obtain ⟨t,_,tt⟩ := rt (1-r.d*(4*S-2)*(r.d*(4*S-2))) (by grind)
  obtain ⟨b,nb,bb⟩ := rt (1-r.d*(4*X-2)*(r.d*(4*X-2))) (by grind)
  have corner (z : K) (zz : z*z=b*b) : Converse.Fixed p r Q 0 (rate r z) S X := by
    have k := Converse.allCorners rt iv p r z t (r.d*(4*S-2)) (r.d*(4*X-2))
      (by grind) (by grind) (by grind)
    have e : 2*(z*z+t*t)=Q := by grind
    rwa [e,invert,invert] at k
  obtain ⟨a,c,na,nc,total,w⟩ := Converse.boxWeights iv r nb (w:=B) (by grind)
  have h := Converse.Fixed.mix a c na nc total (corner (-b) (by grind)) (corner b rfl)
  rwa [w,Converse.stationary total,Converse.stationary total] at h

theorem strictBySquare {a b : K} (nb : 0 ≤ b) (h : a*a < b*b) : a < b := by
  have e := reflect nb (a:=a) (by grind)
  by_cases yes : a < b
  · exact yes
  rw [show a=b by grind] at h
  grind

/-- The proposed bound (B4) is 4*C-2 ≤ d*(1+q), where 2*d²=1 and
q²=1-η². Every positive length has a strict violation on the plateau. -/
theorem aboveB4 (rt : Roots K) (iv : Inverses K) (p : Half K) (r : Setup K)
    {η q B : K} (pos : 0 < η) (nq : 0 ≤ q) (unit : η*η+q*q=1)
    (first : squared B ≤ η*η) :
    ∃ C, 2*squared C+2*(η*η)=4 ∧ r.d*(1+q)<4*C-2 ∧
      Measured K B C C (2*(η*η)) ∧ Converse.Fixed p r (2*(η*η)) 1 B C C := by
  have e := OrderedRing.mul_pos pos pos
  have d := nnMul nq nq
  have hi : 2*(η*η) ≤ 2 := by grind
  obtain ⟨C,nc,eq,_,_,_,_⟩ := bestSecond rt iv (Q:=2*(η*η)) (by grind) hi
  have m : Measured K B C C (2*(η*η)) :=
    (ceilingIff rt iv (C:=C) (S:=C) (X:=C) (by grind) eq).2 ⟨rfl,rfl,by grind,hi⟩
  refine ⟨C,eq,?_,m,twoTrials rt iv p r m (by grind)⟩
  have lt := strictBySquare (a:=q) (b:=1) (by grind) (by grind)
  have g := OrderedRing.mul_pos (show 0 < 1-q by grind) (show 0 < 1-q by grind)
  have i : 2*(r.d*r.d)*((1+q)*(1+q))=(1+q)*(1+q) := by rw [r.hd]; grind
  unfold squared at eq
  apply strictBySquare nc
  grind

/-- A single trial strictly above (B4), with both successes above 3/4.
The common squared length is 3/4, q is the scalar half, and d is the
positive reciprocal square root of 2 in the setup. -/
theorem counterexample (rt : Roots K) (iv : Inverses K) :
    ∃ p : Half K, ∃ r : Setup K, ∃ η B S X C : K,
      0 < η ∧ 4*(η*η)=3 ∧ η*η+p.h*p.h=1 ∧
      Converse.Fixed p r (2*(η*η)) 0 B S X ∧ Measured K B S X (2*(η*η)) ∧
      2*C=S+X ∧ 4*squared B=5 ∧ 4*squared S=7 ∧ 4*squared X=3 ∧
      3 < 4*B ∧ 3 < 4*C ∧ r.d*(1+p.h) < 4*C-2 := by
  obtain ⟨p,r,_⟩ := baseExists rt iv
  let k := p.h*r.q
  have eight : 8*k=1 := by
    have e : (2*p.h)*(4*r.q)=1 := by rw [p.two,r.hq]; grind
    unfold k
    grind
  have hh : 4*(p.h*p.h)=1 := by
    have e : (2*p.h)*(2*p.h)=1 := by rw [p.two]; grind
    grind
  obtain ⟨η,nη,hη⟩ := rt (6*k) (by grind)
  obtain ⟨b,nb,bb⟩ := rt (5*k) (by grind)
  obtain ⟨a,na,aa⟩ := rt (7*k) (by grind)
  obtain ⟨c,nc,cc⟩ := rt (3*k) (by grind)
  obtain ⟨t,_,tt⟩ := rt k (by grind)
  have fixed := Converse.allCorners rt iv p r b t a c (by grind) (by grind) (by grind)
  rw [show 2*(b*b+t*t)=2*(η*η) by grind] at fixed
  let C := p.h*(rate r a+rate r c)
  have raw : 2*C=rate r a+rate r c := by
    have := half p (rate r a+rate r c)
    unfold C
    grind
  have sqRate (y : K) : squared (rate r y)=2*(y*y) := by
    have h : 2*(r.d*r.d)*(y*y)=y*y := by rw [r.hd]; grind
    unfold squared
    rw [scale]; grind
  have etaPos := strictBySquare (a:=0) nη (by grind)
  have b5 : 4*squared (rate r b)=5 := by rw [sqRate]; grind
  have a7 : 4*squared (rate r a)=7 := by rw [sqRate]; grind
  have c3 : 4*squared (rate r c)=3 := by rw [sqRate]; grind
  refine ⟨p,r,η,rate r b,rate r a,rate r c,C,etaPos,by grind,by grind,
    fixed,fixed.measured,raw,b5,a7,c3,?_,?_⟩
  · have e := nnMul r.pn nb
    have n : 0 ≤ 4*rate r b-2 := by rw [scale]; grind
    unfold squared at b5
    have i := strictBySquare (a:=1) n (by grind)
    grind
  have high : 9 < 10*a := strictBySquare (by grind) (by grind)
  have low : 3 < 5*c := strictBySquare (by grind) (by grind)
  have h : 2 < 3*r.d := strictBySquare (by have := r.pn; grind) (by have := r.hd; grind)
  have ac : 1+p.h < a+c := by have := p.two; grind
  have p1 : 1 < r.d*(1+p.h) := by have := half p r.d; grind
  have p2 := OrderedRing.mul_lt_mul_of_pos_left ac (show 0 < r.d by grind)
  have e : 4*C-2=r.d*(a+c) := by
    have := scale r a
    have := scale r c
    grind
  grind

end Equality
end Sequential

#print axioms Sequential.Equality.peakExists
#print axioms Sequential.Equality.pairIffPeak
#print axioms Sequential.Equality.pairIff
#print axioms Sequential.Equality.endpointIff
#print axioms Sequential.Equality.ceilingIff
#print axioms Sequential.Equality.plateauIff
#print axioms Sequential.Equality.bestSecond
#print axioms Sequential.Equality.Present.energy
#print axioms Sequential.Equality.Present.crossed
#print axioms Sequential.Equality.Present.ceiling
#print axioms Sequential.Equality.Present.endpoint
#print axioms Sequential.Equality.presentIff
#print axioms Sequential.Equality.oneTrial
#print axioms Sequential.Equality.twoTrials
#print axioms Sequential.Equality.aboveB4
#print axioms Sequential.Equality.counterexample
