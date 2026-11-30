# SUBSTATE-1 (#1014): evidence for plan rev 1

## 1. Pins and authority

- `main` at `dac20314b45e5470e736f2ffa21fc9207cc31bb3`. Rev 0 is at `778aff64` on
  `research/substate1-1014-20261130` (PR #1684).
- Owner authorization: #1014 c.7285203480, `amaybaum`, 2026-11-30T16:46:24Z.
- #1014's planning block still reads "not authorized" and has no Goal link. Only the owner may add one
  (§A.47 item 1).

## 2. Sources on `main`

| Plan item | Source at the pin | Content |
|---|---|---|
| Per-observer finiteness | Main:42, :48, :738 (xv) | Definition; Lemma 1; "(xv) the finite-capacity clause … stipulated" |
| S cardinality open; Theorem 24(iii) content | Main:46, :62 | "No restriction is imposed on its cardinality" |
| Holography not a premise | Main:714 | "would be circular" |
| Horizon count | Main:226 | `ln|C_V| ~ 10^183` |
| All-time consumers | Main:548/554, :115, :139, :145, :652 | characterization; recurrence on a finite representative; rooted all-time classification |
| Bounded-diameter V | Main:760 | "any partition V of bounded coupling-graph diameter" (one theorem) |
| E3 | Sub:82 | "(E3) Finite boundary entropy …" |
| Theorem 24 | Sub:251, :268 | gauge group; effective-finiteness corollary |
| H-count | GR:58, :88 | "that the total system is finite …" |
| σ ≤ ln q; one mode per area | GR:98, :90 | "a mode with q internal states carries at most ln q" |
| Boundary-only Lemma; H-BD | GR:112–130 | "finite product … uniform hidden prior"; `≤ 2t/τ_BD` |
| Deep-sector gauge | GR:132, :138 | any cardinality under (D1)–(D5) |
| Gap equation | GR:150 | `ħ = c³ε²/(4Gσ)` |
| Area law | SM:122, :124, :150 | uniform class, H-µ(φ,Θ) not adopted |
| Kernel | `verification/lean-mathlib/OIBridge/Finiteness.lean`:104 | `modes_must_be_finite`: finite settings per mode and infinitely many modes give an infinite 𝒞_V |
| P7B | `verification/audits/foundations/p7-boundary-count-20261116/P7-BOUNDARY-COUNT.md` | H2 (:33), H4 (:35), H5 (:36); node 5 (:154); 6.3 (:185); Theorem (:205–223), "hidden deep sector of any cardinality and with no assumption of total finiteness" |
| C1 residue | `verification/audits/foundations/a1-remainder-20261119/REMAINDER.md`:86, :104 | C1: (b) decoupled by P7B; (c) coupled parked at 6.3 |
| X-71 | `verification/audits/foundations/a1exit-ledger-20261120/LEDGER.md`:173; A1-EXIT PREREG.md:296 | "Open (owner safeguard 3 …)"; P7B 6.3(ii) |
| A1 text | Sub:92 at `feca0cd4` (ancestor of the pin) | "(A1) Finiteness. The configuration space S is finite." |

## 3. Off-`main` references (§A.42 item 8)

| Reference | Used for | Classification |
|---|---|---|
| #1009 tree at `85c20ea4`, `verification/programmes/substratum/continuous-substates/README.md` (read by API) | The definitions of Σ-C(R) and Σ-C(p); the facts behind C-1009p and C-1009R | Provenance; the facts are re-derived at CK-2 |
| CAP-PHYS rev 2.1 at `21d74d62` | Form names K-IND, U-T, U-P; the all-time consumers | Provenance; consumers re-derived from Main lines at CK-1 |
| FACT-PHYS r1.1 at `a919890e` | H-OBS, cited for the observer boundary | Provenance (source of a named idea; not re-scored) |
| MIX-PHYS r1.2 at `13929ede` | AW-3 | Provenance; the fact is read from SM:122/:124 |
| G3 at `31c181ff` | E3-C/E3-S names; 𝓘2 classification (PLAN:96–99) | Provenance; names and the ownership split only |
| #1016 at `be62a24c` | C-DEC and C-XOR answers | Provenance; re-derived |
| Decision N, #1245 c.7276768866 | E3 closure | Quoted as recorded at #914 |

No reference supports a claim from off `main`. Note on `85c20ea4`: the commit's message concerns a KTOKEN fixture,
but its tree holds #1009's `continuous-substates` notes. The plan cites the tree, not the message.

## 4. Owner records quoted

- #914 c.7280802292 (owner text 2026-11-30T14:04:20Z): "A finite observer capacity does not necessarily imply a
  finite underlying state space." and "If CAP-PHYS discovers a genuine connection to E3, record it as a candidate
  research direction requiring separate approval."
- #914 c.7282165377 (2026-11-30T14:55:26Z): "Individual finiteness does not imply uniform finiteness."
- #914 c.7282543616 (2026-11-30T15:08:10Z): "E3-ADM | Remain closed under decision N." and "Every proposed
  physical posit must satisfy the amended §A.29 requirements …"

## 5. Lessons applied

- CAP-PHYS (CK-2 not run) and FACT-PHYS (L0 under D-1): checkpoint order is a unit-level VOID condition.
- §A.19: Q-HC's decoupled branch was already proved on `main` (P7B). It is cited, not redone.

## 6. Changes from rev 0

| Item | Change |
|---|---|
| R1 | A1-RESTORE (e); E3-REOPEN (c) scoped to bounding laws; named-result laws exempt; finite-support priors in C-A1d |
| R2 | "Sector" defined; per-site and per-link bounds not flagged; Σ-Z per-site alphabet in C-NEG |
| R3 | C-NEG names GR:90's clause; (d) made decidable; C-HC added; Q1 uses Q-HC's collar clause; K2 labels conditional |
| R4 | E3-REOPEN (a)/(e) made structural; K2 and K3 not E3 readings; derived bulk bound recorded as E3-ADJ; C-BWL and C-ADJ added |
| R5 | T-MOD has three outcomes and needs one infinite witness; T-TXT match rule |
| R6 | One label per candidate plus a unit summary; obstructions always listed; "not applicable" admitted; PARTIAL needs new content; terms defined |
| R7 | Non-restatement test fixed; COEXIST may be unreachable |
| R8 | Observational motivations; weaker-is-preferred ordering; combinatorial bits; H-OBND merged into H-BW with H-OBS cited |
| R9 | H-BW criteria replaced; C-LEAK uses Haar and gains an accumulation form; K3 moved to Q1; H-DEC (a) is a witness check |
| R10 | K1 is consistency only; 𝒞_V defined in Σ-C; K-IND clause and C-CAP dropped |
| R11 | Σ-C pre-labels "needs new proof", naming (D4) and (D5) |
| R12 | Abstract shell; 𝓘2 items pre-marked; energy-zero sub-clause assigned to GRAV-PHYS |
| R13 | Decoupled branch only; P7B cited; X-71 / C1 open and not attempted; C-P7B5 and C-P7B6 added |
| R14 | C-AREA replaced by C-AREA+ and C-AREA−; C-CAP dropped |
| R15 | `85c20ea4` read; Σ-C(R) and Σ-C(p) named; any #1009 residue stays open |
| N1–N3 | Theorem 24(iii) cited to Sub:251; Main:760 stated narrowly; `modes_must_be_finite` anchors C-LEAK-acc |
| N4–N6 | c.7280802292 cited with its time; CK-0 is the owner's act; H-ACC (b) folded into the R7 test |
| N7–N9 | Combination named (H-BW + H-DEC); consumers named by Main line; C-XOR renamed to m hidden bits, record length n+1 |
| N10, N11 | E3-ADJ hits scored; corrections of recorded errors allowed, with evidence |
| Cuts | A1-EQUIV, C-TOG and C-CAP dropped; CIRC-A1 and CIRC-E3 merged into §4; H-OBND merged |

## 7. Not determined

- The coordinator's stage checkpoints beyond CK-0 to CK-5 (OQ-1).
- Whether any tentative prediction passes the non-restatement test. This is decided at CK-1.
- Any #1009 content beyond its two named carriers; it stays open.
- The writer and the result reviewer.
