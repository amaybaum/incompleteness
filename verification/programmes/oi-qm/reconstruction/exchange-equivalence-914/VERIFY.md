# Scope of the exchange proofs

**Goal link (§A.47).** For #914 F1, #1723, #1958 Q1–Q3 and #1973 M1–M2, check both directions of the physical criterion, the complete record law and what each load can use. Read the [scope](SCOPE.md), [law](LAW.md) and [conditional results](RESULT.md) together.

## Reproduction

Use the pinned Linux Lean 4.33.0 release, archive SHA-256 **4b3fb03c29a1e0a253fb1d11f9bae3725f19a0dc6fc09b3ea16d2c9df3349e2c**. Put the five linked sources together in a clean directory without previous objects. The first two are the unchanged Q3 sources at base 27a6bddf8bc9b477c3974bd0d47e7a5f4a43ab6b. Use the release binary on the path. Run these commands in order.

~~~sh
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Response.olean Response.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Support.olean Support.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Exchange.olean Exchange.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Closure.olean Closure.lean
LEAN_PATH=. lean -DwarningAsError=true -j1 -M3000 -o Records.olean Records.lean
~~~

| Source | Imports | SHA-256 of source | SHA-256 of expected output |
|---|---|---|---|
| [Response.lean](../sequential-measurement-914/Response.lean) | Std | 0e872cabe69f71809ea5947ba32e106ea8763b8b7109f2ae304891c484aae8ab | 886c597c876a5f4ceca87b9e38a136c520d4b3cd81887cc774ae1f4c1115813f |
| [Support.lean](../sequential-measurement-914/Support.lean) | Response | 3a91d58e6875d38d94de72d8e8da5d82cfda52df63115159a1456d264eb8ae2f | 3fd8989159970cc63f9fced69e18f90770919f1ef963d724559dcf66374ce45d |
| [Exchange.lean](Exchange.lean) | Support | c932d797cf9d661cb85d461ee18697cf4cacd5c01567d257438d12010b469a94 | 8af6bf11c219e121710adbaa53c4c9a8ac48bdc1607b932f5fc378e1ff075aa4 |
| [Closure.lean](Closure.lean) | Exchange | fd49ed5b776dd1bd8a568a8e3b3ddedc9d86e3d294de25aeda29127cc9a3ca68 | c3d646301aec1efcf8f5cba6f4679227b48dc180d64905fa96ead9e374ee40fc |
| [Records.lean](Records.lean) | Exchange | f7e482b232ddb5e738ec970ca4481acd281806fa6ca13222d453231f78d62093 | 57351816946ddc4cb312a89dce9fe53a89862eddbc41b030ceace99e3546004e |

All five final author invocations exited successfully. An earlier Closure invocation reported unused section variables under warnings as errors. The tree lemma omits those instances. The declarations printed by the commands use exactly propext, Classical.choice and Quot.sound, except **Exchange.trees**, which uses propext and Quot.sound. No trial results enter the proofs. Independent clean replay and assessment of the physical correspondence are separate from these author checks.

## Claims, hypotheses and checks

Names below are in the Exchange namespace unless qualified. The scalar proofs use a commutative ring and, where needed, a linear order with ordered ring laws. The physical instantiation uses real scalars. The sign comparison uses **TwoReads.repeatEvent** from Q3 for normalized four-cell mass and correlation. The inequalities use **TwoReads.square**. Q3's **TwoReads.parityBound** is not used as a physical premise.

