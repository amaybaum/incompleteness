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
import Mathlib.Tactic.DeriveFintype
import Mathlib.Tactic.FinCases

/-! # A uniform local law whose questions arrive as messages and whose answers become questions

Sections 1-4 are copied from Protect.lean without change (the class of laws and its limit). Sections
5-9 are the new law. It replaces `Protect.local_law`, whose dials never change; that its limit there
owed nothing to the wind was found by the critic K2 (LEAN-CRITIC.md, L1), who also gave a first repair
(Repair.lean, `dialLaw`). Matter exists in row `y = 0` only; "every place" means every place ALONG
that row. -/
namespace LocalLaw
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
  | .read s, z => (z.1 + z.2.1 s, s.insertNth (α := fun _ => D) (z.2.1 s) z.2.2,
      s.removeNth z.2.1)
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
    refine bijective_iff_has_inverse.2 ⟨fun z => (z.1 - z.2.1 s,
      s.insertNth (α := fun _ => D) (z.2.1 s) z.2.2, s.removeNth z.2.1), fun z => ?_, fun z => ?_⟩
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

/-! ## 3. Counting: what a history with one digit per field can be worth -/
section Count
variable [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D] {H : Type*}

/-- put the digit of `U` named by `a` together with the other digits `V` -/
def mix (a : N → Fin (q + 1)) (U : N → Fin (q + 1) → D) (V : N → Fin q → D) :
    N → Fin (q + 1) → D := fun n => (a n).insertNth (α := fun _ => D) (U n (a n)) (V n)

/-- `hist U` is fixed by the digits of `U` named by `a U` -/
def OneDigit (hist : (N → Fin (q + 1) → D) → H)
    (a : (N → Fin (q + 1) → D) → N → Fin (q + 1)) : Prop :=
  ∀ U U', (∀ n, U n (a U n) = U' n (a U n)) → a U' = a U ∧ hist U' = hist U

omit [AddCommGroup D] [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D] in
theorem OneDigit.mix {hist : (N → Fin (q + 1) → D) → H}
    {a : (N → Fin (q + 1) → D) → N → Fin (q + 1)} (h : OneDigit hist a) (U V) :
    a (mix (a U) U V) = a U ∧ hist (mix (a U) U V) = hist U :=
  h U _ fun n => by simp [LocalLaw.mix]

omit [AddCommGroup D] in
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

omit [AddCommGroup D] in
/-- how often the digit at `s` of a filled-up field equals `g`, if `V` fills the places other than `a` -/
theorem fill_count (a s : Fin (q + 1)) (u g : D) :
    (∑ v : Fin q → D, if g = a.insertNth (α := fun _ => D) u v s then (1 : ℚ) else 0)
      ≤ (Fintype.card D : ℚ) ^ q * (if s = a then (1 : ℚ) else 1 / (Fintype.card D : ℚ)) := by
  have hd : (0 : ℚ) < Fintype.card D := by exact_mod_cast Fintype.card_pos_iff.2 ⟨g⟩
  by_cases hs : s = a
  · rw [if_pos hs, mul_one]
    refine le_trans (Finset.sum_le_sum fun v _ =>
      (by split_ifs <;> norm_num : _ ≤ (1 : ℚ))) ?_
    simp
  · obtain ⟨j, rfl⟩ := Fin.exists_succAbove_eq hs
    rw [if_neg hs, mul_one_div, le_div_iff₀ hd]
    simp only [Fin.insertNth_apply_succAbove]
    rw [Finset.sum_boole]
    have : ((univ.filter fun v : Fin q → D => g = v j) ×ˢ (univ : Finset D)).card
        ≤ (univ : Finset (Fin q → D)).card := by
      refine Finset.card_le_card_of_injOn (fun p => update p.1 j p.2) (fun _ _ => by simp) ?_
      rintro ⟨v, x⟩ hv ⟨v', x'⟩ hv' he
      simp only [coe_product, coe_filter, mem_univ, true_and, coe_univ, Set.mem_prod,
        Set.mem_ofPred_eq, Set.mem_univ, and_true] at hv hv'
      simp only at he
      refine Prod.ext (funext fun i => ?_) (by simpa using congrFun he j)
      by_cases hi : i = j
      · subst hi; exact hv.symm.trans hv'
      · simpa [hi] using congrFun he i
    rw [card_product, card_univ, card_univ] at this
    simp only [Fintype.card_pi, Fintype.card_fin, prod_const, card_univ] at this
    exact_mod_cast this

