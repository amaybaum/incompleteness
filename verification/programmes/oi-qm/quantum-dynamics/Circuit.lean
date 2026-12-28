import Pullback
import Attain

/-! An actual pair of instruments and a common pair of meters.
In the Z basis the diagonal entries are l+o and l-o, with either sign
of each permitted. In the X basis use the same prescription. -/
namespace Sequential
open Std Lean.Grind
variable {K : Type} [CommRing K]

def ketR (a b : K) : Row K := ⟨a,0,b,0⟩

def gateZ (l o : K) : Matrix2 K := ⟨ketR (l+o) 0, ketR 0 (l-o)⟩
def gateX (l o : K) : Matrix2 K := ⟨ketR l o, ketR o l⟩

structure Knob (K : Type) [CommRing K] where
  l : K
  o : K
  eq : 2*(l*l+o*o)=1

def Knob.a (k : Knob K) := 4*k.l*k.o
def Knob.c (k : Knob K) := 2*(k.l*k.l-k.o*k.o)

theorem circle (k : Knob K) : k.a*k.a+k.c*k.c=1 := by
  have h : (2*(k.l*k.l+k.o*k.o))*(2*(k.l*k.l+k.o*k.o))=1 := by rw [k.eq];grind
  unfold Knob.a Knob.c
  grind

def deviceZ (k : Knob K) : Device K :=
  ⟨[gateZ k.l k.o], [gateZ k.l (-k.o)], by
    intro w
    have h : (2*(k.l*k.l+k.o*k.o))*norm2 w=norm2 w := by rw [k.eq];grind
    simp only [send, gateZ, act, ketR, realP, imagP, norm2, List.map_cons, List.map_nil,
               List.sum_cons, List.sum_nil] at h ⊢
    grind⟩

def deviceX (k : Knob K) : Device K :=
  ⟨[gateX k.l k.o], [gateX k.l (-k.o)], by
    intro w
    have h : (2*(k.l*k.l+k.o*k.o))*norm2 w=norm2 w := by rw [k.eq];grind
    simp only [send, gateX, act, ketR, realP, imagP, norm2, List.map_cons, List.map_nil,
               List.sum_cons, List.sum_nil] at h ⊢
    grind⟩

