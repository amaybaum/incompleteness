import Std

/-!
# A clocked receiver for isolated coincidences

Times are nonnegative corrected ticks. Signal and partner pulse IDs are positions
in separate lists. Equal timestamps need not denote the same pulse.
-/

namespace L5

def edge (w p s : Nat) : Bool := decide (p ≤ s + w ∧ s ≤ p + w)

def touched (w : Nat) (ps : List Nat) (s : Nat) : Bool :=
  ps.any fun p => edge w p s

def degree (w : Nat) (xs : List Nat) (p : Nat) : Nat :=
  (xs.filter (edge w p)).length

def covered (w : Nat) (xs ps : List Nat) : Nat :=
  (xs.filter (touched w ps)).length

def unmatched (w : Nat) (xs ps : List Nat) : Nat :=
  xs.length - covered w xs ps

/-- Number of signals adjacent to p and to at least one pulse of ps. -/
def common (w : Nat) (xs : List Nat) (p : Nat) (ps : List Nat) : Nat :=
  (xs.filter fun s => edge w p s && touched w ps s).length

inductive Verdict where
  | unmatched | ambiguous | isolated
  deriving DecidableEq

/-- Compare the target partner with all other pulse IDs. -/
def contested (w : Nat) (xs : List Nat) (p : Nat) (others : List Nat) : Bool :=
  others.any fun q => common w xs p [q] != 0

def check (w : Nat) (xs : List Nat) (p : Nat) (others : List Nat) : Verdict :=
  if degree w xs p = 0 then .unmatched
  else if degree w xs p = 1 ∧ contested w xs p others = false then .isolated
  else .ambiguous

def inspect (w : Nat) (xs before : List Nat) : List Nat → List Verdict
  | [] => []
  | p :: ps => check w xs p (before ++ ps) :: inspect w xs (p :: before) ps

structure Stock where
  count : Nat
  readyAt : Nat
  deriving DecidableEq

inductive Effect where
  | quiet | closed | recovering | overflow | increment
  deriving DecidableEq

structure Contact where
  tick : Nat
  input : Verdict
  effect : Effect
  after : Stock
  deriving DecidableEq

structure Circuit where
  capacity : Nat
  spacing : Nat
  gate : Nat → Bool

/-- A validated edge drives the armed register. An overflowing edge
also consumes a service opportunity and starts recovery. -/
def actuate (c : Circuit) (r : Stock) (t : Nat) (v : Verdict) : Contact :=
  if v ≠ .isolated then ⟨t, v, .quiet, r⟩
  else if c.gate t = false then ⟨t, v, .closed, r⟩
  else if t < r.readyAt then ⟨t, v, .recovering, r⟩
  else if r.count < c.capacity then
    ⟨t, v, .increment, ⟨r.count + 1, t + c.spacing⟩⟩
  else ⟨t, v, .overflow, ⟨r.count, t + c.spacing⟩⟩

def drive (c : Circuit) (r : Stock) : List (Nat × Verdict) → List Contact
  | [] => []
  | (t, v) :: rest =>
      let a := actuate c r t v
      a :: drive c a.after rest

/-- The first counter is driven directly by signal pulses. -/
def singles (c : Circuit) (r : Stock) (xs : List Nat) : List Contact :=
  drive c r (xs.map fun t => (t, .isolated))

def slots (t : Nat) : List Verdict → List (Nat × Verdict)
  | [] => []
  | v :: vs => (t, v) :: slots (t+1) vs

/-- Fixed service slots start at t after collection and validation.
Only the aggregate number of unmatched signals is exposed from that arm. -/
def response (w : Nat) (c : Circuit) (r : Stock) (t : Nat) (xs ps : List Nat) :
    Nat × List Contact :=
  (unmatched w xs ps, drive c r (slots t (inspect w xs [] ps)))

private theorem one (w : Nat) (xs : List Nat) (p : Nat) :
    covered w xs [p] = degree w xs p := by
  have h : touched w [p] = edge w p := by funext s; simp [touched]
  simp [covered, degree, h]

