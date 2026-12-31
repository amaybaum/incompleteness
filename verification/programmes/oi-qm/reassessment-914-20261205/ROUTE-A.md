# Route A: the uniformity obstacle under symmetric counting

**Standing.** Paper-only Route A assessment. Owner authorization (`amaybaum`, #914 comment 7438942660, 2026-12-05): "A bounded paper-only Route A assessment of the uniformity obstacle, including finite fibres, coarse-grained cells and finite-stage limits, without adopting P-A." and "No new physical premises, computational experiments or manuscript changes are authorized. Use minimum-sufficient verification." P-A is not adopted: every statement below about "the counting law" is a mathematical statement about what counting would deliver if it were the law; whether it is the law is P-A, which stays an open owner question. No premise is adopted; where a step needs one it is named and the branch stops. No computation was run. The record is model-written; one independent non-author review is recorded in §7. Physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** #914. Decides whether the uniformity obstacle recorded for candidate A is a general barrier to symmetric counting producing non-flat, in particular Born-type, record laws, or a consequence of its three hypotheses; and, for each exit, what would have to be derived. It decides no P1′ obligation.

**Sources** (cited `[label]:line`, meaning `path@sha:line`).
- [S0] `verification/programmes/oi-qm/reassessment-914-20261205/STAGE0.md@b451d0050c695435334a8c2009ae2f3fe94bd034` (off `main`).
- [PROP] `verification/programmes/oi-qm/reassessment-914-20261205/P1P2-PROPOSAL.md@b451d0050c695435334a8c2009ae2f3fe94bd034` (off `main`).
- [BSEL] `verification/programmes/oi-qm/born/bornsel-screen-1059-20261205/BLOCKER.md@e16b739855f62f98dcb6def66331fbe19a5f6abf` (off `main`; N1–N4 hand-argued, unreviewed; used as context, not premise).
- [MAIN] `papers/Main.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (`main`).
- [AG] `AGENTS.md@47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`, §A.29 (:21–61), §A.31 (:472–).
- External literature is cited by bibliographic reference only; nothing external is used as a premise of an OI claim.

***

## 0. Frame and productivity test

**Frame** ([S0]:28; [BSEL]:43–50). Record of an attempt: `D_c = R∘Φ` on the fibre `K_c`; under counting, `P(r|c) = |D_c^{-1}(r)|/|K_c|`. The obstacle ([S0]:63): under A5 (linearity, [MAIN]:370), `R` affine over `ℤ_q` and `K_c` a coset, the pushforward is uniform on an affine coset. "Born-type" means condition 5 ([PROP]:58): the law depends on the controlled preparation as the quadratic form does, derived. Quantum data enter below only as a diagnostic of what condition 5 asks; no candidate is defined from them (conditions 1–3, [PROP]:54–56).

**Productivity test (§A.31, fixed before node 1).** A node is a gem iff it yields a fact strictly stronger than a restatement of [S0]:63 and either constrains Route A or exposes a hidden assumption. Otherwise it is recorded as coherence only.

***

## 1. Finite fibres

### Node 1.1 — Closure of the affine class [derivation on paper; exact algebra]

Let the carrier relevant to a read be a finite abelian group `G` (the dependency cone of a finite read on `ℤ_q`-valued sites; on an infinite carrier the read depends on finitely many coordinates, so the same finite quotient applies). Call an event *affine* if it is a coset of a subgroup of `G`.

**Lemma C.** (i) Affine images and affine preimages of cosets are cosets or empty; intersections of cosets are cosets or empty. (ii) If `D: K → ℤ_q^k` is affine on a coset `K = k_0 + H`, then `D(k_0+h) = D(k_0) + L h` with `L` a homomorphism, every non-empty fibre is a coset of `ker L ∩ H`, and the counting pushforward is uniform on `D(k_0) + L(H)`.
*Proof.* Standard group theory: `L(h) = L(h')` iff `h − h' ∈ ker L`, so non-empty fibres have equal size `|ker L ∩ H|`. ∎

**Consequence.** The obstacle is not confined to one step. Under A5, every map in the chain — update, setting interventions produced by the same linear dynamics, readout — is affine; every controlled event that fixes values on a window is a coset; Lemma C(i) keeps every composite event a coset. So counting at every stage yields flat laws on cosets, with probabilities in `{0} ∪ {1/|L(H)|}`; for prime `q`, `|L(H)| = q^j`. Varying the controlled values translates the support; varying the window changes `L(H)`. No other dependence on `c` exists.

**Structural note [sketch; no formal map constructed].** In the phase-space form of ledger item (xiii) ([MAIN]:740), one step is `M = [[0, I], [−I, F]]`, and `MᵀJM = [[0, I], [−I, F − Fᵀ]]` with `J = [[0, I], [−I, 0]]`, so the linear update is symplectic exactly when `F` is symmetric (exact algebra, checked here by hand). Flat-on-coset laws under symplectic affine dynamics are the algebra of the stabilizer formalism; Main's own quantum-side instance is the uniform Weyl-group mixture of Lemma 2 ([MAIN]:308–312). For odd `q`, a positive phase-space law whose affine-line marginals reproduce a pure state's Pauli statistics exists only for stabilizer states, and is then uniform on a Lagrangian coset (discrete Hudson theorem: D. Gross, J. Math. Phys. 47, 122107 (2006); line sums determine the discrete Wigner function, W. Wootters, Ann. Phys. 176, 1 (1987)). Under the bridge rule this is a parallel, not an identification: the ledger's readout and fibre structure is not shown to be that of the Weyl phase space, and `q = 2`, the instance Main uses, is outside Gross's theorem.

*Verdict (1.1):* **gem (NEW, constraining).** On the stated class the obstacle is exact, closed under composition, and holds for every finite chain of ledger stages; its reach is stabilizer-type flat statistics.

### Node 1.2 — Counting in general: no barrier to non-flatness; a barrier to exact Born values [derivation on paper]

(i) For any finite `K` and any law with probabilities in `(1/|K|)ℤ`, some `D: K → alphabet` realises it as a counting pushforward (partition `K` into blocks of the required sizes). Counting therefore constrains record laws only to rationality with denominator `|K_c|` ([PROP]:31 states the qualitative point).

(ii) Hence on any fixed finite fibre a Born value that is irrational, such as `cos²(π/8) = (2+√2)/4`, is never exact. Independently, Main's classical-dimension obstruction ([MAIN]:572) excludes any fixed finite realization reproducing all qubit prepare–measure behaviours exactly; counting models are a special case.

*Verdict (1.2):* **gem (constraining).** The barrier for Born-type laws is not flatness and not symmetry: non-flatness is available for any non-affine `D_c`. Where the required family of preparations includes an irrational Born value, or covers all qubit prepare–measure behaviours (the case of [MAIN]:572), exact Born-type dependence is impossible at any fixed finite stage, and condition 5 for Route A can then only be met in a limit (node 3). A finite family with rational values is not excluded: any fixed finite table is realizable ([MAIN]:572). The remaining question at finite stages is what fixes the non-affine element without target data (condition 1).

### Node 1.3 — Exit (a): `R = g∘(affine)`, `g` non-injective and non-affine [derivation on paper; premise point identified]

With `K_c` a coset and the pre-map affine, the affine stage gives a uniform law on a coset `a + L(H)` (Lemma C); then `P(r|c) = |g^{-1}(r) ∩ (a + L(H))| / |L(H)|`. Every rational law with denominator `|L(H)|` is reachable by choice of `g` (node 1.2(i)), and the dependence on `c` (through `a` and `L(H)`) is whatever `g`'s level sets make it. All law-shape content then sits in `g`.

*What could fix `g` from the dynamics or embedding.* Three sources were checked.
- The apparatus specification: [S0]:30 records that no result derives `R` from the ledger and embedding; choosing `g` so that preimage fractions match quadratic dependence is the condition-1 violation [PROP]:54 names.
- The ledger dynamics: under A5 the dynamics is affine and supplies no non-affine `g`; a non-affine `g` arising from the dynamics needs a non-linear update, which is exit (c).
- The observer's embedding (finite capacity (xv), [MAIN]:740): it gives a finite visible alphabet (Lemma 1) but no partition; the partition is a realization datum ([MAIN]:60, 86), and no criterion in the corpus selects it (compare (viii)'s open identification, [MAIN]:740). Node 2 takes this source up.

*Verdict (1.3):* **exit open; burden named.** Required: a derivation, from the dynamics and the embedding and fixed before comparison, of a non-affine `g` whose preimage fractions vary with `c` as condition 5 requires. Nothing in the corpus supplies it. **Coherence** beyond [S0]:63, except for the point that `g` absorbs all law-shape content.

### Node 1.4 — Exit (b): `K_c` not a coset

Under Lemma C(i) a non-coset `K_c` cannot arise from value-fixing controls and affine stages. The ledger allows three sources.

**(b1) Set-valued control.** `c` fixes the window only to a set `S_c` of window configurations (the controller resolves less than the full window state). Then `K_c` is a union of cosets and, with affine downstream maps, the record law is `(a_#u_{S_c}) ∗ u_{L(H)}`: the pushforward of the uniform law on `S_c`, smeared over `L(H)` [derivation on paper]. The non-flatness is inherited from the shape of `S_c`. If `S_c` itself results from earlier affine stages starting from a coset, it is a coset (Lemma C) and the law is flat again. A non-coset `S_c` therefore requires a non-affine primitive: either the controller's own coarse resolution (node 2) or a non-linear stage (exit (c)). This is the record-map counterpart of the inheritance structure of [BSEL]:67–73 (N4) and X10–X11. *Verdict:* **reduces** to node 2 or exit (c).

**(b2) Shell conditioning.** Main states that the exact linear rule conserves a quadratic invariant for every symmetric translation-invariant coupling ([MAIN]:740, citing [SM §4.2]). Counting on `{E = e} ∩ (window coset)` is the microcanonical restriction. Two points:
- *Premise.* `E` is a global quantity and not an observer's record. Conditioning on it is neither posit (iv) as stated ("compatible with the observer's records", [MAIN]:740) nor P-A, which conditions on `c` alone ([S0]:61). It would be a further premise, **P-E** (attempts drawn uniformly from an energy shell intersected with the controlled event). Recorded; **stop**; not adopted.
- *What it would deliver, granting P-E* [derivation on paper from standard results, odd prime `q`]. A record fibre is a quadric `Q(y) = b` on an affine slice. After completing the square on the slice, `b` becomes `b′(r, c)`, a quadratic polynomial in the slice offset. For a non-degenerate restriction in `m` variables (Lidl–Niederreiter, *Finite Fields*, Thms 6.26–6.27) the count is `q^{m−1} + q^{(m−1)/2} η((−1)^{(m−1)/2} b′ Δ)` for odd `m`, and `q^{m−1} + ν(b′) q^{(m−2)/2} η((−1)^{m/2} Δ)` for even `m`, where `η` is the quadratic character, `Δ` the discriminant, `ν(0) = q−1` and `ν(b′) = −1` otherwise. A quadratic form in the preparation and record parameters thus enters, but only through `η(b′)` or `[b′ = 0]`, a sign pattern, at relative size `q^{−(m−1)/2}` for odd `m`; for even `m` the relative size is about `q^{−m/2}` when `b′ ≠ 0` and about `q^{−(m−2)/2}` when `b′ = 0`. In both cases it vanishes as the number `m` of free hidden coordinates in the cone grows.
- *Skepticism (favourable branch).* The appearance of "a quadratic form in `c`" is not condition 5: the dependence is a quadratic-residue pattern, not a smooth function of a preparation parameter. It is exponentially small on the fibres of a dependency cone, and it rests on P-E. Whether a given cone's restricted form is non-degenerate, and what its rank is, would need a computation (rank and discriminant of `E` restricted to the slice, for the reference rule on a stated cone). It is listed, not run.

*Verdict (b2):* **gem (constraining, conditional on P-E).** Shell counting breaks the coset hypothesis but gives a flat law plus a vanishing character correction (relative size `q^{−(m−1)/2}` for odd `m`, about `q^{−(m−2)/2}` for even `m` with `b′ = 0`), not Born-type dependence.

**(b3) Non-affine setting interventions.** The setting maps `u^A_a` of the Bell analysis ([MAIN]:377) are arbitrary maps on a window. If they are produced by the ledger's own linear dynamics, they are affine. If they are not, they are an external non-ledger element, which belongs to exit (a)'s condition-1 freedom, or a non-linear update, which is exit (c). *Verdict:* **reduces.**

### Node 1.5 — Exit (c): non-linear H-Bell branch [stop]

The preparation-indexed adjacency is "not linear" ([MAIN]:428). It defeats Lemma C because `Φ` is not affine. Whether building it changes A5's scope is the stop of [PROP]:46. *Verdict:* **stop**; no analysis is made here. Required: the H-Bell update specified first, then a derivation of its preimage fractions; A5 scope is an owner question.

***

## 2. Coarse-grained cells

### Node 2.1 — Cells from the corpus's own partition [derivation on paper]

The partitions used in Main's quantum-side results are site-region partitions: the visible sector is "the sites of a region `R ⊆ Λ`" ([MAIN]:300–312, Lemmas 1–2). Their cells are preimages of a coordinate projection, hence cosets. Counting on such a cell, followed by affine dynamics and a site readout, is Lemma C again: flat. This is the same algebra that gives the uniform Weyl mixture of [MAIN]:308–312. *Verdict:* **obstacle persists** for every partition the corpus uses. **Gem (POSITIVE):** the obstacle parallels the algebra of Lemma 2, Main's flat channel normal form (sketch; no formal map), and is not an artefact of candidate A's wording.

### Node 2.2 — Non-affine cells [derivation on paper]

Cells that are not cosets — Hamming-weight classes ("`w` of `n` sites excited"), thresholds of `ℤ_q`-valued sums, majority — give non-flat counting laws at once. For example, counting on the weight-`w` cell with a single-site readout gives `P(1) = w/n` [exact]. Two pressure tests:
- *Where the law comes from.* `w/n` is the cell's label. The law is inherited from the preparation cell, as in (b1); its dependence on `c` is whatever the cell family encodes.
- *Selection.* Nothing in the corpus selects a weight or threshold partition over a site partition: the partition is a realization datum ([MAIN]:60, 86), and finite capacity (xv) fixes only the number of cells, not their shape. Picking the cell family to obtain quadratic dependence violates condition 1.

*Verdict (2.2):* **exit open; burden named**, the same as exit (a). Required: a derivation, from the observer's embedding, of the partition shape — not only its size — fixed before comparison. **Coherence:** non-flatness from non-affine cells is immediate and carries no Born-type content by itself.

***

## 3. Finite-stage limits

Limits are taken over sequences of finite fibres `K^{(N)}`, with `P_N(r|c)` the counting law at stage `N`. Normalized uniform measure on a countable set is not used.

### Node 3.1 — Affine class, fixed alphabet [derivation on paper]

With a fixed finite record alphabet `ℤ_q^k`, every `P_N` lies in the finite set of uniform laws on cosets of subgroups of `ℤ_q^k` (Lemma C). A convergent sequence in a finite set is eventually constant, so every limit is flat on a coset. *Verdict:* **obstacle persists** in every such limit (exact).

### Node 3.2 — Growing alphabet and threshold readouts [derivation on paper, with standard results]

Non-flat limits need a readout that becomes non-affine in the limit: a threshold or interval readout of a rescaled `ℤ_q`- or `ℤ`-valued quantity as `q → ∞` or the cone grows. Two regimes:
- *High effective dimension [sketch].* For readouts that are Lipschitz in the rescaled coordinates, concentration of measure pushes counting laws on fibres of growing dimension towards degenerate limits, or towards Gaussian-threshold (error-function) laws for linear statistics (central limit). Neither is quadratic in a preparation parameter. For example, the projection of the uniform law on `S^{d−1}` onto a line has density `∝ (1 − z²)^{(d−3)/2}`, which concentrates as `d` grows.
- *Effective dimension 3.* For `d = 3` that density is flat (Archimedes' hat-box theorem). With `λ` uniform on `S²`, the readout `r = sign((λ + n)·m)` gives `P(+) = (1 + n·m)/2 = cos²(θ/2)`, the single-qubit Born law. Integer points on large 2-spheres equidistribute along admissible radii (squared radius `n ≢ 0, 4, 7 mod 8`, with the square-free restriction of the original result; W. Duke, Invent. Math. 92, 73 (1988)), so finite-stage counting on integer sphere shells converges to this law.

**Skepticism (most favourable branch).**
- *Condition 1.* The construction fixes three things to fit the target: the hidden dimension `d = 3`, a measurement-dependent threshold that also carries the preparation vector `n`, and an `SO(3)`-invariant hidden sphere. Single-qubit hidden-variable models of this kind go back to J. S. Bell, Rev. Mod. Phys. 38, 447 (1966) and S. Kochen and E. Specker, J. Math. Mech. 17, 59 (1967), which were built to reproduce the target. Nothing in the ledger selects them.
- *Carrier.* The ledger carrier is `ℤ_q`-valued, has no order and has no `SO(3)`-invariant sphere. Its quadric shells over `𝔽_q` give node 1.4(b2)'s near-flat counts, not Archimedes. An integer-valued carrier with a Euclidean shell would be a Layer-0 change ([AG]:32–44).
- *Dimension.* The read's dependency cone has many hidden coordinates. Effective dimension 3 would have to be derived, for example from a three-dimensional conserved structure of the readout-relevant variables. No such derivation exists in the corpus.
- *Scope.* The construction is single-system. Bell's theorem and Kochen–Specker contextuality block its direct extension to composites and to `d ≥ 3` ([MAIN]:584), so obligation (c) would fail without further structure.

*Verdict (3.2):* **gem (NEW, constraining).** The one construction exhibited needs a hidden dimension, a rotation-invariant measure and a preparation-carrying threshold, all target-fitted; no derivation selects any limiting geometry. In dimension `d`, a cap threshold `t(n·m)` whose cap measure equals `(1 + n·m)/2` reproduces the same law; Archimedes' theorem only makes the threshold linear in `d = 3`. The `ℤ_q` ledger carrier supplies none of these ingredients. The exponent question O1 ([BSEL]:31, 103; [MAIN]:290, 568) stays open: the limit law is quadratic in amplitudes only under the further identification of `θ` with a Bloch angle, which counting does not supply.

***

## 4. Summary

| Node | Result | Support | Hypotheses | Premise or stop |
|---|---|---|---|---|
| 1.1 | Affine class closed; counting gives flat coset laws at every stage (stabilizer-type reach) | derivation on paper (exact); stabilizer parallel a sketch | A5, affine `R`, coset controls | counting itself conditional on P-A (not adopted) |
| 1.2 | Counting forces only rationality; exact Born is impossible on any fixed fibre | derivation on paper; [MAIN]:572 | finite `K_c` | — |
| 1.3 (a) | All law shape sits in `g`; `g` is fixed by nothing in the corpus | derivation on paper | affine pre-map | condition-1 freedom ([S0]:30) |
| 1.4 (b1) | Set-valued control: law inherited from `S_c`; reduces | derivation on paper | affine downstream | reduces to node 2 or (c) |
| 1.4 (b2) | Shell counting: flat plus a quadratic-character correction of relative size `q^{−(m−1)/2}` (odd `m`), about `q^{−(m−2)/2}` (even `m`, `b′ = 0`) | derivation from standard results | odd prime `q`; non-degenerate restriction | **P-E** (stop); rank/discriminant computation listed, not run |
| 1.4 (b3) | Non-affine interventions reduce to (a) or (c) | derivation on paper | — | — |
| 1.5 (c) | H-Bell non-linear | — | — | **stop** (A5 scope) |
| 2.1 | Site-region cells are cosets; obstacle persists | derivation on paper | Main's partitions | — |
| 2.2 | Non-affine cells: non-flat, inherited; shape unselected | derivation on paper | — | condition-1 freedom |
| 3.1 | Fixed-alphabet limits stay flat | derivation on paper (exact) | affine class | — |
| 3.2 | The one Born-type limit exhibited needs a hidden dimension, a rotation-invariant measure and a preparation-carrying threshold, all target-fitted; no derivation selects any limiting geometry | derivation on paper plus literature; high-dimension bullet and reduction a sketch | real or integer carrier | condition 1; Layer-0 carrier change |

***

## 5. Verdict

**OBSTACLE SPECIFIC**, with the following qualification. On the stated class (A5; affine readout; controls and partitions that are cosets, including every site-region partition the corpus uses) the obstacle is exact, closed under composition, and survives coarse-graining and fixed-alphabet limits (nodes 1.1, 2.1, 3.1). Outside it, symmetric counting produces non-flat laws freely (node 1.2): flatness is not a general barrier. Born-type dependence is not reached on any exit without a premise or a target-fitted choice. Where the family includes an irrational Born value or covers all qubit prepare–measure behaviours ([MAIN]:572), it is impossible exactly on fixed fibres (node 1.2) and can then arise only in a limit (node 3.2); a finite family with rational values is not excluded.

**Exits that remain open, with what would have to be derived:**
1. **Readout or partition shape** (exits (a), 2.2; (b1) reduces here). A derivation from the dynamics and the observer's embedding, fixed before comparison, of a non-affine readout or cell family. To serve condition 5 it would also have to yield, in a limit, a derived geometry for the readout-relevant variables (a hidden dimension, an invariant measure and thresholds fixed by the measurement setting alone) whose cap measures give the required dependence; the one construction exhibited (node 3.2) fixes all three to fit the target.
2. **Shell conditioning** (b2). It needs premise P-E. Even granting P-E it gives only vanishing quadratic-character corrections; it is open only as a non-flatness exit, not as a Born exit.
3. **Non-linear update** (c). Stops at the A5 scope question ([PROP]:46). Required: H-Bell specified, then its preimage fractions derived.

O1 remains open in every case.

## 6. Owner questions

1. Is the derivation of the observer's readout or partition shape from the embedding (exit 1, the shared condition-1 item of [S0]:30) to be opened as its own accountable question? On this analysis it is where Route A's burden now lies.
2. Should P-E be recorded as a named hypothesis under "Introduce, then challenge" ([AG]:45–61), or set aside? Node 1.4(b2) indicates that it would not deliver condition 5.
3. Is the rank/discriminant computation listed under (b2) wanted? It needs its own approval and is not required for the verdict.

***

## 7. Review

One independent non-author review of this record at `0864b33d3d110939b745e11a4fef9c7c4eab5e16` returned CONFIRMED WITH CORRECTIONS. This revision applies its findings A1–A5: node 3.2's construction stated as sufficient, not necessary, with no dimension-3 requirement, and the high-dimension bullet labelled a sketch (A1); the finite-stage impossibility restricted to families with an irrational Born value or covering all qubit prepare–measure behaviours (A2); node 2.1's relation to Lemma 2 stated as a parallel (A3); the shell-correction size stated for odd and even `m` (A4); the setting-map citation and the admissible radii of Duke's result (A5).
