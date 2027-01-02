import Mathlib
/-! Opponent's file for D6. `h` is the outline, as in D6 (`BothYes.lean`), but:
no roundness, no slope, no convexity used, and only the tests "e", "not e", "z = +", "z = -" on each carrier.
`mA`, `mB`: the reading respects the mirror z -> -z. (No loss: average the reading over the mirrors;
the outline is mirror symmetric and convex. This averaging is done on paper.) -/
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
noncomputable section
abbrev V := ℝ × ℝ × ℝ
def st (p z : ℝ) : V := (p, 1 - p, z)
def ev (f X : V) : ℝ := f.1 * X.1 + f.2.1 * X.2.1 + f.2.2 * X.2.2
def mir (X : V) : V := (X.1, X.2.1, -X.2.2)
def Cone (h : ℝ → ℝ) (X : V) : Prop :=
  ∃ m p z : ℝ, 0 ≤ m ∧ 0 ≤ p ∧ p ≤ 1 ∧ |z| ≤ h p ∧ X = (m * p, m * (1 - p), m * z)
def a : V := (1, 0, 0)
def n : V := (0, 1, 0)
def c : V := (0, 0, 1)
/-- the four everyday tests -/
def Few (f : V) : Prop := f = a ∨ f = n ∨ f = (1, 1, 1) ∨ f = (1, 1, -1)

structure Shape (h : ℝ → ℝ) : Prop where
  zero : h 0 = 0
  one : h 1 = 0
  half : h (1/2) = 1
  le : ∀ p, h p ≤ 1
  nn : ∀ p, 0 ≤ p → p ≤ 1 → 0 ≤ h p
  sym : ∀ p, h (1 - p) = h p

structure Gentle (h : ℝ → ℝ) (N : V →ₗ[ℝ] V →ₗ[ℝ] V →ₗ[ℝ] V) : Prop where
  leftNo : ∀ q w f, |w| ≤ h q → 0 ≤ q → q ≤ 1 → N (st 0 0) (st q w) f = ev f (st q w) • st 0 0
  rightNo : ∀ p z f, |z| ≤ h p → 0 ≤ p → p ≤ 1 → N (st p z) (st 0 0) f = ev f (st 0 0) • st p z
  yes : ∀ f, N (st 1 0) (st 1 0) f = 0
  posA : ∀ p z q w f, 0 ≤ p → p ≤ 1 → |z| ≤ h p → 0 ≤ q → q ≤ 1 → |w| ≤ h q → Few f →
    Cone h (N (st p z) (st q w) f)
  posB : ∀ p z q w g, 0 ≤ p → p ≤ 1 → |z| ≤ h p → 0 ≤ q → q ≤ 1 → |w| ≤ h q → Few g →
    Cone h (ev g (N (st p z) (st q w) a), ev g (N (st p z) (st q w) n), ev g (N (st p z) (st q w) c))
  mA : ∀ X Y f, N (mir X) Y f = mir (N X Y f)
  mB : ∀ X Y f, N X (mir Y) (mir f) = N X Y f

variable {h : ℝ → ℝ} {N : V →ₗ[ℝ] V →ₗ[ℝ] V →ₗ[ℝ] V}
lemma dec (X : V) : X = X.1 • a + X.2.1 • n + X.2.2 • c := by simp [a, n, c]
lemma st0 : st 0 0 = n := by simp [st, n]
lemma st1 : st 1 0 = a := by simp [st, a]
lemma y_of_s (O : Shape h) {X : V} (H : Cone h X) (hs : X.2.1 = 0) : X.2.2 = 0 := by
  obtain ⟨m, p, z, hm, _, hp, hz, rfl⟩ := H
  simp only at hs ⊢
  rcases mul_eq_zero.1 hs with h0 | h0
  · simp [h0]
  · have : p = 1 := by linarith
    subst this; rw [O.one] at hz; rw [abs_nonpos_iff.1 hz, mul_zero]
lemma y_of_r (O : Shape h) {X : V} (H : Cone h X) (hs : X.1 = 0) : X.2.2 = 0 := by
  obtain ⟨m, p, z, hm, _, hp, hz, rfl⟩ := H
  simp only at hs ⊢
  rcases mul_eq_zero.1 hs with h0 | h0
  · simp [h0]
  · subst h0; rw [O.zero] at hz; rw [abs_nonpos_iff.1 hz, mul_zero]

