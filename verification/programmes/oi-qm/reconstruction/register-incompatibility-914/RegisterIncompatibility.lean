import Std

/-!
# Keeping a record through a second write

All readouts use one answer per view. Include a phase in a view only
when it is readable. Histories can include any hidden state. Quantitative
bounds use lists of distinct old labels and delivered symbols on one tape.
No cardinality assumption on a universe outside these interfaces.
-/

namespace Register

def One {X V : Type} (f : X → V) : Prop := ∀ ⦃x x'⦄, f x = f x' → x = x'

section Samples

variable {I V X : Type}

/-- Pool *all* samples addressed to the same physical reader. -/
def Fits (v : I → V) (x : I → X) : Prop :=
  ∀ i j, v i = v j → x i = x j

theorem fits_of_read {v : I → V} {x : I → X} (r : V → X)
    (ok : ∀ i, r (v i) = x i) : Fits v x := by
  intro i j eq
  rw [← ok i, ← ok j, eq]

/-- The fixed-view baseline, using the support test of MeasRec. -/
theorem read_of_fits [Nonempty X] {v : I → V} {x : I → X} (h : Fits v x) :
    ∃ r : V → X, ∀ i, r (v i) = x i := by
  classical
  refine ⟨fun t => if a : ∃ i, v i = t then x a.choose else Classical.ofNonempty, ?_⟩
  intro i
  have p : ∃ j, v j = v i := ⟨i, rfl⟩
  simp only [dif_pos p]
  exact h _ _ p.choose_spec

theorem read_of_one [Nonempty X] {v : X → V} (h : One v) :
    ∃ r : V → X, ∀ i, r (v i) = i :=
  read_of_fits (x := id) fun _ _ p => h p

end Samples

section Envelope

variable {X E K Y Z V : Type}

/-- Local permissions only. No successful decoder or common programming
    assumption is part of the envelope. -/
structure Envelope (E K Y Z V : Type) where
  archive : E → K → V → Prop
  allows : E → K → (Y → Z) → Prop

/-- A partial selection, with one entire response at each selected pair. -/
structure Selection (d : Envelope E K Y Z V) where
  live : E → K → Prop
  word : E → K → Y → Z
  legal : ∀ e k, live e k → d.allows e k (word e k)
  agree : ∀ e k k' y y', live e k → live e k' →
    word e k y = word e k' y' → y = y'

/-- An embedding in the union of visible archive states. The side key
    need not be visible there. For finite sets this says N ≤ C. -/
def Room (d : Envelope E K Y Z V) (X : Type) : Prop :=
  ∃ (s : Selection d) (v : X → V), One v ∧
    ∀ x, ∃ e k, s.live e k ∧ d.archive e k (v x)

variable {d : Envelope E K Y Z V}

/-- No restriction on the variation of w across old starts with equal
    (e,k). Use any one reachable archive sample per old start. -/
