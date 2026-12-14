import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Abel

/-!
# Distributed readings of the ternary wave on an even ring

Work in one parity class, with lifted coordinates (i,j) at time i-j and
site i+j up to a fixed offset. The circumference is twice h. Both initial
slices may vary. A reading is an edge from L i to R j. Translating one
coordinate by h adds a signed turn to a walk.
-/

namespace L3

abbrev K := ZMod 3
abbrev Vertex := Bool × ℤ
abbrev Samples := ℤ → ℤ → Prop
def L (i : ℤ) : Vertex := (true, i)
def R (j : ℤ) : Vertex := (false, j)

structure Potential (h : ℤ) where
  p : Vertex → K
  d : K
  turn (b : Bool) (i : ℤ) : p (b, i+h) = p (b, i) + d

variable {h : ℤ} {S : Samples} {x y z : Vertex} {k w : K}

inductive Walk (h : ℤ) (S : Samples) : Vertex → Vertex → K → Prop
  | here (x : Vertex) : Walk h S x x 0
  | read {i j : ℤ} (e : S i j) : Walk h S (L i) (R j) 0
  | turn (b : Bool) (i : ℤ) : Walk h S (b,i) (b,i+h) 1
  | rev {x y : Vertex} {k : K} : Walk h S x y k → Walk h S y x (-k)
  | join {x y z : Vertex} {k w : K} : Walk h S x y k → Walk h S y z w → Walk h S x z (k+w)

/-- A nonzero winding in *any* component. -/
def Cycle (h : ℤ) (S : Samples) : Prop :=
  ∃ v k, Walk h S v v k ∧ k ≠ 0

def Linked (h : ℤ) (S : Samples) (x y : Vertex) : Prop :=
  ∃ k, Walk h S x y k

def Test (h : ℤ) (S : Samples) (x y : Vertex) : Prop :=
  ∃ k, Walk h S x y k ∧ (k = 0 ∨ Cycle h S)

def Silent (S : Samples) (P : Potential h) : Prop :=
  ∀ i j, S i j → P.p (L i) = P.p (R j)

theorem Walk.transfer (a : Walk h S x y k) (P : Potential h) (e : Silent S P) :
    P.p y = P.p x + k * P.d := by
  induction a with
  | here => simp
  | read a => simpa only [zero_mul, add_zero] using (e _ _ a).symm
  | turn b i => rw [P.turn, one_mul]
  | rev _ ih => rw [ih, neg_mul, add_neg_cancel_right]
  | join _ _ ih ij => rw [ij, ih, add_mul, add_assoc]

theorem Cycle.kill (a : Cycle h S) (P : Potential h) (e : Silent S P) : P.d = 0 := by
  obtain ⟨_, k, wk, hk⟩ := a
  have cancel : ∀ u v : K, u ≠ 0 → u*v = 0 → v = 0 := by decide
  exact cancel k P.d hk (add_left_cancel ((add_zero _).trans (wk.transfer P e)) |>.symm)

theorem Test.equal (a : Test h S x y) (P : Potential h) (e : Silent S P) : P.p x = P.p y := by
  obtain ⟨k, wk, hk⟩ := a
  rw [wk.transfer P e]
  rcases hk with rfl | c
  · rw [zero_mul, add_zero]
  · rw [c.kill P e, mul_zero, add_zero]

theorem Linked.refl (h : ℤ) (S : Samples) (x : Vertex) : Linked h S x x :=
  ⟨0, .here x⟩

theorem Linked.symm (a : Linked h S x y) : Linked h S y x := by
  obtain ⟨_, w⟩ := a
  exact ⟨_, w.rev⟩

theorem Linked.trans (a : Linked h S x y) (b : Linked h S y z) : Linked h S x z := by
  obtain ⟨_, u⟩ := a
  obtain ⟨_, v⟩ := b
  exact ⟨_, u.join v⟩

theorem Walk.link (a : Walk h S x y k) : Linked h S x y := ⟨_, a⟩

theorem Walk.unique (ac : ¬ Cycle h S) (a : Walk h S x y k) (b : Walk h S x y w) :
    k = w := by
  apply sub_eq_zero.mp
  by_contra hn
  exact ac ⟨x, _, a.join b.rev, by simpa only [sub_eq_add_neg] using hn⟩

