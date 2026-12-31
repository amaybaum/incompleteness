# Route B: conservation laws and boundary conditions as physical selection

**Standing.** Paper-only Route B investigation under #914. Owner authorization: `amaybaum`, #914 comment 7438942660 (2026-12-05): "A bounded paper-only Route B investigation of physical selection, screened against X1–X13, prioritizing conservation laws and boundary conditions." and "No new physical premises, computational experiments or manuscript changes are authorized. Use minimum-sufficient verification." No computation, no Lean, no manuscript, ledger or registry change. No premise is proposed for adoption or adopted; a candidate that needs one is recorded as conditional and stops (§A.50 item 6). This record is model-written; one independent non-author review is recorded in §6. Arguments marked [here] are argued by hand in this record. A pass would not establish the Born rule. Physical measurement sourcing remains NOT PASSED.

**Goal link (§A.47).** #914. This unit decides whether the substratum's conservation laws or physically fixed boundary conditions supply the missing Route B principle of Stage 0, and, if not, how that principle is to be stated more precisely. It decides no P1′ obligation.

**Sources.**
- [S0] `verification/programmes/oi-qm/reassessment-914-20261205/STAGE0.md` @ `b451d0050c695435334a8c2009ae2f3fe94bd034` (branch `research/reassessment-914-20261205`; off `main`).
- [PROP] `verification/programmes/oi-qm/reassessment-914-20261205/P1P2-PROPOSAL.md` @ `b451d0050c695435334a8c2009ae2f3fe94bd034` (off `main`).
- [BSEL] `verification/programmes/oi-qm/born/bornsel-screen-1059-20261205/BLOCKER.md` @ `e16b739855f62f98dcb6def66331fbe19a5f6abf` (branch `research/bornsel-plan-1059-20261205`; off `main`; N1–N4 argued by hand and unreviewed). Used as a screen and as context, not as a premise ([PROP]:9).
- [MAIN] `papers/Main.md` @ `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2` (`main`).
- [SM] `papers/SM.md` @ `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`.
- [SUB] `papers/Substratum.md` @ `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`.
- [GR] `papers/GR.md` @ `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`.
- [AG] `AGENTS.md` @ `47d61016fe1b9ba9d3b73f5f3ebfeab7f23af2f2`, §A.29 (lines 21–61), §A.31 (from line 472).

**Outcome labels.** As [S0]:7–13: pass, violation, conditional on a named premise, gap; and **rejected (reduces to Xk)** under N0(ii) ([BSEL]:37–41; [PROP]:66).

***

## 0. Target, fixed before N1

The missing Route B principle as [S0]:87, 131 states it, in N2/N3 terms ([BSEL]:53–65): a physical principle, not stated in terms of target weights and acting at the preparation's source, that restricts the hidden-resource laws an embedded attempt carries on the read's dependency cone to a class `𝒞_c` that

- (T1) excludes every point mass on `K_c`;
- (T2) contains no complete family of size-`m` flat laws for any `m < |K_c|` (N2);
- (T3) has convex hull not containing `u_{K_c}` (N3).

A record law is `(D_c)_#μ` with `D_c = R∘φ^t` on `K_c` ([S0]:28; [BSEL]:43–51). Deterministic maps send point masses to point masses ([S0]:79).

**Productivity test (§A.31, fixed before N1).** A node is a gem only if it yields a fact strictly stronger than "conservation/boundary data are part of the dynamics or of `c`" and either meets (T1)–(T3) or exposes a hidden assumption in the target. A node favourable to the framework is pressure-tested before acceptance.

**Preliminary lemma L0 (support restrictions keep point masses) [here, derivation].** Call a class *support-defined* if it is `{μ : supp μ ⊆ A}` for some set `A`, or a union or intersection of such classes. Every support-defined class contains `δ_x` for every `x ∈ A`. Its cone marginal conditioned on `K_c` therefore contains `δ_k` for every `k` in the projection of `A` onto `K_c`. So a support-defined class never meets (T1) unless it carries no law on `K_c`. *Proof:* `δ_x` has support `{x} ⊆ A`, and the marginal of a point mass is a point mass. This is the static form of [S0]:79.

