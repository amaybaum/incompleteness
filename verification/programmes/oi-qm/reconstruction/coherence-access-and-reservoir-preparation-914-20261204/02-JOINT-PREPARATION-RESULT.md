# What feedback loading predicts for the two leftmost traps

Endres et al. physically concentrated atoms at the left end of an array of 100 tweezers. With accurate imaging and lossless transport, the first two sites end occupied whenever at least two atoms are present, wherever they started. Over the 50 ms rearrangement interval, the independently calibrated **stationary-trap** lifetime gives a background-only pair survival benchmark of 0.9840 under independent losses. The single-atom calibration leaves room for shared losses. Actual moving-pair survival and readout errors remain unresolved for the two initial-image strata below. The experiment establishes a classical preparation control. A transfer from the packed sites to successive signed native reads still needs a physical mechanism. [Endres et al., main text, p. 2][main] · [SI §§1.1–1.3][sequence] · [SI §2.6][lifetime] · [Accepted #1059 plan][plan]

## Measured inputs and the spatial observable

The first fluorescence image records individual trap occupancies after the rubidium cloud disperses. Its 20 ms exposure begins 128 ms into the sequence. A computer applies pre-calibrated site thresholds, switches off traps classified empty and sends a waveform to the acousto-optic deflector. The bright traps move left in order during a 3 ms sweep. Image acquisition, transfer, computation, motion and the buffer before the second exposure together take about 50 ms. The second 20 ms image records the packed array. The full experimental cycle is 200 ms. This order matters because the controller can act on the first record. [Main text, Fig. 1][fig1] · [SI §§1.2–1.3 and Fig. S1A,C][sequence] · [Fig. 3C][fig3]

| Quantity | Evidence and use |
| --- | --- |
| Initial stock and positions | For the Fig. 3 measurements, Fig. S1B gives the distribution of the initial *count*, summarized as $59\pm5$. Fig. 3A gives site marginals near 0.6. Fig. 3B shows the decay of the initial filled-prefix probability, described in the text by $p^N$. These summaries leave the joint law of the 100-site images and the weights of particular transport routes undetermined. [Main text, p. 2][main] · [Fig. 3A,B][fig3] · [Fig. S1B][sequence] |
| Retention and transport | Per-trap retention versus hold time was fitted to an exponential in separate calibration measurements. For the Fig. 3 setting, the mean lifetime was 6.2 s. The quoted 11.6 s average concerns optimal conditions. Fig. S2 measures individual losses by distance traveled **in the Fig. 3 dataset itself**. Using its points to calibrate transport and then checking the prediction on Fig. 3 would reuse final observations. [SI §2.6][lifetime] · [SI §1.3 and Fig. S2][transport] |
| Imaging | Fig. S1C shows threshold separation for one trap. The paper describes per-trap calibration of regions and thresholds. The simultaneous false-bright, false-dark and missing-read probabilities for the candidate sources and final targets in each stratum are unspecified. [SI §§1.2–1.3 and Fig. S1C][sequence] |

Fix traps 1 and 2, counting from the left. The red $N=2$ observable in Fig. 3B is their joint bright event in the final image. Its point lies near unity. The paper reports a mean occupation of $0.988(3)$ over the first **40** traps and prefix successes $p_{30}=0.75(1)$ and $p_{50}=0.53(1)$. These are distinct observations. On common images, a defect in the first pair contributes at least one vacancy to the first 40. Taking the reported mean at its central value gives only $P(11)\ge 1-40(1-0.988)=0.52$ from that mean alone. The 30-site success event is contained in the two-site event, giving the stronger empirical comparison $p_2\ge p_{30}$ on the Fig. 3B ensemble. Neither calculation gives an exact pair frequency or a confidence limit for all initiated cycles. [Main text, p. 2][main] · [Fig. 3A,B and caption][fig3]

Fig. 3B describes rearranging all loaded traps into the largest possible array. A recorded failure to fill the prefix belongs in its denominator, including a shot with too few atoms. The caption gives 68% intervals. The integer counts linking initiated cycles, usable initial images, final images and both stratum-specific pair outcomes are unspecified in the report and supplement. Movie S1 illustrates consecutive image pairs without identifying that sequence as the full Fig. 3 cohort. The plot provides an observed spatial comparison. An independent, failure-inclusive numerical check on these strata would require the matched denominator and losses. [Fig. 3B][fig3] · [SI §4, Movie S1 description][movies]

## Prediction from the input image

Write $X\in\{0,1\}^{100}$ for the true initial occupancy, $M=\sum_jX_j$ for its stock, and $D$ for the first image classification. First take $D=X$ and a ready controller. If $j_i$ is the position of the $i$th occupied trap, it moves $j_i-i$ lattice spacings to target $i$. For final **true** occupancies $(V_1,V_2)$ the ideal sorter sends $M=0$ to $00$, $M=1$ to $10$, and $M\ge2$ to $11$. Thus the marginal rates are $P(M\ge1)$ and $P(M\ge2)$ and the coincidence is $P(M\ge2)$. This sums the weights of whole incoming configurations. The two marginals differ by $P(M=1)$. Even with routing errors and losses, two true final atoms require at least two true inputs during this one-pass protocol. [Main text, rearrangement procedure][main] · [SI §1.3][sequence]

With accurately identified sources, allow route-dependent losses. For a given input $x$ with enough stock let $s_i(x)$ be the probability that candidate $i$ reaches its site and remains there to the final read. Let $c(x)$ be the probability both do so, conditional on the same input and settings. With $\mu$ the joint law of $X$ in this comparison,

$$
a_i=\sum_{x:M(x)\ge i}\mu(x)s_i(x),\qquad
w_{\rm trap}=\sum_{x:M(x)\ge2}\mu(x)c(x).
$$

The true pair probabilities in order $00,10,01,11$ are $(1-a_1-a_2+w_{\rm trap},\,a_1-w_{\rm trap},\,a_2-w_{\rm trap},\,w_{\rm trap})$. Within each eligible input, adding the two marginal failure probabilities bounds the probability of either failure. This gives the sharp interval

$$
\max(0,s_1+s_2-1)\le c\le\min(s_1,s_2).
$$

Sum these endpoints with the same stock weights to bound the joint. No product of site-loading rates or uniform distribution over compatible images is needed. For scale, on the *initial-image ensemble*, a mean count of approximately 59 in 100 traps gives the loose bound $P(\sum_jD_j\ge2)\gtrsim 58/99$ from $\sum_jD_j\le 1+99\,\mathbf 1_{\{\sum_jD_j\ge2\}}$. The histogram in S1B concentrates much more tightly around 59. Its rounded summary supplies neither an exact low-stock count nor a confidence bound on unobserved attempts. [Fig. S1B and SI §1.1][sequence]

Two initial-image strata isolate different uses of the same controller. All other images, including shortages, and missing first images retain their own weights in the unconditional comparison.

| Initial image | Predicted ideal pair | What limits the physical prediction |
| --- | --- | --- |
| A. Traps 1 and 2 bright, other sites unrestricted | $11$, with displacements $(0,0)$ | Both selected traps are already in position. The selected pair must survive the interval and both images must be reliable. |
| B. Traps 1 through 4 dark, dark, bright, bright, other sites unrestricted | $11$, with displacements $(2,2)$ | Sources 3 and 4 move into targets 1 and 2. The two moving paths add a possible loss absent in the zero-displacement comparison. |

For each stratum assume for a benchmark that the indicated two atoms are present, both are routed, imaging is exact, and each has the common *conditional* background-only retention $q=\exp(-0.050/6.2)=0.991968$. The sharp pair interval becomes $[2q-1,q]=[0.983936,0.991968]$. Disjoint losses attain the lower endpoint. Independent losses give $q^2=0.984000$. A common loss that removes both atoms with probability $1-q$ attains the upper endpoint while preserving both single-site rates. If the same marginal holds for every sufficient-stock configuration, the unconditional true coincidence lies in $[g(2q-1),gq]$, where $g=P(M\ge2)$, and conditional independence gives $gq^2$. Fig. 3B's lifetime theory curve uses the independent-loss scaling $\exp(-Nt_r/\tau)$ and its combined curve also includes initial stock. The calibrated array-average stationary lifetime sets a background scale. Matched survival and joint errors for the two actual routes remain unknown. [Fig. 3B][fig3] · [Fig. S2][transport] · [SI §2.6][lifetime]

Independence at fixed route and settings would require $c=s_1s_2$ there. Evidence for that equality would be joint survival of two known sources with the matched timing and routes, on observations independent of the target check, with joint readout errors accounted for. Averaging $s_1s_2$ over stock, routes or fluctuating apparatus conditions can itself correlate the two successes. For either stratum with marginals $a,b$ and joint $w$ on common binary histories, $P(V_2=1\mid V_1=1)=w/a$ when $a>0$. Equal marginals in two strata would still allow different conditional histories. The source supports the same **ideal** output in A and B and provides no stratum-specific empirical success fraction for this test. [Fig. 3 and caption][fig3] · [SI §§1.1–1.3][sequence] · [Fig. S2][transport]

## Which weights the apparatus supplies

On each initiated attempt let $z_0$ include the stock, trap and cooling fields, camera, controller, clock, memory and their environment. Let $I(d,dz_1\mid z_0)$ produce the initial image and actual state after that acquisition. The controller selects its physical action $A(d)$ from its record. Let $T(dz_2\mid z_1,A(d))$ include transport, loss and the remaining resources, and $J(f\mid z_2)$ the final image or failure record. For an incoming law $\lambda$ given the declared prior evidence, the complete observed law is

$$
P_\lambda(d,f)=\int\lambda(dz_0)\, I(d,dz_1\mid z_0)\,
 T(dz_2\mid z_1,A(d))\, J(f\mid z_2).
$$

Each stage retains missing, unavailable, aborted or partially read branches. The record distinguishes an observed empty trap from an unread trap. With $n$ declared attempts, $k$ confirmed bright pairs and $m$ unresolved attempts, $k/n$ is the recorded-success fraction. Assuming reliable conclusive classifications, the true pair fraction lies between $k/n$ and $(k+m)/n$. Site misclassification needs its own response model. The denominator for a conditional comparison is the number with the specified *first* image, including their later failures. Averaging conditional results requires the stratum frequencies plus every complementary or missing-image branch.

The measured first image causes a change in the subsequent trap field. Conditioning on A or B groups trials by the image already acquired. The mixture weights come from the incoming physical ensemble, with unresolved detector or loss weights carried in the kernels. Sampling a stipulated distribution or adding a random seed would supply another weighted input. In a complete deterministic model with record map $L$, a point input $\delta_z$ gives the point output $\delta_{L(z)}$. If every such input in a class is admitted, a common finite-record law across them requires a constant record map. The ideal sorter achieves this for the pair on the sufficient-stock class. One initial atom gives a different output, $10$. The measurements establish concentration under the reported operating conditions. Equilibration to a common nondegenerate law across upstream preparations would need a further argument. [Fig. 1][fig1] · [Fig. 3][fig3]

The finite reservoir also matters on reuse. Fig. 4C counts success on **any** of several attempts within one load, and Fig. 4B,D track replenishment until surplus atoms run out. Each attempt starts with the remaining atoms, recorded history and spent resources. [Fig. 4B–D][fig4]

## From a spatial pair to two native contacts

Keep the reviewed side-six update $F(x,y)=(Ax-y,x)$ over $\mathbb F_3$ and the origin reads at ticks 1 and 2. In its exhibited mode $u_t(i)=v_{p(i)+t}h(i)$ with parity labels modulo two, the read pair is $(v_1,v_0)$. One mathematical encoding would give $|v_1|=V_1$, $|v_0|=V_2$. A physical realization would have to write the first and second site states into the corresponding two-sector incoming field before tick 1, retain the second input through tick 2, encode a sign on every nonzero amplitude, and deliver both signed reads at a registered clock to a ready memory. An image-controlled writer would have to carry its own image errors as well. **The first missing native link is the physical transfer from the packed traps to those two sector amplitudes.** The experiment measures spatial presence. Its records supply neither that transfer nor a conditional distribution of native signs. [Reviewed mode and passive reads][native] · [Endres et al., physical contact in Fig. 1][fig1]

For ideal passive reads write $r_i=P(Y_i\ne0)$ and $w=P(Y_1\ne0,Y_2\ne0)$. Equality $r_1=r_2=r$ requires evidence such as stationarity of the incoming native law. Invariance under both independent sector sign reversals, conditional on the admissible prior evidence, would share the double-nonzero weight equally among the four signs. The reviewed controls already give two stationary, separately sign-invariant preparations at $r=1/2$. Both read marginals in each are $(1/2,1/4,1/4)$ in the order $0,+,-$. For $w=0$, the two statuses always differ and $P(Y_2\ne0\mid Y_1\ne0)=0$. For $w=1/2$, the statuses always match and this conditional probability is 1. Their ordered laws have disjoint support. An imported pair-survival or sign law would choose among possibilities by assumption. [Reviewed same-marginal controls and sign orbits][native]

For actual contacts the observer needs the full signed, failure-inclusive table. If $\nu$ were the law after physical loading into the native sectors, the weight of records $R_1,R_2$ would be $\int\nu(dz)\,K_1(R_1,dz'\mid z)\,K_2(R_2,dz''\mid z',R_1)$, summed over outgoing states. Keep timing, readiness, retained $0,+,-$, missing signals, write or retention failures, omissions and stops through the common horizon. The second contact uses the state and inventory left by the first. If the first interaction spends or disturbs a resource, omitting it defines another setting. A marginal in the omit setting cannot replace a conditional on the first record in the read setting. [Reviewed physical-contact and omission law][contacts]

The external apparatus establishes feedback control of unsigned occupancy and an independently calibrated background-loss scale. Its actual pair law still depends on the incoming stock, joint survival and imaging. The native joint weight $w$ remains free within the reviewed family, and a specifically quantum detection law has no support from this loading comparison. BORN-SEL computations C1 and C2 remain deferred. Physical measurement sourcing remains **NOT PASSED**. [Accepted plan and stopping point][plan] · [Owner execution decision][owner]

[main]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1.pdf#page=2
[fig1]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1.pdf#page=5
[fig3]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1.pdf#page=7
[fig4]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1.pdf#page=8
[sequence]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1_Supplemental.pdf#page=3
[transport]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1_Supplemental.pdf#page=4
[lifetime]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1_Supplemental.pdf#page=6
[movies]: https://eapg.mit.edu/wp-content/uploads/2018/01/Atom_Array_science.aah3752.full-1_Supplemental.pdf#page=9
[native]: https://github.com/amaybaum/incompleteness/blob/d9583622604780fcd1f4531cbdcb5a5b61c7aadb/verification/programmes/oi-qm/reconstruction/future-record-and-sign-symmetry-914-20261204/02-PROBABILITY-SELECTION-RESULT.md#exact-family-for-passive-reads
[contacts]: https://github.com/amaybaum/incompleteness/blob/d9583622604780fcd1f4531cbdcb5a5b61c7aadb/verification/programmes/oi-qm/reconstruction/future-record-and-sign-symmetry-914-20261204/02-PROBABILITY-SELECTION-RESULT.md#complete-contacts-failures-and-omission
[plan]: https://github.com/amaybaum/incompleteness/blob/269bb87e3b6557e868e2f03f6f3d9bd22a5c4523/verification/programmes/oi-qm/reconstruction/coherence-access-and-reservoir-preparation-914-20261204/02-JOINT-PREPARATION-PLAN.md#one-experimentally-documented-preparation
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7411013703
