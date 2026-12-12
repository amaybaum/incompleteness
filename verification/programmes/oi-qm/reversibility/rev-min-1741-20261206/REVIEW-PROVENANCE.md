# REV-MIN (#1741): provenance of the review record

`REVIEW.md` is the independent non-author result review of this record, the reviewer's original hand-back, recovered verbatim. No text is reconstructed.

| Item | Value |
|-|-|
| Reviewed head | `06fb2ffa5f861193ef8605f7697214ba5b163de1`, the record's first commit. The text names no head in words; its build check states the record tree as identical to that commit, and the old texts of its fixes F1, F4 and F6 occur at that commit and not after it |
| Verdict | REVISE, no kernel verdict changed; fixes F1–F9 and the two optional docstring fixes (`channel_enum.py`, `ForwardChannel.lean`) applied at `48d95dbdbc4ee7ee844355795b0b9185ef97ab62` |
| Time of the hand-back | 2026-12-06T20:24:34Z |
| SHA-256 of the original | `0d8f7f5cdb32e2e22c9a08d0ea49777356ee9c1732ea5b8759c573599d926dee` |
| Redactions | 2, under the rule below |
| SHA-256 of `REVIEW.md` | `dab86e17ec848fc2c738924fa3afd0e11cf98ee403c3cc014947129cd532a488` |

**Redaction rule.** The file is a byte copy of the hand-back. The only change is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept.

No other sensitive data was found in the text: no token, key, signed URL, IP or e-mail address. It contains no carriage return and no invisible character.

**Fix application.** The new texts of F1–F9 all occur in `RESULT.md` at `48d95dbd` and at the record's head `98fe7c7e23a5039eed3ba75a4d790828d3f19c2f`, and the old texts checked do not.

Handling of this recovered text: owner approval of the integration plan, #914 comment 7495103686 (`amaybaum`, 2026-12-07T20:26:01Z): "Approve the recovered review-text handling for REV-MIN and REV-RED, including the documented path redactions, digests and Standing corrections."
