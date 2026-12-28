import Replace

/-!
# Finite adaptive prediction and closure under the reported branches

All distributions on a finite microscopic carrier are preparations.
A single table supplies the probabilities of the report and next state
at every use of a control. Finite decision trees score an event. Their
terminal menu always includes 0, 1 and every listed reading.
-/
namespace Retain
namespace Adaptive
open Lean.Grind Std

variable {X W A K : Type} {Y : A → Type} [CommRing K]

structure Enumeration (X : Type) where
  items : List X
  distinct : items.Nodup
  complete : ∀ i, i ∈ items

def total : List X → (X → K) → K
  | [], _ => 0
  | i :: l, f => f i + total l f

def combo (a b : K) (f g : X → K) (i : X) := a*f i+b*g i

def Linear (T : (X → K) → W → K) :=
  ∀ a b f g, T (combo a b f g) = combo a b (T f) (T g)

theorem totalCombo (l : List X) (a b : K) (f g : X → K) :
    total l (combo a b f g) = a*total l f+b*total l g := by
  induction l with
  | nil => simp only [total]; grind
  | cons i t ih =>
    simp only [total,ih,combo]
    grind

theorem totalZero (l : List X) (f : X → K) (h : ∀ i ∈ l, f i=0) : total l f=0 := by
  induction l with
  | nil => rfl
  | cons i t ih =>
    rw [total,h i (by simp),ih (fun x hx => h x (List.mem_cons_of_mem i hx))]
    grind

theorem totalAt (e : Enumeration X) (x : X) (f : X → K)
    (h : ∀ i, i ≠ x → f i=0) : total e.items f = f x := by
  have part (l : List X) (nd : l.Nodup) (hx : x ∈ l) : total l f=f x := by
    induction l with
    | nil => simp at hx
    | cons i t ih =>
      obtain ⟨no,tail⟩ := List.nodup_cons.mp nd
      by_cases same : i=x
      · subst i
        have z := totalZero t f (fun j hj => h j (by intro eq; rw [eq] at hj; exact no hj))
        rw [total,z]; grind
      · have mem : x ∈ t := by rcases List.mem_cons.mp hx with a | b <;> grind
        rw [total,h i same,ih tail mem]; grind
  exact part e.items e.distinct (e.complete x)

theorem spanConst (fs : List (X → K)) (b : K) : span fs (fun _ => b) := by
  induction fs with
  | nil => exact ⟨b,fun _ => rfl⟩
  | cons f fs ih =>
    refine ⟨0,?_⟩
    rw [show (fun i => b-0*f i)=(fun _ => b) by funext i; grind]
    exact ih

theorem spanRead {fs : List (X → K)} {g : X → K} (h : g ∈ fs) : span fs g := by
  induction fs with
  | nil => simp at h
  | cons f fs ih =>
    rcases List.mem_cons.mp h with e|e
    · subst g
      refine ⟨1,?_⟩
      rw [show (fun i => f i-1*f i)=(fun _ => 0) by funext i; grind]
      exact spanConst fs 0
    · refine ⟨0,?_⟩
      rw [show (fun i => g i-0*f i)=g by funext i; grind]
      exact ih e

theorem spanCombo (a b : K) {fs : List (X → K)} {g h : X → K}
    (hg : span fs g) (hh : span fs h) : span fs (combo a b g h) := by
  induction fs generalizing g h with
  | nil =>
    obtain ⟨c,hc⟩ := hg
    obtain ⟨d,hd⟩ := hh
    exact ⟨a*c+b*d,fun i => by unfold combo; rw [hc,hd]⟩
  | cons f fs ih =>
    obtain ⟨c,hc⟩ := hg
    obtain ⟨d,hd⟩ := hh
    refine ⟨a*c+b*d,?_⟩
    rw [show (fun i => combo a b g h i-(a*c+b*d)*f i)=
       combo a b (fun i => g i-c*f i) (fun i => h i-d*f i) by funext i; unfold combo; grind]
    exact ih hc hd

/-- A linear map is tested on the original readings and the constant one. -/
theorem mapSpan {T : (X → K) → W → K} (lin : Linear T)
    {gs : List (W → K)} {fs : List (X → K)}
    (one : span gs (T (fun _ => 1))) (base : ∀ f ∈ fs, span gs (T f))
    {g : X → K} (hg : span fs g) : span gs (T g) := by
  induction fs generalizing g with
  | nil =>
    obtain ⟨b,hb⟩ := hg
    have eq : g=combo b 0 (fun _ => 1) (fun _ => 1) := by
      funext i; unfold combo; rw [hb]; grind
    rw [eq,lin]
    exact spanCombo _ _ one one
  | cons f fs ih =>
    obtain ⟨c,hc⟩ := hg
    have rest := ih (fun z hz => base z (List.mem_cons_of_mem f hz)) hc
    have eq : g=combo c 1 f (fun i => g i-c*f i) := by funext i; unfold combo; grind
    rw [eq,lin]
    exact spanCombo _ _ (base f (by simp)) rest

theorem spanSum {fs : List (X → K)} (l : List W) (v : W → X → K)
    (h : ∀ j, span fs (v j)) : span fs (fun i => total l (fun j => v j i)) := by
  induction l with
  | nil => exact spanConst fs 0
  | cons j t ih =>
    have eq : (fun i => total (j::t) (fun y => v y i)) =
        combo 1 1 (v j) (fun i => total t (fun y => v y i)) := by
      funext i; rw [total]; unfold combo; grind
    rw [eq]
    exact spanCombo _ _ (h j) ih

section
variable [LE K]

structure Law (e : Enumeration X) (K : Type) [CommRing K] [LE K] where
  weight : X → K
  nonneg : ∀ i, 0 ≤ weight i
  mass : total e.items weight=1

def mean (e : Enumeration X) (g : X → K) (p : Law e K) :=
  total e.items (fun i => p.weight i*g i)

