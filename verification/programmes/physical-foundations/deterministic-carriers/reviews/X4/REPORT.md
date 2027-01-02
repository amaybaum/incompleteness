# X4. Attack on line B1 (hidden influences with finite reach)
Research only; one AI opponent. Tags [Lean] [proof] [finite] [numerical] [reading] [memory]. `Join.lean` = my Lean file, `check.py` = own programs.

## 1. Verdict
**The core theorem stands.** I found no error in the Lean file, the quantum table or the numbers. It can be made stronger in four places. Three sentences need other words. One thing must be said in the answer itself: **OI's papers do not adopt the fixed lattice for Bell pairs, but long links that depend on the state (Main 3.3, option (a)). B1 and B5 both leave that class open.**

| Claim of B1 | Verdict |
|---|---|
| Bound 7 + 16η | **Stands** [Lean; all sign choices rechecked] |
| Quantum value 7.435 | **Stands.** Own exact programme: all 128 chances equal `numB`/3920 and `numC`/1960; sums 1, none negative; all questions are projectors |
| `must_signal` | **Stands, not empty.** A law of reach 1 on a line, B, C at ±3, questions at tick 5 or 12, gives both quantum tables exactly [finite]; it signals with 0.22 |
| "1/40 is close to the best possible" | **Can be sharper.** The least signal is exactly (7.4354−7)/16 = 0.02722: the bound is attained [numerical] |
| 6 % noise | **Stands**: 5.86 % = 1 − 7/7.4354. For less noise the least signal is again (sum − 7)/16 at the values tested |
| "less than one third of the hidden speed suffices" | **Right but weak.** Every ordinary speed below the hidden speed suffices, see §3 |
| Finite set of starts | **No real restriction**: proved for any probability law on starts [Lean `bound_measure`] |
| Stabiliser escape "ends with GHZ" | **Change words.** Exact copying ends there, silence does not, see §4 |
| "For OI's fixed lattice …" | **Change words**, see §5 |
| Toy laws | programs run as reported; not attacked further |

## 2. Definitions and hidden assumptions
- `run`, `reach`, `Outside`, `ReadsOnly` mean what the words say. `Near` is the total variation distance: the largest change of the chance of any event. So η > 1/40 means: one guess of the question, seen from the other three records, is right with chance > 51.25 %. About 4,300 runs suffice for 5 % error each way; they can be done side by side.
- **Choices in B1 are blind overwriting from outside.** A waiting lab also writes. This is a gap, now closed: §6.
- **A delay order cannot change the past** in B1: same starts for all timings. This is assumed. §6 replaces it by a condition on the source of the order.
- **Missing assumption: records stay as made until they are compared.** B's record is read before C's influence can arrive. A law that rewrites B's record later escapes. Add to the list.
- A and D need *not* be out of each other's reach. B, C, D (or A, B, C) must bring records together. The theorem does not say whether A's or D's question is visible, or for which y, z.
- **The full quantum table is not needed.** It is enough that the sum exceeds 7 in runs where B or C waits. These runs need no exact timing. So an ordinary four-carrier experiment with sum > 7 already says: every law of finite reach, under the hypotheses, signals by at least (sum − 7)/16 when B and C hurry. "Signals exist but are tiny" is therefore no way out unless the law misses this table by about 6 % also when nobody hurries.

## 3. Is the signal faster than ordinary matter?
On a line, hidden speed v, ordinary speed u: A at 0 asks at time 0; D at 1 asks at 1/v; B and C close together at place β (1/2 ≤ β < 1) ask at (2−β)/v.
- A's question is read off at D's place before ordinary matter could bring it iff (2−β)/v + (1−β)/u < 1/u, that is **u/v < β/(2−β)**. D's question at A's place: u < v.
- β = 1/2 gives B1's one third; β → 1 gives every u < v [proof; checked exactly]. The distance between B and C must exceed v × (timing error).

## 4. The best escape
**Quantum inside the reach, local when synchronous.** Not empty: my line automaton is one, with tables written into the start, so it is a simulation, not an explanation. With a hidden speed above the tested limits it agrees with every experiment done so far, as far as I know [memory]. For the four-lab table it signals.

| Family, quantum whenever connected | Finite reach and silent? |
|---|---|
| Any two labs, any state, any questions | **Yes** [proof]: when unconnected answer independently with the right single chances. But S ≤ 2 when synchronous |
| All tables where the quantum answers of the unconnected labs, given those of the others, are local | **Yes**, even an exact copy [proof] |
| Pauli questions on stabiliser states, one pair out of reach | **Yes**, exact copy [proof; 60 of 60] |
| GHZ, Pauli questions, three labs out of reach | **Yes, silent, but no copy** [proof]: shared coin for Z, separate coins for X and Y keep all pair tables. Mermin's sum is then ≤ 2 instead of 4 |
| Three labs, two two-valued questions each | Yes [reading, not checked] |
| Three labs, larger | No, but only by 0.0003 [reading] |
| B1's four-lab table, and all tables with sum > 7 | **No** [Lean] |
| General states of four or more labs | open |

