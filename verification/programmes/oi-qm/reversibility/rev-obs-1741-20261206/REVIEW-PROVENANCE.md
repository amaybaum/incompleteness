# REV-OBS (#1741): provenance of the review record

`REVIEW.md` is the independent non-author result review of this record, as the reviewer handed it back.

| Item | Value |
|-|-|
| Reviewed head | `6aa2730297416f901a105addf79628dca3da25b9` |
| Verdict | ACCEPT WITH FIXES, no kernel verdict affected; fixes F1–F8 applied at `02d0f066929e579c8353a649d6b5b658d5162da6` |
| Time of the hand-back | 2026-12-07T04:51:10Z |
| SHA-256 of the original | `0a3d227671bc9e105c7ad12b1b016097b9fc92f8c3ab354529a517ac995cba11` |
| Redactions | 4, under the rule below |
| SHA-256 of `REVIEW.md` | `e5d6f479d75b42d6ec28225d307d609834efa879b2ac8ae879caee41da5d4215` |

**Redaction rule.** The file is a byte copy of the hand-back. The only change is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept.

No other sensitive data was found in the text: no token, key, signed URL, IP or e-mail address. It contains no carriage return and no invisible character.
