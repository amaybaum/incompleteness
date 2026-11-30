# BSM-1 under #1059: which principles select a probability law on OI's substratum? (plan)

**Standing.** Paper-only bounded unit under #1059 (BORN-SEL), authorized at #1059 comment 7272836483
(`amaybaum`, 2026-11-30T08:22:51Z). Writer: Claude. Branch `research/born-sel-measure-1059-20261130`.
Drafting snapshot `D`: `main` at `bfb66ac3`. Revision 2: revision 1 answered the independent plan review of
`363a2faf` (REVISE, R1–R8, nits 1–8); revision 2 applies the five nits of its acceptance at `f2723044`. An independent non-author review accepts this exact plan before
any argument; the report gets its own review; merging needs a separate owner decision. No computation
(hand-checkable algebra only), no Lean, no manuscript, Issue or registry edit, and no premise adopted.
Evidence: `EVIDENCE.md` in this directory (items E1–E15).

**Goal link (§A.47).** #1059 (Foundational), part (b), and through it O-OBSMU's μ leg. The unit decides,
for the substratum rules on `main` and a closed list of principles fixed below, whether the dynamics
selects a law, constrains a family, or imposes no constraint; what conditioning on observer or
preparation events does to the dependence on the admitted law; and which listed principles beyond the
dynamics select uniquely, whether they pass a target-independence test, and whether they agree. It
does not decide the exponent (owner question Q-C), which is the next unit and is blocked on O1.

## 0. Neutrality

- **Four possibilities (owner direction).** (i) the dynamics uniquely selects a law; (ii) the
  dynamics constrains a family without selecting; (iii) observer formation or preparation selects the
  relevant law; (iv) an additional physical principle is necessary. In §6, (i) and (ii)
  are output labels; (iii) cannot be reached on these settings (§6, reachability); (iv) appears only as
  the conditional sentence attached to (ii) and NO-CONSTRAINT.
- **Three observer-related mechanisms, kept apart.** (a) Conditioning an admitted law on an observer or
  preparation event: legitimate, and the only mechanism tested here. (b) Physical selection of the law
  through observer formation by an independently justified mechanism: legitimate, open, and not tested
  here. (c) Readiness, where a law is preferred because it produces the observers or records needed:
  circular, and excluded by T3 only. Testing (a) does not exhaust observer-related selection; the scope
  is not widened to (b).
- **Three Haar classes, used in every principle cell.** H-C: Haar is compatible with OI (admitted).
  H-P: Haar follows from OI plus a stated principle, named. H-N: Haar follows from OI necessarily. H-N means "from the dynamics proper (the axioms, the A5 rule
  and the carrier), with no measure posit"; Main's posit (iv), P0 and P4's noise count as named
  additional principles under H-P, consistent with the ledger's "not derived". The
  same three classes are applied to any other selected law (for example counting or a longest-orbit
  law). H-N is refuted on `main` for the native rules in every dimension, since `δ₀` is invariant
  (`phi_fixes_zero` [K]), and on native `d ≥ 2` also by K-stag and R1-INF Prop. 9(b).
- **Negative outcomes are admissible.** "No independently justified unique selection" is a valid
  terminal outcome and is informative. No assumption is added to recover Haar or to exclude it, and
  mathematical naturalness is not a criterion.

## 1. Settings, groups and families (fixed)

- **S-fin.** A finite set `S` with a bijection `φ`. **S-tor.** The selected rule `F(u,v) = (αSu − v, u)`
  (S the six-neighbour sum, no self term) on `(ℤ/L)³`, `q` prime, `α ∈ 𝔽_q^×`, `L ≥ 3`. **S-inf.** The
  same rule on `Ω = (𝔽_q^{ℤ^d})²`, `q` prime, `α ≠ 0`; headline `d = 3`, `(2, 1, 3)` where a witness
  needs it, `d = 1` as the contrast case.
- **Notation.** `u₀`, `v₀`: the current and previous slice at site 0; `u₀′`: the current slice at site 0
  one tick later.