section
variable (O : Shape h) (B : Gentle h N)
include O B
lemma Naa (f : V) : N a a f = 0 := by have := B.yes f; rwa [st1] at this
lemma ctr : |(1:ℝ)| ≤ h (1/2) := by rw [O.half]; simp
lemma stc : st (1/2) 1 = (1/2 : ℝ) • a + (1/2 : ℝ) • n + c := by simp [st, a, n, c]; norm_num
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
  have := B.leftNo (1/2) 1 f (ctr O B) (by norm_num) (by norm_num)
  rw [st0, stc O B] at this
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Nna O B, Nnn O B] at this
  have e : ev f ((1/2 : ℝ) • a + (1/2 : ℝ) • n + c) = 1/2 * f.1 + 1/2 * f.2.1 + f.2.2 := by
    simp [ev, a, n, c]; ring
  rw [e] at this
  have : N n c f = (1/2 * f.1 + 1/2 * f.2.1 + f.2.2) • n - ((1/2:ℝ) • f.1 • n + (1/2:ℝ) • f.2.1 • n) := by
    rw [← this]; abel
  rw [this]; module
lemma Ncn (f : V) : N c n f = f.2.1 • c := by
  have := B.rightNo (1/2) 1 f (ctr O B) (by norm_num) (by norm_num)
  rw [st0, stc O B] at this
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Nan O B, Nnn O B] at this
  have e : ev f n = f.2.1 := by simp [ev, n]
  rw [e] at this
  have : N c n f = f.2.1 • ((1/2 : ℝ) • a + (1/2 : ℝ) • n + c)
      - ((1/2:ℝ) • f.2.1 • a + (1/2:ℝ) • f.2.1 • n) := by rw [← this]; abel
  rw [this]; module

/-- mirror: started with z, only z can come back -/
lemma cz (Y f : V) : (N c Y f).1 = 0 ∧ (N c Y f).2.1 = 0 := by
  have := B.mA c Y f
  have e : mir c = -c := by simp [mir, c]
  rw [e, map_neg, LinearMap.neg_apply, LinearMap.neg_apply] at this
  have h1 := congrArg (·.1) this; have h2 := congrArg (·.2.1) this
  simp [mir] at h1 h2
  constructor <;> linarith
lemma ay (Y f : V) : (N a Y f).2.2 = 0 := by
  have := B.mA a Y f
  have e : mir a = a := by simp [mir, a]
  rw [e] at this
  have h1 := congrArg (·.2.2) this
  simp [mir] at h1; linarith
