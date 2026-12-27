# REV-IV-C (#1741): provenance of the review record

`REVIEW.md` is the independent non-author result review of this record (REV-IV's result reviewer, reused), as the reviewer handed it back. It is one text with two parts: the review of head `4678b93c` and, in its §6, the second check of head `77e653ff`, which records `layer0-b`.

| Item | Value |
|-|-|
| Reviewed heads | `4678b93c13b48a8b18c0fec1f6641209379b09bd`; second check `77e653ff1d9b36fd85ed2cd425da1972fa570120` |
| Verdict | ACCEPT WITH FIXES at `4678b93c` (`classes-U`, `layer0-a`, `layer0-c` ACCEPT; `layer0-b` no verdict); fixes 1–5 applied in the reviewer's exact text at `77e653ff`; `layer0-b` ACCEPT at `77e653ff`, recorded at `2fbec1153bda74ac66d2540e8b464c424b2d6411` |
| Time of the hand-back | 2026-12-07T18:50:55Z for the review of `4678b93c`; 2026-12-07T18:52:17Z for the second check; the text was written to one file, last modified at 2026-12-07T18:52:10Z |
| SHA-256 of the original | `686cb05179b3810f7a653bc66546436d378e3f9231da96d347b77d279e201235` |
| Redactions | 0, under the rule below |
| SHA-256 of `REVIEW.md` | `686cb05179b3810f7a653bc66546436d378e3f9231da96d347b77d279e201235`, the same as the original |

**Redaction rule.** The file is a byte copy of the hand-back. The only change permitted is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept. This text contains no such path.

No other sensitive data was found in the text: no token, key, signed URL, IP or e-mail address. It contains no carriage return and no invisible character.

The reviewer's verdicts are recorded in `comp/review_result.tsv` (`classes-U`, `layer0-a`, `layer0-b`, `layer0-c`) and in the (W) rows of `comp/controls_u.tsv`. Those files are unchanged; this text is their source.
