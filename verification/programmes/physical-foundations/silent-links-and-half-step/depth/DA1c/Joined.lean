import Mathlib
set_option linter.unusedSectionVars false
/-! Late pairs in a one-to-one law whose answers read a bounded number of cells. -/
namespace Joined
open Finset
/-! ## Reading a content completely (contacts with known devices) -/
section Reading
variable {H I N : Type*}
/-- run a list of contacts; keep all notes -/
def run (f : I → H → H × N) : List I → H → H × List N
  | [], h => (h, [])
  | i :: l, h => ((run f l (f i h).1).1, (f i h).2 :: (run f l (f i h).1).2)

theorem run_inj (f : I → H → H × N) (hf : ∀ i, Function.Injective (f i)) (l : List I) : Function.Injective (run f l) := by
  induction l with
  | nil => intro a b h; simpa [run] using h
  | cons i l ih =>
    intro a b h
    simp only [run, Prod.mk.injEq, List.cons.injEq] at h
    exact hf i (Prod.ext (ih (Prod.ext h.1 h.2.2)) h.2.1)

/-- a plan: contacts, then go on according to the notes -/
inductive Plan (I N : Type*)
  | stop : Plan I N
  | go : List I → (List N → Plan I N) → Plan I N

def notes (f : I → H → H × N) : Plan I N → H → List (List N)
  | .stop, _ => []
  | .go l next, h => (run f l h).2 :: notes f (next (run f l h).2) (run f l h).1

