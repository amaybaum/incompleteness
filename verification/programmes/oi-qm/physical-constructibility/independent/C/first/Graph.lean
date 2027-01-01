import Std

/-!
Direct delivery on autonomous XOR graphs.
A launch direction can touch arbitrary equipment as well as the specimen.
A seed is drawn once, regardless of the request. Every step updates every site.
-/
namespace PC.Graph

variable {V : Type}
abbrev State (V : Type) := (V → Bool) × (V → Bool)
abbrev Graph (V : Type) := V → List V

def add (s d : State V) : State V :=
  (fun i => s.1 i ^^ d.1 i, fun i => s.2 i ^^ d.2 i)

def parity (q : V → Bool) : List V → Bool
  | [] => false
  | i :: l => q i ^^ parity q l

def tick (g : Graph V) (s : State V) : State V :=
  (fun i => parity s.1 (g i) ^^ s.2 i, s.1)

def run (g : Graph V) : Nat → State V → State V
  | 0, s => s
  | n+1, s => tick g (run g n s)

def delivered (g : Graph V) (n : Nat) (v : V) (s : State V) : Bool :=
  (run g n s).1 v

theorem exchange (a b c d : Bool) :
    (a ^^ b ^^ (c ^^ d)) = (a ^^ c ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem parity_add (q r : V → Bool) (l : List V) :
    parity (fun i => q i ^^ r i) l = (parity q l ^^ parity r l) := by
  induction l with
  | nil => rfl
  | cons _ _ ih => simp only [parity, ih]; exact exchange _ _ _ _

theorem tick_add (g : Graph V) (s d : State V) :
    tick g (add s d) = add (tick g s) (tick g d) := by
  apply Prod.ext
  · funext i
    simp only [tick, add, parity_add]
    exact exchange _ _ _ _
  · rfl

theorem constructed (g : Graph V) (n : Nat) (s d : State V) :
    run g n (add s d) = add (run g n s) (run g n d) := by
  induction n with
  | zero => rfl
  | succ m ih => rw [run, ih, tick_add]; rfl

theorem signal (g : Graph V) (n : Nat) (v : V) (s d : State V) :
    delivered g n v (add s d) = (delivered g n v s ^^ delivered g n v d) := by
  unfold delivered
  rw [constructed]
  rfl

/- The recursion below enumerates physical launches. Each list entry is one
independent fair bit, a launch difference, and whether that bit flips the target.
Repeated or zero directions still charge their full multiplicities. -/
abbrev Coin (V : Type) := State V × Bool

def hits (f : State V → Bool) : List (Coin V) → State V → Bool → Nat
  | [], s, y => if f s = y then 1 else 0
  | (d,b) :: l, s, y => hits f l s y + hits f l (add s d) (y ^^ b)

def tally (f : State V → Bool) : List (Coin V) → Bool → Nat
  | [], b => if b then 0 else 1
  | (d,c) :: l, b => tally f l b + tally f l (b ^^ (f d ^^ c))

theorem physical (g : Graph V) (n : Nat) (v : V) (l : List (Coin V)) (s : State V) (y : Bool) :
    hits (delivered g n v) l s y =
      tally (delivered g n v) l (delivered g n v s ^^ y) := by
  induction l generalizing s y with
  | nil =>
    simp only [hits, tally]
    cases delivered g n v s <;> cases y <;> decide
  | cons d l ih =>
    rcases d with ⟨a,b⟩
    simp only [hits, tally, ih, signal]
    rw [exchange]

theorem opposite (f : State V → Bool) (l : List (Coin V)) (b : Bool) :
    tally f l b + tally f l (!b) = 2^l.length := by
  induction l generalizing b with
  | nil => cases b <;> rfl
  | cons d l ih =>
    rcases d with ⟨a,c⟩
    simp only [tally, List.length_cons, Nat.pow_succ]
    have h := ih b
    have k := ih (b ^^ (f a ^^ c))
    rw [show ((!b) ^^ (f a ^^ c)) = !(b ^^ (f a ^^ c)) by
      cases b <;> cases f a <;> cases c <;> rfl]
    omega

def Grid (total h : Nat) : Prop := h = 0 ∨ 2*h = total ∨ h = total

theorem discrete (f : State V → Bool) (l : List (Coin V)) (b : Bool) :
    Grid (2^l.length) (tally f l b) := by
  unfold Grid
  induction l generalizing b with
  | nil => cases b <;> simp [tally]
  | cons d l ih =>
    rcases d with ⟨a,c⟩
    simp only [tally, List.length_cons, Nat.pow_succ]
    cases h : f a ^^ c with
    | false =>
      rw [Bool.xor_false]
      specialize ih b
      omega
    | true =>
      rw [Bool.xor_true, opposite]
      omega

def Direct (g : Graph V) (n : Nat) (v : V) (s x y : State V) (r : List (State V)) (j : Bool) :=
  hits (delivered g n v) ((x,!j) :: (y,j) :: r.map (fun z => (z,false))) s false

/-- Any network, any execution time, one obligatory binary current at one address.
The two launch bases may even differ by arbitrary constants across requests. -/
theorem implementation_bound (g : Graph V) (n : Nat) (v : V)
    (a b x y : State V) (r : List (State V)) :
    let total := 2^(r.length+2)
    let A := Direct g n v a x y r false
    let B := Direct g n v b x y r true
    Grid total A ∧ Grid total B ∧ (2*A = total ∨ 2*B = total) := by
  dsimp only
  unfold Direct
  rw [physical, physical]
  refine ⟨?_, ?_, ?_⟩
  · simpa only [List.length_cons, List.length_map, Nat.add_assoc, Bool.not_true, Bool.not_false] using discrete (delivered g n v)
      ((x,true) :: (y,false) :: r.map (fun z => (z,false))) (delivered g n v a ^^ false)
  · simpa only [List.length_cons, List.length_map, Nat.add_assoc, Bool.not_true, Bool.not_false] using discrete (delivered g n v)
      ((x,false) :: (y,true) :: r.map (fun z => (z,false))) (delivered g n v b ^^ false)
  · cases eq : delivered g n v x with
    | false =>
      left
      rw [tally, eq]
      simp only [Bool.not_false, Bool.xor_true, opposite, List.length_cons, List.length_map]
      rw [Nat.mul_comm, ← Nat.pow_succ]
    | true =>
      right
      rw [tally, eq]
      simp only [Bool.not_true, Bool.xor_false, Bool.xor_true, opposite, List.length_cons, List.length_map]
      rw [Nat.mul_comm, ← Nat.pow_succ]

#print axioms exchange
#print axioms parity_add
#print axioms tick_add
#print axioms constructed
#print axioms signal
#print axioms physical
#print axioms opposite
#print axioms discrete
#print axioms implementation_bound

end PC.Graph

namespace PC.Graph

variable {V I U : Type}

def agree (l r : I → V) (q : V → Bool) : Prop := ∀ i, q (l i) = q (r i)

def more (l r : I → V) : List I → List V
  | [] => []
  | i :: t => l i :: r i :: more l r t

/-- Start with incoming lists. Install both reciprocal legs of every paired
receiver at each of its parents. The algebra works for arbitrary extra pairs. -/
def install (g : Graph V) (l r : I → V) (children : V → List I) : Graph V :=
  fun u => more l r (children u) ++ g u

theorem cancel (l r : I → V) (q : V → Bool) (a : agree l r q)
    (t : List I) (tail : List V) :
    parity q (more l r t ++ tail) = parity q tail := by
  induction t with
  | nil => rfl
  | cons i _ ih =>
    simp only [more, List.cons_append, parity, ih, a i]
    cases q (r i) <;> cases parity q tail <;> rfl

theorem transparent (g : Graph V) (l r : I → V) (children : V → List I)
    (same : ∀ i, g (l i) = g (r i)) (s : State V)
    (a : agree l r s.1) (b : agree l r s.2) (n : Nat) :
    run (install g l r children) n s = run g n s ∧
    agree l r (run g n s).1 ∧ agree l r (run g n s).2 := by
  induction n with
  | zero => exact ⟨rfl,a,b⟩
  | succ m ih =>
    rcases ih with ⟨ih,d,e⟩
    rw [run, ih, run]
    refine ⟨?_,?_,d⟩
    · apply Prod.ext
      · funext v
        simp only [tick,install,cancel _ _ _ d]
      · rfl
    · intro i
      simp only [tick, same i, e i]

def project (j : U → V) (s : State V) : State U :=
  (fun i => s.1 (j i), fun i => s.2 (j i))

theorem parity_map (q : V → Bool) (j : U → V) (l : List U) :
    parity q (l.map j) = parity (fun i => q (j i)) l := by
  induction l with
  | nil => rfl
  | cons _ _ ih => simp only [List.map_cons, parity, ih]

theorem embedding (g : Graph V) (h : Graph U) (j : U → V)
    (inside : ∀ i, g (j i) = (h i).map j) (s : State V) (n : Nat) :
    project j (run g n s) = run h n (project j s) := by
  induction n with
  | zero => rfl
  | succ m ih =>
    rw [run, run, ← ih]
    apply Prod.ext
    · funext i
      simp only [project, tick, inside, parity_map]
    · rfl

/-- A paired instrument can be analysed by omitting its cancelling
returning legs. This local stencil suffices. The Y probe uses the neighbouring
currents to remove the nuisance term, including arbitrary initial currents.
The first query input to either output arrives at tick three. -/
structure Meter (g : Graph V) (s : State V) where
  zero : V
  left : V
  right : V
  q : V
  k : V
  m : V
  a : V
  b : V
  c : V
  qa : V
  ka : V
  ma : V
  x : V
  y : V
  qb : V
  kb : V
  mb : V
  ox : V
  oy : V
  ux : V
  uy : V
  center : g zero = [left,right]
  pa : g a = [zero]
  pb : g b = [left]
  pc : g c = [right]
  pq : g qa = [q]
  pk : g ka = [k]
  pm : g ma = [m]
  px : g x = [a]
  py : g y = [zero,b,c]
  qq : g qb = [qa]
  kk : g kb = [ka]
  mm : g mb = [ma]
  outx : g ox = [x,qb,kb]
  outy : g oy = [y,qb,mb]
  usex : g ux = [ox]
  usey : g uy = [oy]
  ready : ∀ i ∈ [a,b,c,qa,ka,ma,x,y,qb,kb,mb,ox,oy,ux,uy], s.1 i = false ∧ s.2 i = false

theorem stencil (g : Graph V) (s : State V) (d : Meter g s) :
    delivered g 2 d.x s = s.1 d.zero ∧
    delivered g 2 d.y s = s.2 d.zero ∧
    delivered g 2 d.qb s = s.1 d.q ∧
    delivered g 3 d.ox s = (s.1 d.zero ^^ (s.1 d.q ^^ s.1 d.k)) ∧
    delivered g 3 d.oy s = (s.2 d.zero ^^ (s.1 d.q ^^ s.1 d.m)) ∧
    delivered g 4 d.ux s = delivered g 3 d.ox s ∧
    delivered g 4 d.uy s = delivered g 3 d.oy s := by
  have hs := d.ready
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hs
  have sa := hs d.a (by simp)
  have sb := hs d.b (by simp)
  have sc := hs d.c (by simp)
  have sq := hs d.qa (by simp)
  have sk := hs d.ka (by simp)
  have sm := hs d.ma (by simp)
  have sx := hs d.x (by simp)
  have sy := hs d.y (by simp)
  have sqb := hs d.qb (by simp)
  have skb := hs d.kb (by simp)
  have smb := hs d.mb (by simp)
  have sox := hs d.ox (by simp)
  have soy := hs d.oy (by simp)
  have sux := hs d.ux (by simp)
  have suy := hs d.uy (by simp)
  simp only [delivered, run, tick, d.pa, d.pb, d.pc, d.center, d.pq, d.pk, d.pm,
    d.px, d.py, d.qq, d.kk, d.mm, d.outx, d.outy, d.usex, d.usey, parity,
    sx.1, sy.1, sqb.1, skb.1, smb.1, sox.2, soy.2, sux.1, suy.1,
    sa.2, sb.2, sc.2, sq.2, sk.2, sm.2, Bool.xor_false]
  cases s.1 d.left <;> cases s.1 d.right <;> cases s.2 d.zero <;> simp

#print axioms cancel
#print axioms transparent
#print axioms parity_map
#print axioms embedding
#print axioms stencil

end PC.Graph

/-!
Multi-rail robustness lemma. Counts keep each trial, including all failures.
The score class accepted by the lemma need not be implementable. Even
counterfactual witnesses for individual successes suffice for its upper bound.
-/
namespace PC.Graph
namespace Rails

variable {T : Type}

def count (f : T → Bool) : List T → Nat
  | [] => 0
  | z :: l => (if f z then 1 else 0) + count f l

theorem join (f : T → Bool) (a b : List T) :
    count f (a ++ b) = count f a + count f b := by
  induction a with
  | nil => simp [count]
  | cons _ _ ih => simp only [List.cons_append, count, ih, Nat.add_assoc]

theorem positive (f : T → Bool) (l : List T) :
    0 < count f l ↔ ∃ z ∈ l, f z = true := by
  induction l with
  | nil => simp [count]
  | cons z l ih =>
    cases e : f z <;> simp [count, e, ih, or_and_right, exists_or, Nat.add_comm 1]

theorem monotone (f g : T → Bool) (l : List T)
    (h : ∀ z ∈ l, f z = true → g z = true) :
    count f l ≤ count g l := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons z l ih =>
    have h₁ := h z (by simp)
    have h₂ := ih (fun w hw => h w (by simp [hw]))
    simp only [count]
    cases a : f z <;> cases b : g z <;> simp [a,b] at h₁ <;> simp <;> omega

theorem partition (ok label : T → Bool) (l : List T) :
    count (fun z => ok z && !label z) l + count (fun z => ok z && label z) l =
      count ok l := by
  induction l with
  | nil => rfl
  | cons z l ih =>
    simp only [count]
    by_cases a : ok z = true <;> by_cases b : label z = true <;> simp [a,b] <;> omega

def agreeZero (f g : T → Bool) := fun z => !f z && !g z

theorem identity (f g : T → Bool) (l : List T) :
    count f l + count g l + count (fun z => f z ^^ g z) l
    + 2 * count (agreeZero f g) l = 2 * l.length := by
  unfold agreeZero
  induction l with
  | nil => rfl
  | cons z l ih =>
    simp only [List.length_cons, count]
    by_cases a : f z = true <;> by_cases b : g z = true <;> simp [a,b] <;> omega

/-- If two nonempty effects both avoid over a quarter of the population,
they agree at every trial in the list, under the specified three grid tests. -/
theorem unique (f g : T → Bool) (l : List T)
    (hf : Grid l.length (count f l)) (hg : Grid l.length (count g l))
    (hd : Grid l.length (count (fun z => f z ^^ g z) l))
    (pf : 0 < count f l) (pg : 0 < count g l)
    (big : l.length < 4 * count (agreeZero f g) l) :
    ∀ z ∈ l, f z = g z := by
  have h := identity f g l
  unfold Grid at hf hg hd
  intro z hz
  apply Decidable.byContradiction; intro bad
  have hp : 0 < count (fun w => f w ^^ g w) l := by
    apply (positive _ _).mpr
    exact ⟨z,hz,by cases ef : f z <;> cases eg : g z <;> simp_all⟩
  omega

def success (ok label : T → Bool) (b : Bool) := fun z => ok z && (label z == b)

/-- A witness can depend on the individual successful trial. It must respond on
that trial and stay quiet on every opposite successful trial. -/
def Evidence (E : (T → Bool) → Prop) (ok label : T → Bool) (l : List T) :=
  ∀ z ∈ l, ok z = true → ∃ f, E f ∧ f z = true ∧
    ∀ w ∈ l, ok w = true → label w ≠ label z → f w = false

def Quantized (E : (T → Bool) → Prop) (l : List T) :=
  (∀ f, E f → Grid l.length (count f l)) ∧
  (∀ f g, E f → E g → Grid l.length (count (fun z => f z ^^ g z) l))

/-- Rigidity of a high-yield success set. -/
theorem one_row (l : List T) (ok label : T → Bool) (b : Bool)
    (E : (T → Bool) → Prop) (empty : E (fun _ => false)) (grid : Quantized E l)
    (ev : Evidence E ok label l) (big : l.length < 4 * count (success ok label b) l) :
    ∃ f, E f ∧ ∀ z ∈ l, ok z = true → (f z ^^ b) = label z := by
  by_cases hx : ∃ z ∈ l, ok z = true ∧ label z ≠ b
  · obtain ⟨z,hz,oz,nz⟩ := hx
    obtain ⟨f,ef,hf,af⟩ := ev z hz oz
    refine ⟨f,ef,?_⟩
    intro w hw ow
    by_cases e : label w = b
    · rw [af w hw ow (by rw [e]; exact Ne.symm nz), e, Bool.false_xor]
    obtain ⟨g,eg,hg,ag⟩ := ev w hw ow
    have m := monotone (success ok label b) (agreeZero f g) l (by
      intro u hu h
      simp [success] at h
      simp [agreeZero,af u hu h.1 (by rw [h.2]; exact Ne.symm nz),
        ag u hu h.1 (by rw [h.2]; exact Ne.symm e)])
    have same := unique f g l (grid.1 f ef) (grid.1 g eg) (grid.2 f g ef eg)
      ((positive _ _).mpr ⟨z,hz,hf⟩) ((positive _ _).mpr ⟨w,hw,hg⟩) (by omega)
    rw [same w hw,hg]
    cases b <;> cases y : label w <;> simp_all
  · refine ⟨_,empty,?_⟩
    intro z hz oz
    have e : label z = b := by
      apply Decidable.byContradiction; intro bad
      exact hx ⟨z,hz,oz,bad⟩
    simp [e]

def win (f label : T → Bool) (b : Bool) := fun z => ((f z ^^ b) == label z)

/-- The two halves carry different requests. Each candidate (possibly flipped)
signal is at chance or worse on at least one half. This obstruction survives
arbitrary trial-dependent exclusive evidence, even with some failures. -/
theorem exclusive_bound (x y : List T) (ok label : T → Bool)
    (E : (T → Bool) → Prop) (empty : E (fun _ => false)) (grid : Quantized E (x++y))
    (ev : Evidence E ok label (x++y))
    (axis : ∀ f, E f → ∀ b,
      2*count (win f label b) x ≤ x.length ∨ 2*count (win f label b) y ≤ y.length) :
    2*count ok x ≤ x.length ∨ 2*count ok y ≤ y.length := by
  apply Decidable.byContradiction; intro bad
  have h := partition ok label (x++y)
  rw [join ok] at h
  have big : ∃ b, (x++y).length < 4 * count (success ok label b) (x++y) := by
    by_cases hf : (x++y).length < 4 * count (success ok label false) (x++y)
    · exact ⟨false,hf⟩
    refine ⟨true,?_⟩
    unfold success at hf ⊢
    simp at hf ⊢
    omega
  obtain ⟨b,hb⟩ := big
  obtain ⟨f,ef,c⟩ := one_row _ ok label b E empty grid ev hb
  have first := monotone ok (win f label b) x
    (fun z hz oz => by simp [win,c z (by simp [hz]) oz])
  have second := monotone ok (win f label b) y
    (fun z hz oz => by simp [win,c z (by simp [hz]) oz])
  have a := axis f ef b
  omega

#print axioms join
#print axioms positive
#print axioms monotone
#print axioms partition
#print axioms identity
#print axioms unique
#print axioms one_row
#print axioms exclusive_bound

end Rails
end PC.Graph

namespace PC.Graph.Rails

variable {V : Type}
abbrev Sample (V : Type) := State V × Bool

def trials : List (Coin V) → State V → Bool → List (Sample V)
  | [], s, t => [(s,t)]
  | (d,a) :: l, s, t => trials l s t ++ trials l (add s d) (t ^^ a)

theorem size (l : List (Coin V)) (s : State V) (t : Bool) :
    (trials l s t).length = 2^l.length := by
  induction l generalizing s t with
  | nil => rfl
  | cons u l ih =>
    rcases u with ⟨u,a⟩
    simp only [trials,List.length_append,ih,List.length_cons,Nat.pow_succ]
    omega

def Linear (f : State V → Bool) : Prop :=
  ∀ s d, f (add s d) = (f s ^^ f d)

/-- Any fixed physical effect, including complements and parity tests.
A signal may depend on the full apparatus state yet has no free access to
the target label supplied separately for grading. -/
def Effect (h : Sample V → Bool) : Prop :=
  ∃ (f : State V → Bool) (c : Bool), Linear f ∧ h = fun z => f z.1 ^^ c

theorem current (g : Graph V) (n : Nat) (v : V) :
    Effect (fun z => delivered g n v z.1) := by
  exact ⟨delivered g n v,false,signal g n v,by simp⟩

theorem combine (h k : Sample V → Bool) (hh : Effect h) (hk : Effect k) :
    Effect (fun z => h z ^^ k z) := by
  obtain ⟨f,c,u,rfl⟩ := hh
  obtain ⟨g,d,v,rfl⟩ := hk
  refine ⟨fun z => f z ^^ g z,c ^^ d,?_,?_⟩
  · intro s t
    dsimp only
    rw [u,v,exchange]
  · funext z
    exact exchange _ _ _ _

theorem pop (f : State V → Bool) (c : Bool) (u : Linear f) (l : List (Coin V))
    (s : State V) (t : Bool) :
    count (fun z => f z.1 ^^ c) (trials l s t) =
      tally f (l.map (fun z => (z.1,false))) ((f s ^^ c) ^^ true) := by
  induction l generalizing s t with
  | nil => simp [trials,count,tally]
  | cons d l ih =>
    rcases d with ⟨d,a⟩
    simp only [trials,join,ih,List.map_cons,tally,u _ _]
    congr 1
    congr 1
    cases f s <;> cases f d <;> cases c <;> rfl

def directions (x y : State V) (r : List (State V)) (j : Bool) :=
  (x,!j) :: (y,j) :: r.map (fun z => (z,false))

def half (s x y : State V) (r : List (State V)) (j : Bool) :=
  trials (directions x y r j) s false

theorem same_masks (x y : State V) (r : List (State V)) :
    (directions x y r false).map (fun z => (z.1,false)) =
    (directions x y r true).map (fun z => (z.1,false)) := rfl

theorem cube (a b x y : State V) (r : List (State V)) (h : Sample V → Bool) (hh : Effect h) :
    let l := half a x y r false ++ half b x y r true
    Grid l.length (count h l) := by
  dsimp only
  obtain ⟨f,c,u,rfl⟩ := hh
  unfold half
  rw [join,pop _ _ u,pop _ _ u,same_masks,List.length_append,size,size]
  let m := (directions x y r true).map (fun z => (z.1,false))
  have p : (directions x y r false).length = m.length := by
    simp [m,directions]
  have q : (directions x y r true).length = m.length := by simp [m]
  rw [p,q]
  generalize (f a ^^ c ^^ true) = A
  generalize (f b ^^ c ^^ true) = B
  change Grid _ (tally f m A + tally f m B)
  have k := discrete f m A
  have z := opposite f m A
  unfold Grid at k ⊢
  cases A <;> cases B <;> simp at z <;> omega

theorem accuracy (f : State V → Bool) (u : Linear f) (c b : Bool) (l : List (Coin V))
    (s : State V) (t : Bool) :
    count (win (fun z => f z.1 ^^ c) Prod.snd b) (trials l s t) =
      tally f l ((f s ^^ t) ^^ (c ^^ b)) := by
  induction l generalizing s t with
  | nil =>
    simp only [trials,count,win,tally]
    by_cases a : f s = true <;> cases c <;> cases b <;> cases t <;> simp [a]
  | cons d l ih =>
    rcases d with ⟨d,a⟩
    simp only [trials,join,ih,tally,u _ _]
    congr 1
    congr 1
    cases f s <;> cases f d <;> cases t <;> cases a <;> cases c <;> cases b <;> rfl

theorem axis (a b x y : State V) (r : List (State V)) (h : Sample V → Bool)
    (hh : Effect h) (flip : Bool) :
    let A := half a x y r false
    let B := half b x y r true
    2*count (win h Prod.snd flip) A ≤ A.length ∨
    2*count (win h Prod.snd flip) B ≤ B.length := by
  obtain ⟨f,c,u,rfl⟩ := hh
  dsimp only
  unfold half directions
  rw [accuracy _ u,accuracy _ u,size,size]
  cases eq : f x with
  | false =>
    left
    rw [tally,eq]
    simp only [Bool.not_false, Bool.xor_true, opposite, List.length_cons]
    rw [Nat.mul_comm, ← Nat.pow_succ]; exact Nat.le_refl _
  | true =>
    right
    rw [tally,eq]
    simp only [Bool.not_true, Bool.xor_false, Bool.xor_true, opposite, List.length_cons]
    rw [Nat.mul_comm, ← Nat.pow_succ]; exact Nat.le_refl _

/-- Any finite fair stock, any independent additive request bank, any same
underlying graph. To derive this upper bound one may grant all affine effects.
Only the exclusivity of physical witnesses on successes needs separate defense. -/
theorem physical_exclusive (a b x y : State V) (r : List (State V))
    (ok : Sample V → Bool)
    (ev : Evidence Effect ok Prod.snd (half a x y r false ++ half b x y r true)) :
    let A := half a x y r false
    let B := half b x y r true
    2*count ok A ≤ A.length ∨ 2*count ok B ≤ B.length := by
  apply exclusive_bound _ _ ok Prod.snd Effect _ _ ev (axis a b x y r)
  · exact ⟨fun _ => false,false,fun _ _ => rfl,rfl⟩
  · exact ⟨cube a b x y r,fun f g hf hg => cube a b x y r _ (combine f g hf hg)⟩

#print axioms size
#print axioms current
#print axioms combine
#print axioms pop
#print axioms same_masks
#print axioms cube
#print axioms accuracy
#print axioms axis
#print axioms physical_exclusive

end PC.Graph.Rails
