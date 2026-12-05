# H-ARCH: remaining questions after the measurement-interaction unit (plan, paper-only)

**Authority.** Owner `amaybaum`, #914 comment 7434606745 (2026-12-05): "H-ARCH: Treat the running measurement investigation as the first unit. Plan only the remaining unresolved questions, including Stern–Gerlach and Wigner's friend where scientifically useful." The same record: "This authorization covers planning and independent plan reviews only. Scientific execution requires separate approval." and "Introduce no new foundational premises." This file is a plan. No computation, simulation, probe or Lean build is run by it. No premise is proposed for adoption. Every gate, hold, deferral and posit-ledger entry is unchanged. Physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** #914, H-ARCH lane (equal highest priority with PUR and BORN-SEL). The unit would decide three things for the open hypothesis H-ARCH (#1758 RESULT, "Common measurement architecture"): (i) whether any posit-ledger item forces a joint-spread bound on the apparatus ready class, which in this architecture is the condition for complementarity (first unit F3, F4); (ii) whether sequential incompatible reads (Stern–Gerlach, z then x then z) restore randomness with native preparations only; (iii) optionally, whether non-erasability of a dispersed record has a native mechanism (first unit F8). It does not decide premise adoption, probability values, effect-family regimes or purification.

**Drafting snapshot.** Branch `research/measurement-interaction-914-20261205` at `e6a379de9` (first unit PLAN and RESULT), on `main` `35580d26`. Decision rules, the productivity test and the stop rule are fixed here and are not revised once results are in.

## 1. What the first unit settled (reused, not repeated)

`MI/` is `verification/programmes/oi-qm/reconstruction/measurement-interaction-914-20261205/`. Line numbers refer to `MI/RESULT.md` at `e6a379de9`.

- F1 (line 9; N1, line 24): delayed erasure needs OR-E, undoing needs OR-T; marginal invariance is non-discriminating.
- F2 (line 10; N2, line 26): one-sided eraser statistics have the HIR structure in both descriptions.
- F3, F4 (lines 11–12; N3–N5, lines 30–34): in the reciprocal action contact, path distinguishability $D$ is set by the marker's angle law and visibility $V$ by its action law; $(D,V)=(1,1)$ is reached with an unchanged port record; a trade-off would need a ready-class restriction linking the two spreads, which no record derives.
- F5 (line 13; N6, line 36): the cone-separated two-sided eraser is bounded by CHSH $\le2$ under the screening premises unless H-Bell.
- F6, F7 (lines 14–15): exclusivity fails for the existing constructions; record formation and persistence are open under the native rule.
- F8 (line 16; N10, line 44): amplified records have the same product form in HIR and quantum descriptions; Proposition R's counting does not give non-erasability; reach is a candidate mechanism, not derived.
- F9, F10 (lines 17–18): the separator is operational reversibility relative to access; H-ARCH is not shown to cover the three setups.
- Decisive gap (N13, line 56; "Not established", line 91): whether native ready classes exclude markers sharp in both conjugate variables. Assumption-watch markers AW-1, AW-2 (line 70).

## 2. Corpus results each node reuses (§A.19)

Paths are relative to `verification/programmes/oi-qm/reconstruction/` unless they start with `papers/`. Line numbers are at the drafting snapshot.

