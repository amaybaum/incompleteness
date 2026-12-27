import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Joint calibration at zero and free first-contact gain (#914)

All entries are real quadratic coefficients. The assignment of the c term to
the first contact, the physical expansions and the record interface are paper
inputs. Each fit uses one tuple for every choice of the three signs.
-/
namespace JointRealization

open Real

def PSD (U V W : ℝ) : Prop := 0 ≤ U ∧ 0 ≤ V ∧ W ^ 2 ≤ U * V
def Sign (z : ℝ) : Prop := z = 1 ∨ z = -1

/-- Single contacts, transverse readout and independent scalar meter, in order. -/
def Fits (A B C J U V W x b c : ℝ) : Prop :=
  ∀ r a s : ℝ, Sign r → Sign a → Sign s →
    (-2 * A, -2 * B, 4 * r * s * C, -4 * a * s * J) =
    (-2 * U - 2 * x ^ 2 - 2 * c ^ 2, -2 * V - 2 * b ^ 2,
     4 * r * s * (W + b * c), 2 * a * s * (2 * x) * b)

def Realizes (A B C J c : ℝ) : Prop :=
  ∃ U V W x b : ℝ, PSD U V W ∧ Fits A B C J U V W x b c

variable {A B C J U V W x b c : ℝ}

theorem fits_iff_moments :
    Fits A B C J U V W x b c ↔
    A = U + x ^ 2 + c ^ 2 ∧ B = V + b ^ 2 ∧ C = W + b * c ∧ J = -(x * b) := by
  constructor
  · intro h
    have e := h 1 1 1 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl)
    simp only [Prod.mk.injEq] at e
    obtain ⟨h₁, h₂, h₃, h₄⟩ := e
    exact ⟨by linarith only [h₁], by linarith only [h₂],
           by linarith only [h₃], by linarith only [h₄]⟩
  · rintro ⟨rfl, rfl, rfl, rfl⟩ r a s _ _ _
    simp only [Prod.mk.injEq, true_and]
    exact ⟨by ring, by ring, by ring⟩

theorem zero_gain_iff :
    Fits A B C J U V W x b 0 ↔
    A = U + x ^ 2 ∧ B = V + b ^ 2 ∧ C = W ∧ J = -(x * b) := by
  simp [fits_iff_moments]

/-- Two-variable Cauchy–Schwarz with the covariance bound already applied. -/
theorem PSD.bound (h : PSD U V W) (p q : ℝ) :
    |W| + |p * q| ≤ √((U + p ^ 2) * (V + q ^ 2)) := by
  calc
    _ ≤ √(U * V) + |p * q| := add_le_add (abs_le_sqrt h.2.2) le_rfl
    _ ≤ _ := by
      rw [Real.sqrt_mul h.1 V, abs_mul]
      apply Real.le_sqrt_of_sq_le
      calc
        _ ≤ ((√U) ^ 2 + |p| ^ 2) * ((√V) ^ 2 + |q| ^ 2) := by
          linarith only [sq_nonneg (√U * |q| - √V * |p|)]
        _ = _ := by rw [Real.sq_sqrt h.1, Real.sq_sqrt h.2.1, sq_abs, sq_abs]

/-- Free gain on the first contact. The same c must fit every control. -/
theorem disk_necessary (h : Realizes A B C J c) :
    0 ≤ A ∧ 0 ≤ B ∧ C ^ 2 + J ^ 2 ≤ A * B := by
  obtain ⟨u, v, w, z, d, P, F⟩ := h
  obtain ⟨rfl, rfl, rfl, rfl⟩ := fits_iff_moments.mp F
  have hv := add_nonneg P.2.1 (sq_nonneg d)
  refine ⟨add_nonneg (add_nonneg P.1 (sq_nonneg z)) (sq_nonneg c), hv, ?_⟩
  have hc : |w + d * c| ≤ √((u + c ^ 2) * (v + d ^ 2)) := (abs_add_le w (d * c)).trans (by
    rw [mul_comm d c]
    exact P.bound c d)
  have hs := (Real.le_sqrt (abs_nonneg _) (mul_nonneg (add_nonneg P.1 (sq_nonneg c)) hv)).mp hc
  rw [sq_abs] at hs
  linarith only [hs, mul_nonneg P.2.1 (sq_nonneg z)]

