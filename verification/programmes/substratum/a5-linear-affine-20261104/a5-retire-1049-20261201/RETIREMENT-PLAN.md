# A5 retirement plan (draft, revision 1)

## 0. Standing

- **Status:** draft. Freezing it, amending it once frozen, executing it and merging its
  execution each need the owner's separate approval (§A.50 items 1, 2 and 5). It authorizes no
  work and changes no scientific status (§A.45 rules 1 and 3).
- **Authority:** owner decision withdrawing A5 under §A.50 item 6, with no replacement posit
  (#1049 comment 7302596688, `amaybaum`, 2026-12-01T06:11:46Z): "OI should impose neither
  linearity nor nonlinearity on substratum or observational dynamics by default. Linearity may
  still be introduced as an explicit local hypothesis wherever it enables scientific progress."
- **Criteria (owner):** (1) A5 removed completely, without replacement; (2) neither linearity
  nor nonlinearity imposed implicitly elsewhere; (3) existing results keep their necessary
  hypotheses; (4) unrelated results and posits unchanged; (5) future research can proceed without
  resolving the linearity question. Retirement does not investigate whether linearity is
  necessary and rests on no feasibility-study label; the study at `f44fcc75` (PR #1691) is
  provenance only.
- **Drafting snapshot D:** `955ec9272da41aeaab27c4dafc3033148718fb6f` (`main`); line numbers are
  at D.
- **Goal link:** #1049. The work decides how the corpus states its premises once A5 is withdrawn.
- **Scope:** `papers/`, `book/ch*.md`, `book/glossary.md`, the FULL mirror, `verification/README.md`,
  Lean docstrings and census notes, and the regenerated `.tex`/`.pdf`. No proof, Lean statement,
  Lean identifier, frozen record, receipt, legacy or preserved record is changed. No trial.

## 1. Wording

No new label. A result that uses linearity states it in plain words: "for a linear update",
"conditional on linearity of the update"; where the kernel is meant, the predicate is cited as
`A5`. The manuscript label A5 for linearity is retired and not reused (§A.30). The Lean identifier
`A5` keeps its meaning (additivity of the update) and is not a posit. Pre-existing unrelated uses
of "A5" (the anomaly equation in `book/appendix-b` and FULL 5920, 5933, 5945; "§A5" in
`OIBridge.lean`) are not touched.

## 2. Ledger change (`papers/Main.md:740`)

Item (vii) is removed; successors are not renumbered and the gap is not annotated.

| # | Current text | Corrected text |
|---|---|---|
| L1 | "...entering as empirical input E4 of the reconstruction; (vii) linearity of the substratum update (A5), a further restriction beyond the affine condition. The affine step uses base-point-independent first differences, which telescope to a constant plus an additive map; and, for the spatial results" | "...entering as empirical input E4 of the reconstruction; and, for the spatial results" |
| L2 | "(x) implies the bound of (ix) for $G_\varphi^{\rm ref}$, and with (vii) for $G_\varphi$" | "(x) implies the bound of (ix) for $G_\varphi^{\rm ref}$, and, for a linear update, for $G_\varphi$" |
| L3 | "Fifteen items, of unequal weight, and not fifteen independent physical assumptions" | "Fourteen items, of unequal weight, and not fourteen independent physical assumptions" |
| L4 | item (v): "(emergent descriptions of linear-mod-$q$ automata)" | "(emergent descriptions of mod-$q$ automata)" |
| L5 | item (xii): "which in the form formalized imposes no restriction on the rule" | "which, in the form formalized (additive link couplings), imposes no restriction on such a rule" (OQ-B) |

All other posits, (i), (iii)–(vi) and (viii)–(xvi), are unchanged in content. The affine
telescoping survives at SM:96 and Substratum:104. "Fifteen" at Main:238, 258 and Methodology:543
counts other things and is unchanged; "items (iv)–(xiv)" and "(ix)–(xi)" are identifier ranges.

## 3. Corpus grep (§A.25 step 1)

Terms, case-insensitive, over `papers/*.md`, `book/*.md`, `README.md`, `verification/README.md`,
the Lean trees and the census registry: `\bA5\b`, `linearity`, `\blinear\b`, `additiv`,
`(vii)`, `bijection-level`, `superposition`, `amplitude-scale`, and the range regex
`A[1-4][-–]A[56]|A5[-–]A6|A[1-4] and A5|A[1-4]/A5|A[1-4], A5`. Hits on linear algebra,
observer-level linear maps, quantum superposition, Koopman or unitary language valid for every
bijection, and sentences already stated for the exact linear model rule are legitimate non-target
uses (§A.25 step 4). The range regex gives 73 lines at D (Structure 38, Substratum 9, Methodology
4, ch02 4, GR 3, ch03 3, ch04 3, SM 2, ch05 1, glossary 1, verification/README 5), tabled in
Appendix A.

## 4. Correction table

Classes: **ledger**; **cond** (a result that uses linearity states it as a hypothesis; proof
unchanged); **over** (a statement that imposes linearity or nonlinearity, or overstates its
source, is corrected). FULL rows mirror their chapter rows with identical text (§A.14).

### papers/Main.md

| Loc | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| 740 | rows L1–L5 | section 2 | A5 withdrawn; (v), (xii) carry linearity into surviving premises | ledger |
| 370 | "For a linear update (ledger item (vii), §4.5) ... requires an update outside (vii)." | "For a linear update ... requires a non-linear update." | (vii) removed; the statement is about linear updates | cond |
| 428 | "so the update of this branch lies outside ledger item (vii) (§4.5)" | "so the update of this branch is not linear" | (vii) removed | cond |

### papers/SM.md

| Loc | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| 56 | "follows from center independence (A4), isotropy and linearity (A5) within the nearest-neighbour class; A4, A5 and the nearest-neighbour range are structural assumptions" | "follows, for a linear update, from center independence (A4) and isotropy within the nearest-neighbour class; A4, linearity of the update and the nearest-neighbour range are the assumptions of this form" | §4.1 Theorem assumes linearity | cond |
| 60 | "linearity and covariance assumptions A5–A6"; "its wave-equation form uses A4, A5 and nearest-neighbour range" | "linearity of the update and the covariance assumption A6"; "its wave-equation form uses A4, linearity of the update and nearest-neighbour range" | same | cond |
| 104 | "under linearity (A5) the dependences are the same at every state, so a coupling graph that varies with the state requires an update outside A5" | "for a linear update the dependences are the same at every state, so a coupling graph that varies with the state requires a non-linear update" | same | cond |
| 130 | "boundary spectral measure on the linear substratum" | "boundary spectral measure for a linear update" | the measure is computed for the linear rule | cond |
| 240 | "Linearity (A5) is a further restriction imposed on the selected lattice model, not a consequence of center independence" | "Linearity of the update is a hypothesis of the selected lattice model, not a consequence of center independence" | A5 withdrawn | cond |
| 428 | "lives at the substratum: on the H-link + H-cust branch it descends from"; ", a literal algebraic structure on the lattice, existing before any trace-out is performed."; "between gauge bosons (substratum objects) and fermions (observer-level objects)." | "on the H-link + H-cust branch descends from"; ", which Theorem 5 computes on the observer-level update of §4.4."; "between gauge bosons and fermions." | Theorem 5 is proved on observer-level objects (SM:340–342) | over |
| 493 | "The substratum dynamics is locally $\mathrm{U}(6)$ invariant" | "The observer-level update (§4.4) is locally $\mathrm{U}(6)$ invariant" | same | over |
| 501 | "As a statement about the bijection-level carrier $V_K$" | "As a statement about the carrier $V_K$" | same | over |
| 503 | "**Diagnosis: a level confusion between bijection-level and observer-level structure.**"; "via the bijection-level decomposition" | "**Diagnosis: a confusion between the carrier and the observer-level single-fermion space.**"; "via the decomposition" | same | over |
| 505 | "1. The bijection-level carrier at a site, which is the finite alphabet of values the lattice variable $\varphi$ can take, equipped after-the-fact with the complex inner-product structure $V_K = \mathbb{C}^6$ on which $M$ acts and Theorem 5 diagonalizes." | "1. The carrier at a site of the observer-level update (§4.4), $V_K = \mathbb{C}^6$, on which $M$ acts and Theorem 5 diagonalizes." | same | over |
| 509 | "is a structure that exists at the bijection level." | "is a structure of the observer-level update (§4.4)." | same | over |
| 511 | "At the bijection level, $V_K = V_3 \oplus V_2 \oplus V_1$ is correct"; "via the *induced* action of the bijection-level commutant."; "whose preimage in the bijection-level structure"; "both inherited from the bijection-level structure" | "For the observer-level update, $V_K = V_3 \oplus V_2 \oplus V_1$ is correct"; "via the *induced* action of the commutant."; "whose preimage in the carrier"; "both inherited from the carrier structure" | same | over |
| 515 | "Gauge bosons are properties of the coupling matrix $M$ itself — they live at the bijection level, where the direct-sum decomposition of $V_K$ is the literal structure and $\mathrm{End}(V_K)$ is the literal kernel produced by the Schur complement."; "The two sectors live at two different layers of the framework, and the layer separation is exactly what \"QM is emergent\" means." | "Gauge bosons are properties of the coupling matrix $M$ of the observer-level update, where the direct-sum decomposition of $V_K$ is the structure and $\mathrm{End}(V_K)$ is the kernel produced by the Schur complement."; "The two sectors are described by different objects: the gauge sector by endomorphisms of the carrier, the matter sector by the coarse-grained single-fermion space." | same | over |
| 565 | "a *real scalar bijection* $\varphi: S \to S$ governed by the lattice wave equation." | "a *real scalar bijection* $\varphi: S \to S$, in the selected model the lattice wave equation." | the definition does not fix the rule | over |
| 1416 | "The candidate classes use linear dynamics (A5), or the separate rounded realization ... The rounded realization does not inherit A5 or exact amplitude-scale invariance." | "The candidate classes use a linear update, or the separate rounded realization ... The rounded realization is not linear and lacks exact amplitude-scale invariance." | A5 withdrawn | cond |
| 1432 | "the wave-equation dynamics with its nearest-neighbor and linearity stipulations, and the alphabet — and the trace-out map $T$." | "the wave-equation dynamics with its nearest-neighbor stipulation, and the alphabet — the trace-out map $T$, and the observer-level update of §4.4 on which Theorem 5 is proved." | Theorem 5 is observer-level | over |

### papers/Substratum.md

| Loc | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| 50 | "compatible with center independence, isotropy, and linearity — governs" | "compatible with center independence and isotropy, for a linear update — governs" | Stage 2(b) | cond |
| 100 | the paragraph "(A5) **Linearity.** The selected wave-equation model assumes a linear update. ... remains open (§4)." | deleted | A5 withdrawn; content survives at SM:96 and line 104 | ledger |
| 104 | "and A5 imposes linearity beyond the affine-rule criterion." | clause deleted (ranges: Appendix A) | same | ledger |
| 114 | "Center independence + isotropy + linearity → wave equation" | "Center independence + isotropy, for a linear update → wave equation" | Stage 2(b) | cond |
| 145 | "+ A4 (center independence) + A5 (linearity) + A6" | "+ A4 (center independence) + linearity of the update (Stage 2(b)) + A6" | same | cond |
| 159 | "isotropy (E4), and linearity (A5) uniquely select" | "isotropy (E4), and linearity of the update uniquely select"; after the step's first sentence add: "Linearity is a hypothesis of this step, not a condition on the substratum." | owner decision; the one place linearity enters | cond |
| 210 | "Theories violating center independence, linearity, or background independence (violate A4–A6)" | "Theories violating center independence or background independence (violate A4 or A6)" | A5 withdrawn | over |
| 220 | "- A5 imposes linearity for the selected model." | "- Linearity of the update is a hypothesis of Stage 2(b) for the selected model." | same | cond |
| 274 | "A5 remains a stipulation for the selected linear branch." | "Linearity is a hypothesis of the selected linear branch." | same | cond |

### papers/GR.md, papers/Juno.md, papers/Methodology.md

| Loc | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| GR:128 | "For a linear update ([Main §4.5], ledger item (vii))"; "Under (vii), H-BD" | "For a linear update"; "For a linear update, H-BD" | (vii) removed | cond |
| GR:673 | "A2-A5 (determinism, bounded coupling, center independence, linearity) are required for OI's specific universality-class representative but not for the universality-class-level claims. A substratum satisfying S1-S4 but violating some of A2-A5 (e.g., a substratum with stochastic dynamics, or with nonlinear evolution)" | "A2–A4 (determinism, bounded coupling, center independence), and linearity where the representative takes it, are required for OI's specific universality-class representative but not for the universality-class-level claims. A substratum satisfying S1-S4 but violating some of A2–A4, or with nonlinear evolution (e.g., a substratum with stochastic dynamics)" | A5 withdrawn; nonlinear statement kept | over |
| GR:679 | "not on OI's specific structural conditions A2–A5." | "not on OI's specific structural conditions A2–A4 or on linearity." | same | over |
| Juno:372 | "use linear dynamics (A5)" | "use a linear update" | A5 withdrawn | cond |
| Meth:515 | "The substrate is the deterministic linear bijection $\varphi: S \to S$ of the foundational definition" | "The substrate is the deterministic bijection $\varphi: S \to S$ of the foundational definition" | the definition is not linear | over |

### papers/Structure.md

Range lines follow Appendix A. "A2 and A5" and "A2/A5" become "A2" at 33, 331, 333, 447, 514,
774. Other changes:

| Loc | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| 13, 27 | "OI's structural conditions A2 (determinism) and A5 (linearity) fail" | "OI's structural condition A2 (determinism) fails" | A5 withdrawn | over |
| 80 | "A3 (bounded coupling), A5 (linearity) may be violated" | "A3 (bounded coupling) may be violated" | same | over |
| 136 | "(A4) Center independence; (A5) Linearity; (A6) Background independence." | "(A4) Center independence; (A6) Background independence." | same | ledger |
| 218 | ", posed for linear dynamics" | deleted | SM:94 poses it for one dynamics class | over |
| 220 | ", and A5 imposes linearity on the selected branch." | ", and the selected branch takes a linear update." | A5 withdrawn | cond |
| 230 | "The remaining structural conditions A2 (deterministic bijection) and A5 (linearity) still fail per §6's analysis — lattice Monte Carlo is stochastic, and the Yang-Mills commutator-squared interaction remains nonlinear at the lattice level." | "The remaining structural condition A2 (deterministic bijection) still fails per §6's analysis: lattice Monte Carlo is stochastic." | same | over |
| 236 | "The challenge is that the alphabet-size hypothesis is posed for linear dynamics, which the continuum matrix-model violates. The bridge fails at A5." | "The challenge is that the alphabet-size hypothesis compares systems of one dynamics class at finite alphabet sizes, which the continuum matrix model is not." | SM:94 | over |
| 260 | "A4 (center independence), A5 (linearity), A6 (background independence)"; "while A5 imposes linearity ([Main §4.5], item (vii))" | "A4 (center independence), A6 (background independence)"; "while the selected branch takes a linear update" | same | over |
| 296–308 | subsection "### 6.5 A5 (linearity)" | deleted; §6.6–6.9 keep their numbers (Structure:439 and :514, verification/README:2335 and several records cite them) | same | over |
| 324 | table row "\| A5 (linearity) \| Fails \| ... \|" | deleted | same | over |
| 327 | "A2, A3 on the natural reading and A5 fail" | "A2 and A3 on the natural reading fail" | same | over |
| 329 | the paragraph "**The key failure is A5 (linearity).** ... genuinely nonlinear." | deleted | same | over |
| 341 | "(linearity and determinism at the substratum level vs.~Yang-Mills nonlinearity and path-integral structure)"; "underlying linear-deterministic dynamics" | "(determinism at the substratum level vs.~path-integral structure)"; "underlying deterministic dynamics" | same | over |
| 345 | "(iv) Reformulation of A2/A5"; "OI's A2 (determinism) and A5 (linearity) might admit reformulations"; the sentence "For A5: ... A5 might hold."; "treats A2 and A5 in the standard sense (bijection at the configuration level; linear in single-variable expansion)" | "(iv) Reformulation of A2"; "OI's A2 (determinism) might admit a reformulation"; sentence deleted; "treats A2 in the standard sense (bijection at the configuration level)" | same | over |
| 351, 359 | "The failures at A2 (determinism / bijection) and A5 (linearity) are deep"; "with the failures at A2 (determinism / bijection) and A5 (linearity) reflecting" | "The failure at A2 (determinism / bijection) is deep"; "with the failure at A2 (determinism / bijection) reflecting" | same | over |
| 367 | "at A2 and A5"; "deterministic-bijection / linear-wave-equation structure" | "at A2"; "deterministic-bijection structure" | same | over |
| 377, 381 | "with bounded coupling and linear wave equations on graphs of statistical isotropy"; "which uses linearity of the wave equation" | "with bounded coupling on graphs of statistical isotropy"; "which uses the observer-level update [SM §4.4]" | Theorem 5 is observer-level | over |
| 439 | "*A2/A5 reformulation*"; "underlying linear-deterministic dynamics" | "*A2 reformulation*"; "underlying deterministic dynamics" | same | over |
| 1008 | the sentence beginning "A5 (linearity) **holds** at the operator level"; "A3 and A5 are reframing-dependent" | sentence deleted; "A3 is reframing-dependent" | same | over |
| 1010 | the sentence beginning "A5 (linearity) does not translate cleanly"; ", A5 lacks a clean translation" | sentence deleted; clause deleted | same | over |
| 1012 | the sentence beginning "A5 (linearity) **fails**"; "A2, A5 and finiteness fail" | sentence deleted; "A2 and finiteness fail" | same | over |
| 1014 | "A3 and A5 vary by program" | "A3 varies by program" | same | over |

### Book chapters, glossary and FULL mirror

| Loc (chapter / FULL) | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| ch01:125 / 458 | "under the exactly linear update rule (A5)" | "under the exactly linear update rule of the selected model" | A5 withdrawn | cond |
| ch02:84 / 716 | the paragraph "*(A5) Linearity.* ... (SM §2.7)." | deleted | same; content at SM:96 | ledger |
| ch02:98 / 730 | "linearity (A5)" | "linearity of the update" | Stage 2(b) | cond |
| ch02:122 / 754 | "violating center independence, linearity, or background independence (violating A4–A6)" | "violating center independence or background independence (violating A4 or A6)" | A5 withdrawn | over |
| ch03:44 / 907 | "A3–A6 (bounded coupling, center independence, linearity, background independence)" | "A3, A4 and A6 (bounded coupling, center independence, background independence)" | same | over |
| ch03:88 / 951 | "violate A2 (determinism) and A5 (linearity) at the matrix-model bridge" | "violate A2 (determinism) at the matrix-model bridge" | Structure rows | over |
| ch03:238 / 1101 | "fail OI's A2 and A5" | "fail OI's A2" | same | over |
| ch04:28 / 1134 | "given A4, A5, isotropy and the nearest-neighbour range" | "given A4, isotropy, the nearest-neighbour range and a linear update" | Stage 2(b) | cond |
| ch07:46 / 1913 | "for the framework's linear update the bound" | "for a linear update the bound" | A5 withdrawn | cond |
| ch09:202 / 2619 | the paragraph "*A5 (linearity).* ... would not be." | deleted | same | over |
| ch18:170 / 4905 | "For the selected linear update on the infinite lattice" | "For the exact linear rule of the selected model on the infinite lattice" | result about that model | cond |
| ch18:182 / 4917 | "Under linearity (A5, Chapter 2 §2.4)" | "For a linear update (Chapter 2 §2.4)" | same | cond |
| ch19:182 / 5256 | "it is the deterministic linear bijection of the wave-equation update rule (Chapter 2)" | "it is the deterministic bijection of the update rule (Chapter 2)" | the definition is not linear | over |
| ch19:212 / 5286 | "(bounded coupling, center independence, linearity and background independence, with" | "(bounded coupling, center independence and background independence, with linearity of the update in the wave-equation model, with" | same | cond |

`book/glossary.md` and the ch02, ch03, ch04, ch05 range lines: Appendix A.

### verification/README.md

| Loc | Current | Corrected | Reason | Class |
|---|---|---|---|---|
| 1672–1673 | "It is then closed by the" / "architecture's own axiom. A5, additivity, gives" | "It is then closed under additivity, the kernel predicate `A5`, which gives" | A5 is not an axiom | over |
| 1689 | "conditional on A5" | "conditional on additivity (`A5`)" | hypothesis stated | cond |
| 2313 | "satisfying A2–A4 and not A5, and whether that class is admissible as OI physics is recorded as open." | "satisfying A2–A4 with a non-additive rule; whether it meets the remaining conditions is open." | A5 withdrawn | over |
| 923 | "the Substratum paper's conditions on a substratum" | "the conditions on a substratum that the Substratum paper stated at the audit's base" | A5 withdrawn; the list A2–A6 at 924 describes the audited record and stays | over |

Lines 924, 934, 1003, 1007 and 1029 describe the kernel predicates audited by a record and are
unchanged (Appendix A).

## 5. Lean and census

No Lean statement, proof or identifier changes: no §A.48 migration, no §A.35 supersession.
Modules taking `A5` as a hypothesis remain valid conditional theorems. Docstrings and notes only:

| Location | Current | Corrected |
|---|---|---|
| SubstratumInterfaceAudit.lean:101 | "**(A5) LINEARITY**: the rule is additive over the alphabet." | "**Additivity**: the rule is additive over the alphabet; a hypothesis of the theorems that take it." |
| StochasticInterface.lean:87–88 | "A5 is one of the architecture's own stated axiom predicates, not an addition." | "`A5` is a hypothesis of this theorem." |
| StochasticInterface.lean:116–117 | "The architecture" / "states A5 and states no ensemble beyond invariance" | "The architecture states no ensemble beyond invariance; additivity (`A5`) is the theorem's hypothesis" |
| HydroSourceAudit.lean:89 | "A5 is consumed as proved." | "`A5` is proved for the wave substratum, a linear update, and consumed as proved." |
| HexLatticeGas.lean:94–96 | "...in the A1–A4, ¬A5 class. ... recorded as open." | "...a reversible fluid witness with a non-additive rule, satisfying A1–A4; whether it meets the remaining conditions is open." |
| BackgroundIndependence.lean:50 | "the A5 amplitude-scale freedom" | "the amplitude-scale freedom of SM §2.7" |
| A6Instantiation.lean:321 | "the amplitude-scale freedom the manuscripts assign to A5" | "the amplitude-scale freedom of SM §2.7" |
| census note 739 | "The architecture's own axiom then closes it. A5, additivity, gives F 0 = 0" | "It is then closed under additivity, the kernel predicate `A5`, which gives F 0 = 0" |
| census note 993 | "the owner decision on A5 open" | "the owner decision on A5 recorded at #1049 c.7302596688" |
| census note 1041 | "the amplitude-scale freedom the manuscripts assign to A5 (Substratum.md:100)" | "the amplitude-scale freedom of SM §2.7" |

Census notes 525, 534, 835, 984 and 1050 describe the kernel predicate accurately and are
unchanged; no census anchor is touched.

## 6. Owner questions (all pending the owner's decision)

The plan's text applies the recommended answer to each.

- **OQ-A, ledger (xiii), $x(t+1)=F(x(t))-x(t-1)$ over $\mathbb{Z}/q$.** Recommended: (a), no
  change. (xiii) is a posit of the selected model, not an axiom of OI, and leaves $F$ free, so the
  dynamics it admits are linear or nonlinear as $F$ is.
- **OQ-B, A6 typed `V →+ V` in the kernel.** Recommended: (a), the one-clause scope correction
  to Main (xii) (row L5).
- **OQ-C, amplitude-scale gauge (affine relabellings of $\mathbb{Z}/q$).** Recommended: confirm
  that it imposes no condition on $F$ (SM:96: it "allows nonlinear rules"); only its attribution
  to A5 is corrected (section 5).
- **OQ-D, wording.** Recommended: no new label; plain "for a linear update" wording, and the Lean
  identifier `A5` kept.

**For the owner, outside this plan:** AGENTS.md §A.29 lists "linearity (A5)" among the posits of
the ledger. Changing AGENTS.md needs the owner's own decision.

## 7. Justification (§A.29), owner's text

A5 is withdrawn because fundamental linearity is not established as a necessary foundational
commitment. Results requiring linearity retain it as an explicit hypothesis. No replacement posit
is needed because the remaining posits define the framework without specifying whether its
dynamics are linear or nonlinear.

## 8. Artifacts and verification

- **Rebuild:** `sh ./build.sh Main SM Substratum GR Juno Structure Methodology` and
  `sh ./build.sh --book`; check page counts and dropped glyphs.
- **Before freeze:** this plan's single independent review, with a diff check of this revision.
- **At execution:** the build; re-grep of the section 3 terms with surviving counts, each survivor
  a legitimate use (§A.25 step 6), and zero hits for "ledger item (vii)", "(A5)" as a linearity
  label and A5-spanning manuscript ranges; `lake build` and the existing release gate in CI on the
  execution head; one independent review of the executed diff against the rows here. No new tool,
  check or trial. Note for the executor: `verification/lean/edge_rigidity_probe.py` pins the
  glossary's A6 entry; no workflow or gate runs it at D, and it is not changed.

## Appendix A. Range lines at D

Form 1 (class conditions): "A2–A6" → "A2–A4 and A6"; "A3–A6" → "A3, A4 and A6"; "A4–A6" →
"A4 and A6"; "A2–A5" → "A2–A4". Form 2 (hypotheses of the reconstruction theorem or of a result
that consumes Stage 2(b)): "A2–A6" → "A2–A4, A6 and linearity of the update"; "A3–A6" → "A3, A4,
A6 and linearity of the update". Form K: a kernel predicate range, unchanged. A line with several
ranges lists them in order. "Row" means the line's change is given in section 4.

| File | Lines, form |
|---|---|
| GR | 261 F1; 673 F1 then row (two "A2-A5"); 679 row |
| Methodology | 339 F2; 345 F2, F2; 367 F2, F2; 369 F2 |
| SM | 56 row; 60 row |
| Substratum | 104 F2 ("under E1–E7 and A2–A6 jointly"), F2 ("removing any of A3–A6" → "removing any of A3, A4, A6 or linearity of the update"), F2, F2; 133 F1; 191 F2; 193 F2; 205 F1; 210 row; 212 F1; 223 F2; 233 F2 |
| Structure | 13 row; 27 row; 33 "A2 and A5" → "A2"; 80 row, F1, F1; 86 F2; 134 F2; 140 F1, F1, F1 ("A3–A6"); 196 F2; 206 F1; 256 F1; 258 F1; 314 F1; 316 F1; 331 F1, "A2 and A5" → "A2"; 333 "A2 and A5" → "A2"; 339 F1; 345 row; 351 F1, row; 359 F1, row; 367 row; 375 F1; 439 row; 447 "A2 and A5" → "A2"; 514 "A2 and A5" → "A2"; 560 F2; 646 F1; 701 F1; 746 F1; 768 F2; 774 "A2 and A5" → "A2"; 866 F2; 1006 F1; 1014 row, F1; 1016 F1; 1030 F1; 1066 F1; 1237 F1; 1303 F1 |
| ch02 / FULL | 88 / 720 F2; 94 / 726 F2; 118 / 750 F2; 122 / 754 F2 (uniqueness class), row, F1 ("defense of A2–A6") |
| ch03 / FULL | 34 / 897 F2; 44 / 907 F1, F1, row; 238 / 1101 row |
| ch04 / FULL | 10 / 1116 F2; 26 / 1132 F2 ("A2–A6 identified in Chapter 2's reconstruction theorem", its list ending "background independence, linearity of the update"), F2 ("the class of finite substrata defined by A2–A6"), F1 ("defense of A2–A6"), F1 ("A3–A6 by the empirical content"); 28 / 1134 row |
| ch05 / FULL | 19 / 1336 F2 |
| glossary / FULL | 11 / 6506 F2 |
| verification/README | 924 K; 934 K; 1003 K; 1007 K; 1029 K |

Departures from the review's candidate list for form 2, each confirmed by reading the line:
added Substratum:223 and 233 (the reconstruction's input set and its displayed statement),
Structure:134, 196, 560, 768, 866 (inputs of the reconstruction or of its uniqueness), ch03:34
(mirror of Structure:86) and Methodology:339–369 (hypotheses of the constructive claim). Form 1
at Substratum:133 (the sentence already names the nearest-neighbour wave equation) and
Structure:258 (§6 assesses class conditions; its linearity subsection is deleted).
