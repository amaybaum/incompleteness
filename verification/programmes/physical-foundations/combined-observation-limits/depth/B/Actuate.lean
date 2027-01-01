import Std

/- A row is a truth preparation, a column an independent request.
   All four corners use the same world, sites, ticks and test protocol. -/
namespace Actuate

abbrev Four := Bool → Bool → Bool

def Even (d : Four) : Prop :=
  (d false false ^^ d false true) = (d true false ^^ d true true)

def add (a b : Four) : Four := fun i j => a i j ^^ b i j

theorem separate (data request : Bool → Bool) :
    Even (fun i j => data i ^^ request j) := by
  have law : ∀ a b c d : Bool,
      ((a ^^ c) ^^ (a ^^ d)) = ((b ^^ c) ^^ (b ^^ d)) := by decide +kernel
  exact law (data false) (data true) (request false) (request true)

theorem Even.addClosed {a b : Four} (ha : Even a) (hb : Even b) : Even (add a b) := by
  have law : ∀ p q r s t u v w : Bool,
      (p ^^ q) = (r ^^ s) → (t ^^ u) = (v ^^ w) →
      ((p ^^ t) ^^ (q ^^ u)) = ((r ^^ v) ^^ (s ^^ w)) := by decide +kernel
  exact law _ _ _ _ _ _ _ _ ha hb

section Wave
variable {I : Type}

def collect (c : I → Four) : List I → Four
  | [] => fun _ _ => false
  | i :: l => add (c i) (collect c l)

theorem collectEven (c : I → Four) (h : ∀ i, Even (c i)) (l : List I) :
    Even (collect c l) := by
  induction l with
  | nil => rfl
  | cons i l ih => exact (h i).addClosed ih

abbrev Phase (I : Type) := (I → Four) × (I → Four)
def valid (s : Phase I) : Prop := (∀ i, Even (s.1 i)) ∧ (∀ i, Even (s.2 i))

def run (links : I → List I) (s : Phase I) : Nat → Phase I
  | 0 => s
  | k+1 =>
    let old := run links s k
    (old.2, fun i => add (old.1 i) (collect old.2 (links i)))

theorem runEven (links : I → List I) (s : Phase I) (start : valid s) (t : Nat) :
    valid (run links s t) := by
  induction t with
  | zero => exact start
  | succ t ih =>
    exact ⟨ih.2, fun i => (ih.1 i).addClosed (collectEven _ ih.2 (links i))⟩

end Wave

/- Every successful act has some raw effect absent on every successful
   opposite act. Different successes can use different demonstrations. -/
def Served (want wins : Four) : Prop :=
  ∀ i j, wins i j = true → ∃ test : Four,
    Even test ∧ test i j = true ∧
    ∀ p q, wins p q = true → want i j ≠ want p q → test p q = false

theorem physical {J : Type} (raw : J → Four) (assign : J → Bool) (want wins : Four)
    (hr : ∀ e, Even (raw e))
    (active : ∀ i j, wins i j = true →
      ∃ e, assign e = want i j ∧ raw e i j = true)
    (quiet : ∀ i j, wins i j = true →
      ∀ e, assign e ≠ want i j → raw e i j = false) :
    Served want wins := by
  intro i j good
  obtain ⟨e,h,d⟩ := active i j good
  refine ⟨raw e,hr e,d,?_⟩
  intro p q ok diff
  exact quiet p q ok e (h.symm ▸ diff)

theorem activeWave {I J : Type} (links : I → List I) (s : Phase I) (start : valid s)
    (site : J → I) (time : J → Nat) (assign : J → Bool) (want wins : Four)
    (active : ∀ i j, wins i j = true →
      ∃ e, assign e = want i j ∧ (run links s (time e)).2 (site e) i j = true)
    (quiet : ∀ i j, wins i j = true →
      ∀ e, assign e ≠ want i j → (run links s (time e)).2 (site e) i j = false) :
    Served want wins := by
  exact physical (fun e => (run links s (time e)).2 (site e)) assign want wins
    (fun e => (runEven links s start (time e)).2 (site e)) active quiet

