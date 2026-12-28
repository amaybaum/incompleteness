import OIBridge.CellsConnectModel

/-! # `bits_of_five` with fewer hypotheses

That each certain answer is given by one state only, and that a cell is more than a classical bit, follow from
the other fields of `FiveRecord`. The proof of this (section `Spare`) is by the reviewer K2 (`K2/Extra.lean`). -/
namespace OIBridge.Cells
namespace World
open Module Set
variable {W : World}

namespace Spare
section
variable (hU : W.Unlinked) {e : W.Read W.cell} {a a' : W.V} (am : a ∈ W.K) (am' : a' ∈ W.K)
  (yes : W.val e a = 1) (no : W.val e a' = 0)
include hU am am' yes no

theorem sure {x : W.V} (hx : x ∈ W.K) (h : W.val e x = 1) : W.Sharp x :=
  ⟨hx, mem_frontier_of_stop hx am' fun ε hε k => by
    have := val_le_one e k
    rw [map_add, map_smul, map_sub, h, no, smul_eq_mul] at this; linarith⟩

theorem sure' {x : W.V} (hx : x ∈ W.K) (h : W.val e x = 0) : W.Sharp x :=
  ⟨hx, mem_frontier_of_stop hx am fun ε hε k => by
    have := W.val_nonneg e k
    rw [map_add, map_smul, map_sub, h, yes, smul_eq_mul] at this; linarith⟩

theorem half {x y : W.V} (hx : x ∈ W.K) (hy : y ∈ W.K) (hs : W.Sharp ((1/2:ℝ) • x + (1/2:ℝ) • y)) : x = y := by
  have k := (mem_extremePoints.1 (extreme_of_unlinked hU am am' yes no hs)).2 x hx y hy
    ⟨1/2, 1/2, by norm_num, by norm_num, by norm_num, rfl⟩
  exact k.1.trans k.2.symm

theorem yes_only' : ∀ x ∈ W.K, W.val e x = 1 → x = a := fun x hx h =>
  half hU am am' yes no hx am (sure hU am am' yes no
    (W.Ω_convex _ hx am (by norm_num) (by norm_num) (by norm_num))
    (by rw [map_add, map_smul, map_smul, h, yes]; norm_num))

theorem no_only' : ∀ x ∈ W.K, W.val e x = 0 → x = a' := fun x hx h =>
  half hU am am' yes no hx am' (sure' hU am am' yes no
    (W.Ω_convex _ hx am' (by norm_num) (by norm_num) (by norm_num))
    (by rw [map_add, map_smul, map_smul, h, no]; norm_num))

theorem not_segment' {w : W.V} (hw : W.Sharp w) (wa : w ≠ a) (wa' : w ≠ a') : ∀ p q, W.K ≠ segment ℝ p q := by
  intro p q hK
  have hp : p ∈ W.K := hK ▸ left_mem_segment ℝ p q
  have hq : q ∈ W.K := hK ▸ right_mem_segment ℝ p q
  have key : ∀ {b : W.V}, W.Sharp b → b = p ∨ b = q := by
    intro b hb
    have hb' : b ∈ segment ℝ p q := hK ▸ hb.1
    rw [← insert_endpoints_openSegment] at hb'
    rcases hb' with h | h | h
    · exact .inl h
    · exact .inr h
    · exact .inl ((mem_extremePoints.1 (extreme_of_unlinked hU am am' yes no hb)).2 p hp q hq h).1.symm
  have ne : a ≠ a' := fun h => by rw [h, no] at yes; norm_num at yes
  rcases key (sure hU am am' yes no am yes) with h1 | h1 <;>
  rcases key (sure' hU am am' yes no am' no) with h2 | h2 <;> rcases key hw with h3 | h3 <;>
  first | exact ne (h1.trans h2.symm) | exact wa (h3.trans h1.symm) | exact wa' (h3.trans h2.symm)
end
end Spare

section
set_option allowUnsafeReducibility true in
attribute [local reducible] Tree.sys

/-- **One question with a certain yes and a certain no, one gradual record with a quiet start, at most three
numbers.** Every field is a field of `FiveRecord`. -/
structure Five (W : World) (Z : W.Labels) where
  /-- a cell has at most three numbers -/
  small : finrank ℝ W.V0 ≤ 3
  /-- one reading of a cell, with two certain answers -/
  e : W.Read W.cell
  a : W.V
  a' : W.V
  a_mem : a ∈ W.K
  a'_mem : a' ∈ W.K
  yes : W.val e a = 1
  no : W.val e a' = 0
  /-- a cell in a boundary state is linked to nothing -/
  unlinked : W.Unlinked
  /-- a law of one cell followed by a reading is a reading -/
  follow : ∀ (M : Law Z .leaf) (f : W.Read W.cell), ∃ f' : W.Read W.cell,
    ∀ x : W.V, W.val f' x = W.val f ((M.L0 : W.V ≃ₗ[ℝ] W.V) x)
  /-- the contact, which can be undone and leaves the rest alone -/
  G : W.Contact
  coh : Coherent Z G
  /-- the start that records, and the reading of the record -/
  r : W.V
  r_sharp : W.Sharp r
  f : W.Read W.cell
  rec_yes : W.val f (W.condL (W.one _) (G.g (W.prod a r))) = 1
  rec_no : W.val f (W.condL (W.one _) (G.g (W.prod a' r))) = 0
  /-- the contact arises gradually, through contacts that leave the rest alone and keep the chances of `e` -/
  path : unitInterval → W.Contact
  path_coh : ∀ t, Coherent Z (path t)
  cont : ∀ x, Continuous fun t => (path t).g x
  start : ∀ x, (path 0).g x = x
  finish : ∀ x, (path 1).g x = G.g x
  path_keeps : ∀ t, ∀ x ∈ W.Ω (W.comp W.cell W.cell),
    W.val e (W.condR (W.one _) ((path t).g x)) = W.val e (W.condR (W.one _) x)
  /-- the start that stays quiet all the way, and isn't one of the two states of certainty -/
  w : W.V
  w_sharp : W.Sharp w
  w_ne : w ≠ a
  w_ne' : w ≠ a'
  quiet : ∀ t, W.condL (W.one _) ((path t).g (W.prod a w)) = W.condL (W.one _) ((path t).g (W.prod a' w))

variable {Z : W.Labels}

/-- the three missing fields are conclusions -/
def Five.toRecord (F : Five W Z) : FiveRecord W Z where
  small := F.small
  e := F.e
  a := F.a
  a' := F.a'
  a_mem := F.a_mem
  a'_mem := F.a'_mem
  yes := F.yes
  no := F.no
  unlinked := F.unlinked
  follow := F.follow
  G := F.G
  coh := F.coh
  r := F.r
  r_sharp := F.r_sharp
  f := F.f
  rec_yes := F.rec_yes
  rec_no := F.rec_no
  path := F.path
  path_coh := F.path_coh
  cont := F.cont
  start := F.start
  finish := F.finish
  path_keeps := F.path_keeps
  w := F.w
  w_sharp := F.w_sharp
  w_ne := F.w_ne
  w_ne' := F.w_ne'
  quiet := F.quiet
  yes_only := Spare.yes_only' F.unlinked F.a_mem F.a'_mem F.yes F.no
  no_only := Spare.no_only' F.unlinked F.a_mem F.a'_mem F.yes F.no
  not_segment := Spare.not_segment' F.unlinked F.a_mem F.a'_mem F.yes F.no F.w_sharp F.w_ne F.w_ne'

/-- **`n` cells are exactly `n` quantum bits.** -/
theorem n_bits_of_five (F : Five W Z) : ∃ X : W.Exact, X.e F.a = F.e ∧ W.Notes ∧ AreBits X :=
  F.toRecord.bits_of_five

/-- **Control.** Quantum bits satisfy all hypotheses together. -/
theorem five_holds : ∃ (W : World) (Z : W.Labels), Nonempty (Five W Z) := by
  obtain ⟨W, Z, ⟨O⟩⟩ := Qu.five_record_holds
  exact ⟨W, Z, ⟨{
    small := O.small
    e := O.e
    a := O.a
    a' := O.a'
    a_mem := O.a_mem
    a'_mem := O.a'_mem
    yes := O.yes
    no := O.no
    unlinked := O.unlinked
    follow := O.follow
    G := O.G
    coh := O.coh
    r := O.r
    r_sharp := O.r_sharp
    f := O.f
    rec_yes := O.rec_yes
    rec_no := O.rec_no
    path := O.path
    path_coh := O.path_coh
    cont := O.cont
    start := O.start
    finish := O.finish
    path_keeps := O.path_keeps
    w := O.w
    w_sharp := O.w_sharp
    w_ne := O.w_ne
    w_ne' := O.w_ne'
    quiet := O.quiet }⟩⟩
end
end World
end OIBridge.Cells
#print axioms OIBridge.Cells.World.Five.toRecord
#print axioms OIBridge.Cells.World.n_bits_of_five
#print axioms OIBridge.Cells.World.five_holds
