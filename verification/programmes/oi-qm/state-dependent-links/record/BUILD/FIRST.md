# BUILD, stage 1 (own attempt, nothing heard from others)
**Outcome: no success by the decision rule.** Best world: *S* = 4, links are cells, no signal in any plan for ONE pair. It fails (I) for a far reader, and it signals as soon as two pairs can be asked jointly.

**a. OI's own ring rule** (`a.py`; all starts, two values, rings of 5 and 6; three values, ring of 4)
- Joins the two sectors: yes (*x*(i+2) enters site i). So do a mirror-symmetric variant and an "energy" variant with a third-order term.
- SM rule, known surroundings: for every start (256, 1024, 729) one reader outside the site has both *x* and *p* after 2 ticks; for two values also two separate sites, one answer each. Variants, ring of 5: one reader has both in 129 and 249 of 256 starts.
- SM rule, half-known surroundings (ring of 5 / 6, 4 ticks): *x* fixed in 200/256 | 871/1024 starts, *p* in 199 | 884, both in one reader 138 | 685. Two separate sites with both: 0 | 2. **So the premise of #2123 doesn't protect here.** No exclusion.
- Reach at most 2 sites per tick, so *S* ≤ 2 outside that cone (corollary in Main 3.3). Inside it an influence is an ordinary signal.
- Reciprocal: no; i reads i+2, never the reverse (reading). The energy variant is reciprocal by construction and gives no exclusion either.

**b. World with prepared links** (`w.py`, `v.py`, `z.py`, `z2.py`, last law in `final.py`)
- Cells: halves (*x*, *p*) and a mark; notes (*m*, *k*); address digit *u* (which far half is meant); supply λ; question digits; clock. Each act is a reversible step chosen by programme cells, so one law with a clock carries all.
- Start: λ and the partners *k* of the notes are even and unknown, all else known. Laying puts λ into both digits of both halves.
- Asking *x*: *m* += *x*, *p* += *k*. Asking *p*: *m* += *p*, *x* += *k*. **Link:** if both ends are unmarked, asking *p* here also flips *p* at the addressed half. Then the asked half is marked for good.
- *S* = 4 for both addresses and both orders (all starts). The same question again gives the same answer.
- **Theorem on paper, one pair, no decisions, any number of notes and acts: no signal.** Every contact keeps *Q* = sum of *x·p* over a side's cells. A note could show the far choice only through *x*+*p* of the half; *Q* then forces an unknown *k* into it. Known background: contacts of "real" type can't ask *y* on one cell.
- With decisions (a note's digit chooses the question): no signal if the deciding digit's partner gets a fresh unknown digit (all plans: 409,753 and 249,609 histories). Without that price: signal 0.5.

**c. Attacks** (signal = change of chances on the other side, 1 = certain)
| Attack | Result |
|---|---|
| clean note (*k* known) / supply known | 1 / 1 |
| link laid by hand onto a prepared cell | 1; 0 if handled cells carry the mark |
| supply touched before the laying | 1; 0 if marked (827,352 histories, decisions included) |
| mark taken back by undoing, or returning after 2 contacts | 1 |
| far choice = own earlier answer, link still active | 0.5; 0 if a link acts once only (cured in the last law) |
| **two pairs, joint question *y1*+*y2* with one note** | **1**, also with one note per half and copies; 0.75 at *S* = 3.5 |
| start a little uneven | at most the sum of the biases (paper): robust for one pair |
- Lone half with independent digits: notes name both answers with chance 0.5, α+β = 1. Partners of the notes looked at too, or free decisions without price: 1 and 0.75. So one group of cells still holds both.
- **Pair half: (I) fails.** After A's one question, A's note and own setting name both answers of B's half with certainty (all starts). In general the far reader has α+β ≥ *S*/2 (paper; close to Oppenheim and Wehner 2010, from memory). At *S* = 4 strict exclusion is impossible, at 2.83 it needs α+β ≥ 1.41.

**d. What does the work**
1. Start: supply and note partners even and unknown to all. 2. Law: links act once, only between unmarked cells; the mark never returns (finite room). 3. Law: deciding costs a fresh digit. 4. **No joint question for two pairs.** Number 4 is an added ban; 2 and 3 are properties I designed, not consequences of OI's law.
- **Ceiling with one pair: 4.** Nothing prefers 2.83.
- **Ceiling with two equal pairs, two definite digits per half and *y1*+*y2* askable: 2** (paper). Let *e_s* be the mean of (−1)^(*x*+*p*) at B after A asked *s*. Then *S* ≤ 2 + *e_0* − *e_1*, and two pairs show the difference: signal at least (*S*−2)²/4, that is 0.17 at 2.83.
- So address links over definite digits give 4 or 2, never 2.83 as a limit. The quantum limit needs the reversed sign for joint answers (#2119, #2120), which these links don't supply.
- Not examined: links between moving cells, more values, decisions beyond 3 acts per side, both sides with two pairs.
