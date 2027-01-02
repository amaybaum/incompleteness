import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.IntervalCases
/-! CX: the induction of the network theorem for world T, abstract step.
A network `i` has places for triples `V i`.  Each place carries the identity `I`, the four-event sum `P`, or the triple `W = P - ε I` (unnormalised).
`val i c` is the value of the network with labels `c`.  What is used about networks is stated in the four hypotheses. -/
namespace CX
inductive Lab | I | P | W deriving DecidableEq
open Lab
variable {ι : Type} {V : ι → Type} [∀ i, Fintype (V i)] [∀ i, DecidableEq (V i)]
/-- number of triples in a labelling -/
def cnt {i : ι} (c : V i → Lab) : ℕ := (Finset.univ.filter fun v => c v = W).card
/-- put `a` at `v` -/
def up {i : ι} (c : V i → Lab) (v : V i) (a : Lab) : V i → Lab := fun w => if w = v then a else c w
/-- put `P` on a list of places -/
def pl {i : ι} (c : V i → Lab) (l : List (V i)) : V i → Lab := fun w => if w ∈ l then P else c w

theorem cnt_up_lt {i : ι} (c : V i → Lab) (v : V i) (a : Lab) (ha : a ≠ W) (h : c v = W) : cnt (up c v a) < cnt c := by
  apply Finset.card_lt_card; rw [Finset.ssubset_iff_of_subset]
  · refine ⟨v, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩, fun k => ha ?_⟩
    have := (Finset.mem_filter.mp k).2; simpa [up] using this
  · intro w k; refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
    have k := (Finset.mem_filter.mp k).2; by_cases t : w = v
    · rw [t]; exact h
    · simpa [up, t] using k
theorem cnt_pl_le {i : ι} (c : V i → Lab) (l : List (V i)) : cnt (pl c l) ≤ cnt c := by
  apply Finset.card_le_card; intro w k; refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
  have k := (Finset.mem_filter.mp k).2; by_cases t : w ∈ l
  · simp [pl, t] at k
  · simpa [pl, t] using k
def g (x : ℝ) : ℕ → ℝ | 0 => 0 | k+1 => g x k + (1+x)^k

