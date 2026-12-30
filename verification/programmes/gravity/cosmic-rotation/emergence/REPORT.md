# What can emerge from the rounded rule: independent assessment and three investigations

30 December 2026. Guiding pull request: 2128, issue 2127. Rule throughout, unless a line says otherwise:
`X_{t+1}(r) = (R(sum of the six neighbours of X_t) - X_{t-1}(r)) mod q`, `R(m) = floor((m+1)/3)`, on the cubic lattice.

Tags: **[Lean]** kernel-checked statement, **[proof]** paper proof, **[finite]** exact finite computation, **[numerical]** sampling or measurement,
**[reading]** interpretation. The earlier records of this branch are unchanged.

## 1. In plain words

The rule is simple: each cell looks at its six neighbours, rounds a third of their sum, and subtracts its own older value. Nothing is ever lost.

- **Can it contain a working observer?** Yes, if somebody prepares it. Four small oscillators on a line compare two pulses, remember
  whether they matched, react, and return exactly to the start. They work whenever the signal happens to arrive.
- **Where does the information go?** Out again. After the reset the device knows nothing, and the outgoing pulses still carry the message.
- **Can it come back?** Yes. A region can lose a bit completely and find it again a few steps later. This happens even in a completely random
  environment. The older, linear rule never does this for simple regions.
- **Does light emerge?** Partly. In a gently noisy background, weak disturbances move like ordinary waves, equally fast in all directions.
  The background slowly heats up, and then the wave is lost. This is one kind of wave without polarisation, so it is not yet light.
- **What stands in the way?** Every device needs a perfect, quiet background. One wrong cell can grow into chaos. No finite region can
  keep a memory in every environment. Nothing found here explains who prepares the background.

## 2. Main results

| # | Result | Evidence | Weakest point | Record |
|---|---|---|---|---|
| 1 | An observation cycle at q = 8: compare, store, react, exact reset, for every launch time and both messages; the message and launch class are readable from the outgoing pulses | [Lean] `Obs.observer`; full rule in three dimensions [finite] | device infinite in one direction; exact preparation; message is a time difference | `observer/` |
| 2 | Return of erased information from uniform surroundings: q = 6, every finite region; q = 2, distance 0, 0, 0.534 for a cube of side 2; q = 2, half-spaces | [proof] with exact counts; half-space [Lean] `Return` | effect at q = 6 only 2e-7; large effect only at q = 2 | `return/` |
| 3 | A one-way mirror sends an exported bit back into a reset receiver; the next reading is b1 AND b0; three exact resets | [finite], all eight words | prepared pulses; three rounds; periodic across the axis | `return/` |
| 4 | Capacity law: at most M of N independent bits are held, the rest stay recorded outside, and which ones are held is free. One bit is lost for ever only if every inflow is used up by fresh readings | [Lean] `Trade` | the saturation condition is a hypothesis | `return/` |
| 5 | No finite region keeps an exact record in all surroundings longer than half the sum of the two widths, q >= 4; no finite wall for any q >= 2 | [Lean] `Fading` | says nothing on approximate records or special surroundings | `receiver/` |
| 6 | Exact wave law for the mean effect of any finite change, coefficient 1/3 derived by averaging over the noise | [Lean] `mean_wave` | 3^N noise levels for N steps; a mean over preparations | `vacuum/` |
| 7 | In the uniform state an added signal is invisible to every later observation (one-time pad) | [Lean] `pad` | setting a cell to a value is not covered | `vacuum/` |
| 8 | Weak isotropic waves on a prepared three-level background, speed 1/sqrt 3 within about 1 %; lost after about 0.2 q^2 to 0.4 q^2 steps | background [Lean], waves [numerical] | few q, short runs | `structure/`, `vacuum/` |
| 9 | Bounded integer fields that obey the wave equation exactly have long waves only along the four body diagonals. A periodic background with an isotropic response lets single errors grow without bound | [proof], key lemma [Lean] | the second takes the weak-density limit first | `structure/` |
| 10 | Wires one cell wide: q = 2, any bit stream at speed 1; q >= 3, single edits at speed 1/3 | [Lean] | prepared along the whole length; errors inside garble the signal | `structure/`, `vacuum/` |
| 11 | Insulated slabs and sealed regions at q = 2 (and q = 3 with background 1) | [Lean] | the sealing also stops signals sideways | `audit/`, `vacuum/` |
| 12 | The quiet eight-level background is only metastable: two one-level errors two cells apart start growing disorder | [numerical] | short runs | `audit/` |

