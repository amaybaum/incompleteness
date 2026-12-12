# REV-FR (#1741): provenance of the review record

`REVIEW.md` is the independent non-author result review of this record, as the reviewer handed it back.

| Item | Value |
|-|-|
| Reviewed head | `123b66f9305e4ce3bd79715066295d9a5d69b074` |
| Verdict | REVISE: four wording fixes, no verdict changed; applied at `6944afc7d96158f105254bc2f5eb9b2617385b59` |
| Time of the hand-back | 2026-12-06T18:17:06Z |
| SHA-256 of the original | `fa908db4db9ceaf29552fa2f3e50eff30114f1a5a87596907ec60b0c8ba43995` |
| Redactions | 1, under the rule below |
| SHA-256 of `REVIEW.md` | `3e3c7b2e43b5a91cd85956ad2f950ad27c2592d3e9a0a85e1b52f22d84ad46ec` |

**Redaction rule.** The file is a byte copy of the hand-back. The only change is that each local file-system path is replaced by the string `[local path redacted]`. A path is a maximal run of characters that begins with a path separator, the three letters "tmp" and a second path separator (the root of the session's temporary directory), or with the name of the reviewer's working folder followed by `/`, and contains no space, backtick, colon or closing parenthesis. Names that follow a redacted path and do not themselves begin a path are kept.

No other sensitive data was found in the text: no token, key, signed URL, IP or e-mail address. It contains no carriage return and no invisible character. The text quotes two bang sequences in its hygiene line, inside code spans; the quotation is kept verbatim.

Preservation of the review text and its redaction: owner decision at #914 comment 7494279551 (`amaybaum`, 2026-12-07T19:56:36Z): "Preserve the original review text, with only the local path redacted. Document the redaction and record the digest."
