import Std

/- Finite binary phase labels, not a quantum probability postulate.
   Mass is an unnormalized sum. A judge can use arbitrary functions of
   the retained external answers, including a rare success flag. -/
namespace Material

structure Space (V : Type) where
  zero : V
  add : V → V → V
  b : V → V → Bool
  sym : ∀ x y, b x y = b y x
  lin : ∀ x y z, b x (add y z) = (b x y ^^ b x z)
  alt : ∀ x, b x x = false
  bz : ∀ x, b x zero = false

variable {V W : Type}

theorem Space.linL (s : Space V) (x y z : V) :
    s.b (s.add x y) z = (s.b x z ^^ s.b y z) := by
  rw [s.sym, s.lin, s.sym z x, s.sym z y]

/-- A direction set of initially unread labels. -/
structure Directions (s : Space V) where
  has : V → Prop
  origin : has s.zero
  closed : ∀ {x y}, has x → has y → has (s.add x y)
  dual : ∀ x, (∀ d, has d → s.b x d = false) ↔ has x

def orth (s : Space V) (L : List V) (v : V) := ∀ e ∈ L, s.b e v = false
def compatible (s : Space V) (L : List V) :=
  L.Pairwise (fun e f => s.b e f = false)
def vanish (s : Space V) (D : Directions s) (L : List V) (a : V) :=
  ∀ d, D.has d → orth s L d → s.b a d = false

theorem orthCons {s : Space V} {e v : V} {L : List V} :
    orth s (e :: L) v ↔ s.b e v = false ∧ orth s L v := by
  simp [orth]

