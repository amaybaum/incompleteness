# BSM-1 under #1059: which principles select a probability law on OI's substratum? (plan)

**Standing.** Paper-only bounded unit under #1059 (BORN-SEL), authorized at #1059 comment 7272836483
(`amaybaum`, 2026-11-30T08:22:51Z). Writer: Claude. Branch `research/born-sel-measure-1059-20261130`.
Drafting snapshot `D`: `main` at `bfb66ac3`. Revision 0. An independent non-author review accepts this
exact plan before any argument; the report gets its own review; merging needs a separate owner
decision. No computation (hand-checkable algebra only), no Lean, no manuscript, Issue or registry
edit, and no premise adopted. Evidence: `EVIDENCE.md` in this directory (items E1–E15).

**Goal link (§A.47).** #1059 (Foundational), part (b), and through it O-OBSMU's μ leg. The unit decides,
for the substratum rules on `main` and a closed list of selection principles fixed below, whether the
dynamics selects a law, constrains a family, leaves the relevant law to observer or preparation
conditioning, or needs a principle beyond these for uniqueness. It does not decide the exponent
(owner question Q-C), which is the next unit and is blocked on O1 (EVIDENCE §2).

**Neutrality (owner direction relayed 2026-11-30).** The outcome tuple can land on each of: (i) the
dynamics uniquely selects a law; (ii) the dynamics constrains a family without selecting; (iii)
observer formation or preparation selects the relevant law; (iv) a principle beyond (i) and (iii) is
needed for uniqueness. No new physical postulate is introduced. A principle that selects product Haar
counts exactly as one that selects any other law: mathematical naturalness is not a criterion, and
neither is an obstruction to quantum reconstruction. §7 discloses which values the existing record
already fixes.

## 1. Settings and families (fixed)

- **S-fin.** A finite set `S` with a bijection `φ` (Main Lemma 3 setting). Sub-case **S-tor**: the
  selected second-order rule `F(u,v) = (αSu − v, u)` on the cubic torus `(ℤ/L)³`, `q` prime,
  `α ∈ 𝔽_q^×`, `L ≥ 3`.
- **S-inf.** The same rule on `Ω = (𝔽_q^{ℤ^d})²`, `q` prime, `α ≠ 0`; headline `d = 3`, with the
  LAW-LIFT tuple `(q, α, d) = (2, 1, 3)` where a witness needs it; `d = 1` reported as a control.
- **Symmetry group** `G`: `F` (or `φ`), lattice translations, the cubic point group, and time reversal
  `R(u,v) = (v,u)`, which satisfies `RFR = F⁻¹` (hand check). `Inv_G` = Borel probability laws
  invariant under `G`; `Erg_G` = its ergodic members. On S-fin without lattice structure, `G = ⟨φ⟩`.
- **Admissible family of the dynamics:** `𝓕_D := Inv_G`. Its full-support subfamily is `𝓕_D⁺`.

## 2. Principles, fixed now, with motivation independent of quantum reconstruction

