import Std

/-!
# How much uncertainty survives delivery of the controls?

The first argument works with *any* index set of coupled trials and a graph
of integration on the required indicators. The second treats finite bins of
a reverse probe. LAW and RESULT separate the physical premises, continuous
reductions and the conclusions checked here.
-/

namespace Supply
open Std Lean.Grind Classical
noncomputable section

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

/-- A pair of probe cuts, in increasing order in each application. -/
abbrev Window (K : Type) := K × K

def apart (r : K) (x y : Window K) : Prop := x.2 + 2*r < y.1

def clear (r c : K) (x : Window K) : Prop :=
  c + r < x.1 ∨ x.2 + r < c

def keep (r c : K) (xs : List (Window K)) :=
  xs.filter (fun x => decide (clear r c x))

/-- One closed band can cost at most one of the spaced windows. -/
theorem one_band (r c : K) (xs : List (Window K))
    (sep : xs.Pairwise (apart r)) :
    xs.length ≤ (keep r c xs).length + 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨far, rest⟩ := List.pairwise_cons.mp sep
    by_cases good : clear r c x
    · have l := ih rest
      simp [keep, good] at l ⊢
      omega
    · have h : keep r c xs = xs := by
        apply List.filter_eq_self.mpr
        intro y hy
        have g := far y hy
        have : clear r c y := by unfold apart at g; unfold clear at *; grind
        simp [this]
      unfold keep at *
      simp only [List.filter_cons, good, decide_false, Bool.false_eq_true, ↓reduceIte, h, List.length_cons]
      exact Nat.le_refl _

theorem coverage (r : K) (cs : List K) (xs : List (Window K))
    (sep : xs.Pairwise (apart r)) (rich : cs.length < xs.length) :
    ∃ x ∈ xs, ∀ c ∈ cs, clear r c x := by
  induction cs generalizing xs with
  | nil =>
    cases xs with
    | nil => simp at rich
    | cons a ys => exact ⟨a, by simp, by simp⟩
  | cons c cs ih =>
    have bound := one_band r c xs sep
    have left : cs.length < (keep r c xs).length := by
      simp only [List.length_cons] at rich
      omega
    obtain ⟨x, hx, ok⟩ := ih (keep r c xs) (sep.filter _) left
    obtain ⟨mem, tested⟩ := List.mem_filter.mp hx
    refine ⟨x, mem, ?_⟩
    intro a ha
    rcases List.mem_cons.mp ha with eq | tail
    · subst a
      exact of_decide_eq_true tested
    · exact ok a tail

/-- The true and nominal angles are unwrapped in rail units, with a
common set of periods (twice the integers for F). -/
def Fold (period : K → Prop) (t y : K) : Prop :=
  0 ≤ y ∧ (∃ j, period j ∧ (t = j+y ∨ t = j-y)) ∧
  ∀ j, period j → y ≤ t-j ∨ y ≤ j-t

theorem from_arc {period : K → Prop} {u v c y s e z h : K}
    (nom : Fold period u c) (actual : Fold period v y)
    (law : v = u + z + h) (tag : -s ≤ z ∧ z ≤ s)
    (err : -e ≤ h ∧ h ≤ e) : c-s-e ≤ y ∧ y ≤ c+s+e := by
  obtain ⟨hc,⟨i,p,a⟩,best⟩ := nom
  obtain ⟨hy,⟨j,q,b⟩,least⟩ := actual
  have := best j q
  have other := least i p
  grind

/-- y is the folded rail, c the nominal translated center. 's' bounds
the first tag, e the accumulated motion error in rail units, a the
comparator offset allowance. No assumption of uniform conditional phase. -/
def hit (r c cut : K) (p : Prop) : Prop :=
  ∃ y s e a b : K, c - s - e ≤ y ∧ y ≤ c + s + e ∧
    -a ≤ b ∧ b ≤ a ∧ s + e + a ≤ r ∧ (p ↔ y ≤ cut + b)

def pair (r : K) (cs : List K) (x : Window K) (p q : Prop) : Prop :=
  (¬p ∧ ¬q) ∨ ∃ c ∈ cs, hit r c x.1 p ∧ hit r c x.2 q

