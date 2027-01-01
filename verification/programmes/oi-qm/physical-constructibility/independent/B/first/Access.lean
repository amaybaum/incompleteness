import Std

/- Independent component proof for a reciprocal graph. Index 0 is the
   previous launch bit and t+1 is current at physical tick t. Depth 0 of
   a path is the external driving vertex. All feedback below is XOR. -/
namespace Access

abbrev Sig := Nat → Bool
abbrev Field := Nat → Nat → Bool

/-- Cleared means net off-path inputs vanish at every tick. -/
structure Wire (H : Nat) (s : Sig) (a : Field) : Prop where
  root : ∀ t, a (t+1) 0 = s t
  low : ∀ d, a 0 (d+1) = false
  high : ∀ d, a 1 (d+1) = false
  outside : ∀ t d, H < d → a (t+1) d = false
  step : ∀ t d, d < H →
    a (t+2) (d+1) = (a t (d+1) ^^ (a (t+1) d ^^ a (t+1) (d+2)))

/-- At a receiver with one common drive and no additional net inputs. -/
structure Driven (s : Sig) (x : Sig) : Prop where
  low : x 0 = false
  high : x 1 = false
  step : ∀ t, x (t+2) = (x t ^^ s t)

/-- Identical receivers load even a shared driver by net zero. -/
theorem match_receivers {s x y : Sig} (a : Driven s x) (b : Driven s y) (t : Nat) :
    (x t ^^ y t) = false := by
  suffices x t = y t by rw [this, Bool.xor_self]
  induction t using Nat.strongRecOn with
  | ind t ih =>
    match t with
    | 0 => exact a.low.trans b.low.symm
    | 1 => exact a.high.trans b.high.symm
    | n+2 => rw [a.step, b.step, ih n (by omega)]

/-- Equality persists through arbitrary finite end reflection times. -/
theorem match_wires {H : Nat} {s : Sig} {a b : Field}
    (ha : Wire H s a) (hb : Wire H s b) (t d : Nat) :
    (a (t+1) d ^^ b (t+1) d) = false := by
  suffices a (t+1) d = b (t+1) d by rw [this, Bool.xor_self]
  induction t using Nat.strongRecOn generalizing d with
  | ind t ih =>
    cases d with
    | zero => rw [ha.root, hb.root]
    | succ d =>
      by_cases hd : d < H
      · cases t with
        | zero => rw [ha.high,hb.high]
        | succ t =>
          rw [ha.step t d hd, hb.step t d hd, ih t (by omega) d, ih t (by omega) (d+2)]
          cases t with
          | zero => rw [ha.low,hb.low]
          | succ t => rw [ih t (by omega) (d+1)]
      · rw [ha.outside t _ (by omega), hb.outside t _ (by omega)]

def lag (s : Sig) (t d : Nat) := if d ≤ t then s (t-d) else false

/-- Whole synchronized transcript without a free logger. -/
theorem transport {H : Nat} {s : Sig} {a : Field}
    (ha : Wire H s a) (t : Nat) (ht : t ≤ H) (d : Nat) :
    a (t+1) d = lag s t d := by
  induction t using Nat.strongRecOn generalizing d with
  | ind t ih =>
    cases d with
    | zero => simp [ha.root,lag]
    | succ d =>
      by_cases hd : d < H
      · cases t with
        | zero => simp [ha.high,lag]
        | succ t =>
          have e : a t (d+1) = a (t+1) (d+2) := by
            rw [ih t (by omega) (by omega) (d+2)]
            cases t with
            | zero => simp [ha.low,lag]
            | succ t =>
              rw [ih t (by omega) (by omega) (d+1)]
              simp [lag]
          rw [ha.step t d hd,e, ih t (by omega) (by omega) d]
          rw [(by decide : ∀ x y : Bool, (x ^^ (y ^^ x)) = y)]
          simp [lag]
      · rw [ha.outside t _ (by omega)]
        simp [lag,show ¬ d + 1 ≤ t by omega]

/-- A two-input listener taps the two depths and their echoes. -/
def listens (a b : Field) (d e : Nat) (x : Sig) :=
  Driven (fun t => ((a (t+1) d ^^ b (t+1) e) ^^
    (a (t+1) (d+2) ^^ b (t+1) (e+2)))) x

