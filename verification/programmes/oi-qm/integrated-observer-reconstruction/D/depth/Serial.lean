import Std

/-!
Serial reuse with a protected or partly unreliable latch.
Bit false denotes sign +1. Setting x=false is the positive phase,
y=false the Z marker read. A failed or unaudited row cannot win.
Natural counts on arbitrary lists permit repeated seeds as integer weights.
-/
namespace Serial

structure Row where
  r : Bool
  a : Bool
  b : Bool
  valid : Bool
  deriving DecidableEq

abbrev Table := Bool → Bool → Row
abbrev Law := Bool → Bool → (Row → Bool) → Nat

def flag (t : Bool) : Nat := if t then 1 else 0

def pass (x y r a b : Bool) : Bool :=
  if y then Bool.xor (Bool.xor r a) b == !x else a == b

def win (x y : Bool) (v : Row) : Bool :=
  v.valid && pass x y v.r v.a v.b

theorem one (t : Bool) : flag t ≤ 1 := by
  cases t <;> decide

theorem completion (x y : Bool) (v : Row) :
    flag (win x y v) ≤ flag (pass x y v.r v.a v.b) := by
  unfold win
  cases v.valid <;> cases pass x y v.r v.a v.b <;> decide

/-- Only the X column needs the earlier sign. The later local response
    may remember the entire pre-setting history. -/
theorem four : ∀ p m a₀ a₁ b₀ b₁ : Bool,
    flag (pass false false p a₀ b₀) + flag (pass true false m a₁ b₀) +
    flag (pass false true p a₀ b₁) + flag (pass true true m a₁ b₁) ≤
    3 + flag (p != m) := by decide +kernel

/-- Even if the flags used to reject a row are chosen jointly, they can
    only decrease its all-attempt contribution. -/
def fault (t : Table) : Nat :=
  flag ((t false true).r != (t true true).r ||
        (t false false).a != (t false true).a ||
        (t true false).a != (t true true).a ||
        (t false false).b != (t true false).b ||
        (t false true).b != (t true true).b)

def good (t : Table) : Prop :=
  (t false false).a = (t false true).a ∧ (t true false).a = (t true true).a ∧
  (t false false).b = (t true false).b ∧ (t false true).b = (t true true).b

theorem reduced (t : Table) (h : good t) :
    fault t = flag ((t false true).r != (t true true).r) := by
  rcases h with ⟨h₀,h₁,h₂,h₃⟩
  simp [fault,h₀,h₁,h₂,h₃]

theorem localBound (t : Table) :
    flag (win false false (t false false)) + flag (win true false (t true false)) +
    flag (win false true (t false true)) + flag (win true true (t true true)) ≤
    3 + fault t := by
  by_cases h : good t
  · rw [reduced t h]
    have h₀ := completion false false (t false false)
    have h₁ := completion true false (t true false)
    have h₂ := completion false true (t false true)
    have h₃ := completion true true (t true true)
    rcases h with ⟨e₀,e₁,e₂,e₃⟩
    rw [e₀] at h₀
    rw [e₁,← e₂] at h₁
    rw [← e₃] at h₃
    have s := four (t false true).r (t true true).r
      (t false true).a (t true true).a (t false false).b (t false true).b
    simp only [pass, Bool.false_eq_true, if_false, if_true] at h₀ h₁ h₂ h₃ s
    omega
  · have hf : fault t = 1 := by
      unfold good at h
      simp [fault,flag]
      grind
    have h₀ := one (win false false (t false false))
    have h₁ := one (win true false (t true false))
    have h₂ := one (win false true (t false true))
    have h₃ := one (win true true (t true true))
    omega

def count {S : Type} (seeds : List S) (f : S → Table) : Law :=
  fun x y test => (seeds.map fun w => flag (test (f w x y))).sum

def errors {S : Type} (seeds : List S) (f : S → Table) : Nat :=
  (seeds.map fun w => fault (f w)).sum

def total (p : Law) : Nat :=
  p false false (win false false) + p true false (win true false) +
  p false true (win false true) + p true true (win true true)

theorem weighted {S : Type} (seeds : List S) (f : S → Table) :
    total (count seeds f) ≤ 3*seeds.length + errors seeds f := by
  induction seeds with
  | nil => simp [total,count,errors]
  | cons w rest ih =>
    have h := localBound (f w)
    simp only [total,count,errors,List.map_cons,List.sum_cons,List.length_cons] at ih ⊢
    omega

/-- At each setting the event-count difference is bounded by its budget.
    The target law is otherwise arbitrary. Only the win events are needed. -/
def within (p q : Law) (e : Bool → Bool → Nat) : Prop :=
  ∀ x y test, p x y test ≤ q x y test + e x y

def sumFour (e : Bool → Bool → Nat) : Nat :=
  e false false + e true false + e false true + e true true

theorem robust {S : Type} (seeds : List S) (f : S → Table)
    (target : Law) (e : Bool → Bool → Nat) (h : within target (count seeds f) e) :
    total target ≤ 3*seeds.length + errors seeds f + sumFour e := by
  have h₀ := h false false (win false false)
  have h₁ := h true false (win true false)
  have h₂ := h false true (win false true)
  have h₃ := h true true (win true true)
  have bounds := weighted seeds f
  unfold total at bounds ⊢
  unfold sumFour
  omega

/-- D=3/5, c=4/5, s=3/5. The two Z win rates are 9/10 and the
    two X win rates are 17/25. z and x are the two column error budgets. -/
