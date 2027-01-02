import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-! # The wind law (S1): exact late answers, bounded early extraction

`I`  places of the matter row (any set, also endless);  `D`  digits (any commutative group);
`k = q + 1` digits in a record field, `q` digits in a wind token;  `M`  all of the memory except the
answer digits (any set).  Matter exists in row `y = 0` only; the wind blows along `y ∈ ℤ`. -/
namespace Protect
open Function Finset

/-! ## 1. The law -/

/-- What a matter place can do to its record field in one step. -/
inductive Cmd (q : ℕ)
  | idle
  /-- answer += digit `s`; all OTHER digits change places with the wind token -/
  | read (s : Fin (q + 1))
  /-- digit `s` += answer digit -/
  | write (s : Fin (q + 1))
  /-- the gentle contact: answer += digit `s`, nothing else. The wind law does NOT offer it. -/
  | peek (s : Fin (q + 1))

variable {I N D M : Type*} [AddCommGroup D] {q : ℕ}

/-- One place: (answer digit, record field, wind token) before and after. -/
def touch : Cmd q → D × (Fin (q + 1) → D) × (Fin q → D) → D × (Fin (q + 1) → D) × (Fin q → D)
  | .idle, z => z
  | .read s, z => (z.1 + z.2.1 s, z.2.1, z.2.2)
  | .write s, z => (z.1, update z.2.1 s (z.2.1 s + z.1), z.2.2)
  | .peek s, z => (z.1 + z.2.1 s, z.2.1, z.2.2)

/-- The free choices in the law: `cmd` what each place does (it may depend on the memory, so the dial
is adaptive), `rule` ANY one-to-one rule on the whole memory, `carry` any exchange of record fields
between places, decided by the memory. -/
structure Law (I D M : Type*) (q : ℕ) where
  cmd : M → I → Cmd q
  rule : Equiv.Perm ((I → D) × M)
  carry : (I → D) × M → Equiv.Perm I

/-- The law offers no gentle contact. -/
def Law.NoPeek (L : Law I D M q) : Prop := ∀ m i s, L.cmd m i ≠ .peek s

/-- A state of the world: answer digits and rest of the memory, record fields, wind at every
place `(i, y)`. -/
@[ext] structure World (I D M : Type*) (q : ℕ) where
  mem : (I → D) × M
  X : I → Fin (q + 1) → D
  wind : I → ℤ → Fin q → D

/-- place `i` of the matter row and the wind token that is there -/
def World.at (w : World I D M q) (i : I) : D × (Fin (q + 1) → D) × (Fin q → D) :=
  (w.mem.1 i, w.X i, w.wind i 0)

/-- 1. contact, at all places at once -/
def contact (L : Law I D M q) (w : World I D M q) : World I D M q where
  mem := (fun i => (touch (L.cmd w.mem.2 i) (w.at i)).1, w.mem.2)
  X := fun i => (touch (L.cmd w.mem.2 i) (w.at i)).2.1
  wind := fun i y => if y = 0 then (touch (L.cmd w.mem.2 i) (w.at i)).2.2 else w.wind i y
/-- 2. the memory follows its rule -/
def think (L : Law I D M q) (w : World I D M q) : World I D M q := { w with mem := L.rule w.mem }
/-- 3. record fields are carried -/
def carry (L : Law I D M q) (w : World I D M q) : World I D M q :=
  { w with X := fun i => w.X (L.carry w.mem i) }
/-- 4. the wind moves up by `v` places (the wind law has `v = 1`) -/
def blow (v : ℤ) (w : World I D M q) : World I D M q := { w with wind := fun i y => w.wind i (y - v) }

/-- One step of the world. -/
def step (v : ℤ) (L : Law I D M q) (w : World I D M q) : World I D M q :=
  blow v (carry L (think L (contact L w)))

theorem touch_bijective (c : Cmd q) : Bijective (touch (D := D) c) := by
  cases c with
  | idle => exact bijective_id
  | read s =>
    refine bijective_iff_has_inverse.2 ⟨fun z => (z.1 - z.2.1 s, z.2.1, z.2.2), fun z => ?_, fun z => ?_⟩
      <;> simp [touch]
  | write s =>
    refine bijective_iff_has_inverse.2 ⟨fun z => (z.1, update z.2.1 s (z.2.1 s - z.1), z.2.2),
      fun z => ?_, fun z => ?_⟩ <;> simp [touch]
  | peek s =>
    refine bijective_iff_has_inverse.2 ⟨fun z => (z.1 - z.2.1 s, z.2.1, z.2.2), fun z => ?_,
      fun z => ?_⟩ <;> simp [touch]

