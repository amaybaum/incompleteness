import Mathlib.Data.Real.Basic
import Mathlib.Data.EReal.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Order.LiminfLimsup
import Mathlib.Order.Filter.AtTopBot.Archimedean
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Algebra.Order.Floor.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
/-!
# Does a bound on energy bound the number of records?

**Circuit.**  Three registers (source, memory, actuator), each a row of binary channels, pass their contents round in a circle.
Message `i` is one pulse in channel `i`.  In each round the memory is read by three sensors per channel, of which at most
one may be wrong.  An occupied channel costs `cost i`, an empty one nothing; sensors, wiring, empty channels and the vote are not charged.

* `reuse` : in every round `r` the vote gives the message, the actuator receives it, and the circuit returns to its start.
* `distinct` : different messages are different pulses.   `conserve`, `pulseBudget` : the energy is constant in time.
* `unitFamily` : for every `n` there are `n` messages, each of energy 1 at all times.
* `cap_iff` : the number of messages of cost at most `B` is bounded exactly if only finitely many channels cost at most `B`.

**Signals.**  A signal is a real sequence `x` with `∑ w i * x i ^ 2 ≤ E`, where `0 < w0 ≤ w i`.  Every such signal can be
prepared.  A reading adds an unknown error `e` with `∑ e i ^ 2 ≤ δ ^ 2`.  A code is a finite set of signals.

* `readable_iff` : one decoder reads every word of a code under every allowed error exactly if any two words have squared
  distance above `4 δ ^ 2`.
* `finite_iff` : the sizes of the codes are bounded exactly if some `c > E / (2 δ ^ 2)` has `c ≤ w i` for all large `i`.
* `finite_iff_liminf` : the same as `E / (2 δ ^ 2) < liminf w`.
* `finite_iff_readable` : the same for codes that some decoder reads without error.
* `limit_price_unbounded` : equality is on the unbounded side, though every single channel then costs more than the limit.

Not stated: that a physical system has these channels, prices or errors; a price for installed channels; the largest code
size; that one decoder serves infinitely many messages; faults of the stored state.
-/
open Finset Filter
namespace RecordingEnergy

section circuit
abbrev Word := ℕ → Bool
def pulse (i : ℕ) : Word := fun j => decide (i = j)
def blank : Word := fun _ => false

structure Circuit where
  source : Word
  memory : Word
  actuator : Word

def tick (s : Circuit) : Circuit := ⟨s.actuator, s.source, s.memory⟩
def start (i : ℕ) : Circuit := ⟨pulse i, blank, blank⟩
def run (s : Circuit) : ℕ → Circuit
  | 0 => s
  | t + 1 => tick (run s t)

theorem cycle (s : Circuit) (r : ℕ) : run s (3 * r) = s := by
  induction r with
  | zero => rfl
  | succ r ih => rw [Nat.mul_succ]; simp only [run, ih]; rfl

/-- at least two of the three readings `a b c` are right -/
def good (x a b c : Bool) : Prop := (a = x ∧ b = x) ∨ (a = x ∧ c = x) ∨ (b = x ∧ c = x)
def vote (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)
theorem recover (x a b c : Bool) (h : good x a b c) : vote a b c = x := by
  revert x a b c; unfold good vote; decide

/-- **Reuse without wear.**  Round `r`: the vote gives the pulse, the actuator gets it, the circuit is back at its start. -/
theorem reuse (i r : ℕ) (a b c : Word) (h : ∀ j, good ((run (start i) (3 * r + 1)).memory j) (a j) (b j) (c j)) :
    (fun j => vote (a j) (b j) (c j)) = pulse i ∧ run (start i) (3 * r + 2) = ⟨blank, blank, pulse i⟩ ∧
      run (start i) (3 * r + 3) = start i := by
  simp only [run, cycle] at h ⊢
  exact ⟨funext fun j => recover _ _ _ _ (h j), rfl, rfl⟩

theorem distinct {i k : ℕ} (h : pulse i = pulse k) : i = k := by simpa [pulse] using congrFun h k

