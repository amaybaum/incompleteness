import Std

/-! A deterministic line with arbitrary local controllers. Fixing a laboratory fixes
all initial data except the two inputs. A read samples a possible action at one
position and tick. External assay of the first action is part of the experiment. -/
namespace MovingFront

abbrev Line (S : Type) := Int → S
abbrev Stream := Nat → Option Bool
abbrev Table := Bool → Bool → Nat

structure Lab (S : Type) where
  ground : Line S
  loadLeft : Bool → S
  loadRight : Bool → S
  step : Nat → Int → (Int → Option S) → S
  read : Nat → Int → S → Option Bool

variable {S : Type}

/-- The controller sees only cells within integer radius c. -/
def neighborhood (c i : Int) (g : Line S) : Int → Option S := fun j =>
  if i-c ≤ j ∧ j ≤ i+c then some (g j) else none

def run (w : Lab S) (c : Int) (g : Line S) : Nat → Line S
  | 0 => g
  | t + 1 => fun i => w.step t i (neighborhood c i (run w c g t))

theorem cone (w : Lab S) (c : Int) (g h : Line S) (t : Nat) (i : Int)
    (agree : ∀ j : Int, i - c*t ≤ j → j ≤ i + c*t → g j = h j) :
    run w c g t i = run w c h t i := by
  induction t generalizing i with
  | zero => exact agree i (by simp) (by simp)
  | succ t ih =>
    simp only [Int.natCast_succ, Int.mul_add, Int.mul_one] at agree
    apply congrArg (w.step t i)
    funext j
    unfold neighborhood
    split
    · apply congrArg some
      apply ih
      exact fun k lo hi => agree k (by omega) (by omega)
    · rfl

def seed (w : Lab S) (d : Int) (x y : Bool) : Line S := fun i =>
  if i = -d then w.loadLeft x else if i = d then w.loadRight y else w.ground i

def frontL (w : Lab S) (d c v : Int) (x y : Bool) : Stream := fun t =>
  w.read t (-d - v*t) (run w c (seed w d x y) t (-d - v*t))

def frontR (w : Lab S) (d c v : Int) (x y : Bool) : Stream := fun t =>
  w.read t (d + v*t) (run w c (seed w d x y) t (d + v*t))

theorem beforeLeft (w : Lab S) {d c v : Int} {t : Nat}
    (early : (c-v)*t < 2*d) (x y : Bool) :
    frontL w d c v x y t = frontL w d c v x false t := by
  rw [Int.sub_mul] at early
  apply congrArg (w.read t (-d - v*t))
  apply cone
  intro j lo hi
  have ne : j ≠ d := by omega
  simp [seed, ne]

theorem beforeRight (w : Lab S) {d c v : Int} {t : Nat}
    (early : (c-v)*t < 2*d) (x y : Bool) :
    frontR w d c v x y t = frontR w d c v false y t := by
  rw [Int.sub_mul] at early
  apply congrArg (w.read t (d + v*t))
  apply cone
  intro j lo hi
  have ne : j ≠ -d := by omega
  simp [seed, ne]

abbrev left (w : Lab S) (d : Int) := frontL w d 1 1
abbrev right (w : Lab S) (d : Int) := frontR w d 1 1

theorem leftIsolation (w : Lab S) {d : Int} (hd : 0 < d) (x y : Bool) :
    left w d x y = left w d x false := by
  funext t
  exact beforeLeft w (by omega) x y

theorem rightIsolation (w : Lab S) {d : Int} (hd : 0 < d) (x y : Bool) :
    right w d x y = right w d false y := by
  funext t
  exact beforeRight w (by omega) x y

/-- A first write stays fixed. Tick zero is included. -/
def byTick (s : Stream) : Nat → Option Bool
  | 0 => s 0
  | n+1 => match byTick s n with
    | some b => some b
    | none => s (n+1)