/-- Explicit allocation on the disk. The second kick of the centered pair vanishes. -/
theorem disk_allocation (hA : 0 ≤ A) (hB : 0 ≤ B) (h : C ^ 2 + J ^ 2 ≤ A * B) :
    ∃ u z d k : ℝ, 0 ≤ u ∧ Fits A B C J u 0 0 z d k := by
  rcases hB.eq_or_lt with hb | hb
  · subst B
    have hc : C = 0 := sq_eq_zero_iff.mp (by linarith [sq_nonneg C, sq_nonneg J])
    have hj : J = 0 := sq_eq_zero_iff.mp (by linarith [sq_nonneg C, sq_nonneg J])
    exact ⟨A, 0, 0, 0, hA, by simp [fits_iff_moments, hc, hj]⟩
  · have hd := (Real.sqrt_pos.2 hb).ne'
    refine ⟨A - (C ^ 2 + J ^ 2) / B, -J / √B, √B, C / √B,
      sub_nonneg.mpr ((div_le_iff₀ hb).mpr h), fits_iff_moments.mpr ⟨?_, ?_, ?_, ?_⟩⟩
    · rw [div_pow, div_pow, Real.sq_sqrt hB, neg_sq]
      ring
    · rw [zero_add, Real.sq_sqrt hB]
    · rw [zero_add]
      field_simp
    · field_simp

theorem disk_iff : (∃ k, Realizes A B C J k) ↔
    0 ≤ A ∧ 0 ≤ B ∧ C ^ 2 + J ^ 2 ≤ A * B := by
  constructor
  · rintro ⟨_, h⟩
    exact disk_necessary h
  · rintro ⟨hA, hB, h⟩
    obtain ⟨u, z, d, k, hu, F⟩ := disk_allocation hA hB h
    exact ⟨k, u, 0, 0, z, d, ⟨hu, le_rfl, by simp⟩, F⟩

/-- Split both diagonal budgets in the same fraction t. -/
theorem diamond_allocation (hA : 0 ≤ A) (hB : 0 ≤ B)
    (h : |C| + |J| ≤ √(A * B)) : Realizes A B C J 0 := by
  rcases (mul_nonneg hA hB).eq_or_lt with h0 | hp
  · rw [← h0, Real.sqrt_zero] at h
    have hc : C = 0 := abs_eq_zero.mp (by linarith [abs_nonneg C, abs_nonneg J])
    have hj : J = 0 := abs_eq_zero.mp (by linarith [abs_nonneg C, abs_nonneg J])
    exact ⟨A, B, 0, 0, 0, ⟨hA, hB, by simp [← h0]⟩, by simp [zero_gain_iff, hc, hj]⟩
  have hr := Real.sqrt_pos.2 hp
  let t := |J| / √(A * B)
  have ht : 0 ≤ t := div_nonneg (abs_nonneg J) hr.le
  have ht1 : t ≤ 1 := (div_le_iff₀ hr).mpr (by linarith [abs_nonneg C])
  have htJ : √(A * B) * t = |J| := by unfold t; field_simp
  have hc : |C| ≤ √(A * B) * (1 - t) := by linarith only [h, htJ]
  have hsq := pow_le_pow_left₀ (abs_nonneg C) hc 2
  rw [sq_abs, mul_pow, Real.sq_sqrt hp.le] at hsq
  have hprod : √(A * t) * √(B * t) = |J| := by
    rw [Real.sqrt_mul hA t, Real.sqrt_mul hB t, ← htJ, Real.sqrt_mul hA B]
    calc
      _ = √A * √B * (√t) ^ 2 := by ring
      _ = _ := by rw [Real.sq_sqrt ht]
  let d := if 0 ≤ J then -√(B * t) else √(B * t)
  have hd : d ^ 2 = B * t := by
    unfold d
    split <;> simp [Real.sq_sqrt (mul_nonneg hB ht)]
  have hj : J = -(√(A * t) * d) := by
    unfold d
    split
    · next hJ => rw [mul_neg, neg_neg, hprod, abs_of_nonneg hJ]
    · next hJ => rw [hprod, abs_of_neg (lt_of_not_ge hJ), neg_neg]
  have hleft := sub_nonneg.mpr ht1
  refine ⟨A * (1 - t), B * (1 - t), C, √(A * t), d,
    ⟨mul_nonneg hA hleft, mul_nonneg hB hleft, ?_⟩, zero_gain_iff.mpr ⟨?_, ?_, rfl, hj⟩⟩
  · exact hsq.trans_eq (by ring)
  · rw [Real.sq_sqrt (mul_nonneg hA ht)]
    ring
  · rw [hd]
    ring

