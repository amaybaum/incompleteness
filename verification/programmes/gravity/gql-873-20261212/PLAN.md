# G-QL on #873 — exact totals at finite period

**Proposed, planning only.** Owner scope [#873](https://github.com/amaybaum/incompleteness/issues/873#issuecomment-7642029376). No freeze or execution. Goal under §A.47 is G3-A. A conserved total that depends on a rare configuration could evade a variance argument. Decide this question before interpreting the quasi-local exclusion as evidence about physical energy. No quantum preparation assumption enters.

## Input and precise question

Use main `1b48438ec417d37b1b5af3129c1d8fcf8fdb857f`, directory `verification/programmes/gravity/g3-abc-873-20261205`, especially A2v-A3-RESULT.md §2 (A3-Q, G-QL), `../energy-inv-873-20261130/CHECKPOINT-S4-PART1.md` §1, lines 13–26 (character classes), CRITERIA-REV1.md and PRESERVATION.md. Treat these as reviewed paper inputs. Do not redo the orbit or variance proofs. Retain the full C-LIN class P phase space with the stated unit coupling, d ≥ 2, finite modulus q ≥ 2, two-slice site alphabet (ℤ/q)². Work at fixed rule and density. No selected sectors or new physical criterion.

For real ρ = Σ_{r≥0} ρᵣ with ρᵣ supported in Wᵣ = {0,…,r}ᵈ assume exactly Σᵣ (2r+3)ᵈ ‖ρᵣ‖∞ < ∞. For each nonzero translation class γ of finitely supported characters on the infinite product, assume C_γ = Σᵣ Σ_{χ∈γ, supp χ⊆Wᵣ} ρ̂ᵣ(χ) = 0, with normalized uniform Fourier coefficients. These are the A3-Q consequences of conservation on an unbounded sequence of cubic tori. For every L ≥ 1 let Q_L be the sum of ρ over the Lᵈ translates of the periodic lift of a configuration on (ℤ/L)ᵈ. Repeated sites in a wrapped window are literally the same variables.

**Target.** Does class cancellation imply Q_L(x) = Q_L(y) for every L and all x,y, including periods too small for a nonwrapping window? If true, identify the additive background per site. A failure of this implication alone need not produce a dynamically conserved nontrivial charge.

## One analytical approach and controls

Investigate a local difference of total density between two infinite configurations differing at one site. Control the uniform tail by the original weighted sup norm. Test its dependence on a finite exterior by product averaging or finite-character coefficients. Determine whether class cancellation suffices for all such differences, including exceptional exteriors. Then determine whether the conclusion transfers to periodic configurations by a growing patch of repeated period cells with boundary and tail errors controlled in the justified order. If a known theorem already gives the implication, identify its exact assumptions and supply only the missing application. Stop at the first unbridged step. Do not exchange a non-absolutely summable series of characters or assume uniform Fourier ℓ¹ bounds, stronger regularity or a periodic approximation theorem.

Use the constant density and a finite shift difference as positive checks of normalization. Handle L=1, wrapping r≥L and arbitrary composite moduli explicitly. Keep the old variance result separate from a pointwise conclusion. For a negative verdict exhibit a single density and period, verifying the original summability, every required cancellation and two unequal totals. Distinguish that verdict from a counterexample to the dynamical claim.

## Decision and limits

Report exact implication proved, refuted by witness, or unresolved with first missing estimate. Identify any extra assumptions separately. Apply a proof to C-LIN only through the reviewed A3-Q hypotheses. No transfer to C-RND, no material energy identification, local physical exchange, unique selection, coupling or offset-decoupling inference. V-7 remains stopped. Q2R remains suspended.

For later reuse the intended Lean proposition quantifies the finite alphabet product, weighted-summable local density family and normalized translation-class cancellations, and concludes equality of all periodic totals at fixed L. Candidate intermediate proposition is vanishing of the absolutely convergent single-site total difference on every exterior. This first pass is paper-only because the load-bearing step connecting infinite-product coefficients to periodic configurations is unsettled and no matching OI kernel interface is presumed. No Lean, computation, trials, enumeration, manuscript changes or new premises. Proposed cap 45 minutes of research after separate owner freeze and approval, one author, one independent non-author result review, original scope stops on exhaustion. Preserve evidence at its actual proof level.
