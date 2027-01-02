import Ball
/-! # Alike carriers, third bodies, acts, composite states -/
open Finset
namespace Ball
/-! ## Three alike carriers and a half-step choose the odd sign -/
inductive Lt | o | X | Y | Z deriving DecidableEq
abbrev Word3 := Lt × Lt × Lt
open Lt in
/-- **One run on three alike carriers.** `v`: the answers (±1) of six mutually compatible words in ONE run.
`s`: sign of the line XX, YY, ZZ, the same for every two carriers (alike), also beside a third carrier.
The line XX, YZ, ZY has the opposite sign; that is what a quarter turn on one carrier makes of it (`half_step_line`).  Then s = −1. -/
theorem alike_odd (v : Word3 → ℤ) (pm : ∀ w, v w = 1 ∨ v w = -1) (s : ℤ)
    (l1 : v (o,X,X) = v (X,X,o) * v (X,o,X))             -- same letter twice on carrier 1: no sign
    (l2 : v (Y,Z,Y) = s * (v (X,o,X) * v (Z,Z,Z)))        -- XX on 1,3 with ZZ gives YY
    (l3 : v (Z,Y,Y) = s * (v (o,X,X) * v (Z,Z,Z)))        -- XX on 2,3 with ZZ gives YY
    (l4 : v (Z,Y,Y) = -s * (v (X,X,o) * v (Y,Z,Y)))       -- XX on 1,2 with YZ gives ZY: mixed line
    (hs : s = 1 ∨ s = -1) : s = -1 := by
  rcases hs with rfl | rfl
  · exfalso
    rcases pm (X,X,o) with a | a <;> rcases pm (X,o,X) with b | b <;> rcases pm (Z,Z,Z) with c | c <;>
      rw [a, b] at l1 <;> rw [b, c] at l2 <;> rw [l1, c] at l3 <;> rw [a, l2] at l4 <;> omega
  · rfl
/-- answers of one run: an act on carrier 2 with Y ↦ Z and Z ↦ −Y turns the line XX·YY = s·ZZ into XX·YZ = −s·ZY -/
theorem half_step_line {xx yy zz yz zy s : ℝ} (line : xx * yy = s * zz) (hy : yy = yz) (hz : zz = -zy) : xx * yz = -s * zy := by
  rw [← hy, line, hz]; ring
/-- Even sign, half-steps about every axis, still outside the ball: (1,6,8)/10 and its 24 turned versions (times 10). -/
def turned : List (ℤ × ℤ × ℤ) :=
  ([(1,6,8),(6,8,1),(8,1,6)].flatMap fun (a,b,c) => [(a,b,c),(a,-b,-c),(-a,b,-c),(-a,-b,c)]) ++
  ([(1,8,6),(8,6,1),(6,1,8)].flatMap fun (a,b,c) => [(-a,-b,-c),(-a,b,c),(a,-b,c),(a,b,-c)])
theorem half_steps_dont_replace_sign :
    turned.Nodup ∧ turned.length = 24 ∧
    (∀ s ∈ turned, (s.1, -s.2.2, s.2.1) ∈ turned ∧ (s.2.2, s.2.1, -s.1) ∈ turned ∧ (-s.2.1, s.1, s.2.2) ∈ turned) ∧
    (∀ s ∈ turned, ∀ t ∈ turned, let u := s.1*t.1; let v := s.2.1*t.2.1; let w := s.2.2*t.2.2
      0 ≤ 100+u+v+w ∧ 0 ≤ 100+u-v-w ∧ 0 ≤ 100-u+v-w ∧ 0 ≤ 100-u-v+w) ∧
    (∀ s ∈ turned, s.1^2+s.2.1^2+s.2.2^2 = 101) := by decide +kernel

