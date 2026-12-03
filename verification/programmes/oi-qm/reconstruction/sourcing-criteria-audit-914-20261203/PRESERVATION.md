# Sourcing-criteria audit (#914): preservation note (AGENTS.md §A.46 item 8)

## 1. Record and scope

The directory holds the accepted plan (`PLAN.md`), its plan and result reviews (`PLAN-REVIEW.md`),
the combined result (`RESULT.md`) and the three stage working files it was assembled from
(`STAGE1-RESULT.md`, `STAGE2-INVENTORY.md`, `STAGE2-RESULT.md`).

Result. On Main's §3.2 rule, acquisition, transfer and storage of information are established at
the level of realizable operations by exact algebra, and a 24-tick delayed retrieval composes with
them in the narrow sense on the transversely uniform sector (a new paper derivation, re-derived in
review). Information persistence is not established for observer records: no result on `main` shows
an executing read into a held record with a stated delay and fidelity, and global recoverability
under reversibility neither suffices nor is needed for it. Stage 2 inventories 29 measurement-sourcing
criteria and maps 26 claims; ten criteria are proposed for restatement at the operational level.
Part III maps these findings onto the owner's two proposed splits as proposals.

Scope. Paper-only (reading and `git grep`) at the census commit, whose tree is `D` =
`0907679d79ab0dea95e8c17fb87e4632b206ce94` plus PLAN.md. The search was closed under the owner's
option B; no inventory-complete claim is made. No criterion or sourcing status changes; physical
measurement sourcing remains NOT PASSED.

## 2. Verification status

- Kernel-checked: the two directions of the finite-horizon equivalence, each against its cited
  kernel witness, as confirmed in the result review; nothing else.
- Exact algebra and paper derivations checked in independent review: Stage 1 links 1-4 and the
  composition (§I.2), re-derived; the two directions of §I.3 item 3; spot checks of SC-02, SC-03,
  SC-05, SC-08, SC-09 and SC-24 to SC-28 against their sites.
- Reading-only: of the 25 criteria with dependent claims, one verdict is traced (SC-02), two are
  traced in part (SC-03, SC-08) and 22 rest on the writer's reading of open targets (§II.5a). The
  classification is not established as a whole.
- Unchecked external citations: none used.

Plan review: four rounds (`184fb51f`, `4c32aef9`, `f2298da4` revise; `4ad5cd53` accept), accepted
PLAN.md SHA-256 `7c78fdf94fab67ada110ff18f7229326fd9679088a9ca6c4212805fa99a695b1`. Result review:
`d92669e0` revise, `57cc739e` accept; the reviewer confirmed every owner quotation against the
records. The reviews are evidence of review, not independent mathematical verification, and
preservation establishes no claim (§A.46 items 1 and 8).

## 3. Remediation plan

This plan authorizes no work (§A.46 item 4); each obligation remains open until resolved.

| Gap | Current evidence level | Missing verification | Issue | Resolved by |
|---|---|---|---|---|
| Five named search gaps (§II.8 items 1-5): round-6 vocabulary; 650 N1-not-N2 lines; about 29,350 stem lines outside N1; nine orphans; Q-C2-1/2 off `main` | search closed under option B | reading of the unread material | #914 | a further search round, or the owner's option-B closure standing with the gaps named |
| Ten items that cannot be closed from `main` (nine orphans and Q-C2-1/2) | no defining site on `main` | defining sites | #914 | landing each defining site, or an owner decision retiring the gate |
| 22 reading-only verdicts (and the reading-only parts of SC-03, SC-08) | writer's reading of open targets | traced claims on `main` | #914 | for each type (4) proposal, the deciding traced claim of §II.5a |
| Observer-record persistence (§I.6 item 2) | links 1-3 exact; composition narrow-sense | an executing read into a held record with stated delay and fidelity | #914 | an owner-authorized investigation |
| Part III proposals (splits, four assessments, prerequisites) | proposals | owner decision | #914 | a recorded owner decision |
| #1736 characterization (§4 below) | off `main`, not quoted | support on `main` | #914 | before merge: quote the lines used or narrow the claim |

## 4. Off-`main` reference trace (§A.42 item 8)

Checked with `git merge-base --is-ancestor` against `origin/main` = `0907679d`. Commits on this
branch become reachable from `main` only if the pull request lands with its history.

