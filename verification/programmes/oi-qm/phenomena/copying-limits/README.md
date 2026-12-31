# Readable but uncopyable records

**Status: plan and positive control. No result yet.** Research record only. No premise, manuscript or status change.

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

## Positive control

[`control/`](control/check.py): two values per cell, quiet surroundings, four fixed excitations and one optional input. At tick 1 two pointers both read the input. At tick 2 each pointer alone controls its own target. At tick 12 the whole world is back in its initial state, with no intervention. The control was proposed by Alex Maybaum. It is reproduced here by a search and by a separately written program on the raw rule. A claim that something cannot be copied has to let this control pass.

Run `python3 -I -B check.py` in `control/` (needs numpy, a few seconds). It ends with `all as expected`.
