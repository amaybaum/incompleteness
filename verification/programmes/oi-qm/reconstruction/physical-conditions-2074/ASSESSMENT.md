# Physical conditions for quantum theory: consolidated assessment

Research cycle of 27 December 2026, issue #2074, draft pull request #2075. These are research results, not adopted premises and not manuscript text.

## 1. The answer in brief

**Observational incompleteness alone still doesn't give quantum theory.** No result of this cycle derives quantum behaviour from the fact that the observer is inside the world. The cycle gives a sharper list of what has to be added, and exact links between questions that used to stand apart.

1. **Real or complex, and nothing else.** Take equal small systems whose states form a ball of any dimension from two upwards, with sharp readings in every direction, all turns, and turns that also work while the system is linked to another. Add three conditions on pairs:
   - Pair laws are reversible and can be run continuously, starting from doing nothing.
   - **Hidden pair numbers belong to the relation only:** what joint local readings can't show isn't changed by turning one system alone.
   - At least one pair law isn't made of local turns.

   With the usual assumptions about preparing, combining and describing pairs (row 18), the pair is then exactly a pair of **real** quantum bits (two numbers each) or a pair of **complex** quantum bits (three numbers each). Bell violation up to 2√2 follows in both.
2. **Readable energy selects the complex case.** Under the conditions of point 1: if every motion of a single system, other than rest, leaves some non-constant reading of it unchanged, only three numbers remain. That is the version found in nature.
3. **When two numbers are enough.** Suppose a system has one yes/no question, asked now or later under one unchanging law. Suppose its certain answers are the only certainties about the system and each fixes its state, and waiting never destroys the possibility of a certain answer. Then the system is a frozen bit or a disc turning at one constant speed. The number of its parameters isn't assumed directly, but the condition on certainties practically fixes it. An ordinary quantum bit that only waits doesn't meet that condition.
4. **Records.** If a round system leaves a faithful record in an arbitrary device, and undoing the record brings the alternative states back with strength V, a Bell violation follows. Its size is at least 2√(1+V²) for two numbers and 2√(1+V²/4) for three. The four premises are in row 4 of the table.
5. **Knowledge elsewhere has a price.** Take a system that stays round given any results elsewhere. If a third party, which neither influences the others nor is influenced by them, holds a record with correlation D to some sharp reading of it, its Bell value S with any partner obeys S² + 4D² ≤ 8. If the undoing restores the recorded states exactly, a record known elsewhere can be undone only up to V² + D² ≤ 1.
6. **Probabilities.** At one junction that mixes two adding fields without loss, for weakened beams as well as full ones, and with one click per run, probabilities must be squared lengths of additive amplitudes. Alternatives can then interfere only in pairs. In effect, lossless mixing and the square law are nearly the same demand.

**What stays open.** Nothing here explains why an inside observer should find these conditions. The heaviest are: systems that can be turned freely, one continuous reversible interaction that isn't local, and hidden pair numbers that belong to the relation only.

## 2. Main results and their standing

"Paper" means a written proof. Except for result 13, which the critic recognised as a known theorem, and one part of result 22, a critic re-derived each result from the bare statement before opening the author's proof. For most results that was one critic. Only result 8 is covered by Lean as a whole; elsewhere the row names the part that is.

