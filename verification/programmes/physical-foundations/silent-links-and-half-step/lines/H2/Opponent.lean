/-!
The sign-free world against the quantum sign (core Lean, no Mathlib).
"Stored answers": in every hidden state every question has one answer, the same whatever else is asked. No size limit on the hidden states.
-/
namespace H2
/-! ### 1. Stored answers, a half step, and "two answers fix the third" do not go together -/
/-- nine questions for two carriers: three on each, and three joint ones (same letter on both) -/
inductive Q | X1 | Y1 | Z1 | X2 | Y2 | Z2 | XX | YY | ZZ
open Q
def carrier1 : Q → Nat | X1 => 1 | Y1 => 2 | Z1 => 3 | X2 => 0 | Y2 => 0 | Z2 => 0 | XX => 1 | YY => 2 | ZZ => 3
def carrier2 : Q → Nat | X1 => 0 | Y1 => 0 | Z1 => 0 | X2 => 1 | Y2 => 2 | Z2 => 3 | XX => 1 | YY => 2 | ZZ => 3
def ex1 (a b : Nat) : Bool := a != 0 && b != 0 && a != b
/-- p and q exclude each other: they differ on an odd number of carriers -/
def excl (p q : Q) : Bool := ex1 (carrier1 p) (carrier1 q) ^^ ex1 (carrier2 p) (carrier2 q)
/-- A digit that can be found out by three questions which do not disturb each other. -/
def digit {L : Type _} (ans : Q → L → Bool) (p q r : Q) (l : L) : Bool := ans p l ^^ ans q l ^^ ans r l
/-- Asking p can turn exactly the answers of the questions p excludes. -/
def Kicks {L : Type _} (ans : Q → L → Bool) (kick : Q → L → L) : Prop := ∀ p q l, ans q (kick p l) = (ans q l ^^ excl p q)
/-- **No immune digit.** What three compatible questions find out, and no question ever changes, is the same in all hidden states. -/
def NoImmune {L : Type _} (ans : Q → L → Bool) (kick : Q → L → L) : Prop :=
  ∀ p q r, excl p q = false → excl q r = false → excl p r = false →
    (∀ t l, digit ans p q r (kick t l) = digit ans p q r l) → ∀ l m, digit ans p q r l = digit ans p q r m
/-- An act on carrier 1 that exchanges X and Z (answers turned by sX, sZ), keeps the answer to Y, and does not touch carrier 2. -/
def Exchange {L : Type _} (ans : Q → L → Bool) (sX sZ : Bool) (H : L → L) : Prop :=
  (∀ l, ans X1 (H l) = (ans Z1 l ^^ sX)) ∧ (∀ l, ans Z1 (H l) = (ans X1 l ^^ sZ)) ∧ (∀ l, ans Y1 (H l) = ans Y1 l) ∧
  (∀ l, ans X2 (H l) = ans X2 l) ∧ (∀ l, ans Y2 (H l) = ans Y2 l) ∧ (∀ l, ans Z2 (H l) = ans Z2 l)

/-- on such a line every question excludes none or two, so its sum never changes -/
theorem line_immune {L : Type _} {ans : Q → L → Bool} {kick : Q → L → L} (k : Kicks ans kick) {t p q r : Q}
    (e : (excl t p ^^ excl t q ^^ excl t r) = false) (l : L) : digit ans p q r (kick t l) = digit ans p q r l := by
  have kp := k t p l; have kq := k t q l; have kr := k t r l
  simp only [digit]; rw [kp, kq, kr]; revert e
  generalize ans p l = a; generalize ans q l = b; generalize ans r l = c
  generalize excl t p = x; generalize excl t q = y; generalize excl t r = z; clear kp kq kr
  revert a b c x y z; decide
