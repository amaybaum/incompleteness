import Std

/-!
Reachable substitution for finite records with exact rational weights.
P may be a tagged union of joint laws at several interfaces and times.
B and Z are common alphabets padded by zero-weight replies where needed.
The observation vector is supplied independently of trees or record laws.
-/

namespace Joint

structure Alphabet (X : Type) where
  items : List X
  distinct : items.Nodup
  complete : ∀ x, x ∈ items

inductive Tree (U B V : Type) where
  | stop (v : V)
  | step (u : U) (next : B → Tree U B V)

structure Record (U B V Z : Type) where
  history : List (U × B)
  test : V
  reply : Z

abbrev Table (U B V Z : Type) := List (Record U B V Z × Rat)

structure Model (P G U B V Z : Type) where
  reports : Alphabet B
  replies : Alphabet Z
  reachable : P → Prop
  mass : P → Rat
  weight : P → G → Rat
  action : P → U → Prop
  terminal : P → V → Prop
  legal : P → Tree U B V → Prop
  update : P → U → B → P
  posterior : (p : P) → 0 < mass p → P
  read : P → V → Z → Rat

variable {P G U B V Z : Type} (M : Model P G U B V Z)

def Same (p q : P) : Prop :=
  M.mass p = M.mass q ∧ M.weight p = M.weight q

def Matched (p q : P) : Prop :=
  M.reachable p ∧ M.reachable q ∧ Same M p q

def Menu : Prop :=
  ∀ p q, Matched M p q →
    (∀ u, M.action p u ↔ M.action q u) ∧
    (∀ v, M.terminal p v ↔ M.terminal q v)

def Branch : Prop :=
  ∀ p q, Matched M p q → ∀ u, M.action p u → M.action q u →
    ∀ b, Same M (M.update p u b) (M.update q u b)

def Coverage : Prop :=
  ∀ p q, Matched M p q → ∀ v, M.terminal p v → M.terminal q v →
    ∀ z, M.read p v z = M.read q v z

def Normal (r : P) (h : 0 < M.mass r) : Prop :=
  M.reachable (M.posterior r h) ∧
  M.mass (M.posterior r h) = 1 ∧
  M.weight (M.posterior r h) = (fun i => M.weight r i / M.mass r)

def Closed : Prop :=
  ∀ p, M.reachable p → ∀ u, M.action p u →
    ∀ b (h : 0 < M.mass (M.update p u b)), Normal M (M.update p u b) h

/-- Local legal menus must include all residual resource constraints.
Zero outcomes do not require legal continuations. -/
structure Composition : Prop where
  stop : ∀ p, M.reachable p → ∀ v, M.legal p (.stop v) ↔ M.terminal p v
  step : ∀ p, M.reachable p → ∀ u next,
    M.legal p (.step u next) ↔ M.action p u ∧
      ∀ b (h : 0 < M.mass (M.update p u b)),
        M.legal (M.posterior (M.update p u b) h) (next b)

def tag (u : U) (b : B) (r : Rat) (x : Record U B V Z × Rat) :
    Record U B V Z × Rat :=
  (⟨(u,b) :: x.1.history, x.1.test, x.1.reply⟩, r * x.2)

def extend (u : U) (b : B) (r : P) (tail : P → Table U B V Z) : Table U B V Z :=
  if h : 0 < M.mass r then
    (tail (M.posterior r h)).map (tag u b (M.mass r))
  else []

def records : Tree U B V → P → Table U B V Z
  | .stop v, p => M.replies.items.map fun z => (⟨[],v,z⟩, M.read p v z)
  | .step u next, p => M.reports.items.flatMap fun b =>
      extend M u b (M.update p u b) (records (next b))

theorem normalized_match {p q : P} (same : Same M p q)
    {hp : 0 < M.mass p} {hq : 0 < M.mass q}
    (a : Normal M p hp) (b : Normal M q hq) :
    Matched M (M.posterior p hp) (M.posterior q hq) := by
  refine ⟨a.1,b.1,a.2.1.trans b.2.1.symm,?_⟩
  rw [a.2.2,b.2.2,same.2,same.1]