theorem rational {S : Type} (seeds : List S) (f : S → Table) (target : Law)
    (z x : Nat) (h : within target (count seeds f) (fun _ y => if y then x else z))
    (hz : ∀ i, 9 * seeds.length ≤ 10 * target i false (win i false))
    (hx : ∀ i, 17 * seeds.length ≤ 25 * target i true (win i true)) :
    4 * seeds.length ≤ 25 * errors seeds f + 50 * z + 50 * x := by
  have b := robust seeds f target _ h
  have h₀ := hz false
  have h₁ := hz true
  have h₂ := hx false
  have h₃ := hx true
  simp only [total,sumFour, Bool.false_eq_true, if_false, if_true] at b
  omega

end Serial

namespace Serial

/-- Compare the submitted X-column sign to an independent fixed reference.
    Disagreements become failed launches. -/
def logged (reference : Bool) (t : Table) : Table := fun x y =>
  { t x y with r := reference,
               valid := (t x y).valid && (!y || ((t x y).r == reference)) }

theorem audit (x y : Bool) (reference : Bool) (t : Table) :
    win x y (logged reference t x y) =
      (win x y (t x y) && (!y || ((t x y).r == reference))) := by
  unfold logged win pass
  cases x <;> cases y <;> cases reference <;> cases (t _ _).r <;>
    simp

theorem withAudit {S : Type} (seeds : List S) (f : S → Table) (reference : S → Bool)
    (h : ∀ w, good (f w)) :
    total (count seeds (fun w => logged (reference w) (f w))) ≤ 3*seeds.length := by
  have hf (w : S) : fault (logged (reference w) (f w)) = 0 := by
    rw [reduced _ (show good (logged (reference w) (f w)) from h w)]
    simp [logged,flag]
  have z : errors seeds (fun w => logged (reference w) (f w)) = 0 := by
    unfold errors
    induction seeds with
    | nil => rfl
    | cons w rest ih => rw [List.map_cons,List.sum_cons,ih,hf,Nat.zero_add]
  have b := weighted seeds (fun w => logged (reference w) (f w))
  rw [z,Nat.add_zero] at b
  exact b

/-! A six-input local dynamics. Pair t represents ticks t-1,t.
    A supplied drive at time t changes the digit at time t.
    Any changes on the first two slices belong in the start. -/
abbrev Pair := Nat × Nat

structure World (Site : Type) where
  neighbors : Site → Fin 6 → Site
  modulus : Nat
  rule : Nat → Nat

structure Launch (Site : Type) where
  start : Site → Pair
  drive : Nat → Site → Nat

variable {Site : Type}

def binary (n : Site → Fin 6 → Site) : World Site := ⟨n,2,id⟩
def rounded (n : Site → Fin 6 → Site) : World Site := ⟨n,8,fun s => (s+1)/3⟩

def digit (q add old : Nat) : Nat := (q + add - old) % q

def amount (w : World Site) (p : Launch Site) (t : Nat) (s : Site)
    (current : Site → Nat) : Nat :=
  w.rule (List.ofFn fun i => current (w.neighbors s i)).sum + p.drive (t+1) s

def state (w : World Site) (p : Launch Site) : Nat → Site → Pair
  | 0, s => p.start s
  | t+1, s =>
      let v := state w p t
      ((v s).2, digit w.modulus (amount w p t s (fun u => (v u).2)) (v s).1)

/-- A sufficient condition, recursive along the actual dependency graph. -/
def cone (w : World Site) (p q : Launch Site) : Nat → Site → Prop
  | 0, s => p.start s = q.start s
  | t+1, s => p.drive (t+1) s = q.drive (t+1) s ∧ cone w p q t s ∧
      ∀ i, cone w p q t (w.neighbors s i)

theorem causality (w : World Site) (p q : Launch Site) (t : Nat) (s : Site)
    (h : cone w p q t s) : state w p t s = state w q t s := by
  induction t generalizing s with
  | zero => exact h
  | succ t ih =>
    rw [cone] at h
    rcases h with ⟨d,e,f⟩
    have eq : (fun i => (state w p t (w.neighbors s i)).2) =
              (fun i => (state w q t (w.neighbors s i)).2) := by
      funext i
      rw [ih _ (f i)]
    simp only [state,amount,eq,d,ih s e]

/-- An axial-coordinate test for cone isolation, valid also on a cylinder
    with transverse periodicity. Other directions need no bound. -/
theorem slab (w : World Site) (p q : Launch Site) (φ : Site → Int)
    (step : ∀ s i, φ s - 1 ≤ φ (w.neighbors s i) ∧ φ (w.neighbors s i) ≤ φ s + 1)
    (t : Nat) (s : Site)
    (base : ∀ u, φ s - t ≤ φ u → φ u ≤ φ s + t → p.start u = q.start u)
    (drives : ∀ (j : Nat) u, 0 < j → j ≤ t →
      φ s - t + j ≤ φ u → φ u ≤ φ s + t - j → p.drive j u = q.drive j u) :
    cone w p q t s := by
  induction t generalizing s with
  | zero => exact base s (by omega) (by omega)
  | succ t ih =>
    rw [cone]
    refine ⟨drives (t+1) s (by omega) (by omega) (by omega) (by omega), ?_, ?_⟩
    · apply ih s
      · intro u lo hi
        exact base u (by omega) (by omega)
      · intro j u hj jt lo hi
        exact drives j u hj (by omega) (by omega) (by omega)
    · intro i
      have b := step s i
      apply ih (w.neighbors s i)
      · intro u lo hi
        exact base u (by omega) (by omega)
      · intro j u hj jt lo hi
        exact drives j u hj (by omega) (by omega) (by omega)

/-- For either alphabet the old digit is recovered if the amount,
    including the actual drive, is available. -/
theorem undoDigit (q add old : Nat) (hq : q = 2 ∨ q = 8) (ho : old < q) :
    digit q add (digit q add old) = old := by
  rcases hq with rfl | rfl <;> unfold digit <;> omega