/-- cost of the occupied channels among the first `n` of one register -/
def load (cost : ℕ → ℕ) (n : ℕ) (u : Word) : ℕ := ∑ j ∈ range n, if u j then cost j else 0
/-- energy in the first `n` channels of the three registers -/
def energy (cost : ℕ → ℕ) (s : Circuit) (n : ℕ) : ℕ := load cost n s.source + load cost n s.memory + load cost n s.actuator

theorem conserve (cost : ℕ → ℕ) (s : Circuit) (n : ℕ) : energy cost (tick s) n = energy cost s n := by
  simp only [energy, tick]; omega

theorem pulseBudget (cost : ℕ → ℕ) (i n t : ℕ) : energy cost (run (start i) t) n = if i < n then cost i else 0 := by
  induction t with
  | succ t ih => rw [run, conserve, ih]
  | zero => simp [energy, load, run, start, pulse, blank]

/-- **Any number of messages at energy 1.** -/
theorem unitFamily (n : ℕ) : ∃ L : List ℕ, L.Nodup ∧ L.length = n ∧ ∀ i ∈ L, ∀ t, energy (fun _ => 1) (run (start i) t) n = 1 :=
  ⟨List.range n, List.nodup_range, List.length_range, fun i hi t => by rw [pulseBudget, if_pos (List.mem_range.1 hi)]⟩

theorem cap_iff (cost : ℕ → ℕ) (B : ℕ) :
    (∃ K, ∀ L : List ℕ, L.Nodup → (∀ i ∈ L, cost i ≤ B) → L.length ≤ K) ↔ ∃ N, ∀ i, cost i ≤ B → i < N := by
  constructor
  · rintro ⟨K, cap⟩
    by_contra h; push Not at h
    have inf : {i | cost i ≤ B}.Infinite := Set.infinite_of_not_bddAbove fun ⟨M, hM⟩ => by
      obtain ⟨i, hi, l⟩ := h (M + 1)
      have := hM hi; omega
    obtain ⟨s, hs, c⟩ := inf.exists_subset_card_eq (K + 1)
    have := cap s.toList s.nodup_toList fun i hi => hs (by simpa using hi)
    simp [c] at this
  · rintro ⟨N, cut⟩
    refine ⟨N, fun L nd hL => ?_⟩
    have : L ⊆ List.range N := fun i hi => List.mem_range.2 (cut i (hL i hi))
    simpa using nd.length_le_of_subset this
end circuit

section signals
/-- signals of energy at most `E` -/
def Allowed (w : ℕ → ℝ) (E : ℝ) (x : ℕ → ℝ) : Prop := Summable (fun i => w i * x i ^ 2) ∧ ∑' i, w i * x i ^ 2 ≤ E
/-- a finite set of allowed signals, any two at squared distance above `4 δ ^ 2` -/
def Code (w : ℕ → ℝ) (E δ : ℝ) (C : Finset (ℕ → ℝ)) : Prop :=
  (∀ x ∈ C, Allowed w E x) ∧ ∀ x ∈ C, ∀ y ∈ C, x ≠ y → 4 * δ ^ 2 < ∑' i, (x i - y i) ^ 2
/-- errors of size at most `δ` -/
def Error (δ : ℝ) (e : ℕ → ℝ) : Prop := Summable (fun i => e i ^ 2) ∧ ∑' i, e i ^ 2 ≤ δ ^ 2
/-- one decoder names every word of `C` whatever the error -/
def Readable (δ : ℝ) (C : Finset (ℕ → ℝ)) : Prop :=
  ∃ dec : (ℕ → ℝ) → (ℕ → ℝ), ∀ x ∈ C, ∀ e, Error δ e → dec (fun i => x i + e i) = x

variable {w : ℕ → ℝ} {w0 E δ : ℝ}

theorem square_summable (p : 0 < w0) (h0 : ∀ i, w0 ≤ w i) {x : ℕ → ℝ} (h : Allowed w E x) : Summable fun i => x i ^ 2 :=
  (h.1.mul_left w0⁻¹).of_nonneg_of_le (fun i => sq_nonneg _) fun i => by
    rw [← mul_assoc, inv_mul_eq_div]
    exact le_mul_of_one_le_left (sq_nonneg _) ((one_le_div p).2 (h0 i))

