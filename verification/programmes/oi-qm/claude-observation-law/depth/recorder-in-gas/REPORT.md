# I3 depth: can a device in the node rule record, spare the carrier, reset and serve again? (d=2)

**Answer.** Not for ever, whatever its size: the total record is bounded by the order supplied (theorem 1). Growth in proportion to supplied order
is not excluded. In vacuum it was reached (12 of 12 uses). In the two gases where I saw sound travel, no tested device got there:
service life levels off at about 2.5 uses (n=.005) or is no better than guessing (n=.02). n = density of units per direction slot.
Both corrections of the critic hold: my old bit test and causal-use test destroyed the carrier; the d=2 sign is readable.
## Proved (paper)
**1. Supply bound.** Reversible law on finitely many slots, energy E = sum of slot energies conserved, gas slots independent with law pi = exp(-beta E)/z per
slot. Prepared device D0 on slots B, carriers c=(c_1..c_K); device, gas and carriers independent. If at time T all carriers sit unchanged in K slots, and Y is everything
else, then I(Y;c) <= beta<E(D0)> + |B| ln z - H(D0) = D(law of D0 | gas law on B). K does not appear.
Proof. Given c, the map (D0,gas)->Y is injective: H(Y|c)=H(D0)+H(G). E(Y)=E(D0)+E(G), and Y has N-K slots, so H(Y)<=beta<E(Y)>+(N-K)ln z.
The gas has H(G)=beta<E(G)>+(N-K-|B|)ln z. Subtract. QED. It covers every device, debris included, and the infinite lattice for every finite T.
*Carriers changed to c':* add H(c'|c)+beta<E(c)-E(c')>. An absorbed carrier is fuel. *Extra supplies or a gas out of equilibrium* (also the sound ripple): add
their own relative entropy to the gas law. *Consequence:* K yes/no uses with error e each need K(1-h(e)) ln2 <= supply; a device that is itself gas records nothing.
Ring m=2: at most about 138 bits at n=.005, 106 at n=.02 (it delivers at most 1: loose). My gas holds only +-1 units, so it is close to pi, not equal.
**2. Vacuum.** Device back in its ready state exactly and carrier unchanged: energy leaves nothing for a third thing, so no trace of the use exists anywhere. A record that outlives an exact reset needs supplied units that carry it away.
**3. Transparency.** A resting finite device in vacuum that is hit by one unit and ends exactly as without the hit (once the outgoing part has left) has let the unit through exactly: same slot, value and time. Proof. The rest has energy 1: one unit +-1. All four body-diagonal plane sums (exact, one plane per tick) must equal those of the free unit; they fix direction, value
and place. QED. So whatever detects single units (at that place and phase) is also changed by a gas unit arriving there. Unit detectors and gas immunity exclude each other.
Escape: carriers that differ from gas units (pairs, patterns), with a device transparent to single units. I know no such device.
## Calculated (carrier always checked by the program)
| test | result | predicted |
|---|---|---|
| bit test m=2, vacuum | record right, carrier unchanged 100 % (m=1: 0 %) | same |
| gas .001: gone without / with signal; gone and unchanged | .105 / .975; .939 | .106 / .974; .96 |
| gas .01 | .626 / .909; .563 | .674 / .915; .66 (missed band) |
| causal use, 672 layouts, m=2 | command decides B: 172 with A, 96 without A; 112 only with A and carrier unchanged; 8 of these need the later unit (real use of a stored record). m=1: 0 | "some" |
| six-unit device | reads both signs, carrier unchanged; one use only: the next carrier is destroyed | single use |
| sound, n=.02, wavelength 1024 | speed .715; amplitude after one period .87 | .707 |
| sound, n=.005, wavelength 4096 | speed .725; .76 | .707 |

**Service** = correct uses before the first failure (record right and carrier unchanged; carrier present with probability 1/2; one use every 10 ticks, carrier put in 4
cells away, which favours the device). M prebuilt rings m=2, one per use:

| M | 1 | 2 | 4 | 8 | 16 | no device or relay | scrambled |
|---|---|---|---|---|---|---|---|
| vacuum | 1 | 2 | 4 | 8 | 16 | - | - |
| n=.005 | .79 | 1.44 | 2.18 | 2.52 | 2.54 (17) | .94 (7) | .43 (4) |
| n=.02 | .44 | .55 | .59 | .59 | .59 (6) | .63 (6) | .28 (3) |

A waiting ring is lost at rate 4n, so late ones are gone before their turn (formula: 2.67, .86). **Redundancy** (R rings on the carrier's row, n=.005): time until none is left 59, 40, 37, 36 ticks for R=1,2,4,8; independent rings would give 50, 75, 104, 136.
Debris runs along the row: more copies shorten the life. **Resupply, one place, 12 uses.** After each use a clearing unit and a packet of 17 units (energy 17; the time-reversed debris plus a helper) rebuild the ring:

| | vacuum | n=.0005 | n=.005 |
|---|---|---|---|
| with packets | 12.00 | 7.62 (56) | 1.35 (16) |
| without | 2.42 | 2.17 | 2.10 |

So a reusable, carrier-sparing recorder exists in vacuum: 18 units of ordered, timed energy per use, record in the debris that leaves. In gas .005 packets do harm. I did not test sound at n=.0005, so 7.62 is no answer to the "same state" question.
## Failed or void
- First service run void: vacuum control 11 instead of 16 (debris ran round the periodic box). Repeated with open edges: 16.
- First resupply run failed (20 settings, 1 use): packet sent in before the debris had passed. Period 44 works.
- Missed bands: carrier at n=.01; M=16 at n=.02 (.59 against .86); packets at n=.005 in the 4-use run (1.6, not below 1.5). Six-unit: I expected no trace of the second carrier; for v=+1 there is one, but that carrier is destroyed.
## Limits
"Resets itself" is not reached: ring, clearing unit, packets, timing and reading are supplied by my program near the device, not grown inside. Bound 1 limits the total record,
not the waiting time. Growth up to the supply is open for better devices. In the strict criterion (still +25 % per doubling at the largest size in both gases) every device tested fails.
**Next test:** a resting object transparent to single units but changed by a pair. It would have loss rate of order n^2 and could change the gas result. Runs: 8, no crash. Processor time 61 s of 100. Sheets SHEET, SHEET-B, SHEET-C hashed before their runs.
