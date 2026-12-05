# PUR: physical sourcing of operationally pure preparations and reversible transformations (plan)

**Authority.** Owner decision record, #914 comment 7434606745 (owner `amaybaum`, 2026-12-05), quoting the owner: "PUR: Concentrate on physically sourcing operational purity and reversible transformations, without duplicating H-ARCH." and "This authorization covers planning and independent plan reviews only. Scientific execution requires separate approval." No computation is run by this plan, no premise is proposed for adoption, and every gate, hold, deferral and posit-ledger entry is unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** #914, PUR lane (equal highest priority with H-ARCH and BORN-SEL). The unit would decide whether OI's native reversible update, its selected measure (ledger item (iv)) and an embedded ready observer supply preparations that are operationally pure while microscopically unspecified, with probabilistic marginals and reversible transformations among them, and which of the conditions used are ledger items and which are chosen. It does not decide quantum equivalence, the origin of probability values, or the measurement interaction.

## 1. Question and bearing on OI's target

In a deterministic classical system a fully specified interaction gives a definite result; apparent randomness comes from uncertainty about the initial configuration. Quantum theory has operationally pure joint states whose subsystems are probabilistic. The PUR question: **can ordinary reversible substratum interactions produce operationally pure joint states whose marginals are non-extreme, and what physically makes a preparation operationally pure when its microscopic configuration is not fully specified?**

OI's research target (AGENTS.md §A.29) is that quantum statistics are what an embedded observer obtains from finite measurements of a deeper dynamics. The reconstructions checked in #1758 RESULT Q1 locate the quantum/classical separation in purification (CDP 2011) or in continuous reversible transitivity on pure states (Hardy Axiom 5; MM, by strengthening Requirement 4 to continuous transformations, since MM's five requirements do not separate QT from CPT). Whether OI sources these from its own dynamics and interface, or needs them supplied, decides whether the target is reachable along that route.

## 2. What existing results settle

Off-`main` inputs are cited at their branch heads; a result that uses one as support needs it on `main` no later than the result (§A.42 item 8). An [A] item with model review only is not used as a premise of an established claim until that premise is independently validated (§A.46 item 7).

| Result | Content used here | Source |
|---|---|---|
| Deterministic-channel consequence | On a classical carrier, a bijection with a point-mass partner induces a deterministic map on the system; a non-deterministic marginal from a reversible contact needs a microscopically mixed preparation. Reversible realization with a mixed reference (hidden-information recovery) differs from purification's pure-environment dilation. | #1758 RESULT Q2, `research/purification-914-20261205` at `3e089db6` (off `main`); [A], independent model review only, verification beyond model review outstanding (#1758 PRESERVATION) |
| Proposition P | Under convexity (P-a), two distinct states (P-b), countably many systems and pure states (P-c) and marginal maps (P-d), all but countably many states have no purification; the obstruction holds for classical theories and is non-discriminating. | #1758 RESULT Q4 (off `main`); [A], independent model review only, verification beyond model review outstanding |
| Lemma A; MR ⇏ OR, MR ⇏ TR, TR ⇏ PUR | Fragments whose preparations are a finite list or all of $\Delta(X)$ are polytopes with finite reversible groups; microscopic reversibility implies neither operational reversibility nor transitivity. | #1758 RESULT Lemma A, Q2 (off `main`); [A], independent model review only; Lemma A is taken from the R-SEL proof (R-SEL off `main`) and restated with its proof in RESULT |
| Polytope gate | A fixed joint polytope gives finitely many pure-state marginals; open: restricted families, continuous partner resources, non-polytopal or limiting preparations. | `hobs-operational-purification-914-20261202/1-GEOMETRY.md`, `SYNTHESIS.md` |
| Theorem S (OA-3) | Observers whose retained history determines the configuration reach every point mass by heralding, giving a simplex fragment. Open: horizons below the ring scale, lattice windows, small observers. | `oa-3-20261112/OA-3-REPORT-r4.md` N3 (lines 294–388) |
| AW-MR5, S-L7 | The native linear step with symmetric coupling is symplectic; current-slice readouts at one time are isotropic, readouts of both slices or of two consecutive ticks are not. Conditional on the declared access. | `measurement-record-formation/preregistration.md` 406–417; `amendments/MR-star.md` 604–620 |
| SA-1(c), Lemma 3 | Half-known ready cells (one known linear functional, the other slot uniform) are supplied, not derived, and are the weakest link of AP1; under SA-1(a)(b) no sharp cell is manufactured from half-known cells; terminal registration keeps knowledge isotropic. | `apparatus-1-20261107/DESIGN.md` 297–350, 416–444 |
| H-PREP | A laboratory preparation law is the in-realization conditional of the stated measure on the observer's visible past. Open named hypothesis, not adopted (owner D-OB8). | `apparatus-1-20261107/DESIGN.md` §3.4, line 418; `observer-interface-obsmu-20261104/ANALYSIS.md` 893–901 |
| MECH-1 | At odd prime $q$, under SA-1, the native class acts as stabilizer instruments; the reachable class lies in the quadrature-epistricted theory, operationally equivalent to the stabilizer subtheory and noncontextual (Prop. C(d), citing Spekkens arXiv:1409.5041 §V.A–B); reversible native operations are affine symplectic. Prop. C is an odd-$q$ statement. | `mechanism-1-20261107/DESIGN.md` 60–110, 751–770 |
| Main §3.2 | The visible channel of the linear $q=2$ instance is a Clifford-conjugated abelian Weyl mixture (Lemma 2); ledger (xiii) gives the second-order form. | `papers/Main.md` 296–330, ledger at 740 |