theorem diamond_iff : Realizes A B C J 0 ↔
    0 ≤ A ∧ 0 ≤ B ∧ |C| + |J| ≤ √(A * B) := by
  constructor
  · rintro ⟨u, v, w, z, d, P, F⟩
    obtain ⟨rfl, rfl, rfl, rfl⟩ := zero_gain_iff.mp F
    exact ⟨add_nonneg P.1 (sq_nonneg z), add_nonneg P.2.1 (sq_nonneg d),
      by rw [abs_neg]; exact P.bound z d⟩
  · exact fun ⟨ha, hb, h⟩ => diamond_allocation ha hb h

theorem inclusion (h : Realizes A B C J 0) : ∃ k, Realizes A B C J k := ⟨0, h⟩

theorem strict_example :
    (∃ k, Realizes 1 1 (3/5) (3/5) k) ∧ ¬Realizes 1 1 (3/5) (3/5) 0 := by
  rw [disk_iff, diamond_iff]
  norm_num

/-! A draw is evaluated only on the four independent fair sign pairs. -/
abbrev Draw := ℝ → ℝ → ℝ

noncomputable def avg (u : Draw) : ℝ := (u 1 1 + u 1 (-1) + u (-1) 1 + u (-1) (-1)) / 4

noncomputable def cross (u v : Draw) : ℝ := avg (fun e f => u e f * v e f)

def Moments (u v : Draw) (U V W : ℝ) : Prop :=
  avg u = 0 ∧ avg v = 0 ∧ cross u u = U ∧ cross v v = V ∧ cross u v = W

def Calibrated (A B C J x b c : ℝ) (u v : Draw) : Prop :=
  avg u = 0 ∧ avg v = 0 ∧ Fits A B C J (cross u u) (cross v v) (cross u v) x b c

theorem Moments.calibrated {u v : Draw} (h : Moments u v U V W)
    (F : Fits A B C J U V W x b c) : Calibrated A B C J x b c u v := by
  obtain ⟨hu, hv, rfl, rfl, rfl⟩ := h
  exact ⟨hu, hv, F⟩

theorem linear_moments (d e f : ℝ) :
    Moments (fun i _ => d * i) (fun i j => e * i + f * j)
      (d ^ 2) (e ^ 2 + f ^ 2) (d * e) := by
  unfold Moments cross avg
  exact ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Factor the residual covariance, with a separate zero-pivot construction. -/
theorem PSD.draws (P : PSD U V W) : ∃ u v, Moments u v U V W := by
  obtain ⟨hu, hv, hw⟩ := P
  rcases hu.eq_or_lt with hz | hp
  · subst U
    have w0 : W = 0 := sq_eq_zero_iff.mp (by linarith only [hw, sq_nonneg W])
    refine ⟨fun _ _ => 0, fun _ j => √V * j, ?_⟩
    simpa [w0, Real.sq_sqrt hv] using linear_moments 0 0 (√V)
  · have hd := (Real.sqrt_pos.2 hp).ne'
    let t := W / √U
    have ht : t ^ 2 ≤ V := by
      unfold t
      rw [div_pow, Real.sq_sqrt hp.le, div_le_iff₀ hp, mul_comm V U]
      exact hw
    have hprod : √U * t = W := by unfold t; field_simp
    have hsum : t ^ 2 + (√(V - t ^ 2)) ^ 2 = V := by
      rw [Real.sq_sqrt (sub_nonneg.mpr ht)]
      ring
    refine ⟨fun i _ => √U * i, fun i j => t * i + √(V - t ^ 2) * j, ?_⟩
    have m := linear_moments (√U) t (√(V - t ^ 2))
    rw [Real.sq_sqrt hp.le, hsum, hprod] at m
    exact m

