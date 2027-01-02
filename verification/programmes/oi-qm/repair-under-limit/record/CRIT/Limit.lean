import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.LinearCombination

/-! # At most n of the 2n digits, whatever the supplies and the plan -/
namespace Limit
open Finset Module

variable {K M A : Type*} [Field K] [AddCommGroup M] [Module K M] [AddCommGroup A] [Module K A]

/-- the pairing of message and supplies together: the sum of the two -/
def pair (w : LinearMap.BilinForm K M) (a : LinearMap.BilinForm K A) : LinearMap.BilinForm K (M × A) :=
  w.compl₁₂ (LinearMap.fst K M A) (LinearMap.fst K M A) +
    a.compl₁₂ (LinearMap.snd K M A) (LinearMap.snd K M A)

theorem pair_apply (w : LinearMap.BilinForm K M) (a : LinearMap.BilinForm K A) (v u : M × A) :
    pair w a v u = w v.1 u.1 + a v.2 u.2 := rfl

/-- all digits of `L` are compatible with each other -/
def Compatible {E : Type*} [AddCommGroup E] [Module K E] (w : LinearMap.BilinForm K E)
    (L : Submodule K E) : Prop := ∀ v ∈ L, ∀ u ∈ L, w v u = 0

/-- the message digits that follow from the read digits `L` and the known supply digits `X` -/
def known (L : Submodule K (M × A)) (X : Submodule K A) : Submodule K M :=
  (L ⊔ X.map (LinearMap.inr K M A)).comap (LinearMap.inl K M A)

theorem mem_known (L : Submodule K (M × A)) (X : Submodule K A) (m : M) :
    m ∈ known L X ↔ ∃ l ∈ L, ∃ x ∈ X, (m, (0 : A)) = l + (0, x) := by
  simp only [known, Submodule.mem_comap, Submodule.mem_sup, Submodule.mem_map, LinearMap.inl_apply]
  constructor
  · rintro ⟨l, hl, _, ⟨x, hx, rfl⟩, e⟩; exact ⟨l, hl, x, hx, e.symm⟩
  · rintro ⟨l, hl, x, hx, e⟩; exact ⟨l, hl, _, ⟨x, hx, rfl⟩, e.symm⟩

/-- **Statement 2.** Read digits compatible, known supply digits compatible. NOT needed: that the read
digits are compatible with the known supply digits. Then the known message digits are compatible. -/
theorem known_compatible (w : LinearMap.BilinForm K M) (a : LinearMap.BilinForm K A)
    (L : Submodule K (M × A)) (X : Submodule K A) (hL : Compatible (pair w a) L)
    (hX : Compatible a X) : Compatible w (known L X) := by
  intro m hm m' hm'
  obtain ⟨l, hl, x, hx, e⟩ := (mem_known _ _ _).1 hm
  obtain ⟨l', hl', x', hx', e'⟩ := (mem_known _ _ _).1 hm'
  have h := hL l hl l' hl'
  have g := hX x hx x' hx'
  have q := congrArg Prod.fst e; have r := congrArg Prod.snd e
  have q' := congrArg Prod.fst e'; have r' := congrArg Prod.snd e'
  simp only [Prod.fst_add, Prod.snd_add, add_zero] at q r q' r'
  have t : l.2 = -x := eq_neg_of_add_eq_zero_left r.symm
  have t' : l'.2 = -x' := eq_neg_of_add_eq_zero_left r'.symm
  rw [pair_apply, ← q, ← q', t, t'] at h
  simpa [g] using h

theorem half {n : ℕ} [FiniteDimensional K M] (w : LinearMap.BilinForm K M)
    (hn : w.Nondegenerate) (hd : finrank K M = 2 * n) (N : Submodule K M) (hN : Compatible w N) :
    finrank K N ≤ n := by
  have le : N ≤ w.orthogonal N := fun m hm u hu => hN u hu m hm
  have h1 := Submodule.finrank_mono le
  rw [LinearMap.BilinForm.finrank_orthogonal hn] at h1
  have := Submodule.finrank_le N
  omega

