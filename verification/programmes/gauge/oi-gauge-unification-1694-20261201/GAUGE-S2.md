# OI-GAUGE-UNIFICATION (#1694), step S2: QM phase and representation freedoms

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. Result note of plan step S2
  (`GAUGE-PLAN.md`, revision 2, at `e708e850`), executed on the reviewed S1 note `GAUGE-S1.md`
  (accepted with nits; nits applied, Proposition 4.4 restated as non-exhaustion). Nothing here
  changes a manuscript statement or a status, adopts a premise, or is a premise of an established
  claim (AGENTS.md §A.46 item 7). The plan's procedure (§6) has no separate review of S2; S5's review
  covers it.
- **Authorization.** #1694 comment 7309074522 (`amaybaum`, 2026-12-01T11:02:06Z): "Approve the
  independently reviewed and revised plan for execution. Preserve all three outcome classes …" and
  "Proceed with the approved #1694 … plans". Scope: S2 only. No computation, manuscript change,
  framework premise, commit, push or GitHub write.
- **Goal link (§A.47).** Serves #1694 (objective 2). S2 decides, per datum, whether the QM phase and
  representation freedoms are images of S1's substratum morphisms or fibre symmetries of a
  representation map only. It does not decide S3–S5.
- **Boundary (#914).** S2 sources no phase, interpolation, instrument or coherent completion; it uses
  E2.4–E2.7 at their stated scope. Where a question needs such an object, S2 stops at that point and
  names the blocking step.
- **Pin and notation.** As in `GAUGE-S1.md` §0 (`main` `29e3f44b`; audit line notation; layers K, A,
  D, R, P, O). S1's data `D^coh`, `D^pop`, `D^comb`, `D^bw`, its morphisms (i), (i′), (iii), (J) and
  its propositions are cited as "S1 §n". Results produced here are A or D.

## 1. Outcomes

| Question | Outcome | Layer |
| --- | --- | --- |
| Q2a, G1ₛ | Positive on its stated class at the continuous-time population datum of a visible Hamiltonian, conditional on H-BG (or with (G4) for one Hamiltonian). That datum is not one of S1's realization data. At S1's discrete-time `D^pop` the G1ₛ orbit is a strictly smaller set than the Hamiltonian fibre (Example S2-1); whether it is the fibre at the one-step-unitary level is open. | K (fibre ⊆ orbit, from H-BG), A (orbit ⊆ fibre; strictness) |
| Q2a, phase-locking rephasing | Strict form: positive under (G1)–(G4); acting on the Hamiltonian it coincides with G1ₛ's diagonal part. Ancilla-marginal form: at fixed configuration projectors, the residual is the block-diagonal group `𝔅 = ∏_i U(m)` (with shift and the antiunitary branch). `𝔅` is a fibre symmetry at every time set (A); that it is the whole fibre is local and generic (seven certified block structures, continuous time). Partial. | A; corpus exact computation |
| Q2a, coherent-completion fibre | Positive on its stated class: exactly `PU ⋊ ℤ₂`. It lives on completion tables, which are not realization data. | K, A |
| Q2b | Through the data: negative for "induced" on every assignment of QM models that factors through `D_I` (S1 morphisms act as the identity on the fibre). Through the canonical dilation: a functor `F_dil` exists on S1's carrier-map morphisms, with image the hidden permutations in `𝔅` and decoupled tensor factors. G1ₛ's diagonal part, the global phase and the transpose branch have no preimage except the identity (negative for "induced" on finite permutation realizations). `F_dil` is undefined on (J). The completion fibre is inconclusive: no realization-to-completion assignment exists in the corpus. | A, with K inputs |
| Q2c | With hidden preparations admitted, (i), hidden-unitary conjugation and `𝔅` shrink to the stabilizers of the prepared hidden states. With coherent visible preparations or effects, G1ₛ acting on the Hamiltonian alone is not invisible (Example S2-3); what remains is the completion-level `PU ⋊ ℤ₂` acting on the whole representation, and its transpose branch survives every operational enlargement. | A, K |
| Failure clause | Invoked: E2.4's and E2.5's fibre characterizations do not apply to S1's realization data (continuous time; completion tables; permutation dilations outside the genericity class). Q2a is answered per datum and Q2b is restricted as the plan prescribes. | A |
| Controls | K4, K5 accounted; K2, K3, K6 behave as stated. | K, A |

## 2. Representation maps, per datum

Each map sends a class of QM models to a table; a **fibre symmetry** is a transformation of models
that preserves the map; it is **exact** on a class when the fibres are exactly its orbits there. Both
directions are stated separately (§A.34).

| Map | Models | Datum | Source |
| --- | --- | --- | --- |
| `Rep^H_ℝ` | Hermitian `H` on `ℂ^n` (strict form) | `T_ij(t) = \|⟨i\|e^{-iHt}\|j⟩\|²`, `t ∈ ℝ` | E2.2, E2.4 |
| `Rep^H_ℕ` | the same | `T_ij(kΔt)`, `k ∈ ℕ`: S1's `D^pop` with trivial hidden sector | S1 §2.2 |
| `Rep^Θ` | unitary `Θ` | `T_ij = \|Θ_ij\|²`, one time | E2.1 |
| `Rep^dil_pop` | unitary `U` on `ℂ^n ⊗ ℂ^m`, projectors `P_i = \|i⟩⟨i\| ⊗ 1`, uniform ancilla | `T_ij(t) = (1/m)·Tr[P_j U^t P_i U^{-t}]`: S1's `D^pop` | Main §3.1 extension; S1 |
| `Rep^dil_coh` | the same | `Φ_t(ρ) = Tr_anc[U^t(ρ ⊗ 1/m)U^{-t}]`: S1's `D^coh` | S1; `familyAt` |
| `Rep^comp` | OI-compatible coherent completions with menus | `Tr(G_i σ_k)` | E2.5 |

A realization `x = (C_H, ω_unif, φ)` has a **canonical dilation** `M_dil(x) = (U_φ, {P_i})` with
`m = |C_H|`; then `Rep^dil_pop(M_dil(x)) = D^pop(x)` and `Rep^dil_coh(M_dil(x)) = D^coh(x)` (A, by
definition). No other QM model is attached to a realization in the corpus without a choice: a
Hamiltonian needs a logarithm of `U_φ` (an interpolation), `Θ` exists without a construction, and a
completion's existence is open (`GR:190`).

## 3. Q2a: are the freedoms exactly fibre symmetries?

### 3.1 G1ₛ

**Proposition 3.1.** *On the class of `GR:174` (`n ≥ 3`, distinct nonzero gaps, non-vanishing
configuration-basis overlaps), the fibres of `Rep^H_ℝ` are exactly the orbits of the group generated
by `H ↦ DHD†` (diagonal unitary `D`), `H ↦ H + E_0` and `H ↦ −H̄`.* Orbit ⊆ fibre: A (`GR:178`: shift
gives a global phase; `D` commutes with configuration projectors; `−H̄` conjugates the propagator
entrywise). Fibre ⊆ orbit: K from H-BG (`twoBranch_of_BGSignedClassification`,
`twoBranch_of_signed_spectral_classification`), H-BG unproved; or K under (G4) for one of the pair
(`twoBranch_of_triangleGeneric`). Kind C. Every conclusion below that uses the fibre ⊆ orbit
direction carries H-BG or (G4).

**Proposition 3.2 (discrete time).** *At `Rep^H_ℕ` the G1ₛ orbit is strictly contained in the
fibre, on the same class.* A: Example S2-1 (a level shifted by `2π/Δt` changes the gap set and leaves
`e^{-iHkΔt}` unchanged for every `k ∈ ℕ`). The analogue of Proposition 3.1 for one-step unitaries
(`U ↦ (|U^k_ij|²)_k`, eigenphase gaps on the circle) is not stated in the corpus and is not derived
here: open.

**Proposition 3.3 (realization dilations are outside the class).** *For every permutation unitary on
`N ≥ 3` states, either the spectrum is degenerate (two or more cycles share the eigenvalue 1) or the
eigenphase gaps are degenerate (one cycle of length `N`: equally spaced eigenphases, the gap
`2π/N` occurring `N − 1 ≥ 2` times).* A. So the hypotheses of E2.2 and E2.4 fail for every canonical
dilation `U_φ` of a realization with `|C_V × C_H| ≥ 3`, at discrete time; `Main:262` records the same
"idealized limit" boundary. A logarithm of `U_φ` with distinct gaps can be chosen, but that choice is
an interpolation the substratum does not supply (§0 boundary).

### 3.2 The phase-locking rephasing

**Strict form.** Under (G1)–(G4), the residual `φ_ik ↦ φ_ik + α_i + β_k` acts on `H = V diag(E) V†`
as `H ↦ D_α H D_α†` (the `β_k` cancel); with the shift and the antiunitary branch this is the G1ₛ
group. Positive (K: `twoBranch_of_triangleGeneric`), at `Rep^H_ℝ`, with the caveats of Propositions
3.2–3.3.

**Ancilla-marginal form.** Let `𝔅 = {Y unitary : Y P_i Y† = P_i ∀ i} = ⊕_i U(ℂ^m)`, the unitaries
block-diagonal over the visible index. (As a set this is Track B's `LeftFibreGroup`,
`TwoSidedGauge.lean`; Track B uses it by left multiplication at an anchored pure-reference interface,
and no result is transferred from there.)

**Lemma 3.4.** *(a) For `Y ∈ 𝔅`, conjugation `U ↦ YUY†` preserves `Rep^dil_pop` at every time set
(`ℕ` or `ℝ`).* A: `Tr[P_j YU^tY† P_i YU^{-t}Y†] = Tr[(Y†P_jY)U^t(Y†P_iY)U^{-t}]`.
*(b) Fix the projectors. Two dilated Hamiltonians `Ĥ`, `Ĥ'` have the same eigen-coordinates
`(E_a, M_i[a,b] = ⟨a|P_i|b⟩)` for suitable eigenbases if and only if `Ĥ' = YĤY†` for some `Y ∈ 𝔅`.*
A. Forward: `Y|a⟩ = |a'⟩` gives `YĤY† = Ĥ'` and `⟨a'|YP_iY†|b'⟩ = M_i[a,b] = ⟨a'|P_i|b'⟩`, so
`YP_iY† = P_i`. Backward: `Y ∈ 𝔅` carries eigenvectors to eigenvectors and leaves every `M_i[a,b]`
unchanged.

**Proposition 3.5.** *At `Rep^dil_pop` with continuous time, at fixed projectors, the fibre through a
generic `Ĥ` is, locally, the set `{YĤY† + E_0} ∪ {antiunitary image}` with `Y ∈ 𝔅`.* Layer: Lemma
3.4 (A) combined with the corpus's ancilla-marginal extension of the phase-locking lemma (`Main:262`:
the data fix the eigen-coordinates up to shift, coboundary phases, relabelling and reflection;
generic and local; certified in exact arithmetic at
`(n, m) ∈ {(2,2), (3,2), (2,3), (4,2), (2,4), (3,3), (3,4)}`). The coboundary phases act trivially on
the pair `(Ĥ, {P_i})`. Partial: no global, uniform-in-`(n, m)` or discrete-time statement; and by
Proposition 3.3 the genericity hypotheses fail at realization dilations. At `m = 1`, `𝔅` is the
diagonal unitary group, G1ₛ's `D`.

