import Std

open Std Lean.Grind Lean.Grind.OrderedRing

namespace FiniteSupport

variable {R : Type} [Field R]

def sum (f : Bool × Bool → R) :=
  f (true,true)+f (true,false)+f (false,true)+f (false,false)

def gainA (U : Bool → Bool × Bool → R) := sum (fun h => U h.1 h)-1
def gainT (V : Bool → Bool × Bool → R) := sum (fun h => V h.2 h)-1
def miss (Z : Bool × Bool → Bool × Bool → R) (h : Bool × Bool) := Z h h
def residual (L : Bool × Bool → Bool × Bool → R) (M : Bool × Bool → R) (h : Bool × Bool) :=
  L h h-M h

variable {U V : Bool → Bool × Bool → R} {L Z : Bool × Bool → Bool × Bool → R}
    {M N : Bool × Bool → R} {c d : R}

def recipe (c d : R) (U V : Bool → Bool × Bool → R)
    (L Z : Bool × Bool → Bool × Bool → R) :=
  ∀ h j, (1+c+d)*L h j=Z h j+c*U h.1 j+d*V h.2 j

theorem supporting (test : recipe c d U V L Z) (norm : sum M=1) :
    c*gainA U+d*gainT V+sum (miss Z) = 1+(1+c+d)*sum (residual L M) := by
  have h (s t : Bool) := test (s,t) (s,t)
  have a := h true true
  have b := h true false
  have e := h false true
  have f := h false false
  have r := congrArg (fun z => (1+c+d)*z) norm
  simp only [gainA,gainT,sum,miss,residual] at *
  grind

def anchor (M N : Bool × Bool → R) (b : Bool × Bool → Bool) (h : Bool × Bool) :=
  if b h then N h else M h

def shift (M N : Bool × Bool → R) (b : Bool × Bool → Bool) (h : Bool × Bool) :=
  if b h then N h-M h else 0

theorem switch (b : Bool × Bool → Bool) :
    sum (residual L M) = sum (residual L (anchor M N b))+sum (shift M N b) := by
  have e (h : Bool × Bool) :
      residual L M h = residual L (anchor M N b) h+shift M N b h := by
    unfold residual anchor shift
    split <;> grind
  unfold sum
  rw [e,e,e,e]
  grind

def sg (s t : Bool) : R := if s=t then 1 else -1
def poleA (w a : R) (s : Bool) (h : Bool × Bool) := w*(1+a*sg s h.1)
def poleT (w b : R) (t : Bool) (h : Bool × Bool) := w*(1+b*sg t h.2)
def tilt (w a b c d : R) (z h : Bool × Bool) := w*(1-c*a*sg z.1 h.1-d*b*sg z.2 h.2)

theorem compareAll (w a b c d : R) :
    recipe c d (poleA w a) (poleT w b) (fun _ _ => w) (tilt w a b c d) := by
  intro h j
  unfold poleA poleT tilt
  grind

theorem normalize {w : R} (norm : 4*w=1) (a b c d : R) :
    (∀ s, sum (poleA w a s)=1 ∧ sum (poleT w b s)=1) ∧
    (∀ z, sum (tilt w a b c d z)=1) ∧ gainA (poleA w a)=a ∧ gainT (poleT w b)=b := by
  have e := congrArg (fun z => a*z) norm
  have f := congrArg (fun z => b*z) norm
  refine ⟨?_,?_,?_,?_⟩
  · intro s
    cases s <;> simp [sum,poleA,poleT,sg] <;> grind
  · rintro ⟨s,t⟩
    cases s <;> cases t <;> simp [sum,tilt,sg] <;> grind
  · simp [gainA,poleA,sum,sg]
    grind
  · simp [gainT,poleT,sum,sg]
    grind

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem mono {f g : Bool × Bool → R} (h : ∀ j, f j ≤ g j) : sum f ≤ sum g := by
  have a := h (true,true)
  have b := h (true,false)
  have e := h (false,true)
  have f := h (false,false)
  unfold sum
  grind

theorem robust {r : Bool × Bool → R} {β : R}
    (test : recipe c d U V L Z) (norm : sum M=1)
    (ok : ∀ h, 0 ≤ Z h h) (w : 0 ≤ 1+c+d)
    (b : Bool × Bool → Bool) (totalVariation : ∀ i, sum (shift M N i) ≤ β)
    (events : ∀ h, residual L (anchor M N b) h ≤ r h) :
    c*gainA U+d*gainT V ≤ 1+(1+c+d)*(sum r+β) := by
  have id := supporting test norm
  rw [switch (N:=N) b] at id
  have k := mono events
  have j := totalVariation b
  have l := mul_le_mul_of_nonneg_left (show sum (residual L (anchor M N b))+sum (shift M N b) ≤
      sum r+β by grind) w
  have q := mono (f:=fun _ => 0) (g:=miss Z) ok
  have e : sum (fun _ => (0:R))=0 := by unfold sum; grind
  rw [e] at q
  grind

