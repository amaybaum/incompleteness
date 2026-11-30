# A5-PHYS (#1049): evidence review, revision r0

**Standing: WIP / UNVERIFIED. Planning record.** Source reading only, by read-only `git` at the base.
No computation, Lean build, manuscript edit, premise change or GitHub write was made. This file
reviews the record and states no new result. A5 remains a posit.

- **Base.** `main` = `c5f36e50aa1b70c0c7d558407e8154d5a496c03c`. `Main:n`, `SM:n`, `Sub:n` are lines
  of `papers/Main.md`, `papers/SM.md`, `papers/Substratum.md` at the base.
- **Branch and directory.** `research/a5-phys-1049-20261130`;
  `verification/programmes/substratum/a5-linear-affine-20261104/a5-phys-1049-20261130/`.
- **Labels.** As in PLAN.md: [K], [P], [P-main], [P-off], [P-here], [O].

## 0. Authorization (§A.42 item 7)

Owner `amaybaum`, 2026-11-30T14:04:20Z, recorded at #914 comment 7280802292 and #1049 comment
7280804235, as relayed to the writer, verbatim:

> "Start lightweight planning now, building on LINAFF-SEL-1 and the posit ledger. The central
> question is why fundamental physical dynamics should be linear, rather than whether linearity is
> mathematically convenient. Assess superposition of disturbances, reversibility and composition as
> candidate physical motivations, not established justifications. The investigation must allow three
> scientific outcomes: Linearity receives independent physical justification. A weaker or
> alternative assumption proves preferable. No sufficient physical justification is identified. Do
> not privilege the preservation of A5 over scientific correctness."

Scope as relayed: planning only; execution needs an independent acceptance and a separate owner
approval. The two comments were not re-read from GitHub while this file was written (§7 item 2).

## 1. A5 as stated

| # | Statement | Layer | Verbatim source |
|---|---|---|---|
| A-1 | Kernel definition: additivity of `F` over the alphabet | [K] | `OIBridge/SubstratumInterfaceAudit.lean`: "**(A5) LINEARITY**: the rule is additive over the alphabet." `def A5 : Prop := ∀ c c' : 𝒮.ι → 𝒮.V, 𝒮.R.F (c + c') = 𝒮.R.F c + 𝒮.R.F c'` |
| A-2 | Ledger item (vii) | [P] | Main:738: "(vii) linearity of the substratum update (A5), a further restriction beyond the affine condition. The affine step uses base-point-independent first differences, which telescope to a constant plus an additive map" |
| A-3 | Substratum statement | [P] | Sub:100: "(A5) **Linearity.** The selected wave-equation model assumes a linear update. First differences independent of the base point give exactly the affine rules [SM §4.1]. Linearity imposes the additional zero-constant condition. The operational warrant for base-point independence remains open (§4)." |
| A-4 | A5 is a stipulation; affine covariance is distinct from base-point independence | [P] | Sub:274: "A5 remains a stipulation for the selected linear branch."; SM:96: "Affine relabelling covariance alone allows nonlinear rules." |
| A-5 | A5 is not implied by center independence; S1 | [P] | SM:240: "Linearity (A5) is a further restriction imposed on the selected lattice model, not a consequence of center independence: on a ring of four sites over $\mathbb{Z}/5\mathbb{Z}$ the rule $x_i(t+1)=x_{i-1}(t)+x_{i+1}(t)+1-x_i(t-1)$ is reversible, commutes with translations, and is center-free and affine; it has no fixed point" |
| A-6 | The second-order form, in which A5 is stated | [P]; [K] | Main:738 (xiii): "$x(t+1) = F(x(t)) - x(t-1)$ ... (kernel: `ruleDynamics` in `OIBridge/SecondOrderDrive.lean`)"; `a2_every_substratum`: bijectivity "is automatic for the second-order form" |
| A-7 | Lift-level reading already in the corpus | [P] | SM:224: "At either the substratum-symbolic level or an observer-level linear lift, a second-order reversible nearest-neighbor rule ... that is center-free, cubic-isotropic, and linear has the form $x_i(t+1)=\alpha\sum_{j\sim i}x_j(t)-x_i(t-1)$"; SM:232: "the map $\varphi\to L_{\rm obs}\to\Delta_g$ is not proved anywhere in this framework." |

## 2. Prior #1049 and posit-ledger results used (cited, not redone)

