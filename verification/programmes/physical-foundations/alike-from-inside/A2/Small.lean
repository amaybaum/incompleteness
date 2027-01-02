/-! Small worlds, all cases checked by the kernel. Core Lean. Arcs and labels are 0..5 (times 60 degrees). Counts in units of 1/8. -/
def yes (l c : Fin 6) : Bool := c == l || c == l + 1 || c == l + 5
/-- how the arcs lie round a prepared label: 1/4, 1/2, 1/4, in quarters -/
def pr (l c : Fin 6) : Nat := if c = l then 2 else if c = l + 1 ∨ c = l + 5 then 1 else 0
def sum (f : Fin 6 → Nat) : Nat := f 0 + f 1 + f 2 + f 3 + f 4 + f 5
/-- contents after an unused reading along l, started fair, in eighths -/
def nu (l c : Fin 6) : Nat := pr l c + pr (l + 3) c
/-- the six arcs give 1, 3/4, 1/4, 0 -/
theorem chances : ∀ a b : Fin 6, sum (fun c => if yes b c then pr a c else 0) =
    if b = a then 4 else if b = a + 3 then 0 else if b = a + 1 ∨ b = a + 5 then 3 else 1 := by decide
/-- the spreads after unused readings differ, by exactly 1/4, yet every reading finds all of them fair -/
theorem differ : sum (fun c => nu 0 c - nu 1 c) = 2 ∧ sum (fun c => nu 0 c - nu 2 c) = 2 ∧ sum (fun c => nu 1 c - nu 2 c) = 2 := by decide
theorem fair : ∀ l b : Fin 6, sum (fun c => if yes b c then nu l c else 0) = 4 := by decide
/-- After any reading the later counts depend on the answer only; so fair first answers give likeness for all later plans with fresh devices:
the contact draws new contents from `pr` of the turned label whatever the old contents were (this is the contact's rule). -/
theorem even_fair : ∀ b : Fin 6, sum (fun c => if yes b c then 1 else 0) = 3 := by decide
/-- SHARP DEVICE, DEFINITE LAW: a yes/no function can't find the mixture of three contents a third of a turn apart fair -/
theorem trine : ∀ r s t : Bool, 2 * ((if r then 1 else 0) + (if s then 1 else 0) + if t then 1 else 0) ≠ 3 := by decide
/-- ONE LOOK PER RUN: one-to-one law (turning), definite answers, six contents, but no note can be taken on the way. 0+3 and 1+4 are alike. -/
theorem one_look : ∀ t : Fin 6, ((if yes 0 (0 + t) then 1 else 0) + if yes 0 (3 + t) then 1 else 0) = (if yes 0 (1 + t) then 1 else 0) + if yes 0 (4 + t) then 1 else 0 := by decide
theorem one_look_no_twins : ∀ x y : Fin 6, (∀ t, yes 0 (x + t) = yes 0 (y + t)) → x = y := by decide
#print axioms chances
#print axioms differ
#print axioms fair
#print axioms even_fair
#print axioms trine
#print axioms one_look
#print axioms one_look_no_twins
