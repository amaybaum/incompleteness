import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Set.Card
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith

/-! # Waste that counts its meetings (law RC, O1/BOTH-YES.md): the information part

`D`: the digits (any set; finite in the counts). `T`: the count of a token is a number mod `T`;
`T = 0` means whole numbers, a count without limit. -/
namespace Counter
open Function Finset

/-! ## 1. The law -/

/-- A particle's inner part. `full x p`: matter with both digits hidden; `bare x p`: matter whose
digits are plain facts; `tok t d`: a token with its count `t` (visible) and its digit `d` (hidden). -/
inductive Part (T : ℕ) (D : Type*)
  | full (x p : D)
  | bare (x p : D)
  | tok (t : ZMod T) (d : D)

/-- what is visible of it -/
inductive Vis (T : ℕ) (D : Type*)
  | full
  | bare (x p : D)
  | tok (t : ZMod T)

/-- the visible part without the digits -/
inductive Shape (T : ℕ)
  | full
  | bare
  | tok (t : ZMod T)

variable {T : ℕ} {D ι Mo N : Type*}

def Part.vis : Part T D → Vis T D
  | .full _ _ => .full
  | .bare x p => .bare x p
  | .tok t _ => .tok t

def Vis.shape : Vis T D → Shape T
  | .full => .full
  | .bare _ _ => .bare
  | .tok t => .tok t

/-- **The contact table**: what `me` becomes when it meets `other`. `dec` says for which bare digits a
full particle is turned.
* matter with a token of count 0: the matter's `p` and the token's `d` change places, full <-> bare;
* a token that meets matter counts one up, always;
* full with bare: `(x, p) -> (p, x)` if the bare digits say so;
* otherwise nothing. -/
def tab (dec : D → D → Bool) : Part T D → Part T D → Part T D
  | .full x p, .tok t d => if t = 0 then .bare x d else .full x p
  | .bare x p, .tok t d => if t = 0 then .full x d else .bare x p
  | .tok t d, .full _ p => .tok (t + 1) (if t = 0 then p else d)
  | .tok t d, .bare _ p => .tok (t + 1) (if t = 0 then p else d)
  | .full x p, .bare y r => if dec y r then .full p x else .full x p
  | a, _ => a

/-- the table backwards: a count 1 tells that an exchange has happened -/
def tabBack (dec : D → D → Bool) : Part T D → Part T D → Part T D
  | .full x p, .tok t d => if t - 1 = 0 then .bare x d else .full x p
  | .bare x p, .tok t d => if t - 1 = 0 then .full x d else .bare x p
  | .tok t d, .full _ p => .tok (t - 1) (if t - 1 = 0 then p else d)
  | .tok t d, .bare _ p => .tok (t - 1) (if t - 1 = 0 then p else d)
  | .full x p, .bare y r => if dec y r then .full p x else .full x p
  | a, _ => a

theorem back_tab (dec : D → D → Bool) (a b : Part T D) :
    tabBack dec (tab dec a b) (tab dec b a) = a := by
  cases a <;> cases b <;> simp only [tab] <;> (try split_ifs) <;> simp_all [tabBack]

theorem tab_back (dec : D → D → Bool) (a b : Part T D) :
    tab dec (tabBack dec a b) (tabBack dec b a) = a := by
  cases a <;> cases b <;> simp only [tabBack] <;> (try split_ifs) <;> simp_all [tab] <;>
    exact (sub_eq_zero.mp ‹_›).symm

/-- The free choices. `Mo`: the state of motion of all particles (places, speeds, hooks, heat), any
set. `partner`: who meets whom, any pairing read from the motion. `rule`: ANY one-to-one and onto rule
on everything visible, that is the motion, the counts, the flags and all bare digits of all particles
together (so pushes, bonds, moves, free copying of facts and every plan of insiders), as long as it
leaves flags and counts as they are. It can't look at hidden digits. -/
structure Law (T : ℕ) (D ι Mo : Type*) where
  dec : D → D → Bool
  partner : Mo → ι → ι
  pair : ∀ m i, partner m (partner m i) = i
  rule : Equiv.Perm (Mo × (ι → Vis T D))
  keeps : ∀ s i, ((rule s).2 i).shape = (s.2 i).shape

