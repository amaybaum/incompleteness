# FACT-PHYS under #914: physical principles for spatial factorization. Plan (rev 1.2)

## Standing

- **What this is.** A bounded, paper-only research plan. Model-written. It authorizes, adopts and establishes nothing, and it contains no argument and no result beyond the elementary control cases written out in §7.
- **Revision.** rev 1 answers the independent review of rev 0 (commit `ace95e66`, verdict REVISE: items 1–9 and nits). Each change is limited to what a review item requires. rev 1.1 answers the delta check of rev 1 (commit `d5ae86bc`, verdict REVISE on one point and three nits): the bounded-range fallback equivalence is dropped and every route is scored under E0 only (§6). rev 1.2 applies the two nits of the acceptance of rev 1.1 (commit `9b108e44`, verdict ACCEPT-WITH-NITS): I-1's bound is fixed in advance, and "the equivalence" is written as E0.
- **Authorization to plan.** Owner `amaybaum`, 2026-11-30T15:08:10Z, recorded at #914 comment 7282543616 (quoted in EVIDENCE §1): "Confirmed. Approve lightweight planning for COMP-2, STRING-2, FACT-PHYS, AOP-KIN and MIX-PHYS"; "FACT-PHYS | Investigate physically justified principles underlying spatial factorization." Planning only; "Execution and premise adoption require separate approval." Writer: Claude, as named in that record.
- **Accountable Issue.** #914.
- **Base.** `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Every corpus line number below and in EVIDENCE.md is at this commit. `Main:n`, `SM:n`, `Sub:n`, `GR:n` are lines of `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md`, `papers/GR.md`.
- **Location.** `verification/programmes/substratum/fact-phys-914-20261130/`, branch `research/fact-phys-914-20261130`. `substratum` is the existing programme for the posits of the substratum model (its units include `a5-linear-affine-20261104`, `a6-background-independence` and `a6-instantiation`); (viii) is such a posit. No new programme directory is needed (§A.36).
- **Governing rules.** AGENTS.md §A.29 (substratum rule; introduce, then challenge; physical-first support levels; Layer-0 test), §A.19, §A.31, §A.41, §A.42 item 8, §A.46, §A.47, and the Code Review Rules on claim/evidence boundaries, ambient calculations and the Main-upstream rule.
- **Inputs.** EVIDENCE.md (same directory, rev 1.2).

## Goal link (§A.47)

- **Item served.** #914 (`tier: high`), at Main's posit ledger item (viii), site factorization (Main:738), relative to which every spatial result of Main and the companion reconstruction is read, and which the ledger calls foundational for items (ix)–(xi) and (xiii).
- **What the work would decide for it.** (1) Which component of (viii) each consumer uses (Q-INV). (2) For each listed physical principle, whether it selects an identification of the configuration space with a product, the spatial one, a neighbourhood structure, or nothing, under which extra premises, at which support level, and whether the support is native to OI or imported (Q-SEL). (3) Whether a listed weaker or alternative assumption carries the results fixed in §4 (Q-ALT). It is not revised once results are in. It does not decide whether (viii) is kept, weakened or replaced; that is an owner decision (§A.50 item 6).

## 0. Scope

**In scope.** The identification that (viii) posits, and the structure read relative to it, as decomposed by this plan in §1. The decomposition is the plan's; the owner record names no components.

**Out of scope.**
- The form of the graph beyond what (viii) fixes: bounded degree (ix), nearest-neighbour range (x), center independence (xi) and the second-order form (xiii). They are held fixed wherever a result needs them (§4) and are not assessed.
- The observer's capacity (xv), which is CAP-PHYS's question, and any count of underlying configurations or the "versus conflict" of decision N (#1245 comment 7276768866). Main:226 is recorded as a consumer only.
- The computational question of #903 (LOC-1): which identifications of frozen configurations are compatible with a visible law. A decision here that needs such a computation is stop S-2.
- Quantum kinematics as such (AOP-KIN). Quantum principles enter only as imported background, labelled (§5).
- The finiteness and uniformity of the site alphabet and the cardinality of the site set (V4–V6, §1): recorded per consumer in Stage 1 and not scored.
- Any manuscript, Lean, census, registry or Issue edit; any computation, enumeration or Lean build; adoption of any premise.

## 1. What (viii) asserts

Main:738, (viii): "the configuration space is identified with a product of local configuration spaces over a set of sites; given that identification the dynamics determines its coupling graph, the dynamics alone has not been shown to select the identification, and the coupling graph, its causal cone and the regions of §3.3 and §4.6 are read relative to it".

The plan reads the substantive content of (viii) from this text: an identification is chosen, the dynamics has not been shown to choose it, and the regions are read relative to the choice. SM:68 states the same problem and is the source of the reference model M-W (§6); it is corroboration, not the anchor.

**Components (the plan's decomposition).**

| Id | Component | Content | Treatment |
|---|---|---|---|
| V1 | Product structure | A bijection $\beta: S \to \prod_{i \in I} S_i$ with $|I| \ge 2$ and each $|S_i| \ge 2$ | Scored (Y-F1). The one-factor product is excluded: every set is a product with one factor. |
| V2a | Spatial reading | Given $\beta$, regions are subsets of $I$, and "space" is read from $I$ with V3 (Sub:459) | Recorded. Available for every $\beta$ satisfying V1, so it selects nothing. |
| V2b | Selection | Which $\beta$, up to E0 (§6), is the one relative to which the spatial results are read | **The scored content** (Y-ID, Y-SP). |
| V3 | Neighbourhood structure | The coupling graph $G_\varphi$ in the coordinates of $\beta$, and its state-class form $G_\varphi^K$ (Main:370); determined by $\varphi$ given $\beta$ | Scored as Y-N where a route yields a graph other than the coupling graph of its $\beta$. |
| V4 | Finite alphabet | Each $S_i$ finite | Not in the text of (viii) at Main:738; recorded per consumer in Stage 1. |
| V5 | Uniform alphabet | All $S_i$ equal | As V4. |
| V6 | Site-set cardinality | $I$ finite, or of any cardinality with finite reading sets | As V4. |

## 2. Stage 1: Q-INV, what depends on which component

For each consumer, the stage records: location; quotation; the components V1–V6 it uses; whether it needs one identification or only one up to E0; and whether it is a Main result, a companion result, a book mirror or a kernel statement.

- **Starting list.** EVIDENCE §2 (Main), §3 (companions, book, kernel) and §4 (prior records). Stage 1 may add consumers found by reading, and records each addition.
- **Kernel statements.** Read for their type assumptions (site type, alphabet type, `Fintype` and `Infinite` instances). Reading only; no build.
- **R6 check.** Stage 1 verifies from the source of Main §3.4 and its cited kernel modules, not from the ledger's statement, that the characterization theorem and the §3.4 equivalence use none of V1–V3; it records separately the typed interface of Main:600 ("uniform finite attachment", "factor readout"), which composes carriers without a site set.
- **Restatement sites.** Main:20, Main:220, Main:740 (status ledger) and Main:784 restate spatial results; they are listed for Stage 5 propagation, not scored.
- **Output.** A consumer × component table. It is committed and pushed before Stage 2 begins (checkpoint CK-1).

## 3. Candidate principles (closed list, fixed now)

Each is stated first as the physical property it describes, then by its usual representation (§A.29). "Proposed selection" is what the principle is put forward as selecting; Stage 3 scores what it yields. Extra premises are those Stage 3 must check; listing them does not say that they hold or suffice. Each row carries a distinguishing consequence that can be checked apart from whether the principle selects V2b (the independent prediction or postdiction §A.29 requires), and a rejection criterion, both fixed now.

| Id | Physical property | Usual representation | Proposed selection | Extra premises to check | Distinguishing consequence (checkable apart from V2b) | Rejection criterion |
|---|---|---|---|---|---|---|
| I-1 | **Interaction.** Each elementary interaction involves a bounded number of elementary degrees of freedom. | Identifications in which every reading set of $\varphi$ has size at most $k$, or $\varphi$ is a composition of at most $D$ layers of bijections each acting on at most $k$ factors, with $k$ and $D$ written in Stage 2 before any scoring and without reference to the designated identifications (reversible circuit, cellular automaton; cf. `depth_two_circuit`, EVIDENCE §3.3). Ambient variant I-1Q: Cotler–Penington–Ranard, a generic spectrum admits at most one $k$-local tensor-product factorization up to equivalence. | V1, V2b, V3 | The class of identifications quantified over (their shape); a tie-breaking rule; for I-1Q, a generator for OI's dynamics (Main:276 exhibits none) and the genericity hypothesis for it. | A bijection with no identification whose reading sets have size at most $k$ (the $k$ fixed in Stage 2) has no emergent space: the principle predicts which $\varphi$ of a given $|S|$ and factor shape admit none, a property of $\varphi$ alone. | The competing identification of the reference model falls in the class of C-1 or C-2, and no independently motivated premise removes it; for I-1Q, the object to which it is applied falls outside its hypotheses. |
| I-2 | **Independence of operations.** Some operations can be performed independently of each other; the parts of a system are what independent operations act on. | A family of mutually commuting subalgebras, or classically of partitions of $S$ jointly separating points, induces a product structure (Zanardi; Zanardi–Lidar–Lloyd). | V1, V2b relative to the operations | The accessible operations, specified without location; how they are fixed for an embedded observer (Main §3.4 interventions). | The product structure is relative to the accessible operations: two operation families with the same $\varphi$ give different products, checkable on the operation families alone. | The family that yields the spatial identification of a reference model can be specified only through V2b (falls in CIRC-L or CIRC-O). |
| I-3 | **Many observers.** Many embedded observers exist, each with its own records; the parts of the world are fixed by the cuts between each observer and the rest. | A family of visible/hidden product identifications $S \cong \mathcal C_{V_k} \times \mathcal C_{H_k}$ (Main:662), each meeting the record conditions (C1)–(C4), with a compatibility rule that yields a common refinement. | V1; V3 through the cones between loci | The family and its size; the compatibility rule; independence of the observers' records. | No product finer than the observers' cuts is yielded: the number of factors is bounded by the number of compatible observers, checkable from the family. | The selection depends only on visible laws over unrestricted identifications, with no non-circular restriction of the partition class (falls in the class of C-4; this reading applies only where the record conditions are read as conditions on visible laws, and otherwise the criterion is scored directly). |
| I-4 | **Robustness and independence.** The parts that persist as systems are those that exchange least information with the rest under the dynamics; at window zero, those that are uncorrelated in a reference state. | Identifications minimizing a stated measure of inter-factor information flow over a window, for a reference law (Carroll–Singh quantum mereology; Zurek's predictability sieve); at window zero, identifications in which the reference law is a product (cluster property). | V1, V2b, V3 | Reference law, flow measure and window, each fixed before scoring and motivated independently of the factorization; the law's relation to (iv) and to a records-conditioned or low-entropy law; a classical formulation on $(S,\varphi,\mu)$ for a NAT reading. | The selected product depends on the state class and the window: the principle predicts which preparations change the parts, checkable on laws alone. | The reference law used falls in the class of C-3 (selects nothing), or for a reference model the route yields an identification E0-inequivalent to the designated one (recorded as "selects a non-spatial factorization"), or its free choices can be tuned to select any identification (SK-4). |
| I-5 | **Homogeneity.** The law is the same at every part: a symmetry group acts transitively on the parts. | A subgroup $\Gamma$ of the centralizer of $\varphi$ in $\mathrm{Sym}(S)$ permuting the factors freely and transitively; sites as $\Gamma$, neighbourhood as a Cayley graph. | V3 (and V1 if $\Gamma$ fixes it) | $\Gamma$ specified independently of space. | Space is a Cayley graph of a symmetry group of $\varphi$: the principle predicts which groups occur, a property of the centralizer alone. | $\Gamma$ can be specified only as "translations" (falls in CIRC-L), or the centralizer contains subgroups giving non-isomorphic graphs and no independent premise picks one. |

**Routes.** A route is one candidate, or a combination of two, with its extra premises. Every route Stage 3 considers is recorded with its scores, whether it succeeds or fails. A combination of more than two is scored only with a recorded reason. A candidate outside the list is recorded for the owner and not scored (S-4).

## 4. Weaker and alternative assumptions (fixed now)

**Held fixed.** Alternatives replace (viii) only; (ix)–(xiv) are held fixed wherever a preserved result needs them (R2 and R4 depend on (x) and (xiii)).

**Preserved results, fixed in advance (§A.29 Layer-0 test).** These are the controls on any alternative.

| Id | Result | Location |
|---|---|---|
| R1 | Coupling-graph causal cone, finite-site and finite-reading-set forms | Main:370 |
| R2 | Bell ceiling and the Bell–lattice corollary | Main §3.3, Main:420–422 |
| R3 | Quasilocal infinite-region completion, its uniqueness (`canonEquiv`), and the continuous path of $*$-automorphisms | Main:600, Main:276 |
| R4 | The §3.2 results on $\mathbb F_2^\Lambda \times \mathbb F_2^\Lambda$: boundary-site factorization of the cross-blocks, separability threshold, bulk criterion first met at $\ell = 3$ | Main:296, Main:306–328 |
| R5 | Structural observer selection, setup and theorem | Main:754–772 |
| R6 | Characterization theorem and the §3.4 equivalence; must be unchanged (Stage 1 verifies that they use none of V1–V3) | Main §3.4 |

Companion consumers (SM §4.5–4.6, Sub Stage 2 at Sub:143–173, GR:112) are reported per alternative and are not required (Q-O3). Main:226 is recorded only (§0).

**Scored alternatives.**

| Id | Alternative | Changes |
|---|---|---|
| A-2 | A net of mutually independent partitions (classically) or commuting algebras indexed by regions, with isotony and independence of disjoint regions, without one global product | V1 globally |
| A-3 | The visible/hidden product (Main:662) with a factorization of the visible sector only; the hidden sector unfactorized | V1, V2b on $H$ |
| A-4 | Identification fixed per state class or preparation (cf. $G_\varphi^K$, Main:370; the preparation-indexed graphs of H-Bell, Sub:133) | V2b as a global choice |

Identification up to bounded-range relabelling is not scored (§6).

**Recorded facts, not scored.** (a) Main:370 already states R1 on a site set of any cardinality with finite reading sets, a weakening of V6 only. (b) Without any factorization, R6 stands (subject to the Stage 1 check) and R1–R5 have no statement.

**Comparison criterion (fixed now, §A.29 substratum rule).** It compares the structure that carries R1–R5. Alternative A is weaker than B when every B-model, that is an $(S,\varphi)$ with the structure B posits, yields by a stated construction that keeps $(S,\varphi)$ an A-model on the same $(S,\varphi)$, and not conversely. When each yields the other, they are reported as **equivalent** and not ranked. Otherwise they are **incomparable**.

**Physical label of A-0 ((viii) as stated).** The best physical label (§6) of any route with Y-SP yes. If there is none, the label that Stage 2 assigns, on the same scale, to (viii)'s own stated motivation in the corpus.

## 5. Circularity guard and provenance (fixed now)

**Flags.** A flagged premise scores physical ABSENT; a route carrying a flag is printed and not counted toward L1, L2 or L3.
- **CIRC-L (locality presupposed).** The principle's statement uses distance, region, neighbourhood, translation, light cone, "local operation" or a coupling graph defined through the identification it is to select.
- **CIRC-P (product presupposed).** The principle uses subsystems, a tensor product, entanglement, mutual information between parts or product states whose parts are inputs rather than outputs.
- **Bound-variable exemption (CIRC-L and CIRC-P).** A quantity defined by one uniform formula for every candidate identification, without reference to the target identification, is not presupposition: the parts and their graph are then the principle's bound variable. Applying it, Stage 2 writes the formula and the class of identifications it ranges over.
- **CIRC-E (emergent or downstream input).** The principle uses a quantity OI obtains through (viii): the emergent Hamiltonian or energy, a metric, the wave equation, a dispersion relation, $c$, the spatial dimension, or any companion result (Main-upstream rule).
- **CIRC-O (located observer).** The observer's registers or interventions are specified by location.
- **CIRC-T (target-motivated).** A premise is flagged when its motivation, written in Stage 2 before any scoring, cites any of R1–R5 or a property defined only through them.

**Provenance class of each route** (Code Review Rules: an ambient calculation is not a native OI prediction): NAT (in OI's own variables: $S$, $\varphi$, identifications, partitions, records, a law on $S$); AMB-C (ambient classical physics or information theory); AMB-Q (quantum theory); AMB-G (gravitational physics); EMP (an observed regularity).

## 6. Support levels and selection yields

**Support levels (§A.29).** Physical labels are fixed in Stage 2, before any yield is scored.
- **Physical.** SUPPORTED-LINKED: every premise independently motivated, no flag, and the selection derived in OI's variables (NAT link, interface stated under SK-3). SUPPORTED-AMBIENT: as LINKED except that the link runs through imported background applied within its stated hypotheses; never reported as a native derivation. PROVISIONAL: a plausible mechanism, with some premise motivated only by plausibility or some hypothesis not shown to hold for OI's objects. ABSENT: a flag stands or no independent motivation is found. OPEN: otherwise.
- **Mathematical.** VALID (the stated yield follows from the premises, with its proof located: a kernel theorem, a literature theorem read first-hand, or a derivation in the report); INVALID (a countermodel); OPEN.
- **Empirical.** SUPPORTED (an observation bears on a premise or a distinguishing consequence as stated); ABSENT; OPEN. Fixed choice: observed emergent locality is reproduced by every candidate that yields R1, so it is not distinctive support for any one of them. An independent prediction is not empirical confirmation, and mathematical consistency is not physical justification.

**Equivalence (fixed now).** E0: relabelling within each factor and permutation of the factors. Every route is scored under E0 only. A coarser equivalence by bijections of bounded range is not used: on a single finite model every bijection has range at most $|I|$, so such an equivalence identifies all identifications of a shape and would make Y-ID and Y-SP hold automatically; it has content only with a range bound fixed in advance and uniform over a size family of each model, a construction outside the lightweight scope authorized (EVIDENCE §1). A route that fails Y-ID or Y-SP under E0 is reported as failing, and a range-bounded equivalence on size families may be named as its candidate further premise (below), not scored (Q-O1).

**Reference models and their designated spatial identifications (fixed now).**
- **M-F2.** The §3.2 update of Main:296 on a finite lattice $\Lambda$, state $(u,v) \in \mathbb F_2^\Lambda \times \mathbb F_2^\Lambda$. Two shapes are named, and they are E0-inequivalent (different numbers of factors): $\beta_{\rm pair}$, one factor $\mathbb F_2 \times \mathbb F_2 \ni (u_x, v_x)$ per site $x \in \Lambda$, as in (xiii) ("each site of (viii) carries a previous and a current value"), designated; and $\beta_{\rm bit}$, one factor $\mathbb F_2$ per coordinate $u_x$ and per coordinate $v_x$.
- **M-W.** Four sites on a ring, values in $\mathbb Z/3\mathbb Z$, the second-order update $x(t+1) = A\,x(t) - x(t-1)$ with $A$ the ring's adjacency matrix, on phase space $(x(t-1), x(t)) \in (\mathbb Z/3\mathbb Z)^8$. Shapes as for M-F2: $\beta_{\rm pair}$ (four factors $(\mathbb Z/3\mathbb Z)^2$, designated) and $\beta_{\rm bit}$ (eight factors $\mathbb Z/3\mathbb Z$).

A route ranges over identifications of a stated shape. Y-SP is scored relative to the designated identification of that shape; a route of pair shape is compared with $\beta_{\rm pair}$, one of component shape with $\beta_{\rm bit}$, and any other shape is recorded as such. The rounded non-linear candidate cited at Main:738 (v) is a near variant under SK-5.

**Yields, per route and model:** yes, no or OPEN for
- Y-F1: the route yields a product structure with $|I| \ge 2$ (V1);
- Y-ID: the yielded identification is unique under E0;
- Y-SP: the designated identification of the route's shape is yielded, and nothing E0-inequivalent to it is (Y-SP implies Y-ID);
- Y-N: the route yields a neighbourhood structure other than the coupling graph of its identification (named).

For each no, the countermodel or the missing premise; for each Y-SP no with Y-ID yes, the identification yielded, printed as "selects a non-spatial factorization". The weakest further premise that would turn a no into yes is named as a candidate hypothesis with a stated status (introduce, then challenge); it is not adopted, and naming it is not support for it.

**Consistency check.** Y-SP yes with Y-ID no for the same route and model under E0 is a scoring error. It is corrected before §9 runs, with the original and corrected scores recorded in the report; if it cannot be corrected, the line is L0.

## 7. Controls and countercontrols (each failure gives VOID; run before any verdict)

Each is run through the same scoring procedure as the routes. The answers are known independently of this unit; the elementary ones are written out here and re-derived in the report. Throughout, the coupling graph has an edge only between distinct coordinates: a coordinate's dependence on itself is not an edge, and degree counts edges to other coordinates. The counts of C-1, C-5 and C-6 use this convention.

**C-1 (M-W, minimal coupling degree).** Criterion: minimal maximum degree of the symmetrized coupling graph, over identifications of component shape. Over $\mathbb Z/3\mathbb Z$ the vectors $(1,1,1,1)$, $(1,2,1,2)$, $(1,0,2,0)$, $(0,1,0,2)$ are eigenvectors of $A$ with eigenvalues $2, 1, 0, 0$, and they form a basis (the matrix of their coordinates has determinant $1$ mod $3$). In the coordinates $c_k$ of this basis, applied to both $x(t-1)$ and $x(t)$, each mode evolves alone, $c_k(t+1) = \lambda_k c_k(t) - c_k(t-1)$, so each new coordinate depends only on the two coordinates of its own mode: maximum degree 1. In $\beta_{\rm bit}$, the new $x_i(t)$ depends on $x_{i-1}(t)$, $x_{i+1}(t)$ and $x_i(t-1)$: maximum degree 3. **Required:** Y-SP no (the designated $\beta_{\rm bit}$ is not a minimizer).

**C-2 (conjugation by $\varphi$).** For any identification $\beta$, put $\beta' = \beta \circ \varphi$. The map in the coordinates of $\beta'$ is $\beta' \varphi \beta'^{-1} = \beta \varphi \varphi \varphi^{-1} \beta^{-1} = \beta\varphi\beta^{-1}$, the same as in $\beta$, so every criterion that depends only on the coordinate form of $\varphi$ scores $\beta$ and $\beta'$ equally. Since $\beta' = (\beta\varphi\beta^{-1}) \circ \beta$, $\beta'$ is E0-equivalent to $\beta$ exactly when $\beta\varphi\beta^{-1}$ is itself an E0 transformation, which fails as soon as some new coordinate depends on two old ones. **Required:** for such a criterion and such a $\varphi$, Y-ID no under E0.

**C-3 (uniform law).** A bijection carries the uniform law on $S$ to the uniform law on $\prod_i S_i$, which is the product of the uniform laws on the factors. **Required:** I-4 at window zero with the uniform law: Y-ID no (every identification passes).

**C-4 (cycle type and centralizer closure).** What obs-emerge G3 (EVIDENCE §4) proves: under the uniform prior the visible law of $(\varphi, \beta)$ depends only on $\beta\varphi\beta^{-1}$, and whether some identification of a given shape satisfies a condition on visible laws depends only on the cycle type of $\varphi$. Re-derived in the report, not taken from that record: if a criterion depends only on $\beta\varphi\beta^{-1}$ and the shape, and $c$ lies in the centralizer of $\varphi$ in $\mathrm{Sym}(S)$, then $(\beta c)\varphi(\beta c)^{-1} = \beta\varphi\beta^{-1}$, so the passing set is closed under $\beta \mapsto \beta \circ c$. **Required:** for such a criterion, Y-ID yes only if every centralizer orbit in the passing set lies in one E0 class; the report states the orbit for each reference model.

**C-5 (positive control, exact yes).** $S$ of six elements, $\varphi$ a single 6-cycle; identifications of shape $\{0,1\} \times \{0,1,2\}$; criterion: minimal maximum degree. Designate $\beta_0(n) = (n \bmod 2, n \bmod 3)$ on $S = \mathbb Z/6\mathbb Z$, $\varphi(n) = n+1$; then $\beta_0\varphi\beta_0^{-1} = a \times b$ with $a$ the transposition and $b$ a 3-cycle, degree 0. Every degree-0 identification $\beta$ has $\beta\varphi\beta^{-1} = a' \times b'$, and since it is a 6-cycle, $a'$ is the transposition and $b'$ a 3-cycle; so $a' \times b' = (\sigma \times \tau)(a \times b)(\sigma\times\tau)^{-1}$ for some permutations $\sigma, \tau$ of the factors. Then $\beta_0^{-1}(\sigma\times\tau)^{-1}\beta$ commutes with $\varphi$, and the centralizer of a 6-cycle is the group it generates, so $\beta = (\sigma\times\tau)\,\beta_0\varphi^k$ for some $k$; and $\beta_0\varphi^k = (a^k \times b^k)\,\beta_0$. Hence $\beta = (\sigma a^k \times \tau b^k)\,\beta_0$, which is E0-equivalent to $\beta_0$. **Required:** Y-F1 yes, Y-ID yes, Y-SP yes relative to $\beta_0$.

**C-6 (countercontrol, exact no).** $S$ of four elements, $\varphi$ a single 4-cycle; shape $\{0,1\}^2$; same criterion. A product $a \times b$ on $\{0,1\}^2$ has order at most 2, so no identification has degree 0, and every identification has the one possible edge: all are minimizers. Two of them have different dependency patterns: the binary identification $n = 2x_1 + x_0$, in which the new $x_0$ depends on $x_0$ only and the new $x_1$ on both; and the Gray-code identification $0,1,2,3 \mapsto 00, 01, 11, 10$, in which each new coordinate depends on the other coordinate only. E0 preserves the pattern up to swapping the factors, so the two are E0-inequivalent. **Required:** Y-ID no.

**C-7 (flags).** "Sites are the points at which the observer locates objects in space": CIRC-L, physical ABSENT. "The identification in which the emergent Hamiltonian is nearest-neighbour": CIRC-E, physical ABSENT. The minimal-degree criterion of C-5 over all identifications of a shape: not flagged (bound-variable exemption).

**C-8 (scoring consistency).** A constructed table with Y-SP yes and Y-ID no for one route. **Required:** detected as a scoring error.

A control also fails if it is vacuous (not run through the procedure) or if it reproduces its required answer only by restating the procedure's words.

## 8. Maximum-skepticism pass (§A.31)

Applied to every favourable scoring (any Y-SP yes, any Y-ID yes at physical PROVISIONAL or above, any alternative carrying R1–R6) and to any line L1, L2 or L3 before it is printed. A check can only demote. Independence of premises, the bound-variable question and downstream inputs are checked by the flags of §5 and are not repeated here.

- **SK-1 Centralizer.** The passing set of every $\varphi$-determined criterion is checked for closure under $\beta \mapsto \beta \circ c$, $c$ in the centralizer of $\varphi$ (C-4), and a uniqueness claim states whether E0 absorbs each orbit (C-2 is the case $c = \varphi$).
- **SK-2 Linear rules.** For a linear rule (vii), normal-mode identifications are tested against the route (C-1). In M-W the eigenvalue $0$ has a two-dimensional eigenspace, so its normal-mode identification is not unique; for M-F2, at $q = 2$, normal modes may exist only over field extensions of $\mathbb F_2$, and the report states over which ring each mode identification is defined. The interaction with A5-PHYS is recorded.
- **SK-3 Layer and interface (audit Step 5).** A route that applies a quantum or field-theoretic result to OI's substratum states the interface map (for example, the Koopman permutation unitary against an emergent generator); otherwise it is recorded as unlinked and cannot be SUPPORTED-LINKED.
- **SK-4 Hard to vary.** A route whose free choices (reference law, measure, window, threshold, shape) can be adjusted to select any identification is rejected (§A.29).
- **SK-5 Near variants.** The rounded non-linear rule, another state class, a larger ring; a variant that defeats the route is recorded and the route's scope is narrowed to exclude it.

## 9. Decision rule (first match; every score always reported)

The order follows §A.29's substratum rule ("the most basic rules consistent with observation, and no more"): a strictly weaker alternative that carries the preserved results takes precedence over a justification of (viii).

- **L0 VOID.** A control of §7 failed, a scoring error of §6 stands, a flag of §5 was found unapplied to a counted route, or Stage 2 or 3 began before CK-1.
- **L1 WEAKER-PREFERABLE** ("a weaker assumption is preferable"). Some alternative A-2 to A-4 is weaker than (viii) under the §4 criterion and carries each of R1–R6, each with its statement and proof location (mathematical VALID), with (ix)–(xiv) fixed; SK passed. Text: the alternative, the preserved results with locations, the companion consumers lost, its labels; and whether L2's conditions also hold, printed as a fact.
- **L2 VIII-JUSTIFIED** ("(viii) receives independent physical justification"). Some route with no flag, physical SUPPORTED-LINKED or SUPPORTED-AMBIENT, and mathematical VALID yields Y-F1, Y-ID and Y-SP on both reference models under E0; its distinguishing consequence is stated and its rejection criterion is not met; SK passed. Text: the route, provenance class, physical label, every extra premise with its labels, and the Stage 1 status of V4–V6. If an incomparable or equivalent alternative also carries R1–R6 with a physical label at least that of A-0, both conditions are printed together, for the owner.
- **L3 ALTERNATIVE-PREFERABLE** ("an alternative assumption is preferable"). Neither L1 nor L2, and some alternative incomparable with or equivalent to (viii) carries each of R1–R6 (as in L1) with a physical label strictly higher than A-0's; SK passed. Text as L1.
- **L4 NOT-JUSTIFIED** ("no sufficient justification identified"). None of L1–L3, and no OPEN cell remains whose resolution could produce L1, L2 or L3. Text: the routes scored PROVISIONAL; the routes that select a non-spatial factorization; the routes rejected by their criteria; the flagged routes.
- **L5 INCONCLUSIVE.** Otherwise. Text: the OPEN cells that blocked L1 to L4.

**Always printed with the line.** The line computed under both answers to Q-O2; for each route failing E0, the candidate further premise named for it; every route that selects a non-spatial factorization, as a finding for the owner; every flagged route; for each consumer of Stage 1, which component it uses and whether any route or alternative covers it. Verdict text is generated from the recorded scores and is not edited afterwards.

## 10. Disclosure of what is known in advance (§A.31 productivity test)

- Main:738 states that the dynamics alone has not been shown to select the identification; SM:68 adds that coupling-degree minimization does not; obs-emerge (#1062, on `main`, model-reviewed) records the cycle-type (G3) and symmetry-orbit (G2) obstructions for criteria of stated kinds. A verdict that restates these is a non-gem and is record-only. The unit is productive only if it yields something strictly stronger: a route with exact premises and equivalence that selects V2b; a stated obstruction for a whole class of principles with its exact scope; or an alternative that carries R1–R6.
- From memory, and not used as an input: the quantum selection results of the literature rest on genericity of a spectrum or on a given algebra of accessible observables, while OI's Koopman operator is "a permutation operator: unitary, with modulus-one spectrum and exact recurrence" (Main:758). These expectations are checked first-hand in Stage 3 and are not verdict inputs.
- The NAT candidates (I-1, I-3, I-4 in a classical form, I-5) are the ones on which C-1 to C-4 bear; routes not among them are labelled non-native whatever their score.

## 11. Owner questions

Q-O1 and Q-O2 are put before Stage 2; Q-O3 before Stage 3. A default stands unless the owner answers otherwise.

- **Q-O1.** Should a route that fails E0 be followed up, as separate work, under a range-bounded equivalence fixed in advance and uniform over size families of the reference models? Default: no follow-up within this unit; the route's E0 failure is reported and the equivalence named as a candidate further premise.
- **Q-O2.** Does imported quantum background (AMB-Q, unflagged) count toward SUPPORTED-AMBIENT? Default: yes, labelled non-native, as in CAP-PHYS. The line is printed under both answers.
- **Q-O3.** Is the preserved set R1–R6 (Main only), or does it include the companion consumers? Default: Main only, by the Main-upstream rule; companion losses are printed.

## 12. Stages, reviews and stop conditions

1. **Stage 0.** Independent non-author review of this plan; owner decision on execution.
2. **Stage 1 (Q-INV).** §2. Checkpoint CK-1, pushed.
3. **Stage 2.** §3 premises stated physically and then mathematically, with their motivations written out; flags (§5); physical labels (§6), including A-0's fallback label. Checkpoint CK-2, pushed before Stage 3.
4. **Stage 3 (Q-SEL, Q-ALT).** Yields and mathematical labels (§6); alternatives against R1–R6 (§4); literature read first-hand, at a level stated in the report (audit Step 4).
5. **Stage 4.** Controls (§7), skepticism (§8), decision (§9); REPORT.md in this directory.
6. **Stage 5.** Independent non-author review of the report; owner decision. Any bearing on a manuscript sentence (for example the clause of Main:738 (viii), SM:68, or the restatement sites of §2) is reported as a candidate correction needing separate approval.

**Stop conditions.**
- **S-1.** A control fails: L0, stop, report.
- **S-2.** A cell needs computation, enumeration or a Lean build to decide: record it OPEN, stop that cell, and propose the check to the owner, naming #903 where it is LOC-1's question.
- **S-3.** A route reaches observer capacity, a configuration count or E3: stop that route; record it as a candidate direction needing separate approval.
- **S-4.** A candidate outside §3, or an alternative outside §4, is found: record it for the owner; do not score it.
- **S-5.** The text at a cited line differs from the pin: re-pin, record the difference, continue only if the quotation is unchanged.
- **S-6.** Evidence that a stated Main claim is refuted: report it to the owner at once (§A.47 item 2); this unit edits nothing.
- **S-7.** A provenance anomaly (§A.26).

## 13. Size, evidence layer and what the unit does not establish

- **Size.** Paper-only: reading of the corpus and kernel statements, first-hand literature reading, derivations on paper. Output: REPORT.md with the consumer table, the premise table, the route table, the alternative table, the control table, the skepticism record and the verdict line. Results are model-written and, after Stage 5, model-reviewed; that is evidence of review, not independent mathematical verification (§A.46 item 8).
- **Not established.** The unit does not adopt, withdraw, weaken or replace (viii) or any premise (§A.50 item 6) and does not change Main. A justification holds for the route, premises and equivalence stated, at the labels stated; SUPPORTED-AMBIENT is imported background. A failure to find a route is not a proof that none exists; L4 and L5 name what was examined. A route that selects a non-spatial factorization is a finding about that route, not a refutation of (viii).

## 14. Invariant to checkpoint (§A.41)

| Property asserted of the execution | Checkpoint that measures it |
|---|---|
| Consumer table fixed before scoring | CK-1 commit precedes every Stage 2 and Stage 3 commit on the branch |
| Physical labels and premise motivations fixed before yields | CK-2 commit precedes the route table |
| Candidate, alternative and preserved-result lists unchanged | Report's lists equal §3 and §4 of this plan; additions appear only under S-4 |
| Route table complete | Every route the report discusses has a row |
| Controls run through the same procedure | Control table uses the route-table format |
| Flags applied | Every counted route's row shows its flag check |
| No manuscript or kernel change | The branch diff against the base touches only this directory |
| Verdict generated from scores | The verdict line quotes the §9 line and the rows it rests on, under both answers to Q-O2 |

## 15. Off-`main` references

Traced in EVIDENCE §6 (§A.42 item 8).
