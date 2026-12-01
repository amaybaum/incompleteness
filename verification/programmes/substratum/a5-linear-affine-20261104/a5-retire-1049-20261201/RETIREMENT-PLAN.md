# A5 retirement plan (draft)

## 0. Standing

- **Status:** draft for owner review. Freezing it, amending it once frozen, executing it and
  merging its execution each need the owner's separate approval (§A.50 items 1, 2 and 5). It
  authorizes no work and changes no scientific status (§A.45 rules 1 and 3).
- **Authority:** owner decision withdrawing A5 under §A.50 item 6, with no replacement posit
  (#1049 comment 7302596688, `amaybaum`, 2026-12-01T06:11:46Z): "OI should impose neither
  linearity nor nonlinearity on substratum or observational dynamics by default. Linearity may
  still be introduced as an explicit local hypothesis wherever it enables scientific progress."
  "The scientific verdict remains INCONCLUSIVE. Removing A5 is a framework decision, not a claim
  that fundamental linearity is false."
- **Evidence base:** the A5 dependency audit and the feasibility study accepted at
  `f44fcc751e6cc798c065918d9dd18e5c2ca60229` (PR #1691, verdict INCONCLUSIVE), with the S6
  corrections to the S2 labels.
- **Drafting snapshot D:** `955ec9272da41aeaab27c4dafc3033148718fb6f` (`main`). Line numbers
  below are at D.
- **Goal link:** #1049. The work decides how the corpus states its premises once A5 is withdrawn:
  which results become conditional on an explicit linearity hypothesis and which claims are
  corrected. It is a framework-integrity correction, not a test of linearity.
- **Scope:** `papers/`, `book/ch*.md`, `book/The-Incompleteness-of-Observation-FULL.md`,
  `README.md`, `verification/README.md`, Lean docstrings and one census note, and the regenerated
  `.tex`/`.pdf`. No proof, Lean statement, Lean identifier, frozen record, receipt, legacy record
  or preserved research record is changed. No trial is run.

## 1. Name of the local hypothesis

**H-LIN** (linearity of the update): the update $F$ is additive over the declared alphabet group,
$F(x+y)=F(x)+F(y)$, the kernel predicate `A5` of `OIBridge/SubstratumInterfaceAudit.lean`. H-LIN
is not a posit: it is a named hypothesis, stated locally by each result that uses it and carried
into its conclusion (Introduce, then challenge; §A.29). The identifier H-LIN is unused at D. The
label A5 is retired and not reused (§A.30); the Lean identifier `A5` is kept (section 5).

## 2. Ledger change (`papers/Main.md:740`)

Item IDs are identifiers: (vii) is removed, successors are not renumbered and the gap is not
annotated (the ledger already omits (ii)).

| # | Current text at D | Corrected text |
|---|---|---|
| L1 | "...entering as empirical input E4 of the reconstruction; (vii) linearity of the substratum update (A5), a further restriction beyond the affine condition. The affine step uses base-point-independent first differences, which telescope to a constant plus an additive map; and, for the spatial results" | "...entering as empirical input E4 of the reconstruction; and, for the spatial results" |
| L2 | "(x) implies the bound of (ix) for $G_\varphi^{\rm ref}$, and with (vii) for $G_\varphi$" | "(x) implies the bound of (ix) for $G_\varphi^{\rm ref}$, and, for a linear update (H-LIN), for $G_\varphi$" |
| L3 | "Fifteen items, of unequal weight, and not fifteen independent physical assumptions" | "Fourteen items, of unequal weight, and not fourteen independent physical assumptions" |
| L4 | item (v): "(emergent descriptions of linear-mod-$q$ automata) ... and whose exact linear rule conserves a quadratic invariant" | unchanged in substance; the clause already names the exact linear model rule. Checked at execution against the item count only. |

The affine-telescoping sentence in L1 is not lost: it is stated at SM §4.1 (SM:96) and
Substratum:100 (row S11 below). All other posits (i), (iii)–(vi), (viii)–(xv) are unchanged.
The count "fifteen" occurs once in the corpus at D (Main:740) plus `Main.tex`; re-grep at
execution confirms no other count.

## 3. Corpus grep (§A.25 step 1)

Terms searched case-insensitively at D over `papers/*.md`, `book/*.md`, `README.md`,
`verification/README.md`, with hit counts per file:

- `\bA5\b`: GR 2, Juno 1, Main 1, SM 5, Structure 28, Substratum 6, FULL 11, ch01 1, ch02 2,
  ch03 2, ch04 1, ch09 1, ch18 1, appendix-b 3 (an unrelated anomaly label; not touched),
  verification/README 7.
- `linearity`: GR 2, Main 2, SM 11, Structure 20, Substratum 9, FULL 10, ch02 3, ch03 2, ch04 1,
  ch07 1, ch09 1, ch18 1, ch19 1, verification/README 2.
- `(vii)`: GR 1, Main 3, Structure 1.
- Ranges and lists spanning A5 (regex `A[1-4][-–]A[56]`, `A5[-–]A6`, `A[1-4] and A5`,
  `A[1-4]/A5`, `A[1-4], A5`), 108 hits: Structure 44, FULL 19, Substratum 12, Methodology 6,
  ch02 6, ch04 6, GR 5, ch03 5, verification/README 5, SM 3, ch05 1, glossary 1. Handled by the
  range rule of section 4.
- `additiv`, `\blinear\b`, `superposition`, `amplitude-scale`: inspected hit by hit. Hits on
  linear algebra, observer-level linear maps, quantum superposition, linear response and the
  explicitly model-specific "exact linear rule" are legitimate non-target uses (§A.25 step 4) and
  are not changed, apart from the rows below.
- Lean (`verification/lean-mathlib`, `verification/lean`): `A5` in docstrings of four modules;
  census registry notes at lines 525, 534, 739, 835, 984, 993, 1041, 1050.

## 4. Correction table

Classes: **ledger**; **cond** (valid result kept, its linearity hypothesis made explicit as
H-LIN, proof unchanged); **over** (overstated claim corrected); **relabel** (a result about the
exact linear model rule stated as a result about that model). Audit labels: R-rows of the
dependency audit; K/B labels as corrected at S6. Each FULL row mirrors the chapter row above it
with identical new text (§A.14).

**Range rule.** Each of the 108 range hits (section 3) takes one of two forms, decided by what
the range names at that site:

- *class conditions* (membership of the OI class, comparison with another programme, the tally
  of §6 in Structure): "A2–A6" → "A2–A4 and A6", "A3–A6" → "A3, A4 and A6", "A4–A6" → "A4 and
  A6", "A2–A5" → "A2–A4", and "linearity" is dropped from the accompanying list (class
  **over**);
- *hypotheses of a result that uses linearity* (the reconstruction chain through the
  wave-equation step, Substratum:145, and every citation of "the reconstruction theorem
  (A2–A6)", including glossary:11): "A2–A6" → "A2–A4 and A6, with H-LIN", and likewise for the
  other ranges (class **cond**). Linearity is not dropped from a result's hypotheses.

A hit whose role is not settled by reading its sentence takes the second form, which removes no
hypothesis. The execution's review map records the form chosen for each hit. The rows below
state the remaining non-range changes.

### papers/Main.md

| Loc | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| 740 | rows L1–L3 | section 2 | A5 withdrawn | ledger |
| 370 | "For a linear update (ledger item (vii), §4.5) the difference ... a graph that differs between state classes requires an update outside (vii)." | "For a linear update (the local hypothesis H-LIN) the difference ... a graph that differs between state classes requires a non-linear update." | R9 (NEC-NL1, definitional) | cond |
| 428 | "so the update of this branch lies outside ledger item (vii) (§4.5)" | "so the update of this branch is not linear" | (vii) removed | cond |

Main:218, 298, 360 and 774 already state model-specific results; no change.

### papers/SM.md

| Loc | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| 56 | "follows from center independence (A4), isotropy and linearity (A5) within the nearest-neighbour class; A4, A5 and the nearest-neighbour range are structural assumptions" | "follows from center independence (A4), isotropy and the local hypothesis of linearity (H-LIN) within the nearest-neighbour class; A4 and the nearest-neighbour range are structural assumptions, and H-LIN is a hypothesis of this form" | R5/R20 (SUFF-NL2) | cond |
| 60 | "linearity and covariance assumptions A5–A6"; "its wave-equation form uses A4, A5 and nearest-neighbour range" | "the linearity hypothesis H-LIN and the covariance assumption A6"; "its wave-equation form uses A4, H-LIN and nearest-neighbour range" | R5 | cond |
| 104 | "under linearity (A5) the dependences are the same at every state, so a coupling graph that varies with the state requires an update outside A5" | "under linearity (H-LIN) the dependences are the same at every state, so a coupling graph that varies with the state requires a non-linear update" | R9 | cond |
| 130 | "boundary spectral measure on the linear substratum" | "boundary spectral measure of the linear model (H-LIN)" | R24 | relabel |
| 240 | "Linearity (A5) is a further restriction imposed on the selected lattice model, not a consequence of center independence" | "Linearity (H-LIN) is a local hypothesis of the selected lattice model, not a consequence of center independence" | A5 withdrawn | cond |
| 428 | "The SM gauge group ... lives at the substratum: on the H-link + H-cust branch it descends from the commutant (stabilizer) ... of the $O$-equivariant condensate $\Sigma$ (Theorem 5; the coupling matrix $M$ itself is scalar, $M = \mu I$), a literal algebraic structure on the lattice, existing before any trace-out is performed." and "between gauge bosons (substratum objects) and fermions (observer-level objects)." | "On the H-link + H-cust branch the SM gauge group is the commutant (stabilizer) ... of the $O$-equivariant condensate $\Sigma$ (Theorem 5; the coupling matrix $M$ itself is scalar, $M = \mu I$). Theorem 5 is proved for the observer-level linear update of §4.4; it does not place the group at the substratum." and "between gauge bosons and fermions." | B1 RESOLVED-OBSERVER; K5 NEEDS-NL5-ONLY | over |
| 509 | "The notion of \"a state in $V_K$ with definite gauge label\" is a structure that exists at the bijection level." | "The notion of \"a state in $V_K$ with definite gauge label\" is a structure of the observer-level linear description (§4.4)." | B1 | over |
| 511 | "At the bijection level, $V_K = V_3 \oplus V_2 \oplus V_1$ is correct and the stabilizer ... acts block-diagonally on it." and "via the *induced* action of the bijection-level commutant." | "In the observer-level linear description, $V_K = V_3 \oplus V_2 \oplus V_1$ is correct and the stabilizer ... acts block-diagonally on it." and "via the *induced* action of the commutant." | B1 | over |
| 515 | "Gauge bosons are properties of the coupling matrix $M$ itself — they live at the bijection level, where the direct-sum decomposition of $V_K$ is the literal structure and $\mathrm{End}(V_K)$ is the literal kernel produced by the Schur complement." | "Gauge bosons are properties of the coupling matrix $M$ in the observer-level linear description, where the direct-sum decomposition of $V_K$ is the structure and $\mathrm{End}(V_K)$ is the kernel produced by the Schur complement." The following sentence on fermions is unchanged. | B1 | over |
| 1416 | "The candidate classes use linear dynamics (A5), or the separate rounded realization ... The rounded realization does not inherit A5 or exact amplitude-scale invariance." | "The candidate classes use linear dynamics (H-LIN), or the separate rounded realization ... The rounded realization does not satisfy H-LIN or exact amplitude-scale invariance." | K5 (R_q member) | cond |
| 1432 | "the wave-equation dynamics with its nearest-neighbor and linearity stipulations" | "the wave-equation dynamics with its nearest-neighbor stipulation and the linearity hypothesis H-LIN where the substratum form is used, and the observer-level linear update of §4.4 on which Theorem 5 is proved" | B1; R5 | over |

SM:224, 228 state their lemma conditionally already; SM:292–298, 811, 1225–1227 already name the
exact linear rule; no change.

### papers/Substratum.md

| Loc | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| 50 | "compatible with center independence, isotropy, and linearity — governs the full **local lattice sector**" | "compatible with center independence, isotropy, and the linearity hypothesis H-LIN — governs the full **local lattice sector** of that linear model" | R5 | cond |
| 100 | "(A5) **Linearity.** The selected wave-equation model assumes a linear update. First differences ... Linearity imposes the additional zero-constant condition. ..." | "**Linearity.** OI imposes no linearity condition on the update. The selected wave-equation model takes linearity as a local hypothesis (H-LIN). First differences independent of the base point give exactly the affine rules [SM §4.1]; H-LIN imposes the additional zero-constant condition. The operational warrant for base-point independence remains open (§4)." (S11) | A5 withdrawn | ledger |
| 104 | "and A5 imposes linearity beyond the affine-rule criterion." | clause deleted | A5 withdrawn | ledger |
| 114 | "Center independence + isotropy + linearity → wave equation" | "Center independence + isotropy + linearity (H-LIN) → wave equation" | R5 | cond |
| 145 | "+ A4 (center independence) + A5 (linearity) + A6" | "+ A4 (center independence) + H-LIN (linearity, a local hypothesis of step (b)) + A6" | R5 | cond |
| 159 | "isotropy (E4), and linearity (A5) uniquely select" | "isotropy (E4), and the local hypothesis H-LIN uniquely select" | R5 | cond |
| 210 | "violating center independence, linearity, or background independence (violate A4–A6)" | "violating center independence or background independence (violate A4 or A6)" | A5 withdrawn | over |
| 220 | "- A5 imposes linearity for the selected model." | "- H-LIN, a local hypothesis, imposes linearity for the selected model." | A5 withdrawn | cond |
| 274 | "A5 remains a stipulation for the selected linear branch." | "Linearity is a local hypothesis (H-LIN) of the selected linear branch." | A5 withdrawn | cond |

### papers/GR.md, papers/Juno.md

| Loc | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| GR:128 | "For a linear update ([Main §4.5], ledger item (vii))"; "Under (vii), H-BD" | "For a linear update (the local hypothesis H-LIN)"; "Under H-LIN, H-BD" | R9 | cond |
| GR:673 | "A2-A5 (determinism, bounded coupling, center independence, linearity)"; "violating some of A2-A5 (e.g., a substratum with stochastic dynamics, or with nonlinear evolution)" | "A2–A4 (determinism, bounded coupling, center independence)"; "violating some of A2–A4 (e.g., a substratum with stochastic dynamics)" | A5 withdrawn | over |
| GR:679 | "structural conditions A2–A5." | "structural conditions A2–A4." | same | over |
| Juno:372 | "use linear dynamics (A5)" | "use linear dynamics (the local hypothesis H-LIN)" | K5 | cond |

### papers/Structure.md

Its 44 range hits follow the range rule; almost all are class conditions. Every "A2 and A5" or
"A2/A5" becomes "A2". Rows below give the remaining exact changes.

| Loc | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| 13, 27 | "OI's structural conditions A2 (determinism) and A5 (linearity) fail" | "OI's structural condition A2 (determinism) fails" | A5 withdrawn | over |
| 80 | "A5 (linearity)" in the condition list | removed | same | over |
| 136 | "(A4) Center independence; (A5) Linearity; (A6) Background independence." | "(A4) Center independence; (A6) Background independence." | same | ledger |
| 218, 236 | "the alphabet-size hypothesis of [SM §2.7], posed for linear dynamics"; "...which the continuum matrix-model violates. The bridge fails at A5." | "the alphabet-size hypothesis of [SM §2.7], which compares one dynamics class at finite $q$"; final sentence deleted | SM §2.7 is not restricted to linear dynamics | over |
| 220, 260 | ", and A5 imposes linearity on the selected branch."; "while A5 imposes linearity ([Main §4.5], item (vii))" | ", and the selected branch takes linearity as a local hypothesis (H-LIN)."; "while the selected branch takes linearity as a local hypothesis (H-LIN)" | same | cond |
| 230 | "The remaining structural conditions A2 (deterministic bijection) and A5 (linearity) still fail ... remains nonlinear at the lattice level." | "The remaining structural condition A2 (deterministic bijection) still fails per §6's analysis: lattice Monte Carlo is stochastic." | same | over |
| 296–308 | heading "### 6.5 A5 (linearity)"; "**Condition.** The wave equation governing $\varphi$ is linear in the configuration variables."; "**Status.** A5 fails directly: ... in structural disagreement with OI's reconstruction." | "### 6.5 Linearity"; "**Condition.** OI imposes no linearity condition on the update; the selected wave-equation model takes linearity as a local hypothesis (H-LIN)."; "**Status.** No condition applies. BFSS has nonlinear matrix dynamics; this is not a mismatch with OI's premises, and it is outside the scope of results proved under H-LIN." Lines 300–306 unchanged. | same | over |
| 324 | "\| A5 (linearity) \| Fails \| Commutator-squared interaction is nonlinear; structural mismatch \|" | "\| Linearity \| No condition \| Commutator-squared interaction is nonlinear; outside the scope of H-LIN results, not a mismatch \|" | same | over |
| 327, 329 | "A2, A3 on the natural reading and A5 fail"; "**The key failure is A5 (linearity).** ... Wave-equation linearity plays an essential role: it is the linearity that the alphabet-size hypothesis [SM §2.7] presupposes, and it is the wave-equation structure that produces the cubic-lattice spectrum ... genuinely nonlinear." | "A2 and A3 on the natural reading fail"; "**The gauge routes differ.** The reconstruction uses cubic-group decomposition ... [SM §§4.5–4.9]; the gauge group is obtained from the observer-level linear update (Theorem 5, [SM §4.4]). Matrix models reach the gauge group through a different route — emergent gauge fields from open strings ending on D-branes, or matrix-internal $U(N)$ symmetries enhanced in specific limits." | B1, K5 | over |
| 345 | "(iv) Reformulation of A2/A5" | "(iv) Reformulation of A2" | same | over |
| 359, 367 | "failures at A2 ... and A5 (linearity)"; "deterministic-bijection / linear-wave-equation structure" | "failure at A2 ..."; "deterministic-bijection structure" | same | over |
| 377, 381 | "class of deterministic bijection systems with bounded coupling and linear wave equations on graphs of statistical isotropy"; "which uses linearity of the wave equation" | "class of deterministic bijection systems with bounded coupling on graphs of statistical isotropy, with linear wave equations where H-LIN is taken"; "which uses the observer-level linear update [SM §4.4]" | B1 | over |
| 439 | "underlying linear-deterministic dynamics"; "*A2/A5 reformulation*" | "underlying deterministic dynamics"; "*A2 reformulation*" | same | over |
| 1008–1014 | sentences stating A5's status per programme; "A3 and A5 are reframing-dependent"; "A5 lacks a clean translation"; "A2, A5 and finiteness fail"; "A3 and A5 vary by program" | A5 sentences deleted; "A3 is reframing-dependent"; "A2 and finiteness fail"; "A3 varies by program" | same | over |

### Book chapters and FULL mirror

| Loc (chapter / FULL) | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| ch01:125 / 458 | "under the exactly linear update rule (A5)" | "under the exactly linear update rule of the selected model (the hypothesis H-LIN)" | ENERGY-INV is a result about that model | relabel |
| ch02:84 / 716 | "*(A5) Linearity.* The wave equation governing $\varphi$ is linear. ... Linearity is a further restriction. ..." | "*Linearity.* OI imposes no linearity condition. The selected wave-equation model takes linearity as a local hypothesis (H-LIN). The affine characterization uses the stipulated base-point-independent first differences; H-LIN is a further restriction. Covariance under affine relabelling also permits nonlinear rules (SM §2.7)." | A5 withdrawn | ledger |
| ch02:98 / 730 | "linearity (A5)" | "linearity (the hypothesis H-LIN)" | R5 | cond |
| ch02:122 / 754 | "violating center independence, linearity, or background independence (violating A4–A6). The framework's defense of A2–A6" | "violating center independence or background independence (violating A4 or A6). The framework's defense of A2–A4 and A6" | same | over |
| ch03:44 / 907 | "A3–A6 (bounded coupling, center independence, linearity, background independence)" | "A3, A4 and A6 (bounded coupling, center independence, background independence)" | same | over |
| ch03:88 / 951; ch03:238 / 1101 | "violate A2 (determinism) and A5 (linearity) at the matrix-model bridge"; "fail OI's A2 and A5" | "violate A2 (determinism) at the matrix-model bridge"; "fail OI's A2" | Structure rows | over |
| ch04:26 / 1132; ch04:28 / 1134 | "A2–A6 ... (determinism, bounded coupling, center independence, linearity, background independence)"; "given A4, A5, isotropy and the nearest-neighbour range" | "A2–A4 and A6 ... (determinism, bounded coupling, center independence, background independence)"; "given A4, the hypothesis H-LIN, isotropy and the nearest-neighbour range" | R5 | over / cond |
| ch07:46 / 1913 | "for the framework's linear update the bound" | "for a linear update (H-LIN) the bound" | R9 | cond |
| ch09:202 / 2619 | "*A5 (linearity).* The framework's emergent dynamics is linear at the visible-sector level. Matrix models with linear evolution on matrix degrees of freedom are consistent; non-linear matrix dynamics would not be." | "*Linearity.* OI imposes no linearity condition, and nonlinear matrix dynamics is not excluded by it." | Structure 6.5 | over |
| ch18:170 / 4905; ch18:182 / 4917 | "For the selected linear update on the infinite lattice, with prime $q$"; "Under linearity (A5, Chapter 2 §2.4)" | "For the selected linear model (H-LIN) on the infinite lattice, with prime $q$"; "Under the hypothesis H-LIN (Chapter 2 §2.4)" | STRING-2/COMP-2 are results about that model | relabel |
| ch19:212 / 5286 | "(bounded coupling, center independence, linearity and background independence, with ..." | "(bounded coupling, center independence and background independence, with linearity as the local hypothesis H-LIN of the wave-equation model, with ..." | same | cond |

`book/appendix-b` uses "(A5)" as an anomaly label unrelated to linearity; not touched.

### READMEs

| Loc | Current fragment | Corrected text | Reason | Class |
|---|---|---|---|---|
| verification/README:934 | "A3–A6, bounded coupling degree, center independence, linearity of the wave equation and background independence" | "A3, A4 and A6, bounded coupling degree, center independence and background independence, with linearity of the wave equation as the hypothesis H-LIN" | A5 withdrawn | over |
| verification/README:1003, 1007 | the A5 predicate and its kernel use | "the additivity predicate `A5` (the hypothesis H-LIN)"; content unchanged | identifier kept | relabel |
| verification/README:1673, 1689 | results conditional on A5 | "conditional on H-LIN (kernel predicate `A5`)" | R7/R25 | cond |
| verification/README:2313 | "satisfying A2–A4 and not A5, and whether that class is admissible as OI physics is recorded as open." | "satisfying A2–A4 with a non-additive rule; additivity is not an OI condition, and whether the class meets the remaining conditions is open." | A5 withdrawn | over |

`README.md` has no hit at D beyond legitimate non-target uses.

### Relabelled exact-linear-rule results (requirement 5)

ENERGY-INV, STRING-2, COMP-2, MIX-PHYS and the A5-PHYS bridge results are stated in mutable text
as results about the exact linear model rule (H-LIN), at every site found by the section 3 grep
that states them without that qualifier (rows ch01:125, ch18:170/182, SM:130 and the Main (v)
clause, which already qualifies). R17, R23 (definitional on linearity) and R24 (fixed-point rules)
are relabelled likewise wherever they occur unqualified. Frozen records stating them, including
the feasibility study's own records, are not edited.

## 5. Lean and census

No Lean statement, proof or identifier changes, so no §A.48 migration. Identifiers kept: `A5`,
`waveSubstratum_A5`, `waveZ_A5`, `linkSubstratum_A5`, `pk3e_A5`, `hexSubstratum_A5_witness`,
`hexSubstratum_not_A5`, `phi_fixes_zero`. Modules taking `A5` as a hypothesis remain valid
conditional theorems. Docstring changes only:

| Module:line | Current | Corrected |
|---|---|---|
| SubstratumInterfaceAudit.lean:101 | "**(A5) LINEARITY**: the rule is additive over the alphabet." | "**Additivity (H-LIN)**: the rule is additive over the alphabet. A hypothesis of the theorems that take it, not a posit of the framework." |
| StochasticInterface.lean:87–88 | "A5 is one of the architecture's own stated axiom predicates, not an addition." | "`A5` (the hypothesis H-LIN) is a hypothesis of this theorem, not a posit of the framework." |
| HydroSourceAudit.lean:89 | "A5 is consumed as proved." | "`A5` is proved for the wave substratum, a linear model (H-LIN), and consumed as proved." |
| HexLatticeGas.lean:94–96 | "...in the A1–A4, ¬A5 class. It lies in the class obtained by dropping A5's amplitude-scale gauge principle; whether that class is admissible ... recorded as open." | "...a reversible fluid witness with a non-additive rule, satisfying A1–A4. Additivity is not an OI condition, and the amplitude-scale gauge is a separate matter (SM §2.7: affine relabelling admits nonlinear rules); whether the witness meets the remaining conditions is open." |
| census JSON note at 1041 | "the amplitude-scale freedom the manuscripts assign to A5 (Substratum.md:100)" | "the additivity predicate `A5` (H-LIN; Substratum §2, Linearity)" |

Census notes 525, 534, 739, 835, 984, 993 and 1050 describe the kernel predicate accurately; no
change. The docstring edits need a kernel rebuild in CI only to confirm nothing else changed.

## 6. Owner questions (requirement 6: does removing A5 reintroduce linearity?)

Audit result: no definition reintroduces additivity of $F$ itself, but three premises carry
group structure on the alphabet and one carries additive typing. None is resolved here.

- **OQ-A (ledger (xiii), second-order form $x(t+1)=F(x(t))-x(t-1)$ over $\mathbb{Z}/q$).** The
  form uses the declared group's subtraction, so the dependence on $x(t-1)$ is additive even when
  $F$ is not. Options: (a) keep (xiii) as stated; this keeps Theorem 17 (time reversal, kernel),
  the continuous path and `ruleDynamics` over `AddCommGroup`, and leaves an additive $x(t-1)$
  dependence as a premise of the selected form; (b) generalize (xiii) to
  $x(t+1)=G(x(t),x(t-1))$ bijective in its second argument; this changes the ledger item, Lean
  definitions and Theorem 17's statement, is outside this plan and needs its own plan under
  §A.50 item 6; (c) keep (xiii) and state that the group is declared coordinates (the R-INV
  reading), which changes one sentence of (xiii) and no proof.
- **OQ-B (A6, background independence, typed `V →+ V` in the kernel; audit B5, OPEN).** The
  link coupling is additive by type. Options: (a) keep A6's formal content and state that its
  formalization covers additive link couplings only (one scope sentence, no proof change);
  (b) restate and reformalize A6 for general rules (new Lean work, separate plan); (c) leave it
  unstated, which this plan does not recommend, since the kernel would then carry linearity the
  ledger does not.
- **OQ-C (amplitude-scale gauge, affine relabellings of $\mathbb{Z}/q$; SM:96, 344, 585, 811).**
  It uses the group structure of the alphabet but imposes no condition on $F$; the plan records
  it as not reintroducing linearity and asks the owner to confirm.
- **OQ-D (name).** Confirm H-LIN as the hypothesis name, the identifier `A5` kept in Lean, and
  "conditional on linearity (H-LIN)" as the manuscript wording.

## 7. Most-basic justification (§A.29)

The posit-retention criterion, fixed in advance by §A.29, keeps a posit only where observation
forces it or a stated result needs it. The feasibility study found that no physical result of
the audited set (K1–K6) requires fundamental linearity or the affine condition under either
reading of A5: K1–K3 need neither, K5 needs only emergent linearity and its necessity is refuted
by the rounded rule $R_q$, and K4, K6 and K7 are undetermined. The observer-level results (B1,
B2) rest on the observer-level linear description, which is not A5. A5 was therefore needed only
by results that can carry it as a hypothesis. A replacement posit of nonlinearity is forced by no
observation and needed by no result either, so adding it would fail the same test. The minimal
ledger consistent with observation and with the stated results imposes neither, and linearity
remains available as the local hypothesis H-LIN wherever it enables a result. This is a decision
about premises, not a finding that fundamental linearity is false; the study's verdict remains
INCONCLUSIVE.

## 8. Artifacts and verification

- **Rebuild:** `sh ./build.sh Main SM Substratum GR Juno Structure` and `sh ./build.sh --book`
  (regenerates each `.tex`/`.pdf` and the FULL book). Check page counts and dropped glyphs.
- **Before freeze:** one independent review of this plan.
- **At execution:** the build above; re-grep of every section 3 term, recording surviving counts
  and confirming each survivor is a legitimate use (§A.25 step 6), with zero hits for
  `ledger item (vii)`, `(A5)` outside appendix-b, and A5-spanning ranges; `lake build` and the
  existing release gate in CI on the execution head; one independent review of the executed
  diff, mapping each changed passage to its row here. No new tool, check or trial.
- **Not done:** no frozen record, receipt, legacy record or preserved research record is
  edited; no proof is weakened; no premise other than A5 is changed.
