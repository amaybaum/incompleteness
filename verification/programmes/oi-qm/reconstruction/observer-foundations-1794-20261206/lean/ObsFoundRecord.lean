import Mathlib
import OIBridge.RecordFibreIdentification

/-!
# OI-OBS-FOUND: record formation by a subsystem of one reversible dynamics

A holder subsystem `V` of a carrier `V × A`, evolved by one bijection `φ` of the whole carrier,
*holds a record* of a quantity `q` of the target `A` when its own state after `t` steps decodes
`q` of the target's initial state, for every initial state in a preparation `P`.

Principal theorem (REC-CHAR). For finite `V`, finite nonempty `A`, admissible holder states
`PV ⊆ V` and `q : A → Q` with class sizes `m_c`, a bijection recording `q` from `PV × A`
exists iff `∑_c ⌈|PV| m_c / |A|⌉ ≤ |V|`; the bound is necessary at every time `t` for every
fixed bijection (`rec_char`, `rec_char_necessary`). Corollary: a holder records the whole
target whatever its own initial state iff `|A|` divides `|V|` (`unprepared_full_record_iff`).

Second theorem (LIN-REC). A holder whose state is `M a + N e + c`, with `M`, `N` additive and the
environment `e` unconstrained, records `f a` iff `f` is constant on the cosets of
`{a | M a ∈ range N}` (`lin_rec`); for an additive dynamics this is the holder's state after `t`
steps from a ready start (`lin_holder`, `lin_rec_dynamics`).

Not claimed: any physical preparation or measurement sourcing; any statement about a particular
native update beyond the additive form; any literature novelty of the counting.
-/

namespace ObsFound

open Finset

universe u v w

section Basic

variable {S : Type u} {V : Type v} {Q : Type w}

/-- The holder coordinate `o` holds at time `t` a record of `q` (a quantity of the initial
state) on the preparation `P`. -/
def HoldsRecord (φ : S → S) (o : S → V) (P : Set S) (t : ℕ) (q : S → Q) : Prop :=
  ∃ d : V → Q, ∀ s ∈ P, d (o (φ^[t] s)) = q s

end Basic

/-- Natural-number ceiling division `⌈x / n⌉`. -/
def cdiv (x n : ℕ) : ℕ := (x + n - 1) / n

theorem cdiv_le_iff {x n k : ℕ} (hn : 0 < n) : cdiv x n ≤ k ↔ x ≤ k * n := by
  unfold cdiv
  rw [← Nat.lt_succ_iff, Nat.div_lt_iff_lt_mul hn, Nat.succ_mul]
  omega

section RecChar

variable {V A Q : Type*} [Fintype V] [DecidableEq V] [Fintype A] [DecidableEq A]
  [Fintype Q] [DecidableEq Q]

/-- The demand of class `c`: `⌈|PV| · m_c / |A|⌉`. -/
def demand (PV : Finset V) (q : A → Q) (c : Q) : ℕ :=
  cdiv (PV.card * (univ.filter (q · = c)).card) (Fintype.card A)

/-- **REC-CHAR, necessity at every time for every fixed bijection.** -/
theorem rec_char_necessary [Nonempty A] (φ : Equiv.Perm (V × A)) (t : ℕ)
    (PV : Finset V) (q : A → Q)
    (h : HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} t (q ∘ Prod.snd)) :
    ∑ c : Q, demand PV q c ≤ Fintype.card V := by
  obtain ⟨d, hd⟩ := h
  have hA : 0 < Fintype.card A := Fintype.card_pos
  have hinj : Function.Injective ((⇑φ)^[t]) := φ.injective.iterate t
  have hclass : ∀ c : Q, demand PV q c ≤ (univ.filter (d · = c)).card := by
    intro c
    unfold demand
    rw [cdiv_le_iff hA]
    have hsub : ((PV ×ˢ univ.filter (q · = c)).card) ≤
        ((univ.filter (d · = c)) ×ˢ (univ : Finset A)).card := by
      refine Finset.card_le_card_of_injOn ((⇑φ)^[t]) ?_ (hinj.injOn)
      intro s hs
      rw [Finset.mem_coe, Finset.mem_product] at hs
      have hq : q s.2 = c := by simpa using hs.2
      have := hd s hs.1
      simp only [Function.comp] at this
      simp [Finset.mem_product, this, hq]
    simpa [Finset.card_product] using hsub
  calc ∑ c : Q, demand PV q c ≤ ∑ c : Q, (univ.filter (d · = c)).card :=
        Finset.sum_le_sum fun c _ => hclass c
    _ = Fintype.card V := by
        rw [← Finset.card_univ (α := V)]
        exact (Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ (d x))).symm

