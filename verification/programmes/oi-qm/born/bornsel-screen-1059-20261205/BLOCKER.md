# BORN-SEL screen: no materially new physical probability-selection mechanism; the blocker

**Standing.** Planning screen under #1059 (BORN-SEL), within the five-lane planning decision of #914
comment 7434606745 (owner, 2026-12-05), whose BORN-SEL condition reads: "Retain the C1/C2 deferrals
unchanged. Proceed with planning only if a materially new physical probability-selection mechanism is
identified." No computation, no Lean, no manuscript, Issue or registry edit; no premise proposed or adopted.
C1 (cycle census, Q4c) and C2 (exact readout law, Q5) of the BS-NL plan stay deferred. Physical measurement
sourcing remains NOT PASSED. Corpus at `main` `35580d262a98be35df0b6903ae444d07a1688c40`. The lemma in §2 is
argued here by hand and is unreviewed.

**Goal link (§A.47).** #1059 (Foundational), part (b) and its physical-selection question: does a measurement
architecture select outcome probabilities, or transfer probabilities inherited from preparation laws? This
screen decides only whether a planning unit is warranted. Output: no plan; a blocker statement.

## 1. Mechanism classes already tried or excluded

| # | Class | Outcome | Source |
|---|---|---|---|
| X1 | Invariance of the law under the update (P1) | constrains, does not select unless φ is transitive | BSM-1 `reconstruction/born-sel-measure-1059-20261130/REPORT.md` §2, label (ii); kernel `invariance_does_not_select` |
| X2 | Ergodicity / single-history law (P5, P3b) | microstate is a datum; on finite representatives disagrees with counting | BSM-1 §3, §7 |
| X3 | Maximal entropy, alone or on ergodic laws (P2, P2∘P5) | selects counting / Haar only through posit (iv) | BSM-1 §2, §3; P2-MIN |
| X4 | Translation / point-group symmetry with entropy (P0∧P2); typicality limits on tori (P3a) | Haar, resting on (G3) or posit (iv) | BSM-1 §2, §6 |
| X5 | Zero-noise / external-noise stationarity (P4, H-P4) | Haar under fresh non-degenerate noise; relocates the law to the environment and to H-IND, which fails by recurrence on finite carriers; no independent physical support for its decorrelation features | BSM-1 §5; BSM-2 (branch `research/bsm2-1059-20261130`, `f255db0a`) |
| X6 | Conditioning on window events (mechanism (a)) | removes law dependence exactly for observables the window event determines | BSM-1 §4, Q-W∞ |
| X7 | Asymptotic randomization / diffusivity / mixing (method-of-arbitrary-functions type) | P8⁺ fails for every power of the native rule; diffusivity undecided; MIX-PHYS closed, "No further diffusivity investigation is authorized" | #914 c.7284538982; LAW-LIFT `reconstruction/law-lift-914-20261130/REPORT.md` A3 |
| X8 | Nonlinear reversible rules (BS-NL) | one-tick readouts DEEP-DEPENDENT on the deep-digit law; no physical selection; C1/C2 deferred | `born/bs-nl-1059-20261201/BS-PAPER-RESULT.md` and its review |
| X9 | Native sign symmetry over successive reads | fixes relative sign weights; leaves `(r, w)` free | `reconstruction/future-record-and-sign-symmetry-914-20261204/02-PROBABILITY-SELECTION-RESULT.md` |
| X10 | Additive native feeder / donor; feedback | common law iff the donor law is uniform, or a signal-dependent donor; the law is inherited from the donor | `reconstruction/carrier-exchange-and-native-pulse-914-20261204/02-NATIVE-PULSE-SELECTION-RESULT.md` |
| X11 | Physical preparation processes (pressure release; feedback loading; quantum-dot charge and drive) | each stops at the source of the preparation law | `born/physical-law-selection-1059-20261201/RESULT.md`; `reconstruction/coherence-access-and-reservoir-preparation-914-20261204/02-JOINT-PREPARATION-RESULT.md`; `three-plan-reviews-914-20261203/01-QUANTUM-DOT-RESULT.md`; `composition-and-dot-plan-reviews-914-20261203/02-DRIVE-TO-PREPARATION-RESULT.md`; `entangled-input-and-charge-calibration-914-20261204/02-TWO-COLOUR-DOT-RESULT.md` |
| X12 | Observer formation (mechanism (b), H-OBS-FORM) | not statable independently of its target | #914 assumption table T4; BSM-1 §12 |
| X13 | Representation-level routes: Born-form exhibition; Gleason-type context independence; envariance / decision theory | Born form exhibited, exponent not selected (O1); no kernel result for (d); the envariance literature presupposes a purifiable state space | Main §3.4; #1059 body (BORN-SRC-1); purification record below |

All paths are relative to `verification/programmes/oi-qm/`.

## 2. Decisive branch (depth-first, §A.31)

**N0. Productivity test, fixed before N1.** A candidate qualifies as materially new only if it (i) uses
the posits already on the ledger, adding none; (ii) is not one of X1–X13 and does not reduce to one; (iii)
produces a non-degenerate record law that is common across an eligible class of preparations matching on
the controlled setting and accessible record, without that law being assumed for a member of the class; and
(iv) is not epistemic choice, invariance or conditioning.

**N1. What every record law on OI's carrier is.** The update is a deterministic bijection; a record is a
function of the evolved state. For a fixed controlled setting `c` the record of an attempt is `D_c(k)`, with
`D_c = R∘Φ` restricted to the fibre `K_c` of joint hidden configurations (system, apparatus, environment)
compatible with `c`, and its law is the pushforward `(D_c)_#μ` of the joint initial law `μ` on `K_c`. This
is the classical-carrier consequence of the purification record (Q2: a point-mass ready state with a
reversible contact gives a deterministic channel; non-deterministic record laws need a mixed preparation,
the HIR structure, not a pure-environment dilation), and it matches X10 exactly. Check: definitions; the
pushforward is affine in `μ`. *Verdict:* any selection is constancy of `μ ↦ (D_c)_#μ` on the eligible class
`𝒞`.

