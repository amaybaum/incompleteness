import History
import E2
import Mathlib.Tactic.Ring

/-!
# Deletion audit for the exterior history test

The coordinates from E2 are multiplied by 20. Divide the integer products by
400 to obtain counts and by 16000 to obtain joint probabilities with the guess.
There is no joint refinement of both fresh questions asserted here.
-/

namespace Drop
open HistoryCertificate

def sub (x y : V) : V :=
  ⟨x.l-y.l, x.r-y.r, x.u-y.u, x.a-y.a, x.d-y.d, x.b-y.b, x.c-y.c⟩
def zero : V := ⟨0,0,0,0,0,0,0⟩

private theorem sym (x y : V) : ip x y = ip y x := by
  unfold ip
  ring
private theorem minus (x y z : V) : ip (sub x y) z = ip x z - ip y z := by
  simp only [ip, sub]
  ring
private theorem plus (x y z : V) :
    ip (add x y) z = ip x z + ip y z := by
  simp only [ip, add]
  ring

/-- Resolve a word with one fresh question. Index 2 is the residual word. -/
def part (g w : Fin 2) (i : Fin 3) (u : Bool) : V :=
  if u then piece g w i else sub (word i) (piece g w i)

theorem diagonal (g w : Fin 2) (i j : Fin 3) (u v : Bool) :
    ip (part g w i u) (part g w j v) =
      if i = j ∧ u = v then 400 * (if u then plusMass g w i else mass i - plusMass g w i)
      else 0 := by
  have h := mixed g w i j
  have h' := mixed g w j i
  have rem (x y z : V) : ip x (sub y z) = ip x y - ip x z := by
    rw [sym, minus, sym y x, sym z x]
  have flip : ip (word i) (piece g w j) = if j = i then 400 * plusMass g w j else 0 :=
    (sym _ _).trans h'.2.1
  by_cases e : i = j
  · subst j
    cases u <;> cases v <;>
      simp [part, minus, rem, h.1, h.2.1, h.2.2.1, flip]
    ring
  · cases u <;> cases v <;>
      simp [part, minus, rem, h.1, h.2.1, h.2.2.1, flip, e, Ne.symm e]

abbrev Test := Fin 3 → Bool → Bool
def takePart (g w : Fin 2) (P : Test) (i : Fin 3) (u : Bool) : V :=
  if P i u then part g w i u else zero
def grouped (g w : Fin 2) (P : Test) : V :=
  total fun i => add (takePart g w P i true) (takePart g w P i false)

/-- When the fine answer is ignored, either wing gives the same old vector. -/
theorem old (g w : Fin 2) (b : Fin 3 → Bool) :
    grouped g w (fun i _ => b i) = total (fun i => if b i then word i else zero) := by
  unfold grouped
  congr 1
  funext i
  cases h : b i
  · simp [takePart, h, zero, add]
  · simp only [takePart, h, if_true, part, Bool.false_eq_true, if_false]
    generalize word i = x
    generalize piece g w i = y
    cases x
    cases y
    simp [add, sub]

theorem grouped_zero (g w : Fin 2) (P Q : Test)
    (disjoint : ∀ i u, P i u = true → Q i u = true → False) :
    ip (grouped g w P) (grouped g w Q) = 0 := by
  have fine (i j : Fin 3) (u v : Bool) :
      ip (takePart g w P i u) (takePart g w Q j v) = 0 := by
    unfold takePart
    split
    · rename_i a
      split
      · rename_i b
        rw [diagonal, if_neg]
        rintro ⟨rfl, rfl⟩
        exact disjoint _ _ a b
      · simp [ip, zero]
    · simp [ip, zero]
  have row (i : Fin 3) (u : Bool) : ip (grouped g w Q) (takePart g w P i u) = 0 := by
    have h (j : Fin 3) (v : Bool) := (sym _ _).trans (fine i j u v)
    simp only [grouped, total, plus, h, add_zero]
  have col (i : Fin 3) (u : Bool) := (sym _ _).trans (row i u)
  change ip (total fun i => add (takePart g w P i true) (takePart g w P i false))
    (grouped g w Q) = 0
  rw [total, plus, plus, plus, plus, plus]
  simp only [col, add_zero]

/-- The shared answer is the first test. Neither the remote answer nor
the choice of remote test is fixed. This includes either orientation. -/
def leaf (shared remote : Test) (a b : Bool) : Test :=
  fun i u => (shared i u == a) && (remote i u == b)

