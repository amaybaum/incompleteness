# Fixed three-body return receiver

The frozen stock gives a **conditional formal receiver candidate**. It preserves the earlier write and supplies the two specified positive return words at cuts 7 and 8. One exact decoder of the fixed aperture recognizes both words at either cut. Removing channel 1 from both stocks suppresses those receipt words in all four matched histories. The aperture exposes the incoming raw sign earlier and aliases contact and bypass at a fixed sign. Common native preparation is the first physical source stop. **Physical measurement sourcing remains NOT PASSED.**

This paper test serves #1723 and #914. Owner `amaybaum` replied “Approved” and reaffirmed “Approved, proceed as suggested” on 2026-12-10. The coordinating session received the replies by 10:09:33 and 10:10:52 UTC respectively. The #1723 activation at 10:15:20 UTC records the assigned writer and exact frozen plan SHA-256 `2348dd81adfda3b43996e63bd6f80eab8fb16c6328504efadb2bdfc5942c4099`. The test used one hand derivation within the 55-minute cap. [Owner adoption](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7582561821) · [Writer activation](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7582628628) · [Preregistration](https://github.com/amaybaum/incompleteness/commit/97fa546cb3b3fc201a28c115031498ce0623f966) · [Exact plan](PLAN.md) · [Independent plan review](PLAN-REVIEW.md)

## Prepared support and noninterference

