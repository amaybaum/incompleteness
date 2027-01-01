import Reachable
import Remote

/-! A local bridge. Only the selected branch must offer its terminal probe. -/
namespace Joined
open Joint
open Remote (Scalars Mat)
variable {P G U B V Z : Type} {M : Model P G U B V Z}

section Local
variable [DecidableEq B] [DecidableEq Z]
def finish (u : U) (v : B → V) : Tree U B V := .step u (fun c => .stop (v c))

def event (b : B) (z : Z) (r : Record U B V Z) : Rat :=
  if r.history.head?.map Prod.snd = some b then if r.reply = z then 1 else 0 else 0

/-- Local version of Joint.recover_branch. The other branches may retire
    their pointers. The conclusion is an incident weight, even at zero. -/
theorem recover (closed : Closed M) (comp : Composition M) (bal : Balance M)
    {run : Scoring P U B V Z} (real : Realizes M run)
    {p : P} (hp : M.reachable p) {u : U} {v : B → V} (leg : M.legal p (finish u v))
    (b : B) (z : Z) (g : G)
    (readable : ∀ h, M.read (M.posterior (M.update p u b) h) (v b) z =
      M.weight (M.posterior (M.update p u b) h) g)
    (null : M.mass (M.update p u b) = 0 → M.weight (M.update p u b) g = 0) :
    run (finish u v) p (event b z) = M.weight (M.update p u b) g := by
  have hu := ((comp.step p hp u _).mp leg).1
  have ev : ∀ x : Record U B V Z × Rat, x.2 * event b z x.1 = firstReply b z x := by
    intro x
    simp only [event, firstReply]
    split <;> try split
    all_goals simp only [Rat.mul_one, Rat.mul_zero]
  rw [realize_table M closed comp real _ _ hp leg, score]
  simp only [ev, finish, records, total_flat]
  refine Eq.trans ?_ (total_isolate M.reports b (fun c => M.weight (M.update p u c) g))
  apply congrArg (total M.reports.items)
  funext c
  unfold extend
  by_cases pos : 0 < M.mass (M.update p u c)
  · rw [dif_pos pos, total_map, total_map]
    by_cases eq : c = b
    · subst c
      simp only [firstReply, tag, List.head?_cons, Option.map_some, if_true]
      refine Eq.trans (total_isolate M.replies z
        (fun w => M.mass (M.update p u b) * M.read (M.posterior (M.update p u b) pos)
          (v b) w)) ?_
      rw [readable pos]
      exact undo M (closed p hp u hu b pos) (some g)
    · simp only [firstReply, tag, List.head?_cons, Option.map_some, Option.some.injEq,
        if_neg eq, total_zero]
  · rw [dif_neg pos, total]
    by_cases eq : c = b
    · subst c
      rw [if_pos rfl]
      exact (null (Rat.le_antisymm (Rat.not_lt.mp pos) ((bal.step p hp u hu).2 b))).symm
    · rw [if_neg eq]
end Local

variable {I R J E H C : Type} [DecidableEq I] [Scalars C]

/-- I is the retained system, R the spectator and J the read side.
    The system tests span. The spectator need not offer coherent probes. -/
structure Survey (G I R J E H C : Type) [DecidableEq I] [Scalars C] where
  sys : Alphabet I
  ref : Alphabet R
  ptr : Alphabet J
  atKey : E → H → G
  cast : Rat → C
  sysTest : E → Mat I C
  refTest : H → Mat R C
  spans : ∀ i j, Remote.Span sysTest (Remote.unit i j)
  D : Mat ((I × R) × J) C
  F : Mat J C
  evolve : Mat ((I × R) × J) C → Mat ((I × R) × J) C
  pull : Mat R C → Mat R C
  motion : ∀ h, Remote.cut ref.items (refTest h) (Remote.move (evolve D)) =
    Remote.cut ref.items (pull (refTest h)) (Remote.move D)

namespace Survey
variable (s : Survey G I R J E H C)

def forecast (e : E) (h : H) : C :=
  Remote.joint s.sys.items s.ptr.items
    (Remote.cut s.ref.items (s.pull (s.refTest h)) (Remote.move s.D)) (s.sysTest e) s.F

