# REV-III (#1741): provenance of the review record

`REVIEW.md` is the independent non-author result review of this record, as the reviewer handed it back.

| Item | Value |
|-|-|
| Reviewed head | `412ff4a26216abf4ab9ecb5eae1934510ff96af3` |
| Verdict | ACCEPT WITH FIXES; fixes 1–9 applied at `e8d72a113b2a59069f63e83478bceb7804e66131` |
| Time of the hand-back | 2026-12-07T13:23:42Z; the text was written to a file, last modified at 2026-12-07T13:23:29Z |
| SHA-256 of the original | `e888323f5d9019601c4bd31ce8448bb51985a9ad8d893eb30d0a47798c15dde9` |
| Redactions | 0, under the rule below |
| SHA-256 of `REVIEW.md` | `e888323f5d9019601c4bd31ce8448bb51985a9ad8d893eb30d0a47798c15dde9`, the same as the original |

**Redaction rule.** The file is a byte copy of the hand-back. The only change permitted is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept. This text contains no such path.

No other sensitive data was found in the text: no token, key, signed URL, IP or e-mail address. It contains no carriage return and no invisible character.

**Fix verification.** The integration's independent review (#1808) found the text of each of fixes 1–9 at `e8d72a11`, matched modulo hard line wraps; fix 8 is applied by its stated alternative, the sentence appended to `CENSUS.md` §1's Outcome.
