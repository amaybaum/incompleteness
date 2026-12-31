import Std

/-!
# Selection at the first contact with a request
A conditional Boolean instance of the second-order shear and swap.
The static source and the rotating command train are part of the state.
-/

namespace DelayedUse

def bit (x y : Bool) := Bool.xor x y

def maj (x y z : Bool) := (x && y) || (x && z) || (y && z)

def select (a b q : Bool) := if q then b else a

def terminal (p x y q : Bool) := bit p (maj x y q)

/-- The full first-contact criterion with both code polarities. -/
theorem contact_iff : ∀ a b p x y r s : Bool,
    (∀ q : Bool, terminal p x y (bit q r) = bit (select a b q) s) ↔
    (if a = b then x = y ∧ x = bit (bit a s) p
     else x ≠ y ∧ p = bit (bit a s) r) := by
  decide

/-- The older slot is the only obstruction when the other two summaries are free. -/
theorem free_summaries {H : Type} (a b p : H → Bool) (r s : Bool) :
    (∃ x y : H → Bool, ∀ h q,
      terminal (p h) (x h) (y h) (bit q r) = bit (select (a h) (b h) q) s) ↔
    (∀ h, a h ≠ b h → p h = bit (bit (a h) s) r) := by
  constructor
  · rintro ⟨x, y, hxy⟩ h hab
    have hx := (contact_iff _ _ _ _ _ _ _).mp (hxy h)
    rw [if_neg hab] at hx
    exact hx.2
  · intro hp
    refine ⟨fun h => if a h = b h then bit (bit (a h) s) (p h) else false,
      fun h => if a h = b h then bit (bit (a h) s) (p h) else true, ?_⟩
    intro h
    apply (contact_iff _ _ _ _ _ _ _).mpr
    by_cases hab : a h = b h
    · simp only [if_pos hab, and_self]
    · simp only [if_neg hab]
      exact ⟨by decide, hp h hab⟩

/-- An arbitrary unary signal on the carrier cannot repair a common older slot
on the two ordered disagreements. -/
theorem obstruction : ∀ p x y u v j k s : Bool,
    terminal p x y j = bit false s →
    terminal p x y k = bit true s →
    terminal p u v j = bit true s →
    terminal p u v k = bit false s → False := by
  decide

structure Pair where
  a : Bool
  b : Bool
  deriving DecidableEq

def both (a : Bool) : Pair := ⟨a, a⟩
def mix (x y : Pair) : Pair := ⟨bit x.a y.a, bit x.b y.b⟩

structure Train where
  head : Bool
  one : Bool
  two : Bool
  three : Bool
  four : Bool
  five : Bool

def advance (v : Train) : Train :=
  ⟨v.one, v.two, v.three, v.four, v.five, v.head⟩

def retreat (v : Train) : Train :=
  ⟨v.five, v.head, v.one, v.two, v.three, v.four⟩

/-- Each schedule uses the same pulse at two successive positions. -/
def early (q : Bool) : Train := ⟨false, false, q, q, false, false⟩
def delayed (q : Bool) : Train := ⟨false, false, false, q, q, false⟩
def deferred (q : Bool) : Train := ⟨false, false, false, false, q, q⟩

/-- Arbitrary sets of actuator and helper sites. -/
structure Slice (I E : Type) where
  holder : Pair
  load : Bool
  phase : Bool
  feed : I → Pair
  act : I → Bool
  aux : E → Bool

variable {I E : Type}

def add (x y : Slice I E) : Slice I E :=
  ⟨mix x.holder y.holder, bit x.load y.load, bit x.phase y.phase,
   fun i => mix (x.feed i) (y.feed i), fun i => bit (x.act i) (y.act i),
   fun e => bit (x.aux e) (y.aux e)⟩

structure State (I E : Type) where
  source : Pair
  carrier : Train
  prev : Slice I E
  cur : Slice I E

/-- A fixed arbitrary feedback law for all feeder and helper sites. It sees
the whole current interior and the head, with memory in the evolving sites. -/
abbrev Program (I E : Type) := Slice I E → Bool → (I → Pair) × (E → Bool)

def drive (P : Program I E) (x : State I E) : Slice I E :=
  let c := x.cur
  let u := x.carrier.head
  let f := P c u
  ⟨if c.load then x.source else both false, true, !c.phase, f.1,
   fun i => maj (c.feed i).a (c.feed i).b u, f.2⟩

def step (P : Program I E) (x : State I E) : State I E :=
  ⟨x.source, advance x.carrier, x.cur, add x.prev (drive P x)⟩

def back (P : Program I E) (x : State I E) : State I E :=
  let y := State.mk x.source (retreat x.carrier) x.cur x.prev
  ⟨x.source, y.carrier, add x.cur (drive P y), x.prev⟩