open Classical in
private noncomputable def base (h : ℤ) (S : Samples) (x : Vertex) :=
  epsilon (fun z => Linked h S z x)

private theorem base_walk (h : ℤ) (S : Samples) (x : Vertex) :
    Linked h S (base h S x) x :=
  Classical.epsilon_spec (p := fun z => Linked h S z x) ⟨x, Linked.refl h S x⟩

private theorem base_eq (a : Linked h S x y) : base h S x = base h S y := by
  unfold base
  congr 1
  funext z
  exact propext ⟨fun b => b.trans a, fun b => b.trans a.symm⟩

private noncomputable def height (h : ℤ) (S : Samples) (x : Vertex) :=
  Classical.choose (base_walk h S x)

private theorem reaches (h : ℤ) (S : Samples) (x : Vertex) :
    Walk h S (base h S x) x (height h S x) :=
  Classical.choose_spec (base_walk h S x)

private theorem gain (ac : ¬ Cycle h S) (a : Walk h S x y k) :
    height h S y = height h S x + k := by
  apply Walk.unique ac (reaches h S y)
  rw [← base_eq a.link]
  exact (reaches h S x).join a

/-- Construct a witness against every failed graph test.
An unlinked endpoint can change by a component offset.
When all cycles have zero winding there is also a unit drift. -/
theorem separate (bad : ¬ Test h S x y) :
    ∃ P : Potential h, Silent S P ∧ P.p x ≠ P.p y := by
  classical
  by_cases c : Linked h S x y
  · obtain ⟨k, wk⟩ := c
    have ac : ¬ Cycle h S := fun hc => bad ⟨_, wk, .inr hc⟩
    let P : Potential h := ⟨height h S, 1, fun b i => gain ac (.turn b i)⟩
    refine ⟨P, ?_, ?_⟩
    · intro i j e
      exact ((gain ac (.read e)).trans (add_zero _)).symm
    · intro eq
      change height h S x = height h S y at eq
      have hk : k = 0 :=
        add_left_cancel (((gain ac wk).symm.trans eq.symm).trans (add_zero _).symm)
      exact bad ⟨k, wk, .inl hk⟩
  · let p : Vertex → K := fun z => if Linked h S x z then 1 else 0
    have same {u v} (a : Linked h S u v) : p u = p v := by
      have e : Linked h S x u ↔ Linked h S x v :=
        ⟨fun b => b.trans a, fun b => b.trans a.symm⟩
      simp only [p, e]
    let P : Potential h := ⟨p, 0, fun b i =>
      (same (Walk.turn (h := h) (S := S) b i).link).symm.trans (add_zero _).symm⟩
    refine ⟨P, fun _ _ e => same (Walk.read e).link, ?_⟩
    change p x ≠ p y
    simp [p, c, Linked.refl]

/-- One parity class of the ring. At (i,j) the two samples at time
i-j are the neighbours of the cells at times i-j-1 and i-j+1. -/
structure Wave (h : ℤ) where
  u : ℤ → ℤ → K
  period (i j : ℤ) : u (i+h) (j+h) = u i j
  step (i j : ℤ) : u (i+1) (j+1) - u i (j+1) = u (i+1) j - u i j

private theorem flat (f : ℤ → K) (e : ∀ i, f (i+1) = f i) (i : ℤ) :
    f i = f 0 := by
  induction i with
  | zero => rfl
  | succ n ih => exact (e _).trans ih
  | pred n ih =>
    have a := e (-(n : ℤ) - 1)
    rw [sub_add_cancel] at a
    exact a.symm.trans ih

theorem Wave.rectangle (W : Wave h) (i j : ℤ) :
    W.u i j - W.u i 0 = W.u 0 j - W.u 0 0 := by
  apply flat (fun t => W.u t j - W.u t 0) _ i
  intro t
  have d : W.u (t+1) j - W.u t j = W.u (t+1) 0 - W.u t 0 :=
    flat (fun z => W.u (t+1) z - W.u t z) (W.step t) j
  calc
    _ = (W.u (t+1) j - W.u t j) - (W.u (t+1) 0 - W.u t 0) +
        (W.u t j - W.u t 0) := by abel
    _ = _ := by rw [d, sub_self, zero_add]

