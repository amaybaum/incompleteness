import History
import Geometry

/-!
# From assignment vectors to the exterior prediction limit

Each sign is constructed on one block. The proof uses only the six
cross-context families in Reduced, then specializes to R. The imported
certificate receives proved identities for the actual score.
-/

open EarlyGuess EarlyGuess.Guess EarlyGuess.Setting
open scoped RealInnerProductSpace

namespace Origin
noncomputable section
set_option autoImplicit false

variable {E : Type*} [NormedAddCommGroup E]

section Real
variable [InnerProductSpace ℝ E] {d : D E} {g : Guess} {X Y : SignOp E}

/-- The first answer argument in each action is the shared local answer. -/
def ActsA (d : D E) (g : Guess) (x : Setting) (X : SignOp E) : Prop :=
  ∀ y a b, X.op (c d g x y a b) = if a then c d g x y a b else -(c d g x y a b)

def ActsB (d : D E) (g : Guess) (y : Setting) (Y : SignOp E) : Prop :=
  ∀ x b a, Y.op (c d g x y a b) = if b then c d g x y a b else -(c d g x y a b)

theorem aliceSign (d : D E) (g : Guess) (x : Setting)
    (r : ∀ y y' b b', ⟪c d g x y true b, c d g x y' false b'⟫ = 0) :
    ∃ X : SignOp E, ActsA d g x X :=
  buildSign (fun y a b => c d g x y a b) r

theorem bobSign (d : D E) (g : Guess) (y : Setting)
    (r : ∀ x x' a a', ⟪c d g x y a true, c d g x' y a' false⟫ = 0) :
    ∃ Y : SignOp E, ActsB d g y Y :=
  buildSign (fun x b a => c d g x y a b) r

theorem allSettings (r : R d) (g : Guess) :
    (∀ x, ∃ X : SignOp E, ActsA d g x X) ∧ (∀ y, ∃ Y : SignOp E, ActsB d g y Y) :=
  ⟨fun x => aliceSign d g x fun y y' b b' =>
    r.alice g x y y' true b false b' (by decide),
   fun y => bobSign d g y fun x x' a a' =>
    r.bob g x x' y a true a' false (by decide)⟩

theorem freshSigns (r : Reduced d) (g : Guess) :
    ∃ X Y : SignOp E, ActsA d g fresh X ∧ ActsB d g fresh Y := by
  obtain ⟨X,hx⟩ := aliceSign d g fresh fun y y' b b' =>
    r.freshA g y y' true b false b' (by decide)
  obtain ⟨Y,hy⟩ := bobSign d g fresh fun x x' a a' =>
    r.freshB g x x' a true a' false (by decide)
  exact ⟨X,Y,hx,hy⟩

/-- The only cross-context conflict needed here is on old Bob. -/
theorem cancelMember (r : OldB d) (l : Cal d) (hx : ActsA d g fresh X)
    (t j : Setting) (ht : Old t) (hj : Old j) (e : memberJ t j = 1) :
    ⟪left d g t false, X.op (B d g j)⟫ = 0 := by
  have orth (a : Bool) := r g t fresh j hj (.inl ⟨ht,rfl⟩) false false a true (by decide)
  rw [row d g t j false, forbiddenLeft l t j ht hj e g, zero_add,
    B, col d g fresh j true, map_add, hx j true true, hx j false true]
  change ⟪c d g t j false false,c d g fresh j true true + -c d g fresh j false true⟫ = 0
  rw [inner_add_right, inner_neg_right, orth true, orth false, neg_zero, add_zero]

/-- The Y cancellation takes place entirely inside (t,fresh). -/
theorem cancelY (h : H d) (hy : ActsB d g fresh Y) (t : Setting) :
    ⟪S d g - A d g t,Y.op (A d g t)⟫ = 0 := by
  rw [complement, row d g t fresh false, A, row d g t fresh true,
    map_add, hy t true true, hy t false true]
  change ⟪c d g t fresh false true + c d g t fresh false false,
           c d g t fresh true true + -c d g t fresh true false⟫ = 0
  simp [inner_add_right, inner_add_left, cellDot h]

