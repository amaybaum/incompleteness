import Filter
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.LinearAlgebra.Matrix.PosDef
/-! LF, file 6: every vector without a zero is a product of filters. Hence every table of the world is the table of a quantum state. No list of gates is used. -/
open Finset
namespace Tab
open L
set_option maxHeartbeats 60000
theorem chi_pm {n} (S : Finset (Fin n)) (x : Bits n) : chi S x = 1 ∨ chi S x = -1 := by
  unfold chi; refine prod_induction _ (fun z => z = 1 ∨ z = -1) ?_ (Or.inl rfl) ?_
  · rintro a b (h | h) (k | k) <;> simp [h, k]
  · intro k _; cases x k <;> simp [cs]
/-- every function of n bits is a sum over parities -/
theorem parity {n} (g : Bits n → ℂ) (x : Bits n) : g x = ∑ S : Finset (Fin n), (1/2^n * ∑ z, g z * chi S z) * chi S x := by
  have k : ∀ z, ∑ S : Finset (Fin n), chi S z * chi S x = if z = x then 2^n else 0 := by
    intro z
    have : ∏ k : Fin n, (1 + cs (z k) * cs (x k)) = ∑ S : Finset (Fin n), chi S z * chi S x := by
      rw [prod_one_add, powerset_univ]; refine sum_congr rfl fun S _ => ?_; rw [prod_mul_distrib]; rfl
    rw [← this]; split
    · next e => rw [e]; rw [prod_congr rfl (g := fun _ => (2:ℂ)) (fun k _ => by cases x k <;> simp [cs] <;> norm_num)]; simp
    · next e => obtain ⟨i, hi⟩ := Function.ne_iff.1 e
                refine prod_eq_zero (mem_univ i) ?_; revert hi; cases z i <;> cases x i <;> simp [cs]
  have : ∑ S : Finset (Fin n), (1/2^n * ∑ z, g z * chi S z) * chi S x = 1/2^n * ∑ z, g z * ∑ S : Finset (Fin n), chi S z * chi S x := by
    simp only [mul_sum, sum_mul]; rw [sum_comm]; exact sum_congr rfl fun _ _ => sum_congr rfl fun _ _ => by ring
  rw [this]; simp only [k, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]; field_simp
theorem exp_chi {n} (S : Finset (Fin n)) (c : ℂ) : ∃ a b : ℂ, (a ≠ 0 ∨ b ≠ 0) ∧ ∀ x, Complex.exp (c * chi S x) = a + b * chi S x := by
  refine ⟨(Complex.exp c + Complex.exp (-c))/2, (Complex.exp c - Complex.exp (-c))/2, ?_, fun x => ?_⟩
  · by_contra h; push Not at h; exact Complex.exp_ne_zero c (by linear_combination h.1 + h.2)
  · rcases chi_pm S x with e | e <;> rw [e]
    · rw [mul_one]; ring
    · rw [mul_neg_one]; ring
theorem sum_pair {n} (f : Fin n → Bool → Bool → ℂ) : ∑ x : Bits n, ∑ y : Bits n, ∏ k, f k (x k) (y k) = ∏ k, ∑ p, ∑ q, f k p q := by
  rw [Fintype.prod_sum]; exact sum_congr rfl fun x _ => by rw [Fintype.prod_sum]
theorem total {n} (W : T n) : ∑ x, ∑ y, M W x y = 2^n * ev W (fun _ => pX 1) := by
  have a : ∀ w : Word n, ∑ x : Bits n, ∑ y : Bits n, Ker w x y = 2^n * ∏ k, (pX 1 (w k) : ℂ) := by
    intro w; unfold Ker; rw [sum_pair]
    have : ∀ k, ∑ p, ∑ q, si (w k) p q = 2 * (pX 1 (w k) : ℂ) := by intro k; rw [sum2]; cases w k <;> simp [si, cs, pX] <;> norm_num
    simp only [this, prod_mul_distrib]; simp
  unfold M ev; push_cast; rw [mul_sum]
  have : ∀ x : Bits n, ∑ y, ∑ w, (W w : ℂ) * Ker w x y = ∑ w, (W w : ℂ) * ∑ y, Ker w x y := by
    intro x; rw [sum_comm]; exact sum_congr rfl fun _ _ => by rw [mul_sum]
  simp only [this]; rw [sum_comm]; refine sum_congr rfl fun w _ => ?_
  rw [← mul_sum, a]; ring
