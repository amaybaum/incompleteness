# Two records and one late question

**Reviewed research decision for #2164 and draft #2165.** PC-WP2-20270101-01 v1, 1 January 2027. Codex, sole coordinating writer. Conditional evidence for #1973 M1–M4. Scientific acceptance, integration and follow-up are owner decisions.

**The measured limitation is in selecting an answer.** In the installed binary world a receiver can record both bits perfectly, communicate them, compare them and keep them through that comparison. Yet when a late independent question must be answered through one fixed binary slot at one fixed time, every finite apparatus is at chance on at least one question. Enlarging the equipment indefinitely through finite devices does not fill the gap. An outside reader allowed to choose which slot to inspect can beat it. That reader is exactly the physical capability that still needs explaining.

**What the observer brings matters.** Keeping the whole source undisturbed places a sharp limit on export. For uniform independent stock the usable preparation constraints occur in pairs. With arbitrary correlations and biases, the net information gain of the entire exterior equals the decrease in a specific preparation measure. The law preserves this accounting. It supplies no universal upper limit on what can be brought to the experiment.

[Setup](PROTOCOL.md) · [graphs and diagrams](AUTHOR.md) · [interactive regions](regions.html) · [opposition and corrections](review/CORRECTIONS.md) · [how to reproduce](README.md)

## Which world and which trial?

The native twelve-site cycle has two bits per site. A tick replaces each current by the XOR of its neighbours' currents and its previous slot. It shifts the old current into that previous slot. The assigned source has 13 independent fair directions including X and Y at site zero. All 8,192 starts count. A raw uniform ring has this initial stock with probability $2^{-11}$. No construction or guaranteed preparation from that raw material has been shown.

The larger world uses the identical update on a supplied fixed undirected graph. All sites, feedback, clocks, communication, waste and cooperating equipment obey it. No edge can be made or moved by a field update. A choice of installed wiring before a trial is therefore an external resource. Inside the world the fields run autonomously after initialization, with the stated external command at the boundary. The instrument is a functioning sensor and memory for specified durations. Autonomous observer formation, manufacturing and open-ended renewal remain open. Keep this extension separate from the literal cycle and from the original preparation obstruction in SM §4.1.2.

### A · Reset

[Reciprocity proof and tests](independent/A/first/REPORT.md). On **any** fixed reciprocal graph with independent stock, the isolated site-8 preset at tick 3 cannot work on more than half the launches. The same coefficient controls the response from 10 to 8 and from 8 to 10. One setting leaves a random variation in the supposedly fixed bit, the other breaks the original continuation. This is stronger than an appeal to reversibility. It allows a blind pulse, an intervention with other changes, or imitating the observer's entire preset log at a delay through extra sensing. R1 tested every one-vertex attachment subset, R2 checked the delayed imitation. None builds the stipulated isolated reset.

### B · Access

[Two-tape detector](independent/B/first/REPORT.md) and [77-site device](synthesis/RETURN.md). A single port sees 256 passive history classes. One further sample can reveal Y. Two complete adjacent tapes distinguish all starts. Matched paths cancel feedback into the source, even while transporting information to actual consumers. On the compact installation the two correct currents at tick 6 survive in the previous slots at tick 7. At 7 other currents report their parity and the wired data combination plus the supplied late bit. At 8 those reports survive in previous slots. This fits a finite retention duty. The measured ring can stay intact longer than the answers.

The concrete schedule needs a common tick, synchronized loading, external command and specified times and places to use the signals. There is no internal data-controlled selector. [Repeated uses](receiver/WAVES.md) require fresh prepared specimens and growing resources, or charged replacement and retention of displaced material. A pulse on the clock path marks a deadline. Reading a clock and acting conditionally on it are different requirements. Retrying or discarding trials cannot be credited as free preparation.

### C · Whole direct regions

[Proof](synthesis/SELECT.md), [independent invariant](independent/C/first/REPORT.md) and [stronger pair proof](review/Pairs.lean). Assume mandatory fixed ports, common affine launch with uniform variations and product apparatus, scores on all admitted trials. Each coordinate error is constant or balanced. Toggling X changes the fixed response by the same amount for both commands. If zero the X request is at chance. Otherwise the Y request is at chance. No Hilbert-space premise enters.

| Delivery | Complete region over sufficiently provisioned static installations | Best fair mean | Best minimum |
|---|---|---:|---:|
| Late request, one fixed slot | $(1/2,1/2)$ and four axial endpoints $(0,1/2),(1,1/2),(1/2,0),(1/2,1)$ | 3/4 | 1/2 |
| Two direct retained currents | $\{0,1/2,1\}^2$, nine points | 1 | 1 |

The [77-site inventory](synthesis/RETURN.md) attains the grids at finite size. This takes a menu of prewired installations for both arms, never switching layouts on demand. No additional points are limit-only under the displayed conditions. The two-record centre permits joint hits of 0, 1/4 or 1/2, giving eleven triples overall. Other finite constraints can remove points. On a given graph pull the output row back to the input variables. If its data part is X or Y, the corresponding score is the probability its offset has the required sign. All other rows yield chance on both. Biased **independent** equipment fills both line segments when arbitrary probabilities are supplied, while keeping one score at chance.