theorem normal (w : World Site) (p : Launch Site) (s : Site)
    (hq : 0 < w.modulus)
    (h : (p.start s).1 < w.modulus ∧ (p.start s).2 < w.modulus) (t : Nat) :
    (state w p t s).1 < w.modulus ∧ (state w p t s).2 < w.modulus := by
  induction t with
  | zero => exact h
  | succ t ih => exact ⟨ih.2,Nat.mod_lt _ hq⟩

theorem rewind (w : World Site) (p : Launch Site) (s : Site)
    (hq : w.modulus = 2 ∨ w.modulus = 8)
    (h : (p.start s).1 < w.modulus ∧ (p.start s).2 < w.modulus) (t : Nat) :
    (digit w.modulus (amount w p t s (fun u => (state w p (t+1) u).1))
       (state w p (t+1) s).2, (state w p (t+1) s).1) = state w p t s := by
  have old := (normal w p s (by omega) h t).1
  simp only [state, undoDigit w.modulus _ _ hq old]

end Serial

namespace Serial

structure Reader (Site : Type) where
  tick : Nat
  site : Site
  decode : Pair → Bool

structure Experiment (S Site : Type) where
  world : World Site
  launch : S → Bool → Bool → Launch Site
  alpha : Reader Site
  beta : Reader Site
  archive : Bool → Bool → Reader Site
  valid : S → Bool → Bool → Bool

variable {S Site : Type}

def read (w : World Site) (p : Launch Site) (o : Reader Site) : Bool :=
  o.decode (state w p o.tick o.site)

def same (w : World Site) (p q : Launch Site) (o : Reader Site) : Prop :=
  cone w p q o.tick o.site

theorem agree (w : World Site) (p q : Launch Site) (o : Reader Site)
    (h : same w p q o) : read w p o = read w q o :=
  congrArg o.decode (causality w p q o.tick o.site h)

def run (e : Experiment S Site) (s : S) : Table := fun x y =>
  let p := e.launch s x y
  ⟨read e.world p (e.archive x y), read e.world p e.alpha,
    read e.world p e.beta, e.valid s x y⟩

def apart (e : Experiment S Site) : Prop :=
  (∀ s x, same e.world (e.launch s x false) (e.launch s x true) e.alpha) ∧
  (∀ s y, same e.world (e.launch s false y) (e.launch s true y) e.beta)

/-- The two X-column archive reads share an address, clock, decoding
    rule and backwards inputs. No condition on the unused Z-column tag. -/
def fixed (e : Experiment S Site) : Prop :=
  e.archive false true = e.archive true true ∧
  ∀ s, same e.world (e.launch s false true) (e.launch s true true) (e.archive true true)

theorem factor (e : Experiment S Site) (h : apart e) (s : S) : good (run e s) :=
  ⟨agree _ _ _ _ (h.1 s false),agree _ _ _ _ (h.1 s true),
    agree _ _ _ _ (h.2 s false),agree _ _ _ _ (h.2 s true)⟩

def changes (e : Experiment S Site) (s : S) : Nat :=
  flag ((run e s false true).r != (run e s true true).r)

theorem noChanges (e : Experiment S Site) (h : fixed e) (s : S) :
    changes e s = 0 := by
  have d := agree e.world _ _ _ (h.2 s)
  simp [changes,run,h.1,d,flag]

/-- A single bound from the actual updates through the final raw laws.
    Full arbitrary memory, seed distribution and control schedule are allowed
    subject to the indicated equalities of inputs inside the cones. -/
theorem driven (seeds : List S) (e : Experiment S Site) (h : apart e)
    (target : Law) (budget : Bool → Bool → Nat)
    (hTV : within target (count seeds (run e)) budget) :
    total target ≤ 3*seeds.length + (seeds.map (changes e)).sum + sumFour budget := by
  have h' := robust seeds (run e) target budget hTV
  have eq : (fun s => fault (run e s)) = changes e :=
    funext fun s => reduced (run e s) (factor e h s)
  unfold errors at h'
  rw [eq] at h'
  exact h'

theorem protectedRead (seeds : List S) (e : Experiment S Site)
    (h : apart e) (k : fixed e) (target : Law) (budget : Bool → Bool → Nat)
    (hTV : within target (count seeds (run e)) budget) :
    total target ≤ 3*seeds.length + sumFour budget := by
  have z : (seeds.map (changes e)).sum = 0 := by
    clear hTV
    induction seeds with
    | nil => rfl
    | cons s ws ih =>
      rw [List.map_cons,List.sum_cons,noChanges e k s,Nat.zero_add]
      exact ih
  have b := driven seeds e h target budget hTV
  rw [z,Nat.add_zero] at b
  exact b

end Serial

namespace Serial

/-! Unequal launch laws. Each setting column can have different integer
    multiplicities on a common list of deterministic response backgrounds. -/
abbrev Weights := Bool → Bool → Nat

def common (q : Weights) : Nat :=
  min (min (q false false) (q true false)) (min (q false true) (q true true))

def shared (q : Weights) (f : Table) : Nat := if fault f = 0 then common q else 0

def keep (n : Nat) (z : Bool) : Nat := if z then n else 0

theorem keep_le (n : Nat) (z : Bool) : keep n z ≤ n := by
  cases z <;> simp [keep]