omit [AddCommGroup D] in
theorem late_count {hist : (N → Fin (q + 1) → D) → H}
    {a : (N → Fin (q + 1) → D) → N → Fin (q + 1)} (h : OneDigit hist a) [Nonempty D]
    (G : H → (N → Fin (q + 1)) → N → D) :
    ((univ.filter fun p : (N → Fin (q + 1) → D) × (N → Fin (q + 1)) =>
        ∀ n, G (hist p.1) p.2 n = p.1 n (p.2 n)).card : ℚ)
      ≤ Fintype.card (N → Fin (q + 1) → D) * (1 + q / Fintype.card D) ^ Fintype.card N := by
  have hd : (0 : ℚ) < Fintype.card D := by exact_mod_cast Fintype.card_pos
  let f : (N → Fin (q + 1) → D) → (N → Fin (q + 1)) → ℚ := fun U s =>
    if ∀ n, G (hist U) s n = U n (s n) then 1 else 0
  -- changing the digits that were not asked is an exchange on pairs (record, spare digits)
  let Ψ : (N → Fin (q + 1) → D) × (N → Fin q → D) → (N → Fin (q + 1) → D) × (N → Fin q → D) :=
    fun p => (mix (a p.1) p.1 p.2, fun n => (a p.1 n).removeNth (p.1 n))
  have hΨ : Involutive Ψ := by
    rintro ⟨U, V⟩
    have e := (h.mix U V).1
    refine Prod.ext (funext fun n => ?_) (funext fun n => ?_)
    · simp only [Ψ, e]; simp [mix]
    · simp only [Ψ, e]; simp [mix]
  have inner : ∀ U, ∑ s, ∑ V, f (mix (a U) U V) s
      ≤ ((Fintype.card D : ℚ) ^ q * (1 + q / Fintype.card D)) ^ Fintype.card N := by
    intro U
    have h1 : ∀ s : N → Fin (q + 1), ∑ V, f (mix (a U) U V) s
        ≤ ∏ n, ((Fintype.card D : ℚ) ^ q * (if s n = a U n then (1 : ℚ) else 1 / (Fintype.card D : ℚ))) := by
      intro s
      have h2 : ∀ V, f (mix (a U) U V) s = ∏ n, if G (hist U) s n
          = (a U n).insertNth (α := fun _ => D) (U n (a U n)) (V n) (s n) then (1 : ℚ) else 0 := by
        intro V
        simp only [f, (h.mix U V).2, Finset.prod_boole, mem_univ, forall_const]
        rfl
      have h3 := Finset.prod_univ_sum (R := ℚ) (fun _ : N => (univ : Finset (Fin q → D)))
        (fun n v => if G (hist U) s n
          = (a U n).insertNth (α := fun _ => D) (U n (a U n)) v (s n) then (1 : ℚ) else 0)
      rw [Fintype.piFinset_univ] at h3
      rw [Finset.sum_congr rfl fun V _ => h2 V, ← h3]
      exact Finset.prod_le_prod
        (fun n _ => Finset.sum_nonneg fun v _ => by split_ifs <;> norm_num)
        fun n _ => fill_count _ _ _ _
    refine le_trans (Finset.sum_le_sum fun s _ => h1 s) (le_of_eq ?_)
    have h3 := Finset.prod_univ_sum (R := ℚ) (fun _ : N => (univ : Finset (Fin (q + 1))))
      (fun n s => (Fintype.card D : ℚ) ^ q * (if s = a U n then (1 : ℚ) else 1 / (Fintype.card D : ℚ)))
    rw [Fintype.piFinset_univ] at h3
    rw [← h3]
    have h4 : ∀ n, ∑ s, (Fintype.card D : ℚ) ^ q * (if s = a U n then (1 : ℚ) else 1 / (Fintype.card D : ℚ))
        = (Fintype.card D : ℚ) ^ q * (1 + q / Fintype.card D) := by
      intro n
      rw [← Finset.mul_sum, Fin.sum_univ_succAbove _ (a U n)]
      simp [Fin.succAbove_ne, div_eq_mul_inv]
    rw [Finset.prod_congr rfl fun n _ => h4 n, Finset.prod_const, card_univ]
  have hV : (Fintype.card (N → Fin q → D) : ℚ) = ((Fintype.card D : ℚ) ^ q) ^ Fintype.card N := by
    simp [Fintype.card_pi]
  have hVpos : (0 : ℚ) < Fintype.card (N → Fin q → D) := by rw [hV]; positivity
  have hcount : ((univ.filter fun p : (N → Fin (q + 1) → D) × (N → Fin (q + 1)) =>
      ∀ n, G (hist p.1) p.2 n = p.1 n (p.2 n)).card : ℚ) = ∑ s, ∑ U, f U s := by
    rw [← Finset.sum_boole, Fintype.sum_prod_type_right]
  have hswap : ∀ s, (Fintype.card (N → Fin q → D) : ℚ) * ∑ U, f U s
      = ∑ U, ∑ V, f (mix (a U) U V) s := by
    intro s
    have e1 : ∑ p : (N → Fin (q + 1) → D) × (N → Fin q → D), f (Ψ p).1 s
        = ∑ p : (N → Fin (q + 1) → D) × (N → Fin q → D), f p.1 s :=
      Equiv.sum_comp hΨ.toPerm fun p => f p.1 s
    rw [Fintype.sum_prod_type, Fintype.sum_prod_type] at e1
    simp only [Finset.sum_const, card_univ, nsmul_eq_mul, ← Finset.mul_sum] at e1
    exact e1.symm
  rw [hcount]
  refine le_of_mul_le_mul_left ?_ hVpos
  rw [Finset.mul_sum, Finset.sum_congr rfl fun s _ => hswap s, Finset.sum_comm]
  refine le_trans (Finset.sum_le_sum fun U _ => inner U) (le_of_eq ?_)
  rw [Finset.sum_const, card_univ, nsmul_eq_mul, mul_pow, hV]; ring

end Count

/-! ## 4. What insiders can have beforehand -/
section Beforehand
variable [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D]

/-- everything the memory ever held up to time `T` -/
noncomputable def history (v : ℤ) (L : Law I D M q) (c : (I → D) × M) (h : I → ℤ → Fin q → D)
    (X₀ : I → Fin (q + 1) → D) (pos : N → I) (T : ℕ) (U : N → Fin (q + 1) → D) :
    Fin (T + 1) → (I → D) × M := fun t => memAt v L c h X₀ pos U t

omit [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D] in
theorem history_oneDigit (L : Law I D M q) (hL : L.NoPeek) (c : (I → D) × M)
    (h : I → ℤ → Fin q → D) (X₀ : I → Fin (q + 1) → D) (pos : N → I) (hpos : Injective pos) (T : ℕ) :
    ∃ a, OneDigit (history 1 L c h X₀ pos T) a := by
  obtain ⟨ask, hask⟩ := one_digit_per_field L hL c h X₀ pos hpos T
  refine ⟨fun U n => (ask U n).getD 0, fun U U' hU => ?_⟩
  have := hask U U' fun n s hs => by have := hU n; simpa [hs] using this
  exact ⟨by simp only [this.1], funext fun t => this.2 t (by omega)⟩

/-- **(b1) Naming the whole record.** For every start and every guess rule `G`, which may use all
that the memory ever held up to time `T`: at most `d ^ n` of the `d ^ (n k)` records are named rightly.
(So for ANY prior of the record that is independent of the start, or conditionally on the start, the
chance is at most `d ^ n` times the chance of the likeliest record; for evenly drawn records it is at
most `d ^ n / d ^ (n k)`.) -/
theorem beforehand_all (L : Law I D M q) (hL : L.NoPeek) (c : (I → D) × M)
    (h : I → ℤ → Fin q → D) (X₀ : I → Fin (q + 1) → D) (pos : N → I) (hpos : Injective pos) (T : ℕ)
    (G : (Fin (T + 1) → (I → D) × M) → N → Fin (q + 1) → D) :
    (univ.filter fun U => G (history 1 L c h X₀ pos T U) = U).card
      ≤ Fintype.card D ^ Fintype.card N := by
  obtain ⟨a, ha⟩ := history_oneDigit L hL c h X₀ pos hpos T
  exact name_all ha G

/-- The chance that, for an evenly drawn record `U` and an evenly drawn question string `s`
independent of it, the rule `G` finds from the history up to time `T` ALL the answers `U n (s n)`. -/
noncomputable def chance (L : Law I D M q) (c : (I → D) × M) (h : I → ℤ → Fin q → D)
    (X₀ : I → Fin (q + 1) → D) (pos : N → I) (T : ℕ)
    (G : (Fin (T + 1) → (I → D) × M) → (N → Fin (q + 1)) → N → D) : ℚ :=
  (univ.filter fun p : (N → Fin (q + 1) → D) × (N → Fin (q + 1)) =>
      ∀ n, G (history 1 L c h X₀ pos T p.1) p.2 n = p.1 n (p.2 n)).card
    / Fintype.card ((N → Fin (q + 1) → D) × (N → Fin (q + 1)))

