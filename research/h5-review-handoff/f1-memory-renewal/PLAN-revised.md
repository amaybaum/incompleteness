# F1 · What prepares the next measurement?

**Private revised design · 17 December 2026 · Codex · WP-2**  
For independent recheck under the [owner’s directions C, D and F](../records/sequence.json). Planning only. No freeze, execution, premise change or scientific decision.

**Goal link (§A.47).** For #914 row 20, #1958 F1 and #1723, determine when making and using a record changes what the same observer can measure next. What prepares the first calibrated state, and can an actuator use a redundant first reading to renew itself while the archive stays useful? This tests a dependency of #1973 M1 under the common physical foundation of #1602 U1–U2.

## A proposed sufficiency theorem

Can a timely signal from the archive do the work of one extra calibrated symbol? Seek the weakest conditions for the following implication, or one qualifying counterexample.

$$
\text{For every installation }I,\qquad R(I)\land E_0(I)\land E_1(I)\land S_1(I)\ \Longrightarrow\ S_0(I).
$$

| Condition | Physical test |
|---|---|
| $R$ | Under actual second-contact load, the first value reaches the spent actuator’s named return input on time with zero extra symbols. |
| $E_j$ | With request $j$ announced early, some strategy completes the entire service with zero extra symbols. The two strategies may differ. |
| $S_k$ | With $k$ extra calibrated symbols, **one strategy committed before the late choice** completes the entire service for either request. $S_1$ requires the working reference control on the full late menu. |

One working $S_0$ establishes possibility in that installation. A successful bypass can defeat a claim that the return is necessary. It supplies no evidence that the return did the work. To refute sufficiency, exhibit **one** installation satisfying every antecedent where **every** admissible late strategy without extra calibration fails, including those that bypass the return. Then one extra symbol is minimal for that installation in the stated comparison. To assert general sufficiency require a proof for the whole stated class and a qualifying attainable member.

## One comparison under one law

An installation fixes the autonomous deterministic update, joint starting law, forward producer, finite observer, apparatus, physically available controls, costs and deadlines. Start with a permanent reciprocal contact at actuator $F$, with current and previous slots. Name the immediate neighbour on the archive route $A$, incoming second signal $Y$ and all other neighbouring currents $B_i$. The candidate contact at every tick is

$$
F_{t+1}=g\!\left(A_t+Y_t+\sum_i B_i(t)\right)-F_{t-1},
\qquad g(v)=v^3\pmod 5 .
$$

Include the reciprocal effects on the neighbours. The same global update must generate their trajectories, controls and further contacts. The class allows different installations satisfying this local rule. Within one installation vary only settings its hardware can realize. Include all such strategies, encodings, randomness, recovery and helper routes. Admit an unbounded exterior and justify any finite causal boundary. The update is a test case. Generalize a proved step only where its hypotheses allow.

**Service and schedule.** Fix cuts and response windows before analysis. Install one causal policy before signal release in each late test. Pair starts, policy tapes and physical loads across controls, accounting explicitly for the resource or announcement varied.

1. Release $x$ and later $y$ in $\mathbb Z_5$, each also admitting a distinct vacancy. Require full joint support and independent variation in calibration. Check the actual conditional law after every earlier outcome. Keep correlations with the exterior. Require fresh acquisition of $x$, a timely first act reporting it, an archive of $x$ and a redundant encoding in the spent actuator. Verify a distinction unavailable at that recipient before contact.
2. Set $t_1<e<w<w+1\le c<l<a<v$, with $t_1$ the first act. The second contact writes at $w\to w+1$. Require fresh acquisition of $y$ and finish advance recovery by commitment cut $c$. In the late test the command first reaches its input at $l$ and can first affect the update $l\to l+1$. Its physically generated fair bit $d$ must be independent of signals, previous observer history and policy randomness through commitment. Require identical observer and apparatus prefixes through $c$ for paired choices and no leakage before $l$. In the early controls only the notice moves, first affecting $e\to e+1$. Hold equipment, costs and every act deadline fixed.
3. At $a$ require **one** act reporting $y$ for $d=0$ or $y+x$ for $d=1$. At $v$ require an actual reread of $x$ from the archive. Check independent archive access by allowing a paid read challenge at $w$ or $c$ or neither, reply one tick later. One policy must handle every challenge while preserving subsequent acts. For each absent required operand demand silence throughout the corresponding response window. Every unaffected act remains due. Charge any vacancy flag or timing code.
4. For $R$, require one physically attainable prefix policy without extra calibration, with the first service intact, its copy in $F_{w-1}$ and the actual second load connected. Test a fixed injective code for occupied $x$ at input $A_w$ across every supported second input and challenge. Follow it from archive to contact. Vary $x$ at fixed $Y_w,B_i(w)$, allowing the old copy to vary. Trace reverse influence. Leave cancellation, decoding and the second act open. For **causal use**, separately require a reachable intervention substituting the delivered code with competing inputs and old copy fixed. Test the first resulting act. Missing interventions leave that attribution open.

