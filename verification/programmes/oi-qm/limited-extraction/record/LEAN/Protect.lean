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

/-! ## 5. Late answers -/

/-- A waiting machine. Rest of the memory: clock `ZMod cl` (`cl = 0`: whole numbers), dial string,
and anything else `Z`. When the clock shows 0 every place reads the digit its dial names, and the
fresh answers together with `Z` are changed by ANY one-to-one rule `e`: the answers steer. -/
def machine {Z : Type*} (cl : ℕ) (e : Equiv.Perm ((I → D) × Z)) :
    Law I D (ZMod cl × (I → Fin (q + 1)) × Z) q where
  cmd m i := if m.1 = 0 then .read (m.2.1 i) else .idle
  rule :=
    { toFun := fun c => if c.2.1 = 0
        then ((e (c.1, c.2.2.2)).1, (c.2.1 + 1, c.2.2.1, (e (c.1, c.2.2.2)).2))
        else (c.1, (c.2.1 + 1, c.2.2.1, c.2.2.2))
      invFun := fun c => if c.2.1 - 1 = 0
        then ((e.symm (c.1, c.2.2.2)).1, (c.2.1 - 1, c.2.2.1, (e.symm (c.1, c.2.2.2)).2))
        else (c.1, (c.2.1 - 1, c.2.2.1, c.2.2.2))
      left_inv := by rintro ⟨r, t, s, z⟩; by_cases ht : t = 0 <;> simp [ht]
      right_inv := by rintro ⟨r, t, s, z⟩
                      by_cases ht : t - 1 = 0
                      · have := sub_eq_zero.1 ht; subst this; simp
                      · simp [ht] }
  carry _ := 1

omit [AddCommGroup D] in
theorem machine_noPeek {Z : Type*} (cl : ℕ) (e : Equiv.Perm ((I → D) × Z)) :
    (machine (q := q) cl e).NoPeek := by
  intro m i s; simp only [machine]; split_ifs <;> simp

