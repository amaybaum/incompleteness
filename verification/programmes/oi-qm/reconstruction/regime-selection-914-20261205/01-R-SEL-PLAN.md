# R-SEL: which observational restrictions are forced for an embedded observer, and which operational regime they select

Bounded paper plan under #914, prepared for independent review and separate execution approval. Owner `amaybaum`, 2026-12-05, recorded at #914 comment 7428315943: "Investigate which observational restrictions are physically unavoidable for embedded observers and whether those restrictions select classical, quantum or beyond-quantum operational descriptions under the same underlying dynamics. Do not assume that contextuality or beyond-quantum statistics in a restricted description imply nonclassical underlying dynamics. [...] Determine which principles follow from OI, which hold conditionally, and which would require additional premises. Do not introduce principles merely to recover the desired quantum predictions. Prepare one bounded research proposal for independent review and separate execution approval." "Maintain all existing scientific gates, holds, deferrals and posit-ledger entries. Physical measurement sourcing remains NOT PASSED. Minimize unnecessary verification and procedural complexity."

**Goal link (§A.47).** §A.29's research target, through #914's C-MENU line: the plan decides whether the restrictions an embedded observer cannot avoid, under Main's substratum and existing posits, select a classical, non-classical battery-compatible or beyond-quantum operational description, and which reconstruction hypotheses remain unsupplied. It does not decide the Born law, composition in general, or measurement sourcing.

