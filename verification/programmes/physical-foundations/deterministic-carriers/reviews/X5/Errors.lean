import Mathlib
/-! X5: hidden states needed when answers may be wrong (mean error ε over all starts f and all questions s).
n+1 carriers; V: bit strings; f: phase start; question s (first digit 1): the law names a pair {y, y+s} and a bit b,
which is right if b = f y + f (y+s). `st f` is the hidden state reached by start f; the answer depends on the
hidden state and on s only. No quantum theory in the statement. -/
namespace X5
open Finset Real

abbrev V (n : ℕ) := Fin (n+1) → ZMod 2
abbrev Fn (n : ℕ) := V n → ZMod 2
/-- the questions -/
def S (n : ℕ) : Finset (V n) := univ.filter fun s => s 0 = 1
/-- 1 if the bit is wrong, else 0 -/
def bad (a b : ZMod 2) : ℝ := if a = b then 0 else 1

lemma bad_nonneg (a b : ZMod 2) : 0 ≤ bad a b := by unfold bad; split_ifs <;> norm_num

lemma card_S (n : ℕ) : (S n).card = 2 ^ n := by
  classical
  let e : (Fin n → ZMod 2) → V n := fun t => Fin.cons 1 t
  have : S n = univ.image e := by
    ext s; simp only [S, e, mem_filter, mem_univ, true_and, mem_image]
    constructor
    · intro h; exact ⟨Fin.tail s, by rw [← h]; exact Fin.cons_self_tail s⟩
    · rintro ⟨t, rfl⟩; simp
  rw [this, card_image_of_injective _ (Fin.cons_right_injective _)]; simp

lemma flip_pair (a c : ZMod 2) (β : ℝ) :
    exp (-β * bad c a) + exp (-β * bad c (a + 1)) = 1 + exp (-β) := by
  have : c = a ∨ c = a + 1 := by revert a c; decide
  have ne : a ≠ a + 1 := by clear this; revert a; decide
  rcases this with rfl | rfl
  · simp [bad, ne]
  · simp [bad, ne.symm, add_comm]

/-- k independent bits, each guessed: the exact sum over all f -/
lemma weight {n : ℕ} (β : ℝ) (c : V n → ZMod 2) (u : V n → V n) (Z : Finset (V n)) :
    (∀ z ∈ Z, u z ∉ Z) →
    2 ^ Z.card * ∑ f : Fn n, ∏ z ∈ Z, exp (-β * bad (c z) (f z + f (u z)))
      = (1 + exp (-β)) ^ Z.card * 2 ^ Fintype.card (V n) := by
  classical
  induction Z using Finset.induction_on with
  | empty => intro _; simp [ZMod.card]
  | insert a Z ha ih =>
    intro h
    have ih := ih fun z hz hu => h z (mem_insert_of_mem hz) (mem_insert_of_mem hu)
    have ua : u a ≠ a := fun e => h a (mem_insert_self _ _) (by rw [e]; exact mem_insert_self _ _)
    set g : Fn n → ℝ := fun f => ∏ z ∈ Z, exp (-β * bad (c z) (f z + f (u z))) with hg
    set φ : Fn n → ℝ := fun f => exp (-β * bad (c a) (f a + f (u a))) with hφ
    let t : Fn n := Pi.single a 1
    have gt : ∀ f, g (f + t) = g f := fun f => by
      refine prod_congr rfl fun z hz => ?_
      have z1 : z ≠ a := fun e => ha (e ▸ hz)
      have z2 : u z ≠ a := fun e => h z (mem_insert_of_mem hz) (by rw [e]; exact mem_insert_self _ _)
      simp [t, Pi.single_eq_of_ne z1, Pi.single_eq_of_ne z2]
    have pt : ∀ f, φ f + φ (f + t) = 1 + exp (-β) := fun f => by
      have := flip_pair (f a + f (u a)) (c a) β
      simp only [hφ, t, Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne ua, add_zero]
      rw [← this]; congr 4; ring
    have two : 2 * ∑ f, φ f * g f = (1 + exp (-β)) * ∑ f, g f := by
      have e : ∑ f, φ (f + t) * g (f + t) = ∑ f, φ f * g f :=
        Equiv.sum_comp (Equiv.addRight t) (fun f => φ f * g f)
      calc 2 * ∑ f, φ f * g f = ∑ f, φ f * g f + ∑ f, φ (f + t) * g (f + t) := by rw [e]; ring
        _ = ∑ f, (1 + exp (-β)) * g f := by
            rw [← sum_add_distrib]; refine sum_congr rfl fun f _ => ?_
            rw [gt, ← add_mul, pt]
        _ = _ := by rw [mul_sum]
    rw [card_insert_of_notMem ha]
    have : ∑ f : Fn n, ∏ z ∈ insert a Z, exp (-β * bad (c z) (f z + f (u z))) = ∑ f, φ f * g f :=
      sum_congr rfl fun f _ => by rw [prod_insert ha]
    rw [this, pow_succ, pow_succ, mul_assoc, two]
    calc _ = (1 + exp (-β)) * (2 ^ Z.card * ∑ f, g f) := by ring
      _ = _ := by rw [ih]; ring

