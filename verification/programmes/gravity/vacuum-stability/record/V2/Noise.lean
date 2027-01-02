import Mathlib
/- Lasting noise defeats every reversible medium.  States are x : ι → ZMod q (all stored values of a finite box or torus,
   both time slices).  One tick = any bijection of the state space, then each stored value is replaced, independently with
   probability ε, by a uniform one.  The rounded rule is one such bijection. -/
open Finset Real
namespace Noise
variable {ι : Type*} [Fintype ι] [DecidableEq ι] {q : ℕ} [NeZero q]
abbrev St (ι : Type*) (q : ℕ) := ι → ZMod q

/-- average over the value stored at `i` -/
noncomputable def avg (i : ι) (f : St ι q → ℝ) : St ι q → ℝ := fun x => (∑ c : ZMod q, f (x + Pi.single i c)) / q
noncomputable def noise (ε : ℝ) (i : ι) (f : St ι q → ℝ) : St ι q → ℝ := fun x => (1-ε) * f x + ε * avg i f x
noncomputable def avgL (l : List ι) (f : St ι q → ℝ) : St ι q → ℝ := l.foldr avg f
noncomputable def noiseL (ε : ℝ) (l : List ι) (f : St ι q → ℝ) : St ι q → ℝ := l.foldr (noise ε) f
noncomputable def Phi (f : St ι q → ℝ) : ℝ := ∑ x, f x * log (f x)
noncomputable def KL (f g : St ι q → ℝ) : ℝ := ∑ x, f x * log (f x / g x)

omit [Fintype ι] in
lemma qpos : (0:ℝ) < q := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne q)

omit [Fintype ι] in
lemma avg_pos (i : ι) {f : St ι q → ℝ} (h : ∀ x, 0 < f x) (x) : 0 < avg i f x :=
  div_pos (sum_pos (fun c _ => h _) univ_nonempty) (by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne q))

omit [Fintype ι] in
lemma avg_shift (i : ι) (f : St ι q → ℝ) (x) (c : ZMod q) : avg i f (x + Pi.single i c) = avg i f x := by
  unfold avg; congr 1
  rw [← Equiv.sum_comp (Equiv.addLeft c) (fun d : ZMod q => f (x + (Pi.single i d : St ι q)))]
  refine sum_congr rfl fun d _ => ?_
  rw [Equiv.coe_addLeft, Pi.single_add, add_assoc]

omit [Fintype ι] in
lemma avg_inv (i : ι) (g : St ι q → ℝ) (h : ∀ x c, g (x + Pi.single i c) = g x) : avg i g = g := by
  funext x; unfold avg; simp only [h, sum_const, card_univ, ZMod.card, nsmul_eq_mul]
  have : (q:ℝ) ≠ 0 := by exact_mod_cast NeZero.ne q
  field_simp

omit [Fintype ι] in
lemma avg_comm (i j : ι) (f : St ι q → ℝ) : avg i (avg j f) = avg j (avg i f) := by
  funext x; unfold avg; simp only [← sum_div]; congr 2
  rw [sum_comm]; refine sum_congr rfl fun c _ => sum_congr rfl fun d _ => ?_
  rw [add_right_comm]

omit [Fintype ι] in
lemma avg_noise (i j : ι) (ε : ℝ) (f : St ι q → ℝ) : avg i (noise ε j f) = noise ε j (avg i f) := by
  have h := congrFun (avg_comm i j f)
  funext x; unfold noise; rw [← h x]; unfold avg
  simp only [sum_add_distrib, ← mul_sum]; ring

lemma sum_shift (i : ι) (c : ZMod q) (f : St ι q → ℝ) : ∑ x, f (x + (Pi.single i c : St ι q)) = ∑ x, f x :=
  Equiv.sum_comp (Equiv.addRight (Pi.single i c : St ι q)) f

