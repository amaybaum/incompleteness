# Physical conditions for quantum theory: consolidated assessment

Research cycle of 27 December 2026, issue #2074, draft pull request #2075. These are research results, not adopted premises and not manuscript text.

## 1. The answer in brief

**Observational incompleteness alone still doesn't give quantum theory.** No result of this cycle derives quantum behaviour from the fact that the observer is inside the world. What the cycle does give is a sharper list of what has to be added, and exact links between questions that used to stand apart.

1. **A pair theorem.** Two systems must be exactly a pair of real-valued quantum bits if three things hold: each has a continuous family of sharp readings that can be turned separately, the pair carries exactly one number beyond local statistics, and one non-local reversible interaction exists. Bell violation at the quantum maximum then follows. It isn't put in.
2. **A record theorem.** If a system leaves a faithful record in a device, and undoing that record brings the system's alternative states back with strength V, the pair reaches a Bell value of at least 2√(1+V²) and never more than 2√2. The device is arbitrary: nothing is assumed about its size, shape or readings. How it interacts is part of the premises. This holds for systems described by two numbers. For three numbers, as in an ordinary quantum bit, the guaranteed value is 2√(1+V²/4), still above the classical limit of 2.
3. **A probability theorem.** At one junction that mixes two paths without loss, with one click per run, probabilities must be squares of additive amplitudes, and alternatives can interfere only in pairs. In effect, lossless mixing and the square law are nearly the same demand.
4. **A common missing piece.** Three routes need sharp readings *between* two alternatives. A cell that is fixed by two numbers and evolves under one unchanging law without ever losing sharpness has them automatically: waiting and then reading is such a reading.

The largest open question has moved. It is now: **why should an inside observer find that two numbers fix everything about a small system, that sharpness lasts, and that records can be undone?**

## 2. Main results and their standing

"Paper" means a written proof. Each result below was re-derived by a critic who worked from the bare statement before opening the author's proof. "Lean" is named only where the computer proof covers the stated result.

| # | Result | What kind of result | Standing |
|---|---|---|---|
| 1 | Pair theorem: separate continuous turning + exactly one further pair number + one reversible non-local law ⇒ real quantum pair, Bell value 2√2 reached | Uniqueness, conditional | Paper; two independent proofs; one step by exact computation, repeated by three separate programs |
| 2 | Without a further pair number, such systems can't interact reversibly at all | Necessity | Paper, confirmed |
| 3 | Two numbers + one unchanging law in continuous time + lasting sharpness + real alternatives ⇒ round state space, reversible motion | Sufficiency | Paper, confirmed. Lasting sharpness comes close to assuming reversibility |
| 4 | Record theorem (point 2 above), with an error version | Sufficiency | Paper; two critics proved it separately. The central algebra is in Lean, for a device space of any dimension. Tested exactly with a square device |
| 5 | For two round three-dimensional systems, restored length V forces coherence at least V/(2−V) | Sufficiency | Paper, confirmed |
| 6 | These three exclude each other: Bell-local hidden states, a visible record that can be undone, a good enough in-between reading | Incompatibility | Paper, confirmed; last step in Lean |
| 7 | If a record can be undone, the pair has properties that aren't mixtures of separate ones | Necessity | Paper, confirmed and strengthened. Close to a known theorem |
| 8 | Two paths, one lossless junction: no third-order interference | Sufficiency | Lean, for responses in any commutative ring |
| 9 | The same for limited beams, with one click per run: probability = square of an additive amplitude, without assuming continuity | Representation | Paper, confirmed |
| 10 | Anonymous, conserved clicks of two carriers leave one free number v between −1 and 1. Any v other than 0 allows a Bell violation with sources, junctions and counters only | Complete list; necessity and sufficiency for this kind of experiment | Paper, confirmed |
| 11 | Waves whose fields add are compatible with a local world, and so are exact grains. Both together aren't | Incompatibility | Paper, confirmed with changes |
| 12 | A laws-keep-ignorance rule: an arbitrary law that keeps the uncertainty bound for all admissible states, also of correlated systems, is linear and reversible | Necessity and sufficiency | Paper, confirmed; second, shorter proof by the critic. All models are Bell-local |
| 13 | Finite worlds: with a time-independent law, an oscillation of frequency ω fades at a rate of at least ω tan(π/n) for n hidden states | Necessity | Paper, confirmed; known mathematics |
| 14 | Silent Bell links use up hidden starting information, at least (S−2)/2 bits per round, given all earlier outcomes and settings | Necessity | Paper, confirmed after a correction |
| 15 | One further pair number + an unchanging contact, possibly random, that correlates systems + every two local readings can always both still be certain ⇒ the contact is reversible | Sufficiency | Paper; statement confirmed, proof repaired by a critic and the repair checked by the coordinator. The sharpness condition is exact and in effect as strong as reversibility |
| 16 | Three systems whose pairs are real quantum bits form exactly three real quantum bits, if pair numbers combined with readings of the third suffice and local laws act locally | Uniqueness, conditional | Paper and exact computation, confirmed. The exclusion of 63 of 64 sign choices is in Lean |

## 3. How the results fit together

