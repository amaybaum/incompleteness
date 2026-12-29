import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Logic.Function.Iterate
import Mathlib.Logic.Embedding.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Data.Fin.VecNotation

/-! # The contact table of the one law RI (O1/ONELAW.md) and the counting form of its limit

Digits are two-valued (`Bool`). A particle has an inner part: a digit `x` and a slot that is empty
or holds a digit `p`. Empty slot: "bare", `x` is a plain fact. -/
namespace OneLaw
open Function Finset

/-! ## 1. The table -/

/-- inner part: digit `x`, slot -/
abbrev Inner := Bool × Option Bool

/-- `(x, p) -> (p, x)` for a full particle -/
def turn : Inner → Inner
  | (x, some p) => (p, some x)
  | z => z

/-- What happens to the inner part `me` when it meets `other`. `fm`, `bm`: is `me` fast, is it bonded;
`fo`, `bo` the same for `other`.
* both full or both empty: nothing;
* one full, one empty, both or neither fast: the full one is turned if the bare one has `x = 1`;
* one full, one empty, exactly one fast: if the fast one is bonded nothing, else the slots change
  places. -/
def tab (fm bm fo bo : Bool) (me other : Inner) : Inner :=
  if me.2.isSome = other.2.isSome then me
  else if fm = fo then (if other.1 && other.2.isNone then turn me else me)
  else if (fm && bm) || (fo && bo) then me
  else (me.1, other.2)

/-- Is the push allowed by the inner parts? Both empty: only if both `x = 1`; both full: yes; one full,
one empty: yes if both or neither are fast. -/
def pushes (fm fo : Bool) (me other : Inner) : Bool :=
  if me.2.isSome = other.2.isSome then (me.2.isSome || (me.1 && other.1)) else fm == fo

/-- **The table undoes itself.** `fm'`, `fo'` are the speeds after the contact: unchanged if there was
no push; in any case "exactly one fast" stays as it was. -/
theorem table_twice (bm bo : Bool) (me other : Inner) (fm fo fm' fo' : Bool)
    (still : pushes fm fo me other = false → fm' = fm ∧ fo' = fo) (one : fm' = fo' ↔ fm = fo) :
    let me' := tab fm bm fo bo me other
    let other' := tab fo bo fm bm other me
    tab fm' bm fo' bo me' other' = me ∧ pushes fm' fo' me' other' = pushes fm fo me other := by
  obtain ⟨x, _ | p⟩ := me <;> obtain ⟨y, _ | r⟩ := other <;>
    cases fm <;> cases fo <;> cases fm' <;> cases fo' <;>
    simp [tab, pushes, turn] at still one ⊢ <;>
    cases x <;> cases y <;> cases bm <;> cases bo <;> simp_all

/-- the row "slots change places" applies; `m`, `o`: is `me`, is `other` full -/
def splitRow (fm bm fo bo m o : Bool) : Bool :=
  (m != o) && (fm != fo) && !((fm && bm) || (fo && bo))

theorem splitRow_symm (fm bm fo bo m o : Bool) :
    splitRow fo bo fm bm o m = splitRow fm bm fo bo m o := by
  cases fm <;> cases bm <;> cases fo <;> cases bo <;> cases m <;> cases o <;> rfl

theorem splitRow_fast {fm bm fo bo m o : Bool} (h : splitRow fm bm fo bo m o = true) :
    m = !o ∧ fm = !fo := by
  revert h
  cases fm <;> cases bm <;> cases fo <;> cases bo <;> cases m <;> cases o <;> decide

theorem tab_split {fm bm fo bo : Bool} {me other : Inner}
    (h : splitRow fm bm fo bo me.2.isSome other.2.isSome = true) :
    tab fm bm fo bo me other = (me.1, other.2) := by
  obtain ⟨x, _ | p⟩ := me <;> obtain ⟨y, _ | r⟩ := other <;> cases fm <;> cases bm <;> cases fo <;>
    cases bo <;> first | rfl | exact absurd h (by decide) | exact absurd h (by simp [splitRow])

theorem tab_bare {fm bm fo bo x : Bool} {other : Inner}
    (h : splitRow fm bm fo bo false other.2.isSome = false) :
    tab fm bm fo bo (x, none) other = (x, none) := by
  obtain ⟨y, _ | r⟩ := other <;> cases fm <;> cases bm <;> cases fo <;>
    cases bo <;> first | rfl | (cases y <;> rfl) | exact absurd h (by simp [splitRow])

theorem tab_full {fm bm fo bo x p y r : Bool} :
    tab fm bm fo bo (x, some p) (y, some r) = (x, some p) := rfl

theorem tab_turn {fm bm fo bo x p y : Bool} (h : splitRow fm bm fo bo true false = false) :
    tab fm bm fo bo (x, some p) (y, none)
      = if (y && (fm == fo)) = true then (p, some x) else (x, some p) := by
  cases fm <;> cases bm <;> cases fo <;> cases bo <;> cases y <;>
    first | rfl | exact absurd h (by decide)