theorem diff_summable {x y : ℕ → ℝ} (hx : Summable fun i => x i ^ 2) (hy : Summable fun i => y i ^ 2) :
    Summable fun i => (x i - y i) ^ 2 :=
  ((hx.mul_left 2).add (hy.mul_left 2)).of_nonneg_of_le (fun i => sq_nonneg _) fun i => by nlinarith [sq_nonneg (x i + y i)]

/-- **What separation means.** -/
theorem readable_iff (C : Finset (ℕ → ℝ)) (sq : ∀ x ∈ C, Summable fun i => x i ^ 2) :
    Readable δ C ↔ ∀ x ∈ C, ∀ y ∈ C, x ≠ y → 4 * δ ^ 2 < ∑' i, (x i - y i) ^ 2 := by
  constructor
  · rintro ⟨dec, ok⟩ x hx y hy ne
    by_contra hn; push Not at hn
    have s := diff_summable (sq x hx) (sq y hy)
    have half (r : ℝ) (hr : r ^ 2 = 1 / 4) : Error δ fun i => r * (x i - y i) := by
      simp only [Error, mul_pow, hr, tsum_mul_left]
      exact ⟨s.mul_left _, by linarith⟩
    have a := ok x hx _ (half (-1/2) (by norm_num))
    have b := ok y hy _ (half (1/2) (by norm_num))
    refine ne (a.symm.trans (Eq.trans (congrArg dec (funext fun i => ?_)) b))
    ring
  · intro sep
    classical
    refine ⟨fun z => if h : ∃ x ∈ C, ∃ e, Error δ e ∧ z = fun i => x i + e i then h.choose else z, fun x hx e he => ?_⟩
    have h : ∃ y ∈ C, ∃ f, Error δ f ∧ (fun i => x i + e i) = fun i => y i + f i := ⟨x, hx, e, he, rfl⟩
    beta_reduce; rw [dif_pos h]
    obtain ⟨hy, f, hf, eq⟩ := h.choose_spec
    by_contra ne
    refine (sep _ hx _ hy (Ne.symm ne)).not_ge ?_
    have p (i : ℕ) : (x i - h.choose i) ^ 2 ≤ 2 * f i ^ 2 + 2 * e i ^ 2 := by
      have : x i - h.choose i = f i - e i := by linarith [congrFun eq i]
      rw [this]; nlinarith [sq_nonneg (f i + e i)]
    calc _ ≤ ∑' i, (2 * f i ^ 2 + 2 * e i ^ 2) :=
          (diff_summable (sq _ hx) (sq _ hy)).tsum_le_tsum p ((hf.1.mul_left 2).add (he.1.mul_left 2))
      _ = 2 * ∑' i, f i ^ 2 + 2 * ∑' i, e i ^ 2 := by
          rw [(hf.1.mul_left 2).tsum_add (he.1.mul_left 2), tsum_mul_left, tsum_mul_left]
      _ ≤ 4 * δ ^ 2 := by linarith [hf.2, he.2]