theorem different (q : Weights) (f : Table) :
    keep (q false false) (win false false (f false false)) +
    keep (q true false) (win true false (f true false)) +
    keep (q false true) (win false true (f false true)) +
    keep (q true true) (win true true (f true true)) +
    shared q f ≤ sumFour q := by
  have h := localBound f
  have a := keep_le (q false false) (win false false (f false false))
  have b := keep_le (q true false) (win true false (f true false))
  have c := keep_le (q false true) (win false true (f false true))
  have d := keep_le (q true true) (win true true (f true true))
  unfold shared sumFour
  split
  · unfold common
    cases z₀ : win false false (f false false)
    · rw [show keep _ false = 0 from rfl]
      omega
    cases z₁ : win true false (f true false)
    · rw [show keep _ false = 0 from rfl]
      rw [z₀] at a
      omega
    cases z₂ : win false true (f false true)
    · rw [show keep _ false = 0 from rfl]
      rw [z₀] at a
      rw [z₁] at b
      omega
    cases z₃ : win true true (f true true)
    · rw [show keep _ false = 0 from rfl]
      rw [z₀] at a
      rw [z₁] at b
      rw [z₂] at c
      omega
    · rw [z₀,z₁,z₂,z₃] at h
      simp only [flag,if_true] at h
      omega
  · omega

def varying {S : Type} (seeds : List S) (f : S → Table) (q : S → Weights) : Law :=
  fun x y test => (seeds.map fun w => keep (q w x y) (test (f w x y))).sum

def overlap {S : Type} (seeds : List S) (f : S → Table) (q : S → Weights) : Nat :=
  (seeds.map fun w => shared (q w) (f w)).sum

theorem launchCost {S : Type} (seeds : List S) (f : S → Table) (q : S → Weights) :
    total (varying seeds f q) + overlap seeds f q ≤
      (seeds.map fun w => sumFour (q w)).sum := by
  induction seeds with
  | nil => simp [total,varying,overlap]
  | cons w rest ih =>
    have p := different (q w) (f w)
    simp only [total,varying,overlap,List.map_cons,List.sum_cons] at ih ⊢
    omega

theorem launchTV {S : Type} (seeds : List S) (f : S → Table) (q : S → Weights)
    (target : Law) (budget : Weights) (h : within target (varying seeds f q) budget) :
    total target + overlap seeds f q ≤
      (seeds.map fun w => sumFour (q w)).sum + sumFour budget := by
  have h₀ := h false false (win false false)
  have h₁ := h true false (win true false)
  have h₂ := h false true (win false true)
  have h₃ := h true true (win true true)
  have b := launchCost seeds f q
  unfold total at b ⊢
  have eq : sumFour budget =
    budget false false + budget true false + budget false true + budget true true := rfl
  omega

end Serial

namespace Serial

/-! An exact integer control for D=3/5 and c=4/5.
    false denotes sign +. Both tag digits can exist from the outset.
    The apparent report selects its address with x. -/
structure Stored where
  p : Bool
  m : Bool
  a₀ : Bool
  a₁ : Bool
  k : Bool
  j : Bool

def report (r : Stored) : Table := fun x y =>
  ⟨if x then r.m else r.p, if x then r.a₁ else r.a₀, if y then r.j else r.k, true⟩

def switched (k t j : Bool) : Nat × Stored :=
  let tag := !(Bool.xor t j)
  (if k then 1 else 9, ⟨tag,tag,t,!t,k,j⟩)

def altered (k j : Bool) : Nat × Stored :=
  (8, ⟨!(Bool.xor k j), Bool.xor k j,k,k,k,j⟩)

def quiet (r j : Bool) : Nat × Stored :=
  (32, ⟨r,r,false,false,false,j⟩)

def stock : List (Nat × Stored) :=
  [switched false false false, switched false false true,
   switched false true false, switched false true true,
   switched true false false, switched true false true,
   switched true true false, switched true true true,
   altered false false, altered false true, altered true false, altered true true,
   quiet false false, quiet false true, quiet true false, quiet true true]

def display : Law :=
  fun x y test =>
    (stock.map fun s => keep s.1 (test (report s.2 x y))).sum

def desired (x y r a b : Bool) : Nat :=
  if y then (if a then 9 else 41) + (if pass x y r a b then 9 else 0) -
    (if pass x y r a b then 0 else 9)
  else (if b then 1 else 9) * (if a == b then 9 else 1)

theorem allCells : ∀ x y r a b : Bool,
    display x y (fun row => row == ⟨r,a,b,true⟩) = desired x y r a b := by
  decide +kernel

def honest : Law :=
  fun x y test =>
    (stock.map fun s => keep s.1 (test { report s.2 x y with r := s.2.p })).sum

theorem achieved :
    (stock.map Prod.fst).sum = 200 ∧
    (stock.map fun s => keep s.1 (s.2.p != s.2.m)).sum = 32 ∧
    total display = 632 ∧ total honest = 600 := by decide +kernel

end Serial

namespace Serial

/-! Actual timing and coordinate margins of the driven one-block check.
    Index 0 denotes the physical slice at time -5. The local pair at
    index 58 contains physical times 52 and 53. The other read may be
    later by up to four ticks, including a post-click setting. -/

variable {S Site : Type}

def unitStep (w : World Site) (axis : Site → Int) : Prop :=
  ∀ s i, axis s - 1 ≤ axis (w.neighbors s i) ∧ axis (w.neighbors s i) ≤ axis s + 1

def localized (p q : Launch Site) (axis : Site → Int) (whenTick : Nat) (center : Int) :
    Prop :=
  p.start = q.start ∧ ∀ t u, p.drive t u ≠ q.drive t u →
    t = whenTick ∧ center - 4 ≤ axis u ∧ axis u ≤ center + 4

theorem unaffected (w : World Site) (p q : Launch Site) (axis : Site → Int)
    (o : Reader Site) (t : Nat) (c : Int) (h : unitStep w axis)
    (l : localized p q axis t c)
    (dist : axis o.site + o.tick - t < c - 4 ∨ c + 4 < axis o.site - o.tick + t) :
    same w p q o := by
  apply slab w p q axis h
  · intro u _ _
    rw [l.1]
  · intro j u _ _ lo hi
    by_cases ne : p.drive j u = q.drive j u
    · exact ne
    have r := l.2 j u ne
    omega