/-- **(a) The law is one-to-one and onto on ALL states**, for every memory rule and wind speed. -/
theorem step_bijective (v : ℤ) (L : Law I D M q) : Bijective (step v L) := by
  have h1 : Bijective (contact L) := by
    choose g hg1 hg2 using fun c : Cmd q => bijective_iff_has_inverse.1 (touch_bijective (D := D) c)
    refine bijective_iff_has_inverse.2 ⟨fun w =>
      { mem := (fun i => (g (L.cmd w.mem.2 i) (w.at i)).1, w.mem.2)
        X := fun i => (g (L.cmd w.mem.2 i) (w.at i)).2.1
        wind := fun i y => if y = 0 then (g (L.cmd w.mem.2 i) (w.at i)).2.2 else w.wind i y },
      fun w => ?_, fun w => ?_⟩
    · have : ∀ i, g (L.cmd w.mem.2 i) ((contact L w).at i) = w.at i := fun i => hg1 _ _
      ext i
      · exact congrArg (fun z => z.1) (this i)
      · rfl
      · exact congrFun (congrArg (fun z => z.2.1) (this i)) _
      · rename_i y j
        by_cases hy : y = 0
        · subst hy
          refine Eq.trans ?_ (congrFun (congrArg (fun z => z.2.2) (this i)) j)
          change (if (0 : ℤ) = 0 then (_ : Fin q → D) else (contact L w).wind i 0) j = _
          rw [if_pos rfl]; rfl
        · simp [contact, hy]
    · set u : World I D M q := { mem := (fun i => (g (L.cmd w.mem.2 i) (w.at i)).1, w.mem.2)
                                 X := fun i => (g (L.cmd w.mem.2 i) (w.at i)).2.1
                                 wind := fun i y => if y = 0 then
                                   (g (L.cmd w.mem.2 i) (w.at i)).2.2 else w.wind i y } with hu
      have : ∀ i, touch (L.cmd w.mem.2 i) (u.at i) = w.at i := fun i => hg2 _ _
      change contact L u = w
      ext i
      · exact congrArg (fun z => z.1) (this i)
      · rfl
      · exact congrFun (congrArg (fun z => z.2.1) (this i)) _
      · rename_i y j
        by_cases hy : y = 0
        · subst hy
          refine Eq.trans ?_ (congrFun (congrArg (fun z => z.2.2) (this i)) j)
          change (if (0 : ℤ) = 0 then (_ : Fin q → D) else (contact L u).wind i 0) j = _
          rw [if_pos rfl]; rfl
        · simp [contact, hu, hy]
  have h2 : Bijective (think L) := bijective_iff_has_inverse.2
    ⟨fun w => { w with mem := L.rule.symm w.mem }, fun w => by simp [think], fun w => by simp [think]⟩
  have h3 : Bijective (carry L) := bijective_iff_has_inverse.2
    ⟨fun w => { w with X := fun i => w.X ((L.carry w.mem).symm i) },
      fun w => by simp [carry], fun w => by simp [carry]⟩
  have h4 : Bijective (blow (I := I) (D := D) (M := M) (q := q) v) := bijective_iff_has_inverse.2
    ⟨blow (-v), fun w => by simp [blow], fun w => by simp [blow]⟩
  exact h4.comp (h3.comp (h2.comp h1))

/-! ## 2. One digit per field -/

/-- The start: memory `c`, wind `h`, record `U` lying at the places `pos`, other fields `X₀`. -/
noncomputable def start (c : (I → D) × M) (h : I → ℤ → Fin q → D) (X₀ : I → Fin (q + 1) → D) (pos : N → I)
    (U : N → Fin (q + 1) → D) : World I D M q := ⟨c, extend pos U X₀, h⟩

/-- bookkeeping of the proof: where record field `n` is now, and which digit was asked first -/
def follow (L : Law I D M q) (w : World I D M q) (g : (N → I) × (N → Option (Fin (q + 1)))) :
    (N → I) × (N → Option (Fin (q + 1))) :=
  (fun n => (L.carry (think L (contact L w)).mem).symm (g.1 n),
   fun n => match g.2 n with
    | some s => some s
    | none => match L.cmd w.mem.2 (g.1 n) with
      | .read s => some s
      | _ => none)

def book (v : ℤ) (L : Law I D M q) (w : World I D M q) (pos : N → I) :
    ℕ → (N → I) × (N → Option (Fin (q + 1)))
  | 0 => (pos, fun _ => none)
  | t + 1 => follow L ((step v L)^[t] w) (book v L w pos t)

/-- what the comparison of two runs keeps -/
structure Alike (U U' : N → Fin (q + 1) → D) (w w' : World I D M q)
    (g : (N → I) × (N → Option (Fin (q + 1)))) : Prop where
  mem : w.mem = w'.mem
  wind : ∀ i y, y ≤ 0 → w.wind i y = w'.wind i y
  inj : Injective g.1
  same : ∀ i, (∀ n, g.1 n = i → g.2 n ≠ none) → w.X i = w'.X i
  diff : ∀ n, g.2 n = none → ∀ j, w.X (g.1 n) j - w'.X (g.1 n) j = U n j - U' n j