| Ref | Content used | Location | Standing |
|---|---|---|---|
| L-iv, L-xiii, L-xv | ledger items (iv) measure selection "compatible with the observer's records", (xiii) second-order update with previous and current value per site, (xv) finite capacity | `papers/Main.md` line 740 | manuscript |
| M-3.3 | screening theorem (i)–(iv) and CHSH $\le2$; Corollary; ontic measurement dependence bound | `papers/Main.md` lines 374–391, 424, 430–433 | manuscript |
| M-3.4 | restricted preparation domain (Bloch ball in $\Delta_3$), chosen not forced | `papers/Main.md` line 574 | manuscript |
| M-4.1, S-WF | two-slit statistics an input; Wigner's friend paragraph | `papers/Main.md` line 698; `papers/Substratum.md` line 463 | manuscript |
| AW-MR5 | the linear step with symmetric coupling is symplectic | `measurement-record-formation/preregistration.md` line 406 | frozen record, paper |
| S-L1, S-C1 | superposition; no conditional dynamics | `measurement-record-formation/amendments/MR-star.md` lines 491, 498 | frozen record, paper |
| S-L2, S-L3, S-L6 | available operations are time shifts; time reversal representable, not available; inverse only as a global wait | same file, lines 511, 517, 595 | frozen record, paper |
| S-L4, S-C4a | no confinement; no confined pointer beyond about $2w$ slices | same file, lines 529, 564 | frozen record, paper |
| S-L5 | marking leaves the carrier's transfers unchanged; interference loss arises only by additive injection from regions whose content does not depend on the carrier | same file, lines 584–592 | frozen record, paper |
| S-L7 | current-slice reads at one time are isotropic; reading both slices, or retaining the earlier of two consecutive reads, is not; which slices are read is not fixed by the sources | same file, lines 603–618 | frozen record, paper |
| A1-SA | SA-1(b) terminal registration; SA-1(c) half-known ready cells, supplied | `apparatus-1-20261107/DESIGN.md` lines 292–299 | research record |
| A1-kick | "With a known meter slot the shift would be a known displacement and no disturbance"; closure: no sharp cell from half-known cells under SA-1(a)(b) | same file, lines 321–326, 344–347 | research record |
| A1-tick | coupled tick $M_k$, symplectic for every $k$; record $u_m'=u_c$, kick $u_c'=w-v_c$ | same file, lines 464–497 | research record |
| A1-L3 | isotropy of the observer's knowledge under SA-1 | same file, lines 533–560 | research record |
| A1-law | joint law of $(r_0,r_1,r_2)$ under SA-1 equals the Lüders comparator for all four setting pairs | same file, lines 563–600 | research record |
| A1-C | C3 copy-only variant fails; C4 sharp cells give $4>2$ distinguishable preparations; C5; C8 exactness; C9 sharpening without terminality | same file, lines 670–684 | research record |
| MECH-1 | at odd prime $q$ under SA-1, native processes are stabilizer instruments; the reachable class is noncontextual (Prop. C(d)) | `mechanism-1-20261107/DESIGN.md` lines 89, 465, 751 | research record |
| OA-1 T-M | target: Z then X gives uniform X (Lüders) | `oa-1-20261112/OA-1-REPORT.md` lines 389–390 | research record |
| OA-3 S | Theorem S: observers whose retained history determines the configuration reach every point mass by heralding | `oa-3-20261112/OA-3-REPORT-r4.md` lines 294–350 | research record |
| PREP-R | no native history raises readiness of a fixed block under an invariant law; conditioning cost $\log_2 1/\mu(E)$; single-time budget for held functionals | `prep-regress-1-20261119/RESULT.md` lines 44–88 | reviewed record |
| RR-A | capacity condition for a common reversible preparation into a ready class | `reversible-readiness-914-20261202/SYNTHESIS.md` line 9 | reviewed record |
| RECF | Theorem E1: no exact write for full-support window marginals; robust writes only at a posited low-entropy start | `recform-914-20261130/REPORT.md` lines 33, 92 | record |
| WP | uniform marker action $I_M$ on $[J,2J)$ supplied in the which-path contexts | `native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md` line 18 | record |
| TOK | shared-token threshold flags identical at the two splits | `access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md` line 38 | record |

Off `main` (§A.42 item 8; each is support off `main` for the node that uses it until its pull request lands, or the node restates the argument):

