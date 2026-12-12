# Independent review: #1468 regression audit, re-check at H on the final 427-record edit set

Reviewer: independent, non-author. Read-only: no push, commit, PR, comment, CI run or GitHub write. No clone and no
worktree. Every input was read with `git show` from the existing object store, and the tools ran from scratch copies
with `GIT_DIR` set to that store. Free disk stayed above 1.2 GB throughout.

- **Candidate:** `12ee265f8c8518d2932146e8ebdd61d19951bfad`, the head of `research/a1exit-amendment-prep-20261128`
  (`git ls-remote`).
- **H:** `feca0cd4368d8845ea9570f77844df19098b81d8`, which is `origin/main`.
- **Predecessor:** `d2134cd2269da0131058862cd7f8ac3fe782bf50:evidence/reviews-20261128/regression-recheck-1468-at-feca0cd4.md`
  (PASS-WITH-NOTES on the 402-record list). Its N2 reopened the re-check for D413–D437 and the D251/D252 re-cut.
- **Audit:** #1468/#1631, `audit/a1exit-regression-20261127` at `a9d827a7bdb4f07ce160fcc0466bc5ba4b4ba9aa`, which is
  still the branch head.

## Verdict: PASS-WITH-NOTES

- `recheck.sh` at H on the final 427-record list exits **0, CLEAN**.
  - 327 manuscript edits, 327 applied, 0 not applicable.
  - Token loss is exactly the baseline's three tokens.
  - 0 edits touch a prediction or status table row.
  - The drift `d7794dc9..H` is empty.
  - `site_edits` is empty, so `h_independent` is true.
- RUNBOOK §3 also requires a §3.1 reading of every added, changed and removed edit against the REPORT §§4–6 site lists,
  by file and line. I read the 27 records that are new or changed since the predecessor's list (§3).
  - None lies at a §§4–6 site.
  - None is in a table.
  - None loses a number token.
  - None is a finding under PLAN §3.
- I compared the after-tree X with the predecessor's after-tree for the 402-record list. They differ in exactly 24 lines,
  and those are the lines of the 27 new or changed records. No other byte of `papers/*.md` or `book/*.md` changed.
- The C1 reading of REPORT §6 holds (§4).
- The notes (§6) are about records and timing. None changes the verdict, and none needs an owner decision.

## 1. Inputs (exact objects)

| Input | Object | Check |
|---|---|---|
| H | `feca0cd4368d8845ea9570f77844df19098b81d8` | `= origin/main` |
| Audit tools | `a9d827a7`: `delta.py` (sha256 `801d48d1…2dda`), `final-h/{drift.py,evaluate.py,recheck.sh}`, and `baseline.py`, `snapshot.json`, `PREREG.md` from `a1exit-regression-20261121/` | `baseline.py check` PASS, sha256 `2db7832d…88c8` (= REPORT §1) |
| `PREV_EDITS` | `4c79be64:verification/audits/foundations/a1exit-deletion-20261121/edits.json` | sha256 `528f146d03b29cbc3d7dc29948e3dd1d4cd26f4d36e6e009f032e24f9462dec1` (= RUNBOOK §1) |
| `edits_check.py` | `12ee265f:…/g1/checkers/edits_check.py`, the Q1b-corrected copy | sha256 `1a8cd8753c0b70abfea014d749528fbf6a97b3178918a1430c4e9d3d0afbce3f`, equal to the probe pin in `g1/checkers/runs-at-h.json`. `variant()` is byte-identical to the Q1 copy the predecessor used (`14016ba3`). The Q1b diff is data and scan code only |
| `stale-edit-records.json` | `12ee265f:…/g1/` (sha256 `1afb334a…c535`) | byte-identical to the predecessor's input (`4e4b0f6a`) |
| O-13 D402–D412 | `27370bb3:…/diffs-r5/new-edit-records-D402-D412.json` (sha256 `0f2d06cd…8cbf`), at r5 bytes | byte-identical to the predecessor's input |
| `q2-edit-records.json` | `12ee265f:…/g1/` (sha256 `b1b8a90c3a40cab0e2076c0c8397f0dcd1047f11cd1019535d8082c28157bc19`) | D413–D426 (14 records); D251/D252 re-cut, only `new` changes. For each record, `old_sha256`/`new_sha256` and P's `old_P`/`new_P_sha256` were asserted, and every `old` was checked to occur once at H at its declared line and byte offset |
| `q3-edit-records.json` | `12ee265f:…/g1/` (sha256 `75e3e903b8f7892e7584ad0e50534a505f33429ae7080b64f23a310ef033e9e1`) | D427–D437 (11 records), with the same checks |
| Final list (427) | P's 401 records and O-13 D402–D412. The stale records are applied (10 withdrawn, 7 re-cut). D251/D252 `new` is set to `new_H`. D413–D437 are added with the `edits.json` edit fields | 427 ids, all distinct. File sha256 `4637028d54ac602d9a72b97dd85daf29ac22e22b2bca96180ce1fee7414e1f74` (this reconstruction's bytes). **Content digest** of sorted `(id, file, old, new)`: `d58fabe02be0efd18866ecbac9a51f11fc3a43e96b6172e1662e14f5c6c091d4` |

