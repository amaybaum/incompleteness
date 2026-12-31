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

/-! ## 3. Persistent sharpness -/
theorem inv_nn {a : Rat} (h : 0 < a) : 0 ≤ a⁻¹ := Rat.le_of_lt (Rat.inv_pos.2 h)

/-- Finite sums. -/
def sum : Nat → (Nat → Rat) → Rat
  | 0, _ => 0
  | n+1, f => sum n f + f n

/-- A joint state: cell 1, cell 2, correlations; only indices below d matter. -/
structure St where
  al : Nat → Rat
  be : Nat → Rat
  X : Nat → Nat → Rat

def mix (t : Rat) (x y : St) : St :=
  ⟨fun i => t * x.al i + (1-t) * y.al i, fun i => t * x.be i + (1-t) * y.be i,
   fun i j => t * x.X i j + (1-t) * y.X i j⟩

/-- product of the sharp states s·e_i and t·e_j -/
def pr (i j : Nat) (s t : Rat) : St :=
  ⟨fun k => if i = k then s else 0, fun k => if j = k then t else 0,
   fun k l => if i = k then (if j = l then s*t else 0) else 0⟩

/-- C is convex and contains all products of sharp states along the coordinate axes. -/
structure Hull (d : Nat) (C : St → Prop) : Prop where
  conv : ∀ t x y, 0 ≤ t → t ≤ 1 → C x → C y → C (mix t x y)
  prod : ∀ i j s t, i < d → j < d → (s = 1 ∨ s = -1) → (t = 1 ∨ t = -1) → C (pr i j s t)

theorem Hull.eq {C : St → Prop} {x y : St} (h : C x) (h1 : ∀ i, y.al i = x.al i)
    (h2 : ∀ i, y.be i = x.be i) (h3 : ∀ i j, y.X i j = x.X i j) : C y := by
  have : y = x := by
    cases x; cases y; simp only [St.mk.injEq]
    exact ⟨funext h1, funext h2, funext fun i => funext fun j => h3 i j⟩
  rw [this]; exact h

def avg (m : Nat) (y : Nat → St) : St :=
  ⟨fun i => sum m (fun k => (y k).al i) / m, fun i => sum m (fun k => (y k).be i) / m,
   fun i j => sum m (fun k => (y k).X i j) / m⟩

theorem q0 (m : Nat) : (0:Rat) ≤ (m:Rat) := by exact_mod_cast Nat.zero_le m
theorem q1 (M : Rat) (h : 0 ≤ M) : 0 < M+1 ∧ 0 < M+2 ∧ 0 < M+3 := by grind
theorem ne0 {a : Rat} (h : 0 < a) : a ≠ 0 := by grind
theorem g0 (a b : Rat) (ha : 0 < a) (hb : 0 < b) : 0 ≤ a/b := by
  rw [Rat.div_def]; exact Rat.mul_nonneg (Rat.le_of_lt ha) (inv_nn hb)
theorem g1 (a b : Rat) (h3 : 0 < b) (h : a ≤ b) : a/b ≤ 1 := by
  have h1 := Rat.mul_nonneg (show 0 ≤ b - a by grind) (inv_nn h3)
  have : b * b⁻¹ = 1 := Rat.mul_inv_cancel _ (ne0 h3)
  rw [Rat.div_def]; grind
theorem a1 (M S y : Rat) (h2 : M+2 ≠ 0) (h1 : M+1 ≠ 0) :
    (S + y)/(M+2) = (M+1)/(M+2)*(S/(M+1)) + (1-(M+1)/(M+2))*y := by grind
theorem a0 (y : Rat) : (0 + y)/1 = y := by grind
theorem cast1 (m : Nat) : ((m+1 : Nat) : Rat) = (m:Rat) + 1 := by simp [Rat.natCast_add]
theorem cast2 (m : Nat) : ((m+1+1 : Nat) : Rat) = (m:Rat) + 2 := by
  rw [cast1, cast1, Rat.add_assoc]; congr 1
