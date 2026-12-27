# B2. From a pair's own facts to Bell violation
**Answer.** One thing is missing: a reading *between* two alternatives that is better than tossing a coin between them. Given this on ONE side, a faithful, undone record whose coherence is visible to local readings forces CHSH>2. For 3-balls with free local turns, a perfect record that is perfectly undone forces exactly 2√2. No quantum pair space is assumed.

## Results
1. **Forced violation.** *SUFFICIENCY; proved.* A: any system with two extreme alternatives. B: a ball with sharp affine readings. Record faithful, with equal counts. If the records of +x and −x differ for some pair of local readings (coherence t>0), then CHSH=2√(1+t²)>2. Undoing plus local tomography gives this difference.
2. **UNEXPECTED: 2√2 is forced.** *SUFFICIENCY; proved.* Two 3-balls, local tomography, local turns allowed before undoing: restored length V implies t≥V/(2−V). V=1 gives t=1 and CHSH=2√2. Without the turns the same argument gives only √5, attained by an explicit example.
3. **With errors.** *SUFFICIENCY; proved, not sharp.* Record error ≤eps per lab: CHSH≥2√((1−4eps)²+t²). For 3-balls violation is forced for eps<0.0029 (V=1), 0.0023 (V=0.9), 0.0007 (V=0.5). This rules out all Bell-local worlds with such labs, not only the divided ones D2 excluded.
4. **Triangle.** *NECESSITY; proved, last step in Lean.* These three can't hold together: Bell-local hidden states; visible undoable exact record; in-between reading. Each pair is possible, with explicit worlds.
5. **Full pair.** *CONDITIONAL.* If the record is reversible on the whole pair set, continuous LOCAL turns already generate a continuous non-local pair motion (proved). So neither continuous recording nor partial records need be postulated. From there the literature theorem (from memory, not re-proved) is used, only for "quantum pair space".

## Candidates
| Candidate | Verdict |
|---|---|
| continuum of sharp readings | works; two in-between readings on one side suffice |
| continuous recording | not needed |
| record in any alternative reading | not enough: bit cells have it for x and p |
| spare carriers | not enough: bit cells have them |

## Bit cells
They pass undoability, visibility, local tomography, records in x or p, and spare cells. They lack only the in-between reading: any reading defined at each hidden point has |g_x|+|g_p|≤1. A local hidden world with continuous sharp readings can have such readings, but then loses undoing (read-and-copy balls) or visibility (memory-key world: the first contact stores the old vector in a hidden memory that a second contact restores).

## Is undoability derivable from a one-to-one law?
- **Positive (proved):** for an isolated pair with finite hidden space, or a compact accessible set mapped onto itself, repeating the *same* contact undoes the record, exactly or as closely as wanted. No reversed law is needed.
- **Negative (explicit):** a one-to-one local law that carries the record outward at top speed. No insider ever catches it.
- **Still missing:** (i) no copy escapes, (ii) the contact can be repeated by a controller holding no trace of the input, (iii) compactness, or a sign flip: the continuous-cell record never returns by repetition, but a half-turn of B inverts it.
- **The chain fails inside A2's class (proved):** A2 obtains reversibility for cells with definite local values. Those worlds are Bell-local, so by result 4 they can't have in-between readings. Reversibility must be obtained without classical state points.

## Attack
- The ball carries much weight: it contains the in-between readings, affine with full sharpness, also on B's states conditioned on A. The forced violation needs only g_z+t·g_w>1; the 2√2 result needs the round 3-ball.
- VISIBLE is a real assumption; undoability alone doesn't give it (memory-key world). Local tomography supplies it by fiat.
- Result 2 assumes the undoing process gives legal outputs also after arbitrary local turns.
- The result says what must be true, not what enforces it. Neither roundness nor undoability is derived from observational incompleteness.
- Theorem 1 isn't a loophole against G2: a G2 world simply can't satisfy the premises.
- Known (memory): CHSH=2√(1+t²) is Horodecki's formula for quantum pairs. The derivation without quantum pair space, the t≥V/(2−V) bound and the triangle: don't know; related to "entanglement and classicality" and to tests of quantum memory.
- Lean covers only: existence of a rational in-between direction, the CHSH bound for finite local mixtures and the resulting contradiction, the cell's self-inverse. Thresholds are floating-point evaluations of a proved formula.

## Failures
Continuous recording as the extra condition: unnecessary. Chain hiding ⇒ reversible ⇒ Bell violation: blocked. Sharp noise threshold: not found.

## Most valuable next step
Ask what forces an in-between reading. Test: do "hidden relation" (S6 hypotheses) plus one continuous reversible path of sharp readings from x to p already exclude classical state points and force a round state space?

Files: BFS.md, PROOFS.md, check.py/.out, Core.lean, lean.out.
