# B follow-up. Raw replay and a serial pair with a preloaded second device

## Finding

A first answer can operate a second, independently programmed two-input selector in the same q=8 field. All 128 combinations of hardware type and two input triples produce the first selected bit at tick 4 and the conjunction of the two selected bits at tick 6, both as raw 3 or 4. The entire two-slice backward cone for the last two updates contains the first history only through that first answer. Clamping it to either bit changes the second answer accordingly.

There are two different mechanisms for the first stage. With both stages closed, every input is encoded at launch. With the first live stage from Front.lean, the second needs no injection and the first retains its useful record control. The latter also permits the two requests to be made freely after their respective data, **in reverse order**. The closed and live systems differ on a critical control. Fixing the reader to 3 still succeeds in the closed version. Only the live version here defeats every constant setting of that reader. The constructive results are about supplied hardware and timed experiments. No resetting, independent preparation of a missing part, manufacturing, or arbitrary closed chain follows.

The parent handoff manifest admin/dfs.sha256 in ../.. passed sha256sum -c --quiet. See PLAN.md for exact source names inspected. The raw implementations use no writer code. The tests reproduce the writer's results and extend them. The search history, predicted failure cases and timing of verification choices are in PLAN.md, CLOSED.md and VERIFY.md.

## Coordinates and schedules

Write X,Y,Z for positive Cartesian unit vectors, O=(0,0,0), E=2Z, L=Z. For data bits a,b and request i write p=a if i=0, b otherwise. For second data x,y and request j let r be the selected bit, s the other. Let e be X or Y according to j, f the other unit vector. The hardware bit h and the six input bits are independent and fair. X and Y here denote geometric directions. All initial sites default to raw 3. Signed entries below are additions modulo eight. Propagate both raw slices by

    next = ((sum of six current neighbors + 1) div 3 - previous) mod 8.

**First option, closed.** On -2 place +2 at -4Z, +a at -2X, +b at -2Y, -3 at -2Z minus twice the direction selected by i, and -1 at each of -2X-Y-Z and -X-2Y-Z. On -1 place +h at -Z and -1 at both X-2Z and Y-2Z. No later external input.

**First option, live.** On -2 place +2 at -4Z. On -1 place +h at -Z and -1 at both X-2Z and -X-2Z. After the update making tick 0, the reader at -2Z is raw 2+h. Now add -a and -b at -2X,-2Y. After the update making tick 2 add 1 at -Z minus the direction selected by i. No later external input. The earlier measurement and the additions share a tick but occupy distinct cells and the additions are independent of h. There is no h-dependent external actuator.

**Second, identical in both options.** On -2 place -x at E+2X, -y at E+2Y, +1 at E+X+Y and +4 at E+3e+f. These are four distinct cells, also disjoint from first-stage supply. This is the entire second launch. The +4 command changes which of two cells has representative 7. No joint function of the data and command is precomputed. First score at O on 4, then at E on 6, raw 3 and 4. Score 3+p and 3+pr respectively. The second target is a physical controlled use of the first response. If scored instead as a fresh request for r alone, its hits are 3/4 on each request since the first bit suppresses half of the requested ones. No conditioning or dropping of zero pilots.

A deployment with two late requests follows exactly from the live schedule. The second command at time -2 appears in the tick 0 update only as minus four at the same site, equal to plus four modulo eight. Remove it initially and add +4 at that site at t=0. From then on all states agree. Give the second data at -2, second request at 0, first data at 0 and first request at 2. Each request can be chosen after its own data. This is not an adaptive second request after the first answer. The completely programmed pair needs no later input. mixed.py also checks the weaker variant moving the second data to +x,+y at 0, which then forfeits a late second choice.

## Why the response is mediated

All displacements in the following complete cut are zero except as specified. For fixed x,y,j this form is identical in both systems and all 16 first launches.

| Time and region about E | Displacement |
|---|---|
| 3, graph radius 1 | 1-r at E+e |
| 4, graph radius 2 | p at O, 1 at both E+e+Z and E+e-Z, s at E+2f |

These are precisely the past and current domains sufficient to compute E at 6. Thus arbitrary first-history variation with identical p cannot change this response. An intervention at O on 4 to bit z gives the same calculation with p replaced by z. At 5 the chosen gate E+e receives two units and subtracts 1-r, giving r. The other horizontal gate sees at most one unit and the two negative horizontal gates see none. The upper gate sees one and stays flat. The lower gate L sees 1+z and has displacement z. At 6 E has displacement floor((r+z+1)/3)=rz. This test excludes any hidden additional input **to this last cut**. It does not imply earlier microscopic separation, reset or a global extension theorem. A reader seeing E+2f on 4 still learns the unselected bit. In particular two histories with p=1, x=1, j=0 and different y have the same recorded replies and separate on this enlarged menu.

strong.py and independence.py check all closed launches, and mixed.py checks all corresponding live launches. On either schedule both forced values z work over the full 128 assignments apiece. In the comparison with second hardware absent, strong.py finds second-dependent sites inside the first backward cone at t=0, on its outer face. The other tested first-cone currents for ticks 1 through 4 coincide. A claim of completely disjoint earlier cones would be too strong.