/-- **Nothing lost, nothing dead: everything can be read.** If each contact (with known device) is one-to-one from the content
to (rest, note), and any two contents are told apart by SOME sequence of contacts, then ONE plan reads the content completely. -/
theorem read_all [DecidableEq H] (f : I → H → H × N) (hf : ∀ i, Function.Injective (f i))
    (apart : ∀ h h', h ≠ h' → ∃ l, (run f l h).2 ≠ (run f l h').2) :
    ∀ (c : ℕ) (C : Finset H), C.card ≤ c → ∃ p : Plan I N, Set.InjOn (notes f p) C := by
  classical
  intro c; induction c with
  | zero => intro C hC; refine ⟨.stop, ?_⟩; rw [card_eq_zero.1 (Nat.le_zero.1 hC)]; simp
  | succ c ih =>
    intro C hC
    by_cases h2 : ∃ h ∈ C, ∃ h' ∈ C, h ≠ h'
    · obtain ⟨h, hh, h', hh', hne⟩ := h2
      obtain ⟨l, hl⟩ := apart h h' hne
      let R : List N → Finset H := fun ν => (C.filter fun g => (run f l g).2 = ν).image fun g => (run f l g).1
      have small : ∀ ν, (R ν).card ≤ c := by
        intro ν
        have : (C.filter fun g => (run f l g).2 = ν) ⊂ C := by
          refine filter_ssubset.2 ?_
          by_cases e : (run f l h).2 = ν
          · exact ⟨h', hh', fun e' => hl (e.trans e'.symm)⟩
          · exact ⟨h, hh, e⟩
        have := card_lt_card this
        exact card_image_le.trans (by omega)
      choose p hp using fun ν => ih (R ν) (small ν)
      refine ⟨.go l p, ?_⟩
      intro g hg g' hg' e
      simp only [notes, List.cons.injEq] at e
      obtain ⟨e1, e2⟩ := e
      rw [← e1] at e2
      have := hp _ (mem_coe.2 (mem_image.2 ⟨g, mem_filter.2 ⟨hg, rfl⟩, rfl⟩))
        (mem_coe.2 (mem_image.2 ⟨g', mem_filter.2 ⟨hg', e1.symm⟩, rfl⟩)) e2
      exact run_inj f hf l (Prod.ext this e1)
    · push Not at h2
      exact ⟨.stop, fun g hg g' hg' _ => h2 g hg g' hg'⟩

end Reading

def sg (b : Bool) : ℝ := if b then -1 else 1
def CH (E : Bool → Bool → ℝ) : ℝ := E false false + E false true + E true false - E true true

/-- Everything that is only DATA. `Ω`: hidden start of one run, chances `p`. They depend neither on settings nor on the version
played: settings and versions are independent of hidden contents, and chances are steady. Version `v` (0 to `acts`): the first `v`
exchanges are made. `h`, `w`: B's half and all other cells one tick before B's ask, after A's ask with setting `x`.
`a`: A's answer when it was given; `rcd`: her record when the records meet. -/
structure World (Ω H I V N Far ι : Type*) [Fintype Ω] where
  p : Ω → ℝ
  acts : ℕ
  a : Bool → Ω → Bool
  rcd : ℕ → Bool → Bool → Ω → Bool
  h : ℕ → Bool → Ω → H
  w : ℕ → Bool → Ω → I → V
  b : Bool → H → (I → V) → Bool
  reads : Bool → H → (I → V) → Finset I
  known : I → V
  far0 : Far
  contact : ι → H × Far → (H × N) × Far

variable {Ω H I V N Far ι : Type*} [Fintype Ω] [Fintype H] [DecidableEq H] [DecidableEq I]
theorem point (q : ℝ) (hq : 0 ≤ q) (a0 a1 b00 b10 b01 b11 : Bool) :
    q * (sg a0 * sg b00) + q * (sg a0 * sg b10) + q * (sg a1 * sg b01) - q * (sg a1 * sg b11)
      - 2 * (q * (if xor b01 b11 then 1 else 0) - q * (if xor b00 b10 then 1 else 0)) ≤ q * 2 := by
  cases a0 <;> cases a1 <;> cases b00 <;> cases b10 <;> cases b01 <;> cases b11 <;> simp [sg] <;> linarith
namespace World
variable (W : World Ω H I V N Far ι)
/-- mean product of the two records in version v -/
def E (v : ℕ) (x y : Bool) : ℝ := ∑ o, W.p o * (sg (W.rcd v x y o) * sg (W.b y (W.h v x o) (W.w v x o)))
/-- the cells the answers look at while the known pattern is there -/
def cells : Finset I := univ.biUnion fun q : Bool × H => W.reads q.1 q.2 W.known
/-- a contact while the far cells hold their known contents: what is left in the half, and the note -/
def f (i : ι) (h : H) : H × N := (W.contact i (h, W.far0)).1

/-! ### The physical hypotheses, one by one -/
def Chances : Prop := (∀ o, 0 ≤ W.p o) ∧ ∑ o, W.p o = 1
/-- records are definite and last -/
def Lasting : Prop := ∀ v x y o, W.rcd v x y o = W.a x o
/-- an answer uses only the cells it reads, at most `k` -/
def Bounded (k : ℕ) : Prop := (∀ y h w w', (∀ i ∈ W.reads y h w, w i = w' i) → W.b y h w = W.b y h w') ∧ ∀ y h w, (W.reads y h w).card ≤ k
/-- after the last act the cells that matter hold known contents; waste, notes, plans stand elsewhere, with ANY contents -/
def Exchanged : Prop := ∀ x o, ∀ i ∈ W.cells, W.w W.acts x o i = W.known i
/-- no single exchange is seen by the group that holds both records -/
def ActsSilent : Prop := ∀ v < W.acts, ∀ x y, W.E v x y = W.E (v + 1) x y
/-- each contact is one-to-one -/
def OneToOne : Prop := ∀ i, Function.Injective (W.contact i)
/-- nobody at far cells with known contents sees that B has made a contact -/
def FarSilent : Prop := ∀ i h, (W.contact i (h, W.far0)).2 = W.far0
/-- no two contents of the half are dead to all chains of contacts -/
def NoDead : Prop := ∀ h h', h ≠ h' → ∃ l, (run W.f l h).2 ≠ (run W.f l h').2
/-- no yes/no digit `g` that B's group takes from the notes of a plan shows x -/
def NotesSilent : Prop := ∀ (P : Plan ι N) (g : List (List N) → Bool),
  ∑ o, W.p o * (if g (notes W.f P (W.h W.acts true o)) then 1 else 0) = ∑ o, W.p o * (if g (notes W.f P (W.h W.acts false o)) then 1 else 0)

theorem cells_card (k : ℕ) (hb : W.Bounded k) : W.cells.card ≤ 2 * Fintype.card H * k := by
  refine (card_biUnion_le_card_mul _ _ k fun q _ => hb.2 _ _ _).trans ?_
  simp

/-- with known contents on `cells` the answer depends on the half only -/
theorem only_half (k : ℕ) (hb : W.Bounded k) (y : Bool) (h : H) (w : I → V) (hw : ∀ i ∈ W.cells, w i = W.known i) :
    W.b y h w = W.b y h W.known :=
  (hb.1 y h W.known w fun i hi => (hw i (mem_biUnion.2 ⟨(y, h), mem_univ _, hi⟩)).symm).symm

theorem f_inj (h1 : W.OneToOne) (h2 : W.FarSilent) (i : ι) : Function.Injective (W.f i) := by
  intro h h' e
  have := h1 i (a₁ := (h, W.far0)) (a₂ := (h', W.far0)) (Prod.ext e ((h2 i h).trans (h2 i h').symm))
  exact (Prod.mk.inj this).1

/-- one plan reads the half; so the digit "would B's two answers differ?" is a digit of its notes -/
theorem digit_is_read (h1 : W.OneToOne) (h2 : W.FarSilent) (h3 : W.NoDead) :
    ∃ (P : Plan ι N) (g : List (List N) → Bool), ∀ h, g (notes W.f P h) = xor (W.b false h W.known) (W.b true h W.known) := by
  classical
  obtain ⟨P, hP⟩ := read_all W.f (W.f_inj h1 h2) h3 _ univ le_rfl
  refine ⟨P, fun ν => decide (∃ h, notes W.f P h = ν ∧ xor (W.b false h W.known) (W.b true h W.known) = true), fun h => ?_⟩
  cases hx : xor (W.b false h W.known) (W.b true h W.known)
  · refine decide_eq_false ?_
    rintro ⟨h', e, hx'⟩
    have : h' = h := hP (by simp) (by simp) e
    subst this; rw [hx] at hx'; exact absurd hx' (by simp)
  · exact decide_eq_true ⟨h, rfl, hx⟩

/-- **Bound with errors.** η: change of a correlation by one exchange. β: chance that some cell of `cells` isn't at its known
content after the last act. ε: change with x of the digit g of the notes ACTUALLY seen. γ: chance that these differ from the notes
of exactly known devices. Then S ≤ 2 + 4·acts·η + 8β + 2ε + 4γ. -/
theorem bound (hp : W.Chances) (hl : W.Lasting) (k : ℕ) (hb : W.Bounded k) (η β ε γ : ℝ)
    (hη : ∀ v < W.acts, ∀ x y, |W.E v x y - W.E (v + 1) x y| ≤ η)
    (hβ : ∀ x, ∑ o, W.p o * (open Classical in if ∀ i ∈ W.cells, W.w W.acts x o i = W.known i then 0 else 1) ≤ β)
    (P : Plan ι N) (g : List (List N) → Bool)
    (hg : ∀ h, g (notes W.f P h) = xor (W.b false h W.known) (W.b true h W.known))
    (seen : Bool → Ω → List (List N))
    (hγ : ∀ x, ∑ o, W.p o * (open Classical in if seen x o = notes W.f P (W.h W.acts x o) then 0 else 1) ≤ γ)
    (hε : (∑ o, W.p o * (if g (seen true o) then 1 else 0)) - ∑ o, W.p o * (if g (seen false o) then 1 else 0) ≤ ε) :
    CH (W.E 0) ≤ 2 + 4 * (W.acts * η) + 8 * β + 2 * ε + 4 * γ := by
  classical
  have chain : ∀ n ≤ W.acts, CH (W.E 0) ≤ CH (W.E n) + 4 * (n * η) := by
    intro n; induction n with
    | zero => simp
    | succ n ih =>
      intro hn
      have := ih (by omega)
      have a := abs_le.1 (hη n (by omega) false false); have b := abs_le.1 (hη n (by omega) false true)
      have c := abs_le.1 (hη n (by omega) true false); have d := abs_le.1 (hη n (by omega) true true)
      push_cast; unfold CH at this ⊢; linarith [a.2, b.2, c.2, d.1]
  have s1 := chain _ le_rfl
  let e : Bool → Bool → ℝ := fun x y => ∑ o, W.p o * (sg (W.a x o) * sg (W.b y (W.h W.acts x o) W.known))
  have sgabs : ∀ u, |sg u| = 1 := by intro u; cases u <;> simp [sg]
  have close : ∀ x y, |W.E W.acts x y - e x y| ≤ 2 * β := by
    intro x y
    refine le_trans ?_ (mul_le_mul_of_nonneg_left (hβ x) (by norm_num : (0:ℝ) ≤ 2))
    simp only [E, e]; rw [← sum_sub_distrib, mul_sum]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun o _ => ?_)
    rw [hl]
    by_cases hc : ∀ i ∈ W.cells, W.w W.acts x o i = W.known i
    · rw [W.only_half k hb y _ _ hc]; simp only [sub_self, abs_zero]
      exact mul_nonneg (by norm_num) (mul_nonneg (hp.1 o) (by split_ifs <;> norm_num))
    · rw [if_neg hc, ← mul_sub, ← mul_sub, abs_mul, abs_mul, sgabs, abs_of_nonneg (hp.1 o)]
      have : |sg (W.b y (W.h W.acts x o) (W.w W.acts x o)) - sg (W.b y (W.h W.acts x o) W.known)| ≤ 2 :=
        (abs_sub _ _).trans (by rw [sgabs, sgabs]; norm_num)
      nlinarith [hp.1 o]
  let c : H → Bool := fun h => xor (W.b false h W.known) (W.b true h W.known)
  let d : Bool → ℝ := fun x => ∑ o, W.p o * (if c (W.h W.acts x o) then 1 else 0)
  have one : CH e ≤ 2 + 2 * (d true - d false) := by
    have : CH e - 2 * (d true - d false) ≤ ∑ o, W.p o * 2 := by
      simp only [CH, e, d]
      rw [← sum_add_distrib, ← sum_add_distrib, ← sum_sub_distrib, ← sum_sub_distrib, mul_sum, ← sum_sub_distrib]
      refine sum_le_sum fun o _ => ?_
      have := hp.1 o
      exact point _ this _ _ _ _ _ _
    rw [← sum_mul, hp.2] at this; linarith
  have near : ∀ x, |d x - ∑ o, W.p o * (if g (seen x o) then 1 else 0)| ≤ γ := by
    intro x
    refine le_trans ?_ (hγ x)
    simp only [d]; rw [← sum_sub_distrib]
    refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun o _ => ?_)
    have pp := hp.1 o
    by_cases hs : seen x o = notes W.f P (W.h W.acts x o)
    · rw [hs, hg]; simp [c]
    · rw [if_neg hs, ← mul_sub, abs_mul, abs_of_nonneg pp]
      refine mul_le_mul_of_nonneg_left ?_ pp
      split_ifs <;> norm_num
  have n1 := abs_le.1 (near true); have n0 := abs_le.1 (near false)
  have c1 := abs_le.1 (close false false); have c2 := abs_le.1 (close false true)
  have c3 := abs_le.1 (close true false); have c4 := abs_le.1 (close true true)
  have s2 : CH (W.E W.acts) ≤ CH e + 8 * β := by unfold CH; linarith [c1.2, c2.2, c3.2, c4.1]
  linarith [n1.2, n0.1]