theorem shared_conflict (g w : Fin 2) (x y z : Test) (a b a' b' : Bool)
    (h : a ≠ a') :
    ip (grouped g w (leaf x y a b)) (grouped g w (leaf x z a' b')) = 0 := by
  apply grouped_zero
  intro i u h1 h2
  simp only [leaf, Bool.and_eq_true, beq_iff_eq] at h1 h2
  exact h (h1.1.symm.trans h2.1)

/-- The new pair still uses the original E2 marginals. This checks the
two missing links in the exhibited common lift, with both products in
integer coordinates. Only the first was the named diagnostic. -/
theorem missing :
    ip (part 0 0 0 false) (total (piece 0 1)) = -320 ∧
    ip (part 1 1 0 false) (total (piece 1 0)) = -320 := by
  decide +kernel

#print axioms diagonal
#print axioms old
#print axioms shared_conflict
#print axioms missing

end Drop

/-!
## Each single deletion leaves a positive floor

The two single deletions use the same sum of squares, with opposite
orientations. Here all products are probability masses including the guess.
-/
noncomputable section
namespace Origin.OneSide

open EarlyGuess EarlyGuess.Guess EarlyGuess.Setting
open scoped RealInnerProductSpace
set_option autoImplicit false

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] {d : D E}

/-- One block. Q,N and M,R are the two columns of the oriented fresh
table. The opposite column must be orthogonal to each of C and D. -/
theorem certificate (s T C D Q M N R : E)
    (split : T = C + D) (whole : s = Q + M + (N + R))
    (c0 : ⟪C,s⟫ = ‖C‖^2) (d0 : ⟪D,s⟫ = ‖D‖^2)
    (cd : ⟪C,D⟫ = 0) (qn : ⟪Q,N⟫ = 0) (rm : ⟪R,M⟫ = 0)
    (cm : ⟪C,M⟫ = 0) (cr : ⟪C,R⟫ = 0)
    (dq : ⟪D,Q⟫ = 0) (dn : ⟪D,N⟫ = 0) :
    0 ≤ 125*⟪C,s⟫ + 20*‖T‖^2 + 16*(‖Q‖^2 + ‖R‖^2) +
      144*(‖M‖^2 + ‖N‖^2) - 160*⟪T,Q+M⟫ := by
  have z := add_nonneg
    (real_inner_self_nonneg (x := (5:ℝ) • C - (4:ℝ) • Q + (12:ℝ) • N))
    (real_inner_self_nonneg (x := (10:ℝ) • D - (4:ℝ) • R - (12:ℝ) • M))
  simp only [inner_add_left, inner_add_right, inner_sub_left, inner_sub_right,
    real_inner_smul_left, real_inner_smul_right, real_inner_comm C Q,
    real_inner_comm C N, real_inner_comm D R, real_inner_comm D M,
    real_inner_comm Q N, real_inner_comm R M, qn, rm] at z
  simp only [real_inner_self_eq_norm_sq] at z
  rw [c0, split, norm_add_sq_real, cd, inner_add_left, inner_add_right,
    inner_add_right, cm, dq]
  simp only [whole, inner_add_right, cm, cr, dq, dn] at c0 d0
  linarith only [z, c0, d0]

def smallX (d : D E) (g : Guess) (t : Setting) (a : Bool) : ℝ :=
  p d g fresh (pair t).1 a true + p d g fresh (pair t).2 a true

def smallY (d : D E) (g : Guess) (t : Setting) (b : Bool) : ℝ :=
  p d g t fresh true b

def cost (d : D E) (g : Guess) : ℝ :=
  16 * (p d g fresh fresh true true + p d g fresh fresh false false) +
  144 * (p d g fresh fresh true false + p d g fresh fresh false true)

theorem xOverlap (h : H d) (r : OldA d) (l : Cal d)
    (g : Guess) (t : Setting) (ht : Old t) (a : Bool) :
    ⟪A d g t,left d g fresh a⟫ = smallX d g t a := by
  have hh (j : Setting) : ⟪B d g j,left d g fresh a⟫ = p d g fresh j a true := by
    rw [B, col d g fresh j true, row d g fresh j a]
    cases a <;> simp [inner_add_left, inner_add_right, cellDot h, p]
  rw [decompose h r l t ht g, inner_add_left, hh, hh]
  rfl

