# One fixed installation, different stopping times

**Combined depth experiment** after all four independent accounts. [Prediction](WAIT-PLAN.md) · [enumeration](wait.py) · [outputs](WAIT.txt) · [proof](Wait.lean). A investigated returning signals, B found a receiver powered by earlier instruments. This experiment fixes B's incoming program once. It asks whether an observer would still need a selectable steering interaction. All numbers below concern one terminal use.

## Law and preparation

Use coordinates (i,j,w) in a transverse four-by-four cell and integer axis. Apply the raw update to the two previous slices at every site, including apparatus. If z is the new digit at t then

    z = (floor((1 + sum of six neighbours at t−1)/3) − digit at t−2 + drive at t) mod 8.

Start quiet (digit 3 on both slices), with any finite ordinary prefix on plane 0 at epochs spaced by 48 ending at −48 or earlier. A drive stripe of amplitude c on plane P at w means adding (−1)^j c at (P−j,j,w) for each j. For a station centred at h and epoch T, load bits d at centres r=h−3,h+3. Add +1 at r±1 at T−4 and 1−d at r at T−3. An ordinary request s=+1 (first) or −1 (second) adds +s at r−1, −s at r+1 at T.

* At epoch −46 two ordinary auxiliary stations on P=2 at −20,+20 send toward the receiver. Use pairs (p,0) and (1,q) with requests first and second respectively. The ordinary **unrequested** digits are the program. Spares p,q are arbitrary.
* Add a unit at (1,3,0) at −8 and subtract one at (1,2,0) at −7. These localized oscillations have chosen phases. At epoch zero mark and load x,y at h=0 on P=0, **omit the entire ordinary steering command**. The last drive was at −3. Every later update uses the unmodified law.
* This is a different installation from #2171's ordinary origin experiment. The preparation is precisely timed and supplied. No manufacture of the launchers, alignment, or blank channel is inferred. Other program choices are controls, never required alternatives within the comparison.

## What comes back to (0,0,0)?

| Time | Raw digits in load order 00,01,10,11 | Exact use |
|---:|---|---|
| 4 | 4433 | digit 3 means x=1 |
| 6 | 3232 | digit 3 means y=0 |
| 10 | 4232 | digit 3 marks 10 alone |
| 12 | 6453 | one digit is 6−x−2y |
| 16 | 6442 | digit 4 means x and y disagree |

These are alternative **single** inspections of the same experiment. No claim of passive repeated inspection. The table holds for all four spare pairs. Swapping 01 to 10 mirrors the two inputs. Without the new installation ordinary first steering gives 4433,1122,2211,3344,3333 at the same times. In the no-prefix screen, all 40 times from 4 to 43 were tested for each of four programs, four spare pairs and four loads. Only 01 and 10 have a spare-independent four-digit time there, both at 12. This screen was a search. The proof checks the winning setting separately. The script propagates all 512 cases with one prior ordinary use and asserts the five rows for 256 of them, the 01 and 10 programs. [Independent review](../review/B/REVIEW.md) covers all 512. Omitting either oscillation loses the joint reading at 12 for zero spares. No claim of minimality.

The record at 12 participates in physics. At the next tick (0,1,0) has table 3243, independently of spares in the no-prefix calculation. Replacing just the origin input by background in that one update gives 2243. That difference shows a real contribution to one subsequent transition. Other incoming neighbours can also carry information. The counterfactual edit is a diagnostic. It supplies no isolated copy or sensor. The raw joint digit is transient.

## Why ordinary earlier traffic does not spoil these times

Use the qualified wave and support proof of #2171 A/depth/REPORT.md. A right-moving bit d with centre r at epoch T has displacement

    (−1)^(t−T+1+d) f(3(w−r)−(t−T)+1+2d),