/-- **Somebody gets a message.** One-to-one law, bounded reading, exchange with known contents, contacts that leave nothing dead,
lasting records. If S > 2, then (1) one single exchange moves a correlation of the records by at least (S-2)/(8·acts), or
(2) a digit of B's notes moves with A's setting by at least (S-2)/4, or (3) a known far cell shows that B has made a contact. -/
theorem message (hp : W.Chances) (hl : W.Lasting) (k : ℕ) (hb : W.Bounded k) (hx : W.Exchanged) (h1 : W.OneToOne) (h3 : W.NoDead)
    (above : 2 < CH (W.E 0)) :
    (∃ v < W.acts, ∃ x y, (CH (W.E 0) - 2) / (8 * W.acts) ≤ |W.E v x y - W.E (v + 1) x y|) ∨
    (∃ (P : Plan ι N) (g : List (List N) → Bool), (CH (W.E 0) - 2) / 4 ≤
      (∑ o, W.p o * (if g (notes W.f P (W.h W.acts true o)) then 1 else 0))
        - ∑ o, W.p o * (if g (notes W.f P (W.h W.acts false o)) then 1 else 0)) ∨
    ∃ i h, (W.contact i (h, W.far0)).2 ≠ W.far0 := by
  classical
  by_contra hno
  simp only [not_or, not_exists, not_and, not_le, not_not] at hno
  obtain ⟨n1, n2, n3⟩ := hno
  obtain ⟨P, g, hg⟩ := W.digit_is_read h1 n3 h3
  have b := W.bound hp hl k hb ((CH (W.E 0) - 2) / (8 * W.acts)) 0 _ 0 (fun v hv x y => (n1 v hv x y).le)
    (fun x => by simp only [if_pos (hx x _)]; simp) P g hg (fun x o => notes W.f P (W.h W.acts x o)) (fun x => by simp) le_rfl
  have s := n2 P g
  have : 4 * ((W.acts:ℝ) * ((CH (W.E 0) - 2) / (8 * W.acts))) ≤ (CH (W.E 0) - 2) / 2 := by
    rcases Nat.eq_zero_or_pos W.acts with h0 | h0
    · rw [h0]; simp; linarith
    · have : (0:ℝ) < W.acts := by exact_mod_cast h0
      apply le_of_eq; field_simp; ring
  linarith

