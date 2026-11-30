# A5-PHYS (#1049): evidence review, revision r3.3

**Standing: WIP / UNVERIFIED. Planning record.** Source reading by read-only `git` at the base. No
computation, Lean, manuscript edit, premise change or GitHub write. States no new result.

- **Base** `main` = `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. **Branch**
  `research/a5-phys-1049-20261130`. Labels as in PLAN.md.
- **Revision r1.** Answers the review of r0 at `fe6008b2`. Row identifiers are kept from r0; rows
  not needed by PLAN §4 or §5 are omitted, not renumbered. Overlap boundaries are in PLAN §11.
- **Revision r2.** Answers the delta re-review of r1 at `5c1bca4f`: §0 (posting time), §3 (use
  column), §4 (F3, F4), §7 item 1, §8 (r1 row), §9 (Q-O9; Q-O3 updated).
- **Revision r2.1.** Applies the acceptance nit of r2 at `e630b736` to Q-O9 (§9).
- **Revision r3.** Records the owner's Q-O9 ruling (§9) and its trace (§8).
- **Revision r3.1.** Answers the review of r3 at `4ba16c8c` and records the owner's rulings at #1049
  comment 7282352470 (`amaybaum`, 2026-11-30T15:02:41Z): §4 (measured couplings MC; kinds of
  linearity), §8 (trace row), §9 (rulings; Q-O3 updated).
- **Revision r3.2.** Answers the delta check of r3.1 at `7e1e2041`: §4 MC states the targets'
  precision.
- **Revision r3.3.** Corrects the uncertainty of 1/α_em(M_Z) in §4 MC (acceptance of r3.2 at
  `952d5ef1`).

## 0. Authorization (§A.42 item 7)

Owner `amaybaum`, decision of 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292
(14:04:49Z) and #1049 comment 7280804235 (14:04:54Z), verbatim:

> "Start lightweight planning now, building on LINAFF-SEL-1 and the posit ledger. The central
> question is why fundamental physical dynamics should be linear, rather than whether linearity is
> mathematically convenient. Assess superposition of disturbances, reversibility and composition as
> candidate physical motivations, not established justifications. The investigation must allow three
> scientific outcomes: Linearity receives independent physical justification. A weaker or
> alternative assumption proves preferable. No sufficient physical justification is identified. Do
> not privilege the preservation of A5 over scientific correctness."

Owner `amaybaum`, #914 comment 7280723092 (2026-11-30T14:01:42Z): "Do not increase administrative or verification
complexity merely because more investigations are running."

## 1. A5 and the shared ingredient

| # | Statement | Layer | Source |
|---|---|---|---|
| A-1 | additivity of `F` over the alphabet | [K] | `OIBridge/SubstratumInterfaceAudit.lean`: `def A5 : Prop := ∀ c c' : 𝒮.ι → 𝒮.V, 𝒮.R.F (c + c') = 𝒮.R.F c + 𝒮.R.F c'` |
| A-2 | ledger item (vii) | [P] | Main:738: "(vii) linearity of the substratum update (A5), a further restriction beyond the affine condition. The affine step uses base-point-independent first differences, which telescope to a constant plus an additive map" |
| A-3 | Substratum statement | [P] | Sub:100: "Linearity imposes the additional zero-constant condition. The operational warrant for base-point independence remains open (§4)." Sub:274: "A5 remains a stipulation for the selected linear branch." |
| A-4 | S1; A5 not implied by center independence | [P] | SM:240: "on a ring of four sites over $\mathbb{Z}/5\mathbb{Z}$ the rule $x_i(t+1)=x_{i-1}(t)+x_{i+1}(t)+1-x_i(t-1)$ is reversible, commutes with translations, and is center-free and affine; it has no fixed point" |
| A-5 | posit (xiii), shared with A5 | [P]; [K] | Main:738 (xiii): "each site of (viii) carries a previous and a current value in a finite abelian group, and one step is $x(t+1) = F(x(t)) - x(t-1)$"; [K] `a2_every_substratum` |
| A-6 | lift-level reading; unproved bridge | [P] | SM:224: "At either the substratum-symbolic level or an observer-level linear lift"; SM:232: "the map $\varphi\to L_{\rm obs}\to\Delta_g$ is not proved anywhere in this framework." |

