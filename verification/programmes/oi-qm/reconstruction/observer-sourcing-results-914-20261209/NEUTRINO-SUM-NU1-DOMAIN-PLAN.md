# NU-1: is any informative theory interval for the solar–atmospheric sum derivable from existing OI inputs?

**Goal link (§A.47).** Serves #1860 NU-1, the gate for NU-2 and NU-3 of the prospective mixing-angle sum-rule test, which sits on the correctness axis (§A.23). The work decides one of two things. Either the existing corpus supplies a domain for $A_2$, a numerical bound on the higher generators and a positive angle denominator that together certify an informative $T=[L,U]$ with every input's status stated. Or no informative $T$ follows from those inputs, in which case the missing or insufficient inputs and the thresholds they would have to meet are stated. The link does not anticipate which. Failing to establish a narrow allowance does not falsify the relation. It records that the current derivation is not yet predictive enough for a decisive test, and that outcome is preserved like any other (owner guidance for this lane).

**Accountable Issue.** #1860 ("NU-1 — Prospective neutrino mixing-angle sum-rule test"). Prerequisite record: PR #1859 (preservation of the pre-data study, unmerged). Related Issue: #1293 (Condition 2 obligation; U-8 is not this test).

**Observable.** The observable is $r=2\sin^2\theta_{12}+\sin^2\theta_{23}-7/6$, defined in the predecessor RESULT §"What the pinned expansion controls". Its leading behaviour is in Juno §3.4 and §4.3. It is not $\sum m_\nu$.

## 1. Question

Write $V_\ell=\exp(\lambda A_1+\lambda^2A_2+E)$ (Juno §2.3, §3.3). The question has two parts.

1. Does the corpus at `origin/main` (38e84603), with the preserved pre-data study, fix each of the following under the §5 sourcing test?
   - (a) the scale $\|A_2\|$;
   - (b) the difference $b_{12}-b_{13}$;
   - (c) a numerical bound $\eta\ge\|E\|$ at physical $\lambda$;
   - (d) a range $\Lambda$ for $\lambda$.
2. Is the rigorously computed $T$ then informative in the sense fixed in §5, and is the angle denominator positive? Each answer is given separately under two hypotheses:
   - **H₂**: Condition 2 alone, the predecessor's frozen primary hypothesis;
   - **H₁₂**: Condition 1 ∧ Condition 2.

**Why this is the next question.** The predecessor proved a conditional allowance, $t=t_{\rm finite}(B,\Lambda)+25\eta/(3m)$ with $m=1-(\rho+\eta)^2$. It recorded that $\|A_2\|$ and $b_{12}-b_{13}$ are free and that the order symbol gives no bound (its example: $c\lambda^3E_{23}$). That scope is the predecessor RESULT, "A conditional theory allowance".

It did not search the corpus beyond Juno and its own plan, or classify the provenance of candidate inputs, or compute thresholds. NU-1 adds four things:
- a corpus-wide search (SM, book, `verification/**`, Issues);
- the provenance classification of the Juno §3.5 range and of Condition 1;
- whether SM's symmetric-split support survives the retirement of the channel that supplied it;
- the thresholds $\eta^*_{\rm suff}$ and $\eta^*_{\rm nec}$.

The N3(i) lemma strengthens the predecessor's single example to the whole admissible class. A probe was run while drafting this plan; it is not evidence, and its numbers are not used here.

## 2. Prior results and what is ruled out (corpus search, `origin/main` unless stated)

- **`papers/Juno.md`** (unchanged since 5d58ad54; last change and Status source 31d24c1d):
  - §2.2: $\lambda=1/(\pi\sqrt2)$ with an open emergent dressing.
  - §2.3: $A_1,A_2$ real antisymmetric, with an $O(\lambda^3)$ remainder.
  - §3.3: the deviations, including $U_{e3}=2\lambda/3+(b_{12}-b_{13})\lambda^2/\sqrt2+O(\lambda^3)$.
  - §3.4: Condition 1 ($b_{23}=1$, a "normalization input"), Condition 2 (Layer 2(b)), the cross term $-1/9$, and the $A_1$-only $O(\lambda^4)$ protection.
  - §3.5: $-0.5\le b_{12}-b_{13}\le1$, with no derivation, and shifts of $+0.0032$ to $+0.0044$ in $\sin^2\theta_{12}$.
  - §7: control of the $O(\lambda^3)$ remainder is required.
