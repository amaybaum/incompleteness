# Reusing a bit after the first receiver clears

**Adding one oscillator suffices.** In the [open eight-level receiver](../search/renewal.md), bit $i$ is read at $1628i+660$. The complete primary region is restored by $1628i+1628$. At $1628i+1780$ the same bit occupies a second local memory. At all times every cell outside the five-layer strip $436\le w\le440$ has exactly its original trajectory. No new train or timed intervention is required.

The new station is prepared on the same stripe, an open axis with transverse period four. On a $4\times4$ transverse torus the added oscillator occupies four scalar cells on the starting slice. This is a physical write and automatic clearance of a local record. The nominal read time, spatial registration and interpretation are supplied. The result neither extracts information from the first reader's restored state alone nor guarantees access for arbitrary observers.

## One oscillator as a physical memory

Use the earlier signed axial reduction, with $r(t)$ periodic $(1,0,-1,0)$ and $f$ equal to $(1,0,-2,0,2,0,-1)$ on $0,\ldots,6$ and zero elsewhere.

$$
d_{t+1}(w)=\lfloor(1+d_t(w-1)+d_t(w+1))/3\rfloor-d_{t-1}(w),\qquad
P_C(w,t)=-(-1)^t f(3w-t+C-2).
$$

At $(x,y)=(0,0)$ the raw cell is $3+d$. Across the torus the displacement is multiplied by $(-1)^y[(x+y)\bmod4=0]$. The full six-neighbour rule gives the displayed reduction because transverse contributions cancel. Put $T=1628$. Initially at $t=-1,0$, use

$$
d_t(w)= r(t)[|w|=72]+P_0(w,t)+
\sum_{i\ge0}\left(P_{iT+L_i}(w,t)+P_{iT+310}(-w,t)\right)+r(t)[w=436],
$$

where $L_i=310$ means one and $514$ means zero. The **last term only** is new. Each site sees finitely many terms. The data bits may be arbitrary.

### 1. The scattering identity

We tested phases for reflection, passage without recording, and passage with a displacement. The useful case shifts the oscillator back four layers and leaves the pulse completely unchanged after contact. In local coordinates put a rightward pulse $P_2(z,t)$ through $r(t)[z=0]$. The exact difference from the pulse is as follows. Unlisted cells in each exceptional row have zero difference.

| Local time | Difference |
|---|---|
| $t\le-12$ | $r(t)[z=0]$ |
| $-11$ | $+1$ at $-1$ |
| $-10$ | $+1$ at $-2$, $-1$ at 0 |
| $-9$ | $+1$ at $-3$, $-1$ at $-1$ |
| $-8$ | $+1$ at $-4$, $-1$ at $-2$ |
| $-7$ | $-1$ at $-3$ |
| $t\ge-6$ | $r(t)[z=-4]$ |

Direct substitution checks the table. Away from the contact the isolated profiles have disjoint stencils. The pulse recurrence reduces to checking indices $-3$ through 9. Displacements have magnitude at most three. For a clock at $Z$ and a pulse of lag $C$, use local time $t-(C+3Z-2)$ and coordinate $w-Z$ whenever $C+3Z-2$ is a multiple of four. Reflection gives passage of a left-going pulse of lag $D$ with center time $D-3Z-2$ and a shift of $+4$. This table is a difference between actual trajectories. No extra evolution rule is used.

### 2. Timing and isolation

