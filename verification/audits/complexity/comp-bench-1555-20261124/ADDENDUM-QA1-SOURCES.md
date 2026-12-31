# Sources for ADDENDUM-QA1.md

All paths are read at `main` `9deb69568d8231210c7f39cb65be943dea566371` unless stated otherwise.
`RC/` is `verification/programmes/oi-qm/reconstruction/`; `FA/` is `verification/audits/foundations/`;
Lean paths are under `verification/lean-mathlib/`. The Round 1 sources in `SOURCES.md` apply
unchanged; this file lists the additions and the exact passages used.

## 1. Authority

| Source | Location |
|---|---|
| Owner instruction for the Q-A1 addendum | Owner `amaybaum`, 2026-11-24, relayed by the coordinating session; quoted verbatim in `ADDENDUM-QA1.md`; no GitHub comment id given in the relay |
| Round 1 work package | #1555 comment 7128230578 |
| Round 1 report | `FEASIBILITY-R1.md`, sha256 `3f597efa2a701e66c6d391aef101654c8f13d7edb7d389a282369c0de4e62f1a` (unchanged) |

## 2. A1 research records

| Record | Path and lines | Standing |
|---|---|---|
| A1-NECESSITY assessment | `FA/a1-necessity-20261117/ASSESSMENT.md` 1–102 (§2 five-family table; §3 disposition) | independent non-author review ACCEPT WITH SCOPE LIMITS at `9f55451b` (`REVIEW-r1.md`) |
| A1-09 dependency census | `FA/a1-09-dependency-census/CENSUS.md`: §1 (14–22, classes A/F/W/U/X); §3 D30 (95), D33 (98); §3.1 (112–123); §6 (176–186); §11 (340–377, including 361–365 on Main:592 and GR:266–268); §17 Main row for :414 (534); §19 (605–624, StructuralClosure, RouteB); §21.3 (744–757, LiftAudit, PhaseSource, DerivedQ3) | PARTIAL SOURCE AUDIT; overall INCOMPLETE / UNCLASSIFIED; first pass ACCEPT WITH CHANGES; later reviews PR #1402 |
| #1055 A1-NECESSITY | Issue body (planning status) | planning only |

## 3. Lean declarations (in addition to Round 1's list)

| Declaration | Path:line | Use |
|---|---|---|
| `A1` (`def A1 : Prop := Finite 𝒮.Conf`), `a1_of_finite`, `obs_a1` | `OIBridge/SubstratumInterfaceAudit.lean:84`, `:109`, `:786` | definition of A1; one-direction sufficiency |
| binders `variable {S : Type} [Fintype S]` | `OIBridge/LiftAudit.lean:44`, `:107` | local finite carrier of X1 |
| `substratumGen_not_control`, `substratumGen_not_qm` | `OIBridge/StructuralClosure.lean:325–345` | X2 on `Fin 2` |
| `q3_countermodel [Infinite ι]` | `OIBridge/InstrumentAvailability.lean:320–345` | infinite-support coherent operations not entailed |
| `phase_localityPreserving`, `transported_im_zero`, `phaseQ_ne_heisQ` | `OIBridge/QuasilocalCharacterization.lean:769`, `:773–781`, `:792` | no phase from reversible finite-range dynamics on any site set |
| `driveQ_isContinuousPath` | `OIBridge/SecondOrderDrive.lean:225` | (cited via `Main:274`; continuous path, no group law) |

## 4. Research records (passages used)

| Record | Path:lines | Content |
|---|---|---|
| Q-A | `RC/quarter-phase-native-20261107/DESIGN.md` 28–48, 88–96, 305–318 (scope of "bipartite"; H-FIN winding exception), 340–350 (Lemma G2 hypotheses: hidden sector of any size), 640–651 (C-ROT with and without H-FIN), 776–788 (ledger: N1-BIP, N2, H-FIN, H-INF-μ) | X7, R-WIND, R-ROT |
| MECH-1 | `RC/mechanism-1-20261107/DESIGN.md` 38 (H-INF-μ), 148–158 (finite cone, permTheory transfer), 347 (C-ROT finiteness named), 465–495 (Theorem W hypotheses, including NNB), 599–606, 640–655, 751–770, 912 (N2 with H-INF-μ) | X6, R-WIND |
| AP1 | `RC/apparatus-1-20261107/DESIGN.md` 72–79 (level 3 summary), 955–996 (§5.3, finite carrier and Perron–Frobenius; MP-2; Hardy) | R-ROT |
| PREP-REGRESS-1 | `RC/prep-regress-1-20261119/RESULT.md` 1–12 (review standing), 48–72, 280–300 (1.5(d) infinite volume; 1.6), 375–395 (2.6 local form; H-ν), 470–502 (consequences; "needs A1 to fail") | P1, P1(d) |
| Repeatable-measurement decision | `RC/repeatable-measurement-feasibility-20261118/DECISION.md` 1–59 | P2 |

## 5. Manuscripts (passages used)

| Cite | Lines | Content |
|---|---|---|
| Main | 274 | continuous interpolation not derived; quasilocal drive path |
| Main | 368 | cone lemma, finite `V` and arbitrary-cardinality form |
| Main | 420 | Bell–lattice corollary (1) finite site set, (2) any cardinality |
| Main | 572, 610, 612 | classical-dimension obstruction; finite-test density; summary item (3) |
| Main | 592 | coherent-completion paragraph; control not supplied |
| Main | 736 | posit ledger, items (ii) and (iv) |
| GR | 267, 269 | layer-flow executability not derived |
| GR | 279, 286, 288 | infinite-region completion; restriction to substratum-induced dynamics |

## 6. Issues and comments

| Source | Use |
|---|---|
| #1211 comment 6742071797 (2026-11-09) | BRIDGE-UNIT1 r5, ACCEPT WITH NITS; finding FI-1 and the phase-and-mixing finding (record text off `main`; provenance and corroboration) |
| #866 body | native preparation/request source obligation; physical controller gate NOT PASSED |
| #1477 | not read (A1 retirement plan); named only to state independence |

## 7. Off-`main` records [RR]

| Record | Head | Passage |
|---|---|---|
| BQP-P4 | read at `ab67a0fcc510d7221fa97b7f22fe306b886e16c3` | `verification/audits/complexity/bqp-p4-20261121/NOTE.md` §1.1 table (H2 prior: counting measure on finite representatives; product-uniform on ℤ^d an added hypothesis) |
| BQP-P5 | `ab67a0fcc510d7221fa97b7f22fe306b886e16c3` | `verification/audits/complexity/bqp-p5-20261122/NOTE.md` §0 items 3, 6 |
| QOPS scoping | `f9e564ea6e7878ce8646f5d2c85fa73d45073f90` | `RC/qops-scoping-20261121/NOTE.md` AW-QOPS-1 |
