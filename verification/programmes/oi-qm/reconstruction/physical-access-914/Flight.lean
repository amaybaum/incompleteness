import RegisterIncompatibility

/-!
# A receiver, an archive, and circulating memory

The clock is the installed one. Its phases are real controls. No phase carries
a data-dependent value. The forced pulse is an apparatus premise. The payload
family, source types, gates, assignments and decoders below are parameters.
-/

namespace Flight
open Register

abbrev Bank {I : Type} (V : I → Type) := (i : I) → V i
abbrev Mask {I : Type} (V : I → Type) := (i : I) → Option (V i)

structure Route (I : Type) where
  len : I → Nat
  phase : I → Nat
  valid : ∀ i, phase i < len i

variable {I A X P B : Type} {V : I → Type}

def Dock (s : Route I) (t : Nat) (i : I) : Prop := t % s.len i = s.phase i

/-- A motion advances one edge per tick, with phase the residue of a visit. -/
def position (n : Nat) : Nat → Nat
  | 0 => 0
  | t+1 => (position n t + 1) % n

theorem motion (n t : Nat) : position n t = t % n := by
  induction t with
  | zero => simp [position]
  | succ t ih =>
    rw [position, ih, Nat.mod_add_mod]

def look (s : Route I) (t : Nat) (who : I → Bool) (w : Bank V) : Mask V :=
  fun i => if t % s.len i = s.phase i ∧ who i = true then some (w i) else none

theorem look_eq {s : Route I} {t : Nat} (who : I → Bool) {a b : Bank V}
    (eq : ∀ i, Dock s t i → a i = b i) : look s t who a = look s t who b := by
  funext i
  unfold look
  split
  next h => exact congrArg some (eq i h.1)
  next => rfl

/-- Reversible layer on a working value and the docked tuple. The last two
fields enforce no write to, and no read from, any undocked coordinate. Use
Unit for an isolated payload layer. -/
structure Layer (s : Route I) (V : I → Type) (t : Nat) (B : Type) where
  step : B × Bank V → B × Bank V
  back : B × Bank V → B × Bank V
  rev : ∀ a, back (step a) = a
  onto : ∀ a, step (back a) = a
  idle : ∀ a i, ¬ Dock s t i → (step a).2 i = a.2 i
  near : ∀ a b, a.1 = b.1 → (∀ i, Dock s t i → a.2 i = b.2 i) →
    (step a).1 = (step b).1 ∧ ∀ i, Dock s t i → (step a).2 i = (step b).2 i

namespace Layer
variable {s : Route I} {t : Nat}
def skip (s : Route I) (V : I → Type) (t : Nat) (B : Type) : Layer s V t B where
  step := id
  back := id
  rev _ := rfl
  onto _ := rfl
  idle _ _ _ := rfl
  near _ _ h e := ⟨h,e⟩

theorem inj (l : Layer s V t B) : One l.step := by
  intro a b h
  exact (l.rev a).symm.trans ((congrArg l.back h).trans (l.rev b))

def aux (l : Layer s V t Unit) (w : Bank V) := (l.step ((),w)).2

theorem aux_inj (l : Layer s V t Unit) : One l.aux := by
  intro a b h
  have e : l.step ((),a) = l.step ((),b) := Prod.ext (Subsingleton.elim _ _) h
  exact congrArg Prod.snd (l.inj e)

theorem pair_inj (l : Layer s V t Unit) :
    One (fun a : B × Bank V => (a.1,l.aux a.2)) := by
  intro a b h
  exact Prod.ext (Prod.mk.inj h).1 (l.aux_inj (Prod.mk.inj h).2)
end Layer