/-- the sum of the three answers is one and the same in all hidden states -/
def Fixed {L : Type _} (ans : Q → L → Bool) (p q r : Q) : Prop := ∀ l m, digit ans p q r l = digit ans p q r m
/-- **Two answers fix the third** on the four lines used: a joint answer is fixed by the two single ones, and YY by XX and ZZ.
(Two carriers never hold more than two digits that can be found out together.) -/
def Lines {L : Type _} (ans : Q → L → Bool) : Prop := Fixed ans X1 X2 XX ∧ Fixed ans Y1 Y2 YY ∧ Fixed ans Z1 Z2 ZZ ∧ Fixed ans XX ZZ YY
/-- If the first two answers fix the third in ANY way g, and asking turns exactly the excluded answers, the way is a sum. -/
theorem determined_fixed {L : Type _} {ans : Q → L → Bool} {kick : Q → L → L} (k : Kicks ans kick) (p q r u v : Q)
    (e : (excl u p && !excl u q && excl u r && !excl v p && excl v q && excl v r) = true)
    (g : Bool → Bool → Bool) (d : ∀ l, ans r l = g (ans p l) (ans q l)) : Fixed ans p q r := by
  simp only [Bool.and_eq_true, Bool.not_eq_true'] at e
  obtain ⟨⟨⟨⟨⟨e1, e2⟩, e3⟩, e4⟩, e5⟩, e6⟩ := e
  intro l m
  have a := d (kick u l); have b := d (kick v l); have c := d (kick u (kick v l)); have o := d l; have w := d m
  simp only [k u, k v, e1, e2, e3, e4, e5, e6] at a b c
  simp only [digit]; revert a b c o w
  generalize ans p l = x; generalize ans q l = y; generalize ans r l = z; generalize ans p m = x'; generalize ans q m = y'; generalize ans r m = z'
  cases x <;> cases y <;> cases x' <;> cases y' <;> simp <;>
    (generalize g false false = g0; generalize g false true = g1; generalize g true false = g2; generalize g true true = g3
     revert z z' g0 g1 g2 g3; decide)
theorem determined_lines {L : Type _} {ans : Q → L → Bool} {kick : Q → L → L} (k : Kicks ans kick) {gx gy gz gj : Bool → Bool → Bool}
    (dx : ∀ l, ans XX l = gx (ans X1 l) (ans X2 l)) (dy : ∀ l, ans YY l = gy (ans Y1 l) (ans Y2 l))
    (dz : ∀ l, ans ZZ l = gz (ans Z1 l) (ans Z2 l)) (dj : ∀ l, ans YY l = gj (ans XX l) (ans ZZ l)) : Lines ans :=
  ⟨determined_fixed k _ _ _ Y1 Y2 rfl gx dx, determined_fixed k _ _ _ X1 X2 rfl gy dy, determined_fixed k _ _ _ X1 X2 rfl gz dz,
   determined_fixed k _ _ _ Z1 X1 rfl gj dj⟩
/-- Asking turns exactly the excluded answers, and there is no immune digit: the same four sums are fixed. -/
theorem no_immune_lines {L : Type _} {ans : Q → L → Bool} {kick : Q → L → L} (k : Kicks ans kick) (n : NoImmune ans kick) : Lines ans :=
  ⟨n X1 X2 XX rfl rfl rfl (fun t => line_immune k (by cases t <;> rfl)), n Y1 Y2 YY rfl rfl rfl (fun t => line_immune k (by cases t <;> rfl)),
   n Z1 Z2 ZZ rfl rfl rfl (fun t => line_immune k (by cases t <;> rfl)), n XX ZZ YY rfl rfl rfl (fun t => line_immune k (by cases t <;> rfl))⟩
/-- Then the hands of the two carriers have a fixed relation. -/
theorem hands_fixed {L : Type _} {ans : Q → L → Bool} (n : Lines ans) (l m : L) :
    (digit ans X1 Y1 Z1 l ^^ digit ans X2 Y2 Z2 l) = (digit ans X1 Y1 Z1 m ^^ digit ans X2 Y2 Z2 m) := by
  have a := n.1 l m; have b := n.2.1 l m; have c := n.2.2.1 l m; have d := n.2.2.2 l m
  have s : ∀ u v w u' v' w' g h i : Bool, ((u ^^ u' ^^ g) ^^ (v ^^ v' ^^ h) ^^ (w ^^ w' ^^ i) ^^ (g ^^ i ^^ h)) = ((u ^^ v ^^ w) ^^ (u' ^^ v' ^^ w')) := by decide
  simp only [digit] at *
  have e1 := s (ans X1 l) (ans Y1 l) (ans Z1 l) (ans X2 l) (ans Y2 l) (ans Z2 l) (ans XX l) (ans YY l) (ans ZZ l)
  have e2 := s (ans X1 m) (ans Y1 m) (ans Z1 m) (ans X2 m) (ans Y2 m) (ans Z2 m) (ans XX m) (ans YY m) (ans ZZ m)
  rw [a, b, c, d] at e1
  exact e1.symm.trans e2

/-- **Main exclusion.** Stored answers, and two answers fix the third: every exchange of X and Z that keeps Y turns none or both of X, Z.
So there is no half step. Any set of hidden states, finite or not; nothing is assumed about how asking disturbs. -/
theorem stored_no_half_step {L : Type _} {ans : Q → L → Bool} (n : Lines ans)
    {sX sZ : Bool} {H : L → L} (h : Exchange ans sX sZ H) (l : L) : sX = sZ := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := h
  have a := hands_fixed n (H l) l
  simp only [digit, h1, h2, h3, h4, h5, h6] at a
  revert a; generalize ans X1 l = x; generalize ans Y1 l = y; generalize ans Z1 l = z
  generalize ans X2 l = u; generalize ans Y2 l = v; generalize ans Z2 l = w
  clear h1 h2 h3 h4 h5 h6; revert x y z u v w sX sZ; decide
/-- In particular, done twice it gives the answer to X back. -/
theorem stored_twice_nothing {L : Type _} {ans : Q → L → Bool} (n : Lines ans)
    {sX sZ : Bool} {H : L → L} (h : Exchange ans sX sZ H) (l : L) : ans X1 (H (H l)) = ans X1 l := by
  have e := stored_no_half_step n h l
  rw [h.1, h.2.1, e]; cases sZ <;> simp

/-! ### 2. Both demands are needed: two sign-free worlds -/
structure C where (x y z : Bool)
/-- joint answers are sums of the two stored digits -/
def ansE : Q → C × C → Bool
  | X1, s => s.1.x | Y1, s => s.1.y | Z1, s => s.1.z | X2, s => s.2.x | Y2, s => s.2.y | Z2, s => s.2.z
  | XX, s => s.1.x ^^ s.2.x | YY, s => s.1.y ^^ s.2.y | ZZ, s => s.1.z ^^ s.2.z
def k1 (a : Nat) (c : C) : C := ⟨c.x ^^ ex1 a 1, c.y ^^ ex1 a 2, c.z ^^ ex1 a 3⟩
def kickE (p : Q) (s : C × C) : C × C := (k1 (carrier1 p) s.1, k1 (carrier2 p) s.2)
def halfE (s : C × C) : C × C := (⟨s.1.z, s.1.y, !s.1.x⟩, s.2)
/-- World E (three stored digits per carrier) has the half step; twice it is the kick of Y. -/
theorem E_has_half_step : Kicks ansE kickE ∧ Exchange ansE false true halfE ∧ ∀ s, halfE (halfE s) = kickE Y1 s := by
  refine ⟨?_, ⟨fun _ => by simp [ansE, halfE], fun _ => by simp [ansE, halfE], fun _ => rfl, fun _ => rfl, fun _ => rfl, fun _ => rfl⟩, ?_⟩
  · intro p q ⟨⟨a, b, c⟩, ⟨d, e, f⟩⟩; cases p <;> cases q <;> revert a b c d e f <;> decide
  · intro ⟨⟨a, b, c⟩, ⟨d, e, f⟩⟩; simp [halfE, kickE, k1, ex1, carrier1, carrier2]
theorem E_has_immune_digit : ¬ NoImmune ansE kickE := by
  intro n; exact absurd (stored_no_half_step (no_immune_lines E_has_half_step.1 n) E_has_half_step.2.1 (⟨false, false, false⟩, ⟨false, false, false⟩)) (by decide)
/-- World E': as E, but a single question may turn the two excluded digits separately. Then a question can change the hand:
the three digits XX, YY, ZZ are still free. So an unread immune digit is not needed; what fails is "two answers fix the third". -/
theorem scrambled_not_lines : ¬ Lines ansE ∧ ∃ s : C × C, ∀ s' : C × C, s' = (⟨s.1.x, !s.1.y, s.1.z⟩, s.2) → digit ansE XX ZZ YY s' ≠ digit ansE XX ZZ YY s :=
  ⟨fun n => absurd (stored_no_half_step n E_has_half_step.2.1 (⟨false, false, false⟩, ⟨false, false, false⟩)) (by decide),
   (⟨false, false, false⟩, ⟨false, false, false⟩), by intro s' h; subst h; decide⟩
/-- World T (toy): y is always x + z. Two digits per carrier. -/
abbrev T := (Bool × Bool) × (Bool × Bool)
def up (s : T) : C × C := (⟨s.1.1, s.1.1 ^^ s.1.2, s.1.2⟩, ⟨s.2.1, s.2.1 ^^ s.2.2, s.2.2⟩)
def ansT (q : Q) (s : T) : Bool := ansE q (up s)
def kickT (p : Q) (s : T) : T := ((s.1.1 ^^ ex1 (carrier1 p) 1, s.1.2 ^^ ex1 (carrier1 p) 3), (s.2.1 ^^ ex1 (carrier2 p) 1, s.2.2 ^^ ex1 (carrier2 p) 3))
def mirT (s : T) : T := ((s.1.2, s.1.1), s.2)
theorem T_kicks : Kicks ansT kickT := by intro p q ⟨⟨a, b⟩, ⟨c, d⟩⟩; cases p <;> cases q <;> revert a b c d <;> decide
/-- The toy world: two answers fix the third; no immune digit; and it has the silent mirror. -/
theorem T_lines : Lines ansT := by refine ⟨?_, ?_, ?_, ?_⟩ <;> (intro ⟨⟨a, b⟩, ⟨c, d⟩⟩ ⟨⟨a', b'⟩, ⟨c', d'⟩⟩; revert a b c d a' b' c' d'; decide)
theorem T_no_immune : NoImmune ansT kickT := by
  intro p q r pq qr pr h ⟨⟨a, b⟩, ⟨c, d⟩⟩ ⟨⟨a', b'⟩, ⟨c', d'⟩⟩
  have hX := h X1 ((a, b), (c, d)); have hZ := h Z1 ((a, b), (c, d)); have hU := h X2 ((a, b), (c, d)); have hV := h Z2 ((a, b), (c, d))
  cases p <;> cases q <;> simp [excl, ex1, carrier1, carrier2] at pq <;> cases r <;> simp [excl, ex1, carrier1, carrier2] at pr qr <;>
    (revert hX hZ hU hV; clear h; revert a b c d a' b' c' d'; decide)
theorem T_has_mirror : Exchange ansT false false mirT ∧ ∀ s, mirT (mirT s) = s := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, fun _ => rfl⟩ <;> (intro ⟨⟨a, b⟩, ⟨c, d⟩⟩; revert a b c d; decide)

/-! ### 3. Asking alone never makes a half step in a stored-answers world, for any number of carriers and helpers -/
/-- a test names 0 (nothing), 1 = X, 2 = Y or 3 = Z on each carrier; `true` = the unknown digit of the pointer is 1 -/
def ask {n : Nat} (s : Fin n → C) (t : (Fin n → Nat) × Bool) : Fin n → C := fun i => if t.2 then k1 (t.1 i) (s i) else s i
def hand (c : C) : Bool := c.x ^^ c.y ^^ c.z
def legal {n : Nat} (t : (Fin n → Nat) × Bool) : Prop := ∀ i, t.1 i < 4
theorem k1_hand : ∀ a, a < 4 → ∀ x y z, hand (k1 a ⟨x, y, z⟩) = hand ⟨x, y, z⟩ := by decide
/-- Any list of questions, chosen in any way (also from earlier records), keeps the hand of every carrier. -/
theorem asking_keeps_hand {n : Nat} (ts : List ((Fin n → Nat) × Bool)) (hl : ∀ t ∈ ts, legal t) (s : Fin n → C) (i : Fin n) :
    hand (ts.foldl ask s i) = hand (s i) := by
  induction ts generalizing s with
  | nil => rfl
  | cons t ts ih =>
    rw [List.foldl_cons, ih (fun u hu => hl u (List.mem_cons_of_mem _ hu))]
    unfold ask; split
    · exact k1_hand _ (hl t List.mem_cons_self i) _ _ _
    · rfl
/-- So an exchange of X and Z of carrier i that keeps Y and is brought about by questions turns none or both of X, Z. -/
theorem asking_gives_mirror {n : Nat} (ts : List ((Fin n → Nat) × Bool)) (hl : ∀ t ∈ ts, legal t) (s : Fin n → C) (i : Fin n) (sX sZ : Bool)
    (hx : (ts.foldl ask s i).x = ((s i).z ^^ sX)) (hz : (ts.foldl ask s i).z = ((s i).x ^^ sZ)) (hy : (ts.foldl ask s i).y = (s i).y) :
    sX = sZ := by
  have h := asking_keeps_hand ts hl s i
  unfold hand at h; rw [hx, hz, hy] at h; clear hx hz hy; revert h
  generalize (s i).x = x; generalize (s i).y = y; generalize (s i).z = z; revert x y z sX sZ; decide

/-! ### 4. Hidden states an exact half step needs -/
/-- Definite answers x, y, z; some kick turns y; the half step takes (x,z) to (z, not x) and keeps y. Then all eight triples occur. -/
theorem eight_states {L : Type _} (x y z : L → Bool) (kX H : L → L) (l0 : L) (a2 : ∀ l, y (kX l) = !y l)
    (b1 : ∀ l, x (H l) = z l) (b2 : ∀ l, z (H l) = !x l) (b3 : ∀ l, y (H l) = y l) :
    ∀ u v w : Bool, ∃ l, x l = u ∧ y l = v ∧ z l = w := by
  have q : ∀ l, ∀ u w : Bool, ∃ m, x m = u ∧ y m = y l ∧ z m = w := by
    intro l u w
    have r : (x l = u ∧ z l = w) ∨ (z l = u ∧ (!x l) = w) ∨ ((!x l) = u ∧ (!z l) = w) ∨ ((!z l) = u ∧ x l = w) := by
      generalize x l = p; generalize z l = q; revert p q u w; decide
    rcases r with r | r | r | r
    · exact ⟨l, r.1, rfl, r.2⟩
    · exact ⟨H l, by rw [b1]; exact r.1, b3 l, by rw [b2]; exact r.2⟩
    · exact ⟨H (H l), by rw [b1, b2]; exact r.1, by rw [b3, b3], by rw [b2, b1]; exact r.2⟩
    · exact ⟨H (H (H l)), by rw [b1, b2, b1]; exact r.1, by rw [b3, b3, b3], by rw [b2, b1, b2]; simpa using r.2⟩
  intro u v w
  by_cases c : y l0 = v
  · obtain ⟨m, h1, h2, h3⟩ := q l0 u w; exact ⟨m, h1, h2.trans c, h3⟩
  · obtain ⟨m, h1, h2, h3⟩ := q (kX l0) u w
    refine ⟨m, h1, ?_, h3⟩
    rw [h2, a2]; revert c; generalize y l0 = p; revert p v; decide
/-- With y = x + z (toy carrier) there is no half step. -/
theorem toy_no_half_step {L : Type _} (x y z : L → Bool) (H : L → L) (l : L) (t : ∀ l, y l = (x l ^^ z l)) (b1 : ∀ l, x (H l) = z l)
    (b2 : ∀ l, z (H l) = !x l) (b3 : ∀ l, y (H l) = y l) : False := by
  have h := b3 l; rw [t, t, b1, b2] at h; revert h; generalize x l = p; generalize z l = q; revert p q; decide

/-! ### 5. One carrier: composition of acts is blind to the difference -/
/-- an act: where X, Y, Z go (0,1,2) and which answers are turned -/
def perms : List (List Nat) := [[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]]
def odd3 (p : List Nat) : Bool := p == [0,2,1] || p == [1,0,2] || p == [2,1,0]
def signs : List (List Bool) := [[false,false,false],[false,true,true],[true,false,true],[true,true,false]]   -- an even number of turned answers
def acts : List (List Nat × List Bool) := perms.flatMap fun p => signs.map fun s => (p, s)                   -- the 24 acts of the toy world
def comp (g h : List Nat × List Bool) : List Nat × List Bool :=
  ((List.range 3).map fun i => h.1.getD (g.1.getD i 0) 0, (List.range 3).map fun i => g.2.getD i false ^^ h.2.getD (g.1.getD i 0) false)
/-- turn all three answers over if the exchange is odd -/
def tr (g : List Nat × List Bool) : List Nat × List Bool := (g.1, g.2.map fun s => s ^^ odd3 g.1)
def turnsOf (g : List Nat × List Bool) : Bool := g.2.foldl xor false
/-- `tr` carries the 24 toy acts onto the 24 proper turns of the cube, respects composition, and leaves all exchanges and all kicks as they are. -/
theorem one_carrier_blind : (acts.all fun g => acts.all fun h => tr (comp g h) == comp (tr g) (tr h)) = true ∧
    (acts.all fun g => turnsOf g == false && turnsOf (tr g) == odd3 g.1) = true ∧
    (acts.all fun g => acts.all fun h => tr g != tr h || g == h) = true ∧
    (signs.all fun s => tr ([0,1,2], s) == ([0,1,2], s)) = true := by decide +kernel

/-! ### 6. Three carriers, the two sign rules (names as in #2149: bits 0,1,2 = X part, 3,4,5 = Z part) -/
def cnt (n : Nat) : Nat := n % 2 + n / 2 % 2 + n / 4 % 2
def omega (p q : Nat) : Bool := (cnt ((p &&& 7) &&& (q >>> 3)) + cnt ((p >>> 3) &&& (q &&& 7))) % 2 == 1
def beta (p q : Nat) : Bool :=
  let y := fun r : Nat => cnt ((r &&& 7) &&& (r >>> 3))
  (y p + y q + 2 * cnt ((p >>> 3) &&& (q &&& 7)) + 3 * y (p ^^^ q)) % 4 == 2
/-- conclusion of `two_sign_rules`: renaming f plus e times the Pauli sign -/
def Rule (b : Nat → Nat → Bool) (f : Nat → Bool) (e : Bool) : Prop :=
  ∀ p q, p < 64 → q < 64 → p ≠ 0 → q ≠ 0 → p ≠ q → omega p q = false → b p q = ((f p ^^ f q ^^ f (p ^^^ q)) ^^ (e && beta p q))
/-- a joint answer is named as the sum of the two single ones, where only single ones are asked -/
def Plain (b : Nat → Nat → Bool) : Prop := ∀ p ∈ [1, 8, 9], ∀ q ∈ [2, 16, 18], b p q = false
instance {b} : Decidable (Plain b) := by unfold Plain; infer_instance
def Plain3 (b : Nat → Nat → Bool) : Prop := Plain b ∧ (∀ p ∈ [1, 8, 9], ∀ q ∈ [4, 32, 36], b p q = false) ∧ ∀ p ∈ [2, 16, 18], ∀ q ∈ [4, 32, 36], b p q = false
theorem rd {b f e} (h : Rule b f e) {p q r : Nat} {c : Bool} (z : b p q = false) (g : (decide (p < 64) && decide (q < 64) && p != 0 && q != 0 && p != q && !omega p q && beta p q == c && p ^^^ q == r) = true) :
    (f r ^^ (e && c)) = (f p ^^ f q) := by
  simp only [Bool.and_eq_true, decide_eq_true_eq, bne_iff_ne, ne_eq, Bool.not_eq_true', beq_iff_eq] at g
  obtain ⟨⟨⟨⟨⟨⟨⟨g1, g2⟩, g3⟩, g4⟩, g5⟩, g6⟩, g7⟩, g8⟩ := g
  have a := h p q g1 g2 g3 g4 g5 g6
  rw [z, g7, g8] at a; clear h g1 g2 g3 g4 g5 g6 g7 g8 z; revert a
  generalize f p = x; generalize f q = y; generalize f r = w; revert x y w c e; decide

/-- **Three questions read the sign.** Helper: Z known. Ask the joint question YY, then ask the helper X. This takes X1 to Z1 (sign b(X1Z2,YY))
and Z1 to X1 (sign b(Z1Z2,YY)) and keeps Y1. The number of turned answers is odd exactly for the Pauli rule. -/
theorem three_questions {b f e} (h : Rule b f e) (pl : Plain b) : (b 17 27 ^^ b 24 27) = e := by
  have a1 := rd h (r := 17) (c := false) (pl 1 (by decide) 16 (by decide)) (by decide)
  have a2 := rd h (r := 10) (c := false) (pl 8 (by decide) 2 (by decide)) (by decide)
  have a3 := rd h (r := 24) (c := false) (pl 8 (by decide) 16 (by decide)) (by decide)
  have a4 := rd h (r := 3) (c := false) (pl 1 (by decide) 2 (by decide)) (by decide)
  rw [h 17 27 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide), h 24 27 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)]
  simp only [show beta 17 27 = false from by decide, show beta 24 27 = true from by decide, show (17:Nat) ^^^ 27 = 10 from rfl, show (24:Nat) ^^^ 27 = 3 from rfl]
  revert a1 a2 a3 a4
  generalize f 1 = u1; generalize f 2 = u2; generalize f 8 = u3; generalize f 16 = u4; generalize f 17 = u5; generalize f 10 = u6; generalize f 24 = u7; generalize f 3 = u8; generalize f 27 = u9
  clear h pl; revert u1 u2 u3 u4 u5 u6 u7 u8 u9 e; decide

/-- For a pair of carriers let X-answers, Z-answers and Y-answers all be opposite (v = true) or all equal (v = false).
The joint answers are then v, v, v, so the sign of the line XX, ZZ, YY is v. -/
def AllAre (b : Nat → Nat → Bool) (v : Bool) : Prop := b 3 24 = v ∧ b 5 40 = v ∧ b 6 48 = v
/-- **Opposite pairs.** If each two of three carriers can form a pair that is opposite in all three questions, the rule is Pauli's;
if each two can be equal in all three questions, there is no sign. -/
theorem opposite_pairs {b f e v} (h : Rule b f e) (pl : Plain3 b) (o : AllAre b v) : e = v := by
  obtain ⟨p1, p2, p3⟩ := pl
  obtain ⟨o1, o2, o3⟩ := o
  have a1 := rd h (r := 3) (c := false) (p1 1 (by decide) 2 (by decide)) (by decide)
  have a2 := rd h (r := 24) (c := false) (p1 8 (by decide) 16 (by decide)) (by decide)
  have a3 := rd h (r := 27) (c := false) (p1 9 (by decide) 18 (by decide)) (by decide)
  have b1 := rd h (r := 5) (c := false) (p2 1 (by decide) 4 (by decide)) (by decide)
  have b2 := rd h (r := 40) (c := false) (p2 8 (by decide) 32 (by decide)) (by decide)
  have b3 := rd h (r := 45) (c := false) (p2 9 (by decide) 36 (by decide)) (by decide)
  have c1 := rd h (r := 6) (c := false) (p3 2 (by decide) 4 (by decide)) (by decide)
  have c2 := rd h (r := 48) (c := false) (p3 16 (by decide) 32 (by decide)) (by decide)
  have c3 := rd h (r := 54) (c := false) (p3 18 (by decide) 36 (by decide)) (by decide)
  rw [h 3 24 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)] at o1
  rw [h 5 40 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)] at o2
  rw [h 6 48 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)] at o3
  simp only [show beta 3 24 = true from by decide, show beta 5 40 = true from by decide, show beta 6 48 = true from by decide,
    show (3:Nat) ^^^ 24 = 27 from rfl, show (5:Nat) ^^^ 40 = 45 from rfl, show (6:Nat) ^^^ 48 = 54 from rfl, Bool.and_false, Bool.xor_false, Bool.and_true] at *
  rw [a1, a2, a3] at o1; rw [b1, b2, b3] at o2; rw [c1, c2, c3] at o3
  clear h p1 p2 p3 a1 a2 a3 b1 b2 b3 c1 c2 c3
  revert o1 o2 o3
  generalize f 1 = u1; generalize f 2 = u2; generalize f 4 = u3; generalize f 8 = u4; generalize f 16 = u5; generalize f 32 = u6
  generalize f 9 = u7; generalize f 18 = u8; generalize f 36 = u9
  have t : ∀ (A B C D E F w : Bool), ((A ^^ B) ^^ (C ^^ D) ^^ (E ^^ F) ^^ w) = ((A ^^ C ^^ E) ^^ (B ^^ D ^^ F) ^^ w) := by decide
  have u : ∀ A B C e v : Bool, (A ^^ B ^^ e) = v → (A ^^ C ^^ e) = v → (B ^^ C ^^ e) = v → e = v := by decide
  have t' : ∀ (A B C D E F w : Bool), (((A ^^ B) ^^ (C ^^ D) ^^ (E ^^ F)) ^^ w) = ((A ^^ C ^^ E) ^^ (B ^^ D ^^ F) ^^ w) := by decide
  intro o1 o2 o3
  first
    | (rw [t'] at o1 o2 o3; exact u _ _ _ _ _ o1 o2 o3)
    | (rw [t] at o1 o2 o3; exact u _ _ _ _ _ o1 o2 o3)
/-- not vacuous: the Pauli rule has plain names and all-opposite pairs; no sign has plain names and all-equal pairs -/
theorem both_occur : (Plain3 beta ∧ AllAre beta true) ∧ (Plain3 (fun _ _ => false) ∧ AllAre (fun _ _ => false) false) := by
  refine ⟨⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩, ⟨⟨?_, ?_, ?_⟩, rfl, rfl, rfl⟩⟩ <;> decide
#print axioms stored_no_half_step
#print axioms determined_lines
#print axioms no_immune_lines
#print axioms stored_twice_nothing
#print axioms E_has_half_step
#print axioms E_has_immune_digit
#print axioms scrambled_not_lines
#print axioms T_lines
#print axioms T_kicks
#print axioms T_no_immune
#print axioms T_has_mirror
#print axioms asking_gives_mirror
#print axioms eight_states
#print axioms toy_no_half_step
#print axioms one_carrier_blind
#print axioms three_questions
#print axioms opposite_pairs
#print axioms both_occur
end H2