| Ref | Content used | Location |
|---|---|---|
| LA | Lemma A: finite configuration set of a ball; polytope fragments with finite reversible groups | `purification-914-20261205/RESULT.md` line 7, branch `research/purification-914-20261205` at `3e089db6` (#1758) |
| Q2, HARCH | deterministic-channel consequence; H-ARCH and tests (T-a)–(T-c) | same file, lines 60–88, 166–170 |
| PR | Proposition R | same file, line 130 |
| D1 | class A forced ("a setting is a condition on $O$'s initial configuration"); P2 selection on records forced; $h_0$, class-B envelope, X1 chosen; arm L is Main's $\mathbb F_2$ update on a ring $n=8$ | `regime-selection-914-20261205/01-R-SEL-RESULT.md` lines 18, 54–58, branch at `251c85b0` (#1757) |
| CA | class A definition, including the weaker subcase of a setting correlated with the complement | `c-menu-and-native-mechanism-914-20261204/01-C-MENU-PLAN.md` line 25, branch at `789e684a` (#1755) |

Searched and not used: LAT-EXP (`verification/programmes/gravity/lat-exp-873-20261130/`) concerns the lattice–expansion relation and bears on no node. A search of `verification/` and `papers/` for "Stern–Gerlach" returns no record; sequential incompatible reads appear only as the OA-1 target T-M and the SA-1 joint law A1-law.

**Reading note on S-L5.** MR★ S-L5 states, for the native linear rule, the decoupling of marking from interference loss that the first unit's N3 obtains in the continuous action-contact fixture. The first unit does not cite S-L5. Node A1 starts from S-L5 instead of re-deriving the decoupling. Whether F3 is strictly stronger than S-L5 is a question for the independent review of the first unit (§9, Q2); this plan does not reclassify F3.

## 3. Productivity test (fixed before execution, §A.31)

A finding is a **gem** if and only if:

1. it is strictly stronger than a restatement of F1–F10 and of the records in §2, in particular S-L5, S-L7, A1-kick, A1-L3, A1-C4/C9, A1-law and S-L3; and
2. it either decides the joint-spread bound (JSB, node A) or Stern–Gerlach restoration (node B) on a stated class of layouts and ready classes, or exposes an unstated assumption in a cited record; and
3. it is a proved direction, an exact counterexample, or an exact equivalence with each direction proved separately (§A.34).

A route closed by a node meets the test on the same terms. Below this bar a finding is recorded only. Classes: NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE. A branch whose outcome favours the framework (JSB established; restoration native; a reach mechanism found) receives the pressure test named at its node before acceptance.

**Results that are not gems if merely restated.** A known meter slot gives no disturbance (A1-kick). Marking does not change the carrier's transfers (S-L5). Current-slice reads at one time are isotropic (S-L7). Under SA-1 the z/x laws equal the Lüders comparator (A1-law). No subsystem undo exists in the linear instance (S-L2, S-L3, S-L6). Erasure needs OR-E on every carrier (F1, F8). The Spekkens toy theory has complementarity. Interference is not derived natively (M-4.1). A finite ball has a finite configuration set (LA).

## 4. Scope, inputs and classification

Substratum: the linear instance of (xiii) with symmetric coupling, at $q=2$ on arm L layouts (Main's update on a ring, $n\le8$) and at prime $q$ on rings of PUR's class ($L\le6$, $q\in\{2,3\}$), so that results compose with PUR's. The continuous action-contact fixture of the first unit enters only through the translation of node A1. The nonlinear rounded rule (arm N) is outside the posit ledger; it is not evaluated, and its exclusion is a stated limit.

Every input of every node is classified in a table at the node as **ledger** (Main line 740 items, the cone of M-3.3), **forced by D1** (class A, P2; off `main`), **chosen** (E-iso, terminal registration SA-1(b), half-known supply SA-1(c), switched coefficients SA-1(a′), $h_0$, a declared visible slice), or **supplied** (a preparation, reference or selector not obtained from the above). A conclusion is "forced" only if every input is ledger or forced by D1.

Native definitions used throughout (for coset laws, all quantities below take values in $\{0,1\}$; the definitions are fixed now):
- carrier region $\Sigma$, meter region $A$, observer region $O\supseteq A$, horizon $t$; a "path" character $c_z$ and a conjugate character $c_x$ of $\Sigma$'s initial phase-space value, with $\omega(c_z,c_x)\neq0$;
- $D=1$ iff $O$'s records at $t$, with its setting, determine $c_z(s_\Sigma)$;
- $V=1$ iff some native read within the cone deadline, after the contact, still determines $c_x(s_\Sigma)$ given everything $O$ knows; this is the native form of "no information without disturbance" and does not use an interference pattern, which is not native (M-4.1).

## 5. Nodes, in order of decisiveness

Depth-first. Each node closes with its stated check and a recorded verdict. Node A is first because B depends on it and F4 names it as the decisive gap. Wigner's friend is not a node (C below). Event exclusivity and persistence are not nodes (D below).

### Node A. The joint-spread bound

**JSB (the statement decided).** At the layouts of §4, for every native ready class, the observer's knowledge of the meter functionals that a reciprocal contact couples to the carrier is isotropic; equivalently (by A2, if proved), $D=1$ and $V=1$ never hold together for an $\omega$-conjugate carrier pair.

**What counts.**
- *Established*: a proof of JSB from ledger and D1-forced items alone, for a stated nonempty class of layouts and every native ready class of A3.
- *Refuted*: one exhibited native instance (every input ledger or D1-forced) with $D=V=1$ at a stated layout and horizon, computed from the definitions of §4.
- *Open*: neither.
- A bound that holds only once a ready class is chosen (SA-1(c), a declared current-slice access, terminality, E-iso) is a chosen premise, recorded as "JSB conditional on [items]", and is not a derivation.

**A1. Translation and the contact identity.** Question: in the general linear layout, are the functional the contact writes into (record) and the functional that kicks the carrier (kick) an $\omega$-conjugate pair of the meter, and does $V$ depend only on the law of the kick functional and $D$ only on the record functional and its masks? Map the fixture's angle (record) and action (kick) onto these, with the Poisson bracket $\{\theta,I\}=1$ mapped to the bracket of S-L7. Reuses S-L1, S-L5, A1-tick, AW-MR5, WP. Check: exact algebra for a meter of arbitrary neighbourhood, without E-iso; the contributions of the meter's other neighbours are carried explicitly. Verdict: proved / counterexample. A counterexample stops node A and is recorded.

**A2. Corner characterization, one direction at a time (§A.34).** Question: for coset ready laws, is $D=V=1$ for some conjugate carrier pair equivalent to the ready knowledge containing an $\omega$-conjugate pair among the functionals feeding the carrier within the horizon? (⇐) by construction; (⇒) by the bracket. Each direction is a separate pre-registered question with its own status. Reuses A1, S-L7, A1-L3. Check: written proof; postdictions A1-law (half-known: $V=0$ at $D=1$) and A1-C4/C9 (both slots known) reproduced without adjustment. If only one direction is proved, later nodes use that direction only.

**A3. Native ready classes.** Question: for each candidate class, can the meter knowledge of A2 be non-isotropic using ledger and D1-forced items only?
- RC-A: class A, setting a condition on $O$'s full initial configuration (both slices of (xiii)), meter in $O$ (D1, CA).
- RC-A′: class A with the setting read as a condition on $O$'s records, where the records are current-slice values (S-L7's single-time access).
- RC-P2(O): P2 selection on $O$'s own records under (iv), $h_0\le2$ (D1).
- RC-P2(E): meter in the complement, prepared by selection on $O$'s records. This branch uses PUR's verdict on its N1–N2 (the knowledge identity and native horizons) and does not prove it; until PUR executes, the branch is "conditional on PUR N1–N2".
- RC-E: meter an unconditioned complement cell (both slots uniform under (iv)).

Rule: per class, "non-isotropic reachable" (exhibited instance), "isotropic forced" (proof), or "open". Reuses D1, CA, L-iv, L-xiii, OA-3 S, PREP-R, RR-A, S-L7, A1-C9. Pressure test (this node's favourable branch is "isotropic forced"): the proof must hold without E-iso and without terminality, must keep every neighbour contribution in the complement, and must survive the retention route of S-L7 (two consecutive reads held within (xv) and within the S-C4a confinement budget). Conversely, an RC-A refutation must state whether it depends on reading class A as fixing both slices, and is reported with that reading named.

**A4. Which items carry isotropy (gem-finding node).** Question: given A3, what is the smallest conjunction of items under which JSB holds at the §4 layouts, and is each conjunct ledger, D1-forced or chosen? Candidates read from the records: a declared visible slice (SM's companion realization takes the current field as visible; S-L7 calls the access undeclared), terminal registration SA-1(b), half-known supply SA-1(c), E-iso, and the PREP-R budget (a cost of $2\log_2q$ bits per fully held cell, which is a price and not an exclusion). Check: for each conjunct, a proof that JSB holds with it (sufficiency) and an exhibited instance violating JSB without it (necessity), both on the same layout. Verdict: "JSB ⇔ [conjunction]" on the stated class, with each conjunct classified; or the precise remaining gap. An outcome in which every conjunct is chosen closes the route "derive complementarity for H-ARCH from the ledger at these layouts" and strengthens F4 from "no restriction derived" to an exhibited native counterexample.

**Classical distinction (A).** An unrestricted classical HIR model admits meters sharp in both conjugate variables, so "JSB refuted" places OI's native ready classes with ordinary classical HIR (closed route for native complementarity). "JSB established from ledger items" places them with the epistemically restricted classical class (Spekkens; MECH-1 Prop. C(d)), which differs from unrestricted classical HIR but is still noncontextual: a NEW gem for H-ARCH, not a quantum/classical discriminator. "JSB conditional on chosen items" is a closed route for derivation and a precise statement of what H-ARCH would have to posit, to be judged under §A.29 if ever proposed.

### Node B. Stern–Gerlach: sequential incompatible reads

**Question.** With every preparation native (carrier by P2 selection under (iv); no supplied mixed carrier; meters from the ready classes of A3), does z then x then z restore randomness at the third read in the linear instance? "Restored" means $P(r_3=r_1)$ equals the uniform value $1/q$ given that the middle read has $D=1$; "not restored" means $r_3=r_1$ with certainty; otherwise "partial", with the exact value.

**B1. The law per ready class.** By A2, restoration at the third read holds exactly when the middle meter's kick functional is unknown while its record functional is known. Check: exact derivation of the three-read law per class of A3 from the coupled ticks; postdiction of A1-law under SA-1 (the comparator values) and of the OA-1 T-M target. Verdict per class. If A3 finds a native class with both slots known, B1 states, for that class, a sequential read at $D=1$ that leaves the earlier z value intact: a measurement without disturbance, which quantum theory excludes for every apparatus.

**B2. Supply over a sequence.** Question: each restoring read consumes one meter with a known record functional and an unknown kick functional. Is a renewable native supply of such meters available under (iv) without SA-1(c)? Reuses RR-A, PREP-R (conditioning cost; no autonomous raise of readiness), A1-kick closure, and PUR's N1–N2 verdict where the meters are prepared from the complement. Check: paper argument; an explicit layout and horizon for "supplied natively", a proof for "excluded", otherwise "open" with the gap stated.

**B3. Repeatability.** Question: does z then z give $r_2=r_1$ with certainty for the meter classes of B1, and does the comparison of $r_1$ with $r_3$ need a record held longer than S-C4a allows? Check: exact algebra on the coupled ticks with the record carried by the free update, no E-iso. Verdict: holds / fails / holds only under a named chosen item.

**Connection to A.** B is A's operational test: B1 restates JSB per ready class as an observable three-read law, and B2 asks whether the ready class that gives restoration is natively renewable. B is run after A; if A1 fails, B is not run.

**Classical distinction (B).** Ordinary classical HIR with sharp meters gives "not restored"; the Spekkens toy (K7) gives "restored". A native "restored" without supplied mixed preparations distinguishes OI from unrestricted classical HIR but not from the epistricted class (POSITIVE if it only re-sources A1-law's behaviour; NEW if B2 also gives a native renewable supply). "Not restored" for some native class, together with no native exclusion of that class, is a closed route: H-ARCH with unrestricted native ready classes predicts disturbance-free sequential reads, which quantum theory excludes.

### C. Wigner's friend: dropped, with reason

The scenario's distinguishing step is Wigner's interference test on friend and system, which needs either an undo of the friend's record (OR-T) or a conjugate read of every carrier of that record (OR-E). F1 and F9 classify both. In the linear instance under MR★'s available operations, a subsystem undo does not exist (S-L2, S-L3) and the global inverse erases every record (S-L6). OR-E on all carriers is F8's open reach question, which node D addresses directly. The extended form (local friendliness) is a two-wing scenario and falls under F5 and H-Bell; Bell mechanisms are on the owner's inactive list as carried in both sibling plans. `papers/Substratum.md` line 463 gives the interpretive statement, which no node would change. A Wigner's-friend node would therefore restate F1, F8, F9 and S-L2/S-L3/S-L6, which §3 classifies as non-gems. It would become useful only if node D finds a native reach mechanism, in which case whether a friend's record is non-erasable for an exterior observer becomes decidable; that is a successor question for a new plan, not part of this one.

### Node D (optional). Non-erasability by reach

Run only if A and B have verdicts within the node budget.

**D1. Spread of a branch difference.** Question: under the free linear rule, below recurrence (S-L6), does the minimal width of a region containing the branch difference $\varphi^t(\iota_\Sigma\delta)$ (S-C4a) grow with $t$, so that an observer of fixed width and capacity (xv) cannot perform OR-E on a dispersed record after a stated horizon? Reuses S-L4, S-C4a, S-L6, F8, M-3.3 (cone). Check: exact bound on $\mathbb Z^d$ and on tori of side meeting S-L4's condition. Verdict: bound proved / counterexample / open.

**Pressure test and proves-too-much control.** The same bound applies to the system's own path difference. A reach mechanism that does not distinguish the marker's record carriers from the system's path carriers by a stated property (fan-out count, coupling to many carriers) excludes recombination of the unmarked paths as well and is recorded as non-discriminating: a closed route, not a mechanism.

**Classical distinction (D).** The product form is common to quantum and HIR descriptions (F8), so D cannot discriminate quantum from classical. A discriminating reach property would distinguish OI's native account from an HIR model with an unrestricted external reader: NEW if it passes the control; closed route if it fails it.

### Not nodes

- *Event exclusivity (F6).* Exclusive events with the observed weights turn on probability values, which belong to BORN-SEL; the linear-instance coset laws give only weights fixed by (iv). No node here can decide F6 without entering BORN-SEL's question.
- *Persistence (F7) beyond D1.* Robust writes at $t_w\ge1$ are not constructed (RECF), and a decision needs a construction or computation outside paper scope. D1 covers the part of persistence that bears on erasure.

## 6. Non-overlap with PUR and C-MENU

**PUR** (`pur-sourcing-914-20261205/PLAN.md`, worktree `wt-lpur`): PUR's §9 (line 120) assigns the apparatus ready class, record formation, persistence, disturbance, Stern–Gerlach and Wigner's friend to H-ARCH. PUR's N1–N2 (lines 55–66) decide whether conditioning the selected measure on an observer's configuration yields isotropic knowledge of the complement (production of half-known preparations; its G1, line 45). Node A decides the converse direction for the apparatus: whether non-isotropic (fully known) meters are excluded from every native ready class (exclusion). A does not prove PUR's knowledge identity (§3, lines 33–39); branch RC-P2(E) and B2 consume PUR's N1–N2 verdict and are stated conditional on it until PUR executes. Node A does not test PJM, Proposition P or reversible transformations.

**C-MENU** (`cmenu-914-20261205/PLAN.md`, worktree `wt-lcm`): C-MENU decides which effect families are realizable (NR, lines 43–50) and their regime (criterion (S), line 54), including whether realizable reads are isotropic (N3(d), line 75). Node A uses C-MENU's N3(d) verdict on which slices realizable reads cover where available, and otherwise evaluates both branches of that fork; it computes no regime placement, POM, LP or T3 score, and does not use criterion (S). C-MENU excludes the system–apparatus contact, record formation and persistence (line 114), which are this plan's.

## 7. Controls and invariants

**Controls for any computation (§A.21).** Paper nodes use exact algebra. If the owner authorizes a bounded exact enumeration for A2, A3 or B1, every control below must be green before a verdict prints; the decision rules are preregistered, the numbers are not, and verdict text is generated from the measured values.

| Control | Kind | Requirement |
|---|---|---|
| K1 | exactness | integer arithmetic in $\mathbb Z_q$; every tick checked bijective and symplectic (AW-MR5, A1-C C8) |
| K2 | positive (trade-off present) | SA-1 half-known instrument reproduces A1-law's four rows exactly |
| K3 | countercontrol (reciprocity removed) | copy-only variant and a non-symmetric coupling $F\neq F^{\mathsf T}$: the A2 equivalence must fail there (record without kick), or the check is vacuous (A1-C C3) |
| K4 | sharp limit | both slots known reproduces A1-C C4's four pairwise distinguishable preparations |
| K5 | non-reproduction | $D$, $V$ and the three-read laws are computed by enumerating conditioned laws, never by evaluating the isotropy criterion under test |
| K6 | symmetry | exchanging carrier and meter in the reciprocal tick exchanges record and kick roles; computed $D,V$ transform accordingly |
| K7 | classical comparator | the Spekkens toy bit (CC4 of MR★) gives "restored" in B1's code and is reported as epistemically restricted classical |
| K8 | scope | no verdict on arm N or on the continuous fixture beyond A1's translation |
| K9 | node D | horizon below the orbit period (S-L6); the bound is evaluated on the system's own path difference as well and both are reported |

Budget, if authorized: $q\in\{2,3\}$, at most $2^{16}$ configurations per layout, under ten minutes locally per case; larger cases go to CI only under their own authorization (§A.40).

**Invariant → checkpoint (§A.41).**

| Invariant asserted of the execution | Checkpoint that measures it |
|---|---|
| No premise is adopted | input-classification table at every node; RESULT lists each chosen item as chosen |
| No computation without separate authorization | RESULT states that no script was run, or cites the owner record authorizing it |
| Decision rules unchanged after results | RESULT cites this PLAN's commit; a diff of §§3–5 against it is empty |
| Verdicts only over green controls | each computing node prints its control table before its verdict |
| Linear-instance scope | K8 |
| No overlap with PUR | no node proves PUR's identity; RC-P2(E) and B2 carry "conditional on PUR N1–N2" until PUR's result exists |
| No overlap with C-MENU | no regime, POM, LP or T3 output appears in the RESULT |
| §A.34 directionality | A2's two directions carry separate statuses |
| Off-`main` support traced (§A.42 item 8) | RESULT carries an off-`main` table classifying each reference as provenance or support |
| Diff limited to the unit's directory | `git diff --stat` of the RESULT commit |
| Register (§A.32, §A.33) | added-lines scan for the prohibited phrase families and caps emphasis |

## 8. Stop rule, size and exclusions

**Stop.** Stop a node at its first decisive verdict or at a wall (computation not authorized, a new premise, or source access). If A1 fails, stop node A and do not run B. Stop the unit when A and B have verdicts and one further pass over the nodes yields no NEW finding, or after ten nodes including the fixed-point pass. Node D runs only within that budget. One RESULT file of at most about 250 lines.

**Out of scope.** Probability values and the justification of (iv) (BORN-SEL); effect families, joint measurability and regimes (C-MENU); purification, PJM and reversible-group structure (PUR); Bell mechanisms, H-Bell and local friendliness; contextuality demonstrations; finite-precision thresholds; quantum-dot candidates; general premise audits; tool development; the nonlinear arm N rule; continuous local value sets; a derivation of interference (M-4.1); review of the first unit's [A] items; the two `book/ch01-observation.md` passages the first unit flagged, which are for the owner.

## 9. Proposals and questions for the owner

Proposals needing separate approval:
1. Execution of this plan (paper nodes A, B, and D if within budget).
2. If a paper node reaches a wall that a bounded exact enumeration would decide, that enumeration under the controls of §7, as its own authorization.

Questions:
- Q1. Both sibling plans carry an owner inactive list that includes Bell mechanisms and contextuality demonstrations. This plan applies the same list (dropping local friendliness and the two-sided eraser); its source comment was not re-read here.
- Q2. Should the independent review of the first unit assess F3 against MR★ S-L5, which states the marking/interference decoupling on the native linear rule (§2, reading note)?
- Q3. Sequencing with PUR: run RC-P2(E) and B2 conditional on PUR N1–N2 now, or hold those two branches until PUR's result exists.
- Q4. Whether optional node D is wanted.
