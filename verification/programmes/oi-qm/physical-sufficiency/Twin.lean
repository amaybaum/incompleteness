import Std

/-!
# Endomorphisms of two disjoint squares under synchronous composition

A symbol is an arbitrary adjacency-preserving function on the eight
vertices. The coordinate description below is derived from that condition.
The lattice is the integer line. Time starts at zero.
-/
namespace Twin

structure Vertex where
  j : Bool
  b : Bool
  x : Bool
  deriving DecidableEq

def Adj (u v : Vertex) := u.j=v.j ∧ u.b ≠ v.b

def Preserves (f : Vertex → Vertex) := ∀ u v, Adj u v → Adj (f u) (f v)

structure Symbol where
  run : Vertex → Vertex
  valid : Preserves run

theorem symbolExt {f h : Symbol} (eq : ∀ u, f.run u=h.run u) : f=h := by
  cases f with | mk f hf =>
  cases h with | mk h hh =>
  have e : f=h := funext eq
  subst h
  rfl

def comp (f h : Symbol) : Symbol :=
  ⟨fun u => f.run (h.run u),fun u v e => f.valid _ _ (h.valid u v e)⟩

/-- Boolean exclusive or. -/
def add (a b : Bool) := if a then !b else b

def side (g r j b : Bool) := add (add b g) (r && j)

theorem opposite {a b : Bool} (h : a ≠ b) : a=(!b) := by
  cases a <;> cases b <;> first | rfl | exact (h rfl).elim

theorem sideDifferent (g r j : Bool) {b d : Bool} (h : b≠d) :
    side g r j b ≠ side g r j d := by
  rw [opposite h]
  cases g <;> cases r <;> cases j <;> cases d <;> decide

/-- The index function on the full vertex set is completely free. -/
structure Code where
  component : Bool → Bool
  g : Bool
  r : Bool
  index : Vertex → Bool

def realize (c : Code) (u : Vertex) : Vertex :=
  ⟨c.component u.j,side c.g c.r u.j u.b,c.index u⟩

theorem validRealize (c : Code) : Preserves (realize c) := by
  intro u v h
  simp only [Adj,realize]
  rw [h.1]
  exact ⟨rfl,sideDifferent _ _ _ h.2⟩

def encode (c : Code) : Symbol := ⟨realize c,validRealize c⟩

def base (j : Bool) : Vertex := ⟨j,false,false⟩

def twist (f : Vertex → Vertex) (j : Bool) := (f (base j)).b

def decode (f : Vertex → Vertex) : Code :=
  ⟨fun j => (f (base j)).j,twist f false,add (twist f false) (twist f true),
    fun u => (f u).x⟩

/-- Connectivity and the two-point side set force the component and
the side action to be independent of the incoming within-side index. -/
theorem forced {f : Vertex → Vertex} (h : Preserves f) (u : Vertex) :
    (f u).j = (f (base u.j)).j ∧ (f u).b=add u.b (twist f u.j) := by
  cases u with | mk j b x =>
  cases b with
  | false =>
    have a := h ⟨j,false,x⟩ ⟨j,true,false⟩ ⟨rfl,by change false ≠ true; decide⟩
    have d := h (base j) ⟨j,true,false⟩ ⟨rfl,by change false ≠ true; decide⟩
    exact ⟨a.1.trans d.1.symm,(opposite a.2).trans (opposite d.2).symm⟩
  | true =>
    have a := h ⟨j,true,x⟩ (base j) ⟨rfl,by change true ≠ false; decide⟩
    exact ⟨a.1,opposite a.2⟩

theorem phaseBits (a b j d : Bool) :
    add d (if j then b else a)=side a (add a b) j d := by
  cases a <;> cases b <;> cases j <;> cases d <;> rfl

theorem phaseTwist (f : Vertex → Vertex) (j b : Bool) :
    add b (twist f j) = side (decode f).g (decode f).r j b := by
  have e : twist f j=(if j then twist f true else twist f false) := by cases j <;> rfl
  rw [e]
  exact phaseBits _ _ _ _

theorem realizeDecode {f : Vertex → Vertex} (h : Preserves f) : realize (decode f)=f := by
  funext u
  obtain ⟨a,b⟩ := forced h u
  rw [phaseTwist] at b
  change Vertex.mk (f (base u.j)).j (side (decode f).g (decode f).r u.j u.b) (f u).x=f u
  rw [← a,← b]