- **`papers/SM.md` §7.3** (lines 1046–1149):
  - the natural spurion gives 17:1:1;
  - the perturbative map, including $b_{23}=-1/9-m^{(2)}_{23}/(m_\tau^2-m_\mu^2)$;
  - "structural support" for the symmetric split from the democratic two-hop channel;
  - the same channel is retired by monomial orthogonality ($\rho=0$), and first-order-squared contributions are excluded;
  - the caveat $\lambda^2m_\tau^2/m_\mu^2\approx0.7$, with deviations reaching "order unity relative to the target at physical $\lambda$";
  - "a test at physical $\lambda$ requires exact diagonalization".
- **Preserved study:** `NEUTRINO-SUM-PROSPECTIVE-NEXT-{PLAN,PLAN-REVIEW,RESULT,RESULT-REVIEW}.md` in `verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/` at 5cbbb949, on branch `preserve/gravity-flavour-neutrino-873-1293-20261210`.
  - It contains the conditional allowance, the TM1 projections $\beta(z),S(z)$ and $I_\pm$, the $9/35$ boundary, the width criterion, the scoring rules (including the union rule: "separation in the union requires a positive distance from both"), and the blinded manifest.
  - It is off `main` until #1859 merges (§A.42 item 8).
- **Lean:** no PMNS/TBM module (a search of `verification/lean*` for `PMNS|tribimaximal|U_TBM` finds nothing).
- **Ruled out, not reopened:**
  - deriving Condition 2 (the second-order two-hop route and first-order-squared contributions are excluded; the $O(\lambda^3)$ interference route is unspecified and outside this lane);
  - any data-based domain;
  - the collision-routing and scale-dependent studies.

## 3. Inputs and premises (all existing; no new premise adopted)

| Input | Source | Status before NU-1 |
| --- | --- | --- |
| TBM, AF basis, $U=V_\ell^\dagger U_{\rm TBM}$ | Juno §2.3 | posited (convention and pattern input) |
| $A_1=(\sqrt2/3)(E_{12}-E_{13})$ | Juno §3.2 | supplied projection input |
| $\lambda=1/(\pi\sqrt2)$ | Juno §2.2 | point value, open correction (dressing) |
| Condition 2 | Juno §3.4 | stated condition (the tested hypothesis) |
| Condition 1, $b_{23}=1$ | Juno §3.4 | candidate; sourcing test at N1 |
| Symmetric split $b_{12}=b_{13}$ | SM §7.3 | candidate; sourcing test at N2 |
| $-0.5\le b_{12}-b_{13}\le1$ | Juno §3.5 | candidate; sourcing test at N2 |
| $E=O(\lambda^3)$ | Juno §2.3 | order symbol only |
| Conditional allowance, TM1 projections | preserved result | reviewed paper results (off `main`) |

**Generator class**, fixed for the lemmas and thresholds: real antisymmetric $E$, matching Juno's real expansion. The complex anti-Hermitian class of the predecessor's allowance is reported as a second case wherever it changes a conclusion.

Measured lepton masses enter only the N4 witness, as explicit empirical inputs (E).

**Blinding is absolute.** No neutrino data released after 2026-12-10 00:00 UTC is consulted. Prior JUNO, global and atmospheric fits enter no domain, design range or threshold.

## 4. Method (depth-first; each node closed by an explicit check, with the verdict recorded at the node)

**N0, setup and exactness.** At 50 digits (mpmath/sympy), re-derive two facts:
- $\exp(\lambda A_1)$ gives $r=0$ and $1-z=\cos^2(2\lambda/3)$;
- the $\lambda^2$ coefficient of $r$ is $b_{23}-\tfrac43(b_{12}+b_{13})$.

Run controls C1, C2 and C6.

**N1, scale (a), and Condition 1.**
- (i) List every corpus statement that fixes $\|A_2\|$ or $b_{23}$, using the §4 search terms and scopes.
- (ii) Apply the §5 sourcing test to Condition 1. This includes a full-history search of `papers/` and `book/` (`git log --all -S/-G`) for $b_{23}=1$ and its paraphrases ("normalization input", "b₂₃ = 1", "Condition 1"). Record whether it was stated before, or with reference to, any atmospheric measurement. Juno §3.4 states that it fixes $\sin^2\theta_{23}$.
- (iii) Under H₂, compute $r$ as a function of the free scale $s$ in $A_2=s\hat A_2$ at physical $\lambda$, and its attainable range.
- Verdict: the list of scale inputs found, each with its sourcing outcome, and the scale range under H₂ and under H₁₂.

