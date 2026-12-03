# Measurement-sourcing criteria audit under #914: result

**Standing.** This is the result of [PLAN.md](PLAN.md), run as accepted at
`4ad5cd532d5d3fa7f56b9be10e125e3013725284`, where the accepted plan has SHA-256
`7c78fdf94fab67ada110ff18f7229326fd9679088a9ca6c4212805fa99a695b1`
([PLAN-REVIEW.md](PLAN-REVIEW.md)). The census commit is `4ad5cd53` (the same head). Stage 1 read
`main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94` together with the plan. The work is paper-only:
reading and `git grep`, no computation.

This file is the combined record. It merges [STAGE1-RESULT.md](STAGE1-RESULT.md) (Part I) and
[STAGE2-RESULT.md](STAGE2-RESULT.md) (Part II), closes the search under the owner's decision quoted
below (§II.8), and adds proposals for owner decision (Part III). It supersedes the two stage files as
the record of the audit; they are kept unchanged as the working records from which it was assembled.

Every verdict, restatement and mapping here is a proposal for the independent result review. No
criterion, premise or sourcing status changes. Physical measurement sourcing remains NOT PASSED.
**No inventory-complete claim is made** (§II.8).

**Owner decision closing the search.** Recorded at #914 comment 7370262762, posted from the
`amaybaum` account at 2026-12-03T06:48:52Z; the owner gave the decision shortly before that time.
The text is as supplied verbatim by the designated writer; this audit had no web access and did not
read the record itself. The independent result review confirmed the text verbatim against the
record:

> "Retain option B: finish with the established findings and explicitly identify the remaining
> gaps. Do not expand the search simply to achieve exhaustive administrative completeness. Then use
> its findings to separate genuine prerequisites for QM reconstruction from desirable but
> nonessential research objectives."

**Goal link (§A.47).** Under #914, decide whether `main` establishes the information-persistence
sequence (Part I), decide for each measurement-sourcing criterion which level its dependent claims
use (Part II), and from these separate genuine prerequisites for the OI–QM reconstruction from
desirable but nonessential objectives (Part III).

**Basis labels.** Every verdict carries one of two labels: *traced* (it rests on a claim on `main`
whose step or conclusion is cited with its line) or *reading-only* (it rests on a requirement set U
fixed by the writer's reading of an open target, PLAN.md §3). §II.5a counts them. Section references
of the form §I.n and §II.n are to Parts I and II; within each Part, a bare "§n" from the stage files
refers to that Part's own section n.

## Part I. Stage 1: information persistence on `main` (Q-A)

**Target.** The target is the owner's definition (#914 comment 7368655666, `amaybaum`, recorded
2026-12-03T05:21:41Z), quoted in PLAN.md §0: "Information persistence is the physical realizability
of acquiring, transferring, storing and subsequently retrieving information through ordinary
substratum dynamics, with sufficient fidelity and duration for its intended operational use. The
information need not remain encoded in the same physical configuration throughout the process." The
authority is #914 comment 7368335270 (`amaybaum`, recorded 2026-12-03T05:03:53Z), quoted in PLAN.md
§0. The only other off-`main` item in Part I is the context line of §I.3 item 3.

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

### I.1 Links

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

### I.2 Composition (new paper derivation)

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
the §3.2 rule, by the derivation above, which the independent result review re-derived and found correct.

**Remaining gap.** Two items remain open:
- an executing read that writes the retrieved value into a further held record;
- observer-record adequacy (§3).

A native process that produces transverse uniformity is also supplied rather than shown. It is a
preparation condition shared with BT L13, and it is not the first gap for Q-A.

### I.3 Adequacy

1. **Against (C2-structural): positive**, by reversibility. Main L76: "In a bijective realization
   reversibility supplies this retention for every law". Main L76 states no numerical window. This
   part concerns a hidden record and was positive in advance (PLAN.md §6).
2. **Observer-record adequacy: not shown.** No named use on `main` fixes an observer-record delay
   and fidelity for an experiment class. The composed sequence ends at narrow-sense retrieval, not
   at a held observer record.
3. **(C2-structural) does not stand in for observer-record adequacy.** Global recoverability under
   reversibility is neither necessary nor sufficient for operational persistence, so
   (C2-structural) cannot stand in for observer-record adequacy. This is the audit writer's
   statement, supported by the derivation of both directions below.
   - Not sufficient: on BT's box the full field retains \(h\) on every slice (BT L15), so the past
     is globally recoverable. Yet for ticks 2 through 11 both receiver slices agree across the two
     \(h\) arms (BT L31), so a read confined to the receiver in that window retrieves nothing.
   - Not necessary: e.g. \(\varphi(r,e)=(r,0)\) on \(\{0,1\}^2\): not injective, \(r\) retained
     for every window, \(e\) not recoverable.
   - Context only: the closest owner statement, #914 comment 7368650338 (`amaybaum`,
     2026-12-03T05:21:23Z), reads "If these capabilities can be composed to support later
     retrieval, the requirement is satisfied." It does not state the sentence above.
   - So item 1 stays true as stated, and carries no weight for item 2.

### I.4 Other instances and classes (not counted)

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

### I.5 Search record (§A.19)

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
instance.

### I.6 Implications under PLAN.md §8 (proposals)

1. Q-A for the §3.2 instance is **not established for observer records**.
   - Links 1–3 are established at R-o. Link 4 and the composition are established in the narrow
     sense on the transversely uniform sector.
   - Adequacy rests on (C2-structural) alone, which cannot stand in for observer-record adequacy
     (§3 item 3).
2. **Named gap and the investigation that would close it.** The investigation is an executing read
   under the §3.2 rule that writes the retrieved value into a held record. It must be tested
   against a stated observer-record delay and fidelity. This is the obligation that
   p8-p12 L255 and L166 and BN L46 state as open.
3. **#1736.** #1736's accepted plan (`02-RECORD-STABILITY-PLAN.md` on `research/probability-selection-914-20261202`, accepted at `e0d20408`, L27–29) decides "how long a record written by an ordinary reversible copying interaction into a register separate from its source stays readable by native bounded reads, under stated horizons, error rates and later operations". The plan is held and not executed, so it supplies no result. Its question
   overlaps the gap above (readability of a separate register under stated horizons and error
   rates); whether its execution would establish an executing read into a held record against an
   observer-record delay and fidelity is not decided here.
4. Stage 2 follows (PLAN-REVIEW.md, condition 1).

***

## Part II. Stage 2: measurement-sourcing criteria and claim map

**Notation.** Levels are R-f, R-o, F, T and N. The order is R-f < R-o; R-f < F < T; F < N. A
requirement is the down-closed set of the levels it uses. "Writer reading" marks a U set fixed by
the writer's reading of an open target in PLAN.md §3, with no traced claim on `main`.

### II.1 Controls (PLAN.md §5)

Each control is run through the §4 rule using its stated sets.

| Id | S(c) | Claim, U | Excess, deficit | Verdict and G-tests | Required | Result |
| --- | --- | --- | --- | --- | --- | --- |
| K+ | {R-f, R-o, F} | X-mem, {R-f, R-o} | {F}, ∅ | (4). Persistence component: G2 fires, because removing it lets s2 assume a window Δ and fidelity 1−ε not shown, so it is kept at R-o. Origin component: no traced step uses origin and no test fires, so it is dropped. | (4), {F}, G2, keep persistence, drop origin | pass |
| K-J | {R-f, F} | X-form, {R-f, F} | ∅, ∅ | (3). R-f cited at s1, F at s1–s2 | (3) | pass |
| K4 | {R-f} | X-mem, {R-f, R-o} | ∅, {R-o} | (5) | (5), {R-o} | pass |
| K− | {R-f, F, T} | X-exist, {R-f} | {F, T}, ∅ | (4). R-f is in U and is retained as such; no G-test fires on the excess components F and T ("a G-test fires" is read as firing on an excess component). G2–G4: no fidelity, window, supplied encoding or consumed resource occurs in X-exist. No test fires on F or T, so the restatement keeps R-f only. | (4), {F, T}, no G-test, keep R-f | pass |
| K-M | {R-f, F} | X-mem, {R-f, R-o} | {F}, {R-o} | (6) | (6), {F}, {R-o} | pass |
| K-G | {R-f, R-o} | X-copy, {R-f} | {R-o}, ∅ | (4). G4 fires on the blank-stock accounting, because s1 consumes one blank state whose source is not stated. The accounting is kept at the claim's level, R-f, and only the undetected R-o excess is dropped. | (4), {R-o}, G4, keep the accounting | pass |

**All six controls pass.** Verdicts (3), (4), (5) and (6) are each reached. K+ and K− are separated
by G2.

### II.2 Inventory of criteria

**Family 1.** All 403 lines in 255 files at `D` are classified by hand in
[STAGE2-INVENTORY.md](STAGE2-INVENTORY.md):

| Class | Lines |
| --- | --- |
| defining | 5 |
| applying | 74 |
| restating only | 290 |
| out of scope | 34 |

At the census commit, six further lines lie in this audit's own PLAN.md and are out of scope.

None of the lines is in `papers/` or `book/`. Most of the restating lines repeat the programme
verdict "physical measurement sourcing" or "physical source" NOT PASSED. That verdict is the status
of the #866 physical-source obligation. It contributes no content of its own; its content is
SC-03 to SC-06.

The out-of-scope lines are A1-programme source gaps on the following, none of which is a
measurement-interface item: gravity and horizon states, energy identification, recurrence
premises, gauge algebra, the arrow of time, and the substratum coupling-selection label of
nl-depth.

**Defining sites.** One row per criterion. "Adopter and date" is as recorded at the site. S(c) is
the stated level, read from the cited wording.

