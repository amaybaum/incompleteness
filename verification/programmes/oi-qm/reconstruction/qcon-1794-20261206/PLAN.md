# Unit plan Q-CON (r4): which periodic constraint laws let the selected rule prepare and record?

Lane: native preparation and measurement. Issues #1794 (OI-OBS-FOUND), #1147 (O-RDY); related #1062, #1363, #1031. Planning only; nothing here is executed or authorized.

## 1. Goal link (§A.47)

Serves #914 (OI–QM reconstruction) through #1794 and #1147. The owner's criterion for this lane: "demonstrate physically generated observational capabilities without importing an external observer or controller."

SM §4.1.2 shows preparation and recording from a supplied fixed environment; SM §4.1.3 prices readiness and leaves its source open. The unit decides how much translation symmetry a boundary law can keep while the selected rule, by its own dynamics, prepares a region and then records a free target in it: whether a symmetric constraint law suffices, or the holder's location must be written into the boundary data. Translation symmetry measures how much spatial structure the law imposes; it is not equivalent to the absence of an external controller and says nothing about how the constraints physically originate. Readiness is kept distinct from recording: a region becoming ready is insufficient, and it must then acquire information about an initially unconstrained target without further interventions or postselection.

## 2. Question

Objects, all at origin/main:
- The update of posit-ledger item (xiii) (Main §4.5; kernel `ruleDynamics`, `OIBridge/SecondOrderDrive.lean`), with the selected rule's additive `F`, the nearest-neighbour sum over `Z/q` on `(Z/L)^d` (SM §4.1.2; `waveHom`). It commutes with lattice translations.
- *Prepared* (pair readiness) and *prepared slice* as defined in SM §4.1.2; records and departure `D` as in SM §4.1.2–§4.1.3. In this unit "ready" means prepared: `R`'s (previous, current) pairs are fixed.
- A *constraint law* is the uniform law on a coset `x0 + K` of a subgroup `K` of the pair configuration group: the maximal-entropy law satisfying a set of linear constraints at time 0. It is *`P`-periodic* if `x0 + K` is invariant under the translation group `P·(Z/L)^d` (translation by `P` on the ring).
- `M_t,R` is the restriction to `R`'s pairs of the `t`-step map.

**Main target (Q-CON).** On the ring (`d = 1`, `L` even, `q` an odd prime) and on the torus with `q | 2d − 1` (the settings where SM §4.1.2 shows preparation): for which `P | L` does some `P`-periodic constraint law yield all of:
- (i) a region `R` not prepared at time 0 but prepared at some `t ≥ 1`;
- (ii) an initially unconstrained target region `T`, disjoint from `R`: `T`'s initial pairs are uniform and independent of the rest under the law, i.e. `K` contains every pair configuration supported on `T`;
- (iii) *linear recording*, under the unconditioned dynamics with no intervention after time 0 and no postselection: a time `s > t` and a nonzero linear functional `f` on `T`'s initial pairs such that on `K`, `f ∘ π_T = g ∘ M_s,R` for some `g` (on the coset, `f` is a function of `R`'s state at `s`).

**Controller-free criterion, fixed before any result.** Fewer constraints on location means a smaller period. The unit reports the set `P*` of `P | L` that are minimal in the divisibility order among those admitting (i)–(iii), all of them, for each decided `(L, q)`. Divisibility is a partial order, so no single "largest symmetry" is assumed.