structure Layout (e : Experiment S Site) (axis : Site → Int) : Prop where
  step : unitStep e.world axis
  timeA : e.alpha.tick = 58
  timeB : 58 ≤ e.beta.tick ∧ e.beta.tick ≤ 62
  posA : axis e.alpha.site = 0
  posB : axis e.beta.site = 73
  varyX : ∀ s y, localized (e.launch s false y) (e.launch s true y) axis 53 0
  varyY : ∀ s x, localized (e.launch s x false) (e.launch s x true) axis (e.beta.tick - 4) 73

theorem separated (e : Experiment S Site) (axis : Site → Int) (h : Layout e axis) :
    apart e := by
  constructor
  · intro s x
    apply unaffected _ _ _ axis _ (e.beta.tick - 4) 73 h.step (h.varyY s x)
    have tm := h.timeB
    rw [h.posA,h.timeA]
    omega
  · intro s y
    apply unaffected _ _ _ axis _ 53 0 h.step (h.varyX s y)
    have tm := h.timeB
    rw [h.posB]
    omega

theorem archiveFixed (e : Experiment S Site) (axis : Site → Int) (h : Layout e axis)
    (address : e.archive false true = e.archive true true)
    (time : (e.archive true true).tick = 58)
    (position : 10 ≤ axis (e.archive true true).site) : fixed e := by
  refine ⟨address, ?_⟩
  intro s
  apply unaffected _ _ _ axis _ 53 0 h.step (h.varyX s true)
  omega

/-- An explicit error constraint at the driven physical ports. The input
    rates are bounds on target win counts, without an assumed probability
    law in the dynamics. The second displayed port is protected from the
    other setting. The two columns may have different error budgets. -/
theorem layoutBudget (seeds : List S) (e : Experiment S Site) (axis : Site → Int)
    (h : Layout e axis) (address : e.archive false true = e.archive true true)
    (time : (e.archive true true).tick = 58)
    (position : 10 ≤ axis (e.archive true true).site)
    (target : Law) (z x : Nat)
    (bound : within target (count seeds (run e)) (fun _ y => if y then x else z))
    (hz : ∀ i, 9 * seeds.length ≤ 10 * target i false (win i false))
    (hx : ∀ i, 17 * seeds.length ≤ 25 * target i true (win i true)) :
    4 * seeds.length ≤ 50 * z + 50 * x := by
  have b := protectedRead seeds e (separated e axis h)
    (archiveFixed e axis h address time position) target _ bound
  have h₀ := hz false
  have h₁ := hz true
  have h₂ := hx false
  have h₃ := hx true
  simp only [total,sumFour, Bool.false_eq_true, if_false, if_true] at b
  omega

theorem layoutOverlap (seeds : List S) (e : Experiment S Site) (axis : Site → Int)
    (h : Layout e axis) (q : S → Weights) (target : Law) (budget : Weights)
    (bound : within target (varying seeds (run e) q) budget) :
    total target +
     (seeds.map fun w => if changes e w = 0 then common (q w) else 0).sum ≤
      (seeds.map fun w => sumFour (q w)).sum + sumFour budget := by
  have b := launchTV seeds (run e) q target budget bound
  have eq : (fun s => fault (run e s)) = changes e :=
    funext fun s => reduced (run e s) (factor e (separated e axis h) s)
  unfold overlap shared at b
  have a (s : S) : fault (run e s) = changes e s := congrFun eq s
  simp only [a] at b
  exact b

end Serial

namespace Serial

/-! General upper witnesses in integer units. Each setting has 8*n
    launches. A is the ordinary signal bias times n, V the Z-marker bias
    times n. C and B are the two desired signed correlations times n.
    The formulas intersect the nonlocal side C+B ≥ n and its boundary. -/

def bitPairs : List (Bool × Bool) :=
  [(false,false),(false,true),(true,false),(true,true)]

def cell (s : Stored) (x y r a b : Bool) : Nat :=
  flag (report s x y == ⟨r,a,b,true⟩)

def unitSwitch (k x y r a b : Bool) : Nat :=
  (bitPairs.map fun t => cell (switched k t.1 t.2).2 x y r a b).sum

def constTag (k r j : Bool) : Stored := ⟨r,r,k,k,k,j⟩

def unitQuiet (k x y r a b : Bool) : Nat :=
  (bitPairs.map fun t => cell (constTag k t.1 t.2) x y r a b).sum

def unitAlter (x y r a b : Bool) : Nat :=
  (bitPairs.map fun t => cell (altered t.1 t.2).2 x y r a b).sum

/-- An alternative with two equal saved tags, paid for by conditioning
    their preparation on x. The sample batch for the opposite x is disjoint. -/
def early (x k j : Bool) : Stored :=
  constTag k (!(Bool.xor x (Bool.xor k j))) j

def unitEarly (x y r a b : Bool) : Nat :=
  (bitPairs.map fun t => cell (early x t.1 t.2) x y r a b).sum

theorem switchCount : ∀ k x y r a b : Bool,
    unitSwitch k x y r a b =
      if y then flag (pass x y r a b) else flag (b == k) := by decide +kernel

theorem quietCount : ∀ k x y r a b : Bool,
    unitQuiet k x y r a b =
      if y then flag (a == k) else 2*flag (a == k && b == k) := by decide +kernel

theorem alterCount : ∀ x y r a b : Bool,
    unitAlter x y r a b = flag (pass x y r a b) := by decide +kernel

theorem earlyCount : ∀ x y r a b : Bool,
    unitEarly x y r a b = flag (pass x y r a b) := by decide +kernel

theorem earlyDisjoint : ∀ k j u v : Bool, (early false k j).p = (early true u v).p →
    (early false k j).k = (early true u v).k →
    (early false k j).j ≠ (early true u v).j := by decide +kernel

