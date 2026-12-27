/-! Second stage, investigator C. Core Lean, no Mathlib. Exact rationals. -/
namespace C2

/-! ## 1. One pure cell forces a product (any dimension) -/
/-- What is assumed of a cell's space: a symmetric bilinear nonnegative form. No dimension, no
definiteness, no module laws are needed. -/
structure Sp where
  V : Type
  add : V → V → V
  sm : Rat → V → V
  ip : V → V → Rat
  ip_comm : ∀ u v, ip u v = ip v u
  ip_add : ∀ u v w, ip (add u v) w = ip u w + ip v w
  ip_sm : ∀ c u w, ip (sm c u) w = c * ip u w
  ip_nn : ∀ u, 0 ≤ ip u u

structure Lin (S : Sp) (L : S.V → Rat) : Prop where
  add : ∀ u v, L (S.add u v) = L u + L v
  sm : ∀ c u, L (S.sm c u) = c * L u

theorem sq_pos {t : Rat} (h : t ≠ 0) : 0 < t*t := by
  rcases (show t < 0 ∨ 0 < t by grind) with g | g
  · have := Rat.mul_pos (show 0 < -t by grind) (show 0 < -t by grind); grind
  · exact Rat.mul_pos g g

theorem ip_two (S : Sp) (a p : S.V) (c d : Rat) :
    S.ip (S.add (S.sm c a) (S.sm d p)) (S.add (S.sm c a) (S.sm d p))
      = c*c*S.ip a a + 2*c*d*S.ip a p + d*d*S.ip p p := by
  have h : ∀ w, S.ip w (S.add (S.sm c a) (S.sm d p)) = c * S.ip a w + d * S.ip p w := by
    intro w; rw [S.ip_comm, S.ip_add, S.ip_sm, S.ip_sm]
  rw [h, S.ip_comm a, S.ip_comm p, S.ip_add, S.ip_add, S.ip_sm, S.ip_sm, S.ip_sm, S.ip_sm, S.ip_comm p a]
  grind

/-- rational circle: from a unit a, any p orthogonal to it and any t≠0, a unit vector. -/
theorem circle (S : Sp) (a p : S.V) (ha : S.ip a a = 1) (hp : S.ip a p = 0) (t : Rat) (ht : t ≠ 0) :
    ∃ u, S.ip u u = 1 ∧ ∀ L, Lin S L →
      (S.ip p p + t*t) * L u = (t*t - S.ip p p) * L a + 2*t * L p := by
  have hN := S.ip_nn p
  have hD : 0 < S.ip p p + t*t := by have := sq_pos ht; grind
  have hD0 : S.ip p p + t*t ≠ 0 := by grind
  have key : ∀ L, Lin S L → (S.ip p p + t*t) *
      L (S.add (S.sm ((t*t - S.ip p p)/(S.ip p p + t*t)) a) (S.sm (2*t/(S.ip p p + t*t)) p))
      = (t*t - S.ip p p) * L a + 2*t * L p := by
    intro L hL
    rw [hL.add, hL.sm, hL.sm]; grind
  refine ⟨_, ?_, key⟩
  rw [ip_two, ha, hp]
  grind

theorem lin_ip (S : Sp) (a : S.V) : Lin S (fun u => S.ip u a) :=
  ⟨fun u v => S.ip_add u v a, fun c u => S.ip_sm c u a⟩

/-- a linear reading that vanishes on unit vectors vanishes (if there is a unit vector) -/
theorem unit_span (S : Sp) (b : S.V) (hb : S.ip b b = 1) (L : S.V → Rat) (hL : Lin S L)
    (h : ∀ v, S.ip v v = 1 → L v = 0) (w : S.V) : L w = 0 := by
  let p := S.add w (S.sm (-(S.ip w b)) b)
  have hp : S.ip b p = 0 := by
    show S.ip b (S.add w (S.sm (-(S.ip w b)) b)) = 0
    rw [S.ip_comm, S.ip_add, S.ip_sm, hb]; grind
  obtain ⟨u, hu, k⟩ := circle S b p hb hp 1 (by decide)
  have k1 := k L hL
  rw [h u hu, h b hb] at k1
  have k2 : L p = L w + -(S.ip w b) * L b := by
    show L (S.add w (S.sm (-(S.ip w b)) b)) = _
    rw [hL.add, hL.sm]
  rw [h b hb] at k2
  grind

