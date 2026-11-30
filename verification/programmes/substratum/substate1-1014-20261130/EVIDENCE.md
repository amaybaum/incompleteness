# SUBSTATE-1 (#1014): evidence for plan rev 2.1

## 1. Pins and authority

- `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Rev 0 at `778aff64`; rev 1 at `35d6e4ad`; rev 2 at
  `be2ef8e2`; PR #1684.
- Planning authorization: #1014 c.7285203480 (`amaybaum`, 2026-11-30T16:46:24Z).
- Owner guidance: #914 c.7285742085 (`amaybaum`, 2026-11-30T17:06:57Z).
- Owner decision: #1014 c.7285847546 (`amaybaum`, 2026-11-30T17:10:55Z), read by GET. It concerns rev 1 at `35d6e4ad`
  and is built into rev 2 as the coordinator directed.
- #1014's planning block still reads "not authorized" and has no Goal link. Only the owner may add one.

## 2. Sources on `main`

| Plan item | Tag | Source at the pin | Content |
|---|---|---|---|
| Observational capacity | O | Main:42, :48, :738 (xv) | Definition; Lemma 1; "stipulated" |
| M left open; holography not a premise | M | Main:46, :62; Main:714 | "No restriction is imposed on its cardinality"; "would be circular" |
| All-time consumers | O | Main:548/554, :115, :139, :145, :652 | characterization; recurrence on a finite representative; rooted all-time classification |
| E3; Theorem 24 | M, B | Sub:82; Sub:251, :268 | finite boundary entropy; gauge group |
| H-count; R-σ | M; B | GR:58, :88; GR:90, :98 | "that the total system is finite …"; "a mode with q internal states carries at most ln q" |
| Boundary-only Lemma; deep-sector gauge | O | GR:112–130; GR:132, :138 | "finite product … uniform hidden prior"; (D1)–(D5) |
| Area law | B | SM:122, :124, :150 | uniform class, H-µ(φ,Θ) not adopted |
| P7B | B | `verification/audits/foundations/p7-boundary-count-20261116/P7-BOUNDARY-COUNT.md` | H1 (:32), H2 (:33), H4 (:35), H5 (:36), H8, H9 (:42–43); node 5 (:154); 6.3 incl. (ii) (:185–189); 6.4 "a posit of the same kind" (:191); Theorem (:205–223) |
| C1 and X-71 | B | `verification/audits/foundations/a1-remainder-20261119/REMAINDER.md`:86, :104; `a1exit-ledger-20261120/LEDGER.md`:173 | coupled shell law open |
| #1009 carriers | O | `verification/programmes/substratum/continuous-substates/README.md` | R/Z and Z_p, Haar measure, findings 1–3; standing warning :8–28 |
| Probes | O | `continuous-substates/wave_torus_probe.py`, `expected-result.json`; `BOUNDARY-CONTROLS.md`, `boundary_controls_probe.py` | exact finite statements, including (Z/8)^6 at L = 3; R: n+1 bits at horizon n |
| Haar obstruction | B | `continuous-substates/yangmills-substate-bridge.md`:25–56 | "a no-go only for that full-link, uncorrelated-Haar, stationary-readout setup" |
| ROOTED-INF | O | `continuous-substates/substate1-20261130/REPORT.md` | infinite-carrier rooted families |
| Kernel | O | `OIBridge/ObservableFactorRecurrence.lean`:68; `ObservableMeasureReturn.lean`:63, :83 | return implies P-indivisibility on arbitrary carriers |
| A1 text | M | Sub:92 at `feca0cd4` (ancestor of the pin) | "(A1) Finiteness. The configuration space S is finite." |

## 3. References and their classification (§A.42 item 8)

| Reference | Classification |
|---|---|
| All rows of §2 | Support on `main`. Paper proofs in `continuous-substates/` are bearing only (README :23–28; §A.46 item 7) |
| #1009 heads `85c20ea4`, `77482a8c`, `a02e197d` | Provenance |
| CAP-PHYS `21d74d62`, FACT-PHYS `a919890e`, MIX-PHYS `13929ede`, G3 `31c181ff` | Provenance; every fact used is read from `main` |
| Decision N, #1245 c.7276768866 | Quoted as recorded at #914 |

No claim rests on content off `main`.

## 4. Owner records quoted

- #914 c.7280802292 (2026-11-30T14:04:20Z): "A finite observer capacity does not necessarily imply a finite
  underlying state space."
- #914 c.7282543616 (2026-11-30T15:08:10Z): "E3-ADM | Remain closed under decision N."
- #914 c.7285742085 and #1014 c.7285847546: quoted in PLAN §0. The quantity table of PLAN §1 is the owner's.

## 5. Drafting observations

- **H-BW (rev 1) dropped.** Its prediction is on `main` (`ObservableFactorRecurrence`; README "Reading"), and its
  criterion (a) fired on every model.
- **C-1009p (rev 1) was wrong.** It substituted a finite readout alphabet (O) for link bandwidth. This is the
  substitution the owner's rule now forbids.
- **§A.19 lapse in revs 0 and 1.** The on-`main` SUBSTATE-1 records were missed.

## 6. Changes

| Item | Change |
|---|---|
| R1 | On-`main` records cited and reused; C-DEC, C-XOR, C-1009p/R, C-P7B5/6 replaced by C-REPLAY and cited records; README warning noted |
| R2 | H-BW dropped |
| R3 | No b column; (Z/p)^{2L} factoring stated |
| R4 | A1-RESTORE (e) in orbit-finiteness form, tagged law support; E3-REOPEN (e) structural; not-flagged list removed |
| R5 | H-HAAR-SHELL with replacements (i)–(v); shell on V∪B energy; P7B "proved conditionally"; hypotheses used named; Haar obstruction cited |
| R6 | Owner's three-quantity table (§1); every K row, clause, control and label tagged; R-σ cited; QTY-SUBST flag and C-QS control; `modes_must_be_finite` anchor dropped |
| R7 | Σ-Z and Σ-H as baselines; PARTIAL upward only and defined; cuts taken |
| N1–N3 (rev 1 review) | "no hidden influence"; combination rule; "proved conditionally on posited H2 and H4" |
| Owner decision c.7285847546 | Cited; HS-1 to HS-4 preregistered with statuses; the shell measure stated as a disintegration of Haar on the carrier; W1 and W2 named; rejection (c) quotes the owner; energy-reference selection assigned to GRAV-PHYS |
| Rev 2.1, N1–N8 (final check of `be2ef8e2`) | C-REPARAM normalized, with the slope in E and E′; K3 stated for V's carrier and R-H added for the readout, with "yes" via R-H excluded from the upward items; cell weights (π_V)_*μ; rejection (a) limited to free choices GRAV-PHYS does not own; leakage and C-LEAK tagged B, with the k-bit answer; GR:132 tagged O and E3-REOPEN (d) tagged; HS-2 (0) added; C-REPLAY's Σ-C(p) scope stated |

## 7. Not determined

- The coordinator's stage checkpoints beyond CK-0 to CK-5 (OQ-1).
- Whether λ_E is defined at a specific shell energy (HS-2). This depends on the carrier and on e, and is decided at
  execution.
- Whether K3 under λ_E ⊗ ν is decidable at proportionate cost. If not, it is "open".
- Any #1009 content beyond its two carriers.
- The writer and the result reviewer.