***

## 1. Conservation laws (priority 1)

### Node C1. Which conserved quantities the substratum has

**Result.** The corpus states the following.

1. **No conservation law is a ledger posit.** The ledger contains information conservation (bijectivity, item (iii), or REV) ([MAIN]:740; [MAIN]:66). It contains the second-order update form (xiii) and composition (xvi). Item (xii), background independence, "imposes no restriction on such a rule" ([MAIN]:740), so it supplies no conserved gauge charge as a posit.
2. **Exact linear rule (A5), on the torus.** For symmetric `A`, `F(u,v) = (v, Av − u)` conserves `E(u,v) = u·u + v·v − u·Av`. For translation-invariant `A` it also conserves `Q_B` for every symmetric translation-invariant `B` and `P_C` for every antisymmetric translation-invariant `C`. All of these hold modulo `q`, and for local `B`, `C` they are sums of local densities ([SM]:296; restated at [SUB]:135; recorded in ledger item (v), [MAIN]:740). At prime `q ∤ L` the largest energy shell splits into exponentially many cycles ([SM]:296; [SM]:294).
3. **Rounded rule.** In the computed instances it has no nonconstant polynomial invariant of degree at most two ([SM]:292). Its conservation content is therefore not fixed by the ledger. It depends on which `F` of (xiii) is selected.
4. **Real lift.** `E` is positive definite only for `|α| < 1/d` ([SM]:292). The corpus records that no positive-definite real conserved energy is supplied for the stationary-law question ([SM]:292).
5. **Generic content.** On a finite representative, `φ` is a bijection of finite order ([MAIN]:60). Its complete conserved quantity is therefore the cycle label: every conserved function is a function of the cycle [here, derivation].
6. **Uses of conservation in companions.** GR's horizon temperature restricts to "a conserved energy shell" and applies *uniform counting* on it, under H-count ([GR]:58). SM Theorem 22 and its remark state that energy conservation does not establish C2 ([SM]:1376–1380). Charges such as B, L and S appear only as accidental global symmetries of the *emergent* theory ([SM]:587), not as substratum quantities.
7. **No superselection statement** about the substratum appears in `papers/` ([GR]:292 and [MAIN]:602 concern the emergent algebra).

**Support.** Citation, plus derivation for item 5. **Hypotheses.** Items 2 and 5 hold on a finite torus or a finite representative. On an infinite carrier, only the local densities and their continuity are meaningful. **Verdict.** The conserved quantities available are the cycle label (generic) and the `E`, `Q_B`, `P_C` family (A5 instance). Node closed.

### Node C2. Can conservation act "at the source"? Three readings

A conservation law `I∘φ = I` constrains a law only through `I`. The ways it can enter the eligible class are these.

**C2(a) Support reading: superselection to a level set.** Suppose the source law is confined to a level set `{I = I_0}` (or to a single cycle). Then `𝒞_c` is support-defined. By L0 it contains every point mass on the projection of that set onto `K_c`.

- *Result [here, derivation].* Conservation at most shrinks `K_c` to `K_c ∩ π_cone{I = I_0}`. Within that set every point mass remains, so (T1) fails. N2 with `m = 1`, applied on the shrunken fibre, gives a common law only if `D_c` is constant there.
- *Sharper result for `E` [here, derivation, exact linear rule, torus].* The shrinkage is in fact empty. Take four sites `S` far from the cone, with `u = 0` on `S ∪ N(S)`. Then `E = E_0 + Σ_{j∈S} v_j²`, where `E_0` does not depend on `v_S`. By Lagrange's four-square theorem this sum takes every residue mod `q`. So every cone configuration extends to every value of `E`, and `π_cone{E = E_0} = ` all cone configurations.
- *Hypotheses.* The torus leaves at least `|S ∪ N(S)|` sites outside the cone. Zero diagonal of `A` and pairwise non-adjacency of `S` are not used: `u_S = 0` removes those terms.
- *Not decided here.* Whether the joint level set of the whole `Q_B`, `P_C` family projects onto the cone surjectively. This is a gap; deciding it on instances would need computation (not authorized; named as K-C below). It does not affect the verdict, because L0 keeps point masses in either case.
- *If the level value is controlled.* When `I_0` is part of the controlled setting or of an accessible record, the restriction is conditioning on an event. That is X6, which removes law dependence only for observables the event determines ([BSEL]:24).
- *Outcome:* **rejected (reduces to X6)** when the level value is controlled. Otherwise **violation of (T1)** by L0: a support restriction cannot exclude point masses.