/-- all physical hypotheses and all silences together -/
structure Silent (k : ℕ) : Prop where
  chances : W.Chances
  lasting : W.Lasting
  bounded : W.Bounded k
  exchanged : W.Exchanged
  oneToOne : W.OneToOne
  noDead : W.NoDead
  actsSilent : W.ActsSilent
  farSilent : W.FarSilent
  notesSilent : W.NotesSilent

/-- **Main theorem.** No silent world of this class has S > 2 for late pairs. -/
theorem no_silent_link (k : ℕ) (s : W.Silent k) (above : 2 < CH (W.E 0)) : False := by
  rcases W.message s.chances s.lasting k s.bounded s.exchanged s.oneToOne s.noDead above with ⟨v, hv, x, y, h⟩ | ⟨P, g, h⟩ | ⟨i, h, hh⟩
  · rw [s.actsSilent v hv x y, sub_self, abs_zero] at h
    have : (0:ℝ) < W.acts := by exact_mod_cast (by omega : 0 < W.acts)
    exact absurd h (not_le.2 (div_pos (by linarith) (by linarith)))
  · rw [s.notesSilent P g, sub_self] at h; linarith
  · exact hh (s.farSilent i h)
end World

/-- Bounded writing makes records last: with 2k+1 copies and at most k cells changed, most copies are unchanged. -/
theorem copies {I : Type*} [DecidableEq I] (C D : Finset I) (k : ℕ) (hC : C.card = 2 * k + 1) (hD : D.card ≤ k) : k + 1 ≤ (C \ D).card := by
  have := le_card_sdiff D C; omega

/-! ## The class isn't empty (S = 2), and a world with S = 4 for each hypothesis that is dropped.
One shared even digit `o`. Every other listed property holds in each world. -/
namespace Worlds
open World
noncomputable section
theorem flip {H N ι : Type*} (f : ι → H → H × N) (h1 h0 : Bool → H)
    (e : ∀ P : Plan ι N, ∃ c, ∀ m, notes f P (h1 m) = notes f P (h0 (xor m c))) (P : Plan ι N) (g : List (List N) → Bool) :
    ∑ o : Bool, (1/2 : ℝ) * (if g (notes f P (h1 o)) then 1 else 0) = ∑ o : Bool, (1/2 : ℝ) * (if g (notes f P (h0 o)) then 1 else 0) := by
  obtain ⟨c, hc⟩ := e P
  simp only [Fintype.sum_bool, hc]; cases c <;> simp [add_comm]

