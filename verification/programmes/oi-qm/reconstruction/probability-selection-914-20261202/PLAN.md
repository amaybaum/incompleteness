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
supplied hidden-state law? If it does, is the event law dose-proportional with one setting-independent
efficiency? On this family that is Born-matching, through the dose calibration H-DOSE and the fixture's
energies, which supply the preparation dependence and the exponent. Does the same mechanism also give the
successive record law to test depth 3? The unit tests dose-to-frequency transduction and selection. It
does not test the origin of the Born weights, and stable frequencies alone do not answer its question.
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
- **Noise selector.** That P4-type noise selects by a supplied law rests on BSM-1 K-LL, on `main`
  ([REPORT l.30–95]([B]/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md#L30-L95)).
  BSM-2 (#1677, accepted INCONCLUSIVE at `0ff052004e12f1bad4a488d3376da492124bf381`, off `main`) studied
  its physical meaning and is cited as provenance only.
- **Record formation.** RECFORM-1 (open PR #1662) was checked. It concerns nonequilibrium record formation
  with the A3-READ unit, not a detector's event law over repeated trials, so it does not overlap.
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
| Repeated capture with carried-over dose stores (chosen) | partly: the dose-to-frequency step and the record law; the preparation dependence itself is supplied by H-DOSE (§3.2) | yes (Arm A); one named hypothesis (Arm B) | yes | yes | yes |
| Native preload for the \(R_{2^{16}}\) Q5 event | yes | yes | blocked at the source (#1711) | owned by the native preparation lane | already located |
| Asymptotic randomization of the lattice rule (P8) | no | yes | open | duplicates #1675 | partly |
| Noise selector P4 | no | supplied noise | done (BSM-2) | duplicates #1677 | yes |
| Canonical law of a quadratic detector reservoir | yes | needs a new reservoir model | yes | yes | yes |

The chosen candidate removes one supplied ingredient of #1732, the fresh counter stock for each slot. It
then asks whether repetition alone fixes the event law. Through H-DOSE the preparation dependence and the
exponent enter as inputs, so the unit tests the transduction of dose to event frequency, selection, and
the successive record law. It does not test the origin of the Born weights. The quadratic-reservoir
candidate addresses that origin more directly. It is the natural successor if this unit ends NOT-SELECTED,
and it is not planned here.

## 3. Question and construction

### 3.1 Question

At each setting \(s\) of a preregistered family, the existing two-port capture detector runs over repeated
slots under one reversible global map, with no supplied law on its hidden fields. The questions:

- (a) does every initial hidden state reach a limit cycle, without a law on the hidden state being
  supplied?
- (b) do all limit cycles reached give one outcome law, independent of the initial hidden state and so of
  every initial hidden law?
- (c) is the event law dose-proportional with one setting-independent efficiency? On this family that is
  Born-matching through H-DOSE and the fixture's energies.
- (d) is the event law independent of the setting history?
- (e) to test depth 3, does the same mechanism give the successive record law, as joint and conditional
  laws over successive slots?

Preparation dependence and the exponent are supplied by H-DOSE and the fixture (§3.2, §3.3). The unit
tests dose-to-frequency transduction by the exclusive capture, and selection. It does not test the origin
of the Born weights.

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
  the hidden sector. H-BACK is not adopted.

  Under H-BACK the next \(h\) depends on the capture, and H-RENEW moves the capture's record into the
  archive. The induced map on \(h\) alone therefore need not be injective. The global map on \(h\), the
  archive and the stock remains injective and reversible (C-PERM). Because the archive grows each slot,
  it maps into a growing space and is not a permutation.
- **Renewal, named conditional hypothesis H-RENEW (both arms).**
  - Each slot exchanges the used token, stores, latch and read pairs reversibly for fresh ones from a
    supplied stock in a known state. The used records move to a retained archive.
  - The stock's fresh known state is a supplied low-entropy resource. It is the entropy sink that lets the
    map on \(h\) contract while the global map stays reversible. It is carried as such in every conclusion.
  - H-RENEW supplies no law on \(x_i\) or \(q\). It is the renewal obligation that #1732 left open.
- **Dose calibration H-DOSE.** This is the #1732 calibration (counter dose proportional to port energy),
  carried as a conditional input.
  - **Arm A, the arming identity.** Each counter advances \(4e_i\) per slot in \(\mathbb Z/32\), so its
    threshold crossings occur with frequency \(e_i/8\) on every orbit. On this family \(e_i/8=P_i\)
    (§3.3), so H-DOSE together with the fixture's energies carries in both the preparation dependence of
    the arming frequencies and the quadratic exponent. CK-1's C-ARM checks the identity exhaustively.
  - **Arm B.** Under H-BACK the net advance of counter \(i\) in a slot is \(4e_i-8c_i\), where \(c_i\)
    is that slot's capture. The arming identity therefore does not hold in Arm B, and C-ARM reports its
    crossing frequencies instead. \(M_s\) still depends on the setting only through the doses \(e\), so
    the preparation dependence and the exponent still enter through H-DOSE. A dose-proportional result in
    Arm B would be a dynamical output of a dose-dependent map, not the arming identity.
  - The unit derives neither the preparation dependence nor the exponent in either arm.
- **Sector.** Ready and delivered: \(u_i=1\), and all read deliveries succeed. The \(\{0,1,\bot\}\) ledger
  of #1732 is kept in the formulas. Departures from the sector are not scored.
- **Observer interface.** As in #1732. The settings, the slot identities, the \(W_i,R_i\) records and the
  archived records of earlier slots are accessible. The counters and \(q\) are hidden. The archive carries
  information about the initial \(h\), and the conditional laws in (d) and (e) are taken given it.
  Disclosing a counter or \(q\) changes the interface (#1732 plan l.23).

### 3.3 Settings and Born targets, fixed now

The targets come from the quantum description of a single quantum in the same balanced Mach–Zehnder
arrangement, computed with that arrangement's linear amplitude map: \(P_0=|1+e^{-i\phi}|^2/4\). In the
single-aperture case the reject mode receives \(1/2\) in amplitude squared. No quantity of the mechanism
enters the targets. The doses are \(e=8E/E_*\). They are integers on this family.

| Setting | \(\phi\) or aperture | Doses \((e_0,e_1)\) | Born target \((P_0,P_1,P_{\rm loss})\) | Role |
| --- | --- | --- | --- | --- |
| S1 | \(\pi/2\) | (4,4) | (1/2, 1/2, 0) | #1732 setting |
| S2 | \(\pi/3\) | (6,2) | (3/4, 1/4, 0) | #1732 setting |
| S3 | \(\arccos(1/4)\) | (5,3) | (5/8, 3/8, 0) | hold-out |
| S4 | \(\arccos(3/4)\) | (7,1) | (7/8, 1/8, 0) | hold-out |
| S5 | \(2\pi/3\) | (2,6) | (1/4, 3/4, 0) | mirror |
| S6 | \(0\) | (8,0) | (1, 0, 0) | deterministic control |
| S7 | left aperture only | (2,2), reject 4 | (1/4, 1/4, 1/2) | loss hold-out |

These targets equal the fixture's energy fractions by the classical–quantum correspondence of linear wave
optics, and through H-DOSE they equal the dose fractions \(e_i/8\). A match of the event law to them shows
dose-to-frequency transduction. It does not show that Born weights arise.

**Mixed schedules for (d2):** constant S1; constant S2; and S1, S2 alternating by slot. The alternating
schedule is enumerated through its two-slot map, which makes eight maps per arm.

**Continuum hold-out, used only in node N4:** \(\phi_H=1\) rad.

## 4. Criteria and decision rule (preregistered; no expected values)

**Maps.**

- \(G_s\) is the global slot map on \((h,A,K)\) under setting \(s\): the hidden state
  \(h=(x_0,x_1,q)\) at the slot boundary, the archive \(A\) and the renewal stock \(K\). It is injective
  and reversible (C-PERM). It maps into a space that grows with the archive, so it is not a permutation.
- Because the stock enters in a known state, the next \(h\) is a function of \(h\) and \(s\) alone. Call
  that function \(M_s\). It need not be injective.
- Its eventual image \(\Omega_s=\bigcap_n M_s^n(H)\) is the set of states on limit cycles. \(M_s\) is a
  bijection on \(\Omega_s\), the eventual-image structure of [Main l.62]([B]/papers/Main.md#L62).
- Every \(h\) reaches a limit cycle after a finite transient.

**Outcomes.** Let \(o_j(h)\in\{0,1,\varnothing\}\) be the outcome in slot \(j\): capture at port 0, at
port 1, or none. Let \(f_s(h)\) be the outcome frequency vector on the limit cycle reached from \(h\).
Transients are allowed and do not enter \(f_s\).

**Two meanings of selection, fixed now.**

- **Arm A.** If C-PERM finds \(M_s\) bijective, then \(\Omega_s=H\), and selection means the same
  frequencies on every orbit.
  - C-INV decides the invariants first. For S1–S6, \(e_0+e_1=8\), so each slot advances
    \(x_0+x_1\) by \(32\equiv0\). The sum \(x_0+x_1 \bmod 32\) is therefore invariant, giving at least 32
    invariant classes. S7's invariant is found the same way.
  - Arm A therefore restates #1732's recurrence negative in the carried-over setting. It serves as a cheap
    baseline.
- **Arm B.** Selection means one limit-cycle law reached from every \(h\): every limit cycle in
  \(\Omega_s\) gives the same \(f_s\).
  - This is consistent with Main l.459. The global map \(G_s\) stays reversible, and the distance between
    two initial ensembles is preserved on \((h,A,K)\). What contracts is the \(h\)-marginal, and the
    distance moves into the archive.
  - The supplied fresh stock of H-RENEW is the entropy sink that makes this possible. Any Arm B selection
    is conditional on it.

**Criteria.**

- **(a) Existence without supply.** Every \(h\) reaches a limit cycle. This holds automatically on a
  finite carrier. What (a) adds is that no law on \(h\) is supplied: every cell quantifies over all
  \(h\in\mathbb Z_{32}^2\times\mathbb Z_2\). A cell that uses a law on \(h\) belongs to N5 and cannot
  count for (a).
- **(b) Robustness.** \(f_s(h)\) is the same for every \(h\). Then every invariant law of \(M_s\), all of
  which are supported on \(\Omega_s\), gives one outcome law, as does every initial law in the Cesàro sense
  (R1 on \(\Omega_s\)). (b) fails at \(s\) if two limit cycles reached give different \(f_s\).
  Fine-grained convergence of laws on \((h,A,K)\) is never claimed (C-FINE).
- **(c) Dose-proportional event law (Born-matching via H-DOSE and the fixture's energies).**
  - (c1): there is one \(\eta\in(0,1]\), the same for S1–S7 within the arm, such that the per-incident
    outcome law at every setting equals \((\eta P_0,\eta P_1,1-\eta(P_0+P_1))\) exactly, with
    \(P_i=e_i/8\).
  - Efficiencies that differ by setting, and conditioning on capture, are reported but do not satisfy
    (c1).
- **(d) Coarse-graining consistency.**
  - (d1), reported check, not discriminating: at a matched accessible record (archive included), state
    whether a hidden counter or priority value changes the next write (#1732's C1 test). State whether the
    archive identifies the initial \(h\), and from what depth.
  - (d2), discriminating: under the mixed schedule, the per-setting frequencies on every limit cycle equal
    those at constant setting.
- **(e) Successive record law to test depth 3, decided separately from (c).** The same \(M_s\) with
  nothing added.
  - (e1), reported check reusing #1731/#1732's hold, not discriminating: within a slot the two reads
    \((W_i,R_i)\) of one latch agree on every captured slot.
  - (e2), discriminating, test depth \(n\le3\) (fixed now):
    - On every limit cycle, the cycle-stationary joint law of \((o_{j+1},\dots,o_{j+n})\) at constant
      setting equals the \(n\)-fold product of the (c1) law.
    - Equivalently, every conditional law of \(o_{j+1}\) given the last one or two archived outcomes
      equals the (c1) law.
    - Along the mixed schedule the same holds per setting, with the product taken over the scheduled
      settings.
  - Beyond-window structure, reported: the smallest depth \(J\), if any, at which \(o_{j+1}\) is a function
    of the archived record of the last \(J\) slots on every limit cycle.
  - On a finite carrier every limit-cycle record sequence is periodic. Whenever both ports occur, the
    complete successive record law therefore fails beyond some depth. (e2) decides only depth 3, and the
    result states that the complete law fails beyond the reported depth.

  Stable frequencies with the target marginals satisfy (c1) and can still fail (e2). C-SEQ checks that
  (e2) can fail independently of (c1).

**First-match label, per arm.** Arms are labelled separately and never combined.

1. **VOID**: a control in §5 fails or is vacuous.
2. **NOT-SELECTED**: (b) is decided false at some setting. N5 then runs and reports a separate
   supplied-law sublabel.
3. **SELECTED-NOT-PROPORTIONAL**: (b) is decided true at every setting, and (c1) is decided false.
4. **DOSE-PROPORTIONAL FREQUENCY ONLY**: (a), (b) and (c1) hold at every setting, and (d2) or (e2) is
   decided false. The result states which.
5. **DOSE-PROPORTIONAL TO DEPTH 3 (conditional; Born-matching via H-DOSE and the fixture's energies)**:
   (a), (b), (c1), (d2) and (e2) hold, and N4 under its rule does not replace the label. This is at most
   class C, conditional on H-RENEW (including its supplied low-entropy stock), H-DOSE, the supplied
   fixture and, for Arm B, H-BACK. The complete successive record law beyond depth 3 is not claimed.
6. **INCONCLUSIVE**: otherwise.

Decided cell-level negatives, and the reported checks (d1), (e1) and \(J\), appear under every label. The
verdict text is generated from the cell table by this rule.

**Result header, fixed now.** "Preparation dependence and exponent supplied by H-DOSE and the fixture; the
unit tests dose-to-frequency transduction and selection only. Physical measurement sourcing NOT PASSED."

**N5 sublabels (supplied law, never selection).** Under H-MIX, each slot starts from a fresh draw of
\(h\) from the counting law on \(\mathbb Z_{32}^2\times\mathbb Z_2\). This is posit (iv) applied to the
detector register, and the refresh is supplied.

- SUPPLIED-PROPORTIONAL: (c1), (d2) and (e2) hold.
- SUPPLIED-NOT-PROPORTIONAL: otherwise.

These sublabels say whether the maximal-entropy posit, applied to this detector, would give a
dose-proportional record law. They do not bear on (a) or (b).

**N4 rule (skepticism, §A.31).** N4 runs only after finite label 4 or 5.

- The continuum model has real doses, \(x_i\in\mathbb R/32\mathbb Z\), and \(\phi_H\) as the hold-out.
  N4 applies the same criteria and first-match rule to it, using R5 where its hypotheses hold.
- **Tie-break.** The arm's reported label is the lower-numbered of the finite and N4 labels. If N4 returns
  INCONCLUSIVE, the finite label stands, qualified "finite model only". Both labels are reported.
- **Factor-count bounds.** An independent two-symbol sequence with both symbols at positive frequency
  needs all \(2^n\) factors of length \(n\). Two cases of N4's outcome sequence are known:
  - **Sturmian coding** (interval length equal to the rotation angle of an irrational circle rotation): by
    Morse–Hedlund there are exactly \(n+1\) factors of length \(n\). Here (e2) fails at \(n=2\) whenever
    both ports occur.
  - **General two-interval coding of an irrational rotation:** complexity is at most \(2n\)
    (Alessandri–Berthé). Here (e2) is guaranteed to fail by \(n=3\), since \(6<8\), whenever both ports
    occur.

  In every other case the factor counts are computed directly.

## 5. Reused results and controls

### 5.1 Reused results, hypotheses checked at CK-1

| ID | Result | Hypotheses and how they are met |
| --- | --- | --- |
| R1 | `invariance_does_not_select`, `orbit_invariant_unique`, `ensembleDetermined_of_transitive` [K] | A finite permutation: \(M_s\) restricted to \(\Omega_s\), where it is a bijection. Invariant laws are mixtures of the cycle-uniform laws on \(\Omega_s\). |
| R2 | #1732 contact-order formula, slot-1 table, exclusivity and hold | One token and empty stores per slot (restored by H-RENEW). The no-wrap clause holds only in slot 1, so after slot 1 only the gate, exclusivity and permutation parts are reused, and the timing is re-derived. |
| R3 | #1731 energy-blind projection | Arming by threshold alone. Used only as control C-REP. |
| R4 | Fixture energies | Both apertures open and marker disengaged, or the single-aperture row. The delay is supplied. |
| R5 | [O] Weyl equidistribution; Oxtoby's unique-ergodicity theorem; Kronecker's theorem on orbit closures of torus rotations; coding of a rotation by intervals (Sturmian words, Morse–Hedlund; complexity of two-interval codings, Alessandri–Berthé) | A continuous map on a compact metric space. Rotation vectors are checked for rational dependence. For indicator observables the boundary must be Haar-null. N4 only. Each statement is read at its source before use (Step 4). |
| R6 | [O] Semiclassical photodetection (Lamb–Scully); single-photon anticorrelation (Grangier–Roger–Aspect); threshold-detection models of classical random fields (Khrennikov); the subquantum H-theorem (Valentini) | Comparison literature only, read before closure (Step 4). None is imported as a premise. Each mechanism's supplied ingredients are recorded against this construction's. |
| R7 | BSM-1 K-LL ([REPORT l.30–95]([B]/verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/REPORT.md#L30-L95), on `main`) | Supports "P4-type noise selects by a supplied law". A template for CC-NOISE only. |

### 5.2 Controls, each able to fail

All controls run at CK-1, on each arm's own maps, before any (b), (c1), (d2) or (e2) cell.

| ID | Control | Fails if |
| --- | --- | --- |
| C-REP | Re-derive #1732's four-row slot-1 winner table and the tied-train alternation from the stated rule. Re-derive #1731's equal projection for energy-blind gates. | Any row or statement differs from the record. |
| C-PERM | \(G_s\) is injective and reversible on \((h,A,K)\), with archive and consumed stock booked, for Arm A, and for Arm B with H-BACK. Report whether \(M_s\) is injective and the size of \(\Omega_s\) at every map. | \(G_s\) is not injective, or the archive or the stock is unbooked. Non-injectivity of \(M_s\) is a reported fact, not a failure. |
| C-PRES | Arm B gives every \(h\) the same slot-1 outcome as Arm A, since the back-action acts after capture. | Some slot-1 outcome changes. |
| C-INV | List the invariants of \(M_s\) on \(\Omega_s\) found, starting with \(x_0+x_1 \bmod 32\) for Arm A at S1–S6. Each (b) cell states how it treats them. | A (b) cell ignores a listed invariant. |
| C-FINE | The total-variation distance between two initial laws on \((h,A,K)\) is preserved by \(G_s\). No cell claims fine-grained convergence. A contraction of the \(h\)-marginal is reported together with the distance it moves into \(A\). | A cell claims fine-grained convergence, or reports a contraction of the \(h\)-marginal without the archive account. |
| C-DET | S6 gives \(P_1=0\). Its efficiency enters the common \(\eta\). | A port-1 capture occurs at S6. |
| C-ARM | Exhaustive check of the dose-to-arming identity on each arm's own maps. Arm A: on every limit cycle at every setting, port \(i\)'s per-slot threshold-crossing frequency is \(e_i/8\). Arm B: report the crossing frequencies on every limit cycle; no identity is asserted (§3.2). Reported comparison only, not a criterion: the targets under an amplitude-proportional dose map, \(\sqrt{P_i}/(\sqrt{P_0}+\sqrt{P_1})\), for example \(\sqrt3/(\sqrt3+1)\) at S2 and \(\sqrt7/(\sqrt7+1)\) at S4. | Arm A: some limit cycle at some setting has a crossing frequency other than \(e_i/8\). Arm B: a crossing frequency is missing from the report. |
| CC-SUP | Countercontrol on each arm's own maps. Construct a supplied law on \(h\) that reproduces the S1–S7 targets: tailored per setting, and setting-independent if one exists. The generator must label it SUPPLIED-PROPORTIONAL, never label 5. | The generator labels a supplied law as selected, or (a) cannot tell it from a selected one. |
| CC-NOISE | Countercontrol. An i.i.d. refresh of \(q\) or \(x_i\) (K-LL template) is labelled supplied. | It counts toward (a). |
| C-SEQ | Apply the (e2) comparison to two known record laws. (i) #1732's tied-train alternating mixture, which has fair one-slot marginals at S1: it must fail (e2), with the recorded distance \(1-2^{1-N}\) on its winner projection. (ii) The independent product of the S1 law: it must pass. | (i) passes (e2), or (ii) fails it. Either makes (e2) vacuous. |
| C-TGT | The §3.3 target table is committed at CK-0 before any mechanism cell. | Any target is computed after, or from, a mechanism quantity. |

## 6. Procedure, checkpoints, outcome reporting and review

### 6.1 Nodes, depth-first

- **N0 (CK-0).** Commit the §3.3 targets and settings unchanged, quote #1732's rule text, and audit its
  determinacy on wrapped values.
- **N1 (CK-1).** All §5.2 controls on each arm's own maps: C-REP, C-PERM, C-PRES, C-INV, C-FINE, C-DET,
  C-ARM, CC-SUP, CC-NOISE, C-SEQ and C-TGT.
- **N2 (CK-2).** Arm A cells (a)–(e) at S1–S7 and the mixed schedules. Arm A is the cheap baseline.
- **N3 (CK-3).** Arm B, the same cells, with \(\Omega_s\), the transients and the archive account.
- **N4.** Continuum rule of §4. Only after finite label 4 or 5.
- **N5 (CK-4).** Supplied-law branch with its sublabels. Only after label 2 or 4.
- **RESULT.** The verdict is generated by §4, under the fixed header.

**Verification.** Exhaustive enumeration of every map is mandatory: at most \(2\times8\times2048\) states
(two arms; seven settings and the two-slot alternating map), integer arithmetic, deterministic. Hand
derivations accompany it where available. The enumeration is listed in the execution request for approval,
run locally (§A.40), and committed with its command and expected output (§A.42 item 1).

**Productivity test, fixed now (§A.31).** The unit is a gem if it yields a fact stronger than "the global
dynamics is injective and reversible": for example, an identified invariant that blocks selection, an Arm B
contraction to one limit-cycle law with its archive account, or an exact record law at the hold-outs.
Otherwise it is recorded as coherence only.

### 6.2 Invariant → checkpoint (§A.41)

| Invariant asserted | Checkpoint |
| --- | --- |
| No law on \(h\) in N2–N4 cells | CK-2 and CK-3 audit: every cell quantifies over all \(h\). The reviewer checks this. |
| Targets independent of the mechanism | C-TGT at CK-0 |
| Settings, hold-outs, test depth \(n\le3\), \(\phi_H\) and arms fixed in advance | CK-0 diff against this plan |
| Rule unchanged except carry-over, H-BACK and H-RENEW | CK-0 quotation of #1732, and C-PRES |
| Global reversibility kept; contraction only of the \(h\)-marginal, with the archive account | C-PERM and C-FINE at CK-1 |
| Controls before verdicts | The CK-1 commit precedes CK-2 |
| Dose-supplied preparation dependence identified before (c1) | C-ARM at CK-1, and the fixed result header |
| Supplied laws never counted as selection | CC-SUP and CC-NOISE at CK-1, and the generator check at CK-4 |
| (e2) decided separately from (c), on the same \(M_s\) with nothing added | C-SEQ at CK-1. Every (e2) cell uses the same \(M_s\) as its (c1) cell. |
| Full per-incident accounting, with no capture as an outcome | Every cell table carries the \(\varnothing\)/loss column |
| H-RENEW (low-entropy stock), H-DOSE, H-BACK and the fixture carried into conclusions | Result header checklist |

### 6.3 First unsupported link

The result reports the first unsupported link on two chains.

**The physical chain.**

| Link | Content | Status |
| --- | --- | --- |
| L0 | Native incident preparation and delivery | Unsupported (#1732 stop). This unit is conditional from here on. |
| L1 | Energy-to-dose transducer (H-DOSE), carrying the preparation dependence and the exponent | Conditional input |
| L2 | Renewal path with a supplied low-entropy stock (H-RENEW) | Conditional input |
| L3 | (Arm B) back-action (H-BACK) | Named conditional hypothesis |

**The tested chain**, within the conditional scope:

| Link | Content |
| --- | --- |
| L4 | (a)/(b) selection |
| L5 | (c1) dose-to-frequency transduction with a common efficiency |
| L6 | (d2) setting-history independence |
| L7 | (e2) successive record law to depth 3 |

### 6.4 Transfer to other lanes (record only; no scope added)

The result records which of its statements meet the hypotheses of another lane, without testing them
there.

- **Native preparation and readiness.** The carry-over maps and C-INV's invariants bear on what a renewal
  path must reset. If Arm B contracts, the archive and low-entropy stock account shows the resource a
  native ready-state producer must supply.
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
- Separate owner approval to execute, listing the enumeration.
- One independent result review.
- Preservation or merge, each by its own owner decision.

A favourable label confers no premise adoption. Any proposal touching posit (iv) or the posit ledger
returns to the owner under §A.50 items 2 and 6. Physical measurement sourcing remains **NOT PASSED** under
every outcome.