Supporting lemmas (elementary; not preregistered as uncertain):
- **L1.** Under a constraint law, `R` is prepared at `t` iff `M_t,R(K) = 0`.
- **L2 (pairs only).** If the initial law is invariant under all translations, a prepared site at any time makes every site prepared; the state is a point mass, so by bijectivity the initial law is one configuration and leaves no free target. It fails for slices (`q = 3`, `L = 4`, `K = {x(−1) = A x(0)}` fixes every current value at `t = 1`), so slice readiness is reported separately and `P = 1` is not excluded there.
- **L3.** The uniform law on a level set `{ℓ = c}` of a linear conserved quantity is invariant, so readiness is frozen (D1, #1147 c.6894144708) and records nothing (`invariant_ready_no_record`). Main §4.5 item (v)'s quadratic invariant defines no coset and is outside the unit.
- **S1 (product laws).** For a product law and a slot set `J` on which `M` is bijective with `|J| = 2|R|` (exists for prime `q`, by basis extension), `max_r P(Mx = r) ≤ ∏_{j∈J} m_j` and `D(R_t) ≤ Σ_{j∈J} D_j`; at prime `q`, rest fixed, region free, the bound is `q^{−rank A}` and reproduces `lin_prep`. This restates that additive reversible maps cannot concentrate entropy (Schulman and Vazirani 1999; Boykin et al. 2002; #1216 CK-4). Scope: unconditional laws on finite carriers; heralded laws are correlated and fall under Q-CON; infinite carriers (Substratum §5.4) are outside.

## 3. Starting point (reused, not repeated)

- Observer-foundations record (#1794; PRs #1796, #1800): `lin_prep`, `slice_prep_iff_cheb`, `region_prep_iff_cheb`, `ring_half_turn`, `ring_region_prep`, `torus_copy_three`, `wave_noslice_even`, `no_copy_unready`, `rec_char`, `rec_char_necessary`, `waveHom`, `leapHom`.
- Readiness-budget record: `cone_budget`, `cone_ready_cost`, `invariant_ready_no_record`, `x8_cnot_ready`, `relEnt`, `IsLaw`.
- Settled under #1147 (plan r5, c.6894144708): measure-carried readiness is not native (Q8); invariant laws freeze unconditional marginals (D1); μ-G makes every region uniform.
- Corpus search (papers/, book/, verification/, #1147 and #1794 threads) found no treatment of constraint or periodic boundary laws for preparation; O-RDY route R5 (boundary input) has no unit.

## 4. Preserved results (controls)

- C1: at prime `q`, rest fixed, region uniform, L1 and S1 reproduce `lin_prep`.
- C2: every positive case satisfies `cone_budget`, `D(x0 + K) ≥ |R| log|Q|` in `R`'s cone, with `|Q| = q²` per site under pair readiness.
- C3: `P = 1` gives L2's negative answer for pair readiness (only).
- C4: SM §4.1.2's fixed-environment constructions are recovered as non-periodic (`P = L`) coset laws.
- Countercontrols, by exact enumeration: K1 (`q = 6`, `y = 2a + 3b`: no bijective `J`); K2 (3-bit majority at bias 3/4: mode 27/32, so additivity is needed); K3 (`q = 4`, `y = 2a + b`: `max P = 1/2` against a basis bound of 1, so C1 is for prime `q` only).

## 5. Hypotheses

- **H-CON (constraint boundary law).** Physical property: the initial configuration satisfies exact local linear relations and is otherwise maximally random. Form: uniform law on `x0 + K`. Support — mathematical: well defined; physical: extends Substratum §5.4's "low-entropy or product boundary condition", not derived from it; empirical: none. Status: a hypothesis of the theorem, not adopted. Its symmetry is a measure of imposed spatial structure, not a physical account of where the constraints come from.
- **Settings.** Odd prime `q` and the two settings of §2 are a scope choice: SM §4.1.2 shows preparation exactly there.

No posit is added, weakened or adopted; the posit ledger is untouched. Adopting a boundary law as a premise would need owner approval (§A.50 item 6).

## 6. Decision rule (preregistered)

Case (A) is checked for every decided `(L, q)`, which then falls in exactly one of (B)–(D); the verdict lists them. A nonempty slice-readiness result is reported separately.

- **(A) Full translation symmetry fails (`P = 1`).** Establishes: fully symmetric linear-constraint laws do not prepare pairs and then record. Expected from L2 (control C3), not a finding; says nothing about `1 < P < L`.
- **(B) A shorter repeating pattern succeeds (some `1 < P < L`).** Establishes: a law imposing only `P`-periodic structure yields preparation and linear recording under the selected rule, with no apparatus placed by hand beyond that law; `P*` and the departure per period are reported. Does not establish: the law's physical origin or the absence of a controller that set it, approximate readiness, or infinite carriers.
- **(C) Only a full-length pattern succeeds (`P = L` only).** Establishes: within periodic linear-constraint laws, the holder's location must be written into the boundary data, a named missing input. Does not establish: impossibility for nonlinear constraints or decoders, non-coset correlated laws, heralded conditioning, other dynamics, or spontaneous symmetry breaking.
- **(D) No admissible pattern succeeds (not even `P = L`).** Establishes: under H-CON the selected rule does not prepare and then linearly record at that `(L, q)`; C4 is then rechecked, since SM §4.1.2's constructions supply a fixed rest rather than a free target. Excludes nothing listed under (C).
- **(U) Undecided.** Report exactly which `(L, q, P)` are decided.

(C) and (D) are stated only for the `(L, q)` the paper derivation decides; enumeration alone never yields them beyond the enumerated sizes. Verdict text is generated from the proved statements; a failed control voids it.

## 7. Method

The physical mechanism leads; Lean is used where a substantive classification emerges ("Lean-first should not become Lean-only").

1. **First decisive check (paper, enumeration as control).** `P`-periodic cosets correspond to submodules `K` of `(Z/q[y]/(y^{L/P} − 1))^{2P}`, with `y` the shift by `P` (a pair at each of the `P` sites of a period), together with `x0` satisfying `x0 − τ_P x0 ∈ K`; the Chebyshev divisibility condition is derived over that ring. With the Chebyshev form `U_t(A)` (`slice_prep_iff_cheb`, `region_prep_iff_cheb`), L1 becomes a divisibility condition on circulant polynomials; derive it for `P = 2`, `L/2` and general `P`. Cross-check by exhaustive exact enumeration over `q ∈ {3, 5}`, `L ≤ 8`, every `P | L`, including the slice witness of L2.
2. **Recording.** For cases passing (i)–(ii), decide (iii) by the linear criterion: recording at `s` holds iff `rank(M_s,R|K) + rank(π_T|K) > rank([M_s,R; π_T]|K)`, equivalently `π_T(K ∩ ker M_s,R) ⊊ π_T(K)`. `rec_char_necessary` is used only as a capacity check; `rec_char`'s sufficiency witness is an arbitrary bijection and cannot decide recording under the fixed rule.
3. **Lean.** L1, L2 (pair form) and S1, reusing `relEnt`, the `marg` lemmas, `waveHom`, `AddMonoidHom.toZModLinearMap` and `exists_linearIndependent`. Formalize the classification from step 1 only if the paper proof yields a closed statement.

**Stop conditions:** a control or countercontrol fails; the classification needs a hypothesis beyond §5; or a step needs a premise adoption or a new shared `OIBridge` definition (the coordinating session writes those).

## 8. Scope limits

Exact pair readiness, finite carriers, periodic linear-constraint laws, linear recording without intervention or postselection, the selected rule in the two settings. A negative outcome does not exclude nonlinear constraints, other dynamics or spontaneous symmetry breaking; a positive one does not establish how the constraints originate. No Born, coherence or physical-sourcing claim. Verification is the paper derivation, small exact controls and one independent review; kernel results certify implications, not H-CON.

## 9. Resources and readiness

One writer agent, one independent non-author reviewer; about 200–400 lines of Lean; enumeration run locally; no new CI or infrastructure. Readiness: ready pending owner execution approval; the owner's decision at #914 c.7461487579 (`amaybaum`, 2026-12-06T17:18:25Z) states: "Execution of each plan needs your separate approval."

## 10. Open risks

The hidden assumption most likely wrong is that exact pair readiness is the right target. Physical readiness is approximate, and L2 does not exclude every site being ε-ready, or slice-ready, under a symmetric law. Coset laws and linear decoders may be too narrow; approximate readiness and quadratic level sets are left to a successor unit. A positive (B) result is favourable to the framework and gets maximum skepticism: the reviewer re-derives (i)–(iii) independently.