def rows (n V A C B : Nat) (x y r a b : Bool) : Nat :=
  if y then
    let u := if a then n-A else n+A
    if pass x y r a b then u+B else u-B
  else if b then
    if a then n+C-A-V else n+A-V-C
  else if a then n+V-A-C else n+A+V+C

/-- Switch and quiet weights are per row of their four-unit groups.
    F pays for shared unequal tags, D for setting-dependent preparation. -/
def built (n V A C B F D : Nat) (x y r a b : Bool) : Nat :=
  (n-C+(V-A))*unitSwitch false x y r a b +
  (n-C-(V-A))*unitSwitch true x y r a b +
  (n-B+A)*unitQuiet false x y r a b +
  (n-B-A)*unitQuiet true x y r a b +
  2*F*unitAlter x y r a b + 2*D*unitEarly x y r a b

structure Region (n V A C B F D : Nat) : Prop where
  bias : A ≤ V
  w : C + V ≤ n + A
  n0 : B + A ≤ n
  boundary : C + B = n + F + D

theorem batchSizes (n V A C B F D : Nat) (h : Region n V A C B F D) :
    let commonStable := 4*(n-C+(V-A)) + 4*(n-C-(V-A)) +
                         4*(n-B+A) + 4*(n-B-A)
    commonStable + 8*F + 8*D = 8*n := by
  rcases h with ⟨_,_,_,_⟩
  dsimp
  omega

theorem construct (n V A C B F D : Nat) (h : Region n V A C B F D)
    (x y r a b : Bool) : built n V A C B F D x y r a b = rows n V A C B x y r a b := by
  rcases h with ⟨_,_,_,_⟩
  simp only [built,switchCount,quietCount,alterCount,earlyCount,rows]
  cases y
  · cases a <;> cases b <;> simp [pass,flag] <;> omega
  · cases a <;> cases pass x true r _ b <;> simp [flag] <;> omega

end Serial

namespace Serial

abbrev Raw := Bool → Bool → Bool → Bool → Bool → Nat

def sum8 (t : Bool → Bool → Bool → Nat) : Nat :=
  t false false false + t false false true + t false true false + t false true true +
  t true false false + t true false true + t true true false + t true true true

def array (cells : Raw) : Law :=
  fun x y test =>
    sum8 fun r a b => keep (cells x y r a b) (test ⟨r,a,b,true⟩)

theorem addEight (p q e : Bool → Bool → Bool → Nat)
    (h : ∀ r a b, p r a b ≤ q r a b + e r a b) :
    sum8 p ≤ sum8 q + sum8 e := by
  have h₀ := h false false false
  have h₁ := h false false true
  have h₂ := h false true false
  have h₃ := h false true true
  have h₄ := h true false false
  have h₅ := h true false true
  have h₆ := h true true false
  have h₇ := h true true true
  unfold sum8
  omega

theorem favorable (x y : Bool) (d : Nat) :
    (sum8 fun r a b => keep d (pass x y r a b)) = 4*d := by
  cases x <;> cases y <;> simp [sum8,keep,pass] <;> omega

theorem cellChange (n V A C B u v : Nat) (x y r a b accept : Bool) :
    keep (rows n V A (C+u) (B+v) x y r a b) accept ≤
    keep (rows n V A C B x y r a b) accept +
      keep (if y then v else u) (pass x y r a b) := by
  cases accept
  · exact Nat.zero_le _
  cases y
  · cases a <;> cases b <;> simp [keep,rows,pass] <;> omega
  · cases a <;> cases step : pass x true r _ b <;> simp [keep,rows,step] <;> omega

theorem attain (n V A C B F D u v : Nat) (h : Region n V A C B F D) :
    within (array (rows n V A (C+u) (B+v))) (array (built n V A C B F D))
      (fun _ y => 4*(if y then v else u)) := by
  intro x y test
  simp only [array]
  rw [← favorable x y]
  apply addEight
  intro r a b
  rw [construct n V A C B F D h]
  exact cellChange _ _ _ _ _ _ _ _ _ _ _ _ _

theorem rowMass (n V A C B : Nat) (h₀ : A ≤ V) (h₁ : A+V ≤ n+C)
    (h₂ : B+A ≤ n) (h₃ : C+V ≤ n+A) (x y : Bool) :
    array (rows n V A C B) x y (fun _ => true) = 8*n := by
  cases x <;> cases y <;> simp [array,sum8,keep,rows,pass] <;> omega

theorem rawWins (n V A C B : Nat) (h : A+V ≤ n+C) (ha : A ≤ n) :
    total (array (rows n V A C B)) = 16*n + 8*(C+B) := by
  simp [total,array,sum8,keep,win,pass,rows]
  omega

/-- A matching column-error upper bound and the sum-of-errors lower
    bound against every deterministic competitor of at least the same
    protected common mass. Setting counts are expressed in integer units.
    Equal column budgets give the maximum-setting minimax value. -/
theorem optimum (n V A C B F D u v : Nat) (h : Region n V A C B F D)
    (hz : C+u+V ≤ n+A) (hx : B+v+A ≤ n) :
    (∀ x y, array (rows n V A (C+u) (B+v)) x y (fun _ => true) = 8*n) ∧
    within (array (rows n V A (C+u) (B+v))) (array (built n V A C B F D))
      (fun _ y => 4*(if y then v else u)) ∧
    ∀ {S : Type} (seeds : List S) (f : S → Table) (q : S → Weights) (e : Weights),
      (seeds.map fun w => sumFour (q w)).sum = 32*n →
      8*n ≤ overlap seeds f q + 8*F + 8*D →
      within (array (rows n V A (C+u) (B+v))) (varying seeds f q) e →
      8*u + 8*v ≤ sumFour e := by
  have hi : A+V ≤ n+(C+u) := by
    rcases h with ⟨_,_,_,_⟩
    omega
  refine ⟨rowMass n V A (C+u) (B+v) h.bias hi hx hz, attain n V A C B F D u v h, ?_⟩
  intro S seeds f q e mass stable tv
  have cost := launchTV seeds f q _ _ tv
  rcases h with ⟨_,_,_,_⟩
  rw [rawWins n V A (C+u) (B+v) hi (by omega),mass] at cost
  omega

