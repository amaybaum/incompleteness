import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Pi
import Mathlib.FieldTheory.Finiteness
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination

/-! # Law KICK keeps the limit: its digit part, for every plan steered by facts -/
namespace Kick
open Finset Module

/-! ## 1. The law -/
section Law
variable {K J T : Type*} [Field K] [DecidableEq J] [DecidableEq T]

/-- What is there: pairs `(x, p)` in the slots `J` (record cells and probes, one kind only) and the one
digit in every token of `T`. -/
abbrev Now (K J T : Type*) := (J → K × K) × (T → K)

/-- gate on two pairs: `x_a += α x_b + β p_b`, `x_b += β p_a`, `p_b -= α p_a` -/
def gate (a b : J) (α β : K) (z : J → K × K) : J → K × K := fun j =>
  ((z j).1 + (if j = a then α * (z b).1 + β * (z b).2 else 0) + (if j = b then β * (z a).2 else 0),
   (z j).2 - if j = b then α * (z a).2 else 0)

/-- turn of one pair: `x -> p`, `p -> -x` -/
def turn (a : J) (z : J → K × K) : J → K × K := fun j => if j = a then ((z j).2, -(z j).1) else z j

/-- shift of one pair by given amounts -/
def shift (a : J) (c : K × K) (z : J → K × K) : J → K × K := fun j => if j = a then z j + c else z j

/-- the exchange in a showing: `p` of the pair and the token's digit change places; `x` stays -/
def swapIn (i : J) (k : T) (z : Now K J T) : Now K J T :=
  (fun j => if j = i then ((z.1 j).1, z.2 k) else z.1 j, fun l => if l = k then (z.1 i).2 else z.2 l)

/-- A plan of the insiders: what happens next may depend in any way on all digits shown before.
Nothing is asked of the plan; it may also try to use a token twice. -/
inductive Plan (K J T : Type*)
  | stop
  | gate (a b : J) (ne : a ≠ b) (α β : K) (next : Plan K J T)
  | turn (a : J) (next : Plan K J T)
  | shift (a : J) (c : K × K) (next : Plan K J T)
  | shows (i : J) (k : T) (next : K → Plan K J T)

/-- **The history of facts.** `used`: the tokens with count not 0. A showing with a fresh token makes
`x` a fact and exchanges `p` with the token's digit; a used token does nothing, for ever. -/
def run : Plan K J T → Finset T → Now K J T → List K
  | .stop, _, _ => []
  | .gate a b _ α β next, used, z => run next used (gate a b α β z.1, z.2)
  | .turn a next, used, z => run next used (turn a z.1, z.2)
  | .shift a c next, used, z => run next used (shift a c z.1, z.2)
  | .shows i k next, used, z =>
    if k ∈ used then run (next 0) used z
    else (z.1 i).1 :: run (next (z.1 i).1) (insert k used) (swapIn i k z)

end Law

/-! ## 2. Digits of the start as vectors -/
variable {K : Type*} [Field K]

section Space
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- a combined digit of the pairs in `I` -/
abbrev Dig (K I : Type*) := I → K × K

def ex (i : I) : Dig K I := Pi.single i (1, 0)
def ep (i : I) : Dig K I := Pi.single i (0, 1)

def cell : LinearMap.BilinForm K (K × K) :=
  LinearMap.mk₂ K (fun v u => v.1 * u.2 - v.2 * u.1) (by intros; simp; ring) (by intros; simp; ring)
    (by intros; simp; ring) (by intros; simp; ring)

/-- the pairing -/
def form : LinearMap.BilinForm K (Dig K I) :=
  ∑ i, (cell (K := K)).compl₁₂ (LinearMap.proj i) (LinearMap.proj i)

omit [DecidableEq I] in
theorem form_apply (v u : Dig K I) : form v u = ∑ i, ((v i).1 * (u i).2 - (v i).2 * (u i).1) := by
  simp [form, cell, LinearMap.sum_apply]

omit [DecidableEq I] in
theorem form_alt (v : Dig K I) : form v v = 0 := by
  rw [form_apply]; exact Finset.sum_eq_zero fun i _ => by ring

