# LINAFF-SEL-1 (#1049): evidence review, revision r2

**Revision r2.** Adds one hit to the §5 "neutrality" classification (re-review nit at `fa80f522`).
Nothing else changes.

**Revision r1.** Applies the independent plan review of the r0 files at `980b3f98` (verdict
REVISE): §4 (item 7), §5 (item 10) and the §3 order-6 row. The changes are listed in RESPONSE.md.

**Standing: WIP / UNVERIFIED. Paper-only planning record.** Source reading only. No computation,
search for examples, Lean build, manuscript edit, premise change or GitHub write was made. A5
remains a posit. This file reviews the record; it states no new result. The hand checks it mentions
are restatements of recorded algebra and are marked as such.

- **Authorization.** Owner decision, #1049 comment 7272955482 (amaybaum, 2026-11-30T08:28:40Z),
  quoting the owner: "#1049: investigate the physical selection of linear versus affine dynamics,
  building on existing results. ... Both are authorized as bounded, paper-only investigations, with
  Claude as writer and independent plan and result reviews. No new physical postulates,
  computational experiments, manuscript changes or automatic merges are authorized."
- **Branch and directory (designated).** `research/linaff-1049-20261130`;
  `verification/programmes/substratum/a5-linear-affine-20261104/linaff-sel-20261130/`.
- **Pin.** `main` = `bfb66ac35435cb89bcb898167a103d3132d641a9`. `Main:n`, `SM:n`, `Sub:n` are lines
  of `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md` at the pin.
- **Owner distinction applied throughout.** Three requirements are kept apart: *mathematical
  possibility* (does an affine rule with the stated properties exist), *physical selection* (does an
  independently justified principle exclude it), *operational realization* (can an embedded
  observer realize the interface at which the two differ).

**Support labels.** [K] kernel theorem on `main` (statement read, nothing built); [P] manuscript
statement at the pin; [P-main] paper derivation in a model-reviewed research record on `main`
(partially verified in the §A.46 item 4 sense; not established); [O] standard external result,
bibliographic record only.

***

## 1. What is established on `main` about linear versus affine

Nothing in this list is established in the §A.46 item 1 sense except the [K] items, for the
statements as proved. Every other item is a manuscript statement or a model-reviewed paper
derivation.