**At the coherent datum.** `1 ⊗ U(m) ⊂ 𝔅` preserves `Rep^dil_coh` (K: `familyAt_hiddenConjugate`).
A visible diagonal `D ⊗ 1` does not in general (Example S2-3: with `m = 1`, `Φ_1 = Ad_X` becomes
`Ad_{DXD†} = Ad_Y` for `D = diag(1, i)`); neither does a fibre-dependent element (S1 Example E2).
So G1ₛ's diagonal part is a fibre symmetry of the population data and not of the coherent data.

### 3.3 The coherent-completion fibre

**Proposition 3.6.** *On the class of `GR:194`, the fibres of `Rep^comp` are exactly the orbits of
`X ↦ WXW†` and `X ↦ WX^TW†` (`PU ⋊ ℤ₂`), applied to menus and states together.* Fibre ⊆ orbit: K
(`sameData_unitary_or_transpose`). Orbit ⊆ fibre: A (`Tr(WGW†·WσW†) = Tr(Gσ)`;
`Tr(G^Tσ^T) = Tr(σG)`). Kind C. The class is existing completions (existence open, `GR:190`). The
datum is a completion table; its relation to S1's realization data, in particular to `D^comb`, is
not established (S1 O3 open) and is #914's sourcing question.

### 3.4 The other freedoms (classification)

