# Measurement-sourcing criteria: audit plan

**Standing.** Paper-only audit plan (Q6). It executes nothing, adopts no premise and changes no
criterion, no sourcing status, no manuscript, Lean module, registry or `AGENTS.md`. Execution needs
one independent non-author acceptance of this exact file; the audit then runs without further
approval while its scope is unchanged. Every output is a proposal: a change to a criterion or to the
physical-measurement-sourcing status is a separate owner decision. Physical measurement sourcing is
**NOT PASSED** and is not tested here.

**Authority.** Owner `amaybaum`, coordinating session, 2026-12-03T05:03Z ("Approved, proceed as
suggested"), recorded verbatim at #914 comment 7368335270. The approved text, quoted exactly:

> "**Q6 audit:** a paper-only audit of all existing measurement-sourcing criteria, not only native
> preparation, under these principles:
> - observers are ordinary substratum configurations under the same laws;
> - realizability, formation, typicality and necessity are distinct claims;
> - functional realizability suffices unless a specific physical claim independently justifies more;
> - the criteria do not demand the origin of an apparatus to establish its capabilities;
> - genuine physical requirements are preserved, and success is not redefined to pass.
> The audit plan needs independent plan acceptance and then runs without further approval if its
> scope is unchanged. Changes to criteria or to sourcing status need my separate decision.
> **Q2:** the audit maps each reconstruction claim to its minimum requirement, starting from my
> proposed table as a hypothesis.
> **Four-level framework:** adopted as a working research framework. No AGENTS.md or manuscript
> change. … No new premises, manuscript changes or merges."

The owner's further remark, from the same session as relayed to the writer: preparing an
experimental state with an existing apparatus is relevant to reconstruction; how the apparatus came
into existence is a separate physical-origin problem; OI should derive the capabilities and limits of
observers, not necessarily their existence as a historical consequence of the dynamics. The audit
treats this as the owner's stated view, to be tested claim by claim, not as a premise.

**Accountable Issue and scope.** Owner decision (`amaybaum`, coordinating session, 2026-12-03, about 05:13Z), recorded verbatim at #914 comment 7368510135:

> "Use #914 as the accountable Issue for the audit.
> The audit concerns the foundations of OI–QM reconstruction as a whole, not merely ready-state
> preparation. Assigning it to #1147 would unnecessarily narrow its conceptual scope.
> * #914: owns the audit, its conclusions and any subsequent decisions concerning
>   measurement-sourcing criteria.
> * #1147: supplies preparation-specific evidence, definitions and dependencies.
> * #1735 and #1736: remain dependent investigations, with execution held until the audit
>   establishes their scientific necessity.
> The proposed audit methodology is appropriate. I would add only three clarifications:
> * Classify individual claims, not entire theorems or research directions. Different conclusions
>   within the same theorem may require different levels of sourcing.
> * Distinguish mathematical representability from physical derivation. Establishing that quantum
>   statistics can be represented is not equivalent to establishing why embedded observers
>   experience those statistics.
> * Distinguish operational preparation from historical formation. An observer's ability to prepare
>   an experimental state is not equivalent to the substratum spontaneously producing the observer
>   or its apparatus.
> The audit should not presume that realizability is always sufficient. Equally, it should not
> retain stronger requirements merely because they were previously adopted.
> The objective is to identify the minimum physically justified requirements for reconstructing
> quantum mechanics, without sacrificing explanatory power.
> I recommend proceeding with the revision, draft PR and independent plan review under #914. Keep
> the audit paper-only unless a specific unresolved question genuinely requires computation.
> No additional verification layers or governance complexity are needed. Physical measurement
> sourcing remains NOT PASSED until the audit is completed and its conclusions are adopted."

Accountable Issue: #914, which owns the audit, its conclusions and later decisions on
measurement-sourcing criteria. #1147 supplies preparation-specific evidence, definitions and
dependencies. PRs #1735 and #1736 are dependent investigations whose execution is held until the
audit establishes their scientific necessity.

**Writer and review.** The designated writer is the coordinating session, under #914 comment
7367335921 (owner `amaybaum`, 2026-12-03T04:09Z); the audit execution is carried out under that
writership. Plan acceptance and the result review are each by an independent non-author agent that
took no part in drafting or executing the audit.

Drafting snapshot `D`: `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`. Paths below are
relative to the repository root at `D` unless a commit is named.

***

## 0. Goal link (§A.47)

Objective (owner, above): identify the minimum physically justified requirements for reconstructing
quantum mechanics, without sacrificing explanatory power.

Item served: OI–QM reconstruction (#914); native ready-state preparation (#1147, O-RDY) and record
stability, which the owner ranks highest (#914 comment 7367335921). For each existing
measurement-sourcing criterion, the audit decides which of the four levels the reconstruction claims
that depend on it actually use in their derivations, and therefore whether that criterion is a
prerequisite of those claims as stated, stronger than they need, or weaker than they need. The Goal
link names no expected outcome; §6 discloses what can be read off in advance.

***

## 1. Levels and the robustness criterion

**Four levels** (owner-adopted working framework):

| Level | Claim | Requires |
| --- | --- | --- |
| R-f, functional realizability | A configuration with the stated capability exists under the substratum's laws. | A state and the dynamics from it performing the capability. |
| R-o, operational realizability | A stated operational procedure (preparation, control, readout, memory) is executed by the dynamics at stated fidelity and stability. | R-f plus the procedure, its fidelity and its stability window. |
| F, formation | The configuration arises from independently specified precursors under the dynamics. | A precursor class and the dynamics; no probability. |
| T, typicality | It arises with a stated probability under a justified law. | A law fixed in advance and the probability. |
| N, necessity | It, or a functional equivalent, must arise under stated conditions. | A proof over every history in a stated class. |

R-f and R-o are the two forms of realizability. Observers and apparatus are ordinary substratum
configurations: any capability credited to them is a capability of a configuration under the same
update, and reads, heralds and selections are native operations, never assumed.

**Two distinctions, kept as separate axes of the claim map (§3).**
- **Representability versus physical derivation.** A claim that quantum statistics *can be
  represented* (a representation exists for a given law) is distinct from a claim that embedded
  observers *obtain* those statistics through operations of the dynamics, and from an account of why
  they do. Each is mapped on its own row; a result for one is not credited to the other.
- **Operational preparation versus historical formation.** Preparing a state with an existing
  apparatus, given that apparatus as an ordinary configuration, is operational (R-o). The substratum
  producing the observer or the apparatus is formation (F), or typicality (T) when a probability is
  attached. A requirement on the origin of an apparatus is not a requirement on its capabilities.

**Robustness criterion (IR).** Attributed to the designated writer of the native-readiness round and
recorded as that writer's addition, not the owner's, at #914 comment 7367614223; stated at
`02-NATIVE-SOURCING-PLAN.md` §1.2 on branch `research/native-readiness-producer-914-20261202` at
`4cd01c5c4ba040e664e85e3dde4d3df495c73634` (off `main`; provenance). A realizability or formation
result is informative only if the configuration class is specified independently of the target and
the result is robust across the class. IR applies at every level; it is the guard against a supplied
configuration encoding the answer ("representing quantum statistics is not deriving them", §A.29),
and it is not a formation requirement.

***

## 2. Inventory method

### 2.1 Census

At the execution head, `git grep -n -i` over `papers/`,
`book/`, `verification/` (excluding `*.json`, `*.py`, `*.txt` data and the `a1exit-*` deletion
ledgers, whose hits are recorded by count only) for two independent term families:

- **Family 1 (status words):** "measurement sourcing", "physical sourcing", "NOT PASSED",
  "UNSOURCED", "source gate", "source stop", "SOURCE GAP", "first unsupported link",
  "first missing", "sourced".
- **Family 2 (content words):** "admission", "native producer", "ready supply", "ready precursor",
  "relocation", "representable only", "O-RDY", "H-PREP", "MP-0a", "MP-0b", "quiet region",
  "per-attempt supply", "supplied", "resource boundary", "selection branch", "invariance branch",
  "readiness", "readout fidelity", "persistence", "record stability".

Counts at `D` (Family 1, files): "measurement sourcing" 176; "NOT PASSED" 246. Each hit is
classed as **defining** (states a criterion or pass condition), **applying** (scores a construction
against one) or **restating** (repeats a status). Only defining sites enter the inventory. The
search also covers the off-`main` branches named in §2.3, read as provenance.

### 2.2 Completeness check

1. Every applying site must cite or use a criterion that traces to a defining site in the inventory.
   An applying site whose criterion has no defining site is an **orphan**; each orphan adds a
   defining-site search, and the check repeats until no orphan remains.
2. Family 1 and Family 2 are run separately; a defining site found by one family only is reported,
   and the list of such sites is the measure of each family's miss rate.
3. Every directory whose records state "NOT PASSED", "UNSOURCED" or a source stop is listed with the
   criterion it applied (census of gates); no directory may end without one.

### 2.3 Starting sources located at drafting

| Source at `D` unless stated | Criterion family |
| --- | --- |
| `papers/Main.md` lines 99, 652, 670, 696 | "physical sourcing open" for instruments, preparation, memory and readout; ledger item (xiv), line 740 |
| `verification/programmes/oi-qm/reconstruction/controller-preparation-1-20261108/` (CP-PREP-1, first "source gate NOT PASSED", 2026-11-08) | native controller-preparation source gate (#866) |
| `…/native-producer-2-20261117/SOURCE-SCREEN.md` "Scope and admission rule" | #866 three-item admission rule: native update on `main`; structural difference from the old cut; independent physical motivation and an eligible initial/boundary-law or autonomous history source |
| `…/native-apparatus-source-20261113/` (ASSESSMENT; TUNE-1-SOURCING r2 rows (a)–(f)) | apparatus capability decomposition: dynamics, preparation, control, readout, memory, resource scaling; H-PREP, MP-0a/b, O-RDY |
| `…/diffusion-readiness-20261118/ASSESSMENT.md`; `…/repeatable-measurement-feasibility-20261118/DECISION.md` | first "Physical measurement sourcing: NOT PASSED" sites; joint ready precursor and selectable request producer |
| `…/physical-source-hypotheses-20261118/` (PSH-1 ledger, ranking, reviews) | typed source families and gates |
| `…/physical-coupling-pc1/preregistration.md` §4 | fork rule: selection branch or invariance branch for a law |
| `…/measurement-record-formation/amendments/MR-star.md` L1353–1366, L1530–1533 | "sourced ready supply", quiet region |
| `…/native-preparation-quantum-behaviour-914-20261202/`; `…/native-producer-capture-marker-914-20261202/`; `…/access-detection-erasure-914-20261202/`; `…/hobs-*-914-2026120[12]/` | per-attempt matched-precursor stop; "B6, QX and purification gates" |
| `…/o-acc-native-record-20261117/O-ACC.md`; `…/observer-access-20261106/`; `…/selection-discriminator-20261113/` | native record, access and selection criteria |
| `verification/audits/physical-realization/` (c4-causal-readback, concrete-cut); `verification/audits/foundations/` observer audits (a1-05, a1-06, a1-08, a1-free-p12b) | physical realization and observer criteria |
| Branch `research/native-readiness-producer-914-20261202` at `4cd01c5c`: `PLAN.md`, `RESULT.md`, `02-NATIVE-SOURCING-PLAN.md` (off `main`) | G, S, R, P (window \(\tau_P=2^k-2\)), Rd; IR; claim levels; L6 |
| Branch `research/probability-selection-914-20261202` at `0a3cb835`: `02-RECORD-STABILITY-PLAN.md` (off `main`, under review) | context only |
| #1147 comment 6894144708 (`amaybaum`, 2026-11-15T12:13:48Z): Q8/Q9 answers (quoted in §2.5); the O-RDY plan r5 it carries (conditions N-0 to N-8, origin rule, labels; reviewed ACCEPT at r5, not an owner decision) | native / relative to μ / relocation / representable-only classification of O-RDY |
| #866 comment 6649267203 (D-OB7), as cited in #1147 comment 6894144708 | conditioning is not a physical selection or preparation mechanism (quoted in §2.5) |
| #914 Issue body (`amaybaum`, 2026-12-03T05:03:53Z): planning-status block and obligation matrix | prerequisite edges, e.g. O-INS (quoted in §2.5) |
| #914 comment 7354364964 (`amaybaum`, 2026-12-02T18:19:17Z) | names spatial-screen and purification gates and QX-4a's status (quoted in §2.5); defines neither B6 nor QX |
| #1064 (native B6, per the #914 body's O-CTX row) | B6 gate; definition to be read and quoted by the audit if used |

### 2.4 Record per criterion

Identifier (new, audit-local: `SC-nn`), source path and line at the execution head, exact wording,
adopter (owner decision with author and time, review, or writer), date, and what it was introduced to
protect against, quoted from its source where stated; "not stated" otherwise.

GitHub records are read read-only; the designated writer supplies their text. Every owner decision
or gate definition the audit relies on is quoted verbatim, with author and time, in the audit's
record (§A.42 items 7 and 8).

### 2.5 Owner criteria quoted (§A.42 items 7 and 8)

From #1147 comment 6894144708, `amaybaum`, 2026-11-15T12:13:48Z, recording the owner's answers,
confirmed at #1169 comment 6894115930 (`amaybaum`, 2026-11-15: "Confirmed, proceed as suggested"):

> "**Q8, verbatim:** "Under *derived[μ-O]*, is a departure of `R`'s unconditional marginal from
> `ρ_R`, used in place or moved into `R` by a producer without an executed herald, native, or
> relative to `μ` and relocation?"
> - **Answer: no, it is not native.** It is *relative to `μ`* if used in place, and *relocation* if
>   moved by `φ`."

> "**Q9, verbatim:** "Is a use read conditionally on a retained, executed herald record, without
> gating by `φ`, a native ready input conditional on H-PREP, and if so, how does that stand with
> D-OB7?"
> - **Answer: no.** That case is *representable only*. A native ready input for a use needs gating
>   by `φ`.
> - D-OB7 (#866 c.6649267203) stands: conditioning "does not establish a physical mechanism that
>   selects the probability law or generates a laboratory preparation"."

D-OB7 is quoted as that comment cites it; #866 comment 6649267203 itself is read by the audit and
its text quoted in the result.

From the #914 Issue body, `amaybaum`, 2026-12-03T05:03:53Z, planning-status block:

> "| O-INS: Native preparation and measurement instrument | High | O-RDY, O-SET, O-REC, O-ACC |
> blocked: O-RDY, O-SET, O-REC, O-ACC | not authorized | …" (status-source cell omitted)

From #914 comment 7354364964, `amaybaum`, 2026-12-02T18:19:17Z:

> "Physical measurement sourcing remains **NOT PASSED**. Native preparation continues when a
> concrete producer is available, with #1147 and #866 retained. Spatial-screen and purification
> gates, QX-4a's blocked status, #1723's open deferral, and the planning scope of exchange and Bell
> remain in force."

The plan does not use the B6 or QX gates as criteria. The supplied records do not define them; the
#914 body places native B6 on #1064. If the inventory enters either gate, its definition is read
from its home and quoted verbatim with author and time in the result.

***

## 3. Claim-to-requirement map (Q2)

1. **Claims.** Enumerate the OI–QM reconstruction claims from Main's status ledger (line 742 ff.)
   and §§3.2–3.4, `verification/programmes/oi-qm/PROGRAMME.md`, the #914 L-edges, and every claim
   that an inventoried criterion is cited as gating. **The unit is the individual claim**, one
   separate conclusion: a theorem with several conclusions gets one row per conclusion, and no
   theorem or research direction is classified as a whole.
   Each row records two axis values (§1): *representation* or *operational derivation* (what
   embedded observers obtain through the dynamics); and, for preparation and apparatus content,
   *operational preparation* or *historical formation*.
2. **Trace.** For each claim, read its derivation (Main, companion paper, Lean module or record) and
   identify each step that uses a property of a preparation, control, readout, memory or apparatus.
   Record the lowest level of §1 that the step uses, with the line. A label ("sourced",
   "native") is not evidence of the level used; the derivation step is.
3. **Compare.** Set the traced level beside the owner's hypothesis table, row by row:

| Owner row | Owner's minimum requirement |
| --- | --- |
| Embedded observers can exist | R-f |
| Physical measurements are possible | R-f |
| Preparation and readout operations are physically accessible | R-o |
| Quantum statistics emerge | derivation of the operational probability law (operational-derivation axis; a representation result is mapped separately) |
| Experimental configurations form from specified precursors | F |
| Quantum behaviour is generic | T under a justified law |
| Quantum behaviour is unavoidable | N under stated conditions |

   A corpus claim whose derivation uses more than its row, or less, is a finding. A corpus claim
   that fits no row is a finding. A row with no corpus claim is reported as such.

***

## 4. Decision rule (preregistered; fixed before the census starts)

For each inventoried criterion \(c\), with \(D(c)\) the set of claims that cite or depend on it.

**Symmetric neutrality.** There is no presumption that realizability suffices, and no stronger
requirement is retained merely because it was previously adopted. D4 detects the first error and D2
with D3 the second. Adoption history (who adopted \(c\), when, or how often it was applied) is
recorded in the inventory but is never itself a justification under D1.

- **D1 Justified at level X** iff some claim in \(D(c)\) has a traced derivation step that uses
  level X.
- **D2 Stronger than needed** iff \(c\) is stated at a level above R-f/R-o and no claim in
  \(D(c)\) uses more than R-f or R-o.
- **D3 Genuine requirement retained.** Before D2 is proposed, each of these tests is applied; if any
  fires, the requirement it detects is kept at the level the claim uses:
  - G1: without \(c\), a derivation in \(D(c)\) would assume an operation not shown to be realizable;
  - G2: without \(c\), a derivation would assume a fidelity, or a stability over a time window, not
    shown;
  - G3: without \(c\), a supplied configuration could encode the target (IR fails);
  - G4: without \(c\), a resource that a derivation consumes (blank states, stock, clock reference)
    would go unaccounted.

  The G-tests concern the capabilities and resources an operation uses, given the apparatus as an
  existing configuration. A requirement on how the observer or apparatus was formed fires a G-test
  only if a claim's derivation step uses that formation (then D1 at F or T applies).

  A criterion that is stronger than needed but guards a requirement detected by G1–G4 yields a
  **restatement proposal**: the guarded requirement at the level used, the excess identified.
- **D4 Weaker than needed** iff a claim in \(D(c)\) uses a level above what \(c\) requires.
- **D5 Undetermined** iff a dependent derivation cannot be traced at the execution head; the gap is
  named.
- **D6 Failure.** A proposed relaxation not justified claim by claim (each claim in \(D(c)\) named,
  with its derivation step) is recorded as a failure, not a pass.
- **D7 Proposals only.** Outputs are proposals; no criterion or status changes in the audit.

The rule reads derivation steps, not outcomes, and is not revised after the census starts. A
change to it is a scope change and stops the audit (§7).

***

## 5. Controls against redefining success

Applied through D1–D6 and the §3 map, after the map and before any criterion verdict. A failed
control voids every verdict of the audit.

| Id | Criterion | Claim it is tested against | Required result | Fails if |
| --- | --- | --- | --- | --- |
| K+ | Record persistence: a record read at \(t_2\) equals the record written at \(t_1\), for the stated window. | Main's history-memory characterization (Main line 652, "preparation, memory and readout"), whose derivation reads multi-time records. | D1 at R-o; G2 fires; criterion kept. | D2 is reached, or G2 does not fire. |
| K− | Synthetic: the apparatus must be produced with stated probability under the counting measure (a historical-formation requirement at T). | All claims of the §3 map on the operational-preparation axis. | D2: no such claim uses the apparatus's origin probability; G1–G4 do not fire on the origin requirement. | D1 at T is reached for any such claim, or a G-test fires on the origin requirement. |

The two controls must receive different verdicts from the same rule (discriminability). K− is not
an inventoried criterion and is never proposed for adoption. K+'s target claim and the derivation
line at which a record written at \(t_1\) is read at \(t_2\) are fixed in the result before the
census starts; if that line cannot be located for the Main line 652 characterization, another
claim with such a line is fixed then, and the substitution is reported.

***

## 6. Owner checklist

- **Test sensitivity.** D3's G1–G4 detect genuine requirements; K+ checks that G2 fires where a
  derivation uses persistence. D4 makes the audit able to find criteria too weak, not only too
  strong.
- **Discriminability.** K+ and K− must separate; every class D1–D5 is reachable (D1 and D2 by the
  controls, D4 by any claim whose derivation uses F or T, D5 by an untraceable derivation).
- **Non-predetermination.** The rule is fixed before the census; verdicts follow the traced
  derivation step; the owner's table is compared, not assumed.
- **Satisfiability of validity conditions.** Both controls have known answers by construction and
  can fail; the completeness check terminates because the defining-site set is finite at a fixed
  commit.
- **Outcomes readable before inventory (disclosed).**
  1. The native-sourcing plan reports that no claim it read requires N (§5.5 of
     `02-NATIVE-SOURCING-PLAN.md` at `4cd01c5c`); an N row with no corpus claim is likely.
  2. Main's equivalence is a representability theorem for a supplied law (Main line 660), and the
     selection of the operational law is open. On the representation axis the corpus has proved
     claims; on the operational-derivation axis the "quantum statistics emerge" row will likely be
     reported as a claim the corpus does not make at derivation level, or a requirement not met.
  3. O-RDY under the Q8/Q9 answers (§2.5) classes measure-carried readiness as relative to μ or
     relocation and an ungated conditional use as representable only; a native ready input needs
     gating by φ. That places the native criterion at F; whether any reconstruction claim uses F
     is the open part.
  4. The native-readiness round's result (`RESULT.md` at `4cd01c5c`) is R-o under IR for one
     supplied seed and quiet region; if the audit finds R-o sufficient for the claims gated by L6,
     L6 would be proposed as not a prerequisite for them.
  5. K−'s verdict is known by construction.

***

## 7. Scope, proportionality and stops

- **Paper-only.** No computation unless a specific unresolved question genuinely requires it. The
  census is a `git grep` at a fixed commit, its commands and counts recorded. No such question is
  known at drafting, so no check is named; adding one is a scope change.
- No new premise, no manuscript or `AGENTS.md` change, no Lean or registry change, no merge.
  GitHub records are read read-only; owner decisions and gate definitions used are quoted verbatim
  with author and time (§2.4, §2.5; §A.42 items 7 and 8).
- Established evidence is reused as it stands; no earlier verdict is recomputed.
- **Stops:** a change to the decision rule or scope; a failed control (verdict void); a provenance
  anomaly (§A.26); a criterion whose classification would need a computation.
- **Accountable Issue:** #914 (authority block).
- **Deliverable:** `RESULT.md` in this directory: the inventory table (§2.4), the census counts and
  completeness-check outcome, the §3 map with the row-by-row comparison, the per-criterion verdict
  under D1–D7 with restatement proposals, the control outcomes, and §8's implications as proposals.
  One independent non-author result review.

### Invariant→checkpoint table (§A.41)

| Invariant | Checkpoint |
| --- | --- |
| Rule fixed before census | RESULT quotes this file's SHA-256 at acceptance and the census commit; the rule text is unchanged |
| Inventory complete | §2.2 orphan count zero; Family-only lists reported |
| Verdicts from derivations | each D1/D2/D4 verdict cites a claim and derivation line |
| Controls green | K+ and K− rows reported with the required results |
| No status or criterion change | the result's diff touches only this directory |
| Off-`main` content traced | §9 table re-checked at landing |

***

## 8. Consequences, as proposals

Stating these decides nothing.

| Audit outcome for the criteria gating L6 / O-RDY | Native-sourcing plan (PR #1735; accepted; possible overall verdicts OBSTRUCTED or INCONCLUSIVE) | Record stability (PR #1736) | "Physical measurement sourcing NOT PASSED" |
| --- | --- | --- | --- |
| D2 for all dependent claims (R-o suffices), guards retained | Its L6 question becomes a physical-origin question, not a prerequisite of the gated claims; execution remains available as origin research | Record stability is kept where claims use persistence (as K+); a native-origin requirement on the record medium would be proposed as not needed | Proposal to restate the gate at R-o with IR and G1–G4 requirements; a construction meeting them would then be scored against the restated gate |
| D1 at F or T for some claim | L6 is a prerequisite of that claim; the plan's OBSTRUCTED or INCONCLUSIVE outcome bears on it directly | Record stability at the level that claim uses | Status unchanged; the gate is confirmed for the claims named |
| D4 for some criterion | The criterion is proposed for strengthening before further scoring | As traced | Status unchanged; a stronger gate is proposed |
| D5 for the gating criteria | No change proposed | No change proposed | Status unchanged; gaps named |

***

## 9. Off-`main` references (§A.42 item 8)

| Reference | Claim it attaches to | Class |
| --- | --- | --- |
| #914 comment 7368335270 | Authority | provenance; quoted verbatim above |
| #914 comment 7367335921 | priority; writer designation | provenance |
| #914 comment 7367614223 | IR attribution | provenance; IR's wording is classified from the branch (row below) |
| #914 comment 7354364964 | NOT PASSED status; spatial-screen and purification gates; QX-4a status | quoted verbatim in §2.5: support on `main` when this plan lands |
| #914 Issue body (2026-12-03T05:03:53Z) | O-INS prerequisite edges | quoted in §2.5: support on `main` when this plan lands; other rows the audit uses are quoted in the result |
| #1147 comment 6894144708 | O-RDY criterion (Q8/Q9 answers) | quoted verbatim in §2.5: support on `main` when this plan lands |
| #1169 comment 6894115930 | owner confirmation of the Q8/Q9 answers | quoted in §2.5 as recorded in #1147 comment 6894144708: support on `main` when this plan lands |
| #866 comment 6649267203 (D-OB7) | conditioning not a mechanism | quoted in §2.5 as cited in #1147 comment 6894144708; the original's text is quoted in the result |
| O-RDY plan r5 (in #1147 comment 6894144708) | N-0 to N-8, origin rule, labels | inventory source; criteria the audit classifies are quoted in the result |
| #1064 (B6) | none in this plan | provenance; quoted in the result if the inventory uses it |
| Branch `research/native-readiness-producer-914-20261202` at `4cd01c5c` | G, S, R, P, Rd, IR, L6 wording | support off `main`; the result quotes the wording it classifies, or the branch lands first |
| Branch `research/probability-selection-914-20261202` at `0a3cb835` | none | provenance; context only |
| PRs #1735, #1736 | §8 | provenance |
| Owner message (`amaybaum`, coordinating session, 2026-12-03, about 05:13Z) | accountable Issue; three clarifications; neutrality | quoted verbatim in the authority block: support on `main` when this plan lands; recorded at #914 comment 7368510135 |