theorem no_linear (A B : Rat) (h : ∀ t : Rat, t ≠ 0 → 0 ≤ t*t*A + t*B) : B = 0 := by
  apply Classical.byContradiction
  intro hB
  have hA : 0 ≤ A := by have h1 := h 1 (by decide); have h2 := h (-1) (by decide); grind
  have hs := sq_pos hB
  have hc : 0 < A + 1 := by grind
  have hn : A + 1 ≠ 0 := by grind
  have ht : -(B/(A+1)) ≠ 0 := by
    intro e; apply hB; have : B = -(-(B/(A+1)))*(A+1) := by grind
    rw [this, e]; grind
  have h1 := h _ ht
  have h2 : (-(B/(A+1))*(-(B/(A+1)))*A + -(B/(A+1))*B) * ((A+1)*(A+1)) = -(B*B) := by grind
  have h3 := Rat.mul_nonneg h1 (Rat.le_of_lt (Rat.mul_pos hc hc))
  grind

/-- A pair state (α, β, X) with nonnegative joint local readings. -/
structure PState (S T : Sp) where
  al : S.V
  be : T.V
  X : S.V → T.V → Rat
  linl : ∀ v, Lin S (fun u => X u v)
  linr : ∀ u, Lin T (X u)
  pos : ∀ u v, S.ip u u = 1 → T.ip v v = 1 → 0 ≤ 1 + S.ip u al + T.ip v be + X u v

theorem neg_unit (S : Sp) (a : S.V) (ha : S.ip a a = 1) : S.ip (S.sm (-1) a) (S.sm (-1) a) = 1 := by
  rw [S.ip_sm, S.ip_comm, S.ip_sm, ha]; grind

theorem pure_forces_product (S T : Sp) (r : PState S T) (ha : S.ip r.al r.al = 1)
    (b0 : T.V) (hb0 : T.ip b0 b0 = 1) (u : S.V) (v : T.V) :
    r.X u v = S.ip u r.al * T.ip v r.be := by
  -- X^T α = β
  have step1 : ∀ v, T.ip v r.be - r.X r.al v = 0 := by
    apply unit_span T b0 hb0 (fun v => T.ip v r.be - r.X r.al v)
    · constructor
      · intro x y; show T.ip (T.add x y) r.be - r.X r.al (T.add x y) = _
        rw [T.ip_add, (r.linr r.al).add]; grind
      · intro c x; show T.ip (T.sm c x) r.be - r.X r.al (T.sm c x) = _
        rw [T.ip_sm, (r.linr r.al).sm]; grind
    · intro v hv
      have q := neg_unit S r.al ha
      have p1 := r.pos _ v q hv
      have p2 := r.pos _ _ q (neg_unit T v hv)
      have e1 := (r.linl v).sm (-1) r.al
      have e2 := (r.linl (T.sm (-1) v)).sm (-1) r.al
      have e3 := (r.linr r.al).sm (-1) v
      rw [S.ip_sm, ha, e1] at p1
      rw [S.ip_sm, ha, e2, e3, T.ip_sm] at p2
      show T.ip v r.be - r.X r.al v = 0
      grind
  -- X p v = 0 for p orthogonal to α
  have step2 : ∀ p, S.ip r.al p = 0 → ∀ v, r.X p v = 0 := by
    intro p hp
    apply unit_span T b0 hb0 _ (r.linr p)
    intro v hv
    apply no_linear (1 + T.ip v r.be) (r.X p v)
    intro t ht
    obtain ⟨u, hu, k⟩ := circle S r.al p ha hp t ht
    have k1 := k _ (lin_ip S r.al)
    have k2 := k _ (r.linl v)
    have p1 := r.pos u v hu hv
    have s1 := step1 v
    have hN := S.ip_nn p
    have hD : 0 < S.ip p p + t*t := by have := sq_pos ht; grind
    have pa : S.ip p r.al = 0 := by rw [S.ip_comm]; exact hp
    rw [ha, pa] at k1
    have p2 := Rat.mul_nonneg (Rat.le_of_lt hD) p1
    have e : (S.ip p p + t*t) * (1 + S.ip u r.al + T.ip v r.be + r.X u v)
      = 2 * (t*t*(1 + T.ip v r.be) + t * r.X p v) := by
      have s2 : r.X r.al v = T.ip v r.be := by grind
      rw [s2] at k2
      grind
    grind
  have hq : S.ip r.al (S.add u (S.sm (-(S.ip u r.al)) r.al)) = 0 := by
    rw [S.ip_comm, S.ip_add, S.ip_sm, ha]; grind
  have h2 := step2 _ hq v
  have e1 := (r.linl v).add u (S.sm (-(S.ip u r.al)) r.al)
  have e2 := (r.linl v).sm (-(S.ip u r.al)) r.al
  have s1 := step1 v
  grind

