import Pairing
import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
An inequality on observable counts for the fair independent guess test.
U is old Alice 3. V,W are old Bob 0,1. P,Q are the fresh positive counts.
i,j,k,l count X+ with V,W, then U with Y+, then X+ with Y-.
d,e are the two selected leaves of the OldA switch on Alice 0.
a,b are the two selected leaves of the BLink switch on Bob fresh.
-/

set_option autoImplicit false
namespace Pairing.Benchmark

def Count (x : ℝ) : Prop := x = 0 ∨ x = 1 ∨ x = 2
noncomputable def Two (x : ℝ) : ℝ := if x = 2 then 1 else 0

def Joint (m n k : ℝ) : Prop :=
  0 ≤ k ∧ k ≤ m ∧ k ≤ n ∧ m + n - 2 ≤ k

theorem extract {m n k : ℝ} (hm : Count m) (h : Joint m n k) :
    k * (m - 1) = n * Two m := by
  unfold Joint at h
  rcases hm with h0 | h1 | h2
  · have hk : k = 0 := by linarith
    rw [h0, hk]
    norm_num [Two]
  · rw [h1]
    norm_num [Two]
  · have hk : k = n := by linarith
    rw [h2, hk]
    norm_num [Two]

theorem caps {u : ℝ} (h : Count u) : 0 ≤ u ∧ u ≤ 2 := by
  rcases h with rfl | rfl | rfl <;> norm_num

/-- On integer counts the square pays for any positive discrepancy.
No common vector identities are assumed. -/
theorem penalty {u v w p : ℝ} (hu : Count u) (hv : Count v)
    (hw : Count w) :
    (v+w) * Two p ≤ u * Two p + (u-v-w)^2 := by
  have h : v + w - u ≤ (u-v-w)^2 := by
    rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl <;>
      rcases hw with rfl | rfl | rfl <;> norm_num
  unfold Two
  split
  · linarith
  · simpa using sq_nonneg (u-v-w)

theorem old {d e v w : ℝ} (hv : Count v) (hw : Count w)
    (hd : d ≤ v) (he : e ≤ w) :
    v*w ≤ d*e + 2*(v-d) + 2*(w-e) := by
  have ht := mul_nonneg (sub_nonneg.mpr hd) (sub_nonneg.mpr (caps hw).2)
  have hs := mul_nonneg (sub_nonneg.mpr he)
    (sub_nonneg.mpr (hd.trans (caps hv).2))
  linarith only [ht, hs]

/-- Only the forced double positive case is needed from Bob's order. -/
theorem switch {u p q a b : ℝ} (hu : Count u) (hq : Count q)
    (ha : 0 ≤ a) (hb : 0 ≤ b)
    (forced : u = 2 → p = 2 → q = 1 → 1 ≤ a*b) :
    u * Two p ≤ u * Two q + (2-q)*Two p + a*b := by
  have hab := mul_nonneg ha hb
  have hu' := caps hu
  have hq' := caps hq
  by_cases h : p = 2
  · subst p
    rcases hq with rfl | rfl | rfl
    · norm_num [Two]
      linarith
    · rcases hu with rfl | rfl | rfl
      · norm_num [Two]
        linarith
      · norm_num [Two]
        linarith
      · norm_num [Two]
        linarith only [forced rfl rfl rfl]
    · norm_num [Two]
      linarith
  · have ht : 0 ≤ u * Two q := mul_nonneg hu'.1 (by unfold Two; split <;> norm_num)
    simp only [Two, h, if_false, mul_zero]
    unfold Two at ht
    linarith

structure Block (u v w p q i j k l d e a b : ℝ) : Prop where
  cu : Count u
  cv : Count v
  cw : Count w
  cp : Count p
  cq : Count q
  pv : Joint p v i
  pw : Joint p w j
  qu : Joint q u k
  pn : Joint p (2-q) l
  old0 : d ≤ v
  old1 : e ≤ w
  plus : 0 ≤ a
  minus : 0 ≤ b
  forced : u = 2 → p = 2 → q = 1 → 1 ≤ a*b

theorem certificate {u v w p q i j k l d e a b : ℝ}
    (h : Block u v w p q i j k l d e a b) :
    i*(p-1) + j*(p-1) ≤
    k*(q-1) + l*(p-1) + a*b + u*u + v*v + w*w -
    2*(u*v) - 2*(u*w) + 2*(d*e) + 4*(v-d) + 4*(w-e) := by
  rw [extract h.cp h.pv, extract h.cp h.pw, extract h.cq h.qu, extract h.cp h.pn]
  linarith only [penalty (p := p) h.cu h.cv h.cw,
    old h.cv h.cw h.old0 h.old1, switch h.cu h.cq h.plus h.minus h.forced]

variable {Ω : Type} [Fintype Ω]
noncomputable def avg (weight f : Ω → ℝ) : ℝ := ∑ t, weight t * f t