theorem yOverlap (h : H d) (g : Guess) (t : Setting) (b : Bool) :
    ⟪A d g t,right d g fresh b⟫ = smallY d g t b := by
  rw [A, row d g t fresh true, col d g t fresh b]
  cases b <;> simp [smallY, inner_add_left, inner_add_right, cellDot h, p]

theorem oldMass (h : H d) (g : Guess) (t : Setting) :
    ⟪A d g t,S d g⟫ = ‖A d g t‖^2 := by
  rw [splitLeft d g t, inner_add_right, leftOrth h, add_zero, real_inner_self_eq_norm_sq]

theorem complementX (h : H d) (r : OldA d) (l : Cal d)
    (g : Guess) (t : Setting) (ht : Old t) (a : Bool) :
    ⟪A d g t,left d g fresh (!a)⟫ = ‖A d g t‖^2 - smallX d g t a := by
  rw [← xOverlap h r l g t ht a, ← oldMass h g t, splitLeft d g fresh, inner_add_right]
  cases a <;> simp [A]

theorem complementY (h : H d) (g : Guess) (t : Setting) (b : Bool) :
    ⟪A d g t,right d g fresh (!b)⟫ = ‖A d g t‖^2 - smallY d g t b := by
  rw [← yOverlap h g t b, ← oldMass h g t, splitRight d g fresh, inner_add_right]
  cases b <;> simp [B]

omit [InnerProductSpace ℝ E] in
theorem leftSplit (d : D E) (g : Guess) (x y : Setting) (a b : Bool) :
    left d g x a = c d g x y a b + c d g x y a (!b) := by
  cases b <;> simp [row d g x y a, add_comm]

omit [InnerProductSpace ℝ E] in
theorem rightSplit (d : D E) (g : Guess) (x y : Setting) (a b : Bool) :
    right d g y b = c d g x y a b + c d g x y (!a) b := by
  cases a <;> simp [col d g x y b, add_comm]

omit [InnerProductSpace ℝ E] in
theorem leftTotal (d : D E) (g : Guess) (x : Setting) (a : Bool) :
    S d g = left d g x a + left d g x (!a) := by
  rw [splitLeft d g x]
  cases a <;> simp [A, add_comm]

omit [InnerProductSpace ℝ E] in
theorem rightTotal (d : D E) (g : Guess) (x : Setting) (a : Bool) :
    S d g = right d g x a + right d g x (!a) := by
  rw [splitRight d g x]
  cases a <;> simp [B, add_comm]

/-- One direction of family B is sufficient, with arbitrary guesses
and all other answers. Even the second Alice choice is fixed here. -/
def BLink (d : D E) : Prop :=
  ∀ g t, Old t → ∀ a a' b, ⟪c d g t fresh a b,c d g fresh fresh a' (!b)⟫ = 0

theorem bBlock (h : H d) (l : Cal d) (old : OldA d) (lb : BLink d)
    (g : Guess) (t : Setting) (ht : Old t) (a : Bool) :
    0 ≤ 125*smallY d g t a + 20*‖A d g t‖^2 + cost d g -
      160*(‖A d g t‖^2 - smallX d g t (!a)) := by
  let f := c d g fresh fresh
  have whole : S d g = f a a + f a (!a) + (f (!a) a + f (!a) (!a)) := by
    rw [leftTotal d g fresh a, leftSplit d g fresh fresh a a,
      leftSplit d g fresh fresh (!a) a]
  have e := certificate (S d g) (A d g t)
    (c d g t fresh true a) (c d g t fresh true (!a))
    (f a a) (f a (!a)) (f (!a) a) (f (!a) (!a))
    (leftSplit d g t fresh true a) whole
    (cellTotal h _ _ _ _ _) (cellTotal h _ _ _ _ _)
    (h _ _ _ _ _ _ _ (.inr (by simp)))
    (h _ _ _ _ _ _ _ (.inl (by simp)))
    (h _ _ _ _ _ _ _ (.inl (by simp)))
    (lb g t ht true a a) (lb g t ht true (!a) a)
    (by simpa only [Bool.not_not] using lb g t ht true a (!a))
    (by simpa only [Bool.not_not] using lb g t ht true (!a) (!a))
  have eo := complementX h old l g t ht (!a)
  rw [Bool.not_not] at eo
  unfold f at e
  rw [cellTotal h, ← leftSplit d g fresh fresh a a, eo] at e
  unfold cost smallY
  unfold p at e ⊢
  cases a <;> simp only [Bool.not_true, Bool.not_false] at e ⊢ <;> linarith only [e]