/-- **(b2) Late question, answers wanted beforehand.** The chance is at most
`(1/k + (1 - 1/k)/d) ^ n`, for every start, plan and time. -/
theorem beforehand_late (L : Law I D M q) (hL : L.NoPeek) (c : (I → D) × M)
    (h : I → ℤ → Fin q → D) (X₀ : I → Fin (q + 1) → D) (pos : N → I) (hpos : Injective pos) (T : ℕ)
    (G : (Fin (T + 1) → (I → D) × M) → (N → Fin (q + 1)) → N → D) :
    chance L c h X₀ pos T G
      ≤ (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D) ^ Fintype.card N := by
  obtain ⟨a, ha⟩ := history_oneDigit L hL c h X₀ pos hpos T
  have h1 := late_count ha G
  have hd : (0 : ℚ) < Fintype.card D := by exact_mod_cast Fintype.card_pos
  have hU : (0 : ℚ) < Fintype.card (N → Fin (q + 1) → D) := by exact_mod_cast Fintype.card_pos
  have hs : (Fintype.card (N → Fin (q + 1)) : ℚ) = (q + 1) ^ Fintype.card N := by simp
  have e : (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D)
      = (1 + q / Fintype.card D) / (q + 1) := by field_simp; ring
  unfold chance
  rw [Fintype.card_prod, Nat.cast_mul, hs, e, div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
  calc _ ≤ _ := mul_le_mul_of_nonneg_right h1 (by positivity)
    _ = _ := by ring

end Beforehand

/-! ## 5. The law -/
section TheLaw

/-- what a place is doing -/
inductive Mode
  | off
  | wait
  | done
  deriving DecidableEq

instance : Fintype Mode := ⟨{.off, .wait, .done}, by rintro ⟨⟩ <;> decide⟩

/-- what lies in the message cell of a place -/
inductive Msg (q : ℕ)
  | none
  /-- a question that wants to be answered -/
  | fresh (s : Fin (q + 1))
  /-- a message that has delivered its question and carries an old dial value -/
  | spent (d : Fin (q + 1))
  deriving DecidableEq, Fintype

variable {A : Type*}

/-- the memory of ONE place besides its answer digit: mode, dial, and a letter of `A` -/
abbrev Rest (A : Type*) (q : ℕ) := Mode × Fin (q + 1) × A

/-- What one place does in its memory: (answer digit, rest, message cell) before and after.
* A waiting place with a fresh question `s` in its message cell: `e` acts on (answer digit, dial now
  `s`, letter); the place is done; the old dial leaves as a spent message.
* A done place with a spent message: it waits again, and its dial leaves as a FRESH question.
* Otherwise nothing. -/
def act (e : Equiv.Perm (D × Fin (q + 1) × A)) : Equiv.Perm (D × Rest A q × Msg q) where
  toFun
    | (r, (.wait, d, a), .fresh s) =>
        ((e (r, s, a)).1, (.done, (e (r, s, a)).2.1, (e (r, s, a)).2.2), .spent d)
    | (r, (.done, s, a), .spent d) => (r, (.wait, d, a), .fresh s)
    | z => z
  invFun
    | (r, (.done, s, a), .spent d) =>
        ((e.symm (r, s, a)).1, (.wait, d, (e.symm (r, s, a)).2.2), .fresh (e.symm (r, s, a)).2.1)
    | (r, (.wait, d, a), .fresh s) => (r, (.done, s, a), .spent d)
    | z => z
  left_inv := by rintro ⟨r, ⟨_ | _ | _, d, a⟩, _ | _ | _⟩ <;> simp
  right_inv := by rintro ⟨r, ⟨_ | _ | _, d, a⟩, _ | _ | _⟩ <;> simp

/-- the memory besides the answer digits, of the whole row -/
abbrev Row (A : Type*) (q : ℕ) := (ℤ → Rest A q) × (ℤ → Msg q)

/-- **The law.** Contact: a waiting place with a fresh question `s` reads digit `s` of its field
(all OTHER digits change places with the wind); every other place idles. Then every place does `act`,
and every message moves one place to the right. `gentle = true` is the control law, the same except
that the question is answered by the gentle contact (no exchange). -/
def law (gentle : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A)) : Law ℤ D (Row A q) q where
  cmd m i := match (m.1 i).1, m.2 i with
    | .wait, .fresh s => if gentle then .peek s else .read s
    | _, _ => .idle
  rule :=
    { toFun := fun c =>
        (fun i => (act e (c.1 i, c.2.1 i, c.2.2 i)).1,
         fun i => (act e (c.1 i, c.2.1 i, c.2.2 i)).2.1,
         fun i => (act e (c.1 (i - 1), c.2.1 (i - 1), c.2.2 (i - 1))).2.2)
      invFun := fun c =>
        (fun i => ((act e).symm (c.1 i, c.2.1 i, c.2.2 (i + 1))).1,
         fun i => ((act e).symm (c.1 i, c.2.1 i, c.2.2 (i + 1))).2.1,
         fun i => ((act e).symm (c.1 i, c.2.1 i, c.2.2 (i + 1))).2.2)
      left_inv := fun c => by simp
      right_inv := fun c => by simp }
  carry _ := 1

omit [AddCommGroup D] in
theorem law_noPeek (e : Equiv.Perm (D × Fin (q + 1) × A)) : (law false e).NoPeek := by
  intro m i s
  simp only [law]
  split <;> simp

abbrev RowWorld (D A : Type*) (q : ℕ) := World ℤ D (Row A q) q

/-- everything at place `i` of the row, with the wind above and below it -/
def column (w : RowWorld D A q) (i : ℤ) :
    D × Rest A q × Msg q × (Fin (q + 1) → D) × (ℤ → Fin q → D) :=
  (w.mem.1 i, w.mem.2.1 i, w.mem.2.2 i, w.X i, w.wind i)

/-- one and the same function that gives every column after a step from two columns before it -/
def next (v : ℤ) (gentle : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A))
    (left here : D × Rest A q × Msg q × (Fin (q + 1) → D) × (ℤ → Fin q → D)) :
    D × Rest A q × Msg q × (Fin (q + 1) → D) × (ℤ → Fin q → D) :=
  let cmd : Rest A q → Msg q → Cmd q := fun b m => match b.1, m with
    | .wait, .fresh s => if gentle then .peek s else .read s
    | _, _ => .idle
  let t := fun c : D × Rest A q × Msg q × (Fin (q + 1) → D) × (ℤ → Fin q → D) =>
    touch (cmd c.2.1 c.2.2.1) (c.1, c.2.2.2.1, c.2.2.2.2 0)
  let z := fun c => act e ((t c).1, c.2.1, c.2.2.1)
  ((z here).1, (z here).2.1, (z left).2.2, (t here).2.1,
    fun y => if y - v = 0 then (t here).2.2 else here.2.2.2.2 (y - v))

/-- **Local and uniform along the row.** Column `i` after a step is one fixed function `next`, the
same for every `i`, of the columns `i - 1` and `i` before it. -/
theorem local_uniform (v : ℤ) (gentle : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A))
    (w : RowWorld D A q) (i : ℤ) :
    column (step v (law gentle e) w) i = next v gentle e (column w (i - 1)) (column w i) := rfl

omit [AddCommGroup D] in
/-- **Finitely many states per place**, if digits and letters are finitely many: the memory of one
place, its record field and one wind token. -/
theorem finite_place [Finite D] [Finite A] :
    Finite ((D × Rest A q × Msg q) × (Fin (q + 1) → D) × (Fin q → D)) := inferInstance

/-! ### What one place does in one step -/

