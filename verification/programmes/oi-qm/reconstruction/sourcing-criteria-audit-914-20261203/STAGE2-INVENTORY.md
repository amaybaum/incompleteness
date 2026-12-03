# Stage 2 census: Family 1 verdict-token lines

Supporting table for [STAGE2-RESULT.md](STAGE2-RESULT.md). Every line matching the case-sensitive tokens "NOT PASSED", "UNSOURCED" or "SOURCE GAP" at census commit `4ad5cd532d5d3fa7f56b9be10e125e3013725284` is classified by hand, over `papers/`, `book/` and `verification/`, excluding `*.json`, `*.py`, `*.txt` and `verification/audits/foundations/a1exit-*`. That is 409 lines in 256 files. Six of those lines are in this audit's own `PLAN.md` and are out of scope, because they are the audit's plan. The remaining 403 lines in 255 files are the drafting count at `D`. No line is in `papers/` or `book/`.

`…/` abbreviates `verification/programmes/oi-qm/reconstruction/`, and `foundations/` abbreviates `verification/audits/foundations/`. In the Class column, "programme status" means the line restates the programme-level verdict "physical measurement sourcing" or "physical source" NOT PASSED. That verdict is the status of the #866 physical-source obligation, whose criterion content is SC-03 to SC-06 (STAGE2-RESULT.md §2); the line adds none of its own.

Totals: defining 5, applying 74, restating only 290, out of scope 34 (403 lines).

