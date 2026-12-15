# Exact comparison and replay convention

**Goal link (§A.47).** For [#914][index], [#1958][guide] and [draft #1961][draft], can a command change both requested ports while a different physical read reproduces the second change? Determine what act uses the earlier record on the same start. [Admission](ADMISSION.md) · [scope and stop](SCOPE.md) · [owner decision][auth]. These rules precede the trials.

## Population and storage

Apply [SM §3.1][sm] synchronously on sites 0 through 79 with cyclic indexing. The lag becomes the old current. Add the current on the left to that at the resolved index, subtract the lag and reduce modulo 4 for the new current. Resolve to the near right site when its current is nonzero, else the next right site.

For layout L in {19,20}, source z in 0 through 15 and binary program xyuv, start both fields zero. Set the pair at site 8 to (z div 4, z mod 4). Set lags at 16, 0, L, 78 respectively to −x, −y, −u, −v modulo 4. Advance all 512 starts from 0 to 18. For each fixed program within a layout, every source including blank has mass 1/16. Use independent fair program bits. Compare the two layouts matched on every other input. The unused launch cell always starts blank. Both commands precede both reads.

**Trace IDs.** Decimal L takes two digits. z is one lower-case hexadecimal digit. Concatenate characters without spaces. The following labels are distinct even when states coincide.

| Prefix and suffix fields | Inclusive cuts and meaning |
|---|---|
| A L z x y u v | 0–18, autonomous program |
| C L z x y v i j k | 3–13, crossed state, excluding 000 and 111 |
| I L z x y v u | 3–13, one index override on endpoint u |
| T S N | 3–11, blank except for binary currents S at 16 and N at 15 |
| H S | 3–11, same as T with N zero and lag 1 at 40 |
| G a b | 4–11, blank except for binary currents a at 16 and b at 0 |
| B b | 0–18, blank except for lag −b at 0 for b binary |

**Canonical SHA-256 per trace.** Use raw unsigned bytes. Begin with three numerical bytes giving initial tick, final tick and override index (255 for none). Append in ascending tick order the lag vector, current vector and, except on the last cut, the actual resolved index vector. Each vector has 80 entries of one byte in ascending site order. Use absolute residue indices 0 to 79. No text, delimiters or padding. For a collection digest, sort IDs in ASCII order and concatenate, per row, ASCII ID, one ASCII space, lower-case hex SHA-256 and LF. Hash the entire concatenation. The control collection has 12 rows, the trial collection 2,560.

Compact data may store just the initial lag and all currents with the override byte recorded separately. Each later lag is the preceding current, and each index follows the near test above with the sole possible override at site 14 on cut 3. This recovers the full fields, actual reads, rejected alternatives and all differences without another evolution.

## What will count

* Toggle each bit from 0 to 1 at fixed others. Require the port current to rise by one modulo 4 and the lag to agree. Alice uses port 16, Bob port 0. First requests x,y are due at 1, second u,v at 3. Log all hit ticks, early and repeated hits, any later first recovery when timing fails, wrong differences and lag changes through 18. Unconditional timing needs every matched toggle. For clean delivery require no other differences in sites 0 through 16 up to and including delivery, except the first controller's initial lag for x,y. Retain every difference outside. Keep source comparisons against z=0.
* Require the directed chain 16,14,…,0 from delivery to commitment eight updates later. At every step both near values must vanish, both runs read far, lag and left inputs agree, and the unit difference reaches the next current. Earlier Bob pairs and the committing lag must agree. Check the [arrival hypotheses][arrive] separately. Trace both directions in each actual graph using copies, lag action, left input, selector and selected payload. Check reach to commitment with the due current removed and with that port forbidden throughout. Distinguish graph reach from paths carrying changed values. A changed selector alone cannot transmit a difference through an unchanged returned operand.
* For each of 256 matched u toggles separate current 16 (S), current 15 (N) and all other fields (R) at cut 3. Take each block from endpoint i, j or k respectively. Match the natural diagonals exactly and reuse their stored trajectories. Advance only the other six cuts. Read Bob's pair F at 11, the lag consumed at 12 and net current at 13 separately. Compare all fixed-other-block pairs in each cube. For each natural endpoint also substitute the other endpoint's resolved address at 14 on cut 3 alone, reading the payload from the present state. Keep unchanged addresses as shams. Follow contact, commitment and use.
* **Primary.** Require timely u and unit Bob response with unchanged lag at 11. Among these eligible comparisons require F011 = F111 distinct from F000 plus a changed input traced from the natural launch around the due current through a changed read to commitment. Compare F010 and F001 separately to locate sufficiency in N, R or their combination. F100 = F111 as well gives redundant sufficiency. Require an actual change of index and selected value, a changed avoiding route through the read and a change of F under the isolated index test at a stated endpoint for address attribution. A changed payload at a fixed near address is a competitor in its own right. Preserve switched addresses without demonstrated index effect, mixed dependence and unresolved cases. Without eligibility leave the layout untested. An exclusion requires every eligible case decided.
* **Exclusivity.** Require clean delivery, the entire transmission test, distinct unit endpoints with Fijk = Fi00 throughout, no effective alternative in the interventions and no unresolved bypass to commitment. Do not treat a missed positive check as proof of a competitor.
* **Use.** On both wings follow each acquired current at 9 or 11 to its copy at 10 or 12 and subtraction in the following update. Exchange just the copied lag in that arithmetic at each endpoint. Require a changed acquired value, exact copy, sensitivity and nonzero autonomous net contrast for consequential use. Count read-and-cancelled cases. Check both first actuations and Bob's second delivery by their own toggles under both u endpoints. Report the intersection with both forward responses and first consequential use, keeping isolated delivery and later use separate. No second preparation or independent post-read choice.
* **Clocks.** Take every varying initial cell as a source at 0. Keep the first current, later contacts, delivered fields, returns and both uses at their actual times. Test minimum ring distance strictly greater than elapsed time, including boundary inputs. Equality allows arrival. Check the opposite direction independently. Also bound directed reach on the periodic lift, allowing −2 to +1 sites per tick from an input, with lag and copies local. Keep actual paths separate from these envelopes and withhold laboratory claims.
* **Laws.** Retain local commands, both slots and complete prefixes at each port and at Alice's strip 16 through 20 and Bob's strip −2 through 0. Include all resolved reads and incoming operands at the strips, with reads at t producing output at t+1. Distinguish the cut from reads on that cut. Compare exact atom preimages over all z for every pair of remote programs at fixed local program and layout. For Bob also compare across Alice layouts. Test each remote bit alone by averaging over the other remote bit fairly within the layout. Compare parity and separate and joint commitments as projections. Disjoint supports give perfect discrimination of the stated alternatives. Unequal laws sharing an atom give statistical discrimination, equal laws give neither. Retain signed differences, first differing prefixes and shared atoms. Count every failure. A paired diagnosis never gives an on-ring flag. Physical credit requires actual local access and use. Withhold a full operational pass without all accessible continuations and independent preparation.

## Conditions before decisions

Verify the four T rows at 14 against the [local truth table][local]. On those operands verify the index effect on (1,0) and the equal-payload and unchanged-index shams. Check the far response and earlier absence, also with H. Check G for both exclusions and B for the ordinary timing boundary using actual reads. Distinguish synthetic zero-lag response cubes S, N, S OR N and zero. Distinguish identical laws, equal single laws with disjoint joint histories (r,r) and (r,1−r), and equal parities with overlapping unequal full laws on 0,1 versus 1,2.

On all updates recover the lag by inversion and independently verify the selected operand by indicators, with isolated bookkeeping for overrides. Check pairing, the complete match at u=0 across layouts, diagonal identity, clocks and coverage before dependent results. The control suite, autonomous runs, crossed cuts and index diagnostics together exhaust the authorized pass. No additional case is permitted.

[index]: https://github.com/amaybaum/incompleteness/issues/914
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[draft]: https://github.com/amaybaum/incompleteness/pull/1961
[auth]: https://github.com/amaybaum/incompleteness/issues/914#issuecomment-7732059987
[sm]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/papers/SM.md#L104-L112
[arrive]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/bell/selector-1060/Selector.lean#L106-L115
[local]: https://github.com/amaybaum/incompleteness/blob/3abfc3807590ce355ced2042a5bbb5e90997b9ca/verification/programmes/oi-qm/reconstruction/lead-validation-914/LOCALITY.md#L59-L76
