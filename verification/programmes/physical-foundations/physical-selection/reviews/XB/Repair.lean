import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
import Mathlib.Analysis.SpecialFunctions.Arsinh
import Mathlib.Analysis.Convex.Basic
import Mathlib.Topology.MetricSpace.Sequences
import Mathlib.Topology.Sequences
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
Repaired circle theorem. The lemmas `abs_tanh_lt`, `abs_tanh_le`, `step`, `many`, `inside`, `as_pt`
follow P1B's `Round.lean`. Changes:
* `Test2` is a real yes/no test: BOTH answers have non-negative chance.
* `Keeps K m`: the contact keeps the share `m` of the old z (m = 1: exact).
* turning z round is derived (answer "no" to z), not assumed.
* tilted tests are derived from "z = 1 in one way only", with x then open, by compactness. -/

open Real Filter Topology

/-- chances (1 ± (b x + b' z))/2 both non-negative on K -/
def Test2 (K : Set (ℝ × ℝ)) (b b' : ℝ) : Prop := ∀ s ∈ K, |b * s.1 + b' * s.2| ≤ 1

/-- weaker demand on a test: only "yes" has a non-negative chance (a blunted question) -/
def Yes (K : Set (ℝ × ℝ)) (b b' : ℝ) : Prop := ∀ s ∈ K, 0 ≤ 1 + (b * s.1 + b' * s.2)

/-- state left behind when the note answers "yes" to (b,b') is possible -/
def Keeps (K : Set (ℝ × ℝ)) (m : ℝ) : Prop := ∀ s ∈ K, ∀ b b', Test2 K b b' →
  0 < 1 + b * s.1 → ((b + s.1) / (1 + b * s.1), m * b' * s.2 / (1 + b * s.1)) ∈ K

/-- the exact contact, demanded for the blunted questions as well -/
def KeepsAll (K : Set (ℝ × ℝ)) : Prop := ∀ s ∈ K, ∀ b b', Yes K b b' →
  0 < 1 + b * s.1 → ((b + s.1) / (1 + b * s.1), 1 * b' * s.2 / (1 + b * s.1)) ∈ K

theorem KeepsAll.keeps {K} (h : KeepsAll K) : Keeps K 1 :=
  fun s hs b b' t => h s hs b b' fun s hs => by have := (abs_le.1 (t s hs)).1; linarith

noncomputable def pt (u Q : ℝ) : ℝ × ℝ := (sinh u / cosh u, Q / cosh u)

lemma abs_tanh_lt (u : ℝ) : |sinh u / cosh u| < 1 := by
  have c := cosh_pos u
  rw [abs_div, abs_of_pos c, div_lt_one c, abs_lt]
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

lemma step {K m} (h : Keeps K m) {u Q v b' : ℝ} (p : pt u Q ∈ K)
    (t : Test2 K (sinh v / cosh v) b') : pt (u + v) (Q * (m * b' * cosh v)) ∈ K := by
  have cu := cosh_pos u
  have cv := cosh_pos v
  have cs := cosh_pos (u + v)
  have e : 1 + sinh v / cosh v * (sinh u / cosh u) = cosh (u + v) / (cosh u * cosh v) := by
    rw [cosh_add]; field_simp
  have pos : 0 < 1 + sinh v / cosh v * (pt u Q).1 := by
    show 0 < 1 + sinh v / cosh v * (sinh u / cosh u); rw [e]; positivity
  have r := h _ p _ b' t pos
  convert r using 1
  unfold pt
  simp only [e]
  refine Prod.ext ?_ ?_
  · show sinh (u + v) / cosh (u + v) = _
    rw [sinh_add]; field_simp; ring
  · show Q * (m * b' * cosh v) / cosh (u + v) = _
    field_simp

lemma many {K m} (h : Keeps K m) {u Q v b' : ℝ} (p : pt u Q ∈ K)
    (t : Test2 K (sinh v / cosh v) b') (n : ℕ) :
    pt (u + n * v) (Q * (m * b' * cosh v) ^ n) ∈ K := by
  induction n with
  | zero => simpa using p
  | succ n ih =>
    have := step h ih t
    convert this using 2
    · push_cast; ring
    · ring

/-- FINITE BOUND WITH LOSS. One tilted test at ONE finite tilt, n uses of a contact that keeps
the share m of z: no limit, no smoothness, no uniqueness. -/
theorem finite_bound {K m} (h : Keeps K m) (le1 : ∀ s ∈ K, s.2 ≤ 1) {u Q v b' : ℝ}
    (p : pt u Q ∈ K) (t : Test2 K (sinh v / cosh v) b') (n : ℕ) :
    Q * (m * b' * cosh v) ^ n ≤ cosh (u + n * v) := by
  have l := le1 _ (many h p t n)
  simpa [pt, div_le_one (cosh_pos _)] using l

/-- "z = 1 in one way only, and x is then open" gives the tilted tests, by compactness. -/
theorem tilted {K : Set (ℝ × ℝ)} (cpt : IsCompact K) (sq : ∀ s ∈ K, |s.1| ≤ 1 ∧ |s.2| ≤ 1)
    (turn : ∀ s ∈ K, (s.1, -s.2) ∈ K) (one : ∀ s ∈ K, s.2 = 1 → s.1 = 0) (ε : ℝ) (he : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ b : ℝ, |b| < δ → Test2 K b (1 - ε * |b|) := by
  have half : ∃ δ : ℝ, 0 < δ ∧ ∀ b : ℝ, |b| < δ → ∀ s ∈ K, b * s.1 + (1 - ε * |b|) * s.2 ≤ 1 := by
    by_contra hc
    push Not at hc
    have H : ∀ n : ℕ, ∃ b : ℝ, |b| < 1 / (n + 1) ∧ ∃ s ∈ K, 1 < b * s.1 + (1 - ε * |b|) * s.2 :=
      fun n => hc _ (by positivity)
    choose b hb s hs hv using H
    obtain ⟨a, ha, φ, mono, lim⟩ := cpt.tendsto_subseq hs
    have b0 : Tendsto (fun n => |b n|) atTop (𝓝 0) :=
      squeeze_zero (fun n => abs_nonneg _) (fun n => (hb n).le) tendsto_one_div_add_atTop_nhds_zero_nat
    have b0' := b0.comp mono.tendsto_atTop
    have l1 : Tendsto (fun n => (s (φ n)).1) atTop (𝓝 a.1) := (continuous_fst.tendsto a).comp lim
    have l2 : Tendsto (fun n => (s (φ n)).2) atTop (𝓝 a.2) := (continuous_snd.tendsto a).comp lim
    -- 1 - z ≤ |b| and ε z < |x|
    have low : ∀ n, 1 - |b n| - ε * |b n| ≤ (s n).2 ∧ ε * (s n).2 ≤ |(s n).1| := by
      intro n
      obtain ⟨x1, z1⟩ := sq _ (hs n)
      have z1' := abs_le.1 z1
      have B0 := abs_nonneg (b n)
      have B1 : |b n| < 1 := lt_of_lt_of_le (hb n) (by
        rw [div_le_one (by positivity)]; have : (0 : ℝ) ≤ n := Nat.cast_nonneg n; linarith)
      have m1 : b n * (s n).1 ≤ |b n| * |(s n).1| := by rw [← abs_mul]; exact le_abs_self _
      have hvn := hv n
      have bp : 0 < |b n| := by
        rcases B0.lt_or_eq with q | q
        · exact q
        · exfalso
          have : b n = 0 := abs_eq_zero.1 q.symm
          rw [this] at hvn; simp at hvn; linarith
      constructor
      · nlinarith [mul_le_mul_of_nonneg_left x1 B0, mul_le_mul_of_nonneg_left z1'.1 (mul_nonneg he.le B0)]
      · have : 0 < |b n| * (|(s n).1| - ε * (s n).2) := by nlinarith
        have := (mul_pos_iff_of_pos_left bp).1 this
        linarith
    have z1 : 1 ≤ a.2 := by
      have t : Tendsto (fun n => 1 - |b (φ n)| - ε * |b (φ n)|) atTop (𝓝 (1 - 0 - ε * 0)) :=
        ((tendsto_const_nhds.sub b0').sub (b0'.const_mul ε))
      have := le_of_tendsto_of_tendsto' t l2 (fun n => (low (φ n)).1)
      linarith
    have x1 : ε * a.2 ≤ |a.1| :=
      le_of_tendsto_of_tendsto' (l2.const_mul ε) l1.abs (fun n => (low (φ n)).2)
    have za : a.2 = 1 := le_antisymm (abs_le.1 (sq a ha).2).2 z1
    rw [one a ha za, za] at x1
    simp at x1; linarith
  obtain ⟨δ, hd, H⟩ := half
  refine ⟨δ, hd, fun b hb s hs => abs_le.2 ⟨?_, H b hb s hs⟩⟩
  have := H (-b) (by simpa using hb) _ (turn s hs)
  simp only [abs_neg] at this
  linarith

lemma inside {K : Set (ℝ × ℝ)} (h : Keeps K 1)
    (top : ∀ ε : ℝ, 0 < ε → ε ≤ 1 → ∃ δ : ℝ, 0 < δ ∧ ∀ b : ℝ, |b| < δ → Test2 K b (1 - ε * |b|))
    (le1 : ∀ s ∈ K, s.2 ≤ 1) {u Q : ℝ} (hQ : 0 < Q) (p : pt u Q ∈ K) : Q ≤ 1 := by
  by_contra hc
  push Not at hc
  have hu := abs_nonneg u
  obtain ⟨ε, he, he1, hs⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧ 1 < Q * (1 - ε * |u|) := by
    refine ⟨(Q - 1) / (2 * Q * (|u| + 1)), by apply div_pos <;> nlinarith, ?_, ?_⟩
    · rw [div_le_one (by nlinarith)]; nlinarith
    have : Q * ((Q - 1) / (2 * Q * (|u| + 1)) * |u|) ≤ (Q - 1) / 2 := by
      rw [show Q * ((Q - 1) / (2 * Q * (|u| + 1)) * |u|) = (Q - 1) / 2 * (|u| / (|u| + 1)) by
        field_simp]
      have : |u| / (|u| + 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
      nlinarith
    nlinarith
  obtain ⟨δ, hd, tests⟩ := top ε he he1
  obtain ⟨n, hn⟩ := exists_nat_gt (|u| / δ + |u| * ε + 1)
  have q0 : 0 ≤ |u| / δ := by positivity
  have q1 := mul_nonneg hu he.le
  have n0 : (0 : ℝ) < n := by linarith
  set v := -u / n with hv
  have av : |v| = |u| / n := by rw [hv, abs_div, abs_neg, abs_of_pos n0]
  have small : |v| < δ := by
    rw [av, div_lt_iff₀ n0]
    have : |u| / δ < n := by linarith
    rw [div_lt_iff₀ hd] at this; linarith
  have epsv : ε * |v| < 1 := by
    rw [av, ← mul_div_assoc, div_lt_one n0]; linarith
  have tl := abs_tanh_le v
  have q := many h p (tests _ (lt_of_le_of_lt tl small)) n
  have z : u + n * v = 0 := by rw [hv]; field_simp; ring
  rw [z] at q
  have l := le1 _ q
  simp only [pt, cosh_zero, div_one, one_mul] at l
  have r1 : 1 - ε * |v| ≤ (1 - ε * |sinh v / cosh v|) * cosh v := by
    have c1 := one_le_cosh v
    have a1 : ε * |sinh v / cosh v| ≤ ε * |v| := mul_le_mul_of_nonneg_left tl he.le
    have a2 : 0 ≤ 1 - ε * |sinh v / cosh v| := by linarith
    nlinarith [mul_le_mul_of_nonneg_left c1 a2]
  have r2 : 1 - ε * |u| ≤ (1 - ε * |v|) ^ n := by
    have := one_add_mul_le_pow (a := -(ε * |v|)) (by linarith) n
    have e : (n : ℝ) * -(ε * |v|) = -(ε * |u|) := by rw [av]; field_simp
    rw [e] at this
    simpa [sub_eq_add_neg] using this
  have r3 : (1 - ε * |v|) ^ n ≤ ((1 - ε * |sinh v / cosh v|) * cosh v) ^ n :=
    pow_le_pow_left₀ (by linarith) r1 n
  nlinarith

lemma as_pt {x z : ℝ} (hx : |x| < 1) :
    ∃ u, pt u (z * cosh u) = (x, z) ∧ cosh u ^ 2 * (1 - x ^ 2) = 1 := by
  have hx' := abs_lt.1 hx
  have pos : 0 < 1 - x ^ 2 := by nlinarith
  have sq0 := sqrt_pos.2 pos
  have ss := sq_sqrt pos.le
  have c0 := cosh_sq (arsinh (x / √(1 - x ^ 2)))
  rw [sinh_arsinh, div_pow, ss] at c0
  refine ⟨arsinh (x / √(1 - x ^ 2)), ?_, by rw [c0]; field_simp; ring⟩
  have c : cosh (arsinh (x / √(1 - x ^ 2))) = 1 / √(1 - x ^ 2) := by
    have c3 : cosh (arsinh (x / √(1 - x ^ 2))) ^ 2 = (1 / √(1 - x ^ 2)) ^ 2 := by
      rw [c0, div_pow, ss]; field_simp; ring
    exact (pow_left_inj₀ (cosh_pos _).le (by positivity) two_ne_zero).1 c3
  unfold pt
  rw [sinh_arsinh, c]
  refine Prod.ext ?_ ?_ <;> simp only [] <;> field_simp

def Disc : Set (ℝ × ℝ) := {s | s.1 ^ 2 + s.2 ^ 2 ≤ 1}

/-- Converse on the level of one carrier: the disc has the exact contact. -/
theorem disc_keeps : Keeps Disc 1 := by
  rintro ⟨x, z⟩ hs b b' t pos
  simp only [Disc, Set.mem_ofPred_eq] at hs pos ⊢
  have r : b ^ 2 + b' ^ 2 ≤ 1 := by
    by_contra hc
    push Not at hc
    set r := √(b ^ 2 + b' ^ 2) with hr
    have r2 : r ^ 2 = b ^ 2 + b' ^ 2 := sq_sqrt (by positivity)
    have r1 : 1 < r := by rw [hr]; exact lt_sqrt_of_sq_lt (by linarith)
    have r0 : r ≠ 0 := by linarith
    have mem : (b / r, b' / r) ∈ Disc := by
      simp only [Disc, Set.mem_ofPred_eq, div_pow, r2]; rw [← add_div, div_self (by linarith)]
    have q := (abs_le.1 (t _ mem)).2
    have e : b * (b / r) + b' * (b' / r) = r := by
      field_simp; linarith
    simp only [e] at q; linarith
  rw [div_pow, div_pow, ← add_div, div_le_one (by positivity)]
  have b1 : 0 ≤ 1 - b ^ 2 := by nlinarith [sq_nonneg b']
  nlinarith [mul_le_mul_of_nonneg_right r (sq_nonneg z), mul_le_mul_of_nonneg_left hs b1]

/-- REPAIRED CIRCLE THEOREM. A compact convex carrier in the square, z = 1 possible, and only
with x open, and an exact contact: the carrier is exactly the disc. Turning z round, tilted
tests and smoothness are not premises. -/
theorem circle {K : Set (ℝ × ℝ)} (cpt : IsCompact K) (mix : Convex ℝ K)
    (sq : ∀ s ∈ K, |s.1| ≤ 1 ∧ |s.2| ≤ 1) (north : ((0 : ℝ), (1 : ℝ)) ∈ K)
    (one : ∀ s ∈ K, s.2 = 1 → s.1 = 0) (h : Keeps K 1) : K = Disc := by
  have turn : ∀ s ∈ K, (s.1, -s.2) ∈ K := by
    intro s hs
    have := h s hs 0 (-1) (fun s hs => by simpa using (sq s hs).2) (by simp)
    simpa using this
  have le1 : ∀ s ∈ K, s.2 ≤ 1 := fun s hs => (abs_le.1 (sq s hs).2).2
  have top := fun ε he (_ : ε ≤ 1) => tilted cpt sq turn one ε he
  have up : ∀ s ∈ K, 0 < s.2 → |s.1| < 1 → s.1 ^ 2 + s.2 ^ 2 ≤ 1 := by
    rintro ⟨x, z⟩ hs hz hx
    obtain ⟨u, e, c⟩ := as_pt (z := z) hx
    have cu := cosh_pos u
    have q := inside h top le1 (u := u) (Q := z * cosh u) (mul_pos hz cu) (by rw [e]; exact hs)
    simp only at hz hx ⊢
    have q2 : z ^ 2 * cosh u ^ 2 ≤ 1 := by
      have : 0 < z * cosh u := mul_pos hz cu
      nlinarith
    have c2 : 0 < cosh u ^ 2 := by positivity
    have : cosh u ^ 2 * (x ^ 2 + z ^ 2) ≤ cosh u ^ 2 * 1 := by nlinarith
    exact le_of_mul_le_mul_left this c2
  have open_ : ∀ s ∈ K, |s.1| < 1 → s.1 ^ 2 + s.2 ^ 2 ≤ 1 := by
    intro s hs hx
    rcases lt_trichotomy s.2 0 with a | a | a
    · simpa using up _ (turn s hs) (by simpa using a) hx
    · rw [a]; have := abs_lt.1 hx; nlinarith
    · exact up s hs a hx
  have circ : ∀ s ∈ K, s.1 ^ 2 + s.2 ^ 2 ≤ 1 := by
    -- shrink towards the centre and pass to the limit
    intro s hs
    have cen : ((0 : ℝ), (0 : ℝ)) ∈ K := by
      have := mix north (turn _ north) (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2)
        (by norm_num)
      simpa using this
    have sc : ∀ t : ℝ, 0 < t → t < 1 → t ^ 2 * (s.1 ^ 2 + s.2 ^ 2) ≤ 1 := by
      intro t t0 t1
      have m := mix hs cen t0.le (by linarith : 0 ≤ 1 - t) (by ring)
      have e : t • s + (1 - t) • ((0 : ℝ), (0 : ℝ)) = (t * s.1, t * s.2) := by
        refine Prod.ext ?_ ?_ <;> simp
      rw [e] at m
      have := open_ _ m (by
        show |t * s.1| < 1
        rw [abs_mul, abs_of_pos t0]; nlinarith [(sq s hs).1, abs_nonneg s.1])
      simp only at this; nlinarith
    by_contra hc
    push Not at hc
    set r := s.1 ^ 2 + s.2 ^ 2 with hr
    have w := sc (√(2 / (r + 1))) (by positivity) (by
      rw [sqrt_lt' one_pos, one_pow, div_lt_one (by linarith)]; linarith)
    rw [sq_sqrt (by positivity), div_mul_eq_mul_div, div_le_one (by linarith)] at w
    linarith
  have rim : ∀ b : ℝ, |b| < 1 → (b, √(1 - b ^ 2)) ∈ K := by
    intro b hb
    have hb' := abs_lt.1 hb
    have ss := sq_sqrt (show (0 : ℝ) ≤ 1 - b ^ 2 by nlinarith)
    have t : Test2 K b √(1 - b ^ 2) := by
      intro s hs
      have c := circ s hs
      rw [abs_le]
      constructor
      · nlinarith [sq_nonneg (b + s.1), sq_nonneg (√(1 - b ^ 2) + s.2)]
      · nlinarith [sq_nonneg (b - s.1), sq_nonneg (√(1 - b ^ 2) - s.2)]
    simpa using h _ north b _ t (by simp)
  apply Set.Subset.antisymm circ
  rintro ⟨x, z⟩ hd
  replace hd : x ^ 2 + z ^ 2 ≤ 1 := hd
  rcases lt_or_ge |x| 1 with hx | hx
  · have hx' := abs_lt.1 hx
    have r := rim x hx
    have r' := turn _ r
    set w := √(1 - x ^ 2) with hw
    have w2 : w ^ 2 = 1 - x ^ 2 := sq_sqrt (by nlinarith)
    have w0 : 0 < w := sqrt_pos.2 (by nlinarith)
    have zw := abs_le_of_sq_le_sq' (show z ^ 2 ≤ w ^ 2 by linarith) w0.le
    have m := mix r r' (show 0 ≤ (1 + z / w) / 2 by
        have : -1 ≤ z / w := by rw [le_div_iff₀ w0]; linarith
        linarith) (show 0 ≤ (1 - z / w) / 2 by
        have : z / w ≤ 1 := by rw [div_le_iff₀ w0]; linarith
        linarith) (by ring)
    convert m using 1
    refine Prod.ext ?_ ?_
    · simp; ring
    · simp; field_simp; ring
  · -- end points: limits of rim points, K closed
    have x1 : x ^ 2 = 1 := by
      have : 1 ≤ x ^ 2 := by rw [← sq_abs]; nlinarith
      nlinarith [sq_nonneg z]
    have z2 : z ^ 2 = 0 := le_antisymm (by linarith) (sq_nonneg z)
    have z0 : z = 0 := pow_eq_zero_iff (two_ne_zero) |>.1 z2
    subst z0
    have lim : Tendsto (fun n : ℕ => (x * (1 - 1 / ((n : ℝ) + 1)),
        √(1 - (x * (1 - 1 / ((n : ℝ) + 1))) ^ 2))) atTop (𝓝 (x * (1 - 0), √(1 - (x * (1 - 0)) ^ 2))) := by
      have a : Tendsto (fun n : ℕ => x * (1 - 1 / ((n : ℝ) + 1))) atTop (𝓝 (x * (1 - 0))) :=
        (tendsto_const_nhds.sub tendsto_one_div_add_atTop_nhds_zero_nat).const_mul x
      exact a.prodMk_nhds ((continuous_sqrt.tendsto _).comp (tendsto_const_nhds.sub (a.pow 2)))
    have e : (x * (1 - 0), √(1 - (x * (1 - 0)) ^ 2)) = (x, (0 : ℝ)) := by
      simp [x1]
    rw [e] at lim
    refine cpt.isClosed.mem_of_tendsto lim (Eventually.of_forall fun n => rim _ ?_)
    have ax : |x| = 1 := by
      have := sq_abs x; rw [x1] at this
      nlinarith [abs_nonneg x]
    have n0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have q : 1 / ((n : ℝ) + 1) ≤ 1 := by
      rw [div_le_one n0]; have : (0 : ℝ) ≤ n := Nat.cast_nonneg n; linarith
    have q0 : 0 < 1 / ((n : ℝ) + 1) := by positivity
    rw [abs_mul, ax, abs_of_nonneg (by linarith)]; linarith

/-- LOPSIDED CARRIER: "z = 1 in one way only" is NOT enough. Here z = 1 happens only with
x = 1/2, every yes/no test is allowed, the contact is exact, and the shape is no circle. -/
def Lop : Set (ℝ × ℝ) := {s | |s.1| ≤ 1 ∧ 27 * s.2 ^ 4 ≤ 16 * ((1 + s.1) ^ 3 * (1 - s.1))}

theorem lop_top : ((1 / 2 : ℝ), (1 : ℝ)) ∈ Lop ∧ (∀ s ∈ Lop, |s.2| ≤ 1) ∧
    ∀ s ∈ Lop, s.2 = 1 → s.1 = 1 / 2 := by
  have key : ∀ x : ℝ, 27 - 16 * ((1 + x) ^ 3 * (1 - x)) = (2 * x - 1) ^ 2 * (4 * x ^ 2 + 12 * x + 11) := by
    intro x; ring
  have pos : ∀ x : ℝ, 0 < 4 * x ^ 2 + 12 * x + 11 := fun x => by nlinarith [sq_nonneg (2 * x + 3)]
  refine ⟨⟨by norm_num [abs_le], by norm_num⟩, ?_, ?_⟩
  · rintro s ⟨_, h⟩
    have k := mul_nonneg (sq_nonneg (2 * s.1 - 1)) (pos s.1).le
    rw [← key] at k
    have : s.2 ^ 4 ≤ 1 := by linarith
    have : s.2 ^ 2 ≤ 1 := by nlinarith [sq_nonneg (s.2 ^ 2)]
    exact abs_le_one_iff_mul_self_le_one.2 (by nlinarith)
  · rintro s ⟨_, h⟩ hz
    rw [hz] at h
    have k := key s.1
    have : (2 * s.1 - 1) ^ 2 * (4 * s.1 ^ 2 + 12 * s.1 + 11) ≤ 0 := by linarith
    have : (2 * s.1 - 1) ^ 2 ≤ 0 := by
      by_contra q; push Not at q; nlinarith [mul_pos q (pos s.1)]
    have := pow_eq_zero_iff (two_ne_zero) |>.1 (le_antisymm this (sq_nonneg _))
    linarith

lemma lop_test {b b' : ℝ} (hb : |b| < 1) (t : ∀ s ∈ Lop, b * s.1 + b' * s.2 ≤ 1) (hb' : 0 ≤ b') :
    b' ^ 4 ≤ (1 + b) * (1 - b) ^ 3 := by
  have B := abs_lt.1 hb
  have d : 0 < 1 + b / 2 := by linarith
  have c0 : 0 < (1 + b) ^ 3 * (1 - b) := mul_pos (pow_pos (by linarith) 3) (by linarith)
  set r := √√((1 + b) ^ 3 * (1 - b)) with hr
  have r4 : r ^ 4 = (1 + b) ^ 3 * (1 - b) := by
    rw [show r ^ 4 = (r ^ 2) ^ 2 by ring, hr, sq_sqrt (sqrt_nonneg _), sq_sqrt c0.le]
  have r0 : 0 < r := by rw [hr]; positivity
  have mem : ((b + 1 / 2) / (1 + b / 2), r / (1 + b / 2)) ∈ Lop := by
    constructor
    · simp only [abs_le]
      constructor
      · rw [le_div_iff₀ d]; linarith
      · rw [div_le_iff₀ d]; linarith
    · have e1 : 1 + (b + 1 / 2) / (1 + b / 2) = 3 / 2 * (1 + b) / (1 + b / 2) := by
        rw [eq_div_iff d.ne', add_mul, div_mul_cancel₀ _ d.ne']; ring
      have e2 : 1 - (b + 1 / 2) / (1 + b / 2) = 1 / 2 * (1 - b) / (1 + b / 2) := by
        rw [eq_div_iff d.ne', sub_mul, div_mul_cancel₀ _ d.ne']; ring
      simp only [e1, e2, div_pow, r4]
      rw [div_mul_div_comm, ← pow_succ, ← mul_div_assoc, ← mul_div_assoc]
      apply le_of_eq; congr 1; ring
  have q := t _ mem
  simp only at q
  have q2 : b' * r ≤ 1 - b ^ 2 := by
    have : b * ((b + 1 / 2) / (1 + b / 2)) + b' * (r / (1 + b / 2))
      = (b * (b + 1 / 2) + b' * r) / (1 + b / 2) := by ring
    rw [this, div_le_one d] at q; linarith
  have q3 : (b' * r) ^ 4 ≤ (1 - b ^ 2) ^ 4 := pow_le_pow_left₀ (by positivity) q2 4
  rw [mul_pow, r4] at q3
  have : (1 - b ^ 2) ^ 4 = ((1 + b) * (1 - b) ^ 3) * ((1 + b) ^ 3 * (1 - b)) := by ring
  rw [this] at q3
  exact le_of_mul_le_mul_right q3 c0

theorem lop_keeps : KeepsAll Lop := by
  have turn : ∀ s ∈ Lop, (s.1, -s.2) ∈ Lop := by
    rintro s ⟨a, h⟩; exact ⟨a, by
      show 27 * (-s.2) ^ 4 ≤ _
      rw [show (-s.2) ^ 4 = s.2 ^ 4 by ring]; exact h⟩
  rintro ⟨x, z⟩ ⟨hx, hz⟩ b b' t pos
  simp only at hx hz pos
  have X := abs_le.1 hx
  have b1 : |b| ≤ 1 := by
    have m : ((1 : ℝ), (0 : ℝ)) ∈ Lop := ⟨by simp, by simp⟩
    have m' : ((-1 : ℝ), (0 : ℝ)) ∈ Lop := ⟨by simp, by simp⟩
    have a := t _ m
    have a' := t _ m'
    simp only at a a'
    exact abs_le.2 ⟨by linarith, by linarith⟩
  have B := abs_le.1 b1
  -- (1+b)^3 (1-b) bounds the fourth power of b'
  have bound : b' ^ 4 ≤ (1 + b) ^ 3 * (1 - b) := by
    -- shrink the test a little, then pass to the limit
    have p1 : ∀ s ∈ Lop, (-b) * s.1 + |b'| * s.2 ≤ 1 := by
      intro s hs
      rcases abs_cases b' with ⟨e, _⟩ | ⟨e, _⟩ <;> rw [e]
      · have := t _ (turn s hs); simp only at this; linarith
      · have := t _ hs; linarith
    have small : ∀ r : ℝ, 0 ≤ r → r < 1 → (r * |b'|) ^ 4 ≤ (1 + r * b) ^ 3 * (1 - r * b) := by
      intro r r0 r1
      have := lop_test (b := -(r * b)) (b' := r * |b'|)
        (by rw [abs_neg, abs_mul, abs_of_nonneg r0]; nlinarith [abs_nonneg b])
        (fun s hs => by nlinarith [mul_le_mul_of_nonneg_left (p1 s hs) r0]) (by positivity)
      nlinarith
    have lim : Tendsto (fun n : ℕ => 1 - 1 / ((n : ℝ) + 1)) atTop (𝓝 (1 - 0)) :=
      tendsto_const_nhds.sub tendsto_one_div_add_atTop_nhds_zero_nat
    have L := le_of_tendsto_of_tendsto' ((lim.mul_const |b'|).pow 4)
      (((lim.mul_const b).const_add 1).pow 3 |>.mul ((lim.mul_const b).const_sub 1)) (fun n => by
        have n0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have q : 1 / ((n : ℝ) + 1) ≤ 1 := by
          rw [div_le_one n0]; have : (0 : ℝ) ≤ n := Nat.cast_nonneg n; linarith
        have q0 : 0 < 1 / ((n : ℝ) + 1) := by positivity
        exact small _ (by linarith) (by linarith))
    have e : |b'| ^ 4 = b' ^ 4 := by
      rw [show |b'| ^ 4 = (|b'| ^ 2) ^ 2 by ring, sq_abs]; ring
    simpa [e] using L
  refine ⟨?_, ?_⟩
  · simp only [abs_le]
    constructor
    · rw [le_div_iff₀ pos]; nlinarith
    · rw [div_le_iff₀ pos]; nlinarith
  · have f : (1 + (b + x) / (1 + b * x)) ^ 3 * (1 - (b + x) / (1 + b * x))
        = ((1 + b) ^ 3 * (1 - b)) * ((1 + x) ^ 3 * (1 - x)) / (1 + b * x) ^ 4 := by
      have := pos.ne'
      field_simp; ring
    simp only [f, div_pow, one_mul, mul_pow]
    rw [← mul_div_assoc, ← mul_div_assoc]
    apply div_le_div_of_nonneg_right _ (by positivity)
    have c0 := mul_nonneg (pow_nonneg (by linarith : 0 ≤ 1 + b) 3) (by linarith : 0 ≤ 1 - b)
    have z0 : 0 ≤ z ^ 4 := by positivity
    nlinarith [mul_le_mul_of_nonneg_right bound z0, mul_le_mul_of_nonneg_left hz c0]

#print axioms finite_bound
#print axioms circle
#print axioms disc_keeps
#print axioms lop_top
#print axioms lop_keeps
