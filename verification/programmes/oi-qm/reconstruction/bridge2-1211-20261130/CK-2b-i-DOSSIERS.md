# OI-QM-BRIDGE-2: checkpoint CK-2b(i), members, conjuncts, import tests and dossiers

## Standing

- **What this is.** PLAN §5 Stage 1, CK-2b(i).
  - For every member of R-MM, R-K and R-CH it fixes the member's conjuncts, statement, import test (PLAN §2) and physical score.
  - Each H member also gets its dossier and the overlaps and dependences recorded for CK-2c.
  - It also records the one hypothesis this unit introduces under the gap-filling rule.
- **Evidence layer.** Model-written and paper-only: kernel source reading at `D`, published sources read first-hand, and statements quoted from Main.
- **Not done here.** No link is evaluated (CK-2b(ii)). No route is assembled or ranked (CK-2c). No result of AOP-INTERFACE-2, COMPLEX-PHYS or APPROX-2 is used.
- **Plan.** Frozen at `84b763b946c48a17b8552516195d17af6bf51684`, PR #1681. "PLAN §n" refers to it.
- **Previous checkpoint.** CK-2a at `4a3591096e3601a1d6bf6231a1d86a04d5b93042` (CK-2a-CONTROLS.md); all controls PASS.
- **Authorization.** #914 comment 7286622061 (`amaybaum`, 2026-11-30T17:38:24Z), as quoted in CK-2a.
- **Owner guidance for later stages** (relayed for 2026-11-30, quoted): "BRIDGE-2 must incorporate the accepted findings of its sibling investigations before finalizing the conditional reconstruction." "The priority is now scientific integration: determine whether the additional physical principles can form one coherent, explanatory framework rather than a collection of unrelated assumptions." This checkpoint therefore records overlaps and dependences between members (§4). The integration analysis waits for CK-2c.
- **Pin.** `D` = `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`, unchanged. Input standings are as in CK-2a §1, also unchanged.
- **Frozen from here.** This file fixes every member's statement, conjuncts, frozen motivation, import test and physical score. Under PLAN §2 none of these changes after CK-2b(i).

## Goal link (§A.47)

As frozen in PLAN: #1211 (Foundational), through #914 F2. This checkpoint fixes the premise register on which the chain (CK-2b(ii)) and the assemblies (CK-2c) are evaluated.

## 1. Sources added at this checkpoint (first-hand, arXiv, 2026-11-30)

The CK-2a sources are also used here.

| Source | Version | Statement used |
|---|---|---|
| Chiribella, D'Ariano, Perinotti | 1011.6451v3 | Axiom 1 (Causality): "The probability of preparations is independent of the choice of observations." Motivation: "causality is a very basic requirement and could be considered as part of the framework"; "loosely speaking … no-signalling from the future". |
| Müller, Masanes | 1206.0630v4 | Postulate 4: "The state-carrying systems can interact pairwise by continuous reversible time evolution." |
| Renou et al. | 2101.10873v2 | Title and abstract: quantum theory based on real numbers can be experimentally falsified (network scenarios with independent sources). |
| Hardy | quant-ph/0101012v4 | Axiom 5 motivation: "there are generally no discontinuities in physics"; a classical bit as "a ball in one of two boxes must move along a continuous path". "Considerations from quantum gravity suggest that space is not continuous at the planck scale." For K = K_A K_B: "If a subsystem is in a pure state then any joint probabilities between that subsystem and any other subsystem will factorize … pure states represent definite states for a system and therefore should not be correlated with anything else" and "we do not expect there to be more entanglement than necessary". |
| Barrett | quant-ph/0508211v3 | Assumption 4 (Local Operations Commute), motivated: "Without this, one might say that we have no business speaking of separate systems in the first place." Corollary 1: "The No-Signalling Principle" follows from Assumption 4. "We should distinguish, however, the implied no-signalling principle from the impossibility of super-luminal signalling, which is a contingent fact that as far as we know is true in our universe." |
| Masanes, Müller | 1004.1483v4 | Requirement 1 motivation: "the characterization of a state of a generalized bit would require infinitely many outcome probabilities, making state estimation impossible". Requirement 3 motivation: an atom "modeled with a state space having two distinguishable states … In a theory where this is not true, the effective state space might depend on how many unpopulated energy levels are ignored". Requirement 4 carries no motivation of its own. For continuity: "Hardy invokes the continuity of time-evolution in physical systems to justify the continuity of reversible transformations". |

