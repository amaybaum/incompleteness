# Unit plan HMT (L1, successor to Q-CON): can a homogeneous medium give an embedded target a recording holder?

Lane: native preparation and measurement. Issues #1794 (OI-OBS-FOUND), #1147 (O-RDY). Planning only; nothing here is executed or authorized.

## 1. Goal link (§A.47)

Serves #914 (OI–QM reconstruction) through #1794 and #1147, against the owner's criterion "demonstrate physically generated observational capabilities without importing an external observer or controller." Q-CON (#1794, results comment 7462971895) found that every periodic coset law that prepares and records writes the holder's class into the boundary data, and that the update moves readiness and creates none. The readiness budget (SM §4.1.3) makes departure necessary in any case. The open question is therefore not whether departure is supplied but whether it must be supplied *located*. The unit decides, for the selected rule, whether departure spread homogeneously through a medium can be turned by the dynamics into a holder that records an embedded target beyond the departure the medium carries in the holder's backward cone, or whether records are bounded by it (no concentration).

## 2. Question

Objects at origin/main: the update of posit (xiii) (Main §4.5; `ruleDynamics`), the selected rule's additive `F` on the ring `Z/L` (`L` even, `q` an odd prime; SM §4.1.2), pair and slice preparation (SM §4.1.2), departure `D` (SM §4.1.3). The update commutes with translations (posit (xi)).

- *Medium law* `μ₀`: a law on initial configurations invariant under every lattice translation. Two classes: (M-lin) uniform on a translation-invariant subgroup `K₀` (a submodule of `(F_q[y]/(y^L − 1))²`); (M-prod) i.i.d. pairs with any site law `ν`.
- *Embedded target*: a finite `T ⊂ Λ`; the HMT law is `μ_T = u_T ⊗ (π_{Λ∖T})_* μ₀`. Its only non-invariant datum is the target's location and freedom; nothing locates a holder.
- *Local budget*: `δ_loc(m) = max_{|J| = m} D((π_J)_* μ₀)` over sets `J` of `m` coordinates (previous or current values at sites of `Λ`) under `μ₀`. *Cone budget*: `D_cone(R, s) = D((π_{B_s(R)∖T})_* μ₀)`, with `B_s(R)` the sites within distance `s` of `R`.
- *Redundant record information* of a region `R` disjoint from `T` at `s`: `Red_s(R) = I(R_s; T₀) + I((Λ∖R)_s; T₀) − H(T₀)`. Since the state at `s` determines `T₀`, `Red_s(R) = I(R_s; (Λ∖R)_s) − I(R_s; (Λ∖R)_s | T₀)` (the co-information), so it is at most `I(R_s; (Λ∖R)_s)` and at most `0` under a uniform medium; it is `−H(T₀)` for secret sharing; it is `0` for a transfer (swap); and it is at least `H(f(T₀))` when `R` determines `f(T₀)` and the rest determines all of `T₀`.

**Main target (NC-C, no concentration beyond the cone).** For every HMT law of class M-lin or M-prod under the selected rule, every `T`, `R` and `s`: `Red_s(R) ≤ D_cone(R, s)`. Decide it: theorem, or counterexample. The local form NC-H, `Red_s(R) ≤ δ_loc(2|R|)`, is decided for M-prod. For M-lin it fails in a review computation to be reproduced in step 1: at `(L, q) = (8, 3)`, the translation span of the configuration with `p_0 = 1`, `c_0 = 2`, `p_6 = 2`, `c_7 = 2` has `δ_loc(2) = 0`, and with `T = {0}`, `R = {1}`, `s = 1` gives `Red = log 3`, equal to its cone budget. A counterexample counts as an observational capability only if, in addition, `R`'s current values are not prepared at `0` and are prepared at some `t < s`, and the copy is linear (Q-CON's recording criterion) with no intervention after time 0 and no postselection. Pair readiness is excluded in advance: `supp μ_T ⊇ supp μ₀`, so a region ready under `μ_T` is ready under `μ₀`, and by translation invariance and injectivity of `M^t` (L2) `μ₀` is then a point mass, for which both budgets are at least `2|R| log q ≥ Red_s(R)`.

