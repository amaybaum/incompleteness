# Formation and repair on a cubic lattice

**Working comparison under #1062.** [Verification guide](../README.md) · [Check notes](#reproduction-notes). Numbered sections follow the original note. General implications await independent review.

## 1. Can a lattice grow its own recorders?

**Yes, in an explicitly constructed class of worlds.** One local rule turns random data into a permanent arrangement of recording sites. Every recorder repeatedly captures fresh information and uses its last answer to change the next outgoing signal.

Adding local majority votes makes the entire process robust to specified recurring faults. The location, onset, data and timing of the recorders emerge from the starting conditions. The ability to record and the method of correcting errors are built into the rule.

### Three levels of the construction

| Model | Bits per site | Reach per tick | Guarantee |
| --- | --- | --- | --- |
| Formation only | 3 | 1 step | Fresh records and feedback |
| Direct voting | 21 | 3 steps | 3 bad sites per seven-site group |
| Relayed voting | 150 | 2 steps | 1 bad site per local voting group |

All three are homogeneous, deterministic laws on the infinite cubic lattice. Each is invariant under translations, reflections and permutations of the axes. Directional slots transform with the lattice. There is no preferred direction of travel. A step means one edge of the cubic lattice.

### A sharp limit on strong protection

For synchronous, finite-alphabet rules that must exactly correct one arbitrary site error everywhere in a single update after a fixed startup period, **reach two is the smallest possible reach** compatible with indefinite fresh information at a fixed receiver. The relayed example proves sufficiency. At reach one, a geometric obstruction confines the effect of any initial site to a finite box.

This does not exclude ordinary nearest-neighbour observers. They might tolerate occasional errors, protect a restricted set of records, allow several ticks for repair or move through the environment.

### What the result means for OI

