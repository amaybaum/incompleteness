# Can the cubic lattice replace the two extra edges?

## Decision

**No for the original signals.** The two write commands from [round 6](../round6/REPORT.md#construction-with-two-added-edges) are in the wrong space-time parity to change the marker or any scheduled answer on the ordinary cubic graph. This applies to any apparatus size and allows intermediate activity on both response faces.

**Retiming has a cost.** For the same forward channel a valid zero must leave a whole half-plane blank in the relevant parity. A write that first enters that half-plane necessarily sends an extra pulse along an output ray. Thus even retimed writes cannot reproduce the silent loading step on the entire outgoing channel under the conditions below.

**If extra traffic during writing is acceptable, the general question remains open.** A finite search allowing both faces to remain active found seven seed and placement combinations that appeared to work for two positive queries. None worked for all query pairs. One especially informative failure stores the correct bit and then gives a wrong answer.

Research for #2116 and #1973 M2, independent of concurrent Claude work. One investigator, mathematical arguments and computational checks. No Lean proof or independent scientific certification. No added edges, special update sites or inner refill packets in these tests.

## What has to be reproduced

Use the binary cubic rule of SM §4.2. The next bit is the previous bit XOR the indicator that two, three or four of the six nearest neighbours are occupied now. A line of arrival u occupies k = x+y = t−u. Sources are at z = 1 and −3, response faces at 0 and −2, memory at −1. The marker is M = (0,0,−1).

An upper line clears and exports the old bit. A command chosen solely by the target writes the replacement. An independent query c at even Q uses paired lines arriving at Q+1−c. At each face the raw value at (D,0) at Q+D+1 should be the stored bit times c, including D = 0 and a distant D. The marker should recover and the next clear should export the new value. The two-edge device also leaves the output rays silent at the characteristic times of the loading lines. We distinguish that stronger specification from correct samples only at the designated reads and exports.

## An exact timing obstruction

Each bit used in an update has the same parity of x+y+z+t as the bit being computed. This includes the bit two ticks back. The two parities therefore evolve independently, even for nonlinear updates with arbitrary activity everywhere.

M on even ticks and all scheduled samples on both faces belong to the odd parity. A source line on either plane has parity u+1 modulo two. In the two-edge schedule T is even and S = T+13. The two possible lower commands have arrivals (S−2,S+2) or (S−2,S+4). All these arrivals are odd, so the difference between the commands is confined to the even parity. Holding the initial apparatus and other inputs fixed, no read or even-tick marker value can depend on that difference. This also explains why the two edges helped. Their endpoints are four cubic steps apart, so using one as a neighbour across a single tick couples the otherwise separate parities.

Any timing repair must change something in the interrogated parity. Shifting only one of the lines may do that. The search below allows separate choices of lines and times for each target.

## A zero test allowing activity on the faces

Here the apparatus is bounded in the three inner layers on two starting slices. It may be active on any or all of them. Away from the provided source lines take a blank exterior. A legal first operation is a positive paired query from behind this entire apparatus. Both faces must give zero for the stored zero on the ray y = 0, at a detector x = D strictly beyond the device. Work throughout in the interrogated parity. There is no need for the apparatus to return to a single plane between pulses.

Under free evolution the inner support stays in its horizontal bounding rectangle in both time directions. A site just beyond a side can have only one occupied neighbour. The source lines translate unchanged since in-plane counts of zero and two tolerate one extra neighbour. This holds also for trains separated by at least three levels per source plane. Old outgoing groups, if present, must not interfere. We use the single isolated probe for the zero test.

**Claim.** A valid zero has no active interior site with y ≤ 0 on either initial slice in this parity. Moreover, on row y = 1 both free face values must vanish at time Q+x at each x. These conditions also suffice for the two zero ray responses to that probe.

**Proof.** Let b be the lowest y of the free interior support on its initial pair, and suppose b ≤ 0. At any site, until the probe arrives the interior follows its free solution. The earliest possible change is on a face one tick after arrival. No influence can travel faster in k. Call this first face sample at Q+k+1 the leading sample.

Row b−1 is freely empty. If a face on row b is on at time Q+x+b−1, it and the source produce a leading one directly below it on row b−1. On that lower row the forcing count is one from the source, the preceding leading bit in x and the possible contact above. The previous bit is zero. Once on, the leading response propagates to increasing x. At x = D outside all free support the same argument propagates it up to y = 0. There the leading update is the OR of the two preceding leading bits in the negative coordinate directions. Hence a dark detector forces both free faces on b to vanish at Q+k−1.

On row b itself the previous face bit is now zero. So are the forward x face neighbour and the leading contribution from below. The source contributes one. The remaining contributions are the preceding leading bit in x, the free memory value at Q+k, and the forward y face value. Their sum with the source is between one and four. Thus any nonzero contribution propagates right and then up to the detector. In particular, the free memory on b vanishes at Q+k.

To go backwards, assume the memory vanishes at Q+k−2n and both faces at Q+k−1−2n on row b. First recover memory two ticks earlier by descending x from beyond the rectangle. The negative x neighbour is on the known zero sheet, the positive x neighbour on the sheet being recovered and already zero. The two faces are zero and the negative y neighbour is outside. The single remaining neighbour cannot force a bit. Now do the same for each face using the just recovered memory and no free source. This proves the induction from n = 0. The resulting zeros reach the initial pair, contrary to the definition of b. If the free support is empty the conclusion is immediate.

With y ≤ 0 blank, the first argument on row 0 directly gives the stated criterion for the faces on row 1. This extends the [memory-only argument](../round6/REPORT.md#obstruction-on-the-unchanged-lattice) to bounded activity in all three layers.

## Why loading a one gives an extra signal

Start from such a valid zero. Permit a finite forward write programme on the original source planes, including asynchronous pulses on different faces and retained activity between them. Each source plane must still carry translating lines as above. No outside input is allowed in the inner layers. Consider the clear and write alone, before appending later probes.

Use the time coordinate r = t−x−y. It never decreases along a causal path. If the marker is to become one on an even tick, some activity must enter y ≤ 0 in this parity. Take the smallest r for which any interior activity occurs there, and the earliest physical time on that sheet. Such a minimum exists because a first entry across the boundary requires a source line. The seed support is bounded and there are only finitely many incoming lines.

The first entry must be on a face at (x0,0). Only one neighbour can come across the boundary from y = 1. A source line must supply the second, so r = u+1 for its arrival u. At the next x along this same sheet the previous bit and all neighbours on earlier sheets vanish in the half-plane. The negative y neighbour is zero too, since reaching y < 0 from row 0 increases r. The source and the preceding face bit supply two, and the y = 1 neighbour may supply a third. Both totals force a one. Induction gives a raw one at every x ≥ x0 on the same face at t = x+u+1.

This is an unavoidable outbound signal in a write slot. Later lines cannot remove it. A later query cannot alter an earlier sheet. The two-edge reference has no such signal when clearing a zero and loading a one. This result concerns an entire ray or a detector beyond the first entry. It does not forbid ignoring the extra time bin, using different carrier geometry, or introducing another supply.

## Search when the extra signal is allowed

The search tests necessary conditions from the same initial zero. If the apparatus cannot implement both target values even from zero, it cannot implement overwriting an unknown bit. Passing these tests would still require further work from an initial one, repeated writes and a proof of bounded operation.

### Domain and tests

- Use rectangular footprints with six horizontal positions, of widths 1, 2, 3 or 6 in x and height 6 divided by width in y. The lowest y is 1. The lowest x is −3, −2, −1 or 0. Each position has three inner sites, including both faces. On slices −1 and 0 each site has one bit of the interrogated parity. All 18 bits vary independently. This gives 16 placements times 262,144 seeds. A smaller seed can recur in several placements. These are cases, not distinct apparatuses.
- D = 8. As a preliminary zero test send positive paired queries at 8, 34, 48 and 62. Check the upper face at the first and last, both faces at the middle two, always at 0 and 8 along the ray. Require M = 0 at 28, 40 and 54. We deliberately allow internal changes.
- Restart the same seed. Clear with an upper line at 8, require old zero at ticks 9 and 17. Write using at most two lines in the active parity, on either source, at even times 12 through 28. Require four or more ticks between lines on the same plane. There are 156 possibilities including no line, 18 singletons, 28 same-plane pairs per plane and 81 cross-plane pairs. Odd arrivals cannot affect these tests.
- The marker must equal the target at 28, 40 and 54. Query at 34 and 48. Require target times query on both faces at the local and distant deadlines. Clear at 62 and require the target exported at 63 and 71. The command for a given target must work unchanged across all four query pairs. A zero query is a late pair in the other parity. The search can omit it when computing this parity.

| Surviving cases | Count |
|---|---:|
| Seed and placement combinations | 4,194,304 |
| Preliminary zero tests | 3,519 |
| Can write one with two lower lines, two positive queries only | 5 |
| Can choose both targets with two lower lines, two positive queries only | 0 |
| Can write one with the larger command set, two positive queries only | 33 |
| Can choose both targets with the larger set, two positive queries only | 7 |
| Can choose both targets and handle all query pairs | **0** |

The last row excludes this finite class under these deadlines. It does not exclude wider or offset devices, other clocks, longer commands or a different read service.

### A false success worth preserving

In the width-one placement at x = −3, seed 150658 has six occupied site-time entries. The [direct replay](replay.py) prints their positions. Use an upper line at 12 for zero, or lower lines at 16 and 24 for one. On two positive queries the device appears to write either value, retain it through both reads, and export it again. The positive write also produces a lower-face signal at x = 8 at tick 33, before either query.

Now write one and send two zero queries. M is still one at all three checks. At tick 49 the lower face at the origin incorrectly gives one. Its distant detector gives zero at 57. The final export then fails at the origin. The same apparatus can look successful if tested only with positive messages or only at a distance.

## Reproduction and scope

Run in this directory with C++17 and Python 3.9 or newer.

```sh
g++ -std=c++17 -O3 -Wall -Wextra scan.cpp -o scan
./scan > scan.actual
cmp scan.actual scan.txt
python3 -I -B replay.py > replay.actual
cmp replay.actual replay.txt
```

[Enumeration](scan.cpp) and [counts](scan.txt) use packed y rows for the three interior layers. The two source planes are evaluated as exact travelling lines, including during overlap of upper and lower signals. The six-input function is checked on all 64 cases. A candidate may be dropped on its first failed sample. Success for a target means at least one fixed command passes. Once found there is no need to count equivalent commands.

The computed square extends from −12 to 51 in each horizontal coordinate. The program aborts on occupancy of either negative boundary, or of a positive boundary through tick 40. A blank edge cannot seed the next site outside because a source alone is insufficient. After 40 any error coming from the positive edges is too far to reach the checked coordinates by 71. Propagation is limited to one horizontal step per tick.

[Separate sparse checks](replay.py) and [transcript](replay.txt) implement the complete six-neighbour dynamics including the carriers. Only positions outside a shrinking causal region are discarded. The replay checks the six-entry example, the parity failure for the original command pair, and the ray criterion for 8,192 starting cases in two small boxes. Of the 4,096 cases touching rows 0 and 1, 4,092 give a positive response on at least one ray. For rows 1 and 2 the count is 3,840. The two implementations share an investigator.

The next discriminating question is whether the extra write pulse can serve as a separate acknowledgement while the later read slots remain correct. A candidate should be tested first on a zero followed by another zero, with both local and distant outputs, then on arbitrary histories. No further round is launched.
