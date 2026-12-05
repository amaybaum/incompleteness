# Detection–erasure unification — matched-setting amendment

**Goal link (§A.47).** Item served: the detection–erasure unification scope under #914, owner decision 2. The work would decide whether the accepted construction admits one independently motivated matched setting that meets all three of that decision's conditions, and so whether an added comparison is run. It decides nothing about physical sourcing. Native readiness (#1147) and physical probability selection (#1059) keep their higher priority.

**Authority.** Owner decision 2 at [#914 comment 7359862656][auth] (owner `amaybaum`, recorded on 2026-12-02): "One bounded amendment adds one independently motivated matched setting. At that setting the earlier detector record does not identify the marker reference, with no physically accessible record hidden. The later marker read reveals previously inaccessible correlations, and the earlier record and its unconditional law are unchanged. The amendment needs independent acceptance before the added comparison runs." The original two settings serve as negative controls, and their established outcomes are cited from the accepted result, not recomputed. This is a paper-only plan. It runs nothing, adds no gate or tooling, and adopts no premise.

**Pins.** Files on this branch are cited at `feb43f272d27efb03357baec394b20e43e823d39`: the accepted plan [01-DETECTION-ERASURE-UNIFICATION.md][plan] (SHA-256 `51bccdada3c3a71d1b5bcdfd71922813b9df3fd7af771fa6fd10d59edbaca571`), the accepted result [1-DETECTION-ERASURE-UNIFICATION-RESULT.md][res] and [PLAN-REVIEWS.md][rev]. Files on `main` are cited at `0907679d79ab0dea95e8c17fb87e4632b206ce94`: the capture result (CAP), the erasure result (ERA) and the fixture (FIX).

**Outcome of the derivation, stated here and derived in §4.** Within the class of §2, no setting meets conditions (R-1) and (R-2) together. Two independent obstructions each exclude the whole class: the final exposure counters identify the marker reference whenever the conditional detector laws can differ, and the drive ledger's switch-on work identifies it at every setting. The amendment therefore adds no setting and no comparison to run.

## 1. What this amendment changes and leaves unchanged

**Changes.** The accepted plan places settings other than \(\phi=\pi/2,\pi/3\), "including a setting matched to remove the early marker information", out of scope pending a separate decision ([plan L148][plan-148]). Decision 2 is that decision. This amendment adds: the conditions (R-1)–(R-3) in the plan's own terms (§2); the class of candidate settings and the independent-motivation criterion, fixed before any setting is examined (§3); the derived obstruction for that class (§4); one named conditional hypothesis used only to scope the obstruction (§5); new checkpoints A0–A7 (§7); and outcome classes for this amendment (§8).

**Leaves unchanged.** The accepted plan file, its hash and every element K0 fixes: the fixture, the references \(I_a=J\), \(I_b=3J/2\), the detector and both stock arms, the clock, the tick-5 reader and its contact graph, the bins, \(\mu_0\), the choice policies, the access levels α, β, γ, Benchmark B, the decision rule, controls C1–C3 and CC1–CC6, checkpoints K0–K9 and the outcome classes. The accepted result and its script are unchanged, and nothing in them is recomputed. Physical measurement sourcing remains **NOT PASSED**.

## 2. The three conditions in the accepted plan's terms

Each is assessed per stock arm on the complete \(t_w\) record of plan §3 ([plan L61][plan-61]), with no field masked.

- **(R-1) No identification of the reference.** At each access level α, β and γ, the selector draw \(s\) is not a function of the \(t_w\) record: the audit class of [plan L73][plan-73] is *no marker identification* or *partial distinguishability*, not *complete marker identification*. This is the reading of "does not identify" that Benchmark B itself satisfies at \(0<|\cos\phi|<1\), where the port outcome partially distinguishes the marker branches, and it is the reading of the plan's positive class ([plan L136][plan-136]). The obstruction of §4 holds a fortiori under the stricter reading *no marker identification*. Hiding the counters, contact log, pulse ticks, drive ledger or any other accessible field is excluded by decision 2.
- **(R-2) Non-vacuous late access.** On the read route under policy (i), the conditional detector laws at α differ across the marker branches \(a,b\): the negation of the plan's *no late-access content* class ([plan L140][plan-140]).
- **(R-3) Earlier record and its law unchanged.** (P) holds for the declared reader, and the complete earlier unconditional law is the same across fixed routes and policy (i) mixtures (R8).

(R-3) holds at every setting of the class. The reader's update and contact graph ([plan L53][plan-53]) do not depend on \(\phi\) and have no edge into \(Z\). The accepted result establishes (P), (E) and the route invariance of the complete earlier law at both original settings ([res §3][res-k4], [res Q4][res-q4], CC5). The amendment's question therefore reduces to (R-1) and (R-2).

## 3. Candidate class and independent-motivation criterion

These are fixed before any setting is examined. A setting is a candidate exactly when it meets M1–M4.

- **M1. Source of the setting.** The setting is specified from Benchmark B and the fixture alone, without reference to any detector record, audit class or comparison output.
- **M2. Within the accepted construction.** Every hypothesis of plan §2 holds unchanged, so that the accepted checkpoints apply without amendment: integer increments \(e_i=8U_i\) for both references (R1), no wrap modulo 32 in both stock arms, at most one threshold opportunity per edge, and R2–R10. Only \(\phi\) on the original phase axis varies.
- **M3. Benchmark B has the target property at the setting.** B's conditional port-0 probabilities \((1\pm\cos\phi)/2\) differ, so \(\cos\phi\ne0\). B's port outcome does not identify the marker branch, so \(|\cos\phi|\ne1\).
- **M4. Preparation law.** \(\mu_0\) as fixed in plan §3 ([plan L57][plan-57]), with the selector draw independent of every other field. A correlation between \(s\) and the detector's supplied fields would be put in by the supplied law rather than produced by the marker–signal contact, and it falls outside the class.

**Eligible set.** With \(c=\cos\phi\), R6 gives \(U_0=(1+c)/2\) at \(a\) and \((1-c)/2\) at \(b\) ([ERA L15–L20][era-15]). Integer increments require \(c\in\{k/4\}\). No wrap requires \(x_i^{\rm in}+4e_i<32\) at both references. The blank arm admits \(|c|\le3/4\), and the precharged arm admits \(|c|\le1/2\), because \(c=\pm3/4\) gives a port-1 count of 32. M3 excludes \(c=0,\pm1\). The eligible set is \(\cos\phi\in\{\pm1/4,\pm1/2\}\), which contains the original \(\pi/3\). A tie-break was to be fixed for a non-empty set of settings meeting (R-1) and (R-2): the smallest eligible \(|c|\), then the smaller \(\phi\in(0,\pi)\). Section 4 shows that set is empty, so the tie-break is not used.

Exact final counters \(x(4)=x^{\rm in}+4e\) over the class, from CAP's counter rule ([CAP L9][cap-9]):

| \(c\) | Blank, \(a\) | Blank, \(b\) | Precharged, \(a\) | Precharged, \(b\) |
| --- | --- | --- | --- | --- |
| \(0\) | \((16,16)\) | \((16,16)\) | \((16,20)\) | \((16,20)\) |
| \(1/4\) | \((20,12)\) | \((12,20)\) | \((20,16)\) | \((12,24)\) |
| \(1/2\) | \((24,8)\) | \((8,24)\) | \((24,12)\) | \((8,28)\) |
| \(3/4\) | \((28,4)\) | \((4,28)\) | wrap | wrap |

Negative \(c\) exchanges the \(a\) and \(b\) columns. The \(c=0\) and \(c=1/2\) rows are the original settings, and they agree with the accepted result's counters ([res L139][res-139]).

## 4. Derived obstruction for the class

**L-β (counters).** For every \(\phi\) in the class, every stock arm without wrap and every supplied law \(\mu\), the final counters at \(t_w\) are \(x_i(4)=x_i^{\rm in}+32U_i^{s}\). They do not depend on \(q\), readiness, funding or delivery, because the counters continue their additions through tick four whatever the contacts do ([CAP L9][cap-9], [CAP L34][cap-34]). Hence \(x_0(4)-x_0^{\rm in}\) is \(16(1+c)\) at \(a\) and \(16(1-c)\) at \(b\). If \(c\ne0\), \(s\) is a function of the β record for every \(\mu\), and (R-1) fails at β and at γ, which contains β. The counters are in β and in \(Z\) ([plan L61][plan-61], plan §5). Excluding them would hide a physically accessible record.

**L-0 (coincident energy pairs).** If \(c=0\), both references give the energy pair \((1/2,1/2)\) ([ERA L19][era-15], [ERA L54][era-54]). The detector schedule from \(t_o\) to \(t_r\) is then the same function of the stock, \(q\) and the supplied fields for both references, and only the reader output depends on \(s\). Under M4 those inputs are independent of \(s\), so the conditional law of the α record given the late label equals its unconditional law, and (R-2) fails.

**Consequence.** Every setting of the class has \(c=0\) or \(c\ne0\), so (R-1) and (R-2) do not hold together at any \(\phi\) in the class. This uses neither γ nor the drive.

**L-γ (switch-on work), independent of L-β and L-0.** Under the stipulated action contact, the drive supplies \(gI_RI_M=\omega I_M\) at switch-on and the fixture records drive work from switching contacts ([ERA L9][era-9], [FIX L14][fix-14]). The ledger therefore carries \(\omega I_M\) at \(t_w\): \(E_*\) at \(a\) and \(3E_*/2\) at \(b\) ([res L14][res-14]). The late action label is the bin of \(I_M/J\) ([ERA L11][era-11]), and the bins are disjoint intervals of \(I_M\). Hence for every \(\phi\), every \(\mu\), and every marker preparation supported in the bins, not only the two prepared atoms, the late label is a function of the γ record. The only late status that γ does not fix is fail, which depends on \(F_M\) and not on \(s\). (R-1) fails at γ throughout. The accepted result's reading 2 notes that the marker's prepared free energy, if it were also an accessible preparation field, gives the same conclusion ([res L189][res-189]).

**Negative controls (established, cited, not recomputed).** The lemmas reproduce the established outcomes at the original settings. At \(\pi/2\) (\(c=0\)): no marker identification at α and β under \(\mu_0\), and no late-access content (L-0). At \(\pi/3\) (\(c=1/2\)): complete identification at β for every \(\mu\), through the final counters (L-β). At both settings γ gives complete identification through the switch-on work (L-γ) ([res L132–L139][res-audit], [res L176–L181][res-classes]). As a nonvacuity check, α alone is only partial at \(\pi/3\) precharged ([res L137][res-137]). The identification there comes from the β fields that L-β uses, and not from the port flag. If any lemma disagreed with these established outcomes, the obstruction would be void (§8).

**Scope.** The obstruction is derived for the class M1–M4. It does not cover settings that break an M2 hypothesis: a \(\phi\) with non-integer increments, or a wrap, is outside the accepted construction, and the plan would class it INCONCLUSIVE. L-β and L-0 rest on three properties of the construction. Each reference produces one deterministic energy pair (a single phase level per label, [ERA L15–L20][era-15]). The port response is deterministic given that level. The counter record is injective on energy pairs without wrap. Escaping them needs one of three changes: a marker preparation with several phase levels inside a label, a changed port response, or a detector whose accessible record is coarser than its counters. The first is a design over the marker preparation and the second a change of fixture. The plan places both out of scope ([plan L148][plan-148]), and decision 2 admits no further expansion. With the stipulated drive, L-γ excludes the first as well. The third would hide an accessible record. This amendment proposes none of them.

## 5. Named conditional hypothesis (scoping only, not proposed)

**H-EQW (equal accessible marker work).** A changed marker preparation and drive keep \(\xi_a=0\), \(\xi_b=\pi\), and give identical accessible \(t_w\) records for the two references: preparation work, switch-on and switch-off work, and drive ledger.

- **Status:** posited, for scoping only. It is not adopted, not proposed for adoption, and not carried into any comparison (§A.29, §A.50 item 6).
- **What it would remove:** L-γ only.
- **What it leaves:** L-β and L-0 read no drive or preparation field, so under H-EQW the class of §3 is still empty.
- **Compatibility with the fixture:** H-EQW cannot hold for the fixture's harmonic marker under the action contact. The marker energy is \(\omega I_M\) and \(\xi=2\pi I_M/J\), so \(\xi_b-\xi_a=\pi\) forces \(\omega(I_b-I_a)=(n+\tfrac12)E_*\ne0\). The hypothesis would need a different marker system.

Because H-EQW rescues no setting, the amendment asks no owner decision on it.

## 6. Criteria and controls

- **Reused, unchanged.** Benchmark B ([plan L33][plan-33]), derived from the quantum protocol; the decision rule of plan §6; controls C1–C3 and CC1–CC6 of plan §7; checkpoints K0–K9 of plan §8. Their established results stand as recorded in the accepted result. Since no added setting is specified, none is rerun.
- **Negative controls.** The two original settings, with the outcomes cited in §4. Their role here is to instantiate each branch of the obstruction: L-0 at \(\pi/2\), L-β at \(\pi/3\), and L-γ at both.
- **Exactness.** Every value in §§3–4 is an exact integer or rational. No floating-point value is used.
- **Contingent path.** This path applies only if review refutes the obstruction by exhibiting a setting in the class that meets (R-1) and (R-2). That setting is then entered through M1–M4 and the tie-break of §3. The added comparison reuses the accepted plan's §§3–9 with only \(\phi\) changed, and the verdict text is generated from the computed quantities only over green controls.

## 7. Invariant → checkpoint table (§A.41), new rows

| Invariant asserted | Checkpoint |
| --- | --- |
| This amendment's text is fixed before review and acceptance | A0: the reviewer records this file's exact SHA-256 and verdict in PLAN-REVIEWS.md |
| The eligible set and the counter table of §3 are exact, and only \(\cos\phi\in\{\pm1/4,\pm1/2\}\) meets M2–M3 in both arms | A1: hand enumeration of \(c\in\{k/4\}\), \(x^{\rm in}+4e_i\) for both stocks and references |
| Final counters are independent of \(q\) and of every supplied field, and injective in the energy pair without wrap | A2: check of L-β against CAP L9 and L34 and against the model as executed ([res L11–L15][res-model]) |
| At \(c=0\) the detector schedule does not depend on \(s\) | A3: check of L-0 against ERA L19 and L54, and against the result's \(\pi/2\) rows |
| The switch-on work is \(\omega I_M\) and the label is a function of \(I_M\) for every preparation supported in the bins | A4: check of L-γ against ERA L9 and L11, FIX L14 and result L14 |
| The lemmas reproduce the established outcomes at \(\pi/2\) and \(\pi/3\), and the \(\pi/3\) identification comes from β fields | A5: comparison with result L132–L139 and L176–L181, including the partial α class at L137 |
| L-β and L-0 read no drive or preparation field (H-EQW scope) | A6: field-by-field check of the inputs to L-β and L-0 |
| (R-3) holds at every setting of the class | A7: the reader's update and contact graph (plan L53) contain no \(\phi\) and no edge into \(Z\); established results at result §3 and Q4 |

## 8. Outcome classes for this amendment

- **Obstruction accepted.** A0–A7 pass and the reviewer accepts. Decision 2's added comparison has no admissible setting in the class. Nothing is executed. The accepted result's classes are unchanged.
- **Obstruction refuted.** The reviewer exhibits a setting in the class that meets (R-1) and (R-2), or a lemma fails its checkpoint. The amendment is revised to name the setting under §3 and is re-reviewed. The added comparison runs only after that acceptance, along the contingent path of §6.
- **Class scope disputed.** The reviewer finds that M1–M4 exclude a setting that decision 2 covers. The finding is put to the owner. The class is not widened by the author.
- **VOID.** A lemma's predictions disagree with an established negative-control outcome (A5), or an arithmetic value of §3 is wrong (A1). No obstruction is stated until the defect is corrected and re-reviewed.

## 9. Review and execution

One independent non-author reviewer reviews this exact file against decision 2, the accepted plan, the accepted result and the cited CAP, ERA and FIX lines. The reviewer records the verdict and SHA-256 in PLAN-REVIEWS.md. If the obstruction is accepted, there is no added comparison and nothing to execute. If review leads to an accepted revision that names a setting within the class and introduces no new hypothesis, the added comparison then proceeds under decision 2. If any revision introduces a named hypothesis, H-EQW or a changed marker, detector or fixture among them, the owner is asked before execution (§A.50 item 6), together with any freeze the owner requires (§A.50 item 5). Physical measurement sourcing remains **NOT PASSED**. QPHEN (#1210), H-Bell's O-K2 (#1060, #914) and QX-6 (#1210) keep their gates, and the existing deferred statuses are unchanged.

[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7359862656
[plan]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md
[plan-33]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L33
[plan-53]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L53
[plan-57]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L57
[plan-61]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L61
[plan-73]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L73
[plan-136]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L136
[plan-140]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L140
[plan-148]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/01-DETECTION-ERASURE-UNIFICATION.md#L148
[res]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md
[res-model]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L11-L15
[res-14]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L14
[res-k4]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L37-L51
[res-q4]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L82-L87
[res-audit]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L132-L139
[res-137]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L137
[res-139]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L139
[res-classes]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L176-L181
[res-189]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/1-DETECTION-ERASURE-UNIFICATION-RESULT.md#L189
[rev]: https://github.com/amaybaum/incompleteness/blob/feb43f272d27efb03357baec394b20e43e823d39/verification/programmes/oi-qm/reconstruction/detection-erasure-unification-914-20261202/PLAN-REVIEWS.md
[cap-9]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L9
[cap-34]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L34
[era-9]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L9
[era-11]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L11
[era-15]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L15-L20
[era-54]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md#L54
[fix-14]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/SHARED-FIXTURE.md#L14