**N2, difference (b).**
- (i) Run a full-history paraphrase search (`git log --all -S/-G`) of `papers/`, `book/` (chapters and FULL) and `verification/` for the range $-0.5\le b_{12}-b_{13}\le1$ and its antecedents. Do not limit the search to commits d24ed0beb and 3636d80f7. Classify the range under §5.
- (ii) Decide whether SM's symmetric-split support survives the retirement of its channel. Apply §5 rule (ii), because the split is a strict-second-order statement.
- (iii) Compute the attainable $r$ and $z$ over $b_{12}-b_{13}$. $z$ moves at $O(\lambda^3)$ through $U_{e3}$, which feeds the design range.
- Verdict: one of a sourced interval, a point, a stated condition, or unbounded.

**N3, higher generators (c). Decisive node.**
- **(i) Interpolation lemma.** For $\lambda_0>0$, a target $V^*$ in the reachable set of the class, and a chosen logarithm $L^*$, the family $V(\lambda)=\exp(\lambda A_1+\lambda^2A_2+\lambda^3C)$ with $C=(L^*-\lambda_0A_1-\lambda_0^2A_2)/\lambda_0^3$ meets every order-symbol input. A target at rotation angle $\pi$ has no unique principal logarithm; any real logarithm suffices, and the lemma states this.
  - Prove that $r$ covers $[-7/6,11/6]$ within the real class, accounting for the determinant and signs of $U_{\rm TBM}$, and within the complex class.
- **(ii) Bound search.** Search for any numerical bound on $\|E\|$, on the entries of $V_\ell$, or on the substrate mass-matrix expansion at physical $\lambda$. Classify every hit as a bound, a counter-indication or irrelevant.
  - Scopes: `papers/*.md`, `book/*.md`, `verification/programmes/**`, `verification/lean*/**`, and #1293 and #1860 with their comments.
  - Fixed terms: `O(λ³)`, `O(\lambda^3)`, `remainder`, `higher order`, `truncation`, `exact diagonalization`, `convergence`, `b₁₂`, `b_{12}`, `b_{23}`, `A₂`, `A_2`, `Condition 2`, `Cond 2`, `sum rule`, `7/6`, `PMNS`, `TBM`.
- **(iii) Thresholds**, on the N1 and N2 domain, with the design z-range $z(\text{domain})\pm2\eta$ derived from theory alone:
  - $t_{\rm finite,exact}$: the rigorous range of $r$ for the finite exponential, by interval arithmetic (`mpmath.iv`) or a grid with an analytically derived Lipschitz constant. The method is stated.
  - $\eta^*_{\rm suff}$, sufficient under the operator-norm allowance: the largest $\eta$ with $t_{\rm finite,exact}$ plus $25\eta/(3m)$ keeping the §5 required distances positive.
  - $\eta^*_{\rm nec}$: the smallest $\eta$ for which some $E$ in the class with $\|E\|\le\eta$ closes a required distance. It is computed from the interpolation construction, or certified between stated bounds.
  - Both are reported as requirements, not adopted values.

**N4, witness (conditional).** Run only if SM §7.3 and code on `main` fully specify a realization: dressing $M_{ij}=T_{ij}m_j$, $A_1$-producing first-order terms, and the $m^{(2)}$ hierarchy that Condition 2 requires.
- If so, exactly diagonalize at physical $\lambda$ with PDG lepton masses, and report $\|E\|$ and $r$ beside $\eta^*_{\rm suff}$ and $\eta^*_{\rm nec}$.
- Label it "a hypothetical realization tuned to the tested hypothesis; its dressing chain is retired in SM (ρ=0)". Never use it as evidence that $\eta$ is small.
- If it is underspecified, record what is missing and skip it.
- Time is capped at 20 min, inside the 90-min cap.

**N5, assemble.** Build the input table for H₂ and for H₁₂. The script emits the verdict class from computed booleans. Write the result with every number traced to its node.

## 5. Preregistered decision rule