| Record | Path on `main` | What it settles, at its stated layer |
|---|---|---|
| A5-LA | `verification/programmes/substratum/a5-linear-affine-20261104/A5-LINEAR-AFFINE.md` | inventory D1–D16; controls C1–C8; N1–N11 fail as independent selectors of b = 0 (N1 restates A5; N2 gives affine; N3, N5 hold for every rule; N8 and N9/E1 relocate) [P-main] |
| REASSESS r5 | `…/reassess-1049-20261125/REPORT-r5.md` | interface results E8 (relational readouts identical), E9 (absolute interface distinguishes) [P-main] |
| QBETA r2 | `…/qbeta-trace-20261126/REPORT-r2.md` | classes of b = 0 consumers [P-main] |
| Q4 | `…/A5-Q4-STAGE2D.md` | the Stage 2(d) stabilizer question for affine rules [P-main] |
| LINAFF-SEL-1 | `…/linaff-sel-20261130/{PLAN,EVIDENCE,REPORT,PRESERVATION}.md` | first match D4, outcome (d): stationarity of the lift is representation-dependent; RC fails (relocation to fixed-point existence); AW-LINAFF-1; S1 not excluded on ℤ/5 [P-main, preserved under §A.46 item 8] |
| H-D | `verification/programmes/hydrodynamics/round-h-d-a5-status-adjudication/result.md` | no derivation of A5 from bare OI on the record searched; kernel consumers `A5S-1b` |
| POSIT-MIN | `verification/audits/foundations/posit-min-20261120/AUDIT.md` | (vii) typed `CONV` + `RES`, not forced by observation; tensions T1, T4, T5; owner decision points D1 (scope of A5: keep, lift, drop) and D2 (interface reading of O4) [P-main] |
| UNIV-1 | `verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md` | Theorem L: linear members with prime-power q are not Turing-universal [W in that record] |
| NR-1 | `verification/audits/foundations/nr1-near-return-20261116/NR-1.md` | Theorem 3.3: the selected linear update on ℤ^d under Haar gives a P-divisible rooted family [P-main] |
| BSM-1 | `verification/programmes/oi-qm/reconstruction/born-sel-measure-1059-20261130/` | Q-N1: Haar is the unique stationary law under non-degenerate additive noise (argued through characters of the additive group); P4's noise class "fixed by A5 only under H-IND" [P-main] |

## 3. Dependency inventory: which property each consumer uses

Codes (PLAN §3 Q-INV): `LIN_V`, `AFF_V`, `LIFT`, `REV`, `NONE`, `CONS` (a consequence of A5 or a
tension, not a use), `TBD` (not classified in the record; to be classified in execution).

