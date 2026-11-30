# LAT-EXP (#873, #1245): stage S2 checkpoint (authority, re-pin, sources)

## Header

- **Frozen plan.** `66a281153db9aca626a983a9c5c4bb7b6bda4d20` (PLAN and EVIDENCE rev1.1) on `research/lat-exp-873-20261130`, draft PR #1687.
- **Base.** D is `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`; line numbers are at D.
- **Scope of this stage.** S2 only: CK-A, CK-B and CK-C (PLAN §10). No control is run, no label is assigned and no question is answered here. Q-L6 runs first at S4.
- **Named conditions.** Decision N (#1245 c.7276768866); E3 is not used. No premise is adopted (§A.50 item 6).
- **Method.**
  - Read-only `git show` and `git rev-parse` of the frozen commit and of D.
  - `gh api` GET on the owner records below.
  - Literature retrieved first-hand from the arXiv API (abstracts), arXiv PDFs (full text, where stated) and the Crossref API (one abstract).
  - No computation beyond hashing.

## CK-A: authority (met)

**Execution approval.** Owner `amaybaum`, recorded at #873 c.7288015351 (2026-11-30T18:33:07Z), with the same text at PR #1687 c.7288016428 (2026-11-30T18:33:09Z). Quoted:
- "Approve execution of both ENERGY-INV and LAT-EXP at their independently accepted plan commits."
- "LAT-EXP — Approved at `66a28115`. OQ-1 — #1169 restriction: Select option (a). Keep gravitational-mechanism routes outside scope. No scoped lift is granted. OQ-2 — ε calibration: Approve the read-only investigation of epoch dependence. OQ-3 — Variants: Record additional alternatives without investigating them. OQ-4 — Computation: Paper only. OQ-5 — Location: Accept the existing directory and branch."
- "First establish whether the competing lattice descriptions represent genuinely different physical realities or merely different mathematical representations."
- "Any preferred-frame or free-fall investigation requiring additional gravitational coupling assumptions can be considered separately afterward."
- "Maintain the eight-lane cap, committed intermediate checkpoints, independent result reviews and the amended §A.29 methodology. Proceed with ENERGY-INV and LAT-EXP. No new physical premise is adopted, and E3 remains closed under decision N."

**Independent plan acceptance.** PR #1687 c.7287975486 (2026-11-30T18:31:30Z) records that the independent non-author delta review of rev1 at `1c24568a` returned ACCEPT-WITH-NITS. It also records that nits N1–N3 are applied at `66a28115`, with a coordinator diff check.

**Planning authority.** #873 c.7287260174 (2026-11-30T18:03:09Z), as quoted in PLAN §0.

**Effect of the owner's answers on the frozen plan** (applied as written; the plan is unchanged):
- OQ-1 (a): §8's SCOPE-BLOCKED rule stands for every leg that needs a gravitational response. No lift is granted.
- OQ-2: Q-L3 runs read-only, after Q-L6.
- OQ-3: a variant found at S4 is recorded and not investigated.
- OQ-4: paper only.
- OQ-5: this directory and branch.
- The owner's priority instruction matches the frozen order of work: Q-L6 first (PLAN §10), with P-OPS, C-UNIT and C-UNIT-T.

**Discrepancy recorded.** PLAN §0 and §11 name the writer as the plan writer of lane 8. The approval record allocates "4 LAT-EXP" and states "writer the plan writer". The writer is the same, and only the lane number differs. The plan is frozen and is not edited; this note records the discrepancy.

## CK-B: frozen plan and re-pin (met)

| File at `66a28115` | Blob | SHA-256 |
|---|---|---|
| `verification/programmes/gravity/lat-exp-873-20261130/PLAN.md` | `360837c8df7e9e0660d4004c7239ab30476b3c41` | `8d970cc99961d3ff8cbdfa3115b845ac59d8a801d1a8d98569e732a9b6c4e660` |
| `verification/programmes/gravity/lat-exp-873-20261130/EVIDENCE.md` | `f4c1c27eb648dd3c7eb656c0c5bb680d6fc9389d` | `98a95c637256ddec651a4184d3278df92e8b811a6b499836fef4d90938d859e1` |

- The directory at `66a28115` contains exactly these two files. The branch history is linear: rev0 `5cbe2118`, then rev1 `1c24568a`, then rev1.1 `66a28115`.
- **Re-pin.** `main` read from the repository API at this stage is `c862eb5ab9eee181c66e95562766f3c452482cfd`, equal to D. Every cited line is therefore unchanged from the plan's pin; no amendment or re-review is triggered. This covers:
  - `papers/Main.md`, `papers/GR.md`, `papers/SM.md` and `papers/Substratum.md`;
  - `verification/audits/foundations/a1-ds-20261117/A1-DS.md`:118–:128;
  - `verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md`:71–:72.

## CK-C: sources (met at the levels stated)

Each entry was read first-hand at the level in the "Read" column; no bound value is used before this commit. "Abstract" means the verbatim abstract from the arXiv API (or Crossref), not a summary.

| Key | Record (as retrieved) | Read | Content confirmed (verbatim where quoted) | Use at S4 |
|---|---|---|---|---|
| Uzan11 | J.-P. Uzan, "Varying constants, Gravitation and Cosmology", arXiv:1009.5514v1; Living Rev. Relativ. 14, 2 (2011) | Abstract; full text §3 Table 5 (PDF p. 23), §4 opening (PDF p. 71), §4 BBN paragraph (PDF p. 79) | Table 5: the BBN observable is "light element abundances", interpreted with the further hypothesis "cosmological model". §4: "A variation of the gravitational constant, being a pure gravitational phenomenon, does not affect the local physics … most constraints are obtained from systems in which gravity is non-negligible … related in the comparison of a gravitational time scale … to a non-gravitational time scale." BBN gives −0.10 < ΔG/G < 0.13 (eq. 153), via the speed-up factor and N_ν | P-TV, D4 (see readings S2-R1, S2-R2) |
| HM18 | F. Hofmann, J. Müller, "Relativistic tests with lunar laser ranging", Class. Quantum Grav. 35, 035015 (2018), doi:10.1088/1361-6382/aa8f7a | Abstract (Crossref) | "A relative temporal variation of the gravitational constant is estimated as Ġ/G₀ = (7.1 ± 7.6) × 10⁻¹⁴ yr⁻¹", obtained with the IfE LLR analysis model, data 1970 to January 2015 | D4, G-leg (see S2-R2) |
| Mat05 | D. Mattingly, "Modern tests of Lorentz invariance", gr-qc/0502097v2; Living Rev. Relativ. 8, 5 (2005) | Abstract | A review of frameworks and of terrestrial and astrophysical constraints | Background for P-LLI, D2, D3, D7. No bound is taken from it at this level |
| KR11 | V. A. Kostelecký, N. Russell, "Data Tables for Lorentz and CPT Violation", arXiv:0801.0287v19 (5 Feb 2026); Rev. Mod. Phys. 83, 11 (2011) | Abstract; version pinned at v19 | "This work tabulates measured and derived values of coefficients for Lorentz and CPT violation in the Standard-Model Extension" | Tables are not read at this level. If S4 needs a coefficient bound, the table is read and committed before the commit that uses it |
| Sat25 | P. Satunin, "Ultra-high-energy event KM3-230213A constraints on Lorentz Invariance Violation in neutrino sector", arXiv:2502.09548v3 | Abstract | "constraints on superluminal neutrino Lorentz Invariance Violation"; "Λ_{n=2} = 1.1 × 10¹⁹ GeV from the absence of neutrino splitting", assuming an extragalactic origin | D2, D7 (see S2-R3) |
| JM01 | T. Jacobson, D. Mattingly, "Gravity with a dynamical preferred frame", gr-qc/0007031v4; Phys. Rev. D 64, 024028 (2001) | Abstract | A generally covariant aether model of preferred-frame effects | Background only. Its gravitational content is outside scope (OQ-1 (a)) |
| DOV02 | M. J. Duff, L. B. Okun, G. Veneziano, "Trialogue on the number of fundamental constants", physics/0110060v3; JHEP 03 (2002) 023 | Abstract; full text pp. 4, 10, 19 | p. 10, as a point of agreement: "Physics is always dealing, in the end, with dimensionless quantities". p. 19 (§8, "Time variation of fundamental units?"): "the 'time variation of a fundamental unit', like c, has no meaning, unless we specify what else, having the same units, is kept fixed. Only the time variation of dimensionless constants … have an intrinsic physical meaning." The abstract records that the authors disagree on the number of dimensionful constants (three, at most two, zero) | Background for P-OPS and C-UNIT-T (see S2-R1) |

**D5 comparison source (fixed here).**
- **Source.** P18-VII: Planck Collaboration, "Planck 2018 results. VII. Isotropy and Statistics of the CMB", arXiv:1906.02552v2; A&A 641, A7 (2020). Read at the abstract level.
- **Content.** The temperature anisotropies "are consistent with the Gaussian predictions of the ΛCDM cosmological model, yet also confirm the presence of several so-called 'anomalies' on large angular scales".
- **Level of comparison.** The measured-level statement is the statistical isotropy of the temperature maps, with the named large-angle anomalies. Its consistency statements are relative to ΛCDM predictions. Any conversion from a lattice patch radius to an angular scale at last scattering needs H(z) and distances from that pipeline.
- **Consequence.** As the frozen plan states (§6 D5, §4 comparison rule), any exclusion through D5 is at most label 4, with the pipeline named. If S4 needs more than the abstract, the relevant sections are read and committed first.
- **Dropped.** The rev0 candidates P13 (Doppler boosting) and S21 (quasar dipole) are not in the frozen EVIDENCE §5. They measure the matter/CMB frame (frozen PLAN §6 D2), and neither is used.

## Readings for S4 (source facts, not labels)

- **S2-R1. Units (supports the frozen controls).** DOV02 p. 19 and Uzan11 §4 independently state the principle behind C-UNIT-T. A time variation of a dimensionful unit has meaning only relative to a stated fixed standard, and a variation of G alone "does not affect the local physics". This bears on Q-L6 and on the owner's instruction to establish first whether the descriptions differ physically. It is recorded as a source fact. The control itself runs at S3.
- **S2-R2. The G-leg of D4 and P-TV needs gravitational dynamics.** By Uzan11 §4, Ġ/G and ΔG/G constraints compare a gravitational timescale, such as orbital periods (HM18) or the BBN expansion rate, with a non-gravitational one. Such a comparison therefore uses a gravitational response law (𝓘1).
  - Under the frozen §8 and OQ-1 (a), such a comparison node is SCOPE-BLOCKED at S4.
  - The non-gravitational leg of D4, dimensionless couplings such as α and μ from line positions (Uzan11 Table 5), stays in scope.
  - This is recorded now so that S4 applies the frozen rule, not a new one. It matches the owner's instruction that investigations needing "additional gravitational coupling assumptions can be considered separately afterward."
- **S2-R3. Sign of the KM3-230213A bound.** Sat25 constrains superluminal neutrino LIV, through neutrino splitting. The lattice's leading dispersion correction is stated to be subluminal (Sub:484, feature (i)). For D2 and D7, Sat25 therefore bears only on a superluminal sector-differential coefficient, not on the isotropic subluminal term.
  - SM:134 cites Sat25 for the coefficient "in the isotropic dispersion" with the qualifier "isotropic / sector-differential".
  - Whether that citation needs a sign qualification is outside LAT-EXP's scope. It is recorded as an observation for the coordinator; no manuscript claim is assessed or changed here.

## Status

- CK-A, CK-B and CK-C are met. No discrepancy blocks S3; the lane-number difference is recorded under CK-A.
- **Off-`main` references added at this stage:** #873 c.7288015351, PR #1687 c.7288016428 and c.7287975486 (provenance of authority, quoted with author and time), and the plan commits on the branch. EVIDENCE §4 is rerun at CK-F.
- **Next stage.** S3: the controls of PLAN §5 and D-IMP's countercontrols, committed before any label.