## 2. Prior records cited

| Record | Path on `main` | Used for |
|---|---|---|
| A5-LA | `verification/programmes/substratum/a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` | D1–D16; N1–N11 (N1 restates A5; N2 affine; N3, N5 every rule; N4 affine quadratic invariant); B0.2 (fixed point ⟺ translation-conjugate to the linear part) |
| LINAFF-SEL-1 | `…/a5-linear-affine-20261104/linaff-sel-20261130/` | S0, D4 outcome (d), RC, AW-LINAFF-1, E-4 |
| POSIT-MIN | `verification/audits/foundations/posit-min-20261120/AUDIT.md` | (vii)(c) not forced; (vii)(d)(1), (d)(2); T1, T4, T5; R_obs non-affinity clause; D1, D2 |
| UNIV-1 | `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md` | Theorem L; Proposition 1.4 [W, EC A4] |
| NR-1 | `verification/audits/foundations/nr1-near-return-20261116/NR-1.md` | Theorem 3.3 |
| BSM-1 | `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/` | Q-N1, P4 |
| HexLatticeGas | `verification/lean-mathlib/OIBridge/HexLatticeGas.lean` | `hexSubstratum_not_A5`; `hexSum_mass_hexGas` (PM7, deferred) |

POSIT-MIN (vii)(d)(1), verbatim: "Affine ... it escapes neither T1 nor T4: OA-1 D5 holds for every
affine rule ..., and `Main:364`'s argument — the difference `(φ(s'))_i − (φ(s))_i` depends only on
`s' − s` — holds verbatim for affine `φ`". (`Main:364` there is Main:370 at this base.)

POSIT-MIN's non-affinity clause (Σ_OBS), verbatim: "an update that is not affine in any abelian-group
coordinatization of the cell alphabets in which settings, records and carriers are cell content".

## 3. Dependency inventory (rows that the must-preserve set M of PLAN §4 and W0's test draw on)

Codes: `LIN_V`, `AFF_V`, `LIFT`, `REV`, `NONE`, `CONS` (consequence of A5 or tension), `TBD`.

Use: `M` (in PLAN §4's must-preserve set), `W0` (W0's test, PLAN §5), or `excl.` (excluded from
M, with the content reason given in PLAN §4).

| # | Consumer | Site | Property | Source | Use |
|---|---|---|---|---|---|
| I-1 | characterization, finite-horizon representation | Main §3.4 | `NONE` | [K] `obsTheory_rule_independent`; A5-LA C4 | M |
| I-2 | permutation unitarity | Main:272 | `REV` | [P] | M |
| I-3 | readback and hidden-memory results | Main §2.3, §3.4 | `NONE` | [P] | M |
| I-4 | continuous path | Main §3.2 | `NONE` | [K] `driveQ_isContinuousPath` | M |
| I-5 | Lemma 2, separability threshold, Corollaries 1–2 | Main:294–326 | `LIN_V` of the displayed 𝔽₂ realization | [P]; POSIT-MIN (vii)(b) | excl. |
| I-6 | state-independent coupling graph | Main:370 | `AFF_V` | POSIT-MIN (vii)(d)(1) | W0; excl. |
| I-7 | quadratic invariants, cycle splitting | Main:738 (v); SM:294 | `LIN_V`; affine analogue Q′ | A5-LA D5, D6 | W0; excl. |
| I-8 | wave-form Lemma | SM:224 | `LIN_V` or `LIFT` | [P] | M |
| I-9 | Stage 2(b) wave equation | Sub:159 | `LIN_V`; affine gives form plus a constant | A5-LA D1 | M |
| I-10 | Stage 2(d), Theorem 23 gauge output | Sub:163 | `LIN_V`; affine singlet U(1) open (Q4) | A5-LA D3, D16 | M |
| I-11 | SM §6 link-difference map | SM:811 | `AFF_V` (uniform offsets) | A5-LA D4 | M |
| I-12 | period qL | SM:92 | `TBD` (A5-LA D7: "not examined") | A5-LA D7 | excl. |
| I-16 | `StochasticInterface` gap | kernel | `LIN_V`; extends to uniform affine | [K] `phi_fixes_zero`; A5-LA B3.1 | excl. |
| I-17 | `HydroSourceAudit` gate | kernel | `LIN_V`; affine closure degree ≤ 1 | [K] `coarseCloses_nsmul`; A5-LA B3.4 | excl. |
| I-18 | A6 interface | kernel | additivity in the link type `V →+ V` | A5-LA D14 | excl. |
| I-19 | lift stationarity | LINAFF S0 | `AFF_V` object at O-lift | [P-main] | excl. |
| I-20 | Haar uniqueness under additive noise | BSM-1 Q-N1 | `LIN_V` as argued; `AFF_V`: `TBD` | [P-main] | excl. |
| I-21–23 | P8, RECFORM-1, RECFORM-2 | off `main` | `LIN_V`, `LIN_V`, `TBD` | [P-off]; §8 | excl. |
| I-24 | non-universality | UNIV-1 Theorem L | `CONS` | §2 | W0; excl. |
| I-25 | P-divisibility under Haar | NR-1 Theorem 3.3 | `CONS` (T5) | §2 | W0; excl. |
| I-26 | no conditional dynamics or confined records | MR★, OA-1 D5 | `CONS` for `AFF_V` (T4) | POSIT-MIN | W0; excl. |

