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
import Mathlib.Tactic.Abel

/-! # The wind law (S1): exact late answers, bounded early extraction

`I`  places of the matter row (any set, also endless);  `D`  digits (any commutative group);
`k = q + 1` digits in a record field, `q` digits in a wind token;  `M`  all of the memory except the
answer digits (any set).  Matter exists in row `y = 0` only; the wind blows along `y ∈ ℤ`. -/
namespace Protect
set_option maxHeartbeats 100000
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
  h U _ fun n => by simp [Protect.mix]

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
section Local
variable {A : Type*}

/-- Where a token lies, the dialled digit is read and then `e` acts on (answer, `A`) of that place;
tokens move one place to the right in every step. Everywhere the same. -/
def tokenLaw (e : Equiv.Perm (D × A)) :
    Law ℤ D ((ℤ → Fin (q + 1)) × (ℤ → Bool) × (ℤ → A)) q where
  cmd m i := if m.2.1 i then .read (m.1 i) else .idle
  rule :=
    { toFun := fun c => (fun i => if c.2.2.1 i then (e (c.1 i, c.2.2.2 i)).1 else c.1 i,
        (c.2.1, fun i => c.2.2.1 (i - 1),
          fun i => if c.2.2.1 i then (e (c.1 i, c.2.2.2 i)).2 else c.2.2.2 i))
      invFun := fun c =>
        (fun i => if c.2.2.1 (i + 1) then (e.symm (c.1 i, c.2.2.2 i)).1 else c.1 i,
        (c.2.1, fun i => c.2.2.1 (i + 1),
          fun i => if c.2.2.1 (i + 1) then (e.symm (c.1 i, c.2.2.2 i)).2 else c.2.2.2 i))
      left_inv := by
        rintro ⟨r, s, k, a⟩
        refine Prod.ext (funext fun i => ?_) (Prod.ext rfl (Prod.ext (funext fun i => ?_)
          (funext fun i => ?_))) <;> by_cases h : k i <;> simp [h]
      right_inv := by
        rintro ⟨r, s, k, a⟩
        refine Prod.ext (funext fun i => ?_) (Prod.ext rfl (Prod.ext (funext fun i => ?_)
          (funext fun i => ?_))) <;> by_cases h : k (i + 1) <;> simp [h] }
  carry _ := 1

omit [AddCommGroup D] in
theorem tokenLaw_noPeek (e : Equiv.Perm (D × A)) : (tokenLaw (q := q) e).NoPeek := by
  intro m i s; simp only [tokenLaw]; split_ifs <;> simp

abbrev TokenWorld (D A : Type*) (q : ℕ) := World ℤ D ((ℤ → Fin (q + 1)) × (ℤ → Bool) × (ℤ → A)) q



/-- REPAIR: as `tokenLaw`, but `e` acts on (answer, DIAL, `A`) of the place, so answers and time can change
the question. `b = true`: gentle contact, `b = false`: exchange with the wind. -/
def dialLaw (b : Bool) (e : Equiv.Perm (D × Fin (q + 1) × A)) :
    Law ℤ D ((ℤ → Fin (q + 1)) × (ℤ → Bool) × (ℤ → A)) q where
  cmd m i := if m.2.1 i then (if b then .peek (m.1 i) else .read (m.1 i)) else .idle
  rule :=
    { toFun := fun c => (fun i => if c.2.2.1 i then (e (c.1 i, c.2.1 i, c.2.2.2 i)).1 else c.1 i,
        (fun i => if c.2.2.1 i then (e (c.1 i, c.2.1 i, c.2.2.2 i)).2.1 else c.2.1 i,
          fun i => c.2.2.1 (i - 1),
          fun i => if c.2.2.1 i then (e (c.1 i, c.2.1 i, c.2.2.2 i)).2.2 else c.2.2.2 i))
      invFun := fun c =>
        (fun i => if c.2.2.1 (i + 1) then (e.symm (c.1 i, c.2.1 i, c.2.2.2 i)).1 else c.1 i,
        (fun i => if c.2.2.1 (i + 1) then (e.symm (c.1 i, c.2.1 i, c.2.2.2 i)).2.1 else c.2.1 i,
          fun i => c.2.2.1 (i + 1),
          fun i => if c.2.2.1 (i + 1) then (e.symm (c.1 i, c.2.1 i, c.2.2.2 i)).2.2 else c.2.2.2 i))
      left_inv := by
        rintro ⟨r, s, k, a⟩
        refine Prod.ext (funext fun i => ?_) (Prod.ext (funext fun i => ?_) (Prod.ext (funext fun i => ?_)
          (funext fun i => ?_))) <;> by_cases h : k i <;> simp [h]
      right_inv := by
        rintro ⟨r, s, k, a⟩
        refine Prod.ext (funext fun i => ?_) (Prod.ext (funext fun i => ?_) (Prod.ext (funext fun i => ?_)
          (funext fun i => ?_))) <;> by_cases h : k (i + 1) <;> simp [h] }
  carry _ := 1

