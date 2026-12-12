# FINCAP-DEP result (#914): dependency analysis of posit (xv)

Recommendation only. Posit (xv), the manuscripts, the posit ledger, the kernel and the census registry are unchanged.

## STATUS

WIP / UNVERIFIED.
- The independent result review returned ACCEPT WITH FIXES (12 fixes). All 12 are applied; fix 3 and fix 11 involved a choice, recorded under Deviations.
- `comp/dep_decide.py` was re-run once. Every control is green, and the outcome below is printed by the script.

Next: owner decisions on the questions below. Integration needs separate owner authorization.

## Goal link (§A.47)

Serves #914, owner objective "Minimum foundational assumptions" (#914 comment 7483395021), and §A.29's rule that a posit is kept only where observation forces it or a stated result needs it. For each consumer of (xv), the unit decides which finiteness condition its proof uses, and from that the recommendation plan §7 returns.

## Outcome

Printed by `comp/dep_decide.py` over green controls (plan §7):

    OUTCOME KEEP ['R-FD']
    PRODUCTIVITY productive ['C-GR-count', 'C-SUB-T23', 'R-BELL', 'R-DF', 'R-I14', 'R-I15a', 'R-I1a', 'R-I2a', 'R-I3a', 'R-I3c', 'R-I5f', 'R-I5pa', 'R-I5r', 'R-I7c']

R-FD carries the outcome alone. Productivity: rows whose class differs from their A1-FCLASS F3 = R entry or from the predecessor verdict they reuse.

## Controls (plan §8)

| Control | State | Measurement |
|---|---|---|
| K | green | 128 axiom lines read; every cited witness within ['Classical.choice', 'Quot.sound', 'propext'] |
| T1 | green | 292 hit paragraphs, 292 assigned, per file equal |
| T2 | green | 10 backticked identifiers cited by S paragraphs, each mapped to a row |
| T3 | green | seeds I1-I20, A1-FCLASS F3=R rows and Remark l.62 consumers mapped |
| T4 | green | 292 hit paragraphs, 292 assigned, per file equal |
| T5 | green | reviewer confirmed 7 sampled N-use assignments |
| HOM | green | 15 listed paragraphs, each N-use (homonym) |
| MUT | green | inserted after Main l.2; hits 292 -> 293; new unassigned ['papers/Main.md#ef0f4106d44a1586'] |
| DEC | green | case 1: ('KEEP', ['a']) (expected ('KEEP', ['a'])); case 2: ('KEEP', ['a']) (expected ('KEEP', ['a'])); case 3: ('RESTATE-CANDIDATE', 'WF AND FCR') (expected ('RESTATE-CANDIDATE', 'WF AND FCR')); case 4: ('RESTATE-CANDIDATE', 'FC2') (expected ('RESTATE-CANDIDATE', 'FC2')); case 5: ('RESTATE-CANDIDATE', '(FSS OR WF)') (expected ('RESTATE-CANDIDATE', '(FSS OR WF)')); case 6: ('NOT-CONSUMED', []) (expected ('NOT-CONSUMED', [])); case 7: ('INCOMPLETE', ['a']) (expected ('INCOMPLETE', ['a'])) |
| P | green | no row contradicts a predecessor verdict or an A1-FCLASS F3 entry |

T4 is computed by the same fresh trace run as T1. That satisfies T4's wording, but T4 is not an independent control.

## Rows

The rows are in `rows.json`, each with its class, sufficient conditions, kernel witnesses, paper argument, countermodels, layer, scope, `root-restricted` field and seed / A1-FCLASS links. Classes: X_g 1, X_l 5, W 11, N 28, U 4.

**X_g (global).**
- **R-FD** applies the Barandes route to the observer through Lemma 1 (Main §3.1 l.212, l.218, l.226; §3.4 l.552). The per-horizon transition family over every configuration of `C_V` is given a representation on a finite-dimensional Hilbert space (dimension at most `n^3`; sufficiency imported from [11, 12]). Main l.218 states: "The proof requires a finite-dimensional configuration space (Lemma 1)".
  - On the rooted object, FC2 and FC3 collapse to XV (FINCAP-MIN `l1_rooted`).
  - The identity rooted family on ℕ satisfies FC1, FC3e, WF, WF-comb, FS, FHs, FSS and FCR (`FinCap3.w_id_fcr` for FCR). A representation of it needs infinitely many pairwise orthogonal nonzero projections, which no finite dimension carries (paper). So the conclusion fails at every menu condition below XV, and minimality is not open.
  - `root-restricted`: holds. Restricted to finitely many roots, the matrix family is finite.
  - What XV buys here is finite dimension only. An infinite-dimensional representation without XV is attributed to Calvo [13], which is imported and not checked here.

