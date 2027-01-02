/-! WHAT KIND OF INFLUENCE?  Three bodies after two gentle comparisons, four tests XXX = +, XYY = YXY = YYX = -.  Small exact worlds, one per way out.  Core Lean.
Letters: false = X, true = Y.  Signs: false = +, true = -. -/
namespace Influence
/-- the four tests: letters for bodies 1, 2, 3 -/
def tests : List (Bool × Bool × Bool) := [(false, false, false), (false, true, true), (true, false, true), (true, true, false)]
/-- wanted product of a test -/
def want (t : Bool × Bool × Bool) : Bool := t.1 || t.2.1 || t.2.2
def pick (x y l : Bool) : Bool := if l then y else x
def bits : List Bool := [false, true]
abbrev Six := Bool × Bool × Bool × Bool × Bool × Bool
def all6 : List Six := bits.flatMap fun a => bits.flatMap fun b => bits.flatMap fun c => bits.flatMap fun d => bits.flatMap fun e => bits.map fun f => (a, b, c, d, e, f)
def ok (L : Six) (t : Bool × Bool × Bool) : Bool := match L with
  | (x1, y1, x2, y2, x3, y3) => (pick x1 y1 t.1 ^^ pick x2 y2 t.2.1 ^^ pick x3 y3 t.2.2) == want t
def wrong (L : Six) : Nat := (tests.filter fun t => !ok L t).length
/-- 0. *No influence, questions free, all runs kept*: every list errs in 1 or 3 of the four tests. -/
theorem every_list_errs : ∀ L ∈ all6, wrong L = 1 ∨ wrong L = 3 := by decide +kernel
/-- 1. *Influence of one body's question on one other body's answer is enough.*
Contents: p, q (answers X₁, Y₁), e, f (answers X₃, Y₃ as they stand), u, w (answers X₂, Y₂), prepared with e = p+u, f = p+w+1.
Reading body 1 in Y turns body 3: e, f become f+p+q, e+p+q+1. Reading it in X does nothing. -/
def far (one : Bool) (p q e f : Bool) : Bool × Bool := if one then (f ^^ p ^^ q, !(e ^^ p ^^ q)) else (e, f)
def ans (c : Bool × Bool × Bool × Bool) (t : Bool × Bool × Bool) : Bool × Bool × Bool := match c with
  | (p, q, u, w) => let r := far t.1 p q (p ^^ u) (!(p ^^ w)); (pick p q t.1, pick u w t.2.1, pick r.1 r.2 t.2.2)
def all4 : List (Bool × Bool × Bool × Bool) := bits.flatMap fun a => bits.flatMap fun b => bits.flatMap fun c => bits.map fun d => (a, b, c, d)
def par (a : Bool × Bool × Bool) : Bool := a.1 ^^ a.2.1 ^^ a.2.2
theorem one_arrow_passes : ∀ c ∈ all4, ∀ t ∈ tests, par (ans c t) = want t := by decide +kernel
/-- with the other four letter triples the product is fair; for every triple of letters each pair of answers is fair over its four patterns: nobody can read the influence in one reading per body -/
theorem one_arrow_silent : ∀ a ∈ bits, ∀ b ∈ bits, ∀ d ∈ bits,
    ((a, b, d) ∉ tests → (all4.filter fun c => par (ans c (a, b, d))).length = 8) ∧
    ∀ r ∈ bits, ∀ s ∈ bits, (all4.filter fun c => (ans c (a, b, d)).1 == r && (ans c (a, b, d)).2.2 == s).length = 4 ∧
      (all4.filter fun c => (ans c (a, b, d)).2.1 == r && (ans c (a, b, d)).2.2 == s).length = 4 ∧ (all4.filter fun c => (ans c (a, b, d)).1 == r && (ans c (a, b, d)).2.1 == s).length = 4 := by decide +kernel