structure Rig (X P A : Type) {I : Type} (V : I → Type) where
  law : Law A
  code : X → A
  separate : One code
  init : P → Bank V
  distinct : One init
  route : Route I
  pre1 : A → Layer route V 1 A
  pre2 : A → Layer route V 2 A
  mix : Layer route V 3 Unit
  four : Layer route V 4 A
  five : Layer route V 5 A
  six : Layer route V 6 Unit
  seven : Layer route V 7 Unit
  f : A → A
  inv : A → A
  left : ∀ y, inv (f y) = y
  right : ∀ y, f (inv y) = y
  offset : A → A
  toR : Nat → I → Bool

namespace Rig
variable (u : Rig X P A V)

def first (a : X × P) := (u.code a.1, u.init a.2)
def one (a : X × P) := (u.pre1 (u.code a.1)).step (u.first a)
def two (a : X × P) := (u.pre2 (u.code a.1)).step (u.one a)
def load (a : X × P) := ((u.two a).1, u.mix.aux (u.two a).2)
def k (a : X × P) := (u.load a).1
def w (a : X × P) := (u.load a).2
def post (v : A × Bank V) := u.five.step (u.four.step v)
def j (a : X × P) := (u.post (u.load a)).1
def bank6 (v : A × Bank V) := u.six.aux (u.post v).2
def bank7 (v : A × Bank V) := u.seven.aux (u.bank6 v)
def off (a : X × P) := u.offset (u.code a.1)
def z (a : X × P) (y : A) := u.law.act u.f (u.k a) (u.off a) y

/-- Snapshot of the physical bank. Undocked payloads travel as identities.
There is no payload contact before the optional tick-eight load. -/
def bank (a : X × P) : Nat → Bank V
  | 0 => u.init a.2
  | 1 => (u.one a).2
  | 2 => (u.two a).2
  | 3 => u.w a
  | 4 => (u.four.step (u.load a)).2
  | 5 => (u.post (u.load a)).2
  | 6 => u.bank6 (u.load a)
  | _ => u.bank7 (u.load a)

def H (a : X × P) (t : Nat) := if t < 6 then u.code a.1 else u.j a
def R (a : X × P) (y : A) : Nat → A
  | 0 => u.code a.1
  | 1 => (u.one a).1
  | 2 => (u.two a).1
  | 3 => u.k a
  | 4 => (u.four.step (u.load a)).1
  | 5 => u.j a
  | 6 => u.code a.1
  | _ => u.z a y

def L (a : X × P) (y : A) (t : Nat) :=
  if t < 2 then u.law.o else if t = 2 then y else
  if t = 3 then u.law.add y (u.k a) else if t = 4 then u.f (u.law.add y (u.k a))
  else if t < 7 then u.z a y else u.code a.1

def vh (a : X × P) (t : Nat) :=
  (u.H a t, look u.route t (fun i => !(u.toR t i)) (u.bank a t))
def vr (a : X × P) (y : A) (t : Nat) :=
  (u.R a y t, look u.route t (u.toR t) (u.bank a t))
def tag (a : X × P) := look u.route 7 (u.toR 7) (u.bank7 (u.load a))
def restored (a : X × P) := u.bank7 (u.load a) = u.init a.2

/-- This is a separate action after motion at eight, with a ready local
output cell. Its operands do not include a record of the view at seven. -/
def action (d : A × Mask V → A) (a : X × P) (y : A) :=
  u.law.add u.law.o (d (u.vr a y 8))

def keeps (h : Nat → A × Mask V → Option X) (a : X × P) :=
  ∀ t, t ≤ 7 → h t (u.vh a t) = some a.1
def hit (d : A × Mask V → Option A) (a : X × P) (y : A) :=
  d (u.vr a y 7) = some y

theorem acquisition [Nonempty X] :
    ∃ dec : A → X, ∀ a : X × P, ∀ y,
      (u.vh a 0).1 = u.law.add u.law.o (u.code a.1) ∧
      (u.vr a y 0).1 = u.law.add u.law.o (u.code a.1) ∧
      dec (u.vh a 0).1 = a.1 ∧ dec (u.vr a y 0).1 = a.1 := by
  obtain ⟨d,h⟩ := read_of_one u.separate
  exact ⟨d,fun a _ => ⟨(u.law.left _).symm,(u.law.left _).symm,h a.1,h a.1⟩⟩