**X_l (local hypotheses of conditional theorems about finite carriers).**
- **R-I6c**: characterization (i) under (T), with the same countermodel as R-FD.
- **R-I7a**: rooted all-time classification, realizable ⇒ periodic. Countermodels are `t6b_fails` (FC1, FC3e) and a paper cycle family (FCR, WF). `root-restricted`: fails.
- **R-I7b**: the converse, periodic ⇒ realizable. The countermodels `t6a_fails_fc1_fc3e` and `rootedMap_row_support` cover FC1, FC3e and FCR. `root-restricted`: holds (paper).
- **R-I18bvn**: Birkhoff realization with a finite uniform hidden space. A pair-block countermodel covers FC1, FC3e, FCR and WF (paper). `root-restricted`: open.
- **R-I18ip**: the (IP) remark. Its hypotheses entail finite `C_V`, because a uniform probability on `C_V` exists only when `C_V` is finite. `root-restricted`: fails, because the column-sum identity sums over all roots.

**W (a weaker condition suffices; sharpness open in every case).**

| Row | Sufficient condition | Witness |
|---|---|---|
| R-I1a, stochastic-inverse lemma | FCR | `w_perm` |
| R-I15a, R-I15b, near-return corollary and its application | FCR | paper |
| R-I2a, readback lemma | FSS or WF | `n2`; restriction to the finite support (paper) |
| R-I6b, characterization (iii) ⇒ (ii) | FSS or WF | as R-I2a |
| R-I10a, R-I10b, physical-memory theorem and the C2 contrapositive | WF | paper |
| R-I5f, S ⇒ D, S ⇒ Q_fb | WF | `r1` |
| R-I5pa, process dilation | WF | `d1` |
| R-I6a, characterization (ii) ⇒ (iii) | WF | `r1` |
| R-I9, intervention dilation | WF-comb | `d1`, `d_iff` |

For R-I10a and R-I10b, the bound holds with `n_V` replaced by the largest support size `s` of `P(X_{k+1} | X_k = x_k)` over positive-probability `x_k`, by a route that differs from Main's (rows.json). The `n_V` form follows when `C_V` is finite. Main's statements of the bound in terms of `n_V` (l.76, l.493, l.499, l.754) are conclusions that a restatement would change. Likewise, R-I20's proposition is N, but its quantitative forms at l.518 and l.580, `d ~ (n_V|A|)^{K/4}`, are stated in `n_V` and need finite `n_V` as stated.

**N (finiteness from another named source, or none).** The finite representative supplies it for R-I1b, R-I3a, R-I3b, R-I16, R-I18st, R-I18dp, R-LEM3, R-EI and R-I14. Other sources:
- R-I8: finite `H` (`n3_H`).
- R-I5r: the finite realization of class (D), that is, finite `H` and a finitely supported initial law. Finite `H` alone does not suffice.
- R-I13 and R-BELL: item (xiii), finite site alphabets and finite read sets.
- R-I12 and C-GR-count: a counting scale `ε`.
- C-GR-deep: (D1), finite sites.
- C-GR-app and C-SUB-T23: a finite total carrier.
- C-SUB-E3: E3.
- R-I11 and R-Q2: a supplied finite experiment.

R-I3c, R-I5pb, R-I7c, R-I18pu, R-I20, R-C2Q and R-DF need no finiteness from (xv).

**U.**
- **R-I18mc**, the measurable-carrier corollary. Parts (b)–(c) extend on paper to countable `C_V`. On an uncountable `C_V`, the diagonal form fails when `A_t(x, ·)` is not countably valued. Countability is not a menu condition, and no menu condition is shown sufficient here. FC1 appears sufficient for (b) and (c) by restriction to finite row supports; this is not established here.
- **R-I18op-nec** and **R-I18op-suf**, the two directions of the operational-completion characterization (Main l.374). The kernel proves them on a `Fintype` carrier: necessity `physical_of_exactAll`, sufficiency `exactAll_of_physical_general`, assembled in `exactAll_iff_physical_general`. Their form on an infinite carrier is neither proved nor refuted here.
- **C-GR-bridge** (`papers/GR.md` l.592, "The theorem requires Lemma 1 … the stochastic-quantum bridge") is U. GR's theorem assumes the genericity conditions (G1)–(G4), which R-FD's countermodel violates, so R-FD's class does not transfer to it.