theorem discrepancy {weight u v w p q i j k l d e a b : Ω → ℝ}
    (pos : ∀ t, 0 ≤ weight t)
    (valid : ∀ t, Block (u t) (v t) (w t) (p t) (q t) (i t) (j t)
      (k t) (l t) (d t) (e t) (a t) (b t)) :
    avg weight (fun t => i t * p t) - avg weight i +
    (avg weight (fun t => j t * p t) - avg weight j) ≤
    avg weight (fun t => k t * q t) - avg weight k +
    (avg weight (fun t => l t * p t) - avg weight l) +
    avg weight (fun t => a t * b t) + avg weight (fun t => u t * u t) +
    avg weight (fun t => v t * v t) + avg weight (fun t => w t * w t) -
    2 * avg weight (fun t => u t * v t) - 2 * avg weight (fun t => u t * w t) +
    2 * avg weight (fun t => d t * e t) +
    4 * (avg weight v - avg weight d) + 4 * (avg weight w - avg weight e) := by
  unfold avg
  simp only [← Finset.sum_sub_distrib, ← Finset.sum_add_distrib, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro t _
  linarith only [mul_le_mul_of_nonneg_left (certificate (valid t)) (pos t)]

/-- The observed fixed and OldA moments alone require a BLink product
at least 1/20. The requested law would give 3/100. -/
theorem forced_product {weight u v w p q i j k l d e a b : Ω → ℝ}
    (pos : ∀ t, 0 ≤ weight t)
    (valid : ∀ t, Block (u t) (v t) (w t) (p t) (q t) (i t) (j t)
      (k t) (l t) (d t) (e t) (a t) (b t))
    (hi : avg weight i = 2*(3/20))
    (hj : avg weight j = 2*(3/20))
    (hk : avg weight k = 2*(1/10))
    (hl : avg weight l = 2*(3/20))
    (hip : avg weight (fun t => i t * p t) = 2*(3/20) + 2*(3/20)*(1/2))
    (hjp : avg weight (fun t => j t * p t) = 2*(3/20) + 2*(3/20)*(1/2))
    (hkq : avg weight (fun t => k t * q t) = 2*(1/10) + 2*(1/10)*(1/2))
    (hlp : avg weight (fun t => l t * p t) = 2*(3/20) + 2*(3/20)*(1/2))
    (huu : avg weight (fun t => u t * u t) = 2*(2/5) + 2*(2/5)^2)
    (hvv : avg weight (fun t => v t * v t) = 2*(1/5) + 2*(1/5)^2)
    (hww : avg weight (fun t => w t * w t) = 2*(1/5) + 2*(1/5)^2)
    (huv : avg weight (fun t => u t * v t) = 2*(1/5) + 2*(2/5)*(1/5))
    (huw : avg weight (fun t => u t * w t) = 2*(1/5) + 2*(2/5)*(1/5))
    (hv : avg weight v = 2*(1/5)) (hw : avg weight w = 2*(1/5))
    (hd : avg weight d = 2*(1/5)) (he : avg weight e = 2*(1/5))
    (hde : avg weight (fun t => d t * e t) = 2*(1/5)*(1/5)) :
    1/20 ≤ avg weight (fun t => a t * b t) ∧
    2*(1/10)*(3/20) + 1/50 ≤ avg weight (fun t => a t * b t) := by
  have h := discrepancy pos valid
  rw [hi, hj, hk, hl, hip, hjp, hkq, hlp, huu, hvv, hww, huv, huw, hv, hw, hd, he, hde] at h
  constructor <;> linarith only [h]

/-! Instantiate the certificate with just the six local response words
and six permutations needed for the fixed cells and the two switches.
The two OldA bits are for (0,1) and (0,0). Bob's bits are for (*,*)
and (3,*), in that order. The sign carried by the first contact selects
a setting, never the response of its partner. -/

structure Start where
  a0 : Marks
  a3 : Marks
  x : Marks
  b0 : Marks
  b1 : Marks
  y : Marks
  oldOrder : Marks
  newOrder : Marks
  x0 : Bool
  x1 : Bool

noncomputable section

def size (m : Marks) : ℝ := ones m
def joint (u v : Marks) (r b : Bool) : ℝ :=
  occ (true,b) (run false (r,r) u v)

def U (s : Start) := size s.a3
def V (s : Start) := size s.b0
def W (s : Start) := size s.b1
def P (s : Start) := size s.x
def Q (s : Start) := size s.y
def I (s : Start) := joint s.x s.b0 s.x0 true
def J (s : Start) := joint s.x s.b1 s.x1 true
def K (s : Start) := joint s.y s.a3 s.newOrder.2 true
def L (s : Start) := joint s.x s.y s.newOrder.1 false

def oldRead (reuse sign : Bool) (s : Start) : ℝ :=
  occ (sign,true) (contacts reuse s.a0 (word s.b0 s.b1) s.oldOrder)
def newRead (reuse sign : Bool) (s : Start) : ℝ :=
  occ (sign,true) (contacts reuse s.y (word s.a3 s.x) s.newOrder)

theorem size_count (m : Marks) : Count (size m) := by
  unfold Count size
  exact_mod_cast inventory_count m

theorem valid_joint (u v : Marks) (r b : Bool) :
    Joint (size u) (if b then size v else 2 - size v) (joint u v r b) := by
  have hn : ones v ≤ 2 := by rcases inventory_count v with h|h|h <;> omega
  have hh := fixed_joint u v r b
  let n := if b then ones v else 2 - ones v
  have hn' : (n : ℝ) = if b then size v else 2 - size v := by
    cases b <;> simp [n, size, Nat.cast_sub hn]
  rw [← hn']
  have h : joint u v r b ≤ size u ∧ joint u v r b ≤ (n : ℝ) ∧
      size u + (n : ℝ) ≤ joint u v r b + 2 := by
    unfold size joint
    exact_mod_cast hh
  refine ⟨Nat.cast_nonneg _, h.1, h.2.1, ?_⟩
  linarith only [h.2.2]

theorem valid_start (reuse : Bool) (s : Start) :
    Block (U s) (V s) (W s) (P s) (Q s) (I s) (J s) (K s) (L s)
      (oldRead reuse true s) (oldRead reuse false s)
      (newRead reuse true s) (newRead reuse false s) := by
  refine ⟨size_count _, size_count _, size_count _, size_count _, size_count _,
    valid_joint s.x s.b0 s.x0 true, valid_joint s.x s.b1 s.x1 true,
    valid_joint s.y s.a3 s.newOrder.2 true, valid_joint s.x s.y s.newOrder.1 false,
    ?_, ?_, Nat.cast_nonneg _, Nat.cast_nonneg _, ?_⟩
  · exact Nat.cast_le.mpr (inventory reuse s.a0 s.b0 s.b1 s.oldOrder true)
  · exact Nat.cast_le.mpr (inventory reuse s.a0 s.b0 s.b1 s.oldOrder false)
  intro hu hp hq
  unfold U P Q size at *
  have hr := forced_both reuse s.y s.a3 s.x s.newOrder
    (by exact_mod_cast hu) (by exact_mod_cast hp) (by exact_mod_cast hq)
  unfold newRead
  exact_mod_cast le_of_eq hr.symm

end

/-- Only measured fixed moments and the OldA switch enter. The same
strict discrepancy holds for single use and for the second lookup. -/
theorem from_contacts (reuse : Bool) (s : Ω → Start) {weight : Ω → ℝ}
    (pos : ∀ t, 0 ≤ weight t)
    (hi : avg weight (I ∘ s) = 2*(3/20))
    (hj : avg weight (J ∘ s) = 2*(3/20))
    (hk : avg weight (K ∘ s) = 2*(1/10))
    (hl : avg weight (L ∘ s) = 2*(3/20))
    (hip : avg weight (fun t => I (s t) * P (s t)) = 2*(3/20) + 2*(3/20)*(1/2))
    (hjp : avg weight (fun t => J (s t) * P (s t)) = 2*(3/20) + 2*(3/20)*(1/2))
    (hkq : avg weight (fun t => K (s t) * Q (s t)) = 2*(1/10) + 2*(1/10)*(1/2))
    (hlp : avg weight (fun t => L (s t) * P (s t)) = 2*(3/20) + 2*(3/20)*(1/2))
    (huu : avg weight (fun t => U (s t) * U (s t)) = 2*(2/5) + 2*(2/5)^2)
    (hvv : avg weight (fun t => V (s t) * V (s t)) = 2*(1/5) + 2*(1/5)^2)
    (hww : avg weight (fun t => W (s t) * W (s t)) = 2*(1/5) + 2*(1/5)^2)
    (huv : avg weight (fun t => U (s t) * V (s t)) = 2*(1/5) + 2*(2/5)*(1/5))
    (huw : avg weight (fun t => U (s t) * W (s t)) = 2*(1/5) + 2*(2/5)*(1/5))
    (hv : avg weight (V ∘ s) = 2*(1/5)) (hw : avg weight (W ∘ s) = 2*(1/5))
    (hd : avg weight (oldRead reuse true ∘ s) = 2*(1/5)) (he : avg weight (oldRead reuse false ∘ s) = 2*(1/5))
    (hde : avg weight (fun t => oldRead reuse true (s t) * oldRead reuse false (s t)) = 2*(1/5)*(1/5)) :
    1/20 ≤ avg weight (fun t => newRead reuse true (s t) * newRead reuse false (s t)) ∧
    2*(1/10)*(3/20) + 1/50 ≤ avg weight (fun t => newRead reuse true (s t) * newRead reuse false (s t)) :=
  forced_product (u := U ∘ s) (v := V ∘ s) (w := W ∘ s) (p := P ∘ s) (q := Q ∘ s)
    (i := I ∘ s) (j := J ∘ s) (k := K ∘ s) (l := L ∘ s)
    (a := newRead reuse true ∘ s) (b := newRead reuse false ∘ s)
    (d := oldRead reuse true ∘ s) (e := oldRead reuse false ∘ s)
    pos (fun t => valid_start reuse (s t))
    hi hj hk hl hip hjp hkq hlp huu hvv hww huv huw hv hw hd he hde

#print axioms valid_start
#print axioms from_contacts

#print axioms certificate
#print axioms discrepancy
#print axioms forced_product
end Pairing.Benchmark