**C2(b) Law reading: a prescribed law `ν` of the conserved quantity.** Take `𝒞_c = {μ : I_#μ = ν}` with `ν` non-degenerate. This excludes global point masses, which is the favourable branch, so it is pressure-tested here.

- *Result [here, derivation].* The class equals the set of mixtures `Σ_e ν(e) μ_e`, with each `μ_e` an arbitrary law on `{I = e}`. Each slice is support-defined, so by L0 each `μ_e` may be a point mass.
- Varying one slice while holding the others fixed changes the record law by `ν(e)[(D_c)_#μ_e − (D_c)_#μ′_e]`. By N2 (`m = 1`) on each slice, a common law requires `D_c` to be constant on each `K_c ∩ π_cone{I = e}` with `ν(e) > 0`.
- The record is then a function of the conserved charge, and `P(r | c) = ν(I ∈ D_c^{-1}(r))`. The probability is the law of the charge at the source.
- (T1) still fails on the cone. (T3) is not triggered: the hull contains `Σ ν(e) u_{slice}`, not `u_{K_c}` unless `ν` is the counting weight.
- What remains is that the selection has moved to `ν`. Either `ν` is the preparation's law of a source variable, inherited as in X10 and X11 ([BSEL]:28–29). Or `ν` is drawn fresh per attempt, which is X5 with H-IND ([BSEL]:23). If `ν` is chosen so that `P(r | c)` matches the quadratic form, it violates condition 3 or condition 2 ([PROP]:55–56).
- By C2(a), `E` can take any value outside a small cone, so `D_c` being constant on `E`-slices of `K_c` already requires `D_c` constant on `K_c`.
- *Outcome:* **rejected (reduces to X10/X11)**, or **X5** for fresh `ν`. The pressure test removes the apparent gain: the exclusion is global, not on `K_c`.

**C2(c) Invariant-law reading: the microcanonical shell.** Take the law to be uniform on a conserved shell, or invariant on it.

- *Result.* Uniform on the shell is the counting law conditioned on `I`: posit (iv) on a shell. That is X3/X4 and, beyond the finite representative, P-A ([S0]:61). GR's Gibbs marginal is exactly this, under H-count ([GR]:58).
- An invariant law on a split shell is a mixture of cycle-uniform laws with a free cycle weight. That is X1 (invariance constrains and does not select unless `φ` is transitive, [BSEL]:19). The cycle a single history occupies is a datum, which is X2 ([BSEL]:20).
- The splitting of shells into exponentially many cycles ([SM]:296) *enlarges* this freedom.
- *Outcome:* **rejected (reduces to X1/X2/X3–X4)**. It is a Route A item, not Route B, since it is permutation-symmetric within the shell (N3).

**Node C2 verdict.** Conservation is a property of `φ`. At the source it acts only as a support restriction, as a prescribed charge law, or as invariance. None meets (T1). Conservation at most shrinks `K_c` to a level-set projection, and for `E` on the exact rule not even that. **Support:** derivation (L0, C2(a)–(c)), including a complete derivation of the four-squares surjectivity for `E` on the torus. **Outcome: no candidate; reductions to X6, X10/X11, X5, X1/X2/X3–X4.**

### Node C3. Local conservation on the dependency cone

On an infinite carrier, or a large torus, the relevant object is the energy in the backward cone at the source time. It is not conserved: it flows across the cone's boundary.

