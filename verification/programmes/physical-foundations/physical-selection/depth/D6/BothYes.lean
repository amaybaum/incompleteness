import Mathlib
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

/-!
Two planar carriers with the same outline `h`: a state is (p, 1-p, z), p = chance of "yes" to one
question e, z a second average, |z| ≤ h p. `Both` is the "not both yes" branch of a gentle reading of
the joint question "both yes", seen through separate tests: `N X Y f` is what is left on the first
carrier (not normalised) if the starts were X, Y and the second is then tested with f.
Only separate starts and separate tests occur; nothing is said about the joint space. -/

noncomputable section
open Set Filter Topology

abbrev V := ℝ × ℝ × ℝ
def st (p z : ℝ) : V := (p, 1 - p, z)
/-- value of the test f on the vector X -/
def ev (f X : V) : ℝ := f.1 * X.1 + f.2.1 * X.2.1 + f.2.2 * X.2.2

/-- a possible carrier, up to a weight -/
def Cone (h : ℝ → ℝ) (X : V) : Prop :=
  ∃ m p z : ℝ, 0 ≤ m ∧ 0 ≤ p ∧ p ≤ 1 ∧ |z| ≤ h p ∧ X = (m * p, m * (1 - p), m * z)

/-- a mathematically possible yes/no test, up to a factor -/
def Test (h : ℝ → ℝ) (f : V) : Prop := ∀ p z : ℝ, 0 ≤ p → p ≤ 1 → |z| ≤ h p → 0 ≤ ev f (st p z)

structure Outline (h : ℝ → ℝ) : Prop where
  zero : h 0 = 0
  one : h 1 = 0
  pos : ∀ p, 0 < p → p < 1 → 0 < h p
  /-- the outline is round where e is certain: no corner there -/
  steep0 : ∀ e > 0, ∃ p, 0 < p ∧ p < 1 ∧ p ≤ e * h p
  steep1 : ∀ e > 0, ∃ p, 0 < p ∧ p < 1 ∧ 1 - p ≤ e * h p
  diff : ∀ p, 0 < p → p < 1 → DifferentiableAt ℝ h p
  /-- convex body -/
  tangent : ∀ q, 0 < q → q < 1 → ∀ p, 0 ≤ p → p ≤ 1 → h p ≤ h q + deriv h q * (p - q)
  /-- the names yes and no can be exchanged -/
  sym : ∀ p, h (1 - p) = h p

structure Both (h : ℝ → ℝ) (N : V →ₗ[ℝ] V →ₗ[ℝ] V →ₗ[ℝ] V) : Prop where
  /-- first surely "no": left alone, whatever the second is -/
  leftNo : ∀ q w f, |w| ≤ h q → 0 ≤ q → q ≤ 1 → N (st 0 0) (st q w) f = ev f (st q w) • st 0 0
  /-- second surely "no": left alone, whatever the first is -/
  rightNo : ∀ p z f, |z| ≤ h p → 0 ≤ p → p ≤ 1 → N (st p z) (st 0 0) f = ev f (st 0 0) • st p z
  /-- both surely "yes": this branch does not occur -/
  yes : ∀ f, N (st 1 0) (st 1 0) f = 0
  /-- whatever a separate test finds on the second, the first is a possible carrier -/
  possible : ∀ p z q w f, 0 ≤ p → p ≤ 1 → |z| ≤ h p → 0 ≤ q → q ≤ 1 → |w| ≤ h q → Test h f →
    Cone h (N (st p z) (st q w) f)

variable {h : ℝ → ℝ} {N : V →ₗ[ℝ] V →ₗ[ℝ] V →ₗ[ℝ] V}

def a : V := (1, 0, 0)
def n : V := (0, 1, 0)
def c : V := (0, 0, 1)

lemma st_dec (p z : ℝ) : st p z = p • a + (1 - p) • n + z • c := by
  simp [st, a, n, c]
lemma st0 : st 0 0 = n := by simp [st, n]
lemma st1 : st 1 0 = a := by simp [st, a]

lemma Cone.r {X : V} (H : Cone h X) : 0 ≤ X.1 := by
  obtain ⟨m, p, z, hm, hp, _, _, rfl⟩ := H; exact mul_nonneg hm hp
lemma Cone.s {X : V} (H : Cone h X) : 0 ≤ X.2.1 := by
  obtain ⟨m, p, z, hm, _, hp, _, rfl⟩ := H; exact mul_nonneg hm (by linarith)
lemma Cone.y_of_s (O : Outline h) {X : V} (H : Cone h X) (hs : X.2.1 = 0) : X.2.2 = 0 := by
  obtain ⟨m, p, z, hm, _, hp, hz, rfl⟩ := H
  simp only at hs ⊢
  rcases mul_eq_zero.1 hs with h0 | h0
  · simp [h0]
  · have : p = 1 := by linarith
    subst this; rw [O.one] at hz; rw [abs_nonpos_iff.1 hz, mul_zero]
lemma Cone.y_of_r (O : Outline h) {X : V} (H : Cone h X) (hs : X.1 = 0) : X.2.2 = 0 := by
  obtain ⟨m, p, z, hm, _, hp, hz, rfl⟩ := H
  simp only at hs ⊢
  rcases mul_eq_zero.1 hs with h0 | h0
  · simp [h0]
  · subst h0; rw [O.zero] at hz; rw [abs_nonpos_iff.1 hz, mul_zero]

/-- a number that stays below every multiple of a fixed weight is 0 -/
lemma tiny {x t : ℝ} (ht : 0 ≤ t) (H : ∀ e > 0, |x| ≤ e * t) : x = 0 := by
  by_contra hx
  have hx' : 0 < |x| := abs_pos.2 hx
  have := H (|x| / (2 * (t + 1))) (by positivity)
  rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)] at this
  nlinarith

/-! ## The premises can be met: real quantum bits -/

def hQ (p : ℝ) : ℝ := 2 * √(p * (1 - p))