- **Groups.** `⟨F⟩` (or `⟨φ⟩`): the dynamics proper. `G = ⟨F, translations, cubic point group, R⟩`,
  `R(u,v) = (v,u)`, `RFR = F⁻¹`. On S-fin without lattice structure only `⟨φ⟩` exists.
- **Families.** `𝓕_D := Inv_⟨F⟩`, the laws admitted by the dynamics. `Inv_G ⊂ 𝓕_D` adds the law-symmetry
  requirement (R1-INF's (G3), extended by the point group and `R`). `Erg_H` denotes the ergodic members
  of `Inv_H`; a superscript `+` denotes the full-support subfamily.

## 2. Principles, fixed now, with motivation independent of quantum reconstruction

| ID | Principle (exact) | Independent motivation | Class |
|---|---|---|---|
| P1 | The law lies in `Inv_⟨F⟩` | stationarity under the rule; Main Lemma 3 clause 1 | dynamics |
| P5 | The law lies in `Erg_⟨F⟩` (reported also for `Erg_G`) | one history fixes one ergodic component (Birkhoff; ergodic decomposition) | dynamics |
| P0 | The law is invariant under translations, the point group and `R` | symmetry of the rule carried to the law; R1-INF (G3) | beyond dynamics, judged by T |
| P2 | Maximal entropy over `Inv_⟨F⟩`; P0∧P2: over `Inv_G` (S-fin: Shannon; S-inf: entropy density); constraints only if fixed by a record independent of every target | posit (iv), Main:738; Jaynes [O] | beyond dynamics (ledger posit) |
| P2∘P5 | Maximal entropy over `Erg_⟨F⟩` (and over `Erg_G`) | conjunction of P5 and P2 | beyond dynamics |
| P3a | Weak limit of the P2-selected laws on S-tor as `L → ∞` | finite representative; NR-1 Prop. 4.3 | beyond dynamics (inherits P2) |
| P3b | The empirical law along the actual orbit | QB-1 ruling: operational frequencies (#1059 c.6624262539) | dynamics plus a datum |
| P4 | Zero-noise limits of stationary laws of `X ↦ FX + (ξ, 0)`, `ξ` i.i.d. over sites and ticks with single-site law `ν` on `𝔽_q`, not a point mass | generic perturbation respecting A5's additive structure; criterion N generalized | beyond dynamics (external noise) |
| W | Mechanism (a): the relevant law is `μ(· | E)` for a one-time window event `E` | QB-2 ruling: invariant prior, then conditioning; Main:62 | observer/preparation, (a) only |

**Excluded, each for a stated reason:** laws preferred because records, lifts, readable exports,
recoverability or quantum behaviour occur under them (mechanism (c), T3; O-P2G C5/C6; LAW-LIFT Q0−1);
maximal entropy under a chosen constraint set (P2-MIN ruling, E10); a freely chosen ergodic component
(LAW-LIFT component rule); non-additive noise (countercontrol K-RS only; Q-N2 states why A5 motivates
additivity).

## 3. Target-independence test T (fixed now)

A principle passes T iff:
- **T1.** No target in the list (Born form or exponent, quantum recovery, lift, records or their
  retention, readability, recoverability, NC, SET, O-RET) is **used as its selection criterion**. A
  principle may mention records or observers in its motivation without failing T1.
- **T2.** Each free choice is fixed by a cited record on `main` independent of those targets, or the
  principle's (c)/(u) verdict is the same for **every** admissible value (P2-MIN's universal tuning
  test). The free choices examined are: P0's symmetry group; P2's family and constraints; P4's noise
  class, single-site law `ν`, the choice to perturb the current slice only, and the independence
  hypothesis H-IND; P3a's torus family. Where natprep-1 U4's open-set reading differs, it is reported
  beside the value and does not decide.
- **T3 (readiness, mechanism (c) only).** The principle is not "the law under which behaviour B occurs"
  for a target B.

T is separate from physical status. Each principle's status is reported as recorded on `main` (posit,
criterion, named hypothesis, dynamics) and is not upgraded.

