import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Order.SymmDiff
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Logic.Function.Iterate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-! # Rule Q (W1): one step = make/break bonds (T), then move (M)

`ι` particles, `κ` directions (one for a line, two for the plane), `β` the possible bonds: slot `b`
would join `src b` to `dst b` (different particles) with rest offset `off b`.  All three finite.
Places, momenta, heat are whole numbers, all masses 1.  `W` (= `w²`) is what a bond is worth in `2E`.
`cand e e'` says whether a slot with stretch `e` now and `e'` one step later may change; ANY
condition is allowed.  Rule Q: exactly one of `e, e'` lies in the box; Q': another condition. -/
set_option linter.unusedSectionVars false
namespace RuleQ
open Finset

structure Slots (ι κ β : Type*) where
  (src dst : β → ι)
  off : β → κ → ℤ
  apart : ∀ b, src b ≠ dst b
  cand : (κ → ℤ) → (κ → ℤ) → Prop
  W : ℤ

variable {ι κ β : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ] [Fintype β] [DecidableEq β]

/-- slot `b` has particle `i` at one end -/
def Slots.Touch (G : Slots ι κ β) (b : β) (i : ι) : Prop := G.src b = i ∨ G.dst b = i

instance (G : Slots ι κ β) (i : ι) : DecidablePred fun b => G.Touch b i :=
  fun _ => inferInstanceAs (Decidable (_ ∨ _))

/-- number of bonds in `B` at particle `i` -/
def deg (G : Slots ι κ β) (B : Finset β) (i : ι) : ℕ := (B.filter fun b => G.Touch b i).card

/-- A state: places, momenta, heat `≥ 0`, the set `B` of bonds; nobody has more than two bonds. -/
@[ext] structure State (G : Slots ι κ β) where
  (x p : ι → κ → ℤ)
  h : ι → ℕ
  B : Finset β
  two : ∀ i, deg G B i ≤ 2

variable {G : Slots ι κ β}

def stretch (G : Slots ι κ β) (y : ι → κ → ℤ) (b : β) (c : κ) : ℤ :=
  y (G.dst b) c - y (G.src b) c - G.off b c

/-- `V = e·e⁺ - W`, for every slot, bonded or not -/
def V (s : State G) (b : β) : ℤ := ∑ c, stretch G s.x b c * stretch G (s.x + s.p) b c - G.W

def momentum (s : State G) (c : κ) : ℤ := ∑ i, s.p i c

/-- `2E = Σ p² + Σ_bonds V + Σ heat` -/
def twoE (s : State G) : ℤ := ∑ i, ∑ c, s.p i c ^ 2 + ∑ b ∈ s.B, V s b + ∑ i, (s.h i : ℤ)

/-! ## T: make and break -/

def Cand (s : State G) (b : β) : Prop := G.cand (stretch G s.x b) (stretch G (s.x + s.p) b)

/-- Slot `b` changes in this step: it is a candidate; no other candidate touches one of its two
particles; and the heat of its owner `src b` can pay (breaking: `h + V ≥ 0`; making: both have fewer
than two bonds and `h - V ≥ 0`). -/
def Flips (s : State G) (b : β) : Prop :=
  Cand s b ∧ (∀ b', b' ≠ b → Cand s b' → ∀ i, G.Touch b i → ¬ G.Touch b' i) ∧
    if b ∈ s.B then 0 ≤ (s.h (G.src b) : ℤ) + V s b
    else deg G s.B (G.src b) < 2 ∧ deg G s.B (G.dst b) < 2 ∧ 0 ≤ (s.h (G.src b) : ℤ) - V s b

/-- heat that slot `b` gives to its owner when it changes -/
def gain (s : State G) (b : β) : ℤ := if b ∈ s.B then V s b else - V s b

def newHeat (s : State G) (F : Finset β) (i : ι) : ℤ :=
  s.h i + ∑ b ∈ F, if G.src b = i then gain s b else 0