lemma cone_of {r s y : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (hy : y ^ 2 ≤ 4 * (r * s)) :
    Cone hQ (r, s, y) := by
  rcases (add_nonneg hr hs).eq_or_lt with h0 | h0
  · have r0 : r = 0 := by linarith
    have s0 : s = 0 := by linarith
    subst r0; subst s0
    have : y = 0 := by nlinarith
    exact ⟨0, 0, 0, le_rfl, le_rfl, zero_le_one, by simp [hQ], by simp [this]⟩
  · refine ⟨r + s, r / (r + s), y / (r + s), h0.le, by positivity, ?_, ?_, ?_⟩
    · rw [div_le_one h0]; linarith
    · have e : 1 - r / (r + s) = s / (r + s) := by field_simp; ring
      rw [hQ, e, abs_div, abs_of_pos h0, div_le_iff₀ h0]
      have : √(r / (r + s) * (s / (r + s))) * (r + s) = √(r * s) := by
        rw [div_mul_div_comm, Real.sqrt_div (by positivity), Real.sqrt_mul_self h0.le]
        field_simp
      rw [mul_assoc, this]
      apply abs_le_of_sq_le_sq _ (by positivity)
      rw [mul_pow, Real.sq_sqrt (by positivity)]; linarith
    · ext <;> simp <;> field_simp
      ring

def NQ : V →ₗ[ℝ] V →ₗ[ℝ] V →ₗ[ℝ] V :=
  LinearMap.mk₂ ℝ (fun X Y =>
    { toFun := fun f => (X.1 * Y.2.1 * f.2.1,
        X.2.1 * Y.1 * f.1 + X.2.1 * Y.2.1 * f.2.1 + X.2.1 * Y.2.2 * f.2.2,
        X.2.2 * Y.2.1 * f.2.1 + X.2.2 * Y.2.2 * f.2.2 / 2)
      map_add' := by intro f g; ext <;> simp <;> ring
      map_smul' := by intro r f; ext <;> simp <;> ring })
    (by intros; ext <;> simp <;> ring) (by intros; ext <;> simp <;> ring)
    (by intros; ext <;> simp <;> ring) (by intros; ext <;> simp <;> ring)

lemma NQ_apply (X Y f : V) : NQ X Y f = (X.1 * Y.2.1 * f.2.1,
        X.2.1 * Y.1 * f.1 + X.2.1 * Y.2.1 * f.2.1 + X.2.1 * Y.2.2 * f.2.2,
        X.2.2 * Y.2.1 * f.2.1 + X.2.2 * Y.2.2 * f.2.2 / 2) := rfl

lemma hQ_sq {p : ℝ} (p0 : 0 ≤ p) (p1 : p ≤ 1) : hQ p ^ 2 = 4 * (p * (1 - p)) := by
  rw [hQ, mul_pow, Real.sq_sqrt (mul_nonneg p0 (by linarith))]; norm_num

lemma testQ {f : V} (F : Test hQ f) : 0 ≤ f.1 ∧ 0 ≤ f.2.1 ∧ f.2.2 ^ 2 ≤ f.1 * f.2.1 := by
  obtain ⟨s, t, v⟩ := f
  have h1 : 0 ≤ s := by have := F 1 0 zero_le_one le_rfl (by simp [hQ]); simpa [ev, st] using this
  have h2 : 0 ≤ t := by have := F 0 0 le_rfl zero_le_one (by simp [hQ]); simpa [ev, st] using this
  have quad : ∀ x y : ℝ, y ≠ 0 → 0 ≤ s * x ^ 2 + t * y ^ 2 + 2 * x * y * v := by
    intro x y hy
    have hD : 0 < x ^ 2 + y ^ 2 := by positivity
    have e : 1 - x ^ 2 / (x ^ 2 + y ^ 2) = y ^ 2 / (x ^ 2 + y ^ 2) := by field_simp; ring
    have le1 : x ^ 2 / (x ^ 2 + y ^ 2) ≤ 1 := by rw [div_le_one hD]; nlinarith [sq_nonneg y]
    have k := F (x ^ 2 / (x ^ 2 + y ^ 2)) (2 * x * y / (x ^ 2 + y ^ 2)) (by positivity) le1 (by
      apply abs_le_of_sq_le_sq _ (by unfold hQ; positivity)
      rw [hQ_sq (by positivity) le1, e]
      apply le_of_eq; field_simp; ring)
    simp only [ev, st, e] at k
    have : s * (x ^ 2 / (x ^ 2 + y ^ 2)) + t * (y ^ 2 / (x ^ 2 + y ^ 2))
        + v * (2 * x * y / (x ^ 2 + y ^ 2))
        = (s * x ^ 2 + t * y ^ 2 + 2 * x * y * v) / (x ^ 2 + y ^ 2) := by field_simp
    rw [this] at k
    exact (div_nonneg_iff.1 k).elim (·.1) (fun h => absurd h.2 (by linarith))
  refine ⟨h1, h2, ?_⟩
  simp only
  rcases h1.eq_or_lt with h0 | h0
  · subst h0
    by_cases hv : v = 0
    · simp [hv]
    · have := quad (-(t + 1) / v) 1 one_ne_zero
      have e : 2 * (-(t + 1) / v) * 1 * v = -2 * (t + 1) := by field_simp
      rw [e] at this; linarith
  · have := quad (-v) s h0.ne'
    have : 0 ≤ s * (s * t - v ^ 2) := by linarith [this]
    linarith [nonneg_of_mul_nonneg_right this h0]

/-- The interaction of quantum bits, seen through separate tests, meets all demands. -/
theorem both_quantum : Both hQ NQ where
  leftNo q w f _ _ _ := by rw [NQ_apply]; ext <;> simp [st, ev]; ring
  rightNo p z f _ _ _ := by rw [NQ_apply]; ext <;> simp [st, ev] <;> ring
  yes f := by rw [NQ_apply]; simp [st]
  possible p z q w f p0 p1 hz q0 q1 hw F := by
    obtain ⟨s0, t0, vv⟩ := testQ F
    have e := F q w q0 q1 hw
    obtain ⟨s, t, v⟩ := f
    simp only [ev, st] at e s0 t0 vv
    rw [NQ_apply]; simp only [st]
    have p1' : 0 ≤ 1 - p := by linarith
    have q1' : 0 ≤ 1 - q := by linarith
    have z2 : z ^ 2 ≤ 4 * (p * (1 - p)) := by
      rw [← hQ_sq p0 p1, ← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hz 2
    have w2 : w ^ 2 ≤ 4 * (q * (1 - q)) := by
      rw [← hQ_sq q0 q1, ← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hw 2
    have c1 : ((1 - q) * t + w * v / 2) ^ 2
        ≤ ((1 - q) * t) * (q * s + (1 - q) * t + w * v) := by
      have : w ^ 2 * v ^ 2 ≤ 4 * (q * (1 - q)) * (s * t) :=
        mul_le_mul w2 vv (sq_nonneg _) (by positivity)
      nlinarith
    refine cone_of (by positivity) ?_ ?_
    · have : (1 - p) * q * s + (1 - p) * (1 - q) * t + (1 - p) * w * v
          = (1 - p) * (s * q + t * (1 - q) + v * w) := by ring
      rw [this]; exact mul_nonneg p1' e
    · have a1 : z * (1 - q) * t + z * w * v / 2 = z * ((1 - q) * t + w * v / 2) := by ring
      rw [a1, mul_pow]
      calc z ^ 2 * ((1 - q) * t + w * v / 2) ^ 2
          ≤ (4 * (p * (1 - p))) * (((1 - q) * t) * (q * s + (1 - q) * t + w * v)) :=
            mul_le_mul z2 c1 (sq_nonneg _) (by positivity)
        _ = _ := by ring

/-- So does the outline of the quantum bit. -/
theorem outline_quantum : Outline hQ where
  zero := by simp [hQ]
  one := by simp [hQ]
  pos p p0 p1 := by have : 0 < 1 - p := by linarith
                    unfold hQ; positivity
  steep0 e he := by
    have hm : 0 < min (1/2) (e ^ 2) := by positivity
    refine ⟨min (1/2) (e ^ 2), hm, lt_of_le_of_lt (min_le_left _ _) (by norm_num), ?_⟩
    have m1 := min_le_left (1/2) (e ^ 2)
    have m2 := min_le_right (1/2) (e ^ 2)
    set m := min (1/2) (e ^ 2)
    apply le_of_sq_le_sq _ (by unfold hQ; positivity)
    rw [mul_pow, hQ_sq hm.le (by linarith)]
    nlinarith [mul_le_mul_of_nonneg_left m2 hm.le, mul_pos hm (pow_pos he 2)]
  steep1 e he := by
    have hm : 0 < min (1/2) (e ^ 2) := by positivity
    have m1 := min_le_left (1/2) (e ^ 2)
    have m2 := min_le_right (1/2) (e ^ 2)
    refine ⟨1 - min (1/2) (e ^ 2), by linarith, by linarith, ?_⟩
    set m := min (1/2) (e ^ 2)
    apply le_of_sq_le_sq _ (by unfold hQ; positivity)
    rw [mul_pow, hQ_sq (by linarith) (by linarith)]
    nlinarith [mul_le_mul_of_nonneg_left m2 hm.le, mul_pos hm (pow_pos he 2)]
  diff p p0 p1 := by
    have : p * (1 - p) ≠ 0 := mul_ne_zero p0.ne' (by linarith)
    unfold hQ; fun_prop (disch := assumption)
  tangent q q0 q1 p p0 p1 := by
    have hq : 0 < q * (1 - q) := mul_pos q0 (by linarith)
    have E : HasDerivAt (fun p : ℝ => p * (1 - p)) (1 * (1 - q) + q * (0 - 1)) q :=
      (hasDerivAt_id q).mul ((hasDerivAt_const q 1).sub (hasDerivAt_id q))
    have D : HasDerivAt hQ (2 * ((1 * (1 - q) + q * (0 - 1)) / (2 * √(q * (1 - q))))) q :=
      (E.sqrt hq.ne').const_mul 2
    rw [D.deriv]
    have r0 : 0 < √(q * (1 - q)) := Real.sqrt_pos.2 hq
    have r2 : √(q * (1 - q)) ^ 2 = q * (1 - q) := Real.sq_sqrt hq.le
    have pp : 0 ≤ p * (1 - p) := mul_nonneg p0 (by linarith)
    have s2 : √(p * (1 - p)) ^ 2 = p * (1 - p) := Real.sq_sqrt pp
    have rs : 2 * (√(p * (1 - p)) * √(q * (1 - q))) ≤ p * (1 - q) + (1 - p) * q := by
      apply le_of_sq_le_sq _ (by have : 0 ≤ 1 - p := by linarith
                                 have : 0 ≤ 1 - q := by linarith
                                 positivity)
      rw [mul_pow, mul_pow, r2, s2]; nlinarith [sq_nonneg (p * (1 - q) - (1 - p) * q)]
    unfold hQ
    set r := √(q * (1 - q))
    have : 2 * r + 2 * ((1 * (1 - q) + q * (0 - 1)) / (2 * r)) * (p - q)
        = (2 * r ^ 2 + (1 - 2 * q) * (p - q)) / r := by field_simp; ring
    rw [this, le_div_iff₀ r0, r2]; nlinarith
  sym p := by unfold hQ; congr 2; ring

section
variable (O : Outline h) (B : Both h N)
include O B

lemma hnn {p : ℝ} (h0 : 0 ≤ p) (h1 : p ≤ 1) : 0 ≤ h p := by
  rcases h0.eq_or_lt with rfl | h0
  · rw [O.zero]
  rcases h1.eq_or_lt with rfl | h1
  · rw [O.one]
  exact (O.pos p h0 h1).le

lemma Naa (f : V) : N a a f = 0 := by have := B.yes f; rwa [st1] at this
lemma Nna (f : V) : N n a f = f.1 • n := by
  have := B.leftNo 1 0 f (by simp [O.one]) zero_le_one le_rfl
  rw [st1, st0] at this; rw [this]; simp [ev, a]
lemma Nnn (f : V) : N n n f = f.2.1 • n := by
  have := B.leftNo 0 0 f (by simp [O.zero]) le_rfl zero_le_one
  rw [st0] at this; rw [this]; simp [ev, n]
lemma Nan (f : V) : N a n f = f.2.1 • a := by
  have := B.rightNo 1 0 f (by simp [O.one]) zero_le_one le_rfl
  rw [st1, st0] at this; rw [this]; simp [ev, n]
lemma Nnc (f : V) : N n c f = f.2.2 • n := by
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have := B.leftNo (1/2) (h (1/2)) f (by rw [abs_of_pos hp]) (by norm_num) (by norm_num)
  rw [st0, st_dec] at this
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Nna O B, Nnn O B] at this
  have k : h (1/2) • N n c f = h (1/2) • (f.2.2 • n) := by
    have e : ev f ((1/2 : ℝ) • a + (1 - 1/2 : ℝ) • n + h (1/2) • c)
        = (1/2) * f.1 + (1/2) * f.2.1 + h (1/2) * f.2.2 := by simp [ev, a, n, c]; ring
    rw [e] at this
    have : h (1/2) • N n c f = ((1/2) * f.1 + (1/2) * f.2.1 + h (1/2) * f.2.2) • n
        - ((1/2 : ℝ) • f.1 • n + (1 - 1/2 : ℝ) • f.2.1 • n) := by rw [← this]; abel
    rw [this]; module
  exact smul_right_injective V hp.ne' k
lemma Ncn (f : V) : N c n f = f.2.1 • c := by
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have := B.rightNo (1/2) (h (1/2)) f (by rw [abs_of_pos hp]) (by norm_num) (by norm_num)
  rw [st0, st_dec] at this
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Nan O B, Nnn O B] at this
  have k : h (1/2) • N c n f = h (1/2) • (f.2.1 • c) := by
    have e : ev f n = f.2.1 := by simp [ev, n]
    rw [e] at this
    have : h (1/2) • N c n f = f.2.1 • ((1/2 : ℝ) • a + (1 - 1/2 : ℝ) • n + h (1/2) • c)
        - ((1/2 : ℝ) • f.2.1 • a + (1 - 1/2 : ℝ) • f.2.1 • n) := by rw [← this]; abel
    rw [this]; module
  exact smul_right_injective V hp.ne' k

lemma test_pos {f : V} (F : Test h f) : 0 ≤ f.1 ∧ 0 ≤ f.2.1 := by
  constructor
  · have := F 1 0 zero_le_one le_rfl (by simp [O.one]); simpa [ev, st] using this
  · have := F 0 0 le_rfl zero_le_one (by simp [O.zero]); simpa [ev, st] using this

/-- first surely "yes": no trace of the second carrier's z is left -/
lemma Nac {f : V} (F : Test h f) : N a c f = 0 := by
  have key : ∀ q w, 0 ≤ q → q ≤ 1 → |w| ≤ h q →
      Cone h (((1 - q) * f.2.1) • a + w • N a c f) := by
    intro q w h0 h1 hw
    have := B.possible 1 0 q w f zero_le_one le_rfl (by simp [O.one]) h0 h1 hw F
    rw [st1, st_dec] at this
    simpa only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nan O B,
      smul_zero, zero_add, smul_smul] using this
  obtain ⟨G, hG⟩ : ∃ G, G = N a c f := ⟨_, rfl⟩
  rw [← hG] at key ⊢
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have s0 : G.2.1 = 0 := by
    have k1 := (key (1/2) (h (1/2)) (by norm_num) (by norm_num) (by rw [abs_of_pos hp])).s
    have k2 := (key (1/2) (-h (1/2)) (by norm_num) (by norm_num) (by rw [abs_neg, abs_of_pos hp])).s
    simp [a] at k1 k2
    have : h (1/2) * G.2.1 = 0 := le_antisymm (by linarith) (by linarith)
    exact (mul_eq_zero.1 this).resolve_left hp.ne'
  have r0 : G.1 = 0 := by
    apply tiny (test_pos O B F).2
    intro e he
    obtain ⟨q, q0, q1, hq⟩ := O.steep1 e he
    have hq0 := O.pos q q0 q1
    have k1 := (key q (h q) q0.le q1.le (by rw [abs_of_pos hq0])).r
    have k2 := (key q (-h q) q0.le q1.le (by rw [abs_neg, abs_of_pos hq0])).r
    simp [a] at k1 k2
    have hs := (test_pos O B F).2
    have : h q * |G.1| ≤ h q * (e * f.2.1) := by
      rw [← abs_of_pos hq0, ← abs_mul, abs_of_pos hq0, abs_le]
      have : (1 - q) * f.2.1 ≤ e * h q * f.2.1 := mul_le_mul_of_nonneg_right hq hs
      constructor <;> nlinarith
    exact le_of_mul_le_mul_left this hq0
  have y0 : G.2.2 = 0 := by
    have k1 := (key (1/2) (h (1/2)) (by norm_num) (by norm_num) (by rw [abs_of_pos hp])).y_of_s O
      (by simp [a, s0])
    simp only [a, n, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      mul_zero, zero_add] at k1
    exact (mul_eq_zero.1 k1).resolve_left hp.ne'
  exact Prod.ext r0 (Prod.ext s0 y0)

/-- second surely "yes": the first carrier's z has gone too -/
lemma Nca {f : V} (F : Test h f) : N c a f = 0 := by
  have key : ∀ q w, 0 ≤ q → q ≤ 1 → |w| ≤ h q →
      Cone h (((1 - q) * f.1) • n + w • N c a f) := by
    intro q w h0 h1 hw
    have := B.possible q w 1 0 f h0 h1 hw zero_le_one le_rfl (by simp [O.one]) F
    rw [st1, st_dec] at this
    simpa only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B,
      smul_zero, zero_add, smul_smul] using this
  obtain ⟨G, hG⟩ : ∃ G, G = N c a f := ⟨_, rfl⟩
  rw [← hG] at key ⊢
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have s0 : G.1 = 0 := by
    have k1 := (key (1/2) (h (1/2)) (by norm_num) (by norm_num) (by rw [abs_of_pos hp])).r
    have k2 := (key (1/2) (-h (1/2)) (by norm_num) (by norm_num) (by rw [abs_neg, abs_of_pos hp])).r
    simp [n] at k1 k2
    have : h (1/2) * G.1 = 0 := le_antisymm (by linarith) (by linarith)
    exact (mul_eq_zero.1 this).resolve_left hp.ne'
  have r0 : G.2.1 = 0 := by
    apply tiny (test_pos O B F).1
    intro e he
    obtain ⟨q, q0, q1, hq⟩ := O.steep1 e he
    have hq0 := O.pos q q0 q1
    have k1 := (key q (h q) q0.le q1.le (by rw [abs_of_pos hq0])).s
    have k2 := (key q (-h q) q0.le q1.le (by rw [abs_neg, abs_of_pos hq0])).s
    simp [n] at k1 k2
    have hs := (test_pos O B F).1
    have : h q * |G.2.1| ≤ h q * (e * f.1) := by
      rw [← abs_of_pos hq0, ← abs_mul, abs_of_pos hq0, abs_le]
      have : (1 - q) * f.1 ≤ e * h q * f.1 := mul_le_mul_of_nonneg_right hq hs
      constructor <;> nlinarith
    exact le_of_mul_le_mul_left this hq0
  have y0 : G.2.2 = 0 := by
    have k1 := (key (1/2) (h (1/2)) (by norm_num) (by norm_num) (by rw [abs_of_pos hp])).y_of_r O
      (by simp [n, s0])
    simp only [a, n, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      mul_zero, zero_add] at k1
    exact (mul_eq_zero.1 k1).resolve_left hp.ne'
  exact Prod.ext s0 (Prod.ext r0 y0)

/-- If the test f surely says "no" to the second start, the first carrier keeps z only as far as
the coherent part allows: (1-q) f(no) + w g(f) = 0. -/
lemma pin {f : V} (F : Test h f) {q w : ℝ} (q0 : 0 < q) (q1 : q < 1) (hw : |w| ≤ h q)
    (f0 : ev f (st q w) = 0) : (1 - q) * f.2.1 + w * (N c c f).2.2 = 0 ∧
    w * (N c c f).2.1 = 0 ∧ w * (N c c f).1 = 0 := by
  have f0' : q * f.1 + (1 - q) * f.2.1 + w * f.2.2 = 0 := by simp [ev, st] at f0; linarith
  have key : ∀ p z, 0 ≤ p → p ≤ 1 → |z| ≤ h p →
      Cone h ((p * (1 - q) * f.2.1) • a + z • ((1 - q) • f.2.1 • c + w • N c c f)) := by
    intro p z h0 h1 hz
    have := B.possible p z q w f h0 h1 hz q0.le q1.le hw F
    rw [st_dec, st_dec] at this
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B,
      Nan O B, Nnn O B, Nnc O B, Ncn O B, Nac O B F, Nca O B F] at this
    have e : (1 - p) • (q * f.1 + (1 - q) * f.2.1 + w * f.2.2) • n = (0 : V) := by rw [f0']; simp
    have e2 := congrArg (Cone h) (add_zero
      ((p * (1 - q) * f.2.1) • a + z • ((1 - q) • f.2.1 • c + w • N c c f)))
    rw [← e] at e2
    rw [← e2]
    convert this using 1
    module
  set G := N c c f with hG
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have s0 : w * G.2.1 = 0 := by
    have k1 := (key (1/2) (h (1/2)) (by norm_num) (by norm_num) (by rw [abs_of_pos hp])).s
    have k2 := (key (1/2) (-h (1/2)) (by norm_num) (by norm_num) (by rw [abs_neg, abs_of_pos hp])).s
    simp [a, c] at k1 k2
    have : h (1/2) * (w * G.2.1) = 0 := le_antisymm (by linarith) (by linarith)
    exact (mul_eq_zero.1 this).resolve_left hp.ne'
  have k1 := (key (1/2) (h (1/2)) (by norm_num) (by norm_num) (by rw [abs_of_pos hp])).y_of_s O
      (by simp only [a, c, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
          linear_combination h (1/2) * s0)
  simp only [a, c, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at k1
  have : h (1/2) * ((1 - q) * f.2.1 + w * G.2.2) = 0 := by linear_combination k1
  refine ⟨(mul_eq_zero.1 this).resolve_left hp.ne', s0, ?_⟩
  have ht : 0 ≤ (1 - q) * f.2.1 := mul_nonneg (by linarith) (test_pos O B F).2
  apply tiny ht
  intro e he
  obtain ⟨p, p0, p1, hs⟩ := O.steep0 e he
  have hh := O.pos p p0 p1
  have k1 := (key p (h p) p0.le p1.le (by rw [abs_of_pos hh])).r
  have k2 := (key p (-h p) p0.le p1.le (by rw [abs_neg, abs_of_pos hh])).r
  simp only [a, c, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul] at k1 k2
  have : h p * |w * G.1| ≤ h p * (e * ((1 - q) * f.2.1)) := by
    rw [← abs_of_pos hh, ← abs_mul, abs_of_pos hh, abs_le]
    have := mul_le_mul_of_nonneg_right hs ht
    constructor <;> nlinarith
  exact le_of_mul_le_mul_left this hh

/-- the test that is just possible at the outline point (q, ± h q) -/
lemma tang {q : ℝ} (q0 : 0 < q) (q1 : q < 1) {s : ℝ} (hs : s = 1 ∨ s = -1) :
    Test h (h q + (1 - q) * deriv h q, h q - q * deriv h q, s) := by
  intro p z p0 p1 hz
  have t := O.tangent q q0 q1 p p0 p1
  have b := abs_le.1 hz
  simp only [ev, st]
  rcases hs with rfl | rfl <;> nlinarith

/-- slopeK of the outline, with one unknown number k -/
lemma slopeK : ∃ k : ℝ, ∀ q, 0 < q → q < 1 → (1 - q) * (h q - q * deriv h q) = k * h q := by
  refine ⟨(N c c (0, 0, 1)).2.2, fun q q0 q1 => ?_⟩
  have hq := O.pos q q0 q1
  have p1 := (pin O B (tang O B q0 q1 (Or.inr rfl)) q0 q1 (w := h q) (by rw [abs_of_pos hq])
    (by simp only [ev, st]; ring)).1
  have p2 := (pin O B (tang O B q0 q1 (Or.inl rfl)) q0 q1 (w := -h q) (by rw [abs_neg, abs_of_pos hq])
    (by simp only [ev, st]; ring)).1
  have d1 : (N c c (h q + (1 - q) * deriv h q, h q - q * deriv h q, 1)).2.2
      - (N c c (h q + (1 - q) * deriv h q, h q - q * deriv h q, -1)).2.2
      = 2 * (N c c (0, 0, 1)).2.2 := by
    have : ((h q + (1 - q) * deriv h q, h q - q * deriv h q, 1) : V)
        = (h q + (1 - q) * deriv h q, h q - q * deriv h q, -1) + (2 : ℝ) • ((0, 0, 1) : V) := by
      ext <;> simp; norm_num
    rw [this, map_add, map_smul]
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]; ring
  simp only at p1 p2
  linear_combination p1 / 2 + p2 / 2 + h q / 2 * d1

lemma mid : deriv h (1/2) = 0 := by
  have e : (fun p => h (1 - p)) = h := funext O.sym
  have := deriv_comp_const_sub (f := h) (1 : ℝ) (1/2)
  rw [e] at this; norm_num at this ⊢; linarith

/-- **A gentle reading of "both yes" leaves only one outline: the ellipse.** -/
theorem ellipse {q : ℝ} (q0 : 0 < q) (q1 : q < 1) :
    h q ^ 2 = 4 * h (1/2) ^ 2 * (q * (1 - q)) := by
  obtain ⟨k, hk⟩ := slopeK O B
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have k2 : k = 1/2 := by
    have := hk (1/2) (by norm_num) (by norm_num)
    rw [mid O B] at this
    have : h (1/2) * (k - 1/2) = 0 := by linear_combination -this
    have := (mul_eq_zero.1 this).resolve_left hp.ne'; linarith
  subst k2
  have H : ∀ x ∈ Ioo (0:ℝ) 1, HasDerivAt (fun p => h p ^ 2 / (p * (1 - p))) 0 x := by
    intro x hx
    have D := (O.diff x hx.1 hx.2).hasDerivAt
    have n0 : x * (1 - x) ≠ 0 := mul_ne_zero hx.1.ne' (by linarith [hx.2])
    have E : HasDerivAt (fun p : ℝ => p * (1 - p)) (1 * (1 - x) + x * (0 - 1)) x :=
      (hasDerivAt_id x).mul ((hasDerivAt_const x 1).sub (hasDerivAt_id x))
    have Q := (D.pow 2).div E n0
    have := hk x hx.1 hx.2
    refine Q.congr_deriv ?_
    rw [div_eq_zero_iff]; left
    simp only [Pi.pow_apply, Nat.reduceSub, pow_one]; push_cast
    linear_combination (-2 * h x) * this
  have C : (fun p => h p ^ 2 / (p * (1 - p))) q = (fun p => h p ^ 2 / (p * (1 - p))) (1/2) := by
    apply (convex_Ioo (0:ℝ) 1).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ)
      (fun x hx => (H x hx).differentiableAt.differentiableWithinAt) _ ⟨q0, q1⟩ (by norm_num)
    intro x hx
    rw [fderivWithin_of_isOpen isOpen_Ioo hx]
    ext; simp [(H x hx).deriv]
  simp only at C
  have n0 : q * (1 - q) ≠ 0 := mul_ne_zero q0.ne' (by linarith)
  rw [div_eq_iff n0] at C
  rw [C]; ring

/-- In the units x = 2p-1, z = ±1 at best: the circle. -/
theorem circle (unit : h (1/2) = 1) {p z : ℝ} (p0 : 0 ≤ p) (p1 : p ≤ 1) (hz : |z| ≤ h p) :
    (2 * p - 1) ^ 2 + z ^ 2 ≤ 1 := by
  have : h p ^ 2 = 4 * (p * (1 - p)) := by
    rcases p0.eq_or_lt with rfl | p0
    · simp [O.zero]
    rcases p1.eq_or_lt with rfl | p1
    · simp [O.one]
    rw [ellipse O B p0 p1, unit]; ring
  have : z ^ 2 ≤ h p ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hz 2
  nlinarith

/-- what the interaction does to z on both carriers, for a test at the outline -/
lemma Ncc_tang {q : ℝ} (q0 : 0 < q) (q1 : q < 1) {s : ℝ} (hs : s = 1 ∨ s = -1) :
    N c c (h q + (1 - q) * deriv h q, h q - q * deriv h q, s) = (0, 0, s / 2) := by
  have hq := O.pos q q0 q1
  have ss : s * s = 1 := by rcases hs with rfl | rfl <;> norm_num
  have P := pin O B (tang O B q0 q1 hs) q0 q1 (w := -s * h q)
    (by rw [abs_mul, abs_neg, abs_of_pos hq]; rcases hs with rfl | rfl <;> simp)
    (by simp only [ev, st]; linear_combination (-h q) * ss)
  have w0 : -s * h q ≠ 0 := mul_ne_zero (by rcases hs with rfl | rfl <;> norm_num) hq.ne'
  obtain ⟨p1, p2, p3⟩ := P
  -- the slope is that of the ellipse
  have sl : (1 - q) * (h q - q * deriv h q) = 1/2 * h q := by
    obtain ⟨k, hk⟩ := slopeK O B
    have hp := O.pos (1/2) (by norm_num) (by norm_num)
    have := hk (1/2) (by norm_num) (by norm_num)
    rw [mid O B] at this
    have : h (1/2) * (k - 1/2) = 0 := by linear_combination -this
    have k2 : k = 1/2 := by have := (mul_eq_zero.1 this).resolve_left hp.ne'; linarith
    rw [hk q q0 q1, k2]
  refine Prod.ext ((mul_eq_zero.1 p3).resolve_left w0) (Prod.ext ((mul_eq_zero.1 p2).resolve_left w0) ?_)
  simp only at p1 ⊢
  have : (s * h q) * ((N c c (h q + (1 - q) * deriv h q, h q - q * deriv h q, s)).2.2 - s / 2) = 0 := by
    linear_combination sl - p1 - h q / 2 * ss
  have := (mul_eq_zero.1 this).resolve_left (by intro h0; apply w0; linarith)
  linarith

lemma Ncc (f : V) : N c c f = (0, 0, f.2.2 / 2) := by
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have t1 := Ncc_tang O B (q := 1/2) (by norm_num) (by norm_num) (Or.inl rfl)
  have t2 := Ncc_tang O B (q := 1/2) (by norm_num) (by norm_num) (Or.inr rfl)
  have t3 := Ncc_tang O B (q := 1/4) (by norm_num) (by norm_num) (Or.inl rfl)
  rw [mid O B] at t1 t2
  have d : deriv h (1/4) ≠ 0 := by
    obtain ⟨k, hk⟩ := slopeK O B
    have q4 := O.pos (1/4) (by norm_num) (by norm_num)
    have := hk (1/2) (by norm_num) (by norm_num)
    rw [mid O B] at this
    have : h (1/2) * (k - 1/2) = 0 := by linear_combination -this
    have k2 : k = 1/2 := by have := (mul_eq_zero.1 this).resolve_left hp.ne'; linarith
    have := hk (1/4) (by norm_num) (by norm_num)
    rw [k2] at this
    intro h0; rw [h0] at this; linarith
  set H := h (1/2)
  set H4 := h (1/4)
  set D := deriv h (1/4)
  obtain ⟨s, t, v⟩ := f
  -- f = x₁(H,H,1) + x₂(H,H,-1) + x₃(third)
  set x3 := (s - t) / D
  set m := (s - x3 * (H4 + 3/4 * D)) / H
  have e : ((s, t, v) : V) = ((m + (v - x3)) / 2) • ((H + (1 - 1/2) * 0, H - 1/2 * 0, 1) : V)
      + ((m - (v - x3)) / 2) • ((H + (1 - 1/2) * 0, H - 1/2 * 0, -1) : V)
      + x3 • ((H4 + (1 - 1/4) * D, H4 - 1/4 * D, 1) : V) := by
    have hm : m * H = s - x3 * (H4 + 3/4 * D) := div_mul_cancel₀ _ hp.ne'
    have h3 : x3 * D = s - t := div_mul_cancel₀ _ d
    refine Prod.ext ?_ (Prod.ext ?_ ?_) <;>
      simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul]
    · linear_combination -hm
    · linear_combination -hm + h3
    · ring
  rw [e, map_add, map_add, map_smul, map_smul, map_smul, t1, t2, t3]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp only [Prod.smul_mk, Prod.mk_add_mk, smul_eq_mul] <;> ring

lemma span_zero {G : V →ₗ[ℝ] V} (H : ∀ f, Test h f → G f = 0) (f : V) : G f = 0 := by
  have hp := O.pos (1/2) (by norm_num) (by norm_num)
  have t1 := H _ (tang O B (q := 1/2) (by norm_num) (by norm_num) (Or.inl rfl))
  have t2 := H _ (tang O B (q := 1/2) (by norm_num) (by norm_num) (Or.inr rfl))
  have a0 : G a = 0 := H a (fun p z p0 _ _ => by simpa [ev, st, a] using p0)
  have n0 : G n = 0 := H n (fun p z _ p1 _ => by simpa [ev, st, n] using p1)
  rw [mid O B] at t1
  have c0 : G c = 0 := by
    have e : c = ((h (1/2) + (1 - 1/2) * 0, h (1/2) - 1/2 * 0, 1) : V) - h (1/2) • a - h (1/2) • n := by
      simp [a, n, c]
    rw [e, map_sub, map_sub, t1, map_smul, map_smul, a0, n0]; simp
  have e : f = f.1 • a + f.2.1 • n + f.2.2 • c := by simp [a, n, c]
  rw [e]; simp [a0, n0, c0]

/-- **Seen through separate tests there is exactly one gentle reading of "both yes"**: that of
quantum bits. -/
theorem only_one (X Y f : V) : N X Y f = NQ X Y f := by
  have eX : X = X.1 • a + X.2.1 • n + X.2.2 • c := by simp [a, n, c]
  have eY : Y = Y.1 • a + Y.2.1 • n + Y.2.2 • c := by simp [a, n, c]
  have ac := span_zero O B (G := N a c) (fun _ F => Nac O B F) f
  have ca := span_zero O B (G := N c a) (fun _ F => Nca O B F) f
  have L : N X Y f = N (X.1 • a + X.2.1 • n + X.2.2 • c) (Y.1 • a + Y.2.1 • n + Y.2.2 • c) f := by
    rw [← eX, ← eY]
  rw [L, NQ_apply]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B,
    Nan O B, Nnn O B, Nnc O B, Ncn O B, ac, ca, Ncc O B]
  refine Prod.ext ?_ (Prod.ext ?_ ?_) <;> simp [a, n, c] <;> ring