theorem isSome_tab (fm bm fo bo : Bool) (me other : Inner) :
    (tab fm bm fo bo me other).2.isSome
      = if splitRow fm bm fo bo me.2.isSome other.2.isSome = true then other.2.isSome
        else me.2.isSome := by
  obtain ⟨x, _ | p⟩ := me <;> obtain ⟨y, _ | r⟩ := other <;> cases fm <;> cases bm <;> cases fo <;>
    cases bo <;> first | rfl | (cases y <;> rfl)

/-! ### The push -/

/-- the two whole-number vectors of one side of a contact that rule R assigns to it -/
abbrev Mech := (Fin 2 → ℤ) × (Fin 2 → ℤ)

/-- its sum `u` -/
def u (m : Mech) (k : Fin 2) : ℤ := m.1 k + m.2 k

/-- no number beyond 2 -/
def Small (m : Mech) : Prop := ∀ k, |m.1 k| ≤ 2 ∧ |m.2 k| ≤ 2

instance (m : Mech) : Decidable (Small m) := by unfold Small; infer_instance

/-- some component of `u` is `+-4` (for small numbers 4 is the most) -/
def fast (m : Mech) : Bool := decide (∃ k, 4 ≤ |u m k|)

def shift (m : Mech) (e : Fin 2 → ℤ) : Mech := (fun k => m.1 k + e k, fun k => m.2 k + e k)

def half (a b : Mech) : Fin 2 → ℤ := fun k => (u b k - u a k) / 2

/-- all differences even, no number beyond 2 before or after -/
def Fits (a b : Mech) : Prop := (∀ k, (u b k - u a k) % 2 = 0) ∧ Small a ∧ Small b ∧
  Small (shift a (half a b)) ∧ Small (shift b (half b a))

instance (a b : Mech) : Decidable (Fits a b) := by unfold Fits; infer_instance

/-- R's exchange of the two sums, all or nothing: what `a` becomes when it meets `b` -/
def push (a b : Mech) : Mech := if Fits a b then shift a (half a b) else a

theorem fits_symm {a b : Mech} (h : Fits a b) : Fits b a :=
  ⟨fun k => by have := h.1 k; omega, h.2.2.1, h.2.1, h.2.2.2.2, h.2.2.2.1⟩

theorem u_push {a b : Mech} (h : Fits a b) (k : Fin 2) : u (push a b) k = u b k := by
  have := h.1 k
  rw [push, if_pos h]
  simp only [u, shift, half] at this ⊢
  omega