theorem orthAdd {s : Space V} {L : List V} {d d' : V}
    (a : orth s L d) (b : orth s L d') : orth s L (s.add d d') := by
  intro x h
  rw [s.lin, a x h, b x h]
  rfl

/-- Remove one observation by adding it to the query if necessary. -/
theorem liftProbe (s : Space V) (D : Directions s) (e : V) (L : List V)
    (he : orth s L e) (a : V) (ha : orth s (e :: L) a)
    (kill : vanish s D (e :: L) a) :
    ∃ u, (u = a ∨ u = s.add a e) ∧ orth s L u ∧ vanish s D L u := by
  classical
  by_cases z : vanish s D L a
  · exact ⟨a, Or.inl rfl, (orthCons.mp ha).2, z⟩
  unfold vanish at z
  simp only [Classical.not_forall] at z
  obtain ⟨d, hd, od, ad⟩ := z
  have ed : s.b e d = true := by
    cases h : s.b e d
    · exact False.elim (ad (kill d hd (orthCons.mpr ⟨h,od⟩)))
    · rfl
  refine ⟨s.add a e, Or.inr rfl, orthAdd (orthCons.mp ha).2 he, ?_⟩
  intro t ht ot
  rw [s.linL]
  cases et : s.b e t with
  | false => rw [kill t ht (orthCons.mpr ⟨et,ot⟩)]; rfl
  | true =>
    have h := kill (s.add d t) (D.closed hd ht)
      (orthCons.mpr ⟨by rw [s.lin, ed, et]; rfl, orthAdd od ot⟩)
    rw [s.lin] at h
    revert h ad
    cases s.b a d <;> cases s.b a t <;> decide

/-- Two forms fixed on the residual directions must pair to zero. -/
theorem eliminate (s : Space V) (D : Directions s) (L : List V)
    (pair : compatible s L) (a b : V) (oa : orth s L a) (ob : orth s L b)
    (va : vanish s D L a) (vb : vanish s D L b) : s.b a b = false := by
  induction L generalizing a b with
  | nil =>
    have aa : D.has a := (D.dual a).mp fun d hd => va d hd (by simp [orth])
    have bb : D.has b := (D.dual b).mp fun d hd => vb d hd (by simp [orth])
    exact (D.dual a).mpr aa b bb
  | cons e L ih =>
    obtain ⟨ep,lp⟩ := List.pairwise_cons.mp pair
    have he : orth s L e := fun f hf => (s.sym f e).trans (ep f hf)
    have ea := (orthCons.mp oa).1
    have eb := (orthCons.mp ob).1
    have ae := (s.sym a e).trans ea
    obtain ⟨u,eu,ou,vu⟩ := liftProbe s D e L he a oa va
    obtain ⟨v,ev,ov,vv⟩ := liftProbe s D e L he b ob vb
    have h := ih lp u v ou ov vu vv
    rcases eu with rfl | rfl <;> rcases ev with rfl | rfl <;>
      simpa only [s.linL, s.lin, ae, eb, s.alt, Bool.false_xor, Bool.xor_false] using h

theorem uncertainty (s : Space V) (D : Directions s) (L : List V)
    (pair : compatible s L) (a b : V) (oa : orth s L a) (ob : orth s L b)
    (ab : s.b a b = true) :
    ∃ d, D.has d ∧ orth s L d ∧ (s.b a d = true ∨ s.b b d = true) := by
  apply Classical.byContradiction
  intro h
  have va : vanish s D L a := fun d hd od => Bool.eq_false_iff.mpr
    (fun f => h ⟨d,hd,od,Or.inl f⟩)
  have vb : vanish s D L b := fun d hd od => Bool.eq_false_iff.mpr
    (fun f => h ⟨d,hd,od,Or.inr f⟩)
  have := eliminate s D L pair a b oa ob va vb
  rw [ab] at this
  contradiction

/-- Unnormalised counting on any one prepared coset. These are the only
    properties of its law needed. They also cover invariant mixtures. -/
structure Mass (s : Space V) (D : Directions s) where
  count : (V → Nat) → Nat
  plus : ∀ f g, count (fun x => f x + g x) = count f + count g
  mono : ∀ {f g}, (∀ x, f x ≤ g x) → count f ≤ count g
  shift : ∀ d, D.has d → ∀ f, count (fun x => f (s.add x d)) = count f

def record (s : Space V) (L : List V) (x : V) := L.map (fun e => s.b e x)

theorem kept (s : Space V) (L : List V) (x d : V) (o : orth s L d) :
    record s L (s.add x d) = record s L x := by
  apply List.map_congr_left
  intro e he
  rw [s.lin, o e he, Bool.xor_false]

def target (s : Space V) (a b x : V) := (s.b a x, s.b b x)
def score (s : Space V) (L : List V) (a b : V)
    (bet : List Bool → Option (Bool × Bool)) (x : V) : Nat :=
  if bet (record s L x) = some (target s a b x) then 1 else 0
def entered (s : Space V) (L : List V)
    (bet : List Bool → Option (Bool × Bool)) (x : V) : Nat :=
  if (bet (record s L x)).isSome then 1 else 0

theorem noDouble (s : Space V) (L : List V) (a b x d : V)
    (o : orth s L d) (flip : s.b a d = true ∨ s.b b d = true)
    (bet : List Bool → Option (Bool × Bool)) :
    score s L a b bet x + score s L a b bet (s.add x d) ≤ entered s L bet x := by
  have diff : target s a b x ≠ target s a b (s.add x d) := by
    intro h
    rcases flip with f | f
    · have eq := congrArg Prod.fst h
      change s.b a x = s.b a (s.add x d) at eq
      rw [s.lin, f] at eq
      cases s.b a x <;> simp_all
    · have eq := congrArg Prod.snd h
      change s.b b x = s.b b (s.add x d) at eq
      rw [s.lin, f] at eq
      cases s.b b x <;> simp_all
  unfold score entered
  rw [kept s L x d o]
  cases bet (record s L x) with
  | none => simp
  | some u =>
    simp only [Option.some.injEq, Option.isSome_some, ↓reduceIte]
    split <;> split
    · exact False.elim (diff (by subst u; assumption))
    all_goals decide

/-- Uniform in the length of the readable record and all decoders.
    A bet can abstain on any set of transcripts and use either bit as a bit
    of a preparation target. No division by zero. -/
theorem half (s : Space V) (D : Directions s) (μ : Mass s D) (L : List V)
    (pair : compatible s L) (a b : V) (oa : orth s L a) (ob : orth s L b)
    (ab : s.b a b = true) (bet : List Bool → Option (Bool × Bool)) :
    2 * μ.count (score s L a b bet) ≤ μ.count (entered s L bet) := by
  obtain ⟨d, hd, o, f⟩ := uncertainty s D L pair a b oa ob ab
  let w := score s L a b bet
  have h : μ.count (fun x => w x + w (s.add x d)) ≤ μ.count (entered s L bet) :=
    μ.mono (fun x => noDouble s L a b x d o f bet)
  rw [μ.plus w (fun x => w (s.add x d)), μ.shift d hd w] at h
  rw [Nat.two_mul]
  exact h

/-- Gates act on *forms*, in the pullback direction. Affine constants
    are accounted for by the final decoder. -/
structure Pull (s : Space V) where
  go : V → V
  preserves : ∀ x y, s.b (go x) (go y) = s.b x y

def back (s : Space V) : List (Pull s) → V → V
  | [], x => x
  | g::gs, x => g.go (back s gs x)

theorem backB (s : Space V) (word : List (Pull s)) (x y : V) :
    s.b (back s word x) (back s word y) = s.b x y := by
  induction word with
  | nil => rfl
  | cons g gs ih => simp only [back, g.preserves, ih]

theorem wordBound (s : Space V) (D : Directions s) (μ : Mass s D)
    (word : List (Pull s)) (L : List V) (pair : compatible s L)
    (a b : V) (oa : orth s L a) (ob : orth s L b)
    (ab : s.b a b = true) (bet : List Bool → Option (Bool × Bool)) :
    2 * μ.count (score s (L.map (back s word)) (back s word a) (back s word b) bet) ≤
      μ.count (entered s (L.map (back s word)) bet) := by
  have o : ∀ x, orth s L x → orth s (L.map (back s word)) (back s word x) := by
    intro x hx e he
    obtain ⟨u,hu,rfl⟩ := List.mem_map.mp he
    rw [backB, hx u hu]
  apply half s D μ _ _ _ _ (o a oa) (o b ob) ((backB s word a b).trans ab)
  unfold compatible
  rw [List.pairwise_map]
  exact pair.imp fun {x y} h => (backB s word x y).trans h

/-- A single two-valued pair, and arbitrary products. -/
def bit : Space (Bool × Bool) where
  zero := (false,false)
  add x y := (x.1 ^^ y.1, x.2 ^^ y.2)
  b x y := ((x.1 && y.2) ^^ (x.2 && y.1))
  sym := by rintro ⟨a,b⟩ ⟨c,d⟩; revert a b c d; decide
  lin := by rintro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩; revert a b c d e f; decide
  alt := by rintro ⟨a,b⟩; revert a b; decide
  bz := by rintro ⟨a,b⟩; revert a b; decide

def hidden : Directions bit where
  has x := x.1 = false
  origin := rfl
  closed := by rintro ⟨a,b⟩ ⟨c,d⟩; revert a b c d; decide
  dual := by
    rintro ⟨a,b⟩
    constructor
    · intro h
      simpa [bit] using h (false,true) rfl
    · rintro h ⟨c,d⟩ hc
      change a = false at h
      change c = false at hc
      simp [bit,h,hc]

def fair (q : Bool) : Mass bit hidden where
  count f := f (q,false) + f (q,true)
  plus := by intros; dsimp; omega
  mono := by
    intro f g h
    exact Nat.add_le_add (h _) (h _)
  shift := by
    rintro ⟨u,v⟩ e f
    change u = false at e
    subst u
    cases v <;> simp [bit, Nat.add_comm]

def prod (s : Space V) (t : Space W) : Space (V × W) where
  zero := (s.zero,t.zero)
  add x y := (s.add x.1 y.1,t.add x.2 y.2)
  b x y := s.b x.1 y.1 ^^ t.b x.2 y.2
  sym x y := by rw [s.sym, t.sym]
  lin x y z := by
    simp only [s.lin,t.lin]
    generalize s.b x.1 y.1 = a
    generalize s.b x.1 z.1 = b
    generalize t.b x.2 y.2 = c
    generalize t.b x.2 z.2 = d
    cases a <;> cases b <;> cases c <;> cases d <;> rfl
  alt x := by simp [s.alt,t.alt]
  bz x := by simp [s.bz,t.bz]

def both {s : Space V} {t : Space W} (D : Directions s) (E : Directions t) :
    Directions (prod s t) where
  has x := D.has x.1 ∧ E.has x.2
  origin := ⟨D.origin,E.origin⟩
  closed := fun a b => ⟨D.closed a.1 b.1,E.closed a.2 b.2⟩
  dual := by
    intro x
    constructor
    · intro h
      constructor
      · apply (D.dual x.1).mp
        intro y hy
        simpa [prod,t.bz] using h (y,t.zero) ⟨hy,E.origin⟩
      · apply (E.dual x.2).mp
        intro y hy
        simpa [prod,s.bz] using h (s.zero,y) ⟨D.origin,hy⟩
    · intro h d hd
      simp [prod,(D.dual _).mpr h.1 _ hd.1,(E.dual _).mpr h.2 _ hd.2]

def independent {s : Space V} {t : Space W} {D : Directions s} {E : Directions t}
    (μ : Mass s D) (ν : Mass t E) : Mass (prod s t) (both D E) where
  count f := μ.count (fun x => ν.count (fun y => f (x,y)))
  plus f g := by
    simp only [ν.plus]
    apply μ.plus
  mono h := μ.mono fun _ => ν.mono fun _ => h _
  shift d hd f := by
    change D.has d.1 ∧ E.has d.2 at hd
    have inner : ∀ x, ν.count (fun y => f ((prod s t).add (x,y) d)) =
        ν.count (fun y => f (s.add x d.1,y)) :=
      fun x => ν.shift d.2 hd.2 (fun z => f (s.add x d.1,z))
    simp only [inner]
    exact μ.shift d.1 hd.1 (fun x => ν.count (fun y => f (x,y)))

/-- The displacement part of a reversible gate is onto. If it is
    orthogonal to itself on the doubled graph, it is linear. -/
def faithful (s : Space V) := ∀ u v, (∀ z, s.b u z = s.b v z) → u = v

theorem graphTest (s : Space V) (sep : faithful s) (f : V → V)
    (onto : ∀ z, ∃ t, f t = z)
    (iso : ∀ x y, (prod s s).b (x,f x) (y,f y) = false) :
    (∀ x y, s.b (f x) (f y) = s.b x y) ∧ (∀ x y, f (s.add x y) = s.add (f x) (f y)) := by
  have eq : ∀ x y, s.b (f x) (f y) = s.b x y := by
    intro x y
    have h : (s.b x y ^^ s.b (f x) (f y)) = false := iso x y
    revert h
    cases s.b x y <;> cases s.b (f x) (f y) <;> decide
  refine ⟨eq,?_⟩
  intro x y
  apply sep
  intro z
  obtain ⟨t,rfl⟩ := onto z
  rw [eq, s.linL, s.linL, eq, eq]

theorem obstruction (s : Space V) (sep : faithful s) (f : V → V)
    (onto : ∀ z, ∃ t, f t = z)
    (bad : ¬ ((∀ x y, s.b (f x) (f y) = s.b x y) ∧
      (∀ x y, f (s.add x y) = s.add (f x) (f y)))) :
    ∃ x y, (prod s s).b (x,f x) (y,f y) = true := by
  apply Classical.byContradiction
  intro h
  exact bad (graphTest s sep f onto fun x y => Bool.eq_false_iff.mpr
    (fun z => h ⟨x,y,z⟩))

theorem double (s : Space V) (Q : V → Bool) (d e : V) (h : s.b d e = true) :
    (Q d ^^ Q d) = false ∧ (prod s s).b (d,d) (e,s.zero) = true := by
  simp [prod, s.bz, h]

theorem bitFaithful : faithful bit := by
  rintro ⟨a,b⟩ ⟨c,d⟩ h
  have ac := h (false,true)
  have bd := h (true,false)
  simp [bit] at ac bd
  exact Prod.ext ac bd

theorem prodFaithful (s : Space V) (t : Space W)
    (u : faithful s) (v : faithful t) : faithful (prod s t) := by
  intro x y h
  apply Prod.ext
  · apply u
    intro z
    simpa [prod,t.bz] using h (z,t.zero)
  · apply v
    intro z
    simpa [prod,s.bz] using h (s.zero,z)

/-- Both colours occur. After dropping one site a collision somewhere
    suffices. The useful branch need not be the one with the collision. -/
theorem splitSmall (n a b : Nat) (bothA : 0 < a) (bothB : 0 < b)
    (less : a + b < 2^(n+1)) : (0 < a ∧ a < 2^n) ∨ (0 < b ∧ b < 2^n) := by
  rw [Nat.pow_succ] at less
  omega


theorem scale (s : Space V) (D : Directions s) (μ : Mass s D) (n : Nat) (f : V → Nat) :
    μ.count (fun x => n * f x) = n * μ.count f := by
  induction n with
  | zero =>
    have h := μ.plus (fun _ => 0) (fun _ => 0)
    simp only [Nat.add_zero] at h
    simp only [Nat.zero_mul]
    omega
  | succ n ih =>
    simp only [Nat.succ_mul]
    rw [μ.plus (fun x => n * f x) f, ih]

theorem noDoubleRev (s : Space V) (L : List V) (a b x d : V)
    (o : orth s L d) (flip : s.b a d = true ∨ s.b b d = true)
    (bet : List Bool → Option (Bool × Bool)) :
    score s L a b bet x + score s L a b bet (s.add x d) ≤ entered s L bet (s.add x d) := by
  have t : entered s L bet (s.add x d) = entered s L bet x := by
    unfold entered
    rw [kept s L x d o]
  rw [t]
  exact noDouble s L a b x d o flip bet

/-- The underlying mass is uniform on a coset. Weighting may depart from
    fairness by a prescribed amount. No assumption of independence of
    biased coordinates. -/
theorem weighted (s : Space V) (D : Directions s) (μ : Mass s D) (L : List V)
    (pair : compatible s L) (a b : V) (oa : orth s L a) (ob : orth s L b)
    (ab : s.b a b = true) (bet : List Bool → Option (Bool × Bool))
    (w : V → Nat) (lo hi : Nat) (lower : ∀ x, lo ≤ w x) (upper : ∀ x, w x ≤ hi) :
    (hi + lo) * μ.count (fun x => w x * score s L a b bet x) ≤
      hi * μ.count (fun x => w x * entered s L bet x) := by
  obtain ⟨d, hd, o, f⟩ := uncertainty s D L pair a b oa ob ab
  let good := fun x => w x * score s L a b bet x
  let allIn := fun x => w x * entered s L bet x
  have pt : ∀ x, hi * good (s.add x d) + lo * good x ≤ hi * allIn (s.add x d) := by
    intro x
    have h := Nat.mul_le_mul_left (hi * w (s.add x d)) (noDoubleRev s L a b x d o f bet)
    rw [Nat.mul_add, Nat.add_comm] at h
    have e : lo * w x ≤ hi * w (s.add x d) := by
      rw [Nat.mul_comm lo]
      exact Nat.mul_le_mul (upper x) (lower _)
    unfold good allIn
    simp only [← Nat.mul_assoc]
    exact Nat.le_trans (Nat.add_le_add_left (Nat.mul_le_mul_right _ e) _) h
  have r := μ.mono pt
  rw [μ.plus (fun x => hi * good (s.add x d)) (fun x => lo * good x),
    μ.shift d hd (fun x => hi * good x), μ.shift d hd (fun x => hi * allIn x),
    scale s D μ hi good, scale s D μ lo good, scale s D μ hi allIn] at r
  rw [Nat.add_mul]
  exact r

#print axioms Material.weighted
#print axioms Material.half
#print axioms Material.wordBound
#print axioms Material.fair
#print axioms Material.independent
#print axioms Material.obstruction
#print axioms Material.bitFaithful
#print axioms Material.prodFaithful
#print axioms Material.double
#print axioms Material.splitSmall
end Material