/-- a half that holds the shared digit only; it can be read at any time -/
abbrev Plain := World Bool Bool ℕ Bool Bool Unit Unit
def look : Unit → Bool × Unit → (Bool × Bool) × Unit := fun _ q => ((q.1, q.1), ())
theorem look_dead (l : List Unit) (f : Unit → Bool → Bool × Bool) (hf : f = fun _ h => (h, h)) (h h' : Bool) (hn : h ≠ h') :
    (run f [()] h).2 ≠ (run f [()] h').2 := by subst hf; simpa [run] using hn

/-- satisfiable: x lies in the cell the answers look at, is exchanged with a known 0; waste and version note stand elsewhere -/
def fair : Plain where
  p _ := 1/2
  acts := 1
  a _ o := o
  rcd _ _ _ o := o
  h _ _ o := o
  w v x _ i := if i = v then x else if i = 5 then decide (v = 1) else false
  b _ h _ := h
  reads _ _ _ := {0}
  known _ := false
  far0 := ()
  contact := look
theorem fair_ok : fair.Silent 1 ∧ CH (fair.E 0) = 2 := by
  refine ⟨⟨⟨fun _ => by norm_num [fair], by norm_num [fair]⟩, fun _ _ _ _ => rfl, ⟨fun _ _ _ _ _ => rfl, fun _ _ _ => by simp [fair]⟩, ?_,
    fun _ a b h => Prod.ext (by simpa [fair, look] using h) rfl, fun h h' hn => ⟨[()], look_dead [] _ rfl h h' hn⟩, fun _ _ _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl⟩, ?_⟩
  · intro x o i hi; simp [World.cells, fair] at hi; subst hi; simp [fair]
  · simp [CH, E, fair, sg]; norm_num

/-- P: the link finds x wherever it has gone (reads without bound) -/
def past : Plain := { fair with
  w := fun v x _ i => decide (i = v) && x
  b := fun y h w => xor h (y && @decide (∃ i, w i = true) (Classical.dec _)) }
theorem past_ok : past.Chances ∧ past.Lasting ∧ past.Exchanged ∧ past.OneToOne ∧ past.NoDead ∧ past.ActsSilent ∧ past.FarSilent
    ∧ past.NotesSilent ∧ CH (past.E 0) = 4 := by
  refine ⟨⟨fun _ => by norm_num [past, fair], by norm_num [past, fair]⟩, fun _ _ _ _ => rfl, ?_,
    fun _ a b h => Prod.ext (by simpa [past, fair, look] using h) rfl, fun h h' hn => ⟨[()], look_dead [] _ rfl h h' hn⟩, ?_, fun _ _ => rfl, fun _ _ => rfl, ?_⟩
  · intro x o i hi; simp [World.cells, past, fair] at hi; subst hi; simp [past, fair]
  · intro v _ x y; cases x <;> cases y <;> simp [E, past, fair, sg]
  · simp [CH, E, past, fair, sg]; norm_num
/-- no choice of finite reading sets describes it -/
theorem past_unbounded (R : Bool → Bool → (ℕ → Bool) → Finset ℕ) :
    ¬ ∀ y h w w', (∀ i ∈ R y h w, w i = w' i) → past.b y h w = past.b y h w' := by
  intro hR
  obtain ⟨j, hj⟩ := Infinite.exists_notMem_finset (R true false fun _ => false)
  have := hR true false (fun _ => false) (fun i => decide (i = j)) (fun i hi => by
    have : i ≠ j := fun e => hj (e ▸ hi)
    simp [this])
  simp [past] at this

/-- nobody can exchange the cell that holds x (teams too small, no room, or no device) -/
def stuck : Plain := { fair with acts := 0, w := fun _ x _ _ => x, b := fun y h w => xor h (y && w 0) }
theorem stuck_ok : stuck.Chances ∧ stuck.Lasting ∧ stuck.Bounded 1 ∧ stuck.OneToOne ∧ stuck.NoDead ∧ stuck.ActsSilent ∧ stuck.FarSilent
    ∧ stuck.NotesSilent ∧ CH (stuck.E 0) = 4 := by
  refine ⟨⟨fun _ => by norm_num [stuck, fair], by norm_num [stuck, fair]⟩, fun _ _ _ _ => rfl, ⟨?_, fun _ _ _ => by simp [stuck, fair]⟩,
    fun _ a b h => Prod.ext (by simpa [stuck, fair, look] using h) rfl, fun h h' hn => ⟨[()], look_dead [] _ rfl h h' hn⟩,
    fun v hv => absurd hv (by simp [stuck]), fun _ _ => rfl, fun _ _ => rfl, ?_⟩
  · intro y h w w' hw; simp [stuck, fair] at hw ⊢; rw [hw]
  · simp [CH, E, stuck, fair, sg]; norm_num

