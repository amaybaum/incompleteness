# What counts as a physical reply in the binary wave?

**Depth B.** With a common physical switch, the best summed accuracy is $3/2$ in the installation class below, even with an arbitrarily wide intermediate display. Change the duty to driving at least three of four switches correctly and both accuracies reach one. All four switches act and pass their individual settings downstream. The law does not combine their votes into a single correct act. This distinction survives arbitrarily long delays.

## 1. Identify the action before the trial

Use the cubic scalar binary sum from the first return. Each tick replaces the previous and current slices by the current and the exclusive or of the previous with the six-neighbour sum. The observer, installation, incoming request and subsequent use all obey this update. Draw independent fair X and Y and an independent late command R, requesting X at zero and Y at one. Fix independent random seeds, including prior installation choices. I allow arbitrary functions of the datum $(X,Y)$ in the initial specimen for the upper bound. Every initial slot must have the form $h(X,Y)+g(R)$ after fixing the seeds, with addition modulo two. This allows fixed programmes and separately supplied command schedules. A joint preparation already evaluating a command against the actual datum breaks this assumption. Separate source and command slots with jointly independent apparatus suffice. The physical constructions use just one initial raw current for each of X, Y and R.

An actuator can have any fixed sets of output sites and times for each side. A successful act excites at least one slot on the correct side and none on the wrong side. Activation on both sides or an invalid trace loses. Extra duties can be imposed. This covers a pair of signalling rails. A fixed raw digit also qualifies by taking the two opposite contrasts with its two values. The slots can be those of the last consumer, with arbitrary waves, feedback, prepositioned apparatus and recovery before then. There is no uniform bound on their number or time. A missing act loses. Nothing here assumes a finite certificate of perpetual silence.

I prove the upper bound under a weaker condition. Each successful act must have *some* raw binary effect, possibly after further lawful evolution, which is absent on every successful opposite act. Allow a different witness for every success and even any fixed affine contrast of finitely many raw slots. This allowance is an upper estimate. Constructing a particular test from available apparatus remains a physical problem. The condition is appropriate if a report must drive a definite common lever or send a signal exclusive to one answer. Raw distinguishability of whole trajectories alone would be insufficient.

### The four-trial test

Compare two data values at both commands using the same installed strategy and seeds. On each initial slot the four bits have even parity. The common update preserves this at every site and tick by addition. Every fixed affine contrast therefore has even parity too. If the required answers have odd parity, exactly one answer is in the minority. Its witness would have to be one there and zero on the other three. Thus at least one trial fails. This argument includes a controller carried by the waves. Choosing a different test for each minority event does not help since any one chosen test has a trace on all four arms.

Holding Y fixed and varying X and R gives the four desired digits $0,Y,1,Y$, of odd parity. Applying the test for both Y values counts at least two losses in eight cases, so **$A+B\le3/2$**. Averaging independent seeds leaves the bound unchanged. It is a mean bound, thus also excludes a uniformly better guarantee. A postselected accuracy without its unconditional yield cannot improve this score.

Even allowing one reply to mean complete silence and the other any activity on a fixed display gives the same numerical bound for raw affine launches. The set of silent inputs is an affine solution set, possibly empty. Its size on the eight inputs is 0, 1, 2, 4 or 8. Matching the desired silence set of size four with at most one error requires size four and then exact equality. This is impossible. The desired set contains precisely three or one of the four inputs at each fixed Y, whereas an affine set intersects such a plane in zero, one, two or four points. Choose the plane with three. This argument needs the raw affine hypothesis.

Two useful exact criteria follow.

* If the result must be perfect, every pair of data rows has the same change of answer on changing command. The table must have the form $f(X,Y)+g(R)$. This characterizes abstract perfect service if all corresponding effects are granted. It does not grant an initial copy of f or a physical read.
* With only raw truth digits or affine encodings, take any four inputs $0,u,v,u+v$ in the three-bit cube. Again every physical contrast has even parity. The result F must obey $F(u+v)=F(u)+F(v)+F(0)$. Thus the **only** perfect common actions are affine. The next installation realizes all sixteen affine tables.

An address supplied by the command can decide which of two already live receivers is graded. Equally, a time label can tell the auditor which slot to accept. These violate the common-effect assumption if the other channel keeps transmitting. A real latch that suppresses all wrong-side signals at its own output would itself face the four-trial test. Nonlinear classifications of large patterns, arbitrary stopping conventions and a changing definition of which body counts are not excluded by this proof. Their physical use must be specified.