theorem transfer (menus : Menu M) (branches : Branch M)
    (closed : Closed M) (compose : Composition M) (tests : Coverage M)
    (t : Tree U B V) (p q : P) (h : Matched M p q) (leg : M.legal p t) :
    M.legal q t ∧ records M t p = records M t q := by
  induction t generalizing p q with
  | stop v =>
    have a := (compose.stop p h.1 v).mp leg
    have c := ((menus p q h).2 v).mp a
    refine ⟨(compose.stop q h.2.1 v).mpr c,?_⟩
    rw [records,records]
    apply List.map_congr_left
    intro z _
    rw [tests p q h v a c z]
  | step u next ih =>
    obtain ⟨a,cont⟩ := (compose.step p h.1 u next).mp leg
    have c := ((menus p q h).1 u).mp a
    have br := branches p q h u a c
    have lower (b : B) (hp : 0 < M.mass (M.update p u b))
        (hq : 0 < M.mass (M.update q u b)) :=
      ih b _ _ (normalized_match M (br b) (closed p h.1 u a b hp)
        (closed q h.2.1 u c b hq)) (cont b hp)
    constructor
    · apply (compose.step q h.2.1 u next).mpr
      refine ⟨c,?_⟩
      intro b hq
      have hp : 0 < M.mass (M.update p u b) := by rwa [(br b).1]
      exact (lower b hp hq).1
    · rw [records,records]
      apply congrArg (fun f => M.reports.items.flatMap f)
      funext b
      unfold extend
      by_cases hp : 0 < M.mass (M.update p u b)
      · have hq : 0 < M.mass (M.update q u b) := by rwa [← (br b).1]
        rw [dif_pos hp,dif_pos hq,(lower b hp hq).2,(br b).1]
      · have hq : ¬ 0 < M.mass (M.update q u b) := by rwa [← (br b).1]
        rw [dif_neg hp,dif_neg hq]

def total {X : Type} : List X → (X → Rat) → Rat
  | [], _ => 0
  | i::l, f => f i + total l f

def Valid {X : Type} (l : List (X × Rat)) (r : Rat) : Prop :=
  total l Prod.snd = r ∧ ∀ x ∈ l, 0 ≤ x.2

/-- Balance concerns individual instruments, never a continuation. -/
structure Balance : Prop where
  input : ∀ p, M.reachable p → 0 ≤ M.mass p ∧ M.mass p ≤ 1
  stop : ∀ p, M.reachable p → ∀ v, M.terminal p v →
    total M.replies.items (M.read p v) = M.mass p ∧ ∀ z, 0 ≤ M.read p v z
  step : ∀ p, M.reachable p → ∀ u, M.action p u →
    total M.reports.items (fun b => M.mass (M.update p u b)) = M.mass p ∧
      ∀ b, 0 ≤ M.mass (M.update p u b)

theorem total_map {X Y : Type} (l : List X) (f : X → Y) (g : Y → Rat) :
    total (l.map f) g = total l (fun x => g (f x)) := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [List.map_cons,total,ih]

theorem total_append {X : Type} (l k : List X) (g : X → Rat) :
    total (l ++ k) g = total l g + total k g := by
  induction l with
  | nil => simp only [List.nil_append,total,Rat.zero_add]
  | cons x l ih => simp only [List.cons_append,total,ih,Rat.add_assoc]

theorem valid_flat {X Y : Type} (l : List X) (f : X → List (Y × Rat))
    (g : X → Rat) (ok : ∀ x, Valid (f x) (g x)) :
    Valid (l.flatMap f) (total l g) := by
  constructor
  · induction l with
    | nil => rfl
    | cons x l ih => rw [List.flatMap_cons,total_append,(ok x).1,ih,total]
  · intro z hz
    obtain ⟨x,_,h⟩ := List.mem_flatMap.mp hz
    exact (ok x).2 z h

theorem valid_tag (u : U) (b : B) {r : Rat} (hr : 0 ≤ r)
    {l : Table U B V Z} (ok : Valid l 1) :
    Valid (l.map (tag u b r)) r := by
  constructor
  · have scale (k : Table U B V Z) :
        total (k.map (tag u b r)) Prod.snd = r * total k Prod.snd := by
      induction k with
      | nil => exact (Rat.mul_zero r).symm
      | cons x k ih => rw [List.map_cons,total,ih,total,Rat.mul_add]; rfl
    rw [scale,ok.1,Rat.mul_one]
  · intro z hz
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
    exact Rat.mul_nonneg hr (ok.2 x hx)

