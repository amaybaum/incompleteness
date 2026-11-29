# DRAFT: reconciliation of H = `feca0cd4` (G1 item 3, first bullet; paper and exact-string checks only)

Companion to `S32-PROPOSED.md` §32.2. Old ledger base `53c6601a10419b6b333cc992474272501ab542af`; new base
H = `feca0cd4368d8845ea9570f77844df19098b81d8`. Nothing here is adopted. The checker runs of PREREG §9 at H are step D2
of the route and are not recorded here.

## 1. Merges since the old H

49 first-parent commits on `53c6601a..H`. 19 change `papers/`, `book/` or a ledgered path. The table is §32.2 step 1
(full ids there). It agrees with `../DRAFT-MERGES-HP.md` §3, extended by the AGENTS.md merges, #1578 and the PDF-only
merges #1590 and #1613. It also agrees with the coordinating session's independent check of H. Ledgered files changed
on the range, 17 of the 44:

- `AGENTS.md`: #1552, #1553, #1554, #1566, #1599, #1600, #1610, #1615 and #1633;
- FULL: #1560, #1580, #1582, #1591 and #1607;
- `appendix-c`, `ch01`, `ch07` and `ch18`: #1560, #1580 and #1582;
- `ch02` and `ch04`: #1607;
- `ch09`: #1560, #1580, #1582 and #1591;
- `ch19`: #1591;
- `Computation` and `Methodology`: #1607;
- `Main`: #1560, #1580, #1582 and #1606;
- `SM`: #1560, #1580, #1582, #1589 and #1606;
- `Structure`: #1606 and #1607;
- `Substratum`: #1560, #1580, #1582 and #1607;
- `verification/lean/edge_rigidity_probe.py`: #1578.

#1635, which is H itself, changes only three files under `verification/programmes/oi-qm/reconstruction/lift-914-20261128/`.
None of them is a ledgered file or under `papers/` or `book/`.

**#1633 and O-14.** #1633 (`9be526b6`, merged 2026-11-27T14:22:02Z) changed `AGENTS.md` after DP-1's suspension of
merges affecting ledgered paths (#1169 comment 7214186738, 09:01:16Z). The owner's answer to O-14 was first recorded as
"yes" (#1477 comment 7239387841, 2026-11-28T12:40:21Z). The owner then corrected the record (#1477 comment 7239412802,
2026-11-28T12:42:34Z): "#1633 should be recorded as an exception explicitly resolved by the owner now, unless evidence
establishes that an exception was granted before its merge". That comment finds no prior exception, and states that
the owner resolved #1633 on 2026-11-28 as an explicitly granted exception. `AGENTS.md` is re-pinned at H.

**Deferred defects outside A1.** #1574 (SM:264/268) and #1571 (ch05:13 = FULL:1328) are pre-existing defects in H's
text. Their corrections are deferred by owner decision until the retirement lands (#1169 comment 7182986451). No edit
of the re-cut list has a splice on SM:258–271, ch05:12–14 or FULL:1327–1329 (checked at H). The retirement neither
discharges nor certifies them.

## 2. Edit applicability at H

`at-h-uniqueness.json` (`scripts/check_at_h.py`) covers the 401 records of P and the 11 O-13 records. For each it
gives the number of occurrences of `old` at H:

- **Stale.** Exactly 17 records have no occurrence at H: D184, D185, D255, D256, D366, D369, D375, D376, D385 and
  D386 (P), and D402 and D404–D409 (O-13).
- **Applicable.** All other 391 P records occur exactly once, including the retained D032 and D039. So do D403 and
  D410–D412. Their old and new sha256 equal the values O-13 adopted.
- **Not applying at H.** No edit other than the 17 fails to apply.

The dispositions are in `stale-edit-records.json` (`scripts/recut.py`). Each record gives:

- the file;
- P's `old` and `new` with their sha256;
- the first-parent merge after which P's `old` stops occurring once;
- for a re-cut: the new `old`, which occurs exactly once at H, with its line, byte span and sha256; the new `new` with
  its sha256; and whether `new` is unchanged.

After the re-cut, the list has 402 records: 400 splices in 44 files plus the two retained records. No two spans
overlap at H.

## 3. Splice classes

`splice-classes-at-h.json` (`scripts/reconcile_sim.py`) classifies the 399 splices of the ledger of §31.21. A moved
splice is explained by the net byte length of `git diff -U0` hunks wholly before it in its file:

| Class | Count |
|---|---|
| Unchanged | 188 |
| Moved, explained | 196 |
| Same bytes, line changed outside the splice | 5 (D056 by #1607; D170–D173 by #1591) |
| Withdrawn | 4 |
| Re-cut | 6 |
| Unexplained | 0 |

D402, D403 and D410–D412 are added splices. D403 and D410–D412 lie on SM:1394, which #1589 changed outside their bytes.