| # | Consumer | Site | Property (as recorded) | Source of the classification |
|---|---|---|---|---|
| I-1 | Characterization theorem and finite-horizon representation | Main §3.4 | `NONE` | [P] Main:738 status; A5-LA C4, D9; [K] `obsTheory_rule_independent` |
| I-2 | Permutation-unitarity lemma | Main:272 | `REV` ("Any bijection") | [P] |
| I-3 | Readback / hidden-memory results (C1–C4) | Main §2.3, §3.4 | `NONE` (finite visible laws) | [P]; A5-LA D9 |
| I-4 | Continuous path of `*`-automorphisms | Main §3.2, §3.4 | `NONE` | [K] `driveQ_isContinuousPath`; A5-LA C5 |
| I-5 | Lemma 2 (channel normal form), separability threshold, Corollaries 1–2 | Main:294–326 (Lemma 2 at Main:308) | `LIN_V` of the displayed 𝔽₂ realization; Lemma 1's support argument extends in weakened form to nearest-neighbour bijections | [P]; POSIT-MIN (vii)(b) |
| I-6 | Coupling graph state-independent | Main:370 | `LIN_V`; the adopted Bell branch lies outside (vii) (Main:426) | [P]; POSIT-MIN T1 |
| I-7 | Quadratic invariant and cycle splitting of item (v) | Main:738 (v); SM:294 | `LIN_V`; affine analogue Q′ conserved, cycle-count bound transfers | [P]; A5-LA D5, D6 |
| I-8 | Wave-form Lemma | SM:224 | `LIN_V` or `LIFT` (stated at either level) | [P] |
| I-9 | Stage 2(b), wave equation uniqueness | Sub:159 | `LIN_V`; under `AFF_V` form plus a constant | [P]; A5-LA D1 |
| I-10 | Stage 2(d), SM:344, Theorem 23 gauge output | Sub:163 | `LIN_V` via stabilizer of the linear part; under `AFF_V` the singlet U(1) is a candidate loss (open Q4) | [P]; A5-LA D3, D16 |
| I-11 | SM §6 map (link differences) | SM:811 | `AFF_V` suffices for uniform offsets | A5-LA D4 |
| I-12 | Period qL (Theorem A.1) | SM:92 | `LIN_V`; affine not examined | A5-LA D7 |
| I-13 | GR §3–§6 | GR:679 | `NONE` stated, at sketch level | A5-LA D10 |
| I-14 | BFSS comparison | Structure §6.5 | A5 used as a comparison criterion | A5-LA D11 |
| I-15 | Layer-2 candidate classes | SM:1416; Juno:372 | `LIN_V`, or the rounded realization (not A5) | [P]; A5-LA D15 |
| I-16 | `StochasticInterface` gap | kernel | `LIN_V` as hypothesis; conclusion extends to uniform-offset `AFF_V` | [K] `phi_fixes_zero`; A5-LA D12, B3.1 |
| I-17 | `HydroSourceAudit` advection gate; H-A, H-B | kernel; hydrodynamics rounds | `LIN_V` as hypothesis; affine closure degree ≤ 1 | [K] `coarseCloses_nsmul`; A5-LA D13 |
| I-18 | A6 interface | `BackgroundIndependence`, `A6Instantiation` | additivity built into the link type `V →+ V` | [K]; A5-LA D14, N9 |
| I-19 | Stationarity of the lift | LINAFF-SEL-1 S0 | object is `AFF_V` at O-lift | [P-main] |
| I-20 | Haar uniqueness under additive noise | BSM-1 Q-N1, P4 | `LIN_V` as argued; whether `AFF_V` suffices: `TBD`; non-additive classes undetermined (K-RS) | [P-main] |
| I-21 | Diffusivity of the native LCA | P8, `research/p8-914-20261130` | `LIN_V` (linear CA, Pivato–Yassawi) | [P-off]; §9 |
| I-22 | Record components under target-independent initial laws | RECFORM-1, `research/recform-914-20261130` | `LIN_V` in at least one proof ("a linear image of finitely many time-0 bits") | [P-off]; §9 |
| I-23 | H-PH under the native rule | RECFORM-2, `research/recform2-914-20261130` | `TBD` | [P-off]; §9 |
| I-24 | Non-universality | UNIV-1 Theorem L | `CONS` | §2 |
| I-25 | P-divisibility under Haar | NR-1 Theorem 3.3 | `CONS`; POSIT-MIN T5 | §2 |
| I-26 | No-go for conditional dynamics and confined records | MR★ S-C1, S-L4, AW-MR8, AW-MR9; OA-1 D5 | `CONS` for `AFF_V` under the inclusion reading; needs site-additive coarse variables (POSIT-MIN K5); POSIT-MIN T4 | [P-main] |

Paths: MR★ `verification/programmes/oi-qm/reconstruction/measurement-record-formation/amendments/MR-star.md`;
OA-1 `verification/programmes/oi-qm/reconstruction/oa-1-20261112/OA-1-REPORT-r5.md`.

**Reading of the inventory (no new result).** Inside Main no theorem takes (vii) as a premise
(POSIT-MIN (vii)(b)); its uses are I-5 (one realization), I-6 and I-7. The heavy `LIN_V` consumers are
in the companion reconstruction (I-8 to I-10, I-12) and the kernel interfaces (I-16 to I-18). The
records do not yet classify I-20 and I-23, and I-21 and I-22 are off `main`.

## 4. Observation anchors (for PLAN §5 (P-b) and Q-OBS)

| # | Anchor | Bears on | Hypotheses and layer |
|---|---|---|---|
| T1 | observed Bell violation with the adopted Bell branch outside (vii) | `LIN_V` with (x) | POSIT-MIN §3 T1 hypotheses; Main:426 [P] |
| T4 | records and conditional dynamics at the configuration level | `AFF_V` | inclusion reading (owner decision POSIT-MIN D2 open); site-additive coarse variables [P-main] |
| T5 | observed accessible memory (C1/C4 anchors) | `LIN_V` under Haar on ℤ^d | NR-1's (U), (Λ), (Q), (Haar), (R), (LC); Main's escape through a structured hidden prior (Main:58) [P-main] |
| E4 | spatial isotropy | all classes (a uniform offset is cubic-invariant, A5-LA N11) | [P] Main:738 (vi) |
| QNL | precision bounds on nonlinear quantum state evolution | O-law | [O] §5; O-law is linear for every bijection (Main:272) |

## 5. Literature (bibliographic records only, cited from memory and verified before use; no full text read at plan time)