theorem decodeRealize (c : Code) : decode (realize c)=c := by
  cases c with | mk component g r index =>
  cases g <;> cases r <;> rfl

theorem homIff (f : Vertex → Vertex) : Preserves f ↔ ∃ c : Code, realize c=f := by
  refine ⟨fun h => ⟨decode f,realizeDecode h⟩,?_⟩
  rintro ⟨c,rfl⟩
  exact validRealize c

theorem uniqueCode {a b : Code} (eq : realize a=realize b) : a=b := by
  have e := congrArg decode eq
  rwa [decodeRealize,decodeRealize] at e

def Symbol.g (f : Symbol) := (decode f.run).g
def Symbol.r (f : Symbol) := (decode f.run).r
def Symbol.component (f : Symbol) := (decode f.run).component

theorem coordinates (f : Symbol) (u : Vertex) :
    (f.run u).j=f.component u.j ∧ (f.run u).b=side f.g f.r u.j u.b := by
  obtain ⟨j,b⟩ := forced f.valid u
  exact ⟨j,b.trans (phaseTwist _ _ _)⟩

/-- The induced function on the four component-side pairs. -/
def view (u : Vertex) : Bool × Bool := (u.j,u.b)
def action (f : Symbol) (q : Bool × Bool) :=
  (f.component q.1,side f.g f.r q.1 q.2)

theorem projected (f : Symbol) (u : Vertex) :
    view (f.run u)=action f (view u) := by
  obtain ⟨j,b⟩ := coordinates f u
  exact Prod.ext j b

theorem actionComp (f h : Symbol) : action (comp f h)=action f ∘ action h := by
  funext q
  let u : Vertex := ⟨q.1,q.2,false⟩
  change action (comp f h) (view u)=action f (action h (view u))
  rw [← projected,← projected,← projected]
  rfl

theorem sameProjection (f h : Symbol) :
    action f=action h ↔ ∀ u, view (f.run u)=view (h.run u) := by
  constructor
  · intro same u
    rw [projected,projected,same]
  intro same
  funext q
  have eq := same ⟨q.1,q.2,false⟩
  rw [projected,projected] at eq
  exact eq

theorem sameBits (f h : Symbol) :
    action f=action h ↔ f.component=h.component ∧ f.g=h.g ∧ f.r=h.r := by
  constructor
  · intro same
    have agree := (sameProjection _ _).1 same
    have c : f.component=h.component :=
      funext fun j => congrArg Prod.fst (agree (base j))
    have t (j : Bool) : twist f.run j=twist h.run j :=
      congrArg Prod.snd (agree (base j))
    refine ⟨c,t false,?_⟩
    change add (twist f.run false) (twist f.run true)=_
    rw [t,t]
    rfl
  rintro ⟨c,g,r⟩
  funext q
  unfold action
  rw [c,g,r]

/-- An unoriented edge is specified by its component and one index
at each of its two output sides. -/
structure Edge where
  L : Bool
  s : Bool → Bool

def Edge.point (e : Edge) (b : Bool) : Vertex := ⟨e.L,b,e.s b⟩

theorem endpointsAdjacent (e : Edge) : Adj (e.point false) (e.point true) :=
  ⟨rfl,by change false ≠ true; decide⟩

/-- Equality of images, including attainment of both endpoints. -/
def Image (f : Symbol) (e : Edge) :=
  ∀ v, (∃ u, f.run u=v) ↔ ∃ b, e.point b=v

def Formed (f : Symbol) := ∃ e, Image f e

theorem hitsSide (f : Symbol) (b : Bool) : ∃ u, (f.run u).b=b := by
  let e : Edge := ⟨false,fun _ => false⟩
  have pair := (f.valid _ _ (endpointsAdjacent e)).2
  by_cases eq : (f.run (e.point false)).b=b
  · exact ⟨_,eq⟩
  exact ⟨e.point true,(opposite (Ne.symm pair)).trans (opposite (Ne.symm eq)).symm⟩

theorem imageIff (f : Symbol) (e : Edge) :
    Image f e ↔ ∀ u, f.run u=e.point (f.run u).b := by
  constructor
  · intro h u
    obtain ⟨b,hb⟩ := (h (f.run u)).1 ⟨u,rfl⟩
    rw [← hb]
    rfl
  intro h v
  constructor
  · rintro ⟨u,rfl⟩
    exact ⟨_,(h u).symm⟩
  rintro ⟨b,rfl⟩
  obtain ⟨u,hu⟩ := hitsSide f b
  exact ⟨u,(h u).trans (congrArg e.point hu)⟩