def Wave.f (W : Wave h) : Vertex → K
  | (true, i) => W.u i 0
  | (false, j) => W.u 0 0 - W.u 0 j

theorem Wave.f_read (W : Wave h) (i j : ℤ) : W.f (L i) - W.f (R j) = W.u i j := by
  change W.u i 0 - (W.u 0 0 - W.u 0 j) = _
  calc
    _ = (W.u 0 j - W.u 0 0) + W.u i 0 := by abel
    _ = _ := by rw [← W.rectangle, sub_add_cancel]

theorem Wave.shift (W : Wave h) (i j : ℤ) :
    W.f (L (i+h)) - W.f (L i) = W.f (R (j+h)) - W.f (R j) := by
  calc
    _ = (W.f (L (i+h)) - W.f (R (j+h))) - (W.f (L i) - W.f (R j)) +
        (W.f (R (j+h)) - W.f (R j)) := by abel
    _ = _ := by rw [W.f_read, W.f_read, W.period, sub_self, zero_add]

def Wave.lift (W : Wave h) : Potential h where
  p := W.f
  d := W.f (R (0+h)) - W.f (R 0)
  turn b i := by
    rw [add_comm (W.f (b,i)), ← sub_eq_iff_eq_add]
    cases b
    · exact (W.shift 0 i).symm.trans (W.shift 0 0)
    · exact W.shift i 0

def Wave.gap (W : Wave h) (x y : Vertex) := W.f x - W.f y

theorem Wave.gap_read (W : Wave h) (i j : ℤ) : W.gap (L i) (R j) = W.u i j :=
  W.f_read i j

