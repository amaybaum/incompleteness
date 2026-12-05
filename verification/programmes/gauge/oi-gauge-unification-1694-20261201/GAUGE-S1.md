# OI-GAUGE-UNIFICATION (#1694), step S1: the observational-equivalence structure

## 0. Standing

- **Status.** WIP / UNVERIFIED. Paper-only, model-written. Result note of plan step S1
  (`GAUGE-PLAN.md`, revision 2, at commit `e708e850`), for the one independent review of the S1
  note that the plan (§6) requires before S2–S4 rely on it. Nothing here changes a manuscript
  statement or a status, adopts a premise, or is a premise of an established claim (AGENTS.md §A.46
  item 7).
- **Authorization.** Executed for the designated writer of #1694 under the owner's plan approval,
  #1694 comment 7309074522 (`amaybaum`, 2026-12-01T11:02:06Z): "Approve the independently reviewed
  and revised plan for execution. Preserve all three outcome classes …" and "Proceed with the
  approved #1694 … plans". Scope: S1 only. No computation, manuscript change, new framework premise, commit,
  push or GitHub write.
- **Goal link (§A.47).** Serves #1694 (objective 1). S1 decides which observational datum and which
  algebraic structure S2–S4 use, and whether a principle `P` is named for class (a). It does not
  decide S2–S5.
- **Pin and notation.** Corpus references are to `main` at `29e3f44b1e624b66fa7e289b5e11afb80cd2019d`,
  in the audit's line notation (`Sub:n`, `Main:n`, `GR:n`, `SM:n`, `Str:n`, `Meth:n`). Kernel
  identifiers are in `verification/lean-mathlib/OIBridge/SemigroupTransfer.lean` unless another
  module is named; their statements were read at the pin; nothing was built. Audit entries (E·),
  findings (F·), gaps (G·) and controls (K·) are those of `GAUGE-AUDIT.md` and `GAUGE-PLAN.md`.
  Levels use the audit's G1ₛ–G4ₛ.
- **Evidence labels.** The audit's: K (kernel theorem, for the statement it proves), A (exact
  algebra, checkable by hand), D (paper derivation), R (reviewed record), P (proposal), O (open).
  Every result produced in this note is A or D and is labelled so; K is used only for existing
  kernel theorems. Each proposition states its hypotheses, its scope and, for any biconditional,
  each direction separately (§A.34). The worked examples used as counterexamples are in §10; each is
  a finite permutation system checked by hand through the coherence formula of Main §3.2's
  Corollary (measurable hidden carrier), part (a) (`Main:338`).

## 1. Outcomes

