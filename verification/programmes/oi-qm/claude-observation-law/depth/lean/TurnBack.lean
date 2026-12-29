import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic

/-!
# The turn-back law: exact energy and a slow moving object in every dimension `d ≥ 2`

Every cell `x` of a lattice holds one whole number `a x c` for each of its `2 d` directions `c`.
One tick has two parts. *Node:* let `S` be the sum of the numbers in a cell. If `d` divides `S`,
then `a c` becomes `S / d - a (-c)`. Otherwise, if the cell holds only a single `1` or `-1`, this
number turns back (`a c` becomes `a (-c)`). Otherwise nothing changes. *Move:* each number moves one
cell along its direction.

This file states nothing about sound, collisions or the origin of the law. The exception for a lone
`1` or `-1` is put in by hand.
-/

open Finset

namespace TurnBack

/-- Directions `D` with a fixed-point-free reversal `opp`, and the displacement `δ` of each. -/
structure Lat (D V : Type*) [AddCommGroup V] where
  opp : D → D
  opp_opp : ∀ c, opp (opp c) = c
  opp_ne : ∀ c, opp c ≠ c
  δ : D → V
  inj : Function.Injective δ
  δ_opp : ∀ c, δ (opp c) = -δ c

variable {D V : Type*} [Fintype D] [DecidableEq D] [AddCommGroup V] [DecidableEq V] (L : Lat D V)

/-- The cell holds only a single `1` or `-1`. -/
def Lone (a : D → ℤ) : Prop := ∃ c, (a c = 1 ∨ a c = -1) ∧ ∀ c', c' ≠ c → a c' = 0

open Classical in
/-- What a cell does with its numbers. -/
noncomputable def node (d : ℕ) (a : D → ℤ) : D → ℤ :=
  if (d : ℤ) ∣ ∑ c, a c then fun c => (∑ c, a c) / d - a (L.opp c)
  else if Lone a then fun c => a (L.opp c) else a

/-- One tick of the law. -/
noncomputable def step (d : ℕ) (a : V → D → ℤ) : V → D → ℤ := fun x c => node L d (a (x - L.δ c)) c

/-- Reversal as a permutation of the directions. -/
def rev : Equiv.Perm D := ⟨L.opp, L.opp, L.opp_opp, L.opp_opp⟩

omit [DecidableEq D] [DecidableEq V] in
lemma sum_opp (f : D → ℤ) : ∑ c, f (L.opp c) = ∑ c, f c := Equiv.sum_comp (rev L) f

variable {d : ℕ}