def meterZ : Meter K :=
  ⟨[ketR 1 0], [ketR 0 1], by
    intro w
    simp only [read, ketR, norm2, mod2, realP, imagP, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    grind⟩

def meterX (d : K) (hd : 2*(d*d)=1) : Meter K :=
  ⟨[ketR d d], [ketR d (-d)], by
    intro w
    have h : 2*(d*d)*norm2 w=norm2 w := by rw [hd];grind
    simp only [read, ketR, norm2, mod2, realP, imagP, List.map_cons, List.map_nil,
               List.sum_cons, List.sum_nil] at h ⊢
    grind⟩

def reverseMeter (m : Meter K) : Meter K :=
  ⟨m.minus, m.plus, by intro w; have := m.normed w; grind⟩

variable [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K]

def zPart (j : Four K) := j.pp.t.x+j.pm.t.x-j.mp.t.x-j.mm.t.x
def xPart (j : Four K) := j.pp.t.y+j.pm.t.y-j.mp.t.y-j.mm.t.y

theorem zOnX (k : Knob K) (p : Half K) {d : K} (hd : 2*(d*d)=1) :
    zPart (joint p (deviceZ k) (meterX d hd)) = k.a ∧
    xPart (joint p (deviceZ k) (meterX d hd)).swap = k.c := by
  have hz : 2*p.h*(2*(d*d))*(4*k.l*k.o)=4*k.l*k.o := by rw [p.two,hd];grind
  have hx : 2*(d*d)*(k.l*k.l-k.o*k.o)=k.l*k.l-k.o*k.o := by rw [hd];grind
  simp only [zPart, xPart, joint, Four.swap, deviceZ, meterX, effAt, wire, gateZ,
    ketR, back, List.flatMap_cons, List.flatMap_nil, List.map_cons, List.map_nil,
    List.cons_append, List.nil_append, effect, rankOne, addE, comb, zeroE, Knob.a, Knob.c]
  grind

theorem xOnZ (k : Knob K) (p : Half K) :
    xPart (joint p (deviceX k) meterZ) = k.a ∧
    zPart (joint p (deviceX k) meterZ).swap = k.c := by
  have h := half p (k.l*k.l-k.o*k.o)
  simp only [zPart, xPart, joint, Four.swap, deviceX, meterZ, effAt, wire, gateX,
    ketR, back, List.flatMap_cons, List.flatMap_nil, List.map_cons, List.map_nil,
    List.cons_append, List.nil_append, effect, rankOne, addE, comb, zeroE, Knob.a, Knob.c]
  grind

theorem sameZ (k : Knob K) (p : Half K) :
    zPart (joint p (deviceZ k) meterZ).swap = 1 := by
  have h : 2*p.h*(2*(k.l*k.l+k.o*k.o))=1 := by rw [p.two,k.eq];grind
  simp only [zPart, joint, Four.swap, deviceZ, meterZ, effAt, wire, gateZ,
    ketR, back, List.flatMap_cons, List.flatMap_nil, List.map_cons, List.map_nil,
    List.cons_append, List.nil_append, effect, rankOne, addE, comb, zeroE]
  grind

theorem sameX (k : Knob K) (p : Half K) {d : K} (hd : 2*(d*d)=1) :
    xPart (joint p (deviceX k) (meterX d hd)).swap = 1 := by
  have h : 2*(d*d)*(2*(k.l*k.l+k.o*k.o))=1 := by rw [hd,k.eq];grind
  simp only [xPart, joint, Four.swap, deviceX, meterX, effAt, wire, gateX,
    ketR, back, List.flatMap_cons, List.flatMap_nil, List.map_cons, List.map_nil,
    List.cons_append, List.nil_append, effect, rankOne, addE, comb, zeroE]
  grind

theorem squareRates (r : Setup K) {j k : Four K} (hj : Complete j) (hk : Complete k)
    {a : K} (u : zPart j = a) (v : xPart k = a) :
    8*rate r a = bit0 (squareSource r) j + bit1 (squareSource r) k := by
  have t := sumZero (squareSource r) j hj
  have w := sumOne (squareSource r) k hk
  have h := scale r a
  have aa : first j (squareSource r).u (squareSource r).v = 4*r.d*zPart j := by
    simp only [first, row, zPart, Source.u, Source.v, squareSource, comb, dot]
    grind
  have bb : first k (squareSource r).u (neg (squareSource r).v) = 4*r.d*xPart k := by
    simp only [first, row, xPart, Source.u, Source.v, squareSource, comb, dot, neg]
    grind
  rw [aa, u] at t
  rw [bb, v] at w
  grind

theorem circuit (r : Setup K) (k : Knob K) (p : Half K) :
    Experiment K (rate r k.a) (rate r 1) (rate r k.c) := by
  let s := squareSource r
  let f := deviceZ k
  let g := deviceX k
  let u : Meter K := meterZ
  let v := meterX r.d r.hd
  have h00 := jointComplete p f u
  have h01 := jointComplete p f v
  have h10 := jointComplete p g u
  have h11 := jointComplete p g v
  apply Experiment.trial p s f g u v
  · have a := squareRates r h01 h10 (zOnX k p r.hd).1 (xOnZ k p).1
    change 8*rate r k.a = bit0 s (joint p f v) + bit1 s (joint p g u) at a
    rw [marg0 s p f u v, marg1 s p g v u]
    grind
  · exact squareRates r (flipped _ h00) (flipped _ h11) (sameZ k p) (sameX k p r.hd)
  · have b := squareRates r (flipped _ h10) (flipped _ h01) (xOnZ k p).2 (zOnX k p r.hd).2
    unfold s
    rw [b]
    grind

theorem reverseRead (p : Half K) (b : Device K) (m : Meter K) (w : V K) :
    yes (joint p b (reverseMeter m)).swap w = no (joint p b m).swap w ∧
    no (joint p b (reverseMeter m)).swap w = yes (joint p b m).swap w :=
  ⟨rfl,rfl⟩

theorem reverseBits (p : Half K) (b : Device K) (m : Meter K) (s : Source K) :
    bit0 s (joint p b (reverseMeter m)).swap = 4-bit0 s (joint p b m).swap ∧
    bit1 s (joint p b (reverseMeter m)).swap = 4-bit1 s (joint p b m).swap := by
  have h := flipped _ (jointComplete p b m)
  have a := h s.aa
  have f := h s.ab
  have g := h s.ba
  have z := h s.bb
  have m1 := reverseRead p b m s.aa
  have m2 := reverseRead p b m s.ab
  have m3 := reverseRead p b m s.ba
  have m4 := reverseRead p b m s.bb
  unfold bit0 bit1
  grind

theorem reverseExperiment {B S X : K} (e : Experiment K B S X) :
    Experiment K B (1-S) (1-X) := by
  induction e with
  | trial p s f g u v B S X hb hs hx =>
    apply Experiment.trial p s f g (reverseMeter u) (reverseMeter v)
    · rw [marg0 s p f (reverseMeter u) u, marg0 s p f (reverseMeter v) v,
          marg1 s p g (reverseMeter u) u, marg1 s p g (reverseMeter v) v]
      exact hb
    · rw [(reverseBits p f u s).1, (reverseBits p g v s).2]
      grind
    · rw [(reverseBits p f v s).2, (reverseBits p g u s).1]
      grind
  | @mix B S X b s x p q hp hq ho _ _ ih jh =>
    have h := Experiment.mix p q hp hq ho ih jh
    have a : p*(1-S)+q*(1-s) = 1-(p*S+q*s) := by grind
    have c : p*(1-X)+q*(1-x) = 1-(p*X+q*x) := by grind
    rwa [a,c] at h

end Sequential
#print axioms Sequential.circle
#print axioms Sequential.zOnX
#print axioms Sequential.xOnZ
#print axioms Sequential.sameZ
#print axioms Sequential.sameX
#print axioms Sequential.squareRates
#print axioms Sequential.circuit
#print axioms Sequential.reverseExperiment
