# Native parity-oblivious multiplexing on layouts fixed by prerequisite controls

Revised bounded paper plan under #914, prepared under the owner's instruction (`amaybaum`, coordinating Claude session, received by 2026-12-04 19:22 UTC, recorded at [#914 c.7421781699](https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7421781699)): "Justify the layout independently of the desired outcome, require prerequisite controls to pass, and freeze the layout before execution." Goal link: the research target of §A.29. For every layout passing the prerequisites below, the plan decides whether the observer's statistics admit a preparation-noncontextual model; classical agreement is a valid outcome. Physical measurement sourcing remains **NOT PASSED**.

## Preserved results

- The halted record ([plan](01-NATIVE-CONTEXTUALITY-PLAN.md), [result](01-NATIVE-CONTEXTUALITY-RESULT.md), `check_native_contextuality.py`) stays unchanged. It records a planning failure (layout fixed before its capability was checked), not a negative scientific result.
- Every requirement of the original plan stays in force: the benchmarks $3/4$ (Spekkens et al., PRL 102, 010401, 2009) and $\cos^2(\pi/8)$; obligation E over all of $\mathcal C_t$, decided by the exact automaton test (Tzeng 1992); failures counted in the denominator; exact rational arithmetic at every deadline; no coin, no new axiom and no quantum-calibrated rule; the encoding list of all $810{,}000$ ordered quadruples of affine hyperplanes; the reference encoding.
- Lemmas Q and Q′, as written in the halted result. Lemma Q needs only linearity of the update and writes confined to $R$, so it holds for every receiver region below in arm L. Since $\lambda_t$ is a record in $\mathcal C_t$, a bit recoverable with certainty by any procedure is recovered by $\lambda_t$, so in arm L P1 implies failure of P4 and no arm L layout is admissible.
- The arm N reduction: a receiver that overwrites $R$ at every tick covers every adaptive or randomized procedure. With $|R|=2$ the hidden state is the ring outside $R$, and the reduction is validated against full-ring runs, as before.

## Why the halted layouts failed

**Lemma S (reflection obstruction).** Let $R$ be one site, and let the update commute with the reflection $\sigma$ through $R$. Both rules do. Let the initial law have full support, as in P1, with every other bit uniform. Every procedure writes only at $R$, which $\sigma$ fixes, so its record satisfies $\mathrm{rec}(x)=\mathrm{rec}(\sigma x)$ for every initial state $x$. A bit at a site $s\ne\sigma(s)$ therefore cannot be recovered with certainty. The sites with $\sigma(s)=s$ are $R$ and, on an even ring, its antipode. The antipode is not inside $B(R,t)$ while $\Sigma$ is outside it, so no single-site layout passes P1 in either arm. On both halted layouts Lemma S excludes K4's attainment route (certain recovery of a carrier bit). The exact values $1/2$ and $9/16$ follow from the further linear and symmetric structure recorded in the halted result; in arm N previous values also arrive one tick late.

## Admissible layout class

The class was fixed after the prerequisite-only enumeration disclosed below, which motivated the two-site receiver and the high digit, and before any score:

- **Rings.** Arm L: Main's $\mathbb F_2$ update on rings $n=6,\dots,10$. Arm N: the rounded rule with $q=4$ on rings $n=5,6,7$. The upper limit is the largest ring whose reduced hidden state ($4^{2(n-2)}\le 4^{10}$) is exactly computable at §A.40 scale; the formula is for $|R|=2$. K9's single-site arm N cases use $n\le6$, where the reduced hidden state is $4^{2(n-1)}\le4^{10}$. The arm N lower limit $n=5$ is the smallest ring on which $|R|=2$ allows $t_R\ge1$. In arm L the range is immaterial, since inadmissibility holds for every $n$ (Lemma Q above); $n=6,\dots,10$ is checked as a control.
- **Placements.** $R$ is a contiguous block of one or two sites, placed at the origin by translation. $\Sigma$ is one site outside $R$. The carriers are two distinct sites other than $\Sigma$, and may lie in $R$. The label and carrier bits are both components of their cells, at a single binary digit $d$. In arm L, $d$ is the cell value. In arm N, $d$ is either the low digit (the original choice) or the high digit. Within a carrier cell the components are ordered (previous, current), as in the halted plan, so the four carrier bits are $(p_1,c_1,p_2,c_2)$ and the reference fixes $p_1$ and $p_2$. The deadline is fixed by the coupling-graph cone (`papers/Main.md` line 370 at commit `02aa9b11`): $t_R=d(R,\Sigma)-1$.

**Prerequisites.** Checked in this order; none reads E or a score.

- **P3.** $\Sigma\notin B(R,t_R)$. This holds by construction.
- **P1.** Each of the four carrier bits can be recovered with certainty by some procedure in $\mathcal C_{t_R}$ when every other cell is uniform. Exact: an F$_2$ row-space test in arm L (valid by Lemma Q), an adaptive search in arm N. P1 implies that K4 attains $3/4$: reading the first carrier bit attains it, and Lemma Q′ bounds it. All four bits are required because the encoding list treats the four carrier bits symmetrically, so the K4-type control must be available whichever bit an encoding fixes.
- **P4 (discriminating capacity).** No single procedure in $\mathcal C_{t_R}$ recovers all four carrier bits jointly. Where one does, E forces parity-equal carrier laws, and Lemma Q′ then decides the layout before any computation. Such layouts are reported as classical controls for K4, not as tests.
- **P2.** With every carrier bit uniform, some procedure distinguishes the parity mixtures at some $t$ with $t_R<t\le n$. Witnesses are searched among open-loop write words in lexicographic order, up to a frozen budget of $10^6$ words for each value of $t$. The write alphabet is the set of current values of the $R$ cells (16 letters in arm N with $|R|=2$; written previous values only shift reads). If the budget is exhausted without a witness, P2 is not established.