end Serial

namespace Serial

theorem labelFault (v : Stored) : fault (report v) = flag (v.p != v.m) := by
  simp [fault,report]

theorem groupFault : ∀ k t j : Bool,
    fault (report (switched k t j).2) = 0 ∧
    fault (report (constTag k t j)) = 0 ∧
    fault (report (altered k j).2) = 1 ∧
    fault (report (early t k j)) = 0 := by decide +kernel

end Serial

namespace Serial

/-! Assemble the upper witness as an explicit finite deterministic
    response family. The setting-specific branches come in two copies
    with complementary weight supports. -/
inductive Group where
  | turn (k : Bool)
  | rest (k : Bool)
  | swap
  | prior (phase : Bool)

abbrev Seed := Group × Bool × Bool

def batch (g : Group) : List Seed := bitPairs.map fun t => (g,t)

def seeds : List Seed :=
  batch (.turn false) ++ batch (.turn true) ++ batch (.rest false) ++
  batch (.rest true) ++ batch .swap ++ batch (.prior false) ++ batch (.prior true)

def memory (g : Group) (u j : Bool) : Stored :=
  match g with
  | .turn k => (switched k u j).2
  | .rest k => constTag k u j
  | .swap => (altered u j).2
  | .prior x => early x u j

def policy (s : Seed) : Table := report (memory s.1 s.2.1 s.2.2)

def massOf (n V A C B F D : Nat) (g : Group) (x : Bool) : Nat :=
  match g with
  | .turn false => n-C+(V-A)
  | .turn true => n-C-(V-A)
  | .rest false => n-B+A
  | .rest true => n-B-A
  | .swap => 2*F
  | .prior b => if x==b then 2*D else 0

def weights (n V A C B F D : Nat) (s : Seed) : Weights :=
  fun x _ => massOf n V A C B F D s.1 x

