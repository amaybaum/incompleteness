# B. A second observer can act on a fresh specimen

## Result and limits

A reflected second installation gives an exact finite consumer even though only two of eight outgoing trains match the certified input format. Its physical response to a probe controls a fresh late-request instrument. With supplied calibration correlated with the hardware defect, both conditional hit fractions rise from 3/4 to 1. A separate small six-neighbor selector, proved from its two starting slices in Lean, already reaches (1,1) with clean supplied stock. These examples rule out any uniform strict gap on an operation class containing those preparations and inputs.

The long witness configures the response of a supplied spare during use. It spends a calibrated source copy, clock agreement, a prepared second installation, clean surroundings and external ports. The law propagates and uses the record. Acquiring the calibration relation from unknown hardware, manufacturing either installation, keeping the improvement after the response and repeating the loaded selector remain open. The two-use results below concern the unprobed pair only.

Sources are relative to ../../inputs. I used PROTOCOL.md, main/SM.md 106, 362, 401–405 and 417–433, main/ObservationCycle.lean (signals, quick_all, line_step, raw_line and observer), pc/SELECT.md and pc/BRIDGE.md and the declarations cited below. Those are source checks. Only Control.lean here was run. No invocation of upstream results as local proof dependencies.

## Exact model and direct test

Write w for z. On x+y=0 set the current to 3+(-1)^y d(w), elsewhere to 3. At an adjacent off-plane site the two neighbors on the plane cancel. At each plane site the four transverse neighbors give 12. For R(v)=floor((v+1)/3), R(-v)=-R(v) by checking residues mod 3. Therefore the displacement evolves by

    d_next(w) = R(d(w-1)+d(w+1)) - d_previous(w).

The signed lift is exact as long as all displacements are in [-3,3]. No reduction or saturation in the row. All logged unmodified row claims require this check on every slice up to the stated read. Sparse support increases at most one layer per step, with zero outside. Bounds (-1000,500), then (-1000,1000), are checks and never boundary conditions. For a finite experiment the two initial slices need only cover the backward cones, expanding by at most one site in graph distance per tick, of every read or intervention. The row identity uses a full alternating line. In a finite copy supply its intersection with those cones, including the background. A large periodic cube with no seam in those cones also suffices. No assumption of free infinite preparation is needed for the finite implication. Costs of that preparation remain.

Take the exact signals and oscillators of SM.md 417–429, T=0,1,2,3, m=0,1 for same and different. All eight input cases use initial times -41,-40, incoming lags 0,360+6m,500 and the first idle device at 0,30,31,35. Add the second idle device on the same signed plane, reflected coordinate u=-300-w, evaluated at time t+2. Thus its oscillators sit at -300,-330,-331,-335. These positions and phases do not depend on the message or T. model.py implements the definitions including f supported at 0,2,4,6 with values 1,-2,2,-1. In particular a pulse is a signed waveform on two slices, not just a timestamp.

For outgoing lag c in the first frame substitute -w=u+300. Its waveform becomes P_c(u,t-T-900) since 900 is even. With a further time-origin shift a it is (-1)^a times the pulse of lag c-a in that frame. An exact ordered triple requires a equal the first lag, second minus first 360 or 366, third minus first 500. All first lags are even, so there is no additional polarity error here. The successive gaps are (360,140), (480,122), (94,144), (214,126), ordered by early/late class T<2 or T>=2, then m. Only early m=0 works, with a=-12 and label 0. Control.lag_match proves the precise translation statement with the output table transcribed. Moving the receiver changes a common translation, possibly also a sign. It cannot repair the gaps. This is a refusal of the literal ordered code match alone.

## Real coupling

The discovery range and baseline were set in PLAN.md. design.py tested four receiver phases for a full mirror or just its first oscillator. The full phase-2 mirror had 19 common responses in the design window. VERIFY.md freezes three for separate checks. Time k below means absolute T+900+k. At x=y=0 the symbols are 3,4 for m=0,1.

| u | k | Hits on the eight launches |
|---|---|---|
| -4 | 430 | 4, always 3 |
| -4 | 626 | 8 |
| 26 | 716 | 8 |
| -4 | 848 | 8 |

All runs in extended_check.py equal the isolated sender plus idle mirror through absolute 741 including both known post-cycle slices. The mirror was beyond the entire checked first-run support. Its first deviation from the sum of the no-load solution and idle mirror is at u=-1, k=-25 early or 269 late. In action.log the first message difference in u=-12..40 is k=330 or 356, in u=0..40 it is 606 or 636, in u=30..35 it is 698 or 728. Removing either installation or both gives only 3 at all three frozen reads. The emitted pulses and their timings are essential physical inputs. Removing the receiver rear block changes early m=1 responses, yet leaves the late m=1 reads intact. Erasing the one displacement at k=626 can leave later readings unchanged. Some erasures lose the certified lift. Therefore these three snapshots do not constitute a causal chain of three independent bits.

