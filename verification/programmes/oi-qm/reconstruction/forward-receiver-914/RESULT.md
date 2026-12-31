# Can the same receiver acquire and use the mark?

**Neither example's complete states work from the common start.** Both require the receiver to distinguish the inputs at release. The full lag example also fails with its exterior free. Four local entries suffice to contradict arrival from the allowed source. The small example with its exterior free and the broader task both remain open.

**Goal link (§A.47).** For first-priority [#914 row 20][issue] and [#1723][self], as an embedded observer changes through its own observations, what necessary restrictions govern which distinctions it can acquire, retain, combine and use together in subsequent physical actions? Test the first action of a single armed receiver and separately ask whether the original holder stays readable through it.

## Where common preparation fails

[Admission](ADMISSION.md) stops physical attribution at joint preparation. No independent forward procedure for releasing either sign or vacancy on every prior ready history was supplied. The following is conditional on the stated rounded-Q dynamics and arrangements. The test requires the same apparatus on both signs and absence. At release **any finite changes** in either slot on coordinate sum at most zero are permitted. Everything else must match armed vacancy, even the blanks.

The [earlier receiver][old] started on vacancy. Turning two clock squares [kept vacancy quiet][quiet]. Each channel has a holder H, a bridge B and an actuator A. For either sign x = ±1 the matching channel is x. Each site carries the previous and current values, in that order. In the two supplied examples a holder at 9 controls which bridge starts at 10 and which actuator starts at 11 on a locally quiet prefix. The new test extends preparation and silence back to cut 0. The three levels of specification give different answers.

| Fixed data | Positive | Negative | Joint decision |
|---|---|---|---|
| Complete small pair at 9 | 21 protected slots wrong at release | 21 wrong | Excluded |
| Complete full lag example at 9 | 1845 wrong | 1859 wrong | Excluded |
| Small example on W | Free inputs remain | Free inputs remain | Open |
| Full example on W | Forced conflict | Forced conflict | Excluded |
| Necessary local behaviour alone | Implications stall | Implications stall | Open |

[Complete replay](REPLAY.md) reproduces every original slice and the silent vacancy. On all four signed starts both the matching bridge and actuator are already occupied at release. The holder pair across channels identifies the label before acquisition. The [initial ignorance and NoPrior conditions][record] fail. Counting only transitions after release would report exactly the intended starts. No triplet qualifies for a forward acquisition test.

[Projection onto W](PROJECTION.md) retains just the cut-9 inputs for the local prefix, both readers through 13 and the specified replacements. For the full example, at (2,2,5) three inward inputs (32767,32767,0) together with the zeros required by source reach force 21845 where W specifies zero. Even without the source restriction W forces an earlier nonblank actuator at 5. In the small example corrections would need to change at least one of 782 still undetermined inputs to the matching holder's initial lag. That is a necessary change, with no demonstrated repair. The behavioural task does not require either exact window.

**Decision for F1.** Retain the local use checks. Exclude both complete examples and the full example's exact window as candidates for the same prepared receiver at this geometry and timing. An actual finite completion and checked forward history are still required under #914. The release failure blocked tests of the source-only front to H by 3, fresh joint write by 7, detector dependence, free clearance through 11, clock removal and full causal qualification. No eligible history supplies the matched inputs for a mixed-effect acquisition comparison. [The donor and route evidence][route] applies only on the supplied interval. A later return or path in the graph cannot certify an earlier causal route.

## Resources and access

Each site holds two 16-bit slots. The 22 named receiver sites require 44 slots including blanks. Both clocks need alignment and a common phase at release. The table counts occupied slots on the whole lattice. For transfers to vacancy, replace both H pairs at 9. For the failed starts keep all differences and residual fields. The [complete counts by cut](history.json) include differences from freely running vacancy at the receiver and on the incident side.

| History | At release | At 9 | At 11 | At 13 |
|---|---:|---:|---:|---:|
| Vacancy | 6 | 6 | 6 | 10 |
| Mark supplied on vacancy, either sign | 6 | 7 | 9 | 13 |
| Small, either failed start | 28 | 9 | 24 | 23 |
| Full +, failed start | 2764 | 22 | 69 | 316 |
| Full −, failed start | 2835 | 28 | 102 | 422 |

The route from H through B to A takes two ticks. The held actuator current returns to −2x at 13. All other fields remain in the paired histories, with no assumption of timely access. Replacing two pairs handles four slots and requires preserving displaced information to undo the edit. Supplying the mark this way gives no physical delivery, preparation, waste handling or reset. There is no valid acquisition arm for a matched comparison of disturbance against a freely passing source. No timely physical reuse of the other outputs has been established. [Redistribution][return] and [matched diversion][cost] can change later options under their own laws. Acquisition-specific costs here remain unresolved.

## Separate diagnostic · loss at the original holders

The [#1958 nomination][nomination] asks whether decoding continues **at those same two sites** through the act. [M2 and the pairwise criterion][record] require distinct labels to give distinct observations at each cut. Extend the checked 7–9 prefix only to 10 and 11, separately. Write the lag and current at H+ followed by the lag and current at H−. Vacancy is (0,0,0,0) everywhere in this table.

| History | Positive | Negative | Collisions with another label |
|---|---|---|---|
| Either example at 10, all arms | (1,0,0,0) | (0,0,−1,0) | None |
| Small at 11, all arms | (0,−1,0,0) | (0,0,0,1) | None |
| Full at 11, original and sham | (0,0,0,0) | (0,0,0,1) | Positive with vacancy |
| Full at 11, both bridges erased | (0,−1,0,0) | (0,0,0,1) | None |

The full positive loses the vacancy distinction at 11 despite successful local delivery. Both signs still separate. Replacing both holder pairs by themselves at 9 preserves every slot. Replacing both bridge pairs by vacancy at 10 changes just the matching bridge current at that cut. For full positive the detector contributes 1 and the bridge contributes 1 at 10. The other four terms vanish. The resulting drive G(2) = 1 cancels the holder lag 1. Erasure gives G(1) = 0 instead. Restoring this distinction also suppresses the act. The comparison diagnoses classical feedback on this remainder. It supplies no physical remedy preserving the act.

The small history maintains three-way separation. Thus the loss is contingent even among the two supplied local successes. [Delayed access][access] starts within the retention window and can end later. The earlier local handoff remains valid. The actuator still records the label at 11 on the unedited triples. No helper, stored copy or log was included in the holder observation. Neither global loss, the loss of a later option nor a necessary cost of acquisition follows.

After [replay](REPLAY.md) run the [diagnostic](holder.py) and compare the [record](holder.json).

```sh
timeout -s KILL 10s prlimit --as=469762048 --cpu=10 --fsize=4194304 --core=0 -- python3 -B holder.py scratch
cmp scratch/holder.json holder.json
```

Expect exit 0 and byte equality. The eight continuations are the shams and erasures on both signs in each example. The record gives every state comparison, collision, displaced pair and input to the tick-11 holder equations in signed coordinate-axis order with the lag last.

## Scope and evidence

| §A.47 condition | Status |
|---|---|
| Consequences of the specified dynamics | Derived conditionally by exact arithmetic and finite replay. The two input traces in [PROJECTION.md](PROJECTION.md) distinguish a forward contradiction from one using inversion. |
| Specific apparatus | The six-face rule, 16-bit slots, exact phasing, source region, blank complement apart from stock, code, parent restrictions and deadlines are additional hypotheses of this test. Diagnostic replacements are mathematical edits. No new physical premise. |
| Incompatibility within this comparison | Both complete endpoint choices and the full lag window conflict with the common release. No incompatibility with OI foundations is established. |
| Unresolved | The small window, general behaviour, preparation, passage, acquisition, matched costs and physical access still require a consistent, independently supported forward realization and causal checks under #914. |

Under [Main's premise ledger][ledger], the second-order update is a model choice. Finite support at finite times uses locality and stability of the blank background on an **infinite** lattice. No finite total space or recurrence is needed. Reversibility first enters when determining the past from later slices. Global retention of distinct paired states under this bijection gives no physical recovery procedure. An irreversible extension could admit multiple pasts. The four-slot forward conflict and the conditional holder check from supplied states need only their respective forward rules and inputs. Neither transfers to a changed row without justification. Rounding is nonlinear from the first update. No superposition of separate runs is used.

[Registered scope](SCOPE.md) · Author evidence for independent review under #914. Exact sparse calculation tests whole histories including modular endpoints. Existing graph and record results supply criteria. No new kernel result or general reachability proof. Independent reconstruction must check the inputs, whole pairs, free-exterior reasoning and route before reliance. Scientific acceptance and preservation are separate owner decisions.

**Author run.** All controls passed. The three commands in [REPLAY.md](REPLAY.md), [PROJECTION.md](PROJECTION.md) and this record ran once each, in that order. They used 40, 0 and 8 histories respectively, including controls, edits and failed candidates. No other attempts. Serial computation and data checks used under six seconds, with peak reported process memory below 32 MiB and scratch below 2 MiB. These are execution observations, independent of the deterministic file comparisons.

Keep [OI-superset][goal], independent physical grounds, coverage and agreement with performed experiments within uncertainty. No experiment is assessed. No quantum incompatibility, path amplitude, Born selection, Bell, particle or gravity conclusion follows. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. F2-B stays deferred. Claude remains suspended. Retain #873, #1059, Stage 1, Node 3, Q2R, native Bell, H-SDC, construction and flight gates and all unrelated stops.

Signed by Codex · forward_author · F1 scientific author · 15 December 2026 UTC

[issue]: https://github.com/amaybaum/incompleteness/issues/914
[self]: https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361
[old]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/passing-signal-914/RESULT.md#L5-L31
[quiet]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/VACANCY.md#L15-L52
[record]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[route]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT-REVIEW.md#L27-L38
[return]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/measurement-return-914/RESULT.md#L5-L24
[cost]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/recovery-options-914/RESULT.md#L5-L20
[nomination]: https://github.com/amaybaum/incompleteness/issues/1958#issuecomment-7743193923
[access]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[ledger]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/papers/Main.md#L740-L750
[goal]: https://github.com/amaybaum/incompleteness/issues/1169#issuecomment-6891338304
