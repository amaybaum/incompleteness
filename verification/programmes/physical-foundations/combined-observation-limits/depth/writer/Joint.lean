import Std

/- The question here concerns old input labels. Inspired by the elimination
   argument in #2152, Access.lean at fcbfa226407ad8586a443278b7ecad31fff9e452.
   There is no assumption that the two old labels commute with the new reads.
   An independent list of earlier held-fixed forms replaces the old stock
   axiom. The ambient interpretation and hardware claims are in JOINT.md. -/
namespace JointAccess

structure Frame (V : Type) where
  add : V → V → V
  b : V → V → Bool
  sym : ∀ x y, b x y = b y x
  lin : ∀ x y z, b x (add y z) = (b x y ^^ b x z)
  alt : ∀ x, b x x = false

variable {V : Type} (s : Frame V)

theorem linL (x y z : V) :
    s.b (s.add x y) z = (s.b x z ^^ s.b y z) := by
  rw [s.sym, s.lin, s.sym z x, s.sym z y]

def free (L : List V) (d : V) := ∀ a ∈ L, s.b a d = false
def joint (L : List V) := L.Pairwise (fun a b => s.b a b = false)
def fixed (I O : List V) (x : V) :=
  ∀ d, free s I d → free s O d → s.b x d = false

theorem splitFree (i d : V) (I : List V) :
    free s (i :: I) d ↔ s.b i d = false ∧ free s I d := by
  simp [free]

theorem addFree {I : List V} {x y : V} (u : free s I x) (v : free s I y) :
    free s I (s.add x y) := by
  intro e h
  rw [s.lin, u e h, v e h]
  rfl

theorem dropKnown (i x : V) (I O : List V)
    (perp : free s I i) (hx : free s I x) (h : fixed s (i :: I) O x) :
    ∃ u, (u = x ∨ u = s.add x i) ∧ free s I u ∧ fixed s I O u := by
  classical
  by_cases z : fixed s I O x
  · exact ⟨x, Or.inl rfl, hx, z⟩
  unfold fixed at z
  simp only [Classical.not_forall] at z
  obtain ⟨d, hd, od, nd⟩ := z
  have idt : s.b i d = true := by
    cases e : s.b i d
    · exact False.elim (nd (h d ((splitFree s i d I).mpr ⟨e,hd⟩) od))
    · rfl
  refine ⟨s.add x i, Or.inr rfl, addFree s hx perp, ?_⟩
  intro y hy oy
  rw [linL]
  cases iy : s.b i y with
  | false => rw [h y ((splitFree s i y I).mpr ⟨iy,hy⟩) oy]; rfl
  | true =>
    have t := h (s.add d y) ((splitFree s i _ I).mpr
      ⟨by rw [s.lin, idt, iy]; rfl, addFree s hd hy⟩) (addFree s od oy)
    rw [s.lin] at t
    revert t nd
    cases s.b x d <;> cases s.b x y <;> decide

