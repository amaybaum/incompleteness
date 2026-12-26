/-
LA3_LoopMaps. The loop G -> hbar -> G, and what the field equations already contain (A3: T2, T6, T7).
Model: positive numbers in an ordered field; G Newton's constant, h Planck's constant, e the cell length (e*e its area),
s the entropy per cell; c = 1. hbarOf G = e^2/(4 G s) (calibration), GOf h = e^2/(4 s h) (Jacobson's reading).
 loop_identity     GOf (hbarOf G) = G for EVERY G > 0: the loop is the identity map
 selects_nothing   so every G > 0 is a fixed point; two different G both pass, and a consistency test can't fail
 one_relation      h = hbarOf G <-> G = GOf h <-> 4 G h s = e^2: one equation, written in different ways
 input_breaks      one independent input breaks it: if h is known, exactly one G is left
 real_loop         contrast: a loop whose map contracts (size of its slope below 1) has at most one fixed point; it could select
 exchange_needs_c  energy flow sum c_i^2 P_i and momentum sum P_i both kept, P_1 changes  =>  c_1^2 = c_2^2
 no_exchange       nearest failure: without exchange unequal speeds are allowed
 three_species     second failure (critic C2): if three species exchange in ONE collision, these two laws allow three speeds
 cell_close        y (1+r) = 1, |r| <= K y, K y <= 1/2  =>  |y - 1| <= 4 K (y = e^2/(4 s l^2)): the loop through the cell size
 cell_far          nearest failure: without K y <= 1/2 other solutions far from 1 exist
Does NOT say: that the papers use these maps in this order (that is A3's reading of the lines), that the local first law holds,
or that momentum and energy flow have the form c^2 P (input, from free particles).
-/
open Lean.Grind
set_option linter.unusedSectionVars false
namespace LA3
variable {R : Type} [Field R] [LE R] [LT R] [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]
def hbarOf (e s G : R) : R := e*e/(4*G*s)
def GOf (e s h : R) : R := e*e/(4*s*h)
theorem mul_ne {a b : R} (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := fun h => (Field.of_mul_eq_zero h).elim ha hb
theorem four_ne : (4:R) ≠ 0 := by
  intro h; have : (0:R) < 1 := OrderedRing.zero_lt_one
  grind
theorem one_relation (e s G h : R) (hs : 0 < s) (hG : 0 < G) (hh : 0 < h) :
    (h = hbarOf e s G ↔ 4*G*h*s = e*e) ∧ (G = GOf e s h ↔ 4*G*h*s = e*e) := by
  have a : 4*G*s ≠ 0 := mul_ne (mul_ne four_ne (by grind)) (by grind)
  have b : 4*s*h ≠ 0 := mul_ne (mul_ne four_ne (by grind)) (by grind)
  simp only [hbarOf, GOf]
  refine ⟨⟨fun q => ?_, fun q => ?_⟩, ⟨fun q => ?_, fun q => ?_⟩⟩ <;> grind
theorem hbar_pos (e s G : R) (he : 0 < e) (hs : 0 < s) (hG : 0 < G) : 0 < hbarOf e s G := by
  have d : 0 < 4*G*s := by
    have := OrderedRing.mul_pos hG hs; grind
  have n : 0 < e*e := OrderedRing.mul_pos he he
  have m : hbarOf e s G * (4*G*s) = e*e := by
    have : 4*G*s ≠ 0 := by grind
    simp only [hbarOf]; generalize 4*G*s = d at *; grind
  rcases Std.lt_trichotomy (hbarOf e s G) 0 with q | q | q
  · have := OrderedRing.mul_pos (show 0 < -hbarOf e s G by grind) d
    grind
  · rw [q] at m; grind
  · exact q
theorem loop_identity (e s G : R) (he : 0 < e) (hs : 0 < s) (hG : 0 < G) : GOf e s (hbarOf e s G) = G := by
  have p := hbar_pos e s G he hs hG
  have := (one_relation e s G _ hs hG p)
  exact ((this.2).2 ((this.1).1 rfl)).symm
theorem selects_nothing (e s : R) (he : 0 < e) (hs : 0 < s) :
    (∀ G, 0 < G → GOf e s (hbarOf e s G) = G) ∧ ∃ G G' : R, 0 < G ∧ 0 < G' ∧ G ≠ G' ∧
      GOf e s (hbarOf e s G) = G ∧ GOf e s (hbarOf e s G') = G' := by
  have o : (0:R) < 1 := OrderedRing.zero_lt_one
  have t : (0:R) < 2 := by grind
  exact ⟨fun G h => loop_identity e s G he hs h, 1, 2, o, t, by grind, loop_identity e s 1 he hs o, loop_identity e s 2 he hs t⟩
theorem input_breaks (e s h : R) (hs : 0 < s) (hh : 0 < h) (G G' : R) (hG : 0 < G) (hG' : 0 < G')
    (a : h = hbarOf e s G) (b : h = hbarOf e s G') : G = G' := by
  have a := (one_relation e s G h hs hG hh).2.2 ((one_relation e s G h hs hG hh).1.1 a)
  have b := (one_relation e s G' h hs hG' hh).2.2 ((one_relation e s G' h hs hG' hh).1.1 b)
  rw [a, b]
theorem real_loop (F : R → R) (L : R) (hL : L < 1) (hF : ∀ x y, y ≤ x → F x - F y ≤ L*(x-y)) (x y : R)
    (hx : F x = x) (hy : F y = y) : x = y := by
  have key : ∀ x y, F x = x → F y = y → y < x → False := by
    intro x y hx hy h
    have := hF x y (Std.le_of_lt h)
    have : 0 < (1-L)*(x-y) := OrderedRing.mul_pos (by grind) (by grind)
    grind
  rcases Std.lt_trichotomy x y with h | h | h
  · exact (key y x hy hx h).elim
  · exact h
  · exact (key x y hx hy h).elim
/-- P momenta before, Q after -/
theorem exchange_needs_c (c1 c2 P1 P2 Q1 Q2 : R) (flow : c1*c1*P1 + c2*c2*P2 = c1*c1*Q1 + c2*c2*Q2)
    (mom : P1 + P2 = Q1 + Q2) (ex : P1 ≠ Q1) : c1*c1 = c2*c2 := by
  have : (c1*c1 - c2*c2)*(P1 - Q1) = 0 := by grind
  rcases Field.of_mul_eq_zero this with h | h <;> grind
theorem no_exchange (P1 P2 : R) : ∃ c1 c2 : R, c1*c1 ≠ c2*c2 ∧ ∀ Q1 Q2 : R, Q1 = P1 → Q2 = P2 →
    c1*c1*P1 + c2*c2*P2 = c1*c1*Q1 + c2*c2*Q2 ∧ P1 + P2 = Q1 + Q2 := by
  have o : (0:R) < 1 := OrderedRing.zero_lt_one
  exact ⟨1, 2, by grind, fun Q1 Q2 h h' => by subst h; subst h'; constructor <;> rfl⟩
/-- speeds 1, 2, 3 and changes 5, -8, 3 of the three momenta (energy itself is not looked at here) -/
theorem three_species : ∃ c d : Fin 3 → Int, c 0 ≠ c 1 ∧ c 1 ≠ c 2 ∧ c 0 ≠ c 2 ∧ d 0 ≠ 0 ∧ d 1 ≠ 0 ∧ d 2 ≠ 0 ∧
    d 0 + d 1 + d 2 = 0 ∧ c 0*c 0*d 0 + c 1*c 1*d 1 + c 2*c 2*d 2 = 0 :=
  ⟨fun i => if i = 0 then 1 else if i = 1 then 2 else 3, fun i => if i = 0 then 5 else if i = 1 then -8 else 3, by decide⟩
theorem cell_close (y r K : R) (hy : 0 < y) (hK : 0 ≤ K) (h : y*(1+r) = 1) (h1 : r ≤ K*y) (h2 : -(K*y) ≤ r)
    (h3 : 2*(K*y) ≤ 1) : y - 1 ≤ 4*K ∧ 1 - y ≤ 4*K := by
  have a : 0 ≤ y*(1 + 2*r) := OrderedRing.mul_nonneg (Std.le_of_lt hy) (by grind)
  have y2 : y ≤ 2 := by grind
  have b : 0 ≤ y*(K*y - r) := OrderedRing.mul_nonneg (Std.le_of_lt hy) (by grind)
  have c : 0 ≤ y*(K*y + r) := OrderedRing.mul_nonneg (Std.le_of_lt hy) (by grind)
  have d : 0 ≤ K*(2 - y) := OrderedRing.mul_nonneg hK (by grind)
  have e : 0 ≤ y*(K*(2-y)) := OrderedRing.mul_nonneg (Std.le_of_lt hy) d
  constructor <;> grind
/-- K = 1/100 and y = 100: r = -99/100 obeys |r| <= K y -/
theorem cell_far : ∃ y r K : Rat, 0 < y ∧ 0 ≤ K ∧ y*(1+r) = 1 ∧ r ≤ K*y ∧ -(K*y) ≤ r ∧ ¬ (y - 1 ≤ 4*K) :=
  ⟨100, -99/100, 1/100, by decide +kernel⟩
end LA3
#print axioms LA3.loop_identity
#print axioms LA3.selects_nothing
#print axioms LA3.one_relation
#print axioms LA3.input_breaks
#print axioms LA3.real_loop
#print axioms LA3.exchange_needs_c
#print axioms LA3.no_exchange
#print axioms LA3.three_species
#print axioms LA3.cell_close
#print axioms LA3.cell_far
