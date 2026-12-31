# A fresh command on each use in the rounded rule

This is a coordinator follow-up to the [native study](../native/native.md). The command planes there stay enabled. Two timing-coded trains travelling in opposite directions now deliver a fresh data bit and a fresh command bit per slot. The **same raw site** at the centre gives the product at a fixed time. No external binning, programme-dependent reading time or intervention during the run is needed.

## Setup

Use the rounded binary cubic rule from SM §4.2 with the two prepared planes at z = 1 and 2 set to one. The other background sites are zero. Everything is constant along y. Periods 3 in y and 5 in z work, or use infinite planes. On the data line z = 0, write l,m,r for consecutive bits. The six-neighbour sum is l + 2m + r + 1. The forcing bit F is zero on 000 and 111 and one otherwise. The next bit is F XOR the previous bit. The two background planes and the blank exterior persist by the counts in the native study.

In slot i starting at index zero, let d denote the data bit and h the command. Put u = 1−d, v = 1−h. For times t = −1,0 the data source places two adjacent ones starting at −6−20i−4u+t. The command source independently places two adjacent ones starting at 5+20i+4v−t. No other data sites are set. The two sources have disjoint support. A zero is a pulse sent four sites farther back, so both settings have equal initial pulse counts. The time convention is fixed.

## Proof for arbitrary trains

For one pair put k = 2(v−u), M = 6+20i+2(u+v) and w = |t−M|. The entire single-pair solution is as follows, with inclusive intervals.

| w | Nonzero sites |
|---|---|
| at least 2 | [k−w,k−w+1] and [k+w−1,k+w] |
| 1 | k−1,k,k+1 |
| 0 | none |

Away from the encounter a two-site pulse translates one site per tick. At w = 2 the gap is one blank. Its two neighbours force it on. Replacing the approaching pair by the triple in the table follows by applying F to the two outer edges too. At w = 1 the forcing is the two outer pairs at w = 2, so the next slice is empty. Zero forcing on that empty slice returns the triple. Time symmetry proves the outgoing part. Compared with free crossing, both pulses are delayed one tick.

For many slots, take the XOR of the displayed single-pair solutions. This needs a check since the rule is nonlinear. On any three consecutive sites F equals l XOR r except on isolated ones or isolated zeros. In the proposed sum the only such exceptions are the isolated gaps of the individual pairs at w = 2.

- Follow each right-moving pulse by its left endpoint. Before its encounter it equals its initial left endpoint plus t. Afterwards it is one site behind that prediction. The left-moving pulses have the opposite one-site correction. Within a direction, separate slots are at least 15 sites apart in left endpoint, since their initial spacing is at least 16. At w = 1,0 the isolated central encounter stays far from other slots. In fact when |t−M| ≤ 2 all other slot centres in time are at least 14 ticks from t and their spatial centres differ by at most four.
- A right mover from one slot and a left mover from another can meet only after the earlier slot's encounter and before the later one's. Before both encounters or after both, each slot has its left pulse to the left of its centre and its right pulse to the right. In either case the two distances w differ by at least 16 and the centres differ by at most four, precluding contact. The right movers start at even left endpoints and the left movers at odd ones. Exactly one pulse at a cross-slot meeting has acquired the one-site delay. Their two left endpoints therefore have equal parity. They either coincide and cancel by XOR, form a run of four or have a gap of at least two. No third pulse is nearby.

Thus the isolated-site corrections to l XOR r coincide with those for the separate slots, proving the superposition for these particular spacings. No general superposition law is assumed.

At t = 7+20i the pair has (k,w) = (0,1) for 11, (±2,1) for unequal bits and (0,3) for 00. The origin therefore equals d times h. At t = 17+20i the central three sites are blank on both stored slices, ready for the next use. The operation is reversible on the full lattice. The outgoing pulses and their timing retain information.

## Scope and replay

This is a timed collision, not a latch. It needs a prepared transverse background, two timed trains, space for outgoing pulses and a reader synchronized to the slots. There can be other nonzero times at the detector. The whole command sequence can be specified independently of the data sequence at the start. Generating those commands internally from earlier observations and retaining the answer as a fact remain open.

Run `python3 -I -B pulse.py` and compare to `pulse.txt`. The reduced recurrence checks the entire solution at 101 times for every pair of five-bit strings. The full six-neighbour recurrence checks 16 two-slot starts on a 151 by 3 by 5 torus, all sites at 40 steps and the inverse. This finite check is separate from the arbitrary-train proof.