| Topic | Source | Statement to be checked in execution |
|---|---|---|
| CA as shift-commuting continuous maps; endomorphisms of the shift | Hedlund, Math. Systems Theory 3 (1969) 320–375 | locality and translation invariance give the CA form; invertible CA have CA inverses (PM4) |
| Reversible nonlinear CA | Toffoli, Margolus, Physica D 45 (1990) 229–253; Margolus, Physica D 10 (1984) 81–95; Fredkin, Toffoli, Int. J. Theor. Phys. 21 (1982) 219–253 | second-order construction reversible for every local function; reversible, conservative, nonlinear models exist (PM2, PM4) |
| Group shifts and algebraic CA | Kitchens, Ergodic Theory Dynam. Systems 7 (1987) 249–261; Schmidt, *Dynamical Systems of Algebraic Origin* (1995) | structure of shift-invariant subgroups and of CA that are group endomorphisms (PM1(1b)) |
| Linear CA | Martin, Odlyzko, Wolfram, Commun. Math. Phys. 93 (1984) 219–258; Itô, Ôsato, Nasu, J. Comput. Syst. Sci. 27 (1983) 125–140 | algebraic structure of additive CA (W0, W2) |
| Additive conserved quantities | Hattori, Takesue, Physica D 49 (1991) 295–322 | additive conserved quantities of CA, nonlinear rules included (PM7) |
| Reversible QCA | Schumacher, Werner, arXiv:quant-ph/0405174 | quantizations of reversible classical CA (PM5(5a)) |
| Clifford QCA | Schlingemann, Vogts, Werner, arXiv:0804.4447 | Clifford QCA are induced by symplectic CA (PM5(5b)) |
| Unitarity and causality | Arrighi, Nesme, Werner, J. Comput. Syst. Sci. 77 (2011) 372–378 | unitary causal QCA are localizable (PM5) |
| Nonlinear QM and signalling | Weinberg, Ann. Phys. 194 (1989) 336; Gisin, Phys. Lett. A 143 (1990) 1; Polchinski, Phys. Rev. Lett. 66 (1991) 397; Simon, Bužek, Gisin, Phys. Rev. Lett. 87 (2001) 170405 | no-signalling with mixtures forces linear evolution of states (PM3(3c)) |
| Linearity of reduced maps | Jordan, Phys. Rev. A 73 (2006) 022101 | maps of a system's states are linear when its dynamics does not depend on what lies outside it (PM3(3b)) |
| Tests of nonlinear QM | Bollinger et al., Phys. Rev. Lett. 63 (1989) 1031; Shull et al., Phys. Rev. Lett. 44 (1980) 765 | bounds on state-level nonlinearity (PM8) |

The first-order versus second-order distinction matters for PM2 and PM4 and is checked against each
source. Sources already cited in the corpus: Hedlund (O-A4, OA-3, R1-INF), Margolus (Computation,
DELIVER-1, OBS-EMERGE), Toffoli–Margolus, Schumacher–Werner, Weinberg, Gisin, Polchinski, Jordan and
the Clifford record (LINAFF EVIDENCE §6), Kitchens (CENV-SCREEN).

## 6. §A.19 internal novelty search

- **Scope.** `papers/*.md`, `book/*.md`, `verification/**/*.md` at the base; `git grep -l -i -F`,
  run 2026-11-30T14:13Z, file counts.
- **Counts.** "superposition of disturbances" 0; "superposition principle" 0; "why linear" 0;
  "small-amplitude" 0; "nonlinear quantum" 0; "Hedlund" 9; "Margolus" 12; "Schumacher" 2; "Kitchens"
  2; "Hattori" 1; "group endomorphism" 5; "permutive" 10; "Gisin" 1; "Polchinski" 4; "Fredkin" 46;
  "billiard" 7; "physical motivation" 21; "physically motivated" 10; "linear response" 8.
- **Findings at plan time.** The A5-specific candidates on record are A5-LA N1–N11 and LINAFF M1–M5.
  The "Hedlund" and "permutive" hits concern return paths and first-order bijective CA (O-A4, OA-3,
  L3b), not linearity. The "group endomorphism" hits concern continuous substates and coupling
  drafts. No record found asks whether a background-independent superposition of disturbances, a
  locality-with-reversibility premise or a Clifford requirement forces additivity of the substratum
  update. Hits were read only where named.
- **Limits.** A text search; absence under the patterns searched does not establish absence under
  other wording. Execution reruns it with the PM-specific patterns before any novelty claim.