theorem castone : ((0+1 : Nat) : Rat) = 1 := by decide +kernel

theorem avg_mem {d : Nat} {C : St → Prop} (h : Hull d C) (y : Nat → St) (m : Nat)
    (hy : ∀ k, k < m+1 → C (y k)) : C (avg (m+1) y) := by
  induction m with
  | zero =>
    apply Hull.eq (hy 0 (by omega)) <;> intros <;> simp only [avg, sum, castone] <;> exact a0 _
  | succ m ih =>
    obtain ⟨p1, p2, _⟩ := q1 _ (q0 m)
    have k := h.conv (((m:Rat)+1)/((m:Rat)+2)) _ _ (g0 _ _ p1 p2)
      (g1 _ _ p2 (by clear ih hy h; grind)) (ih (fun k hk => hy k (by omega))) (hy (m+1) (by omega))
    apply Hull.eq k <;> intros <;> simp only [avg, mix, cast1, cast2] <;> exact a1 _ _ _ (ne0 p2) (ne0 p1)

theorem w1 (P : Prop) [Decidable P] (c v a b a' b' : Rat)
    (h : v = (1+c)/2*(1/2*a+(1-1/2)*b)+(1-(1+c)/2)*(1/2*a'+(1-1/2)*b')) :
    (if P then v else 0) = (1+c)/2*(1/2*(if P then a else 0)+(1-1/2)*(if P then b else 0))
      +(1-(1+c)/2)*(1/2*(if P then a' else 0)+(1-1/2)*(if P then b' else 0)) := by
  by_cases hP : P
  · simp only [if_pos hP]; exact h
  · simp only [if_neg hP]; clear h; grind
