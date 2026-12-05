# H-ARCH: remaining questions after the measurement-interaction unit (plan, paper-only)

**Authority.** Owner `amaybaum`, #914 comment 7434606745 (2026-12-05): "H-ARCH: Treat the running measurement investigation as the first unit. Plan only the remaining unresolved questions, including Stern–Gerlach and Wigner's friend where scientifically useful." The same record: "This authorization covers planning and independent plan reviews only. Scientific execution requires separate approval." and "Introduce no new foundational premises." Planning decisions: owner `amaybaum`, #914 comment 7434965640 (2026-12-05, about 08:32Z): "Approved, proceed as suggested". Those decisions are encoded here: node A has priority, and its PUR-dependent branch is developed conditionally with its physical conclusion reserved until PUR reports; node B is node A's operational Stern–Gerlach test, with native physical disturbance kept separate from disturbance introduced through supplied meter preparations; node D is a bounded secondary investigation of information spreading, record persistence and recoverability, with the control that protects the particle's own interference; Wigner's friend stays deferred; the inactive list is unchanged: "suspended Bell mechanisms without a materially different physical candidate". This file is a plan. No node is executed; the plan returns to the owner for execution approval. No premise is proposed for adoption, and no knowledge-balance restriction is introduced merely to reproduce quantum predictions. Every gate, hold, deferral and posit-ledger entry is unchanged. Physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** #914, H-ARCH lane (equal highest priority with PUR and BORN-SEL). The unit would decide, for the open hypothesis H-ARCH (#1758 RESULT, "Common measurement architecture"): (i) whether any posit-ledger item forces a joint-spread bound on the apparatus ready class, which in this architecture is the condition for complementarity (first unit F3, F4); (ii) whether sequential incompatible reads (Stern–Gerlach, z then x then z) restore randomness through native physical disturbance, as distinct from disturbance supplied by a meter preparation; (iii) within a bounded secondary node, whether information spreading gives a native account of record persistence and non-erasability (first unit F7, F8). It does not decide premise adoption, probability values, effect-family regimes or purification.

**Drafting snapshot.** Branch `research/measurement-interaction-914-20261205` at `e6a379de9` (first unit PLAN and RESULT), on `main` `35580d26`. Decision rules, the productivity test and the stop rule are fixed here and are not revised once results are in.

## 1. Four distinctions kept separate

Every verdict of node A is reported in four rows, and no row is inferred from another:

| Row | Question | Decided here by |
|---|---|---|
| Microscopic definiteness | does the substratum occupy one configuration at each tick? | not decided; it is the fixed background of (xiii) and bijectivity |
| Operational knowledge | is the observer's knowledge of the meter functionals isotropic, per ready class? | A2, A3 |
| Physical preparation capability | is a ready class reachable, and renewable, from ledger and D1-forced items? | A3, B2 |
| Specifically quantum uncertainty | does the restriction found exceed the epistemically restricted classical class? | not decided; a JSB that holds is of Spekkens type (MECH-1 Prop. C(d)) |

## 2. What the first unit settled (reused, not repeated)

`MI/` is `verification/programmes/oi-qm/reconstruction/measurement-interaction-914-20261205/`. Line numbers refer to `MI/RESULT.md` at `e6a379de9`.

- F1 (line 9; N1, line 24): delayed erasure needs OR-E, undoing needs OR-T; marginal invariance is non-discriminating.
- F2 (line 10; N2, line 26): one-sided eraser statistics have the HIR structure in both descriptions.
- F3, F4 (lines 11–12; N3–N5, lines 30–34): in the reciprocal action contact, $D$ is set by the marker's angle law and $V$ by its action law; $(D,V)=(1,1)$ is reached with an unchanged port record; a trade-off would need a ready-class restriction, which no record derives. F3 extends MR★ S-L5 to the conditional nonlinear action–angle contact; F4 is stated in Apparatus-1 (DESIGN.md 297–299, 344–349).
- F5 (line 13; N6, line 36): the cone-separated two-sided eraser is bounded by CHSH $\le2$ under the screening premises unless H-Bell.
- F6, F7 (lines 14–15): exclusivity fails for the existing constructions; record formation and persistence are open under the native rule.
- F8 (line 16; N10, line 44): amplified records have the same product form in HIR and quantum descriptions; capacity counting (Proposition R) does not give non-erasability; reach is a candidate mechanism, not derived.
- F9, F10 (lines 17–18): the separator is operational reversibility relative to access; H-ARCH is not shown to cover the three setups.
- Decisive gap (N13, line 56; "Not established", line 91): whether native ready classes exclude markers sharp in both conjugate variables. Assumption-watch markers AW-1, AW-2 (line 70).