def listed (e : Enumeration X) (fs : List (X → K)) := fs.map (mean e)

theorem meanLinear (e : Enumeration X) : Linear (mean (K:=K) e) := by
  intro a b f g
  funext p
  unfold mean
  rw [show (fun i => p.weight i*combo a b f g i)=
    combo a b (fun i => p.weight i*f i) (fun i => p.weight i*g i) by
      funext i; unfold combo; grind]
  rw [totalCombo]
  rfl

theorem meanOne (e : Enumeration X) : mean (K:=K) e (fun _ => 1) = (fun _ => 1) := by
  funext p
  unfold mean
  rw [show (fun i => p.weight i*1)=p.weight by funext i; grind]
  exact p.mass

theorem spanPredict {e : Enumeration X} {fs : List (X → K)} {g : X → K}
    (hg : span fs g) : Keeps (listed e fs) (mean e g) := by
  apply sufficient
  apply mapSpan (meanLinear e) _ _ hg
  · rw [meanOne]
    exact spanConst _ 1
  · intro f h
    exact spanRead (List.mem_map.mpr ⟨f,h,rfl⟩)

end

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem positiveProduct {a b : K} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b := by
  have := OrderedRing.mul_le_mul_of_nonneg_left hb ha
  grind

noncomputable def point (e : Enumeration X) (x : X) : Law e K := by
  classical
  refine ⟨fun i => if i=x then 1 else 0,?_,?_⟩
  · intro i
    split <;> grind
  · rw [totalAt e x _ (by intro i ne; simp [ne])]
    simp

theorem meanPoint (e : Enumeration X) (f : X → K) (x : X) :
    mean e f (point e x)=f x := by
  classical
  unfold mean
  rw [totalAt e x _ (by intro i ne; simp only [point,if_neg ne]; grind)]
  simp only [point]
  grind

noncomputable def mix {e : Enumeration X} (p q : Law e K) (a : K) : Law e K := by
  classical
  exact if good : 0 ≤ a ∧ a ≤ 1 then
    ⟨combo a (1-a) p.weight q.weight,by
       intro i
       have := positiveProduct good.1 (p.nonneg i)
       have := positiveProduct (show 0 ≤ 1-a by grind) (q.nonneg i)
       unfold combo; grind,
     by rw [totalCombo,p.mass,q.mass]; grind⟩
  else p

theorem meanAffine (e : Enumeration X) (f : X → K) : linearOn mix (mean e f) := by
  intro p q a lo hi
  simp only [mean,mix,dif_pos (And.intro lo hi)]
  rw [show (fun i => combo a (1-a) p.weight q.weight i*f i) =
      combo a (1-a) (fun i => p.weight i*f i) (fun i => q.weight i*f i) by
        funext i; unfold combo; grind]
  rw [totalCombo]

/-- The old list is evaluated on laws. Exact affine factorization on
that family descends to the microscopic functions by testing point laws. -/
theorem predictIffSpan (div : Division K) (e : Enumeration X) (fs : List (X → K))
    (g : X → K) : Keeps (listed e fs) (mean e g) ↔ span fs g := by
  refine ⟨?_,spanPredict⟩
  intro keep
  have aff : ∀ z ∈ listed e fs, linearOn mix z := by
    intro z hz
    obtain ⟨f,_,rfl⟩ := List.mem_map.mp hz
    exact meanAffine e f
  have big := (exactSpan div mix _ _ aff (meanAffine e g)).1 keep
  let T := fun (v : Law e K → K) (i : X) => v (point e i)
  have lin : Linear T := fun _ _ _ _ => rfl
  have atPoint (v : X → K) : T (mean e v)=v := by funext i; exact meanPoint e v i
  have base : ∀ z ∈ listed e fs, span fs (T z) := by
    intro z hz
    obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hz
    rw [atPoint]
    exact spanRead hf
  have small := mapSpan lin (spanConst fs 1) base big
  rwa [atPoint] at small

/-- One fixed instrument table for the whole menu of selectable actions.
The cardinality of the finite report alphabet may depend on the action.
The two state indices of entry are the old and new state, in that order. -/
structure Kernel (e : Enumeration X) (Y : A → Type) (K : Type)
    [CommRing K] [LE K] where
  reports : (u : A) → Enumeration (Y u)
  entry : (u : A) → Y u → X → X → K
  nonneg : ∀ u y i j, 0 ≤ entry u y i j
  mass : ∀ u i, total (reports u).items (fun y => total e.items (entry u y i))=1

variable {e : Enumeration X} {fs : List (X → K)} {extra : (X → K) → Prop}

def pull (m : Kernel e Y K) (u : A) (y : Y u) (g : X → K) (i : X) :=
  total e.items (fun j => m.entry u y i j*g j)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem pullLinear (m : Kernel e Y K) (u : A) (y : Y u) : Linear (pull m u y) := by
  intro a b f g
  funext i
  unfold pull
  rw [show (fun j => m.entry u y i j*combo a b f g j) =
    combo a b (fun j => m.entry u y i j*f j) (fun j => m.entry u y i j*g j) by
      funext j; unfold combo; grind]
  rw [totalCombo]
  rfl

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem pullZero (m : Kernel e Y K) (u : A) (y : Y u) :
    pull m u y (fun _ => 0)=(fun _ => 0) := by
  funext i
  exact totalZero _ _ (by intro j _; grind)

/-- The same choices are available after every branch. A continuation
can use its entire history, encoded by its position in the tree.
Coins are independent of the hidden state at their respective nodes.
There is no membership-in-span premise on a terminal. -/
inductive Tree (Y : A → Type) (fs : List (X → K)) (extra : (X → K) → Prop) where
  | reject
  | accept
  | read (f : X → K) (available : f ∈ fs)
  | test (f : X → K) (available : extra f)
  | complement (t : Tree Y fs extra)
  | coin (a : K) (lo : 0 ≤ a) (hi : a ≤ 1) (l r : Tree Y fs extra)
  | act (u : A) (next : Y u → Tree Y fs extra)