theorem diamond_witness (hA : 0 ≤ A) (hB : 0 ≤ B) (h : |C| + |J| ≤ √(A * B)) :
    ∃ x b u v, Calibrated A B C J x b 0 u v := by
  obtain ⟨_, _, _, x, b, P, F⟩ := diamond_allocation hA hB h
  obtain ⟨u, v, m⟩ := P.draws
  exact ⟨x, b, u, v, m.calibrated F⟩

/-- The disk allocation needs only the first sign. -/
theorem disk_witness (hA : 0 ≤ A) (hB : 0 ≤ B) (h : C ^ 2 + J ^ 2 ≤ A * B) :
    ∃ x b c U, 0 ≤ U ∧ Calibrated A B C J x b c (fun i _ => √U * i) (fun _ _ => 0) := by
  obtain ⟨U, x, b, c, hU, F⟩ := disk_allocation hA hB h
  have m : Moments (fun i _ => √U * i) (fun _ _ => 0) U 0 0 := by
    simpa [Real.sq_sqrt hU] using linear_moments (√U) 0 0
  exact ⟨x, b, c, U, hU, m.calibrated F⟩

/-! The paper supplies the following flip and scalar-meter expressions. -/
def down (U V x b c s : ℝ) := U + V + x ^ 2 + c ^ 2 + b ^ 2 + 2 * s * x * b
def up (U V x b c s : ℝ) := U + V + x ^ 2 + c ^ 2 + b ^ 2 - 2 * s * x * b
def meter (x b a s : ℝ) := 2 * a * s * (2 * x) * b

theorem Fits.flips (F : Fits A B C J U V W x b c) (s : ℝ) :
    down U V x b c s = A + B - 2 * s * J ∧ up U V x b c s = A + B + 2 * s * J := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := fits_iff_moments.mp F
  unfold down up
  constructor <;> ring

noncomputable def contrast (U V x b c : ℝ) :=
  ((down U V x b c 1 - up U V x b c 1) - (down U V x b c (-1) - up U V x b c (-1))) / 2

noncomputable def response (x b : ℝ) :=
  (meter x b 1 1 - meter x b 1 (-1) - meter x b (-1) 1 + meter x b (-1) (-1)) / 4

theorem Fits.transfer (F : Fits A B C J U V W x b c) :
    contrast U V x b c = -4 * J ∧ response x b = -4 * J := by
  constructor
  · unfold contrast
    rw [(F.flips 1).1, (F.flips 1).2, (F.flips (-1)).1, (F.flips (-1)).2]
    ring
  · unfold response meter
    rw [(fits_iff_moments.mp F).2.2.2]
    ring

theorem zero_gain_transfer (F : Fits A B C J U V W x b 0) :
    contrast U V x b 0 = -4 * J ∧ response x b = -4 * J := F.transfer

end JointRealization

#print axioms JointRealization.fits_iff_moments
#print axioms JointRealization.zero_gain_iff
#print axioms JointRealization.PSD.bound
#print axioms JointRealization.disk_necessary
#print axioms JointRealization.disk_allocation
#print axioms JointRealization.disk_iff
#print axioms JointRealization.diamond_allocation
#print axioms JointRealization.diamond_iff
#print axioms JointRealization.inclusion
#print axioms JointRealization.strict_example
#print axioms JointRealization.Moments.calibrated
#print axioms JointRealization.linear_moments
#print axioms JointRealization.PSD.draws
#print axioms JointRealization.diamond_witness
#print axioms JointRealization.disk_witness
#print axioms JointRealization.Fits.flips
#print axioms JointRealization.Fits.transfer
#print axioms JointRealization.zero_gain_transfer
