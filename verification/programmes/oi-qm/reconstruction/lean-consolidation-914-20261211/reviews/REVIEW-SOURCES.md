I am the independent non-author reviewer of this unit. This note checks commit `339bf317226dfb8840ccbb7365c2342136cc2955` (parent `be827ed2`) on `research/lean-consolidation-914-20261211`. That commit preserves the source passages the record uses.

Record note: the check is kept as written. Its required changes S-1 to S-4 are applied in the next commit, as `RESULT.md` §4 records; they were not checked again.

Paths below are relative to `verification/programmes/oi-qm/reconstruction/lean-consolidation-914-20261211/`.

**Verdict: ACCEPT WITH REQUIRED CHANGES.**
- The excerpts are exact. The full-body digests and lengths are correct.
- The excerpts contain no sensitive data.
- Two statement passages in `STATEMENTS.md` compare with parts of OBS-SAMPLE and Theorem G that are not excerpted.
- `PLAN.md`'s references to #914 comments are not classified.
- With those two gaps, the `RESULT.md` sentence "no claim of this record uses a part of a comment that is not excerpted there" is not yet true.

The commit changes `RESULT.md` and adds `sources/` (nine `.txt` files and `SOURCES.md`). Nothing else changed.

## 1. Bytes and digests

I fetched the four comments through the REST API and read the JSON `body` field. Each comment matches `SOURCES.md` on all of the following:

| Comment | Bytes | Lines | SHA-256 | created = updated | Author |
|-|-|-|-|-|-|
| 7630079255 | 25701 | 314 | `02441529…0a530` | 2026-12-11T18:08:12Z | `amaybaum` |
| 7621876442 | 15163 | 135 | `e9186eca…be075` | 2026-12-11T13:24:05Z | `amaybaum` |
| 7628750296 | 36653 | 467 | `a5e9fa0f…7cad0` | 2026-12-11T17:23:26Z | `amaybaum` |
| 7600653718 | 40683 | 181 | `3f9fb6d8…f4e2de1` | 2026-12-10T21:14:24Z | `amaybaum` |

I followed the `SOURCES.md` recipe: `'\n'.join(body.split('\n')[a-1:b]) + '\n'`. All nine excerpt files equal the stated lines byte for byte, and each has the stated SHA-256.

## 2. Trace of the comparisons with the sources

Inside the excerpts:
- **Finding 1, all four targets.** The L1 scope sentence is inside `7630079255-L130-190`.
- **Findings 4 and 5.** (H1)–(H4), the branch clause and `adaptive.py` part 1 appear in A2 and in the A4 table, both inside `7600653718-L17-75`.
- **The P column of §1.** Each review level is inside its status excerpt:
  - L1: `7630079255-L10-27`;
  - L2: `7621876442-L5-15`;
  - L3: `7628750296-L11-36`;
  - L4: `7600653718-L1-15`, line 7.
- **`STATEMENTS.md`, every target.**
  - The Source paragraphs.
  - L2's "A: local", access standard and §6 classification.
  - L3's A5, the no-self-term statement and the Unresolved coarse maps.
  - L4's points 2 and 5, and (H2) as H-ISO-glob violated by fixed-rest preparations.
  - The OI-SCALE-1 gain, and the triangle remark.

Not inside the excerpts:
- **`STATEMENTS.md:62–63`**, "OBS-SAMPLE §0 records it as exact for the selected update". This uses §0, comment 7630079255 lines 70–72.
- **`STATEMENTS.md:66–67`**, "neither the class nor the weighting is derived (OBS-SAMPLE §1, §4)". This uses §1, lines 86–91 ("The open choices are the weighting, the reference class and the seed"), and §4, lines 194–209 ("What symmetry does not fix" and the self-location principle).
- **`STATEMENTS.md:323–324`**, "non-coset ready laws or partial violations (A4, A8)". This uses A8 of comment 7600653718 (lines 114–119), and A7 item 2 for non-coset laws (line 107). Neither is excerpted.
- **`PLAN.md:20–24`, `:63–66`.** These cite #914 comments 7596688569 and 7617459502, and summarize 7600653718's steps. `RESULT.md` does not classify them.
- **Not-formalized lists** (`STATEMENTS.md:328–331` and `RESULT.md` §1, U column). These name Proposition B, A4–A8, Part B and Part C by identifier only, to mark them outside the record's claims. They make no comparison of content. The classification should say so (S-3).

## 3. Minimality (note, not a blocker)

The material is about 38 KB in total, and the extra is modest. Parts are excerpted that no claim uses:
- summary items 2–5 in `7600653718-L1-15`;
- §3 item 4 (asymptotic randomization) in `7630079255-L130-190`;
- the excited-sector, revival, other-seed and universality paragraphs in `7628750296-L235-331`. Only their labels are used, as scope boundaries.

## 4. Sensitive data

I scanned all nine excerpts. None contains:
- an e-mail address, an IP address or a URL;
- a token or key pattern, a signed-URL parameter or a private-key block;
- a carriage return, or any control or format character other than newline.