## 2. Sufficiency with real actuator sites

Let T be a power of two at least eight and let $L=T+6$. Put X at $(0,0,0)$, Y at $(0,8,0)$ and R at $(0,4,8)$. All unmentioned slots including the previous slice are zero. Fix the pair of ports before the trial. For the chosen linear part use both $(x,y,z)$ and $(-x,y,z)$ from this table.

| Linear part | $(x,y,z)$ |
|---|---|
| zero | $(L+1,0,0)$ |
| X | $(L,0,0)$ |
| Y | $(L,8,0)$ |
| R | $(L,4,8)$ |
| X plus Y | $(L-4,4,0)$ |
| X plus R | $(T,0,6)$ |
| Y plus R | $(T,8,6)$ |
| X plus Y plus R | $(T,4,2)$ |

At tick L both sites receive the indicated linear part. For the constant term b put one prepared current at $((2b-1)x,y,z+L)$. It complements exactly one port, making the positive-x current the required result and the negative-x current its complement. The two sites one further step outward along x receive the same respective bits a tick later.

To verify these claims, every contributing displacement has length exactly the tick. No earlier act occurs. At first arrival only shortest paths count. Their multinomial number is odd exactly when adding the absolute coordinate displacements in binary has no carry. This follows by expanding the power of a sum in characteristic two, assigning each binary power to one direction. The table has disjoint nonzero binary places T, 4, 2 or a grouping of them. Omitted inputs are farther away. The next step adds one to an even x displacement and preserves oddness. The separate complement pulse satisfies the same check.

Installation is allowed to designate a pair of sites and preload a constant independently of the data and command. Requiring exactly the same two raw sites and time for every possible programme could preclude even the separate optima. Initial offsets alone cannot change the coefficients of the truth. Here installing X or Y gives the respective individual optimum one and the other score one half. This attains the bound.

For this table and the next installation, commit the full distance-three current fronts of both data sources at tick three, except that any path reserved solely for audit can be omitted. Each truth path to a nominated act or relay is shortest and crosses this cut. In particular there is already an exact axial copy of each digit. The request cannot yet reach the cut. Its arrival at the readers is late, with a distant independent initial seed as in the first return. This is not fresh randomness generated inside a deterministic universe. No later access to the specimen can help on the nominated paths. In the table reserve the negative z axis of each data source for audit. At distance t at tick t it carries just its original digit and cannot influence the output after departing. Use the same external grading boundary as in the first return. The current signals, timing and programme are physical. No external interpretation is credited as an additional internal gate.

## 3. The sharp boundary for a group of devices

Require at least k of N fixed physical acts to be correct, with $N/2<k\le N$. Test the same individual standard as in §1, counting failures. For either fixed Y there are at most $3N$ successes in the four trials combined. If $4k>3N$ at least one trial falls short. Hence again $A+B\le3/2$. This remains true under arbitrary correlations among devices and as N grows.

At or below three quarters the four actual votes

$$
X,\quad X+R,\quad Y,\quad 1+Y+R
$$

have exactly three correct on every input. For R zero the last two are opposite. For R one the first two are opposite. Repeat the four types as evenly as possible for N acts. At most $\lceil N/4\rceil$ are wrong on any input, so $\lfloor3N/4\rfloor$ correct are guaranteed. This is a physical task of setting a prescribed number of switches. If an additional consumer needs one unambiguous answer from the group, it faces §1 again.

### One request pulse, two data sites, four votes in one display

The basic example has $C=4$, $T=8$ and $L=14$. More generally C and T are powers of two with $C\ge4$ and $T\ge2C$. Set $L=T+2C-2$. Put the two data currents at $(0,s,0)$ for $s=0,2C$ and the single command current at $(0,C,C)$. Denote the respective data by d and the outward y directions by $\epsilon=-1,+1$. At each data source put two additional ready currents at z equal to minus one and minus three, with the same x and y. The first meter receives d while returning a one at tick one. The pair at the source returns to $(0,d)$ at tick four by the axial calculation in the first account. Later interaction between the lanes is allowed. There is no claim of permanent restoration.

Use these fixed sites for $j=0,\ldots,C-1$ with $z_j=2j$ and $x_j=L-z_j$.

| Role | Site | Time |
|---|---|---|
| Programme slot | $(x_j,s,-x_j)$ | initial |
| Actuator rail | $(x_j,s,z_j)$ | L |
| Recipient | $(x_j,s+\epsilon,z_j)$ | $L+1$ |

