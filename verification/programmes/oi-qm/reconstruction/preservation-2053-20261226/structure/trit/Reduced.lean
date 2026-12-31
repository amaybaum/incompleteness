import Generated
/-! Signed family tests. Homogeneous expressions retain their full scope.
For unlike inputs the only test here is a zero-sum triple, two unshifted
agreements, then a comparison to a single fresh member. -/
open Lean.Grind Std Distill Join SplitCompare Maximal
namespace Reduced
open OrderedRing
variable {R : Type} [Field R]

def rowPairs (r : Z → R) := r 0*r 1 + r 1*r 2 + r 2*r 0

/-- Contributions from one point in each row with nonzero column sum. -/
def skew (r s t : Z → R) :=
  sum3 fun i => r i * (s i * (t (i+1) + t (i+2)) +
    s (i+1) * (t i + t (i+1)) + s (i+2) * (t i + t (i+2)))

def residual (w : Tab R) :=
  let r := w 0
  let s := w 1
  let t := w 2
  rowPairs r * (sum3 s + sum3 t) + rowPairs s * (sum3 t + sum3 r) +
    rowPairs t * (sum3 r + sum3 s) + skew r s t

set_option maxHeartbeats 1100000 in
theorem residual_id (w : Tab R) :
    sigma w * sigma w * sigma w - 3*sigma w*square w + 2*cube w - 6*lines w =
      6*residual w := by
  simp only [sigma,square,cube,lines,residual,rowPairs,skew,sum3,plus3]
  grind

def probe (w v : Tab R) (i j : Z) (n m : Nat) :=
  matchAt (agree (agree (Join.mk (Join.triple w)) n) m) (shift v i j)

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

private theorem plusNN {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a+b := by grind

theorem residual_nn {w : Tab R} (h : Family.O w) : 0 ≤ residual w := by
  have nn3 (r : Z → R) (hr : ∀ i, 0 ≤ r i) : 0 ≤ sum3 r :=
    plusNN (plusNN (hr _) (hr _)) (hr _)
  have nnr (i : Z) : 0 ≤ rowPairs (w i) :=
    plusNN (plusNN (mul_nonneg (h _ _) (h _ _)) (mul_nonneg (h _ _) (h _ _)))
      (mul_nonneg (h _ _) (h _ _))
  have nnm (i : Z) : 0 ≤ sum3 (w i) := nn3 _ (h i)
  refine plusNN (plusNN (plusNN (mul_nonneg (nnr _) (plusNN (nnm _) (nnm _)))
      (mul_nonneg (nnr _) (plusNN (nnm _) (nnm _))))
      (mul_nonneg (nnr _) (plusNN (nnm _) (nnm _)))) ?_
  apply nn3
  intro i
  exact mul_nonneg (h _ _) (plusNN (plusNN
    (mul_nonneg (h _ _) (plusNN (h _ _) (h _ _)))
    (mul_nonneg (h _ _) (plusNN (h _ _) (h _ _))))
    (mul_nonneg (h _ _) (plusNN (h _ _) (h _ _))))

/-- For ordinary unit tables the second spectral inequality implies the first. -/
theorem ordinary_Q {w : Tab R} (ho : ord w) :
    Family.Q w ↔ cube w ≤ 3*lines w := by
  refine ⟨fun h => h.2,fun hd => ⟨?_,hd⟩⟩
  have e := residual_id w
  rw [ho.1] at e
  have := residual_nn ho.2
  grind

/-- One unfiltered triple seed works at every required accuracy. -/
theorem triple_growth (arch : Distill.Arch R) {w : Tab R}
    (ho : ord w) (bad : ¬Family.Q w) :
    valid (Join.mk (Join.triple w)) ∧
    ∀ K : R, 3 ≤ K → grows (Join.mk (Join.triple w)) K := by
  have strict := Std.not_le.mp (fun hd => bad ((ordinary_Q ho).mpr hd))
  have p := ho.2
  have val : valid (Join.mk (Join.triple w)) :=
    nnGrid (fun _ _ => Join.nn (fun _ _ => mul_nonneg (mul_nonneg (p _ _) (p _ _)) (p _ _)))
  obtain ⟨h0,h1,h2,h3⟩ := triple_id w
  refine ⟨val,fun _ hk => Join.ready arch val h1 h2 ?_ hk⟩
  unfold total at h3
  rw [← h2] at h3
  unfold mass at h3 ⊢
  grind

/-- A fixed negative cell of v witnesses some failed mixed test. -/
theorem detect (arch : Distill.Arch R) {w v : Tab R}
    (ho : ord w) (bad : ¬Family.Q w) {i j : Z} (neg : v i j < 0) :
    ∃ n m : Nat, 0<n ∧ 0<m ∧ probe w v i j n m < 0 := by
  apply Classical.byContradiction
  intro h
  have a : ∀ z:Z, z+0=z := by decide
  have b : ∀ z:Z, z-0=z := by decide
  have nv : (shift v i j).a.a < 0 := by
    change v (i+0) (j-0) < 0
    rw [a,b]
    exact neg
  obtain ⟨pos,g⟩ := triple_growth arch ho bad
  have good : Good (fun u => u = Join.mk (Join.triple w)) (shift v i j) := by
    rintro _ rfl n m hn hm
    exact Std.not_lt.mp (fun lt => h ⟨n,m,hn,hm,lt⟩)
  exact impossible arch nv good _ rfl pos g

def Solo (w : Tab R) := ∀ p : R, Generated.Result (fun u => u=w) p → 0 ≤ p

def CrossPass (S : Fam R) :=
  ∀ w v, S w → S v → w ≠ v → ∀ i j n m, 0<n → 0<m → 0 ≤ probe w v i j n m

/-- No mixed expression other than the stated comparisons is used. -/
theorem necessity (arch : Distill.Arch R) (S : Fam R)
    (norm : ∀ w, S w → sigma w=1)
    (solo : ∀ w, S w → Solo w) (tests : CrossPass S) :
    Maximal.below S ord ∨ Maximal.below S quant := by
  by_cases all : ∀ w, S w → Family.O w
  · exact .inl fun w hw => ⟨norm w hw,all w hw⟩
  right
  obtain ⟨v,hv⟩ := Classical.not_forall.mp all
  have sv : S v := Classical.byContradiction (fun h => hv fun h' => False.elim (h h'))
  have bad : ¬Family.O v := fun h => hv (fun _ => h)
  obtain ⟨i,hi⟩ := Classical.not_forall.mp bad
  obtain ⟨j,hj⟩ := Classical.not_forall.mp hi
  intro w hw
  have nh : ∀ u, u=w → sigma u=1 := by rintro _ rfl; exact norm _ hw
  rcases Generated.all_products arch (fun u => u=w) nh (solo w hw) with o|q
  · have ow := o w rfl
    have diff : w ≠ v := fun eq => bad (eq ▸ ow.2)
    refine ⟨norm w hw, Classical.byContradiction fun nq => ?_⟩
    obtain ⟨n,m,hn,hm,neg⟩ := detect arch ow nq (Std.not_le.mp hj)
    exact Std.not_lt.mpr (tests w v hw sv diff i j n m hn hm) neg
  · exact q w rfl

end Reduced
