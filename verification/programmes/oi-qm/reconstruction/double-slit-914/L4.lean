import Std

/-!
# A buffered coincidence gate

Times are corrected nonnegative ticks. Each list entry represents a distinct
delivered pulse with its own identity. Arbitrary multiplicity is allowed.
The tag is a hypothetical port label. No exclusion by common source is assumed.
-/

namespace BufferedCoincidence

structure Signal where
  t : Nat
  id : Nat
  deriving DecidableEq

structure Partner where
  t : Nat
  id : Nat
  tag : Bool
  deriving DecidableEq

structure Log where
  signals : List Signal
  partners : List Partner

abbrev Edge := Signal × Partner

def near (w : Nat) (s : Signal) (p : Partner) : Prop :=
  s.t ≤ p.t + w ∧ p.t ≤ s.t + w

/-- None pools both ports. A specified port removes the other before matching. -/
def admits (a : Option Bool) (p : Partner) : Prop := a = none ∨ a = some p.tag

def isolated (w : Nat) (x : Log) (a : Option Bool) (e : Edge) : Prop :=
  e.1 ∈ x.signals ∧ e.2 ∈ x.partners ∧ near w e.1 e.2 ∧ admits a e.2 ∧
  (∀ s ∈ x.signals, near w s e.2 → s = e.1) ∧
  ∀ p ∈ x.partners, admits a p → near w e.1 p → p = e.2

/-- An alternative partner of the other colour, even if that partner
also competes for another signal. -/
def conflict (w : Nat) (x : Log) (e : Edge) : Prop :=
  ∃ q ∈ x.partners, q.tag ≠ e.2.tag ∧ near w e.1 q

theorem pooling (w : Nat) (x : Log) (e : Edge) :
    isolated w x none e ↔ isolated w x (some e.2.tag) e ∧ ¬conflict w x e := by
  constructor
  · rintro ⟨hs, hp, hn, _, hu, hv⟩
    refine ⟨⟨hs, hp, hn, .inr rfl, hu, fun p h _ => hv p h (.inl rfl)⟩, ?_⟩
    rintro ⟨q, hq, hd, h⟩
    exact hd (congrArg Partner.tag (hv q hq (.inl rfl) h))
  · rintro ⟨⟨hs, hp, hn, _, hu, hv⟩, hc⟩
    refine ⟨hs, hp, hn, .inl rfl, hu, ?_⟩
    intro p h _ f
    by_cases he : p.tag = e.2.tag
    · exact hv p h (.inr (congrArg some he.symm)) f
    · exact False.elim (hc ⟨p, h, he, f⟩)

private theorem select_tag (w : Nat) (x : Log) (b : Bool) (e : Edge) :
    isolated w x (some b) e ↔ b = e.2.tag ∧ isolated w x (some e.2.tag) e := by
  constructor
  · intro h
    have he : b = e.2.tag := by simpa [admits] using h.2.2.2.1
    exact ⟨he, he ▸ h⟩
  · rintro ⟨rfl, h⟩
    exact h

def edges (x : Log) : List Edge :=
  x.signals.flatMap fun s => x.partners.map fun p => (s,p)

def total {α : Type} (xs : List α) (f : α → Nat) : Nat :=
  (xs.map f).sum

private theorem distribute {α : Type} (xs : List α) (f g u v : α → Nat)
    (h : ∀ i, f i + g i = u i + v i) :
    total xs f + total xs g = total xs u + total xs v := by
  induction xs with
  | nil => rfl
  | cons i xs ih =>
    have := h i
    simp only [total, List.map_cons, List.sum_cons] at ih ⊢
    omega

private theorem total_zero {α : Type} (xs : List α) (f : α → Nat) :
    total xs f = 0 ↔ ∀ i ∈ xs, f i = 0 := by
  induction xs with
  | nil => simp [total]
  | cons i xs ih =>
    change f i + total xs f = 0 ↔ _
    simp [ih]

noncomputable section

open Classical

def mark (P : Prop) : Nat := if P then 1 else 0

private theorem mark_zero (P : Prop) : mark P = 0 ↔ ¬ P := by
  by_cases h : P <;> simp [mark, h]

private theorem partition_marks (b : Bool) (A B : Prop) :
    mark (true = b ∧ A) + mark (false = b ∧ A) =
    mark (A ∧ ¬ B) + mark (A ∧ B) := by
  cases b <;> by_cases h : A <;> by_cases g : B <;> simp [mark, h, g]

def count (w : Nat) (x : Log) (a : Option Bool) : Nat :=
  total (edges x) fun e => mark (isolated w x a e)

def excess (w : Nat) (x : Log) : Nat :=
  total (edges x) fun e => mark (isolated w x (some e.2.tag) e ∧ conflict w x e)

/-- Matching then ignoring labels can lose pairs that matching separately kept. -/
theorem count_identity (w : Nat) (x : Log) :
    count w x (some true) + count w x (some false) = count w x none + excess w x := by
  apply distribute
  intro e
  rw [select_tag w x true e, select_tag w x false e, pooling]
  exact partition_marks _ _ _

/-- Nonnegative integer opportunity weights. A common denominator cancels. -/
def yieldSum (w : Nat) (rows : List (Log × Nat)) (a : Option Bool) : Nat :=
  total rows fun i => i.2 * count w i.1 a

