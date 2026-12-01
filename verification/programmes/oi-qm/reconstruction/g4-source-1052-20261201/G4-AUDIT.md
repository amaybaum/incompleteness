# G4-SOURCE (#1052): audit of the spectral conditions of the phase-locking lemma

**Standing.** Planning audit for G4-SOURCE, draft 1. Model-written by the designated writer.
Draft 0 was independently reviewed: REJECT, text-only fixes, delta review sufficient. This draft
applies that review; §8 records how each finding was handled. Read-only: source reading on
`main` and hand algebra. No computation, commit, push, GitHub write, manuscript, Lean, premise or
registry change. Nothing is adopted. Items derived while drafting are labelled [W], and items
from the reviewer's own sketch are labelled [R]. Both are unreviewed as results. `G4-PLAN.md`
carries each of them as a proof obligation; the exception is W7, the one hand-checked
counterexample, which goes to the owner now (§5, F2).

- **Authorization.** Owner `amaybaum`, #1052 comment 7311652634 (2026-12-01T12:47:31Z), quoted:
  "Start bounded G4-SOURCE planning, respecting existing writer assignments and concurrency
  limits." The same record: "OI–QM reconstruction remains the highest scientific priority.
  Minimize verification and procedural complexity. No new universal physical premise is adopted."
  Planning only, with one independent review before the owner's execution approval, and any
  computation listed separately.
- **Base.** `main` at `2bfc567198786d1b881d2963946e176d51e5a86f` (merge of #1697). `Main:n`,
  `GR:n`, `SM:n`, `AppB:n`, `FULL:n` are lines of `papers/Main.md`, `papers/GR.md`,
  `papers/SM.md`, `book/appendix-b-derivations.md` and
  `book/The-Incompleteness-of-Observation-FULL.md` at that commit. Lean modules are in
  `verification/lean-mathlib/OIBridge/`.
- **Labels.** [K] kernel-checked on `main`; [EA] exact algebra on `main`; [EC] exact finite
  computation on `main` (supports only the instances computed); [P] paper derivation on `main`;
  [W] writer's derivation in this draft; [R] reviewer's sketch, carried forward; [O] external
  literature from memory, not re-read.
- **Goal link (§A.47).** #1052 (High), child of #914 (OI ↔ QM, highest priority). This audit fixes
  the starting inventory: where (G1)–(G4) are stated and consumed, which Hamiltonian they are
  conditions on, and what is on record about their source. It decides no status.

## 0. Writer and concurrency check

- **#1052.** Open. Its planning block reads: Tier High, Readiness ready, Authorization "not
  authorized", no designated writer, no linked pull request. Its comments are:
  - the owner's protocol refinement (6588449082): three objects; keep the (G1)/(G2)/(G4)
    obstructions apart; the candidate outcome "OI may not need (G4) at all";
  - the sign-aware classification sub-question (6599621274);
  - the authorization (7311652634).
- **No open pull request** carries G4-SOURCE or #1052. I read the open-PR list and searched
  Issues and PRs for "G4-SOURCE" and "1052". Closed hits: #1051 (merged P1), #1629, #885, #1115.
  Open #1536 cites #1052 only as a related item. No other unit writes the `(G4)` passages or a
  G4-SOURCE record.
- **No conflict found.** Two record gaps go to the owner, or to the writer under §A.45 rule 3
  maintenance:
  - the planning block still reads "not authorized";
  - the authorization comment names no writer for G4-SOURCE.
  This draft proceeds on the coordinator's designation (Claude) and lists it as an item to
  confirm.
- **Neighbouring active units** (all with Claude as writer, per their PR bodies):
  - EMERGENT-LIN, PR #1698 (#1049). It owns every observer-level linearity target, including
    what the observer-level dynamics is for a nonlinear rule (its NL1–NL5, `EL-AUDIT.md` §2).
  - Gauge corrections F1–F6, PR #1702 (branch `fix/gauge-corrections-1694-20261201`, head
    `da07b60d`, open), applying the #1694 proposal of PR #1695. Its F4 rewrites the
    factorization-preserving-symmetry sentences of `Main:264`, the passage that states the
    standing of (G1)–(G4). It keeps "(G1) remains a hypothesis" for the degeneracies those
    symmetries protect, and leaves the single-cycle parenthetical (F2 below) unchanged.
  - The O-ACC/O-REC successor, PR #1696 (#914); NL-DEPTH, PR #1699; POSIT-MIN, PR #1700. None of
    their files states or uses (G1)–(G4) of the phase-locking lemma (searched).