theorem valid_records (closed : Closed M) (compose : Composition M)
    (bal : Balance M) (t : Tree U B V) (p : P) (hp : M.reachable p)
    (leg : M.legal p t) : Valid (records M t p) (M.mass p) := by
  induction t generalizing p with
  | stop v =>
    have ok := bal.stop p hp v ((compose.stop p hp v).mp leg)
    rw [records]
    constructor
    · rw [total_map]
      exact ok.1
    · intro z hz
      obtain ⟨x,_,rfl⟩ := List.mem_map.mp hz
      exact ok.2 x
  | step u next ih =>
    obtain ⟨a,cont⟩ := (compose.step p hp u next).mp leg
    have ok := bal.step p hp u a
    rw [records,← ok.1]
    apply valid_flat
    intro b
    unfold extend
    by_cases pos : 0 < M.mass (M.update p u b)
    · have norm := closed p hp u a b pos
      have later := ih b _ norm.1 (cont b pos)
      rw [norm.2.1] at later
      rw [dif_pos pos]
      exact valid_tag u b (ok.2 b) later
    · rw [dif_neg pos]
      exact ⟨Rat.le_antisymm (ok.2 b) (Rat.not_lt.mp pos),by simp⟩

/-- Equality of legal trees and their entire ordered weighted record tables.
Physical use still requires a faithful joint model of instruments and cuts. -/
theorem reachable_joint_records (menus : Menu M) (branches : Branch M)
    (closed : Closed M) (compose : Composition M) (tests : Coverage M)
    (bal : Balance M) (p q : P) (h : Matched M p q) (t : Tree U B V) :
    (M.legal p t ↔ M.legal q t) ∧
    (M.legal p t → records M t p = records M t q ∧
      Valid (records M t p) (M.mass p) ∧ Valid (records M t q) (M.mass q)) := by
  have back : Matched M q p := ⟨h.2.1,h.1,h.2.2.1.symm,h.2.2.2.symm⟩
  have f := transfer M menus branches closed compose tests t p q h
  have g := transfer M menus branches closed compose tests t q p back
  refine ⟨⟨fun l => (f l).1,fun l => (g l).1⟩,?_⟩
  intro l
  exact ⟨(f l).2,valid_records M closed compose bal t p h.1 l,
    valid_records M closed compose bal t q h.2.1 (f l).1⟩

end Joint
#print axioms Joint.normalized_match
#print axioms Joint.transfer
#print axioms Joint.valid_records
#print axioms Joint.reachable_joint_records

namespace Joint

variable {P G U B V Z : Type} (M : Model P G U B V Z)

/-! Optional converse. This uses stronger, physical access hypotheses. -/

def coord (p : P) : Option G → Rat
  | none => M.mass p
  | some g => M.weight p g

/-- Each coordinate, including a tally, has a uniform legal terminal
whose one distinguished reply realizes the coordinate. Null outputs carry
zero weights. These hypotheses are not needed for forward substitution. -/
structure Access where
  test : Option G → V
  yes : Option G → Z
  offered : ∀ p, M.reachable p → ∀ i, M.terminal p (test i)
  reads : ∀ p, M.reachable p → ∀ i, M.read p (test i) (yes i) = coord M p i
  null : ∀ p, M.reachable p → ∀ u, M.action p u → ∀ b, M.mass (M.update p u b) = 0 →
    ∀ g, M.weight (M.update p u b) g = 0

def Equivalent : Prop :=
  ∀ p q, Matched M p q → ∀ t, (M.legal p t ↔ M.legal q t) ∧
    (M.legal p t → records M t p = records M t q)

theorem total_isolate {X : Type} [DecidableEq X] (a : Alphabet X)
    (x : X) (f : X → Rat) :
    total a.items (fun y => if y = x then f y else 0) = f x := by
  have go (l : List X) (nd : l.Nodup) :
      total l (fun y => if y = x then f y else 0) = if x ∈ l then f x else 0 := by
    induction l with
    | nil => simp [total]
    | cons y l ih =>
      obtain ⟨miss,ok⟩ := List.nodup_cons.mp nd
      rw [total,ih ok]
      by_cases e : y = x
      · subst y
        simp [miss,Rat.add_zero]
      · simp [e,Ne.symm e,Rat.zero_add]
  rw [go a.items a.distinct,if_pos (a.complete x)]