/-- the exchange works, S falls to 2: the act is a message, or (one dimension) no one beyond its news can see it -/
def seen : Plain := { fair with b := fun y h w => xor h (y && w 0) }
theorem seen_ok : seen.Chances ∧ seen.Lasting ∧ seen.Bounded 1 ∧ seen.Exchanged ∧ seen.OneToOne ∧ seen.NoDead ∧ seen.FarSilent
    ∧ seen.NotesSilent ∧ CH (seen.E 0) = 4 ∧ CH (seen.E 1) = 2 := by
  refine ⟨⟨fun _ => by norm_num [seen, fair], by norm_num [seen, fair]⟩, fun _ _ _ _ => rfl, ⟨?_, fun _ _ _ => by simp [seen, fair]⟩, ?_,
    fun _ a b h => Prod.ext (by simpa [seen, fair, look] using h) rfl, fun h h' hn => ⟨[()], look_dead [] _ rfl h h' hn⟩, fun _ _ => rfl, fun _ _ => rfl, ?_, ?_⟩
  · intro y h w w' hw; simp [seen, fair] at hw ⊢; rw [hw]
  · intro x o i hi; simp [World.cells, seen, fair] at hi; subst hi; simp [seen, fair]
  · simp [CH, E, seen, fair, sg]; norm_num
  · simp [CH, E, seen, fair, sg]; norm_num

/-- R: B's ask rewrites A's records -/
def rewritten : Plain := { fair with rcd := fun _ x y o => xor o (x && y) }
theorem rewritten_ok : rewritten.Chances ∧ rewritten.Bounded 1 ∧ rewritten.Exchanged ∧ rewritten.OneToOne ∧ rewritten.NoDead
    ∧ rewritten.ActsSilent ∧ rewritten.FarSilent ∧ rewritten.NotesSilent ∧ CH (rewritten.E 0) = 4 := by
  refine ⟨⟨fun _ => by norm_num [rewritten, fair], by norm_num [rewritten, fair]⟩, ⟨fun _ _ _ _ _ => rfl, fun _ _ _ => by simp [rewritten, fair]⟩, ?_,
    fun _ a b h => Prod.ext (by simpa [rewritten, fair, look] using h) rfl, fun h h' hn => ⟨[()], look_dead [] _ rfl h h' hn⟩, fun _ _ _ _ => rfl, fun _ _ => rfl, fun _ _ => rfl, ?_⟩
  · intro x o i hi; simp [World.cells, rewritten, fair] at hi; subst hi; simp [rewritten, fair]
  · simp [CH, E, rewritten, fair, sg]; norm_num

/-- a half with contents of type `H` and contacts `c`; `live m x` is its content after A's question -/
def half {H N Far ι : Type*} (live : Bool → Bool → H) (ans : Bool → H → Bool) (far : Far) (c : ι → H × Far → (H × N) × Far) :
    World Bool H ℕ Bool N Far ι where
  p _ := 1/2
  acts := 0
  a _ o := o
  rcd _ _ _ o := o
  h _ x o := live o x
  w _ _ _ _ := false
  b y h _ := ans y h
  reads _ _ _ := ∅
  known _ := false
  far0 := far
  contact := c
theorem half_ok {H N Far ι : Type*} [Fintype H] [DecidableEq H] (live : Bool → Bool → H) (ans : Bool → H → Bool) (far : Far)
    (c : ι → H × Far → (H × N) × Far) (ha : ∀ m x y, ans y (live m x) = xor m (x && y)) :
    (half live ans far c).Chances ∧ (half live ans far c).Lasting ∧ (half live ans far c).Bounded 0 ∧ (half live ans far c).Exchanged
    ∧ (half live ans far c).ActsSilent ∧ CH ((half live ans far c).E 0) = 4 := by
  refine ⟨⟨fun _ => by norm_num [half], by norm_num [half]⟩, fun _ _ _ _ => rfl, ⟨fun _ _ _ _ _ => rfl, fun _ _ _ => by simp [half]⟩,
    fun x o i hi => rfl, fun v hv => absurd hv (by simp [half]), ?_⟩
  simp [CH, E, half, ha, sg]; norm_num

/-- loss (M1, world A): the question y shows m + x*y and destroys the rest -/
def lossC : Bool → Option (Bool × Bool) × Unit → (Option (Bool × Bool) × Option Bool) × Unit
  | y, (some (m, x), _) => ((none, some (xor m (x && y))), ())
  | _, (none, _) => ((none, none), ())
def ansO (y : Bool) : Option (Bool × Bool) → Bool | some (m, x) => xor m (x && y) | none => false
def loss := half (fun m x => some (m, x)) ansO () lossC
theorem loss_ok : loss.NoDead ∧ loss.FarSilent ∧ loss.NotesSilent ∧ CH (loss.E 0) = 4 := by
  refine ⟨?_, fun _ _ => rfl, ?_, (half_ok _ _ _ _ fun m x y => rfl).2.2.2.2.2⟩
  · have : ∀ h h' : Option (Bool × Bool), h ≠ h' → (run loss.f [false] h).2 ≠ (run loss.f [false] h').2 ∨ (run loss.f [true] h).2 ≠ (run loss.f [true] h').2 := by
      intro h h'; rcases h with _ | ⟨m, x⟩ <;> rcases h' with _ | ⟨m', x'⟩ <;> try cases m <;> try cases x <;> try cases m' <;> try cases x'
      all_goals simp [run, World.f, loss, half, lossC]
    intro h h' hn; rcases this h h' hn with a | a
    · exact ⟨_, a⟩
    · exact ⟨_, a⟩
  · intro P g
    refine flip loss.f (fun o => some (o, true)) (fun o => some (o, false)) (fun P => ?_) P g
    induction P with
    | stop => exact ⟨false, fun _ => rfl⟩
    | go l next ih =>
      cases l with
      | nil => obtain ⟨c, hc⟩ := ih []; exact ⟨c, fun m => by simp [notes, run, hc]⟩
      | cons i l => exact ⟨i, fun m => by simp [notes, run, World.f, loss, half, lossC]⟩

