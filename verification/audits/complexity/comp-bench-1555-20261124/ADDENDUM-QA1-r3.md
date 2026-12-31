# OI-COMP-BENCH Round 1, addendum Q-A1: do the preparation and mixing obstructions depend on A1?

**Standing.** Author addendum to `FEASIBILITY-R1.md` (sha256
`3f597efa2a701e66c6d391aef101654c8f13d7edb7d389a282369c0de4e62f1a`), which it leaves unchanged.
Writer: Claude. Revision r3 of `ADDENDUM-QA1.md`, following r2 (`ADDENDUM-QA1-r2.md`, sha256
`c4d8a1aa7d211f3d44b20714fe6cbd24e1a7541ebc2add339b847919efb8f5c5`, unchanged); r1 sha256
`b584593a95baee51e0a08bef45afbec39ae04df8b88991ae77f839d8ffbeaf56`. Review standing: r2,
independent review ACCEPT WITH CHANGES (ChatGPT, relayed by the owner, 2026-11-24), applying
R1–R4; r3, independent review ACCEPT WITH CHANGES (ChatGPT, relayed by the owner, 2026-11-24);
this revision applies the two Q-A1 items (X8 finiteness wording; scope of the "unchanged
classifications" statements). The companion Round 1 report is `FEASIBILITY-R1-r2.md`. Paper-only: the addendum runs no computation, adopts no
premise, attempts no construction, edits no repository file and makes no GitHub write. It does not
read or rely on the A1 retirement plan (#1477) or the ledger-coverage tool. It changes nothing in
the A1 retirement programme.

- **Authorization.** Owner `amaybaum`, 2026-11-24, relayed by the coordinating session, quoted:
  "Authorize the bounded paper-only Q-A1 addendum for #1555. Determine whether the identified
  preparation and coherent-mixing obstructions depend on A1, and whether retiring A1 changes the
  available mechanism space. For each obstruction, distinguish: Independent of A1. Dependent on A1.
  Unclassified. Distinguish mathematical impossibility from the absence of a currently established
  mechanism. Use existing reviewed evidence, particularly the A1 necessity assessments and native
  mixer investigations. Do not introduce new premises or attempt new constructions. Submit the
  original Round 1 report and the Q-A1 addendum together for independent ChatGPT review. No
  experimental execution, successor research round or modification of the A1 retirement plan is
  authorized." Also: "If global finiteness is responsible for any of the quantum-operation
  obstructions, retiring A1 could open a research direction that was previously unavailable. If the
  obstructions survive without A1, we know that a different mechanism is needed." The relay does
  not give a GitHub comment id for this instruction; it is quoted here as relayed.
- **Goal link (§A.47).** #1220 -> #1555. The addendum decides whether #1555's Round 1 verdict and
  its first missing ingredient change if A1 is retired, and so whether #1555 should depend on the
  A1 retirement.
- **Snapshot and labels.** The same as Round 1: `main` at `9deb6956`; labels [K], [P], [R], [RR],
  [W], [LIT2] as defined there. Sources are listed in `ADDENDUM-QA1-SOURCES.md`.

***

## 0. Summary

1. **The mixing obstruction (the first missing ingredient) does not depend on A1.** Every proof
   behind X1–X7 uses at most local finiteness: a finite carrier for an operational theory, a
   finite protocol cone, or a finite alphabet. None of them derives that finiteness from A1. Q-A's
   obstruction is stated for "a hidden sector of any size, finite or not". The kernel's
   infinite-lattice results (`phaseQ_ne_heisQ`, `q3_countermodel [Infinite ι]`) show that on an
   infinite site set the substratum-induced dynamics still supplies no phase, and that finite-region
   availability does not entail any infinite-support coherent operation. A native mixer therefore
   needs a mechanism other than the removal of A1; retiring A1 does not supply one. This does not
   imply that a Layer-0 change is needed: a mechanism not yet found within the existing dynamics
   remains possible, in particular for adaptive protocols at `q = 2` (X8, open). That infinite
   carriers cannot supply native mixing is not proved.
2. **The preparation obstruction splits.** Its core, that reversible autonomous dynamics creates no
   net preparation supply in a fixed block under an invariant law, does not depend on A1.
   PREP-REGRESS-1 itself records one escape that exists only without A1: a stationary
   low-entropy stream entering from spatial infinity (`RESULT.md:285–290`, `:500`). That escape is a
   supplied boundary law. A1 retirement removes the finite-total-budget obstruction to it. It does
   not establish that such a stream exists physically or that it can be obtained from the
   framework's existing premises, and ledger item (iv)'s maximal-entropy selection would not
   supply it.
3. **One obstruction outside Round 1's list does depend on finiteness of the carrier.** Exact
   infinite-order encoded rotations (`rot`) and the exact continuum qubit theory are excluded on
   finite carriers. For arbitrary hidden priors the exclusion uses total-carrier finiteness
   (H-FIN; Perron–Frobenius on a finite stochastic matrix). Under a uniform product hidden law
   (H-INF-μ) a separate dyadicity argument excludes `rot` without H-FIN. These are exactness
   results. A computational benchmark needs approximate gates, not exact ones, so these rows do
   not decide the benchmark question. Finite carriers admit arbitrarily accurate finite-test
   representations (`Main:610`), with the quantum data supplied; that does not establish that the
   native dynamics can execute arbitrary approximate gates, or do so efficiently. For the native
   class within the scope of X6 and X7, `rot` is excluded by gradedness, independently of A1; the
   adaptive `q = 2` case remains open (X8).
4. **The one finiteness-linked gap in the mixer proofs points the other way.** The gradedness proofs
   need a bipartite coupling graph. A finite periodic lattice of odd side is not bipartite, and
   Q-A records "mixing through winding" on such a torus as an unused exception (H-FIN,
   `Q-A DESIGN.md:307–315`). It lies inside finite carriers, so A1 retirement neither creates nor
   removes it. At odd prime `q`, for protocols that meet Theorem W's hypotheses (native or NNB
   linear steps, the R-W identification, ancilla laws whose R-W images are quantum states, P1
   registration and P3 arming, the `−v` sign), Proposition C would still confine any operation
   it yields to the classically modelled stabilizer fragment. Outside those hypotheses this
   record makes no such claim.
5. **Mechanism space.** Retiring A1 leaves the first missing ingredient and the Round 1 label
   (BLOCKED) unchanged. It admits two candidate directions, which existing records exclude only
   under finiteness: exact infinite-order encoded operations on infinite carriers with non-product
   hidden laws, and preparation from an incoming stream at infinity. Both would need new premises:
   a hidden or boundary law beyond ledger item (iv). Neither supplies a native mixer, and the
   existence of either is not established.
6. **Dependency recommendation.** #1555 should not depend on the A1 retirement. A non-blocking
   cross-reference is enough. If the retirement lands, rows R-ROT, R-DIM and P1(d) of §3 are
   re-read. Among currently established results, no other row is expected to change. The A1-09
   census is INCOMPLETE / UNCLASSIFIED, so a row resting on a dependency it has not traced could
   change.

***

## 1. Question and criteria fixed before classification

**Question (as relayed).** For each obstruction cited in Round 1, consider X1 and X2 (kernel),
X3–X5 (manuscript), X6–X8 (records), the preparation gap (PREP-REGRESS-1; the repeatable-measurement
`DECISION.md:3`) and the Bell and locality bound (`Main:368`, `:420`; AW-B6). For each one: trace
where finiteness enters its proof, classify it, and state whether it is a proved impossibility,
and for which class, or the absence of an established mechanism. Then decide whether retiring A1
changes the mechanism space, and whether #1555 should depend on that retirement.

**What counts as A1.** A1 is total finiteness of the substratum's configuration set; in the kernel
it is `def A1 : Prop := Finite 𝒮.Conf` (`SubstratumInterfaceAudit.lean:84`, located through the
census §11). The following do not count as A1: finiteness of an operational carrier, of a region,
of a protocol's cone, of an alphabet, of a reading set, of an encoding, or of a time horizon (census
§1: "six different statements"). A local finiteness hypothesis counts as A1 only if the proof
derives it from A1. Finite sites together with a finite alphabet imply A1 (`a1_of_finite`), but not
conversely (census §11).