private theorem two (w : Nat) (xs : List Nat) (p q : Nat) :
    common w xs p [q] = common w xs q [p] := by
  simp [common, touched, Bool.and_comm]

private theorem self (w : Nat) (xs : List Nat) (p : Nat) :
    common w xs p [p] = degree w xs p := by
  simp [common, touched, degree]

theorem balance (w : Nat) (xs : List Nat) (p : Nat) (ps : List Nat) :
    covered w xs (p :: ps) + common w xs p ps =
      degree w xs p + covered w xs ps := by
  have hc (s : Nat) : touched w (p :: ps) s = (edge w p s || touched w ps s) := by
    simp [touched]
  induction xs with
  | nil => rfl
  | cons s xs ih =>
      unfold covered common degree at *
      cases hp : edge w p s <;> cases ht : touched w ps s <;>
        simp only [List.filter_cons, hc, hp, ht] <;> simp <;> omega

/-- An interval covering the first pulse and any later pulse
covers the immediate successor. -/
theorem adjacent (w : Nat) (xs : List Nat) (p q : Nat) (ps : List Nat)
    (hp : p ≤ q) (hq : ∀ r ∈ ps, q ≤ r) :
    common w xs p (q :: ps) = common w xs p [q] := by
  apply congrArg (fun f : Nat → Bool => (xs.filter f).length)
  funext s
  have ext (a b : Bool) : a = b ↔ (a = true ↔ b = true) := by
    cases a <;> cases b <;> decide
  rw [ext]
  simp only [Bool.and_eq_true, touched, List.any_eq_true]
  constructor
  · rintro ⟨hs, r, hr, hrs⟩
    refine ⟨hs, q, by simp, ?_⟩
    have hqr : q ≤ r := by
      rcases List.mem_cons.mp hr with e | e
      · exact Nat.le_of_eq e.symm
      · exact hq r e
    simp only [edge, decide_eq_true_eq] at hs hrs ⊢
    omega
  · rintro ⟨hs, r, hr, hrs⟩
    have e : r = q := by simpa using hr
    exact ⟨hs, r, by simp [e], hrs⟩

variable {w : Nat} {x y menu : List Nat}

private theorem recover (n : x.length = y.length) {ps : List Nat}
    (h : unmatched w x ps = unmatched w y ps) :
    covered w x ps = covered w y ps := by
  have hx : covered w x ps ≤ x.length := List.length_filter_le _ _
  have hy : covered w y ps ≤ y.length := List.length_filter_le _ _
  unfold unmatched at h
  omega

/-- The short tests require only aggregate unmatched-signal counters.
The two-pulse test can omit repetitions of the same corrected time. -/
theorem extract (n : x.length = y.length)
    (a : ∀ p ∈ menu, unmatched w x [p] = unmatched w y [p])
    (b : ∀ p ∈ menu, ∀ q ∈ menu, p < q →
      unmatched w x [p,q] = unmatched w y [p,q]) :
    (∀ p ∈ menu, degree w x p = degree w y p) ∧
    (∀ p ∈ menu, ∀ q ∈ menu, common w x p [q] = common w y p [q]) := by
  have d (p) (hp : p ∈ menu) : degree w x p = degree w y p := by
    simpa only [one] using recover n (a p hp)
  have o (p) (hp : p ∈ menu) (q) (hq : q ∈ menu) (lt : p < q) :
      common w x p [q] = common w y p [q] := by
    have h := recover n (b p hp q hq lt)
    have dx := balance w x p [q]
    have dy := balance w y p [q]
    rw [h, d p hp, recover n (a q hq)] at dx
    omega
  refine ⟨d, ?_⟩
  intro p hp q hq
  rcases Nat.lt_trichotomy p q with l | e | g
  · exact o p hp q hq l
  · rw [e, self, self, d q hq]
  · rw [two, two w y, o q hq p hp g]

