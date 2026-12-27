import FiniteRun

/- The two reference settings in Theorem F. A readout may leave extra
   information in the transcript. Only its decoding is prescribed. -/
open Lean.Grind Std Exclusion FiniteRun
open AddCommGroup AddCommMonoid
namespace OperationalF
variable {G I X Y R : Type} [CommRing R]

/-- Every new companion invokes the whole procedure again. -/
def fresh (r : Run X R) : Nat → Run (List X) R
  | 0 => atom []
  | n+1 => bind r fun a => push (fresh r n) (List.cons a)

theorem fresh_mass (r : Run X R) (h : mass r = 1) (n : Nat) :
    mass (fresh r n) = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change r.eval (fun _ => mass (fresh r n)) = 1
    rw [ih]
    exact h

theorem fresh_congr (r : Run X R) (n : Nat) (f g : List X → R)
    (h : ∀ l, l.length = n → f l = g l) :
    (fresh r n).eval f = (fresh r n).eval g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    change r.eval (fun x => (fresh r n).eval (fun l => f (x::l))) =
           r.eval (fun x => (fresh r n).eval (fun l => g (x::l)))
    apply congrArg r.eval
    funext x
    apply ih
    intro l hl
    exact h _ (by simp [hl])

variable [AddCommGroup G]

def pathSum (x : G) : List G → G
  | [] => x
  | a::l => pathSum (x+a) l

def sumLaw (u r : Run G R) (n : Nat) : Run G R :=
  bind u fun x => push (fresh r n) (pathSum x)

/-- Independent companions, followed by a possibly random transcript.
    The kernel for the transcript can inspect the entire tuple. -/
def withReferences (r : Run G R) (n : Nat) (k : G → List G → Run Y R)
    (x : G) : Run Y R := bind (fresh r n) (k x)

def calibrated (k : G → List G → Run Y R) (decode : Y → G) (n : Nat) : Prop :=
  ∀ x l, l.length = n → push (k x l) decode = atom (pathSum x l)

theorem deterministic (record : G → List G → Y) (decode : Y → G) (n : Nat)
    (h : ∀ x l, l.length = n → decode (record x l) = pathSum x l) :
    calibrated (fun x l => atom (record x l) : G → List G → Run Y R) decode n := by
  intro x l hl
  apply run_ext
  intro f
  exact congrArg f (h x l hl)

/-- Claim of access. The same legal setting, companions, transcript rule
    and decoder apply under both hypotheses. -/
def reads (M : Menu I G Y R) (r : Run G R) (n : Nat) : Prop :=
  ∃ i k decode, M.allowed i ∧ M.kernel i = withReferences r n k ∧ calibrated k decode n

theorem decoded (u r : Run G R) (n : Nat) (k : G → List G → Run Y R)
    (decode : Y → G) (h : calibrated k decode n) :
    push (bind u (withReferences r n k)) decode = sumLaw u r n := by
  apply run_ext
  intro f
  change u.eval (fun x => (fresh r n).eval (fun l => (push (k x l) decode).eval f)) =
         u.eval (fun x => (fresh r n).eval (fun l => f (pathSum x l)))
  apply congrArg u.eval
  funext x
  apply fresh_congr
  intro l hl
  rw [h x l hl]
  rfl

def plusLaw (u r : Run G R) : Run G R := bind u fun x => push r (fun a => x + a)

theorem plus_point [DecidableEq G] (s : Space G) (u r : Run G R) :
    point (plusLaw u r) = conv s (point r) (point u) := by
  funext z
  change u.eval (fun x => r.eval (fun a => if x+a = z then 1 else 0)) = _
  simp only [expand s r]
  rw [through]
  apply congrArg (tot s.pts)
  funext a
  rw [u.mult]
  have e (x : G) : x+a = z ↔ x = z-a := by
    constructor
    · intro h
      rw [← h, add_sub_cancel]
    · intro h
      rw [h, sub_add_cancel]
  simp only [e, point]

/-- No assumption about the sign or mass of a content weight. -/
theorem sum_point [DecidableEq G] (s : Space G) (u r : Run G R) (n : Nat) :
    point (sumLaw u r n) = sums s (point r) n (point u) := by
  induction n generalizing u with
  | zero => rfl
  | succ n ih =>
    change point (sumLaw (plusLaw u r) r n) = _
    rw [ih, plus_point, sums]

theorem observed [DecidableEq G] (s : Space G) (p q : Preparation G R)
    (n : Nat) (k : G → List G → Run Y R) (decode : Y → G) (h : calibrated k decode n) :
    point (push (bind (draw s p) (withReferences (draw s q) n k)) decode) =
      sums s (mixed q) n (mixed p) := by
  rw [decoded _ _ _ _ _ h, sum_point s, mixed_draw, mixed_draw]

variable [DecidableEq G] [DecidableEq Y]

theorem fixed (s : Space G) (t : Space Y) (M : Menu I G Y R)
    (u v r : Run G R) (n : Nat) (test : reads M r n)
    (same : indistinguishable M u v) :
    sums s (point r) n (point u) = sums s (point r) n (point v) := by
  obtain ⟨i,k,d,hi,act,h⟩ := test
  have eq := from_points t (same i hi)
  rw [act] at eq
  rw [← sum_point, ← sum_point, ← decoded u _ _ _ _ h, ← decoded v _ _ _ _ h, eq]

variable [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

/-- Positive reference counts may differ between the two settings. -/
theorem from_runs (s : Space G) (t : Space Y) (M : Menu I G Y R)
    (u v : Run G R) (m n : Nat)
    (a : reads M u (m+1)) (b : reads M v (n+1))
    (same : indistinguishable M u v) : u = v := by
  have left := lower s (point u) m _ _ (fixed s t M u v u _ a same)
  have right := lower s (point v) n _ _ (fixed s t M u v v _ b same)
  exact from_points s (congrFun (exclusion s (point u) (point v) 0 left right))

theorem theorem_F (s : Space G) (t : Space Y) (M : Menu I G Y R)
    (p q : Preparation G R) (m n : Nat)
    (a : reads M (draw s p) (m+1)) (b : reads M (draw s q) (n+1))
    (same : indistinguishable M (draw s p) (draw s q)) : mixed p = mixed q := by
  rw [← mixed_draw s, ← mixed_draw s, from_runs s t M _ _ m n a b same]

/-- The converse uses the restriction to a common response on contents. -/
theorem iff_mixed (s : Space G) (t : Space Y) (M : Menu I G Y R)
    (p q : Preparation G R) (m n : Nat)
    (a : reads M (draw s p) (m+1)) (b : reads M (draw s q) (n+1)) :
    indistinguishable M (draw s p) (draw s q) ↔ mixed p = mixed q := by
  refine ⟨theorem_F s t M p q m n a b, ?_⟩
  intro h
  rw [draw_table, draw_table, h]
  exact fun _ _ _ => rfl

end OperationalF
