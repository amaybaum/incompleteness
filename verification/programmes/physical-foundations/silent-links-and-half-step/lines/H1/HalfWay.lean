/-!
Half-way stops of a disturbance (core Lean, no Mathlib).  Answers are Bool, "turned" is `!`.
-/
/-- **Half-way.** H keeps Y at every content, H twice turns X.  If the test "X after H" is one of X, Z, Y up to a turn,
then it is Z up to a turn, and H sends Z to the turned X: H is the half-step, in one of its two senses. -/
theorem halfway {Ω : Type} [Nonempty Ω] (X Y Z : Ω → Bool) (H : Ω → Ω)
    (hY : ∀ w, Y (H w) = Y w) (hX : ∀ w, X (H (H w)) = !X w)
    (fam : (∀ w, X (H w) = X w) ∨ (∀ w, X (H w) = !X w) ∨ (∀ w, X (H w) = Y w) ∨ (∀ w, X (H w) = !Y w) ∨
      (∀ w, X (H w) = Z w) ∨ (∀ w, X (H w) = !Z w)) :
    (∀ w, X (H w) = Z w ∧ Z (H w) = !X w) ∨ (∀ w, X (H w) = !Z w ∧ Z (H w) = X w) := by
  obtain ⟨w0⟩ := ‹Nonempty Ω›
  rcases fam with h | h | h | h | h | h
  · have a := hX w0; rw [h, h] at a; cases h' : X w0 <;> simp [h'] at a
  · have a := hX w0; rw [h, h] at a; cases h' : X w0 <;> simp [h'] at a
  · have a := hX w0; have b := hX (H w0); rw [h, hY] at a; rw [h (H (H w0)), hY, hY, h, a] at b
    cases h' : X w0 <;> simp [h'] at b
  · have a := hX w0; have b := hX (H w0); rw [h, hY] at a; rw [h (H (H w0)), hY, hY, h, a] at b
    cases h' : X w0 <;> simp [h'] at b
  · exact .inl fun w => ⟨h w, by rw [← h, hX]⟩
  · refine .inr fun w => ⟨h w, ?_⟩
    have := hX w; rw [h] at this; simpa using this
/-- The half-step always flips the handedness x+y+z; the full disturbance keeps it.  One hidden digit beyond x, z is needed. -/
theorem half_step_flips_hand {Ω : Type} (X Y Z : Ω → Bool) (H : Ω → Ω) (sX sZ : Bool) (s : (sX ^^ sZ) = true)
    (hY : ∀ w, Y (H w) = Y w) (hX : ∀ w, X (H w) = (Z w ^^ sX)) (hZ : ∀ w, Z (H w) = (X w ^^ sZ)) (w : Ω) :
    (X (H w) ^^ Y (H w) ^^ Z (H w)) = !(X w ^^ Y w ^^ Z w) := by
  rw [hY, hX, hZ]; revert s; cases X w <;> cases Y w <;> cases Z w <;> cases sX <;> cases sZ <;> decide
/-- So no carrier whose Y answer is x+z+const has a half-step. -/
theorem no_half_step_on_plain_pair {Ω : Type} [Nonempty Ω] (X Y Z : Ω → Bool) (H : Ω → Ω) (sX sZ k : Bool) (s : (sX ^^ sZ) = true)
    (hY : ∀ w, Y (H w) = Y w) (hX : ∀ w, X (H w) = (Z w ^^ sX)) (hZ : ∀ w, Z (H w) = (X w ^^ sZ))
    (plain : ∀ w, Y w = (X w ^^ Z w ^^ k)) : False := by
  obtain ⟨w⟩ := ‹Nonempty Ω›
  have h := half_step_flips_hand X Y Z H sX sZ s hY hX hZ w
  rw [plain, plain w] at h; revert h
  cases X w <;> cases Z w <;> cases X (H w) <;> cases Z (H w) <;> cases k <;> decide