/-- Two different changing slots do not share a particle. -/
theorem flips_apart {s : State G} {b b' : β} (hb : Flips s b) (hb' : Flips s b') {i : ι}
    (h : G.Touch b i) (h' : G.Touch b' i) : b' = b := by
  by_contra hne; exact hb.2.1 b' hne hb'.1 i h h'

theorem newHeat_src {s : State G} {F : Finset β} (hF : ∀ b ∈ F, Flips s b) {b : β} (hb : b ∈ F) :
    newHeat s F (G.src b) = s.h (G.src b) + gain s b := by
  unfold newHeat
  rw [Finset.sum_eq_single b, if_pos rfl]
  · intro b' hb' hne
    exact if_neg fun h => hne (flips_apart (hF b hb) (hF b' hb') (Or.inl rfl) (Or.inl h))
  · exact fun h => absurd hb h

theorem newHeat_nonneg (s : State G) (F : Finset β) (hF : ∀ b ∈ F, Flips s b) (i : ι) :
    0 ≤ newHeat s F i := by
  by_cases h : ∃ b ∈ F, G.src b = i
  · obtain ⟨b, hb, rfl⟩ := h
    rw [newHeat_src hF hb]
    have := (hF b hb).2.2
    unfold gain
    split_ifs at this ⊢
    · exact this
    · linarith [this.2.2]
  · push Not at h
    unfold newHeat
    rw [Finset.sum_eq_zero fun b hb => if_neg (h b hb)]; simp

/-- at a particle of a changing slot `b`, the other bonds stay as they are -/
theorem mem_new {s : State G} {F : Finset β} (hF : ∀ b ∈ F, Flips s b) {b b' : β} (hb : Flips s b)
    {i : ι} (h : G.Touch b i) (h' : G.Touch b' i) (hne : b' ≠ b) :
    b' ∈ symmDiff s.B F ↔ b' ∈ s.B := by
  have : b' ∉ F := fun hF' => hne (flips_apart hb (hF b' hF') h h')
  simp [Finset.mem_symmDiff, this]

theorem two_new (s : State G) (F : Finset β) (hF : ∀ b ∈ F, Flips s b) (i : ι) :
    deg G (symmDiff s.B F) i ≤ 2 := by
  by_cases h : ∃ b ∈ F, G.Touch b i
  · obtain ⟨b, hb, hi⟩ := h
    have hfb := hF b hb
    by_cases hB : b ∈ s.B
    · refine le_trans (Finset.card_le_card fun b' hb' => ?_) (s.two i)
      rw [Finset.mem_filter] at hb' ⊢
      refine ⟨?_, hb'.2⟩
      by_cases hne : b' = b
      · exact hne ▸ hB
      · exact (mem_new hF hfb hi hb'.2 hne).1 hb'.1
    · have hlt : deg G s.B i < 2 := by
        have := hfb.2.2; rw [if_neg hB] at this
        rcases hi with rfl | rfl
        · exact this.1
        · exact this.2.1
      have hsub : (symmDiff s.B F).filter (fun b' => G.Touch b' i)
          ⊆ insert b (s.B.filter fun b' => G.Touch b' i) := fun b' hb' => by
        rw [Finset.mem_filter] at hb'
        by_cases hne : b' = b
        · exact Finset.mem_insert.2 (Or.inl hne)
        · exact Finset.mem_insert_of_mem
            (Finset.mem_filter.2 ⟨(mem_new hF hfb hi hb'.2 hne).1 hb'.1, hb'.2⟩)
      have h1 := Finset.card_le_card hsub
      have h2 := Finset.card_insert_le b (s.B.filter fun b' => G.Touch b' i)
      unfold deg at hlt ⊢; omega
  · push Not at h
    refine le_trans (Finset.card_le_card fun b' hb' => ?_) (s.two i)
    rw [Finset.mem_filter] at hb' ⊢
    have : b' ∉ F := fun hF' => h b' hF' hb'.2
    exact ⟨by simpa [Finset.mem_symmDiff, this] using hb'.1, hb'.2⟩

/-- carry out the changes `F` (some of those that are due) -/
def change (s : State G) (F : Finset β) (hF : ∀ b ∈ F, Flips s b) : State G where
  x := s.x
  p := s.p
  h i := (newHeat s F i).toNat
  B := symmDiff s.B F
  two := two_new s F hF

theorem change_heat (s : State G) (F : Finset β) (hF : ∀ b ∈ F, Flips s b) (i : ι) :
    ((change s F hF).h i : ℤ) = newHeat s F i := Int.toNat_of_nonneg (newHeat_nonneg s F hF i)

open Classical in
/-- all changes that are due -/
noncomputable def due (s : State G) : Finset β := univ.filter (Flips s)

theorem mem_due {s : State G} {b : β} : b ∈ due s ↔ Flips s b := by classical simp [due]

/-- **The make/break step T.** -/
noncomputable def T (s : State G) : State G := change s (due s) fun _ => mem_due.1

theorem change_energy (s : State G) (F : Finset β) (hF : ∀ b ∈ F, Flips s b) :
    twoE (change s F hF) = twoE s := by
  have h1 : ∑ i, ((change s F hF).h i : ℤ) = ∑ i, (s.h i : ℤ) + ∑ b ∈ F, gain s b := by
    simp only [change_heat, newHeat, Finset.sum_add_distrib]
    rw [Finset.sum_comm]
    simp
  have h2 : ∑ b ∈ symmDiff s.B F, V s b + ∑ b ∈ F, gain s b = ∑ b ∈ s.B, V s b := by
    have e1 : ∀ (S : Finset β) (f : β → ℤ), ∑ b ∈ S, f b = ∑ b, if b ∈ S then f b else 0 :=
      fun S f => by simp
    rw [e1, e1 F, e1 s.B, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun b _ => ?_
    by_cases h3 : b ∈ s.B <;> by_cases h4 : b ∈ F <;> simp [Finset.mem_symmDiff, gain, h3, h4]
  unfold twoE
  rw [h1]
  change ∑ i, ∑ c, s.p i c ^ 2 + ∑ b ∈ symmDiff s.B F, V s b + _ = _
  linarith

/-- **T keeps `2E` and every momentum component.** -/
theorem T_energy (s : State G) : twoE (T s) = twoE s := change_energy s _ _
theorem T_momentum (s : State G) (c : κ) : momentum (T s) c = momentum s c := rfl

/-- the same slots are due after T as before -/
theorem T_flips (s : State G) (b : β) : Flips (T s) b ↔ Flips s b := by
  have hF : ∀ b ∈ due s, Flips s b := fun _ => mem_due.1
  have hV : V (T s) b = V s b := rfl
  constructor
  · intro h
    by_contra hn
    have hc : Cand s b := h.1
    have hbl : ∀ b', b' ≠ b → Cand s b' → ∀ i, G.Touch b i → ¬ G.Touch b' i := h.2.1
    have hnot : ∀ i, G.Touch b i → ∀ b' ∈ due s, ¬ G.Touch b' i := fun i hi b' hb' ht =>
      hbl b' (fun e => hn (e ▸ hF b' hb')) (hF b' hb').1 i hi ht
    have hb : b ∉ due s := fun hb => hn (hF b hb)
    have hB : b ∈ (T s).B ↔ b ∈ s.B := by simp [T, change, Finset.mem_symmDiff, hb]
    have hh : ((T s).h (G.src b) : ℤ) = s.h (G.src b) := by
      rw [T, change_heat, newHeat, Finset.sum_eq_zero fun b' hb' =>
        if_neg fun e => hnot _ (Or.inl rfl) b' hb' (Or.inl e), add_zero]
    have hd : ∀ i, G.Touch b i → deg G (T s).B i = deg G s.B i := fun i hi => by
      unfold deg; congr 1; ext b'
      simp only [Finset.mem_filter]
      refine and_congr_left fun ht => ?_
      have : b' ∉ due s := fun hb' => hnot i hi b' hb' ht
      simp [T, change, Finset.mem_symmDiff, this]
    have h3 := h.2.2
    rw [hh, hV, hd _ (Or.inl rfl), hd _ (Or.inr rfl)] at h3
    exact hn ⟨hc, hbl, by simpa only [hB] using h3⟩
  · intro h
    have hb : b ∈ due s := mem_due.2 h
    have hh : ((T s).h (G.src b) : ℤ) = s.h (G.src b) + gain s b := by
      rw [T, change_heat, newHeat_src hF hb]
    refine ⟨h.1, h.2.1, ?_⟩
    have hpos : (0 : ℤ) ≤ s.h (G.src b) := Int.natCast_nonneg _
    by_cases hB : b ∈ s.B
    · have hB' : b ∉ (T s).B := by simp [T, change, Finset.mem_symmDiff, hb, hB]
      have hd : ∀ i, G.Touch b i → deg G (T s).B i < 2 := fun i hi => by
        have hsub : (T s).B.filter (fun b' => G.Touch b' i)
            ⊆ (s.B.filter fun b' => G.Touch b' i).erase b := fun b' hb' => by
          rw [Finset.mem_filter] at hb'
          have hne : b' ≠ b := fun e => hB' (e ▸ hb'.1)
          exact Finset.mem_erase.2 ⟨hne, Finset.mem_filter.2
            ⟨(mem_new hF h hi hb'.2 hne).1 hb'.1, hb'.2⟩⟩
        have h1 := Finset.card_le_card hsub
        have h2 := Finset.card_erase_lt_of_mem (Finset.mem_filter.2 ⟨hB, hi⟩ :
          b ∈ s.B.filter fun b' => G.Touch b' i)
        have h3 := s.two i
        unfold deg at h3 ⊢; omega
      rw [if_neg hB', hh, hV, gain, if_pos hB]
      exact ⟨hd _ (Or.inl rfl), hd _ (Or.inr rfl), by linarith⟩
    · have hB' : b ∈ (T s).B := by simp [T, change, Finset.mem_symmDiff, hb, hB]
      rw [if_pos hB', hh, hV, gain, if_neg hB]; linarith

/-- **T is its own inverse.** -/
theorem T_T (s : State G) : T (T s) = s := by
  have hdue : due (T s) = due s := by ext b; rw [mem_due, mem_due, T_flips]
  have hF : ∀ b ∈ due s, Flips s b := fun _ => mem_due.1
  ext1
  · rfl
  · rfl
  · funext i
    have h1 : ((T (T s)).h i : ℤ) = newHeat (T s) (due s) i := by
      rw [← hdue]; exact change_heat _ _ _ _
    have h2 : ((T s).h i : ℤ) = newHeat s (due s) i := change_heat _ _ _ _
    have h3 : ∀ b ∈ due s, gain (T s) b = - gain s b := fun b hb => by
      have hV : V (T s) b = V s b := rfl
      unfold gain
      by_cases hB : b ∈ s.B <;> simp [T, change, Finset.mem_symmDiff, hb, hB] <;> rfl
    have : ((T (T s)).h i : ℤ) = s.h i := by
      rw [h1, newHeat, h2, newHeat, add_assoc, ← Finset.sum_add_distrib,
        Finset.sum_eq_zero, add_zero]
      intro b hb
      split_ifs
      · rw [h3 b hb]; ring
      · rfl
    exact_mod_cast this
  · change symmDiff (symmDiff s.B (due s)) (due (T s)) = s.B
    rw [hdue, symmDiff_symmDiff_cancel_right]

/-! ## M: pull and move -/

def pull (G : Slots ι κ β) (B : Finset β) (y : ι → κ → ℤ) (i : ι) (c : κ) : ℤ :=
  ∑ b ∈ B, ((if G.src b = i then stretch G y b c else 0)
    - (if G.dst b = i then stretch G y b c else 0))

/-- **The move step M**: every bond pulls with the stretch at the middle places, then all move. -/
def M (s : State G) : State G :=
  { s with x := s.x + s.p, p := s.p + pull G s.B (s.x + s.p) }

theorem M_bijective : Function.Bijective (M : State G → State G) := by
  refine Function.bijective_iff_has_inverse.2
    ⟨fun s => { s with x := s.x - (s.p - pull G s.B s.x), p := s.p - pull G s.B s.x },
      fun s => ?_, fun s => ?_⟩ <;> ext1 <;> simp [M]

theorem sum_pull (B : Finset β) (y : ι → κ → ℤ) (c : κ) (q : ι → ℤ) :
    ∑ i, pull G B y i c * q i = ∑ b ∈ B, stretch G y b c * (q (G.src b) - q (G.dst b)) := by
  simp only [pull, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  simp only [sub_mul, ite_mul, zero_mul, Finset.sum_sub_distrib, Finset.sum_ite_eq,
    Finset.mem_univ, if_true]
  ring

theorem M_momentum (s : State G) (c : κ) : momentum (M s) c = momentum s c := by
  have h := sum_pull (G := G) s.B (s.x + s.p) c (fun _ => 1)
  simp only [mul_one, sub_self, mul_zero, Finset.sum_const_zero] at h
  simp only [momentum, M, Pi.add_apply, Finset.sum_add_distrib, h, add_zero]

theorem M_energy (s : State G) : twoE (M s) = twoE s := by
  set y := s.x + s.p with hy
  have h1 : ∀ c, ∑ i, (s.p i c + pull G s.B y i c) ^ 2 = ∑ i, s.p i c ^ 2
      + ∑ b ∈ s.B, stretch G y b c * ((2 * s.p (G.src b) c + pull G s.B y (G.src b) c)
          - (2 * s.p (G.dst b) c + pull G s.B y (G.dst b) c)) := by
    intro c
    rw [← sum_pull s.B y c fun i => 2 * s.p i c + pull G s.B y i c, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by ring
  have h2 : ∑ i, ∑ c, (M s).p i c ^ 2 = ∑ i, ∑ c, s.p i c ^ 2
      + ∑ b ∈ s.B, ∑ c, stretch G y b c * ((2 * s.p (G.src b) c + pull G s.B y (G.src b) c)
          - (2 * s.p (G.dst b) c + pull G s.B y (G.dst b) c)) := by
    rw [Finset.sum_comm, Finset.sum_comm (s := univ (α := ι)), Finset.sum_comm (s := s.B),
      ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun c _ => h1 c
  have h3 : ∑ b ∈ s.B, V (M s) b + ∑ b ∈ s.B, ∑ c, stretch G y b c
      * ((2 * s.p (G.src b) c + pull G s.B y (G.src b) c)
          - (2 * s.p (G.dst b) c + pull G s.B y (G.dst b) c)) = ∑ b ∈ s.B, V s b := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun b _ => ?_
    have : ∑ c, stretch G (M s).x b c * stretch G ((M s).x + (M s).p) b c
        + ∑ c, stretch G y b c * ((2 * s.p (G.src b) c + pull G s.B y (G.src b) c)
          - (2 * s.p (G.dst b) c + pull G s.B y (G.dst b) c))
        = ∑ c, stretch G s.x b c * stretch G (s.x + s.p) b c := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun c _ => ?_
      simp only [hy, M, stretch, Pi.add_apply]; ring
    unfold V; linarith
  unfold twoE
  change _ + ∑ b ∈ s.B, V (M s) b + ∑ i, (s.h i : ℤ) = _
  linarith

/-! ## The whole rule -/

/-- **Rule Q: one step.** -/
noncomputable def Q (s : State G) : State G := M (T s)

/-- **Rule Q is one-to-one and onto, and keeps `2E` and momentum exactly**, for any finite number of
particles, any slots, any candidate condition. -/
theorem Q_exact : Function.Bijective (Q : State G → State G) ∧ (∀ s : State G, twoE (Q s) = twoE s) ∧
    ∀ (s : State G) c, momentum (Q s) c = momentum s c :=
  ⟨M_bijective.comp (Function.Involutive.bijective T_T),
    fun s => (M_energy _).trans (T_energy s), fun s c => (M_momentum _ c).trans (T_momentum s c)⟩

theorem Q_forever (s : State G) (t : ℕ) :
    twoE (Q^[t] s) = twoE s ∧ ∀ c, momentum (Q^[t] s) c = momentum s c := by
  induction t with
  | zero => exact ⟨rfl, fun _ => rfl⟩
  | succ t ih =>
    rw [Function.iterate_succ_apply']
    exact ⟨(Q_exact.2.1 _).trans ih.1, fun c => (Q_exact.2.2 _ c).trans (ih.2 c)⟩

theorem squares {B : Finset β} (hdeg : ∀ i, deg G B i ≤ 2) (q : ι → ℤ) (e : β → ℤ) :
    0 ≤ ∑ i, q i ^ 2 + ∑ b ∈ B, e b * (e b + q (G.dst b) - q (G.src b)) := by
  have h1 : ∑ i, (deg G B i : ℤ) * q i ^ 2 = ∑ b ∈ B, (q (G.src b) ^ 2 + q (G.dst b) ^ 2) := by
    have : ∀ i, (deg G B i : ℤ) * q i ^ 2 = ∑ b ∈ B, ((if G.src b = i then q i ^ 2 else 0)
        + (if G.dst b = i then q i ^ 2 else 0)) := by
      intro i
      rw [deg, ← nsmul_eq_mul, ← Finset.sum_const, Finset.sum_filter]
      refine Finset.sum_congr rfl fun b _ => ?_
      have := G.apart b
      unfold Slots.Touch
      by_cases h1 : G.src b = i <;> by_cases h2 : G.dst b = i <;> simp [h1, h2]
      exact absurd (h1.trans h2.symm) this
    rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    simp [Finset.sum_add_distrib]
  have h2 : 0 ≤ ∑ i, (2 - (deg G B i : ℤ)) * q i ^ 2 := Finset.sum_nonneg fun i _ =>
    mul_nonneg (by have := hdeg i; omega) (sq_nonneg _)
  have h3 : 0 ≤ ∑ b ∈ B, ((q (G.src b) - e b) ^ 2 + (q (G.dst b) + e b) ^ 2) :=
    Finset.sum_nonneg fun b _ => by positivity
  have h4 : ∑ b ∈ B, ((q (G.src b) - e b) ^ 2 + (q (G.dst b) + e b) ^ 2)
      = ∑ b ∈ B, (q (G.src b) ^ 2 + q (G.dst b) ^ 2)
        + 2 * ∑ b ∈ B, e b * (e b + q (G.dst b) - q (G.src b)) := by
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun b _ => by ring
  simp only [sub_mul, Finset.sum_sub_distrib, ← Finset.mul_sum] at h2
  linarith

/-- **Binding and inertia**: in every state `N · 2E ≥ |P|² - N W · (number of bonds)`. -/
theorem inertia (s : State G) :
    ∑ c, momentum s c ^ 2 - Fintype.card ι * G.W * s.B.card ≤ Fintype.card ι * twoE s := by
  rcases Nat.eq_zero_or_pos (Fintype.card ι) with h0 | hpos
  · have := Fintype.card_eq_zero_iff.1 h0
    simp [momentum]
  have hN : (0 : ℤ) < Fintype.card ι := by exact_mod_cast hpos
  obtain ⟨N, hNdef⟩ : ∃ N : ℤ, N = (Fintype.card ι : ℤ) := ⟨_, rfl⟩
  rw [← hNdef] at hN ⊢
  have key : ∀ c, momentum s c ^ 2 ≤ N * (∑ i, s.p i c ^ 2
      + ∑ b ∈ s.B, stretch G s.x b c * stretch G (s.x + s.p) b c) := by
    intro c
    have h := squares s.two (fun i => N * s.p i c - momentum s c) (fun b => N * stretch G s.x b c)
    have h1 : ∑ i, (N * s.p i c - momentum s c) ^ 2
        = N ^ 2 * ∑ i, s.p i c ^ 2 - N * momentum s c ^ 2 := by
      have : ∀ i, (N * s.p i c - momentum s c) ^ 2
          = N ^ 2 * s.p i c ^ 2 - 2 * N * momentum s c * s.p i c + momentum s c ^ 2 := fun i => by ring
      rw [Finset.sum_congr rfl fun i _ => this i, Finset.sum_add_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, ← Finset.mul_sum, Finset.sum_const, nsmul_eq_mul, Finset.card_univ, ← hNdef]
      change _ - 2 * N * momentum s c * momentum s c + N * _ = _
      ring
    have h2 : ∑ b ∈ s.B, N * stretch G s.x b c * (N * stretch G s.x b c
        + (N * s.p (G.dst b) c - momentum s c) - (N * s.p (G.src b) c - momentum s c))
        = N ^ 2 * ∑ b ∈ s.B, stretch G s.x b c * stretch G (s.x + s.p) b c := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun b _ => ?_
      simp only [stretch, Pi.add_apply]; ring
    rw [h1, h2] at h
    refine le_of_mul_le_mul_left ?_ hN
    linarith
  have hsum := Finset.sum_le_sum fun c (_ : c ∈ univ) => key c
  rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_comm, Finset.sum_comm (t := s.B)] at hsum
  have hh := mul_nonneg hN.le
    (Finset.sum_nonneg fun i (_ : i ∈ univ) => Int.natCast_nonneg (s.h i))
  have hV : ∑ b ∈ s.B, V s b = ∑ b ∈ s.B, ∑ c, stretch G s.x b c * stretch G (s.x + s.p) b c
      - s.B.card * G.W := by
    simp [V, Finset.sum_sub_distrib]
  unfold twoE
  rw [hV]; linarith

/-- **A resting cold body survives weak hits.** `s`: no bond stretched, no heat, and all at rest but
one particle `i₀`, which has momentum `d`; `N` particles in all, `m` bonds. If
`(N - 1) d² < N W` (that is `d² (1 - 1/N) < w²`), then at every later time:
* there are at least `m` bonds;
* whenever there are exactly `m`, the next step removes none of them.
So no bond is ever lost unless one has been made before. -/
theorem weak_hit (s : State G) (i₀ : ι) (d : κ → ℤ) (hrest : ∀ b ∈ s.B, ∀ c, stretch G s.x b c = 0)
    (hheat : ∀ i, s.h i = 0) (hkick : ∀ i c, s.p i c = if i = i₀ then d c else 0)
    (hweak : ((Fintype.card ι : ℤ) - 1) * ∑ c, d c ^ 2 < Fintype.card ι * G.W) (t : ℕ) :
    s.B.card ≤ (Q^[t] s).B.card ∧
      ((Q^[t] s).B.card = s.B.card → (Q^[t] s).B ⊆ (Q^[t + 1] s).B) := by
  have hP : ∀ c, momentum s c = d c := fun c => by simp [momentum, hkick]
  have hE : twoE s = ∑ c, d c ^ 2 - s.B.card * G.W := by
    have h1 : ∑ i, ∑ c, s.p i c ^ 2 = ∑ c, d c ^ 2 := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun c _ => ?_
      rw [Finset.sum_eq_single i₀] <;> simp +contextual [hkick]
    have h2 : ∑ b ∈ s.B, V s b = - (s.B.card * G.W) := by
      rw [Finset.sum_congr rfl fun b hb => (by simp [V, hrest b hb] : V s b = - G.W)]
      simp
    unfold twoE; rw [h1, h2]; simp [hheat]; ring
  have hN : (0 : ℤ) < Fintype.card ι := by exact_mod_cast Fintype.card_pos_iff.2 ⟨i₀⟩
  have low : ∀ u : State G, twoE u = twoE s → (∀ c, momentum u c = momentum s c) →
      s.B.card ≤ u.B.card := by
    intro u h1 h2
    have h := inertia u
    simp only [h1, h2, hP, hE] at h
    have h3 : (Fintype.card ι : ℤ) * G.W * (s.B.card - u.B.card) < Fintype.card ι * G.W * 1 := by
      nlinarith
    have hd : 0 ≤ ∑ c, d c ^ 2 := Finset.sum_nonneg fun c _ => sq_nonneg _
    have hW : 0 < (Fintype.card ι : ℤ) * G.W :=
      lt_of_le_of_lt (mul_nonneg (by linarith) hd) hweak
    have := lt_of_mul_lt_mul_left h3 hW.le
    omega
  obtain ⟨h1, h2⟩ := Q_forever s t
  refine ⟨low _ h1 h2, fun hm => ?_⟩
  set u := Q^[t] s with hu
  have hF : ∀ b ∈ due u ∩ u.B, Flips u b := fun b hb => mem_due.1 (Finset.mem_inter.1 hb).1
  have h3 := low (change u (due u ∩ u.B) hF) ((change_energy _ _ _).trans h1) h2
  have h4 : (change u (due u ∩ u.B) hF).B = u.B \ (due u ∩ u.B) := by
    ext b; simp only [change, Finset.mem_symmDiff, Finset.mem_sdiff, Finset.mem_inter]; tauto
  rw [h4, ← hm] at h3
  have h5 : due u ∩ u.B = ∅ := by
    have := Finset.card_sdiff_add_card_eq_card (Finset.inter_subset_right : due u ∩ u.B ⊆ u.B)
    exact Finset.card_eq_zero.1 (by omega)
  rw [Function.iterate_succ_apply', ← hu]
  intro b hb
  have : b ∉ due u := fun h => by
    have : b ∈ due u ∩ u.B := Finset.mem_inter.2 ⟨h, hb⟩
    rw [h5] at this; exact absurd this (Finset.notMem_empty b)
  change b ∈ symmDiff u.B (due u)
  exact Finset.mem_symmDiff.2 (Or.inl ⟨hb, this⟩)

/-! ## Examples and control: two particles on a line, rest distance 100, box `|·| ≤ 3`, `W = 9` -/

def pairSlots : Slots (Fin 2) Unit Unit where
  src _ := 0
  dst _ := 1
  off _ _ := 100
  apart _ := by decide
  cand e e' := Xor (∀ c, |e c| ≤ 3) (∀ c, |e' c| ≤ 3)
  W := 9

/-- resting bonded pair, first particle kicked by 4, heat `h₀` on it -/
def pairState (h₀ : ℕ) : State pairSlots where
  x i _ := if i = 0 then 0 else 100
  p i _ := if i = 0 then 4 else 0
  h i := if i = 0 then h₀ else 0
  B := univ
  two := by decide

/-- The hypotheses of `weak_hit` can be met: `(2 - 1) * 4² < 2 * 9`. The bond stays for ever. -/
theorem example_weak_hit (t : ℕ) : 1 ≤ (Q^[t] (pairState 0)).B.card :=
  (weak_hit (pairState 0) 0 (fun _ => 4) (by simp [pairState, pairSlots, stretch])
    (by simp [pairState]) (by simp [pairState]) (by simp [pairSlots]) t).1

/-- **Control: cold is needed.** The same pair, same kick, but heat 9: the bond breaks in the first
step. (So the make/break step really acts here.) -/
theorem control_heat : (Q (pairState 9)).B = ∅ := by
  have hf : ∀ b, Flips (pairState 9) b := by
    intro b
    refine ⟨?_, fun b' h => absurd (Subsingleton.elim b' b) h, ?_⟩
    · refine Or.inl ⟨fun c => ?_, fun h => ?_⟩
      · simp [pairState, pairSlots, stretch]
      · have := h (); simp [pairState, pairSlots, stretch] at this
    · rw [if_pos (show b ∈ (pairState 9).B from Finset.mem_univ b)]
      simp [V, pairState, pairSlots, stretch]
  change symmDiff univ (due (pairState 9)) = ∅
  rw [show due (pairState 9) = univ from Finset.eq_univ_iff_forall.2 fun b => mem_due.2 (hf b)]
  simp

end RuleQ
#print axioms RuleQ.T_T
#print axioms RuleQ.T_energy
#print axioms RuleQ.Q_exact
#print axioms RuleQ.inertia
#print axioms RuleQ.weak_hit
#print axioms RuleQ.example_weak_hit
#print axioms RuleQ.control_heat