| # | Result | Kind of result | Standing |
|---|---|---|---|
| 1 | Pair theorem by counting: two numbers per system + separate reversible turning + exactly one further pair number + one reversible non-local law (not an exchange or a mere reflection) ⇒ real quantum pair, Bell value 2√2 reached | Uniqueness, conditional | Paper; two independent proofs; one step by exact computation, repeated by three separate programs |
| 2 | Two systems of two numbers each, with separate turning but no further pair number, allow no reversible pair law except local ones and an exchange | Necessity | Paper, confirmed |
| 3 | Two numbers + one unchanging law in continuous time + lasting sharpness + two readings never both certain ⇒ round state space, reversible motion | Sufficiency | Paper, confirmed. Lasting sharpness comes close to assuming reversibility |
| 4 | Record theorem: arbitrary device; (a) the carrier is a round two-number system, also given any record made elsewhere, which excludes shared hidden noise; (b) joint local statistics fix the pair and carry no signal; (c) the record is faithful and leaves the two recorded states intact; (d) the undoing also works on a fresh, independent carrier beside the used device. Then 2√(1+V²) ≤ largest Bell value ≤ 2√2. With an error version. For three numbers this construction guarantees 2√(1+V²/4) (one critic) | Sufficiency | Paper; two critics proved it separately. The central algebra is in Lean, for a device space of any dimension. Tested exactly with a square device. The premises describe the two processes used, not a complete pair: full pairs of real quantum bits violate "local statistics fix the pair", and ordinary quantum bits violate "two numbers". **So results 1 and 4 can't simply be combined.** The three-number version fits result 18, where local statistics do fix the pair |
| 5 | Two round three-number systems, pair fixed by joint local statistics, faithful record, local turns allowed between recording and undoing: if undoing restores alternative states with strength V, the pair has a correlation of at least V/(2−V) in directions across the recorded one | Sufficiency | Paper, confirmed |
| 6 | These three can't all hold together, though any two can: Bell-local hidden states; a faithful record that can be undone and shows in local readings; an in-between reading sharp enough for the strength of that record | Incompatibility | Paper, confirmed; last step in Lean |
| 7 | If a faithful record of two alternatives can be undone, and the undoing also restores a third pure state that occurs in another mixture with the same statistics, the pair has states that aren't mixtures of separate ones | Necessity | Paper, confirmed and strengthened. Close to a known theorem |
| 8 | Two paths with independently variable sources, one junction whose total is lossless at every strength: no third-order interference | Sufficiency | Lean, for responses in any commutative ring |
| 9 | The same for limited beams, with one click per run: probability = square of an additive amplitude, without assuming continuity | Representation | Paper, confirmed |
| 10 | Given the square rule for one carrier and all lossless linear junctions, anonymous and conserved clicks of two carriers leave one free number v between −1 and 1. Any v other than 0 allows a Bell violation with sources, junctions and counters only | Complete list; necessity and sufficiency for this kind of experiment | Paper, confirmed |
| 11 | Adding fields seen by counters that react only to the total field, with independent clicks at separately fed places, are compatible with a local world, and so are exact grains. Both together aren't. Given the rest, this is equivalent to v = 1 in result 10 | Incompatibility | Paper, confirmed with changes |
| 12 | A **deterministic** law that keeps the uncertainty bound for all admissible states, all of them preparable, also jointly with untouched partners, is linear up to a shift and reversible | Necessity and sufficiency | Paper, confirmed; the critic gave a second, shorter proof of linearity. All models are Bell-local |
| 13 | Finite worlds with a time-independent law: an oscillation of frequency ω fades at a rate of at least ω tan(π/n) for n hidden states | Necessity | Known mathematics, applied here |
| 14 | In a **deterministic** world, silent Bell links use up hidden starting information, at least (S−2)/2 bits per round, if Bell values and signals are taken given all earlier outcomes and settings. The bound is empty if the start holds unlimited information | Necessity | Paper, confirmed after a correction |
| 15 | Two systems of two numbers each, one further pair number, an unchanging contact, possibly random, that correlates them, and every two local readings can always both still be certain ⇒ the contact is reversible | Sufficiency | Paper; statement confirmed, proof repaired by a critic and the repair checked by the coordinator. The sharpness condition is exact and in effect as strong as reversibility |
| 16 | Three systems whose pairs are real quantum bits form exactly three real quantum bits, if all pair laws are available on every pair, pair numbers combined with readings of the third suffice, and local laws act locally | Uniqueness, conditional | Paper and exact computation, confirmed. The exclusion of 63 of 64 sign choices is in Lean. That exactly 64 choices remain is on paper; that the pair laws generate all rotations is quoted |
| 17 | One yes/no question, asked now or later, under one unchanging law; lasting sharpness; each certain answer leaves one state (first certainty condition); if no answer is certain, nothing is excluded (second certainty condition) ⇒ frozen bit or disc turning at constant speed. With a compact connected group of reversible turns instead of waiting, finitely many (at least two) numbers, and the conditions read for all turned versions of the question: a ball | Sufficiency; uniqueness of the system | Paper; the critic gave a second, different proof. For each of the two certainty conditions there is a world that violates only that one. The second one carries most of the weight. It fixes the dimension and says "this system has no other question", which isn't a limit on observers |
| 18 | Classification of pairs (point 1 above). Further premises: products can be prepared, joint local readings exist, finitely many numbers fix the pair, pair states and pair laws form closed sets, the laws form a bounded group | Uniqueness, conditional | Paper; the critic refuted the first wording, supplied the missing continuity premise and re-proved it, dimension four included. The coordinator recounted the motions that pass the first of the proof's two conditions, for two, three and four numbers separately (7, 33 and 96), and tested the second condition on examples. Two short final inequalities are in Lean, for whole numbers: the one that fixes the three-number case and the one that switches off further pair numbers. The step that excludes four or more is on paper. Similar theorems are known from other premises (section 6, point 7) |
| 19 | For a ball with all turns and at least two numbers: every motion of a single system other than rest leaves a non-constant reading unchanged ⇔ odd number of parameters. With result 18 only the complex pair remains | Selection between two worlds | Paper, confirmed. That readable energy singles out complex quantum theory is known, from other premises (Barnum, Müller, Ududec) |
| 20 | Round system, also given remote results; mixtures that look alike stay alike for joint readings; undoing restores the recorded states exactly and the alternatives with strength V. If P and Q are the statistics, for the two values, of any reading elsewhere that neither influences the returned system nor is influenced by its return, then V ≤ Σ√(PQ), so V² + D² ≤ 1 with D = ½Σ\|P−Q\|. If noise is private to each place, a perfect copy that leaves at top speed at the moment of the contact can't be undone at the place of return under any local law, random or irreversible | Necessity | Paper, confirmed by a second derivation. The inequality is known in quantum theory |
| 21 | Round system, also given the joint result of readings on two others, no influence among the three; D = correlation between some sharp reading of the system and a record of the third party: S² + 4D² ≤ 8, reached in quantum theory for every D | Necessity | Paper, two independent proofs with the same idea. No earlier statement in this form is known to us; the quantum case follows from known work |
| 22 | Error version of the disc: if a two-number system under one unchanging law is known to turn and still shows contrast 1−e after m ≥ 1 half turns, its state space lies, in suitable coordinates, between concentric discs of radii (1−e)^(2/m) and 1 | Sufficiency | Paper, confirmed. That it turns at all follows from a further measured gap (author's proof, not checked by a critic). It needs observation much longer than the spacing of the readings: a world with perfect contrast up to a finite time never turns |

## 3. How the results fit together

- **Histories and probabilities.** Results 8 and 9 reduce both questions to one junction. They restate rather than explain the square law. Open: why fields add, and why a junction mixes without loss at every strength.
- **Bell limit.** The value 2√2 comes from one laboratory only: a round state space, or the square law, plus the absence of signals. **One extra premise is needed** and had been missed: given what arrives, Bob's click mustn't share hidden noise with Alice's result. A critic found an explicit world that meets every other premise and reaches 4.
- **Randomness.** That premise can be replaced by a weaker one, if the observer can also choose all the needed three-member ensembles at a distance: whatever links the two clicks can itself be recorded together with the click, and carries no signal. Then no recordable quantity can fix an informative click. Such remote choices are already a quantum-like resource, so this doesn't derive randomness from being inside. The proof is by one critic and hasn't been checked by another.
- **From one system to pairs.** Results 17, 18 and 19 form one chain: certainty conditions and lasting sharpness give the round system, the relation condition and one continuous interaction give the real or the complex pair, readable energy gives the complex one. The chain isn't closed. Result 17 with waiting alone gives the disc. For the ball, all turns must be available.
- **Interaction.** An undoable record needs pair states that aren't mixtures of separate ones. Alone it gives no Bell violation: four-state cells have it too. Undoing works for every value under these conditions: the block contains the device and everything the contact touches; it's sealed before the contact and evolves deterministically; the contact is one-to-one on finitely many states; a switch that doesn't refer to the block repeats it a preset number of times. Under the premises of result 20, whoever undoes a record perfectly keeps no trace of the value.

## 4. Decisive negative results

| Tempting idea | Why it fails |
|---|---|
| Hidden information plus real interaction gives Bell violation | Four-state cells have both and stay Bell-local |
| Hiding forces reversibility by itself | An irreversible AND law keeps the relation hidden. The agreement of two hidden relations must also be readable |
| Eight natural conditions (listed in `plan/TASK-D.md`) together suffice | Worlds with separable pair states satisfy all eight |
| Silence of the readings actually used gives 2√2 | Four beams reach 4. Enough is: the symmetrised product of the same two readings, measured at a further junction, is silent as well, and Bob's click shares no hidden noise with Alice |
| Conserved clicks for full beams suffice | An explicit law keeps the total at 1 and still has third-order interference 4/9 |
| Whole-number fields are as good as continuous ones | They allow third-order interference, and Bell values of 34/11 when each beam is scored by its own total. With one click per run every beam has the same total N₀, and for the readings tried the excess over 2√2 is at most 2/N₀ (author's proof, not checked by a critic) |
| Erasing the finer data explains the silence | If the erasure doesn't depend on Bob's setting and his detector noise is independent of what Alice chose, the Bell value stays at most 2 |
| Ordinary records are enough | Read-and-copy makes perfect records in a world without pair properties |
| Identical carriers must show exchange effects | Separate carriers (v = 0) meet all the counting rules |
| "Nobody elsewhere knows the value" is enough for undoing | Split key: outside holds a random key, inside the locked value. Each alone knows nothing, yet undoing from inside alone is impossible |
| A round state space gives all of quantum theory's limits | It allows **both** partners of a round system to violate Bell at once (2.165 each, with different settings in the two tests; one critic's exact example, recalculated by hand by the coordinator). Quantum theory forbids this for a quantum bit |
| A limit on records that quantum theory obeys for systems of every size can force two numbers | A system with four numbers and two frequencies obeys all four limits tried, and is itself quantum |
| Reversible laws needn't be continuous | "Store and recall" exchanges the visible pair with a hidden copy. It meets all other premises of result 18 and isn't quantum |
| "Two numbers per system, also after contacts" forces one further pair number | A world with private random labels satisfies it, has four, and stays Bell-local as long as read systems are replaced by fresh ones |
| A reversible, correlating contact gives Bell violation | With four further pair numbers, one such contact leaves the two systems alone at 2 or below. With a third system and a record on it, 2√2 is reached |

## 5. Which conditions are needed? (the fourth priority)

| Condition | Is it needed? | Can another condition replace it? | Was it shown to be enforced by being inside? |
|---|---|---|---|
| In-between sharp readings | Some are needed: without any, four-state cells pass the other premises and stay Bell-local. A full continuous family is what the proofs use; it isn't shown to be necessary for Bell violation | Yes: two numbers + waiting + lasting sharpness + two readings never both certain | No |
| A pair property beyond local states | Yes | It follows from a record whose undoing also restores a third state (result 7) | No |
| One reversible interaction | Yes for the pair theorem | Yes: lasting joint sharpness gives it (result 15). In the record theorem one undoing process is enough | No. A one-to-one law isn't enough |
| Exactly one further pair number | Yes for uniqueness: seven numbers allow the complex pair | Yes: result 18 replaces the count by the relation condition and continuity | No. It selects **real**, not the observed complex, quantum theory |
| No signalling | Yes for the bound: in the four-beam world only the product of the readings signals, and 4 is reached | – | No |
| No shared hidden noise | Yes for the bound | Weaker form: links are recordable and silent (section 3) | No |
| Pair laws that can be run continuously | Yes for result 18: without it, "store and recall" meets all the rest and isn't quantum | Not found | No |
| Hidden pair numbers belong to the relation only | Yes for result 18: the label world meets the rest | An equivalent wording (author's proof, no critic's verdict): a turn of one system that no joint local reading notices changes nothing. Insiders can refute it by experiment, but never fully confirm it | No |
| Lossless mixing at every strength | On the junction route yes: a law lossless only for full beams fails | Three-member remote choices also give the square law, by a known theorem | No |

**Hidden laws.** Results 1 to 7 and 15 to 22 don't assume that the hidden law is linear or reversible, or that there are finitely many hidden states. Results 8 to 11 assume adding fields or linear junctions, and result 13 finitely many hidden states. Results 1 to 3, 15, 16, 18, 19 and 22 assume that finitely many numbers fix the accessible states. Result 17 with waiting doesn't.

Exact quantum behaviour without end is impossible in a finite world with an unchanging law: lasting oscillations fade (result 13), and in a deterministic world silent links run out (result 14, under its conditions).

## 6. Gaps

1. **Enforcement.** For no premise in section 5 was a law found that makes it true for every inside observer.
2. **Real or complex.** Readable energy decides the question, but it's assumed. No reason was found why every motion must leave a reading unchanged.
3. **More than two systems.** Result 18 is about pairs. Result 16 covers three real quantum bits, with an extra locality premise. Whether pair laws alone rule out two simultaneous Bell violations hasn't been worked out here for three systems.
4. **Two numbers.** Why a small system should be fixed by so few numbers, also after records made elsewhere, is the point at which the quantum probability rule now enters the record theorem. Result 17 reduces this to two conditions on certainty. The second says that the system has no other question; that isn't a limit on what insiders can know.
5. **Exactness.** Lasting sharpness is demanded exactly and for all times. No observer can check that. Result 22 replaces this by a finite test for a single two-number system that is known to turn. For the contact there is only an author's bound, not checked by a critic, and only if the pair is already known to be a real quantum pair. No result covers the case that one more number has a small influence.
6. **Computer proofs.** Lean covers the pair rule, the central algebra of the record theorem and smaller steps. The pair theorems, the disc theorem and the Bell bounds are paper proofs.
7. **Novelty.** Only short literature searches were made (`LITERATURE.md`). Several results are close to known work:
   - Höhn and Wever derive quantum bits from rules on what an observer can find out. The real case also satisfies their basic rules, and an extra rule removes it. Results 17 to 19 have the same overall shape, with different conditions.
   - Barnum, Müller and Ududec use readable energy to single out complex quantum theory.
   - Masanes, Müller, Pérez-García and Augusiak derive the number three from continuous interaction, if local statistics fix the pair.

   The searches showed no earlier version of results 1, 4, 5, 11 and 21, nor of the relation condition in result 18. That isn't proof that there is none.

## 7. Errors found

`CORRECTIONS.md` has 59 entries. Several concern the coordinator's own work, among them a wrong hand check of result 14, a refuted step in the argument about waiting, a wrong example and premises dropped from the critics' sheets. The original reports stay unchanged.

A fresh reader who had taken no part then compared the first draft of this assessment with the evidence. The draft had dropped premises in at least seven results, and three sentences were false as a consequence. This version contains the corrections. Results 17 to 22 came later, and each was tested by one of the two critics. The same reader then read the extended version, and their changes were applied too. Both reports are in `final-reading/`.

## 8. Recommended next cycle

| Priority | Question | Why |
|---|---|---|
| 1 | Why should hidden pair numbers belong to the relation only? Look for a law of a world, or a limit on inside observers, that brings it about. Decide whether the two certainty conditions for systems **and** pairs imply it | It does the decisive work in result 18, and insiders can test it |
| 2 | Where does one continuous, reversible, non-local interaction come from? Which principle excludes split keys, so that "nobody elsewhere knows" implies "can be undone"? | Entanglement still enters the chain here, by assumption |
| 3 | Three and more systems under the relation condition. Does it exclude two simultaneous Bell violations? | The step from pairs to full quantum theory |
| 4 | Is a readable energy enforced? For example, can an inside observer switch on a motion without anything that records it? | It decides between real and complex |
| 5 | Lean proofs of results 17, 18, 21 and of the record theorem | They're short and carry the most weight |
| 6 | Error versions: a small additional number, contacts, and "adding fields + exact grains" | Without them no experiment can test the premises |

**Proposed order:** first the literature check, then questions 1 and 2 together, because both ask what a pair can hide from its parts.

A specialist literature check of results 1, 4, 5, 11, 17, 18 and 21 should come before any claim of novelty.

## 9. Evidence and resources

Everything is in this directory: tasks and expectations fixed before the work, unchanged reports, critics' own proofs and verdicts, corrections, programs. `replay/run_all.sh` reruns all Lean files and programs.

| Resource | Limit | Used |
|---|---|---|
| Time | 90 minutes, from 20:17 to 21:47 UTC | Research ended at 21:13 UTC; publication followed |
| Processor time | 600 seconds | about 265 seconds, including three complete reruns |
| Participants | 9, at most 5 at once | 9 in total (coordinator, five investigators, two critics, one final reader) |

The last complete rerun covered 81 Lean files and programs without an error. The coordinator isn't blind: they had read public topic lists and earlier exchanged results. Nothing from #2061, #2064 or #2067 was used.
