# Source excerpts for LEAN-CONSOLIDATION (#914)

This directory holds the passages of four comments on Issue #914 that the result's comparisons with
its sources use (`RESULT.md`, Findings 1, 4 and 5 and the P column of §1, and the source attributions of
`STATEMENTS.md`). Each `.txt` file is a
run of consecutive lines of the comment body, copied byte for byte, with one final newline. Only
these passages are preserved; no comparison of this record with the sources uses the rest of each comment.
The comments were read through the REST API on 2026-12-11. None had been edited after posting
(`updated_at` equals `created_at`).

**Check.** Fetch the body with `gh api repos/amaybaum/incompleteness/issues/comments/<id>` (the
JSON field `body`, not `--jq` output, which appends a newline). Then, in Python,
`'\n'.join(body.split('\n')[a-1:b]) + '\n'` for lines `a` to `b` has the SHA-256 given below and
equals the file's bytes. The full body has the SHA-256 and length given below.

Excerpting preserves content only. It changes no source's status: each source keeps the review
level its own excerpted status lines state.

## #914 comment 7630079255: OBS-SAMPLE

- Author account `amaybaum`; created and last updated 2026-12-11T18:08:12Z.
- Full body: 25701 bytes, 314 lines, SHA-256 `02441529a55d1222bd11952212d252da1adf95dc68b9eb23b9e8ada0013a0530`.

| File | Lines | SHA-256 | Used for |
|-|-|-|-|
| `sources/7630079255-L10-27.txt` | 10–27 | `768898a9956c337c41a1a255adb98db97988aa593bf4e384755f0675dd0cd60e` | the source's review status and evidence layers (RESULT §1, L1 P column) |
| `sources/7630079255-L70-72.txt` | 70–72 | `6221136fb94aad39c34d350cb8a2183e0c292102deb9596eee60741a5d2d1d35` | §0, translation equivariance exact for the selected update (STATEMENTS L1, physical hypotheses) |
| `sources/7630079255-L86-91.txt` | 86–91 | `54def65f6fb67089f91c81364802341fd88784c2fd53ef08318f42087d917c58` | §1, the open choices: weighting, reference class, seed (STATEMENTS L1, physical hypotheses) |
| `sources/7630079255-L130-190.txt` | 130–190 | `c2f387490b37f0063f95ea7d280bea9e14ef9c08f181da70ae9949ea4969ba9d` | §3, the spatial-sampling statements L1 formalizes (Finding 1) |
| `sources/7630079255-L194-209.txt` | 194–209 | `fac1ea0aff4dd60bf477a6c76bde77fe861402828fb82f1b309ef9cc49b7c4e4` | §4, what symmetry fixes and does not fix (STATEMENTS L1, physical hypotheses) |

## #914 comment 7621876442: RC-REC

- Author account `amaybaum`; created and last updated 2026-12-11T13:24:05Z.
- Full body: 15163 bytes, 135 lines, SHA-256 `e9186eca647bb8e04f960a0a4cf7428646438bc2196a4c148c2a0d69057be075`.

| File | Lines | SHA-256 | Used for |
|-|-|-|-|
| `sources/7621876442-L5-15.txt` | 5–15 | `b22a3c24bfbbfb9bd959f58c5473bf9ca9f87eca69f08a2334203d703221e933` | the source's review status (RESULT §1, L2 P column) |
| `sources/7621876442-L33-88.txt` | 33–88 | `62ba9faad0294a7db85eb4db48c1de9ce40c1bc4b19238d0e9af1e1f14521181` | §1–§4: B1 as recorded, the one-step state, record propagation, the signal formula and the exposure L2 formalizes (Finding 1) |
| `sources/7621876442-L107-114.txt` | 107–114 | `a047ab5fd591b32025bb8edbdad5a262cde36e342d0869296b8c27ec60934e9e` | §6, the classification, kept conditional (STATEMENTS L2) |

## #914 comment 7628750296: ASSESS-REC r3

- Author account `amaybaum`; created and last updated 2026-12-11T17:23:26Z.
- Full body: 36653 bytes, 467 lines, SHA-256 `a5e9fa0f48b81114573f161929d134944f977d6947f6bf60f5c648436207cad0`.

| File | Lines | SHA-256 | Used for |
|-|-|-|-|
| `sources/7628750296-L11-36.txt` | 11–36 | `9fd4bfa6c1686ba046e3fe51edd03ef98929a53e8ceb7d5effdc436bf68d1f38` | the source's review status and evidence layers (RESULT §1, L3 P column) |
| `sources/7628750296-L235-331.txt` | 235–331 | `5952019d5435cb051d20881bc8c1e0e2d50624339fb06d5c8fc5b16c8e152201` | §3, the parity lemma and its scope, which L3 formalizes (Finding 1) |

## #914 comment 7600653718: Theorem G (advisory analysis, part 1 of 2)

- Author account `amaybaum`; created and last updated 2026-12-10T21:14:24Z.
- Full body: 40683 bytes, 181 lines, SHA-256 `3f9fb6d854e1a894e14f29c39fe30ab6ae47301fd4c56cc68f4581e71e4f2de1`.

| File | Lines | SHA-256 | Used for |
|-|-|-|-|
| `sources/7600653718-L1-15.txt` | 1–15 | `50f8ea55633bcb803a0bb01610b3a29aa19799ec64cb63b064202c0d8766e50f` | posting, status and review of the advisory analysis (RESULT §1, L4 P column) |
| `sources/7600653718-L17-75.txt` | 17–75 | `ea16310ccf165fd4c931d53722b846638581bdc8970b7b8b63c10c2711bcd90b` | A1–A4: setting, hypotheses (H1)–(H4), the branch clause, the statement, the proof outline and the necessity witnesses, including the `adaptive.py` part 1 witness (Findings 1, 4 and 5) |