| # | Item | Layer | Verbatim source |
|---|---|---|---|
| E1 | A5 is a posit beyond the affine condition; the affine step comes from base-point independence | [P] | Main:738 (vii): "linearity of the substratum update (A5), a further restriction beyond the affine condition. The affine step uses base-point-independent first differences, which telescope to a constant plus an additive map" |
| E2 | S1 exists: affine, reversible, translation-commuting, center-free, no fixed point, not linearizable by a time-independent relabelling | [P] | SM:240: "Linearity (A5) is a further restriction imposed on the selected lattice model, not a consequence of center independence: on a ring of four sites over $\mathbb{Z}/5\mathbb{Z}$ the rule $x_i(t+1)=x_{i-1}(t)+x_{i+1}(t)+1-x_i(t-1)$ is reversible, commutes with translations, and is center-free and affine; it has no fixed point ... so no time-independent relabelling of the states makes this rule linear." |
| E3 | Amplitude-scale (affine relabelling) covariance does not yield the affine restriction | [P] | SM:96: "Affine relabelling covariance alone allows nonlinear rules."; Sub:272: "Affine covariance and base-point independence of first differences are distinct assumptions." |
| E4 | The warrant for the affine step is open; A5 is a stipulation | [P] | Sub:100: "Linearity imposes the additional zero-constant condition. The operational warrant for base-point independence remains open (§4)."; Sub:274: "A5 remains a stipulation for the selected linear branch." |
| E5 | The observer theory is rule-blind; the continuous path exists for every rule | [K] | `obsTheory_rule_independent` (SubstratumInterfaceAudit), `phase_ceiling_rule_independent` (FrozenSourcing), `driveQ_isContinuousPath` (SecondOrderDrive) |
| E6 | Additive rules fix 0; additive coarse variables admit no advective closure | [K] | `phi_fixes_zero` (StochasticInterface), `coarseCloses_nsmul` (HydroSourceAudit) |
| E7 | Linearizable by a time-independent bijection iff a fixed point exists iff β ∈ Im(I − L); for second-order translation-commuting rules the offset is uniform and removable by a static uniform shift iff b ∈ (κ − 2)ℤ/q | [P-main] | A5-LINEAR-AFFINE.md, Proposition B0.2 and Corollary B0.3 |
| E8 | Relational readouts cannot distinguish affine from linear, for every preparation and time | [P-main] | A5-LINEAR-AFFINE.md, R6 (Theorem 2.1) |
| E9 | At Main's absolute interface labelled one-step statistics differ for any nonzero offset | [P-main] | reassess-1049-20261125/REPORT-r5.md §2.2: "for any nonzero offset β, at every κ, the sharp preparation at the zero configuration gives Φ(0) = β ≠ 0 = L(0) at t = 1" |
| E10 | Eleven candidate selection principles and three A6 extensions fail as independent selectors | [P-main] | REPORT-r5 §1.2: "among the selection principles N1–N11, none selects b = 0 with an independent justification. N8 does so only at odd q, and N9/E1 relocates the assumption rather than deriving it. This is a finite search, not an impossibility result."; Q3 merge record (#1049 c.6721101398): "none of E1–E3 has an established independent justification as the extension of A6 to affine offsets within the reviewed scope" |
| E11 | Consumers of b = 0, classified; class (c) only at D5 (real lift, resonance), D7 and D12/K3 (q = 2 edges), D3/D16 under R-dyn | [P-main] | qbeta-trace-20261126/REPORT-r2.md §4: "Outcome: the first branch does not obtain; the second branch obtains. #1049 is not 'unnecessary in sense (1) at stated scope'." |
| E12 | On the real lift at α = 1/d, b_A1 ≠ 0 excludes every stationary probability law | [P-main] | complex-carrier-20261126/REPORT-r2.md, Proposition 4(b): "With b_A1 ≠ 0, no F_b-stationary probability measure exists on T at α = 1/d." and "This is the only place in this report where b = 0 is a necessary condition. It is the resonant uniform A1 locus of #1049 Q-β." |
| E13 | Excluding the null sector needs H-ZM, which no stated premise supplies | [P-main] | complex-carrier Proposition 5: "It is named **H-ZM** ... It is not adopted here." |
| E14 | No conserved function with compact sublevel sets exists on T at α = 1/d for any b; at b ≠ 0 the SM:811 energy is unspecified | [P-main] | hzm-energy-sourcing-20261126/REPORT-r3.md §7.2 (U1) and §7.3: "The residual choice is a treatment of the uniform sector. No stated premise within the searched scope selects one." |
| E15 | On SM Theorem 5's stated class the kinetic reading implies the dynamical reading, given SM:312's offset-free linear update; the dependence on b returns when an offset reaches the lift | [P-main] | theorem5-premise-ledger-20261126/REPORT-r3.md §7: "Under Φ-dyn, the dependence on b = 0 is carried by that branch premise, whose underlying bridge SM:232 records as unproved." |
| E16 | The stationarity condition L-SDS is not stated as a premise | [P-main] | theorem5-premise-ledger REPORT-r3.md §9 O2: "Whether any premise states L-SDS or SMD. None does in the §4 primary scope ... SM:290 and SM:298 record the stationary law and the Gaussian limit as open."; fslice-premise-sourcing-20261127/REPORT-r2.md §0: "L-SDS, TPC and SMD are open: they are not stated as results in the papers" |
| E17 | The lift is observer-level; its bridge to the substratum is unproved | [P] | SM:312: "its components are observer-level field values, not the $\mathbb{Z}/q\mathbb{Z}$ alphabet of the substratum"; SM:232: "But the map $\varphi\to L_{\rm obs}\to\Delta_g$ is not proved anywhere in this framework." |
| E18 | The stationary law is open; on a finite shell an invariant measure always exists | [P] | SM:298: "Whether one realized map supports both the structural chain and the required stationary law remains open."; SM:292: "a permutation of an invariant finite shell preserves its uniform ensemble measure even if the shell has many cycles"; SM:292: "The exact linear rule over $\mathbb Z/q\mathbb Z$ conserves $E$ below only modulo $q$" |
| E19 | The measure posit is stated on a finite representative | [P] | Main:738 (iv): "a maximal-entropy principle ("the maximal-entropy invariant measure compatible with the observer's records") on a finite representative" |
| E20 | Owner rulings Q1, Q2 | owner decision | #1049 c.6624263637: "Preserve Main's currently specified absolute interface as the formal baseline." and "Treat amplitude shifts as mathematical relabellings unless their physical gauge status is justified." |

***

## 2. The three acceptance outcomes of #1049: what earlier units advanced

**Outcome 1, physical selection.** Not reached. A5-LA tested N1–N11 against criteria (a)–(g); Q3
tested E1–E3 (E10). The two candidates that select b = 0 relocate the assumption (N8 to a
distinguished origin at odd q; N9/E1 to additive links). *Left open:* every tested candidate is
formulated on the finite carrier or at the substratum's A6 interface. No candidate formulated on
the observer-level real lift, where two of the residual loci of §4 lie (D5; E12/E15), has been
tested as a selector.

**Outcome 2, observable equivalence.** Advanced for a named interface. Relational readouts:
identity of laws (E8), which the owner records as a conditional alternative (E20). Absolute
interface: labelled statistics differ (E9); off resonance a static shift relates the rules as a
coordinate equivalence only (E7, E20). *Left open:* physical gauge status of amplitude shifts
(Q2); whether embedded-apparatus readouts are automatically relational (REPORT-r5 §7.6 V-7,
conjecture); partial visibility (A5-LA Proposition 2.6(c)).

**Outcome 3, scoped negative.** Advanced: E10, H-D (no derivation of A5 from bare OI on the record
searched), POSIT-MIN (vii)(c) (not forced by observation). The b-consumption trace (E11) and the
units A and C (E14, E15) narrow where a scoped negative bites. *Left open:* the D3/D16 node (Q4b,
Q4c), D5's energy reading, the q = 2 edges D7 and D12/K3, non-uniform offsets, composite q.

***

## 3. Recorded open obligations, ordered by dependence

Upstream first. "Decidable on paper" means decidable by reading and hand algebra within the
present authorization.

| Order | Obligation | Recorded at | Decidable on paper here? |
|---|---|---|---|
| 1 | Q-α: warrant for the affine step (base-point independence); owner decision POSIT-MIN D2 | REPORT-r5 §1.4, V-6; Sub:100 | no: owner decision; routed to #1169; and it is affine-versus-nonaffine, not linear-versus-affine |
| 2 | V-1: exact controls for A5-LA R2, R3, R6, R7 and Q4 N0–N1 | REPORT-r5 §7.6 | no: computation, not authorized |
| 3 | SM:232 bridge φ → L_obs (whether an offset reaches the lift) | E17; qbeta §7; unit A §7 | no: open manuscript obligation outside #1049; carried as a hypothesis |
| 4 | Q4b (rule or coupling stabilizer; linear or affine elements) and Q4c (A₁ resonance on the maintained branch) | qbeta §7; REPORT-r5 V-3 | no: owner readings; Q4c also needs 3 |
| 5 | Interface reading (Q1 baseline versus relational) and amplitude-gauge status (Q2) | E20 | no: owner decisions |
| 6 | Q-γ on the observer-level lift: is stationarity of the lift, the one lift-level condition on `main` that forces b_A1 = 0 (E12), entailed by a stated premise or independently justified, what does it select (on the lift: P_0 b = 0, equivalently a fixed point exists), and does the answer depend on the carrier reading? | E12, E13, E16; not posed as a selection question on `main` | yes: reading of stated premises plus hand algebra |
| 7 | H-ZM / zero-mode treatment and the SM:811 energy at b ≠ 0 | E13, E14 | partially; its source search was run by unit C and found none |
| 8 | V-7: embedded-apparatus readouts relational (operational realization) | REPORT-r5 §2.2 | not here: operational realization, and adjacent to O-ACC (#1653) |
| 9 | D7, D12/K3 (q = 2 edges); non-uniform offsets; composite q | qbeta §7 | finite-carrier items, not selection questions |

## 4. The earliest unresolved, scientifically meaningful physical-selection question

**Where b = 0 has non-coordinate content, listed separately.** The records do not place these on
one carrier, and none of them is merged with another here.
- **L-a, D5 (qbeta REPORT-r2 §3, §4).** The SM:811 energy-shell measure on the *single-component*
  real lift at resonance. qbeta §4 states it is "the resonance of the single-component lift, not
  Q4c's six-link A₁/H-b locus". Conditional on SM:232 (E17). Unit C (E14) shows that the
  dependence is the availability of an invariant uniform-sector constraint.
- **L-b, E12/E15.** The six-link carrier at μ = 1: no stationary law when b_A1 ≠ 0
  (complex-carrier Proposition 4(b)), and the return of b-dependence in Theorem 5's step P2e when an
  offset reaches the lift (unit A §7). Conditional on Q4c (A₁ resonant on the maintained branch) and
  on SM:232.
- **L-c, D3/D16 under R-dyn (qbeta §3).** On the *rule* carrier, not the lift. Q4b-dependent; the
  node is stopped there pending an owner reading.
- **L-d, D7 and D12/K3.** Finite-carrier edge cases at q = 2 (and N = 1 for D12/K3).

**Question (order 6).** On the observer-level real lift, is stationarity (existence of an invariant
probability law) entailed by a stated premise, or independently justified; what exactly does it
select there; and is the answer independent of the carrier reading?

**Why it is the earliest.**
- Orders 1–5 are not physical-selection questions that this unit can decide: 1 is upstream and
  routed elsewhere; 2 is computation; 3 is an unproved bridge outside #1049, which every lift-level
  result carries as a hypothesis; 4 and 5 are owner readings.
- The finite-carrier selection search is closed at its scope (E10). L-c waits on Q4b, an owner
  reading. L-d are finite-carrier edge cases where an invariant law always exists, so no
  stationarity-type principle can bear on them.
- L-a and L-b are separate loci on separate lifts (single-component; six-link at μ = 1). They share
  one feature: on each, the content of b is that the uniform (L-a) or A₁ (L-b) sector has no
  invariant law when the offset is nonzero (E12, E14). The question whether an invariant law on the
  lift is required, and on which carrier, therefore bears on each of them separately. L-b carries
  Q4c in addition, and the unit reports the two separately.
- `main` contains exactly one lift-level condition that forces b_A1 = 0: stationarity (E12). It is
  carried as a condition in unit A, F-SLICE-HZM (control C−3: "With b_A1 ≠ 0 at μ = 1 no stationary
  law exists") and the F-slice sourcing record, and is recorded as not stated (E16). Whether it is
  entailed, independently justified, a relocation, or representation-dependent has not been
  assessed.
- Order 7 depends on it for L-a. Orders 8–9 are operational realization or finite-carrier items.

**Position on the owner's three axes.** This is a physical-selection question. The mathematical
possibility is already settled (S1 exists, E2), and part of the implication is on `main` (E12).
Operational realization (order 8) is not addressed. Even a full answer concerns the lift only: it
says nothing about A5, the substratum rule or b = 0 on ℤ/q.

***

## 5. §A.19 internal novelty search

- **Scope.** `papers/*.md`, `book/*.md`, `verification/**/*.md` at the pin. Run
  2026-11-30T08:34Z with `git grep` (read-only).
- **Patterns and file counts.** "tadpole" 9; "invariant probability" 36; "stationary probability"
  3; "no stationary" 17; "stationarity" 74; "secular" 9; "bounded orbit" 0; "P-STAT" or "STAT-SEL"
  0; "treatment of zero modes" or "zero-mode treatment" 5 (SM:292 and records quoting it);
  "Fredholm" 0; "net charge" or "neutrality" 25 .md files (38 including other file types,
  per the plan review); "compact zero mode", "circle-valued", "R/qZ" or "noncompact" 13;
  "b_A1" 18.
- **Findings.**
  - The implication "stationary law on the lift at α = 1/d ⇒ b_A1 = 0" is on `main` (E12), for the
    uniform A₁ component on T. It is prior corpus.
  - Stationarity is used as a carried condition (unit A, F-SLICE-HZM, F-slice sourcing) and
    recorded as not stated (E16). The "tadpole" hits in the A5 records name the analogy (A5-LA B0.3
    reading); the other hits are SM gauge-sector usages unrelated to offsets.
  - All 13 "noncompact" hits concern noncompact energy shells (SM:292 and records quoting it,
    including the W1-1 records); none compares a compact (torus or finite) and a noncompact
    (covering) reading of the uniform mode.
  - No record found evaluates stationarity as a selection principle for b against criteria (a)–(g),
    states the general form "invariant probability law ⇔ offset orthogonal to Ker(A − 2I)" for
    non-uniform offsets, or tests the selection's dependence on the carrier reading.
- **The "neutrality" / "net charge" hits, classified (r1; context lines read).** Every .md hit is
  one of the following: P versus NP neutrality (book ch14 and FULL mirror, Computation §5.2, README,
  and the a1exit sweep records quoting README:82); ν_L neutrality fixing hypercharge normalization
  (book ch05:187, appendix-b:277 and FULL mirrors; pr982 book report); cardinality neutrality
  (a1exit-deletion PREREG); ground-neutrality (Methodology:269); and target-, route- or downstream-
  neutrality of definitions (OA-2, OA-3, kinf-2, opact-1, track-b act-03, law-lift PLAN); and
  reviewer neutrality ("Neutrality", unified-ledger-20261114 REVIEW-r1:372; that directory's
  LEDGER-r9:514 is P versus NP). None maps
  a scalar or uniform offset to a gauge-sector source. The non-.md hits were not read.
- **Further patterns for E-4, counted but not yet classified.** "background charge" 0; "source
  term" 6+ files (including qbeta and O-ACC records); "constant source" 3; "uniform source" 4
  (including A5-LA); "Gauss law" 4 (GR, ch07, FULL, one audit PREREG). These are classified at the
  start of Q-E (PLAN §3), before E-4 is assessed. Until then, E-4's novelty claim covers only the
  patterns searched.
- **Limits.** A text search; hits were read only where listed. Absence of a pattern does not
  establish absence of the idea under other wording.

## 6. External literature (bibliographic records only)

Each source is used only for the statement named beside it. No full text was read.

| Topic | Source | Statement used |
|---|---|---|
| Linear CA over finite rings | Martin, Odlyzko, Wolfram, Commun. Math. Phys. 93 (1984) 219–258 | global structure of additive CA follows from the algebra of their polynomials |
| Linear CA over ℤ_m | Itô, Ôsato, Nasu, J. Comput. Syst. Sci. 27 (1983) 125–140 | an invertibility criterion for linear CA over ℤ_m |
| Second-order reversibility | Toffoli, Margolus, Physica D 45 (1990) 229–253 | second-order CA are reversible whatever the local function (the second-order technique) |
| Gauge symmetry of CA | Arrighi, Di Molfetta, Eon, arXiv:1802.07644; superseded by "Gauge-invariance in cellular automata", arXiv:2004.03656 | a gauging procedure turns a reversible CA into a gauge-invariant one |
| Reversible QCA | Schumacher, Werner, arXiv:quant-ph/0405174 | construction methods include quantizations of reversible classical CA and Clifford transformations on finite Weyl systems |
| Clifford QCA | arXiv:0804.4447 | Clifford QCA are induced by symplectic CA in phase space |
| Nonlinear QM | Weinberg, Ann. Phys. 194 (1989) 336 | a nonlinear generalization of QM proposed for precision tests |
| Signalling | Gisin, Phys. Lett. A 143 (1990) 1 | Weinberg's nonlinear model permits signalling between spacelike-separated parties |
| Signalling | Polchinski, Phys. Rev. Lett. 66 (1991) 397 | Weinberg's nonlinear QM leads either to EPR communication or to communication between branches |
| Linearity of quantum maps | Jordan, Phys. Rev. A 73 (2006) 022101 | maps of density matrices are linear for a system whose dynamics does not depend on anything outside it, while it may be part of a larger system |

**Bearing on #1049.** The quantum-linearity results concern the linearity of the evolution of
states (density matrices). In OI that linearity is supplied for every rule by the Koopman operator
and the continuous path (E5; A5-LA N3), so these results do not bear on the offset b of the
microscopic rule; they bound only a different, state-level nonlinearity. The CA results treat
additive and affine CA together or the gauging of reversible CA; none found selects b = 0. The
Clifford record is a comparator for symplectic (linear) phase-space dynamics only; no statement
about offsets is taken from it. One search for an "affine versus linear" quantum walk or QCA
selection result returned none; this is not evidence that none exists. [O] facts the plan uses
(nonexistence of translation-invariant probability measures on ℝ^k; the range of a real symmetric
matrix is the orthogonal complement of its kernel; invariance of Haar measure under continuous
automorphisms and translations of a compact group; Krylov–Bogolyubov averaging) are textbook
results and are cited as such.

## 7. Conflicts with the planning record

1. **#1049 body framing.** The body opens: "Amplitude-scale gauge invariance restricts OI's
   microscopic update to affine dynamics, but does not by itself force linearity." At the pin, SM:96,
   Sub:272 and Main:738 (vii) derive the affine restriction from base-point independence of first
   differences and state that affine relabelling covariance alone allows nonlinear rules (E1, E3).
   REPORT-r5 §6 item 3 recorded the same variance for OA-1's wording. The body is a planning
   record; editing it is an owner or maintenance matter, not this unit's.
2. **Planning block.** The *Authorization* and *Designated writers* entries list units A and C of
   2026-11-26 only; this unit's authorization is recorded in comment 7272955482 and not in the
   block. The *Status source* entry names qbeta REPORT-r2 and REPORT-r5, not the landed unit A and C
   records. Neither entry is altered here.
3. No conflict found between comment 7272955482 and the designated branch and directory.

## 8. Overlap boundaries

- **#1059 (BORN-SEL).** The plan asks whether *some* invariant probability law exists on the lift.
  It does not ask which measure is selected, the Born exponent or typicality, and it does not test
  ledger (iv).
- **#1653 (O-ACC successor).** The plan does not treat readout channels, value channels or
  operational access.
- **#1169 / POSIT-MIN D2.** Q-α is not addressed.