lemma sum_avg (i : ι) (f : St ι q → ℝ) : ∑ x, avg i f x = ∑ x, f x := by
  unfold avg; rw [← sum_div, sum_comm]; simp only [sum_shift, sum_const, card_univ, ZMod.card, nsmul_eq_mul]
  have : (q:ℝ) ≠ 0 := by exact_mod_cast NeZero.ne q
  field_simp

lemma sum_mul_inv (i : ι) (f g : St ι q → ℝ) (h : ∀ x c, g (x + Pi.single i c) = g x) :
    ∑ x, avg i f x * g x = ∑ x, f x * g x := by
  rw [← sum_avg i (fun x => f x * g x)]
  refine sum_congr rfl fun x _ => ?_
  unfold avg; simp only [h, ← sum_mul]; ring

/-- cost of forgetting one value -/
lemma KL_avg (i : ι) {f : St ι q → ℝ} (hf : ∀ x, 0 < f x) : KL f (avg i f) = Phi f - Phi (avg i f) := by
  unfold KL Phi
  rw [sum_mul_inv i f (fun x => log (avg i f x)) (fun x c => by rw [avg_shift]), ← sum_sub_distrib]
  refine sum_congr rfl fun x _ => ?_
  rw [log_div (hf x).ne' (avg_pos i hf x).ne']; ring