theorem equal_hits {r : K} {cs : List K} {x : Window K} {p q : Prop}
    (ok : ∀ c ∈ cs, clear r c x) (inc : x.1 ≤ x.2)
    (law : pair r cs x p q) : p ↔ q := by
  rcases law with off | ⟨c, mem, l, h⟩
  · exact iff_of_false off.1 off.2
  obtain ⟨y,s,e,a,b,lo,hi,xl,xh,rad,fire⟩ := l
  obtain ⟨u,t,f,d,v,low,high,vl,vh,cap,lit⟩ := h
  have split := ok c mem
  unfold clear at split
  grind

structure Mass (Ω K : Type) [CommRing K] [LE K] where
  val : (Ω → K) → K → Prop
  add : ∀ {f g a b}, val f a → val g b → val (fun i => f i + g i) (a+b)
  mono : ∀ {f g a b}, val f a → val g b → (∀ i, f i ≤ g i) → a ≤ b

variable {Ω : Type}
def mark (p : Ω → Prop) (i : Ω) : K := if p i then 1 else 0

/-- p,q are the raw powered events, a,b their masses and l,h the
comparison-arm masses. An exceptional attempt costs its entire weight. -/
structure Trial (μ : Mass Ω K) (r : K) (cs : List K) (x : Window K) where
  p : Ω → Prop
  q : Ω → Prop
  bad : Ω → Prop
  a : K
  b : K
  l : K
  h : K
  d : K
  low : μ.val (mark p) a
  high : μ.val (mark q) b
  debit : μ.val (mark bad) d
  law : ∀ i, ¬bad i → pair r cs x (p i) (q i)

theorem all_support {μ : Mass Ω K} (r : K) (cs : List K) (xs : List (Window K))
    (sep : xs.Pairwise (apart r)) (rich : cs.length < xs.length)
    (inc : ∀ x ∈ xs, x.1 ≤ x.2) (t : ∀ x, Trial μ r cs x) :
    ∃ x ∈ xs, (t x).b ≤ (t x).a + (t x).d ∧
      ∀ gap : K, (t x).d + 2*gap ≤ (t x).h - (t x).l →
        gap ≤ (t x).a - (t x).l ∨ gap ≤ (t x).h - (t x).b := by
  obtain ⟨x, hx, ok⟩ := coverage r cs xs sep rich
  have bound : (t x).b ≤ (t x).a + (t x).d := by
    apply μ.mono (t x).high (μ.add (t x).low (t x).debit)
    intro i
    have h : ¬(t x).bad i → ((t x).p i ↔ (t x).q i) :=
      fun a => equal_hits ok (inc x hx) ((t x).law i a)
    unfold mark
    split <;> split <;> split <;> grind
  exact ⟨x,hx,bound,by intro gap h; grind⟩

/-! Reverse test. Lift the folded histogram symmetrically. In signed
bin indices the endpoint row is an equal mixture of integer translates
of the reflected row. Only the two unit steps are essential below. -/

def total {α : Type} (xs : List α) (f : α → K) : K :=
  xs.foldr (fun i s => f i + s) 0

def countK {α : Type} (xs : List α) : K := total xs (fun _ => 1)

variable {α : Type}

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem total_const (xs : List α) (c : K) :
    total xs (fun _ => c) = countK xs * c := by
  induction xs with
  | nil => simp [total, countK]; grind
  | cons a xs ih =>
    change c + total xs (fun _ => c) = (1 + countK xs) * c
    grind

theorem total_bound (xs : List α) (f : α → K) (z : K) (h : ∀ a ∈ xs, f a ≤ z) :
    total xs f ≤ countK xs * z := by
  induction xs with
  | nil => change (0:K) ≤ 0 * z; grind
  | cons a xs ih =>
    change f a + total xs f ≤ (1 + countK xs) * z
    have u := h a (by simp)
    have v := ih (fun b hb => h b (by simp [hb]))
    grind