/-- **The limit in dimensions**: of the `2n` message digits at most `n` are known. -/
theorem known_half {n : ℕ} [FiniteDimensional K M] (w : LinearMap.BilinForm K M)
    (hn : w.Nondegenerate) (hd : finrank K M = 2 * n) (a : LinearMap.BilinForm K A)
    (L : Submodule K (M × A)) (X : Submodule K A) (hL : Compatible (pair w a) L)
    (hX : Compatible a X) : finrank K (known L X) ≤ n :=
  half w hn hd _ (known_compatible w a L X hL hX)

/-- Readings made one after the other, moved back to the start by a map that keeps the pairing, are
compatible if they are compatible where they stand (all standing as facts at the end, say). -/
theorem pulled_back {E : Type*} [AddCommGroup E] [Module K E] (w : LinearMap.BilinForm K E)
    (T : E →ₗ[K] E) (hT : ∀ v u, w (T v) (T u) = w v u) (R : Submodule K E) (hR : Compatible w R) :
    Compatible w (R.map T) := by
  rintro _ ⟨v, hv, rfl⟩ _ ⟨u, hu, rfl⟩
  rw [hT]; exact hR v hv u hu

/-! ## Plans that use facts: a decision tree -/

/-- a plan: stop, or read a digit and go on as its value says -/
inductive Plan (K E : Type*)
  | stop
  | ask (v : E) (next : K → Plan K E)

variable {E : Type*} [AddCommGroup E] [Module K E]

/-- the values shown in the state `s` (a state gives every digit its value) -/
def Plan.shown : Plan K E → Dual K E → List K
  | .stop, _ => []
  | .ask v next, s => s v :: (next (s v)).shown s

/-- the digits asked in the state `s` -/
def Plan.asked : Plan K E → Dual K E → Set E
  | .stop, _ => ∅
  | .ask v next, s => insert v ((next (s v)).asked s)

