import Recorder
import Reachable

/-!
A → B, differences-only diagnostic. Rational ensembles may contain
duplicate atoms and arbitrary hidden correlations on the ring. Sampling
and retaining labels are diagnostic grants, not new native operations.
-/
namespace Moving
open RingRead Joint

abbrev Bits := Bool × Bool
abbrev Row := State × Rat

def index (start : Site) : Nat → Site
  | 0 => start
  | n+1 => index start n - 1

def pair (t : Nat) (s : State) : Bits :=
  (ray s (index 0 t),ray s (index 1 t))

theorem follows (t : Nat) (s : State) :
    pair (t+1) (wave s) = pair t s := by
  have cancel : ∀ i : Site, i-1+1 = i := by decide
  simp only [pair,index,propagate,cancel]

theorem transport (n : Nat) (s : State) : pair n (run n s) = pair 0 s := by
  induction n with
  | zero => rfl
  | succ n ih => rw [run,follows,ih]

theorem delivered (n : Nat) (s : State) (stock : Stock s) :
    pair n (run n s) = (s.q 0,s.p 0) := by
  rw [transport]
  change (s.q 0 ^^ s.p 11, s.q 1 ^^ s.p 0) = _
  rw [stock.1,stock.2 1 (by decide) (by decide)]
  simp

theorem cuts :
    (index 0 2,index 1 2) = (10,11) ∧
    (index 0 3,index 1 3) = (9,10) ∧
    (index 0 6,index 1 6) = (6,7) := by decide

inductive Mode where
  | wait | first | second | both

def expose : Mode → Bits → Bits
  | .wait, _ => (false,false)
  | .first, b => (b.1,false)
  | .second, b => (false,b.2)
  | .both, b => b

def alphabet : Alphabet Bits where
  items := [(false,false),(false,true),(true,false),(true,true)]
  distinct := by decide
  complete := by
    rintro ⟨x,y⟩
    cases x <;> cases y <;> simp

structure Law where
  tick : Nat
  rows : List Row

/-- This is a mask on the four current cells at each fixed clock.
It neither inspects hidden state nor runs an experiment. -/
abbrev Mask := Nat → Bits → Bool

def mass (p : Law) : Rat := total p.rows Prod.snd

def event (p : Law) (g : Mask) : Rat :=
  total p.rows (fun r => if g p.tick (pair p.tick r.1) then r.2 else 0)

def cell (p : Law) (z : Bits) : Rat := event p (fun _ k => decide (z = k))

def read (p : Law) (u : Mode) (b : Bits) : Rat :=
  event p (fun _ k => decide (b = expose u k))

def move (t : Nat) (u : Mode) (b : Bits) (r : Row) : Row :=
  (wave r.1, if b = expose u (pair t r.1) then r.2 else 0)

def update (p : Law) (u : Mode) (b : Bits) : Law :=
  ⟨p.tick+1,p.rows.map (move p.tick u b)⟩

def normalize (p : Law) (_ : 0 < mass p) : Law :=
  ⟨p.tick,p.rows.map (fun r => (r.1,r.2 / mass p))⟩

def Sound (p : Law) : Prop := (∀ r ∈ p.rows, 0 ≤ r.2) ∧ mass p ≤ 1

/-- Any chosen set of incident seeds, then just positive selections.
No assumption of a source for every point or every mixture. -/
inductive Reach (seed : Law → Prop) : Law → Prop
  | start {p} : seed p → Sound p → Reach seed p
  | select {p} : Reach seed p → (u : Mode) → (b : Bits) →
      (h : 0 < mass (update p u b)) → Reach seed (normalize (update p u b) h)

abbrev Protocol := Tree Mode Bits Mode

def model (seed : Law → Prop) : Model Law Mask Mode Bits Mode Bits where
  reports := alphabet
  replies := alphabet
  reachable := Reach seed
  mass := mass
  weight := event
  action := fun _ _ => True
  terminal := fun _ _ => True
  legal := fun _ _ => True
  update := update
  posterior := normalize
  read := read

theorem total_add {X : Type} (l : List X) (f g : X → Rat) :
    total l (fun x => f x + g x) = total l f + total l g := by
  induction l with
  | nil => exact (Rat.zero_add 0).symm
  | cons x l ih =>
    rw [total,ih,total,total,Rat.add_assoc,Rat.add_assoc,Rat.add_left_comm (g x)]

theorem swap {X Y : Type} (l : List X) (k : List Y) (f : X → Y → Rat) :
    total l (fun x => total k (f x)) = total k (fun y => total l (fun x => f x y)) := by
  induction l with
  | nil => exact (total_zero k).symm
  | cons x l ih =>
    simp only [total,ih]
    exact (total_add k (f x) (fun y => total l (fun x => f x y))).symm