/-- average of the product of test g on the first and f on the second, times the weight -/
def pair (N : V →ₗ[ℝ] V →ₗ[ℝ] V →ₗ[ℝ] V) (X Y f g : V) : ℝ := ev g (N X Y f)
def qx : V := (1, -1, 0)
def qz : V := (0, 0, 1)
def one : V := (1, 1, 0)

/-- **Links appear, and 2√2 is approached.** Both carriers start alike and separate with p near 1.
In the runs with "not both yes" the four averages, with Bob's questions (-x ± z)/√2, give
S = √2 (5p-1)/(1+p). -/
theorem linked (unit : h (1/2) = 1) {p : ℝ} (p0 : 0 < p) (p1 : p < 1) :
    let X := st p (h p)
    (pair N X X ((1/√2) • (qz - qx)) qx + pair N X X ((-1/√2) • (qz + qx)) qx
      + pair N X X ((1/√2) • (qz - qx)) qz - pair N X X ((-1/√2) • (qz + qx)) qz)
      = √2 * (5 * p - 1) / (1 + p) * pair N X X one one ∧ 0 < pair N X X one one := by
  have e := ellipse O B p0 p1
  rw [unit] at e
  have r2 : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have r0 : √2 ≠ 0 := by positivity
  have p1' : 0 < 1 - p := by linarith
  intro X
  have w : pair N X X one one = 1 - p ^ 2 := by
    simp only [pair, only_one O B, NQ_apply, ev, one, X, st]; ring
  refine ⟨?_, by rw [w]; nlinarith⟩
  rw [w]
  simp only [pair, only_one O B, NQ_apply, ev, qx, qz, X, st, Prod.smul_mk, Prod.mk_sub_mk,
    Prod.mk_add_mk, smul_eq_mul]
  have p2 : 1 + p ≠ 0 := by positivity
  field_simp
  ring_nf
  ring_nf at e
  have r3 : √2 ^ 2 = 2 := by rw [pow_two]; exact r2
  simp only [r3, e]
  ring

