# C · Which parts of a history can an interferometer discard?

OE-WP2-20270101-01 v1 · #2162 · Conditional research, independent AI first return

**Result.** The same two arm channels can give opposite port contrasts. Even the two one-shot port histograms together can miss a correlation of the two clicks. In this specified device one stored marker moment beyond mass suffices for path observations. Two more moments are needed for the full delayed marker menu, in the linear sense below. A filtered preparation really can lose an environmental correlation if the dump stays isolated and the replacement ends at the filter. Reusing the replaced implementation can defeat that conclusion. A positive wave model with an additional event and memory law matches all these accessible records.

## 1. One apparatus and its boundaries

I assume the following finite quantum instrument. It is a proposed realization of the public benchmark. No installation, emission fidelity, calibration or experiment is certified here.

* Each attempted slot starts with exactly one photon in input port 0. A fixed balanced splitter produces $(|0\rangle+|1\rangle)/\sqrt{2}$. The two-state marker starts the first slot in $m_0=|0\rangle$. A second photon is fresh and independent, the marker is the same stored object. A passive spectator bit can be prepared with other registers, carried by identity and read in its stored basis. Keep every joint weight with this bit. No arbitrary quantum joint tester is needed for the measured examples.
* A command sets arm openings $a,b\in\{0,1\}$ just after the splitter, a bypass, mark or mark-and-undo mode, and phase $z$ on the unit circle. The checked dial positions are $1,-1,i,-i$. The analytic scan assumes the same calibrated phase law between them. Path 0 transmits unchanged. Path 1 applies $U=I,R,R^{-1}R$ respectively, then phase $z$. Here $R=\begin{pmatrix}c&-s\\s&c\end{pmatrix}$, $c=3/5,\ s=4/5$. Undo is the physical reverse interaction on the **same** marker in the same arm before recombination. Bypasses use the same elapsed time. No extra mark survives in a drive, clock, environment or controller.
* A sign $\sigma=+1$ is standard. A coherent implementation swap replaces the arm's amplitude by $\sigma U$ with $\sigma=-1$, leaving the dial, other arm and detector labels fixed. This tests a supplied physical path control at the original calibration.
* An ideal closed mask absorbs the blocked component before the contact. Absorbers are sinks and the marker on that component stays unchanged. Open-arm propagation does not change when the other arm closes. The final balanced splitter reads the symmetric and antisymmetric modes $x=\pm1$. A photon at either output produces its particular click with efficiency $\eta=4/5$. Otherwise its port is deposited incoherently in an unread dump. The sole visible timeout $F$ at the fixed deadline also includes mask absorption. No dark events, double reports, early timing clues, latency variation or counter backaction on later slots. Only reported clicks and timeouts return. The hidden port in a dump is an explicit microscopic assumption.
* One controller keeps command and outcome records, phase reference, clock and remaining slots. At a deadline it may terminate, perform one terminal delayed projective marker read in X, Y, Z or the E basis below, or, with a slot left, continue including after $F$. The read can depend on the earlier record. It ends marker use. The slot schedule is emission, mask, contact with optional inverse, phase, recombination, fixed readout deadline. No intervening probes inside that sequence. At most two incident photons, one marker, two contacts per slot counting the inverse, no free retries. Free waiting on the stored systems is identity. The fresh-marker calculation tests a separate reset law.

Exposed settings, deadlines, preparation flags, records and reference labels index the descriptions throughout. A physical replacement is compared at the same public command. If the changed implementation is labelled for the user, that label itself distinguishes the alternatives. An installed resource or time difference likewise defeats menu equality.

## 2. The supplied law at the cuts

Write $\rho$ for the incoming subnormalized marker in any fixed public and spectator block. The source contributes $|+\rangle\langle+|\otimes\rho$ after the splitter. The transmitted part just after the mask has path blocks $(a,b)^T(a,b)\otimes\rho/2$. The missing mass is in the absorber branches. Just before recombination the transmitted blocks are