/-- **Network theorem, abstract step.**  `lin`: W = P - εI.  `le4`, `low`: consequences of writing P and I as sums of products, valid once all networks with fewer
than `n` triples are non-negative.  `low` only for a place none of whose neighbours carries a triple.  Then no network is ever negative. -/
theorem network (val : ∀ i, (V i → Lab) → ℝ) (nb : ∀ i, V i → List (V i)) (p q x ε : ℝ) (q0 : 0 < q) (x0 : 0 ≤ x) (hε : ε = x*q)
    (hc : q*(1+x) ≤ p - 4*x*(3+3*x+x^2)) (p0 : 0 ≤ p)
    (nd : ∀ i v, (nb i v).Nodup) (nv : ∀ i v, v ∉ nb i v) (n3 : ∀ i v, (nb i v).length ≤ 3)
    (base : ∀ i c, cnt c = 0 → 0 ≤ val i c)
    (lin : ∀ i c v, val i (up c v W) = val i (up c v P) - ε * val i (up c v I))
    (le4 : ∀ n, (∀ j d, cnt d < n → 0 ≤ val j d) → ∀ i c v, cnt (up c v I) < n → val i (up c v P) ≤ 4 * val i (up c v I))
    (low : ∀ n, (∀ j d, cnt d < n → 0 ≤ val j d) → ∀ i c v, (∀ u ∈ nb i v, c u ≠ W) → cnt (up c v I) < n → p * val i (up c v I) ≤ val i (up c v P)) :
    ∀ n i c, cnt c = n → 0 ≤ val i c ∧ ∀ v, c v = W → q * val i (up c v I) ≤ val i c := by
  intro n; induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro i c hn
  have pos : ∀ j d, cnt d < n → 0 ≤ val j d := fun j d h => (ih _ h j d rfl).1
  have rat : ∀ j d, cnt d < n → ∀ v, d v = W → q * val j (up d v I) ≤ val j d := fun j d h => (ih _ h j d rfl).2
  have key : ∀ v, c v = W → q * val i (up c v I) ≤ val i c := by
    intro v hv
    have hD : cnt (up c v I) < n := hn ▸ cnt_up_lt c v I (by decide) hv
    have D0 := pos i _ hD
    -- step at a neighbour
    have self : ∀ (e : V i → Lab) u, e u = W → up e u W = e := by
      intro e u h; funext w; simp only [up]; split
      · next k => rw [k, h]
      · rfl
    have claim : ∀ l : List (V i), l.Nodup → v ∉ l → (∀ u ∈ l, c u = W) →
        (val i (up c v I) ≤ val i (pl (up c v I) l) ∧ val i (pl (up c v I) l) ≤ (1+x)^l.length * val i (up c v I)) ∧
        val i (pl (up c v P) l) ≤ val i (up c v P) + 4*x*g x l.length * val i (up c v I) := by
      intro l; induction l with
      | nil =>
        intro _ _ _
        have e : ∀ d : V i → Lab, pl d [] = d := by intro d; funext w; simp [pl]
        simp [e, g]
      | cons u l il =>
        intro h1 h2 h3
        obtain ⟨ul, h1⟩ := List.nodup_cons.mp h1
        have vu : v ≠ u := fun k => h2 (k ▸ List.mem_cons_self)
        have vl : v ∉ l := fun k => h2 (List.mem_cons_of_mem _ k)
        obtain ⟨⟨a1, a2⟩, a3⟩ := il h1 vl (fun w k => h3 w (List.mem_cons_of_mem _ k))
        have cu := h3 u List.mem_cons_self
        have ex : ∀ a, pl (up c v a) (u :: l) = up (pl (up c v a) l) u P := by
          intro a; funext w; by_cases k : w = u <;> simp [pl, up, k]
        have eW : ∀ a, pl (up c v a) l u = W := by intro a; simp [pl, up, ul, vu.symm, cu]
        have L : ∀ a, val i (pl (up c v a) (u :: l)) = val i (pl (up c v a) l) + ε * val i (up (pl (up c v a) l) u I) := by
          intro a; rw [ex]; have := lin i (pl (up c v a) l) u; rw [self _ _ (eW a)] at this; linarith
        have ce : cnt (pl (up c v I) l) < n := lt_of_le_of_lt (cnt_pl_le _ _) hD
        have cf : cnt (up (pl (up c v I) l) u I) < n := lt_trans (cnt_up_lt _ _ _ (by decide) (eW I)) ce
        have f0 := pos i _ cf
        have r := rat i _ ce u (eW I)
        have sw : ∀ a, up (pl (up c v a) l) u I = up (up (pl c l) u I) v a := by
          intro a; funext w; by_cases k : w = v
          · subst k; simp [pl, up, vu, vl]
          · by_cases k' : w = u <;> simp [pl, up, k, k', vu.symm]
        have four := le4 n pos i (up (pl c l) u I) v (by rw [← sw]; exact cf)
        rw [← sw, ← sw] at four
        have e1 : ε * val i (up (pl (up c v I) l) u I) ≤ x * val i (pl (up c v I) l) := by
          rw [hε, mul_assoc]; exact mul_le_mul_of_nonneg_left r x0
        have e0 : 0 ≤ ε := by rw [hε]; exact mul_nonneg x0 q0.le
        have e2 : x * val i (pl (up c v I) l) ≤ x * ((1+x)^l.length * val i (up c v I)) := mul_le_mul_of_nonneg_left a2 x0
        have e3 := mul_le_mul_of_nonneg_left four e0
        refine ⟨⟨?_, ?_⟩, ?_⟩
        · rw [L]; have := mul_nonneg e0 f0; linarith
        · rw [L, List.length_cons, pow_succ]; linarith
        · rw [L, List.length_cons, g]; linarith
    let l := (nb i v).filter fun u => c u = W
    have lv : v ∉ l := fun k => nv i v (List.mem_filter.mp k).1
    obtain ⟨⟨b1, _⟩, b3⟩ := claim l ((nd i v).filter _) lv (fun u k => by simpa using (List.mem_filter.mp k).2)
    have sw : ∀ a, pl (up c v a) l = up (pl c l) v a := by
      intro a; funext w; by_cases k : w = v
      · subst k; simp [pl, up, lv]
      · simp [pl, up, k]
    have lo := low n pos i (pl c l) v (by
      intro u hu; by_cases k : c u = W
      · have : u ∈ l := List.mem_filter.mpr ⟨hu, by simpa using k⟩
        simp [pl, this]
      · simp only [pl]; split
        · decide
        · exact k) (by rw [← sw]; exact lt_of_le_of_lt (cnt_pl_le _ _) hD)
    rw [← sw, ← sw] at lo
    have len : l.length ≤ 3 := le_trans (List.length_filter_le _ _) (n3 i v)
    have G : g x l.length ≤ 3+3*x+x^2 := by
      have x2 := sq_nonneg x
      generalize l.length = k at len
      interval_cases k <;> simp only [g] <;> nlinarith
    have h1 := mul_le_mul_of_nonneg_left b1 p0
    have h2 := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left G (by linarith : 0 ≤ 4*x)) D0
    have h3 := mul_le_mul_of_nonneg_right hc D0
    have W1 := lin i c v; rw [self c v hv, hε] at W1
    linarith
  refine ⟨?_, key⟩
  by_cases h : ∃ v, c v = W
  · obtain ⟨v, hv⟩ := h
    exact le_trans (mul_nonneg q0.le (pos i _ (hn ▸ cnt_up_lt c v I (by decide) hv))) (key v hv)
  · apply base; unfold cnt; rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]; intro v _ k; exact h ⟨v, k⟩
/-- the constants of C1: p = 1/343, q = p/2, x = p/25, ε = 1/5882450 -/
theorem constants : let p : ℝ := 1/343; let q := p/2; let x := p/25
    0 < q ∧ 0 ≤ x ∧ 1/5882450 = x*q ∧ q*(1+x) ≤ p - 4*x*(3+3*x+x^2) ∧ 0 ≤ p := by norm_num
end CX
#print axioms CX.network
#print axioms CX.constants