theorem approached {e : ℝ} (e0 : 0 < e) : ∃ p : ℝ, 0 < p ∧ p < 1 ∧
    2 * √2 - e < √2 * (5 * p - 1) / (1 + p) := by
  have r0 : (0:ℝ) < √2 := by positivity
  have r1 : √2 ≤ 2 := by rw [Real.sqrt_le_left (by norm_num)]; norm_num
  have hm : 0 < min (1/2) (e / 8) := by positivity
  have m1 := min_le_left (1/2) (e / 8)
  have m2 := min_le_right (1/2) (e / 8)
  refine ⟨1 - min (1/2) (e / 8), by linarith, by linarith, ?_⟩
  set m := min (1/2) (e / 8)
  rw [lt_div_iff₀ (by linarith)]
  nlinarith [mul_pos hm e0, mul_le_mul_of_nonneg_right r1 hm.le]
end

/-- Any partner. For Bob's question t his two answers come with chances m, 1-m and leave Alice's
carrier in (x,z), (x',z'). -/
theorem score {m k x z x' z' u v u' v' : ℝ} (m0 : 0 ≤ m) (m1 : m ≤ 1) (k0 : 0 ≤ k) (k1 : k ≤ 1)
    (a1 : x^2+z^2 ≤ 1) (a2 : x'^2+z'^2 ≤ 1) (a3 : u^2+v^2 ≤ 1) (a4 : u'^2+v'^2 ≤ 1) :
    (m*x - (1-m)*x') + (m*z - (1-m)*z') + (k*u - (1-k)*u') - (k*v - (1-k)*v') ≤ 2 * √2 := by
  have L : ∀ x y : ℝ, x^2 + y^2 ≤ 1 → |x + y| ≤ √2 := fun x y H =>
    Real.abs_le_sqrt (by nlinarith [sq_nonneg (x - y)])
  have b1 := (abs_le.1 (L _ _ a1)).2
  have b2 := (abs_le.1 (L _ _ a2)).1
  have b3 := (abs_le.1 (L u (-v) (by linarith [neg_sq v]))).2
  have b4 := (abs_le.1 (L u' (-v') (by linarith [neg_sq v']))).1
  nlinarith [mul_le_mul_of_nonneg_left b1 m0, mul_le_mul_of_nonneg_left b2 (sub_nonneg.2 m1),
    mul_le_mul_of_nonneg_left b3 k0, mul_le_mul_of_nonneg_left b4 (sub_nonneg.2 k1)]

/-- **No flat sides.** `Y`, `N'` : the two branches of a gentle reading. If the states that are certain
for the question span everything, each vector is just split into its two branches, unchanged. -/
theorem split {W : Type*} [AddCommGroup W] [Module ℝ W] (Y M : W →ₗ[ℝ] W) (F1 F0 : Set W)
    (y1 : ∀ x ∈ F1, Y x = x) (y0 : ∀ x ∈ F0, Y x = 0) (m1 : ∀ x ∈ F1, M x = 0)
    (m0 : ∀ x ∈ F0, M x = x) (sp : Submodule.span ℝ (F1 ∪ F0) = ⊤) (x : W) :
    Y x + M x = x ∧ Y (Y x) = Y x ∧ M (Y x) = 0 := by
  have hx : x ∈ Submodule.span ℝ (F1 ∪ F0) := by rw [sp]; trivial
  induction hx using Submodule.span_induction with
  | mem x h =>
    rcases h with h | h
    · simp [y1 x h, m1 x h]
    · simp [y0 x h, m0 x h]
  | zero => simp
  | add x y _ _ hx hy =>
    obtain ⟨a1, a2, a3⟩ := hx; obtain ⟨b1, b2, b3⟩ := hy
    refine ⟨?_, by simp [a2, b2], by simp [a3, b3]⟩
    rw [map_add, map_add]; nth_rw 3 [← a1]; nth_rw 3 [← b1]; abel
  | smul r x _ hx =>
    obtain ⟨a1, a2, a3⟩ := hx
    refine ⟨?_, by simp [a2], by simp [a3]⟩
    rw [map_smul, map_smul, ← smul_add, a1]

#print axioms both_quantum
#print axioms outline_quantum
#print axioms split
#print axioms ellipse
#print axioms circle
#print axioms score
#print axioms only_one
#print axioms linked
#print axioms approached
