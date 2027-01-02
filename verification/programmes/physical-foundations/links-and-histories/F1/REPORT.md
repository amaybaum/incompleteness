# Loss of coherence, recombination and the uncopied test (F1)

**Answer.**
1. **The owner's calculation is right**, rebuilt from the contact. Averages ½, ½, (1+9v)/16, (1−9v)/16; S(v) = 1 + 9v/8; above 2 exactly for v > 8/9. The chain from the matrices to "no contents that belong to body and device apart" is in Lean. For these settings the limit is exact: up to 8/9 such contents exist [Lean].
2. **8/9 belongs to the settings, not to the experiment.** With the same device side and body directions nearer to the contact, *every* v > 0 gives S > 2 [Lean]. With nothing but 60° steps and one further body the limit is already 5/9 [finite].
3. **Recombination and S are tied.** In quantum theory S = 3p − 7/8 for a pointer that is copied, and a slightly longer identity holds for *every* state of the pair, whatever was lost [Lean].
4. **Without quantum theory the tie is an assumption, not an explanation.** The rule is: *the second meeting is read as a sum of products of separate readings* (a couple that meets again counts like a weighted combination of unlinked couples; weights may be negative). With the counted numbers this says *the same* as the equation S = 3p − 7/8 [Lean: `tie_numbers`; the other direction is the opponent's `rule_is_the_equation`]. It is the product form of quantum theory for one reading, put in. S ≤ 17/8, with equality exactly if p = 1, is then arithmetic.
5. **The locks break this rule** (p = 1, S = 1): a lock recognises its partner, and no separate look shows it. Without the rule, good recombination implies nothing about S.
6. **The S = 4 control is right**, from all four starts [Lean]. All single chances and all own-side chances are blind to the other side. But *using the second step twice* lets one side read the other's setting.
7. **Division event:** a record whose making changes none of the four averages forces S ≤ 2, without quantum theory [Lean; the argument is Fine's]. The converse fails: in the world of locks the chances don't multiply through the middle time, and S = 1.

**Words.** *v*: coherence left between the two pointer alternatives. *p*: share of "yes" along 0° after the contact was run backwards. *Z*: look at the pointer. *H*: the used device meets a fresh body (yes along 0°) along 60°; that body is asked along 0°. a₀, a₁₂₀: average answers of the body alone. Angles are those of the directions; waves turn by half.

## 1. The circuit and its averages
Body A yes along 0°, device B blank. Contact: "yes along 60°" leaves B, "no" flips it. It is its own reverse [Lean `contact_back`]. After it "60° of A" and Z always agree.

*What H does* [Lean `H_effect`, for every state of the pair]: on the device side it is the blunt reading ¼ + ¾X; X compares the two pointer alternatives. So S grows with v only through H.

| | (0°,Z) | (120°,Z) | (0°,H) | (120°,H) | S | p |
|---|---|---|---|---|---|---|
| coherence v | ½ | ½ | (1+9v)/16 | (1−9v)/16 | 1 + 9v/8 | (5+3v)/8 |
| v = 1 | ½ | ½ | ⅝ | −½ | 17/8 | 1 |

Lean: `EZ0`, `EZ120`, `EH0`, `EH120`, `S_v`, `back_v` (any numbers with a √3), `above_iff`, `above_iff_share` (p > 23/24), `chain`, `own_model` (real numbers).

**What v is.** Let a marker turn if the pointer says "no", and let c be the overlap of its two states. For every state and every later reading this is the given mixture with v = c [Lean `marker`]. This holds for a marker that reads only the pointer and starts in one definite (pure) state. Losses on the body have no such v.
- *Range:* the mixture makes sense for −1 ≤ v ≤ 1. In general v is a complex number of size ≤ 1. A phase φ on B gives p(φ) = (5 + 3v cos φ)/8 [Lean `back_phase`]. "0 to 1" fixes the phase by convention.
- *Several marks:* overlaps multiply. Running the marker's contact backwards restores v = 1. Sorting by the marker's answer doesn't: all runs together keep v [proof].
- *How good may the record be?* The best guess of the pointer from a pure marker is right in ½(1+√(1−¾v²)) of the runs: 0.75 without a record, 0.819 at v = 8/9 [proof; Helstrom, published].

## 2. Where is the limit?
| What is allowed | S > 2 for | |
|---|---|---|
| the four settings | v > 8/9 (p > 23/24) | [Lean] |
| body along 60° and 120° instead of 0° and 120°, same Z and H: S = (25+9v)/16 | v > 7/9 | [finite] |
| n further bodies in a row, "all said yes", body 0°/120° | v > 2/(3(1−4⁻ⁿ)) → 2/3 | [Lean `yes_step`, `S_n`] |
| one further body; its answer and the pointer used together | v > 5/9 | [finite] |
| device may also be turned by 60° | v > 2/(3√3) ≈ 0.385; S up to 2.400 | [finite] |
| body directions ±t about the contact, same Z and H | v > tan(t/2)/(3√3/8) → 0 | [Lean `S_dir`, `no_threshold`] |
| best of all | S = 2√(1+¾v²), up to 2.646 | [published formula, Horodecki; numerical] |

The [finite] rows cover all six body directions read directly, all preparations and questions of one helper, and all two-valued functions. 60° turns, the contact and many loss-free helpers should approach every real reading (Shi 2002) [memory], so inhabitants would have no limit above 0 either. If every contact loses coherence, rows with one helper stand; the row with n doesn't.

**Other losses** [numerical; the identity below holds in all to 10⁻¹⁵]. q = 1 means no loss.

| Loss | four settings above 2 for | best settings | remark |
|---|---|---|---|
| pointer copied | q > 0.889 | q > 0 | p falls with S |
| **pointer flipped by chance** (q = 1−2e) | q > 0.875 | q > ½ | **p stays 1**; the pointer comes back wrong |
| device blurred | q > 16/17 | q > 0.756 | |
| pointer falls back to blank (q kept) | q > 0.884 | q > 0.541 | |
| body copied along 0° | q > 0.867 | q > 0.447 | |
| phase of B off, q = cos φ | q > 0.889 | always 2.646 | p falls, the link doesn't |

So p alone isn't a measure of the link, even in quantum theory: scan the phase, and count the pointer too. A contact of partial strength (pointer turned by g, no loss) exceeds 2 with the best settings at every g tried (30° to 180°).

## 3. One tie for both
**Identity** [Lean `tie`], every state of the pair: **S = E(0,Z) + E(120,Z) + (3/2)(2p−1) − ½a₀ − a₁₂₀.** Reason: running the contact back and asking 0° is a sum of products of separate readings. H and the reverse contact use the *same* contact.

**The same as an assumption, without quantum theory** [Lean, `Tie.lean`]:
- (A) Mixing. The later average of a body depends linearly on its averages along 0° and 120°.
- (B) Three counts on *unlinked* couples: a body sure along 60° keeps ½ along 0° whatever device it meets; an evenly mixed body gives 0; a body sure along 0° defines h, the device's H-average. Hence u = [(1+2h)a + (2−2h)a′]/3 [`unlinked`].
- (C) **The couple, also when it meets again, counts like a weighted combination of unlinked couples.** Second meetings are thus read as a sum of products of separate readings. This carries the whole weight.
- (D) Counted numbers: a₀ = a₁₂₀ = ¼, both Z-averages ½.

*What this says:* S = 3p − 7/8 [`tie_numbers`], **and no more**. For any two H-averages and the p that fits them, nine unlinked couples with suitable weights exist [opponent's Lean `rule_is_the_equation`]. So with (D), (C) *is* the equation. It excludes every world with another S at a given p, for whatever reason. It doesn't fix the H-averages: 1 and −1/8 with p = 1 pass as well as the quantum ⅝ and −½. `ceiling` (S ≤ 17/8, equality exactly for p = 1) follows from it by p ≤ 1.

More is said only if all weights are *ordinary* (≥ 0):

| The unlinked parts are | then p ≤ | |
|---|---|---|
| bodies that obey the one-body law (sure along 60° means ±½) | 5/8, exactly the divided value | `unlinked_5_8` |
| any own contents, no share above 1 when a body sure along 120° meets the device | 7/8 | `own_7_8` |
| any own contents | 23/24 | `own_23_24` |

So *if* (A) to (D) are granted, p above 5/8 needs negative weights, and p = 1 goes with S > 2. That is arithmetic from (C) and (D); it gives no reason for either. The hypotheses can hold together, with p = 1 [Lean example], and hold in quantum theory, real or complex. (C) is less than full "tables tell everything": it concerns one reading of one pair. *17/8 as a limit isn't 2√2;* it comes only from p ≤ 1 and the numbers.

**One without the other**
| World | p | S | What fails |
|---|---|---|---|
| locks (#2188) | 1 | 1 | (C): meeting its *own* partner isn't meeting *a* body. Lean example: same counts, (A), (B), (D), no (C) |
| quantum, pointer flipped by chance (e ≥ 1/16) | 1 | ≤ 2 at the four settings | (D): the Z-averages fall; (C) holds |
| quantum, unknown or wrong phase | down to ¼ | 17/8 in turned settings | none of (A) to (D); wrong reverse |
| linked couples that "seal": a second meeting does nothing | 5/8 | up to 17/8 | (C); made by hand |

*Inside:* p and the four averages are countable with one body, one device, one helper. If S ≠ E(0,Z) + E(120,Z) + (3/2)(2p−1) − ½a₀ − a₁₂₀, and (A), (B) hold, then rule (C) fails. Equality doesn't show the reverse. The short form S ≠ 3p − 7/8 shows nothing by itself: a quantum pointer flipped with chance 1/16 has p = 1, S = 2, 3p − 7/8 = 17/8, and nobody recognises anybody.

**No rule for second meetings needed** [Lean `copied`]. Copy the pointer, then use the device on a further body. If the choice on the body's side doesn't change the device side's counts, the averages *after copying* give at most 2. So S − 2 is at most what copying changes in the two H-averages [`copy_price`]. This is Fine's known argument: one run holds both device answers. Needed besides silence: both answers exist in the same run, and the choice is free. Ours is only the act that supplies them.

## 4. The control with S = 4
Whole numbers, core Lean (`Control.lean`), and a separate program.
- Every chance of V and of each U_xy is ¼ [`single`]; all are proper reversible acts [`proper`]. Multiplying chances gives ¼ everywhere, S = 0 [`divided`, `S_dephased`].
- From start (a₀,b₀) the answers satisfy a⊕b = a₀⊕b₀⊕xy, each such pair with ½ [`coherent`]. S = 4 from 00 and 11, −4 from 01 and 10 [`S_starts`]. Fixed H⊗H: 2. Mixture: 4v [`S_mixed`], above 2 for v > ½.
- **Conditions that hold:** from *every* initial configuration each side's chances are ½, whatever the other side's setting and start, for V, for each U_xy and for U_xy·V [`own_sides`, `single`]. So the marginal equations can't expose the joint dependence.
- **What exposes it.** (i) Bringing both answers together (S). (ii) *The second step twice* with unchanged settings: a returns, b flips exactly if xy = 1, from every start [`twice`]. With y = 1, side B reads x in one run. (iii) One half-step H by B alone before U_xy: the same [`own_half_step`]. Copies of the configuration in between show nothing; they only bring S to 0.
- *A sufficient requirement to exclude it:* own-side silence for **repeated** acts of the family, not only for V followed by one U. Silence from all initial *configurations* isn't silence from all reachable *situations*. That silence for all states forces reversible acts to split into one factor for each side is known [memory: Beckman and others 2001]. Whether a cleverer S = 4 family survives repetition I haven't tested.
- *Bell's assumptions:* no factorization; the joint setting enters one act by hand; one outcome per run; all runs counted; settings free.
- *Running V backwards* brings back the share r = (1+3v)/4, and S = (16r−4)/3. So here, too, both fall together. **A joint fall of recombination and S doesn't single out quantum theory.**

## 5. Is the end of the violation a division event?
*My test:* in the middle the configuration is (answer of A along 60°, pointer). I multiply the chances through these configurations and compare with the counted share p.
- The product gives p = ¾·¾ + ¼·¼ = 5/8. So p − 5/8 = 3v/8 is the failure of *this one product*, and S = 1 + 3(p − 5/8).

*Compared with Barandes' definition* (`LIT/BARANDES.md`, part (a)):

| | The sources | My test |
|---|---|---|
| what it is | a *conditioning time*: the later law, given the configuration then, is part of the process; the product rule is demanded | only whether one product gives the right number. Necessary, not sufficient: a factor that happens to exist isn't yet a division event |
| starts | all starting configurations, free starting chances | one preparation. With a full copy the product holds from all four starts, since the contact always leads to two different pointers [proof] |
| whose | one system's; made by contact with surroundings that store the configuration | the pair's; made by the marker. This fits |
| degree | yes or no; real ones usually approximate | p − 5/8 as a measure is mine, not theirs |
| configurations | one fixed set for the process | chosen by me; another choice gives another product |

So "division event" may be said here for the full copy (v = 0). For 0 < v < 1 say only "the product fails by 3v/8". If the contact is followed by a division event in the sources' sense, pointer then and H later have joint chances, so S ≤ 2 by `copied`, if the other side's choice is silent [proof]. Hidden memory is expressly inside the sources' definition of an indivisible process; so the locks are no objection to it, but an example.
- *Four settings:* no. S falls to 2 at v = 8/9, when 8/9 of the indivisible part is still there.
- *Best settings, pointer copied:* yes. S > 2 exactly for v > 0. *Other losses:* no; a blurred device ends at q = 0.756.
- *Any theory:* a copy that changes none of the four averages gives S ≤ 2 [Lean `copied`]. *Conversely no:* the locks have p = 1 against 5/8 after a copy, so the product fails there too, with S = 1. Hidden memory is enough for that, not for S > 2.
- *Partial copy:* the product fails by 3v/8. *Full copy:* it holds. *Copy undone:* it fails fully again, and no record is left.

## 6. Protocol items
**Levels.** Quantum chain: (1), (2); (3) and (4) as matrices only: nobody inside builds the contacts. `Tie`: (1), with examples for (2). Control: (2), (4).
**On paper:** P60 and P120 are the squares of waves at 30° and 60° (written in, not derived from cosines); ρ_v has no negative chances (it is a mixture); the best-settings formula; Shi; Helstrom; counts of the locks (from NR); that quantum theory meets (C) (Lean has the identity itself).
**Three origins** for "no violation after copying": made by the contact: supported. Out of reach: supported while the marker can still be run back. In the law: unresolved.
**Both halves.** *Impossible:* a copy that leaves the H-averages, with S > 2. *Still possible:* to undo, or to compare.
**Silence** in the quantum model: neither side's own averages depend on the other's choice. In the control it fails on repetition.
**Supplied:** waves, contact, square rule in sections 1, 2; rule (C) and the numbers in 3; U_xy in 4. No origin is explained. Distance isn't touched.

## 7. What an opponent should attack first
1. (C) is the quantum product form for one reading, assumed. Is there a *physical* reason for it?
2. (A) is linear chances along two directions.
3. `own_7_8` applies the one-body count to every hidden content of a device.
4. The configuration chosen in section 5.
5. "No limit for inhabitants" rests on a theorem from memory and loss-free helpers.
6. The seal world is made by hand. A natural world with a link that can't be undone would be worth more.

*Reproduce:* `check.sh` → `check.log`.

## Changes after criticism
Opponent: FX (`../FX/REPORT.md`, M6 to M8), also an instance of the same AI system. It rebuilt the quantum numbers and the control, and recompiled `Tie`.
- *Row 7/9 was wrongly labelled.* The directions are 60° and 120°, not 60° and 0°; the program counts from the contact. With 0° and 60°, S = (23+9v)/16 never exceeds 2. Labels in `circuit.py` and `settings.py` corrected and both run again (end of `check.log`).
- *Withdrawn:* "S ≠ 3p − 7/8 tells people that something recognises partners". The flipped pointer of my own table refutes it.
- *Withdrawn:* "the tie follows from one strong rule". With the counted numbers the rule is the equation. I have read the opponent's proof, not recompiled it.
- *Narrowed:* `copied` is Fine's argument; "sufficient" instead of "smallest" requirement in section 4; where v is an overlap; section 5 compared with the sources, which weren't available before.