| Freedom | Acts on | `D^pop` (S1, discrete) | `Rep^H_ℝ` | `D^coh` | Completion table | Kind |
| --- | --- | --- | --- | --- | --- | --- |
| G1ₛ diagonal `D` | `H` / `D ⊗ 1` on dilations | sound (A) | exact (K\|H-BG) | not a symmetry (S2-3) | only as part of `PU` on the whole representation | C |
| shift `E_0` / global phase (E2.9) | `H`, `U` | sound | exact (with the above) | sound (`Ad` ignores phases) | sound | C; identity on `(S, φ)` (`Sub:288`) |
| antiunitary branch | `H`, `U` | sound (A) | exact (K\|H-BG) | sound as simultaneous transpose (K: `circuit_invariance`) | the transpose branch (K) | C |
| strict rephasing (E2.2) | `V`, `H` | as G1ₛ | exact under (G4) (K) | as G1ₛ | — | C |
| `𝔅` (dilated E2.2) | dilations | sound (A); exact locally and generically (Prop. 3.5) | — | only `1 ⊗ U(m)` | — | C |
| `Θ` entrywise phases (E2.1) | `Θ` | sound for `D_1ΘD_2` at one time (A) | — | — | — | C; fibre not classified in the corpus (O) |
| coherent-lift gauge (E2.7) | anchored dilations | — | — | — | — | C at its own anchored, pure-reference interface (K); not compared with S1's uniform-prior data |
| hidden unitary on dilations (E2.8) | unitary realizations | sound | — | sound (K); not exhaustive (S1 Prop. 4.4; `ST3_pairC`) | — | C; 9.7b's exactness is for minimal pure-reference dilations, not OI's mixed reference (`Str:616`) |
| `PU ⋊ ℤ₂` (E2.5) | completions | — | — | — | exact (K, A) | C |
| descended symmetries (E2.10) | states | — | — | — | — | Y: a factorized symmetry `S_V ⊗ S_H` with `YUY† = U` fixes the model and moves the preparation; F4's "precisely gauge" is not supported |