private theorem coverage
    (d : ∀ p ∈ menu, degree w x p = degree w y p)
    (o : ∀ p ∈ menu, ∀ q ∈ menu, common w x p [q] = common w y p [q])
    (ps : List Nat) (ok : ∀ p ∈ ps, p ∈ menu) (sorted : ps.Pairwise (· ≤ ·)) :
    covered w x ps = covered w y ps := by
  induction ps with
  | nil =>
    have h : touched w [] = fun _ => false := rfl
    have z (xs : List Nat) : (xs.filter fun _ => false) = [] := by
      induction xs with
      | nil => rfl
      | cons a xs ih => simp [ih]
    simp [covered, h, z]
  | cons p ps ih =>
    obtain ⟨prior,mono⟩ := List.pairwise_cons.mp sorted
    have hp := ok p (by simp)
    have hs := ih (fun q hq => ok q (by simp [hq])) mono
    cases ps with
    | nil => rw [one, one, d p hp]
    | cons q qs =>
      have hq := ok q (by simp)
      have h := prior q (by simp)
      have k := (List.pairwise_cons.mp mono).1
      have hx := balance w x p (q :: qs)
      have hy := balance w y p (q :: qs)
      rw [adjacent w x p q qs h k, o p hp q hq, d p hp, hs] at hx
      rw [adjacent w y p q qs h k] at hy
      omega

private theorem compareIDs
    (d : ∀ p ∈ menu, degree w x p = degree w y p)
    (o : ∀ p ∈ menu, ∀ q ∈ menu, common w x p [q] = common w y p [q])
    (ps before : List Nat) (ok : ∀ p ∈ ps, p ∈ menu)
    (past : ∀ p ∈ before, p ∈ menu) :
    inspect w x before ps = inspect w y before ps := by
  have h (p) (hp : p ∈ menu) (l : List Nat) (al : ∀ q ∈ l, q ∈ menu) :
      contested w x p l = contested w y p l := by
    unfold contested
    induction l with
    | nil => rfl
    | cons q qs ih =>
      rw [List.any_cons, List.any_cons, o p hp q (al q (by simp)),
        ih (fun r hr => al r (by simp [hr]))]
  induction ps generalizing before with
  | nil => rfl
  | cons p ps ih =>
    have hp := ok p (by simp)
    have tail (q) (hq : q ∈ ps) := ok q (by simp [hq])
    have h₁ (q) (hq : q ∈ before ++ ps) : q ∈ menu :=
      (List.mem_append.mp hq).elim (past q) (tail q)
    have h₂ (q) (hq : q ∈ p :: before) : q ∈ menu := by
      rcases List.mem_cons.mp hq with rfl | e
      · exact hp
      · exact past q e
    simp only [inspect, check, d p hp, h p hp _ h₁, ih _ tail h₂]

/-- Equality on a whole train, for every common service clock, gate,
capacity, recovery interval and starting counter stock. -/
theorem shortTests (n : x.length = y.length)
    (a : ∀ p ∈ menu, unmatched w x [p] = unmatched w y [p])
    (b : ∀ p ∈ menu, ∀ q ∈ menu, p < q →
      unmatched w x [p,q] = unmatched w y [p,q])
    (ps : List Nat) (ok : ∀ p ∈ ps, p ∈ menu) (sorted : ps.Pairwise (· ≤ ·))
    (c : Circuit) (r : Stock) (t : Nat) :
    response w c r t x ps = response w c r t y ps := by
  obtain ⟨d,o⟩ := extract n a b
  unfold response unmatched
  rw [coverage d o ps ok sorted, compareIDs d o ps [] ok (by simp), n]

/- A sharp family on a complete finite clock menu. -/
def early (w : Nat) := [0, 2*w+1]
def late (w : Nat) := [1, 2*w+2]

private theorem twoSignal (w p a b : Nat) :
    degree w [a,b] p = 1 ↔ ¬ (edge w p a = true ↔ edge w p b = true) := by
  cases ha : edge w p a <;> cases hb : edge w p b <;> simp [degree, ha, hb]