$$
\frac12\begin{pmatrix}D_0&\bar z W^\dagger\\zW&D_1\end{pmatrix},
\quad D_0=a\rho,\quad D_1=bU\rho U^\dagger,\quad W=ab\sigma U\rho .
$$

For the earlier contact cut set $z=1$ and use the accumulated arm operator there. Recombination gives the unnormalized port operator $K_x=(aI+xbz\sigma U)/2$. The physical branches on the stored marker are

$$
B_x=\eta K_x\rho K_x^\dagger,\qquad
B_F=(1-(a+b)/2)\rho+(1-\eta)\sum_x K_x\rho K_x^\dagger .
$$

In particular $\sum_x K_x\rho K_x^\dagger=(D_0+D_1)/2$. All branch traces sum to incoming mass. The weight of delayed result $Q$ on branch $j$ is $\mathrm{tr}(Q B_j)$, with $Q=I$ for no sort. For a second slot apply its same branch map directly to $B_j$, preserving the prefix record. All operators tensor with identity on a spectator. The controller can select later operations from the earlier visible record only. A positive branch divided by its trace is the reachable posterior by that physical procedure. A zero trace is a zero positive operator and has no conditional distribution.

**What is assumed about histories.** For a closed segment with consecutive maps $A,B$, insertion of any orthonormal basis gives $\langle f|BA|u\rangle=\sum_k\langle f|B|k\rangle\langle k|A|u\rangle$. The marker index and all returning records must pass through the cut. This is matrix composition for a supplied coherent realization. Squaring the summands first inserts dephasing. On arm 1 the two X components of $Rm_0$ sum back to the same vector and the inverse gives Z-plus with probability 1. Discarding an actual intervening X result instead gives $1201/1250$ after the inverse. This latter number is a diagnostic for a changed process. It is not an allowed passive cut. Orthogonal dump records add as probabilities for the allowed reads. Forgetting which record occurred cannot turn that sum into a coherent one.

## 3. Calibration and predictions

Singles fix the incident convention. One open arm gives $1/5,1/5,3/5$ for $+, -, F$. Both closed give $0,0,1$. With arm 1 alone a click leaves $m_1=Rm_0=(c,s)^T$ with X and Z moments $24/25,-7/25$. The real rotation form and the same action on all later marker inputs are supplied. A single output ray does not specify this extension or the arm phase. Set phase 1 by the constructive unmarked port. It gives $4/5,0,1/5$. The standard marked origin gives $16/25,4/25,1/5$, fixing the positive sign within the two-sign family. A replacement thereafter cannot recalibrate that origin.

For two open arms with standard marking, the unsorted click weight per incident photon is $\eta(1+xc\,\mathrm{Re}\,z)/2$. Undo restores the coefficient 1 in place of $c$ only if every independent path mark has been removed. A surviving record with orthogonal arm states would give coefficient zero on tracing it out. At the opposite phase the two click rates exchange. The timeout rate remains $1/5$.

The E sort projects onto $(m_0+t m_1)/\sqrt{2(1+tc)}$, $t=\pm1$. For a delayed read in this basis,

$$
p(x,t)=\eta(1+tc)(1+xt\,\mathrm{Re}\,z)/4,\qquad
p(F,t)=(1-\eta)(1+tc)/2 .
$$

Thus $p(t)=(1+tc)/2$ and $p(x\mid t,\text{click})=(1+xt\,\mathrm{Re}\,z)/2$. Summation over $t$ restores every earlier frequency. At phase 1 the two off-group click rates are exactly zero. Sorting changes no earlier record.

**Withheld quadrature.** At $i$ the unsorted ports each weigh $2/5$. Sorting instead by Y gives $p(x,t)=\eta(1+xts)/4$, hence $9/25$ for each equal pair, $1/25$ for each unequal pair and $1/10$ for each $(F,t)$. At $-i$ the association reverses. An ignored timeout conceals evidence. At $i$, $p(F,X+)=37/250$ since the stored marker given timeout is the equal mixture of $m_0,m_1$ projectors.