omit [DecidableEq I] in
theorem form_neg (v u : Dig K I) : form u v = -form v u := by
  rw [form_apply, form_apply, ← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun i _ => by ring

theorem form_ex (v : Dig K I) (i : I) : form v (ex i) = -(v i).2 := by
  rw [form_apply, Finset.sum_eq_single i]
  · simp [ex]
  · intro j _ h; simp [ex, h]
  · simp

theorem form_ep (v : Dig K I) (i : I) : form v (ep i) = (v i).1 := by
  rw [form_apply, Finset.sum_eq_single i]
  · simp [ep]
  · intro j _ h; simp [ep, h]
  · simp

/-- the state in which pair `i` has the values `z i` -/
def val (z : Dig K I) : Dual K (Dig K I) :=
  ∑ i, ((z i).1 • LinearMap.fst K K K + (z i).2 • LinearMap.snd K K K).comp (LinearMap.proj i)

omit [DecidableEq I] in
theorem val_apply (z v : Dig K I) : val z v = ∑ i, ((z i).1 * (v i).1 + (z i).2 * (v i).2) := by
  simp [val, LinearMap.sum_apply]

theorem val_ex (z : Dig K I) (i : I) : val z (ex i) = (z i).1 := by
  rw [val_apply, Finset.sum_eq_single i]
  · simp [ex]
  · intro j _ h; simp [ex, h]
  · simp

theorem val_ep (z : Dig K I) (i : I) : val z (ep i) = (z i).2 := by
  rw [val_apply, Finset.sum_eq_single i]
  · simp [ep]
  · intro j _ h; simp [ep, h]
  · simp

theorem ext_e {E : Type*} [AddCommGroup E] [Module K E] {s s' : Dig K I →ₗ[K] E}
    (h : ∀ i, s (ex i) = s' (ex i)) (h' : ∀ i, s (ep i) = s' (ep i)) : s = s' := by
  refine LinearMap.pi_ext' fun i => LinearMap.prod_ext (LinearMap.ext_ring ?_) (LinearMap.ext_ring ?_)
  · simpa [ex] using h i
  · simpa [ep] using h' i

/-- keeps the pairing -/
def Keeps (g : Dig K I →ₗ[K] Dig K I) : Prop := ∀ v u, form (g v) (g u) = form v u

/-- the gate, seen backwards: which old digit a new digit was. `y`, `z` compatible. -/
def gateBack (y z : Dig K I) : Dig K I →ₗ[K] Dig K I :=
  LinearMap.id + (form.flip z).smulRight y + (form.flip y).smulRight z

omit [DecidableEq I] in
theorem gateBack_apply (y z v : Dig K I) : gateBack y z v = v + form v z • y + form v y • z := rfl

omit [DecidableEq I] in
theorem gateBack_keeps (y z : Dig K I) (h : form y z = 0) : Keeps (gateBack y z) := by
  intro v u
  have h' : form z y = 0 := by rw [form_neg, h, neg_zero]
  simp only [gateBack_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    form_alt, h, h', form_neg u y, form_neg u z]
  rw [form_neg y u, form_neg z u]; ring

/-- the turn seen backwards -/
def turnBack (a : I) : Dig K I →ₗ[K] Dig K I where
  toFun v i := if i = a then (-(v i).2, (v i).1) else v i
  map_add' v u := by funext i; by_cases h : i = a <;> simp [h, add_comm]
  map_smul' c v := by funext i; by_cases h : i = a <;> simp [h]

theorem turnBack_keeps (a : I) : Keeps (K := K) (turnBack a) := by
  intro v u
  rw [form_apply, form_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h : i = a <;> simp [turnBack, h] ; ring

/-- two pairs change places -/
def placeBack (σ : Equiv.Perm I) : Dig K I →ₗ[K] Dig K I := LinearMap.funLeft K (K × K) σ

omit [DecidableEq I] in
theorem placeBack_keeps (σ : Equiv.Perm I) : Keeps (K := K) (placeBack σ) := by
  intro v u
  rw [form_apply, form_apply]
  exact Equiv.sum_comp σ fun i => (v i).1 * (u i).2 - (v i).2 * (u i).1

omit [Fintype I] in
theorem placeBack_single (σ : Equiv.Perm I) (i : I) (c : K × K) :
    placeBack σ (Pi.single i c) = Pi.single (σ.symm i) c := by
  funext j
  simp only [placeBack, LinearMap.funLeft_apply, Pi.single_apply, Equiv.eq_symm_apply]

end Space

/-! ## 3. Along every branch the shown digits are compatible -/
section Branch
variable {J T : Type*} [Fintype J] [DecidableEq J] [Fintype T] [DecidableEq T]

abbrev Pull (K J T : Type*) [Field K] := Dig K (J ⊕ T) →ₗ[K] Dig K (J ⊕ T)

/-- what the gate `(a, b, α, β)` is, seen backwards -/
def gB (a b : J) (α β : K) : Pull K J T :=
  gateBack (α • ex (.inl b) + β • ep (.inl b)) (ep (.inl a))

/-- The digits of the start that are shown in the state `s`. `Φ`: which digit of the start a present
digit is; `off`: the amount by which it is shifted, a function of the facts. -/
def asked : Plan K J T → Finset T → Pull K J T → (J → K × K) → Dual K (Dig K (J ⊕ T)) → Set (Dig K (J ⊕ T))
  | .stop, _, _, _, _ => ∅
  | .gate a b _ α β next, used, Φ, off, s => asked next used (Φ ∘ₗ gB a b α β) (gate a b α β off) s
  | .turn a next, used, Φ, off, s => asked next used (Φ ∘ₗ turnBack (.inl a)) (turn a off) s
  | .shift a c next, used, Φ, off, s => asked next used Φ (shift a c off) s
  | .shows i k next, used, Φ, off, s =>
    if k ∈ used then asked (next 0) used Φ off s
    else insert (Φ (ex (.inl i))) (asked (next (s (Φ (ex (.inl i))) + (off i).1)) (insert k used)
      (Φ ∘ₗ placeBack (Equiv.swap (.inl i) (.inr k)))
      (fun j => if j = i then (s (Φ (ex (.inl i))) + (off i).1, 0) else off j) s)

theorem gB_keeps (a b : J) (h : a ≠ b) (α β : K) : Keeps (gB (T := T) a b α β) := by
  refine gateBack_keeps _ _ ?_
  rw [form_ep]
  simp [ex, ep, h]

omit [Fintype J] [Fintype T] in
theorem ent (j l : J) : ((ex (.inl j) : Dig K (J ⊕ T)) (.inl l)).1 = (if j = l then 1 else 0) ∧
    ((ex (.inl j) : Dig K (J ⊕ T)) (.inl l)).2 = 0 ∧ ((ep (.inl j) : Dig K (J ⊕ T)) (.inl l)).1 = 0 ∧
    ((ep (.inl j) : Dig K (J ⊕ T)) (.inl l)).2 = if j = l then 1 else 0 := by
  by_cases h : j = l
  · subst h; simp [ex, ep]
  · simp [ex, ep, h, Ne.symm h]

theorem gB_token (a b : J) (α β : K) (k : T) : gB a b α β (ex (.inr k)) = ex (.inr k) ∧
    gB a b α β (ep (.inr k)) = ep (.inr k) := by
  constructor <;> rw [gB, gateBack_apply, form_ep, map_add, map_smul, map_smul, form_ep, form_ex] <;>
    simp [ex, ep]

/-- the shown digits all stand, in one pairing-keeping picture, in the `x` places of tokens -/
theorem asked_in_tokens (t : Plan K J T) : ∀ (used : Finset T) (Φ : Pull K J T) (off : J → K × K)
    (s : Dual K (Dig K (J ⊕ T))), Keeps Φ → ∃ Ψ : Pull K J T, Keeps Ψ ∧
      asked t used Φ off s ∪ (fun k => Φ (ex (.inr k))) '' (used : Set T)
        ⊆ Set.range fun k : T => Ψ (ex (.inr k)) := by
  induction t with
  | stop =>
    intro used Φ off s h
    exact ⟨Φ, h, by rintro _ (h | ⟨k, -, rfl⟩); exacts [absurd h (by simp [asked]), ⟨k, rfl⟩]⟩
  | gate a b ne α β next ih =>
    intro used Φ off s h
    obtain ⟨Ψ, h1, h2⟩ := ih used (Φ ∘ₗ gB a b α β) (gate a b α β off) s
      fun v u => (h _ _).trans (gB_keeps a b ne α β v u)
    refine ⟨Ψ, h1, ?_⟩
    simpa only [LinearMap.comp_apply, (gB_token a b α β _).1, asked] using h2
  | turn a next ih =>
    intro used Φ off s h
    obtain ⟨Ψ, h1, h2⟩ := ih used (Φ ∘ₗ turnBack (.inl a)) (turn a off) s
      fun v u => (h _ _).trans (turnBack_keeps _ v u)
    refine ⟨Ψ, h1, ?_⟩
    have e : ∀ k : T, turnBack (K := K) (.inl a) (ex (.inr k)) = ex (.inr k : J ⊕ T) := by
      intro k; funext i; by_cases hi : i = .inl a <;> simp [turnBack, ex, hi]
    simpa only [LinearMap.comp_apply, e, asked] using h2
  | shift a c next ih => intro used Φ off s h; exact ih used Φ (shift a c off) s h
  | shows i k next ih =>
    intro used Φ off s h
    by_cases hk : k ∈ used
    · simpa only [asked, if_pos hk] using ih 0 used Φ off s h
    · obtain ⟨Ψ, h1, h2⟩ := ih (s (Φ (ex (.inl i))) + (off i).1) (insert k used)
        (Φ ∘ₗ placeBack (Equiv.swap (.inl i) (.inr k)))
        (fun j => if j = i then (s (Φ (ex (.inl i))) + (off i).1, 0) else off j) s
        fun v u => (h _ _).trans (placeBack_keeps _ v u)
      refine ⟨Ψ, h1, ?_⟩
      have e1 : placeBack (K := K) (Equiv.swap (.inl i) (.inr k)) (ex (.inr k)) = ex (.inl i : J ⊕ T) := by
        rw [ex, placeBack_single, Equiv.symm_swap, Equiv.swap_apply_right, ex]
      have e2 : ∀ l : T, l ≠ k → placeBack (K := K) (Equiv.swap (.inl i) (.inr k)) (ex (.inr l))
          = ex (.inr l : J ⊕ T) := by
        intro l hl
        rw [ex, placeBack_single, Equiv.symm_swap, Equiv.swap_apply_of_ne_of_ne (by simp) (by simpa using hl)]
      rw [asked, if_neg hk]
      rintro v (hv | ⟨l, hl, rfl⟩)
      · rcases hv with rfl | hv
        · exact h2 (Or.inr ⟨k, by simp, by simp only [LinearMap.comp_apply, e1]⟩)
        · exact h2 (Or.inl hv)
      · have : l ≠ k := fun e => hk (e ▸ hl)
        exact h2 (Or.inr ⟨l, by simp only [coe_insert, Set.mem_insert_iff]; exact Or.inr hl,
          by simp only [LinearMap.comp_apply, e2 l this]⟩)

/-- all digits of `L` are compatible with each other -/
def Compatible {E : Type*} [AddCommGroup E] [Module K E] (w : LinearMap.BilinForm K E)
    (L : Submodule K E) : Prop := ∀ v ∈ L, ∀ u ∈ L, w v u = 0

theorem compatible_span {E : Type*} [AddCommGroup E] [Module K E] (w : LinearMap.BilinForm K E)
    (S : Set E) (h : ∀ v ∈ S, ∀ u ∈ S, w v u = 0) : Compatible w (Submodule.span K S) := by
  intro v hv u hu
  induction hv using Submodule.span_induction with
  | mem v hv =>
    induction hu using Submodule.span_induction with
    | mem u hu => exact h v hv u hu
    | zero => simp
    | add a b _ _ i j => rw [map_add, i, j, add_zero]
    | smul c a _ i => rw [map_smul, i, smul_zero]
  | zero => simp
  | add a b _ _ i j => rw [map_add, LinearMap.add_apply, i, j, add_zero]
  | smul c a _ i => rw [map_smul, LinearMap.smul_apply, i, smul_zero]

/-- **Every plan, every branch: the shown digits are digits of the start that are compatible.** -/
theorem asked_compatible (t : Plan K J T) (Φ : Pull K J T) (hΦ : Keeps Φ) (off : J → K × K)
    (s : Dual K (Dig K (J ⊕ T))) : Compatible form (Submodule.span K (asked t ∅ Φ off s)) := by
  obtain ⟨Ψ, h1, h2⟩ := asked_in_tokens t ∅ Φ off s hΦ
  refine compatible_span _ _ fun v hv u hu => ?_
  obtain ⟨k, rfl⟩ := h2 (Or.inl hv)
  obtain ⟨l, rfl⟩ := h2 (Or.inl hu)
  change form (Ψ _) (Ψ _) = 0
  rw [h1, form_ex]
  by_cases h : l = k <;> simp [ex, h]

/-- the present values are the digits `Φ` of the start plus the shifts; fresh tokens untouched -/
def Fits (used : Finset T) (Φ : Pull K J T) (off : J → K × K) (s : Dual K (Dig K (J ⊕ T)))
    (z : Now K J T) : Prop :=
  (∀ j, z.1 j = (s (Φ (ex (.inl j))) + (off j).1, s (Φ (ep (.inl j))) + (off j).2)) ∧
  ∀ k ∉ used, z.2 k = s (Φ (ep (.inr k))) ∧ s (Φ (ex (.inr k))) = 0

/-- **The history fixes exactly the values of the asked digits.** -/
theorem run_eq_iff (t : Plan K J T) : ∀ (used : Finset T) (Φ : Pull K J T) (off : J → K × K)
    (s s' : Dual K (Dig K (J ⊕ T))) (z z' : Now K J T), Fits used Φ off s z → Fits used Φ off s' z' →
      (run t used z' = run t used z ↔ ∀ v ∈ asked t used Φ off s, s' v = s v) := by
  induction t with
  | stop => intros; simp [run, asked]
  | gate a b ne α β next ih =>
    intro used Φ off s s' z z' h h'
    have fit : ∀ (s : Dual K (Dig K (J ⊕ T))) (z : Now K J T), Fits used Φ off s z →
        Fits used (Φ ∘ₗ gB a b α β) (gate a b α β off) s (gate a b α β z.1, z.2) := by
      rintro s z ⟨h1, h2⟩
      refine ⟨fun j => ?_, fun k hk => ?_⟩
      · have x : gB a b α β (ex (.inl j)) = (ex (.inl j) : Dig K (J ⊕ T))
            + (if j = a then α • ex (.inl b) + β • ep (.inl b) else 0)
            + (if j = b then β • ep (.inl a) else 0) := by
          rw [gB, gateBack_apply, form_ep, map_add, map_smul, map_smul, form_ep, form_ex]
          simp only [fun j l => (ent (K := K) (J := J) (T := T) j l).1, fun j l => (ent (K := K) (J := J) (T := T) j l).2.1,
            fun j l => (ent (K := K) (J := J) (T := T) j l).2.2.1, fun j l => (ent (K := K) (J := J) (T := T) j l).2.2.2]
          by_cases ja : j = a <;> by_cases jb : j = b <;> simp [ja, jb, ne, Ne.symm ne]
        have p : gB a b α β (ep (.inl j)) = (ep (.inl j) : Dig K (J ⊕ T))
            - (if j = b then α • ep (.inl a) else 0) := by
          rw [gB, gateBack_apply, form_ep, map_add, map_smul, map_smul, form_ep, form_ex]
          simp only [fun j l => (ent (K := K) (J := J) (T := T) j l).1, fun j l => (ent (K := K) (J := J) (T := T) j l).2.1,
            fun j l => (ent (K := K) (J := J) (T := T) j l).2.2.1, fun j l => (ent (K := K) (J := J) (T := T) j l).2.2.2]
          by_cases jb : j = b <;> simp [jb, sub_eq_add_neg]
        simp only [gate, h1, LinearMap.comp_apply, x, p]
        by_cases ja : j = a
        · have jb : j ≠ b := fun e => ne (ja.symm.trans e)
          simp only [if_pos ja, if_neg jb, map_add, map_smul, smul_eq_mul, sub_zero, add_zero]
          exact Prod.ext (by ring) rfl
        · by_cases jb : j = b
          · simp only [if_neg ja, if_pos jb, map_add, map_sub, map_smul, smul_eq_mul, add_zero]
            exact Prod.ext (by ring) (by ring)
          · simp only [if_neg ja, if_neg jb, add_zero, sub_zero]
      · simp only [LinearMap.comp_apply, gB_token]; exact h2 k hk
    exact ih used _ _ s s' _ _ (fit s z h) (fit s' z' h')
  | turn a next ih =>
    intro used Φ off s s' z z' h h'
    have fit : ∀ (s : Dual K (Dig K (J ⊕ T))) (z : Now K J T), Fits used Φ off s z →
        Fits used (Φ ∘ₗ turnBack (.inl a)) (turn a off) s (turn a z.1, z.2) := by
      rintro s z ⟨h1, h2⟩
      have x : ∀ i : J ⊕ T, turnBack (K := K) (.inl a) (ex i)
          = if i = .inl a then ep i else ex i := by
        intro i; funext l
        by_cases hi : i = .inl a <;> by_cases hl : l = .inl a <;>
          simp [turnBack, ex, ep, hi, hl, Pi.single_apply, eq_comm]
        rfl
      have p : ∀ i : J ⊕ T, turnBack (K := K) (.inl a) (ep i)
          = if i = .inl a then -ex i else ep i := by
        intro i; funext l
        by_cases hi : i = .inl a <;> by_cases hl : l = .inl a <;>
          simp [turnBack, ex, ep, hi, hl, Pi.single_apply, eq_comm]
        rfl
      refine ⟨fun j => ?_, fun k hk => ?_⟩
      · simp only [turn, h1, LinearMap.comp_apply, x, p]
        by_cases ja : j = a <;> simp [ja]; ring
      · simpa only [LinearMap.comp_apply, x, p, reduceCtorEq, if_false] using h2 k hk
    exact ih used _ _ s s' _ _ (fit s z h) (fit s' z' h')
  | shift a c next ih =>
    intro used Φ off s s' z z' h h'
    have fit : ∀ (s : Dual K (Dig K (J ⊕ T))) (z : Now K J T), Fits used Φ off s z →
        Fits used Φ (shift a c off) s (shift a c z.1, z.2) := by
      rintro s z ⟨h1, h2⟩
      refine ⟨fun j => ?_, h2⟩
      simp only [shift, h1]
      by_cases ja : j = a <;> simp [ja, Prod.ext_iff, add_assoc]
    exact ih used _ _ s s' _ _ (fit s z h) (fit s' z' h')
  | shows i k next ih =>
    intro used Φ off s s' z z' h h'
    by_cases hk : k ∈ used
    · simpa only [run, asked, if_pos hk] using ih 0 used Φ off s s' z z' h h'
    · have vz : (z.1 i).1 = s (Φ (ex (.inl i))) + (off i).1 := by rw [h.1]
      have vz' : (z'.1 i).1 = s' (Φ (ex (.inl i))) + (off i).1 := by rw [h'.1]
      simp only [run, asked, if_neg hk, List.cons.injEq, Set.mem_insert_iff, forall_eq_or_imp, vz, vz',
        add_left_inj]
      refine and_congr_right fun e => ?_
      rw [e]
      have fit : ∀ (s1 : Dual K (Dig K (J ⊕ T))) (z : Now K J T), Fits used Φ off s1 z →
          s1 (Φ (ex (.inl i))) = s (Φ (ex (.inl i))) →
          Fits (insert k used) (Φ ∘ₗ placeBack (Equiv.swap (.inl i) (.inr k)))
            (fun j => if j = i then (s (Φ (ex (.inl i))) + (off i).1, 0) else off j) s1 (swapIn i k z) := by
        rintro s1 z ⟨h1, h2⟩ e
        have x : ∀ l c, placeBack (K := K) (Equiv.swap (.inl i : J ⊕ T) (.inr k)) (Pi.single l c)
            = Pi.single (Equiv.swap (.inl i) (.inr k) l) c := fun l c => by
          rw [placeBack_single, Equiv.symm_swap]
        refine ⟨fun j => ?_, fun l hl => ?_⟩
        · simp only [LinearMap.comp_apply, swapIn]
          by_cases ji : j = i
          · subst ji
            have a1 := (h2 k hk).1; have a2 := (h2 k hk).2
            simp only [ex, ep] at a1 a2 e ⊢
            simp [x, a1, a2, h1, ex, e]
          · have q : Equiv.swap (.inl i : J ⊕ T) (.inr k) (.inl j) = .inl j :=
              Equiv.swap_apply_of_ne_of_ne (by simpa using ji) (by simp)
            simp only [if_neg ji, h1, ex, ep, x, q]
        · simp only [Finset.mem_insert, not_or] at hl
          have q : Equiv.swap (.inl i : J ⊕ T) (.inr k) (.inr l) = .inr l :=
            Equiv.swap_apply_of_ne_of_ne (by simp) (by simpa using hl.1)
          have := h2 l hl.2
          simp only [LinearMap.comp_apply, swapIn, if_neg hl.1, ex, ep, x, q] at this ⊢
          exact this
      exact ih _ _ _ _ s s' _ _ (fit s z h rfl) (fit s' z' h' e)