Main and the kernel are read at `D`. GR.md is cited only for the motivation of one R-CH member. It is downstream of Main, which does not bear on BRIDGE-2.

## 2. Scoring conventions applied (PLAN §2; no new rule)

- **Physical support.** Scored on each conjunct from its frozen motivation (I-3) only. A motivation that names a physical principle with a located consequence independent of the target is SUPPORTED. A named physical motivation with no such consequence is PARTIAL.
- **Mathematical support.** "CONSISTENT" means complex quantum theory satisfies the conjunct. "PRODUCTIVE" means a closing theorem of the member's assembly consumes it.
- **Empirical support.** "CONSISTENT" means no observation is known to violate it within the bound. "OBSERVED" means an observation confirms a consequence of it.
- **Native candidate.** A note that a kernel result on `main` may supply the conjunct natively. Whether it does is decided at CK-2b(ii), not here.
- **Owned members** (PLAN §5) are recorded as OPEN (owned by <unit>). They are not scored. Their import-test result from CK-2a is repeated for reference only.

## 3. Member register

### 3.1 R-MM members

**GPT-AFF (also in R-K).**
- *Conjuncts.*
  - (a) A preparation made by a coin-toss mixture of two preparations yields, for every outcome, the same mixture of their outcome probabilities.
  - (b) Every outcome probability is an affine function of the state.
- *Mathematical form.* States form a convex set S; each outcome is an affine map S → [0,1].
- *Motivation (frozen).* Barrett, Assumption 2 discussion (biased coin; transformed mixtures are "the same convex combination"); Masanes–Müller §II ("This means that the function Ωx is affine on S").
- *Import test.* Guard pass; I-1 to I-6 pass. Category H.
- *Support.*
  - Physical: (a) SUPPORTED (relative frequencies of mixed preparations are observed whatever theory explains them); (b) SUPPORTED (states are fixed by their outcome statistics, and the statistics of a mixture are mixed).
  - Mathematical: CONSISTENT, PRODUCTIVE.
  - Empirical: CONSISTENT.
- *Preserves.* CK-2a C-2n; classical and boxworld theories satisfy it.
- *Independent prediction.* None; it selects no theory.
- *Rejection.* An observed mixture whose statistics are not the convex combination.
- *Overlap and dependence.*
  - (a) coincides in content with FP-1's convexity.
  - It carries the linear (affine) probability rule, not a quadratic form (PT-5). T-B(op) needs the kinematics in addition.

**FP-1.**
- *Conjunct.* The normalized states of each system form a closed convex set (Barrett, Assumption 2).
- *Motivation (frozen).* Barrett's biased coin.
- *Import test.* Pass. H.
- *Support.* Physical SUPPORTED. Mathematical CONSISTENT, PRODUCTIVE. Empirical CONSISTENT.
- *Preserves.* As GPT-AFF.
- *Prediction.* None.
- *Rejection.* A preparation procedure closed under coin mixing whose statistics are not convex.
- *Overlap.* GPT-AFF(a); K2's cone clauses hadd and hsmul.

**FP-2.**
- *Conjunct.* A system of capacity 2 has a finite-dimensional state space (Masanes–Müller, Requirement 1).
- *Motivation (frozen).* Otherwise state estimation would need infinitely many outcome probabilities.
- *Import test.* Pass. Physical score as below.
- *Support.*
  - Physical: PARTIAL (an operational reason is named; no consequence independent of the target is named).
  - Mathematical: CONSISTENT, PRODUCTIVE.
  - Empirical: CONSISTENT.
- *Native candidate.* At I-1, Lemma 1 (Main:48) gives a finite visible alphabet from ledger item (xv). At I-3 the completion's dimension is open (Main:574; CAP-PHYS at U*).
- *Prediction.* None.
- *Rejection.* A capacity-2 system needing unboundedly many fiducial probabilities.
- *Dependence.* (xv) through Lemma 1; L20 at I-3.

**FP-3.**
- *Conjuncts.*
  - (a) Operations on one subsystem commute with operations on another, and products of local preparations and local effects are preparations and effects of the composite (Barrett, Assumption 4).
  - (b) A composite of systems is a system of the same theory (Masanes–Müller §II: "subsystems are themselves systems").
