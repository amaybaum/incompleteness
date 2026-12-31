import Std
/- A physical read gives a public linear value and imparts a fresh binary
   displacement. The law on a fixed history need not be normalized. -/
namespace Surface

structure Phase (V : Type) where
  zero : V
  add : V → V → V
  b : V → V → Bool
  id : ∀ x, add x zero = x
  comm : ∀ x y, add x y = add y x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  cancel : ∀ x y, add (add x y) y = x
  pair : ∀ x y, b x y = b y x
  alt : ∀ x, b x x = false
  lin : ∀ x y z, b x (add y z) = (b x y ^^ b x z)

structure Mass (V : Type) where
  sum : (V → Nat) → Nat
  plus : ∀ f g, sum (fun x => f x + g x) = sum f + sum g
  mono : ∀ {f g}, (∀ x, f x ≤ g x) → sum f ≤ sum g

variable {V : Type} (s : Phase V)
def Shift (m : Mass V) (d : V) : Prop :=
  ∀ f, m.sum (fun x => f (s.add x d)) = m.sum f
def Thick (m : Mass V) : Prop :=
  ∀ a, (∀ d, Shift s m d → s.b a d = false) → Shift s m a

theorem addShift {m : Mass V} {d e : V}
    (hd : Shift s m d) (he : Shift s m e) : Shift s m (s.add d e) := by
  intro f
  simp only [← s.assoc]
  exact (hd (fun x => f (s.add x e))).trans (he f)

def observe (m : Mass V) (k : V) (r : Bool) : Mass V where
  sum f := m.sum (fun x => if s.b k x = r then f x + f (s.add x k) else 0)
  plus f g := by
    rw [← m.plus]
    apply congrArg m.sum
    funext x
    dsimp
    split <;> omega
  mono h := by
    apply m.mono
    intro x
    split
    · exact Nat.add_le_add (h _) (h _)
    · exact Nat.le_refl _

theorem shiftRead (m : Mass V) (k : V) (r : Bool) :
    Shift s (observe s m k r) k := by
  intro f
  apply congrArg m.sum
  funext x
  simp only [s.cancel]
  split <;> omega

theorem passRead {m : Mass V} {k d : V} (r : Bool)
    (hd : Shift s m d) (kd : s.b k d = false) :
    Shift s (observe s m k r) d := by
  intro f
  let g := fun x => if s.b k x = r then f x + f (s.add x k) else 0
  refine Eq.trans ?_ (hd g)
  apply congrArg m.sum
  funext x
  simp only [g,s.lin,kd,Bool.xor_false,s.assoc x,s.comm k d]

theorem thickRead {m : Mass V} (tm : Thick s m) (k : V) (r : Bool) :
    Thick s (observe s m k r) := by
  classical
  intro a ha
  have hk := shiftRead s m k r
  have ka : s.b k a = false := (s.pair k a).trans (ha k hk)
  have old : ∀ d, Shift s m d → s.b k d = false → s.b a d = false :=
    fun d hd kd => ha d (passRead s r hd kd)
  by_cases z : ∀ d, Shift s m d → s.b a d = false
  · exact passRead s r (tm _ z) ka
  simp only [Classical.not_forall] at z
  obtain ⟨u,hu,au⟩ := z
  have ku : s.b k u = true := by
    cases e : s.b k u
    · exact False.elim (au (old _ hu e))
    · rfl
  have h : Shift s m (s.add a k) := by
    apply tm
    intro d hd
    rw [s.pair,s.lin,s.pair d a,s.pair d k]
    cases kd : s.b k d with
    | false => rw [old d hd kd]; rfl
    | true =>
      have h0 := old _ (addShift s hu hd) (by rw [s.lin,ku,kd]; rfl)
      rw [s.lin] at h0
      revert au h0
      cases s.b a u <;> cases s.b a d <;> decide
  have h1 := passRead s r h (by rw [s.lin,ka,s.alt]; rfl)
  have h2 := addShift s h1 hk
  rwa [s.cancel] at h2

structure Motion where
  f : V → V
  onto : ∀ y, ∃ x, f x = y
  lin : ∀ x y, f (s.add x y) = s.add (f x) (f y)
  preserve : ∀ x y, s.b (f x) (f y) = s.b x y

def moved (m : Mass V) (g : Motion s) : Mass V where
  sum f := m.sum (fun x => f (g.f x))
  plus _ _ := m.plus _ _
  mono h := m.mono (fun _ => h _)

