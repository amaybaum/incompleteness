# Readable but uncopyable records

**Status: work in progress.** Lines B and C and their opponent (X1) have reported. The corrected wording is in section 5 of `record/X1/REPORT.md`, and it replaces the wider statements in B and C. Line A has reported and its opponent (X2) is at work. Research record only. No premise, manuscript or status change.

Goal link (§A.47): #1210 (which limits on copying follow from the dynamics) and #1973.

## Question

Can the same microscopic dynamics support classical records that can be read and copied, while it puts unavoidable limits on copying other operational states? In particular: do the resource conditions that make sustained observation possible also limit copying?

Quantum no-cloning, the Born rule and restrictions on knowledge are not assumed. The retired premise A1 stays retired.

## What is kept apart

- Reading a record, and physically using the answer.
- Copying the classical answer, and reproducing the complete operational state (both time slices of a region).
- Destructive reading, and reading that preserves the original.
- Exact copying, approximate copying and broadcasting. Broadcasting means that two disjoint parts each determine the same thing at one tick.
- Limits from the dynamics, and limits brought in by the preparation or by assumptions about the apparatus.

Every device is counted with its preparation, timing, memory and renewal.

## Starting point

- [COPY-1](../copy1-1210-20261206/RESULT.md) treats the additive rule. With exactly known surroundings everything is broadcast. If the apparatus is only half known, two non-commuting readings are never broadcast at one tick. That half-knowledge is an assumption there, not a consequence of the dynamics.
- #2142 has a four-cell detector that reads both slices of a cell, acts and returns after six ticks.
- #2143 has the capacity needed for exact repeated repair.

## Three lines of work and their decision rules

| Line | Task | What decides it |
|---|---|---|
| A | Exactly known, quiet surroundings, rounded rule. Can the complete state of a region be copied? | Counterexample: an explicit apparatus, exact for all inputs, with an argument for larger regions. Obstruction: a proof that some readable state is never copied |
| B | Partly known surroundings. Does the COPY-1 restriction survive in the nonlinear rule, and can the dynamics produce such partial knowledge? | Counterexample: one exact finite case with all random values enumerated. Restriction: a proof for a stated class |
| C | General reversible dynamics. What does copying cost, compared with reading and repair? | A theorem with exact hypotheses, a case that attains it and a case for each hypothesis that is needed |

Separate opponents review all three lines. A search that finds nothing is reported as "none found in this class".

## First results

- **With exactly known surroundings complete states can be copied** (two values per cell). Two auxiliary cells keep a cell's complete state and make two exact clones of it at tick 4; the whole world returns at tick 12 (Lean: `record/A/Plane.lean`, `keep`; second program `record/OWN/copies.py`). One fixed layered apparatus lets two disjoint parts determine every pattern on a rectangle of any size at tick 3, whatever the rest of the world does (Lean: `plane`, `determined`). For three or more values per cell, two disjoint parts determine one cell's complete state at tick 2 (Lean: `AnyQ.lean`).
- Thick blocks: one fixed apparatus is reported to work for all states of a 3×3×3 block (one program, under review). A proof for blocks of every thickness is open.
- **The restriction of COPY-1 does not carry over to the rounded rule** (two values per cell). Let every apparatus cell have at most one known slot, and let all other slots of the world be arbitrary. Then the complete state of a cell, both time slices, is held by two disjoint pairs of cells at one tick (Lean: `record/C/Half.lean`, `record/B/HalfKnown.lean`, found independently). With the same preparation the additive rule fails. The restriction of COPY-1 stands for its own rule.
- **One budget for reading, copying and repair** (Lean: `record/C/Info.lean`, `Budget.lean`). For reversible dynamics it limits how much is held in separate places. It is necessary, not sufficient.
- **The two time slices of a cell are paid for separately** (Lean: `record/X1/Types.lean`, `splits`; the price on paper). They lie in two halves of the lattice that never influence each other. If the halves are prepared independently, copying the comparison of the two slices costs as much as copying both.
- **A device that limits copying by kind of question** (Lean: `record/X1/Types.lean`). Four cells in exactly known, quiet surroundings carry two bits a and b. Each of a, b and "are they equal?" is held by two disjoint parts at some tick. The pair is never held twice, at any tick. The device returns every twelve ticks. This limit is not unavoidable: one more excited slot at one of 58 places near the device removes it (`record/OWN/four_cells.py`).
- In completely random surroundings two disjoint parts never both determine anything, not even a classical bit (proof on paper).
- No source for half-known surroundings was found in the dynamics.

Limits: the half-known devices need many slots with the right known value (47 in one of them), and none of them renews itself. `record/OWN/half_known.py` is a second program for the first result.

## Positive control

[`control/`](control/check.py): two values per cell, quiet surroundings, four fixed excitations and one optional input. At tick 1 two pointers both read the input. At tick 2 each pointer alone controls its own target. At tick 12 the whole world is back in its initial state, with no intervention. The control was proposed by Alex Maybaum. It is reproduced here by a search and by a separately written program on the raw rule. A claim that something cannot be copied has to let this control pass.

Run `python3 -I -B check.py` in `control/` (needs numpy, a few seconds). It ends with `all as expected`.
