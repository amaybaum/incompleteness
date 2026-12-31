# Can the marker provide its next refill?

## Decision

**The original forward apparatus exhausts its stock.** Give it N of the [previously constructed refills](../round4/REPORT.md) and let it use them. Once the last has passed and the marker has been cleared, ordinary later messages cannot reload it. Even one supplied packet followed by a request for a second one gives a reproducible failure.

**A bounded variation can switch the same site off and on indefinitely.** Three extra sites in the memory plane suffice with a different timing code. The same two incoming paths drive it. No new inward pattern is prepared for each write. This is a reversible toggle with a local read. The sender must know whether a change is needed. The original output faces lose the answer. This variation therefore falls short of the full replacement test.

For #2116 and #1973 M2. Single-investigator derivation and computational checks, independent of concurrent Claude research. No Lean or external certification. The unmodified binary cubic rule is used throughout.

## The stock is consumed

The rule toggles the previous bit precisely when two, three or four of the six present neighbours are occupied. For any finite train of the round 4 operations, the solution separates into an idle marker, separated moving groups and the prepared incoming refills. This is the composition argument in [round 4](../round4/REPORT.md#constructing-a-reusable-write-operation). After any completed refill its two converging segments are gone. The aftermath consists only of the updated marker and outward groups. A later clear leaves no stationary inner activity.

After the last clear at T, from T+4 the two-slice state has just the outgoing groups and traffic on the two source planes. With k = x+y, the outgoing clearing group occupies levels t−T, t−T−1 and t−T−2 on its source, face and memory planes. Additional source traffic at k ≤ t−T−3 stays at Manhattan distance at least three from the group, including vertical separation. It cannot share a neighbour with the group. By itself that traffic stays in the two source planes because each other site sees at most one occupied neighbour. The two solutions therefore coexist exactly, even for arbitrary source patterns behind this bound. Earlier outgoing groups are farther ahead. This proves exhaustion for every finite stock in the protocol. It excludes regeneration in the gap as well as an unobserved recovery at the marker.

The proof allows ordinary onward traffic and keeps all the debris. A downstream reflector, an interception ahead of the gap or an extra persistent device in the inner layers falls outside its hypotheses. No general impossibility for arbitrary modifications follows.

**Direct control.** Start with each of the four write histories of round 3. Retain the refill for tick 56 only. Request one twice, with clears at 44 and 80 and positive probes at 68 and 104. For all four starts the raw replies at 69 and 105 are 1 then 0 on both faces. The marker is clear at 50, restored at 64 and 74, and clear at 86, 100 and 110. The second pair of carriers still passes. The missing resource is the refill.

## A four-site alternative

Keep the same M = (0,0,−1) and source planes z = 1 and −3. Label four memory sites by j = 0,1,2,3 at (0,j−2,−1). M is site 2. Use K = x+y+2, so these labels also give the longitudinal positions. A pair with nominal arrival u occupies the full lines K = t−u on both source planes. Arrival at M's longitudinal level is u+2. All pairs and all four-site data are specified on slices −1 and 0. No time step involves resetting a cell.

Store m at a designated even clock time by the following pair of occupied sets. This replaces the previous isolated marker code.

| m | Previous row | Current row | Raw M now |
|---|---|---|---|
| 0 | {3} | {0} | 0 |
| 1 | {1,3} | {0,2} | 1 |

In free motion the row stays closed. Every external site has at most one neighbour in it. A row site toggles its previous bit only if both adjacent row sites are on. For zero the occupied sets starting now alternate {0}, {3}. For one they cycle through {0,2}, {3}, {0,2}, {1,3}, {0}, {1,3}. Read the stored value at the specified times only. A zero still has an active physical support.

### The switching calculation

For a synchronized pair arriving at local time 0, let C(h) denote the segment x ≥ 0, y+2 ≥ 0, K = h, empty for h < 0. At local times 9 and 10 the complete inner state is the union of

- C(t−1) on each response face z = 0 and −2,
- C(t−2) on the memory plane,
- the **opposite** free row, phased to be in its designated state at tick 16.

Here is the short calculation. The digits in a column name the occupied row indices, excluding the outgoing segment once it no longer touches the row. A dash means empty.

| t | Starting 0 | Starting 1 |
|---|---|---|
| −1 | 3 | 13 |
| 0 | 0 | 02 |
| 1 | 3 | 3 |
| 2 | — | 2 |
| 3 | 13 | 13 |
| 4 | 02 | 0 |
| 5 | — | — |
| 6 | 02 | 0 |
| 7 | 13 | 3 |
| 8 | 0 | 0 |
| 9 | 13 | 3 |
| 10 | 02 | 0 |

For ticks 0 through 10 the full face sets are C(t−1). The off-row part in the memory plane is C(t−2) with the four row sites removed. These formulas and the table can be checked by the six-neighbour update, as in the replay. At ticks 9 and 10 the smallest K of the outgoing group is 7 and 8 respectively, versus at most 3 on the row. The pieces no longer share any neighbours. Before time zero the incoming pair has K < 0, so it cannot meet any occupied site across either face. The free cycles above and [outgoing propagation](../round3/REPORT.md#exact-evolution) complete the argument beyond the table. The new fronts continue away. The input lines also translate unchanged since a source-plane site receives zero or two within-plane neighbours and at most one extra from its face.

A pair shifted to an odd arrival crosses without stimulating the row. Every neighbour used in an update belongs to the same parity of x+y+z+t as the value being updated. The row and odd pair live in disjoint parities. Such pairs are separated from all other fronts of their parity. Even arrivals are used at the stated row phase. Distinct nominal arrivals in the protocol below differ by at least 15 ticks, so distinct travelling groups never share neighbours. The previous group's row is already free before another pair reaches it.

### Operating schedule

Begin at tick 12, a common multiple of the free periods. Each operation below uses times relative to its own start.

| Operation | Pair arrivals | Result |
|---|---|---|
| Toggle | 0, 16, 32 | At 48 three flips have exchanged the two codes |
| Hold | 1, 17, 33 | At 48 the free row has returned to its code |
| Query c = 0 | 0, 16 | M at 8 is zero. Two flips recover the code by 32, then 12 idle ticks |
| Query c = 1 | 12, 28 | M at 8 is m. Two flips recover the code by 44 |

The raw local answer at tick 8 is mc. The 1 setting is detected by the absence of an early pair, before its later pair arrives. The answer stays local. Both settings use two pairs. In particular, this is a timing test with a prepared clock. It supplies no downstream detector. Concatenate a 48-tick write and a 44-tick query, repeating as needed. At fixed operation boundaries all code phases agree. The four-site mechanism recovers without consuming additional inner segments. It still consumes timed incoming carriers and blank space for escaping waves.

## What has to change for a full rewrite

For a commanded new value v the toggle input must be m XOR v. A sender that knows only v cannot choose it. There is also an exact reason for this restriction in this code. Fix a common sequence of the allowed operations for the two old values. The same source lines and outgoing segments result in both histories. At the end of each operation only the internal code can differ. Mapping both old codes to the same complete code would then identify two distinct initial states under a reversible rule. Equivalently, compositions of hold and toggle only permute the two codes.

The old upper and lower readout sites both fire three ticks after an even arrival, independently of m. They convey the presence of a triggering pair. No answer about the old state is exported there. The earlier channel remains open for carriers but its earlier conditional output service is lost in the variation. A genuine target-only overwrite that resets all internal scratch space must put the old distinction somewhere outside. The next useful search is for a bounded mechanism with an outgoing signal that depends on the old bit and leaves the original read service usable. No new round has started.

## Reproduction

Run `python3 -I -B renew.py` here and compare with [renew.txt](renew.txt). The [program](renew.py) uses the earlier source definitions and sparse cubic update to check the local table, the escaped segments, the moving sources and the stock exhaustion control. The finite lines in the local calculation cover the complete possible deviation from free motion. The two-slice seed is within horizontal radius two and any deviation can spread at most one step per tick. Through tick 16 the checked radius 42−t includes that entire region and the line endpoints cannot affect it.

A second implementation packs a square in each of the five planes into an integer. The exterior in z stays zero since each site there sees at most one neighbour. The bitwise forcing function is checked against all 64 neighbour patterns. In coordinates x and j = y+2 the square has radius 204 with fixed zero edges. Through tick 196 the central square of radius 8 is causally independent of those edges. Finite source lines covering the same initial square suffice for this test.

All 32 combinations of initial code, two toggle-or-hold inputs and two independent messages pass. This covers 64 write operations, 64 answers at M and 64 recoveries. The test also checks the earlier face outputs and carrier crossings. All 32 finite boxes reverse exactly. The box reversal is a numerical check. Repetition on the infinite lattice follows from the separated trajectories. Unbounded use assumes an unbounded supply of incoming messages, with no additional inner refill stock.

The exploratory search used small configurations of the inner planes and tested whether a passing pair leaves a bounded row again. The result is the exhibited four-site example. No minimality or exhaustive exclusion of other arrangements is claimed.
