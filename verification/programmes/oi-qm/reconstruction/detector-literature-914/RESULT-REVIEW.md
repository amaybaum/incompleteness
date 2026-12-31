# Independent scientific review of the detector comparisons

**Goal link (§A.47).** For [#914](https://github.com/amaybaum/incompleteness/issues/914) and [#1723](https://github.com/amaybaum/incompleteness/issues/1723), what limits which local records can form together, persist and affect a receiver's next action?

**ACCEPT the corrected conditional results for separate owner consideration.** I reviewed the [amended author checkpoint](https://github.com/amaybaum/incompleteness/commit/11f78dbd190766d08f07066027570a3b4ec34cd9) `11f78dbd190766d08f07066027570a3b4ec34cd9` as a two-file correction in this same review. Both issues are resolved.

* The initial endpoint tests left the gate in place. I checked the added [fixed-pulse control](MODEL.md#fixed-pulses-with-one-displaced-gate) on all four rows. Moving the reflected qualification gate loses a pair of mass $x$ and gains a lone reflected count of mass $y$. For $x=y>0$ both singles rates stay fixed. The first difference is at qualification. This meets the plan's minimum timing challenge without inferring an experimental offset.
* The original heading could suggest agreement of complete local histories. The [revised claim](RESULT.md) correctly limits agreement to specified per-arm distributions and register totals. Spectral tags or synchronized records can expose differences. I verified both revised blob IDs and that all other author files, including the proof sources, are unchanged.

## Selection and survival

I checked the [result](RESULT.md) against the [registered tests](TESTS.md), [assumption ledger](LEDGER.md) and original publications. In [L1](L1.md) the common cosine follows from collinear cross terms with fixed packet normalization. Strict eligibility makes equality a miss. The opposed example allows either singleton and has a double miss at zero cosine. That point alone implies no positive miss probability. Separate site phases would spuriously permit both. The Bach mask scan supplies no phase sweep.

For both singleton choices without doubles on [L2's finite support](L2.md), the larger of the two site minima must lie strictly below the tolerance and the larger score on each row must reach at least that tolerance. A substitute preparation can obstruct selection even if the exact recombination is impossible. Randomizing detuning signs allows zero frequency covariance in both example laws while their double masses differ. For spacing proportional to coupling, even a unique candidate can leave a nonvanishing rival term in the scaled eigenvalue equation. The single-excitation restriction already removes a two-excitation state.

I checked Schonfeld's Eqs. 12–26, including the time-evolution sign and the duration requirement before Eq. 25. Equation 23 as printed integrates to $\sqrt{\pi}$. The normalized Gaussian transitions in [S2](S2.md) are an additional test. The band has full angular-frequency width $G_b$ and $gT$ has units of frequency squared. At each checkpoint the conditional density bound applies after eligibility, isolation and preceding successes. With $T=\gamma/a^2$, two such tests and initial mass at most $Ca$ give an upper bound of order $a^3$ per offer.

With fixed positive scales and full transition control, $N=\lfloor gT/G_b^2\rfloor\ge1$ tests bound survival by $(2\pi)^{-N/2}$. This rules out a positive quadratic asymptote for that route as coupling tends to zero. Lean checks the prefix mass inequalities, their relaxed converse and a finite power comparison. The diffusion and limiting arguments are analytical. Reusing one Gaussian draw preserves the distributions at each time and makes endpoint membership sufficient. The conditional transition bound then fails. Neither law supplies measured emission times.

## Records and their use

The [step comparison](MODEL.md) specializes #1940. Both solo responses must work, bounding the gap by $(1-\kappa)Q$ for weaker dose $Q$. Cutting or delaying cross-load restores both writes in the claimed intersection. Any earlier captures remain. I checked [L4](L4.md) against #1940 S4 including all 25 starts per sheet, both sensitivity ranges and return changes. In range II on B, strong leads give central writes at 9. The two shifted leads followed by H give opposite flanks at 10. The left-only action-10 count has unit contrast and identifies the free table entry under a common law. Changing the law can defeat this. The differing pending drives, gap-10 silence and failed material controls stand.

[L5](L5.md) follows Michielsen, Jin and De Raedt's Eqs. 28–34 with the declared all-port normalization. A quadrature message at B equalizes the first scores. The missed input at A still updates memory. The preparation reaches equal weights on the second test for some memory parameter between 0.5 and 0.75, by continuity. With an aligned probe the scores zero and one separate every positive draw below one. The zero draw tests the step convention. Reset or overwrite removes the local distinction. A tap can reveal it earlier. Diversion preserves the committed pulse while changing the powered counter's action and recovery. This respects #1938's distinction between computing an answer and delivering an effect. Routing precedes the algorithm's detector response.

## Separated outputs

In [L6](L6.md) the four exchanges permute the full ordered square, including repeated rows. Expanding the weighted score yields twice the deficit. This analytical averaging gives $2D_B\le U+O$ from the kernel step without assuming independent successive gates. Zero retained weight makes any unsupported response irrelevant. Anticorrelated readiness and opposite spectral responses separately saturate the bound. Isolation through the named stage requires checking both directions through the last susceptible instant. [L3](L3.md) correctly charges a lost double against at least one lost single, with a separate veto and separate excess-count accounting.

In [S6](S6.md) both bands pass on a fraction $\lambda/4$ of active gates. The four models agree on each arm's separate distribution of edges, qualifying pulses, singles and time marks and the three register rates. They can disagree on the earliest positive deficit for $0\le\lambda<\rho$. Synchronized double rates can distinguish them. For the kernel compatibility test the two paths must have consistent margins. A common cross count then fixes the whole binary endpoint table. Coupling the middle bits in each endpoint cell, even at zero mass, proves sufficiency for one transition. Hardware, clocks and support can further restrict feasibility.

Grangier, Roger and Aspect report nine coincidences against at least 50 expected under their common-intensity and joint-count assumptions. The denominator includes every PM1 gate, even dark starts. The 0.1 ns gate alignment gives no causal isolation. The aligned diode comparison is possible under the supplied controls. Fixed fractions do not explain the rate trend. The interferometer is a separate configuration.

I also checked Bach and supplement, Walborn and Dürr. The 240 µm mask gap and 240 ± 5 mm sampling distance differ. The nested locations supply no launch denominator. Walborn's separate coincidence exposures change partner collection between series. The pooled deadline from #1939 still requires delivery and service. Dürr's unread marker and resolution controls give no exact null or rotated eraser. Missing records leave attribution open.

## Provenance and replay

I matched all 24 Git blob IDs to the pushed [author checkpoint](https://github.com/amaybaum/incompleteness/commit/2cdff7d9356de01d4d42b1c99a02f93b48c5012a) `2cdff7d9356de01d4d42b1c99a02f93b48c5012a` on draft #1942 from `dd62b61b28c3d1dbabd0e788b42f831d1e60e5f9`. The [plan](PLAN.md) matches the approved SHA-256 `17296136eae237ef17891c93e7f43338735c84fd3b95c11e052121cdef00aae4`. The tests precede outputs. Six initial branches and [selection](SELECTION.md) precede S2 and S6.

I ran the guarded [BUILD replay](BUILD.md) once per module with the pinned Lean 4.33.0 and Mathlib, warnings as errors, two threads and one serialized process group. Each SHA-256 matches its BUILD entry. All 27 axiom reports match the successful author outputs byte for byte and list only `propext`, `Classical.choice` and `Quot.sound`. I found no added axiom, placeholder or native shortcut in the retained sources.

| Module | Call | Seconds | Exit | Peak KiB | Reports | SHA-256 |
|---|---|---|---|---|---|---|
| L1 | 17 | 2.952 | 0 | 2567612 | 4 | Match |
| L2 | 18 | 1.977 | 0 | 2439600 | 2 | Match |
| L3 | 19 | 2.142 | 0 | 2572976 | 4 | Match |
| L4 | 20 | 2.355 | 0 | 2571404 | 5 | Match |
| L5 | 21 | 3.000 | 0 | 2582812 | 5 | Match |
| L6 | 22 | 2.360 | 0 | 2518588 | 2 | Match |
| S2 | 23 | 2.074 | 0 | 2508468 | 3 | Match |
| S6 | 24 | 2.214 | 0 | 2564440 | 2 | Match |

Replay used 19.074 of 60 reserved seconds. Author use was 36.010 seconds including preflight and seven failed calls. Only successful final checks count as proof evidence. Total charge was 55.084 of 300 seconds. Peak recorded memory was 2587556 KiB, within 10 GiB. The eight-minute admission began at 11:17:10 UTC. Review stayed within 20 minutes and the overall 90-minute limit.

**Scope.** The survival obstruction and the ambiguity in the stage of the deficit add to #1938–1940. I reject any inference of exclusive microscopic capture, a measured location law, a derivation of the Born rule or exclusion of general classical alternatives. The OI-superset objective and existing stops stand. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. This review authorizes no adoption, publication or merge.

**Signed** · Codex independent scientific reviewer `independent_detectors_result` · 2026-12-14 11:48:07 UTC. I had no role in planning, plan review, author runs or result authorship.