/-- A program: any law of the class without gentle contact. -/
def Program (I D M : Type*) [AddCommGroup D] (q : ℕ) := {p : Law I D M q // p.NoPeek}

/-- **One single law.** The program is a content of the memory and is never changed; the memory acts
as its program says. Every law of the class, so every plan of insiders, is a START STATE of it. -/
def universal (I D M : Type*) [AddCommGroup D] (q : ℕ) : Law I D (Program I D M q × M) q where
  cmd m i := m.1.1.cmd m.2 i
  rule :=
    { toFun := fun c => ((c.2.1.1.rule (c.1, c.2.2)).1, (c.2.1, (c.2.1.1.rule (c.1, c.2.2)).2))
      invFun := fun c =>
        ((c.2.1.1.rule.symm (c.1, c.2.2)).1, (c.2.1, (c.2.1.1.rule.symm (c.1, c.2.2)).2))
      left_inv := fun c => by simp
      right_inv := fun c => by simp }
  carry c := c.2.1.1.carry (c.1, c.2.2)

theorem universal_noPeek : (universal I D M q).NoPeek := fun m i s => m.1.2 m.2 i s

/-- a world of program `p`, seen as a world of the single law -/
def load (p : Program I D M q) (w : World I D M q) : World I D (Program I D M q × M) q :=
  ⟨(w.mem.1, (p, w.mem.2)), w.X, w.wind⟩

theorem universal_step (v : ℤ) (p : Program I D M q) (w : World I D M q) :
    step v (universal I D M q) (load p w) = load p (step v p.1 w) := rfl

theorem universal_run (v : ℤ) (p : Program I D M q) (w : World I D M q) (t : ℕ) :
    (step v (universal I D M q))^[t] (load p w) = load p ((step v p.1)^[t] w) := by
  induction t with
  | zero => rfl
  | succ t ih => rw [iterate_succ_apply', ih, universal_step, ← iterate_succ_apply' (step v p.1)]

/-- While the clock is not 0, nothing at the matter row changes but the clock. -/
theorem machine_waits {Z : Type*} (cl : ℕ) (e : Equiv.Perm ((I → D) × Z)) (v : ℤ) (T : ℕ)
    (hT : cl = 0 ∨ T < cl) (s : I → Fin (q + 1)) (z : Z) (r : I → D)
    (w : World I D (ZMod cl × (I → Fin (q + 1)) × Z) q) (hw : w.mem = (r, (-(T : ZMod cl), s, z))) :
    ∀ t ≤ T, ((step v (machine cl e))^[t] w).mem = (r, (-(T : ZMod cl) + t, s, z)) ∧
      ((step v (machine cl e))^[t] w).X = w.X := by
  intro t
  induction t with
  | zero => intro _; simp [hw]
  | succ t ih =>
    intro ht
    obtain ⟨h1, h2⟩ := ih (by omega)
    have hne : -(T : ZMod cl) + t ≠ 0 := by
      intro h
      have h' : ((T - t : ℕ) : ZMod cl) = 0 := by
        rw [Nat.cast_sub (by omega), ← neg_eq_zero, ← h]; ring
      rw [ZMod.natCast_eq_zero_iff] at h'
      rcases hT with rfl | hT
      · have := Nat.eq_zero_of_zero_dvd h'; omega
      · have := Nat.le_of_dvd (by omega) h'; omega
    rw [iterate_succ_apply']
    set u := (step v (machine cl e))^[t] w with hu
    have hc : ∀ i, (machine cl e).cmd u.mem.2 i = .idle := fun i => by
      simp [machine, h1, hne]
    have hm : (contact (machine cl e) u).mem = u.mem :=
      Prod.ext (funext fun i => by simp [contact, hc, touch, World.at]) rfl
    have hX : (contact (machine cl e) u).X = u.X := funext fun i => by
      simp [contact, hc, touch, World.at]
    constructor
    · change (machine cl e).rule (contact (machine cl e) u).mem = _
      rw [hm, h1]; simp [machine, hne, add_assoc]
    · change (fun i => (contact (machine cl e) u).X i) = _
      rw [hX, h2]

/-- **(c) One step answers any dial string exactly**, from ANY state of the world with clock 0, however
its dials came to stand at `s`: each place gets the digit named there, and `e` acts on the answers. -/
theorem machine_answers {Z : Type*} (cl : ℕ) (e : Equiv.Perm ((I → D) × Z)) (v : ℤ)
    (s : I → Fin (q + 1)) (z : Z) (r : I → D)
    (w : World I D (ZMod cl × (I → Fin (q + 1)) × Z) q) (hw : w.mem = (r, (0, s, z))) :
    (step v (machine cl e) w).mem = ((e (fun i => r i + w.X i (s i), z)).1,
      (1, s, (e (fun i => r i + w.X i (s i), z)).2)) := by
  have hm : (contact (machine cl e) w).mem = (fun i => r i + w.X i (s i), (0, s, z)) :=
    Prod.ext (funext fun i => by simp [contact, machine, hw, touch, World.at]) (by simp [contact, hw])
  change (machine cl e).rule (contact (machine cl e) w).mem = _
  rw [hm]; simp [machine]

/-! ## 6. The two halves together -/
section Together
variable [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D]

/-- **One law: every late question answered, not everything to be had beforehand.**
`W` is one fixed law with fixed state space. `T`: any waiting time (below `cl`, or any at all if
`cl = 0`); `e`: any one-to-one use of the answers.
1. `W` is one-to-one and onto on all states.
2. There is a start of program and clock such that, for EVERY dial string `s`, record `U`, wind and rest:
   the memory does not depend on the record up to time `T`, and at time `T + 1` it holds the answers
   `U n (s n)` (added to the known starting digit `r`), changed by `e`.
3. For EVERY start and every time: at most `d^n` records can be named from all the memory ever held;
   and an even late question string is answered beforehand with chance at most
   `(1/k + (1-1/k)/d)^n`. -/
theorem one_law (Z : Type*) (cl : ℕ) :
    let M := ZMod cl × (I → Fin (q + 1)) × Z
    let W := universal I D M q
    Bijective (step 1 W) ∧
    (∀ T, (cl = 0 ∨ T < cl) → ∀ e : Equiv.Perm ((I → D) × Z), ∃ (p : Program I D M q) (c : ZMod cl),
      ∀ (s : I → Fin (q + 1)) (r : I → D) (z : Z) (h : I → ℤ → Fin q → D)
        (X₀ : I → Fin (q + 1) → D) (pos : N → I) (U : N → Fin (q + 1) → D), Injective pos →
      (∀ t ≤ T, memAt 1 W (r, (p, (c, s, z))) h X₀ pos U t = (r, (p, (c + t, s, z)))) ∧
      ∃ a : I → D, (∀ n, a (pos n) = r (pos n) + U n (s (pos n))) ∧
        memAt 1 W (r, (p, (c, s, z))) h X₀ pos U (T + 1)
          = ((e (a, z)).1, (p, (1, s, (e (a, z)).2)))) ∧
    (∀ (T : ℕ) (c : (I → D) × (Program I D M q × M)) (h : I → ℤ → Fin q → D)
      (X₀ : I → Fin (q + 1) → D) (pos : N → I), Injective pos →
      (∀ G : (Fin (T + 1) → (I → D) × (Program I D M q × M)) → N → Fin (q + 1) → D,
        (univ.filter fun U => G (history 1 W c h X₀ pos T U) = U).card
        ≤ Fintype.card D ^ Fintype.card N) ∧
      ∀ G, chance W c h X₀ pos T G
        ≤ (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D) ^ Fintype.card N) := by
  intro M W
  refine ⟨step_bijective 1 W, fun T hT e => ⟨⟨machine cl e, machine_noPeek cl e⟩, -(T : ZMod cl), ?_⟩,
    fun T c h X₀ pos hpos => ⟨beforehand_all W universal_noPeek c h X₀ pos hpos T,
      beforehand_late W universal_noPeek c h X₀ pos hpos T⟩⟩
  intro s r z h X₀ pos U hpos
  set p : Program I D M q := ⟨machine cl e, machine_noPeek cl e⟩
  have hrun : ∀ t, memAt 1 W (r, (p, (-(T : ZMod cl), s, z))) h X₀ pos U t
      = (load p ((step 1 (machine cl e))^[t]
        (start (r, (-(T : ZMod cl), s, z)) h X₀ pos U))).mem := fun t =>
    congrArg World.mem (universal_run 1 p (start (r, (-(T : ZMod cl), s, z)) h X₀ pos U) t)
  have hwait := machine_waits (q := q) cl e 1 T hT s z r
    (start (r, (-(T : ZMod cl), s, z)) h X₀ pos U) rfl
  refine ⟨fun t ht => ?_, fun i => r i + extend pos U X₀ i (s i), fun n => ?_, ?_⟩
  · rw [hrun]; simp only [load, (hwait t ht).1]
  · simp only [hpos.extend_apply]
  · rw [hrun, iterate_succ_apply']
    have h1 := (hwait T le_rfl).1
    rw [neg_add_cancel] at h1
    have h2 := machine_answers (q := q) cl e 1 s z r _ h1
    rw [(hwait T le_rfl).2] at h2
    simp only [load, h2]; rfl

/-- Smallest case: one field of two bits, one late question about one of them: at most 3/4. -/
theorem smallest_case (L : Law I (ZMod 2) M 1) (hL : L.NoPeek) (c : (I → ZMod 2) × M)
    (h : I → ℤ → Fin 1 → ZMod 2) (X₀ : I → Fin 2 → ZMod 2) (pos : Unit → I) (T : ℕ)
    (G : (Fin (T + 1) → (I → ZMod 2) × M) → (Unit → Fin 2) → Unit → ZMod 2) :
    chance L c h X₀ pos T G ≤ 3 / 4 := by
  refine le_trans (beforehand_late L hL c h X₀ pos (injective_of_subsingleton pos) T G) ?_
  norm_num [ZMod.card]

/-- every place reads digit 0 at every step -/
def grab : Law N D Unit q := ⟨fun _ _ => .read 0, Equiv.refl _, fun _ => 1⟩

/-- **Both bounds are reached**, so they can't be improved: the plan "read digit 0 of every field"
names exactly `d^n` records, and finds a late random string with exactly the stated chance. -/
theorem best_possible (h : N → ℤ → Fin q → D) (X₀ : N → Fin (q + 1) → D) :
    (grab (N := N) (D := D) (q := q)).NoPeek ∧
    (∃ G : (Fin 2 → (N → D) × Unit) → N → Fin (q + 1) → D, (univ.filter fun U : N → Fin (q + 1) → D =>
      G (history 1 grab (0, ()) h X₀ id 1 U) = U).card = Fintype.card D ^ Fintype.card N) ∧
    ∃ G : (Fin 2 → (N → D) × Unit) → (N → Fin (q + 1)) → N → D, chance grab (0, ()) h X₀ id 1 G
      = (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D) ^ Fintype.card N := by
  have hread : ∀ U : N → Fin (q + 1) → D, ∀ n,
      (history 1 grab (0, ()) h X₀ id 1 U 1).1 n = U n 0 := by
    intro U n
    have : extend (id : N → N) U X₀ n = U n := injective_id.extend_apply U X₀ n
    simp [history, memAt, step, blow, carry, think, contact, grab, start, touch, World.at]
  refine ⟨fun m i s hs => (by change Cmd.read 0 = _ at hs; cases hs), ⟨fun H n j => if j = 0 then (H 1).1 n else 0, ?_⟩,
    ⟨fun H s n => if s n = 0 then (H 1).1 n else 0, ?_⟩⟩
  · rw [show Fintype.card D ^ Fintype.card N = (univ : Finset (N → D)).card by simp]
    refine Finset.card_nbij' (fun U n => U n 0) (fun u n j => if j = 0 then u n else 0)
      (fun _ _ => by simp) (fun u _ => ?_) (fun U hU => ?_) (fun u _ => by simp)
    · simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq, hread, if_true]
    · simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq, hread] at hU
      exact hU
  · have h1 : (univ.filter fun p : (N → Fin (q + 1) → D) × (N → Fin (q + 1)) =>
        ∀ n, (if p.2 n = 0 then (history 1 grab (0, ()) h X₀ id 1 p.1 1).1 n else 0)
          = p.1 n (p.2 n)).card
        = (univ.filter fun z : (Fin (q + 1) → D) × Fin (q + 1) => z.2 = 0 ∨ z.1 z.2 = 0).card
          ^ Fintype.card N := by
      rw [← Finset.card_univ (α := N), ← Finset.prod_const, ← Fintype.card_piFinset]
      refine Finset.card_nbij' (fun p n => (p.1 n, p.2 n)) (fun g => (fun n => (g n).1, fun n => (g n).2))
        (fun p hp => ?_) (fun g hg => ?_) (fun _ _ => rfl) (fun _ _ => rfl)
      · simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq, hread] at hp
        simp only [Fintype.coe_piFinset, Set.mem_pi, coe_filter, mem_univ, true_and,
          Set.mem_ofPred_eq]
        intro n _
        have := hp n
        by_cases h0 : p.2 n = 0
        · exact Or.inl h0
        · rw [if_neg h0] at this; exact Or.inr this.symm
      · simp only [Fintype.coe_piFinset, Set.mem_pi, coe_filter, mem_univ, true_and,
          Set.mem_ofPred_eq] at hg
        simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq, hread]
        intro n
        by_cases h0 : (g n).2 = 0
        · rw [if_pos h0, h0]
        · rw [if_neg h0]; exact ((hg n trivial).resolve_left h0).symm
    have h2 : ((univ.filter fun z : (Fin (q + 1) → D) × Fin (q + 1) => z.2 = 0 ∨ z.1 z.2 = 0).card : ℚ)
        = (Fintype.card D : ℚ) ^ q * (Fintype.card D + q) := by
      have h3 : ∀ j : Fin q, (univ.filter fun x : Fin (q + 1) → D => x j.succ = 0).card
          = Fintype.card D ^ q := by
        intro j
        rw [show Fintype.card D ^ q = (univ : Finset (Fin q → D)).card by simp]
        refine Finset.card_nbij' (fun x => j.succ.removeNth x)
          (fun v => j.succ.insertNth (α := fun _ => D) 0 v) (fun _ _ => by simp)
          (fun v _ => by simp) (fun x hx => ?_) (fun v _ => by simp)
        simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hx
        rw [← hx]; simp
      rw [Finset.card_filter, Fintype.sum_prod_type_right, Fin.sum_univ_succ]
      simp only [true_or, if_true, Fin.succ_ne_zero, false_or]
      simp only [← Finset.card_filter, h3]
      simp [pow_succ]; ring
    have hd : (0 : ℚ) < Fintype.card D := by exact_mod_cast Fintype.card_pos
    unfold chance
    rw [h1, Nat.cast_pow, h2]
    simp only [Fintype.card_prod, Fintype.card_pi, Fintype.card_fin, Finset.prod_const,
      Finset.card_univ]
    push_cast
    rw [← mul_pow, ← div_pow]
    congr 1
    field_simp; ring