/-- Resolve the correct old vector by grouping the two Bob members at
the mixed Alice setting. This is a sum of measured cells. -/
def bundle (d : D E) (g : Guess) (t : Setting) (a : Bool) : E :=
  c d g fresh (pair t).1 a true + c d g fresh (pair t).2 a true

theorem bundleSplit (h : H d) (l : Cal d) (old : OldA d) (g : Guess) (t : Setting)
    (ht : Old t) (a : Bool) : A d g t = bundle d g t a + bundle d g t (!a) := by
  rw [decompose h old l t ht, B, B, rightSplit d g fresh (pair t).1 a true,
    rightSplit d g fresh (pair t).2 a true]
  unfold bundle
  exact add_add_add_comm _ _ _ _

theorem bundleTotal (h : H d) (g : Guess) (t : Setting) (a : Bool) :
    ⟪bundle d g t a,S d g⟫ = smallX d g t a := by
  rw [bundle, inner_add_left, cellTotal h, cellTotal h]
  rfl

theorem bundleOrth (fa : FreshA d) (g : Guess) (t : Setting) (a : Bool) :
    ⟪bundle d g t a,bundle d g t (!a)⟫ = 0 := by
  have z (j k : Setting) : ⟪c d g fresh j a true, c d g fresh k (!a) true⟫ = 0 :=
    fa _ _ _ _ _ _ _ (by simp)
  simp only [bundle, inner_add_left, inner_add_right, z, add_zero]

theorem bundleNorm (h : H d) (l : Cal d) (old : OldA d) (ob : OldB d)
    (fa : FreshA d) (g : Guess) (t : Setting) (ht : Old t) (a : Bool) :
    ⟪bundle d g t a,S d g⟫ = ‖bundle d g t a‖^2 := by
  have z (j : Setting) (hj : Old j) (e : memberJ t j = 1) :
      ⟪c d g fresh j a true,left d g t false⟫ = 0 := by
    rw [row d g t j false, forbiddenLeft l t j ht hj e g, zero_add]
    exact ob g fresh t j hj (.inr ⟨rfl,ht⟩) a true false false (by decide)
  obtain ⟨hj,hk,_,ej,ek,_⟩ := pairSpec t ht
  have cross : ⟪bundle d g t a,left d g t false⟫ = 0 := by
    rw [bundle, inner_add_left, z _ hj ej, z _ hk ek, add_zero]
  rw [splitLeft d g t, inner_add_right, cross, add_zero,
    bundleSplit h l old g t ht a, inner_add_right, bundleOrth fa,
    real_inner_self_eq_norm_sq, add_zero]

theorem aBlock (h : H d) (l : Cal d) (old : OldA d) (ob : OldB d) (fa : FreshA d)
    (g : Guess) (t : Setting) (ht : Old t) (a : Bool) :
    0 ≤ 125*smallX d g t a + 20*‖A d g t‖^2 + cost d g -
      160*(‖A d g t‖^2 - smallY d g t (!a)) := by
  let f := c d g fresh fresh
  have whole : S d g = f a a + f (!a) a + (f a (!a) + f (!a) (!a)) := by
    rw [rightTotal d g fresh a, rightSplit d g fresh fresh a a,
      rightSplit d g fresh fresh a (!a)]
  have z (u v b : Bool) (e : u ≠ v) : ⟪bundle d g t u,f v b⟫ = 0 := by
    unfold f
    rw [bundle, inner_add_left, fa g _ fresh u true v b e, fa g _ fresh u true v b e, add_zero]
  have e := certificate (S d g) (A d g t)
    (bundle d g t a) (bundle d g t (!a)) (f a a) (f (!a) a) (f a (!a)) (f (!a) (!a))
    (bundleSplit h l old g t ht a) whole
    (bundleNorm h l old ob fa g t ht a) (bundleNorm h l old ob fa g t ht (!a))
    (bundleOrth fa g t a)
    (h _ _ _ _ _ _ _ (.inr (by simp)))
    (h _ _ _ _ _ _ _ (.inr (by simp)))
    (z a (!a) a (by simp)) (z a (!a) (!a) (by simp))
    (z (!a) a a (by simp)) (z (!a) a (!a) (by simp))
  have eo := complementY h g t (!a)
  rw [Bool.not_not] at eo
  unfold f at e
  rw [bundleTotal h, ← rightSplit d g fresh fresh a a, eo] at e
  unfold cost p
  cases a <;> simp only [Bool.not_true, Bool.not_false] at e ⊢ <;> linarith only [e]