/-- **REC-CHAR, sufficiency.** If the class demands fit in the holder, one bijection records `q`
from every admissible holder state in one step. -/
theorem rec_char_sufficient [Nonempty A] (PV : Finset V) (q : A → Q)
    (hsum : ∑ c : Q, demand PV q c ≤ Fintype.card V) :
    ∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} 1 (q ∘ Prod.snd) := by
  classical
  have hA : 0 < Fintype.card A := Fintype.card_pos
  let c0 : Q := q (Classical.arbitrary A)
  -- reserve `demand c` holder states for each class
  obtain ⟨emb⟩ : Nonempty ((Σ c : Q, Fin (demand PV q c)) ↪ V) :=
    Function.Embedding.nonempty_of_card_le (by simpa [Fintype.card_sigma] using hsum)
  let d : V → Q := fun v => if h : ∃ x, emb x = v then (Classical.choose h).1 else c0
  have hd_emb : ∀ x, d (emb x) = x.1 := by
    intro x
    have h : ∃ y, emb y = emb x := ⟨x, rfl⟩
    simp only [d, dif_pos h]
    rw [emb.injective (Classical.choose_spec h)]
  -- class-by-class counting
  have hcount : ∀ c : Q, Fintype.card {s : V × A // s.1 ∈ PV ∧ q s.2 = c} ≤
      Fintype.card {s : V × A // d s.1 = c} := by
    intro c
    let f : Fin (demand PV q c) → {v : V // d v = c} := fun i => ⟨emb ⟨c, i⟩, hd_emb ⟨c, i⟩⟩
    have hf : Function.Injective f := by
      intro i j hij
      have h := emb.injective (congrArg Subtype.val hij)
      simpa using h
    have h1 : demand PV q c ≤ Fintype.card {v : V // d v = c} := by
      simpa using Fintype.card_le_of_injective f hf
    have h2 := (cdiv_le_iff hA).1 h1
    rw [Fintype.card_congr (Equiv.subtypeProdEquivProd (p := fun v : V => v ∈ PV)
        (q := fun a : A => q a = c)),
      Fintype.card_congr (Equiv.prodSubtypeFstEquivSubtypeProd (β := A)
        (p := fun v : V => d v = c)), Fintype.card_prod, Fintype.card_prod,
      Fintype.card_subtype (fun a : A => q a = c)]
    simpa [mul_comm] using h2
  have e : ∀ c : Q, {s : V × A // s.1 ∈ PV ∧ q s.2 = c} ↪ {s : V × A // d s.1 = c} :=
    fun c => Classical.choice (Function.Embedding.nonempty_of_card_le (hcount c))
  let g : {s : V × A // s.1 ∈ PV} → V × A := fun s => (e (q s.1.2) ⟨s.1, s.2, rfl⟩).1
  have hg_dec : ∀ s, d (g s).1 = q s.1.2 := fun s => (e (q s.1.2) ⟨s.1, s.2, rfl⟩).2
  have key : ∀ (c c' : Q), c = c' → ∀ (s s' : V × A) (hs : s.1 ∈ PV ∧ q s.2 = c)
      (hs' : s'.1 ∈ PV ∧ q s'.2 = c'),
      ((e c ⟨s, hs⟩ : {s : V × A // d s.1 = c}) : V × A) = (e c' ⟨s', hs'⟩ : _) → s = s' := by
    rintro c _ rfl s s' hs hs' h
    exact congrArg Subtype.val ((e c).injective (Subtype.ext h))
  have hg : Function.Injective g := by
    intro x y hxy
    have hq : q x.1.2 = q y.1.2 := by rw [← hg_dec x, ← hg_dec y, hxy]
    exact Subtype.ext (key _ _ hq x.1 y.1 _ _ hxy)
  let φ : Equiv.Perm (V × A) := Equiv.extendSubtype (p := fun s : V × A => s.1 ∈ PV)
    (Equiv.ofInjective g hg)
  refine ⟨φ, d, fun s hs => ?_⟩
  have hs' : s.1 ∈ PV := hs
  have : φ s = g ⟨s, hs'⟩ := by
    show (Equiv.extendSubtype (p := fun s : V × A => s.1 ∈ PV) (Equiv.ofInjective g hg)) s = _
    rw [Equiv.extendSubtype_apply_of_mem (p := fun s : V × A => s.1 ∈ PV) (Equiv.ofInjective g hg) s hs']
    rfl
  simp only [Function.iterate_one, Function.comp, this]
  exact hg_dec ⟨s, hs'⟩

/-- **REC-CHAR.** For finite `V`, finite nonempty `A`, admissible holder states `PV` and a
quantity `q` of the target, some bijection of `V × A` records `q` from `PV × A` iff the class
demands `⌈|PV| m_c / |A|⌉` sum to at most `|V|`. -/
theorem rec_char [Nonempty A] (PV : Finset V) (q : A → Q) :
    (∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ PV} 1 (q ∘ Prod.snd)) ↔
      ∑ c : Q, demand PV q c ≤ Fintype.card V :=
  ⟨fun ⟨φ, h⟩ => rec_char_necessary φ 1 PV q h, rec_char_sufficient PV q⟩

/-- `n · ⌈x / n⌉ ≤ x` iff `n ∣ x`, for `n > 0`. -/
theorem mul_cdiv_le_iff_dvd {x n : ℕ} (hn : 0 < n) : n * cdiv x n ≤ x ↔ n ∣ x := by
  constructor
  · intro h
    have h2 : x ≤ cdiv x n * n := (cdiv_le_iff hn).1 le_rfl
    exact ⟨cdiv x n, le_antisymm (by rw [mul_comm] at h2; exact h2) h⟩
  · rintro ⟨k, rfl⟩
    have : cdiv (n * k) n ≤ k := (cdiv_le_iff hn).2 (by rw [mul_comm])
    exact Nat.mul_le_mul_left n this

/-- **Unprepared full record (corollary of REC-CHAR).** A bijection of `V × A` after which the
holder determines the target's initial state, whatever the holder's initial state, exists iff
`|A|` divides `|V|`. -/
theorem unprepared_full_record_iff [Nonempty A] :
    (∃ φ : Equiv.Perm (V × A), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd) ↔
      Fintype.card A ∣ Fintype.card V := by
  have hA : 0 < Fintype.card A := Fintype.card_pos
  have hset : ({s | s.1 ∈ (univ : Finset V)} : Set (V × A)) = Set.univ := by
    ext s; simp
  have hsum : ∑ c : A, demand (univ : Finset V) (id : A → A) c =
      Fintype.card A * cdiv (Fintype.card V) (Fintype.card A) := by
    have : ∀ c : A, demand (univ : Finset V) (id : A → A) c =
        cdiv (Fintype.card V) (Fintype.card A) := by
      intro c
      unfold demand
      congr 1
      have : (univ.filter fun a : A => id a = c) = {c} := by ext a; simp
      rw [this, Finset.card_singleton, mul_one, Finset.card_univ]
    rw [Finset.sum_congr rfl fun c _ => this c, Finset.sum_const, Finset.card_univ, smul_eq_mul]
  have h := rec_char (V := V) (A := A) (Q := A) (univ : Finset V) id
  rw [hset, hsum, mul_cdiv_le_iff_dvd hA] at h
  simpa using h

end RecChar

section LinRec

/-- **LIN-REC.** A holder whose state is `M a + N e + c`, with `M`, `N` additive, `a` the target
and `e` an unconstrained environment, records `f a` iff `f` is constant on the cosets of
`K = {a | M a ∈ range N}`. No finiteness is used. -/
theorem lin_rec {V A E Q : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]
    (M : A →+ V) (N : E →+ V) (c : V) (f : A → Q) :
    (∃ d : V → Q, ∀ a e, d (M a + N e + c) = f a) ↔
      ∀ a a', M (a - a') ∈ N.range → f a = f a' := by
  classical
  constructor
  · rintro ⟨d, hd⟩ a a' ⟨e₀, he₀⟩
    have h : M a + N 0 + c = M a' + N e₀ + c := by
      rw [he₀, map_sub, map_zero]; abel
    rw [← hd a 0, ← hd a' e₀, h]
  · intro h
    refine ⟨fun v => if hv : ∃ p : A × E, M p.1 + N p.2 + c = v then f (Classical.choose hv).1
      else f 0, fun a e => ?_⟩
    have hv : ∃ p : A × E, M p.1 + N p.2 + c = M a + N e + c := ⟨(a, e), rfl⟩
    simp only [dif_pos hv]
    set p := Classical.choose hv with hp
    have hpv : M p.1 + N p.2 + c = M a + N e + c := Classical.choose_spec hv
    refine (h a p.1 ⟨p.2 - e, ?_⟩).symm
    rw [map_sub, map_sub]
    have : M p.1 + N p.2 = M a + N e := add_right_cancel hpv
    rw [eq_sub_iff_add_eq]
    calc N p.2 - N e + M p.1 = M p.1 + N p.2 - N e := by abel
      _ = M a := by rw [this]; abel

variable {V A E : Type*} [AddCommGroup V] [AddCommGroup A] [AddCommGroup E]

/-- The target-to-holder map of an additive dynamics after `t` steps. -/
def linM (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : A →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp
    ((AddMonoidHom.inr V (A × E)).comp (AddMonoidHom.inl A E)))

/-- The environment-to-holder map of an additive dynamics after `t` steps. -/
def linN (φ : AddMonoid.End (V × (A × E))) (t : ℕ) : E →+ V :=
  (AddMonoidHom.fst V (A × E)).comp ((φ ^ t).comp
    ((AddMonoidHom.inr V (A × E)).comp (AddMonoidHom.inr A E)))

/-- From a ready holder state `r`, an additive dynamics puts the holder at
`M_t a + N_t e + c_t`. -/
theorem lin_holder (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V) (a : A) (e : E) :
    ((⇑φ)^[t] (r, (a, e))).1 = linM φ t a + linN φ t e + ((⇑φ)^[t] (r, (0, 0))).1 := by
  rw [← AddMonoid.End.coe_pow]
  have hs : ((r, (a, e)) : V × (A × E)) = (0, (a, 0)) + (0, (0, e)) + (r, (0, 0)) := by
    ext <;> simp
  rw [hs, map_add, map_add, Prod.fst_add, Prod.fst_add]
  rfl

/-- **LIN-REC for an additive dynamics.** From a ready holder state, with the environment
unconstrained, the holder records `f` of the target at time `t` iff `f` is constant on the
cosets of `{a | M_t a ∈ range N_t}`. -/
theorem lin_rec_dynamics {Q : Type*} (φ : AddMonoid.End (V × (A × E))) (t : ℕ) (r : V)
    (f : A → Q) :
    HoldsRecord (⇑φ) Prod.fst {s | s.1 = r} t (fun s => f s.2.1) ↔
      ∀ a a', linM φ t (a - a') ∈ (linN φ t).range → f a = f a' := by
  rw [← lin_rec (linM φ t) (linN φ t) ((⇑φ)^[t] (r, (0, 0))).1 f]
  constructor
  · rintro ⟨d, hd⟩
    exact ⟨d, fun a e => by rw [← lin_holder]; exact hd (r, (a, e)) rfl⟩
  · rintro ⟨d, hd⟩
    refine ⟨d, fun s hs => ?_⟩
    obtain ⟨v, a, e⟩ := s
    change v = r at hs
    subst hs
    rw [lin_holder]
    exact hd a e

end LinRec

section Controls

/-- **Control (REC-CHAR bound binds).** No bijection of `Fin 3 × Bool` lets a three-state holder
record a bit whatever its initial state: `2 ∤ 3`. -/
theorem control_three_no_unprepared_bit :
    ¬ ∃ φ : Equiv.Perm (Fin 3 × Bool), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd := by
  rw [unprepared_full_record_iff]
  decide

/-- **Control (REC-CHAR bound attained).** A two-state holder can record a bit whatever its
initial state (the swap is one witness). -/
theorem control_two_unprepared_bit :
    ∃ φ : Equiv.Perm (Fin 2 × Bool), HoldsRecord (⇑φ) Prod.fst Set.univ 1 Prod.snd := by
  rw [unprepared_full_record_iff]
  decide

/-- **Control (prepared, same sizes).** From one ready state, the three-state holder can record
the bit. -/
theorem control_three_prepared_bit :
    ∃ φ : Equiv.Perm (Fin 3 × Bool),
      HoldsRecord (⇑φ) Prod.fst {s | s.1 ∈ ({0} : Finset (Fin 3))} 1 (id ∘ Prod.snd) := by
  rw [rec_char]
  decide

/-- **Control (LIN-REC, one-time pad).** When the environment enters the holder through a
surjective map, only constant functions of the target are recordable: the holder `a + e` over
`ZMod 2` records no nonconstant `f`. -/
theorem control_lin_otp (c : ZMod 2) (f : ZMod 2 → Bool) (hf : f 0 ≠ f 1) :
    ¬ ∃ d : ZMod 2 → Bool, ∀ a e : ZMod 2,
      d (AddMonoidHom.id (ZMod 2) a + AddMonoidHom.id (ZMod 2) e + c) = f a := by
  rw [lin_rec]
  intro h
  exact hf (h 0 1 ⟨1, by decide⟩)

end Controls

end ObsFound