- *Motivation (frozen).* (a) Barrett: "Without this, one might say that we have no business speaking of separate systems in the first place." (b) Masanes–Müller's definition of composite system.
- *Import test.* Pass. H.
- *Support.*
  - Physical: (a) PARTIAL; (b) PARTIAL. Both motivations are named and constitutive of "separate systems", and neither names a consequence independent of the target.
  - Mathematical: CONSISTENT, PRODUCTIVE.
  - Empirical: CONSISTENT.
- *Prediction.* None.
- *Rejection.* Observed order dependence of operations on distinct subsystems.
- *Dependence.* What counts as a subsystem is read relative to site factorization (viii) (PT-8), and through H-OBS (§3.4).
- *Overlap.* K2's hH1 (products of states lie in the composite cone).

**FP-5.**
- *Conjunct.* The probability of a preparation is independent of the choice of later observation (Chiribella et al., Axiom 1).
- *Motivation (frozen).* "a very basic requirement and could be considered as part of the framework".
- *Import test.* Pass. I-6 note: the source's "no-signalling from the future" is a restatement and is discarded under I-6. H.
- *Support.* Physical PARTIAL. Mathematical CONSISTENT, PRODUCTIVE. Empirical CONSISTENT.
- *Native candidate.* For temporal causality at I-1, the intervention dilation reproduces comb statistics (Main:364).
- *Prediction.* None.
- *Rejection.* Preparation statistics that depend on a later measurement choice.
- *Overlap.* With FP-3(a), a source of NS (AOP-KIN DV-6, U*).

**PK-LOC.**
- *Conjunct.* The state of a composite AB is fully characterized by the statistics of measurements on A and B, that is (d_AB + 1) = (d_A + 1)(d_B + 1) (Masanes–Müller, Requirement 2).
- *Motivation (frozen).* Hardy's two assumptions behind K = K_A K_B:
  - (i) pure subsystems factorize ("pure states represent definite states");
  - (ii) "we do not expect there to be more entanglement than necessary".
- *Import test.* Guard pass: this is the GPT composite, not the Hilbert tensor product (CK-2a C-2n). Motivation (i) passes I-1 to I-6. Motivation (ii) fails I-5 (minimality) and is discarded for scoring. H.
- *Support.*
  - Physical: PARTIAL, from (i).
  - Mathematical: CONSISTENT, PRODUCTIVE.
  - Empirical: OBSERVED relative to the comparison class of Hilbert-space theories with independent sources (Renou et al.: real QT, which lacks it, is experimentally falsifiable in networks). CONSISTENT outside that class.
- *Preserves.* Classical and boxworld theories satisfy it; real QM fails it (CK-2a C-3).
- *Prediction.* Within the comparison class, the exclusion of real QT in network experiments (postdiction).
- *Rejection.* A composite whose state needs joint fiducial measurements.
- *Dependence.* FP-3(a) (which operations are local).
- *Overlap.* KW in R-K is the same content in DIM-1's bilinear carrier.

**CP-SUBS.**
- *Conjunct.* For a system of capacity c and a complete measurement, the states never giving outcome c form a state space equivalent to that of capacity c − 1 (Masanes–Müller, Requirement 3; Hardy, Axiom 3).
- *Motivation (frozen).* The atomic two-level example: an effective state space must not depend on how many unpopulated levels are ignored.
- *Import test.* Pass. H.
- *Support.* Physical PARTIAL. Mathematical CONSISTENT, PRODUCTIVE. Empirical CONSISTENT.
- *Prediction.* None.
- *Rejection.* An effective subsystem whose state space depends on unoccupied levels.
- *Overlap.* FP-2 (the capacity ladder).

**PK-CONT.**
- *Conjuncts.*
  - (a) The reversible transformations of each system form a topologically connected group: every reversible transformation is a composition of infinitesimal ones.
  - (b) That group acts transitively on the pure states (Masanes–Müller, Requirement 4).
- *Motivation (frozen).*
  - (a) Hardy: "there are generally no discontinuities in physics", and a classical bit's continuous path between boxes; Masanes–Müller cite "the continuity of time-evolution".
  - (b) Hardy: an operation that "does not extract information about the state … can be done by a reversible transformation". Requirement 4 has none of its own.