theorem w2 (P Q : Prop) [Decidable P] [Decidable Q] (c v a b a' b' : Rat)
    (h : v = (1+c)/2*(1/2*a+(1-1/2)*b)+(1-(1+c)/2)*(1/2*a'+(1-1/2)*b')) :
    (if P then (if Q then v else 0) else 0) = (1+c)/2*(1/2*(if P then (if Q then a else 0) else 0)
      +(1-1/2)*(if P then (if Q then b else 0) else 0))
      +(1-(1+c)/2)*(1/2*(if P then (if Q then a' else 0) else 0)
      +(1-1/2)*(if P then (if Q then b' else 0) else 0)) := w1 P c _ _ _ _ _ (w1 Q c _ _ _ _ _ h)
theorem z1 (P : Prop) [Decidable P] (c a b a' b' : Rat)
    (h : 0 = (1+c)/2*(1/2*a+(1-1/2)*b)+(1-(1+c)/2)*(1/2*a'+(1-1/2)*b')) :
    0 = (1+c)/2*(1/2*(if P then a else 0)+(1-1/2)*(if P then b else 0))
      +(1-(1+c)/2)*(1/2*(if P then a' else 0)+(1-1/2)*(if P then b' else 0)) := by
  have := w1 P c 0 a b a' b' h
  rw [← this]; simp only [ite_self]
theorem z2 (P Q : Prop) [Decidable P] [Decidable Q] (c a b a' b' : Rat)
    (h : 0 = (1+c)/2*(1/2*a+(1-1/2)*b)+(1-(1+c)/2)*(1/2*a'+(1-1/2)*b')) :
    0 = (1+c)/2*(1/2*(if P then (if Q then a else 0) else 0)
      +(1-1/2)*(if P then (if Q then b else 0) else 0))
      +(1-(1+c)/2)*(1/2*(if P then (if Q then a' else 0) else 0)
      +(1-1/2)*(if P then (if Q then b' else 0) else 0)) := z1 P c _ _ _ _ (z1 Q c _ _ _ _ h)
theorem r1 (c : Rat) (h1 : -1 ≤ c) (h2 : c ≤ 1) : 0 ≤ (1+c)/2 ∧ (1+c)/2 ≤ 1 := by grind

theorem half (d : Nat) {C : St → Prop} (h : Hull d C) (x y : St) (hx : C x) (hy : C y) :
    C (mix (1/2) x y) := h.conv _ _ _ (by decide +kernel) (by decide +kernel) hx hy

/-- c·e_i on cell 1 alone, |c| ≤ 1 -/
theorem ax1 {d : Nat} {C : St → Prop} (h : Hull d C) (i : Nat) (hi : i < d) (c : Rat)
    (h1 : -1 ≤ c) (h2 : c ≤ 1) : C ⟨fun k => if i = k then c else 0, fun _ => 0, fun _ _ => 0⟩ := by
  have a := half d h _ _ (h.prod i i 1 1 hi hi (.inl rfl) (.inl rfl)) (h.prod i i 1 (-1) hi hi (.inl rfl) (.inr rfl))
  have b := half d h _ _ (h.prod i i (-1) 1 hi hi (.inr rfl) (.inl rfl)) (h.prod i i (-1) (-1) hi hi (.inr rfl) (.inr rfl))
  apply Hull.eq (h.conv ((1+c)/2) _ _ (r1 c h1 h2).1 (r1 c h1 h2).2 a b)
  · intro k; exact w1 _ c _ _ _ _ _ (by clear a b h; grind)
  · intro k; exact z1 _ c _ _ _ _ (by clear a b h; grind)
  · intro k l; exact z2 _ _ c _ _ _ _ (by clear a b h; grind)
theorem ax2 {d : Nat} {C : St → Prop} (h : Hull d C) (i : Nat) (hi : i < d) (c : Rat)
    (h1 : -1 ≤ c) (h2 : c ≤ 1) : C ⟨fun _ => 0, fun k => if i = k then c else 0, fun _ _ => 0⟩ := by
  have a := half d h _ _ (h.prod i i 1 1 hi hi (.inl rfl) (.inl rfl)) (h.prod i i (-1) 1 hi hi (.inr rfl) (.inl rfl))
  have b := half d h _ _ (h.prod i i 1 (-1) hi hi (.inl rfl) (.inr rfl)) (h.prod i i (-1) (-1) hi hi (.inr rfl) (.inr rfl))
  apply Hull.eq (h.conv ((1+c)/2) _ _ (r1 c h1 h2).1 (r1 c h1 h2).2 a b)
  · intro k; exact z1 _ c _ _ _ _ (by clear a b h; grind)
  · intro k; exact w1 _ c _ _ _ _ _ (by clear a b h; grind)
  · intro k l; exact z2 _ _ c _ _ _ _ (by clear a b h; grind)
theorem ax3 {d : Nat} {C : St → Prop} (h : Hull d C) (i j : Nat) (hi : i < d) (hj : j < d) (c : Rat)
    (h1 : -1 ≤ c) (h2 : c ≤ 1) :
    C ⟨fun _ => 0, fun _ => 0, fun k l => if i = k then (if j = l then c else 0) else 0⟩ := by
  have a := half d h _ _ (h.prod i j 1 1 hi hj (.inl rfl) (.inl rfl)) (h.prod i j (-1) (-1) hi hj (.inr rfl) (.inr rfl))
  have b := half d h _ _ (h.prod i j 1 (-1) hi hj (.inl rfl) (.inr rfl)) (h.prod i j (-1) 1 hi hj (.inr rfl) (.inl rfl))
  apply Hull.eq (h.conv ((1+c)/2) _ _ (r1 c h1 h2).1 (r1 c h1 h2).2 a b)
  · intro k; exact z1 _ c _ _ _ _ (by clear a b h; grind)
  · intro k; exact z1 _ c _ _ _ _ (by clear a b h; grind)
  · intro k l; exact w2 _ _ c _ _ _ _ _ (by clear a b h; grind)

/-- coordinates bounded by 1, nothing outside the first d -/
structure Bd (d : Nat) (x : St) : Prop where
  a : ∀ i, -1 ≤ x.al i ∧ x.al i ≤ 1
  b : ∀ i, -1 ≤ x.be i ∧ x.be i ≤ 1
  c : ∀ i j, -1 ≤ x.X i j ∧ x.X i j ≤ 1
  a0 : ∀ i, ¬ i < d → x.al i = 0
  b0 : ∀ i, ¬ i < d → x.be i = 0
  c0 : ∀ i j, ¬ i < d ∨ ¬ j < d → x.X i j = 0

theorem sum_zero (n : Nat) : sum n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sum, ih]; grind
theorem sum_if (n i : Nat) (c : Nat → Rat) (D : Rat) :
    sum n (fun k => (if k = i then c k else 0) / D) = if i < n then c i / D else 0 := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum, ih]; grind
theorem sum_if' (n i : Nat) (c : Nat → Rat) :
    sum n (fun k => (if k = i then c k else 0)) = if i < n then c i else 0 := by
  induction n with
  | zero => simp [sum]
  | succ n ih => simp only [sum, ih]; grind

theorem zd (D : Rat) : 0 / D = 0 := by rw [Rat.div_def, Rat.zero_mul]
theorem f1 (M a : Rat) (h1 : M+1 ≠ 0) (h3 : M+3 ≠ 0) : a / ((M+1)*(M+3))
    = (M+1)/(M+3)*0 + (1-(M+1)/(M+3))*(1/2*(a/(M+1)) + (1-1/2)*0) := by grind
theorem f2 (M a : Rat) (h1 : M+1 ≠ 0) (h3 : M+3 ≠ 0) : a / ((M+1)*(M+3))
    = (M+1)/(M+3)*0 + (1-(M+1)/(M+3))*(1/2*0 + (1-1/2)*(a/(M+1))) := by grind
theorem f3 (M a : Rat) (h1 : M+1 ≠ 0) (h3 : M+3 ≠ 0) : a / ((M+1)*(M+3))
    = (M+1)/(M+3)*(a/(M+1)/(M+1)) + (1-(M+1)/(M+3))*(1/2*0 + (1-1/2)*0) := by grind
/-- x/(d²+2d) is a mixture of axis products, for every d ≥ 1 (d = m+1). -/
theorem inclusion (m : Nat) (C : St → Prop) (h : Hull (m+1) C) (x : St) (hx : Bd (m+1) x) :
    C ⟨fun i => x.al i / ((m+1)*(m+1) + 2*(m+1)), fun i => x.be i / ((m+1)*(m+1) + 2*(m+1)),
       fun i j => x.X i j / ((m+1)*(m+1) + 2*(m+1))⟩ := by
  obtain ⟨p1, _, p3⟩ := q1 _ (q0 m)
  have n1 := ne0 p1
  have n2 := ne0 p3
  have c2 := cast1 m
  have A := avg_mem h _ m (fun i hi => ax1 h i hi (x.al i) (hx.a i).1 (hx.a i).2)
  have B := avg_mem h _ m (fun i hi => ax2 h i hi (x.be i) (hx.b i).1 (hx.b i).2)
  have X := avg_mem h _ m (fun i hi => avg_mem h _ m (fun j hj => ax3 h i j hi hj (x.X i j) (hx.c i j).1 (hx.c i j).2))
  have AB := half _ h _ _ A B
  have F := h.conv (((m:Rat)+1)/((m:Rat)+3)) _ _ (g0 _ _ p1 p3) (g1 _ _ p3 (by clear AB X A B hx h; grind)) X AB
  have e : ((m:Rat)+1)*((m:Rat)+1) + 2*((m:Rat)+1) = ((m:Rat)+1)*((m:Rat)+3) := by clear F AB X A B hx h; grind
  rw [e]
  apply Hull.eq F
  · intro i
    have r : (if i < m+1 then x.al i else 0) = x.al i := by
      by_cases hi : i < m+1
      · rw [if_pos hi]
      · rw [if_neg hi, hx.a0 i hi]
    simp only [mix, avg, c2, sum_zero, sum_if', zd, r]; exact f1 _ _ n1 n2
  · intro i
    have r : (if i < m+1 then x.be i else 0) = x.be i := by
      by_cases hi : i < m+1
      · rw [if_pos hi]
      · rw [if_neg hi, hx.b0 i hi]
    simp only [mix, avg, c2, sum_zero, sum_if', zd, r]; exact f2 _ _ n1 n2
  · intro i j
    have k : ∀ k, sum (m+1) (fun l => if k = i then (if l = j then x.X k l else 0) else 0)
        = if k = i then (if j < m+1 then x.X k j else 0) else 0 := by
      intro k
      by_cases hk : k = i
      · simp only [hk, if_true, sum_if']
      · simp only [hk, if_false, sum_zero]
    have r : (if i < m+1 then (if j < m+1 then x.X i j else 0) / ((m:Rat)+1) else 0) = x.X i j / ((m:Rat)+1) := by
      by_cases hi : i < m+1
      · by_cases hj : j < m+1
        · rw [if_pos hi, if_pos hj]
        · rw [if_pos hi, if_neg hj, hx.c0 i j (.inr hj)]
      · rw [if_neg hi, hx.c0 i j (.inl hi), zd]
    simp only [mix, avg, c2, sum_zero, zd, k, sum_if, r]; exact f3 _ _ n1 n2

theorem pow_bern (r : Rat) (h0 : 0 ≤ r) (h1 : r ≤ 1) (n : Nat) : r^n * (1 + n*(1-r)) ≤ 1 := by
  induction n with
  | zero => simp [Rat.pow_zero]; grind
  | succ n ih =>
    have hn : (0:Rat) ≤ (n:Rat) := by exact_mod_cast Nat.zero_le n
    have hp : 0 ≤ r^n := Rat.pow_nonneg h0
    have c2 : ((n+1 : Nat) : Rat) = (n:Rat) + 1 := by simp [Rat.natCast_add]
    have hsq : 0 ≤ (1-r)*(1-r) := Rat.mul_nonneg (by grind) (by grind)
    have q : 0 ≤ r^n * (((n:Rat)+1)*((1-r)*(1-r))) :=
      Rat.mul_nonneg hp (Rat.mul_nonneg (by grind) hsq)
    rw [Rat.pow_succ, c2]
    grind

theorem arch (x : Rat) : ∃ n : Nat, x < n := by
  refine ⟨(x.ceil + 1).toNat, ?_⟩
  have h1 : x ≤ x.ceil := Rat.le_ceil
  have h2 : (x.ceil + 1) ≤ ((x.ceil+1).toNat : Int) := Int.self_le_toNat _
  have h3 : ((x.ceil + 1 : Int) : Rat) ≤ (((x.ceil+1).toNat : Int) : Rat) := by exact_mod_cast h2
  have h4 : ((x.ceil + 1 : Int) : Rat) = (x.ceil : Rat) + 1 := by simp [Rat.intCast_add]
  have h5 : (((x.ceil+1).toNat : Int) : Rat) = (((x.ceil+1).toNat : Nat) : Rat) := by simp
  grind

/-- (r^N ≥ 1/c for all N) ⇒ r ≥ 1 -/
theorem no_shrink (r c : Rat) (h0 : 0 ≤ r) (h : ∀ n : Nat, 1 ≤ c * r^n) : 1 ≤ r := by
  apply Classical.byContradiction
  intro hr
  have hr' : 0 < 1 - r := by grind
  have hc : 1 ≤ c := by have := h 0; simp [Rat.pow_zero] at this; grind
  obtain ⟨n, hn⟩ := arch (c/(1-r))
  have b := pow_bern r h0 (by grind) n
  have k := h n
  have p : 0 < r^n := by
    have := Rat.pow_nonneg h0 (n := n)
    apply Classical.byContradiction; intro g
    have : r^n = 0 := by grind
    rw [this] at k; grind
  have e : c < n*(1-r) := by
    have := Rat.mul_pos (show 0 < (n:Rat) - c/(1-r) by grind) hr'
    have : c/(1-r)*(1-r) = c := by grind
    grind
  have := Rat.mul_pos p (show 0 < n*(1-r) - c by grind)
  grind

theorem u0 (M : Rat) (h : 0 ≤ M) : 0 < (M+1)*(M+1) + 2*(M+1) := by
  have := Rat.mul_pos (show (0:Rat) < M+1 by grind) (show (0:Rat) < M+3 by grind); grind
theorem u1 (D r S Q Q' : Rat) (hD : 0 < D) (hr : 0 ≤ r) (h : Q' ≤ S) (e : r*Q' = Q/D) : Q ≤ D*r*S := by
  have s := Rat.mul_nonneg hr (show 0 ≤ S - Q' by grind)
  have s3 := Rat.mul_nonneg (Rat.le_of_lt hD) (show 0 ≤ r*S - Q/D by grind)
  have s4 : D*(Q/D) = Q := by have := ne0 hD; clear s s3 e; grind
  grind
theorem u2 (K S : Rat) (hS : 0 < S) (h : S ≤ K*S) : 1 ≤ K := by
  apply Classical.byContradiction; intro g
  have := Rat.mul_pos (show 0 < 1 - K by grind) hS
  grind

/-- Full chain. `q x y` = |f x - f y| for an eigen-reading f of the contact Φ, real or complex, ρ = |λ|.
Hull d (image after N steps) is exactly "after N steps every pair of axis readings can be certain"
(with part 1) plus convexity. S = the largest q on B. -/
theorem persistent (m : Nat) (B : St → Prop) (Phi : St → St) (q : St → St → Rat) (rho S : Rat)
    (hB : ∀ x, B x → Bd (m+1) x)
    (hrho : 0 ≤ rho) (heig : ∀ x y, q (Phi x) (Phi y) = rho * q x y)
    (hsc : ∀ (x y : St) (c : Rat), 0 < c →
      q ⟨fun i => x.al i / c, fun i => x.be i / c, fun i j => x.X i j / c⟩
        ⟨fun i => y.al i / c, fun i => y.be i / c, fun i j => y.X i j / c⟩ = q x y / c)
    (hS : ∀ x y, B x → B y → q x y ≤ S) (hSl : ∀ K, (∀ x y, B x → B y → q x y ≤ K) → S ≤ K) (hSp : 0 < S) (N : Nat)
    (hN : Hull (m+1) (fun z => ∃ x, B x ∧ z = Nat.repeat Phi N x)) :
    1 ≤ ((m+1)*(m+1) + 2*(m+1)) * rho^N := by
  have hc := u0 _ (q0 m)
  have hit : ∀ n x y, q (Nat.repeat Phi n x) (Nat.repeat Phi n y) = rho^n * q x y := by
    intro n; induction n with
    | zero => intro x y; simp only [Nat.repeat, Rat.pow_zero, Rat.one_mul]
    | succ n ih =>
      intro x y; simp only [Nat.repeat]
      rw [heig, ih, Rat.pow_succ, Rat.mul_comm (rho^n) rho, Rat.mul_assoc]
  apply u2 _ S hSp
  apply hSl
  intro x y hx hy
  obtain ⟨x', bx, ex⟩ := inclusion m _ hN x (hB x hx)
  obtain ⟨y', bz, ey⟩ := inclusion m _ hN y (hB y hy)
  have e := hsc x y _ hc
  rw [ex, ey, hit] at e
  exact u1 _ _ _ _ _ hc (Rat.pow_nonneg hrho) (hS x' y' bx bz) e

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
    mul (kron X2 I2) (kron X2 I2) = kron I2 I2 := by decide

#print axioms pure_forces_product
#print axioms gate_pure
#print axioms gate_product
#print axioms inclusion
#print axioms no_shrink
#print axioms persistent
#print axioms reflection
end C2
