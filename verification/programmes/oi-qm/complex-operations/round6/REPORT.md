# Export, independent replacement and the original readout

## Decision

**Two fixed undirected edges suffice if the neighbourhood can change.** One bounded apparatus exports the old bit, stores a target chosen without knowing the old bit, and keeps the original two-face read service for arbitrarily many spaced operations. All cells use the same rounded arithmetic. The five-plane channel requires no extra prepared interior segments. The graph is designed, so this is a comparison model.

**On the original cubic graph there is an obstruction for any size of apparatus in the memory plane.** It applies to separated forward operations that return to the memory plane between pulses and preserve the travelling readout. Even a single distant detector along the positive x axis suffices. It leaves more general cubic apparatuses open.

Follow-up for #2116 and #1973 M2. Single-investigator mathematical arguments and executable checks, developed independently of concurrent Claude work. No Lean, independent scientific certification, novelty claim or change to the papers.

## Test and notation

At each tick XOR the previous bit with F(S) = floor((S+1)/3) mod 2, where S counts occupied neighbours now. On the six-neighbour cubic lattice F is one for 2, 3 or 4. On a changed graph use the formula with the actual count, including the extra edges in both directions. Two consecutive slices determine the trajectory both ways.

Use the [original geometry and pulse solution](../round3/REPORT.md#exact-evolution). With k = x+y, a source line at height z and arrival u has k = t−u. The upper and lower source planes have z = 1 and −3. Their inner faces have z = 0 and −2. The marker M at (0,0,−1) carries m on even ticks and zero on odd ticks when idle. For j ≥ 0 let C(j) be the part of k = j with x,y ≥ 0. Set C(j) empty for j < 0.

For each write, the incoming programme must depend on the target v alone. Require the old bit m at a fixed point outside the device, recovery of the code for v, and replies vc to independent messages c on both original faces. The local face origins are checked at Q+1 and (D,0) on each face at Q+1+D. All input lines are specified on the two starting slices. Independence means a freely selectable product of inputs, with no later intervention or assumption of a physical random-choice generator.

## Obstruction on the unchanged lattice

### Hypotheses

At the start of each isolated operation, apart from incoming source lines and separated departing groups, both idle slices are supported on a bounded set in z = −1. The interior may have arbitrarily many sites and arbitrary free motion there. A free solution stays inside its horizontal bounding rectangle, since any outside cell has at most one occupied neighbour. This holds backwards too. A pulse is a full upper or lower line, or both, travelling toward increasing k. It starts behind the rectangle. Operations are separated so that earlier escaping groups never return or interact with a later operation. At the next pulse the interior again occupies the memory plane alone. The read service includes a paired, even-arrival positive query and a correct answer on the ray at some D at least as large as the largest device x and at least zero. A stored zero must permit that query, even if the user chooses to write instead.

These hypotheses include the one-cell marker and the [four-site variation](../round5/REPORT.md). They exclude overlapping write groups with persistent activity on the faces, interception ahead of the beam, and devices that require only a local answer at the origin.

### What the leading edge reads

Take a paired probe arriving at even Q. Write f(x,y,t) for the free memory-plane field from the idle pair and h(x,y) = f(x,y,Q+x+y). Let e(x,y) be the upper-face bit at Q+x+y+1. The lower face gives the same bit. Then

    e(x,y) = h(x,y) OR e(x−1,y) OR e(x,y−1).

Before the line reaches a position the faces there are blank, and at its arrival the memory value is still the free value. Indeed the first possible face response is one tick after arrival, and neither it nor its influence can get ahead of the line. At the update producing e, the source contributes one, the two forward neighbours contribute zero, and the only other contributions are the three displayed bits. The total is between one and four, so the forcing is exactly their OR. The previous face bit is zero. Iteration gives the OR of h over the entire backward rectangle i ≤ x, j ≤ y. The lower and upper carriers translate as usual because at most one additional face neighbour changes an in-plane count of zero or two.

Consequently a zero answer at (D,0) forces h to vanish everywhere with y ≤ 0. Values with x > D already vanish by boundedness. A local zero at (0,0) alone would miss a seed at (1,0) in the interrogated phase.

### Why zero prevents the next one

The time parity x+y+z+t modulo two separates the cubic dynamics into two noninteracting parts. Only one is interrogated by an even paired line. Put

    h_n(x,y) = f(x,y,Q+x+y−2n),  n ≥ 0.

Suppose h_n vanishes on y ≤ 0. In the backward update from h_n to h_(n+1), the two neighbours in the negative coordinate directions are on h_n. The two positive neighbours are on h_(n+1). Descend in x from outside the bounded rectangle. At each site with y ≤ 0 the positive x neighbour is already zero. This leaves at most the positive y neighbour. One neighbour cannot force a bit, so h_(n+1) is zero there too. Induction reaches both original slices in the interrogated parity, since the probe started behind the device. The entire relevant idle state in y ≤ 0 was blank.

That half-plane stays blank in the interior during any isolated forward write pulse in this parity. At the first possible incursion across y = 0 a memory-plane site there can see only one interior neighbour. On a face, a second contribution could come from the source at k = t−u. But the neighbour across the boundary at y = 1 then has level k+1, ahead of the first possible face response, which lies at most at t−u−1. Thus the two contributions cannot coincide. The argument iterates from one clean operation to the next. The opposite parity cannot help. No later positive probe can return one on the original ray. This contradicts an independent 0 to 1 write.

This argument uses the travelling output requirement. It places no bound on the size of a finite memory-plane register. It does not prove impossibility for every local rule or for every apparatus on the cubic lattice.

## Construction with two added edges

Connect M reciprocally to (−1,−1,−3) and (1,1,−3). Keep all cubic edges. The two lower sites see levels −2 and +2. The apparatus changes adjacency at three sites, with no link longer than four cubic steps. The graph and the division by three are fixed once. There is no programmed update-time switch.

| Action | Input arrivals | Observable consequence |
|---|---|---|
| Clear and export | Upper line only at even T | Old bit m on the upper face at (D,0) at T+D+1. M clears by T+4 |
| Write v | Put S = T+13. Lower lines at S−2 and S+2 if v = 1, or S−2 and S+4 if v = 0 | M carries v from S+1 at even ticks |
| Read c | Matched upper and lower arrivals at Q+1−c for even Q | Both faces give vc at Q+1+D at (D,0). M recovers by Q+6 |

Use Q = T+26 and T+40, then the next T at T+54. Arbitrarily many further reads are possible with 14-tick nominal spacing and the next clear 14 ticks after the last nominal query. All positions and sampling times are independent of the history.

### Local counts and continuation

1. A single upper hit gives the old [clearing trajectory](../round3/REPORT.md#exact-evolution). For m = 1 it sends C(r−1) on the upper face and, from r = 3, C(r−2) on the memory plane, with r = t−T. For m = 0 neither appears. The lower sites see at most the one added neighbour. The old bit continues travelling after replacement. It is not erased globally.
2. The first lower line reaches the two added neighbours at S−4 and S. The second does so at S and S+4 for a one, or S+2 and S+6 for a zero. Only the one has a coincidence. The cleared centre sees two at S and switches on at S+1. Single contributions have no effect. Both lines cross the face origin on odd ticks while M is off, so they do not start a spurious reply. The closest two carrier levels are four apart, so their neighbour sets do not overlap in their plane.
3. During an ordinary read at actual arrival u the only extra contributions to M are single ones at u−2 and u+2. At both times its ordinary neighbour count is zero. At u+2 the active face segments, if present, are C(1), and the memory-plane neighbours of M are still zero. Thus the extra contributions do not affect the read. At u+1 a positive hit has two face neighbours at M, and at u+3 the returning origin has the two adjacent memory-plane cells. The usual paired solution recovers M. An odd arrival produces no face pulse.
4. At the two lower endpoints the in-plane count is zero or two. On a passing line's flanks a total of two, three or four always forces one. Elsewhere the face and M cannot together force an unintended one. The negative endpoint never sees a response segment and the positive endpoint sees one only when it is already on a flank of the lower carrier. Hence the feedback on the new edges leaves the lines unchanged.
5. Different event groups remain separated. Relative to an event arrival u its moving response trails its source by at most two k levels. Successive groups have at least nine levels between their closest source lines, and the two lines within a write have no response segments. The fixed edges see only the local contacts just described. After each read or write the appropriate idle code is restored before the next operation. This proves repetition, including the case when the old and new bits differ every time.

Within the restricted design that starts with a cleared, empty interior and adds only direct links from M to the source planes, one added link cannot work. M could see at most one neighbour and every other interior cell also sees at most one. This is a two-link minimum for that class only. It is not a minimality result for arbitrary devices.

### Comparison with a shorter command

A second design connects M to the upper origin and to the four lower sites (i,−i,−3) for i = −2,−1,0,1. One line at S suffices, upper for zero and lower for one. The aligned counts at M for upper only, lower only and paired arrivals are 1, 4, 5. They force 0, 1, 0 respectively, with the ordinary count zero at arrival. Each lower or upper endpoint still has only one extra neighbour. The only response at an endpoint is at the origin one tick after the incident line, on its flank. All other counts follow the same argument. This uses five edges in exchange for one fewer command line.

## Verification and limits

Run `python3 -I -B export.py` here and compare with [export.txt](export.txt). The [program](export.py) is standalone. One investigator developed the proof and checks independently of concurrent Claude research. No external replication or Lean check.

- On the unchanged graph all 512 active-parity seeds in a 3 by 3 memory square were tested. A scalar free-plane calculation and the rectangle OR matched both faces in 18,432 comparisons. Of the 512 seeds, 480 answered one at the origin, 504 at (3,0) and 511 at (3,3). Checking only the origin would have missed 24 signals that reached the axial detector.
- The old bit, two target bits and four query bits range independently over all 128 histories. The two-edge and five-edge designs each passed 256 old-bit exports, 256 independent writes and 512 query events. The old value is checked at distances 8 and 24. At distance 24 the write has already taken effect. Each query is checked on both faces at distances 0, 8 and 24. The marker is checked after loading and after each read. The unchanged control gets the same incoming lines as the two-edge design. It exports the first old bit and then stays cleared even for positive writes. Its transcript reports agreement with that failure prediction.
- For each graph 16,384 central slices agree with the geometric prediction and all 128 finite boxes reverse exactly. The bitwise calculation checks the 64 ordinary neighbourhoods, and the changed endpoints explicitly sum their neighbours in both directions. In the zero-edged square of radius 156, through tick 127 the square of radius 156−t is unaffected by the boundary. Any path into the extra links must first reach radius two by ordinary steps. The exterior beyond the five planes stays empty. Reversal checks the finite computation. The continuation argument above is on the infinite lattice.
- A separate sparse implementation uses finite lines, no walls and literal counting. Over both old bits, four edge subsets and four arrival shifts, only the two runs with both edges and exact positive timing loaded one. Moving the second line by a single tick either way lost the one. The two-tick delay is the intended zero code.

The finite device needs synchronised incoming signals and blank space for outgoing records. Their extent grows with the duration. Reading the exported bit here means specifying a physical field value at a receiving position. No absorbing observer, self-assembly of the extra edges, fault correction or selection of quantum theory is established. The strongest remaining cubic test is a bounded device that deliberately retains activity on the response faces between write pulses, then clears it before reading. Such a device would have to evade the half-plane argument without faking the downstream zero. No further round is launched.