end Together

/-! ## 7. A uniform, local law with finitely many states per cell
The class above allows any memory rule, also one that acts on the whole row at once. Here is a
concrete member in which nothing is shared: places `i ∈ ℤ`; the memory of ONE place is
`D × Fin (q+1) × Bool × A` (answer digit, dial, token, and `A` = anything the answer may act on). -/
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

/-- the whole world moved by `m` places along the row -/
def slide (m : ℤ) (w : TokenWorld D A q) : TokenWorld D A q :=
  ⟨(fun i => w.mem.1 (i - m), (fun i => w.mem.2.1 (i - m), fun i => w.mem.2.2.1 (i - m),
    fun i => w.mem.2.2.2 (i - m))), fun i => w.X (i - m), fun i => w.wind (i - m)⟩

/-- **Uniform**: the law is the same at every place of the row. -/
theorem tokenLaw_uniform (e : Equiv.Perm (D × A)) (m : ℤ) (w : TokenWorld D A q) :
    step 1 (tokenLaw e) (slide m w) = slide m (step 1 (tokenLaw e) w) := by
  have : ∀ i : ℤ, i - 1 - m = i - m - 1 := fun i => by ring
  refine World.ext (Prod.ext rfl (Prod.ext rfl (Prod.ext (funext fun i => ?_) rfl))) rfl rfl
  change w.mem.2.2.1 (i - 1 - m) = w.mem.2.2.1 (i - m - 1)
  rw [this]

