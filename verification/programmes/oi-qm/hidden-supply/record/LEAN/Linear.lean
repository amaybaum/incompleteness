import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.LinearAlgebra.Charpoly.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.LinearCombination

/-! # A linear hidden store always breaks

`V`: the store, `N` digits (dimension `N` over any field `K`). `W`: what is fed in. The law may change from
step to step, need not be one-to-one, and is known. -/
namespace Linear
open Module Finset

variable {K V W : Type*} [Field K] [AddCommGroup V] [Module K V] [AddCommGroup W] [Module K W]

/-- the store before step `t`: start `s`, at each step stirred by `M t` and fed with `B t (u t)` -/
def store (M : ℕ → V →ₗ[K] V) (B : ℕ → W →ₗ[K] V) (s : V) (u : ℕ → W) : ℕ → V
  | 0 => s
  | t + 1 => M t (store M B s u t) + B t (u t)

/-- the digit handed out at step `t` (before that step's feeding) -/
def out (M : ℕ → V →ₗ[K] V) (B : ℕ → W →ₗ[K] V) (l : ℕ → V →ₗ[K] K) (s : V) (u : ℕ → W) (t : ℕ) : K :=
  l t (store M B s u t)

/-- all stirrings before step `t`, one after the other -/
def stir (M : ℕ → V →ₗ[K] V) : ℕ → V →ₗ[K] V
  | 0 => LinearMap.id
  | t + 1 => M t ∘ₗ stir M t

variable (M : ℕ → V →ₗ[K] V) (B : ℕ → W →ₗ[K] V) (l : ℕ → V →ₗ[K] K)

theorem store_split (s : V) (u : ℕ → W) (t : ℕ) : store M B s u t = stir M t s + store M B 0 u t := by
  induction t with
  | zero => simp [store, stir]
  | succ t ih => simp only [store, stir, ih, map_add, LinearMap.comp_apply, add_assoc]

/-- the digit = a fixed linear form of the start + what an EMPTY store fed alike would hand out -/
theorem out_split (s : V) (u : ℕ → W) (t : ℕ) :
    out M B l s u t = (l t ∘ₗ stir M t) s + out M B l 0 u t := by
  rw [out, store_split, map_add]; rfl

/-- what the empty store hands out at `t` needs only what was fed in before `t` -/
theorem known_part (s : V) (u u' : ℕ → W) (t : ℕ) (h : ∀ i < t, u i = u' i) :
    out M B l s u t = out M B l s u' t := by
  have : ∀ i ≤ t, store M B s u i = store M B s u' i := by
    intro i
    induction i with
    | zero => intro _; rfl
    | succ i ih => intro hi; rw [store, store, ih (by omega), h i (by omega)]
  rw [out, out, this t le_rfl]

/-- among `N + 1` forms on a space of dimension `N` one depends on the earlier ones -/
theorem one_depends [FiniteDimensional K V] (g : ℕ → Dual K V) :
    ∃ t ≤ finrank K V, ∃ c : Fin t → K, g t = ∑ i, c i • g i := by
  by_contra no
  push Not at no
  have li : ∀ n ≤ finrank K V + 1, LinearIndependent K fun i : Fin n => g i := by
    intro n
    induction n with
    | zero => intro _; exact linearIndependent_empty_type
    | succ n ih =>
      intro hn
      rw [linearIndependent_finSucc']
      refine ⟨ih (by omega), fun hm => ?_⟩
      obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).1 hm
      exact no n (by omega) c hc.symm
  have := (li _ le_rfl).fintype_card_le_finrank
  rw [Fintype.card_fin, Subspace.dual_finrank_eq] at this
  omega

/-- **Linear stores always break.** Any field, any store of `N` digits, any linear law, changing in time or
not, one-to-one or not. There are a step `t ≤ N` (so at the latest the `N+1`-st digit) and coefficients
`c`, fixed by the law alone, such that for EVERY start `s` and EVERY feeding `u`, also one chosen in the light
of earlier digits: the digit of step `t` is the combination `c` of the earlier digits plus digits `out 0 u`,
which anybody can compute from the law and what was fed in before `t` (`known_part`). -/
theorem linear_store_breaks [FiniteDimensional K V] :
    ∃ t ≤ finrank K V, ∃ c : Fin t → K, ∀ (s : V) (u : ℕ → W),
      out M B l s u t = ∑ i : Fin t, c i * (out M B l s u i - out M B l 0 u i) + out M B l 0 u t := by
  obtain ⟨t, ht, c, hc⟩ := one_depends fun t => l t ∘ₗ stir M t
  refine ⟨t, ht, c, fun s u => ?_⟩
  rw [out_split]
  congr 1
  rw [hc, LinearMap.sum_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [out_split M B l s u i, add_sub_cancel_right]; rfl

theorem stir_const (M : V →ₗ[K] V) (t : ℕ) : stir (fun _ => M) t = M ^ t := by
  induction t with
  | zero => rfl
  | succ t ih => rw [stir, ih, pow_succ']; rfl

/-- **With a law that stays the same** EVERY digit from step `N` on is known from the first `N`
(Cayley-Hamilton), again with coefficients that don't depend on start or feeding. -/
theorem steady_store [FiniteDimensional K V] (M : V →ₗ[K] V) (B : ℕ → W →ₗ[K] V) (l : V →ₗ[K] K) (t : ℕ) :
    ∃ c : ℕ → K, ∀ (s : V) (u : ℕ → W),
      out (fun _ => M) B (fun _ => l) s u t = ∑ i ∈ range (finrank K V),
        c i * (out (fun _ => M) B (fun _ => l) s u i - out (fun _ => M) B (fun _ => l) 0 u i)
        + out (fun _ => M) B (fun _ => l) 0 u t := by
  classical
  by_cases h0 : finrank K V = 0
  · refine ⟨0, fun s u => ?_⟩
    have := finrank_zero_iff.1 h0
    rw [Subsingleton.elim s 0]; simp
  refine ⟨fun i => (Polynomial.X ^ t %ₘ M.charpoly).coeff i, fun s u => ?_⟩
  rw [out_split]
  congr 1
  have deg : (Polynomial.X ^ t %ₘ M.charpoly).natDegree < finrank K V := by
    rw [← M.charpoly_natDegree]
    refine Polynomial.natDegree_modByMonic_lt _ M.charpoly_monic fun e => h0 ?_
    rw [← M.charpoly_natDegree, e, Polynomial.natDegree_one]
  rw [LinearMap.comp_apply, stir_const, LinearMap.pow_eq_aeval_mod_charpoly,
    Polynomial.aeval_eq_sum_range' deg, LinearMap.sum_apply, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [out_split (fun _ => M) B (fun _ => l) s u i, add_sub_cancel_right, stir_const]
  simp

open Fin.CommRing in
/-- **Reached**: a ring of `N = n + 1` digits that moves by one hands out `N` free digits: any `N` values occur.
So no better bound than "at the latest the `N+1`-st" holds for all linear stores. -/
theorem reached (n : ℕ) (a : Fin (n + 1) → K) : ∃ s : Fin (n + 1) → K, ∀ t : Fin (n + 1),
    out (W := K) (fun _ => LinearMap.funLeft K K (· + 1)) (fun _ => 0) (fun _ => LinearMap.proj 0)
      s 0 t = a t := by
  refine ⟨a, fun t => ?_⟩
  have : ∀ m : ℕ, store (W := K) (fun _ => LinearMap.funLeft K K (· + 1)) (fun _ => 0) a 0 m
      = fun i => a (i + (m : Fin (n + 1))) := by
    intro m
    induction m with
    | zero => funext i; simp [store]
    | succ m ih => rw [store, ih]; funext i; simp [LinearMap.funLeft_apply]; congr 1; ring
  rw [out, this]; simp

/-! ### The attack on KICK: one probe, shown and turned again and again -/

/-- One contact and a turn. `z = (store, x, p)`: `x` becomes a fact; `p` changes places with the store's digit
`l` (`w`: where that digit sits); the store is stirred by `M`; the probe is turned: `x -> p`, `p -> -x`. -/
def contact (M : V →ₗ[K] V) (l : V →ₗ[K] K) (w : V) : (V × K × K) →ₗ[K] (V × K × K) :=
  let store := LinearMap.fst K V (K × K)
  let x := LinearMap.fst K K K ∘ₗ LinearMap.snd K V (K × K)
  let p := LinearMap.snd K K K ∘ₗ LinearMap.snd K V (K × K)
  (M ∘ₗ (store + (p - l ∘ₗ store).smulRight w)).prod ((l ∘ₗ store).prod (-x))

/-- that is, written out -/
theorem contact_apply (M : V →ₗ[K] V) (l : V →ₗ[K] K) (w : V) (s : V) (x p : K) :
    contact M l w (s, x, p) = (M (s + (p - l s) • w), l s, -x) := rfl

/-- the fact shown by contact number `i` (from 0): the probe's `x` before it -/
def fact (M : V →ₗ[K] V) (l : V →ₗ[K] K) (w : V) (z : V × K × K) (i : ℕ) : K := ((contact M l w ^ i) z).2.1

/-- **After at most `N + 2` contacts the probe is a pair known in BOTH digits**, for every linear store of
`N` digits (`M` one-to-one or not) and every start: its `x` is a fixed combination of the facts so far, its
`p` is minus the last fact. -/
theorem probe_open [FiniteDimensional K V] (M : V →ₗ[K] V) (l : V →ₗ[K] K) (w : V) :
    ∃ t, t + 1 ≤ finrank K V + 2 ∧ ∃ c : Fin (t + 1) → K, ∀ z : V × K × K,
      ((contact M l w ^ (t + 1)) z).2.1 = ∑ i : Fin (t + 1), c i * fact M l w z i ∧
      ((contact M l w ^ (t + 1)) z).2.2 = -fact M l w z t := by
  let x : (V × K × K) →ₗ[K] K := LinearMap.fst K K K ∘ₗ LinearMap.snd K V (K × K)
  obtain ⟨t, ht, c, hc⟩ := one_depends fun t => x ∘ₗ (contact M l w ^ t)
  rw [finrank_prod, finrank_prod, finrank_self] at ht
  cases t with
  | zero =>
    have := LinearMap.congr_fun hc (0, 1, 0)
    simp [x] at this
  | succ t =>
    refine ⟨t, by omega, c, fun z => ⟨?_, ?_⟩⟩
    · have := LinearMap.congr_fun hc z
      rw [LinearMap.sum_apply] at this
      exact this
    · rw [pow_succ']; rfl

end Linear

#print axioms Linear.linear_store_breaks
#print axioms Linear.known_part
#print axioms Linear.steady_store
#print axioms Linear.reached
#print axioms Linear.probe_open
