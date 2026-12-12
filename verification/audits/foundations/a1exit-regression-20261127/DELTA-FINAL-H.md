# #1468 regression audit: writer's delta note at the final H

**Standing.** This is the writer's delta note that REPORT §8 step 3 and `final-h/RUNBOOK.md` §3 of this audit require
at the final H. It gives the §8 mechanical results at H and one §3.1 row for each edit that the final edit list adds,
changes or withdraws relative to the list the audit read. It rests on objects on `main` at
`7552ec9f9ffc4b75ce78a6b15359e97fb1e244fc`: H, the final edit list and its checker, the earlier list at `4c79be64`, the
§8 re-check outputs preserved under `verification/audits/foundations/a1exit-evidence-20261130/scientific-final-e5fa0b46/r1468/`,
and the final scientific review beside them; and on `PLAN.md` §3 and `REPORT.md` §§3–8 of this directory. No audit tool
was re-run for this note, and no part of the audit is repeated. `REPORT.md`, `PLAN.md` and `final-h/RUNBOOK.md` are not
edited.

Owner decision (`amaybaum`, 2026-12-12, coordinating session): "Approve the delta note; #1631 supersedes #1483". This
audit (#1631) therefore supersedes the preregistration of PR #1483, which is closed without merge; its branch
`research/a1exit-regression-compare-20261121`, head `fb524cacf56d41809405bbe1752617050e141b7b`, is retained as
provenance. The bound set by the owner (`amaybaum`, 2026-12-12, coordinating session) applies: "Do not restore the retired
ledger-coverage tooling, repeat the entire regression audit or execute the original §8 runbook without further
approval."

**Status.** Writer's record. Non-author review: ACCEPT WITH NITS of this note at sha256
`e871ae7b3a47cccad3c09dd99c65b0ce970458cab4ec26d3df516d56adc5a9a1`, after a first review that asked for revision;
`reviews/delta-note-review.md`. Its four wording nits are applied in this text. Accountable Issue: #1468 (§A.46 item 4).

**Goal link (§A.47).** A1 retirement (#1477, #1169), through #1468: decides whether the edit-list changes between the
list the audit read and the final list weaken, strengthen or alter any physical prediction or empirical comparison
without explicit justification (owner requirement 6, #1169 comment 7048255658).

## 1. Inputs

| Input | Identity | Reachable from `main` |
|---|---|---|
| Final H | `feca0cd4368d8845ea9570f77844df19098b81d8`. Owner decision G1, #1477 comment 7243278198 (`amaybaum`, 2026-11-28T17:46:36Z), item 2: "H = `feca0cd4368d8845ea9570f77844df19098b81d8`, subject to a check before the amendment that it includes all landed scientific corrections and that no unresolved invalidating finding stands against it"; items 1, 4 and 5 fix the route, the stale-edit dispositions and "the #1468 re-check at H" | yes; on `main`'s first-parent chain |
| Final edit list | `verification/audits/foundations/a1exit-deletion-20261121/edits.json`, blob `911bab3b99fd74aaf17b23af4ee5d3925d71961b`, sha256 `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc`; 477 records, 377 of them manuscript edits (`papers/*.md`, `book/*.md`); `drafting_base` = H; `retired_ids` empty. The same bytes are at plan F `f0fc684e19319f1ed8a725c84d2d7cc415f97fbd` and at the execution commit X `5968531f157f33455dbf3ea419f2c94e839cd2ea` (a single-parent child of H) | yes |
| Checker (application rule) | `…/a1exit-deletion-20261121/edits_check.py`, sha256 `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f`; the same bytes at F and X | yes |
| Plan pins | `…/a1exit-deletion-20261121/PREREG.md` §32.10 "Record pins": `edits.json` `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc`, `edits_check.py` `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f` | yes |
| Earlier list (the list the audit read) | `…/a1exit-deletion-20261121/edits.json` at `4c79be642ca631573f06b444903be75ec4f5e2b6` (the frozen plan P of G1; PR #1477's head when the audit read it), blob `ec384fdfbc12937b860e2f226355e8c5d94820a5`, sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1`; 401 records, 301 manuscript edits | yes; `4c79be64` is an ancestor of `main` |
| Audit plan | `PLAN.md` of this directory, committed at `0fa90db1ea4c51cdf38d21d1aa38cd9edbfbeb2c`; §3 is the classification rule applied below | yes; landed through #1631 (merge `7552ec9f9ffc4b75ce78a6b15359e97fb1e244fc`) |
| Audit tools | this directory at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa` (identical at #1631 head `2f87b6db50731c033224a793754be1f74f91872a`): `delta.py` sha256 `801d48d1ceff98c9f507cbd20ddee472aee0d66f40c7a739860d0dbad90b2dda`, `final-h/drift.py` `ec2a750028ee5bc11f1b37c4709181b434e7950f351e4cb722c1f2e05419a980`, `final-h/evaluate.py` `1e2fa77cf03abfae699fcc4e95193c63cb203a21c81d6bac99c89c4ae5e6a529`, `final-h/recheck.sh` `ca53b91edfbe522edb5c1b399b1bb5a28f30f0b574ae09b8775dbdab18f7753c` | yes; landed through #1631 (merge `7552ec9f9ffc4b75ce78a6b15359e97fb1e244fc`) |
| Drafting `main` of the audit | `d7794dc9e43a0c66328747354787a707ed2dae88` (REPORT §1) | yes |

## 2. Mechanical results (REPORT §8 steps 1–2)

The re-check was run by the consolidated final scientific review on `main`,
`verification/audits/foundations/a1exit-evidence-20261130/scientific-final-e5fa0b46/review.md` (FR), §6, line 192:
"Re-run, not inherited: `sh recheck.sh H <F record dir> prev-edits.json <audit dir at a9d827a7> OUT` …
**Exit 0, CLEAN.**" Its structured outputs are on `main` in
`verification/audits/foundations/a1exit-evidence-20261130/scientific-final-e5fa0b46/r1468/`, and the results below are
read from them (§A.44), not from log text:

| File | sha256 | Schema |
|---|---|---|
| `recheck.json` | `8cba0698b53832eb9cd3ca849d745a64fa716f6d8f216c218789be627e0e0d8e` | `a1exit-regression-recheck/2` |
| `delta.json` | `09bce805fc2202381adcd00f258dc909a5cd96b43c372bd8f6dd5160e1111cee` | `a1exit-regression-delta/2` |
| `drift.json` | `7c8890df3c67e58789ea1da1862f60ac980c32375d710d773a0efcda60a28f0f` | `a1exit-regression-drift/1` |

- **R1. Drift (§8 step 1).** `drift.json`: `from` `d7794dc9e43a0c66328747354787a707ed2dae88`, `to` H, `files` `{}`,
  `tokens_lost_total` 0, `table_lines` 0. `recheck.json`: `drift_nonempty` false, `drift_files` `{}`,
  `drift_tokens_lost` 0, `drift_table_lines` 0. `git diff --stat d7794dc9e43a0c66328747354787a707ed2dae88 feca0cd4368d8845ea9570f77844df19098b81d8 -- 'papers/*.md' 'book/*.md'`
  is empty. REPORT's `main` results are therefore the H results for every edit that is unchanged.
- **R2. Binding (§8 step 2).** `delta.json`: `rev` = H; `edits_sha256` = `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc`;
  `edits_check_sha256` = `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f`; `prev_edits_sha256` =
  `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1`. These are the §1 inputs.
- **R3. Applicability.** `delta.json`: `manuscript_edits` 377, `applied` 377, `not_applicable` `[]`; `recheck.json`:
  `not_applicable` `[]`.
- **R4. Number tokens.** `delta.json`: `tokens_lost_total` 3, lost `papers/Substratum.md` `{"4": 1}`,
  `book/glossary.md` `{"10^122": 1}`, `book/The-Incompleteness-of-Observation-FULL.md` `{"10^122": 1}`: the three
  tokens of REPORT §2. Gained: `papers/SM.md` `{"1": 3, "10": 2, "2": 4, "3": 3, "9": 2}`, `papers/Substratum.md`
  `{"1": 3, "2": 3, "3": 1}`, `book/ch02-substratum.md` `{"2": 1}`, FULL `{"2": 1}`. `recheck.json`:
  `token_loss_as_baseline` true, `token_loss_difference` `{}`.
- **R5. Tables.** `delta.json`: `prediction_or_status_rows` 0; `recheck.json`: `prediction_or_status_rows` `[]`.
  `delta.json` `edits` lists every edit whose span number tokens differ or whose line lies in a table (`delta.py`
  lines 78–80): REPORT §2's ten (D022, D026, D068, D120, D121, D232, D235, D236, D363, D364; D068 at
  `papers/Structure.md:320` with table class "other", the Str:320 row of REPORT §3.1) and D402, D410, D412
  (`papers/SM.md:1394`), D414, D415 (`papers/SM.md:1400`), each with table `null`. Every other added or changed record
  has the same number tokens in `old` and `new` and lies outside every table.
- **Read lists.** `recheck.json` `read`: `added` 80, `changed` 12, `removed` 4, `reason_only` `[]`,
  `number_or_table_edits_among_them` D402, D410, D412, D414, D415; `site_edits` `[]`; `h_independent` true;
  `outcome` CLEAN; `why` "only the listed edits are read and classified (PLAN §3)".
- **§8 step 3 rerun condition.** The integrated `baseline.py --compare-tree` run is repeated only if step 2 reports a
  changed table row or a lost token. R5 reports no table row and R4 no lost token beyond the baseline three
  (`token_loss_difference` `{}`), so it is not repeated. RUNBOOK §3's by-file-and-line
  reading of the CLEAN finds one REPORT §5 site (D483, D484); that site is read as READ and §5 is reread (§5 below). No table row, and no lost token beyond the baseline three, is listed there
  either.

**Recipe (§A.42 item 1), not re-run for this note.** From a checkout of `main` that holds this directory, with
`A=verification/audits/foundations`:

```
git show 4c79be642ca631573f06b444903be75ec4f5e2b6:$A/a1exit-deletion-20261121/edits.json > prev-edits.json
sh $A/a1exit-regression-20261127/final-h/recheck.sh feca0cd4368d8845ea9570f77844df19098b81d8 \
   $A/a1exit-deletion-20261121 prev-edits.json $A/a1exit-regression-20261127 OUT
```

Expected: exit status 0; `prev-edits.json` sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1`;
`OUT/recheck.json`, `OUT/delta.json` and `OUT/drift.json` with the field values above. The plan directory on `main`
holds the pinned `edits.json` and `edits_check.py` that the FR run used from F.

## 3. The delta

Against the list at `4c79be64`, compared on every field except `reason` (the change key of `delta.py`), the final list
has:

- **80 added:** D402, D403, D410–D487;
- **4 withdrawn:** D184, D185, D255, D256;
- **12 changed:** D070, D202, D203, D243, D251, D252, D366, D369, D375, D376, D385, D386.

That is 96 items, and they are the sets that `recheck.json` lists. No record differs in `reason` alone. All 96 are
manuscript edits, so the manuscript edits go from 301 to 377 (301 − 4 + 80). D404–D409, O-13 records withdrawn by G1
item 4, are in neither list and are not part of the delta.

**How each row is formed.** Each row is checkable from `main` alone.

- *Location at H*: the file and line at H at which the record's `old` occurs, exactly once for each of the 92 added and
  changed records, with the record's `row` field. For a withdrawn record, the earlier record's site at `53c6601a` and
  the corresponding line at H. "FULL" is `book/The-Incompleteness-of-Observation-FULL.md`.
- *Text*: the record's `old` → `new` verbatim from the `edits.json` on `main`; for a changed record, first the earlier
  record at `4c79be64`, then the final one; for a withdrawn record, the earlier record and the state of its site at H.
  The `old` of D483 and D484 is given in full and the `new` as two insertions; applying the two replacements to `old`
  gives `new` exactly.
- *Kinds*: the PLAN §3 finding kinds that the row's reading addresses: 1, a number, unit or uncertainty of a
  prediction or empirical comparison, or a removed comparison; 2, a status label of a prediction or empirical row;
  3, a result presented as unconditional whose support needed A1; 4, a finite-lattice value as an approximation of
  ℤ^d, or an L → ∞ value as more than numerical evidence.
- *Outcome and basis*: the PLAN §3 class and its basis, taken from the reading cited. The owner decision in brackets is
  the one named in the record's `revised` or `reason` field on `main`, or in the reading cited, with the comment the
  reading cites.
- *Reading*: the non-author reading that classified the row. RA–RE land with this note in `reviews/` of this
  directory, byte-identical to the blobs below, which are held on the branch `tools/a1-evidence-reviews-20261128` at
  `52938705d17c8709b4141d0c2bc1a1b0111643aa` under `evidence/reviews-20261128/`. FR and SD are on `main`.

| Key | File | Records it read | Blob |
|---|---|---|---|
| RA | `regression-recheck-1468-at-feca0cd4.md` (402-record list) | D402, D403, D410–D412; D366, D369, D375, D376, D385, D386; D184, D185, D255, D256 | `cd1c0d4afd29a43290595cdf8d772171139c5dd2` |
| RB | `regression-recheck-1468-final-12ee265f.md` (427 records) | D413–D437; D251, D252 | `c26b44e868bc54d6fc0be1b84cbe7dab786cbb0f` |
| RC | `regression-recheck-1468-final-4620565c.md` (432 records) | D438–D442 | `02ee9c711dcbfd1d6759825b3776118fe0e43d94` |
| RD | `regression-recheck-1468-final-47ab8c0d.md` (471 records) | D443–D481 (D443 in its Q7 wording); D070, D202, D203, D243 | `e2ff7bb51214d51636d05c0ad4f82643ad75c183` |
| RE | `regression-recheck-1468-final-d2c8d803.md` (474 records) | D482–D484 | `48a2ae7a43fa304b49c82261f35f6edfce6b4dc9` |
| FR | `verification/audits/foundations/a1exit-evidence-20261130/scientific-final-e5fa0b46/review.md` on `main` (477 records) | D485–D487 and D443's final wording (§2); the re-check (§6) | on `main` |
| SD | `verification/audits/foundations/a1exit-evidence-20261130/scientific-delta-final-d2c8d803.md` on `main` | D482–D484 (Criterion 3) | on `main` |

Each of RA–RE gives PASS-WITH-NOTES with no PLAN §3 finding. Each row below uses the final bytes. For every row a
review is cited for, the record it read has the final `old` and `new`, except D443, whose `new` was re-cut under Q14
after RD; FR reads the final wording. Field by field, the final list differs from the 474-record list RE read only in D443
(`new`, `reason`, `revised`), in the `part` field of D472, D473, D477, D478, D480 and D481, and in the appended D485–D487;
from the 432-record list RC read, only in D070, D202, D203, D243 (`new`, `revised`, and `reason` for D070 and D243)
and in the 45 records D443–D487; the 427 records of that list other than D438–D442 have the content digest
`d58fabe02be0efd18866ecbac9a51f11fc3a43e96b6172e1662e14f5c6c091d4` that RB and RC record for the list RB read.

## 4. §3.1 rows

### 4.1 Added (80)

| ID | Kind | Location at H (`row`) | Text: `old` → `new` | Kinds | Outcome and basis | Reading |
|---|---|---|---|---|---|---|
| D402 | added | papers/SM.md:1394 (`-`) | "they hold for every bijection satisfying the assumptions of the local spatial and gauge construction (§2.3)." → "they rest on the local spatial/gauge construction of §2.3 and on cubic-group representation theory, each entry under the further conditions of the theorems cited for it; it is not established whether the entries require finiteness of the substratum; this turns in particular on the measure conditions of Lemma 1c or Proposition 4b, the continuum conditions of the $d = 3$ selection (§3.2) and, for $1/\alpha_0$, which is computed from the lattice momentum integral of §6.1 over the whole Brillouin zone, on that integral's counterpart for a finite substratum and on the normalization of the vertex coupling.". Number tokens of the span (delta.json): [] → ["3", "1"], table null | 1, 3 | changed, justified: G1 item 4, option (a); states the scope as open ("it is not established whether the entries require finiteness of the substratum"); $1/\alpha_0 = 23.25$ on the line is unchanged; not finding 3, since no entry is left unconditional on A1; gained tokens 3 and 1 ("$d = 3$", "Lemma 1c") | RA row 18 |
| D403 | added | papers/SM.md:1394 (`X-70`) | "hold for the same class as consistency relations conditional on H-slope ([GR §3.2, §4–§5])" → "hold for the same class as consistency relations conditional on H-count, which includes finiteness of the total system and a conserved energy shell, and on H-slope on identified transitions, H-frame, the H-Hawking horizon and frame conditions, local boost structure and the symmetric detailed-balance rate ratio, with selection of the physical slope an additional condition ([GR §2.3, §3.2, §4–§5, §8.5])" | 1, 3 | changed, justified: names H-count, "which includes finiteness of the total system and a conserved energy shell", and H-slope's further conditions; adds conditions and changes no value; $\hbar$ and the $1/4$ stay "consistency relations" (O-13, #1169 c.7132479512) | RA row 17 |
| D410 | added | papers/SM.md:1394 (`-`) | "three generations (chirality conditional on H-χ', §4.8)" → "three generations (spin-1/2 sectors under H-spin', Theorems 9–10; chirality conditional on H-χ', §4.8; light-spectrum selection, Theorem 10)". Number tokens of the span (delta.json): [] → ["2", "9", "10"], table null | 1, 3 | changed, justified: added hypotheses (H-spin', Theorems 9–10 and 15, Proposition 14a); the multiplicities $(3, 2, 1)$ are kept, and the gained tokens are theorem and group indices (O-13) | RA row 19 |
| D411 | added | papers/SM.md:1394 (`-`) | "unique hypercharges from anomaly cancellation (apart from the exceptional branch $Y_Q=0$)" → "unique hypercharges from anomaly cancellation, given the observed family pattern in the five representations per family, family-universal charges and chirality under H-χ' (Theorem 15; apart from the exceptional branch $Y_Q=0$)" | 1, 3 | changed, justified: added hypotheses (H-spin', Theorems 9–10 and 15, Proposition 14a); the multiplicities $(3, 2, 1)$ are kept, and the gained tokens are theorem and group indices (O-13) | RA row 19 |
| D412 | added | papers/SM.md:1394 (`-`) | "SU(3) × SU(2) × U(1) with multiplicities (3, 2, 1)," → "SU(3) × SU(2) × U(1) with multiplicities (3, 2, 1), whose reduction from the stabilizer U(3) × U(2) × U(1) of Theorem 5 carries the amplitude-scale-gauge and background-independence premises of §4.6, a specified charged matter action and the further physical input of Proposition 14a (§4.9),". Number tokens of the span (delta.json): ["3", "2", "1", "3", "2", "1"] → ["3", "2", "1", "3", "2", "1", "3", "2", "1"], table null | 1, 3 | changed, justified: added hypotheses (H-spin', Theorems 9–10 and 15, Proposition 14a); the multiplicities $(3, 2, 1)$ are kept, and the gained tokens are theorem and group indices (O-13) | RA row 19 |
| D413 | added | papers/SM.md:1400 (`-`) | "consumes none of them. Hold for every bijection." → "consumes none of them. Each entry holds under the further conditions of the theorems cited for it; it is not established whether the entries require finiteness of the substratum." | 1, 3 | changed, justified: an unconditional scope is narrowed to conditional, with the finiteness dependence open; no value changes; cures a finding-3 risk and creates none (Q2, #1477 c.7245310466) | RB row 1 |
| D414 | added | papers/SM.md:1400 (`-`) | "with multiplicities $(3, 2, 1)$," → "with multiplicities $(3, 2, 1)$, whose reduction from the stabilizer $\mathrm{U}(3) \times \mathrm{U}(2) \times \mathrm{U}(1)$ of Theorem 5 carries the amplitude-scale-gauge and background-independence premises of §4.6, a specified charged matter action and the further physical input of Proposition 14a (§4.9),". Number tokens of the span (delta.json): ["3", "2", "1"] → ["3", "2", "1", "3", "2", "1"], table null | 1, 3 | changed, justified: a premise set is added, and the multiplicities $(3, 2, 1)$ are kept (Q2) | RB row 2 |
| D415 | added | papers/SM.md:1400 (`-`) | "three generations (chirality conditional on H-χ' in its sharpened form (the minimal embedding certified vector-like), §4.8)" → "three generations (spin-1/2 sectors under H-spin', Theorems 9–10; chirality conditional on H-χ' in its sharpened form (the minimal embedding certified vector-like), §4.8; light-spectrum selection, Theorem 10)". Number tokens of the span (delta.json): [] → ["2", "9", "10"], table null | 1, 3 | changed, justified: hypotheses are added, and "three generations" is kept (Q2) | RB row 3 |
| D416 | added | papers/SM.md:1400 (`-`) | "anomaly-cancelling hypercharges, Majorana" → "anomaly-cancelling hypercharges, given the observed family pattern in the five representations per family, family-universal charges and chirality under H-χ' (Theorem 15), Majorana" | 1, 3 | changed, justified: hypotheses are added (Q2) | RB row 4 |
| D417 | added | papers/SM.md:1402 (`-`) | "uniqueness constraints. Hold for every bijection." → "uniqueness constraints. They do not depend on which specific $\varphi$ describes our universe; each holds under the further conditions of the derivation cited for it, and it is not established whether they require finiteness of the substratum." | 1, 3 | changed, justified, as D413; all Layer 1 values are kept ($\lambda^2 = 1/(2\pi^2)$, $A = \sqrt{2/3}$, $\theta_0 = C_2/d^2 = 2/9$, $\sin^2\theta_{13} = (4/9)\lambda^2$, $\lambda(M_{\text{Pl}}) = 0$) (Q2) | RB row 5 |
| D418 | added | papers/SM.md:1406 (`-`) | "produces coefficient relations that hold for every bijection." → "produces coefficient relations that do not depend on which specific $\varphi$ describes our universe; it is not established whether they require finiteness of the substratum." | 1, 3 | changed, justified: the class definition changes scope only (Q2) | RB row 6 |
| D419 | added | papers/Juno.md:243 (`-`) | "uniqueness constraints. Hold for every bijection." → "uniqueness constraints. They do not depend on which specific bijection describes our universe; each holds under the further conditions of the derivation cited for it, and it is not established whether they require finiteness of the substratum." | 1, 3 | changed, justified, as D417; λ², A² and sin²θ₁₃ are kept (Q2) | RB row 7 |
| D420 | added | papers/Substratum.md:22 (`X-70`) | "both conditional on H-slope [GR §3.2]" → "both conditional on H-slope [GR §3.2] and the further conditions of [GR §8.5(b)]" | 1, 3 | changed, justified: a condition is added to the $\hbar$ and $1/4$ consistency relations, which keep that status; extends REPORT §3.1's calibration-chain row X-70 as D403 does (Q2) | RB row 8 |
| D421 | added | book/ch02-substratum.md:190 (`X-70`) | "under the infrared detailed-balance condition H-slope." → "under the infrared detailed-balance condition H-slope and the further conditions of [GR §8.5(b)]." | 1, 3 | changed, justified, as D420; the line's $S = A/(4\ell_P^2)$ and $10^{122}$ are kept (Q2) | RB row 9 |
| D422 | added | FULL:820 (`X-70`) | "under the infrared detailed-balance condition H-slope." → "under the infrared detailed-balance condition H-slope and the further conditions of [GR §8.5(b)]." | 1, 3 | as D421 (Q2) | RB row 10 |
| D423 | added | book/glossary.md:17 (`X-70`) | "the horizon calibration of Chapter 7 (conditional on H-slope)" → "the horizon calibration of Chapter 7 (conditional on H-slope and the further conditions of [GR §8.5(b)])" | 1, 3 | changed, justified, as D420 (Q2) | RB row 11 |
| D424 | added | FULL:6510 (`X-70`) | "the horizon calibration of Chapter 7 (conditional on H-slope)" → "the horizon calibration of Chapter 7 (conditional on H-slope and the further conditions of [GR §8.5(b)])" | 1, 3 | as D423 (Q2) | RB row 12 |
| D425 | added | book/glossary.md:73 (`X-70`) | "the discreteness scale, conditional on H-slope, and fixes only" → "the discreteness scale, conditional on H-slope and the further conditions of [GR §8.5(b)], and fixes only" | 1, 3 | changed, justified, as D420; "$\epsilon/\sqrt{\sigma} = 2\,l_p$" is kept (Q2) | RB row 13 |
| D426 | added | FULL:6566 (`X-70`) | "the discreteness scale, conditional on H-slope, and fixes only" → "the discreteness scale, conditional on H-slope and the further conditions of [GR §8.5(b)], and fixes only" | 1, 3 | as D425 (Q2) | RB row 14 |
| D427 | added | papers/Juno.md:244 (`-`) | "substrate operators that hold for every bijection." → "substrate operators that do not depend on which specific bijection describes our universe; it is not established whether they require finiteness of the substratum." | 1, 3 | changed, justified, as D418 (Q3 item 1, #1477 c.7250499138) | RB row 15 |
| D428 | added | book/ch04-methodology.md:28 (`X-70`) | "H-slope enters as a named condition" → "H-slope enters as a named condition, with the further conditions of [GR §8.5(b)]" | 1, 3 | changed, justified, as D420 (Q3 item 2) | RB row 16 |
| D429 | added | FULL:1132 (`X-70`) | "H-slope enters as a named condition" → "H-slope enters as a named condition, with the further conditions of [GR §8.5(b)]" | 1, 3 | as D428 (Q3) | RB row 17 |
| D430 | added | book/ch04-methodology.md:142 (`X-70`) | "H-slope on the horizon reservoir ([GR §3.2])" → "H-slope on the horizon reservoir ([GR §3.2]) and the further conditions of [GR §8.5(b)]" | 1, 3 | changed, justified: a condition is added; "a consistency relation with no direct test" and the GW250114 statement are unchanged; the §4 site ch04:146, four lines on, is byte-unchanged (Q3) | RB row 18 |
| D431 | added | FULL:1246 (`X-70`) | "H-slope on the horizon reservoir ([GR §3.2])" → "H-slope on the horizon reservoir ([GR §3.2]) and the further conditions of [GR §8.5(b)]" | 1, 3 | as D430; FULL:1250 is unchanged (Q3) | RB row 19 |
| D432 | added | book/ch06-matter-content.md:14 (`X-70`) | "conditional on H-slope at the horizon (Chapter 7 §7.3)." → "conditional on H-slope at the horizon (Chapter 7 §7.3) and the further conditions of [GR §8.5(b)]." | 2, 3 | changed, justified: the same line's "Class B-R (retrodiction)" label for the gauge couplings is unchanged; the §5 sites ch06:62, 94, 208 are not touched (Q3) | RB row 20 |
| D433 | added | FULL:1525 (`X-70`) | "conditional on H-slope at the horizon (Chapter 7 §7.3)." → "conditional on H-slope at the horizon (Chapter 7 §7.3) and the further conditions of [GR §8.5(b)]." | 2, 3 | as D432 (Q3) | RB row 21 |
| D434 | added | book/ch07-gravity.md:90 (`X-70`) | "fixed in Section 7.4 under the condition H-slope," → "fixed in Section 7.4 under the condition H-slope and the further conditions of [GR §8.5(b)]," | 1, 3 | changed, justified, as D420; $\epsilon = 2\sqrt{\sigma}\,l_p$ and the coefficient $1/4$ are kept; the calibration-chain sites ch07:42 and FULL:1907 are not touched (Q3) | RB row 22 |
| D435 | added | FULL:1955 (`X-70`) | "fixed in Section 7.4 under the condition H-slope," → "fixed in Section 7.4 under the condition H-slope and the further conditions of [GR §8.5(b)]," | 1, 3 | as D434 (Q3) | RB row 23 |
| D436 | added | book/appendix-c-objections.md:239 (`X-70`) | "(conditional on H-slope, Chapter 7 §7.3)" → "(conditional on H-slope, Chapter 7 §7.3, and the further conditions of [GR §8.5(b)])" | 1, 3 | changed, justified, as D420; the §5 sites appC:112 and :273 are not touched (Q3) | RB row 24 |
| D437 | added | FULL:6396 (`X-70`) | "(conditional on H-slope, Chapter 7 §7.3)" → "(conditional on H-slope, Chapter 7 §7.3, and the further conditions of [GR §8.5(b)])" | 1, 3 | as D436 (Q3) | RB row 25 |
| D438 | added | book/appendix-a-prediction-status.md:117 (`X-70`) | "is a self-consistency condition that fixes only" → "is a self-consistency condition, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes only" | 1, 2, 3 | changed, justified: a condition is stated on the horizon-calibration clause, matching the next sentence's $1/4$ condition and GR §8.5(b); no value changes ($\epsilon = 2\sqrt{\sigma}\,l_p$, $\hbar = c^3\epsilon^2/(4G\sigma)$, $\epsilon/\sqrt{\sigma} = 2\,l_p$ and $3.9\times10^{-5}$ are kept); a prose paragraph after the §A.4.2 table, not a table row; no count or class changes (Q4, #1477 c.7251598127) | RC row 1 |
| D439 | added | FULL:5566 (`X-70`) | "is a self-consistency condition that fixes only" → "is a self-consistency condition, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]), that fixes only" | 1, 2, 3 | as D438 (Q4) | RC row 2 |
| D440 | added | papers/Structure.md:467 (`X-70`) | "and the area-law coefficient;" → "and the area-law coefficient, conditional on H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio ([GR §8.5(b)]);" | 1, 3 | changed, justified: an unconditional "fixes" becomes conditional, which removes a finding-3 risk; tokens 3, 2, 4 on the line are kept; "the open Level-G3 target" is unchanged; Str:320 and Str:1224 are untouched (Q4) | RC row 3 |
| D441 | added | book/ch14-quantum-computing.md:144 (`X-70`) | "the entropy bound follows from the framework's commitments at the substratum level," → "the entropy bound follows from the framework's commitments at the substratum level, under the conditions of the horizon calibration (H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio; [GR §8.5(b)])," | 2, 3 | changed, justified: the bound's derivation is made conditional, consistent with appA row G2 (class C), which is unchanged; the computational-bound clause is unchanged (Q4) | RC row 4 |
| D442 | added | FULL:3746 (`X-70`) | "the entropy bound follows from the framework's commitments at the substratum level," → "the entropy bound follows from the framework's commitments at the substratum level, under the conditions of the horizon calibration (H-count, H-slope, H-frame, the H-Hawking conditions, local boost structure at the horizon and the symmetric detailed-balance rate ratio; [GR §8.5(b)])," | 2, 3 | as D441 (Q4) | RC row 5 |
| D443 | added | papers/Main.md:224 (`X-01`) | "**Continuous spectra and the finite-substratum commitment.**" → "**Continuous spectra and finite substrata.**" | 3 | changed, justified: a paragraph heading; Main's §§4–6 sites are untouched (RD row 5, read on the Q7 wording "**Continuous spectra and finite configuration spaces.**"). The final Q14 wording "is a topic label in the generic plural, asserts no finiteness of S", and "drops no scope the body carries" (FR §2); REPORT §§4–6 name no line of Main:224/226 (FR §6) (Q7, #1477 c.7254375471; Q14, #1477 c.7258108657); Q14-review nit N1, that the heading does not name Lemma 1's C_V as the load-bearing finiteness, is carried by FR §2 as a style note | RD row 5; FR §2, §6 |
| D444 | added | book/ch02-substratum.md:216 (`X-70`) | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" | 3 | changed, justified: states the carried condition (H-count, GR §2); no value (Q7) | RD row 6 |
| D445 | added | FULL:846 (`X-70`) | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. The framework's derivations" | 3 | as D444 (Q7) | RD row 7 |
| D446 | added | book/ch02-substratum.md:200 (`X-70`) | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. H-Bell" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. H-Bell" | 3 | as D444 (Q7) | RD row 8 |
| D447 | added | FULL:830 (`X-70`) | "equivariant condensate gives the Bekenstein-Hawking entropy as the boundary mode count. H-Bell" → "equivariant condensate gives, under H-count, the Bekenstein-Hawking entropy as the boundary mode count. H-Bell" | 3 | as D444 (Q7) | RD row 9 |
| D448 | added | book/ch03-structural-realism.md:212 (`X-70`) | "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is the cosmological constant discrepancy" → "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy" | 1, 3 | changed, justified: the $10^{122}$ token is kept and a condition is added; "twenty-two quantitative predictions" on the line is unchanged; removes a finding-3 risk (Q7) | RD row 10 |
| D449 | added | FULL:1073 (`X-70`) | "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is the cosmological constant discrepancy" → "The $10^{122}$ ratio between substratum capacity and visible-sector capacity is, under H-count and conditional on the coupling step of Chapter 7, the cosmological constant discrepancy" | 1, 3 | as D448 (Q7) | RD row 11 |
| D450 | added | book/ch03-structural-realism.md:88 (`-`) | "OI's bounded-coupling, finite-deterministic structure" → "OI's bounded-coupling, deterministic structure" | 3 | changed, justified: a class contrast with string compactifications, which "violate A2 (determinism) and A5 (linearity)"; finiteness is not the contrast (Q7) | RD row 12 |
| D451 | added | FULL:949 (`-`) | "OI's bounded-coupling, finite-deterministic structure" → "OI's bounded-coupling, deterministic structure" | 3 | as D450 (Q7) | RD row 13 |
| D452 | added | book/ch09-universality.md:300 (`-`) | "The framework operates with a finite deterministic substratum" → "The framework operates with a deterministic substratum" | 3 | changed, justified: comparison with CLPW's starting point; no result is made unconditional; ch09's §5 site is 192 (Q7) | RD row 14 |
| D453 | added | FULL:2715 (`-`) | "The framework operates with a finite deterministic substratum" → "The framework operates with a deterministic substratum" | 3 | as D452 (Q7) | RD row 15 |
| D454 | added | book/ch14-quantum-computing.md:188 (`-`) | "the framework's axiom content (physical substrate, finite at each moment)" → "the framework's axiom content (physical substrate, finite at each moment for a finite substratum)" | 3 | changed, justified: the finite scope is kept explicit (Q7) | RD row 16 |
| D455 | added | FULL:3790 (`-`) | "the framework's axiom content (physical substrate, finite at each moment)" → "the framework's axiom content (physical substrate, finite at each moment for a finite substratum)" | 3 | as D454 (Q7) | RD row 17 |
| D456 | added | papers/Complexity.md:314 (`-`) | "(S, φ) is a finite set and a bijection." → "(S, φ) is a set and a bijection." | 3 | changed, justified: an ontological description; no prediction, number or comparison (Q7) | RD row 18 |
| D457 | added | papers/Computation.md:278 (`-`) | "bridging finite-physical-structure axioms to asymptotic-algorithmic content. The bridge does not appear achievable" → "bridging physical-substrate axioms to asymptotic-algorithmic content. For a finite substratum, the bridge does not appear achievable" | 3 | changed, justified: the bullet is general, and the assessment keeps its finite premise; removes a finding-3 risk that the Q7 form carried (Q7; Q11 re-cut, #1477 c.7255509511) | RD row 19 |
| D458 | added | papers/Methodology.md:529 (`-`) | "the finite bijection alone does not supply it" → "the bijection alone does not supply it" | 3 | changed, justified: the differentiable-structure argument does not use finiteness (Q7) | RD row 20 |
| D459 | added | papers/SM.md:1550 (`X-70`) | "is, conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" → "is, under H-count [GR §2] and conditional on the coupling step that [GR §6.2] leaves open, dissolved as the trace-out" | 2, 3 | changed, justified: adds the carried condition; SM's §5 and §6 sites do not include 1550, and the line is not in SM §7.6's table (Q7) | RD row 21 |
| D460 | added | papers/Structure.md:473 (`-`) | "vs OI's finite-but-large substratum modes" → "vs OI's finite-but-large set of substratum modes on a finite substratum" | 3 | changed, justified: scope stated (Q7) | RD row 22 |
| D461 | added | papers/Structure.md:742 (`X-46`) | "**Example 1: OI's class.** OI's substratum is a finite deterministic bijection" → "**Example 1: OI's class.** In the finite OI class, OI's substratum is a finite deterministic bijection" | 3 | changed, justified: scope stated (Q7) | RD row 23 |
| D462 | added | papers/Substratum.md:28 (`-`) | "as a finite lossless memory with partial read-write access" → "as a lossless memory, of finite capacity when $S$ is finite, with partial read-write access" | 3 | changed, justified: scope stated (Q7) | RD row 24 |
| D463 | added | papers/Substratum.md:46 (`X-70`) | "The $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage." → "Under H-count [GR §2] and conditional on the coupling step of [GR §6.2], the $10^{122}$ CC discrepancy is the compression ratio between total storage and readable storage." | 1, 3 | changed, justified: $10^{122}$ kept, condition added; Sub's sites 56, 157, 401, 407, 533, 542 are untouched (Q7) | RD row 25 |
| D464 | added | papers/Structure.md:377 (`-`) | "the class of finite deterministic bijection systems with bounded coupling" → "the class of deterministic bijection systems with bounded coupling" | 3 | changed, justified: describes OI's $\mathcal G_{\rm sub}$ class, consistent with D070's membership reading (Q7) | RD row 26 |
| D465 | added | papers/Computation.md:17 (`-`) | "On the P vs NP question the framework is *structurally silent*. We develop this position in detail: the model's conditional BQP ceiling is consistent with either answer; the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail" → "On the P vs NP question the framework is silent, and for a finite substratum *structurally silent*. We develop this position in detail: the model's conditional BQP ceiling is consistent with either answer; for a finite substratum, the silence is not a chosen agnosticism but a structural feature of the framework's axiom type; physical-substrate axioms about finite structures do not entail" | 3 | changed, justified: finite scope added to the structural-silence claim (Q8, #1477 c.7254756550) | RD row 27 |
| D466 | added | papers/Computation.md:180 (`-`) | "The framework's silence on P vs NP is therefore not a chosen agnosticism" → "For a finite substratum, the framework's silence on P vs NP is therefore not a chosen agnosticism" | 3 | as D465 (Q8) | RD row 28 |
| D467 | added | book/ch14-quantum-computing.md:184 (`-`) | "The framework's silence on P vs NP is therefore not a chosen agnosticism" → "For a finite substratum, the framework's silence on P vs NP is therefore not a chosen agnosticism" | 3 | as D465 (Q8) | RD row 29 |
| D468 | added | FULL:3786 (`-`) | "The framework's silence on P vs NP is therefore not a chosen agnosticism" → "For a finite substratum, the framework's silence on P vs NP is therefore not a chosen agnosticism" | 3 | as D465 (Q8) | RD row 30 |
| D469 | added | book/ch14-quantum-computing.md:206 (`-`) | "The structural-silence result of §14.8 identifies a negative content" → "For a finite substratum, the structural-silence result of §14.8 identifies a negative content" | 3 | as D465 (Q10, #1477 c.7254999375) | RD row 31 |
| D470 | added | FULL:3808 (`-`) | "The structural-silence result of §14.8 identifies a negative content" → "For a finite substratum, the structural-silence result of §14.8 identifies a negative content" | 3 | as D465 (Q10, #1477 c.7254999375) | RD row 32 |
| D471 | added | book/README.md:82 (`-`) | "§14.8 develops the framework's structural silence on the P vs NP question — neutrality between both answers, axiom-type analysis of why the silence is structural rather than stipulative" → "§14.8 develops the framework's silence on the P vs NP question, and for a finite substratum its structural silence — neutrality between both answers, axiom-type analysis of why, for a finite substratum, the silence is structural rather than stipulative" | 3 | as D465 (Q10, #1477 c.7254999375) | RD row 33 |
| D472 | added | book/ch14-quantum-computing.md:184 (`-`) | "They do not deliver content of the type required to bear on internal complexity-class structure." → "For a finite substratum, they do not deliver content of the type required to bear on internal complexity-class structure." | 3 | as D465 (Q10, #1477 c.7254999375) | RD row 34 |
| D473 | added | FULL:3786 (`-`) | "They do not deliver content of the type required to bear on internal complexity-class structure." → "For a finite substratum, they do not deliver content of the type required to bear on internal complexity-class structure." | 3 | as D465 (Q10, #1477 c.7254999375) | RD row 35 |
| D474 | added | papers/Computation.md:226 (`-`) | "that physical-substrate axioms do not bridge to asymptotic complexity content" → "that, for a finite substratum, physical-substrate axioms do not bridge to asymptotic complexity content" | 3 | as D465 (Q11, #1477 c.7255509511) | RD row 36 |
| D475 | added | papers/Computation.md:206 (`-`) | "on grounds that the stipulation is not derivable from physical-substrate axioms" → "on grounds that, for a finite substratum, the stipulation is not derivable from physical-substrate axioms" | 3 | as D465 (Q11, #1477 c.7255509511) | RD row 37 |
| D476 | added | papers/Computation.md:204 (`-`) | "from physical axioms, because the latter cannot deliver it" → "from physical axioms, because, for a finite substratum, the latter cannot deliver it" | 3 | as D465 (Q11, #1477 c.7255509511) | RD row 38 |
| D477 | added | book/ch14-quantum-computing.md:184 (`-`) | "partition conditions — deliver content of one specific type" → "partition conditions — deliver, for a finite substratum, content of one specific type" | 3 | as D465 (Q11, #1477 c.7255509511) | RD row 39 |
| D478 | added | FULL:3786 (`-`) | "partition conditions — deliver content of one specific type" → "partition conditions — deliver, for a finite substratum, content of one specific type" | 3 | as D465 (Q11, #1477 c.7255509511) | RD row 40 |
| D479 | added | papers/Computation.md:218 (`-`) | "derived from physics axioms precisely because the latter cannot deliver it" → "derived from physics axioms precisely because, for a finite substratum, the latter cannot deliver it" | 3 | as D465 (Q12, #1477 c.7256162275) | RD row 41 |
| D480 | added | book/ch14-quantum-computing.md:188 (`-`) | "rather than derived from physics axioms because the latter cannot deliver it" → "rather than derived from physics axioms because, for a finite substratum, the latter cannot deliver it" | 3 | as D465 (Q12, #1477 c.7256162275) | RD row 42 |
| D481 | added | FULL:3790 (`-`) | "rather than derived from physics axioms because the latter cannot deliver it" → "rather than derived from physics axioms because, for a finite substratum, the latter cannot deliver it" | 3 | as D465 (Q12, #1477 c.7256162275) | RD row 43 |
| D482 | added | papers/Substratum.md:46 (`X-70`) | "The Bekenstein-Hawking entropy is the storage capacity of the partition boundary. The action scale ℏ is the conversion factor between storage geometry and read-write statistics." → "Under the conditions of the horizon calibration ([GR §8.5(b)]), the Bekenstein-Hawking entropy is the storage capacity of the partition boundary and the action scale ℏ is the conversion factor between storage geometry and read-write statistics." | 1, 3 | changed, justified: adds the condition of the horizon calibration, which GR §8.5(b) states at H (GR:627); D463's first sentence on the same line is byte-unchanged and its $10^{122}$ token kept; no calibration value is on the line; removes a finding-3 risk (Q13, #1477 c.7256896938); the record's `reason` mixes H and X line numbers (RE N7, carried by FR §6; not an edit field) | RE row 1 |
| D483 | added | book/ch06-matter-content.md:62 (`-`) | "The correspondence is a bijection between two finite sets of hidden states, so the transition counts agree: $T_{ij} = T_{\theta j, \theta i}$, where $\theta$ is the action of time reversal on visible states — plain detailed balance, $T_{ij} = T_{ji}$, when the visible states carry no T-odd data. Since $\varphi^n$ is a bijection with the same property, reciprocity holds at every time scale; numerically, the T-violation of the visible transition counts is exactly zero for ring sizes $L = 4, 6$, alphabet sizes $q = 2, 3, 5$, and all times $n = 1, \ldots, 12$. Detailed balance is therefore not an emergent thermodynamic property requiring equilibration; it is a direct consequence of the substratum's bijection structure" → the same text with two insertions: "The correspondence" → "Under the counting hidden prior of a finite model, the correspondence", and "it is a direct consequence" → "it is, under that prior, a direct consequence"; every other byte, the numerics clause included, is unchanged | 1, 3, 4 | changed, justified: states SM Theorem 19's premise at the book site; the finite numerics and their value are unchanged; the conclusion is narrowed to the theorem's proved scope, not widened. At a REPORT §5 site (ch06:62, X-47): read as READ and §5 reread, no finding (§5 below) (Q13) | RE row 2 and §3; SD Criterion 3 |
| D484 | added | FULL:1573 (`-`) | "The correspondence is a bijection between two finite sets of hidden states, so the transition counts agree: $T_{ij} = T_{\theta j, \theta i}$, where $\theta$ is the action of time reversal on visible states — plain detailed balance, $T_{ij} = T_{ji}$, when the visible states carry no T-odd data. Since $\varphi^n$ is a bijection with the same property, reciprocity holds at every time scale; numerically, the T-violation of the visible transition counts is exactly zero for ring sizes $L = 4, 6$, alphabet sizes $q = 2, 3, 5$, and all times $n = 1, \ldots, 12$. Detailed balance is therefore not an emergent thermodynamic property requiring equilibration; it is a direct consequence of the substratum's bijection structure" → the same text with two insertions: "The correspondence" → "Under the counting hidden prior of a finite model, the correspondence", and "it is a direct consequence" → "it is, under that prior, a direct consequence"; every other byte, the numerics clause included, is unchanged | 1, 3, 4 | as D483; at the §5 site by mirror of ch06:62 (Q13) | RE row 3; SD Criterion 3 |
| D485 | added | book/appendix-b-derivations.md:32 (`-`) | "(hidden sector)" → "(hidden sector, on a finite representative, Chapter 1 §1.2)" | 3 | no finding: C_H in the Setup is stated "on a finite representative", which closes D-2: "Correct, not stronger." (FR §2); no number, unit or comparison changes, no status label or table line, nothing made unconditional, no lattice or L → ∞ statement (FR §6) (Q14); the pointer "Chapter 1 §1.2" uses but does not define "finite representative", which the glossary defines (FR N-C, a note) | FR §2, §6 |
| D486 | added | FULL:5711 (`-`) | "(hidden sector)" → "(hidden sector, on a finite representative, Chapter 1 §1.2)" | 3 | as D485 (Q14); FR N-C as for D485 | FR §2, §6 |
| D487 | added | papers/Substratum.md:46 (`X-70`) | "The dark sector is the gravitational effect of the unreadable storage." → "Under the same conditions, the dark-sector budget is proposed to be the gravitational effect of the unreadable storage; the proposed account of its structured component further requires the de Sitter temperature, heat input and imported factor of [GR §7.3]." | 1, 3 | no finding: the dark-sector identification is stated as proposed under the preceding sentence's conditions, H-count [GR §2] and the coupling step of [GR §6.2]; the line (Sub:46 at H, Sub:48 in X) states no value, and does not name the supplied baryon fraction that ch07:14 and GR:12/454 name (FR N-A, a note: an empirical input, not a finiteness condition); its `part` is 3 on a line whose other records carry part 1 (FR N-B, a note); FR §6 as for D485 (Q14; Q15 re-cut, #1477 c.7258995293) | FR §2, §6 |

### 4.2 Changed (12)

| ID | Kind | Location at H (`row`) | Text: `old` → `new` | Kinds | Outcome and basis | Reading |
|---|---|---|---|---|---|---|
| D070 | changed | papers/Structure.md:331 (`X-46`) | 4c79be64: "they must satisfy the same A1–A6 that OI's reconstruction requires" → "they must satisfy the same finiteness and A2–A6 that OI's reconstruction requires". Final: "they must satisfy the same A1–A6 that OI's reconstruction requires" → "they must satisfy the same A2–A6 that OI's reconstruction requires". Fields changed: `new`, `revised` | 3 | changed, justified: the membership condition of the class modulo $\mathcal G_{\rm sub}$, which by Theorem 24(iii) as revised by D363 admits factors of any cardinality; narrows no prediction (Q7, #1477 c.7254375471) | RD row 1 |
| D202 | changed | book/appendix-c-objections.md:106 (`X-01`) | 4c79be64: "It does not establish finiteness of the total configuration space $S$. That extension is posit A1 of Chapter 2 §2.4, an open hypothesis, not adopted, read as the choice of the minimal finite representative:" → "It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, and". Final: "It does not establish finiteness of the total configuration space $S$. That extension is posit A1 of Chapter 2 §2.4, an open hypothesis, not adopted, read as the choice of the minimal finite representative:" → "It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, defined for a finite system only, and". Fields changed: `new`, `revised` | 3 | changed, justified: states the scope of the finite representative (Main:62, ch02:78); appC's §5 sites are 112 and 273, untouched (Q7). The record's `reason` field does not record the Q7 re-cut (RD N6; not an edit field) | RD row 3 |
| D203 | changed | FULL:6263 (`X-01`) | 4c79be64: "It does not establish finiteness of the total configuration space $S$. That extension is posit A1 of Chapter 2 §2.4, an open hypothesis, not adopted, read as the choice of the minimal finite representative:" → "It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, and". Final: "It does not establish finiteness of the total configuration space $S$. That extension is posit A1 of Chapter 2 §2.4, an open hypothesis, not adopted, read as the choice of the minimal finite representative:" → "It does not establish finiteness of the total configuration space $S$, and the framework does not assume it: the minimal finite representative is a choice of representative, defined for a finite system only, and". Fields changed: `new`, `revised` | 3 | as D202 (Q7) | RD row 4 |
| D243 | changed | papers/GR.md:673 (`-`) | 4c79be64: "OI's full structural conditions A1–A6 except at S3: A1 (finiteness) makes the number of configurations finite but supplies" → "OI's full structural conditions (finiteness and A2–A6) except at S3: finiteness makes the number of configurations finite but supplies". Final: "OI's full structural conditions A1–A6 except at S3: A1 (finiteness) makes the number of configurations finite but supplies" → "the conditions of the finite OI class (finiteness and A2–A6) except at S3: finiteness makes the number of configurations finite but supplies". Fields changed: `new`, `revised` | 1, 3 | changed, justified: attributes the list to the finite OI class, as Str:351/:359; the calibration sentence on the same line ($\hbar=c^3\epsilon^2/(4G\sigma)$, $\epsilon=2\sqrt\sigma\,l_p$, $1/4$) is byte-unchanged; GR:673 is not a §6 site (Q7) | RD row 2 |
| D251 | changed | book/ch18-beyond.md:40 (`X-82`) | 4c79be64: "the finite reversible substratum dynamics, which is recurrent under A1 (§18.7);" → "the finite reversible substratum dynamics, which is recurrent (§18.7);". Final: "the finite reversible substratum dynamics, which is recurrent under A1 (§18.7);" → "the reversible dynamics of a finite substratum, which is recurrent (§18.7);". Fields changed: `new`, `revised` | 3 | changed, justified: the recurrence premise is scoped to a finite substratum (X-26); it carries no number, and the non-derivation claim is not made unconditional (Q2 finding 3; Q3 item 3) | RB row 26 |
| D252 | changed | FULL:4773 (`X-82`) | 4c79be64: "the finite reversible substratum dynamics, which is recurrent under A1 (§18.7);" → "the finite reversible substratum dynamics, which is recurrent (§18.7);". Final: "the finite reversible substratum dynamics, which is recurrent under A1 (§18.7);" → "the reversible dynamics of a finite substratum, which is recurrent (§18.7);". Fields changed: `new`, `revised` | 3 | as D251 (Q2, Q3) | RB row 27 |
| D366 | changed | papers/Substratum.md:201 (`X-53`) | 4c79be64: "finite decoupled deep-sector enlargement of arbitrary size" → "decoupled deep-sector enlargement by a normalized factor of any cardinality with bijective dynamics". Final: "decoupled deep-sector enlargement of arbitrary size" → "decoupled deep-sector enlargement by a normalized factor of any cardinality with bijective dynamics". Fields changed: `old`, `revised` | 3 | changed, justified: `new` is byte-unchanged; `old` follows #1607's removal of "finite" (G1 item 4) | RA row 20 |
| D369 | changed | papers/Structure.md:154 (`X-53`) | 4c79be64: "uniform hidden-coordinate relabelling and independently prepared finite decoupled ancillary enlargement as exact invariances" → "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared decoupled ancillary enlargement by a normalized factor of any cardinality with bijective dynamics as exact invariances". Final: "uniform hidden-coordinate relabelling and independently prepared decoupled ancillary enlargement as exact invariances" → "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared decoupled ancillary enlargement by a normalized factor of any cardinality with bijective dynamics as exact invariances". Fields changed: `old`, `revised` | 3 | changed, justified: `new` is byte-unchanged; `old` follows #1607's removal of "finite" (G1 item 4) | RA row 20 |
| D375 | changed | book/ch02-substratum.md:134 (`X-53`) | 4c79be64: "uniform hidden-coordinate relabelling and independently prepared finite decoupled enlargement preserve the coherent family" → "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared finite decoupled enlargement preserve the coherent family". Final: "uniform hidden-coordinate relabelling and independently prepared decoupled enlargement preserve the coherent family" → "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared decoupled enlargement preserve the coherent family". Fields changed: `new`, `old`, `revised` | 3 | changed, justified: "finite" before "decoupled enlargement" is dropped from `new`, keeping #1607's Theorem 24(iii) "any cardinality"; "of a finite $\mathcal{C}_H$" (F4) is kept; no number, not in a table (G1 item 4) | RA row 21 |
| D376 | changed | FULL:764 (`X-53`) | 4c79be64: "uniform hidden-coordinate relabelling and independently prepared finite decoupled enlargement preserve the coherent family" → "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared finite decoupled enlargement preserve the coherent family". Final: "uniform hidden-coordinate relabelling and independently prepared decoupled enlargement preserve the coherent family" → "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared decoupled enlargement preserve the coherent family". Fields changed: `new`, `old`, `revised` | 3 | changed, justified: "finite" before "decoupled enlargement" is dropped from `new`, keeping #1607's Theorem 24(iii) "any cardinality"; "of a finite $\mathcal{C}_H$" (F4) is kept; no number, not in a table (G1 item 4) | RA row 21 |
| D385 | changed | book/ch04-methodology.md:172 (`X-53`) | 4c79be64: "Uniform hidden relabelling and an independently prepared finite decoupled enlargement give exact examples [Substratum Theorem 24]." → "Uniform hidden relabelling of a finite $\mathcal{C}_H$ and an independently prepared finite decoupled enlargement give exact examples [Substratum Theorem 24].". Final: "Uniform hidden relabelling and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24]." → "Uniform hidden relabelling of a finite $\mathcal{C}_H$ and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24].". Fields changed: `new`, `old`, `revised` | 3 | changed, justified: "finite" before "decoupled enlargement" is dropped from `new`, keeping #1607's Theorem 24(iii) "any cardinality"; "of a finite $\mathcal{C}_H$" (F4) is kept; no number, not in a table (G1 item 4) | RA row 21 |
| D386 | changed | FULL:1276 (`X-53`) | 4c79be64: "Uniform hidden relabelling and an independently prepared finite decoupled enlargement give exact examples [Substratum Theorem 24]." → "Uniform hidden relabelling of a finite $\mathcal{C}_H$ and an independently prepared finite decoupled enlargement give exact examples [Substratum Theorem 24].". Final: "Uniform hidden relabelling and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24]." → "Uniform hidden relabelling of a finite $\mathcal{C}_H$ and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24].". Fields changed: `new`, `old`, `revised` | 3 | changed, justified: "finite" before "decoupled enlargement" is dropped from `new`, keeping #1607's Theorem 24(iii) "any cardinality"; "of a finite $\mathcal{C}_H$" (F4) is kept; no number, not in a table (G1 item 4) | RA row 21 |

### 4.3 Withdrawn (4)

| ID | Kind | Location at H (`row`) | Text: `old` → `new` | Kinds | Outcome and basis | Reading |
|---|---|---|---|---|---|---|
| D184 | withdrawn | book/ch19-open-problems.md:212 at 53c6601a; H line 212 (`X-01`) | 4c79be64: "classical probability — together with the open hypothesis A1 of finiteness constrain the class." → "classical probability — constrain the class.". At H the `old` occurs 0 times in the file, and the `new` text occurs once (ch19:212). | 3 | no finding: withdrawn (G1 item 4). #1591 rewrote the site (RA); the earlier `old` occurs once in book/ch19-open-problems.md at `13f5c66aa3a9f995676d99ede847490c829e14f2`, the first parent of the #1591 merge `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` (an ancestor of H), and 0 times at that merge; the A1 pointer the edit removes is absent at H; the site is not a §§4–6 site | RA row 22 |
| D185 | withdrawn | FULL:5282 at 53c6601a; H line FULL:5284 (`X-01`) | 4c79be64: "classical probability — together with the open hypothesis A1 of finiteness constrain the class." → "classical probability — constrain the class.". At H the `old` occurs 0 times in the file, and the `new` text occurs once (FULL:5284). | 3 | no finding: withdrawn (G1 item 4). #1591 rewrote the site (RA); the earlier `old` occurs once in FULL at `13f5c66aa3a9f995676d99ede847490c829e14f2`, the first parent of the #1591 merge `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` (an ancestor of H), and 0 times at that merge; the A1 pointer the edit removes is absent at H; the site is not a §§4–6 site | RA row 22 |
| D255 | withdrawn | book/ch09-universality.md:104 at 53c6601a; H line 104 (`X-46`) | 4c79be64: "are six structural properties of the substratum, organized as follows." → "are, for the finite OI class, five structural properties of the substratum; finiteness, stated first, is that class's scope. They are organized as follows.". At H neither `old` nor `new` occurs in the file; ch09:104 reads "…rest on commitments of three kinds, … finiteness, a sufficient condition used only by the results that name it; …". | 3 | no finding: withdrawn (G1 item 4). #1591 rewrote the site (RA); the earlier `old` occurs once in book/ch09-universality.md at `13f5c66aa3a9f995676d99ede847490c829e14f2`, the first parent of the #1591 merge `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` (an ancestor of H), and 0 times at that merge; the A1 pointer the edit removes is absent at H; the site is not a §§4–6 site | RA row 22 |
| D256 | withdrawn | FULL:2519 at 53c6601a; H line 2519 (`X-46`) | 4c79be64: "are six structural properties of the substratum, organized as follows." → "are, for the finite OI class, five structural properties of the substratum; finiteness, stated first, is that class's scope. They are organized as follows.". At H neither `old` nor `new` occurs in the file; FULL:2519 is byte-identical to ch09:104. | 3 | no finding: withdrawn (G1 item 4). #1591 rewrote the site (RA); the earlier `old` occurs once in FULL at `13f5c66aa3a9f995676d99ede847490c829e14f2`, the first parent of the #1591 merge `9af64292b7895b6e2d3b416cd7e61f358d0e92ea` (an ancestor of H), and 0 times at that merge; the A1 pointer the edit removes is absent at H; the site is not a §§4–6 site | RA row 22 |

## 5. Site independence of REPORT §§3.2, 4, 5 and 6

REPORT §8 makes §§3.2, 4, 5 and 6 H-independent while step 1 is empty and step 2 lists no added or changed edit at an
X-47, X-48, X-11 or X-71 site.

- **Mechanical test.** Step 1 is empty (R1). `recheck.json`: `site_edits` `[]`, `h_independent` true. In
  `delta.json` `listed_rows`, the added and changed records name only X-01, X-46, X-53, X-70, X-82 or "-", in the
  earlier and in the final list.
- **By-file-and-line reading (RUNBOOK §3).** Each of the 92 added and changed records was checked at its H line against
  the REPORT §§4–6 site lists (§4: M:362, 568, 570, 572, 592, 610, 654, 784; Sub:533; ch04:146 = FULL:1250;
  Intro:135–137. §5: appA:30, 85, 217; SM:645, 713, 742–759, 765, 783, 801, 813, 817, 1138, 1140, 1144, 1261, 1267,
  1300, 1302, 1656; ch04:48; ch06:62, 94, 208; ch19:152, 198; appC:112, 273; ch18:170, 244; ch09:192; M:732;
  FULL:4901, 4975, 5268. §6: M:736 (738 after the edits), SM:809, SM:811, GR:58, GR:540, GR:551) and the REPORT §3.1
  lines GR:58, GR:88, ch07:42, FULL:1907, Sub:56, 157, 401, 407, 542, Str:320, Str:1224 and M:742–748: by line, within
  three lines, and by identical line text. The drift is empty, so these lines at `d7794dc9` are the lines at H. REPORT
  §3.1's other X-63 lines (M:764, Str:718, Str:734, ch02:192 = FULL:822, ch04:178 = FULL:1282) are not §§4–6 sites; D421
  (ch02:190) and D422 (FULL:820) lie within three lines of ch02:192 = FULL:822. The only hits on a §§4–6 site are D483 (`book/ch06-matter-content.md:62`, a §5 site) and D484 (FULL:1573, whose H line is byte-identical to
  ch06:62). The withdrawn records' sites, ch19:212 = FULL:5282 and ch09:104 = FULL:2519 at `53c6601a`, are on none of
  the lists. RA–RD report no site hit for the records they read; RE reports the same two hits (RE §3 and N4); FR §6 reports
  none for D485–D487 and for D443's line.
- **D483 and D484 (REPORT §5).** Both carry `row` "-", so the mechanical test cannot flag them; the by-line hit is read
  as READ, and §5 is reread for this site. The REPORT §5 row is "T-violation exactly zero | SM:645 = ch06:62 |
  substratum rings $L=4,6$, $q=2,3,5$ | an exact finite check of a finite-carrier counting lemma (X-16, F). It is
  evidence for the finite case only and is stated with its sizes". After D483 and D484, the numerics clause "exactly
  zero for ring sizes $L = 4, 6$, alphabet sizes $q = 2, 3, 5$, and all times $n = 1, \ldots, 12$" is byte-unchanged
  at ch06:62 and its FULL mirror; SM:645 is not among the 96 records; and the added premise, "the counting hidden prior
  of a finite model", is the finite-carrier scope that the §5 row already assigns. No finite-lattice value is presented
  as an approximation of ℤ^d and no L → ∞ value as more than numerical evidence. §5's closing sentence, "None of these
  readings is changed by the A1-exit changes", holds. On `main`: `scientific-delta-final-d2c8d803.md` Criterion 3
  (D483/D484: the premise "matches SM Theorem 19 (SM:641) and ch06:10"; "strictly weaker"; "The 585 bytes between the
  two phrases, including the numerics clause, are unchanged"), and FR §5, row "Reciprocity (SM Thm 19)": "counting
  prior on a finite C_H", agreeing across SM:641, ch06:10 and ch06:62 = FULL:1575 (FR's lines, in X; FULL:1573 at H).
- **§3.2.** No added or changed record renames a condition that a result consumes without a recorded reason. Of the
  43 records RD read, those whose `new` drops "finite" or "A1" (D070, D243, D450–D453, D456, D458, D464) do so in class
  descriptions or comparisons whose argument does not use finiteness (RD §3, "PLAN §3 findings 1–4"). D202, D203, D251
  and D252 drop "A1" and state the finite scope explicitly ("defined for a finite system only", "of a finite
  substratum"). D443 is a heading that adds and drops no condition (FR §2). Every other added record adds a condition or states its scope
  (H-count, the GR §6.2 coupling step, the horizon-calibration conditions of GR §8.5(b), or "for a finite substratum")
  (rows in §4). The re-cuts of D375, D376, D385 and D386 keep #1607's Theorem 24(iii)
  "any cardinality" (RA row 21).
- **§4 (X-48).** No listed edit is at a §4 site. The two clauses of REPORT §4's observation, M:362 "into a compatible
  closure/limit" and M:784 "the continuum is the mathematical idealization of its finite-resolution physical
  description", are untouched.
- **§6 (R1, C1).** GR:58, GR:88, GR:540, GR:551, ch07:42, FULL:1907, Sub:157, M:736, SM:809 and SM:811 are untouched.
  The added X-70 records add H-count, whose definition at GR:58 carries the finite-total-system condition, or the
  conditions of GR §8.5(b), to $\hbar$, $1/4$, Bekenstein-Hawking and $10^{122}$ statements; none prints a claim for
  coupled bijections (RB §4, RC §3, RD §3, RE §3: "C1 holds"; R1 untouched).

§§3.2, 4, 5 and 6 are therefore H-independent at the final H, with §5 reread for ch06:62 and its mirror and its reading
unchanged.

## 6. Result at the final H

This is the result of this note. `REPORT.md` is not edited.

**Verdict.** No physical prediction or empirical comparison is weakened, strengthened or altered by the integrated
A1-exit changes as fixed by the final edit list (`edits.json` sha256 `fe3218f5f5493aa18bcfa1221b690947fb0f6a4587ca31544c22a65c5614eafc`,
477 records) applied at H = `feca0cd4368d8845ea9570f77844df19098b81d8`. Every number token or status label that
changes in a prediction, empirical or status row has a cited justification. Of the 96 items of §4, every changed item
is "changed, justified" and every other item carries no finding; none is changed without justification.

**REPORT §7 counts at H.**

| Count | REPORT (at `53c6601a` and `d7794dc9`) | Final H |
|---|---|---|
| Edit records | 401 | 477 |
| Manuscript edits | 301 | 377 |
| Applied | 301 at `53c6601a`; 291 at `d7794dc9` | 377 |
| Not applicable | 0 at `53c6601a`; 10 at `d7794dc9` (D184 D185 D255 D256 D366 D369 D375 D376 D385 D386) | 0 |
| Number tokens lost | 3 | 3, the same three |
| Edits touching a prediction or status table row | 0 | 0 |
| Changed without justification (PLAN §3 findings) | 0 | 0 |
| Material correctness defect (#1169 comment 7214186738) | none | none |

The ten edits that did not apply at `d7794dc9` are settled by G1 item 4: D184, D185, D255 and D256 are withdrawn, and
D366, D369, D375, D376, D385 and D386 are re-cut; each has a row in §4. The two clauses that REPORT §7 lists for the
owner (M:362, M:784) are untouched by the delta and stand as recorded there.

## 7. The requirements of REPORT §8 and their evidence

A *procedure* is superseded when an owner decision replaces the route by which a check is made. An *objective* is
satisfied when evidence shows that the property the check exists to establish holds. Supersession of a procedure
discharges no objective. Each objective below is mapped to its evidence at the final H, and each superseded procedure
to the decision that replaced it.

**Objectives.** The scientific objective of this audit is owner requirement 6 (#1169 comment 7048255658), applied to the
integrated A1-exit changes at the final H: no physical prediction or empirical comparison is weakened, strengthened or
changed without explicit justification, judged by the four finding kinds of PLAN §3. REPORT §8 makes the final-H part of
that objective three checks, steps 1–3, under the H-independence condition of its closing paragraph.

| # | Requirement (source) | Kind | Evidence at the final H | Standing |
|---|---|---|---|---|
| Q1 | §8 step 1: the drift `d7794dc9`..H on `papers/*.md`, `book/*.md` is read; if empty, REPORT's `main` results hold at H for every unchanged edit | objective | `r1468/drift.json` and `recheck.json` (§2 R1); `git diff --stat` empty | satisfied |
| Q2 | §8 step 2: `delta.py --rev H`, final plan, earlier list at `4c79be64` | procedure, for Q3–Q5 | `r1468/delta.json` bound to H, `fe3218f5…`, `1a8cd875…`, `528f146d…` (§2 R2); run by FR §6, not by this note | satisfied |
| Q3 | §8 step 2: the not-applicable list is empty | objective | `not_applicable` `[]`, 377 of 377 applied (§2 R3) | satisfied |
| Q4 | §8 step 2: the token loss is exactly REPORT §2's three tokens | objective | `token_loss_as_baseline` true, `token_loss_difference` `{}` (§2 R4) | satisfied |
| Q5 | §8 step 2: no edit touches a prediction or status table row | objective | `prediction_or_status_rows` 0 (§2 R5) | satisfied |
| Q6 | §8 step 3 and RUNBOOK §3: one §3.1 row, classified by PLAN §3, for each added, changed, withdrawn or reason-only edit, in a short delta note | objective | §§3–4: 96 rows (80 added, 12 changed, 4 withdrawn; no reason-only record), each with its text from the `edits.json` on `main`, its location at H and its class; no PLAN §3 finding | satisfied by this note |
| Q7 | RUNBOOK §3: every CLEAN also checks each listed edit against the REPORT §§4–6 site lists by file and line; a hit is read as READ | objective | §5: two hits, D483 and D484, read as READ; REPORT §5 reread, its reading unchanged | satisfied |
| Q8 | §8 step 3: the integrated `--compare-tree` run is repeated only if a table row or a lost token is listed | conditional procedure | Q5 lists no table row, and Q4 no lost token beyond the baseline three | not triggered |
| Q9 | §8 closing paragraph: §§3.2, 4, 5 and 6 hold at H while step 1 is empty and no added or changed edit is at an X-47, X-48, X-11 or X-71 site | objective | §5: `site_edits` `[]`, `h_independent` true; the by-line reading of Q7 | satisfied, with §5 reread for ch06:62 and its mirror |
| Q10 | REPORT §7: the ten edits that did not apply at `d7794dc9` are re-checked in their re-cut form at the final H | objective | G1 item 4 withdraws D184, D185, D255, D256 and re-cuts D366, D369, D375, D376, D385, D386; all re-cuts apply (Q3); each has a §4 row | satisfied |
| Q11 | REPORT §10, row "Results at the final H": the delta of §8 | objective | §6 of this note: verdict and counts at H | satisfied by this note |
| Q12 | REPORT §10, rows 1–3: independent review of REPORT's own claims | objective | the non-author review of the audit at `b05c918c38dd8e0803799b9ffec8ddeb32a85f5b`, ACCEPT WITH NITS: `reviews/review-b05c918c.md`, the reviewer text of #1631 comment 7214761923 with one redaction (§8); its nits are applied in `1a3d3dc390b84e6c2365825db43ed0f2be2e20aa`. The focused review of `c39824cbe44738073fb1cedf69c9c4ce2a757d4d`, the one later change to REPORT, ACCEPT WITH NITS: `reviews/regression-audit-c39824cb.md`; its nits are applied in `a9d827a7`. That `1a3d3dc3` applies the `b05c918c` review's nits faithfully, alters no conclusion, count or classification, and that `c39824cb` is the only later change to REPORT up to `main`, is checked in `reviews/delta-note-review.md`, item 3. REPORT's computational claims are reproducible by its §2 recipe with the plan directory at `4c79be64`, an ancestor of `main` | satisfied |
| Q13 | REPORT §9, §10: the edit list the audit read is on `main`; REPORT §9's support off `main` is closed | objective | `4c79be64` is an ancestor of `main`; this directory landed through #1631 (merge `7552ec9f…`); the r1468 outputs and FR are on `main` | satisfied |
| Q14 | RUNBOOK §1: `PLAN_DIR` at the amended plan's head, with the O-13 records D402–D412 added to the earlier list | procedure | superseded by owner decision G1 (#1477 comment 7243278198), which fixes the route through plan F; the final list is F's (`fe3218f5…`, the §32.10 pin, on `main`), and D404–D409 are withdrawn by G1 item 4. The objective it served, that the re-check reads the final application rule, is met by Q2's binding | superseded; objective satisfied |
| Q15 | RUNBOOK §1 and the DP-1 timing (#1169 comment 7214186738): H is chosen after the ledger tool lands | procedure | superseded by G1 items 1–2: "tool completion is no longer a retirement blocker"; H = `feca0cd4…`. `recheck.sh` calls `drift.py`, `delta.py` and `evaluate.py` only, so the retirement of the ledger-coverage tooling (#1638) does not touch the recipe. The objective, a fixed H against which drift is measured, is met by Q1 | superseded; objective satisfied |
| Q16 | RUNBOOK §§5, 7: the r5 dry run and its off-`main` inputs (branch `research/a1exit-amendment-prep-20261128`, the local r5 reconstruction) | procedure | superseded with Q14: the final run reads F's list on `main`, not the r5 list. The audit-branch commits `1a3d3dc390b84e6c2365825db43ed0f2be2e20aa` and `da88307646db1992d0e0050da45f340d01557410` that RUNBOOK §7 lists are ancestors of `main` | superseded; no claim of this note rests on them |

**The preregistration of PR #1483.** Its procedure, a byte gate followed by a lexical and scientific classification,
is superseded by this audit's route (owner decision quoted under Standing). Its objectives are those of the owner
records it implements, #1169 comments 7048255658, 7057297534, 7058783437 and 7061485446, and each is satisfied by
evidence on `main`:

- *Zero unauthorized differences* (#1169 comment 7061485446): the A1 retirement's execution record,
  `verification/audits/foundations/a1exit-deletion-20261121/execution/RESULT.md`, with `simulated-text.json` (the
  in-memory application of the 477 records to H equals the tested head in every edited file, `LEDGER.json` aside, which
  differs only in the seven fingerprint fields that plan §32.4 names) and item 11, `edits_check.py --repo-scan --final`,
  0 unexplained lines. The execution commit `5968531f…` carries the tested head's tree with that directory added.
- *No unsupported strengthening, and no new global infinity assumption* (#1169 comments 7057297534, 7058783437): PLAN
  §3 finding kinds 3 and 4, read for every pre-H change by REPORT §§3–6 and for every final-H change by §§4–5 of this
  note; and execution item 6, the infinity-assertion scan, with no element found.
- *A separate scientific evaluation of the verdict* (#1169 comment 7058783437): the final scientific review FR on `main`, of the
  477-record list.

**Scope.** Each §4 row's class is the reading of a non-author review (RA–RE, FR, SD), which is on `main` with this
note; the row states the text and location from which the class can be re-derived. The note establishes the
requirements of REPORT §8, RUNBOOK §3 and REPORT §10 at the final H, and no more: it does not re-derive REPORT's
pre-H readings, which rest on REPORT and the reviews of Q12.

## 8. References off `main` (§A.42 item 8)

Each §4 row states its text from the `edits.json` on `main` and its location at H, which is on `main`; its class can be
re-derived from those objects and PLAN §3. The §2 results are read from files on `main`.

| Reference | Claim it is attached to | Classification |
|---|---|---|
| RA–RE, `tools/a1-evidence-reviews-20261128` at `52938705d17c8709b4141d0c2bc1a1b0111643aa` (blobs in §3; unchanged at the branch head `ee2c72c543676bf23c2558cae672923f7f80fe24`) | §4 "Reading" column: that a non-author review read each row and the class it gave | support on `main`: the five files land with this note in `reviews/`, byte-identical to the blobs of §3 |
| #1631 comment 7214761923 and `reviews/review-b05c918c.md` | §7 Q12: the independent review of REPORT at `b05c918c` | support on `main`: the reviewer text, between the comment's markers "reviewer text begins" and "reviewer text ends", lands in `reviews/`. One redaction: in its paragraph on method, the name of the reviewer's session-local working area is replaced by "a local work directory". sha256 of the extracted text `3678d65af351e05fec80164daf420e3d455049ba045fb84e11eba4ed8dd849d9`; of the landed copy `8f3a00a15b0eaeff74828d50704e36747e59b7b598980ca8d9aeabdb0bd78883`. The extracted text without its final newline has the sha256 that the comment itself records, `c663d768eeeaa43adefca4b95fb026086610c6a4a18a76a8e2c6197f5eb2900c` |
| `reviews/delta-note-review.md` | Status; §7 Q12: the non-author review of this note and its check of `1a3d3dc3` | support on `main`: the reviewer's report, landed with this note. Two redactions, each the name of a session-local working area replaced by "[redacted]" (its item 2 and item 5). sha256 of the report as returned `607cffb25338295090727b43c75006e8452e1a8bf42fdb4765904c6ee78fad4d`; of the landed copy `1abaf5f1350405873933aa518dce87512afc071204ad7aa804238adda8f5f8df` |
| `regression-audit-c39824cb.md` on `tools/a1-evidence-reviews-20261128` (blob `dbb01f3a5a3ec98b1a7fbb7a4d96757bcc3a1442`, sha256 `021cfea74165630d1bed6ff37ce589732dc62231a123731fd49fcbc2e002428e`, the digest #1631 comment 7239250948 records) | §7 Q12: the review of REPORT's one later change | support on `main`: lands byte-identical in `reviews/` |
| Commits `b05c918c38dd8e0803799b9ffec8ddeb32a85f5b`, `1a3d3dc390b84e6c2365825db43ed0f2be2e20aa`, `c39824cbe44738073fb1cedf69c9c4ce2a757d4d`, `da88307646db1992d0e0050da45f340d01557410` | §7 Q12, Q16 | support on `main`: ancestors of `main` |
| #1631 comment 7239250948 | §7 Q12: that the re-review's nits are applied in `a9d827a7` | provenance: the commit is on `main` |
| #1169 comments 7048255658, 7057297534, 7058783437, 7061485446 | §7: the objectives of #1483's preregistration | owner records on GitHub, cited |
| #1638; branch `research/a1exit-amendment-prep-20261128` and the r5 reconstruction (RUNBOOK §7) | §7 Q15, Q16: superseded procedures | provenance: no claim of this note rests on them |
| Candidate lists at `12ee265f8c8518d2932146e8ebdd61d19951bfad` (the 427-record list RB read there was reconstructed by RB and not committed), `4620565c9e7a95c1ac9d89bb1e4702ada1ad12b9`, `47ab8c0d54b8b6cc23f74784da4ffade2d9b8b28`, `d2c8d8037dffb6b779b5a25bedda59181fbe7571` and `e5fa0b4648997e8fbacc0459c352f4d82721479d` | §3: which bytes each review read, and that they are the final `old` and `new` | provenance: the rows use the final bytes on `main` |
| This directory at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa` (#1631 head `2f87b6db50731c033224a793754be1f74f91872a`): `PLAN.md`, `REPORT.md`, `final-h/RUNBOOK.md`, `delta.py`, `final-h/*` | §§2–6: the classification rule, the site lists, the §8 procedure, and the tools that produced the r1468 files | support on `main`: landed through #1631 (merge `7552ec9f9ffc4b75ce78a6b15359e97fb1e244fc`), before this note |
| The FR run's unstructured outputs (`delta.out`, `drift.out`) and RA's supplementary integrated control at H | §2 | provenance: the verdicts are read from the structured files on `main`, and §8 step 3 does not require the integrated run |
| PR #1483, branch `research/a1exit-regression-compare-20261121` at `fb524cacf56d41809405bbe1752617050e141b7b` | Standing and §7: the superseded preregistration and its procedure | provenance: its objectives are cited from the owner records |
| Owner decision of 2026-12-12 and the owner's bound, both from the coordinating session | Standing: approval of this note, the supersession of #1483, and the bound on its method | owner records, quoted with author and date (§A.42 item 7) |
| #1477 comments 7243278198 (G1) and the Q2–Q15 comments named in §4; #1169 comments 7132479512, 7048255658, 7214186738 | §1 H; §4 the authorities of the records; Goal link | owner records on GitHub, cited; the record texts they authorize are in the `edits.json` on `main` |

No reference is support off `main`.