**Classification rule.**
- *Independent of A1.* The proof uses no finiteness, or only local finiteness that it does not derive
  from A1.
- *Dependent on A1.* A step of the proof uses the finiteness of the whole carrier, and that use has
  been located in the proof. A docstring, a label or the name of a type class does not count (cf.
  AW-B1).
- *Unclassified.* No proof exists to trace (an open question), or the trace could not be completed.

Status is given separately. A *proved impossibility* names its class. An *absence* means that no
established mechanism exists and that nothing proves there cannot be one.

***

## 2. Method

1. Read on `main`: the A1-NECESSITY assessment
   (`verification/audits/foundations/a1-necessity-20261117/ASSESSMENT.md`, reviewed ACCEPT WITH
   SCOPE LIMITS), the A1-09 dependency census (`.../a1-09-dependency-census/CENSUS.md`, partial
   audit, overall INCOMPLETE / UNCLASSIFIED), sections 1, 3, 3.1, 6, 11, 17 and 19 to 21.3; and #1055.
2. Re-read the finiteness hypotheses in the Round 1 sources: the `variable` binders and statements
   of `LiftAudit.lean`, `StructuralClosure.lean`, `InstrumentAvailability.lean:320–345` and
   `QuasilocalCharacterization.lean:760–800`; Q-A's scope and ledger (`DESIGN.md:28–48`, `:88–96`,
   `:305–350`, `:640–651`, `:776–788`); MECH-1 (`:148–158`, `:347`, `:912`); AP1 §5.3
   (`:955–996`); PREP-REGRESS-1 (`RESULT.md:48–72`, `:280–300`, `:375–395`, `:470–502`);
   `DECISION.md:1–59`; `Main:368`, `:420`, `:572`, `:592`, `:610`, `:612`; `GR:267`, `:269`,
   `:279`, `:286`, `:288`.