private theorem minority : ∀ a b c d : Bool,
    (a ^^ b) ≠ (c ^^ d) →
      (a ≠ b ∧ a ≠ c ∧ a ≠ d) ∨ (b ≠ a ∧ b ≠ c ∧ b ≠ d) ∨
      (c ≠ a ∧ c ≠ b ∧ c ≠ d) ∨ (d ≠ a ∧ d ≠ b ∧ d ≠ c) := by decide +kernel

theorem perfectEven {want wins : Four} (h : Served want wins)
    (allWin : ∀ i j, wins i j = true) : Even want := by
  unfold Even
  apply Decidable.byContradiction
  intro bad
  rcases minority (want false false) (want false true) (want true false) (want true true)
      bad with h0 | h1 | h2 | h3
  · obtain ⟨z,hz,p,n⟩ := h false false (allWin _ _)
    simp [Even,p,n _ _ (allWin _ _) h0.1,n _ _ (allWin _ _) h0.2.1,
      n _ _ (allWin _ _) h0.2.2] at hz
  · obtain ⟨z,hz,p,n⟩ := h false true (allWin _ _)
    simp [Even,p,n _ _ (allWin _ _) h1.1,n _ _ (allWin _ _) h1.2.1,
      n _ _ (allWin _ _) h1.2.2] at hz
  · obtain ⟨z,hz,p,n⟩ := h true false (allWin _ _)
    simp [Even,p,n _ _ (allWin _ _) h2.1,n _ _ (allWin _ _) h2.2.1,
      n _ _ (allWin _ _) h2.2.2] at hz
  · obtain ⟨z,hz,p,n⟩ := h true true (allWin _ _)
    simp [Even,p,n _ _ (allWin _ _) h3.1,n _ _ (allWin _ _) h3.2.1,
      n _ _ (allWin _ _) h3.2.2] at hz

theorem evenVote {want vote wins : Four} (h : Even vote)
    (agree : ∀ i j, wins i j = true → vote i j = want i j) : Served want wins := by
  intro i j good
  let mask : Four := fun _ _ => !(vote i j)
  have hm : Even mask := rfl
  refine ⟨add vote mask, h.addClosed hm, ?_, ?_⟩
  · have law : ∀ a : Bool, (a ^^ (!a)) = true := by decide +kernel
    exact law _
  · intro p q ok diff
    have unequal : vote i j ≠ vote p q := by
      rw [agree i j good, agree p q ok]
      exact diff
    have law : ∀ a b : Bool, a ≠ b → (b ^^ (!a)) = false := by decide +kernel
    exact law _ _ unequal

/- Exact for the abstract effect criterion. Physical availability of
   a particular Boolean contrast is an additional demand. -/
theorem perfectCriterion (want : Four) :
    Served want (fun _ _ => true) ↔ Even want :=
  ⟨fun h => perfectEven h (fun _ _ => rfl),
   fun h => evenVote h (fun _ _ _ => rfl)⟩

abbrev Triple := Bool × Bool × Bool

def corners (f : Triple → Bool) (u v : Triple) : Four :=
  fun i j =>
    if i then
      if j then f (u.1 ^^ v.1, u.2.1 ^^ v.2.1, u.2.2 ^^ v.2.2) else f u
    else
      if j then f v else f (false, false, false)

/- On raw affine launches, restricting to each input parallelogram
   preserves evenness. Perfect acts then split into unary terms. -/
theorem exclusiveAffine (f : Triple → Bool)
    (h : ∀ u v, Served (corners f u v) (fun _ _ => true)) (x y r : Bool) :
    f (x, y, r) =
      ((f (x, false, false) ^^ f (false, y, false)) ^^ f (false, false, r)) := by
  have law : ∀ a b c d e g : Bool, (a ^^ b) = (c ^^ d) →
      (a ^^ e) = (g ^^ b) → d = ((c ^^ g) ^^ e) := by decide +kernel
  have alg (u v : Triple) := perfectEven (h u v) (fun _ _ => rfl)
  have hx := alg (x, false, false) (false, y, r)
  have hy := alg (false, y, false) (false, false, r)
  cases x <;> cases y <;> cases r <;> exact law _ _ _ _ _ _ hx hy