theorem shiftMove {m : Mass V} (g : Motion s) {d : V} (hd : Shift s m d) :
    Shift s (moved s m g) (g.f d) := by
  intro f
  change m.sum (fun x => f (s.add (g.f x) (g.f d))) = _
  simp only [← g.lin]
  exact hd (fun x => f (g.f x))

theorem thickMove {m : Mass V} (tm : Thick s m) (g : Motion s) :
    Thick s (moved s m g) := by
  intro a ha
  obtain ⟨x,rfl⟩ := g.onto a
  apply shiftMove s g
  apply tm
  intro d hd
  exact (g.preserve x d).symm.trans (ha _ (shiftMove s g hd))

def hit (a b : V) (i j : Bool) (x : V) : Nat :=
  if s.b a x = i ∧ s.b b x = j then 1 else 0

theorem ceiling {m : Mass V} (tm : Thick s m) (a b : V)
    (ab : s.b a b = true) (i j : Bool) :
    2 * m.sum (hit s a b i j) ≤ m.sum (fun _ => 1) := by
  classical
  have ex : ∃ d, Shift s m d ∧ (s.b a d = true ∨ s.b b d = true) := by
    apply Classical.byContradiction
    intro no
    have ha : ∀ d, Shift s m d → s.b a d = false := by
      intro d hd
      exact Bool.eq_false_iff.mpr fun e => no ⟨d,hd,Or.inl e⟩
    have hb : ∀ d, Shift s m d → s.b b d = false := by
      intro d hd
      exact Bool.eq_false_iff.mpr fun e => no ⟨d,hd,Or.inr e⟩
    have bad := ha _ (tm _ hb)
    rw [ab] at bad
    contradiction
  obtain ⟨d,hd,t⟩ := ex
  let f := hit s a b i j
  rw [Nat.two_mul]
  have bound : m.sum f + m.sum (fun x => f (s.add x d)) ≤ m.sum (fun _ => 1) := by
    rw [← m.plus]
    apply m.mono
    intro x
    simp only [f,hit,s.lin]
    revert t
    cases s.b a d <;> cases s.b b d <;> cases s.b a x <;> cases s.b b x <;>
      cases i <;> cases j <;> decide
  rwa [hd f] at bound
theorem zeroB (x : V) : s.b x s.zero = false := by
  have l := s.lin x s.zero s.zero
  rw [s.id] at l
  rw [l, Bool.xor_self]

def wire : Phase (Bool × Bool) where
  zero := (false,false)
  add x y := (x.1 ^^ y.1,x.2 ^^ y.2)
  b x y := ((x.1 && y.2) ^^ (x.2 && y.1))
  id := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl
  comm := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl
  assoc := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl
  cancel := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl
  pair := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl
  alt := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl
  lin := by repeat first | rintro ⟨(_|_),(_|_)⟩ | rfl

def fresh (q : Bool) : Mass (Bool × Bool) where
  sum f := f (q,false) + f (q,true)
  plus f g := by dsimp; omega
  mono h := Nat.add_le_add (h _) (h _)

theorem first (q : Bool) : Thick wire (fresh q) := by
  have free : Shift wire (fresh q) (false,true) := by
    intro f
    simp [wire,fresh,Nat.add_comm]
  rintro ⟨a,b⟩ h
  have hz := h _ free
  simp [wire] at hz
  subst a
  cases b
  · intro f; simp [wire,fresh]
  · exact free

variable {W : Type}
def pairPhase (t : Phase W) : Phase (V × W) where
  zero := (s.zero,t.zero)
  add x y := (s.add x.1 y.1,t.add x.2 y.2)
  b x y := s.b x.1 y.1 ^^ t.b x.2 y.2
  id x := by simp [s.id,t.id]
  comm x y := by rw [s.comm,t.comm]
  assoc x y z := by simp [s.assoc,t.assoc]
  cancel x y := by simp [s.cancel,t.cancel]
  pair x y := by rw [s.pair,t.pair]
  alt x := by simp [s.alt,t.alt]
  lin x y z := by
    simp only [s.lin,t.lin]
    cases s.b x.1 y.1 <;> cases s.b x.1 z.1 <;> cases t.b x.2 y.2 <;>
      cases t.b x.2 z.2 <;> decide

