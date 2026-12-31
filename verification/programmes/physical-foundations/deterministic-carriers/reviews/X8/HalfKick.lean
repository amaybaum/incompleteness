/-!
Which of the two sign rules?  One gate on ONE carrier decides (core Lean, no Mathlib).
Numbering as in CO/Selection.lean: a test is p < 64, bits 0,1,2 = X part, bits 3,4,5 = Z part of carriers 1,2,3.
`Rule b f e` is the conclusion of `two_sign_rules`: b is a renaming f plus e times the Pauli sign.
A gate on carrier 1 that exchanges its tests X and Z and keeps its test Y: test p becomes `sw p`, its answer is turned if `s p`.
-/
def cnt (n : Nat) : Nat := n % 2 + n / 2 % 2 + n / 4 % 2
def omega (p q : Nat) : Bool := (cnt ((p &&& 7) &&& (q >>> 3)) + cnt ((p >>> 3) &&& (q &&& 7))) % 2 == 1
def beta (p q : Nat) : Bool :=
  let y := fun r : Nat => cnt ((r &&& 7) &&& (r >>> 3))
  (y p + y q + 2 * cnt ((p >>> 3) &&& (q &&& 7)) + 3 * y (p ^^^ q)) % 4 == 2
def Rule (b : Nat → Nat → Bool) (f : Nat → Bool) (e : Bool) : Prop :=
  ∀ p q, p < 64 → q < 64 → p ≠ 0 → q ≠ 0 → p ≠ q → omega p q = false →
    b p q = ((f p ^^ f q ^^ f (p ^^^ q)) ^^ (e && beta p q))
/-- exchange X and Z of carrier 1 (bits 0 and 3) -/
def sw (p : Nat) : Nat := (p &&& 54) + 8 * (p % 2) + p / 8 % 2
/-- the turn of the answer depends on the test of carrier 1 alone -/
def s (sX sZ sY : Bool) (p : Nat) : Bool :=
  match p % 2, p / 8 % 2 with | 0, 0 => false | 1, 0 => sX | 0, _ => sZ | _, _ => sY
/-- the gate respects the product rule b -/
def Gate (b : Nat → Nat → Bool) (sX sZ sY : Bool) : Prop :=
  ∀ p q, p < 64 → q < 64 → p ≠ 0 → q ≠ 0 → p ≠ q → omega p q = false →
    b (sw p) (sw q) = (b p q ^^ (s sX sZ sY p ^^ s sX sZ sY q ^^ s sX sZ sY (p ^^^ q)))

/-- **The gate reads the sign.** The number of answers it turns (odd or even) is the sign rule e. -/
theorem gate_reads_sign {b f e sX sZ sY} (h : Rule b f e) (g : Gate b sX sZ sY) : e = (sX ^^ sZ ^^ sY) := by
  have g1 := g 3 24 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have g2 := g 1 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  have g3 := g 8 16 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  simp only [show sw 3 = 10 from rfl, show sw 24 = 17 from rfl, show sw 1 = 8 from rfl, show sw 2 = 2 from rfl,
    show sw 8 = 1 from rfl, show sw 16 = 16 from rfl] at g1 g2 g3
  rw [h 10 17 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    h 3 24 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)] at g1
  rw [h 8 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    h 1 2 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)] at g2
  rw [h 1 16 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide),
    h 8 16 (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)] at g3
  simp only [show beta 10 17 = false from by decide, show beta 3 24 = true from by decide, show beta 8 2 = false from by decide,
    show beta 1 2 = false from by decide, show beta 1 16 = false from by decide, show beta 8 16 = false from by decide,
    show (10:Nat) ^^^ 17 = 27 from rfl, show (3:Nat) ^^^ 24 = 27 from rfl, show (8:Nat) ^^^ 2 = 10 from rfl,
    show (1:Nat) ^^^ 2 = 3 from rfl, show (1:Nat) ^^^ 16 = 17 from rfl, show (8:Nat) ^^^ 16 = 24 from rfl, s] at g1 g2 g3
  clear h g
  revert g1 g2 g3
  generalize f 1 = a1; generalize f 2 = a2; generalize f 3 = a3; generalize f 8 = a4; generalize f 10 = a5
  generalize f 16 = a6; generalize f 17 = a7; generalize f 24 = a8; generalize f 27 = a9
  revert a1 a2 a3 a4 a5 a6 a7 a8 a9 e sX sZ sY
  decide

/-- A silent exchange of the two digits (no answer turned) leaves only the rule without sign. -/
theorem mirror_no_sign {b f e} (h : Rule b f e) (g : Gate b false false false) : e = false := gate_reads_sign h g
/-- **Half a kick.** Twice the gate is the kick of Y (it turns X and Z, `sX ≠ sZ`), and the gate leaves the answer to Y alone.
Then the rule is the Pauli rule. -/
theorem half_kick_pauli {b f e sX sZ} (h : Rule b f e) (g : Gate b sX sZ false) (k : (sX ^^ sZ) = true) : e = true := by
  rw [gate_reads_sign h g]; simpa using k

/-- Not vacuous: the Pauli rule has such a gate, and the rule without sign has the mirror. -/
theorem pauli_has_half_kick : ∃ sX sZ, (sX ^^ sZ) = true ∧ Gate beta sX sZ false := by
  refine ⟨false, true, rfl, ?_⟩
  have k : (List.range 64).all (fun p => (List.range 64).all (fun q => p == 0 || q == 0 || p == q || omega p q ||
    (beta (sw p) (sw q) == (beta p q ^^ (s false true false p ^^ s false true false q ^^ s false true false (p ^^^ q)))))) = true := by
    decide +kernel
  intro p q hp hq p0 q0 pq ho
  have c := List.all_eq_true.mp (List.all_eq_true.mp k p (List.mem_range.mpr hp)) q (List.mem_range.mpr hq)
  simpa [p0, q0, pq, ho] using c
theorem no_sign_has_mirror : Gate (fun _ _ => false) false false false := by
  intro p q _ _ _ _ _ _
  have z : ∀ r, s false false false r = false := by intro r; unfold s; split <;> rfl
  simp [z]
#print axioms gate_reads_sign
#print axioms half_kick_pauli
#print axioms pauli_has_half_kick
#print axioms no_sign_has_mirror