For richer answer codes, if every success fires some affine effect absent at every opposite success, the same minimum ceiling holds including timeouts. Only an outer bound is proved for this class. Failures remain in the denominator. Unrestricted codes and actual fabrication are unclassified. External layout mixing can give $(3/4,3/4)$. Even one address with two separately selectable slots can give $(1,1)$. A predicate accepting only X = Y can give perfect conditional accuracy on half the starts. All three comparisons change a physical or scoring duty. The construction assigns a bit on every admitted trial, conditional on each input and command. End-to-end preparation yield and performance without supplied admission are unknown.

## The preparation–information result

Let E and Z denote all exterior material before and after a trial, and S the initial source. Keep the same n exterior sites. Require pointwise passive evolution of the complete source at the cut and an affine pairing-preserving closed law. On the difference space of the affine hull of D let $\rho_D$ be the rank of the binary alternating pairing. Write $b(D)=n+\rho_D/2-H(D)$ in bits. Then

$$
\boxed{I(S;Z)-I(S;E)=b(E)-b(Z).}
$$

The source contributes the same pairing before and after. Removing it leaves the same matrix on the actual exterior differences, hence the same rank. Given S the apparatus contents map injectively to Z, so their conditional entropy is unchanged. This proves the identity, including correlated starts, by subtraction. See [proof, conditions and finite formal core](review/CORRECTIONS.md). The entropy bookkeeping alone also holds for more general injective laws. This particular price uses the extra pairing structure. A mathematical reader of the entire exterior is granted for the upper bound only.

- On independent uniform affine material b equals the paired cost k. Each perfect independent binary distinction costs at least one such unit. Fixing only currents can cost many checks but supply zero paired units. With one unit at least one bit stays fair, even to a nonlinear analyst using only the exterior. Two suffice here. There is no bound on total k as clean material grows.
- Zero **b**, including all added material, is essential to the no-gain statement. Zero k with biased stock can already transmit information. Hidden references count. Equal source marginals without restoration, a new source contact or free sorted material defeat overbroad readings.
- On the [separate two-record task](synthesis/SUPPLY.md) at budget one the best equal accuracy is 50% with uniform affine variation, 75% under the peak charge and about 89.00% under the average charge. All three have explicit witnesses under different supplies. A one-qubit random access reference gives about 85.36% on its own encoding task. These are different hypotheses. The same binary wiring selects no quantum disk.
- Preserving the source through longer intervals can cost more despite no gain in target information. With both records, comparison and a single wired data input to the response, the sharp numbers of equipment equations / paired units are 19/2 through tick 7, 21/2 through 8, 23/3 through 9, 25/4 through 10 and 53/4 for all time. Add eleven ring equations. The earliest stock has 111 free equipment bits. Raw prevalence for the tick-7 prescription is $2^{-30}$ on this fixed graph. These are exact preparation counts under the stated trajectory conditions, without an automatic loader, energy interpretation or universal minimality over other designs.

## Where the formal reconstruction stops

[Declaration-by-declaration map](synthesis/BRIDGE.md) · [original pins](SOURCES.tsv).

1. **Supplied for the named finite use.** The phase and joint law of the retained pair suffice under the fixed response equations. The imported reachable substitution theorem applies to actual conditional rational tables, with stop and at most one command. Distinct launches coalesce. With both consumer offsets freed the smallest pointwise repair needs two further bits. Another granted read across ticks 6 and 7 exposes new source information even on the calibrated graph. Thus the proof is sensitive to the physical continuation.
2. **Contradicted for the proposed direct encoding.** A translated sharp apparatus start cannot turn sharp separation into an indifferent partner under the same contact. The same linearity blocks the needed command switch. The contradiction does not cover all encodings or mixtures.
3. **Outstanding.** No common physical instance of the two recorder settings, Common, StrongLink, ThreeEven, the counting or no-covert alternatives, DerivedOI or the exact or dense control obligations. Earlier routing and nonlinear contacts show conditional alternatives under other laws. They have no demonstrated implementation with this stock and graph. A failure here is specific to the candidate. No conclusion about the empirical truth of OI follows.

## One next decision

**Test a single recording contact with two physically attainable sharp equipment starts.** With one source encoding and all retained references, can the same loaded interaction actually distinguish opposite inputs in one setting and leave the partner identical in the other? Require a physical readiness and reuse account. Then check whether it routes a late command without freely enabling arbitrary Boolean control. The direct translated-blank candidate is already excluded. If no sharp supply can be prepared, that obstruction comes first. This is a recommendation only.

[Review record and unresolved issues](review/README.md). All claims remain research evidence on an open draft. Gravity is paused, #2155–#2157 remain at planning, and no subsequent investigation is started.