## 4. Observation anchors (PLAN §5 (a1), (b1); W0's test)

Corpus anchors, at their stated layers:

| # | Anchor | Bears on | Hypotheses |
|---|---|---|---|
| T1 | Bell violation; adopted branch outside (vii) (Main:426) | `AFF_V` and `LIN_V` | POSIT-MIN T1; (vii)(d)(1) |
| T4 | records, conditional dynamics | `AFF_V` | inclusion reading (POSIT-MIN D2 open); site-additive coarse variables |
| T5 | accessible memory | `LIN_V` under Haar on ℤ^d | NR-1's (U), (Λ), (Q), (Haar), (R), (LC) |

Field-level anchors, cited from memory and verified before use. Object is the observed field
description, read at O-lift; no bridge to O-rule is stated (SM:232). §A.24 class as listed.

| # | Observation | Direction | Object | Bridge | §A.24 class |
|---|---|---|---|---|---|
| F1 | superposition of electromagnetic waves in vacuum (interference) | for linear propagation | O-lift | none stated | raw/direct |
| F2 | light-by-light scattering (ATLAS, Pb–Pb ultraperipheral collisions) and Delbrück scattering | against exact linearity of the field | O-lift | none stated | raw counts; cross-section inferred through QED |
| F3 | non-abelian gauge self-interaction (LEP four-jet angular correlations measuring the colour factor C_A; running of α_s) | against | O-lift | none stated | angular distributions raw; C_A and α_s inferred through QCD fits |
| F4 | gravitational nonlinearity (binary-black-hole merger waveforms; post-Newtonian periastron terms in binary-pulsar timing) | against | O-lift | none stated | timing and strain raw/direct; waveform and post-Newtonian parameters inferred |
| QNL | bounds on nonlinear quantum state evolution | for state-level linearity | O-law | linear for every bijection (Main:272) | raw/direct bounds |
| MC | measured gauge couplings at M_Z, MS-bar scheme: α_s(M_Z) = 0.1180 ± 0.0009, 1/α_em(M_Z) = 127.951 ± 0.009, sin²θ_W(M_Z) = 0.23122 ± 0.00004 (values and uncertainties from memory), hence 1/α_3 ≈ 8.47, 1/α_2 ≈ 29.6, 1/α_Y ≈ 98.4 (1/α_1 ≈ 59.0 with the u(1) normalization factor 5/3); the normalization SM §6.3 uses is checked against these before use | empirical targets for M-11 (PLAN §4) | observer level | none stated | inferred through the electroweak and QCD fits of the standard pipeline |

Kinds of linearity (PLAN §1): F1 bears on approximate linearity at O-lift; F2–F4 contradict exact
effective linearity of the observed fields and are compatible with approximate linearity; QNL bears
on effective linearity at O-law; T1, T4, T5 bear on fundamental linearity. MC values above are from
memory.

