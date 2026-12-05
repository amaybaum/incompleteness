# R-SEL: which observational restrictions are forced for an embedded observer, and which operational regime they select

Bounded paper plan under #914, prepared for independent review and separate execution approval. Owner `amaybaum`, 2026-12-05, recorded at #914 comment 7428315943: "Investigate which observational restrictions are physically unavoidable for embedded observers and whether those restrictions select classical, quantum or beyond-quantum operational descriptions under the same underlying dynamics. Do not assume that contextuality or beyond-quantum statistics in a restricted description imply nonclassical underlying dynamics. [...] Determine which principles follow from OI, which hold conditionally, and which would require additional premises. Do not introduce principles merely to recover the desired quantum predictions. Prepare one bounded research proposal for independent review and separate execution approval." "Maintain all existing scientific gates, holds, deferrals and posit-ledger entries. Physical measurement sourcing remains NOT PASSED. Minimize unnecessary verification and procedural complexity."

**Goal link (§A.47).** §A.29's research target, through #914's C-MENU line: the plan decides whether the restrictions an embedded observer cannot avoid, under Main's substratum and existing posits, select a classical, quantum-bounded or beyond-quantum operational description, and which reconstruction hypotheses remain unsupplied. It does not decide the Born law, composition in general, or measurement sourcing.