/-! ## What comparing does to a third body -/
/-- Carrier 1 (averages x, y, z) is compared with half 2 of a pair (2,3).  `p` = chance of the pattern (a, b, c) with c = σab,
`q` = chance × average of the third body's X-answer.  Sum rule also against the third body's answer, pair with E[X₂X₃] = c₁,
E[Y₂X₃] = E[Z₂X₃] = 0, fair single answers.  Then the third body's X is a·c₁·x, and each pattern has chance 1/4. -/
theorem third_body {σ t : ℝ} (hσ : σ = 1 ∨ σ = -1) (q p : Bool → Bool → ℝ)
    (q0 : q true true + q true false + q false true + q false false = 0) (qa : q true true + q true false - q false true - q false false = t)
    (qb : q true true - q true false + q false true - q false false = 0) (qc : σ*(q true true - q true false - q false true + q false false) = 0)
    (p0 : p true true + p true false + p false true + p false false = 1) (pa : p true true + p true false - p false true - p false false = 0)
    (pb : p true true - p true false + p false true - p false false = 0) (pc : σ*(p true true - p true false - p false true + p false false) = 0) :
    ∀ a b, p a b = 1/4 ∧ q a b = p a b * (sg a * t) := by
  have qc' : q true true - q true false - q false true + q false false = 0 := by rcases hσ with rfl | rfl <;> linarith
  have pc' : p true true - p true false - p false true + p false false = 0 := by rcases hσ with rfl | rfl <;> linarith
  have h1 : p true true = 1/4 := by linarith
  have h2 : p true false = 1/4 := by linarith
  have h3 : p false true = 1/4 := by linarith
  have h4 : p false false = 1/4 := by linarith
  intro a b
  cases a <;> cases b <;> refine ⟨by assumption, ?_⟩ <;> first | rw [h1] | rw [h2] | rw [h3] | rw [h4]
  all_goals simp only [sgt, sgf]; linarith
/-- reversing signs and shrinking leads from the octahedron nowhere else, quarter turns and mixtures neither -/
def Oct (s : ℝ × ℝ × ℝ) : Prop := |s.1| + |s.2.1| + |s.2.2| ≤ 1
theorem octahedron_closed {s t : ℝ × ℝ × ℝ} (h : Oct s) (k : Oct t) :
    (∀ a b c : ℝ, |a| ≤ 1 → |b| ≤ 1 → |c| ≤ 1 → Oct (a*s.1, b*s.2.1, c*s.2.2)) ∧ Oct (s.1, s.2.2, -s.2.1) ∧ Oct (-s.2.2, s.2.1, s.1) ∧
    (∀ p : ℝ, 0 ≤ p → p ≤ 1 → Oct (p*s.1+(1-p)*t.1, p*s.2.1+(1-p)*t.2.1, p*s.2.2+(1-p)*t.2.2)) := by
  unfold Oct at *
  refine ⟨fun a b c ha hb hc => ?_, ?_, ?_, fun p p0 p1 => ?_⟩
  · simp only [abs_mul]
    nlinarith [mul_le_mul_of_nonneg_right ha (abs_nonneg s.1), mul_le_mul_of_nonneg_right hb (abs_nonneg s.2.1), mul_le_mul_of_nonneg_right hc (abs_nonneg s.2.2)]
  · simp only [abs_neg]; linarith
  · simp only [abs_neg]; linarith
  · have e : ∀ u v : ℝ, |p*u+(1-p)*v| ≤ p*|u| + (1-p)*|v| := fun u v => by
      have := abs_add_le (p*u) ((1-p)*v); rwa [abs_mul, abs_mul, abs_of_nonneg p0, abs_of_nonneg (by linarith : 0 ≤ 1-p)] at this
    have := e s.1 t.1; have := e s.2.1 t.2.1; have := e s.2.2 t.2.2
    simp only; nlinarith
/-- the octahedron lies in the ball but misses (3/5, 0, 4/5), so containment isn't realization; and it admits a question that the ball doesn't -/
theorem contained_not_filled : (∀ s, Oct s → nsq s ≤ 1) ∧ nsq (3/5,0,4/5) = 1 ∧ ¬ Oct (3/5,0,4/5) ∧
    (∀ s, Oct s → 0 ≤ (1+s.1+s.2.1+s.2.2)/2 ∧ (1+s.1+s.2.1+s.2.2)/2 ≤ 1) ∧ nsq (-2/3,-2/3,-1/3) = 1 ∧ (1+(-2/3)+(-2/3)+(-1/3):ℝ)/2 < 0 := by
  refine ⟨fun s h => ?_, by norm_num [nsq], ?_, fun s h => ?_, by norm_num [nsq], by norm_num⟩
  · unfold Oct at h; unfold nsq
    rw [← sq_abs s.1, ← sq_abs s.2.1, ← sq_abs s.2.2]
    nlinarith [abs_nonneg s.1, abs_nonneg s.2.1, abs_nonneg s.2.2, mul_nonneg (abs_nonneg s.1) (abs_nonneg s.2.1), mul_nonneg (abs_nonneg s.1) (abs_nonneg s.2.2), mul_nonneg (abs_nonneg s.2.1) (abs_nonneg s.2.2)]
  · unfold Oct; simp only [abs_of_pos (show (0:ℝ) < 3/5 by norm_num), abs_of_pos (show (0:ℝ) < 4/5 by norm_num), abs_zero]; norm_num
  · unfold Oct at h
    have := neg_abs_le s.1; have := le_abs_self s.1; have := neg_abs_le s.2.1; have := le_abs_self s.2.1; have := neg_abs_le s.2.2; have := le_abs_self s.2.2
    constructor <;> linarith
