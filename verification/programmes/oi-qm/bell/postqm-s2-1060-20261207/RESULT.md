# OI-POSTQM-1060 stage 2: result

Goal link (§A.47): as in `PLAN.md` (lane 5, #1060, BELL-SEL and BELL-QSET, under #868; #914 row
16). The unit decides, for the native class `P_cub` of `PLAN.md` §2, whether the reachable CHSH set
exceeds 2√2, whether native correlators leave the quantum correlator set within 2√2, and whether a
named Tsirelson candidate follows from native premises. Plan frozen at `efdacc91`; execution under
the owner's conditions (`amaybaum`, #914 comment 7488341164): N1(i) and N1(ii) are "conditional
mathematical investigations", studied "without claiming that embedded observers can physically
realize the required operations"; the discovery sub-space is selected "using computational cost,
not observed CHSH values" and frozen before the scientific search; "Claims about physical Bell
experiments: Not authorized while O-K2 remains unresolved." Verification status: kernel file
compiled locally, controls green except G9 at q = 2 (0 cases; no verdict uses that run); independent non-author result review: accept with fixes, the fixes applied in this text; accountable Issue
#1060.

## Outcome, in the owner's three categories

- **Correlations exceeding the quantum bound:** established as a mathematical statement about the
  native class `P_cub` (verdict (a) below): a kernel-certified native law with NS-obs and |S| = 4.
  Its binarized box is the PR box. The two wings are not causally separated in the substratum
  (CONE fails); the quantum bound 2√2 and the quantum correlator set refer to parties without
  communication, so the comparison is between the box's statistics and that set, not between
  two causally separated native observers and quantum mechanics.
- **A physical condition selecting the quantum bound:** not established. Each of the three
  candidates of N1 is violated by that law (box level for (i) and (ii), process level for (iii)).
- **Neither result established:** not the case for `P_cub`; the departure is mathematical only.

A mathematical departure from quantum correlations is not yet an experimentally testable
prediction. No comparison with performed Bell tests is made, and no claim about physical Bell
experiments is made (O-K2 unresolved).

## Verdicts (`PLAN.md` §5)

- **(a) BEYOND-Q, P = P_cub.** Under `P_cub` ((x), (xi), (xiii), (xiv), canonical measure, herald
  conditioning, NS-obs, CONE dropped), the native law B1 — `Q = Z_3`, `h = (0, 0, 2)` (that is
  h(s) = 2 if s = 2, else 0), wing B at (1, 1, 0) (graph distance r = 2), readout d = 2 steps after
  the kicks, one free site at (−1, 0, 0) with its t = 0 pair as herald and herald set
  {(1, 0), (1, 2)}, kicks k_A = 1, k_B = 2, on the torus of side 9 — (the herald site is the free site itself, so herald conditioning
  prepares the uniform law on the herald set; NS-obs holds for observers who do not hold the
  herald's value: with that value and B's readout at setting 1, A's setting is determined; the
  herald precedes the kicks and does not depend on the settings, so no outcome is postselected) reaches |S| = 4 > 2√2
  (kernel: `b1_table`, `b1_ns`, `b1_corr`, `b1_witness`); ROB fails (`b1_not_rob`), with
  signalling ε under admixture ε (`admixture_sig`, `b1_signature`); its signature for an observer
  with preparation precision ε under admixture of weight ε of the point mass at the herald-selected state (1, 0) is a change of
  exactly ε, with A's setting, in the probability of
  B's readout (0, 1) at B's setting 1. Levels (§A.29): mathematical — kernel-certified;
  physical — the departure is permitted by dropping CONE: the readout time d = 2 reaches the graph
  distance r = 2, so A's kick reaches B's wing within the run, and in each of the two
  herald-selected states B's readout at setting 1 depends on A's setting. The herald-selected
  two-state law is uniform on two states in which that dependence is exchanged, so the dependence
  cancels in B's marginal. The law is no-signalling only at that law (ROB fails), and the
  unconditioned arranged-set law (uniform on all nine values of the free site) does not meet
  NS-obs. This is one bit of one-way communication within the run masked by a uniform two-valued
  key, which simulates the PR box; whether embedded preparations
  realize such a law is not established, and no physical support is claimed; empirical — none.
