# Targeted re-review of `item2i_check.py` at 4620565c (correction C-1, nit N-3)

**Reviewer and rules.** Same reviewer and rules as `review.md`:
- read-only, `python3 -I -B`, nothing deleted;
- `SP/wr-n1/` not read;
- the same disposable clone `SP/rv-impl/clone` was reused;
- lowest free disk 1190 MB.

**Bound to.**
- Candidate: `research/a1exit-amendment-prep-20261128` at `4620565c9e7a95c1ac9d89bb1e4702ada1ad12b9`, whose single parent is `2a13ffd70f12d0b36b28db16729b241a27383f78`.
- `item2i_check.py`: sha256 `e5f99ef6e18e79f6a37032f03945d66d4f0ab7b90342195dea0fead318ee3df7` (measured from the committed bytes, and in every run).
- H, P, the ledger pin and the specification are as in `review.md`.

## Verdict: ACCEPT

All five owner conditions are established.

| Condition | Result |
|---|---|
| 1. C-1: both unmapped-key counterexamples fail for the intended reason | established |
| 2. N-1: the extra strictness is unreachable in the specification's domain | established |
| 3. Regression: all 27 runs give their expected outcome for their intended reason; two-way equivalence holds | established |
| 4. Integrity of the 2a13ffd7..4620565c change | established |
| 5. O-A: non-blocking, with its three confirmations | established |

## 1. C-1

I built both controls myself, from the definitions in `scripts/runs.py`.
- **X-unmapped.** M gains a ptr site at the unmapped H line `papers/Main.md:337` (L_Main has the entry None there at H), and no edit covers it.
- **X-negkey.** X-unmapped, plus a ptr edit D999 (`part` 2, `mirror_of` null, `old` unique at H) whose declared site is `papers/Main.md:-1000000337`.

| Run | Exit | Deciding entry | Reason |
|---|---|---|---|
| X-unmapped | 1 | `d` `ptr site papers/Main.md:-1000000337 has no edit`, key `[papers/Main.md, H, 337]` | "an unmapped key is not a pin line" (the existing branch) |
| X-negkey | 1 | the same subject and key | "an unmapped key (f, H, h) is covered by no edit" (the new code) |

**Both reasons are the specification's.**
- Under (b), an unmapped ptr site is re-keyed to (f, H, h), a key that equals no pin line.
- Under (d), `sitemap_check` then reports "ptr site f:(f, H, h) has no edit". The text admits that form only "with p a pin line", so the finding fails item 2.
- X-unmapped fails through exactly that path: the no-edit finding for an unmapped key, refused because the key is not a pin line.
- In X-negkey, the encoded integer is wrongly covered by D999's declared site, so `sitemap_check` emits no finding. The new loop restores the text's outcome: (f, H, h) is covered by no edit, and so fails.
- Each key fails exactly once. In X-unmapped the `reported` set suppresses a second entry, so the result has one `d` fail.

## 2. N-1: why a non-string anchor is unreachable

c1 runs only on an M site whose `reason` begins "override anchor mismatch". `ledger_check.assign` (at H) writes that reason only here:

```python
if rec['p0_id'] in ov or key in ov:
    o = ov.get(rec['p0_id']) or ov.get(key)
    anchor = o.get('anchor')
    if anchor is not None and rec['line'] and anchor not in read_lines(rec['file'])[rec['line'] - 1]:
        rec.update({..., 'reason': 'override anchor mismatch at %s (expected "%s")' % (key, anchor)})
```

- **(i) The anchor the ledger used is a string.**
  - If the anchor is `None`, no mismatch is written.
  - If it is any other non-string, `anchor not in <str>` raises `TypeError` ("'in <string>' requires string as left operand", checked for an int and a list). `build` then stops and no M is written.
  - So every mismatch reason in an M that `ledger_check` writes comes from a string anchor.
- **(ii) The evaluator reads the same override.** The evaluator reads `ov[K]` with K = the site key named in the reason. The ledger used `ov.get(p0_id) or ov.get(key)`. These are the same override unless some override key equals a P0 id. In rows.json at H, the input the text fixes:
  - none of the 135 override keys equals a P0 id of `a1-scope-phase0-20261120/sites.json`;
  - all 135 anchors are strings.
- **(iii) Conclusion.** Within the specification's domain (M written by `ledger_check build` at the fixed H), the evaluator's `not isinstance(A, str)` branch cannot be reached. It never fails a candidate the text passes, and it is not an unresolved conformance deviation. It remains N-1, a nit with no effect, which the owner may leave in place.

