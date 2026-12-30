# A second receiver on the transmitted beam

One additional layer in the initial data makes the two source mixtures perfectly distinguishable at a single later cell. Its value controls the next response at a neighbouring cell. Both ordinary detectors keep all 12 frames exactly. The extra receiver has access to the transmitted beam and to a calibrated time. This does **not** establish access from a single detector's local memory, or repeated operation with bounded resources.

The search asked whether one can beat the two-click result by accumulating more ordinary readings, by reducing a single sample through several rounding stages, or by arranging a receiver outside the protected region. The useful distinction is between a point and a whole wavefront. The three branches below test those access conditions. The stripe was found by searching periodic masks, iterating the three-term rounded average, retaining masks that give a common raw value within each mixture, then testing the next cell under both forced values. The evidence is the finite witness and its controls, independent of the search process.

## 1. M3. What can ordinary clicks do?

Use the [six-angle scanner](../selection/choice.md#two-reads-on-one-run). Source A chooses 0 or 2 equally. B chooses 1 with probability 3/4 and 4 otherwise. These indices are 30-degree steps. In a run use a common uniform slot from 0 through 7. The observer receives the click at that slot in each successive frame, with no slot label. Give the observer all six settings. Let the columns below denote cyclic rotations of 111000, starting the block of ones at the indicated setting.

| First one after a zero | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
| A, counts out of 32 | 8 | 8 | 4 | 0 | 4 | 8 |
| B, counts out of 32 | 12 | 6 | 2 | 4 | 2 | 6 |

These counts follow by enumerating the slots. The total variation is 8/32. Repeated cycles and the complementary clicks give functions of that same word. Even adaptive queries of this table with independent coins cannot improve the optimal equal-prior success of 5/8. This result does not cover choosing new offsets within a frame, learning the slot or reading a continuous click trace.

**Sharpness for a common record.** Any simultaneous table with these exact one-setting marginals must give at least this much distinguishability. At settings 0 and 2, either A source has one certain hit and a 1/4 hit rate at the other setting. Disagreement has probability 3/4. For either B source both marginals are 3/4 or both are 1/4, so disagreement has probability at most 1/2. This proves a lower bound of 1/4 for the whole table. The scanner attains it at every rotated center. Thus asking for the entire fixed-slot click record costs no more than the two-setting lower bound in this example.

## 2. M1. Create a physical flag

Write $l=x+y+z$, $u=t-l$, $v=t+l$ and $c=x-y$ modulo 40. At $t=-2,-1$ start with the scanner
$$
X_t=[0\le u<192] (-u-8s)+[0\le v<192] (2v-(v\bmod4)+8(C_{v\bmod4}+b))\pmod {48},
$$
where $C=(2,1,1,0)$ and $s,b=0,\ldots,5$ select source and analyzer. Add just one layer at time $-1$, $l=194$, in previously blank space. At class $c$ write $f_{c+27}$ using this cyclic list indexed from zero.

```text
17 18 20 21 22 22 21 19 18 18 19 20 21 21 21 20 19 17 14 12
11 11 12 14 16 19 21 22 22 23 23 22 21 20 19 18 18 17 16 16
```

This pattern is fixed independently of source, setting and slot. Apply the same rule to every site, using representatives from 0 to 47. Sum its six neighbours, add one, divide by three rounding down, subtract the older value and reduce modulo 48. No further intervention occurs in the experiment.

| Source | Flag at (0,0,72), tick 121 | Next cell (0,0,71), tick 122 | Force flag 18 | Force flag 47 |
|---|---:|---:|---:|---:|
| 0 from A | 47 | 30 | 20 | 30 |
| 2 from A | 47 | 30 | 20 | 30 |
| 1 from B | 18 | 16 | 16 | 26 |
| 4 from B | 18 | 15 | 15 | 25 |

At both sites the ordinary test below 24 identifies B exactly. The last two columns are separate causal controls. Change only the flag cell before the next update. On each of the four sources this intervention switches the next cell across 24 when the flag is switched. A raw two-valued record thus affects another physical event. Applying a threshold and interpreting it remain external, and no stable bit latch or deliberate choice of action is inferred.

**Short verification.** The extra layer lies at $v=193$ and cannot affect smaller $v$. On its advancing boundary the three higher-layer neighbours lie on the same boundary and have classes $c-1,c,c+1$. The three lower-layer neighbours on $v=191$ have equal unmodified values, so their common analyzer contribution cancels the old term. Write
$$
(Ta)_i=\left\lfloor\frac{1+a_{i-1}+a_i+a_{i+1}}{3}\right\rfloor.
$$
Before the source arrives, $Tf=f$ because every discrete second difference has magnitude at most one. At $u=1$ the boundary vector indexed by $i=c+27$ becomes $(f-1-8s)\bmod48$. Each step up to $u=49$ applies $a\mapsto(Ta-2)\bmod48$, because the source term changes by minus two. After 24 such steps, entry 27 is respectively 47, 18, 47, 45, 18, 7 for the six sources. One more step gives the adjacent response. In the controls replace only the central summand of the three in that update.

## 3. M2. Check what is preserved and what the flag reads

1. **Original service preserved.** Both detectors at layers 0 and 24 through ticks 48 to 143 have $v\le167$. Every raw value survives. This also holds for longer finite trains of length $L=192+48m$ by putting the extra layer at $l=L+2$ at tick $-1$. The same boundary computation at $v=L+1$, $u=49$ gives the flag at tick $L/2+25$. Both detectors stay undisturbed through tick $L-24$. The receiver recedes as the service horizon grows.
2. **An optical interpretation would be premature.** Removing the analyzer entirely leaves the flag and adjacent response unchanged. The receiver is another measurement of the source on its outgoing characteristic. Moving the transverse index from 27 to 26 gives raw values 3, 14, 2, 29, 16, 5. The threshold distinction vanishes. With a uniform extra layer of any value the six outputs are evenly spaced modulo 48, so the threshold selects three consecutive source labels and cannot separate A from B.
3. **Point access fails on this ray.** Add 24 modulo 48 on the entire layer $l=0$ at tick 49. On the fastest outgoing front all three incoming values shift together, so the flag shifts by 24. But replacing only the origin at tick 49 by any of 48 values leaves the flag unchanged. The path to the flag is uniquely axial. At step $j$ its unperturbed value is $x=X_{49+j}(j)$ for $1\le j<72$. The representative difference $e$ obeys $e'=((x+\lfloor(e+1)/3\rfloor)\bmod48)-x$ since the unperturbed sum is divisible by three. All 1,728 cases reach zero by step eight. Later changes at that point cannot arrive by tick 121. This rules out attributing the flag to recovery from that isolated three-tick record.

[Replay](measurement.py) checks 276,480 protected raw entries and the causal controls. The layer and transverse quotient retains the exact six neighbours, three on either adjacent layer. Period 512 in layer puts the seam outside all tested backward cones. Only finite patches of the prepared planes inside those cones are needed. The open question is access with no second beam port, no independent phase clock, or a fixed apparatus for indefinitely many fresh events.