The **digest method** is `sha256(json.dumps(sorted((id, file, old, new)), ensure_ascii=False, separators=(',', ':')))`.
- It reproduces the predecessor's `a5c287c5…bd7d` on its 402-record list. That is how the method was identified, since
  the predecessor did not record it.
- Against that list, the final list is exactly the 402 records, plus the 25 added records D413–D437, with only `new`
  changed in D251 and D252. The only other field difference is the `revised` text of D251/D252, which I supplied: "PREREG
  §32 (Q2 finding 3)".

## 2. Results at H (structured outputs; exit status decides, §A.44)

`sh recheck.sh H PLAN_DIR PREV_EDITS AUDIT_DIR OUT` → **exit 0**, "CLEAN: only the listed edits are read and classified
(PLAN §3)". Digests:
- `recheck.json` sha256 `90dbdbf424020fb507bfb8c4f07e09f329fbcac99b72aad89a1188de682f0e71`;
- `delta.json` `ef6880426daa360770b8a1a088162f9bf61daf33ff23ec2b65492b98f381846c`;
- `drift.json` `7c8890df…0f`, identical to the predecessor's;
- `drift-stat.txt` is empty.

```
outcome CLEAN; not_applicable []; token_loss_as_baseline true; token_loss_difference {}
prediction_or_status_rows []; drift_nonempty false; site_edits []; h_independent true
read.added   D402 D403 D410 D411 D412 D413 … D437      (30)
read.removed D184 D185 D255 D256
read.changed D251 D252 [new,revised]; D366 D369 [old,revised]; D375 D376 D385 D386 [new,old,revised]
read.reason_only []; number_or_table_edits_among_them D402 D410 D412 D414 D415
```

From `delta.out`:
- `tokens lost in total: 3`. These are `Substratum.md {'4':1}`, `glossary.md {'10^122':1}` and `FULL.md {'10^122':1}`,
  the baseline three.
- `papers/SM.md` lost `{}` and gained `{'1':3,'10':2,'2':4,'3':3,'9':2}`.
- `papers/Juno.md` has no token change.
- The edit lines are the predecessor's 13 plus two new ones:
  - `edit D414 papers/SM.md:1400 row - table None numbers ['3','2','1'] -> ['3','2','1','3','2','1']`;
  - `edit D415 papers/SM.md:1400 row - table None numbers [] -> ['2','9','10']`.
- Both new lines gain only. `delta.py` lists every edit whose old and new number lists differ, so each of the other 23
  new or changed records has identical number lists in `old` and `new`.

