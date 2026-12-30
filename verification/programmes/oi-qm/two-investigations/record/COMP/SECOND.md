# COMP: second assessment, on the coordinator's claims A to F (WIP / UNVERIFIED)
Written after reading MAIN's four programs, not NOTE.md. FIRST.md is unchanged. New programs: g.py, h.py (lib.py is a helper). "Gives" = a fixed function of all digits in a group of cells at one moment. "Pairing 0" as in FIRST.md. Lean files read, not rerun.
## A. "Two notes": holds, with the word "outcome" doing the work
- **PROVED** (from `never_both`; q prime, one moment, record free and independent, all else half-known): no separate groups G, H with G giving *x* and H giving *p*. No second copy needed. This is stronger than O's amended test. Infinite lattice: on paper, since only finitely many cells matter in finite time.
- **Extension, PROVED.** What a group learns about the record is a set of combinations a*x*+b*p*. Two separate groups learn only combinations with pairing 0. For one cell and q prime: if one group knows two different combinations, every separate group knows nothing. So any f(*x*,*p*) that two separate groups both give is a function of **one** combination.
- **Arbitrary f(*x*,*p*):** a group holding both digits gives every f, as an outside mathematician sees it. But no single digit ever holds *x·p* or another non-linear f, since every digit is affine in the start. And if the group knows the pair, nothing outside it depends on the record. So acting on f leaves no trace outside the group.
- ***x* in "now", *p* in "before" of one cell:** allowed; the record cell itself is the example. This doesn't break A.
- **Is this incompatibility by notion (a)?** Literally no: one register with q² values gives the pair. Yes, *if* an outcome is by definition something the law can copy into a separate place. That is a fair definition of a classical outcome, and quantum mechanics meets it. But it is a definition, a second assumption next to the premise. Name: "incompatible for copyable outcomes, under a start premise".
- **What remains of "one observer has both":** the pair exists in the state and in one group. It can be moved, not split over two notes. Over time: *p* can be noted at one moment and *x* later. When the later note stands elsewhere, the first is gone.
- **Limit nobody named, PROVED:** under the additive law no digit can choose the question. Which combination a group shows depends on places, times and *which* digits are fixed, never on their values. An embedded observer can't decide between *x* and *p* by a setting.
## B. Unsharp readings
- **PROVED for every prime q:** any dependence of G on *x*, however weak, means G gives *x* exactly. Then a separate H is independent of *p*. So αβ=0 for each start and α+β ≤ 1 for any mixture. My earlier word "publicly known" isn't needed.
- **FAILS for composite q.** COUNTEREXAMPLE, CALCULATED (exact, h.py): q=6, all "now" known, step 3. 14 cells give *p* mod 2; 67 other cells give *x* mod 3. Both are sure partial answers. A itself survives: *x* complete and *p* in part is still impossible.
- **"1 instead of 1.41" mixes two scores.** (i) Blurred joint reading, scored on *X* states and *Z* states apart: quantum 1.41, here 1. (ii) T's labels, both in one preparation, parity hidden: a *joint* quantum reading also reaches only 1; 1.41 needs *separate* readings. Say which one is meant.
- `scores.py`: the third printed number ("x+p from the record alone: 0") is never calculated; it stays at its start value. The true value is 1, since the record cell shows both digits.
## C. Robustness of A
| Change | Holds? | Extra assumption |
|---|---|---|
| several cooperating observers | yes, PROVED: any division of the cells | none; the union can hold the pair |
| histories in cells | yes, PROVED: they are digits at the final moment | no notes outside the law, else it fails (FIRST.md; `notes.py`, q=2,3,4,7, 96 of 96) |
| more apparatus | yes, PROVED | it is half-known **and** independent, or at least keeps all pairings 0 |
| displaced information | yes, PROVED: any group at any place | none |
| several records in turn | yes, PROVED: the theorem takes any set of record cells | each new record is fresh. Choosing the next start from what was read must itself be done by cells |
| record correlated beforehand | **no.** COUNTEREXAMPLE: fix *x*+now(c) and *p*−before(c). Their pairing is 0. The record cell gives *x*, cell c gives *p*, at step 0 | record independent of all else. "One digit per cell fixed, rest uniform" guarantees it; "all fixed quantities have pairing 0" doesn't |
The last case is the entangled-pair case; quantum mechanics has the same. It is no contradiction, since the record is then not free.
## D. Rounded law, q=2
- **PROVED on paper, CALCULATED (1600 noisy readings, none wrong):** put O's `Breaks` start around each of several records, 9 or more apart. The start stays half-known. All digits are given twice in separate groups, at one moment. So **no** pair of quantities spread over far-apart cells is protected, whatever functions are chosen.
- Pairs inside one sector, with the outside at our disposal: the premise adds nothing, as that whole sector may be fixed.
- **OPEN:** records of neighbouring cells, where the breaking start needs digits that belong to the record; q ≥ 3. A protected pair there would first have to be told apart from lack of room. GUESS: none.
## E. "Classical complementarity", so no quantum scores
Largely right. It matches the known restricted-knowledge theories (from memory: Spekkens; for odd q the same as a part of quantum mechanics). They have incompatible questions *and* definite values. So A may be true and still be no step past classical physics. Bell stays at 2 by local definite values (needs free, independent settings; see the limit in A). **Three objections:**
1. **Who holds the labels?** Labels in separate cells: α+β ≤ 1 for one record cell, PROVED (their pairing must vanish). Labels held by a referee outside the law: *x* and *p* can both be labels. Each can be asked with its own start, so α=β=1. For starts fixed digit by digit no copyable answer shows *x*+*p* (O's sector argument), so δ=0 for copyable answers. Then α+β = 2, more than quantum. "Scores stay classical" needs labels in cells.
2. "No contextuality" isn't automatic. In case 1 two starts that no copyable answer tells apart differ in their digits. The usual definition calls that contextual. The reason is limited reading, not quantum physics.
3. For q=2 the restricted theory isn't the qubit theory; for composite q see B.
## F. Next question
**Can a world of definite local digits, with labels, reader, notes and settings all made of cells, reach α+β > 1+δ?** Here α, β are from separate runs, and δ is the parity knowledge of any copyable answer. This is T's bound with O's demand for cells. Additive law, one record cell, q prime: no (PROVED above). A yes elsewhere would be the first score beyond a joint reading that comes from limits of reading.
- **First step:** one law with state-dependent links, or the rounded law, q=2, in worlds of 4 to 8 cells, complete enumeration. The setting must be a digit. Then repeat with more free cells.
- **Stop:** (i) a proof of α+β ≤ 1+δ for all laws of the form "function of the neighbours − before"; or (ii) every hit disappears when free cells are added (scarcity); or (iii) 45 minutes / 400 s. If (i) or (ii), close the search for incompatibility from these laws.
- **Not worth more time:** better contacts, and more proofs from the start premise alone.
**Strongest attack on the whole:** premise, independence of the record, and "outcome = copyable" are three assumptions. The additive law supplies only the conservation. The exclusion is *kept* by the law, not made by it.
