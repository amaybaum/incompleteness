import Mathlib.Data.Int.ModEq
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Ring

/-!
# Response partitions for the centred rounded update

A comparison of two runs with a common selector displacement on both input slices.
The state at a tick includes the lag. The action considered here is the current
residue at one specified site and tick.
-/

namespace L2

abbrev q : ℤ := 65536
def centre (u : ℤ) := (u + 32768) % q - 32768
def drive (s : ℤ) := (s + 1) / 3
def native (s lag : ℤ) := centre (drive s - lag)
def err (s : ℤ) := 3 * drive s - s

theorem err_range (a b : ℤ) : -2 ≤ err b - err a ∧ err b - err a ≤ 2 := by
  unfold err drive
  omega

theorem local_balance (a b l m : ℤ) :
    3 * (native b m - native a l) ≡
      (b - a) + (-3) * (m - l) + (err b - err a) [ZMOD q] := by
  unfold native centre err Int.ModEq q
  omega

theorem cancel_scale (n : ℕ) {x y : ℤ} (h : 3 ^ n * x ≡ 3 ^ n * y [ZMOD q]) :
    x ≡ y [ZMOD q] := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    apply ih
    have inv : (43691 : ℤ) * 3 ≡ 1 [ZMOD q] := by decide
    rw [pow_succ', mul_assoc, mul_assoc] at h
    have hh := h.mul_left 43691
    simp only [← mul_assoc 43691 (3 : ℤ)] at hh
    simpa using ((inv.mul_right (3^n * x)).symm.trans (hh.trans (inv.mul_right (3^n * y))))

/-- A cyclic interval specified by an integer start and a width. -/
structure Box where
  lo : ℤ
  width : ℤ

def Fits (b : Box) (z : ℤ) : Prop :=
  ∃ k : ℤ, 0 ≤ k ∧ k ≤ b.width ∧ z ≡ b.lo + k [ZMOD q]

def point (x : ℤ) : Box := ⟨x, 0⟩

instance : Add Box := ⟨fun x y => ⟨x.lo + y.lo, x.width + y.width⟩⟩
def times (a : ℤ) (b : Box) : Box := ⟨a * b.lo, a * b.width⟩
def lagBox (b : Box) : Box := ⟨-3 * (b.lo + b.width), 3 * b.width⟩

theorem Fits.add {b c : Box} {x y : ℤ} (h : Fits b x) (k : Fits c y) :
    Fits (b + c) (x + y) := by
  obtain ⟨i, hi, hi', hu⟩ := h
  obtain ⟨j, hj, hj', hv⟩ := k
  change Fits ⟨b.lo + c.lo, b.width + c.width⟩ _
  refine ⟨i+j, add_nonneg hi hj, add_le_add hi' hj', ?_⟩
  rw [show (b.lo + c.lo) + (i+j) = b.lo + i + (c.lo + j) by omega]
  exact hu.add hv

theorem Fits.times {b : Box} {x a : ℤ} (h : Fits b x) (ha : 0 ≤ a) :
    Fits (L2.times a b) (a * x) := by
  obtain ⟨i, hi, hi', hu⟩ := h
  refine ⟨a*i, Int.mul_nonneg ha hi, Int.mul_le_mul_of_nonneg_left hi' ha, ?_⟩
  simpa only [L2.times, mul_add] using hu.mul_left a

theorem Fits.lag {b : Box} {x : ℤ} (h : Fits b x) : Fits (lagBox b) (-3 * x) := by
  obtain ⟨i, hi, hi', hu⟩ := h
  refine ⟨3 * (b.width - i), by omega, ?_, ?_⟩
  · change _ ≤ 3 * b.width
    omega
  · have eqn : (lagBox b).lo + 3 * (b.width - i) = -3 * (b.lo + i) := by
      simp only [lagBox]
      omega
    rw [eqn]
    exact hu.mul_left _

theorem Fits.transfer {b : Box} {x y : ℤ} (h : Fits b x) (e : y ≡ x [ZMOD q]) :
    Fits b y := by
  obtain ⟨i, hi, hi', hu⟩ := h
  exact ⟨i, hi, hi', e.trans hu⟩

variable {X : Type}

structure Neighbours (X : Type) where
  a : X → X
  b : X → X
  c : X → X
  d : X → X
  e : X → X
  f : X → X

def six {V : Type} [Add V] (p : Neighbours X) (v : X → V) (x : X) : V :=
  v (p.a x) + v (p.b x) + v (p.c x) + v (p.d x) + v (p.e x) + v (p.f x)

structure State (X V : Type) where
  lag : X → V
  now : X → V

def step (p : Neighbours X) (z : State X ℤ) : State X ℤ :=
  ⟨z.now, fun x => native (six p z.now x) (z.lag x)⟩

def run (p : Neighbours X) (z : State X ℤ) : ℕ → State X ℤ
  | 0 => z
  | n+1 => step p (run p z n)

/-- Uniform over the scored backgrounds. Both slots may carry the selector. -/
def Matched (d u v : State X ℤ) : Prop :=
  ∀ x, (v.lag x - u.lag x ≡ d.lag x [ZMOD q]) ∧ (v.now x - u.now x ≡ d.now x [ZMOD q])

def residual (p : Neighbours X) (u v : State X ℤ) (t : ℕ) (x : X) : ℤ :=
  err (six p (run p v t).now x) - err (six p (run p u t).now x)

/-- One may narrow these intervals by an independently established support restriction. -/
def Covers (p : Neighbours X) (u v : State X ℤ) (E : ℕ → X → Box) :=
  ∀ t x, Fits (E t x) (residual p u v t x)

def full (_ : ℕ) (_ : X) : Box := ⟨-2, 4⟩

theorem covers_full (p : Neighbours X) (u v : State X ℤ) : Covers p u v full := by
  intro t x
  have h : -2 ≤ residual p u v t x ∧ residual p u v t x ≤ 2 := err_range _ _
  refine ⟨residual p u v t x + 2, by omega, ?_, ?_⟩
  · change _ ≤ 4
    omega
  · change _ ≡ -2 + _ [ZMOD q]
    rw [show -2 + (residual p u v t x + 2) = residual p u v t x by omega]

def advance (p : Neighbours X) (b : State X Box) (n : ℕ) (E : X → Box) : State X Box :=
  ⟨fun x => times 3 (b.now x),
   fun x => six p b.now x + lagBox (b.lag x) + times (3^n) (E x)⟩

def envelope (p : Neighbours X) (d : State X ℤ) (E : ℕ → X → Box) : ℕ → State X Box
  | 0 => ⟨fun x => point (d.lag x), fun x => point (d.now x)⟩
  | n+1 => advance p (envelope p d E n) n (E n)

theorem sum_fits (p : Neighbours X) (x : X) (b : X → Box) (u v : X → ℤ) (a : ℤ)
    (h : ∀ y, Fits (b y) (a * (v y - u y))) :
    Fits (six p b x) (a * (six p v x - six p u x)) := by
  have eqn : a * (six p v x - six p u x) = six p (fun y => a * (v y - u y)) x := by
    unfold six
    ring
  rw [eqn]
  exact (((((h _).add (h _)).add (h _)).add (h _)).add (h _)).add (h _)

/-- All matches propagate through the same intervals. Repeated or shared
    neighbours are allowed. Each lag carries the same scale as its current. -/
theorem propagate (p : Neighbours X) {d u v : State X ℤ} (hm : Matched d u v)
    {E : ℕ → X → Box} (he : Covers p u v E) (n : ℕ) :
    ∀ x, Fits ((envelope p d E n).lag x) (3^n * ((run p v n).lag x - (run p u n).lag x)) ∧
         Fits ((envelope p d E n).now x) (3^n * ((run p v n).now x - (run p u n).now x)) := by
  induction n with
  | zero =>
    intro x
    constructor
    · exact ⟨0, le_rfl, le_rfl, by simpa [envelope, point, run] using (hm x).1⟩
    · exact ⟨0, le_rfl, le_rfl, by simpa [envelope, point, run] using (hm x).2⟩
  | succ n ih =>
    intro x
    rw [envelope, run, run, pow_succ', mul_assoc, mul_assoc]
    constructor
    · exact (ih x).2.times (by decide : (0 : ℤ) ≤ 3)
    · have hsum := sum_fits p x _ _ _ _ (fun y => (ih y).2)
      have he' := (he n x).times (Int.pow_nonneg (m := n) (by decide : (0 : ℤ) ≤ 3))
      apply ((hsum.add (ih x).1.lag).add he').transfer
      have h := (local_balance (six p (run p u n).now x) (six p (run p v n).now x)
        ((run p u n).lag x) ((run p v n).lag x)).mul_left (3^n)
      simp only [mul_add, mul_left_comm (3^n) (3 : ℤ), mul_left_comm (3^n) (-3 : ℤ)] at h
      exact h

theorem width_one (p : Neighbours X) (d : State X ℤ) (x : X) :
    ((envelope p d full 1).now x).width = 4 := by rfl

theorem width_two (p : Neighbours X) (d : State X ℤ) (x : X) :
    ((envelope p d full 2).now x).width = 36 := by rfl

/-- Distinct physical symbols remain distinct after centring or uncentring. -/
def Separate {A : Type} (f : A → ℤ) : Prop :=
  ∀ a b, f a ≡ f b [ZMOD q] → a = b

theorem scaled {A : Type} {f : A → ℤ} (hf : Separate f) (n : ℕ) :
    Separate (fun a => 3 ^ n * f a) :=
  fun a b h => hf a b (cancel_scale n h)

theorem count_interval {A : Type} [Fintype A] [Nonempty A]
    (g : A → ℤ) (inj : Function.Injective g) (l h : ℤ)
    (low : ∀ a, l ≤ g a) (high : ∀ a, g a ≤ h) : (Fintype.card A : ℤ) ≤ h - l + 1 := by
  let z (a : A) : Fin ((h - l + 1).toNat) :=
    ⟨(g a - l).toNat, by have := low a; have := high a; omega⟩
  have inj' : Function.Injective z := by
    intro a b eqn
    apply inj
    have h₁ := low a
    have h₂ := low b
    have heq : (g a - l).toNat = (g b - l).toNat := congrArg Fin.val eqn
    omega
  have hc := Fintype.card_le_of_injective z inj'
  rw [Fintype.card_fin] at hc
  obtain ⟨a⟩ := ‹Nonempty A›
  have := low a
  have := high a
  omega

theorem count_symbols {A : Type} [Fintype A] [Nonempty A] (f : A → ℤ) (b : Box)
    (hf : Separate f) (hb : ∀ a, Fits b (f a)) :
    (Fintype.card A : ℤ) ≤ b.width + 1 := by
  let r a := (hb a).choose
  have hr (a) : 0 ≤ r a ∧ r a ≤ b.width ∧ f a ≡ b.lo + r a [ZMOD q] := (hb a).choose_spec
  have inj : Function.Injective r := by
    intro x y h
    have h' := (hr x).2.2
    rw [h] at h'
    exact hf _ _ (h'.trans (hr y).2.2.symm)
  simpa using count_interval r inj 0 b.width (fun a => (hr a).1) (fun a => (hr a).2.1)

/-- One representative per distinct second response from a fixed first-response fibre. -/
theorem fibre {A : Type} [Fintype A] [Nonempty A] (p : Neighbours X) (x : X) (n : ℕ)
    (d : State X ℤ) (u v : A → State X ℤ) (E : ℕ → X → Box) (k : ℤ)
    (hm : ∀ a, Matched d (u a) (v a)) (he : ∀ a, Covers p (u a) (v a) E)
    (fixed : ∀ a, (run p (u a) n).now x ≡ k [ZMOD q])
    (sep : Separate (fun a => (run p (v a) n).now x)) :
    (Fintype.card A : ℤ) ≤ ((envelope p d E n).now x).width + 1 := by
  apply count_symbols (fun a => 3^n * ((run p (v a) n).now x - k))
  · apply scaled
    intro a b h
    exact sep _ _ (Int.ModEq.add_right_cancel' (-k) (by simpa [sub_eq_add_neg] using h))
  · intro a
    exact (propagate p (hm a) (he a) n x).2.transfer (((fixed a).symm.sub_left _).mul_left _)

/-! Sharpness on a single update star. The centre has index 6. -/
def star : Neighbours (Fin 7) :=
  ⟨fun _ => 0, fun _ => 1, fun _ => 2, fun _ => 3, fun _ => 4, fun _ => 5⟩

def base (i : Fin 5) (x : Fin 7) : ℤ :=
  if x = 0 then (if i = 4 then 32767 else 32766)
  else if x = 1 then (if i < 2 then 32766 else 32767)
  else if x = 2 ∧ (i = 1 ∨ i = 3) then 2
  else 0

def pulse : State (Fin 7) ℤ := ⟨fun _ => 0, fun x => if x < 2 then 1 else 0⟩
def quiet (i : Fin 5) : State (Fin 7) ℤ :=
  ⟨fun x => if x = 6 then drive (six star (base i) x) else 0, base i⟩
def loud (i : Fin 5) : State (Fin 7) ℤ :=
  ⟨(quiet i).lag, fun x => centre (base i x + pulse.now x)⟩

theorem sharp_five :
    (∀ i, Matched pulse (quiet i) (loud i)) ∧
    (∀ i, (run star (quiet i) 1).now 6 = 0) ∧
    Separate (fun i => (run star (loud i) 1).now 6) := by
  unfold Matched Separate
  decide

section Cross

variable {A B : Type} [Fintype A] [Fintype B] [Nonempty A] [Nonempty B]

/-- The scaled difference table lifts to an additive integer table when
    less than half the circle is used. Choose a minimum in a column,
    then a maximum in that row. The latter is still a column minimum. -/
theorem cross (f : A → ℤ) (g : B → ℤ) (box : Box)
    (hf : Separate f) (hg : Separate g)
    (small : 2 * box.width < q)
    (fit : ∀ a b, Fits box (g b - f a)) :
    (Fintype.card A : ℤ) + Fintype.card B ≤ box.width + 2 := by
  let r a b := (fit a b).choose
  have hr (a b) : 0 ≤ r a b ∧ r a b ≤ box.width ∧
      g b - f a ≡ box.lo + r a b [ZMOD q] := (fit a b).choose_spec
  have rect (a c : A) (b d : B) : r a b + r c d = r a d + r c b := by
    have h := (hr a b).2.2.add (hr c d).2.2
    rw [show g b - f a + (g d - f c) = g d - f a + (g b - f c) by omega] at h
    obtain ⟨k, hk⟩ := Int.modEq_iff_add_fac.mp (h.symm.trans ((hr a d).2.2.add (hr c b).2.2))
    have h₁ := hr a b
    have h₂ := hr c d
    have h₃ := hr a d
    have h₄ := hr c b
    unfold q at hk small
    omega
  let b₀ : B := Classical.choice ‹Nonempty B›
  obtain ⟨i, _, hmin⟩ := Finset.univ.exists_min_image (fun a => r a b₀) Finset.univ_nonempty
  obtain ⟨j, _, hmax⟩ := Finset.univ.exists_max_image (r i) Finset.univ_nonempty
  have left (a : A) : r i j ≤ r a j := by
    have := hmin a (Finset.mem_univ a)
    have := rect a i j b₀
    omega
  have right (b : B) : r i b ≤ r i j := hmax b (Finset.mem_univ b)
  have injA : Function.Injective (fun a => r a j) := by
    intro a c heq
    change r a j = r c j at heq
    have h := (hr a j).2.2
    rw [heq] at h
    apply hf
    apply Int.neg_modEq_neg.mp
    exact Int.ModEq.add_left_cancel' (g j)
      (by simpa [sub_eq_add_neg] using h.trans (hr c j).2.2.symm)
  have injB : Function.Injective (r i) := by
    intro b d heq
    have h := (hr i b).2.2
    rw [heq] at h
    apply hg
    exact Int.ModEq.add_right_cancel' (-f i)
      (by simpa [sub_eq_add_neg] using h.trans (hr i d).2.2.symm)
  have ca := count_interval _ injA (r i j) box.width left (fun a => (hr a j).2.1)
  have cb := count_interval _ injB 0 (r i j) (fun b => (hr i b).1) right
  omega

/-- Both requests must act correctly for every pair. Codes may differ. -/
theorem selector (p : Neighbours X) (x : X) (n : ℕ)
    (d : State X ℤ) (u v : A → B → State X ℤ) (E : ℕ → X → Box)
    (f : A → ℤ) (g : B → ℤ) (hf : Separate f) (hg : Separate g)
    (hm : ∀ a b, Matched d (u a b) (v a b)) (he : ∀ a b, Covers p (u a b) (v a b) E)
    (small : 2 * ((envelope p d E n).now x).width < q)
    (first : ∀ a b, (run p (u a b) n).now x ≡ f a [ZMOD q])
    (second : ∀ a b, (run p (v a b) n).now x ≡ g b [ZMOD q]) :
    (Fintype.card A : ℤ) + Fintype.card B ≤ ((envelope p d E n).now x).width + 2 := by
  apply cross _ _ _ (scaled hf n) (scaled hg n) small
  intro a b
  rw [← mul_sub]
  exact (propagate p (hm a b) (he a b) n x).2.transfer
    (((second a b).symm.sub (first a b).symm).mul_left _)

/-- A fixed integer shift of the sum suffices. The lag shift may wrap. -/
theorem fixed_sum {a b l m D L : ℤ} (hs : b - a = D) (hl : m - l ≡ L [ZMOD q]) :
    Fits ⟨D / 3 - L, 1⟩ (native b m - native a l) := by
  refine ⟨drive b - drive a - D / 3, ?_, ?_, ?_⟩
  · unfold drive
    omega
  · change _ ≤ 1
    unfold drive
    omega
  · change _ ≡ D / 3 - L + _ [ZMOD q]
    unfold native centre
    unfold Int.ModEq q at *
    omega

/-- One-step obstruction for independently prepared setting carriers. -/
theorem separated_origin (p : Neighbours X) (x : X) (u v : A → B → State X ℤ)
    (D L : ℤ) (f : A → ℤ) (g : B → ℤ) (hf : Separate f) (hg : Separate g)
    (hs : ∀ a b, six p (v a b).now x - six p (u a b).now x = D)
    (hl : ∀ a b, (v a b).lag x - (u a b).lag x ≡ L [ZMOD q])
    (first : ∀ a b, (step p (u a b)).now x ≡ f a [ZMOD q])
    (second : ∀ a b, (step p (v a b)).now x ≡ g b [ZMOD q]) :
    (Fintype.card A : ℤ) + Fintype.card B ≤ 3 := by
  apply cross f g ⟨D / 3 - L, 1⟩ hf hg (by change 2 * (1 : ℤ) < q; decide)
  intro a b
  exact (fixed_sum (hs a b) (hl a b)).transfer ((second a b).symm.sub (first a b).symm)

end Cross

/-! An arithmetic control with data on the two selector sites. -/

def code (i : Fin 3) : ℤ := centre (-21845 * i.val)
def offset : State (Fin 7) ℤ :=
  ⟨fun _ => 0, fun x => if x = 0 then 1 else if x = 1 then -1 else 0⟩

def mixed (a b : Fin 3) (x : Fin 7) : ℤ :=
  let j := (b.val : ℤ) - a.val
  if x = 0 then (if j = 1 ∨ j = -2 then 32767 else 32766)
  else if x = 1 then (if j = 2 ∨ j = -1 then -32768 else -32767)
  else if x = 2 ∧ (j = -2 ∨ j = -1) then 2
  else 0

def off (a b : Fin 3) : State (Fin 7) ℤ :=
  ⟨fun x => if x = 6 then centre (drive (six star (mixed a b) x) - code a) else 0,
   mixed a b⟩
def on (a b : Fin 3) : State (Fin 7) ℤ :=
  ⟨(off a b).lag, fun x => centre (mixed a b x + offset.now x)⟩

theorem mixed_three :
    Separate code ∧
    (∀ a b, Matched offset (off a b) (on a b)) ∧
    (∀ a b, (step star (off a b)).now 6 = code a) ∧
    (∀ a b, (step star (on a b)).now 6 = code b) ∧
    (six star (on 0 0).now 6 - six star (off 0 0).now 6 ≠
     six star (on 0 1).now 6 - six star (off 0 1).now 6) := by
  unfold Matched Separate
  decide

/-! The two inputs are retained on the lag slice at ports 3 and 4.
The centre also has minus the first input in its lag and a neighbour
has a precomputed exclusive or. The setting occupies port 0 alone.
Parity below is a test on raw effects. There is no downstream reader here. -/

def stock (a b k : Fin 2) : State (Fin 7) ℤ :=
  ⟨fun x => if x = 6 then -(a.val : ℤ) else if x = 3 then a.val else if x = 4 then b.val else 0,
   fun x => if x = 0 then k.val else if x = 1 ∧ a ≠ b then 1 else 0⟩

def effect (a b k : Fin 2) := (step star (stock a b k)).now 6

theorem parity_control :
    (∀ a b k, (stock a b k).lag 3 = a.val ∧ (stock a b k).lag 4 = b.val) ∧
    (∀ a b, six star (stock a b 1).now 6 - six star (stock a b 0).now 6 = 1 ∧
      (stock a b 1).lag 6 - (stock a b 0).lag 6 = 0) ∧
    (∀ a b, effect a b 0 = a.val ∧ effect a b 0 % 2 = a.val ∧ effect a b 1 % 2 = b.val) ∧
    (∀ a, effect a 0 1 ≠ effect a 1 1) ∧ effect 0 0 1 = 0 ∧ effect 1 0 1 = 2 := by
  decide

#print axioms local_balance
#print axioms cancel_scale
#print axioms covers_full
#print axioms propagate
#print axioms width_one
#print axioms width_two
#print axioms fibre
#print axioms sharp_five
#print axioms cross
#print axioms selector
#print axioms fixed_sum
#print axioms separated_origin
#print axioms mixed_three
#print axioms parity_control

end L2