theorem add_twice (x y : Slice I E) : add (add x y) y = x := by
  have hb : ∀ a b : Bool, bit (bit a b) b = a := by decide
  have hp : ∀ a b : Pair, mix (mix a b) b = a := by
    intro a b
    simp [mix, hb]
  simp [add, hb, hp]

theorem reversible (P : Program I E) (x : State I E) :
    back P (step P x) = x ∧ step P (back P x) = x := by
  constructor
  · change State.mk x.source x.carrier (add (add x.prev (drive P x)) (drive P x)) x.cur = x
    rw [add_twice]
  · let z := drive P ⟨x.source, retreat x.carrier, x.cur, x.prev⟩
    change State.mk x.source x.carrier x.prev (add (add x.cur z) z) = x
    rw [add_twice]

def run (P : Program I E) : Nat → State I E → State I E
  | 0, x => x
  | n + 1, x => step P (run P n x)

def ready (older : Bool) : Slice I E :=
  ⟨both false, !older, older, fun _ => both false, fun _ => false, fun _ => false⟩

def start (d : Pair) (v : Train) : State I E :=
  ⟨d, v, ready true, ready false⟩

/-- Ordinary fresh starts. Both holder slots are initially blank. Both bits
are present together at each current slice from tick one through tick four. -/
theorem retention (P : Program I E) (d : Pair) (v : Train) :
    let x : State I E := start d v
    x.prev.holder = both false ∧ x.cur.holder = both false ∧
    (run P 1 x).cur.holder = d ∧ (run P 2 x).cur.holder = d ∧
    (run P 3 x).cur.holder = d ∧ (run P 4 x).cur.holder = d ∧
    (run P 5 x).prev.holder = d := by
  rcases d with ⟨a, b⟩
  cases a <;> cases b <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- No release signal can be seen inside the machine before the listed cut.
The head on that cut is read in computing the following cut. -/
def isolated (P : Program I E) (t : Nat) (send : Bool → Train) : Prop :=
  ∀ d (p c : Slice I E) q r n, n ≤ t →
    let x := run P n ⟨d, send q, p, c⟩
    let y := run P n ⟨d, send r, p, c⟩
    x.prev = y.prev ∧ x.cur = y.cur

theorem isolation (P : Program I E) :
    isolated P 2 early ∧ isolated P 3 delayed ∧ isolated P 4 deferred := by
  refine ⟨?_, ?_, ?_⟩
  · intro d p c q r n hn
    have h : n = 0 ∨ n = 1 ∨ n = 2 := by omega
    rcases h with rfl | rfl | rfl <;> exact ⟨rfl, rfl⟩
  · intro d p c q r n hn
    have h : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
    rcases h with rfl | rfl | rfl | rfl <;> exact ⟨rfl, rfl⟩
  · intro d p c q r n hn
    have h : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
    rcases h with rfl | rfl | rfl | rfl | rfl <;> exact ⟨rfl, rfl⟩

def answer (d : Pair) (q : Bool) : Bool := select d.a d.b q

def Excluded (P : Program I E) (p c : Slice I E) (send : Bool → Train) (t : Nat) : Prop :=
  ∀ n, n ≤ t → ∀ i s, ¬ ∀ d q,
    (run P n ⟨d, send q, p, c⟩).cur.act i = bit (answer d q) s

private theorem blind : ∀ s u : Bool, u = bit false s → u = bit true s → False := by
  decide

/-- No restriction on the common initial interior, feedback, auxiliary sites
or encoding of the two command values. -/
theorem bounds (P : Program I E) (p c : Slice I E) (mark : Bool → Bool) :
    Excluded P p c (fun q => early (mark q)) 3 ∧
    Excluded P p c (fun q => delayed (mark q)) 4 := by
  constructor
  · intro n hn i s h
    have h0 := h ⟨false, true⟩ false
    have h1 := h ⟨false, true⟩ true
    have h2 := h ⟨true, false⟩ false
    have h3 := h ⟨true, false⟩ true
    have hn' : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 := by omega
    rcases hn' with rfl | rfl | rfl | rfl
    · exact blind s _ h0 h1
    · exact blind s _ h0 h1
    · exact blind s _ h0 h1
    · let v := fun d => run P 2 ⟨d, early (mark false), p, c⟩
      let a := v ⟨false, true⟩
      let b := v ⟨true, false⟩
      exact obstruction (a.prev.act i) (a.cur.feed i).a (a.cur.feed i).b
        (b.cur.feed i).a (b.cur.feed i).b (mark false) (mark true) s h0 h1 h2 h3
  · intro n hn i s h
    have h0 := h ⟨false, true⟩ false
    have h1 := h ⟨false, true⟩ true
    have h2 := h ⟨true, false⟩ false
    have h3 := h ⟨true, false⟩ true
    have hn' : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
    rcases hn' with rfl | rfl | rfl | rfl | rfl
    · exact blind s _ h0 h1
    · exact blind s _ h0 h1
    · exact blind s _ h0 h1
    · exact blind s _ h0 h1
    · let v := fun d => run P 3 ⟨d, delayed (mark false), p, c⟩
      let a := v ⟨false, true⟩
      let b := v ⟨true, false⟩
      exact obstruction (a.prev.act i) (a.cur.feed i).a (a.cur.feed i).b
        (b.cur.feed i).a (b.cur.feed i).b (mark false) (mark true) s h0 h1 h2 h3