theorem uniqueEdge {f : Symbol} {e d : Edge} (a : Image f e) (b : Image f d) :
    e=d := by
  have same (z : Bool) : e.point z=d.point z := by
    obtain ⟨u,hu⟩ := hitsSide f z
    rw [← hu]
    exact ((imageIff _ _).1 a u).symm.trans ((imageIff _ _).1 b u)
  cases e with | mk l s =>
  cases d with | mk k t =>
  have j : l=k := congrArg Vertex.j (same false)
  have x : s=t := funext (fun z => congrArg Vertex.x (same z))
  rw [j,x]

def collapse (e : Edge) (g r : Bool) : Symbol :=
  encode ⟨fun _ => e.L,g,r,fun u => e.s (side g r u.j u.b)⟩

theorem collapseRun (e : Edge) (g r : Bool) (u : Vertex) :
    (collapse e g r).run u=e.point (side g r u.j u.b) := rfl

theorem collapseImage (e : Edge) (g r : Bool) : Image (collapse e g r) e :=
  (imageIff _ _).2 (fun _ => rfl)

theorem collapseBits (e : Edge) (g r : Bool) :
    (collapse e g r).g=g ∧ (collapse e g r).r=r := by
  simp [Symbol.g,Symbol.r,collapse,encode,decodeRealize]

theorem canonical {f : Symbol} {e : Edge} (h : Image f e) :
    f=collapse e f.g f.r := by
  apply symbolExt
  intro u
  rw [collapseRun,← (coordinates f u).2]
  exact (imageIff _ _).1 h u

theorem formedIff (f : Symbol) :
    Formed f ↔ ∃ (e : Edge) (g r : Bool), f=collapse e g r := by
  constructor
  · rintro ⟨e,h⟩
    exact ⟨e,_,_,canonical h⟩
  rintro ⟨e,g,r,rfl⟩
  exact ⟨e,collapseImage e g r⟩

theorem uniqueCollapse {e d : Edge} {g r h s : Bool}
    (eq : collapse e g r=collapse d h s) : e=d ∧ g=h ∧ r=s := by
  have a := collapseImage e g r
  have b := collapseBits e g r
  rw [eq] at a b
  have c := collapseBits d h s
  exact ⟨uniqueEdge a (collapseImage d h s),b.1.symm.trans c.1,b.2.symm.trans c.2⟩

/-- The existing edge survives every incoming endomorphism. -/
theorem keepsEdge {f : Symbol} {e : Edge} (hf : Image f e) (incoming : Symbol) :
    Image (comp f incoming) e :=
  (imageIff _ _).2 (fun u => (imageIff _ _).1 hf (incoming.run u))

def edgeOf (a b : Vertex) : Edge :=
  ⟨a.j,fun d => if d=a.b then a.x else b.x⟩

theorem firstPoint (a b : Vertex) : a=(edgeOf a b).point a.b := by
  simp [Edge.point,edgeOf]

theorem secondPoint {a b : Vertex} (h : Adj a b) : b=(edgeOf a b).point b.b := by
  simp [Edge.point,edgeOf,h.1,Ne.symm h.2]

def push (f : Symbol) (e : Edge) : Edge :=
  edgeOf (f.run (e.point false)) (f.run (e.point true))

theorem pointPush (f : Symbol) (e : Edge) (b : Bool) :
    f.run (e.point b)=(push f e).point (f.run (e.point b)).b := by
  cases b
  · exact firstPoint _ _
  · exact secondPoint (f.valid _ _ (endpointsAdjacent e))

/-- Any endomorphism receiving a formed symbol has a formed output. -/
theorem inheritsEdge (f : Symbol) {h : Symbol} {e : Edge} (hh : Image h e) :
    Image (comp f h) (push f e) := by
  apply (imageIff _ _).2
  intro u
  change f.run (h.run u)=(push f e).point (f.run (h.run u)).b
  rw [(imageIff _ _).1 hh u]
  exact pointPush _ _ _

