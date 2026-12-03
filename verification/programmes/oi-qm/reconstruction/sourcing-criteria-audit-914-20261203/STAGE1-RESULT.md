# Stage 1 result: information persistence on `main` (Q-A)

**Standing.** This is Stage 1 of [PLAN.md](PLAN.md), accepted at
`4ad5cd532d5d3fa7f56b9be10e125e3013725284` ([PLAN-REVIEW.md](PLAN-REVIEW.md)). The corpus is `main`
at `0907679d79ab0dea95e8c17fb87e4632b206ce94` together with the plan. The work is paper-only and no
computation was run. Every verdict here is a proposal for the independent result review, and the
composition derivation in §2 is a new paper derivation for that review. No criterion or sourcing
status changes, and physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** Under #914, decide whether `main` establishes a connected acquisition,
transfer, storage and delayed-retrieval sequence under Main's §3.2 rule. If it does not, name the
first concrete gap and the investigation that would close it.

**Target.** The target is the owner's definition (#914 comment 7368655666, `amaybaum`, recorded
2026-12-03T05:21:41Z), quoted in PLAN.md §0: "Information persistence is the physical realizability
of acquiring, transferring, storing and subsequently retrieving information through ordinary
substratum dynamics, with sufficient fidelity and duration for its intended operational use. The
information need not remain encoded in the same physical configuration throughout the process." The
authority is #914 comment 7368335270 (`amaybaum`, recorded 2026-12-03T05:03:53Z), quoted in PLAN.md
§0. No other off-`main` item is used.

**Instance.** The instance is posit-ledger item (xiii) on the simple-cubic graph of item (x), with
\(q=2\) and \(F\) the nearest-neighbour sum: \(u'_x=\sum_{z\sim x}u_z+v_x\), \(v'_x=u_x\)
(`papers/Main.md` L298, L740). Writing \(v_t=u_{t-1}\) gives
\(u_{t+1}(x)=\bigoplus_{z\sim x}u_t(z)\oplus u_{t-1}(x)\).

Abbreviations, with `…/` for `verification/programmes/oi-qm/reconstruction/`:
- **BT** is `…/reversible-readiness-914-20261202/B-TRANSPORT-RESULT.md`. It has an independent
  non-author result review (`…/reversible-readiness-914-20261202/SYNTHESIS.md` L3) and uses this
  rule on the periodic box \(\mathbb Z_{24}\times\mathbb Z_4\times\mathbb Z_4\) (BT L7).
- **CT3** is `verification/audits/physical-realization/ct3-r2b-q2-period-and-cycles.md`.
- **BN** is `…/hobs-accessibility-wave-914-20261201/B-NATIVE.md`.

**Transverse reduction.** BT L7–L10 gives the following exact reduction. On a transversely uniform
state, each pair of opposite transverse neighbours carries equal values, which cancel in
\(\mathbb F_2\). The rule then becomes the one-dimensional recurrence
\(u_{t+1}(j)=u_t(j-1)\oplus u_t(j+1)\oplus u_{t-1}(j)\) on \(\mathbb Z_{24}\). CT3 studies this same
rule on a ring of \(L\) sites (CT3 L18–20). Two of its results are used:
- Lemma 1 (L32–46): every solution is \(f(n-t)+g(n+t)\), a sum of a right-moving and a left-moving
  component.
- Corollary (L86–90): \(\operatorname{ord}(F_L)=L\) for even \(L\), so \(u_{t+24}=u_t\) on
  \(\mathbb Z_{24}\). The exact check W2 runs to \(L=24\).

BN's update (L9–10) is the same recurrence, so its trace also lifts exactly to the §3.2 rule under
transverse uniformity. Its four-tick cone from sites 0–2 stays within \(|j|\le6\) and does not wrap
on \(\mathbb Z_{24}\).

## 1. Links

All levels below are read from what each line shows, not from the record's own label.

