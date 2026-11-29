# Independent review: #1468 regression audit, re-check at H = `feca0cd4`

Reviewer: independent, non-author. Read-only. No push, commit, PR, comment, CI run or GitHub write. No clone and no
worktree: every input was read with `git show` from the existing object store, and the tools ran from scratch copies
with `GIT_DIR` set to that object store. Free disk stayed above 1.3 GB throughout.

Authority: owner decision G1, #1477 comment 7243278198, item 5 ("the #1468 re-check at H"). Definition: route
assessment `9faa6549:evidence/reviews-20261128/route-assessment.md`. Its D7 and G8 define the re-check as
`REG:…/final-h/recheck.sh` per `final-h/RUNBOOK.md`, with "exit 0 or a reviewed READ", and the report reviewed.

## Verdict: PASS-WITH-NOTES

- `recheck.sh` at H on the 402-record re-cut list exits **0, CLEAN**.
  - 302 manuscript edits, 302 applied, 0 not applicable.
  - Token loss is exactly the baseline's three tokens.
  - 0 edits touch a prediction or status table row.
  - The drift `d7794dc9..H` is empty.
  - `site_edits` is empty, so `h_independent` is true.
- RUNBOOK §3 also requires, for every CLEAN, a §3.1 reading of each added, changed and removed edit against the
  REPORT §§4–6 site lists by file and line. I did that reading below. No listed edit lies at a §§4–6 site, and none
  is a finding under PLAN §3.
- Supplementary control, not required by the RUNBOOK. I ran the integrated `baseline.py --compare-tree` of the
  after-tree at H against the pin. It finds the same three changed table rows as REPORT §2, and no value-changed
  entry loses a token.
- None of the 19 corpus-or-ledgered merges since `53c6601a` introduces a regression of the kind the audit covers.
- The notes (§5) are about records and timing. None changes the verdict. None needs a new owner decision, except
  that N2 depends on the already-authorized, not yet drafted, delta-review edits.

## 1. Inputs (exact objects)

| Input | Object | Check |
|---|---|---|
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` | `origin/main` is still H (`git ls-remote`) |
| Audit tools | `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa`: `delta.py`, `final-h/{drift,evaluate}.py`, `final-h/recheck.sh`; `baseline.py`, `snapshot.json`, `PREREG.md` from `a1exit-regression-20261121/` | `baseline.py check` PASS, sha256 `2db7832d…88c8` (= REPORT §1) |
| `PREV_EDITS` | `4c79be64:…/a1exit-deletion-20261121/edits.json` | sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1` (= RUNBOOK §1) |
| `edits_check.py` | Q1-corrected copy, `4e4b0f6a:…/a1exit-amendment-prep-20261128/g1/checkers/edits_check.py` (blob `bd17ff41`) | sha256 `14016ba3…cf7a`, equal to the probe pin in `g1/checkers/runs-at-h.json`. The diff is data only, and `variant()` is unchanged |
| Re-cut list (402) | P's 401 records and the O-13 records D402–D412 (`27370bb3:…/diffs-r5/new-edit-records-D402-D412.json`, the source `recut.py` reads), with `4e4b0f6a:…/g1/stale-edit-records.json` (blob `d5bcaba6`) applied: 10 withdrawn (D184 D185 D255 D256 D404–D409), 7 re-cut (`old`/`new` set to `old_H`/`new_H`, plus a `revised` field) | For each of the 17 records, P's `old`/`new` sha256 was checked against `old_P_sha256`/`new_P_sha256`: all equal. 402 ids, all distinct. File sha256 `b4daba22f44813d1f2582eb63309813872e09b0a9238d700bda4a0de2283aac9`. Content digest of sorted `(id, file, old, new)`: `a5c287c50e7163a2d5d66d7b573b314c7adcf6acd5abd46e2b802b3b0807bd7d` |

The amended plan head does not exist yet: §32 is a draft, and its `edits.json` pin is PENDING until D2. So `PLAN_DIR`
here is a reconstruction of what G1 item 4 states. Its bytes differ from the probe's `edits.json` (`b68ebe51…`), whose
field order and `revised` text are not recorded. See N1.

## 2. Results at H (structured outputs; exit status decides, §A.44)

`sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT` → **exit 0**.
`recheck.json` sha256 `ca9c4bf3e8522fed65376bfa7fb74b6f5ea3171038335f6e5edb4438974f633b`;
`delta.json` `1b0d4980…d9f2`; `drift.json` `7c8890df…0f`.