theorem shown_eq_iff (t : Plan K E) (s s' : Dual K E) :
    t.shown s' = t.shown s ↔ ∀ v ∈ t.asked s, s' v = s v := by
  induction t with
  | stop => simp [Plan.shown, Plan.asked]
  | ask v next ih =>
    simp only [Plan.shown, Plan.asked, List.cons.injEq, Set.mem_insert_iff, forall_eq_or_imp]
    refine and_congr_right fun e => ?_
    rw [e]; exact ih _

section Count
variable [Finite K] [FiniteDimensional K M] [FiniteDimensional K A] {n : ℕ}

/-- the states in which the known supply digits have the values `x0` -/
def Given (X : Submodule K A) (x0 : Dual K A) (s : Dual K (M × A)) : Prop := ∀ x ∈ X, s (0, x) = x0 x

/-- the message in the state `s` -/
def message (s : Dual K (M × A)) : Dual K M := s.comp (LinearMap.inl K M A)

omit [Finite K] in
theorem room (W : Submodule K (M × A)) (hd : finrank K M = 2 * n)
    (h : finrank K (W.comap (LinearMap.inl K M A)) ≤ n) :
    finrank K (W ⊔ LinearMap.range (LinearMap.inl K M A)).dualAnnihilator + n
      ≤ finrank K W.dualAnnihilator := by
  have a := Subspace.finrank_add_finrank_dualAnnihilator_eq W
  have b := Subspace.finrank_add_finrank_dualAnnihilator_eq (W ⊔ LinearMap.range (LinearMap.inl K M A))
  have c := Submodule.finrank_sup_add_finrank_inf_eq W (LinearMap.range (LinearMap.inl K M A))
  have d : finrank K (LinearMap.range (LinearMap.inl K M A)) = 2 * n := by
    rw [LinearMap.finrank_range_of_inj LinearMap.inl_injective, hd]
  have e : finrank K (W ⊓ LinearMap.range (LinearMap.inl K M A) : Submodule K (M × A)) ≤ n := by
    rw [inf_comm, ← Submodule.map_comap_eq, ← (Submodule.equivMapOfInjective _ LinearMap.inl_injective _).finrank_eq]
    exact h
  omega

/-- **Whatever has been shown, the message is right with chance at most `q^-n`.** Fix the known supply
digits' values `x0`, a plan, a history `h` and any guess `g` for the message. -/
theorem after_history (w : LinearMap.BilinForm K M) (hn : w.Nondegenerate)
    (hd : finrank K M = 2 * n) (a : LinearMap.BilinForm K A) (X : Submodule K A) (hX : Compatible a X)
    (x0 : Dual K A) (t : Plan K (M × A))
    (ht : ∀ s, Given X x0 s → Compatible (pair w a) (Submodule.span K (t.asked s)))
    (h : List K) (g : Dual K M) :
    {s | Given X x0 s ∧ t.shown s = h ∧ message s = g}.ncard * Nat.card K ^ n
      ≤ {s : Dual K (M × A) | Given X x0 s ∧ t.shown s = h}.ncard := by
  have : Finite (Dual K (M × A)) := Module.finite_of_finite K
  rcases Set.eq_empty_or_nonempty {s | Given X x0 s ∧ t.shown s = h ∧ message s = g} with z | ⟨s0, k0, h0, m0⟩
  · rw [z]; simp
  let W : Submodule K (M × A) := Submodule.span K (t.asked s0) ⊔ X.map (LinearMap.inr K M A)
  let I := LinearMap.range (LinearMap.inl K M A)
  have r := room (n := n) W hd (known_half w hn hd a _ X (ht s0 k0) hX)
  have small : {s | Given X x0 s ∧ t.shown s = h ∧ message s = g}.ncard
      ≤ Nat.card K ^ finrank K (W ⊔ I).dualAnnihilator := by
    rw [← Module.natCard_eq_pow_finrank (K := K) (V := (W ⊔ I).dualAnnihilator), ← SetLike.coe_sort_coe,
      Nat.card_coe_set_eq]
    refine Set.ncard_le_ncard_of_injOn (fun s => s - s0) ?_ (fun s _ s' _ e => sub_left_injective e)
    rintro s ⟨k, h', m⟩
    have q := (shown_eq_iff t s0 s).1 (h'.trans h0.symm)
    simp only [SetLike.mem_coe]
    rw [Submodule.dualAnnihilator_sup_eq, Submodule.dualAnnihilator_sup_eq]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rw [SetLike.mem_coe, Submodule.mem_dualAnnihilator]
      intro v hv
      induction hv using Submodule.span_induction with
      | mem v hv => simp [q v hv]
      | zero => simp
      | add v u _ _ i j => rw [map_add, i, j, add_zero]
      | smul c v _ i => rw [map_smul, i, smul_zero]
    · rw [SetLike.mem_coe, Submodule.mem_dualAnnihilator]
      rintro _ ⟨x, hx, rfl⟩
      simp [k x hx, k0 x hx]
    · rw [SetLike.mem_coe, Submodule.mem_dualAnnihilator]
      rintro _ ⟨u, rfl⟩
      have := LinearMap.congr_fun (m.trans m0.symm) u
      simpa [message, sub_eq_zero] using this
  have big : Nat.card K ^ finrank K W.dualAnnihilator
      ≤ {s : Dual K (M × A) | Given X x0 s ∧ t.shown s = h}.ncard := by
    rw [← Module.natCard_eq_pow_finrank (K := K) (V := W.dualAnnihilator), ← SetLike.coe_sort_coe,
      Nat.card_coe_set_eq]
    refine Set.ncard_le_ncard_of_injOn (fun d => s0 + d) ?_ (fun s _ s' _ e => add_right_injective _ e)
    intro d hd'
    rw [SetLike.mem_coe, Submodule.mem_dualAnnihilator] at hd'
    refine ⟨fun x hx => ?_, ?_⟩
    · have : d (0, x) = 0 := hd' _ (Submodule.mem_sup_right ⟨x, hx, rfl⟩)
      simp [k0 x hx, this]
    · rw [← h0, shown_eq_iff]
      intro v hv
      simp [hd' v (Submodule.mem_sup_left (Submodule.subset_span hv))]
  calc _ ≤ Nat.card K ^ finrank K (W ⊔ I).dualAnnihilator * Nat.card K ^ n := Nat.mul_le_mul_right _ small
    _ = Nat.card K ^ (finrank K (W ⊔ I).dualAnnihilator + n) := (pow_add _ _ _).symm
    _ ≤ Nat.card K ^ finrank K W.dualAnnihilator := Nat.pow_le_pow_right Nat.card_pos r
    _ ≤ _ := big

/-- there are `q^(2n)` messages for each state of the supplies -/
theorem all_states (hd : finrank K M = 2 * n) (X : Submodule K A) (x0 : Dual K A) :
    {s : Dual K (M × A) | Given X x0 s}.ncard
      = Nat.card K ^ (2 * n) * {y : Dual K A | ∀ x ∈ X, y x = x0 x}.ncard := by
  have : Finite (Dual K A) := Module.finite_of_finite K
  have : Finite (Dual K M) := Module.finite_of_finite K
  rw [← hd, ← Subspace.dual_finrank_eq, ← Module.natCard_eq_pow_finrank, ← Set.ncard_univ,
    ← Set.ncard_prod]
  refine Set.ncard_congr (fun s _ => (s.comp (LinearMap.inl K M A), s.comp (LinearMap.inr K M A))) ?_ ?_ ?_
  · intro s hs; exact ⟨Set.mem_univ _, fun x hx => hs x hx⟩
  · intro s s' _ _ e
    rw [Prod.mk.injEq] at e
    exact LinearMap.prod_ext e.1 e.2
  · rintro ⟨m, y⟩ ⟨-, hy⟩
    refine ⟨m.coprod y, fun x hx => ?_, by simp⟩
    simpa using hy x hx

/-- **Statement 3.** `q` digit values, `2n` message digits, known supply digits with values `x0`, any
plan whose branches ask compatible digits, any rule `G` that names a message from what was shown (it may
depend on `x0`). Averaged over the unknown part of the supplies, `G` names at most `q^n` of the
`q^(2n)` messages. -/
theorem names (w : LinearMap.BilinForm K M) (hn : w.Nondegenerate)
    (hd : finrank K M = 2 * n) (a : LinearMap.BilinForm K A) (X : Submodule K A) (hX : Compatible a X)
    (x0 : Dual K A) (t : Plan K (M × A))
    (ht : ∀ s, Given X x0 s → Compatible (pair w a) (Submodule.span K (t.asked s)))
    (G : List K → Dual K M) :
    {s | Given X x0 s ∧ G (t.shown s) = message s}.ncard
      ≤ Nat.card K ^ n * {y : Dual K A | ∀ x ∈ X, y x = x0 x}.ncard := by
  classical
  have : Finite (Dual K (M × A)) := Module.finite_of_finite K
  have := Fintype.ofFinite (Dual K (M × A))
  let Ω : Finset (Dual K (M × A)) := univ.filter (Given X x0)
  let R := Ω.filter fun s => G (t.shown s) = message s
  have cR : {s | Given X x0 s ∧ G (t.shown s) = message s}.ncard = R.card := by
    rw [← Set.ncard_coe_finset]; congr 1; ext s; simp [R, Ω]
  have cΩ : {s : Dual K (M × A) | Given X x0 s}.ncard = Ω.card := by
    rw [← Set.ncard_coe_finset]; congr 1; ext s; simp [Ω]
  have main : R.card * Nat.card K ^ n ≤ Ω.card := by
    rw [Finset.card_eq_sum_card_fiberwise (s := R) (t := Ω.image t.shown) (f := t.shown)
        fun s hs => Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_filter.1 hs).1),
      Finset.card_eq_sum_card_fiberwise (s := Ω) (t := Ω.image t.shown) (f := t.shown)
        fun s hs => Finset.mem_coe.2 (Finset.mem_image_of_mem _ hs), Finset.sum_mul]
    refine Finset.sum_le_sum fun h _ => ?_
    have := after_history w hn hd a X hX x0 t ht h (G h)
    convert! this using 2
    · rw [← Set.ncard_coe_finset]; congr 1; ext s
      simp only [R, Ω, Finset.coe_filter, Finset.mem_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨⟨h1, h2⟩, rfl⟩; exact ⟨h1, rfl, h2.symm⟩
      · rintro ⟨h1, rfl, h2⟩; exact ⟨⟨h1, h2.symm⟩, rfl⟩
    · rw [← Set.ncard_coe_finset]; congr 1; ext s; simp [Ω]
  rw [← cΩ, all_states hd, two_mul, pow_add, mul_assoc, mul_comm R.card] at main
  rw [cR]
  exact Nat.le_of_mul_le_mul_left main (Nat.pow_pos Nat.card_pos)

end Count

/-! ## Controls: one pair `(x, p)` as message, one pair as supply -/

/-- the usual pairing of `(x, p)` -/
def cell : LinearMap.BilinForm K (K × K) :=
  LinearMap.mk₂ K (fun v u => v.1 * u.2 - v.2 * u.1) (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)

/-- `cell` meets the hypotheses of the limit, with `n = 1` -/
theorem cell_ok : (cell (K := K)).IsAlt ∧ (cell (K := K)).Nondegenerate ∧ finrank K (K × K) = 2 * 1 := by
  have alt : (cell (K := K)).IsAlt := fun v => by simp [cell]; ring
  refine ⟨alt, ?_, by simp⟩
  have l : ∀ v : K × K, (∀ u, cell v u = 0) → v = 0 := fun v h => by
    have h1 := h (0, 1); have h2 := h (1, 0)
    simp [cell] at h1 h2
    exact Prod.ext h1 h2
  exact ⟨l, fun u h => l u fun v => by rw [← alt.neg_eq, h, neg_zero]⟩

/-- the two combined digits `x + x'` and `p - p'` -/
def both : Submodule K ((K × K) × (K × K)) where
  carrier := {v | v.2 = (v.1.1, -v.1.2)}
  add_mem' := by
    intro v u hv hu
    simp only [Set.mem_ofPred_eq] at *
    simp [hv, hu, add_comm]
  zero_mem' := by simp; rfl
  smul_mem' := by
    intro c v hv
    simp only [Set.mem_ofPred_eq] at *
    simp [hv]

/-- **Control.** Read `x + x'` and `p - p'`; they are compatible. If the supply's pair is fully known
(`X` = everything, not compatible), the whole message is known: 2 of 2 digits, not 1. -/
theorem control_known_pair :
    Compatible (pair cell cell) (both (K := K)) ∧ known (both (K := K)) ⊤ = ⊤ := by
  constructor
  · intro v hv u hu
    change v.2 = _ at hv
    change u.2 = _ at hu
    rw [pair_apply, hv, hu]; simp [cell]
  · rw [eq_top_iff]
    intro m _
    rw [mem_known]
    exact ⟨(m, (m.1, -m.2)), rfl, -(m.1, -m.2), trivial, by simp; rfl⟩

/-- With the supply's `x'` alone known, one digit of the message is known: the bound is reached. -/
theorem control_reached :
    (1, 0) ∈ known (both (K := K)) (Submodule.span K {(1, 0)}) := by
  rw [mem_known]
  exact ⟨((1, 0), (1, 0)), by change _ = _; simp, -(1, 0),
    Submodule.neg_mem _ (Submodule.subset_span rfl), by simp; rfl⟩

/-- Warning about counting HISTORIES. The same two readings show different histories for every two
messages when the supply's state is held fixed: `q^2`, not `q`. So `q^n` holds for messages named, not
for the number of histories at one fixed (unknown) state of the supplies. -/
theorem control_histories (s s' : Dual K ((K × K) × (K × K)))
    (sup : ∀ y, s (0, y) = s' (0, y)) (same : ∀ v ∈ both (K := K), s v = s' v) : s = s' := by
  refine LinearMap.prod_ext (LinearMap.ext fun m => ?_) (LinearMap.ext sup)
  have h := same (m, (m.1, -m.2)) rfl
  have e : ((m, (m.1, -m.2)) : (K × K) × (K × K)) = (m, 0) + (0, (m.1, -m.2)) := by simp
  rw [e, map_add, map_add, sup] at h
  exact add_right_cancel h

end Limit

#print axioms Limit.known_compatible
#print axioms Limit.known_half
#print axioms Limit.pulled_back
#print axioms Limit.after_history
#print axioms Limit.names
#print axioms Limit.cell_ok
#print axioms Limit.control_known_pair
#print axioms Limit.control_reached
#print axioms Limit.control_histories