**Pins.** `M` = `papers/Main.md` at `a8d4ab96`. `CM/` = `verification/programmes/oi-qm/reconstruction/c-menu-and-native-mechanism-914-20261204/` at `982cba20` (PR #1755, not on `main`); `R/` = `verification/programmes/oi-qm/reconstruction/`. Inputs off `main` are traced under §A.42 item 8 before any record of this plan lands.

## Question

Fix Main's substratum (finite visible resolution, Lemma 1; causal partition, Lemma 2; bijective update, Lemma 3 or (REV); site factorization (viii); bounded coupling degree (ix); second-order form (xiii); measure selection (iv)) and an embedded observer region $O$ with no capability beyond interacting, recording, retaining and using records. Which restrictions on $O$'s operational description (its accessible preparations, tests and transformations, and their quotient) are forced by that structure, and which are task-relative or chosen? On the model class of `CM/`, which regime do the forced restrictions alone select, measured against named benchmarks? For each principle of the named reconstruction and correlation literature: does it follow from OI, hold conditionally on named hypotheses, fail, or need an additional premise?

## Restriction classes (definitions fixed in advance)

A restriction is **forced** if it follows from the premises above for every observer region, with a written derivation; **task-relative** if it follows only once a task fixes a deadline, region or resource; **chosen** otherwise. Candidates, each to be classified in D1:

- **F1, finite records.** Per tick, $O$ registers finitely many distinctions (Lemma 1).
- **F2, trace-out.** The hidden complement is not read except through its effect on $O$ (Lemma 2).
- **F3, cone.** After $k$ updates a record depends only on the graph ball of radius $k$ (`M` §3.3; (viii), (ix)).
- **F4, write needs a ready cell.** Under a bijective update no procedure maps $(x,r)\mapsto(x,x)$ for all $r$; recording a bit without displacing one requires a blank cell (candidate lemma, proof route: injectivity of the update on $O$'s cells plus the record cell). The H/S exclusivity of arm N (`CM/02-NATIVE-MECHANISM-REASSESSMENT-PLAN.md`) is a candidate instance, to be checked against the lemma.
- **F5, no joint read across regions before contact.** Information carried in disjoint regions is read jointly only by a procedure on a region containing both, after cone contact (from F3).
- **T1, deadline.** A task demanding an answer before cone reach ($t_R=d(R,\Sigma)-1$ in `CM/`) is task-relative, not forced.
- **X1, chosen menus.** A restriction to a fixed set of readouts, such as $Z$ and $X$ only on the four-point carrier, is chosen unless D1 derives it.

## Regimes and benchmarks

A fragment (accessible preparations, effects, quotient) is placed in:

- **R-C, classical:** simplex-embeddable (Schmid, Selby, Wolfe, Kunjwal and Spekkens, PRX Quantum 2, 010331, 2021), and, for cone-separated composites, Bell-local.
- **R-Q, quantum-bounded:** not R-C, and every score of the fixed battery within its quantum maximum: two-bit parity-oblivious multiplexing (POM) $\le\cos^2(\pi/8)$, noncontextual bound $3/4$ (Spekkens, Buzacott, Keehn, Toner and Pryde, PRL 102, 010401, 2009); CHSH $\le2\sqrt2$ (Tsirelson, Lett. Math. Phys. 4, 93, 1980); or an exact finite-dimensional quantum realization of the fragment exhibited.
- **R-B, beyond-quantum:** some battery score exceeds its quantum maximum, certified exactly. References: the PR box (Popescu and Rohrlich, Found. Phys. 24, 379, 1994) and the gbit (Barrett, PRA 75, 032304, 2007).

Placement in R-Q or R-B is a property of the fragment, not of the dynamics. The `CM/` gbit fragment, a classical four-point carrier read through $Z$ and $X$ only, is in R-B (POM score 1); a joint readout separates its parity mixtures.

## Results reused, not redone

| Result | Source | Use here |
|---|---|---|
| $S\Leftrightarrow D\Leftrightarrow Q_{\rm fb}$ at finite horizon; realization of non-quantum instrument families by the same machinery | `M` §3.4 and the gluing-theorem Remark | Representability does not select a regime |
| No fixed finite carrier reproduces one qubit's prepare-measure theory; quantum-shadow family dense on finite tests | `M` §3.4, Remark on the operational-extension boundary and Corollary | Exact R-Q endpoints lie beyond any fixed carrier |
| Reconstruction hypotheses (purification, continuous transitivity, tomographic locality) are continuum-endpoint hypotheses | `M` §3.2, operational-reconstruction route | Starting classification for D2 |
| Causal cone; CHSH $\le2$ for wing-local settings, readouts outside the other cone, and measurement independence (xiv); PR behaviour from globally coupled hidden dynamics; option (a) and H-Bell open | `M` §3.3 | Bipartite rows of D2 |
| Canonical predictive quotient: substratum existence half of purification, uniqueness strictly weaker than CDP's | `M` §3.4, Remark on the purification axiom | Purification row |
| Five completion conditions; full reversible control not supplied by the stated interventions | `M` §3.4 (`substratumGen_not_control`) | Reversibility rows |
| IC₂ excludes the PR table; its derivation from OI not supplied | `R/selection-discriminator-20261113/ASSESSMENT.md` | Information-causality row |
| Local tomography is a premise of the composite structure, concluded of no pre-composite | `R/round-comp-1-composite-interface/result.md` | Local-tomography row |
| Polytope obstruction; CDP conditions owed per H-OBS table | `R/hobs-operational-purification-914-20261202/` at `982cba20` | CDP rows |
| Gbit fragment of a classical carrier is not simplex-embeddable, POM 1 | `CM/01-C-MENU-RESULT.md` | R-B control; X1 |
| Arm N: $V$ a subalgebra at every $t_R\le1$ layout; $n=7$, $\Sigma=4$: $\dim V=361<\lvert J\rvert=1024$; step 3 not executed | `CM/02-NATIVE-MECHANISM-RESULT.md` | C1 input |

Both `CM/` results await independent review. A row that depends on either carries that status.

## Deliverables

1. **D1, restriction classification.** For F1–F5, T1 and X1: forced, task-relative or chosen, with a written derivation or the gap. F4 and F5 are the new paper lemmas.
2. **D2, principle ledger.** The table below completed: one class per row (follows, with proof route; conditional, with named hypotheses and their status; fails, with counterexample; needs an additional premise, stated and left to §A.29 judgment, never adopted). Each row is assessed in the form the cited theorem uses and, where OI supplies only a finite carrier, also in finite form.
3. **D3, regime selected by forced restrictions** on the `CM/` model class (arm L at $n=8$; arm N rounded rule, $q=4$, $n\in\{5,6,7\}$, $|R|\le2$), from D1, Lemmas A–C and, if run, C1.
4. **D4, outcome** under the decision rule, with the single most important missing condition where the rule requires one.
5. **D5 (optional), C1** below.

## Principle ledger (D2): rows and planning-stage readings

The readings are starting points from the corpus, not results; D2 replaces each with a classification and its support.

| Principle | Source | Planning-stage reading |
|---|---|---|
| Probabilities as limiting frequencies | Hardy 2001, axiom 1 | Follows on the finite-horizon laws (`M` §3.4) |
| Simplicity, $K=K(N)$ minimal | Hardy, axiom 2 | Open; no OI route identified |
| Subspaces | Hardy, axiom 3; equivalence of subspaces, Masanes–Müller requirement 3 | Open; candidate route: restriction of a fragment to a face is again an accessible fragment of a smaller region |
| $N=N_AN_B$, $K=K_AK_B$ | Hardy, axiom 4 | $K$-multiplicativity equals local tomography (below); $N$-multiplicativity open |
| Continuity of reversible transformations between pure states | Hardy, axiom 5; Masanes–Müller requirement 4 | Fails at every fixed finite carrier: accessible state spaces are polytopes (Lemma A), with finitely many pure states and a finite reversible group; a limit form needs a closure premise. The continuous path of $*$-automorphisms in `M` §3.2 lies in the represented algebra and is not this axiom [relation to state in D2] |
| Finiteness | Masanes–Müller requirement 1 | Follows at finite horizon (F1, F3) |
| All measurements allowed (no-restriction) | Masanes–Müller requirement 5; CDP, PRA 81, 062348 (2010) [citation detail to verify] | Fails in every restricted fragment by definition; the gbit fragment is the instance. Whether OI forces the restriction is D1 |
| Causality (no signalling from the future) | CDP 2011 | Expected to follow: a record at tick $t$ depends on the initial state and writes before $t$ only; needs an operational discard (Lemma B) |
| Local discriminability / tomographic locality | CDP 2011; Masanes–Müller requirement 2 | Open; premise in COMP-1; `M` §3.4(ii): the cone does not give it. Route via F5: joint effects are local effects on a merged region after contact |
| Perfect distinguishability | CDP 2011 | Open (H-OBS table) |
| Ideal compression | CDP 2011 | Open; finite predictive description gives a baseline (H-OBS) |
| Pure conditioning / atomicity of composition | CDP 2011 [naming and relation to verify] | Open |
| Purification | CDP 2011 | Existence half at substratum level only (`M`); essential uniqueness not supplied; behaviour on polytopal fragments to settle in D2 [literature check: whether any polytopal theory satisfies it] |
| No-signalling between cone-separated wings | standard | Follows from F3 for wing-local writes (`M` §3.3) |
| Information causality | Pawłowski et al., Nature 461, 1101 (2009) | Under F3 and (xiv): correlations Bell-local, so it holds and the regime is R-C. Under option (a) (H-Bell): open. Without the cone: fails (PR) |
| Macroscopic locality | Navascués and Wunderlich, Proc. R. Soc. A 466, 881 (2010) | As information causality |
| Local orthogonality | Fritz et al., Nat. Commun. 4, 2263 (2013) | As information causality. None of the three alone selects the quantum set (almost-quantum correlations: Navascués, Guryanova, Hoban and Acín, Nat. Commun. 6, 6288, 2015) |
| Embeddability of restricted classical descriptions | Selby, Wolfe, Schmid, Sainz, Kunjwal and Spekkens, PRA 107, 062203 (2023) (accessible fragments); Shahandeh, PRX Quantum 2, 010330 (2021) [citation detail to verify]; Selby et al., PRL 132, 050202 (2024) (LP) | D2 states from the sources the exact conditions under which non-embeddability of an accessible fragment transfers to the full theory; the gbit fragment of a classical carrier is the control any such statement must respect |

Further entries, only if a source is read: trivial reversible dynamics in maximally nonlocal theories (Gross, Müller, Colbeck and Dahlsten, PRL 104, 080402, 2010) [citation detail to verify], bearing on the continuity row for gbit-type fragments.

## Lemmas (proof obligations, non-author review before freeze)

- **Lemma A (polytopal fragments).** At finite horizon and finite site set, the cone state space $X$ of a region is finite (F1, F3); every accessible fragment whose preparations are laws on $X$ from a finite list, or all laws on $X$, has a polytope as state space. Consequences stated with it: finitely many pure states; a finite group of reversible transformations of the fragment.
- **Lemma B (causality).** In class A and class B of `CM/01-C-MENU-PLAN.md`, the marginal law of records up to tick $t$ is independent of procedures chosen after $t$.
- **Lemma C (point-mass criterion).** With every point mass on $X$ as a preparation and 0/1 record effects, the fragment is simplex-embeddable exactly when the record span $V$ is a unital subalgebra. Both directions are proved separately (§A.34). This is the reviewer's argument recorded at `CM/`, taken here as this plan's own obligation; it does not amend plan 02 or its record.
- **Lemmas F4, F5** as in D1.

## C1 (optional): gbit-square search at $n=7$, $\Sigma=4$

The only computed non-subalgebra layout. Question: under F1–F3 and the deadline T1, does the accessible fragment contain a gbit square, that is, atoms $j_{00},j_{01},j_{10},j_{11}$ of the record join $J$ with $\sum_r\big(r(j_{00})+r(j_{11})-r(j_{01})-r(j_{10})\big)^2=0$ over all record rows $r$ (the parity mixtures agree on $V$), and two procedures in $\mathcal C_{t_R}$, one separating $\{j_{00},j_{01}\}$ from $\{j_{10},j_{11}\}$ and one separating $\{j_{00},j_{10}\}$ from $\{j_{01},j_{11}\}$ (no record class meets both sides)? A square gives POM score 1 with parity obliviousness, which exceeds $\cos^2(\pi/8)$: an R-B certificate under point-mass preparations.

- **Method.** Rows and $J$ from the frozen `CM/check_native_mechanism.py` functions, imported from their blob with the hash checked, unchanged. Pair sums $s_a+s_b$ of the atoms' row signatures are bucketed by fingerprints modulo two primes; equal integer vectors have equal fingerprints, so no square is missed, and every candidate is verified in $\mathbb Z$. The separation test is set membership. Integer arithmetic only.
- **Preparations.** Point masses are supplied preparations. If a square is found, the POM optimum is recomputed with preparations restricted to plan 01's selection list (C2, same code path, exact LP of `CM/`), and only that result counts as native.
- **Positive control.** The four-point carrier with $Z$, $X$ returns exactly one square up to relabeling.
- **Negative controls.** Every $t_R\le1$ arm N layout and every arm L layout of `CM/` ($V$ a subalgebra) returns none; a non-subalgebra $V$ is necessary for a square.
- **Symmetry (§A.21).** The reflection of the layout returns the same count.
- **Output.** Count of squares and one exact certificate, or "no square". "No square" places the fragment in neither R-C nor R-Q; it excludes this witness only.

## Decision rule (applied to D1–D3 in this order)

1. **Negative (R-B finding).** Some fragment accessible under forced restrictions with native preparations is in R-B. Reported as a finding against OI deriving quantum statistics from forced restrictions without an added premise. The restriction-selection mechanism is retired in that form for the stated class; the principle that would exclude the fragment is named and left to §A.29 judgment.
2. **Negative (classical selection).** Every fragment accessible under forced restrictions in the stated class is in R-C (proved for arm L, computed or proved for every arm N layout). Forced restrictions then select a classical description for that class; the mechanism is retired for that class.
3. **Partial.** Neither 1 nor 2, and either a non-R-C or R-B fragment exists only under supplied preparations, or every reconstruction route (Hardy; CDP; Masanes–Müller; the bipartite set IC/ML/LO, counted as one) has a row classified "needs an additional premise". One missing condition is named: (i) the condition needed to exclude any R-B fragment found; else (ii) the "additional premise" row shared by the most routes; ties in the fixed order: native preparability, the restriction X1, local tomography, the limit or closure premise, purification.
4. **Positive.** Some non-R-C fragment is accessible under forced restrictions with native preparations, no R-B fragment is accessible under forced restrictions in the stated class, and for at least one route every row is "follows" or "conditional" on existing posit-ledger items or named open hypotheses already in the corpus, in finite or limiting form. Development toward a quantum prediction proceeds only under a new plan and owner decision.
5. **Incomplete.** Layouts or rows without a classification are listed; the outcome covers the rest only.

R-B or non-R-C placement of a restricted description is never reported as nonclassicality of the dynamics. Nothing starts automatically.

## Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Restriction classes and regime definitions fixed before any classification | K1: this plan's blob at freeze |
| No premise added to obtain an outcome | K2: every "conditional" row names only posit-ledger items or hypotheses already in the corpus, each with its status; any other is "needs an additional premise" |
| Directional claims | K3: each equivalence in D2 and Lemma C carries one witness per direction (§A.34) |
| Citations | K4: every "[citation detail to verify]" resolved or the row's reliance on it removed before the result lands |
| C1 exactness and completeness | K5: integer types only; fingerprints only propose; every certificate verified in $\mathbb Z$ |
| C1 controls | K6: positive, negative and symmetry controls green before any count is reported |
| C1 inputs unchanged | K7: imported blob hashes equal those at `982cba20` |
| Lemmas A–C, F4, F5 | K8: written proofs, non-author review |
| Verdict generated from records | K9: D4 text written from the D2 table and the C1 JSON |
| Off-`main` inputs | K10: §A.42 item 8 trace before landing |

## Stop rule

A red C1 control voids C1, and D3 proceeds without it as Incomplete for that layout; nothing in the class, menus or rule is revised after a red control. An unreadable source stops its row, which is listed as Incomplete. A reviewer finding against a lemma stops every row that uses it.

## Proportionality and scope

Paper work: D1, D2, Lemmas A–C, F4, F5, and D4. C1 is one layout, integer arithmetic, a few minutes locally (§A.40); C2 runs only if C1 finds a square, and moves to CI under its own authorization if it exceeds ten minutes. No literature survey beyond the sources named.

Out of scope: adopting, weakening or replacing any premise (§A.29, §A.50 item 6); any manuscript, posit-ledger, gate, hold or deferral change; any Born-rule or probability-selection claim; measurement sourcing, which remains NOT PASSED; composition beyond the rows named; plan 02's step 3 as frozen. A result covers only the stated model class and restriction classes.