No QM freedom is R or L: each acts on a representation only (plan §1.1 tie-break).

## 4. Q2b: is there a map `F` from S1 morphisms to these fibre symmetries?

**Proposition 4.1 (assignments through the data).** *Let `M` assign to each realization a model in
`Rep^{-1}(D_I(x))` and factor through `D_I`. Then for every S1 morphism `f : x' → x`, `M(x') = M(x)`,
and the only map `F` with `F(f)·M(x') = M(x)` that is uniform in `f` is the identity on the fibre.*
A (S1 morphisms preserve `D_I`, S1 Lemma 4.1). Outcome: negative for "induced" on the class of
data-factoring assignments, at every datum. Any reconstruction from data (for example the
phase-locking reconstruction with its gauge fixing `φ_1k = φ_i1 = 0`) is in this class.

**Proposition 4.2 (canonical dilation).** *Define `F_dil` on S1's carrier-map morphisms by
`F_dil(r_σ) = Ad(1 ⊗ P_σ)`, `F_dil(r_{(σ_v)}) = Ad(⊕_v P_{σ_v})` for (i′), and
`F_dil(p_A) =` removal of the decoupled tensor factor `U ↦ U ⊗ W_ψ` (in reverse). Then:
(a) `F_dil(f)` carries `M_dil(x')` to `M_dil(x)`; (b) `F_dil` respects identities and composition;
(c) it is faithful on (i) and (i′); (d) its image in `𝔅` is the hidden permutations: `1 ⊗ Sym(C_H)`
on the coherent category and `⊕_v Sym(C_H)` on the population category; (e) the image meets the
visible diagonal `U(1)^n ⊗ 1` (G1ₛ's `D`, scalars included) only in the identity; (f) `F_dil` is not
defined on (J), which is a map of site sets with no map between the two dilation spaces.*
A: (a) is the definition of conjugation; (b) `P_{σ∘τ} = P_σ P_τ` fibrewise, and the normal form of S1
Lemma 4.2(a) transfers (`P_{(τ_2 × id)∘τ_1} = (P_{τ_2} ⊗ 1)P_{τ_1}`); (c) `P_σ = 1` only for
`σ = id`; (e) a permutation matrix that is diagonal with unimodular entries is the identity.

**Verdicts under the decision rule.**

| Target | Verdict | Basis |
| --- | --- | --- |
| G1ₛ at `Rep^H_ℝ` (strict form) | not induced, on data-factoring assignments | Prop. 4.1; with a trivial hidden sector, S1's fixed-carrier morphisms are identities; no realization-to-Hamiltonian assignment without an interpolation exists (Prop. 3.3, §0 boundary) |
| G1ₛ's diagonal part as `D ⊗ 1` in `𝔅`, global phase, transpose branch | not induced on finite permutation realizations | Prop. 4.2(e): no preimage except the identity; transpose branch: no unitary implements it (K4) |
| `𝔅` at `D^pop` (dilated phase-locking residual) | induced on the hidden-permutation subgroup: `F_dil` exhibited, a functor on S1's carrier-map morphisms, image identified (Prop. 4.2(d)); not induced on the visible-diagonal part | Prop. 4.2; partial (domain excludes (J); exactness of `𝔅` as the fibre does not reach permutation dilations, Prop. 3.3) |
| coboundary phases (ancilla form) | not induced | `F_dil` leaves every `M_i[a,b]` and `E_a` unchanged (Lemma 3.4(b)) |
| `1 ⊗ U(m)` at `D^coh` (E2.8-type) | induced on `1 ⊗ Sym(C_H)` | Prop. 4.2 on the coherent category |
| completion fibre `PU ⋊ ℤ₂` | inconclusive | blocking step: no realization-to-completion assignment; existence open (`GR:190`); sourcing is #914's |
| `Θ` phases (E2.1) | not induced on data-factoring assignments; otherwise inconclusive | Prop. 4.1; no construction of `Θ` from a realization |

**On the content of the positive verdicts.** `F_dil(r_σ) = Ad(1 ⊗ P_σ)` is S1's relabelling written on
the dilation space. The verdict "induced" for `𝔅` therefore records an inclusion of S1's morphisms
in a fibre-symmetry group of the population representation map, not a derivation of a QM freedom
from them: the elements that distinguish G1ₛ (the visible diagonal phases) are exactly those with no
preimage. That S1's relabellings and the dilated D-gauge sit in one group `𝔅`, the commutant of the
configuration projectors, which preserves `D^pop`, is the structural fact S5 receives (S5's §1.2(b)
test decides what it is worth; S2 does not).

**Well-definedness on classes (S1 Proposition 4.4).** `F_dil` is defined on morphisms, not on
`D^coh`-equivalence classes. It has no extension assigning a unitary conjugation to every
`D^coh`-equal pair: Pair C has equal `D^coh` and no unitary `G` with `U' = GUG†` (K: `ST3_pairC`).

## 5. Q2c: fixed-interface invariance versus operational equivalence

- **Hidden preparations admitted (K6).** (i) becomes L at fixed `I` (S1 Example E4); hidden-unitary
  conjugation and `𝔅` preserve the data only when they fix each prepared hidden state (A: a rooted
  preparation `|i⟩⟨i| ⊗ ρ_H` is moved to `|i⟩⟨i| ⊗ Y_i ρ_H Y_i†`). This is the off-reference behaviour
  of `Str:668`.
- **Coherent visible preparations or effects.** G1ₛ acting on the Hamiltonian alone is not invisible:
  Example S2-3 (`H = σ_x`, `D = diag(1, i)`, `DHD† = σ_y`; preparation and effect `|+⟩` give
  probabilities `1` and `cos²t`). The data class of E2.4 is configuration-diagonal, and its D-gauge is
  invisible only there (A).
- **What remains C operationally.** At the completion level, `PU ⋊ ℤ₂` acting on menus and states
  together (K, Prop. 3.6). Its transpose branch survives every enlargement to preparations,
  instruments, adaptive circuits and effects (K: `circuit_invariance`, `string_invariance`). The
  energy shift and global phase remain C at every datum.
- **Population versus coherent data.** `𝔅` is C at `D^pop` and only its subgroup `1 ⊗ U(m)` is C at
  `D^coh`; fibre-dependent hidden permutations follow the same split (K2).

## 6. Controls

| Control | Required behaviour | Observed |
| --- | --- | --- |
| K4 | a map into the unitary part says where the transpose branch goes | `F_dil` lands in unitaries; the transpose branch has no preimage (no unitary implements it, `GR:200`, K) |
| K5 | a map onto G1ₛ accounts for the emergent global phase | no map onto G1ₛ is claimed; scalars meet the image of `F_dil` only in `1` (Prop. 4.2(e)); the phase is the identity on `(S, φ)` (`Sub:288`) |
| K2 | the population/coherent split is kept | (i′) maps into `𝔅` and preserves `D^pop`, not `D^coh` |
| K3 | no claim "equal family ⇒ conjugate" | §4, last paragraph |
| K6 | the relation changes when the hidden sector is preparable | §5 |

## 7. Worked examples (exact, by hand)

- **S2-1 (aliasing).** `V` the `3 × 3` Fourier matrix (all overlaps `1/√3`), `Δt = 1`,
  `H = V diag(0, 1, 3) V†`, `H' = V diag(0, 1 + 2π, 3) V†`. Both lie in the class of `GR:174` (gaps
  `{1, 2, 3}` and `{1 + 2π, 3, 2π − 2}`, distinct and nonzero). `e^{-iH'k} = e^{-iHk}` for every
  `k ∈ ℕ`, so `Rep^H_ℕ` agrees; the gap sets differ, and G1ₛ preserves the gap set up to sign, so `H'`
  is not in the orbit of `H`.
- **S2-2 (permutation spectra).** Proposition 3.3's dichotomy: `N ≥ 3` points; two cycles share the
  eigenvalue `1`; one `N`-cycle has eigenphases `2πk/N` and the gap `2π/N` occurs `N − 1` times.
- **S2-3 (D-gauge and coherence).** `H = σ_x`, `D = diag(1, i)`: `DσxD† = σ_y`.
  `|⟨+|e^{-iσ_x t}|+⟩|² = 1`, `|⟨+|e^{-iσ_y t}|+⟩|² = cos²t`. At `m = 1` the coherent channels
  `Ad_X` and `Ad_{σ_y}` differ although every configuration-basis transition probability agrees.

## 8. Established, open, and what is carried

**Established here (A, or K inputs with A steps; unreviewed):** Propositions 3.2, 3.3, Lemma 3.4,
Propositions 4.1, 4.2, the classification table §3.4, the Q2c statements and Examples S2-1 to S2-3.
Propositions 3.1 and 3.6 restate corpus theorems at their scope; Proposition 3.5 combines Lemma 3.4
with the corpus's generic-local statement.

**Open:** the one-step-unitary (discrete-time) analogue of E2.4; a global or uniform form of
Proposition 3.5; the fibre of `Θ ↦ |Θ|²` at one time; any realization-to-completion or
realization-to-Hamiltonian assignment (sourcing, #914); `F_dil` on (J).

**For S5:** (1) The QM freedoms are fibre symmetries of representation maps (kind C) at their own
data; none is the image of a substratum morphism except the hidden-permutation part of `𝔅`, which
is S1's relabellings written on the dilation. (2) `𝔅` contains both that image and G1ₛ's dilated
diagonal part, intersecting trivially; it preserves `D^pop` and, in its `1 ⊗ U(m)` part, `D^coh`.
Whether this meets §1.2(b) is S5's test. (3) Every G1ₛ conclusion carries H-BG or (G4) and the
continuous-time datum; every completion conclusion carries completion existence. (4) Findings for
#914 (O-PHASE, LIFT): Proposition 3.3 and Example S2-1 locate where an interpolation choice enters
between S1's discrete data and E2.4; reported, not acted on. (5) Finding F4 (`Main:264`): §3.4's
E2.10 row confirms the symmetry/redundancy distinction at S1's datum.
