import Mathlib

/-!
# The unrounded rule has no continuous half-step

Rule on `ℤ^d` or on a box closed on itself with even side: a state is `(x, y)` = (previous,
present), real values, `T (x, y) = (y, (1/d) ∑ over the 2d neighbours of y - x)`; `d = 3` gives the
factor `1/3`.  `T` is not `S ∘ S` for any continuous `S`, hence not a time-one map of any flow.
-/

open Set Filter Topology

noncomputable section

namespace GravityNoFlow

/-! ### The abstract core -/

/-- Let the states with period 2 be a plane `v (a, b)`, on which `T` flips the sign of `b`.  Then
`T` has no continuous square root.  `T` need only be one-to-one. -/
theorem no_sqrt_core {X : Type*} [TopologicalSpace X] {T : X → X} (hT : Function.Injective T)
    {v : ℝ × ℝ → X} (hv : Continuous v) {β : X → ℝ} (hβ : Continuous β)
    (hβv : ∀ a b, β (v (a, b)) = b) (hfix : ∀ w, T (T w) = w → ∃ a b, w = v (a, b))
    (hTv : ∀ a b, T (v (a, b)) = v (a, -b)) :
    ¬ ∃ S : X → X, Continuous S ∧ ∀ w, S (S w) = T w := by
  rintro ⟨S, hSc, hS⟩
  have hcomm : ∀ w, S (T w) = T (S w) := fun w => by rw [← hS, ← hS]
  have hSinj : Function.Injective S := fun p q h => hT (by rw [← hS, ← hS, h])
  have hTT : ∀ a b, T (T (v (a, b))) = v (a, b) := fun a b => by rw [hTv, hTv, neg_neg]
  -- `S` maps the plane to itself
  have hplane : ∀ a b, ∃ a' b', S (v (a, b)) = v (a', b') := fun a b =>
    hfix _ (by rw [← hcomm, ← hcomm, hTT])
  -- and maps the part `b ≠ 0` to itself
  set φ : ℝ × ℝ → ℝ := fun p => β (S (v p)) with hφ
  have hφc : Continuous φ := hβ.comp (hSc.comp hv)
  have hne : ∀ a b, b ≠ 0 → φ (a, b) ≠ 0 := by
    intro a b hb h0
    obtain ⟨a', b', h⟩ := hplane a b
    have hb' : b' = 0 := by rw [← hβv a' b', ← h]; exact h0
    have h1 : S (T (v (a, b))) = S (v (a, b)) := by rw [hcomm, h, hTv, hb', neg_zero]
    have h2 := congrArg β (hSinj h1)
    rw [hTv, hβv, hβv] at h2
    exact hb (by linarith)
  -- the sign of `φ` is constant on each half
  have half : ∀ s : Set (ℝ × ℝ), Convex ℝ s → (∀ p ∈ s, p.2 ≠ 0) → ∀ p ∈ s, ∀ q ∈ s,
      φ p < 0 → φ q < 0 := by
    intro s hs hs0 p hp q hq h
    by_contra hq0
    obtain ⟨r, hr, hr0⟩ := hs.isPreconnected.intermediate_value hp hq hφc.continuousOn
      ⟨h.le, not_lt.1 hq0⟩
    exact hne r.1 r.2 (hs0 r hr) hr0
  have up : ∀ p q : ℝ × ℝ, 0 < p.2 → 0 < q.2 → φ p < 0 → φ q < 0 := fun p q hp hq =>
    half {p | 0 < p.2} (convex_halfSpace_gt (LinearMap.snd ℝ ℝ ℝ).isLinear 0)
      (fun p hp => ne_of_gt hp) p hp q hq
  have down : ∀ p q : ℝ × ℝ, p.2 < 0 → q.2 < 0 → φ p < 0 → φ q < 0 := fun p q hp hq =>
    half {p | p.2 < 0} (convex_halfSpace_lt (LinearMap.snd ℝ ℝ ℝ).isLinear 0)
      (fun p hp => ne_of_lt hp) p hp q hq
  have sq : ∀ a b a' b', S (v (a, b)) = v (a', b') → φ (a, b) = b' ∧ φ (a', b') = -b := by
    intro a b a' b' h
    refine ⟨by simp only [hφ, h, hβv], ?_⟩
    simp only [hφ]; rw [← h, hS, hTv, hβv]
  obtain ⟨a₁, b₁, h₁⟩ := hplane 0 1
  obtain ⟨p1, p2⟩ := sq _ _ _ _ h₁
  have hb₁ : b₁ ≠ 0 := p1 ▸ hne 0 1 one_ne_zero
  rcases lt_or_gt_of_ne hb₁ with hneg | hpos
  · -- the upper half goes down; then the lower half would go down as well
    obtain ⟨a₂, b₂, h₂⟩ := hplane 0 (-1)
    obtain ⟨q1, q2⟩ := sq _ _ _ _ h₂
    have h3 : φ (0, -1) < 0 := down (a₁, b₁) (0, -1) hneg (by norm_num) (by rw [p2]; norm_num)
    have h4 := down (0, -1) (a₂, b₂) (by norm_num) (by rwa [q1] at h3) h3
    rw [q2] at h4; norm_num at h4
  · have h3 := up (a₁, b₁) (0, 1) hpos one_pos (by rw [p2]; norm_num)
    rw [p1] at h3; linarith

/-! ### Bounded harmonic functions on the net -/

section net
variable {G : Type*} [AddCommGroup G] {d : ℕ} (e : Fin d → G)

/-- Sum over the `2d` neighbours. -/
def nb (y : G → ℝ) (n : G) : ℝ := ∑ i, (y (n + e i) + y (n - e i))

variable {e}

lemma nb_lin (y z : G → ℝ) (a b : ℝ) (n : G) :
    nb e (fun m => a * y m + b * z m) n = a * nb e y n + b * nb e z n := by
  simp only [nb, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

/-- A bounded harmonic function doesn't grow in any lattice direction. -/
lemma harmonic_le {u : G → ℝ} {B : ℝ} (hB : ∀ n, |u n| ≤ B)
    (hu : ∀ n, nb e u n = 2 * d * u n) (j : Fin d) (n : G) : u (n + e j) ≤ u n := by
  by_contra hn
  push Not at hn
  set g : G → ℝ := fun n => u (n + e j) - u n with hg
  have hgb : BddAbove (range g) := ⟨2 * B, by
    rintro _ ⟨m, rfl⟩
    have a := (abs_le.1 (hB (m + e j))).2
    have b := (abs_le.1 (hB m)).1
    simp only [hg]; linarith⟩
  set m := ⨆ n, g n with hm
  have hgm : ∀ n, g n ≤ m := fun n => le_ciSup hgb n
  have hmpos : 0 < m := lt_of_lt_of_le (sub_pos.2 hn) (hgm n)
  have hd : (1:ℝ) ≤ d := by exact_mod_cast (Fin.pos j)
  have hharm : ∀ n, nb e g n = 2 * d * g n := by
    intro n
    have h1 := hu (n + e j)
    have h2 := hu n
    simp only [hg, mul_sub, ← h1, ← h2, nb, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [add_right_comm n (e i), show n + e j - e i = n - e i + e j by abel]; ring
  have hstep : ∀ ε n, m - ε ≤ g n → m - 2 * d * ε ≤ g (n + e j) := by
    intro ε n h
    have h1 : m - g (n + e j) ≤ ∑ i, (2 * m - (g (n + e i) + g (n - e i))) := by
      have h2 := Finset.single_le_sum (f := fun i => 2 * m - (g (n + e i) + g (n - e i)))
        (fun i _ => by linarith [hgm (n + e i), hgm (n - e i)]) (Finset.mem_univ j)
      linarith [hgm (n - e j)]
    rw [Finset.sum_sub_distrib] at h1
    have h3 := hharm n
    rw [nb] at h3
    rw [h3] at h1
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
    have h4 := mul_le_mul_of_nonneg_left h (show (0:ℝ) ≤ 2 * d by linarith)
    linarith
  obtain ⟨K, hK⟩ := exists_nat_gt (4 * B / m)
  rw [div_lt_iff₀ hmpos] at hK
  set ε := m / 2 / (2 * d) ^ K with hε
  have hpow : (0:ℝ) < (2 * d) ^ K := by positivity
  have hεpos : 0 < ε := by positivity
  obtain ⟨n₁, hn₁⟩ := exists_lt_of_lt_ciSup (show m - ε < ⨆ n, g n by linarith)
  have iter : ∀ k ≤ K, m - (2 * d) ^ k * ε ≤ g (n₁ + k • e j) ∧
      u n₁ + k * (m / 2) ≤ u (n₁ + k • e j) := by
    intro k
    induction k with
    | zero => intro _; simpa using hn₁.le
    | succ k ih =>
      intro hk
      obtain ⟨i1, i2⟩ := ih (by omega)
      have e1 : n₁ + (k + 1) • e j = n₁ + k • e j + e j := by rw [succ_nsmul, add_assoc]
      rw [e1]
      constructor
      · have := hstep _ _ i1
        rw [pow_succ]; linarith
      · have h5 : (2 * (d:ℝ)) ^ k * ε ≤ m / 2 := by
          have : (2 * (d:ℝ)) ^ k ≤ (2 * d) ^ K := pow_le_pow_right₀ (by linarith) (by omega)
          calc (2 * (d:ℝ)) ^ k * ε ≤ (2 * d) ^ K * ε := by gcongr
            _ = m / 2 := by rw [hε]; field_simp
        have h6 : u (n₁ + k • e j + e j) = u (n₁ + k • e j) + g (n₁ + k • e j) := by
          simp only [hg]; ring
        rw [h6]; push_cast; linarith
  have h7 := (iter K le_rfl).2
  have a := (abs_le.1 (hB (n₁ + K • e j))).2
  have b := (abs_le.1 (hB n₁)).1
  linarith

/-- Bounded harmonic functions on a net generated by the lattice steps are constant. -/
lemma harmonic_const (hgen : AddSubgroup.closure (range e) = ⊤) {u : G → ℝ} {B : ℝ}
    (hB : ∀ n, |u n| ≤ B) (hu : ∀ n, nb e u n = 2 * d * u n) (n : G) : u n = u 0 := by
  have h1 : ∀ j n, u (n + e j) = u n := by
    intro j n
    refine le_antisymm (harmonic_le hB hu j n) ?_
    have hB' : ∀ n, |(fun m => (-1:ℝ) * u m + 0 * u m) n| ≤ B := fun n => by simpa using hB n
    have := harmonic_le hB' (fun n => by rw [nb_lin, hu]; ring) j n
    linarith
  have h2 : ∀ g ∈ AddSubgroup.closure (range e), ∀ n, u (n + g) = u n := by
    intro g hg
    induction hg using AddSubgroup.closure_induction with
    | mem x hx => obtain ⟨j, rfl⟩ := hx; exact h1 j
    | zero => simp
    | add x y _ _ hx hy => intro n; rw [← add_assoc, hy, hx]
    | neg x _ hx => intro n; have := hx (n + -x); rwa [neg_add_cancel_right, eq_comm] at this
  have := h2 n (hgen ▸ AddSubgroup.mem_top n) 0
  rwa [zero_add] at this

/-- The states with period 2 are exactly the plane `(a - bχ, a + bχ)`. -/
lemma period_two (hgen : AddSubgroup.closure (range e) = ⊤) {χ : G → ℝ} (hχ : ∀ n, χ n * χ n = 1)
    (hχe : ∀ n i, χ (n + e i) = -χ n) {x y : G → ℝ} {B : ℝ} (hx : ∀ n, |x n| ≤ B)
    (hy : ∀ n, |y n| ≤ B) (h1 : ∀ n, nb e y n = 2 * d * x n) (h2 : ∀ n, nb e x n = 2 * d * y n) :
    ∃ a b, ∀ n, x n = a - b * χ n ∧ y n = a + b * χ n := by
  have hχe' : ∀ n i, χ (n - e i) = -χ n := fun n i => by
    have := hχe (n - e i) i
    rw [sub_add_cancel] at this; linarith
  have hχ1 : ∀ n, |χ n| = 1 := fun n => by
    have h := abs_mul_abs_self (χ n)
    rw [hχ] at h
    nlinarith [abs_nonneg (χ n)]
  have p := harmonic_const hgen (u := fun n => 1 * x n + 1 * y n) (B := B + B)
    (fun n => by simpa using (abs_add_le _ _).trans (add_le_add (hx n) (hy n)))
    (fun n => by rw [nb_lin, h1, h2]; ring)
  have q := harmonic_const hgen (u := fun n => χ n * (y n - x n)) (B := B + B)
    (fun n => by
      rw [abs_mul, hχ1, one_mul]
      exact (abs_sub _ _).trans (add_le_add (hy n) (hx n)))
    (fun n => by
      have : nb e (fun n => χ n * (y n - x n)) n
          = -χ n * nb e (fun m => 1 * y m + (-1) * x m) n := by
        simp only [nb, Finset.mul_sum]
        exact Finset.sum_congr rfl fun i _ => by rw [hχe, hχe']; ring
      rw [this, nb_lin, h1, h2]; ring)
  simp only [one_mul] at p q
  refine ⟨(x 0 + y 0) / 2, χ 0 * (y 0 - x 0) / 2, fun n => ?_⟩
  have h3 : χ 0 * (y 0 - x 0) * χ n = y n - x n := by
    rw [← q n]; linear_combination (y n - x n) * hχ n
  constructor
  · linear_combination (p n) / 2 + h3 / 2
  · linear_combination (p n) / 2 - h3 / 2

/-- **General form.**  `X` is any topological space of states with previous values `prev w` and
present values `pres w`, all bounded, on a net with a chessboard sign `χ`; the topology only has to
make the values at the origin and the map `(a, b) ↦ (a - bχ, a + bχ)` continuous. -/
theorem no_sqrt_net (hd : 0 < d) (hgen : AddSubgroup.closure (range e) = ⊤) {χ : G → ℝ}
    (hχ0 : χ 0 = 1) (hχ : ∀ n, χ n * χ n = 1) (hχe : ∀ n i, χ (n + e i) = -χ n)
    {X : Type*} [TopologicalSpace X] (prev pres : X → G → ℝ)
    (hext : ∀ w w', prev w = prev w' → pres w = pres w' → w = w')
    (hbd : ∀ w, ∃ B, ∀ n, |prev w n| ≤ B ∧ |pres w n| ≤ B)
    (hc1 : Continuous fun w => prev w 0) (hc2 : Continuous fun w => pres w 0)
    {v : ℝ × ℝ → X} (hv : Continuous v) (hv1 : ∀ p n, prev (v p) n = p.1 - p.2 * χ n)
    (hv2 : ∀ p n, pres (v p) n = p.1 + p.2 * χ n) {T : X → X} (hT1 : ∀ w, prev (T w) = pres w)
    (hT2 : ∀ w n, pres (T w) n = 1 / d * nb e (pres w) n - prev w n) :
    ¬ ∃ S : X → X, Continuous S ∧ ∀ w, S (S w) = T w := by
  have hd' : (d:ℝ) ≠ 0 := by exact_mod_cast hd.ne'
  have hχe' : ∀ n i, χ (n - e i) = -χ n := fun n i => by
    have := hχe (n - e i) i
    rw [sub_add_cancel] at this; linarith
  refine no_sqrt_core (β := fun w => (pres w 0 - prev w 0) / 2) (v := v) ?_ hv
    ((hc2.sub hc1).div_const 2) ?_ ?_ ?_
  · intro w w' h
    have h1 : pres w = pres w' := by rw [← hT1, h, hT1]
    refine hext _ _ (funext fun n => ?_) h1
    have h2 := congrFun (congrArg pres h) n
    rw [hT2, hT2, h1] at h2; linarith
  · intro a b; simp only [hv1, hv2, hχ0]; ring
  · intro w h
    obtain ⟨B, hB⟩ := hbd w
    have e1 : pres (T w) = prev w := by rw [← hT1 (T w), h]
    have h1 : ∀ n, nb e (pres w) n = 2 * d * prev w n := fun n => by
      have := hT2 w n
      rw [e1] at this; field_simp at this; linarith
    have h2 : ∀ n, nb e (prev w) n = 2 * d * pres w n := fun n => by
      have := hT2 (T w) n
      rw [h, e1, hT1] at this; field_simp at this; linarith
    obtain ⟨a, b, hab⟩ := period_two hgen hχ hχe (fun n => (hB n).1) (fun n => (hB n).2) h1 h2
    exact ⟨a, b, hext _ _ (funext fun n => by rw [hv1]; exact (hab n).1)
      (funext fun n => by rw [hv2]; exact (hab n).2)⟩
  · intro a b
    refine hext _ _ (funext fun n => ?_) (funext fun n => ?_)
    · rw [hT1, hv1, hv2]; ring
    · have : nb e (pres (v (a, b))) n = 2 * d * (a - b * χ n) := by
        simp only [nb, hv2, hχe, hχe']
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
      rw [hT2, this, hv1, hv2]; field_simp; ring

end net

/-! ### The nets `ℤ^d` and `(ℤ/L)^d`, `L` even -/

section lattice
variable {d : ℕ} {R : Type*} [CommRing R]

/-- Unit step in direction `i`. -/
def unit (i : Fin d) : Fin d → R := Pi.single i 1

/-- One step: `(x, y) ↦ (y, (1/d) ∑ over the 2d neighbours of y - x)`. -/
def step (w : ((Fin d → R) → ℝ) × ((Fin d → R) → ℝ)) :
    ((Fin d → R) → ℝ) × ((Fin d → R) → ℝ) :=
  (w.2, fun n => 1 / d * ∑ i, (w.2 (n + Pi.single i 1) + w.2 (n - Pi.single i 1)) - w.1 n)

lemma unit_gen (h : Function.Surjective (Int.cast : ℤ → R)) :
    AddSubgroup.closure (range (unit : Fin d → Fin d → R)) = ⊤ := by
  refine (AddSubgroup.eq_top_iff' _).2 fun n => ?_
  rw [← Finset.univ_sum_single n]
  refine AddSubgroup.sum_mem _ fun i _ => ?_
  obtain ⟨z, hz⟩ := h (n i)
  have : (Pi.single i (n i) : Fin d → R) = z • unit i := by
    rw [unit, ← Pi.single_smul, ← hz]; simp
  rw [this]
  exact AddSubgroup.zsmul_mem _ (AddSubgroup.subset_closure (Set.mem_range_self i)) z

/-- Chessboard sign, from the parity `ρ` of coordinates. -/
def chess (ρ : R →+* ZMod 2) (n : Fin d → R) : ℝ := if ρ (∑ i, n i) = 0 then 1 else -1

lemma chess_zero (ρ : R →+* ZMod 2) : chess ρ (0 : Fin d → R) = 1 := by simp [chess]

lemma chess_sq (ρ : R →+* ZMod 2) (n : Fin d → R) : chess ρ n * chess ρ n = 1 := by
  unfold chess; split_ifs <;> norm_num

lemma chess_step (ρ : R →+* ZMod 2) (n : Fin d → R) (i : Fin d) :
    chess ρ (n + (unit i : Fin d → R)) = -chess ρ n := by
  have h1 : ρ (∑ k, (n + (unit i : Fin d → R)) k) = ρ (∑ k, n k) + 1 := by
    simp [unit, Finset.sum_add_distrib, Finset.sum_pi_single']
  have h2 : ∀ z : ZMod 2, z + 1 = 0 ↔ ¬ z = 0 := by decide
  simp only [chess, h1, h2]
  split_ifs <;> simp_all

lemma abs_chess (ρ : R →+* ZMod 2) (n : Fin d → R) : |chess ρ n| = 1 := by
  unfold chess; split_ifs <;> simp

/-- **Box closed on itself, even side `L`, dimension `d ≥ 1`, all real states, usual topology.**
One step of the unrounded rule is not `S ∘ S` for any continuous map `S` of the state space.
For `d = 3` the factor is `1/3`.  Not assumed about `S`: linear, local, invertible, symmetric.
Not stated: anything about odd sides, or about discontinuous `S`. -/
theorem no_half_step_box (hd : 0 < d) {L : ℕ} [NeZero L] (hL : 2 ∣ L) :
    ¬ ∃ S : ((Fin d → ZMod L) → ℝ) × ((Fin d → ZMod L) → ℝ) →
        ((Fin d → ZMod L) → ℝ) × ((Fin d → ZMod L) → ℝ),
      Continuous S ∧ ∀ w, S (S w) = step w := by
  set ρ := ZMod.castHom hL (ZMod 2)
  refine no_sqrt_net (e := unit) (χ := chess ρ) hd (unit_gen ZMod.intCast_surjective)
    (chess_zero ρ) (chess_sq ρ) (chess_step ρ) Prod.fst Prod.snd (fun _ _ h h' => Prod.ext h h')
    ?_ (by fun_prop) (by fun_prop)
    (v := fun p => (fun n => p.1 - p.2 * chess ρ n, fun n => p.1 + p.2 * chess ρ n))
    (by fun_prop) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ => rfl) (fun _ _ => rfl)
  intro w
  refine ⟨∑ n, (|w.1 n| + |w.2 n|), fun n => ?_⟩
  have := Finset.single_le_sum (f := fun n => |w.1 n| + |w.2 n|) (fun n _ => by positivity)
    (Finset.mem_univ n)
  constructor <;> linarith [abs_nonneg (w.1 n), abs_nonneg (w.2 n)]

/-- Bounded states on `ℤ^d`. -/
abbrev BState (d : ℕ) := {w : ((Fin d → ℤ) → ℝ) × ((Fin d → ℤ) → ℝ) //
  ∃ B, ∀ n, |w.1 n| ≤ B ∧ |w.2 n| ≤ B}

lemma step_bounded {w : ((Fin d → ℤ) → ℝ) × ((Fin d → ℤ) → ℝ)}
    (h : ∃ B, ∀ n, |w.1 n| ≤ B ∧ |w.2 n| ≤ B) :
    ∃ B, ∀ n, |(step w).1 n| ≤ B ∧ |(step w).2 n| ≤ B := by
  obtain ⟨B, hB⟩ := h
  have hB0 : 0 ≤ B := (abs_nonneg _).trans (hB 0).1
  refine ⟨3 * B, fun n => ⟨(hB n).2.trans (by linarith), ?_⟩⟩
  have h1 : |∑ i : Fin d, (w.2 (n + Pi.single i 1) + w.2 (n - Pi.single i 1))| ≤ d * (2 * B) := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc _ ≤ ∑ _i : Fin d, 2 * B := Finset.sum_le_sum fun i _ =>
          (abs_add_le _ _).trans (by linarith [(hB (n + Pi.single i 1)).2,
            (hB (n - Pi.single i 1)).2])
      _ = d * (2 * B) := by simp
  have h2 : |1 / (d:ℝ) * ∑ i : Fin d, (w.2 (n + Pi.single i 1) + w.2 (n - Pi.single i 1))|
      ≤ 2 * B := by
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · simpa using hB0
    · have hd' : (0:ℝ) < d := by exact_mod_cast hd
      rw [abs_mul, abs_of_pos (by positivity), one_div, inv_mul_le_iff₀ hd']; exact h1
  refine (abs_sub _ _).trans ?_
  linarith [(hB n).1]

/-- **`ℤ^d`, bounded states, convergence at each cell.**  Same statement, for maps `S` of the set of
bounded states that are continuous for pointwise convergence.
Not stated: anything for unbounded states. -/
theorem no_half_step_lattice (hd : 0 < d) :
    ¬ ∃ S : BState d → BState d, Continuous S ∧
      ∀ w, ((S (S w)).1 : ((Fin d → ℤ) → ℝ) × ((Fin d → ℤ) → ℝ)) = step w.1 := by
  set ρ := Int.castRingHom (ZMod 2)
  have := no_sqrt_net (e := unit) (χ := chess ρ) hd (unit_gen (R := ℤ) fun z => ⟨z, by simp⟩)
    (chess_zero ρ) (chess_sq ρ) (chess_step ρ) (X := BState d) (fun w => w.1.1) (fun w => w.1.2)
    (fun _ _ h h' => Subtype.ext (Prod.ext h h')) (fun w => w.2) (by fun_prop) (by fun_prop)
    (v := fun p => ⟨(fun n => p.1 - p.2 * chess ρ n, fun n => p.1 + p.2 * chess ρ n),
      |p.1| + |p.2|, fun n => by
        have : |p.2 * chess ρ n| = |p.2| := by rw [abs_mul, abs_chess, mul_one]
        exact ⟨(abs_sub _ _).trans (by rw [this]), (abs_add_le _ _).trans (by rw [this])⟩⟩)
    (Continuous.subtype_mk (by fun_prop) _) (fun _ _ => rfl) (fun _ _ => rfl)
    (T := fun w => ⟨step w.1, step_bounded w.2⟩) (fun _ => rfl) (fun _ _ => rfl)
  rintro ⟨S, hS, h⟩
  exact this ⟨S, hS, fun w => Subtype.ext (h w)⟩

open BoundedContinuousFunction in
/-- **`ℤ^d`, bounded states, uniform convergence.**  Same statement for the largest-difference norm;
bounded functions on the discrete set `ℤ^d` are written as `ℤ^d →ᵇ ℝ`. -/
theorem no_half_step_lattice_sup (hd : 0 < d) :
    ¬ ∃ S : ((Fin d → ℤ) →ᵇ ℝ) × ((Fin d → ℤ) →ᵇ ℝ) → ((Fin d → ℤ) →ᵇ ℝ) × ((Fin d → ℤ) →ᵇ ℝ),
      Continuous S ∧ ∀ w, (⇑(S (S w)).1, ⇑(S (S w)).2) = step (⇑w.1, ⇑w.2) := by
  set ρ := Int.castRingHom (ZMod 2)
  have hb : ∀ w : ((Fin d → ℤ) →ᵇ ℝ) × ((Fin d → ℤ) →ᵇ ℝ),
      ∃ B, ∀ n, |w.1 n| ≤ B ∧ |w.2 n| ≤ B := fun w =>
    ⟨max ‖w.1‖ ‖w.2‖, fun n => ⟨(w.1.norm_coe_le_norm n).trans (le_max_left _ _),
      (w.2.norm_coe_le_norm n).trans (le_max_right _ _)⟩⟩
  let χb : (Fin d → ℤ) →ᵇ ℝ := ofNormedAddCommGroupDiscrete (chess ρ) 1 fun n => by
    rw [Real.norm_eq_abs, abs_chess]
  let T : ((Fin d → ℤ) →ᵇ ℝ) × ((Fin d → ℤ) →ᵇ ℝ) → ((Fin d → ℤ) →ᵇ ℝ) × ((Fin d → ℤ) →ᵇ ℝ) :=
    fun w => (w.2, ofNormedAddCommGroupDiscrete (step (⇑w.1, ⇑w.2)).2
      (step_bounded (hb w)).choose fun n => ((step_bounded (hb w)).choose_spec n).2)
  have := no_sqrt_net (e := unit) (χ := chess ρ) hd (unit_gen (R := ℤ) fun z => ⟨z, by simp⟩)
    (chess_zero ρ) (chess_sq ρ) (chess_step ρ)
    (X := ((Fin d → ℤ) →ᵇ ℝ) × ((Fin d → ℤ) →ᵇ ℝ)) (fun w => ⇑w.1) (fun w => ⇑w.2)
    (fun _ _ h h' => Prod.ext (DFunLike.coe_injective h) (DFunLike.coe_injective h')) hb
    ((continuous_eval_const (0 : Fin d → ℤ)).comp continuous_fst)
    ((continuous_eval_const (0 : Fin d → ℤ)).comp continuous_snd)
    (v := fun p => (const _ p.1 - p.2 • χb, const _ p.1 + p.2 • χb))
    (by
      have hc : Continuous fun p : ℝ × ℝ => const (Fin d → ℤ) p.1 := by
        have : ∀ p : ℝ × ℝ, const (Fin d → ℤ) p.1 = p.1 • const (Fin d → ℤ) (1:ℝ) := fun p => by
          ext; simp
        simp only [this]; fun_prop
      exact (hc.sub (by fun_prop)).prodMk (hc.add (by fun_prop)))
    (fun _ _ => rfl) (fun _ _ => rfl) (T := T) (fun _ => rfl) (fun _ _ => rfl)
  rintro ⟨S, hS, h⟩
  refine this ⟨S, hS, fun w => ?_⟩
  have h' := h w
  exact Prod.ext (DFunLike.coe_injective (congrArg Prod.fst h'))
    (DFunLike.coe_injective (congrArg Prod.snd h'))

/-- **No flow.**  On the box the step is not the time-one map of a one-parameter family with
`φ (s + t) = φ s ∘ φ t` whose half-time map is continuous.  Continuity in time isn't needed. -/
theorem no_flow_box (hd : 0 < d) {L : ℕ} [NeZero L] (hL : 2 ∣ L) :
    ¬ ∃ φ : ℝ → ((Fin d → ZMod L) → ℝ) × ((Fin d → ZMod L) → ℝ) →
        ((Fin d → ZMod L) → ℝ) × ((Fin d → ZMod L) → ℝ),
      (∀ s t w, φ (s + t) w = φ s (φ t w)) ∧ Continuous (φ (1 / 2)) ∧ ∀ w, φ 1 w = step w := by
  rintro ⟨φ, hadd, hc, h1⟩
  exact no_half_step_box hd hL ⟨φ (1 / 2), hc, fun w => by rw [← hadd, ← h1]; norm_num⟩

/-- The case `d = 3` written out: the step with the factor `1/3`. -/
example (w : ((Fin 3 → ℤ) → ℝ) × ((Fin 3 → ℤ) → ℝ)) (n : Fin 3 → ℤ) :
    (step w).2 n = 1 / 3 * ((w.2 (n + Pi.single 0 1) + w.2 (n - Pi.single 0 1))
      + (w.2 (n + Pi.single 1 1) + w.2 (n - Pi.single 1 1))
      + (w.2 (n + Pi.single 2 1) + w.2 (n - Pi.single 2 1))) - w.1 n := by
  simp [step, Fin.sum_univ_three]

end lattice

end GravityNoFlow

#print axioms GravityNoFlow.no_sqrt_core
#print axioms GravityNoFlow.period_two
#print axioms GravityNoFlow.no_half_step_box
#print axioms GravityNoFlow.no_half_step_lattice
#print axioms GravityNoFlow.no_half_step_lattice_sup
#print axioms GravityNoFlow.no_flow_box