theorem unitDegree (hw : 1 ≤ w) (p : Nat) (hp : p ≤ 3*w+1) :
    degree w (early w) p = 1 ∧ degree w (late w) p = 1 := by
  simp only [early, late, twoSignal, edge, decide_eq_true_eq]
  omega

theorem singleTest (hw : 1 ≤ w) (p : Nat) (hp : p ≤ 3*w+1)
    (c : Circuit) (r : Stock) (t : Nat) :
    response w c r t (early w) [p] = response w c r t (late w) [p] := by
  obtain ⟨a,b⟩ := unitDegree hw p hp
  simp [response, unmatched, one, a, b, inspect, check, contested]
  rfl

def counter : Circuit := ⟨2, 1, fun _ => true⟩
def clear : Stock := ⟨0, 0⟩

def readout (l : List Contact) := l.map fun e => (e.effect, e.after.count)

private theorem spaced (a b : Nat) (h : a + 1 ≤ b) :
    readout (singles counter clear [a,b]) = [(.increment, 1), (.increment, 2)] := by
  simp [readout, singles, drive, actuate, counter, clear, Nat.not_lt.mpr h]

theorem sameDisplay (w : Nat) :
    readout (singles counter clear (early w)) = [(.increment, 1), (.increment, 2)] ∧
    readout (singles counter clear (late w)) = [(.increment, 1), (.increment, 2)] := by
  exact ⟨spaced 0 (2*w+1) (by omega), spaced 1 (2*w+2) (by omega)⟩

/-- A single prewired train and the same two service slots distinguish
the two starts by register action, without exposing raw timestamps. -/
theorem pairTest (hw : 1 ≤ w) (t : Nat) :
    let a := response w counter clear t (early w) [w,w+1]
    let b := response w counter clear t (late w) [w,w+1]
    readout a.2 = [(.increment, 1), (.increment, 2)] ∧
    readout b.2 = [(.quiet, 0), (.quiet, 0)] ∧
    b.2.map Contact.input = [.ambiguous, .ambiguous] := by
  have xp : edge w w (2*w+1) = false := by simp [edge] <;> omega
  have xq : edge w (w+1) 0 = false := by simp [edge] <;> omega
  have yp : edge w w 1 = true := by simp [edge] <;> omega
  have yq : edge w (w+1) 1 = true := by simp [edge] <;> omega
  have yr : edge w w (2*w+2) = false := by simp [edge] <;> omega
  have hx : common w (early w) w [w+1] = 0 := by simp [common, touched, early, xp, xq]
  have hy : common w (late w) w [w+1] = 1 := by simp [common, touched, late, yp, yq, yr]
  have hx' := (two w (early w) (w+1) w).trans hx
  have hy' := (two w (late w) (w+1) w).trans hy
  obtain ⟨a,b⟩ := unitDegree hw w (by omega)
  obtain ⟨c,d⟩ := unitDegree hw (w+1) (by omega)
  simp [response, readout, inspect, check, contested, a, b, c, d, hx, hy, hx', hy',
    slots, drive, actuate, counter, clear]

/-- A single extra arrival time defeats the one-pulse equivalence. -/
theorem laterTest (w t : Nat) :
    let a := response w counter clear t (early w) [3*w+2]
    let b := response w counter clear t (late w) [3*w+2]
    readout a.2 = [(.quiet, 0)] ∧ readout b.2 = [(.increment, 1)] := by
  have h₀ : edge w (3*w+2) 0 = false := by simp [edge] <;> omega
  have h₁ : edge w (3*w+2) 1 = false := by simp [edge] <;> omega
  have hx : edge w (3*w+2) (2*w+1) = false := by simp [edge] <;> omega
  have hy : edge w (3*w+2) (2*w+2) = true := by simp [edge] <;> omega
  simp [response, readout, inspect, check, contested, degree, early, late,
    h₀, h₁, hx, hy, slots, drive, actuate, counter, clear]

#print axioms balance
#print axioms adjacent
#print axioms extract
#print axioms shortTests
#print axioms unitDegree
#print axioms singleTest
#print axioms sameDisplay
#print axioms pairTest
#print axioms laterTest

end L5