3. Read #1211 comment 6742071797 (BRIDGE-UNIT1 r5 findings, ACCEPT WITH NITS; the text is off
   `main`) and the #866 body, for the mixer and preparation programmes.
4. Did not read the A1 retirement plan. No fact needed here was missing from the sources above.

***

## 3. Classification

| Row | Obstruction (Round 1 id) | Where finiteness enters | A1 class | Status |
|---|---|---|---|---|
| X1 | No configuration-level (monomial) theory executes a moving involution's layer flow at `t = 1/2`; the substratum theory does not (`LiftAudit.lean:155`, `:183`, `:200`) [K] | `variable {S : Type} [Fintype S]` (`LiftAudit.lean:44`, `:107`): the carrier of a `FiniteOperationalTheory S`, any finite type. The mathematical step is that conjugation by a monomial Kraus operator, and finite sums of such conjugations, preserve the diagonal, while the half-time flow has the entry `(1−i)/2` off the diagonal. This step does not use the size of `S`. Census §21.3: "**A** for finite-region matrix results, **W** for executable layer flow of the native observer" | **Independent** | Proved impossibility for monomial-generated theories on finite carriers at level one. For the native observer on any carrier it is an absence (census: **W**) |
| X2 | `substratumGen_not_control` on `Fin 2` [K] | A two-state carrier (`StructuralClosure.lean:325–335`). Census §19: "explicit finite matrix and implementation scope"; **F** as a finite witness, "neither establishes nor assumes a finite physical universe" | **Independent** | Proved impossibility for the monomial class on `Fin 2`; as a statement about OI it is a non-implication |
| X3 | `GR:267`, `:269`: executability not derived; "stated substratum dynamics with observer access ⇏ one nontrivial layer flow executable" [P] | The display is a non-implication. The finite wave substratum (`waveSubstratum_not_layerFlowExecutable_swap`) is a countermodel, and "it also satisfies any weaker premise set that omits A1, so the non-implication holds when read without A1" (census §11). The universal reading is proved only where `obsTheory` is defined, which needs finite sites and alphabet. On infinite site sets with a finite alphabet: `phaseQ_ne_heisQ` gives real-entry transports and no phase from any reversible finite-range dynamics, and `q3_countermodel [Infinite ι]` shows that infinite-support coherent operations are not entailed | **Independent** (non-implication). The universal reading on infinite carriers is **unclassified**: no kernel statement covers it beyond the two infinite-lattice results | Non-implication proved. For infinite carriers, an absence: not entailed, not excluded |
| X4 | `Main:694`: two-slit derivation from the substratum is open [P] | None. The statement records that a derivation is missing | **Independent** | Absence |
| X5 | `Main:666`: operational interference needs the operational bridge, whose physical sourcing is open [P] | None | **Independent** | Absence |
| X6 | MECH-1 Lemma G: on bipartite graphs at odd prime `q`, with record feedback included, every available reversible encoded operation is graded and monomial [R] | Finite protocols on finite sets of cells; the R-W frame on `F_q^{2n}`; ancilla laws taken as quantum states. For an infinite hidden sector, N2 is replaced by H-INF-μ (`MECH-1:912`). Bipartiteness holds on the infinite cubic lattice and on even-side tori. On odd-side tori it holds only within cones that contain no winding odd cycle (Q-A `:307–315`) | **Independent** | Proved impossibility (reviewed paper proof) for native N on bipartite graphs, odd prime `q`, under P1–P3 and the `−v` sign. Odd-side tori with long protocols are outside its scope (see R-WIND) |
| X7 | Q-A node 1 (Lemmas G1, G2): native non-adaptive processes at `q = 2` give no encoded quarter phase with native `X` reads [R] | Stated "on any number of cells and with a hidden sector of any size, finite or not" (`Q-A:39`, `:345`). Lemmas G1, G2 and Q do not use N2 (`Q-A:777`) | **Independent** | Proved impossibility (reviewed paper proof) for non-adaptive native N on bipartite graphs |
| X8 | `q = 2`, adaptive: whether every encoded unitary is graded | No proof exists (`MECH-1:650–655`) | **Unclassified** (open question) | Absence |
| P1 | PREP-REGRESS-1: no net preparation supply in a fixed block under an invariant law [R, reviewed CONFIRMED] | Node 1 (1.1–1.3) uses invariance of the law, not finiteness; it holds in infinite volume (1.5(d): "1.3 holds"). The global budget of node 2 uses `D(p₀‖u)` with the counting law on a finite `S`. In infinite volume it is replaced by the local form 2.6, under hypothesis H-ν, which "is automatic for finite `S`" and otherwise "a hypothesis to check for each model" (`RESULT.md:375–383`) | **Independent** for the exclusion. The finite total budget `log₂|S|` is **dependent on A1** | Proved [W, reviewed]: no supply created in law by the dynamics |
| P1(d) | The incoming-stream escape | Exists only "without A1": a Bernoulli product law shifted in from infinity supplies readiness at a constant rate; "escape from the finite total budget only; the supply is the law of the incoming stream, a boundary condition at spatial infinity" (`RESULT.md:285–290`); an incoming stream "needs A1 to fail" (`:500`) | **Dependent on A1**: A1 closes this route, and this use was located in the record | Not a mechanism. Retiring A1 removes the finite-total-budget obstruction only; it does not establish that such a stream exists physically or follows from existing premises. It is a supplied boundary law, singular to the product-uniform law, so it is not what ledger item (iv)'s maximal-entropy selection supplies [W] |
| P2 | `DECISION.md:3`: the first missing operation is a native producer of the joint ready precursor; the first record cannot be read from the same four coordinates at re-arming [R] | The fixed binary ring of length `L ≥ 9` is the stated model. The source gap is an absence of evidence for a producer. The re-arming argument uses one tick's bijectivity and a fixed read function of four coordinates, with no total count. The `2^{−8}` counting-law comparison is a control, not a premise | **Independent** | Absence (source gap), together with a proved limitation for a fixed read function on the stated ready signatures |
| B1 | Cone lemma and Bell–lattice corollary, `|S_CHSH| ≤ 2` (`Main:368`, `:420`) [P] | The first form of `Main:368` uses finiteness of the site set `V`, and `Main:420(1)` uses a finite site set. `Main:368` also proves the induction "on a site set `V` of any cardinality" when every output reads a finite reading set, and `Main:420(2)` states the bound "on a site set of any cardinality" with finite setting and readout regions. Census D30 and line 534 classify it as **A** ("the proof edge uses the causal cone, not total finiteness") | **Independent** (the arbitrary-cardinality form) | Proved bound for the stated class: nearest-neighbour update, wing-local interventions, finite regions, measurement independence |
| B2 | AW-B6, efficiency side: polynomial dependency sets and a samplable prior (BQP-P5 [RR]) | The cone part needs uniformly bounded reading sets, not A1. The samplable prior H2 is the counting measure "on finite representatives only; on ℤ^d, product uniform is an added hypothesis" (BQP-P4 §1.1 [RR]; `Main:736`, ledger (iv)) | Cone part **independent**. The prior part **depends on A1** for its normalization and becomes a separate hypothesis without A1 | Not an obstruction to a mechanism; a condition for efficient classical simulation |