theorem cancellations (h : H d) (r : Reduced d) (l : Cal d)
    (hx : ActsA d g fresh X) (hy : ActsB d g fresh Y) (t : Setting) (ht : Old t) :
    Cancels X Y (S d g) (A d g t) := by
  refine ⟨?_, ?_, cancelY h hy t⟩
  · rw [complement, real_inner_comm, leftOrth h]
  · obtain ⟨hj,hk,_,ej,ek,_⟩ := pairSpec t ht
    rw [complement, decompose h r.oldA l t ht g, map_add, inner_add_right,
      cancelMember r.oldB l hx t _ ht hj ej, cancelMember r.oldB l hx t _ ht hk ek, add_zero]

/-- The signed overlaps in a single block include the guess probability. -/
theorem rowSign (h : H d) (hy : ActsB d g fresh Y) (t : Setting) :
    ⟪A d g t, Y.op (S d g)⟫ = p d g t fresh true true - p d g t fresh true false := by
  rw [A, row d g t fresh true, inner_add_left, ← Y.sym, ← Y.sym,
    hy t true true, hy t false true]
  change ⟪c d g t fresh true true,S d g⟫ + ⟪-c d g t fresh true false,S d g⟫ = _
  rw [inner_neg_left, cellTotal h, cellTotal h, sub_eq_add_neg]

theorem colSign (h : H d) (hx : ActsA d g fresh X) (j : Setting) :
    ⟪B d g j, X.op (S d g)⟫ = p d g fresh j true true - p d g fresh j false true := by
  rw [B, col d g fresh j true, inner_add_left, ← X.sym, ← X.sym,
    hx j true true, hx j false true]
  change ⟪c d g fresh j true true,S d g⟫ + ⟪-c d g fresh j false true,S d g⟫ = _
  rw [inner_neg_left, cellTotal h, cellTotal h, sub_eq_add_neg]

theorem signedX (h : H d) (r : OldA d) (l : Cal d) {U : SignOp E}
    (hx : ActsA d g3 fresh X) (hu : ActsA d g1 fresh U) (t : Setting) (ht : Old t) :
    ⟪A d g3 t, X.op (S d g3)⟫ + ⟪A d g1 t, U.op (S d g1)⟫ = sumD t / 5 := by
  obtain ⟨hj,hk,_⟩ := pairSpec t ht
  have e := mixedX l _ hj
  have f := mixedX l _ hk
  unfold q at e f
  simp only [decompose h r l t ht, inner_add_left, colSign h hx, colSign h hu, sumD]
  linarith only [e, f]

theorem signedY (h : H d) (l : Cal d) {W : SignOp E}
    (hy : ActsB d g3 fresh Y) (hw : ActsB d g1 fresh W) (t : Setting) (ht : Old t) :
    ⟪A d g3 t, Y.op (S d g3)⟫ + ⟪A d g1 t, W.op (S d g1)⟫ = -sumD t / 5 := by
  have e := mixedY l t ht
  unfold q at e
  rw [rowSign h hy, rowSign h hw]
  linarith only [e]

/-- The actual agreement event at the fresh pair. -/
def P (d : D E) (g : Guess) : E :=
  c d g fresh fresh true true + c d g fresh fresh false false

theorem normP (h : H d) (g : Guess) :
    ‖P d g‖^2 = p d g fresh fresh true true + p d g fresh fresh false false := by
  rw [P, norm_add_sq_real, h g fresh fresh true true false false (.inl (by decide)),
    mul_zero, add_zero]
  rfl

theorem innerP (h : H d) (g : Guess) : ⟪S d g,P d g⟫ = ‖P d g‖^2 := by
  rw [real_inner_comm, normP h, P, inner_add_left, cellTotal h, cellTotal h]

theorem totalP (h : H d) (l : Cal d) : ‖P d g3‖^2 + ‖P d g1‖^2 = 7/10 := by
  have e := agreeMass l
  unfold q at e
  rw [normP h, normP h]
  linarith only [e]

