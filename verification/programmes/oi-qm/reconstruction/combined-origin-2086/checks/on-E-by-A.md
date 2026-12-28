# Critic's check of strand E (by A)
Not read: ROBUSTNESS.md, E's MAP and program. I proved E1 before reading.

**E1: right.** Add: after moving terms, give both sides the same total by adding "discard, put c".

**E2: right with two additions.**
- *Linked undoing* is used; it follows, as g^{n_k−1}→g⁻¹, and Kn is closed.
- *R4 isn't needed: right.* Before the ball is known, "e_s tells the answer" needs proof. J(x) = chance of "cell no, recorder s" after u(x⊗s) is affine, ≥0, and 0 at a and a′, so at c. c is interior, so J=0; likewise the other way. Given recorder s, the cell is then in a, so u(n⊗s) shows nothing. The e_s span all readings: along any direction v some c+tv is sharp. This works for each question alone; steps 3 and 5 can go.
- *m=2: right.* Sign flips make the nine product axes perpendicular; eight are permuted; so x⊗z→±x⊗z. With [[1,1],[0,1]], directions (45,28)/53 and −(28,45)/53: (1−4545/2809)/4=−434/2809.

**1a: right.** Norm: greatest gap in chance.
**1b: right.** Triangle wave: the constant and n odd harmonics survive.
**1c: right.** Smooth, strictly convex, symmetric, no ellipsoid.
**1e, first point: right if** "sharp" means *every boundary state*; false for extreme states (quantum three-state system).

**AC with errors: right with a change.** Say that κ and h_n are distances in which perfectly distinguishable states are 2 apart. Then 3(2κ+⅔h+h)=6κ+5h.

**E3: size plausible, constant 10 not decided.**

|Step|Verdict|
|---|---|
|1|right; double cone gives 2/((D+1)(D+2))|
|2|right: (1−e)B ⊂ hB ⊂ B, volumes give both sides|
|3|σ not checked (source not read). It must hold *in company*, not only for a free cell|
|4|**gap**, below|
|5, 6|right without errors; error count not checked|
|7|right in size: ρ·(ρ³δ)^{1/2}|

*Gap in step 4.* A half turn made with a recorder discards that recorder. It is therefore undone only as well as the recorder is unlinked, that is up to O(σ), not 2ε. Safe: three half turns R satisfy R²≈1 up to about 6σ, so use θ(6σ)≈6(D+2)σ. The order stays the same, as D≈√2ρ; the constant may be about 16 (rough guess). Steps 5 and 6 need the same change.

*Hypotheses to state:* the undoing map is itself a law; errors are measured in company; δ covers a recorder beside a linked pair.

## E2 and A5 together
E2's blank starts give H, and full undoing contains A5's (S). So E2 follows from A5, without step 7 or the m=2 case.

**Joint statement.** Frame, R1, AC, (S) for one sharp question, and either
- (H) half turns are laws of one cell; or
- every sharp question has an undoable record

⇒ n cells are exactly n quantum bits.
**Variant.** One undoable record is enough if reversible changes of one cell, linked too, join all sharp states.

**Sharpness.** World B^m satisfies R1 and AC, but only recovery of cell and start separately; every m≥3 occurs. Real quantum bits lack only AC. So neither AC nor joint recovery can go. Whether H can is open.
**Shared objection:** AC is LT.
