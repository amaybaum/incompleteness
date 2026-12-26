import ProductState
import Promote
open Lean.Grind Std Lean.Grind.OrderedRing T9 T9Mask Quantum Scope Transport Join
open T9Compile T9Mixed FibreTest Maximal
namespace Assembly
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def effects (r h : R) : Prop := ∀ (a : Layout) (m : Mask a),
  ∃ f : Quantum.Mat R (Vec a) → R, Lin f ∧ (∀ M, Gram M → 0 ≤ f M) ∧
    ∀ x y, f (base r h a x y) = keep (meets a m x y) 1

def states (r : R) (w : Tab R) := sigma w = 1 ∧ Gram (Wigner.matrix r w)
def pass (S : Fam R) : Prop :=
  (∀ w, S w → sigma w = 1) ∧ ∀ f, invited S f → 0 ≤ FibreTest.weight f

def allPass (S : Fam R) : Prop :=
  (∀ w, S w → sigma w = 1) ∧
  ∀ (s : Supply R), (∀ w ∈ s.labels, S w) →
    ∀ (a : Layout) (p : Split s.layout a) (m : Mask a), 0 ≤ fibre s a p.G p.H m

omit [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem lift (S : Fam R) (f : Finish R) (k : invited S f) :
    ∀ w ∈ f.supply.labels, S w := by
  cases k with
  | single w f hw h =>
    intro v hv
    rw [h v hv]
    exact hw
  | @mixed w v hw hv ne i j n m hn hm =>
    intro u hu
    rw [inputs w v i j hn hm] at hu
    rcases List.mem_append.mp hu with e|e
    · exact (List.mem_replicate.mp e).2.symm ▸ hw
    · simp only [List.mem_singleton] at e
      exact e.symm ▸ hv

omit [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem restrict (S : Fam R) (q : allPass S) : pass S := by
  exact ⟨q.1,fun f hf => q.2 f.supply (lift S f hf) _ f.code.p f.code.tests⟩

theorem totalOrd (s : Supply R) (ok : ∀ w ∈ s.labels, ord w)
    (f : Vec s.layout → Vec s.layout → R) (pos : ∀ x y, 0 ≤ f x y) :
    0 ≤ s.total f := by
  have pos3 (g : Z → R) (hg : ∀ i, 0 ≤ g i) : 0 ≤ sum3 g := by
    have a := hg 0
    have b := hg 1
    have c := hg 2
    unfold sum3
    grind
  induction s with
  | leaf w =>
    rw [Supply.total,sigma]
    exact pos3 _ fun x => pos3 _ fun y => mul_nonneg ((ok w (by simp [Supply.labels])).2 x y) (pos x y)
  | pair s t ih jh =>
    rw [Supply.total]
    apply ih (fun w hw => ok w (by simp [Supply.labels,hw]))
    intro x y
    exact jh (fun w hw => ok w (by simp [Supply.labels,hw])) _ (fun u v => pos _ _)

theorem ordinary (S : Fam R) (b : below S ord) : allPass S := by
  refine ⟨fun w h => (b w h).1,?_⟩
  intro s hs a p m
  rw [fibre_total]
  refine totalOrd _ (fun w hw => b w (hs w hw)) _ ?_
  intro x y
  unfold keep
  split <;> grind

theorem quantum (roots : Roots R) (r h : R) (hr : r*r=3) (hh : h+h=1)
    (ef : effects r h) (S : Fam R) (b : below S (states r)) : allPass S := by
  refine ⟨fun w hw => (b w hw).1,?_⟩
  intro s hs a p m
  obtain ⟨l,ll,good,e⟩ := ef a m
  obtain ⟨u,hu⟩ := roots h (by grind)
  have pd := ProductState.positive r h u hh hu s (fun w hw => (b w (hs w hw)).2)
  have w := ProductState.evaluate r h s _ (pull p l ll)
  simp only [atom_push r h hr hh,e] at w
  rw [fibre_total,w]
  exact good _ (psd_push p _ pd)

theorem split_class (arch : Distill.Arch R) (roots : Roots R) (r h : R)
    (hr : r*r=3) (hh : h+h=1) (ef : effects r h) (S : Fam R) :
    pass S ↔ below S ord ∨ below S (states r) := by
  constructor
  · intro p
    rcases necessary arch S p.1 (fun f k _ => p.2 f k) with e|e
    · exact Or.inl e
    · exact Or.inr fun w hw => ⟨(e w hw).1,Op.promote roots r hr w (e w hw)⟩
  · rintro (e|e)
    · exact restrict _ (ordinary S e)
    · exact restrict _ (quantum roots r h hr hh ef S e)

theorem polyEq (arch : Distill.Arch R) (roots : Roots R) (r h : R)
    (hr : r*r=3) (hh : h+h=1) (ef : effects r h) :
    states r = quant := by
  have p := restrict _ (quantum roots r h hr hh ef (states r) fun _ x => x)
  obtain ⟨_,v,vq,no⟩ := Maximal.distinct (R:=R)
  have back : below (states r) quant := by
    rcases necessary arch _ p.1 (fun f k _ => p.2 f k) with bad|q
    · exact False.elim (no (bad v ⟨vq.1,Op.promote roots r hr v vq⟩))
    · exact q
  exact funext fun x => propext ⟨back x,fun y => ⟨y.1,Op.promote roots r hr x y⟩⟩
end Assembly