def Observed (M : Model P G U B V Z) (x : P) (Y : Mat (I × R) C) : Prop :=
  ∀ e h, s.cast (M.weight x (s.atKey e h)) =
    Remote.joint s.sys.items s.ref.items Y (s.sysTest e) (s.refTest h)

def Fit (M : Model P G U B V Z) (x : P) : Prop :=
  ∀ e h, s.cast (M.weight x (s.atKey e h)) = s.forecast e h

/-- The chosen reply on the chosen branch implements that one coordinate.
    Neither terminal access to all coordinates nor balance of unobserved
    alternatives is inferred from the selected data. -/
def Calibration [DecidableEq B] [DecidableEq Z]
    (M : Model P G U B V Z) (run : Scoring P U B V Z) (p : P) (u : U) (b : B) : Prop :=
  ∀ e h, ∃ (v : B → V) (z : Z), M.legal p (finish u v) ∧
    (∀ pos, M.read (M.posterior (M.update p u b) pos) (v b) z =
      M.weight (M.posterior (M.update p u b) pos) (s.atKey e h)) ∧
    (M.mass (M.update p u b) = 0 → M.weight (M.update p u b) (s.atKey e h) = 0) ∧
    s.cast (run (finish u v) p (event b z)) = s.forecast e h

theorem fit [DecidableEq B] [DecidableEq Z]
    (closed : Closed M) (comp : Composition M) (bal : Balance M)
    {run : Scoring P U B V Z} (real : Realizes M run) {p : P} (hp : M.reachable p)
    {u : U} {b : B} (test : s.Calibration M run p u b) :
    s.Fit M (M.update p u b) := by
  intro e h
  obtain ⟨v, z, leg, read, zero, eq⟩ := test e h
  rw [← recover closed comp bal real hp leg b z _ read zero]
  exact eq

theorem fit_same {x y : P} (eq : Same M x y) (hx : s.Fit M x) : s.Fit M y := by
  intro e h
  rw [← eq.2]
  exact hx e h

/-- Joint weights on the delivered output identify each tested reference
    slice, prior to normalization and without assuming the desired slices. -/
theorem slices {x : P} {Y : Mat (I × R) C} (hx : s.Fit M x) (hy : s.Observed M x Y)
    (h : H) :
    Remote.cut s.ref.items (s.refTest h) Y =
      Remote.cut s.ptr.items s.F (Remote.cut s.ref.items (s.pull (s.refTest h)) (Remote.move s.D)) := by
  apply Remote.separate s.sys.items s.sys.distinct s.sys.complete s.sysTest s.spans
  intro e
  rw [Remote.dual, Remote.dual]
  exact (hy e h).symm.trans (hx e h)

theorem full [DecidableEq R] (frame : ∀ a b, Remote.Span s.refTest (Remote.unit a b))
    {x : P} {Y : Mat (I × R) C} (hx : s.Fit M x) (hy : s.Observed M x Y) :
    Y = Remote.cut s.ptr.items s.F (s.evolve s.D) :=
  Remote.transfer s.ref.items s.ref.distinct s.ref.complete s.refTest frame _ _ _ _
    _ _ s.motion (s.slices hx hy)

/-- One calibrated preparation transports to a matched reachable one,
    conditional on the menu and branch obligations of B. -/
theorem matched [DecidableEq B] [DecidableEq Z] [DecidableEq R]
    (frame : ∀ a b, Remote.Span s.refTest (Remote.unit a b))
    (closed : Closed M) (comp : Composition M) (bal : Balance M)
    {run : Scoring P U B V Z} (real : Realizes M run) (menus : Menu M) (stable : Branch M)
    {p q : P} (pq : Matched M p q) {u : U} (hu : M.action p u) {b : B}
    (test : s.Calibration M run p u b) {Y : Mat (I × R) C}
    (out : s.Observed M (M.update q u b) Y) :
    M.action q u ∧ M.mass (M.update p u b) = M.mass (M.update q u b) ∧
      Y = Remote.cut s.ptr.items s.F (s.evolve s.D) := by
  have hq := ((menus p q pq).1 u).mp hu
  have eq := stable p q pq u hu hq b
  exact ⟨hq, eq.1, s.full frame (s.fit_same eq (s.fit closed comp bal real pq.1 test)) out⟩