In the [unloaded stream](../search/renewal.md#why-the-rounds-compose), the right output of round $i$ has lag $iT+L_i+52$ before its first crossing. It crosses balance $i+1$ and advances by four. The incoming balance is unchanged. Its next crossing is with balance $i+2$. For a station at $Z=440$ the local time origins are therefore

| Passage | Local time origin | Oscillator movement |
|---|---|---|
| Initial balance 1 | 628 | $436\to440$ |
| Output $i$ | $iT+1676$ or $iT+1880$ | $440\to436$ |
| Balance $i+2$ | $iT+2256$ | $436\to440$ |

The preceding and following output-balance crossing centers lie at 229 or 263, then 501 or 535. Their interaction regions extend at most 18 layers and 30 ticks about those centers. The first full primary interaction is within 300 layers and the subsequent core within 80 once outputs separate. Thus the station sees only isolated pulses. The same holds for all $Z$ in $432,440,448,456,464,472$, each started at $Z-4$. Output centers shift by $3(Z-440)$ and balance centers by its negative. Even at the closest timing the separation between successive station encounters exceeds 180 ticks. Each correction stays within $[Z-4,Z]$, so no update stencil meets two corrections. This proves by substitution that **six copies coexist**. At tick $iT+1780$ all six have raw 4 at $Z-4$ for one, 3 for zero. At $iT+1211, iT+1212$ and the same pair one period later the entire station region $424\le w\le476$ contains only the same clocks at the upper positions, ready for reuse.

For $Z=440$, throughout $iT+1740$ to $iT+1820$ the record is an oscillator at 436 or 440 after the data pulse has left the strip. Two successive samples in this window can identify the occupied site without knowing the clock phase. The balancing pulse erases this local difference later. For a **finite unpadded train**, the last output has no next crossing or advance, and the missing incoming balance leaves the clock at $Z-4$ before the last write. Its time origin shifts by $4-12=-8$ and the last read uses $Z-8$. This requires knowing the end. No return to readiness after stopping the supply is asserted.

### 3. The write has a causal consequence

At $iT+1664$ the old value at 439 from the preceding tick is zero. At 438 the arriving signal is the bit, and at 440 the clock is one. The update at 439 gives the AND of the two displacements by rounding. Neither the clock nor the data alone produces the positive response. The raw three-dimensional replay changes one input cell at a time from 4 to 3 for bit one. Either change switches the next neighbour from raw 4 to 3. Without the added clock there is no such response and the later stored distinction is absent at the test time.

A failure control moves the initial oscillator from 436 to 438. On the alternating input starting with one it preserves the first primary sample and the first complete reset, yet changes the second primary sample from raw 3 to 4. An isolated successful reset would miss this failure.

## No fixed upper bound on the number of stations

More stations can read the same bits at increasing delays. The following extension concerns the infinite train. Use only the central station in each selected gap. Let $m\ge1$ be the number of outgoing crossings already completed. Set

$$
Z_m=168+272m,\qquad 812m+1432=1616K_m+R_m,\quad 0\le R_m<1616 .
$$

Use any finite set of indices with $64\le R_m\le1552$, starting each oscillator at $Z_m-4K_m$. There are arbitrarily many since $m=1+404h$ gives $R_m=628$ for all nonnegative integers $h$.

1. Before the first output, balances $j=m+1-k$ for $k=K_m,\ldots,1$ pass the station at local origins $812m+1432-1616k$. This follows by inserting the current position $Z_m-4k$. We have $1\le K_m\le m$. The remainder test puts the first contact safely after initialization and the preceding pulse safely past. Each passage advances the oscillator four layers.
2. During this approach no outgoing pulse can reach the oscillator. Up to tick $812m-184+30$ at most $m$ crossings can have occurred on each output, using crossing times $iT+812h+1149$ or $iT+812h+1251$ for the crossing indexed from $h=0$. The rightmost free packet site lies at most at $(t+4m-354)/3$. Allow another 40 layers during a crossing for its finite stencil and window. At the end of the interval from passage $k$ to $k-1$ for $k\ge2$, even adding 30 ticks, this upper bound stays more than 200 layers below $Z_m-4k$ by substitution. Before the very first passage use its own center plus 30 in this estimate. The primary core stays well inside the first station.
3. At the upper position, the previous crossing lies at $272m-43$ or $272m-9$ and the next at $272m+229$ or $272m+263$. Between them the output lag is $iT+L_i+52-4m$. The write center is $iT+812m+L_i+554$ and the restoring balance center is $iT+812m+1444$. These give exactly the earlier sequence shifted in time. Read at $iT+812m+968$ on $Z_m-4$. The next two-slice reference is one period after the pair ending at $iT+812m+400$.
4. During the preliminary approach, the number of advances remaining at time $t\ge0$ is the nonnegative part of $\lfloor(812m+1432-t)/1616\rfloor$, up to the contact convention within a single shift. For adjacent indices this expression changes by at most one. After arrival at the upper position the displacement is at most four layers. Since the upper positions grow by 272 per index, even including the short exceptional corrections two station stencils cannot overlap. Thus all the individual solutions patch together. The property does not require a uniform bound on the initial positioning or travel of distant clocks.

## Checks

The [replay](export.py) tests the scattering identity, two six-bit alternating prefixes with and without eight simultaneous stations, the wrong-phase control and all four unpadded two-bit words. It checks all displacements and the zero edges in a finite axial box. On both alternating words every tested point outside the eight possible correction strips matches the unloaded run through tick 6092. The first six clocks give simultaneous copies. Stations $m=2,3$ read later. A direct six-neighbour run on $4\times4\times1920$ cells tests both bit values on two stripes through tick 1780, including both primary reset slices, the next-cell response and the stored copy. The arbitrary-stream extension uses the local scattering identity and separation proof, not a statistical extrapolation.

The construction uses an already balanced channel and prepared receivers. It preserves the outgoing signal while making a local copy of a classical timing label. It establishes no ability to copy arbitrary quantum states or sustain an isolated apparatus without supplies.