theorem sameEdgeAction {f h : Symbol} {e : Edge} (hf : Image f e) (hh : Image h e)
    (same : action f=action h) : f=h := by
  apply symbolExt
  intro u
  have pair := congrFun same (view u)
  rw [← projected,← projected] at pair
  have b : (f.run u).b=(h.run u).b := congrArg Prod.snd pair
  exact ((imageIff _ _).1 hf u).trans
    ((congrArg e.point b).trans ((imageIff _ _).1 hh u).symm)

/-- A formed site cannot distinguish incoming symbols with the same
component and side action, even when neither is formed. -/
theorem screens {f v w : Symbol} (hf : Formed f) (same : action v=action w) :
    comp f v=comp f w := by
  obtain ⟨e,h⟩ := hf
  exact sameEdgeAction (keepsEdge h v) (keepsEdge h w) (by rw [actionComp,actionComp,same])

theorem addComm (a b : Bool) : add a b=add b a := by
  cases a <;> cases b <;> rfl

theorem cancelPair (a b c d : Bool) :
    add (add (add a c) d) (add (add b c) d)=add a b := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem twistComp (f h : Symbol) (j : Bool) :
    twist (comp f h).run j=side f.g f.r (h.component j) (twist h.run j) := by
  have e := (coordinates f (h.run (base j))).2
  rw [(coordinates h (base j)).1] at e
  exact e

theorem constantComponent {h : Symbol} {e : Edge} (hh : Image h e) (j : Bool) :
    h.component j=e.L := congrArg Vertex.j ((imageIff _ _).1 hh (base j))

/-- Only the incoming site needs to be formed for both bit updates. -/
theorem phaseRule (f : Symbol) {h : Symbol} {e : Edge} (hh : Image h e) :
    (comp f h).g=add (add f.g h.g) (f.r && e.L) ∧ (comp f h).r=h.r := by
  change twist (comp f h).run false=_ ∧
    add (twist (comp f h).run false) (twist (comp f h).run true)=_
  rw [twistComp,twistComp,constantComponent hh,constantComponent hh]
  constructor
  · change add (add h.g f.g) _=_
    rw [addComm h.g f.g]
  · exact cancelPair _ _ _ _

theorem formedPair {f h : Symbol} {e d : Edge} (hf : Image f e) (hh : Image h d) :
    comp f h=collapse e (add (add f.g h.g) (f.r && d.L)) h.r := by
  have a := canonical (keepsEdge hf h)
  rwa [(phaseRule f hh).1,(phaseRule f hh).2] at a

/- Synchronous updates use the left neighbour as the incoming map. -/
abbrev Configuration := Int → Symbol

def step (s : Configuration) (i : Int) := comp (s i) (s (i-1))

def evolve (s : Configuration) : Nat → Configuration
  | 0 => s
  | t+1 => step (evolve s t)

theorem tick (s : Configuration) (t : Nat) (i : Int) :
    evolve s (t+1) i=comp (evolve s t i) (evolve s t (i-1)) := rfl

/-- Once formed, both microscopic endpoint indices and the component
are stationary at that site, irrespective of all subsequent inputs. -/
theorem permanent (s : Configuration) {t : Nat} {i : Int} {e : Edge}
    (h : Image (evolve s t i) e) (n : Nat) :
    Image (evolve s (t+n) i) e := by
  induction n with
  | zero => exact h
  | succ n ih =>
    rw [Nat.add_succ,tick]
    exact keepsEdge ih _

theorem stationary (s : Configuration) {i : Int} {e : Edge}
    (h : Image (s i) e) (n : Nat) : Image (evolve s n i) e := by
  have original : Image (evolve s 0 i) e := h
  have later := permanent s original n
  rwa [Nat.zero_add] at later

/-- The backward cone of site i at time t meets the initial line
on the closed integer interval from i−t to i. -/
def InCone (t : Nat) (i j : Int) := i-(t:Int) ≤ j ∧ j ≤ i

theorem coneDependence (a b : Configuration) (t : Nat) (i : Int)
    (same : ∀ j, InCone t i j → a j=b j) : evolve a t i=evolve b t i := by
  induction t generalizing i with
  | zero => exact same i (by unfold InCone; omega)
  | succ t ih =>
    rw [tick,tick]
    have stay := ih i (fun j h => same j (by unfold InCone at *; omega))
    have left := ih (i-1) (fun j h => same j (by unfold InCone at *; omega))
    rw [stay,left]