**Rows outside Round 1's list, relevant to the mechanism space.**

| Row | Statement | Where finiteness enters | A1 class | Status |
|---|---|---|---|---|
| R-ROT | Exact infinite-order encoded rotation `rot` (`cos φ = 3/5`) | AP1 §5.3 (`:960–976`): on a finite ontic carrier `Λ` the encoded action is one stochastic matrix `Γ`; Perron–Frobenius makes `P_j` periodic plus vanishing, and Niven's theorem excludes that. The Q-A ledger names the finite-carrier form H-FIN, "finiteness of the total carrier" (`:787`), and applies AP1 §5.3 "only under H-FIN" for non-uniform priors (`:646–651`). Under H-INF-μ the dyadicity of counts on a finite cone excludes `rot` without H-FIN | **Dependent on A1** for arbitrary hidden priors (the use is located: finite `Γ`). **Independent** under a uniform product hidden law | Proved impossibility on finite carriers, and under product laws on finite cones. For infinite carriers with non-product laws: not excluded (absence). Hardy's theorem requires infinitely many ontic states for a qubit's pure states and projective measurements (AP1 `:982–989`, imported) |
| R-DIM | "no fixed finite carrier can reproduce the entire exact continuum operational theory of even a qubit" (`Main:572`, `:612` item (3)) | The hypothesis is a fixed finite carrier; its unbounded-dimension half is imported. A1 would make every carrier finite | **Dependent on A1** in its application to nature. The theorem itself is about finite carriers | Proved impossibility for fixed finite carriers. Exactness only: the finite-test density corollary (`Main:610`) gives arbitrarily accurate finite-test representations on finite carriers, with supplied quantum data; it does not show that native dynamics executes approximate gates |
| R-WIND | Odd-side periodic torus: gradedness can fail through winding | Bipartiteness fails only on finite periodic lattices of odd side. "Mixing through winding needs a finite carrier (Substratum A1 ...) and ... coherent use of the whole torus over at least `L` ticks"; recorded as exception H-FIN and "not used" (`Q-A:307–315`) | Not an obstruction. The open loophole requires a finite carrier: it exists under A1 and is unaffected by retirement | Unanalysed. At odd `q`, for protocols meeting Theorem W's hypotheses (native or NNB linear steps; R-W identification; ancilla laws with quantum-state R-W images, P2 included; P1, P3; the `−v` sign), Theorem W and Proposition C (`MECH-1:467`, `:751`) keep any operation it yields in the stabilizer fragment [W, reading of their hypotheses, which do not require bipartiteness] |