- **(a′) DEPART-IN:** not assessed. The runs printed the six highest candidates per q (all at
  S = 4) and did not record the values of the others, so whether native herald laws with
  2 < S ≤ 2√2 occur in the searched space is not known from this unit; D2 was not compiled.
- **(b) QBOUND:** does not hold for `P_cub`. N1 below: every candidate is violated by B1.
- **(b0) BELL-LOCAL:** not reached for any P. No run completed its frozen sub-space (measurement
  below); for q = 2 no herald law with NS-obs and |S| > 2 was found in the 70 blocks completed,
  which is an incomplete exhaustive computation, not a verdict.
- **(c) OPEN** does not apply to `P_cub`, where (a) holds. Candidates violated by kernel-certified
  laws: (i), (ii), (iii), each by B1.

No stop condition of §5 is met: (a) holds for `P_cub`, and neither (b) nor (b0) holds for it.

## N1: Tsirelson candidates against `P_cub`

- **(i) macroscopic locality** (Navascués and Wunderlich 2010; conditional mathematical
  investigation, as the owner set it). Direction used: a box with macroscopic locality lies in
  the NPA level-1 set, whose principal submatrix on A0, A1, B0, B1 is a unit-diagonal Gram matrix,
  so its correlators have unit vectors (Q1's hypothesis). B1's correlators (1, 1, 1, −1) have no
  unit vectors (`b1_no_vec`, D1 certificate z₁ = (0, 1, −1, 1), z₂ = (−2, 0, 1, 1), pairing −3).
  So B1's box violates (i) as a box property; by the external result that quantum boxes have
  macroscopic locality (Navascués and Wunderlich 2010), it lies outside the quantum set. Whether an
  embedded observer can perform the N independent repetitions is not claimed.
- **(ii) information causality** (Pawłowski et al. 2009; conditional mathematical investigation).
  Direction used: information causality implies (E00 + E01)² + (E10 − E11)² ≤ 4 for the correlators
  of a two-input, two-output box; B1's binarized box is the PR box (uniform marginals, outputs
  correlated as a ⊕ b = xy), for which Pawłowski et al. show the violation directly. Kernel:
  `b1_not_q2` (the left side is 8). So B1's box violates (ii); by the external result that quantum
  boxes satisfy information causality, it lies outside the quantum set. Composition with
  communication by embedded observers is not claimed.
- **(iii) causal locality of the reduced process** (Barandes, Hasan and Kagan 2025). Direction
  used: a causally local indivisible stochastic process gives |S| ≤ 2√2; this bound is reached
  through the Barandes stochastic–quantum correspondence, and N1(iii) rests on that
  representation. B1 violates causal locality directly: in each herald-selected state B's readout depends on A's
  setting within the run (`b1_table`). The contrapositive of BHK's bound (|S| = 4 > 2√2) gives the
  same conclusion only if B1's reduced process is a bipartite indivisible stochastic process in
  their sense, which is not checked here. This violation is stated for the native process only and does not by itself
  place the box outside the quantum set; (i) and (ii) do.

No candidate is proved for all of `P_cub`; no new premise is proposed.

## Kernel

`lean/PostQMS2.lean` (348 lines; stop at 600), importing stage 1's `PostQM`;
`lean/PostQMS2.out` is its `#print axioms` output: 19 theorems, each depending only on
`[propext, Classical.choice, Quot.sound]`; no `sorry`, `admit` or `native_decide` (the readout
table uses `decide +kernel`, kernel reduction). Statements: Q1 `vec_chsh_le` (unit vectors ⇒
|S| ≤ 2√2), Q2 `uffink_chsh_le`, D1 `dual_cert_no_vec` (certificate ⇒ no unit vectors; one
direction only, as the plan uses it), B1 as listed above (the kernel states the herald-conditioned law directly, weight 1/2 on each
herald value; conditioning the uniform law on Z_3² at the free site on the herald set gives it), `updT_translate` ((xi)'s translation
clause for the update used). Named instances of the hypotheses: Q1 `g4_vectors`, `g4_q1`; Q2
`g4_q2`; D1 `g5_no_vec`, `g6_no_vec`. Where a verdict says "quantum", the external input is
Tsirelson (1980), quantum correlators ⇒ unit vectors; its converse and the Landau /
Tsirelson–Landau–Masanes form are not used.