theorem coneFormation (s : Configuration) {t : Nat} {i j : Int}
    (seed : Formed (s j)) (loc : InCone t i j) : Formed (evolve s t i) := by
  induction t generalizing i with
  | zero =>
    have eq : i=j := by unfold InCone at loc; omega
    subst i
    exact seed
  | succ t ih =>
    by_cases here : i=j
    · subst i
      obtain ⟨e,h⟩ := seed
      exact ⟨e,stationary s h _⟩
    have prev : InCone t (i-1) j := by unfold InCone at *; omega
    obtain ⟨e,h⟩ := ih prev
    rw [tick]
    exact ⟨_,inheritsEdge _ h⟩

theorem lockedFromCone (s : Configuration) {t : Nat} {i : Int}
    (ancestor : ∃ j, InCone t i j ∧ Formed (s j)) :
    ∃ e : Edge, ∀ n : Nat, Image (evolve s (t+n) i) e := by
  obtain ⟨_,loc,h⟩ := ancestor
  obtain ⟨e,he⟩ := coneFormation s h loc
  exact ⟨e,permanent s he⟩

/-- Exact phase equations and the preserved edge on a formed pair. -/
theorem siteUpdate (s : Configuration) {t : Nat} {i : Int} {e d : Edge}
    (self : Image (evolve s t i) e) (left : Image (evolve s t (i-1)) d) :
    Image (evolve s (t+1) i) e ∧
    (evolve s (t+1) i).g=add (add (evolve s t i).g (evolve s t (i-1)).g)
      ((evolve s t i).r && d.L) ∧
    (evolve s (t+1) i).r=(evolve s t (i-1)).r := by
  rw [tick]
  exact ⟨keepsEdge self _,phaseRule _ left⟩

/-- A formed seed transports its r bit at speed one into sites whose
own initial states need not be formed. -/
theorem transportsR (s : Configuration) {j : Int} (seed : Formed (s j)) (t : Nat) :
    (evolve s t (j+t)).r=(s j).r := by
  induction t with
  | zero => simp [evolve]
  | succ t ih =>
    have loc : InCone t (j+t) j := by unfold InCone; omega
    obtain ⟨d,h⟩ := coneFormation s seed loc
    rw [tick,show j+(↑(t+1 : Nat) : Int)-1=j+t by omega]
    exact ((phaseRule _ h).2).trans ih

/-- The projected dynamics is autonomous everywhere, including sites
where the image contains more than two vertices. -/
theorem projectedCone (a b : Configuration) (t : Nat) (i : Int)
    (same : ∀ j, InCone t i j → action (a j)=action (b j)) :
    action (evolve a t i)=action (evolve b t i) := by
  induction t generalizing i with
  | zero => exact same i (by unfold InCone; omega)
  | succ t ih =>
    rw [tick,tick,actionComp,actionComp]
    have stay := ih i (fun j h => same j (by unfold InCone at *; omega))
    have left := ih (i-1) (fun j h => same j (by unfold InCone at *; omega))
    rw [stay,left]

/-- At a formed boundary k, arbitrary changes in upstream internal
indices are excluded from every microscopic symbol at and to the right
of k at all times. Only the projected actions must agree upstream. -/
theorem rightExclusion (a b : Configuration) (k : Int)
    (boundary : Formed (a k))
    (upstream : ∀ i, i<k → action (a i)=action (b i))
    (right : ∀ i, k≤i → a i=b i) :
    ∀ t : Nat, ∀ i : Int, k≤i → evolve a t i=evolve b t i := by
  obtain ⟨e,he⟩ := boundary
  have hb : Image (b k) e := by rw [← right k (by omega)]; exact he
  have visible (t : Nat) : action (evolve a t k)=action (evolve b t k) := by
    apply projectedCone
    intro j _
    by_cases left : j<k
    · exact upstream j left
    rw [right j (by omega)]
  have fixed (t : Nat) : evolve a t k=evolve b t k :=
    sameEdgeAction (stationary a he t) (stationary b hb t) (visible t)
  intro t
  induction t with
  | zero => exact right
  | succ t ih =>
    intro i hi
    by_cases atK : i=k
    · subst i
      exact fixed _
    rw [tick,tick,ih i hi,ih (i-1) (by omega)]