## 3. Corpus results each node reuses (§A.19)

Paths are relative to `verification/programmes/oi-qm/reconstruction/` unless they start with `papers/`. Line numbers are at the drafting snapshot.

| Ref | Content used | Location | Standing |
|---|---|---|---|
| L-iv, L-xiii, L-xv | ledger items (iv) measure selection "compatible with the observer's records", (xiii) second-order update with previous and current value per site, (xv) finite capacity | `papers/Main.md` line 740 | manuscript |
| M-3.3 | screening theorem (i)–(iv) and CHSH $\le2$; Corollary; ontic measurement dependence bound | `papers/Main.md` lines 374–391, 424, 430–433 | manuscript |
| M-3.4 | restricted preparation domain (Bloch ball in $\Delta_3$), chosen not forced | `papers/Main.md` line 574 | manuscript |
| M-4.1, S-WF | two-slit statistics an input; Wigner's friend paragraph | `papers/Main.md` line 698; `papers/Substratum.md` line 463 | manuscript |
| AW-MR5 | the linear step with symmetric coupling is symplectic | `measurement-record-formation/preregistration.md` line 406 | frozen record, paper |
| S-L1, S-C1 | superposition; no conditional dynamics: a setting is an additive offset (S-C1(a)) | `measurement-record-formation/amendments/MR-star.md` lines 491, 498 | frozen record, paper |
| S-L2, S-L3, S-L6 | available operations are time shifts, observer-side choices change only which region and tick are read; time reversal representable, not available; inverse only as a global wait | same file, lines 511, 517, 595 | frozen record, paper |
| S-L4, S-C4a | no confinement; no confined pointer beyond about $2w$ slices | same file, lines 529, 564 | frozen record, paper |
| S-L5 | marking leaves the carrier's transfers unchanged; interference loss arises only by additive injection from regions whose content does not depend on the carrier | same file, lines 584–592 | frozen record, paper |
| S-L7 | current-slice reads at one time are isotropic; reading both slices, or retaining the earlier of two consecutive reads, is not; which slices are read is not fixed by the sources | same file, lines 603–618 | frozen record, paper |
| A1-SA | SA-1(b) terminal registration; SA-1(c) half-known ready cells, supplied | `apparatus-1-20261107/DESIGN.md` lines 292–299 | research record |
| A1-kick | "With a known meter slot the shift would be a known displacement and no disturbance"; closure: no sharp cell from half-known cells under SA-1(a)(b) | same file, lines 321–326, 344–349 | research record |
| A1-tick | coupled tick $M_k$, symplectic for every $k$: $u_m'=ku_c-v_m$ (record, readable only if $v_m$ is known), $u_c'=ku_m-v_c$ (kick $ku_m$) | same file, lines 464–496 | research record |
| A1-set | the Z/X setting is the parity of the armed tick, available only through P3 and E-iso (SA-1(a′)) | same file, lines 510–511 | research record |
| A1-L3 | isotropy of the observer's knowledge under SA-1 | same file, lines 533–560 | research record |
| A1-law | joint law of $(r_0,r_1,r_2)$ under SA-1 equals the Lüders comparator for all four setting pairs | same file, lines 563–600 | research record |
| A1-C | C3 copy-only variant fails; C4 sharp cells give $4>2$ distinguishable preparations (line 677); C5; C8 exactness; C9 sharpening without terminality | same file, lines 670–684 | research record |
| MECH-1 | at odd prime $q$ under SA-1, native processes are stabilizer instruments; the reachable class is noncontextual (Prop. C(d)) | `mechanism-1-20261107/DESIGN.md` lines 89, 465, 751 | research record |
| OA-1 T-M | target: Z then X gives uniform X (Lüders) | `oa-1-20261112/OA-1-REPORT.md` lines 389–390 | research record |
| OA-3 S | Theorem S: under H-AR, MP-0b or (V-ii-H), heralds, C-PM and (PT), observers with retained history and heralds reach every point mass, and the prepare–measure fragment is a simplex | `oa-3-20261112/OA-3-REPORT-r4.md` lines 294–350 | research record |
| PREP-R | no native history raises readiness of a fixed block under an invariant law; conditioning cost $\log_2 1/\mu(E)$; single-time budget for held functionals | `prep-regress-1-20261119/RESULT.md` lines 44–88 | reviewed record |
| RR-A | capacity condition for a common reversible preparation into a ready class | `reversible-readiness-914-20261202/SYNTHESIS.md` line 9 | reviewed record |
| RECF | Theorem E1: no exact write for full-support window marginals; robust writes only at a posited low-entropy start | `recform-914-20261130/REPORT.md` lines 33, 92 | record |
| WP | uniform marker action $I_M$ supplied in the which-path contexts | `native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md` line 42 | record |
| TOK | shared-token threshold flags identical at the two splits | `access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md` line 38 | record |