| Claim | Kernel implication | Physical or analytical check |
|---|---|---|
| Collision and calibration | **slice** derives both products for the defect from Pair.norm, dot, circle, total and split. **nonneg** and **sineZero** give positivity in the weak sense and the zero restriction when $k>0$. | LAW §§2–3 derive $h+k=1$, $h-k=w$, the trigonometric constraint and the two projection equations. Isotropy, azimuthal integration, tensor orientation, the Hamiltonians, terminal port and calibrated rail are analytical. RESULT §1 tests both pooled channels pointwise and retains every selector word. |
| Forward sign test | **zeroCoeff**, **equalSigns**, **contrast**, **forwardEvent**. | Use the open donor interval with uniform $w$, ignoring its null endpoints only for integration. Profile.ae denotes almost everywhere, lift passes an implication on $k>0$, and avg is expectation on the three named bounded functions. The mean of $w$ is zero. Linearity on the difference and integration of a null function give centered, sub and null. The equal-sign event uses the mass in Cells. |
| Converse and strict obstruction | **posCoeff**, **detect**, **converseEvent**. | Profile.strict uses the positive integral of a nonnegative function nonzero on a set of positive measure. Some level set above $1/n$ must have positive measure by countable union. Longitudinal correlation is the mean of $ab$. The longitudinal plus twice transverse correlation is the mean of $w$ by axial symmetry and the trace. These are Profile.longitudinal and trace, derived in LAW §3 and RESULT §1. The sharp upper bound for adaptive two-slot total variation is analytical. |
| All finite records from the profile condition | **branch**, **trees**, **forward**, **grouped**. | Cut holds mass and the three first moments. Transport.outMass uses LAW §4 including policy weights. In outFirst, base contains the terms in the mass and mean, including the skew term. The unrestricted remainder for the raw sign is $r u\,O(3P_2-m_0 I)n/4$ with coefficient $Q_j$. Multiply both terms by any additional branch weight. Bypass, rotation and terminal branches use zero coefficient, with zero output moment for a terminated state. Every atomic branch has one of these forms. |
| Necessity on the installed set | **converseOn**, **converse**. | Diagonals.possible requires an admitted fixed pair for each profile. Its event reads equality at the late gate. The two event weights come from the respective parity laws, without assuming a difference. The restricted implication **converseOn** suffices. RESULT §2 extends the necessity argument to the formal preparation envelope. |
| Joint sensitivity | **ends**, **fixed**, **noJoint**. | Regular.full holds for neighborhoods of points in the open interval. Regular.spread uses continuity of the sine and Regular.between the intermediate value property of the cosine. For each fixed control and shared nuisance draw, Trial indexes the base and both requested flips. Straight passage leaves $D$ fixed and interchange leaves $S$ fixed. Read functions include all local processing. RESULT §4 treats null exceptions, bypass, disconnection, open sets of working shifts and the discontinuous challenge analytically. |
| Blind scores | **single**, **blind**. | Decoder rows cover both valid answers, allowing deficient mass. At fixed controls and requests the bit is fair, with opposing conditional sign means $\pm p$. Thus Decoder.scores is the four-cell expansion of correct declarations. The projection bounds in RESULT §3 use $r=1/\sqrt2$ in **blind**. The joint probabilities, attainable marginal equality, averaging and writes are analytical. |
| Access, interpretation and limits | No kernel claim. | RESULT §§5–6 test interruption, the terminal stop, accessible work and rail records, the operational quotient, the preparation-noncontextuality premise and the single-qubit comparison. None certifies a physical implementation or an empirical observation. |

The induction in **trees** compares complete labelled leaf lists, including zero weights and halt. It works before any grouping, so applying the same event to both sides preserves equality. The list covers finite branching at fixed external randomization. Integration over continuous independent strategy labels, identification of reachable histories with common remaining resources, normalization and the causal graph are analytical. See the earlier [finite predictive argument](../hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md) for the policy-weight principle. Its finite hidden-state cutoff is not assumed here.

## Physical standing and remaining obligations

* **L1.** The two calibrated programs, direct writes and comparison gate are explicit conditional witnesses. The fixed-angle contact has a singular Hamiltonian derivative. The whole-pulse guide alternative avoids that drive. The discontinuous pair switch is a mathematical challenge to dropping regularity.
* **L2.** The installed-menu tests cover every permitted setting, label, lottery and paid policy on the stated graph. The blind bounds use its stronger isolation through the second action. A movable rail split, reachable return track or accessible additional record requires the broader menu.
* **L3.** Within the stipulated family, the two directions cover all continuous profiles and every finite installation satisfying the same controls. A straight guide plus a crossed guide with independent selection is an attainable protected member of the ideal model. The criterion and examples give no class claim over all physically possible observers.
* **Derived conditionally.** The branch and record implications, parity obstruction, scores and sensitivity consequences follow from the supplied model. No new OI premise is derived. **Additional hypotheses** include unit classical directions, pair covariance and conservation, screened preparation, independent isotropic donors, precise centered uniform rails, controls, timing, isolation and initialized records. The spin and pointer Hamiltonians motivate contact dynamics mathematically. They do not source the specified stocks, barriers or actuator precision. No empirical validation of these choices is claimed.
* **Incompatible within scope.** A protected continuous menu and positive common-attempt sensitivity cannot coexist on the blind line. A leaking line cannot have the stated unassisted single-qubit fit. Neither is a contradiction with the OI foundations. **Unresolved** under #914 are physical sourcing of the preparations, dynamics and access boundary, and a common operational reconstruction. These need independent physical derivations or evidence, with the occupied ports and timing verified. Formal certification of the continuous integrations would additionally require a measure-theoretic model linked to the contact maps.