def effect (m : Kernel e Y K) : Tree Y fs extra → X → K
  | .reject => fun _ => 0
  | .accept => fun _ => 1
  | .read f _ => f
  | .test f _ => f
  | .complement t => combo 1 (-1) (fun _ => 1) (effect m t)
  | .coin a _ _ l r => combo a (1-a) (effect m l) (effect m r)
  | .act u next => fun i =>
    total (m.reports u).items (fun y => pull m u y (effect m (next y)) i)

def Event (g : X → K) := ∀ i, 0 ≤ g i ∧ g i ≤ 1

theorem sumBounds (l : List X) (f g : X → K) (h : ∀ i, 0 ≤ f i ∧ f i ≤ g i) :
    0 ≤ total l f ∧ total l f ≤ total l g := by
  induction l with
  | nil => simp only [total]; grind
  | cons i t ih =>
    have := h i
    simp only [total]
    grind

theorem weightedBounds (l : List X) (w : X → K) (nw : ∀ i, 0 ≤ w i)
    {g : X → K} (hg : Event g) :
    0 ≤ total l (fun i => w i*g i) ∧ total l (fun i => w i*g i) ≤ total l w := by
  apply sumBounds
  intro i
  have a := positiveProduct (nw i) (hg i).1
  have b := OrderedRing.mul_le_mul_of_nonneg_left (hg i).2 (nw i)
  grind

theorem eventTree (m : Kernel e Y K) (listedOK : ∀ g ∈ fs, Event g)
    (extraOK : ∀ g, extra g → Event g) (t : Tree Y fs extra) : Event (effect m t) := by
  induction t with
  | reject => intro i; rw [effect]; grind
  | accept => intro i; rw [effect]; grind
  | read f hf => exact listedOK f hf
  | test f hf => exact extraOK f hf
  | complement t ih =>
    intro i
    have := ih i
    rw [effect]
    unfold combo; grind
  | coin a lo hi l r hl hr =>
    intro i
    have nb : 0 ≤ 1-a := by grind
    have := positiveProduct lo (hl i).1
    have := positiveProduct nb (hr i).1
    have := OrderedRing.mul_le_mul_of_nonneg_left (hl i).2 lo
    have := OrderedRing.mul_le_mul_of_nonneg_left (hr i).2 nb
    rw [effect]
    unfold combo; grind
  | act u next ih =>
    intro i
    have b := sumBounds (m.reports u).items
      (fun y => pull m u y (effect m (next y)) i)
      (fun y => total e.items (m.entry u y i))
      (fun y => weightedBounds e.items (m.entry u y i) (m.nonneg u y i) (ih y))
    rw [m.mass] at b
    exact b

theorem probabilityTree (m : Kernel e Y K) (listedOK : ∀ g ∈ fs, Event g)
    (extraOK : ∀ g, extra g → Event g) (t : Tree Y fs extra) :
    Event (mean e (effect m t)) := by
  intro p
  have b := weightedBounds e.items p.weight p.nonneg (eventTree m listedOK extraOK t)
  rw [p.mass] at b
  exact b

/-- Select a report and count a success in its continuation jointly
with receiving that report. All other reports still occur and score 0. -/
noncomputable def isolate (u : A) (y : Y u) (t : Tree Y fs extra) : Tree Y fs extra := by
  classical
  exact .act u (fun z => if z=y then t else .reject)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem jointEffect (m : Kernel e Y K) (u : A) (y : Y u) (t : Tree Y fs extra) :
    effect m (isolate u y t) = pull m u y (effect m t) := by
  classical
  funext i
  unfold isolate
  simp only [effect]
  rw [totalAt (m.reports u) y]
  · simp
  · intro z nz
    rw [if_neg nz,effect,pullZero]

def Closed (m : Kernel e Y K) (fs : List (X → K)) :=
  ∀ u y g, span fs g → span fs (pull m u y g)

def Predictable (m : Kernel e Y K) (fs : List (X → K)) (extra : (X → K) → Prop) :=
  ∀ t : Tree Y fs extra, Keeps (listed e fs) (mean e (effect m t))

def Certified (fs : List (X → K)) (extra : (X → K) → Prop) :=
  ∀ g, extra g → span fs g

def BranchTests (m : Kernel e Y K) (fs : List (X → K)) :=
  ∀ u y, Keeps (listed e fs) (mean e (pull m u y (fun _ => 1))) ∧
    ∀ f ∈ fs, Keeps (listed e fs) (mean e (pull m u y f))

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem allEffects {m : Kernel e Y K} (cl : Closed m fs) (ce : Certified fs extra)
    (t : Tree Y fs extra) : span fs (effect m t) := by
  induction t with
  | reject => exact spanConst _ 0
  | accept => exact spanConst _ 1
  | read f hf => exact spanRead hf
  | test f hf => exact ce f hf
  | complement t ih => exact spanCombo _ _ (spanConst _ 1) ih
  | coin a _ _ l r hl hr => exact spanCombo _ _ hl hr
  | act u next ih =>
    exact spanSum (m.reports u).items (fun y => pull m u y (effect m (next y)))
      (fun y => cl u y _ (ih y))

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem oneStep {m : Kernel e Y K} (pred : Predictable m fs extra) : BranchTests m fs := by
  intro u y
  constructor
  · have a := pred (isolate u y .accept)
    rwa [jointEffect,effect] at a
  intro f hf
  have b := pred (isolate u y (.read f hf))
  rwa [jointEffect,effect] at b

