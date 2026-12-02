# Physical probability selection: repeated reversible capture without a supplied detector law

**Standing.** A paper-only plan. It does not execute anything. Lane "physical probability selection" of
#914 decision 5, highest priority (owner `amaybaum`, #914 comment 7359862656, 2026-12-02T21:50:42Z,
quoted: "Prioritize native preparation and physical probability selection. Retain independent plan
acceptance, existing execution gates and separate premise-adoption and merge approvals. [...] Physical
measurement sourcing remains NOT PASSED."). Accountable Issue: #1059 (BORN-SEL, Foundational). Writer: the
Claude coordinating session (#914 comment 7359183884). Drafting snapshot `D`: `main` at
`0907679d79ab0dea95e8c17fb87e4632b206ce94`. All links below are pinned to `D` unless they name another
commit. The plan needs one independent non-author acceptance (§6), and then separate owner approval before
execution. It adopts no premise and changes no manuscript or posit-ledger entry (§A.50 items 2 and 6).
Physical measurement sourcing is **NOT PASSED**.

**Goal link (§A.47).** #1059 and the #914 lane named above. The unit decides one thing for one
construction: when the existing exclusive one-token capture detector runs over repeated trials with its
hidden dose stores carried over instead of freshly supplied, does the dynamics select an event law without a
supplied hidden-state law? If it does, does that law depend on the preparation as the Born weights of the
corresponding quantum preparation do? Does the same mechanism also give the complete successive record law
over repeated and successive records? Stable frequencies alone do not answer these questions.
The unit also reports the first link of the chain that is unsupported. It names no expected outcome.

[B]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94

## 1. Reconciliation of existing work (read-only, at `D`)

### 1.1 Established, with its scope

| Item | Content and scope | Layer |
| --- | --- | --- |
| Born-form representation | Every finite-horizon law has an exact fixed-basis unitary representation with Born readout. The quadratic exponent is a frontier item, not selected. Representing a law is not deriving it. [Main §3.1, l.228]([B]/papers/Main.md#L228) · [Main §3.4, l.290]([B]/papers/Main.md#L290) | kernel + paper |
| Measure selection is a posit | On a finite representative the counting measure is selected by maximal entropy. This is a selection principle, not uniqueness from invariance (Lemma 3; posit (iv)). The mixing hypothesis (v) is "the same open dynamical question as the typicality selection in (iv)". [Main l.56]([B]/papers/Main.md#L56) · [posit ledger, l.740]([B]/papers/Main.md#L740) | paper |
| Invariance does not select | `invariance_does_not_select`, `orbit_invariant_unique`, `counting_maximal_entropy` (finite permutation, supplied law) and `ensembleDetermined_of_transitive` (one cycle). [CanonicalMeasure.lean]([B]/verification/lean-mathlib/OIBridge/CanonicalMeasure.lean#L178-L250) · [StochasticInterface.lean]([B]/verification/lean-mathlib/OIBridge/StochasticInterface.lean#L38) | kernel |
| No strict relaxation on a finite reversible carrier | A finite reversible realization has no relaxation in the strict sense. Only dephasing or coarse-grained agreement occurs, under ETH. [Main l.459]([B]/papers/Main.md#L459) | paper |
| BSM-1 | On every non-transitive setting the dynamics constrains the admissible laws to the invariant ones without selecting one. Conditioning on window events does not remove the dependence. Every listed selector is a posit (H-P). Supplied i.i.d. flip noise selects product Haar (K-LL), which is a selection by supplied noise. [REPORT §0–§1]([B]/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md#L30-L95) | paper, reviewed |
| BORN-SEL part (b) | The nonlinear rules are DEEP-DEPENDENT for the one-tick Q5 readout under H-DEEP. No distinguishing cell selects a law. [BS-PAPER-RESULT Q5, Q6]([B]/verification/programmes/oi-qm/born/bs-nl-1059-20261201/BS-PAPER-RESULT.md#L111-L148) | paper, reviewed |
| Two-path fixture | The real spring network gives port energy fractions \((1\pm\cos\phi)/2\) with both apertures open and the marker disengaged. A single open aperture gives \((1/4,1/4)\) with \(1/2\) in its reject mode. The delay \(\phi\) is supplied and calibrated. [1-INTERFERENCE-RESULT]([B]/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md#L34-L55) | paper, reviewed |
| Shared-excitation capture (#1731) | Reciprocal one-token gates with funded latches give exclusive persistent writes on the ready sector. With energy-blind arming, the same preparation and detector law give the same event projection at the balanced and 3:1 splits. [2-SHARED-EXCITATION-RESULT]([B]/verification/programmes/oi-qm/reconstruction/access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md#L3) | paper, reviewed |
| Energy-sensitive capture (#1732) | A dose counter in \(\mathbb Z/32\) with threshold 8 orders the contacts. Neither of the two fresh counter stocks gives both target splits. The tied train alternates, even under the invariant fair priority marginal. "Reversible microscopic evolution preserves distance between initial ensembles"; neither recurrence nor the priority flip relaxes to a unique ready law. Renewal of ready stock needs a sourced path. [2-ENERGY-SENSITIVE-CAPTURE-RESULT]([B]/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md#L48-L63) · [plan rule]([B]/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/02-ENERGY-SENSITIVE-CAPTURE.md#L9-L23) | paper, reviewed |
| Physical-law selection (#1711) | STOPPED at the native preload source for the \(R_{2^{16}}\) pressure-release candidate. No selected law and no negative comparison. [RESULT]([B]/verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md#L3) | paper |

### 1.2 Excluded, for which construction

- **Fresh-stock capture** (#1732): the two stipulated counter stocks \((0,0)\) and \((0,4)\) fail the target
  pair at both splits. A tied ready train gives an alternating record law. Its distance in total variation
  from the independent balanced law is \(1-2^{1-N}\).
- **Energy-blind shared token** (#1731): it cannot supply two different split laws from one detector law.
- **Linear rule and the listed nonlinear rules** (BSM-1, part (b)): the dynamics alone selects no law, and
  conditioning does not supply one.
- **Strict relaxation of the fine-grained law** on any finite reversible carrier (Main l.459; #1732).

### 1.3 Open, and not duplicated here

- **Native sources.** Preparation, incident delivery and the energy-to-dose transducer are open. #1711
  stops at the preload source, #1732 at the matched incident precursor and transducer. The native
  preparation lane owns these sources.
- **Asymptotic randomization of the linear rule.** Whether the native linear rule at T is diffusive, so
  that Cesàro limits from product laws are Haar, is planned in P8 (open PR #1675, not on `main`). This
  bears on (a) and (b) for the lattice. It has no preparation dependence, so it does not bear on (c).
- **Noise selector.** The physical meaning of the P4 noise selector is BSM-2 (#1677, accepted INCONCLUSIVE
  at `0ff052004e12f1bad4a488d3376da492124bf381`, off `main`, cited as provenance only). Its noise is a
  supplied law.
- **Detection–erasure unification** (#1733) and **H-Bell** (#1734) use supplied preparation laws and
  booked attempts. Neither carries hidden dose stores over repeated trials.
- **Book §18.2.** It reads Born weights as the stationary statistics of a read-write cycle for an
  equilibrated hidden prior. That stationary-distribution step is a structural commitment, not a theorem.
  [ch18 l.34]([B]/book/ch18-beyond.md#L34)

No open pull request or record on `main` studies the long-run event law of the capture detector with its
dose stores carried over. The searches covered `born/`, `reconstruction/` and the open PR list at `D`, for
"Born", "measure selection", "equilibrium", "typicality", "BORN-SEL", "supplied", "capture", "renewal" and
"race".

## 2. Choice of investigation

**Criterion, fixed before the choice.** Choose the candidate that best meets all of the following, taken in
order:

1. It bears on criterion (c), the preparation dependence of the probabilities, not only on the existence
   of stable frequencies.
2. It uses existing dynamics and records. Any new ingredient is a named conditional hypothesis.
3. A decisive negative can be reached on paper or by exact finite computation.
4. It does not duplicate open work.
5. Its outcome locates a first unsupported link.

| Candidate | 1 | 2 | 3 | 4 | 5 |
| --- | --- | --- | --- | --- | --- |
| Repeated capture with carried-over dose stores (chosen) | yes | yes (Arm A); one named hypothesis (Arm B) | yes | yes | yes |
| Native preload for the \(R_{2^{16}}\) Q5 event | yes | yes | blocked at the source (#1711) | owned by the native preparation lane | already located |
| Asymptotic randomization of the lattice rule (P8) | no | yes | open | duplicates #1675 | partly |
| Noise selector P4 | no | supplied noise | done (BSM-2) | duplicates #1677 | yes |
| Canonical law of a quadratic detector reservoir | yes | needs a new reservoir model | yes | yes | yes |

The chosen candidate removes one supplied ingredient of #1732, the fresh counter stock for each slot. It
then asks whether repetition alone fixes the event law. The quadratic-reservoir candidate is the natural
successor if this unit ends NOT-SELECTED, and it is not planned here.

## 3. Question and construction

### 3.1 Question

At each setting \(s\) of a preregistered family, consider the existing two-port capture detector run over
repeated slots under one reversible slot map, with no supplied law on its hidden fields:

- (a) does the dynamics select an event law?
- (b) is that law independent of the initial hidden state, and so of every initial hidden law?
- (c) does it equal the Born weights of the corresponding single-quantum preparation, with one
  setting-independent efficiency?
- (d) is it consistent with the observer's coarse-graining, including independence of the setting
  history?
- (e) does the same mechanism also give the complete successive record law: repeated reads and successive
  trials, as joint and conditional laws?

### 3.2 Construction (fixed)

- **Source and splitter.** The #1729 two-path fixture, as reviewed, gives held port energies \(E_i(s)\) per
  incident (§1.1). The incident energy \(E_*\), the clock, the pulse schedule and the delay \(\phi\) are
  supplied as in that record.
- **Detector.** The #1732 detector, unchanged except as stated below:
  - two counters \(x_i\in\mathbb Z/32\);
  - doses \(e_i=E_i/E_{\rm gate}\) with \(E_{\rm gate}=E_*/8\), added once in each of four exposure ticks;
  - the first-crossing predicate \(\operatorname{rep}_{32}(x_i-e_i)<8\le\operatorname{rep}_{32}(x_i)\),
    evaluated after each addition;
  - contact offers at \(3T/4\) to port \(q\) and at \(7T/8\) to port \(1-q\);
  - the reciprocal one-token gate with funded latch, two funded reads, and no retry;
  - \(q\) flips at each slot boundary.

  The predicate is used exactly as #1732 defines it on canonical representatives, wrapped values included.
  If the CK-0 audit finds that #1732's text does not determine a case, that cell stops INCONCLUSIVE. No
  rule is chosen to fill it.
- **Carry-over (Arm A).** Counters and \(q\) are not reset between slots. The state at the end of slot
  \(j\) is the state at the start of slot \(j+1\). This removes #1732's supplied fresh stocks and adds
  nothing to the counter dynamics. The counters receive no feedback from captures.
- **Arm B: capture back-action, named conditional hypothesis H-BACK.** The reciprocal gate that moves the
  token from the source into store \(i\) also subtracts the trigger dose 8 from \(x_i\). The reverse
  exchange adds 8. The motivation, stated before any result, is that the dose counter books absorbed energy
  and a capture consumes the trigger dose. This is the smallest finite instance of Book §18.2's write into
  the hidden sector. H-BACK is not adopted. CK-1 checks that it preserves bijectivity and the slot-1
  results.
- **Renewal, named conditional hypothesis H-RENEW (both arms).** Each slot receives a fresh source token,
  empty stores and funded latch and read pairs, by reversible exchange with a supplied stock. Earlier
  records move to a retained archive. H-RENEW supplies resources, not a law on \(x_i\) or \(q\). It is the
  renewal obligation that #1732 left open, and it is carried into every conclusion.
- **Dose calibration H-DOSE.** This is the #1732 calibration (counter dose proportional to port energy),
  carried as a conditional input. Through it the quadratic exponent enters as the fixture's energy. This
  unit does not derive the exponent. Control C-EXP checks that the comparison in (c) is sensitive to it.
- **Sector.** Ready and delivered: \(u_i=1\), all read deliveries succeed. The \(\{0,1,\bot\}\) ledger of
  #1732 is kept in the formulas. Departures from the sector are not scored.
- **Observer interface.** As in #1732. The settings, slot identities and the \(W_i,R_i\) records are
  accessible. The counters and \(q\) are hidden. Disclosing either changes the interface (#1732 plan l.23).

### 3.3 Settings and Born targets, fixed now

The targets come from the quantum description of a single quantum in the same balanced Mach–Zehnder
arrangement, computed with that arrangement's linear amplitude map: \(P_0=|1+e^{-i\phi}|^2/4\), with the
single-aperture case giving \(1/2\) amplitude-squared to the reject mode. No quantity of the mechanism
enters them. The doses are \(e=8E/E_*\). They are integers on this family.

| Setting | \(\phi\) or aperture | Doses \((e_0,e_1)\) | Born target \((P_0,P_1,P_{\rm loss})\) | Role |
| --- | --- | --- | --- | --- |
| S1 | \(\pi/2\) | (4,4) | (1/2, 1/2, 0) | #1732 setting |
| S2 | \(\pi/3\) | (6,2) | (3/4, 1/4, 0) | #1732 setting |
| S3 | \(\arccos(1/4)\) | (5,3) | (5/8, 3/8, 0) | hold-out |
| S4 | \(\arccos(3/4)\) | (7,1) | (7/8, 1/8, 0) | hold-out |
| S5 | \(2\pi/3\) | (2,6) | (1/4, 3/4, 0) | mirror |
| S6 | \(0\) | (8,0) | (1, 0, 0) | deterministic control |
| S7 | left aperture only | (2,2), reject 4 | (1/4, 1/4, 1/2) | loss hold-out |

The equality of these targets with the fixture's energy fractions is the classical–quantum correspondence
of linear wave optics. It is evidence of nothing here. The question is whether the event law follows the
dose.

**Mixed schedules for (d2):** constant S1; constant S2; and S1, S2 alternating by slot.

**Continuum hold-out, used only in node N4:** \(\phi_H=1\) rad.

## 4. Criteria and decision rule (preregistered; no expected values)

Let \(M_s\) be the slot map on the hidden state \(h=(x_0,x_1,q)\) at the slot boundary, under setting
\(s\) and H-RENEW. Let \(o_j(h)\in\{0,1,\varnothing\}\) be the slot-\(j\) outcome (capture at port 0, at
port 1, or none). \(M_s\) is a permutation of a finite set (C-PERM), so every orbit is periodic, and the
slot frequency vector \(f_s(h)\) along the orbit of \(h\) exists.

- **(a) Existence without supply.** For every \(h\), the Cesàro law of outcomes along its orbit exists.
  This holds automatically on a finite carrier. What (a) adds is that no law on \(h\) is supplied: every
  cell quantifies over all \(h\in\mathbb Z_{32}^2\times\mathbb Z_2\). A cell that uses a law on \(h\)
  belongs to N5 and cannot count for (a).
- **(b) Robustness.** \(f_s(h)\) is the same for every \(h\). Equivalently, every invariant law of
  \(M_s\), and every initial law in the Cesàro sense, gives one outcome law (R1). (b) fails at \(s\) if two
  orbits give different \(f_s\). Fine-grained convergence is never claimed (C-FINE).
- **(c) Born preparation dependence.**
  - (c1), frequency level: there is one \(\eta\in(0,1]\), the same for S1–S7 within the arm, such that the
    per-incident outcome law at every setting equals \((\eta P_0,\eta P_1,1-\eta(P_0+P_1))\), exactly.
  - Efficiencies that differ by setting, and conditioning on capture, are reported but do not satisfy
    (c1).
- **(d) Coarse-graining consistency.**
  - (d1): the outcome law at each setting is a function of the accessible fields alone. At a matched
    accessible record, report whether a hidden counter or priority value changes the next write (the
    C1 test of #1732). A dependence on hidden fields is allowed only if it averages out under (b), and
    the result says which.
  - (d2): under the mixed schedule, the per-setting frequencies equal those at constant setting, so the
    setting history leaves no trace in the event law.
- **(e) Complete successive record law, decided separately from (c).** The same mechanism, with no added
  ingredient, must also give the joint and conditional laws over sequences of records.
  - (e1), repeated read: within a slot, the joint law of the two reads \((W_i,R_i)\) of the same latch
    is the repeatable-measurement law. The second read equals the first on every captured slot.
  - (e2), successive independent preparations: for every orbit, the orbit-stationary joint law of
    \((o_{j+1},\dots,o_{j+n})\) at constant setting equals the \(n\)-fold product of the (c1) law, for
    \(n\le3\) (fixed now as the declared observer record capacity). Equivalently, every conditional law
    of \(o_{j+1}\) given the last one or two outcomes equals the (c1) law. The same holds per setting
    along the mixed schedule, with the product taken over the scheduled settings.
  - Reported, not scored: the smallest record depth \(J\), if any, at which \(o_{j+1}\) is a function of
    the full record \(R_J\) for every \(h\) (record predictability).

  Stable frequencies with the Born marginals satisfy (c1) and can still fail (e). Control C-SEQ checks
  that (e) can fail independently of (c1).

**First-match label, per arm.** Arms are labelled separately and never combined.

1. **VOID**: a control in §5 fails or is vacuous.
2. **NOT-SELECTED**: (b) is decided false at some setting. N5 then runs and reports a separate
   supplied-law sublabel.
3. **SELECTED-NON-BORN**: (b) is decided true at every setting, and (c1) is decided false.
4. **BORN-FREQUENCY-ONLY**: (a), (b) and (c1) hold at every setting, and (d) or (e) is decided false.
   The result states which sub-criterion fails: (d1), (d2), (e1) or (e2).
5. **SELECTED-BORN (conditional)**: (a)–(e) all hold, and node N4 does not contradict it. This is at most
   class C, conditional on H-RENEW, H-DOSE, the supplied fixture and, for Arm B, H-BACK.
6. **INCONCLUSIVE**: otherwise.

Decided cell-level negatives are reported under every label. The verdict text is generated from the cell
table by this rule.

**N5 sublabels (supplied law, never selection).** Under H-MIX, each slot starts from a fresh draw of
\(h\) from the counting law on \(\mathbb Z_{32}^2\times\mathbb Z_2\) (posit (iv) applied to the detector
register; the refresh is supplied).

- SUPPLIED-BORN: (c1), (d) and (e) hold.
- SUPPLIED-NON-BORN: otherwise.

These sublabels tell whether the maximal-entropy posit, applied to this detector, would supply Born
weights. They do not bear on (a) or (b).

**Skepticism (§A.31).** Node N4 runs only after a favourable finite label, 4 or 5. Doses are real,
\(x_i\in\mathbb R/32\mathbb Z\), and \(\phi_H\) is the hold-out. N4 uses unique ergodicity and
rotation-coding results where their hypotheses hold (R5). A finite-model label that N4 contradicts is
replaced by N4's label, and both are reported.

## 5. Reused results and controls

### 5.1 Reused results, hypotheses checked at CK-1

| ID | Result | Hypotheses and how they are met |
| --- | --- | --- |
| R1 | `invariance_does_not_select`, `orbit_invariant_unique`, `ensembleDetermined_of_transitive` [K] | A finite permutation: \(M_s\) under C-PERM. Invariant laws are mixtures of cycle-uniform laws. |
| R2 | #1732 contact-order formula, slot-1 table, exclusivity and hold | One token and empty stores per slot (restored by H-RENEW). The no-wrap clause holds only in slot 1, so after slot 1 only the gate, exclusivity and permutation parts are reused, and the timing is re-derived. |
| R3 | #1731 energy-blind projection | Arming by threshold alone. Used only as control C-REP. |
| R4 | Fixture energies | Both apertures open and marker disengaged, or the single-aperture row. The delay is supplied. |
| R5 | [O] Weyl equidistribution; Oxtoby's unique-ergodicity theorem; Kronecker's theorem on orbit closures of torus rotations; coding of a rotation by an interval (Sturmian words, Morse–Hedlund) | A continuous map on a compact metric space. Rotation vectors are checked for rational dependence. For indicator observables the boundary must be Haar-null. N4 only. Each statement is read at its source before use (Step 4). |
| R6 | [O] Semiclassical photodetection (Lamb–Scully); single-photon anticorrelation (Grangier–Roger–Aspect); threshold-detection models of classical random fields (Khrennikov); the subquantum H-theorem (Valentini) | Comparison literature only, read before closure (Step 4). None is imported as a premise. Each mechanism's supplied ingredients are recorded against this construction's. |
| R7 | BSM-1 K-LL | A template for CC-NOISE only. |

### 5.2 Controls, each able to fail

| ID | Control | Fails if |
| --- | --- | --- |
| C-REP | Re-derive #1732's four-row slot-1 winner table and the tied-train alternation from the stated rule. Re-derive #1731's equal projection for energy-blind gates. | Any row or statement differs from the record. |
| C-PERM | \(M_s\) is a bijection under H-RENEW for Arm A, and under H-RENEW and H-BACK for Arm B. Consumed renewal stock is booked. | It is not injective, or the stock is unbooked. |
| C-PRES | Arm B leaves the slot-1 outcome of every \(h\) as in Arm A, since the back-action acts after capture. | Some slot-1 outcome changes. |
| C-INV | Before any (b) cell, list the invariants of \(M_s\) found (for example, combinations of counters preserved by the slot increments). Each (b) cell states how it treats them. | A (b) cell ignores a listed invariant. |
| C-FINE | Total-variation distance between two initial laws is preserved by \(M_s\). No cell claims fine-grained convergence. | A cell claims it. |
| C-DET | S6 must give \(P_1=0\). Its efficiency enters the common \(\eta\). | A port-1 capture occurs at S6. |
| CC-SUP | Countercontrol. Construct a supplied law on \(h\) that reproduces the S1–S7 targets: tailored per setting, and setting-independent if one exists. The rule must label it SUPPLIED-BORN in N5, never SELECTED-BORN. | The generator labels a supplied law as selected, or (a) cannot tell it from a selected one. |
| CC-NOISE | Countercontrol. An i.i.d. refresh of \(q\) or \(x_i\) (K-LL template) is labelled supplied. | It counts toward (a). |
| C-EXP | Under CC-SUP's setting-independent law if one exists, otherwise under N5's counting law, recompute S2 and S4 with amplitude-proportional doses in the N4 continuum form. The (c1) comparison must separate the two dose maps. | The comparison cannot separate them, so (c1) is vacuous. |
| C-SEQ | Apply the (e2) comparison to two known sequences. First, #1732's tied-train alternating mixture, which has fair one-slot marginals at S1. Second, any orbit found with the (c1) marginals. The first must fail (e2), with the recorded distance \(1-2^{1-N}\) on its winner projection. Applied to the independent product law itself, (e2) must pass. | The alternating mixture passes (e2), or the product law fails it. In either case (e) does not separate the record law from the marginals and is vacuous. |
| C-TGT | The §3.3 target table is committed at CK-0 before any mechanism cell. | Any target is computed after, or from, a mechanism quantity. |

## 6. Procedure, checkpoints, outcome reporting and review

### 6.1 Nodes, depth-first

- **N0 (CK-0).** Commit the §3.3 targets and settings unchanged, quote #1732's rule text, and audit its
  determinacy on wrapped values.
- **N1 (CK-1).** Run the controls C-REP, C-PERM, C-PRES, C-INV, C-FINE, C-SEQ and C-TGT.
- **N2 (CK-2).** Arm A cells (a)–(e) at S1–S7 and the mixed schedules.
- **N3 (CK-3).** Arm B, the same cells.
- **N4.** Skepticism node: continuum and \(\phi_H\). Only after label 4 or 5.
- **N5 (CK-4).** Supplied-law branch with CC-SUP, CC-NOISE and C-EXP. Only after label 2 or 4.
- **RESULT.** The verdict is generated by §4.

Verification is hand-checkable modular arithmetic, with one optional deterministic integer enumeration at
most \(2\times7\times2048\) states. If used, the enumeration is listed in the execution request for its own
approval, run locally (§A.40), and committed with its command and expected output (§A.42 item 1).

**Productivity test, fixed now (§A.31).** The unit is a gem if it yields a fact stronger than "the
dynamics is a permutation": for example, an identified invariant that blocks selection, or an exact
frequency or record-level law at the hold-outs. Otherwise it is recorded as coherence only.

### 6.2 Invariant → checkpoint (§A.41)

| Invariant asserted | Checkpoint |
| --- | --- |
| No law on \(h\) in N2–N4 cells | CK-2 and CK-3 audit: every cell quantifies over all \(h\). The reviewer checks this. |
| Targets independent of the mechanism | C-TGT at CK-0 |
| Settings, hold-outs, \(w\), \(\phi_H\) and arms fixed in advance | CK-0 diff against this plan |
| Rule unchanged except carry-over, H-BACK and H-RENEW | CK-0 quotation of #1732 and C-PRES |
| Controls before verdicts | CK-1 commit precedes CK-2 |
| Supplied laws never counted as selection | CC-SUP and CC-NOISE at CK-4, and the generator check |
| (e) decided separately from (c), on the same mechanism with nothing added | C-SEQ at CK-1. Every (e) cell at CK-2 and CK-3 uses the same \(M_s\) as its (c1) cell. |
| Full per-incident accounting, with no capture as an outcome | Every cell table carries the \(\varnothing\)/loss column |
| H-RENEW, H-DOSE, H-BACK and the fixture carried into conclusions | Result header checklist |

### 6.3 First unsupported link

The result reports the first unsupported link on two chains.

**The physical chain.**

| Link | Content | Status |
| --- | --- | --- |
| L0 | Native incident preparation and delivery | Unsupported (#1732 stop). This unit is conditional from here on. |
| L1 | Energy-to-dose transducer (H-DOSE) | Conditional input |
| L2 | Renewal path (H-RENEW) | Conditional input |
| L3 | (Arm B) back-action (H-BACK) | Named conditional hypothesis |

**The tested chain**, within the conditional scope:

| Link | Content |
| --- | --- |
| L4 | (a)/(b) selection |
| L5 | (c1) Born preparation dependence |
| L6 | (d) coarse-graining consistency |
| L7 | (e) complete successive record law |

### 6.4 Transfer to other lanes (record only; no scope added)

The result records which of its statements meet the hypotheses of another lane, without testing them
there.

- **Native preparation and readiness.** C-INV's invariants and the carry-over return map bear on what a
  renewal path must reset. A ready law that repetition does not select must be sourced.
- **Detection–erasure (#1733).** (e1) and the C-SEQ comparison apply unchanged to its held latch and
  two-attempt record law.
- **H-Bell (#1734).** Any setting-history dependence found in (d2) is a hidden memory of earlier settings,
  which a measurement-independence analysis has to account for.
- **Phase and complex amplitudes.** None. The fixture's phase is supplied, and the unit treats it only
  through the energies.
- **Finite-precision equivalence.** A difference between the N4 and finite-model labels would identify
  the commensurability of integer doses as a precision effect.

### 6.5 Review and approvals

- One independent non-author review of this file at its exact SHA-256, recorded in `PLAN-REVIEWS.md`.
- Separate owner approval to execute, listing any enumeration.
- One independent result review.
- Preservation or merge, each by its own owner decision.

A favourable label confers no premise adoption. Any proposal touching posit (iv) or the posit ledger
returns to the owner under §A.50 items 2 and 6. Physical measurement sourcing remains **NOT PASSED** under
every outcome.