| Question | Outcome | Layer |
| --- | --- | --- |
| Q1a | Positive. One interface-indexed datum `D_I` is defined with all listed data as special cases (E2.5 as the same table format evaluated on completions). `D_I`-equality is an equivalence relation. Eight implications among the data are proved; four strictnesses are proved (O1, O2, O6, O8), two are open (O3, O7) and two are not examined (O4, O5). | A |
| Q1b | Positive for type (γ), in the plan's list sense (§4.3), at the coherent datum and at the population datum per horizon; (α) and (β) refuted for the generated structure. (i) after (iii) is a datum-preserving morphism at a non-uniform enlarged prior exactly when the relabelling transports (or stabilizes) the prior; with the prior held fixed it fails (counterexample). The generated equivalence relation is contained in `D_I`-equality (sound); at the coherent datum it does not exhaust `D_I`-equality (Proposition 4.4), so (γ) is not a completeness statement. | A, with K inputs |
| Q1c | Negative on the class of interfaces whose readouts resolve the visible configuration: family (ii) is not a map of data. Inconclusive for coarser readouts; blocking step: the cross-alphabet correspondence `SM:94` does not construct. | A; O |
| Q1d | Nested: positive in the direction `D_{I'}`-equivalence ⇒ `D_I`-equivalence; negative for the converse (counterexample). Non-nested: neither equivalence implies the other (counterexamples); they are related only through common nested coarsenings or refinements, when the compatibility conditions of Proposition 6.3 hold. H-OBS is not needed and is not named. | A |
| Q1e | Positive. The relational datum `D_I^rel` is defined without hypothesis; a naturality lemma makes it the coordinate datum modulo transported visible labels. Each existing datum is placed as relational or label-dependent. | A |
| S1 note | No principle `P` is named in this note. By owner decision a `P` may be introduced after S1: "Allow principle P to be introduced after S1, provided its independent physical justification, extra consequence and evaluation criteria are fixed before testing against material not used to formulate it" (#1694 comment 7309633108, `amaybaum`, 2026-12-01T11:25:53Z); all three outcome classes stay reachable (§11). | — |
| Controls | K1, K2, K3, K6 behave as stated. | K, A |

## 2. Definitions

### 2.1 Interface

An **interface** is `I = (𝒫, Π, 𝔓, 𝔄, α, n)`:

- `𝒫`: a partition of the carrier into a visible factor with fixed finite configuration space `C_V`
  and a hidden factor; for site-structured systems, a partition `V ⊔ H` of the site set, `C_V`
  being the product of the visible sites' alphabets.
- `Π`: the hidden prior class, an assignment to each hidden carrier `C_H` of a set `Π(C_H)` of
  normalized states on `ℓ²(C_H)` (density matrices; diagonal for a classical prior), possibly
  conditional on the visible start as in `Main:86`. Examples: uniform priors; normalized product
  priors. A class is **transport-closed** when `P_σ ω P_σ† ∈ Π(C_H)` for every `ω ∈ Π(C_H)` and
  every bijection `σ` of `C_H`, and **product-closed** for a set `Σ` of factor states when
  `ω ⊗ σ_A ∈ Π(C_H × A)` for `ω ∈ Π(C_H)`, `σ_A ∈ Σ`.
- `𝔓`: the admissible visible preparations (all states on `ℓ²(C_V)`, or rooted basis states `δ_i`),
  each combined with the realization's hidden prior; optionally hidden preparations (§9, K6).
- `𝔄`: the readouts: an observable algebra `𝒜_V ⊆ B(ℓ²(C_V))`, or the visible configuration basis.
- `α`: the access level: one-time; multi-time passive (readout without intervention); multi-time with
  a specified instrument menu acting on the visible factor; block-word (formal, not claimed
  accessible; E1.8).
- `n ∈ ℕ ∪ {∞}`: the time horizon (number of update steps, or word length).

Two interfaces are **the same** when every component coincides; in particular they share `C_V`.

### 2.2 Models and the datum

A **realization** at `I` is `x = (C_H, ω, φ)` with `C_H` finite, `ω ∈ Π(C_H)` and `φ` a bijection of
`C_V × C_H`; `U_φ` is its permutation unitary. (Measurable hidden carriers and infinite deep sectors
are used only where a cited source covers them.) A **completion** at `I` is a representation
carrying the visible-side objects that `I`'s labels name (menus `{G_i}`, states `{σ_k}`), as in
`GR:194`.

`Tab_I` is the set of tables indexed by `I`'s labels. The **datum** is the evaluation map
`D_I : (realizations at I) ⊔ (completions at I) → Tab_I`. On a realization it is computed through
the dilation, the hidden factor never being re-prepared between steps:

- one-time, `𝔓` all states, `𝔄 = 𝒜_V`: the coherent family
  `Φ_t(ρ) = Tr_H[U^t (ρ ⊗ ω) U^{-t}]`, `0 ≤ t ≤ n`, read on `𝒜_V` (written `D^coh`);
- one-time, rooted preparations, basis readout: `T_ij(t) = ⟨j|Φ_t(|i⟩⟨i|)|j⟩`, `t ≤ n`
  (written `D^pop`);
- multi-time with instrument menu `𝔐`: `Tr[(a ⊗ 1)(𝒰 ∘ (ℐ_k ⊗ id) ∘ ⋯ ∘ (ℐ_1 ⊗ id) ∘ 𝒰)(ρ ⊗ ω)]`,
  `𝒰 = Ad_{U}`, `ℐ_j ∈ 𝔐`, total length `≤ n` (written `D^comb`);
- multi-time passive: the law of the readout words `(r(X_0), …, r(X_m))`, `m ≤ n`, under the joint
  initial law (written `D^pas`);
- block-word: `Tr w(U)` for words `w` in the visible blocks `U_{vw}` and their adjoints (written
  `D^bw`; it uses no prior).

On a completion, `D_I` is the expectation table `Tr(G_i σ_k)` indexed by the menu labels.

## 3. Q1a: the datum, the relation and the order of the data

**Proposition 3.1 (equivalence).** *At a fixed interface `I`, the relation `x ≈_I x' ⟺ D_I(x) =
D_I(x')` is an equivalence relation on the models at `I`.* Layer A (equality of values of a
function). Scope: models at one `I`; data at different `I` are not elements of one `Tab_I` (§5, §6,
§7). Structure's `∼_obs` (Definition 9.3), which requires a `*`-isomorphism `θ`, is also an
equivalence relation (A: `*`-isomorphisms compose and invert).

**Special cases.**

| Audit datum | Instance of `D_I` | Note |
| --- | --- | --- |
| E1.2 (`Sub:249`) | `D^coh`, `n = ∞`, uniform `Π` | the relation `∼` of Theorem 24 |
| E1.3 (`Sub:253`) | `D^coh` (uniform hidden relabelling) and `D^pop` (fibre-dependent relabelling) | the two clauses use two data |
| E1.8 (`Sub:280`) | `D^bw`, fixed carrier | formal access level |
| E1.9 (`Sub:306–361`) | Prop. 24.3: a word series, the evaluation format of `D^comb`/`D^pas`; Prop. 24.4: `D^pas` with a joint law on the whole carrier; Prop. 24.5: the record map `Ω → 𝒜^k` itself, of which `D^pas` is the law | 24.5 is pointwise, not a law-level datum |
| E1.10 (`GR:132`) | `D^pop`, uniform `Π`, horizon `n` | finite window only |
| E1.12 (`Str:618`) | `D^coh` at one time with `𝒜_V`, compared up to a `*`-isomorphism `θ` | relational on the visible side (§7) |
| E2.5 (`GR:194`) | `D_I` on completions: the table `Tr(G_i σ_k)` | relating it to realization data is S2's `Rep_I`, not S1's |

**Proposition 3.2 (order of the data).** Same interface components except the access level; each
implication is "equality of the left datum implies equality of the right".

| # | Implication | Layer, hypotheses | Strict? |
| --- | --- | --- | --- |
| O1 | `D^coh ⇒ D^pop` | A: `T_ij(t)` is a matrix element of `Φ_t(\|i⟩⟨i\|)`; same prior | yes, A: Example E1 (equal `T`, unequal `Φ_1`) and Example E2 |
| O2 | `D^coh ⇒` single channel `Φ_t` on `𝒜_V` | A: restriction | yes, A: Example E5 (equal `Φ_1`, unequal `Φ_2`) |
| O3 | `D^comb ⇒ D^coh` | A: the instrument sequence of length 0 | open: no pair with equal `D^coh` and unequal `D^comb` is exhibited here; Pair C (`ST3_pairC`) is the natural test case |
| O4 | `D^comb ⇒ D^pas` | A, when the instrument menu contains the visible-basis readout: for a permutation realization with diagonal prior, that readout does not disturb the classical trajectory law | not examined |
| O5 | `D^pas` (rooted preparations) `⇒ D^pop` | A: two-time marginal | not examined |
| O6 | `D^bw ⇒ D^coh` at uniform prior | A from K: `familyAt_single` writes `Φ_t(E_ab)_cd = (1/m)·Tr[(U^t)_ca ((U^t)_db)†]`, and each block of `U^t` is a sum of products of blocks of `U` | yes, K: `ST3_pairC` (equal `familyAt` at every `t`) with `pairC_wordTraces` (a balanced word trace `1` versus `0`) |
| O7 | `D^bw ⇒ D^comb` at uniform prior, unitary `U` | A: every comb entry is `(1/m)` times a finite combination of block-word traces | open |
| O8 | horizon `n' ≥ n`: `D^{(n')} ⇒ D^{(n)}` | A: restriction | yes: coherent and population, A, Example E5 (`n = 1` versus `2`); passive words, D, the de Bruijn pair of `Sub:344` |

**Prior dependence.** `D_I` depends on `Π` (`Main:86`). Equality at one prior class does not
transfer to another; Example E3 is an instance.

## 4. Q1b: the structure generated by Theorem 24(i), (iii) and the GR site injections

### 4.1 Morphisms

Arrows are concrete maps where one exists. For Theorem 24(iii) the natural carrier map is the
projection off the adjoined factor, `C_V × C_H × A → C_V × C_H`; the audit's arrow `S → S × A`
names the same comparison in the other direction, and the relation is unchanged.

- **(i) Hidden relabelling.** For a bijection `σ` of `C_H`, `r_σ : x → σ·x`, carrier map
  `id_V × σ`, where `σ·x = (C_H, P_σ ω P_σ†, (id × σ) φ (id × σ)^{-1})`: the prior is
  **transported**. Theorem 24(i) is the case of a uniform prior, which every `σ` stabilizes.
- **(i′) Fibre-dependent relabelling.** `(v, h) ↦ (v, σ_v(h))`, prior transported fibrewise.
- **(iii) Decoupled enlargement.** For a finite `A`, a bijection `ψ` of `A` and a normalized `σ_A`,
  `p_A : x ⊗ A → x`, carrier map `(v, h, a) ↦ (v, h)`, where `x ⊗ A = (C_H × A, ω ⊗ σ_A, φ × ψ)`.
- **(J) GR site injection at horizon `n`.** For site-structured realizations with uniform prior, an
  injection `e` of the sites of `V ∪ B_{n-1}(x)` and of the sites their updates read into the sites
  of `x'`, the identity on `V`, alphabet-preserving, such that the update at `e(i)` reads exactly
  the images of the sites read at `i`, through the same local rule (`GR:132`). It is a map of site
  sets, not of carriers.

**Lemma 4.1 (each generator preserves the datum).**

| Generator | `D^coh`, all `t` | `D^pop`, all `t` | `D^pop`, `t ≤ n` |
| --- | --- | --- | --- |
| (i), transported prior | yes: K for uniform prior (`familyAt_hiddenConjugate`, any hidden unitary); A for any prior (`Tr_H[(1 ⊗ W) X (1 ⊗ W)†] = Tr_H X`) | yes (A) | yes |
| (i), prior held fixed, not stabilized | no (A: Example E3) | not examined | — |
| (i′) | no (A: Example E2) | yes (A, `Sub:266` proof, fibrewise uniform prior) | yes |
| (iii) | yes (A, `Sub:257`, `Sub:266`; block and word identities K: `visibleBlock_enlarge`, `trace_wordEval_enlarge`) | yes (A) | yes |
| (J) | no (A: Example E1, recorder) | — | yes (D, `GR:132`, Appendix B) |

So the GR injections, at their stated scope, are morphisms of the population datum per horizon and
not of the coherent datum. The same Example E1 shows that a factor map which commutes with the
visible projection and pushes the prior forward, but whose fibre is not dynamically decoupled,
preserves `D^pop` and not `D^coh`: the decoupling in (iii) is used.

**Lemma 4.2 (composition).**
(a) *Coherent datum.* Call `f : x' → y` an **(i)(iii)-morphism** when `f = id_V × q` and there is a
bijection `τ : C_H' → C_H^y × B` with `q = pr ∘ τ` and, under `τ`, `φ' = φ_y × ψ_B` and
`ω' = ω_y ⊗ σ_B` for some finite `B`, bijection `ψ_B` and normalized `σ_B` (with `ω' ∈ Π`). Every
generator (i), (iii) is one; the identity is one (`B` a point); the composite of two is one, with
factor `B_2 × B_1` and bijection `(τ_2 × id_{B_1}) ∘ τ_1`; composition is composition of maps, hence
associative. Layer A. Hypotheses: finite carriers; `Π` transport-closed and product-closed for the
factor states used.
(b) *Injections.* For `k ≤ n − 1`, an injection (J) at horizon `n` maps `V ∪ B_k(x)` into
`V ∪ B_k(x')` (induction on `k`, using that both endpoints of each edge of a shortest path lie in
`V ∪ B_{n-1}(x)`, where the reading relation is carried exactly); hence the composite of two
injections at horizon `n` is an injection at horizon `n`, and an injection at horizon `n'` is one at
every `n ≤ n'`. Layer A.
(c) *Population datum at horizon `n`.* The category generated by (i), (i′), (iii) and (J) is the path
category on these arrows modulo the composition relations of (a) and (b); a quotient of a path
category by a congruence is a category. Layer A. Cross-kind composites (a relabelling followed by
an injection) are formal paths, not single maps.

### 4.2 Decision under the plan's rule

Defining properties, each proved (P) or refuted (R) separately:

| Type | Property | Coherent datum `D^coh` (all horizons) | Population datum `D^pop`, horizon `n` |
| --- | --- | --- | --- |
| (α) group acting on one carrier | one carrier | R: (iii) changes `\|C_H\|` | R: (iii) changes the carrier; (J) changes the site set |
| | closure, identity, inverses, associativity, well-definedness | P for (i) alone: `Sym(C_H)` acts on the bijections of `C_V × C_H` (A; datum K/A) | P for (i′) alone: `Sym(C_H)^{C_V}` (A) |
| (β) groupoid, invertible morphisms between carriers | inverses | R: `p_A` with `\|A\| ≥ 2` is not injective, and no morphism `y → x ⊗ A` exists (a morphism never increases the carrier) | R: as for `D^coh`; in addition, for `n ≥ 2` a non-surjective (J) has no inverse injection (Example E1; at `n = 1` that injection is invertible) |
| (γ) category with non-invertible morphisms | closure | P (Lemma 4.2a) | P (Lemma 4.2b, c) |
| | identity | P | P |
| | associativity | P | P |
| | well-definedness on `D_I` per horizon | P (Lemma 4.1; every horizon) | P (Lemma 4.1; horizon `n`, restriction to `n ≤ n'`) |
| | non-invertible morphisms | P | P |

**Outcome (decision rule).** The most specific type all of whose defining properties are proved is
**(γ)** at both data. (α) holds for family (i) alone on one carrier; it does not hold for the
structure generated with (iii). Formally inverting every morphism (localization) gives a groupoid
whose arrows are zigzags, not maps between carriers; it is not the plan's (β) and is not counted.

**Q1b(2): (i) after (iii) at a non-uniform enlarged prior.** On `x ⊗ A` with prior `ω ⊗ σ_A`:
- with the prior transported, every hidden relabelling of `C_H × A` preserves `D^coh` (A, Lemma 4.1);
  the composite is then an (i)(iii)-morphism, provided `Π` is transport-closed;
- with the prior held fixed, the relabelling preserves `D^coh` when it stabilizes `ω ⊗ σ_A` (A), and
  not in general: Example E3 (`σ_A = |0⟩⟨0|`) gives a relabelling of `C_H × A` that changes `Φ_1`;
- Theorem 24(i) as stated (uniform prior) applies on `x ⊗ A` exactly when the enlarged prior is
  uniform, that is, `σ_A` uniform on a finite `A`.
If `Π` is the uniform class, (iii) is admissible only with uniform `σ_A`, and then (i) after (iii)
is Theorem 24(i) itself.

### 4.3 The generated relation and `D_I`-equality

The clause of Q1b's (γ), "whose generated equivalence relation is `D_I`-equality on its image", is
not among the defining properties the decision rule lists. It is reported here in both directions.

**Proposition 4.3 (soundness).** *The equivalence relation `≃_I` generated by the morphisms of §4.1
is contained in `D_I`-equality, at each datum and horizon of Lemma 4.1.* Layer A (Lemma 4.1 and
symmetry of equality).

**Proposition 4.4 (non-exhaustion at the coherent datum).** *On finite bijective realizations with
uniform hidden prior, `D^coh`-equality is not contained in the equivalence relation generated by
hidden-unitary conjugation (which contains Theorem 24(i)), by Theorem 24(iii) with finite factors
and unitary factor dynamics, by the inverses of both, and by visible relabellings: some pair is
`D^coh`-equal and not so related.* Visible relabellings are L at a fixed interface (§8), so this
generated relation is not itself contained in `D^coh`-equality; the statement is non-exhaustion
only. Witness:
Pair C (`|V| = 2`, `|H| = 3`). Layer: K inputs, A closure. Argument: let
`τ_U(w) = Tr w(U)/|C_H|` on balanced words `w`. It is invariant under hidden-unitary conjugation
(K: `trace_wordEval_hiddenConjugate`), under decoupled enlargement by a unitary `δ` (K:
`trace_wordEval_enlarge` gives `Tr w(U ⊗ δ) = |A|·Tr w(U)`, and the hidden dimension is multiplied
by `|A|`), and hence under removal of such a factor; a visible relabelling `σ` acts by relabelling
the letters (K: `trace_wordEval_conj`). So the orbit of `τ_U` under visible relabellings is
constant along every zigzag of generators. For Pair C, `τ_U(w_0) = 1/3`, `τ_{U'}(w_0) = 0` and
`τ_{U'}(w_1) = 0`, with `w_1` the visible relabelling of `w_0` (K: `pairC_wordTraces`), so `τ_{U'}`
is not in that orbit of `τ_U`; and `familyAt U t = familyAt U' t` for every `t` (K: `ST3_pairC`).
Direction: only the failure of `(D^coh-equality) ⊆ (generated relation)` is asserted. Scope:
family (ii) is not a map (§5) and the injections are not coherent morphisms (Lemma 4.1), so neither
enters. `ST4_pairC` (K) states the one-step form; the zigzag form is this note's A-level step.

**Corollary 4.5.** *The relation `≃_I` of Proposition 4.3 at `D^coh`, on the same class, is strictly
contained in `D^coh`-equality.* Layer A: containment is Proposition 4.3; on this class `≃_I` is a
sub-relation of the relation of Proposition 4.4, so Pair C witnesses strictness.

Substratum Proposition 24.2 (`Sub:280`, K) gives the contrasting case: at the block-word datum
on a fixed carrier with spanning blocks, the classes are exactly the orbits of the hidden unitary
group (both directions K: `WT2gen_oneSided`, `trace_wordEval_hiddenConjugate`, `WT3_spanning_iff`).
Whether exhibited transformations exhaust `D_I`-equality therefore depends on the datum: refuted at
`D^coh` on the class above; proved for hidden unitaries at `D^bw` on a fixed spanning carrier; not
examined at `D^pop`, `D^comb` and `D^pas`.

## 5. Q1c: family (ii)

**Proposition 5.1.** *Let `I` and `I'` be interfaces for alphabets `q ≠ q'` with readouts that
resolve the visible configurations (basis readout, or `𝒜_V = B(ℓ²(C_V))`). No bijection of visible
configurations and no `*`-isomorphism of the readout algebras relates them; family (ii) is not a
map `Tab_I → Tab_{I'}` that respects readout labels, and it is not a morphism of the structure of §4
at any fixed interface.* Layer A: `|C_V| = q^{|V|} ≠ q'^{|V|}`, and full matrix algebras of different
dimension are not `*`-isomorphic, so even `∼_obs` (Definition 9.3, full `𝒜_V`) never relates them.
Scope: resolved readouts. For readouts that factor through a `q`-independent observable set, a map
would need the cross-alphabet correspondence that `SM:94` states is not constructed: inconclusive,
with that blocking step (O). Theorem 24(ii) stays a hypothesis (E1.5) and is outside the S1
structure.

## 6. Q1d: nested and non-nested interfaces; H-OBS

**Definition (nesting).** `I ⊂ I'` when `V ⊆ V'`; `I`'s hidden factor is `(V' ∖ V) ∪ H'`; `I`'s
prior is `ρ_{V'∖V} ⊗ ω'` with `ρ_{V'∖V} ⊗ (·)` turning each `I`-preparation into an `I'`-preparation;
each `I`-readout `a` and instrument `ℐ` appears in `I'` as `a ⊗ 1`, `ℐ ⊗ id`; and `n ≤ n'`.