- *Result [here, sketch].* A continuity equation relates the cone's content to fluxes through its boundary, and those fluxes are themselves configuration variables of the cone. It imposes no restriction on which cone configurations occur. It is a relation inside `φ`, so it changes `D_c` and not `μ`.
- Changing `D_c` cannot meet (T1)–(T3), since N2 holds for every `D_c` ([BSEL]:53–58).
- *Outcome:* **violation of (T1)**: no law restriction. Dynamics-only effects are covered by N1 and [S0]:79.

### Node C4. Hidden assumption exposed (gem test)

**Finding [here].** The phrase "acting at the preparation's source" in the target ([S0]:131) hides a requirement that conservation laws cannot meet.

- Every conserved or boundary quantity on the carrier is a *function of the configuration*.
- Among the forms examined here, a restriction phrased through such a function is either support-defined (L0) or prescribes that function's law, which is inheritance (C2(b)). Moment and entropy constraints on the law are not covered by this dichotomy and are unexamined.
- Neither bounds the law's concentration on the *cone fibre*.
- A global spread does not imply cone spread. A law can be spread over the environment while being a point mass on the cone coordinates, as in the marginalization remark at [S0]:81.

So (T1) needs a restriction on the *cone marginal's concentration* itself, for example `max_k μ_c(k) < 1` and stronger forms for (T2). It cannot be the level-set or charge-law form that conservation supplies. **Classification:** NEW as a statement of the target's form. It was implicit in [S0]:81 but not stated as a constraint on admissible principles. It is better than coherence, because it excludes the whole conservation family and every function-valued boundary condition (§2) at once.

***

## 2. Boundary conditions (priority 2)

### Node B1. Initial and spatial boundary data from surrounding systems