theorem dialLaw_noPeek (e : Equiv.Perm (D × Fin (q + 1) × A)) : (dialLaw false e).NoPeek := by
  intro m i s h
  have h' : (if m.2.1 i then Cmd.read (m.1 i) else Cmd.idle) = Cmd.peek s := h
  by_cases hk : m.2.1 i <;> simp [hk] at h'

variable [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D]

/-- both halves for the repaired law -/
theorem dial_law (e : Equiv.Perm (D × Fin (q + 1) × A)) :
    (∀ (T : ℕ) (pos : N → ℤ), Injective pos → (∀ n n', n ≠ n' → (T : ℤ) < |pos n - pos n'|) →
      ∃ k : ℤ → Bool, ∀ (s : ℤ → Fin (q + 1)) (r : ℤ → D) (a₀ : ℤ → A) (h : ℤ → ℤ → Fin q → D)
        (X₀ : ℤ → Fin (q + 1) → D) (U : N → Fin (q + 1) → D) (n : N),
        let m := memAt 1 (dialLaw false e) (r, (s, k, a₀)) h X₀ pos U
        ((m (T + 1)).1 (pos n), (m (T + 1)).2.1 (pos n), (m (T + 1)).2.2.2 (pos n))
          = e (r (pos n) + U n (s (pos n)), s (pos n), a₀ (pos n))) ∧
    (∀ (T : ℕ) (c) (h : ℤ → ℤ → Fin q → D) (X₀ : ℤ → Fin (q + 1) → D) (pos : N → ℤ), Injective pos →
      (∀ G : (Fin (T + 1) → (ℤ → D) × ((ℤ → Fin (q + 1)) × (ℤ → Bool) × (ℤ → A)))
          → N → Fin (q + 1) → D,
        (univ.filter fun U => G (history 1 (dialLaw false e) c h X₀ pos T U) = U).card
          ≤ Fintype.card D ^ Fintype.card N) ∧
      ∀ G, chance (dialLaw false e) c h X₀ pos T G
        ≤ (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D) ^ Fintype.card N) := by
  classical
  refine ⟨fun T pos hpos hsep => ⟨fun i => decide (∃ n, i = pos n - T), ?_⟩, fun T c h X₀ pos hpos =>
    ⟨beforehand_all _ (dialLaw_noPeek e) c h X₀ pos hpos T,
      beforehand_late _ (dialLaw_noPeek e) c h X₀ pos hpos T⟩⟩
  intro s r a₀ h X₀ U n
  set k : ℤ → Bool := fun i => decide (∃ n, i = pos n - T) with hk
  set w₀ := start (r, (s, k, a₀)) h X₀ pos U with hw₀
  have hkT : k (pos n - T) = true := decide_eq_true ⟨n, rfl⟩
  have hkt : ∀ t : ℕ, t < T → k (pos n - t) = false := by
    intro t ht
    refine decide_eq_false ?_
    rintro ⟨n', hn'⟩
    by_cases hne : n = n'
    · subst hne; omega
    · have := hsep n n' hne
      rcases abs_cases (pos n - pos n') with ⟨h1, -⟩ | ⟨h1, -⟩ <;> omega
  have run : ∀ t ≤ T, let w := (step 1 (dialLaw false e))^[t] w₀
      w.mem.1 (pos n) = r (pos n) ∧ w.mem.2.1 (pos n) = s (pos n) ∧ (∀ i, w.mem.2.2.1 i = k (i - t)) ∧
      w.mem.2.2.2 (pos n) = a₀ (pos n) ∧ w.X (pos n) = U n := by
    intro t
    induction t with
    | zero =>
      intro _
      exact ⟨rfl, rfl, fun i => by simp [hw₀, start], rfl, hpos.extend_apply U X₀ n⟩
    | succ t ih =>
      intro ht
      obtain ⟨h1, h2, h3, h4, h5⟩ := ih (by omega)
      rw [iterate_succ_apply']
      set w := (step 1 (dialLaw false e))^[t] w₀
      have hf : w.mem.2.2.1 (pos n) = false := (h3 _).trans (hkt t (by omega))
      have hc : (dialLaw false e).cmd w.mem.2 (pos n) = .idle := by simp [dialLaw, hf]
      refine ⟨?_, ?_, fun i => ?_, ?_, ?_⟩
      · change (if w.mem.2.2.1 (pos n) then _ else (touch ((dialLaw false e).cmd w.mem.2 (pos n)) _).1) = _
        rw [hf, hc]; exact h1
      · change (if w.mem.2.2.1 (pos n) then _ else w.mem.2.1 (pos n)) = _
        rw [hf]; exact h2
      · change w.mem.2.2.1 (i - 1) = _
        rw [h3]; congr 1; push_cast; ring
      · change (if w.mem.2.2.1 (pos n) then _ else w.mem.2.2.2 (pos n)) = _
        rw [hf]; exact h4
      · change (touch ((dialLaw false e).cmd w.mem.2 (pos n)) _).2.1 = _
        rw [hc]; exact h5
  obtain ⟨h1, h2, h3, h4, h5⟩ := run T le_rfl
  intro m
  change (((step 1 (dialLaw false e))^[T + 1] w₀).mem.1 (pos n), ((step 1 (dialLaw false e))^[T + 1] w₀).mem.2.1 (pos n),
    ((step 1 (dialLaw false e))^[T + 1] w₀).mem.2.2.2 (pos n)) = _
  rw [iterate_succ_apply']
  set w := (step 1 (dialLaw false e))^[T] w₀
  have hf : w.mem.2.2.1 (pos n) = true := by
    have := h3 (pos n); rw [this]; exact hkT
  have hc : (dialLaw false e).cmd w.mem.2 (pos n) = .read (s (pos n)) := by simp [dialLaw, hf, h2]
  have hr : (touch ((dialLaw false e).cmd w.mem.2 (pos n)) (w.at (pos n))).1
      = r (pos n) + U n (s (pos n)) := by
    rw [hc]; simp only [touch, World.at, h1, h5]
  change ((if w.mem.2.2.1 (pos n) then
      (e ((touch ((dialLaw false e).cmd w.mem.2 (pos n)) (w.at (pos n))).1, w.mem.2.1 (pos n), w.mem.2.2.2 (pos n))).1 else _),
    (if w.mem.2.2.1 (pos n) then
      (e ((touch ((dialLaw false e).cmd w.mem.2 (pos n)) (w.at (pos n))).1, w.mem.2.1 (pos n), w.mem.2.2.2 (pos n))).2.1 else _),
    (if w.mem.2.2.1 (pos n) then
      (e ((touch ((dialLaw false e).cmd w.mem.2 (pos n)) (w.at (pos n))).1, w.mem.2.1 (pos n), w.mem.2.2.2 (pos n))).2.2 else _))
    = _
  rw [if_pos hf, if_pos hf, if_pos hf, hr, h2, h4]


theorem gentle_step (v : ℤ) (e : Equiv.Perm (D × Fin (q + 1) × A))
    (w : World ℤ D ((ℤ → Fin (q + 1)) × (ℤ → Bool) × (ℤ → A)) q) (hk : ∀ i, w.mem.2.2.1 i = true) (i : ℤ) :
    (step v (dialLaw true e) w).mem.1 i = (e (w.mem.1 i + w.X i (w.mem.2.1 i), w.mem.2.1 i, w.mem.2.2.2 i)).1 ∧
    (step v (dialLaw true e) w).mem.2.1 i = (e (w.mem.1 i + w.X i (w.mem.2.1 i), w.mem.2.1 i, w.mem.2.2.2 i)).2.1 ∧
    (step v (dialLaw true e) w).X i = w.X i := by
  have hc : (dialLaw true e).cmd w.mem.2 i = .peek (w.mem.2.1 i) := by
    change (if w.mem.2.2.1 i then _ else _) = _
    rw [hk i]; rfl
  refine ⟨?_, ?_, ?_⟩
  · change (if w.mem.2.2.1 i then (e ((touch ((dialLaw true e).cmd w.mem.2 i) (w.at i)).1, _, _)).1 else _) = _
    rw [hk i, hc]; rfl
  · change (if w.mem.2.2.1 i then (e ((touch ((dialLaw true e).cmd w.mem.2 i) (w.at i)).1, _, _)).2.1 else _) = _
    rw [hk i, hc]; rfl
  · change (touch ((dialLaw true e).cmd w.mem.2 i) (w.at i)).2.1 = _
    rw [hc]; rfl

/-- CONTROL for the repaired law: the SAME law with the gentle contact, `e` = "turn the dial": after two
steps the memory's history names every record of one two-digit field. -/
theorem dial_gentle : ∃ (e : Equiv.Perm (D × Fin 2 × Unit)) (c : _), ∀ (h : ℤ → ℤ → Fin 1 → D)
    (X₀ : ℤ → Fin 2 → D), ∃ G : (Fin 3 → (ℤ → D) × ((ℤ → Fin 2) × (ℤ → Bool) × (ℤ → Unit))) → Unit → Fin 2 → D,
      ∀ U, G (history 1 (dialLaw true e) c h X₀ (fun _ => 0) 2 U) = U := by
  let e : Equiv.Perm (D × Fin 2 × Unit) :=
    Equiv.prodCongr (Equiv.refl _) (Equiv.prodCongr (Equiv.addRight 1) (Equiv.refl _))
  refine ⟨e, ((fun _ => 0), (fun _ => 0), (fun _ => true), fun _ => ()), fun h X₀ =>
    ⟨fun H _ => ![(H 1).1 0, (H 2).1 0 - (H 1).1 0], fun U => ?_⟩⟩
  set w := start (((fun _ => 0), (fun _ => 0), (fun _ => true), fun _ => ()) : (ℤ → D) × ((ℤ → Fin 2) × (ℤ → Bool) × (ℤ → Unit))) h X₀ (fun _ : Unit => (0 : ℤ)) U with hw
  have hx : w.X 0 = U () := (injective_of_subsingleton (fun _ : Unit => (0 : ℤ))).extend_apply U X₀ ()
  obtain ⟨a1, a2, a3⟩ := gentle_step 1 e w (fun _ => rfl) 0
  obtain ⟨b1, -, -⟩ := gentle_step 1 e (step 1 (dialLaw true e) w) (fun _ => rfl) 0
  have c1 : (step 1 (dialLaw true e) w).mem.1 0 = U () 0 := by
    rw [a1]; change (0 : D) + w.X 0 0 = _; rw [hx, zero_add]
  have c2 : (step 1 (dialLaw true e) w).mem.2.1 0 = 1 := by rw [a2]; rfl
  have c3 : (step 1 (dialLaw true e) (step 1 (dialLaw true e) w)).mem.1 0 = U () 0 + U () 1 := by
    rw [b1, a3, c2, c1, hx]; rfl
  funext _ j
  change (![(step 1 (dialLaw true e) w).mem.1 0, (step 1 (dialLaw true e) (step 1 (dialLaw true e) w)).mem.1 0
    - (step 1 (dialLaw true e) w).mem.1 0] : Fin 2 → D) j = _
  rw [c3, c1]
  fin_cases j
  · rfl
  · change U () 0 + U () 1 - U () 0 = U () 1; abel
end Local
end Protect
#print axioms Protect.dial_law
#print axioms Protect.dial_gentle