- **#914.** Its obligation matrix carries no row for the phase-locking lemma or (G4). Row 8,
  "Phase source from the stated access" (status I, `permTheory_phase_ceiling`), bears on Q2 of
  the plan. (G4) appears in #914's comments only as:
  - the child-Issue notice (6588407953);
  - a T3 proposal noting that (G4) is "not obviously" a premise stated from the limits of
    embedded observation (6893722503);
  - the retrospective posit review, which lists (G1)–(G4) among result-level named hypotheses
    "whose justification is genericity" (7279708462).

## 1. The conditions and their kernel form

- **Statement** (`Main:232`). Assume n ≥ 3, and for both Hamiltonians compared:
  - (G1) non-degenerate spectrum;
  - (G2) non-degenerate gaps;
  - (G3) V_ik ≠ 0 for all i, k.

  For at least one of them, (G4): every relation ω₁ + ω₂ = ω₃ among gaps of three different
  pairs of levels is a triangle identity. Conclusion: T_ij(t) = |⟨i|e^{−iHt}|j⟩|² for all i, j, t
  determines H up to shift, rephasing and H → −H*.
- **Kernel** [K].
  - `TriangleGeneric` (PairIdentification:68) is (G4). It quantifies over three pairwise
    distinct unordered pairs.
  - `congruent_of_triangleGeneric` needs distinct gaps for the source spectrum and (G4) for the
    target only, and holds from m ≥ 2.
  - `twoBranch_of_triangleGeneric(_source)` give the two branches for m ≥ 3.
  - The module states that (G4) "is a hypothesis on the spectrum, not a consequence of anything
    here."
- **Role.**
  - (G4) enters only the identification of level pairs from the unlabelled frequency set
    (`Main:238`, `Main:264`).
  - Without (G4), the same conclusion is GR's two-branch theorem conditional on H-BG
    (`GR:174`–`GR:178`; [K] `twoBranch_of_BGSignedClassification`, with H-BG its only unproved
    premise).
  - (G2) is used independently of (G4). It makes coefficient matching a bijection of ordered
    mode pairs (`GR:178`; the C₄ ring of SM Proposition 20).