theorem full {𝒲 : ∀ n, Set (T n)} (h : World (-1) 𝒲) {n} {W : T n} (hW : W ∈ 𝒲 n) (ψ : Bits n → ℂ) (h0 : ∀ x, ψ x ≠ 0) :
    ∃ r : ℝ, 0 ≤ r ∧ ∑ x, ∑ y, ψ x * (starRingEnd ℂ) (ψ y) * M W x y = r := by
  let c : Finset (Fin n) → ℂ := fun S => 1/2^n * ∑ z, Complex.log (ψ z) * chi S z
  have step : ∀ F : Finset (Finset (Fin n)), ∃ W' ∈ 𝒲 n, ∀ x y, M W' x y =
      (∏ S ∈ F, Complex.exp (c S * chi S x)) * (starRingEnd ℂ) (∏ S ∈ F, Complex.exp (c S * chi S y)) * M W x y := by
    intro F; induction F using Finset.induction_on with
    | empty => exact ⟨W, hW, by simp⟩
    | insert S F hS ih =>
      obtain ⟨V, hV, e⟩ := ih; obtain ⟨a, b, hab, e1⟩ := exp_chi S (c S); obtain ⟨V', hV', e2⟩ := filter h hV S a b hab
      refine ⟨V', hV', fun x y => ?_⟩
      rw [e2, e, prod_insert hS, prod_insert hS, ← e1, ← e1, map_mul]; ring
  obtain ⟨W', hW', e⟩ := step univ
  have g : ∀ x, ∏ S, Complex.exp (c S * chi S x) = ψ x := by
    intro x; rw [← Complex.exp_sum, ← parity (fun z => Complex.log (ψ z)) x, Complex.exp_log (h0 x)]
  simp only [g] at e
  refine ⟨2^n * ev W' (fun _ => pX 1), mul_nonneg (by positivity) (h.pos hW' fun _ => ⟨rfl, by simp only [pX]; norm_num⟩), ?_⟩
  simp only [← e]; rw [total]; push_cast; ring
/-- zeros are reached as a limit -/
theorem any {𝒲 : ∀ n, Set (T n)} (h : World (-1) 𝒲) {n} {W : T n} (hW : W ∈ 𝒲 n) (ψ : Bits n → ℂ) :
    0 ≤ (∑ x, ∑ y, ψ x * (starRingEnd ℂ) (ψ y) * M W x y).re ∧ (∑ x, ∑ y, ψ x * (starRingEnd ℂ) (ψ y) * M W x y).im = 0 := by
  let φ : ℂ → Bits n → ℂ := fun ε x => if ψ x = 0 then ε else ψ x
  have c : ∀ x, Continuous fun ε => φ ε x := by
    intro x; simp only [φ]; split
    · exact continuous_id
    · exact continuous_const
  have cf : Continuous fun ε => ∑ x, ∑ y, φ ε x * (starRingEnd ℂ) (φ ε y) * M W x y :=
    continuous_finsetSum _ fun x _ => continuous_finsetSum _ fun y _ => ((c x).mul (Complex.continuous_conj.comp (c y))).mul continuous_const
  have cl : IsClosed {z : ℂ | 0 ≤ z.re ∧ z.im = 0} :=
    (isClosed_le continuous_const Complex.continuous_re).inter (isClosed_eq Complex.continuous_im continuous_const)
  have lim := cl.mem_of_tendsto ((cf.tendsto 0).mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))) (by
    filter_upwards [self_mem_nhdsWithin] with ε hε
    obtain ⟨r, hr, e⟩ := full h hW (φ ε) (fun x => by simp only [φ]; split <;> assumption)
    rw [e]; exact ⟨hr, Complex.ofReal_im r⟩)
  have z : φ 0 = ψ := by funext x; simp only [φ]; split <;> simp_all
  rw [z] at lim; exact lim