A stronger causal check concerns actual paired states. For fixed T the *entire* message difference on T+360,+361 is confined to w=-10..2 (certificate.log). The rest, including the second apparatus, is exactly equal. Substitution of that retained region therefore changes the whole continuation to the other physical run by determinism. This is an upstream cut, including travelling data. At T+430,+431 replacing only w=-4 fails to change the calibrated decision. Replacing [-12,40] then is also insufficient uniformly (mediate.log). In particular the originally identical query is already disturbed. The first mismatch against no-query plus free query occurs at T+237 or T+367 (retained.log). My initial later-cut prediction was too strong.

At 740,741 diagnostic hybrid.py holds the first two emitted lags from m and substitutes the third from n, for all 16 cases. The three frozen responses and the probe below follow n. Both devices locally reset at 2000,2001 in these hybrids. This tests a bypass through the original data pulse. The received control in those hybrids follows the sender's last emitted lag. It does not establish a new memory of the first two lags in the receiver. Neither hybrid replacements nor erasures are claimed as the physical route.

## An actuator and a controlled instrument

The additional experiment was frozen in VERIFY.md after synthesis in probe_search.py. Use coordinates relative to O=(0,0,-327), write t=T+1650. A fresh binary probe q is a current increment at (-1,0,0) at t. The opposite x neighbor works by the same sum. At O, the displacement at t-1 and its two axial neighbors at t are respectively

| m | early | late |
|---|---|---|
| 0 | (0,0,0) | (0,0,0) |
| 1 | (-1,-1,-1) | (-1,-3,1) |

Thus the current at O at t+1 is 3+mq. This is an actual controlled response to new input after the rear contact. In particular the front-only control fails here even for the late class. The full loaded experiment below uses a fixed q=1. No external operator reads m.

Let hardware type h be a fair bit. At B=(1,1,0) install a period-four oscillator with displacement 1-h at t+1 and zero at t. Extend backwards by sign reversal every two ticks all the way to the initial slices. This locks its phase to the supplied reference T. Its neighbors lie on x+y=1 or 3. Old line contributions cancel there, and an isolated displacement of magnitude one adds no rounded signal. Before loading fresh data the joint evolution is exactly the row solution plus this independent oscillator. This assertion depends on the offset being at x+y=2. Other placements can feed back.

V1 is the successful physical layout. The following are single-site modular current additions, with all unspecified cells following the law. Fresh X,Y are fair and independent of all old conditions, j fair and independent after acquisition.

| Time | Positions | Increments |
|---|---|---|
| t-2 | (2,0,1), (1,1,-1) | -X, -Y |
| t | (1,0,2), (1,0,-2) | 1-j, j |
| t | (-1,0,0) | +1 |

Both data sites have x+y=2, distance four apart, with B displacement zero on that input slice. No neighbor sees two additions. The data have no effect at t-1 and reappear as +X,+Y at t. At P=(1,0,0) the t current remains 3. On t+1 its six neighbor displacements, in lexicographic order of the sites, are

    m, 0, Y j, X(1-j), 1-h, 0.

Indeed the two off-plane gates see X+1-j and Y+j with old contributions cancelling. The on-plane neighbor other than O receives no increment in its own neighborhood, and has zero displacement from the unprobed response. The penultimate site B sees at most one unit of data in its neighbors, and the remaining off-plane neighbor likewise. certificate.py checks all six values. At t+2 the single physical current at P is therefore

    3 + R(m+1-h+selected),   selected = X if j=0 else Y.

It is 3+selected on m=h and 3+m otherwise. Control.calibration proves the arithmetic implication. selector.py computes the full six-neighbor cones from t-3,t-2 through the read and one tick later. The long incoming boundary is exact integer computation plus the signed lift, without a Lean proof of those boundary values. A prior arrangement V0 had 52 formula failures in 128 trials. Placing additions next to the active plane had disturbed the previous calculation.

Scores use T uniform over four and all fresh data equally weighted per j. The symbols at P are 3,4. All trials contribute. In the clean calibrated run both earlier and later adjacent deadlines give (1/2,1/2).