/-- **Unbounded side.**  If every price above `E / (2 δ ^ 2)` is undercut by infinitely many channels, there are codes of every size. -/
theorem large_codes (hE : 0 < E) (hδ : 0 < δ) (h : ∀ c, E / (2 * δ ^ 2) < c → ∃ᶠ i in atTop, w i < c) (n : ℕ) :
    ∃ C, Code w E δ C ∧ C.card = n + 2 := by
  -- k = n + 2 words on k channels cheaper than c, where W < c < W k / (k - 1)
  set W := E / (2 * δ ^ 2) with hW
  have Wp : 0 < W := by positivity
  have np : (0:ℝ) < n + 1 := by positivity
  set c := W * (1 + 1 / (2 * (n + 1))) with hc
  have cp : 0 < c := by positivity
  have Wc : W < c := by rw [hc]; exact lt_mul_of_one_lt_right Wp (by simp; positivity)
  have cW : c * (n + 1) < W * (n + 2) := by
    rw [hc]; field_simp; nlinarith
  obtain ⟨s, hs, sc⟩ := (Nat.frequently_atTop_iff_infinite.1 (h c Wc)).exists_subset_card_eq (n + 2)
  obtain ⟨a, ap, ha⟩ : ∃ a : ℝ, 0 < a ∧ a ^ 2 * (c * (n + 1)) = E * (n + 2) :=
    ⟨√(E * (n + 2) / (c * (n + 1))), by positivity, by rw [Real.sq_sqrt (by positivity)]; field_simp⟩
  have big : 2 * δ ^ 2 < a ^ 2 := by
    have e : W * (2 * δ ^ 2) = E := by rw [hW]; field_simp
    have : 2 * δ ^ 2 * (c * (n + 1)) < a ^ 2 * (c * (n + 1)) := by
      rw [ha]
      calc _ < 2 * δ ^ 2 * (W * (n + 2)) := mul_lt_mul_of_pos_left cW (by positivity)
        _ = _ := by rw [← e]; ring
    exact lt_of_mul_lt_mul_right this (by positivity)
  let x : ℕ → ℕ → ℝ := fun j i => if i ∈ s then a * ((if i = j then 1 else 0) - 1 / (n + 2)) else 0
  have energy (j) (hj : j ∈ s) : Allowed w E (x j) := by
    have z (i) (hi : i ∉ s) : w i * x j i ^ 2 = 0 := by simp [x, hi]
    refine ⟨summable_of_ne_finset_zero (s := s) z, ?_⟩
    rw [tsum_eq_sum z]
    calc _ ≤ ∑ i ∈ s, c * (a ^ 2 * ((if i = j then (1 - 2 / (n + 2 : ℝ)) else 0) + (1 / (n + 2 : ℝ)) ^ 2)) := sum_le_sum fun i hi => by
          refine (mul_le_mul_of_nonneg_right (le_of_lt (hs hi)) (sq_nonneg _)).trans (le_of_eq ?_)
          simp only [x, hi, if_true]; split_ifs <;> ring
      _ = (a ^ 2 * (c * (n + 1))) / (n + 2) := by
          rw [← mul_sum, ← mul_sum, sum_add_distrib, sum_ite_eq' s j, if_pos hj, sum_const, sc, nsmul_eq_mul]
          push_cast; field_simp; ring
      _ = E := by rw [ha]; field_simp
  have far (j) (hj : j ∈ s) (k) (hk : k ∈ s) (ne : j ≠ k) : ∑' i, (x j i - x k i) ^ 2 = 2 * a ^ 2 := by
    rw [tsum_eq_sum (s := s) fun i hi => by simp [x, hi]]
    calc _ = ∑ i ∈ s, ((if i = j then a ^ 2 else 0) + if i = k then a ^ 2 else 0) := sum_congr rfl fun i hi => by
          simp only [x, hi, if_true]
          by_cases p : i = j
          · subst p; simp [ne]; ring
          · by_cases q : i = k
            · subst q; simp [p]; ring
            · simp [p, q]
      _ = _ := by rw [sum_add_distrib, sum_ite_eq' s j, sum_ite_eq' s k, if_pos hj, if_pos hk]; ring
  have inj : Set.InjOn x s := fun j hj k hk e => by
    by_contra ne
    have := far j hj k hk ne
    rw [e] at this; simp at this; exact ap.ne' this
  classical
  refine ⟨s.image x, ⟨fun y hy => ?_, fun y hy z hz ne => ?_⟩, by rw [card_image_of_injOn inj, sc]⟩
  · obtain ⟨j, hj, rfl⟩ := mem_image.1 hy; exact energy j hj
  · obtain ⟨j, hj, rfl⟩ := mem_image.1 hy
    obtain ⟨k, hk, rfl⟩ := mem_image.1 hz
    rw [far j hj k hk fun e => ne (e ▸ rfl)]; linarith

/-- Words with nearly equal first `N` coordinates: at most `1 + 2 r / g` of them, `r` the bound on what is left of a word. -/
theorem cell_card (T : Finset (ℕ → ℝ)) (N : ℕ) (r g : ℝ) (gp : 0 < g) (sq : ∀ x ∈ T, Summable fun i => x i ^ 2)
    (tail : ∀ x ∈ T, ∑' i, x (i + N) ^ 2 ≤ r) (rn : 0 ≤ r)
    (sep : ∀ x ∈ T, ∀ y ∈ T, x ≠ y → 2 * r + g ≤ ∑' i, (x (i + N) - y (i + N)) ^ 2) :
    (T.card : ℝ) ≤ 1 + 2 * r / g := by
  classical
  rcases T.eq_empty_or_nonempty with rfl | ne
  · simp only [card_empty, Nat.cast_zero]; positivity
  have m : (0:ℝ) < T.card := by exact_mod_cast ne.card_pos
  have st (x) (hx : x ∈ T) : Summable fun i => x (i + N) ^ 2 := (summable_nat_add_iff (f := fun i => x i ^ 2) N).2 (sq x hx)
  have sd (x) (hx : x ∈ T) (y) (hy : y ∈ T) : Summable fun i => (x (i + N) - y (i + N)) ^ 2 := diff_summable (st x hx) (st y hy)
  have low : T.card * ((T.card - 1) * (2 * r + g)) ≤ ∑ x ∈ T, ∑ y ∈ T, ∑' i, (x (i + N) - y (i + N)) ^ 2 := by
    rw [← nsmul_eq_mul]
    refine card_nsmul_le_sum _ _ _ fun x hx => ?_
    rw [← sum_erase_add _ _ hx]
    have := card_nsmul_le_sum (T.erase x) (fun y => ∑' i, (x (i + N) - y (i + N)) ^ 2) (2 * r + g) fun y hy =>
      sep x hx y (mem_of_mem_erase hy) (ne_of_mem_erase hy).symm
    rw [nsmul_eq_mul, card_erase_of_mem hx, Nat.cast_sub ne.card_pos, Nat.cast_one] at this
    simpa using this
  have up : ∑ x ∈ T, ∑ y ∈ T, ∑' i, (x (i + N) - y (i + N)) ^ 2 ≤ 2 * T.card * (T.card * r) := by
    calc _ = ∑' i, ∑ x ∈ T, ∑ y ∈ T, (x (i + N) - y (i + N)) ^ 2 := by
          rw [Summable.tsum_finsetSum fun x hx => summable_sum fun y hy => sd x hx y hy]
          exact sum_congr rfl fun x hx => (Summable.tsum_finsetSum fun y hy => sd x hx y hy).symm
      _ ≤ ∑' i, 2 * T.card * ∑ x ∈ T, x (i + N) ^ 2 := by
          refine Summable.tsum_le_tsum (fun i => ?_) (summable_sum fun x hx => summable_sum fun y hy => sd x hx y hy)
            ((summable_sum fun x hx => st x hx).mul_left _)
          have : ∑ x ∈ T, ∑ y ∈ T, (x (i + N) - y (i + N)) ^ 2 =
              2 * T.card * ∑ x ∈ T, x (i + N) ^ 2 - 2 * (∑ x ∈ T, x (i + N)) ^ 2 := by
            simp only [sub_sq, sum_add_distrib, sum_sub_distrib, sum_const, nsmul_eq_mul, ← mul_sum, ← sum_mul]; ring
          rw [this]; linarith [sq_nonneg (∑ x ∈ T, x (i + N))]
      _ = 2 * T.card * ∑ x ∈ T, ∑' i, x (i + N) ^ 2 := by rw [tsum_mul_left, Summable.tsum_finsetSum st]
      _ ≤ _ := by
          refine mul_le_mul_of_nonneg_left ?_ (by positivity)
          rw [← nsmul_eq_mul]; exact sum_le_card_nsmul _ _ _ tail
  have key : (T.card - 1) * (2 * r + g) ≤ 2 * T.card * r := by
    refine le_of_mul_le_mul_left (low.trans (up.trans (le_of_eq ?_))) m; ring
  rw [← sub_le_iff_le_add', le_div_iff₀ gp]; linarith

/-- **Bounded side.** -/
theorem bounded (p : 0 < w0) (h0 : ∀ i, w0 ≤ w i) (hE : 0 < E) (hδ : 0 < δ) {c : ℝ} (hc : E / (2 * δ ^ 2) < c)
    (ev : ∀ᶠ i in atTop, c ≤ w i) : ∃ B, ∀ C, Code w E δ C → C.card ≤ B := by
  classical
  obtain ⟨N, hN⟩ := eventually_atTop.1 ev
  have cp : 0 < c := lt_trans (by positivity) hc
  set r := E / c with hr
  have rs : r < 2 * δ ^ 2 := by rw [hr, div_lt_comm₀ cp (by positivity)]; exact hc
  set g := 2 * δ ^ 2 - r with hg
  have gp : 0 < g := by linarith
  -- cells of side d in the first N coordinates
  set d := min 1 (g / (N + 1)) with hd
  have dp : 0 < d := lt_min one_pos (by positivity)
  have dN : N * d ^ 2 ≤ g := by
    have a : d ^ 2 ≤ g / (N + 1) := by
      have := min_le_left 1 (g / (N + 1 : ℝ)); have := min_le_right 1 (g / (N + 1 : ℝ)); nlinarith
    have b := (le_div_iff₀ (by positivity : (0:ℝ) < N + 1)).1 a
    nlinarith [sq_nonneg d]
  set K := ⌈(E / w0 + 1) / d⌉ + 1 with hK
  let cell : (ℕ → ℝ) → Fin N → ℤ := fun x i => ⌊x i / d⌋
  let box : Finset (Fin N → ℤ) := Fintype.piFinset fun _ => Icc (-K) K
  refine ⟨⌊1 + 2 * r / g⌋₊ * box.card, fun C ⟨al, sep⟩ => ?_⟩
  have sq (x) (hx : x ∈ C) := square_summable p h0 (al x hx)
  have wn (i) (x : ℕ → ℝ) : 0 ≤ w i * x i ^ 2 := mul_nonneg (p.le.trans (h0 i)) (sq_nonneg _)
  have inbox (x) (hx : x ∈ C) : cell x ∈ box := by
    refine Fintype.mem_piFinset.2 fun i => mem_Icc.2 ?_
    have a : w0 * x i ^ 2 ≤ E := (mul_le_mul_of_nonneg_right (h0 i) (sq_nonneg _)).trans
      (((al x hx).1.le_tsum i.1 fun j _ => wn j x).trans (al x hx).2)
    have b : x i ^ 2 ≤ E / w0 := (le_div_iff₀' p).2 a
    have b' : |x i| ≤ E / w0 + 1 := abs_le.2 ⟨by nlinarith, by nlinarith⟩
    have e : |x i / d| ≤ (E / w0 + 1) / d := by rw [abs_div, abs_of_pos dp]; gcongr
    obtain ⟨l, u⟩ := abs_le.1 (e.trans (Int.le_ceil _))
    constructor
    · refine Int.le_floor.2 ?_; rw [hK]; push_cast; linarith
    · refine Int.floor_le_iff.2 ?_; rw [hK]; push_cast; linarith
  refine (card_le_mul_card_image (f := cell) C _ fun b _ => ?_).trans
    (Nat.mul_le_mul_left _ (card_le_card (image_subset_iff.2 inbox)))
  refine Nat.le_floor (cell_card _ N r g gp (fun x hx => sq x (mem_filter.1 hx).1) (fun x hx => ?_) (by positivity) fun x hx y hy ne => ?_)
  · have hx := (mem_filter.1 hx).1
    have s := (summable_nat_add_iff N).2 (sq x hx)
    have sw := (summable_nat_add_iff N).2 (al x hx).1
    rw [hr, le_div_iff₀' cp, ← tsum_mul_left]
    refine (Summable.tsum_le_tsum (fun i => mul_le_mul_of_nonneg_right (hN _ (Nat.le_add_left N i)) (sq_nonneg _))
      (s.mul_left c) sw).trans (le_trans ?_ (al x hx).2)
    rw [← (al x hx).1.sum_add_tsum_nat_add N]
    exact le_add_of_nonneg_left (sum_nonneg fun i _ => wn i x)
  · obtain ⟨hx, cx⟩ := mem_filter.1 hx
    obtain ⟨hy, cy⟩ := mem_filter.1 hy
    have full := sep x hx y hy ne
    rw [← (diff_summable (sq x hx) (sq y hy)).sum_add_tsum_nat_add N] at full
    have head : ∑ i ∈ range N, (x i - y i) ^ 2 ≤ g := by
      refine (sum_le_card_nsmul _ _ (d ^ 2) fun i hi => ?_).trans (by simpa using dN)
      have f : ⌊x i / d⌋ = ⌊y i / d⌋ := congrFun (cx.trans cy.symm) ⟨i, mem_range.1 hi⟩
      have q := Int.abs_sub_lt_one_of_floor_eq_floor f
      rw [← sub_div, abs_div, abs_of_pos dp, div_lt_one dp] at q
      exact sq_le_sq' (by linarith [(abs_lt.1 q).1]) (abs_lt.1 q).2.le
    linarith

/-- **Sharp threshold.** -/
theorem finite_iff (p : 0 < w0) (h0 : ∀ i, w0 ≤ w i) (hE : 0 < E) (hδ : 0 < δ) :
    (∃ B, ∀ C, Code w E δ C → C.card ≤ B) ↔ ∃ c, E / (2 * δ ^ 2) < c ∧ ∀ᶠ i in atTop, c ≤ w i := by
  constructor
  · rintro ⟨B, hB⟩
    by_contra hn; push Not at hn
    obtain ⟨C, hC, n⟩ := large_codes hE hδ (fun c hc => by simpa using hn c hc) B
    have := hB C hC; omega
  · rintro ⟨c, hc, ev⟩; exact bounded p h0 hE hδ hc ev

theorem finite_iff_readable (p : 0 < w0) (h0 : ∀ i, w0 ≤ w i) (hE : 0 < E) (hδ : 0 < δ) :
    (∃ B, ∀ C : Finset (ℕ → ℝ), (∀ x ∈ C, Allowed w E x) → Readable δ C → C.card ≤ B) ↔
      ∃ c, E / (2 * δ ^ 2) < c ∧ ∀ᶠ i in atTop, c ≤ w i := by
  rw [← finite_iff p h0 hE hδ]
  refine exists_congr fun B => forall_congr' fun C => ⟨fun h c => h c.1 ?_, fun h a r => h ⟨a, ?_⟩⟩
  · exact (readable_iff C fun x hx => square_summable p h0 (c.1 x hx)).2 c.2
  · exact (readable_iff C fun x hx => square_summable p h0 (a x hx)).1 r

/-- The liminf is taken in the extended reals, since the prices may grow without bound. -/
theorem finite_iff_liminf (p : 0 < w0) (h0 : ∀ i, w0 ≤ w i) (hE : 0 < E) (hδ : 0 < δ) :
    (∃ B, ∀ C, Code w E δ C → C.card ≤ B) ↔ ((E / (2 * δ ^ 2) : ℝ) : EReal) < liminf (fun i => (w i : EReal)) atTop := by
  rw [finite_iff p h0 hE hδ]
  constructor
  · rintro ⟨c, hc, ev⟩
    exact (EReal.coe_lt_coe_iff.2 hc).trans_le (le_liminf_of_le (by isBoundedDefault) (ev.mono fun i h => EReal.coe_le_coe_iff.2 h))
  · intro h
    obtain ⟨c, a, b⟩ := EReal.lt_iff_exists_real_btwn.1 h
    exact ⟨c, EReal.coe_lt_coe_iff.1 a, (eventually_lt_of_lt_liminf b (by isBoundedDefault)).mono fun i h => (EReal.coe_lt_coe_iff.1 h).le⟩

/-- **Equality.**  Prices above the limit that tend to it: the codes are unbounded. -/
theorem limit_price_unbounded (hE : 0 < E) (hδ : 0 < δ) (n : ℕ) :
    ∃ C, Code (fun i => E / (2 * δ ^ 2) + 1 / ((i : ℝ) + 1)) E δ C ∧ C.card = n + 2 := by
  refine large_codes hE hδ (fun c hc => Eventually.frequently ?_) n
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.2 hc)
  filter_upwards [eventually_ge_atTop N] with i hi
  have : 1 / ((i : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by gcongr
  linarith
end signals
end RecordingEnergy
#print axioms RecordingEnergy.reuse
#print axioms RecordingEnergy.distinct
#print axioms RecordingEnergy.conserve
#print axioms RecordingEnergy.pulseBudget
#print axioms RecordingEnergy.unitFamily
#print axioms RecordingEnergy.cap_iff
#print axioms RecordingEnergy.readable_iff
#print axioms RecordingEnergy.large_codes
#print axioms RecordingEnergy.bounded
#print axioms RecordingEnergy.finite_iff
#print axioms RecordingEnergy.finite_iff_readable
#print axioms RecordingEnergy.finite_iff_liminf
#print axioms RecordingEnergy.limit_price_unbounded