**Line-level controls** (supplementary; they go beyond the file-level multiset):
- `linetok.py` compares each new or changed record's whole line at H with its line in X, using `baseline.py`'s
  tokenizer: **0 tokens lost on every line**.
- `span.py` checks each of the 24 lines. On each line, the bytes outside the edit spans are identical at H and in X.
- `diff -r` of X against the predecessor's 402-record after-tree shows exactly these 24 lines and no other.

## 3. Per-item table (§3.1 reading of each added or changed edit since the predecessor's list)

The REPORT §§4–6 sites (lines at H, = `d7794dc9`'s corpus) are:
- **§4:** M:362, 568, 570, 572, 592, 610, 654, 784; Sub:533; ch04:146 = FULL:1250; Intro:135.
- **§5:** appA:30, 85, 217; SM:645, 713, 742–759, 756, 765, 783, 801, 813, 817, 1138, 1140, 1144, 1261, 1267, 1300, 1302,
  1656; ch04:48; ch06:62, 94, 208; ch19:152, 198; appC:112, 273; ch18:170, 244; ch09:192; M:732; FULL:4901, 4975, 5268.
- **§6:** M:736 (M:738 after), SM:809, SM:811, GR:58, GR:540, GR:551.

The closest new lines are ch04:142 and FULL:1246, beside the §4 site ch04:146/FULL:1250. Those site lines are byte-unchanged
against the predecessor's after-tree. In the table, "lost" means number tokens lost on the line, H→X.

| # | Edit | Site at H (X line) | Change | Table | Tokens lost | §§4–6 site | PLAN §3 class | Owner decision? |
|---|---|---|---|---|---|---|---|---|
| 1 | D413 | SM:1400 (Layer 0) | "Hold for every bijection." → "Each entry holds under the further conditions of the theorems cited for it; it is not established whether the entries require finiteness of the substratum." | none | 0 | no | changed, justified. An unconditional scope is narrowed to conditional, with the finiteness dependence open. No value changes. This cures a PLAN finding-3 risk and creates none | no (Q2, #1477 c.7245310466) |
| 2 | D414 | SM:1400 | adds the U(3)×U(2)×U(1) → SU(3)×SU(2)×U(1) reduction premises (Theorem 5, §4.6, charged matter action, Proposition 14a) | none | 0 (gains 3,2,1) | no | changed, justified. A premise set is added, and the multiplicities $(3, 2, 1)$ are kept | no (Q2) |
| 3 | D415 | SM:1400 | generations: adds "spin-1/2 sectors under H-spin', Theorems 9–10" and "light-spectrum selection, Theorem 10" | none | 0 (gains 9,10) | no | changed, justified. Hypotheses are added, and "three generations" is kept | no (Q2) |
| 4 | D416 | SM:1400 | hypercharges: adds "given the observed family pattern …, family-universal charges and chirality under H-χ' (Theorem 15)" | none | 0 | no | changed, justified. Hypotheses are added | no (Q2) |
| 5 | D417 | SM:1402 (Layer 1) | "Hold for every bijection." → "They do not depend on which specific $\varphi$ describes our universe; each holds under the further conditions of the derivation cited for it, and it is not established whether they require finiteness of the substratum." | none | 0 | no | changed, justified, as row 1. All Layer 1 values are kept (quotes in §5) | no (Q2) |
| 6 | D418 | SM:1406 (Layer 2(a)) | "…that hold for every bijection." → "…that do not depend on which specific $\varphi$ describes our universe; it is not established whether they require finiteness of the substratum." | none | 0 | no | changed, justified. The class definition changes scope only | no (Q2) |
| 7 | D419 | Juno:243 (Layer 1) | as D417, with "bijection" for "$\varphi$" | none | 0 | no | changed, justified. λ², A², sin²θ₁₃ are kept | no (Q2) |
| 8 | D420 | Sub:22 | "both conditional on H-slope [GR §3.2]" + " and the further conditions of [GR §8.5(b)]" | none | 0 | no | changed, justified. A condition is added to the ħ and 1/4 consistency relations, which keep that status. It extends REPORT §3.1's calibration-chain row X-70 the way D403 does | no (Q2) |
| 9 | D421 | ch02:190 | "…condition H-slope." + " and the further conditions of [GR §8.5(b)]" | none | 0 | no | changed, justified, as row 8. The line's $S = A/(4\ell_P^2)$ and $10^{122}$ are kept | no (Q2) |
| 10 | D422 | FULL:820 (822) | mirror of D421, with the same bytes | none | 0 | no | as row 9 | no (Q2) |
| 11 | D423 | glossary:17 (15) | "(conditional on H-slope)" → "(conditional on H-slope and the further conditions of [GR §8.5(b)])" | none | 0 | no | changed, justified, as row 8 | no (Q2) |
| 12 | D424 | FULL:6510 | mirror of D423 | none | 0 | no | as row 11 | no (Q2) |
| 13 | D425 | glossary:73 | "conditional on H-slope," → "conditional on H-slope and the further conditions of [GR §8.5(b)]," | none | 0 | no | changed, justified, as row 8. "$\epsilon/\sqrt{\sigma} = 2\,l_p$" is kept | no (Q2) |
| 14 | D426 | FULL:6566 (6568) | mirror of D425 | none | 0 | no | as row 13 | no (Q2) |
| 15 | D427 | Juno:244 (Layer 2(a)) | "…that hold for every bijection." → "…that do not depend on which specific bijection describes our universe; it is not established whether they require finiteness of the substratum." | none | 0 | no | changed, justified, as row 6 | no (Q3 item 1, #1477 c.7250499138) |
| 16 | D428 | ch04:28 | "H-slope enters as a named condition" + ", with the further conditions of [GR §8.5(b)]" | none | 0 | no | changed, justified, as row 8 | no (Q3 item 2; site list `sites.tsv` b1b28d5b) |
| 17 | D429 | FULL:1132 (1134) | mirror of D428 | none | 0 | no | as row 16 | no (Q3) |
| 18 | D430 | ch04:142 | "H-slope on the horizon reservoir ([GR §3.2])" + " and the further conditions of [GR §8.5(b)]" | none | 0 | no. ch04:146 is the §4 site, four lines on, and is byte-unchanged | changed, justified. A condition is added. "a consistency relation with no direct test" is unchanged, as is the GW250114 statement | no (Q3) |
| 19 | D431 | FULL:1246 (1248) | mirror of D430 | none | 0 | no. FULL:1250 is unchanged | as row 18 | no (Q3) |
| 20 | D432 | ch06:14 | "…(Chapter 7 §7.3)." → "…(Chapter 7 §7.3) and the further conditions of [GR §8.5(b)]." | none | 0 | no (§5 sites ch06:62/94/208 are not touched) | changed, justified. The same line's "Class B-R (retrodiction)" label for the gauge couplings is unchanged | no (Q3) |
| 21 | D433 | FULL:1525 (1527) | mirror of D432 | none | 0 | no | as row 20 | no (Q3) |
| 22 | D434 | ch07:90 | "under the condition H-slope," → "under the condition H-slope and the further conditions of [GR §8.5(b)]," | none | 0 | no. The calibration-chain sites ch07:42 and FULL:1907 are not touched | changed, justified, as row 8. $\epsilon = 2\sqrt{\sigma}\,l_p$ and the coefficient $1/4$ are kept | no (Q3) |
| 23 | D435 | FULL:1955 (1957) | mirror of D434 | none | 0 | no | as row 22 | no (Q3) |
| 24 | D436 | appC:239 | "(conditional on H-slope, Chapter 7 §7.3)" → "(conditional on H-slope, Chapter 7 §7.3, and the further conditions of [GR §8.5(b)])" | none | 0 | no (§5 sites appC:112 and :273 are not touched) | changed, justified, as row 8 | no (Q3) |
| 25 | D437 | FULL:6396 (6398) | mirror of D436 | none | 0 | no | as row 24 | no (Q3) |
| 26 | D251 (changed: `new`) | ch18:40, row X-82 | `new` "the finite reversible substratum dynamics, which is recurrent (§18.7);" → "the reversible dynamics of a finite substratum, which is recurrent (§18.7);". `old` is unchanged (sha256 `6e5856d3…`) | none | 0 | no (§5 sites ch18:170/244 are not touched) | changed, justified. The recurrence premise is scoped to a finite substratum (X-26). It carries no number, and the non-derivation claim ("Neither … follows from …") is not made unconditional | no (Q2 finding 3; Q3 item 3, "Keep committed") |
| 27 | D252 (changed: `new`) | FULL:4773 (4775) | mirror of D251, with the same bytes | none | 0 | no | as row 26 | no (Q2, Q3) |

**Carried rows.** The predecessor's rows 1–23 are unchanged.
- No record they cover changed bytes.
- X is identical to the predecessor's after-tree outside the 24 lines above.
- The drift is the same (empty).

**Prediction lists, numbers and tokens** (step 2 of the brief). Every value string was checked in the whole line at H and
in X. Each occurs exactly once at H and once in X.
- **SM:1400:** `$(3, 2, 1)$`, `\sin^2\theta_{12} = 1/3`, `1/\alpha_0 = 23.25`, `N_f = 6`, `T(R) = 1/2`,
  `\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1)`, `Theorem 11`, `§4.8`, `§8.4`.
- **SM:1402:** `\lambda^2 = 1/(2\pi^2)`, `A = \sqrt{2/3}`, `\theta_0 = C_2/d^2 = 2/9`, `\sin^2\theta_{13} = (4/9)\lambda^2`,
  `\lambda(M_{\text{Pl}}) = 0`, `O(\lambda^2)`, `\exp(\lambda A_1 + \lambda^2 A_2 + \cdots)`, `§7.1`, `§6.3`.
- **Juno:243:** `λ² = 1/(2π²)`, `A² = 2/3`, `sin²θ₁₃ = A⁴λ²`, `O(λ²)`, `§2.2`, `§3.3`.
- **SM:1406 and Juno:244:** `Layer 2(a)`, and `Layer 2(b)` at Juno:244.

The tokenizer gives 0 lost on SM:1400, SM:1402, SM:1406, Juno:243 and Juno:244. **No number or token is lost.**

## 4. §6's C1 reading, re-read (GR:28, GR:318, SM:1394)

- **GR:28 and GR:318 are byte-identical at H and in X.** No record in the final list touches them.
  - At H both already carry H-count, so neither is an H-slope-only site.
  - The non-author classification (`d2134cd2:…/hslope-classification/classification.json`) records GR:318 as
    NOT-DEFECT, "Sentence carries H-count explicitly". This corrects the predecessor's N2, which listed both lines as
    examples of H-slope-only sites.
- **SM:1394 in X is byte-identical to the predecessor's after-tree** (D402, D403, D410–D412 at O-13 bytes). Its
  neighbours SM:1400/1402/1406 changed wording about the structural predictions. They do not change the calibration
  sentence or the C1 premises.
- **C1 holds.**
  - GR:58 in X still reads "For a finite total system, restrict it to a conserved energy shell … that the total system is
    finite and that …".
  - GR:540 and GR:551 are unchanged.
  - No new record prints a claim for coupled bijections.
  - The 15 X-70 records (D420–D426, D428–D437) add "[GR §8.5(b)]". At GR:627 that section opens "If, in addition, H-count
    holds …". So at every site they touch, the ħ and 1/4 statements now carry H-count, and with it the finite-total-system
    condition. This removes H-slope-only (that is, H-count-free) readings. It introduces no unconditional claim.
- **R1** (M:736, SM:809, SM:811) is not touched.

## 5. Exact quotes (H line, then X line)

- **GR:28 (H = X):** "… $\hbar = c^3\epsilon^2/(4G\sigma)$, $\epsilon = 2\sqrt{\sigma}\,l_p$ and the $1/4$ coefficient
  are conditional on H-slope together with H-count, the horizon and frame conditions (§§2, 5), local boost structure at
  the horizon and the symmetric detailed-balance rate ratio (§8.5) …"
- **GR:318 (H = X):** "The Bekenstein-Hawking $1/4$ is therefore not an arbitrary constant but the consistency condition
  between gravitational and quantum thermal physics, conditional on H-slope (§3.2), H-count (§2.3), …"
- **GR:627 (H = X):** "*(b) Conditional universality.* If, in addition, H-count holds for the hidden sector of
  $\mathcal{S}$, H-slope, H-frame and the H-Hawking conditions hold at its horizon, …"
- **SM:1394:**
  - H: "…consistency relations conditional on H-slope ([GR §3.2, §4–§5]). They do not depend on which specific φ describes
    our universe."
  - X: "…consistency relations conditional on H-count, which includes finiteness of the total system and a conserved
    energy shell, and on H-slope on identified transitions, H-frame, the H-Hawking horizon and frame conditions, local
    boost structure and the symmetric detailed-balance rate ratio, with selection of the physical slope an additional
    condition ([GR §2.3, §3.2, §4–§5, §8.5]). They do not depend on which specific φ describes our universe."
- **SM:1400:**
  - H: "…which consumes none of them. Hold for every bijection. Examples, conditionally on H-link with its single-copy
    clause and H-cust (§4.5–§4.6): the gauge group $\mathrm{SU}(3) \times \mathrm{SU}(2) \times \mathrm{U}(1)$ with
    multiplicities $(3, 2, 1)$, three generations (chirality conditional on H-χ' …, §4.8), anomaly-cancelling
    hypercharges, Majorana neutrinos …, the TBM zeroth-order pattern ($\sin^2\theta_{12} = 1/3$ etc.), the Higgs doublet,
    taken as input, …, the universal induced coupling $1/\alpha_0 = 23.25$ from $N_f = 6$ and $T(R) = 1/2$."
  - X: "…which consumes none of them. Each entry holds under the further conditions of the theorems cited for it; it is
    not established whether the entries require finiteness of the substratum. Examples, … with multiplicities
    $(3, 2, 1)$, whose reduction from the stabilizer $\mathrm{U}(3) \times \mathrm{U}(2) \times \mathrm{U}(1)$ of
    Theorem 5 carries the amplitude-scale-gauge and background-independence premises of §4.6, a specified charged matter
    action and the further physical input of Proposition 14a (§4.9), three generations (spin-1/2 sectors under H-spin',
    Theorems 9–10; chirality conditional on H-χ' …, §4.8; light-spectrum selection, Theorem 10), anomaly-cancelling
    hypercharges, given the observed family pattern in the five representations per family, family-universal charges and
    chirality under H-χ' (Theorem 15), Majorana neutrinos … $1/\alpha_0 = 23.25$ from $N_f = 6$ and $T(R) = 1/2$."
- **SM:1402:**
  - H: "…uniqueness constraints. Hold for every bijection. Examples: the Cabibbo angle scale $\lambda^2 = 1/(2\pi^2)$ …,
    the Wolfenstein $A = \sqrt{2/3}$ …, the Koide angle $\theta_0 = C_2/d^2 = 2/9$ …, $\sin^2\theta_{13} =
    (4/9)\lambda^2$ …, the Higgs quartic boundary condition $\lambda(M_{\text{Pl}}) = 0$ …"
  - X: "…uniqueness constraints. They do not depend on which specific $\varphi$ describes our universe; each holds under
    the further conditions of the derivation cited for it, and it is not established whether they require finiteness of
    the substratum. Examples: …", with the values as at H.
- **SM:1406:**
  - H: "…produces coefficient relations that hold for every bijection."
  - X: "…produces coefficient relations that do not depend on which specific $\varphi$ describes our universe; it is not
    established whether they require finiteness of the substratum."
- **Juno:243:**
  - H: "…uniqueness constraints. Hold for every bijection. Examples: the Cabibbo scale λ² = 1/(2π²) …, the Wolfenstein
    A² = 2/3 …, sin²θ₁₃ = A⁴λ² …"
  - X: "…uniqueness constraints. They do not depend on which specific bijection describes our universe; each holds under
    the further conditions of the derivation cited for it, and it is not established whether they require finiteness of
    the substratum. Examples: …", with the values as at H.
- **Juno:244:**
  - H: "Relations among Wilson coefficients of cubic-invariant substrate operators that hold for every bijection."
  - X: "…substrate operators that do not depend on which specific bijection describes our universe; it is not established
    whether they require finiteness of the substratum."
- **ch04:142:**
  - H: "The Bekenstein-Hawking coefficient $A/(4\ell_P^2)$, conditional on the infrared detailed-balance condition H-slope
    on the horizon reservoir ([GR §3.2]), is a consistency relation with no direct test"
  - X: the same, with " and the further conditions of [GR §8.5(b)]" after "([GR §3.2])".
- **ch06:14:**
  - H: "The Bekenstein-Hawking $1/4$ factor — developed in Chapter 7 — is a consistency relation, conditional on H-slope
    at the horizon (Chapter 7 §7.3)."
  - X: "… (Chapter 7 §7.3) and the further conditions of [GR §8.5(b)]."
- **ch07:90:**
  - H: "with the discreteness scale $\epsilon = 2\sqrt{\sigma}\, l_p$ fixed in Section 7.4 under the condition H-slope,
    the boundary-mode count gives the area law with the coefficient $1/4$."
  - X: "… under the condition H-slope and the further conditions of [GR §8.5(b)], the boundary-mode count …"
- **appC:239:**
  - H: "Classical-temperature matching → $\hbar$ fixed in terms of $\epsilon$ (conditional on H-slope, Chapter 7 §7.3)."
  - X: "… (conditional on H-slope, Chapter 7 §7.3, and the further conditions of [GR §8.5(b)])."
- **ch18:40:**
  - H: "…follows from the finite reversible substratum dynamics, which is recurrent under A1 (§18.7);"
  - X: "Neither asymptotic convergence to zero nor a universal decay rate follows from the reversible dynamics of a finite
    substratum, which is recurrent (§18.7); microscopic recurrence and a possible effective relaxation over a finite epoch
    are distinct."
- **Sub:22, ch02:190, glossary:17 and glossary:73** (H; X adds the [GR §8.5(b)] phrase, as in §3):
  - Sub:22: "both conditional on H-slope [GR §3.2]";
  - ch02:190: "under the infrared detailed-balance condition H-slope.";
  - glossary:17: "(conditional on H-slope)";
  - glossary:73: "conditional on H-slope, and fixes only $\epsilon/\sqrt{\sigma} = 2\,l_p$".

## 6. Notes

**N1 (restated for the final candidate). The run attests a reconstruction of the final list, not a committed plan
head.** No owner decision is needed.
- At `12ee265f`, `S32-PROPOSED.md` still lists the `edits.json` and `ledger.json` pins as `PENDING` (lines 423–424). The
  plan commit that carries D413–D437 in `edits.json` does not exist yet.
- This CLEAN therefore attests the list that §32 and `q2-`/`q3-edit-records.json` state at `12ee265f`, not a committed
  file.
- Before F, do one of the following:
  - re-run `recheck.sh` with the committed plan directory; or
  - show that the committed `edits.json` has content digest `d58fabe02be0efd18866ecbac9a51f11fc3a43e96b6172e1662e14f5c6c091d4`
    (method in §1) and that its `edits_check.py` has sha256 `1a8cd875…3f`.
- Any other difference in `(id, file, old, new)`, or in `variant()`, reopens the re-check. A difference only in non-edit
  fields does not change the `recheck.json` outcome. It would show as `changed` or `reason_only` and need a row.
- Related, outside #1468. `g1/checkers/runs-at-h.json` at `12ee265f` records the §32.6 checker runs on the 402-record probe
  list (`edits.json` probe `b68ebe51`, "402 records"; ledger 400 splices). The Q2 and Q3 records were committed after that
  (`8f7a5fa2`, `12ee265f`). So those checker runs do not yet cover the 427-record list. This is for the plan's own §32.6
  step, not for this re-check.

**N2 (closed).**
- The predecessor's N2 items are covered:
  - D413–D419 and D427 cover SM:1400/1402/1406 and Juno:243/244.
  - D420–D426 and D428–D437 cover the classified H-slope sites.
  - D251/D252 are re-cut.
- Each has a §3.1 row above, and `recheck.sh` was re-run.
- GR:28 and GR:318 were listed in that note as H-slope-only examples. They carry H-count at H and are not defect sites (§4).
- appA:117 already carries "[GR §8.5(b)]" at H. No new record touches a table cell or appA.

**N3 (carried). The writer's delta note is still owed.** No owner decision is needed.
- RUNBOOK §3 asks for one §3.1 row per listed edit "in a short delta note". There are now 42 listed edits: 30 added,
  4 removed, 8 changed.
- My rows here and the predecessor's rows 17–22 are an independent classification. They do not replace the writer's record.
- REPORT's verdict and §7 should then read "327 edits at H".

**N4 (carried).** The line and PR references in REPORT and PLAN are editorial and unchanged. No owner decision is needed.

**N5 (restated for the final candidate). Off-`main` support, for the landing under §A.42 item 8.** No owner decision is
needed.
- None of the inputs this review rests on is reachable from `main` (`git merge-base --is-ancestor … H` is false for each):
  - `4c79be64` (P, `PREV_EDITS`);
  - `12ee265f` (the candidate: `stale-`, `q2-`, `q3-edit-records.json`, `edits_check.py`). It replaces `4e4b0f6a` as the
    source of these inputs;
  - `27370bb3` (O-13 D402–D412 at r5);
  - `a9d827a7` (the audit tools, RUNBOOK and REPORT);
  - `d2134cd2` (the predecessor review and the H-slope classification `sites.tsv` b1b28d5b, which fixes the Q3 site list).
- Each gap closes when the plan record, the audit branch and the evidence-review branch land, as REPORT §9 and RUNBOOK §7
  state.
- H is not an ancestor of `12ee265f`. The candidate's records name H by id, and that is consistent with a drafting branch
  cut before H.

**Information only, outside this audit's question.** In X, "for every bijection" survives only in the gravity and
information sectors: GR:603, 609, 715, 809–827; ch07:12, 110, 288; ch19:72; glossary:113; appA:102; and their FULL
mirrors. It no longer appears in any Layer 0/1/2(a) list. Whether those uses are right is a question for the scientific
delta review, not for #1468.

## 7. What was not done

- I did not redo the scientific delta review or the H-slope classification.
- I did not re-run the integrated `baseline.py --compare-tree`. X differs from the predecessor's controlled after-tree in
  24 prose lines only. None is a table line, and no token is lost, so the integrated control's table-row and lost-token
  findings carry over unchanged.
- I edited no audit or plan record.

Working files, all scratch, in `<SP>/rv-1468b/`:
- `in/` holds the inputs;
- `plan/` holds `edits.json` (427) and `edits_check.py`;
- `out/` holds `recheck.json`, `delta.json`, `delta.out`, `drift.json`, `drift.out` and `drift-stat.txt`;
- `treeH/` and `treeX/` are the trees;
- `build.py`, `digest.py`, `linetok.py`, `span.py` and `vals.py` are the scripts.