**Pins.** `M` = `papers/Main.md` at `a8d4ab96`. `CM/` = `verification/programmes/oi-qm/reconstruction/c-menu-and-native-mechanism-914-20261204/` at `982cba20` (PR #1755, not on `main`); `R/` = `verification/programmes/oi-qm/reconstruction/`. Inputs off `main` are traced under §A.42 item 8 before any record of this plan lands.

## Question

Fix Main's substratum and an embedded observer region $O$ with no capability beyond interacting, recording, retaining and using records. The premises used, each with its status in `M`'s posit ledger: finite visible resolution (Lemma 1); causal partition (Lemma 2); bijective update (Lemma 3, or (REV)); site factorization (viii); bounded coupling degree (ix); second-order form (xiii), a posit of the selected lattice model; and, wherever Lemma 3's counting measure or the measure selection (iv) is used, total finiteness (ii), an open hypothesis, not adopted. Which restrictions on $O$'s operational description (accessible preparations, tests, transformations and their quotient) are forced by these premises, and which are task-relative or chosen? On the `CM/` model class, which regime do the forced restrictions select, against named benchmarks? For each principle of the named reconstruction and correlation literature: does it follow from OI, hold conditionally, fail, or need an additional premise?

## Restriction classes (definitions fixed in advance)

A restriction or resource is **forced** if it follows from the premises above for every observer region, with a written derivation; **task-relative** if it follows only once a task fixes a deadline, region or resource; **chosen** otherwise. Items, each classified in D1:

- **F1, finite records.** Per tick, $O$ registers finitely many distinctions (Lemma 1).
- **F2, trace-out.** The complement of $O$ is hidden (Lemma 2); this is a definition and bounds no readout by itself.
- **F3, cone.** After $k$ updates a record depends only on the graph ball of radius $k$ (`M` §3.3; (viii), (ix)). With (xiii), the cone state space $X$ of a region at finite horizon is finite.
- **F4, no joint read across regions before contact.** Information carried in disjoint regions is read jointly only by a procedure on a region containing both, after cone contact (from F3).
- **T1, deadline.** A task demanding an answer before cone reach ($t_R=d(R,\Sigma)-1$ in `CM/`).
- **P1, procedure class.** Class A (settings as conditions on $O$'s initial configuration under (iv)) and the class-B external-control envelope, as defined in `CM/01-C-MENU-PLAN.md` (blob `1d7e6577`, frozen at `32d3b32d`). The envelope is external control by that plan's own definition; D1 confirms or corrects that reading.
- **P2, native preparations.** Selection on records: every record value of every procedure of the same class with horizon $\le h_0=2$, and the unconditioned law, with failures counted (the list of the same blob). Selection is native; the bound $h_0=2$ is a chosen truncation. A witness found under the truncated list is a witness under native preparations; an absence covers $h_0\le2$ only.
- **X1, chosen menus.** A fixed readout set, such as $Z$ and $X$ only on the four-point carrier, unless D1 derives it.

## Regimes and benchmarks

A fragment (accessible preparations, effects, quotient) is placed in:

- **R-C, classical:** simplex-embeddable (Schmid, Selby, Wolfe, Kunjwal and Spekkens, PRX Quantum 2, 010331, 2021), and, for cone-separated composites, Bell-local.
- **R-N, non-classical, battery-compatible:** not R-C, and two-bit parity-oblivious multiplexing (POM) $\le\cos^2(\pi/8)$ (noncontextual bound $3/4$; Spekkens, Buzacott, Keehn, Toner and Pryde, PRL 102, 010401, 2009) and CHSH $\le2\sqrt2$ (Tsirelson, Lett. Math. Phys. 4, 93, 1980). R-N certifies these two bounds only. Sub-label **R-N(q)** when an exact finite-dimensional quantum realization of the fragment is exhibited; only R-N(q) is described as quantum-realizable.
- **R-B, beyond-quantum:** POM or CHSH above its quantum maximum, certified exactly. References: the PR box (Popescu and Rohrlich, Found. Phys. 24, 379, 1994) and the gbit (Barrett, PRA 75, 032304, 2007).

Placement is a property of the fragment, not of the dynamics. The `CM/` gbit fragment, a classical four-point carrier read through $Z$ and $X$ only, has POM score 1 (R-B; `CM/01-C-MENU-RESULT.md`, awaiting independent review); a joint readout separates its parity mixtures.

## Results reused, not redone

| Result | Source | Use here |
|---|---|---|
| $S\Leftrightarrow D\Leftrightarrow Q_{\rm fb}$ at finite horizon; non-quantum instrument families realized by the same machinery | `M` §3.4 and the gluing-theorem Remark | Representability does not select a regime |
| No fixed finite carrier reproduces one qubit's prepare-measure theory; quantum-shadow family dense on finite tests | `M` §3.4, operational-extension Remark and Corollary | Exact quantum endpoints lie beyond any fixed carrier |
| Purification, continuous transitivity and tomographic locality are continuum-endpoint hypotheses | `M` §3.2, operational-reconstruction route | Starting classification for D2 |
| Causal cone; CHSH $\le2$ for wing-local settings, readouts outside the other cone, and measurement independence (xiv); PR behaviour from globally coupled hidden dynamics; option (a) and H-Bell open | `M` §3.3 | Bipartite rows of D2 |
| Canonical predictive quotient: substratum existence half of purification; uniqueness weaker than CDP's | `M` §3.4, purification Remark | Purification row |
| Full reversible control not supplied by the stated interventions | `M` §3.4 (`substratumGen_not_control`) | Reversibility rows |
| IC₂ excludes the PR table; its derivation from OI not supplied | `R/selection-discriminator-20261113/ASSESSMENT.md` | Information-causality row |
| Local tomography a premise of the composite structure, concluded of no pre-composite | `R/round-comp-1-composite-interface/result.md` | Local-tomography row |
| Polytope obstruction; CDP conditions owed per H-OBS table | `R/hobs-operational-purification-914-20261202/` at `982cba20` | CDP rows |
| Gbit fragment of a classical carrier not simplex-embeddable, POM 1 | `CM/01-C-MENU-RESULT.md` | R-B control; X1 |
| Arm N envelope: $V$ a subalgebra at every $t_R\le1$ layout; at $n=7$, $\Sigma=4$, $\dim V=361<\lvert J\rvert=1024$, and the same for parent class A alone; step 3 not executed | `CM/02-NATIVE-MECHANISM-RESULT.md` | C1 input |

Both `CM/` results await independent review; a row that depends on either carries that status.

## Deliverables

1. **D1, classification** of F1–F4, T1, P1, P2 and X1: forced, task-relative or chosen, with a written derivation or the gap.
2. **D2, principle ledger.** The table below completed, one class per row: follows (proof route); conditional (hypotheses named, each a posit-ledger item or a corpus hypothesis not equivalent, given the other premises, to the row's axiom or to a sibling axiom of its route, K2); fails (counterexample); needs an additional premise (stated, left to §A.29 judgment, never adopted). Each route (Hardy; CDP; Masanes–Müller) is judged in finite form, at a fixed finite carrier. A route with a row failing in finite form is judged once more in limiting form, under a closure hypothesis classed by the same K2 criterion. A finite-form failure that holds for every finite classical theory is recorded as non-discriminating.
3. **D3, regime** selected on the `CM/` model class (arm L at $n=8$; arm N rounded rule, $q=4$, $n\in\{5,6,7\}$, $|R|\le2$), from D1, Lemmas A–D and, if run, C1, separately for forced restrictions and for the T1 variant.
4. **D4, outcome** under the decision rule, with the missing condition where required, and the scope of any Negative restated (model class, procedure class, preparation rule).
5. **D5 (optional), C1.**

## Principle ledger (D2): rows and planning-stage readings

The readings are starting points from the corpus, not results.

| Principle | Source | Planning-stage reading |
|---|---|---|
| Probabilities as limiting frequencies | Hardy 2001, axiom 1 | Finite-horizon laws exist (`M` §3.4); unbounded repetition on a finite recurrent representative is to be examined |
| Simplicity, $K=K(N)$ minimal | Hardy, axiom 2 | Open |
| Subspaces / equivalence of subspaces | Hardy, axiom 3; Masanes–Müller requirement 3 | Open |
| $N=N_AN_B$, $K=K_AK_B$ | Hardy, axiom 4 | Given product states and product effects, $K_{AB}\ge K_AK_B$, with equality exactly under local tomography (one witness per direction in D2); $N$-multiplicativity open |
| Continuity / continuous reversibility | Hardy, axiom 5; Masanes–Müller requirement 4 | Fails in finite form (Lemma A, conditional on (viii), (ix), (xiii)); non-discriminating, as every finite classical theory fails it. The continuous path of $*$-automorphisms in `M` §3.2 lies in the represented algebra; its relation to this axiom is stated in D2 |
| Finiteness | Masanes–Müller requirement 1 | Follows at finite horizon (F1, F3) |
| All measurements allowed (no-restriction) | Masanes–Müller requirement 5; Chiribella, D'Ariano and Perinotti, PRA 81, 062348 (2010) [citation detail to verify] | Fails in every restricted fragment by definition (gbit fragment); whether OI forces a restriction is D1 |
| Causality | Chiribella, D'Ariano and Perinotti (CDP), PRA 84, 012311 (2011) | Expected to follow (Lemma B), with an operational discard |
| Local discriminability / tomographic locality | CDP 2011; Masanes–Müller requirement 2 | Open; a premise in COMP-1; `M` §3.4(ii): the cone does not give it. F4 gives at most a weak candidate route, since joint effects on a merged region are not products of wing effects |
| Perfect distinguishability | CDP 2011 | Open (H-OBS table) |
| Ideal compression | CDP 2011 | Open; finite predictive description gives a baseline (H-OBS) |
| Pure conditioning (earlier: atomicity of composition) | CDP 2011 | Open |
| Purification | CDP 2011 | Substratum existence half only (`M`); essential uniqueness not supplied; behaviour on polytopal fragments settled in D2 [literature check: whether any polytopal theory satisfies it] |
| No-signalling between cone-separated wings | standard | Follows from F3 for wing-local writes (`M` §3.3) |
| Information causality | Pawłowski et al., Nature 461, 1101 (2009) | Under F3 and (xiv): Bell-local, so it holds; R-C placement additionally needs simplex embeddability of the local fragments. Under option (a) (H-Bell): open. Without the cone: fails (PR) |
| Macroscopic locality | Navascués and Wunderlich, Proc. R. Soc. A 466, 881 (2010) | As information causality |
| Local orthogonality | Fritz et al., Nat. Commun. 4, 2263 (2013) | As information causality. None of the three selects the quantum set (Navascués, Guryanova, Hoban and Acín, Nat. Commun. 6, 6288, 2015); they are D2 rows, not a reconstruction route |
| Embeddability of restricted classical descriptions | Selby, Wolfe, Schmid, Sainz, Kunjwal and Spekkens, PRA 107, 062203 (2023); Shahandeh, PRX Quantum 2, 010330 (2021); Selby et al., PRL 132, 050202 (2024) [citation details to verify] | D2 states from the sources the conditions under which non-embeddability of an accessible fragment transfers to the full theory; the gbit fragment of a classical carrier is the control any such statement must respect |

Hardy: arXiv:quant-ph/0101012 (2001). Masanes and Müller: New J. Phys. 13, 063001 (2011). Further entry, only if read: Gross, Müller, Colbeck and Dahlsten, PRL 104, 080402 (2010) [citation detail to verify], on reversible dynamics in maximally nonlocal theories.

## Lemmas (proof obligations, non-author review before freeze)

- **Lemma A (polytopal fragments).** At finite horizon and finite site set, under (viii), (ix) and (xiii), $X$ is finite; every accessible fragment whose preparations are a finite list of laws on $X$, or all laws on $X$, has a polytope as state space, finitely many pure states, and a finite group of reversible transformations.
- **Lemma B (causality).** In classes A and B, the marginal law of records up to tick $t$ is independent of procedures chosen after $t$.
- **Lemma C (point-mass criterion).** With every point mass on $X$ as a preparation and 0/1 record effects, the fragment is simplex-embeddable exactly when the record span $V$ is a unital subalgebra; one proof per direction (§A.34). The reviewer's argument recorded at `CM/` is taken here as this plan's own obligation; plan 02 and its record are unchanged.
- **Lemma D (separation is automatic).** If four distinct atoms of the record join $J$ satisfy $r(j_{00})+r(j_{11})=r(j_{01})+r(j_{10})$ for every record indicator $r$, the menu contains a procedure separating $\{j_{00},j_{01}\}$ from $\{j_{10},j_{11}\}$ and one separating $\{j_{00},j_{10}\}$ from $\{j_{01},j_{11}\}$. Proof route: a procedure distinguishing $j_{00}$ from $j_{01}$ has, by the relation applied to its classes, $j_{00}$ with $j_{10}$ and $j_{11}$ with $j_{01}$; likewise for $j_{10}$. The route uses that every class indicator of every procedure is a record indicator, which holds for the rows of `CM/`. Hence a square relation alone gives POM score 1.

## C1 (optional): gbit-square search at $n=7$, $\Sigma=4$

The only computed non-subalgebra layout, run for parent class A (native procedures) and for the envelope; both need T1, so C1 bears only on the T1 variant. Question: are there four distinct atoms of $J$ whose parity mixtures agree on $V$? By Lemma D such a square gives POM score 1 with parity obliviousness under point-mass preparations, above $\cos^2(\pi/8)$: an R-B certificate.

- **Method.** Rows and $J$ from the frozen `CM/check_native_mechanism.py` functions, imported from their blob with the hash checked, unchanged. Pair sums of the atoms' row signatures are bucketed by fingerprints modulo two primes; equal integer vectors have equal fingerprints, so no square is missed, and every candidate is verified in $\mathbb Z$. The separating procedures of Lemma D are found and asserted. Integer arithmetic only.
- **Preparations.** Point masses are supplied. If a square is found, the POM optimum is recomputed under P2 (C2, exact LP of `CM/`); only that result counts as native. If C2 cannot complete within its authorization, that layout is Incomplete for native preparations; no method is changed after a square is found.
- **Positive control.** The four-point carrier with $Z$, $X$ returns exactly one square up to relabeling.
- **Negative control.** The six-point carrier with readouts $\{01|23|45\}$ and $\{12|34|50\}$: $J$ has six atoms, $\dim V=5$ (not a subalgebra), and $V^\perp$ is spanned by the alternating six-atom vector; C1 returns no square.
- **Symmetry (§A.21).** The reflection of the layout returns the same count.
- **Output.** Count of squares with one exact certificate, or "no square", which excludes this witness only.

## Decision rule

Each fully classified case receives exactly one outcome, in this precedence. Outcomes 1, 2 and 4 count only fragments whose restrictions, procedure class and preparations D1 classifies as forced or native. Fragments that need T1 give the labelled variants 1(T1), 2(T1), 4(T1), reported beside the unlabelled outcome and never in its place. Fragments that need the class-B envelope or a chosen restriction count toward neither and are reported as envelope or chosen-menu findings.

1. **Negative (R-B finding).** A counted fragment with native preparations is in R-B. Reported as a finding against OI deriving quantum statistics from forced restrictions without an added premise; the mechanism is retired in that form for the stated class, and the principle that would exclude the fragment is named for §A.29 judgment.
2. **Negative (classical selection).** At least one fragment is counted, and every counted fragment in the stated class is in R-C (proved for arm L, computed or proved for each arm N layout). The mechanism is retired for that class.
3. **Partial.** Every fully classified case meeting none of 1, 2 and 4. One missing condition is named: (i) the condition needed to exclude any R-B fragment found under supplied preparations; else (ii) the row classified "needs an additional premise", or "fails" other than non-discriminating, shared by the most routes; ties in the fixed order: native preparability, the restriction X1, local tomography, the closure hypothesis, purification.
4. **Positive.** A counted non-R-C fragment exists with native preparations; no counted fragment is in R-B; and for at least one of Hardy, CDP and Masanes–Müller every row is "follows" or "conditional" in finite form, or in limiting form under a closure hypothesis that is itself "conditional" by K2. A route with any other row does not support this outcome. Development toward a quantum prediction proceeds only under a new plan and owner decision; an R-N fragment is not described as quantum.

**Incomplete** replaces the outcome when an unclassified layout or row could change it; otherwise the outcome stands with the unclassified items listed. If no fragment is counted, the outcome is Incomplete; likewise 2(T1) requires at least one counted T1 fragment. Absent a D1 derivation that removes T1, the unlabelled outcome on the `CM/` class is Incomplete. Placement of a restricted description in R-N or R-B is never reported as nonclassicality of the dynamics. Nothing starts automatically.

## Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Classes, regimes, forms and counting fixed before classification | K1: this plan's blob at freeze |
| No premise added; no axiom assumed as its own condition | K2: every "conditional" row and closure hypothesis names only posit-ledger items or corpus hypotheses not equivalent, given the other premises, to the row's axiom or to a sibling axiom of its route; any other is "needs an additional premise" |
| Directional claims | K3: one witness per direction for each equivalence in D2, Lemma C and the Hardy axiom-4 row (§A.34) |
| Citations | K4: every "[citation detail to verify]" resolved, or the row's reliance on it removed, before the result lands |
| C1 exactness and completeness | K5: integer types only; fingerprints only propose; every certificate verified in $\mathbb Z$ |
| C1 controls | K6: positive, negative and symmetry controls green before any count is reported |
| C1 inputs unchanged | K7: imported blob hashes equal those at `982cba20` |
| Lemmas A–D | K8: written proofs, non-author review |
| Verdict generated from records | K9: D4 text written from the D1 and D2 tables and the C1 JSON |
| Off-`main` inputs | K10: §A.42 item 8 trace before landing |

## Stop rule

A red C1 control voids C1, and D3 proceeds without it, Incomplete for that layout; nothing in the class, menus or rule is revised after a red control. An unreadable source stops its row (Incomplete). A reviewer finding against a lemma stops every row that uses it.

## Proportionality and scope

Paper work: D1, D2, Lemmas A–D and D4. C1 is one layout in two procedure classes, integer arithmetic, minutes locally (§A.40). C2 runs only if C1 finds a square; `CM/02` records the exact stage as infeasible at this layout as frozen, so C2 moves to CI under its own authorization if it exceeds ten minutes, and the Incomplete clause above applies if it cannot complete. No literature survey beyond the sources named.

Out of scope: adopting, weakening or replacing any premise (§A.29, §A.50 item 6); any manuscript, posit-ledger, gate, hold or deferral change; any Born-rule or probability-selection claim; measurement sourcing, which remains NOT PASSED; composition beyond the rows named; plan 02's step 3 as frozen. A result covers only the stated model class, procedure classes and preparation rule.