/-- The profile has only the information of the four cells and clock. -/
theorem expand (p : Law) (g : Mask) :
    event p g = total alphabet.items (fun z => if g p.tick z then cell p z else 0) := by
  have pick : (fun r : Row => if g p.tick (pair p.tick r.1) then r.2 else 0) =
      fun r => total alphabet.items (fun z =>
        if z = pair p.tick r.1 then (if g p.tick z then r.2 else 0) else 0) := by
    funext r
    exact (total_isolate alphabet (pair p.tick r.1)
      (fun z => if g p.tick z then r.2 else 0)).symm
  unfold event
  rw [pick,swap p.rows alphabet.items
    (fun r z => if z = pair p.tick r.1 then (if g p.tick z then r.2 else 0) else 0)]
  apply congrArg (total alphabet.items)
  funext z
  by_cases yes : g p.tick z = true
  · simp only [yes,if_true,cell,event,decide_eq_true_eq]
  · simp only [if_neg yes,ite_self,total_zero]

theorem mass_event (p : Law) : event p (fun _ _ => true) = mass p := by
  simp only [event,if_true,mass]

theorem same_cells (seed : Law → Prop) {p q : Law} (clock : p.tick = q.tick)
    (agree : ∀ z, cell p z = cell q z) : Same (model seed) p q := by
  have all : event p = event q := by
    funext g
    rw [expand,expand,clock,funext agree]
  refine ⟨?_,all⟩
  change mass p = mass q
  rw [← mass_event,← mass_event,all]

theorem read_mass (p : Law) (u : Mode) (b : Bits) :
    mass (update p u b) = read p u b := by
  simp only [mass,update,total_map,move,read,event,decide_eq_true_eq]

/-- Restrict the actual row and advance its entire microscopic state.
Pulling back the next mask consults only the current moving pair. -/
theorem pull (p : Law) (u : Mode) (b : Bits) (g : Mask) :
    event (update p u b) g =
    event p (fun t k => decide (b = expose u k) && g (t+1) k) := by
  simp only [event,update,total_map,move,follows]
  apply congrArg (total p.rows)
  funext r
  by_cases yes : b = expose u (pair p.tick r.1)
  · simp [yes]
  · simp [yes]

theorem partition (p : Law) (u : Mode) :
    total alphabet.items (read p u) = mass p := by
  unfold read event
  simp only [decide_eq_true_eq]
  rw [swap alphabet.items p.rows
    (fun b r => if b = expose u (pair p.tick r.1) then r.2 else 0)]
  apply congrArg (total p.rows)
  funext r
  exact total_isolate alphabet (expose u (pair p.tick r.1)) (fun _ => r.2)

theorem nonneg {X : Type} (l : List X) (f : X → Rat)
    (h : ∀ x ∈ l, 0 ≤ f x) : 0 ≤ total l f := by
  induction l with
  | nil => exact Rat.le_refl
  | cons x l ih =>
    rw [total]
    exact Rat.add_nonneg (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem move_nonneg (p : Law) (hp : Sound p) (u : Mode) (b : Bits) :
    ∀ r ∈ (update p u b).rows, 0 ≤ r.2 := by
  intro r hr
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hr
  simp only [move]
  split
  · exact hp.1 x hx
  · exact Rat.le_refl

theorem zero_div {y : Rat} (h : 0 < y) : 0 / y = 0 := by
  have d := Rat.mul_div_cancel (a:=0) (Rat.ne_of_gt h)
  rwa [Rat.zero_mul] at d

theorem div_add (x z : Rat) {y : Rat} (h : 0 < y) :
    (x+z)/y = x/y + z/y := by
  have d := Rat.ne_of_gt h
  rw [← Rat.mul_div_cancel (a:=x/y+z/y) d,Rat.add_mul,
    Rat.div_mul_cancel d,Rat.div_mul_cancel d]

theorem div_pos {x y : Rat} (hx : 0 ≤ x) (hy : 0 < y) : 0 ≤ x/y := by
  apply Rat.not_lt.mp
  intro neg
  have lo := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt neg) (Rat.le_of_lt hy)
  rw [Rat.mul_zero,Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hy)] at lo
  rw [Rat.le_antisymm lo hx,zero_div hy] at neg
  exact Rat.lt_irrefl neg

theorem divide {X : Type} (l : List X) (f : X → Rat) {r : Rat} (h : 0 < r) :
    total l (fun x => f x / r) = total l f / r := by
  induction l with
  | nil => exact (zero_div h).symm
  | cons x l ih => rw [total,ih,total,div_add _ _ h]

theorem normal_mass (p : Law) (h : 0 < mass p) : mass (normalize p h) = 1 := by
  change total (p.rows.map (fun r => (r.1,r.2 / mass p))) Prod.snd = 1
  rw [total_map,divide p.rows Prod.snd h]
  exact (show mass p / mass p = 1 from by
    have d := Rat.mul_div_cancel (a:=1) (Rat.ne_of_gt h)
    rwa [Rat.one_mul] at d)