/-- An exact codeword may use many sites and ticks. It suffices to require
one differing bit anywhere in a fixed set of output events. -/
theorem no_fixed_code {P : Program I E} {p c : Slice I E} {send : Bool → Train} {t : Nat}
    (he : Excluded P p c send t) {J : Type} (site : J → I) (tick : J → Nat)
    (ht : ∀ j, tick j ≤ t) (code : Bool → J → Bool) (hd : code false ≠ code true) :
    ¬ ∀ d q j, (run P (tick j) ⟨d, send q, p, c⟩).cur.act (site j) = code (answer d q) j := by
  intro h
  apply hd
  funext j
  by_cases heq : code false j = code true j
  · exact heq
  · exfalso
    have unary : ∀ a b : Bool, a ≠ b → b = bit true a := by decide
    have enc : ∀ z, code z j = bit z (code false j) := by
      intro z
      cases z
      · exact (show ∀ a : Bool, a = bit false a by decide) _
      · exact unary _ _ heq
    exact he _ (ht j) (site j) (code false j) (fun d q => (h d q j).trans (enc _))

theorem no_earlier_data (P : Program I E) (p c : Slice I E) (d e : Pair) (v : Train)
    (n : Nat) (hn : n ≤ 2) :
    (run P n ⟨d, v, p, c⟩).cur.act = (run P n ⟨e, v, p, c⟩).cur.act := by
  have h : n = 0 ∨ n = 1 ∨ n = 2 := by omega
  rcases h with rfl | rfl | rfl <;> rfl

inductive Lane
  | request | left | right | same | toggle

/-- One law for all three release times. The helper is a physical alternative
if its own current counts as the action. It has no effect on the five actuators. -/
def route : Program Lane Unit := fun c q =>
  let a := c.holder.a
  let b := c.holder.b
  let f := if c.load then both a else if c.phase then
      (if q then both b else Pair.mk a (a || b))
    else c.holder
  (fun i => match i with
    | .request => f
    | .left => both a
    | .right => both b
    | .same => both (a == b)
    | .toggle => ⟨false, bit a b⟩,
   fun _ => if c.load || c.phase then false else select a b q)

def trial (d : Pair) (v : Train) (n : Nat) := run route n (start d v)

/-- The same machine realizes both minima. Even deferring the release
until the last contact is sufficient at tick five. -/
theorem sharp (d : Pair) (q : Bool) :
    (trial d (early q) 4).cur.act .request = answer d q ∧
    (trial d (delayed q) 4).cur.act .request = (d.a || (q && d.b)) ∧
    (trial d (delayed q) 5).cur.act .request = answer d q ∧
    (trial d (deferred q) 4).prev.act .request = d.a ∧
    (trial d (deferred q) 4).cur.feed .request = ⟨false, bit d.a d.b⟩ ∧
    (trial d (deferred q) 5).cur.act .request = answer d q := by
  rcases d with ⟨a, b⟩
  cases a <;> cases b <;> cases q <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Pair, relation, parity code and an actual alternative output on the same run. -/
theorem alternatives (d : Pair) (q : Bool) :
    let y := (trial d (delayed q) 3).cur
    let z := (trial d (delayed q) 4).cur
    y.act .left = d.a ∧ y.act .right = d.b ∧ y.act .same = (d.a == d.b) ∧
    z.act .left = d.a ∧ z.act .toggle = (q && bit d.a d.b) ∧
    bit (z.act .left) (z.act .toggle) = answer d q ∧ z.aux () = answer d q := by
  rcases d with ⟨a, b⟩
  cases a <;> cases b <;> cases q <;> exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

#print axioms contact_iff
#print axioms free_summaries
#print axioms obstruction
#print axioms reversible
#print axioms retention
#print axioms isolation
#print axioms bounds
#print axioms no_fixed_code
#print axioms no_earlier_data
#print axioms sharp
#print axioms alternatives

end DelayedUse