theorem weighted_identity (w : Nat) (rows : List (Log × Nat)) :
    yieldSum w rows (some true) + yieldSum w rows (some false) =
    yieldSum w rows none + total rows (fun i => i.2 * excess w i.1) := by
  apply distribute
  intro i
  rw [← Nat.mul_add, ← Nat.mul_add, count_identity]

theorem equality_iff (w : Nat) (rows : List (Log × Nat)) :
    yieldSum w rows (some true) + yieldSum w rows (some false) = yieldSum w rows none ↔
    ∀ i ∈ rows, i.2 ≠ 0 → ∀ e ∈ edges i.1,
      isolated w i.1 (some e.2.tag) e → ¬conflict w i.1 e := by
  have cancel (a b : Nat) : a + b = a ↔ b = 0 := by omega
  rw [weighted_identity, cancel]
  simp only [total_zero, Nat.mul_eq_zero, excess, mark_zero]
  constructor
  · intro h x hx hpos e he hi hh
    exact ((h x hx).resolve_left hpos e he) ⟨hi, hh⟩
  · intro h x hx
    by_cases hz : x.2 = 0
    · exact .inl hz
    · exact .inr fun e he ⟨hi, hh⟩ => h x hx hz e he hi hh

end

def append (x y : Log) : Log := ⟨x.signals ++ y.signals, x.partners ++ y.partners⟩

def later (c : Nat) (x : Log) : Prop :=
  (∀ s ∈ x.signals, c < s.t) ∧ (∀ p ∈ x.partners, c < p.t)

/-- Both schedules agree on delivered events through corrected time c. -/
def through (c : Nat) (x y : Log) : Prop :=
  (∀ s : Signal, s.t ≤ c → (s ∈ x.signals ↔ s ∈ y.signals)) ∧
  (∀ p : Partner, p.t ≤ c → (p ∈ x.partners ↔ p ∈ y.partners))

/-- Appending leaves the committed raw signal prefix intact even if a late
delivery carries an old timestamp. Completeness in corrected time needs more. -/
theorem committed (c : Nat) (past u v : Log) :
    (append past u).signals.take past.signals.length = past.signals ∧
    (append past v).signals.take past.signals.length = past.signals ∧
    (later c u → later c v → through c (append past u) (append past v)) := by
  refine ⟨by simp [append], by simp [append], ?_⟩
  intro hu hv
  constructor
  · intro s h
    have a : s ∉ u.signals := fun h' => Nat.not_lt.mpr h (hu.1 s h')
    have b : s ∉ v.signals := fun h' => Nat.not_lt.mpr h (hv.1 s h')
    simp [append, a, b]
  · intro p h
    have a : p ∉ u.partners := fun h' => Nat.not_lt.mpr h (hu.2 p h')
    have b : p ∉ v.partners := fun h' => Nat.not_lt.mpr h (hv.2 p h')
    simp [append, a, b]

private theorem transfer {w c : Nat} {x y : Log} {a : Option Bool} {e : Edge}
    (h : through c x y) (hc : e.1.t + 2*w ≤ c) (he : isolated w x a e) :
    isolated w y a e := by
  rcases he with ⟨hs, hp, hn, ha, hu, hv⟩
  have hb := hn.2
  refine ⟨(h.1 _ (by omega)).mp hs, (h.2 _ (by omega)).mp hp, hn, ha, ?_, ?_⟩
  · intro s hs' hf
    have := hf.1
    exact hu s ((h.1 s (by omega)).mpr hs') hf
  · intro p hp' ha' hf
    have := hf.2
    exact hv p ((h.2 p (by omega)).mpr hp') ha' hf

/-- Sharp for unrestricted corrected-time pulse streams on nonnegative ticks.
The watermark suffices simultaneously for every port choice on the same log. -/
theorem deadline_iff (t w c : Nat) :
    (∀ (x y : Log), through c x y → ∀ (a : Option Bool) (e : Edge), e.1.t = t →
      (isolated w x a e ↔ isolated w y a e)) ↔ t + 2*w ≤ c := by
  constructor
  · intro h
    apply Classical.byContradiction
    intro hs
    let s : Signal := ⟨t,0⟩
    let p : Partner := ⟨t+w,0,true⟩
    let q : Signal := ⟨t+2*w,1⟩
    let x : Log := ⟨[s], [p]⟩
    let y : Log := ⟨[s,q], [p]⟩
    have hxy : through c x y := by
      constructor
      · intro r hr
        have hn : r ≠ q := by
          rintro rfl
          simp only [q] at hr
          omega
        simp [x, y, hn]
      · exact fun _ _ => Iff.rfl
    have ha : isolated w x none (s,p) := by
      simp [isolated, x, admits, near, s, p] <;> omega
    have hb := (h x y hxy none (s,p) rfl).mp ha
    have hd : q = s := hb.2.2.2.2.1 q (by simp [y]) (by simp [near, q, p] <;> omega)
    exact Nat.one_ne_zero (congrArg Signal.id hd)
  · intro hc x y h a e he
    have hb : e.1.t + 2*w ≤ c := by omega
    have hr : through c y x :=
      ⟨fun i hi => (h.1 i hi).symm, fun i hi => (h.2 i hi).symm⟩
    exact ⟨transfer h hb, transfer hr hb⟩

#print axioms pooling
#print axioms count_identity
#print axioms weighted_identity
#print axioms equality_iff
#print axioms committed
#print axioms deadline_iff

end BufferedCoincidence