theorem read_pair {H d e : Nat} {s u x : Sig} {a b : Field}
    (ha : Wire H s a) (hb : Wire H u b) (hx : listens a b d e x)
    (t : Nat) (ht : t ≤ H) :
    x (t+2) = (lag s t d ^^ lag u t e) := by
  induction t using Nat.strongRecOn with
  | ind t ih =>
    have prior : x t = (lag s t (d+2) ^^ lag u t (e+2)) := by
      match t with
      | 0 => simp [hx.low,lag]
      | 1 => simp [hx.high,lag]
      | n+2 =>
        rw [ih n (by omega) (by omega)]
        simp [lag]
    rw [hx.step, prior, transport ha t ht, transport hb t ht,
      transport ha t ht, transport hb t ht]
    exact (by decide : ∀ x y : Bool, (x ^^ (y ^^ x)) = y) _ _

/-- Periodic lift of the actual ring after matched loads cancel.
    'step' moves a single term to the other side of the Boolean equation. -/
structure Ring (q : Field) : Prop where
  period : ∀ t i, q t (i+12) = q t i
  step : ∀ t i, (q (t+2) (i+1) ^^ q (t+1) i) =
    (q (t+1) (i+2) ^^ q t (i+1))

def diagonal (q : Field) (i : Nat) := q 1 (i+1) ^^ q 0 i

theorem shift {q : Field} (h : Ring q) (t i : Nat) :
    (q (t+1) (i+1) ^^ q t i) = diagonal q (i+t) := by
  induction t generalizing i with
  | zero => rfl
  | succ t ih =>
    rw [h.step t i, ih (i+1), show i+1+t = i+(t+1) by omega]

theorem expand_at {q : Field} (h : Ring q) (t i : Nat) :
    q (t+1) (i+1) = (q t i ^^ diagonal q (i+t)) := by
  rw [← shift h]
  exact (by decide : ∀ x y : Bool, x = (y ^^ (x ^^ y))) _ _

/-- Independent finite derivation for the two samples used by each cable. -/
theorem samples {q : Field} (h : Ring q) (h1 : q 1 1 = false) (h6 : q 1 6 = false) :
    (q 4 9 ^^ q 10 9) = q 1 0 ∧ (q 5 9 ^^ q 4 8) = q 0 0 := by
  have p (i : Nat) : diagonal q (i+12) = diagonal q i := by
    unfold diagonal
    rw [show i+12+1=i+1+12 by omega,h.period,h.period]
  constructor
  · rw [expand_at h 3 8, expand_at h 2 7, expand_at h 1 6, h6,
        expand_at h 9 8, expand_at h 8 7, expand_at h 7 6, expand_at h 6 5,
        expand_at h 5 4, expand_at h 4 3, expand_at h 3 2, expand_at h 2 1,
        expand_at h 1 0,p 5,p 3,p 1]
    exact (by decide : ∀ a b c x d e f : Bool,
      ((false ^^ a ^^ b ^^ c) ^^ (x ^^ d ^^ e ^^ f ^^ a ^^ b ^^ c ^^ d ^^ e ^^ f)) = x)
      (diagonal q 7) (diagonal q 9) (diagonal q 11) (q 1 0)
      (diagonal q 1) (diagonal q 3) (diagonal q 5)
  · rw [shift h 4 8]
    change (q 1 (1+12) ^^ q 0 (0+12)) = q 0 0
    rw [h.period,h.period,h1,Bool.false_xor]

def stream (q : Field) (i : Nat) (t : Nat) := q (t+1) i
def signal (x : Sig) (t : Nat) := x (t+1)

/-- Tick 13 stores the entire first period in simultaneous slots.
    Two tap circuits make a pair of actual current records at tick 16. -/