**Proposition 6.1 (restriction).** *If `I ⊂ I'`, there is a map `r : Tab_{I'} → Tab_I` with
`D_I = r ∘ D_{I'}` on realizations. Hence `D_{I'}(x) = D_{I'}(x') ⇒ D_I(x) = D_I(x')`.* Layer A. For
the coherent datum, `Φ^V_t(ρ) = Tr_{V'∖V}[Φ^{V'}_t(ρ ⊗ ρ_{V'∖V})]`, the nested trace-out identity
of `GR:743` (Theorem A.2, A) for the product reference state; the other data restrict label by
label. Hypotheses: the compatibility conditions in the definition. Without them no restriction map
exists and nothing follows.

**Proposition 6.2 (converse fails).** *There are `I ⊂ I'` and realizations equal at `I` and unequal
at `I'`.* Layer A: Example E6 (`V = {a}`, `V' = {a, b}`, `x = id`, `x' = id_a × flip_b`). Outcome
for the converse: negative.

**Proposition 6.3 (non-nested partitions).** *Let `I_1`, `I_2` have visible sets `V_1`, `V_2`, neither
containing the other. (a) Neither `≈_{I_1}` nor `≈_{I_2}` implies the other (Example E6). (b) If
`I_0` with `V_0 = V_1 ∩ V_2 ≠ ∅` is nested in both, then each of `≈_{I_1}`, `≈_{I_2}` implies `≈_{I_0}`;
if `I_∨` with `V_1 ∪ V_2` contains both, `≈_{I_∨}` implies both. (c) The nesting of `I_0` in both
requires that the two priors induced on the common hidden set (`ρ^{(1)}_{V_1∖V_0} ⊗ ω_1` and
`ρ^{(2)}_{V_2∖V_0} ⊗ ω_2`) coincide.* Layer A. No other relation between `≈_{I_1}` and `≈_{I_2}` is
established. Comparing the data of observers at different sites as data requires an identification
of visible labels; that comparison is `D_I^rel` (§7) and needs no hypothesis.