abbrev World (T : ℕ) (D ι Mo : Type*) := Mo × (ι → Part T D)

/-- all that can be seen -/
def see (w : World T D ι Mo) : Mo × (ι → Vis T D) := (w.1, fun i => (w.2 i).vis)

/-- write new facts into bare matter, leave everything else -/
def Part.write : Vis T D → Part T D → Part T D
  | .bare x p, .bare _ _ => .bare x p
  | _, a => a

theorem vis_write {v : Vis T D} {a : Part T D} (h : v.shape = a.vis.shape) : (Part.write v a).vis = v := by
  cases v <;> cases a <;> simp_all [Part.write, Part.vis, Vis.shape]

theorem write_back {v : Vis T D} {a : Part T D} (h : v.shape = a.vis.shape) :
    Part.write a.vis (Part.write v a) = a := by
  cases v <;> cases a <;> simp_all [Part.write, Part.vis, Vis.shape]

variable [DecidableEq ι]

/-- 1. all contacts at once -/
def contact (L : Law T D ι Mo) (w : World T D ι Mo) : World T D ι Mo :=
  (w.1, fun i => if L.partner w.1 i = i then w.2 i else tab L.dec (w.2 i) (w.2 (L.partner w.1 i)))

/-- 2. everything visible follows its rule -/
def follow (f : Mo × (ι → Vis T D) → Mo × (ι → Vis T D)) (w : World T D ι Mo) : World T D ι Mo :=
  ((f (see w)).1, fun i => Part.write ((f (see w)).2 i) (w.2 i))

def step (L : Law T D ι Mo) (w : World T D ι Mo) : World T D ι Mo := follow L.rule (contact L w)

omit [DecidableEq ι] in
theorem follow_twice {f g : Mo × (ι → Vis T D) → Mo × (ι → Vis T D)} (gf : ∀ s, g (f s) = s)
    (kf : ∀ s i, ((f s).2 i).shape = (s.2 i).shape) (w : World T D ι Mo) : follow g (follow f w) = w := by
  have e : see (follow f w) = f (see w) :=
    Prod.ext rfl (funext fun i => vis_write (kf (see w) i))
  refine Prod.ext ?_ (funext fun i => ?_)
  · change (g (see (follow f w))).1 = _
    rw [e, gf]; rfl
  · change Part.write ((g (see (follow f w))).2 i) (Part.write ((f (see w)).2 i) (w.2 i)) = _
    rw [e, gf]
    exact write_back (kf (see w) i)

/-- **(1) One-to-one and onto**, on all states, for every count `T` and every law of the class. -/
theorem step_bijective (L : Law T D ι Mo) : Bijective (step L) := by
  have h1 : Bijective (contact L) := by
    refine bijective_iff_has_inverse.2 ⟨fun w => (w.1, fun i => if L.partner w.1 i = i then w.2 i else
      tabBack L.dec (w.2 i) (w.2 (L.partner w.1 i))), fun w => ?_, fun w => ?_⟩
    · refine Prod.ext rfl (funext fun i => ?_)
      simp only [contact, L.pair]
      by_cases h : L.partner w.1 i = i
      · simp [h]
      · simp only [if_neg h, if_neg (Ne.symm h)]; exact back_tab _ _ _
    · refine Prod.ext rfl (funext fun i => ?_)
      simp only [contact, L.pair]
      by_cases h : L.partner w.1 i = i
      · simp [h]
      · simp only [if_neg h, if_neg (Ne.symm h)]; exact tab_back _ _ _
  have h2 : Bijective (follow (ι := ι) (T := T) (D := D) (Mo := Mo) L.rule) := by
    refine bijective_iff_has_inverse.2 ⟨follow L.rule.symm, ?_, ?_⟩
    · exact follow_twice (fun s => L.rule.symm_apply_apply s) L.keeps
    · refine follow_twice (fun s => L.rule.apply_symm_apply s) fun s i => ?_
      have := L.keeps (L.rule.symm s) i
      rw [Equiv.apply_symm_apply] at this
      exact this.symm
  exact h2.comp h1

