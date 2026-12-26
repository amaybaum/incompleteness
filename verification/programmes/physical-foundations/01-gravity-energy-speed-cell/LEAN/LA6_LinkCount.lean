/-
LA6_LinkCount. The link count cannot feed the local gravity argument (A3: T5; A2: finding 6).
Model: X stands for R_ab, T for the matter tensor with its constant absorbed; both symmetric. A null vector is
(p0, p1, p2, p3) with p0^2 = p1^2 + p2^2 + p3^2, direction n = p/p0. The local first law with the single-link entropy density
h(n) = |n1|+|n2|+|n3| reads h(n) X(k,k) = T(k,k) for every direction. All over an ordered field.
 link_count_fails   then X(k,k) = T(k,k) = 0 for every null k: only "matter" proportional to the metric is left
 metric_ok          that remaining case does obey the law (the hypothesis isn't empty)
 isotropic_ok       nearest failure: with a direction-free density nonzero X = T is allowed
The proof uses only the seven directions (1,0,0), .., (1,2,2)/3, (2,3,6)/7, (3,6,2)/7, (6,2,3)/7 and sign changes. A3's paper proof
used analytic curves; none is needed, and finitely many directions suffice.
Does NOT say: that an average over directions fails, or that another count (one weighted with direction) fails.
-/
open Lean.Grind
set_option linter.unusedSectionVars false
set_option maxHeartbeats 40000
namespace LA6
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
/-- a symmetric tensor by its ten entries, and its value on (p0,p1,p2,p3) twice -/
structure Sym (R : Type) where
  (a00 a11 a22 a33 a01 a02 a03 a12 a13 a23 : R)
def Sym.on (t : Sym R) (a b c d : R) : R := t.a00*(a*a) + t.a11*(b*b) + t.a22*(c*c) + t.a33*(d*d)
  + 2*(t.a01*(a*b) + t.a02*(a*c) + t.a03*(a*d) + t.a12*(b*c) + t.a13*(b*d) + t.a23*(c*d))
/-- the local relation with the link count. The direction is written as size a >= 0 and sign u = ±1 per axis, so
|n1|+|n2|+|n3| = (a+b+c)/p0; it is multiplied by p0^3 -/
def LinkLaw (X T : Sym R) : Prop := ∀ p a b c u v w : R, 0 < p → 0 ≤ a → 0 ≤ b → 0 ≤ c → u*u = 1 → v*v = 1 → w*w = 1 →
  p*p = a*a + b*b + c*c → (a+b+c) * X.on p (u*a) (v*b) (w*c) = p * T.on p (u*a) (v*b) (w*c)
/-- a sign-dependent linear relation that holds for all signs holds term by term -/
theorem signs (m m1 m2 m3 m4 m5 m6 : R) (h : ∀ u v w : R, u*u = 1 → v*v = 1 → w*w = 1 →
    m + u*m1 + v*m2 + w*m3 + u*v*m4 + u*w*m5 + v*w*m6 = 0) :
    m = 0 ∧ m1 = 0 ∧ m2 = 0 ∧ m3 = 0 ∧ m4 = 0 ∧ m5 = 0 ∧ m6 = 0 := by
  have n : (-1:R)*(-1) = 1 := by grind
  have i : (1:R)*1 = 1 := by grind
  have a := h 1 1 1 i i i; have b := h (-1) (-1) 1 n n i; have c := h (-1) 1 (-1) n i n; have d := h 1 (-1) (-1) i n n
  have e := h (-1) (-1) (-1) n n n; have f := h 1 1 (-1) i i n; have g := h 1 (-1) 1 i n i; have k := h (-1) 1 1 n i i
  clear h n i
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> grind
theorem parts {X T : Sym R} (h : LinkLaw X T) (p a b c : R) (hp : 0 < p) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (e : p*p = a*a + b*b + c*c) :
    (a+b+c)*(X.a00*(p*p) + X.a11*(a*a) + X.a22*(b*b) + X.a33*(c*c)) = p*(T.a00*(p*p) + T.a11*(a*a) + T.a22*(b*b) + T.a33*(c*c)) ∧
    p*a*((a+b+c)*X.a01 - p*T.a01) = 0 ∧ p*b*((a+b+c)*X.a02 - p*T.a02) = 0 ∧ p*c*((a+b+c)*X.a03 - p*T.a03) = 0 ∧
    a*b*((a+b+c)*X.a12 - p*T.a12) = 0 ∧ a*c*((a+b+c)*X.a13 - p*T.a13) = 0 ∧ b*c*((a+b+c)*X.a23 - p*T.a23) = 0 := by
  have := signs ((a+b+c)*(X.a00*(p*p) + X.a11*(a*a) + X.a22*(b*b) + X.a33*(c*c)) - p*(T.a00*(p*p) + T.a11*(a*a) + T.a22*(b*b) + T.a33*(c*c)))
    (2*(p*a*((a+b+c)*X.a01 - p*T.a01))) (2*(p*b*((a+b+c)*X.a02 - p*T.a02))) (2*(p*c*((a+b+c)*X.a03 - p*T.a03)))
    (2*(a*b*((a+b+c)*X.a12 - p*T.a12))) (2*(a*c*((a+b+c)*X.a13 - p*T.a13))) (2*(b*c*((a+b+c)*X.a23 - p*T.a23)))
    (fun u v w hu hv hw => by
      have := h p a b c u v w hp ha hb hc hu hv hw e
      simp only [Sym.on] at this
      rw [show u*a*(u*a) = a*a by grind, show v*b*(v*b) = b*b by grind, show w*c*(w*c) = c*c by grind] at this
      clear hu hv hw e h; grind)
  obtain ⟨h0, h1, h2, h3, h4, h5, h6⟩ := this
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · clear h1 h2 h3 h4 h5 h6; grind
  all_goals (clear h e; grind)
theorem two (x t : R) (h1 : 5*x - 3*t = 0) (h2 : 11*x - 7*t = 0) : x = 0 ∧ t = 0 := by constructor <;> grind
/-- numerical part: the two traces -/
theorem diag (x0 x1 x2 x3 t0 t1 t2 t3 : R) (e1 : x0 + x1 = t0 + t1) (e2 : x0 + x2 = t0 + t2) (e3 : x0 + x3 = t0 + t3)
    (e4 : 5*(9*x0 + x1 + 4*x2 + 4*x3) = 3*(9*t0 + t1 + 4*t2 + 4*t3))
    (e5 : 11*(49*x0 + 4*x1 + 9*x2 + 36*x3) = 7*(49*t0 + 4*t1 + 9*t2 + 36*t3))
    (e6 : 11*(49*x0 + 9*x1 + 36*x2 + 4*x3) = 7*(49*t0 + 9*t1 + 36*t2 + 4*t3))
    (e7 : 11*(49*x0 + 36*x1 + 4*x2 + 9*x3) = 7*(49*t0 + 36*t1 + 4*t2 + 9*t3)) :
    (x1 = -x0 ∧ x2 = -x0 ∧ x3 = -x0) ∧ (t1 = -t0 ∧ t2 = -t0 ∧ t3 = -t0) := by
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_, ?_⟩⟩ <;> grind
theorem trace {X T : Sym R} (h : LinkLaw X T) (p a b c : R) (hp : 0 < p) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (e : p*p = a*a + b*b + c*c) :
    (a+b+c)*(X.a00*(p*p) + X.a11*(a*a) + X.a22*(b*b) + X.a33*(c*c)) = p*(T.a00*(p*p) + T.a11*(a*a) + T.a22*(b*b) + T.a33*(c*c)) :=
  (parts h p a b c hp ha hb hc e).1
theorem axes {X T : Sym R} (h : LinkLaw X T) :
    X.a00 + X.a11 = T.a00 + T.a11 ∧ X.a00 + X.a22 = T.a00 + T.a22 ∧ X.a00 + X.a33 = T.a00 + T.a33 := by
  have o : (0:R) < 1 := OrderedRing.zero_lt_one
  refine ⟨?_, ?_, ?_⟩
  · have := trace h 1 1 0 0 o (by grind) (by grind) (by grind) (by grind); clear h; grind
  · have := trace h 1 0 1 0 o (by grind) (by grind) (by grind) (by grind); clear h; grind
  · have := trace h 1 0 0 1 o (by grind) (by grind) (by grind) (by grind); clear h; grind
theorem sevens {X T : Sym R} (h : LinkLaw X T) :
    11*(49*X.a00 + 9*X.a11 + 36*X.a22 + 4*X.a33) = 7*(49*T.a00 + 9*T.a11 + 36*T.a22 + 4*T.a33) ∧
    11*(49*X.a00 + 36*X.a11 + 4*X.a22 + 9*X.a33) = 7*(49*T.a00 + 36*T.a11 + 4*T.a22 + 9*T.a33) := by
  have o : (0:R) < 1 := OrderedRing.zero_lt_one
  constructor
  · have := trace h 7 3 6 2 (by grind) (by grind) (by grind) (by grind) (by grind); clear h; grind
  · have := trace h 7 6 2 3 (by grind) (by grind) (by grind) (by grind) (by grind); clear h; grind
theorem q3 {X T : Sym R} (h : LinkLaw X T) :
    5*(9*X.a00 + X.a11 + 4*X.a22 + 4*X.a33) = 3*(9*T.a00 + T.a11 + 4*T.a22 + 4*T.a33) ∧
    5*X.a01 - 3*T.a01 = 0 ∧ 5*X.a02 - 3*T.a02 = 0 ∧ 5*X.a03 - 3*T.a03 = 0 ∧
    5*X.a12 - 3*T.a12 = 0 ∧ 5*X.a13 - 3*T.a13 = 0 ∧ 5*X.a23 - 3*T.a23 = 0 := by
  have o : (0:R) < 1 := OrderedRing.zero_lt_one
  have ⟨y0, y1, y2, y3, y4, y5, y6⟩ := parts h 3 1 2 2 (by grind) (by grind) (by grind) (by grind) (by grind)
  clear h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · clear y1 y2 y3 y4 y5 y6; grind
  · clear y0 y2 y3 y4 y5 y6; grind
  · clear y0 y1 y3 y4 y5 y6; grind
  · clear y0 y1 y2 y4 y5 y6; grind
  · clear y0 y1 y2 y3 y5 y6; grind
  · clear y0 y1 y2 y3 y4 y6; grind
  · clear y0 y1 y2 y3 y4 y5; grind
theorem q7 {X T : Sym R} (h : LinkLaw X T) :
    11*(49*X.a00 + 4*X.a11 + 9*X.a22 + 36*X.a33) = 7*(49*T.a00 + 4*T.a11 + 9*T.a22 + 36*T.a33) ∧
    11*X.a01 - 7*T.a01 = 0 ∧ 11*X.a02 - 7*T.a02 = 0 ∧ 11*X.a03 - 7*T.a03 = 0 ∧
    11*X.a12 - 7*T.a12 = 0 ∧ 11*X.a13 - 7*T.a13 = 0 ∧ 11*X.a23 - 7*T.a23 = 0 := by
  have o : (0:R) < 1 := OrderedRing.zero_lt_one
  have ⟨y0, y1, y2, y3, y4, y5, y6⟩ := parts h 7 2 3 6 (by grind) (by grind) (by grind) (by grind) (by grind)
  clear h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · clear y1 y2 y3 y4 y5 y6; grind
  · clear y0 y2 y3 y4 y5 y6; grind
  · clear y0 y1 y3 y4 y5 y6; grind
  · clear y0 y1 y2 y4 y5 y6; grind
  · clear y0 y1 y2 y3 y5 y6; grind
  · clear y0 y1 y2 y3 y4 y6; grind
  · clear y0 y1 y2 y3 y4 y5; grind
theorem on_metric (t : Sym R) (d1 : t.a11 = -t.a00) (d2 : t.a22 = -t.a00) (d3 : t.a33 = -t.a00) (o1 : t.a01 = 0) (o2 : t.a02 = 0)
    (o3 : t.a03 = 0) (o4 : t.a12 = 0) (o5 : t.a13 = 0) (o6 : t.a23 = 0) (p a b c : R) (hp : p*p = a*a + b*b + c*c) :
    t.on p a b c = 0 := by
  simp only [Sym.on, d1, d2, d3, o1, o2, o3, o4, o5, o6, hp]; clear hp d1 d2 d3 o1 o2 o3 o4 o5 o6; grind
theorem link_count_fails (X T : Sym R) (h : LinkLaw X T) (p a b c : R) (hp : p*p = a*a + b*b + c*c) :
    X.on p a b c = 0 ∧ T.on p a b c = 0 := by
  have ⟨x1, x2, x3⟩ := axes h
  have ⟨w0, v0⟩ := sevens h
  have ⟨y0, y1, y2, y3, y4, y5, y6⟩ := q3 h
  have ⟨z0, z1, z2, z3, z4, z5, z6⟩ := q7 h
  have ⟨⟨d1, d2, d3⟩, d4, d5, d6⟩ := diag _ _ _ _ _ _ _ _ x1 x2 x3 y0 z0 w0 v0
  exact ⟨on_metric X d1 d2 d3 (two _ _ y1 z1).1 (two _ _ y2 z2).1 (two _ _ y3 z3).1 (two _ _ y4 z4).1 (two _ _ y5 z5).1 (two _ _ y6 z6).1 p a b c hp,
    on_metric T d4 d5 d6 (two _ _ y1 z1).2 (two _ _ y2 z2).2 (two _ _ y3 z3).2 (two _ _ y4 z4).2 (two _ _ y5 z5).2 (two _ _ y6 z6).2 p a b c hp⟩
/-- with a direction-free density (here 1) the relation X(k,k) = T(k,k) has solutions with matter -/
theorem isotropic_ok : ∃ X T : Sym Rat, (∀ p a b c, X.on p a b c = T.on p a b c) ∧ X.on 1 1 0 0 ≠ 0 :=
  ⟨⟨1,0,0,0,0,0,0,0,0,0⟩, ⟨1,0,0,0,0,0,0,0,0,0⟩, fun _ _ _ _ => rfl, by decide +kernel⟩
/-- LinkLaw itself is not empty: the metric (-1,1,1,1) obeys it, with X = T = 0 on null vectors -/
theorem metric_ok : LinkLaw (⟨-1,1,1,1,0,0,0,0,0,0⟩ : Sym R) ⟨-1,1,1,1,0,0,0,0,0,0⟩ := by
  intro p a b c u v w _ _ _ _ hu hv hw e
  have : ∀ (q : R), (⟨-1,1,1,1,0,0,0,0,0,0⟩ : Sym R).on p (u*a) (v*b) (w*c) = 0 := by
    intro _; simp only [Sym.on]; grind
  rw [this 0]; grind
end LA6
#print axioms LA6.link_count_fails
#print axioms LA6.metric_ok
#print axioms LA6.isotropic_ok
