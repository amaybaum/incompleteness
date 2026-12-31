import SplitClass
/- A small explicit test grammar, independent of a physical implementation.
  Every expression is finite. The filter denotes a conic combination of
  tests, not a new attainable preparation. -/
open Lean.Grind Std Distill Join SplitFilter SplitAxis SplitCompare Maximal
namespace Generated
open OrderedRing
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

inductive Output (S : Fam R) : Grid R → Prop where
  | d (w : Tab R) : S w → Output S (Join.mk (Join.pair w))
  | t (w : Tab R) : S w → Output S (Join.mk (Join.triple w))
  | scale {w : Grid R} (k : R) : Output S w → 0 < k → Output S (mulGrid k w)
  | filter {w : Grid R} (e f : R) :
      Output S w → 0 ≤ e → 0 ≤ f → Output S (SplitFilter.filter w e f)
  | xn {w : Grid R} (n : Nat) : Output S w → 0 < n → Output S (power w n)
  | y2 {w : Grid R} : Output S w → Output S (Y w)
  | mix {w v : Grid R} (n : Nat) : Output S w → Output S v → 0 < n →
      Output S (SplitFilter.cross w (power v n))

inductive Result (S : Fam R) : R → Prop where
  | r0 {w : Grid R} : Output S w → Result S (mass w.a)
  | r1 {w : Grid R} : Output S w → Result S (mass w.b)
  | read {w : Grid R} (n : Nat) : Output S w → 0<n → Result S (mass (agree w n).b)
  | cycle {w : Grid R} : Output S w → Result S (offset w)
  | compare {w : Grid R} {v : Tab R} (i j : Z) (n m : Nat) :
      Output S w → S v → 0<n → 0<m →
      Result S (matchAt (agree (agree w n) m) (shift v i j))

omit [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R] in
theorem grammar (S : Fam R) (s : ∀ p, Result S p → 0 ≤ p) :
    SplitClass.Menu S (Output S) where
  ops := {
    rows := fun _ h => ⟨s _ (.r0 h),s _ (.r1 h)⟩
    filters := fun _ e f h => .filter e f h
    joined := fun _ _ n h k => .mix n h k
    y1 := fun _ n h hn => s _ (.read n h hn) }
  additions := {
    normalise := fun _ k h => .scale k h
    balanced := fun _ h => s _ (.cycle h)
    xn := fun _ n h => .xn n h
    y2 := fun _ h => .y2 h }
  pair := .d
  triple := .t
  comparison := fun _ i j hv _ hw n m hn hm => s _ (.compare i j n m hw hv hn hm)

/-- No abstract closure assumption. Each derivable scalar has to pass. -/
theorem all_products (arch : Distill.Arch R) (S : Fam R)
    (norm : ∀ w, S w → sigma w=1) (s : ∀ p, Result S p → 0 ≤ p) :
    below S ord ∨ below S quant := SplitClass.necessity arch (grammar S s) norm

theorem countertest (arch : Distill.Arch R) (S : Fam R) (norm : ∀ w, S w → sigma w=1)
    (badO : ¬ below S ord) (badQ : ¬ below S quant) :
    ∃ p, Result S p ∧ p < 0 := by
  apply Classical.byContradiction
  intro h
  have good (p : R) (hp : Result S p) : 0 ≤ p := by
    apply Classical.byContradiction
    intro hn
    exact h ⟨p,hp,Std.not_le.mp hn⟩
  exact (all_products arch S norm good).elim badO badQ

theorem mass_nn {s : Row R} (h : ok s) : 0 ≤ mass s := by
  unfold ok at h; unfold mass; grind

theorem sum_nn {s t : Row R} (hs : ok s) (ht : ok t) : ok (tsum s t) := by
  simp only [ok,tsum] at *; grind

theorem scale_nn {s : Row R} {k : R} (hs : ok s) (hk : 0≤k) : ok (scale k s) :=
  ⟨mul_nonneg hk hs.1,mul_nonneg hk hs.2.1,mul_nonneg hk hs.2.2⟩

theorem blend_nn {s r : Row R} {e f : R} (hs : ok s) (he : 0≤e) (hf : 0≤f) :
    ok (blend (nm r) e f s) := by
  have h := (join_ok hs hs).1
  have sh : ok (shifts (join s s)) := by
    simp only [shifts,ok] at h ⊢; grind
  exact sum_nn (sum_nn (scale_nn hs (norm_nn r)) (scale_nn h he))
    (sum_nn (scale_nn sh hf) (join_ok h hs).1)

theorem out_nn {S : Fam R} (h : below S ord) {u : Grid R}
    (t : Output S u) : valid u := by
  induction t with
  | d w hw =>
    have p := (h w hw).2
    exact nnGrid (fun _ _ => Join.nn (fun _ _ => mul_nonneg (p _ _) (p _ _)))
  | t w hw =>
    have p := (h w hw).2
    exact nnGrid (fun _ _ => Join.nn (fun _ _ => mul_nonneg (mul_nonneg (p _ _) (p _ _)) (p _ _)))
  | scale k _ hk ih =>
    exact ⟨scale_nn ih.1 (le_of_lt hk),scale_nn ih.2.1 (le_of_lt hk),scale_nn ih.2.2 (le_of_lt hk)⟩
  | filter e f _ he hf ih =>
    exact ⟨blend_nn ih.1 he hf,blend_nn ih.2.1 he hf,blend_nn ih.2.2 he hf⟩
  | xn n _ _ ih =>
    exact ⟨(row_ok ih.1 n).1,(row_ok ih.2.1 n).1,(row_ok ih.2.2 n).1⟩
  | y2 _ ih =>
    apply preserves _ 2
    simp only [valid,ok] at ih ⊢; grind
  | mix n _ _ _ ih jh =>
    exact ⟨(join_ok ih.1 (row_ok jh.1 n).1).1,(join_ok ih.2.1 (row_ok jh.2.1 n).1).1,
      (join_ok ih.2.2 (row_ok jh.2.2 n).1).1⟩

theorem dot_nn {u v : Row R} (hu : ok u) (hv : ok v) : 0 ≤ dot u v := by
  have := mul_nonneg hu.1 hv.1
  have := mul_nonneg hu.2.1 hv.2.1
  have := mul_nonneg hu.2.2 hv.2.2
  unfold dot; grind

theorem ordinary_passes {S : Fam R} (h : below S ord) (p : R) (z : Result S p) : 0≤p := by
  cases z with
  | r0 u => exact mass_nn (out_nn h u).1
  | r1 u => exact mass_nn (out_nn h u).2.1
  | read n u _ => exact mass_nn (preserves (out_nn h u) n).2.1
  | cycle u =>
    have hu := out_nn h u
    have := (join_ok (join_ok hu.1 hu.2.1).1 hu.2.2).1.2.1
    unfold SplitAxis.offset; grind
  | @compare w v i j n m u hv _ _ =>
    have hu := preserves (preserves (out_nn h u) n) m
    have hh : valid (shift v i j) := nnGrid (fun _ _ => (h v hv).2 _ _)
    have := dot_nn hu.1 hh.1
    have := dot_nn hu.2.1 hh.2.1
    have := dot_nn hu.2.2 hh.2.2
    unfold matchAt; grind
end Generated