/-- if every point of the sphere can be prepared, every affine question has the quantum form |m| ≤ min(e, 1−e) -/
theorem questions_of_full_ball {e m1 m2 m3 : ℝ} (h : ∀ x y z : ℝ, x^2+y^2+z^2 = 1 → 0 ≤ e + m1*x+m2*y+m3*z ∧ e + m1*x+m2*y+m3*z ≤ 1)
    {n : ℝ} (n0 : 0 < n) (nn : n^2 = m1^2+m2^2+m3^2) : n ≤ e ∧ n ≤ 1 - e := by
  have u : (m1/n)^2+(m2/n)^2+(m3/n)^2 = 1 := by field_simp; linarith
  have k : m1*(m1/n)+m2*(m2/n)+m3*(m3/n) = n := by field_simp; linarith
  have a := (h (-(m1/n)) (-(m2/n)) (-(m3/n)) (by linarith [u, neg_sq (m1/n), neg_sq (m2/n), neg_sq (m3/n)])).1
  have b := (h _ _ _ u).2
  constructor <;> linarith

/-! ## Comparisons after an act on one half: a test of acts -/
/-- Half 2 of a pair with sharp comparisons c₁, c₂, c₃ (product σ) goes through an act with diagonal m₁, m₂, m₃; the pair is then compared with the same sign σ.
The comparison exists exactly if the four numbers below aren't negative: the complete-positivity condition for such acts. -/
theorem acts_tested {σ m1 m2 m3 : ℝ} (c1 c2 c3 : Bool) (hσ : sg c1 * sg c2 * sg c3 = σ) : Four σ (m1*sg c1) (m2*sg c2) (m3*sg c3) ↔ Four 1 m1 m2 m3 := by
  subst hσ; unfold Four
  cases c1 <;> cases c2 <;> cases c3 <;> simp <;> constructor <;> rintro ⟨a, b, c, d⟩ <;> refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith
/-- the mirror Y ↦ −Y keeps every single carrier in the ball and is excluded; half turn and quarter turn pass -/
theorem mirror_excluded : ¬ Four 1 1 (-1) 1 ∧ Four 1 1 (-1) (-1) ∧ Four 1 1 0 0 := by
  unfold Four; norm_num