theorem fourMass (n V A C B F D : Nat) (g : Group) :
    ((batch g).map fun s => sumFour (weights n V A C B F D s)).sum =
      4*sumFour (weights n V A C B F D (g,false,false)) := by
  simp only [batch, bitPairs, sumFour, weights, List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
  omega

theorem sampleMass (n V A C B F D : Nat) (h : Region n V A C B F D) :
    (seeds.map fun s => sumFour (weights n V A C B F D s)).sum = 32*n := by
  have hm := batchSizes n V A C B F D h
  simp only [seeds,List.map_append,List.sum_append,fourMass]
  simp [sumFour,weights,massOf]
  omega

def stableMass (n V A C B F D : Nat) (g : Group) : Nat :=
  match g with
  | .turn _ | .rest _ => massOf n V A C B F D g false
  | _ => 0

theorem byGroup (n V A C B F D : Nat) (g : Group) (u j : Bool) :
    shared (weights n V A C B F D (g,u,j)) (policy (g,u,j)) =
    stableMass n V A C B F D g := by
  cases g with
  | turn k =>
    have z := (groupFault k u j).1
    simp [shared,policy,memory,z,weights,common,stableMass]
    cases k <;> simp [massOf]
  | rest k =>
    have z := (groupFault k u j).2.1
    simp [shared,policy,memory,z,weights,common,stableMass]
    cases k <;> simp [massOf]
  | swap =>
    have z := (groupFault u false j).2.2.1
    simp [shared,policy,memory,z,stableMass]
  | prior x =>
    have z := (groupFault u x j).2.2.2
    cases x <;> simp [shared,policy,memory,z,weights,common,stableMass,massOf]

theorem fourShared (n V A C B F D : Nat) (g : Group) :
    overlap (batch g) policy (weights n V A C B F D) = 4*stableMass n V A C B F D g := by
  simp [overlap,batch,bitPairs,byGroup]
  omega

theorem plusOverlap (l m : List Seed) (n V A C B F D : Nat) :
    overlap (l++m) policy (weights n V A C B F D) =
    overlap l policy (weights n V A C B F D) + overlap m policy (weights n V A C B F D) := by
  simp [overlap]

theorem sampleOverlap (n V A C B F D : Nat) (h : Region n V A C B F D) :
    overlap seeds policy (weights n V A C B F D) + 8*F + 8*D = 8*n := by
  have hm := batchSizes n V A C B F D h
  simp only [seeds,plusOverlap,fourShared,stableMass,massOf]
  omega

theorem scaled (n : Nat) (b : Bool) : n*flag b = keep n b := by
  cases b <;> simp [flag,keep]

def rowTest (r a b : Bool) (v : Row) : Bool := v == ⟨r,a,b,true⟩

theorem batchCells (g : Group) (n V A C B F D : Nat) (x y r a b : Bool) :
    varying (batch g) policy (weights n V A C B F D) x y (rowTest r a b) =
      massOf n V A C B F D g x *
       (bitPairs.map fun p => cell (memory g p.1 p.2) x y r a b).sum := by
  simp [varying,batch,bitPairs,policy,weights,cell,rowTest,Nat.mul_add,scaled]

theorem appendLaw {S : Type} (l m : List S) (f : S → Table) (q : S → Weights)
    (x y : Bool) (test : Row → Bool) :
    varying (l++m) f q x y test = varying l f q x y test + varying m f q x y test := by
  simp [varying]

theorem generated (n V A C B F D : Nat) (x y r a b : Bool) :
    varying seeds policy (weights n V A C B F D) x y (rowTest r a b) =
    built n V A C B F D x y r a b := by
  cases x <;> simp only [seeds,appendLaw,batchCells,massOf,memory,built,unitSwitch,
    unitQuiet,unitAlter,unitEarly] <;> simp

theorem keepPlus (n m : Nat) (v : Bool) : keep (n+m) v = keep n v + keep m v := by
  cases v <;> simp [keep]

theorem bits : ∀ r a b u v w : Bool, rowTest u v w ⟨r,a,b,true⟩ =
    ((r == u) && (a == v) && (b == w)) := by decide +kernel

theorem single (n : Nat) (v : Row) (test : Row → Bool) (h : v.valid = true) :
    (sum8 fun r a b => keep (keep n (rowTest r a b v)) (test ⟨r,a,b,true⟩)) =
      keep n (test v) := by
  rcases v with ⟨r,a,b,t⟩
  change t=true at h
  subst t
  have z (x : Bool) : keep 0 x = 0 := by cases x <;> rfl
  have t (m : Nat) : keep m true = m := rfl
  have f (m : Nat) : keep m false = 0 := rfl
  cases r <;> cases a <;> cases b <;> simp [sum8,bits,z,t,f]

theorem reconstruct {S : Type} (l : List S) (f : S → Table) (q : S → Weights)
    (x y : Bool) (test : Row → Bool) (hv : ∀ s, (f s x y).valid = true) :
    array (fun i j r a b => varying l f q i j (rowTest r a b)) x y test =
      varying l f q x y test := by
  induction l with
  | nil =>
    have z (b : Bool) : keep 0 b = 0 := by cases b <;> rfl
    simp [array,varying,sum8,z]
  | cons w l ih =>
    have hk := single (q w x y) (f w x y) test (hv w)
    simp only [array,varying,sum8,List.map_cons,List.sum_cons,keepPlus] at hk ih ⊢
    omega

theorem compiler (n V A C B F D : Nat) :
    varying seeds policy (weights n V A C B F D) = array (built n V A C B F D) := by
  funext x y test
  rw [← reconstruct seeds policy _ x y test (by intro s; rfl)]
  simp only [generated]

end Serial

namespace Serial

/-- Both sides of the finite count trade. The witness uses 28 seed types.
    Its four event-law errors are at most 4u,4u,4v,4v. Every competitor
    with the indicated total mass and common stable mass has sum of error
    budgets at least 8u + 8v. Choosing u=v attains the minimax value.
    Choosing u=0 permits an exact Z column. -/
theorem sharp (n V A C B F D u v : Nat) (h : Region n V A C B F D)
    (hz : C+u+V ≤ n+A) (hx : B+v+A ≤ n) :
    (seeds.map fun s => sumFour (weights n V A C B F D s)).sum = 32*n ∧
    overlap seeds policy (weights n V A C B F D) + 8*F + 8*D = 8*n ∧
    within (array (rows n V A (C+u) (B+v))) (varying seeds policy (weights n V A C B F D))
       (fun _ y => 4*(if y then v else u)) ∧
    ∀ {S : Type} (l : List S) (f : S → Table) (q : S → Weights) (e : Weights),
      (l.map fun w => sumFour (q w)).sum = 32*n →
      8*n ≤ overlap l f q + 8*F + 8*D →
      within (array (rows n V A (C+u) (B+v))) (varying l f q) e →
      8*u + 8*v ≤ sumFour e := by
  have b := optimum n V A C B F D u v h hz hx
  refine ⟨sampleMass n V A C B F D h,sampleOverlap n V A C B F D h,?_,b.2.2⟩
  rw [compiler]
  exact b.2.1

end Serial
#print axioms Serial.one
#print axioms Serial.completion
#print axioms Serial.four
#print axioms Serial.reduced
#print axioms Serial.localBound
#print axioms Serial.weighted
#print axioms Serial.robust
#print axioms Serial.rational
#print axioms Serial.audit
#print axioms Serial.withAudit
#print axioms Serial.causality
#print axioms Serial.slab
#print axioms Serial.undoDigit
#print axioms Serial.normal
#print axioms Serial.rewind
#print axioms Serial.agree
#print axioms Serial.factor
#print axioms Serial.noChanges
#print axioms Serial.driven
#print axioms Serial.protectedRead
#print axioms Serial.keep_le
#print axioms Serial.different
#print axioms Serial.launchCost
#print axioms Serial.launchTV
#print axioms Serial.allCells
#print axioms Serial.achieved
#print axioms Serial.unaffected
#print axioms Serial.separated
#print axioms Serial.archiveFixed
#print axioms Serial.layoutBudget
#print axioms Serial.layoutOverlap
#print axioms Serial.switchCount
#print axioms Serial.quietCount
#print axioms Serial.alterCount
#print axioms Serial.earlyCount
#print axioms Serial.earlyDisjoint
#print axioms Serial.batchSizes
#print axioms Serial.construct
#print axioms Serial.addEight
#print axioms Serial.favorable
#print axioms Serial.cellChange
#print axioms Serial.attain
#print axioms Serial.rowMass
#print axioms Serial.rawWins
#print axioms Serial.optimum
#print axioms Serial.labelFault
#print axioms Serial.groupFault
#print axioms Serial.fourMass
#print axioms Serial.sampleMass
#print axioms Serial.byGroup
#print axioms Serial.fourShared
#print axioms Serial.plusOverlap
#print axioms Serial.sampleOverlap
#print axioms Serial.scaled
#print axioms Serial.batchCells
#print axioms Serial.appendLaw
#print axioms Serial.generated
#print axioms Serial.keepPlus
#print axioms Serial.bits
#print axioms Serial.single
#print axioms Serial.reconstruct
#print axioms Serial.compiler
#print axioms Serial.sharp