The observer is a minimal physical recorder with a causal use for a past distinction. I use structural memory and a restricted display in the spirit of [OI 3.2.3, Main §§1.2–1.3](https://github.com/amaybaum/incompleteness/blob/3.2.3/papers/Main.md#L36-L80). Neither observer manufacture from general matter nor quantitative slow relaxation is assumed to follow from this test. The examples are candidate laws, separate from the published microscopic proposal.

Independent working analysis. Earlier chat summaries were known. Neither ongoing team was consulted. No claim of novelty, outside review or proof-assistant verification is made.

## 2. How a recording site forms

At every site store a field bit x and a two-bit register q. Its four possible states are dormant D, ready R, recorded zero and recorded one. Start with independent fair field bits. The registers may all start dormant. A second test starts with all three bits independently fair.

```text
next x = x  ⊕  parity of the six neighbouring field bits  ⊕  [q is recorded one]
```

Here ⊕ is addition modulo two. A register is active whenever it is not dormant. All sites apply the following rules simultaneously, using the old configuration.

| Condition, in priority order | Next register |
| --- | --- |
| Any active neighbour | Dormant |
| Dormant, x = 1, all six neighbouring field bits zero | Ready |
| Any other dormant site | Dormant |
| Ready | Recorded x |
| Recorded zero or recorded one | Ready |

Two neighbouring active sites cannot survive together. A new site needs all neighbours dormant and a locally isolated 1. After one tick active sites are separated. From then on none can die because no adjacent site can activate. This also removes initial conflicts when all registers are random.

### Formation from a completely dormant start

[slices.txt](slices.txt) records the same plane at ticks 1, 16 and 512 in three consecutive groups of 48 lines. In each group 2 denotes a recorder, 1 a neighbour of a recorder, and 0 an uncovered site. Neighbours above and below the plane count. See travel.py for reconstruction.

Across the volume, 839 recorders formed by tick 1 and 33,591 by tick 512. At the latter time 110,295 of 110,592 sites were active or adjacent to an active site. The next proof concerns the infinite lattice.

## 3. Why the supply of information lasts

The initial site words are independent across sites, with a fair field bit. A register may initially be correlated with the field at its own site. The entire later evolution is deterministic.

### An advancing source of fresh randomness

For a reading at the origin at tick t, the initial site (t, 0, 0) lies at the edge of its causal region. Only the straight route reaches the origin in time. At each step a neighbour enters the field update by XOR. A register that the site affects cannot pass that effect to another site’s field in one step. Thus the initial field bit at the far site enters exactly once.

Condition on all other initial sites. That bit is fair and no earlier local reading contains it. Hence successive field bits are independent and fair at a fixed site, even given its earlier registers. Likewise the six neighbours at time t each have a distinct private source at distance t + 1 on their own axis. Their field bits are independent fair bits given the earlier seven-site history and the centre’s current field bit.

### Every location eventually has a recorder within one step

Call a location covered if it or a neighbour is active. From tick 1 coverage persists. On a path that has remained uncovered, the centre register is dormant. With current field zero the next field is fair. With field one it is also fair, but the all-zero neighbour word creates a recorder and removes one of 64 ways to reach field one.

```text
Upper transition matrix on uncovered paths    M = [ 32  32  /  32  31 ] ÷ 64
```

Rows and columns are field values 0, 1. This is an upper bound since neighbouring births can also cover the site. Use the earlier star history and current centre bit, dropping the requirement of still being uncovered at the current tick when counting possible neighbour words. This avoids conditioning the six fresh bits on current neighbouring register values.

The vector (130, 128) satisfies u = 1 + Mu. Within two ticks at least 1/128 of the bound is removed in either row. Summing the resulting tail gives mean time to coverage at most 129 ticks from all dormant, or at most 131 from arbitrary independent site words using tick 1 as the start. Every lattice site is eventually covered almost surely by countability. There is no common deadline on the infinite lattice.

In the limiting arrangement, active sites are isolated and every site is covered. For translation-invariant starts the probability of activity is at least 1/7 by the union bound, and at most 1/2 since two adjacent sites cannot both be active.

### What the recorder learns

An isolated birth makes the first ready field equal to one. Later captures, every two ticks, are fair and independent of the earlier local history. Conditioning on the local time of birth is valid because each later source lies outside that history. The next update sends the stored value back into the field. Changing just that value flips the next field, which then changes each neighbour’s field one tick later.

## 4. Seven sites share a record

Put each word at its centre and its six neighbours. Every physical site then holds seven words for overlapping groups, or 21 bits. All sites are equivalent.

### One time-independent update

Read each logical word by separate majority votes on its three bits. Apply the three-bit law on section 2 to the resulting neighbourhood. Each site writes the resulting words for its seven groups. The farthest required input is three lattice edges away. This is a single finite-range rule, including its first use.

With all 21 microscopic bits independent and fair, the starting votes for different groups and components use disjoint slots. Hence they yield independent fair bits. Even with no preparation, all seven copies of each group agree after one tick. Before that tick, the chance of seven copies already agreeing on a whole word is only 1 in 262,144.

### An exact guarantee against recurring faults

```text
If at most 3 of 7 sites are corrupted, at least 4 authentic copies remain.
```

Start fault injection after the first clean tick. Replace the full contents of any physical sites, subject to at most three replacements in each seven-site star per tick. Positions and values may depend on the past. Votes recover the entire clean state, and the next update restores every raw word. This gives an induction for arbitrary durations. If every single change is suppressed this way, a signal must travel collectively.

For a concrete extensive fault pattern, give each site the colour x + 2y + 3z modulo seven using its spatial coordinates. Every seven-site group contains every colour once. Up to three colour classes can be changed at each tick, with a different choice at each date.

**Transport test.** Flip all seven copies of one field bit. By the straight-path argument its effect reaches every axial front at every distance, even under the allowed later faults. A paired test found all 78 predicted differences on six axes through 13 ticks. This is causal transmission under matched backgrounds. An independent unknown bit in the XOR can mask a chosen message.

### Ways to break the guarantee

**Four coordinated errors.** Changing the field bit of four copies in one group flips its majority. On an otherwise blank field the false bit reaches the neighbouring field updates.

**Independent noise.** If each copy of one bit flips independently with probability p, the chance of a wrong vote is the binomial tail from four to seven. At p = 1% it is about 3.42 × 10⁻⁷ per vote. For fixed positive p and independent trials, an error eventually occurs almost surely. This does not determine the subsequent recovery time.

**Startup.** When the initial margin is one, changing a single copy can decide the first vote.

## 5. Why one step is too short

**Strict test.** Let F be a synchronous rule on a finite-alphabet cubic lattice. After a fixed finite startup, for every reachable clean configuration z and every one-site replacement z′, require F(z′) = F(z) on the entire lattice. At reach one the update reads at most the centre and its six axial neighbours. No spatial symmetry or linearity is needed for the proof.

### A difference cannot grow beyond a finite box

Take two starts differing at only one site. After T startup ticks their differences are inside the box of coordinate radius T around that site. A site outside the box has at most one neighbour inside. Its two input neighbourhoods differ in at most one site. Correcting that site on one clean background therefore makes both outputs equal. Induction keeps every later difference in the same box.

At any finite deadline only finitely many initial variables can matter. Change those outside the box of radius T around the receiver one by one. None affects the receiver. Thus its complete unlimited history depends on a fixed finite set of initial symbols. Its entropy rate is zero. The same reasoning applies to any fixed finite receiver. A full-support independent start suffices for this argument since a failing finite test has positive probability.

### An exhaustive simpler search

I checked all 16,384 binary rules that depend only on the central bit and the number of live neighbours. These have fourteen independent table entries. After just one startup tick, only the two constant rules correct every isolated error in one tick.

Twenty explicit patches of 25 initial bits suffice to refute all 16,382 other rules. A second implementation reconstructs the seven intermediate bits from coordinates and tries each literal flip. The finite search adds an early-time classification to the general information-rate argument.

### Two misleading signs of success

**Long-lived order.** Majority of the centre and its six neighbours holds a solid 2 × 2 × 2 cube of ones in zeros indefinitely. Removing one corner makes four corners missing on the next tick. Perfect persistence of a pattern can conceal a lack of repair.

**Unlimited novelty.** Exclusive OR of the six neighbouring bits brings in a new independent fair bit every tick by the straight-path proof. A single altered input also flips the next answer. Freshness alone provides no protection.

The theorem leaves delayed repair, approximate decoding, protection only inside particular structures and nonlocal or growing observers open. Reach is measured in the original cubic graph, with a fixed tick.

## 6. How to work within two lattice steps

This implementation reduces reach at the expense of more bits and a slower cycle. All bundles update simultaneously from the preceding tick. The 150-bit cost is an upper bound.

### Storage around each logical centre i

| Bundle | Copies and content | Bits per site |
| --- | --- | --- |
| C, current | 7 copies of the three-bit word, on the star | 21 |
| H, local relay | 7 copies of a three-bit word, on the star | 21 |
| Corner relays | 12 perpendicular pairs × 3 sites × 3 bits | 108 |

For perpendicular directions d, e, store relay copies at i, i+d and i+e. They give the two field values indexed by direction and a flag that both neighbours are dormant. Cubic symmetries just reindex these slots.

### The update

**1. From C to H.** Each H copy takes a bitwise majority of the seven current copies for i. The star has diameter two.

**2. From C to the corner relays.** Read the word for i+d by voting on its copies at i, i+d and i+d+e. Read the word for i+e in the same way with d and e exchanged. Each of the three relay positions sees all required inputs within distance two. Write the two field bits and the joint dormancy flag.

**3. From H and the relays to C.** Vote on H and on each three-copy relay. Each direction appears in four pairs. Take the majority of these four field estimates, choosing zero on ties, and require all twelve dormancy flags for a clear neighbourhood. Apply section 2 using H for the local word. All sources used for this last step lie in the centre’s star.

### Why this works from random bits

All copies agree within each bundle after one tick. With independent fair microscopic bits initially, the first C words use disjoint H and relay inputs across centres. Their field bits are fair since each includes an independent H field vote by XOR. The registers can correlate with their own fields. section 3 allows this.

```text
C(t + 2) = G(C(t))    for t ≥ 1, where G is the three-bit law.
```

The odd ticks alone give the formation theorem. The even ticks form a separate sequence. One damaged physical site per star per tick is corrected after startup, including before each three-copy vote. Changing two copies of a corner flag can instead veto a birth. Later captures in the odd sequence are four physical ticks apart.

## 7. Which parts emerged on their own?

| Emerges from initial data | Specified in the microscopic rule |
| --- | --- |
| Recorder positions and birth times | The local condition that creates a recorder |
| Removal of initial conflicts | Suppression of adjacent active sites |
| Fresh bits after formation | The field update and register feedback |
| Agreement of initially unorganized copies | Vote sizes, routing, and stored bit layout |

### Observation and memory

A finite region containing one formed register receives information from hidden degrees of freedom. A ready site stores a field value for one update, uses it, then becomes ready again. Its phase is preserved locally. There is sufficient surrounding information for continuing novelty on the infinite lattice. This constitutes a small reusable recorder. It does not model deliberation, arbitrary apparatus manufacture or a metabolic cycle.

As a history test, display only whether the register holds a recorded one. Sample the established alternating regime with equally likely hidden phase. After display 10 the probability of 1 next is 1/2. After 00 it is 1/4, since only half of those histories end in the ready phase. The same visible present permits different predictions. Access to the full register changes this test.

### What was checked

Exact local comparisons covered 2,097,152 neighbourhoods. Counting the 25-site initial patches from a dormant start gives probability 63/8192 of a centre birth specifically on tick 2. The executable checks also compare both physical maps against the three-bit recurrence, test the symmetry of the wiring and exercise the fault limits and attacks.

On periodic 14 × 14 × 14 grids the two implementations each reproduced 131,712 site updates against the reference recurrence under changing damaged sets. The tested sites were overwritten with seeded random words. The proof for arbitrary substitutions uses the vote margins. Simulations on periodic grids cannot establish indefinite novelty.

A separate fully random register run on the 48³ grid had 21 active sites after the first conflict removal and 33,681 by tick 512. Neither finite run estimates a universal equilibrium density. Infinite-lattice arguments are written proofs. All checks are supplied for independent replay.

### The next discriminating experiment

Search for a one-symbol rule chosen without explicit recording states, replica slots or assigned routing. Permit several ticks for local repair. Before the search, specify how to detect a newly formed carrier, whether a localized record controls a later event and what happens when a fault hits the record itself. Compare against frozen patterns, simple parity transport and unrepaired periodic cycles.

## Reproduction notes

- verify.py compares literal and array updates on all 8^7 inputs, tests
  vote margins and the unnormalized survival bound. The calculation of
  initial coverage and a second-tick birth sums over 2^25 initial words by
  grouping the 64 outer axial assignments for each other assignment.
  It also prints statistics for two seeded periodic runs.
- physical.py tests geometry, votes, corruption and overload for the
  21-bit and 150-bit rules on periodic cubes. A packet with centre i
  and offset d physically belongs to i+d. damage() applies the same
  physical mask to every overlapping slot with the appropriate shift.
  For the 150-bit law every output C, H and corner bundle is unanimous
  after one clean update. The relay uses two independent time subsequences
  in the sense of separate evolution, not an assumption of statistical
  independence. Only the odd subsequence is needed for the proof.
- scalar.py searches all 2^14 rules by deterministic initial patches.
  s.txt contains the 20 witness patches. They were also checked with a
  second algorithm using literal coordinate lists and single-site flips.
  This is an exhaustive law test. It does not enumerate all 2^25 patches.
- controls.py checks the random-phase history table, majority trap
  and single-vote binomial tails. A guessed 1/6 after 00 failed in
  development. Exact enumeration gives 1/4, as reported in the note.
- travel.py compares one whole-word field change with a matched control,
  repeatedly overwriting 3/7 of physical sites in each trajectory. It
  checks the 78 causal-front predictions and signals outside the cone.
  It regenerates the illustrated cross-sections in slices.txt.