Choose desired constant offsets $c_j$ separately in each lane. Put $c_j+c_{j+1}$ in programme slot j with $c_C=0$. The resulting current on both the rail and its recipient is

$$
d+c_j+\mathbf 1_{z_j\ge C} R.
$$

Here is the propagation check.

* The datum has displacement magnitudes $(x_j,0,z_j)$. L has all binary places $2,4,\ldots,C$ set, so no carry occurs. At $z_j<C$ the command is too far away. Otherwise its displacement is $(x_j,C,z_j-C)$, again with no carry.
* Slot i contributes to rail j precisely for $i\ge j$. In that case the magnitudes are $(z_i-z_j,0,L-(z_i-z_j))$ and have disjoint binary places. For $i<j$ the path is longer. Thus the programme telescopes to $c_j$. The opposite lane's programme and data cannot arrive in time. Neither can the negative-z meters.
* At the recipient increase the y displacement by one, preserving disjointness. All effective inputs from the other neighbours vanish at the preceding tick. Any shortest alternative would subtract one from a positive even x or z displacement, leaving an odd component and an odd y component. The past slot is still quiet. The recipient therefore copies the actual act. Changing a single offset by the prescribed programme changes its designated act and relay, with the others fixed. Complementary swaps exchange the two acts of a pair.

Use consecutive pairs of rails with opposite offsets. For C equal to four the offsets in the X lane are 0,1,0,1 and in the Y lane 0,1,1,0. The first rail of each pair signals a vote of one. This physically gives the four votes above. Removing all programme pulses makes the two rails in each pair identical and invalid. In the general array each lane has $C/4$ pairs of each command dependence. Taking $C\ge4N$ allows N acts of any one type, or any desired mixture, in one fixed world. The installation predeclares its N pairs. Other slots still evolve. Choosing all X or all Y attains the strict-threshold bound and both individual optima separately. A fixed list of differently wired actuators need not allow such changes.

For this array reserve the negative x direction for the isolated truth copies. The outward y axis of each data source gives a further physical copy at every tick through use. The act depends on the committed front as specified in §2. The separate copies do not substitute for that causal test. The raw four-switch display already has a majority, but its count or majority has not been computed in another physical register. Scoring the group is a different contract from installing that final reader.

For a longer chain multiply the coordinates of the data, request, programme and actuator sites by a power of two a. Keep the two meter offsets unscaled. Starting at tick $aL$ follow the outward y direction by one site per tick for $0\le i<2a$. All contributing initial displacement components were even before scaling. Adding i in y cannot cause a carry. An alternative last step again introduces overlap with the low nonzero bits of i. The previous site is thus read on each further step. This extends the actual use window without selecting a lucky time. A torus of side $16aL+32$ suffices, with $a=1$ for the basic installations. It costs two bits per site and all prepared slots, including idle space and byproducts. No origin of this readiness or unlimited reuse is inferred.

## 4. Rechecks and limits

The earlier nonlinear selector uses the wider eleven-channel law. I rechecked its backwards cones. In particular the extra substitution pulse at Q could geometrically reach one other neighbour of the actuator by tick T. That displacement has one horizontal and $T-1$ vertical steps, hence T shortest paths, an even count. The other inputs really are unchanged. On launch blocking the vertical audit copy is lost as stated in the first return. The original current at $T+2$ supplies the truth even on that arm. The controlled product in the nonlinear law makes the four-trial argument fail. Its clean switch cannot be attributed to the scalar sum.

The scalar addressed example in the first return earns physical delivery to both mailboxes. The marker does not gate data. In particular $P_2$ for $T=4$ is a real copy beyond the stated strict cut $i<T-2$ and should not be counted as a second use certified by that cut. The single-pair table bound in that account granted a possibly unbuildable nonlinear table. The present common-action bound instead requires an exclusive physical consequence and allows arbitrary display size. Neither establishes which read convention an inhabitant must have.

**Verification scope.** Actuate proves preservation for arbitrary finite neighbour lists, the implication from fixed output slots, the four-corner criterion for abstract effects, the necessary unary decomposition on an affine input cube, the per-rectangle and two-row threshold counts and the four-vote arithmetic. The physical installations, silence variant and interpretation remain paper arguments. The standalone Python control checks all 52 affine silence sets, all sixteen affine actions at T equal to eight, both display sizes in its output, programme substitutions, the scaled path parities, the finite counts and an independent backward calculation of the vector controls. These are checks of the stated families only. No physical necessity of the action convention, stock or threshold follows.