theorem access_delivers {q a b : Field} {x y : Sig} (h : Ring q)
    (h1 : q 1 1 = false) (h6 : q 1 6 = false)
    (ha : Wire 35 (stream q 8) a) (hb : Wire 35 (stream q 9) b)
    (hx : listens b b 12 6 x) (hy : listens b a 11 12 y) :
    (∀ t : Nat, t < 12 → a 14 (13-t) = q (t+1) 8 ∧ b 14 (13-t) = q (t+1) 9) ∧
    x 17 = q 1 0 ∧ y 17 = q 0 0 := by
  constructor
  · intro t ht
    rw [transport ha 13 (by decide),transport hb 13 (by decide)]
    simp [lag,stream,show 13 - (13-t) = t by omega]
  rw [read_pair hb hb hx 15 (by decide),read_pair hb ha hy 15 (by decide)]
  exact samples h h1 h6

/-- The first use and delayed use consume the same two records, with
    two copies also surviving in delay arms. -/
theorem check_twice {x y first later : Sig} {a b : Field}
    (ha : Wire 35 (signal x) a) (hb : Wire 35 (signal y) b)
    (hf : listens a b 0 0 first) (hl : listens a b 4 4 later) :
    first 18 = (x 17 ^^ y 17) ∧ later 22 = (x 17 ^^ y 17) ∧
    (∀ d : Nat, d ≤ 19 → a (17+d) d = x 17 ∧ b (17+d) d = y 17) := by
  rw [read_pair ha hb hf 16 (by decide), read_pair ha hb hl 20 (by decide)]
  refine ⟨rfl, rfl, ?_⟩
  intro d hd
  rw [show 17+d=16+d+1 by omega,transport ha (16+d) (by omega),transport hb (16+d) (by omega)]
  simp [lag,signal]

#print axioms match_receivers
#print axioms match_wires
#print axioms transport
#print axioms read_pair
#print axioms shift
#print axioms expand_at
#print axioms samples
#print axioms access_delivers
#print axioms check_twice
end Access

namespace Access

/- Eliminate the net-zero hypotheses from the local circuit proof.
   The interfaces list actual incident inputs. Each field is a trajectory,
   not a predicate assuming that a record has already arrived. -/
structure Tapped (s : Sig) (a e : Field) : Prop where
  root : ∀ t, a (t+1) 0 = s t
  low : ∀ d, a 0 (d+1) = false
  high : ∀ d, a 1 (d+1) = false
  outside : ∀ t d, 35 < d → a (t+1) d = false
  step : ∀ t d, d < 35 →
    a (t+2) (d+1) = (a t (d+1) ^^ (a (t+1) d ^^ a (t+1) (d+2)) ^^ e t (d+1))

theorem clear_taps {s : Sig} {a e : Field} (h : Tapped s a e)
    (off : ∀ t d, e t d = false) : Wire 35 s a := by
  refine ⟨h.root,h.low,h.high,h.outside,?_⟩
  intro t d hd
  rw [h.step t d hd,off,Bool.xor_false]

structure Branch where
  x : Sig
  u : Field
  v : Field

structure Connected (b : Branch) (s m : Sig) (l : Field) : Prop where
  one : Tapped (signal b.x) b.u l
  two : Wire 35 (signal b.x) b.v
  body : Driven (fun t => (s t ^^ m t ^^ (b.u (t+1) 1 ^^ b.v (t+1) 1))) b.x

theorem free_branch {b : Branch} {s m : Sig} {l : Field} (h : Connected b s m l)
    (hm : ∀ t, m t = false) (hl : ∀ t d, l t d = false) :
    Driven s b.x ∧ Wire 35 (signal b.x) b.u := by
  have u := clear_taps h.one hl
  refine ⟨⟨h.body.low,h.body.high,?_⟩,u⟩
  intro t
  rw [h.body.step,hm,match_wires u h.two,Bool.xor_false,Bool.xor_false]

structure Receivers where
  a : Branch
  b : Branch

def load (f g : Sig) (t : Nat) := f (t+1) ^^ g (t+1)
def response (r : Receivers) := load r.a.x r.b.x
def blank : Sig := fun _ => false
def off : Field := fun _ _ => false

def Install (r : Receivers) (s m : Sig) (l : Field) :=
  Connected r.a s m l ∧ Connected r.b s blank off

theorem paired {r : Receivers} {s m : Sig} {l : Field} (h : Install r s m l)
    (hm : ∀ t, m t = false) (hl : ∀ t d, l t d = false) :
    Driven s r.a.x ∧ Wire 35 (signal r.a.x) r.a.u ∧ ∀ t, response r t = false := by
  have a := free_branch h.1 hm hl
  have b := free_branch h.2 (fun _ => rfl) (fun _ _ => rfl)
  exact ⟨a.1,a.2,fun t => match_receivers a.1 b.1 (t+1)⟩