/-- One hidden state: among its questions with at most twice the mean error there are k that touch
k different strings on one side. -/
lemma choose_pairs {n k : ℕ} (hk : 2 * (k * k) ≤ 2 ^ n) (A : Finset (Fn n)) (y : V n → V n) (b : V n → ZMod 2) :
    ∃ (Z : Finset (V n)) (u : V n → V n) (c : V n → ZMod 2), Z.card = k ∧ (∀ z ∈ Z, u z ∉ Z) ∧
      ∀ z ∈ Z, 2 ^ n * ∑ f ∈ A, bad (c z) (f z + f (u z))
        ≤ 2 * ∑ s ∈ S n, ∑ f ∈ A, bad (b s) (f (y s) + f (y s + s)) := by
  classical
  set er : V n → ℝ := fun s => ∑ f ∈ A, bad (b s) (f (y s) + f (y s + s)) with her
  set E := ∑ s ∈ S n, er s with hE
  have er0 : ∀ s, 0 ≤ er s := fun s => sum_nonneg fun f _ => bad_nonneg _ _
  let G := (S n).filter fun s => 2 ^ n * er s ≤ 2 * E
  have half : 2 ^ n ≤ 2 * G.card := by
    by_contra hc; push Not at hc
    let B := (S n).filter fun s => ¬ 2 ^ n * er s ≤ 2 * E
    have cs : G.card + B.card = 2 ^ n := by rw [← card_S n]; exact card_filter_add_card_filter_not _
    have hB : 2 ^ n < 2 * B.card := by omega
    have B0 : B.Nonempty := card_pos.1 (by have := Nat.two_pow_pos n; omega)
    have s1 : (B.card : ℝ) * (2 * E) < 2 ^ n * ∑ s ∈ B, er s := by
      have := sum_lt_sum_of_nonempty (f := fun _ => 2 * E) (g := fun s => 2 ^ n * er s) B0
        fun s hs => not_le.1 (mem_filter.1 hs).2
      rwa [sum_const, nsmul_eq_mul, ← mul_sum] at this
    have s2 : ∑ s ∈ B, er s ≤ E := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun s _ _ => er0 s
    have E0 : 0 ≤ E := sum_nonneg fun s _ => er0 s
    have hB' : (2:ℝ) ^ n ≤ 2 * B.card := by exact_mod_cast hB.le
    have p : (0:ℝ) < 2 ^ n := by positivity
    nlinarith [mul_le_mul_of_nonneg_left s2 p.le, mul_le_mul_of_nonneg_right hB' E0]
  have two : ∀ a : ZMod 2, a + a = 0 := by decide
  have twoV : ∀ a : V n, a + a = 0 := fun a => funext fun i => two _
  have bits : ∀ a : ZMod 2, a ≠ 1 → a = 0 := by decide
  let z : V n → V n := fun s => if y s 0 = 1 then y s else y s + s
  let z' : V n → V n := fun s => z s + s
  have s0 : ∀ s ∈ G, s 0 = 1 := fun s hs => (mem_filter.1 (mem_filter.1 hs).1).2
  have z1 : ∀ s ∈ G, z s 0 = 1 := fun s hs => by
    by_cases h : y s 0 = 1
    · simp [z, h]
    · simp [z, bits _ h, s0 s hs]
  have z0 : ∀ s ∈ G, z' s 0 = 0 := fun s hs => by
    simp only [z', Pi.add_apply, z1 s hs, s0 s hs]; decide
  have val : ∀ s, ∀ f : Fn n, f (z s) + f (z' s) = f (y s) + f (y s + s) := fun s f => by
    by_cases h : y s 0 = 1
    · simp [z, z', h]
    · have : y s + s + s = y s := by rw [add_assoc, twoV, add_zero]
      simp only [z', z, h, if_false, this]; ring
  have prod : G.card ≤ (G.image z).card * (G.image z').card := by
    rw [← card_product]
    refine card_le_card_of_injOn (fun s => (z s, z' s)) ?_ ?_
    · intro s hs
      simp only [coe_product, Set.mem_prod, mem_coe]
      exact ⟨mem_image_of_mem z hs, mem_image_of_mem z' hs⟩
    · intro s _ t _ e
      simp only [Prod.mk.injEq] at e
      have h1 : z s + z' s = s := by simp only [z', ← add_assoc, twoV, zero_add]
      have h2 : z t + z' t = t := by simp only [z', ← add_assoc, twoV, zero_add]
      rw [← h1, ← h2, e.1, e.2]
  -- the same construction for either side
  have side : ∀ (p q : V n → V n) (d : ZMod 2), (∀ s ∈ G, p s 0 = d) → (∀ s ∈ G, q s 0 ≠ d) →
      (∀ s, ∀ f : Fn n, f (p s) + f (q s) = f (y s) + f (y s + s)) → k ≤ (G.image p).card →
      ∃ (Z : Finset (V n)) (u : V n → V n) (c : V n → ZMod 2), Z.card = k ∧ (∀ z ∈ Z, u z ∉ Z) ∧
      ∀ z ∈ Z, 2 ^ n * ∑ f ∈ A, bad (c z) (f z + f (u z)) ≤ 2 * E := by
    intro p q d hp hq hv hc
    obtain ⟨Z, hZ, cZ⟩ := exists_subset_card_eq hc
    have pre : ∀ w, ∃ s, w ∈ Z → s ∈ G ∧ p s = w := fun w => by
      by_cases hw : w ∈ Z
      · obtain ⟨s, hs, e⟩ := mem_image.1 (hZ hw); exact ⟨s, fun _ => ⟨hs, e⟩⟩
      · exact ⟨0, fun h => absurd h hw⟩
    choose σ hσ using pre
    refine ⟨Z, fun w => q (σ w), fun w => b (σ w), cZ, ?_, ?_⟩
    · intro w hw hu
      have := hp _ (hσ _ hu).1; rw [(hσ _ hu).2] at this
      exact hq _ (hσ w hw).1 this
    · intro w hw
      obtain ⟨hs, e⟩ := hσ w hw
      have : ∑ f ∈ A, bad (b (σ w)) (f w + f (q (σ w))) = er (σ w) :=
        sum_congr rfl fun f _ => by rw [← hv (σ w) f, e]
      rw [this]; exact (mem_filter.1 hs).2
  rcases le_or_gt k (G.image z).card with h | h
  · exact side z z' 1 z1 (fun s hs => by rw [z0 s hs]; decide) val h
  rcases le_or_gt k (G.image z').card with h' | h'
  · exact side z' z 0 z0 (fun s hs => by rw [z1 s hs]; decide) (fun s f => by rw [add_comm, val]) h'
  · have := Nat.mul_lt_mul'' h h'; omega

/-- **Hidden states needed with mean error ε.** For every β ≥ 0 and k with 2k² ≤ 2^n:
2^k · e^(−2βεk) ≤ |Λ| · (1+e^(−β))^k. The best β gives |Λ| ≥ 2^(k(1−h(2ε))), h the binary entropy. -/
theorem hidden_states_with_errors {n k : ℕ} {Λ : Type*} [Fintype Λ] (hk : 2 * (k * k) ≤ 2 ^ n)
    (st : Fn n → Λ) (y : Λ → V n → V n) (b : Λ → V n → ZMod 2) (ε β : ℝ) (hβ : 0 ≤ β)
    (err : ∑ f, ∑ s ∈ S n, bad (b (st f) s) (f (y (st f) s) + f (y (st f) s + s))
      ≤ ε * (2 ^ n * 2 ^ Fintype.card (V n))) :
    2 ^ k * exp (-β * (2 * ε * k)) ≤ Fintype.card Λ * (1 + exp (-β)) ^ k := by
  classical
  let A : Λ → Finset (Fn n) := fun l => univ.filter fun f => st f = l
  choose Z u c cZ hu hz using fun l => choose_pairs hk (A l) (y l) (b l)
  let w : Fn n → ℝ := fun f => ∑ z ∈ Z (st f), bad (c (st f) z) (f z + f (u (st f) z))
  have split : ∀ F : Fn n → ℝ, ∑ f, F f = ∑ l, ∑ f ∈ A l, F f := fun F =>
    (sum_fiberwise univ st F).symm
  have N : ∑ _f : Fn n, (1:ℝ) = 2 ^ Fintype.card (V n) := by simp [ZMod.card]
  set M : ℝ := 2 ^ Fintype.card (V n) with hM
  have M0 : 0 < M := by positivity
  have p : (0:ℝ) < 2 ^ n := by positivity
  -- mean number of wrong chosen bits
  have mean : ∑ f, w f ≤ 2 * ε * k * M := by
    have h1 : 2 ^ n * ∑ f, w f ≤ k * (2 * (ε * (2 ^ n * M))) := by
      calc 2 ^ n * ∑ f, w f
          = ∑ l, ∑ z ∈ Z l, 2 ^ n * ∑ f ∈ A l, bad (c l z) (f z + f (u l z)) := by
            rw [split, mul_sum]; refine sum_congr rfl fun l _ => ?_
            rw [← mul_sum, sum_comm]; congr 1
            refine sum_congr rfl fun f hf => ?_
            have : st f = l := (mem_filter.1 hf).2
            simp only [w, this]
        _ ≤ ∑ l, ∑ _z ∈ Z l, 2 * ∑ s ∈ S n, ∑ f ∈ A l, bad (b l s) (f (y l s) + f (y l s + s)) :=
            sum_le_sum fun l _ => sum_le_sum fun z h => hz l z h
        _ = k * (2 * ∑ f, ∑ s ∈ S n, bad (b (st f) s) (f (y (st f) s) + f (y (st f) s + s))) := by
            rw [split, mul_sum, mul_sum]; refine sum_congr rfl fun l _ => ?_
            rw [sum_const, cZ, nsmul_eq_mul, sum_comm]; congr 2
            refine sum_congr rfl fun f hf => ?_
            have : st f = l := (mem_filter.1 hf).2
            simp only [this]
        _ ≤ _ := by gcongr
    have h2 : 2 ^ n * ∑ f, w f ≤ 2 ^ n * (2 * ε * k * M) := by linarith [h1]
    exact le_of_mul_le_mul_left h2 p
  -- lower bound by the tangent of exp
  have low : exp (-β * (2 * ε * k)) * M ≤ ∑ f, exp (-β * w f) := by
    have t : ∀ f, exp (-β * (2 * ε * k)) * (1 + β * (2 * ε * k - w f)) ≤ exp (-β * w f) := fun f => by
      have := add_one_le_exp (β * (2 * ε * k - w f))
      calc _ ≤ exp (-β * (2 * ε * k)) * exp (β * (2 * ε * k - w f)) :=
            mul_le_mul_of_nonneg_left (by linarith) (exp_pos _).le
        _ = _ := by rw [← exp_add]; congr 1; ring
    refine le_trans ?_ (sum_le_sum fun f _ => t f)
    rw [← mul_sum]
    refine mul_le_mul_of_nonneg_left ?_ (exp_pos _).le
    rw [sum_add_distrib, ← mul_sum, sum_sub_distrib, N]
    have : ∑ _f : Fn n, 2 * ε * k = 2 * ε * k * M := by rw [← N, mul_sum]; simp
    rw [this]; nlinarith
  -- upper bound hidden state by hidden state
  have up : 2 ^ k * ∑ f, exp (-β * w f) ≤ Fintype.card Λ * ((1 + exp (-β)) ^ k * M) := by
    rw [split, mul_sum]
    calc _ ≤ ∑ _l : Λ, (1 + exp (-β)) ^ k * M := sum_le_sum fun l _ => by
          rw [hM, ← cZ l, ← weight β (c l) (u l) (Z l) (hu l)]
          refine mul_le_mul_of_nonneg_left ?_ (by positivity)
          calc ∑ f ∈ A l, exp (-β * w f)
              = ∑ f ∈ A l, ∏ z ∈ Z l, exp (-β * bad (c l z) (f z + f (u l z))) :=
                sum_congr rfl fun f hf => by
                  have : st f = l := (mem_filter.1 hf).2
                  simp only [w, this]; rw [mul_sum, exp_sum]
            _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) fun f _ _ =>
                prod_nonneg fun z _ => (exp_pos _).le
      _ = _ := by simp
  have fin := mul_le_mul_of_nonneg_left low (show (0:ℝ) ≤ 2 ^ k by positivity)
  refine le_of_mul_le_mul_right ?_ M0
  calc _ = 2 ^ k * (exp (-β * (2 * ε * k)) * M) := by ring
    _ ≤ _ := fin
    _ ≤ _ := up
    _ = _ := by ring

/-- One wrong bit in a hundred: still |Λ| ≥ 1.8^k for every k with 2k² ≤ 2^n. -/
theorem one_percent {n k : ℕ} {Λ : Type*} [Fintype Λ] (hk : 2 * (k * k) ≤ 2 ^ n)
    (st : Fn n → Λ) (y : Λ → V n → V n) (b : Λ → V n → ZMod 2)
    (err : ∑ f, ∑ s ∈ S n, bad (b (st f) s) (f (y (st f) s) + f (y (st f) s + s))
      ≤ 1 / 100 * (2 ^ n * 2 ^ Fintype.card (V n))) :
    (9 / 5 : ℝ) ^ k ≤ Fintype.card Λ := by
  have h := hidden_states_with_errors hk st y b (1 / 100) 4 (by norm_num) err
  have e1 : (23 / 25 : ℝ) ≤ exp (-(2 / 25)) := by linarith [add_one_le_exp (-(2 / 25) : ℝ)]
  have e2 : exp (-4) ≤ 1 / 50 := by
    have a : (2.7 : ℝ) ≤ exp 1 := by linarith [exp_one_gt_d9]
    have : (50 : ℝ) ≤ exp 4 := by
      calc (50:ℝ) ≤ 2.7 ^ 4 := by norm_num
        _ ≤ exp 1 ^ 4 := by gcongr
        _ = exp 4 := by rw [← exp_nat_mul]; norm_num
    rw [exp_neg, one_div]; exact inv_anti₀ (by norm_num) this
  have e3 : exp (-4 * (2 * (1 / 100) * k)) = exp (-(2 / 25)) ^ k := by
    rw [← exp_nat_mul]; congr 1; ring
  rw [e3, ← mul_pow] at h
  have q : (0:ℝ) < 1 + exp (-4) := by positivity
  have step : (9 / 5 : ℝ) * (1 + exp (-4)) ≤ 2 * exp (-(2 / 25)) := by linarith
  refine le_of_mul_le_mul_right ?_ (pow_pos q k)
  calc _ = ((9 / 5 : ℝ) * (1 + exp (-4))) ^ k := by rw [mul_pow]
    _ ≤ (2 * exp (-(2 / 25))) ^ k := by gcongr
    _ ≤ _ := h
end X5
#print axioms X5.hidden_states_with_errors
#print axioms X5.one_percent
