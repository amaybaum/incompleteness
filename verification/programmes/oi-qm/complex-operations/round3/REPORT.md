# A collision result controls later messages in the rounded rule

## Decision

**Conditional yes.** Two independently timed fronts write the bit m = ab at a single prepared lattice site. For each independently chosen later bit c a fixed raw site on the output plane gives mc at a fixed tick. A pulse travels away on a new plane when the result is one. The input fronts continue. The marker recovers its stored bit before the next slot, so any number of spaced queries is possible in the ideal construction.

The device starts enabled. One unpaired hit clears it. Two simultaneous hits temporarily switch it off and restore it. This is a write-once test with repeated use. It supplies neither a way to reload a cleared marker nor a durable observer.

This follows up the [fresh-command comparison](../round2/comparison/pulse.md) for #2116, #1973 M2 and #914. The geometry is new to this comparison. The three-dimensional rule is the same. This is an analytical construction with a finite computational check, by one investigator working independently of concurrent Claude research. No novelty claim, independent certification or Lean proof.

## Source and readout

Use SM §4.2 at q = 2 on the infinite cubic lattice, with ordinary representatives 0 and 1. For neighbour sum S over the six nearest neighbours the next value is the previous value XOR F(S). Rounding S/3 modulo two gives F = 1 exactly for S in {2,3,4}. Two consecutive slices specify the state. Exchanging past and future gives the same rule.

Set k = x+y. Prepare the following on slices t = −1, 0 and then let the rule run. Every unspecified cell starts at zero.

- At M = (0,0,−1) put 0 then 1. Alone, it alternates forever. At an even time the stored bit is its raw value. The previous value is zero in the idle state.
- A front with arrival u in plane z occupies the full line k = t−u on that plane. All fronts move toward increasing k.
- The top source z = 1 sends its write front at arrival 8 for a = 1 and 20 for a = 0. The bottom source z = −3 independently uses 8 for b = 1 and 32 for b = 0. Each sends one front for either choice.
- Query slots Q are even, starting at 44 or later, spaced by at least 12 ticks. For a query c, send a matched pair, one front per source plane. Their common arrival is Q for 1 and Q+1 for 0. The two paths carry copies of one message. All query bits are freely specified independently of the write bits.
- Inspect M at 38. Read the answer at O = (0,0,0) at Q+1. Check M again at Q+6. All readout coordinates and times are fixed without consulting any result.

| a | b | Write arrivals (top, bottom) | M at 38 | O for c = 0 | O for c = 1 | Recovered M |
|---|---|---|---|---|---|---|
| 0 | 0 | 20, 32 | 0 | 0 | 0 | 0 |
| 0 | 1 | 20, 8 | 0 | 0 | 0 | 0 |
| 1 | 0 | 8, 32 | 0 | 0 | 0 | 0 |
| 1 | 1 | 8, 8 | 1 | 0 | 1 | 1 |

Thus the stored quantity records coincidence under this timing code. The first write can be distinguished from simply leaving the marker in its initial state. In the 11 case M is zero at tick 10 and one again at 12. In each other case the first isolated hit permanently removes the local oscillation. For a direct equality test one could instead give both sources the same two allowed even arrivals 8 and 20. The same proof then produces equality.

## Exact evolution

Write C(j) for the segment x,y ≥ 0 with k = j and take it empty for j < 0. The response planes immediately inside the sources are z = 0 and −2. The memory plane is z = −1.

A lone front translates. At both neighbouring k levels every cell in its plane sees two in-plane neighbours. The trailing line cancels the previous slice and the leading line appears. One additional neighbour in the adjacent response plane leaves this forcing unchanged. Away from those two levels a single extra neighbour is insufficient. Outside the source planes the exterior stays empty. Before any hit the only possible joint stimulus in a response plane is where the marker and a source coincide vertically. A cleared marker or an odd arrival at an idle marker therefore gives no new response.

For a hit on an enabled marker at even u, set r = t−u. One or both sources can participate. Each participating response plane is empty at r = 0 and carries C(r−1) for r ≥ 1. An unused response plane stays blank. The complete memory plane for this encounter is as follows.

| r | One participating source | Both sources |
|---|---|---|
| 0 | M | M |
| 1 | empty | empty |
| 2 | M | empty |
| 3 and later | C(r−2) | C(r−2) and also M on even r |