| Id | Defining site (census commit) | Wording (excerpt) | Adopter, date | Protects against | S(c) |
| --- | --- | --- | --- | --- | --- |
| SC-01 | `papers/Main.md` L652. Applied at L670 and L696. | "The physical sourcing of the corresponding preparation, memory and readout remains open." | Manuscript | not stated | not stated. Read as {R-f, R-o} from "physical sourcing" (writer reading). |
| SC-02 | `verification/programmes/oi-qm/PROGRAMME.md` L82, L108, L216; `verification/audits/foundations/exec-source-audit.md` L12–30 ("The question"). Lift, phase and coherent-continuum audits grouped here. | "every operation the present interface sources preserves nonnegative entries" (L82); "\"represented\" is a disqualified ground for any sourcing claim, at any rank" (L216) | Programme record; audits owner-called | "Representational presence of such a property therefore cannot ground a sourcing claim" (L108) | {R-f, R-o}: available under the stated observer access |
| SC-03 | `…/controller-preparation-1-20261108/SELECTION.md` L32–36 (#866 source gate); `…/native-producer-2-20261117/SOURCE-SCREEN.md` L26–34 (admission) | "The gate requires a source identifying an actual interaction under the selected, unchanged OI rule, together with its preparation resources, timing and setting source" (L32–33). NP-2: "The test must expose the producer's initial resource, not move the preparation obligation one step back" (L26–27); "an eligible initial/boundary-law or autonomous history source" (L31–32). | #866. CP-PREP-1 (2026-11-08) records the owner scope at #866 c.6718471099 as provenance, not quoted. NP-2 applies "the Issue's existing rule" (L37) under the owner's "Proceed as suggested" (2026-11-17, #866 c.6944522254, as quoted at L17–19). | "An abstract gate with the same logical function, or a specification of a desired initial state, is insufficient" (L35–36) | {R-f, R-o, F, T}. R-o: the interaction is executed. F: the source of the preparation is required, not only a preparation class (NP-2 L26–32). T, by the writer's reading of "independently justified law" as T: the regress ends at an "independently justified" law, which requires "independent physical justification for this particular resource/preparation law" (PREP-REGRESS-1 NSC-2, NSC-5; see the SC-03 consolidation below). |
| SC-04 | `…/repeatable-measurement-feasibility-20261118/PROTOCOL.md` L13, L16 | "Name a forward physical producer for the common incoming law and a native request interface. Include its initial or boundary supply" (L13); "A sourced pass requires ready, write, retain and read on the same evolution across two opportunities with physical timing and complete records" (L16) | #1377, owner paper-only approval (L3), 2026-11-18 | "A prescribed inverse image, a supplied ordered bank, and conditioning on the ready event are comparison cases" (L13) | {R-f, R-o, F} |
| SC-05 | `…/diffusion-readiness-20261118/PROTOCOL.md` L63–64, L69–75 | "Equality must have a source in the same model" (L64); "The first missing physical link gives UNSOURCED at that checkpoint" (L69) | #1363 under #866 c.6968318250, 2026-11-18 | "A prepared layer, imported diffusion equation, externally stipulated heat bath or added controller cannot qualify it" (L70–71) | {R-f, R-o, F} |
| SC-06 | `…/o-acc-native-record-20261117/O-ACC.md` L104–111, L121–124 | Preparation: "A native process prepares or heralds two distinguishable values of M with a common justified background". Settings: "a native writer and source law must be identified". Write, hold, read and repeat executed by phi. "UNSOURCED / NOT PASSED: the producer, retained cell or executing read is missing." | #914 O-ACC, under #914 c.6941836991. The accrec audit (`…/accrec-914-20261201/QM-ACCREC-AUDIT.md` L28) records that comment as an assistant-written relay, "not an owner-voice GitHub comment". | "A law conditional on analyst labels is not a native experimental law" (L114) | {R-f, R-o, F, T}. T, by the writer's reading of a justified law as T: "justified background" and "source law". |
| SC-07 | `…/oiqmsel-m2-cpers-20261105/PREREG.md` L587–595, quoting SPEC §4.5 (c.6665278924) | "For every extension: UNSOURCED." | SPEC, as quoted | "A mathematical separation without access stays a scoped gap" (L595) | {R-f, R-o} (access) |
| SC-08 | `verification/audits/foundations/a1-10-recurrence-premises/PREMISE-LADDER.md` L45. In scope where applied to observer selection, retention, readback and readout (A1-05, A1-06, A1-08 rows). | "\"SOURCE GAP\" means a premise required for application is not independently selected or supplied, even if the conditional mathematics is valid." | A1 programme records | not stated | {R-f, R-o, F, T}. T for law premises (equilibrium state, μ); R-o for readout, retention and readback. |
| SC-09 | `…/physical-coupling-pc1/preregistration.md` L176–205; `…/measurement-record-formation/amendments/MR-star.md` L1364–1366 | Selection branch: "A principle Σ fixes (Obs, μ)", independently motivated, with necessity assessed by deletion control (L188–200). Invariance branch: "The verdict is proved for every member of an admissible class 𝒜" (L205). MR-star: "a selection principle for μ, with its necessity assessment, or an admissible class whose members supply a prepared quiet region". | PC-1 preregistration; MR-1 amendment | "Σ is stated without reference to R, P, Φ_min or any §7 value" (L190) | Disjunctive. Selection branch: {R-f, F, T}. Invariance branch: {R-f} with robustness over 𝒜. PLAN.md §4 does not provide for a disjunctive S(c); each branch is evaluated separately and both verdicts are reported. This application is not fixed by the plan. |
| SC-10 | #1147 c.6894144708 (off `main`; quoted in the off-`main` section): O-RDY N-0 to N-8 and the origin rule | N-8: "Readiness carried by a measure, declared or derived, is not a source". The origin rule labels it "relative to μ" or "relocation". | `amaybaum`, 2026-11-15T12:13:48Z; confirmed at #1169 c.6894115930 | the same text | {R-f, R-o, F}. N-1 to N-7 are at R-o; the N-8 origin rule is F. |
| SC-11 | Owner Q8 (PLAN.md §3) | "It is relative to μ if used in place, and relocation if moved by φ." | `amaybaum`, 2026-11-15 | not stated | {R-f, R-o}, as read in PLAN.md §6 item 4 (resource accounting, G4) |
| SC-12 | Owner Q9 with D-OB7 (PLAN.md §3) | "A native ready input for a use needs gating by φ." D-OB7: conditioning "does not establish a physical mechanism that selects the probability law or generates a laboratory preparation". | `amaybaum`, 2026-11-15; D-OB7 at #866 c.6649267203, quoted only as Q9 quotes it | not stated | {R-f, R-o}, as read in PLAN.md §6 item 4 (an operation, G1) |
| SC-13 | Branch `research/native-readiness-producer-914-20261202` at `4cd01c5c`, `PLAN.md` L223 (off `main`; quoted in the off-`main` section) | "L6 physical source of the seed and the quiet environment (UNSOURCED in every outcome)", within the chain L0 to L7 | #1735 plan, accepted 2026-12-02 | not stated | {R-f, R-o, F}. L1–L5 and L7 are at R-o; L6 is F. |
| SC-14 | Candidate (PLAN.md §3): spontaneous formation of the apparatus | — | — | — | {R-f, F} |
| SC-15 | Candidate: indefinite stability of individual records | — | — | — | {R-f, R-o}, with an unbounded window |
| SC-16 | Candidate: nonlinear record protection | — | — | — | no level of its own (PLAN.md §3) |
| SC-17 | Candidate: privileged capability of observers | — | — | — | not stated |
| SC-18 | `…/native-apparatus-source-20261113/support/tune-confirmed/TUNE-1-SOURCING-r2.md` L27–35 (owner item, quoted there), parts (a)–(f) at L139–144, verdict L14 and L366 | Each of dynamics, preparation, control interface, readout, memory and resource scaling "marked either as following from OI's stated premises or as unsourced"; "Stop rule: if no complete candidate can be identified, it stops at the first precise missing physical ingredient." | `amaybaum`, #1169 c.6854241002, 2026-11-13T13:24:47Z, as quoted at L27–35 | not stated; REC-1 r7's separation "definable / reachable-under-fixed-dynamics / physically derived" is kept (L52–54) | {R-f, R-o, F}. R-o: an actual control interface and readout. F: "physically derived" preparation, beyond reachable under fixed dynamics. |
| SC-19 | `…/physical-source-hypotheses-20261118/LEDGER.md` L191–201 (families PSH-STATE, PSH-NEQ, PSH-MIX, PSH-ACCESS, PSH-ENERGY), decision rules L213 | PSH-STATE: "a probability on specified physical variables … and its independently specified selection or preparation history"; PSH-ACCESS: "concrete degrees of freedom, couplings, clock, setting generator, register and subsequent read on the same cut", and "a decoder selected after observing the answer cannot qualify". | Ledger record, as stated at its head | circular inputs: a supplied probability or observable that encodes the target | {R-f, R-o, F, T}. R-o: PSH-ACCESS. F and T, by the writer's reading: PSH-STATE's independently specified history of a probability law. PSH-MIX is a guard on (EM), and PSH-ENERGY is out of scope. |
| SC-20a | `…/accrec-914-20261201/QM-ACCREC-AUDIT.md` L27 (owner disposition, quoted there) | D-07(a): "Native previous-slice access requires a *derived physical readout/retention mechanism*, not simply the appearance of the previous slice in the update rule." | `amaybaum`, #914 c.6566997020, 2026-11-02T01:36:29Z, as quoted at L27 | the previous slice's appearance in the rule taken as access | {R-f, R-o}: a retention and readout mechanism executed under φ |
| SC-20b | `…/accrec-914-20261201/QM-ACCREC-PLAN.md` L39–46 (D2) | Native only if φ produces the access with no access choice beyond I6 and H-cur, no operation outside φ, no probability rule, and "every initial condition it uses is physically sourced, with the regress ended as PREP-REGRESS-1's NSC-2 requires"; ceiling K-16, quoted: "Sharp positives never exceed RR-AVAILABLE[H-sel] and cannot be promoted to SOURCED." | Unit plan, quoting the owner's D-07(a) and K-16 | as SC-20a, and an unsourced initial condition | {R-f, R-o, F, T}: inherits SC-03's regress endpoint through NSC-2 (T by the writer's reading of an independently justified law) |

**Starting sources read and classified as out of scope or applying** (no further defining site):
- Main L76 is out of scope. It states conditions of the characterization that are met in every
  realization, not provision requirements. Main L99 applies SC-01 and SC-02: "quantum instruments
  characterized by five completion conditions … their physical sourcing open".
- Main L594 is out of scope. It is a representation-axis construction for supplied data, with a
  resource count.
- Main L602 is out of scope. It is a characterization theorem; its sourcing reading is SC-02.
- Main L650 is out of scope. It is a necessity theorem, used in §6.
- Main L740 (xiv) is out of scope. It is a posit about the initial law, consumed only by §3.3, and
  it supplies a setting law rather than requiring one to be provided.
- Main L670 and L696 apply SC-01.
- PROGRAMME L40 states a claim (i3, i4 below).
- The selection-discriminator lines in Family 1 apply SC-03.
- `…/geiger-muller-recovery-20261119/DECISION.md` L30–35 applies SC-04.
- A1-05 `SOURCE-MATRIX.md` L3, L22–26, L36–41; A1-06 L3; A1-08 L3; and EL-PLAN L63, L173 apply
  SC-08.

**SC-03 consolidated with PREP-REGRESS-1.** `…/prep-regress-1-20261119/RESULT.md` §2 (L136–180)
extracts the contract the screens applied as NSC-1 to NSC-7, each clause quoted or cited. It quotes #1358's
"Regress boundary" rules 1 to 3 (Issue text, provenance) and gives their support on `main`
in `…/native-producer-2-20261117/SOURCE-SCREEN.md` L29–34, L84–86 and L89–92, with the differences
stated (L150–152). NSC-2 ends the regress at "an already declared and independently justified
initial distribution or physical boundary rule or … native autonomous history", and permits a
result "conditional on that posit". NSC-5 states that the missing qualification is "independent
physical justification for this particular resource/preparation law" (SOURCE-SCREEN L89–92). This
is SC-03's defining content in its most explicit form, so it is entered as part of SC-03, not as a
new criterion; SC-03's S becomes {R-f, R-o, F, T}.

**Starting sources read in the later sittings, classified.**
- `…/oi-qm-ext-1/prepared-pair-source.md` L9–20 (stopping contract) applies SC-03 to a Bell pair
  (claim i18). `measurement-exchange.md` L118, L146 and `pair-operation-source.md` L144 apply SC-03
  ("operation-source gate").
- `…/observer-access-20261106/ASSESSMENT.md` L285–300 applies SC-03 (preparation, control and
  access source gate).
- `…/drafts/unified-ledger-20261114/`: no hit for any Family 1 or Family 2 locator.
- `verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md` L3 applies
  SC-03 ("STOPPED at the native preload source"; no "independently justified identification").
- `verification/audits/physical-realization/`: concrete-cut and continuous-time are out of scope
  (realization of the substratum, not of a measurement interface). `c4-causal-readback/preregistration.md`
  L48–51 applies SC-02: it separates "mathematical sufficiency" from "physical sourcing: whether
  the presently stated OI architecture itself supplies that stronger property".
- The a1-06 and a1-free-p12b observer audits apply SC-08 beyond the lines already listed.
- The lift, phase and coherent-continuum source audits, and the `OIBridge` modules ExecSource,
  PhaseSource, LiftSource, CoherentContinuumSource, LieRankSource and SubstratumSource, apply SC-02.
  The defining content is `InstAvail` (`verification/lean-mathlib/OIBridge/ImplementationLocality.lean`
  L262–288: admissible isometric step, native Lüders readout, coarse-graining, binding, discard of a
  uniform ancilla) and InstrumentAvailability.lean's "Existence is not availability". This is SC-02
  at R-o in kernel form; no new criterion. HydroSourceAudit is out of scope.
- The drivability rounds (`kinf-seams-audit.md`, `completion-assumption-audit.md`) apply SC-02.
- O-PHASE (#914 body, row "Sourced operation outside both invariants", blocked: O-OBSMU) is an
  open target in D(SC-02); it is the same target as i4 and is merged with it.
- `…/native-interaction-source-2-20261110/SOURCE-SCREEN.md` L18 ("The positive test requires an
  executing native process, a produced common incoming resource law and selectable …") applies
  SC-03; its lines are in the Family 1 inventory as applying.
- The 12-01 and 12-02 attempt plans apply SC-03, SC-06 or SC-10 and add no defining site. Their
  named gates are recorded as orphans in §8a.

### II.3 Claim map

Each row is one conclusion. Axes are representation (Rep) or derivation (Der), and operational (Op)
or formation (Form).

| Claim | Statement | Where cited as gated, or traced | U | Steps used for U | Axes | Q2 row | Writer reading |
| --- | --- | --- | --- | --- | --- | --- | --- |
| i1 | Physical application of the history-memory characterization: preparation, memory and readout physically provided | Main L652 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i2 | Operational interference and entanglement predictions, physically sourced | Main L670, L696 | {R-f, R-o} | open target | Der, Op | 4 | yes |
| i3 | Frozen-sourcing verdict: every operation the present observer interface sources preserves nonnegative entries; the rule adds no availability | PROGRAMME L40, L82 (kernel `frozen_sourcing_verdict`, `nonnegBounded_verdict`, `sourcing_rule_independent`, as cited there) | {R-f, R-o} | The conclusion quantifies over operations available under the stated access, which is operational access (L82; exec-source-audit L14–18) | Der, Op | 3 (negative) | no |
| i4 | An extended architecture sources the nonclassical resource | PROGRAMME L40 ("is open") | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i5 | Native preparation and measurement instrument (O-INS; Stage B) | `…/native-interaction-source-2-20261110/REVIEW-5840000380.md` L20 ("The native physical-source gate remains NOT PASSED. Stage B is not reached."); #914 body O-INS row (prerequisites O-RDY, O-SET, O-REC, O-ACC) | {R-f, R-o} | open target (PLAN.md §3) | Der, Op | 3 | yes |
| i6 | OI selects the full quantum operational class | `…/selection-discriminator-20261113/support/sel-access/SELECTION-ACCESS-1.md` L13, L84; SEL-EXCL L136 | {R-f, R-o} | open target | Der, Op | 4 | yes |
| i7 | Repeatable measurement on one fixed evolution | repeatable PROTOCOL L3, DECISION L3; Geiger–Müller DECISION L51 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i8 | Detector readiness maintained by a temperature gradient | diffusion ASSESSMENT L3, PROTOCOL L69 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i9 | O-ACC: one retained tick of access is native | O-ACC L121–124; #914 body O-ACC row | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i10 | SPEC interfaces have native access | PREREG L587–595 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i11 | Observer selection applied to actual regions: no observer satisfying (C2-slow) in a sufficiently fast-mixing equilibrium; the anti-Boltzmann-brain exclusion | Main L762, L766, L770, L772; gated by P8-S (A1-05 `SOURCE-MATRIX.md` L3, L24, L39) | {R-f, F, T} | L766 takes "its local equilibrium macrostate in the sense of canonical typicality" (proof L768), a typicality step (T), whose down-closure contains F. The theorem is conditional on (EM) (L758). | Der, Form | 1 (exceeds the row) | no |
| i12 | Physical retention and readback of actual records under the P8 bound | A1-05 L22–23; Main L772 ("Its relation to a laboratory partition's effective mixing time and readback remains open") | {R-f, R-o} | open target (persistence) | Der, Op | 3 | yes |
| i13 | Identification of the observed registers with a real scalar site family | A1-08 `FIELD-SOURCE.md` L3; EL-PLAN L63, L173 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i14 | Selection of the operational law (PC-1; MR-1 stage 2) | PC1 L176–205; MR-star L1364–1366 | {R-f, R-o} | open target | Der, Op | 4 | yes |
| i15 | Native ready inputs (O-RDY, including #1735's chain) | #1147 c.6894144708 goal ("the inputs at which #1278, MR-1 stage 1, the σ12 screen and GAMMA-1 each stop"); #914 body O-INS row; branch PLAN L223 | {R-f, R-o} | open target | Der, Op | 3 | yes |

| i16 | A concrete candidate for embedded-observer mixing with each of its six parts following from OI's premises (TUNE-1 sourcing) | TUNE-1-SOURCING-r2 L27–35, L366 ("STOP AT MISSING INGREDIENT") | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i17 | Under any invariant law no native history raises readiness, held predictability or held-carrier correlation of a fixed block; a physical measurement source needs an admissible resource supply and a native mechanism that makes it operationally available | `…/prep-regress-1-20261119/RESULT.md` node 1, L50–52; conclusion L70–74; independent non-author review CONFIRMED (L8). Gated: the record applies the NSC contract (L138) and invokes NSC-2 in its steps (L185). | {R-f, R-o} | Node 1 quantifies over every invariant law, so it uses no justified law (no T) and no formation history (no F); the conclusion is a statement about operational availability (L70–74) | Der, Op | 3 (negative) | no |
| i18 | A prepared Bell pair has a native physical source | `…/oi-qm-ext-1/prepared-pair-source.md` L9–20 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i20 | A candidate physical source family for the probability law and access, connected to measured quantities (PSH) | `…/physical-source-hypotheses-20261118/LEDGER.md` L5, L191–201 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i21 | A shared, physically established native link/pointer interaction with a permitted public measurement interface | `verification/programmes/substratum/continuous-substates/native-link-sourcing-gate.md` L130–139 ("remains **BLOCKED**") | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i22 | Physical sourcing of the elementary drive in the control equivalence | GR L261, L271; `verification/audits/operational/sourcing-propagation-audit.md` L31, L189 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i23 | Relative phases available to the observer, and derived (F2 endpoint) | `…/recursive-substates/f2-1-coherence-sourcing/preregistration.md` L36–48 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i25 | A native actuator: an autonomous controller under the original preparation that sets and couples a public coordinate | `…/continuous-substates/native-later-operand-and-controller.md` L126–145 | {R-f, R-o} | open target | Der, Op | 3 | yes |
| i27 | Indivisibility of the process induced by an observable and measure fixed from the stated structure (stochastic observer interface) | `verification/audits/operational/stochastic-observer-interface-audit.md` L100–112 | {R-f} | open target; the round's question is mathematical, on the induced process | Der, Op | 4 | yes |
| i28 | A physical premise connecting an independently specified preparation cone to an independently specified operation inventory | `…/physical-state-operation-compatibility/criteria.md` L1–40 | {R-f} | open target; a bridge premise on the Rep/Der axis | Der, Op | 4 | yes |
| i24 | Paired same-preparation selectable which-path and complementary interventions | `…/continuous-substates/README.md` L287–292; `observation-context-protocol.md` L60–68 | {R-f, R-o} | open target | Der, Op | 3 | yes |

O-PHASE (#914 body, "Sourced operation outside both invariants") is the same target as i4 and is
merged with it. i19 is not used. The accrec unit's claim (native previous-slice access, retained
tick) is i9. Its Part B is VOID and its diagnostic INCONCLUSIVE (`…/accrec-914-20261201/QM-ACCREC-RESULT.md`
L6–9; `QM-ACCREC-DIAG-RESULT.md` L31), so it contributes no traced positive.

No row is mixed on an axis, so none is split.

### II.4 Per-pair results (PLAN.md §4)

Excess is S(c) \ U_i and deficit is U_i \ S(c). W marks a pair whose U_i rests only on the writer
reading.

| Criterion | Pairs: excess / deficit |
| --- | --- |
| SC-01 (S by writer reading) | i1 ∅/∅ W; i2 ∅/∅ W |
| SC-02 | i3 ∅/∅; i4 ∅/∅ W (with O-PHASE); i22 ∅/∅ W |
| SC-03 | i5 {F, T}/∅ W; i6 {F, T}/∅ W; i18 {F, T}/∅ W; i17 {F, T}/∅ (traced, an exclusion result) |
| SC-04 | i7 {F}/∅ W |
| SC-05 | i8 {F}/∅ W |
| SC-06 | i9 {F, T}/∅ W; i5 {F, T}/∅ W (O-INS lists O-ACC as a prerequisite) |
| SC-07 | i10 ∅/∅ W |
| SC-08 | i11 {R-o}/∅; i12 {F, T}/∅ W; i13 {F, T}/∅ W |
| SC-09 | Invariance branch: i14 ∅/{R-o} W. Selection branch: i14 {F, T}/{R-o} W. |
| SC-10 | i15 {F}/∅ W; i5 {F}/∅ W |
| SC-11 | i15 ∅/∅ W |
| SC-12 | i15 ∅/∅ W; i14 ∅/∅ W (through D-OB7) |
| SC-13 | i15 {F}/∅ W |
| SC-14 to SC-17 | no pairs |
| SC-18 | i16 {F}/∅ W |
| SC-19 | i20 {F, T}/∅ W |
| SC-20a | i9 ∅/∅ W |
| SC-20b | i9 {F, T}/∅ W |
| SC-21 | i21 ∅/∅ W |
| SC-22 | i23 ∅/∅ W |
| SC-23 | i24 ∅/∅ W |
| SC-24 | i25 {F}/∅ W |
| SC-25 | i14 ∅/∅ W |
| SC-26 | i6 ∅/∅ W |
| SC-27 | i27 ∅/∅ W |
| SC-28 | i28 ∅/∅ W |

No pair is untraceable.

### II.5 Per-criterion verdicts, with genuine-requirement tests

Verdicts apply the precedence (1) to (6). Each relaxation lists every component with the G-tests
that fire on it. "W-only" means the verdict rests only on writer-reading pairs.

- **SC-01: (3) justified.** W-only, and S is itself a writer reading.
- **SC-02: (3) justified.** Each element is cited with i3, a traced claim on `main`:
  - R-f: an operation in the available class exists;
  - R-o: the observer interface executes it (PROGRAMME L82; exec-source-audit L14–18).
- **SC-03: (4) stronger than needed, excess {F, T}.** One traced pair (i17), the rest W. Components:
  - (a) actual interaction under the unchanged rule: G1 fires, kept at R-o;
  - (b) preparation resources and timing: G4 fires, kept;
  - (c) "an abstract gate … or a specification of a desired initial state, is insufficient": G3
    fires, kept as IR;
  - (d) "expose the producer's initial resource, not move the preparation obligation one step back"
    for a preparation class already specified independently of the target: no test fires, dropped;
  - (e) NSC-5, "independent physical justification for this particular resource/preparation law",
    beyond IR and resource booking: no test fires, dropped.

  NSC-2 already permits a result "conditional on that posit" when the endpoint law is an existing
  posit. The restatement proposal makes that conditional route the requirement for the R-o claims:
  an actual interaction under the unchanged rule, executed at stated fidelity and duration, with its
  preparation resources and timing accounted, from a declared law specified independently of the
  target, the result robust across it and conditional on that law. Independent physical
  justification of the law (NSC-5) is kept as the condition for stating the result unconditionally.
- **SC-04: (4), excess {F}.** W-only. Components:
  - ready, write, retain and read executed: G1, kept;
  - "across two opportunities": G2, kept;
  - consumed ordering, renewed supply and residuals (L15): G4, kept;
  - prescribed inverse image and supplied ordered bank: G3, kept as IR;
  - a forward producer of the common incoming law beyond IR: no test fires, dropped.
- **SC-05: (4), excess {F}.** W-only. Components:
  - readiness across both opportunities: G1 and G2, kept;
  - material and heat booked (L56–57): G4, kept;
  - "prepared layer … cannot qualify": G3, kept as IR;
  - "Equality must have a source in the same model" beyond IR: no test fires, dropped.
    Independently justified boundary posits remain admissible, as L73 states.
- **SC-06: (4), excess {F, T}.** W-only. Components:
  - write, hold and read executed by phi: G1, kept;
  - hold through a tick, and the repeat retaining the first outcome: G2, kept;
  - residuals and failures: G4, kept;
  - "labels are only test parameters until sourced" and target-encoding priors: G3, kept as IR;
  - "justified background" and settings "source law" beyond IR: no test fires, dropped.

  Restatement proposal: the background and setting laws form a class specified independently of
  the target, and the result is robust across that class.
- **SC-07: (3) justified.** W-only.
- **SC-08: (3) justified.** Traced for T and F; R-o reading-only.
  - T and F are cited with i11, a traced claim on `main` (Main L762, L766, L770).
  - R-o is cited only with W pairs (i12, i13).
  - The T component concerns observer selection (P8), not a QM reconstruction claim.
- **SC-09: weaker than needed under the invariance branch, (5) with deficit {R-o}.** Under the
  selection branch it is (6), with excess {F, T} and deficit {R-o}. W-only. The criterion selects a
  law; it does not require the operations that realize that law to be executed. PLAN.md §4 does not provide for a disjunctive S(c); each branch is evaluated separately and both verdicts are reported. This application is not fixed by the plan.
  The corpus states the missing component elsewhere: SC-25 (`…/bs-nl-1059-20261201/PRESERVATION.md`
  L24) requires "an independently sourced preparation and readout" for a law-selection claim, and
  the PC-1 preregistration itself requires an operation of the semantics for its dephasing control
  (L343). Neither is attached to SC-09's selection fork at its defining site.
- **SC-10: (4), excess {F}.** W-only. Components:
  - N-1 to N-5 and N-7: G1, kept (rows quoted in the off-`main` section);
  - N-6: G4, kept;
  - N-0 target neutrality (N-0(a) quoted in the off-`main` section), and a declared μ-datum chosen for the target: G3, kept;
  - N-4 and N-5, "held until `U`" (N-5): G2, kept;
  - N-8 applied to readiness carried by a derived measure that is specified independently of the
    target and booked as consumed (N-6): no test fires, dropped.
- **SC-11: (3) justified.** W-only, on the reading of PLAN.md §6 item 4. Under that reading,
  "relative to μ" and "relocation" state how a consumed resource is booked. They are not a bar on
  the resource.
- **SC-12: (3) justified.** W-only.
- **SC-13: (4), excess {F} at L6.** W-only. L6's seed and quiet region: the quiet region is booked
  in the Rd ledger (branch PLAN L135, G4), and the seed class is fixed before scoring (G3;
  branch `PLAN.md` L99 at `4cd01c5c`: "The class is fixed before any output."). No test
  fires on L6 beyond these, so L6 is proposed as not a prerequisite for i15. This is the condition
  stated in PLAN.md §6 item 5. Whether the chain reaches R-o is the branch's own result; it is not
  evaluated here.
- **SC-14 to SC-17: (1) no dependent claim identified.** The searches were `git grep -i` at the
  census commit over `papers/Main.md` and `verification/programmes/oi-qm`. The terms were "nonlinear
  protection" (0 files), "nonlinear record" (3 files, none gating), "indefinite" (16 files, none
  gating a claim on record stability), "spontaneous" (12 files, none about apparatus) and
  "privileged" (3 files, none gating).

- **SC-18: (4), excess {F}.** W-only. Components:
  - actual control interface and readout: G1, kept;
  - memory held to the end of the run: G2, kept;
  - resource scaling (part (f)): G4, kept;
  - a supplied ready configuration encoding the target: G3, kept as IR;
  - "physically derived" preparation beyond "reachable under fixed dynamics" with booked resources
    and a target-independent class: no test fires, dropped.
- **SC-19: (4), excess {F, T}.** W-only. Components:
  - PSH-ACCESS couplings, clock, setting generator, register and same-cut read: G1, kept;
  - "a decoder selected after observing the answer cannot qualify": G3, kept;
  - PSH-STATE's "independently specified selection or preparation history" beyond IR: no test
    fires, dropped for the R-o claim i20. The ledger's families may serve F or T claims of their
    own; none is cited as gated by it on `main`.
- **SC-20a: (3) justified.** W-only.
- **SC-20b: (4), excess {F, T}.** W-only. The excess enters only through "the regress ended as
  PREP-REGRESS-1's NSC-2 requires", so it follows SC-03's component (e).
- **SC-21, SC-22, SC-23: (3) justified.** W-only.
- **SC-24: (4), excess {F}.** W-only. Components:
  - physical setting register, causal computation by a deadline: G1, kept;
  - retain old register information and all residuals: G2 and G4, kept;
  - joint law of setting, outcome, raw prefixes, timing and failures: G4, kept;
  - "admissible original-time source for that controller" beyond a target-independent preparation
    class with booked resources: no test fires, dropped.
- **SC-25: (3) justified.** W-only, on the reading that "independently sourced" means executed and
  specified independently of the target (R-o with IR). Read instead as SC-03's source requirement,
  it would carry excess {F}.
- **SC-26, SC-27, SC-28: (3) justified.** W-only. Each is an independence or order guard (G3).

**No criterion is justified only through the Q2 rows at F, T or N.** SC-08's T is justified through
the traced claim i11.

#### II.5a What the verdicts rest on

Twenty-five criteria have dependent claims (SC-01 to SC-13, SC-18, SC-19, SC-20a, SC-20b, SC-21 to
SC-28). Four (SC-14 to SC-17) have none; their verdict (1) rests on the recorded searches.

| Basis | Count | Criteria |
| --- | --- | --- |
| A traced claim on `main` decides the verdict | 1 | SC-02 (i3) |
| Traced in part, with the rest resting on reading | 2 | SC-03 (i17, an exclusion result); SC-08 (traced for T and F through i11; R-o reading-only, i12 and i13) |
| Reading only (writer-fixed U on open targets) | 22 | SC-01, SC-04 to SC-07, SC-09 to SC-13, SC-18, SC-19, SC-20a, SC-20b, SC-21 to SC-28 |

**The traced claim that would decide each "stronger than needed" proposal.** A proposal of type
(4) is decided by a traced claim on `main`, in D(c), whose proof either uses the dropped F or T
component (the proposal fails) or establishes the claim without it (the proposal holds). The
claims on which these criteria bear are almost all open targets, so such a claim can only be a
positive result at R-o.

| Criterion | Deciding traced claim on `main` | Status of the proposal |
| --- | --- | --- |
| SC-03 | None. i17 is traced and uses only {R-f, R-o}, but it is an exclusion: it shows that the one traced result under the contract does not need F or T, not that a positive source claim (i5, i6, i18) can do without them. | Reading-only for the positive claims; weak |
| SC-04 | None. The repeatable and Geiger–Müller records stop at the source and contain no positive result. | Reading-only; weak |
| SC-05 | None. | Reading-only; weak |
| SC-06 | None. `…/o-acc2-914-20261130/REPORT.md` (NO-SOURCED-RECORD) is on `main` but is a negative result and was not traced here. | Reading-only; weak |
| SC-10 | None on `main`. The O-RDY producer branch (#1735) would bear on it; its result is off `main`. | Reading-only; weak |
| SC-13 | None on `main`; the same branch's own result would decide L6. | Reading-only; weak |
| SC-18 | None. TUNE-1 stops at a missing ingredient. | Reading-only; weak |
| SC-19 | None. | Reading-only; weak |
| SC-24 | None. The later-operand record stops at the controller source. | Reading-only; weak |
| SC-20b | None. The accrec unit's Part B is VOID and its diagnostic INCONCLUSIVE; its positives were capped at RR-AVAILABLE in advance. | Reading-only; weak |

So every "stronger than needed" proposal is reading-only and therefore weak. The proposals state
what a relaxation would keep (G1 to G4), not that the dropped components are unneeded: no traced
claim on `main` shows a positive R-o result achieved without them, and none shows one that needs
them.

### II.6 Comparison with the owner's Q2 table

The table is quoted from #914 comment 7368335270 (`amaybaum`, 2026-12-03T05:03:53Z) in the off-`main` section.

| Q2 row (minimum requirement) | Corpus claims | Finding |
| --- | --- | --- |
| Embedded observers can exist (R-f) | i11 at {R-f, F, T}, conditional on (EM). Main L594 shows existence of a realizing dynamics for supplied data (R-f, Rep). | The one traced claim about where observers can exist uses T, above the row. |
| Physical measurements are possible (R-f) | Main L594 (Rep, R-f); Stage 1 links 1–3 at R-o on the §3.2 rule | Consistent with the row |
| Preparation and readout are physically accessible (R-o) | i1, i4, i5, i7–i10, i12, i13, i15, i16, i18, i20–i25 (open); i3 and i17 (negative R-o results, traced) | Consistent. Every criterion attached here except SC-01, SC-02, SC-07, SC-11, SC-12, SC-20a and SC-21 to SC-23 demands F or T beyond the row (§5). |
| Quantum statistics emerge (derivation of the operational law) | i2, i6, i14 (open). On the Rep axis, the representation equivalence; Main L696: "the operational theory's unique selection remaining open". | Derivation not met. SC-09 is weaker than the row. |
| Formation from specified precursors (F) | No traced claim on `main` in the census so far | F appears only as a component of criteria attached to row 3 and 4 claims |
| Generic (T) | No traced claim about quantum behaviour | T appears in SC-06 (row 3) and SC-08 (i11, observers) |
| Unavoidable (N) | Main L650: universal necessity of (C1), (C3), (C4) and (C2-persistence) in any deterministic realization of a non-Markovian process | An N-type claim about memory features, not about quantum behaviour. It fits no row exactly and no criterion's D(c). |

### II.7 Implications under PLAN.md §8 (proposals)

1. **Q-A.** Q-A is not established for observer records. This comes from Part I.
   - The remaining gap is an executing read into a further held record, together with a stated
     observer-record delay and fidelity.
   - #1736's held plan asks how long a copy in a separate register stays readable by native
     bounded reads under stated horizons and error rates (§I.6 item 3, quoted). Its question
     overlaps this gap; it supplies no result, and whether to execute it is an owner decision.
   - This proposal rests on traced claims on `main` (Stage 1 evidence).
2. **First §8 branch.** The branch that would move #1735 and #1736 off the critical path requires
   Q-A to be established, including observer-record adequacy. That is not met, so no such proposal
   is made.
3. **Restatement at R-o.** SC-03, SC-04, SC-05, SC-06, SC-10, SC-13, SC-18, SC-19, SC-20b and SC-24 are proposed for
   restatement at R-o.
   - The kept guards are executed operations (G1), retention window and fidelity (G2), IR (G3) and
     resource accounting (G4).
   - Only the origin (F) and justified-law (T) components that no test detects are dropped.
   - This rests only on open-target U fixed by the writer; no traced claim on `main` decides it.
     SC-03's one traced pair, i17, is an exclusion result and does not decide it (§5a).
4. **SC-08** is justified at T through the traced claim i11, so it is confirmed for that component.
   The status stays NOT PASSED. The T and F components rest on a traced claim on `main` (Main L762,
   L766, L770); its R-o component rests on reading only (i12, i13).
5. **SC-09** is weaker than needed. Proposal: pair the law-selection fork with an R-o requirement on
   the operations that realize the selected law. SC-25 already states that requirement for
   law-selection claims (bs-nl PRESERVATION L24), so the proposal is to cite it at SC-09's
   defining sites. This rests only on the writer reading.
6. **SC-01, SC-07, SC-11, SC-12, SC-20a, SC-21 to SC-23 and SC-25 to SC-28** are confirmed as
   stated. This rests only on the writer reading (reading-only).
   **SC-02** is confirmed and rests on the traced claim i3.
7. **SC-14 to SC-17** are not entered as criteria unless a claim citing them is found. This rests
   on the recorded searches.
8. Physical measurement sourcing remains NOT PASSED. Any change is a separate owner decision.

### II.8 Search closed; remaining gaps

The search is closed as it stands, under the owner's option B (Standing). No round 6 is run, and the
plan is not amended to adopt the N1/N2 narrowing. **No inventory-complete claim is made**: the
invariant "orphans zero" (PLAN.md §7, invariant table) is not met. The remaining gaps, named:

1. **Round-6 vocabulary not searched:** "specified and sourced before", "may be selected because",
   "frozen before", "failure-inclusive", "admissible class" (from SC-25 to SC-28, §II.8b).
2. **650 N1-not-N2 lines not read:** lines in 343 files that carry a stem near requirement
   vocabulary and an object of the inclusion rule but are not rule-shaped (§II.8b).
3. **About 29,350 stem lines outside N1 not classified:** of the 30,075 lines in 1,842 files that
   match at least one stem, those outside N1 (§II.8b). The locators "admission" (186 files) and
   "measurement sourcing" (176 files) were used only through the extractions of §II.8b.
4. **Nine orphans with no defining site on `main`:** the QX family, QPHEN, the purification
   admission gates, the spatial-screen gates, the Born-selection gates, detection correspondence,
   INT-AVAIL's "recorded contract", the #1064 native obligations, and "I13" / "untailored prior"
   (§II.8a). With item 5, ten items cannot be closed from `main`.
5. **One item defined only off `main`:** Q-C2-1 and Q-C2-2, defined in drafts at `820519cf`
   (§II.8a).

Also classified in aggregate rather than line by line: the 12-01 and 12-02 attempt plans,
`…/selection-discriminator-20261113/` and the a1-06 and a1-free-p12b audits (§II.2).

**Effect on the verdicts.** The verdicts hold for the 29 inventoried criteria (SC-01 to SC-28, with
SC-20 split) and the 26 claims mapped (i1 to i18, i20 to i25, i27, i28). A criterion or claim in the
unread material could change the verdict of the criterion it joins; in particular a traced positive
R-o claim in D(c) for any criterion of type (4) would decide that proposal (§II.5a).

### II.8a Orphans: defining sites sought

An orphan is a gate named at an applying or restating site. For each, the full-tree `git grep` at
the census commit was read from its earliest file forward. "None on `main`" means no file on `main`
states what the gate requires; such a gate has no S(c), so no per-pair result or verdict is given
for it.

| Orphan | Earliest or fullest sites on `main` | Defining site | Disposition |
| --- | --- | --- | --- |
| B6 | `…/bsel-2-b4prime-20261105/SCOPE.md` L219 ("B6 (blocked on O-REC, O-SET)"); `…/native-preparation-quantum-behaviour-914-20261202/05-CONTEXTUALITY.md` L35 | not a criterion | A gated claim (the physical B6 inquiry, home #1064), entered as data: gated by O-REC and O-SET, which are #914 targets in D(SC-03) and D(SC-10). No new criterion. |
| QX family (QX-0 to QX-4, QX-2, QX-4a, QX-6) | `…/hobs-accessibility-wave-914-20261201/PLAN.md` L3, L25, L39 ("QX-4a remains blocked pending a qualifying native interface"); `…/phase1-post-a1-obstructions-20261127/REPORT.md` L230 ("controller side of QPHEN QX-0 to QX-4") | none on `main` | Orphan with no defining site. The sites name experiments and their blocked status, not the condition that would unblock them. |
| QPHEN | `…/prep-min-exact-t2-20261110/STATUS.md` L52 ("#1049/QPHEN", a stated nondependency); `…/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md` L68 ("QX-2 retains its QPHEN prerequisites") | none on `main` | Orphan with no defining site. |
| Purification admission gates | 14 files, from `…/hobs-operational-purification-914-20261202/` on; e.g. `…/autonomous-extension-914-20261202/02-PREPARATION-LAW.md` L21 ("purification keeps its admission gates") | none on `main` | Orphan with no defining site. |
| Partner-control gate | `…/hobs-operational-purification-914-20261202/03-purification-uniqueness.md` L20: "Realizing partner control for #1721 requires independent access to the relevant records and inverse operations." | partial: L20 | The one statement of content is an operational requirement (executed inverse operations and record access), so its S is read as {R-f, R-o}. No claim is cited as gated by it beyond the unit's own question, so it adds no pair. |
| Spatial-screen gates | 8 files, earliest `…/access-detection-erasure-914-20261202/` (12-02) | none on `main` | Orphan with no defining site. |
| Born-selection gates | `…/access-detection-erasure-914-20261202/02-SHARED-EXCITATION.md` L35; the BORN-SEL line `…/born-sel-b-measure-20261104/`, `…/born-sel-measure-1059-20261130/`, `verification/programmes/oi-qm/born/bs-nl-1059-20261201/` | none on `main` as a sourcing gate | The BORN-SEL records are law-selection research (SC-09's fork, i14), not a sourcing criterion. The "Born-selection gates" named at the 12-02 sites have no defining site. |
| Detection correspondence | 4 files, all in `…/access-detection-erasure-914-20261202/` | none on `main` | Orphan with no defining site. |
| Q-C2-1, Q-C2-2 | `verification/programmes/oi-qm/approximation/unit1/APPROX-UNIT1.md` L219, L715, L720 ("As defined by the round's preregistration draft … not restated here") | off `main` only: drafts at `820519cf` (`handoff-20261109/qc21/preregistration.draft.md` and its Q-C2-2 sibling), cited as provenance | Orphan whose definition is off `main`. Not read here; it is not entered as a criterion. |
| INT-AVAIL "recorded contract" | `…/prep-min-exact-t2-20261110/PROOF.md` L374 and REVIEW-5843234635 L108 ("INT-AVAIL is not discharged"); `…/prep-min-robustness-1pct-20261110/PROOF.md` L394, REVIEW-5845916465 L162 ("open under the recorded contract"); `…/selection-discriminator-20261113/reviews/RECEIPTS.json` L182 ("future source-availability question") | none on `main` | Orphan with no defining site. The sites state that it concerns "sourceability and executable availability", which is SC-02's subject, but the contract itself is not on `main`. |
| #1064 native obligations | `…/access-detection-erasure-914-20261202/1-TIMED-TAP-ACCESS-RESULT.md` L7 ("native preparation, setting, readout and access obligations"); `05-CONTEXTUALITY.md` L35 ("required native-to-lift correspondence") | none on `main` | Orphan. The sites enumerate its parts, which are the targets of SC-03, SC-06 and SC-10, but no file states what discharges them. |
| #1358 outcome labels and rules | `…/native-producer-2-20261117/SOURCE-SCREEN.md` L29–34, L84–92; `…/prep-regress-1-20261119/RESULT.md` §2 | on `main` by quotation (PREP-REGRESS-1 NSC-1 to NSC-5) | Resolved: entered in SC-03 (§2, SC-03 consolidated). |
| #914 c.6941836991 relay | `…/accrec-914-20261201/QM-ACCREC-AUDIT.md` L28 | on `main` by quotation; "by its own text an assistant-written relay, 'not an owner-voice GitHub comment'" | Its items 1 and 4 (a physically sourced request/ready-state producer; a hard stop on any unsourced producer, cell or read) apply SC-03. Item 5 ("an externally checkable consequence") is a test requirement, not a level. Not an owner record, so not entered as a separate criterion. |
| "I13", "untailored prior" | `…/accrec-914-20261201/QM-ACCREC-AUDIT.md` L40 (Finding F-1: "not defined in any file on `main`") | none on `main` | Orphan with no defining site on `main`, found by the accrec audit itself; confirmed by this audit's search. |

**Effect on the verdicts.** None of the orphans without a defining site enters a verdict. Each is a
gate whose S is unknown, so the inventory-complete invariant (orphans zero) cannot be met from
`main` alone: nine orphans have no defining site on `main` (the eight gates listed in §II.8 item 4 and "I13" /
"untailored prior"), and one (Q-C2-1/2) is defined only off `main`. The writer's text in #914 comment
7370262762 counts "the nine items that cannot be closed from `main`" (read by the designated writer, its author, as eight orphans and Q-C2-1/2); with "I13" / "untailored prior" the count is ten.

### II.8b Orphan search

**Method.** Three rounds of `git grep -i` at the census commit, over the census scope of PLAN.md §3
(`papers/`, `book/`, `verification/`).
1. Round 1 extracted every hyphenated label within 40 characters of a narrow locator ("source
   gate", "source stop", "first unsupported link", "ready supply", "resource boundary", "quiet
   region", "selection branch", "invariance branch", "operation-source gate", "physical-source
   gate") over `papers/Main.md`, `verification/programmes/oi-qm` and `verification/audits`.
2. Round 2 extracted every phrase of the form "<qualifier> (source | sourcing | admission |
   readiness | availability | access | preparation | herald | partner-control | purification |
   spatial-screen) (gate | criterion | contract | rule | test | requirement)" occurring at least
   twice in `verification/programmes/oi-qm` and `papers/Main.md`, and read the first sites of each
   phrase not already inventoried.
3. Round 3 ran "sourcing (gate | test | criterion | contract) | source (gate | contract) |
   physical(ly) sourc" over the census scope outside `verification/programmes/oi-qm` and
   `verification/audits/foundations`: 57 files.

**Round 1 labels**, classified: OA-2, TC-A, SA-1, QX-6, O-ACC2, OBS-EMPIRICAL, NATIVE-INT-SRC-2,
H-PREP, C-3, C-5 name units, theorems, hypotheses or tested claims, not criteria. H-PREP is a
named supplied-preparation hypothesis (mechanism-1 DESIGN L929: "Supplied (P3, H-PREP, P2); fails
natively"). INT-AVAIL and BORN-SEL go to §8a.

**Round 2 phrases**, classified:
- "access rule", "access contract", "observer-access rule": the stated observer interface that
  SC-02 quantifies over; `…/drafts/tune-1-20261111/TUNE-1-STEP1.md` L1081 ("Every access contract
  in this table supplies both from outside") applies IR (G3). No new criterion.
- "first native source requirement" (`…/two-path-interference-914-20261202/6-BOUNDARIES-RESULT.md`
  L3: "a matched incident preparation and setting generator on the pinned microscopic carrier")
  applies SC-03.
- "admission gates" and "partner-control gates" (14 and 9 files): orphans, §8a.
- "affine source contract" (`…/native-y-continuation-20261024/CURRENT-HANDOFF.md` L99): a decoding
  hypothesis of one unit; out of scope as a criterion.
- "Candidate testable sourcing criterion" (`verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/PLAN.md`
  L199): a light-cone decoupling bound on spectator influence, stated "as a candidate, not as a
  result". Out of scope: it bounds an approximation error and requires no operation to be provided.

**Round 3 (outside `oi-qm`) found three defining sites**, entered as SC-21 to SC-23:

| Id | Defining site | Wording (excerpt) | Adopter, date | Protects against | S(c) |
| --- | --- | --- | --- | --- | --- |
| SC-21 | `verification/programmes/substratum/continuous-substates/native-link-sourcing-gate.md` L98–128 ("Minimal actual-native sourcing test (candidate must pass all)") | Item 2: "specify finite public apparatus state, incoming preparation and two physically selectable setting-dependent update rules on the same ontology … decoding after the fact is not a native measurement"; item 3: "do not drop rejected attempts or replenish fresh pointer bits for free" | research note, status "research-only" (L3) | post hoc decoding; free resources | {R-f, R-o} for items 2–4. Items 1 and 5 (link carrier, Yang–Mills source) are out of scope. |
| SC-22 | `verification/programmes/substratum/recursive-substates/f2-1-coherence-sourcing/preregistration.md` L36–48 | Representable / Available ("The observer's physically sourced operations execute it") / Derived ("That availability follows from independently justified OI principles, not from a premise posited for the purpose") | preregistration | availability resting on a premise posited for the purpose | {R-f, R-o} on the Op axis, with the Derived level on the Der axis. No F or T component. |
| SC-23 | `verification/programmes/substratum/continuous-substates/observation-context-protocol.md` L60–68; `…/continuous-substates/README.md` L287–292 | "a specific, new physically sourced observer intervention whose existence is independently proved, not the post hoc choice of a different coarse-graining of the same passive record"; "The next candidate must be derived from one microscopic update and observer contract rather than post-hoc decoder freedom." | preregistered protocol (L3) | post hoc coarse-graining or decoder choice | {R-f, R-o}, with IR |

**Round 3, other files classified.**
- Applying SC-01 or SC-02: GR L70, L261, L271; Methodology L399, L415;
  `verification/audits/operational/sourcing-propagation-audit.md` L31, L189;
  `completion-assumption-audit.md` L75, L97; `dense-instrument-bridge-audit.md` L326, L442;
  `OIBridge/StructuralClosure.lean` L53; `SubstratumInterface.lean` L23; `ReadWriteControl.lean`
  L26; `verification/programmes/substratum/source-audit.md` L178, L215.
- Applying SC-21 or SC-23: `…/continuous-substates/native-setting-source-feasibility.md` L70, L194;
  `native-gn-screen.md` L152, L163; `README.md` L274, L294, L337.
- Out of scope (gravitational or energy source, not a measurement interface): GR L30, L320, L420,
  L438, L444, L705; Substratum L536; `…/hzm-energy-sourcing-20261126/`; `…/nl-energy-1049-20261201/`;
  `…/q2r-energy-transfer-1049-20261201/`; `verification/audits/manuscript/prov-corr-20261120/LEDGER.md` L34.
- Restating only (manuscript-edit records): `verification/audits/manuscript/` batch-a-integration
  README L74, L107; bell-operational-reconciliation; intro-corpus-audit SC17 and SC42 tracks;
  post982-minimum-diff; lean-manuscript-census.md L88.
- The remaining round-3 files, classified:
  - New defining site: `…/continuous-substates/native-later-operand-and-controller.md` L126–145,
    entered as SC-24 (below).
  - Co-defining site of SC-21: `…/continuous-substates/shared-gauge-pointer-candidate.md` L64–75
    ("A native bridge must now give an actual map … a permitted setting/measurement apparatus (not
    simply a decoded private cell), and a full record/carrier reuse law").
  - Applying SC-21 or SC-24: yangmills-substate-bridge L93; recursive-substates
    fixed-scale-skew REPORT L132–150 (with IR: "constrain the hidden prior without calibration to
    the target"); native-packet-stochastic-kernel L86; native-interface-selector L120.
  - Applying SC-22: recursive-substates README L43 ("the F2 sourcing gate").
  - Applying SC-02 or SC-08: emergent-lin EL-AUDIT L243, EL-PLAN L63, L173, EL-Q4-RESULT L27,
    L118, L126, EL-RESULT L8, EL-REVIEW L172 (all A1-08's SOURCE GAP); nl-depth ND-AUDIT L175,
    ND-FCOH-PAPER-RESULT L11, L102.
  - Restating only: la-equal-gap PROOF-ATTEMPT L561; the gauge PRESERVATION L24.
  - Out of scope: infinite-xor L3 (a disclaimer); native-nonlinear-compensation L18 ("source
    sites" are lattice cells); a5-feas A5-DEPENDENCY-AUDIT L150 and wave-sign DISPOSITION L104
    (physical sourcing of substratum structure); the probe scripts, the infrastructure retirement
    records, `verification/lean-manuscript-census.json`, `verification/README.md` L316, L1623 and
    the two Lean probe scripts, which restate manuscript or kernel text or use "source contract" for
    axiom reporting.

**Round 4** (SC-21 to SC-24 vocabulary). Terms and files, at the census commit over `papers/`,
`book/` and `verification/` without `*.json`, `*.py`, `*.txt`: "public apparatus" 1; "post hoc
decod" 3; "selectable setting" 10; "autonomous controller" 3; "setting register" 10; "native
actuator" 4; "permitted … apparatus/readout/measurement interface" 4; "native bridge" 7. Every hit
was read. All are applying sites (SC-03, SC-21, SC-24) or out of scope (`papers/Structure.md` L322,
L422: string-theory bridges). Round 4 found no new defining site.

**Broad stems: narrowing rule and counts.** Scope: `papers/`, `book/`, `verification/`, without
`*.json`, `*.py`, `*.txt`, `*.tex`, `verification/audits/foundations/a1exit-*` and this audit's
directory.
- Rule N1 (requirement vocabulary next to the stem): a line containing the stem within 60
  characters, on either side, of "must | requires | required | insufficient | cannot qualify |
  does not count | is not a source | not a native source | qualif", that also names an object of
  PLAN.md §3's inclusion rule ("preparation | control | readout | memory | access | resource | law
  | record | setting | apparatus | instrument | operation"), and that carries none of the
  restating tokens "NOT PASSED", "remain(s) open", "UNSOURCED", "BLOCKED", "SOURCE GAP".
- Rule N2 (rule-shaped): of the N1 lines, those matching "must (be) (physically) source / sourced
  / native / derive / produce / supply / execut / identif / expose / name", "require(s) (a | an |
  the) native / physical / sourced / independent / actual / executed / forward", "is/are not …
  source/native/qualif", "cannot qualify", "does not count/qualify", "qualifies as/only" or "not a
  (native/physical) source".

| Stem | Lines | Files | After N1: lines | After N1: files |
| --- | --- | --- | --- | --- |
| `sourc` | 16,404 | 1,605 | 451 | 260 |
| `native` | 7,689 | 1,267 | 156 | 127 |
| `availab` | 4,757 | 892 | 91 | 72 |
| `readiness` | 1,019 | 332 | 36 | 31 |
| `retention` | 718 | 248 | 46 | 36 |
| `herald` | 1,120 | 205 | 24 | 18 |
| `gating` | 352 | 187 | 4 | 4 |
| `executab` | 932 | 137 | 8 | 8 |
| `drivab` | 267 | 46 | 0 | 0 |

The union after N1 is 725 distinct lines in 365 files; after N2, 75 lines in 66 files. All 75 N2
lines were read.

**Round 5** (the N2 lines, then the vocabulary of what they found). New defining sites:
- SC-25: `verification/programmes/oi-qm/born/bs-nl-1059-20261201/PRESERVATION.md` L24.
- SC-26: `…/selection-discriminator-20261113/support/sel-access/SELECTION-ACCESS-1.md` L108, with
  `…/drafts/tune-1-20261111/TUNE-1-STEP1.md` L1094 and L1496 quoting the same rule.
- SC-27: `verification/audits/operational/stochastic-observer-interface-audit.md` L105–107.
- SC-28: `…/physical-state-operation-compatibility/criteria.md` L1–40, found by the round-5 search
  for "independently sourced" (39 files, all read at the matching line).
- Co-defining site of SC-03: `…/physical-controller-20261107/LEAD.md` L34–39 ("A passing lead must
  identify a controller mechanism available under one fixed OI dynamics, with a physical
  setting-loading process and one incoming carrier preparation common to both settings … A supplied
  gate, coefficient schedule, program write, clock, read port or preparation is an explicit premise
  until its physical source is shown").

The other N2 lines apply SC-02, SC-03, SC-06, SC-21 or SC-24, or are out of scope: the gravitational
and dark-sector sources (book FULL L1881, ch07 L14, GR L581, Substratum L70, SM L811), the
microscopic-to-physical time map (PROGRAMME L185, L352, L415; track-i recurrence-scaling L27,
L261), maintained-linearity (substratum A5), and the a1-11 gauge kernel row. The other round-5
terms gave: "law-selection claim" 1 file; "must be sourced" 6; "not posited" 7 (none new beyond
SC-26); "explicit premise until" 1.

| Id | Defining site | Wording (excerpt) | Adopter, date | Protects against | S(c) |
| --- | --- | --- | --- | --- | --- |
| SC-24 | `verification/programmes/substratum/continuous-substates/native-later-operand-and-controller.md` L126–145 | "A next candidate must source an autonomous controller under the original preparation, with a physical setting register and a causal computation by its stated deadline … the hypothetical perturbation alone proves no admissible original-time source for that controller. It must retain old register information and all B/D residuals" | research note | a statistical label or assumed perturbation taken as an actuator (L130–133) | {R-f, R-o, F}. F: an "original-time source" for the controller. |
| SC-25 | `verification/programmes/oi-qm/born/bs-nl-1059-20261201/PRESERVATION.md` L24 | "A law-selection claim requires an independently sourced preparation and readout, a predeclared admissible class and a fixed failure-inclusive comparison." | preservation record | law selection without executed preparation and readout | {R-f, R-o}, with IR and G4 |
| SC-26 | `…/selection-discriminator-20261113/support/sel-access/SELECTION-ACCESS-1.md` L108; `…/drafts/tune-1-20261111/TUNE-1-STEP1.md` L1094, L1496 | "An observer access restriction must be sourced, not posited because it protects desired quantum outcomes." "Such a physical restriction must be sourced independently" | selection-access record; a quoted source at TUNE-1-STEP1 | an access restriction chosen for its outcome | {R-f, R-o}, with IR |
| SC-27 | `verification/audits/operational/stochastic-observer-interface-audit.md` L105–107 | "Neither `Obs` nor `μ` may be selected because it yields indivisibility. Each must be sourced from already-stated observer access, read-write structure, or C1–C4, and frozen, **before** the induced process is defined" | audit preregistration | choosing the observable or measure for the result | {R-f} on the Der axis, read from "sourced" (a reading), with IR and an order guard |
| SC-28 | `…/physical-state-operation-compatibility/criteria.md` L1–40 | "These data must be specified and sourced **before** choosing an available operation." "Do not define physical states as the orbit or reachable closure of basic preparations under the available operations." | research criteria (status line L3) | defining states from the operations whose compatibility is tested | {R-f} on the Der axis, read from "sourced" (a reading), with IR and an order guard |

**Termination.** Not reached; the search is closed as it stands (§II.8). Round 5 found new defining sites (SC-25 to SC-28). A round 6 over
their vocabulary ("specified and sourced before", "may be selected because", "frozen before",
"failure-inclusive", "admissible class") has not been run, and the narrowing leaves lines unread
(§8).

***

## Part III. Proposals for owner decision; nothing adopted

This Part maps the criteria and findings of Parts I and II onto two splits recorded at #914
comment 7370262762 (posted from the `amaybaum` account at 2026-12-03T06:48:52Z). The record presents
both splits as put forward for consideration, not adopted. The owner phrases quoted below are those
the record quotes, as supplied verbatim by the designated writer; everything else in this Part is
the writer's own mapping or summary. Nothing here adopts a split, changes a criterion or changes a
status. Every entry keeps its basis label (traced or reading-only).

### III.1 The two splits

- **(A) Ordinary physical capabilities versus specifically quantum capabilities.** For ordinary
  capabilities: "Functional realizability should generally suffice". For quantum capabilities:
  "realizability alone is insufficient for the explanatory claim".
- **(B)** "replacing the single binary assessment with several distinct scientific assessments". The
  record names four: (1) basic observer realizability; (2) operational sourcing; (3) quantum
  representability; (4) quantum selection. The gloss of (2) used here, preparing, manipulating,
  measuring and recording through native dynamics, is the writer's summary.

### III.2 The four assessments

**(1) Basic observer realizability.**
- *Criteria bearing on it:* SC-08 (observer selection, P8); SC-14 to SC-17 (candidates with no
  dependent claim); the Stage 1 question Q-A, which is not a criterion but the plan's first question.
- *What `main` establishes:*
  - Existence of a realizing dynamics for supplied data: Main L594, R-f, representation axis.
    Traced.
  - Acquisition, transfer and storage under Main's §3.2 rule (links 1–3): established at R-o, exact,
    on the transversely uniform sector (§I.1). Traced.
  - Delayed retrieval and the composed sequence in the plan's narrow sense: a new paper derivation
    (§I.2), at R-o on the transversely uniform sector. Traced to `main` inputs; the derivation itself
    was re-derived and found correct in the independent result review.
  - The anti-Boltzmann-brain exclusion i11, at {R-f, F, T}, conditional on (EM) (Main L758, L762,
    L766, L770). Traced. It concerns where observers can exist, not quantum behaviour.
- *Remaining gap:* an executing read that writes the retrieved value into a further held record,
  and an observer-record delay and fidelity for a named use (§I.2, §I.3). (C2-structural) cannot
  stand in for the second (§I.3 item 3). Traced.
- *SC-14 to SC-17:* verdict (1), no dependent claim, resting on the recorded searches (§II.5).

**(2) Operational sourcing.**
- *Criteria bearing on it:* SC-01, SC-02, SC-03 (with PREP-REGRESS-1's NSC contract), SC-04, SC-05,
  SC-06, SC-10, SC-11, SC-12, SC-13, SC-18, SC-19 (PSH-ACCESS), SC-20a, SC-20b, SC-21, SC-23,
  SC-24 and SC-26.
- *What `main` establishes:*
  - i3, the frozen-sourcing verdict: every operation the present observer interface sources
    preserves nonnegative entries, and the rule adds no availability (PROGRAMME L40, L82, kernel
    `frozen_sourcing_verdict`). A negative result at R-o. Traced.
  - i17, PREP-REGRESS-1 node 1: under any invariant law no native history raises readiness, so a
    physical source needs an admissible resource supply and a native mechanism that makes it
    available (RESULT L50–52, L70–74; reviewed CONFIRMED). A negative result at R-o. Traced.
  - Stage 1's R-o transfer and storage, as in (1). Traced.
  - No positive native source of preparation, setting, readout, record or access is on `main`: i5,
    i7 to i10, i15, i16, i18, i21, i24, i25 are open targets.
- *Remaining gap:* a positive native source at R-o for the operations of a measurement: the #914
  targets O-INS, O-RDY, O-SET, O-REC and O-ACC. The orphan gates that would test parts of it have
  no defining site on `main` (§II.8 item 4).
- *Verdicts:* SC-02 justified (traced, i3). SC-03 stronger than needed, excess {F, T}, with one
  traced exclusion pair (i17) that does not decide it. SC-04, SC-05, SC-06, SC-10, SC-13, SC-18,
  SC-19, SC-20b and SC-24 stronger than needed (reading-only, weak). SC-01, SC-11, SC-12, SC-20a,
  SC-21, SC-23 and SC-26 justified (reading-only).

**(3) Quantum representability.**
- *Criteria bearing on it:* SC-22 (its Representable and Available levels), SC-27 and SC-28 (order
  and independence guards on the representation), and SC-01 as applied at Main L99.
- *What `main` establishes:* on every finite accessible horizon the stochastic laws S, their finite
  reversible deterministic realizations D and the fixed-basis unitary/Born representations
  \(Q_{\mathrm{fb}}\) are the same class, \(S\iff D\iff Q_{\mathrm{fb}}\) for a supplied law
  (Main L82, L99, L445; kernel `verification/lean-mathlib/OIBridge/Equivalence.lean`: `Qfb_imp_S`
  L245, `D_imp_Qfb` L294, `S_imp_D` L422, assembled in `finite_horizon_equivalence` L462). The
  existence of a unitary/Born representation "requires neither C4 nor indivisibility" (Main L445). Kernel-checked,
  at R-f on the representation axis. Traced.
- *Remaining gap:* Main L445: "The remaining question is not whether a quantum representation
  exists, but whether an entire controlled family of preparations, coherent instruments, and
  composites is represented simultaneously by the standard local operational quantum theory."
  Main L489: the equivalence "does not by itself determine a coherent extension of the fixed-basis
  theory". The physical sourcing of the five completion conditions is open (Main L99; GR L70).
  Traced.
- *Verdicts:* SC-22, SC-27 and SC-28 justified (reading-only).

**(4) Quantum selection.**
- *Criteria bearing on it:* SC-09 (the law-selection fork), SC-25 (law-selection claims require
  sourced preparation and readout), SC-07 (SPEC: "For every extension: UNSOURCED"), SC-12 (D-OB7:
  conditioning does not select the law), SC-26 (an access restriction is not posited to protect
  quantum outcomes) and SC-19 (PSH-STATE).
- *What `main` establishes:* not the selection. Main L696 states "the operational theory's unique
  selection remaining open". i6 (OI selects the full quantum operational class) and i14 (selection
  of the operational law) are open targets. Traced, as a statement that the target is open.
- *Remaining gap:* a derivation that selects the quantum operational class, with the operations
  that realize it executed (SC-25) and the observable and measure fixed independently of the target
  (SC-26, SC-27).
- *Verdicts:* SC-09 weaker than needed, deficit {R-o} (reading-only); SC-25 already supplies the
  missing component for law-selection claims. SC-07, SC-12, SC-25 and SC-26 justified
  (reading-only).

### III.3 Split (A) applied

- **Ordinary capabilities:** acquisition, transfer, storage and retrieval of records; preparation
  and readout as capabilities. Assessment (1) and the classical part of (2). Under the quoted phrase,
  "Functional realizability should generally suffice". On the findings, the R-o components kept by the G-tests
  (executed operation, window and fidelity, independence, resource accounting) are what these
  claims use, and the F and T components of SC-03, SC-04, SC-05, SC-06, SC-10, SC-13, SC-18, SC-19,
  SC-20b and SC-24 are not used by any traced claim (§II.5a). The findings agree with that phrase in
  that no traced claim uses an F or T component; they differ in level: the kept components are at
  R-o (Q2 row 3, 'Realizable operational procedures'), above R-f. This rests on reading only for the
  positive claims.
- **Quantum capabilities:** nonclassical operations beyond the present interface (i4 with O-PHASE),
  coherent phases available to the observer (i23), operational interference and entanglement (i2),
  and the selection of the quantum class (i6, i14). Assessments (3), (4) and the nonclassical part
  of (2). On the findings realizability is already established for the representation (assessment
  (3), traced), and the explanatory claim still needs the selection (assessment (4)) and a sourced
  nonclassical operation (i3 shows the present interface does not supply one; traced). This is
  consistent with the quoted phrase "realizability alone is insufficient for the explanatory
  claim".

### III.4 Genuine prerequisites and desirable but nonessential objectives

**Genuine prerequisites for QM reconstruction, as the findings show them:**
1. **Quantum selection** (assessment (4)): a derivation that selects the quantum operational class.
   Open on `main` (Main L696). Traced. Without it the reconstruction is representation, not
   derivation.
2. **A sourced nonclassical operation** beyond the present observer interface (i4, O-PHASE): i3
   shows the present interface sources only operations that preserve nonnegative entries. Traced.
3. **Simultaneous representation of a controlled family** of preparations, coherent instruments and
   composites (Main L445, L489). Open. Traced.
4. **An executing read into a held record**, with a stated observer-record delay and fidelity
   (§I.2, §I.3). Open. Traced. This is an ordinary capability. PLAN.md §2's named use requires it at
   R-o; the phrase quoted for split (A) names R-f, so the two differ on this item.
5. **The kept guards** in every criterion: executed operation (G1), window and fidelity (G2),
   independence of the target (G3) and resource accounting (G4). Reading-only: they are what the
   G-tests keep (§II.5), not results of a traced claim.

**Desirable but nonessential objectives, as the findings show them:**
1. **Origin (F) and justified-law (T) components for R-o claims** in SC-03, SC-04, SC-05, SC-06,
   SC-10, SC-13, SC-18, SC-19, SC-20b and SC-24. No traced claim on `main` uses them, and none shows
   a positive R-o result needing them (§II.5a). Reading-only, weak. SC-03's NSC-5 is proposed as the
   condition for stating a result unconditionally, not for the R-o claim.
2. **Spontaneous formation of apparatus, indefinite record stability, nonlinear protection and a
   privileged observer capability** (SC-14 to SC-17): no dependent claim on `main` (recorded
   searches). Context: the owner's guidance at #914 comment 7368650338 (`amaybaum`,
   2026-12-03T05:21:23Z) states "There is no inherent need to establish" each of these.
3. **Note: (C2-structural) is not a substitute for observer-record adequacy.** It holds by
   reversibility, but global recoverability neither suffices nor is needed for operational
   persistence (§I.3 item 3, the writer's derivation).
4. **#1736:** not classified here. Its held plan's question overlaps prerequisite 4 (§I.6 item 3,
   quoted); unexecuted, it supplies no result, and whether it is needed is an owner decision.
5. **Formation (F row) and genericity (T row) of quantum behaviour, and its unavoidability (N
   row):** no traced claim about quantum behaviour uses them (§II.6). They are research objectives
   beyond the reconstruction. Reading-only.

**Not classified:** the nine orphans and Q-C2-1/2 (§II.8 items 4 and 5). Without a defining
site their requirement sets are unknown, so they are neither prerequisites nor nonessential on this
record.

***

## Part IV. Cross-reference to #1741 (unreviewed, off `main`)

Branch `research/reversibility-dependency-1741-20261203` at `0e86fe47`,
`verification/audits/foundations/reversibility-dependency-1741-20261203/RESULT.md`, row R14, read
here at that commit. That record states: "C2-structural retention by reversibility (Main:18, :76, :82, :184) | Rep | (c)
| bijectivity gives disjoint posteriors (information-level retention), a consequence of W1 (W2);
fails without Wi: `φ(v,h) = (h,0)`; bijectivity does not give W5 local persistence". In that
record's plan, W1 is injectivity on the states reached by positive-probability histories and W5 is
"retention of a specified record between its write and its readback (local preservation)", with the
note "global recoverability of the past is not local persistence of a record, since a bijection may
move or re-encode it, and a non-injective map may keep it" (PLAN.md L126, L130 at `0e86fe47`).

So that record states that retention "by reversibility" is class (c) under W1, and that bijectivity gives information-level
recoverability of the past, not local persistence of a record until readback: R14 cannot source
local record persistence. This agrees with §I.3 item 3.

**Classification (§A.42 item 8): provenance.** The result is unreviewed and off `main`. No claim in
this record uses it: §I.3 item 3 rests on its own derivation of both directions, and no verdict
depends on R14.

***

## Off-`main` items used in the whole result (quoted, with author and time)

- **#914 comment 7368335270** (`amaybaum`, 2026-12-03T05:03:53Z): the owner's Q2 table, which the
  record's writer describes as "hypothesis for the audit, not its answer":

  | Scientific claim | Minimum requirement |
  | --- | --- |
  | Embedded observers can exist | Functional realizability |
  | Physical measurements are possible | Functional realizability |
  | Preparation and readout operations are physically accessible | Realizable operational procedures |
  | Quantum statistics emerge | Derivation of the relevant operational probability law |
  | Experimental configurations form from specified precursors | Formation |
  | Quantum behaviour is generic | Typicality under a justified probability law |
  | Quantum behaviour is unavoidable | Necessity under stated conditions |

- **#1147 comment 6894144708** (`amaybaum`, 2026-11-15T12:13:48Z), O-RDY plan r5:
  - "N-8 | **Source trace.** Every booked input readiness on which N-0(b)'s departure depends is
    traced to an executed herald. Readiness carried by a measure, declared or derived, is not a
    source".
  - "[P] **Origin rule** (for N-8 failures). Readiness carried by a measure, whether from a declared
    `μ`-datum, a measure choice or a derived measure, is **relative to `μ`** if used in place in
    `R`, and **relocation** if `φ` moves it into `R`, with or without a producer region."
  - The Q8 and Q9 answers are quoted in PLAN.md §3.
- **#866 comment 6649267203** (account `amaybaum`, 2026-11-05T03:57:14Z), an administrative record
  of the owner's decisions of 2026-11-05 given in a session chat, quoted there:
  - "**D-OB7:** Accept the narrowed classification. Conditioning on the observer's present visible
    value, and computing an in-realization history posterior given an initial law, are existing
    construction steps in Main."
  - "This does not establish a physical mechanism that selects the probability law or generates a
    laboratory preparation."
  - "**D-OB8:** Record H-PREP as an explicit open hypothesis: identifying a laboratory preparation
    with conditioning on the observer's own records within an existing realization."
  - "Retained records, reliability, readiness and selectable interactions remain independent
    unresolved requirements. Do not treat the conditional reduction as a derivation or a proof of
    minimality."

  **Difference from the Q9 citation.** The Q9 answer (#1147 c.6894144708) gives D-OB7's subject as
  "conditioning". The original's subject is two steps, conditioning on the present visible value
  and computing an in-realization history posterior given an initial law, and it first classifies
  both as existing construction steps in Main; "This" refers to both. The quoted predicate is
  verbatim. The difference does not change SC-12: both steps are representation-axis constructions,
  and the bar applies to both. D-OB8's last sentence, from the same record, lists retained records,
  reliability, readiness and selectable interactions as requirements independent of H-PREP. These
  are operations and their window (G1, G2), so they support SC-12's S = {R-f, R-o} and add no F or
  T component.
- **#914 Issue body** (as read 2026-12-03T05:03:53Z), row: "O-INS: Native preparation and
  measurement instrument | High | O-RDY, O-SET, O-REC, O-ACC | blocked: O-RDY, O-SET, O-REC, O-ACC".
- **Branch `research/native-readiness-producer-914-20261202` at `4cd01c5c`**, `PLAN.md` L223:
  "L6 physical source of the seed and the quiet environment (UNSOURCED in every outcome)". L135
  defines Rd (ii): "the resource ledger lists only the seed, the quiet region \(Z_k\) of §3.1 with
  its size, and the update". These lines are support off `main`, quoted here.

**Added in the combined record.**
- **#914 comment 7370262762** (posted from the `amaybaum` account at 2026-12-03T06:48:52Z, recording
  the owner's decision given shortly before that time): the option-B decision quoted in the Standing,
  and the owner phrases for the two splits quoted in Part III, which the record presents as put
  forward for consideration, not adopted. All quoted text is as supplied verbatim by the designated
  writer; the record was not read directly here, and the independent result review confirmed it
  verbatim against the record. Provenance and authority for closing the search; it
  supports no verdict.
- **#1147 comment 6894144708** (`amaybaum`, 2026-11-15T12:13:48Z), O-RDY plan r5 rows used for
  SC-10:
  - N-0(a), first sentence: "`U`, `ν`, a reference law `ρ_R` on `R` that does not depend on `μ` and a tolerance are
    stated in configuration terms before `φ` and `μ` are examined."
  - N-1: "**One lift.** `ν` arises from finitely many steps of the fixed `φ` from the joint state
    under the one `μ`; no write outside `φ`; no second model or per-run law".
  - N-2: "**Producer.** `P`'s executing interaction carries the readiness into `R`; residual state
    and correlations booked".
  - N-3: "**Request** (selectable tier). Written in `Z` independently of the uncontrolled carrier
    supply".
  - N-4: "**Access.** The ready condition is certified by what the observer holds at `t_r`; "held"
    is stated (present `V`, or a sourced retained record)".
  - N-5: "**Heralds, failures.** A herald is an executed interaction writing an event held until
    `U`; rejected mass reported; nothing renormalized; an event mass is a rate only if its herald is
    executed".
  - N-6: "**Resources.** Consumed readiness, sink capacity, residual correlations booked
    informationally; no free reset, blank or fresh independence".
  - N-7: "**Timing.** From a sourced clock or ledger, or the global index with the apparatus clock
    recorded as absent".
- **Branch `research/native-readiness-producer-914-20261202` at `4cd01c5c`**, `…/native-readiness-producer-914-20261202/PLAN.md` L99:
  "The class is fixed before any output." Used for SC-13 (G3); support off `main`, quoted here.
- **#914 comment 7368650338** (`amaybaum`, 2026-12-03T05:21:23Z): quoted as context in §I.3 item 3
  and Part III. Provenance; it supports no verdict.
- **#1741 RESULT.md row R14 and PLAN.md L126, L130** at `0e86fe47` on
  `research/reversibility-dependency-1741-20261203`: Part IV. Unreviewed; provenance.