Work on the 32 by 32 periodic graph sector. Write $x[i]$ for an occupation at site $x$ in channel $i$. The directions are $c_0=(1,0)$, $c_1=(0,1)$, $c_2=(-1,1)$ and $c_{i+3}=-c_i$. Use the published collide-then-stream permutation $\Phi$. Set $k=1-R$, $b\in\{0,1\}$ for bypass and contact respectively, and retain the precursor's four arranged histories. Write $B_4=(0,-5)$ and $B_5=(5,-5)$. The precursor's cut-six companion is $B_4[4]$ at $R=1$ and $B_5[5]$ at $R=0$. [Directions and local rule](https://github.com/amaybaum/incompleteness/blob/7a1f1d6592fc07658d600b69962b8b75ce027a8c/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L122-L185) · [Reviewed precursor trajectories](https://github.com/amaybaum/incompleteness/blob/9d97c62b634bad11de4e0b35e6f77daaba872c1f/verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/NONLINEAR-NATIVE-HANDOFF-NEXT-RESULT.md#L15-L47)

The sign-dependent target is the input pair on both slices. At cut zero it is $(-c_k)[k],c_k[k+3]$, and at cut minus one it is $(-2c_k)[k],(2c_k)[k+3]$. Take the union of the two signs' target coordinates in their respective slices. The full complement consists of the fixed stock, the selector at $((1-b),7)[4]$ on cut zero and $((1-b),8)[4]$ on cut minus one, and vacant coordinates. For each fixed $b$, both signs have the same complement of the target. The full prepared support contains both $b$ values for each sign. This matched arrangement supplies relative timing and routing as inputs. A common physical preparation and independently available later selector are still unsourced.

The four added launch occupations at cut zero are those below. Their cut-minus-one positions are the inverse-streamed positions $B_j-7c_i$. All sites in the backward-streamed whole row, including the original three inputs, are distinct, so inverse collision fixes each site. Thus the displayed additions to the prior slice give the inverse of the **entire** prepared current slice. The graph-sector relation then supplies the same $\Phi$ evolution in every row. [Gas and inverse](https://github.com/amaybaum/incompleteness/blob/7a1f1d6592fc07658d600b69962b8b75ce027a8c/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L244-L265) · [Graph-sector invariance](https://github.com/amaybaum/incompleteness/blob/7a1f1d6592fc07658d600b69962b8b75ce027a8c/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L690-L703)

| Stock | Added at cut zero | Added at cut minus one | Free location at cut $t\le 6$ |
| --- | --- | --- | --- |
| $B_4$, channel 1 | $(0,-11)[1]$ | $(0,-12)[1]$ | $(0,t-11)[1]$ |
| $B_4$, channel 3 | $(6,-5)[3]$ | $(7,-5)[3]$ | $(6-t,-5)[3]$ |
| $B_5$, channel 1 | $(5,-11)[1]$ | $(5,-12)[1]$ | $(5,t-11)[1]$ |
| $B_5$, channel 3 | $(11,-5)[3]$ | $(12,-5)[3]$ | $(11-t,-5)[3]$ |

For $-1\le t\le5$, the channel-1 stocks have height $t-11\le-6$, the channel-3 stocks have height $-5$, and all precursor occupations have height at least $-4$. The two stocks of a channel have horizontal separation five. Hence the advertised stock paths are free up to cut six. The old origin write, live contact and companion through cut six retain their pinned histories. At cut six each stock pair shares its nominated site. The only precursor occupation meeting either pair is the incoming companion at the appropriate station. Throughout this audit, including the read window below, coordinates are in $[-7,12]\times[-12,8]$. Equality modulo 32 is ordinary equality on these sites.

The fixed aperture $V$ consists of the two stations and the sites $B_j+m c_i$ for $m=1,2$ in all six directions, with every channel read at every site. The two patches are disjoint since their horizontal ranges are $[-2,2]$ and $[3,7]$. There are 26 sites and 156 channel positions in the current-slice projection. At cut zero its only occupancy is common stock $(6,-5)[3]$, so either sign remains possible given the aperture. An added path can cross the other station's aperture without interacting. In particular, the channel-3 path to $B_4$ crosses the centre $B_5$ at cut one.

Through cut three the aperture contains only stock. It includes the incoming companion at cuts four and five. At $R=1$ these occupations are $(0,-3)[4]$ and $(0,-4)[4]$. At $R=0$ they are $(3,-3)[5]$ and $(4,-4)[5]$. Thus raw sign access in the ideal projection precedes the post-actuation receipt and is already possible at the old contact cut. This early availability belongs to the unchanged precursor path. At those cuts the incoming channel-4 occupation, when present, is on the $+c_1$ ray of $B_4$. The positive receipt requires channel 4 on an outgoing $c_4$ ray. At cut six the incoming companion is at the centre. All of these masks fail the decoder below.

## Complete receipt words and matched control

At cut six the ready local state at the active station is $\{1,3,4\}$ for $R=1$ and $\{1,3,5\}$ for $R=0$. The first state is fixed and the second scatters to $\{0,2,4\}$. At the unused station, the idle pair $\{1,3\}$ is fixed. In the table, a word $W_j$ at radius $m=t-6$ means that precisely $\{(B_j+m c_i)[i]:i\in W_j\}$ is occupied within the station patch. The table applies at **both cuts 7 and 8**, with the same aperture and no additional occupations inside it. [Fixed and moved local states](https://github.com/amaybaum/incompleteness/blob/7a1f1d6592fc07658d600b69962b8b75ce027a8c/verification/lean-mathlib/OIBridge/HexLatticeGas.lean#L155-L185)

| $R$ | $b$ | Ready $W_4$ | Ready $W_5$ | Ready verdict | Missing channel 1 $W_4$ | Missing channel 1 $W_5$ | Control verdict |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 0 | $\{1,3,4\}$ | $\{1,3\}$ | Delivered 1 | $\{3,4\}$ | $\{3\}$ | No valid receipt |
| 1 | 1 | $\{1,3,4\}$ | $\{1,3\}$ | Delivered 1 | $\{3,4\}$ | $\{3\}$ | No valid receipt |
| 0 | 0 | $\{1,3\}$ | $\{0,2,4\}$ | Delivered 0 | $\{3\}$ | $\{3,5\}$ | No valid receipt |
| 0 | 1 | $\{1,3\}$ | $\{0,2,4\}$ | Delivered 0 | $\{3\}$ | $\{3,5\}$ | No valid receipt |

For $m=1$, the rays leave each centre along distinct directions. The two patches remain disjoint and the outputs are singletons, so a further step gives the same words at $m=2$. The two remaining precursor tracks in each row are outside $V$. Their sites and channels at cuts seven and eight are as follows. Their heights are above the upper aperture height $-3$, and the two tracks are disjoint at both cuts. They run outside the receiving interaction.

| $(R,b)$ | Outside $V$ at cut 7 | Outside $V$ at cut 8 |
| --- | --- | --- |
| $(1,0)$ | $(0,6)[1], (1,0)[4]$ | $(0,7)[1], (1,-1)[4]$ |
| $(1,1)$ | $(-3,6)[2], (3,0)[5]$ | $(-4,7)[2], (4,-1)[5]$ |
| $(0,0)$ | $(-6,6)[2], (1,0)[4]$ | $(-7,7)[2], (1,-1)[4]$ |
| $(0,1)$ | $(-6,6)[2], (0,0)[4]$ | $(-7,7)[2], (0,-1)[4]$ |

In the frozen missing-readiness control, remove both channel-1 launch occupations and keep the channel-3 launches and original precursor fields. Inverse streaming of the whole control row removes those same two paths from the cut-minus-one table. Separation again makes inverse collision trivial there. Only the two channel-3 stock paths remain before reception, and the same separation audit applies. At cut six the ready triples are replaced by $\{3,4\}$ and $\{3,5\}$ at the respective active stations. These are fixed non-head-on pairs. The other station has a singleton $\{3\}$. From cut seven to cut eight every retained channel again streams freely. The missing-readiness projections still distinguish the raw sign by the received companion's location and channel. This control isolates the loss of the stipulated positive words.

Each ready row has three precursor occupations and four new stock occupations in each prepared slice. Each control has three precursor occupations and two stock occupations in each slice. Counts seven and five respectively persist through the read window. The net channel momenta are $c_4+2(c_1+c_3)$ and $c_4+2c_3$. In the scattering row the two triples both have zero momentum, and the interaction preserves their occupation count. A preparation must supply both graph-sector slices, both stock locations and the selector. The prior slice costs seven specified occupations in the ready case and five in the control. Access to it, the initial pair, the selector route and the residual precursor tracks would enter any separate operational information budget.

## Decoder, failure ledger and source stop

For each $m\in\{1,2\}$ define the ready masks by the exact two station words in the table at that radius, with every other aperture coordinate vacant. The decoder returns the indicated sign on exact equality to one of these four masks. It rejects every other mask. The station carrying the active word differs between the signs, and a given occupied channel's ray locations differ between radii. The four accepted masks are distinct. The same decoder works at both cuts using only the aperture occupation field, with no cut argument. In particular the $R=0$ receipt is a positive three-channel word, with the full idle word at $B_4$. A channel-4 hit alone could also arise from an incoming raw companion, both active stations or an otherwise malformed mask. A complete physical read of the aperture remains an independent source requirement.

The following dispositions retain failures and distinguish mathematical observations from independently established preparation and read conditions.

| Attempt or mask | Disposition |
| --- | --- |
| One exact active word and the other exact idle word, on a common radius with the rest of $V$ vacant | Formal delivery of the corresponding sign. The full prepared row supplies the reference sign for evaluating accuracy. |
| Both stations active on a common radius | Reject as competing active indications. |
| Both stations idle on a common radius | Reject as no active receipt. |
| Unrecognized word, extra occupation, incompatible radii or missing part of an attempted word | Reject as an unrecognized receipt. |
| Exact accepted word for the opposite prepared sign | Score wrong delivery using the independent prepared label. That mask alone would be the same as a valid receipt of its decoded sign. |
| Fixed missing-channel-1 control | Record failed readiness condition and rejected receipt in every row. The raw companion in the mask still carries its sign. |
| Absent physical access or stopped preparation, selection or read | Retain unreadable or stopped attempt when separately identified. Where the available record aliases an empty read with unreadiness, failure or stop, keep the alias and leave its mass unspecified. |

The four ready mathematical histories give the correct word. The four matched controls give the readiness failure in the ledger. The other dispositions specify how a full attempt record could retain failures. Physical delivery weights, including unreadable and stopped attempts, remain unspecified across the entire preparation and read process.

At fixed sign the contact and bypass histories give the same **full** aperture mask at both read cuts, including in the controls. The outside tracks are arm-dependent and would require their own physical read with the associated resource cost. Consequently the sign receipt in this aperture leaves the earlier operation unresolved. A same-attempt joint operation and return needs a separately acquired, retained operation record. That physical interface remains unsourced.

The fixed mathematical projection holds the sign at both discrete cuts with one decoder as the occupations travel. At time zero its contents are common to both signs, and the matched complement of the declared target is common at each $b$. Native availability additionally requires a source for the pair, its lag companion and the common stock, independently available selector routes and physical access throughout the retention window. The first unresolved requirement is the common native preparation. Positive occupancy words, raw sign transport and the clock-free decoder are paper results on the supplied histories. An actual physical read, acquired joint operation record, receiver readiness and delivered law remain open. [Precursor sourcing stop](https://github.com/amaybaum/incompleteness/blob/9d97c62b634bad11de4e0b35e6f77daaba872c1f/verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/NONLINEAR-NATIVE-HANDOFF-NEXT-RESULT.md#physical-source-stop) · [Physical accessibility qualification](https://github.com/amaybaum/incompleteness/blob/675c55960a62faae5a77c9ee93c9d7aefb35dc0b/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/RESULT.md#L23-L50)

## Evidence and landing prerequisite

This is a paper result under the tested graph-sector dynamics. The collision rule and graph-sector invariance used here are available on main in `HexLatticeGas.lean` with the same blob as in the frozen plan's source. The previously reviewed collision proof at `9d97c62b634bad11de4e0b35e6f77daaba872c1f` supplies the precursor trajectories, live write and source assessment. Its proof and independent review are material support off main and must be reachable from main by any dependent integration. The tests of calibration, repeated reuse and Born selection remain outside this receipt test. The original RNR execution hold stands. [Independent precursor review](https://github.com/amaybaum/incompleteness/blob/9d97c62b634bad11de4e0b35e6f77daaba872c1f/verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/NONLINEAR-NATIVE-HANDOFF-NEXT-RESULT-REVIEW.md#independent-trajectory-check)