/-- Both choices of orientation are needed because the sign reverses in block 1. -/
theorem pairAction (hx : ActsA d g fresh X) (hy : ActsB d g fresh Y) :
    X.op (P d g) = Y.op (P d g) ∧ half X Y (P d g) = 0 ∧ half Y X (P d g) = 0 ∧
    (half X Y (c d g fresh fresh true false) = c d g fresh fresh true false ∧
     half X Y (c d g fresh fresh false true) = -c d g fresh fresh false true) ∧
    (half Y X (c d g fresh fresh false true) = c d g fresh fresh false true ∧
     half Y X (c d g fresh fresh true false) = -c d g fresh fresh true false) := by
  have e : X.op (P d g) = Y.op (P d g) := by
    rw [P, map_add, map_add, hx fresh true true, hx fresh false false,
      hy fresh true true, hy fresh false false]
  refine ⟨e, half_vanish X Y _ e, half_vanish Y X _ e.symm, ?_, ?_⟩
  · exact half_disagree X Y _ _ (hx fresh true false) (hy fresh false true)
      (hx fresh false true) (hy fresh true false)
  · exact half_disagree Y X _ _ (hy fresh true false) (hx fresh false true)
      (hy fresh false true) (hx fresh true false)

/-- Sufficiency after deleting old Alice across old and fresh Bob, and
old Bob across two old Alice settings. Every other family remains. -/
theorem reduced_floor (d : D E) (h : H d) (r : Reduced d) (l : Cal d) :
    2/105 ≤ 1 - G d := by
  obtain ⟨X,Y,hx,hy⟩ := freshSigns r g3
  obtain ⟨U,W,hu,hw⟩ := freshSigns r g1
  have h3 : Old s3 := by decide
  have h1 : Old s1 := by decide
  have x3 := signedX h r.oldA l hx hu s3 h3
  have x1 := signedX h r.oldA l hx hu s1 h1
  have y3 := signedY h l hy hw s3 h3
  have y1 := signedY h l hy hw s1 h1
  have d3 : sumD s3 = 1 := by norm_num [sumD, pair, dj, index]
  have d1 : sumD s1 = -1 := by norm_num [sumD, pair, dj, index]
  rw [d3] at x3 y3
  rw [d1] at x1 y1
  exact finish X Y U W (S d g3) (S d g1)
    (A d g3 s3) (A d g3 s1) (A d g1 s3) (A d g1 s1) (P d g3) (P d g1) (G d)
    (cancellations h r l hx hy s3 h3) (cancellations h r l hx hy s1 h1)
    (cancellations h r l hu hw s3 h3) (cancellations h r l hu hw s1 h1)
    (normTotal h l) (aliceNorm h l s3 h3) (aliceNorm h l s1 h1) (score h)
    x3 (by linarith only [x1]) (by linarith only [y3]) (by linarith only [y1])
    (innerP h g3) (innerP h g1) (totalP h l) (pairAction hx hy).1 (pairAction hu hw).1

/-- The full R implication from assignment vectors and aggregate calibration. -/
theorem history_floor (d : D E) (h : H d) (r : R d) (l : Cal d) :
    2/105 ≤ 1 - G d :=
  reduced_floor d h (reduce r) l

end Real

/-- With complex data require the full complex products to vanish. The
calibration, assignment sums and score use the original vectors and norm. -/
theorem complex_floor [InnerProductSpace ℂ E] (d : D E)
    (h : ComplexH d) (r : ComplexR d) (l : Cal d) :
    2/105 ≤ 1 - G d := by
  let : InnerProductSpace ℝ E := InnerProductSpace.complexToReal
  obtain ⟨h',r'⟩ := complexRestriction h r
  exact history_floor d h' r' l

#check @reduced_floor
#check @history_floor
#check @complex_floor

#print axioms allSettings
#print axioms cancellations
#print axioms signedX
#print axioms signedY
#print axioms pairAction
#print axioms reduced_floor
#print axioms history_floor
#print axioms complex_floor

end
end Origin

/-!
## Separate projection inclusion

Start with two families of binary orthogonal projections on a common space.
Only cross-wing pairs must commute. This direction is independent of the
prediction proof. The same signed extension applies to either guess,
including one of zero norm.
-/

namespace Origin
noncomputable section
set_option autoImplicit false
open scoped Classical

variable {E : Type*} [NormedAddCommGroup E]

/-- An atom vector supported on a single assignment. -/
private def point (u : Atom) (v : E) : Atom → E := fun w => if w = u then v else 0