end Branch

/-! ## 4. Counting, for any way of getting histories -/
section Count
variable {E M : Type*} [AddCommGroup E] [Module K E] [AddCommGroup M] [Module K M]
  [FiniteDimensional K E] [FiniteDimensional K M] [Finite K] {n : ℕ}

omit [FiniteDimensional K E] [Finite K] in
/-- read digits compatible, known digits compatible and without part in the message: at most `n` of the
`2n` message digits are known -/
theorem known_half (b : LinearMap.BilinForm K E) (w : LinearMap.BilinForm K M) (i : M →ₗ[K] E)
    (hw : ∀ m m', b (i m) (i m') = w m m') (hn : w.Nondegenerate) (hd : finrank K M = 2 * n)
    (L X : Submodule K E) (hL : Compatible b L) (hX : Compatible b X)
    (hMX : ∀ m, ∀ x ∈ X, b (i m) x = 0 ∧ b x (i m) = 0) : finrank K ((L ⊔ X).comap i) ≤ n := by
  have comp : Compatible w ((L ⊔ X).comap i) := by
    intro m hm m' hm'
    obtain ⟨l, hl, x, hx, e⟩ := Submodule.mem_sup.1 (Submodule.mem_comap.1 hm)
    obtain ⟨l', hl', x', hx', e'⟩ := Submodule.mem_sup.1 (Submodule.mem_comap.1 hm')
    have h := hL l hl l' hl'
    rw [eq_sub_of_add_eq e, eq_sub_of_add_eq e'] at h
    simpa [hX x hx x' hx', (hMX m x' hx').1, (hMX m' x hx).2, hw] using h
  have le : (L ⊔ X).comap i ≤ w.orthogonal ((L ⊔ X).comap i) := fun m hm u hu => comp u hu m hm
  have h1 := Submodule.finrank_mono le
  rw [LinearMap.BilinForm.finrank_orthogonal hn] at h1
  have := Submodule.finrank_le ((L ⊔ X).comap i)
  omega

theorem after_history (b : LinearMap.BilinForm K E) (w : LinearMap.BilinForm K M) (i : M →ₗ[K] E)
    (inj : Function.Injective i) (hw : ∀ m m', b (i m) (i m') = w m m') (hn : w.Nondegenerate)
    (hd : finrank K M = 2 * n) (X : Submodule K E) (hX : Compatible b X)
    (hMX : ∀ m, ∀ x ∈ X, b (i m) x = 0 ∧ b x (i m) = 0) (Given : Dual K E → Prop)
    (hG : ∀ s, Given s → ∀ s', Given s' ↔ ∀ x ∈ X, s' x = s x)
    (hist : Dual K E → List K) (ask : Dual K E → Set E)
    (hh : ∀ s s', Given s → Given s' → (hist s' = hist s ↔ ∀ v ∈ ask s, s' v = s v))
    (ht : ∀ s, Given s → Compatible b (Submodule.span K (ask s))) (h : List K) (g : Dual K M) :
    {s | Given s ∧ hist s = h ∧ s.comp i = g}.ncard * Nat.card K ^ n
      ≤ {s | Given s ∧ hist s = h}.ncard := by
  have : Finite (Dual K E) := Module.finite_of_finite K
  rcases Set.eq_empty_or_nonempty {s | Given s ∧ hist s = h ∧ s.comp i = g} with z | ⟨s0, k0, h0, m0⟩
  · rw [z]; simp
  let W : Submodule K E := Submodule.span K (ask s0) ⊔ X
  let R := LinearMap.range i
  have r : finrank K (W ⊔ R).dualAnnihilator + n ≤ finrank K W.dualAnnihilator := by
    have h := known_half b w i hw hn hd _ X (ht s0 k0) hX hMX
    have a := Subspace.finrank_add_finrank_dualAnnihilator_eq W
    have b := Subspace.finrank_add_finrank_dualAnnihilator_eq (W ⊔ R)
    have c := Submodule.finrank_sup_add_finrank_inf_eq W R
    have d : finrank K R = 2 * n := by rw [LinearMap.finrank_range_of_inj inj, hd]
    have e : finrank K (W ⊓ R : Submodule K E) ≤ n := by
      rw [inf_comm, ← Submodule.map_comap_eq, ← (Submodule.equivMapOfInjective _ inj _).finrank_eq]
      exact h
    omega
  have small : {s | Given s ∧ hist s = h ∧ s.comp i = g}.ncard
      ≤ Nat.card K ^ finrank K (W ⊔ R).dualAnnihilator := by
    rw [← Module.natCard_eq_pow_finrank (K := K) (V := (W ⊔ R).dualAnnihilator), ← SetLike.coe_sort_coe,
      Nat.card_coe_set_eq]
    refine Set.ncard_le_ncard_of_injOn (fun s => s - s0) ?_ (fun s _ s' _ e => sub_left_injective e)
    rintro s ⟨k, h', m⟩
    have q := (hh s0 s k0 k).1 (h'.trans h0.symm)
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
      intro x hx
      simp [(hG s0 k0 s).1 k x hx]
    · rw [SetLike.mem_coe, Submodule.mem_dualAnnihilator]
      rintro _ ⟨u, rfl⟩
      have := LinearMap.congr_fun (m.trans m0.symm) u
      simpa [sub_eq_zero] using this
  have big : Nat.card K ^ finrank K W.dualAnnihilator ≤ {s | Given s ∧ hist s = h}.ncard := by
    rw [← Module.natCard_eq_pow_finrank (K := K) (V := W.dualAnnihilator), ← SetLike.coe_sort_coe,
      Nat.card_coe_set_eq]
    refine Set.ncard_le_ncard_of_injOn (fun d => s0 + d) ?_ (fun s _ s' _ e => add_right_injective _ e)
    intro d hd'
    rw [SetLike.mem_coe, Submodule.mem_dualAnnihilator] at hd'
    have G : Given (s0 + d) := (hG s0 k0 _).2 fun x hx => by simp [hd' _ (Submodule.mem_sup_right hx)]
    refine ⟨G, ?_⟩
    rw [← h0, hh s0 _ k0 G]
    intro v hv
    simp [hd' v (Submodule.mem_sup_left (Submodule.subset_span hv))]
  calc _ ≤ Nat.card K ^ finrank K (W ⊔ R).dualAnnihilator * Nat.card K ^ n := Nat.mul_le_mul_right _ small
    _ = Nat.card K ^ (finrank K (W ⊔ R).dualAnnihilator + n) := (pow_add _ _ _).symm
    _ ≤ Nat.card K ^ finrank K W.dualAnnihilator := Nat.pow_le_pow_right Nat.card_pos r
    _ ≤ _ := big

end Count

/-! ## 5. The limit for KICK -/
section Limit
variable {N H T : Type*} [Fintype N] [DecidableEq N] [Fintype H] [DecidableEq H] [Fintype T]
  [DecidableEq T]

/-- What is open at the start: both digits of the `n` message pairs, the `p` of every other pair, the
digit of every token. -/
abbrev Open (K N H T : Type*) := (N → K × K) × (H → K) × (T → K)

/-- the raw pairs; `x0`: the known `x` of the other pairs; a token counts as a pair with `x = 0` -/
def raw (x0 : H → K) (o : Open K N H T) : Dig K ((N ⊕ H) ⊕ T)
  | .inl (.inl i) => o.1 i
  | .inl (.inr h) => (x0 h, o.2.1 h)
  | .inr k => (0, o.2.2 k)

/-- The start. `C` spreads the raw pairs over the slots (a code; `C = id`: no code): slot `j` holds the
combined digits `C (ex j)`, `C (ep j)` of the raw pairs. -/
def start (C : Pull K (N ⊕ H) T) (x0 : H → K) (o : Open K N H T) : Now K (N ⊕ H) T :=
  (fun j => (val (raw x0 o) (C (ex (.inl j))), val (raw x0 o) (C (ep (.inl j)))), o.2.2)

/-- the message pairs among all pairs -/
def inM : Dig K N →ₗ[K] Dig K ((N ⊕ H) ⊕ T) where
  toFun m
    | .inl (.inl i) => m i
    | _ => 0
  map_add' m m' := by funext i; rcases i with (i | h) | k <;> simp
  map_smul' c m := by funext i; rcases i with (i | h) | k <;> simp

variable [Finite K]

/-- **KICK keeps the limit, after every history.** Any finite field, any numbers of pairs and tokens.
Start: the `x` of every pair that isn't message is known (`x0`); all else is open and evenly counted:
the message, the partner digits, the digits in the tokens. The pairs may be spread by any
pairing-keeping code `C` that leaves the tokens alone. Then for EVERY plan `t`, every history `h` of
facts and every guess `g` of the message: among the starts that show `h`, at most the fraction
`q ^ (-n)` has the message `g`. -/
theorem kick_after_history (C : Pull K (N ⊕ H) T) (hC : Keeps C)
    (hT : ∀ k, C (ex (.inr k)) = ex (.inr k) ∧ C (ep (.inr k)) = ep (.inr k)) (x0 : H → K)
    (t : Plan K (N ⊕ H) T) (h : List K) (g : N → K × K) :
    {o : Open K N H T | run t ∅ (start C x0 o) = h ∧ o.1 = g}.ncard * Nat.card K ^ Fintype.card N
      ≤ {o : Open K N H T | run t ∅ (start C x0 o) = h}.ncard := by
  classical
  let X : Submodule K (Dig K ((N ⊕ H) ⊕ T)) :=
    Submodule.span K (Set.range fun a : H ⊕ T => ex (Sum.map Sum.inr id a))
  let xs : H ⊕ T → K := Sum.elim x0 fun _ => 0
  let Given : Dual K (Dig K ((N ⊕ H) ⊕ T)) → Prop := fun s => ∀ a, s (ex (Sum.map Sum.inr id a)) = xs a
  have inj : Function.Injective fun o : Open K N H T => val (raw x0 o) := by
    intro o o' e
    have e1 : ∀ i, (raw x0 o i) = raw x0 o' i := fun i => by
      have a := LinearMap.congr_fun e (ex i); have b := LinearMap.congr_fun e (ep i)
      simp only [val_ex, val_ep] at a b
      exact Prod.ext a b
    refine Prod.ext (funext fun i => e1 (.inl (.inl i))) (Prod.ext (funext fun i => ?_) (funext fun k => ?_))
    · exact congrArg Prod.snd (e1 (.inl (.inr i)))
    · exact congrArg Prod.snd (e1 (.inr k))
  have giv : ∀ o : Open K N H T, Given (val (raw x0 o)) := by
    rintro o (a | k) <;> simp [xs, val_ex, raw]
  have sur : ∀ s, Given s → ∃ o : Open K N H T, val (raw x0 o) = s := by
    intro s hs
    refine ⟨(fun i => (s (ex (.inl (.inl i))), s (ep (.inl (.inl i)))), fun a => s (ep (.inl (.inr a))),
      fun k => s (ep (.inr k))), ext_e ?_ ?_⟩
    · rintro ((i | a) | k)
      · simp [val_ex, raw]
      · simpa [val_ex, raw, xs] using (hs (.inl a)).symm
      · simpa [val_ex, raw, xs] using (hs (.inr k)).symm
    · rintro ((i | a) | k) <;> simp [val_ep, raw]
  have fits : ∀ o : Open K N H T, Fits ∅ C 0 (val (raw x0 o)) (start C x0 o) := by
    refine fun o => ⟨fun j => by simp [start], fun k _ => ?_⟩
    rw [(hT k).1, (hT k).2, val_ex, val_ep]; exact ⟨rfl, rfl⟩
  -- the history as a function of the state
  let hist : Dual K (Dig K ((N ⊕ H) ⊕ T)) → List K := fun s =>
    if e : ∃ o : Open K N H T, val (raw x0 o) = s then run t ∅ (start C x0 e.choose) else []
  have hist_eq : ∀ o : Open K N H T, hist (val (raw x0 o)) = run t ∅ (start C x0 o) := by
    intro o
    have e : ∃ o' : Open K N H T, val (raw x0 o') = val (raw x0 o) := ⟨o, rfl⟩
    simp only [hist, dif_pos e]
    rw [inj e.choose_spec]
  have form_xx : ∀ a b : H ⊕ T, form (ex (Sum.map Sum.inr id a) : Dig K ((N ⊕ H) ⊕ T))
      (ex (Sum.map Sum.inr id b)) = 0 := by
    intro a b; rw [form_ex]; simp only [ex, Pi.single_apply]; split_ifs <;> simp
  have inM_x : ∀ (m : Dig K N) (a : H ⊕ T),
      (inM m : Dig K ((N ⊕ H) ⊕ T)) (Sum.map Sum.inr id a) = 0 := by
    rintro m (a | k) <;> rfl
  have msg : ∀ o : Open K N H T, (val (raw x0 o)).comp inM = val o.1 := by
    intro o; refine LinearMap.ext fun m => ?_
    rw [LinearMap.comp_apply, val_apply, val_apply, Fintype.sum_sum_type, Fintype.sum_sum_type]
    simp [inM, raw]
  have val_inj : ∀ u u' : Dig K N, val u = val u' → u = u' := fun u u' e => funext fun i => by
    have a := LinearMap.congr_fun e (ex i); have b := LinearMap.congr_fun e (ep i)
    simp only [val_ex, val_ep] at a b
    exact Prod.ext a b
  have nondeg : (form (K := K) (I := N)).Nondegenerate := by
    have l : ∀ v : Dig K N, (∀ u, form v u = 0) → v = 0 := fun v h => funext fun i => by
      have h1 := h (ep i); have h2 := h (ex i)
      rw [form_ep] at h1; rw [form_ex, neg_eq_zero] at h2
      exact Prod.ext h1 h2
    exact ⟨l, fun u h => l u fun v => by rw [form_neg, h, neg_zero]⟩
  have key := after_history (n := Fintype.card N) form form (inM (K := K) (N := N) (H := H) (T := T))
    (fun m m' e => funext fun i => congrFun e (.inl (.inl i)))
    (fun m m' => by
      rw [form_apply, form_apply, Fintype.sum_sum_type, Fintype.sum_sum_type]; simp [inM])
    nondeg (by simp [Module.finrank_pi_fintype, mul_comm]) X
    (compatible_span _ _ (by rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩; exact form_xx a b))
    (by
      intro m x hx
      have : form (inM m : Dig K ((N ⊕ H) ⊕ T)) x = 0 := by
        induction hx using Submodule.span_induction with
        | mem x hx => obtain ⟨a, rfl⟩ := hx; rw [form_ex, inM_x]; simp
        | zero => simp
        | add a b _ _ i j => rw [map_add, i, j, add_zero]
        | smul c a _ i => rw [map_smul, i, smul_zero]
      exact ⟨this, by rw [form_neg, this, neg_zero]⟩)
    Given
    (by
      intro s hs s'
      constructor
      · intro hs' x hx
        induction hx using Submodule.span_induction with
        | mem x hx => obtain ⟨a, rfl⟩ := hx; exact (hs' a).trans (hs a).symm
        | zero => simp
        | add a b _ _ i j => rw [map_add, map_add, i, j]
        | smul c a _ i => rw [map_smul, map_smul, i]
      · intro h a; exact (h _ (Submodule.subset_span ⟨a, rfl⟩)).trans (hs a))
    hist (fun s => asked t ∅ C 0 s)
    (by
      intro s s' hs hs'
      obtain ⟨o, rfl⟩ := sur s hs
      obtain ⟨o', rfl⟩ := sur s' hs'
      rw [hist_eq, hist_eq]
      exact run_eq_iff t ∅ C 0 _ _ _ _ (fits o) (fits o'))
    (fun s _ => asked_compatible t C hC 0 s) h (val g)
  have im : ∀ P : Dual K (Dig K ((N ⊕ H) ⊕ T)) → Prop,
      {s | Given s ∧ P s}.ncard = {o : Open K N H T | P (val (raw x0 o))}.ncard := by
    intro P
    rw [← Set.ncard_image_of_injective _ inj]
    congr 1
    ext s
    constructor
    · rintro ⟨h1, h2⟩; obtain ⟨o, rfl⟩ := sur s h1; exact ⟨o, h2, rfl⟩
    · rintro ⟨o, h, rfl⟩; exact ⟨giv o, h⟩
  rw [im, im] at key
  simp only [hist_eq, msg] at key
  have e : {o : Open K N H T | run t ∅ (start C x0 o) = h ∧ o.1 = g}
      = {o | run t ∅ (start C x0 o) = h ∧ val o.1 = val g} := by
    ext o; exact and_congr_right fun _ => ⟨fun e => by rw [e], val_inj _ _⟩
  rw [e]; exact key

/-- **The same over all starts.** Any rule `G` that names a message from the facts is right in at most
the fraction `q ^ (-n)` of all starts. (`G` and the plan may be made with `x0` in view.) -/
theorem kick_names (C : Pull K (N ⊕ H) T) (hC : Keeps C)
    (hT : ∀ k, C (ex (.inr k)) = ex (.inr k) ∧ C (ep (.inr k)) = ep (.inr k)) (x0 : H → K)
    (t : Plan K (N ⊕ H) T) (G : List K → N → K × K) :
    {o : Open K N H T | G (run t ∅ (start C x0 o)) = o.1}.ncard * Nat.card K ^ Fintype.card N
      ≤ Nat.card (Open K N H T) := by
  classical
  have := Fintype.ofFinite (Open K N H T)
  let f : Open K N H T → List K := fun o => run t ∅ (start C x0 o)
  have c1 : {o : Open K N H T | G (run t ∅ (start C x0 o)) = o.1}.ncard
      = (univ.filter fun o => G (f o) = o.1).card := by
    rw [← Set.ncard_coe_finset]; congr 1; ext o; simp [f]
  rw [c1, Nat.card_eq_fintype_card (α := Open K N H T), ← Finset.card_univ (α := Open K N H T),
    Finset.card_eq_sum_card_fiberwise (s := univ.filter fun o => G (f o) = o.1) (t := univ.image f) (f := f)
      fun o _ => Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_univ o)),
    Finset.card_eq_sum_card_fiberwise (s := (univ : Finset (Open K N H T))) (t := univ.image f) (f := f)
      fun o ho => Finset.mem_coe.2 (Finset.mem_image_of_mem _ ho), Finset.sum_mul]
  refine Finset.sum_le_sum fun h _ => ?_
  have := kick_after_history C hC hT x0 t h (G h)
  convert! this using 2
  · rw [← Set.ncard_coe_finset]; congr 1; ext o
    simp only [f, Finset.coe_filter, Finset.mem_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨h1, rfl⟩; exact ⟨rfl, h1.symm⟩
    · rintro ⟨rfl, h2⟩; exact ⟨h2.symm, rfl⟩
  · rw [← Set.ncard_coe_finset]; congr 1; ext o; simp [f]

end Limit

/-! ## 6. Controls -/

/-- Slot 0: message `(x, p)`. Slot 1: a probe `(0, r)`. Three tokens. -/
def spy : Plan K (Fin 2) (Fin 3) :=
  .shows 1 0 fun _ => .gate 1 0 (by decide) 1 0 <| .shows 1 1 fun _ => .turn 0 <|
    .shows 0 2 fun _ => .stop

/-- **Control.** The same plan shows `0`, `x`, `p - d 0`. If the digit of the FIRST token is known, both
digits of the message are facts. If it isn't, the last fact is `p` hidden by `d 0`. -/
theorem control_token (x p r : K) (d : Fin 3 → K) :
    run spy ∅ (![(x, p), (0, r)], d) = [0, x, p - d 0] := by
  simp [spy, run, swapIn, gate, turn]

omit [Field K] in
/-- **Control.** Why a used token must stay useless: the exchange done a second time at the same token
puts the partner digit back into the pair, whose `x` is a fact by then. -/
theorem control_token_returns (z : Now K (Fin 2) (Fin 3)) (i : Fin 2) (k : Fin 3) :
    swapIn i k (swapIn i k z) = z := by
  refine Prod.ext (funext fun j => ?_) (funext fun l => ?_)
  · by_cases h : j = i <;> simp [swapIn, h]
  · by_cases h : l = k <;> simp [swapIn, h]

/-- **Every contact can be undone** (a gate by the opposite gate, a turn by three more turns, a shift by
the opposite shift; the exchange by itself, the token's count telling that it has happened). -/
theorem contacts_undone {J : Type*} [DecidableEq J] (z : J → K × K) (a b : J) (ne : a ≠ b) (α β : K)
    (c : K × K) : gate a b (-α) (-β) (gate a b α β z) = z ∧ turn a (turn a (turn a (turn a z))) = z ∧
      shift a (-c) (shift a c z) = z := by
  refine ⟨funext fun j => ?_, funext fun j => ?_, funext fun j => ?_⟩
  · by_cases ja : j = a
    · subst ja
      simp only [gate, if_true, if_neg ne, if_neg (Ne.symm ne)]
      exact Prod.ext (by ring) (by ring)
    · by_cases jb : j = b
      · subst jb
        simp only [gate, if_true, if_neg ne, if_neg ja]
        exact Prod.ext (by ring) (by ring)
      · simp [gate, ja, jb]
  · by_cases ja : j = a <;> simp [turn, ja]
  · by_cases ja : j = a <;> simp [shift, ja]

end Kick

#print axioms Kick.contacts_undone
#print axioms Kick.asked_compatible
#print axioms Kick.run_eq_iff
#print axioms Kick.after_history
#print axioms Kick.kick_after_history
#print axioms Kick.kick_names
#print axioms Kick.control_token
#print axioms Kick.control_token_returns

/-! ## Critic's additions -/
namespace Kick
/-- not empty: no code, one message pair, one helper with x = 0, three tokens, any finite field -/
theorem crit_instance {K : Type*} [Field K] [Finite K] (t : Plan K (Fin 1 ⊕ Fin 1) (Fin 3))
    (G : List K → Fin 1 → K × K) :
    {o : Open K (Fin 1) (Fin 1) (Fin 3) | G (run t ∅ (start LinearMap.id (fun _ => 0) o)) = o.1}.ncard
      * Nat.card K ^ Fintype.card (Fin 1) ≤ Nat.card (Open K (Fin 1) (Fin 1) (Fin 3)) :=
  kick_names LinearMap.id (fun v u => by simp only [LinearMap.id_apply])
    (fun k => by constructor <;> simp only [LinearMap.id_apply]) _ t G

/-- one known token digit `d0`: one rule names every message from the history of `spy`, always -/
theorem crit_known_token {K : Type*} [Field K] (d0 : K) : ∃ G : List K → K × K, ∀ (x p r : K) (d : Fin 3 → K),
    d 0 = d0 → G (run spy ∅ (![(x, p), (0, r)], d)) = (x, p) := by
  refine ⟨fun l => (l.getD 1 0, l.getD 2 0 + d0), fun x p r d h => ?_⟩
  rw [control_token, ← h]; simp

/-- the questioner's turn for the fact 2 (`x -> x + p`) isn't in the list of contacts, but three gates give it -/
theorem crit_shear {K : Type*} [Field K] (z : Fin 2 → K × K) :
    gate 0 1 (-1) (-1) (gate 0 1 1 0 (gate 0 1 0 1 z)) = ![((z 0).1 + (z 0).2, (z 0).2), z 1] := by
  funext j; fin_cases j <;> simp [gate] <;> ring_nf
end Kick
#print axioms Kick.crit_instance
#print axioms Kick.crit_known_token
#print axioms Kick.crit_shear