Off `main` (§A.42 item 8; each is support off `main` for the node that uses it until its pull request lands, or the node restates the argument):

| Ref | Content used | Location |
|---|---|---|
| LA | Lemma A: finite configuration set of a ball; polytope fragments with finite reversible groups | `purification-914-20261205/RESULT.md` line 7, branch `research/purification-914-20261205` at `3e089db6` (#1758) |
| Q2, HARCH | deterministic-channel consequence; H-ARCH and tests (T-a)–(T-c) | same file, lines 60–88, 166–170 |
| D1 | class A forced ("a setting is a condition on $O$'s initial configuration"); P2 selection on records forced; $h_0$, class-B envelope, X1 chosen; arm L is Main's $\mathbb F_2$ update on a ring $n=8$ | `regime-selection-914-20261205/01-R-SEL-RESULT.md` lines 18, 54–58, branch at `251c85b0` (#1757) |
| CA | class A definition, including the weaker subcase of a setting correlated with the complement | `c-menu-and-native-mechanism-914-20261204/01-C-MENU-PLAN.md` line 25, branch at `789e684a` (#1755) |
| PUR-P | PUR plan: §3 knowledge identity (lines 32–44), G1 (line 50), forecast for $t\ge2$ (line 56), N1–N2 (lines 68–80), §9 exclusions (lines 138–140) | `pur-sourcing-914-20261205/PLAN.md` at `27657ed6` |

Searched and not used: LAT-EXP (`verification/programmes/gravity/lat-exp-873-20261130/`) concerns the lattice–expansion relation and bears on no node. No record in `verification/` or `papers/` mentions Stern–Gerlach; sequential incompatible reads appear only as the OA-1 target T-M and the SA-1 joint law A1-law.

## 4. Productivity test (fixed before execution, §A.31)

A finding is a **gem** if and only if:

1. it is strictly stronger than a restatement of F1–F10 and of the records in §3; and
2. it either decides the joint-spread bound (JSB, node A) or Stern–Gerlach restoration (node B) on a stated class of layouts and ready classes, or decides a native spreading property of node D that passes D's controls, or exposes an unstated assumption in a cited record; and
3. it is a proved direction, an exact counterexample, or an exact equivalence with each direction proved separately (§A.34).

A route closed by a node meets the test on the same terms. Below this bar a finding is recorded only. Classes: NEW / POSITIVE / ELABORATING / CONFIRMING / BORDERLINE, assigned by this test after the node closes and not before. A branch whose outcome favours the framework (JSB established; native restoration; a discriminating spreading property) receives the pressure test named at its node before acceptance.

**Results that are not gems if merely restated.** A known meter slot gives no disturbance (A1-kick). Marking does not change the carrier's transfers (S-L5). Current-slice reads at one time are isotropic (S-L7). Under SA-1 the z/x laws equal the Lüders comparator (A1-law). Observers with retained history and heralds reach every point mass under Theorem S's hypotheses (OA-3 S). No subsystem undo exists in the linear instance (S-L2, S-L3, S-L6). No region confines a branch difference, and no confined pointer outlasts about $2w$ slices (S-L4, S-C4a). Erasure needs OR-E on every carrier (F1, F8). Capacity counting does not give non-erasability (F8). The Spekkens toy theory has complementarity. Interference is not derived natively (M-4.1). A finite ball has a finite configuration set (LA).

## 5. Scope, inputs and classification

**Substratum.** The linear instance of (xiii) with symmetric coupling, at $q=2$ on arm L layouts (Main's update on a ring, $n\le8$) and at prime $q$ on rings of PUR's class ($L\le6$, $q\in\{2,3\}$), so that results compose with PUR's. The nonlinear rounded rule (arm N) is outside the posit ledger and is not evaluated.

**Input classes.** Every input of every node is classified in a table at the node as **ledger** (Main line 740 items, the cone of M-3.3), **forced by D1** (class A, P2; off `main`), **chosen** (E-iso, SA-1(a′) switched coefficients, terminal registration SA-1(b), half-known supply SA-1(c), $h_0$, a declared visible slice or slice access, Theorem S's H-AR, MP-0b or (V-ii-H), heralds, C-PM and (PT) unless the node shows otherwise), or **supplied** (a preparation, reference or selector not obtained from the above). A conclusion is "forced" only if every input is ledger or forced by D1.

**Settings and contact.** Every input table classifies the setting mechanism and the contact mechanism. Natively the coupling is fixed and always on (S-C1), and a setting is only an additive offset on $O$'s configuration or a choice of read time or read region (S-C1(a), S-L2). An armed contact, a switched coefficient or a tick-parity setting is SA-1(a′) with E-iso (A1-set) and is chosen. A node's contact is the native always-on coupling unless the node states that its verdict is conditional on SA-1(a′).

**Native quantities** (fixed now). Carrier region $\Sigma$, meter region $A\subseteq O$, horizon $t$; a "path" character $c_z$ and a conjugate character $c_x$ of $\Sigma$'s initial phase-space value, with $\omega(c_z,c_x)\neq0$.
- $D=1$ iff $O$'s records at $t$, with its setting, determine $c_z(s_\Sigma)$.
- $V=1$ iff a read of a fixed region $R_V$, made after the contact, with $O$'s setting but without $O$'s records, determines $c_x(s_\Sigma)$. $R_V$ is the carrier/recombination region: it contains $\Sigma$'s forward sites at the read tick and excludes $A$ and every cell holding $A$'s record content at that tick; it is fixed per layout before any evaluation. Slice access to $R_V$ is both slices at one tick; the single-slice variant is reported separately.
- This choice of $R_V$ carries the quantum meaning of "no information without disturbance". A joint read of carrier and meter carriers recovers $c_x$ by bijectivity whenever the reads cover every carrier, so it gives $V=1$ trivially; that is OR-E (F1) and is not used for $V$.
- For coset ready laws, $D,V\in\{0,1\}$.

## 6. Nodes, in order of decisiveness

Depth-first. Each node closes with its stated check and a recorded verdict. Node A has priority. Node B is A's operational test. Node D is bounded and secondary. Wigner's friend is deferred (§6 C).

### Node A. The joint-spread bound

**JSB (the statement decided).** For coset ready laws in the enumerated classes RC-A, RC-P2(O), RC-P2(E) and RC-E at the layouts of §5, the observer's knowledge of the meter functionals that the native contact couples to the carrier is isotropic; equivalently (by A2, if proved), $D=1$ and $V=1$ never hold together for an $\omega$-conjugate carrier pair. No claim is made for ready laws outside those classes unless a node proves the enumeration exhaustive.

**What counts.**
- *Established*: a proof of JSB from ledger and D1-forced items alone, for a stated nonempty class of layouts and every enumerated class.
- *Refuted*: one exhibited instance whose inputs are all ledger or D1-forced, with $D=V=1$ at a stated layout and horizon, computed from the definitions of §5.
- *Open*: neither.
- A bound that holds only once a ready class or an access is chosen (SA-1(c), a declared slice access, terminality, E-iso) is recorded as "JSB conditional on [items]" and is not a derivation.

**A1(b). Native contact identity (gate).** Question: in the linear instance, for a meter with an arbitrary neighbourhood and without E-iso, is the record readable only if the meter's previous slot $v_m$ is known, is the kick on the carrier $ku_m$, and are these two meter functionals an $\omega$-conjugate pair, with the contributions of the meter's other neighbours carried explicitly? Reuses A1-tick (lines 486–496), S-L1, S-L5, AW-MR5. Check: exact algebra. Verdict: proved / counterexample. A counterexample stops node A and node B and is recorded.

**A1(a). Translation of the continuous fixture (analogy).** Question: does the fixture's angle/action pair (WP; first unit N3) correspond to record/kick, with $\{\theta,I\}=1$ mapped to the bracket of S-L7? The fixture's contact is conditional and nonlinear, which S-C1 excludes for the native rule, so the correspondence is an analogy and transfers no verdict. Check: written comparison. A failure is recorded as a finding in itself and stops none of A2, A3 or B.

**A2. Corner characterization, one direction at a time (§A.34).** Question: for coset ready laws, is $D=V=1$ for some conjugate carrier pair equivalent to the ready knowledge containing an $\omega$-conjugate pair among the meter functionals of A1(b) within the horizon? (⇐) by construction; (⇒) by the bracket. Each direction is a separate pre-registered question with its own status. Reuses A1(b), S-L7, A1-L3. Check: written proof; postdictions A1-law (half-known: $V=0$ at $D=1$) and A1-C C4/C9 (both slots known) reproduced without adjustment. If only one direction is proved, later nodes use that direction only.

**A3. Native ready classes.** Rule per class: "non-isotropic reachable" (exhibited instance), "isotropic forced" (proof), or "open", each with its input table.
- RC-A (class A, setting a condition on $O$'s full initial configuration, meter in $O$; D1, CA) and RC-P2(O) (P2 selection on $O$'s own records under (iv), $h_0\le2$). OA-3 Theorem S already reaches every point mass for observers with retained history and heralds. For these two classes the node therefore classifies Theorem S's hypotheses (H-AR, MP-0b or (V-ii-H), heralds, C-PM, (PT)) and the reading of class A as fixing both slices as ledger, D1-forced or chosen. If all are ledger or D1-forced at a §5 layout, JSB is refuted for that class by Theorem S together with A2; otherwise the class is recorded as "non-isotropic reachable conditional on [chosen hypotheses]".
- RC-P2(E) (meter in the complement, prepared by selection on $O$'s records). PUR's criterion (PUR-P §3, N1–N2) is an equivalence between isotropic knowledge of the complement and the symplecticity of $O$'s own block, and PUR forecasts non-isotropic knowledge at $t\ge2$ (PUR-P line 56). This branch is developed conditionally: if PUR confirms the forecast at a §5 layout, JSB is refuted directly for RC-P2(E) there; if PUR proves isotropy on a class, the branch records that class as "isotropic" with PUR's inputs. The branch does not prove PUR's identity, and its physical conclusion is reserved until PUR reports.
- RC-E (unconditioned complement cell; both slots uniform under (iv)): record unreadable by A1(b); included as the null class.

Conditional class, outside "ledger and D1-forced only": RC-A′, class A with the setting read as a condition on single-time current-slice records. S-L7's single-time access is a declared, chosen access, so RC-A′ can yield "isotropic conditional on declared access" and never "isotropic forced".

Pressure test (the favourable branch is "isotropic forced"): the proof must hold without E-iso and without terminality, keep every neighbour contribution in the complement, and survive S-L7's retention route (two consecutive reads held within (xv) and within S-C4a's budget). An RC-A refutation states whether it depends on reading class A as fixing both slices.

**A4. Which items carry isotropy (gem-finding node).** Question: given A3, what is the smallest conjunction of items under which JSB holds at the §5 layouts, and is each conjunct ledger, D1-forced or chosen? Candidates from the records: a declared visible slice (SM's companion realization takes the current field as visible; S-L7 calls the access undeclared), terminal registration SA-1(b), half-known supply SA-1(c), E-iso, SA-1(a′), the hypotheses of Theorem S, and the PREP-R budget (a cost of $2\log_2q$ bits per fully held cell, a price and not an exclusion). Check: for each conjunct, a proof that JSB holds with it (sufficiency) and an exhibited instance violating JSB without it (necessity), on the same layout. Verdict: "JSB ⇔ [conjunction]" on the stated class with each conjunct classified, or the precise remaining gap.

**Verdict of node A, in the four rows of §1.**

| Row | Recorded as |
|---|---|
| Definiteness | fixed background; not decided |
| Knowledge | isotropy per enumerated class (A2, A3) |
| Capability | reachable from ledger and D1-forced items, per class (A3); renewability deferred to B2 |
| Quantum uncertainty | not decided: a JSB that holds is of Spekkens type |

**Classical distinction (A).** An unrestricted classical HIR model admits meters sharp in both conjugate variables, so "JSB refuted" places the class concerned with ordinary classical HIR, a closed route for native complementarity in that class. "JSB established from ledger items" places the native classes with the epistemically restricted classical class (Spekkens; MECH-1 Prop. C(d)), which differs from unrestricted classical HIR and is still noncontextual. "JSB conditional on chosen items" closes the derivation route and states what H-ARCH would have to posit; such a posit is not proposed here and would be judged under §A.29.

### Node B. Stern–Gerlach: sequential incompatible reads

**Question.** With every preparation native (carrier by P2 selection under (iv); no supplied mixed carrier), does z then x then z restore randomness at the third read? "Restored" means $P(r_3=r_1)=1/q$ given that the middle read has $D=1$; "not restored" means $r_3=r_1$ with certainty; otherwise "partial", with the exact value. Each verdict is labelled either **native disturbance** (every meter from a class of A3 whose inputs are ledger or D1-forced) or **supplied-meter disturbance** (the unknown kick slot comes from SA-1(c) or another supplied meter preparation). The two labels are never merged.

**B0. Native definition of z and x.** Natively the carrier's conjugate pair is its current and previous slot, and reading the previous slot is reading the current slot one tick earlier. B0 defines z and x reads as choices of read time (tick parity of the read) or of read region with the always-on coupling (S-C1(a), S-L2), and states the three-read protocol in those terms. Check: exact algebra showing that three such reads are well defined on a §5 layout without E-iso. If B0 fails, B's verdicts are stated as conditional on SA-1(a′) and E-iso (A1-set), and that condition is carried into every B row.

**B1. The law per ready class.** By A2, restoration at the third read holds exactly when the middle meter's kick functional is unknown while its record functional is known. Check: exact derivation of the three-read law per class of A3 from the ticks of B0; postdiction of A1-law under SA-1 and of the OA-1 T-M target. Verdict per class, labelled as above. If A3 finds a native class with both slots known, B1 states for that class a sequential read at $D=1$ that leaves the earlier z value intact: a read without disturbance, which quantum theory excludes for every apparatus.

**B2. Renewability.** Given PUR's single-meter verdict (PUR-P G1(ii), the per-cell condition), is the meter class that gives restoration renewable over a sequence of reads under (iv) without SA-1(c)? Each restoring read consumes one meter with a known record functional and an unknown kick functional. Reuses RR-A, PREP-R, A1-kick closure. Check: paper argument; "renewable natively" needs an explicit layout and horizon, "excluded" a proof, otherwise "open" with the gap stated. Developed conditionally on PUR's verdict; its physical conclusion is reserved until PUR reports.

**B3. Repeatability.** Does z then z give $r_2=r_1$ with certainty for the classes of B1, and does the comparison of $r_1$ with $r_3$ need a record held longer than S-C4a allows? Check: exact algebra with the record carried by the free update, no E-iso. Verdict: holds / fails / holds only under a named chosen item.

**Connection to A.** B1 restates JSB per ready class as an observable three-read law; B2 asks whether the restoring class is natively renewable. B runs after A; if A1(b) fails, B is not run.

**Classical distinction (B).** Ordinary classical HIR with sharp meters gives "not restored"; the Spekkens toy (K7) gives "restored". A "restored" verdict with native disturbance distinguishes OI from unrestricted classical HIR but not from the epistricted class. "Not restored" for a native class that no ledger item excludes is a closed route: H-ARCH with unrestricted native ready classes predicts disturbance-free sequential reads. A "restored" verdict with supplied-meter disturbance restates A1-law.

### C. Wigner's friend: deferred

Deferred by owner decision. Its distinguishing step, Wigner's interference test on friend and system, needs an undo of the friend's record (OR-T) or a conjugate read of every carrier of it (OR-E), which F1 and F9 classify; S-L2, S-L3 and S-L6 exclude a subsystem undo in the linear instance, and the all-carrier read is node D's recoverability question. The extended form is a two-wing scenario under F5 and H-Bell, inside the inactive list. A successor plan may take it up if node D finds a discriminating spreading property.

### Node D (bounded, secondary). Information spreading, record persistence and recoverability

Runs after A and B, within the node budget of §9.

**D1. Spread of a branch difference.** Question: under the free linear rule, below recurrence (S-L6), does the minimal width of a region containing the branch difference $\varphi^t(\iota_\Sigma\delta)$ (S-C4a) grow with $t$, so that an observer of fixed width cannot perform OR-E on a dispersed record after a stated horizon, while a record remains recoverable to an observer whose region grows with it? Reuses S-L4, S-C4a, S-L6, F8, M-3.3 (cone). Check: exact bound on $\mathbb Z^d$ and on tori of side meeting S-L4's condition. Verdict: bound proved / counterexample / open.

**D2. Discriminating property.** A spreading result counts only if it separates the marker's record carriers from the particle's own path carriers by a stated property that is not capacity counting (closed by F8), for example the fan-out count of the record. By S-L1 and S-L5, the branch difference of the particle's own path spreads under the same linear rule as the record's, so the particle-interference control K9 is expected to close this route; the expectation is stated in advance and does not replace the check.

**Classical distinction (D).** The product form is common to quantum and HIR descriptions (F8), so D cannot discriminate quantum from classical. A property passing K9 and K10 would give a native account of persistence and non-erasability where the first unit has none; a property failing K9 is a closed route.

### Not nodes

- *Event exclusivity (F6).* Exclusive events with the observed weights turn on probability values, which belong to BORN-SEL.
- *Persistence beyond D.* Robust writes at $t_w\ge1$ are not constructed (RECF); a decision needs a construction outside paper scope.

## 7. Non-overlap with PUR and C-MENU

**PUR** (`pur-sourcing-914-20261205/PLAN.md` at `27657ed6`): PUR's §9 (lines 138–140) assigns the apparatus ready class, record formation, persistence, disturbance, Stern–Gerlach and Wigner's friend to H-ARCH. PUR's N1–N2 (lines 68–80) decide, by an equivalence, whether conditioning on an observer's configuration yields isotropic knowledge of the complement. Node A uses that verdict for RC-P2(E) and B2 and does not prove it; it does not test PJM, Proposition P or reversible transformations.

**C-MENU** (`cmenu-914-20261205/PLAN.md`, worktree `wt-lcm`): C-MENU decides which effect families are realizable (NR, lines 43–50) and their regime (criterion (S), line 54), including whether realizable reads are isotropic (N3(d), line 75). Node A uses C-MENU's N3(d) verdict on slice access where available and otherwise evaluates both branches; it computes no regime placement, POM, LP or T3 score and does not use criterion (S). C-MENU excludes the system–apparatus contact, record formation and persistence (line 114).

## 8. Controls and invariants

**Controls (§A.21).** Paper nodes use exact algebra. If the owner authorizes a bounded exact enumeration, every control below must be green before a verdict prints; the decision rules are preregistered, the numbers are not, and verdict text is generated from the measured values.

| Control | Kind | Requirement |
|---|---|---|
| K1 | exactness | integer arithmetic in $\mathbb Z_q$; every tick checked bijective and symplectic (AW-MR5, A1-C C8) |
| K2 | positive (trade-off present) | SA-1 half-known instrument reproduces A1-law's four rows exactly |
| K3 | countercontrol (reciprocity removed) | required: the copy-only variant (A1-C C3) gives a record without a kick, and the A2 equivalence fails there. Supplementary: for a non-symmetric coupling $F\neq F^{\mathsf T}$, the (⇒) proof of A2 must not go through; isotropy is not required to fail |
| K4 | sharp limit | both slots known reproduces A1-C C4's four pairwise distinguishable preparations |
| K5 | non-reproduction | $D$, $V$ and the three-read laws are computed by enumerating conditioned laws, never by evaluating the isotropy criterion under test |
| K6 | symmetry | exchanging carrier and meter in the reciprocal tick exchanges record and kick roles; computed $D,V$ transform accordingly |
| K7 | classical comparator | the Spekkens toy bit (CC4 of MR★) gives "restored" in B1's code and is reported as epistemically restricted classical |
| K8 | scope | no verdict on arm N; A1(a) transfers no verdict |
| K9 | node D, particle interference | the bound of D1 is evaluated on the particle's own path difference as well, and a property that excludes recombination of the unmarked paths is reported as non-discriminating |
| K10 | node D, positive | a single-carrier marker read by an adjacent observer comes out erasable; a criterion that reports it non-erasable is void |

Budget, if authorized: $q\in\{2,3\}$, at most $2^{16}$ configurations per layout, under ten minutes locally per case; larger cases go to CI only under their own authorization (§A.40).

**Invariant → checkpoint (§A.41).**

| Invariant asserted of the execution | Checkpoint that measures it |
|---|---|
| No premise is adopted; no knowledge-balance restriction is introduced | input-classification table at every node; RESULT lists each chosen item as chosen |
| No node runs without execution approval; no computation without its own authorization | RESULT cites the owner record approving execution, and the record for any enumeration |
| Decision rules unchanged after results | RESULT cites this PLAN's commit; a diff of §§4–6 against it is empty |
| Verdicts only over green controls | each computing node prints its control table before its verdict |
| A paper verdict rendered over a failed postdiction (A1-law, A1-C C4/C9, OA-1 T-M) is void | each node that names a postdiction records it as reproduced before its verdict |
| Setting and contact mechanism classified | the input table of every node has setting and contact rows |
| Native and supplied-meter disturbance kept apart | every B verdict carries its label |
| PUR-dependent conclusions reserved | RC-P2(E) and B2 carry "conditional on PUR N1–N2 / G1(ii)" until PUR's result exists |
| No overlap with C-MENU | no regime, POM, LP or T3 output appears in the RESULT |
| §A.34 directionality | A2's two directions carry separate statuses |
| Four distinctions reported separately | node A's verdict table has the four rows of §1 |
| Off-`main` support traced (§A.42 item 8) | RESULT carries an off-`main` table classifying each reference as provenance or support |
| Diff limited to the unit's directory | `git diff --stat` of the RESULT commit |
| Register (§A.32, §A.33) | added-lines scan for the prohibited phrase families and caps emphasis |

## 9. Stop rule, size and exclusions

**Stop.** Stop a node at its first decisive verdict or at a wall (computation not authorized, a new premise, or source access). If A1(b) fails, stop nodes A and B. A failure of A1(a) stops nothing. Stop the unit when A and B have verdicts and one further pass over the nodes yields no NEW finding, or after ten nodes including the fixed-point pass; node D runs within that budget and is limited to D1 and D2. One RESULT file of at most about 250 lines.

**Out of scope.** Probability values and the justification of (iv) (BORN-SEL); effect families, joint measurability and regimes (C-MENU); purification, PJM and reversible-group structure (PUR); suspended Bell mechanisms without a materially different physical candidate, H-Bell and local friendliness; Wigner's friend (deferred); contextuality demonstrations; finite-precision thresholds; quantum-dot candidates; general premise audits; tool development; the nonlinear arm N rule; continuous local value sets; a derivation of interference (M-4.1); review of the first unit's [A] items; the two `book/ch01-observation.md` passages the first unit flagged, which are for the owner.

## 10. Proposals for the owner

1. Execution approval for this plan: nodes A and B, and node D within the budget of §9.
2. If a paper node reaches a wall that a bounded exact enumeration would decide, that enumeration under the controls of §8, as its own authorization.