- *Import test.* Pass. H.
- *Support.*
  - Physical: (a) SUPPORTED in its source's terms (continuity of observed motion); (b) PARTIAL.
  - Mathematical: CONSISTENT, PRODUCTIVE.
  - Empirical: CONSISTENT.
- *Preserves.* Classical theory fails (a) and (b) jointly (CK-2a C-3).
- *Prediction.* None independent of the target.
- *Rejection.* A finite reversible group on a system with more than one pure state.
- *Dependence.* Marker AW-1 (§5): OI's update is discrete, so (a) can hold in OI only at a completion (L20).
- *Overlap.* KINF-D, and hA's rotation flow.

**FP-4.** OPEN (owned by AOP-INTERFACE-2).
- *For reference.* All effects on capacity-2 systems are measurable. The CK-2a import test found it not IQ, H at ABSENT-AT-BOUND.

**NS.**
- *Conjunct.* The marginal statistics of A do not depend on which operation is performed on B.
- *Motivation (frozen).* Barrett's Corollary 1, from Assumption 4 (separate systems). Barrett explicitly distinguishes it from the impossibility of superluminal signalling.
- *Import test.* Pass. H.
- *Support.*
  - Physical: PARTIAL (the motivation is constitutive of separate systems; the relativistic fact is a distinct principle in the source).
  - Mathematical: CONSISTENT, PRODUCTIVE (Masanes–Müller framework, §II).
  - Empirical: CONSISTENT.