**H-OBS.** Not named. Propositions 6.1–6.3 use only the definitions, `GR:743` and the
partition-dependence of `Main:86`, which they preserve. A rule comparing observers at different
partitions would be needed only for a statement stronger than 6.3, such as the equality of data of
worldline-centered observers asserted at `Sub:379` (P); §7 gives the hypothesis-free version of that
statement, at the relational datum, for exact symmetries.

**Bearing on H-ATT's stated failure condition (S3).** The plan fixes that H-ATT's consequence fails
"if S1's Q1d exhibits two observers whose regions carry isomorphic record structures … and whose
coordinate-labelled data `D_I` differ". Q1d as executed exhibits pairs of observers with unequal
data (Examples E6), none of whose regions carry isomorphic record structures. "Record structure" is
not one of S1's data, and coordinate-labelled data at different partitions are not elements of one
`Tab_I`; they are compared only through an identification of labels, which is `D_I^rel`. S3 carries
this point (§12).

## 7. Q1e: the relational datum

Let `Γ` be a class of relabellings closed under composition and inverse: the group `G_rel` of
`Main:372` (within-factor bijections and permutations of equal-size factors) or its subgroup of site
permutations. `g ∈ Γ` acts on pairs by `g·(x, I) = (g·x, g·I)`, with `g·x` the conjugated dynamics
and transported prior and `g·I` the transported interface (`V ↦ g(V)`, labels transported).