**Withheld reuse.** Do not read the marker between photons. In the Y eigenbasis, $R$ has eigenvalues $c-iys$, $y=\pm1$. For $z=h+ij$ the two open-arm marked click factors at fixed $y$ are $\eta[1+x(ch+ysj)]/2$ and timeout contributes $1-\eta$. Each initial diagonal weight is $1/2$. Multiplying factors for the **same** $y$ and summing gives the following incident-pair probabilities at $i,i$, with a second attempt on every branch.

| First then second | + | − | F |
|---|---:|---:|---:|
| + | 164/625 | 36/625 | 2/25 |
| − | 36/625 | 164/625 | 2/25 |
| F | 2/25 | 2/25 | 1/25 |

At $i,-i$ exchange the two click columns. On two clicks the conditional equal-port probability is $41/50$ at $i,i$ and $9/50$ at $i,-i$. With fresh markers it is $1/2$ at either pair. The $i,i$ equal-click event weighs $328/625$ on reuse versus $200/625$ on reset. Every one-slot port histogram in these tests agrees between those models.

A further delayed prediction tests the retained state. At $i,i$, $K_-K_+=(I+R^2)/4=cR/2$, so the $+,-$ branch has conditional X-plus probability $49/50$. The **joint** $+,-,X+$ probability is $882/15625$. A retained random Y eigenvalue with the marker treated as diagonal in Y gives only $18/625$ for that same record. A path-only simulator needs a further rule to predict this sort.

## 4. What each substitution must preserve

### C0 and C1 · Replacing an arm

For any operator $U$ and any spectator, conjugation by $U\otimes I$ equals conjugation by $-U\otimes I$. A sign multiplying the entire closed experiment likewise cancels in every branch, including loss. A sign on only one controlled arm negates $W$. With both arms open at the marked origin $p(+)$ becomes $4/25$ instead of $16/25$. The bypass case exchanges $4/5$ and zero. There is no inference from a channel interface to coherent control.

C0 retains only the two isolated contributions and the same failure convention. An exclusive-path sum predicts $2/5$ per click at the marked origin. In fact

$$
p(x,Q)=\frac{\eta}{4}\left[\mathrm{tr}\big(Q(D_0+D_1)\big)+2x\,\mathrm{Re}\big(z\,\mathrm{tr}(QW)\big)\right].
$$

Thus exclusive addition works for an effect at a fixed setting exactly when the real cross contribution vanishes. It works uniformly over phase for that effect exactly when its complex coefficient vanishes. Orthogonal persistent records and block-diagonal effects suffice. An accidental zero at $i$ for unsorted counts does not cover the Y sort or reuse.

C1 adds the cross coefficient for each independent measured effect. The port difference divided by $\eta$ at $1,i$ reads its real and negative imaginary parts. This is a post-prediction reconstruction check. Neither withheld setting was needed for the forward calculation. For an unrestricted unknown complex coefficient these two independent real projections are necessary and sufficient over the scan, one real projection at a single phase. Indeed changing only the imaginary part leaves the origin unchanged. Within the installed menu the two Y groups at phase 1 have the same individual-arm weights and real contrast, then opposite contrasts at $i$. In the calibrated real two-sign family one nonzero contrast fixes the missing bit. With zero coefficient no sign is needed for that effect.

For delayed marker access take $I$ and the three positive Pauli effects. They span the Hermitian tests, so their complex coefficients determine $W$ and every branch operator together with the arm and absorption data. This is a sufficiency claim for the given instrument. No claim that all these entries vary independently for one known rotation. In a common dilation one must keep the interfering overlap including ancillary states. Separate arm channels do not supply it.

### C2 and C3 · Replacing a preparation