- **Histories and probabilities.** Results 8 and 9 answer "why only pairs of histories?" and "why squares?" together. The remaining question is why a junction should mix without loss.
- **Bell limit.** The value 2√2 comes from one laboratory only: a round state space, or the square law, plus the absence of signals. **One extra premise is unavoidable** and had been missed: given what arrives, Bob's click mustn't share hidden noise with Alice's result. A critic found an explicit world that meets every other premise and reaches 4.
- **Randomness.** That premise can be replaced by a weaker and more physical one: whatever links the two clicks can itself be recorded, and carries no signal. If the observer can also choose the needed three-member ensembles at a distance, no recordable quantity can fix an informative click. Randomness for inside observers is then a consequence.
- **Interaction.** Being undoable is what turns an ordinary record into a quantum one. Between "the law is one-to-one" and "somebody inside can undo the record" stand two or three plain facts: no copy escapes, the contact can be repeated by something that keeps no trace, and the motion returns (or a sign can be flipped).

## 4. Decisive negative results

| Tempting idea | Why it fails |
|---|---|
| Hidden information plus real interaction gives Bell violation | Four-state cells have both and stay Bell-local |
| Hiding forces reversibility by itself | An irreversible AND law keeps the relation hidden. The agreement of two hidden relations must also be readable |
| Eight natural conditions together suffice | Worlds with separable pair states satisfy all eight |
| Silence of the readings actually used gives 2√2 | Four beams reach 4. At least the correlation of two further readings must be silent as well |
| Conserved clicks for full beams suffice | An explicit law keeps the total at 1 and still has third-order interference 4/9 |
| Whole-number fields are as good as continuous ones | They allow third-order interference and Bell values of 34/11 when each beam is scored by its own total. With one click per run the excess shrinks to at most 2/N₀ |
| Erasing the finer data explains the silence | Then the Bell value stays at 2 |
| Ordinary records are enough | Read-and-copy makes perfect records in a world without pair properties |
| Identical carriers must show exchange effects | Separate carriers (v = 0) meet all the counting rules |

## 5. Which conditions are needed? (the fourth priority)

| Condition | Necessary? | Can another condition replace it? | Is it enforced by being inside? |
|---|---|---|---|
| Continuous family of sharp readings | Yes for the pair and record theorems: without it, four-state cells pass everything else | Yes: two numbers + waiting + lasting sharpness | No |
| A pair property beyond local states | Yes | It follows from an undoable record | No |
| One reversible interaction | Yes for the pair theorem | Yes: lasting joint sharpness gives it (result 15). In the record theorem one undoing process is enough | No. A one-to-one law isn't enough |
| Exactly one further pair number | Yes for uniqueness: seven numbers allow the complex pair | Perhaps: "two numbers per cell, also after contacts" selects it among the cases tried. Not proved | No. It selects **real**, not the observed complex, quantum theory |
| No signalling | Yes for the bound | – | No |
| No shared hidden noise | Yes for the bound | Weaker form: links are recordable and silent | No |
| Lossless mixing | Yes for the square law | Three-member remote choices give it too, by a known theorem | No |
| Microscopic linearity, basic reversibility, finite state space | **Not assumed** in any main result | – | – |

Exact quantum behaviour without end is impossible in a finite world with an unchanging law (results 13 and 14, under their conditions). An unlimited hidden supply or a changing outside influence is then needed.

## 6. Gaps

1. **Enforcement.** For no premise in section 5 was a law found that makes it true for every inside observer.
2. **Real or complex.** The pair theorem gives the real version. A common reference that nothing disturbs would turn it into the complex one, but nothing forces such a reference to exist.
3. **More than two systems.** Result 16 covers three, with an extra locality premise. Nothing is proved for more.
4. **Two numbers.** Why a small system should be fixed by so few numbers, also after records made elsewhere, is the point at which the quantum probability rule now enters the record theorem.
5. **Exactness.** Lasting sharpness is demanded exactly and for all times. No observer can check that, and there is no version yet for finite times and small errors.
6. **Computer proofs.** Lean covers the pair rule, the central algebra of the record theorem and smaller steps. The pair theorem and the Bell bounds are paper proofs.
7. **Novelty.** Only a short literature search was made. Parts are known or close to known work: Masanes and Müller on round state spaces, de la Torre and co-authors on locally quantum pairs, Barnum and co-authors on local quantum measurements, Richens, Selby and Al-Safi on entanglement and classicality, Hardy and Wootters on the real theory, Gleason. The searches showed no earlier version of results 1, 4, 5 and 11. That isn't proof that there is none.

## 7. Errors found

The critics found 48 points to correct in the first texts, among them three of the coordinator's own mistakes: a wrong hand check of result 14, a refuted step in the argument about waiting, and a wrong example. `CORRECTIONS.md` lists all of them. The original reports stay unchanged.

## 8. Recommended next cycle

| Priority | Question | Why |
|---|---|---|
| 1 | Can a limit on what insiders can record force "two numbers fix a small system", also after records made elsewhere? | It's the common root of the record theorem, the square law and the round state space |
| 2 | When can an insider undo a record? Turn "no copy escapes, contact repeatable, motion returns" into a theorem about worlds with local laws | It decides whether pair properties come from the world's law |
| 3 | Does "two numbers per system, also after contacts" force exactly one further pair number? What changes with three numbers per system? | It removes the last counting assumption and decides between real and complex quantum theory |
| 4 | Versions of results 3 and 15 for finite times and small errors | Without them no experiment can test the premises |
| 5 | Full Lean proofs of the record theorem and of the bound with the weaker noise premise | Both are short and carry the most weight |
| 6 | Error-tolerant version of "adding fields + exact grains exclude a local world" | It's the most directly testable statement |

A specialist literature check of results 1, 4, 5 and 11 should come before any claim of novelty.

## 9. Evidence and resources

Everything is in this directory: tasks and expectations fixed before the work, unchanged reports, critics' own proofs and verdicts, corrections, programs. `replay/run_all.sh` reruns all Lean files and programs.

@@RES2@@