**Sourcing test** (fixed now). An input passes only if a corpus statement dated before 2026-12-10 fixes its value or range for a reason other than agreement with the angles under test. "Angles under test" means any neutrino-angle measurement, past or future. In addition:

- **(i)** A point value whose corpus statement carries an explicitly open correction (for example $\lambda$ with open dressing) passes only as a stated condition labelled "correction neglected". $T$ is then reported twice: once with that label, and once with the correction treated as a missing input.
- **(ii)** A relation the corpus establishes only as a $\lambda\to0$ or strict-second-order statement fixes no value at physical $\lambda$. It passes only as a stated condition with that label.
- **(iii)** Each passing input's status is carried into $T$'s label, and the result takes its weakest link.

**Distances and informativeness.** With $I_\pm$ the TM1 projections on the theory-derived z-range, report both distances $d_-$ and $d_+$, as defined in the predecessor's scoring rules.
- *Informative (per branch):* $d_\pm>0$ for that branch.
- *Informative (union):* $d_->0$ and $d_+>0$.

No data are used, so both octants remain viable in NU-1. **POSITIVE requires informative (union).** Per-branch informativeness is reported alongside. It supports no union separation claim.

**Verdict classes**, rendered separately for H₂ and H₁₂. They are mutually exclusive and cover every case.

1. **UNDECIDED:** a candidate input's provenance cannot be classified within budget, or a required lemma or certificate is incomplete. Output: the exact unresolved item.
2. Otherwise, **NEGATIVE (missing input):** at least one of (a)–(d) fails the sourcing test. Output:
   - the missing inputs;
   - $\eta^*_{\rm nec}$, the only threshold described as one an input "would have to meet";
   - $\eta^*_{\rm suff}$;
   - the width a $b_{12}-b_{13}$ interval would need and the scale bound it would need, wherever those inputs are missing;
   - the finite-part $T$ as a conditional allowance.
3. Otherwise, **NEGATIVE (denominator):** $m\le0$ somewhere on $\mathcal D$. Output: the sub-domain.
4. Otherwise, **NEGATIVE (sourced but non-informative):** $T$ is not informative (union). Output:
   - $T$ with its full label, as a conditional allowance;
   - $d_\pm$;
   - the width reduction that would make $T$ informative.
5. Otherwise, **POSITIVE:** $T$ with its full label.

**Scope of an H₁₂-only POSITIVE.** It does not certify $T$ for the predecessor's hypothesis. Using H₁₂ in NU-2 requires a recorded owner decision. N4 never changes a class.

## 6. Controls (§A.21, §A.41)

- **C1 exactness:** the $A_1$-only exponential gives $|r|<10^{-45}$, and the analytic entries match.
- **C2 countercontrol:** for $b_{23}=1$, $b_{12}+b_{13}=0$, $r/\lambda^2\to1$ as $\lambda\to0$, checked at three points.
- **C3 bound dominance:** the exact finite range lies inside the preserved norm band. This control is weak, so it is only a gross check.
- **C4 interpolation witness:** for an explicit $V(\lambda)$ with target $r\ge0.5$ at $\lambda_0$, $|r(\lambda)|/\lambda^2\to0$ at three points, and the target is reproduced to $10^{-40}$.
- **C5 TM1:** $\beta$, $S$ and $9/35$ are recomputed independently from the column equations at three values of $z$.
- **C6 published value:** the pipeline reproduces the Juno §3.5 shift of $\sin^2\theta_{12}$, $+0.0032$ to $+0.0044$ at the quoted precision. The inputs are $-0.5\le b_{12}-b_{13}\le1$, Conditions 1 and 2, and $\lambda=1/(\pi\sqrt2)$.

A failure of C1, C2, C3, C4 or C6 halts N3(iii) and voids it.

| Invariant asserted | Checkpoint |
| --- | --- |
| No post-cut neutrino data consulted | executor statement and the result's source list; no data fetch |
| Every numeric input sourced or declared missing, per hypothesis | N5 tables for H₂ and H₁₂, with path and line |
| Condition 1 put through the sourcing test | N1(ii) record |
| Finite-part range rigorous | interval or analytic-Lipschitz certificate in the output; C6; C3 |
| Pipeline detects violation of Condition 2 | C2 |
| Order-symbol freedom is real | C4 |
| z design range data-free | N3(iii) cites only N1/N2 outputs and $\eta$ |
| Threshold direction stated | the result labels $\eta^*_{\rm suff}$ and $\eta^*_{\rm nec}$ separately |
| Verdict class emitted from computed booleans (§A.29, §A.44) | script output field `verdict` per hypothesis |
| Plan identity | plan SHA-256 recorded in the result |
| No new premise | §3 table unchanged; N4 labelled hypothetical |