## Controls (`PLAN.md` §6)

Each search run first runs G3–G8 and C1, then the search, then G1, CERT, G2, G9; green in all three runs (`comp/s2search-q{2,3,4}.out`), except that G9 checked 0 cases at
q = 2 (no candidate), which fails G9 there under §6's count rule; no verdict uses q = 2's run:

| control | q = 2 | q = 3 | q = 4 |
|---|---|---|---|
| G1 CONE instances, rays evaluated, all |S| ≤ 2 | 124004 | 279558 | 576832 |
| CERT certified rays evaluated, all |S| ≤ 2 | 124706 | 279918 | 577624 |
| G2 A5 NS-hist instances (laws), fixed functions |S| ≤ 2 | 1500 (11940) | 1500 (12084) | 1500 (14716) |
| G9 candidates replayed on the full torus | none found | 6 | 6 |

G2's setting-dependent maximum, reported beside it: 2 in each run. G3: W certifies at CHSH 4 with
NS-obs, and the class test rejects it (a 3-cycle in its read graph; a rule that is not one function
of the neighbour sum) while accepting the four native Z_2 rules on a simple-cubic star. G4: the
quantum box has explicit planar unit vectors and D1 finds no certificate. G5: certificate with
pairing −3/5 at S = 14/5. G6: certificate, and Q2's left side 8 > 4. G7: signalling 1/50 detected.
G8: four exact decisions. C1: Birkhoff cones of order 3 and 4. An uncommitted re-derivation of the B1 table during execution is provenance only; the table
rests on `b1_table`.

## Discovery search: measurement