```
outcome CLEAN; not_applicable []; token_loss_as_baseline true; prediction_or_status_rows []
drift_nonempty false (drift-stat.txt empty, 0 files); site_edits []; h_independent true
read.added   D402 D403 D410 D411 D412
read.removed D184 D185 D255 D256
read.changed D366 D369 [old,revised]; D375 D376 D385 D386 [new,old,revised]
read.reason_only []; number_or_table_edits_among_them D402 D410 D412
```

From `delta.out`:

- `tokens lost in total: 3`: `Substratum.md {'4':1}`, `glossary.md {'10^122':1}`, `FULL.md {'10^122':1}`. These
  are exactly the three of REPORT §2.
- The edit lines are REPORT §2's ten (D022, D026, D068, D120, D121, D232, D235, D236, D363, D364) plus D402, D410 and
  D412, all at SM:1394 with `table None`. This matches the RUNBOOK §5 expectation exactly.

**Integrated control** (`baseline.py --compare-tree` on `delta.py --tree-out` at H; `integrated-H.json` sha256
`6402310d…f28f0f`).

- Summary: `deleted 65 (58 flagged), label changed 249, moved 1089, removed 18, text changed 56, unaccounted 90
  (84 flagged), unchanged 2761, value changed+label changed 21`.
- Changed C-TAB rows: exactly M:742 (→748 at H, status, "label changed"), Str:320 (D068) and Str:1224. These are
  REPORT §2's three. No prediction-class table row changes.
- Removed entries: 18, against REPORT's 16.
  - The two extra are ch19:212 and FULL:5282, both C-LEDGER/C-SITEMAP: the #1591 rewrite that made D184/D185
    redundant.
  - Sub:92 is still the only C-PROSE removal.