/-- mirror on the second carrier -/
lemma Xa0 (X : V) : N X a c = 0 := by
  have := B.mB X a c
  have e : mir a = a := by simp [mir, a]
  have e' : mir c = -c := by simp [mir, c]
  rw [e, e', map_neg] at this
  have : (2:ℝ) • N X a c = 0 := by rw [two_smul]; nth_rw 1 [← this]; simp
  exact (smul_eq_zero.1 this).resolve_left two_ne_zero
lemma Xc0 (X : V) : N X c a = 0 ∧ N X c n = 0 := by
  have e : mir a = a := by simp [mir, a]
  have e2 : mir n = n := by simp [mir, n]
  have e' : mir c = -c := by simp [mir, c]
  constructor
  · have := B.mB X c a
    rw [e, e', map_neg, LinearMap.neg_apply] at this
    have : (2:ℝ) • N X c a = 0 := by rw [two_smul]; nth_rw 1 [← this]; simp
    exact (smul_eq_zero.1 this).resolve_left two_ne_zero
  · have := B.mB X c n
    rw [e2, e', map_neg, LinearMap.neg_apply] at this
    have : (2:ℝ) • N X c n = 0 := by rw [two_smul]; nth_rw 1 [← this]; simp
    exact (smul_eq_zero.1 this).resolve_left two_ne_zero

/-- second surely yes: no z comes back on the first. Needs h 0 = 0 only, no roundness. -/
lemma Nca (f : V) : N c a f = 0 := by
  have key : ∀ f, Few f → f.1 = f.1 → (N c a f).2.2 = 0 := by
    intro f F _
    have K := B.posA (1/2) 1 1 0 f (by norm_num) (by norm_num) (ctr O B) zero_le_one le_rfl
      (by simp [O.one]) F
    rw [stc O B, st1] at K
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B] at K
    have := y_of_r O K (by simp [n, (cz O B a f).1])
    simpa [n] using this
  have h1 := key a (Or.inl rfl) rfl
  have h2 := key n (Or.inr (Or.inl rfl)) rfl
  have z1 : N c a a = 0 := Prod.ext (cz O B a a).1 (Prod.ext (cz O B a a).2 h1)
  have z2 : N c a n = 0 := Prod.ext (cz O B a n).1 (Prod.ext (cz O B a n).2 h2)
  rw [dec f]; simp only [map_add, map_smul, z1, z2, Xa0 O B]; simp
/-- the same with the carriers exchanged -/
lemma Nac (f : V) : N a c f = 0 := by
  have key : ∀ g, Few g → ev g (N a c c) = 0 := by
    intro g G
    have K := B.posB 1 0 (1/2) 1 g zero_le_one le_rfl (by simp [O.one]) (by norm_num) (by norm_num)
      (ctr O B) G
    rw [stc O B, st1] at K
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nan O B,
      (Xc0 O B a).1] at K
    have := y_of_r O K (by simp [a, ev])
    simpa [c, ev, a] using this
  have h1 := key a (Or.inl rfl)
  have h2 := key n (Or.inr (Or.inl rfl))
  have z : N a c c = 0 := Prod.ext (by simpa [ev, a] using h1)
    (Prod.ext (by simpa [ev, n] using h2) (ay O B c c))
  rw [dec f]; simp only [map_add, map_smul, z, (Xc0 O B a).1, (Xc0 O B a).2]; simp
/-- the number k is 1/2 -/
lemma Ncc (f : V) : N c c f = (f.2.2 / 2) • c := by
  have K := B.posA (1/2) 1 (1/2) 1 (1, 1, -1) (by norm_num) (by norm_num) (ctr O B) (by norm_num)
    (by norm_num) (ctr O B) (Or.inr (Or.inr (Or.inr rfl)))
  rw [stc O B] at K
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B,
    Nan O B, Nnn O B, Nnc O B, Ncn O B, Nca O B, Nac O B] at K
  have cc := (cz O B c (1, 1, -1)).2
  have := y_of_s O K (by simp [cc]; simp [n, a, c]; norm_num)
  have e : ((1, 1, -1) : V) = a + n - c := by simp [a, n, c]
  rw [e] at this
  simp only [map_add, map_sub, (Xc0 O B c).1, (Xc0 O B c).2] at this
  have k : (N c c c).2.2 = 1/2 := by simp [a, n, c] at this ⊢; linarith
  have z : N c c c = (1/2 : ℝ) • c :=
    Prod.ext (by simpa [c] using (cz O B c c).1)
      (Prod.ext (by simpa [c] using (cz O B c c).2) (by rw [k]; simp [c]))
  rw [dec f]; simp only [map_add, map_smul, z, (Xc0 O B c).1, (Xc0 O B c).2]
  simp [a, n, c]; ring