- **Fixed boundary values** (configuration of the surrounding system at the source): if controlled, they are part of `c`, which is conditioning, X6. If uncontrolled but fixed, the law is a point mass on them, and (T1) cannot hold on the boundary coordinates.
- **Boundary values with a law** (a reservoir or feeder at the cone's edge): the cone law is inherited from the surrounding system's law. That is X10 (donor/feeder, "the law is inherited from the donor") and X11 (stops at the source of the preparation law) ([BSEL]:28–29). If the reservoir is refreshed per attempt, it is X5 with H-IND, which fails by recurrence on finite carriers ([BSEL]:23). If the boundary bath relaxes the cone toward a reference law, it is X7, closed by owner ruling ([BSEL]:25).
- **Spatial boundary conditions of the carrier** (torus periodicity, as in [SM]:296; open or fixed edges) are part of `φ`. They change `D_c`, not `μ`, so the outcome is as C3.
- **The ledger's one initial-condition posit**, (xiv) measurement independence ([MAIN]:415; [MAIN]:740), is `p(Ω | a,b) = p(Ω)`.
  - *Result [here, derivation].* It is an independence constraint, and every point mass on `Ω` satisfies it. So it is compatible with (T1) failing, and it supplies no exclusion. Read as part of the eligible class, it is support-preserving and symmetric-preserving.
  - It is retained as a posit "about the initial condition, not derived" ([MAIN]:415). It is the only initial-condition restriction on the ledger, and it is of the wrong kind for (T1).

**Support:** derivation and citation. **Outcome: rejected (reduces to X6, X10/X11, X5, X7)**; carrier boundary conditions: violation of (T1), as dynamics only.

### Node B2. Final conditions and their pullback by `φ^{-T}`

On the bijective carrier with no arrow of time ([SUB]:58), a final-time condition pulls back exactly.

- **Final support condition** `φ^T x ∈ B`: this pulls back to `x ∈ φ^{-T}B`, which is support-defined. By L0 every point mass on the projection survives.
  - If `B` is an accessible later record, this is post-selection: conditioning, X6 ([BSEL]:24).
  - If `B` is chosen so that the surviving fraction reproduces target weights (the two-time, ABL-type use), it references quantum data or outcome frequencies: violation of condition 3 or 2 ([PROP]:55–56).
- **Final law** `ν_F` at time `T`: this pulls back to `(φ^{-T})_#ν_F`. A bijection maps flat laws to flat laws of the same size, so (T1)–(T3) for a final class are evaluated on the pullback [here, derivation; the converse of [S0]:79 under `φ^{-1}`]. A final-law principle is therefore the missing principle stated at the other end. A source at time `T` inherits as X10/X11 does, by time reversal. Nothing is gained.
- **Two-time conditions** (initial class `Λ`, final support `B`): the class is `Λ` restricted to `φ^{-T}B`. Restriction preserves point masses of `Λ` (L0). So (T1) holds only if `Λ` already meets it. This is the inheritance of [S0]:81, unchanged.
- **A final condition fixed by physics rather than target** (cosmological, horizon): the corpus contains no statement of one. GR's horizon uses a supplied classical metric and uniform counting under H-count ([GR]:58; [GR]:342). That is a Route A ingredient (X3/X4, P-A), not a final selection.

**Support:** derivation (pullback and L0); corpus search for the cosmological case. **Outcome:**
- final support condition: **rejected (X6)** or **violation (condition 2/3)**;
- final law: **gap**, equivalent to the missing principle;
- physical final condition: **gap** (not stated in the corpus). Stating one would be a new physical premise, which this unit is not authorized to introduce. It would be recorded as **conditional** on that premise, with an owner question under §A.50 item 6.

This refines [S0]:98 (B2-b): its pullback remark is confirmed, and its gap is split as above.

### Node B3. Boundary condition fixed by the observer's own embedding

This is the boundary as the observer's configuration, or the observer's finite capacity bounding what it can prepare. The first is X12, observer formation, not stated independently of its target ([BSEL]:30). The second is F1, which N5 reduces to X2/X5 ([BSEL]:75–80; [S0]:97). **Outcome: rejected (reduces to X12; X2/X5).**

### Node B4. Pressure test of the one favourable reading

The only reading that excluded point masses at all was C2(b), a non-degenerate prescribed law of a conserved quantity. Its boundary analogue is a prescribed non-degenerate law of the boundary data.

- Both exclude point masses *globally* and fail on `K_c`, for the reason found at C4.
- Both relocate the selection to the prescribed law, which then needs its own physical source. That is the X10/X11 regress, which [BSEL]:89–94 identifies as the blocker.

No favourable branch survives.

***

## 3. Other physical sources (priority 3: reduction sketch)

- **System formation:** a preparation process stops at the source of the preparation law (X11), and observer formation is X12.
- **Interactions:** any interaction is part of `φ`, so it changes `D_c` and not `μ` (N1). Nonlinear or donor couplings are X8 or X10.
- **Observer–system relations:** finite capacity or effect restriction reduces to X2/X5 (N5). Record redundancy or persistence is X6 or X12 ([BSEL]:81–82).

***

## 4. X-screen table

| Candidate | Node | Support | Meets T1 / T2 / T3 | X-screen | Outcome |
|---|---|---|---|---|---|
| Level-set or cycle superselection, value controlled | C2(a) | derivation | no / no / not reached | X6 | **rejected (X6)** |
| Level-set or cycle superselection, value uncontrolled | C2(a) | derivation; surjectivity for `E` derived on the torus, joint `Q_B`,`P_C` open | no (L0) | none needed | **violation (T1)** |
| Prescribed non-degenerate law of a conserved charge | C2(b), B4 | derivation | globally yes; on `K_c` no | X10/X11; X5 if fresh | **rejected (X10/X11, X5)** |
| Microcanonical or invariant shell law | C2(c) | citation + derivation | symmetric (N3) | X1, X2, X3–X4 (Route A, P-A) | **rejected (X1/X2/X3–X4)** |
| Local conservation on the cone | C3 | sketch | no restriction on `μ` | (N1) | **violation (T1)** |
| Fixed or controlled boundary values | B1 | derivation | no | X6 | **rejected (X6)** |
| Boundary reservoir or feeder | B1 | citation | inherited | X10/X11; X5; X7 | **rejected (X10/X11, X5, X7)** |
| Carrier spatial boundary conditions | B1 | derivation | no restriction on `μ` | (N1) | **violation (T1)** |
| Measurement independence (xiv) as an initial restriction | B1 | derivation | no | none | **violation (T1)**; not a selector |
| Final support condition (post-selection) | B2 | derivation | no (L0) | X6; condition 2/3 if target-fixed | **rejected (X6)** / **violation** |
| Final law, pulled back | B2 | derivation | (T1)–(T3) evaluated on the pullback | X10/X11 under time reversal | **gap** (equivalent to the missing principle) |
| Physically fixed final (cosmological) condition | B2 | corpus search | not stated | — | **gap**; conditional on a new premise if stated |
| Observer-embedding boundary | B3 | citation | no | X12; X2/X5 | **rejected (X12, X2/X5)** |
| System formation / interactions / observer–system relations | §3 | reduction | — | X11, X12, X8, X10, X2, X5, X6 | **rejected** |

***

## 5. Verdict

**Among the conservation-law and boundary-condition candidates screened here (§1–2), none survives as a physically motivated, target-free selection mechanism.** None passes (T1)–(T3), and none is conditional on a named premise within the present corpus. Every candidate is one of the following:

- a violation of (T1) by L0;
- a reduction to X1, X2, X3–X4, X5, X6, X7, X10/X11 or X12;
- a gap equivalent to the missing principle itself, namely a final-law principle.

Conservation, being a property of `φ`, acts at the source only through functions of the configuration. It at most shrinks `K_c` to a level-set projection, and for `E` on the exact linear rule it does not shrink it at all. It never excludes point masses within the projection.

**Refined missing principle [here].** A physical principle, not stated in terms of target weights, that bounds the *concentration of the cone-marginal hidden-resource law* at the preparation's source, so that (T1)–(T3) hold. The bound applies to `μ_c` on `K_c` directly: it excludes point masses, excludes complete small flat families, and is not permutation-symmetric. It is also subject to three further requirements:

- (R1) It is not expressible as a restriction of support, whether a level set, a boundary value, a final set or a conditioning event, since such restrictions keep point masses (L0).
- (R2) A prescribed law of a conserved charge fails on `K_c` (C2(b)); a prescribed law of any other configuration function reduces to X10/X11 unless its own physical source is supplied.
- (R3) It holds for the cone marginal, not merely for the global law, since global spread does not imply cone spread (C4; [S0]:81).

On the bijective, time-symmetric carrier, such a principle stated at a final time is equivalent to one stated at the initial time (B2). Its time placement therefore carries no selective content.

None of the ledger's items supplies (R1)–(R3): neither the conservation content of (v), nor the initial-condition posit (xiv), nor the finite-capacity input (xv) (which is epistemic, N5).

**Stops.** No step needed computation for the verdict. One optional item is named and not run:

- **K-C:** decide on torus instances whether the joint `Q_B`, `P_C` level sets project surjectively onto a cone. It cannot change the verdict.

No candidate is conditional, so no premise stop fires.

**Owner questions (§A.50 item 6; none adopted).**
1. Is the refined principle (concentration bound on the cone marginal, with R1–R3) to be opened as its own accountable research question? Or is Route B closed for P1′, leaving P1′ to Route A (P-A) or to stop?
2. Should a physical final or cosmological boundary condition be stated as a named provisional hypothesis under §A.29 "Introduce, then challenge" ([AG]:45–61), physical property first? It would have to meet R1–R3 at the final time, and B2 shows it would carry no gain over the initial-time form. Or is that branch closed?
3. Should the reductions in §4 be recorded in the BORN-SEL screen's class list, to keep the X-screen current, without reopening X1–X13 ([PROP]:167)?

***

## 6. Review

One independent non-author review of this record at `0864b33d3d110939b745e11a4fef9c7c4eab5e16` returned CONFIRMED WITH CORRECTIONS. This revision applies its findings B1–B5: the verdict scoped to the candidates screened in §1–2 and §3 labelled a reduction sketch; R2 reworded and C4's dichotomy limited to the forms examined, with moment and entropy constraints noted as unexamined; L0's closing clause restated; the four-squares result labelled a complete derivation, with its unused hypotheses marked; and the final-law entry restated as evaluating (T1)–(T3) on the pullback.
