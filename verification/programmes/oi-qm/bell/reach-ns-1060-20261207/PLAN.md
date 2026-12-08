# Unit plan, lane 5: record reach and the CHSH bound under native-record no-signalling (REACH-NS-1060)

Planning only; nothing is executed or authorized. Authority: planning-only (#914 comment 7461487579). Owner directions: #914 comments 7465078572 and 7465392532, #1060 comment 7465079605 (Lean first); #1060 comment 7465023796 (benchmarks 2, 2√2, 4; explicit conditions). Pins: `main` at `2f8544bbd`; NLREACH-1060 at `bc9caaa4f9e8f164067e95f591ce6077dfad646d` (#1060 comment 7473583745), on NPREP-1060 at `6dbe6c5b`.

## 1. Goal link (§A.47)

Items: #1060 (BELL-SEL, BELL-QSET), #868; the owner's Q2 and Q3 (#914 comment 7463668990). NLREACH refuted T-NL with W and left the assumption-watch marker "record reach of a wing's own initial values". The unit's content is L-REACH, a lattice criterion for native records to reach each wing's complete pair, and its consequence, |S_CHSH| ≤ 2 for the reference sum rule and every initial law; T-RP is a corollary of L-RC. It decides whether L-REACH holds, whether record reach is necessary, and what follows for Main §3.3's Bell branch.

## 2. Prior work (§A.19)

- Corpus: `chsh_pointwise` (`main`, `ClassicalComposition.lean`:286); `lrc_chsh_le_two` (NLREACH: record-determined readouts give |S| ≤ 2); Main §3.3 (measurement and ontic parameter independence give |S| ≤ 2); NPREP `herald_chsh_le_two`; W, R4 (NLREACH, kernel). No unit states a lattice record-reach condition.
- Literature: Fine (1982, Main ref. [25]): local model iff joint distribution iff CHSH inequalities. Jarrett (1984): factorizability = parameter plus outcome independence. Wood and Spekkens (2015): record-hidden remote dependence is fine-tuned; W instantiates it. T-RS restates Jarrett's factorization at record level.

## 3. Hypotheses (physical property first)

No posit-ledger entry changes; §A.50 items 2 and 6 do not apply.

- **H-REACH (named hypothesis).** Physical property: each wing's complete state at the setting time is fixed by what the rest of the lattice has held up to that time; nothing at a wing escapes every record outside both wings. R-pair: on the herald-selected law's support, each wing's pair at t is a function of the non-wing history over t'' ≤ t. Mathematical: consistent. Physical: motivated for couplings that pass a wing's value injectively to a neighbour, the reference sum rule among them (L-REACH); none for the non-linear updates Main §3.3(a) requires. Empirical: none. Investigated provisionally.
- **R-tab (response level).** Given the native records, the wings' response tables are independent. R-pair implies R-det (records determine the response tables), which implies R-tab.
- **Explicit conditions,** carried into every statement and verdict: (xiv) measurement independence; kick settings on the wing pairs at t; complete detection records; N-PREP as in NLREACH. H-REC-R in history form: no-signalling of the readout states in every cell of the non-wing history over t'' ≤ t. It strengthens NLREACH's single-time standard, so E-6 and E-8 bounds carry over; W satisfies it (C's records are constant on its support); R4 fails it. The unit's bounds do not cover the single-time standard (T-RP).

## 4. Lean targets (§A.47 item 5)

Finite types, graphs and abelian site groups; each direction of an equivalence has its own witness (§A.34).

- **T-RS (abstract).** Finite states, setting-independent weights, deterministic readouts, a record map: no-signalling in every record cell and R-tab give |S| ≤ 2 for all outcome functions into [−1, 1]. Extends `lrc_chsh_le_two` to product components.
- **T-RP (lattice; a corollary of L-RC).** For every finite V, G, rule F of ledger form (xiii), arranged set, N-PREP herald, kick pair and common readout delay: H-REACH, history-form H-REC-R, (xiv) and complete detection give |S| ≤ 2. Route: R-pair fixes each history cell's state, hence the readouts (R-det), then `lrc_chsh_le_two`. Single-time cells do not suffice: the pad y_A = r₁ ⊕ r₂, y_B = r₁ ⊕ r₂ ⊕ ab (records r₁, r₂ at two times) signals in no single-time cell, is determined in every history cell, and reaches 4.
- **L-REACH (sufficient criterion).** If no F_i reads site i's own value (second clause of A4, ledger (xi); A5 in the corpus is linearity), the wings are non-adjacent and t ≥ 2: if the wings can be ordered so that each has a non-wing neighbour j whose F_j is injective in that wing's value for fixed other inputs, each non-wing or earlier in the order, then R-pair holds at every state, hence H-REACH for every law. Corollary, with T-RP: for the reference rule of ledger (xiii) (q = 2, nearest-neighbour sum), |S| ≤ 2 under §3's conditions for every initial law, coset or not, wings inside the graph cone included (outside Main §3.3's Corollary).
- **L-COLLAPSE (paper; kernel if under 80 lines).** Screening: given the records, the states of the two readout cones (whole pairs within distance k of each wing) are independent. For common delay k: if d(A, B) > k, |S| ≤ 2 by Main §3.3's cone; if d(A, B) ≤ k, each cone holds both wings, and a variable independent of itself given the records is record-determined, so screening implies R-pair; R-pair implies screening (cone states record-determined). One witness per direction (§A.34). Not covered: unequal delays, or component cones (at d = k only current values are shared).
- **Sharpness (kernel witnesses):** drop H-REACH: W (new lemma: fails R-pair and R-tab); drop H-REC-R: R4 (new lemma: R-pair on its support; `r4_chsh`, `r4_refinement_signals`); drop (xiv) or complete detection: abstract witnesses reaching 4 (not lattice instances); history form weakened to single-time cells: the pad of T-RP (abstract, 4; lattice realization open).
- **N-NEC (necessity).** Direction 1: under (xiv) and H-REC-R, |S| > 2 implies a cell where R-tab fails and some response table depends on the remote setting (masked ontic parameter dependence). Direction 2, the converse, expected false: abstract witness y_A = u ⊕ b, y_B = u (both features, |S| = 2). Then R-tab with cell no-signalling is sufficient, not necessary; the exact condition is locality of the law's box (Fine 1982, two outcomes), cited, not formalized.