Results 2, 4, 5 and 6 connect directions that were separate. Result 5 says that memory needs special surroundings. Result 2 says that an empty
memory is no proof that the information is gone. Result 7 says that waves and equal counting need different states. Result 4 separates
"something is always hidden", which follows from finite capacity, from "this fact is hidden for ever", which does not.

## 3. Assessment of the earlier results on this branch

The recomputed mathematics is right (`audit/REPORT.md`, section 3). The classification needs these changes.

| Capability | Earlier status | Assessment |
|---|---|---|
| Microscopic handedness | established under preparation | keep; a second medium shows it without wrap-around |
| Mirror-sensitive interactions | established | rephrase: a mirrored detector exchanges its outputs; mirroring the tested backgrounds changes nothing without wrap-around [Lean] |
| Two-component transverse transport | conditional constructions | keep, add "infinite sheets, exact background"; the exactness is now proved for the pair of signals at q = 20 [Lean, in the release draft] |
| Accumulated rotation | unresolved | split: impossible for all backgrounds whose neighbour sums are multiples of three [Lean]; open for the others |
| Electromagnetic continuum | conditional | downgrade to "scalar wave limit plus a decoder"; Gauss's law holds in the decoder for arbitrary numbers [Lean] |
| Autonomous polarisation observation | partial, sharp timing obstruction | rephrase: the 75 % limit belongs to a source and an analyser launched together; an analyser started earlier removes it [Lean, finite] |
| Physical memory and reset | established in prepared channels | keep with the word "ideal"; 9 of 30 single one-level errors spoil the receiver |
| Recovery of exported information | established conditionally | keep; extended by results 2 to 4 |
| Origin of polarisation probabilities | unresolved | unresolved |

Hidden assumptions found: sheets or lines without end; a flat background without a single error; pulse timing and the reading site supplied from
outside; source and analyser launched on the same tick; backgrounds that are blind by construction. One step of the "angle" in the scanner is the
same as a delay of eight ticks [Lean], so that decoder cannot tell a rotation from a longer path.

## 4. Negative results
- No compact gate that writes into a memory beside a guided wire was found (search only).
- No common stable background that both carries signals and stops errors was found among uniform media up to q = 12 (few trials each).
- No rotation of a polarisation appears in any background tested in `structure/`; the only soft mode is a scalar.
- The return of an erased bit at q = 8 was below 0.003 for one cube corner (sampling).
- An ordinary two-way mirror failed for all of about 70 clean-up sets.

## 5. Assumptions that remain
Exact initial data; a quiet or suitably noisy background and its origin; parts without end in one or two directions; readings taken from outside;
the value of q. The rule itself is one candidate for the microscopic dynamics and is not derived. Quantum probabilities, electromagnetism and
gravity are not derived by any result here.

## 6. Recommended next steps, in order
1. **Containment of errors.** One structured medium, probably q = 2 to 4, that carries a signal and stops errors: a source, a bend and a gate for
   the one-column wire. A finite box in empty space at q = 2 is closed, so the search can be exhaustive box by box.
2. **Return per surface area.** How much information per surface cell returns to a large region, and does any duty of fresh reading make it zero?
   This decides whether OI's hidden sector is hidden for ever or only for a time.
3. **Life of the noisy background.** Prove or refute the q^2 law, or find noise that heats more slowly. This decides whether waves can cross large distances.
4. **A compact write gate**, or a proof that a cleanly transmitted pulse never changes a resting memory.
5. **Rotation in active handed media**, only with a control that changes the path length alone and with the melting time stated.

## 7. Files
Each folder has its own `REPORT.md` and `check.py` (up to about 30 s each, ending "all as expected"; numpy and g++). `return/check.py --lean` and
`vacuum/check.py --lean` also compile the Lean files; set `LEAN` to a Lean 4 executable with Mathlib on its path. `observer/*.lean`,
`structure/Wire.lean`, `receiver/Timing.lean`, `audit/Audit.lean` and `return/Return.lean` use core Lean only (4.37.1). The folder reports were
written by separate investigators and are kept as delivered, with local paths removed from two scripts.
Results 1, 2, 4, 5, 6 and 7 and the q = 2 wire of result 10 are proposed for the papers in draft pull request 2138.