omit [InnerProductSpace ℝ E] in
theorem dominated (d : D E) (g : Guess) (x y : Setting) (a b : Bool) :
    p d g x y a b ≤ q d x y a b := by
  unfold q p
  cases g
  · exact le_add_of_nonneg_right (sq_nonneg _)
  · exact le_add_of_nonneg_left (sq_nonneg _)

omit [InnerProductSpace ℝ E] in
theorem xCap (l : Cal d) :
    smallX d g3 s3 false + smallX d g1 s1 true ≤ 1/5 := by
  have x0 := (dominated d g3 fresh s0 false true).trans_eq (table l fresh s0).2.2.1
  have x1 := (dominated d g3 fresh s1 false true).trans_eq (table l fresh s1).2.2.1
  have x2 := (dominated d g1 fresh s2 true true).trans_eq (l.joint fresh s2)
  have x3 := (dominated d g1 fresh s3 true true).trans_eq (l.joint fresh s3)
  norm_num [target, bCount, index] at x0 x1 x2 x3
  simp only [smallX, pair]
  linarith only [x0, x1, x2, x3]

omit [InnerProductSpace ℝ E] in
theorem yCap (l : Cal d) :
    smallY d g3 s3 true + smallY d g1 s1 false ≤ 1/5 := by
  have y3 := (dominated d g3 s3 fresh true true).trans_eq (l.joint s3 fresh)
  have y1 := (dominated d g1 s1 fresh true false).trans_eq (table l s1 fresh).2.1
  norm_num [target, memberJ, aCount, index] at y3 y1
  unfold smallY
  linarith only [y3, y1]

omit [InnerProductSpace ℝ E] in
theorem costTotal (l : Cal d) : cost d g3 + cost d g1 = 16*(7/10) + 144*(3/10) := by
  have m := agreeMass l
  have n := l.total fresh fresh
  unfold q at m n
  unfold cost
  linarith only [m, n]

private theorem gap (h : H d) (l : Cal d)
    (x y : ℝ) (hx : x ≤ 1/5) (hy : y ≤ 1/5)
    (e : 0 ≤ 125*x + 20*(‖A d g3 s3‖^2 + ‖A d g1 s1‖^2) +
       (cost d g3 + cost d g1) - 160*(‖A d g3 s3‖^2 + ‖A d g1 s1‖^2 - y)) :
    3/640 ≤ 1 - G d := by
  have top : ‖A d g3 s3‖^2 + ‖A d g1 s1‖^2 ≤ 4/5 := by
    linarith only [aliceNorm h l s1 (by decide), aliceNorm h l s3 (by decide),
      sq_nonneg ‖A d g1 s3‖, sq_nonneg ‖A d g3 s1‖]
  linarith only [top, e, hx, hy, score h, costTotal l]

/-- Full R minus A suffices. The proof needs only the displayed
B links and the old Alice comparisons across old Bob choices. -/
theorem withoutA (d : D E) (h : H d) (old : OldA d) (lb : BLink d) (l : Cal d) :
    3/640 ≤ 1 - G d := by
  apply gap h l _ _ (yCap l) (xCap l)
  have u := bBlock h l old lb g3 s3 (by decide) true
  have v := bBlock h l old lb g1 s1 (by decide) false
  simp only [Bool.not_true, Bool.not_false] at u v
  linarith only [u, v]

/-- Full R minus B suffices. The two old members have to be
combined inside the mixed Alice measurements. -/
theorem withoutB (d : D E) (h : H d) (old : OldA d) (ob : OldB d)
    (fa : FreshA d) (l : Cal d) : 3/640 ≤ 1 - G d := by
  apply gap h l _ _ (xCap l) (yCap l)
  have u := aBlock h l old ob fa g3 s3 (by decide) false
  have v := aBlock h l old ob fa g1 s1 (by decide) true
  simp only [Bool.not_true, Bool.not_false] at u v
  linarith only [u, v]

#check @withoutA
#check @withoutB
#print axioms certificate
#print axioms withoutA
#print axioms withoutB

end Origin.OneSide
