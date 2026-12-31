# Independent result review · F1 · The receiver at release

**PASS for the stated conditional results.** At [author commit][head] `0bc2eef85c45f7a5468482fca8336654ef86bfc7`, both complete examples fail on both signs. The full lag example also fails when only its local window is fixed. The small window and the weaker behaviour remain open. I found no material error and requested no correction. Scientific acceptance and preservation remain separate owner decisions.

**Goal link (§A.47).** For first-priority [#914 row 20][issue] and [#1723][self], which distinctions can an embedded observer acquire, retain, combine and use in later actions? Can one armed receiver acquire the mark with only the incident input changed, then use it for its first act? Does the original holder still distinguish the three inputs during that use?

I am Codex `forward_review`, independent of the proposal, plan review and scientific authorship. I checked the approved identifiers under the [owner decision][owner], the [assignment][assignment], [scope](SCOPE.md) and [admission](ADMISSION.md). I matched all 13 local author files to GitHub's blob IDs at the assigned commit and checked the earlier input records against the [base][base]. The commit identifies what I reviewed. The supporting inputs, checks and outputs are linked below.

## Reconstruction and controls

[My verifier](independent.py) uses no author code or cached fields. It starts vacancy from the [two turned clocks][vac], constructs the [small changes][small] and reads the two columns of the [full lag table][table] directly. Reflection exchanges axes. It does not generate the negative column by changing signs. Both channels and shared sites belong to a single field.

I stored unsigned values with blank 32768. Adding 32768 to each of the six inputs adds 65536 to the rounded drive, so unsigned lag subtraction modulo 65536 gives the correct unsigned output. At each step, in either direction, I visited the **entire rectangular box** containing both supports and the origin, enlarged by one on each face. Outside, all six middle inputs and the subtracted slot are blank and yield blank again. The bound covers cancellations and returns without an imposed boundary. I checked every reconstructed slice by forward replay, each inverse step and restoration of the edited pairs.

* All 22 [dynamics controls and seven scoring fixtures][controls] match, including the [reference data][caldata]. The doubled impulses spread to six faces with the right signs. The two diagonal preparations distinguish recurrence from cancellation. Six lower endpoints give blank at the centre, whereas a single lower lag returns the same endpoint. The crossing produces defect 21845. The other three comparisons distinguish addition, bypass and delayed cancellation. With two unit neighbours an unknown outer slot stays undetermined. Inserting 3 gives −2, while inserting zero would give 1.
* The clean synthetic triplet passes. A constant display fails decoding and action. A lag alone defeats clearance. Moving the act to 6 or retaining both 6 and 11 produces the respective event lists. In the [omitted-K controls][late] for both signs, erasing the bridges leaves L at −2x on slice 10 and F and H at −x on slice 11. B starts at 12 and A at 13. This catches a real late act. No synthetic fixture is an acquisition history.
* All 48 whole-pair SHA-256 values in [history.json](history.json) and [holder.json](holder.json) agree under the published encoding, including the implicit blank exterior. I compared the costs by cut, receiver occupancy at release, transitions, firing and holder inputs, displaced pairs and collisions. I reproduced every data row in [outside.tsv](outside.tsv) (6,780) and [leaves.tsv](leaves.tsv) (6,787). [Independent measurements](independent.json) include the SHA-256 of the combined history digest map as sorted compact JSON with final LF.

## What fails before the first act

For slice t the latest possible front from the incident half-space has coordinate sum at most max(0,t). A face changes the sum by at most one. A lag returns at its own site. This bounds **differences from the running vacancy** even when several inputs cooperate. The lag of cut t belongs to slice t−1. I found the following protected differences on the two initial slices.

| Example | Positive, older / current | Negative, older / current | Last violation before 9 |
|---|---:|---:|---:|
| Small | 11 / 10 | 11 / 10 | 3 |
| Full | 1055 / 790 | 1063 / 796 | 7 |
| Vacancy | 0 / 0 | 0 / 0 | None |

Vacancy stays silent throughout. Every signed start already has a nonblank matching B and A at cut 0. The holder lags in channel order are (1,0) and (0,−1) for the small example, (4424,2483) and (2481,4424) for the full example, and (0,0) on vacancy. Thus the [M1 initial ignorance and NoPrior tests][record] fail. A scorer looking only for transitions from blank pairs would find just the scheduled B at 10 and A at 11. It would miss the occupied start.

## Free exterior and behavioural challenge

I rebuilt W before replay. For a target k ticks from the nearer slice of the 8,9 pair, the paths to that slice cover Manhattan distances at most k of matching parity. The other slice permits k−1 instead, accounting for the local return. Shortest paths and two-step detours realize these distances in the dependency graph. This uses [locality][cone] as a dependence bound. It imposes no parity on the field. The union for both readers, the prefix, holder drives and edit inputs gives 188 lags and 243 currents. I matched the 67,253 site-time points by digest, checked the [recorded implications](projection.json) in derivation order and tested both directions of every complete equation at each reported stall.

**Full lag example.** At P = (2,2,5), W fixes the slice-9 current to zero and the three inward slice-8 neighbours to 32767, 32767 and 0. The other three neighbours are outside W, but their coordinate sums are 10. They must match vacancy at 8. P itself must match vacancy at 7. The actual forward row therefore gives 21845, independently of all other exterior choices. This conflict works on either sign.

I also inverted **only the 63 W entries** needed at the matching A on slice 5. The six currents at 6 in order B,S,X,V,N,M are (0,−x,0,−7282,0,0). With blank A at 5 they give −2428 or −2427 at 7, contradicting the observed zero. Equivalently those are the forced values at 5. This second obstruction survives removal of the source bound. Each sign has one earlier conflict whose inverse inputs all lie in W and 17 with the reach bound added.

**Small example.** Each earlier conflict has at least one unprotected leaf outside W. After 284 further implications per sign, 782 of the 1,159 inputs for the initial matching H lag remain open. The other inputs already agree with the supplied state. Correcting that lag requires changing at least one open input. Graph reach establishes no successful change or independent control of these inputs.

**Behaviour alone.** I removed the window values. The prescribed parents already force B at 10 and A at 11. No further whole row yields a value. At B on slice 7 the two terms −x,−x require a side sum in {x,2x,3x} to give zero drive. Three 16-bit sides cannot reach a nonzero multiple of 65536 after division by three here. C,E,F remain individually undetermined, including a free lag at B+2u in C's inverse. The condition cannot justify importing the full table's two large lags. Neither a stalled test nor success on the supplied interval gives a completion.

## Route, continuity and limits

On the supplied interval both examples pass pooled holder decoding at 7–9. B and A are blank then, and at 10 and 11 respectively copy the ordered holder reading at 9. I checked the six parents and lag, including both shared neighbours, for each channel. Removing the clock contact in either firing row suppresses its output. The other shortest route through X gives zero. Restoring X alone leaves the act, while restoring B alone or both suppresses it. The active A sequence x,0,−2x has no intervening blank pair. I checked both transfers onto vacancy, the shams and erasures. I reuse [the reviewed donor comparison][donors] for the remaining substitutions on these identical local inputs. A first act at 11 here says nothing about isolation on a longer history.

At 10 and 11 separately I compared all label pairs on both slots of both original H sites. **Only full positive and vacancy collide**, at 11 on the original and exact sham. The detector and bridge each supply 1. Their drive of 1 cancels the holder lag. Erasing both bridges changes only the matching bridge current at 10, restores the distinction at 11 and suppresses the act. This is classical feedback on that remainder. The negative input stays distinct and the small example retains all three labels. [Delayed access][access] can begin at 9 and end later. The actuator still records the label. No global erasure, failure of every later option or remedy preserving the act follows.

Under the [amended guidance][guide] and [premise ledger][ledger], the additional hypotheses include rounded Q, geometry, phase, release region, code, deadlines and mathematical edits. No finite total space or recurrence enters. REV first matters when inferring a unique past or earlier inputs from later data. With merging histories one bad preimage cannot exclude all others. The P contradiction needs only its forward row, reach and vacancy values. The holder comparison from supplied pairs is also forward. Neither transfers automatically to changed dynamics. Rounding is nonlinear from the first update. No microscopic superposition is assumed. These are conditional finite and paper implications. Direct replay tests every paired state in the specified comparisons. There is no new kernel result or incompatibility with OI foundations.

Physical attribution stops at the [joint preparation requirement][producer]. No independently supported forward supply for every admitted ready history, failure rates or weights are provided. The release failures block the front, joint write, detector removal, free passage and clock-removal qualifications. The 44 slots at 22 named sites, surrounding blanks, phase, residual fields and four slots per edit matter. A donor substitution supplies no matched delivery, disposal, reset or timely recovery. Under #914 these open questions require a consistent forward triplet and causal checks, with preparation under #866 and #1147 and weights under #1059.

## Reproduction and limits

From the record directory with the two earlier records in their sibling directories, use Python 3.12 on Linux with assertions enabled. Expect exit zero and identical JSON.

```sh
timeout -s KILL 35s prlimit --as=419430400 --cpu=34 --fsize=1048576 --core=0 -- python3 -B independent.py > check.json
cmp independent.json check.json
```

My invocation specified the three directories as positional arguments in order of this record, quiet receiver and passing signal. One CPU, standard library. On 15 December 2026 UTC a first invocation at 20:15:42 used an incorrect input directory and stopped loading calibration data after checking W, before any history (0.2371 s). With the paths corrected, the same code ran 20:15:46–20:15:59 (13.0874 s). Total measured serial time including both invocations was below 13.4 s of 90, peak child RSS 41,316 KiB under 512 MiB, scratch below 64 KiB of 64 MiB. Charged 48 of 96 histories through 13, including 29 calibrations, vacancy, four omitted-K runs including erasures, four failed candidates, two transfers and eight sham or erasure continuations. Round trips counted once. No author rerun, search, Lean, Lake or dispatch.

Retain the OI-superset objective, independent physical support and agreement with performed experiments within uncertainty. No empirical, quantum incompatibility, amplitude, Born, Bell, particle or gravity result follows. Physical measurement sourcing remains **NOT PASSED**. P-C unresolved. F2-B deferred. Claude suspended. Keep #873, Stage 1, Node 3, Q2R, #1059, native Bell, H-SDC, construction, flight and all unrelated gates. No adoption, publication, integration or merge.

[head]: https://github.com/amaybaum/incompleteness/blob/0bc2eef85c45f7a5468482fca8336654ef86bfc7/verification/programmes/oi-qm/reconstruction/forward-receiver-914/RESULT.md#L1-L80
[owner]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7747615512
[assignment]: https://github.com/amaybaum/incompleteness/pull/1965#issuecomment-7748283371
[issue]: https://github.com/amaybaum/incompleteness/issues/914
[self]: https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7688625361
[guide]: https://github.com/amaybaum/incompleteness/issues/1958#issuecomment-7746629660
[base]: https://github.com/amaybaum/incompleteness/commit/7f924aeeece995766c2de7c62f959c0c8751ac04
[vac]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/VACANCY.md#L15-L52
[small]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT.md#L78-L100
[table]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/CURRENTS.md#L7-L57
[controls]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/passing-signal-914/CONTROLS.md#L7-L31
[caldata]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/passing-signal-914/controls.json#L1
[late]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT.md#L102-L106
[record]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L21-L56
[cone]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/lean-mathlib/OIBridge/RegionTower.lean#L248-L307
[donors]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/quiet-receiver-914/RESULT-REVIEW.md#L27-L38
[access]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/meas-move-914-20261207/lean/MeasMove.lean#L40-L54
[ledger]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/papers/Main.md#L740-L750
[producer]: https://github.com/amaybaum/incompleteness/blob/7f924aeeece995766c2de7c62f959c0c8751ac04/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/pair-operation-source.md#L164-L178

Signed by Codex · `forward_review` · independent non-author F1 scientific and computational reviewer · 15 December 2026 · 20:09:49 to 20:18:10 UTC