lemma sum_node (hd : 0 < d) (hD : Fintype.card D = 2 * d) (a : D → ℤ) :
    ∑ c, node L d a c = ∑ c, a c := by
  unfold node
  split_ifs with h h'
  · obtain ⟨k, hk⟩ := h
    have hd' : (d : ℤ) ≠ 0 := by exact_mod_cast hd.ne'
    rw [sum_sub_distrib, sum_opp L a, hk, Int.mul_ediv_cancel_left _ hd']
    simp only [sum_const, card_univ, hD, nsmul_eq_mul]; push_cast; ring
  · exact sum_opp L a
  · rfl

/-- **Exact energy, one cell.** The node keeps the sum of the squares. -/
theorem squares_node (hd : 0 < d) (hD : Fintype.card D = 2 * d) (a : D → ℤ) :
    ∑ c, node L d a c ^ 2 = ∑ c, a c ^ 2 := by
  unfold node
  split_ifs with h h'
  · obtain ⟨k, hk⟩ := h
    have hd' : (d : ℤ) ≠ 0 := by exact_mod_cast hd.ne'
    rw [hk, Int.mul_ediv_cancel_left _ hd']
    have e : ∀ c, (k - a (L.opp c)) ^ 2 = k ^ 2 - 2 * k * a (L.opp c) + a (L.opp c) ^ 2 :=
      fun c => by ring
    simp only [e, sum_add_distrib, sum_sub_distrib, ← mul_sum]
    rw [sum_opp L a, sum_opp L (fun c => a c ^ 2), hk]
    simp only [sum_const, card_univ, hD, nsmul_eq_mul]; push_cast; ring
  · exact sum_opp L (fun c => a c ^ 2)
  · rfl

omit [Fintype D] [DecidableEq D] [DecidableEq V] in
lemma lone_opp {a : D → ℤ} (h : Lone a) : Lone fun c => a (L.opp c) := by
  obtain ⟨c, hc, h0⟩ := h
  refine ⟨L.opp c, by simpa [L.opp_opp] using hc, fun c' h' => h0 _ fun e => h' ?_⟩
  rw [← e, L.opp_opp]

omit [DecidableEq D] [DecidableEq V] in
lemma node_dvd {a : D → ℤ} (h : (d : ℤ) ∣ ∑ c, a c) :
    node L d a = fun c => (∑ c, a c) / d - a (L.opp c) := if_pos h

omit [DecidableEq D] [DecidableEq V] in
lemma node_turn {a : D → ℤ} (h : ¬ (d : ℤ) ∣ ∑ c, a c) (h' : Lone a) :
    node L d a = fun c => a (L.opp c) := by unfold node; rw [if_neg h, if_pos h']

omit [DecidableEq D] [DecidableEq V] in
lemma node_pass {a : D → ℤ} (h : ¬ (d : ℤ) ∣ ∑ c, a c) (h' : ¬ Lone a) : node L d a = a := by
  unfold node; rw [if_neg h, if_neg h']

/-- **Reversible, one cell.** The node undoes itself. -/
theorem node_node (hd : 0 < d) (hD : Fintype.card D = 2 * d) (a : D → ℤ) :
    node L d (node L d a) = a := by
  have hs := sum_node L hd hD a
  by_cases h : (d : ℤ) ∣ ∑ c, a c
  · rw [node_dvd L (a := node L d a) (by rw [hs]; exact h), hs, node_dvd L h]
    funext c; simp only [L.opp_opp]; ring
  · by_cases h' : Lone a
    · rw [node_turn L (a := node L d a) (by rw [hs]; exact h)
        (by rw [node_turn L h h']; exact lone_opp L h'), node_turn L h h']
      funext c; simp only [L.opp_opp]
    · rw [node_pass L h h', node_pass L h h']

/-- **Reversible.** One tick is one-to-one and onto on all states. -/
theorem step_bijective (hd : 0 < d) (hD : Fintype.card D = 2 * d) :
    Function.Bijective (step L d : (V → D → ℤ) → V → D → ℤ) := by
  refine Function.bijective_iff_has_inverse.2
    ⟨fun b x => node L d fun c => b (x + L.δ c) c, fun a => ?_, fun b => ?_⟩
  · funext x
    show node L d (fun c => node L d (a (x + L.δ c - L.δ c)) c) = a x
    simp only [add_sub_cancel_right]
    exact node_node L hd hD (a x)
  · funext x c
    show node L d (node L d fun c' => b (x - L.δ c + L.δ c') c') c = b x c
    rw [node_node L hd hD]; simp

lemma node_zero (hd : 0 < d) : node L d (0 : D → ℤ) = 0 := by
  unfold node; rw [if_pos (by simp)]; funext c; simp

/-- **Exact energy.** For states with finitely many nonzero numbers, one tick keeps the total sum of
the squares. -/
theorem energy_step (hd : 0 < d) (hD : Fintype.card D = 2 * d) (a : V → D → ℤ)
    (ha : {x | a x ≠ 0}.Finite) :
    ∑ᶠ p : V × D, step L d a p.1 p.2 ^ 2 = ∑ᶠ p : V × D, a p.1 p.2 ^ 2 := by
  have fin : ∀ b : V → D → ℤ, {x | b x ≠ 0}.Finite →
      (Function.support fun p : V × D => b p.1 p.2 ^ 2).Finite := fun b hb => by
    refine (hb.prod (Set.finite_univ (α := D))).subset fun p hp => ⟨fun h => hp ?_, trivial⟩
    simp only [h]; simp
  have hn : {x | node L d (a x) ≠ 0}.Finite :=
    ha.subset fun x hx h => hx (by rw [h, node_zero L hd])
  let e : V × D ≃ V × D :=
    ⟨fun p => (p.1 - L.δ p.2, p.2), fun p => (p.1 + L.δ p.2, p.2), fun p => by simp,
      fun p => by simp⟩
  calc ∑ᶠ p : V × D, step L d a p.1 p.2 ^ 2
      = ∑ᶠ p : V × D, (fun q : V × D => node L d (a q.1) q.2 ^ 2) (e p) := rfl
    _ = ∑ᶠ q : V × D, node L d (a q.1) q.2 ^ 2 :=
        finsum_comp_equiv (f := fun q : V × D => node L d (a q.1) q.2 ^ 2) e
    _ = ∑ᶠ x, ∑ᶠ c, node L d (a x) c ^ 2 :=
        finsum_curry _ (fin (fun x => node L d (a x)) hn)
    _ = ∑ᶠ x, ∑ᶠ c, a x c ^ 2 := by
        refine finsum_congr fun x => ?_
        rw [finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype, squares_node L hd hD]
    _ = _ := (finsum_curry _ (fin a ha)).symm

/-! ### The moving object -/

/-- The object at cell `z`: the number `d` in direction `c₀`, `1` in all other directions, and an
empty lattice around it. -/
def mover (c₀ : D) (d : ℕ) (z : V) : V → D → ℤ :=
  fun x c => if x = z then (if c = c₀ then (d : ℤ) else 1) else 0

/-- One tick later. -/
def mover₁ (c₀ : D) (d : ℕ) (z : V) : V → D → ℤ :=
  fun x c => if x = z + L.δ c then (if c = c₀ then (d : ℤ) else 1) else 0

/-- Two ticks later. -/
def mover₂ (c₀ : D) (d : ℕ) (z : V) : V → D → ℤ := fun x c =>
  if c = L.opp c₀ then (if x = z then 1 - (d : ℤ) else 0)
  else (if x = z then 1 else 0) + if x = z + L.δ c₀ + L.δ c then 1 else 0

lemma not_dvd {k : ℤ} (hd : 2 ≤ d) (h : k = 1 ∨ k = -1) : ¬ (d : ℤ) ∣ k := by
  have h2 : (2 : ℤ) ≤ d := by exact_mod_cast hd
  rintro ⟨m, hm⟩
  have : (d : ℤ) ∣ 1 := by
    rcases h with h | h
    · exact ⟨m, by rw [← hm, h]⟩
    · exact ⟨-m, by rw [mul_neg, ← hm, h]; rfl⟩
  have := Int.le_of_dvd one_pos this
  omega

/-- A lone `1` turns back. -/
lemma node_lone (hd : 2 ≤ d) (c₁ : D) :
    node L d (fun c => if c = c₁ then 1 else 0) = fun c => if c = L.opp c₁ then 1 else 0 := by
  unfold node
  rw [if_neg (by simpa using not_dvd hd (Or.inl rfl)),
    if_pos ⟨c₁, by simp, fun c' h => by simp [h]⟩]
  funext c
  have : L.opp c = c₁ ↔ c = L.opp c₁ :=
    ⟨fun h => by rw [← h, L.opp_opp], fun h => by rw [h, L.opp_opp]⟩
  simp only [this]

lemma δ_ne (c : D) : L.δ c ≠ 0 := fun h =>
  L.opp_ne c (L.inj (by rw [L.δ_opp, h, neg_zero]))

omit [Fintype D] [DecidableEq V] in
lemma opp_eq_iff (c c₁ : D) : L.opp c = c₁ ↔ c = L.opp c₁ :=
  ⟨fun h => by rw [← h, L.opp_opp], fun h => by rw [h, L.opp_opp]⟩

lemma sum_one_but (c₁ : D) (v : ℤ) (hD : Fintype.card D = 2 * d) :
    ∑ c, (if c = c₁ then v else 1) = 2 * d - 1 + v := by
  have e : ∀ c, (if c = c₁ then v else (1 : ℤ)) = 1 + if c = c₁ then v - 1 else 0 := fun c => by
    split_ifs <;> ring
  simp only [e, sum_add_distrib, sum_ite_eq', mem_univ, if_true, sum_const, card_univ, hD,
    nsmul_eq_mul]; push_cast; ring

/-- The full cell lets everything pass. -/
lemma node_full (hd : 2 ≤ d) (hD : Fintype.card D = 2 * d) (c₀ : D) :
    node L d (fun c => if c = c₀ then (d : ℤ) else 1) = fun c => if c = c₀ then (d : ℤ) else 1 := by
  refine node_pass L ?_ ?_
  · rw [sum_one_but c₀ _ hD]
    intro h
    refine not_dvd hd (Or.inr rfl) (?_ : (d : ℤ) ∣ -1)
    have : (-1 : ℤ) = (2 * d - 1 + d) - d * 3 := by ring
    rw [this]; exact dvd_sub h (dvd_mul_right _ _)
  · rintro ⟨c, -, h⟩
    by_cases e : c = c₀
    · have := h (L.opp c₀) (by rw [e]; exact L.opp_ne c₀)
      simp [L.opp_ne] at this
    · have := h c₀ (Ne.symm e); simp at this; omega

/-- A lone `d` is shared out. -/
lemma node_big (hd : 2 ≤ d) (c₀ : D) :
    node L d (fun c => if c = c₀ then (d : ℤ) else 0) =
      fun c => if c = L.opp c₀ then 1 - (d : ℤ) else 1 := by
  have hd' : (d : ℤ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  rw [node_dvd L (by simp)]
  funext c
  simp only [opp_eq_iff, sum_ite_eq', mem_univ, if_true, Int.ediv_self hd']
  split_ifs <;> ring

/-- The shares collect again to a lone `d`. -/
lemma node_back (hd : 2 ≤ d) (hD : Fintype.card D = 2 * d) (c₀ : D) :
    node L d (fun c => if c = L.opp c₀ then 1 - (d : ℤ) else 1) =
      fun c => if c = c₀ then (d : ℤ) else 0 := by
  have hd' : (d : ℤ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  have hs : ∑ c, (if c = L.opp c₀ then 1 - (d : ℤ) else 1) = d := by
    rw [sum_one_but _ _ hD]; ring
  rw [node_dvd L (by rw [hs]), hs, Int.ediv_self hd']
  funext c
  simp only [opp_eq_iff, L.opp_opp]
  split_ifs <;> ring

lemma step_mover (hd : 2 ≤ d) (hD : Fintype.card D = 2 * d) (c₀ : D) (z : V) :
    step L d (mover c₀ d z) = mover₁ L c₀ d z := by
  funext x c
  unfold step mover₁
  by_cases h : x = z + L.δ c
  · have : mover c₀ d z (x - L.δ c) = fun c => if c = c₀ then (d : ℤ) else 1 := by
      funext c'; simp [mover, h]
    rw [this, node_full L hd hD, if_pos h]
  · have : mover c₀ d z (x - L.δ c) = 0 := by
      funext c'; simp only [mover, if_neg (fun e => h (sub_eq_iff_eq_add.1 e)), Pi.zero_apply]
    rw [this, node_zero L (by omega), if_neg h]; rfl

lemma step_mover₁ (hd : 2 ≤ d) (c₀ : D) (z : V) :
    step L d (mover₁ L c₀ d z) = mover₂ L c₀ d z := by
  funext x c
  unfold step
  by_cases h : ∃ c₁, x - L.δ c = z + L.δ c₁
  · obtain ⟨c₁, h₁⟩ := h
    have hx : x = z + L.δ c₁ + L.δ c := sub_eq_iff_eq_add.1 h₁
    have hxz : x = z ↔ c = L.opp c₁ := by
      rw [hx, add_assoc, add_eq_left, ← L.inj.eq_iff, L.δ_opp, eq_neg_iff_add_eq_zero, add_comm]
    have hx' : x = z + L.δ c₀ + L.δ c ↔ c₁ = c₀ := by
      rw [hx, add_left_inj, add_right_inj, L.inj.eq_iff]
    have e : mover₁ L c₀ d z (x - L.δ c) =
        fun c' => if c' = c₁ then (if c₁ = c₀ then (d : ℤ) else 1) else 0 := by
      funext c'
      have : z + L.δ c₁ = z + L.δ c' ↔ c' = c₁ := by rw [add_right_inj, L.inj.eq_iff, eq_comm]
      simp only [mover₁, h₁, this]
      split_ifs with a b b <;> simp_all
    rw [e]
    simp only [mover₂, hxz, hx']
    by_cases h0 : c₁ = c₀
    · subst h0
      simp only [if_true]
      rw [node_big L hd]
      split_ifs <;> simp_all
    · simp only [if_neg h0]
      rw [node_lone L hd]
      have : c = L.opp c₀ → c ≠ L.opp c₁ := fun a b => h0 (by
        rw [← L.opp_opp c₁, ← b, a, L.opp_opp])
      split_ifs <;> simp_all
  · push Not at h
    have e : mover₁ L c₀ d z (x - L.δ c) = 0 := by
      funext c'; simp only [mover₁, if_neg (h c'), Pi.zero_apply]
    have hxz : x ≠ z := fun a => h (L.opp c) (by rw [a, L.δ_opp, sub_eq_add_neg])
    have hx' : x ≠ z + L.δ c₀ + L.δ c := fun a => h c₀ (by rw [a, add_sub_cancel_right])
    rw [e, node_zero L (by omega)]
    simp [mover₂, hxz, hx']

lemma step_mover₂ (hd : 2 ≤ d) (hD : Fintype.card D = 2 * d) (c₀ : D) (z : V) :
    step L d (mover₂ L c₀ d z) = mover c₀ d (z + L.δ c₀) := by
  have z0 : ∀ c, z = z + L.δ c₀ + L.δ c ↔ c = L.opp c₀ := fun c => by
    rw [add_assoc, eq_comm, add_eq_left, ← L.inj.eq_iff, L.δ_opp, eq_neg_iff_add_eq_zero, add_comm]
  funext x c
  unfold step
  by_cases h0 : x - L.δ c = z
  · have e : mover₂ L c₀ d z (x - L.δ c) = fun c => if c = L.opp c₀ then 1 - (d : ℤ) else 1 := by
      funext c'; simp only [mover₂, h0, z0, if_true]; split_ifs <;> simp_all
    have hx : x = z + L.δ c := sub_eq_iff_eq_add.1 h0
    have : x = z + L.δ c₀ ↔ c = c₀ := by rw [hx, add_right_inj, L.inj.eq_iff]
    rw [e, node_back L hd hD]
    simp only [mover, this]
    split_ifs <;> rfl
  · by_cases h : ∃ c₁, x - L.δ c = z + L.δ c₀ + L.δ c₁
    · obtain ⟨c₁, h₁⟩ := h
      have hc : c₁ ≠ L.opp c₀ := fun a => h0 (by rw [h₁]; exact ((z0 c₁).2 a).symm)
      have e : mover₂ L c₀ d z (x - L.δ c) = fun c' => if c' = c₁ then 1 else 0 := by
        funext c'
        have : z + L.δ c₀ + L.δ c₁ = z + L.δ c₀ + L.δ c' ↔ c' = c₁ := by
          rw [add_right_inj, L.inj.eq_iff, eq_comm]
        have h0' : z + L.δ c₀ + L.δ c₁ ≠ z := by rw [← h₁]; exact h0
        simp only [mover₂, h₁, this, if_neg h0']
        split_ifs with a b <;> simp_all
      have hx : x = z + L.δ c₀ ↔ c = L.opp c₁ := by
        rw [sub_eq_iff_eq_add.1 h₁, add_assoc _ (L.δ c₁), add_eq_left, ← L.inj.eq_iff, L.δ_opp,
          eq_neg_iff_add_eq_zero, add_comm]
      have hc' : c = L.opp c₁ → c ≠ c₀ := fun a b => hc (by rw [← b, a, L.opp_opp])
      rw [e, node_lone L hd]
      simp only [mover, hx]
      split_ifs <;> simp_all
    · push Not at h
      have e : mover₂ L c₀ d z (x - L.δ c) = 0 := by
        funext c'; simp only [mover₂, if_neg h0, if_neg (h c'), Pi.zero_apply]; simp
      have hx : x ≠ z + L.δ c₀ := fun a => h (L.opp c) (by rw [a, L.δ_opp, sub_eq_add_neg])
      rw [e, node_zero L (by omega)]
      simp [mover, hx]

/-- **A slow mover, for ever, in every dimension.** For `d ≥ 2` and `2 d` directions, the object
returns after three ticks, displaced by one cell. So it keeps the speed `1 / 3` for ever. -/
theorem mover_forever (hd : 2 ≤ d) (hD : Fintype.card D = 2 * d) (c₀ : D) (z : V) (n : ℕ) :
    (step L d)^[3 * n] (mover c₀ d z) = mover c₀ d (z + n • L.δ c₀) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show 3 * (n + 1) = 3 + 3 * n by ring, Function.iterate_add_apply, ih]
    show step L d (step L d (step L d _)) = _
    rw [step_mover L hd hD, step_mover₁ L hd, step_mover₂ L hd hD, succ_nsmul, add_assoc]

/-! ### The cubic lattice -/

/-- The lattice `ℤ^d` with its `2 d` directions. -/
def cubic (d : ℕ) : Lat (Fin d × Bool) (Fin d → ℤ) where
  opp c := (c.1, !c.2)
  opp_opp c := by simp
  opp_ne c h := by simpa using congrArg Prod.snd h
  δ c := Pi.single c.1 (if c.2 then 1 else -1)
  inj := by
    rintro ⟨i, s⟩ ⟨j, t⟩ h
    have hi : i = j := by
      by_contra hij
      have := congrFun h i
      simp only [Pi.single_eq_same, Pi.single_eq_of_ne hij] at this
      split_ifs at this <;> omega
    subst hi
    have := congrFun h i
    simp only [Pi.single_eq_same] at this
    cases s <;> cases t <;> simp_all
  δ_opp c := by
    rw [← Pi.single_neg]; congr 1; cases c.2 <;> simp

/-- **The statement on `ℤ^d`, `d ≥ 2`.** The law is reversible and keeps the sum of the squares of
all numbers for states with finitely many occupied cells. The object that holds `d` in direction
`+e_i` and `1` in the other `2 d - 1` directions moves one cell along `e_i` every three ticks, for
ever. -/
theorem cubic_law (hd : 2 ≤ d) (i : Fin d) :
    Function.Bijective (step (cubic d) d) ∧
    (∀ a : (Fin d → ℤ) → Fin d × Bool → ℤ, {x | a x ≠ 0}.Finite →
      ∑ᶠ p : (Fin d → ℤ) × (Fin d × Bool), step (cubic d) d a p.1 p.2 ^ 2 =
        ∑ᶠ p : (Fin d → ℤ) × (Fin d × Bool), a p.1 p.2 ^ 2) ∧
    ∀ (z : Fin d → ℤ) (n : ℕ), (step (cubic d) d)^[3 * n] (mover (i, true) d z) =
      mover (i, true) d (z + Pi.single i (n : ℤ)) := by
  have hD : Fintype.card (Fin d × Bool) = 2 * d := by simp [mul_comm]
  refine ⟨step_bijective _ (by omega) hD, fun a ha => energy_step _ (by omega) hD a ha,
    fun z n => ?_⟩
  rw [mover_forever _ hd hD]
  congr 2
  funext j
  simp [cubic, Pi.single_apply]

end TurnBack

#print axioms TurnBack.cubic_law
