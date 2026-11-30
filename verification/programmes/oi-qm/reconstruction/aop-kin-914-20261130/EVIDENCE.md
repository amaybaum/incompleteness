# AOP-KIN under #914: evidence for the plan (rev1)

Drafting snapshot `D`: `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. `Main:n` is a line of `papers/Main.md` at `D`. Kernel identifiers were confirmed present by name in `verification/lean-mathlib/OIBridge/` at `D`; no Lean build was run. Nothing here is a result; it is what the plan builds on and how each item is held.

## 1. Prior units this plan builds on

**OI-AOP-1 (#1641), unit AOP-QDIST-1.** Branch `research/aop-qdist-1641-20261130`, guiding draft PR #1665 (open, unmerged at drafting), head `354be70ea3d065db34787f4a7a910fb1fbed6ffd`; files under `verification/audits/foundations/aop-qdist-1641-20261130/`, not on `main`.
- Owner record [#914 c.7278823197](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7278823197) (`amaybaum`, 2026-11-30), item 6: "Accept the result at `354be70e`, provided independent review has accepted that exact revision. Preserve its INCONCLUSIVE verdict." No review record of that exact revision was found on PR #1665 or #1641 at drafting; the acceptance is recorded as conditional.
- Reported result, as stated in its REPORT: INCONCLUSIVE under both R-PROD and R-FREE, at M-GNC (Q3, route (c) not met); C-FG DISTINGUISHES-BUT-ASSUMED under R-PROD, conditional on R-LOC; every single-system operational candidate DOES-NOT-DISTINGUISH through node 0 (the Beltrametti–Bugajski member); C-E, C-F and C-D2 DOES-NOT-DISTINGUISH without a Q3 answer; leads L1–L4.
- **Use here: named premise P-AOP1, conditional, off `main`,** for two things only, neither carrying a verdict: (a) excluding its noncontextuality-family conditions from this list as classicality criteria; (b) the scope boundary of PLAN "Scope and boundaries". The ontic guard ("selection is operational") is cited to Harrigan and Spekkens (2010) and Beltrametti and Bugajski (1995), not to P-AOP1. Control X-EQ's known answer is the source sentence of arXiv:1011.6451v3 alone. If OI-AOP-1 lands on `main` before the REPORT, P-AOP1 is reclassified in the REPORT's trace table, with any difference from `354be70e` stated; if it is revised or withdrawn, every P-AOP1 citation is re-checked (PLAN §9).

**BSM-2 (#1059).** Branch `research/bsm2-1059-20261130`, head `0680073bc963968ea0eb0c1dec80a2d17bc3c0e9`, plan only, not on `main`. Provenance only: the physical-meaning-first ordering and the independence clauses I-1 to I-4 are adapted from its plan §2.3. No BSM-2 result is used.

**RECFORM-1 and RECFORM-2 (#914).** Branches `research/recform-914-20261130` (`9ee5726e`) and `research/recform2-914-20261130` (`6796a9c3`), not on `main`. Read for overlap; none found. Not cited as support.

**BSM-1 (#1059).** On `main` (`verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/`). Not used; a preserved result that no dossier may contradict (PLAN §7).

## 2. OI facts O-1 to O-9 (on `main` at `D`)

| ID | Statement | Record | Layer |
|---|---|---|---|
| O-1 | The finite-capacity clause makes each visible configuration space finite | Main:48 (Lemma 1) | paper |
| O-2 | $S\iff D\iff Q_{\rm fb}$ at the finite observable-law level; every finite table has a finite reversible realization | Main:558; `finite_horizon_equivalence`, `S_imp_D`, `D_imp_Qfb`, `Qfb_imp_S` | kernel |
| O-3 | No fixed finite ontic carrier reproduces a qubit's continuum prepare-and-measure theory exactly (a nonnegative-rank statement about ontic models, not about the induced state space) | Main:570 (elementary half proved, unboundedness imported) | paper plus literature |
| O-4 | The stated access generates `permTheory`: no quarter phase, no dense control; the substratum's stated interventions do not supply full reversible control | `permTheory_phase_ceiling`, `permTheory_dense_ceiling`, `frozen_sourcing_verdict` (FrozenSourcing); `substratumGen_not_control` (StructuralClosure, two-state carrier); #914 rows 8, 9 | kernel |
| O-5 | Within complex matrix kinematics taken as given, exact finite operational QM iff five conditions, each independent; completions with the same data agree up to unitary gauge and one global transpose | Main:574, :594; `exactAll_iff_physical_general`, `five_way_minimality`, `oi_alone_not_qm`, `general_characterization`, `sameData_unitary_or_transpose` | kernel, conditional on the kinematics |
| O-6 | Graph causal cones; kinematic locality does not by itself give local tomography or one tensor-product instrument category | Main:220, :664 | paper |
| O-7 | Canonical predictive quotient: a substratum-level existence ingredient toward purification; CDP's uniqueness is strictly stronger and completions are not unique as wholes | Main:634–636; the fibre-freedom clause is certified by the finite probe `fiber_freedom` in `papers/oi_lattice_code/foundations/purification_probes.py`, not by a kernel theorem | paper with exhaustive finite checks |
| O-8 | Adopted Bell branch: ontic parameter dependence with operational no-signalling | Main:420, :574 | paper |
| O-9 | K chain, every premise unsourced (#914 row 4, status C); details below | result notes under `verification/programmes/oi-qm/reconstruction/round-*/result.md` | kernel, conditional |

**O-9 in detail (co-premise accounting for the kernel selectors).**
- TRB-1: a compact convex body with interior, boundary-transitive under body-preserving affine automorphisms, is the ball of its invariant inner product (`invariant_inner_product`, InvariantInnerProduct; TransitiveBody).
- COMP-1: a composite interface whose one premise field is local tomography (`LocallyTomographic`, CompositeInterface).
- DIM-1: `three_of_nativeGate` (CompositeDimension.lean:2748) has hypotheses `IsNot (eball d) z N`, `NativeGate (eball d) z N G` and `Entangling (eball d) G`, on the carrier `W d` (CompositeDimension.lean:97, the $(d+1)\times(d+1)$ bilinear carrier that encodes local tomography). `NativeGate` (line 218) has the fields `frame` (the classical controlled-NOT on the four product corner states), `posFwd` and `posInv` (images of product states lie in `maxCone`), `relT` and `relC`. `maxCone` (lines 185–186) is the cone nonnegative on every product of two effects of the body, with `IsEffectOn` ranging over all affine effects: the full effect set (FP-4). `IsNot` (line 210) is a unit corner axis and a body-preserving linear involution flipping it. The classical gate of two intervals (`cnot1Fun`) satisfies every hypothesis except `Entangling` (`not_entangling_one`).
- RELC-SELECT-1: `three_of_ctrlGate` (RelcSelectBlock.lean:753) gives $d=3$ from `CtrlGate`, which is `NativeGate` without `relT`; `dim_of_ctrlGate` gives $d\in\{1,3\}$.
- K1-BRIDGE: `three_of_nativeGateOf` restates the positivity clauses relative to an available family, under OG-1's four named hypotheses.
- OG-1: `lorentz_of_available` reaches `NativeGateBall.lorentz_of_effects`, a cone inequality on the 3-ball; it is not a relativity principle.

Posit-ledger items read (Main:738): (iii) REV; (vi) spatial isotropy E4; (vii) linearity A5; (viii) site factorization; (x) nearest-neighbour range on the simple-cubic graph (a finite native symmetry group). (C1) non-zero coupling: Main:74.

## 3. Readings of the co-premises at `D` (inputs to their Q4; not decided here)

- **FP-1.** Mixing by an independent random choice of preparation is available whenever the choice device is accessible; read against the native preparation obligations (#914 row 20, O-INS, open). FP-1 makes operational transformations affine; this is not substratum linearity A5.
- **FP-2.** Holds at every fixed finite interface (O-1). For a completion beyond a fixed carrier, retention of finite predictive dimension is open (Main:364, :574).
- **FP-3.** Composite interfaces of disjoint visible regions are native (Main:664), relative to site factorization (item (viii), FACT-PHYS). That the composite is a system of the same theory is not established.
- **FP-4.** Not supplied: Main:574's six rules impose no such closure. The DIM-1 path uses it through `maxCone`.
- **FP-5.** Read at execution.
- **CP-NOT, CP-FRAME, CP-RELC.** Kernel premises of DIM-1 and RELC-SELECT-1, unsourced (#914 row 4).

## 4. Restatement baseline (for the productivity test, PLAN §8)

At `D` the corpus states: complex matrix kinematics is taken as given and its derivation from operational premises is open (Main:364, :574); bare finite OI does not select QM (O-5); the stated access supplies no dense control or phase (O-4); local tomography is not given by kinematic locality (O-6); purification has a substratum existence ingredient only (O-7); the K chain selects $d=3$ from unsourced premises, including the full effect set (O-9); a complex structure is sourced conditionally on the real lift and is nonlocal (COMPLEX-CARRIER-1). A Q1, Q3 or Q4 classification strictly stronger than these is what the productivity test asks for.

**COMPLEX-CARRIER-1** (`verification/programmes/oi-qm/reconstruction/complex-carrier-20261126/`, on `main`; accountable Issue #1217). REPORT-r2 is marked "WIP / UNVERIFIED", a model-written paper derivation; PRESERVATION.md records an independent model review (ACCEPT WITH NITS) and the owner's preservation decision (#1169 c.7187418279): "Do not promote the conditional sourcing of complex structure into an unconditional derivation from the fundamental substratum." Its summary: on the torus, a complex structure commuting with the update and tamed by the symplectic form exists iff the energy is positive definite, and is then unique; no site-local such structure exists for $\alpha\ne0$; identification with the carrier used downstream needs a separate bridge premise H-PF. Held as REC-UNVERIFIED (§A.46 items 4 and 7): usable for PK-SYM's Q4 reading and the K-SYM reading check, which cannot void a verdict; never an established premise.

**E-NET** (evidence for Q3e on KF-C; comparison class: Hilbert-space QM with the product rule for independent sources). Renou et al. (2021) show that real-Hilbert-space QM with that rule cannot reproduce certain network correlations that complex QM produces; Chen et al. (2022) and Li et al. (2022) report experiments with the complex-QM correlations. Source independence itself is satisfied by real QM as a principle; the evidence bears on the field only within the stated class.

## 5. Literature (classified; leads, not adopted premises)

Marking: **[R]** bibliographic record confirmed in OI-AOP-1's EVIDENCE §5, which is off `main`; re-confirmed at execution. **[M]** cited from memory, not re-checked at drafting; record and every statement used are confirmed against the text before use, and a statement that cannot be confirmed is not used (a control cell resting on it is unmarked). "Presupposes" names structure OI would have to derive or supply.

| Source | Axiom or principle | Physically motivated vs mathematically convenient | Presupposes | Use |
|---|---|---|---|---|
| Hardy, quant-ph/0101012 (2001) [R] | (1) probabilities as limiting frequencies | physical (observational) | — | FP-1, J-MIX |
| | (2) simplicity: $K$ minimal given the others | mathematical convenience | $K=K(N)$ | X-SIMP |
| | (3) subspaces | weakly physical (embedding-independence) | subsystem notion | CP-SUBS |
| | (4) composites: $N_{AB}=N_AN_B$, $K_{AB}=K_AK_B$ | physical (local experimentation) | FP-3 | PK-LOC |
| | (5) continuity of reversible transformations between pure states | physical (continuity, information conservation); the axiom separating classical theory | FP-2, a reversible group | PK-CONT |
| Chiribella, D'Ariano, Perinotti, PRA 84, 012311 (2011) [R] | causality; perfect distinguishability; ideal compression; local distinguishability; pure conditioning; purification | informational; the purification sentence is stated by the authors as equivalent to a reversible-simulation statement | operational-probabilistic circuits, FP-2, FP-3 | FP-5; PK-PUR representation; X-EQ |
| Masanes, Müller, NJP 13, 063001 (2011) [R] | finiteness; local tomography; equivalence of subspaces; symmetry (continuous reversibility); all measurements allowed | the last mathematically convenient (FP-4); the others physically motivated in varying degree | FP-2, FP-3, FP-4 | disclosed K-MM path |
| Barrett, PRA 75, 032304 (2007) [R] | GPT framework; boxworld; local tomography in classical and quantum theory | framework | convexity, FP-2, FP-3 | boxworld cells; PK-LOC; FP-3 |
| Dakić, Brukner, arXiv:0911.0695 (2009) [M] | information capacity; locality; reversibility and continuity; entangling interaction | physical (informational) | elementary-system notion, FP-2 | PK-ENT's non-product clause |
| Müller, Ududec, PRL 108, 130401 (2012) [M] | bit symmetry from reversible computation implies self-duality | physical (reversible computation) | FP-2, a reversible group | CP-BIT |
| Barnum, Wilce (homogeneity and self-duality give Euclidean Jordan algebras via Koecher–Vinberg) [M]; Barnum, Müller, Ududec, NJP 16, 123029 (2014) [M] | homogeneity, self-duality; no higher-order interference; observability of energy | largely mathematical; partly physical | FP-2, cone structure | field countervalues (spin factors); X-HOI |
| Sorkin, Mod. Phys. Lett. A 9, 3119 (1994) [M] | hierarchy of interference orders | — | — | X-HOI |
| Brukner, Zeilinger, information invariance and complementarity (1999–2003) [M] | total information as a sum over complementary measurements | informational | a complete set of complementary measurements | X-BZ |
| Wootters (1990) [M]; Hardy, Wootters, Found. Phys. 42, 454 (2012) [M] | real QM fails local tomography | — | Hilbert-space comparators | real-QM cells |
| Gross, Müller, Colbeck, Dahlsten, PRL 104, 080402 (2010) [M] | reversible dynamics in boxworld are trivial | — | GPT framework | boxworld cells |
| Müller, Masanes, NJP 15, 053040 (2013) [M] | Bloch-ball dimension tied to spatial dimension through direction encoding | physical (spatial rotations) | space dimension, rotation group | PK-SPACE |
| Garner, Müller, Dahlsten, Proc. R. Soc. A 473, 20170596 (2017) [M] | relativity of simultaneity on an interferometer gives the complex or quaternionic qubit | physical (special relativity) | interferometric setting, Lorentz action | PK-REL |
| Landauer, IBM J. Res. Dev. 5, 183 (1961) [M]; Bennett, Stud. Hist. Phil. Mod. Phys. 34, 501 (2003) [M] | irreversibility as information moved to unobserved degrees of freedom | physical (thermodynamics of computation) | — | PK-PUR motivation |
| Renou et al., Nature 600, 625 (2021) [M]; Chen et al., PRL 128, 040403 (2022) [M]; Li et al., PRL 128, 040402 (2022) [M] | real-Hilbert-space QM with independent sources excluded by network correlations; experiments | physical with observation, within the Hilbert-space class | Hilbert-space QM | E-NET |
| Stueckelberg, Helv. Phys. Acta 33, 727 (1960) [M]; Baez, Found. Phys. 42, 819 (2012) [M] | real QM needs a complex structure; division-algebra alternatives | partly physical | Hilbert-space comparators | PK-SYM motivation; quaternionic cells |
| Plávala, Phys. Rep. 1033 (2023) [M]; Janotta, Hinrichsen, J. Phys. A 47, 323001 (2014) [M] | GPT framework reviews | framework | convexity, FP-2, often FP-4 | co-premises |
| Harrigan, Spekkens, Found. Phys. 40, 125 (2010) [R]; Beltrametti, Bugajski, J. Phys. A 28, 3329 (1995) [R] | ψ-complete classical model of quantum statistics | — | ontological-models framework | "selection is operational" guard |
| Spekkens, PRA 75, 032110 (2007) [R]; Disilvestro, Markham, PRA 95, 052324 (2017) [R] | toy theory; purification in the toy theory | — | — | Spekkens-toy cells |

**Which axioms presuppose structure OI must derive.** FP-2 at the completion level (Main:364); FP-3 (site factorization and a composite of the same theory); FP-4 (no OI rule supplies it, and DIM-1 uses it); a continuous reversible group (O-4, and the finite native symmetry); space dimension and a continuous rotation action (posits (vi) and (x)); a Lorentz action (not on `main` as a kinematic principle).

## 6. §A.42 item 8 trace of the plan's references

| Reference | Location | Use in the plan | Class |
|---|---|---|---|
| #914 c.7282543616 | Issue comment | planning authorization, quoted | provenance (owner record quoted with author and time) |
| #914 c.7278823197 | Issue comment | owner's physical-first ordering; OI-AOP-1 acceptance condition | provenance (quoted) |
| #1169 c.7187418279 | Issue comment, quoted in COMPLEX-CARRIER-1 PRESERVATION.md on `main` | restriction on PK-SYM's reading | support on `main` (the quotation is on `main`) |
| rev0 at `a2e386c4` | off `main`, this unit's branch | superseded revision | provenance |
| OI-AOP-1: #1641, PR #1665, `354be70e` | off `main` | P-AOP1: exclusion of noncontextuality conditions; scope boundary | named conditional; no verdict rests on it |
| BSM-2: `research/bsm2-1059-20261130`, `0680073b` | off `main` | adapted method text | provenance |
| RECFORM-1 `9ee5726e`, RECFORM-2 `6796a9c3` | off `main` | overlap check only | provenance |
| `D` = `dac20314` | `main` | pin | support on `main` |
| Main lines, kernel identifiers, K-chain result notes, `purification_probes.py`, COMPLEX-CARRIER-1, BSM-1, PROGRAMME §3.12 | `main` at `D` | O-1 to O-9, controls K-DIM, K-BALL, K-REP, K-SYM | support on `main`; COMPLEX-CARRIER-1 at REC-UNVERIFIED |
| #914 rows 4–9, 12, 16, 18, 20; #1059; #1217; #1641 | Issues | goal link and mapping | provenance; status read from records on `main` |
| Literature | external | Q1–Q3e, control cells, E-NET | external, to be confirmed as marked |

No content a claim of this plan needs is held only off `main`: the plan makes no claim, and the off-`main` items are provenance or a named conditional premise that no verdict may use.