**Lemma 7.1 (naturality).** *For `g ∈ Γ`, `D_{g·I}(g·x) = (g_V)_* D_I(x)`, where `(g_V)_*` relabels
the preparation, readout and instrument labels through `Ad_{P_{g_V}}`.* Layer A: `P_g = P_{g_V} ⊗ P_{g_H}`,
`U_{gφg^{-1}} = P_g U P_g†`, the transported prior is `P_{g_H} ω P_{g_H}†`, and
`Tr_{H'}[(A ⊗ P_{g_H}) X (A ⊗ P_{g_H})†] = A Tr_H[X] A†`. Direction: one identity; no converse is
asserted.

**Definition 7.2.** `(x, I) ≈_rel (x', I')` when some `g ∈ Γ` has `g·I = I'` and
`D_{I'}(g·x) = D_{I'}(x')`. `D_I^rel(x)` is the class of `D_I(x)` under the transport of Lemma 7.1.

**Proposition 7.3.** *(a) `≈_rel` is an equivalence relation on pairs. (b) Forward: if
`(x, I) ≈_rel (x', I')` through `g`, then `D_{I'}(x') = (g_V)_* D_I(x)`. Backward: if
`D_{I'}(x') = (β)_* D_I(x)` for a visible relabelling `β` that extends to some `g ∈ Γ` with
`g·I = I'`, then `(x, I) ≈_rel (x', I')`.* Layer A; each direction from Lemma 7.1. No attachment
hypothesis is used.

