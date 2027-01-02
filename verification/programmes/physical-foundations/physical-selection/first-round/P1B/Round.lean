import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Analysis.SpecialFunctions.Arsinh
import Mathlib.Analysis.Convex.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
`K`: mean answers (x,z) a carrier can have. `Test K b b'`: a possible yes/no test.
`Contact K`: x is copied into a fresh note of the same kind, and the old z is found again by
comparing the z-answers of carrier and note. Testing the note with (b,b') and getting "yes"
leaves the carrier in the state written there; it must be a possible one.
`OneWay K`: z = 1 for certain is possible in one way only, written as: near (0,1) the tests
(b, 1 - ε|b|) exist for every ε. -/

open Real

def Test (K : Set (ℝ × ℝ)) (b b' : ℝ) : Prop := ∀ s ∈ K, b * s.1 + b' * s.2 ≤ 1

def Contact (K : Set (ℝ × ℝ)) : Prop := ∀ s ∈ K, ∀ b b', |b| < 1 → 0 < b' → Test K b b' →
  0 < 1 + b * s.1 → ((b + s.1) / (1 + b * s.1), b' * s.2 / (1 + b * s.1)) ∈ K

def OneWay (K : Set (ℝ × ℝ)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ b : ℝ, |b| < δ → Test K b (1 - ε * |b|)

noncomputable def pt (u Q : ℝ) : ℝ × ℝ := (sinh u / cosh u, Q / cosh u)

lemma abs_tanh_lt (u : ℝ) : |sinh u / cosh u| < 1 := by
  have c := cosh_pos u
  rw [abs_div, abs_of_pos c, div_lt_one c, abs_lt]
  have := cosh_sq u
  constructor <;> nlinarith [sinh_lt_cosh u, sinh_lt_cosh (-u), cosh_neg u, sinh_neg u]

lemma abs_tanh_le (u : ℝ) : |sinh u / cosh u| ≤ |u| := by
  have key : ∀ v : ℝ, 0 ≤ v → sinh v / cosh v ≤ v := by
    intro v hv
    rw [div_le_iff₀ (cosh_pos v)]
    have m : MonotoneOn (fun t => t * cosh t - sinh t) (Set.Ici 0) := by
      apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
      · fun_prop
      · fun_prop
      · intro t ht
        rw [interior_Ici] at ht
        have d : HasDerivAt (fun t => t * cosh t - sinh t) (1 * cosh t + t * sinh t - cosh t) t :=
          ((hasDerivAt_id t).mul (hasDerivAt_cosh t)).sub (hasDerivAt_sinh t)
        rw [d.deriv]
        have := sinh_pos_iff.2 (Set.mem_Ioi.1 ht)
        have := mul_pos (Set.mem_Ioi.1 ht) this
        linarith
    have := m (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 hv) hv
    simp at this; linarith
  have c := cosh_pos u
  rcases le_total 0 u with h | h
  · have s : 0 ≤ sinh u := sinh_nonneg_iff.2 h
    rw [abs_of_nonneg (div_nonneg s c.le), abs_of_nonneg h]; exact key u h
  · have k := key (-u) (by linarith)
    rw [sinh_neg, cosh_neg, neg_div] at k
    have s : sinh u ≤ 0 := sinh_nonpos_iff.2 h
    rw [abs_of_nonpos (div_nonpos_of_nonpos_of_nonneg s c.le), abs_of_nonpos h]; exact k

lemma step {K} (h : Contact K) {u Q v b' : ℝ} (p : pt u Q ∈ K) (hb : 0 < b')
    (t : Test K (sinh v / cosh v) b') : pt (u + v) (Q * (b' * cosh v)) ∈ K := by
  have cu := cosh_pos u
  have cv := cosh_pos v
  have cs := cosh_pos (u + v)
  have e : 1 + sinh v / cosh v * (sinh u / cosh u) = cosh (u + v) / (cosh u * cosh v) := by
    rw [cosh_add]; field_simp
  have pos : 0 < 1 + sinh v / cosh v * (pt u Q).1 := by
    show 0 < 1 + sinh v / cosh v * (sinh u / cosh u); rw [e]; positivity
  have r := h _ p _ b' (abs_tanh_lt v) hb t pos
  convert r using 1
  unfold pt
  simp only [e]
  refine Prod.ext ?_ ?_
  · show sinh (u + v) / cosh (u + v) = _
    rw [sinh_add]; field_simp; ring
  · show Q * (b' * cosh v) / cosh (u + v) = _
    field_simp

lemma many {K} (h : Contact K) {u Q v b' : ℝ} (p : pt u Q ∈ K) (hb : 0 < b')
    (t : Test K (sinh v / cosh v) b') (n : ℕ) : pt (u + n * v) (Q * (b' * cosh v) ^ n) ∈ K := by
  induction n with
  | zero => simpa using p
  | succ n ih =>
    have := step h ih hb t
    convert this using 2
    · push_cast; ring
    · ring

/-- No state lies outside the circle. -/
theorem inside_circle {K : Set (ℝ × ℝ)} (h : Contact K) (top : OneWay K) (le1 : ∀ s ∈ K, s.2 ≤ 1)
    {u Q : ℝ} (hQ : 0 < Q) (p : pt u Q ∈ K) : Q ≤ 1 := by
  by_contra hc
  push Not at hc
  -- choose ε with ε|u| small against Q
  obtain ⟨ε, he, hs⟩ : ∃ ε : ℝ, 0 < ε ∧ 1 < Q * (1 - ε * |u|) := by
    refine ⟨(Q - 1) / (2 * Q * (|u| + 1)), by have := abs_nonneg u; apply div_pos <;> nlinarith, ?_⟩
    have hu := abs_nonneg u
    have : Q * ((Q - 1) / (2 * Q * (|u| + 1)) * |u|) ≤ (Q - 1) / 2 := by
      rw [show Q * ((Q - 1) / (2 * Q * (|u| + 1)) * |u|) = (Q - 1) / 2 * (|u| / (|u| + 1)) by
        field_simp]
      have : |u| / (|u| + 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      nlinarith
    nlinarith
  obtain ⟨δ, hd, tests⟩ := top ε he
  obtain ⟨n, hn⟩ := exists_nat_gt (|u| / δ + |u| * ε + 1)
  have hu := abs_nonneg u
  have n1 : (1 : ℝ) < n := by
    have : 0 ≤ |u| / δ := by positivity
    nlinarith [mul_nonneg hu he.le]
  have n0 : (0 : ℝ) < n := by linarith
  set v := -u / n with hv
  have av : |v| = |u| / n := by rw [hv, abs_div, abs_neg, abs_of_pos n0]
  have small : |v| < δ := by
    rw [av, div_lt_iff₀ n0]
    have : |u| / δ < n := by nlinarith [mul_nonneg hu he.le]
    rw [div_lt_iff₀ hd] at this; linarith
  have epsv : ε * |v| < 1 := by
    rw [av, ← mul_div_assoc, div_lt_one n0]
    have : 0 ≤ |u| / δ := by positivity
    linarith
  have tl := abs_tanh_le v
  have hb : 0 < 1 - ε * |sinh v / cosh v| := by nlinarith
  have q := many h p hb (tests _ (lt_of_le_of_lt tl small)) n
  have z : u + n * v = 0 := by rw [hv]; field_simp; ring
  rw [z] at q
  have l := le1 _ q
  simp only [pt, cosh_zero, div_one] at l
  have r1 : 1 - ε * |v| ≤ (1 - ε * |sinh v / cosh v|) * cosh v := by
    have c1 := one_le_cosh v
    nlinarith
  have r2 : 1 - ε * |u| ≤ (1 - ε * |v|) ^ n := by
    have := one_add_mul_le_pow (a := -(ε * |v|)) (by linarith) n
    have e : (n : ℝ) * -(ε * |v|) = -(ε * |u|) := by rw [av]; field_simp
    rw [e] at this
    simpa [sub_eq_add_neg] using this
  have r3 : (1 - ε * |v|) ^ n ≤ ((1 - ε * |sinh v / cosh v|) * cosh v) ^ n :=
    pow_le_pow_left₀ (by linarith) r1 n
  nlinarith

lemma as_pt {x z : ℝ} (hx : |x| < 1) : ∃ u, pt u (z * cosh u) = (x, z) ∧ cosh u ^ 2 * (1 - x ^ 2) = 1 := by
  have hx' := abs_lt.1 hx
  have pos : 0 < 1 - x ^ 2 := by nlinarith
  have sq0 := sqrt_pos.2 pos
  have ss := sq_sqrt pos.le
  refine ⟨arsinh (x / √(1 - x ^ 2)), ?_, ?_⟩
  · have c : cosh (arsinh (x / √(1 - x ^ 2))) = 1 / √(1 - x ^ 2) := by
      have c2 := cosh_sq (arsinh (x / √(1 - x ^ 2)))
      rw [sinh_arsinh, div_pow, ss] at c2
      have c3 : cosh (arsinh (x / √(1 - x ^ 2))) ^ 2 = (1 / √(1 - x ^ 2)) ^ 2 := by
        rw [c2, div_pow, ss]; field_simp; ring
      exact (pow_left_inj₀ (cosh_pos _).le (by positivity) two_ne_zero).1 c3
    unfold pt
    rw [sinh_arsinh, c]
    refine Prod.ext ?_ ?_ <;> simp only [] <;> field_simp
  · have c := cosh_sq (arsinh (x / √(1 - x ^ 2)))
    rw [sinh_arsinh, div_pow, ss] at c
    rw [c]; field_simp; ring

/-- With sign symmetry and mixtures, no state lies outside the circle and the
circle is reached. -/
theorem round_shape {K : Set (ℝ × ℝ)} (h : Contact K) (top : OneWay K)
    (le1 : ∀ s ∈ K, s.2 ≤ 1) (turn : ∀ s ∈ K, (s.1, -s.2) ∈ K) (edge : ∀ s ∈ K, |s.1| ≤ 1)
    (north : ((0 : ℝ), (1 : ℝ)) ∈ K)
    (mix : Convex ℝ K) :
    (∀ s ∈ K, s.1 ^ 2 + s.2 ^ 2 ≤ 1) ∧ (∀ b : ℝ, |b| < 1 → (b, √(1 - b ^ 2)) ∈ K) := by
  have up : ∀ s ∈ K, 0 < s.2 → |s.1| < 1 → s.1 ^ 2 + s.2 ^ 2 ≤ 1 := by
    rintro ⟨x, z⟩ hs hz hx
    obtain ⟨u, e, c⟩ := as_pt (z := z) hx
    have cu := cosh_pos u
    have q := inside_circle h top le1 (u := u) (Q := z * cosh u) (mul_pos hz cu) (by rw [e]; exact hs)
    simp only at hz hx ⊢
    have q2 : z ^ 2 * cosh u ^ 2 ≤ 1 := by
      have : 0 < z * cosh u := mul_pos hz cu
      nlinarith
    have c2 : 0 < cosh u ^ 2 := by positivity
    have : cosh u ^ 2 * (x ^ 2 + z ^ 2) ≤ cosh u ^ 2 * 1 := by nlinarith
    exact le_of_mul_le_mul_left this c2
  have all : ∀ s ∈ K, |s.1| < 1 → s.1 ^ 2 + s.2 ^ 2 ≤ 1 := by
    intro s hs hx
    rcases lt_trichotomy s.2 0 with a | a | a
    · have := up _ (turn s hs) (by simpa using a) hx
      simpa using this
    · rw [a]; have := abs_lt.1 hx; nlinarith
    · exact up s hs a hx
  have endsUp : ∀ s ∈ K, |s.1| = 1 → s.2 ≤ 0 := by
    intro s hs a
    by_contra hz
    push Not at hz
    have z1 := le1 s hs
    set t := s.2 ^ 2 / 8 with ht
    have t0 : 0 < t := by positivity
    have t1 : t ≤ 1 / 8 := by rw [ht]; nlinarith
    have m := mix north hs t0.le (by linarith : 0 ≤ 1 - t) (by ring)
    have e : t • ((0 : ℝ), (1 : ℝ)) + (1 - t) • s = ((1 - t) * s.1, t + (1 - t) * s.2) := by
      refine Prod.ext ?_ ?_ <;> simp
    rw [e] at m
    have small : |(1 - t) * s.1| < 1 := by
      rw [abs_mul, a, abs_of_pos (by linarith)]; linarith
    have c := all _ m small
    simp only at c
    have s1 : s.1 ^ 2 = 1 := by rw [← sq_abs, a]; norm_num
    have g : ((1 - t) * s.2) ^ 2 ≤ (t + (1 - t) * s.2) ^ 2 := by
      have : 0 ≤ (1 - t) * s.2 := mul_nonneg (by linarith) hz.le
      nlinarith
    have g2 : (1 - t) ^ 2 * s.2 ^ 2 ≤ 2 * t := by nlinarith
    have g3 : s.2 ^ 2 = 8 * t := by rw [ht]; ring
    rw [g3] at g2
    nlinarith
  have ends : ∀ s ∈ K, |s.1| = 1 → s.2 = 0 := by
    intro s hs a
    have := endsUp s hs a
    have := endsUp _ (turn s hs) (by simpa using a)
    simp only at this; linarith
  have circ : ∀ s ∈ K, s.1 ^ 2 + s.2 ^ 2 ≤ 1 := by
    intro s hs
    rcases lt_or_eq_of_le (edge s hs) with a | a
    · exact all s hs a
    · rw [ends s hs a, ← sq_abs, a]; norm_num
  refine ⟨circ, fun b hb => ?_⟩
  have hb' := abs_lt.1 hb
  have pos : 0 < 1 - b ^ 2 := by nlinarith
  have ss := sq_sqrt pos.le
  have t : Test K b √(1 - b ^ 2) := by
    intro s hs
    have circ := circ s hs
    nlinarith [sq_nonneg (b - s.1), sq_nonneg (√(1 - b ^ 2) - s.2)]
  have := h _ north b _ hb (sqrt_pos.2 pos) t (by simp)
  simpa using this

/-- Bell value with a round carrier on one side only: `v0, v1` are the far side's two
answer-weighted states, `p, q` the two tests here. -/
theorem ceiling (p1 p2 q1 q2 v1 v2 w1 w2 : ℝ) (hp : p1 ^ 2 + p2 ^ 2 ≤ 1) (hq : q1 ^ 2 + q2 ^ 2 ≤ 1)
    (hv : v1 ^ 2 + v2 ^ 2 ≤ 1) (hw : w1 ^ 2 + w2 ^ 2 ≤ 1) :
    ((p1 * v1 + p2 * v2) + (p1 * w1 + p2 * w2) + (q1 * v1 + q2 * v2) - (q1 * w1 + q2 * w2)) ^ 2
      ≤ 8 := by
  have a : ((p1 * (v1 + w1) + p2 * (v2 + w2))) ^ 2 ≤ (v1 + w1) ^ 2 + (v2 + w2) ^ 2 := by
    nlinarith [sq_nonneg (p1 * (v2 + w2) - p2 * (v1 + w1)), sq_nonneg (v1 + w1), sq_nonneg (v2 + w2)]
  have b : ((q1 * (v1 - w1) + q2 * (v2 - w2))) ^ 2 ≤ (v1 - w1) ^ 2 + (v2 - w2) ^ 2 := by
    nlinarith [sq_nonneg (q1 * (v2 - w2) - q2 * (v1 - w1)), sq_nonneg (v1 - w1), sq_nonneg (v2 - w2)]
  nlinarith [sq_nonneg ((p1 * (v1 + w1) + p2 * (v2 + w2)) - (q1 * (v1 - w1) + q2 * (v2 - w2)))]

#print axioms inside_circle
#print axioms round_shape
#print axioms ceiling
