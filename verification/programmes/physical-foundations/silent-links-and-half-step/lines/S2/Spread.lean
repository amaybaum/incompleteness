import Mathlib
set_option linter.unusedSectionVars false
/-! Secrets spread over the world. Cells hold digits in ZMod 2; every answer is a parity of cells plus a shift.
The shift holds everything the readers know or do, and everything a far act does. -/
namespace Spread
abbrev F := ZMod 2
variable {U Q : Type*} [Fintype U] [DecidableEq U] [Fintype Q] [DecidableEq Q]

/-- All fibres of a surjective parity map are equally large. -/
theorem fibre (L : (U → F) →ₗ[F] (Q → F)) (hL : Function.Surjective L) (o : Q → F) :
    2 ^ Fintype.card Q * (Finset.univ.filter fun h => L h = o).card = 2 ^ Fintype.card U := by
  have same : ∀ o', (Finset.univ.filter fun h => L h = o').card
      = (Finset.univ.filter fun h => L h = o).card := by
    intro o'
    obtain ⟨g, hg⟩ := hL (o - o')
    refine Finset.card_bij (fun h _ => h + g) ?_ ?_ ?_
    · intro h hh; simp at hh ⊢; rw [hh, hg]; abel
    · intro a _ b _ hab; simpa using hab
    · intro h hh; refine ⟨h - g, ?_, by simp⟩; simp at hh ⊢; rw [hh, hg]; abel
  have tot := Finset.card_eq_sum_card_fiberwise (s := (Finset.univ : Finset (U → F)))
    (t := (Finset.univ : Finset (Q → F))) (f := fun h => L h) (fun _ _ => Finset.mem_coe.2 (Finset.mem_univ _))
  rw [Finset.sum_congr rfl (fun o' _ => same o')] at tot
  simp [ZMod.card] at tot
  exact tot.symm

/-- The map "all answers" for weights W. -/
def ans (W : Q → U → F) : (U → F) →ₗ[F] (Q → F) where
  toFun h i := ∑ u, W i u * h u
  map_add' a b := by ext i; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c a := by
    ext i; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun u _ => by ring

/-- No combination of answers cancels all unknown cells. -/
def Free (W : Q → U → F) : Prop := ∀ l : Q → F, l ≠ 0 → ∃ u, ∑ i, l i * W i u ≠ 0

theorem ans_surj (W : Q → U → F) (h : Free W) : Function.Surjective (ans W) := by
  rw [← LinearMap.dualMap_injective_iff, injective_iff_map_eq_zero]
  intro φ hφ
  by_contra hne
  let l : Q → F := fun i => φ (Pi.single i 1)
  have hsum : ∀ v : Q → F, φ v = ∑ i, l i * v i := by
    intro v
    conv_lhs => rw [show v = ∑ i, v i • (Pi.single i (1 : F) : Q → F) from by
      ext j; simp [Finset.sum_apply, Pi.single_apply]]
    rw [map_sum]; exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm]
  have hl : l ≠ 0 := by
    intro h0; apply hne; ext v; simp [hsum, h0]
  obtain ⟨u, hu⟩ := h l hl
  apply hu
  have := congrArg (fun ψ => ψ (Pi.single u (1 : F))) hφ
  simp only [LinearMap.dualMap_apply, LinearMap.zero_apply, hsum] at this
  simpa [ans, Pi.single_apply] using this

/-- MAIN. Plans may depend on earlier answers: rows `W o` and shifts `c o` are those used along transcript `o`.
If no combination of the answers of transcript `o` cancels all unknown cells, exactly the share 2^(-uses) of the
unknown contents gives `o`, whatever the shifts are, so whatever far acts, settings or flips they contain. -/
theorem silent (W : (Q → F) → Q → U → F) (c : (Q → F) → Q → F) (o : Q → F) (h : Free (W o)) :
    2 ^ Fintype.card Q * (Finset.univ.filter fun s : U → F => ∀ i, ∑ u, W o i u * s u + c o i = o i).card
      = 2 ^ Fintype.card U := by
  rw [← fibre (ans (W o)) (ans_surj _ h) (o - c o)]
  congr 2; ext s
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro H; ext i; simp only [ans, LinearMap.coe_mk, AddHom.coe_mk, Pi.sub_apply]; rw [← H i]; ring
  · intro H i; have := congrFun H i
    simp only [ans, LinearMap.coe_mk, AddHom.coe_mk, Pi.sub_apply] at this; rw [this]; ring