| Equipment and signal | X hits | Y hits |
|---|---|---|
| Installed, m fixed zero | 24/32 | 24/32 |
| Informed, m=h | 32/32 | 32/32 |
| Same stock and time, independent fair m | 48/64 | 48/64 |
| Anticorrelated m | 16/32 | 16/32 |
| Informed, no probe or no first device or no second or front only | 24/32 | 24/32 |
| Informed, reference omitted or data omitted | 24/32 | 24/32 |
| Informed, original query omitted | 28/32 | 28/32 |

The conditional score on calibration matches is perfect. Mismatches give chance for each request. Omission diagnostics involve other trajectories, hence their separate physical counts (controls.log). The query omission is especially important. Late launches can still work. The stock-matched control keeps both marginals and destroys only the informative correlation. The informed launch explicitly supplies a copy of the defect as pulse timing. There is no acquisition of h from B in this construction. No outside message-dependent intervention follows loading. This is a transient calibration, with no demonstrated recovery of the off-plane load or internally manufactured spare.

## Reuse and waste

In the untouched pair both device neighborhoods w=-12..40 and u=-12..40 agree with idle at 2000,2001. The rest consists exactly of three rightward P_c(w,t-T), verified on both complete slices by action.py. The lags for early m=0,1 then late m=0,1 are (2068,2162,2306), (2068,2282,2644), (2094,2218,2336), (2094,2338,2674). Echoes first change the sender neighborhood at T+2024 or T+2050. Equal idle records therefore separate on enlarged access. For T=0 the site -100 at 2000 is 1 versus 3. The missing retained distinction is the outgoing train, which can physically return.

repeat.py checks all four spacings D=1260..1263, T,m and next message n. This covers all 64 ordered launch pairs including phases. It adds each next pulse on the paired state at T+D-300+c and one tick later near w=-100, a supplied two-slot input. The radius-five port check found no overlap. The isolated sender comparison recovers both reports and both pairs of complete after states, retaining the older pulses. Here are the coupled results. First reads are always 16/16 for each selected response, with 8/16 at the baseline. The second columns below use the same clock relative to T+D.

| D | second k=626 | 716 | 848 | locally idle both devices at D+2000,+2001 |
|---|---|---|---|---|
| 1260 | 10/16 | 8/16 | 8/16 | 6/16 |
| 1261 | 16/16 | 16/16 | 16/16 | 8/16 |
| 1262 | 10/16 | 10/16 | 8/16 | 4/16 |
| 1263 | 16/16 | 16/16 | 16/16 | 8/16 |

At D=1260 two trajectories lose certification after the reads, counted as unsuccessful reset. All other paired runs reach 3300. All 64 pass the other three idle checks in repeat.log. Odd spacing changes checkerboard sector. The recurrence at w,t uses only that same parity of w+t and each pulse occupies one parity. Odd spacing protects the selected second response against the old train in the opposite sector but does not clear the other sector.

reuse.py directly verifies two positive bounded constructions for all 16 cases each. At D=201 both trains are supplied initially and both devices are idle at 2016,2017. For D=1857 the first experiment is already read, both idle regions pass at 1816,1817, and a *fresh* second train is supplied at those times. The code also verifies an equivalent pair of single-current additions a and b-step({},a) for the two free train slices a,b, where the offset is computed from the supplied train alone. Both neighborhoods return exactly at 3824,3825. All three selected outputs work twice. These are alternating sectors of the same hardware, not demonstrated third use of one sector. Waste remains. There is no inference to unbounded repetitions.

## Small matched trial and the scope of the bound

Independently, take origin output with flat current 3 at time 0. Put offsets -X,-Y at (+2,0,0),(-2,0,0) on the previous slice, -1 at (1,1,0) and -2 at (0,0,2), otherwise 3. At time 1 after the update add -j at (1,1,0) and +j at (-1,-1,0). These are external input ports. The updates yield two unit-threshold tests and a bias. At time 2 the origin's six neighbors have displacements X(1-j), Yj and one fixed 1, otherwise zero. At time 3 answer 3 or 4 at the origin. Control.perfect proves the exact update from these two slices for all eight cases with a physical command. No axioms reported. This simple circuit needs neither previous training nor the long relay.

selector.log checks deadlines 1..5. For each law and tick the read symbols are its undisturbed current and the next symbol modulo q. Rounded q=8 gets (1,1) at 3 and chance each at the other four deadlines. Removing the bias gives chance each throughout. On the same simple cubic graph with the same offsets reduced modulo 2, the additive update gives chance each throughout, producing a parity response at 3. The additive q=8 comparison on the identical alphabet, geometry and offsets gives zero hits at 3, with the responses outside its answer symbols, and zero again at 5. A fixed time programmed in advance is essential. In the long experiment all deadlines are physical offsets from the supplied launch T, with the same read cell and response for every T. Each T can also be fixed separately with the indicated absolute clock. No internal extraction of that clock is claimed.

