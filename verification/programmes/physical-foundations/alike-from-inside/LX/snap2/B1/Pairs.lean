/- B1.  Theorem 2: no kick-free note, no sharp device, one single look at the very end.  Lean with Mathlib.
Ω: contents of body, devices and surroundings TOGETHER.  G: everything the inhabitants can do to them before the look (finitely many one-to-one acts).
q: the look, any real number per content (0/1, or a chance).  δ = difference of two spreads over Ω. -/
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Tactic.LinearCombination
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
open Finset
namespace Pairs
set_option linter.unusedSectionVars false
variable {Ω G : Type} [Fintype Ω] [DecidableEq Ω] [Group G] [Fintype G] [MulAction G Ω]
/-- sum of the look over all acts that take u to a, for the contents v -/
def S (q : Ω → ℝ) (u a v : Ω) : ℝ := ∑ g : G with g • u = a, q (g • v)
omit [Fintype Ω] in
/-- it is the same for any two contents v, w that some act exchanges while leaving u -/
theorem S_same (q : Ω → ℝ) (u a v w : Ω) (k : G) (ku : k • u = u) (kv : k • v = w) : S (G := G) q u a w = S (G := G) q u a v := by
  unfold S
  refine Finset.sum_bij' (fun g _ => g * k) (fun g _ => g * k⁻¹) ?_ ?_ ?_ ?_ ?_
  · intro g h; simp only [mem_filter, mem_univ, true_and] at h ⊢; rw [mul_smul, ku, h]
  · intro g h; simp only [mem_filter, mem_univ, true_and] at h ⊢
    rw [mul_smul, inv_smul_eq_iff.2 ku.symm, h]
  · intro g _; simp
  · intro g _; simp
  · intro g _; rw [mul_smul, kv]
omit [DecidableEq Ω] in
theorem avg (q δ : Ω → ℝ) [DecidableEq Ω] (h : ∀ g : G, ∑ w, δ w * q (g • w) = 0) (u a : Ω) : ∑ v, δ v * S (G := G) q u a v = 0 := by
  unfold S; simp only [Finset.mul_sum]; rw [Finset.sum_comm]; exact Finset.sum_eq_zero fun g _ => h g
