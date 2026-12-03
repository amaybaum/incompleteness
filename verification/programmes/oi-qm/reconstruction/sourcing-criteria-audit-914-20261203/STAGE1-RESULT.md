# Stage 1 result: information persistence on `main` (Q-A)

**Standing.** This is Stage 1 of [PLAN.md](PLAN.md), accepted at
`4ad5cd532d5d3fa7f56b9be10e125e3013725284` ([PLAN-REVIEW.md](PLAN-REVIEW.md)). The corpus is `main`
at `0907679d79ab0dea95e8c17fb87e4632b206ce94` together with the plan. The work is paper-only and no
computation was run. Every verdict here is a proposal for the independent result review. No
criterion or sourcing status changes, and physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** Under #914, decide whether `main` establishes a connected acquisition,
transfer, storage and delayed-retrieval sequence under Main's §3.2 rule. If it does not, name the
first concrete gap and the investigation that would close it.

**Target.** The target is the owner's definition (#914 comment 7368655666, `amaybaum`, recorded
2026-12-03T05:21:41Z), quoted in PLAN.md §0: "Information persistence is the physical realizability
of acquiring, transferring, storing and subsequently retrieving information through ordinary
substratum dynamics, with sufficient fidelity and duration for its intended operational use." The
authority is #914 comment 7368335270 (`amaybaum`, recorded 2026-12-03T05:03:53Z). The plan is
quoted there and in PLAN.md §0, and no other off-`main` item is used.

**Instance.** The instance is posit-ledger item (xiii) on the simple-cubic graph of item (x), with
\(q=2\) and \(F\) the nearest-neighbour sum: \(u'_x=\sum_{z\sim x}u_z+v_x\), \(v'_x=u_x\)
(`papers/Main.md` L298, L740). Writing \(v_t=u_{t-1}\), this is the second-order rule
\(u_{t+1}(x)=\bigoplus_{z\sim x}u_t(z)\oplus u_{t-1}(x)\).

Abbreviation: BT is
`verification/programmes/oi-qm/reconstruction/reversible-readiness-914-20261202/B-TRANSPORT-RESULT.md`,
which has an independent non-author result review (`…/reversible-readiness-914-20261202/SYNTHESIS.md`
L3). It uses this rule on the periodic cubic box \(\mathbb Z_{24}\times\mathbb Z_4\times\mathbb Z_4\)
(BT L7).

## 1. Links

All levels below are read from what each line shows, not from the record's own label.

| Link | Verdict | Evidence (`main`) | Level shown | Fidelity, duration | Carrier | IR |
| --- | --- | --- | --- | --- | --- | --- |
| 1. Acquisition | established | Main L298, L306: one step writes \(u_z\) into \(u'_x\) for every \(z\sim x\) | R-o (exact algebra on the specified rule) | exact; one tick | \(u_x\) at a neighbour of the source site | holds over both values of the acquired bit; the blank remaining inputs of \(u'_x\) are a supplied preparation, not the target |
| 2. Transfer | established | BT L7, L13: under transverse uniformity, the supplied profile moves as \(u_t(j)=a_{j-t}\) | R-o (exact induction) | exact; one plane per tick | transversely uniform paired planes \((u_{t-1},u_t)\) | holds over both values of each bit (BT L13). Uniformity and directed pairing are supplied: the BT L41 control drops the pairing and loses directed transport |
| 3. Storage | established | BT L15, L43: the field retains every profile entry, and \(u_{24}(0)=h\) | R-o (exact) | exact; at least 24 ticks, period of the box | moving paired planes; carrier changes site every tick | holds over \(h\in\{0,1\}\); same supplied profile as link 2 |
| 4. Delayed retrieval | established in the plan's narrow sense | BT L31: the receiver's current value at tick 5 is \(b_1\) and at tick 10 is \(b_2\); BT L43: at tick 24 it is \(h\) | R-o (exact; the later native receiver state is a function of the stored value) | exact; 5, 10 and 24 ticks | receiver site \(u_t(0)\) | holds for the native dependence. Retrieval into a separate held record is not native: the ideal read interface is supplied (BT L33), with record reuse at BT L35 |