***

## 4. Does retiring A1 change the mechanism space?

**For the first missing ingredient (the native mixer): no, as far as current results establish.**
X1–X7 do not depend on A1. The A1 dependence of X8 is unclassified, because the relevant theorem
is not established. Where infinite site sets are treated, the kernel results go the
same way:
- reversible finite-range substratum dynamics on any site set transports real-entry matrices and
  induces no single-site phase (`phaseQ_ne_heisQ`, `QuasilocalCharacterization.lean:792`);
- finite-support availability on the frozen infinite-region structure does not entail any
  infinite-support coherent operation (`q3_countermodel [Infinite ι]`, `InstrumentAvailability.lean:335`).

These are absences on infinite carriers, not impossibilities. Nothing on `main` proves that an
infinite carrier cannot host a native mixer. Equally, nothing on `main` identifies finiteness as
the reason a mixer is missing. The proved reason, wherever a proof exists, is that bijective
read/write dynamics with configuration readout acts by monomial (graded) operations. This matches
#1211's reviewed finding FI-1 (c.6742071797), stated "on any finite carrier with a bijection", with
the exclusion's mechanism given as the monomial form, not the finiteness. In the owner's words, the
obstruction survives without A1, so a mechanism other than the removal of A1 is needed. That does
not make a Layer-0 change necessary. The open cases include adaptive protocols at `q = 2` (X8),
non-bipartite native graphs beyond those analysed (R-WIND), and native mixing on infinite carriers,
whose impossibility is not proved; a mechanism within the existing dynamics may yet be found there.

**What A1 retirement does admit (candidates only; each would need a new premise).**
1. *Exact infinite-order encoded operations on infinite carriers* (R-ROT, R-DIM). The finite-carrier
   exclusions no longer apply to infinite carriers with non-product hidden laws. A hidden law outside
   ledger item (iv) and H-INF-μ is a new premise. Any mechanism of this kind must also escape X6/X7's
   gradedness, which A1 retirement does not touch. #1555 needs approximate gates, not exact ones,
   so exactness does not decide the benchmark. That finite carriers admit arbitrarily accurate
   finite-test representations (`Main:610`) does not show that the native dynamics executes
   approximate gates, or does so efficiently.
