# Persistent adjacency and stochastic causal locality

This is a paper-only research plan under H-Bell #1060, coordinated under #914 and #868. It executes nothing. The planning scope is the owner-approved amendment at [#1060 comment 7356670434][scope]; the owner's approval is at [#914 comment 7356622175][approval], which also directs: "Reuse established mathematical results wherever their hypotheses are satisfied. Avoid duplicating existing proofs or introducing unnecessary verification and procedural complexity." Repository links are pinned to `main` at `0907679d79ab0dea95e8c17fb87e4632b206ce94`.

**Goal link (§A.47).** The item served is H-Bell (#1060, sub-question 1). The plan decides, for one fixed reversible update, one locally prepared pair, one separation schedule and one response deadline, whether the initial preparation produces an operative dependency that survives separation, and whether the resulting observer-level process satisfies the hypotheses of the Barandes–Hasan–Kagan CHSH bound. Native readiness and physical probability selection keep their higher priority. Physical measurement sourcing remains **NOT PASSED**.

## 1. Question and decision rule

**Question.** Under one update \(U\), one pair preparation \(P\), one separation schedule and one deadline, compare

- (1) *retained shared history:* the wings carry a shared preparation variable and retained records, and each wing is screened from the other's later setting;
- (2) *operative dependence:* the preparation creates a dependency of one wing's response on the other wing's setting, and that dependency is carried through separation.

Record the first unsupported physical link in each comparison.

**Decision rule, fixed before execution.** Each question of §4 is decided by its own criterion and reported on its own line. No question's verdict is inferred from another's. A verdict is printed only after controls K1–K6 (§6) are recorded and green; over a failed control the affected verdicts are void. A reused result (§2) is cited only after each of its hypotheses carries a recorded check. The first question in the order of §4 that fails, for a reason that is a missing physical source rather than a mathematical refutation, is the first unsupported link; downstream questions in that comparison are not evaluated. Mathematical questions that need no physical source (the ceiling of comparison (1), the stochastic hypothesis checks of §5 on a supplied law) are evaluated conditionally on the supplied inputs and labelled so. No numerical outcome is expected or preregistered.

## 2. Reused results and the hypotheses checked

The corpus was searched (§A.19) in `papers/`, `book/` and `verification/` for preparation-indexed edges, long edges, edge persistence and removal, the Barandes–Hasan–Kagan conditions and the screened control. No corpus update constructs a preparation-indexed long edge ([MECH-2 L209][mech2-209]; [prepared-pair source L25, L81][pps]; [INTERVENE-1 consequences L460–L470][nr]). No result on persistence or native removal of a prepared dependency was found. The following results are reused at their stated scope; none is re-proved.

| Reused result | Source | Hypotheses checked in this unit |
| --- | --- | --- |
| R1. Coupling-graph causal cone, including the finite-reading-set form and the state-class graph \(G_\varphi^K\) | [Main L370][main370] | Site factorization of the carrier; each \(F_i\) reads a finite set; the graph used is \(G_\varphi\) over all states, not \(G_\varphi^{\rm ref}\) |
| R2. Bell ceiling for a screened local completion, \(\lvert S\rvert\le2\) | [Main L374–L399][main374]; exhaustive check 11 of `papers/oi_lattice_code/foundations/equivalence_recovery_probes.py` | (i) determinism; (ii) one-step setting operations on disjoint wing regions, each reading and writing only its own region; (iii) readout distance exceeding the response window; (iv) one common pre-setting law; a \(\pm1\) outcome recorded in every run |
| R3. Bell–lattice Corollary, part (2) for infinite site sets with finite setting and readout regions | [Main L424–L428][main424] | Every \(F_i\) reads nearest neighbours only; finite regions; (iv) for the response table |
| R4. Response-completeness requirement | [Main L439][main439] | The variable tested for setting independence is response-complete |
| R5. Screened preloaded-reference control (\(S=2\) attained) and the ideal quantum comparator (\(S=2\sqrt2\)); eligibility, invalid-detection map and missing-setting rule | [#1729 composite result L21–L52][comp] | Common pre-setting cut; local records only; fixed local scoring; eligibility fixed before settings |
| R6. Spanning no-signalling (Proposition B) and its exact countermodels | [MECH-2 L543–L590][mech2b] (author record; its three-line proof is rechecked by the plan reviewer) | Determinism; setting independence; finite response-relevant variable |
| R7. One-step ancilla dilation: every stochastic \(T\) has a unitary lift on \(\mathbb C^n\otimes\mathbb C^n\); doubly stochastic does not imply unistochastic | [Main L212–L218][main212] | Finite configuration space; used only to show that a lift of a separate table always exists |
| R8. Barandes correspondence input: a rooted conditional family \(\Gamma_t(a,j)\) suffices; standalone laws are run data; the lift is not unique | [Boundary audit L8–L23, L88–L105, L179–L183][ba] | Finite configurations; first-order conditional family; no claim of a unique Hamiltonian, phase or dilation |
| R9. Barandes–Hasan–Kagan (BHK), arXiv:2512.18105v1, §§3–4 | Source (read for this plan); [composition source map L44][csm44]; [BELL-PHYS CK3 L163–L171][ck3] | H1–H5 below |
| R10. Table-level marginal independence does not fix locality of a lift (the \(\mathrm{diag}(1,1,1,-1)\) example); PR law is no-signalling with \(S=4\) | [composition source map L114–L131][csm114] | Used as countercontrols only |
| R11. Tsirelson operator bound \(C^2=4I-[A_0,A_1][B_0,B_1]\), \(\lVert C\rVert\le2\sqrt2\), for a common state with commuting local \(\pm1\) observables | [composition source map L162–L166][csm162]; [#1729 composite result L52][comp] | Common state; local observables commuting across the split |
| R12. Rule Q, its inverse and range condition; the W2 packet (K0: localized defect, speed \(1/3\), background phase restored) and its mirror image | [UNIV-2 PREREG L30–L48][u2p]; [UNIV-2 RESULT L62–L93][u2r] | Q is run in Q itself on representatives; designed inputs only |
| R13. The W2 joint precursor is unsourced at physical production | [Native preparation result L1–L24][np1] | Reused as the known upstream stop; this plan proceeds conditionally past it |
| R14. Metric and curvature obligations: \(\ell^1\) hop metric of the cubic reference; sparse-edge contamination diagnostic \(L_Nm_N/N\to0\) | [SM L150–L156][sm150] | Bounded added degree; the diagnostic is sufficient for typical neighbourhoods only |

**BHK hypotheses, as stated in the source (v1).** H1: finite configuration sets, with Cartesian-product composites (§3.1, §3.1.1). H2: a conditioning time \(t_0\) at which the composite is uncorrelated with every other system, and a joint conditional law \(p(q_t,r_t\mid q_0,r_0)\) (§3.1.1, Eq. 14). H3: causal independence, \(p(q_t\mid q_0,r_0)=p(q_t\mid q_0)\) and symmetrically, outside the light cone (Eqs. 22–24, 26–27). H4: unistochastic evolution of the pair up to the readout, with one preparation unitary \(\mathcal C_\Psi\) acting on a fixed initial configuration and configuration-basis readout (Eq. 28). H5: the joint setting operation factorizes, \((\mathcal A\mathcal B)_{xy}=\mathcal A_x\otimes\mathcal B_y\) (Eq. 30). The source asserts H5 as a consequence of causal locality; this plan treats it as a separate hypothesis, because H3 at the table level does not fix the locality of a lift (R10). The published journal version (PRA 114, 022208) was not inspected; the reviewer checks H1–H5 against it if it is available.

## 3. Construction

- **Update \(U\).** Rule Q of R12, fixed for preparation, separation, settings, controls and every comparison. Q is reversible with an explicit inverse and has the second-order form of ledger item (xiii); each \(F_i\) reads the six nearest neighbours of \(i\) at every state. The selection reasons are that Q is pinned on `main`, carries a calibrated carrier and is the update of the accepted native-preparation unit. The corpus's state-dependent updates ([SM L112][sm112]; MECH-2's range-2 \(G_{\rm SM}\)) have dependency range at most two and no calibrated carrier. Question Q-1 of §9 asks whether the owner wants a state-dependent candidate introduced instead.
- **Pair preparation \(P\).** One W2 packet and its mirror image on one line, launched in opposite directions from a common region of fixed width at the preparation cut \(t_p\). The two slices of the launch region, the W2 background phase on the line and the preparation records form the pre-setting variable \(\lambda\). The input is designed (R13); every physical-production statement remains unsourced.
- **Shared variable for comparison (1).** One preloaded bit \(\sigma\) written into both packets at \(t_p\) by the designed input, as in R5, retained by both wings and by the preparation record.
- **Separation schedule.** The two packets move apart along the line at the calibrated packet speed. Q0 (§4) confirms the mirror packet and the absence of interaction between the two packets after launch.
- **Settings and deadline.** Two admissible local setting operations per wing, each a supplied one-step intervention reading and writing only its own wing region at the setting tick \(t_s\), with the fixed local scoring of R5 on the raw readout region at \(t_s+k\). The window \(k\) is fixed by the local readout definition before any joint record exists. \(t_s\) is the first tick of the schedule at which, for that \(k\), \(d_{G_\varphi}(A\cup\text{setting region}_A,\,R_B)>k\) and symmetrically, over every region read or written in the window. The same \(t_s\) and \(k\) serve both comparisons.
- **Records.** Every attempt keeps its identifier, eligibility (fixed before settings), preparation status and mismatch, requested and delivered settings and their ticks, the raw local records and observation ticks, losses, invalid and multiple detections, and admitted side records. Failed deliveries stay in the cohort and are scored by R5's fixed local map, with their raw fields kept for no-signalling.

## 4. Separate questions, each with its own criterion

Order for the first-unsupported-link rule: Q0, then F, P, N, D, then NS, B, QB, G. E is reported in every case and is not a gate.

| Question | Criterion | Evidence layer |
| --- | --- | --- |
| Q0. Well-posedness | The mirror packet is a localized defect with the calibrated speed and restored background; the two packets do not interact after launch; \(t_s\) and \(k\) exist under §3's rule; the setting operations satisfy R2 (ii) on their definitions. Failure of any clause makes the unit INCONCLUSIVE at Q0. | Exact computation in Q on representatives (small, retained with the result) and paper check |
| E. Three separations | At \(t_s\), report separately: (a) the distance in each candidate emergent metric, namely the reference graph \(G_\varphi^{\rm ref}\), the long-wavelength wave cone of [Main L428][main424] and the calibrated packet cone, each labelled as a candidate since the physical cone is not derived; (b) the microscopic dependency graph \(G_\varphi^K\) of the prepared class \(K=\operatorname{supp}\mu\) (R1); (c) operational no-signalling in full local records (NS below). No one of the three is inferred from another. | Paper; exact where computed |
| F. Formation | Comparison (2) is formed when some \(s\in K\) has an edge of \(G_\varphi^K\) between the two wing regions, or between a wing region and a region in the other wing's response cone, that is absent from \(G_\varphi^{\rm ref}\), and that edge is produced by \(P\) (absent under the matched no-preparation control). For Q, R1 with the fixed nearest-neighbour reading set decides this from the rule text. | Paper, from R1 and R12 |
| P. Persistence | The formed edge is present at every tick from \(t_p\) to \(t_s+k\) along the schedule, with its endpoints in the wing regions as they separate. | Exact on the prepared class |
| N. Native removal | Only if some operation of the same update, applied locally, removes the edge. Then compare dependence after removal with a matched sham at the same separation, and account for the information that the reversible update moves out of the wings (where it goes and whether a later local read recovers it). If \(U\) supplies no such operation, record that and leave N unevaluated. | Paper; exact on the matched pair |
| D. Remote response at fixed response-relevant state | Some \(\lambda\in\operatorname{supp}\mu\) and local \(y\) give different raw \(B\) records at \(t_s+k\) under \(x=0\) and \(x=1\), and symmetrically for \(A\). Name the causal chain through \(G_\varphi^K\). Under screening and no formed edge, R2's proof gives equality at every \(\lambda\). | Exact, pointwise |
| NS. Operational no-signalling | The complete local record law of each wing, over the full eligible cohort and before any success selection, is the same for both remote settings, at the one cut \(t_s+k\). Recorded separately from D. | Exact on the supplied law |
| B. Bell violation | \(S>2\) on the eligible cohort with failed deliveries scored by the fixed map and missing-setting records handled by R5's rule; otherwise no complete score. | Exact on the supplied law |
| QB. Quantum correlation bound | \(\lvert S\rvert\le2\sqrt2\) is credited only through R11 on a representation verified in §5 (H4 and H5 both verified), or through an existing verified bridge. A CHSH value alone does not decide quantum-set membership; BELL-QSET stays open. | Conditional on §5 |
| G. Geometry compatibility | For each formed edge: the count \(L\), the added degree, R14's contamination bound, and any change to the packet's speed, shape or background phase relative to the K0 reference; endpoint curvature and the continuum step are reported as open. With no formed edge, the reference geometry and its pre-existing \(\ell^1\) debt are unchanged. | Paper; exact for propagation |

Comparison (1) uses Q0, E, D, NS, B and QB; F, P and N do not apply. Its ceiling follows from R2 and R3 once their hypotheses are checked, and K1 measures it. Comparison (2) runs the whole order and stops at its first unsupported link.

## 5. Stochastic comparison

1. **Rooted observer-level law.** Fix the observer cut: each wing's setting record and scored raw readout region; everything else is hidden, including the line background, the preparation records and the setting loaders. Derive \(\Gamma(r_A,r_B\mid a_0,b_0,x,y)\) from Q and the supplied \(\mu\), conditioned on the admitted initial wing configurations \((a_0,b_0)\). This is R8's input object. The law \(\mu\) is supplied by design; its physical selection is not addressed.
2. **Division cuts.** A cut \(t_d\) is physically justified only if the rooted family factorizes there as in BHK Eqs. 11 and 21, checked on the derived family, and, for \(t_0\), if the pair is uncorrelated with every other system (H2). Shared variables such as the line background phase and the retained preparation record either enter the conditioning (as the preparer's memory \(c_1(\Psi)\)) or falsify H2 at that cut. Record each candidate cut and its verdict.
3. **Conditional marginal equations.** For every admitted \((a_0,b_0)\), test H3: \(p(r_A\mid a_0,b_0,x,y)\) is independent of \(y\) and of \(b_0\), and symmetrically. Report this separately from NS, which averages over the initial configurations.
4. **Compatible unistochastic representation.** Ask whether one preparation unitary \(\mathcal C_\Psi\), setting-independent, and local factors \(U_x\otimes V_y\), with any dilation ancilla assigned to one wing, reproduce the whole joint family through BHK Eq. 28 for all four setting pairs and all admitted initial configurations. Verdicts: VERIFIED by an explicit representation checked exactly; EXCLUDED by an exact obstruction (for example \(S>2\sqrt2\) at some admitted configuration, or failure of H3); otherwise OPEN. A lift of each separate table exists by R7 and leaves this family-level question open.
5. **Reuse of the correspondence and the bound.** R8 and R11 (equivalently BHK Eqs. 31–36) are cited only on the hypotheses verified in steps 2–4. Each of H1–H5 is reported as verified, failed or open.
6. **Further obligations.** An actual CHSH violation (B) and the size of the quantum correlation set remain separate; neither follows from steps 1–5.

## 6. Controls and countercontrols

Each control has a stated failure condition; a failure voids the verdicts it protects.

| Control | Construction | Required result | Fails when |
| --- | --- | --- | --- |
| K1. Screened CHSH control | R5's preloaded-reference model with this plan's records and scoring | \(S=2\) attained, NS holds, D gives equality | Any \(\lvert S\rvert>2\), or a D or NS difference, which shows a defect in the screening or the scoring |
| K2. PR countercontrol | The no-signalling PR law of R10 | NS passes; step 5.4 gives EXCLUDED | Step 5.4 accepts it, which shows a defective representation check |
| K3. Lift countercontrol | \(I\) and \(\mathrm{diag}(1,1,1,-1)\) on two qubits (R10) | Step 5.4 accepts the identity table through the product lift; a non-factorized lift alone neither establishes nor excludes a representation | The check decides from one exhibited lift |
| K4. Pointwise-dependence countercontrol | R6's model \(a=h\oplus xy\), \(b=h\), with \(h\) uniform | Step 5.3 fails at each fixed \(h\); NS passes after averaging; D detects dependence | The test merges the per-configuration and averaged checks |
| K5. Matched-law countercontrol | A pre-setting law correlated with the settings, at fixed balanced setting frequencies | The matched-law check (I2 below) detects the mismatch | Balanced setting frequencies are accepted as measurement independence |
| K6. Preparation sham | The same schedule with \(P\) replaced by the no-preparation background, and, if N is evaluated, the removal replaced by a matched no-op | No formed edge under the sham; under the removal sham the dependence is unchanged | An edge or dependence attributed to \(P\) or to removal appears in its sham |

## 7. Invariant→checkpoint table (§A.41)

| Invariant asserted of the execution | Checkpoint that measures it |
| --- | --- |
| I1. One update for every arm, setting and control | C1: the rule text and inverse are those of R12 at the pinned blob in every computation; any other rule voids the run |
| I2. Matched pre-setting law across the four setting pairs at fixed eligibility | C2: the law of the response-complete \(\lambda\), including background phase, preparation records and loader state, is computed for each setting pair and compared exactly; K5 |
| I3. Settings are local one-step interventions | C3: each setting operation's read and write sets lie in its wing region, checked on its definition |
| I4. Screening at the chosen \(t_s\) and \(k\) | C4: the distance condition of §3 is computed on \(G_\varphi\) over all states, for every region read or written in the window |
| I5. All attempts, failures and local records retained | C5: the ledger count equals the eligible cohort count for each setting pair; invalid and missing-setting records are present with raw fields |
| I6. Eligibility upstream of settings and outcomes | C6: the eligibility function reads only pre-\(t_s\) fields |
| I7. No fitted table, gate or law | C7: \(U\), \(P\), \(\mu\), \(t_s\), \(k\) and the scoring are recorded in a commit preceding every joint-record computation |
| I8. Reuse only on checked hypotheses | C8: each R-row's hypothesis checks are recorded before its conclusion is cited |
| I9. Verdicts over green controls | C9: K1–K6 outcomes are recorded before any question verdict |
| I10. Pointwise dependence, per-configuration marginals and averaged no-signalling kept apart | C10: D, step 5.3 and NS are separate result fields; K4 |
| I11. Retained information accounted at removal (if N is evaluated) | C11: the location of the moved information and the result of a later local read are recorded beside the removal verdict |
| I12. Exact claims rest on exact arithmetic | C12: equalities, zeros and ranks are computed in integers mod \(2^{16}\) or rationals; no floating-point certificate |

## 8. Outcome classes

Per question: PASS, FAIL (a mathematical refutation within the construction), UNSOURCED (a missing physical source), NOT EVALUATED (downstream of the first unsupported link) or INCONCLUSIVE (a failed control or an unmet well-posedness clause). Per comparison:

- **STOP-AT-\(\langle\)link\(\rangle\)** — the first unsupported physical link, conditional on the designed preparation of R13;
- **SCREENED** — the ceiling \(\lvert S\rvert\le2\) of R2 and R3 applies, with its hypotheses checked;
- **DEPENDENCE-SIGNALLING** — D passes and NS fails at the cut: the construction signals and is not a measurement-independent Bell route at this cut;
- **DEPENDENCE-NO-SIGNALLING** — D and NS both pass; B, QB and G are then reported separately;
- **INCONCLUSIVE** — a control fails or Q0 fails.

Stochastic comparison: BHK hypotheses H1–H5 each VERIFIED, FAILED or OPEN, with step 5.4 VERIFIED, EXCLUDED or OPEN. A negative outcome is stated for Q, this pair, this schedule and this deadline. It is not a no-go for state-dependent dynamics in general, nor for an observer-level extension.

## 9. Scope, remaining source obligations and open questions

**Out of scope.** Tsirelson selection (the accepted BELL-PHYS result stands); BELL-QSET; the continuum curvature step; between-cones wings (spacelike for a candidate emergent cone but inside the graph cone, covered by [Main L428][main424]); any new premise, adoption or manuscript change; the frozen H-Bell round 1 record, which stays untouched.

**Source obligations that remain.** Physical production of the pair precursor (R13); a physical setting operation and its loader; persistent local detection and the complete event law; the physical selection of the pre-setting law; O-K2 joint-test validity and composition (#868); QX-6's activation and source gates (#1210).

**Questions for the owner and the reviewer.**

- **Q-1.** For Q, F is decided from the rule text by R1: if the reading set of every \(F_i\) is the nearest-neighbour set at every state, no prepared-class edge outside \(G_\varphi^{\rm ref}\) exists and comparison (2) stops at F. The corpus's state-dependent updates have range at most two. Should the plan instead introduce one state-dependent candidate update as a named hypothesis under §A.29 "Introduce, then challenge"? That changes the update used and needs a separate owner decision, including whether §A.50 items 2 or 6 apply.
- **Q-2.** BHK asserts H5 as a consequence of causal locality; R10 shows that H3 at the table level does not fix it. This plan tests H5 directly. Does the reviewer accept this reading of BHK Eq. 30?
- **Q-3.** The line background phase is common to both wings before any preparation. Step 5.2 either conditions on it or records H2 as failed at that cut. Should the background phase count as part of the preparer's memory \(c_1(\Psi)\)?
- **Q-4.** The scope names "the established measurement-independent screened CHSH control". This plan takes it to be R2 with R5's attaining model. Is that the intended control?

## 10. Review and execution

One independent non-author reviewer, uninvolved in this plan and preferably in 07-BELL, reviews this exact file once. The review checks H1–H5 against BHK §§3–4, R8 against the boundary audit, R6's proof, the reading-set claim for Q, each control's ability to fail, and Q-1 to Q-4. Narrow corrections are re-checked by the same reviewer for the change only. Acceptance is recorded in this directory's review record with the file's SHA-256. Execution requires a separate owner approval of the accepted file; O-K2, QX-6 (#1210) and independent plan acceptance govern it. An approved execution is a paper derivation with small exact checks retained beside the result note; no new gate, tool or simulation campaign is added.

[scope]: https://github.com/amaybaum/incompleteness/issues/1060#issuecomment-7356670434
[approval]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7356622175
[main212]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L212-L218
[main370]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L370
[main374]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L374-L399
[main424]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L424-L428
[main439]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/Main.md#L439
[sm112]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L112
[sm150]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/papers/SM.md#L150-L156
[ba]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/track-b/boundary-audit/result.md#L8-L23
[csm44]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/composition-source-map.md#L44
[csm114]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/composition-source-map.md#L114-L131
[csm162]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/composition-source-map.md#L162-L166
[ck3]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/bell/bell-phys-1060-20261130/CK3.md#L163-L171
[comp]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/two-path-interference-914-20261202/4-COMPOSITE-RESULT.md#L21-L52
[mech2-209]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/mechanism-2-20261108/DESIGN.md#L209
[mech2b]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/mechanism-2-20261108/DESIGN.md#L543-L590
[nr]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/intervene-substate-results-20261113/NEW-RESULTS.md#L460-L470
[pps]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/oi-qm-ext-1/prepared-pair-source.md#L25
[u2p]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/univ-2-20261120/PREREG.md#L30-L48
[u2r]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/univ-2-20261120/RESULT.md#L62-L93
[np1]: https://github.com/amaybaum/incompleteness/blob/0907679d79ab0dea95e8c17fb87e4632b206ce94/verification/programmes/oi-qm/reconstruction/native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md#L1-L24
