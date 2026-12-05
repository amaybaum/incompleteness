# LAT-EXP evidence review (rev1.1)

## 0. Pin and method

- **Pin.** D = `main` at `c862eb5ab9eee181c66e95562766f3c452482cfd`, read from the repository API on 2026-11-30.
- **Revision.** rev1 accompanies PLAN rev1, after the independent plan review of rev0 at `5cbe21182967a7a121d0039ed38fad5e7e182f20` (draft PR #1687; verdict REVISE).
  - It adds L21 (composition, (xvi)), L22 (A2 determinism) and L23 (A1-DS static-slice volume).
  - It restates L1 and L19.
  - It removes the free-fall and PPN-only uses from §5, which are SCOPE-BLOCKED under PLAN §8.
  - It adds the rev0 commit to §4.
  - It updates §6 N2–N4.
- **Revision.** rev1.1 accompanies PLAN rev1.1 (delta-review nits N1–N3); no evidence item changes.
- **Line stability.** Between GRAV-PHYS's base `dac20314b45e5470e736f2ffa21fc9207cc31bb3` and D, `papers/Main.md`, `papers/GR.md` and `papers/SM.md` are unchanged. `papers/Substratum.md` changed four lines in place (the C2-mixing wording), and no line cited here is among them.
- **Method.**
  - Read-only `git show` at D, at `17cef481` (GRAV-PHYS PLAN, CHECKPOINT-S4, VERDICT-S5 and EVIDENCE) and at `5cbe2118`.
  - `gh api` GET on #873, #1245, #914, #1014, #1169 c.7044998279, and the open pull-request list.
  - Corpus search (§A.19) of `papers/`, `book/` and `verification/` at D for the lattice spacing, ε, comoving and fixed-spacing lattices, expansion, the preferred frame, the continuum limit and site creation.
  - No computation.

## 1. Authority and restriction records

| Record | Author, time | Use |
|---|---|---|
| #873 c.7287260174 | `amaybaum`, 2026-11-30T18:03:09Z | GRAV-PHYS accepted at `17cef481`; LAT-EXP and ENERGY-INV planning authorized, with the scope summary quoted in PLAN §0; H-GROW excluded; E3 closed; #1169 restriction in force |
| #873 c.7285834372 | `amaybaum`, 2026-11-30T17:10:25Z | Central objective of the gravity work; "Treat each possible relation as a candidate, rather than assuming the one needed for gravitational reconstruction"; the scoped #1169 lift "for GRAV-PHYS only" |
| #914 c.7286622061 | `amaybaum`, 2026-11-30T17:38:24Z | "An unreachable favourable verdict within a bounded plan must not be interpreted as a general physical impossibility"; "The scoped #1169 lift is confirmed." (GRAV-PHYS); SUBSTATE-1 approved at `3c1cc1be` |
| #1245 c.7276768866 | `amaybaum`, 2026-11-30T11:15:23Z | Decision N |
| #1169 c.7044998279 | `amaybaum`, 2026-11-20T16:37:21Z | "No new gravitational-mechanism unit is authorized." |
| #873 c.7123396974 | `amaybaum`, 2026-11-24T05:55:03Z | Q-P3 / W1-0 planning-only |

The bulleted scope wording in PLAN §0 was relayed by the coordinator. It is not in a recorded GitHub owner comment, so authority rests on the recorded summary in c.7287260174.

## 2. Items on `main` (support)

| # | Item | Source at D | Layer | Use |
|---|---|---|---|---|
| L1 | Posit ledger items: (vi) isotropy, (viii) site factorization, (ix) bounded degree, (x) nearest-neighbour range, (xi) center independence, (xiii) fixed second-order update | Main:738 | Main ledger | P-POS, P-NUM, Q-L4, Q-L6 |
| L2 | "A clock and length calibration rescales both speeds by the same factor"; which speed is c is not derived | Main:426 | [P-main] | P-OPS, C-UNIT |
| L3 | The horizon partition selects a rest frame and no spatial axis | Main:682 | [P-main], conditional on the lemma's hypothesis | P-PF |
| L4 | Lattice preferred frame (update steps simultaneous); Lorentz violation of dimension six at tree level; radiative stability open | SM:130 | [P-main] | P-LLI, P-PF, D2, C-ISO |
| L5 | UHE bound on the isotropic dimension-six coefficient; F14 aligned to the cosmic rest frame | SM:134 | [P-main], literature cited there | P-LLI, D2, D7 |
| L6 | ε_lat = √(6σ) l_p; ε = 2√σ l_p | SM:222; GR:24; GR:318 | Conditional calibration | Notation; D4; K-CAL |
| L7 | ε² = (2/3)ε_lat² on the spherical single-link reading | GR:156 | [P-main] | Notation; D8 |
| L8 | σ ≤ ln q | GR:98 | [P-main] | P-TV |
| L9 | The calibration is stated on exact de Sitter, where "the comoving frame is freely falling"; its FLRW extension is not established | GR:56 | [stmt] | Q-L3, P-HF |
| L10 | The calibration's conditions, H-frame among them | GR:88 | [stmt] | P-HF |
| L11 | H-frame: "the preferred foliation is the comoving one" | GR:470 | Named condition | P-HF |
| L12 | H-Hawking (i): "the preferred microscopic frame becomes the local freely falling horizon frame", open | GR:653 | Named condition | P-HF |
| L13 | The calibrated action scale is independent of H at fixed counting density | GR:376 | [stmt] | Q-L3 |
| L14 | The lattice spacing is fundamental; no continuum limit asserted | GR:292; SM:1448; Sub:225 | [P-main] | P-CON |
| L15 | Leading Lorentz-violation coefficient, using ε_lat = √(6σ) l_p | Sub:482–:484 | [P-main] | D7; consumer inventory |
| L16 | The expanding branch is an input | Sub:407 | [stmt] | Notation |
| L17 | Discrete Einstein equation on the state-dependent graph G(x): target form, with the curvature step open | SM:144 | [stmt] | LE-N; Q-L6 hybrid check |
| L18 | ρ_s = ρ_crit at every H | GR:422–:432 | [EA] | Planted D-IMP chain (b) |
| L19 | A1-DS comoving and fixed-spacing diagnostics: "Such sites cannot simultaneously keep fixed comoving labels and constant physical separations in an expanding universe … H-frame's comoving/free-fall reading and a time-independent Planck lattice cannot silently be identified for all future times." The comoving patch membership W(t) changes with t | `verification/audits/foundations/a1-ds-20261117/A1-DS.md`:118–:124 | Research record, independently reviewed (its status line) | Prior statement of the LE-C/LE-F tension, not repeated; Q-L5 |
| L20 | H-BD derive record: Δt = ε_lat/c and N_acc at σ = 1 | `verification/programmes/gravity/h-bd-derive-1245-20261130/REPORT.md`:71–:72 | [P-rec], preserved | Consumer inventory |
| L21 | (xvi) composition: the evolution is the iterate φ^t of one map | Main:738 | Main ledger | Fixed rule at every epoch; P-NUM; Q-L6 |
| L22 | A2 determinism: φ is a bijection | Sub:94; Sub:104; Sub:123; GR:673 | Substratum axiom | P-POS, P-NUM |
| L23 | The static T = constant slice has proper volume π²R³, against the flat-ball volume (4/3)πR³ | `verification/audits/foundations/a1-ds-20261117/A1-DS.md`:126–:128 | Research record, independently reviewed | Q-L5 |

## 3. Open inputs

| Input | Owner or status | Bearing |
|---|---|---|
| Which lattice-internal ratio changes with epoch | Q-L6, this unit | k; the LE-C spacing law; D4; D7; P-TV; the reading of K-CAL |
| Epoch dependence of the ε calibration | Not owned. GRAV-PHYS recorded it as downstream and not pursued; OQ-2 | Q-L3 |
| Condition U, or regularity | Named in GRAV-PHYS R2.1(ii); not derived | Q-L4 |
| The physical-volume rule under LE-N | Not specified anywhere at D | LE-N |
| The gravitational response (𝓘1) | G3 open; outside scope (#1169) | SCOPE-BLOCKED legs of P-PF and the free-fall test |
| Real additive invariant (exact rule) | ENERGY-INV, planning | Interface only |
| Q-P3 (rounded rule) | Planning-only lane | Interface only |
| SUB-CAP | SUBSTATE-1 (#1014) | Interface only (D8, geometric ratio) |

## 4. Off-`main` references (§A.42 item 8)

| Reference | Content used | Classification |
|---|---|---|
| GRAV-PHYS at `17cef481` (PLAN, CHECKPOINT-S4 R2.1, VERDICT-S5; PR #1685) | The fork and its known answers (w = k/3; λ′g under U; the horizon patch); condition U; the label and D-IMP structure; C-ZERO and C-EP | Provenance. Each result is restated in PLAN §2 and re-derived as a control in PLAN §5. The label structure and D-IMP, including the 𝓘 categories, are restated as definitions. If a LAT-EXP verdict later cites a GRAV-PHYS result as support rather than re-deriving it, that content must land on `main` no later than the verdict (§A.42 item 2) |
| G3 at `31c181ff` | Origin of the 𝓘 labels | Provenance only. Each category is defined in PLAN §5 without reference to G3 |
| LAT-EXP rev0 at `5cbe2118` (PR #1687) and its plan review | The revision requests R1–R6 and nits 1–10 | Provenance of this revision |
| SUBSTATE-1 approved plan at `3c1cc1be` | Its boundary-capacity question and its three-quantity distinction | Provenance of coordination; no claim rests on it |
| ENERGY-INV | Its question, from #873 c.7287260174 | Interface only; no branch at D |
| Owner comments in §1 | Authority and decisions | Provenance of authority, quoted with author and time |

No plan statement rests on content held only off `main`. To be rerun at CK-F.

## 5. Literature (not adopted; to be read first-hand at CK-C)

| Key | Record | Planned use |
|---|---|---|
| Uzan11 | J.-P. Uzan, Living Rev. Relativ. 14, 2 (2011), arXiv:1009.5514 | Bounds on varying G and on dimensionless couplings, at the measured level (P-TV, D4) |
| HM18 | F. Hofmann, J. Müller, Class. Quantum Grav. 35, 035015 (2018) | Lunar-laser-ranging Ġ/G (P-TV, D4) |
| Mat05 | D. Mattingly, Living Rev. Relativ. 8, 5 (2005), gr-qc/0502097 | Lorentz-violation tests (P-LLI, D2, D3, D7) |
| KR11 | V. A. Kostelecký, N. Russell, Rev. Mod. Phys. 83, 11 (2011), arXiv:0801.0287 (annually updated) | Lorentz-violation coefficient tables (P-LLI, D2, D3, D7) |
| Sat25 | P. Satunin, arXiv:2502.09548 | Already cited at SM:134 (D2) |
| JM01 | T. Jacobson, D. Mattingly, Phys. Rev. D 64, 024028 (2001), gr-qc/0007031 | Background only: gravity with a dynamical preferred frame. No classification rests on it |
| DOV02 | M. J. Duff, L. B. Okun, G. Veneziano, JHEP 03 (2002) 023, physics/0110060 | Background for P-OPS |

- No bound value is used before CK-C.
- Each entry's reading level is recorded at CK-C. A candidate not confirmed in source is dropped, and its D-row stays NOT-DETERMINED.
- D5's comparison source is chosen at CK-C at the pipeline's measured level, and any exclusion it supports is at most label 4.

## 6. Implications (inputs, not conclusions)

- **N1. Prior statement on `main`.** A1-DS (L19) already records that comoving labels and constant physical spacing cannot both hold. It also records that H-frame's comoving reading and a time-independent Planck lattice cannot silently be identified. LAT-EXP starts from these statements and does not repeat them.
- **N2. Units.** By (xvi) the rule is the same at every epoch, so ℓ_b and E_b are fixed in lattice units for matter at rest in the lattice frame. A statement that ε_lat, or an energy unit, scales with a against no named standard is an epoch-dependent common rescaling, and carries no content (C-UNIT-T). Physical differences between alternatives are differences in lattice-internal ratios (Q-L6).
- **N3. The calibration.** ħG = c³ε²/(4σ) with σ ≤ ln q is exact algebra (K-CAL). What it implies for an alternative depends on which lattice-internal ratio Q-L6 finds changing. Whether the calibration applies at each epoch is open (GR:56).
- **N4. Frames.**
  - The lattice frame (SM:130), the partition's rest frame (Main:682) and H-frame's comoving foliation (GR:470) coincide under LE-C.
  - Under LE-F the lattice frame is the static frame about one worldline.
  - The difference is observable only through lattice operators acting on matter that moves relative to the lattice (SM:130, SM:134). Matter-frame dipoles do not test it.
- **N5. Amplitude.** The λN amplitude is free (C-ZERO), so the form of a per-site term (D1) cannot be tested against data.

## 7. Not determined

- Which branch head the delta review and execution will use.
- Whether ENERGY-INV or SUBSTATE-1 results will exist before LAT-EXP's S4.
- Whether the literature in §5 states the bounds at the levels assumed in PLAN §6.
- Whether GRAV-PHYS lands on `main` before LAT-EXP's verdict.