/-- the table can be read off the array -/
theorem back {n} (W : T n) (w : Word n) : ∑ x, ∑ y, M W x y * Ker w y x = 2^n * W w := by
  have a : ∀ v : Word n, ∑ x : Bits n, ∑ y : Bits n, Ker v x y * Ker w y x = if v = w then 2^n else 0 := by
    intro v; unfold Ker; simp only [← prod_mul_distrib]; rw [sum_pair (fun k p q => si (v k) p q * si (w k) q p)]
    have : ∀ k, ∑ p, ∑ q, si (v k) p q * si (w k) q p = if v k = w k then 2 else 0 := by
      intro k; rw [sum2]; cases v k <;> cases w k <;> simp [si, cs] <;> norm_num
    simp only [this]; split
    · next e => simp [e]
    · next e => obtain ⟨i, hi⟩ := Function.ne_iff.1 e; exact prod_eq_zero (mem_univ i) (if_neg hi)
  unfold M; simp only [sum_mul, mul_assoc]
  have : ∀ x : Bits n, ∑ y, ∑ v, (W v : ℂ) * (Ker v x y * Ker w y x) = ∑ v, (W v : ℂ) * ∑ y, Ker v x y * Ker w y x := by
    intro x; rw [sum_comm]; exact sum_congr rfl fun _ _ => by rw [mul_sum]
  simp only [this]; rw [sum_comm]; simp only [← mul_sum, a]; simp [mul_comm]
theorem M_star {n} (W : T n) (x y : Bits n) : (starRingEnd ℂ) (M W x y) = M W y x := by
  unfold M Ker; simp only [map_sum, map_mul, map_prod, Complex.conj_ofReal]
  refine sum_congr rfl fun w _ => ?_; congr 1; refine prod_congr rfl fun k _ => ?_
  cases w k <;> cases x k <;> cases y k <;> simp [si, cs]
open scoped ComplexOrder in
/-- **Quantum tables from gentle comparisons, for any number of bodies.** In every world that obeys the rules with product -1, each table is that of a quantum state:
a positive matrix ρ on n two-valued systems with W w = trace (ρ · (σ_{w 1} ⊗ … ⊗ σ_{w n})). -/
theorem quantum {𝒲 : ∀ n, Set (T n)} (h : World (-1) 𝒲) {n} {W : T n} (hW : W ∈ 𝒲 n) :
    ∃ ρ : Matrix (Bits n) (Bits n) ℂ, ρ.PosSemidef ∧ ∀ w, (W w : ℂ) = ∑ x, ∑ y, ρ x y * Ker w y x := by
  have hp : (0:ℝ) ≤ 1/2^n := by positivity
  refine ⟨Matrix.of fun x y => ((1/2^n : ℝ) : ℂ) * M W x y, .of_dotProduct_mulVec_nonneg ?_ fun v => ?_, fun w => ?_⟩
  · ext x y; simp only [Matrix.conjTranspose_apply, Matrix.of_apply, star_mul', Complex.star_def, M_star, Complex.conj_ofReal]
  · have e : star v ⬝ᵥ ((Matrix.of fun x y => ((1/2^n : ℝ) : ℂ) * M W x y).mulVec v)
        = ((1/2^n : ℝ) : ℂ) * ∑ x, ∑ y, star (v x) * (starRingEnd ℂ) (star (v y)) * M W x y := by
      simp only [dotProduct, Matrix.mulVec, Matrix.of_apply, mul_sum, Pi.star_apply]
      refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
      rw [Complex.star_def, Complex.conj_conj]; ring
    obtain ⟨a, b⟩ := any h hW fun x => star (v x)
    rw [e, Complex.nonneg_iff, Complex.re_ofReal_mul, Complex.im_ofReal_mul, b, mul_zero]; exact ⟨mul_nonneg hp a, rfl⟩
  · simp only [Matrix.of_apply, mul_assoc, ← mul_sum]; rw [back]; push_cast; field_simp
end Tab
#print axioms Tab.quantum