/-- A question that meets a waiting place is answered exactly, at once, in ANY state of the world,
however the message came there. -/
theorem answered (v : ℤ) (e : Equiv.Perm (D × Fin (q + 1) × A)) (w : RowWorld D A q) (i : ℤ)
    (d s : Fin (q + 1)) (a : A) (hb : w.mem.2.1 i = (.wait, d, a)) (hm : w.mem.2.2 i = .fresh s) :
    let w' := step v (law false e) w
    let z := e (w.mem.1 i + w.X i s, s, a)
    w'.mem.1 i = z.1 ∧ w'.mem.2.1 i = (.done, z.2.1, z.2.2) ∧ w'.mem.2.2 (i + 1) = .spent d := by
  have hc : (law false e).cmd w.mem.2 i = .read s := by simp [law, hb, hm]
  have ht : (touch ((law false e).cmd w.mem.2 i) (w.at i)).1 = w.mem.1 i + w.X i s := by
    rw [hc]; rfl
  refine ⟨?_, ?_, ?_⟩
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).1 = _
    rw [ht, hb, hm]; rfl
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).2.1 = _
    rw [ht, hb, hm]; rfl
  · change (act e ((touch _ (w.at (i + 1 - 1))).1, w.mem.2.1 (i + 1 - 1), w.mem.2.2 (i + 1 - 1))).2.2 = _
    rw [add_sub_cancel_right, ht, hb, hm]; rfl

/-- the cases in which a place does nothing -/
def Quiet : Mode → Msg q → Prop
  | .wait, .fresh _ => False
  | .done, .spent _ => False
  | _, _ => True

theorem quiet_step (v : ℤ) (gentle : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A))
    (w : RowWorld D A q) (i : ℤ) (h : Quiet (w.mem.2.1 i).1 (w.mem.2.2 i)) :
    let w' := step v (law gentle e) w
    w'.mem.1 i = w.mem.1 i ∧ w'.mem.2.1 i = w.mem.2.1 i ∧ w'.mem.2.2 (i + 1) = w.mem.2.2 i ∧
      w'.X i = w.X i := by
  have hc : (law gentle e).cmd w.mem.2 i = .idle := by
    simp only [law]
    split
    · rename_i h1 h2; rw [h1, h2] at h; exact h.elim
    · rfl
  have ha : ∀ r : D, act e (r, w.mem.2.1 i, w.mem.2.2 i) = (r, w.mem.2.1 i, w.mem.2.2 i) := by
    intro r
    generalize w.mem.2.1 i = b at h ⊢
    generalize w.mem.2.2 i = m at h ⊢
    obtain ⟨mo, d, a⟩ := b
    cases mo <;> cases m <;> first | rfl | exact h.elim
  refine ⟨?_, ?_, ?_, ?_⟩
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).1 = _
    rw [ha, hc]; rfl
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).2.1 = _
    rw [ha]
  · change (act e ((touch _ (w.at (i + 1 - 1))).1, w.mem.2.1 (i + 1 - 1), w.mem.2.2 (i + 1 - 1))).2.2 = _
    rw [add_sub_cancel_right, ha]
  · change (touch ((law gentle e).cmd w.mem.2 i) (w.at i)).2.1 = _
    rw [hc]; rfl

/-- A spent message at a done place: the place waits again and its dial leaves as a question. -/
theorem released (v : ℤ) (gentle : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A))
    (w : RowWorld D A q) (i : ℤ) (d s : Fin (q + 1)) (a : A)
    (hb : w.mem.2.1 i = (.done, s, a)) (hm : w.mem.2.2 i = .spent d) :
    let w' := step v (law gentle e) w
    w'.mem.1 i = w.mem.1 i ∧ w'.mem.2.1 i = (.wait, d, a) ∧ w'.mem.2.2 (i + 1) = .fresh s ∧
      w'.X i = w.X i := by
  have hc : (law gentle e).cmd w.mem.2 i = .idle := by simp [law, hb]
  have ht : touch ((law gentle e).cmd w.mem.2 i) (w.at i) = w.at i := by rw [hc]; rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).1 = _
    rw [ht, hb, hm]; rfl
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).2.1 = _
    rw [hb, hm]; rfl
  · change (act e ((touch _ (w.at (i + 1 - 1))).1, w.mem.2.1 (i + 1 - 1), w.mem.2.2 (i + 1 - 1))).2.2 = _
    rw [add_sub_cancel_right, hb, hm]; rfl
  · change (touch ((law gentle e).cmd w.mem.2 i) (w.at i)).2.1 = _
    rw [ht]; rfl

/-! ## 6. A train of late questions -/

/-- `n + 1` records lie at the places `p 0 < p 1 < ...`, which wait; all other places are off. The
only messages are the fresh questions `s 0, s 1, ...`, one behind the other, the first one `T` places
to the left of `p 0`. Answer digits, dials and letters are arbitrary. -/
structure Train {n : ℕ} (p : Fin (n + 1) → ℤ) (T : ℕ) (s : Fin (n + 1) → Fin (q + 1))
    (c : (ℤ → D) × Row A q) : Prop where
  wait : ∀ j, (c.2.1 (p j)).1 = .wait
  off : ∀ i, (∀ j, i ≠ p j) → (c.2.1 i).1 = .off
  ask : ∀ j : Fin (n + 1), c.2.2 (p 0 - T - j) = .fresh (s j)
  empty : ∀ i, (∀ j : Fin (n + 1), i ≠ p 0 - T - j) → c.2.2 i = .none

