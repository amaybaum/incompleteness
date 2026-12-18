import Repair
import Delay
import Release

/-!
# Complete coverage of possible exceptional responses

The keys (p,u,ℓ) and the alignment v determine every coordinate needed in
the return test. Identity arms are deliberately retained without imposing
a choice of w or testing the last return. A surviving identity would
therefore block the exclusion at this level.
-/

namespace A3.Exclusion
open Nine

theorem regular_returns (n : Nine) (t : K) (ex : Exception n t) :
    ∀ x, x ≠ t → g (n.δ x + n.D) + g (n.j x + n.D) = g (n.f t + n.D) := by
  intro x hx
  have comb : ∀ a b c d : K, a-b+(c-d) = a+c-(b+d) := by decide
  have h := ex.2.2 x
  have reg := ex.2.1 x hx
  rw [A, R₆, e, comb, reg, (eps_zero n x).mp reg, sub_right] at h
  exact h

def accepts (n : Nine) (t : K) : Bool := decide (∀ x, n.A x = n.e t)
def complete (n : Nine) (t : K) : Nine := { n with D := n.delay t }

/-- An attempted nonidentity repair fixes the source label, both archive
offsets, the two even delay coordinates, and finally the delayed odd value.
The argument P is the arm prediction as a function of r. -/
def retest (p u v l a w r : K) : Bool :=
  let C := a+p
  let t := g (r+u) - p
  let n : Nine := ⟨p,0,u,v,w,0,C,l-C,0⟩
  accepts (complete n t) t

def fits (p u v l : K) (P : K → K) : Bool :=
  let h := heal P
  let a := coeff h
  let w := offset h
  decide (∀ r, P r ≠ missing P) &&
  (decide (∀ r, h r = arm a w r) &&
  (if a = 0 then true else retest p u v l a w (damaged P)))

def possible (p u v l : K) := fits p u v l (predict p u v l)

theorem recovers_arm {P : K → K} {a w r : K} (err : OneError P a w r) :
    ∀ x, heal P x = arm (coeff (heal P)) (offset (heal P)) x := by
  intro x
  rw [heals err, coeff_eq]
  by_cases eq : a = 0
  · subst a
    have ident : ∀ z, arm 0 z x = x := fun z => by rw [arm, add_zero, g_g, add_sub]
    rw [ident, ident]
  · rw [offset_eq _ _ eq]

theorem retest_true (n : Nine) (t : K) (hq : n.q = 0) (hz : n.z = 0)
    (ex : Exception n t) :
    retest n.p n.u n.v (n.C+n.d) (n.C-n.p) n.w (n.r t) = true := by
  have dd : ∀ a b : K, a+b-a=b := by decide
  have dt : g (n.r t + n.u) - n.p = t := by rw [r, sub_add, g_g, add_sub]
  have slot := n.forced t (regular_returns n t ex)
  have key : (⟨n.p,0,n.u,n.v,n.w,0,n.C,n.d,0⟩ : Nine) = {n with D := 0} := by
    show (⟨n.p,0,n.u,n.v,n.w,0,n.C,n.d,0⟩ : Nine) = (⟨n.p,n.q,n.u,n.v,n.w,n.z,n.C,n.d,0⟩ : Nine)
    rw [hq, hz]
  have restore : complete {n with D := 0} t = n := by
    rw [complete, ← slot]
  simp only [retest, dt, sub_add, dd, key, restore]
  exact decide_eq_true ex.2.2

theorem fit_certificate (n : Nine) (t : K) (hq : n.q = 0) (hz : n.z = 0)
    (ex : Exception n t) : possible n.p n.u n.v (n.C+n.d) = true := by
  have err := one_error n t hq hz ex
  let P := predict n.p n.u n.v (n.C+n.d)
  change fits n.p n.u n.v (n.C+n.d) P = true
  unfold fits
  refine Bool.and_eq_true_iff.mpr ⟨decide_eq_true ?_, Bool.and_eq_true_iff.mpr
    ⟨decide_eq_true ?_, ?_⟩⟩
  · exact (omitted err _).mpr (missing_eq err)
  · exact recovers_arm err
  · rw [heals err, coeff_eq, repaired_input err]
    split
    · rfl
    · next h =>
      rw [offset_eq _ _ h]
      exact retest_true n t hq hz ex

/-- Every concrete exception would survive this test for at least one
admitted key. Rejection does not require counting lifts of a key. -/
theorem projection (n : Nine) (t : K) (ex : Exception n t) :
    ∃ p u l : K, possible p u 0 l = true ∨ possible p u 1 l = true := by
  obtain ⟨m, s, hq, hz, hv, em⟩ := normalize n t ex
  have fits' := fit_certificate m s hq hz em
  refine ⟨m.p, m.u, m.C+m.d, ?_⟩
  rcases hv with h | h
  · exact Or.inl (h ▸ fits')
  · exact Or.inr (h ▸ fits')

/-- The original service definition projects to an admitted key if
the actuator differs from D at even one input. -/
theorem coverage (c : Cal) (u : U c) (x y : K) (bad : cur c .F 5 x y ≠ (extract c).D) :
    ∃ p u l : K, possible p u 0 l = true ∨ possible p u 1 l = true := by
  rw [cur_F5] at bad
  obtain ⟨k, h⟩ := release_necessary c u
  have hx : (extract c).e x = k :=
    Classical.byContradiction (fun ne => bad ((h x).2 ne))
  apply projection (extract c) x
  refine ⟨bad, fun a ne => (h a).2 ?_, fun a => (h a).1.trans hx.symm⟩
  exact fun eq => ne ((extract c).e_bij.1 (eq.trans hx.symm))

#print axioms regular_returns
#print axioms recovers_arm
#print axioms retest_true
#print axioms fit_certificate
#print axioms projection
#print axioms coverage

end A3.Exclusion