Link 4 is established only as a later native state that depends on the stored value. No result on
`main` shows, under this instance, an executing read that writes the value into a further held
record. The closest native use is
`…/hobs-accessibility-wave-914-20261201/B-NATIVE.md` L26–36, where \(u_2(4)\) depends on the held
\(v_1(2)\). That result is on a declared one-dimensional neighbourhood, is not counterfactually
isolated (L38), fails replay exclusion (L44), and has its blank and input externally specified (L46).

## 2. Composition

No result on `main` states the four links as one sequence under this instance. BT composes links 2–4,
but only from a supplied directed profile (BT L13); its first open obligation is the preparation
process for that profile (BT L45). B-NATIVE composes acquisition, a one-tick hold and a use, on a
one-dimensional neighbourhood over four ticks (L18–36).

A paper composition proof does not follow from the established links. The output of link 1 is the
undirected spreading pattern of the rule (B-NATIVE L18–24; Main L306), not the transversely uniform,
directed paired profile that links 2–4 take as input (BT L13, L41). Joining the two requires a
producer of that profile from an acquisition output. Showing that the acquired value is retrieved
after a long delay without such a producer would need a computation of the rule's evolution from an
acquisition configuration, and that is outside the accepted scope (PLAN-REVIEW.md, condition 1).

**Verdict: composition gap.** The missing step is a native process under the §3.2 rule that maps
the output of an acquisition interaction to the directed paired carrier that storage and delayed
retrieval use.

## 3. Adequacy

1. **Against (C2-structural): positive**, by reversibility (Main L76: "In a bijective realization
   reversibility supplies this retention for every law"). Main L76 states no numerical window. This
   part concerns a hidden record and was positive in advance (PLAN.md §6).
2. **Observer-record adequacy: not shown.** No named use on `main` fixes an observer-record delay and
   fidelity for an experiment class. No sequence on `main` under this instance composes all four
   links.

## 4. Other instances and classes (not counted)

- B-NATIVE (L7–12): the §3.2 update on a declared one-dimensional neighbourhood. It shows
  acquisition, hold and use over four ticks, with the qualifications in §1.
- `…/temporal-access-914-20261201/RESULT.md` L3: the rounded N3 rule at \(q=4\). STOPPED at the joint
  preparation and ready-reader source.
- `…/o-acc-native-record-20261117/O-ACC.md` L219, L338: an exact one-tick carry on the eight-state
  carrier of `IndependenceCensus.lean`, which is a different model.
- `…/organized-preparation-914-20261202/`: a classical pneumatic fixture, which is a different model.
- Main L594: the class reading (single controlled dynamics for supplied data), on the
  representation axis.
- `papers/Complexity.md` L292: the C1–C4 bijections neither copy nor grow, which is a class
  statement.

## 5. Implications under PLAN.md §8 (proposals)

1. Q-A for the §3.2 instance is **not established for observer records**. The links are each
   established at R-o, with link 4 only in the narrow sense. Adequacy rests on (C2-structural)
   alone, and composition is a gap.
2. **Named gap and the investigation that would close it:** a native producer, under the §3.2 rule,
   that takes an acquisition output to the transversely uniform directed paired carrier, and an
   executing read that writes the retrieved value into a held record. These coincide with BT L45's
   first open obligation and B-NATIVE L46's missing producer.
3. **#1736.** Its accepted plan tests the persistence of a single carrier. The gap above is a
   change of carrier from acquisition to transport, plus a read into a further record, so #1736 is
   not the investigation that closes it. Its plan stays preserved and is not executed.
4. Stage 2 follows (PLAN-REVIEW.md, condition 1).
