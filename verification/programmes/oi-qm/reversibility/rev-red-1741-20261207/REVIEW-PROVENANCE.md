# REV-RED (#1741): provenance of the review record

`REVIEW.md` is the independent non-author result review of this record, the reviewer's original hand-back, recovered verbatim. No text is reconstructed.

| Item | Value |
|-|-|
| Reviewed head | `3a989f730c435a50a3a3f0800d817ba75c1d0119`, named in the text's heading |
| Verdict | ACCEPT WITH FIXES, no kernel statement, control or verdict changed; fixes 1–6 applied at `2ac7986f765d852fc538364405b8f24c578d58f9` |
| Time of the hand-back | 2026-12-07T09:37:34Z |
| SHA-256 of the original | `457908d6128e0da22582e7ee66e2b835129cf37a79881ae11b77f0421b32027c` |
| Redactions | 1, under the rule below |
| SHA-256 of `REVIEW.md` | `5cc87210ec3caa5b431d4f76f8948ca66c0d9b938594d8b03ae7babf0df26746` |

**Redaction rule.** The file is a byte copy of the hand-back. The only change is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept.

No other sensitive data was found in the text: no token, key, signed URL, IP or e-mail address. It contains no carriage return and no invisible character.

**Fix application.** The new texts of fixes 1–6 all occur in `RESULT.md` at `2ac7986f` and none at `3a989f73`; the open item the review names is resolved in `RESULT.md` §8.

Handling of this recovered text: owner approval of the integration plan, #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z): "Approve the recovered review-text handling for REV-MIN and REV-RED, including the documented path redactions, digests and Standing corrections."