- *Prediction.* None.
- *Rejection.* Signalling between operationally separate systems.
- *Overlap and dependence.*
  - Derivable from FP-3(a): Barrett's Corollary 1 is published and is an E-PUB candidate for the reduction stage.
  - Also derivable from FP-5 with FP-3 (AOP-KIN DV-6, U*).
  - By the frozen PLAN §3, link L10 stays U (lead on #914) whatever this member's score, because OI states operational no-signalling as an additional requirement (Main:420).

### 3.2 R-K members

**KW.**
- *Conjunct.* Joint states of two elementary systems are the bilinear carrier `W d`, i.e. local tomography in homogenized coordinates.
- *Motivation, import test, support.* As PK-LOC (same content). H, physical PARTIAL.
- *Overlap.* Identical in content to PK-LOC.

**BALL.**
- *Conjunct.* The state space of the elementary system is a Euclidean ball, `eball d`.
- *Motivation (frozen).* None located within the bound. The round result names it as a premise. Masanes–Müller derive the ball as a consequence, which is not a motivation.
- *Import test.* Guard pass. No motivation, so I-1 is not engaged. H.
- *Support.* Physical ABSENT-AT-BOUND. Mathematical CONSISTENT, PRODUCTIVE. Empirical CONSISTENT.
- *Prediction.* None.
- *Rejection.* A preferred direction among the pure states of a two-outcome system.
- *Flags and dependence.*
  - Marker AW-3: it states the N = 2 clause of T-SS, so R-K reaches that clause by assumption.
  - Derivation candidate from Σ_MM (Masanes–Müller theorem), for CK-3.

**MAXC.** OPEN (owned by AOP-INTERFACE-2: FP-4 and the OG-1 / W-CONE trade).
- *Covers* `maxCone` in `NativeGate.posFwd` and `posInv`, and K2's hmax: the full affine effect set and its dual composite cone.

**NOT** (`IsNot`).
- *Conjuncts.*
  - (a) There is a pure state z.
  - (b) A reversible involution N of the state space exchanges z with its perfectly distinguishable partner (N z = −z).
- *Motivation (frozen).* A bit can be flipped reversibly (the classical exchange of two distinguishable states). No principle stating this is located within the bound.
- *Import test.* Pass. H.
- *Support.* Physical PARTIAL. Mathematical CONSISTENT, PRODUCTIVE. Empirical CONSISTENT.
- *Native candidate.* `permTheory_avail_conj` (SubstratumInterfaceAudit): conjugations by scaled partial permutations are available in the sourced theory, which includes the exchange of two configurations. Its identification with N on the ball depends on BALL.
- *Prediction.* None.
- *Rejection.* No reversible operation exchanges two distinguishable states.

**GATE** (`NativeGate`).
- *Conjuncts.*
  - (a) FRAME: on products of the two corner states, G acts as the classical controlled-NOT.
  - (b) REL: the target and control relations (relT, relC) with the same N.
  - (c) POS: G and G⁻¹ map states of the composite to states of the composite. Which composite cone this is falls under MAXC (owned).
- *Motivation (frozen).* (a) and (b): reversible controlled operations exist, and the classical gate satisfies every hypothesis except `Entangling` (DIM-1 controls). (c): transformations map allowed states to allowed states (Barrett, Assumption 2 discussion).
- *Import test.* Pass. "Controlled-NOT" names the classical gate. H.
- *Support.*
  - Physical: (a) PARTIAL; (b) PARTIAL; (c) SUPPORTED as consistency of the framework.
  - Mathematical: CONSISTENT, PRODUCTIVE.
  - Empirical: CONSISTENT.
- *Native candidate.* (a) as for NOT: permutations of configurations.
- *Prediction.* None.
- *Rejection.* As NOT.
- *Dependence.* (c) on MAXC.

**ENT** (`Entangling`).
- *Conjunct.* Some available reversible gate maps a pure product state of two elementary systems to a non-product pure state.
- *Motivation (frozen).* Müller–Masanes Postulate 4: systems "can interact pairwise by continuous reversible time evolution".
- *Import test.* Pass. "Entangling" is read GPT-generically (PLAN §2). H.
- *Support.* Physical PARTIAL. Mathematical CONSISTENT, PRODUCTIVE. Empirical CONSISTENT.
- *Preserves.* DIM-1's control `not_entangling_one` (the classical gate is not entangling).
- *Prediction.* In Müller–Masanes, together with their direction-encoding postulates, the spatial dimension 3. That is not a member of R-K and is noted for CK-2c.
- *Rejection.* Every reversible pair interaction maps pure products to pure products.
- *Overlap.* PK-CONT(a), which supplies the continuity of the interaction in the source.

**K2 cone members** (`pairCone_eq_Q3_of_drive_maxCone`).

| Member | Conjunct | Import test | Category, physical score | Overlap and dependence |
|---|---|---|---|---|
| hH1 | products of ball states lie in the composite cone K | pass | H, PARTIAL (as FP-3(a)) | FP-3(a) |
| hadd, hsmul | K is a convex cone | pass | H, SUPPORTED (as FP-1) | FP-1, GPT-AFF |
| hmax | K ⊆ `maxCone` | not scored | OPEN (owned by AOP-INTERFACE-2) | MAXC |
| hH2 | K is invariant under the gate `cnot` (a real signed permutation of the entries of `W 3`) | guard pass ("cnot" names the kernel's real map, not a Hilbert-space operator) | H. Content: an available reversible gate preserves the composite state space. Physical SUPPORTED as consistency, given GATE and ENT. | GATE, ENT |
| hA | K is invariant under the target rotation flow `rotLin t` and the cyclic map `cycEquiv` | pass | H, PARTIAL | PK-CONT(a) for the flow; BALL for the cyclic symmetry; FP-3(a) for acting on one factor |

**KINF** (K∞).
- *Conjuncts.*
  - (a) KINF-D: each pair of perfectly distinguishable pure states is joined by an available continuous reversible flow.
  - (b) KINF-T: every face exposed by a supporting effect is a single point, which with supporting-effect completeness gives relative strict convexity (`relStrictConvex_of_supporting_singleton`).
- *Motivation (frozen).* (a) As PK-CONT(a). (b) None located within the bound.
- *Import test.* Pass. H.
- *Support.*
  - Physical: (a) PARTIAL (the source's continuity motivation, under marker AW-1); (b) ABSENT-AT-BOUND.
  - Mathematical: CONSISTENT; productive in the K∞ chain (#914 row 6).
  - Empirical: CONSISTENT.
- *Rejection.* (b): a flat face in the state space of an elementary system.
- *Dependence.* `not_boundaryTransitive_flow` shows (a) does not give the boundary transitivity that (b) is used for.
- *Overlap.* PK-CONT, and the K-BALL finding (AOP-KIN, U*).
- *Not a member.* Kₙ (#914 row 7) is a mathematical step from d = 3 to every finite carrier. It stays U (PLAN §2).

### 3.3 R-CH members

All R-CH theorems are stated over `FiniteOperationalTheory A`, whose families act on `Matrix A A ℂ` (CK-2a C-1). Each conjunct below is tested on its own statement, as Main:574 and the kernel give it.

| Member | Conjunct (statement) | Import test | Category, physical score |
|---|---|---|---|
| CMK | operations act on the complex matrices indexed by configurations and configuration–ancilla pairs | guard fail (density operators) | IQ |
| C(i) | each branch maps positive semidefinite matrices to positive semidefinite matrices; branch traces sum to the input trace | guard fail (trace rule) | IQ |
| C(ii) | every family available on the system is available at ancilla level one, with the one-state ancilla adjoined | guard pass | H, ABSENT-AT-BOUND (Main states it without motivation). Derivable from EMB-OBS: `systemToLevelOne_of_embeddedObservation` |
| C(iii) | an available family acts on products of spectator and carrier matrices as the identity on the spectator factor | guard fail (Hilbert tensor product) | IQ |
| C(iv) | conjugation by every unitary on every ancilla-level carrier is available | guard fail (unitary operator) | IQ |
| C(v) | attaching a uniformly mixed ancilla, applying an available family and discarding gives an available family | guard fail (density operator; partial trace) | IQ. Derivable from EMB-OBS (GR:249) |
| IMPL-LOC (G) | availability is instrument realization by an implementation class | guard fail (Kraus instruments) | IQ |
| IMPL-LOC (C), (L) | the implementation class is stable under adjoining uncoupled degrees of freedom, and under carrier relabelling | guard fail (stated of admissible Kraus implementations) | IQ. The GPT-generic content (marker AW-4) is recorded for CK-3 |
| PFR (a) | at every level, some pair of states is continuously driven by conjugation with the flow of a transition | guard fail (unitary conjugation) | IQ |
| PFR (b) | every exchange of two states is available | guard pass | H, PARTIAL (the exchange is a permutation of configurations, native to a bijection). Native candidate: `permTheory_avail_conj` |
| EMB-OBS (R), (L), (M) | the theory is the ambient member of a family of finite operational theories on every carrier that is invariant under regrouping and relabelling | guard pass | H, PARTIAL. Motivation (frozen): "part of what it means to observe" (EmbeddedObservation.lean header); GR:249 |
| QA (arch, context, label, dagger, drives) | an implementation class of Kraus operators that is context-, label- and dagger-stable and admits transition flows, exchanges and quarter phases | guard fail (Kraus operators; quarter phases as complex amplitudes) | IQ |

R-CH's candidate minimal sets are variants, to be formed and ranked at CK-2c (PLAN §4):
- (CMK + C(i)–(v));
- (CMK + OIPlusMin);
- (CMK + QA).

### 3.4 Hypothesis introduced under the gap-filling rule

**H-OBS** (introduced at the site-factorization clause of T-O, links L9 and L20; attributed to FACT-PHYS §6, candidate H-OBS, at U*).
- *Physical property, stated first.* Actual observers are bounded physical systems. The configurations an observer can register are those of a region of bounded extent.
- *Mathematical form.* An admissible site identification (viii) makes every actual observer's partition V (Main:42) a region of bounded diameter in the coupling graph.
- *Motivation (frozen).* Main §4.6 reads V as such a region (Main:758–760). Observers are observed to be localized.
- *Import test.* Pass. H.
- *Support.*
  - Physical: PARTIAL. Localization of observers is observed; its power to select the identification is not.
  - Mathematical: CONSISTENT. Whether it is productive (whether it selects uniquely) is open.
  - Empirical: CONSISTENT.
- *Preserves.* Main §3.3 causal cones and §4.6. FACT-PHYS Lemma A, whose class it lies outside: given partitions are not closed under the centralizer.
- *Prediction.* None stated.
- *Rejection.* Rejected if two E0-inequivalent identifications make every actual observer's partition bounded, or if the observers have to be chosen by reference to the target.
- *Gap-filling check.* Not equivalent to the missing conclusion, because uniqueness is not implied, so it is admissible under PLAN §2.
- *Dependence.* (viii); the observer definition (Main:42).
- *Scope.* It does not touch the operations clause of T-O, which is owned by AOP-INTERFACE-2 (L5).

**No hypothesis introduced elsewhere.**
- L5, L6 and L13 are owned (PLAN §5).
- L20's completion clause is a mathematical implication (finite predictive dimension of a chosen completion, Main:574) and stays U.
- T-B(sub) is reported only.
- L19 has no member of its own: a Tsirelson-type bound, if obtained, follows from the kinematics.

## 4. Overlap and dependence map (recorded for CK-2c; not an integration result)

| Cluster | Members | Relations recorded |
|---|---|---|
| Mixing | GPT-AFF, FP-1, hadd/hsmul | one content (statistical mixing), three formal sites |
| Separateness | FP-3(a), NS, hH1, PK-LOC/KW, (viii), H-OBS | NS follows from FP-3(a) (Barrett, Corollary 1); PK-LOC and hH1 presuppose FP-3(a)'s notion of local operation; all are read relative to (viii) |
| Reversibility and continuity | PK-CONT(a)(b), KINF-D, ENT, hA, GATE, NOT, hH2 | continuity enters through one motivation (continuity of time evolution) at PK-CONT(a), KINF-D, ENT and hA; GATE, NOT and hH2 have native permutation candidates at the classical level |
| State-space shape | BALL, CP-SUBS, FP-2, KINF-T | BALL is a derivation candidate from Σ_MM; KINF-T is the strict-convexity clause continuity does not supply |
| Effects | FP-4, MAXC | owned (AOP-INTERFACE-2) |
| Observer embedding (R-CH) | EMB-OBS, C(ii), C(v), PFR(b) | C(ii) and C(v) derivable from EMB-OBS (kernel; GR:249) |

## 5. Assumption-watch markers (§A.31)

- **AW-1. Continuity versus a discrete substratum.**
  - PK-CONT(a), KINF-D, ENT's continuity and hA's flow are all motivated by continuous time evolution (Hardy; Masanes–Müller).
  - OI's update is discrete (posit (xvi)), and "a finite permutation does not by itself generate a continuous flow" (Main:276). Hardy himself notes that space may not be continuous at the Planck scale.
  - Within OI these members can hold only at a completion, so they depend on L20. CK-2b(ii) must read them at I-3 only.
- **AW-2. No-signalling and relativity.** The plan-time attribution (AOP-KIN provenance) that Barrett motivates local operations by special relativity was not located in quant-ph/0508211v3. Barrett separates the no-signalling principle from the contingent impossibility of superluminal signalling. FP-3(a) and NS are therefore PARTIAL, not SUPPORTED.
- **AW-3. BALL states part of T-SS.** In R-K the ball shape of the elementary system is assumed, not derived.
- **AW-4. R-CH is IQ mainly through its setting.** Most R-CH conjuncts are IQ because they are stated over complex matrices. Their GPT-generic content (context stability, relabelling invariance, trivial ancilla, regrouping) is H-type and is recorded for the reduction stage.

## 6. Readings and deviations (disclosed)

- **DV-1. KINF statements.** KINF's conjuncts are frozen in the kernel's terms (`SingletonFaces`, `SupportingEffectComplete`, and the drive of `OrbitGeneration`). #914 row 6 names them only as "field-neutral premises". Whether the conjuncts match the kernel hypotheses exactly is checked at CK-2b(ii).
- **DV-2. Provenance.** AOP-KIN scores are not used. Every score here is made from the first-hand source text quoted in §1 and in CK-2a §2. Where a score differs from AOP-KIN's, it is shown in AW-2.

## 7. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| Plan `84b763b9`; CK-2a `4a359109` | rules; controls | this unit's own record |
| FACT-PHYS `a919890e` | attribution of H-OBS; Lemma A's class | provenance, and Lemma A at U* |
| AOP-KIN `442fca84` | DV-6 overlap note for NS; the AW-2 comparison | provenance |
| arXiv texts (§1, CK-2a §2) | motivations, scores | external published support |
| #914 c.7286622061 | authorization | provenance |

## 8. Not done here

- No link is evaluated (CK-2b(ii)).
- No T_cond is formed and no route is ranked (CK-2c).
- No reduction label is assigned (CK-3).
- No sibling result is consumed.
- No score here is a judgment that any route is impossible.

**Next step.** CK-2b(ii): evaluate L1–L20 (L4 unused) from this commit. That covers each link's category, T-* served and interface level, including the native candidates noted above.
