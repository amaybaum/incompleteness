import Planar

/-!
# Extracting the first and final signed Bloch vectors

A pair of single-Kraus answers is tested against every complex ket.
The four probing kets below identify the coefficients of a signed
effect. The composition lemma is for complex matrices as well.
-/
namespace Sequential
namespace Converse
open Std Lean.Grind

variable {K : Type} [CommRing K]

def compose (a b : Matrix2 K) : Matrix2 K := ⟨back b a.u,back b a.v⟩

theorem composeAct (a b : Matrix2 K) (w : Row K) :
    act (compose a b) w = act a (act b w) := by
  simp only [compose,act,back,realP,imagP]
  congr 1 <;> grind

structure GatePair (K : Type) [CommRing K] where
  plus : Matrix2 K
  minus : Matrix2 K
  normed : ∀ w, norm2 (act plus w) + norm2 (act minus w) = norm2 w

def GatePair.device (k : GatePair K) : Device K :=
  ⟨[k.plus],[k.minus],by
    intro w
    have := k.normed w
    simp only [send,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]
    grind⟩

def firstSignal (k : GatePair K) (w : Row K) :=
  norm2 (act k.plus w) - norm2 (act k.minus w)

def lastSignal (k : GatePair K) (f : Dir K) (w : Row K) :=
  signal f (act k.plus w) + signal f (act k.minus w)

def linearSignal (z x : K) (w : Row K) := z*(moment w).x+x*(moment w).y

section
variable [LE K]

/-- The second question exchanges input coordinates and exchanges
the two chosen output meters by a common reflection on both branches. -/
def reorient (k : GatePair K) (r : Setup K) (s : Dir K) : GatePair K :=
  ⟨compose (mirror s) (compose k.plus (hadamard r)),
   compose (mirror s) (compose k.minus (hadamard r)), by
    intro w
    simp only [composeAct,mirrorNorm,k.normed,(hadamardLaw r w).1]⟩

theorem firstTurn {k : GatePair K} (r : Setup K) (s : Dir K) {z x : K}
    (h : ∀ w, firstSignal k w = linearSignal z x w) :
    ∀ w, firstSignal (reorient k r s) w = linearSignal x z w := by
  intro w
  unfold firstSignal at h ⊢
  simp only [reorient,composeAct,mirrorNorm]
  rw [h]
  simp only [linearSignal,(hadamardLaw r w).2.1,(hadamardLaw r w).2.2]
  grind

theorem lastTurn {k : GatePair K} (r : Setup K) {s f g : Dir K}
    (ex : angle s = exchange f g) {z x : K}
    (h : ∀ w, lastSignal k g w = linearSignal z x w) :
    ∀ w, lastSignal (reorient k r s) f w = linearSignal x z w := by
  intro w
  unfold lastSignal at h ⊢
  simp only [reorient,composeAct,exchangeLaw ex]
  rw [h]
  simp only [linearSignal,(hadamardLaw r w).2.1,(hadamardLaw r w).2.2]
  grind

def signed (j : Four K) (w : Row K) :=
  expect j.pp w + expect j.pm w - expect j.mp w - expect j.mm w

theorem signedForm (j : Four K) (w : Row K) :
    signed j w = (j.pp.p+j.pm.p-j.mp.p-j.mm.p)*norm2 w + dot (axis j) (moment w) := by
  simp only [signed,axis,comb,expect,dot]
  grind

end

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

theorem probe {j : Four K} {z x : K} (h : ∀ w, signed j w = linearSignal z x w) :
    axis j = ⟨z,x,0⟩ := by
  have e (w : Row K) := (signedForm j w).symm.trans (h w)
  have a := e ⟨1,0,0,0⟩
  have b := e ⟨0,0,1,0⟩
  have c := e ⟨1,0,1,0⟩
  have d := e ⟨1,0,0,1⟩
  cases eq : axis j
  simp only [eq,linearSignal,dot,moment,norm2] at a b c d
  congr 1 <;> grind

theorem axisFirst (p : Half K) {k : GatePair K} {z x : K}
    (h : ∀ w, firstSignal k w = linearSignal z x w) (v : Meter K) :
    axis (joint p k.device v) = ⟨z,x,0⟩ := by
  apply probe
  intro w
  rw [← h]
  have a := branchLaw p k.device.plus v w
  have b := branchLaw p k.device.minus v w
  simp only [marginal,expectAdd,GatePair.device,send,List.map_cons,List.map_nil,
    List.sum_cons,List.sum_nil] at a b
  simp only [signed,joint,GatePair.device,firstSignal]
  grind

theorem axisLast (p : Half K) {k : GatePair K} {z x : K} {s f : Dir K}
    (hs : angle s = f) (h : ∀ w, lastSignal k f w = linearSignal z x w) :
    axis (joint p k.device (lamp s)).swap = ⟨z,x,0⟩ := by
  apply probe
  intro w
  rw [← h]
  have a := lampLaw s (act k.plus w)
  have b := lampLaw s (act k.minus w)
  rw [hs] at a b
  simp only [signed,Four.swap,joint,effAt,actual,GatePair.device,wire,
    List.flatMap_cons,List.flatMap_nil,List.append_nil,meterPull,lastSignal]
  grind

end Converse
end Sequential

#print axioms Sequential.Converse.composeAct
#print axioms Sequential.Converse.firstTurn
#print axioms Sequential.Converse.lastTurn
#print axioms Sequential.Converse.probe
#print axioms Sequential.Converse.axisFirst
#print axioms Sequential.Converse.axisLast
