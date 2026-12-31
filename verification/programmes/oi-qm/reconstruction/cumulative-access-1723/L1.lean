import Std

/-!
# Common feedback on a family of attained marks

Binary reversible networks with arbitrary ready bits and retained garbage.
The two outputs of a gate can be exchanged by composing with a swap.
A wire expression describes the first output of a finite computation.
-/

namespace L1

structure Gate where
  run : Bool × Bool → Bool × Bool
  rev : ∀ x y, run x = run y → x = y

def cnot : Gate where
  run p := (p.1 ^^ p.2, p.2)
  rev := by
    intro ⟨a,b⟩ ⟨c,d⟩
    revert a b c d
    decide

theorem acquire (x : Bool) : cnot.run (false, x) = (x, x) := by
  cases x <;> rfl

private theorem balance :
    ∀ a b c d : Bool × Bool,
    a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    (a.1 ^^ b.1) = (c.1 ^^ d.1) := by
  intro ⟨a,b⟩ ⟨c,d⟩ ⟨e,f⟩ ⟨g,h⟩
  revert a b c d e f g h
  decide

private theorem shape :
    ∀ a b c d x y : Bool, (a ^^ b) = (c ^^ d) →
    (if x then (if y then d else c) else (if y then b else a)) =
      ((a ^^ (x && (a ^^ c))) ^^ (y && (a ^^ b))) := by decide

theorem affine (g : Gate) :
    ∃ a b c : Bool, ∀ p q : Bool, (g.run (p, q)).1 =
      ((a ^^ (p && b)) ^^ (q && c)) := by
  have inj : ∀ {u v}, u ≠ v → g.run u ≠ g.run v := fun h he => h (g.rev _ _ he)
  have h := balance (g.run (false,false)) (g.run (false,true))
    (g.run (true,false)) (g.run (true,true))
    (inj (by decide)) (inj (by decide)) (inj (by decide))
    (inj (by decide)) (inj (by decide)) (inj (by decide))
  refine ⟨(g.run (false,false)).1, (g.run (false,false)).1 ^^ (g.run (true,false)).1,
    (g.run (false,false)).1 ^^ (g.run (false,true)).1, ?_⟩
  intro p q
  have hs := shape _ _ _ _ p q h
  cases p <;> cases q <;> exact hs

abbrev Index (n : Nat) := Fin (n + n)

inductive Start (n : Nat) where
  | low
  | high
  | single (i : Index n)
  deriving DecidableEq

open Start
abbrev Row (n : Nat) := Start n → Bool
variable {n : Nat}

def pulse (s t : Start n) : Bool := decide (s = t)

/-- The entire mark retained on start t consists of all mark i t. -/
def mark (i : Index n) (t : Start n) := pulse (.single i) t ^^ pulse .high t

def total {α : Type} (xs : List α) (f : α → Bool) : Bool :=
  match xs with
  | [] => false
  | x :: ys => f x ^^ total ys f

def defect (f : Row n) : Bool :=
  (f .low ^^ f .high) ^^ total (List.finRange (n+n)) (fun i => f (.single i))

private theorem shuffle : ∀ a b c d : Bool,
    ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by decide