theorem prefixAgreement (s r : Stream) (n : Nat) (h : ∀ k ≤ n, s k = r k) :
    byTick s n = byTick r n := by
  induction n with
  | zero => exact h 0 (by omega)
  | succ n ih =>
    simp only [byTick, ih (fun k hk => h k (by omega)), h (n+1) (by omega)]

theorem persists (s : Stream) (n k : Nat) (b : Bool)
    (h : byTick s n = some b) : byTick s (n+k) = some b := by
  induction k with
  | zero => exact h
  | succ k ih => simp [byTick, ih]

theorem unique (s : Stream) {a b : Bool} (ha : ∃ n, byTick s n = some a)
    (hb : ∃ m, byTick s m = some b) : a = b := by
  obtain ⟨n, hn⟩ := ha
  obtain ⟨m, hm⟩ := hb
  have h := persists s n m a hn
  rw [Nat.add_comm, persists s m n b hm] at h
  exact (Option.some.inj h).symm

/-- A mathematical score for unlimited waiting, without a silence detector. -/
noncomputable def finish (s : Stream) : Option Bool := by
  classical
  exact if h : ∃ b, ∃ n, byTick s n = some b then some h.choose else none

theorem finishSome (s : Stream) (b : Bool) :
    finish s = some b ↔ ∃ n, byTick s n = some b := by
  unfold finish
  split
  · rename_i h
    constructor
    · intro hEq
      have h' : h.choose = b := Option.some.inj hEq
      rw [← h']
      exact h.choose_spec
    · intro hb
      exact congrArg some (unique s h.choose_spec hb)
  · rename_i h
    constructor
    · simp
    · exact fun hb => False.elim (h ⟨b, hb⟩)

theorem finishNone (s : Stream) :
    finish s = none ↔ ∀ n, byTick s n = none := by
  constructor
  · intro h n
    cases hn : byTick s n with
    | none => rfl
    | some b =>
      have ok := (finishSome s b).mpr ⟨n, hn⟩
      rw [h] at ok
      contradiction
  · intro h
    cases hf : finish s with
    | none => rfl
    | some b =>
      obtain ⟨n, hn⟩ := (finishSome s b).mp hf
      rw [h n] at hn
      contradiction

/-- Each missing action counts as a failed trial. -/
def missed (x y : Bool) (a b : Option Bool) : Nat :=
  match a, b with
  | some p, some q => if (p ^^ q) = (x && y) then 0 else 1
  | _, _ => 1

def cost (w loss : Table) : Nat :=
  w false false * loss false false + w false true * loss false true +
  w true false * loss true false + w true true * loss true true

def least (w : Table) : Nat :=
  min (min (w false false) (w false true)) (min (w true false) (w true true))

def localLoss (a b : Bool → Option Bool) : Table := fun x y => missed x y (a x) (b y)

def errors (w : Lab S) (d : Int) (f g : Stream → Option Bool) : Table :=
  fun x y => missed x y (f (left w d x y)) (g (right w d x y))

theorem factor (w : Lab S) {d : Int} (hd : 0 < d) (f g : Stream → Option Bool) :
    errors w d f g = localLoss (fun x => f (left w d x false))
      (fun y => g (right w d false y)) := by
  funext x y
  unfold errors localLoss
  rw [leftIsolation w hd x y, rightIsolation w hd x y]

theorem cannotWinAll (a₀ a₁ b₀ b₁ : Option Bool) :
    missed false false a₀ b₀ = 1 ∨ missed false true a₀ b₁ = 1 ∨
    missed true false a₁ b₀ = 1 ∨ missed true true a₁ b₁ = 1 := by
  cases a₀ with
  | none => exact Or.inl rfl
  | some a =>
    cases a₁ with
    | none => exact Or.inr (Or.inr (Or.inl rfl))
    | some b =>
      cases b₀ with
      | none => exact Or.inl rfl
      | some c =>
        cases b₁ with
        | none => exact Or.inr (Or.inl rfl)
        | some d => cases a <;> cases b <;> cases c <;> cases d <;> decide

def admitted (a b : Option Bool) : Nat :=
  match a, b with
  | some _, some _ => 1
  | _, _ => 0

/-- Local abstention cannot select three perfect settings. -/
theorem perfectYield (a₀ a₁ b₀ b₁ : Option Bool)
    (ff : admitted a₀ b₀ = 1 → missed false false a₀ b₀ = 0)
    (ft : admitted a₀ b₁ = 1 → missed false true a₀ b₁ = 0)
    (tf : admitted a₁ b₀ = 1 → missed true false a₁ b₀ = 0)
    (tt : admitted a₁ b₁ = 1 → missed true true a₁ b₁ = 0) :
    admitted a₀ b₀ + admitted a₀ b₁ + admitted a₁ b₀ + admitted a₁ b₁ ≤ 2 := by
  have fail := cannotWinAll a₀ a₁ b₀ b₁
  cases a₀ <;> cases a₁ <;> cases b₀ <;> cases b₁ <;>
    simp [admitted] at ff ft tf tt ⊢ <;> omega

theorem localBound (a b : Bool → Option Bool) (w : Table) :
    least w ≤ cost w (localLoss a b) := by
  unfold cost least localLoss
  rcases cannotWinAll (a false) (a true) (b false) (b true) with h | h | h | h <;>
    rw [h, Nat.mul_one] <;> omega

/-- Arbitrary speeds and a common cutoff before either cross signal can arrive. -/
theorem beforeCrossing (w : Lab S) {d c v : Int} (hv : v ≤ c)
    {n : Nat} (early : (c-v)*n < 2*d) (weights : Table) :
    least weights ≤ cost weights (fun x y =>
      missed x y (byTick (frontL w d c v x y) n) (byTick (frontR w d c v x y) n)) := by
  have till (t : Nat) (ht : t ≤ n) : (c-v)*t < 2*d :=
    Int.lt_of_le_of_lt (Int.mul_le_mul_of_nonneg_left (by omega) (by omega)) early
  have hl (x y : Bool) : byTick (frontL w d c v x y) n = byTick (frontL w d c v x false) n :=
    prefixAgreement _ _ n (fun t ht => beforeLeft w (till t ht) x y)
  have hr (x y : Bool) : byTick (frontR w d c v x y) n = byTick (frontR w d c v false y) n :=
    prefixAgreement _ _ n (fun t ht => beforeRight w (till t ht) x y)
  simp only [hl, hr]
  exact localBound (fun x => byTick (frontL w d c v x false) n)
    (fun y => byTick (frontR w d c v false y) n) weights

theorem bound (w : Lab S) {d : Int} (hd : 0 < d)
    (f g : Stream → Option Bool) (weights : Table) :
    least weights ≤ cost weights (errors w d f g) := by
  rw [factor w hd]
  exact localBound _ _ _

def unit : Table := fun _ _ => 1

theorem unlimited (w : Lab S) {d : Int} (hd : 0 < d) :
    1 ≤ cost unit (errors w d finish finish) :=
  bound w hd _ _ unit

theorem cutoff (w : Lab S) {d : Int} (hd : 0 < d) (n : Nat) :
    1 ≤ cost unit (errors w d (fun s => byTick s n) (fun s => byTick s n)) :=
  bound w hd _ _ unit

/-- Each laboratory is one value of the background data. A table gives the
counts for that value under each setting, with no assumed independence. -/
theorem mixture {d : Int} (hd : 0 < d) (rows : List (Lab S × Table)) :
    (rows.map (fun r => least r.2)).sum ≤
      (rows.map (fun r => cost r.2 (errors r.1 d finish finish))).sum := by
  induction rows with
  | nil => exact Nat.le_refl _
  | cons r rs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (bound r.1 hd _ _ r.2) ih

/-! Exact equality. A pair of finite gates acts immediately on tagged inputs.
External assay can retain its own copy of the input regardless of the gate. -/

abbrev Tag := Option (Bool × Bool)

def gates (a b : Bool → Bool) : Lab Tag where
  ground := fun _ => none
  loadLeft := fun x => some (false, x)
  loadRight := fun y => some (true, y)
  step := fun _ _ _ => none
  read := fun _ _ s => match s with
    | none => none
    | some (false, x) => some (a x)
    | some (true, y) => some (b y)

theorem launch (a b : Bool → Bool) {d : Int} (hd : 0 < d)
    (f : Stream → Option Bool)
    (hf : ∀ (s : Stream) (z : Bool), s 0 = some z → f s = some z) :
    errors (gates a b) d f f =
      localLoss (fun x => some (a x)) (fun y => some (b y)) := by
  have ne : d ≠ -d := by omega
  funext x y
  have hl : left (gates a b) d x y 0 = some (a x) := by
    simp [left, frontL, run, seed, gates]
  have hr : right (gates a b) d x y 0 = some (b y) := by
    simp [right, frontR, run, seed, gates, ne]
  unfold errors localLoss
  rw [hf _ _ hl, hf _ _ hr]

def flipped (u v x y : Bool) : Bool :=
  (x && y) ^^ ((x == u) && (y == v))

def rowGate (u v x : Bool) : Bool := flipped u v x false ^^ flipped u v false false
def colGate (u v y : Bool) : Bool := flipped u v false y

theorem exactlyOne (u v x y : Bool) :
    missed x y (some (rowGate u v x)) (some (colGate u v y)) =
      if x = u ∧ y = v then 1 else 0 := by
  cases u <;> cases v <;> cases x <;> cases y <;> decide

theorem leastAt (w : Table) : ∃ u v, least w = w u v := by
  by_cases a : least w = w false false
  · exact ⟨false, false, a⟩
  by_cases b : least w = w false true
  · exact ⟨false, true, b⟩
  by_cases c : least w = w true false
  · exact ⟨true, false, c⟩
  exact ⟨true, true, by unfold least at *; omega⟩

theorem sharp {d : Int} (hd : 0 < d) (w : Table)
    (f : Stream → Option Bool)
    (hf : ∀ (s : Stream) (z : Bool), s 0 = some z → f s = some z) :
    ∃ lab : Lab Tag, cost w (errors lab d f f) = least w := by
  obtain ⟨u, v, h⟩ := leastAt w
  refine ⟨gates (rowGate u v) (colGate u v), ?_⟩
  rw [launch _ _ hd f hf, h]
  cases u <;> cases v <;> simp [cost, localLoss, exactlyOne]

theorem sharpUnlimited {d : Int} (hd : 0 < d) (w : Table) :
    ∃ lab : Lab Tag, cost w (errors lab d finish finish) = least w :=
  sharp hd w finish (fun s z h => (finishSome s z).mpr ⟨0, h⟩)

theorem sharpCutoff {d : Int} (hd : 0 < d) (w : Table) (n : Nat) :
    ∃ lab : Lab Tag, cost w (errors lab d (fun s => byTick s n)
      (fun s => byTick s n)) = least w :=
  sharp hd w _ (fun s z h => by simpa only [Nat.zero_add] using persists s 0 n z h)

/-- If both launches can select a gate pair from the same finite index,
one pair per label attains the sum of the individual minima. -/
theorem mixtureSharp {d : Int} (hd : 0 < d) (weights : List Table) :
    ∃ rows : List (Lab Tag × Table), rows.map Prod.snd = weights ∧
      (rows.map (fun r => cost r.2 (errors r.1 d finish finish))).sum =
        (weights.map least).sum := by
  induction weights with
  | nil => exact ⟨[], rfl, rfl⟩
  | cons w ws ih =>
    obtain ⟨rows, same, optimal⟩ := ih
    obtain ⟨lab, attains⟩ := sharpUnlimited hd w
    refine ⟨(lab, w) :: rows, ?_, ?_⟩
    · simp [same]
    · simp [attains, optimal]

/-! A changed propagation speed. Copy the released bit to the right along a
line of relays. For i ≥ start the relay reads from max start (i - c), a site
between i - c and i. No output decisions are taken away from the front. -/
def wave (start c : Int) (x : Bool) : Nat → Line (Option Bool)
  | 0 => fun i => if i = start then some x else none
  | n+1 => fun i =>
      if i < start then none else wave start c x n (max start (i-c))

theorem relayRange (start c i : Int) (hc : 0 ≤ c) (hi : start ≤ i) :
    i-c ≤ max start (i-c) ∧ max start (i-c) ≤ i := by omega

theorem propagated (start c : Int) (hc : 0 ≤ c) (x : Bool) (t : Nat) (i : Int) :
    wave start c x t i =
    if start ≤ i ∧ i ≤ start + c * t then some x else none := by
  induction t generalizing i with
  | zero =>
    simp only [wave, Int.natCast_zero, Int.mul_zero, Int.add_zero]
    split <;> split <;> first | rfl | omega
  | succ t ih =>
    simp only [wave, ih, Int.natCast_succ, Int.mul_add, Int.mul_one]
    have nn : 0 ≤ c * (t : Int) := Int.mul_nonneg hc (by omega)
    split <;> split <;> first | rfl | omega | split <;> first | rfl | omega

def forward (d c v : Int) (x y : Bool) : Stream := fun t =>
  (wave (-d) c x t (d + v * t)).map (fun z => z && y)

theorem threshold {d c v : Int} (hd : 0 < d) (hc : 0 ≤ c) (hv : 0 ≤ v)
    (x y : Bool) (t : Nat) :
    forward d c v x y t =
      if 2*d ≤ (c-v) * t then some (x && y) else none := by
  unfold forward
  rw [propagated _ _ hc, Int.sub_mul]
  have nn : 0 ≤ v * (t : Int) := Int.mul_nonneg hv (by omega)
  split <;> split <;> first | rfl | omega

theorem consistentBy (s : Stream) (b : Bool) (h : ∀ n, s n = none ∨ s n = some b)
    (n : Nat) : byTick s n = none ∨ byTick s n = some b := by
  induction n with
  | zero => exact h 0
  | succ n ih =>
    rw [byTick]
    rcases ih with hn | hn <;> rw [hn]
    · exact h _
    · exact Or.inr rfl

theorem arrivesBy {d c v : Int} (hd : 0 < d) (hc : 0 ≤ c) (hv : 0 ≤ v)
    (x y : Bool) (t : Nat) (crossed : 2*d ≤ (c-v) * t) :
    byTick (forward d c v x y) t = some (x && y) := by
  have uniform : ∀ n, forward d c v x y n = none ∨ forward d c v x y n = some (x && y) := by
    intro n
    rw [threshold hd hc hv]
    split <;> simp
  have now : forward d c v x y t = some (x && y) := by
    rw [threshold hd hc hv, if_pos crossed]
  cases t with
  | zero => exact now
  | succ t =>
    rcases consistentBy _ _ uniform t with h | h <;> simp [byTick, h, now]

/-- A laboratory for the bypass. Its first field copies X to the right.
Its second field carries Y on the right test pulse. -/
abbrev Signals := Option Bool × Option Bool

def relay (d c v : Int) : Lab Signals where
  ground := fun _ => (none, none)
  loadLeft := fun x => (some x, none)
  loadRight := fun y => (none, some y)
  step := fun _ i h =>
    (if i < -d then none else (h (max (-d) (i-c))).bind Prod.fst,
      (h (i-v)).bind Prod.snd)
  read := fun _ i sig =>
    if i < 0 then some false else sig.2.bind (fun y => sig.1.map (fun x => x && y))

theorem firstField {d c v : Int} (hc : 0 ≤ c) (x y : Bool) (t : Nat) (i : Int) :
    (run (relay d c v) c (seed (relay d c v) d x y) t i).1 = wave (-d) c x t i := by
  induction t generalizing i with
  | zero =>
    simp only [run, seed, wave]
    split
    · rfl
    · split <;> rfl
  | succ t ih =>
    let g := run (relay d c v) c (seed (relay d c v) d x y) t
    let j := max (-d) (i-c)
    change (if i < -d then none else (neighborhood c i g j).bind Prod.fst) =
      (if i < -d then none else wave (-d) c x t j)
    split
    · rfl
    · rename_i hi
      have hj : i-c ≤ j ∧ j ≤ i+c := by
        have hj' := relayRange (-d) c i hc (by omega)
        unfold j
        omega
      rw [neighborhood, if_pos hj]
      exact ih j

theorem secondField {d c v : Int} (hd : 0 < d) (hv : 0 ≤ v) (hvc : v ≤ c)
    (x y : Bool) (t : Nat) :
    (run (relay d c v) c (seed (relay d c v) d x y) t (d + v*t)).2 = some y := by
  induction t with
  | zero =>
    have ne : d ≠ -d := by omega
    simp [run, seed, relay, ne]
  | succ t ih =>
    let g := run (relay d c v) c (seed (relay d c v) d x y) t
    let i := d + v * ((t+1 : Nat) : Int)
    change (neighborhood c i g (i-v)).bind Prod.snd = some y
    have h : i-c ≤ i-v ∧ i-v ≤ i+c := by omega
    have prev : i-v = d + v*(t : Int) := by
      unfold i
      rw [Int.natCast_succ, Int.mul_add, Int.mul_one]
      omega
    rw [neighborhood, if_pos h, prev]
    exact ih

theorem relayReads {d c v : Int} (hd : 0 < d) (hv : 0 ≤ v) (hvc : v ≤ c) (x y : Bool) :
    frontR (relay d c v) d c v x y = forward d c v x y := by
  funext t
  have ne : ¬ d + v*(t : Int) < 0 := by
    have nn : 0 ≤ v * (t : Int) := Int.mul_nonneg hv (by omega)
    omega
  let sig := run (relay d c v) c (seed (relay d c v) d x y) t (d + v*t)
  change (if d + v*t < 0 then some false else
    sig.2.bind (fun y => sig.1.map (fun x => x && y))) = _
  unfold sig
  rw [if_neg ne, firstField (by omega), secondField hd hv hvc]
  rfl

/-- Both policies refer to the same laboratory and the same front positions.
As soon as a signal can cross, it suffices to win on all four settings. -/
theorem bypass {d c v : Int} (hd : 0 < d) (hv : 0 ≤ v) (hvc : v ≤ c)
    (x y : Bool) (t : Nat) (crossed : 2*d ≤ (c-v) * t) :
    let a := frontL (relay d c v) d c v x y
    let b := frontR (relay d c v) d c v x y
    missed x y (byTick a t) (byTick b t) = 0 ∧
      missed x y (finish a) (finish b) = 0 := by
  intro a b
  have h₀ : a 0 = some false := by
    simp [a, frontL, relay, hd]
  have ha : byTick a t = some false := by
    simpa only [Nat.zero_add] using persists a 0 t false h₀
  have hb : byTick b t = some (x && y) := by
    unfold b
    rw [relayReads hd hv hvc]
    exact arrivesBy hd (by omega) hv x y t crossed
  rw [ha, hb, (finishSome _ _).mpr ⟨t, ha⟩, (finishSome _ _).mpr ⟨t, hb⟩]
  cases x <;> cases y <;> decide

theorem speedTwo (d : Nat) (hd : 0 < d) (x y : Bool) :
    missed x y (finish (frontL (relay d 2 1) d 2 1 x y))
      (finish (frontR (relay d 2 1) d 2 1 x y)) = 0 :=
  (bypass (d := d) (c := 2) (v := 1) (by omega) (by omega) (by omega)
    x y (2*d) (by omega)).2

/-- Perfect performance with a finite common cutoff is possible precisely at
or after the crossing. The state type and the whole laboratory may be chosen. -/
theorem cutoffIff {d c v : Int} (hd : 0 < d) (hv : 0 ≤ v) (hvc : v ≤ c) (t : Nat) :
    (∃ (S : Type) (w : Lab S), ∀ x y,
      missed x y (byTick (frontL w d c v x y) t) (byTick (frontR w d c v x y) t) = 0)
    ↔ 2*d ≤ (c-v)*t := by
  constructor
  · rintro ⟨S, w, win⟩
    by_cases h : 2*d ≤ (c-v)*t
    · exact h
    have fails := beforeCrossing w (d := d) (n := t) hvc (by omega) unit
    simp [least, cost, unit, win] at fails
  · intro crossed
    exact ⟨Signals, relay d c v, fun x y => (bypass hd hv hvc x y t crossed).1⟩

/-- The analogous characterization for unlimited waiting. -/
theorem unlimitedIff {d c v : Int} (hd : 0 < d) (hv : 0 ≤ v) (hvc : v ≤ c) :
    (∃ (S : Type) (w : Lab S), ∀ x y,
      missed x y (finish (frontL w d c v x y)) (finish (frontR w d c v x y)) = 0)
    ↔ v < c := by
  constructor
  · rintro ⟨S, w, win⟩
    by_cases h : v < c
    · exact h
    have early (t : Nat) : (c-v)*t < 2*d := by
      rw [show c-v = 0 by omega, Int.zero_mul]
      omega
    have hl (x y : Bool) : frontL w d c v x y = frontL w d c v x false :=
      funext (fun t => beforeLeft w (early t) x y)
    have hr (x y : Bool) : frontR w d c v x y = frontR w d c v false y :=
      funext (fun t => beforeRight w (early t) x y)
    simp only [hl, hr] at win
    have fails := localBound (fun x => finish (frontL w d c v x false))
      (fun y => finish (frontR w d c v false y)) unit
    simp [least, cost, unit, localLoss, win] at fails
  · intro h
    have step : 1 ≤ c-v := by omega
    have crossed : 2*d ≤ (c-v)*((2*d).toNat : Int) := by
      rw [Int.toNat_of_nonneg (by omega)]
      have m := Int.mul_le_mul_of_nonneg_right step (show 0 ≤ 2*d by omega)
      omega
    exact ⟨Signals, relay d c v, fun x y =>
      (bypass hd hv hvc x y (2*d).toNat crossed).2⟩

end MovingFront

#print axioms MovingFront.cone
#print axioms MovingFront.beforeLeft
#print axioms MovingFront.beforeRight
#print axioms MovingFront.leftIsolation
#print axioms MovingFront.rightIsolation
#print axioms MovingFront.prefixAgreement
#print axioms MovingFront.persists
#print axioms MovingFront.unique
#print axioms MovingFront.finishSome
#print axioms MovingFront.finishNone
#print axioms MovingFront.factor
#print axioms MovingFront.cannotWinAll
#print axioms MovingFront.perfectYield
#print axioms MovingFront.localBound
#print axioms MovingFront.beforeCrossing
#print axioms MovingFront.bound
#print axioms MovingFront.unlimited
#print axioms MovingFront.cutoff
#print axioms MovingFront.mixture
#print axioms MovingFront.launch
#print axioms MovingFront.exactlyOne
#print axioms MovingFront.leastAt
#print axioms MovingFront.sharp
#print axioms MovingFront.sharpUnlimited
#print axioms MovingFront.sharpCutoff
#print axioms MovingFront.mixtureSharp
#print axioms MovingFront.relayRange
#print axioms MovingFront.propagated
#print axioms MovingFront.threshold
#print axioms MovingFront.consistentBy
#print axioms MovingFront.arrivesBy
#print axioms MovingFront.firstField
#print axioms MovingFront.secondField
#print axioms MovingFront.relayReads
#print axioms MovingFront.bypass
#print axioms MovingFront.speedTwo
#print axioms MovingFront.cutoffIff
#print axioms MovingFront.unlimitedIff