/-- One reading, one everyday test z = ±: the outline feeds back on itself. -/
lemma step {p q s : ℝ} (hs : s = 1 ∨ s = -1) (p0 : 0 < p) (p1 : p < 1) (q0 : 0 < q) (q1 : q < 1)
    (hw : 0 < 1 + s * h q) : ∃ P, 0 < P ∧ P < 1 ∧
    (1 - P) * (p * (1 - q)) = P * ((1 - p) * (1 + s * h q)) ∧
    h p ^ 2 * (P * (1 - P)) * (1 - q + s * h q / 2) ^ 2
      ≤ h P ^ 2 * (p * (1 - p)) * ((1 - q) * (1 + s * h q)) := by
  have hp := O.nn p p0.le p1.le
  have hq := O.nn q q0.le q1.le
  have K := B.posA p (h p) q (h q) (1, 1, s) p0.le p1.le (by rw [abs_of_nonneg hp]) q0.le q1.le
    (by rw [abs_of_nonneg hq]) (by rcases hs with rfl | rfl <;> simp [Few])
  have e : ∀ x z, st x z = x • a + (1 - x) • n + z • c := fun x z => by simp [st, a, n, c]
  rw [e, e] at K
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B,
    Nan O B, Nnn O B, Nnc O B, Ncn O B, Nca O B, Nac O B, Ncc O B] at K
  obtain ⟨m, P, z, m0, P0, P1, hz, E⟩ := K
  have e1 := congrArg (·.1) E; have e2 := congrArg (·.2.1) E; have e3 := congrArg (·.2.2) E
  simp [a, n, c] at e1 e2 e3
  have r : 0 < p * (1 - q) := mul_pos p0 (by linarith)
  have t : 0 < (1 - p) * (1 + s * h q) := mul_pos (by linarith) hw
  have E1 : m * P = p * (1 - q) := by linarith
  have E2 : m * (1 - P) = (1 - p) * (1 + s * h q) := by linarith
  have E3 : m * z = h p * (1 - q + s * h q / 2) := by linarith
  have mp : 0 < m := by rcases m0.eq_or_lt with h0 | h0
                        · rw [← h0] at E1; linarith
                        · exact h0
  have Pp : 0 < P := by by_contra H; have : P = 0 := le_antisymm (not_lt.1 H) P0
                        rw [this] at E1; linarith
  have Pq : P < 1 := by by_contra H; have : P = 1 := le_antisymm P1 (not_lt.1 H)
                        rw [this] at E2; linarith
  refine ⟨P, Pp, Pq, ?_, ?_⟩
  · rw [← E1, ← E2]; ring
  · have z2 : z ^ 2 ≤ h P ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hz 2
    have : h p ^ 2 * (P * (1 - P)) * (1 - q + s * h q / 2) ^ 2 = (m * z) ^ 2 * (P * (1 - P)) := by
      rw [E3]; ring
    rw [this]
    have : h P ^ 2 * (p * (1 - p)) * ((1 - q) * (1 + s * h q))
        = h P ^ 2 * ((m * P) * (m * (1 - P))) := by rw [E1, E2]; ring
    rw [this]
    have : 0 ≤ m ^ 2 * (P * (1 - P)) := by have : 0 < 1 - P := by linarith
                                           positivity
    nlinarith [mul_le_mul_of_nonneg_left z2 this]