/-- dead rest (W6's marked dust): one-to-one, but the digit kept by the spent half has no effect on anything -/
def deadC : Bool → ((Bool × Bool) ⊕ Bool) × Unit → (((Bool × Bool) ⊕ Bool) × Option Bool) × Unit
  | y, (.inl (m, x), _) => ((.inr (if y then m else x), some (xor m (x && y))), ())
  | _, (.inr d, _) => ((.inr d, none), ())
def ansS (y : Bool) : (Bool × Bool) ⊕ Bool → Bool | .inl (m, x) => xor m (x && y) | .inr _ => false
def dead := half (fun m x => .inl (m, x)) ansS () deadC
theorem dead_run (l : List Bool) (d d' : Bool) : (run dead.f l (.inr d)).2 = (run dead.f l (.inr d')).2 ∧ (run dead.f l (.inr d)).1 = .inr d := by
  induction l with
  | nil => exact ⟨rfl, rfl⟩
  | cons i l ih => simp [run, World.f, dead, half, deadC] at ih ⊢; exact ih
theorem dead_notes (P : Plan Bool (Option Bool)) : ∀ d d', notes dead.f P (.inr d) = notes dead.f P (.inr d') := by
  induction P with
  | stop => intro _ _; rfl
  | go l next ih => intro d d'; simp only [notes]; rw [(dead_run l d d').1, (dead_run l d d').2, (dead_run l d' d).2, ih _ d d']