/-! ### Two carriers: a fixed product rule and one half-step on one carrier -/
/-- labels 0 = not asked, 1 = X, 2 = Z, 3 = Y; `ans w p q` = answer of the joint test (p on carrier 1, q on carrier 2) -/
abbrev Ans (Ω : Type) := Ω → Fin 4 → Fin 4 → Bool
def sw : Fin 4 → Fin 4 | 0 => 0 | 1 => 2 | 2 => 1 | 3 => 3
def sg (sX sZ : Bool) : Fin 4 → Bool | 0 => false | 1 => sX | 2 => sZ | 3 => false
/-- `Fixed ans Set K`: whenever two compatible tests have been set, the third answer on their line follows by the sign K of the line,
the same for every content and every past. -/
def Fixed {Ω} (ans : Ans Ω) (Set : Ω → Fin 6 → Prop) (K : Fin 6 → Bool) : Prop := ∀ w,
  (Set w 0 → (ans w 1 0 ^^ ans w 0 1 ^^ ans w 1 1) = K 0) ∧   -- XI IX XX
  (Set w 1 → (ans w 2 0 ^^ ans w 0 2 ^^ ans w 2 2) = K 1) ∧   -- ZI IZ ZZ
  (Set w 2 → (ans w 1 0 ^^ ans w 0 2 ^^ ans w 1 2) = K 2) ∧   -- XI IZ XZ
  (Set w 3 → (ans w 2 0 ^^ ans w 0 1 ^^ ans w 2 1) = K 3) ∧   -- ZI IX ZX
  (Set w 4 → (ans w 1 1 ^^ ans w 2 2 ^^ ans w 3 3) = K 4) ∧   -- XX ZZ YY
  (Set w 5 → (ans w 2 1 ^^ ans w 1 2 ^^ ans w 3 3) = K 5)     -- ZX XZ YY