/-- With g = h²/(4p(1-p)): one step multiplies g by at least 1 + q(g(q)-1)/2, and steps in both
directions are available. So g can never exceed 1. -/
theorem below_half {q : ℝ} (q0 : 0 < q) (q1 : q ≤ 1/2) : h q ^ 2 ≤ 4 * (q * (1 - q)) := by
  by_contra H
  push Not at H
  have w0 := O.nn q q0.le (by linarith)
  have w1 := O.le q
  set w := h q with hwdef
  -- z = 1 is possible for e = 1/2 only
  have wl : w < 1 := by
    rcases w1.eq_or_lt with hE | hE
    · exfalso
      have hh := ctr O B
      have K := B.posA (1/2) 1 q w (1, 1, -1) (by norm_num) (by norm_num) hh q0.le (by linarith)
        (by rw [abs_of_nonneg w0]) (Or.inr (Or.inr (Or.inr rfl)))
      have e : ∀ x z, st x z = x • a + (1 - x) • n + z • c := fun x z => by simp [st, a, n, c]
      rw [e, e] at K
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, Naa O B, Nna O B,
        Nan O B, Nnn O B, Nnc O B, Ncn O B, Nca O B, Nac O B, Ncc O B] at K
      have := y_of_s O K (by simp [n, a, c, hE]; ring)
      simp [n, a, c, hE] at this
      have : q = 1/2 := by linarith
      rw [this, hE] at H; norm_num at H
    · exact hE
  have wq : q < w := by nlinarith
  set l := 1 + q * (w ^ 2 / (4 * (q * (1 - q))) - 1) / 2 with hl
  have qq : 0 < 4 * (q * (1 - q)) := by nlinarith
  have g1 : 1 < w ^ 2 / (4 * (q * (1 - q))) := by rw [lt_div_iff₀ qq]; linarith
  have l1 : 1 < l := by rw [hl]; nlinarith
  -- the factor
  have fac : ∀ s : ℝ, (s = 1 ∨ s = -1) →
      l * ((1 - q) * (1 + s * w)) ≤ (1 - q + s * w / 2) ^ 2 := by
    intro s hs
    have ss : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
    have : (1 - q + s * w / 2) ^ 2 = (1 - q) * (1 + s * w) + (w ^ 2 / 4 - q * (1 - q)) := by
      linear_combination (w ^ 2 / 4) * ss
    rw [this]
    have e : q * (w ^ 2 / (4 * (q * (1 - q))) - 1) / 2 * (1 - q) = (w ^ 2 / 4 - q * (1 - q)) / 2 := by
      have : (1 - q) ≠ 0 := by linarith
      field_simp
    have : l * ((1 - q) * (1 + s * w)) = (1 - q) * (1 + s * w)
        + (w ^ 2 / 4 - q * (1 - q)) / 2 * (1 + s * w) := by
      rw [hl]; linear_combination (1 + s * w) * e
    rw [this]
    have : 1 + s * w ≤ 2 := by rcases hs with rfl | rfl <;> linarith
    nlinarith
  -- walk inside [(1-w), 2(1+w)] for (1-p)/p
  have walk : ∀ k : ℕ, ∃ p, 0 < p ∧ p < 1 ∧ (1 - w) * p ≤ 1 - p ∧ 1 - p ≤ 4 * p ∧
      l ^ k * (4 * (p * (1 - p))) ≤ h p ^ 2 := by
    intro k
    induction k with
    | zero => exact ⟨1/2, by norm_num, by norm_num, by linarith, by norm_num, by rw [O.half]; norm_num⟩
    | succ k ih =>
      obtain ⟨p, p0, p1, b1, b2, b3⟩ := ih
      have next : ∀ s : ℝ, (s = 1 ∨ s = -1) → 0 < 1 + s * w → ∃ P, 0 < P ∧ P < 1 ∧
          (1 - P) * (p * (1 - q)) = P * ((1 - p) * (1 + s * w)) ∧
          l ^ (k+1) * (4 * (P * (1 - P))) ≤ h P ^ 2 := by
        intro s hs hw
        obtain ⟨P, P0, P1, T, I⟩ := step O B hs p0 p1 q0 (by linarith : q < 1) hw
        refine ⟨P, P0, P1, T, ?_⟩
        have PP : 0 < P * (1 - P) := mul_pos P0 (by linarith)
        have pp : 0 < p * (1 - p) := mul_pos p0 (by linarith)
        have D : 0 < (1 - q) * (1 + s * w) := mul_pos (by linarith) hw
        have h2 : l ^ k * (4 * (p * (1 - p))) * (P * (1 - P)) * (l * ((1 - q) * (1 + s * w)))
            ≤ h p ^ 2 * (P * (1 - P)) * (1 - q + s * w / 2) ^ 2 :=
          mul_le_mul (mul_le_mul_of_nonneg_right b3 PP.le) (fac s hs) (by positivity) (by positivity)
        have h3 := h2.trans I
        have h4 : (l ^ (k+1) * (4 * (P * (1 - P)))) * ((p * (1 - p)) * ((1 - q) * (1 + s * w)))
            ≤ h P ^ 2 * ((p * (1 - p)) * ((1 - q) * (1 + s * w))) := by
          calc _ = l ^ k * (4 * (p * (1 - p))) * (P * (1 - P)) * (l * ((1 - q) * (1 + s * w))) := by
                rw [pow_succ]; ring
            _ ≤ _ := h3
            _ = _ := by ring
        exact le_of_mul_le_mul_right h4 (mul_pos pp D)
      rcases le_total (1 - p) p with hc | hc
      · obtain ⟨P, P0, P1, T, I⟩ := next 1 (Or.inl rfl) (by linarith)
        have r : 0 < p * (1 - q) := mul_pos p0 (by linarith)
        refine ⟨P, P0, P1, ?_, ?_, I⟩
        · refine le_of_mul_le_mul_right ?_ r
          rw [T]
          have : (1 - w) * p * (1 - q) ≤ (1 - p) * (1 + 1 * w) := by
            have : (1 - w) * p * (1 - q) ≤ (1 - p) * (1 - q) :=
              mul_le_mul_of_nonneg_right b1 (by linarith)
            nlinarith
          nlinarith [mul_le_mul_of_nonneg_left this P0.le]
        · refine le_of_mul_le_mul_right ?_ r
          rw [T]
          have : (1 - p) * (1 + 1 * w) ≤ 4 * (p * (1 - q)) := by nlinarith
          nlinarith [mul_le_mul_of_nonneg_left this P0.le]
      · obtain ⟨P, P0, P1, T, I⟩ := next (-1) (Or.inr rfl) (by linarith)
        have r : 0 < p * (1 - q) := mul_pos p0 (by linarith)
        refine ⟨P, P0, P1, ?_, ?_, I⟩
        · refine le_of_mul_le_mul_right ?_ r
          rw [T]
          have : (1 - w) * (p * (1 - q)) ≤ (1 - p) * (1 + -1 * w) := by
            have : p * (1 - q) ≤ 1 - p := by nlinarith
            nlinarith
          nlinarith [mul_le_mul_of_nonneg_left this P0.le]
        · refine le_of_mul_le_mul_right ?_ r
          rw [T]
          have : (1 - p) * (1 + -1 * w) ≤ 4 * (p * (1 - q)) := by
            have : (1 - p) * (1 + -1 * w) ≤ (4 * p) * (1 - q) :=
              mul_le_mul b2 (by linarith) (by linarith) (by linarith)
            linarith
          nlinarith [mul_le_mul_of_nonneg_left this P0.le]
  -- but h ≤ 1 bounds g on that interval
  obtain ⟨k, hk⟩ := pow_unbounded_of_one_lt (25 / (4 * (1 - w))) l1
  obtain ⟨p, p0, p1, b1, b2, b3⟩ := walk k
  have hp2 : h p ^ 2 ≤ 1 := pow_le_one₀ (O.nn p p0.le p1.le) (O.le p)
  have p5 : 1/5 ≤ p := by linarith
  have low : (1 - w) / 25 ≤ p * (1 - p) := by nlinarith [mul_le_mul_of_nonneg_left b1 p0.le]
  rw [div_lt_iff₀ (by linarith)] at hk
  have lk : 0 < l ^ k := by positivity
  nlinarith [mul_le_mul_of_nonneg_left low lk.le]