/-- the far act is a one-to-one map of the contents (p, q, e, f): it keeps the even spread -/
theorem one_arrow_keeps : ∀ p ∈ bits, ∀ q ∈ bits, ∀ e f e' f' : Bool, far true p q e f = far true p q e' f' → e = e' ∧ f = f' := by decide
/-- *but two readings expose it*: body 3 asked X, then body 1 asked Y, then body 3 asked X again: the answers differ in half the runs; without the far act never. -/
theorem one_arrow_leaks : (all4.filter fun c => match c with | (p, q, u, w) => ((far true p q (p ^^ u) (!(p ^^ w))).1 != (p ^^ u))).length = 8 := by decide +kernel
/-- whoever knows the contents p, q, u, w (the demon) reads the far question off body 3 in those runs: influence isn't a message, unless contents are known -/
theorem demon_reads : ∃ c ∈ all4, (ans c (false, false, false)).2.2 ≠ (ans c (true, false, false)).2.2 := by decide +kernel
/-- 2. *Questions tied to the contents.*  Take the lists that err in exactly one test; for each test use only those that pass it.
Each test is passed always; 32 lists, 24 for each test, 16 shared by two tests: two tests differ in a third of the runs. -/
def good : List Six := all6.filter fun L => wrong L == 1
theorem tied : good.length = 32 ∧ (∀ t ∈ tests, (good.filter fun L => ok L t).length = 24) ∧
    ∀ t ∈ tests, ∀ t' ∈ tests, t ≠ t' → (good.filter fun L => ok L t && ok L t').length = 16 := by decide +kernel
/-- 3. *Lost runs.*  One of the six answers is missing (body i, letter l), a local matter. Lists exist that are right in every complete test. Each test is complete for 3 of the 6 places. -/
def complete (i : Fin 3) (l : Bool) (t : Bool × Bool × Bool) : Bool := (if i = 0 then t.1 else if i = 1 then t.2.1 else t.2.2) != l
theorem lost : (∀ i : Fin 3, ∀ l ∈ bits, ∃ L ∈ all6, ∀ t ∈ tests, complete i l t = true → ok L t = true) ∧
    ∀ t ∈ tests, (([0, 1, 2] : List (Fin 3)).flatMap fun i => bits.filter fun l => complete i l t).length = 3 := by decide +kernel
/-- 4. *A far law that keeps the even spread, has S = 4 and is silent for one reading.*  Contents (a, b0, b1); far reading with letter x shows a and, for x = 1, turns b1 over. Prepared: a = b0 = b1. -/
def farB (x : Bool) (b0 b1 : Bool) : Bool × Bool := (b0, b1 ^^ x)
theorem four : ∀ a x y : Bool, (a ^^ pick (farB x a a).1 (farB x a a).2 y) = (x && y) := by decide
theorem four_silent : ∀ x y : Bool, (bits.filter fun a => pick (farB x a a).1 (farB x a a).2 y).length = 1 := by decide
theorem four_keeps : ∀ x b0 b1 b0' b1' : Bool, farB x b0 b1 = farB x b0' b1' → b0 = b0' ∧ b1 = b1' := by decide
/-- a near observer who reads y = 1 before and after gets the far letter with certainty, and so does one who reads b0 and b1 together -/
theorem four_leaks : ∀ a x : Bool, ((farB x a a).2 != a) = x ∧ ((farB x a a).1 != (farB x a a).2) = x := by decide
/-- 5. *The same strength, silent also for repeated readings*: near side open with hidden bit u, or settled at v. A far act touches open contents only; reading settles. (World Z of an earlier round, smallest form.) -/
inductive C | op (u : Bool) | se (v : Bool) deriving DecidableEq
def farC (x : Bool) : C → C | .op u => .op (u ^^ x) | c => c
theorem settled_immune : ∀ x v, farC x (.se v) = .se v := fun _ _ => rfl
#print axioms every_list_errs
#print axioms one_arrow_passes
#print axioms one_arrow_silent
#print axioms one_arrow_keeps
#print axioms one_arrow_leaks
#print axioms demon_reads
#print axioms tied
#print axioms lost
#print axioms four
#print axioms four_silent
#print axioms four_keeps
#print axioms four_leaks
end Influence