theorem normal_event (p : Law) (h : 0 < mass p) (g : Mask) :
    event (normalize p h) g = event p g / mass p := by
  simp only [event,normalize,total_map]
  rw [← divide _ _ h]
  apply congrArg (total p.rows)
  funext r
  change (if g p.tick (pair p.tick r.1) then r.2 / mass p else 0) =
    (if g p.tick (pair p.tick r.1) then r.2 else 0) / mass p
  by_cases yes : g p.tick (pair p.tick r.1) = true
  · rw [if_pos yes,if_pos yes]
  · rw [if_neg yes,if_neg yes,zero_div h]

variable (seed : Law → Prop)

theorem sound {p : Law} (reach : Reach seed p) : Sound p := by
  induction reach with
  | start _ ok => exact ok
  | @select p _ u b pos ih =>
    constructor
    · intro x hx
      obtain ⟨r,hr,rfl⟩ := List.mem_map.mp hx
      exact div_pos (move_nonneg p ih u b r hr) pos
    · rw [normal_mass]
      exact Rat.le_refl

theorem menus : Menu (model seed) := by
  intro _ _ _
  exact ⟨fun _ => Iff.rfl,fun _ => Iff.rfl⟩

theorem composition : Composition (model seed) where
  stop := fun _ _ _ => Iff.rfl
  step := fun _ _ _ _ => ⟨fun _ => ⟨trivial,fun _ _ => trivial⟩,fun _ => trivial⟩

theorem branches : Branch (model seed) := by
  intro p q matched u _ _ b
  have agree : event p = event q := matched.2.2.2
  constructor
  · change mass (update p u b) = mass (update q u b)
    rw [read_mass,read_mass,read,read,agree]
  · change event (update p u b) = event (update q u b)
    funext g
    rw [pull,pull,agree]

theorem coverage : Coverage (model seed) := by
  intro p q matched v _ _ z
  exact congrFun (show event p = event q from matched.2.2.2)
    (fun _ k => decide (z = expose v k))

theorem closed : Closed (model seed) := by
  intro p hp u _ b pos
  exact ⟨Reach.select hp u b pos,normal_mass _ pos,funext (normal_event _ pos)⟩

theorem balance : Balance (model seed) where
  input := by
    intro p hp
    exact ⟨nonneg p.rows Prod.snd (sound seed hp).1,(sound seed hp).2⟩
  stop := by
    intro p hp u _
    refine ⟨partition p u,?_⟩
    intro b
    change 0 ≤ read p u b
    rw [← read_mass]
    exact nonneg _ _ (move_nonneg p (sound seed hp) u b)
  step := by
    intro p hp u _
    constructor
    · change total alphabet.items (fun b => mass (update p u b)) = mass p
      simp only [read_mass]
      exact partition p u
    · intro b
      exact nonneg _ _ (move_nonneg p (sound seed hp) u b)

/-- Every grant in the differences-only diagnostic is always available.
This call instantiates the sealed abstract theorem with no open instrument
or adaptive-closure obligations. Only the input comparison remains. -/
theorem difference_records {p q : Law} (hp : Reach seed p) (hq : Reach seed q)
    (clock : p.tick = q.tick) (agree : ∀ z, cell p z = cell q z) (t : Protocol) :
    records (model seed) t p = records (model seed) t q ∧
      Valid (records (model seed) t p) (mass p) ∧
      Valid (records (model seed) t q) (mass q) := by
  exact (reachable_joint_records (model seed) (menus seed) (branches seed) (closed seed)
    (composition seed) (coverage seed) (balance seed) p q
      ⟨hp,hq,same_cells seed clock agree⟩ t).2 trivial

end Moving

#print axioms Moving.follows
#print axioms Moving.delivered
#print axioms Moving.branches
#print axioms Moving.closed
#print axioms Moving.balance
#print axioms Moving.difference_records

namespace Moving
open RingRead Joint

/-! Independent trajectory semantics. Follow one full microscopic state
through a tree, then average the resulting score over the original law.
This evaluator does no filtering, normalization or profile comparison. -/

abbrev Log := Joint.Record Mode Bits Mode Bits

def follow : Protocol → Nat → State → Log
  | .stop v, n, s => ⟨[],v,expose v (pair n s)⟩
  | .step u next, n, s =>
    let b := expose u (pair n s)
    prepend u b (follow (next b) (n+1) (wave s))

def direct : Scoring Law Mode Bits Mode Bits :=
  fun t p f => total p.rows (fun r => r.2 * f (follow t p.tick r.1))