/-- Necessity only tests one report and the original generators.
The constant test retains its unnormalized branch probability. -/
theorem branchIff (div : Division K) (m : Kernel e Y K) (fs : List (X → K)) :
    BranchTests m fs ↔ Closed m fs := by
  constructor
  · intro test u y g hg
    obtain ⟨a,b⟩ := test u y
    have one := (predictIffSpan div e fs _).1 a
    have base := fun f hf => (predictIffSpan div e fs _).1 (b f hf)
    exact mapSpan (pullLinear m u y) one base hg
  intro cl u y
  exact ⟨spanPredict (cl u y _ (spanConst _ 1)),fun _ f => spanPredict (cl u y _ (spanRead f))⟩

/-- The exact test with any additional terminal menu. -/
theorem menusIff (div : Division K) (m : Kernel e Y K) (fs : List (X → K))
    (extra : (X → K) → Prop) :
    Predictable m fs extra ↔ Closed m fs ∧ Certified fs extra := by
  constructor
  · intro pred
    refine ⟨(branchIff div m fs).1 (oneStep pred),?_⟩
    intro g hg
    exact (predictIffSpan div e fs g).1 (pred (.test g hg))
  rintro ⟨cl,ce⟩ t
  exact spanPredict (allEffects cl ce t)

/-- With the old readings and constants there are no extra premises. -/
theorem adaptiveIff (div : Division K) (m : Kernel e Y K) (fs : List (X → K)) :
    Predictable m fs (fun _ => False) ↔ Closed m fs := by
  rw [menusIff div]
  exact ⟨And.left,fun h => ⟨h,fun _ impossible => impossible.elim⟩⟩

theorem certifiedIff (div : Division K) (m : Kernel e Y K) (ce : Certified fs extra) :
    Predictable m fs extra ↔ Closed m fs := by
  rw [menusIff div]
  exact ⟨And.left,fun h => ⟨h,ce⟩⟩

/-- If closure fails, one can distinguish two preparations on the
same listed fibre by one report, jointly with a listed event or 1. -/
theorem failureIff (div : Division K) (m : Kernel e Y K) (fs : List (X → K)) :
    ¬ Closed m fs ↔
    ∃ p q : Law e K, Agrees (listed e fs) p q ∧
      ∃ u y g, (g=(fun _ => 1) ∨ g ∈ fs) ∧
        mean e (pull m u y g) p ≠ mean e (pull m u y g) q := by
  rw [← branchIff div]
  constructor
  · intro bad
    apply Classical.byContradiction
    intro absent
    apply bad
    intro u y
    have keep (g : X → K) (ok : g=(fun _ => 1) ∨ g ∈ fs) :
        Keeps (listed e fs) (mean e (pull m u y g)) := by
      intro p q same
      apply Classical.byContradiction
      exact fun neq => absent ⟨p,q,same,u,y,g,ok,neq⟩
    exact ⟨keep _ (.inl rfl),fun f h => keep f (.inr h)⟩
  rintro ⟨p,q,same,u,y,g,ok,neq⟩ all
  rcases ok with rfl|h
  · exact neq ((all u y).1 p q same)
  exact neq ((all u y).2 g h p q same)

section
omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

/- Direct forward evaluation. The weights after a selected report
are not divided by their sum, even if it is nonzero. -/
section
omit [LE K]

def Functional (L : (X → K) → K) :=
  ∀ a b f g, L (combo a b f g) = a*L f+b*L g

def evaluate (e : Enumeration X) (w g : X → K) :=
  total e.items (fun i => w i*g i)

theorem functionalZero {L : (X → K) → K} (lin : Functional L) :
    L (fun _ => 0) = 0 := by
  let z : X → K := fun _ => 0
  have a := lin 0 0 z z
  rw [show combo 0 0 z z=z by funext i; unfold combo z; grind] at a
  change L z=0
  grind

theorem functionalSum {L : (X → K) → K} (lin : Functional L)
    (l : List W) (v : W → X → K) :
    L (fun i => total l (fun j => v j i))=total l (fun j => L (v j)) := by
  induction l with
  | nil => exact functionalZero lin
  | cons j t ih =>
    have eq : (fun i => total (j::t) (fun y => v y i)) =
        combo 1 1 (v j) (fun i => total t (fun y => v y i)) := by
      funext i; rw [total]; unfold combo; grind
    rw [eq,lin,ih,total]; grind

theorem evaluateLinear (e : Enumeration X) (w : X → K) : Functional (evaluate e w) := by
  intro a b f g
  unfold evaluate
  rw [show (fun i => w i*combo a b f g i)=
      combo a b (fun i => w i*f i) (fun i => w i*g i) by
        funext i; unfold combo; grind]
  rw [totalCombo]

theorem evaluateOne (e : Enumeration X) (w : X → K) :
    evaluate e w (fun _ => 1)=total e.items w := by
  unfold evaluate
  rw [show (fun i => w i*1)=w by funext i; grind]

end

def update (m : Kernel e Y K) (u : A) (y : Y u) (w : X → K) (j : X) :=
  total e.items (fun i => w i*m.entry u y i j)

theorem adjoint (m : Kernel e Y K) (u : A) (y : Y u) (w g : X → K) :
    evaluate e w (pull m u y g) = evaluate e (update m u y w) g := by
  let v := fun (j i : X) => m.entry u y i j*g j
  have eq := functionalSum (evaluateLinear e w) e.items v
  change evaluate e w (pull m u y g)=_ at eq
  rw [eq]
  unfold evaluate
  apply congrArg (total e.items)
  funext j
  have right := totalCombo e.items (g j) 0 (fun i => w i*m.entry u y i j) (fun _ => 0)
  have same : (fun i => w i*v j i) =
      combo (g j) 0 (fun i => w i*m.entry u y i j) (fun _ => 0) := by
    funext i; unfold v combo; grind
  rw [same,right]
  unfold update
  grind