### Origin, cost and renewal

A state is known **to a named recipient** if preparation fixes its value in an installed calibration or a physical operation recovers and applies it in time. Check indistinguishable starts and actual delivery. A correction inferred later need not have been ready at the write.

Price the common stock for the first service, archive, clock, selection, routes and control. List all surplus, earlier copies, correlations, hidden lags, helpers, timing and later returns even when included in that stock. At the same physical inlet compare an ordinary unprepared carrier with one independently calibrated symbol produced for the second operation. Keep the load matched. Charge any such extra preparation stored in advance or supplied indirectly. Zero means no increment over the declared stock. Trace both modes to one producer and identify the first supplied condition. If costs are incomparable, report them separately and stop the scalar comparison.

Follow displaced information into correlations, other carriers, export to a reservoir or genuine loss under a many-to-one update. Account for incoming resources and any depletion elsewhere. Call memory consumable for this service only if use necessarily reduces later capability at fixed resources. Sustainable renewal needs readiness preserved after **every** outcome with continuing obligations and sufficient inflows. A single rescue establishes one reuse.

## Admission by minute 15

- **Relevance and novelty.** Check primary evidence, current guides, the whole corpus and pertinent literature on inference, uncomputation, reset with side information and communication before choice. Check [MeasRec](https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L43-L56), binary [RecordUse](https://github.com/amaybaum/incompleteness/blob/0c1f437e85598ad0d027d81a6f44b261ca5aa3b7/verification/programmes/oi-qm/reconstruction/record-use-914/RecordUse.lean#L180-L307), #1971 Transport, COPY-1, DIST-1 and Theorem G against their own access, coverage, calibration and response hypotheses. Could [#1938 L5–L6](../../oi-late-choice-and-marker-20261216/sources/verification/programmes/oi-qm/reconstruction/cumulative-access-1723/RESULT.md#L55-L56) already resolve a helper bypass or expose an unnecessary requirement to restore every auxiliary?
- **Power to discriminate.** Require a single explicit installation and supported histories witnessing that $R,E_0,E_1,S_1$ can coexist under the stated controls. Vary each operand at fixed competing inputs and require histories where the requests differ. Inspect causal paths, parity, identical drives, conserved differences, masks and invariant preparation classes before any scores. Verify what reaches each paid processor by its deadline. If both values already reach a capable combiner, check ordinary processing first.
- **Stop** for missing support, an unspecified essential input, unimplementable control, predetermined outcome, earlier result, routine decoding, matching, capacity, reset or immediate counterexample. State the decisive implication or first gap. No extension of admission to build a missing apparatus, search graphs or substitute another problem. If admitted, pursue the implication on paper with that installation as the sole candidate witness.

### Checks and decision after admission

Compare no contact, matched disturbance alone, the same information supplied at matched cost, acquisition and recovery. Check bypasses and source disturbance on paired starts and in distribution. In the release control waive **only** the information requirement on the $w$ and $c$ archive challenges. Match their physical loads and keep both requests and the final reread due. An unchanged attainable service supplies no evidence of a retention cost.

Fix positive branch weights from the declared producer before analysis, including vacancies and challenges. Let $B$ denote any service failure, including missing, premature, extra, late or false acts and failed reads. For each late strategy report $\max_{j=0,1}\Pr(B\mid d=j)$ and $\Pr(B)$ over all attempts. Keep the joint public history and outgoing state, prefix consistency and conditional errors. Exact service requires success on every supported history. A positive error floor requires a uniform bound over the claimed strategies. Equivalence requires agreement through every physically available continuation.

### Claude’s pendant as a design check

Use only the suggested four-cycle with permanent path $2-\ell-\ell'$ as the smallest illustration. Fix the N1 ring currents $(1,0,0,0)$, independent uniform previous symbols, arithmetic modulo five and the cube drive. Contrast four zero apparatus slots with just the current of $\ell$ and previous of $\ell'$ fixed at zero, the others independent uniform. No switch or selection. At tick four fix $Z=y_0(4)$, $X=y_0(3)$, $T=y_1(3)+y_3(3)$ and $R$ the two apparatus pairs. The proposed $H(Z\mid T)+H(X\mid R)=4/5$ bit for the fully prepared case is **unverified**. Separate this restricted statistic from all available side data. Check the bare N1 tick-three calibration and doubling control only under their own assumptions.

Removing A’s duplicate reader may let the path retain a decoding value. Inspect both parity histories and the kick to the ring. Ask whether the same histories supply the key, its delivery and an independent earlier service. A deficit below $\log_2 5$ would challenge a regional bound for that preparation. Dependence on supplied zeros would motivate tracing their source. Neither outcome establishes a per-site limit, a usable instrument or quantum behaviour. This sketch lacks a delayed selector and archive test. Use it only to challenge a necessary step in the theorem. Skip calculation if the outcome cannot discriminate. No matrix, extra tick or graph search.

## Interpretation and review

A surviving restriction must follow from the physical feedback and update to bear specifically on OI. Compare an equally resourced stationary classical controller and ordinary positive transport. Challenge the first use of global finiteness, microscopic reversibility or linearity, none mandatory. Test irreversible clearing and nonlinear contacts against necessity. Separate preserving a preparation class from producing it. Classify assumptions as derived in scope, additional, unresolved or incompatible. Keep mathematical, physical and empirical support separate.

Compare physically reachable preparations within one law. Changing the drive, conditioning the analyst’s sample or adding a free archive cannot demonstrate a transition. These classical labels admit a commuting quantum representation with unrestricted memory. M2 still needs the full operational qubit, M3 composition, auxiliaries and independent settings. Coherent addition, serial amplitudes, action phases and Born selection require separate sources. M4 needs independently defined conditions, an attainable member, necessity and an outside case under the same law. M5 separates classical accuracy across later access from a robust departure beyond the full matched quantum set including memory, losses and errors. Allow overlap and no separation.

A sourced construction or obstruction could change the next #914 instrument decision. Physical measurement sourcing remains **NOT PASSED**. P-C is unresolved. C, F2-B, the seven-symbol table and expanded searches stay deferred.

Before any launch an independent non-author should challenge the source, costs, strongest classical escape and power to distinguish outcomes. Return for redesign if the only test left is a decoder on granted inputs. Seek a new owner decision on the reviewed digest, freeze, execution, writer and narrow temporary exceptions under #914 for conditional analysis and #1723 for embedded feedback only. Both exceptions expire on completion, stop or exhaustion. Recommend audited WP-2 scientific checkpoints including the decision rule before analysis if authorized. Keep full plans and signed reports private.

Propose **120 elapsed minutes** including admission by minute 15, immutable handoff by 80 and 40 protected minutes for fresh independent reconstruction, challenge, focused recheck and disposition. One author, one reserved non-author reviewer and one coordinator. Stop early as above. Preserve assumptions, proof or counterexample, controls, failed attempts and evidence digests. Mark unchecked work unresolved. Paper only while the physical hypotheses are under test. Reserve any substantive Lean target for separately authorized work after novelty review. No trials, infrastructure, external contact or automatic extension. No acceptance, publication or merge authority.

## Evidence for the design

| Pin | What changes |
|---|---|
| [H1–H4](../../oi-successive-observations-20261217/Assessment.md#L9-L21) · #1975–78 · [third synthesis](../../oi-autonomous-capabilities-20261217/SYNTHESIS.md#L5-L19) | H1’s affine copy bound allows release through granted contacts. H2 warns that global independence can erase relevant correlations. H3 makes timely information decisive. H4 retains classical transport and helper alternatives. |
| [H5](../../oi-successive-observations-20261217/Assessment.md#L25-L48) · [cross-check](../../oi-successive-observations-20261217/sources/REVIEW-r4-technical-assessment.md#L197-L247) · 85abc7e | Conditional deficits coexist with equality for one fixed unsorted split. Pooling changes access. |
| [A](../../oi-autonomous-capabilities-20261217/assessment-evidence/A/RESULT.md#L40-L87) · 87f9f07 · [reconciliation](../../oi-preservation-review-20261217/Reconciliation.md#L25-L57) | Exact tick-two encoding, chance at four on the later demands and partial cube recovery at six distinguish a timely key from a late clue. Symmetry limits the six-tick entropy test. |
| [B](../../oi-autonomous-capabilities-20261217/assessment-evidence/B/RESULT.md#L17-L58) · e44b896 · [Claude §§2.5, 7–8](../../oi-preservation-review-20261217/external/REVIEW-AB-autonomous-readers-and-successive-capabilities.md#L143-L161) · 3441c77 | B stopped at classical matching with supplied contacts. Equating a lag with B’s hidden orientation would need a physical map. The pendant is a proposal. |
| [#914](../records/914-issue.json) · [#1958](../records/1958-issue.json) · [#1723](../../oi-successive-observations-20261217/sources/1723.md) · [#1973](../../oi-successive-observations-20261217/sources/1973.md) · [#1602](../../oi-successive-observations-20261217/sources/1602.md) · [governance](../source/Governance.md) | Planning snapshots and prior evidence guide this design. No prior grant carries over. |