with f on 0,2,4,6 equal to 1,−2,2,−1 and zero elsewhere. Reflect for left motion. For even phases the two separated signed planes pass through one another. More explicitly, off their own planes the two transverse contributions of each signed stripe cancel before rounding. On each plane there are no direct neighbours from the opposite plane. The isolated unit pulses undergo the old-slice sign reversal while no other signal perturbs the same threshold. Through −5 the inward auxiliary waves are clear of these sites and shared thresholds. Their nearest active axial distance is two, attained at −6 for an incoming zero. Plane 2 is at least one transverse edge from either unit, making the total graph distance at least three. A shared threshold would need distance at most two. At −5 the displacements on plane 2 are −2 at ±3,±9. At −4 a right mover from one of these centres has arms (d,d−2) in increasing w, reflected for a left mover. The separate units give +1 at (1,2,0) at −5 and +1 at (1,3,0) at −4. Include the new markers at −4. These are exactly the two starting arrays of Wait.prev5 and Wait.prev4 after removing the older plane-0 waves.

Wait.step verifies the six-neighbour recurrence for every represented site and step, using Receive's bounded packed arithmetic. Wait.all checks all 16 combinations by kernel reduction. Wait.outputs, Wait.same_reader and Wait.both_bits extract the port claims. Wait.bound proves quiet exterior cells and that through t=16 every non-background entry outside P=2 satisfies 3|w|≤t+24 starting at −4, with index n=t+4. The older slice −5 has the same support property by inspection. Quiet ends on the 64-site axial ring allow extension by background (both neighbours across the seam agree with it).

Old ordinary waves occupy P=0 at 3|w|≥t+32. Thus they miss every non-auxiliary new disturbance by more than two lattice spacings at a common time. At sites outside P=0 an old stripe's transverse contributions always cancel. At P=0 auxiliary digits never enter directly and no old and new axial inputs meet. The old-slice subtraction is additive modulo eight. Old and new nonzero displacements at P=0 never overlap on an output slice. The next raw field is therefore their superposition, by induction, including the new load. This proves the prefix extension **analytically**. An earlier special program, a return from a boundary, a new probe inside the cone or an altered preparation requires a new argument.

## Common-preparation exclusion

Let the original bits be independent fair labels. Flip both with probability 3/20 independent of them and of the eventual test. Fix the above program, spares and preparation process. Put the cut just after loading. Choose the one observation time independently of the labels, the entire preparation and all prearranged classical randomness of both parties. Require this same seed law for every setting at each label. Assume every response, including failure to fire, is scored. Grant a reliable timed test of the single predicate “digit equals 3”. At 4 use yes for first label one, at 6 use no for second label one and at 10 use yes for odd parity. Correct probabilities are 68/80,68/80,60/80. In particular the third test never flags an even label and flags half the odd ones. No label-dependent readable clock, external side information about the load or correlated receiver resource is permitted across the qubit cut.

For one unassisted qubit even with label-independent shared classical randomness, the squared biases for those three tasks sum to at most one. For each shared seed expand the four preparation Bloch vectors in the orthonormal sign functions of the two uniform labels. The three correlations are projections of the nonconstant coefficients on test vectors of length at most one. A test offset has zero correlation. Parseval bounds the sum by the mean squared Bloch radius, and mixing preserves the unit ball. Losses counted as misses cannot raise positive biases. This uses quantum mathematics **only as a falsification target**.

Here the sum is 1.23. At ordinary 85% scores the sharp third-score ceiling is (1+√0.02)/2, attained for the score task by assigning the three signed biases to orthogonal coordinates. Even lowering all three observed probabilities by 1/40 leaves 1.0475. These are deterministic margins, not confidence statements. A timed digit-4 test at 16 improves the third score to one. A full digit at 12 delivers the whole loaded pair. Its minimum worst-label total variation error for one qubit with that single terminal measurement is 7/20. Correct full-label guessing is at most 2/4 by summing the four effect traces, versus 17/20 here. Sending parity and sampling uniformly within that parity attains the bound. Correlated assistance, multiple transmissions or a setting-dependent preparation changes this question.

The deadline comparison requires some way to schedule and use even a yes/no test of background. Absence is informative only with a clock and a working detector. Conditional on that interface the same station beats the comparison without a selectable actuator or two-location field reader. The proof does not build a timed discriminator, auxiliary source factory, durable archive or next restored cycle. Preserving only the first deadline can conceal a restriction on timing in the definition of the instrument.