theorem alike_step {L : Law I D M q} (hL : L.NoPeek) {U U' : N → Fin (q + 1) → D}
    {w w' : World I D M q} {g : (N → I) × (N → Option (Fin (q + 1)))} (h : Alike U U' w w' g)
    (ha : ∀ n s, (follow L w g).2 n = some s → U n s = U' n s) :
    Alike U U' (step 1 L w) (step 1 L w') (follow L w g) ∧ follow L w' g = follow L w g := by
  obtain ⟨hm, hw, hi, hs, hd⟩ := h
  have hm2 : w'.mem.2 = w.mem.2 := by rw [hm]
  -- places without an unread record field: everything there is alike
  have A : ∀ i, (∀ n, g.1 n = i → g.2 n ≠ none) → w.at i = w'.at i := fun i hin => by
    simp only [World.at, hm, hs i hin, hw i 0 le_rfl]
  -- places with an unread record field
  have B : ∀ n, g.2 n = none →
      (touch (L.cmd w.mem.2 (g.1 n)) (w.at (g.1 n))).1
        = (touch (L.cmd w.mem.2 (g.1 n)) (w'.at (g.1 n))).1 ∧
      ((follow L w g).2 n ≠ none → (touch (L.cmd w.mem.2 (g.1 n)) (w.at (g.1 n))).2.1
        = (touch (L.cmd w.mem.2 (g.1 n)) (w'.at (g.1 n))).2.1) ∧
      ((follow L w g).2 n = none → ∀ j, (touch (L.cmd w.mem.2 (g.1 n)) (w.at (g.1 n))).2.1 j
        - (touch (L.cmd w.mem.2 (g.1 n)) (w'.at (g.1 n))).2.1 j = U n j - U' n j) := by
    intro n hn
    have hf := ha n
    have hdn := hd n hn
    have h0 := hw (g.1 n) 0 le_rfl
    simp only [follow, hn] at hf ⊢
    have hnp := hL w.mem.2 (g.1 n)
    cases hc : L.cmd w.mem.2 (g.1 n) with
    | idle => simpa [touch, World.at, hm] using hdn
    | read s =>
      rw [hc] at hf
      have hx : w.X (g.1 n) s = w'.X (g.1 n) s := by
        have := hdn s; rw [hf s rfl, sub_self, sub_eq_zero] at this; exact this
      simp [touch, World.at, hm, hx, h0]
    | write s =>
      refine ⟨by simp [touch, World.at, hm], by simp, fun _ j => ?_⟩
      by_cases hj : j = s
      · subst hj; simp [touch, World.at, hm, ← hdn]
      · simp [touch, World.at, hj, ← hdn]
    | peek s => exact absurd hc (hnp s)
  have hmem : (contact L w).mem = (contact L w').mem := by
    refine Prod.ext (funext fun i => ?_) (by simp [contact, hm])
    change (touch (L.cmd w.mem.2 i) (w.at i)).1 = (touch (L.cmd w'.mem.2 i) (w'.at i)).1
    rw [hm2]
    by_cases hin : ∀ n, g.1 n = i → g.2 n ≠ none
    · rw [A i hin]
    · push Not at hin
      obtain ⟨n, rfl, hn⟩ := hin
      exact (B n hn).1
  have hmem' : (think L (contact L w)).mem = (think L (contact L w')).mem := by
    simp only [think, hmem]
  have hfol : follow L w' g = follow L w g := by simp only [follow, hm2, hmem']
  have grow : ∀ n, g.2 n ≠ none → (follow L w g).2 n ≠ none := by
    intro n hn
    obtain ⟨s, hs⟩ := Option.ne_none_iff_exists'.1 hn
    simp [follow, hs]
  refine ⟨⟨hmem', ?_, ?_, ?_, ?_⟩, hfol⟩
  · intro i y hy
    have hy' : y - 1 ≠ 0 := by omega
    simp only [step, blow, carry, think, contact, hy', if_false]
    exact hw i _ (by omega)
  · exact (Equiv.injective _).comp hi
  · intro i hin
    change (contact L w).X (L.carry (think L (contact L w)).mem i)
      = (contact L w').X (L.carry (think L (contact L w')).mem i)
    rw [← hmem']
    set i' := L.carry (think L (contact L w)).mem i with hi'
    change (touch (L.cmd w.mem.2 i') (w.at i')).2.1 = (touch (L.cmd w'.mem.2 i') (w'.at i')).2.1
    rw [hm2]
    have hin' : ∀ n, g.1 n = i' → (follow L w g).2 n ≠ none := fun n hn => hin n (by
      change (L.carry _).symm (g.1 n) = i
      rw [hn, hi', Equiv.symm_apply_apply])
    by_cases hun : ∀ n, g.1 n = i' → g.2 n ≠ none
    · rw [A i' hun]
    · push Not at hun
      obtain ⟨n, hn1, hn⟩ := hun
      have := (B n hn).2.1 (hin' n hn1)
      rwa [hn1] at this
  · intro n hn j
    have hn0 : g.2 n = none := by
      by_contra h; exact grow n h hn
    change (contact L w).X (L.carry (think L (contact L w)).mem ((L.carry _).symm (g.1 n))) j
      - (contact L w').X (L.carry (think L (contact L w')).mem ((L.carry _).symm (g.1 n))) j = _
    rw [← hmem', Equiv.apply_symm_apply]
    change (touch (L.cmd w.mem.2 (g.1 n)) (w.at (g.1 n))).2.1 j
      - (touch (L.cmd w'.mem.2 (g.1 n)) (w'.at (g.1 n))).2.1 j = _
    rw [hm2]; exact (B n hn0).2.2 hn j

theorem book_grows (v : ℤ) (L : Law I D M q) (w : World I D M q) (pos : N → I) {t T : ℕ}
    (htT : t ≤ T) (n : N) (s : Fin (q + 1)) (h : (book v L w pos t).2 n = some s) :
    (book v L w pos T).2 n = some s := by
  induction htT with
  | refl => exact h
  | step _ ih => simp [book, follow, ih]

/-- the memory at time `t` in the run that starts with the record `U`; wind speed `v` -/
noncomputable def memAt (v : ℤ) (L : Law I D M q) (c : (I → D) × M) (h : I → ℤ → Fin q → D) (X₀ : I → Fin (q + 1) → D)
    (pos : N → I) (U : N → Fin (q + 1) → D) (t : ℕ) : (I → D) × M :=
  ((step v L)^[t] (start c h X₀ pos U)).mem

/-- **(b) One digit per field, chosen adaptively (S1, Theorem A).** Any law of the class without
gentle contact, any start of memory, wind and other fields, any time `T`. For every record `U` there
is a list `ask U` naming at most one digit in each field, such that any other record `U'` with the
same values of just these digits gives the same memory at ALL times up to `T` (and the same list). -/
theorem one_digit_per_field (L : Law I D M q) (hL : L.NoPeek) (c : (I → D) × M)
    (h : I → ℤ → Fin q → D) (X₀ : I → Fin (q + 1) → D) (pos : N → I) (hpos : Injective pos) (T : ℕ) :
    ∃ ask : (N → Fin (q + 1) → D) → N → Option (Fin (q + 1)), ∀ U U',
      (∀ n s, ask U n = some s → U n s = U' n s) →
      ask U' = ask U ∧ ∀ t ≤ T, memAt 1 L c h X₀ pos U' t = memAt 1 L c h X₀ pos U t := by
  refine ⟨fun U => (book 1 L (start c h X₀ pos U) pos T).2, fun U U' hU => ?_⟩
  have key : ∀ t ≤ T, Alike U U' ((step 1 L)^[t] (start c h X₀ pos U))
      ((step 1 L)^[t] (start c h X₀ pos U')) (book 1 L (start c h X₀ pos U) pos t) ∧
      book 1 L (start c h X₀ pos U') pos t = book 1 L (start c h X₀ pos U) pos t := by
    intro t
    induction t with
    | zero =>
      refine fun _ => ⟨⟨rfl, fun _ _ _ => rfl, hpos, fun i hi => ?_, fun n _ j => ?_⟩, rfl⟩
      · have : ¬ ∃ n, pos n = i := fun ⟨n, hn⟩ => hi n hn rfl
        change extend pos U X₀ i = extend pos U' X₀ i
        rw [extend_apply' _ _ _ this, extend_apply' _ _ _ this]
      · change extend pos U X₀ (pos n) j - extend pos U' X₀ (pos n) j = _
        rw [hpos.extend_apply, hpos.extend_apply]
    | succ t ih =>
      intro ht
      obtain ⟨h1, h2⟩ := ih (by omega)
      have := alike_step hL h1 fun n s hs => hU n s (book_grows 1 L _ pos ht n s hs)
      rw [iterate_succ_apply', iterate_succ_apply']
      refine ⟨this.1, ?_⟩
      change follow L _ (book 1 L _ pos t) = follow L _ (book 1 L _ pos t)
      rw [h2]; exact this.2
  exact ⟨congrArg Prod.snd (key T le_rfl).2, fun t ht => (key t ht).1.mem.symm⟩

end Protect
