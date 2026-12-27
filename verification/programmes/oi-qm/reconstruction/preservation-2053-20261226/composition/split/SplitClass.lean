import Compare
import SplitAxis
import Balanced
import Tests
/- Necessity with split operations. No transitive twirl.
   The two correspondence hypotheses in classification_iff describe what
   the original record weights imply and how those weights are represented. -/
open Lean.Grind Std Distill Join SplitFilter SplitAxis SplitCompare Maximal
namespace SplitClass
open OrderedRing
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem cap_axis (arch : Distill.Arch R) {F : Grid R → Prop} (s : Step F) (t : Access F)
    (w : Grid R) (hw : F w) (h : axis w) :
    3*w.a.a ≤ total w := by
  have eq : mass w.b=mass w.c := by
    have k := h.1
    simp only [central,mass] at *; grind
  obtain ⟨hh,ha⟩ := s.rows w hw
  have nA : 0 ≤ A w := ha
  have nH : 0 ≤ H w := hh
  have claim : B w ≤ A w := by
    apply Classical.byContradiction
    intro hn
    have hb : 0 < B w := by grind
    have hp : 0 < H w := by
      have p := t.balanced _ hw
      rw [balance w h] at p
      have := mul_pos (mul_pos hb hb) hb
      apply Classical.byContradiction
      intro h0
      rw [show H w=0 by grind] at p
      grind
    obtain ⟨k,kp,ke,g⟩ := SplitAxis.norm t w hw h hp
    have f := Balanced.bound arch (ratios F) (pass t) (SplitAxis.powers t)
      (step t) (mul_nonneg (le_of_lt kp) nA) g
    exact Std.not_le.mpr (mul_lt_mul_of_pos_left (Std.not_le.mp hn) kp) f
  have := h.1.1
  simp only [total,B,A,mass] at eq claim ⊢
  grind

structure Menu (S : Fam R) (F : Grid R → Prop) : Prop where
  ops : Step F
  additions : Access F
  pair (w : Tab R) : S w → F (Join.mk (Join.pair w))
  triple (w : Tab R) : S w → F (Join.mk (Join.triple w))
  comparison (v : Tab R) (i j : Z) : S v → Good F (shift v i j)

theorem cap (arch : Distill.Arch R) {S : Fam R} {F : Grid R → Prop} (s : Menu S F)
    (v : Tab R) (hv : S v) (i j : Z) (neg : v i j<0)
    (w : Grid R) (hw : F w) (h : central w) :
    3*w.a.a ≤ total w := by
  by_cases l : SplitFilter.linear w
  · exact cap_axis arch s.ops s.additions w hw ⟨h,l⟩
  · have a : ∀ i:Z, i+0=i := by decide
    have b : ∀ i:Z, i-0=i := by decide
    have n : (shift v i j).a.a < 0 := by
      change v (i+0) (j-0)<0
      rw [a,b]; exact neg
    exact cap_nonlin arch s.ops n (s.comparison v i j hv) w hw h l

theorem necessity (arch : Distill.Arch R) {S : Fam R} {F : Grid R → Prop} (s : Menu S F)
    (norm : ∀ w, S w → sigma w=1) : below S ord ∨ below S quant := by
  by_cases all : ∀ w, S w → Family.O w
  · exact .inl fun w hw => ⟨norm w hw,all w hw⟩
  right
  obtain ⟨v,hv⟩ := Classical.not_forall.mp all
  have sv : S v := Classical.byContradiction fun h => hv fun h' => False.elim (h h')
  have bad : ¬Family.O v := fun h => hv (fun _ => h)
  obtain ⟨a,ha⟩ := Classical.not_forall.mp bad
  obtain ⟨b,hb⟩ := Classical.not_forall.mp ha
  have ng := Std.not_le.mp hb
  intro w sw
  refine ⟨norm w sw,?_⟩
  have d := cap arch s v sv a b ng _ (s.pair w sw) (pair_central w)
  have t := cap arch s v sv a b ng _ (s.triple w sw) (triple_central w)
  obtain ⟨pd,_,_,td⟩ := pair_id w
  obtain ⟨pt,_,_,tt⟩ := triple_id w
  rw [norm w sw] at td
  unfold Family.Q
  grind

def bridge (ev : Tests.Events R) := ∀ S, Tests.passes ev S → ∃ F, Menu S F

theorem classification_iff (roots : Factor.Roots R) (arch : Distill.Arch R)
    {r : R} (hr : r*r=3) {ev : Tests.Events R} (both : Tests.formulas r ev)
    (compile : bridge ev) (S : Fam R) :
    Tests.passes ev S ↔ below S ord ∨ below S quant := by
  refine ⟨?_, Tests.suffices_for_tests roots hr both⟩
  intro h
  obtain ⟨F,m⟩ := compile S h
  exact necessity arch m h.1

theorem maximal_iff (roots : Factor.Roots R) (arch : Distill.Arch R)
    {r : R} (hr : r*r=3) {ev : Tests.Events R} (both : Tests.formulas r ev)
    (compile : bridge ev) (S : Fam R) :
    isMaximal (Tests.passes ev) S ↔ S = ord ∨ S = quant := by
  have iff0 := classification_iff roots arch hr both compile
  have oc : Tests.passes ev ord := (iff0 _).mpr (.inl fun _ h => h)
  have qc : Tests.passes ev quant := (iff0 _).mpr (.inr fun _ h => h)
  obtain ⟨⟨w,wo,nq⟩,⟨v,vq,no⟩⟩ := Maximal.distinct (R:=R)
  constructor
  · rintro ⟨hs,h⟩
    rcases (iff0 S).mp hs with o|q
    · exact .inl (funext fun x => propext ⟨o x,h _ oc o x⟩)
    · exact .inr (funext fun x => propext ⟨q x,h _ qc q x⟩)
  · rintro (rfl|rfl)
    · refine ⟨oc,?_⟩
      intro T ct ot
      rcases (iff0 T).mp ct with h|h
      · exact h
      · exact False.elim (nq (h w (ot w wo)))
    · refine ⟨qc,?_⟩
      intro T ct qt
      rcases (iff0 T).mp ct with h|h
      · exact False.elim (no (h v (qt v vq)))
      · exact h
end SplitClass