/-- two worlds agree at column `i` -/
def SameAt (i : ℤ) (w w' : TokenWorld D A q) : Prop :=
  w.mem.1 i = w'.mem.1 i ∧ w.mem.2.1 i = w'.mem.2.1 i ∧ w.mem.2.2.1 i = w'.mem.2.2.1 i ∧
    w.mem.2.2.2 i = w'.mem.2.2.2 i ∧ w.X i = w'.X i ∧ w.wind i = w'.wind i

/-- **Local**: column `i` after a step depends only on the columns `i` and `i - 1` before it
(and the wind moves by one place in a step). -/
theorem tokenLaw_local (e : Equiv.Perm (D × A)) (w w' : TokenWorld D A q) (i : ℤ)
    (h : SameAt i w w') (h' : SameAt (i - 1) w w') :
    SameAt i (step 1 (tokenLaw e) w) (step 1 (tokenLaw e) w') := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  have ht : touch ((tokenLaw e).cmd w.mem.2 i) (w.at i)
      = touch ((tokenLaw e).cmd w'.mem.2 i) (w'.at i) := by
    simp only [tokenLaw, World.at, h1, h2, h3, h5, h6]
  have ht1 := congrArg Prod.fst ht
  refine ⟨?_, h2, h'.2.2.1, ?_, congrArg (fun z => z.2.1) ht, funext fun y => ?_⟩
  · change (if w.mem.2.2.1 i then (e ((touch _ (w.at i)).1, w.mem.2.2.2 i)).1
      else (touch ((tokenLaw e).cmd w.mem.2 i) (w.at i)).1)
      = if w'.mem.2.2.1 i then (e ((touch _ (w'.at i)).1, w'.mem.2.2.2 i)).1
      else (touch ((tokenLaw e).cmd w'.mem.2 i) (w'.at i)).1
    rw [ht1, h3, h4]
  · change (if w.mem.2.2.1 i then
        (e ((touch ((tokenLaw e).cmd w.mem.2 i) (w.at i)).1, w.mem.2.2.2 i)).2 else w.mem.2.2.2 i)
      = if w'.mem.2.2.1 i then
        (e ((touch ((tokenLaw e).cmd w'.mem.2 i) (w'.at i)).1, w'.mem.2.2.2 i)).2 else w'.mem.2.2.2 i
    rw [ht1, h3, h4]
  · change (if y - 1 = 0 then (touch _ (w.at i)).2.2 else w.wind i (y - 1))
      = if y - 1 = 0 then (touch _ (w'.at i)).2.2 else w'.wind i (y - 1)
    rw [ht, h6]

variable [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D]

/-- **A uniform local law with FIXED dials.** NOTE (critic K2, LEAN-CRITIC.md, L1): the dials of
`tokenLaw` never change, so each field meets one question for ever; the limit in part 2 then holds with
the gentle contact and in standing wind too (Frozen.lean) and says nothing about protection. The law
that does is in LocalLaw.lean. Also, the string `s` stands in the start from the beginning. Record fields more than `T` places apart,
a token `T` places to the left of each. Then for every dial string `s`, starting digits `r`, `a₀`,
record `U`, wind and other fields: up to time `T` the memory at each record place is unchanged, and
at time `T + 1` it holds `e (r + dialled digit, a₀)`. And for EVERY start whatever of this law and
every time, the two bounds hold. -/
theorem local_law (e : Equiv.Perm (D × A)) :
    (∀ (T : ℕ) (pos : N → ℤ), Injective pos → (∀ n n', n ≠ n' → (T : ℤ) < |pos n - pos n'|) →
      ∃ k : ℤ → Bool, ∀ (s : ℤ → Fin (q + 1)) (r : ℤ → D) (a₀ : ℤ → A) (h : ℤ → ℤ → Fin q → D)
        (X₀ : ℤ → Fin (q + 1) → D) (U : N → Fin (q + 1) → D) (n : N),
        let m := memAt 1 (tokenLaw e) (r, (s, k, a₀)) h X₀ pos U
        (∀ t ≤ T, (m t).1 (pos n) = r (pos n) ∧ (m t).2.2.2 (pos n) = a₀ (pos n)) ∧
        ((m (T + 1)).1 (pos n), (m (T + 1)).2.2.2 (pos n))
          = e (r (pos n) + U n (s (pos n)), a₀ (pos n))) ∧
    (∀ (T : ℕ) (c) (h : ℤ → ℤ → Fin q → D) (X₀ : ℤ → Fin (q + 1) → D) (pos : N → ℤ), Injective pos →
      (∀ G : (Fin (T + 1) → (ℤ → D) × ((ℤ → Fin (q + 1)) × (ℤ → Bool) × (ℤ → A)))
          → N → Fin (q + 1) → D,
        (univ.filter fun U => G (history 1 (tokenLaw e) c h X₀ pos T U) = U).card
          ≤ Fintype.card D ^ Fintype.card N) ∧
      ∀ G, chance (tokenLaw e) c h X₀ pos T G
        ≤ (1 / (q + 1 : ℚ) + (1 - 1 / (q + 1)) / Fintype.card D) ^ Fintype.card N) := by
  classical
  refine ⟨fun T pos hpos hsep => ⟨fun i => decide (∃ n, i = pos n - T), ?_⟩, fun T c h X₀ pos hpos =>
    ⟨beforehand_all _ (tokenLaw_noPeek e) c h X₀ pos hpos T,
      beforehand_late _ (tokenLaw_noPeek e) c h X₀ pos hpos T⟩⟩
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
  have run : ∀ t ≤ T, let w := (step 1 (tokenLaw e))^[t] w₀
      w.mem.1 (pos n) = r (pos n) ∧ w.mem.2.1 = s ∧ (∀ i, w.mem.2.2.1 i = k (i - t)) ∧
      w.mem.2.2.2 (pos n) = a₀ (pos n) ∧ w.X (pos n) = U n := by
    intro t
    induction t with
    | zero =>
      intro _
      exact ⟨rfl, rfl, fun i => by simp [hw₀, start], rfl, hpos.extend_apply U X₀ n⟩
    | succ t ih =>
      intro ht
      obtain ⟨h1, h2, h3, h4, h5⟩ := ih (by omega)
      simp only [iterate_succ_apply']
      set w := (step 1 (tokenLaw e))^[t] w₀
      have hf : w.mem.2.2.1 (pos n) = false := (h3 _).trans (hkt t (by omega))
      have hc : (tokenLaw e).cmd w.mem.2 (pos n) = .idle := by simp [tokenLaw, hf]
      refine ⟨?_, h2, fun i => ?_, ?_, ?_⟩
      · change (if w.mem.2.2.1 (pos n) then _ else (touch ((tokenLaw e).cmd w.mem.2 (pos n)) _).1) = _
        rw [hf, hc]; exact h1
      · change w.mem.2.2.1 (i - 1) = _
        rw [h3]; congr 1; push_cast; ring
      · change (if w.mem.2.2.1 (pos n) then _ else w.mem.2.2.2 (pos n)) = _
        rw [hf]; exact h4
      · change (touch ((tokenLaw e).cmd w.mem.2 (pos n)) _).2.1 = _
        rw [hc]; exact h5
  refine ⟨fun t ht => ⟨(run t ht).1, (run t ht).2.2.2.1⟩, ?_⟩
  obtain ⟨h1, h2, h3, h4, h5⟩ := run T le_rfl
  simp only [memAt, iterate_succ_apply', ← hw₀]
  set w := (step 1 (tokenLaw e))^[T] w₀
  have hf : w.mem.2.2.1 (pos n) = true := (h3 _).trans hkT
  have hc : (tokenLaw e).cmd w.mem.2 (pos n) = .read (s (pos n)) := by simp [tokenLaw, hf, h2]
  have hr : (touch ((tokenLaw e).cmd w.mem.2 (pos n)) (w.at (pos n))).1
      = r (pos n) + U n (s (pos n)) := by
    rw [hc]; simp only [touch, World.at, h1, h5]
  change ((if w.mem.2.2.1 (pos n) then
      (e ((touch ((tokenLaw e).cmd w.mem.2 (pos n)) (w.at (pos n))).1, w.mem.2.2.2 (pos n))).1 else _),
    (if w.mem.2.2.1 (pos n) then
      (e ((touch ((tokenLaw e).cmd w.mem.2 (pos n)) (w.at (pos n))).1, w.mem.2.2.2 (pos n))).2 else _))
    = _
  rw [if_pos hf, if_pos hf, hr, h4]

end Local

/-! ## 8. Controls: drop one assumption and the protection is gone
One matter place, one record field of two digits (any digit group), clock in `Z_4`. -/
section Controls

/-- a clock program: `c t` is done when the clock shows `t` -/
def clocked (c : ZMod 4 → Cmd 1) : Law Unit D (ZMod 4) 1 where
  cmd m _ := c m
  rule := Equiv.prodCongr (Equiv.refl _) (Equiv.addRight 1)
  carry _ := 1

/-- **Control 1, gentle contact.** If the law also offers `peek`, two steps give the whole record, in
the same moving wind, whatever wind blows. -/
theorem control_gentle : ∃ L : Law Unit D (ZMod 4) 1, ∀ (h : Unit → ℤ → Fin 1 → D)
    (X₀ : Unit → Fin 2 → D), ∃ G : (Fin 3 → (Unit → D) × ZMod 4) → Unit → Fin 2 → D,
      ∀ U, G (history 1 L (0, 0) h X₀ id 2 U) = U := by
  refine ⟨clocked fun t => if t = 0 then .peek 0 else .peek 1, fun h X₀ =>
    ⟨fun H _ => ![(H 1).1 (), (H 2).1 () - (H 1).1 ()], fun U => ?_⟩⟩
  have e1 : ¬ ((1 : ZMod 4) = 0) := by decide
  funext _ j
  fin_cases j <;>
    simp [history, memAt, step, blow, carry, think, contact, clocked, start, touch, World.at, e1]

/-- **Control 2, the token comes back.** Without gentle contact, but in wind that stands still
(`v = 0`), three steps give the whole record: reading the same digit twice puts the field back. -/
theorem control_token_returns : ∃ L : Law Unit D (ZMod 4) 1, L.NoPeek ∧
    ∀ (h : Unit → ℤ → Fin 1 → D) (X₀ : Unit → Fin 2 → D),
      ∃ G : (Fin 4 → (Unit → D) × ZMod 4) → Unit → Fin 2 → D,
        ∀ U, G (history 0 L (0, 0) h X₀ id 3 U) = U := by
  refine ⟨clocked fun t => if t = 2 then .read 1 else .read 0, fun m i s => ?_, fun h X₀ =>
    ⟨fun H _ => ![(H 1).1 (), (H 3).1 () - (H 2).1 ()], fun U => ?_⟩⟩
  · simp only [clocked]; split_ifs <;> simp
  have e1 : ¬ ((0 : ZMod 4) = 2) := by decide
  have e2 : ¬ ((1 : ZMod 4) = 2) := by decide
  have e3 : (1 + 1 : ZMod 4) = 2 := by decide
  funext _ j
  fin_cases j <;>
    simp [history, memAt, step, blow, carry, think, contact, clocked, start, touch, World.at,
      e1, e2, e3]

end Controls

end Protect
#print axioms Protect.step_bijective
#print axioms Protect.one_digit_per_field
#print axioms Protect.beforehand_all
#print axioms Protect.beforehand_late
#print axioms Protect.machine_answers
#print axioms Protect.one_law
#print axioms Protect.smallest_case
#print axioms Protect.control_gentle
#print axioms Protect.control_token_returns
#print axioms Protect.best_possible
#print axioms Protect.tokenLaw_uniform
#print axioms Protect.tokenLaw_local
#print axioms Protect.local_law