theorem max_neighbor (xs : List α) (f : α → K) (z : K)
    (top : ∀ i ∈ xs, f i ≤ z)
    (balance : total xs f = countK xs * z) :
    ∀ i ∈ xs, f i = z := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    change f a + total xs f = (1 + countK xs) * z at balance
    have h := top a (by simp)
    have t : ∀ b ∈ xs, f b ≤ z := fun b hb => top b (by simp [hb])
    have h' := total_bound xs f z t
    intro i hi
    rcases List.mem_cons.mp hi with eq | rest
    · subst i; grind
    · exact ih t (by grind) i rest

theorem peak (f : α → K) (a : α) (xs : List α) :
    ∃ i, f a ≤ f i ∧ ∀ j ∈ xs, f j ≤ f i := by
  induction xs generalizing a with
  | nil => exact ⟨a,by grind,by simp⟩
  | cons x xs ih =>
    by_cases h : f x ≤ f a
    · obtain ⟨i,p,q⟩ := ih a
      exact ⟨i,p,by simp only [List.mem_cons]; grind⟩
    · obtain ⟨i,p,q⟩ := ih x
      exact ⟨i,by grind,by simp only [List.mem_cons]; grind⟩

theorem walk (f : Int → K) (moves : List Int)
    (left : (-1:Int) ∈ moves) (right : (1:Int) ∈ moves)
    (eqn : ∀ i, total moves (fun j => f (i+j)) = countK moves * f i)
    (a : Int) (mx : ∀ i, f i ≤ f a) :
    ∀ i, f i = f a := by
  have near : ∀ i, f i = f a → ∀ j ∈ moves, f (i+j) = f a := by
    intro i e
    exact max_neighbor moves (fun j => f (i+j)) (f a) (fun j _ => mx _) (by rw [eqn, e])
  have both : ∀ n : Nat, f (a+n) = f a ∧ f (a-n) = f a := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      constructor
      · rw [show a + (↑(n+1):Int) = a+n+1 from by omega]
        exact near _ ih.1 1 right
      · rw [show a - (↑(n+1):Int) = a-n+(-1) from by omega]
        exact near _ ih.2 (-1) left
  intro i
  by_cases h : a ≤ i
  · rw [show i = a + (↑(i-a).toNat:Int) from by omega]
    exact (both _).1
  · rw [show i = a - (↑(a-i).toNat:Int) from by omega]
    exact (both _).2

/-- 'modes' indexes reachable advances on enabled attempts, after
conditioning on one public tag. Each can be assigned a whole phase bin
in its two-bin input arc. The factor four includes the reflection copy. -/
theorem required (bins moves : List Int) (modes : List α)
    (f : Int → K) (w : α → K)
    (cover : ∀ i, ∃ j ∈ bins, f i = f j)
    (left : (-1:Int) ∈ moves) (right : (1:Int) ∈ moves)
    (balance : ∀ i, total moves (fun j => f (i+j)) = countK moves * f i)
    (mass : total bins f = total modes w)
    (service : 0 < total modes w)
    (arc : ∀ a ∈ modes, ∃ j, w a ≤ 4 * f j) :
    countK bins ≤ (4:K) * countK modes := by
  obtain ⟨a,_,hm⟩ := peak f 0 bins
  have top : ∀ j, f j ≤ f a := by
    intro j
    obtain ⟨i,hi,e⟩ := cover j
    rw [e]; exact hm i hi
  have flat := walk f moves left right balance a top
  have wt : ∀ m ∈ modes, w m ≤ 4 * f a := by
    intro m h
    obtain ⟨j,c⟩ := arc m h
    rw [flat j] at c; exact c
  have pos : 0 < f a := by
    apply Classical.byContradiction
    intro neg
    have t := total_bound modes w 0 (fun m h => by have := wt m h; grind)
    grind
  have uniform : total bins f = countK bins * f a := by
    calc
      _ = total bins (fun _ => f a) := congrArg (total bins) (funext flat)
      _ = _ := total_const _ _
  have b := total_bound modes w (4 * f a) wt
  apply Classical.byContradiction
  intro bad
  have gt : (4:K) * countK modes < countK bins := by grind
  have g := OrderedRing.mul_lt_mul_of_pos_right gt pos
  grind