Known before the unit (so the target is records, not readiness): readiness does concentrate from a correlated homogeneous medium. Under `K_W = {p = Ac}` every site's pair is uniform at 0 (`δ_loc(2) = 0`, to be verified) and every current value is `0` at `t = 1` (Q-CON's L2 slice witness); under `μ_T` this holds at sites at distance at least 2 from `T`, while `T`'s neighbours carry the target's current minus a hidden medium value.

## 3. Starting point (reused, not repeated)

- Readiness budget (record on main): `cone_budget`, `relEnt_marg_le`, `coneMap_balanced`, `Balanced`, `x8_cnot_ready` (a linear map concentrating correlation departure into readiness).
- `OIBridge/PrepRegressBudget`: `multi_record_bound`, `transfer_identity`; `OIBridge/FiniteEntropy`: `entropy`, `cmi`, `entropy_pair_le_add`.
- Observer foundations (main): `no_copy_unready`, `lin_prep`, `slice_prep_iff_cheb`, `ring_half_turn`.
- Q-CON (branch `research/qcon-1794-20261206` at `4c75c7c96`, not on main): L1 and the recording criterion (`coset_const_iff`, `coset_factor_iff`), L2 and its slice witness, `invariant_free_site_top`, S1 (`mode_bound`, `departure_bound`). A result of this unit that uses them needs them on main or re-proved before it lands (§A.42 item 8).
- Kernel-checked on the Q-CON branch, not on main: exact pair readiness under a translation-invariant law forces a point mass (L2); a translation-invariant law with a free site is uniform. L2 is used by the readiness exclusion of §2 and is re-proved in this unit (support inclusion, translation invariance, injectivity of `M^t`). On #1147 (c.6894144708, Q8): measure-carried readiness is not native.
- Corpus search (papers/, book/, verification/, #1794 and #1147 threads) found no treatment of homogeneous media with an embedded target. Record redundancy is discussed qualitatively, after Zurek (2003), in the measurement-record-formation preregistration, without a departure bound. The nearest external analogue, the redundancy of quantum Darwinism (Zurek 2009; Brandão, Piani and Horodecki 2015), and co-information (McGill 1954) are read before any novelty claim.

## 4. Preserved results (controls)

- C1: uniform medium, `Red ≤ 0` everywhere, and no exact copy (`no_copy_unready`).
- C2: vacuum medium `K₀ = 0`: records exist, `δ_loc` is maximal, the bound holds, and (i) fails (readiness supplied locally).
- C3: every witness satisfies `cone_budget`.
- C4: HMT laws of class M-lin are coset laws, so Q-CON's L1 and recording criterion apply; its `P = L` verdicts must be reproduced where laws coincide.
- Countercontrols: K-maj (3-bit majority at bias 3/4 concentrates a product law, so additivity is needed for the M-prod bound); `x8_cnot_ready` (correlations escape the product bound for readiness).

## 5. Hypotheses

- **H-HMT (homogeneous medium).** Physical property: the initial state is statistically the same at every site, with low entropy per site, and the system to be observed is the one region whose state is unconstrained. Form: `μ_T` above. Support: mathematical, well defined; physical, a homogeneous form of the "low-entropy or product boundary condition" of Substratum §5.4, not derived from it; empirical, none at configuration level. A hypothesis of the theorem, not adopted; it is not posit (iv)'s measure.
- **Scope choice**: the ring with odd prime `q`, where SM §4.1.2 shows preparation; the torus with `q | 2d − 1` only as a follow-on.

No posit is added, weakened or adopted; the posit ledger is untouched. Adopting a boundary law as a premise would need owner approval (§A.50 item 6).

## 6. Decision rule (preregistered)

- **(N) NC-C proved** for a class (M-prod generally; M-lin generally, or at each decided `(L, q)`), with NC-H's status for M-prod reported. Establishes: under the additive selected rule, a homogeneous medium of that class yields no redundant record beyond the departure it carries in the holder's backward cone; within that class, such a record needs located boundary data or a non-additive update. Does not exclude nonlinear rules (the rounded rule of SM §4.2), non-invariant correlated laws, infinite carriers or conditioning.
- **(P) Counterexample with the readiness and copy conditions.** Establishes: the selected rule turns homogeneous departure into a holder, located only by the target, that prepares and then copies; `Red`, `δ_loc`, the medium's departure per site and the correlation range of `K₀` are reported. Does not establish the medium's physical origin. A correlated medium may encode a repeated apparatus design. The verdict states the measured range and departure and does not call the result controller-free beyond "no located holder data".
- **(P′) Counterexample without readiness before recording**: reported as a bound failure only, not a capability.
- **(U) Undecided**: list the decided `(L, q, |T|, |R|)`.

Negatives are stated only for the classes and sizes decided. Verdict text is generated from the computed ranks and proved statements; a failed control voids it.

## 7. Method

Physics leads; Lean where a general statement emerges.

1. **First decisive check (exact rank computation).** For coset laws, `Red` and `D_cone` are `log q` times rank expressions: `I(R_s; T₀) = (dim π_R M^s K_T − dim π_R M^s(K_T ∩ X_{Λ∖T})) log q`, with `K_T = K₀ + X_T`, and similarly for the rest. Reproduce the NC-H counterexample of §2 and its cone budget. Then for `K_W`, `q = 3`, `L ∈ {6, 8}`, `T` one site, take each `R` whose current values are prepared at `t = 1` and compute `Red_s(R)` and `D_cone(R, s)` for `s ≤ qL`. `Red_s(R) > D_cone(R, s)` refutes NC-C; a slice-ready `R` with `Red_s(R) > 0` triggers the copy check.
2. **Enumeration (control and classification).** Every translation-invariant `K₀` for `q ∈ {3, 5}`, `L ≤ 8`, with `|T|, |R| ≤ 2` and `s ≤ qL`, by exact rank computation; report per `(L, q)` the cases violating NC-C and NC-H, those slice-ready before recording, and the least medium departure per site among them. At `(8, 5)` there are about `3.2 × 10^6` invariant submodules; enumerate them up to translation and scaling or run that size in CI (§A.40).
3. **M-prod bound.** Paper proof that, for additive maps and product media, `Red_s(R) ≤ Σ` of the `2|R|` largest coordinate departures. Route: convexity of `D` with S1's bijective slot set, then the transfer term removed by redundancy. Lean: NC-C if its paper proof closes; otherwise the cone record budget `I(R_s; T₀) ≤ D` of the medium law on `ball G R s ∖ T` when each target slice of `coneMap` is `Balanced`. The global `Red ≤ D(μ_T)` follows from the co-information identity and conservation of departure and stays on paper. Reuse `relEnt_marg_le`, `coneMap_balanced`, `cmi` and `entropy_pair_le_add`. Formalize the M-lin classification only if step 2 yields a closed statement.

**Stop conditions:** a control fails; the result needs a hypothesis beyond §5; a step needs a premise adoption or a new shared `OIBridge` definition.

## 8. Scope limits

The additive selected rule on the ring (torus as follow-on), finite carriers, translation-invariant media of the two classes, linear copies, no intervention or postselection. A negative does not exclude nonlinear updates, symmetry breaking by fluctuation or realization-level conditioning (representable only, Q9), or infinite carriers with an incoming supply (Substratum §2). A positive establishes no physical sourcing, Born rule or coherence.

## 9. Resources and readiness

One writer agent, one independent non-author reviewer who re-derives any (P) witness over its whole coset. About 150–300 lines of Lean on a research branch; enumeration run locally; no new CI or infrastructure. Readiness: ready pending owner execution approval, per the owner's decision at #914 c.7461487579 (`amaybaum`, 2026-12-06T17:18:25Z): "Execution of each plan needs your separate approval."

## 10. Open risks and the hidden assumption most likely wrong

The assumption most likely wrong is that translation invariance of the medium measures the absence of an imported controller. A correlated invariant medium can carry a repeated apparatus design, a crystal of identical pre-wired detectors, so a (P) verdict may relocate the controller into the medium's correlation pattern rather than remove it. The reported correlation range and departure per site are the guard. A second risk is that `δ_loc` is the wrong comparison budget: the medium's departure in the holder's cone may be the physically relevant supply. Both are reported, and a (P) result, being favourable, gets maximum skepticism. A third: `μ_T` replaces the medium's values at `T`, so medium correlations through `T` survive only as hidden keys; conditioning the medium on the target is a different, excluded model.