**Proposition 7.4 (translated observers).** *If `g ∈ Γ` is a lattice translation with
`gφg^{-1} = φ` exactly and the hidden prior is translation-invariant (for example uniform), so
that `g·x = x` at the transported interface, then `(x, I) ≈_rel (x, g·I)`.* Layer A. With A4's "up to gauge"
(`Main:740`, item (xi)) the statement needs that gauge to preserve `D_I`; not examined here. This
is the relabelling quotient, of the kind control K8 addresses: an R verdict for a transformation
that is L at the coordinate datum is obtained here by construction.

**Placement of the existing data.** Hidden labels are relational in every datum: every hidden
relabelling with transported prior preserves every datum of §2.2 (Lemma 4.1 for `D^coh`, `D^pop`;
A for the others, since conjugation by `1 ⊗ P_σ` commutes with visible-only instruments and
readouts; for `D^bw`, K: `trace_wordEval_hiddenConjugate`). The label dependence is on the visible
side:

| Datum | Visible side | Basis |
| --- | --- | --- |
| Coherent family (`Sub:249`), population (`Main:86`, `GR:132`) | label-dependent | indexed by `C_V` and the partition |
| Block-word traces (`Sub:280`) | label-dependent, fixed carrier | letters are visible index pairs |
| Prop. 24.3 / 24.4 | readout-labelled; internal or hidden coordinates free | similarity; readout-preserving conjugacy |
| GR injection (`GR:132`) | the identity on `V`; hidden sites matched by any injection | |
| Definition 9.3 (`Str:618`) | relational, and coarser than `≈_rel`: `θ` ranges over all `*`-isomorphisms | Example E7: X- and Z-dephasing are `∼_obs` and not `≈_rel` |
| E2.5 (`GR:194`) | menu-labelled; the visible Hilbert space is fixed only up to the unitary or transpose of the theorem | |
| `Sub:379` (worldline-centered descriptions) | a relational claim (P) | provable at `≈_rel` for exact translations (Prop. 7.4) |

## 8. Theorem 24's families by datum and horizon

Kinds as in plan §1.1, relative to the datum with `I` fixed: R (same datum, `I` fixed), L (same
datum only with `I` transported), out (not a map at fixed `I`, not datum-preserving in general, or
leaves the class of realizations).

| Family | `D^coh` | `D^pop` | `D^pas` | `D^comb` | `D^bw` (fixed carrier) | `D^rel` (over `D^pop` in the (i′) and (J) rows; over `D^coh` otherwise) |
| --- | --- | --- | --- | --- | --- | --- |
| (i), transported or stabilized prior | R, all `n` (K uniform; A general) | R | R (A) | R (A) | R (K, hidden unitaries) | R |
| (i), fixed prior not stabilized | out (E3) | not examined | not examined | out (contains `D^coh`) | R (no prior) | out |
| (i), hidden sector preparable | L (E4, K6) | L | L | L | R | — |
| (i′) fibre-dependent | out (E2) | R, all `n` (A) | R for fibrewise-uniform priors (A) | out (contains `D^coh`) | out (`D^bw ⇒ D^coh`, E2) | as at `D^coh` |
| (iii) finite, bijective `ψ` | R, all `n` (A) | R (A) | R (A) | R (A: the factor stays a product) | out (changes carrier); R for normalized balanced traces (K) | R |
| (iii) isometric or non-bijective factor | out of the class (not a bijective realization; channel-preserving, `Sub:257`) | same | same | same | same | same |
| (ii) | out (Prop. 5.1) | out | out | out | out | out |
| (iv) | out (not datum-preserving in general, `Sub:264`, D) | out | out | out | out | out |
| (J) horizon `n` | out (E1) | R for `t ≤ n` (D) | not examined | out | out | R on hidden sites |
| visible relabelling | L (A, Lemma 7.1); R in instances (`ST2_pairA`, K) | L | L | L | L | R by construction |

## 9. Controls

| Control | Required behaviour | Observed |
| --- | --- | --- |
| K1 | Theorem 24(i) is R at the coherent datum | holds: Lemma 4.1 (K: `familyAt_hiddenConjugate`) |
| K2 | `σ_v` is R at `T_ij(t)`, not R at the coherent datum; a relation treating the two alike fails | holds: Example E2 is an explicit instance (`(v⊕h, h)` is carried to the swap; equal `T_ij(t)` for all `t`, unequal `Φ_1`); S1 keeps separate morphism classes per datum |
| K3 | no structure claims "equal channel family ⇒ conjugate" | holds: Proposition 4.4 uses `ST3_pairC` to show the opposite |
| K6 | off-reference freedom stops being R when the hidden sector is preparable; the relation changes | holds. Off-reference case: Corollary 9.8's scope paragraph (`Str:668`) states that the off-reference action "would become observable and would cease to be gauge" when the hidden sector is independently preparable, and S1's `D_I` changes with the preparation component `𝔓` in the same way. Analogue on family (i): with a hidden preparation `\|0⟩⟨0\|` in `𝔓`, a hidden flip changes the channel (Example E4), so (i) is L there and the morphism class shrinks to relabellings fixing each prepared hidden state |