For arbitrary fixed additive binary apparatus the graph update and prescribed additions preserve an affine data row at every fixed deadline. If the X coefficient vanishes the X score is 1/2, otherwise X flips the Y reply and the Y score is 1/2. This argument, as in pc/SELECT.md, covers any fixed finite team, tape, prior independent stock, recirculation and feedback made of those updates. It applies to mandatory binary currents. Dropping failures from the denominator, externally choosing a graph or interpreting a transcript as a wider response are different experiments. Any restriction on the rounded world intended to force a strict gap must at least exclude the small supplied preparation or its interfaces. The result gives no such gap with free preparation. Nor does it establish that a given reachable class can supply those patterns.

The small construction extends to arbitrarily many finite independent prepared tests by separating the translates of their finite cones. A simple physical tape is also available in flat stock. At sites (4i,0,0) place a displacement 0 or 1 on one slice and zero on the other. Every neighbor sees at most one unit, so each mark evolves by sign reversal every two steps indefinitely on that stock, reading the original current every four ticks. This supports arbitrarily many classical labels with an external clock and clean isolation. It supplies neither a moving head nor routing from arbitrary labels to a single selector. For finite horizons reserve disjoint cones if the tape and selectors coexist. No extrapolation of the relay to a growing circuit is used.

## Substitution and reconstruction

For the restricted V1 fresh test, conditional on a fixed T, the joint table of (X,Y,h,m) just before j and the declared available phase determine the one-use answer kernel. Equal tables, jointly with any retained passive reference, remain equal under either deterministic branch and after normalization of equal positive weights. This is the elementary factorization in the spirit of pc/BRIDGE.md, a paper replacement for this menu only. A branch that can affect the apparatus requires a new proof. A table of the data alone loses calibration. Equal marginals of h,m, including in the independent and calibrated cases, are insufficient. Even two calibrated histories with m=h=0 and m=h=1, same X,Y and T, agree on both ordinary answers but separate at O on t+1. At the earlier joint reset access to the outgoing train similarly invalidates substitution by idle hardware. Neither argument imports a general reachable-joint theorem.

| Source declaration checked by inspection | Consequence |
|---|---|
| main/CellsTwo.lean blank_everywhere, two_or_three, three_numbers | Open. A finite prepared classical conditional response does not furnish Common, the reversible contact on all auxiliary extensions required for StrongLink, or ThreeEven. No derivation of the state space. |
| CellsTwo two_facts_rules, two_facts_covert | CountAlike and NoCovert remain open. In particular, ignoring train differences would lose a future distinction. |
| main/PairFlowEquivalence.lean qm_iff_derivedOI_pairFlowSourced | DerivedOI and PairFlowSourced remain open. A clocked physical selector gives neither the required translation and exchanges nor every real-time transport flow. |
| main/DenseInstrumentBridge.lean denseFiniteQM_of_denseControl | Open. No common action on auxiliaries, DenseUnitaryControl or KrausSoundExt. Exact scores in a finite test do not give density or instrument soundness. |

## Reproduction and error record

Run from this directory with Python 3.12 and Lean 4.33.0 on PATH. Use `sha256sum -c SHA256SUMS` and `python3 -B replay.py`. A smaller selective replay can use `python3 -B certificate.py`, `python3 -B reuse.py` and `lean Control.lean`. Reproduction uses core Lean and Python standard library only. The .log files are original outputs. The verifier compares fresh outputs, leaving the packet unchanged. Discovery, verification and later diagnostics were separate stages, not held-out random samples or an independent implementation. Files with finite cone verification all share the row code. A second implementation is desirable.

The original check.py loses the missing-sender case at a boundary. extended.py differs from model.py only by extending +500 to +1000. extended_check.py reports the later controls. The first repeat_fail.py attempt failed indexing the second phase. repeat.py reduces it mod 4 and includes the old outgoing train in the isolated-sender state. The first certificate_fail.py used a mistaken neighbor order in an assertion. The successful check uses lexicographic order from ball. Neither fix changes the field update. The original failures are replayable. Some unread slots in action.log precede the diagnostic cut and some follow a lift failure. None is positive evidence. The cap covers this packet's local work only.

## Resources

The initial timed computations, including original failures and Lean, used about 17.4 CPU seconds. A complete local replay used another 17.3 CPU seconds. Allowing for text inspection, file handling and sealing gives an estimated 37 CPU seconds total, conservatively charge 40. No large sweeps, network, project builds or repository operations. The first packet took about 11 active minutes ending before 18:29:30 UTC. Text sources and logs only.