theorem total_flat {X Y : Type} (l : List X) (f : X → List Y) (g : Y → Rat) :
    total (l.flatMap f) g = total l (fun x => total (f x) g) := by
  induction l with
  | nil => rfl
  | cons x l ih => rw [List.flatMap_cons,total_append,ih,total]

theorem total_zero {X : Type} (l : List X) :
    total l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons x l ih => rw [total,ih,Rat.zero_add]

theorem undo {r : P} {pos : 0 < M.mass r} (n : Normal M r pos) (i : Option G) :
    M.mass r * coord M (M.posterior r pos) i = coord M r i := by
  cases i with
  | none => rw [coord,coord,n.2.1,Rat.mul_one]
  | some g =>
    rw [coord,coord,n.2.2,Rat.mul_comm]
    exact Rat.div_mul_cancel (by intro eq; rw [eq] at pos; exact (by decide : ¬ (0:Rat) < 0) pos)

section
variable [DecidableEq B] [DecidableEq Z]

def firstReply (b : B) (z : Z) (x : Record U B V Z × Rat) : Rat :=
  if x.1.history.head?.map Prod.snd = some b then
    if x.1.reply = z then x.2 else 0
  else 0

omit [DecidableEq B] in
theorem recover_terminal (p : P) (v : V) (z : Z) :
    total (records M (.stop v) p) (fun x => if x.1.reply = z then x.2 else 0) =
      M.read p v z := by
  rw [records,total_map]
  exact total_isolate M.replies z (M.read p v)

theorem recover_branch (a : Access M) (closed : Closed M) (bal : Balance M)
    (p : P) (hp : M.reachable p) (u : U) (hu : M.action p u) (b : B) (i : Option G) :
    total (records M (.step u (fun _ => .stop (a.test i))) p)
      (firstReply b (a.yes i)) = coord M (M.update p u b) i := by
  rw [records,total_flat]
  refine Eq.trans ?_ (total_isolate M.reports b (fun c => coord M (M.update p u c) i))
  apply congrArg (total M.reports.items)
  funext c
  unfold extend
  by_cases pos : 0 < M.mass (M.update p u c)
  · rw [dif_pos pos,total_map,records,total_map]
    by_cases eq : c = b
    · subst c
      simp only [firstReply,tag,List.head?_cons,Option.map_some,if_true]
      have n := closed p hp u hu b pos
      refine Eq.trans (total_isolate M.replies (a.yes i)
        (fun z => M.mass (M.update p u b) * M.read (M.posterior (M.update p u b) pos)
          (a.test i) z)) ?_
      rw [a.reads _ n.1 i]
      exact undo M n i
    · simp only [firstReply,tag,List.head?_cons,Option.map_some,Option.some.injEq,
        if_neg eq,total_zero]
  · rw [dif_neg pos,total]
    have zero := Rat.le_antisymm (Rat.not_lt.mp pos) ((bal.step p hp u hu).2 c)
    by_cases eq : c = b
    · rw [if_pos eq]
      cases i with
      | none => exact zero.symm
      | some g => exact (a.null p hp u hu c zero g).symm
    · rw [if_neg eq]

theorem reachable_iff (a : Access M) (closed : Closed M)
    (compose : Composition M) (bal : Balance M) :
    Equivalent M ↔ Menu M ∧ Branch M ∧ Coverage M := by
  constructor
  · intro eq
    have available (p : P) (hp : M.reachable p) (u : U) (i : Option G) :
        M.legal p (.step u (fun _ => .stop (a.test i))) ↔ M.action p u := by
      rw [compose.step p hp]
      refine ⟨And.left,fun hu => ⟨hu,?_⟩⟩
      intro b pos
      have reach := (closed p hp u hu b pos).1
      exact (compose.stop _ reach _).mpr (a.offered _ reach i)
    refine ⟨?_,?_,?_⟩
    · intro p q h
      constructor
      · intro u
        exact (available p h.1 u none).symm.trans
          ((eq p q h _).1.trans (available q h.2.1 u none))
      · intro v
        exact (compose.stop p h.1 v).symm.trans
          ((eq p q h _).1.trans (compose.stop q h.2.1 v))
    · intro p q h u up uq b
      have each (i : Option G) : coord M (M.update p u b) i = coord M (M.update q u b) i := by
        rw [← recover_branch M a closed bal p h.1 u up b i,
            ← recover_branch M a closed bal q h.2.1 u uq b i,
            (eq p q h _).2 ((available p h.1 u i).mpr up)]
      exact ⟨each none,funext (fun g => each (some g))⟩
    · intro p q h v vp _ z
      rw [← recover_terminal M p v z,← recover_terminal M q v z,
          (eq p q h _).2 ((compose.stop p h.1 v).mpr vp)]
  · rintro ⟨menus,branches,tests⟩ p q h t
    have r := reachable_joint_records M menus branches closed compose tests bal p q h t
    exact ⟨r.1,fun l => (r.2 l).1⟩