/-- Explicit microscopic version, with no requirement that the upstream
images be edges. The upstream condition compares only the outputs j,b. -/
theorem excludeIndices (a b : Configuration) (k : Int) (boundary : Formed (a k))
    (upstream : ∀ i, i<k → ∀ u,
      ((a i).run u).j=((b i).run u).j ∧ ((a i).run u).b=((b i).run u).b)
    (right : ∀ i, k≤i → ∀ u, (a i).run u=(b i).run u) :
    ∀ t : Nat, ∀ i : Int, k≤i → ∀ u,
      (evolve a t i).run u=(evolve b t i).run u := by
  have vis (i : Int) (h : i<k) : action (a i)=action (b i) :=
    (sameProjection _ _).2 fun u => Prod.ext (upstream i h u).1 (upstream i h u).2
  have full (i : Int) (h : k≤i) := symbolExt (f:=a i) (h:=b i) (right i h)
  intro t i hi u
  rw [rightExclusion a b k boundary vis full t i hi]

/- Two boundary checks for the logical directions of the results. -/

theorem indexWitness {f : Symbol} (u v : Vertex)
    (same : (f.run u).b=(f.run v).b) (diff : (f.run u).x ≠ (f.run v).x) :
    ¬ Formed f := by
  rintro ⟨e,h⟩
  have eq := (imageIff _ _).1 h
  have z : f.run u=f.run v :=
    (eq u).trans ((congrArg e.point same).trans (eq v).symm)
  exact diff (congrArg Vertex.x z)

/-- Formation can also occur without a formed ancestor. Store the
input component as the index at site 0. Its unformed left neighbour
sets that component to false while retaining the input index. -/
theorem formationWithoutSeed :
    ∃ s : Configuration, (∀ i, ¬ Formed (s i)) ∧ Formed (evolve s 1 0) := by
  let f := encode ⟨fun _ => false,false,false,Vertex.j⟩
  let h := encode ⟨fun _ => false,false,false,Vertex.x⟩
  have nf : ¬ Formed f :=
    indexWitness (base false) (base true) rfl (by change false ≠ true; decide)
  have nh : ¬ Formed h :=
    indexWitness (base false) ⟨false,false,true⟩ rfl (by change false ≠ true; decide)
  let s : Configuration := fun i => if i=0 then f else h
  refine ⟨s,?_,⟨⟨false,fun _ => false⟩,?_⟩⟩
  · intro i
    unfold s
    split
    · exact nf
    · exact nh
  apply (imageIff _ _).2
  intro u
  rfl

/-- The exclusion assertion can fail if the formed boundary is omitted.
An identity at the boundary transmits a changed incoming index. -/
theorem unformedPassage :
    ∃ a b : Configuration, (∀ i, action (a i)=action (b i)) ∧
      (∀ i, 0≤i → a i=b i) ∧ ¬ Formed (a 0) ∧
      (evolve a 1 0).run (base false) ≠ (evolve b 1 0).run (base false) := by
  let keep : Symbol := ⟨id,fun _ _ adj => adj⟩
  let flip : Symbol :=
    ⟨fun u => ⟨u.j,u.b,!u.x⟩,fun _ _ adj => adj⟩
  let a : Configuration := fun _ => keep
  let b : Configuration := fun i => if i<0 then flip else keep
  refine ⟨a,b,?_,?_,?_,?_⟩
  · intro i
    apply (sameProjection _ _).2
    intro u
    unfold a b
    split <;> rfl
  · intro i hi
    unfold a b
    rw [if_neg (by omega)]
  · exact indexWitness (base false) ⟨false,false,true⟩ rfl (by change false ≠ true; decide)
  intro eq
  have impossible : false=true := congrArg Vertex.x eq
  cases impossible

end Twin

#print axioms Twin.homIff
#print axioms Twin.uniqueCode
#print axioms Twin.actionComp
#print axioms Twin.sameBits
#print axioms Twin.imageIff
#print axioms Twin.formedIff
#print axioms Twin.uniqueCollapse
#print axioms Twin.keepsEdge
#print axioms Twin.inheritsEdge
#print axioms Twin.screens
#print axioms Twin.phaseRule
#print axioms Twin.formedPair
#print axioms Twin.permanent
#print axioms Twin.coneDependence
#print axioms Twin.coneFormation
#print axioms Twin.lockedFromCone
#print axioms Twin.siteUpdate
#print axioms Twin.transportsR
#print axioms Twin.projectedCone
#print axioms Twin.rightExclusion
#print axioms Twin.excludeIndices
#print axioms Twin.formationWithoutSeed
#print axioms Twin.unformedPassage