private def readEvent (f : Atom → Prop) : (Atom → E) →+ E where
  toFun v := ∑ w : Atom, if f w then v w else 0
  map_zero' := by simp
  map_add' v t := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun w _ => ?_
    by_cases e : f w <;> simp [e]

private theorem readPoint (f : Atom → Prop) (u : Atom) (v : E) :
    readEvent f (point u v) = if f u then v else 0 := by
  change (∑ w : Atom, if f w then point u v w else 0) = _
  rw [Finset.sum_eq_single u]
  · simp [point]
  · intro w _ e
    simp [point, e]
  · simp

private def noneOn : Setting → Bool := fun _ => false
private def onlyOn (x : Setting) : Setting → Bool := fun i => decide (i = x)

/-- Inclusion-exclusion on the all-negative assignment, the ten single
positives and the twenty-five pairs with one positive on each wing. -/
def signedLift (s : Guess → E) (u v : Guess → Setting → E)
    (z : Guess → Setting → Setting → E) : D E := fun g =>
  point (noneOn,noneOn) (s g) +
  (∑ x, (point (onlyOn x,noneOn) (u g x) - point (noneOn,noneOn) (u g x))) +
  (∑ y, (point (noneOn,onlyOn y) (v g y) - point (noneOn,noneOn) (v g y))) +
  ∑ x, ∑ y,
    ((point (onlyOn x,onlyOn y) (z g x y) - point (onlyOn x,noneOn) (z g x y)) -
     (point (noneOn,onlyOn y) (z g x y) - point (noneOn,noneOn) (z g x y)))

private theorem testPair (x y i j : Setting) (v : E) :
    (if x = i ∧ y = j then v else 0) = if y = j then (if x = i then v else 0) else 0 := by
  by_cases e : y = j <;> simp [e]

theorem signedLift_events (s : Guess → E) (u v : Guess → Setting → E)
    (z : Guess → Setting → Setting → E) :
    let d := signedLift s u v z
    (∀ g, S d g = s g) ∧ (∀ g x, A d g x = u g x) ∧
    (∀ g y, B d g y = v g y) ∧ (∀ g x y, c d g x y true true = z g x y) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro g
    change readEvent (fun _ => True) (signedLift s u v z g) = _
    simp [signedLift, readPoint]
  · intro g x
    change readEvent (fun w => w.1 x = true) (signedLift s u v z g) = _
    simp [signedLift, readPoint, onlyOn, noneOn]
  · intro g y
    change readEvent (fun w => w.2 y = true) (signedLift s u v z g) = _
    simp [signedLift, readPoint, onlyOn, noneOn]
  · intro g x y
    change readEvent (fun w => w.1 x = true ∧ w.2 y = true) (signedLift s u v z g) = _
    simp [signedLift, readPoint, onlyOn, noneOn, testPair]

/-- Positive outcome projection. Its other outcome is the complementary projection. -/
structure BinaryProjection (𝕜 E : Type*) [RCLike 𝕜] [NormedAddCommGroup E]
    [InnerProductSpace 𝕜 E] where
  op : E →ₗ[𝕜] E
  sym : ∀ v w, inner 𝕜 (op v) w = inner 𝕜 v (op w)
  idem : ∀ v, op (op v) = op v

variable {𝕜 : Type*} [RCLike 𝕜] [InnerProductSpace 𝕜 E]

def BinaryProjection.act (T : BinaryProjection 𝕜 E) (b : Bool) : E →ₗ[𝕜] E :=
  if b then T.op else LinearMap.id - T.op

theorem BinaryProjection.split (T : BinaryProjection 𝕜 E) (v : E) :
    T.act true v + T.act false v = v :=
  add_sub_cancel (T.op v) v

theorem BinaryProjection.conflict (T : BinaryProjection 𝕜 E) (a b : Bool) (u v : E) (e : a ≠ b) :
    inner 𝕜 (T.act a u) (T.act b v) = 0 := by
  cases a <;> cases b
  · exact (e rfl).elim
  · change inner 𝕜 (u - T.op u) (T.op v) = 0
    rw [inner_sub_left, T.sym, T.idem, sub_self]
  · change inner 𝕜 (T.op u) (v - T.op v) = 0
    rw [inner_sub_right, T.sym u (T.op v), T.idem, T.sym, sub_self]
  · exact (e rfl).elim