/-- **Fewer premises.** Two certain states, a second average of either sign, the four everyday tests:
the outline lies inside the circle. -/
theorem inside {p z : ℝ} (p0 : 0 ≤ p) (p1 : p ≤ 1) (hz : |z| ≤ h p) : (2 * p - 1) ^ 2 + z ^ 2 ≤ 1 := by
  have z2 : z ^ 2 ≤ h p ^ 2 := by rw [← sq_abs]; exact pow_le_pow_left₀ (abs_nonneg _) hz 2
  have : h p ^ 2 ≤ 4 * (p * (1 - p)) := by
    rcases p0.eq_or_lt with rfl | p0
    · simp [O.zero]
    rcases p1.eq_or_lt with rfl | p1
    · simp [O.one]
    rcases le_total p (1/2) with hc | hc
    · exact below_half O B p0 hc
    · have := below_half O B (q := 1 - p) (by linarith) (by linarith)
      rw [O.sym] at this; linarith
  nlinarith
end

/-- **Separate tests can't fix the joint state.** `J` joint states, `j` separate starts, `e` separate
tests, `R` the "not both yes" branch. If R leaves its own results alone (they are certain for "not both
yes"), if z on both comes back halved, and if separate tests fix joint states, that is a contradiction. -/
theorem not_separate {J : Type*} [AddCommGroup J] [Module ℝ J] (j : V → V → J) (R : J →ₗ[ℝ] J)
    (e : J →ₗ[ℝ] (V →ₗ[ℝ] V)) (ej : ∀ f, e (j c c) f = f.2.2 • c)
    (half : ∀ f, e (R (j c c)) f = (f.2.2 / 2) • c) (again : ∀ u, R (R u) = R u) :
    ¬ Function.Injective e := by
  intro I
  have k : R (j c c) = (1/2 : ℝ) • j c c := by
    apply I; refine LinearMap.ext fun f => ?_
    rw [map_smul, LinearMap.smul_apply, ej, half, smul_smul]; congr 1; ring
  have k2 := again (j c c)
  rw [k, map_smul, k] at k2
  have := congrArg (fun u => (e u c).2.2) k2
  have q : (e (j c c) c).2.2 = 1 := by rw [ej]; simp [c]
  simp only [map_smul, LinearMap.smul_apply, Prod.smul_snd, smul_eq_mul, q] at this
  norm_num at this
#print axioms inside
#print axioms not_separate