theorem updateMass (m : Kernel e Y K) (u : A) (w : X → K) :
    total (m.reports u).items (fun y => total e.items (update m u y w))=total e.items w := by
  let v := fun y => pull m u y (fun _ => 1)
  have c : (fun i => total (m.reports u).items (fun y => v y i))=(fun _ => 1) := by
    funext i
    have pointwise : (fun y => v y i) = (fun y => total e.items (m.entry u y i)) := by
      funext y
      unfold v pull
      apply congrArg (total e.items)
      funext j; grind
    rw [pointwise,m.mass]
  have h := functionalSum (evaluateLinear e w) (m.reports u).items v
  rw [c,evaluateOne] at h
  rw [h]
  apply congrArg (total _)
  funext y
  unfold v
  rw [adjoint,evaluateOne]

def forward (m : Kernel e Y K) : Tree Y fs extra → (X → K) → K
  | .reject, _ => 0
  | .accept, w => total e.items w
  | .read f _, w => evaluate e w f
  | .test f _, w => evaluate e w f
  | .complement t, w => total e.items w-forward m t w
  | .coin a _ _ l r, w => a*forward m l w+(1-a)*forward m r w
  | .act u next, w =>
      total (m.reports u).items (fun y => forward m (next y) (update m u y w))

theorem forwardEq (m : Kernel e Y K) (t : Tree Y fs extra) (w : X → K) :
    evaluate e w (effect m t)=forward m t w := by
  induction t generalizing w with
  | reject => exact functionalZero (evaluateLinear e w)
  | accept => exact evaluateOne e w
  | read => rfl
  | test => rfl
  | complement t ih =>
    rw [effect,forward,evaluateLinear e w,evaluateOne,ih]; grind
  | coin a lo hi l r hl hr =>
    rw [effect,forward,evaluateLinear e w,hl,hr]
  | act u next ih =>
    have eq := functionalSum (evaluateLinear e w) (m.reports u).items
      (fun y => pull m u y (effect m (next y)))
    rw [effect,forward,eq]
    apply congrArg (total _)
    funext y
    rw [adjoint,ih]

end

theorem updateNonneg (m : Kernel e Y K) (u : A) (y : Y u) {w : X → K}
    (nw : ∀ i, 0 ≤ w i) (j : X) : 0 ≤ update m u y w j := by
  let f := fun i => w i*m.entry u y i j
  exact (sumBounds e.items f f (fun i =>
    ⟨positiveProduct (nw i) (m.nonneg u y i j),by grind⟩)).1

/-- Operational form for any menu with already certified additional
tests, including the empty extra menu. Both sides use the same table. -/
theorem forwardIff (div : Division K) (m : Kernel e Y K) (ce : Certified fs extra) :
    (∀ (t : Tree Y fs extra) (p q : Law e K), Agrees (listed e fs) p q →
      forward m t p.weight = forward m t q.weight) ↔ Closed m fs := by
  rw [← certifiedIff div m ce]
  constructor
  · intro h t p q same
    change evaluate e p.weight (effect m t)=evaluate e q.weight (effect m t)
    rw [forwardEq,forwardEq]
    exact h t p q same
  intro h t p q same
  rw [← forwardEq,← forwardEq]
  exact h t p q same

section
omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

/- Fixed words for individual pairs of laws. The mass terminal also
records a prefix, which can be needed to distinguish a complemented
subevent. No new control is introduced. -/
inductive Word (Y : A → Type) (fs : List (X → K)) (extra : (X → K) → Prop) where
  | mass
  | read (f : X → K) (available : f ∈ fs)
  | test (f : X → K) (available : extra f)
  | step (u : A) (y : Y u) (next : Word Y fs extra)

def value (m : Kernel e Y K) : Word Y fs extra → X → K
  | .mass => fun _ => 1
  | .read f _ => f
  | .test f _ => f
  | .step u y w => pull m u y (value m w)

noncomputable def follow : Word Y fs extra → Tree Y fs extra
  | .mass => .accept
  | .read f hf => .read f hf
  | .test f hf => .test f hf
  | .step u y w => isolate u y (follow w)

theorem followEffect (m : Kernel e Y K) (w : Word Y fs extra) :
    effect m (follow w)=value m w := by
  induction w with
  | mass => rfl
  | read => rfl
  | test => rfl
  | step u y w ih => rw [follow,jointEffect,ih,value]

/-- The separating word can be taken along one of the tree's paths.
At a complement it may stop early and test just the path probability. -/
def OnPath : Tree Y fs extra → Word Y fs extra → Prop
  | .reject => fun _ => False
  | .accept => fun w => w=.mass
  | .read f h => fun w => w=.read f h
  | .test f h => fun w => w=.test f h
  | .complement t => fun w => w=.mass ∨ OnPath t w
  | .coin _ _ _ l r => fun w => OnPath l w ∨ OnPath r w
  | .act u next => fun w => ∃ y v, w=.step u y v ∧ OnPath (next y) v

theorem precompose {L : (X → K) → K} (lin : Functional L)
    (m : Kernel e Y K) (u : A) (y : Y u) :
    Functional (fun f => L (pull m u y f)) := by
  intro a b f g
  change L (pull m u y (combo a b f g))=_
  rw [pullLinear m u y,lin]

theorem treeFromPaths (m : Kernel e Y K) (t : Tree Y fs extra)
    {L R : (X → K) → K} (l : Functional L) (r : Functional R)
    (same : ∀ w, OnPath t w → L (value m w)=R (value m w)) :
    L (effect m t)=R (effect m t) := by
  induction t generalizing L R with
  | reject => exact (functionalZero l).trans (functionalZero r).symm
  | accept => exact same .mass rfl
  | read f hf => exact same (.read f hf) rfl
  | test f hf => exact same (.test f hf) rfl
  | complement t ih =>
    have mass : L (fun _ => 1)=R (fun _ => 1) := same .mass (.inl rfl)
    have a := ih l r (fun w hw => same w (.inr hw))
    rw [effect,l,r,mass,a]
  | coin a lo hi t v ht hv =>
    have a := ht l r (fun w hw => same w (.inl hw))
    have b := hv l r (fun w hw => same w (.inr hw))
    rw [effect,l,r,a,b]
  | act u next ih =>
    let v := fun y => pull m u y (effect m (next y))
    rw [effect,functionalSum l (m.reports u).items v,functionalSum r (m.reports u).items v]
    apply congrArg (total _)
    funext y
    exact ih y (precompose l m u y) (precompose r m u y)
      (fun w hw => same (.step u y w) ⟨y,w,rfl,hw⟩)