/-- Cable indexed from its receiving end. Only the causal front matters.
    The pulse at depth H may be the supplied external late input. -/
structure Pulse (H o : Nat) (z : Bool) (c : Field) : Prop where
  quiet : ∀ t, t < o → c (t+1) 0 = false
  low : ∀ d, d < H → c o d = false
  high : ∀ d, d ≤ H → c (o+1) d = if d=H then z else false
  step : ∀ t d, d < H → c (o+t+2) d =
    (c (o+t) d ^^ (if d = 0 then false else c (o+t+1) (d-1)) ^^ c (o+t+1) (d+1))

theorem front {H o : Nat} {z : Bool} {c : Field} (h : Pulse H o z c)
    (t d : Nat) (hd : d+t ≤ H) :
    c (o+t+1) d = if d+t=H then z else false := by
  induction t using Nat.strongRecOn generalizing d with
  | ind t ih =>
    cases t with
    | zero => exact h.high d hd
    | succ t =>
      have prior : c (o+t) d = false := by
        cases t with
        | zero => exact h.low d (by omega)
        | succ n =>
          rw [← Nat.add_assoc, ih n (by omega) d (by omega),if_neg (by omega)]
      have prev : (if d = 0 then false else c (o+t+1) (d-1)) = false := by
        split
        · rfl
        · rw [ih t (by omega) (d-1) (by omega),if_neg (by omega)]
      rw [show o+(t+1)+1 = o+t+2 by omega, h.step t d (by omega),prior,prev,ih t (by omega) (d+1) (by omega)]
      rw [show d+1+t=d+(t+1) by omega,Bool.false_xor,Bool.false_xor]

theorem cable {H o : Nat} {z : Bool} {c : Field} (h : Pulse H o z c)
    (t : Nat) (ht : t ≤ o+H) :
    c (t+1) 0 = if t=o+H then z else false := by
  by_cases a : t < o
  · rw [h.quiet t a,if_neg (by omega)]
  have e := front h (t-o) 0 (by omega)
  rw [show o+(t-o)=t by omega] at e
  simp only [show 0+(t-o)=H ↔ t=o+H by omega] at e
  exact e

/-- Add a first response pulse at tick 15, with full feedback from earlier
    q values through the receiving site's previous slot. -/
theorem add_request {x r u v : Sig} (hx : Driven u x)
    (hr : Driven (fun t => (u t ^^ v t)) r) (hv : ∀ t, t<15 → v t=false) :
    r 17 = (x 17 ^^ v 15) := by
  have earlier (n : Nat) (hn : n ≤ 16) : r n = x n := by
    induction n using Nat.strongRecOn with
    | ind n ih =>
      match n with
      | 0 => rw [hr.low,hx.low]
      | 1 => rw [hr.high,hx.high]
      | k+2 => rw [hr.step,hx.step,hv k (by omega),Bool.xor_false,ih k (by omega) (by omega)]
  rw [hr.step 15,hx.step 15,earlier 15 (by decide),Bool.xor_assoc]

inductive Mode where
  | silent
  | west
  | east

def Mode.pick {α : Type} (m : Mode) (z x y : α) : α :=
  match m with
  | .silent => z
  | .west => x
  | .east => y

def feed (a b : Field) (d e : Nat) (t : Nat) :=
  ((a (t+1) d ^^ b (t+1) e) ^^ (a (t+1) (d+2) ^^ b (t+1) (e+2)))

def side (f g l k : Sig) (t d : Nat) :=
  if d = 2 then load f g t else if d = 4 ∨ d = 6 then load l k t else false
def taps8 (m : Mode) (y r : Receivers) (t d : Nat) :=
  if d=12 ∨ d=14 then response y t ^^ m.pick false false (response r t) else false
def taps9 (m : Mode) (x y r : Receivers) (t d : Nat) :=
  if d=6 ∨ d=8 ∨ d=12 ∨ d=14 then response x t ^^ m.pick false (response r t) false
  else if d=11 ∨ d=13 then response y t ^^ m.pick false false (response r t) else false

