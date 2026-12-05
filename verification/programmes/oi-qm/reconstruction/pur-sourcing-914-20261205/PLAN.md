# PUR: physical sourcing of operationally pure preparations and reversible transformations (plan)

**Authority.** Owner decision record, #914 comment 7434606745 (owner `amaybaum`, 2026-12-05), quoting the owner: "PUR: Concentrate on physically sourcing operational purity and reversible transformations, without duplicating H-ARCH." and "This authorization covers planning and independent plan reviews only. Scientific execution requires separate approval." No computation is run by this plan, no premise is proposed for adoption, and every gate, hold, deferral and posit-ledger entry is unchanged. Physical measurement sourcing remains **NOT PASSED**.

**Goal link (§A.47).** #914, PUR lane (equal highest priority with H-ARCH and BORN-SEL). The unit would decide whether OI's native reversible update, its selected measure (ledger item (iv)) and an embedded ready observer supply preparations that are operationally pure while microscopically unspecified, with probabilistic marginals and reversible transformations among them, and which of the conditions used are ledger items and which are chosen. It does not decide quantum equivalence, the origin of probability values, or the measurement interaction.

## 1. Question and bearing on OI's target

In a deterministic classical system a fully specified interaction gives a definite result; apparent randomness comes from uncertainty about the initial configuration. Quantum theory has operationally pure joint states whose subsystems are probabilistic. The PUR question: **can ordinary reversible substratum interactions produce operationally pure joint states whose marginals are non-extreme, and what physically makes a preparation operationally pure when its microscopic configuration is not fully specified?**

OI's research target (AGENTS.md §A.29) is that quantum statistics are what an embedded observer obtains from finite measurements of a deeper dynamics. Every reconstruction route places the quantum/classical separation in purification and reversible pure-state symmetry (#1758 RESULT Q1; SYNTHESIS §2, G-R). Whether OI sources these from its own dynamics and interface, or needs them supplied, decides whether the target is reachable along that route.

## 2. What existing results settle

Off-`main` inputs are cited at their branch heads; a result that uses one as support needs it on `main` no later than the result (§A.42 item 8).

| Result | Content used here | Source |
|---|---|---|
| Deterministic-channel consequence | On a classical carrier, a bijection with a point-mass partner induces a deterministic map on the system; a non-deterministic marginal from a reversible contact needs a microscopically mixed preparation. Reversible realization with a mixed reference (hidden-information recovery) differs from purification's pure-environment dilation. | #1758 RESULT Q2, `research/purification-914-20261205` at `3e089db6` (off `main`) |
| Proposition P | Under convexity (P-a), two distinct states (P-b), countably many systems and pure states (P-c) and marginal maps (P-d), all but countably many states have no purification; the obstruction holds for classical theories and is non-discriminating. | #1758 RESULT Q4 (off `main`) |
| Lemma A; MR ⇏ OR, MR ⇏ TR, TR ⇏ PUR | Fragments whose preparations are a finite list or all of $\Delta(X)$ are polytopes with finite reversible groups; microscopic reversibility implies neither operational reversibility nor transitivity. | #1758 RESULT Lemma A, Q2 (off `main`) |
| Polytope gate | A fixed joint polytope gives finitely many pure-state marginals; open: restricted families, continuous partner resources, non-polytopal or limiting preparations. | `hobs-operational-purification-914-20261202/1-GEOMETRY.md`, `SYNTHESIS.md` |
| Theorem S (OA-3) | Observers whose retained history determines the configuration reach every point mass by heralding, giving a simplex fragment. Open: horizons below the ring scale, lattice windows, small observers. | `oa-3-20261112/OA-3-REPORT-r4.md` N3 (lines 294–388) |
| AW-MR5, S-L7 | The native linear step with symmetric coupling is symplectic; current-slice readouts at one time are isotropic, readouts of both slices or of two consecutive ticks are not. Conditional on the declared access. | `measurement-record-formation/preregistration.md` 406–417; `amendments/MR-star.md` 604–620 |
| SA-1(c), Lemma 3 | Half-known ready cells (one known linear functional, the other slot uniform) are supplied, not derived, and are the weakest link of AP1; under SA-1(a)(b) no sharp cell is manufactured from half-known cells; terminal registration keeps knowledge isotropic. | `apparatus-1-20261107/DESIGN.md` 297–350, 416–444 |
| MECH-1 | At odd prime $q$, under SA-1, the native class acts as stabilizer instruments; the reachable class lies in the quadrature-epistricted theory, operationally equivalent to the stabilizer subtheory and noncontextual (Prop. C(d)); reversible native operations are affine symplectic. | `mechanism-1-20261107/DESIGN.md` 60–110, 751–770 |
| Main §3.2 | The visible channel of the linear $q=2$ instance is a Clifford-conjugated abelian Weyl mixture (Lemma 2); ledger (xiii) gives the second-order form. | `papers/Main.md` 296–330, ledger at 740 |