| Link | Verdict | Evidence (`main`) | Level shown | Fidelity, duration | Carrier | IR |
| --- | --- | --- | --- | --- | --- | --- |
| 1. Acquisition | established | Main L298 and L306: one step writes \(u_z\) into \(u'_x\) for every \(z\sim x\). BN L26 gives the explicit trace, which lifts as above. | R-o (exact algebra on the specified rule) | exact; one tick | \(u_x\) at a neighbour of the source site | holds over both values of the acquired bit. Any fixed inputs to \(u'_x\) that do not depend on the source give \(u'_x=u_z\oplus\text{const}\); blank inputs are not needed. |
| 2. Transfer | established | BT L7, L13: on the transversely uniform sector, the supplied profile moves as \(u_t(j)=a_{j-t}\). CT3 Lemma 1 shows that every solution of the reduced rule is a sum of directed components. Corroborated by `…/law-lift-914-20261130/REPORT.md` L78–79 and L270 (on \(K_\sigma\), under the three-dimensional rule at \(q=2\), the update acts as a shift along a body diagonal) and by `…/cenv-screen-20261127/REPORT.md` L154–164 (the invariant right-moving sector \(L_+\) of the one-dimensional rule). | R-o (exact) | exact; one plane per tick | moving planes; the carrier changes site every tick | holds over both values of each bit (BT L13). Transverse uniformity is supplied. |
| 3. Storage | established | BT L15 and L43: the field retains every profile entry, and \(u_{24}(0)=h\). CT3 Corollary (L86–90): \(u_{t+24}=u_t\) on \(\mathbb Z_{24}\). | R-o (exact) | exact; at least 24 ticks, the period of the box | the whole transversely uniform field | holds over \(h\in\{0,1\}\) |
| 4. Delayed retrieval | established in the plan's narrow sense | BT L31: the receiver's current value at tick 5 is \(b_1\) and at tick 10 is \(b_2\). BT L43: at tick 24 it is \(h\). §2 gives a 24-tick delay. | R-o (exact; the later native receiver state is a function of the stored value) | exact; 5, 10 and 24 ticks | receiver site | holds for the native dependence. Retrieval into a separate held record is not native: the ideal read interface is supplied (BT L33), with record reuse at BT L35. |

No result on `main` shows, under this instance, an executing read that writes the retrieved value
into a further held record.
- `verification/audits/foundations/p8-p12-forward-request-1411-20261119/RESULT.md` L255 and
  `verification/audits/foundations/p8-p12-rounded-cubic-20261119/RESULT.md` L166 corroborate this:
  both state that executing read coupling remains open. The rounded-cubic record concerns the binary
  rounded cubic rule, another instance (§4), so it corroborates the gap by analogy, not for this
  instance.
- BN L26–36 shows a native use of a held value: \(u_2(4)\) depends on the held \(v_1(2)\). The trace
  lifts exactly, but it is not counterfactually isolated (L38), it fails replay exclusion (L44), and
  its blank and its input are externally specified (L46).

## 2. Composition (new paper derivation)

No result on `main` states the four links as one sequence. The narrow-sense composition follows on
the transversely uniform sector from BT L7–L10 and CT3 L32–46 and L86–90.

**Construction.** Use BT's box. The supplied preparation is:
- every field transversely uniform;
- \(u_{-1}\equiv0\);
- \(u_0(j)=b\) at \(j=0\) and \(0\) elsewhere.

This is the configuration of BT's L41 control.

**Steps.** All arithmetic is in \(\mathbb F_2\).
1. **Acquisition.** \(u_1(1)=u_0(0)\oplus u_0(2)\oplus u_{-1}(1)=b\), and likewise \(u_1(-1)=b\).
2. **Transfer.** \(u_1(0)=0\) and \(u_1(2)=0\), so
   \(u_2(1)=u_1(0)\oplus u_1(2)\oplus u_0(1)=0\). The value leaves site 1. By CT3 Lemma 1 the field
   is a sum of directed components \(f(n-t)+g(n+t)\), so the acquisition output already consists
   of moving components. No producer of a directed profile is needed.
3. **Storage.** The update is a bijection, and \(F_{24}^{24}=I\) (CT3 Corollary).
4. **Delayed retrieval.** \(u_{25}(1)=u_1(1)=b\) exactly, for both values of \(b\), at a delay of 24
   ticks after acquisition.

**Supplied preparations.**
- transverse uniformity;
- fixed source-independent values elsewhere, here zero;
- the source value at \(u_0(0)\).

By linearity, any other fixed source-independent background gives \(u_{25}(1)=b\oplus\text{const}\).

**Scope.** The tick-25 dependence follows from the period of the whole field. The source plane is
part of that field and returns with it (\(u_{24}(0)=b\)), so the system variable and the record are
not separated. Retrieval is narrow-sense, as in link 4. The carrier changes between links, which the
owner's definition allows.

**Verdict.** Composition is established in the narrow sense on the transversely uniform sector of
the §3.2 rule, by the derivation above, subject to the independent result review.

**Remaining gap.** Two items remain open:
- an executing read that writes the retrieved value into a further held record;
- observer-record adequacy (§3).

A native process that produces transverse uniformity is also supplied rather than shown. It is a
preparation condition shared with BT L13, and it is not the first gap for Q-A.

## 3. Adequacy

1. **Against (C2-structural): positive**, by reversibility. Main L76: "In a bijective realization
   reversibility supplies this retention for every law". Main L76 states no numerical window. This
   part concerns a hidden record and was positive in advance (PLAN.md §6).
2. **Observer-record adequacy: not shown.** No named use on `main` fixes an observer-record delay
   and fidelity for an experiment class. The composed sequence ends at narrow-sense retrieval, not
   at a held observer record.
3. **(C2-structural) does not stand in for observer-record adequacy.** Owner's correction, as relayed
   by the designated writer on 2026-12-03, citing #914 comment 7368650338 and the coordinating
   session record: global recoverability under reversibility is neither necessary nor sufficient
   for operational persistence, so (C2-structural) cannot stand in for observer-record adequacy.
   - The text of #914 comment 7368650338 saved for this audit (`amaybaum`, 2026-12-03T05:21:23Z)
     records the related guidance ("If these capabilities can be composed to support later
     retrieval, the requirement is satisfied") but not this sentence. The sentence rests on the
     session record as relayed, and is quoted from the relay until that record is quoted with its
     author and time.
   - Re-derived here. Not sufficient: in a bijective realization the past is a function of the
     global state, but an observer reads a bounded region in a bounded window, and the link that
     remains open in §2 is exactly an executing read of the retained value into a held record.
     Not necessary: an operational record needs only the delay and fidelity of its named use, and a
     non-bijective (dissipative) dynamics can hold a bistable record for that window while erasing
     global history.
   - So item 1 stays true as stated, and carries no weight for item 2.

## 4. Other instances and classes (not counted)

- `verification/audits/foundations/p8-p12-rounded-cubic-20261119/RESULT.md` L1–6 and L164–168: a
  fixed two-slice read of the binary rounded cubic rule recovers its first requested response at the
  next tick; a physical request producer, preparation and executing read coupling remain open.
- `…/temporal-access-914-20261201/RESULT.md` L3: the rounded N3 rule at \(q=4\), STOPPED at the
  joint preparation and ready-reader source.
- `…/o-acc-native-record-20261117/O-ACC.md` L219 and L338: an exact one-tick carry on the
  eight-state carrier of `IndependenceCensus.lean`, which is a different model.
- `…/organized-preparation-914-20261202/`: a classical pneumatic fixture, which is a different model.
- Main L594: the class reading (single controlled dynamics for supplied data), on the
  representation axis.
- `papers/Complexity.md` L292: the C1–C4 bijections neither copy nor grow, which is a class
  statement.

## 5. Search record (§A.19)

**Paths read.** These are the starting points of PLAN.md §2:
- Main L76, L296–306, L594, L740;
- Complexity L292;
- `…/o-ret-routes-20261103/` with `classical-retention-20261107/`;
- `…/record-control-20261107/`;
- `…/measurement-record-formation/`;
- `…/o-acc-native-record-20261117/`;
- `…/temporal-access-914-20261201/`;
- `…/hobs-late-read-914-20261201/`;
- `…/hobs-preservation-914-20261201/`;
- `…/hobs-accessibility-wave-914-20261201/`;
- `…/organized-preparation-914-20261202/`;
- `…/reversible-readiness-914-20261202/`;
- `…/oa-1-20261112/STATUS.md`.

**Terms searched.** The search used `git grep -i -E` at `0907679d` over `papers/` and
`verification/`, excluding `*.json`, `*.py`, `*.txt`, `*.tex` and `*.pdf`:

| Term | Files |
| --- | --- |
| "d'Alembert" | 9 |
| "travel+ing wave" | 3 |
| "right-moving" | 5 |
| "left-moving" | 0 |
| "body diagonal" | 11 |
| "transversely uniform" | 1 |
| "executing read" | 13 |
| "held record" | 45 |

The hits that bear on this instance are CT3, law-lift, cenv-screen and the two p8-p12 records cited
above. None of the "executing read" hits shows an executing read into a held record under this
instance. The first search, before the result review, did not include CT3, law-lift, cenv-screen or
p8-p12.

## 6. Implications under PLAN.md §8 (proposals)

1. Q-A for the §3.2 instance is **not established for observer records**.
   - Links 1–3 are established at R-o. Link 4 and the composition are established in the narrow
     sense on the transversely uniform sector.
   - Adequacy rests on (C2-structural) alone, which cannot stand in for observer-record adequacy
     (§3 item 3).
2. **Named gap and the investigation that would close it.** The investigation is an executing read
   under the §3.2 rule that writes the retrieved value into a held record. It must be tested
   against a stated observer-record delay and fidelity. This is the obligation that
   p8-p12 L255 and L166 and BN L46 state as open.
3. **#1736.** Its accepted plan tests the persistence of a single carrier. That supplies neither an
   executing read into a held record nor an observer-record delay and fidelity, so #1736 is not
   the investigation that closes the gap. Its plan stays preserved and is not executed.
4. Stage 2 follows (PLAN-REVIEW.md, condition 1).
