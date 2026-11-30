# #1556 OI-STRING T_max unit: evidence review (rev2.1)

## 0. Status, pin, scope

- **Stage.** Evidence review for the plan in PLAN.md, revised (rev1) after the independent plan review of rev0 at `2e47c161` (verdict REVISE), and again (rev2) after the delta check of rev1 at `63008b6d` (verdict REVISE). The rev2 RESPONSE.md maps that check's items to their edits; rev2 changes this file only in the X10 row. Rev2.1 applies the three non-blocking nits of the plan's acceptance, all in PLAN.md; this file changes only in its revision label and this line. No argument and no computation has been made. Both files go to independent non-author plan review before any argument.
- **Authorization.** Planning only. Recorded at #1556 comment 7275954043, posted by `amaybaum` at 2026-11-30T10:41:55Z, which quotes the owner's decision of 2026-11-30 verbatim:

  > Approved: bounded planning for OI-AOP-1 (#1641) and OI-STRING (#1556). Execution requires separate approval.
  >
  > For OI-AOP-1, build on AOP-COUNT-1 and investigate what physically justified condition distinguishes quantum non-additivity from classical incomplete access. Keep the E3-VOL interpretation open.
  >
  > For OI-STRING, independently assess the existing confinement obstruction and investigate its finite-time extension T_max(r,q). Distinguish native excitations from emergent effective strings.
  >
  > Use separate branches, obtain independent plan acceptance and respect the applicable concurrency limits. Do not introduce new physical premises or modify manuscripts.

  The same comment fixes the scope ("Planning only: an evidence review and plan, its independent plan review and revisions, on its own research branch. No argument, computation, manuscript change or premise adoption; execution needs a separate owner approval.") and records "Writer: Claude". Quoting it here, with author and time, is what §A.42 item 7 requires of a record that relies on an owner decision.
- **Guiding draft PR.** #1666, on `research/oi-string-tmax-1556-20261130`.
- **Pin.** `main` at `73341899b6b1d65c7ca9b60b763b18e5c9c93102`. Line numbers are at the pin and were read with `git show` from a shallow clone. Where the landed record cites lines at its own pin `e2e2a623`, those lines were re-read at this pin (§6, O8).
- **Home.** `verification/audits/foundations/oi-string-tmax-1556-20261130/` on `research/oi-string-tmax-1556-20261130`, a branch separate from the OI-AOP-1 (#1641) unit.
- **Exclusions.** No computation, no Lean, no manuscript, ledger or premise change, and no new physical premise.

## 1. Sources read

- AGENTS.md at the pin, in full; in particular §A.29, §A.31, §A.34, §A.41, §A.42, §A.45–§A.47, and the Code Review Rules "Bridge and no-go scope".
- The landed record `verification/audits/foundations/oi-string-bridge-1556-20261125/`, all five files:

| File | SHA-256 at the pin |
|---|---|
| REPORT.md (r1) | `d7f1a84037711d42467186ce3f7310b20c4859a6c21242d260f57e497aaf8dee` |
| REPORT-r2.md | `845fd3ebf38f96e332cadf0bb53076f2d4fc5649c5d58ed26e057486f1184e75` |
| REPORT-r3.md | `7b9d684ac0d2ce4cedcbfe5d6e5d599debe696bbfd6952eb5373355ca8a6cb82` |
| CHANGES-r2.md | `2fe0c92abdf79b9f5b7674a6ad5591a910f6eeee4a70271dfde5f7d7407bc9d8` |
| CHANGES-r3.md | `974b57198b80ff7ece8299ecc81c76d73f559d395fce9a0847d7a05f6bbf3a4f` |

- PR #1563 (merged 2026-11-26T07:56:13Z, merge `83e08bd9a1b3bd343e805316668cdb2b7e3cb0c0`, head `9ffd64d498e2353f229e77a0eddba7f3877e60e0`) and its comments 7164519596, 7166923987 (review of r1), 7169921558 (delta review of r2), 7169922464 (delta review of r3) and 7186144944 (landing record). The PR has no inline review comments.
- Issue #1556: body and comments 7163940263, 7164224289, 7166997452 and 7188019554.
- `papers/Main.md`: line 298 (the displayed update), lines 300–326 (Lemmas 1–2 and their scope), line 370 (coupling-graph causal cone), lines 422–424 and 738 (ledger items (vii) and (xiii)), line 62 (status of the early commitments).
- `papers/SM.md`: lines 44, 92, 106, 224, 232, 240, 294, 799–815 (§6.5 "The confinement question"), 809 and 1227.
- `papers/GR.md`: §3.2, lines 108–138 (the boundary-only lemma (a), H-BD and the deep-sector corollary); Appendix B, lines 871–905 ((D1)–(D5), Lemmas B.1–B.3).
- `verification/programmes/gravity/h-bd-derive-1245-20261130/`: REPORT.md (Lemma R-tri, Bound B-up, Bound R-low and the support table), PLAN.md (controls K7 and K8) and PRESERVATION.md.
- Kernel identifiers confirmed present at the pin: `iterate_dependsOnlyOn_ball` (`verification/lean-mathlib/OIBridge/RegionTower.lean`, line 283) and `ruleDynamics` (`verification/lean-mathlib/OIBridge/SecondOrderDrive.lean`, line 339).
- Corpus search (§A.19) at the pin for `T_max`, `tube exit`, `confined excitation` and `flux tube` in `papers/`, `book/` and `verification/`: apart from the landed record, the only hits are unrelated loop variables in lattice code and an unrelated control file. No other treatment of tube confinement of native excitations exists in the corpus.

## 2. The confinement obstruction as landed (REPORT-r3, verbatim)

| # | Item | Verbatim (REPORT-r3) | Location |
|---|---|---|---|
| E1 | The rule | "x(t+1) = alpha · Σ_{j=1..d} ( x(t)_{·+e_j} + x(t)_{·−e_j} ) − x(t−1)  (mod q) on the infinite lattice Z^d" | §5.1 |
| E2 | Scope of the rule | "it holds for every alpha that is a unit modulo every prime factor of q (for example alpha = 1 for every q)"; "The rule is **not** identified here with OI's general dynamics: SM line 106 concerns general, state-dependent f(neighbours), and nonlinear, rounded or state-dependent rules are not covered." | §5.1 |
| E3 | Notation | "h_f(u) = max{⟨a,u⟩ : a ∈ supp f}"; "c(u) = max_j \|u_j\|"; "D = supp x(0) ∪ supp x(1) and width_u(D) = h_D(u) + h_D(−u)" | §5.1 |
| E4 | Proposition (a) | "*Light cone.* h_{x(t)}(u) ≤ h_D(u) + t·c(u) for all t ≥ 0." | §5.2 |
| E5 | Proposition (b) | "*Eventual growth with an explicit transient.* For every t > T*_u := width_u(D)/c(u) + 3/2, h_{x(t)}(u) ≥ t·c(u) − h_D(u) − 2h_D(−u) − 3c(u)." | §5.2 |
| E6 | Proposition (c) | "*Prime q.* If q is prime, then for every t > T*_u, h_{x(t)}(u) = t·c(u) − κ_u for a constant κ_u" | §5.2 |
| E7 | Hypotheses | "Let d ≥ 2, q ≥ 2, and alpha a unit modulo every prime factor of q. For every nonzero finitely supported pair (x(0), x(1)) and every u ≠ 0" | §5.2 |
| E8 | Corollary 1 | "No nonzero finitely supported solution stays in a bounded region for all time." | §5.2 |
| E9 | Corollary 2 | "If D ⊆ Tube_r := {a : \|a_1\| ≤ r}, then supp x(t) is not contained in Tube_r for every integer t ≥ 4r + 4. … The bound does not depend on q, alpha, d or the extent of D along the other coordinates." | §5.2 |
| E10 | Corollary 3 | "Let d ≥ 3, with data periodic in the last coordinate z with period L_z, finitely supported in the transverse coordinates, and gcd(L_z, q) = 1. Then (a) and (b) hold for every transverse direction … Data periodic in z with p dividing L_z for some prime p \| q, and z-invariant data that are not periodic, are not covered." | §5.2 |
| E11 | Proof route (paraphrase) | Step 1 CRT and p-adic reduction to prime q; Step 3 irreducibility of X² − PX + 1 over the fraction field of the Laurent ring; Step 4 closed form with the norm N = x(0)² − P x(0) x(1) + x(1)² ≠ 0; Step 5 valuation growth (roots of valuation ±c); Step 6 transient bound from v(N); Step 7 Corollary 3 by separability of z^{L_z} − 1 | §5.3 |
| E12 | Shrinking transient | "Run a point source, with initial data x(0) = 0 and x(1) = δ_0, to time T0 and use (x(T0+1), x(T0)) as data: the solution retraces the point source, the support shrinks for about T0 steps, passes through a zero slice, and then regrows." "T_max(r) in section 7 is at least of order r." | §5.4 |
| E13 | d = 1 excluded (paraphrase with quoted fragments) | For alpha² ≡ 1 (mod p), "λ = alpha·x is a root in K"; the datum x(0) = δ_0, x(1) = δ_1 at alpha = 1 gives "the right-moving d'Alembert component x_i(t) = δ_{i,t}, whose support translates forever without growing". "The proposition is stated only for d ≥ 2." | §5.5 |
| E14 | Not proved (paraphrase with quoted fragments) | Sharpness of "3/2, 3 and 4r + 4"; exact growth for composite q; a uniform-in-u hull statement; "the tube case for periodic data with p \| L_z … and for z-invariant non-periodic data"; finite tori beyond wrap-around; "rounded, nonlinear or state-dependent rules" | §5.6 |
| E15 | Finite torus | "the two agree while every coordinate extent of D + t·oct fits in the torus (max a_j − min a_j over D, plus 2t + 1, at most L, for each coordinate j). … Corollary 2 applies on a torus whenever its exit time 4r + 4 falls within that window." | §5.6 |
| E16 | Observer level | "The result excludes confined excitations only for this microscopic linear rule. It does not establish the absence of emergent string-like excitations at the observer level, where a nonlinear readout (for example M = exp(2 pi i Lie[dphi]/q)) and the induced measure enter (SM section 6.5)." | §5.6 |
| E17 | Definition of T_max | "let T_max(r) be the supremum, over nonzero finitely supported data with supp x(0) ∪ supp x(1) ⊆ Tube_r = {\|a_1\| ≤ r}, of the largest t such that supp x(s) ⊆ Tube_r for every 0 ≤ s ≤ t. The initial time is 0. Both initial slices are required to lie in the tube, and "staying" means every slice up to t does." | §7 |
| E18 | Answer to r1's question | "Corollary 2 gives T_max(r) ≤ 4r + 3, uniformly in q, alpha and d, and section 5.4 shows that T_max(r) is at least of order r. … It is not answered for periodic data with p \| L_z, for z-invariant non-periodic data, or for any nonlinear or observer-level rule." | §7 |
| E19 | Classification | "**ELABORATING**, not NEW. Step 4 of the audit method (literature search) was not done." | §5.8 |
| E20 | Bridge rows | S1 "**Excluded for one rule**"; S1′ "**Unsupported; the earliest unsupported OI -> strings step.** … Nothing in section 5 excludes them" | §2 |

**Symbols.** The record uses L for two things: in E15 it is the side of the torus, written L_T in PLAN, and in Steps 3–5 it is the splitting field K(λ). The period in E10 is L_z. PLAN writes T_lo and T_up for lower and upper bounds on T_max, so that no bound is called L.

The question the owner names, T_max(r,q), is r1's (REPORT.md §7: "find the maximal time T_max(r, q) for which a nonzero configuration of the exact OI rule stays within the tube"). r3 answers it with the upper bound 4r + 3 and an informal lower bound "of order r" (E18).

## 3. Support layer and review standing

| Item | Layer | Review | Kernel |
|---|---|---|---|
| E4–E10 (§5.2–§5.3) | Paper proof written for the record | One independent non-author model review checked Steps 1 and 3–7 and Corollaries 2–3 by hand (Corollary 3 through Step 7) at `185a3963` (PR #1563 comment 7169921558, ACCEPT-WITH-NITS). The delta review of r3 (comment 7169922464) checked only the F2 and F3 algebra and the Step 6 sumset | None |
| E12 width values | Paper; the r3 delta review reports one small exact computation (widths 10/16/22 at T0 = 5, 8, 11) | As left | None |
| §5.7 spot checks | Exact finite computations in three scratch scripts, not on `main` (digests listed in REPORT-r3 §5.7) | The r2 delta reviewer ran its own scratch computations, also not on `main` | None |
| Acceptance | Owner decision quoted in the landing record: "Accept r3 at `266bce5b` and authorize preservation under sec. A.46 item 8." (`amaybaum`, decision time 2026-11-26T06:48:37Z as quoted in #1169 comment 7184808247, which was posted at 2026-11-26T06:48:50Z); landing, decision time 2026-11-26T07:55:28Z as quoted in #1169 comment 7185991140, posted at 2026-11-26T07:55:49Z, item 4 | | |

- The record is preserved under §A.46 item 8. Preservation establishes no claim (§A.46 item 1); the review is evidence of review, not independent mathematical verification (§A.46 item 8).
- REPORT-r3 on `main` states the review standing ("checked by one independent review … not kernel-verified") but not the acceptance; the acceptance is recorded only in the off-`main` comments above.
- The record states its own remediation: "kernel verification of section 5 remains open" (REPORT-r3 §0).

## 4. The native rule in the corpus

| Anchor | Content at the pin | Relation to E1 |
|---|---|---|
| Main:298 | "the reversible nearest-neighbour update u′_x = Σ_{z∼x} u_z + v_x, v′_x = u_x" on F_2 | The instance d = 3, q = 2, alpha = 1 of E1: u(t+1) = Σ u(t)_z + u(t−1), and +u(t−1) = −u(t−1) mod 2. Inside the record's class |
| Main:738, ledger (xiii) | "the second-order form of the update, a posit of the selected lattice model, not derived and not an axiom of OI: each site of (viii) carries a previous and a current value in a finite abelian group, and one step is x(t+1) = F(x(t)) − x(t−1) … the update displayed in §3.2 being its instance with q = 2 and F the nearest-neighbour sum" (kernel: `ruleDynamics`) | E1 is the subclass with F linear, centre-free, cubic-isotropic and with a unit coefficient, over a cyclic group Z/q |
| Main:738, ledger (vii) | "linearity of the substratum update (A5), a further restriction beyond the affine condition" | E1 is linear |
| SM:224 | "a second-order reversible nearest-neighbor rule with unit minus-past coefficient that is center-free, cubic-isotropic, and linear has the form x_i(t+1)=α Σ_{j∼i} x_j(t) − x_i(t−1) for one coefficient α. These conditions fix the form, not the observer-level normalization of α." | The form of E1 |
| SM:232 | The normalization α = 1/d "most naturally belongs to an OBSERVER-LEVEL operator L_obs obtained after the trace-out, not to the substratum update"; "the map φ→L_obs→Δ_g is not proved anywhere in this framework" | The record does not use α = 1/d (E2) |
| SM:92 | "The substratum normalisation α = 1/d exists in Z/qZ only when 3 ∤ q" | In tension with SM:232; noted by the record (REPORT-r3 §8), not audited, and not needed here |
| SM:106 | "x_i(t+1) = f(neighbors of i at time t) − x_i(t−1) mod q … regardless of whether the coupling is state-dependent" | General f; outside the record's class |
| SM:240 | "Linearity (A5) is a further restriction imposed on the selected lattice model, not a consequence of center independence" | Physical selection of E1 is a posit, not a result |
| SM:294 | "The exact linear rule over Z/qZ … conserves further quadratic invariants" | Context only. The conservation in t of the norm N of E11 is two lines of Laurent-ring algebra and is not attributed to SM:294 |
| SM:1227 | "T(a, b) = (b, a) … the identity uses only the second-order form (a, b) ↦ (R(a) − b, a) of the update, so it holds for every such R" | Time reversal used by control K2 |
| Main:62 | "The two axioms and the Definition leave the cardinality of the total configuration space open." | Both settings are in scope: the infinite lattice and the finite torus (finite representative) |

Native rules outside the record's class, which this unit does not open: F linear with a centre term, anisotropic or with non-unit coefficients; non-cyclic finite abelian groups; affine, nonlinear, rounded or state-dependent F (SM:106, SM:240, SM §4.2).

## 5. Cone and locality results

| Result | Statement at the pin | Layer | Use in this unit |
|---|---|---|---|
| Main §3.3 (Main:370) coupling-graph causal cone | "(φ^k(s))_i depends only on initial components in the graph ball B_{G_φ}(i,k)", and, for the infinite lattice, "On a site set V of any cardinality the same induction holds when each output component is given as a function of the components in a finite reading set N_i" | Paper; kernel for the single-alphabet pointwise step (`iterate_dependsOnlyOn_ball`) | Independent route to E4 (a) on the coupling graph of the phase-space map. The cone is a dependence statement; the step from it to a support bound is linearity (the update maps zero data to zero, so values outside the cone of D are those of the zero solution) |
| GR §3.2 lemma (a) (GR:112–118) | T_ij(t) = T^{(B_n)}_ij(t) exactly, with B_n the visible sector's causal cone | Paper | The cone transfer to the visible-region description (PLAN Part C) |
| GR App. B, Lemmas B.1–B.3 (GR:871–905) | The cone statement for a site set of any cardinality under (D1)–(D5) | Paper | The infinite-lattice setting of the cone; Part C |
| h-bd-derive Lemma R-tri | "P_m has leading term A^m with coefficient 1, and its other terms have degree ≤ m − 2. … Only A^m reaches distance m. The number of walks of length m from i + me_3 to i is 1" | Paper, one non-author model review with all mathematics confirmed by hand (preserved under §A.46 item 8) | A leading-term (extreme-coefficient) principle of the same kind as the planned front route. Analogue only, not a premise: R-tri is a rank lower bound for q = 2 at the GR ball cut and bounds no tube time |
| h-bd-derive Bound B-up | "\|B_k\| ≤ (4π/3)(b³ − a³) ≤ 4π(k + √3)(R + k + 1)²" | Same | Not needed for T_max. It counts cone shells around a ball and bears only on how large a torus must be for a window (E15). Not a premise |
| h-bd-derive controls K7, K8 | P_5 = A⁵ + A (mod 2) for the Main:298 update on Z; a lower unit triangular block | Paper (hand) | Reused as control K7: the leading-coefficient structure |

## 6. Observations from this review (to be checked by the unit; none is yet a finding)

- **O1. The class "z-invariant data that are not periodic" (E10, E14, E18) is empty as worded.** z-invariant data are periodic with L_z = 1, and gcd(1, q) = 1, so Corollary 3 covers them. The intended class is probably data that are extended in z but not periodic. The plan states its extended-data classes explicitly (PLAN, definitions D5).
- **O2. The lower bound on T_max is informal.** "At least of order r" (E12, E18) names no constant. Written out with the time-reversal involution and the zero-slice convention, the §5.4 construction gives the explicit stay time 2r + 2 (control K2). This value is known before the argument; PLAN treats it as known, not as a result of the unit.
- **O3. Tube_r is a slab.** Tube_r = {|a_1| ≤ r} has codimension 1. A string-like tube around a line in d = 3 has codimension 2, for example Cyl_r = {|a_1| ≤ r, |a_2| ≤ r}. Since Cyl_r ⊆ Tube_r, leaving Tube_r implies leaving Cyl_r, so Corollary 2 bounds the cylinder time from above as well. A lower bound for the slab is not a lower bound for the cylinder; it has to be shown separately.
- **O4. Two senses of "confinement".** The record's sense is support of a native solution inside a tube. SM §6.5 ("The confinement question", SM:799) uses the gauge sense of the induced SU(3). S1′ route (a), confining flux tubes, is the gauge sense. The record's result does not bear on it, and this unit does not either.
- **O5. The planning record of #1556 is stale.** The body still gives the "Status source" as "Report r3 at `266bce5b` … not on `main`", "Acceptance and merge: not authorized", and "Next action: present r3 … for the owner's acceptance". r3 was accepted and landed at `83e08bd9`. By §A.45 rule 1 the source governs and the disagreement is a finding. It is reported to the owner for maintenance and not edited here.
- **O6. The 2026-11-30 authorization** is recorded at #1556 comment 7275954043 (§0) and quoted here with author and time.
- **O7. The §5.7 computations and the reviewers' computations are off `main`.** The record says no conclusion rests on them alone; this unit uses none of them as evidence.
- **O8. Line citations re-read.** SM:92, SM:106, SM:224 and SM:232, which the record cites at `e2e2a623`, carry the same content at this pin.
- **O9. A planning-time sketch (not evidence) of a second route exists.** It is a one-coordinate leading-slice recursion of the R-tri kind, worked over Z/q directly. Its expected consequences are disclosed in PLAN ("Outcomes fixed in advance"). They are stronger than the record's in constant and in scope, so PLAN subjects that route to the §A.31 favourable-branch scrutiny.

## 7. What is already known about the owner's questions

| Question | Known from the record (support: paper, one model review, not kernel) | Open |
|---|---|---|
| Is T_max finite? | Yes, for E1 with d ≥ 2, alpha a unit, finitely supported data, and transverse-periodic data with gcd(L_z, q) = 1 (E9, E10) | p \| L_z; data extended and non-periodic transversally (O1); d = 1 (no claim); every rule outside E1 |
| Bounded above and below in r and q? | Above by 4r + 3, uniformly in q, alpha and d ≥ 2 (E18). Below "at least of order r" (E12), with no constant; written out, the §5.4 construction gives 2r + 2 (O2) | Whether either bound depends on q; whether 2r + 2 is attained from above |
| Scaling? | Linear in r, between 2r + 2 (O2) and 4r + 3 | The constant; sharpness (E14 lists the constants as not shown sharp) |
| Native or effective? | Native only, for E1 (E16, E20) | Every effective-level question (S1′) |

## 8. Off-`main` references in this file (§A.42 item 8)

| # | Reference | Claim it is attached to | Classification |
|---|---|---|---|
| X1 | PR #1563 comment 7166923987 (review of r1) | Review history (§3) | Provenance. REPORT-r3 §0 on `main` states it |
| X2 | PR #1563 comment 7169921558 (delta review of r2) | "Steps 1 and 3–7 and Corollaries 2–3 checked by hand by one review" (§3) | Provenance for the standing. REPORT-r3 §0 on `main` states the standing. No verdict of this unit uses the review's mathematics or its computations |
| X3 | PR #1563 comment 7169922464 (delta review of r3) | F2/F3 checks; widths 10/16/22 (§3) | Provenance. Control K2 is re-derived by hand |
| X4 | PR #1563 comment 7186144944; #1169 comments 7184808247 and 7185991140 | Acceptance and preservation (§3) | Provenance. Quoted with author and time; no verdict uses it |
| X5 | #1556 comments 7163940263, 7166997452 and 7188019554 | Scope history of #1556 | Provenance |
| X6 | REPORT-r3 §5.7 scratch-script digests | Spot checks (O7) | Provenance; no claim uses them |
| X7 | Commits `a39ea0e3`, `185a3963`, `266bce5b`, `9ffd64d4`, `83e08bd9`, `e2e2a623` | Record versions and pins | Support on `main`: each is an ancestor of the pin (checked with `git merge-base --is-ancestor`) |
| X8 | #1558 findings (operationally classical interface) | The operational-realization distinction (PLAN) | Context only. The kernel identifiers `obsTheory_nonnegBounded` and `sourcing_rule_independent` are present on `main` |
| X9 | #1556 comment 7275954043 (`amaybaum`, 2026-11-30T10:41:55Z) | This unit's authorization and writer (§0) | Owner decision relied on by this record; quoted in full in §0 with author and time (§A.42 item 7), so the record carries the content it uses |
| X11 | PR #1666 | Guiding draft PR (§0) | Provenance |
| X10 | #1641 (OI-AOP-1) | Branch separation and concurrency (PLAN Status) | Provenance |