/-- The physical local wiring constraints, including the matched but
    independently evolving arms. Lift the source indices periodically. -/
structure Plant (m : Mode) (bias j : Bool) where
  q : Field
  a : Field
  a' : Field
  b : Field
  b' : Field
  B : Field
  Q : Field
  x : Receivers
  y : Receivers
  r : Receivers
  f : Sig
  g : Sig
  l : Sig
  k : Sig
  period : ∀ t i, q t (i+12) = q t i
  step : ∀ t i, (q (t+2) (i+1) ^^ q (t+1) i) =
    (q (t+1) (i+2) ^^ q t (i+1) ^^
    (if (i+1)%12 = 8 then a (t+1) 1 ^^ a' (t+1) 1
     else if (i+1)%12 = 9 then b (t+1) 1 ^^ b' (t+1) 1 else false))
  eight : Tapped (stream q 8) a (taps8 m y r)
  eight' : Wire 35 (stream q 8) a'
  nine : Tapped (stream q 9) b (taps9 m x y r)
  nine' : Wire 35 (stream q 9) b'
  bias_in : Pulse 15 0 bias B
  j_in : Pulse 2 13 j Q
  xpair : Install x (feed b b 12 6) (load f g) (side f g l k)
  ypair : Install y (feed b a 11 12) (load f g) (side f g l k)
  rpair : Install r (fun t => (m.pick blank (feed b b 12 6) (feed b a 11 12) t ^^
    (B (t+1) 0 ^^ Q (t+1) 0))) blank off
  f_use : listens x.a.u y.a.u 0 0 f
  g_use : listens x.a.u y.a.u 0 0 g
  l_use : listens x.a.u y.a.u 4 4 l
  k_use : listens x.a.u y.a.u 4 4 k

theorem installed {m : Mode} {bias j : Bool} (w : Plant m bias j)
    (h1 : w.q 1 1 = false) (h6 : w.q 1 6 = false) :
    Ring w.q ∧
    (∀ t : Nat, t < 12 → w.a 14 (13-t) = w.q (t+1) 8 ∧ w.b 14 (13-t) = w.q (t+1) 9) ∧
    w.x.a.x 17 = w.q 1 0 ∧ w.y.a.x 17 = w.q 0 0 ∧
    w.r.a.x 17 = (m.pick false (w.q 1 0) (w.q 0 0) ^^ (bias ^^ j)) ∧
    w.f 18 = (w.q 1 0 ^^ w.q 0 0) ∧ w.l 22 = (w.q 1 0 ^^ w.q 0 0) ∧
    (∀ d : Nat, d ≤ 19 → w.x.a.u (17+d) d = w.q 1 0 ∧ w.y.a.u (17+d) d = w.q 0 0 ∧
      w.r.a.u (17+d) d = w.r.a.x 17) := by
  have fg (t : Nat) : load w.f w.g t = false :=
    match_receivers w.f_use w.g_use (t+1)
  have lk (t : Nat) : load w.l w.k t = false :=
    match_receivers w.l_use w.k_use (t+1)
  have sl (t d : Nat) : side w.f w.g w.l w.k t d = false := by simp [side,fg,lk]
  obtain ⟨xx,xu,xz⟩ := paired w.xpair fg sl
  obtain ⟨yy,yu,yz⟩ := paired w.ypair fg sl
  obtain ⟨rr,ru,rz⟩ := paired w.rpair (fun _ => rfl) (fun _ _ => rfl)
  have ha := clear_taps w.eight (by
    intro t d
    simp [taps8,yz,rz]
    cases m <;> simp [Mode.pick])
  have hb := clear_taps w.nine (by
    intro t d
    simp [taps9,xz,yz,rz]
    cases m <;> simp [Mode.pick])
  have h : Ring w.q := by
    refine ⟨w.period,?_⟩
    intro t i
    rw [w.step,match_wires ha w.eight',match_wires hb w.nine']
    simp
  obtain ⟨tr,xv,yv⟩ := access_delivers h h1 h6 ha hb xx yy
  obtain ⟨fv,lv,copies⟩ := check_twice xu yu w.f_use w.l_use
  rw [xv,yv] at fv lv copies
  refine ⟨h,tr,xv,yv,?_,fv,lv,?_⟩
  · have empty : Driven blank blank := ⟨rfl,rfl,fun _ => rfl⟩
    have base : Driven (m.pick blank (feed w.b w.b 12 6) (feed w.b w.a 11 12))
        (m.pick blank w.x.a.x w.y.a.x) := by
      cases m
      · exact empty
      · exact xx
      · exact yy
    have ans := add_request (v:=fun t => w.B (t+1) 0 ^^ w.Q (t+1) 0) base rr (by
      intro t ht
      rw [cable w.bias_in t (by omega),cable w.j_in t (by omega),
        if_neg (by omega),if_neg (by omega)]
      rfl)
    rw [cable w.bias_in 15 (by decide),cable w.j_in 15 (by decide),
      if_pos (by decide),if_pos (by decide)] at ans
    rw [ans]
    cases m <;> simp [Mode.pick,blank,xv,yv]
  · intro d hd
    refine ⟨(copies d hd).1,(copies d hd).2,?_⟩
    rw [show 17+d=16+d+1 by omega,transport ru (16+d) (by omega)]
    simp [lag,signal]

#print axioms clear_taps
#print axioms free_branch
#print axioms paired
#print axioms front
#print axioms cable
#print axioms add_request
#print axioms installed
end Access

namespace Access

/-- One actual loaded trial for given labels. No hypothesis on the other
    launch slots is needed for the response theorem. -/
structure Trial (m : Mode) (b j x y : Bool) where
  w : Plant m b j
  one : w.q 1 1 = false
  six : w.q 1 6 = false
  first : w.q 1 0 = x
  second : w.q 0 0 = y

def scored {m : Mode} {b j x y : Bool} (t : Trial m b j x y) : Nat :=
  if t.w.r.a.x 17 = (if j then y else x) then 1 else 0

def both {m : Mode} {b j x y : Bool} (t : Trial m b j x y) : Nat :=
  if t.w.x.a.x 17 = x ∧ t.w.y.a.x 17 = y then 1 else 0

def hit (m : Mode) (b j x y : Bool) : Nat :=
  if (m.pick false x y ^^ (b ^^ j)) = (if j then y else x) then 1 else 0

theorem pointwise {m : Mode} {b j x y : Bool} (t : Trial m b j x y) :
    scored t = hit m b j x y ∧ both t = 1 := by
  obtain ⟨_,_,hx,hy,hr,_⟩ := installed t.w t.one t.six
  simp [scored,both,hit,hr,hx,hy,t.first,t.second]

def sumFour (f : Bool → Bool → Nat) :=
  f false false + f false true + f true false + f true true

def tally (f : Nat → Bool → Bool → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => tally f n + sumFour (f n)

theorem tally_same (f : Nat → Bool → Bool → Nat) (k : Nat)
    (h : ∀ i, sumFour (f i) = k) (n : Nat) : tally f n = n*k := by
  induction n with
  | zero => simp [tally]
  | succ n ih => rw [tally,ih,h,Nat.succ_mul]

def rate (m : Mode) (b j : Bool) : Nat :=
  match m,j with
  | .west,false => if b then 0 else 4
  | .east,true => if b then 4 else 0
  | _,_ => 2

theorem check_rate (m : Mode) (b j : Bool) : sumFour (hit m b j) = rate m b j := by
  cases m <;> cases b <;> cases j <;> decide

/-- 2048 groups of four input assignments for each late request.
    This counts physical deliveries. The product law and setup are supplied. -/
theorem weights {m : Mode} {b : Bool}
    (t : ∀ (_ : Nat) (j x y : Bool), Trial m b j x y) (j : Bool) :
    tally (fun i x y => scored (t i j x y)) 2048 = 2048 * rate m b j ∧
    tally (fun i x y => both (t i j x y)) 2048 = 8192 := by
  constructor
  · apply tally_same
    intro i
    simp only [(pointwise _).1]
    exact check_rate m b j
  · change _ = 2048 * 4
    apply tally_same
    intro i
    simp only [(pointwise _).2]
    rfl

#print axioms pointwise
#print axioms tally_same
#print axioms check_rate
#print axioms weights

end Access