Corpus search (§A.19) for "half-known", "isotropic", "epistemic restriction", "operationally pure", "symplectic" and "restricted preparation" across `papers/`, `book/` and `verification/` finds the epistemic restriction treated as a declared access (S-L7), a supplied resource (SA-1(c)) or a comparator (CC4, Main's Spekkens remark), and no derivation of half-known preparations from the uniform measure and an embedded observer's own dynamics.

## 3. The materially new element

The existing records obtain knowledge balance by declaring the access (S-L7) or supplying half-known cells (SA-1(c)). This plan asks whether it follows from the observer being a region of the same symplectic field.

Setting: the linear instance of (xiii) at prime $q$ with symmetric coupling, so each step is a symplectic matrix $M$ on the phase space $\mathbb Z_q^{2\Lambda}$ of (previous, current) values. A ready observer region $O$ starts in a known configuration $s$ (a class-A setting); the rest $E$ is distributed by the selected measure. After $t$ steps write $M^t=\begin{pmatrix}A_t&B_t\\ C_t&D_t\end{pmatrix}$ in the $O\oplus E$ split, so $O$'s configuration is $A_ts+B_te$ and its knowledge of $E$ is the row space of $B_t$. Since $M^t J (M^t)^{\mathsf T}=J$, the top-left block gives the candidate identity

$$B_tJ_EB_t^{\mathsf T}=J_O-A_tJ_OA_t^{\mathsf T}.$$

If it holds, the observer's knowledge of $E$ is isotropic (half-known in SA-1's sense) exactly when its own block $A_t$ is symplectic, and the uniform measure conditioned on $O$'s configuration is uniform on an affine coset of an isotropic subspace. The identity would turn the supplied resource SA-1(c) into a checkable condition on the observer's own dynamics and contact horizon, and would give a candidate answer to the second half of the question: such a preparation is operationally pure, yet microscopically unspecified, when its coset is maximal isotropic within the fragment and no admitted effect resolves points inside the coset. The identity is a sketch to be proved at node N1. Its consequences for native horizons are not assumed here.

## 4. Productivity test (fixed before execution, §A.31)

The unit is a **gem** if and only if it yields at least one of:

- **G1.** A proved criterion for when native conditioning yields isotropic (operationally pure, microscopically unspecified) preparations. To count, it must be strictly stronger than S-L7 (which concerns declared readouts, not an observer's own dynamics), and it must either derive SA-1(c) on a stated class of horizons and layouts or show that the class is empty without a chosen item.
- **G2.** An exact native instance of a joint preparation that is extreme in the joint operational quotient and has a non-extreme marginal in the marginal's own quotient (PJM), with every input classified as a ledger item or chosen, or an exhaustive exclusion of such instances in a stated class.
- **G3.** A determination of which hypothesis of Proposition P the native fragment violates when PJM exists, or a proof that it violates none.

Restating that operational purity is extremality in a quotient, that classical theories fail purification, or that the native step is symplectic is a **non-gem**, and is recorded only. A route closed by any node is a gem under G1–G3 when it meets the same strength condition.

## 5. Sub-questions (depth-first; each closed by its stated check)

Ledger items (forced inputs) are Main's (iv), (viii), (ix), (xiii) in its linear symmetric instance, (xv) and the causal cone of §3.3. Contact schedules, switching, terminal registration, the E-iso idealization, supplied ready cells and declared access restrictions are **chosen**. A conclusion is "forced" only if every input is a ledger item.

**N1. The knowledge identity.**
Question: does the identity of §3 hold for every horizon $t$, every region $O$ and every prime $q$ (including $q=2$, where $J$ is taken alternating mod 2)? Is the conditioned law uniform on a coset of the row space's annihilator?
Rule: "proved" requires a paper proof whose steps are exact algebra, together with an independent exhaustive check on the smallest layouts (control C2 below). "Fails" requires an explicit counterexample. A proof for prime $q$ only is stated as such, and composite $q$ is out of scope (Main §3.2 Remark). If N1 fails, stop at N1 and record the counterexample.

**N2. Native horizons.**
Question: for which horizons and layouts is $A_t=(M^t)_{OO}$ symplectic under the free native update, with no switching? Candidate sketch: $t=1$ gives $A_1=\begin{pmatrix}0&I\\-I&L_{OO}\end{pmatrix}$, which is symplectic, and later horizons are generically not symplectic. This is to be decided, not assumed.
Rule:
- "sourced natively on class $K$" if symplecticity is proved for a nonempty class $K$ of horizons and layouts from ledger items alone.
- "conditional on chosen item $X$" if isotropy beyond $t=1$ requires terminal decoupling or switching. The chosen item is named.
- "one-tick only" if $t=1$ is the only native horizon. Proceed to N3 with that scope.

The classification uses Main's ledger directly, not R-SEL D1. A favourable outcome is pressure-tested at this node: the observer's retention across ticks is included in $A_t$, the unknown contributions of every other neighbour are kept in $E$, and the measure is applied on a finite ball. Any idealization the proof needs is listed as chosen.

**N3. Operational purity with probabilistic marginals.**
Question: on a layout supplied by N2, is there a joint preparation of two regions $A,B$, obtained by conditioning the selected measure on ready-observer configurations, that is extreme in the joint operational quotient while its $A$-marginal is non-extreme in $A$'s quotient? Both quotients are taken with respect to the native effect class, meaning effects realized by the same kind of ready-observer contact, closed under the coarse-grainings the menu supplies. They are not taken with respect to $\mathrm{Fun}(X)$.
Rule:
- "PJM exists natively" requires an exhibited instance with extremality certified exactly: a rational linear program or a combinatorial certificate, with the controls green.
- "excluded in class" requires an exhaustive enumeration over the stated class with no instance.
- Either verdict is stated only for the enumerated class: one-dimensional rings with $L\le 6$ sites, $q\in\{2,3\}$, horizons $t\le 3$, and $|O|\le 2$ per observer.
- Mixing closure (P-a) is scored separately: with and without convex closure of the admitted preparations.

Needs separately authorized computation. If N2 returns "conditional", N3 runs under the named chosen item and its verdict carries it.

**N4. Reversible transformations on the PJM fragment.**
Runs only if N3 finds PJM.
- (a) Which operationally reversible maps of the fragment (affine bijections of the state space whose inverse is also available) are induced by native evolution, or by additive setting offsets, at horizons where the fragment decouples?
- (b) Do they act transitively on the fragment's pure states (MM 4 in finite form)?
- (c) Do they connect every two PJM states with the same $A$-marginal by a map acting on $B$ alone (essential uniqueness in finite form)?

Rule: for each of (a)–(c), "holds" requires a proof or an exhaustive exact check on the N3 class, "fails" requires a counterexample, and otherwise the answer is "open". (c) is scored only on the whole same-partner fibre, following the H-OBS Lane 3 review condition.

**N5. Relation to Proposition P.**
Question: given N3's verdict, which of (P-a)–(P-d) fails for the native fragment? Is purification of the admitted, possibly non-convex, preparations distinct from CDP purification of their convex hull?
Rule: each hypothesis is classed "holds", "fails" (with the reason) or "undecided" by a paper argument on the N3 fragment.

**Answer to the motivating question.** This is assembled from N1–N5 without further computation. It states:
- whether PJM arises from reversible native dynamics;
- what makes the preparation operationally pure: the coset structure and the effect class;
- whether the marginal randomness is ignorance of the initial configuration that the observer cannot resolve (the hidden-information-recovery side of #1758 Q2), as the deterministic-channel consequence requires on a classical carrier.

## 6. Controls for any later computation (§A.21)

- **C1.** Full classical access (both slices, retained history) on the same layouts. It must give a simplex fragment, consistent with Theorem S, and no PJM. A failure voids N3.
- **C2.** The N1 identity is checked by direct enumeration of the conditioned laws, not by evaluating its right-hand side. The control must not reproduce the formula being tested.
- **C3.** Countercontrol: a non-symmetric coupling $F\ne F^{\mathsf T}$, where the step is not symplectic. Isotropy conclusions drawn from the identity must fail there, or the check is vacuous.
- **C4.** Positive control: the two-bit epistricted model CC4 (MR★). It must reproduce its six single-bit pure states and a correlated pure two-bit state with uniform marginals under the N3 code.
- **C5.** Exact arithmetic throughout ($\mathbb Z_q$ and rationals). Floating-point output certifies no extremality, rank or zero.

## 7. Evidence layers expected

- N1, N2 and N5: exact algebra on paper, [A] until independently reviewed.
- N3 and N4: exhaustive finite computation under exact arithmetic. Each verdict is scoped to its class.
- Comparators: the Catani et al. (2023) and Spekkens (arXiv:1409.5041) statements as read in MR-1 and MECH-1, used as recorded there.

No Lean module is planned. No numerical evidence is used for any verdict.

## 8. Stop rule and size

- Stop at the first node whose verdict removes the premise of the next: N1 fails; N2 gives no isotropic horizon even with chosen items named; N3 excludes PJM in its class.
- Size: one paper report covering N1, N2 and N5, and one bounded computation for N3 and N4 within the class of N3. Total enumeration is under $3^{12}$ configurations per layout.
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
