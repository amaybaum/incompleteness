# H5 evidence package: independent assessment, revisions 0–4

Working research evidence exchanged between investigators on a temporary branch. It is not
part of the manuscript or the verification records, establishes no claim, and is not proposed
for merge.

**Status of the contents.** Proposals, assessments and hand derivations by one investigator.
The derivations of revisions 2–4 are paper arguments. Some have been checked by a second
party's advisory reviews, which are not in this directory; the results marked "new" in
`ASSESSMENT-r4.md` have had no review. The only computations are the four scripts under
`checks/`, run once for the first revision; their exact outputs are under `checks/out/`. No
later revision ran a computation.

## Reading order

1. `ASSESSMENT-r4.md`: current state. Verdicts on the revision-3 review, new results,
   physical-access analysis of the four-site finding, corrections accepted.
2. `NEXT-r4.md`: proposed next investigation. A proposal only; nothing in it has been run.
3. `ASSESSMENT-r3.md`: the two findings N1 and N2 and the question Q\* that revision 4
   addresses. Read with the corrections in `ASSESSMENT-r4.md` §6.
4. `PROPOSAL-r2.md`: definitions (the bound, the regions, the preparation classes, the
   conjectures) used by everything later. `ADDENDUM-r2.md` lists what changed from revision 1.
5. Earlier material, kept unchanged for the record: `REPORT.md` (the original independent
   assessment), `ADDENDUM.md`, `PROPOSAL.md`, `ADDENDUM-r1.md`, `PROPOSAL-r1.md`.
6. `REPRODUCE.md` with `checks/`: how the first revision's numbers were produced.

Later files correct earlier ones. In particular, the statement in `ADDENDUM.md` item 4 and
`PROPOSAL.md` that the trilemma is false was wrong and is withdrawn in `ADDENDUM-r1.md`; the
trilemma is an open conjecture.

## Integrity

Each revision added files and changed none. The five lists `SHA256SUMS`, `SHA256SUMS-r1`, …,
`SHA256SUMS-r4` each cover the files present at that revision (12, 14, 16, 17 and 19 files)
and all verify against this directory:

```sh
for l in SHA256SUMS SHA256SUMS-r1 SHA256SUMS-r2 SHA256SUMS-r3 SHA256SUMS-r4; do sha256sum -c "$l"; done
```

`archives/oi-qm-independent-assessment-20261216-r4.tar.gz` is the cumulative archive from
which this directory was extracted (24 members). Its SHA-256 is
`d38987e24ca81c3ea247e373a06ead239f9f38f28f60c8900d05237419f44023`.

This README is not covered by the lists.