PM6(6a) is an alternative explanation of F1 (linear propagation at small amplitude from a nonlinear
or unrestricted rule), bearing on W3 and W4 (PLAN §3.3).

## 5. Literature (bibliographic, from memory; verified before use)

| Topic | Source | For |
|---|---|---|
| CA structure | Hedlund, Math. Systems Theory 3 (1969) 320–375 | PM4(4a) |
| reversible nonlinear CA | Toffoli, Margolus, Physica D 45 (1990) 229–253; Fredkin, Toffoli, Int. J. Theor. Phys. 21 (1982) 219–253 | PM2, PM4(4a) |
| medial quasigroups are affine over abelian groups | Toyoda (1941); Bruck (1944) | PM1(1b-ii) |
| group shifts | Kitchens, Ergodic Theory Dynam. Systems 7 (1987) 249–261; Schmidt (1995) | PM1(1b) |
| reversible and Clifford QCA | Schumacher, Werner, arXiv:quant-ph/0405174; Schlingemann, Vogts, Werner, arXiv:0804.4447 | PM5 |
| no-signalling and linearity | Gisin, Phys. Lett. A 143 (1990) 1; Polchinski, Phys. Rev. Lett. 66 (1991) 397; Simon, Bužek, Gisin, Phys. Rev. Lett. 87 (2001) 170405; Jordan, Phys. Rev. A 73 (2006) 022101 | PM3(3b), (3c) |
| tests of nonlinear QM | Weinberg, Ann. Phys. 194 (1989) 336; Bollinger et al., Phys. Rev. Lett. 63 (1989) 1031 | PM8 |

## 6. §A.19 novelty search

`git grep -l -i -F` over `papers/*.md`, `book/*.md`, `verification/**/*.md` at the base,
2026-11-30T14:13Z, file counts: "superposition of disturbances" 0; "superposition principle" 0;
"Hedlund" 9; "Margolus" 12; "Schumacher" 2; "Kitchens" 2; "group endomorphism" 5; "permutive" 10;
"Gisin" 1; "Polchinski" 4. No record found asks whether a site-wise cancellative superposition
operation, locality with reversibility on the first-order class, or a Clifford requirement forces
additivity of the substratum update. A text search; absence under these patterns is not absence.
Rerun with "quasigroup", "medial" and "Toyoda" before any novelty claim.

## 7. Conflicts and corrections

1. **H-NR.** Not a corpus hypothesis: the string does not occur in `papers/`, `book/` or
   `verification/` at the base. Its source is the coordinating audit at #914 comment 7278145390,
   row T7, "an affine rule with P_0 b = 0", which by LINAFF-SEL-1 S0 means, on the real cover, that a
   fixed point exists and φ is translation-conjugate to its linear part: strictly between `LIN_V`
   and `AFF_V` and carrier-dependent (AW-LINAFF-1). It is not W1 (S1 is in W1 and not in H-NR). The
   same row records "no independent prediction a native observable can read (E-4 telescoping)".
   PLAN §2 places its O-rule analogue as `AFF_V^fix` ⊂ `LIN_*^site` (A5-LA B0.2); the cov version
   is LINAFF-SEL-1's and is not re-tested. The quotation was confirmed against the comment by the plan
   reviewer; it is cited as provenance only (§8).
2. **#1049 body framing** ("Amplitude-scale gauge invariance restricts OI's microscopic update to
   affine dynamics") differs from SM:96, Sub:272 and Main:738 (vii), as LINAFF EVIDENCE §7 recorded.
3. **Ledger lines.** Earlier records cite the ledger as Main:726 or Main:732 and the coupling-graph
   argument as Main:364; at this base they are Main:738 and Main:370.

## 8. §A.42 item 8 trace