### Physical removal and fixed responses

Reader controls replace only the raw current at -2Z on 0. Each entry counts errors among 128 for the first and second target. Invalid symbols are included. These particular controls have no invalid replies.

| Raw constant | Closed first, last | Live first, last |
|---|---|---|
| 0 or 1 | 64,32 | 48,24 |
| 2 | 32,16 | 32,16 |
| 3 | 0,0 | 32,16 |
| 4 | 32,16 | 32,16 |
| 5, 6 or 7 | 48,24 | 56,28 |

Removing either -1 reader support or both gives 32,16 in both versions. Removing the -4Z preparation gives 32,16 closed but 0,0 live. In particular the brake is dispensable for this live task. Removing the second +1 pedestal, command, or both data in the closed pair leaves the first answer perfect but gives respectively 16,32,32 final errors. This places the contribution of the record and the supplied second equipment on separate controls.

## Independent reproduction of the live system

replay.cpp and raw.hpp use raw dense L1 balls and direct six-neighbor indexing. For final time H=4+2k and center 2kZ the exact domains are radii H+1 on -1 and H on -2, then H-t at t. The code initializes an extra older shell and uses wider reruns for sensitivity and the shorter words. No reflecting, periodic or imposed boundary update. Every site needed in one step has all its neighbors in the previous domain. The same geometry includes all earlier output cells. For the 16 closed and 16 live single launches all eleven recorded currents match the specified local values. Live constant clamps at displacements -3 through 4 give per-request hits out of eight

    (6,4) (6,4) (6,6) (6,6) (6,6) (4,5) (4,5) (4,5).

Removing either supporting point or both, or moving the positive-x support to -6Y gives (6,6). Inversion gives (4,4). The separate no-brake case gives (8,8).

Test numbers in replay.log correspond to 0 live two-tick memory, 1 preloaded data with live requests, 2 closed first and preloaded next data with an external second request, 3 older +2 drive both stages, 4 closed first then +2, 5 old +2 first then preloaded data. Link 9 means untouched. Cases 0 and 1 give the complete prefix conjunction for all 16,128,1024,8192 words including h at lengths one through four. Both forced-link controls pass on all length-two trials. Cases 2 and 4 pass at length two. Cases 3 and 5 already give 24 and 16 errors of 128 on the natural second read, in agreement with chain.log. These earlier failures concern those particular arrangements. The new positive layout is different. The sampled words do not replace the general induction in Front.train. That source and Front.fromLaunch were inspected, not rebuilt here.

### All changed settings

Settings are a slice, site and one of seven nonzero modular increments. Each is applied independently of h,a,b,i to the live single deployment. A perfect setting passes all 16 launches. Invalid symbols earn zero.

| Slice | Radius | Settings | Perfect | Hits (i=0, i=1) | Invalid (i=0, i=1) |
|---|---|---|---|---|---|
| -2 | 4 | 903 | 543 | 6039,6039 | 32,34 |
| -1 | 5 | 1617 | 1168 | 11543,11520 | 109,115 |

All histograms and totals agree with pipeline.log. Over an equal mixture of settings, A=17582/20160 and B=17559/20160. The worst perturbation, plus six on (-1,-1,-1) at tick -1, misses all 16. This is sensitivity in a known finite cone, not a noise-tolerance theorem.

## Search record and adverse cases

pilot.cpp attempted demand rails directly on the oldest slice. A -1 at the negative selected horizontal offset from L, with the second data at negative horizontal positions, altered the first reply on 48/128 and failed the second on 24/128. The same marks work with an external unit demand at 4. A lone second mark without that demand fails 8/32.

marker.cpp examined 1,806 positions, times and increments for a command-dependent single marker. The only success has negative second data coordinates -2X+E and -2Y+E, and +4 at E-3e+f on -2. pair.py and detail.py reran without cached states. Both outputs and both imposed binary links pass, yet even when O is clamped to 4 and r=0 the L gate takes 3 in 48 and 4 in 16 cases. A first-history effect bypasses the imposed link inside this instrument. It does not alter the binary endpoint in these cases. The rotated and compensated positive layout reported above was designed to repair this weakness.

program.cpp tests 16 signs and includes 861 candidate fixed modifications per orientation 0 and 3. Its orientation bits respectively set the x and y data directions positive and the two marker transverse directions negative. Orientation 3 and the +1 compensator at (1,1,2) pass the six-neighbor and terminal tests. The program's original 'strict' column asks for the ordinary live rail and data layout. That stronger literal comparison fails. The actual entire two-slice cut given above is different and physically sufficient. Only the rows explicitly saying 'comp' refer to the added compensator in program.log. The named remove, link, P clamp and mode diagnostics there belong to the weaker negative orientation. For link offsets outside 0,1 that script displays errors against a numerical product, which is not a binary task. No claim relies on them. The controls for the recommended layout are in strong.log and mixed.log.