theorem Wave.gap_pair (W : Wave h) (i i' j : ℤ) :
    W.gap (L i) (L i') = W.u i j - W.u i' j := by
  rw [← W.f_read, ← W.f_read i']
  unfold gap
  abel

def Potential.wave (P : Potential h) : Wave h where
  u i j := P.p (L i) - P.p (R j)
  period i j := by
    unfold L R
    rw [P.turn, P.turn, add_sub_add_right_eq_sub]
  step i j := by abel

theorem Potential.gauge (P : Potential h) (v : Vertex) :
    P.wave.f v = P.p v - P.p (R 0) := by
  rcases v with ⟨b,i⟩
  cases b
  · change P.p (L 0) - P.p (R 0) - (P.p (L 0) - P.p (R i)) = P.p (R i) - P.p (R 0)
    abel
  · rfl

theorem Potential.gap (P : Potential h) (x y : Vertex) :
    P.wave.gap x y = P.p x - P.p y := by
  rw [Wave.gap, P.gauge, P.gauge]
  abel

def Potential.bump (P Q : Potential h) (c : K) : Potential h where
  p v := P.p v + c * Q.p v
  d := P.d + c * Q.d
  turn b i := by rw [P.turn, Q.turn, mul_add, add_add_add_comm]

def Agree (S : Samples) (U V : Wave h) : Prop :=
  ∀ i j, S i j → U.u i j = V.u i j

theorem Test.fixed (a : Test h S x y) {U V : Wave h} (e : Agree S U V) :
    U.gap x y = V.gap x y := by
  let Q : Potential h := U.lift.bump V.lift (-1)
  have d (z) : Q.p z = U.f z - V.f z := by
    change U.f z + (-1) * V.f z = _
    rw [neg_one_mul, sub_eq_add_neg]
  have s : Silent S Q := by
    intro i j ij
    rw [d, d]
    calc
      _ = (U.f (L i) - U.f (R j)) - (V.f (L i) - V.f (R j)) +
          (U.f (R j) - V.f (R j)) := by abel
      _ = _ := by rw [U.f_read, V.f_read, e i j ij, sub_self, zero_add]
  have eq := a.equal Q s
  rw [d, d] at eq
  unfold Wave.gap
  calc
    _ = (U.f x - V.f x) - (U.f y - V.f y) + (V.f x - V.f y) := by abel
    _ = _ := by rw [eq, sub_self, zero_add]

/-- A failed test leaves every ternary answer possible at each attained transcript. -/
theorem all_values (bad : ¬ Test h S x y) (U : Wave h) (t : K) :
    ∃ V : Wave h, Agree S U V ∧ V.gap x y = t := by
  obtain ⟨P, silent, ne⟩ := separate bad
  have solve : ∀ a b u v : K, a ≠ b → ∃ c : K, u + c * (a - b) = v := by decide
  obtain ⟨c, hc⟩ := solve _ _ (U.gap x y) t ne
  refine ⟨(U.lift.bump P c).wave, ?_, ?_⟩
  · intro i j ij
    change U.u i j = U.f (L i) + c * P.p (L i) - (U.f (R j) + c * P.p (R j))
    rw [silent i j ij, add_sub_add_right_eq_sub, U.f_read]
  · rw [Potential.gap, ← hc, mul_sub]
    change U.f x + c * P.p x - (U.f y + c * P.p y) =
      U.f x - U.f y + (c * P.p x - c * P.p y)
    abel

theorem gap_iff (U : Wave h) (S : Samples) (x y : Vertex) :
    (∀ V, Agree S U V → U.gap x y = V.gap x y) ↔ Test h S x y := by
  refine ⟨fun stable => ?_, fun a _ e => a.fixed e⟩
  by_contra bad
  obtain ⟨V, ev, v⟩ := all_values bad U 0
  obtain ⟨Z, ez, z⟩ := all_values bad U 1
  exact zero_ne_one (v.symm.trans ((stable V ev).symm.trans ((stable Z ez).trans z)))

private def integral (f : ℤ → K) (i : ℤ) : K :=
  Int.inductionOn' (motive := fun _ => K) i 0 0
    (fun n _ a => a + f n) (fun n _ a => a - f (n-1))

private theorem integral_step (f : ℤ → K) (i : ℤ) :
    integral f (i+1) = integral f i + f i := by
  by_cases hi : 0 ≤ i
  · unfold integral
    rw [Int.inductionOn'_add_one hi]
  · have hi' : i+1 ≤ 0 := by omega
    have e : integral f (i+1-1) = integral f (i+1) - f (i+1-1) := by
      unfold integral
      rw [Int.inductionOn'_sub_one hi']
    rw [show i+1-1 = i by omega] at e
    exact sub_eq_iff_eq_add.mp e.symm

/-- Arbitrary independent previous and current slices extend to the wave class. -/
theorem all_starts (lag cur : ℤ → K) (hl : ∀ i, lag (i+h) = lag i)
    (hc : ∀ i, cur (i+h) = cur i) :
    ∃ U : Wave h, (∀ i, U.u i (i+1) = lag i) ∧ (∀ i, U.u i i = cur i) := by
  let f i := integral (fun j => cur (j+1) - lag j) i
  have step (i) : f (i+1) = f i + (cur (i+1) - lag i) := integral_step _ i
  have sh (i) : f (i+h) - f i = f (0+h) - f 0 := by
    apply flat (fun t => f (t+h) - f t) _ i
    intro t
    rw [show t+1+h = t+h+1 by omega, step, step t, hl,
      show t+h+1 = t+1+h by omega, hc, add_sub_add_right_eq_sub]
  refine ⟨⟨fun i j => f i - f j + cur j, ?_, ?_⟩, ?_, ?_⟩
  · intro i j
    have e (k) : f (k+h) = f (0+h) - f 0 + f k := sub_eq_iff_eq_add.mp (sh k)
    rw [e i, e j, hc, add_sub_add_left_eq_sub]
  · intro i j
    abel
  · intro i
    change f i - f (i+1) + cur (i+1) = lag i
    rw [step]
    abel
  · intro i
    exact (congrArg (· + cur i) (sub_self (f i))).trans (zero_add _)

abbrev World (h : ℤ) := Bool → Wave h

/-- Finite deterministic decision trees. Coordinates encode time, location
and parity. Any pauses and stopping decisions follow from past answers. -/
inductive Reader where
  | stop
  | query (b : Bool) (i j : ℤ) (next : K → Reader)

def Reader.trace (W : World h) : Reader → List (Bool × ℤ × ℤ × K)
  | .stop => []
  | .query b i j next =>
    (b,i,j,(W b).u i j) :: Reader.trace W (next ((W b).u i j))

def Reader.samples (W : World h) : Reader → Bool → Samples
  | .stop => fun _ _ _ => False
  | .query b i j next => fun p x y =>
    (b = p ∧ i = x ∧ j = y) ∨ Reader.samples W (next ((W b).u i j)) p x y

theorem Reader.trace_iff (r : Reader) (W V : World h) :
    r.trace W = r.trace V ↔ ∀ b, Agree (r.samples W b) (W b) (V b) := by
  induction r with
  | stop => simp [trace, samples, Agree]
  | query b i j next ih =>
    rw [trace, trace, List.cons.injEq]
    constructor
    · rintro ⟨e, et⟩
      have q : (W b).u i j = (V b).u i j :=
        congrArg (fun a : Bool × ℤ × ℤ × K => a.2.2.2) e
      rw [← q] at et
      intro p x y mem
      rw [samples] at mem
      rcases mem with ⟨rfl, rfl, rfl⟩ | m
      · exact q
      · exact (ih _).mp et p x y m
    · intro e
      have q : (W b).u i j = (V b).u i j := e b i j (by
        rw [samples]
        exact .inl ⟨rfl, rfl, rfl⟩)
      rw [← q]
      refine ⟨rfl, (ih _).mpr ?_⟩
      intro p x y m
      exact e p x y (by rw [samples]; exact .inr m)

/-- The attainable answers on a complete attained branch are a singleton or all of K. -/
theorem Reader.range_iff (r : Reader) (W : World h) (b : Bool) (x y : Vertex) (t : K) :
    (∃ V : World h, r.trace W = r.trace V ∧ (V b).gap x y = t) ↔
      (W b).gap x y = t ∨ ¬ Test h (r.samples W b) x y := by
  constructor
  · rintro ⟨V, eq, val⟩
    by_cases a : Test h (r.samples W b) x y
    · exact .inl ((a.fixed ((r.trace_iff W V).mp eq b)).trans val)
    · exact .inr a
  · rintro (e | bad)
    · exact ⟨W, rfl, e⟩
    · obtain ⟨Z, ez, z⟩ := all_values bad (W b) t
      let V : World h := fun p => if p = b then Z else W p
      refine ⟨V, (r.trace_iff W V).mpr ?_, by simpa [V] using z⟩
      intro p
      by_cases e : p = b
      · subst p
        simpa [V] using ez
      · intro i j _
        simp [V, e]

/-- Includes equality testing by taking the predicate of being zero. -/
theorem Reader.criterion {α : Sort*} (g : K → α) (nonconst : ∃ a b, g a ≠ g b)
    (r : Reader) (W : World h) (p : Bool) (x y : Vertex) :
    (∀ V : World h, r.trace W = r.trace V → g ((W p).gap x y) = g ((V p).gap x y)) ↔
      Test h (r.samples W p) x y := by
  refine ⟨fun e => ?_, fun a V eq => congrArg g (a.fixed ((r.trace_iff W V).mp eq p))⟩
  by_contra bad
  have fixed (t : K) : g ((W p).gap x y) = g t := by
    obtain ⟨V, eq, val⟩ := (r.range_iff W p x y t).mpr (.inr bad)
    exact (e V eq).trans (congrArg g val)
  obtain ⟨a, b, ne⟩ := nonconst
  exact ne ((fixed a).symm.trans (fixed b))

/-- A fixed previous slice contributes one edge for each lag coordinate. -/
theorem fixed_lag_iff (U : Wave h) (S : Samples) (x y : Vertex) :
    (∀ V : Wave h, (∀ i, U.u i (i+1) = V.u i (i+1)) → Agree S U V →
      U.gap x y = V.gap x y) ↔ Test h (fun i j => S i j ∨ j = i+1) x y := by
  rw [← gap_iff U]
  constructor
  · intro a V e
    exact a V (fun i => e _ _ (.inr rfl)) (fun i j m => e i j (.inl m))
  · intro a V lag e
    apply a V
    intro i j m
    rcases m with m | rfl
    · exact e i j m
    · exact lag i

section Example

def firstThree (i j : ℤ) : Prop :=
  (i = 0 ∧ j = -2) ∨ (i = 3 ∧ j = -2) ∨ (i = 5 ∧ j = -9)

def allFour (i j : ℤ) : Prop := firstThree i j ∨ (i = 9 ∧ j = -9)

private def drift : Potential 4 where
  p v := (((v.2 + (if v.1 then 0 else 2)) / 4 : ℤ) : K)
  d := 1
  turn b i := by
    have e (m : ℤ) : (i+4+m)/4 = (i+m)/4+1 := by omega
    change (((i+4+(if b then 0 else 2))/4 : ℤ) : K) =
      (((i+(if b then 0 else 2))/4 : ℤ) : K) + 1
    rw [e, Int.cast_add, Int.cast_one]

private def mask : Potential 4 where
  p v := if v.1 = false ∧ v.2 % 4 = 0 then 1 else 0
  d := 0
  turn b i := by simp

private def island : Potential 4 where
  p v := if v.2 % 4 = (if v.1 then 1 else 3) then 1 else 0
  d := 0
  turn b i := by simp

private theorem route {A : Samples} (a : A 0 (-2)) (b : A 3 (-2)) :
    Walk 4 A (L 0) (L (-1)) (0 + -0 + -1) := by
  have u : Walk 4 A (L (-1)) (L 3) 1 := Walk.turn true (-1)
  exact ((Walk.read a).join (Walk.read b).rev).join u.rev

theorem pair_free (a b : K) : ∃ U : Wave 4, U.u 0 0 = a ∧ U.u (-1) 0 = b := by
  obtain ⟨U, lag, cur⟩ := all_starts (h := 4) (fun _ => b) (fun _ => a)
    (fun _ => rfl) (fun _ => rfl)
  exact ⟨U, cur 0, lag (-1)⟩

/-- The fourth sample completes a cycle in a disconnected component.
It settles the contrast. Neither of the earlier readings is determined. -/
theorem remote_cycle :
    Linked 4 firstThree (L 0) (L (-1)) ∧
    ¬ Test 4 firstThree (L 0) (L (-1)) ∧
    ¬ Linked 4 allFour (L 0) (L 5) ∧
    Test 4 allFour (L 0) (L (-1)) ∧
    ¬ Test 4 allFour (L 0) (R 0) ∧
    ¬ Test 4 allFour (L (-1)) (R 0) := by
  have s : Silent firstThree drift := by
    intro i j e
    rcases e with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide
  have t : Silent allFour mask := by
    intro i j e
    rcases e with (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩) | ⟨rfl,rfl⟩ <;> decide
  have u : Silent allFour island := by
    intro i j e
    rcases e with (⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩) | ⟨rfl,rfl⟩ <;> decide
  have loop : Cycle 4 allFour := by
    have a : Walk 4 allFour (L 5) (L 9) 1 := Walk.turn true 5
    have b : allFour 9 (-9) := .inr ⟨rfl,rfl⟩
    have c : allFour 5 (-9) := .inl (.inr (.inr ⟨rfl,rfl⟩))
    exact ⟨_, _, (a.join (.read b)).join (Walk.read c).rev, by decide⟩
  refine ⟨(route (by simp [firstThree]) (by simp [firstThree])).link, ?_, ?_,
    ⟨_, route (by simp [allFour, firstThree]) (by simp [allFour, firstThree]), .inr loop⟩,
    ?_, ?_⟩
  · intro a
    exact (by decide : drift.p (L 0) ≠ drift.p (L (-1))) (a.equal drift s)
  · rintro ⟨w,a⟩
    have e := a.transfer island u
    rw [show island.d = 0 from rfl, mul_zero, add_zero] at e
    exact (by decide : island.p (L 5) ≠ island.p (L 0)) e
  · intro a
    exact (by decide : mask.p (L 0) ≠ mask.p (R 0)) (a.equal mask t)
  · intro a
    exact (by decide : mask.p (L (-1)) ≠ mask.p (R 0)) (a.equal mask t)

end Example
end L3

#print axioms L3.gap_iff
#print axioms L3.all_values
#print axioms L3.all_starts
#print axioms L3.Reader.range_iff
#print axioms L3.Reader.criterion
#print axioms L3.fixed_lag_iff
#print axioms L3.pair_free
#print axioms L3.remote_cycle
