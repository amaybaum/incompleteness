import Time
/-! LX (independent audit; not the author of `Time.lean`). `silent_limit` asks for silence of act A asked ALONE. In `port` side B acts first, then A.
So side A's own count in the context is another number. Here silence is asked for the counts that are really seen in the joint run, and the limit still holds. -/
namespace E1L
variable {G : Type*} [AddCommGroup G] {w : G → ℝ}
/-- share of runs in which side A leaves at exit 1 / side B leaves at exit 1, in the joint run -/
noncomputable def seenA (w : G → ℝ) (s : G) (A B : G →+ G) : ℝ := port w s A B 1 1 + port w s A B 1 (-1)
noncomputable def seenB (w : G → ℝ) (s : G) (A B : G →+ G) : ℝ := port w s A B 1 1 + port w s A B (-1) 1
theorem D_add2 (h : NoLoss w) (x y t : G) : D w x (y+t) = D w x y + D w x t := by rw [symm, add h, symm y, symm t]
theorem w_add (x y : G) : w (x+y) = w x + w y + 2 * D w x y := by unfold D; ring
theorem move (h : NoLoss w) {C : G →+ G} (hC : Act w C) (x y : G) : D w x (C y) = D w (C x) y := by rw [← keepD hC, hC.twice]
theorem seenB_eq (h : NoLoss w) (s : G) {A B : G →+ G} (hA : Act w A) : seenB w s A B = w (s + B s) / 4 := by
  have p := h (s + B s) (A (s + B s)); rw [hA.keeps] at p
  have e1 : w (s + A s + B s + A (B s)) = w (s + B s + A (s + B s)) := by rw [map_add]; congr 1; abel
  have e2 : w (s + -A s + B s + -A (B s)) = w (s + B s - A (s + B s)) := by rw [map_add]; congr 1; abel
  unfold seenB port; simp only [one_smul, neg_smul, mul_one]; rw [e1, e2]; linarith
theorem seenA_eq (h : NoLoss w) (s : G) {A B : G →+ G} (hA : Act w A) (hB : Act w B) :
    seenA w s A B = w s / 2 + (D w s (A s) + D w (B s) (A (B s))) / 4 := by
  have p := h (s + A s) (B s + A (B s))
  have e1 : w (s + A s + B s + A (B s)) = w (s + A s + (B s + A (B s))) := by congr 1; abel
  have e2 : w (s + A s + -B s + -A (B s)) = w (s + A s - (B s + A (B s))) := by congr 1; abel
  have a := w_add (w := w) s (A s); have b := w_add (w := w) (B s) (A (B s))
  rw [hA.keeps] at a; rw [hA.keeps, hB.keeps] at b
  unfold seenA port; simp only [one_smul, neg_smul, mul_one, one_mul]; rw [e1, e2]; linarith
