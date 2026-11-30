# AOP-KIN under #914: evidence for the plan

Drafting snapshot `D`: `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`. Kernel identifiers were confirmed present by name in `verification/lean-mathlib/OIBridge/` at `D`; no Lean build was run. Nothing here is a result; it is what the plan builds on and how each item is held.

## 1. Prior units this plan builds on

**OI-AOP-1 (#1641), unit AOP-QDIST-1.** Branch `research/aop-qdist-1641-20261130`, guiding draft PR #1665 (open, unmerged at drafting), head `354be70ea3d065db34787f4a7a910fb1fbed6ffd`; files under `verification/audits/foundations/aop-qdist-1641-20261130/`, not on `main`.
- Owner record [#914 c.7278823197](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7278823197) (`amaybaum`, 2026-11-30), item 6: "Accept the result at `354be70e`, provided independent review has accepted that exact revision. Preserve its INCONCLUSIVE verdict." No review record of that exact revision was found on PR #1665 or #1641 at drafting; the acceptance is therefore recorded as conditional.
- Reported result, as stated in its REPORT: INCONCLUSIVE under both R-PROD and R-FREE, at M-GNC (Q3, route (c) not met); C-FG DISTINGUISHES-BUT-ASSUMED under R-PROD, conditional on R-LOC; every single-system operational candidate DOES-NOT-DISTINGUISH through node 0 (the Beltrametti–Bugajski member); C-E, C-F and C-D2 DOES-NOT-DISTINGUISH without a Q3 answer; leads L1–L4.
- **Use here: named premise P-AOP1, conditional, off `main`.** It is used for three things only, none of which carries a verdict: (a) to exclude its noncontextuality-family conditions from this list as classicality criteria; (b) the node-0 guard (quantum operational kinematics is compatible with a classical ontic model), which is re-derivable from Harrigan and Spekkens (2010) and is cited to them; (c) control X-EQ, whose known answer is re-read from the source text (arXiv:1011.6451v3, Introduction) at execution. If OI-AOP-1 lands on `main` before the REPORT, P-AOP1 is reclassified in the REPORT's trace table, with any difference from `354be70e` stated. If it is revised or withdrawn, every P-AOP1 citation is re-checked (PLAN §9).

**BSM-2 (#1059).** Branch `research/bsm2-1059-20261130`, head `0680073bc963968ea0eb0c1dec80a2d17bc3c0e9`, plan only, not on `main`. Provenance only: the physical-first ordering (PM-0 before mathematics), the independence test I-1 to I-4 and the score order NOT-INDEPENDENT / NOT-SELECTING / INDEPENDENT-UNLINKED / LINKED are adapted from its plan §2.3–§2.4. No BSM-2 result is used. Its subject (the probability law, the Haar selector) is outside this unit.

**RECFORM-1 and RECFORM-2 (#914).** Branches `research/recform-914-20261130` (`9ee5726e`) and `research/recform2-914-20261130` (`6796a9c3`), not on `main`. Read for overlap; none found. They concern record formation under target-independent initial laws, not kinematics. Not cited as support.

**BSM-1 (#1059).** On `main` (`verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/`). Not used; listed as a preserved result that no dossier may contradict (PLAN §7).

## 2. OI facts O-1 to O-9 (on `main` at `D`)

| ID | Statement | Record | Layer |
|---|---|---|---|
| O-1 | The finite-capacity clause makes each visible configuration space finite | Main:48 (Lemma 1) | paper, on `main` |
| O-2 | $S\iff D\iff Q_{\rm fb}$ at the finite observable-law level; every finite table has a finite reversible realization | Main:558; `finite_horizon_equivalence`, `S_imp_D`, `D_imp_Qfb`, `Qfb_imp_S` | kernel |
| O-3 | No fixed finite carrier reproduces a qubit's continuum prepare-and-measure theory exactly | Main:570 (elementary half proved, unboundedness imported) | paper plus literature |
| O-4 | The stated access generates `permTheory`: no quarter phase, no dense control; the substratum's stated interventions do not supply full reversible control | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` (FrozenSourcing); `substratumGen_not_control` (StructuralClosure, two-state carrier); #914 rows 8, 9 | kernel |
| O-5 | Within complex matrix kinematics taken as given, exact finite operational QM iff five conditions, each independent; completions with the same data agree up to unitary gauge and one global transpose | Main:574, :594; `exactAll_iff_physical_general`, `five_way_minimality`, `oi_alone_not_qm`, `general_characterization`, `sameData_unitary_or_transpose` | kernel, conditional on the kinematics |
| O-6 | Graph causal cones; kinematic locality does not by itself give local tomography or one tensor-product instrument category | Main:220, :664 | paper |
| O-7 | Canonical predictive quotient: substratum-level existence ingredient toward purification; CDP's uniqueness is strictly stronger and completions are not unique as wholes | Main:634–636 (`fiber_freedom` certified) | paper with certified clauses |
| O-8 | Adopted Bell branch: ontic parameter dependence with operational no-signalling | Main:420, :574 | paper |
| O-9 | K chain: a boundary-transitive body is a ball (TRB-1); composite interface with local tomography as its one premise field (COMP-1); native gate gives $d\in\{1,3\}$ and $d=3$ when entangling, with the classical gate of two intervals satisfying every hypothesis but the entangling clause (DIM-1); relative form through the available family (K1-BRIDGE). Every premise unsourced; #914 row 4 status C | `three_of_nativeGate`, `dim_of_nativeGate`, `not_entangling_one` (CompositeDimension); `three_of_nativeGateOf` (K1Bridge); `invariant_inner_product` (InvariantInnerProduct); `relStrictConvex_of_supporting_singleton` (KInfFoundations); `lorentz_of_available` (OrbitGeneration); result notes under `verification/programmes/oi-qm/reconstruction/round-*/result.md` | kernel, conditional |

Posit-ledger items read (Main:738): (iii) REV; (vi) spatial isotropy E4; (vii) linearity A5; (viii) site factorization; (x) nearest-neighbour range. (C1) non-zero coupling: Main:74.

## 3. Framework-premise readings at `D` (not decided here)

- **FP-1 convexity.** Mixing by an independent random choice of preparation is available to an embedded observer whenever the choice device is accessible; read at execution against the native preparation obligations (#914 row 20, O-INS, open).
- **FP-2 finite dimension.** Holds at every fixed finite interface (O-1). For a completion beyond a fixed carrier, retention of finite predictive dimension is open (Main:364, :574).
- **FP-3 composition.** Composite interfaces of disjoint visible regions are native (Main:664), relative to site factorization (Main:738 item (viii), FACT-PHYS). That the composite is a system of the same theory is not established.
- **FP-4 no-restriction.** Not supplied: Main:574's six rules impose no such closure. A mathematically convenient premise.
- **FP-5 causality.** Read at execution.

## 4. Restatement baseline (for the productivity test, PLAN §8)

At `D` the corpus states: complex matrix kinematics is taken as given and its derivation from operational premises is open (Main:364, :574); bare finite OI does not select QM (O-5); the stated access supplies no dense control or phase (O-4); local tomography is not given by kinematic locality (O-6); purification has a substratum existence ingredient only (O-7); the K chain selects $d=3$ from unsourced premises (O-9); a complex structure is sourced conditionally on the real lift and is nonlocal (COMPLEX-CARRIER-1, below). A Q1, Q3 or Q4 classification strictly stronger than these is what the productivity test asks for.

**COMPLEX-CARRIER-1** (`verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/`, on `main`; accountable Issue #1217). REPORT-r2 is marked "WIP / UNVERIFIED", a model-written paper derivation; PRESERVATION.md records an independent model review (ACCEPT WITH NITS) and the owner's preservation decision (#1169 c.7187418279): "Do not promote the conditional sourcing of complex structure into an unconditional derivation from the fundamental substratum." Its summary: on the torus, a complex structure commuting with the update and tamed by the symplectic form exists iff the energy is positive definite, and is then unique; no site-local such structure exists for $\alpha\ne0$; identification with the carrier used downstream needs a separate bridge premise H-PF. Held here as REC-UNVERIFIED (§A.46 items 4 and 7): usable for PK-SYM's Q4 reading and the K-SYM reading control, never as an established premise.

## 5. Literature (classified; leads, not adopted premises)

Marking: **[R]** bibliographic record confirmed in OI-AOP-1's EVIDENCE §5 (off `main`); **[M]** cited from memory, not re-checked at drafting; its record and every statement used are confirmed against the text before use at execution, and a statement that cannot be confirmed is not used. Column "Presupposes" names structure OI would have to derive or supply.

| Source | Axiom or principle | Physically motivated vs mathematically convenient | Presupposes | Use |
|---|---|---|---|---|
| Hardy, quant-ph/0101012 (2001) [R] | (1) probabilities as limiting frequencies | physical (observational) | — | FP-1, J-MIX comparison |
| | (2) simplicity: $K$ minimal given the others | mathematical convenience | $K=K(N)$ | X-SIMP |
| | (3) subspaces | weakly physical (embedding-independence) | subsystem notion | PK-SUBS |
| | (4) composites: $N_{AB}=N_AN_B$, $K_{AB}=K_AK_B$ | physical (local experimentation) | FP-3 | PK-LOC |
| | (5) continuity of reversible transformations between pure states | physical (continuity, information conservation); the axiom separating classical theory | FP-2, a reversible group | PK-CONT |
| Chiribella, D'Ariano, Perinotti, PRA 84, 012311 (2011) [R] | causality; perfect distinguishability; ideal compression; local distinguishability; pure conditioning; purification | informational; purification motivated as conservation of information, which the authors state as equivalent to a reversible-simulation statement (OI-AOP-1 A-5) | operational-probabilistic circuits, FP-2, FP-3 | PK-PUR, X-EQ |
| Masanes, Müller, NJP 13, 063001 (2011) [R] | finiteness; local tomography; equivalence of subspaces; symmetry (continuous reversibility); all measurements allowed | the last mathematically convenient (FP-4); the others physically motivated in varying degree | FP-2, FP-3, FP-4 | K-MM; PK-LOC, PK-SUBS, PK-CONT |
| Barrett, PRA 75, 032304 (2007) [R] | GPT framework; boxworld; local tomography in classical and quantum theory | framework | convexity, FP-2, FP-3 | boxworld control; PK-LOC cells |
| Dakić, Brukner, arXiv:0911.0695 (2009) [M] | information capacity of an elementary system; locality (local tomography); reversibility and continuity; existence of entangling interaction | physical (informational) | elementary-system notion, FP-2 | PK-INFO, PK-ENT; ball dimension 3 |
| Masanes, Müller, Augusiak, Pérez-García, PNAS 110, 16373 (2013) [M] | existence of an information unit | informational | FP-2, FP-3 | PK-INFO |
| Höhn, Quantum 1, 38 (2017) [M] | rules on information acquisition | informational | an observer–system information measure | PK-INFO |
| Brukner, Zeilinger (information invariance; elementary system carries one bit) [M] | finiteness of information | informational | an information measure | PK-INFO |
| Müller, Ududec, PRL 108, 130401 (2012) [M] | bit symmetry from reversible computation implies self-duality | physical (reversible computation) | FP-2, a reversible group | PK-BIT |
| Barnum, Wilce (convex operational theories; homogeneity and self-duality give Euclidean Jordan algebras via Koecher–Vinberg) [M]; Barnum, Müller, Ududec, NJP 16, 123029 (2014) [M] | homogeneity, self-duality; no higher-order interference; observability of energy | largely mathematical (homogeneity, self-duality); partly physical (energy observability) | FP-2, cone structure | PK-BIT co-premises; field countervalues |
| Wootters, in *Complexity, Entropy and the Physics of Information* (1990) [M]; Hardy, Wootters, Found. Phys. 42, 454 (2012) [M] | real QM fails local tomography (bilocal tomography) | — | Hilbert-space comparators | control cells (real QM) |
| Gross, Müller, Colbeck, Dahlsten, PRL 104, 080402 (2010) [M] | reversible dynamics in boxworld are trivial (local operations and permutations) | — | GPT framework | control cells (boxworld) |
| Müller, Masanes, NJP 15, 053040 (2013) [M] | Bloch-ball dimension tied to spatial dimension through direction encoding and interaction | physical (spatial rotations) | space dimension, rotation group | PK-SPACE |
| Garner, Müller, Dahlsten, Proc. R. Soc. A 473, 20170596 (2017) [M] | relativity of simultaneity on an interferometer gives the complex or quaternionic qubit | physical (special relativity) | interferometric setting, Lorentz action | PK-REL |
| Renou et al., Nature 600, 625 (2021) [M]; Chen et al., PRL 128, 040403 (2022) [M]; Li et al., PRL 128, 040402 (2022) [M] | real QM with independent sources is excluded by network correlations; experiments report the violation | physical (source independence) with observation | Hilbert-space QM as the comparison class | PK-NET; Q3e comparison-class rule |
| Stueckelberg, Helv. Phys. Acta 33, 727 (1960) [M]; Baez, Found. Phys. 42, 819 (2012) [M] | real QM needs a complex structure for uncertainty relations; division-algebra alternatives | partly physical | Hilbert-space comparators | PK-SYM context; quaternionic control |
| Plávala, Phys. Rep. 1033 (2023) [M]; Janotta, Hinrichsen, J. Phys. A 47, 323001 (2014) [M] | GPT framework reviews | framework | convexity, FP-2, often FP-4 | FP premises |
| Harrigan, Spekkens, Found. Phys. 40, 125 (2010) [R]; Beltrametti, Bugajski, J. Phys. A 28, 3329 (1995) [R] | ψ-complete classical model of quantum statistics | — | ontological-models framework | node-0 guard |
| Spekkens, PRA 75, 032110 (2007) [R]; Disilvestro, Markham, PRA 95, 052324 (2017) [R] | toy theory; purification in the toy theory | — | — | control cells (Spekkens toy) |
| Spekkens noncontextuality papers [R] | classicality criterion | — | ontological models | excluded (OI-AOP-1's domain) |

**Which axioms presuppose structure OI must derive.** FP-2 at the completion level (Main:364); FP-3 (site factorization and a composite of the same theory); FP-4 (no OI rule supplies it); a continuous reversible group (O-4 shows the present access does not supply one); an information measure on elementary systems (O-1 supplies finiteness per interface only); space dimension and rotation action (posits (vi) and (x)); a Lorentz action (not on `main` as a kinematic principle; OG-1's `lorentz_of_available` is a cone inequality on the 3-ball).

## 6. §A.42 item 8 trace of the plan's references

| Reference | Location | Use in the plan | Class |
|---|---|---|---|
| #914 c.7282543616 | Issue comment | planning authorization, quoted | provenance (owner record quoted with author and time) |
| #914 c.7278823197 | Issue comment | owner's physical-first ordering; OI-AOP-1 acceptance condition | provenance (quoted) |
| #1169 c.7187418279 | Issue comment, quoted in COMPLEX-CARRIER-1 PRESERVATION.md on `main` | restriction on PK-SYM's reading | support on `main` (the quotation is on `main`) |
| OI-AOP-1: #1641, PR #1665, `354be70e` | off `main` | P-AOP1: exclusion of noncontextuality conditions, node-0 guard, X-EQ known answer | named conditional; no verdict rests on it; the node-0 guard is cited to published sources and X-EQ is re-read from the source text |
| BSM-2: `research/bsm2-1059-20261130`, `0680073b` | off `main` | adapted method text | provenance |
| RECFORM-1 `9ee5726e`, RECFORM-2 `6796a9c3` | off `main` | overlap check only | provenance |
| `D` = `dac20314` | `main` | pin | support on `main` |
| Main lines, kernel identifiers, K-chain result notes, COMPLEX-CARRIER-1, BSM-1, PROGRAMME §3.12 | `main` at `D` | O-1 to O-9, controls K-DIM, K-BALL, K-FIN, K-REP, K-SYM | support on `main`; COMPLEX-CARRIER-1 at REC-UNVERIFIED |
| #914 rows 4–9, 12, 16, 18, 20; #1059; #1217; #1641 | Issues | goal link and mapping | provenance; status read from records on `main` |
| Literature | external | Q1–Q3e and control cells | external, to be confirmed as marked |

No content a claim of this plan needs is held only off `main`: the plan makes no claim, and the off-`main` items are provenance or a named conditional premise that no verdict may use.