/-- A distinguishing tree always has a distinguishing fixed word
for that same pair. The word need not use feedback from a later step. -/
theorem wordWitness (m : Kernel e Y K) (p q : Law e K) (t : Tree Y fs extra)
    (gap : forward m t p.weight ≠ forward m t q.weight) :
    ∃ w, OnPath t w ∧ forward m (follow w) p.weight ≠ forward m (follow w) q.weight := by
  apply Classical.byContradiction
  intro noWord
  apply gap
  rw [← forwardEq,← forwardEq]
  apply treeFromPaths m t (evaluateLinear e p.weight) (evaluateLinear e q.weight)
  intro w hw
  rw [← followEffect,forwardEq,forwardEq]
  apply Classical.byContradiction
  exact fun neq => noWord ⟨w,hw,neq⟩

theorem wordsIff (m : Kernel e Y K) (fs : List (X → K)) (extra : (X → K) → Prop)
    (p q : Law e K) :
    (∀ t : Tree Y fs extra, forward m t p.weight=forward m t q.weight) ↔
    (∀ w : Word Y fs extra, forward m (follow w) p.weight=forward m (follow w) q.weight) := by
  refine ⟨fun h w => h (follow w),?_⟩
  intro agree t
  apply Classical.byContradiction
  intro gap
  obtain ⟨w,_,bad⟩ := wordWitness m p q t gap
  exact bad (agree w)
end

/-- The sum of the incoming weights need not be one. -/
theorem forwardBounds (m : Kernel e Y K) (listedOK : ∀ g ∈ fs, Event g)
    (extraOK : ∀ g, extra g → Event g) (t : Tree Y fs extra)
    {w : X → K} (nw : ∀ i, 0 ≤ w i) :
    0 ≤ forward m t w ∧ forward m t w ≤ total e.items w := by
  rw [← forwardEq]
  exact weightedBounds _ _ nw (eventTree m listedOK extraOK t)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem selectedRate (m : Kernel e Y K) (u : A) (y : Y u) (t : Tree Y fs extra) (w : X → K) :
    forward m (isolate u y t) w=forward m t (update m u y w) := by
  rw [← forwardEq,jointEffect,adjoint,forwardEq]

theorem nullReport (m : Kernel e Y K) (listedOK : ∀ g ∈ fs, Event g)
    (extraOK : ∀ g, extra g → Event g) (t : Tree Y fs extra)
    (u : A) (y : Y u) {w : X → K} (nw : ∀ i, 0 ≤ w i)
    (null : total e.items (update m u y w)=0) :
    forward m (isolate u y t) w=0 := by
  have a := forwardBounds m listedOK extraOK t (updateNonneg m u y nw)
  rw [selectedRate]; grind

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem agreement (e : Enumeration X) (fs : List (X → K)) (p q : Law e K) :
    Agrees (listed e fs) p q ↔ ∀ f ∈ fs, mean e f p=mean e f q := by
  constructor
  · intro h f hf
    exact h _ (List.mem_map.mpr ⟨f,hf,rfl⟩)
  intro h z hz
  obtain ⟨f,hf,rfl⟩ := List.mem_map.mp hz
  exact h f hf

theorem protocolIff (div : Division K) (m : Kernel e Y K) (fs : List (X → K)) :
    (∀ (t : Tree Y fs (fun _ => False)) (p q : Law e K),
      (∀ f ∈ fs, mean e f p=mean e f q) → forward m t p.weight=forward m t q.weight) ↔
    ∀ u y g, span fs g → span fs (pull m u y g) := by
  have ce : Certified fs (fun _ => False) := fun _ bad => bad.elim
  change _ ↔ Closed m fs
  rw [← forwardIff div m ce]
  exact ⟨fun h t p q a => h t p q ((agreement e fs p q).1 a),
         fun h t p q a => h t p q ((agreement e fs p q).2 a)⟩

/- A finite horizon from an independent sublist of the original
readings, with the constant counted separately. The supplement list
is used only in the proof. Its members are never offered as tests. -/
section
omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

def Supplement (fs l : List (X → K)) := ∀ g, span (l++fs) g

def Independent : List (X → K) → Prop
  | [] => True
  | f::l => (¬ span l f) ∧ Independent l

theorem transport {gs fs : List (X → K)} {g : X → K}
    (into : ∀ f ∈ fs, span gs f) (h : span fs g) : span gs g :=
  mapSpan (T:=fun u => u) (fun _ _ _ _ => rfl) (spanConst gs 1) into h

theorem liftSpan {gs fs : List (X → K)} {g : X → K}
    (sub : ∀ f ∈ fs, f ∈ gs) (h : span fs g) : span gs g :=
  transport (fun f hf => spanRead (sub f hf)) h

omit [CommRing K] in
theorem extraMem {l fs : List (X → K)} (x : X → K) :
    ∀ g ∈ l++fs, g ∈ l++x::fs := by
  intro g h
  rcases List.mem_append.mp h with a|a
  · exact List.mem_append.mpr (.inl a)
  exact List.mem_append.mpr (.inr (List.mem_cons_of_mem _ a))

omit [CommRing K] in
theorem extraFront {l fs : List (X → K)} (x : X → K) :
    ∀ g ∈ x::(l++fs), g ∈ l++x::fs := by
  intro g h
  rcases List.mem_cons.mp h with rfl|a
  · simp
  exact extraMem _ g a

noncomputable def indicator (i : X) : X → K := by
  classical
  exact fun j => if j=i then 1 else 0