/-! ## 2. A gate acting on the two cells' vectors and keeping the balls, both ways -/
structure Gate (S T : Sp) where
  z : T.V
  hz : ∀ w, T.ip z w = 0
  G1 : S.V → T.V → S.V
  G2 : S.V → T.V → T.V
  H1 : S.V → T.V → S.V
  H2 : S.V → T.V → T.V
  /-- H undoes G and G undoes H -/
  hg1 : ∀ a b, H1 (G1 a b) (G2 a b) = a
  hg2 : ∀ a b, H2 (G1 a b) (G2 a b) = b
  gh1 : ∀ a b, G1 (H1 a b) (H2 a b) = a
  /-- linear -/
  h1lin : ∀ a b x y t, H1 (S.add a (S.sm t x)) (T.add b (T.sm t y)) = S.add (H1 a b) (S.sm t (H1 x y))
  h2lin : ∀ a b x y t, H2 (S.add a (S.sm t x)) (T.add b (T.sm t y)) = T.add (H2 a b) (T.sm t (H2 x y))
  g1sm : ∀ x y t, G1 (S.sm t x) (T.sm t y) = S.sm t (G1 x y)
  /-- both keep the pair of balls -/
  gball : ∀ a b, S.ip a a ≤ 1 → T.ip b b ≤ 1 → S.ip (G1 a b) (G1 a b) ≤ 1 ∧ T.ip (G2 a b) (G2 a b) ≤ 1
  hball : ∀ a b, S.ip a a ≤ 1 → T.ip b b ≤ 1 → S.ip (H1 a b) (H1 a b) ≤ 1 ∧ T.ip (H2 a b) (H2 a b) ≤ 1

theorem ip_line (S : Sp) (a x : S.V) (t : Rat) :
    S.ip (S.add a (S.sm t x)) (S.add a (S.sm t x)) = S.ip a a + 2*t*S.ip a x + t*t*S.ip x x := by
  rw [S.ip_add, S.ip_sm, S.ip_comm a, S.ip_comm x, S.ip_add, S.ip_add, S.ip_sm, S.ip_sm, S.ip_comm x a]
  grind

theorem ip_scale (S : Sp) (x : S.V) (t : Rat) : S.ip (S.sm t x) (S.sm t x) = t*t*S.ip x x := by
  rw [S.ip_sm, S.ip_comm, S.ip_sm]; grind