| Reference | Claim it is attached to | Class |
|---|---|---|
| `4ad5cd53` (accepted plan, census commit) | census results | support on `main`: tree = `D` plus PLAN.md (`git diff --name-only`); the id is provenance |
| `184fb51f`, `4c32aef9`, `f2298da4`, `d92669e0`, `57cc739e` | review rounds | provenance; accepted texts are the files landing, SHA-256 matched |
| #914 comments 7368335270, 7368510135, 7368590789 (time corrected at 7368594015), 7368655666, 7367614223; #1147 comment 6894144708; #1169 comment 6894115930; #866 comment 6649267203 | authority and scope, Q2 table, record properties, Q-A target, IR, SC-10 to SC-12, i15 | support on `main` through verbatim quotation with author and time; spot-checked against the comments |
| #914 comments 7370262762, 7367335921, 7368650338 | search closure and split phrases; writer designation; context | provenance; the split phrases Part III maps are quoted verbatim |
| #914 c.6941836991, #1169 c.6854241002, #914 c.6566997020, #866 c.6944522254, c.6665278924 | criterion wording | support on `main`: quoted in the cited files on `main` |
| #866 c.6718471099, c.6968318250; #914 comment 7354364964; #1049, #1064, #1278, #1358, #1363, #1377, #1721, #885 | adopter, home or label cells; inventory starting points | provenance |
| #914 Issue body, O-INS row | i15 prerequisite edges | support on `main` through the quotation with its read time |
| `4cd01c5c`, `PLAN.md` L99, L135, L223 | SC-13 inventory and verdict | support on `main` through verbatim quotation, checked at `4cd01c5c` |
| `4cd01c5c`, `RESULT.md` L7, L109-116 | PLAN.md §6 disclosure 5 (no verdict uses it) | support on `main` through the quotation below |
| `4cd01c5c`, `PLAN.md` §4, `02-NATIVE-SOURCING-PLAN.md` | inventory starting point | provenance; no further wording enters a verdict |
| `0e86fe47` (#1741 R14, Part IV) | agreement with §I.3 item 3 | provenance; §I.3 item 3 rests on its own derivation. If #1743 lands with its history, `0e86fe47` is reachable from `main` and the R14 row and plan L126, L130 are identical at `21847739`, where #1741's result review is accepted; otherwise it stays off `main` |
| `820519cf` (Q-C2-1/2 drafts) | named gap §II.8 item 5 | provenance; not read, no verdict |
| `research/probability-selection-914-20261202` (#1736 plan) | §I.6 item 3, §II.7 item 1, §III.4 item 4: #1736's accepted plan tests single-carrier persistence and supplies neither an executing read into a held record nor an observer-record delay and fidelity | support off `main`: a gap |
| #1735, #1736 holds; #914 comment 7370685285 (this file) | holds; authority for this note | provenance |

Disclosure 5 content, `research/native-readiness-producer-914-20261202` at `4cd01c5c`,
`verification/programmes/oi-qm/reconstruction/native-readiness-producer-914-20261202/RESULT.md`
L7 and L109-116, verbatim:

> **Outcome: POSITIVE, scoped.** Classed *relocation* under #1147 Q8. First unsupported link: **L6**, the physical source of the seed and the quiet region (UNSOURCED).
>
> | L1 generation | supported at all three levels |
> | L2 synchronization | supported (up to three copies, one per axis, same tick) |
> | L3 replenishment | supported (same seed at every dyadic tick) |
> | L4 persistence through \(\tau_P\) | supported |
> | L5 readiness ledger | supported (§6) |
> | **L6** physical source of seed and quiet region | **first unsupported link: UNSOURCED** |
> | L7 clock access to the copy tick, admitted local reads | not evaluated |
> | L8 setting control | bounded by OA-1 under a linear update |

Remaining gap. The #1736 characterization rests on the record-stability plan on that branch
(`02-RECORD-STABILITY-PLAN.md`, accepted at `e0d20408`, recorded at `38b188ad`), which no file here
quotes. Its goal link (L27-31 at `38b188ad`) concerns how long a copied record "stays readable by
native bounded reads, under stated horizons, error rates and later operations"; whether that
supports "supplies neither … an observer-record delay and fidelity" is for the writer to decide. The
gap closes before merge by landing the lines the claim uses, or by narrowing the claim.

## 5. Rationale for preservation

The record is a substantive, nonredundant scoped result: the information-persistence finding, the
criterion inventory with its claim map, and the named gaps, which later owner decisions on the
measurement-sourcing criteria and on native sourcing and record stability require. Preparation is
authorized by owner `amaybaum`, given shortly before 2026-12-03T07:10Z and recorded at #914 comment
7370685285 (posted 2026-12-03T07:10:44Z): "Add the required preservation notes, remediation plans
and off-main reference traces under §A.46 item 8. Reuse existing verification and independent
reviews. Minimize additional procedural complexity." The same record states: "No new
investigations, manuscript changes, posit-ledger changes or merges are authorized yet." and
"Physical measurement sourcing remains NOT PASSED." Merge needs separate owner approval (§A.50
item 1).

## 6. Provenance

Accepted head `002887780b981f27665dd7a7324e18946c92d5d8`. RESULT.md SHA-256
`e1906cbf7fdb8c30bb0e040603d00af6a7fa08b1245bc27ee6aecaff2f3c6167`; PLAN-REVIEW.md SHA-256
`e2ed04b81bb453b62e21808443136df729496eb75d4dbbac1593401af645433b`.