end
end Joint

#print axioms Joint.recover_branch
#print axioms Joint.reachable_iff

namespace Joint

/-!
An independent scoring rule transfers under a single-run law of total
expectation. This separates the physical composition assumption from
tree legality. Scores are analysis of already observed records.
-/

variable {P G U B V Z : Type} (M : Model P G U B V Z)

abbrev Scoring (P U B V Z : Type) :=
  Tree U B V → P → (Record U B V Z → Rat) → Rat

def prepend (u : U) (b : B) (x : Record U B V Z) : Record U B V Z :=
  ⟨(u,b) :: x.history,x.test,x.reply⟩

def score (l : Table U B V Z) (f : Record U B V Z → Rat) : Rat :=
  total l (fun x => x.2 * f x.1)

structure Realizes (run : Scoring P U B V Z) : Prop where
  stop : ∀ p, M.reachable p → ∀ v, M.terminal p v → ∀ f,
    run (.stop v) p f =
      total M.replies.items (fun z => M.read p v z * f ⟨[],v,z⟩)
  step : ∀ p, M.reachable p → ∀ u next, M.legal p (.step u next) → ∀ f,
    run (.step u next) p f = total M.reports.items (fun b =>
      if h : 0 < M.mass (M.update p u b) then
        M.mass (M.update p u b) *
          run (next b) (M.posterior (M.update p u b) h) (fun x => f (prepend u b x))
      else 0)

theorem score_tag (l : Table U B V Z) (u : U) (b : B) (r : Rat)
    (f : Record U B V Z → Rat) :
    score (l.map (tag u b r)) f = r * score l (fun x => f (prepend u b x)) := by
  unfold score
  induction l with
  | nil => exact (Rat.mul_zero r).symm
  | cons x l ih =>
    rw [List.map_cons,total,ih,total,Rat.mul_add]
    unfold tag prepend
    simp only [Rat.mul_assoc]

theorem realize_table (closed : Closed M) (compose : Composition M)
    {run : Scoring P U B V Z} (real : Realizes M run)
    (t : Tree U B V) (p : P) (hp : M.reachable p) (leg : M.legal p t)
    (f : Record U B V Z → Rat) :
    run t p f = score (records M t p) f := by
  induction t generalizing p f with
  | stop v =>
    rw [real.stop p hp v ((compose.stop p hp v).mp leg),records,score,total_map]
  | step u next ih =>
    obtain ⟨a,cont⟩ := (compose.step p hp u next).mp leg
    rw [real.step p hp u next leg,records,score,total_flat]
    apply congrArg (total M.reports.items)
    funext b
    unfold extend
    by_cases pos : 0 < M.mass (M.update p u b)
    · rw [dif_pos pos,dif_pos pos,ih b _ (closed p hp u a b pos).1 (cont b pos)]
      exact (score_tag _ _ _ _ _).symm
    · rw [dif_neg pos,dif_neg pos,total]

theorem realized_scores (menus : Menu M) (branches : Branch M)
    (closed : Closed M) (compose : Composition M) (tests : Coverage M)
    {run : Scoring P U B V Z} (real : Realizes M run)
    (p q : P) (h : Matched M p q) (t : Tree U B V) (leg : M.legal p t) :
    M.legal q t ∧ run t p = run t q := by
  obtain ⟨ok,same⟩ := transfer M menus branches closed compose tests t p q h leg
  refine ⟨ok,?_⟩
  funext f
  rw [realize_table M closed compose real t p h.1 leg,
      realize_table M closed compose real t q h.2.1 ok,same]

end Joint

#print axioms Joint.realize_table
#print axioms Joint.realized_scores