theorem mul_total {X : Type} (l : List X) (m : Rat) (f : X → Rat) :
    m * total l f = total l (fun x => m * f x) := by
  induction l with
  | nil => exact Rat.mul_zero _
  | cons x l ih => rw [total,Rat.mul_add,ih,total]

theorem unscale (t : Protocol) (p : Law) (pos : 0 < mass p) (f : Log → Rat) :
    mass p * direct t (normalize p pos) f = direct t p f := by
  simp only [direct,normalize,total_map,mul_total]
  apply congrArg (total p.rows)
  funext r
  rw [← Rat.mul_assoc,Rat.mul_comm (mass p),Rat.div_mul_cancel (Rat.ne_of_gt pos)]

theorem empty_score (p : Law) (nn : ∀ r ∈ p.rows, 0 ≤ r.2) (zero : mass p = 0)
    (t : Protocol) (f : Log → Rat) : direct t p f = 0 := by
  rcases p with ⟨n,l⟩
  change total l (fun r => r.2 * f (follow t n r.1)) = 0
  change ∀ r ∈ l, 0 ≤ r.2 at nn
  change total l Prod.snd = 0 at zero
  induction l with
  | nil => rfl
  | cons x l ih =>
    obtain ⟨head,tail⟩ := List.forall_mem_cons.mp nn
    have nt := nonneg l Prod.snd tail
    rw [total] at zero
    have z : x.2 = 0 := by grind
    rw [z,Rat.zero_add] at zero
    rw [total,z,Rat.zero_mul,Rat.zero_add,ih tail zero]

theorem direct_leaf (p : Law) (u : Mode) (f : Log → Rat) :
    direct (.stop u) p f = total alphabet.items (fun z => read p u z * f ⟨[],u,z⟩) := by
  simp only [direct,follow,read,event,decide_eq_true_eq,Rat.mul_comm _ (f _),mul_total]
  rw [swap alphabet.items p.rows
    (fun b r => f ⟨[],u,b⟩ * (if b = expose u (pair p.tick r.1) then r.2 else 0))]
  apply congrArg (total p.rows)
  funext r
  refine Eq.trans (total_isolate alphabet (expose u (pair p.tick r.1))
    (fun b => f ⟨[],u,b⟩ * r.2)).symm ?_
  apply congrArg (total alphabet.items)
  funext b
  split <;> simp only [Rat.mul_zero]

theorem direct_step (p : Law) (u : Mode) (next : Bits → Protocol) (f : Log → Rat) :
    direct (.step u next) p f =
      total alphabet.items (fun b =>
        direct (next b) (update p u b) (fun x => f (prepend u b x))) := by
  simp only [direct,follow,update,total_map,move]
  rw [swap alphabet.items p.rows
    (fun b r => (if b = expose u (pair p.tick r.1) then r.2 else 0) *
      f (prepend u b (follow (next b) (p.tick+1) (wave r.1))))]
  apply congrArg (total p.rows)
  funext r
  refine Eq.trans (total_isolate alphabet (expose u (pair p.tick r.1))
    (fun b => r.2 * f (prepend u b (follow (next b) (p.tick+1) (wave r.1))))).symm ?_
  apply congrArg (total alphabet.items)
  funext b
  split <;> simp only [Rat.zero_mul]

variable (seed : Law → Prop)

theorem executes : Realizes (model seed) direct where
  stop := fun p _ v _ f => direct_leaf p v f
  step := by
    intro p hp u next _ f
    rw [direct_step]
    apply congrArg (total alphabet.items)
    funext b
    change direct (next b) (update p u b) (fun x => f (prepend u b x)) =
      if h : 0 < mass (update p u b) then
        mass (update p u b) *
          direct (next b) (normalize (update p u b) h) (fun x => f (prepend u b x))
      else 0
    by_cases pos : 0 < mass (update p u b)
    · rw [dif_pos pos,unscale]
    · rw [dif_neg pos]
      have nn := move_nonneg p (sound seed hp) u b
      have zero := Rat.le_antisymm (Rat.not_lt.mp pos) (nonneg _ _ nn)
      exact empty_score _ nn zero _ _

/-- Every terminal score, including any individual record indicator,
agrees with direct microscopic execution of the same adaptive tree. -/
theorem actual_score {p : Law} (hp : Reach seed p) (t : Protocol) (f : Log → Rat) :
    direct t p f = score (records (model seed) t p) f :=
  realize_table (model seed) (closed seed) (composition seed) (executes seed)
    t p hp trivial f

theorem direct_agreement {p q : Law} (hp : Reach seed p) (hq : Reach seed q)
    (clock : p.tick = q.tick) (agree : ∀ z, cell p z = cell q z) (t : Protocol) :
    direct t p = direct t q := by
  funext f
  rw [actual_score seed hp,actual_score seed hq,
    (difference_records seed hp hq clock agree t).1]

end Moving

#print axioms Moving.executes
#print axioms Moving.direct_agreement