- **Strength, from #1051.**
  - (G4) is not implied by (G2): the homometric six-mark pair {0,1,4,10,12,17} /
    {0,1,8,11,13,17} has distinct gaps and fails (G4).
  - It is strictly weaker than pair identification: {0,1,3,7}.
  - Coefficient data alone are obstructed by circulant Hamiltonians (#1051, "Routes not taken").

## 2. Where (G1)–(G4) are consumed (§A.25 inventory)

| Site | Content | Condition used |
|-|-|-|
| `Main:232`–`Main:246` | the lemma, its proof, kernel citation | (G1)–(G4) |
| `Main:256`–`Main:262` | ancilla-marginal (dilated) form: "(G4) for the *dilated* spectrum"; "(G1)–(G4) transfer to the dilated spectrum, gaps, and coherence vectors"; generic-V hypothesis ("a real Hadamard V degenerates likewise"); the idealization caveat for root-of-unity eigenphases | (G1)–(G4), dilated |
| `Main:264` | standing: (G1) by the partition mechanism; (G2) and (G4) by genericity; (G4) "a posited genericity hypothesis, and the lemma is conditional on it"; the single-cycle parenthetical | all |
| `Main:276` | continuous interpolation "chosen rather than derived"; the kernel path `driveQ` | the object |
| `Main:348` | approximate unitarity: the lemma "under its genericity hypotheses (G1)–(G4)" determines Ĥ_eff | (G1)–(G4) |
| `Main:670`, `Main:732` | scope summaries | (G1)–(G4) |
| `GR:20`, `GR:166`–`GR:186`, `GR:298`, `GR:589`, `GR:749` | prerequisites; two-branch theorem under H-BG, with (G4) as the alternative; sampling remark; theorem prerequisites; Corollary A.3 | H-BG or (G4) |
| `AppB:425`–`AppB:447`; `FULL:6104`–`FULL:6126` | Lemma B.7.5 and B.7.5a–c, book mirror | (G4) or H-BG |
| `verification/coverage/LEDGER.json:583`–`:613` | `MAIN:L-phase-locking`: "posited genericity, not derived"; "(G4) is posited genericity of the same standing as (G2)" | record |
| `verification/lean-manuscript-census.json:212` | family note for the lemma | record |
| `verification/lean/bohr_frequency_probe.py:262`–`:340` | guard: a reconstruction sentence must state H-BG or (G4) | guard |

Mirrors agree with `Main:264` in substance, except as recorded in §5 (F1, F2).

## 3. Which Hamiltonian the conditions are on

The corpus uses five objects on configuration space, plus the field-level operator that
EMERGENT-LIN owns. The owner's protocol (6588449082) names three objects.

| Id | Object | Source on `main` | How it is fixed |
|-|-|-|-|
| O1 | a Hermitian Ĥ with e^{−iĤ} = U_φ, the permutation unitary on 𝒞_V × 𝒞_H | `Main:276` | "any branch of log U_φ … defines one". The interpolation is "*additional structure*, chosen rather than derived", and continuous-time statements are conditional on the choice. Main fixes no branch and does not require the generator to be real. |
| O1-dil | the same Ĥ read through the configuration projectors P_i (ancilla-marginal form) | `Main:262` | as O1 |
| O2 | Ĥ_eff = H_V + Tr_H[V_int(1⊗ρ_H)], the bath-averaged generator on ℂ^{𝒞_V} | `Main:264`, `Main:348` | from a split H_tot = H_V + H_H + H_int (`Main:52`) of the chosen generator, with ρ_H the hidden prior. Up to a scalar shift it is the same for every split. |
| O3 | a Hermitian H' reproducing the observed T(t) (the reconstruction target), or a generator of the physically reduced dynamics | `Main:230`, `Main:348` | not fixed; it is the lemma's subject |
| O4 | the kernel path `driveQ = layerQ ∘ swapQ` | `Main:276`; [K] `driveQ_isContinuousPath`, `driveQ_one_eq_heisQ` (SecondOrderDrive); gates at SecondOrderCircuit:352–357 | derived, not chosen: a strongly continuous path of *-automorphisms from the identity to U_φ's Heisenberg action, with "no one-parameter-group law" and "no generator". See below. |
| L_obs | the observer-level field operator (e.g. Δ_g) | `SM:232` | EMERGENT-LIN's object (NL5); not a Hamiltonian on configuration space |

**O4 in detail** (from the definitions; label [R], checked against the source).
- Each gate is `unit g t = 1 + (e^{iπt} − 1)·proj g` with `proj g = (1 − g)/2`, that is,
  e^{iπtP} with P a real symmetric projection.
- The generator −πP commutes with complex conjugation K rather than anticommuting with it. So
  the path is non-real at non-integer t, and the real-structure argument W2 does not apply.
- Each layer is a one-parameter group whose generator −πΣP_i has spectrum in πℤ: highly
  degenerate, so (G1) fails for it.
- The composite path has no group law, so the lemma, which takes T(t) from e^{−iHt}, does not
  apply to O4 directly.
- O4's non-reality comes from the sign chosen in `unit`. The conjugate path is equally valid and
  gives the same transition probabilities.

**Two framing facts.**
- `Main:264` places the conditions on O2 ("the genericity conditions concern the *effective*
  visible-sector Hamiltonian"), while `Main:262` applies them to O1-dil.
- Continuous-time data T(t) at non-integer t exist only through a chosen interpolation
  (`Main:276`; `SM:232`), or through a continuous Hamiltonian-flow model (`Main:159`, `GR:298`).
  So the physical content of "T(t) for all t" is itself conditional.

**Nonlinear substratum.**
- A5 is a named conditional assumption, and nonlinear updates are admissible (`Main:370`;
  `Main:740` no longer lists it).
- O1, O1-dil, O2 and O4 are built from the permutation unitary U_φ or from the (xiii) update.
  U_φ is unitary for every bijection (`Main:272`). This is Koopman linearity, NL4 in
  EMERGENT-LIN's labels (`EL-AUDIT.md` §2, §3.2).
- So the objects exist for linear and nonlinear rules alike. Linearity of the rule (NL1) or of
  the observer field law (NL5) can bear on (G1)–(G4) only through the structure of the spectrum
  (W1, W5).

## 4. Derivations carried as proof obligations ([W], [R]; unreviewed as results)

**W1. Cycle structure of O1.**
- U_φ is a permutation matrix. Its eigenvalues are the union, over the cycles of φ, of the L-th
  roots of unity for each cycle length L. Each eigenvector of a cycle is supported on that cycle.
- Under the principal branch:
  - (G1) fails when φ has two or more cycles (eigenvalue 1 once per cycle);
  - (G2) fails when some cycle has length ≥ 3.
- Under any branch, (G3) fails when two cycles have different lengths: a configuration on one
  cycle has zero overlap with eigenvectors at phases its cycle lacks.
- `Main:262` records the (G2) failure as an idealization caveat.
- Per-eigenvector branch shifts (θ_a → θ_a + 2πk_a) can remove the (G1), (G2) and (G4) failures
  by choice. That makes them conventions of the interpolation, not properties of φ.
- None of this depends on linearity of φ.

**W2. Real-structure obstruction, scoped.** A statement about one family of branch choices, not
about OI's Ĥ.
- **The family B-REAL.** Hermitian Ĥ with e^{−iĤ} = U_φ and KĤK = −Ĥ, that is, Ĥ = iA with A a
  real antisymmetric logarithm of U_φ.
- **Parity.** Such an A exists iff U_φ ∈ exp(𝔰𝔬(N)) = SO(N), iff φ is an even permutation (an
  even number of even-length cycles).
  - For odd φ, every Hermitian generator is non-real. The −1 eigenspace W of U_φ has dimension
    equal to the number of even cycles, and it is invariant under K and Ĥ. On W the eigenvalues
    of Ĥ are π(2k+1), never 0. So KĤK = −Ĥ would pair them without fixed points, forcing dim W
    to be even.
  - Culver's condition [O] concerns general, possibly non-normal, real logarithms. B-REAL needs
    the antisymmetric one.
- **Canonicity.** The principal branch is B-REAL exactly when φ has no even-length cycles. With
  even cycles, the principal branch sends every −1 eigenvalue to +π and is non-real, and B-REAL
  must split them into ±π pairs, which is itself a choice. `Main:276` fixes neither a branch nor
  realness.
- **The lemma.** If Ĥ ∈ B-REAL, the antiunitary K maps an eigenvector at E to one at −E, so the
  spectrum is symmetric about 0. Write ω_{xy} = x − y for levels x, y, as in `Main:232`.
  - **(G2) fails for n ≥ 3.** Either 0 is a level and ω_{e,0} = e = ω_{0,−e}, or two pairs ±a,
    ±b give ω_{a,−b} = a + b = ω_{b,−a}.
  - **(G4) fails for n ≥ 4.** Under (G1) there are two pairs ±a, ±b with a ≠ ±b, both nonzero,
    and ω_{a,−b} + ω_{a,b} = 2a = ω_{a,−a}. This relates three distinct pairs and is not a
    triangle identity: the failure comes from (G4)'s own witness, not through (G2).
  - **(G4) holds at n = 3.** At n = 3, (G4) follows from (G1) for every spectrum: with gaps
    u, v and u + v, every relation among the three pairs is either the triangle identity or
    forces a zero gap. The lemma is still blocked at n = 3, because it needs (G2) for both
    Hamiltonians.
- **Inheritance.**
  - O1-dil inherits the symmetry directly.
  - O2 inherits it for every real symmetric ρ_H. The (a, b) entry of Tr_H[(1⊗ρ_H)(iA)] is
    iΣ_{jk} ρ_{kj} A_{(a,j),(b,k)}, which is antisymmetric under a ↔ b. The scalar shift from
    the split is 0 under B-REAL.
  - Each bath-conditioned Hamiltonian H_V + ⟨h|V_int|h⟩ (`Main:348` (i)) inherits it.
- **The partition mechanism does not remove it.** K = K_V ⊗ K_H preserves the visible/hidden
  factorization, so no real-prior trace-out removes the symmetry. `Main:264` (and PR #1702's
  rewrite of it) addresses unitary symmetries, not an antiunitary anti-symmetry.
- **Consequences on B-REAL** (φ even), for linear and nonlinear rules alike:
  - O1, O1-dil and O2 fail (G2) for n ≥ 3, and (G4) for n ≥ 4;
  - −Ĥ* = Ĥ, so the lemma's antiunitary alternative is trivial on the class.
- **Out of scope of W2:** odd φ, non-real branches, and O4.
- **Related records on `main`.** Neither states W2:
  - SL9 of `papers/oi_lattice_code/foundations/source_lift_probes.py` [EC];
  - [K] `permTheory_phase_ceiling` (#914 row 8).

**W2b [R]. Time-reversal route.** The reviewer's sketch, not yet checked as a proof.
- Every (xiii) rule is reversible: with R(a, b) = (b, a) on the two time slices,
  φ(a, b) = (b, F(b) − a), and RφR = φ⁻¹ (checked from the phase-space form at `Main:740`
  (xiii)). So U_R U_φ U_R = U_φ⁻¹.
- Any branch with log(U⁻¹) = −log U satisfies U_R Ĥ U_R = −Ĥ, a *unitary* anti-symmetry. The
  principal branch does, off the −1 eigenspace. The spectrum is then symmetric off that
  eigenspace whether or not the branch is real.
- R acts site by site. It factorizes as R_V ⊗ R_H only when both time slices of every site lie in
  the same sector. It does not for the companion realization of `SM:252` Lemma 1c, where the
  current field is visible and the retarded register hidden.
- Descent to O2 needs care. Under B-PRIN with a non-empty −1 eigenspace W (any even cycle),
  Ĥ = Ĥ_s + πP_W, with U_R Ĥ_s U_R = −Ĥ_s while P_W commutes with U_R. The trace-out mixes the
  two terms, so R_V Ĥ_eff R_V = −(Ĥ_s)_eff + π(P_W)_eff, which is not −Ĥ_eff because (P_W)_eff is
  nonzero and positive semidefinite. W2b therefore gives nothing for Ĥ_eff when φ has an even
  cycle, odd φ included.
- Without even cycles, B-PRIN is B-REAL, and W2 already covers O2 under every real prior.
- W2b's extra reach is therefore O1's spectrum off W, and non-real branches that pair conjugate
  eigenvalues through U_R rather than K. Whether anything reaches O2 when there are even cycles
  is left to plan Q1(c) and K1.

**W3. Ways round W2 and W2b.** Each needs an input that breaks the symmetry:
- **A non-real branch under B-ANY.** A convention: T(t) at non-integer t depends on the branch,
  and a 2π shift restores (G2) in the 3-cycle (plan C3). W2b may still apply.
- **Odd φ.** Non-reality is forced, but the placement of the −1 eigenvalues at π(2k+1) is a
  convention, and W2b may keep the rest of the spectrum symmetric.
- **O4.** Non-real only through the sign in `unit`, and it has no generator.
- **A positive-frequency complex structure J** (#1217):
  - J is available off the null modes, conditional on LIN and LIFT, and absent at the null modes
    of α = 1/d;
  - its energy-based selection is recorded as not supplied by OI's present access;
  - it lives on the field-level real lift, and no map on record carries it to O1 or O2.
- **A non-real reconstructed H' (O3).** No help: (G2) is required of both Hamiltonians.

No route on `main` has independent physical justification. Each is a convention or a
conditional candidate. Phase sourcing as such is #914 row 8's question, and J's sourcing is
#1217's.

**W4. The test cases of #1052.**
- The ring spectrum 2cos(2πk/N) fails (G1) through k ↔ N − k, before (G2) or (G4).
- Compressing the ring to an interval of n sites gives the open chain, spectrum 2cos(πk/(n+1)).
  This restores (G1). But hopping on a bipartite graph anticommutes with the on-site sublattice
  sign, which factorizes over sites, so the spectrum is symmetric. (G2) therefore fails exactly
  for n ≥ 3, and (G4) for n ≥ 4. Cyclotomic relations among the cosines may add further
  coincidences.
- These are single-particle operators (L_obs-type). The owner's protocol asks which object fails
  which condition, so the plan keeps them apart from O1–O4.
- Circulant Hamiltonians: the coefficient-data obstruction of #1051.

**W5. Additive spectra.**
- If the configuration-space generator is the quantization of a free (linear) field with mode
  frequencies ν_j, its levels are occupation-weighted sums of the ν_j. (G2) then fails as soon
  as two modes, or one mode occupied twice, are present.
- This is the only place where observer-level linearity (NL5) bears on (G2)/(G4). Nonlinear
  (interacting) observer dynamics is the generic way to remove additive coincidences, but it
  removes neither W2 nor W2b.
- Whether the observer field law is linear is EMERGENT-LIN's question. This unit would consume
  its object definitions, not its verdicts.

**W6. Coefficient route (the owner's candidate outcome).**
- For each frequency ω_kl the coefficient matrix c^{kl}_{ij} = V_ik V*_jk V_jl V*_il is rank
  one.
- For a triangle (k,l), (l,m), (k,m) the diagonal moduli satisfy
  |c^{kl}_{ii}|^{1/2}|c^{lm}_{ii}|^{1/2} / |c^{km}_{ii}|^{1/2} = |V_il|², which sums to 1 over i
  by unitarity. A pair-sharing test may therefore replace (G4) by a condition on eigenvectors.
- Limits:
  - flat moduli (circulants, #1051) make the test empty;
  - for a symmetric spectrum the mirror levels E, −E have conjugate (W2) or R-related (W2b)
    eigenvectors with equal moduli.
- Whether the test is sufficient, and under what condition, is open.

**W7. Counterexample to `Main:264`'s single-cycle parenthetical (hand-checked; to the owner now).**
- **Setup.**
  - φ is a single cycle of odd length 9, s_k ↦ s_{k+1 mod 9}.
  - The readout has n = 3 visible and m = 3 hidden values: visible value v(s_k) = k mod 3,
    hidden value h(s_k) = ⌊k/3⌋.
  - The hidden prior is uniform.
  - Branch convention: principal (eigenphases in (−π, π)). There are no even cycles, so this is
    the B-REAL branch.
- **Computation.**
  - Ĥ = Σ_j θ_j |f_j⟩⟨f_j| over the Fourier vectors of the cycle, with θ_j = 2πj/9 for
    j = −4, …, 4 (up to the overall sign convention of e^{∓iĤ}, which negates the spectrum and
    changes nothing below). Hence Ĥ_{kl} = g(k − l) with
    g(d) = (1/9)Σ_j θ_j e^{2πijd/9} = i·c_d, where c_d = (4π/81)Σ_{j=1}^{4} j·sin(2πjd/9) is
    real, and c_{−d} = −c_d.
  - The states with visible value a are k = a + 3h. So Ĥ_eff(a, b) = (1/3)Σ_h g(a − b) = g(a − b)
    for a, b ∈ {0, 1, 2}, that is, Ĥ_eff = i·A' with A' real antisymmetric,
    A'_{01} = A'_{12} = −c_1 and A'_{02} = −c_2.
  - Its eigenvalues are {−λ, 0, λ} with λ = √(2c_1² + c_2²).
  - c_1 = (4π/81)(sin 40° + 2 sin 80° + 3 sin 120° + 4 sin 160°) > 0, since every term is
    positive. So λ > 0.
- **Result.** The spectrum is {−λ, 0, λ}: non-degenerate, so (G1) holds, and equally spaced, so
  (G2) fails, since ω_{λ,0} = ω_{0,−λ}. (G4) holds, as at every n = 3 (W2).
- **What it refutes.** The sentence "the Hermitian effective generator Ĥ_eff has real
  eigenvalues that are not equally spaced, and retains non-degenerate gaps after the trace-out",
  for single-cycle hidden dynamics, read with the principal (here also real) branch and the
  uniform prior. The example also contradicts the claim that single-cycle hidden dynamics does
  not force (G2) failure systematically.
- **What it does not refute.**
  - The sentence under a non-real branch chosen to break the symmetry, which W1 shows makes (G2)
    a convention of the interpolation.
  - The phase-locking lemma itself.
  - The status of (G4).
- **Generalization (W2, not needed for the counterexample).** The same failure holds for any φ
  without even cycles, any real prior and any n ≥ 3.

## 5. Findings recorded for the owner

- **F1 (status strength).** `GR:589` states that the phase-locking hypotheses (G1)–(G4) "hold for
  all but a measure-zero set". `Main:264` labels (G4) a posited hypothesis, and #1052's safeguard
  states that failure on a measure-zero set does not derive it. The GR sentence presents
  genericity as holding. The #914 posit review records "fail only on a measure-zero set", which
  is accurate as a statement about measure.
- **F2 (counterexample; correction candidate, routed to the owner now).** W7 refutes `Main:264`'s
  single-cycle parenthetical under the principal branch and the uniform prior.
  - The Code Review Rules require correction or withdrawal of a refuted claim without delay. This
    unit makes no edit; the correction is a separate authorization.
  - A correction composes with PR #1702's rewrite of the same paragraph, which leaves the
    parenthetical unchanged.
  - §A.25 propagation is needed. Only `Main:264` carries the parenthetical in the inventory of
    §2; a corpus re-grep belongs to the correction unit.
- **F3 (scope of an argument).** `Main:264` says "we are not aware of a structural feature of the
  substratum that forces such failure systematically" (of (G2)). For the natural branches, the
  real structure of classical dynamics (W2, on even φ) is such a feature, and time reversal may be
  another (W2b, pending). This rests on W2 and is decided by plan Q1.
- **F4 (identifier collision; record only).** (G1)–(G4) also name the selection conditions of
  `verification/audits/foundations/r1-inf-20261119/RESULT.md`, and G1–G4 name gauge levels
  (finding F7 of the #1694 proposal). This unit's records write "(G4) of the phase-locking
  lemma".
- **F5 (concurrent edit).** PR #1702 (head `da07b60d`) rewrites `Main:264`'s symmetry sentences.
  Any correction this unit proposes composes with that text after it lands.
- **F6 (assumption-watch marker).** `Main:256`–`Main:262` rest on a generic-V hypothesis and
  record that "a real Hadamard V degenerates" the projector constraint. A real-structured Ĥ has
  eigenvectors in conjugate pairs, so W2 may bear on that hypothesis too. This is recorded, not
  investigated here.

## 6. Negative-claim searches (§A.19)

Over `papers/`, `book/`, `verification/` and `tools/` on `main`, excluding `.tex`/`.pdf`:
- **"(G4)", "triangle-genericity", "triangleGeneric", "G4-SOURCE".** The sites of §2 and the
  records listed there. No derivation of (G4) from substratum structure.
- **"purely imaginary", "real antisymmetric", "symmetric about 0", "real structure",
  "orthostochastic", "−H^* = H".** No statement of W2. The hits concern Juno mixing, the
  coboundary analysis, the minimal-repertoire colour algebra, `Main:459` (Hamiltonian flow has
  purely imaginary spectrum, used for recurrence), and unrelated convex-geometry controls.
- **"single-cycle", "equally spaced".** `source_lift_probes.py` SL8 (a single cycle has no
  source-lift deficit: "G2 failure costs nothing"), `bohr_frequency_probe.py` (frequency
  extraction on an equally spaced spectrum), and `canonical_measure_probe.py`. None computes the
  gaps of Ĥ_eff.
- **#914 body and comments; PRs #1695, #1696, #1698, #1699, #1700, #1702:** as in §0.

These searches support only the statements made here. They do not show that no other record
bears on the question.

## 7. Literature to check before closure attempts (Step 4 of the audit method)

From memory, not re-read [O]:
- antiunitary symmetries with K² = 1 and spectral pairing (Wigner); exp(𝔰𝔬(N)) = SO(N); real
  logarithms of real matrices (Culver 1966);
- the Koopman point spectrum of an ergodic system is a group (Halmos–von Neumann), the general
  form of W1's root-of-unity structure;
- homometric sets and Golomb rulers (Piccard; Bekir and Golomb 2007), the H-BG side;
- Hamiltonian identification from population or transition data, and orthostochastic matrices,
  for Q3 and Q5 of the plan.

## 8. Disposition of the review of draft 0

| Finding | Severity | Disposition |
|-|-|-|
| 1. (G4) half of W2 false at n = 3 | major | Applied: W2, W4, W7 state (G2) fails for n ≥ 3 and (G4) for n ≥ 4, and that (G4) holds at n = 3. The plan's Q1, D-OBS, C3 and K4 are corrected. |
| 2. W2's scope overstated; Main:276 fixes no branch | major | Applied: W2 is scoped to B-REAL, with the parity theorem, canonicity only without even cycles, and "Main:276 fixes neither a branch nor realness". The plan adds the 4-cycle control C3b. |
| 3. `driveQ` path missed | major | Applied: O4 added to §3, with its non-reality, πℤ layer spectra, (G1) failure and lack of a group law. Used as the plan's C4 fixture. |
| 4. F2 is refuted, not open | major | Applied: W7 gives the counterexample, and F2 routes it to the owner now as a correction candidate composed with PR #1702. Plan Q1(b) is removed from the open questions. |
| 5. Time-reversal route | medium | Applied: W2b added, with the condition that R factorizes only when a site's slices share a sector. Plan Q1(c) and Q2(a) test it. |
| 6. #914 row 8 coordination | medium | Applied: §0, W3, and the plan's §8 boundary. |
| 7. Wrong PR for the gauge edit | medium | Applied: PR #1702, head `da07b60d`, in §0, F2 and F5, and in the plan. |
| 8. Controls | low | Applied in the plan: C1 names its matrix; C2 requires (G4) to fail for both spectra; C3 gains a (G4) clause; C4 uses O4. |
| 9. Computations mis-sized | low | Applied in the plan: K1 repurposed to the principal branch on all permutations; K2 recounted and marked as candidate-only; K4 restated with (G2). |
| 10. Nits (N-1, Main:256 marker, criterion 2) | nit | Applied: B-REAL says "real antisymmetric logarithm"; F6 is added; D-WEAK no longer claims criterion 2 as written. |
| Delta D-1. W2b's descent to O2 overreaches when φ has an even cycle | low–medium | Applied: W2b now states the Ĥ_s + πP_W decomposition, gives no O2 conclusion when there is an even cycle (odd φ included), and leaves that case to plan Q1(c) and K1. |
| Delta N-1. (G4) at n = 3 follows from (G1) | nit | Applied in W2, with the general reason. |
| Delta N-2. K1's cost | nit | Applied in the plan (§7). |