**Selection.** Every layout passing P1–P4 is admissible and reported; none is chosen among them. Layouts related by a ring symmetry are merged into one orbit, after the checker confirms that the symmetry commutes with the update and preserves the layout.

**Freeze (K7).** The class, the ordering, the prerequisite verdict for each layout, the admissible set and the encoding list are serialized and digested before any E or $S_{\max}$ over encodings is computed. The digest is recorded at freeze, and the owner designates the frozen commit.

## Planning-stage disclosure

A local prerequisite-only enumeration during drafting (no E, $S_{\max}$ or encoding statistic; not evidence for the result) found:

- In arm L, every layout that passes P1 has both carriers in $R$, and so fails P4.
- In arm N, the low digit is never recoverable off $R$, since $\lfloor(w+c+1)/2\rfloor$ discards it for every write $w$. Off $R$, the high digit is recoverable only for current values. With $|R|=2$, no layout with an off-$R$ carrier passes P1 at $n=5,6$, or at $n=7$ with $t_R=2$ (smaller $t_R$ at $n=7$ was not run).

The empty arm N set rests on P1's requirement that previous values be recoverable. Current high digits of $R$-adjacent carriers are jointly recoverable. The stop therefore does not show that the native dynamics lacks discriminating capacity, and this observable is an input to the mechanism reassessment.

On this evidence, the expected outcome is an empty admissible set in both arms. Execution would then be the confirming prerequisite run (P1–P4, K1, K4 on P1-passing layouts, K5, K6 tap, K7, K9), with no E or $S_{\max}$ over the encoding list. The stop rule would apply, and the next step would be reassessing the mechanism.

## Decision rule

Each admissible layout is judged at its own $t_R$, and every layout is reported:

0. **No equivalence.** E fails for every listed encoding; the report gives a distinguishing procedure.
1. **Bound respected.** E holds for some encodings, and every encoding with E has $S_{\max}\le3/4$. This is classical agreement on that menu, and the report names the first unmet condition, as in the original plan.
2. **Apparent violation without equivalence.** Some encoding has $S_{\max}>3/4$ but fails E; the report gives the distinguishing procedure.
3. **Bound exceeded with equivalence.** E holds and $S_{\max}>3/4$ exactly. The observer statistics on that menu are preparation contextual.

Outcome 2 can occur together with outcome 0, 1 or 3. A layout reports every outcome that applies, and outcome 3 takes precedence for that layout.

**Prediction (Lemma Q).** Arm L has no admissible layout (above); its P1-passing layouts serve as K4 and K9 controls only. Arm N is the only arm that can yield an admissible layout. An outcome 3 in arm L contradicts Lemma Q and voids the computation.

## Invariants and checkpoints

| Invariant | Checkpoint |
|---|---|
| Native law, no coin | K1: bijectivity and class sizes for each ring and arm |
| E over all of $\mathcal C_t$ | K2: exact automaton test |
| Failures counted | K3: denominators equal the assigned trials |
| Classical control | K4: reference $S_{\max}=3/4$ on every layout passing P1, admissible or failing P4 |
| Quantum reference | K5: $\cos^2(\pi/8)$ and $3/4$, exact |
| Exclusion detected | K6: tap separation $1/2$. The P2 tester reproduces the halted arm N label-parity recovery at $t=4$ (optimal guess $4251/8192$) and the halted arm L non-recovery at every $t\le8$ on the halted layouts |
| Class, prerequisites and admissible set fixed | K7: digest before any E or score |
| Lemmas Q, Q′, S | K8: written proofs, with non-author review |
| Prerequisite tests sound | K9: enumeration reproduces Lemma S (no single-site layout passes P1); arm N reduction matches full-ring runs; arm L F$_2$ test matches full-state enumeration at $n=8$; P1 reports recoverable for $u$ at an $R$-adjacent site (arm L, $|R|=2$, $t_R\ge1$) and for the current high digit at an $R$-adjacent site (arm N); the Lemma S reproduction includes a single-site layout whose carriers the cone does not exclude (arm L with $t_R\ge1$, and arm N at $n=6$ with $\Sigma=3$) |
| P2 budget applied | P2: words examined per layout and value of $t$, recorded |
| Orbit merge sound | The symmetry commutes with the update and preserves the layout, as checked |
| Report complete | The report covers exactly the admissible set in the K7 digest |

K8 for Lemmas Q′ and S and the P4 argument is met at plan review, before freeze. The result review re-checks all three lemmas against the checker; a verdict before that re-check is provisional.

## Stop rule

A red control voids the verdict. If an arm has no admissible discriminating layout, that is the arm's report, and no ring, receiver, digit or list is added under this plan. If both arms have none, the work stops. Per the owner's instruction, the next step is reassessing the physical mechanism (receiver capability, carrier observable, rule) under its own plan and owner decision, not adjusting the layout.

## Proportionality

Prerequisites take seconds (arm L) to two minutes per digit (arm N, $n=7$). Scoring one layout costs about the halted run's 44 s at $n=5$ and about 16 times that at $n=7$, which may need CI under its own authorization (§A.40).

## Scope

A positive result covers only the menu of the layout concerned. It does not exclude a classical substratum, derive the Born rule or source measurements. The preparations are supplied, and parity equality of the reference rests on posit (iv).