theorem dead_ok : dead.OneToOne ∧ dead.FarSilent ∧ dead.NotesSilent ∧ CH (dead.E 0) = 4 := by
  refine ⟨?_, fun _ _ => rfl, ?_, (half_ok _ _ _ _ fun m x y => rfl).2.2.2.2.2⟩
  · have : ∀ i (q q' : ((Bool × Bool) ⊕ Bool) × Unit), deadC i q = deadC i q' → q = q' := by decide
    exact fun i q q' h => this i q q' h
  · intro P g
    refine flip dead.f (fun o => .inl (o, true)) (fun o => .inl (o, false)) (fun P => ?_) P g
    induction P with
    | stop => exact ⟨false, fun _ => rfl⟩
    | go l next ih =>
      cases l with
      | nil => obtain ⟨c, hc⟩ := ih []; exact ⟨c, fun m => by simp [notes, run, hc]⟩
      | cons i l =>
        refine ⟨i, fun m => ?_⟩
        have e : ∀ x, dead.f i (.inl (m, x)) = (.inr (if i then m else x), some (xor m (x && i))) := fun x => rfl
        have e' : dead.f i (.inl (xor m i, false)) = (.inr (if i then xor m i else false), some (xor (xor m i) (false && i))) := rfl
        simp only [notes, run, e, e']
        rw [(dead_run l (if i then m else true) (if i then xor m i else false)).1, (dead_run l _ true).2, (dead_run l _ true).2]
        simp only [Bool.true_and, Bool.false_and, Bool.xor_false]
        rw [dead_notes _ (if i then m else true) (if i then xor m i else false)]

/-- C: one-to-one, nothing dead; the rest goes to a cell e near A. A known e shows A that B has asked -/
def maskC : Option Bool → ((Bool × Bool) ⊕ Bool) × Bool → (((Bool × Bool) ⊕ Bool) × Option Bool) × Bool
  | some y, (.inl (m, x), e) => ((.inr e, some (xor m (x && y))), xor e (if y then m else x))
  | some _, (.inr d, e) => ((.inr d, none), e)
  | none, (.inl q, e) => ((.inl q, none), e)
  | none, (.inr d, e) => ((.inr d, some d), e)
def mask := half (fun m x => .inl (m, x)) ansS false maskC
theorem mask_ok : mask.OneToOne ∧ mask.NoDead ∧ mask.NotesSilent ∧ ¬ mask.FarSilent ∧ CH (mask.E 0) = 4 := by
  refine ⟨?_, ?_, ?_, ?_, (half_ok _ _ _ _ fun m x y => rfl).2.2.2.2.2⟩
  · have : ∀ i (q q' : ((Bool × Bool) ⊕ Bool) × Bool), maskC i q = maskC i q' → q = q' := by decide
    exact fun i q q' h => this i q q' h
  · have : ∀ h h' : (Bool × Bool) ⊕ Bool, h ≠ h' → ∃ l ∈ [[none], [some false], [some true]],
        (run (fun i h => (maskC i (h, false)).1) l h).2 ≠ (run (fun i h => (maskC i (h, false)).1) l h').2 := by decide
    intro h h' hn; obtain ⟨l, _, hl⟩ := this h h' hn; exact ⟨l, hl⟩
  · intro P g
    refine flip mask.f (fun o => .inl (o, true)) (fun o => .inl (o, false)) (fun P => ?_) P g
    have hr : ∀ l : List (Option Bool), ∃ c, ∀ m, (run mask.f l (.inl (m, true))).2 = (run mask.f l (.inl (xor m c, false))).2 ∧
        ((run mask.f l (.inl (m, true))).1 = (run mask.f l (.inl (xor m c, false))).1 ∨
          ∀ m x, (run mask.f l (.inl (m, x))).1 = .inl (m, x) ∧ (run mask.f l (.inl (m, x))).2 = l.map fun _ => none) := by
      intro l; induction l with
      | nil => exact ⟨false, fun m => ⟨rfl, .inr fun _ _ => ⟨rfl, rfl⟩⟩⟩
      | cons i l ih =>
        cases i with
        | none =>
          obtain ⟨c, hc⟩ := ih
          have e : ∀ q, mask.f none (.inl q) = (.inl q, none) := fun q => rfl
          refine ⟨c, fun m => ⟨by simp only [run, e]; rw [(hc m).1], ?_⟩⟩
          rcases (hc m).2 with h | h
          · left; simpa only [run, e] using h
          · right; intro m x; simp only [run, e, h m x, List.map_cons]; exact ⟨trivial, trivial⟩
        | some y =>
          have e : ∀ m x, mask.f (some y) (.inl (m, x)) = (.inr false, some (xor m (x && y))) := fun m x => rfl
          refine ⟨y, fun m => ?_⟩
          simp only [run, e]; simp
    induction P with
    | stop => exact ⟨false, fun _ => rfl⟩
    | go l next ih =>
      obtain ⟨c, hc⟩ := hr l
      by_cases hl : ∀ m x, (run mask.f l (.inl (m, x))).1 = .inl (m, x) ∧ (run mask.f l (.inl (m, x))).2 = l.map fun _ => none
      · obtain ⟨c', hc'⟩ := ih (l.map fun _ => none)
        exact ⟨c', fun m => by simp only [notes, (hl _ _).1, (hl _ _).2, hc']⟩
      · refine ⟨c, fun m => ?_⟩
        have := (hc m).2.resolve_right hl
        simp only [notes, (hc m).1, this]
  · intro h; exact absurd (h (some false) (.inl (false, true))) (by simp [mask, half, maskC])

/-- x is openly readable in B's half: a message to B -/
def openC : Unit → (Bool × Bool) × Unit → ((Bool × Bool) × (Bool × Bool)) × Unit := fun _ q => ((q.1, q.1), ())
def told := half (fun m x => (m, x)) (fun y h => xor h.1 (h.2 && y)) () openC
theorem told_ok : told.OneToOne ∧ told.NoDead ∧ told.FarSilent ∧ CH (told.E 0) = 4 := by
  refine ⟨fun _ a b h => ?_, fun h h' hn => ⟨[()], ?_⟩, fun _ _ => rfl, (half_ok _ _ _ _ fun m x y => rfl).2.2.2.2.2⟩
  · simpa [told, half, openC, Prod.ext_iff] using h
  · simpa [run, World.f, told, half, openC] using hn
end
/-- C with a FAIR cell e nobody knows. What B holds after his ask (note, rest) has the same counts for x = 0, 1; what A finds in e,
given her m and x, is even whether or not B has asked. Nothing is lost or dead, and S = 4: this world lives on "no known device". -/
theorem fair_cell : (∀ y : Bool, ∀ v : ((Bool × Bool) ⊕ Bool) × Option Bool,
      (Finset.univ.filter fun q : Bool × Bool => (maskC (some y) (.inl (q.1, true), q.2)).1 = v).card
        = (Finset.univ.filter fun q : Bool × Bool => (maskC (some y) (.inl (q.1, false), q.2)).1 = v).card) ∧
    ∀ y m x v : Bool, (Finset.univ.filter fun e : Bool => (maskC (some y) (.inl (m, x), e)).2 = v).card = 1 := by decide
end Worlds
end Joined
#print axioms Joined.World.bound
#print axioms Joined.World.message
#print axioms Joined.World.no_silent_link
#print axioms Joined.World.cells_card
#print axioms Joined.copies
#print axioms Joined.Worlds.fair_ok
#print axioms Joined.Worlds.past_ok
#print axioms Joined.Worlds.past_unbounded
#print axioms Joined.Worlds.stuck_ok
#print axioms Joined.Worlds.seen_ok
#print axioms Joined.Worlds.rewritten_ok
#print axioms Joined.Worlds.half_ok
#print axioms Joined.Worlds.loss_ok
#print axioms Joined.Worlds.dead_ok
#print axioms Joined.Worlds.mask_ok
#print axioms Joined.Worlds.told_ok
#print axioms Joined.Worlds.fair_cell