/-- the half-step exchanges X and Z of carrier 1; so it exchanges the lines like this -/
def lineSw : Fin 6 → Fin 6 | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | 4 => 5 | 5 => 4
/-- **One half-step, two carriers.** If the rule is fixed, a half-step on carrier 1 exists (as a map of the contents, taking set lines
to set lines) and the lines 1, 0, 4 can be set, then the six signs of the square add up to 1: no list of nine answers obeys them. -/
theorem half_step_square {Ω} (ans : Ans Ω) (Set : Ω → Fin 6 → Prop) (K : Fin 6 → Bool) (fix : Fixed ans Set K)
    (H : Ω → Ω) (sX sZ : Bool) (s : (sX ^^ sZ) = true)
    (hH : ∀ w p q, ans (H w) p q = (ans w (sw p) q ^^ sg sX sZ p))
    (hS : ∀ w l, Set w l → Set (H w) (lineSw l))
    (e0 : ∃ w, Set w 0) (e1 : ∃ w, Set w 1) (e4 : ∃ w, Set w 4) :
    (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true := by
  obtain ⟨a, ha⟩ := e0; obtain ⟨b, hb⟩ := e1; obtain ⟨c, hc⟩ := e4
  have a1 := (fix a).1 ha; have a2 := (fix (H a)).2.2.2.1 (hS a 0 ha)
  have b1 := (fix b).2.1 hb; have b2 := (fix (H b)).2.2.1 (hS b 1 hb)
  have c1 := (fix c).2.2.2.2.1 hc; have c2 := (fix (H c)).2.2.2.2.2 (hS c 4 hc)
  simp only [hH, sw, sg] at a2 b2 c2
  rw [← a1, ← a2, ← b1, ← b2, ← c1, ← c2]; clear a1 a2 b1 b2 c1 c2 ha hb hc hS hH fix
  revert s
  generalize ans a 1 0 = x1; generalize ans a 0 1 = x2; generalize ans a 1 1 = x3
  generalize ans b 2 0 = y1; generalize ans b 0 2 = y2; generalize ans b 2 2 = y3
  generalize ans c 1 1 = z1; generalize ans c 2 2 = z2; generalize ans c 3 3 = z3
  revert x1 x2 x3 y1 y2 y3 z1 z2 z3 sX sZ; decide
theorem no_list (K : Fin 6 → Bool) (h : (K 0 ^^ K 1 ^^ K 2 ^^ K 3 ^^ K 4 ^^ K 5) = true) (v : Fin 4 → Fin 4 → Bool) :
    ¬ ((v 1 0 ^^ v 0 1 ^^ v 1 1) = K 0 ∧ (v 2 0 ^^ v 0 2 ^^ v 2 2) = K 1 ∧ (v 1 0 ^^ v 0 2 ^^ v 1 2) = K 2 ∧
       (v 2 0 ^^ v 0 1 ^^ v 2 1) = K 3 ∧ (v 1 1 ^^ v 2 2 ^^ v 3 3) = K 4 ∧ (v 2 1 ^^ v 1 2 ^^ v 3 3) = K 5) := by
  rintro ⟨h0, h1, h2, h3, h4, h5⟩
  rw [← h0, ← h1, ← h2, ← h3, ← h4, ← h5] at h; clear h0 h1 h2 h3 h4 h5
  revert h
  generalize v 1 0 = a; generalize v 0 1 = b; generalize v 1 1 = c; generalize v 2 0 = d; generalize v 0 2 = e
  generalize v 2 2 = f; generalize v 1 2 = g; generalize v 2 1 = i; generalize v 3 3 = j
  revert a b c d e f g i j; decide

/-- Both together are possible: contents with a list of answers and one set line, signs 0,0,0,0,1,0 (the quantum ones).
So `half_step_square` is not vacuous; the list is obeyed on the set line only. -/
def lineSum (v : Fin 4 → Fin 4 → Bool) : Fin 6 → Bool
  | 0 => v 1 0 ^^ v 0 1 ^^ v 1 1 | 1 => v 2 0 ^^ v 0 2 ^^ v 2 2 | 2 => v 1 0 ^^ v 0 2 ^^ v 1 2
  | 3 => v 2 0 ^^ v 0 1 ^^ v 2 1 | 4 => v 1 1 ^^ v 2 2 ^^ v 3 3 | 5 => v 2 1 ^^ v 1 2 ^^ v 3 3
/-- signs of the six lines: only XX, ZZ, YY is turned -/
def KK : Fin 6 → Bool | 4 => true | _ => false
theorem both_possible : ∃ (Ω : Type) (ans : Ans Ω) (Set : Ω → Fin 6 → Prop) (K : Fin 6 → Bool) (H : Ω → Ω) (sX sZ : Bool),
    Fixed ans Set K ∧ (sX ^^ sZ) = true ∧ (∀ w p q, ans (H w) p q = (ans w (sw p) q ^^ sg sX sZ p)) ∧
    (∀ w l, Set w l → Set (H w) (lineSw l)) ∧ ∀ l, ∃ w, Set w l := by
  refine ⟨Fin 4 → Fin 4 → Bool, id, fun v l => lineSum v l = KK l, KK, fun v p q => (v (sw p) q ^^ sg false true p), false, true,
    ?_, rfl, fun _ _ _ => rfl, ?_, ?_⟩
  · intro v; exact ⟨id, id, id, id, id, id⟩
  · intro v l h; revert h
    match l with
    | 0 | 1 | 2 | 3 | 4 | 5 =>
      simp only [lineSum, lineSw, sw, sg, KK]
      generalize v 1 0 = a; generalize v 0 1 = b; generalize v 1 1 = c; generalize v 2 0 = d; generalize v 0 2 = e
      generalize v 2 2 = f; generalize v 1 2 = g; generalize v 2 1 = i; generalize v 3 3 = j
      clear v
      cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases i <;> cases j <;> decide
  · intro l
    exact ⟨fun p q => p == 3 && q == 3 && KK l, by revert l; decide⟩

/-! ### Each ingredient alone is ordinary: two classical worlds of two separate carriers -/
abbrev T := Bool × Bool × Bool                       -- token on one of 8 places: x, y, z
def one (s : T) : Fin 4 → Bool | 0 => false | 1 => s.1 | 2 => s.2.2 | 3 => s.2.1
def tok : Ans (T × T) := fun w p q => one w.1 p ^^ one w.2 q
def qt (s : T) : T := (s.2.2, s.2.1, !s.1)            -- one step along the ring of four places around the Y axis
def turnOne (s : T) : Fin 4 → T | 0 => s | 1 => (s.1, !s.2.1, !s.2.2) | 2 => (!s.1, !s.2.1, s.2.2) | 3 => (!s.1, s.2.1, !s.2.2)
def kick (w : T × T) (p q : Fin 4) : T × T := (turnOne w.1 p, turnOne w.2 q)
def clash (p q : Fin 4) : Bool := p != 0 && q != 0 && p != q
def hand (s : T) : Bool := s.1 ^^ s.2.1 ^^ s.2.2
/-- **Token world**: the half-step exists and twice it is the kick of Y; every question keeps the answers of all compatible questions;
the product signs exist, are kept by all questions, but are the stored handednesses, turned by the half-step. -/
theorem token_world : ∀ w : T × T,
    (∀ p q, tok (qt w.1, w.2) p q = (tok w (sw p) q ^^ sg false true p)) ∧ (qt (qt w.1), w.2) = kick w 3 0 ∧
    (∀ p q p' q', (clash p p' ^^ clash q q') = false → tok (kick w p q) p' q' = tok w p' q') ∧
    (tok w 1 1 ^^ tok w 2 2 ^^ tok w 3 3) = (hand w.1 ^^ hand w.2) ∧
    (tok w 2 1 ^^ tok w 1 2 ^^ tok w 3 3) = (hand w.1 ^^ hand w.2) ∧
    (hand (qt w.1) = !hand w.1) ∧ ∀ p, hand (turnOne w.1 p) = hand w.1 := by
  rintro ⟨⟨a, b, c⟩, d, e, f⟩; revert a b c d e f; decide +kernel
/-- so in the token world no fixed sign exists for the line XX, ZZ, YY -/
theorem token_sign_not_fixed : ¬ ∃ k, ∀ w : T × T, (tok w 1 1 ^^ tok w 2 2 ^^ tok w 3 3) = k := by
  rintro ⟨k, h⟩
  have a := h ((false, false, false), (false, false, false))
  have b := h ((true, false, false), (false, false, false))
  revert a b; cases k <;> decide
/-- **Plain world**: all contents right-handed.  All signs are fixed (0), the silent mirror X <-> Z exists.
`mirror_push`: a push whose controller carries a phase gives the kick in two ticks, keeps y at each tick, and its half-way
operation is the silent mirror: the controller is not in the same state for the second tick. -/
def plain (s : Bool × Bool) : T := (s.1, s.1 ^^ s.2, s.2)
def mirPush (a : (Bool × Bool) × Bool) : (Bool × Bool) × Bool := ((a.1.2 ^^ a.2, a.1.1 ^^ a.2), !a.2)
theorem plain_world : ∀ a b : Bool × Bool, (fun w : T × T =>
    (tok w 1 0 ^^ tok w 0 1 ^^ tok w 1 1) = false ∧ (tok w 1 1 ^^ tok w 2 2 ^^ tok w 3 3) = false ∧ (tok w 2 1 ^^ tok w 1 2 ^^ tok w 3 3) = false ∧
    (∀ p, one (plain (a.2, a.1)) p = one (plain a) (sw p))) (plain a, plain b) := by
  rintro ⟨a, b⟩ ⟨c, d⟩; revert a b c d; decide +kernel
theorem mirror_push : ∀ a : (Bool × Bool) × Bool, mirPush (mirPush a) = ((!a.1.1, !a.1.2), a.2) ∧
    ((mirPush a).1.1 ^^ (mirPush a).1.2) = (a.1.1 ^^ a.1.2) ∧ mirPush ((a.1), false) = ((a.1.2, a.1.1), true) := by
  rintro ⟨⟨a, b⟩, c⟩; revert a b c; decide

/-! ### What is in the pointer half-way -/
/-- **A half-question reads.** One tick moves the pointer by `P y`, y the asked answer.  If two ticks from the ready pointer q0 record y,
then one tick already tells y, from q0 or from the pointer as it is half-way. -/
theorem one_tick_reads {Q : Type} (P : Bool → Q → Q) (q0 : Q) (h : P true (P true q0) ≠ P false (P false q0)) :
    P true q0 ≠ P false q0 ∨ (P true q0 = P false q0 ∧ P true (P false q0) ≠ P false (P false q0)) := by
  by_cases e : P true q0 = P false q0
  · exact .inr ⟨e, by rwa [e] at h⟩
  · exact .inl e
#print axioms halfway
#print axioms no_half_step_on_plain_pair
#print axioms half_step_square
#print axioms no_list
#print axioms both_possible
#print axioms token_world
#print axioms token_sign_not_fixed
#print axioms plain_world
#print axioms mirror_push
#print axioms one_tick_reads