At a slot boundary, write $(m,X,Y,Z)$ for the mass and three unnormalized marker moments per accessible label. They are read by counting the two outcomes of the indicated terminal probes across trials. The predictor for path access alone, C2, uses $(m,Y)$. All permitted port operators are diagonal in the same Y basis. Thus each diagonal weight $(m+yY)/2$ simply multiplies by the corresponding nonnegative branch factor, including the mask and loss terms. No discarded entry feeds it. The next $i$ click contrast is $\eta sY$ for standard marking, so even with fixed mass the moment cannot generally be dropped. If marker reading is disabled throughout, the same contrast measures Y indirectly when one slot remains. With no future probes beyond completed counts only their weights remain relevant.

With delayed X, Y and Z available, C3 retains all four numbers per label. They recover $\rho=(mI+X\sigma_x+Y\sigma_y+Z\sigma_z)/2$. For example the positive and negative marked clicks at phase 1 both have normalized $Y=0$ but opposite X moments $\pm4/5$. Comparing normalized marker payloads alone loses that distinction. The normalized payloads from the bypass, phase 1 plus, phase 1 minus and $i$ plus have determinant $32/25$ as rows in the order shown. Hence four independent linear weights including mass are necessary for a common linear description on their span with all these terminal reads. This rank statement factors out the prefix labels. It does not count bits, bound arbitrary encodings or assert that two differently labelled preparations are equal joint records.

For either stated menu, positive updates stay in the reachable class by appending the physical action. The moment formulas prove equal output coordinates branch by branch. With common resources and clock, choices are identical. Induction on remaining slots therefore preserves the full labelled record distribution even when the next action depends on the earlier record. The mathematical recurrence extends if the same instrument is stipulated at every later step. The physical benchmark here ends after two slots.

A local match can still fail with a reference. As a preparation control retain a passive bit equal to the first $i$ click or its complement, with a common flag on failure. On the click subensemble the bit is fair in each case and the unlabelled marker is the same. The incident weight of bit-plus and delayed Y-plus is $9/25$ versus $1/25$. The bit is initialized at the cut and then evolves by identity. If the earlier port is also read the different bit correlation is already visible there. Joint data must travel with the preparation.

### H · Actual loss of a microscopic correlation under a paid filter

This additional check distinguishes marker preparation from replacing a recurring implementation. Supply opposite arm signs **in the preparation slot alone** at $i$, with one common public instruction and no accessible label of the internal realization. The filter physically retires the marker on either click, reports the click and terminates. Only on timeout is the marker delivered. No dump or sign setting can return. This is a restricted preparation service on the same device. If those isolation or termination conditions cannot be implemented the witness is unavailable.

Both preparations reject $2/5$ at each port and deliver mass $1/5$. On the delivered branch both have C3 vector $(1/5,12/125,0,9/125)$, with identical clock, failure flag and any common independent spectator. Yet the microscopic event “timeout, hidden dump port plus and Y-plus on the stored marker” has incident weight $9/100$ versus $1/100$. This is a joint event of a stipulated physical dump block and a commuting marker projection. Its hidden component is not an allowed probe. Summing the two dump ports gives the same $1/10$ for the visible timeout and Y-plus. The bypass control is different even visibly, giving $p(F,X+)=1/10$ against $37/250$ for marking. Direct supply of $m_0$ has unit yield and conditional X-plus probability $1/2$. The filtered marked preparation has yield $1/5$ and conditional X-plus probability $37/50$. Conditioning cannot make the two services interchangeable.

With the same subsequent hardware and menu either delivered marker can replace the other, including in the second use. Three boundaries matter.

* Permit continuing after a reported plus instead of retiring it. The two implementations now give equal prefix mass $2/5$ at identical exposed settings and opposite normalized Y moments $\pm4/5$. This directly witnesses the missing C2 moment when only mass is retained. A standard second $i$ click plus makes the joint weight $164/625$ versus $36/625$.
* Let the sign recur in the second slot after timeout. At phase 1 the joint timeout-then-plus weights become $16/125$ versus $4/125$. The next operation has changed.
* Expose the sign, dump or a surviving correlated register and equality must include it. H does not show compression of openly labelled histories or equality of the unfiltered instruments.