theorem prior (a : X × P) (y y' : A) (t : Nat) (lt : t < 7) :
    u.vr a y t = u.vr a y' t := by
  have h : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 ∨ t = 5 ∨ t = 6 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst t <;> rfl

theorem contacts (a : X × P) (y : A) :
    u.L a y 2 = u.law.add u.law.o y ∧
    u.L a y 3 = u.law.add (u.L a y 2) (u.R a y 2) ∧
    u.L a y 4 = u.f (u.L a y 3) ∧
    u.L a y 5 = u.law.add (u.L a y 4) (u.offset (u.H a 4)) ∧
    (u.H a 6,u.R a y 6) = (u.R a y 5,u.H a 5) ∧
    (u.R a y 7,u.L a y 7) = (u.L a y 6,u.R a y 6) := by
  exact ⟨(u.law.left _).symm,rfl,rfl,rfl,rfl,rfl⟩

/-- For a fixed old label, an arbitrary reversible loan cannot destroy
its initial uncertainty in this closed loading stage. -/
theorem load_fibre {a b : X × P} (old : a.1 = b.1) (e : u.load a = u.load b) : a = b := by
  have h2 : u.two a = u.two b := u.mix.pair_inj e
  unfold two at h2
  rw [old] at h2
  have h1 := (u.pre2 _).inj h2
  unfold one at h1
  rw [old] at h1
  have h0 := (u.pre1 _).inj h1
  exact Prod.ext old (u.distinct (Prod.mk.inj h0).2)

theorem archive_factor {a b : X × P} (load : u.load a = u.load b) :
    u.vh a 7 = u.vh b 7 := by
  change (u.post (u.load a) |>.1,look _ _ _ (u.bank7 (u.load a))) =
    (u.post (u.load b) |>.1,look _ _ _ (u.bank7 (u.load b)))
  rw [load]


/-- A deadline visitor that has docked since mixing. The third visit
tested is included even though six is a payload-only layer. -/
def recent (i : I) :=
  Dock u.route 7 i ∧ (Dock u.route 4 i ∨ Dock u.route 5 i ∨ Dock u.route 6 i)

theorem long (len : ∀ i, 4 ≤ u.route.len i) (i : I) : ¬ u.recent i := by
  have h := len i
  unfold recent Dock
  generalize u.route.len i = n at *
  by_cases big : 7 < n
  · rw [Nat.mod_eq_of_lt big, Nat.mod_eq_of_lt (show 4 < n by omega),
        Nat.mod_eq_of_lt (show 5 < n by omega), Nat.mod_eq_of_lt (show 6 < n by omega)]
    omega
  have z : n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 := by omega
  rcases z with z|z|z|z <;> subst n <;> omega

theorem untreated (a : X × P) (i : I) (d : Dock u.route 7 i)
    (notSeen : ¬ u.recent i) : u.bank6 (u.load a) i = u.w a i := by
  have h4 : ¬ Dock u.route 4 i := fun h => notSeen ⟨d,Or.inl h⟩
  have h5 : ¬ Dock u.route 5 i := fun h => notSeen ⟨d,Or.inr (Or.inl h)⟩
  have h6 : ¬ Dock u.route 6 i := fun h => notSeen ⟨d,Or.inr (Or.inr h)⟩
  unfold bank6 Layer.aux post w
  rw [u.six.idle _ _ h6, u.five.idle _ _ h5, u.four.idle _ _ h4]

/-- Condition on the entire payload at mixing. The recent coordinates just
before seven are a joint separator, including relays through other cells. -/
theorem view_factor {a b : X × P} (e : u.w a = u.w b)
    (cut : ∀ i, u.recent i → u.bank6 (u.load a) i = u.bank6 (u.load b) i) :
    u.tag a = u.tag b := by
  have agree : ∀ i, Dock u.route 7 i → u.bank6 (u.load a) i = u.bank6 (u.load b) i := by
    intro i d
    by_cases h : u.recent i
    · exact cut i h
    rw [u.untreated a i d h,u.untreated b i d h,e]
  exact look_eq _ (u.seven.near ((),u.bank6 (u.load a)) ((),u.bank6 (u.load b)) rfl agree).2

theorem no_return (nc : ∀ i, ¬ u.recent i)
    {a b : X × P} (e : u.w a = u.w b) : u.tag a = u.tag b :=
  u.view_factor e (fun i h => False.elim (nc i h))

def due (d : A × Mask V → Option A) := ∀ a y, u.hit d a y
def retain (h : Nat → A × Mask V → Option X) := ∀ a, u.keeps h a

/-- Common decodability at the deadline is equality of the whole response
on each actual receiver tag. No helper may be selected in hindsight. -/
theorem exact_receive :
    (∃ d, u.due d) ↔ ∀ a b, u.tag a = u.tag b → u.z a = u.z b := by
  constructor
  · rintro ⟨d,h⟩ a b e
    funext y
    let t := u.law.need u.inv (u.k a) (u.off a) (u.z b y)
    have zt : u.z a t = u.z b y := u.law.forward u.f u.inv u.right _ _ _
    have ha : d (u.z a t,u.tag a) = some t := h a t
    have hb : d (u.z b y,u.tag b) = some y := h b y
    rw [zt,e,hb] at ha
    exact (congrArg (u.z a) (Option.some.inj ha)).trans zt
  · intro equ
    let d : A × Mask V → Option A := fun v =>
      open Classical in
      if p : ∃ a, u.tag a = v.2 then
        some (u.law.need u.inv (u.k p.choose) (u.off p.choose) v.1) else none
    refine ⟨d,?_⟩
    intro a y
    change d (u.z a y, u.tag a) = some y
    have h : ∃ b, u.tag b = u.tag a := ⟨a,rfl⟩
    simp only [d, dif_pos h]
    rw [← equ h.choose a h.choose_spec]
    exact congrArg some (u.law.roundtrip u.f u.inv u.left _ _ _)

/-- With a readable phase, retention uses a single rule on tagged views. -/
theorem exact_keep [Nonempty X] :
    (∃ h, u.retain h) ↔
    ∀ t, t ≤ 7 → ∀ a b, u.vh a t = u.vh b t → a.1 = b.1 := by
  constructor
  · rintro ⟨h,ok⟩ t ht a b e
    have r := ok a t ht
    rw [e, ok b t ht] at r
    exact (Option.some.inj r).symm
  · intro h
    classical
    have dec : ∀ t, ∃ d : A × Mask V → Option X,
        ∀ a, t ≤ 7 → d (u.vh a t) = some a.1 := by
      intro t
      by_cases ht : t ≤ 7
      · obtain ⟨d,ok⟩ := read_of_fits (v := fun a => u.vh a t) (x := Prod.fst) (h t ht)
        exact ⟨fun v => some (d v),fun a _ => congrArg some (ok a)⟩
      exact ⟨fun _ => none,fun _ tt => False.elim (ht tt)⟩
    exact ⟨fun t => (dec t).choose,fun a t ht => (dec t).choose_spec a ht⟩

end Rig
end Flight

#print axioms Flight.motion
#print axioms Flight.look_eq
#print axioms Flight.Layer.inj
#print axioms Flight.Layer.aux_inj
#print axioms Flight.Layer.pair_inj
#print axioms Flight.Rig.acquisition
#print axioms Flight.Rig.prior
#print axioms Flight.Rig.contacts
#print axioms Flight.Rig.load_fibre
#print axioms Flight.Rig.archive_factor
#print axioms Flight.Rig.long
#print axioms Flight.Rig.untreated
#print axioms Flight.Rig.view_factor
#print axioms Flight.Rig.no_return
#print axioms Flight.Rig.exact_receive
#print axioms Flight.Rig.exact_keep