- Value-changed entries: 21, against REPORT's 16. All 21 only gain tokens; none loses one.
  - The five extra are SM:1394 (O-13 edits), FULL:2451 and ch09:36 (#1591, "Chapters 5–6"), and M:714 and SM:14
    (#1606, the "$\leq n^3$ bound" citation).

## 3. Per-item table

"Holds" means the item is re-established at H for the retirement as reconciled there.

| # | REPORT item | At H | Evidence at H | Owner decision? |
|---|---|---|---|---|
| 1 | Verdict: no prediction or empirical comparison weakened, strengthened or altered without justification | **Holds** for the 402-record list | §2. CLEAN; 0 table rows; 3 tokens; integrated control unchanged in its table rows | no |
| 2 | §2 Layer R numbers (3 tokens, 0 prediction/status rows) | **Holds** | `delta.out` above | no |
| 3 | §2 "Layer R at `main`: 291 applied, 10 not applicable" | **Resolved**. 302/302 apply at H. The 10 P records and 7 O-13 records are disposed by G1 item 4 | `not_applicable []` | no (G1 item 4 is the decision) |
| 4 | §3.1 M:742 CP-indivisibility row | **Holds**. Line is M:746 at H, M:748 after | H:746 `\| CP-indivisibility of $\{\Phi_t\}$ \| Proved for the hidden-prior (diagonal-preserving) channel family on finite or measurable hidden carrie…` | no |
| 5 | §3.1 Str:1224 | **Holds** | H:1224 `\| OI \| Yes (represented) \| Yes \| C4 memory; indivisible at recurrence scale on a finite representative \| $SU(3)\times SU(2)\times U(1)$ \|` | no |
| 6 | §3.1 Str:320 (D068) | **Holds**. D068 still applies once | H:320 `\| A1 (finiteness) \| Fails in continuum and standard temporal lattice BFSS \| …`; `edit D068 … table other` | no |
| 7 | §3.1 Sub:92 E3 bound (D232) | **Holds** | After-tree Sub:268 `$\|\mathcal C_V\times\mathcal C_B\|\le e^{S_\partial}$, with $S_\partial=A/4$ in Planck units`; "interpretive premise of A1" occurs 0 times after | no |
| 8 | §3.1 $10^{122}$ (D235/D236) | **Holds** | Same two lost tokens as REPORT | no |
| 9 | §3.1 Theorem 23 (D022, D120, D121, D026), Theorem 24(iii) (D363, D364) | **Holds**. Unchanged records, same edit lines | `delta.out` | no |
| 10 | §3.1 Theorem conditions SM:543, Sub:266 | **Holds**. Both are value-changed with gains only in the integrated control | `integrated-H.json` | no |
| 11 | §3.1 X-63 observer-selection sites | **Holds**. C-OBS entries are "text/label changed" with no token change | `integrated-H.json` (12 C-OBS entries, 0 lost) | no |
| 12 | §3.1 Calibration chain X-70–X-72 (GR:58, GR:88, ch07:42, FULL:1907, Sub:157) | **Holds**, plus one new item, D403 (row 17) | After-tree GR:58 `For a finite total system, restrict it to a conserved energy shell`; H-count "that the total system is finite and that …"; GR:540 `Each formula uses the conditions of its derivation`, GR:551 `The conditional horizon calibration` | no (O-13 adopted D403) |
| 13 | §3.2 renamings change no prediction | **Holds** (H-independent: drift empty, `site_edits` empty) | §2 | no |
| 14 | §4 X-48 sites and reading; observation on M:362 and M:784 | **Holds**. No listed edit touches them; quotes match at H (§4) | §4 | no (observation already listed in §7 for the owner) |
| 15 | §5 X-47 dependence table; SM:1140 and SM:801 wording | **Holds**. No listed edit touches them | §4 | no |
| 16 | §6 R1 and C1 premises | **Holds** | §4 | no |
| 17 | New, added: D403 (SM:1394, row X-70) | **changed, justified**. It names H-count, "which includes finiteness of the total system and a conserved energy shell", and H-slope's further conditions. It adds conditions and changes no value. ħ and the 1/4 stay "consistency relations" | O-13 adoption (#1169 c.7132479512); new bytes keep the adopted sha256 (G1 §32 step 2) | no |
| 18 | New, added: D402 re-cut, option (a) (SM:1394) | **changed, justified**. "they hold for every bijection satisfying the assumptions …" → "… it is not established whether the entries require finiteness of the substratum …". This states a scope as open. $1/\alpha_0 = 23.25$ is unchanged. Not PLAN finding 3: no entry is left unconditional on A1. Tokens 3 and 1 gained: "$d = 3$", "Lemma 1c" | G1 item 4 option (a); `new_unchanged: true` against O-13 | no |
| 19 | New, added: D410, D411, D412 (SM:1394) | **changed, justified**. Added hypotheses (H-spin', Theorems 9–10 and 15, Proposition 14a). The multiplicities (3, 2, 1) are kept, and the gained tokens are theorem and group indices | O-13 adoption | no |
| 20 | Changed: D366, D369 (`old` only) | **changed, justified**. `new` is byte-unchanged; `old` follows #1607's removal of "finite" | `stale-edit-records.json` reasons; G1 item 4 | no |
| 21 | Changed: D375, D376, D385, D386 (`old`, `new`) | **changed, justified**. "finite" before "decoupled enlargement" is dropped from `new`, keeping #1607's Theorem 24(iii) "any cardinality". "of a finite $\mathcal{C}_H$" (F4) is kept. No number, not in a table | as row 20 | no |
| 22 | Removed: D184, D185 (ch19:212), D255, D256 (ch09:104) | **Resolved**. #1591 rewrote both sites, and the A1 pointer they removed is gone at H. Neither site is a §§4–6 site | H ch19:212 "classical probability — constrain the class." (= D184 `new`); `old_P_count_H` 0 | no (G1 item 4) |
| 23 | Regressions from the 19 merges `53c6601a..H` | **None of the audit's kind** (§3.1 below) | `drift-O-H.json` sha256 `f6dd05a8…a9c` | no |

### 3.1 The merges since `53c6601a`

- 49 first-parent commits are on `53c6601a..H`. 19 of them change `papers/`, `book/` or a ledgered path
  (`RECONCILIATION-H.md` §1).
- 47 of the 49 are at or before `d7794dc9`. The other two are #1633 (`9be526b6`, `AGENTS.md` only) and #1635 (H,
  three files under `verification/programmes/`). So the corpus at `d7794dc9` equals the corpus at H.
- `drift.py 53c6601a H` lists 16 files changed. 0 tokens are lost and no table line changes.
  - Gains: FULL and ch09 `{'5':2,'6':2}` (#1591, "Chapters 5–6"); Main `{'3':2}` and SM `{'3':1}` (#1606, the
    "$\leq n^3$" bound restated as the source's own result); Computation `{'5':1}` (a citation "[5, §4, Theorem 24]").
  - These are reference numerals. None is a prediction or comparison value.
- The CLPW wording changes in Main and SM ("type II$_1$", "renormalized entropy … up to an additive constant") correct
  how an external result is described. They are not OI predictions or empirical comparisons. They gain tokens only.
- The ledgered non-corpus changes are `AGENTS.md`, `edge_rigidity_probe.py` and PDFs. They carry no prediction.
- SM:1394's scope sentence was changed on `main` by #1589. D402's re-cut now governs it (row 18).

## 4. Exact quotes at H (lines at H; the after-tree line where marked)

- **M:362**: "…forces any literal continuum-QM endpoint beyond one fixed finite carrier into a compatible
  closure/limit… which the classical-dimension obstruction places beyond any fixed finite carrier…"
- **M:568**: "*Proposition (finite-substratum operational obstruction — classical-dimension form).* Fix one
  realization: a substratum of $N < \infty$ ontic configurations…"
- **M:572**: "What no fixed finite carrier can do is reproduce the entire exact continuum operational theory of even a
  qubit…"
- **M:592**: "no fixed finite realization can reproduce the full prepare-and-measure theory of even one qubit exactly"
- **M:610**: "The exact continuum theory stays unreachable at any fixed stage (the classical-dimension Proposition)."
- **M:784**: "A single fixed finite carrier cannot equal the full continuum operational theory at all precisions, but
  the framework does not require an ontically infinite carrier; the continuum is the mathematical idealization of its
  finite-resolution physical description."
- **Sub:533**: "the exact continuum theory at any fixed finite carrier is excluded by the classical-dimension
  obstruction"
- **ch04:146**: "The exact continuum theory at any fixed finite carrier is excluded by the classical-dimension
  obstruction ([Main §3.4])."
- **Introduction:135**: "A fixed finite world with $N$ configurations can prepare at most $N$ distinguishable
  underlying states…"
- **appA:85**: "| 16 | $m_b/m_\tau$ | $4.28/Z_S(\lambda g_0^2) = 2.361$ | L | 2(a) | 0.4% (0.5$\sigma$ at L=32) |
  Ch 6 §6.6 |"
- **SM:1267**: "finite-volume systematics are not exhaustively quantified"
- **SM:645**: "the T-violation of the visible transition counts is exactly zero for $L = 4, 6$, $q = 2, 3, 5$ and all
  $n = 1, \dots, 12$."
- **SM:1140**: "At $m = 0.10$: $Z_S$ converges from $1.70$ ($L{=}16$) to $1.92$ ($L{=}32$) to $1.94$ ($L{=}64$)."
- **SM:801**: "…all lattice volumes ($L = 2$–$8$)… The fermion determinant cannot sustain weak coupling against the
  gauge field entropy."
- **Posit ledger (iv)**, M:736 at H and M:738 in the after-tree: "a maximal-entropy principle ("the maximal-entropy
  invariant measure compatible with the observer's records") on a finite representative — a standard but substantive
  epistemic postulate, not derived"
- **SM:809**: "The near-identity claim is therefore a conjecture about the correct map, not a derived property of the
  natural candidate"
- **SM:811**: "That the realized bijection samples the on-shell measure is the stationary-law hypothesis of §4.2, which
  is open"
- **GR:58** at H: "Under A1, restrict the finite total system to a conserved energy shell… **H-count** — that the
  total system is finite (A1) and that…"
- **GR:58** in the after-tree: "For a finite total system, restrict it to a conserved energy shell… that the total
  system is finite and that…"
- **SM:1394** at H: "— they hold for every bijection satisfying the assumptions of the local spatial and gauge
  construction (§2.3)… consistency relations conditional on H-slope ([GR §3.2, §4–§5])."
- **SM:1394** in the after-tree: "— they rest on the local spatial/gauge construction of §2.3 and on cubic-group
  representation theory, each entry under the further conditions of the theorems cited for it; it is not established
  whether the entries require finiteness of the substratum; … conditional on H-count, which includes finiteness of the
  total system and a conserved energy shell, and on H-slope on identified transitions, … ([GR §2.3, §3.2, §4–§5,
  §8.5])."

## 5. Notes

**N1. The run uses a reconstruction of the amended list, not a committed plan head.** No owner decision is needed.

- RUNBOOK §1 requires `PLAN_DIR` at the amended plan's head. That head is not yet written: the §32 `edits.json` pin is
  PENDING until D2.
- This CLEAN therefore attests the list that G1 item 4 states. It does not attest a committed file.
- Before F, do one of the following:
  - re-run `recheck.sh` with the committed plan directory; or
  - show that its `(id, file, old, new)` content digest, computed as in §1, equals
    `a5c287c5…bd7d`, and that its `edits_check.py` sha256 is `14016ba3…cf7a`.
- Any other difference reopens the re-check.

**N2. The newly authorized, undrafted delta-review edits will reopen the re-check.** No new owner decision is needed:
they are already authorized. They will be added or changed edits, so each needs a §3.1 row and `recheck.sh` must run
again after they are drafted.

- **SM:1400, SM:1402 and SM:1406, and Juno:243 ("Hold for every bijection").** These are the Layer 0, Layer 1 and
  Layer 2(a) prediction lists. They carry prediction values: TBM $\sin^2\theta_{12}=1/3$, $\lambda^2=1/(2\pi^2)$,
  $A=\sqrt{2/3}$ (Juno: $A^2=2/3$), $\theta_0=2/9$, $\sin^2\theta_{13}=(4/9)\lambda^2$, $\lambda(M_{\rm Pl})=0$.
  - None of these lines is a table row.
  - A splice that rewords a span holding these numbers would change the token count, and the re-check would return
    READ.
  - They bear on REPORT items 1 and 2 and PLAN findings 1–2: the status of a prediction's scope, not its value.
  - Juno.md is in scope (`papers/*.md`).
- **The H-slope-only sites for ħ and the 1/4.** At H these are, for example: GR:28, GR:318; ch06:14 = FULL:1525;
  glossary:17 and :73 = FULL:6510 and :6566; ch09:88 and :92 = FULL:2503 and :2507; appA:117 (prose, not a table row);
  ch02:110 = FULL:740; ch07:104 = FULL:1969.
  - They bear on REPORT §3.1's calibration-chain row (X-70–X-72) and on D403 (row 17).
  - If an edit touches appA:117's paragraph, or any status-table cell, `prediction_or_status_rows` must be read.
- **D251/D252 re-cut** (ch18:40 and its FULL mirror, row X-82, recurrence). These lie outside REPORT §§4–6 and carry
  no number. They need a "changed" row only.
- None of the four groups lies at a REPORT §§4–6 site, except that GR:28, GR:318 and SM:1394 neighbour §6's C1
  reading. That reading should be re-read if their H-count wording changes.

**N3. The writer's delta note is still owed.** No owner decision is needed.

- RUNBOOK §3 asks for "one §3.1 row each, in a short delta note" for the 15 listed edits.
- Rows 17–22 above are my independent classification. They do not replace the writer's record.
- REPORT's verdict sentence and §7 should then say "302 edits at H" in place of "291 … the remaining 10", once the
  delta note is written. That is §A.27-style forward correction, inside #1468's own records.

**N4. Line and PR references in REPORT and PLAN.** Editorial. No owner decision is needed.

- "M:738 at `main`" (§6) is the after-tree line. At H (= `d7794dc9`'s corpus) the line is M:736.
- "M:742" (§3.1) is the pin/integrated-report line. At H the line is M:746.
- PLAN §1 and REPORT §§1 and 7 name the post-`53c6601a` changes as "#979, #924, #1558/#1560, #1588". These are
  mostly Issue numbers. The merges are #1560, #1580 and #1582, #1589, #1591, #1606 and #1607, and
  `stale-edit-records.json` attributes the stale sites to #1591 and #1607.
- The statement "None is an A1-exit change" is acceptable for the token and table claim it supports, which holds
  (0 tokens lost, 0 table lines changed). But #1589 and #1591 do touch A1-adjacent wording ("six structural
  properties"). That wording is now handled by D402 and the D184/D255 withdrawals.

**N5. Off-`main` support.** For the landing, under §A.42 item 8. No owner decision is needed.

- The inputs that are off `main` are:
  - `4c79be64` and `4e4b0f6a` (the plan and the amendment prep);
  - `27370bb3` (the O-13 records);
  - `a9d827a7` (the audit tools).
- This review rests on all four. Each gap closes when the plan record and the audit branch land, as REPORT §9 and
  RUNBOOK §7 already state.

## 6. What was not done

- I did not redo the scientific delta review, and I do not repeat its findings.
- I did not re-run the Layer S `--compare 53c6601a`. It is H-independent, and REPORT's figure was reproduced by
  the review of `b05c918c`.
- I started a Layer S `--compare` at H and stopped it as unnecessary: the integrated control covers it.
- I edited no audit record.

Working files, all scratch, in `<workspace>/rv-1468/`:

- `out/` holds `recheck.json`, `delta.json`, `delta.out`, `drift.json`, `drift.out`, `drift-stat.txt`,
  `drift-O-H.json` and `integrated-H.json`;
- `plan/edits.json` is the reconstructed 402-record list;
- `in/build.py` builds it.