## 7. Conflicts and gaps in the planning record

1. **The label "H-NR".** The planning instruction refers to an "H-NR affine weakening". The string
   `H-NR` does not occur in `papers/`, `book/` or `verification/` at the base, nor on the LINAFF
   branch. The plan reads it as the affine weakening `AFF_V` (W1) examined by A5-LA and
   LINAFF-SEL-1. Confirmation is an open question (§10 Q-O1).
2. **Owner comments not re-read.** #914 comment 7280802292 and #1049 comment 7280804235 are quoted as
   relayed. They are read back and checked against the quotation before the plan review.
3. **#1049 body framing** ("Amplitude-scale gauge invariance restricts OI's microscopic update to
   affine dynamics") differs from SM:96, Sub:272 and Main:738 (vii), as LINAFF EVIDENCE §7 item 1
   recorded. Not altered here.
4. **Ledger line numbers.** Records pinned earlier cite the posit ledger as Main:726 or Main:732;
   at this base it is Main:738.

## 8. Overlap boundaries

- **A5-LA and LINAFF-SEL-1.** Their candidates and verdicts are cited (PLAN §1, K8). A5-PHYS does not
  re-run N1–N11 or the lift stationarity question; it adds the physical-first readings, the ladder,
  K6 and the Layer-0 tests of W1–W4.
- **POSIT-MIN D1 and D2 (#1169).** A5-PHYS may inform D1 (keep, restrict to the lift, drop) and uses
  T4 under D2's open reading. It takes neither decision.
- **#1059 (BSM-1, BSM-2).** Which invariant law is selected is out of scope; I-20 is classified only
  by the property it uses.
- **#914 (P8, RECFORM-1, RECFORM-2).** Only the property each uses is recorded (I-21 to I-23).
- **Q-α (warrant for the affine step).** Examined only as PM1(1a)'s physical reading; no owner
  decision is taken.

## 9. §A.42 item 8 trace of off-`main` references

| Reference | Attached to | Classification |
|---|---|---|
| `research/p8-914-20261130` at `91165c7bbc90c325ad84bda8b15dec668f5c9b05` (P8 PLAN, REPORT) | inventory row I-21 | support off `main` for I-21's classification. Gap: I-21 enters no verdict of the rule unless the P8 record is on `main` before this unit's result lands; otherwise the row is reported as provenance only |
| `research/recform-914-20261130` at `9ee5726e9b95e5ba29d104c961fdc88d27c4a7ba` (RECFORM-1 REPORT) | row I-22 | as for I-21 |
| `research/recform2-914-20261130` at `6796a9c360996a577eae4396797f90a84dc192f2` (RECFORM-2 REPORT) | row I-23 (`TBD`) | as for I-21 |
| #914 comment 7280802292; #1049 comment 7280804235 | authorization (§0) | provenance: authorization, quoted with author and time |
| Issues #1049, #1169, #914, #1059 | accountable Issue and overlap (§8) | provenance: planning record; no claim uses their content |
| comment ids cited inside records on `main` (A5-LA, POSIT-MIN, LINAFF-SEL-1) | §2 | provenance as classified in those records; no claim here uses them |
| §5 literature | PM readings | external [O]; bibliographic only |

All other sources are on `main` at the base. Support off `main` for any planned verdict: none, once
rows I-21 to I-23 are treated as stated.

## 10. Questions open at plan time

- **Q-O1.** Is "H-NR" the affine weakening W1, or another named hypothesis?
- **Q-O2.** Is the affine step (base-point independence, Q-α) in scope as a physical premise (PM1(1a)),
  given that POSIT-MIN D2 and Q-α are routed to #1169?
- **Q-O3.** POSIT-MIN D1 is an open owner decision. Should W3 (lift-level linearity) be tested here,
  or left to the D1 trace in the Substratum paper's programme?
- **Q-O4.** Is full-text reading of the §5 sources authorized? Without it, PM4 and PM5 nodes may stop
  `UNDETERMINED`.
- **Q-O5.** Are exact finite checks authorized for K6 beyond hand size, or for W2's period comparison?
  The plan assumes not.
- **Q-O6.** May rows I-21 to I-23 be used if P8 or RECFORM land before this unit's result?
- **Q-O7.** Do owner rulings Q1 (absolute interface as baseline) and Q2 (amplitude shifts as
  relabellings) apply unchanged? The plan assumes they do; K6 uses non-affine relabellings, which Q2
  does not address.
- **Q-O8.** Writer, reviewers and resource limits for execution, and the work package that covers it.