**Pressure test of the X_g verdict (§A.31).** The favourable reading for (xv) is that R-FD needs it. That reading rests on one feature of Main's statement: the (T) representation is quantified over every configuration of `C_V` as a root. Restricted to finitely many roots, or to one experiment's reached configurations, the finite-dimensional statement holds under FC1 (`root-restricted`: holds). So the X_g verdict holds for the statement as Main makes it, and it would not survive a restatement of §3.1's application over finitely many roots. The conclusion is itself a finiteness statement: Main's definition (l.548) builds `H_V` on the basis `C_V` with a projector `P_i` for every configuration, so any representation of that form has dimension at least `|C_V|`. On the all-roots object, R-FD's conclusion is equivalent to XV. Main's §3.2 Stinespring route gives the same finite dimension on a finite representative, which is conditional on finite `S`; XV is what makes the statement unconditional for the actual observer. That restatement is an owner question, below.

## Inputs to the owner's §A.29 decision

- What (xv) is needed for: the finite dimension of the Barandes-route representation over all roots (R-FD); whether GR's theorem (C-GR-bridge) needs it is undecided. The §3.4 law-level equivalence, the dilations, the readback lemma, the stochastic-inverse lemma, the near-return corollary and the physical-memory bound do not need it. Each holds under WF, WF-comb, FSS or FCR, which are conditions on one experiment's accessible histories.
- The conditional theorems R-I6c, R-I7a, R-I7b, R-I18bvn and R-I18ip state finite `C_V` as their own hypothesis. A restatement of (xv) would leave them as conditional theorems, with their consumers listed in `rows.json`.
- Support levels:
  - **Mathematical.** The X_g countermodel is paper-level exact algebra. Kernel witnesses are listed per row.
  - **Physical.** The physical property behind (xv), finite resolution of a physical observer, "bounds each occurrence but does not by itself give the uniform bound used" (ledger item (xv)). That is FC1-type, and FC1 does not suffice for R-FD.
  - **Empirical.** None is claimed.

## Owner questions

1. Should Main §3.1's application of the Barandes route be stated over finitely many roots, or over one experiment's reached configurations? Under that restatement R-FD's statement holds under FC1 (`root-restricted`: holds). This unit does not decide that restatement. GR l.592 cites the same route; its row is U.
2. Should the W0 findings of `TRACE.md` be routed to correction units? They are:
   - the `Finiteness.lean` and `OIRealization.lean` docstrings, already under separate correction;
   - the glossary *Finite representative* entry (`book/glossary.md` l.77 and its mirror at FULL l.6581);
   - Main l.62's "use only" list.
3. Should the U rows stay U, or is a follow-up unit wanted? They are R-I18mc, R-I18op-nec, R-I18op-suf and C-GR-bridge. For R-I18mc, FC1 appears sufficient by restriction to finite row supports. For C-GR-bridge, (G1)–(G2) may make FC1, WF, FCR and FSS entail XV on GR's object.

## Lean

- No plan §9 target is admitted. L1 is decided on paper: restricting a finitely supported law to its finite support leaves every quantity of the readback lemma unchanged, so `n2` applies. L2 is decided on paper (see R-I10a). It is not formalized because the pinned Mathlib (v4.33.0) has no Fannes–Audenaert or other entropy-continuity bound; it has only the binary entropy function. Proving such a bound, together with the conditional-law setting of the theorem, is estimated to exceed the 120-line cap of plan §9. For L3, the FINCAP-MIN countermodels `t6b_fails`, `t6a_fails_fc1_fc3e` and `rootedMap_row_support` already decide I6 and I7.
- `comp/kernel_axioms.lean` prints `#print axioms` for the Main identifiers the rows cite. Re-run once after the review added `physical_of_exactAll` and `exists_perm_extending`; it exited 0 (an earlier invocation did not start Lean, because `lake` was not on `PATH`). Every identifier depends only on `propext`, `Classical.choice` and `Quot.sound` (`comp/kernel_axioms.out`). The modules were read from a build of `OIBridge` whose sources are byte-identical to the base for each imported module.
- Predecessor witnesses are read from their committed `.out` files. `dep_decide.py` first checks each `.lean` against its recorded SHA-256.

