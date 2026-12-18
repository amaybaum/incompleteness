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