| Reference | Attached to | Classification |
|---|---|---|
| `research/p8-914-20261130` at `91165c7bbc90c325ad84bda8b15dec668f5c9b05`; `research/recform-914-20261130` at `9ee5726e9b95e5ba29d104c961fdc88d27c4a7ba`; `research/recform2-914-20261130` at `6796a9c360996a577eae4396797f90a84dc192f2` | rows I-21 to I-23 | support off `main` for those rows only; they enter no verdict unless the records are on `main` before this unit's result lands, and are otherwise reported as provenance |
| #914 comment 7278145390 (row T7) | §7 item 1, PLAN §9 (H-NR) | provenance: the origin of the term and an expected finding; W1f's definition rests on A5-LA B0.2 and LINAFF S0 on `main` |
| #914 comments 7280802292, 7280723092; #1049 comment 7280804235 | §0 | provenance: authorization and owner direction, quoted with author and time |
| #1049 comment 7282173659 | §9 Q-O9, PLAN §4 | provenance: owner ruling on M, quoted with author and time |
| #1049 comment 7282352470 (`amaybaum`, rulings of 2026-11-30T15:02:41Z) | §9, PLAN §1, §4, §5, §9 | provenance: owner rulings, quoted with author and time |
| r0 at `fe6008b2`, r1 at `5c1bca4f`, r3 at `4ba16c8c` and their reviews | revision notes | provenance only |
| Issues #1049, #1169, #914, #1059 | accountable Issue, overlap | provenance |
| §4 field anchors, §5 literature | PM readings, anchors | external [O] |

No planned verdict rests on support off `main` once rows I-21 to I-23 are treated as stated.

## 9. Open questions

- **Q-O2.** Is base-point independence (Q-α) in scope beyond PM1(1a)'s known reading?
- **Q-O3.** W3 is tested here under PLAN §5(b); for M it reduces to W4 (PLAN §9). Should its M-10
  node be left to the POSIT-MIN D1 trace instead?
- **Q-O4.** Is full-text reading of §5 authorized? Without it PM1(1b-ii), PM4(4a) and PM5(5b) may
  stop `UNDETERMINED`.
- **Q-O5.** Are exact finite checks authorized (K6 instances beyond hand size)? The plan assumes not.
- **Q-O7.** Owner rulings Q1, Q2 are assumed to apply; K6 uses non-affine pair-alphabet relabellings,
  which Q2 does not address.
- **Q-O8.** Writer, reviewers, resource limits and covering work package for execution.
- **Q-O9 (resolved).** Owner `amaybaum`, ruling given 2026-11-30T14:48:35Z and confirmed 2026-11-30T14:55:26Z, recorded at #1049 comment 7282173659 (posted 2026-11-30T14:56:32Z), verbatim: "Q-O9 ruling: preserve
  the observed content, not necessarily the linear-rule formulation. Requiring every alternative to
  preserve results specifically as linear-rule statements would privilege A5 in advance. Instead:
  Preserve independently established observational and empirical content. Require alternative
  dynamics to reproduce the relevant explanatory consequences. Preserve existing mathematical
  theorems as conditional statements under their original hypotheses, without requiring
  alternatives to satisfy those hypotheses. The investigation must remain open to replacing A5 if a
  physically better justified alternative emerges." Implemented in PLAN §4 (M and checks (h1)–(h3)),
  §5 and §9.
- **Owner rulings of r3.1 (resolved).** Owner `amaybaum`, 2026-11-30T15:02:41Z, recorded at #1049
  comment 7282352470, verbatim:
  - Gauge couplings: "Distinguish experimentally measured couplings from OI's candidate derivation
    of them. The former are empirical targets; the latter is not an established result that
    alternatives must preserve. Specify the relevant energy scale and normalization." Applied in
    PLAN §4 (M-11) and §4 MC above.
  - No-import guard: "Apply it symmetrically to A5 and every alternative. A5 must not receive
    preferential treatment." Applied in PLAN §4 ((h1)–(h3), bridge rule) and §5 (W0's test).
  - Refuting one member: "Reject only that member unless the obstruction is proved to apply to the
    entire class." Applied in PLAN §4 (h2) and §5.
  - "Observed low-amplitude superposition does not necessarily imply fundamentally linear dynamics.
    Nonlinear systems can exhibit approximately linear behaviour in suitable regimes. A5-PHYS must
    therefore distinguish: Fundamental linearity. Effective linearity. Approximate linearity within
    an observational regime. This distinction could enable a physically better justified nonlinear
    theory to preserve the successful observational content of OI." Applied in PLAN §1, §4 (M-8)
    and §6.
  - "The objective is to identify the physically justified dynamics, not to defend A5."