lemma KL_dpi (i : ι) {f g : St ι q → ℝ} (hf : ∀ x, 0 < f x) (hg : ∀ x, 0 < g x) : KL (avg i f) (avg i g) ≤ KL f g := by
  have key : ∀ x, avg i f x * log (avg i f x / avg i g x) ≤ avg i (fun x => f x * log (f x / g x)) x := by
    intro x
    have q0 : (0:ℝ) < q := by exact_mod_cast Nat.pos_of_ne_zero (NeZero.ne q)
    have F0 := avg_pos i hf x
    have G0 := avg_pos i hg x
    set F := avg i f x with hF
    set G := avg i g x with hG
    have term : ∀ c : ZMod q, f (x + Pi.single i c) * log (F / G) + (f (x + Pi.single i c) - g (x + Pi.single i c) * (F/G))
        ≤ f (x + Pi.single i c) * log (f (x + Pi.single i c) / g (x + Pi.single i c)) := by
      intro c
      have a := hf (x + Pi.single i c)
      have b := hg (x + Pi.single i c)
      generalize f (x + Pi.single i c) = u at *
      generalize g (x + Pi.single i c) = v at *
      have r0 : 0 < F / G := div_pos F0 G0
      have l := log_le_sub_one_of_pos (show 0 < v * (F/G) / u by positivity)
      have e : log (v * (F/G) / u) = log (F/G) - log (u / v) := by
        rw [log_div (by positivity) a.ne', log_mul b.ne' r0.ne', log_div a.ne' b.ne']; ring
      rw [e] at l
      have := mul_le_mul_of_nonneg_left l a.le
      have e2 : u * (v * (F/G) / u - 1) = v * (F/G) - u := by field_simp
      rw [e2] at this; nlinarith
    have s := sum_le_sum (fun c (_ : c ∈ (univ : Finset (ZMod q))) => term c)
    rw [sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul] at s
    have eF : ∑ c : ZMod q, f (x + Pi.single i c) = q * F := by rw [hF]; unfold avg; field_simp
    have eG : ∑ c : ZMod q, g (x + Pi.single i c) = q * G := by rw [hG]; unfold avg; field_simp
    rw [eF, eG] at s
    have z : (q:ℝ) * G * (F / G) = q * F := by field_simp
    rw [z, sub_self, add_zero] at s
    show F * log (F/G) ≤ (∑ c : ZMod q, _) / q
    rw [le_div_iff₀ q0]; linarith
  unfold KL
  calc _ ≤ ∑ x, avg i (fun x => f x * log (f x / g x)) x := sum_le_sum fun x _ => key x
    _ = _ := sum_avg i _

omit [Fintype ι] in
lemma avgL_pos (l : List ι) {f : St ι q → ℝ} (h : ∀ x, 0 < f x) : ∀ x, 0 < avgL l f x := by
  induction l with
  | nil => exact h
  | cons i l ih => exact fun x => avg_pos i ih x

omit [Fintype ι] in
lemma avg_avgL (i : ι) (l : List ι) (f : St ι q → ℝ) : avgL l (avg i f) = avg i (avgL l f) := by
  induction l with
  | nil => rfl
  | cons j l ih => show avg j (avgL l (avg i f)) = avg i (avg j (avgL l f)); rw [ih, avg_comm]

omit [Fintype ι] in
lemma avg_noiseL (ε : ℝ) (i : ι) (l : List ι) (f : St ι q → ℝ) : avg i (noiseL ε l f) = noiseL ε l (avg i f) := by
  induction l with
  | nil => rfl
  | cons j l ih => show avg i (noise ε j (noiseL ε l f)) = noise ε j (noiseL ε l (avg i f)); rw [avg_noise, ih]

/-- forgetting one value costs less after others are forgotten (strong subadditivity) -/
lemma ssa (i : ι) (l : List ι) {f : St ι q → ℝ} (hf : ∀ x, 0 < f x) :
    Phi (avgL l f) - Phi (avgL l (avg i f)) ≤ Phi f - Phi (avg i f) := by
  have d : ∀ l : List ι, KL (avgL l f) (avgL l (avg i f)) ≤ KL f (avg i f) := by
    intro l; induction l with
    | nil => exact le_rfl
    | cons j l ih => exact le_trans (KL_dpi j (avgL_pos l hf) (avgL_pos l (avg_pos i hf))) ih
  have := d l
  rw [KL_avg i hf, avg_avgL, KL_avg i (avgL_pos l hf)] at this
  rw [avg_avgL]; exact this

omit [Fintype ι] in
lemma noise_pos {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (i : ι) {f : St ι q → ℝ} (h : ∀ x, 0 < f x) (x) : 0 < noise ε i f x := by
  have a := h x; have b := avg_pos i h x
  unfold noise
  rcases eq_or_lt_of_le h0 with rfl | e
  · simpa using a
  · have := mul_pos e b; have := mul_nonneg (sub_nonneg.2 h1) a.le; linarith

omit [Fintype ι] in
lemma noiseL_pos {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (l : List ι) {f : St ι q → ℝ} (h : ∀ x, 0 < f x) : ∀ x, 0 < noiseL ε l f x := by
  induction l with
  | nil => exact h
  | cons i l ih => exact fun x => noise_pos h0 h1 i ih x

lemma Phi_noise {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (i : ι) {f : St ι q → ℝ} (h : ∀ x, 0 < f x) :
    Phi (noise ε i f) ≤ (1-ε) * Phi f + ε * Phi (avg i f) := by
  unfold Phi; rw [mul_sum, mul_sum, ← sum_add_distrib]
  refine sum_le_sum fun x _ => ?_
  have := Real.convexOn_mul_log.2 (Set.mem_Ici.2 (h x).le) (Set.mem_Ici.2 (avg_pos i h x).le) (sub_nonneg.2 h1) h0 (by ring)
  simpa [noise, smul_eq_mul] using this

/-- noise on every listed value removes at least the fraction ε of the order -/
theorem contract {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (l : List ι) : ∀ {f : St ι q → ℝ}, (∀ x, 0 < f x) →
    Phi (noiseL ε l f) ≤ (1-ε) * Phi f + ε * Phi (avgL l f) := by
  induction l with
  | nil => intro f _; show Phi f ≤ (1-ε) * Phi f + ε * Phi f; linarith
  | cons i l ih =>
    intro f hf
    have a := Phi_noise h0 h1 i (noiseL_pos h0 h1 l hf)
    rw [avg_noiseL] at a
    have b := ih hf
    have c := ih (avg_pos i hf)
    have s := ssa i l hf
    show Phi (noise ε i (noiseL ε l f)) ≤ (1-ε) * Phi f + ε * Phi (avg i (avgL l f))
    rw [← avg_avgL]
    have m1 := mul_le_mul_of_nonneg_left b (sub_nonneg.2 h1)
    have m2 := mul_le_mul_of_nonneg_left c h0
    have m3 := mul_le_mul_of_nonneg_left s (mul_nonneg h0 (sub_nonneg.2 h1))
    nlinarith

lemma sum_avgL (l : List ι) (f : St ι q → ℝ) : ∑ x, avgL l f x = ∑ x, f x := by
  induction l with
  | nil => rfl
  | cons i l ih => show ∑ x, avg i (avgL l f) x = _; rw [sum_avg, ih]

omit [Fintype ι] in
lemma avgL_shift (l : List ι) (f : St ι q → ℝ) (i : ι) (hi : i ∈ l) : ∀ x c, avgL l f (x + Pi.single i c) = avgL l f x := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    intro x c
    show avg j (avgL l f) _ = avg j (avgL l f) _
    rcases List.mem_cons.1 hi with rfl | h
    · exact avg_shift _ _ _ _
    · unfold avg; congr 1; refine sum_congr rfl fun d _ => ?_
      rw [add_right_comm, ih h]

lemma avgL_all (f : St ι q → ℝ) (h : ∑ x, f x = 1) (x) : avgL univ.toList f x = 1 / Fintype.card (St ι q) := by
  have c : ∀ x, avgL univ.toList f x = avgL univ.toList f 0 := by
    intro x
    have : ∀ s : Finset ι, avgL univ.toList f (∑ i ∈ s, Pi.single i (x i)) = avgL univ.toList f 0 := by
      intro s; induction s using Finset.induction_on with
      | empty => simp
      | insert i s hi ih => rw [sum_insert hi, add_comm, avgL_shift _ _ i (by simp), ih]
    have t := this univ
    rwa [Finset.univ_sum_single] at t
  have s := sum_avgL univ.toList f
  rw [h, sum_congr rfl (fun y _ => c y), sum_const, card_univ, nsmul_eq_mul] at s
  have n0 : (Fintype.card (St ι q) : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [c x, eq_div_iff n0]; linarith

/-- order left in a law: its distance (relative entropy) from the uniform law -/
noncomputable def order (f : St ι q → ℝ) : ℝ := Phi f + log (Fintype.card (St ι q))

theorem order_contract {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) {f : St ι q → ℝ} (hf : ∀ x, 0 < f x) (hs : ∑ x, f x = 1) :
    order (noiseL ε univ.toList f) ≤ (1-ε) * order f := by
  have a := contract h0 h1 univ.toList hf
  have n0 : (0:ℝ) < Fintype.card (St ι q) := by exact_mod_cast Fintype.card_pos
  have b : Phi (avgL univ.toList f) = - log (Fintype.card (St ι q)) := by
    unfold Phi; simp only [avgL_all f hs, sum_const, card_univ, nsmul_eq_mul]
    rw [one_div, log_inv]; field_simp
  rw [b] at a; unfold order; linarith

lemma sum_noiseL (ε : ℝ) (l : List ι) (f : St ι q → ℝ) : ∑ x, noiseL ε l f x = ∑ x, f x := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    show ∑ x, noise ε i (noiseL ε l f) x = _
    unfold noise; rw [sum_add_distrib, ← mul_sum, ← mul_sum, sum_avg, ih]; ring

/-- the noisy run: bijection `e t` at tick t, then noise -/
noncomputable def run (ε : ℝ) (e : ℕ → St ι q ≃ St ι q) (f : St ι q → ℝ) : ℕ → St ι q → ℝ
  | 0 => f
  | t+1 => noiseL ε univ.toList (fun x => run ε e f t (e t x))

theorem run_order {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (e : ℕ → St ι q ≃ St ι q) {f : St ι q → ℝ} (hf : ∀ x, 0 < f x)
    (hs : ∑ x, f x = 1) (t : ℕ) : (∀ x, 0 < run ε e f t x) ∧ ∑ x, run ε e f t x = 1 ∧
      order (run ε e f t) ≤ (1-ε)^t * order f := by
  induction t with
  | zero => exact ⟨hf, hs, by simp [run]⟩
  | succ t ih =>
    obtain ⟨p, s, o⟩ := ih
    have s' : ∑ x, run ε e f t (e t x) = 1 := by rw [Equiv.sum_comp (e t) (run ε e f t)]; exact s
    have o' : order (fun x => run ε e f t (e t x)) = order (run ε e f t) := by
      unfold order Phi; rw [Equiv.sum_comp (e t) (fun x => run ε e f t x * log (run ε e f t x))]
    refine ⟨noiseL_pos h0 h1 _ (fun x => p _), by show ∑ x, noiseL _ _ _ x = 1; rw [sum_noiseL, s'], ?_⟩
    have c := order_contract h0 h1 (f := fun x => run ε e f t (e t x)) (fun x => p _) s'
    rw [o'] at c
    calc _ ≤ (1-ε) * order (run ε e f t) := c
      _ ≤ (1-ε) * ((1-ε)^t * order f) := mul_le_mul_of_nonneg_left o (sub_nonneg.2 h1)
      _ = _ := by ring

lemma order_le {f : St ι q → ℝ} (hf : ∀ x, 0 < f x) (hs : ∑ x, f x = 1) : order f ≤ Fintype.card ι * log q := by
  have : Phi f ≤ 0 := by
    refine sum_nonpos fun x _ => mul_nonpos_of_nonneg_of_nonpos (hf x).le (log_nonpos (hf x).le ?_)
    rw [← hs]; exact single_le_sum (fun y _ => (hf y).le) (mem_univ x)
  unfold order; rw [Fintype.card_fun, ZMod.card]; push_cast; rw [log_pow]; linarith

/-- distance to uniform in total variation (sum of absolute differences) -/
lemma tv_le {f : St ι q → ℝ} (hf : ∀ x, 0 < f x) (hs : ∑ x, f x = 1) :
    ∑ x, |f x - 1 / Fintype.card (St ι q)| ≤ 2 * √(order f) := by
  have n0 : (0:ℝ) < Fintype.card (St ι q) := by exact_mod_cast Fintype.card_pos
  set u : ℝ := 1 / Fintype.card (St ι q) with hu
  have u0 : 0 < u := by positivity
  have su : ∑ _x : St ι q, u = 1 := by rw [sum_const, card_univ, nsmul_eq_mul, hu]; field_simp
  have h : ∑ x, (√(f x) - √u)^2 ≤ order f := by
    have e : order f = ∑ x, f x * (log (f x) - log u) := by
      unfold order Phi; simp only [mul_sub]; rw [sum_sub_distrib, ← sum_mul, hs, hu, one_div, log_inv]; ring
    have z : ∑ x, (√(f x) - √u)^2 = ∑ x, (2 * f x - 2 * (√(f x) * √u)) + (∑ _x : St ι q, u - ∑ x, f x) := by
      rw [← sum_sub_distrib, ← sum_add_distrib]; refine sum_congr rfl fun x _ => ?_
      have := sq_sqrt (hf x).le; have := sq_sqrt u0.le; nlinarith
    rw [z, su, hs, e, sub_self, add_zero]
    refine sum_le_sum fun x _ => ?_
    have a := sqrt_pos.2 (hf x); have b := sqrt_pos.2 u0
    have l := log_le_sub_one_of_pos (div_pos b a)
    rw [log_div b.ne' a.ne', log_sqrt (hf x).le, log_sqrt u0.le] at l
    have m := mul_le_mul_of_nonneg_left l (hf x).le
    have e2 : f x * (√u / √(f x) - 1) = √(f x) * √u - f x := by
      have := mul_self_sqrt (hf x).le
      field_simp; nlinarith
    rw [e2] at m; nlinarith
  have cs := sum_mul_sq_le_sq_mul_sq univ (fun x => |√(f x) - √u|) (fun x => √(f x) + √u)
  have p : ∀ x, |f x - u| = |√(f x) - √u| * (√(f x) + √u) := by
    intro x
    have a := sqrt_nonneg (f x); have b := sqrt_nonneg u
    rw [← abs_of_nonneg (add_nonneg a b), ← abs_mul]; congr 1
    have := mul_self_sqrt (hf x).le; have := mul_self_sqrt u0.le; nlinarith
  have k : ∑ x, (√(f x) + √u)^2 ≤ 4 := by
    calc _ ≤ ∑ x, (2 * f x + 2 * u) := sum_le_sum fun x _ => by
          have := sq_sqrt (hf x).le; have := sq_sqrt u0.le; nlinarith [sq_nonneg (√(f x) - √u)]
      _ = 4 := by rw [sum_add_distrib, ← mul_sum, ← mul_sum, hs, su]; norm_num
  simp only [sq_abs] at cs
  rw [sum_congr rfl fun x _ => p x]
  have H0 : 0 ≤ ∑ x, (√(f x) - √u)^2 := sum_nonneg fun x _ => sq_nonneg _
  have fin : (∑ x, |√(f x) - √u| * (√(f x) + √u))^2 ≤ (2 * √(order f))^2 := by
    rw [mul_pow, sq_sqrt (le_trans H0 h)]; nlinarith
  exact abs_le_of_sq_le_sq' fin (by positivity) |>.2

/-- **No design survives lasting noise.** Two messages prepared as any two laws f, g on N stored values, run through any
sequence of bijections with noise rate ε per value per tick, differ after t ticks by at most 4√((1-ε)^t N log q). -/
theorem lost {ε : ℝ} (h0 : 0 ≤ ε) (h1 : ε ≤ 1) (e : ℕ → St ι q ≃ St ι q) {f g : St ι q → ℝ} (hf : ∀ x, 0 < f x)
    (hg : ∀ x, 0 < g x) (sf : ∑ x, f x = 1) (sg : ∑ x, g x = 1) (t : ℕ) :
    ∑ x, |run ε e f t x - run ε e g t x| ≤ 4 * √((1-ε)^t * (Fintype.card ι * log q)) := by
  obtain ⟨pf, tf, cf⟩ := run_order h0 h1 e hf sf t
  obtain ⟨pg, tg, cg⟩ := run_order h0 h1 e hg sg t
  have w := pow_nonneg (sub_nonneg.2 h1) t
  have a := le_trans (tv_le pf tf) (mul_le_mul_of_nonneg_left (sqrt_le_sqrt (le_trans cf (mul_le_mul_of_nonneg_left (order_le hf sf) w))) (by norm_num))
  have b := le_trans (tv_le pg tg) (mul_le_mul_of_nonneg_left (sqrt_le_sqrt (le_trans cg (mul_le_mul_of_nonneg_left (order_le hg sg) w))) (by norm_num))
  calc _ ≤ ∑ x, (|run ε e f t x - 1 / Fintype.card (St ι q)| + |run ε e g t x - 1 / Fintype.card (St ι q)|) :=
        sum_le_sum fun x _ => by
          have := abs_sub_le (run ε e f t x) (1 / Fintype.card (St ι q) : ℝ) (run ε e g t x)
          rwa [abs_sub_comm (1 / Fintype.card (St ι q) : ℝ)] at this
    _ ≤ _ := by rw [sum_add_distrib]; linarith
end Noise
#print axioms Noise.contract
#print axioms Noise.lost
