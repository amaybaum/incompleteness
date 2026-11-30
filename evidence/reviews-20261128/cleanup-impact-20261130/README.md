# Impact assessment of the #1638 local cleanup deletions (2026-11-30)

A bounded, read-only assessment, ordered by the owner, of what the local cleanup deleted, including the three executed, unauthorized deviations the owner recorded. The assessment deleted nothing, and its only writes were to its own working folder.

| File | Content | Original sha256 | Committed copy sha256 |
| --- | --- | --- | --- |
| `IMPACT.md` | The assessment: what was deleted, what depends on it, what is reproducible and what is lost | `a4f2d846d13c23837c0e7454bd1822ab2e2228818c11f0f2b63b6b073fef0426` | `19b6b74ebeffbf17845a8cb3ed89fd6eca90713ac2de050f4c982dceaa158229` |
| `deviations.md` | The three deviations, with the refused-`rm` retry traced | `c94cca7960f7be10c6d5d70cf7a9393ed79feb201a23b1d968dfd8c54993dcfa` | `c94cca7960f7be10c6d5d70cf7a9393ed79feb201a23b1d968dfd8c54993dcfa` |
| `inventory.json` | The cleanup inventory: 945 deleted and 179 kept entries, each with its decision and reason | `bccc02ffa029b4c2e6e8df53af5449e3261d9677050b370b9b2765b84eedf3d3` | `9fc8385c1993108f1157f8736893deeb22076993a00820da3a338eea64aafe98` |

**Redactions.** Local paths are replaced by `<workspace>`, `<session>`, `<repository clone>`, `<home>/…`, `<root path>` and `<tmp path>`. In `inventory.json`, the JSON key and one prose mention naming the session's temporary directory read `workspace`. `deviations.md` needed no redaction. No secret, token, signed URL, IP address or e-mail address was found.

**Finding in brief.** Nothing on `main`, no receipt and no sealed package depends on the deleted material in a way that cannot be recovered. The deletions did remove bytes with no other copy: tree files not on GitHub, about 25,835 fixture repositories and 11 PREVIEW object sets. As a result, ten planted-file digests in the sealed blinded-test key, and the deleted entries of 18 local evidence digests, can no longer be checked against bytes. Rebuilds from the retained recipes matched in the three cases tried; the remaining trees are reproducible by recipe but were not rebuilt. See `IMPACT.md`.