theorem room_necessary (e : X → E) (k : X → K) (w : X → Y → Z) (v : X → V)
    (covers : ∀ x, d.archive (e x) (k x) (v x))
    (legal : ∀ x, d.allows (e x) (k x) (w x))
    (hold : One v) (decode : E → Z → Y)
    (write : ∀ x y, decode (e x) (w x y) = y) [Nonempty Z] : Room d X := by
  classical
  let live (a : E) (b : K) := ∃ x, e x = a ∧ k x = b
  let word (a : E) (b : K) := if p : live a b then w p.choose
    else fun _ => Classical.ofNonempty
  have ok : ∀ a b, live a b → d.allows a b (word a b) := by
    intro a b p
    simp only [word, dif_pos p]
    have h := legal p.choose
    rw [p.choose_spec.1, p.choose_spec.2] at h
    exact h
  have r : ∀ a b y, live a b → decode a (word a b y) = y := by
    intro a b y p
    simp only [word, dif_pos p]
    have h := write p.choose y
    rw [p.choose_spec.1] at h
    exact h
  have agree : ∀ a b b' y y', live a b → live a b' →
      word a b y = word a b' y' → y = y' := by
    intro a b b' y y' p p' eq
    exact (r a b y p).symm.trans ((congrArg (decode a) eq).trans (r a b' y' p'))
  exact ⟨⟨live, word, ok, agree⟩, v, hold,
    fun x => ⟨e x, k x, ⟨x, rfl, rfl⟩, covers x⟩⟩

/-- The promised primitive loader has a paid phase tag. All earlier
    archive samples display the old code, all later ones the loaded view.
    It exposes the full pair to R. No assumption of exact decoding. -/
structure Loader (d : Envelope E K Y Z V) (X : Type) where
  pick : Selection d
  e : X → E
  k : X → K
  v : X → V
  ready : ∀ x, pick.live (e x) (k x) ∧ d.archive (e x) (k x) (v x)

def Loader.hObs (a : Loader d X) (x : X) (late : Bool) : Sum X V :=
  if late then .inr (a.v x) else .inl x

def Loader.rObs (a : Loader d X) (x : X) (y : Y) : E × Z :=
  (a.e x, a.pick.word (a.e x) (a.k x) y)

theorem room_sufficient [Nonempty X] [Nonempty Y] (h : Room d X) :
    ∃ (a : Loader d X) (hr : Sum X V → X) (ur : E × Z → Y),
      (∀ x late, hr (a.hObs x late) = x) ∧ (∀ x y, ur (a.rObs x y) = y) := by
  classical
  obtain ⟨s,v,inj,hv⟩ := h
  let a : Loader d X := ⟨s, fun x => (hv x).choose,
    fun x => (hv x).choose_spec.choose, v, fun x => (hv x).choose_spec.choose_spec⟩
  obtain ⟨r,ok⟩ := read_of_one inj
  have fit : Fits (fun t : X × Y => a.rObs t.1 t.2) Prod.snd := by
    rintro ⟨x,y⟩ ⟨x',y'⟩ he
    obtain ⟨l,u⟩ := Prod.mk.inj he
    change a.e x = a.e x' at l
    change a.pick.word (a.e x) (a.k x) y = a.pick.word (a.e x') (a.k x') y' at u
    rw [l] at u
    exact a.pick.agree _ _ _ _ _ (l ▸ (a.ready x).1) (a.ready x').1 u
  obtain ⟨ur,uur⟩ := read_of_fits fit
  refine ⟨a, Sum.elim id r, ur, ?_, fun x y => uur (x,y)⟩
  intro x late
  cases late
  · rfl
  · exact ok x

theorem equal_saturated {a b : Y → Z} (dec : Z → Y)
    (ra : ∀ y, dec (a y) = y) (rb : ∀ y, dec (b y) = y)
    (onto : ∀ z, ∃ y, a y = z) : ∀ y, a y = b y := by
  intro y
  obtain ⟨t,h⟩ := onto (b y)
  have eq := ra t
  rw [h,rb] at eq
  exact eq.symm ▸ h

end Envelope

/-! ## One scheduled contact on an abelian alphabet -/

/-- Minimal presentation of an additive group for this standalone file. -/
structure Law (A : Type) where
  o : A
  add : A → A → A
  neg : A → A
  comm : ∀ a b, add a b = add b a
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  zero : ∀ a, add a o = a
  inv : ∀ a, add a (neg a) = o

namespace Law

variable {A : Type} (g : Law A)

def sub (x y : A) := g.add x (g.neg y)

theorem left (x : A) : g.add g.o x = x := by rw [g.comm, g.zero]

theorem undo (x y : A) : g.sub (g.add x y) y = x := by
  unfold sub
  rw [g.assoc, g.inv, g.zero]

theorem redo (x y : A) : g.add (g.sub x y) y = x := by
  unfold sub
  rw [g.assoc, g.comm (g.neg y), g.inv, g.zero]

theorem shift (x a b : A) : g.add x (g.sub a b) = g.sub (g.add x a) b :=
  (g.assoc _ _ _).symm

theorem cancel (x y u : A) (he : g.add x u = g.add y u) : x = y :=
  (g.undo x u).symm.trans ((congrArg (fun a => g.sub a u) he).trans (g.undo y u))

variable (f : A → A)

/-- Constant increment, measured on the isolated contact. -/
def Period (d : A) : Prop := ∃ v, ∀ t, f (g.add t d) = g.add (f t) v

theorem neutral : g.Period f g.o := ⟨g.o, fun t => by rw [g.zero, g.zero]⟩

theorem combine {a b : A} (ha : g.Period f a) (hb : g.Period f b) :
    g.Period f (g.add a b) := by
  obtain ⟨u,p⟩ := ha
  obtain ⟨v,q⟩ := hb
  exact ⟨g.add u v, fun t => by rw [← g.assoc, q, p, g.assoc]⟩

theorem reverse {a : A} (ha : g.Period f a) : g.Period f (g.neg a) := by
  obtain ⟨v,p⟩ := ha
  refine ⟨g.neg v, fun t => ?_⟩
  have h := p (g.sub t a)
  rw [g.redo] at h
  calc
    _ = g.sub (g.add (f (g.sub t a)) v) v := (g.undo _ _).symm
    _ = _ := congrArg (fun w => g.sub w v) h.symm

theorem diff {a b : A} (ha : g.Period f a) (hb : g.Period f b) :
    g.Period f (g.sub a b) := g.combine f ha (g.reverse f hb)

def act (k u y : A) := g.add (f (g.add y k)) u

theorem period_of_match {k l u v : A}
    (eq : ∀ y, g.act f k u y = g.act f l v y) :
    g.Period f (g.sub k l) := by
  refine ⟨g.sub v u, fun t => ?_⟩
  have h := eq (g.sub t l)
  have p : g.add (g.sub t l) k = g.add t (g.sub k l) := by
    unfold sub
    rw [g.assoc, g.comm (g.neg l)]
  unfold act at h
  rw [g.redo, p] at h
  rw [g.shift (f t) v u, ← h, g.undo]

theorem match_of_period {k l : A} (p : g.Period f (g.sub k l)) :
    ∃ u, ∀ y, g.act f k u y = f (g.add y l) := by
  obtain ⟨v,hv⟩ := p
  refine ⟨g.neg v, fun y => ?_⟩
  have h := hv (g.add y l)
  rw [g.assoc, g.comm l, g.redo] at h
  unfold act
  rw [h]
  exact g.undo _ _

/-- Either reserve distinct translation classes for all helper tags, or
    use the tags to cover every possible residual. -/
theorem centres {E : Type} [Nonempty A] (tags : List E) :
    ∃ a : E → A,
      (∀ i ∈ tags, ∀ j ∈ tags, g.Period f (g.sub (a i) (a j)) → i = j) ∨
      (∀ k, ∃ i ∈ tags, g.Period f (g.sub k (a i))) := by
  classical
  induction tags with
  | nil => exact ⟨fun _ => g.o, Or.inl (by simp)⟩
  | cons e es ih =>
    obtain ⟨a,h⟩ := ih
    by_cases full : ∀ k, ∃ i ∈ es, g.Period f (g.sub k (a i))
    · refine ⟨a, Or.inr fun k => ?_⟩
      obtain ⟨i,hi,eq⟩ := full k
      exact ⟨i, List.mem_cons_of_mem _ hi, eq⟩
    have distinct := h.resolve_right full
    by_cases he : e ∈ es
    · have mem : ∀ i ∈ e :: es, i ∈ es := by
        intro i hi
        rcases List.mem_cons.mp hi with eq | ht
        · exact eq.symm ▸ he
        · exact ht
      exact ⟨a, Or.inl fun i hi j hj => distinct i (mem i hi) j (mem j hj)⟩
    obtain ⟨k,hk⟩ := Classical.not_forall.mp full
    let c (i : E) := if i = e then k else a i
    have tail : ∀ i ∈ es, c i = a i := by
      intro i hi
      exact if_neg (fun h : i = e => he (h ▸ hi))
    refine ⟨c, Or.inl ?_⟩
    intro i hi j hj p
    rcases List.mem_cons.mp hi with ie | hi' <;>
      rcases List.mem_cons.mp hj with je | hj'
    · exact ie.trans je.symm
    · rw [tail _ hj', ie] at p
      exact (hk ⟨j,hj',by simpa [c] using p⟩).elim
    · rw [tail _ hi', je] at p
      have p' := g.reverse f p
      have idn (x y : A) : g.neg (g.sub x y) = g.sub y x := by
        apply g.cancel _ _ (g.sub x y)
        rw [g.comm, g.inv]
        unfold sub
        rw [g.assoc, ← g.assoc (g.neg x), g.comm (g.neg x), g.inv, g.left, g.inv]
      rw [idn] at p'
      exact (hk ⟨i,hi',by simpa [c] using p'⟩).elim
    · rw [tail _ hi', tail _ hj'] at p
      exact distinct _ hi' _ hj' p

end Law

/-! ## Physical contacts and all required cuts

An occupied service with prepared banks. The controller is addressed by
the first inscription until the exchange. A phase advances unconditionally.
No extra controller read port is available to either local decoder.
-/
namespace Contact

variable {A X B E : Type}

structure Program (X A B E : Type) where
  k : X → A
  b : X → B
  e : X → E
  u : X → A

structure State (A B E : Type) where
  h : A
  r : A
  l : A
  b : B
  e : E

def State.hr (s : State A B E) : State A B E := {s with h := s.r, r := s.h}
def State.rl (s : State A B E) : State A B E := {s with r := s.l, l := s.r}
def State.views (s : State A B E) := ((s.b,s.h), (s.e,s.r))

inductive Cut where
  | first | commit | incoming | mixed | changed | offset | transfer | due
  deriving DecidableEq

variable (g : Law A) (f : A → A) (code : X → A)
  (b₀ : B) (e₀ : E) (p : Program X A B E)

def ready : State A B E := ⟨g.o, g.o, g.o, b₀, e₀⟩

/-- Any transposition taking the prepared value to the desired one is paid. -/
noncomputable def move {T : Type} (a b t : T) : T := by
  classical
  exact if t = a then b else if t = b then a else t

theorem moves {T : Type} (a b : T) : move a b a = b := by simp [move]

theorem restore {T : Type} (a b t : T) : move a b (move a b t) = t := by
  classical
  by_cases h : t = a
  · subst t
    by_cases e : b = a <;> simp [move,e]
  by_cases h' : t = b
  · subst t
    simp [move,h]
  simp [move,h,h']

/-- The x-indexed controller may equivalently be addressed through the
    local inscription. There is one table even off the occupied support. -/
theorem addressed [Nonempty X] (inj : One code) {T : Type} (table : X → T) :
    ∃ gate : A → T, ∀ x, gate (code x) = table x := by
  obtain ⟨r,hr⟩ := read_of_one inj
  exact ⟨fun a => table (r a), fun x => congrArg table (hr x)⟩

noncomputable def run (x : X) (y : A) : Cut → State A B E
  | .first =>
    let s := ready g b₀ e₀
    {s with h := g.add s.h (code x), r := g.add s.r (code x)}
  | .commit =>
    let s := run x y .first
    {s with r := g.add (g.sub (p.k x) (code x)) s.r,
            b := move b₀ (p.b x) s.b, e := move e₀ (p.e x) s.e}
  | .incoming =>
    let s := run x y .commit
    {s with l := g.add s.l y}
  | .mixed =>
    let s := run x y .incoming
    {s with l := g.add s.l s.r}
  | .changed =>
    let s := run x y .mixed
    {s with l := f s.l}
  | .offset =>
    let s := run x y .changed
    {s with l := g.add s.l (p.u x)}
  | .transfer => (run x y .offset).hr
  | .due => (run x y .transfer).rl
termination_by t => match t with
  | .first => 0 | .commit => 1 | .incoming => 2 | .mixed => 3
  | .changed => 4 | .offset => 5 | .transfer => 6 | .due => 7

noncomputable def history (x : X) (y : A) := run g f code b₀ e₀ p x y

local notation "tr" => history g f code b₀ e₀ p

theorem inscription (x : X) (y : A) :
    (tr x y .first).views = ((b₀,code x),(e₀,code x)) := by
  simp [history, run, State.views, ready, g.left]

theorem commitment (x : X) (y : A) :
    tr x y .commit = ⟨code x,p.k x,g.o,p.b x,p.e x⟩ := by
  simp [history, run, ready, g.left, g.redo, moves]

theorem prior (x : X) (y y' : A) (t : Cut) (ht : t ≠ .due) :
    (tr x y t).views = (tr x y' t).views := by
  cases t <;> first | exact (ht rfl).elim | simp only [history, run, State.views, State.hr]

theorem exchange (x : X) (y : A) :
    tr x y .transfer = ⟨p.k x, code x, g.act f (p.k x) (p.u x) y, p.b x, p.e x⟩ := by
  simp [history, run, ready, g.left, g.redo, moves, State.hr, Law.act]

theorem terminal (x : X) (y : A) :
    tr x y .due = ⟨p.k x, g.act f (p.k x) (p.u x) y, code x, p.b x, p.e x⟩ := by
  simp [history, run, ready, g.left, g.redo, moves, State.hr, State.rl, Law.act]

def Retain : Prop :=
  ∃ read : Cut → B → A → X, ∀ x y t, read t (tr x y t).b (tr x y t).h = x

def Receive : Prop :=
  ∃ read : E → A → A, ∀ x y, read (tr x y .due).e (tr x y .due).r = y

theorem retain_needs (h : Retain g f code b₀ e₀ p) :
    One (fun x => (p.b x, p.k x)) := by
  obtain ⟨read,ok⟩ := h
  have h1 (x : X) := ok x g.o .due
  simp only [terminal] at h1
  exact fits_of_read (v := fun x => (p.b x,p.k x)) (x := id)
    (fun t => read .due t.1 t.2) h1

theorem retain_from [Nonempty X] (inj : One code) (h : One (fun x => (p.b x,p.k x))) :
    Retain g f code b₀ e₀ p := by
  obtain ⟨first,hf⟩ := read_of_one inj
  obtain ⟨last,hl⟩ := read_of_one h
  refine ⟨fun t b w => match t with
    | .transfer | .due => last (b,w)
    | _ => first w, ?_⟩
  intro x y t
  cases t <;> simp [history,run,ready,g.left,g.redo,moves,State.hr,State.rl,hf,hl]

theorem receive_needs (h : Receive g f code b₀ e₀ p) :
    ∃ read : E → A → A, ∀ x y, read (p.e x) (g.act f (p.k x) (p.u x) y) = y := by
  simpa only [Receive,terminal] using h

theorem receive_from (d : E → A → A)
    (h : ∀ x y, d (p.e x) (g.act f (p.k x) (p.u x) y) = y) :
    Receive g f code b₀ e₀ p := by
  exact ⟨d,fun x y => by rw [terminal]; exact h x y⟩

/-- Count by embedding, so overlaps among the tags' physical archive
    values must be handled explicitly in the implementation. -/
def Pack (X B E : Type) : Prop :=
  ∃ load : X → B × E × {d : A // g.Period f d}, One load

theorem possible_H [Nonempty X] (inj : One code) :
    ∃ prog : Program X A B E, Retain g f code b₀ e₀ prog := by
  refine ⟨⟨code,fun _ => b₀,fun _ => e₀,fun _ => g.o⟩, retain_from _ _ _ _ _ _ inj ?_⟩
  intro x y h
  exact inj (congrArg Prod.snd h)

theorem possible_U (inv : A → A) (ri : ∀ a, inv (f a) = a) :
    ∃ prog : Program X A B E, Receive g f code b₀ e₀ prog := by
  refine ⟨⟨fun _ => g.o,fun _ => b₀,fun _ => e₀,fun _ => g.o⟩,
    receive_from _ _ _ _ _ _ (fun _ => inv) ?_⟩
  intro x y
  simp [Law.act, g.zero, ri]

theorem onto (sur : ∀ w, ∃ t, f t = w) (k u z : A) :
    ∃ y, g.act f k u y = z := by
  obtain ⟨t,ht⟩ := sur (g.sub z u)
  exact ⟨g.sub t k, by rw [Law.act,g.redo,ht,g.redo]⟩

theorem same_class (sur : ∀ w, ∃ t, f t = w)
    (r : Receive g f code b₀ e₀ p) (x y : X) (h : p.e x = p.e y) :
    g.Period f (g.sub (p.k x) (p.k y)) := by
  obtain ⟨d,hd⟩ := receive_needs _ _ _ _ _ _ r
  have hb := hd x
  rw [h] at hb
  exact g.period_of_match f (equal_saturated (d (p.e y)) hb (hd y) (onto g f sur _ _))

/-- Necessity, with no claim that a counted word can be loaded. -/
theorem pack_needs (sur : ∀ w, ∃ t, f t = w)
    (h : Retain g f code b₀ e₀ p) (r : Receive g f code b₀ e₀ p) :
    Pack g f X B E := by
  classical
  have h1 := retain_needs _ _ _ _ _ _ h
  let c (e : E) := if t : ∃ x, p.e x = e then p.k t.choose else g.o
  have per (x : X) : g.Period f (g.sub (p.k x) (c (p.e x))) := by
    have t : ∃ y, p.e y = p.e x := ⟨x,rfl⟩
    simp only [c,dif_pos t]
    exact same_class _ _ _ _ _ _ sur r x t.choose t.choose_spec.symm
  refine ⟨fun x => (p.b x,p.e x,⟨_,per x⟩), ?_⟩
  intro i j eq
  obtain ⟨hb,hs⟩ := Prod.mk.inj eq
  obtain ⟨he,hv⟩ := Prod.mk.inj hs
  have hd := congrArg Subtype.val hv
  change g.sub (p.k i) (c (p.e i)) = g.sub (p.k j) (c (p.e j)) at hd
  rw [he] at hd
  exact h1 (Prod.ext hb (g.cancel _ _ _ hd))

/-- A single choice of maps installs all offsets, with no access to y. -/
theorem aligned [Nonempty X] (inj : One code)
    (inv : A → A) (ri : ∀ t, inv (f t) = t)
    (a : E → A) (b : X → B) (e : X → E) (k : X → A)
    (ok : One (fun x => (b x,k x)))
    (he : ∀ x, g.Period f (g.sub (k x) (a (e x)))) :
    ∃ prog : Program X A B E, Retain g f code b₀ e₀ prog ∧ Receive g f code b₀ e₀ prog := by
  have matchAll (x : X) := g.match_of_period f (he x)
  let prog : Program X A B E := ⟨k,b,e,fun x => (matchAll x).choose⟩
  refine ⟨prog,retain_from _ _ _ _ _ _ inj ok,
    receive_from _ _ _ _ _ _ (fun t z => g.sub (inv z) (a t)) ?_⟩
  intro x y
  change g.sub (inv (g.act f (k x) (matchAll x).choose y)) (a (e x)) = y
  rw [(matchAll x).choose_spec,ri,g.undo]

/-- Sufficiency, including tag banks larger than the number of classes. -/
theorem pack_from [Nonempty X] (inj : One code)
    (inv : A → A) (ri : ∀ a, inv (f a) = a)
    (tags : List E) (all : ∀ e, e ∈ tags) (pack : Pack g f X B E) :
    ∃ prog : Program X A B E, Retain g f code b₀ e₀ prog ∧ Receive g f code b₀ e₀ prog := by
  classical
  letI : Nonempty A := ⟨g.o⟩
  obtain ⟨a,ha⟩ := g.centres f tags
  rcases ha with distinct | cover
  · obtain ⟨load,hl⟩ := pack
    let d (x : X) := (load x).2.2.val
    let e (x : X) := (load x).2.1
    let k (x : X) := g.add (d x) (a (e x))
    have ok (x : X) : g.Period f (d x) := (load x).2.2.property
    refine aligned g f code b₀ e₀ inj inv ri a (fun x => (load x).1) e k ?_ ?_
    · intro i j hh
      obtain ⟨hb,hk⟩ := Prod.mk.inj hh
      change g.add (d i) (a (e i)) = g.add (d j) (a (e j)) at hk
      have le : g.sub (a (e i)) (a (e j)) = g.sub (d j) (d i) := by
        apply g.cancel _ _ (d i)
        have c : g.add (g.sub (a (e i)) (a (e j))) (d i) =
            g.sub (g.add (d i) (a (e i))) (a (e j)) := by rw [g.comm, g.shift]
        rw [c, hk, g.undo, g.redo]
      have he := distinct (e i) (all _) (e j) (all _) (le ▸ g.diff f (ok j) (ok i))
      rw [he] at hk
      exact hl (Prod.ext hb (Prod.ext he (Subtype.ext (g.cancel _ _ _ hk))))
    · intro x
      simp only [k, g.undo]
      exact ok x
  · let e := fun x => (cover (code x)).choose
    exact aligned g f code b₀ e₀ inj inv ri a (fun _ => b₀) e code
      (fun _ _ h => inj (congrArg Prod.snd h)) (fun x => (cover (code x)).choose_spec.2)

end Contact

namespace Contact

variable {A X B E : Type} (g : Law A) (f : A → A)
  (code : X → A) (b₀ : B) (e₀ : E)

theorem first_reads [Nonempty X] (inj : One code) (p : Program X A B E) :
    ∃ d : A → X, ∀ x y,
      d (run g f code b₀ e₀ p x y .first).h = x ∧
      d (run g f code b₀ e₀ p x y .first).r = x := by
  obtain ⟨d,h⟩ := read_of_one inj
  exact ⟨d,fun x y => by simp [run,ready,g.left,h]⟩

theorem conflict [Nonempty X] (inj : One code)
    (inv : A → A) (ri : ∀ a, inv (f a) = a) (sur : ∀ a, ∃ t, f t = a)
    (small : ¬ Pack g f X B E) :
    (∃ p : Program X A B E, Retain g f code b₀ e₀ p) ∧
    (∃ p : Program X A B E, Receive g f code b₀ e₀ p) ∧
    ¬ ∃ p : Program X A B E, Retain g f code b₀ e₀ p ∧ Receive g f code b₀ e₀ p := by
  refine ⟨possible_H _ _ _ _ _ inj, possible_U _ _ _ _ _ inv ri, ?_⟩
  rintro ⟨p,h,u⟩
  exact small (pack_needs _ _ _ _ _ _ sur h u)

/-- A single extra timely old slot at the receiving port changes the
    answer, even when the contact has no nonzero translation symmetry. -/
theorem lag_bypass [Nonempty X] (inj : One code)
    (inv : A → A) (ri : ∀ a, inv (f a) = a) :
    ∃ (p : Program X A B E) (d : A → A → A),
      Retain g f code b₀ e₀ p ∧ ∀ x y,
        d (history g f code b₀ e₀ p x y .transfer).r
          (history g f code b₀ e₀ p x y .due).r = y := by
  refine ⟨⟨code,fun _ => b₀,fun _ => e₀,fun _ => g.o⟩,fun w z => g.sub (inv z) w,
    retain_from _ _ _ _ _ _ inj (fun _ _ h => inj (congrArg Prod.snd h)), ?_⟩
  intro x y
  simp only [exchange, terminal, Law.act, g.zero, ri, g.undo]

end Contact

/-! ## Finite sums and the geometry of agreements -/
namespace Count

variable {T S : Type}

def tot (ts : List T) (f : T → Nat) := (ts.map f).sum

@[simp] theorem nil (f : T → Nat) : tot [] f = 0 := rfl

@[simp] theorem cons (t : T) (ts : List T) (f : T → Nat) :
    tot (t :: ts) f = f t + tot ts f := by simp [tot]

theorem const (xs : List T) (n : Nat) : tot xs (fun _ => n) = xs.length * n := by
  induction xs <;> simp [*,Nat.add_mul,Nat.add_comm]

theorem plus (xs : List T) (f g : T → Nat) :
    tot xs (fun i => f i + g i) = tot xs f + tot xs g := by
  induction xs <;> simp only [nil,cons, *] <;> omega

theorem scale (xs : List T) (n : Nat) (f : T → Nat) :
    tot xs (fun i => n * f i) = n * tot xs f := by
  induction xs <;> simp [*,Nat.mul_add]

theorem scaleR (xs : List T) (n : Nat) (f : T → Nat) :
    tot xs (fun i => f i * n) = tot xs f * n := by
  induction xs <;> simp [*,Nat.add_mul]

theorem reorder (xs : List T) (zs : List S) (f : T → S → Nat) :
    tot xs (fun i => tot zs (f i)) = tot zs (fun j => tot xs (fun i => f i j)) := by
  induction xs with
  | nil => simp [const]
  | cons a xs ih =>
    simp only [cons,ih,plus]

theorem mono {xs : List T} {f g : T → Nat} (h : ∀ i ∈ xs, f i ≤ g i) :
    tot xs f ≤ tot xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons t ts ih =>
    rw [cons,cons]
    exact Nat.add_le_add (h _ (by simp)) (ih fun i hi => h _ (by simp [hi]))

theorem ceiling {xs : List T} {f : T → Nat} {n : Nat} (h : ∀ i ∈ xs, f i ≤ n) :
    tot xs f ≤ xs.length * n := by
  have hh := mono (g := fun _ => n) h
  rw [const] at hh
  exact hh

open Classical in
noncomputable def bit (p : Prop) : Nat := if p then 1 else 0

theorem yes {p : Prop} (h : p) : bit p = 1 := by simp [bit,h]
theorem no {p : Prop} (h : ¬p) : bit p = 0 := by simp [bit,h]
theorem bit_le (p : Prop) : bit p ≤ 1 := by unfold bit; split <;> omega

noncomputable def num (xs : List T) (p : T → Prop) := tot xs (fun i => bit (p i))

theorem atMost (xs : List T) (p : T → Prop) : num xs p ≤ xs.length := by
  simpa only [num,Nat.mul_one] using
    (ceiling (xs := xs) (f := fun i => bit (p i)) fun i _ => bit_le (p i))

theorem best {S : Type} (eligible : S → Prop) (mass : S → Nat) (n : Nat)
    (start : ∃ s, eligible s) (bound : ∀ s, eligible s → mass s ≤ n) :
    ∃ s, eligible s ∧ ∀ t, eligible t → mass t ≤ mass s := by
  classical
  induction n with
  | zero =>
    obtain ⟨s,hs⟩ := start
    exact ⟨s,hs,fun t ht => Nat.le_trans (bound t ht) (Nat.zero_le _)⟩
  | succ n ih =>
    by_cases h : ∃ s, eligible s ∧ mass s = n + 1
    · obtain ⟨s,hs,he⟩ := h
      exact ⟨s,hs,fun t ht => he.symm ▸ bound t ht⟩
    apply ih
    intro s hs
    have hle := bound s hs
    have hn : mass s ≠ n + 1 := fun eq => h ⟨s,hs,eq⟩
    omega

/-- Cauchy for two disjoint pieces, avoiding division or chosen weights. -/
theorem join {a b m n p q : Nat} (ha : a*a ≤ m*p) (hb : b*b ≤ n*q) :
    (a+b)*(a+b) ≤ (m+n)*(p+q) := by
  have am (x y : Nat) : 4 * (x*y) ≤ (x+y)*(x+y) := by
    rcases Nat.le_total x y with h|h
    · obtain ⟨z,rfl⟩ := Nat.exists_eq_add_of_le h
      have eq : (x+(x+z))*(x+(x+z)) = 4*(x*(x+z))+z*z := by grind
      omega
    · obtain ⟨z,rfl⟩ := Nat.exists_eq_add_of_le h
      have eq : ((y+z)+y)*((y+z)+y) = 4*((y+z)*y)+z*z := by grind
      omega
  have cross : 2*(a*b) ≤ m*q+n*p := by
    have hs : (2*(a*b))*(2*(a*b)) ≤ (m*q+n*p)*(m*q+n*p) := by
      calc
        _ = 4*((a*a)*(b*b)) := by grind
        _ ≤ 4*((m*p)*(n*q)) := Nat.mul_le_mul_left 4 (Nat.mul_le_mul ha hb)
        _ = 4*((m*q)*(n*p)) := by ac_rfl
        _ ≤ _ := am _ _
    apply Classical.byContradiction
    intro h
    have lt := Nat.lt_of_not_ge h
    exact Nat.not_lt_of_ge hs (Nat.mul_self_lt_mul_self lt)
  rw [show (a+b)*(a+b) = a*a+b*b+2*(a*b) by grind,
    show (m+n)*(p+q) = m*p+n*q+(m*q+n*p) by grind]
  omega

theorem cauchy (xs : List T) (f : T → Nat) :
    tot xs f * tot xs f ≤ xs.length * tot xs (fun i => f i * f i) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [cons,cons,List.length_cons,Nat.add_comm xs.length]
    exact join (by simp) ih

theorem pairs (xs : List T) (zs : List S) (f : T → S → Nat) :
    tot zs (fun z => tot xs (fun x => f x z) * tot xs (fun i => f i z)) =
    tot xs (fun x => tot xs (fun i => tot zs (fun z => f x z * f i z))) := by
  have h := (reorder xs zs (fun x z => f x z * tot xs (fun i => f i z))).symm
  simp only [scaleR] at h
  refine h.trans ?_
  apply congrArg (tot xs)
  funext x
  rw [reorder xs zs (fun i z => f x z * f i z)]
  simp only [scale]

end Count

/-! ## A common attempt law

Index each row by delivered symbol, so want x z is the required input
label. Use this table for the uniform experiment when the physical maps
are permutations. The estimates themselves apply to any table satisfying
the stated agreement condition.
-/

structure Trial (X Y Z E D : Type) where
  tag : X → E
  cls : X → D
  want : X → Z → Y
  answer : E → Z → Option Y
  keep : X → Z → Prop

namespace Trial
open Count
variable {X Y Z E D : Type} (t : Trial X Y Z E D)

def hit (x : X) (z : Z) := t.answer (t.tag x) z = some (t.want x z)
def both (x : X) (z : Z) := t.keep x z ∧ t.hit x z
def live (x : X) := ∃ z, t.keep x z

/-- At most one class per tag among rows that can ever retain. -/
def band (p : X → Prop) :=
  (∀ x, p x → t.live x) ∧
  ∀ x i, p x → p i → t.tag x = t.tag i → t.cls x = t.cls i

def cap (xs : List X) (c : Nat) := ∀ p, t.band p → num xs p ≤ c

def separated (zs : List Z) (r : Nat) :=
  ∀ x i, t.tag x = t.tag i → t.cls x ≠ t.cls i →
    num zs (fun z => t.want x z = t.want i z) ≤ r

noncomputable def wins (xs : List X) (zs : List Z) :=
  tot xs (fun x => num zs (t.both x))

noncomputable def lossH (xs : List X) (zs : List Z) :=
  tot xs (fun x => num zs (fun z => ¬ t.keep x z))

noncomputable def lossU (xs : List X) (zs : List Z) :=
  tot xs (fun x => num zs (fun z => ¬ t.hit x z))

theorem agree {x i : X} {z : Z} (same : t.tag x = t.tag i)
    (a : t.hit x z) (b : t.hit i z) : t.want x z = t.want i z := by
  unfold hit at a b
  rw [same] at a
  exact Option.some.inj (a.symm.trans b)

theorem joint_zero {xs : List X} {zs : List Z} {c : Nat}
    (sep : t.separated zs 0) (capacity : t.cap xs c) :
    t.wins xs zs ≤ zs.length * min c xs.length := by
  classical
  unfold wins num
  rw [reorder]
  apply ceiling
  intro z hz
  have allow : t.band (fun x => t.both x z) := by
    refine ⟨fun x h => ⟨z,h.1⟩, ?_⟩
    intro x i a b eq
    apply Classical.byContradiction
    intro ne
    have h := sep x i eq ne
    let P := fun y => t.want x y = t.want i y
    have pos (ys : List Z) (hy : z ∈ ys) : 0 < num ys P := by
      unfold num
      induction ys with
      | nil => simp at hy
      | cons y ys ih =>
        rw [cons]
        rcases List.mem_cons.mp hy with eq'|mem
        · subst y
          rw [yes (show P z from t.agree eq a.2 b.2)]
          omega
        have := ih mem
        omega
    exact Nat.not_le_of_lt (pos _ hz) h
  exact Nat.le_min.mpr ⟨capacity _ allow,atMost xs (fun x => t.both x z)⟩

/-- The total receiving errors on two rows from different classes at
    the same key cover their inverse-response disagreements. -/
theorem two_rows {zs : List Z} {r : Nat} (sep : t.separated zs r)
    (x i : X) (same : t.tag x = t.tag i) (ne : t.cls x ≠ t.cls i) :
    zs.length ≤ r + (num zs (fun z => ¬t.hit x z) + num zs (fun z => ¬t.hit i z)) := by
  have h := sep x i same ne
  have sum : tot zs (fun _ => 1) ≤
      tot zs (fun z => bit (t.want x z = t.want i z) +
        (bit (¬t.hit x z) + bit (¬t.hit i z))) := by
    apply mono
    intro z _
    by_cases a : t.hit x z
    · by_cases b : t.hit i z
      · rw [yes (t.agree same a b)]; omega
      · rw [yes b]; omega
    · rw [yes a]; omega
  rw [const,Nat.mul_one,plus,plus] at sum
  exact Nat.le_trans sum (Nat.add_le_add_right h _)

/-- Integer form of the marginal trade. No perfect recovery premise. -/
theorem marginal {xs : List X} {zs : List Z} {r c d : Nat} (size : r + d = zs.length)
    (sep : t.separated zs r) (capacity : t.cap xs c) :
    d * (xs.length - min c xs.length) * zs.length ≤
      d * t.lossH xs zs + 2 * zs.length * t.lossU xs zs := by
  classical
  let err := fun x => num zs (fun z => ¬ t.hit x z)
  let miss := fun x => num zs (fun z => ¬ t.keep x z)
  let p := fun x => t.live x ∧ 2 * err x < d
  have allow : t.band p := by
    refine ⟨fun _ h => h.1, ?_⟩
    intro x i a b same
    apply Classical.byContradiction
    intro ne
    have hh : zs.length ≤ r + (err x + err i) := t.two_rows sep _ _ same ne
    have hx := a.2
    have hi := b.2
    omega
  have each (x : X) : d * zs.length ≤
      d * miss x + (2 * zs.length) * err x + d * zs.length * bit (p x) := by
    by_cases h : p x
    · rw [yes h,Nat.mul_one]; omega
    by_cases a : t.live x
    · have he : d ≤ 2 * err x := Nat.le_of_not_gt fun hn => h ⟨a,hn⟩
      have hle := Nat.mul_le_mul_right zs.length he
      rw [show 2 * err x * zs.length = 2 * zs.length * err x by ac_rfl] at hle
      omega
    · have hall (z : Z) : ¬ t.keep x z := fun v => a ⟨z,v⟩
      have hm : miss x = zs.length := by simp [miss,num,yes (hall _),const]
      rw [hm]; omega
  have s := mono (xs := xs) (f := fun _ => d * zs.length)
    (g := fun x => d * miss x + (2 * zs.length) * err x + d * zs.length * bit (p x))
    (fun x _ => each x)
  rw [const,plus,plus,scale,scale,scale] at s
  have bound : num xs p ≤ min c xs.length :=
    Nat.le_min.mpr ⟨capacity p allow,atMost xs p⟩
  have ub := Nat.mul_le_mul_left (d * zs.length) bound
  have rearr : d * (xs.length - min c xs.length) * zs.length =
      xs.length * (d * zs.length) - d * zs.length * min c xs.length := by
    rw [Nat.mul_comm d, Nat.mul_assoc,Nat.sub_mul,Nat.mul_comm (min c xs.length)]
  rw [rearr]
  change _ ≤ d * tot xs miss + 2 * zs.length * tot xs err
  unfold num at ub
  omega

/-- Bound common successful columns of two rows, allowing one row
    to sacrifice the archive on any subset of attempts. -/
theorem overlap {zs : List Z} {r d : Nat} (size : r + d = zs.length)
    (sep : t.separated zs r) (x i : X) (eq : t.tag x = t.tag i) :
    tot zs (fun z => bit (t.both x z) * bit (t.both i z)) ≤
      r + d * bit (t.live i ∧ t.cls x = t.cls i) := by
  by_cases ne : t.cls x ≠ t.cls i
  · refine Nat.le_trans ?_ (Nat.le_add_right _ _)
    refine Nat.le_trans ?_ (sep x i eq ne)
    apply mono
    intro z _
    by_cases a : t.both x z
    · by_cases b : t.both i z
      · rw [yes a,yes b,yes (t.agree eq a.2 b.2)]
        exact Nat.le_refl _
      · rw [no b,Nat.mul_zero]; omega
    · rw [no a,Nat.zero_mul]; omega
  have h := Classical.byContradiction ne
  by_cases active : t.live i
  · rw [yes (show t.live i ∧ t.cls x = t.cls i from ⟨active,h⟩),Nat.mul_one,size]
    have u := ceiling (xs := zs)
      (f := fun z => bit (t.both x z) * bit (t.both i z)) (n := 1)
      (fun z _ => Nat.mul_le_mul (bit_le _) (bit_le _))
    simpa using u
  · have hz (z : Z) : ¬ t.both i z := fun b => active ⟨z,b.1⟩
    simp [no (hz _),const]

theorem block {zs : List Z} {r d : Nat} (size : r + d = zs.length)
    (sep : t.separated zs r) (xs : List X)
    (uniform : ∀ x ∈ xs, ∀ i ∈ xs, t.tag x = t.tag i) :
    ∃ p, t.band p ∧
      t.wins xs zs * t.wins xs zs ≤
        xs.length * (zs.length * (r * xs.length + d * num xs p)) := by
  obtain ⟨p,hp,hmax⟩ := best t.band (num xs) xs.length
    ⟨fun _ => False,⟨fun _ h => h.elim,fun _ _ h => h.elim⟩⟩
    (fun p _ => atMost xs p)
  let a := fun x z => bit (t.both x z)
  have row (x : X) (hx : x ∈ xs) :
      tot xs (fun i => tot zs (fun z => a x z * a i z)) ≤
      r * xs.length + d * num xs p := by
    let c := fun i => t.live i ∧ t.cls x = t.cls i
    have ok : t.band c :=
      ⟨fun _ h => h.1,fun _ _ hi hj _ => hi.2.symm.trans hj.2⟩
    have h := mono (xs := xs) (f := fun i => tot zs (fun z => a x z * a i z))
      (g := fun i => r + d * bit (c i))
      (fun i hi => t.overlap size sep x i (uniform x hx i hi))
    rw [plus,const,scale,Nat.mul_comm xs.length r] at h
    exact Nat.le_trans h (Nat.add_le_add_left (Nat.mul_le_mul_left d (hmax c ok)) _)
  refine ⟨p,hp,?_⟩
  have sq := cauchy zs (fun z => tot xs (fun x => a x z))
  rw [pairs xs zs a] at sq
  have hw : t.wins xs zs = tot zs (fun z => tot xs (fun x => a x z)) :=
    reorder xs zs a
  rw [hw]
  refine Nat.le_trans sq ?_
  rw [Nat.mul_left_comm xs.length zs.length]
  exact Nat.mul_le_mul_left _ (ceiling row)

theorem divide (xs : List X) (p : X → Bool) (f : X → Nat) :
    tot xs f = tot (xs.filter p) f + tot (xs.filter (fun x => ! p x)) f := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases h : p x <;> simp [h,ih,Nat.add_left_comm,Nat.add_assoc]

theorem blocks {zs : List Z} {r d : Nat} (size : r + d = zs.length)
    (sep : t.separated zs r) (tags : List E) (xs : List X)
    (covers : ∀ x ∈ xs, t.tag x ∈ tags) :
    ∃ p, t.band p ∧
      t.wins xs zs * t.wins xs zs ≤
        xs.length * (zs.length * (r * xs.length + d * num xs p)) := by
  classical
  induction tags generalizing xs with
  | nil =>
    exact t.block size sep xs (fun x hx => by have := covers x hx; simp at this)
  | cons e es ih =>
    let test := fun x => decide (t.tag x = e)
    let l := xs.filter test
    let m := xs.filter fun x => !test x
    have lt (x : X) (hx : x ∈ l) : t.tag x = e := by
      simpa [test] using (List.mem_filter.mp hx).2
    have mt (x : X) (hx : x ∈ m) : t.tag x ≠ e := by
      simpa [test] using (List.mem_filter.mp hx).2
    obtain ⟨a,ha,la⟩ := t.block size sep l (fun x hx i hi => (lt x hx).trans (lt i hi).symm)
    have tail : ∀ x ∈ m, t.tag x ∈ es := by
      intro x hx
      exact (List.mem_cons.mp (covers x (List.mem_filter.mp hx).1)).resolve_left (mt x hx)
    obtain ⟨b,hb,mb⟩ := ih m tail
    let p := fun x => if t.tag x = e then a x else b x
    have eligible : t.band p := by
      constructor
      · intro x h
        by_cases he : t.tag x = e
        · exact ha.1 x (by simpa [p,he] using h)
        · exact hb.1 x (by simpa [p,he] using h)
      intro x i h k same
      by_cases he : t.tag i = e
      · exact ha.2 x i (by simpa [p,same,he] using h) (by simpa [p,he] using k) same
      · exact hb.2 x i (by simpa [p,same,he] using h) (by simpa [p,he] using k) same
    have length : xs.length = l.length + m.length := by
      simpa only [const,Nat.mul_one] using divide xs test (fun _ => 1)
    have count : num xs p = num l a + num m b := by
      have al (x : X) (hx : x ∈ l) : bit (p x) = bit (a x) := by simp [p, lt x hx]
      have bm (x : X) (hx : x ∈ m) : bit (p x) = bit (b x) := by simp [p, mt x hx]
      have eq1 : num l p = num l a :=
        Nat.le_antisymm (mono fun x h => Nat.le_of_eq (al x h)) (mono fun x h => Nat.le_of_eq (al x h).symm)
      have eq2 : num m p = num m b :=
        Nat.le_antisymm (mono fun x h => Nat.le_of_eq (bm x h)) (mono fun x h => Nat.le_of_eq (bm x h).symm)
      rw [← eq1,← eq2]
      exact divide xs test _
    have sum : t.wins xs zs = t.wins l zs + t.wins m zs := divide xs test _
    refine ⟨p,eligible,?_⟩
    rw [sum,length,count]
    refine Nat.le_trans (join la mb) ?_
    rw [← Nat.mul_add,Nat.mul_add r,Nat.mul_add d]
    exact Nat.le_of_eq (by ac_rfl)

/-- General joint bound. The cap hypothesis can use an outer envelope
    that ignores controller correlations. -/
theorem joint {xs : List X} {zs : List Z} {r c d : Nat} (size : r + d = zs.length)
    (sep : t.separated zs r) (capacity : t.cap xs c) :
    t.wins xs zs * t.wins xs zs ≤
      xs.length * zs.length * (r * xs.length + d * min c xs.length) := by
  obtain ⟨p,ok,h⟩ := t.blocks size sep (xs.map t.tag) xs
    (fun x hx => List.mem_map.mpr ⟨x,hx,rfl⟩)
  rw [Nat.mul_assoc]
  refine Nat.le_trans h (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ ?_))
  exact Nat.add_le_add_left (Nat.mul_le_mul_left _ (Nat.le_min.mpr
    ⟨capacity p ok,atMost xs p⟩)) _

end Trial

namespace Count

variable {X S A : Type}

/-- Selected rows can be charged injectively even if the charge map
    on rejected rows is arbitrary. A list with repeats overestimates. -/
theorem charged (xs : List X) (distinct : xs.Nodup) (p : X → Prop)
    (slots : List S) (address : X → S)
    (inpool : ∀ x, p x → address x ∈ slots)
    (apart : ∀ x j, p x → p j → address x = address j → x = j) :
    num xs p ≤ slots.length := by
  classical
  let scan := fun l : List X => (l.filter (fun x => decide (p x))).map address
  have ok : (scan xs).Nodup ∧ (scan xs).length = num xs p := by
    unfold num
    induction xs with
    | nil => simp [scan]
    | cons x xs ih =>
      obtain ⟨absent,nd⟩ := List.nodup_cons.mp distinct
      obtain ⟨ih₁,ih₂⟩ := ih nd
      by_cases h : p x
      · have fresh : address x ∉ scan xs := by
          intro hin
          obtain ⟨j,hj,eq⟩ := List.mem_map.mp hin
          obtain ⟨m,o⟩ := List.mem_filter.mp hj
          have eq' := apart j x (of_decide_eq_true o) h eq
          exact absent (eq' ▸ m)
        have step : scan (x :: xs) = address x :: scan xs := by simp [scan,h]
        rw [step, cons, List.length_cons, yes h, ih₂, Nat.add_comm 1]
        exact ⟨List.nodup_cons.mpr ⟨fresh,ih₁⟩,rfl⟩
      · have step : scan (x :: xs) = scan xs := by simp [scan,h]
        rw [step, cons, no h, Nat.zero_add]
        exact ⟨ih₁,ih₂⟩
  rw [← ok.2]
  apply ok.1.length_le_of_subset
  intro a ha
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
  exact inpool x (of_decide_eq_true (List.mem_filter.mp hx).2)

theorem size_filter (xs : List X) (p : X → Prop) [DecidablePred p] :
    (xs.filter (fun x => decide (p x))).length = num xs p := by
  unfold num
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : p x
    · simp [h,yes,ih,Nat.add_comm]
    · simp [h,no,ih]

theorem transfer (xs : List X) (nd : xs.Nodup) (p : X → Prop)
    (ys : List S) (q : S → Prop) (f : X → S) (inj : One f)
    (ex : ∀ s, s ∈ ys) (push : ∀ x, p x → q (f x)) :
    num xs p ≤ num ys q := by
  classical
  rw [← size_filter ys q]
  exact charged xs nd p _ f (fun x h => List.mem_filter.mpr
    ⟨ex _,decide_eq_true (push x h)⟩) (fun _ _ _ _ ht => inj ht)

theorem reindex (xs : List A) (nd : xs.Nodup) (ex : ∀ x, x ∈ xs)
    (w v : A → A) (left : ∀ x, v (w x) = x) (right : ∀ x, w (v x) = x)
    (g : A → A → Nat) :
    tot xs (fun y => g y (w y)) = tot xs (fun z => g (v z) z) := by
  have inj : One w := fun i j h => (left i).symm.trans ((congrArg v h).trans (left j))
  have nd' : (xs.map w).Nodup := List.Pairwise.map w (fun _ _ ne h => ne (inj h)) nd
  have same := (List.perm_ext_iff_of_nodup nd' nd).mpr
    (fun a => ⟨fun _ => ex _,fun _ => List.mem_map.mpr ⟨v a,ex _,right _⟩⟩)
  have sum := (same.map (fun z => g (v z) z)).sum_nat
  simpa only [tot,List.map_map,Function.comp_def,left] using sum

def grid (bs : List X) (es : List S) (ds : List A) : List (X × S × A) :=
  bs.flatMap fun b => es.flatMap fun e => ds.map fun d => (b,e,d)

theorem grid_size (bs : List X) (es : List S) (ds : List A) :
    (grid bs es ds).length = bs.length * (es.length * ds.length) := by
  have aux (b : X) : (es.flatMap fun e => ds.map fun d => (b,e,d)).length =
      es.length * ds.length := by
    induction es <;> simp [*,Nat.add_mul,Nat.add_comm]
  unfold grid
  induction bs <;> simp [*,Nat.add_mul,Nat.add_comm]

theorem mem_grid {bs : List X} {es : List S} {ds : List A} {x : X} {e : S} {d : A}
    (hx : x ∈ bs) (he : e ∈ es) (hd : d ∈ ds) : (x,e,d) ∈ grid bs es ds :=
  List.mem_flatMap.mpr ⟨x,hx,List.mem_flatMap.mpr ⟨e,he,List.mem_map.mpr ⟨d,hd,rfl⟩⟩⟩

end Count

namespace Law
open Count
variable {A : Type} (g : Law A) (f : A → A)

def shape (k y : A) := g.sub (f (g.add y k)) (f k)

theorem diff_of_shape {k l : A} (h : g.shape f k = g.shape f l) :
    g.Period f (g.sub k l) :=
  g.period_of_match f (u := g.neg (f k)) (v := g.neg (f l)) (congrFun h)

theorem shape_of_diff {k l : A} (p : g.Period f (g.sub k l)) :
    g.shape f k = g.shape f l := by
  obtain ⟨u,hu⟩ := g.match_of_period f p
  have h := hu g.o
  simp only [act,g.left] at h
  funext y
  apply g.cancel _ _ (f l)
  have h' := hu y
  unfold act at h'
  unfold shape
  rw [g.redo, ← h, ← g.assoc,g.redo,h']

def need (inv : A → A) (k u z : A) := g.sub (inv (g.sub z u)) k

theorem roundtrip (inv : A → A) (left : ∀ t, inv (f t) = t) (k u y : A) :
    g.need inv k u (g.act f k u y) = y := by rw [act,need,g.undo,left,g.undo]

theorem forward (inv : A → A) (right : ∀ t, f (inv t) = t) (k u z : A) :
    g.act f k u (g.need inv k u z) = z := by rw [act,need,g.redo,right,g.redo]

def Sparse (alphabet : List A) (r : Nat) :=
  ∀ d, ¬g.Period f d → ∀ v,
    num alphabet (fun t => f (g.add t d) = g.add (f t) v) ≤ r

theorem spread (inv : A → A) (right : ∀ t, f (inv t) = t)
    (alphabet : List A) (nd : alphabet.Nodup) (ex : ∀ t, t ∈ alphabet)
    {r : Nat} (s : g.Sparse f alphabet r) (k u l v : A) (ne : g.shape f k ≠ g.shape f l) :
    num alphabet (fun z => g.need inv k u z = g.need inv l v z) ≤ r := by
  have hp : ¬ g.Period f (g.sub k l) := fun h => ne (g.shape_of_diff f h)
  let tr := fun z => inv (g.sub z v)
  have inj : One tr := by
    intro a b eq
    have h := congrArg f eq
    simp only [tr,right] at h
    exact g.cancel _ _ _ h
  refine Nat.le_trans (transfer alphabet nd _ _ _ tr inj ex ?_)
    (s (g.sub k l) hp (g.sub v u))
  intro z hz
  have h := g.forward f inv right k u z
  rw [hz] at h
  have p : g.add (g.need inv l v z) k = g.add (tr z) (g.sub k l) := by
    unfold need tr sub
    rw [g.assoc, g.comm (g.neg l)]
  unfold act at h
  rw [p] at h
  rw [g.shift (f (tr z)) v u]
  have hv : g.add (f (tr z)) v = z := by unfold tr; rw [right,g.redo]
  rw [hv]
  exact (g.undo _ u).symm.trans (congrArg (fun a => g.sub a u) h)

end Law

namespace Contact
open Count
variable {A X B E : Type} (g : Law A) (f inv : A → A) (code : X → A)
  (b₀ : B) (e₀ : E) (p : Program X A B E)
  (hr : Cut → B → A → Option X) (ur : E → A → Option A)

def keeps (x : X) (y : A) : Prop :=
  ∀ t, let s := history g f code b₀ e₀ p x y t
       hr t s.b s.h = some x

def trial : Trial X A A E (A → A) where
  tag := p.e
  cls := fun x => g.shape f (p.k x)
  want := fun x => g.need inv (p.k x) (p.u x)
  answer := ur
  keep := fun x z => keeps g f code b₀ e₀ p hr x (g.need inv (p.k x) (p.u x) z)

local notation "tbl" => trial g f inv code b₀ e₀ p hr ur

/-- For every scoring rule on the actual pair (new label, delivered
    value), summing the original attempts or the inverse rows agrees. -/
theorem same_attempts (alpha : List A) (nd : alpha.Nodup) (ex : ∀ y, y ∈ alpha)
    (left : ∀ y, inv (f y) = y) (right : ∀ z, f (inv z) = z)
    (x : X) (score : A → A → Nat) :
    tot alpha (fun y => score y (history g f code b₀ e₀ p x y .due).r) =
    tot alpha (fun z => score (g.need inv (p.k x) (p.u x) z) z) := by
  simp only [terminal]
  exact reindex alpha nd ex _ _ (g.roundtrip f inv left _ _) (g.forward f inv right _ _) score

theorem real_receipt (left : ∀ y, inv (f y) = y) (x : X) (y : A) :
    let s := history g f code b₀ e₀ p x y .due
    (tbl).hit x s.r = (ur s.e s.r = some y) ∧
    (tbl).keep x s.r = keeps g f code b₀ e₀ p hr x y := by
  simp only [terminal,Trial.hit,trial,g.roundtrip f inv left,true_and]

theorem live_read (x : X) (h : (tbl).live x) :
    hr .due (p.b x) (p.k x) = some x := by
  obtain ⟨z,hz⟩ := h
  have good := hz .due
  simpa only [terminal] using good

/-- One representative residual for every represented key in a band.
    Grant the live rows their best archive attempt separately. -/
theorem archive_bound
    (xs : List X) (nd : xs.Nodup) (bs : List B) (es : List E) (ds : List A)
    (cb : ∀ b, b ∈ bs) (ce : ∀ e, e ∈ es)
    (cd : ∀ d, g.Period f d → d ∈ ds) :
    (tbl).cap xs (bs.length * (es.length * ds.length)) := by
  classical
  intro rows allow
  let key (e : E) := ∃ i, rows i ∧ p.e i = e
  let a (e : E) := if h : key e then p.k h.choose else g.o
  let charge (x : X) := (p.b x,p.e x,g.sub (p.k x) (a (p.e x)))
  rw [← grid_size]
  refine charged xs nd rows _ charge ?_ ?_
  · intro x hx
    apply mem_grid (cb _) (ce _)
    have k : key (p.e x) := ⟨x,hx,rfl⟩
    simp only [a,dif_pos k]
    apply cd
    apply g.diff_of_shape
    exact allow.2 _ _ hx k.choose_spec.1 k.choose_spec.2.symm
  · intro x i hx hi eq
    obtain ⟨hb,hv⟩ := Prod.mk.inj eq
    obtain ⟨he,hd⟩ := Prod.mk.inj hv
    change g.sub (p.k x) (a (p.e x)) = g.sub (p.k i) (a (p.e i)) at hd
    rw [he] at hd
    have hk : p.k x = p.k i := g.cancel _ _ _ hd
    have rx := live_read _ _ _ _ _ _ _ _ _ x (allow.1 x hx)
    have ri := live_read _ _ _ _ _ _ _ _ _ i (allow.1 i hi)
    rw [hb,hk] at rx
    exact Option.some.inj (rx.symm.trans ri)

theorem separated_of_contact (right : ∀ t, f (inv t) = t)
    (alpha : List A) (nd : alpha.Nodup) (ex : ∀ t, t ∈ alpha)
    (r : Nat) (s : g.Sparse f alpha r) : (tbl).separated alpha r :=
  fun x i _ h => g.spread f inv right alpha nd ex s (p.k x) (p.u x) (p.k i) (p.u i) h

/-- Both integer bounds on the same archive and receiving program.
    The caller supplies a complete list of old labels for the full law.
    The result already works on any nonrepeating sublist. -/
theorem performance
    (right : ∀ t, f (inv t) = t) (alpha : List A) (nd : alpha.Nodup) (ex : ∀ t, t ∈ alpha)
    (xs : List X) (nx : xs.Nodup) (bs : List B) (es : List E) (ds : List A)
    (cb : ∀ b, b ∈ bs) (ce : ∀ e, e ∈ es) (cd : ∀ d, g.Period f d → d ∈ ds)
    (r d : Nat) (s : g.Sparse f alpha r) (q : r + d = alpha.length) :
    let c := min (bs.length * (es.length * ds.length)) xs.length
    (tbl).wins xs alpha * (tbl).wins xs alpha ≤
      xs.length * alpha.length * (r * xs.length + d * c) ∧
    d * (xs.length - c) * alpha.length ≤
      d * (tbl).lossH xs alpha + 2 * alpha.length * (tbl).lossU xs alpha := by
  have cap := archive_bound g f inv code b₀ e₀ p hr ur xs nx bs es ds cb ce cd
  have sep := separated_of_contact g f inv code b₀ e₀ p hr ur right alpha nd ex r s
  exact ⟨(tbl).joint q sep cap,(tbl).marginal q sep cap⟩

end Contact

namespace Trial
open Count

variable {X Y Z E D : Type} (t : Trial X Y Z E D)

/-- With a single key and an independently bounded number of live
    neighbours of other classes, charge the diagonal only on hits. -/
theorem refined {xs : List X} {zs : List Z} {r c l : Nat}
    (fixed : ∀ x i, t.tag x = t.tag i)
    (sep : t.separated zs r) (capacity : t.cap xs c)
    (outside : ∀ x, num xs (fun i => t.live i ∧ t.cls x ≠ t.cls i) ≤ l) :
    t.wins xs zs * t.wins xs zs ≤
      zs.length * (c * t.wins xs zs + xs.length * (r * l)) := by
  let a := fun x z => bit (t.both x z)
  have row (x : X) :
      tot xs (fun i => tot zs (fun z => a x z * a i z)) ≤
      c * num zs (t.both x) + r * l := by
    let p := fun i => t.live i ∧ t.cls x = t.cls i
    let m := fun i => t.live i ∧ t.cls x ≠ t.cls i
    have ok : t.band p :=
      ⟨fun _ h => h.1,fun _ _ hi hj _ => hi.2.symm.trans hj.2⟩
    have pair (i : X) : tot zs (fun z => a x z * a i z) ≤
        bit (p i) * num zs (t.both x) + r * bit (m i) := by
      by_cases live : t.live i
      · by_cases e : t.cls x = t.cls i
        · rw [yes (show p i from ⟨live,e⟩),Nat.one_mul]
          refine Nat.le_trans ?_ (Nat.le_add_right _ _)
          apply mono
          intro z _
          exact Nat.le_trans (Nat.mul_le_mul_left (a x z) (bit_le _))
            (Nat.le_of_eq (Nat.mul_one _))
        · rw [yes (show m i from ⟨live,e⟩),Nat.mul_one]
          refine Nat.le_trans ?_ (Nat.le_add_left _ _)
          refine Nat.le_trans ?_ (sep _ _ (fixed x i) e)
          apply mono
          intro z _
          unfold a
          by_cases hx : t.both x z
          · by_cases hi : t.both i z
            · rw [yes hx,yes hi,yes (t.agree (fixed _ _) hx.2 hi.2)]
              exact Nat.le_refl _
            · rw [no hi,Nat.mul_zero]; omega
          · rw [no hx,Nat.zero_mul]; omega
      · have miss (z : Z) : ¬ t.both i z := fun h => live ⟨z,h.1⟩
        simp [a, no (miss _),const]
    have h := mono (xs := xs)
      (f := fun i => tot zs (fun z => a x z * a i z))
      (g := fun i => bit (p i) * num zs (t.both x) + r * bit (m i))
      (fun i _ => pair i)
    rw [plus,scaleR,scale] at h
    exact Nat.le_trans h (Nat.add_le_add (Nat.mul_le_mul_right _ (capacity p ok))
      (Nat.mul_le_mul_left _ (outside x)))
  have h := mono (xs := xs) (f := fun x => tot xs (fun i =>
    tot zs (fun z => a x z * a i z))) (g := fun x => c * num zs (t.both x) + r * l)
      fun x _ => row x
  rw [plus,scale,const] at h
  have sq := cauchy zs (fun z => tot xs (fun x => a x z))
  rw [pairs xs zs a] at sq
  have hw : t.wins xs zs = tot zs (fun z => tot xs (fun x => a x z)) :=
    reorder xs zs a
  rw [← hw] at sq
  exact Nat.le_trans sq (Nat.mul_le_mul_left _ h)

theorem nine {xs : List X} {zs : List Z}
    (n : xs.length = 9) (q : zs.length = 9)
    (fixed : ∀ x i, t.tag x = t.tag i)
    (sep : t.separated zs 3) (capacity : t.cap xs 3)
    (outside : ∀ x, num xs (fun i => t.live i ∧ t.cls x ≠ t.cls i) ≤ 6) :
    t.wins xs zs ≤ 54 := by
  have h := t.refined fixed sep capacity outside
  rw [n,q] at h
  let w := t.wins xs zs
  apply Classical.byContradiction
  intro a
  have b : 55 ≤ w := Nat.lt_of_not_ge a
  have m : 55*w ≤ w*w := Nat.mul_le_mul_right w b
  change w*w ≤ 9*(3*w+9*(3*6)) at h
  omega

end Trial

/-! ## Shear family

The derivative hypothesis covers any planar square. Only the lower
control needs information on the sizes of the fibres of the square.
-/

namespace Shear
open Count

variable {K : Type} (g : Law K) (s : K → K)

def plane : Law (K × K) where
  o := (g.o,g.o)
  add x y := (g.add x.1 y.1, g.add x.2 y.2)
  neg x := (g.neg x.1,g.neg x.2)
  comm _ _ := Prod.ext (g.comm _ _) (g.comm _ _)
  assoc _ _ _ := Prod.ext (g.assoc _ _ _) (g.assoc _ _ _)
  zero _ := Prod.ext (g.zero _) (g.zero _)
  inv _ := Prod.ext (g.inv _) (g.inv _)

def up (x : K × K) := (x.1, g.add x.2 (s x.1))
def down (x : K × K) := (x.1, g.sub x.2 (s x.1))

theorem up_down (x : K × K) : up g s (down g s x) = x := by simp [up,down,g.redo]
theorem down_up (x : K × K) : down g s (up g s x) = x := by simp [up,down,g.undo]

def Planar := ∀ a, a ≠ g.o → One (fun x => g.sub (s (g.add x a)) (s x))

/-- Odd field specialization. Only additivity, commutativity, cancellation
    for multiplication by a nonzero increment, and injective doubling. -/
theorem square (mul : K → K → K) (cm : ∀ a b, mul a b = mul b a)
    (dist : ∀ a b c, mul (g.add a b) c = g.add (mul a c) (mul b c))
    (reg : ∀ a, a ≠ g.o → One (fun x => mul x a))
    (odd : One (fun x => g.add x x)) :
    Planar g (fun x => mul x x) := by
  intro a ha x y eq
  have inc (t : K) :
      g.sub (mul (g.add t a) (g.add t a)) (mul t t) =
        g.add (g.add (mul t a) (mul t a)) (mul a a) := by
    have expand : mul (g.add t a) (g.add t a) =
        g.add (mul t t) (g.add (g.add (mul t a) (mul t a)) (mul a a)) := by
      rw [dist,cm t,dist,cm a (g.add t a),dist,cm a t,g.assoc,g.assoc]
    rw [expand,g.comm (mul t t),g.undo]
  simp only [inc] at eq
  exact reg a ha (odd (g.cancel _ _ _ eq))

local notation "G" => plane g
local notation "F" => up g s

theorem vertical {d : K × K} (hd : d.1 = g.o) : (G).Period F d := by
  refine ⟨d, fun t => ?_⟩
  apply Prod.ext
  · rfl
  · change g.add (g.add t.2 d.2) (s (g.add t.1 d.1)) =
      g.add (g.add t.2 (s t.1)) d.2
    rw [hd,g.zero,g.assoc,g.assoc,g.comm d.2]

theorem increment {d v t : K × K}
    (h : (F) ((G).add t d) = (G).add ((F) t) v) :
    g.sub (s (g.add t.1 d.1)) (s t.1) = g.sub v.2 d.2 := by
  have hs := congrArg Prod.snd h
  change g.add (g.add t.2 d.2) (s (g.add t.1 d.1)) =
    g.add (g.add t.2 (s t.1)) v.2 at hs
  rw [g.assoc,g.assoc,g.comm t.2,g.comm t.2] at hs
  have ht := g.cancel _ _ _ hs
  apply g.cancel _ _ (s t.1)
  rw [g.redo]
  apply g.cancel _ _ d.2
  rw [g.comm _ d.2, ht, g.comm _ d.2, ← g.assoc, g.comm d.2, g.redo, g.comm]

theorem only_vertical (hp : Planar g s) (nontrivial : ∃ a, a ≠ g.o)
    {d : K × K} (h : (G).Period F d) : d.1 = g.o := by
  obtain ⟨a,ha⟩ := nontrivial
  obtain ⟨v,hv⟩ := h
  by_cases hz : d.1 = g.o
  · exact hz
  exact (ha (hp _ hz (show g.sub (s (g.add a d.1)) (s a) =
    g.sub (s (g.add g.o d.1)) (s g.o) from
      (increment g s (hv (a,g.o))).trans (increment g s (hv (g.o,g.o))).symm))).elim

theorem sparse (hp : Planar g s) (alpha : List (K × K)) (nd : alpha.Nodup)
    (ks : List K) (ex : ∀ t, t ∈ ks) : (G).Sparse F alpha ks.length := by
  intro d h v
  refine charged alpha nd _ ks Prod.snd (fun _ _ => ex _) ?_
  intro x y hx hy e
  have ne : d.1 ≠ g.o := fun ht => h (vertical g s ht)
  exact Prod.ext (hp _ ne ((increment g s hx).trans (increment g s hy).symm)) e

open Contact

variable (p : Program (K × K) (K × K) Unit Unit)
  (hr : Cut → Unit → (K × K) → Option (K × K))
  (ur : Unit → (K × K) → Option (K × K))
local notation "runTable" => trial G F (down g s) id () () p hr ur

theorem other_rows (alpha : List (K × K)) (nd : alpha.Nodup)
    (ks : List K) (ex : ∀ t, t ∈ ks) (x : K × K) :
    num alpha (fun i => (runTable).live i ∧ (runTable).cls x ≠ (runTable).cls i) ≤
      (ks.length - 1) * ks.length := by
  classical
  let alts := ks.erase (p.k x).1
  let pool := grid alts [()] ks
  have size : pool.length = (ks.length - 1) * ks.length := by
    simp [pool, grid_size, alts, List.length_erase_of_mem (ex _)]
  rw [← size]
  refine charged alpha nd _ _ (fun i => ((p.k i).1,(),(p.k i).2)) ?_ ?_
  · intro i hi
    have ne : (p.k i).1 ≠ (p.k x).1 := by
      intro e
      apply hi.2
      change (G).shape F (p.k x) = (G).shape F (p.k i)
      apply Law.shape_of_diff
      apply vertical
      change g.add (p.k x).1 (g.neg (p.k i).1) = g.o
      rw [e,g.inv]
    exact mem_grid ((List.mem_erase_of_ne ne).mpr (ex _)) (by simp) (ex _)
  · intro i j hi hj eq
    have a := live_read G F (down g s) id () () p hr ur i hi.1
    have b := live_read G F (down g s) id () () p hr ur j hj.1
    have key : p.k i = p.k j :=
      Prod.ext (Prod.mk.inj eq).1 (Prod.mk.inj (Prod.mk.inj eq).2).2
    rw [key,Subsingleton.elim (p.b i) (p.b j)] at a
    exact Option.some.inj (a.symm.trans b)

theorem sharp_upper (hp : Planar g s) (nontrivial : ∃ a, a ≠ g.o)
    (alpha : List (K × K)) (nd : alpha.Nodup) (all : ∀ y, y ∈ alpha)
    (ks : List K) (ex : ∀ t, t ∈ ks) (small : ks.length = 3)
    (size : alpha.length = 9) : (runTable).wins alpha alpha ≤ 54 := by
  let ds := ks.map fun a => (g.o,a)
  have cover : ∀ d, (G).Period F d → d ∈ ds := by
    intro d h
    exact List.mem_map.mpr ⟨d.2,ex _,Prod.ext (only_vertical g s hp nontrivial h).symm rfl⟩
  have cap := archive_bound G F (down g s) id () () p hr ur alpha nd
    [()] [()] ds (by simp) (by simp) cover
  have sep := separated_of_contact G F (down g s) id () () p hr ur
    (up_down g s) alpha nd all _ (sparse g s hp alpha nd ks ex)
  apply (runTable).nine size size (fun _ _ => Subsingleton.elim _ _)
  · rw [small] at sep
    exact sep
  · simpa only [ds,List.length_map,small,List.length_cons,List.length_nil,Nat.one_mul]
      using cap
  · intro x
    have other := other_rows g s p hr ur alpha nd ks ex x
    rw [small] at other
    exact other

def preserve : Program (K × K) (K × K) Unit Unit :=
  ⟨id, fun _ => (),fun _ => (), (G).neg⟩

def readH (_ : Cut) (_ : Unit) (a : K × K) := some a

def readU (w : K) (_ : Unit) (z : K × K) := some (z.1, g.sub z.2 w)

local notation "control" => trial G F (down g s) id () () (preserve g) readH

theorem control_keeps (w : K) (x z : K × K) : (control (readU g w)).keep x z := by
  intro t
  cases t <;>
    simp [history,run,State.hr,State.rl,ready,Law.left,Law.redo,readH,preserve]

theorem control_hits (w : K) (x z : K × K) (h : s (g.add z.1 x.1) = w) :
    (control (readU g w)).both x z := by
  refine ⟨control_keeps g s w x z, ?_⟩
  have sign (a : K) : g.neg (g.neg a) = a := by
    apply g.cancel _ _ (g.neg a)
    rw [g.comm, g.inv, g.inv]
  have comm (a b : K) : g.sub (g.sub (g.add a b) w) b = g.sub a w := by
    have eq : g.sub (g.add a b) w = g.add (g.sub a w) b := by
      unfold Law.sub
      rw [g.assoc,g.comm b,g.assoc]
    rw [eq,g.undo]
  change some (z.1,g.sub z.2 w) = some ((G).need (down g s) x ((G).neg x) z)
  have inv (t : K × K) : (G).neg ((G).neg t) = t := by
    exact Prod.ext (sign _) (sign _)
  have head : (G).sub z ((G).neg x) = (G).add z x := by rw [Law.sub,inv]
  rw [Law.need,head]
  exact congrArg some (Prod.ext (g.undo z.1 x.1).symm
    (show g.sub z.2 w = g.sub (g.sub (g.add z.2 x.2) (s (g.add z.1 x.1))) x.2 by
      rw [h,comm]))

theorem sharp_lower (w : K) (sq : ∀ t, t ≠ g.o → s t = w)
    (alpha : List (K × K)) (nd : alpha.Nodup)
    (ks : List K) (ex : ∀ t, t ∈ ks) (small : ks.length = 3)
    (size : alpha.length = 9) :
    54 ≤ (control (readU g w)).wins alpha alpha := by
  classical
  let t := control (readU g w)
  have row (x : K × K) : 6 ≤ num alpha (t.both x) := by
    let miss := fun z => ¬ t.both x z
    have key (z : K × K) (h : miss z) : g.add z.1 x.1 = g.o := by
      exact Classical.byContradiction fun a => h (control_hits g s w x z (sq _ a))
    have errs : num alpha miss ≤ ks.length := by
      refine charged alpha nd miss ks Prod.snd (fun _ _ => ex _) ?_
      intro i j hi hj e
      exact Prod.ext (g.cancel _ _ _ ((key i hi).trans (key j hj).symm)) e
    have eq : num alpha (t.both x) + num alpha miss = alpha.length := by
      unfold num
      rw [← plus]
      have step (z : K × K) : bit (t.both x z) + bit (miss z) = 1 := by
        by_cases h : t.both x z
        · rw [yes h,no (show ¬miss z from fun hz => hz h)]
        · rw [no h,yes (show miss z from h)]
      simp only [step,const,Nat.mul_one]
    omega
  have lower := mono (xs := alpha) (f := fun _ => 6) (g := fun x => num alpha (t.both x))
    (fun x _ => row x)
  rw [const,size] at lower
  exact lower

end Shear

/-! A concrete tight instance. The square on the ternary alphabet takes
    zero to zero and every nonzero element to one. Arithmetic reasoning
    below concerns symbolic residues, without evaluating any history table. -/
namespace Nine

open Contact Shear
abbrev K := Fin 3
abbrev A := K × K

def ternary : Law K where
  o := 0
  add i j := ⟨(i.val + j.val) % 3, by omega⟩
  neg i := ⟨(3 - i.val) % 3, by omega⟩
  comm i j := by apply Fin.ext; simp only; omega
  assoc i j k := by apply Fin.ext; simp only; omega
  zero i := by apply Fin.ext; simp only; omega
  inv i := by apply Fin.ext; simp only; omega

def sq (x : K) : K := ⟨(x.val + 2) / 3, by omega⟩

theorem nonzero (x : K) (h : x ≠ ternary.o) : sq x = 1 := by
  have h0 : x.val ≠ 0 := fun e => h (Fin.ext e)
  apply Fin.ext
  change (x.val + 2) / 3 = 1
  omega

theorem shifts : Planar ternary sq := by
  intro a ha x y e
  have h0 : a.val ≠ 0 := fun he => ha (Fin.ext he)
  have step (t : Fin 3) : (ternary.sub (sq (ternary.add t a)) (sq t)).val =
      if t.val = 0 then 1 else if t.val + a.val = 3 then 2 else 0 := by
    have ht : (t.val+a.val)%3 = if t.val+a.val < 3 then t.val+a.val else t.val+a.val-3 := by
      split <;> omega
    simp only [Law.sub,sq,ternary,ht]
    split <;> split <;> first | omega | split <;> omega
  have eq := congrArg Fin.val e
  rw [step,step] at eq
  apply Fin.ext
  repeat' split at eq
  all_goals omega

def letters (n : Nat) := (List.finRange n).flatMap fun i =>
  (List.finRange n).map fun j => (i,j)

theorem covers (n : Nat) (a : Fin n × Fin n) : a ∈ letters n :=
  List.mem_flatMap.mpr ⟨a.1,List.mem_finRange _,List.mem_map.mpr ⟨a.2,List.mem_finRange _,rfl⟩⟩

theorem distinct (n : Nat) : (letters n).Nodup := by
  apply List.pairwise_flatMap.mpr
  constructor
  · intro a _
    exact List.Pairwise.map _ (fun _ _ h eq => h (Prod.mk.inj eq).2)
      (List.nodup_finRange n)
  · refine List.Pairwise.imp ?_ (List.nodup_finRange n)
    intro i j h x hx y hy eq
    obtain ⟨b,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨c,_,rfl⟩ := List.mem_map.mp hy
    exact h (Prod.mk.inj eq).1

theorem size (n : Nat) : (letters n).length = n*n := by
  have aux (l : List (Fin n)) :
      (l.flatMap fun i => (List.finRange n).map fun j => (i,j)).length = l.length * n := by
    induction l <;> simp [*,Nat.add_mul,Nat.add_comm]
  simp only [letters,aux,List.length_finRange]

abbrev table := trial (plane ternary) (up ternary sq) (down ternary sq) id () ()

theorem at_most (p : Program A A Unit Unit)
    (hr : Cut → Unit → A → Option A) (ur : Unit → A → Option A) :
    (table p hr ur).wins (letters 3) (letters 3) ≤ 54 :=
  sharp_upper ternary sq p hr ur shifts ⟨1,by change (1 : Fin 3) ≠ 0; omega⟩
    _ (distinct 3) (covers 3) _ List.mem_finRange List.length_finRange (size 3)

theorem attained :
    (table (preserve ternary) readH (readU ternary 1)).wins (letters 3) (letters 3) = 54 ∧
    (∀ x z, (table (preserve ternary) readH (readU ternary 1)).keep x z) :=
  ⟨Nat.le_antisymm (at_most _ _ _)
    (sharp_lower ternary sq 1 nonzero _ (distinct 3) (List.finRange 3)
      List.mem_finRange List.length_finRange (size 3)),
    control_keeps ternary sq 1⟩

end Nine

namespace Contact
open Count

variable {A X B E : Type} (g : Law A) (f : A → A) (code : X → A)
  (b₀ : B) (e₀ : E) (p : Program X A B E)
  (hr : Cut → B → A → Option X) (ur : E → A → Option A)

/-- Count on the original x,y histories, with no inverse indexing. -/
noncomputable def actual (xs : List X) (ys : List A) : Nat :=
  tot xs fun x => num ys fun y =>
    let s := history g f code b₀ e₀ p x y .due
    keeps g f code b₀ e₀ p hr x y ∧ ur s.e s.r = some y

theorem same_scores (xs : List X) (ys : List A) (nd : ys.Nodup) (all : ∀ y, y ∈ ys)
    (inv : A → A) (left : ∀ y, inv (f y) = y) (right : ∀ z, f (inv z) = z) :
    actual g f code b₀ e₀ p hr ur xs ys =
    (trial g f inv code b₀ e₀ p hr ur).wins xs ys := by
  unfold actual Trial.wins
  apply congrArg (tot xs)
  funext x
  have eq := same_attempts g f inv code b₀ e₀ p ys nd all left right x
    (fun y z => bit (keeps g f code b₀ e₀ p hr x y ∧ ur (p.e x) z = some y))
  simp only [terminal] at eq ⊢
  exact eq

end Contact

namespace Nine
open Contact Shear Count

local notation "G" => plane ternary
local notation "F" => up ternary sq

/-- Both services occur separately. The packing obstruction is proved
    directly from a map to three positions. -/
theorem separate :
    (∃ p : Program A A Unit Unit, Retain G F id () () p) ∧
    (∃ p : Program A A Unit Unit, Receive G F id () () p) ∧
    ¬ ∃ p : Program A A Unit Unit, Retain G F id () () p ∧ Receive G F id () () p := by
  refine conflict G F id () () (fun _ _ h => h) (down ternary sq)
    (down_up ternary sq) (fun z => ⟨_,up_down ternary sq z⟩) ?_
  rintro ⟨load,inj⟩
  have eq (x : A) : (load x).2.2.val.1 = ternary.o :=
    only_vertical ternary sq shifts ⟨1,by change (1 : Fin 3) ≠ 0; omega⟩
      (load x).2.2.property
  have h := charged (letters 3) (distinct 3) (fun _ => True) (List.finRange 3)
    (fun x => (load x).2.2.val.2) (fun _ _ => List.mem_finRange _)
    (fun x y _ _ h => inj (Prod.ext (Subsingleton.elim _ _)
      (Prod.ext (Subsingleton.elim _ _)
        (Subtype.ext (Prod.ext ((eq x).trans (eq y).symm) h)))))
  simp only [num,yes trivial,const,Nat.mul_one,size,List.length_finRange] at h
  omega

theorem original_bound (p : Program A A Unit Unit)
    (hr : Cut → Unit → A → Option A) (ur : Unit → A → Option A) :
    actual G F id () () p hr ur (letters 3) (letters 3) ≤ 54 := by
  rw [same_scores _ _ _ _ _ _ _ _ _ _ (distinct 3) (covers 3)
    (down ternary sq) (down_up ternary sq) (up_down ternary sq)]
  exact at_most _ _ _

theorem original_witness :
    actual G F id () () (preserve ternary) readH (readU ternary 1)
      (letters 3) (letters 3) = 54 ∧
    ∀ x y, keeps G F id () () (preserve ternary) readH x y := by
  rw [same_scores _ _ _ _ _ _ _ _ _ _ (distinct 3) (covers 3)
    (down ternary sq) (down_up ternary sq) (up_down ternary sq)]
  refine ⟨attained.1,?_⟩
  intro x y
  exact (real_receipt G F (down ternary sq) id () () (preserve ternary)
    readH (readU ternary 1) (down_up ternary sq) x y).2 ▸ attained.2 x _

end Nine

/-! ## Change the isolated carrier gate only -/

namespace Change
open Contact
variable {A : Type} (g : Law A) (a b : A)

/-- No translation survives a two-point exchange when every shift
    has a pair of untouched inputs and there is no two-torsion. -/
theorem rare (ne : a ≠ b)
    (away : ∀ d, ∃ t, t ≠ a ∧ t ≠ b ∧ g.add t d ≠ a ∧ g.add t d ≠ b)
    (odd : ∀ d, g.add d d = g.o → d = g.o)
    (d : A) (p : g.Period (move a b) d) : d = g.o := by
  obtain ⟨v,h⟩ := p
  obtain ⟨t,x,y,i,j⟩ := away d
  have ht := h t
  simp only [move,if_neg x,if_neg y,if_neg i,if_neg j] at ht
  have vd : v = d := by
    rw [g.comm t d,g.comm t v] at ht
    exact g.cancel _ _ _ ht.symm
  subst v
  have ha := h a
  rw [moves] at ha
  have ha' : g.add a d = a ∨ g.add a d = b := by
    by_cases e : g.add a d = a
    · exact Or.inl e
    by_cases u : g.add a d = b
    · exact Or.inr u
    exact (ne (g.cancel _ _ _ (by simpa [move,e,u] using ha))).elim
  rcases ha' with e|e
  · apply g.cancel _ _ a
    rw [g.comm d a,e,g.left]
  rw [e] at ha
  have hh : a = g.add b d := by simpa [move,Ne.symm ne] using ha
  apply odd
  apply g.cancel _ _ a
  rw [g.comm _ a,← g.assoc,e,← hh,g.left]

def retain : Program A A Unit Unit :=
  ⟨id,fun _ => (),fun _ => (),g.neg⟩

theorem same_inputs (f : A → A) (x y : A) (fixed : f (g.add y x) = g.add y x) :
    (history g f id () () (retain g) x y .due).r = y := by
  rw [terminal]
  change g.add (f (g.add y x)) (g.neg x) = y
  rw [fixed]
  exact g.undo _ _

theorem away_read (x y : A) (ha : g.add y x ≠ a) (hb : g.add y x ≠ b) :
    (history g (move a b) id () () (retain g) x y .due).r = y :=
  same_inputs g _ x y (by simp [move,ha,hb])

theorem affine [Nonempty A] :
    Retain g id id () () (retain g) ∧ Receive g id id () () (retain g) := by
  refine ⟨retain_from _ _ _ _ _ _ (fun _ _ h => h) (fun _ _ h => (Prod.mk.inj h).2),?_⟩
  exact ⟨fun _ z => z,fun x y => same_inputs g id x y rfl⟩

/-- Exact exclusion for the same perturbation as in away_read. -/
theorem rarely_wrong [Nonempty A] (ne : a ≠ b)
    (away : ∀ d, ∃ t, t ≠ a ∧ t ≠ b ∧ g.add t d ≠ a ∧ g.add t d ≠ b)
    (odd : ∀ d, g.add d d = g.o → d = g.o) :
    Retain g (move a b) id () () (retain g) ∧
    (∃ p : Program A A Unit Unit, Receive g (move a b) id () () p) ∧
    ¬ ∃ p : Program A A Unit Unit,
      Retain g (move a b) id () () p ∧ Receive g (move a b) id () () p := by
  have small : ¬ Pack g (move a b) A Unit Unit := by
    rintro ⟨load,inj⟩
    have empty (x : A) := rare g a b ne away odd _ (load x).2.2.property
    exact ne (inj (Prod.ext (Subsingleton.elim _ _) (Prod.ext (Subsingleton.elim _ _)
      (Subtype.ext ((empty a).trans (empty b).symm)))))
  exact ⟨retain_from _ _ _ _ _ _ (fun _ _ h => h) (fun _ _ h => (Prod.mk.inj h).2),
    (conflict g (move a b) id () () (fun _ _ h => h) (move a b)
      (restore a b) (fun z => ⟨_,restore a b z⟩) small).2⟩

end Change

end Register

#print axioms Register.fits_of_read
#print axioms Register.read_of_fits
#print axioms Register.read_of_one
#print axioms Register.room_necessary
#print axioms Register.room_sufficient
#print axioms Register.equal_saturated
#print axioms Register.Law.left
#print axioms Register.Law.undo
#print axioms Register.Law.redo
#print axioms Register.Law.shift
#print axioms Register.Law.cancel
#print axioms Register.Law.neutral
#print axioms Register.Law.combine
#print axioms Register.Law.reverse
#print axioms Register.Law.diff
#print axioms Register.Law.period_of_match
#print axioms Register.Law.match_of_period
#print axioms Register.Law.centres
#print axioms Register.Contact.moves
#print axioms Register.Contact.restore
#print axioms Register.Contact.addressed
#print axioms Register.Contact.inscription
#print axioms Register.Contact.commitment
#print axioms Register.Contact.prior
#print axioms Register.Contact.exchange
#print axioms Register.Contact.terminal
#print axioms Register.Contact.retain_needs
#print axioms Register.Contact.retain_from
#print axioms Register.Contact.receive_needs
#print axioms Register.Contact.receive_from
#print axioms Register.Contact.possible_H
#print axioms Register.Contact.possible_U
#print axioms Register.Contact.onto
#print axioms Register.Contact.same_class
#print axioms Register.Contact.pack_needs
#print axioms Register.Contact.aligned
#print axioms Register.Contact.pack_from
#print axioms Register.Contact.first_reads
#print axioms Register.Contact.conflict
#print axioms Register.Contact.lag_bypass
#print axioms Register.Count.const
#print axioms Register.Count.plus
#print axioms Register.Count.scale
#print axioms Register.Count.scaleR
#print axioms Register.Count.reorder
#print axioms Register.Count.mono
#print axioms Register.Count.ceiling
#print axioms Register.Count.yes
#print axioms Register.Count.no
#print axioms Register.Count.bit_le
#print axioms Register.Count.atMost
#print axioms Register.Count.best
#print axioms Register.Count.join
#print axioms Register.Count.cauchy
#print axioms Register.Count.pairs
#print axioms Register.Trial.agree
#print axioms Register.Trial.joint_zero
#print axioms Register.Trial.two_rows
#print axioms Register.Trial.marginal
#print axioms Register.Trial.overlap
#print axioms Register.Trial.block
#print axioms Register.Trial.divide
#print axioms Register.Trial.blocks
#print axioms Register.Trial.joint
#print axioms Register.Count.charged
#print axioms Register.Count.size_filter
#print axioms Register.Count.transfer
#print axioms Register.Count.reindex
#print axioms Register.Count.grid_size
#print axioms Register.Count.mem_grid
#print axioms Register.Law.diff_of_shape
#print axioms Register.Law.shape_of_diff
#print axioms Register.Law.roundtrip
#print axioms Register.Law.forward
#print axioms Register.Law.spread
#print axioms Register.Contact.same_attempts
#print axioms Register.Contact.real_receipt
#print axioms Register.Contact.live_read
#print axioms Register.Contact.archive_bound
#print axioms Register.Contact.separated_of_contact
#print axioms Register.Contact.performance
#print axioms Register.Trial.refined
#print axioms Register.Trial.nine
#print axioms Register.Shear.up_down
#print axioms Register.Shear.down_up
#print axioms Register.Shear.square
#print axioms Register.Shear.vertical
#print axioms Register.Shear.increment
#print axioms Register.Shear.only_vertical
#print axioms Register.Shear.sparse
#print axioms Register.Shear.other_rows
#print axioms Register.Shear.sharp_upper
#print axioms Register.Shear.control_keeps
#print axioms Register.Shear.control_hits
#print axioms Register.Shear.sharp_lower
#print axioms Register.Nine.nonzero
#print axioms Register.Nine.shifts
#print axioms Register.Nine.covers
#print axioms Register.Nine.distinct
#print axioms Register.Nine.size
#print axioms Register.Nine.at_most
#print axioms Register.Nine.attained
#print axioms Register.Contact.same_scores
#print axioms Register.Nine.separate
#print axioms Register.Nine.original_bound
#print axioms Register.Nine.original_witness
#print axioms Register.Change.rare
#print axioms Register.Change.same_inputs
#print axioms Register.Change.away_read
#print axioms Register.Change.affine
#print axioms Register.Change.rarely_wrong