theorem indicators (l : List X) (g : X → K) (b : K) (h : ∀ i, i ∉ l → g i=b) :
    span (l.map indicator) g := by
  classical
  induction l generalizing g with
  | nil => exact ⟨b,fun i => h i (by simp)⟩
  | cons j l ih =>
    rw [List.map_cons]
    refine ⟨g j-b,ih _ ?_⟩
    intro i no
    by_cases equal : i=j
    · subst i
      simp only [indicator]
      grind
    have a := h i (by simp [equal,no])
    simp only [indicator,if_neg equal]
    grind

end

theorem reciprocal (div : Division K) (c : K) (ne : c ≠ 0) : ∃ d, d*c=1 := by
  by_cases pos : 0 < c
  · obtain ⟨d,_,h⟩ := div c pos
    exact ⟨d,h⟩
  obtain ⟨d,_,h⟩ := div (-c) (by grind)
  exact ⟨-d,by grind⟩

theorem recover (div : Division K) {f z : X → K} (miss : ¬ span fs f)
    (haveF : span (z::fs) f) : span (f::fs) z := by
  obtain ⟨c,rest⟩ := haveF
  have ne : c ≠ 0 := by
    intro zero
    apply miss
    rw [show (fun i => f i-c*z i)=f by funext i; rw [zero]; grind] at rest
    exact rest
  obtain ⟨d,dc⟩ := reciprocal div c ne
  refine ⟨d,?_⟩
  have eq : (fun i => z i-d*f i)=combo (-d) 0 (fun i => f i-c*z i) (fun i => f i-c*z i) := by
    funext i
    have u : d*c*z i=z i := by rw [dc]; grind
    unfold combo; grind
  rw [eq]
  exact spanCombo _ _ rest rest

/-- Adjoining one missing function saves one place in a supplement. -/
theorem exchange (div : Division K) {f : X → K} (miss : ¬ span fs f)
    (l : List (X → K)) (h : span (l++fs) f) :
    ∃ r : List (X → K), r.length+1=l.length ∧
      ∀ g ∈ l++fs, span (r++f::fs) g := by
  induction l with
  | nil => exact (miss h).elim
  | cons z l ih =>
    by_cases later : span (l++fs) f
    · obtain ⟨r,len,inc⟩ := ih later
      refine ⟨z::r,by simp only [List.length_cons]; omega,?_⟩
      intro g hg
      rw [List.cons_append] at hg ⊢
      rcases List.mem_cons.mp hg with rfl|old
      · exact spanRead (by simp)
      exact liftSpan (fun _ hx => List.mem_cons_of_mem _ hx) (inc g old)
    refine ⟨l,rfl,?_⟩
    intro g hg
    rw [List.cons_append] at h hg
    rcases List.mem_cons.mp hg with rfl|old
    · exact liftSpan (extraFront f) (recover div later h)
    exact spanRead (extraMem f g old)

theorem smaller (div : Division K) {l : List (X → K)} {f : X → K}
    (all : Supplement fs l) (miss : ¬ span fs f) :
    ∃ r, r.length+1=l.length ∧ Supplement (f::fs) r := by
  obtain ⟨r,len,inc⟩ := exchange div miss l (all f)
  exact ⟨r,len,fun g => transport inc (all g)⟩

theorem basisSupplement (div : Division K) (e : Enumeration X) (nonempty : e.items ≠ [])
    {bs : List (X → K)} (free : Independent bs) :
    ∃ l, l.length+bs.length+1=e.items.length ∧ Supplement bs l := by
  induction bs with
  | nil =>
    cases eq : e.items with
    | nil => exact (nonempty eq).elim
    | cons i r =>
      refine ⟨r.map indicator,by simp,?_⟩
      intro g
      rw [List.append_nil]
      apply indicators _ _ (g i)
      intro j miss
      have h := e.complete j
      rw [eq,List.mem_cons] at h
      rw [show j=i by grind]
  | cons f bs ih =>
    obtain ⟨miss,rest⟩ := free
    obtain ⟨l,len,all⟩ := ih rest
    obtain ⟨r,short,ok⟩ := smaller div all miss
    exact ⟨r,by rw [List.length_cons]; omega,ok⟩

section
omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem chooseBasis (fs : List (X → K)) :
    ∃ bs, Independent bs ∧ (∀ g ∈ bs, g ∈ fs) ∧ ∀ g ∈ fs, span bs g := by
  induction fs with
  | nil => exact ⟨[],trivial,by simp,by simp⟩
  | cons f fs ih =>
    obtain ⟨bs,free,sub,generate⟩ := ih
    by_cases present : span bs f
    · refine ⟨bs,free,fun g hg => List.mem_cons_of_mem _ (sub g hg),?_⟩
      intro g hg
      rcases List.mem_cons.mp hg with rfl|h
      · exact present
      exact generate _ h
    refine ⟨f::bs,⟨present,free⟩,?_,?_⟩
    · intro g hg
      rcases List.mem_cons.mp hg with rfl|h
      · simp
      exact List.mem_cons_of_mem _ (sub g h)
    · intro g hg
      rcases List.mem_cons.mp hg with rfl|h
      · exact spanRead (by simp)
      exact liftSpan (fun _ hh => List.mem_cons_of_mem _ hh) (generate g h)

end

def steps : Word Y fs extra → Nat
  | .mass => 0
  | .read _ _ => 0
  | .test _ _ => 0
  | .step _ _ w => steps w+1

/-- Every entry of the auxiliary list is a fixed word over the original
actions and terminals. The auxiliary list itself is not a new menu. -/
def Generated (m : Kernel e Y K) (fs vs : List (X → K)) (k : Nat) :=
  ∀ f ∈ vs, ∃ w : Word Y fs (fun _ => False), value m w=f ∧ steps w ≤ k