So a silent law of finite reach may agree with quantum theory in all two-lab experiments except synchronous ones. It cannot agree with all quantum tables, even only where the labs are connected.

## 5. Two labs and OI's lattice
What Main 3.3 says: reach of the *reference* nearest-neighbour lattice 1/‖n‖₁ spacings per update; long-wave speed 1/√3 in every direction; which one is the physical c "is not derived here"; measurement independence is a posit; S ≤ 2 for wings outside the lattice cone. √3 is the ratio along the axes; over directions it runs from 1 to √3, mean 1.17.
- With c = wave speed, wings are surely out of reach if distance > √3·c·(time from one setting to the other record). Motion of the laboratory hardly matters here (√3 becomes 1.730 at 370 km/s).
- **Published tests [memory, to be looked up]:** tests free of the usual loopholes have distance/(c × time) only slightly above 1, so by themselves they do *not* pass √3 for every direction of the lattice (at 1.02 only 8 % of directions). Tests with much better timing (400 m; 18 km; limits near 10⁴ c) assume fair sampling, or did not choose settings freshly in flight. I know of no single test with every run counted, fresh settings and a ratio above √3.

**Wording:** "Suppose the carriers obey one nearest-neighbour law at every state, light is its long wave, settings are independent of the hidden start, and every run is counted. Then S ≤ 2 whenever the wings are farther apart than √3 c times the time from a setting to the far record. Quantum theory predicts S up to 2√2 there. Experiments with such timing report violations, but with extra sampling or setting assumptions. So this class is strongly disfavoured, not excluded without assumptions. This does not concern the state-dependent links of Main 3.3."

## 6. B1 and B5 joined [Lean]
**`inside_is_outside`.** Finite world, independent cells in the start. Each lab ℓ makes its instruction inside, from its own source U_ℓ and cells in no source. *Given all cells outside U_ℓ, each value of the instruction has a fixed chance* (X1's corrected condition; merely using a fresh source is not enough). Then the averages over the runs with recorded instructions β are exactly those of one common start on which β is imposed from outside. It holds for any number of labs and instructions, records with any pasts, and any law.

**`closed_must_signal`.** In such a world let the pasts of A's and D's records miss the sources of B and C, B's record miss C's source, C's record miss B's (`blind_of_past`: this follows from reach for any local law). "Ask early" and "wait" are also made inside. If A, D, B show the quantum table in the runs where C waited, and A, D, C where B waited, then in the runs where nobody waited the frequencies of the other three records differ by more than 1/40 between two questions of A, or of D. `closed_sum` says the same without the quantum table: sum ≤ 7 + 16η.

Nothing is written from outside any more. Limits: finite world in Lean; an infinite one reduces to the finite union of the pasts [proof]. Not included: B5's relative error ε, X1's factor for usable runs, starts that are not independent. No fixed-chance device has been shown for a concrete mixing law (X1's gap).

## 7. State-dependent long links (option (a))
- **Open in both theorems.** B1 needs `Outside`, B5 needs fixed reading sets.
- **What a silent law with this table must contain** [Lean `silent_needs_influence`, any law]: in runs of positive chance, some record notices an instruction of B or C that a finite reach would hide from it. This holds at every distance and however exactly B and C are timed. So silent links must carry influence *without any speed limit*.
- **Links grown at finite speed: not reached by B1 for that reason alone.** The links are laid while the carriers travel; there is time. What counts is how fast an *existing* link carries.
  - Influence runs along the link a bounded number of cells per tick: this is a fixed neighbourhood. **Excluded.**
  - The two ends read each other in one tick, whatever their distance: **open**. The growth speed is irrelevant.
  - Links do not pass news on, and a new direct link must first grow from a contact: **excluded** [proof]. Make B's and C's carriers in two separate pairs. Let their partners meet in the middle; an operation there gives the four-lab state with chance ≥ 1/4, with a heralding record. B and C can ask before the new link arrives. So a surviving law must pass influence through chains of old links at contacts, also without delay.
- A linear update has no state-dependent links at all (Main 3.3).

## 8. Wording ready to paste
> **Theorem (finite reach).** Four labs, one local law, choices made inside from sources with fixed chances given all other cells, every run counted, records unchanged until compared. If the four-lab sum exceeds 7 whenever B or C waits, then, when both hurry and are out of each other's reach, the question of A or of D is visible in the records of the other three labs, with an advantage of at least (sum − 7)/16; for the quantum table 0.0272. For suitable places this is faster than any ordinary matter slower than the hidden influence.
> **Scope.** Every law whose influence has a speed limit, however high. Not covered: long links that depend on the state and act without delay, the option adopted in Main 3.3; settings tied to the start; laws that miss this table by about 6 % also without hurry.
> **Silent although of finite reach:** all two-lab tables and Pauli tables of one stabiliser pair. They pay with S ≤ 2 in synchronous tests.

Replace "hidden influence cannot hide behind 'very fast'" by the wording of §5. Keep B1's remark that the core idea is published.
**Files:** `Join.lean` (no sorry; axioms propext, Classical.choice, Quot.sound), `Table.lean`, `lean_table.txt`, `lean.sh` (`base` first), `check.py` (2 s).