| ID | Principle (exact) | Independent motivation | Class |
|---|---|---|---|
| P1 | The law lies in `Inv_G` | symmetry of the rule; Main Lemma 3 clause 1; R1-INF (G3) | dynamics |
| P5 | The law lies in `Erg_G` | one history determines one ergodic component (Birkhoff; ergodic decomposition) | dynamics |
| P2 | Maximal entropy over `𝓕_D` (S-fin: Shannon; S-inf: entropy density, R1-INF (G4)); constraints only if fixed by a record independent of every target | posit (iv), Main:738; Jaynes [O] | beyond dynamics (ledger posit) |
| P2∘P5 | Maximal entropy over `Erg_G` | the conjunction of P5 and P2 | beyond dynamics |
| P3a | Weak limit of the P2-selected laws on S-tor as `L → ∞` | finite representative; NR-1 Prop. 4.3 | beyond dynamics (inherits P2) |
| P3b | The empirical law along the actual orbit (time frequencies) | QB-1 ruling: operational frequencies are the target (#1059 c.6624262539) | dynamics plus a datum (the microstate) |
| P4 | Zero-noise limits of stationary laws of `X ↦ FX + (ξ, 0)`, `ξ` i.i.d. over sites and ticks with a single-site law `ν` on `𝔽_q` that is not a point mass | weakest generic perturbation respecting A5's additive structure; criterion N (LAW-LIFT Q4) generalized to every non-degenerate additive noise | beyond dynamics (external noise) |
| W | Observer/preparation conditioning: the relevant law is `μ(· | E)` for a one-time window event `E` | QB-2 ruling: invariant prior, then conditioning (#1059 c.6624262539); Main:62 | observer/preparation |

**Excluded from the list, each for a stated reason:** any law selected because a record, lift,
readable export, recoverability or quantum behaviour occurs under it (readiness, §4 T3; O-P2G C5/C6;
LAW-LIFT Q0−1); constrained maximal entropy whose constraint set or values are chosen (P2-MIN ruling,
E10); a single ergodic component chosen freely (LAW-LIFT component rule); non-additive noise (under A5
the noise induced by a linear coupling is additive, Q-N2; reset noise is a countercontrol only, K-RS).

## 3. Target-independence test T (fixed now; reconciles EVIDENCE §3)

A principle passes T iff all three hold:
- **T1.** Its statement names no recovery target: Born form or exponent, quantum recovery, lift,
  records or their retention, readability, recoverability, NC, SET, O-RET.
- **T2.** Each free choice (parameter, class, component, constraint) is fixed by a cited record on
  `main` independent of T1's targets, or the principle's (i)/(ii) verdict is the same for **every**
  admissible value (P2-MIN's universal tuning test). Where natprep-1 U4's open-set reading would give a
  different value, that value is reported beside it and does not decide.
- **T3 (readiness).** It is not stated as "the law under which behaviour B occurs" for any B in T1.

T is separate from physical status. Each principle's status is reported as recorded on `main` (posit,
named hypothesis, criterion or dynamics) and is not upgraded.

## 4. Questions (each VERIFIED, REFUTED or INCONCLUSIVE with the step named; one direction at a time)

For every principle X in §2 and each setting: **(c)** X excludes some law of `𝓕_D` or of all laws;
**(u)** X admits exactly one law; **(t)** X passes T. Plus:

- **Q-E (S-fin).** (a) `Erg(φ) = {unif(O) : O an orbit}`. (b) P2∘P5 gives `unif(O)` for `O` of maximal
  size, unique iff the maximal size is attained by one orbit. (c) ⇒: the counting law is ergodic only
  if `φ` is transitive; ⇐: transitive implies ergodic. (d) Hence P2 and P2∘P5 select the same law iff
  `φ` is transitive. (e) S-tor: is the longest cycle unique? (INCONCLUSIVE permitted, step named.)
  (f) S-inf: Haar is in `Erg_G` and maximizes entropy density over `Inv_G`, so P2 and P2∘P5 agree there.
- **Q-W (S-fin).** For `E ⊆ S` and an observable class `𝓞` of functions of the state at the event
  time and later: ⇐ if every `unif(O ∩ E)` with `O ∩ E ≠ ∅` induces the same law on `𝓞`, then
  `μ(·|E)` on `𝓞` is the same for every `μ ∈ Inv(φ)` with `μ(E) > 0`; ⇒ the converse.
- **Q-W∞ (S-inf, S-tor).** Window events `E` (cylinders of both slices on a finite window, one time);
  `𝓞` = law of the window state one tick later. Does `μ(·|E)` on `𝓞` agree across `𝓕_D`, and
  across `𝓕_D⁺`?
- **Q-N1.** For every prime `q`, `α ≠ 0`, `d ≥ 1` and non-degenerate `ν`, product Haar is the unique
  stationary law of the P4 chain. (Existence and uniqueness stated separately.)
- **Q-N2.** If `X_{t+1} = FX_t + (BY_t, 0)` with `B` a continuous homomorphism and `Y_t` i.i.d. of law
  `η`, independent of the past (hypothesis H-IND), then the kernel is convolution by `ζ = B_*η`.
  ⇐: if `sup_{a ≠ 0} |ζ̂(a)| < 1`, Haar is the unique stationary law. Countercase: if `ζ = δ₀`, every
  law in `Inv_⟨F⟩` is stationary. Whether H-IND follows from a closed bijective dynamics is reported.
- **Q-AG.** Among principles with (u) VERIFIED in a setting, do they select the same law?

## 5. Decision rule (first match per setting; not relaxed after the argument)

Components: **C-D** = SELECTS iff `|Erg_G| = 1`; CONSTRAINS iff `|Erg_G| ≥ 2` and `Inv_G` is not
every law; INCONCLUSIVE otherwise. **C-O** = SELECTS iff Q-W∞ (or Q-W) gives agreement for every event
in the class over `𝓕_D` **and** `𝓕_D⁺`; FAILS on a witness; INCONCLUSIVE otherwise.

1. **VOID** if any control in §6 fails.
2. **(i) DYNAMICS-SELECTS** if C-D = SELECTS.
3. **(iii) CONDITIONING-SELECTS** if C-O = SELECTS.
4. **(ii) + (iv)** if C-D = CONSTRAINS and C-O = FAILS. The report states: "the dynamics constrains the
   admissible laws to `Inv_G`, which has at least two ergodic members; conditioning on window events
   does not remove the dependence on the member; a unique law, if one is required, needs a principle
   beyond the dynamics and that conditioning." It then lists, from the P-table, each principle with
   (u) and (t), and Q-AG. It does not assert that a unique law is physically required: the
   realization-datum reading (Main:60) remains admissible.
5. **(ii) with (iv) INCONCLUSIVE** if C-D = CONSTRAINS and C-O = INCONCLUSIVE.
6. **INCONCLUSIVE**, with the step named, otherwise.

The labels are attached to settings, never to OI as a whole. Verdict text is generated from the cells.

## 6. Controls (known answers; each can fail only by a misapplied rule or a citation error)

| ID | Input | Required output | Provenance / layer |
|---|---|---|---|
| K-LL | (2,1,3), `ν` = Bernoulli(`ε`) flips | Haar unique stationary (reproduces LAW-LIFT Q4) | prior corpus, [P-main] |
| K-½ | `q = 2`, `ε = 1/2` | one step makes the current slice i.i.d. uniform; two steps give Haar from any law | prior corpus (O-ACC2 C8, off `main`), re-derived [P-here] |
| K-PM | maximal entropy at a fixed mean of a chosen conserved quadratic (P2-MIN x6) | T fails (chosen constraint, free scale), reproducing P2-MIN's ruling | prior corpus, [P-main] |
| K-GG | R1-INF Prop. 6: `d = 1` generalized Gibbs family | (u) not VERIFIED: `2(q−1)` free densities; T2 fails | prior corpus, [P-main] |
| K-RDY | readiness: `μ_{K_σ}` selected by `b ∈ ker L`; O-P2G's `δ₀ ⊗ β` chosen to recover | T3 fails; neither enters any cell | prior corpus, [P-main] |
| K-TR | S-fin with `φ` one cycle | C-D = SELECTS; P2, P2∘P5, P3b agree; label (i) | [K] `ensembleDetermined_of_transitive` |
| K-W+ | S-fin, `E` inside one orbit | Q-W agreement holds | new, elementary [P-here] |
| K-BER | (2,1,3), Bernoulli(`p`) product, `p ∉ {0, 1/2, 1}` | not `F`-invariant: the new current bit is a sum of 7 independent Bernoulli(`p`) bits, and `(1−2p)⁷ = 1−2p` forces `p ∈ {0, 1/2, 1}`; so P1 (c) holds | new, elementary [P-here] |
| K-R9 | R1-INF Prop. 9 | `d = 1`: P2 without translation invariance selects Haar; `d ≥ 2`: `m_H` is a second maximizer | prior corpus, [P-main] |
| K-RS | reset noise (a site set to 0 with probability `ε`) | Haar is not stationary for `ε > 0` (one-site marginal `ε + (1−ε)/q ≠ 1/q`); the zero-noise limit is not decided and enters no verdict | new, elementary [P-here] |

K-TR and K-W+ show that labels (i) and (iii) are reachable under the rule.

## 7. Outcomes fixed in advance (disclosed)

- **C-D, S-inf (every `q` prime, `α ≠ 0`, `d`) and S-tor: CONSTRAINS.** `δ₀` and Haar are in `Erg_G`
  (Haar ergodic: R1-INF Lemma 4 [P-main]); K-stag is a third at (2,1,3) (it is invariant under the
  point group and `R`, by hand). K-BER gives (c). **C-D, S-fin: SELECTS iff `φ` is transitive** [K].
- **C-O, S-inf and S-tor: FAILS.** With `E = {u₀ = 0, v₀ = 0}`, `δ₀` predicts `u₀ = 0` at the next tick
  with certainty and Haar gives each value probability `1/q` (`L ≥ 3`, so the six neighbours are
  distinct sites outside the window). On `𝓕_D⁺` at (2,1,3): with `E = {u₀ = a, v₀ = a+1}`,
  `½Haar + ½K-stag` gives `P(u₀′ = a+1 | E) = 5/6`, Haar gives 1/2.
- Hence the headline at S-inf and S-tor is **(ii) + (iv)**, unless a control or a disclosed witness
  fails review. This follows from results on `main` and these hand checks, not from the rule.
- P1: (c) VERIFIED, (u) REFUTED, (t) passes. P2 at S-inf: (u) VERIFIED with translation invariance
  (R1-INF Prop. 3), REFUTED without it at `d ≥ 2` (Prop. 9). P3a: Haar (NR-1 Prop. 4.3). P3b: (u)
  REFUTED as a selection of the microstate (R1-INF Prop. 7; BSB Lemma A, off `main`). P4 (Q-N1):
  Haar, by the LAW-LIFT Fourier argument with `|ν̂(c)| < 1` for `c ≠ 0`; Taati (2021) [O] for reversible
  CA with positive additive noise.
- **Informative outputs:** Q-E (b)–(e), the non-commutation of P2 and P2∘P5 on finite
  representatives and its absence at S-inf; Q-W in both directions; Q-N2 and the status of H-IND; the
  (t) column, in particular whether P2's translation-invariance clause and P4's noise class pass T2;
  Q-AG.

## 8. Provenance and support

Prior corpus: E1–E15 and #1082's Lemmas N2.1, A, A3 (off `main`; re-derived where used). Standard
external [O]: ergodic decomposition, Birkhoff, Jaynes, Taati 2021, Marcovici–Sablik–Taati 2019,
Kari–Taati 2015, Pivato–Yassawi 2002, Host–Maass–Martínez 2003, Sablik 2007 (EVIDENCE §5), each for
its named statement. New to the corpus (EVIDENCE §4 search): Q-E (b)–(e), Q-W, Q-N1 beyond `q = 2`,
`α = 1`, Q-N2, K-BER, K-RS, the §7 window witnesses. Every report cell carries [K], [P-main],
[P-here] or [O].

## 9. Scope boundaries

- **O-ACC.** No statement about records, previous-slice information or record channels. Q-W∞ uses
  one-time window events and next-tick predictive laws only. A stationary correlation such as K-stag's
  is a property of the state, not a written record. O-ACC's question is not decided.
- **Exponent.** Q-C and Q-D's direction "context independence ⇒ law" are left to the next unit (O1).
  Q-D's direction "law ⇒ exponent on native data" is recorded from E6 only.
- **O3.** γ is not formalized here; P2 is evaluated in the A1-free form and with record-fixed
  constraints only.

## 10. What outcomes do not establish

No outcome establishes that any law is physical, adopts a premise, or changes the status of posit
(iv), A1, A5, criterion N or a kernel result. (ii) + (iv) does not show that no further principle or
observer mechanism exists outside §2 and the window event class, nor that a unique law is required.
A principle that passes T is target-independent, not thereby justified (§A.29). Selecting Haar is not
evidence for F-B (AW-HAAR). Nothing bears on the exponent, on (c) or (d), or on C-1.

## 11. Size and stop

Report of at most about 10 pages. A step needing more than about 2 pages of new argument is
INCONCLUSIVE with the step named. Stop at the first of: every component decided or INCONCLUSIVE; a
step needing a new physical premise (recorded, not adopted); an INCONCLUSIVE component on which the
remaining components depend. No widening of §2 or §3 after the argument; widening is an owner decision
and does not change this unit's verdict.