/-! ## Distinct n-body preparations, and a pair table that isn't quantum -/
/-- sign of a letter: + for not asked, − for X, Y, Z -/
def eta (j : Fin 4) : ℝ := match j with | 0 => 1 | 1 => -1 | 2 => -1 | 3 => -1
/-- two n-body preparations compared carrier by carrier, never full agreement on a carrier ⇒ this alternating sum isn't negative -/
theorem words_positive {A : Type} [Fintype A] (d : Dist A) {n : ℕ} (c : A → Fin n → Fin 4 → ℝ) (w w' : (Fin n → Fin 4) → ℝ)
    (c0 : ∀ ω i, c ω i 0 = 1) (c1 : ∀ ω i j, c ω i j = 1 ∨ c ω i j = -1) (nf : ∀ ω i, ¬ (c ω i 1 = 1 ∧ c ω i 2 = 1 ∧ c ω i 3 = 1))
    (sum : ∀ p, d.mean (fun ω => ∏ i, c ω i (p i)) = w p * w' p) :
    0 ≤ ∑ p : Fin n → Fin 4, (∏ i, eta (p i)) * (w p * w' p) := by
  have e : ∑ p : Fin n → Fin 4, (∏ i, eta (p i)) * (w p * w' p) = d.mean fun ω => ∏ i, ∑ j, eta j * c ω i j := by
    simp_rw [Finset.prod_univ_sum, Fintype.piFinset_univ, Finset.prod_mul_distrib]
    simp_rw [← sum]; unfold Dist.mean; simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  rw [e, ← d.mean_const 0]
  refine d.mono fun ω _ => Finset.prod_nonneg fun i _ => ?_
  have := nf ω i
  rw [Fin.sum_univ_four, c0]; simp only [eta]
  rcases c1 ω i 1 with h1 | h1 <;> rcases c1 ω i 2 with h2 | h2 <;> rcases c1 ω i 3 with h3 | h3 <;> simp_all <;> norm_num
/-- the table W: single Z averages 1/2, E XX = 1/2, E YY = −1/2, all else 0 -/
noncomputable def Wt (i j : Fin 4) : ℝ := match i, j with
  | 0, 0 => 1 | 0, 3 => 1/2 | 3, 0 => 1/2 | 1, 1 => 1/2 | 2, 2 => -1/2 | _, _ => 0
noncomputable def W (p : Fin 2 → Fin 4) : ℝ := Wt (p 0) (p 1)
/-- the quantum pair (2|00⟩ − |11⟩)/√5, as a table of averages -/
noncomputable def Vt (i j : Fin 4) : ℝ := match i, j with
  | 0, 0 => 1 | 0, 3 => 3/5 | 3, 0 => 3/5 | 1, 1 => -4/5 | 2, 2 => 4/5 | 3, 3 => 1 | _, _ => 0
noncomputable def V (p : Fin 2 → Fin 4) : ℝ := Vt (p 0) (p 1)
theorem WV : ∑ i : Fin 4, ∑ j : Fin 4, (eta i * eta j) * (Wt i j * Vt i j) = -(2/5) := by
  simp only [Fin.sum_univ_four, eta, Wt, Vt]; norm_num
theorem W_products {m1 m2 m3 n1 n2 n3 : ℝ} (m : m1^2+m2^2+m3^2 = 1) (n : n1^2+n2^2+n3^2 = 1) :
    0 ≤ 1 + m3/2 + n3/2 + (m1*n1 - m2*n2)/2 := by
  have a : 0 ≤ 1+m3 := by nlinarith [sq_nonneg m1, sq_nonneg m2, sq_nonneg (1+m3)]
  have b : 0 ≤ 1+n3 := by nlinarith [sq_nonneg n1, sq_nonneg n2, sq_nonneg (1+n3)]
  have a' : 1+m3 ≤ 2 := by nlinarith [sq_nonneg m1, sq_nonneg m2, sq_nonneg (1-m3)]
  have b' : 1+n3 ≤ 2 := by nlinarith [sq_nonneg n1, sq_nonneg n2, sq_nonneg (1-n3)]
  have c : (m1*n1-m2*n2)^2 ≤ (m1^2+m2^2)*(n1^2+n2^2) := by nlinarith [sq_nonneg (m1*n2+m2*n1)]
  have e1 : m1^2+m2^2 ≤ 2*(1+m3) := by nlinarith [sq_nonneg (1+m3)]
  have e2 : n1^2+n2^2 ≤ 2*(1+n3) := by nlinarith [sq_nonneg (1+n3)]
  have c2 : (m1*n1-m2*n2)^2 ≤ ((1+m3)+(1+n3))^2 := by
    have := mul_le_mul e1 e2 (by positivity) (by linarith)
    nlinarith [sq_nonneg ((1+m3)-(1+n3))]
  have := abs_le_of_sq_le_sq' c2 (by linarith)
  linarith [this.1]
/-- every comparison of W's two carriers, after any acts that keep the ball: `g`, `h` are the two diagonal entries that count -/
theorem W_comparisons {g h : ℝ} (a : |g| ≤ 1) (b : |h| ≤ 1) : 0 ≤ 1 + g/2 - h/2 := by
  have := abs_le.1 a; have := abs_le.1 b; linarith
/-- **W can't stand beside V** if their carriers can be compared two and two with the sum rule for words -/
theorem W_beside_V {A : Type} [Fintype A] (d : Dist A) (c : A → Fin 2 → Fin 4 → ℝ)
    (c0 : ∀ ω i, c ω i 0 = 1) (c1 : ∀ ω i j, c ω i j = 1 ∨ c ω i j = -1) (nf : ∀ ω i, ¬ (c ω i 1 = 1 ∧ c ω i 2 = 1 ∧ c ω i 3 = 1)) :
    ¬ ∀ p, d.mean (fun ω => ∏ i, c ω i (p i)) = W p * V p := by
  intro s
  have := words_positive d c W V c0 c1 nf s
  rw [← (finTwoArrowEquiv (Fin 4)).symm.sum_comp, Fintype.sum_prod_type] at this
  simp only [finTwoArrowEquiv_symm_apply, W, V, Fin.prod_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one] at this
  rw [WV] at this; norm_num at this
#print axioms alike_odd
#print axioms half_steps_dont_replace_sign
#print axioms third_body
#print axioms octahedron_closed
#print axioms contained_not_filled
#print axioms questions_of_full_ball
#print axioms acts_tested
#print axioms mirror_excluded
#print axioms words_positive
#print axioms W_products
#print axioms W_beside_V
end Ball