### Operation context

For memoryless channels, equality on joint inputs with identity spectators survives serial composition and parallel tensoring by linearity. For observed instruments each visible branch needs its own equality including the posterior, failure, free evolution and timing. A physical memory must be included in the joint state with a common initial condition and common branch maps on every reachable history. These conditions suffice by composing branch maps, also for repeated uses and separate parallel copies with independent hardware. A shared memory between nominal copies requires the actual joint map. Isolated equality alone is silent about that case. This apparatus tests serial reuse. Parallel hardware and arbitrary entangled references enter the algebraic controls only. No indistinguishability is asserted after coherent embedding of a mere channel.

## 5. Positive wave test and limits of the result

A positive classical simulation can carry a normalized two-component complex field $v$ and nonnegative ensemble weights. Use the same splitter, masks, phases and real rotation. The output fields are $K_xv$. A common single-event sampler chooses absorption with probability $1-(a+b)/2$ or one of the two ports with probabilities $\|K_xv\|^2$. On absorption retain $v$. On a nonzero selected port retain $K_xv/\|K_xv\|$, reporting that port with probability $\eta$ and otherwise the same timeout. Sample the delayed analyzer with weights $\|Qv\|^2$ for the projectors above. No setting depends on an inaccessible record. Once a port has updated the field its hidden label is never fed back. A mixture of these fields represents $\rho=\mathbb E[vv^\dagger]$ with the appropriate branch masses. Multiplication by the sampling probability cancels each normalization denominator and gives exactly the three displayed branch maps. This proves agreement for the whole declared external menu including delayed choices, the passive bit, the filter and reuse.

This competitor supplies common event selection and persistent field update in addition to wave propagation. Ordinary intensities predict neither the exclusive clicks nor their later conditional memory by themselves. Two independent triggers on a fixed quadrature field, each with marginal $2/5$, predict double clicks of $4/25$ against zero. The positive sampler is a mathematical mechanism with matched external access. Its internal coordination, single-photon sourcing and timing have no demonstrated hardware realization here. No conclusion excludes all classical mechanisms.

The first missing premise for transfer is an actual common coherent implementation including its phase, retained carriers and record dynamics. Linear complex composition and the quadratic detector law were supplied. Neither follows from discarding an alternative or from substitution of reduced states. A device without these path controls has no obligation to exhibit the sign test. No link to another apparatus, universal phase scale, probability selection, three-path law or paused comparison is claimed.

## Evidence and reproducibility

I am an AI lead. My inputs were the screened C brief, design, public scope extract, common protocol and source manifest, and the supplied #2089 HISTORIES.md at 5f4f2856f33b39883ebae7c83616a6425119ca92. I saw its prior delayed-sort, reuse and sign formulas before testing. I received design admission and no other lead's scientific return. No external lookup or private comparison. The reserved settings are model predictions without refitting. I claim no blind data or independent rediscovery of those formulas.

PLAN.md precedes the first calculation. FOLLOWUP.md records the later targeted checks. Run Python 3 with assertions enabled using the following command.

    python3 -I -B check.py

Compare standard output with results.json. Exact rational propagation in moments is checked against independently propagated real field quadratures, with all terminal projectors. The checks cover 96 one-slot settings, 144 conditional second maps, all 96 common continuations of H, and the reported controls. The first grid passed. The first dephasing diagnostic evaluated Z-plus at the intermediate cut only. The retained check also evaluates it after the inverse, where comparison with undo is appropriate. Resolution, rank and counterexamples are exact in this finite model. Claims over the analytic scan and adaptive choices use the derivations above. There is no formal proof assistant result, empirical validation or independent scientific review in this return.
