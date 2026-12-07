# REV-IV (#1741): provenance of the review records

Two review texts are landed, each as the reviewer handed it back: `REVIEW-PREMISE.md`, the premise review of plan §4 and §12, and `REVIEW.md`, the result review of plan §12, whose three cycles are one text.

| Item | `REVIEW-PREMISE.md` | `REVIEW.md` |
|-|-|-|
| Reviewed head | `728e5eba956875320ed2a86bcc53c7ae507777d6` | cycle 1 `728e5eba956875320ed2a86bcc53c7ae507777d6`; cycle 2 `0c0530a4f7ddee972fb9399925586b3bf93c0281`; cycle 3 `ab1b1393c45092902163d7d266e7a449de2409bd` |
| Verdict | 31 premises: 28 VALIDATED, 3 VALIDATED NARROWER, none NOT VALIDATED | cycle 1 REVISE (T5 failed); cycle 2 REVISE (T5 failed again); cycle 3 ACCEPT WITH FIXES (one wording fix), applied at `c9db9687c1398a37bf44222075cdf6e8b1502bf3` |
| Time of the hand-back | 2026-12-07T15:26:06Z; the text was written to a file, last modified at 2026-12-07T15:25:49Z | cycle 1 2026-12-07T15:27:47Z, cycle 2 2026-12-07T16:07:36Z, cycle 3 2026-12-07T16:14:10Z; the text was written to one file, last modified at 2026-12-07T16:13:58Z |
| SHA-256 of the original | `58cefe682bfdf42b210267fcbefd979a2af377ed92414081c6e45604900ef03f` | `f132ee1ac8d3278fe25b61a88326f24e0408db5684e68a3209e046e4ead47333` |
| Redactions | 0 | 6 |
| SHA-256 of the landed file | `58cefe682bfdf42b210267fcbefd979a2af377ed92414081c6e45604900ef03f`, the same as the original | `0cb9ffa8db789831d8a36540a2e4deb43b4c7558f96519be0c896a52ce68818b` |

**Redaction rule.** Each file is a byte copy of the hand-back. The only change is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept.

No other sensitive data was found in either text: no token, key, signed URL, IP or e-mail address. Neither contains a carriage return or an invisible character.

The premise verdicts and the accepted result-review items are transcribed by the writer into `comp/review_premise.tsv` and `comp/review_result.tsv`, and the reviewer's T5 record is `comp/review_T5.tsv` (`RESULT.md` §9). Those files are unchanged; the texts above are their source.