Here M in the table means the single origin of the memory plane. To check the table, at r = 0 each participating face sees the two aligned ones and fires at its origin one tick later. At r = 1 the memory origin has one or two face neighbours. Only two toggle the previous one off. At r = 2 a single source gives C(1) on the memory plane through the origin's two forward neighbours assisted by the face, one in-plane contribution per target. With both sources, the two faces alone force C(1). At r = 3 the two in-plane neighbours behind C(1) toggle the old origin. It disappears for a single hit and reappears for a double hit.

For the continuation, the in-plane neighbours of C(j) supply one at the endpoints and two in the interior of C(j+1), and two throughout C(j−1). Other sites receive at most one. On a participating response plane the source line supplies one extra ahead, including outside the segment where it cannot trigger on its own. The memory segment supplies at most one behind. This produces the next segment and cancels the previous one. In the memory plane the one or two responding faces supply exactly the forward segment. Totals there range from two to four. The previous segment cancels behind. For the double hit at r = 4 the restored origin also contributes at k = 1, raising the two backward counts to three. Its other neighbours receive only one. Subsequently the origin is isolated from the fronts and alternates freely. These counts also cover the first forward step from C(0), with no backward segment. An unused face receives at most one neighbour from the memory plane, so it stays empty.

At any tick the moving parts belonging to u have k between t−u−2 and t−u. Distinct arrivals are at least 11 apart. No site receives neighbours from two different moving groups. The only shared stationary part is M, which has settled before the next arrival. Consequently the single-encounter argument iterates without assuming additivity. For a positive answer, (j,0,0) at Q+1+j also carries the reply for every j ≥ 0. The later message controls a propagating output even though its original carriers pass through.

## Causal test

At s = Q−4 the complete data needed to compute O five ticks later lie inside the radius-five Manhattan ball about O on the two current slices. At fixed c these slices in that ball agree across write histories and earlier queries except for M. Even the latest previous odd arrival is at most Q−11. Its source is already outside the ball and it generated no response. The latest possible earlier active hit is Q−12, so even its slowest trailing segment has k at least 6 by s and at least 5 on the preceding slice, where it is in plane −1. Future slots are outside too.

Thus the state of one cell at the cut suffices. Replacing its pair (0,m) by (0,v) gives vc for either v. The calculation tests this on complete finite states, including the outgoing debris. No substitution is used in the working runs. The next message is independently encoded at the start, outside the earlier write's causal cone. No late random-choice generator is constructed.

## Checks and limits

Run `python3 -I -B memory.py` in this directory and compare with [memory.txt](memory.txt). The [replay](memory.py) uses all six neighbours on the unbounded lattice, with finite initial support and no cropping of evolution. For final time H use |x| ≤ H+4 on each initial line. This agrees with the infinite data in the initial ball of radius H+4. By finite propagation all fields in the shrinking ball of radius H+4−t agree through H. This covers every reported local observation. Equal widths give equal numbers of initial line cells for both choices. For any finite sequence the same argument gives a finite preparation. Infinite operation uses infinite fronts and an unbounded prepared train.

- All 16 choices of a,b,c,d for two successive queries were checked at Q−32 equal to 12, 26 and 48. Across 48 histories, 3,824 full central slices agreed with the formula. All 96 replies on both faces and 96 restorations passed. All 192 substitutions passed. Reversing the entire untrimmed final pair returned the exact initial pair in every history.
- With a positive write and two positive queries, losing the lower front of the first query or delaying it by one tick gives the same initial top reply 1. The marker is then 0 and the second top reply is 0. A correctly synchronized pair gives 1 throughout. The extra path pays for restoration. This test found a silent fault, with no demonstrated repair.
- A discarded geometry illustrates why the cone check matters. Send opposing write fronts on the top plane at 8 and 9, then one bottom front moving toward increasing k at 24. In either assignment of write directions M is locally zero on slices 19 and 20. The bottom response origin at 25 is 0 or 1 depending on the direction of the earlier front. The local marker alone fails to account for that answer.

A fixed phase, blank surroundings, two synchronized copies per later message and increasingly large prepared fronts are substantial resources. Old inputs and the displaced information travel away. There is no global reset. This establishes conditional storage and control in the displayed rule. It leaves physical preparation, autonomous reloading, tolerance of faults, formation and selection of quantum structure open.

The next discriminating test is an independently commanded rewrite, including 0 to 1, followed by a query at the same site with the channel still usable. Require all old values, both new values and both query bits, and repeat the cone and one-tick fault checks. No new investigation is started here.