/-- amounts a of count at most 4, b of count 1 -/
theorem gram4 (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (a0 a1 b0 b1 : G) (ha0 : w a0 ≤ 4) (ha1 : w a1 ≤ 4) (hb0 : w b0 = 1) (hb1 : w b1 = 1) :
    D w a0 b0 + D w a0 b1 + D w a1 b0 - D w a1 b1 ≤ 4 * √2 := by
  have key : ∀ m n : ℤ, (m*n : ℝ) * (D w a0 b0 + D w a0 b1 + D w a1 b0 - D w a1 b1) ≤ 4*m^2 + 2*n^2 := by
    intro m n
    have p := pos (m • a0 + (-n) • (b0 + b1)); have q := pos (m • a1 + (-n) • (b0 - b1))
    rw [comb h] at p q
    have l := h b0 b1; rw [hb0, hb1] at l
    have u := D_add2 h a0 b0 b1
    have v : D w a1 (b0 - b1) = D w a1 b0 - D w a1 b1 := by rw [sub_eq_add_neg, D_add2 h, neg2 h]; ring
    rw [u] at p; rw [v] at q; push_cast at p q
    have m2 := sq_nonneg (m:ℝ)
    nlinarith [mul_le_mul_of_nonneg_left ha0 m2, mul_le_mul_of_nonneg_left ha1 m2]
  by_contra hc
  push Not at hc
  set S := D w a0 b0 + D w a0 b1 + D w a1 b0 - D w a1 b1 with hS
  obtain ⟨t, ht1, ht2⟩ := exists_rat_btwn (show √2/2 < S/4 - √2/2 by linarith)
  have r0 : (0:ℝ) < √2 := Real.sqrt_pos.mpr (by norm_num)
  have rr : √2 * √2 = 2 := Real.mul_self_sqrt (by norm_num)
  have k := key t.num t.den
  have dpos : (0:ℝ) < t.den := by exact_mod_cast t.den_pos
  have te : (t:ℝ) * t.den = t.num := by exact_mod_cast Rat.mul_den_eq_num t
  push_cast at k
  rw [← te] at k
  have k2 : (t:ℝ) * S ≤ 4*t^2 + 2 := by
    have : (t.den:ℝ)^2 * ((t:ℝ) * S) ≤ (t.den:ℝ)^2 * (4*t^2 + 2) := by nlinarith
    exact le_of_mul_le_mul_left this (by positivity)
  nlinarith [mul_pos (sub_pos.2 ht1) (sub_pos.2 ht2)]
/-- **Silence of the counts really seen.** In each context (x,y) each side has an act of its own; B acts first, then A. For every amount of the pair, the share
of runs with exit 1 on side A doesn't depend on y, and the share with exit 1 on side B doesn't depend on x. Then S ≤ 2√2. No exchange, no product form, no common act. -/
theorem silent_seen (h : NoLoss w) (pos : ∀ x, 0 ≤ w x) (s : G) (one : w s = 1) (A B : Bool → Bool → (G →+ G))
    (a : ∀ x y, Act w (A x y)) (b : ∀ x y, Act w (B x y))
    (silentA : ∀ x s, seenA w s (A x false) (B x false) = seenA w s (A x true) (B x true))
    (silentB : ∀ y s, seenB w s (A false y) (B false y) = seenB w s (A true y) (B true y)) :
    corr w s (A false false) (B false false) + corr w s (A false true) (B false true) + corr w s (A true false) (B true false)
      - corr w s (A true true) (B true true) ≤ 2 * √2 := by
  have fb : ∀ y v z, D w z (B true y v) = D w z (B false y v) := fun y v z => by
    rw [symm z, symm z]
    refine (fixed_by_counts h (b false y) (b true y) (fun s => ?_) v z).symm
    have := silentB y s; rw [seenB_eq h s (a _ _), seenB_eq h s (a _ _)] at this; linarith
  let T := fun x y (u : G) => A x y u + B x y (A x y (B x y u))
  have form : ∀ x y u v, D w (T x y u) v = D w u (A x y v) + D w (B x y u) (A x y (B x y v)) := fun x y u v => by
    show D w (A x y u + B x y (A x y (B x y u))) v = _
    rw [add h, move h (a x y) u v, move h (a x y) (B x y u), move h (b x y) (A x y (B x y u))]
  have sy : ∀ x y u v, D w (T x y u) v = D w (T x y v) u := fun x y u v => by
    rw [form, form, move h (a x y) u v, symm _ v, move h (a x y) (B x y u), symm _ (B x y v)]
  have dia : ∀ x u, D w (T x true u) u = D w (T x false u) u := fun x u => by
    have := silentA x u; rw [seenA_eq h u (a _ _) (b _ _), seenA_eq h u (a _ _) (b _ _)] at this; rw [form, form]; linarith
  have Tadd : ∀ x y u v, T x y (u+v) = T x y u + T x y v := fun x y u v => by simp only [T, map_add]; abel
  have four : ∀ x y u v, D w (T x y (u+v)) (u+v) = D w (T x y u) u + D w (T x y v) v + 2 * D w (T x y u) v := fun x y u v => by
    rw [Tadd, add h, D_add2 h, D_add2 h, sy x y v u]; ring
  have fa : ∀ x u v, D w (T x true u) v = D w (T x false u) v := fun x u v => by
    have e := dia x (u+v); have e1 := dia x u; have e2 := dia x v; rw [four, four] at e; linarith
  have c : ∀ x y, 2 * corr w s (A x y) (B x y) = D w (T x y s) (B x y s) := fun x y => by
    rw [corr_any h s _ _ (a x y), form, (b x y).twice, move h (a x y) s, symm (B x y s)]; ring
  have bound : ∀ x y, w (T x y s) ≤ 4 := fun x y => by
    have e := h (A x y s) (B x y (A x y (B x y s))); have n := pos (A x y s - B x y (A x y (B x y s)))
    rw [(a x y).keeps, (b x y).keeps, (a x y).keeps, (b x y).keeps, one] at e; show w (A x y s + _) ≤ 4; linarith
  have g := gram4 h pos (T false false s) (T true false s) (B false false s) (B false true s) (bound _ _) (bound _ _)
    (by rw [(b _ _).keeps, one]) (by rw [(b _ _).keeps, one])
  have c00 := c false false; have c01 := c false true; have c10 := c true false; have c11 := c true true
  rw [fa] at c01 c11; rw [fb] at c10 c11; linarith
end E1L
#print axioms E1L.seenA_eq
#print axioms E1L.seenB_eq
#print axioms E1L.silent_seen
