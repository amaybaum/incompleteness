# P1B: does any observer condition separate classical, quantum and beyond-quantum worlds?

First stage, 31 December 2026. Tags: [Lean] [proof] [finite] [numerical] [reading]; U, T, C, O as in the brief. "Memory" marks literature quoted without looking it up.

## 1. Answer
- **Survival, as normally meant, separates nothing.** A service judged on the observer's own transcript, which works for every input, works in every world, whatever the chances and links [Lean, U].
- **One law can hold all three.** The same local law and the same two observers get S = 2, 14/5 or 4. Only a prepared table differs [finite, C].
- **A sharper condition does separate them: how a carrier can be read.** Two results:
  1. Carriers with two sharp but not jointly askable questions ("box carriers") have no interacting undoable change at all [Lean core, proof, U in its class].
  2. If a carrier has a second question, certain in one way only, and a contact copies *x* while the old *z* reappears in a comparison, its states form exactly a **circle**. Then S ≤ 2√2, and the same contact makes a pair that reaches it [Lean for circle and bound, proof for the pair].
- **Neither premise of result 2 follows from OI or from survival.** Classical digits keep the contact and lack exclusivity.

## 2. Baseline
- Ordinary services exist in deterministic worlds: reading, copying, AND and endless input under the rounded rule, on a prepared background [Lean, finite: #2142, #2145]. Repair together with everything else is missing.
- S ≤ 2 if no question reaches the other side in time. OI's general tables reach 4 [Main 3.3]. S > 2 needs far influence.
- Ceiling 2√2 from comparisons of many pairs [Lean, #2135], or from "give and take" for two alike pairs (#2121, #2122; Cabello's argument). It says nothing on reaching it. #2121: with separate questions fixing the state, three alike cells and give and take, exactly two contact rules remain, ordinary and quantum.
- #2132: a timed exchange forces three signals and quantum rules, but needs continuity, complete signals and conservation.
- #2144, #2145: no copying ban from the rounded rule, no limit by kind from sustained operation.
- **Exhausted, not to be repeated:** copying bans from known apparatus; missing self-knowledge as a source of quantum limits; more rules for five acts with fitted chances; matching one score (85.36 %) as evidence.

## 3. "Sustainable observer" without probability
A finite program with an account of ticks, cells, fresh blanks and exported waste. Services: measure (its note follows the answer), record, remember, predict (a learnt rule keeps working), communicate, renew (return to ready). Each is a condition on its transcript of outputs and inputs.

**Blindness theorem** [Lean `Blind.lean`, U]. A service holds in all worlds exactly if it holds for all input sequences. So a robust observer lasts next to classical, quantum or box devices alike. Only two kinds of condition can depend on the world: those that count on regular inputs, and those that say what *cannot* happen.

**Middle theorem** [Lean, simple logic]. A condition true for quantum and false for classical and for box worlds is kept neither by adding resources nor by removing them. A list of things an observer must be able to do can therefore never select quantum mechanics alone. A ban is needed as well.

## 4. The five cases
| Case | World | Support |
|---|---|---|
| (i) classical | reversible universal automata; here a line of cells with a prepared table, S = 2 | [finite]; universality from memory |
| (ii) beyond quantum | same line and observers, table with S = 4 | [finite] |
| (iii) quantum statistics | same line and observers, table with S = 14/5 | [finite] |
| (iv) quantum conditions, no lasting observer | a closed register of n qubits with all gates. It has at most n blanks; exact renewal ends when they are used | [proof, counting] |
| (v) equal capability, different chances | (i) to (iii) themselves: 12 rounds, same record length, renewal, waiting time and one fresh digit per round | [finite] |

Preparation needed: table, one digit per round and synchrony. (i) to (iii) are toy observers that ask, record, count time and reset; they do not repair themselves, and (iii) is one table, not all of quantum theory. (iv) also exists classically, so it shows independence, not a quantum defect.
**No service is missing in a classical world** if services are computable and no answer is due before a signal can arrive. Exact limits of the simulation:

| Extra condition | What happens |
|---|---|
| stations at distance L, answers due before L ticks, questions independent of the preparation | S ≤ 2 (known) |
| the same with L ticks allowed one way | every non-signalling table, up to 4 [proof, finite] |
| any fixed pattern of who hears whose question | the possible tables form a body with finitely many corners. It is **never** the quantum set, which is curved, with irrational maximum 2√2 [proof; irrationality Lean] |
| observer's clock runs on while distance varies | the wait grows with distance and is noticed; if the clock waits too, it is invisible |
| finite memory and time | large quantum experiments fail first; inside, this looks like a size limit [memory] |
| more than two sides, hidden influences of finite speed | quantum tables then allow signals (Bancal and others 2012, memory) |

Delay and hearing never single out 2√2. More generally, finitely many linear conditions with rational numbers on finitely many pairs cannot have 2√2 as their maximum. Ways out: products of independent pairs, unlimited numbers, a smooth family of tests.

**Two yes/no tasks tell the types apart without probability** [finite]. Separated halves of an observer must (a) always win the 3×3 square task, (b) always win the CHSH task. Classical: neither. Quantum: (a) only. Box: both. No survival need for either was found: a smaller observer, or later deadlines, avoid them.

## 5. Directions searched
| # | Direction | Decisive test | Result |
|---|---|---|---|
| 1 | Survival services select | blindness theorem | **refuted** for robust services |
| 2 | Delay or cost selects | finitely many corners | **refuted** |
| 3 | Deadline tasks as survival need | square task, CHSH | separates, but not a survival need |
| 4 | Undoable reading excludes boxes | section 6 | **holds** in its class |
| 5 | Exclusive second question plus contact | section 7 | **holds**: circle and 2√2 |
| 6 | "Reading loses nothing" gives 2√2 | fourth-power carriers | **refuted** [numerical]: S = 3.36 |
| 7 | Smooth undoable change | corners | excludes finite classical *and* box carriers; not a survival need |
| 8 | Extracting hidden information destroys the observer | #2120, #2129, sections 4, 6 | it creates signals, not ruin; box and quantum worlds both need hiding |
| 9 | Observers of one kind of matter | sections 6, 10 | promising, open |

## 6. Restriction, disturbance and reading: one origin
Class: separate questions fix the joint state; all separate preparations and tests exist; a change can be undone by a change of the same kind.

**A. Box carriers cannot interact** [Lean `Frame.lean` for the first step; proof; finite control]. Take n carriers, each with m ≥ 2 two-valued questions that can all be definite. *Any* joint state space is allowed, not only the largest.
- Definite states form a balanced frame. If T and its inverse keep all mean answers in [−1,1], T is orthogonal and sends definite states to definite states [Lean].
- Their inner products then show which states differ in one digit and which digits share a carrier. So T only renames answers within carriers and permutes carriers [proof; 8, 128 changes counted].
- No undoable change links separate box carriers, and none makes one note depend on another.
- For the largest joint state space this is known (Gross, Müller, Colbeck, Dahlsten; Al-Safi and Richens). Whether "any joint space" is new must be checked.

**B. A classical note cannot learn undoably from a non-classical carrier** [proof]. Undoable changes permute the indecomposable parts of the combined state space. The note learns at most the classical label. Non-classicality is contagious: whoever reads undoably must share it.

**C. With a plain note, definite but not jointly askable is unreadable** [Lean `Undo.lean`]. Let the note be plain (one state for each certain answer) and the carrier symmetric about a centre. If reading *x* loses nothing in all later joint tests, then *x* certain leaves only **one** state. Classical double digits escape, because "do *x* and *z* agree?" is a question there. Box carriers fail. With a *box* note the reading can keep everything in the joint table (section 7), but by A no allowed change undoes it.
**So to P1.2:** an observer who may hold *x* and *z* definite in a carrier, without a joint question, cannot read it undoably. In the class this links restriction and readability. C covers delays and later adaptive control, since all later joint tests are allowed. Not covered: additional joint properties, irreversible reading, hidden parts. The box world of section 4 uses exactly these exits.

**D. Corners forbid smooth change** [proof]. For carriers with finitely many extreme states, any joint space and separate tests: a zero chance cannot change to first order, in either time direction. These zeros fix every product state. So every smooth undoable change is trivial. It covers finite classical carriers and boxes at once.

## 7. The circle theorem [Lean `Round.lean`]
Two questions *x*, *z* in [−1,1]; mixtures and turning round *z* are allowed.
1. **Exclusive, one way:** *z* = 1 can be certain, in one way only, and tests tilted slightly from *z* exist.
2. **Contact:** a fresh note with *x* = 1 copies *x*; the old *z* is found again when the *z*-answers of carrier and note are compared. Each answer of the note leaves a possible carrier.

**Then the possible (x,z) are exactly x² + z² ≤ 1.** Idea: the contact acts on the ratio of the two *x*-chances. A step far from *z* can be cut into many small ones, and one-way certainty makes the total loss vanish.
- **Upper bound:** S ≤ 2√2 for any partner of such a carrier [Lean `ceiling`; the step from pairs to vectors on paper].
- **Reached:** the contact on *z* = 1 gives a pair with *xx* = *zz* = 1. Tests at 45° then give 2√2 [proof].
- **Not assumed:** Hilbert space, chances from squares, symmetry under rotation, continuous time, undoing, two alike pairs. **Not derived:** a third question, complex numbers, the rest of quantum theory, wins in many-party tasks.

| Drop | Survivor |
|---|---|
| second question | classical bit, S = 2 |
| exclusivity | square carrier: two classical digits (S = 2) or boxes (S = 4). Contact is fine [finite] |
| contact | fourth-power carrier, S = 3.36 [numerical] |
| tilted tests | diamond with two tests only [finite] |

**Strongest objections.** (a) The contact is half of the quantum controlled flip, written as a physical rule. It is close to "give and take" (#2121) and to Cabello's comparison. (b) It is exact. The fourth-power carrier misses it only by a chance of −0.00003 in our witness, and keeps 95.8 % of *z* with S = 3.36. At power 20 it is 98.6 % with S = 3.86. An approximate version needs a measured degree of exclusivity. (c) A smooth range of tests is assumed.

## 8. Principles from the literature (from memory unless marked)
| Principle | Classical passes? | Upper bound | Reaches > 2? | Standing |
|---|---|---|---|---|
| No signals | yes | 4 | no | shielding a memory needs a local form of it |
| Information causality, macroscopic locality, non-trivial communication cost | yes | 2√2 for the first two (a weaker value for the third) | no | independent |
| Local orthogonality; no third-order interference | yes | near 2√2 with copies; not by itself | no | independent |
| Comparisons of many pairs (#2135) | yes | 2√2 [Lean] | no | independent; "sustained" supplies the number, not the comparison |
| Purification | **no** | with others | yes | near to quantum; not a survival need |
| Smooth undoable change (sharp classical bits fail) | **no** | with others | yes | independent; OI's ticks lack it |
| Exclusive question plus contact (section 7) | **no** | 2√2 [Lean] | **yes** | independent; half quantum in disguise |

## 9. Smallest distinction found
- **(i) against (iii):** can a carrier have a second question that is certain only when the first is completely open?
- **(ii) against (iii):** can a reading return *z* in a comparison although *z* excludes *x*? With boxes, both are definite at once and undoable reading fails.
- **OI:** neither the exclusive question nor hiding from all apparatus follows. The additive rule has the contact, without exclusivity. This agrees with #2122 and #2123, where the same piece was missing. It is a premise today, not a consequence.

## 10. Recommended depth (two)
1. **Circle theorem with errors.** Prove or refute: if the contact keeps a share 1−η of *z*, and tests tilted by b keep at least 1−κb², then S ≤ 2√2 + O(√(κη)). Counting steps in the Lean proof suggests this rate. Smallest example: power family. Counterexample sought: carriers with fixed κ, η → 0, S fixed above 2√2. Stop: a proved rate, or one such family. Then ask only whether any observer need supplies exclusivity; stop if a two-digit classical world meets the need.
2. **One kind of matter.** Observers consist only of carriers of one kind, all contacts undoable, and must have copy and AND on definite *x*. Prove or refute: a kind with an exclusive second question then has S ≤ 2√2 and cannot stay with finitely many extreme states. Smallest case: two questions, three carriers. Counterexample sought: a finite set of states closed under copy, AND and the exchange of *x* and *z*. Stop: one closed finite example, or a proof for two and three questions.

## 11. Questions for the web
1. Undoable changes of box carriers for *every* joint state space, not only the largest (Al-Safi and Richens 2015; Gross and others 2010)?
2. Is the circle theorem known: state shape forced by one controlled contact (Chiribella and Yuan on sharpness; Kleinmann on sequences; Müller and others)?
3. Reading without loss implies uncertainty: earlier version of `Undo.lean`?
4. Classical notes reading non-classical systems undoably: general no-go in the hybrid literature?
5. Bancal and others 2012 and later: exact conditions for finite-speed hidden influences.
6. Finite theories with Toffoli-type and complementary-exchange contacts beyond quantum.

## 12. Evidence and limits
`Blind.lean` (core), `Frame.lean`, `Undo.lean`, `Round.lean` (Mathlib): standard axioms only, no `sorry`. `check.py`: under 60 s. Paper only: classification step in 6A, 6B, 6D (it needs all separate tests), corner argument in 4, pair in 7. No independent critic has read any of it. Everything in 6 and 7 is conditional; nothing changes an OI premise.
