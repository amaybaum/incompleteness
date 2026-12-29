# REUSE, third card: the repair device rebuilt. Everything asked for agrees
Own program dev.cpp from the text of BUILD's REPORT-2 and REPORT-3; full.py and stream.py not opened. 2.5 s used.
## 1. Single faults (ALL CASES) and contact orders
| device | faults | record lost | BUILD |
|---|---|---|---|
| old look-up, one reading / three readings | 1,248 / 5,664 | 24 / 72 | 24 / - |
| **new, one reading / three readings** | 1,248 / 5,664 | **0 / 0**, clean again within four cycles | 0 / 0 |
| new without agreement of two cycles | 1,248 | 280 | 280 |
| new look-up, contacts in the order cell 1, 2, 3, 4 | 1,248 | 24 | 18, for an order that isn't named |
All 24 are the p of the stream cell changed right after its second contact, as BUILD says. **16 of 1,296 orders** give the 8 two-cell errors 8 signs of their own; BUILD's printed order is one of them. All 16 are one and the same split: they differ only in which half comes first.
## 2. Life, clean stream (1,000 losses each; 400 for .0001 and for the last row)
| e | .003 | .001 | .0003 | .0001 |
|---|---|---|---|---|
| new: mine / BUILD | 227±6 / 222 | 1,300±40 / 1,353 | 13,291±409 / 13,341 | 108,474±5,197 / 110,092 |
| old: mine / BUILD | 210 / 204 | 1,093 / 1,154 | 8,385 / 8,333 | 40,351 / 44,138 |
| new, 10% spoilt, three readings | - | 741 / 747 | 5,472 / 5,481 | - |
life x e^2 levels off for the new device (.0020 .0013 .0012 .0011) and keeps falling for the old one. "Beats a bare cell below e of about .0013" fits.
## 3. Limit and clean digits
- **The limit holds as described.** p of the block enters only inside the four checks; no rule shows p of a stream cell. Own linear forms, 300 random plans with up to 30 extra contacts by observers: never both record digits (SAMPLED). CONTROL, stream p known: both in 292 of 300.
- **The mark "closed" is assumed perfect, and REPORT-3 doesn't list it** among its perfect things. If noise can open a spent cell, its p can be shown. That hurts the limit, not the repair, so the life table wouldn't notice. It must be named.
- **Exchange with the register needs no clean digit:** the old fact leaves with the cell. All order comes in as x of the stream cells: 4 digits per cycle (12 with three readings). This is counted. The 8 (24) register digits must be clean once, at the start.
- **Majority, look-up and shift use up none as ONE step** (facts choose a shift; one-to-one). But that step looks at 8 or 24 digits and moves up to two cells. From two-particle contacts it needs clean working digits; they can be returned if nothing goes wrong, and must be renewed under noise. **Not counted.** BUILD names the untested look-up, not this need.
## What the text left open (guessed; the results fit)
The count 1,248 comes out if the stream cell isn't shifted in the tick of its exchange (it has left). "Agree" compares each cycle with the one before. "Lost" = the look-up would leave a wrong record. The 32 spare signs get any two-cell error. A tie among three readings counts as 0. One sentence each would be enough.
