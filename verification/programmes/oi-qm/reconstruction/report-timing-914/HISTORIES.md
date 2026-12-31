# Can one state at the probe choice account for all later readings?

[Registered comparison](SCOPE.md) · [Transfer and signed histories](RESULT.md) · [Physical service](SERVICE.md)

**Goal link (§A.47).** For #914 row 20 and #1723, could limiting the reader's access suffice to explain a common description by quantum histories? Test the later choices on the same preparation and identify the remaining requirements of the Feynman prescription.

**The nine-step obstruction survives even complete suppression of report timing and gain.** The reason is already visible on repeats at dose 10. Allowing movement over the full ladder admits one common intermediate state for the settled two-write projection. Including the gain answer or its high-polarity act then defeats every common-row law even on that ladder. These conclusions concern the mapping below.

## 1 · What first-hit saturation requires

Use one incident density operator $\rho$, orthogonal arm projections $\Pi_i$, $\Pi_M=\sum_{i\in M}\Pi_i$ and mask-independent linear propagation $U_\sigma$ for each sign. A fixed later request partitions first hits into outcomes $r$ with positive effects $E_r$ common across masks. Their sum is the same first-hit effect for every later request. Include all faults in the appropriate alternatives. As in the [fixed-effect comparison](../readiness-transfer-914/ACCESS.md#L121-L135), take the raw rate

$$
p_M(F=1,r)=\operatorname{Tr}(E_r U_\sigma\Pi_M\rho\Pi_M U_\sigma^\dagger).
$$

Keep the transmitted branch unnormalised and all rejected and other outcomes in the total. Single and pair terms exhaust the expansion. Cancellation follows. Actual apertures, markers, other outputs, loads or controls can change the propagation or what the later effects see. The physical circuit supplies no general justification for this map.

At positive sign stack the Hilbert–Schmidt components $E_r^{1/2}U_+\Pi_i\rho^{1/2}$ into a vector $v_i$ for each arm. Put $v=\sum_i v_i$. The single-arm lengths are $a_i=(1,2,1)_i/4$ and $\|v\|=1$. The useful identity, also valid off calibration with the same fixed weights, is

$$
D=\sum_i \|v_i-a_i v\|^2/a_i
=\sum_i p_i(F=1)/a_i-p_{ABC}(F=1).
$$

It follows by expansion using $\sum_i a_i=1$. Exact calibration gives $D=0$, so $v_i=a_i v$. Projecting onto **any** group of components gives

$$
p_M(F=1,r)=\frac{m}{16}\,p_{ABC}(F=1,r).
$$

With imperfect calibration the absolute deviation for $M=A$ is at most
$(\sqrt{p_A(F=1)}+a_A\sqrt{p_{ABC}(F=1)})\sqrt{a_A D}$
by the norm difference bound. A common operation across masks is essential even to this estimate.

## 2 · The whole controller class

Use the [same experiment](RESULT.md), uniform $K$ and hit rows $w_{k\ell}$. First project onto settled writes, deliveries or silence, counter and functions of those records. Withhold all gain-dependent information, including act refinements revealing gain. This is a test of a projection of the service.

**Hidden gain.** At ABC all starts hit so the repeat rate is $d/16$. At A a first hit means $K=1$. At $d=10$ that hit always repeats within nine steps. The raw rate is $1/16$, while proportionality requires $10/256$. This discrepancy of $6/256$ needs no restriction on the controller's exposure information. For the [known mixture](../readiness-transfer-914/RESULT.md#L81-L103) there is also the previous half-dose discrepancy. ABC gives $32/64$ repeats and AC gives $10/64$ from the two polarity rows. The required AC rate is $8/64$.

On the full ladder, subtracting consecutive repeat probabilities on separate bookings forces

$$
\sum_{k\le m} w_{k\ell}=m/16
\quad\text{for each }\ell,\qquad m=1,4,9,16 .
$$

Indeed the left side divided by 16 is the raw first-hit mass going to $\ell$. The preceding transfer stays fixed. Equivalently the average hit row on each block $\{1\},\{2,3,4\},\{5,\ldots,9\},\{10,\ldots,16\}$ is uniform, by successive subtraction in $m$ and summation back. In particular source 1 must reach 16. Thus every smaller cap fails this full menu.

Conversely these rows and the calibrated marginals give repeat rate $md/256$ by summation. Subtracting from the two marginal rates and normalizing the whole table fixes all other write cells, including misses. The reversed sign uses the same set of cuts or a subset. The common construction below realizes exactly these projected rates. Uniform $L$ independent of $K,F$ is one admissible mathematical transfer at cap 15. This control relaxes the movement cap only for the endpoint comparison. It carries no physical budget certification.

**Include gain.** With full movement, proportionality after summing over gain still forces $w_{12}=1/16$. On a repeat at $d=2$ a high requires exactly $K=1,L=2$. Its raw mass at A and ABC is the **same** $1/256$ because the hit row is common. The required A rate is $1/4096$. This contradiction also applies if the high-polarity act is observed without a separate gain register.

There is a simultaneous margin even before imposing proportionality. Put $x=w_{12}/16$. Let $R_d$ be the A repeat rate minus $1/16$ of the ABC repeat rate. Let $G_2$ be the analogous residual on high repeats at 2. Then $R_2-R_1=x-1/256$ and $G_2=15x/16$. Since $1/256=(16/15)G_2-R_2+R_1$,

$$
\max(|G_2|,|R_2|,|R_1|)\ge \frac{15}{46\cdot256}.
$$

This is for exact calibrated rows. A per-mask event error $\epsilon$ against a single such reference costs at most $17\epsilon/16$ per residual. For robust exclusion require the remaining bound to exceed the allowed imperfect-saturation deviation above on all compatible completions. There are no measured uncertainties here.

## 3 · Composition across the independent choice

A common quantum instrument through the transfer followed by a trace-preserving choice of readout induces positive first-hit refinements. In operators, if the hit map has branches $T_b$ and $D_r$ is the effect of a later answer at the cut, the earlier effect is $\sum_b T_b^\dagger D_r T_b$. Summing all $r$ gives $\sum_b T_b^\dagger T_b$ independently of the request. This is the first conflicting requirement for nine steps and for full movement with gain. A hidden pump memory included in the intermediate state does not bypass the argument while the input, maps and effects remain common.

**Surviving projection.** Here is a common composition for the full-ladder two-write table. Use the normalized arm state $c=(1,\sqrt2,1)/2$, filter open arms by $\Pi_M$, apply $\mathrm{diag}(1,\sigma,1)$ and split into the mode $c$ and its orthogonal complement. The hit amplitude is $\langle c,\mathrm{diag}(1,\sigma,1)\Pi_M c\rangle=s_\sigma$. Retain the orthogonal reject branch $(1-\Pi_M)c$ separately. With $w=\|\Pi_M c\|^2$, the three weights are $s_\sigma^2,w-s_\sigma^2,1-w$. Label only the first as $F=1$. First vacancy gives a separate no-source state with $F=0$. These are representation channels for the projected statistics. They assert no random choice among the simultaneous classical output energies.

Before the probe choice append the same register state $\frac14\sum_{\ell=1}^{16}|\ell\rangle$ to every branch, retaining the orthogonal first records. A common controlled operation writes $S=1_{\{\ell\le d\}}$ into a blank register on a packet and zero on vacancy, retaining $\ell$. Copy the two orthogonal bits into the delivery and count records. The map on blank registers preserves inner products because it keeps each input label. Squaring and summing orthogonal channels gives $d/16$ on each packet branch and $md/256$ for repeats. Summing over later records leaves each earlier law unchanged. Grouping earlier records after this read adds their weights. Omitting or undoing the original write would require specifying a different interaction. This is one finite amplitude representation of the surviving projection, with the register law supplied.

## 4 · What would supply a Feynman history?

For a complete output channel $r$ the [Dirac–Feynman comparison](../phase-histories-914/ASSESSMENT.md#L7-L17) needs, schematically,

$$
\mathcal A_r=\sum_\xi K_{\rm later}(r,\xi)K_{\rm earlier}(\xi,\mathrm{in}),
\qquad
\mathcal A[\alpha]/|\mathcal A[\alpha]|
\ \propto\ \exp(i\mathcal S[\alpha]/\hbar) .
$$

Here $\xi$ runs over complete intermediate alternatives and the phase statement is for nonzero contributions with common phase convention. A physical derivation would have to establish each step.

* Identify common initial and final channels and which alternatives add as amplitudes. The signal transfer supplies linear superposition at the decoupled port. Detector probabilities on other histories require their own law. The energy pair differences for AB, AC and BC are $\sigma/4,1/8,\sigma/4$ by expanding $s_\sigma^2$. Third-order cancellation allows all three.
* Obtain kernels from the same dynamics including records, interaction and later choice. Products for successive stages and sums or integrals over intermediate alternatives require that composition rule. The example above supplies one by construction. The classical transfer instead adds positive masses for disjoint starts under a fixed policy. A change of mask is an intervention. Forgetting a label alone cannot produce a complex sum.
* Derive relative phase $(\mathcal S[\alpha]-\mathcal S[\beta])/\hbar$ from the action, a measure and normalization stable under time slicing, then the squared-modulus event rule, summing probabilities over distinguishable complete channels. A calibrated pulse phase and normalization of a finite register supply none of those general derivations.
* For ordinary probability addition across every pair grouping in an amplitude model, the real cross terms must vanish under each relevant continuation. Fully orthogonal records suffice while they remain orthogonal in those channels. Medium decoherence demands vanishing complex off-diagonal terms. Losing the reader's access, changing the physical correlations and asserting which histories are actual are separate claims.

**Marker and erasure.** With $J=E_*/\omega$ the [reciprocal interaction](../bias-read-914/TRANSFER.md#L41-L57) of integrated strength $2\pi/J$ rotates B by $2\pi$ or $3\pi$ for marker actions $J,3J/2$. An occupied B rotates the selected marker by $\pi$. Ignoring it retains that interaction. Disabling it gives the positive signal without that marker rotation. Undo before recombination needs a paid reversal of both changes and an account of surviving copies. Sorting a faithful selector read recovers the two sign groups. In the [two-reference eraser](../native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L5-L37) the conditional energy contrasts have opposite signs at the reference phase. For supplied selector weight $p$ the unsorted law remains $pP_++(1-p)P_-$, including failures. A later sort cannot change the earlier marginal. Observation-relative alternatives do not decide between ontologies, the distinction raised in [#1558](https://github.com/amaybaum/incompleteness/issues/1558#issuecomment-7710097350).

**Limits of reuse.** The [squared-norm identity](../../phenomena/ds1-1210-20261206/lean/DS1Torsion.lean#L474-L483) assumes its readout. The [signed grid](../three-arm-records-914/MENU.md#L36-L68) requires equal-magnitude agreement and more triples. The [five-setting floor](../history-origin-914/Reduction.lean#L367-L375) needs assignment vectors with H, OldA, BLink and calibration. In the [passive-schedule source](../../born/born-geom-full-history-lean-1059-20261210/BORNFullHistory.lean#L139-L164) a positive period with the iterated update equal to identity gives factorization through the period law in the stated finite setting. Signature equivalence additionally assumes mutual recovery with that law. None selects this active preparation, timing law or instrument.

No general quantum exclusion follows. The first-hit test uses calibrated rates and a **postulated** linear representation. It requires no microscopic linearity, fundamental reversibility or finite total carrier. The finite construction exhibits consistency only at its stated resolution. Physical sourcing, agreement with performed experiments within uncertainty and the OI-superset question remain open.