def product (m : Mass V) (n : Mass W) : Mass (V × W) where
  sum h := m.sum (fun v => n.sum (fun w => h (v,w)))
  plus f g := by simp only [n.plus,m.plus]
  mono h := m.mono (fun _ => n.mono (fun _ => h _))

theorem joint (t : Phase W) {m : Mass V} {n : Mass W}
    (tm : Thick s m) (tn : Thick t n) :
    Thick (pairPhase s t) (product m n) := by
  have all : ∀ d e, Shift s m d → Shift t n e →
      Shift (pairPhase s t) (product m n) (d,e) := by
    intro d e hd he f
    have shift : ∀ v, n.sum (fun w => f (v,t.add w e)) = n.sum (fun w => f (v,w)) :=
      fun v => he (fun w => f (v,w))
    simp only [product,pairPhase,shift]
    exact hd (fun v => n.sum fun w => f (v,w))
  rintro ⟨a,b⟩ h
  refine all a b (tm a ?_) (tn b ?_)
  · intro d hd
    have w := h _ (all d t.zero hd (by intro f; simp [t.id]))
    simpa only [pairPhase,zeroB,Bool.xor_false] using w
  · intro e he
    have w := h _ (all s.zero e (by intro f; simp [s.id]) he)
    simpa only [pairPhase,zeroB,Bool.false_xor] using w

/-- Every decision below a public report may be different, including
    the number of further queries, target and declaration of success. -/
inductive Controller where
  | reject
  | deliver (a b : V) (ab : s.b a b = true) (i j : Bool)
  | move (g : Motion s) (next : Controller)
  | inspect (k : V) (left right : Controller)

def depth : Controller s → Nat
  | .reject | .deliver .. => 0
  | .move _ c => depth c
  | .inspect _ l r => (depth l).max (depth r) + 1

/-- Weight each result by a common denominator at the tree root.
    When exact=false this counts every herald. -/
def tally (exact : Bool) : Controller s → Mass V → Nat
  | .reject, _ => 0
  | .deliver a b _ i j, m =>
      if exact then m.sum (hit s a b i j) else m.sum (fun _ => 1)
  | .move g c, m => tally exact c (moved s m g)
  | .inspect k l r, m =>
      let h := (depth s l).max (depth s r)
      2^(h-depth s l) * tally exact l (observe s m k false) +
      2^(h-depth s r) * tally exact r (observe s m k true)

theorem adaptive (c : Controller s) (m : Mass V) (tm : Thick s m) :
    2 * tally s true c m ≤ tally s false c m := by
  induction c generalizing m with
  | reject => simp [tally]
  | deliver a b ab i j => exact ceiling s tm a b ab i j
  | move g c ih => exact ih _ (thickMove s tm g)
  | inspect k l r il ir =>
    simp only [tally,Nat.mul_add]
    rw [Nat.mul_left_comm 2 _ (tally s true l _),Nat.mul_left_comm 2 _ (tally s true r _)]
    exact Nat.add_le_add (Nat.mul_le_mul_left _ (il _ (thickRead s tm k false)))
      (Nat.mul_le_mul_left _ (ir _ (thickRead s tm k true)))

/- One exceptional contact. A score of 2K pays for success, K for
   abstention and zero for failure. The continuation can include
   arbitrary safe decisions, normalized to denominator K. -/
def tweak (v x : V) (bit : Bool) : V :=
  if bit then s.add x v else x

def mirror (v : V) (z : Bool) (x : V) :=
  tweak s v x (s.b v x == z)

theorem sameKey (v x : V) (z : Bool) :
    s.b v (tweak s v x z) = s.b v x := by
  cases z <;> simp [tweak,s.lin,s.alt]

theorem undo (v x : V) (z : Bool) :
    mirror s v z (mirror s v z x) = x := by
  unfold mirror
  rw [sameKey]
  cases (s.b v x == z) <;> simp [tweak,s.cancel]

theorem conjugate (v x d : V) (z : Bool) :
    mirror s v z (s.add x d) =
      s.add (mirror s v z x) (mirror s v true d) := by
  unfold mirror
  rw [s.lin]
  cases s.b v x <;> cases s.b v d <;> cases z <;>
    simp [tweak,← s.assoc] <;> rw [s.assoc x v d, s.comm v d, ← s.assoc x d v] <;> rw [s.cancel]