Sub-space: `comp/subspace.json`, written by `comp/pilot.py` (one rule per Q, h(s) = s² + 1; cost
only: no CHSH value and nothing derived from correlators computed) and committed and pushed at
`290c3524` before any search run. Cost rule: blocks (r, B, d, n) in increasing estimated cost while
the cumulative estimate stays at most 900 s. Selected: q = 2 all 72 blocks (131670 arranged sets
up to the wing pair's symmetries), q = 3 54 blocks (2258 sets), q = 4 37 blocks (217 sets).

Runs (code at `82817c6b`, committed before the runs and first pushed with their outputs at
`447b4f63`, one per q, concurrent, 30-minute limit): each reached the limit — q = 2
in block 71 of 72, q = 3 in block 49 of 54, q = 4 in block 27 of 37. The machine was shared with
other units' processes (load near 8 on 4 cores, three concurrent runs), and the pilot's estimate
did not bound the runs under that load. Each run ended at §7's 30-minute hard stop; no further run
was made and the space was not widened.

| q | instances | herald choices | rays | certified | herald rays with |S| > 2 | undecided (non-herald ray > 2) | undecided (evaluation) | max |S| |
|---|---|---|---|---|---|---|---|---|
| 2 | 267234 | 756338 | 966325 | 966325 | 0 | 0 | 0 | — |
| 3 | 96912 | 164988 | 419964 | 364686 | 156 | 96 | 0 | 4 |
| 4 | 155277 | 155277 | 641216 | 623614 | 32 | 0 | 0 | 4 |

Coset-support herald rays above 2: 0 in each run. Every printed candidate has r = 2, B = (1, 1, 0),
d = 2 and one free site adjacent to A; one of them (q = 3) is kernel-certified as B1 and is the only
law that enters a verdict.

## Deviations and interpretations

1. The selected sub-space is stated in `comp/subspace.json`, committed before the search, as the
   owner's condition requires; the plan text, frozen before the pilot, carries no list.
2. The pilot's first pass timed the first 3 arranged sets of each block; it was replaced, before
   the freeze commit and before any search, by 20 evenly spaced sets per block, because 3 sets from
   the start of the order do not bound a block's cost. Both passes computed cost only.
3. The certificate is `stab_local_chsh` instantiated with A's readouts at both local settings as
   A's alphabet (and likewise for B), which covers non-additive rules; certified rays were not
   evaluated except in CONE instances and for the first 2000 (control CERT).
4. D1's family uses the 16 signed permutations generated by the CHSH symmetries; ±z give the
   same matrix, so they yield the plan's 8 images. D1 is applied to one maximizing outcome-function
   pair per candidate.
5. The T2-H follow-up's X1–X3 fixtures were not available to this unit; the classification order
   is implemented as the plan states it (certificate, coset test, exact CHSH; coset-support and
   unevaluable rays above 2 undecided) and is not separately fixture-tested. `PLAN.md` §9 required
   the fixtures to land with this record; they do not. The search's classification, and so (b0)
   and (a′), is affected; (a) is not, since B1 is kernel-certified directly.
6. G2 is capped at 1500 NS-hist instances per run; the complete non-wing history is taken over the
   backward cone at t = 0 and t = 1 (the kick time), unkicked.
7. The search evaluates the dynamics on the readouts' backward cone, which equals the evolution on
   the torus of side L = 2(1 + d) + r + 1; G9 and the kernel use the torus itself.
8. An intermediate commit (`447b4f63`) carried vector-literal notation that the committed-text
   rules exclude; it was replaced in the next commit.

## Resources

Lean: 16 invocations (3 refused at once for a root-path error, 3 builds of the imported modules,
10 of `PostQMS2.lean`), about 25 minutes of Lean wall time, 348 lines. Search: 3 runs of about
29 minutes each, outputs 32 kB. Pilot: two passes, 17 s and 68 s. Disk use under 300 kB in the
record.

## Reproduction

From the commit that adds this file, in `comp/`: `python3 pilot.py` rewrites `subspace.json` (the
timings, hence possibly the selection, depend on the machine; the committed file is the frozen
one); `python3 s2search.py q` for q = 2, 3, 4 (expected: controls PASS, then on a machine no faster
than the one used, the time-limit abort; candidates at S = 4 for q = 3 and 4). Lean:
`lake env lean lean/PostQMS2.lean` with stage 1's `PostQM`, NLREACH's `NLReach` and NPREP's `NPrep`
on the search path (Lean v4.33.0, Mathlib revision `db584cd6`); expected output
`lean/PostQMS2.out`.

## References off `main` (§A.42 item 8)

| reference | claim | classification |
|---|---|---|
| stage-1 head `410e59ff`: `PostQM.lean` (`rob_chsh_le_two`, `admixture_sig`, `stab_local_chsh`, `NSobs`, `ROB`), `t2h.py` (`extreme_rays`, `dd_controls`), `plib.py`, `controls.py` (W) | B1's ROB and signature statements, the certificate, the polytope method, G3, G7, C1 | support off `main`; this branch descends from it and lands no earlier |
| NLREACH `bc9caaa4`: `three_gt_tsirelson`, W | `b1_witness`, G3 | support off `main`, ancestor of this branch |
| NPREP `6dbe6c5b` | imported through `PostQM` | support off `main`, ancestor |
| T2-H follow-up unit | classification order | provenance; not adopted from its branch (deviation 5) |
| plan reviewer's countermodel | `PLAN.md` §3 note | provenance only; no target or verdict uses it |
| Main §3.3, Lemma 3, ledger (x), (xi), (xiii), (xiv) | the class and G1 | support on `main` |
| Tsirelson 1980; Navascués and Wunderlich 2010; Pawłowski et al. 2009; Barandes, Hasan and Kagan 2025 | external inputs to the "quantum" statements and N1 | external, cited with direction |
| #914 comments 7487438236, 7488341164 | direction and conditions | provenance; owner decisions quoted with author |

## Remediation

(b0) and (a′) remain open for the frozen sub-space: completing the search needs a new unit (this one has used its three runs), on an unloaded machine or with a cheaper method, and recording every candidate's value would decide whether
in-interval departures occur. Whether a physical condition selects the quantum bound within OI is
open; within `P_cub` none of the three candidates does. The kernel results need a CI build.