/-- Two pure cells go to a pure first cell (second: exchange the names). No mixing of the cells and
no representation theory is assumed away. -/
theorem gate_pure (S T : Sp) (g : Gate S T) (a : S.V) (b : T.V) (ha : S.ip a a = 1) (hb : T.ip b b = 1) :
    S.ip (g.G1 a b) (g.G1 a b) = 1 := by
  apply Classical.byContradiction
  intro hne
  have hG := g.gball a b (by grind) (by grind)
  have hm0 := S.ip_nn (g.G1 a b)
  have hcs1 := S.ip_nn (S.add (g.G1 a b) (S.sm 1 a))
  have hcs2 := S.ip_nn (S.add (g.G1 a b) (S.sm (-1) a))
  rw [ip_line, ha] at hcs1 hcs2
  -- small step ε a
  have hbz : ∀ t, T.ip (T.add (g.G2 a b) (T.sm t g.z)) (T.add (g.G2 a b) (T.sm t g.z)) ≤ 1 := by
    intro t; rw [ip_line, T.ip_comm (g.G2 a b) g.z, g.hz, g.hz]; grind
  have he0 : 0 < (1 - S.ip (g.G1 a b) (g.G1 a b))/3 := by grind
  have he1 : (1 - S.ip (g.G1 a b) (g.G1 a b))/3 ≤ 1/3 := by grind
  have he : S.ip (g.G1 a b) (g.G1 a b) = 1 - 3*((1 - S.ip (g.G1 a b) (g.G1 a b))/3) := by grind
  generalize (1 - S.ip (g.G1 a b) (g.G1 a b))/3 = e at he0 he1 he
  have hee : e*e ≤ e := by
    have := Rat.mul_nonneg (Rat.le_of_lt he0) (show 0 ≤ 1 - e by grind); grind
  have p1 : 0 ≤ e * (1 - S.ip (g.G1 a b) a) := Rat.mul_nonneg (Rat.le_of_lt he0) (by grind)
  have p2 : 0 ≤ e * (1 + S.ip (g.G1 a b) a) := Rat.mul_nonneg (Rat.le_of_lt he0) (by grind)
  have q1 := g.hball (S.add (g.G1 a b) (S.sm e a)) (T.add (g.G2 a b) (T.sm e g.z))
    (by rw [ip_line, ha]; grind) (hbz e)
  have q2 := g.hball (S.add (g.G1 a b) (S.sm (-e) a)) (T.add (g.G2 a b) (T.sm (-e) g.z))
    (by rw [ip_line, ha]; grind) (hbz (-e))
  rw [g.h1lin, g.h2lin, g.hg1, g.hg2, ip_line, ip_line, ha, hb] at q1 q2
  have hx0 := S.ip_nn (g.H1 a g.z)
  have hy0 := T.ip_nn (g.H2 a g.z)
  have hE := Rat.mul_pos he0 he0
  have nx : S.ip (g.H1 a g.z) (g.H1 a g.z) = 0 := by
    have : e*e*S.ip (g.H1 a g.z) (g.H1 a g.z) ≤ 0 := by grind
    apply Classical.byContradiction; intro h
    have := Rat.mul_pos hE (show 0 < S.ip (g.H1 a g.z) (g.H1 a g.z) by grind); grind
  have ny : T.ip (g.H2 a g.z) (g.H2 a g.z) = 0 := by
    have : e*e*T.ip (g.H2 a g.z) (g.H2 a g.z) ≤ 0 := by grind
    apply Classical.byContradiction; intro h
    have := Rat.mul_pos hE (show 0 < T.ip (g.H2 a g.z) (g.H2 a g.z) by grind); grind
  have f := (g.gball (S.sm 2 (g.H1 a g.z)) (T.sm 2 (g.H2 a g.z))
    (by rw [ip_scale, nx]; grind) (by rw [ip_scale, ny]; grind)).1
  rw [g.g1sm, g.gh1, ip_scale, ha] at f
  grind

/-- Hence the gate's output on a product has product correlations. -/
theorem gate_product (S T : Sp) (g : Gate S T) (a : S.V) (b : T.V) (ha : S.ip a a = 1) (hb : T.ip b b = 1)
    (r : PState S T) (h1 : r.al = g.G1 a b) (h2 : r.be = g.G2 a b) (u : S.V) (v : T.V) :
    r.X u v = S.ip u (g.G1 a b) * T.ip v (g.G2 a b) := by
  have := pure_forces_product S T r (by rw [h1]; exact gate_pure S T g a b ha hb) b hb u v
  rw [this, h1, h2]

/-! ## 4. Reflection step of the real pair -/
abbrev Mt := List (List Int)
def mul (A B : Mt) : Mt := A.map fun r => (List.range 4).map fun j =>
  ((List.range 4).map fun k => r.getD k 0 * (B.getD k []).getD j 0).sum
def neg (A : Mt) : Mt := A.map (·.map (- ·))
def tr (A : Mt) : Mt := (List.range 4).map fun i => (List.range 4).map fun j => (A.getD j []).getD i 0
def kron (A B : Mt) : Mt := (List.range 4).map fun i => (List.range 4).map fun j =>
  (A.getD (i/2) []).getD (j/2) 0 * (B.getD (i%2) []).getD (j%2) 0
def I2 : Mt := [[1,0],[0,1]]
def X2 : Mt := [[0,1],[1,0]]
def Z2 : Mt := [[1,0],[0,-1]]
def J2 : Mt := [[0,-1],[1,0]]
def act (g r : Mt) : Mt := mul (mul (tr g) r) g
theorem reflection :
    mul (kron X2 J2) (tr (kron I2 J2)) = kron X2 I2 ∧
    (∀ b ∈ [I2, X2, Z2], act (kron X2 I2) (kron I2 b) = kron I2 b ∧
      act (kron X2 I2) (kron X2 b) = kron X2 b ∧ act (kron X2 I2) (kron Z2 b) = neg (kron Z2 b)) ∧
    act (kron X2 I2) (kron J2 J2) = neg (kron J2 J2) ∧
    -- the reflection is improper on cell 1 but a determinant +1 matrix with square 1 on the pair
    mul (kron X2 I2) (kron X2 I2) = kron I2 I2 := by decide +kernel

#print axioms reflection
#print axioms pure_forces_product
#print axioms gate_pure
#print axioms gate_product
end C2