def hits (w : Four) : Nat :=
  (w false false).toNat + (w false true).toNat + (w true false).toNat + (w true true).toNat

theorem allOfHits {w : Four} (h : ¬ hits w ≤ 3) : ∀ i j, w i j = true := by
  have law : ∀ a b c d : Bool, ¬ a.toNat + b.toNat + c.toNat + d.toNat ≤ 3 →
      a = true ∧ b = true ∧ c = true ∧ d = true := by decide +kernel
  obtain ⟨a,b,c,d⟩ := law (w false false) (w false true) (w true false) (w true true) h
  intro i j
  cases i <;> cases j <;> assumption

def mux (y : Bool) : Four := fun x r => if r then y else x

theorem bound {y : Bool} {w : Four} (h : Served (mux y) w) : hits w ≤ 3 := by
  apply Decidable.byContradiction
  intro bad
  have impossible := perfectEven h (allOfHits bad)
  cases y <;> simp [Even,mux] at impossible

def tally : List Four → Bool → Bool → Nat
  | [], _, _ => 0
  | w :: l, i, j => (w i j).toNat + tally l i j

def threshold (k : Nat) (l : List Four) : Four := fun i j => decide (k ≤ tally l i j)

theorem sumBound (l : List Four) (y : Bool) (acts : ∀ w ∈ l, Served (mux y) w) :
    tally l false false + tally l false true + tally l true false + tally l true true ≤
      3 * l.length := by
  induction l with
  | nil => decide
  | cons w l ih =>
    have first := bound (acts w (by simp))
    have tail := ih (fun v hv => acts v (by simp [hv]))
    unfold hits at first
    simp only [tally,List.length_cons]
    omega

theorem thresholdBound (l : List Four) (y : Bool) (acts : ∀ w ∈ l, Served (mux y) w)
    (k : Nat) (strict : 3 * l.length < 4 * k) :
    hits (threshold k l) ≤ 3 := by
  apply Decidable.byContradiction
  intro bad
  have allWin := allOfHits bad
  have a := allWin false false
  have b := allWin false true
  have c := allWin true false
  have d := allWin true true
  simp [threshold] at a b c d
  have total := sumBound l y acts
  omega

theorem bothRows (a b : List Four)
    (ha : ∀ w ∈ a, Served (mux false) w) (hb : ∀ w ∈ b, Served (mux true) w)
    (k : Nat) (ka : 3 * a.length < 4 * k) (kb : 3 * b.length < 4 * k) :
    hits (threshold k a) + hits (threshold k b) ≤ 6 :=
  Nat.add_le_add (thresholdBound _ _ ha _ ka) (thresholdBound _ _ hb _ kb)

def winMap (y : Bool) (vote : Four) : Four := fun i j => vote i j == mux y i j

def fourVotes (y : Bool) : List Four :=
  [winMap y (fun x _ => x), winMap y (fun x r => x ^^ r),
   winMap y (fun _ _ => y), winMap y (fun _ r => !(y ^^ r))]

theorem validVotes (y : Bool) : ∀ w ∈ fourVotes y, Served (mux y) w := by
  have act (z : Four) (hz : Even z) : Served (mux y) (winMap y z) :=
    evenVote hz (fun i j h => of_decide_eq_true (p := z i j = mux y i j) (by
      simpa [winMap] using h))
  intro w member
  simp only [fourVotes, List.mem_cons, List.not_mem_nil, or_false] at member
  rcases member with rfl | rfl | rfl | rfl <;> apply act <;> cases y <;> rfl

theorem exactThree : ∀ y x r : Bool, tally (fourVotes y) x r = 3 := by decide +kernel

end Actuate

#print axioms Actuate.separate
#print axioms Actuate.runEven
#print axioms Actuate.activeWave
#print axioms Actuate.perfectEven
#print axioms Actuate.perfectCriterion
#print axioms Actuate.exclusiveAffine
#print axioms Actuate.bound
#print axioms Actuate.thresholdBound
#print axioms Actuate.bothRows
#print axioms Actuate.validVotes
#print axioms Actuate.exactThree