/-- **Theorem 2.**  Suppose the acts can take any pair of different total contents to any other such pair: the law keeps no relation between two possible
contents.  Then, for any look that isn't the same everywhere, two spreads that look alike after every act are equal. -/
theorem rich_control_sees_all (two : ∀ u v u' v' : Ω, u ≠ v → u' ≠ v' → ∃ g : G, g • u = u' ∧ g • v = v')
    (q : Ω → ℝ) (nc : ∃ a b, q a ≠ q b) (δ : Ω → ℝ) (tot : ∑ w, δ w = 0) (h : ∀ g : G, ∑ w, δ w * q (g • w) = 0) : δ = 0 := by
  funext u; show δ u = 0
  by_contra du
  obtain ⟨a₀, b₀, hab⟩ := nc
  -- another content exists
  have ⟨v₀, hv₀⟩ : ∃ v, v ≠ u := by by_cases e : a₀ = u; exact ⟨b₀, fun f => hab (by rw [e, f])⟩; exact ⟨a₀, e⟩
  let N : ℝ := Fintype.card Ω
  have all : ∀ a, N * q a = ∑ w, q w := by
    intro a
    let m : ℝ := ((univ.filter fun g : G => g • u = a).card : ℝ)
    have m0 : 0 < m := by
      have : ∃ g : G, g • u = a := by
        by_cases e : ∃ c, c ≠ a
        · obtain ⟨c, hc⟩ := e; obtain ⟨g, p, _⟩ := two u v₀ a c (Ne.symm hv₀) (Ne.symm hc); exact ⟨g, p⟩
        · push Not at e; exact (hab (by rw [e a₀, e b₀])).elim
      obtain ⟨g, p⟩ := this
      exact Nat.cast_pos.2 (Finset.card_pos.2 ⟨g, by simp [p]⟩)
    let c := S (G := G) q u a v₀
    have Sc : ∀ v, v ≠ u → S (G := G) q u a v = c := by
      intro v hv; obtain ⟨k, p, r⟩ := two u v₀ u v (Ne.symm hv₀) (Ne.symm hv); exact S_same q u a v₀ v k p r
    have Su : S (G := G) q u a u = m * q a := by
      unfold S; rw [Finset.sum_congr rfl (g := fun _ => q a) (by intro g hg; rw [(mem_filter.1 hg).2])]; simp [m]
    -- test δ
    have t := avg q δ h u a
    rw [← Finset.add_sum_erase _ _ (mem_univ u), Su] at t
    rw [Finset.sum_congr rfl (g := fun v => δ v * c) (by intro v hv; rw [Sc v (ne_of_mem_erase hv)]), ← Finset.sum_mul] at t
    have rest : ∑ v ∈ univ.erase u, δ v = - δ u := by have := Finset.add_sum_erase univ δ (mem_univ u); linarith
    rw [rest] at t
    have c1 : c = m * q a := by
      have : δ u * (m * q a - c) = 0 := by linarith
      rcases mul_eq_zero.1 this with p | p; exact (du p).elim; linarith
    -- sum of S over all v
    have tot' : ∑ v, S (G := G) q u a v = m * ∑ w, q w := by
      unfold S; rw [Finset.sum_comm, Finset.sum_congr rfl (g := fun _ => ∑ w, q w)]
      · simp [m]
      · intro g _; exact Fintype.sum_equiv (MulAction.toPerm g) _ _ (by intro x; rfl)
    have : ∑ v, S (G := G) q u a v = N * (m * q a) := by
      rw [Finset.sum_congr rfl (g := fun _ => m * q a)]
      · simp [N]
      · intro v _; by_cases e : v = u; rw [e, Su]; rw [Sc v e, c1]
    rw [tot'] at this
    have : m * (N * q a - ∑ w, q w) = 0 := by linarith
    rcases mul_eq_zero.1 this with p | p; linarith; linarith
  have N0 : N ≠ 0 := by have : 0 < Fintype.card Ω := Fintype.card_pos_iff.2 ⟨u⟩; simp only [N]; exact_mod_cast this.ne'
  exact hab (mul_left_cancel₀ N0 ((all a₀).trans (all b₀).symm))
/-- **Theorem 2, one conserved relation: being opposite.**  J is a symmetry of every act, every look turns over under J (yes ↔ no), and apart from
'opposite' the acts keep no relation.  Then alike spreads have exactly the same odd part: their difference is the same at w and at J w. -/
theorem only_opposites (J : Ω → Ω) (JJ : ∀ w, J (J w) = w) (Jn : ∀ w, J w ≠ w) (com : ∀ (g : G) w, g • J w = J (g • w))
    (two : ∀ u v v' : Ω, v ≠ u → v ≠ J u → v' ≠ u → v' ≠ J u → ∃ g : G, g • u = u ∧ g • v = v') (tr : ∀ u a : Ω, ∃ g : G, g • u = a)
    (q : Ω → ℝ) (c : ℝ) (odd : ∀ w, q (J w) = c - q w) (nc : ∃ a b, q a ≠ q b) (δ : Ω → ℝ) (tot : ∑ w, δ w = 0)
    (h : ∀ g : G, ∑ w, δ w * q (g • w) = 0) (u : Ω) : δ u = δ (J u) := by
  have ⟨a, ha⟩ : ∃ a, q a ≠ c / 2 := by
    obtain ⟨a, b, n⟩ := nc; by_cases e : q a = c / 2; exact ⟨b, fun f => n (e.trans f.symm)⟩; exact ⟨a, e⟩
  let m : ℝ := ((univ.filter fun g : G => g • u = a).card : ℝ)
  have m0 : 0 < m := by obtain ⟨g, p⟩ := tr u a; exact Nat.cast_pos.2 (Finset.card_pos.2 ⟨g, by simp [p]⟩)
  have SJ : ∀ v, S (G := G) q u a (J v) = m * c - S (G := G) q u a v := by
    intro v; unfold S; simp only [com, odd, Finset.sum_sub_distrib]; simp [m]
  have Su : S (G := G) q u a u = m * q a := by
    unfold S; rw [Finset.sum_congr rfl (g := fun _ => q a) (by intro g hg; rw [(mem_filter.1 hg).2])]; simp [m]
  have So : ∀ v, v ≠ u → v ≠ J u → S (G := G) q u a v = m * (c / 2) := by
    intro v p r
    obtain ⟨k, ku, kv⟩ := two u v (J v) p r (fun e => r (by rw [← e, JJ])) (fun e => p (by rw [← JJ v, e, JJ]))
    have := S_same q u a v (J v) k ku kv; rw [SJ] at this; linarith
  have t := avg q δ h u a
  have t2 : ∑ v, δ v * (S (G := G) q u a v - m * (c / 2)) = 0 := by
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, tot]; linarith
  rw [Finset.sum_eq_add u (J u) (Ne.symm (Jn u)) (fun v _ hv => by rw [So v hv.1 hv.2]; ring) (by simp) (by simp), SJ, Su] at t2
  have : m * ((q a - c / 2) * (δ u - δ (J u))) = 0 := by linarith
  rcases mul_eq_zero.1 this with p | p; linarith
  rcases mul_eq_zero.1 p with p | p; exact (ha (by linarith)).elim; linarith
/-- **A note is the missing reference.**  Ω = body × rest, J turns both over.  If the rest contains anything that isn't balanced between d and its opposite,
for instance a noted answer, alike body spreads are equal. -/
theorem note_is_reference {X D : Type} [Fintype X] [Fintype D] [DecidableEq X] [DecidableEq D]
    (j : X → X) (k : D → D) (jj : ∀ x, j (j x) = x) (Δ : X → ℝ) (ξ : D → ℝ)
    (alike : ∀ x d, Δ x * ξ d = Δ (j x) * ξ (k d)) (d : D) (ref : ξ d ^ 2 ≠ ξ (k d) ^ 2) : Δ = 0 := by
  funext x; have a := alike x d; have b := alike (j x) d; rw [jj] at b
  have : Δ x * (ξ d ^ 2 - ξ (k d) ^ 2) = 0 := by linear_combination ξ d * a + ξ (k d) * b
  simpa using (mul_eq_zero.1 this).resolve_right (sub_ne_zero.2 ref)
end Pairs
#print axioms Pairs.rich_control_sees_all
#print axioms Pairs.only_opposites
#print axioms Pairs.note_is_reference