## 10. Worked examples (finite, exact, checked by hand)

All are bits unless stated, with uniform hidden prior; the channel is read off the coherence formula
`Φ_t(|b⟩⟨c|) = Σ_h ω(h)·[K_t(b,h) = K_t(c,h)]·|A_t(b,h)⟩⟨A_t(c,h)|` (`Main:338`, part (a)), where
`(A_t, K_t)` are the visible and hidden parts of `φ^t`.

- **E1 (recorder).** `x`: a single hidden state, `φ = id`. `x'`: `C_H = {0, 1}` with hidden value
  `y`, `φ'(v, y) = (v, y ⊕ v)`. `T_ij(t) = δ_ij` for
  both. `Φ_1 = id`; `Φ'_1` is complete Z-dephasing (hidden parts `y ⊕ b ≠ y ⊕ c`). The identity on
  `{v}` is an injection (J) at every horizon from the system with no hidden site to `x'`; the
  projection `x' → (no hidden site)` commutes with the visible projection and pushes the prior
  forward.
- **E2 (fibre-dependent relabelling).** `φ(v, h) = (v ⊕ h, h)`; `π(v, h) = (v, h ⊕ v)`, an
  involution; `π φ π^{-1}(v, h) = (h, v)`, the swap. Both are of period 2, `T(1)` is uniform and
  `T(2) = id` for both. `Φ_1 = (ρ + XρX)/2` for `φ` and `Tr(ρ)·𝟙/2` for the swap.
- **E3 ((i) after (iii), prior held fixed).** `φ(v, h) = (v ⊕ h, h)`, `Φ_1 = (ρ + XρX)/2`. Enlarge by
  `A = {0,1}`, `ψ = id`, `σ_A = |0⟩⟨0|`; the channel is unchanged. Relabel `C_H × A` by exchanging
  `(1,0)` and `(0,1)`. With the prior fixed (support `(0,0)`, `(1,0)`) both branches keep `v` and a
  `v`-independent hidden part, so `Φ''_1 = id`. With the prior transported (support `(0,0)`,
  `(0,1)`) the channel is `(ρ + XρX)/2` again.
- **E4 (hidden preparation).** `φ(v, h) = (v ⊕ h, h)` with hidden preparation `|0⟩⟨0|`: identity
  channel. Hidden flip: `(v, h) ↦ (v ⊕ h ⊕ 1, h)`; with `h = 0`, the channel `ρ ↦ XρX`. Under the
  uniform prior both give `(ρ + XρX)/2`.
- **E5 (horizon).** `φ(v, h) = (v ⊕ h, h)` and `φ'(v, h) = (v ⊕ h, h ⊕ 1)`: `Φ_1 = Φ'_1 = (ρ + XρX)/2`
  (hidden parts agree across the visible branches in both); `φ² = id`, `φ'²(v, h) = (v ⊕ 1, h)`, so
  `Φ_2 = id ≠ XρX = Φ'_2`, and `T(2)` differs as well.
- **E6 (nesting).** Sites `a`, `b`. `x = id`, `x' = id_a × flip_b`, `x'' = flip_a × id_b`. At
  `V = {a}` (`b` hidden): `x ≈ x'` (identity channel), `x ≉ x''`. At `V = {b}`: `x ≉ x'`, `x ≈ x''`. At
  `V' = {a, b}`: all three differ.
- **E7 (`∼_obs` versus `≈_rel`).** `Φ_X = (ρ + XρX)/2` (from E2's `φ`) and `Φ_Z = (ρ + ZρZ)/2` (E1's
  `x'`). `θ = Ad_{Hadamard}` intertwines them on `M_2`, so they are `∼_obs` with full `𝒜_V`; the
  configuration relabellings of `{0,1}` are `1` and `X`, both of which fix `Φ_Z`, so they are not
  `≈_rel`.

## 11. The S1 note: named principles and hypotheses

- **Principle `P` for class (a): none named.** No independently motivated principle meeting §3's
  warrant is available at this point. Methodology §19's identification (E5.1), the one candidate in
  the corpus, is not offered as `P`, for reasons fixed by S1's results and not by any S2–S4 outcome:
  read in the soundness direction, its consequences are immediate from the definitions (§22's no-go,
  E1.15, and Proposition 4.3), so it supplies no consequence beyond the freedoms it describes; read
  in the completeness direction with the datum left free, it is adjustable, since completeness is
  refuted at `D^coh` on the class of Proposition 4.4 and proved for hidden unitaries at `D^bw` on a
  fixed spanning carrier (`Sub:280`); with the datum fixed at `D^coh`, it is refuted on that class.
  This is an eligibility finding for `P`, not S5's level-by-level test (Q5b), which stays with S5.
  Owner decision amending the plan's S1 rule: "Allow principle P to be introduced after S1, provided its independent physical justification, extra consequence and evaluation criteria are fixed before testing against material not used to formulate it" (#1694 comment 7309633108, `amaybaum`, 2026-12-01T11:25:53Z). Class (a) therefore stays reachable
  through a `P` introduced after this note under those conditions; all three outcome classes stay
  reachable.
- **H-OBS: not named** (§6).
- **H-ATT** belongs to S3 and is neither named nor assessed here.
- **No framework premise** is used beyond the cited theorems' hypotheses, and none is proposed.

## 12. Established, open, and what S2–S4 carry

**Established in this note (A or D, unreviewed; finite carriers; hypotheses as stated):**
Propositions 3.1, 3.2 (all eight implications; strictness for O1, O2, O6, O8), Lemmas 4.1–4.2, the Q1b decision
(γ) at `D^coh` and at `D^pop` per horizon, Propositions 4.3–4.4, Corollary 4.5, 5.1, 6.1–6.3, Lemma 7.1,
Propositions 7.3–7.4, the family table of §8, and the four control checks.