theorem allFree (O : List V) (h : joint s O) (e : V) (he : e ∈ O) :
    free s O e := by
  intro f hf
  induction O with
  | nil => simp at he
  | cons a l ih =>
    obtain ⟨atop, rest⟩ := List.pairwise_cons.mp h
    rcases List.mem_cons.mp he with rfl | he'
    · rcases List.mem_cons.mp hf with rfl | hf'
      · exact s.alt _
      · exact (s.sym _ _).trans (atop _ hf')
    rcases List.mem_cons.mp hf with rfl | hf'
    · exact atop _ he'
    · exact ih rest he' hf'

structure Gate (s : Frame V) where
  pull : V → V
  keep : ∀ u v, s.b (pull u) (pull v) = s.b u v

def through : List (Gate s) → V → V
  | [], x => x
  | g :: gs, x => g.pull (through gs x)

theorem conserved (gs : List (Gate s)) (x y : V) :
    s.b (through s gs x) (through s gs y) = s.b x y := by
  induction gs with
  | nil => rfl
  | cons g gs ih => rw [through, through, g.keep, ih]

def view (O : List V) (z : V) := O.map (fun f => s.b f z)

theorem unchanged {O : List V} {d : V} (hd : free s O d) (z : V) :
    view s O (s.add z d) = view s O z := by
  unfold view
  apply List.map_congr_left
  intro f h
  simp [s.lin, hd f h]

/-- The two scores refer to one record. A missing answer can always be
    completed optimistically by a bit before applying the upper bound. -/
def successes (x y : V) (z : V) (a : Bool × Bool) : Nat :=
  (if a.1 = s.b x z then 1 else 0) + (if a.2 = s.b y z then 1 else 0)

theorem paired (x y d z : V) (a : Bool × Bool)
    (flip : s.b x d = true ∨ s.b y d = true) :
    successes s x y z a + successes s x y (s.add z d) a ≤ 3 := by
  unfold successes
  rw [s.lin, s.lin]
  revert flip
  cases s.b x d <;> cases s.b y d <;> cases s.b x z <;> cases s.b y z <;>
    cases a.1 <;> cases a.2 <;> decide

structure Weights (I : List V) where
  count : (V → Nat) → Nat
  plus : ∀ f g, count (fun z => f z + g z) = count f + count g
  le : ∀ f g, (∀ z, f z ≤ g z) → count f ≤ count g
  shift : ∀ d, free s I d → ∀ f, count (fun z => f (s.add z d)) = count f


/-- No compatibility within either port is required. -/
def across (L M : List V) := ∀ e ∈ M, free s L e

theorem fixedAcross (I L M : List V) (hi : joint s I) (lm : across s L M)
    (x y : V) (xi : free s I x) (yi : free s I y)
    (hx : fixed s I L x) (hy : fixed s I M y) : s.b x y = false := by
  induction I generalizing x y with
  | nil =>
    rw [s.sym]
    apply hy x (by simp [free])
    intro e he
    exact (s.sym e x).trans (hx e (by simp [free]) (lm e he))
  | cons i I ih =>
    obtain ⟨top, tail⟩ := List.pairwise_cons.mp hi
    have f : free s I i := fun j hj => (s.sym j i).trans (top j hj)
    obtain ⟨ix, fx⟩ := (splitFree s _ _ _).mp xi
    obtain ⟨iy, fy⟩ := (splitFree s _ _ _).mp yi
    have xx := (s.sym x i).trans ix
    obtain ⟨u, du, fu, hu⟩ := dropKnown s i x I L f fx hx
    obtain ⟨v, dv, fv, hv⟩ := dropKnown s i y I M f fy hy
    have r := ih tail u v fu fv hu hv
    rcases du with rfl | rfl <;> rcases dv with rfl | rfl <;>
      simpa only [linL, s.lin, xx, iy, s.alt, Bool.false_xor, Bool.xor_false] using r

theorem oneLost (I L M : List V) (gs : List (Gate s))
    (hi : joint s I) (lm : across s L M) (x y : V)
    (xi : free s I x) (yi : free s I y) (xy : s.b x y = true) :
    (∃ d, free s I d ∧ free s (L.map (through s gs)) d ∧ s.b x d = true) ∨
    (∃ d, free s I d ∧ free s (M.map (through s gs)) d ∧ s.b y d = true) := by
  have back : across s (L.map (through s gs)) (M.map (through s gs)) := by
    intro j hj i hi'
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hj
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hi'
    rw [conserved]
    exact lm a ha b hb
  apply Classical.byContradiction
  intro bad
  have fx : fixed s I (L.map (through s gs)) x :=
    fun d f g => Bool.eq_false_iff.mpr (fun t => bad (Or.inl ⟨d,f,g,t⟩))
  have fy : fixed s I (M.map (through s gs)) y :=
    fun d f g => Bool.eq_false_iff.mpr (fun t => bad (Or.inr ⟨d,f,g,t⟩))
  have h := fixedAcross s I _ _ hi back x y xi yi fx fy
  rw [xy] at h
  contradiction

def hit (L : List V) (x : V) (dec : List Bool → Bool) (z : V) : Nat :=
  if dec (view s L z) = s.b x z then 1 else 0

theorem halfExact (I L : List V) (u : Weights s I) (x : V) (dec : List Bool → Bool)
    (h : ∃ d, free s I d ∧ free s L d ∧ s.b x d = true) :
    2 * u.count (hit s L x dec) = u.count (fun _ => 1) := by
  obtain ⟨d,di,dl,xd⟩ := h
  let f := hit s L x dec
  have p : (fun z => f z + f (s.add z d)) = (fun _ => 1) := by
    funext z
    unfold f hit
    rw [unchanged s dl, s.lin, xd]
    cases dec (view s L z) <;> cases s.b x z <;> decide
  have m := congrArg u.count p
  rw [u.plus, u.shift d di] at m
  change 2 * u.count f = _
  omega

theorem twoPorts (I L M : List V) (gs : List (Gate s)) (u : Weights s I)
    (hi : joint s I) (lm : across s L M) (x y : V)
    (xi : free s I x) (yi : free s I y) (xy : s.b x y = true)
    (a b : List Bool → Bool) :
    2 * u.count (hit s (L.map (through s gs)) x a) = u.count (fun _ => 1) ∨
    2 * u.count (hit s (M.map (through s gs)) y b) = u.count (fun _ => 1) := by
  rcases oneLost s I L M gs hi lm x y xi yi xy with j | k
  · exact Or.inl (halfExact s I _ u x a j)
  · exact Or.inr (halfExact s I _ u y b k)

#print axioms fixedAcross
#print axioms oneLost
#print axioms twoPorts
theorem oldPair (I O : List V) (gs : List (Gate s))
    (hi : joint s I) (ho : joint s O) (x y : V)
    (xi : free s I x) (yi : free s I y) (xy : s.b x y = true) :
    ∃ d, free s I d ∧ free s (O.map (through s gs)) d ∧
      (s.b x d = true ∨ s.b y d = true) := by
  have jo : joint s (O.map (through s gs)) := by
    unfold joint
    rw [List.pairwise_map]
    simpa only [conserved, joint] using ho
  apply Classical.byContradiction
  intro bad
  have fx : fixed s I (O.map (through s gs)) x :=
    fun d f g => Bool.eq_false_iff.mpr (fun t => bad ⟨d,f,g,Or.inl t⟩)
  have fy : fixed s I (O.map (through s gs)) y :=
    fun d f g => Bool.eq_false_iff.mpr (fun t => bad ⟨d,f,g,Or.inr t⟩)
  have h := fixedAcross s I _ _ hi (allFree s _ jo) x y xi yi fx fy
  rw [xy] at h
  contradiction

theorem triple {I : List V} (u : Weights s I) (f : V → Nat) :
    u.count (fun z => 3 * f z) = 3 * u.count f := by
  have h : (fun z => 3 * f z) = fun z => f z + f z + f z := by funext; omega
  rw [h, u.plus, u.plus]
  omega

/-- Entering this leaf must itself be decided by the pulled-back record
    of the frozen word on all starts. A free private branch log is excluded. -/
theorem leaf (I O : List V) (gs : List (Gate s)) (u : Weights s I)
    (hi : joint s I) (ho : joint s O) (x y : V)
    (xi : free s I x) (yi : free s I y) (xy : s.b x y = true)
    (wt : List Bool → Nat) (dec : List Bool → Bool × Bool) :
    let r := view s (O.map (through s gs))
    2 * u.count (fun z => wt (r z) * successes s x y z (dec (r z))) ≤
      3 * u.count (fun z => wt (r z)) := by
  obtain ⟨d,di,do',flip⟩ := oldPair s I O gs hi ho x y xi yi xy
  intro r
  let f := fun z => wt (r z) * successes s x y z (dec (r z))
  have p : ∀ z, f z + f (s.add z d) ≤ 3 * wt (r z) := by
    intro z
    have k : r (s.add z d) = r z := unchanged s do' z
    unfold f
    rw [k, ← Nat.mul_add, Nat.mul_comm 3]
    exact Nat.mul_le_mul_left _ (paired s x y d z _ flip)
  have a := u.le _ _ p
  rw [u.plus, u.shift d di, triple s u] at a
  change 2 * u.count f ≤ _
  omega

/-- Putting disjoint exhaustive leaves together requires no common shift. -/
theorem combine (L : List (Nat × Nat))
    (h : ∀ t ∈ L, 2 * t.1 ≤ 3 * t.2) :
    2 * (L.map Prod.fst).sum ≤ 3 * (L.map Prod.snd).sum := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have m := h a (by simp)
    have n := ih (fun z hz => h z (by simp [hz]))
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Coordinate coefficients on one site. The local pair contribution
    reproduces the antisymmetric cross term in characteristic two. -/
abbrev Site := Bool × Bool
def cross (x y : Site) := ((x.1 && y.2) ^^ (x.2 && y.1))
def swap (x : Site) : Site := (x.2,x.1)
def shear (x : Site) : Site := (x.1 ^^ x.2,x.2)
def copyPull (x y : Site) : Site × Site := ((x.1 ^^ y.1,x.2),(y.1,y.2 ^^ x.2))

theorem localLaws :
    (∀ x y, cross (swap x) (swap y) = cross x y) ∧
    (∀ x y, cross (shear x) (shear y) = cross x y) ∧
    (∀ a b c d, (cross (copyPull a b).1 (copyPull c d).1 ^^
      cross (copyPull a b).2 (copyPull c d).2) = (cross a c ^^ cross b d)) := by
  simp only [Prod.forall]
  decide +kernel

/-- Necessity test for a variable gain over the two-element field. -/
def gain (f r : Bool) (x y : Site) : Site × Site :=
  ((x.1 ^^ (f && y.1),x.2),(y.1,y.2 ^^ (r && x.2)))

theorem reciprocal_iff (f r : Bool) :
    (∀ a b c d, (cross (gain f r a b).1 (gain f r c d).1 ^^
      cross (gain f r a b).2 (gain f r c d).2) = (cross a c ^^ cross b d)) ↔ f = r := by
  simp only [Prod.forall]
  cases f <;> cases r <;> decide +kernel

#print axioms oldPair
#print axioms leaf
#print axioms combine
#print axioms localLaws
#print axioms reciprocal_iff


/-- One query only. The four functions may include different programmed
    translations in the final blocks. No joint execution of the four reads
    is assumed. Equal, independent address weights. -/
theorem lateAddress (I L M : List V) (gs : List (Gate s)) (u : Weights s I)
    (hi : joint s I) (lm : across s L M) (x y : V)
    (xi : free s I x) (yi : free s I y) (xy : s.b x y = true)
    (a b c d : List Bool → Bool) :
    let countX := fun l z => u.count (hit s (l.map (through s gs)) x z)
    let countY := fun l z => u.count (hit s (l.map (through s gs)) y z)
    countX L a + countX M b + countY L c + countY M d ≤
      3 * u.count (fun _ => 1) := by
  have ml : across s M L := by
    intro i ie j je
    exact (s.sym j i).trans (lm j je i ie)
  have first := twoPorts s I L M gs u hi lm x y xi yi xy a d
  have second := twoPorts s I M L gs u hi ml x y xi yi xy b c
  have atMost (Q : List V) (q : V) (z : List Bool → Bool) :
      u.count (hit s (Q.map (through s gs)) q z) ≤ u.count (fun _ => 1) := by
    apply u.le
    intro v
    unfold hit
    split <;> decide
  have ax := atMost L x a
  have bx := atMost M x b
  have cy := atMost L y c
  have dy := atMost M y d
  dsimp only
  omega

#print axioms lateAddress

end JointAccess
