# When shared bias prevents competing detector writes

**Goal link (§A.47).** For [#1723's question about cumulative access](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361), which distinctions can actually influence a later action? [#914 authorization](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7694855823) · [plan](PLAN.md) · [fixed tests](TESTS.md) · [assumption ledger](LEDGER.md) · [instrument comparison](MODEL.md) · [Lean evidence](BUILD.md).

**Conditional result for independent review and owner decision.** The inherited detector registers **nothing** on the new lattice histories. With a symbolically more sensitive detector, a finite-speed reduction in shared bias can prevent extra local transitions before any merging. It also loses many inputs. Where it gives two alternative locations, the incident histories already differ. The model does not establish that the material blocks direct passage. These findings leave the spatial distribution of individual experimental detections unexplained.

## 1. A race before the record forms

A local increment draws on the common supply while entering a two-tick buffer. The potential drop travels one tick out and one back. At action $s+2$ the armed cell writes if

$$
D_i(s)-\kappa T(s)\ge G,\qquad T(s)=\sum_jD_j(s).
$$

Here $D_i$ sums squared signed readings at cell $i$ through sample $s$, including material emission. All cells start equally ready with separate avalanche power. Every edge is counted before any clustering or register decision. A later voltage drop cannot retract an edge. The latch blocks another edge in that cell until reset. Charge and supply loading continue. This is a **supplied classical model** with $\kappa\ge0$ and $G>0$. If the presumed analog buffer already contains discrete captures, only later breakdowns are explained.

[The complete E table](S4.md) covers five sheet states and five choices at each of two source locations. Both patches are placed on the same initial slice. The 25 single-launch controls are the trailing-vacancy subset of the 125 starts. These counts enumerate conditions, with no statistical weights.

| Test | Outcome on the supplied histories |
|---|---|
| Inherited gap $G=10$ | No local dose exceeds 5. All 125 are silent, including the five double vacancies. No useful exclusion. |
| Symbolic sensitivity, one patch | In the whole-menu operating range below, nine of the 20 occupied starts give exactly one edge, eleven miss, all five vacancies stay quiet. |
| Same range, all ordered pairs | 45 histories with one edge and 80 quiet. Every first edge has the same site and time as with a vacant trailing patch. Amplitudes, charge, and later capabilities need not agree. |
| Separate returns retaining self-load | On an aligned weak start the centre joins the flank. On a strong leading start both flanks join the centre. |
| Common return one tick late | Competitors can commit before inhibition. Two tied late arrivals can both fire at action 10 even though the correction arrives at 11. |

**Derived.** Requiring at most one firing site on each start of the one-patch menu **and** successful alternative flanks on the two displaced weak inputs with both holes open gives precisely

$$
3(1-2\kappa)<G\le1-\kappa .
$$

Such a $\kappa$ exists exactly for $0<G<3/5$. For the weak class alone replace the factor 3 by 1. This range remains exact when all ordered pairs must avoid competitors while the original single-source flank test is retained. For **at most one site** with no requirement of sensitivity, the exact condition on all 125 starts is

$$
G>\max\{3-8\kappa,\min(1-\kappa,3-6\kappa)\}.
$$

This includes settings with no activity. The sensitivity analysis leaves the inherited test at gap 10 unchanged. [L3](L3.md) proves a general site-time criterion, including separated crossings and ties, and a two-edge resource condition. [S4](S4.md) gives the preparation and control cases.

For example, the aligned weak launch charges a flank at sample 5, followed by the centre at 6. The flank sees $1-\kappa$ at action 7. The centre sees $1-2\kappa$ at 8. Cutting the cross-load or delaying the return gives the centre $1-\kappa$ instead. A two-tick intervention **initiated by the first completed write** would arrive late. With no leading source and a strong trailing source on the both-open sheet, the two flanks arrive together. In the same range both are suppressed. The circuit has no rule for choosing one of two identical leaders.

Paid clearing does not uncover a matched repeat in this range. Static independent gap selection cannot match all one-patch flags, although a classical clock gate can imitate the one-patch flags in this range. In physical E a proportional common pulse with a fixed spatial profile cannot move a unique firing site by varying only overall strength. See the [order and timing test](MODEL.md). No assumption that a common electrical supply governs Bach's detector is made.

## 2. What the earlier preparation actually decides

**Derived.** Fix the entire later drive, including pending input, and require all cells armed. For two preparations to permit different singleton winners, the advantage in local precharge minus settled common drop at fixed initial gaps must **reverse sign** between those sites. Otherwise one of the real histories with an individually accessible write also allows the other. This is the [L4 predecessor theorem](L4.md). It needs neither independent starts nor a preparation distribution.

At the specified boundary after action 6, the settled local stocks are always $(0,0,0)$ or $(1,1,1)$. Earlier signals can still be in flight. Uniform stock cannot implement the reversal. In the whole-menu operating range a strong leading launch has already fired. Every other edge is present even with trailing vacancy. No fresh trailing opportunity earns alternative-location credit.

**A diagnostic with physical memory.** A separate symbolic range

$$
\max(1-\kappa,3-8\kappa)<G\le 2-4\kappa
$$

exists for $1/4<\kappa<1/3$. It permits a late singleton on either side when the earlier weak launch is displaced and the trailing launch is strong. All cells can still be armed at the boundary, with quiet trailing-vacancy controls. Already at action 6 the two physical pipelines differ. By action 8, the only settled dose vectors of total 2 are $(1,1,0)$ and $(0,1,1)$. A tied pair of final inputs now gives the earlier flank an advantage. Producing both flank crossings at that step with the same prior total would require the central stock to be strictly below 1. This rules out even a continuous redistribution between the flanks at fixed central stock. The two incident histories fail the matched-drive requirement, and the original displaced weak launches alone lose coverage. The [fixed-total comparison](S4.md) locates the information carried forward. There is no identified preparation law for the locations.

**Identical local history, different local action.** In this second range 21 of 125 starts give one edge. Six of those pass the arming and trailing-vacancy checks. A separate control explains why the common supply matters. Compare the centred strong launch with no trailing source on a closed sheet and on a sheet with just the negative opening. The positive read is identical at every sample. At sample 6 its accumulated dose is 2 in both histories. The total draw is 5 versus 4. Only the second case reaches threshold, giving the positive flank an edge at action 8. A gate supplied only that site's input, fixed stock and clock cannot distinguish them. Giving it the setting or the remote load changes its resources.

## 3. The material fails earlier in the chain

**Incompatible with the specified route criterion.** In the signed cubic rule, if both initial slots agree above a plane and the current in one column changes by integer $d$ there, the absolute first changes $E_2,E_3$ two and three planes up obey

$$
|d|\le9E_2+8,\qquad |d|\le27E_3+26.
$$

[L1](L1.md) includes signed wrapping and the exact two-step cancellation test. Hence a centred 29 crosses the covered centre and changes the central read at tick 3. Returning to that read through a hole needs at least five steps. A weak 2 never reaches the bare exit in the test window. An aligned opening can enable a tick-5 response through retained lag. That useful change does not establish shielding. Neither failure can be rescued by changing only sheet lag.

[L2](L2.md) finds a four-setting discrepancy in the covered material even when the surviving openings match. The strong integrated both-minus-singles-plus-closed contrast is $(2,3,2)$ and the weak contrasts vanish. No launch meets the signed recombination criterion. The whole-menu first-edge contrast vanishes on the one-patch starts in the operating range. The full late exit cut and material persistence remain unaudited after decisive failures. Lattice screen samples through 8 are covered. Later fields, other preparations and translated native masks are outside the verdict.

## 4. What a partner record permits

**Derived conditionally.** In Walborn's separate transmitted scans the powered receiver can use the known analyzer schedule. A two-output extension makes a different test possible. The [quiet-prefix criterion in L5](L5.md) shows exactly when a carried charge permits opposite qualifying ports despite the same anonymous timing record. Diverting the sign lead then prevents one common timing-only gate from performing both required actions. A reset can destroy the conflict. One extra signal-charge comparison can restore the action for a known orientation. The hidden slit in the path task prevents generalizing that bypass. All of these comparisons have classical realizations.

A first partner pulse can pair with a second signal even if neither slot supplies a pair by itself. For example the two exposures in L4 supply a first partner and a second signal alone with carry. Clearing and restoring the same gaps between them gives two partner pulses and no signal. [L6](L6.md) compares two positions with equal single-slit dose $L$ and calibrated opposite overlaps $\pm K$. It uses every offered opportunity. Differencing the two programs removes the old conditional sign-balance assumption. [S6](S6.md) asks how much survives when the physical register sees both slots together.

**Pooled service.** When the service slots and retained commands are stable across rows, adding a second signal can earn one increment or spoil a previously isolated one. For the mixed difference across the two signal rows and two partner columns to reach two, a new increment must be possible in the higher partner column while the lower column spoils an old pair. If the shared partner responsible for that loss remains shared in the higher column, it blocks the new increment there. This gives a sufficient test even with cross-opportunity competition. It requires the specified pulse timing, delivery and retained controls. An earlier pulse pair alone can saturate the unit contrast limit if extra pulses spoil it in three settings. Respecting a bound therefore does not establish the origin of the counts. Applying a new command to a pending old pair can give a contrast with no second signal. In that case count the contamination and service losses, or leave the conclusion open.

With $L<K\le\sqrt2 L$, matched raw marked signal average $M=2L$ and no remaining comparison error, the specified classical polarization and threshold family obeys

$$
K(1-A_*)+L(1-T_h)\ge K-L>0 .
$$

Here $A_*$ measures a difference of analyzer contrasts and $T_h$ measures signed path counts normalized by $L$. The comparison uses classified increments when available, or an explicitly declared pooled score whose terms can have a different origin. Neither is measured fringe visibility. No gap distribution is needed in this range. At larger $K$ a sharply delimited interval of available gaps and any service or matching errors must be charged. The ideal quantum comparator permits both unit coefficients under its supplied calibration. Walborn's data do not supply the required calibration, path test, raw marked rate or service logs. No experimental violation is inferred.

## 5. What remains open

The [measured comparisons](MODEL.md) retain Bach's +2080 nm discrepancy, separate Walborn exposures and the two Dürr output envelopes. Unread internal marking can suppress a cross term. A vector wave shares that algebra. Phase noise can also remove pooled modulation. A later read can affect a count while leaving the earlier signal intact. No common quantum mechanism follows from these observations.

**Additional premises and unresolved dependencies.** The detector contact, material inputs, timing, preparation law, field phases, calibration and accessible wires remain conditional. The smallest missing link for location selection here is an independently justified source of different local advantages on otherwise matched opportunities, with an actual law for their occurrence. Exact symmetry alone picks no winner. Actual raw captures before any proposed competition, coupling latency relative to breakdown, joint incident and receiver states and access to the earlier analog record would decide whether the mechanism applies. The supplied E operations are reproducible classically. There is no derivation of Born probabilities, intrinsic complementarity or a universal restriction on observers.

[Six branches and two evidence-led selections](SELECTION.md). The Lean statements, packed-field bridge, analytical calibrations and physical status are distinguished in [BUILD](BUILD.md) and the [ledger](LEDGER.md). No new physical premise, manuscript integration, acceptance or merge follows. The OI-superset objective stands. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved.
