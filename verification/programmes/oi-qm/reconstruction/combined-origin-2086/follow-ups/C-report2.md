# Strand C, second report: one machine that does both

**Result.** It exists: one uniform, local, one-to-one rule, no program on the pulses. The balance need not be put into the supplies: one contact with a fair surrounding gives it, even to fully known ones. But the rule cannot create balance. It only brings it in, while the used surrounding stays lost.

## 1. The rule (`both.py`)

Square lattice. A site has a fixed tag, a resting cell (Q,P) at tags M and D, and four mover slots, each empty or holding a cell (q,p). Each tick:

|Tag|Action|
|-|-|
|none; `/`, `\`|movers pass; mirror|
|H|a passing cell is turned: q↔p|
|M|vertical mover: contact, q+=Q, P+=p. Horizontal mover: changes places with the resting cell|
|D (door)|if Q=1, east- and south-going movers exchange directions; then a west-going one changes places with the resting cell|

Then every mover takes one step. All 2,500 states of each tag map one-to-one (exhaustive).

## 2. One run

Seven pulses, 15 tagged sites (20 with the surrounding), period 38 ticks.

|Tick|Event|
|-|-|
|2|j is stored in K until the next run|
|0, 16|R rests at X; R' is linked to it|
|18, 19|S arrives with q fair, p=h; R' records its q. The act-back conceals h|
|15→20|a pulse carries j from K to the door|
|18→22|R leaves for the door, outside|
|22|j=0: R flies away for ever. j=1: R is sent back|
|35|j=1: R meets S again and undoes the act-back|
|37→39|S is turned and stored at O|

**Computed exactly** (all hidden values):
- j=1: O=h. j=0: O is a fresh fair coin. All 16 pairs and 64 triples of runs are right.
- Form rank 0 at every tick (nobody knows q and p of a cell).
- The final q-table agrees with quantum mechanics, signs included, for all four (h,j).
- Flipping K before the reading reverses the decision; afterwards it does not.

**Controls.** Leaving out any pulse: 0–6 of 16 right. Door always open or never: 4. No act-back: 4, and rank 2. Any one supply fully known: rank 2.

## 3. Where does the balance come from?

At one site per lane each supply touches a passing stream of fair cells (Q,P): `(a,v) → (a+Q, v)`.

**B1 (one contact is enough). Proved.** If (Q,P) is fair, fresh and never caught, the supply's q is fair and independent of everything within reach, whatever a was. Known functions then involve only the v's: rank 0. Later contacts conserve the form and the door consults a settled value, so it stays 0.
*Computed:* 14 fully known supplies start at rank 28 and end at 0 within reach, but at **28 with the surrounding included**. Reused surrounding: 24; fully known: 28.

**B2 (balance is not created). Proved.** k independently balanced cells carry k fair bits. A one-to-one law conserves total entropy. So with otherwise known supplies, m surrounding cells need **2m ≥ k**.

**B3 (rough surroundings suffice). Proved.** k contacts with independent cells of bias δ leave bias δ^k. For 1-with-chance-1/4: 1/2, 1/4, 1/8, …

**Link with T5.** T5 says a deciding rule must fail for some balanced start. Here it fails if the record cell reaches the door with a known partner (rank 2, computed). Contact with the surrounding removes that case. So one condition gives both balance and safe decisions: *the used surroundings are never caught*. It replaces "never touch the partner of a consulted record". Nothing overtakes the waste, but a mirror ahead could return it.

## 4. What must be prepared

- the tags (layout), and a door with known Q;
- seven timed pulses per run, whose values may be fully known;
- streams of independent, not fully known cells;
- fair old contents, empty lanes, no mirrors ahead.

OI gives an outside that the observer does not hold. It does not give its independence or its loss.

## 5. Objections and failures

- Timing and tags are designed; nothing forms by itself. The rule is not the same in all directions.
- It reproduces only a part of quantum mechanics (T4).
- First layout: waste and a supply touched the same surrounding cell, giving rank 2. Moving one site cured it.