**Open after S1:** strictness of O3 (`D^comb` over `D^coh`) and O7; O4, O5 strictness not examined;
whether the generated relation equals `D^pop`-equality per horizon; a coherent-datum version of the
GR injections (a two-sided local identification on a larger patch is the natural candidate; not
proved here); family (ii) for coarse readouts (`SM:94`); measurable and infinite carriers beyond the
cited sources; Proposition 7.4 under A4's "up to gauge".

**S2 carries:** the datum per conclusion (`D^coh`, `D^pop`, completion tables); E2.4 lives at the
population datum, where (i′) is a morphism and the injections are morphisms per horizon; `F` must be
a functor on the category of §4 (morphisms include non-invertible projections), not a group
homomorphism; E2.5 is the completion-side evaluation of `D_I`, linked to realizations only through
`Rep_I`; K4, K5 as the plan states. Also: K6/E4 (family (i) becomes L when the hidden sector is
preparable), the input to Q2c; O3 open (`D^comb` versus `D^coh`), since Q2's operational datum lies
above `D^coh`; Proposition 4.4 (equal `D^coh` without any exhibited relating transformation), for
Q2b's question whether `F` is well defined on classes.

**S3 carries:** `D_I^rel` (Definition 7.2) with Lemma 7.1; the family table of §8 (visible
relabellings L at coordinate data, R at `D^rel` by construction, which is K8's case); hidden-supported
relabellings applied uniformly across visible fibres are (i)-morphisms with transported prior, at
every datum, as a definitional fact; S1's morphisms are time-independent, so time-dependent
relabellings and posit (xvi) remain S3's Q3b; the injections are population-only and per horizon.
For H-ATT's failure condition, "isomorphic record structures" must be fixed as one of S1's data (or a
stated coarsening) and "the data differ" must name the identification of labels before the check is
run: if the record structure is the whole datum up to identification, the consequence is
`≈_rel`-equality and holds by definition; if no identification is named, data at different
partitions are not comparable.

**S4 carries:** the definition of (i) in §4.1 (any bijection of `C_H` applied uniformly in visible
fibres, prior transported or stabilized); Q4a then asks whether a hidden-supported A6-cov
transformation, with link data transported, is such a bijection and keeps the image in the class.
Also §8's visible-relabelling row (L at every coordinate-labelled datum; R at `D^rel` by
construction), Q4b's starting point.

**S5 carries:** no `P` named in S1; a `P` may be introduced after S1 under the owner decision "Allow principle P to be introduced after S1, provided its independent physical justification, extra consequence and evaluation criteria are fixed before testing against material not used to formulate it" (#1694 comment 7309633108, `amaybaum`, 2026-12-01T11:25:53Z), and all three outcome classes stay reachable (§11); Q1b's outcome to be described as "(γ) in the plan's list sense; the generated relation is sound for `D_I` and, at `D^coh`, not exhaustive (Proposition 4.4)"; Proposition 4.4 and the datum-dependence of completeness
bear on Q5b and on finding F6.

**Reports for routing (no correction made):** to #914 row 19 ("Lemma 24.1: gauge exhaustiveness"),
Proposition 4.4 and the contrast with `Sub:280`. Proposition 4.4 is unreviewed beyond the S1 review,
at layer A over kernel inputs; its class excludes Theorem 24(iii)'s measurable and infinite factors
(`Sub:257`) and family (ii); it is not used as a change of status, and any change to `Sub:276`'s
"open" is for row 19's owner and the consolidated correction proposal; to the owner with F5, the Q1b outcome ((i) alone is
a group action on one carrier; with (iii) the structure is a category of carrier maps) and with F6,
§4.3; for F6's related sites, the Remark at `Sub:300` ("defined by the condition that all
observables are preserved") reads the gauge group by the same completeness-as-definition reading as
`ch19:234`.

**Plan reading.** Q1b's (γ) contains the clause "whose generated equivalence relation is
`D_I`-equality on its image", which the decision rule's list of defining properties does not
contain. This note applies the rule's list and reports the clause separately (§4.3: containment
proved; exhaustion refuted at `D^coh`). The S1 review confirmed the list reading (plan §1.3, §5
non-goal on completeness); an equality reading would be a plan amendment, not a correction of S1.

## 13. Review disposition

Review `GAUGE-S1-REVIEW.md` (verdict ACCEPT WITH NITS) of the note at `84d9b05b`.

| Finding | Change |
| --- | --- |
| 1 (required) | Proposition 4.4 restated as non-exhaustion; the containment, for the relation without visible relabellings, is Corollary 4.5 |
| 2 (owner) | Not acted on in substance. §11 keeps "no `P` named" and adds that admissibility of a later-stated `P` is an owner decision; decided at #1694 comment 7309633108 (a `P` may be introduced after S1 under fixed conditions), recorded in §1, §11 and §12 |
| 3 | §0 quotes #1694 comment 7309074522 (`amaybaum`, 2026-12-01T11:02:06Z) |
| 4 | §12 routing to #914 row 19 states the review status, the class excluded and that no status changes |
| 5 | §1 and §12 counts corrected (four strict, two open, two not examined) |
| 6 | §4.2 (β) refutation at `D^pop` via E1 scoped to `n ≥ 2` |
| 7 | Proposition 7.4 adds a translation-invariant hidden prior |
| 8 | §8 names the base datum of the `D^rel` column |
| 9 | §9 K6 cites `Str:668` for the off-reference case and labels the family-(i) check an analogue |
| 10 | §12 S2 and S4 entries extended |
| 11 | E1 notation corrected |
| Check 3 recommendation | §12 S5 entry carries the recommended wording of the Q1b outcome |