/-! Attainment. Count all rotated detents inside a half-open circular
cut, including the wrap. Units are spacings, so the cut has integral
length k. Null endpoint ties are accounted for in the physical bridge. -/

def sample (n k i : Nat) : Nat := if i % n < k then 1 else 0

def sweep (n k d : Nat) : Nat → Nat
  | 0 => 0
  | l+1 => sample n k d + sweep n k (d+1) l

theorem slide (n k d l : Nat) :
    sweep n k (d+1) l + sample n k d = sweep n k d l + sample n k (d+l) := by
  induction l generalizing d with
  | zero => simp [sweep]
  | succ l ih =>
    have := ih (d+1)
    rw [show d+(l+1) = d+1+l by omega]
    simp only [sweep]
    omega

theorem arc0 (n k d l : Nat) (a : d+l ≤ n) (b : k ≤ d+l) :
    sweep n k d l = k - d := by
  induction l generalizing d with
  | zero => simp only [sweep]; omega
  | succ l ih =>
    have e := ih (d+1) (by omega) (by omega)
    rw [sweep]
    unfold sample
    rw [Nat.mod_eq_of_lt (show d < n by omega)]
    split <;> omega

theorem grid (n k d : Nat) (ok : k ≤ n) :
    sweep n k d n = k := by
  induction d with
  | zero =>
    have h := arc0 n k 0 n (by omega) (by omega)
    omega
  | succ d ih =>
    have h := slide n k d n
    have e : sample n k (d+n) = sample n k d := by simp [sample]
    omega

/-- The N physical choices give 2N virtual choices when the two inverse
directions of an unobserved, symmetric first position are integrated.
Indices i and 2N-1-i have opposite odd numerators modulo 4N. -/
theorem mirrors (n i : Nat) (hi : i < n) :
    n ≤ 2*n-1-i ∧ 2*n-1-i < 2*n ∧
    (2*i+1)+(2*(2*n-1-i)+1) = 4*n := by omega

theorem mirror_back (n j : Nat) (lo : n ≤ j) (hi : j < 2*n) :
    2*n-1-j < n ∧ 2*n-1-(2*n-1-j) = j := by omega

/-- Raw differences on the two probes after retaining the command.
A single band cannot touch both cuts. The proof only requires that the
first cut then has no hits or the last cut has all enabled hits. -/
theorem readable (a b x y g e : K)
    (law : a = 0 ∨ b = g)
    (low : 3*g ≤ 8*(x+e)) (high : 8*(y-e) ≤ 5*g) :
    3*g ≤ 8*((x-a)+e) ∨ 3*g ≤ 8*((b-y)+e) := by grind

/-- In units of 1/(2N) of a rail, the small translated interval has
length two on the unfolded circle. Moving its left endpoint off the
lattice does not remove its full unit subinterval. -/
theorem full_bin (x j : K) (lower : j ≤ x) (upper : x ≤ j+1) :
    x ≤ j+1 ∧ j+2 ≤ x+2 := by grind

/-- A robust version for arbitrary k. One whole cell in the small arc
costs at least half the corresponding mode mass. The endpoint law in
that folded cell costs at most cap. Each cumulative cut may err by gap. -/
theorem robust (modes : List α) (w : α → K) (cap gap : K)
    (cells : ∀ i ∈ modes, ∃ a b l h : K,
      w i ≤ 2*(b-a) ∧ h-l ≤ cap ∧ b ≤ h+gap ∧ l ≤ a+gap) :
    total modes w ≤ countK modes * (2*cap + 4*gap) := by
  apply total_bound
  intro i hi
  obtain ⟨a,b,l,h,x,y,t,u⟩ := cells i hi
  grind

end
end Supply

#print axioms Supply.one_band
#print axioms Supply.coverage
#print axioms Supply.from_arc
#print axioms Supply.equal_hits
#print axioms Supply.all_support
#print axioms Supply.walk
#print axioms Supply.required
#print axioms Supply.grid
#print axioms Supply.mirrors
#print axioms Supply.mirror_back
#print axioms Supply.readable
#print axioms Supply.full_bin
#print axioms Supply.robust