omit [AddCommGroup D] in
/-- Such starts exist for every choice of places, delay, questions, digits, dials and letters. -/
theorem train_exists {n : ℕ} (p : Fin (n + 1) → ℤ) (T : ℕ) (s : Fin (n + 1) → Fin (q + 1))
    (r : ℤ → D) (d : ℤ → Fin (q + 1)) (a : ℤ → A) :
    ∃ c : (ℤ → D) × Row A q, Train p T s c ∧ c.1 = r ∧ ∀ i, (c.2.1 i).2 = (d i, a i) := by
  classical
  refine ⟨(r, fun i => (if ∃ j, i = p j then .wait else .off, d i, a i),
    fun i => if h : ∃ j : Fin (n + 1), i = p 0 - T - j then .fresh (s h.choose) else .none),
    ⟨fun j => ?_, fun i h => ?_, fun j => ?_, fun i h => ?_⟩, rfl, fun i => rfl⟩
  · simp
  · simp [h]
  · have h : ∃ l : Fin (n + 1), p 0 - T - (j : ℤ) = p 0 - T - l := ⟨j, rfl⟩
    have : h.choose = j := by
      have := h.choose_spec
      apply Fin.ext; omega
    simp only [dif_pos h, this]
  · have h' : ¬ ∃ j : Fin (n + 1), i = p 0 - T - j := fun ⟨j, hj⟩ => h j hj
    simp only [dif_neg h']

/-- **Late questions are answered exactly.** For every delay `T`, every record `U`, every wind (known
or not, moving at any speed), all other fields and every rule `e`: question `s j` meets record `j` at
time `T + j + (p j - p 0)`. Up to then place `p j` is unchanged; from then on it holds
`e (r + U j (s j), s j, a)`. Before time `T` no message is at any place from `p 0` on. -/
theorem late_answers (v : ℤ) (e : Equiv.Perm (D × Fin (q + 1) × A)) {n : ℕ} (p : Fin (n + 1) → ℤ)
    (hp : StrictMono p) (T : ℕ) (s : Fin (n + 1) → Fin (q + 1)) (c : (ℤ → D) × Row A q)
    (hc : Train p T s c) (h : ℤ → ℤ → Fin q → D) (X₀ : ℤ → Fin (q + 1) → D)
    (U : Fin (n + 1) → Fin (q + 1) → D) :
    let m := memAt v (law false e) c h X₀ p U
    (∀ j, ∀ t : ℕ, (t : ℤ) ≤ T + j + (p j - p 0) →
      (m t).1 (p j) = c.1 (p j) ∧ (m t).2.1 (p j) = c.2.1 (p j)) ∧
    (∀ j, ∀ t : ℕ, (T : ℤ) + j + (p j - p 0) < t →
      ((m t).1 (p j), ((m t).2.1 (p j)).2)
        = e (c.1 (p j) + U j (s j), s j, (c.2.1 (p j)).2.2)) ∧
    ∀ t < T, ∀ i ≥ p 0, (m t).2.2 i = .none := by
  classical
  intro m
  let late : Fin (n + 1) → ℕ → Prop := fun j t => (T : ℤ) + j + (p j - p 0) < t
  let res : Fin (n + 1) → D × Fin (q + 1) × A := fun j =>
    e (c.1 (p j) + U j (s j), s j, (c.2.1 (p j)).2.2)
  set w₀ := start c h X₀ p U with hw₀
  have mono : ∀ j l : Fin (n + 1), (j : ℕ) < l → p j < p l := fun j l hjl => hp (by exact hjl)
  have run : ∀ t : ℕ, let w := (step v (law false e))^[t] w₀
      (∀ j, (¬ late j t → w.mem.1 (p j) = c.1 (p j) ∧ w.mem.2.1 (p j) = c.2.1 (p j) ∧
          w.X (p j) = U j) ∧
        (late j t → w.mem.1 (p j) = (res j).1 ∧ w.mem.2.1 (p j) = (.done, (res j).2))) ∧
      (∀ i, (∀ j, i ≠ p j) → (w.mem.2.1 i).1 = .off) ∧
      (∀ j : Fin (n + 1), w.mem.2.2 (p 0 - T - j + t)
        = if late j t then .spent (c.2.1 (p j)).2.1 else .fresh (s j)) ∧
      (∀ i, (∀ j : Fin (n + 1), i ≠ p 0 - T - j + t) → w.mem.2.2 i = .none) := by
    intro t
    induction t with
    | zero =>
      have nl : ∀ j, ¬ late j 0 := by
        intro j hj
        have : p 0 ≤ p j := hp.monotone (Fin.zero_le j)
        simp only [late] at hj
        push_cast at hj
        omega
      refine ⟨fun j => ⟨fun _ => ⟨rfl, rfl, hp.injective.extend_apply U X₀ j⟩, fun hj => (nl j hj).elim⟩,
        hc.off, fun j => ?_, fun i hi => hc.empty i fun j => by simpa using hi j⟩
      rw [if_neg (nl j)]
      rw [Nat.cast_zero, add_zero]
      exact hc.ask j
    | succ t ih =>
      obtain ⟨h1, h2, h3, h4⟩ := ih
      simp only [iterate_succ_apply']
      set w := (step v (law false e))^[t] w₀
      -- what a record place meets
      have meets : ∀ j l : Fin (n + 1), p j = p 0 - T - l + t → l ≠ j →
          Quiet (w.mem.2.1 (p j)).1 (w.mem.2.2 (p j)) := by
        intro j l hjl ne
        have ml := h3 l
        rw [← hjl] at ml
        rcases Nat.lt_or_gt_of_ne (fun h => ne (Fin.ext h) : (l : ℕ) ≠ j) with lt | gt
        · have a := mono l j lt
          have l1 : late l t := by simp only [late]; omega
          have l2 : ¬ late j t := by simp only [late]; omega
          rw [ml, if_pos l1, ((h1 j).1 l2).2.1, hc.wait j]; trivial
        · have a := mono j l gt
          have l1 : ¬ late l t := by simp only [late]; omega
          have l2 : late j t := by simp only [late]; omega
          rw [ml, if_neg l1, ((h1 j).2 l2).2]; trivial
      have noone : ∀ i, (∀ l : Fin (n + 1), i ≠ p 0 - T - l + t) →
          Quiet (w.mem.2.1 i).1 (w.mem.2.2 i) := by
        intro i hi
        rw [h4 i hi]
        generalize (w.mem.2.1 i).1 = b
        cases b <;> trivial
      have offq : ∀ i, (∀ j, i ≠ p j) → Quiet (w.mem.2.1 i).1 (w.mem.2.2 i) := by
        intro i hi
        rw [h2 i hi]; trivial
      -- the one place where something happens
      have hit : ∀ j, p j = p 0 - T - j + t → _ := fun j hj =>
        answered v e w (p j) (c.2.1 (p j)).2.1 (s j) (c.2.1 (p j)).2.2
          (by rw [((h1 j).1 (by simp only [late]; omega)).2.1]
              exact Prod.ext (hc.wait j) rfl)
          (by have := h3 j
              rw [← hj, if_neg (by simp only [late]; omega)] at this
              exact this)
      have quietPlace : ∀ j, p j ≠ p 0 - T - j + t → Quiet (w.mem.2.1 (p j)).1 (w.mem.2.2 (p j)) := by
        intro j hj
        by_cases ex : ∃ l : Fin (n + 1), p j = p 0 - T - l + t
        · obtain ⟨l, hl⟩ := ex
          exact meets j l hl fun g => hj (g ▸ hl)
        · push Not at ex
          exact noone _ ex
      refine ⟨fun j => ?_, fun i hi => ?_, fun j => ?_, fun i hi => ?_⟩
      · by_cases hj : p j = p 0 - T - j + t
        · have := hit j hj
          have r0 := (h1 j).1 (by simp only [late]; omega)
          simp only [r0.1, r0.2.2] at this
          refine ⟨fun g => absurd (by simp only [late]; push_cast; omega) g, fun _ => ⟨this.1, this.2.1⟩⟩
        · have qs := quiet_step v false e w (p j) (quietPlace j hj)
          have same : late j (t + 1) ↔ late j t := by
            simp only [late]; push_cast; omega
          rw [same, qs.1, qs.2.1, qs.2.2.2]
          exact h1 j
      · have := (quiet_step v false e w i (offq i hi)).2.1
        rw [this]; exact h2 i hi
      · have ei : p 0 - T - (j : ℤ) + ((t + 1 : ℕ) : ℤ) = p 0 - T - j + t + 1 := by push_cast; ring
        rw [ei]
        by_cases hj : p j = p 0 - T - j + t
        · rw [← hj, if_pos (by simp only [late]; push_cast; omega)]
          exact (hit j hj).2.2
        · have hq : Quiet (w.mem.2.1 (p 0 - T - j + t)).1 (w.mem.2.2 (p 0 - T - j + t)) := by
            by_cases ex : ∃ l, p 0 - T - (j : ℤ) + t = p l
            · obtain ⟨l, hl⟩ := ex
              rw [hl]
              exact meets l j hl.symm fun g => hj (g ▸ hl.symm)
            · push Not at ex
              exact offq _ ex
          have := (quiet_step v false e w _ hq).2.2.1
          rw [this, h3 j]
          have same : late j (t + 1) ↔ late j t := by
            simp only [late]; push_cast; omega
          simp only [same]
      · have hi' : ∀ l : Fin (n + 1), i - 1 ≠ p 0 - T - l + t := by
          intro l hl; apply hi l; push_cast; omega
        have := (quiet_step v false e w (i - 1) (noone _ hi')).2.2.1
        simp only [sub_add_cancel] at this
        rw [this]; exact h4 _ hi'
  refine ⟨fun j t ht => ?_, fun j t ht => ?_, fun t ht i hi => ?_⟩
  · have := ((run t).1 j).1 (by simp only [late]; omega)
    exact ⟨this.1, this.2.1⟩
  · have := ((run t).1 j).2 ht
    change (((step v (law false e))^[t] w₀).mem.1 (p j), (((step v (law false e))^[t] w₀).mem.2.1 (p j)).2) = _
    rw [this.1, this.2]
  · exact (run t).2.2.2 i fun j => by omega

/-! ## 7. The two halves together, for this one law -/

/-- **Theorem.** Fix the digits, the letters `A` and any rule `e` of what a place does with its fresh
answer, its question and its letter. The one law `law false e`, with the wind moving by one:
1. is one-to-one and onto on all states;
2. acts at every place of the row by the same function of that place and its left neighbour;
3. answers exactly every question string that arrives as a train of messages after any delay `T`, for
   every record, wind and rest of the start;
4. and yet, for EVERY start (of answer digits, modes, dials, letters, messages, wind and other
   fields), every time and every way to guess from everything the memory of the row ever held, at
   most `d ^ n` of the `d ^ (n (q + 1))` records are named; and a question string that is NOT in the
   start, drawn evenly and independently of the record, is answered beforehand with chance at most
   `(1/k + (1 - 1/k)/d) ^ n`, `k = q + 1`. -/
theorem local_law [Fintype D] [DecidableEq D] (e : Equiv.Perm (D × Fin (q + 1) × A)) :
    Bijective (step 1 (law false e)) ∧
    (∀ (w : RowWorld D A q) (i : ℤ), column (step 1 (law false e) w) i
      = next 1 false e (column w (i - 1)) (column w i)) ∧
    (∀ (n : ℕ) (p : Fin (n + 1) → ℤ), StrictMono p → ∀ (T : ℕ) (s : Fin (n + 1) → Fin (q + 1))
      (c : (ℤ → D) × Row A q), Train p T s c → ∀ (h : ℤ → ℤ → Fin q → D)
      (X₀ : ℤ → Fin (q + 1) → D) (U : Fin (n + 1) → Fin (q + 1) → D) (j : Fin (n + 1)) (t : ℕ),
      (T : ℤ) + j + (p j - p 0) < t →
      let m := memAt 1 (law false e) c h X₀ p U t
      (m.1 (p j), (m.2.1 (p j)).2) = e (c.1 (p j) + U j (s j), s j, (c.2.1 (p j)).2.2)) ∧
    ∀ (n T : ℕ) (c : (ℤ → D) × Row A q) (h : ℤ → ℤ → Fin q → D) (X₀ : ℤ → Fin (q + 1) → D)
      (p : Fin n → ℤ), Injective p →
      (∀ G : (Fin (T + 1) → (ℤ → D) × Row A q) → Fin n → Fin (q + 1) → D,
        (univ.filter fun U => G (history 1 (law false e) c h X₀ p T U) = U).card
          ≤ Fintype.card D ^ n) ∧
      ∀ G, chance (law false e) c h X₀ p T G
        ≤ (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D) ^ n := by
  refine ⟨step_bijective 1 _, local_uniform 1 false e, ?_, ?_⟩
  · intro n p hp T s c hc h X₀ U j t ht
    exact (late_answers 1 e p hp T s c hc h X₀ U).2.1 j t ht
  · intro n T c h X₀ p hp
    have a := beforehand_all (law false e) (law_noPeek e) c h X₀ p hp T
    have b := beforehand_late (law false e) (law_noPeek e) c h X₀ p hp T
    simp only [Fintype.card_fin] at a b
    exact ⟨a, b⟩

/-! ## 8. An answer becomes the next question -/

/-- Two records at the places 0 and 1. Place 0 is asked `s`; a spent message follows one place
behind. -/
def relay (s d : Fin (q + 1)) (r : ℤ → D) (a : ℤ → A) : (ℤ → D) × Row A q :=
  (r, fun i => (if i = 0 ∨ i = 1 then .wait else .off, d, a i),
    fun i => if i = 0 then .fresh s else if i = -1 then .spent d else .none)

/-- **Answers steer.** What place 0 makes of its answer, `σ = (e (r 0 + U 0 s, s, a 0)).2.1`, is the
question that place 1 is asked: at time 4 place 1 holds the digit `U 1 σ` of ITS record, worked on by
`e`. So the answer to one question decides which digit of the next record is read. -/
theorem answer_steers (v : ℤ) (e : Equiv.Perm (D × Fin (q + 1) × A)) (s d : Fin (q + 1))
    (r : ℤ → D) (a : ℤ → A) (h : ℤ → ℤ → Fin q → D) (X₀ : ℤ → Fin (q + 1) → D)
    (U : Fin 2 → Fin (q + 1) → D) :
    let m := memAt v (law false e) (relay s d r a) h X₀ (fun j : Fin 2 => (j : ℤ)) U 3
    let σ := (e (r 0 + U 0 s, s, a 0)).2.1
    (m.1 1, (m.2.1 1).2) = e (r 1 + U 1 σ, σ, a 1) := by
  intro m σ
  have inj : Injective (fun j : Fin 2 => ((j : ℕ) : ℤ)) := fun x y hxy => Fin.ext (by simpa using hxy)
  set w₀ := start (relay s d r a) h X₀ (fun j : Fin 2 => ((j : ℕ) : ℤ)) U with hw₀
  have X0 : w₀.X 0 = U 0 := inj.extend_apply U X₀ 0
  have X1 : w₀.X 1 = U 1 := inj.extend_apply U X₀ 1
  -- step 1: place 0 answers, place 1 is quiet, the spent message comes to place 0
  have a0 := answered v e w₀ 0 d s (a 0) (by simp [hw₀, start, relay]) (by simp [hw₀, start, relay])
  have q1 := quiet_step v false e w₀ 1 (by simp [hw₀, start, relay, Quiet])
  have qm := quiet_step v false e w₀ (-1) (by simp [hw₀, start, relay, Quiet])
  set w₁ := step v (law false e) w₀ with hw₁
  simp only [X0, X1, neg_add_cancel, zero_add] at a0 q1 qm
  -- step 2: place 0 lets its dial go as a question; place 1 lets the spent message pass
  have b0 := released v false e w₁ 0 d _ _ a0.2.1
    (by rw [qm.2.2.1]; simp [hw₀, start, relay])
  have b1 := quiet_step v false e w₁ 1 (by
    rw [q1.2.1, a0.2.2]; simp [hw₀, start, relay, Quiet])
  set w₂ := step v (law false e) w₁ with hw₂
  simp only [zero_add] at b0 b1
  -- step 3: place 1 answers it
  have c1 := answered v e w₂ 1 d σ (a 1)
    (by rw [b1.2.1, q1.2.1]; simp [hw₀, start, relay])
    (by rw [b0.2.2.1]; simp [hw₀, start, relay, σ])
  have e3 : m = (step v (law false e) w₂).mem := rfl
  rw [e3]
  simp only at c1
  rw [c1.1, c1.2.1, b1.1, b1.2.2.2, q1.1, q1.2.2.2]
  rfl

/-- An instance with two-valued digits and two digits per field: the dial is turned if and only if the
answer is 1. The records (0, ·) and (1, ·) at place 0 make place 1 read different digits. -/
def turn : Equiv.Perm (ZMod 2 × Fin 2 × Unit) where
  toFun z := (z.1, if z.1 = 1 then 1 - z.2.1 else z.2.1, z.2.2)
  invFun z := (z.1, if z.1 = 1 then 1 - z.2.1 else z.2.1, z.2.2)
  left_inv := by decide
  right_inv := by decide

theorem example_steers (h : ℤ → ℤ → Fin 1 → ZMod 2) (X₀ : ℤ → Fin 2 → ZMod 2)
    (U : Fin 2 → Fin 2 → ZMod 2) :
    (memAt 1 (law false turn) (relay 0 0 0 fun _ => ()) h X₀ (fun j : Fin 2 => (j : ℤ)) U 3).1 1
      = if U 0 0 = 1 then U 1 1 else U 1 0 := by
  have := congrArg Prod.fst
    (answer_steers 1 turn 0 0 (0 : ℤ → ZMod 2) (fun _ => ()) h X₀ U)
  simp only at this
  rw [this]
  by_cases g : U 0 0 = 1 <;> simp [turn, g]

end TheLaw

/-! ## 9. Controls for the SAME law: the limit comes from the exchange and from the moving wind -/
section Controls
variable {A : Type*}

/-- One start for all three cases: one record place 0, waiting; five messages in a row, question 0,
spent, question 1, spent, question 0. The digit 0 everywhere else, dials 0. -/
def five : (ℤ → D) × Row Unit 1 :=
  (0, fun i => (if i = 0 then .wait else .off, 0, ()),
    fun i => if i = 0 then .fresh 0 else if i = -1 then .spent 0 else if i = -2 then .fresh 1
      else if i = -3 then .spent 0 else if i = -4 then .fresh 0 else .none)

/-- the gentle answer: same as `answered`, but the field stays whole -/
theorem gentle_answered (v : ℤ) (e : Equiv.Perm (D × Fin (q + 1) × A)) (w : RowWorld D A q) (i : ℤ)
    (d s : Fin (q + 1)) (a : A) (hb : w.mem.2.1 i = (.wait, d, a)) (hm : w.mem.2.2 i = .fresh s) :
    let w' := step v (law true e) w
    let z := e (w.mem.1 i + w.X i s, s, a)
    w'.mem.1 i = z.1 ∧ w'.mem.2.1 i = (.done, z.2.1, z.2.2) ∧ w'.X i = w.X i := by
  have hc : (law true e).cmd w.mem.2 i = .peek s := by simp [law, hb, hm]
  have ht : (touch ((law true e).cmd w.mem.2 i) (w.at i)).1 = w.mem.1 i + w.X i s := by
    rw [hc]; rfl
  refine ⟨?_, ?_, ?_⟩
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).1 = _
    rw [ht, hb, hm]; rfl
  · change (act e ((touch _ (w.at i)).1, w.mem.2.1 i, w.mem.2.2 i)).2.1 = _
    rw [ht, hb, hm]; rfl
  · change (touch ((law true e).cmd w.mem.2 i) (w.at i)).2.1 = _
    rw [hc]; rfl

/-- what a reading leaves in the field and, in standing wind, in the wind cell -/
theorem exchange_stands (e : Equiv.Perm (D × Fin (q + 1) × A)) (w : RowWorld D A q) (i : ℤ)
    (d s : Fin (q + 1)) (a : A) (hb : w.mem.2.1 i = (.wait, d, a)) (hm : w.mem.2.2 i = .fresh s) :
    let w' := step 0 (law false e) w
    w'.X i = s.insertNth (α := fun _ => D) (w.X i s) (w.wind i 0) ∧ w'.wind i 0 = s.removeNth (w.X i) := by
  have hc : (law false e).cmd w.mem.2 i = .read s := by simp [law, hb, hm]
  constructor
  · change (touch ((law false e).cmd w.mem.2 i) (w.at i)).2.1 = _
    rw [hc]; rfl
  · change (if (0 : ℤ) - 0 = 0 then (touch ((law false e).cmd w.mem.2 i) (w.at i)).2.2 else w.wind i (0 - 0)) = _
    rw [if_pos (by simp), hc]; rfl

/-- in standing wind a place that isn't asked leaves the wind cell alone -/
theorem idle_stands (e : Equiv.Perm (D × Fin (q + 1) × A)) (w : RowWorld D A q) (i : ℤ)
    (h : (w.mem.2.1 i).1 = .done) : (step 0 (law false e) w).wind i 0 = w.wind i 0 := by
  have hc : (law false e).cmd w.mem.2 i = .idle := by simp [law, h]
  change (if (0 : ℤ) - 0 = 0 then (touch ((law false e).cmd w.mem.2 i) (w.at i)).2.2 else w.wind i (0 - 0)) = _
  rw [if_pos (by simp), hc]; rfl

/-- to the left of place 0 all places are off, so the messages just move on -/
theorem arrive (v : ℤ) (g : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A)) (w : RowWorld D A q)
    (off : ∀ i < 0, (w.mem.2.1 i).1 = .off) (t : ℕ) :
    (∀ i < 0, (((step v (law g e))^[t] w).mem.2.1 i).1 = .off) ∧
    ∀ i ≤ 0, ((step v (law g e))^[t] w).mem.2.2 i = w.mem.2.2 (i - t) := by
  induction t with
  | zero => exact ⟨off, fun i _ => by simp⟩
  | succ t ih =>
    simp only [iterate_succ_apply']
    have qu : ∀ i < 0, Quiet (((step v (law g e))^[t] w).mem.2.1 i).1
        (((step v (law g e))^[t] w).mem.2.2 i) := fun i hi => by rw [ih.1 i hi]; trivial
    refine ⟨fun i hi => ?_, fun i hi => ?_⟩
    · rw [(quiet_step v g e _ i (qu i hi)).2.1]; exact ih.1 i hi
    · have := (quiet_step v g e _ (i - 1) (qu _ (by omega))).2.2.1
      rw [sub_add_cancel] at this
      rw [this, ih.2 _ (by omega),
        show i - 1 - (t : ℤ) = i - ((t + 1 : ℕ) : ℤ) by push_cast; ring]

/-- **Controls.** The rule `e` does nothing extra; digits are any group `D`. One record of two digits
at place 0, one and the same start `five`, five steps.
1. GENTLE contact instead of the exchange, in the same moving wind: the memory's history gives the
   whole record, whatever the wind and the other fields are.
2. The law itself, but the wind stands still: again the whole record.
3. The law itself in the moving wind: whatever one makes of the history, at most `d` of the `d ^ 2`
   records are named. -/
theorem controls [Fintype D] [DecidableEq D] :
    (∃ G : (Fin 6 → (ℤ → D) × Row Unit 1) → Unit → Fin 2 → D, ∀ h X₀ U,
      G (history 1 (law true 1) five h X₀ (fun _ => 0) 5 U) = U) ∧
    (∃ G : (Fin 6 → (ℤ → D) × Row Unit 1) → Unit → Fin 2 → D, ∀ h X₀ U,
      G (history 0 (law false 1) five h X₀ (fun _ => 0) 5 U) = U) ∧
    (∀ G : (Fin 6 → (ℤ → D) × Row Unit 1) → Unit → Fin 2 → D, ∀ h X₀,
      (univ.filter fun U => G (history 1 (law false 1) five h X₀ (fun _ => 0) 5 U) = U).card
        ≤ Fintype.card D) ∧
    Fintype.card (Unit → Fin 2 → D) = Fintype.card D ^ 2 := by
  have inj : Injective (fun _ : Unit => (0 : ℤ)) := injective_of_subsingleton _
  have off : ∀ (h : ℤ → ℤ → Fin 1 → D) X₀ (U : Unit → Fin 2 → D), ∀ i < 0,
      ((start five h X₀ (fun _ => 0) U).mem.2.1 i).1 = .off := by
    intro h X₀ U i hi
    simp [start, five, hi.ne]
  refine ⟨⟨fun H _ => ![(H 1).1 0, (H 3).1 0 - (H 1).1 0], fun h X₀ U => ?_⟩,
    ⟨fun H _ => ![(H 1).1 0, (H 5).1 0 - (H 3).1 0], fun h X₀ U => ?_⟩, fun G h X₀ => ?_, by simp⟩
  · set w := start five h X₀ (fun _ => 0) U with hw
    have X0 : w.X 0 = U () := inj.extend_apply U X₀ ()
    have ar := fun t => (arrive 1 true 1 w (off h X₀ U) t).2 0 le_rfl
    have a1 := gentle_answered 1 1 w 0 0 0 () (by simp [hw, start, five]) (by simp [hw, start, five])
    have a2 := released 1 true 1 (step 1 (law true 1) w) 0 0 _ _ a1.2.1
      ((ar 1).trans (by simp [hw, start, five]))
    have a3 := gentle_answered 1 1 (step 1 (law true 1) (step 1 (law true 1) w)) 0 _ 1 _ a2.2.1
      ((ar 2).trans (by simp [hw, start, five]))
    have r1 : (step 1 (law true 1) w).mem.1 0 = U () 0 := by
      rw [a1.1, X0]; simp [hw, start, five]
    have r3 : (step 1 (law true 1) (step 1 (law true 1) (step 1 (law true 1) w))).mem.1 0
        = U () 0 + U () 1 := by
      rw [a3.1, a2.1, a2.2.2.2, a1.2.2, r1, X0]; rfl
    funext _ j
    change (![(step 1 (law true 1) w).mem.1 0,
      (step 1 (law true 1) (step 1 (law true 1) (step 1 (law true 1) w))).mem.1 0
        - (step 1 (law true 1) w).mem.1 0] : Fin 2 → D) j = U () j
    rw [r1, r3]
    fin_cases j <;> simp
  · set w := start five h X₀ (fun _ => 0) U with hw
    have X0 : w.X 0 = U () := inj.extend_apply U X₀ ()
    have ar := fun t => (arrive 0 false 1 w (off h X₀ U) t).2 0 le_rfl
    have b1 : w.mem.2.1 0 = (.wait, 0, ()) := by simp [hw, start, five]
    have m1 : w.mem.2.2 0 = .fresh 0 := by simp [hw, start, five]
    set w1 := step 0 (law false 1) w with hw1
    set w2 := step 0 (law false 1) w1 with hw2
    set w3 := step 0 (law false 1) w2 with hw3
    set w4 := step 0 (law false 1) w3 with hw4
    set w5 := step 0 (law false 1) w4 with hw5
    have a1 := answered 0 1 w 0 0 0 () b1 m1
    have x1 := exchange_stands 1 w 0 0 0 () b1 m1
    have m2 : w1.mem.2.2 0 = .spent 0 := (ar 1).trans (by simp [hw, start, five])
    have a2 := released 0 false 1 w1 0 0 _ _ a1.2.1 m2
    have x2 := idle_stands 1 w1 0 (by rw [a1.2.1])
    have m3 : w2.mem.2.2 0 = .fresh 1 := (ar 2).trans (by simp [hw, start, five])
    have a3 := answered 0 1 w2 0 _ 1 _ a2.2.1 m3
    have x3 := exchange_stands 1 w2 0 _ 1 _ a2.2.1 m3
    have m4 : w3.mem.2.2 0 = .spent 0 := (ar 3).trans (by simp [hw, start, five])
    have a4 := released 0 false 1 w3 0 0 _ _ a3.2.1 m4
    have m5 : w4.mem.2.2 0 = .fresh 0 := (ar 4).trans (by simp [hw, start, five])
    have a5 := answered 0 1 w4 0 _ 0 _ a4.2.1 m5
    have r1 : w1.mem.1 0 = U () 0 := by
      rw [a1.1, X0]; simp [hw, start, five]
    have r5 : w5.mem.1 0 = w3.mem.1 0 + U () 1 := by
      have f4 : w4.X 0 0 = U () 1 := by
        rw [a4.2.2.2, x3.1, x2, x1.2, X0]
        rfl
      rw [a5.1, a4.1, f4]; rfl
    funext _ j
    change (![w1.mem.1 0, w5.mem.1 0 - w3.mem.1 0] : Fin 2 → D) j = U () j
    rw [r1, r5]
    fin_cases j <;> simp
  · have := beforehand_all (law false 1) (law_noPeek 1) five h X₀ (fun _ : Unit => 0) inj 5 G
    simpa using this

end Controls
end LocalLaw

#print axioms LocalLaw.step_bijective
#print axioms LocalLaw.beforehand_all
#print axioms LocalLaw.beforehand_late
#print axioms LocalLaw.local_uniform
#print axioms LocalLaw.finite_place
#print axioms LocalLaw.answered
#print axioms LocalLaw.train_exists
#print axioms LocalLaw.late_answers
#print axioms LocalLaw.local_law
#print axioms LocalLaw.answer_steers
#print axioms LocalLaw.example_steers
#print axioms LocalLaw.controls