/-- **The push** undoes itself, only exchanges the sums (or does nothing), and keeps momentum and
energy (sum of all squares), direction by direction. -/
theorem push_facts (a b : Mech) :
    push (push a b) (push b a) = a ∧
    ((fast (push a b) = fast b ∧ fast (push b a) = fast a) ∨ (push a b = a ∧ push b a = b)) ∧
    (∀ k, u (push a b) k + u (push b a) k = u a k + u b k) ∧
    ∀ k, (push a b).1 k ^ 2 + (push a b).2 k ^ 2 + (push b a).1 k ^ 2 + (push b a).2 k ^ 2
      = a.1 k ^ 2 + a.2 k ^ 2 + b.1 k ^ 2 + b.2 k ^ 2 := by
  by_cases h : Fits a b
  · have h' := fits_symm h
    have e1 : push a b = shift a (half a b) := if_pos h
    have e2 : push b a = shift b (half b a) := if_pos h'
    have hb : ∀ k, half b a k = - half a b k := by
      intro k; have := h.1 k; simp only [half]; omega
    have back : ∀ c d : Mech, Fits c d → shift (push c d) (half (push c d) (push d c)) = c := by
      intro c d g
      have hh : ∀ k, half (push c d) (push d c) k = - half c d k := by
        intro k
        have := g.1 k
        simp only [half, u_push g, u_push (fits_symm g)]
        omega
      have e : push c d = shift c (half c d) := if_pos g
      refine Prod.ext (funext fun k => ?_) (funext fun k => ?_)
      · change (push c d).1 k + half (push c d) (push d c) k = _
        rw [hh, e]; simp [shift]
      · change (push c d).2 k + half (push c d) (push d c) k = _
        rw [hh, e]; simp [shift]
    have hf : Fits (push a b) (push b a) := by
      refine ⟨fun k => ?_, by rw [e1]; exact h.2.2.2.1, by rw [e2]; exact h.2.2.2.2, ?_, ?_⟩
      · rw [u_push h, u_push h']; have := h.1 k; omega
      · rw [back a b h]; exact h.2.1
      · rw [back b a h']; exact h.2.2.1
    refine ⟨?_, Or.inl ⟨by simp only [fast, u_push h], by simp only [fast, u_push h']⟩,
      fun k => ?_, fun k => ?_⟩
    · rw [push, if_pos hf]; exact back a b h
    · rw [u_push h, u_push h']; ring
    · rw [e1, e2]
      have ev := h.1 k
      have : 2 * half a b k = (b.1 k + b.2 k) - (a.1 k + a.2 k) := by
        simp only [half, u] at ev ⊢; omega
      simp only [shift, hb]
      linear_combination 2 * half a b k * this
  · have h' : ¬ Fits b a := fun g => h (fits_symm g)
    have e1 : push a b = a := if_neg h
    have e2 : push b a = b := if_neg h'
    simp [e1, e2]

/-- one side of a contact: motion, bonded or not, inner part -/
abbrev Side := Mech × Bool × Inner

/-- what `a` becomes when it meets `b` -/
def meet (a b : Side) : Side :=
  (if pushes (fast a.1) (fast b.1) a.2.2 b.2.2 then push a.1 b.1 else a.1, a.2.1,
    tab (fast a.1) a.2.1 (fast b.1) b.2.1 a.2.2 b.2.2)

theorem pushes_symm (f g : Bool) (a b : Inner) : pushes g f b a = pushes f g a b := by
  obtain ⟨x, _ | p⟩ := a <;> obtain ⟨y, _ | r⟩ := b <;> cases f <;> cases g <;> cases x <;> cases y <;> rfl

/-- **The whole contact is its own inverse**, so one-to-one, on all states of two particles. -/
theorem contact_twice (a b : Side) : meet (meet a b) (meet b a) = a := by
  have sy : pushes (fast b.1) (fast a.1) b.2.2 a.2.2 = pushes (fast a.1) (fast b.1) a.2.2 b.2.2 :=
    pushes_symm _ _ _ _
  obtain ⟨p1, p2, -, -⟩ := push_facts a.1 b.1
  have ab : (meet a b).1 = if pushes (fast a.1) (fast b.1) a.2.2 b.2.2 then push a.1 b.1 else a.1 := rfl
  have ba : (meet b a).1 = if pushes (fast a.1) (fast b.1) a.2.2 b.2.2 then push b.1 a.1 else b.1 := by
    rw [← sy]; rfl
  have t := table_twice a.2.1 b.2.1 a.2.2 b.2.2 (fast a.1) (fast b.1)
    (fast (meet a b).1) (fast (meet b a).1)
    (fun h => by rw [ab, ba, h]; exact ⟨rfl, rfl⟩)
    (by
      rw [ab, ba]
      split_ifs
      · rcases p2 with ⟨h1, h2⟩ | ⟨h1, h2⟩
        · rw [h1, h2]; exact eq_comm
        · rw [h1, h2]
      · exact Iff.rfl)
  refine Prod.ext ?_ (Prod.ext rfl t.1)
  change (if pushes (fast (meet a b).1) (fast (meet b a).1) (meet a b).2.2 (meet b a).2.2
    then push (meet a b).1 (meet b a).1 else (meet a b).1) = a.1
  have t2 : pushes (fast (meet a b).1) (fast (meet b a).1) (meet a b).2.2 (meet b a).2.2
    = pushes (fast a.1) (fast b.1) a.2.2 b.2.2 := t.2
  rw [t2, ab, ba]
  split_ifs
  · exact p1
  · rfl

/-- The contact keeps momentum and energy; the inner part carries none. -/
theorem contact_keeps (a b : Side) :
    (∀ k, u (meet a b).1 k + u (meet b a).1 k = u a.1 k + u b.1 k) ∧
    ∀ k, (meet a b).1.1 k ^ 2 + (meet a b).1.2 k ^ 2 + (meet b a).1.1 k ^ 2 + (meet b a).1.2 k ^ 2
      = a.1.1 k ^ 2 + a.1.2 k ^ 2 + b.1.1 k ^ 2 + b.1.2 k ^ 2 := by
  have sy : pushes (fast b.1) (fast a.1) b.2.2 a.2.2 = pushes (fast a.1) (fast b.1) a.2.2 b.2.2 :=
    pushes_symm _ _ _ _
  obtain ⟨-, -, p3, p4⟩ := push_facts a.1 b.1
  simp only [meet, sy]
  split_ifs
  · exact ⟨p3, p4⟩
  · exact ⟨fun _ => rfl, fun _ => rfl⟩

/-! ## 2. Many particles

`Mo` is the whole state of motion of all particles (places, velocities, hooks, heat): any set. What
the motion does is left COMPLETELY open: who meets whom (`partner`), who is fast, who is bonded are any
functions of the motion, and the next motion is any function of the motion and of the list of pushes. So
the limit below holds for rule R's bonds and moves in particular. -/

variable {ι Mo : Type*} [DecidableEq ι]

/-- the open part of the law -/
structure Mechanics (ι Mo : Type*) where
  partner : Mo → ι → ι
  back : ∀ m i, partner m (partner m i) = i
  fast : Mo → ι → Bool
  bound : Mo → ι → Bool
  go : Mo → (ι → Bool) → Mo

/-- state: motion, inner parts, and a mark `gone` (bookkeeping only, no rule looks at it) on every
particle that was the fast partner in an exchange of slots -/
structure World (ι Mo : Type*) where
  mo : Mo
  inn : ι → Inner
  gone : ι → Bool

/-- at `i` the slots change places in this step -/
def splits (R : Mechanics ι Mo) (w : World ι Mo) (i : ι) : Bool :=
  decide (R.partner w.mo i ≠ i) && splitRow (R.fast w.mo i) (R.bound w.mo i)
    (R.fast w.mo (R.partner w.mo i)) (R.bound w.mo (R.partner w.mo i))
    (w.inn i).2.isSome (w.inn (R.partner w.mo i)).2.isSome

/-- one step: all contacts, by the table; then the motion goes on -/
def step (R : Mechanics ι Mo) (w : World ι Mo) : World ι Mo where
  mo := R.go w.mo fun i => decide (R.partner w.mo i ≠ i) &&
    pushes (R.fast w.mo i) (R.fast w.mo (R.partner w.mo i)) (w.inn i) (w.inn (R.partner w.mo i))
  inn i := if R.partner w.mo i = i then w.inn i else
    tab (R.fast w.mo i) (R.bound w.mo i) (R.fast w.mo (R.partner w.mo i))
      (R.bound w.mo (R.partner w.mo i)) (w.inn i) (w.inn (R.partner w.mo i))
  gone i := w.gone i || (splits R w i && R.fast w.mo i)

/-- What can be seen: the whole motion, all slot flags, and the digit of every bare particle that isn't
gone. Digits of full particles are not seen, as no rule of the table looks at them. -/
def seen (w : World ι Mo) : Mo × (ι → Bool) × (ι → Option Bool) :=
  (w.mo, fun i => (w.inn i).2.isSome, fun i =>
    if w.gone i || (w.inn i).2.isSome then none else some (w.inn i).1)

section Limit
variable {N : Type*}

/-- the start: carrier `n` is the full particle `car n` with digits `U n 0`, `U n 1`; motion and all
other inner parts are given and known; nobody is gone -/
noncomputable def start (mo : Mo) (rest : ι → Inner) (car : N → ι) (U : N → Fin 2 → Bool) : World ι Mo :=
  ⟨mo, extend car (fun n => (U n 0, some (U n 1))) rest, fun _ => false⟩

/-- position of the digit `x` of a carrier that was turned (`true`) or not; `p` has the other one -/
def xpos (τ : Bool) : Fin 2 := if τ then 1 else 0
def ppos (τ : Bool) : Fin 2 := if τ then 0 else 1

/-- bookkeeping of the proof: which digit of carrier `n` was let out, is it turned now -/
abbrev Book (N : Type*) := N → Option (Fin 2) × Bool

def follow (R : Mechanics ι Mo) (car : N → ι) (w : World ι Mo) (g : Book N) : Book N := fun n =>
  match (g n).1 with
  | some a => (some a, (g n).2)
  | none =>
    let i := car n
    let j := R.partner w.mo i
    if splits R w i then (some (if R.fast w.mo i then ppos (g n).2 else xpos (g n).2), (g n).2)
    else (none, xor (g n).2 (decide (j ≠ i) && !(w.inn j).2.isSome && ((w.inn j).1
      && (R.fast w.mo i == R.fast w.mo j))))

def book (R : Mechanics ι Mo) (car : N → ι) (w : World ι Mo) : ℕ → Book N
  | 0 => fun _ => (none, false)
  | t + 1 => follow R car ((step R)^[t] w) (book R car w t)

structure Alike (car : N → ι) (U U' : N → Fin 2 → Bool) (w w' : World ι Mo) (g : Book N) : Prop where
  mo : w.mo = w'.mo
  gone : w.gone = w'.gone
  flag : ∀ i, (w.inn i).2.isSome = (w'.inn i).2.isSome
  same : ∀ i, w.gone i = false → (∀ n, car n = i → (g n).1 ≠ none) → w.inn i = w'.inn i
  whole : ∀ n, (g n).1 = none → w.gone (car n) = false ∧
    w.inn (car n) = (U n (xpos (g n).2), some (U n (ppos (g n).2))) ∧
    w'.inn (car n) = (U' n (xpos (g n).2), some (U' n (ppos (g n).2)))

theorem alike_step {R : Mechanics ι Mo} {car : N → ι} (hcar : Injective car)
    {U U' : N → Fin 2 → Bool} {w w' : World ι Mo} {g : Book N} (h : Alike car U U' w w' g)
    (alone : ∀ i, w.gone i = true → R.partner w.mo i = i)
    (ha : ∀ n a, (follow R car w g n).1 = some a → U n a = U' n a) :
    Alike car U U' (step R w) (step R w') (follow R car w g) ∧
      follow R car w' g = follow R car w g := by
  obtain ⟨hm, hg, hf, hs, hw⟩ := h
  -- a bare particle that isn't gone is alike in both runs
  have bare : ∀ i, w.gone i = false → (w.inn i).2.isSome = false → w.inn i = w'.inn i := by
    intro i hi hb
    refine hs i hi fun n hn hnone => ?_
    have := (hw n hnone).2.1
    rw [hn] at this
    rw [this] at hb
    exact absurd hb (by simp)
  have ngone : ∀ i, R.partner w.mo i ≠ i → w.gone i = false := fun i hi => by
    by_contra c
    exact hi (alone i (by simpa using c))
  have ngone' : ∀ i, R.partner w.mo i ≠ i → w.gone (R.partner w.mo i) = false := fun i hi =>
    ngone _ (by rw [R.back]; exact Ne.symm hi)
  have hsplit : ∀ i, splits R w' i = splits R w i := by
    intro i; simp only [splits, ← hm, ← hf]
  have hpush : ∀ i, R.partner w.mo i ≠ i →
      pushes (R.fast w.mo i) (R.fast w.mo (R.partner w.mo i)) (w.inn i) (w.inn (R.partner w.mo i))
      = pushes (R.fast w.mo i) (R.fast w.mo (R.partner w.mo i)) (w'.inn i)
        (w'.inn (R.partner w.mo i)) := by
    intro i hi
    unfold pushes
    rw [← hf i, ← hf (R.partner w.mo i)]
    split_ifs with e
    · cases b : (w.inn i).2.isSome with
      | true => rfl
      | false =>
        rw [bare i (ngone i hi) b, bare _ (ngone' i hi) (by rw [← e, b])]
    · rfl
  have hfol : follow R car w' g = follow R car w g := by
    funext n
    unfold follow
    cases e : (g n).1 with
    | some a => rfl
    | none =>
      have : (decide (R.partner w.mo (car n) ≠ car n) && !(w'.inn (R.partner w.mo (car n))).2.isSome &&
            ((w'.inn (R.partner w.mo (car n))).1 &&
              (R.fast w.mo (car n) == R.fast w.mo (R.partner w.mo (car n)))))
          = (decide (R.partner w.mo (car n) ≠ car n) && !(w.inn (R.partner w.mo (car n))).2.isSome &&
            ((w.inn (R.partner w.mo (car n))).1 &&
              (R.fast w.mo (car n) == R.fast w.mo (R.partner w.mo (car n))))) := by
        by_cases hp : R.partner w.mo (car n) = car n
        · simp [hp]
        · cases b : (w.inn (R.partner w.mo (car n))).2.isSome with
          | false => rw [← bare _ (ngone' _ hp) b, b]
          | true => rw [← hf, b]; simp
      simp only [hsplit, ← hm, this]
  refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, hfol⟩
  · change R.go _ _ = R.go _ _
    rw [← hm]
    congr 1
    funext i
    by_cases hi : R.partner w.mo i = i
    · simp [hi]
    · rw [hpush i hi]
  · funext i
    change (w.gone i || _) = (w'.gone i || _)
    rw [hsplit, hg, hm]
  · intro i
    simp only [step, ← hm]
    split_ifs with hi
    · exact hf i
    · rw [isSome_tab, isSome_tab, hf i, hf (R.partner w.mo i)]
  · -- known places stay alike
    intro i hgi hki
    have gi : w.gone i = false := by
      by_contra c
      simp only [step, Bool.not_eq_false] at c hgi
      rw [c] at hgi; simp at hgi
    have hgi' : (splits R w i && R.fast w.mo i) = false := by
      simpa [step, gi] using hgi
    simp only [step, ← hm]
    by_cases hi : R.partner w.mo i = i
    · rw [if_pos hi, if_pos hi]
      refine hs i gi fun n hn hnone => hki n hn ?_
      subst hn
      have : splits R w (car n) = false := by simp [splits, hi]
      simp [follow, hnone, this]
    · rw [if_neg hi, if_neg hi]
      set j := R.partner w.mo i with hj
      have gj : w.gone j = false := ngone' i hi
      have pj : R.partner w.mo j = i := R.back _ _
      have si : splits R w i = splitRow (R.fast w.mo i) (R.bound w.mo i) (R.fast w.mo j)
          (R.bound w.mo j) (w.inn i).2.isSome (w.inn j).2.isSome := by
        simp [splits, ← hj, hi]
      have sj : splits R w j = splits R w i := by
        rw [si]
        simp only [splits, pj]
        rw [splitRow_symm]
        simp [Ne.symm hi]
      by_cases ki : ∀ n, car n = i → (g n).1 ≠ none
      · -- i known
        have ei := hs i gi ki
        by_cases kj : ∀ n, car n = j → (g n).1 ≠ none
        · rw [← ei, ← hs j gj kj]
        · push Not at kj
          obtain ⟨n, hn, hnone⟩ := kj
          obtain ⟨-, e, e'⟩ := hw n hnone
          rw [hn] at e e'
          cases sp : splits R w i with
          | true =>
            -- the slot of j comes over; j is the fast one
            have fi : R.fast w.mo i = false := by simpa [sp] using hgi'
            have fj : R.fast w.mo j = true := by
              have := (splitRow_fast (si.symm.trans sp)).2
              rw [fi] at this
              simpa using this.symm
            have := ha n (ppos (g n).2) (by simp [follow, hnone, sj, sp, hn, fj])
            rw [tab_split (si.symm.trans sp), tab_split (by rw [← hf i, ← hf j]; exact si.symm.trans sp),
              ← ei, e, e', this]
          | false =>
            have s0 := si.symm.trans sp
            rw [← ei, e, e']
            rw [e] at s0
            generalize w.inn i = z at s0 ⊢
            obtain ⟨x, _ | p⟩ := z
            · rw [tab_bare s0]; exact (tab_bare
                (other := (U' n (xpos (g n).2), some (U' n (ppos (g n).2)))) s0).symm
            · rfl
      · -- i is a carrier that lets a digit out in this step
        push Not at ki
        obtain ⟨n, hn, hnone⟩ := ki
        have hk := hki n hn
        obtain ⟨-, e, e'⟩ := hw n hnone
        have sp : splits R w i = true := by
          by_contra c
          simp [follow, hnone, hn, c] at hk
        rw [hn] at e e'
        have fi : R.fast w.mo i = false := by simpa [sp] using hgi'
        have ee := ha n (xpos (g n).2) (by simp [follow, hnone, hn, sp, fi])
        have bj : (w.inn j).2.isSome = false := by
          have := (splitRow_fast (si.symm.trans sp)).1
          rw [e] at this
          simpa using this.symm
        rw [tab_split (si.symm.trans sp), tab_split (by rw [← hf i, ← hf j]; exact si.symm.trans sp),
          e, e', ← bare j gj bj, ee]
  · -- carriers that are still whole
    intro n hn
    have hnone : (g n).1 = none := by
      by_contra c
      obtain ⟨a, ha'⟩ := Option.ne_none_iff_exists'.1 c
      simp [follow, ha'] at hn
    have sp : splits R w (car n) = false := by
      cases c : splits R w (car n) with
      | false => rfl
      | true => simp [follow, hnone, c] at hn
    obtain ⟨g0, e, e'⟩ := hw n hnone
    refine ⟨by simp [step, g0, sp], ?_⟩
    simp only [follow, hnone, sp, step, ← hm]
    by_cases hi : R.partner w.mo (car n) = car n
    · simp [hi, e, e']
    · simp only [if_neg hi]
      set j := R.partner w.mo (car n) with hj
      have gj : w.gone j = false := ngone' _ hi
      have s0 : splitRow (R.fast w.mo (car n)) (R.bound w.mo (car n)) (R.fast w.mo j)
          (R.bound w.mo j) true (w.inn j).2.isSome = false := by
        have := sp
        simp only [splits, ← hj, e] at this
        simpa [hi] using this
      cases bj : (w.inn j).2.isSome with
      | false =>
        rw [← bare j gj bj, e, e']
        rw [bj] at s0
        generalize w.inn j = z at bj ⊢
        obtain ⟨y, r⟩ := z
        obtain rfl : r = none := by simpa using bj
        rw [tab_turn s0, tab_turn s0]
        cases (y && (R.fast w.mo (car n) == R.fast w.mo j)) <;> cases (g n).2 <;>
          simp [hi, xpos, ppos]
      | true =>
        have b2 : (w'.inn j).2.isSome = true := by rw [← hf]; exact bj
        have full : ∀ (f b f' b' : Bool) (x p : Bool) (o : Inner), o.2.isSome = true →
            tab f b f' b' (x, some p) o = (x, some p) := by
          rintro f b f' b' x p ⟨y, _ | r⟩ ho
          · exact absurd ho (by simp)
          · rfl
        rw [e, e', full _ _ _ _ _ _ _ bj, full _ _ _ _ _ _ _ b2]
        simp

theorem book_grows (R : Mechanics ι Mo) (car : N → ι) (w : World ι Mo) {t T : ℕ} (h : t ≤ T) (n : N)
    (a : Fin 2) (e : (book R car w t n).1 = some a) : (book R car w T n).1 = some a := by
  induction h with
  | refl => exact e
  | step _ ih => simp [book, follow, ih]

/-- everything that could be seen of all particles, up to time `T` -/
noncomputable def history (R : Mechanics ι Mo) (mo : Mo) (rest : ι → Inner) (car : N → ι) (T : ℕ)
    (U : N → Fin 2 → Bool) : Fin (T + 1) → Mo × (ι → Bool) × (ι → Option Bool) :=
  fun t => seen ((step R)^[t] (start mo rest car U))

/-! ### Counting (copied from Protect.lean) -/
section Count
variable {q : ℕ} {D H : Type*} [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D]

/-- put the digit of `U` named by `a` together with the other digits `V` -/
def mix (a : N → Fin (q + 1)) (U : N → Fin (q + 1) → D) (V : N → Fin q → D) :
    N → Fin (q + 1) → D := fun n => (a n).insertNth (α := fun _ => D) (U n (a n)) (V n)

/-- `hist U` is fixed by the digits of `U` named by `a U` -/
def OneDigit (hist : (N → Fin (q + 1) → D) → H)
    (a : (N → Fin (q + 1) → D) → N → Fin (q + 1)) : Prop :=
  ∀ U U', (∀ n, U n (a U n) = U' n (a U n)) → a U' = a U ∧ hist U' = hist U

omit [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D] in
theorem OneDigit.mix {hist : (N → Fin (q + 1) → D) → H}
    {a : (N → Fin (q + 1) → D) → N → Fin (q + 1)} (h : OneDigit hist a) (U V) :
    a (mix (a U) U V) = a U ∧ hist (mix (a U) U V) = hist U :=
  h U _ fun n => by simp [OneLaw.mix]

theorem name_all {hist : (N → Fin (q + 1) → D) → H}
    {a : (N → Fin (q + 1) → D) → N → Fin (q + 1)} (h : OneDigit hist a) [Nonempty D]
    (G : H → N → Fin (q + 1) → D) :
    (univ.filter fun U => G (hist U) = U).card ≤ Fintype.card D ^ Fintype.card N := by
  have h1 : ((univ.filter fun U => G (hist U) = U) ×ˢ (univ : Finset (N → Fin q → D))).card
      ≤ (univ : Finset (N → Fin (q + 1) → D)).card := by
    refine Finset.card_le_card_of_injOn (fun p => mix (a p.1) p.1 p.2) (fun _ _ => by simp) ?_
    rintro ⟨U, V⟩ hU ⟨U', V'⟩ hU' he
    simp only [coe_product, coe_filter, mem_univ, true_and, coe_univ, Set.mem_prod,
      Set.mem_ofPred_eq, Set.mem_univ, and_true] at hU hU'
    simp only at he
    have e1 := h.mix U V
    have e2 := h.mix U' V'
    have : U = U' := by rw [← hU, ← hU', ← e1.2, ← e2.2, he]
    subst this
    refine Prod.ext rfl (funext fun n => ?_)
    exact Fin.insertNth_right_injective _ (congrFun he n)
  have hd : 0 < Fintype.card D := Fintype.card_pos
  rw [card_product, card_univ, card_univ] at h1
  simp only [Fintype.card_pi, Fintype.card_fin, prod_const, card_univ] at h1
  rw [pow_succ', mul_pow] at h1
  exact Nat.le_of_mul_le_mul_right h1 (by positivity)


end Count

variable [Fintype N] [DecidableEq N]

/-- **The limit.** Any mechanics; any motion and any known inner parts at the start; `n` carriers,
each a full pair, so `4 ^ n` records. ASSUMED (`alone`): in no run does a particle that was the fast
partner in an exchange of slots ever meet anybody again, up to time `T`. Then whatever one makes of
everything that could be seen of all other particles up to time `T`, at most `2 ^ n` of the `4 ^ n`
records are named. -/
theorem limit (R : Mechanics ι Mo) (mo : Mo) (rest : ι → Inner) (car : N → ι) (hcar : Injective car)
    (T : ℕ) (alone : ∀ U, ∀ t < T, ∀ i, ((step R)^[t] (start mo rest car U)).gone i = true →
      R.partner ((step R)^[t] (start mo rest car U)).mo i = i)
    (G : (Fin (T + 1) → Mo × (ι → Bool) × (ι → Option Bool)) → N → Fin 2 → Bool) :
    (univ.filter fun U => G (history R mo rest car T U) = U).card ≤ 2 ^ Fintype.card N ∧
      Fintype.card (N → Fin 2 → Bool) = 4 ^ Fintype.card N := by
  refine ⟨?_, by simp⟩
  have od : OneDigit (q := 1) (D := Bool) (history R mo rest car T)
      (fun U n => ((book R car (start mo rest car U) T n).1).getD 0) := by
    intro U U' hU
    have key : ∀ t ≤ T, Alike car U U' ((step R)^[t] (start mo rest car U))
        ((step R)^[t] (start mo rest car U')) (book R car (start mo rest car U) t) ∧
        book R car (start mo rest car U') t = book R car (start mo rest car U) t := by
      intro t
      induction t with
      | zero =>
        refine fun _ => ⟨⟨rfl, rfl, fun i => ?_, fun i _ hi => ?_, fun n _ => ⟨rfl, ?_, ?_⟩⟩, rfl⟩
        · simp only [iterate_zero, id, start]
          by_cases c : ∃ n, car n = i
          · obtain ⟨n, rfl⟩ := c
            rw [hcar.extend_apply, hcar.extend_apply]; rfl
          · rw [extend_apply' _ _ _ c, extend_apply' _ _ _ c]
        · have c : ¬ ∃ n, car n = i := fun ⟨n, hn⟩ => hi n hn rfl
          simp only [iterate_zero, id, start]
          rw [extend_apply' _ _ _ c, extend_apply' _ _ _ c]
        · exact hcar.extend_apply (fun n => (U n 0, some (U n 1))) rest n
        · exact hcar.extend_apply (fun n => (U' n 0, some (U' n 1))) rest n
      | succ t ih =>
        intro ht
        obtain ⟨h1, h2⟩ := ih (by omega)
        have := alike_step hcar h1 (alone U t (by omega)) fun n a e => by
          have b := book_grows R car (start mo rest car U) ht n a e
          have := hU n
          simpa [b] using this
        rw [iterate_succ_apply', iterate_succ_apply']
        refine ⟨this.1, ?_⟩
        change follow R car _ (book R car _ t) = follow R car _ (book R car _ t)
        rw [h2]; exact this.2
    refine ⟨by simp only [(key T le_rfl).2], funext fun t => ?_⟩
    have a := (key t (by omega)).1
    refine Prod.ext a.mo.symm (Prod.ext (funext fun i => (a.flag i).symm) (funext fun i => ?_))
    simp only [history, seen, ← a.gone, ← a.flag i]
    split_ifs with c
    · rfl
    · simp only [Bool.or_eq_true, not_or, Bool.not_eq_true] at c
      have : ((step R)^[t] (start mo rest car U)).inn i
          = ((step R)^[t] (start mo rest car U')).inn i := by
        refine a.same i c.1 fun n hn hnone => ?_
        have := (a.whole n hnone).2.1
        rw [hn] at this
        rw [this] at c
        simp at c
      rw [this]
  have := name_all od G
  rwa [Fintype.card_bool] at this

end Limit

/-! ## 3. Example and controls (four particles, a clock `ℕ` as motion) -/
section Controls

/-- meetings by the clock: `meets t` is the list of who meets whom at time `t` -/
def clock (meets : ℕ → Equiv.Perm (Fin 4)) (sym : ∀ t i, meets t (meets t i) = i)
    (fast : ℕ → Fin 4 → Bool) : Mechanics (Fin 4) ℕ :=
  ⟨fun t => meets t, sym, fast, fun _ _ => false, fun t _ => t + 1⟩

/-- the start: particle 0 is full with the record (x, p); 1, 2, 3 are bare, only 2 has `x = 1` -/
def four (x p : Bool) : World (Fin 4) ℕ :=
  ⟨0, ![(x, some p), (false, none), (true, none), (false, none)], fun _ => false⟩

/-- first 0 and 1 meet and 1 is fast; nobody meets later -/
def once : Mechanics (Fin 4) ℕ :=
  clock (fun t => if t = 0 then Equiv.swap 0 1 else Equiv.refl _)
    (by intro t; by_cases h : t = 0 <;> simp [h]) (fun _ i => decide (i = 1))

/-- **Example.** The assumption of `limit` can be met, and a record digit does become a plain fact:
after the exchange particle 0 is bare with `x`, the fast particle 1 is gone with `p` and meets nobody
at any later time. -/
theorem example_split (x p : Bool) :
    (step once (four x p)).inn 0 = (x, none) ∧ (step once (four x p)).inn 1 = (false, some p) ∧
    ∀ t i, ((step once)^[t] (four x p)).gone i = true →
      once.partner ((step once)^[t] (four x p)).mo i = i := by
  refine ⟨by revert x p; decide, by revert x p; decide, ?_⟩
  have mo : ∀ t, ((step once)^[t] (four x p)).mo = t := by
    intro t
    induction t with
    | zero => rfl
    | succ t ih => rw [iterate_succ_apply']; change ((step once)^[t] (four x p)).mo + 1 = _; rw [ih]
  intro t i h
  rw [mo]
  rcases Nat.eq_zero_or_pos t with rfl | ht
  · simp [four] at h
  · simp [once, clock, ht.ne']

/-- 0 meets 1; then 1 meets 2 (`x = 1`: a full particle is turned); then 1 meets 3 -/
def thrice (fast : ℕ → Fin 4 → Bool) : Mechanics (Fin 4) ℕ :=
  clock (fun t => if t = 0 then Equiv.swap 0 1 else if t = 1 then Equiv.swap 1 2 else
    if t = 2 then Equiv.swap 1 3 else Equiv.refl _)
    (by intro t; by_cases h : t = 0 <;> by_cases h1 : t = 1 <;> by_cases h2 : t = 2 <;> simp [h, h1, h2])
    fast

/-- **Control 1: the fast partner is met again.** Particle 1 is the fast one at time 0, then it is
caught (slow at time 1, slow at time 2 when the fast particle 3 takes its slot). Both record digits
are plain facts, on particles 0 and 1. -/
theorem control_caught :
    let R := thrice fun t i => decide (t = 0 ∧ i = 1 ∨ t = 2 ∧ i = 3)
    ∀ x p, ((step R)^[3] (four x p)).inn 0 = (x, none) ∧ ((step R)^[3] (four x p)).inn 1 = (p, none) := by
  decide

/-- **Control 2: why the digits of the gone ones aren't counted as seen.** Here the CARRIER is the
fast one: it flies off bare, with the plain fact `x`, and never meets anybody, as `limit` asks. Its
slot stays behind on particle 1 and is read as before. Whoever counted ALL bare digits as known, also
those of the particles that are gone, would have both record digits. -/
theorem control_carrier_flies :
    let R := thrice fun t i => decide (t = 0 ∧ i = 0 ∨ t = 2 ∧ i = 3)
    ∀ x p, ((step R)^[3] (four x p)).inn 0 = (x, none) ∧ ((step R)^[3] (four x p)).inn 1 = (p, none) ∧
      ((step R)^[3] (four x p)).gone 0 = true ∧ ((step R)^[3] (four x p)).gone 1 = false ∧
      ∀ t < 3, ∀ i, ((step R)^[t] (four x p)).gone i = true →
        R.partner ((step R)^[t] (four x p)).mo i = i := by
  decide

end Controls
end OneLaw

#print axioms OneLaw.table_twice
#print axioms OneLaw.push_facts
#print axioms OneLaw.contact_twice
#print axioms OneLaw.contact_keeps
#print axioms OneLaw.limit
#print axioms OneLaw.example_split
#print axioms OneLaw.control_caught
#print axioms OneLaw.control_carrier_flies
