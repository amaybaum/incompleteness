# DRAFT — stale-edit inventory (paper only; nothing adopted or applied)

Companion to `PREP.md` (finding F-2). It lists the edits of the frozen plan `4c79be64` and of the O-13 adoption whose
`old` text is absent at `main` `9be526b6458c53bb7801d094227ec27503121269`. This is a drafting measurement: the final
H is not chosen, and every classification is re-checked at H by the §9 reconciliation. Every re-cut below is
**PROVISIONAL**. None is adopted or applied. O-13 binds D402–D412 by their old and new sha256 at `53c6601a` ("Any
change to the old or new bytes of D402–D412, and any further edit, needs a new owner decision", #1169 comment
7132479512). A redraft of a P edit "may not change a replacement's claim, scope or class without a new review"
(PREREG §9 step 3). The ten P edits are among the 399 ledgered splices that the owner protects: #1169 comment 7093128173 states "No change to the ledger base H `53c6601a…`, the 399 ledgered splices or any scientific conclusion is authorized", and the O-13 adoption restates that the ledger base H and the 399 ledgered splices "remain unchanged and protected", superseding only "or any scientific conclusion", for D402–D412 only. No record found supersedes the 399-splice clause. Withdrawing or re-cutting D184, D185, D255, D256, D366, D369, D375, D376, D385 or D386, and re-pinning the splices at a new H, therefore needs the owner to supersede that clause for exactly those edits. §9 step 3 provides for redrafting, not for withdrawal.

**Recipe.** `python3 -I scripts/stale.py <dir> <ids> out.json` from this directory's `scripts/`, with `<dir>` holding the
plan worktree as `wt/` and the r5 copy of `new-edit-records-D402-D412.json` as `r5/`. It finds, for each edit, the
first first-parent commit on `53c6601a..9be526b6` after which `old` no longer occurs exactly once. The current texts
were read from the word diffs of those merges and checked by count at `9be526b6`. Every replacing sentence below
occurs once in the chapter and once in `FULL.md`, so the chapter/FULL pairs stay byte-identical on `main`.

Classes:
- **met**: `main` already carries the edit's purpose, so the edit is withdrawn;
- **re-cut**: the purpose is not met, and the edit is re-anchored on the new `old` bytes;
- **obsolete**: the site was rewritten to a different, later correction, and the edit no longer applies.

## 1. Inventory

