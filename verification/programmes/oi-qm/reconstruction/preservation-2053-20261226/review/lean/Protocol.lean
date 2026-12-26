import Factor
/- Two explicit links to the operational language.
   Completeness: the protocol contains the displayed T,X,Y products.
   Soundness: each unnormalised output admits an operator description
   by products, sums and linear branches. No positivity is assumed of
   the intermediate tables or of the matrix of the initial source. -/
open Lean.Grind Std Join Quantum Wigner Distill
namespace Protocol
variable {R : Type} [Field R]
inductive Branch (S : Tab R → Prop) (r : R) : {I : Type} → Mat R I → Prop
  | input (w : Tab R) (h : S w) : Branch S r (matrix r w)
  | prod {I J : Type} {A : Mat R I} {B : Mat R J} :
      Branch S r A → Branch S r B → Branch S r (tens A B)
  | sum {I : Type} {A B : Mat R I} :
      Branch S r A → Branch S r B → Branch S r (plus A B)
  | applyK {I J : Type} {A : Mat R I} (l : List I) (K : J → I → C R) :
      Branch S r A → Branch S r (send l K A)

abbrev Output (R : Type) := R → R → Prop
def complete (w : Tab R) (out : Output R) : Prop :=
    ∀ n m : Nat, 0 < n → 0 < m →
      let u := agree (agree (mk (triple w)) n) m
      out (total u) u.a.a
def sound (r : R) (w : Tab R) (out : Output R) : Prop :=
    ∀ mass p, out mass p →
      ∃ u : Tab R, sigma u = mass ∧ u 0 0 = p ∧ Branch (fun v => v=w) r (matrix r u)

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]
def near (out : Output R) : Prop :=
    ∀ K : R, 3 ≤ K → ∃ mass p, out mass p ∧ 0 < mass ∧ K*(mass-p) ≤ 3*mass

theorem stable (roots : Factor.Roots R) {r : R} (hr : r*r=3)
    {S : Tab R → Prop} (good : ∀ w, S w → sigma w=1 ∧ Family.Q w)
    {I : Type} {A : Mat R I} (h : Branch S r A) : Gram A := by
  induction h with
  | input w hw =>
    have g := good _ hw
    exact Factor.positive roots r hr w g.1 g.2
  | prod _ _ ih jh => exact Quantum.product ih jh
  | sum _ _ ih jh => exact Gram.sum ih jh
  | applyK l K _ ih => exact Quantum.post ih l K

theorem nonnegative (roots : Factor.Roots R) {r : R} (hr : r*r=3)
    {S : Tab R → Prop} (good : ∀ w, S w → sigma w=1 ∧ Family.Q w)
    {I : Type} {A : Mat R I} (h : Branch S r A) (i : I) : 0 ≤ (A i i).1 :=
  Quantum.diagonal (stable roots hr good h) i

theorem converse (roots : Factor.Roots R) {r : R} (hr : r*r=3)
    {w : Tab R} (norm : sigma w=1) (good : Family.Q w)
    {out : Output R} (hs : sound r w out) {mass p : R} (h : out mass p) :
    3*p ≤ mass := by
  obtain ⟨v,hv,hp,hb⟩ := hs _ _ h
  have g : ∀ u, u = w → sigma u=1 ∧ Family.Q u := by
    intro u eq
    rw [eq]
    exact ⟨norm,good⟩
  rw [← hv, ← hp]
  exact Wigner.centre_bound r v (stable roots hr g hb)

theorem distillation_iff (roots : Factor.Roots R) (arch : Distill.Arch R)
    {r : R} (hr : r*r=3) {w : Tab R} (norm : sigma w=1) (pos : Family.O w)
    {out : Output R} (hc : complete w out) (hs : sound r w out) :
    near out ↔ 3*lines w < cube w := by
  have bridge := Edge.determinant_only w pos norm
  constructor
  · intro h
    apply Std.not_le.mp
    intro inside
    obtain ⟨mass,p,hp,hm,e⟩ := h 6 (by grind)
    have := converse roots hr norm (bridge.mpr inside) hs hp
    grind
  · intro outside K hk
    have fail : ¬(3*square w ≤ 1 ∧ cube w ≤ 3*lines w) :=
      fun h => Std.not_le.mpr outside h.2
    obtain ⟨n,m,hn,hm,ht,he⟩ := Edge.triple_suffices arch w pos norm fail K hk
    exact ⟨_,_,hc n m hn hm,ht,he⟩
#print axioms stable
#print axioms converse
#print axioms distillation_iff
end Protocol