The only account name is the owner handle `amaybaum`, which the repository already quotes throughout.

## 5. `RESULT.md` edits

- **The reclassification as support on `main`** is accurate for the claims it names. Its closing clause, "no claim of this record uses a part of a comment that is not excerpted there", is not yet accurate (section 2). It also names only `RESULT.md`'s claims, although `STATEMENTS.md` also compares with the sources.
- **The Preservation paragraph.**
  - The conditions it states match §A.46 item 8:
    - result;
    - scope;
    - review;
    - accountable Issue;
    - verification status and remediation;
    - a separate owner decision to merge.
  - It does not say that the reviews are evidence of review rather than independent mathematical verification (§A.46 item 8).
  - "anyone can re-establish them from `main`" holds only once the record has landed.
  - It does not claim that §A.42 item 8 tracing is complete, which is correct, given the gaps in section 2.
- **The B-7 line in §4** is accurate once S-1 to S-3 are applied.

## Required changes (exact text)

**S-1 (OBS-SAMPLE passages used by `STATEMENTS.md` L1).** Add three excerpts of comment 7630079255. They are made by the same recipe, and I computed their digests from the fetched body:
- `sources/7630079255-L70-72.txt`: lines 70–72, 281 bytes, SHA-256 `6221136fb94aad39c34d350cb8a2183e0c292102deb9596eee60741a5d2d1d35`;
- `sources/7630079255-L86-91.txt`: lines 86–91, 559 bytes, SHA-256 `54def65f6fb67089f91c81364802341fd88784c2fd53ef08318f42087d917c58`;
- `sources/7630079255-L194-209.txt`: lines 194–209, 1364 bytes, SHA-256 `fac1ea0aff4dd60bf477a6c76bde77fe861402828fb82f1b309ef9cc49b7c4e4`.

Add these rows to the 7630079255 table of `sources/SOURCES.md`:

```
| `sources/7630079255-L70-72.txt` | 70–72 | `6221136fb94aad39c34d350cb8a2183e0c292102deb9596eee60741a5d2d1d35` | §0, translation equivariance exact for the selected update (STATEMENTS L1, physical hypotheses) |
| `sources/7630079255-L86-91.txt` | 86–91 | `54def65f6fb67089f91c81364802341fd88784c2fd53ef08318f42087d917c58` | §1, the open choices: weighting, reference class, seed (STATEMENTS L1, physical hypotheses) |
| `sources/7630079255-L194-209.txt` | 194–209 | `fac1ea0aff4dd60bf477a6c76bde77fe861402828fb82f1b309ef9cc49b7c4e4` | §4, what symmetry fixes and does not fix (STATEMENTS L1, physical hypotheses) |
```

**S-2 (A4, A8).** In `STATEMENTS.md:323–324`, replace

> it says nothing about non-additive rules, non-coset ready laws or partial violations (A4, A8).

with

> it says nothing about non-additive rules, non-coset ready laws or partial violations of its hypotheses.

This is a statement of the theorem's own scope and needs no source content. Alternatively, excerpt comment 7600653718 lines 104–119 (A7–A8; 6600 bytes, SHA-256 `e382f72503af13f86a2c5b6ae3c6472ec0103121af0406973d600175fe811b53`) and add its row.

**S-3 (classification).** In `RESULT.md`, "References off `main`", replace the second bullet with:

> - Findings 1, 4 and 5, the P column of §1, and the Source paragraphs and source attributions of `STATEMENTS.md`: these compare the Lean or its scope with the sources, so each uses the source passages it names. Those passages are in `sources/`, copied byte for byte with their SHA-256 and the full comments' digests (`sources/SOURCES.md`). On landing, this is support on `main`; no such comparison uses a part of these comments that is not excerpted there.
> - The not-formalized lists name parts of the sources (Proposition B, A4–A8, Part B, Part C) by identifier only, to mark them as outside the record's claims: provenance.
> - `PLAN.md`'s inventory cites #914 comments 7596688569, 7600653718 and 7617459502. It is the planning inventory as drafted, and no claim of `RESULT.md` or `STATEMENTS.md` rests on it: provenance.

Make the matching edit to `sources/SOURCES.md`, first paragraph. Replace "(`RESULT.md`, Findings 1, 4 and 5 and the P column of §1)" with "(`RESULT.md`, Findings 1, 4 and 5 and the P column of §1, and the source attributions of `STATEMENTS.md`)". Replace "the rest of each comment is not used by any claim of this record" with "no comparison of this record with the sources uses the rest of each comment".

**S-4 (Preservation paragraph).** In `RESULT.md`, replace

> It has had independent non-author review (`reviews/`).

with

> It has had independent non-author review (`reviews/`). The reviews are evidence of review, not independent mathematical verification (§A.46 item 8); the mathematical verification is the kernel check.

and replace

> anyone can re-establish them from `main` by the Recipe.

with

> once the record has landed, anyone can re-establish them from `main` by the Recipe.