private theorem total_xor {α : Type} (xs : List α) (f g : α → Bool) :
    total xs (fun i => f i ^^ g i) = (total xs f ^^ total xs g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [total, ih, total, total, shuffle]

theorem defect_xor (f g : Row n) :
    defect (fun t => f t ^^ g t) = (defect f ^^ defect g) := by
  unfold defect
  simp only [total_xor]
  rw [shuffle (f .low) (g .low), shuffle]

private theorem total_zero {α : Type} (xs : List α) :
    total xs (fun _ => false) = false := by
  induction xs with
  | nil => rfl
  | cons a xs ih => rw [total, ih]; rfl

private theorem total_const {α : Type} (xs : List α) (b : Bool) :
    total xs (fun _ => b) = (if xs.length % 2 = 0 then false else b) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [total, ih, List.length_cons]
    split <;> split <;> first | omega | cases b <;> rfl

theorem defect_const (b : Bool) : defect (n := n) (fun _ => b) = false := by
  unfold defect
  rw [total_const, List.length_finRange, if_pos (by omega), Bool.xor_self]
  rfl

private theorem total_hit {α : Type} [DecidableEq α] (xs : List α) (a : α)
    (h : xs.Nodup) (f : α → Bool) :
    total xs (fun i => if a = i then f i else false) =
      (if a ∈ xs then f a else false) := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    obtain ⟨hx, hs⟩ := List.nodup_cons.mp h
    rw [total, ih hs]
    by_cases ha : a = x
    · subst x
      simp [hx]
    · simp [ha]

theorem defect_pulse (s : Start n) : defect (pulse s) = true := by
  cases s with
  | low => simp [defect, pulse, total_zero]
  | high => simp [defect, pulse, total_zero]
  | single a =>
    have h := total_hit (List.finRange (n+n)) a (List.nodup_finRange _) (fun _ => true)
    simpa [pulse, defect, List.mem_finRange] using h

theorem defect_mark (i : Index n) : defect (mark i) = false := by
  unfold mark
  rw [defect_xor, defect_pulse, defect_pulse]
  rfl

/-- Extra inputs can be arbitrary returned or preloaded rows. -/
inductive Wire (extra : Row n → Prop) : Row n → Prop where
  | fixed (b : Bool) : Wire extra (fun _ => b)
  | fresh (i : Index n) : Wire extra (mark i)
  | aux {f} : extra f → Wire extra f
  | update (g : Gate) {f h} : Wire extra f → Wire extra h →
      Wire extra (fun t => (g.run (f t, h t)).1)

variable {extra : Row n → Prop} {f g : Row n}

theorem Wire.add (hf : Wire extra f) (hg : Wire extra g) :
    Wire extra (fun t => f t ^^ g t) := .update cnot hf hg

private theorem masked {f : Row n} (hf : defect f = false) (b : Bool) :
    defect (fun t => f t && b) = false := by
  cases b
  · simpa using defect_const (n := n) false
  · simpa using hf

theorem Wire.even (hf : Wire extra f)
    (he : ∀ h, extra h → defect h = false) : defect f = false := by
  induction hf with
  | fixed b => exact defect_const b
  | fresh i => exact defect_mark i
  | aux hh => exact he _ hh
  | update gate hx hy ihx ihy =>
    obtain ⟨a,b,c,ha⟩ := affine gate
    simp only [ha, defect_xor, defect_const, masked ihx, masked ihy]
    rfl

/-- Interpolate the low and single starts by copies and controlled toggles. -/
def fit (f : Row n) (t : Start n) :=
  f .low ^^ total (List.finRange (n+n))
    (fun i => if mark i t then (f .low ^^ f (.single i)) else false)

private theorem Wire.sum (xs : List (Index n)) (terms : Index n → Row n)
    (h : ∀ i, Wire extra (terms i)) :
    Wire extra (fun t => total xs (fun i => terms i t)) := by
  induction xs with
  | nil => exact .fixed false
  | cons a xs ih => exact (h a).add ih

theorem fit_wire (f : Row n) : Wire extra (fit f) := by
  apply (Wire.fixed (extra := extra) (f .low)).add
  apply Wire.sum _ (fun i t => if mark i t then (f .low ^^ f (.single i)) else false)
  intro i
  cases h : f .low ^^ f (.single i)
  · simpa using Wire.fixed (extra := extra) false
  · simpa using Wire.fresh (extra := extra) i

private theorem fit_low (f : Row n) : fit f .low = f .low := by
  simp [fit, mark, pulse, total_zero]

private theorem fit_single (f : Row n) (a : Index n) :
    fit f (.single a) = f (.single a) := by
  have h := total_hit (List.finRange (n+n)) a (List.nodup_finRange _)
    (fun i => f .low ^^ f (.single i))
  rw [if_pos (List.mem_finRange a)] at h
  simp only [fit, mark, pulse, Start.single.injEq, reduceCtorEq, decide_false,
    Bool.xor_false, decide_eq_true_eq]
  rw [show (fun i : Index n => if i = a then f .low ^^ f (.single i) else false) =
       (fun i => if a = i then f .low ^^ f (.single i) else false) by simp [eq_comm], h]
  rw [← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]

theorem fit_exact (h : defect f = false) : fit f = f := by
  have he : defect (fit f) = defect f := by
    rw [h]
    exact (fit_wire (extra := fun _ => False) f).even (by simp)
  unfold defect at he
  simp only [fit_low, fit_single, Bool.xor_left_inj, Bool.xor_right_inj] at he
  funext s
  cases s with
  | low => exact fit_low f
  | high => exact he
  | single a => exact fit_single f a

theorem even_wire (h : defect f = false) : Wire extra f :=
  fit_exact h ▸ fit_wire f

/-- With retained marks a single odd auxiliary row suffices for all tasks. -/
theorem repair (hg : Wire extra g) (ho : defect g = true) (f : Row n) : Wire extra f := by
  cases h : defect f with
  | false => exact even_wire h
  | true =>
    have he : defect (fun t => f t ^^ g t) = false := by
      rw [defect_xor, ho, h]
      rfl
    have hw := (even_wire he).add hg
    simpa only [Bool.xor_assoc, Bool.xor_self, Bool.xor_false] using hw

theorem executable :
    Wire extra f ↔ defect f = false ∨ ∃ h, extra h ∧ defect h = true := by
  constructor
  · intro hf
    by_cases h : ∃ x, extra x ∧ defect x = true
    · exact .inr h
    left
    apply hf.even
    intro x hx
    cases hd : defect x with
    | false => rfl
    | true => exact False.elim (h ⟨x,hx,hd⟩)
  · rintro (h | ⟨_,hx,ho⟩)
    · exact even_wire h
    · exact repair (.aux hx) ho f

/-- Delete any one scored start. The admissible networks do not change. -/
theorem every_deletion (extra : Row n → Prop) (f : Row n) (s : Start n) :
    ∃ w, Wire extra w ∧ ∀ t, t ≠ s → w t = f t := by
  cases h : defect f with
  | false => exact ⟨f, even_wire h, fun _ _ => rfl⟩
  | true =>
    refine ⟨fun t => f t ^^ pulse s t, even_wire ?_, ?_⟩
    · rw [defect_xor, defect_pulse, h]
      rfl
    · intro t ht
      simp [pulse, Ne.symm ht]

/-- All-high action on the common support without an odd helper. -/
theorem no_common (he : ∀ h, extra h → defect h = false) :
    ¬ Wire extra (pulse .high) := by
  intro hw
  have h := hw.even he
  rw [defect_pulse] at h
  contradiction

/-! A circuit realization using a fresh bank and a single clean actuator. -/

abbrev Bank (n : Nat) := Index n → Bool

def source (s : Start n) : Bank n := fun i => mark i s

def pickup (x r : Bank n) : Bank n := fun i => (cnot.run (r i, x i)).1

theorem pickup_twice (x r : Bank n) : pickup x (pickup x r) = r := by
  funext i
  simp [pickup, cnot]

theorem pickup_zero (x : Bank n) : pickup x (fun _ => false) = x := by
  funext i
  simp [pickup, acquire]

private theorem other (i : Index n) : ∃ j : Index n, i ≠ j := by
  have hi := i.isLt
  by_cases hz : i.val = 0
  · exact ⟨⟨1, by omega⟩, fun e => by have := congrArg Fin.val e; simp [hz] at this⟩
  · exact ⟨⟨0, by omega⟩, fun e => hz (congrArg Fin.val e)⟩

theorem distinct (hn : 0 < n) (s t : Start n) (e : source s = source t) : s = t := by
  have ext : ∀ i, mark i s = mark i t := fun i => congrFun e i
  have a := ext ⟨0, by omega⟩
  cases s <;> cases t
  · rfl
  · simp [mark, pulse] at a
  · rename_i j
    have := ext j
    simp [mark, pulse] at this
  · simp [mark, pulse] at a
  · rfl
  · rename_i j
    obtain ⟨k,hk⟩ := other j
    have := ext k
    simp [mark, pulse, Ne.symm hk] at this
  · rename_i j
    have := ext j
    simp [mark, pulse] at this
  · rename_i j
    obtain ⟨k,hk⟩ := other j
    have := ext k
    simp [mark, pulse, Ne.symm hk] at this
  · rename_i i j
    have := ext i
    simpa [mark, pulse] using this

theorem all_high (hn : 0 < n) (t : Start n) :
    pulse .high t = true ↔ ∀ i, source t i = true := by
  simp only [pulse, decide_eq_true_eq]
  constructor
  · rintro rfl i
    simp [source, mark, pulse]
  · intro h
    apply distinct hn
    funext i
    rw [h i]
    simp [source, mark, pulse]

/-- Compile-time Booleans select an identity, flip or controlled toggle. -/
inductive Tap (n : Nat) where
  | flip (use : Bool)
  | sense (i : Index n) (use : Bool)
  | helper

def signal (x : Bank n) (h : Bool) : Tap n → Bool
  | .flip b => b
  | .sense i b => if x i then b else false
  | .helper => h

/-- Each instruction operates in place and leaves all controls intact. -/
def tick (op : Tap n) (x : Bank n) (h o : Bool) := signal x h op ^^ o

theorem tick_twice (op : Tap n) (x : Bank n) (h o : Bool) :
    tick op x h (tick op x h o) = o := by
  rw [tick, tick, ← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]

/-- Execute from the right. The only changing bit is the actuator. -/
def drive (w : List (Tap n)) (x : Bank n) (h o : Bool) : Bool :=
  match w with
  | [] => o
  | op :: ws => tick op x h (drive ws x h o)

private theorem drive_total (w : List (Tap n)) (x : Bank n) (h : Bool) :
    drive w x h false = total w (signal x h) := by
  induction w with
  | nil => rfl
  | cons op ws ih => rw [drive, ih, total, tick]

def synth (f : Row n) : List (Tap n) :=
  .flip (f .low) :: (List.finRange (n+n)).map
    (fun i => .sense i (f .low ^^ f (.single i)))

private theorem total_map {α β : Type} (xs : List α) (p : α → β) (f : β → Bool) :
    total (xs.map p) f = total xs (fun i => f (p i)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => rw [List.map_cons, total, total, ih]

theorem synth_ok (f : Row n) (t : Start n) (h : Bool) :
    drive (synth f) (source t) h false = fit f t := by
  rw [drive_total, synth, total, total_map]
  rfl

private theorem signal_wire (op : Tap n) (hg : Wire extra g) :
    Wire extra (fun t => signal (source t) (g t) op) := by
  cases op with
  | flip b => exact .fixed b
  | helper => exact hg
  | sense i b =>
    cases b
    · simpa [signal] using Wire.fixed (extra := extra) false
    · have e : (fun t => signal (source t) (g t) (.sense i true)) = mark i := by
        funext t
        exact (show ∀ z : Bool, (if z then true else false) = z by decide) (source t i)
      rw [e]
      exact .fresh i

private theorem drive_wire (w : List (Tap n)) (hg : Wire extra g) :
    Wire extra (fun t => drive w (source t) (g t) false) := by
  induction w with
  | nil => exact .fixed false
  | cons op ws ih => exact (signal_wire op hg).add ih

/-- Exactly the same tasks can be performed by a short in-place program.
    The constant-false helper stands for an unused line. -/
theorem compile_iff :
    Wire extra f ↔ ∃ (w : List (Tap n)) (h : Row n),
      w.length ≤ n + n + 2 ∧ (h = (fun _ => false) ∨ extra h) ∧
      ∀ t, drive w (pickup (source t) (fun _ => false)) (h t) false = f t := by
  simp only [pickup_zero]
  constructor
  · intro hw
    cases hf : defect f with
    | false =>
      refine ⟨synth f, fun _ => false, ?_, .inl rfl, ?_⟩
      · simp [synth]
      · intro t
        rw [synth_ok, fit_exact hf]
    | true =>
      have hex := executable.mp hw
      rw [hf] at hex
      obtain ⟨h,hx,ho⟩ := hex.resolve_left (by decide)
      have hz : defect (fun t => h t ^^ f t) = false := by
        rw [defect_xor, ho, hf]
        rfl
      refine ⟨.helper :: synth (fun t => h t ^^ f t), h, ?_, .inr hx, ?_⟩
      · simp [synth]
      · intro t
        rw [drive, synth_ok, fit_exact hz, tick, signal]
        rw [← Bool.xor_assoc, Bool.xor_self, Bool.false_xor]
  · rintro ⟨w,h,_,hh,hw⟩
    have hg : Wire extra h := by
      rcases hh with rfl | aux
      · exact .fixed false
      · exact .aux aux
    exact (show (fun t => drive w (source t) (h t) false) = f from funext hw) ▸ drive_wire w hg

/-! One use of a fixed, possibly larger, interaction. -/

abbrev Bits (m : Nat) := Fin m → Bool
variable {m : Nat}

structure Box (m : Nat) where
  run : Bits m → Bits m
  rev : ∀ x y, run x = run y → x = y

def Flat (q : Bits m → Bool) : Prop :=
  ∀ a b c, (q a ^^ q b) = (q c ^^ q (fun i => (a i ^^ b i) ^^ c i))

def Nonlinear (B : Box m) : Prop :=
  ∃ j a b c, (B.run a j ^^ B.run b j) ≠
    (B.run c j ^^ B.run (fun i => (a i ^^ b i) ^^ c i) j)

private theorem flat_total {q : Bits m → Bool} (hf : Flat q) {α : Type} (xs : List α)
    (u : α → Bits m) :
    (q (fun _ => false) ^^ q (fun i => total xs (fun k => u k i))) =
      total xs (fun k => q (u k) ^^ q (fun _ => false)) := by
  induction xs with
  | nil => exact Bool.xor_self _
  | cons a xs ih =>
    have h := hf (u a) (fun i => total xs (fun k => u k i)) (fun _ => false)
    simp only [Bool.xor_false] at h
    simp only [total, ← ih]
    rw [← h, Bool.xor_assoc, ← Bool.xor_assoc (q (fun _ => false)), Bool.xor_self, Bool.false_xor]

theorem flat_even {q : Bits m → Bool} (hf : Flat q) (u : Start n → Bits m)
    (hu : ∀ i, defect (fun t => u t i) = false) :
    defect (fun t => q (u t)) = false := by
  have eq : (fun i => u .low i ^^ u .high i) =
      (fun i => total (List.finRange (n+n)) (fun k => u (.single k) i)) := by
    funext i
    have h := hu i
    unfold defect at h
    exact Bool.xor_left_inj.mp (h.trans (Bool.xor_self _).symm)
  have hs := hf (u .low) (u .high) (fun _ => false)
  simp only [Bool.xor_false, eq] at hs
  have ht := flat_total hf (List.finRange (n+n)) (fun k => u (.single k))
  rw [total_xor, total_const, List.length_finRange, if_pos (by omega), Bool.xor_false] at ht
  unfold defect
  simp only [hs, ht, Bool.xor_self]

/-- Affine completion from three corners of a binary square. -/
def plane (a b c x y : Bool) : Bool :=
  (a ^^ (x && (a ^^ b))) ^^ (y && (a ^^ c))

private theorem mask_wire (hf : Wire extra f) (b : Bool) :
    Wire extra (fun t => f t && b) := by
  cases b
  · simpa using Wire.fixed (extra := extra) false
  · simpa using hf

private theorem plane_wire (a b c : Bool) (r s : Index n) :
    Wire extra (fun t => plane a b c (mark r t) (mark s t)) :=
  ((Wire.fixed a).add (mask_wire (.fresh r) (a ^^ b))).add
    (mask_wire (.fresh s) (a ^^ c))

def route (a b c : Bits m) (x y : Bool) : Bits m :=
  fun i => plane (a i) (b i) (c i) x y

private theorem broken_square (q : Bits m → Bool) (a b c : Bits m)
    (bad : (q a ^^ q b) ≠ (q c ^^ q (fun i => (a i ^^ b i) ^^ c i))) (x y : Bool) :
    q (route a b c x y) = (plane (q a) (q b) (q c) x y ^^ (x && y)) := by
  have e00 : route a b c false false = a := by
    funext i
    simp [route, plane]
  have e01 : route a b c false true = c := by
    funext i
    simp [route, plane]
  have e10 : route a b c true false = b := by
    funext i
    simp [route, plane]
  have e11 : route a b c true true = fun i => (a i ^^ b i) ^^ c i := by
    funext i
    simp only [route, plane]
    cases a i <;> cases b i <;> cases c i <;> rfl
  have hu : ∀ A B C D : Bool, (A ^^ B) ≠ (C ^^ D) →
      D = (plane A B C true true ^^ true) := by decide
  cases x <;> cases y
  · rw [e00]
    simp [plane]
  · rw [e01]
    simp [plane]
  · rw [e10]
    simp [plane]
  · rw [e11]
    exact hu _ _ _ _ bad

theorem meet_high (r s : Index n) (hrs : r ≠ s) :
    (fun t => mark r t && mark s t) = pulse .high := by
  funext t
  cases t with
  | low => simp [mark, pulse]
  | high => simp [mark, pulse]
  | single k =>
    by_cases h : r = k
    · subst k
      simp [mark, pulse, Ne.symm hrs]
    · simp [mark, pulse, h]

theorem broken_odd (q : Bits m → Bool) (a b c : Bits m) (r s : Index n) (hrs : r ≠ s)
    (bad : (q a ^^ q b) ≠ (q c ^^ q (fun i => (a i ^^ b i) ^^ c i))) :
    defect (fun t => q (route a b c (mark r t) (mark s t))) = true := by
  have he := (plane_wire (extra := fun _ => False) (q a) (q b) (q c) r s).even (by simp)
  simp only [broken_square q a b c bad, defect_xor, he, meet_high r s hrs, defect_pulse]
  rfl

/-- The original marks stay readable before and after one box application. -/
def Once (B : Box m) (f : Row n) : Prop :=
  ∃ u : Start n → Bits m,
    (∀ i, Wire (fun _ => False) (fun t => u t i)) ∧
    Wire (fun h => ∃ i, h = fun t => B.run (u t) i) f

theorem once_iff (hn : 0 < n) (B : Box m) (f : Row n) :
    Once B f ↔ defect f = false ∨ Nonlinear B := by
  constructor
  · rintro ⟨u,hu,hw⟩
    by_cases hb : Nonlinear B
    · exact .inr hb
    left
    apply hw.even
    rintro _ ⟨j,rfl⟩
    have flat : Flat (fun x => B.run x j) := by
      intro a b c
      exact Classical.byContradiction fun h => hb ⟨j,a,b,c,h⟩
    exact flat_even flat u fun i => (hu i).even (by simp)
  · rintro (he | ⟨j,a,b,c,hbad⟩)
    · exact ⟨fun _ _ => false, fun _ => .fixed false, even_wire he⟩
    · let r : Index n := ⟨0, by omega⟩
      obtain ⟨s,hrs⟩ := other r
      refine ⟨fun t => route a b c (mark r t) (mark s t), ?_, ?_⟩
      · exact fun i => plane_wire (a i) (b i) (c i) r s
      · apply executable.mpr
        right
        exact ⟨_, ⟨j,rfl⟩, broken_odd (fun x => B.run x j) a b c r s hrs hbad⟩

def controlled (x : Bits 3) : Bits 3 :=
  fun i => if i = 2 then (x 2 ^^ (x 0 && x 1)) else x i

theorem controlled_twice (x : Bits 3) : controlled (controlled x) = x := by
  funext i
  by_cases h : i = 2
  · subst i
    simp [controlled]
  · simp [controlled, h]

def third : Box 3 where
  run := controlled
  rev := by
    intro x y eq
    simpa only [controlled_twice] using congrArg controlled eq

theorem concrete_repair : Nonlinear third := by
  refine ⟨2, fun _ => false, fun i => i == 0, fun i => i == 1, ?_⟩
  decide

#print axioms affine
#print axioms acquire
#print axioms distinct
#print axioms all_high
#print axioms pickup_twice
#print axioms pickup_zero
#print axioms tick_twice
#print axioms executable
#print axioms no_common
#print axioms every_deletion
#print axioms compile_iff
#print axioms flat_even
#print axioms meet_high
#print axioms broken_odd
#print axioms once_iff
#print axioms controlled_twice
#print axioms concrete_repair

end L1