## 3. Regression on the final bytes

**Method.** As in `review.md` §3, with the record directory and checkers taken from 4620565c (`RV_CAND`). In every run the self-pin input check passed against `e5f99ef6…` in F's §32.10.

| id | exit | expected | simulate (exp.) | deciding entry | result sha256 |
|---|---|---|---|---|---|
| R1 | 1 | 1 | 0 (0) | `d` Main:586 no edit; meeting [] | `db96b68e91a9066864ccd38c7fbe81b4028110f7ad867eb8b609d235959e9910` |
| R2 | 1 | 1 | 0 (0) | `d` Main:586; forged D007 not a G1 id | `3459b863a9eba2dc8405d5fdbfd3ef8f5e1e66eafe6ece4015876c3e9a67c7f7` |
| R3 | 0 | 0 | 0 (0) | admitted: ch19:212 to D184 only, FULL:5282 to D185 only | `a8193247e7a2818bc2540e38c79fa247a7d4e5a4c2689266cadaa150cc4e44f9` |
| R4 | 1 | 1 | 1 (1) | `c3` Main:131 | `bff0209bc2d3b4f8185d5a464f9b61910a4a1bb70de4f9684e84bdf70cfe555a` |
| R5 | **0** | 0 | 0 (0) | none | `84b8a095652d98da60966b0c512465f21e7cbb1332066e4e2031cf5ccf1283c9` |
| R6 | **0** | 0 | 0 (0) | none | `a1d369aeebec62b9fcf7935835910d50374e9d4f4a29cd7634e229af68b8e6ae` |
| R7 | 1 | 1 | 1 (1) | `d` FULL:5282: D185 meets, but h matches PTR | `8eff21bb2b7cb50f645856084fdc67d4bee0a3716f4da19a005cfc70b8598389` |
| R8 | 0 | 0 | – | `c1` FULL:4927 listed | `a8193247…` (= R3) |
| E432 | 0 | 0 | – | none failing | `a8193247…` (= R3) |
| DPOS | 0 | 0 | – | none failing | `ef6cbc16918b68b428a2c61e4f0cebb19769b5ec956140ad2d2abac4d5387e1b` |
| E427 | 0 | 0 | – | none failing | `d86661d90518cf71ce4db61f64763fdf0379512ce9cda4f2003fa476f959cbe3` |
| X-anchor | 1 | 1 | – | `c1` Main:586; `d` D007 declared site not ptr | `bccbd0b8c8d3a1ed06aac20757df69e4f63a27679697fe96a2cb27dfaeb79cc2` |
| X-drop205 | 1 | 1 | – | `a` mirror_parity D204; `d` FULL:6263 | `41785655b3a5badf080fff6ce946ff64dc10908232a62544a27a00417853109e` |
| X-newptr | 1 | 1 | – | `e` GR:1052 | `79ddaf3009c53aea194cd2c79d196a0ef574338502168075cc3549ce26fe24bc` |
| R2-pin | 1 | 1 | – | input: stale pin | `1329ed095b84acf1546fd5708c58658aca843ccbcae094d74ad5d1019b3a5f5c` |
| P-nonsite | 0 | 0 | – | none | `37ea48e4e1a7834c804055d7f56e62a2b3f27a723d632f2f23cc2b7e73f10ade` |
| P-FULLshift | 1 | 1 (the text's verdict, O-A) | – | `d` D113 at FULL:638 and D155 at FULL:1330: mirror line not ptr | `5231eb5365bbec479660d769fa9d0f277a5230eadb67b3ddbf18abfa47ec0c0b` |
| X-unmapped | 1 | 1 | – | §1 | `16968b2683a6a6475a9577a8cd968254404e829fef8f3f8dbc979b58462faed3` |
| X-negkey | 1 | 1 | – | §1 | `90beb3272f03ef7ef7367b0b55d9435b7c1baec13c6d30121b00d647789564a9` |

The author's runs, all exit 1 as expected:

| Run | Deciding entry | Result sha256 |
|---|---|---|
| m1 | `a` drafting_base | `4c48d485…` |
| m2 | `d` Main:36 | `33a8dcf1…` |
| m3 | `b` Main:36 ×2 | `90ecba56…` |
| m4 | `e` appendix-b:235 | `7d9fa1ac…` |
| m5 | `c1` Main:768 | `d7eb66d2…` |
| m6 | `d` ch19:212 | `403b35eb…` |
| m7 | input: stale pin | `41f0f3c0…` |
| m8 | `c2` FULL:4919 | `28d35215…` |

The full digests are in `runs-final.json`.

**Isolation of the change.**
- I compared every result with my earlier run of the same control on 77d61b16, excluding the self-pin entry, whose digest necessarily differs.
- All 27 sets of result entries are identical, with one exception: X-negkey gains exactly the one new `d` fail.
- So the correction changes nothing except the counterexample it targets.
- R3, R8 and E432 again give byte-identical results.

**Two-way equivalence.**
- **Direction 1 (accept nothing the text prohibits): holds.**
  - Every prohibited control fails for its own clause: R1, R2, R4, R7, X-anchor, X-drop205, X-newptr, R2-pin, X-unmapped, X-negkey and m1–m8.
  - The one accepting deviation found in `review.md`, C-1, is closed.
  - Every other reading was ruled class (1), class (2), or class (3) only in the rejecting direction (`review.md` §1).
- **Direction 2 (reject nothing the text permits): holds.**
  - These exit 0: E432, R3, R8, DPOS, P-nonsite, E427, R5 and R6.
  - The new code can reject nothing the text permits. It adds a failure only for an unmapped ptr key, and under the text every such key yields a no-edit finding that cannot be admitted.
  - N-1 is unreachable (§2).

## 4. Integrity

- **The pin.** `sha256(git show 4620565c:g1/checkers/item2i_check.py)` = `e5f99ef6…3df7`, which equals the §32.10 row.
- **The evaluator change.** `git diff 2a13ffd7 4620565c` of `item2i_check.py` is one hunk at line 453 adding exactly nine lines. They are, character for character, the C-1 change in `review.md` §1, and nothing is removed.
- **The other changes.**
  - `S32-PROPOSED.md`: two hunks, the N-3 sentence in §32.9 (my wording) and the `item2i_check.py` pin row.
  - `PREREG-s32.diff`: only those two changes, mirrored.
    - It is still one hunk, `@@ -7569,3 +7569,631 @@`, whose only `-` line is the `---` header.
    - Applied to P's PREREG.md, it reproduces P's PREREG.md, a blank line, then the final `S32-PROPOSED.md` from line 9: still append-only.
  - `checkers/item2i/author-runs.json`: an addition only; the one `-` line is the closing `]`.
- **Nothing else changed.** `git diff --quiet 2a13ffd7 4620565c` holds over:
  - `edits_check.py`, `preserve_check.py` and `guards_check.py`;
  - `edits.json`, `ledger.json` and `stale-edit-records.json`;
  - `q2-edit-records.json`, `q3-edit-records.json` and `q4-edit-records.json`.

  `git diff --stat` names only the four files above. README.md and all other plan text are unchanged.

## 5. O-A

- **It cannot affect the final candidate at the fixed H.**
  - P-FULLshift fails because the X-02 `read` list, which is keyed by pin line, misses sites that a renumbering has moved.
  - At H, the read-list sites FULL:638 and FULL:1330 sit at their keyed lines. They re-key to the same pin lines (E432's `b` entries), are ptr in the map of (d), and draw no (d) finding.
  - H, rows.json at H and M are fixed, so the final candidate is the E432 configuration, which exits 0 with no such finding.
- **It cannot cause a prohibited candidate to pass.**
  - O-A is a rejection. A read-list site that loses its keyed classification becomes "unclassified new site" and falls under (e).
  - (e) fails it if its line matches a pointer pattern and no edit span covers it. Otherwise it is listed for the (f) non-author classification, and failing that classification fails item 2. It is never admitted silently.
  - An edit that covers such a site has a declared or mirror line that is no longer ptr, so (d) fails it, as in P-FULLshift.
  - The evaluator matches the text on this path. It only arises off the fixed H in any case.
- **No unauthorized exemption accommodates it.** The only change since 2a13ffd7 is the nine C-1 lines in `clause_d`. They add a failure and touch neither (c), (e) nor any handling of `read` lists. P-FULLshift still exits 1 with the same entries as before.

O-A is therefore a non-blocking, documented limitation of the adopted text's renumbering robustness, as the owner proposes.

## Files (`SP/rv-impl/`)

- `rereview.md`: this file; its sha256 is given in the hand-off.
- `runs-final.json`: 27 runs, each with its mutation, command, exit status, deciding entry, result sha256, expected outcome and evaluator sha256.
- `runs-final/<id>/`: each run's files.
- `scripts/runs.py`: its `CAND` now reads `RV_CAND`, with the default 2a13ffd7, and P-FULLshift's expectation is set to the text's verdict, 1.
- `progress.md`.