## 7. Scope and stops

- **A positive result establishes** a conditional numerical allowance at its weakest-link status, for the hypothesis named. **It does not establish** a derivation of Condition 2, physical measurement sourcing (which remains **NOT PASSED**), or a correctness-axis result (that needs NU-2 and NU-3).
- **A negative result establishes** that the corpus's stated inputs do not yet yield a decisive allowance. It does not falsify the relation, and it does not rule out a future derivation that bounds $E$ (§"Bridge and no-go scope").
- **Stops:**
  - filling a missing input with a value chosen to make $T$ informative (§A.29: record the input as missing instead);
  - any need for neutrino data;
  - a failure of C1, C2, C3, C4 or C6;
  - the budget being reached (verdict UNDECIDED, with the open node named).
- No manuscript edit. Findings such as an unsourced Juno §3.5 range go to a separate propagation unit.

## 8. Budget

90 min of paper work, N4 included. One script of at most 150 lines (Python, mpmath including `mpmath.iv`, sympy), under 1 min of CPU. No CI and no Lean. One independent non-author result review before NU-2 cites the result.

## 9. Deliverables and process

The deliverables go in the predecessors' round directory, `verification/programmes/oi-qm/reconstruction/observer-sourcing-results-914-20261209/` (§A.36):

- `NEUTRINO-SUM-NU1-DOMAIN-RESULT.md`
- `nu1_domain_check.py`, with its stated deterministic outputs (§A.42 item 1)
- `NEUTRINO-SUM-NU1-DOMAIN-RESULT-REVIEW.md`

Work goes on a separate branch based on 5cbbb949, with its own guiding draft PR linked to #1860 (§A.43). It is never written into #1859's preservation branch.

Before execution:
- the owner names the designated writer (§A.45 rule 3);
- freezing this plan needs owner approval (§A.50 item 5);
- #1860 must carry an execution authorization (it currently reads `not authorized`).

Landing waits for #1859 (§A.42 item 8).

## Revision 1 (response to the independent plan review)

- **B1** (§5): added the classes NEGATIVE (sourced but non-informative) and NEGATIVE (denominator, $m\le0$). The classes are now ordered so that they exclude each other and cover every case.
- **B2** (§1, §3, N1(ii), §5): Condition 1 is put through the sourcing test. Verdicts are given separately for H₂ and H₁₂. Adopting H₁₂ for NU-2 is left to an owner decision.
- **B3** (§5 rules (i)–(iii)): fixed in advance how point values with open corrections and $\lambda\to0$ or strict-second-order relations are treated, and defined "angles under test".
- **B4** (§1, N1): removed the probe numbers and every expected outcome. N1's verdict now lists the scale inputs found, each with its sourcing outcome.
- **B5** (§5): $d_-$ and $d_+$ are reported separately. POSITIVE requires informativeness in the union, matching the predecessor's rule. Per-branch informativeness is reported without any union claim.
- **B6** (§6 C6, N3(iii), §7): added C6, which reproduces Juno §3.5's shift. $t_{\rm finite,exact}$ now requires interval arithmetic or an analytically derived Lipschitz constant. C6 is on the halt list.
- **B7** (N3(iii), §5): renamed the threshold $\eta^*_{\rm suff}$ and added $\eta^*_{\rm nec}$. Only $\eta^*_{\rm nec}$ is described as one an input "would have to meet".
- **Non-blocking N1–N8** (applied):
  - a paragraph on prior results already established (§1);
  - the generator class and the rotation-by-π boundary case (§3, N3(i));
  - the citation for $r$ (header);
  - fixed search terms (N3(ii));
  - the full-history paraphrase search (N1(ii), N2(i));
  - branch, PR, writer and §A.50 item 5, plus the two added invariant rows (§9, §6);
  - the N4 labels, with its time inside the cap (N4, §8);
  - the observable stated as the mixing-angle residual, matching #1860's new title.