**N2. Lemma (flat classes force determinism; argued here).** Let `K_c` be finite, `1 ≤ m < |K_c|`, and let
`𝒞` contain the uniform law `u_T` on every `T ⊆ K_c` with `|T| = m`. If `(D_c)_#u_T` is the same for every
such `T`, then `D_c` is constant on `K_c`. *Proof.* For `T′ = T \ {k} ∪ {k′}`,
`(D_c)_#u_T − (D_c)_#u_{T′} = (δ_{D_c(k)} − δ_{D_c(k′)})/m`, so `D_c(k) = D_c(k′)`; single swaps connect all
pairs. The case `m = 1` is the point masses, as in the BS-NL review's countercase to SELECTED-ON-𝒟. *Verdict:*
an eligible class closed under the flat laws of any size below the fibre gives no non-degenerate common law.

**N3. Approximate selection returns the counting law.** If `(D_c)_#μ` lies within total variation `ε` of a
law `ν` for every `μ ∈ 𝒞`, and the convex hull of `𝒞` contains `u_{K_c}` (it does for any class invariant
under permutations of `K_c`, since `u_{K_c}` is the average of the `u_T`), then `(D_c)_#u_{K_c}` lies within
`ε` of `ν`. *Verdict:* every symmetric selection, exact or approximate, selects the counting (on infinite
carriers, fibre-Haar) pushforward; that is posit (iv), H-P, which is the common source BSM-1 §9 found behind
X3–X5 and X7.

**N4. The remaining freedom.** A non-degenerate common law that is not the counting pushforward needs an
eligible class that excludes the small flat laws (N2) and is not permutation-symmetric (N3): a restriction on
the hidden-resource laws an attempt can carry, fixed by physics rather than chosen. Every class X1–X13 is one
such restriction or a failed attempt to derive one: invariance (X1, X9), entropy or typicality (X2–X4), fresh
noise (X5), conditioning (X6), mixing of the input (X7), deep-digit or donor laws (X8, X10, X11), and
observer formation (X12). The probabilities are then inherited from that restriction, which is the
classical inherited-uncertainty structure.

**N5. Pressure test of the favourable candidate.** Candidate: an embedded observer's finite capacity (F1;
purification record Q5, effect restriction) bars point-mass preparations, so the operational class excludes
the small flat laws without a posit. It fails (ii) and (iv). F1 bounds what the observer records and
controls, not which hidden configuration occurs: each actual attempt starts from one configuration, so the
law across attempts is the single-history frequency of hidden resources (X2), or needs freshness of those
resources across attempts (X5, H-IND); the observer's ignorance of them is epistemic. Further candidates
screened and reduced: record persistence or redundancy as a selector (conditioning, X6, or X12); feedback
preparation (X10, X11: deterministic common outcomes or donor-inherited laws); final-boundary or two-time
selection (a new premise, outside N0 (i)); restricted non-polytopal preparation domains (purification record
Q2, Main §3.4 Remark: still classical mixed laws on the carrier, so N1 applies); nonlinear rules (X8, with
C1/C2 deferred).

## 3. Verdict

**Blocker.** No candidate passes N0. The blocker is N1–N3: on a deterministic reversible carrier every record
law is the pushforward of the joint preparation law, so a measurement architecture can at most coarse-grain
over hidden resources. A common law across eligible preparations is then degenerate (N2), the counting or
Haar pushforward of posit (iv) (N3), or inherited from a non-symmetric restriction on hidden-resource laws
(N4), which X1–X12 have tried to source without success. Selection by the architecture itself is excluded in
this exact sense; it is not shown that the needed restriction cannot be derived.

**What would have to be true for a new mechanism to exist** (each a theorem or sourced fact, not a posit):
1. A derivation, from the existing ledger and the observer's embedding, that every hidden-resource law
   an embedded attempt can carry on the read's dependency cone lies in a class excluding the small flat
   laws: a derived relaxation statement. On present records this route runs through diffusivity
   (X7, closed by owner ruling) or observer formation (X12, not yet stated independently of its target).
2. That class must be fixed without reference to the target weights (BSM-1 test T), and it must not be
   permutation-symmetric on the fibre, or the selected law is the counting pushforward (N3) and the question
   reduces to posit (iv) and the exponent question O1.
3. For Born-type selection the common law must vary with the controlled preparation as the quadratic form
   does, derived rather than read off the Born-form representation (Main §3.4), with C1/C2's deferral
   unchanged.
4. Alternatively, a change to the carrier (non-deterministic or non-classical substratum) would bypass N1.
   That is a Layer-0 revision under §A.29 and outside this screen's mandate.

Execution of any successor needs a separate owner approval.

## 4. References off `main` (§A.42 item 8)

- Purification record, branch `research/purification-914-20261205` at `3e089db6`
  (`reconstruction/purification-914-20261205/RESULT.md` Q2 and Common measurement architecture;
  `SYNTHESIS.md` §4): **support off `main`** for N1's attribution. N1's content is restated and argued here
  from the definitions, so the verdict does not rest on it; it lands with that record or this attribution is
  narrowed.
- BSM-2, branch `research/bsm2-1059-20261130` at `f255db0a`: **provenance** for X5's second clause; X5's
  first clause rests on BSM-1 on `main`.
- Issue and comment numbers (#914 c.7434606745, c.7284538982, T4 table; #1059 body): provenance for scope
  and rulings.