theorem isometry (v x d : V) :
    s.b (mirror s v true x) (mirror s v true d) = s.b x d := by
  have ll : ∀ a b c, s.b (s.add a b) c = (s.b a c ^^ s.b b c) := by
    intro a b c
    rw [s.pair,s.lin,s.pair c a,s.pair c b]
  unfold mirror
  cases ex : s.b v x <;> cases ed : s.b v d <;>
    simp [tweak,s.lin,ll,s.pair x v,ex,ed,s.alt]

def push (m : Mass V) (F : V → V) : Mass V where
  sum f := m.sum fun x => f (F x)
  plus _ _ := m.plus _ _
  mono h := m.mono fun _ => h _

theorem mirrors {m : Mass V} (tm : Thick s m) (v : V) (z : Bool) :
    Thick s (push m (mirror s v z)) := by
  have tr : ∀ d, Shift s m d →
      Shift s (push m (mirror s v z)) (mirror s v true d) := by
    intro d hd f
    change m.sum (fun x => f (s.add (mirror s v z x) (mirror s v true d))) = _
    simp only [← conjugate]
    exact hd (fun x => f (mirror s v z x))
  intro a h
  suffices w : Shift s m (mirror s v true a) by
    have := tr _ w
    rwa [undo] at this
  apply tm
  intro d hd
  have u := isometry s v (mirror s v true a) d
  rw [undo, h _ (tr _ hd)] at u
  exact u.symm

def selective (v : V) (f : V → Bool) (x : V) := tweak s v x (f x)

theorem unchanged (m : Mass V) (v : V) (hv : Shift s m v) (f : V → Bool)
    (inv : ∀ x, f (s.add x v) = f x) (p : V → Nat) :
    m.sum (fun x => p (selective s v f x)) = m.sum p := by
  let w := fun x => p (selective s v f x)
  have pt : ∀ x, w x + w (s.add x v) = p x + p (s.add x v) := by
    intro x
    simp only [w,selective,inv]
    cases f x <;> simp [tweak,s.cancel,Nat.add_comm]
  have agg := congrArg m.sum (funext pt)
  simp only [m.plus,hv w,hv p] at agg
  change m.sum w = _
  omega

/-- Comparison with the identity and a transvection. The activation
    selector may be nonlinear. There is no bound on the dimension. -/
theorem oneContact (m : Mass V) (tm : Thick s m) (v : V) (z : Bool)
    (f : V → Bool) (inv : ∀ x, f (s.add x v) = f x)
    (onlyOn : ∀ x, f x = true → s.b v x = z)
    (K : Nat) (p : V → Nat) (cap : ∀ x, p x ≤ K + K)
    (safe : ∀ n : Mass V, Thick s n → n.sum p ≤ n.sum (fun _ => K)) :
    2 * m.sum (fun x => p (selective s v f x)) ≤ 3 * m.sum (fun _ => K) := by
  classical
  by_cases hv : Shift s m v
  · rw [unchanged s m v hv f inv p]
    have := safe m tm
    omega
  have ex : ∃ d, Shift s m d ∧ s.b v d = true := by
    apply Classical.byContradiction
    intro no
    exact hv (tm v fun d hd => Bool.eq_false_iff.mpr fun e => no ⟨d,hd,e⟩)
  obtain ⟨d,hd,vd⟩ := ex
  let bonus := fun x => if s.b v x = z then K + K else 0
  have tot : m.sum bonus = m.sum (fun _ => K) := by
    have pt : ∀ x, bonus x + bonus (s.add x d) = K + K := by
      intro x
      simp only [bonus,s.lin,vd]
      cases s.b v x <;> cases z <;> simp
    have w : m.sum (fun x => bonus x + bonus (s.add x d)) =
        m.sum (fun _ => K + K) := congrArg m.sum (funext pt)
    rw [m.plus, hd bonus, m.plus] at w
    omega
  let actual := fun x => p (selective s v f x)
  let other := fun x => p (mirror s v z x)
  have point : ∀ x, actual x + actual x ≤ p x + other x + bonus x := by
    intro x
    simp only [actual,selective,other,mirror,bonus]
    by_cases k : s.b v x = z
    · have q := cap x
      have r := cap (s.add x v)
      cases f x <;> simp [k,tweak] <;> omega
    · have j : f x = false := Bool.eq_false_iff.mpr fun e => k (onlyOn x e)
      simp [k,j,tweak]
  have bd := m.mono point
  rw [m.plus,m.plus,m.plus,tot] at bd
  have x := safe m tm
  have y : m.sum other ≤ m.sum (fun _ => K) :=
    safe _ (mirrors s tm v z)
  change 2 * m.sum actual ≤ _
  omega