## Deviations

1. The pilot count (292) and the HOM paragraph identifiers were fixed at execution rather than in `PLAN.md` before freeze (`TRACE.md`).
2. None of L1–L3 is admitted. Each affected row is decided without it, as plan §9 provides.
3. The axiom report is a separate file, `comp/kernel_axioms.lean`. It proves nothing, and it is not `lean/FinCapDep.lean`.
4. T5 is the reviewer's step, recorded in `T5-review.json` (the reviewer's file, committed unchanged).
5. `decide()` checks a witness model for each W row rather than one model satisfying c* and failing XV, and does not absorb a disjunction implied by a single recorded condition. Neither affects KEEP; a RESTATE-CANDIDATE outcome would need both.
6. Correction to a control's code after review (fix 2): T2 read only identifiers inside `(kernel: …)` groups, so it missed `physical_of_exactAll` (Main l.374) and `exists_perm_extending` (l.544). It now checks every backticked identifier in an S paragraph, excluding file paths, `.py` files and probe scripts. The rows were extended to cover both identifiers.
7. Choices left open by the review:
   - Fix 2: R-I18op was split per direction (§A.34) as the review states. `exactAll_iff_physical_general`, which Main l.374 cites, was added to both direction rows, because the review's kernel lists left it unmapped and T2 would be red. The assembled equivalence witnesses both directions.
   - Fix 3: C-GR-bridge was reclassified as U. No witness on GR's own object is supplied.
   - Fix 11: R-I18mc was kept as U, with the FC1 route recorded as not established.

## §A.42 item 8 trace

| Reference | Used by | Classification |
|---|---|---|
| `main` `3bc7a92607d793196d4be94d2a38f09d34bff0d4` | traced text, kernel, census registry, A1-FCLASS (control P) | Support on `main` |
| FINCAP-4 `963217de`, FINCAP-3, FINCAP-2, FINCAP-MIN records | row witnesses and countermodels; their `.lean` and `.out` files | Support off `main`: a gap, closed only by landing with or after them; this branch descends from all four |
| CAP-PHYS `21d74d62` | origin of seed rows I1–I14 | Provenance: no control, rule or verdict uses its content |
| [11, 12], [13] (Barandes; Calvo) | R-FD sufficiency (imported); remark on infinite dimension | External literature, imported as Main imports it; not checked here |
| #914 comments 7487438236, 7484392683, 7483395021, 7488341164, 7488014461 | direction, approval, goal link | Provenance |

## Resources and record

- Python under `nice -n 10`, `python3 -I`. `dep_decide.py` runs in about 1 s.
- Lean: 3 invocations (one did not start); 10.2 s and 11.5 s; peak resident memory 3.3 GB; 0 new proof lines.
- Disk: 1.6 GB free at start.

## Recipe

From the repository root at this record's commit:

    python3 -I verification/audits/foundations/fincap-dep-914-20261207/comp/trace_hits.py
    python3 -I verification/audits/foundations/fincap-dep-914-20261207/comp/dep_decide.py
    lake env lean verification/audits/foundations/fincap-dep-914-20261207/comp/kernel_axioms.lean

The Lean command is run in the `verification/lean-mathlib` project, built at the base.

## SHA-256

    13c69b627539c074e7ad831d95ab8bf475f57bddf8ba97c988ce8f8946bab020  PLAN.md
    23a086e01759c305bd6232d5e9da3b6a83b543088e007d4d4f53a6cd37623ad6  TRACE.md
    dc171623a5e8f891387301c7dcd5b2c6eae0c53118af17105897fdb5ad2e45b1  rows.json
    5909745fab59ca37e10cb41437f2bb0072c8cd39c091490017225c17db2e983a  T5-review.json
    3fd0e3797f03f38a9b0dc8dbf6ee23988cec72a7e23c0cf77b071597333be82a  comp/trace_hits.py
    99a7091924ea067962f6eb9cea115d8875b49d60d84cb739b7e688df88f33840  comp/dep_decide.py
    bcf5434d46c10e25d71dbd2f4847b88d9c8f229eb5b7c28dfed962143c1980ab  comp/kernel_axioms.lean
    50b8e99d07357f9f226b548240efc45b130eb08f802c6cd0f14b641d2afd5046  comp/kernel_axioms.out