theorem concrete {x y E : R} (hc : 25*c=24) (hd : 25*d=7)
    (support : c*(2*x-1)+d*(2*y-1) ≤ 1+(1+c+d)*E)
    (accuracy : 49 ≤ 50*x) : 25*y ≤ 16+100*E := by
  have a := congrArg (fun t => x*t) hc
  have b := congrArg (fun t => y*t) hd
  have u := congrArg (fun t => E*t) hc
  have v := congrArg (fun t => E*t) hd
  grind

theorem valid {w a b : R} (norm : 4*w=1) (pa : 0 ≤ a) (qa : a ≤ 1)
    (pb : 0 ≤ b) (qb : b ≤ 1) (pc : 0 ≤ c) (pd : 0 ≤ d) (bound : c*a+d*b ≤ 1)
    (z h : Bool × Bool) :
    0 ≤ poleA w a z.1 h ∧ 0 ≤ poleT w b z.2 h ∧ 0 ≤ tilt w a b c d z h := by
  have t : 0 ≤ w := by grind
  have u := mul_nonneg pc pa
  have v := mul_nonneg pd pb
  unfold poleA poleT tilt sg
  refine ⟨mul_nonneg t ?_,mul_nonneg t ?_,mul_nonneg t ?_⟩
  all_goals split <;> try split
  all_goals grind

theorem beyond {b : R} (hc : 25*c=24) (hd : 25*d=7) (hb : 7*b=1) :
    0 ≤ b ∧ b ≤ 1 ∧ c*1+d*b=1 ∧ 1 < 1+b*b := by
  have n : 0 < b := by grind
  have t := mul_pos n n
  have h := congrArg (fun z => b*z) hd
  grind
def recovered (P : Bool → Bool × Bool → R) (g : Bool × Bool → R) (h : Bool × Bool) :=
  P true h*g h+P false h*(1-g h)

theorem peak {w a z : R} (norm : 4*w=1) (pa : 0 ≤ a) (lo : 0 ≤ z) (hi : z ≤ 1)
    (s : Bool) :
    w*(1+a*sg true s)*z+w*(1+a*sg false s)*(1-z) ≤ w*(1+a) := by
  have p := mul_nonneg (show 0 ≤ w by grind) pa
  have x := mul_nonneg p lo
  have y := mul_nonneg p (show 0 ≤ 1-z by grind)
  cases s <;> simp [sg] <;> grind

theorem optimal {w a b : R} (norm : 4*w=1) (pa : 0 ≤ a) (pb : 0 ≤ b)
    (g : Bool × Bool → R) (p : ∀ h, 0 ≤ g h ∧ g h ≤ 1) :
    sum (recovered (poleA w a) g)-1 ≤ a ∧ sum (recovered (poleT w b) g)-1 ≤ b := by
  have u : sum (recovered (poleA w a) g) ≤ sum (fun _ => w*(1+a)) :=
    mono (fun h => peak norm pa (p h).1 (p h).2 h.1)
  have v : sum (recovered (poleT w b) g) ≤ sum (fun _ => w*(1+b)) :=
    mono (fun h => peak norm pb (p h).1 (p h).2 h.2)
  have u₁ := congrArg (fun z => z*a) norm
  have v₁ := congrArg (fun z => z*b) norm
  unfold sum at *
  grind

#check sum
#print axioms sum
#check gainA
#print axioms gainA
#check gainT
#print axioms gainT
#check miss
#print axioms miss
#check residual
#print axioms residual
#check recipe
#print axioms recipe
#check supporting
#print axioms supporting
#check anchor
#print axioms anchor
#check shift
#print axioms shift
#check switch
#print axioms switch
#check sg
#print axioms sg
#check poleA
#print axioms poleA
#check poleT
#print axioms poleT
#check tilt
#print axioms tilt
#check compareAll
#print axioms compareAll
#check normalize
#print axioms normalize
#check mono
#print axioms mono
#check robust
#print axioms robust
#check concrete
#print axioms concrete
#check valid
#print axioms valid
#check beyond
#print axioms beyond
#check recovered
#print axioms recovered
#check peak
#print axioms peak
#check optimal
#print axioms optimal

end FiniteSupport