Corpus search (§A.19) for "half-known", "isotropic", "epistemic restriction", "operationally pure", "symplectic" and "restricted preparation" across `papers/`, `book/` and `verification/` finds the epistemic restriction treated as a declared access (S-L7), a supplied resource (SA-1(c)) or a comparator (CC4, Main's Spekkens remark), and no derivation of half-known preparations from the uniform measure and an embedded observer's own dynamics.

## 3. The materially new element

The existing records obtain knowledge balance by declaring the access (S-L7) or supplying half-known cells (SA-1(c)). This plan asks whether it follows from the observer being a region of the same symplectic field.

Setting: the linear instance of (xiii) at prime $q$ with symmetric coupling, so each step is a symplectic matrix $M$ on the phase space $\mathbb Z_q^{2\Lambda}$ of (previous, current) values. A ready observer region $O$ starts in a known configuration $s$ at time $0$ (its classification is in §5); the rest $E$ is distributed by the selected measure. After $t$ steps write $M^t=\begin{pmatrix}A_t&B_t\\ C_t&D_t\end{pmatrix}$ in the $O\oplus E$ split, so $O$'s configuration at time $t$ is $c=A_ts+B_te$. Conditioning on $s$ at time $0$ and on $c$ at time $t$ fixes the linear functionals of $e$ in the row space of $B_t$; this row space is the observer's knowledge of $E$. Since $M^t J (M^t)^{\mathsf T}=J$, the top-left block gives the candidate identity

$$B_tJ_EB_t^{\mathsf T}=J_O-A_tJ_OA_t^{\mathsf T}.$$

If it holds, the knowledge is isotropic ($B_tJ_EB_t^{\mathsf T}=0$) exactly when $A_t$ is symplectic. The conditioned law of $e$ is uniform on $\{e:B_te=c-A_ts\}$, a coset of $\ker B_t$, the annihilator of the row space. $\ker B_t$ is the symplectic complement of $W_t=J_E\,\mathrm{row}(B_t)^{\mathsf T}$, and $W_t$ is isotropic exactly when the knowledge is; the coset is then coisotropic. It is maximal isotropic (Lagrangian) only when, in addition, $\mathrm{rank}\,B_t=|E|$, which requires $|E|\le 2|O|$. Operational purity is therefore judged on a probed region $A\subseteq E$: the $A$-marginal is uniform on a coset of the projection of $\ker B_t$ to $A$, whose annihilator in $A$'s dual is the space of known functionals supported on $A$, and that coset is Lagrangian in $A$'s phase space exactly when those functionals form a Lagrangian subspace of $A$'s dual.

Isotropy is a global condition. SA-1(c) is a per-cell condition: each supplied cell has exactly one known functional, supported on that cell, and its other slot is uniform and independent of everything else, so the known-functional space is a direct sum of one-dimensional subspaces, one supported on each cell. Isotropy implies neither the per-cell support nor the independence; G1 states the two separately.

The identity would turn the knowledge-balance part of SA-1(c) into a checkable condition on the observer's own dynamics and contact horizon, and would give a candidate answer to the second half of the question: the $A$-preparation is a candidate for operational purity, while microscopically unspecified, when its known functionals form a Lagrangian subspace of $A$'s dual and no admitted effect (the class fixed at N3) resolves points inside the coset. Reading a conditioned law as a preparation is the open hypothesis H-PREP (§2, §5). The identity follows from the block form of $M^tJ(M^t)^{\mathsf T}=J$; it is to be checked, with its scope, at node N1. Its consequences for native horizons are not assumed here.

## 4. Productivity test (fixed before execution, §A.31)

The unit is a **gem** if and only if it yields at least one of:

- **G1.** A proved criterion for when native conditioning yields (i) isotropic knowledge at horizons $t\ge2$, and, stated separately, (ii) the per-cell condition of §3. To count, (i) must be strictly stronger than S-L7 (which concerns declared readouts, not an observer's own dynamics), and it must either establish isotropy on a nonempty stated class of layouts and horizons $t\ge2$ or show that this class is empty without a chosen item. SA-1(c) is derived on a class only if (ii) is also proved there; otherwise the result is stated as isotropic knowledge and SA-1(c) as not derived. Reading the conditioned laws as preparations carries H-PREP.
- **G2.** An exact native instance of a joint preparation that is extreme in the joint operational quotient and has a non-extreme marginal in the marginal's own quotient (PJM), with every input classified as a ledger posit, chosen or H-PREP, or an exhaustive exclusion of such instances in a stated class.
- **G3.** A determination of which hypothesis of Proposition P the native fragment violates when PJM exists, or a proof that it violates none. G3 is scored only after Proposition P, an [A] item with model review only, is independently validated as a premise (§A.46 item 7).

Restating that operational purity is extremality in a quotient, that classical theories fail purification, or that the native step is symplectic is a **non-gem**, and is recorded only. Isotropy at $t=1$ is also a non-gem: $B_1$ reads only $E$'s current slice, so knowledge at $t=1$ is isotropic by S-L7's current-slice result, and an N2 verdict "one-tick only" is a non-gem under G1. A G2 or G3 outcome that follows from Prop. C(d) and the literature by the reduction of N2b is confirming, not a gem.

**Forecast for $t\ge2$ (stated before execution).** For $t\ge2$, $O$'s configuration carries readouts of $E$'s current slice at two consecutive ticks, which S-L7 shows form a conjugate pair. The forecast from S-L7 is that $A_t$ is generically not symplectic and knowledge is generically not isotropic for $t\ge2$. A favourable N2 verdict at $t\ge2$ is judged against this forecast and pressure-tested at N2. A route closed by any node is a gem under G1–G3 when it meets the same strength condition.

## 5. Sub-questions (depth-first; each closed by its stated check)

**Ledger posits** are Main's (iv), (viii), (ix), (x), (xiii) in its linear instance, (xv), (xvi), and linearity A5, which Main states as a named conditional assumption (Main §3.3); the causal cone of §3.3 is a result from them. Each is a hypothesis (§A.29), not a fixed part of the framework. The symmetry $F=F^{\mathsf T}$ of the coupling is read from (xiii)'s displayed instance, $F$ the nearest-neighbour sum on the simple-cubic reference graph $G_\varphi^{\rm ref}$ of (x); at prime $q$ with general link coefficients a symmetric coefficient matrix is chosen unless it is read from that instance, and N2 states which.

**Open named input.** H-PREP (§2): the conditional of the selected measure on the observer's configurations is read as a laboratory preparation. N1 and N2 are statements about conditional laws and do not use it. G1's preparation reading, every verdict of N2b–N5 and the answer to the motivating question carry it. It is classed neither as a ledger posit nor as chosen.

**The known initial configuration $s$.** Chosen when $O$ is a supplied ready region (a supplied ready cell in SA-1's sense). Otherwise its source is named and its hypotheses are carried: heralding under Theorem S (OA-3 N3: retained history determining the configuration, heralds, a measurement stage of at least $2(L-2)$), or a class-A setting (MR★ §S.3). The conditioning uses two times, $s$ at time $0$ and $O$'s configuration at time $t$; both are read through H-PREP.

Contact schedules, switching, terminal registration, the E-iso idealization, supplied ready cells (a supplied $s$ included), declared access restrictions and the access form of the native effect class (N3) are **chosen**. A conclusion is classed "from ledger posits" only if every input is a ledger posit, and one that uses H-PREP is stated conditional on it.

**N1. The knowledge identity.**
Question: does the identity of §3 hold for every horizon $t$, every region $O$ and every prime $q$ (including $q=2$, where $J$ is taken alternating mod 2)? Is the conditioned law uniform on a coset of the row space's annihilator?
Rule: "proved" requires a paper proof whose steps are exact algebra, together with an independent exhaustive check on the smallest layouts (control C2 below). "Fails" requires an explicit counterexample. A proof for prime $q$ only is stated as such, and composite $q$ is out of scope (Main §3.2 Remark). If N1 fails, stop at N1 and record the counterexample.

**N2. Native horizons.**
Question: for which horizons and layouts is $A_t=(M^t)_{OO}$ symplectic under the free native update, with no switching? Candidate sketch: $t=1$ gives $A_1=\begin{pmatrix}0&I\\-I&L_{OO}\end{pmatrix}$, which is symplectic, and later horizons are generically not symplectic. This is to be decided, not assumed.
Rule:
- "from ledger posits on class $K$" if symplecticity is proved for a nonempty class $K$ of horizons and layouts from ledger posits alone.
- "conditional on chosen item $X$" if isotropy beyond $t=1$ requires terminal decoupling or switching. The chosen item is named.
- "one-tick only" if $t=1$ is the only native horizon (a non-gem under G1, §4). Proceed to N2b with that scope.

The classification uses Main's ledger directly, not R-SEL D1, and is judged against the forecast of §4. A favourable outcome is pressure-tested at this node: the observer's retention across ticks is included in $A_t$, the unknown contributions of every other neighbour are kept in $E$, and the measure is applied on a finite ball. Any idealization the proof needs is listed as chosen.

**N2b. Reduction to existing results (paper-only).**
Given isotropic knowledge on the class supplied by N2, the fragment is a Spekkens-type epistricted model: states uniform on cosets of annihilators of isotropic subspaces, reversible maps affine symplectic. At odd prime $q$, MECH-1 Prop. C(d) places the reachable class under SA-1 inside the quadrature-epistricted theory, which Spekkens (arXiv:1409.5041 §V.A–B) shows operationally equivalent to the stabilizer subtheory. At $q=2$ Prop. C does not apply, and the comparator is Spekkens' toy theory (arXiv:quant-ph/0401052).
Question: (a) do the N2 fragment's states and the native effect class fixed at N3 lie inside the epistricted theory, given that the fragment replaces SA-1(c) by conditioning? (b) Which of PJM, N4(a)–(c) and N5's classification follow from Prop. C(d) and the cited literature on that fragment?
Rule: each item is classed "follows" (with the citation and the step that applies it), "does not follow" (with the reason) or "open". N3 and N4 compute only the items classed "does not follow" or "open"; the rest are recorded as confirming. Verdicts carry H-PREP.

**N3. Operational purity with probabilistic marginals.**
Question: on a layout supplied by N2, for the items N2b leaves, is there a joint preparation of two regions $A,B$, obtained by conditioning the selected measure on ready-observer configurations, that is extreme in the joint operational quotient while its $A$-marginal is non-extreme in $A$'s quotient? Both quotients are taken with respect to the native effect class, fixed here before execution from existing records: the indicator functions of the values of linear readouts $c$ of the probed region in the sense of MR★ S-L7, restricted to the readouts that a second ready observer region registers at its horizon on the N2 class (the rows of its own $B$ block), closed under coarse-graining of outcomes. The class is not enlarged after results are seen, its access form is chosen (§5), and whether further effects are realizable is C-MENU's question, not N3's. The quotients are not taken with respect to $\mathrm{Fun}(X)$.
Rule:
- "PJM exists natively" requires an exhibited instance with extremality certified exactly: a rational linear program or a combinatorial certificate, with the controls green.
- "excluded in class" requires an exhaustive enumeration over the stated class with no instance.
- Either verdict is stated only for the enumerated class: one-dimensional rings with $L\le 6$ sites, $q\in\{2,3\}$, horizons $t\le 3$, and $|O|\le 2$ per observer.
- Mixing closure (P-a) is scored separately: with and without convex closure of the admitted preparations.

Needs separately authorized computation. If N2 returns "conditional", N3 runs under the named chosen item and its verdict carries it. Every N3 verdict carries H-PREP.

**N4. Reversible transformations on the PJM fragment.**
Runs only if N3 finds PJM.
- (a) Which operationally reversible maps of the fragment (affine bijections of the state space whose inverse is also available) are induced by native evolution, or by additive setting offsets, at horizons where the fragment decouples?
- (b) Do they act transitively on the fragment's pure states (MM 4 in finite form)?
- (c) Do they connect every two PJM states with the same $A$-marginal by a map acting on $B$ alone (essential uniqueness in finite form)?

Rule: for each of (a)–(c) not settled at N2b, "holds" requires a proof or an exhaustive exact check on the N3 class, "fails" requires a counterexample, and otherwise the answer is "open". Every N4 verdict carries H-PREP. (c) is scored only on the whole same-partner fibre, following the H-OBS Lane 3 review condition.

**N5. Relation to Proposition P.**
Question: given N3's verdict, which of (P-a)–(P-d) fails for the native fragment? Is purification of the admitted, possibly non-convex, preparations distinct from CDP purification of their convex hull?
Rule: each hypothesis is classed "holds", "fails" (with the reason) or "undecided" by a paper argument on the N3 fragment. Every N5 verdict carries H-PREP. N5 uses Proposition P only after that premise is independently validated (§A.46 item 7); until then N5 records the classification of (P-a)–(P-d) on the fragment and draws no conclusion from Proposition P.

**Answer to the motivating question.** This is assembled from N1–N5 without further computation, and is conditional on H-PREP. It states:
- whether PJM arises from reversible native dynamics;
- what makes the preparation operationally pure: the coset structure and the effect class;
- whether the marginal randomness is ignorance of the initial configuration that the observer cannot resolve (the hidden-information-recovery side of #1758 Q2), as the deterministic-channel consequence requires on a classical carrier.

## 6. Controls for any later computation (§A.21)

- **C1.** Full classical access (both slices, retained history) on the same layouts. It must give a simplex fragment, consistent with Theorem S, and no PJM. A failure voids N3.
- **C2.** The N1 identity is checked by direct enumeration of the conditioned laws, not by evaluating its right-hand side. For each layout and each $(s,c)$, the support of the conditioned law is enumerated by running the dynamics; the linear functionals of $e$ constant on that support are found from the enumerated support alone, and their brackets under $J_E$ are computed, in the basis given by $O$'s coordinates at time $t$. That bracket matrix is compared entrywise with $J_O-A_tJ_OA_t^{\mathsf T}$ computed from the blocks of $M^t$. The control must not reproduce the formula being tested.
- **C3.** Countercontrol: a non-symmetric coupling $F\ne F^{\mathsf T}$, where the step is not symplectic. At $t=1$, $B_1$ still reads only $E$'s current slice, so knowledge stays isotropic, while the identity's right side is $\begin{pmatrix}0&0\\0&L_{OO}^{\mathsf T}-L_{OO}\end{pmatrix}\ne0$ whenever $L_{OO}$ is not symmetric. The control requires that the identity fail, as detected by C2's enumeration, for some layout with non-symmetric $L_{OO}$ (so $|O|\ge2$), and that no isotropy conclusion be inferred from the identity there. It does not require isotropy to fail.
- **C4.** Positive control: two Spekkens toy bits (arXiv:quant-ph/0401052 §III), each with phase space $(x,p)\in(\mathbb Z/2)^2$. The N3 code must reproduce the six single-bit pure states (uniform on a coset of a one-dimensional subspace) and certify as extreme the correlated two-bit state uniform on $\{x_A=x_B,\ p_A=p_B\}$, whose known functionals $x_A+x_B$ and $p_A+p_B$ span a Lagrangian subspace containing no functional supported on one bit, so that both marginals are uniform and non-extreme. (MR★ CC4 prepares only products of single-bit states and does not supply this state.)
- **C5.** Exact arithmetic throughout ($\mathbb Z_q$ and rationals). Floating-point output certifies no extremality, rank or zero.

## 7. Evidence layers expected

- N1, N2, N2b and N5: exact algebra on paper, [A] until independently reviewed.
- Inputs: the deterministic-channel consequence, Proposition P and Lemma A are [A] items with model review only (§2); none is a premise of an established claim from this unit until independently validated (§A.46 item 7). H-PREP is open and is carried by every verdict that reads a conditioned law as a preparation.
- N3 and N4: exhaustive finite computation under exact arithmetic. Each verdict is scoped to its class.
- Comparators: the Catani et al. (2023) and Spekkens (arXiv:1409.5041) statements as read in MR-1 and MECH-1, used as recorded there; Spekkens' toy theory (arXiv:quant-ph/0401052) for C4 and for N2b at $q=2$.

No Lean module is planned. No numerical evidence is used for any verdict.

## 8. Stop rule and size

- Stop at the first node whose verdict removes the premise of the next: N1 fails; N2 gives no isotropic horizon even with chosen items named; N3 excludes PJM in its class. The first two stops are near-vacuous: the identity follows from the block form of $M^tJ(M^t)^{\mathsf T}=J$, and $t=1$ gives isotropic knowledge (S-L7), with $A_1$ symplectic whenever $L_{OO}$ is symmetric. The informative outcome of N1–N2 is the $t\ge2$ classification, judged against the forecast of §4.
- If N2b settles every item of N3–N5, no computation is proposed.
- Size: one paper report covering N1, N2, N2b and N5, and one bounded computation for N3 and N4 within the class of N3. Total enumeration is under $3^{12}$ configurations per layout.
- If a local run would exceed bounded smoke-check cost, it moves to CI under §A.40.
- No further horizons, larger lattices or nonlinear instances are added after results are seen.

## 9. Exclusions

- **H-ARCH:** the system–apparatus interaction, which-path marking, erasure, record formation and persistence, disturbance, the apparatus ready class, Stern–Gerlach and Wigner's friend. N1–N2 use the observer's configuration at one time as the conditioning variable. They do not ask how a record forms, persists or is read. Whether terminal decoupling is physically available is H-ARCH's question; N2 only names it when it is needed.
- **BORN-SEL:** the values of outcome probabilities and the justification of the selected measure (iv), which is used as the ledger states it.
- **C-MENU:** complete families of effects, joint measurements and transformations, and the classical, quantum-compatible and beyond-quantum regime classification. MECH-1 Prop. C(d) already places the native class under SA-1 in the epistricted regime, and PUR does not revisit it. N4 is limited to reversible maps on the PJM fragment and its same-partner fibre.
- **Owner's inactive list:**
  - finite-precision threshold calculations;
  - contextuality demonstrations from restricted access (no contextuality witness is computed);
  - Bell mechanisms;
  - quantum-dot candidates;
  - general premise audits;
  - verification-tool development.
- **Also excluded:**
  - nonlinear instances of (xiii);
  - composite $q$;
  - limits, continuity and repetition after the retirement of total finiteness (#1758 Q6);
  - any adoption of SA-1(c) or of "operationally pure ready states" (#1758 RESULT Proposal 4(i)) as a premise.

Execution needs a separate owner approval.