| Edit | File (site at H) | old sha256 (at `53c6601a`) | Changed by | Text at `main` | Class | PROVISIONAL proposal |
|---|---|---|---|---|---|---|
| D184 | `book/ch19-open-problems.md` (:212) | `df818423…` | #1591 `9af64292` | "…classical probability — constrain the class." | met | Withdraw. `main` equals D184's `new` for this clause (`new` sha256 `ba6bd5ef…`, which occurs at `main`) |
| D185 | FULL mirror of ch19:212 | `df818423…` | #1591 | as D184 | met | Withdraw, with D184 |
| D255 | `book/ch09-universality.md` (:104) | `33faa640…` | #1591 | "The universality-class results of this section rest on commitments of three kinds, none of which by itself defines membership in the class, …: …; finiteness, a sufficient condition used only by the results that name it; and the observer conditions C1–C4 … They are organized as follows." | obsolete | Withdraw. The edit's purpose, that finiteness is not a sixth membership property (review F8), is carried by the rewritten sentence: no count, and finiteness is a scoped sufficient condition. Its "for the finite OI class … stated first, is that class's scope" framing is not on `main`. Re-read with D172, the next paragraph's edit, whose `old` is still present |
| D256 | FULL mirror of ch09:104 | `33faa640…` | #1591 | as D255 | obsolete | Withdraw, with D255 |
| D366 | `papers/Substratum.md` (Remark, uniqueness claim) | `5058bd82…` | #1607 `ebf190ae` | "decoupled deep-sector enlargement of arbitrary size" ("finite" removed) | re-cut | old′ = "decoupled deep-sector enlargement of arbitrary size" (once at `main`, sha256 `ec1627a9…`); `new` unchanged (`9193dca5…`). #1607 met the removal of "finite"; D366's "by a normalized factor of any cardinality with bijective dynamics" is not on `main` |
| D369 | `papers/Structure.md` (Level G3) | `7470d221…` | #1607 | "uniform hidden-coordinate relabelling and independently prepared decoupled ancillary enlargement as exact invariances" | re-cut | old′ = that text (once, `3a8beb1e…`); `new` unchanged (`060d1aec…`). The finite-$\mathcal{C}_H$ scope on relabelling (F4) is not on `main` |
| D375 | `book/ch02-substratum.md` (:134) | `d2f7b2aa…` | #1607 | "uniform hidden-coordinate relabelling and independently prepared decoupled enlargement preserve the coherent family" | re-cut, new bytes change | old′ = that text (once, `4f5253db…`). D375's `new` keeps "finite decoupled enlargement", which #1607 deliberately removed (Theorem 24(iii), any cardinality). new′ = "uniform hidden-coordinate relabelling of a finite $\mathcal{C}_H$ and independently prepared decoupled enlargement preserve the coherent family". A changed replacement, so it needs a new review (§9 step 3) |
| D376 | FULL mirror of ch02:134 | `d2f7b2aa…` | #1607 | as D375 | re-cut, new bytes change | as D375 |
| D385 | `book/ch04-methodology.md` (:172) | `f52c2082…` | #1607 | "Uniform hidden relabelling and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24]." | re-cut, new bytes change | old′ = that text (once, `85395ff6…`). new′ = "Uniform hidden relabelling of a finite $\mathcal{C}_H$ and an independently prepared decoupled enlargement give exact examples [Substratum Theorem 24]." Same reason as D375 |
| D386 | FULL mirror of ch04:172 | `f52c2082…` | #1607 | as D385 | re-cut, new bytes change | as D385 |
| D402 | `papers/SM.md` (:1394, part 1) | `227117bc…` | #1589 `c31d739c` | "they hold for every bijection satisfying the assumptions of the local spatial and gauge construction (§2.3)." | re-cut or obsolete (owner) | (a) old′ = that sentence (once, `8d53771e…`) with `new` byte-identical to the adopted D402 (`ac5a1b85…`). Only `old` changes, and the adopted text, with its statement that it is not established whether the entries require finiteness, is kept. (b) Withdraw, taking #1589's later wording as the correction. #1589 removes the undefined count but does not state the open finiteness question that O-13 adopted. D403 (part 2) still applies at `main` |
| D404 | `book/ch09-universality.md` (:137, Tier 2) | `8eb676bc…` | #1591 | "Tier 2 results are derived for the substratum's lattice realization, conditional on the construction inputs stated with each result below; they include the Level G2 structural content of §9.2 (Chapters 5–6)." | obsolete | Withdraw. The count is gone, replaced by #1591's own wording |
| D405 | FULL mirror of ch09:137 | `8eb676bc…` | #1591 | as D404 | obsolete | Withdraw, with D404 |
| D406 | `book/ch19-open-problems.md` (:198) | `9890b8e5…` | #1591 | "(an assumption about the initial state, beyond the empirical isotropy input E4, which concerns the dynamics)" | obsolete | Withdraw. #1591 replaced the parenthesis with a different statement |
| D407 | FULL mirror of ch19:198 | `9890b8e5…` | #1591 | as D406 | obsolete | Withdraw, with D406 |
| D408 | `book/ch19-open-problems.md` (:212) | `085a5e05…` | #1591 | "The reconstruction's model-class assumptions (bounded coupling, center independence, linearity and background independence, with the nearest-neighbor restriction and the cubic lattice; Chapter 2) and the construction inputs of Chapters 5–7 narrow it further, …" | obsolete | Withdraw. The count is gone, with a different list from D408's |
| D409 | FULL mirror of ch19:212 | `085a5e05…` | #1591 | as D408 | obsolete | Withdraw, with D408 |

## 2. Overlaps between the two sets

- **ch19:212 and its FULL mirror:** D184/D185 (P) and D408/D409 (O-13) are adjacent sentences of one paragraph, both
  rewritten by #1591. The paragraph is HP site 339 (ch19) and 131 (FULL) of the site map (`DRAFT-MERGES-HP.md`).
- **ch09 §9.2–§9.3:** D255/D256 (P, :104) and D404/D405 (O-13, :137) are different paragraphs, both rewritten by #1591.
  D255's paragraph is HP sites 297/89. D172 (P, the Finiteness paragraph that follows :104) still applies.
- **SM:1394:** D402 (stale) and D403 (still applicable) are parts 1 and 2 of one paragraph, adopted together. Part 2
  needs no re-cut, but its sentence follows part 1. Withdrawing D402 under (b) leaves D403 applying after #1589's
  part 1.
- Every pair above is a chapter/FULL mirror pair. A withdrawal or re-cut applies to both members (§11 item 8; AGENTS.md
  §A.14).

## 3. What the re-cuts would change

- Withdrawals (D184, D185, D255, D256, D404–D409) remove edits and splices only. They change no `new` text that
  remains. For D404–D409 the O-13 adoption no longer applies to those edits once their site is gone. Recording the
  withdrawal needs the owner's O-13 decision (O-6). For D184, D185, D255 and D256, and for every P re-cut, it also
  needs the owner to supersede the 399-splice protection for exactly those edits (O-6 (vi)).
- Re-cuts that keep `new` byte-identical (D366, D369, D402 under (a)) change only `old` and its splice. The adopted or
  reviewed replacement text is unchanged.
- Re-cuts that change `new` (D375, D376, D385, D386) drop one word, "finite", to keep #1607's correction. They need a
  review under §9 step 3. They are P edits, not O-13 edits.

Counts after the PROVISIONAL proposals, if all are adopted: P keeps 401 − 4 = 397 edit records, with 6 re-cut; O-13
keeps D402 (re-cut, option a) or none of D402/D404–D409 (option b), plus D403 and D410–D412.