/-! ## 2. One digit per carrier -/

/-- the start: motion `mo` and all other particles `rest` arbitrary and known; carrier `n` is the
particle `car n`, full, with digits `U n 0`, `U n 1` -/
noncomputable def start (mo : Mo) (rest : ι → Part T D) (car : N → ι) (U : N → Fin 2 → D) :
    World T D ι Mo := (mo, extend car (fun n => .full (U n 0) (U n 1)) rest)

/-- the times covered: all of them for the unlimited count, else the first `T` steps -/
def Covered (T t : ℕ) : Prop := T = 0 ∨ t ≤ T

/-- the whole visible history -/
noncomputable def history (L : Law T D ι Mo) (mo : Mo) (rest : ι → Part T D) (car : N → ι)
    (U : N → Fin 2 → D) : {t // Covered T t} → Mo × (ι → Vis T D) :=
  fun t => see ((step L)^[t] (start mo rest car U))

def xpos (τ : Bool) : Fin 2 := if τ then 1 else 0
def ppos (τ : Bool) : Fin 2 := if τ then 0 else 1

/-- bookkeeping of the proof: has carrier `n` shown a digit, which one; is it turned -/
abbrev Book (N : Type*) := N → Option (Fin 2) × Bool

/-- what one contact does to it -/
def note (dec : D → D → Bool) : Option (Fin 2) × Bool → Vis T D → Option (Fin 2) × Bool
  | (none, τ), .tok t => if t = 0 then (some (xpos τ), τ) else (none, τ)
  | (none, τ), .bare y r => (none, xor τ (dec y r))
  | g, _ => g

def keep (L : Law T D ι Mo) (car : N → ι) (w : World T D ι Mo) (g : Book N) : Book N := fun n =>
  if L.partner w.1 (car n) = car n then g n else note L.dec (g n) (w.2 (L.partner w.1 (car n))).vis

def book (L : Law T D ι Mo) (car : N → ι) (w : World T D ι Mo) : ℕ → Book N
  | 0 => fun _ => (none, false)
  | t + 1 => keep L car ((step L)^[t] w) (book L car w t)

/-- comparison of two runs at time `s`: alike but for carriers that have shown nothing yet, and for
the digits of tokens that have met matter between 1 and `s` times since they took a carrier's digit -/
structure Alike (car : N → ι) (U U' : N → Fin 2 → D) (s : ℕ) (w w' : World T D ι Mo) (g : Book N) :
    Prop where
  mo : w.1 = w'.1
  whole : ∀ n, (g n).1 = none → w.2 (car n) = .full (U n (xpos (g n).2)) (U n (ppos (g n).2)) ∧
    w'.2 (car n) = .full (U' n (xpos (g n).2)) (U' n (ppos (g n).2))
  other : ∀ i, (∀ n, car n = i → (g n).1 ≠ none) → w.2 i = w'.2 i ∨
    ∃ (c : ℕ) (d d' : D), 1 ≤ c ∧ c ≤ s ∧ w.2 i = .tok c d ∧ w'.2 i = .tok c d'

omit [DecidableEq ι] in
theorem Alike.see {car : N → ι} {U U' : N → Fin 2 → D} {s : ℕ} {w w' : World T D ι Mo} {g : Book N}
    (h : Alike car U U' s w w' g) : Counter.see w = Counter.see w' := by
  refine Prod.ext h.mo (funext fun i => ?_)
  change (w.2 i).vis = (w'.2 i).vis
  by_cases k : ∀ n, car n = i → (g n).1 ≠ none
  · rcases h.other i k with e | ⟨c, d, d', -, -, e, e'⟩
    · rw [e]
    · rw [e, e']; rfl
  · push Not at k
    obtain ⟨n, rfl, hn⟩ := k
    obtain ⟨e, e'⟩ := h.whole n hn
    rw [e, e']; rfl

/-- a token that has met matter `c` times since, `1 ≤ c < T` (or no limit), isn't at count 0 -/
theorem count_ne {T c s : ℕ} (h : Covered T (s + 1)) (h1 : 1 ≤ c) (h2 : c ≤ s) : (c : ZMod T) ≠ 0 := by
  intro z
  rw [ZMod.natCast_eq_zero_iff] at z
  rcases h with rfl | h
  · have := Nat.eq_zero_of_zero_dvd z; omega
  · have := Nat.le_of_dvd (by omega) z; omega

theorem alike_contact {L : Law T D ι Mo} {car : N → ι} {U U' : N → Fin 2 → D} {s : ℕ}
    {w w' : World T D ι Mo} {g : Book N} (cov : Covered T (s + 1)) (h : Alike car U U' s w w' g)
    (ha : ∀ n a, (keep L car w g n).1 = some a → U n a = U' n a) :
    Alike car U U' (s + 1) (contact L w) (contact L w') (keep L car w g) := by
  have hsee := h.see
  obtain ⟨hm, hw, ho⟩ := h
  refine ⟨hm, fun n hn => ?_, fun i hi => ?_⟩
  · -- still whole
    simp only [contact, ← hm]
    by_cases hp : L.partner w.1 (car n) = car n
    · simp only [keep, if_pos hp] at hn ⊢
      exact hw n hn
    · simp only [keep, if_neg hp] at hn ⊢
      have v : (w.2 (L.partner w.1 (car n))).vis = (w'.2 (L.partner w.1 (car n))).vis :=
        congrFun (congrArg Prod.snd hsee) _
      have hnone : (g n).1 = none := by
        rcases hg : g n with ⟨_ | a, τ⟩
        · rfl
        · rw [hg] at hn
          generalize (w.2 (L.partner w.1 (car n))).vis = z at hn
          cases z <;> simp [note] at hn
      obtain ⟨e, e'⟩ := hw n hnone
      rw [e, e']
      rcases hg : g n with ⟨a, τ⟩
      rw [hg] at hnone hn
      simp only at hnone
      subst hnone
      generalize w.2 (L.partner w.1 (car n)) = z at v hn ⊢
      generalize w'.2 (L.partner w.1 (car n)) = z' at v ⊢
      cases z with
      | full x p => cases z' <;> simp_all [Part.vis, tab, note]
      | bare x p =>
        cases z' with
        | full x' p' => exact absurd v (by simp [Part.vis])
        | tok t' d' => exact absurd v (by simp [Part.vis])
        | bare x' p' =>
          simp only [Part.vis, Vis.bare.injEq] at v
          obtain ⟨rfl, rfl⟩ := v
          simp only [tab, note, Part.vis]
          cases L.dec x p <;> cases τ <;> simp [xpos, ppos]
      | tok t d =>
        cases z' <;> simp_all [Part.vis, tab, note]
        by_cases t0 : t = 0 <;> simp_all
  · -- the others
    simp only [contact, ← hm]
    by_cases hp : L.partner w.1 i = i
    · simp only [if_pos hp]
      have : ∀ n, car n = i → (g n).1 ≠ none := by
        rintro n rfl hnone
        exact hi n rfl (by simp only [keep, if_pos hp, hnone])
      rcases ho i this with e | ⟨c, d, d', c1, c2, e⟩
      · exact Or.inl e
      · exact Or.inr ⟨c, d, d', c1, by omega, e⟩
    · simp only [if_neg hp]
      set j := L.partner w.1 i with hj
      by_cases ki : ∀ n, car n = i → (g n).1 ≠ none
      · by_cases kj : ∀ n, car n = j → (g n).1 ≠ none
        · rcases ho i ki with e | ⟨c, d, d', c1, c2, e, e'⟩ <;>
            rcases ho j kj with f | ⟨b, r, r', b1, b2, f, f'⟩
          · left; rw [e, f]
          · left
            rw [← e, f, f']
            have := count_ne cov b1 b2
            cases w.2 i <;> simp [tab, this]
          · have := count_ne cov c1 c2
            rw [e, e', ← f]
            cases w.2 j with
            | tok t q => right; exact ⟨c, d, d', c1, by omega, rfl, rfl⟩
            | full x p =>
              right; exact ⟨c + 1, d, d', by omega, by omega, by simp [tab, this], by simp [tab, this]⟩
            | bare x p =>
              right; exact ⟨c + 1, d, d', by omega, by omega, by simp [tab, this], by simp [tab, this]⟩
          · rw [e, e', f, f']
            right; exact ⟨c, d, d', c1, by omega, rfl, rfl⟩
        · push Not at kj
          obtain ⟨n, hn, hnone⟩ := kj
          obtain ⟨f, f'⟩ := hw n hnone
          rw [hn] at f f'
          rw [f, f']
          rcases ho i ki with e | ⟨c, d, d', c1, c2, e, e'⟩
          · rw [← e]
            cases w.2 i with
            | full x p => left; rfl
            | bare x p => left; rfl
            | tok t d =>
              by_cases t0 : t = 0
              · right; exact ⟨1, _, _, le_rfl, by omega, by simp [tab, t0]; rfl, by simp [tab, t0]; rfl⟩
              · left; simp [tab, t0]
          · have := count_ne cov c1 c2
            rw [e, e']
            right; exact ⟨c + 1, d, d', by omega, by omega, by simp [tab, this], by simp [tab, this]⟩
      · -- `i` is a carrier that shows a digit now
        push Not at ki
        obtain ⟨n, hn, hnone⟩ := ki
        have hk := hi n hn
        have hs := ha n
        simp only [keep, hn, ← hj, if_neg hp] at hk hs
        obtain ⟨e, e'⟩ := hw n hnone
        rw [hn] at e e'
        rcases hg : g n with ⟨a, τ⟩
        rw [hg] at hnone hk hs e e'
        simp only at hnone
        subst hnone
        cases z : w.2 j with
        | full x p => rw [z] at hk; simp [note, Part.vis] at hk
        | bare x p => rw [z] at hk; simp [note, Part.vis] at hk
        | tok t d =>
          rw [z] at hk hs
          by_cases t0 : t = 0
          · subst t0
            have kj : ∀ m, car m = j → (g m).1 ≠ none := by
              intro m hm' hmn
              have := (hw m hmn).1
              rw [hm', z] at this
              exact absurd this (by simp)
            rcases ho j kj with f | ⟨c, r, r', c1, c2, f, f'⟩
            · left
              have q := hs (xpos τ) (by simp [note, Part.vis])
              rw [e, e', ← f, z]
              simp [tab, q]
            · rw [z] at f
              have := count_ne cov c1 c2
              simp only [Part.tok.injEq] at f
              exact absurd f.1.symm this
          · simp [note, Part.vis, t0] at hk

omit [DecidableEq ι] in
theorem alike_follow {f : Mo × (ι → Vis T D) → Mo × (ι → Vis T D)} {car : N → ι}
    {U U' : N → Fin 2 → D} {s : ℕ} {w w' : World T D ι Mo} {g : Book N}
    (h : Alike car U U' s w w' g) : Alike car U U' s (follow f w) (follow f w') g := by
  have hsee := h.see
  obtain ⟨hm, hw, ho⟩ := h
  refine ⟨by simp only [follow, hsee], fun n hn => ?_, fun i hi => ?_⟩
  · obtain ⟨e, e'⟩ := hw n hn
    simp only [follow, e, e']
    constructor <;> cases (f _).2 (car n) <;> rfl
  · simp only [follow, ← hsee]
    rcases ho i hi with e | ⟨c, d, d', c1, c2, e, e'⟩
    · left; rw [e]
    · right
      refine ⟨c, d, d', c1, c2, ?_, ?_⟩
      · rw [e]; cases (f _).2 i <;> rfl
      · rw [e']; cases (f _).2 i <;> rfl

theorem book_grows (L : Law T D ι Mo) (car : N → ι) (w : World T D ι Mo) {t t' : ℕ} (h : t ≤ t')
    (n : N) (a : Fin 2) (e : (book L car w t n).1 = some a) : (book L car w t' n).1 = some a := by
  induction h with
  | refl => exact e
  | step _ ih =>
    rename_i m _
    simp only [book, keep]
    split_ifs
    · exact ih
    · rcases hg : book L car w m n with ⟨b, τ⟩
      rw [hg] at ih
      simp only at ih
      subst ih
      generalize (((step L)^[m] w).2 _).vis = z
      cases z <;> rfl

/-! ### Counting (copied from Protect.lean) -/
section Count
variable {q : ℕ} {H : Type*} [Fintype N] [DecidableEq N] [Fintype D] [DecidableEq D]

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
  h U _ fun n => by simp [Counter.mix]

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

/-- **(a) One digit per carrier.** For every record `U` there is a choice of one digit in each carrier
such that every record with the same chosen digits gives the same visible history at all covered times. -/
theorem one_digit (L : Law T D ι Mo) (mo : Mo) (rest : ι → Part T D) (car : N → ι)
    (hcar : Injective car) : ∃ a, OneDigit (q := 1) (history L mo rest car) a := by
  classical
  let asked : (N → Fin 2 → D) → N → Fin 2 := fun U n =>
    if h : ∃ a, ∃ t, Covered T t ∧ (book L car (start mo rest car U) t n).1 = some a then h.choose else 0
  have spec : ∀ U n t a, Covered T t → (book L car (start mo rest car U) t n).1 = some a →
      asked U n = a := by
    intro U n t a ct e
    have h : ∃ a, ∃ t, Covered T t ∧ (book L car (start mo rest car U) t n).1 = some a := ⟨a, t, ct, e⟩
    obtain ⟨t', -, e'⟩ := h.choose_spec
    simp only [asked, dif_pos h]
    have x := book_grows L car _ (le_max_left t t') n _ e
    have y := book_grows L car _ (le_max_right t t') n _ e'
    exact Option.some_injective _ (y.symm.trans x)
  refine ⟨asked, fun U U' hU => ?_⟩
  have key : ∀ t, Covered T t → Alike car U U' t ((step L)^[t] (start mo rest car U))
      ((step L)^[t] (start mo rest car U')) (book L car (start mo rest car U) t) ∧
      book L car (start mo rest car U') t = book L car (start mo rest car U) t := by
    intro t
    induction t with
    | zero =>
      refine fun _ => ⟨⟨rfl, fun n _ => ⟨hcar.extend_apply (fun n => Part.full (U n 0) (U n 1)) rest n,
        hcar.extend_apply (fun n => Part.full (U' n 0) (U' n 1)) rest n⟩,
        fun i hi => Or.inl ?_⟩, rfl⟩
      have c : ¬ ∃ n, car n = i := fun ⟨n, hn⟩ => hi n hn rfl
      simp only [iterate_zero, id, start]
      rw [extend_apply' _ _ _ c, extend_apply' _ _ _ c]
    | succ t ih =>
      intro cov
      obtain ⟨h1, h2⟩ := ih (cov.imp id (by omega))
      have := alike_contact (L := L) cov h1 fun n a e => by
        have := spec U n (t + 1) a cov e
        rw [← this]; exact hU n
      rw [iterate_succ_apply', iterate_succ_apply']
      refine ⟨alike_follow this, ?_⟩
      have sv := h1.see
      have s1 : ((step L)^[t] (start mo rest car U)).1 = ((step L)^[t] (start mo rest car U')).1 := h1.mo
      change keep L car _ (book L car _ t) = keep L car _ (book L car _ t)
      rw [h2]
      funext n
      simp only [keep, ← s1]
      split_ifs
      · rfl
      · exact congrArg _ (congrFun (congrArg Prod.snd sv) _).symm
  refine ⟨funext fun n => ?_, funext fun t => (key t t.2).1.see.symm⟩
  have same : ∀ a, (∃ t, Covered T t ∧ (book L car (start mo rest car U') t n).1 = some a) ↔
      ∃ t, Covered T t ∧ (book L car (start mo rest car U) t n).1 = some a := fun a =>
    exists_congr fun t => and_congr_right fun ct => by rw [(key t ct).2]
  simp only [asked, same]

/-- **(b) The limit.** Any law of the class (so: any pairing, waste may come back, anybody may be ahead,
insiders may see every place, flag, count and bare digit and act on them by any one-to-one rule), any
start of everything but the `n` carriers. Over the `d ^ (2n)` contents of the carriers there are at
most `d ^ n` visible histories: with the unlimited count (`T = 0`) for the WHOLE endless history, with
counts mod `T ≥ 1` for the history up to time `T`. So no rule names more than `d ^ n` records. -/
theorem limit [Fintype N] [Fintype D] [Nonempty D] (L : Law T D ι Mo) (mo : Mo) (rest : ι → Part T D)
    (car : N → ι) (hcar : Injective car) :
    (Set.range (history L mo rest car)).ncard ≤ Fintype.card D ^ Fintype.card N ∧
    (∀ G : _ → N → Fin 2 → D, {U | G (history L mo rest car U) = U}.ncard
      ≤ Fintype.card D ^ Fintype.card N) ∧
    Nat.card (N → Fin 2 → D) = Fintype.card D ^ (2 * Fintype.card N) := by
  classical
  obtain ⟨a, ha⟩ := one_digit L mo rest car hcar
  have named : ∀ G : _ → N → Fin 2 → D, {U | G (history L mo rest car U) = U}.ncard
      ≤ Fintype.card D ^ Fintype.card N := by
    intro G
    have := name_all ha G
    rwa [← Set.ncard_coe_finset, Finset.coe_filter_univ] at this
  refine ⟨?_, named, by simp [pow_mul]⟩
  -- choose one record for every history
  let G : _ → N → Fin 2 → D := fun h => if e : ∃ U, history L mo rest car U = h then e.choose
    else fun _ _ => Classical.arbitrary D
  have hG : ∀ U, history L mo rest car (G (history L mo rest car U)) = history L mo rest car U := by
    intro U
    have e : ∃ V, history L mo rest car V = history L mo rest car U := ⟨U, rfl⟩
    simp only [G, dif_pos e]; exact e.choose_spec
  refine le_trans ?_ (named G)
  refine le_trans (Set.ncard_le_ncard ?_ (Set.toFinite (history L mo rest car ''
    {U | G (history L mo rest car U) = U}))) (Set.ncard_image_le (Set.toFinite _))
  rintro _ ⟨U, rfl⟩
  exact ⟨G (history L mo rest car U), by simp only [Set.mem_ofPred_eq, hG], hG U⟩

/-! ## 3. Late questions are answered exactly -/

/-- Any state, any time, any `T`. Particle `i` is full with `(x, p)` and meets a bare particle with
digits `(y, r)`; in the next step it meets a token of count 0. Then it is bare and shows `p` if the
question `dec y r` says so, else `x`. So a fact, however it came about, chooses the digit. -/
theorem late_question (L : Law T D ι Mo) (w : World T D ι Mo) (i : ι) (x p y r d : D)
    (hi : w.2 i = .full x p) (h1 : L.partner w.1 i ≠ i) (hj : w.2 (L.partner w.1 i) = .bare y r)
    (h2 : L.partner (step L w).1 i ≠ i) (hk : (step L w).2 (L.partner (step L w).1 i) = .tok 0 d) :
    (contact L (step L w)).2 i = .bare (if L.dec y r then p else x) d := by
  have e : (step L w).2 i = if L.dec y r then .full p x else .full x p := by
    have c : (contact L w).2 i = if L.dec y r then .full p x else .full x p := by
      simp only [contact, if_neg h1, hi, hj, tab]
    change Part.write _ ((contact L w).2 i) = _
    rw [c]
    split_ifs <;> cases ((L.rule (see (contact L w))).2 i) <;> rfl
  change (if L.partner (step L w).1 i = i then _ else tab L.dec ((step L w).2 i) _) = _
  rw [if_neg h2, hk, e]
  split_ifs <;> simp [tab]

/-! ## 4. Control: a finite count protects for exactly `T` steps -/

/-- Three particles and a clock. At time 0 the carrier 0 meets the token 1; from then on the token
meets particle 2 in every step. The visible rule only lets the clock go on. -/
def rider (T : ℕ) (D : Type*) : Law T D (Fin 3) ℤ where
  dec _ _ := false
  partner m := if m = 0 then Equiv.swap 0 1 else Equiv.swap 1 2
  pair m i := by by_cases h : m = 0 <;> simp [h]
  rule := Equiv.prodCongr (Equiv.addRight 1) (Equiv.refl _)
  keeps _ _ := rfl

/-- carrier `(x, p)`, a fresh token, a full particle with known digits -/
def three (T : ℕ) (e x p : D) : World T D (Fin 3) ℤ := (0, ![.full x p, .tok 0 e, .full e e])

theorem write_vis (a : Part T D) : Part.write a.vis a = a := by cases a <;> rfl

theorem rider_step (m : ℤ) (f : Fin 3 → Part T D) :
    step (rider T D) (m, f) = (m + 1, (contact (rider T D) (m, f)).2) :=
  Prod.ext rfl (funext fun _ => write_vis _)

/-- Example, any `T` (also `T = 0`): after one step the carrier is bare and shows `x`, while `p` sits
hidden in the token. So one digit per carrier really comes out. -/
theorem example_split (e x p : D) :
    (step (rider T D) (three T e x p)).2 0 = .bare x e ∧
    (step (rider T D) (three T e x p)).2 1 = .tok 1 p := by
  rw [three, rider_step]
  constructor <;> simp [contact, rider, tab]

/-- **For EVERY `T ≥ 1`** the same start has both digits as plain facts at time `T + 1`: `x` on the
carrier, `p` on particle 2. So `limit` can't hold one step longer; and with `T = 1` (a token that is
always active) it fails at the first opportunity. -/
theorem control_finite_count (hT : 1 ≤ T) (e x p : D) :
    ((step (rider T D))^[T + 1] (three T e x p)).2 0 = .bare x e ∧
    ((step (rider T D))^[T + 1] (three T e x p)).2 2 = .bare e p := by
  have p0 : ∀ m : ℤ, m ≠ 0 → (rider T D).partner m 0 = 0 := fun m hm => by simp [rider, hm]; decide
  have p1 : ∀ m : ℤ, m ≠ 0 → (rider T D).partner m 1 = 2 := fun m hm => by simp [rider, hm]
  have p2 : ∀ m : ℤ, m ≠ 0 → (rider T D).partner m 2 = 1 := fun m hm => by simp [rider, hm]
  have q0 : (rider T D).partner 0 0 = 1 := by simp [rider]
  have q1 : (rider T D).partner 0 1 = 0 := by simp [rider]
  have q2 : (rider T D).partner 0 2 = 2 := by simp [rider]; decide
  have run : ∀ s : ℕ, 1 ≤ s → s ≤ T → (step (rider T D))^[s] (three T e x p)
      = ((s : ℤ), ![.bare x e, .tok (s : ZMod T) p, .full e e]) := by
    intro s h1
    induction s, h1 using Nat.le_induction with
    | base =>
      intro _
      rw [iterate_one, three, rider_step]
      refine Prod.ext (by simp) (funext fun i => ?_)
      fin_cases i <;> simp [contact, q0, q1, q2, tab]
    | succ s h1 ih =>
      intro h2
      rw [iterate_succ_apply', ih (by omega), rider_step]
      have s0 : (s : ℤ) ≠ 0 := by omega
      have c0 : (s : ZMod T) ≠ 0 := count_ne (Or.inr h2) h1 le_rfl
      refine Prod.ext (by simp) (funext fun i => ?_)
      fin_cases i <;> simp [contact, p0 _ s0, p1 _ s0, p2 _ s0, tab, c0]
  rw [iterate_succ_apply', run T hT le_rfl, rider_step]
  have s0 : (T : ℤ) ≠ 0 := by omega
  constructor <;> simp [contact, p0 _ s0, p2 _ s0, tab]

end Counter

#print axioms Counter.step_bijective
#print axioms Counter.one_digit
#print axioms Counter.limit
#print axioms Counter.late_question
#print axioms Counter.example_split
#print axioms Counter.control_finite_count