theorem enlarge (div : Division K) (m : Kernel e Y K) (fs : List (X → K))
    (n : Nat) {vs l : List (X → K)} {k : Nat} (sub : ∀ f ∈ fs, f ∈ vs)
    (gen : Generated m fs vs k) (all : Supplement vs l) (size : l.length=n) :
    ∃ gs, (∀ f ∈ fs, f ∈ gs) ∧ Closed m gs ∧ Generated m fs gs (k+n) := by
  induction n generalizing vs l k with
  | zero =>
    have h := List.eq_nil_of_length_eq_zero size
    subst l
    exact ⟨vs,sub,fun _ _ _ _ => all _,gen⟩
  | succ n ih =>
    by_cases done : Closed m vs
    · refine ⟨vs,sub,done,?_⟩
      intro f hf
      obtain ⟨w,eq,len⟩ := gen f hf
      exact ⟨w,eq,by omega⟩
    obtain ⟨p,q,same,u,y,g,sel,bad⟩ := (failureIff div m vs).1 done
    have miss : ¬ span vs (pull m u y g) := fun a => bad (spanPredict a p q same)
    obtain ⟨r,short,cover⟩ := smaller div all miss
    have old : ∃ w : Word Y fs (fun _ => False), value m w=g ∧ steps w ≤ k := by
      rcases sel with eq|mem
      · exact ⟨.mass,eq.symm,Nat.zero_le k⟩
      exact gen g mem
    have more : Generated m fs (pull m u y g::vs) (k+1) := by
      intro h used
      rcases List.mem_cons.mp used with eq|mem
      · obtain ⟨w,hw,len⟩ := old
        exact ⟨.step u y w,by rw [value,hw,eq],by rw [steps]; omega⟩
      obtain ⟨w,hw,len⟩ := gen h mem
      exact ⟨w,hw,by omega⟩
    have inc : ∀ h ∈ fs, h ∈ pull m u y g::vs := fun h hh => List.mem_cons_of_mem _ (sub h hh)
    have smallerSize : r.length=n := by omega
    rw [show k+(n+1)=k+1+n by omega]
    exact ih inc more cover smallerSize

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem wordSpan {m : Kernel e Y K} {gs : List (X → K)}
    (inc : ∀ f ∈ fs, f ∈ gs) (cl : Closed m gs) (ce : Certified fs extra)
    (w : Word Y fs extra) : span gs (value m w) := by
  induction w with
  | mass => exact spanConst gs 1
  | read f h => exact spanRead (inc f h)
  | test f h => exact liftSpan inc (ce f h)
  | step u y w ih => exact cl u y _ ih

/-- Word-length bound for any fixed pair and any finite adaptive tree.
With bs returned by chooseBasis, r = bs.length+1 counts the independent
readings together with 1. The witness uses only the original controls,
reports, listed readings and the constant terminal. -/
theorem boundedWitness (div : Division K) (m : Kernel e Y K)
    {bs : List (X → K)} (free : Independent bs) (sub : ∀ f ∈ bs, f ∈ fs)
    (ce : Certified fs extra) (p q : Law e K) (t : Tree Y fs extra)
    (gap : forward m t p.weight ≠ forward m t q.weight) :
    ∃ w : Word Y fs (fun _ => False), steps w+bs.length+1 ≤ e.items.length ∧
      forward m (follow w) p.weight ≠ forward m (follow w) q.weight := by
  have ne : e.items ≠ [] := by
    intro empty
    have h := p.mass
    rw [empty,total] at h
    grind
  obtain ⟨l,len,base⟩ := basisSupplement div e ne free
  have all : Supplement fs l := by
    intro f
    apply liftSpan _ (base f)
    intro g hg
    rcases List.mem_append.mp hg with h|h
    · exact List.mem_append.mpr (.inl h)
    exact List.mem_append.mpr (.inr (sub g h))
  have start : Generated m fs fs 0 := fun f h => ⟨.read f h,rfl,Nat.le_refl _⟩
  obtain ⟨gs,inc,cl,gen⟩ := enlarge div m fs l.length (fun _ h => h) start all rfl
  obtain ⟨v,_,different⟩ := wordWitness m p q t gap
  rw [← forwardEq,← forwardEq,followEffect] at different
  apply Classical.byContradiction
  intro none
  apply different
  apply spanPredict (wordSpan inc cl ce v) p q
  rw [agreement]
  intro f hf
  obtain ⟨w,eq,bound⟩ := gen f hf
  rw [← eq]
  apply Classical.byContradiction
  intro unequal
  apply none
  refine ⟨w,by omega,?_⟩
  rw [← forwardEq,← forwardEq,followEffect]
  exact unequal

end Adaptive
end Retain

#print axioms Retain.Adaptive.predictIffSpan
#print axioms Retain.Adaptive.eventTree
#print axioms Retain.Adaptive.probabilityTree
#print axioms Retain.Adaptive.jointEffect
#print axioms Retain.Adaptive.allEffects
#print axioms Retain.Adaptive.branchIff
#print axioms Retain.Adaptive.menusIff
#print axioms Retain.Adaptive.adaptiveIff
#print axioms Retain.Adaptive.certifiedIff
#print axioms Retain.Adaptive.failureIff
#print axioms Retain.Adaptive.adjoint
#print axioms Retain.Adaptive.updateMass
#print axioms Retain.Adaptive.updateNonneg
#print axioms Retain.Adaptive.forwardEq
#print axioms Retain.Adaptive.forwardIff
#print axioms Retain.Adaptive.wordWitness
#print axioms Retain.Adaptive.wordsIff
#print axioms Retain.Adaptive.forwardBounds
#print axioms Retain.Adaptive.selectedRate
#print axioms Retain.Adaptive.nullReport
#print axioms Retain.Adaptive.protocolIff
#print axioms Retain.Adaptive.exchange
#print axioms Retain.Adaptive.basisSupplement
#print axioms Retain.Adaptive.chooseBasis
#print axioms Retain.Adaptive.enlarge
#print axioms Retain.Adaptive.boundedWitness