/-- CONVERSE. A combination that cancels all unknown cells shows the combined shift in every run. -/
theorem leak (W : Q → U → F) (c : Q → F) (l : Q → F) (hl : ∀ u, ∑ i, l i * W i u = 0) (s : U → F) :
    ∑ i, l i * (∑ u, W i u * s u + c i) = ∑ i, l i * c i := by
  have : ∑ i, l i * ∑ u, W i u * s u = 0 := by
    simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun u _ => ?_
    simp_rw [← mul_assoc]; rw [← Finset.sum_mul, hl u, zero_mul]
  simp_rw [mul_add]; rw [Finset.sum_add_distrib, this, zero_add]

variable {Z : Type*} [Fintype Z] [DecidableEq Z]
/-- Distance d: every nonzero combination of uses, together with the cells left in it, counts at least d. -/
def Dist (r : Q → Z → F) (d : ℕ) : Prop := ∀ l : Q → F, l ≠ 0 →
  d ≤ (Finset.univ.filter fun i => l i ≠ 0).card + (Finset.univ.filter fun z => ∑ i, l i * r i z ≠ 0).card

/-- Teams with (cells known or held) + (uses) < d lack a cell in every combination. -/
theorem team (r : Q → Z → F) (d : ℕ) (K : Finset Z) (hd : Dist r d) (hK : K.card + Fintype.card Q < d) :
    Free (fun i (u : {z // z ∉ K}) => r i u.1) := by
  intro l hl
  by_contra hno; push Not at hno
  have hsub : (Finset.univ.filter fun z => ∑ i, l i * r i z ≠ 0) ⊆ K := by
    intro z hz; by_contra hzK; exact (Finset.mem_filter.1 hz).2 (hno ⟨z, hzK⟩)
  have h1 := Finset.card_le_card hsub
  have h2 : (Finset.univ.filter fun i => l i ≠ 0).card ≤ Fintype.card Q := Finset.card_le_univ _
  have := hd l hl; omega

/-- World contents: known cells K hold k, the others hold s. -/
def glue (K : Finset Z) (k : Z → F) (s : {z // z ∉ K} → F) : Z → F := fun z => if h : z ∈ K then k z else s ⟨z, h⟩

/-- EMBEDDED TEAM. The team knows and controls all contents of K and makes the uses Q; plans may depend on earlier
answers. Anybody may flip any cells (`f o`) and shift answers through links (`c o`). If K and the uses together stay
below the distance d, every transcript o has the same chance 2^(-uses), whatever f, c and k are. -/
theorem embedded (r : (Q → F) → Q → Z → F) (d : ℕ) (K : Finset Z) (o : Q → F) (hd : Dist (r o) d)
    (hK : K.card + Fintype.card Q < d) (k : Z → F) (f : (Q → F) → Z → F) (c : (Q → F) → Q → F) :
    2 ^ Fintype.card Q * (Finset.univ.filter fun s : {z // z ∉ K} → F =>
        ∀ i, ∑ z, r o i z * (glue K k s z + f o z) + c o i = o i).card = 2 ^ Fintype.card {z // z ∉ K} := by
  rw [← silent (fun o i (u : {z // z ∉ K}) => r o i u.1)
    (fun o i => ∑ z ∈ K, r o i z * k z + ∑ z, r o i z * f o z + c o i) o (team (r o) d K hd hK)]
  congr 2; ext s
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  refine forall_congr' fun i => ?_
  have e : ∑ z, r o i z * glue K k s z = ∑ z ∈ K, r o i z * k z + ∑ u : {z // z ∉ K}, r o i u.1 * s u := by
    rw [← Finset.sum_add_sum_compl K]
    congr 1
    · exact Finset.sum_congr rfl fun z hz => by simp [glue, hz]
    · rw [← Finset.sum_subtype Kᶜ (p := fun z => z ∉ K) (fun z => by simp) (fun z => r o i z * glue K k s z) |>.symm]
      exact Finset.sum_congr rfl fun u _ => by simp [glue, u.2]
  simp_rw [mul_add]; rw [Finset.sum_add_distrib, e]
  rw [show ∀ a b c d : F, a + b + c + d = b + (a + c + d) from fun a b c d => by ring]

/-- The law of one linked pair at one tick: A's half shows the world parity, B's half the same parity plus y*x. -/
theorem every_run (R x y : F) : R + (R + y * x) = y * x := by
  have : R + R = 0 := CharTwo.add_self_eq_zero R
  rw [← add_assoc, this, zero_add]

/-- Including A's own cell in the parity or not IS the term y*x. -/
theorem setting_is_a_cell (r : Z → F) (h : Z → F) (a : Z) (y : F) :
    ∑ z, (r z + y * (if z = a then 1 else 0)) * h z = ∑ z, r z * h z + y * h a := by
  simp [add_mul, Finset.sum_add_distrib]

/-- Uses are limited by the number of unknown contents: with more answers than unknown digits some far act shows. -/
theorem used_up {H : Type*} [Fintype H] [Nonempty H] (m : ℕ) (R : H → Fin m → F) (hc : Fintype.card H < 2 ^ m) :
    ∃ x o, (Finset.univ.filter fun h => R h + x = o).card ≠ (Finset.univ.filter fun h => R h = o).card := by
  by_contra hno; push Not at hno
  have hs : Function.Surjective R := by
    intro o
    obtain ⟨h0⟩ := (inferInstance : Nonempty H)
    have := hno (o - R h0) o
    have hpos : 0 < (Finset.univ.filter fun h => R h = o).card := by
      rw [← this]; exact Finset.card_pos.2 ⟨h0, by simp⟩
    obtain ⟨h, hh⟩ := Finset.card_pos.1 hpos
    exact ⟨h, (Finset.mem_filter.1 hh).2⟩
  have := Fintype.card_le_of_surjective R hs
  simp [ZMod.card] at this; omega

/-- Independent uncertain cells: the mean sign of a parity is the product of the mean signs of its cells. -/
theorem bias (w : U → Bool → ℝ) (v : U → Bool) (h1 : ∀ u, w u false + w u true = 1) :
    ∑ h : U → Bool, ∏ u, (w u (h u) * (if (v u && h u) then -1 else 1))
      = ∏ u, (if v u then w u false - w u true else 1) := by
  have := Finset.prod_univ_sum (fun _ : U => (Finset.univ : Finset Bool))
    (fun u b => w u b * (if (v u && b) then (-1:ℝ) else 1))
  rw [Fintype.piFinset_univ] at this
  rw [← this]
  refine Finset.prod_congr rfl fun u _ => ?_
  rw [Fintype.sum_bool]; cases v u <;> simp <;> linarith [h1 u]

/-- A change of the start that no reader's data notice and that flips the secret: every data value leaves it even. -/
theorem flip_hides {Ω D : Type*} [Fintype Ω] [DecidableEq D] (σ : Ω ≃ Ω) (know : Ω → D) (R : Ω → F)
    (hk : ∀ w, know (σ w) = know w) (hR : ∀ w, R (σ w) = R w + 1) (d : D) :
    (Finset.univ.filter fun w => know w = d ∧ R w = 0).card
      = (Finset.univ.filter fun w => know w = d ∧ R w = 1).card := by
  refine Finset.card_bij (fun w _ => σ w) ?_ (fun a _ b _ h => σ.injective h) ?_
  · intro w hw; simp at hw ⊢; simp [hk, hR, hw.1, hw.2]
  · intro w hw; simp at hw; refine ⟨σ.symm w, ?_, by simp⟩
    have a := hk (σ.symm w); have b := hR (σ.symm w); simp at a b
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    refine ⟨by rw [← a]; exact hw.1, ?_⟩
    rw [hw.2] at b
    have h : (0 : F) + 1 = R (σ.symm w) + 1 := by rw [← b, zero_add]
    exact (add_right_cancel h).symm

/-- General reason for silence: a far act that maps the unknown contents one-to-one changes no frequency. -/
theorem act_permutes {H V : Type*} [Fintype H] [DecidableEq V] (e : H ≃ H) (f : H → V) (v : V) :
    (Finset.univ.filter fun h => f (e h) = v).card = (Finset.univ.filter fun h => f h = v).card := by
  refine Finset.card_bij (fun h _ => e h) ?_ (fun a _ b _ h => e.injective h) ?_
  · intro h hh; simpa using hh
  · intro h hh; exact ⟨e.symm h, by simpa using hh, by simp⟩
end Spread

namespace Note
/-- An old note N that predicts B's answer, and a far act C that changes neither the note nor any joint frequency
of note and answer: then C changes the answer in at most twice the share of wrong predictions. -/
theorem note {Ω M : Type*} [Fintype Ω] [Fintype M] [DecidableEq M] (p : Ω → ℝ) (hp : ∀ w, 0 ≤ p w)
    (N : Ω → M) (b : Ω → Bool) (C : Ω → Ω) (g : M → Bool)
    (silent : ∀ m v, ∑ w, (if N w = m ∧ b (C w) = v then p w else 0) = ∑ w, (if N w = m ∧ b w = v then p w else 0)) :
    ∑ w, (if b (C w) ≠ b w then p w else 0) ≤ 2 * ∑ w, (if b w ≠ g (N w) then p w else 0) := by
  have key : ∀ q : Ω → Bool, ∑ w, (if q w ≠ g (N w) then p w else 0)
      = ∑ m, ∑ w, (if N w = m ∧ q w = !(g m) then p w else 0) := by
    intro q; rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun w _ => ?_
    rw [Finset.sum_eq_single (N w)]
    · cases q w <;> cases g (N w) <;> simp
    · intro m _ hm; simp [Ne.symm hm]
    · simp
  have e : ∑ w, (if b (C w) ≠ g (N w) then p w else 0) = ∑ w, (if b w ≠ g (N w) then p w else 0) := by
    rw [key fun w => b (C w), key b]
    exact Finset.sum_congr rfl fun m _ => silent m _
  have : ∑ w, (if b (C w) ≠ b w then p w else 0)
      ≤ ∑ w, (if b (C w) ≠ g (N w) then p w else 0) + ∑ w, (if b w ≠ g (N w) then p w else 0) := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun w _ => ?_
    have := hp w
    cases b (C w) <;> cases b w <;> cases g (N w) <;> simp <;> linarith
  linarith
end Note

namespace Scan
/-- A link that scans the world with finite memory acts through a finite monoid. A repeated word of known cells gives
two places from which the rest `r` of the world, whatever it is, looks exactly alike. -/
theorem same_secret {M : Type*} [Monoid M] [Finite M] (g : M) :
    ∃ n, 0 < n ∧ ∀ r : M, g ^ n * g ^ n * r * g ^ n = g ^ n * r * g ^ n * g ^ n := by
  have hf : ¬ Function.Injective (fun k : ℕ => g ^ (k + 1)) := not_injective_infinite_finite _
  simp only [Function.Injective, not_forall] at hf
  obtain ⟨a, b, hab, hne⟩ := hf
  have main : ∀ a b : ℕ, a < b → g ^ (a + 1) = g ^ (b + 1) → ∃ n, 0 < n ∧ g ^ n * g ^ n = g ^ n := by
    intro a b hlt h
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    have step : ∀ j k, g ^ (a + 1 + j + k * (d + 1)) = g ^ (a + 1 + j) := by
      intro j k
      induction k with
      | zero => simp
      | succ k ih =>
        rw [show a + 1 + j + (k + 1) * (d + 1) = (a + d + 1 + 1) + (j + k * (d + 1)) by ring,
          pow_add, ← h, ← pow_add, ← ih]; congr 1; ring
    refine ⟨(a + 1) * (d + 1), by positivity, ?_⟩
    have := step (a * d + d) (a + 1)
    rw [← pow_add]
    rw [show a + 1 + (a * d + d) = (a + 1) * (d + 1) by ring] at this
    rw [← this]
  have : ∃ n, 0 < n ∧ g ^ n * g ^ n = g ^ n := by
    rcases lt_trichotomy a b with h | h | h
    · exact main a b h hab
    · exact absurd h hne
    · exact main b a h hab.symm
  obtain ⟨n, hn, e⟩ := this
  exact ⟨n, hn, fun r => by rw [e, mul_assoc (g ^ n * r), e]⟩
end Scan
open Spread
#print axioms silent
#print axioms leak
#print axioms team
#print axioms embedded
#print axioms every_run
#print axioms setting_is_a_cell
#print axioms used_up
#print axioms bias
#print axioms flip_hides
#print axioms act_permutes
#print axioms Note.note
#print axioms Scan.same_secret