end Survey
end Joined
#print axioms Joined.recover
#print axioms Joined.Survey.fit
#print axioms Joined.Survey.slices
#print axioms Joined.Survey.full
#print axioms Joined.Survey.matched

namespace Joined
open Joint
open Remote (Scalars Mat)
variable {P G U B V Z I R J E H C : Type} [DecidableEq I] [Scalars C]
variable {M : Model P G U B V Z}

/-- For a spectator read only in its stored basis, allow no coherences
    between its classical labels. -/
def Blocks (Y : Mat (I × R) C) : Prop :=
  ∀ i j a b, a ≠ b → Y (i,a) (j,b) = 0

namespace Survey
variable (s : Survey G I R J E H C)

omit [DecidableEq I] in
theorem blocks_cut (ys : List J) (F : Mat J C) (D : Mat ((I × R) × J) C)
    (off : Blocks (Remote.move D)) : Blocks (Remote.cut ys F D) := by
  intro i j a b ne
  have hz (u v : J) : D ((i,a),v) ((j,b),u) = 0 := off (i,v) (j,u) a b ne
  simp only [Remote.cut, hz, Scalars.mulZero, Remote.sum_zero]

theorem stored [DecidableEq R]
    (basis : ∀ a, ∃ h, s.refTest h = Remote.unit a a)
    (source : Blocks (Remote.move (s.evolve s.D)))
    {x : P} {Y : Mat (I × R) C} (output : Blocks Y)
    (hx : s.Fit M x) (hy : s.Observed M x Y) :
    Y = Remote.cut s.ptr.items s.F (s.evolve s.D) := by
  funext l r
  obtain ⟨i,a⟩ := l
  obtain ⟨j,b⟩ := r
  by_cases ab : a = b
  · subst b
    obtain ⟨h, sel⟩ := basis a
    have eq := (s.slices hx hy h).trans
      (Remote.evolved_slices _ s.ptr.items _ s.F _ _ _ (s.motion h)).symm
    rw [sel, Remote.picked _ s.ref.distinct s.ref.complete,
      Remote.picked _ s.ref.distinct s.ref.complete] at eq
    exact congrFun (congrFun eq i) j
  · exact (output i j a b ab).trans (blocks_cut _ _ _ source i j a b ab).symm

/-- Either spanning probes or the stored-bit case can support the same
    downstream call. It is enough to identify only the two delivered
    matrices on this cut. -/
theorem same_of_output {x y : P} {X Y : Mat (I × R) C}
    (report : Mat (I × R) C → Option G → Rat)
    (left : ∀ i, coord M x i = report X i)
    (right : ∀ i, coord M y i = report Y i)
    (xId : X = Remote.cut s.ptr.items s.F (s.evolve s.D))
    (yId : Y = Remote.cut s.ptr.items s.F (s.evolve s.D)) :
    Same M x y := by
  have h (i : Option G) : coord M x i = coord M y i := by rw [left, right, xId, yId]
  exact ⟨h none, funext fun g => h (some g)⟩

end Survey

/-- Failure if an undeclared coherent spectator is allowed. The two
    matrices can be the |+⟩ and |−⟩ densities for h=1/2, n=−1/2. -/
theorem stored_insufficient (h n : C) (hne : h ≠ n) (rs : Alphabet Bool) :
    ∃ X Y : Mat (Unit × Bool) C, X ≠ Y ∧
      ∀ a : Bool, Remote.cut rs.items (Remote.unit a a) X = Remote.cut rs.items (Remote.unit a a) Y := by
  refine ⟨fun _ _ => h, fun x y => if x.2 = y.2 then h else n, ?_, ?_⟩
  · intro eq
    exact hne (congrFun (congrFun eq ((),false)) ((),true))
  · intro a
    rw [Remote.picked rs.items rs.distinct rs.complete, Remote.picked rs.items rs.distinct rs.complete]
    simp

end Joined
#print axioms Joined.Survey.stored
#print axioms Joined.Survey.same_of_output
#print axioms Joined.stored_insufficient