/- K equally weighted continuations. Credits 2,1,0 mean correct,
   abstain, incorrect respectively. Pad unequal depths by unconsulted
   reads. e=1 permits one activated contact on each path. -/
def afterRead (k : V) (f g : V → Nat) (x : V) :=
  if s.b k x then g x + g (s.add x k) else f x + f (s.add x k)

theorem splitPay (m : Mass V) (k : V) (f g : V → Nat) :
    m.sum (afterRead s k f g) =
      (observe s m k false).sum f + (observe s m k true).sum g := by
  simp only [observe,← m.plus]
  apply congrArg m.sum
  funext x
  cases h : s.b k x <;> simp [afterRead,h]

inductive Game : Nat → Nat → (V → Nat) → Prop where
  | abstain : Game 0 1 (fun _ => 1)
  | guess (a b : V) (h : s.b a b = true) (i j : Bool) :
      Game 0 1 (fun x => hit s a b i j x + hit s a b i j x)
  | move {e K p} (g : Motion s) (h : Game e K p) :
      Game e K (fun x => p (g.f x))
  | inspect {e K p q} (k : V) (l : Game e K p) (r : Game e K q) :
      Game e (K+K) (afterRead s k p q)
  | allow {K p} (l : Game 0 K p) : Game 1 K p
  | collide {K p} (v : V) (z : Bool) (f : V → Bool)
      (inv : ∀ x, f (s.add x v) = f x)
      (support : ∀ x, f x = true → s.b v x = z) (l : Game 0 K p) :
      Game 1 K (fun x => p (selective s v f x))

theorem rate {e K : Nat} {p : V → Nat} (tree : Game s e K p) :
    (∀ x, p x ≤ K+K) ∧ (∀ m : Mass V, Thick s m →
      2 * m.sum p ≤ (2+e) * m.sum (fun _ => K)) := by
  induction tree with
  | abstain => exact ⟨fun _ => by change 1 ≤ 1+1; decide,fun _ _ => Nat.le_refl _⟩
  | guess a b h i j =>
    constructor
    · intro x
      simp only [hit]
      split <;> decide
    · intro m tm
      rw [m.plus]
      have := ceiling s tm a b h i j
      omega
  | move g _ ih =>
    exact ⟨fun x => ih.1 (g.f x), fun _ tm => ih.2 _ (thickMove s tm g)⟩
  | @inspect e K p q k _ _ il ir =>
    constructor
    · intro x
      simp only [afterRead]
      split
      · exact Nat.add_le_add (ir.1 _) (ir.1 _)
      · exact Nat.add_le_add (il.1 _) (il.1 _)
    · intro m tm
      have w := splitPay s m k (fun _ => K) (fun _ => K)
      have const : afterRead s k (fun _ => K) (fun _ => K) = (fun _ => K + K) := by
        funext x; simp [afterRead]
      rw [const] at w
      rw [splitPay,w,Nat.mul_add,Nat.mul_add (2+e)]
      exact Nat.add_le_add (il.2 _ (thickRead s tm k false))
        (ir.2 _ (thickRead s tm k true))
  | allow _ ih =>
    refine ⟨ih.1, ?_⟩
    intro m tm
    have := ih.2 m tm
    omega
  | @collide K p v z f inv onlyOn _ ih =>
    refine ⟨fun _ => ih.1 _, ?_⟩
    intro m tm
    refine oneContact s m tm v z f inv onlyOn K p ih.1 ?_
    intro n tn
    have := ih.2 n tn
    omega

theorem coverage {K : Nat} {p : V → Nat} (tree : Game s 1 K p)
    (m : Mass V) (tm : Thick s m) (wins accepted : Nat)
    (payout : m.sum p + accepted = wins + wins + m.sum (fun _ => K)) :
    4 * wins ≤ 2 * accepted + m.sum (fun _ => K) := by
  have bound := (rate s tree).2 m tm
  omega

#print axioms rate
#print axioms coverage
#print axioms mirrors
#print axioms unchanged
#print axioms oneContact
#print axioms first
#print axioms joint
#print axioms thickRead
#print axioms thickMove
#print axioms ceiling
#print axioms adaptive
end Surface
