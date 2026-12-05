# Preservation of the Lean A1 dependency audit

**Accountable issues.** [#1477][i1477] (closed) and [#1169][i1169]. **Guiding pull request.** [#1542][pr].

**Landing basis.** AGENTS.md §A.46 item 8. Preserve a read-only audit record that a frozen record on `main` cites as its source: the A1 retirement preregistration (`a1exit-deletion-20261121/PREREG.md`, line 6249) and its `edits.json` and `ledger.json` cite "#1542 at `f9e91692`, AUDIT.md §6, rows R-7 and R-8". That commit is not reachable from `main`; this merge makes it reachable.

**Goal link (§A.47).** As stated in AUDIT.md: serves the A1 retirement of #1169 (accountable Issue #1477), deciding whether removing total finiteness as a global posit leaves any kernel statement, hypothesis, docstring or registry entry that the retirement must change or re-prove.

## Result and evidence layer

From AUDIT.md §1 and §6, for Lean and the census registry at `main` `53c6601a` and the retirement plan at `607f7a61`:
- **No new proof obligation.** No Lean declaration takes `Substratum.A1` or `A1Realized` as a hypothesis; no Lean file declares an `axiom`; every finiteness the kernel uses enters as an instance binder on the declaration that needs it.
- **The plan's 36 Lean records are docstring-only:** the nine edited modules are identical outside comments, and every `old` string is unique at `main`.
- **The census passes** on `main` and on the simulated post-retirement tree.
- **Docstring corrections R-1 to R-8** (§6), of which R-2, R-3, R-7 and R-8 were directed into the plan's §31 corrections by the owner (#1169 c.7075564570, c.7075903147). R-7 was found by the independent review.
- **Identifier-migration candidates** (§5): listed only; renaming is a §A.48 item 3 migration.

Evidence layers: model-written; source reading and cheap local checks (AUDIT.md §7: the census tool, `audit_census_probe.py`, uniqueness and comment-stripped comparisons, grep for axioms). No Lean or Mathlib build; kernel statements are read from source, not re-checked. AUDIT.md §8 lists what is not claimed.

AUDIT.md describes the plan head `607f7a61` as "not on `main`". It is now an ancestor of `main`; the findings concern that head as audited.

## Exact contents and review history

| File | Commit | SHA-256 |
| --- | --- | --- |
| AUDIT.md | `7dc29bf2735dc3f43f6c7ce4e1da8e2d5e15cac7` | `cf96bf4427785e082266a6a02b24ff132673a94e0519fd21fb06917d803ba4be` |

- `d29a991a`: independent review (#1542 c.7075467292); disposition c.7075869302.
- `3e6967f8`: exact-head delta check (c.7075887345); disposition c.7075897257.
- `f9e91692`: second exact-head delta check, CONFIRMED (c.7075910392); this is the commit the frozen plan cites.
- `7dc29bf2`: third exact-head delta check, CONFIRMED (c.7075928680).

The difference between `f9e91692` and `7dc29bf2` is the "Disposition in the plan" paragraph of §6, which now quotes the owner records; rows R-7 and R-8, which the plan cites, are unchanged. A normal merge commit makes all four commits reachable from `main`.

## Verification status and remediation

| Claim or obligation | Current evidence | Accountable issue | Evidence that would close the gap |
| --- | --- | --- | --- |
| No new proof obligation; docstring-only edits; census passes | Source reading and local checks at the stated commits, with independent model review. | [#1169][i1169] | Each build re-checks the kernel; a Lean build at the post-retirement tree would confirm the source reading. |
| R-1, R-4, R-5, R-6 (not taken into the plan) | Recommendations only. | [#1169][i1169] | Separately authorized changes. |
| §5 identifier migrations | Candidates only. | #1482 | An owner-approved migration under §A.48 item 3. |

## Dependency trace (§A.42 item 8)

The audit's base is `main` at `53c6601a`; `main` at `111e5128` merges with the branch without conflict and the merge adds only this directory.

| Reference | Claim it accompanies | Landing classification |
| --- | --- | --- |
| Lean sources and registry at `53c6601a10419b6b333cc992474272501ab542af` | All findings | Support on `main`. |
| Retirement plan at `607f7a6108318a309f93dd0b8dbd44b4c9310015`, branch `research/a1exit-deletion-20261121` | The object audited | Support on `main`: the commit is an ancestor of `main`. The branch name is provenance. |
| Owner records #1169 c.7075274142, c.7075564570, c.7075903147 | Authorization; disposition of R-2, R-3, R-7, R-8 | Provenance of authority, quoted in AUDIT.md with author and time. |
| #1482 | §5 identifier migrations | Provenance. |
| PR #1542 comments listed above | Review history | Provenance of model review. |
| `f9e91692` (cited by the frozen plan) | Rows R-7, R-8 | Support carried by this normal merge. |

## Owner decisions

Authorization, owner `amaybaum`, #1169 c.7075274142, as quoted in AUDIT.md: "Lean dependency audit: read-only."

Preparation, owner `amaybaum`, recorded at #914 c.7428315943 (2026-12-05T00:30:07Z); quoted in part:

> Batches B and C: proceed with preservation and correction preparation.

> Retain separate approval requirements for merges, closures and manuscript changes.

[i1477]: https://github.com/amaybaum/incompleteness/issues/1477
[i1169]: https://github.com/amaybaum/incompleteness/issues/1169
[pr]: https://github.com/amaybaum/incompleteness/pull/1542