## 4. Cells taken from `main` (cited, not re-proved)

| Cell | Value | Haar class | Source |
|---|---|---|---|
| P1, every setting: (c), (u) | (c) VERIFIED; (u) iff `φ` transitive; native rules not transitive | H-C | [K] `invariance_does_not_select`, `ensembleDetermined_of_transitive`, `phi_fixes_zero`, `ensemble_underdetermined` |
| P5 on S-fin: `Erg_⟨φ⟩ = {unif(O)}`; counting ergodic iff transitive | as stated | H-C | BSB Lemma N2.1 (off `main`, [P-off]) with [K] `orbit_invariant_unique`, `ensembleDetermined_of_transitive` |
| P2 on S-fin | counting, unique | H-P (posit (iv)) | Main:56, :738; [K] `counting_maximal_entropy` (≤) |
| P0∧P2 on S-inf | Haar, unique | H-P (P0 + posit (iv)) | R1-INF Prop. 3 * |
| P2 over `Inv_⟨F⟩` on S-inf | `d = 1`: Haar, unique (the rule, not P0, selects: the contrast case); `d ≥ 2`: not unique (`m_H`) | `d = 1`: H-P (posit (iv)); `d ≥ 2`: H-C | R1-INF Prop. 9(a), 9(b) * |
| P3a | Haar | H-P (posit (iv) on tori) | NR-1 Prop. 4.3; R1-INF Lemma 1(b) * |
| P3b | each ergodic law is its own typical-orbit law; does not select the microstate | H-C | R1-INF Prop. 7 *; BSB Lemma A [P-off] |
| P4 at `q = 2`, `α = 1` | Haar, unique stationary | H-P (noise posit) | LAW-LIFT Q4 ((2,1,3)); O-ACC2 T4 (all `d`; PR #1653, head `9a5b82ce`, off `main`) |
| γ readings of posit (iv) | γ-c reduces to β-conditioning | — | BSB N3 [P-off]; R1-INF Prop. 7.3 * |

\* R1-INF's review standing: REVISE (#1431 c.7025214238), re-review ACCEPT WITH NITS (c.7025386849),
delta CONFIRMED at `ae72e9d4` (c.7025429258), the version on `main`; model review only (EVIDENCE §6
item 5). A report cell resting on R1-INF carries this mark.

## 5. Questions argued in the report (new outputs; each VERIFIED, REFUTED or INCONCLUSIVE with the step named; one direction at a time)

- **Q-E (maximal entropy versus ergodicity).**
  - (b) [`⟨φ⟩`, S-fin] P2∘P5 gives `unif(O)` for a `⟨φ⟩`-orbit `O` of maximal size; it is unique iff one
    orbit attains the maximal size.
  - (d) [`⟨φ⟩`, S-fin] P2 and P2∘P5 select the same law iff `φ` is transitive (from (b) and the cited
    ergodicity criterion).
  - (e1) [`⟨F⟩`, S-tor] Translations commute with `F` and map cycles to cycles of equal length, so a
    longest cycle is unique only if every translation maps it onto itself as a set. Question: for which
    `(q, α, L)` is some longest cycle translation-invariant as a set, and is it then unique?
    INCONCLUSIVE permitted, step named.
  - (e2) [`G`, S-tor] Is the largest `G`-orbit (a union of cycles) unique, and is P2∘P5 over `Erg_G`
    then the counting law? INCONCLUSIVE permitted.
  - (f) [`⟨F⟩` and `G`, S-inf] Haar lies in `Erg_⟨F⟩` (R1-INF Lemma 4 *) and maximizes entropy density
    over `Inv_G`, so P0∧P2 and P0∧P2∘P5 agree; over `Inv_⟨F⟩` at `d ≥ 2` the question is whether some
    maximizer of `h̄` other than Haar is ergodic (`m_H` and its translates are candidates).
- **Q-W∞ (when conditioning (a) removes the dependence on the law).** Fix finite windows `W, W′`, a tick
  `k ≥ 1`, the event class `𝓔_W` of all cylinders of both slices on `W` at tick 0, and the observable
  `(F^k x)|_{W′}`. Let `D_k(W′)` be the set of (site, slice) coordinates at tick 0 on which this observable
  depends (exact, from the rule's polynomial form).
  - (⇐) If `D_k(W′) ⊆ W`, every law in `𝓕_D` with `μ(E) > 0` gives the same conditional law for every
    `E ∈ 𝓔_W`. Elementary.
  - (⇒) If `D_k(W′) ⊄ W`, then for any family containing `δ₀` and Haar, and for any full-support family
    containing `½Haar + ½δ₀` and Haar, some `E ∈ 𝓔_W` gives different conditional laws.
  - (na) Over the non-atomic members of `𝓕_D` at `(2,1,3)`: does (⇒) still hold? Candidate witness
    `μ_{K_σ}` (LAW-LIFT). INCONCLUSIVE permitted.
  - Countercontrol K-AC: restricting to invariant laws absolutely continuous with respect to Haar gives
    `{Haar}` (Haar is ergodic, R1-INF Lemma 4 *), so washout there is an assumption of Haar and is
    reported as such, not as label (iii).
- **Q-N1 (`q > 2`; new to the corpus).** For every prime `q`, `α ≠ 0`, `d ≥ 1` and non-degenerate `ν`,
  product Haar is the unique stationary law of the P4 chain. Existence and uniqueness separately. The
  substance is covered by Taati (2021) and Marcovici–Sablik–Taati (2019) [O].
- **Q-N2 (where P4's selection comes from).** If `X_{t+1} = FX_t + (BY_t, 0)` with `B` a continuous
  homomorphism and `Y_t` of law `η` independent of the past (hypothesis H-IND, under test), the kernel
  is convolution by `ζ = B_*η`. (⇐) If `sup_{a≠0} |ζ̂(a)| < 1`, Haar is the unique stationary law.
  Countercase: if `ζ = δ₀`, every law in `𝓕_D` is stationary. The report states whether H-IND can hold
  exactly when the environment is part of a closed bijective state; it is expected to hold only
  approximately.
- **Q-T.** The T column for P0, P2 (family choice), P2∘P5, P3a and P4 (noise class, slice, `ν`, H-IND).
- **Q-AG.** Among principles with (u) VERIFIED in a setting, do they select the same law? (S-fin:
  counting versus longest-orbit versus actual-orbit; S-inf: Haar under each.)

## 6. Decision rule (first match per setting; exclusive and exhaustive; not relaxed after the argument)

**C-D** (on `𝓕_D`; reported also on `Inv_G`): SELECTS iff `|Erg_⟨F⟩| = 1`; NO-CONSTRAINT iff `𝓕_D` is
every law, with `|S| ≥ 2`; CONSTRAINS iff `|Erg_⟨F⟩| ≥ 2` and `𝓕_D` is not every law; INCONCLUSIVE otherwise.
**C-O** (mechanism (a)): SELECTS iff, for every event in the class (S-fin: every `E ⊆ S`; S-tor, S-inf:
`𝓔_W` with the next-tick observable, every `W`), the conditional law agrees across `𝓕_D` and across
`𝓕_D⁺`; FAILS on a witness; INCONCLUSIVE otherwise.
**C-P** (principles beyond the dynamics: P0, P2, P0∧P2, P2∘P5, P3a, P4): SEL-T iff at least one has (u)
VERIFIED and passes T; NO-T-SELECTION iff each has (u) REFUTED or fails T; INCONCLUSIVE otherwise.

1. **VOID** if any control in §7 fails.
2. **(i)** if C-D = SELECTS.
3. **(iii)-(a)** if C-D ≠ SELECTS and C-O = SELECTS.
4. **(ii)** if C-D = CONSTRAINS and C-O = FAILS. Text: "The dynamics constrains the admissible laws to
   `Inv_⟨F⟩` without selecting one. Conditioning on the tested events does not remove the dependence on
   the admitted law. If a unique law is required, it needs a principle beyond P1/P5 and conditioning
   (a); whether observer formation (b) supplies one is not tested."
5. **NO-CONSTRAINT** if C-D = NO-CONSTRAINT and C-O = FAILS, with the same conditional sentence.
6. **(ii), C-O INCONCLUSIVE** if C-D = CONSTRAINS and C-O = INCONCLUSIVE, with the same conditional
   sentence and the open step of C-O named.
7. **INCONCLUSIVE**, step named, otherwise.

C-P is reported beside every label. With SEL-T, the text names each selector, its recorded physical
status and its Haar class, and Q-AG. A selector whose recorded status is a posit, criterion or named
hypothesis gives "selection conditional on X", not an independent justification. The terminal
statement **"no independently justified unique selection within the list"** is output whenever no
label (i) fires and no selector's recorded status is a derived result.

**Reachability (disclosed).**

| Label | Fires on | Status |
|---|---|---|
| (i) | S-fin with `φ` transitive (K-TR) | reachable |
| (ii) | S-fin non-transitive; S-tor; S-inf | reachable; fixed in advance on S-tor and S-inf (§8) |
| NO-CONSTRAINT | S-fin with `φ = id`, `|S| ≥ 2` (K-ID) | reachable |
| (iii)-(a) | none | **not reachable separately from (i)** on these settings: on S-fin the event `E = S` makes C-O = SELECTS equivalent to transitivity, and on S-tor and S-inf `δ₀ ∈ 𝓕_D` (`phi_fixes_zero` [K]) makes the zero cylinder a witness for every `q`, `α`, `d` and `L ≥ 3`. This is a property of the criterion C-O, not a finding about OI. Mechanism (a)'s informative output is Q-W∞, which is not a label |
| SEL-T / NO-T-SELECTION | either | not fixed in advance |
| "no independently justified unique selection" | whenever (i) does not fire | fixed in advance wherever (i) does not fire: no listed principle beyond the dynamics has a derived status on `main` |

## 7. Controls (known answers)

| ID | Input | Required output | Provenance / layer |
|---|---|---|---|
| K-LL | (2,1,3), Bernoulli(`ε`) flips | Haar unique stationary (LAW-LIFT Q4) | prior corpus, [P-main] |
| K-½ | `q = 2`, `ε = 1/2` | one step makes the current slice i.i.d. uniform; two steps give Haar | prior corpus (O-ACC2 C8, off `main`), re-derived [P-here] |
| K-PM | maximal entropy at a fixed mean of a chosen conserved quadratic (P2-MIN x6) | fails T (chosen constraint, free scale) | prior corpus, [P-main] |
| K-GG | R1-INF Prop. 6, `d = 1`, `α² ≡ 1 (mod q)` | (u) REFUTED: `2(q−1)` free densities; T2 fails | prior corpus, [P-main] * |
| K-RDY | mechanism (c): `μ_{K_σ}` selected by `b ∈ ker L`; O-P2G's `δ₀ ⊗ β` chosen to recover | T3 fails; no cell uses them | prior corpus, [P-main] |
| K-TR | S-fin, `φ` one cycle | label (i); P2, P2∘P5 and P3b agree | [K] |
| K-ID | S-fin, `φ = id`, `|S| ≥ 2` | C-D = NO-CONSTRAINT; label NO-CONSTRAINT | elementary [P-here] |
| K-BER | (2,1,3), Bernoulli(`p`) product, `p ∉ {0, 1/2, 1}` | not `F`-invariant (seven independent bits; `(1−2p)⁷ = 1−2p` forces `p ∈ {0, 1/2, 1}`), so P1 (c) | new, elementary [P-here] |
| K-R9 | R1-INF Prop. 9 | `d = 1`: P2 over `Inv_⟨F⟩` selects Haar; `d ≥ 2`: `m_H` is a second maximizer | prior corpus, [P-main] * |
| K-RS | reset noise (a site set to 0 with probability `ε`) | Haar not stationary for `ε > 0` (marginal `ε + (1−ε)/q ≠ 1/q`); the limit enters no verdict | new, elementary [P-here] |
| K-AC | invariant laws absolutely continuous with respect to Haar | the family is `{Haar}`; not counted as (iii) | prior corpus * |

## 8. Outcomes fixed in advance (disclosed)

- C-D on S-tor and S-inf: CONSTRAINS (`δ₀`, Haar; K-stag at (2,1,3); K-BER). On `Inv_G` the same.
  S-fin: SELECTS iff transitive [K].
- C-O on S-tor and S-inf: FAILS. With `E = {u₀ = 0, v₀ = 0}`, `δ₀` gives `u₀′ = 0` with certainty;
  Haar gives each value probability `1/q` (`L ≥ 3`, six distinct neighbours outside the window).
  Full-support witness: `½Haar + ½δ₀` against Haar, every `q`, `α`, `d`; also, at (2,1,3),
  `½Haar + ½K-stag` gives `P(u₀′ = a+1 | u₀ = a, v₀ = a+1) = 5/6` against Haar's `1/2`.
- Hence label (ii) on S-tor and S-inf, and the terminal statement "no independently justified unique
  selection within the list" wherever (i) does not fire.
- The §4 cells. Q-N1's answer (Haar) and Q-W∞ (⇐).
- **Informative outputs:** Q-E (b), (d), (e1), (e2), (f); Q-W∞ (na), the informative part of Q-W∞, with
  (⇒) an elementary generalization of the disclosed witness; Q-N1 for `q > 2`; Q-N2 and H-IND; Q-T; Q-AG.

## 9. Provenance and support

Prior corpus: E1–E15; BSB Lemmas N2.1, A, A3 and N3 (off `main`, [P-off], used only as cited, never as
the sole support of a report cell's verdict); O-ACC2 T4 and C8 (off `main`). Standard external [O]:
ergodic decomposition, Birkhoff, Jaynes, Taati 2021, Marcovici–Sablik–Taati 2019, Kari–Taati 2015,
Pivato–Yassawi 2002, Host–Maass–Martínez 2003, Sablik 2007, each for its named statement. New to the
corpus (EVIDENCE §4): Q-E (b), (d), (e), (f); Q-W∞; Q-N1 for `q > 2`; Q-N2; K-BER, K-ID, K-RS; the §8
witnesses. Every report cell carries [K], [P-main], [P-off], [P-here] or [O], and the * mark where it
rests on R1-INF.

## 10. Scope boundaries

- **O-ACC.** No statement about records, previous-slice information or record channels. Q-W∞ uses
  one-time window events and forward prediction only; a stationary correlation such as K-stag's is a
  property of the state, not a written record. O-ACC's question is not decided.
- **Observer formation.** Only mechanism (a) is tested. Mechanism (b) stays open and outside scope;
  nothing here bears on it.
- **Exponent.** Q-C, and Q-D's direction "context independence ⇒ law", are left to the next unit (O1).
  Q-D's direction "law ⇒ exponent" is recorded from E6 (b)–(c), within the `Q_fb` construction.
- **O3.** γ is not formalized; P2 is evaluated as stated and with record-fixed constraints only.

## 11. What outcomes do not establish

No outcome establishes that any law is physical, adopts a premise, or changes the status of posit
(iv), A1, A5, criterion N or a kernel result. Label (ii) and the terminal negative do not show that no
principle or observer mechanism outside §2 exists, that mechanism (b) fails, or that a unique law is
required (the realization-datum reading, Main:60, stays admissible). A principle that passes T is
target-independent, not thereby justified (§A.29). A selection of Haar, or of any other law, is not
evidence for F-B (AW-HAAR). Nothing bears on the exponent, on (c) or (d), or on C-1.

## 12. Size and stop

Report of at most about 10 pages. A step needing more than about 2 pages of new argument is
INCONCLUSIVE with the step named. Stop at the first of: every component decided or INCONCLUSIVE; a step
needing a new physical premise (recorded, not adopted); an INCONCLUSIVE component on which the remaining
components depend. §2, §3 and §6 are not widened after the argument; widening is an owner decision and
does not change this unit's verdict.