theorem BinaryProjection.swap (T U : BinaryProjection 𝕜 E)
    (e : ∀ v, T.op (U.op v) = U.op (T.op v)) (a b : Bool) (v : E) :
    T.act a (U.act b v) = U.act b (T.act a v) := by
  cases a <;> cases b <;> simp [BinaryProjection.act, map_sub, e]
  module

/-- A signed lift matches the four actual projection products. -/
private theorem projectedCells (s : Guess → E) (L M : Setting → BinaryProjection 𝕜 E)
    (d : D E) (hs : ∀ g, S d g = s g)
    (hl : ∀ g x, A d g x = (L x).op (s g))
    (hm : ∀ g y, B d g y = (M y).op (s g))
    (hz : ∀ g x y, c d g x y true true = (L x).op ((M y).op (s g)))
    (g : Guess) (x y : Setting) (a b : Bool) :
    c d g x y a b = (L x).act a ((M y).act b (s g)) := by
  have leftEq : left d g x a = (L x).act a (s g) := by
    cases a
    · rw [← complement, hs, hl]
      rfl
    · exact hl g x
  have bTrue : c d g x y a true = (L x).act a ((M y).act true (s g)) := by
    cases a
    · apply add_left_cancel (a := c d g x y true true)
      rw [← col, hz]
      exact (hm g y).trans ((L x).split ((M y).op (s g))).symm
    · exact hz g x y
  cases b
  · apply add_left_cancel (a := c d g x y a true)
    rw [← row, leftEq, bTrue, ← map_add, BinaryProjection.split]
  · exact bTrue

/-- The maps are common to both state vectors. Arbitrary block norms are
allowed. The lift preserves each joint mass, each total and all full scalar
products required by H and R, over either the real or complex field. -/
theorem projection_inclusion (s : Guess → E) (L M : Setting → BinaryProjection 𝕜 E)
    (comm : ∀ x y v, (L x).op ((M y).op v) = (M y).op ((L x).op v)) :
    ∃ d : D E, Within (fun v w => inner 𝕜 v w = 0) d ∧
      Across (fun v w => inner 𝕜 v w = 0) d ∧ (∀ g, S d g = s g) ∧
      (∀ g x y, blockMass d g x y = ‖s g‖^2) ∧
      (∀ g x y a b, c d g x y a b = (L x).act a ((M y).act b (s g))) ∧
      (∀ g x y a b, p d g x y a b = ‖(L x).act a ((M y).act b (s g))‖^2) := by
  let u := fun g x => (L x).op (s g)
  let v := fun g y => (M y).op (s g)
  let z := fun g x y => (L x).op ((M y).op (s g))
  let d := signedLift s u v z
  obtain ⟨hs,hl,hm,hz⟩ := signedLift_events s u v z
  have cells := projectedCells s L M d hs hl hm hz
  have r : Across (fun v w => inner 𝕜 v w = 0) d := by
    constructor
    · intro g x y y' a b a' b' e
      rw [cells, cells]
      exact (L x).conflict _ _ _ _ e
    · intro g x x' y a b a' b' e
      rw [cells, cells, (L x).swap (M y) (comm x y), (L x').swap (M y) (comm x' y)]
      exact (M y).conflict _ _ _ _ e
  have h : Within (fun v w => inner 𝕜 v w = 0) d := by
    intro g x y a b a' b' e
    exact e.elim (r.alice g x y y a b a' b') (r.bob g x x y a b a' b')
  refine ⟨d,h,r,hs,?_,cells,?_⟩
  · let : InnerProductSpace ℝ E := InnerProductSpace.rclikeToReal 𝕜 E
    have hr : H d := by
      intro g x y a b a' b' e
      change RCLike.re (inner 𝕜 _ _) = 0
      rw [h g x y a b a' b' e, map_zero]
    intro g x y
    exact (totalMass hr g x y).symm.trans (congrArg (fun w => ‖w‖^2) (hs g))
  · intro g x y a b
    rw [p, cells]

#check @projection_inclusion
#print axioms signedLift_events
#print axioms projection_inclusion

end
end Origin