A third closed stage is not justified by repeating the marker. program.log shows failures at lengths 3 and 4 with the weaker design. For the strong start, continuation.cpp tested four third placements. Even the placement retaining both earlier answers made 384 third errors of 1,024. Reuse by mere translation remains unsupported.

A separate simpler geometry in collide.cpp places two identical closed selectors related by inversion about L. Both simultaneous raw answers at 4, and their AND at L at 5, pass on all 256 launches. Clamping either input to either bit works on every launch. A single independent mark -q at E on -2 in lieu of the second selector gives the corresponding controlled response at L on 32/32. The reflected pair with parallel horizontal directions also preserves both early answers but gives 48 wrong conjunctions. continuation.cpp locates the failure. Additional side input 1 at tick 4 and only one true reply produces a false positive. With inversion all these side sums vanish. This is a parallel combination, separate from the serial result.

## Formal scope and map to the physical law

Batch.lean was locally checked with Lean 4.33.0. Batch.pair, Batch.lastCone and their Batch.Mixed counterparts certify the complete two-output equality and the two-slice cone table of the **packed** computations. Batch.Mixed.ports certifies the relevant original values at the live data and demand ports and the reader value. Those computations report propext only. Batch.terminal, with no reported axioms, proves the raw last-gate arithmetic for arbitrary selected, other and link bits in the frame aligned to the selected axis. No imported Mathlib or declarations from the writer. The following transfer to arbitrary raw sites in the required cones is a paper proof, not a further Lean theorem.

1. Coordinates are shifted by (8,8,8). The flattened index is x+32y+1024z, so its stencil is plus or minus 1,32,1024. The radius-seven ball about shifted E contains all needed inputs for 6 and contains the radius-five ball for 4. All coordinates lie strictly between 0 and 32. No index collision, zero guard, coordinate borrow across a face, or truncated subtraction arises there.
2. Let D=65536 and U=(D^128-1)/(D-1). A packed integer encodes 128 coefficients in base D. U has all units. For k=1,2,4,8,16,32,64 the integer D^k U/(D^k+1) has alternating blocks of k zeros and k ones, low block zero. This follows by pairing each run of k units with the one shifted by k and multiplying the first runs by D^k. The seven columns enumerate j,y,x,i,b,a,h from fastest to slowest. Lookup at each supplied site thus yields the raw code in each lane. In the live version the ports are raw 3 before adding offsets, so adding or subtracting a unit bit there cannot carry across lanes.
3. The six raw symbols and extra 1 give lane sums m in 1..43. Multiplication by 171 leaves every field below D. The quotient floor(171m/512) is floor(m/3) because 171/512 = 1/3 + 1/1536 and 43/1536 < 1/3. Dividing the whole word by 512 then masking by 127U keeps exactly these seven low bits per lane. Any bits from the next lane start at bit 7 and vanish. Adding 8U then subtracting the old packed word cannot borrow or carry across lane boundaries. Masking by 7U is the raw remainder modulo eight. This proves compatibility at every required update by induction.
4. Unit-lane masks, conjunctions and complements carry no information between lanes. The two disjoint products in pick never sum above one in a lane. The checked equalities therefore give all 128 raw answers and the complete final cut stated here. An alternative early script, Parallel.lean, has only the closed endpoint check.

There is no formal claim of calibration necessity, natural formation, contextual extension, a state-space classification or a quantum control principle. The isolated cut discharges the concrete deterministic two-step substitution needed by this pair. Other continuations, especially access to discarded cells, require their own test.

## Replay and limitations

From this directory put Lean 4.33.0, a C++20 g++ compiler and Python 3.12 on PATH. Use `sha256sum --quiet -c SHA256SUMS` and `python3 -B check.py`. This compiles into a temporary directory, reruns all main checks and compares the stored logs. For a small decisive subset use `python3 -B strong.py`, `python3 -B independence.py`, `python3 -B mixed.py` and `lean Batch.lean`. strong.py and mixed.py use a direct six-neighbor dictionary on every site of the relevant dense cone. The hardware code is independent of the writer's sparse update. These two Python scripts share a domain helper. The C++ checks share raw.hpp. The checks are exact finite calculations and do not estimate the prevalence of these launches.

The exploratory Lean files Pilot, ConePilot and PackedPilot test one launch each. Probe intentionally checks some unavailable names and emits errors. They are kept separately from the decisive proof. Batch.log predates the mixed declarations. Mixed.log retains timing, and reran.log has the same six declarations without that footer. The original replay wrapper check_fail.py failed only on this text difference after all numeric checks passed. Saved timing tabs have been normalized to spaces. The C++ unbraced display loop originally caused a compiler indentation warning. Its following newline call was moved to a separate line and replayed.

For clarity the original failed name probe is saved as Probe.lean.txt. It is a diagnostic, excluded from proof replay. Timed commands used about 51.2 CPU seconds across compilation, exploratory checks, Lean and both replays. Charge 54 seconds conservatively including text inspection and sealing. About twelve active minutes. No changes outside this packet.