| # | File:line | Token | Class | Criterion or reason |
| --- | --- | --- | --- | --- |
| 1 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:3 | SOURCE GAP | applying | SC-08 |
| 2 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:22 | SOURCE GAP | applying | SC-08 |
| 3 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:23 | SOURCE GAP | applying | SC-08 |
| 4 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:24 | SOURCE GAP | applying | SC-08 |
| 5 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:25 | SOURCE GAP | out of scope | physical direction (arrow of time), not a measurement-interface item |
| 6 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:26 | SOURCE GAP | applying | SC-08 |
| 7 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:36 | SOURCE GAP | applying | SC-08 |
| 8 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:37 | SOURCE GAP | applying | SC-08 |
| 9 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:38 | SOURCE GAP | applying | SC-08 |
| 10 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:39 | SOURCE GAP | applying | SC-08 |
| 11 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:40 | SOURCE GAP | out of scope | physical direction (arrow of time), not a measurement-interface item |
| 12 | `foundations/a1-05-p8-observer-selection/SOURCE-MATRIX.md`:41 | SOURCE GAP | applying | SC-08 |
| 13 | `foundations/a1-06-observer-kernel-20261116/SOURCE-CHECK.md`:3 | SOURCE GAP | applying | SC-08 |
| 14 | `foundations/a1-06-observer-kernel-20261116/SOURCE-CHECK.md`:28 | NOT PASSED | restating only | SC-08 |
| 15 | `foundations/a1-07-p7-energy-state/DECISION.md`:3 | SOURCE GAP | out of scope | energy identification at a horizon cut (A1-07), not a measurement-interface item |
| 16 | `foundations/a1-08-observer-field/FIELD-SOURCE.md`:3 | SOURCE GAP | applying | SC-08 |
| 17 | `foundations/a1-08-observer-field/FIELD-SOURCE.md`:53 | SOURCE GAP | applying | SC-08 |
| 18 | `foundations/a1-09-dependency-census/CENSUS.md`:4 | NOT PASSED | restating only | programme status |
| 19 | `foundations/a1-09-dependency-census/CENSUS.md`:82 | SOURCE GAP | applying | SC-08 |
| 20 | `foundations/a1-09-dependency-census/CENSUS.md`:88 | SOURCE GAP | out of scope | energy identification (A1-07), not a measurement-interface item |
| 21 | `foundations/a1-09-dependency-census/CENSUS.md`:93 | SOURCE GAP | applying | SC-08 |
| 22 | `foundations/a1-09-dependency-census/CENSUS.md`:1717 | NOT PASSED | restating only | programme status |
| 23 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:45 | SOURCE GAP | defining | SC-08 |
| 24 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:50 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 25 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:51 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 26 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:52 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 27 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:53 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 28 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:54 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 29 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:58 | SOURCE GAP | applying | SC-08 |
| 30 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:59 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 31 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:61 | SOURCE GAP | applying | SC-08 |
| 32 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:62 | SOURCE GAP | applying | SC-08 |
| 33 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:63 | SOURCE GAP | out of scope | recurrence premises of the carrier, not a measurement-interface item |
| 34 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:67 | SOURCE GAP | restating only | SC-08 |
| 35 | `foundations/a1-10-recurrence-premises/PREMISE-LADDER.md`:164 | NOT PASSED | restating only | programme status |
| 36 | `foundations/a1-11-local-gauge-forward/FORWARD-ALGEBRA.md`:132 | NOT PASSED | restating only | programme status |
| 37 | `foundations/a1-ds-20261117/A1-DS.md`:5 | NOT PASSED | restating only | programme status |
| 38 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:3 | NOT PASSED | restating only | programme status |
| 39 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:13 | SOURCE GAP | restating only | SC-08 (tag list) |
| 40 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:21 | SOURCE GAP | out of scope | visible finiteness / recurrence classification, not a measurement-interface item |
| 41 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:24 | SOURCE GAP | out of scope | visible finiteness / recurrence classification, not a measurement-interface item |
| 42 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:27 | SOURCE GAP | out of scope | visible finiteness / recurrence classification, not a measurement-interface item |
| 43 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:29 | SOURCE GAP | applying | SC-08 |
| 44 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:30 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 45 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:31 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 46 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:32 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 47 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:33 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 48 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:35 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 49 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:37 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 50 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:38 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 51 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:39 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 52 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:40 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 53 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:41 | SOURCE GAP | out of scope | recurrence, reciprocity, shell, horizon or gauge-algebra classification, not a measurement-interface item |
| 54 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:42 | SOURCE GAP | applying | SC-08 |
| 55 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:43 | SOURCE GAP | applying | SC-08 |
| 56 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:44 | SOURCE GAP | applying | SC-08 |
| 57 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:45 | SOURCE GAP | applying | SC-08 |
| 58 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:46 | SOURCE GAP | applying | SC-08 |
| 59 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:47 | SOURCE GAP | out of scope | gauge dynamics, not a measurement-interface item |
| 60 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:49 | NOT PASSED | restating only | programme status |
| 61 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:97 | NOT PASSED | restating only | programme status |
| 62 | `foundations/a1-finiteness-classes-20261117/CLASSIFICATION.md`:99 | NOT PASSED | restating only | programme status |
| 63 | `foundations/a1-free-p12b-observer/TRACE.md`:30 | NOT PASSED | restating only | programme status |
| 64 | `foundations/a1-free-p6-lean/STATUS.md`:46 | NOT PASSED | restating only | programme status |
| 65 | `foundations/a1-free-p7-coupled/DECISION.md`:3 | SOURCE GAP | out of scope | coupled horizon shell state (gravity), not a measurement-interface item |
| 66 | `foundations/a1-free-p7-coupled/DECISION.md`:13 | SOURCE GAP | out of scope | coupled horizon shell state (gravity), not a measurement-interface item |
| 67 | `foundations/a1-free-p7-coupled/DECISION.md`:22 | SOURCE GAP | out of scope | coupled horizon shell state (gravity); defines a source rule for that state only |
| 68 | `foundations/a1-main-roots-20261118/AUDIT.md`:3 | NOT PASSED | restating only | programme status |
| 69 | `foundations/a1-main-roots-20261118/ROOTS.md`:7 | NOT PASSED | restating only | programme status |
| 70 | `foundations/a1-necessity-20261117/ASSESSMENT.md`:3 | NOT PASSED | restating only | programme status |
| 71 | `foundations/a1-necessity-20261117/ASSESSMENT.md`:22 | SOURCE GAP | applying | SC-08 |
| 72 | `foundations/a1-necessity-20261117/REVIEW-r1.md`:34 | NOT PASSED | restating only | programme status |
| 73 | `foundations/a1-p12-common-carrier-20261119/A1-P12-GLUE-1.md`:229 | NOT PASSED | restating only | programme status |
| 74 | `foundations/a1-p8-history-bridge-20261119/RESULT.md`:167 | NOT PASSED | restating only | programme status |
| 75 | `foundations/a1-recovery-matrix-20261116/RECOVERY-MATRIX.md`:3 | NOT PASSED | restating only | programme status |
| 76 | `foundations/a1-recovery-matrix-20261116/RECOVERY-MATRIX.md`:115 | NOT PASSED | restating only | programme status |
| 77 | `foundations/a1-rigid-visible-recurrence-20261119/A1-RIGID-1.md`:275 | NOT PASSED | restating only | programme status |
| 78 | `foundations/km1-orientation-factor-20261116/KM-1.md`:5 | NOT PASSED | restating only | programme status |
| 79 | `foundations/nr1-near-return-20261116/NR-1.md`:803 | NOT PASSED | restating only | programme status |
| 80 | `foundations/p1-application-20261116/P1-APPLICATION-r1.md`:94 | NOT PASSED | restating only | programme status |
| 81 | `foundations/p6-reciprocity-20261116/P6-RECIPROCITY.md`:3 | NOT PASSED | restating only | programme status |
| 82 | `foundations/p6-reciprocity-20261116/P6-RECIPROCITY.md`:111 | NOT PASSED | restating only | programme status |
| 83 | `foundations/p7-shell-calibration-20261116/P7-SHELL-CALIBRATION.md`:86 | NOT PASSED | restating only | programme status |
| 84 | `foundations/p8-p12-bridge-20261119/RESULT.md`:286 | NOT PASSED | restating only | programme status |
| 85 | `foundations/posit-min-20261120/AUDIT.md`:13 | NOT PASSED | restating only | programme status |
| 86 | `foundations/qa-selection-20261116/INVENTORY-r1.md`:97 | NOT PASSED | restating only | programme status |
| 87 | `foundations/r1-l8-stage0-20261120/AUDIT.md`:129 | SOURCE GAP | applying | SC-08 |
| 88 | `verification/audits/manuscript/batch-a-integration-20261114/README.md`:107 | NOT PASSED | restating only | programme status |
| 89 | `verification/audits/manuscript/sampler-corr-1-20261118/SITE-LEDGER.md`:27 | NOT PASSED | restating only | programme status |
| 90 | `verification/audits/manuscript/sampler-corr-1-20261118/SITE-LEDGER.md`:63 | NOT PASSED | restating only | programme status |
| 91 | `verification/audits/operational/f72-wording-scope-20261118/F72-CORRECTION-PROPOSAL.md`:20 | NOT PASSED | restating only | programme status |
| 92 | `verification/programmes/gravity/drafts/g3-hom-20261119/RESULT.md`:56 | SOURCE GAP | out of scope | gravity energy identification (A1-07), not a measurement-interface item |
| 93 | `verification/programmes/gravity/drafts/g3-hom-20261119/RESULT.md`:72 | SOURCE GAP | out of scope | gravity energy identification (A1-07), not a measurement-interface item |
| 94 | `verification/programmes/gravity/drafts/g3-hom-20261119/RESULT.md`:166 | SOURCE GAP | out of scope | gravity energy identification (A1-07), not a measurement-interface item |
| 95 | `verification/programmes/oi-qm/approximation/delta-sourcing-o5-20261130/EVIDENCE.md`:424 | UNSOURCED | restating only | programme status |
| 96 | `verification/programmes/oi-qm/approximation/unit1/STATUS.md`:3 | NOT PASSED | restating only | programme status |
| 97 | `verification/programmes/oi-qm/bell/bell-phys-1060-20261130/CK3.md`:20 | NOT PASSED | restating only | programme status |
| 98 | `verification/programmes/oi-qm/bell/bell-phys-1060-20261130/CK3.md`:47 | NOT PASSED | restating only | programme status |
| 99 | `verification/programmes/oi-qm/born/physical-law-selection-1059-20261201/RESULT.md`:3 | NOT PASSED | restating only | programme status |
| 100 | `…/access-detection-erasure-914-20261202/01-TIMED-TAP-ACCESS.md`:31 | NOT PASSED | restating only | programme status |
| 101 | `…/access-detection-erasure-914-20261202/02-SHARED-EXCITATION.md`:35 | NOT PASSED | restating only | programme status |
| 102 | `…/access-detection-erasure-914-20261202/03-ERASURE-BOUND.md`:35 | NOT PASSED | restating only | programme status |
| 103 | `…/access-detection-erasure-914-20261202/1-TIMED-TAP-ACCESS-RESULT.md`:7 | UNSOURCED | applying | SC-03 |
| 104 | `…/access-detection-erasure-914-20261202/1-TIMED-TAP-ACCESS-RESULT.md`:53 | NOT PASSED | restating only | programme status |
| 105 | `…/access-detection-erasure-914-20261202/2-SHARED-EXCITATION-RESULT.md`:54 | NOT PASSED | restating only | programme status |
| 106 | `…/access-detection-erasure-914-20261202/3-ERASURE-BOUND-RESULT.md`:68 | NOT PASSED | restating only | programme status |
| 107 | `…/access-detection-erasure-914-20261202/PLAN-REVIEWS.md`:11 | NOT PASSED | restating only | programme status |
| 108 | `…/access-detection-erasure-914-20261202/SYNTHESIS.md`:21 | NOT PASSED | restating only | programme status |
| 109 | `…/accrec-914-20261201/QM-ACCREC-AUDIT.md`:28 | UNSOURCED | restating only | programme status |
| 110 | `…/accrec-914-20261201/QM-ACCREC-AUDIT.md`:56 | UNSOURCED | applying | SC-03 |
| 111 | `…/accrec-914-20261201/QM-ACCREC-REVIEW.md`:22 | UNSOURCED | restating only | programme status |
| 112 | `…/aop-interface-2-914-20261130/EVIDENCE.md`:41 | UNSOURCED | restating only | programme status |
| 113 | `…/aop-interface-2-914-20261130/EVIDENCE.md`:42 | UNSOURCED | restating only | programme status |
| 114 | `…/aop-interface-2-914-20261130/EVIDENCE.md`:44 | NOT PASSED | restating only | programme status |
| 115 | `…/aop-interface-2-914-20261130/EVIDENCE.md`:45 | SOURCE GAP | restating only | programme status |
| 116 | `…/aop-interface-2-914-20261130/EVIDENCE.md`:46 | UNSOURCED | restating only | programme status |
| 117 | `…/autonomous-extension-914-20261202/01-EXTENDED-QUANTUM-RECORDS.md`:27 | NOT PASSED | restating only | programme status |
| 118 | `…/autonomous-extension-914-20261202/02-PREPARATION-LAW.md`:21 | NOT PASSED | restating only | programme status |
| 119 | `…/autonomous-extension-914-20261202/03-DIRECTIONAL-CONTACT.md`:29 | NOT PASSED | restating only | programme status |
| 120 | `…/autonomous-extension-914-20261202/04-OPERATIONAL-CLOSURE.md`:27 | NOT PASSED | restating only | programme status |
| 121 | `…/autonomous-extension-914-20261202/1-EXTENDED-QUANTUM-RECORDS-RESULT.md`:45 | NOT PASSED | restating only | programme status |
| 122 | `…/autonomous-extension-914-20261202/2-PREPARATION-LAW-RESULT.md`:51 | NOT PASSED | restating only | programme status |
| 123 | `…/autonomous-extension-914-20261202/3-DIRECTIONAL-CONTACT-RESULT.md`:56 | NOT PASSED | restating only | programme status |
| 124 | `…/autonomous-extension-914-20261202/4-OPERATIONAL-CLOSURE-RESULT.md`:36 | NOT PASSED | restating only | programme status |
| 125 | `…/autonomous-extension-914-20261202/DECISION.md`:35 | NOT PASSED | restating only | programme status |
| 126 | `…/autonomous-extension-914-20261202/SYNTHESIS.md`:24 | NOT PASSED | restating only | programme status |
| 127 | `…/bridge2-1211-20261130/EVIDENCE.md`:59 | UNSOURCED | restating only | programme status |
| 128 | `…/bridge2-1211-20261130/PLAN.md`:141 | UNSOURCED | restating only | programme status |
| 129 | `…/bridge2-1211-20261130/REVIEWS.md`:105 | UNSOURCED | restating only | programme status |
| 130 | `…/controller-preparation-1-20261108/SELECTION.md`:3 | NOT PASSED | applying | SC-03 |
| 131 | `…/controller-preparation-1-20261108/SELECTION.md`:136 | NOT PASSED | applying | SC-03 |
| 132 | `…/deliver-1-20261119/RESULT.md`:99 | UNSOURCED | restating only | programme status |
| 133 | `…/deliver-1-20261119/RESULT.md`:472 | NOT PASSED | restating only | programme status |
| 134 | `…/diffusion-readiness-20261118/ASSESSMENT.md`:3 | UNSOURCED | applying | SC-05 |
| 135 | `…/diffusion-readiness-20261118/ASSESSMENT.md`:71 | UNSOURCED | applying | SC-05 |
| 136 | `…/diffusion-readiness-20261118/ASSESSMENT.md`:89 | NOT PASSED | restating only | programme status |
| 137 | `…/diffusion-readiness-20261118/PROTOCOL.md`:69 | UNSOURCED | defining | SC-05 |
| 138 | `…/diffusion-readiness-20261118/REVIEW.md`:2 | UNSOURCED | restating only | programme status |
| 139 | `…/diffusion-readiness-20261118/REVIEW.md`:9 | NOT PASSED | restating only | programme status |
| 140 | `…/drafts/bell-ladder-20261113/OWNER-EXCEPTION.md`:32 | NOT PASSED | restating only | programme status |
| 141 | `…/drafts/tune-1-20261111/TUNE-1-STEP1.md`:1095 | UNSOURCED | restating only | programme status |
| 142 | `…/drafts/tune-1-20261111/TUNE-1-STEP1.md`:2017 | UNSOURCED | restating only | programme status |
| 143 | `…/drafts/tune-1-20261111/TUNE-1-STEP1.md`:2129 | NOT PASSED | restating only | programme status |
| 144 | `…/drafts/unified-ledger-20261114/QUEUE-PROPOSAL-r2.md`:403 | NOT PASSED | restating only | programme status |
| 145 | `…/drafts/unified-ledger-20261114/QUEUE-PROPOSAL-r3.md`:743 | NOT PASSED | restating only | programme status |
| 146 | `…/drafts/unified-ledger-20261114/QUEUE-PROPOSAL-r4.md`:765 | NOT PASSED | restating only | programme status |
| 147 | `…/drafts/unified-ledger-20261114/RESPONSE-QUEUE-r1.md`:37 | NOT PASSED | restating only | programme status |
| 148 | `…/e27-shell-symmetry-20261118/PROOF.md`:36 | NOT PASSED | restating only | programme status |
| 149 | `…/e27-shell-symmetry-20261118/REVIEW.md`:3 | NOT PASSED | restating only | programme status |
| 150 | `…/geiger-muller-recovery-20261119/DECISION.md`:3 | UNSOURCED | applying | SC-04 |
| 151 | `…/geiger-muller-recovery-20261119/DECISION.md`:30 | UNSOURCED | applying | SC-04 |
| 152 | `…/geiger-muller-recovery-20261119/DECISION.md`:31 | UNSOURCED | applying | SC-04 |
| 153 | `…/geiger-muller-recovery-20261119/DECISION.md`:32 | UNSOURCED | applying | SC-04 |
| 154 | `…/geiger-muller-recovery-20261119/DECISION.md`:33 | UNSOURCED | applying | SC-04 |
| 155 | `…/geiger-muller-recovery-20261119/DECISION.md`:34 | UNSOURCED | applying | SC-04 |
| 156 | `…/geiger-muller-recovery-20261119/DECISION.md`:35 | UNSOURCED | applying | SC-04 |
| 157 | `…/geiger-muller-recovery-20261119/DECISION.md`:51 | NOT PASSED | restating only | programme status |
| 158 | `…/hidden-direction-914-20261202/01-COUPLING-AUDIT.md`:26 | NOT PASSED | restating only | programme status |
| 159 | `…/hidden-direction-914-20261202/02-AUTONOMOUS-DYNAMICS.md`:25 | NOT PASSED | restating only | programme status |
| 160 | `…/hidden-direction-914-20261202/03-ZX-WITHOUT-HIDDEN-WRITE.md`:27 | NOT PASSED | restating only | programme status |
| 161 | `…/hidden-direction-914-20261202/1-COUPLING-AUDIT-RESULT.md`:31 | NOT PASSED | restating only | programme status |
| 162 | `…/hidden-direction-914-20261202/2-AUTONOMOUS-DYNAMICS-RESULT.md`:48 | NOT PASSED | restating only | programme status |
| 163 | `…/hidden-direction-914-20261202/3-ZX-WITHOUT-HIDDEN-WRITE-RESULT.md`:60 | NOT PASSED | restating only | programme status |
| 164 | `…/hidden-direction-914-20261202/4-EMBEDDED-CONTROL-RESULT.md`:46 | NOT PASSED | restating only | programme status |
| 165 | `…/hidden-direction-914-20261202/DECISION.md`:39 | NOT PASSED | restating only | programme status |
| 166 | `…/hidden-direction-914-20261202/SYNTHESIS.md`:32 | NOT PASSED | restating only | programme status |
| 167 | `…/hobs-accessibility-wave-914-20261201/A-ACCESS.md`:3 | NOT PASSED | restating only | programme status |
| 168 | `…/hobs-accessibility-wave-914-20261201/B-NATIVE.md`:3 | NOT PASSED | restating only | programme status |
| 169 | `…/hobs-accessibility-wave-914-20261201/C-RESOURCE.md`:48 | NOT PASSED | restating only | programme status |
| 170 | `…/hobs-accessibility-wave-914-20261201/D-EMPIRICAL.md`:3 | NOT PASSED | restating only | programme status |
| 171 | `…/hobs-accessibility-wave-914-20261201/PLAN.md`:11 | NOT PASSED | restating only | programme status |
| 172 | `…/hobs-accessibility-wave-914-20261201/PLAN.md`:61 | NOT PASSED | restating only | programme status |
| 173 | `…/hobs-accessibility-wave-914-20261201/PRESERVATION.md`:3 | NOT PASSED | restating only | programme status |
| 174 | `…/hobs-accessibility-wave-914-20261201/PRESERVATION.md`:59 | NOT PASSED | restating only | programme status |
| 175 | `…/hobs-accessibility-wave-914-20261201/SYNTHESIS.md`:3 | NOT PASSED | restating only | programme status |
| 176 | `…/hobs-accessibility-wave-914-20261201/SYNTHESIS.md`:32 | NOT PASSED | restating only | programme status |
| 177 | `…/hobs-causal-reference-resource-914-20261202/1-NATIVE.md`:97 | NOT PASSED | restating only | programme status |
| 178 | `…/hobs-causal-reference-resource-914-20261202/2-ACCESS.md`:3 | NOT PASSED | restating only | programme status |
| 179 | `…/hobs-causal-reference-resource-914-20261202/2-ACCESS.md`:73 | NOT PASSED | restating only | programme status |
| 180 | `…/hobs-causal-reference-resource-914-20261202/3-RESOURCE.md`:41 | NOT PASSED | restating only | programme status |
| 181 | `…/hobs-causal-reference-resource-914-20261202/PLAN.md`:3 | NOT PASSED | restating only | programme status |
| 182 | `…/hobs-causal-reference-resource-914-20261202/PLAN.md`:45 | NOT PASSED | restating only | programme status |
| 183 | `…/hobs-causal-reference-resource-914-20261202/PLAN.md`:79 | NOT PASSED | restating only | programme status |
| 184 | `…/hobs-causal-reference-resource-914-20261202/PLAN.md`:109 | NOT PASSED | restating only | programme status |
| 185 | `…/hobs-causal-reference-resource-914-20261202/SYNTHESIS.md`:37 | NOT PASSED | restating only | programme status |
| 186 | `…/hobs-late-read-914-20261201/REPORT.md`:37 | NOT PASSED | restating only | programme status |
| 187 | `…/hobs-native-access-memory-914-20261202/1-NATIVE.md`:3 | NOT PASSED | restating only | programme status |
| 188 | `…/hobs-native-access-memory-914-20261202/1-NATIVE.md`:73 | NOT PASSED | restating only | programme status |
| 189 | `…/hobs-native-access-memory-914-20261202/2-ACCESS.md`:3 | NOT PASSED | restating only | programme status |
| 190 | `…/hobs-native-access-memory-914-20261202/3-RESOURCE.md`:64 | NOT PASSED | restating only | programme status |
| 191 | `…/hobs-native-access-memory-914-20261202/PLAN.md`:3 | NOT PASSED | restating only | programme status |
| 192 | `…/hobs-native-access-memory-914-20261202/PLAN.md`:23 | NOT PASSED | restating only | programme status |
| 193 | `…/hobs-native-access-memory-914-20261202/PLAN.md`:47 | NOT PASSED | restating only | programme status |
| 194 | `…/hobs-native-access-memory-914-20261202/PLAN.md`:49 | NOT PASSED | restating only | programme status |
| 195 | `…/hobs-native-access-memory-914-20261202/SYNTHESIS.md`:38 | NOT PASSED | restating only | programme status |
| 196 | `…/hobs-operational-purification-914-20261202/01-operational-geometry.md`:22 | NOT PASSED | restating only | programme status |
| 197 | `…/hobs-operational-purification-914-20261202/02-purification-existence.md`:16 | NOT PASSED | restating only | programme status |
| 198 | `…/hobs-operational-purification-914-20261202/05-operation-selection.md`:15 | NOT PASSED | restating only | programme status |
| 199 | `…/hobs-operational-purification-914-20261202/1-GEOMETRY.md`:41 | NOT PASSED | restating only | programme status |
| 200 | `…/hobs-operational-purification-914-20261202/2-EXISTENCE.md`:3 | NOT PASSED | restating only | programme status |
| 201 | `…/hobs-operational-purification-914-20261202/4-REFRESH.md`:3 | NOT PASSED | restating only | programme status |
| 202 | `…/hobs-operational-purification-914-20261202/5-CLOSURE.md`:29 | NOT PASSED | restating only | programme status |
| 203 | `…/hobs-operational-purification-914-20261202/DECISION.md`:57 | NOT PASSED | restating only | programme status |
| 204 | `…/hobs-operational-purification-914-20261202/SYNTHESIS.md`:35 | NOT PASSED | restating only | programme status |
| 205 | `…/hobs-operational-sufficiency-914-20261202/1-PREDICTIVE.md`:50 | NOT PASSED | restating only | programme status |
| 206 | `…/hobs-operational-sufficiency-914-20261202/2-NATIVE.md`:3 | NOT PASSED | restating only | programme status |
| 207 | `…/hobs-operational-sufficiency-914-20261202/2-NATIVE.md`:49 | NOT PASSED | restating only | programme status |
| 208 | `…/hobs-operational-sufficiency-914-20261202/3-BOUNDARY.md`:5 | NOT PASSED | restating only | programme status |
| 209 | `…/hobs-operational-sufficiency-914-20261202/3-BOUNDARY.md`:52 | NOT PASSED | restating only | programme status |
| 210 | `…/hobs-operational-sufficiency-914-20261202/PLAN.md`:3 | NOT PASSED | restating only | programme status |
| 211 | `…/hobs-operational-sufficiency-914-20261202/PLAN.md`:46 | NOT PASSED | restating only | programme status |
| 212 | `…/hobs-operational-sufficiency-914-20261202/PLAN.md`:78 | NOT PASSED | restating only | programme status |
| 213 | `…/hobs-operational-sufficiency-914-20261202/PLAN.md`:86 | NOT PASSED | restating only | programme status |
| 214 | `…/hobs-operational-sufficiency-914-20261202/SYNTHESIS.md`:31 | NOT PASSED | restating only | programme status |
| 215 | `…/hobs-pneumatic-latch-914-20261201/PRESERVATION.md`:5 | NOT PASSED | restating only | programme status |
| 216 | `…/hobs-pneumatic-latch-914-20261201/PRESERVATION.md`:37 | NOT PASSED | restating only | programme status |
| 217 | `…/hobs-pneumatic-latch-914-20261201/REPORT.md`:3 | NOT PASSED | restating only | programme status |
| 218 | `…/hobs-preservation-914-20261201/PRESERVATION.md`:5 | NOT PASSED | restating only | programme status |
| 219 | `…/hobs-preservation-914-20261201/PRESERVATION.md`:48 | NOT PASSED | restating only | programme status |
| 220 | `…/hobs-preservation-914-20261201/PRESERVATION.md`:54 | NOT PASSED | restating only | programme status |
| 221 | `…/hobs-preservation-914-20261201/SYNTHESIS.md`:20 | NOT PASSED | restating only | programme status |
| 222 | `…/hobs-quantum-structure-914-20261202/1-QUANTUM.md`:51 | NOT PASSED | restating only | programme status |
| 223 | `…/hobs-quantum-structure-914-20261202/2-OPERATIONS.md`:41 | NOT PASSED | restating only | programme status |
| 224 | `…/hobs-quantum-structure-914-20261202/3-PRINCIPLE.md`:33 | NOT PASSED | restating only | programme status |
| 225 | `…/hobs-quantum-structure-914-20261202/PLAN.md`:3 | NOT PASSED | restating only | programme status |
| 226 | `…/hobs-quantum-structure-914-20261202/PLAN.md`:37 | NOT PASSED | restating only | programme status |
| 227 | `…/hobs-quantum-structure-914-20261202/PLAN.md`:59 | NOT PASSED | restating only | programme status |
| 228 | `…/hobs-quantum-structure-914-20261202/PLAN.md`:95 | NOT PASSED | restating only | programme status |
| 229 | `…/hobs-quantum-structure-914-20261202/SYNTHESIS.md`:29 | NOT PASSED | restating only | programme status |
| 230 | `…/hobs-readiness-self-reference-914-20261202/03-OPERATIONAL-GEOMETRY.md`:21 | NOT PASSED | restating only | programme status |
| 231 | `…/hobs-readiness-self-reference-914-20261202/04-OPERATION-CLOSURE.md`:19 | NOT PASSED | restating only | programme status |
| 232 | `…/hobs-readiness-self-reference-914-20261202/1-READINESS.md`:3 | NOT PASSED | restating only | programme status |
| 233 | `…/hobs-readiness-self-reference-914-20261202/3-GEOMETRY-SOURCE.md`:23 | NOT PASSED | restating only | programme status |
| 234 | `…/hobs-readiness-self-reference-914-20261202/4-RETURN-SOURCE.md`:5 | NOT PASSED | restating only | programme status |
| 235 | `…/hobs-readiness-self-reference-914-20261202/DECISION.md`:47 | NOT PASSED | restating only | programme status |
| 236 | `…/hobs-readiness-self-reference-914-20261202/SYNTHESIS.md`:29 | NOT PASSED | restating only | programme status |
| 237 | `…/hobs-reset-914-20261201/REPORT.md`:3 | NOT PASSED | restating only | programme status |
| 238 | `…/law-lift-914-20261130/PLAN.md`:239 | NOT PASSED | restating only | programme status |
| 239 | `…/law-lift-914-20261130/REPORT.md`:341 | NOT PASSED | restating only | programme status |
| 240 | `…/lift-914-20261128/REPORT.md`:89 | NOT PASSED | restating only | programme status |
| 241 | `…/meas-q-20261120/PREREG.md`:31 | NOT PASSED | restating only | programme status |
| 242 | `…/meas-q-20261120/RESULT.md`:33 | NOT PASSED | restating only | programme status |
| 243 | `…/mechanical-latch-source-20261119/ASSESSMENT.md`:5 | NOT PASSED | restating only | programme status |
| 244 | `…/native-apparatus-source-20261113/ASSESSMENT.md`:14 | NOT PASSED | restating only | programme status |
| 245 | `…/native-apparatus-source-20261113/ASSESSMENT.md`:169 | NOT PASSED | restating only | programme status |
| 246 | `…/native-apparatus-source-20261113/EVIDENCE.md`:43 | NOT PASSED | restating only | programme status |
| 247 | `…/native-apparatus-source-20261113/RETENTION.md`:42 | NOT PASSED | restating only | programme status |
| 248 | `…/native-apparatus-source-20261113/STATUS.md`:3 | NOT PASSED | restating only | programme status |
| 249 | `…/native-c4r-backflow-20261118/DECISION.md`:3 | UNSOURCED | applying | SC-03 |
| 250 | `…/native-c4r-backflow-20261118/DECISION.md`:13 | NOT PASSED | applying | SC-03 |
| 251 | `…/native-c4r-backflow-20261118/PREREGISTRATION.md`:33 | UNSOURCED | applying | SC-03 |
| 252 | `…/native-interaction-source-2-20261110/REVIEW-5840000380.md`:20 | UNSOURCED | restating only | programme status |
| 253 | `…/native-interaction-source-2-20261110/REVIEW-5840000380.md`:103 | NOT PASSED | restating only | programme status |
| 254 | `…/native-interaction-source-2-20261110/REVIEW-5840019359.md`:20 | UNSOURCED | restating only | programme status |
| 255 | `…/native-interaction-source-2-20261110/REVIEW-5840019359.md`:42 | UNSOURCED | restating only | programme status |
| 256 | `…/native-interaction-source-2-20261110/REVIEW-5840019359.md`:50 | NOT PASSED | restating only | programme status |
| 257 | `…/native-interaction-source-2-20261110/SOURCE-SCREEN.md`:3 | UNSOURCED | applying | SC-03 |
| 258 | `…/native-interaction-source-2-20261110/SOURCE-SCREEN.md`:35 | NOT PASSED | applying | SC-03 |
| 259 | `…/native-interaction-source-2-20261110/SOURCE-SCREEN.md`:145 | UNSOURCED | applying | SC-03 |
| 260 | `…/native-interaction-source-2-20261110/STATUS.md`:25 | UNSOURCED | restating only | programme status |
| 261 | `…/native-interface-914-20261201/RESULT.md`:3 | UNSOURCED | applying | SC-03 |
| 262 | `…/native-preparation-quantum-behaviour-914-20261202/01-NATIVE-PREPARATION.md`:32 | NOT PASSED | restating only | programme status |
| 263 | `…/native-preparation-quantum-behaviour-914-20261202/02-WHICH-PATH.md`:41 | NOT PASSED | restating only | programme status |
| 264 | `…/native-preparation-quantum-behaviour-914-20261202/03-INDIVIDUAL-DETECTION.md`:31 | NOT PASSED | restating only | programme status |
| 265 | `…/native-preparation-quantum-behaviour-914-20261202/04-ERASURE.md`:23 | NOT PASSED | restating only | programme status |
| 266 | `…/native-preparation-quantum-behaviour-914-20261202/05-CONTEXTUALITY.md`:35 | NOT PASSED | restating only | programme status |
| 267 | `…/native-preparation-quantum-behaviour-914-20261202/06-EXCHANGE.md`:17 | NOT PASSED | restating only | programme status |
| 268 | `…/native-preparation-quantum-behaviour-914-20261202/07-BELL.md`:17 | NOT PASSED | restating only | programme status |
| 269 | `…/native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md`:3 | UNSOURCED | applying | SC-03 |
| 270 | `…/native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md`:19 | UNSOURCED | applying | SC-03 |
| 271 | `…/native-preparation-quantum-behaviour-914-20261202/1-NATIVE-PREPARATION-RESULT.md`:24 | NOT PASSED | restating only | programme status |
| 272 | `…/native-preparation-quantum-behaviour-914-20261202/2-WHICH-PATH-RESULT.md`:64 | NOT PASSED | restating only | programme status |
| 273 | `…/native-preparation-quantum-behaviour-914-20261202/3-INDIVIDUAL-DETECTION-RESULT.md`:46 | NOT PASSED | restating only | programme status |
| 274 | `…/native-preparation-quantum-behaviour-914-20261202/4-ERASURE-RESULT.md`:65 | NOT PASSED | restating only | programme status |
| 275 | `…/native-preparation-quantum-behaviour-914-20261202/5-CONTEXTUALITY-RESULT.md`:43 | NOT PASSED | restating only | programme status |
| 276 | `…/native-preparation-quantum-behaviour-914-20261202/PLAN-REVIEWS.md`:17 | NOT PASSED | restating only | programme status |
| 277 | `…/native-preparation-quantum-behaviour-914-20261202/PRESERVATION.md`:19 | NOT PASSED | restating only | programme status |
| 278 | `…/native-preparation-quantum-behaviour-914-20261202/SYNTHESIS.md`:7 | UNSOURCED | restating only | programme status |
| 279 | `…/native-preparation-quantum-behaviour-914-20261202/SYNTHESIS.md`:23 | NOT PASSED | restating only | programme status |
| 280 | `…/native-preparation-source-1-20261110/PREPARATION-SCREEN.md`:3 | UNSOURCED | applying | SC-03 |
| 281 | `…/native-preparation-source-1-20261110/PREPARATION-SCREEN.md`:113 | UNSOURCED | applying | SC-03 |
| 282 | `…/native-preparation-source-1-20261110/REVIEW-5840760894.md`:121 | NOT PASSED | restating only | programme status |
| 283 | `…/native-preparation-source-1-20261110/REVIEW-5840760894.md`:136 | UNSOURCED | restating only | programme status |
| 284 | `…/native-preparation-source-1-20261110/STATUS.md`:25 | UNSOURCED | restating only | programme status |
| 285 | `…/native-producer-2-20261117/REVIEW-r1.md`:75 | NOT PASSED | restating only | programme status |
| 286 | `…/native-producer-2-20261117/SOURCE-SCREEN.md`:125 | UNSOURCED | restating only | programme status |
| 287 | `…/native-producer-2-20261117/SOURCE-SCREEN.md`:181 | NOT PASSED | restating only | programme status |
| 288 | `…/native-producer-capture-marker-914-20261202/01-NATIVE-PRODUCER.md`:39 | NOT PASSED | restating only | programme status |
| 289 | `…/native-producer-capture-marker-914-20261202/02-ENERGY-SENSITIVE-CAPTURE.md`:35 | NOT PASSED | restating only | programme status |
| 290 | `…/native-producer-capture-marker-914-20261202/03-ALTERNATIVE-ERASURE.md`:26 | NOT PASSED | restating only | programme status |
| 291 | `…/native-producer-capture-marker-914-20261202/1-NATIVE-PRODUCER-RESULT.md`:3 | UNSOURCED | applying | SC-03 |
| 292 | `…/native-producer-capture-marker-914-20261202/1-NATIVE-PRODUCER-RESULT.md`:49 | NOT PASSED | restating only | programme status |
| 293 | `…/native-producer-capture-marker-914-20261202/2-ENERGY-SENSITIVE-CAPTURE-RESULT.md`:69 | NOT PASSED | restating only | programme status |
| 294 | `…/native-producer-capture-marker-914-20261202/3-ALTERNATIVE-ERASURE-RESULT.md`:74 | NOT PASSED | restating only | programme status |
| 295 | `…/native-producer-capture-marker-914-20261202/PLAN-REVIEWS.md`:11 | NOT PASSED | restating only | programme status |
| 296 | `…/native-producer-capture-marker-914-20261202/SYNTHESIS.md`:15 | NOT PASSED | restating only | programme status |
| 297 | `…/natprep-1-20261119/RESULT.md`:23 | NOT PASSED | restating only | programme status |
| 298 | `…/natprep-1-20261119/RESULT.md`:509 | NOT PASSED | restating only | programme status |
| 299 | `…/o-acc-native-record-20261117/O-ACC.md`:6 | UNSOURCED | restating only | programme status |
| 300 | `…/o-acc-native-record-20261117/O-ACC.md`:123 | UNSOURCED | defining | SC-06 |
| 301 | `…/o-acc-native-record-20261117/O-ACC.md`:320 | UNSOURCED | applying | SC-06 |
| 302 | `…/o-acc-native-record-20261117/O-ACC.md`:354 | UNSOURCED | applying | SC-06 |
| 303 | `…/o-acc-native-record-20261117/O-ACC.md`:367 | UNSOURCED | applying | SC-06 |
| 304 | `…/o-acc-native-record-20261117/O-ACC.md`:406 | NOT PASSED | restating only | programme status |
| 305 | `…/o-acc2-914-20261130/EVIDENCE.md`:34 | UNSOURCED | restating only | programme status |
| 306 | `…/o-acc2-914-20261130/PLAN.md`:152 | UNSOURCED | restating only | programme status |
| 307 | `…/o-acc2-914-20261130/REPORT.md`:285 | UNSOURCED | restating only | programme status |
| 308 | `…/observer-domain-preservation-914-20261201/PRESERVATION.md`:11 | NOT PASSED | restating only | programme status |
| 309 | `…/observer-domain-preservation-914-20261201/review-evidence/7320268850.md`:9 | NOT PASSED | restating only | programme status |
| 310 | `…/observer-domain-preservation-914-20261201/review-evidence/7320272865.md`:9 | NOT PASSED | restating only | programme status |
| 311 | `…/observer-domain-preservation-914-20261201/review-evidence/7320276001.md`:9 | NOT PASSED | restating only | programme status |
| 312 | `…/observer-domain-preservation-914-20261201/review-evidence/7320280286.md`:7 | NOT PASSED | restating only | programme status |
| 313 | `…/observer-domain-preservation-914-20261201/review-evidence/7320284363.md`:9 | NOT PASSED | restating only | programme status |
| 314 | `…/oi-qm-ext-1/measurement-exchange.md`:142 | UNSOURCED | applying | SC-03 |
| 315 | `…/oi-qm-ext-1/whole-model-bridge.md`:259 | UNSOURCED | applying | SC-03 |
| 316 | `…/oiqmsel-m2-cpers-20261105/PREREG.md`:425 | UNSOURCED | restating only | programme status |
| 317 | `…/oiqmsel-m2-cpers-20261105/PREREG.md`:493 | UNSOURCED | restating only | programme status |
| 318 | `…/oiqmsel-m2-cpers-20261105/PREREG.md`:591 | UNSOURCED | defining | SC-07 (by quotation of SPEC §4.5) |
| 319 | `…/oiqmsel-m2-cpers-20261105/PREREG.md`:593 | UNSOURCED | defining | SC-07 (by quotation of SPEC §4.5) |
| 320 | `…/oiqmsel-m2-cpers-20261105/RESULT.md`:367 | UNSOURCED | restating only | programme status |
| 321 | `…/organized-preparation-914-20261202/01-LOCAL-PREPARATION.md`:19 | NOT PASSED | restating only | programme status |
| 322 | `…/organized-preparation-914-20261202/02-STABILITY-RETURN.md`:20 | NOT PASSED | restating only | programme status |
| 323 | `…/organized-preparation-914-20261202/03-CONDITIONAL-REFRESH.md`:19 | NOT PASSED | restating only | programme status |
| 324 | `…/organized-preparation-914-20261202/04-PHYSICAL-PREMISES.md`:23 | NOT PASSED | restating only | programme status |
| 325 | `…/organized-preparation-914-20261202/1-LOCAL-PREPARATION-RESULT.md`:35 | NOT PASSED | restating only | programme status |
| 326 | `…/organized-preparation-914-20261202/2-STABILITY-RETURN-RESULT.md`:37 | NOT PASSED | restating only | programme status |
| 327 | `…/organized-preparation-914-20261202/3-CONDITIONAL-REFRESH-RESULT.md`:3 | NOT PASSED | restating only | programme status |
| 328 | `…/organized-preparation-914-20261202/4-PHYSICAL-PREMISES-RESULT.md`:41 | NOT PASSED | restating only | programme status |
| 329 | `…/organized-preparation-914-20261202/DECISION.md`:39 | NOT PASSED | restating only | programme status |
| 330 | `…/organized-preparation-914-20261202/SYNTHESIS.md`:28 | NOT PASSED | restating only | programme status |
| 331 | `…/physical-source-hypotheses-20261118/LEDGER.md`:473 | UNSOURCED | applying | SC-03 |
| 332 | `…/physical-source-hypotheses-20261118/LEDGER.md`:474 | UNSOURCED | applying | SC-03 |
| 333 | `…/physical-source-hypotheses-20261118/LEDGER.md`:476 | UNSOURCED | applying | SC-03 |
| 334 | `…/physical-source-hypotheses-20261118/LEDGER.md`:493 | NOT PASSED | restating only | programme status |
| 335 | `…/physical-source-hypotheses-20261118/RANKING-REVIEW.md`:3 | NOT PASSED | restating only | programme status |
| 336 | `…/physical-source-hypotheses-20261118/RANKING-REVIEW.md`:59 | NOT PASSED | restating only | programme status |
| 337 | `…/physical-source-hypotheses-20261118/RANKING.md`:160 | NOT PASSED | restating only | programme status |
| 338 | `…/physical-source-hypotheses-20261118/REVIEW.md`:3 | NOT PASSED | restating only | programme status |
| 339 | `…/physical-source-hypotheses-20261118/REVIEW.md`:24 | NOT PASSED | restating only | programme status |
| 340 | `…/prep-min-exact-t2-20261110/PROOF.md`:384 | NOT PASSED | restating only | programme status |
| 341 | `…/prep-min-exact-t2-20261110/REVIEW-5843234635.md`:108 | NOT PASSED | restating only | programme status |
| 342 | `…/prep-min-robustness-1pct-20261110/PROOF.md`:406 | NOT PASSED | restating only | programme status |
| 343 | `…/prep-min-robustness-1pct-20261110/REVIEW-5845916465.md`:162 | NOT PASSED | restating only | programme status |
| 344 | `…/prep-regress-1-20261119/RESULT.md`:21 | NOT PASSED | restating only | programme status |
| 345 | `…/repeatable-measurement-feasibility-20261118/DECISION.md`:3 | SOURCE GAP | applying | SC-04 |
| 346 | `…/reversible-readiness-914-20261202/A-THEOREM-RESULT.md`:43 | NOT PASSED | restating only | programme status |
| 347 | `…/reversible-readiness-914-20261202/B-TRANSPORT-RESULT.md`:3 | NOT PASSED | restating only | programme status |
| 348 | `…/reversible-readiness-914-20261202/C-LOCAL-RESOURCES-RESULT.md`:47 | NOT PASSED | restating only | programme status |
| 349 | `…/reversible-readiness-914-20261202/C-PREPARATION-RESOURCES.md`:27 | NOT PASSED | restating only | programme status |
| 350 | `…/reversible-readiness-914-20261202/D-SELF-VERIFICATION-RESULT.md`:3 | NOT PASSED | restating only | programme status |
| 351 | `…/reversible-readiness-914-20261202/D-SELF-VERIFICATION.md`:27 | NOT PASSED | restating only | programme status |
| 352 | `…/reversible-readiness-914-20261202/DECISION.md`:39 | NOT PASSED | restating only | programme status |
| 353 | `…/reversible-readiness-914-20261202/READINESS-REASSESSMENT.md`:23 | NOT PASSED | restating only | programme status |
| 354 | `…/reversible-readiness-914-20261202/SYNTHESIS.md`:32 | NOT PASSED | restating only | programme status |
| 355 | `…/round-kernel-vac-1/preregistration.md`:32 | NOT PASSED | restating only | programme status |
| 356 | `…/selection-discriminator-20261113/ASSESSMENT.md`:176 | NOT PASSED | restating only | programme status |
| 357 | `…/selection-discriminator-20261113/ASSESSMENT.md`:202 | UNSOURCED | applying | SC-03 |
| 358 | `…/selection-discriminator-20261113/STATUS.md`:3 | NOT PASSED | restating only | programme status |
| 359 | `…/selection-discriminator-20261113/support/sel-access/SELECTION-ACCESS-1.md`:13 | NOT PASSED | applying | SC-03 |
| 360 | `…/selection-discriminator-20261113/support/sel-access/SELECTION-ACCESS-1.md`:84 | NOT PASSED | restating only | programme status |
| 361 | `…/selection-discriminator-20261113/support/sel-access/SELECTION-ACCESS-1.md`:113 | UNSOURCED | applying | SC-03 |
| 362 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-documentary.md`:129 | UNSOURCED | applying | SC-03 |
| 363 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-documentary.md`:136 | UNSOURCED | applying | SC-03 |
| 364 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-documentary.md`:139 | UNSOURCED | applying | SC-03 |
| 365 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-documentary.md`:156 | NOT PASSED | restating only | programme status |
| 366 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-documentary.md`:194 | NOT PASSED | restating only | programme status |
| 367 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-scientific.md`:129 | UNSOURCED | applying | SC-03 |
| 368 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-scientific.md`:136 | UNSOURCED | applying | SC-03 |
| 369 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-scientific.md`:139 | UNSOURCED | applying | SC-03 |
| 370 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-scientific.md`:156 | NOT PASSED | restating only | programme status |
| 371 | `…/selection-discriminator-20261113/support/sel-excl/SEL-EXCL-1-scientific.md`:194 | NOT PASSED | restating only | programme status |
| 372 | `…/temporal-access-914-20261201/RESULT.md`:3 | NOT PASSED | restating only | programme status |
| 373 | `…/two-path-interference-914-20261202/01-INTERFERENCE.md`:27 | NOT PASSED | restating only | programme status |
| 374 | `…/two-path-interference-914-20261202/02-DECOHERENCE.md`:29 | NOT PASSED | restating only | programme status |
| 375 | `…/two-path-interference-914-20261202/03-ERASURE.md`:35 | NOT PASSED | restating only | programme status |
| 376 | `…/two-path-interference-914-20261202/04-ENTANGLEMENT.md`:27 | NOT PASSED | restating only | programme status |
| 377 | `…/two-path-interference-914-20261202/05-COMMON-INTERACTION.md`:38 | NOT PASSED | restating only | programme status |
| 378 | `…/two-path-interference-914-20261202/06-OPERATIONAL-BOUNDARIES.md`:27 | NOT PASSED | restating only | programme status |
| 379 | `…/two-path-interference-914-20261202/1-INTERFERENCE-RESULT.md`:67 | NOT PASSED | restating only | programme status |
| 380 | `…/two-path-interference-914-20261202/2-DECOHERENCE-RESULT.md`:48 | NOT PASSED | restating only | programme status |
| 381 | `…/two-path-interference-914-20261202/3-ERASURE-RESULT.md`:52 | NOT PASSED | restating only | programme status |
| 382 | `…/two-path-interference-914-20261202/4-COMPOSITE-RESULT.md`:56 | NOT PASSED | restating only | programme status |
| 383 | `…/two-path-interference-914-20261202/5-COMMON-INTERACTION-RESULT.md`:62 | NOT PASSED | restating only | programme status |
| 384 | `…/two-path-interference-914-20261202/6-BOUNDARIES-RESULT.md`:3 | NOT PASSED | applying | SC-03 |
| 385 | `…/two-path-interference-914-20261202/DECISION.md`:53 | NOT PASSED | restating only | programme status |
| 386 | `…/two-path-interference-914-20261202/SYNTHESIS.md`:22 | NOT PASSED | restating only | programme status |
| 387 | `…/univ-1-20261119/RESULT.md`:25 | NOT PASSED | restating only | programme status |
| 388 | `…/univ-1-20261119/RESULT.md`:370 | NOT PASSED | restating only | programme status |
| 389 | `…/univ-2-20261120/PREREG.md`:22 | NOT PASSED | restating only | programme status |
| 390 | `…/univ-2-20261120/RESULT.md`:18 | NOT PASSED | restating only | programme status |
| 391 | `verification/programmes/substratum/continuous-substates/substate1-20261130/EVIDENCE.md`:41 | NOT PASSED | restating only | programme status |
| 392 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-AUDIT.md`:243 | SOURCE GAP | applying | SC-08 (via A1-08) |
| 393 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md`:63 | SOURCE GAP | applying | SC-08 (via A1-08) |
| 394 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md`:173 | NOT PASSED | applying | SC-08 (via A1-08) |
| 395 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-PLAN.md`:552 | SOURCE GAP | applying | SC-08 (via A1-08) |
| 396 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-RESULT.md`:8 | NOT PASSED | restating only | programme status |
| 397 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-REVIEW.md`:173 | NOT PASSED | restating only | programme status |
| 398 | `verification/programmes/substratum/emergent-lin-1049-20261201/EL-REVIEW.md`:267 | NOT PASSED | restating only | programme status |
| 399 | `verification/programmes/substratum/maintained-linearity-1049-20261201/RESULT.md`:28 | NOT PASSED | restating only | programme status |
| 400 | `verification/programmes/substratum/nl-depth-1010-20261201/ND-AUDIT.md`:173 | UNSOURCED | out of scope | substratum coupling-selection label (nl-depth), not a measurement-interface item |
| 401 | `verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md`:335 | UNSOURCED | out of scope | substratum coupling-selection label (nl-depth), not a measurement-interface item |
| 402 | `verification/programmes/substratum/nl-depth-1010-20261201/ND-PLAN.md`:411 | UNSOURCED | out of scope | substratum coupling-selection label (nl-depth), not a measurement-interface item |
| 403 | `verification/programmes/substratum/q2r-energy-transfer-1049-20261201/RESULT.md`:29 | NOT PASSED | restating only | programme status |