2. *Preparation from a stationary incoming low-entropy stream* (P1(d)). This is a boundary law at
   spatial infinity. It is not produced by the dynamics, it is singular to the product-uniform law,
   and specifying it is a new premise. Retiring A1 removes the finite-total-budget obstruction to
   it; it does not establish that such a stream exists physically or can be obtained from the
   framework's existing premises.

Neither candidate supplies the coherent mixer. Under §A.29 each would be judged as a Layer-0
revision: an advance statement of the results it preserves, and at least one independent prediction.

**Skeptical checks.**
- The favourable reading would be that the ε-realization's finite-`b` gap or the classical-dimension
  bound is what keeps OI from quantum circuits. That reading fails. Both are about exact or
  supplied-data representation, and the native-mixer exclusions hold for a hidden sector of any
  size.
- The kernel docstring of `obsTheory` ("under the finiteness A1 supplies") was not counted as a use
  of A1. The theorem holds by definition of `obsTheory` as `permTheory` on a finite configuration
  type, and its content is the monomial invariant.

***

## 5. Should #1555 depend on the A1 retirement?

**No.** The Round 1 label, BLOCKED, and its first missing ingredient do not change under either
status of A1. A non-blocking cross-reference is enough:
- among currently established results, R-ROT, R-DIM and P1(d) are the only rows whose scope
  would widen if the retirement lands; the census is incomplete, so this is not an exhaustive
  statement;
- none of them bears on the native mixer;
- §A.47 item 2 gives no reason to sequence #1555 behind #1477.

This addendum neither proposes nor authorizes any change to the A1 retirement plan.

***

## 6. Assumption-watch additions

- **AW-QA1-1 (local finiteness versus A1).** Every finite-carrier hypothesis in X1, X2, X6 and X7 is
  local: an operational carrier, a cone or a protocol. Reading `[Fintype S]` in these modules as A1
  would turn a local hypothesis into a global one. Classification: CONFIRMING (census §1, §11).
- **AW-QA1-2 (the finiteness-linked gap runs the other way).** The one finiteness-linked loophole in
  the mixer proofs, winding on odd-side tori, needs a finite carrier (R-WIND). Retiring A1 does not
  open it. Classification: NEW for #1555: it sharpens Round 1 §5's scope statement on non-bipartite
  graphs.
- **AW-QA1-3 (exactness versus approximation).** The obstructions that do depend on finiteness
  (R-ROT, R-DIM) concern exact statistics. A computational benchmark needs ε-approximation. Finite
  carriers admit ε-accurate finite-test representations with supplied data; native executability
  of approximate gates, and its efficiency, are not established. Classification: ELABORATING (QOPS AW-QOPS-1 [RR]; `Main:610`).
- **AW-QA1-4 (the incoming stream and ledger item (iv)).** P1(d) requires a non-uniform law at
  infinity. Ledger item (iv)'s maximal-entropy selection would not supply it, so the route trades
  A1 for a change to the measure posit. Retiring A1 removes only the finite-total-budget
  obstruction; the stream's existence is not established. Classification: NEW cross-programme marker for #866 and
  #1055; [W].

***

## 7. Verified versus inferred

**Verified by reading:**
- the binders and statements of the cited Lean declarations;
- the census and A1-NECESSITY passages quoted, with the census classifications (A, F, W) taken
  as the census states them;
- the Q-A, MECH-1, AP1, PREP-REGRESS-1 and DECISION passages cited;
- `Main:368`, `:420`, `:572`, `:592`, `:610`, `:612`; `GR:267`, `:269`, `:279`, `:286`, `:288`.

**Taken from records without re-derivation:**
- the correctness of the reviewed paper proofs (Lemma G, Lemmas G1, G2 and Q, the PREP-REGRESS-1
  nodes, AP1 §5.3);
- the census classifications. The census is itself INCOMPLETE / UNCLASSIFIED overall, so its
  per-row verdicts are used only where its row covers the module or line cited here.

**Inferred here [W]:**
- that the monomial-diagonal step in X1 does not use the size of `S`;
- that P1(d)'s law is not supplied by ledger item (iv);
- that Theorem W and Proposition C do not need bipartiteness (R-WIND);
- the mechanism-space conclusion of §4 and the recommendation of §5.

**Not done:** no computation, construction, Lean build or reading of the A1 retirement plan.
