import Region

/-!
# Sharpness from asking the same and the other question

The quantity being bounded is the sum, across the two first questions,
of the squared Bloch lengths of the first signed observables, averaged
over the common seed. This is an upper proof. Attainment is separate.
-/

namespace Sequential
open Std Lean.Grind

variable {K : Type} [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
  [IsLinearOrder K] [OrderedRing K]

def axis (j : Four K) :=
  comb 1 (-1) (comb 1 1 j.pp.t j.pm.t) (comb 1 1 j.mp.t j.mm.t)

omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem project (j : Four K) (w : V K) : dot (axis j) w = row j w := by
  simp only [axis, row, dot, comb]
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem dotL (u v w : V K) (a b : K) :
    dot (comb a b u v) w = a*dot u w+b*dot v w := by
  simp only [dot, comb]
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem dotR (u v w : V K) (a b : K) :
    dot w (comb a b u v) = a*dot w u+b*dot w v := by
  simp only [dot, comb]
  grind

omit [LE K] [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem symDot (u v : V K) : dot u v = dot v u := by unfold dot; grind

theorem twoDirs (j : Four K) (u v : V K) (h : dot u v = 0) (a b : K) :
    2*(a*row j u + b*row j.swap v) ≤ 1+a*a*dot u u+b*b*dot v v := by
  let t := 16*(a*a*dot u u+b*b*dot v v)
  have bd (e : Eff K) (x y : K) (hx : x*x=a*a) (hy : y*y=b*b) :
      32*(x*dot e.t u + y*dot e.t v) ≤ e.p*(16+t) := by
    have l : dot (comb (4*x) (4*y) u v) (comb (4*x) (4*y) u v) ≤ t := by
      rw [expand, h]
      unfold t
      rw [← hx, ← hy]
      grind
    have hh := outcome e _ l
    rw [dotR] at hh
    grind
  have aa := bd j.pp a b rfl rfl
  have ab := bd j.pm a (-b) rfl (by grind)
  have ba := bd j.mp (-a) b (by grind) rfl
  have bb := bd j.mm (-a) (-b) (by grind) (by grind)
  have z : (j.pp.p+j.pm.p+j.mp.p+j.mm.p)*(16+t) = 16+t := by rw [j.total]; grind
  simp only [row, Four.swap, t] at *
  grind

theorem axial (j : Four K) : dot (axis j) (axis j) ≤ 1 := by
  let v : V K := ⟨0,0,0⟩
  have h := twoDirs j (axis j) v (by simp only [v,dot]; grind) 1 0
  rw [← project] at h
  grind

/-- A complete row of a joint POVM bounds every transverse contrast. -/
theorem lateral (j : Four K) (e : V K) (he : dot e e = 1 ∨ e = ⟨0,0,0⟩) :
    row j.swap e * row j.swap e + dot (axis j) (axis j) ≤ 1 + row j e*row j e := by
  rcases he with he | he
  · let w := comb 1 (-row j e) (axis j) e
    have hw : dot w e = 0 := by unfold w; rw [dotL, project, he]; grind
    have h := twoDirs j w e hw 1 (row j.swap e)
    have z : row j w = dot (axis j) (axis j)-row j e*row j e := by
      rw [← project j w]; unfold w; rw [dotR, project j e]; grind
    have zz : dot w w = dot (axis j) (axis j)-row j e*row j e := by
      unfold w; rw [expand, he, project j e]; grind
    rw [he,z,zz] at h
    grind
  · have a := axial j
    subst e
    have r (k : Four K) : row k ⟨0,0,0⟩ = 0 := by simp only [row,dot]; grind
    rw [r, r]
    grind

theorem ortho (u e f : V K) (he : dot e e ≤ 1) (hf : dot f f ≤ 1) (h : dot e f=0) :
    dot u e*dot u e + dot u f*dot u f ≤ dot u u := by
  have a := OrderedRing.mul_le_mul_of_nonneg_left he (sq (dot u e))
  have b := OrderedRing.mul_le_mul_of_nonneg_left hf (sq (dot u f))
  have z := norm (comb 1 (-1) u (comb (dot u e) (dot u f) e f))
  rw [expand, expand, dotR, h] at z
  grind

theorem toUnit (root : Roots K) (inv : Inverses K) (u : V K) :
    ∃ e : V K, ∃ a : K, dot e e = 1 ∧ 0 ≤ a ∧ a*a = dot u u ∧
      ∀ w, dot u w = a*dot e w := by
  obtain ⟨a, ha, aa⟩ := root _ (norm u)
  by_cases pos : 0 < a
  · obtain ⟨b, _, ba⟩ := inv a pos
    refine ⟨comb b 0 u u, a, ?_, ha, aa, ?_⟩
    · rw [expand, ← aa]
      have h : (b*a)*(b*a) = 1 := by rw [ba]; grind
      grind
    · intro w
      rw [dotL]
      have h := congrArg (fun t => t*dot u w) ba
      grind
  · have z : a = 0 := by grind
    refine ⟨⟨1,0,0⟩, a, by unfold dot; grind, ha, aa, ?_⟩
    intro w
    have h := sq u.x
    have i := sq u.y
    have k := sq u.z
    unfold dot at aa ⊢
    rw [z] at aa ⊢
    have f (t : K) (q : t*t ≤ 0) : t=0 := by
      have s := reflect (a:=t) (b:=0) (by grind) (by grind)
      have r := reflect (a:=-t) (b:=0) (by grind) (by grind)
      grind
    rw [f u.x (by grind), f u.y (by grind), f u.z (by grind)]
    grind

/-- Maximizing a linear functional in a ball may be restricted to its sphere. -/
theorem onSphere (root : Roots K) (inv : Inverses K) (w u : V K) (h : dot u u ≤ 4) :
    ∃ v : V K, dot v v=4 ∧ dot w u ≤ dot w v := by
  obtain ⟨e,a,he,ha,_,l⟩ := toUnit root inv w
  refine ⟨comb 2 0 e e, by rw [expand,he]; grind, ?_⟩
  rw [l u, l, dotR, he]
  have q := norm (comb 2 (-1) e u)
  rw [expand, he] at q
  apply OrderedRing.mul_le_mul_of_nonneg_left _ ha
  grind

/-- Zero contrasts may use the zero axis, avoiding any basis choice. -/
theorem pairAxis (root : Roots K) (inv : Inverses K) (u : V K) :
    ∃ e : V K, ∃ a : K, (dot e e=1 ∨ e=⟨0,0,0⟩) ∧ (0<a ∨ e=⟨0,0,0⟩) ∧
      a*a=dot u u ∧ ∀ w, dot w u=a*dot w e := by
  obtain ⟨e,a,he,ha,aa,l⟩ := toUnit root inv u
  by_cases pos : 0 < a
  · refine ⟨e,a,.inl he,.inl pos,aa,?_⟩
    intro w
    rw [symDot w u,l,symDot e w]
  · refine ⟨⟨0,0,0⟩,a,.inr rfl,.inr rfl,aa,?_⟩
    intro w
    rw [symDot w u,l]
    have z : a=0 := by grind
    rw [z]
    grind

theorem contrast (root : Roots K) (inv : Inverses K) (u v : V K)
    (hu : dot u u=4) (hv : dot v v=4) :
    ∃ e f : V K, ∃ a b : K, (dot e e=1 ∨ e=⟨0,0,0⟩) ∧
     (dot f f=1 ∨ f=⟨0,0,0⟩) ∧ dot e f=0 ∧ a*a+b*b=16 ∧
     (∀ w, dot w u+dot w v=a*dot w e) ∧ (∀ w, dot w u-dot w v=b*dot w f) := by
  obtain ⟨e,a,he,pa,aa,l⟩ := pairAxis root inv (comb 1 1 u v)
  obtain ⟨f,b,hf,pb,bb,m⟩ := pairAxis root inv (comb 1 (-1) u v)
  refine ⟨e,f,a,b,he,hf,?_,?_,?_,?_⟩
  · rcases pa with pa|pa
    · rcases pb with pb|pb
      · have t := m (comb 1 1 u v)
        rw [symDot _ f,l f,symDot f e, dotR,dotL,dotL,hu,hv,symDot v u] at t
        have p := OrderedRing.mul_pos pa pb
        by_cases hp : 0 < dot e f
        · have := OrderedRing.mul_pos p hp
          grind
        by_cases hn : 0 < -dot e f
        · have := OrderedRing.mul_pos p hn
          grind
        grind
      · rw [pb]; unfold dot; grind
    · rw [pa]; unfold dot; grind
  · rw [aa,bb,expand,expand,hu,hv]; grind
  · intro w; have x := l w; rw [dotR] at x; grind
  · intro w; have x := m w; rw [dotR] at x; grind


def pair (f g : V K) (u v : V K) :=
  dot f u + dot f v + dot g u - dot g v

theorem planePair {u v e f : V K} {a b : K}
    (h : a*a+b*b=16)
    (l : ∀ w, dot w u+dot w v=a*dot w e)
    (m : ∀ w, dot w u-dot w v=b*dot w f)
    (x y : V K) (t : K) :
    2*t*pair x y u v ≤ 4*(t*t + dot x e*dot x e+dot y f*dot y f) := by
  have z := sq (4*dot x e-a*t)
  have zz := sq (4*dot y f-b*t)
  have k := congrArg (fun r => r*t*t) h
  have q : pair x y u v = a*dot x e+b*dot y f := by
    have := l x; have := m y; unfold pair; grind
  rw [q]
  grind

theorem unitBound (u : V K) (h : dot u u=1 ∨ u=⟨0,0,0⟩) : dot u u ≤ 1 := by
  rcases h with h|h
  · grind
  · rw [h]; unfold dot; grind

/-- Bound on a signed linear combination over all four preparations.
The two pairs share a source, so use common extremising contrasts. -/
theorem bothPairs (rt : Roots K) (iv : Inverses K) (s : Source K)
    (x y z w : V K) (r t L : K)
    (cond : ∀ e f : V K, (dot e e=1 ∨ e=⟨0,0,0⟩) → (dot f f=1 ∨ f=⟨0,0,0⟩) →
      dot e f=0 → dot x e*dot x e + dot y f*dot y f +
      dot z e*dot z e + dot w f*dot w f ≤ L) :
    2*(r*pair x y s.u s.v + t*pair z w s.u s.v) ≤ 4*(r*r+t*t+L) := by
  let d := comb r t x z
  let g := comb r t y w
  obtain ⟨u,hu,pu⟩ := onSphere rt iv (comb 1 1 d g) s.u (diam s.haa s.hbb)
  obtain ⟨v,hv,pv⟩ := onSphere rt iv (comb 1 (-1) d g) s.v (diam s.hab s.hba)
  obtain ⟨e,f,a,b,he,hf,ef,h,l,m⟩ := contrast rt iv u v hu hv
  have q := cond e f he hf ef
  have su := planePair h l m x y r
  have sv := planePair h l m z w t
  have hh (i j : V K) :
      r*pair x y i j + t*pair z w i j =
      dot (comb 1 1 d g) i + dot (comb 1 (-1) d g) j := by
    simp only [d,g,pair,dotL]
    grind
  have z1 : 2*(r*pair x y u v+t*pair z w u v) ≤ 4*(r*r+t*t+L) := by grind
  rw [hh] at z1 ⊢
  grind

theorem energyB (rt : Roots K) (iv : Inverses K) (s : Source K)
    (j k : Four K) {B : K} (hb : 4*B=B4 s j k) :
    B*B ≤ dot (axis j) (axis j)+dot (axis k) (axis k) := by
  let z : V K := ⟨0,0,0⟩
  have h := bothPairs rt iv s (axis j) (axis k) z z B 0
      (dot (axis j) (axis j)+dot (axis k) (axis k)) (by
    intro e f he hf ef
    have l := ortho (axis j) e f (unitBound e he) (unitBound f hf) ef
    have m := ortho (axis k) e f (unitBound e he) (unitBound f hf) ef
    have := sq (dot (axis j) f)
    have := sq (dot (axis k) e)
    have e0 : dot z e=0 := by unfold z dot; grind
    have f0 : dot z f=0 := by unfold z dot; grind
    rw [e0,f0]
    grind)
  have t : pair (axis j) (axis k) s.u s.v=4*B := by
    rw [hb]; simp only [pair,project,B4,first,rowFlip]; grind
  rw [t] at h
  grind

theorem twoMeters (j l : Four K) (align : axis j=axis l)
    (e f : V K) (he : dot e e=1 ∨ e=⟨0,0,0⟩) (hf : dot f f=1 ∨ f=⟨0,0,0⟩)
    (ef : dot e f=0) :
    dot (axis l.swap) e*dot (axis l.swap) e + dot (axis j.swap) f*dot (axis j.swap) f
      ≤ 2 - dot (axis j) (axis j) := by
  have le := lateral l e he
  have jf := lateral j f hf
  have a := ortho (axis j) e f (unitBound e he) (unitBound f hf) ef
  rw [← project l e,← align] at le
  rw [← project j f] at jf
  rw [project,project]
  grind

theorem energySX (rt : Roots K) (iv : Inverses K) (s : Source K)
    (j k l m : Four K) (jl : axis j=axis l) (km : axis k=axis m)
    {S X : K} (hs : 4*S=B4 s l.swap m.swap) (hx : 4*X=X4 s j k) :
    S*S+X*X ≤ 4-dot (axis j) (axis j)-dot (axis k) (axis k) := by
  have h := bothPairs rt iv s (axis l.swap) (axis m.swap) (axis k.swap) (axis j.swap) S X
      (4-dot (axis j) (axis j)-dot (axis k) (axis k)) (by
    intro e f he hf ef
    have a := twoMeters j l jl e f he hf ef
    have b := twoMeters k m km f e hf he (by rw [symDot,ef])
    grind)
  have t : pair (axis l.swap) (axis m.swap) s.u s.v=4*S := by
    rw [hs]; simp only [pair,project,B4,first,rowFlip]; grind
  have v : pair (axis k.swap) (axis j.swap) s.u s.v=4*X := by
    rw [hx]; simp only [pair,project,X4,second,rowFlip]; grind
  rw [t,v] at h
  grind


omit [LT K] [LawfulOrderLT K] [IsLinearOrder K] [OrderedRing K] in
theorem axisUnique (j k : Four K) (h : ∀ w, yes j w = yes k w ∧ no j w = no k w) :
    axis j=axis k := by
  have z (w : V K) : dot (axis j) w=dot (axis k) w := by
    rw [project,project]
    have a := h w; have b := h (⟨0,0,0⟩)
    simp only [yes,no,probability,row,dot] at a b ⊢
    grind
  have a := z ⟨1,0,0⟩
  have b := z ⟨0,1,0⟩
  have c := z ⟨0,0,1⟩
  cases eqj : axis j
  cases eqk : axis k
  rw [eqj,eqk] at a b c
  unfold dot at a b c
  grind

def sizeSq (j : Four K) := dot (axis j) (axis j)

inductive Measured (K : Type) [CommRing K] [LE K] [LT K] [LawfulOrderLT K]
    [IsLinearOrder K] [OrderedRing K] : K → K → K → K → Prop
  | trial (p : Half K) (s : Source K) (f g : Device K) (u v : Meter K) (B S X : K)
    (hb : 16*B = bit0 s (joint p f u) + bit0 s (joint p f v) +
                  bit1 s (joint p g u) + bit1 s (joint p g v))
    (hs : 8*S = bit0 s (joint p f u).swap + bit1 s (joint p g v).swap)
    (hx : 8*X = bit1 s (joint p f v).swap + bit0 s (joint p g u).swap) :
    Measured K B S X (sizeSq (joint p f v) + sizeSq (joint p g u))
  | mix {B S X Q b s x q : K} (a c : K) (ha : 0 ≤ a) (hc : 0 ≤ c) (ho : a+c=1)
    (left : Measured K B S X Q) (right : Measured K b s x q) :
    Measured K (a*B+c*b) (a*S+c*s) (a*X+c*x) (a*Q+c*q)

theorem forget {B S X Q : K} (h : Measured K B S X Q) : Experiment K B S X := by
  induction h with
  | trial p s f g u v B S X hb hs hx => exact Experiment.trial p s f g u v B S X hb hs hx
  | mix a b ha hb ho _ _ hl hr => exact Experiment.mix _ _ ha hb ho hl hr

theorem includeStrength {B S X : K} (h : Experiment K B S X) :
    ∃ Q, Measured K B S X Q := by
  induction h with
  | trial p s f g u v B S X hb hs hx => exact ⟨_, Measured.trial p s f g u v B S X hb hs hx⟩
  | mix a b ha hb ho _ _ hl hr =>
    obtain ⟨_,l⟩ := hl
    obtain ⟨_,r⟩ := hr
    exact ⟨_,Measured.mix a b ha hb ho l r⟩

def squared (w : K) := (4*w-2)*(4*w-2)

theorem jensen (u v a c : K) (ha : 0 ≤ a) (hc : 0 ≤ c) (ho : a+c=1) :
    squared (a*u+c*v) ≤ a*squared u+c*squared v := by
  have z := nnMul (nnMul ha hc) (sq (4*u-4*v))
  have e : squared (a*u+c*v)+a*c*((4*u-4*v)*(4*u-4*v)) =
     a*squared u+c*squared v := by
    have h : c=1-a := by grind
    rw [h]; unfold squared; grind
  grind

/-- Q is twice the mean squared sharpness over both first-reader queries
and the common seed. S and X are conditional successes of the final reader. -/
theorem measuredBound (rt : Roots K) (iv : Inverses K)
    {B S X Q : K} (h : Measured K B S X Q) :
    squared B ≤ Q ∧ Q ≤ 2 ∧ squared S+squared X+Q ≤ 4 := by
  induction h with
  | trial p s f g u v B S X hb hs hx =>
    have eq0 := axisUnique _ _ (independent p f v u)
    have eq1 := axisUnique _ _ (independent p g u v)
    have ss := scoreB s (flipped _ (jointComplete p f u)) (flipped _ (jointComplete p g v)) hs
    have xx := scoreX s (jointComplete p f v) (jointComplete p g u) hx
    have firstScore : 8*B = bit0 s (joint p f v)+bit1 s (joint p g u) := by
      rw [marg0 s p f u v,marg1 s p g v u] at hb
      grind
    have bb := scoreB s (jointComplete p f v) (jointComplete p g u) firstScore
    have low := energyB rt iv s _ _ bb
    have high := energySX rt iv s _ _ _ _ eq0 eq1 ss xx
    have a := axial (joint p f v)
    have b := axial (joint p g u)
    unfold squared sizeSq
    grind
  | @mix B S X Q b s x q a c ha hc ho _ _ hl hr =>
    have bb := jensen B b a c ha hc ho
    have ss := jensen S s a c ha hc ho
    have xx := jensen X x a c ha hc ho
    have l := OrderedRing.mul_le_mul_of_nonneg_left hl.1 ha
    have r := OrderedRing.mul_le_mul_of_nonneg_left hr.1 hc
    have ll := OrderedRing.mul_le_mul_of_nonneg_left hl.2.1 ha
    have rr := OrderedRing.mul_le_mul_of_nonneg_left hr.2.1 hc
    have ls := OrderedRing.mul_le_mul_of_nonneg_left hl.2.2 ha
    have rs := OrderedRing.mul_le_mul_of_nonneg_left hr.2.2 hc
    grind

theorem sharpness (rt : Roots K) (iv : Inverses K) {B S X Q : K} (h : Measured K B S X Q) :
    squared B+squared X ≤ 2 ∧ squared S ≤ 2 ∧
    squared B ≤ Q ∧ Q ≤ 2 ∧ squared S+squared X+Q ≤ 4 :=
  ⟨(instrumentRegion (forget h)).1,(instrumentRegion (forget h)).2,measuredBound rt iv h⟩

theorem secondCeiling (rt : Roots K) (iv : Inverses K) {B S X Q C : K}
    (h : Measured K B S X Q) (hc : 2*C=S+X) : 2*squared C + Q ≤ 4 := by
  have z := (measuredBound rt iv h).2.2
  have q := sq (2*S-2*X)
  have j : 2*squared C + 2*((2*S-2*X)*(2*S-2*X)) = squared S+squared X := by
    unfold squared
    have e : 4*C-2 = 2*(S+X)-2 := by grind
    rw [e]
    grind
  grind

end Sequential

#print axioms Sequential.twoDirs
#print axioms Sequential.lateral
#print axioms Sequential.contrast
#print axioms Sequential.energyB
#print axioms Sequential.energySX
#print axioms Sequential.axisUnique
#print axioms Sequential.includeStrength
#print axioms Sequential.forget
#print axioms Sequential.measuredBound
#print axioms Sequential.sharpness
#print axioms Sequential.secondCeiling