## 5. Exploratory probes (planning aid, not verdict inputs)

Exact integer evaluator; re-derived by the unit.
- T-RS: of 65536 product cells of binary response tables, 1296 no-signalling, none above 2. Two-state cells: 128 no-signalling violations, all with R-tab failing and remote dependence; 752 with both features and |S| ≤ 2.
- L-REACH: on the Z_2 6-ring (wings 0, 3, all 4096 states) pairs are reached at t = 2, 3 by exactly the 6 rules injective in a neighbour, at t = 1 by none; five Z_3 5-ring rules agree with the ordered criterion.
- Under the uniform law the ten non-injective Z_2 rules fail R-pair, but R-pair depends on the support: R4 (rule l ∧ ¬r) satisfies it. Whether H-REACH accounts for E-6 is measured (§7).

## 6. Controls and countercontrols

Verdict text prints only over green controls.
- K1: W: no-signalling in C's cells, R-pair and R-tab false, |S| = 3 and 4 (NLREACH's kernel values).
- K2: R4: R-pair true, binding refinement signals, |S| = 3; a filter admitting R4 is defective.
- K3: sum rule, 6-ring, t = 2: H-REACH holds (L-REACH) and NPREP's S2 totals reproduce (242112 laws; max 2 over those whose herald components are no-signalling).
- K4 (countercontrol): PR one-time pad (y_A = λ, y_B = λ ⊕ ab): no-signalling, R-tab false, |S| = 4; recording λ gives R-det and signalling.
- K5: P-3 re-derived (256 tables, 16 local).

## 7. Decision rule (preregistered)

Each target is reported as proved (the kernel statement), refuted (a kernel-checked counterexample) or open (gap named). Comparisons with 2, 2√2, 4 are exact (S² against 8).
- PROVED (primary): "If no F_i reads its own site's value, the wings are non-adjacent, t ≥ 2 and the ordered injectivity criterion holds, R-pair holds at every state; for the reference sum rule, under the conditions below, |S_CHSH| ≤ 2 for every initial law."
- PROVED (corollary): T-RP's statement in §4, with one sharpness line per dropped hypothesis.
- Consequence (only if T-RP is proved): "Under the same conditions, an instance of this class with |S| > 2 and history-form H-REC-R fails H-REACH: by L-RC some wing variable on which a response depends is reached by no native record, as in any realization of Main §3.3(a) in this class satisfying H-REC-R." No claim about the physical lattice; Main is not edited.
- L-REACH refuted: the counterexample; the criterion becomes the separating condition.
- Z_2 census (counts, not a control): E-6's grid through NLREACH's `comp/e6.py`, each law admitted under the history form classified by R-pair, R-det and R-tab on its support (D = 1, t = 1 apart). If all admitted laws with D ≥ 2, t = 2 satisfy R-pair, T-RP gives the ring bound there; otherwise the failing laws are named and it stays open.
- VOID: any control fails.

Not established: H-REACH on the physical lattice; the Z_2 ring bound; Tsirelson selection.

## 8. Method, stops, resources

Step 0: L-REACH, T-RS, T-RP (under 250 lines, reusing `lrc_chsh_le_two`, `upd`). Step 1: sharpness witnesses (`decide`). Step 2: L-COLLAPSE. Step 3: controls, N-NEC, the Z_2 census (about 7 minutes). Stops: a failed control; Lean beyond 600 lines (strongest proved statement kept, gap named); local computation beyond an hour; a case outside the class. One writer, one independent non-author reviewer, standalone Lean against Mathlib, ordinary CI. Execution needs owner authorization.

## 9. Record, branch, scope

Record `verification/programmes/oi-qm/bell/reach-ns-1060-20261207/` (`PLAN.md`, `RESULT.md`, `lean/ReachNS.lean`, `comp/`); branch `research/reach-ns-1060-20261207` from NLREACH's head. Labels: kernel, exhaustive computation, paper, exploratory. No manuscript, ledger, registry or CI change.

## 10. Off-`main` dependencies (§A.42 item 8)

- NLREACH (`bc9caaa4`: W, R4, `lrc_chsh_le_two`, `upd`, `comp/e6.py`) and NPREP (`6dbe6c5b`: K3's S2 totals): support off `main`; closed by their landing no later than this record, or by re-proof here.
- `chsh_pointwise`, Main §3.3: on `main`. Issue comments: provenance, quoted with author and time.

## 11. Risks; assumption most likely wrong

- H-REACH uses the whole non-wing history, which no finite observer holds.
- Most likely wrong: that record reach is the separating axis. If Direction 2 fails as probed, the unit reports R-tab as sufficient only and the bound's characterization as locality of the law's box (Fine).
