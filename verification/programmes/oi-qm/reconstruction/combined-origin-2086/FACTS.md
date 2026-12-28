# Can a record that can be undone also be a fact?

(paper, checked by a second author; small programs by both.) A *fact* here: the record has one actual value in every run, whether or not anyone will ever read it.

**Short answer.** Yes, but not freely. The main theorem needs a contact that can be undone. If every such record is also a fact, the whole must pay for it.

## Two impossibilities

Two linked cells are far apart; each side can make one of two records. The conditions of the main theorem allow a Bell value of 2√2.

**1. Undoing without a trace.** Suppose
- every record made has one value, fixed by the state of the whole and by what was done *before*;
- a kept record isn't changed when a separate record is made or undone;
- after making a record, making a separate one, and undoing the first, the whole is as if the first had never been made;
- choices are free.

Then the Bell value is at most 2: a contradiction. With errors, the mismatch must reach about 10.4 % of the runs on average to escape.

**2. One undone record is enough.** Someone inside records an answer; it may be undone later. Suppose this answer is a fact in every run, independent of later choices; and given it, neither side's chances depend on the other side's choice. Then the Bell value is again at most 2. If undoing keeps a contrast v and the link has strength w, the conflict appears once w√(1+v²) > 1. This restates the *local friendliness* theorem (Bong and others; Brukner; from memory). No novelty is claimed.

## What this means for OI

OI says that the whole has an actual state, and a record is part of it. So every record is a fact, even that of a single cell. Then one of these must hold:
- **an influence at a distance that depends on erased facts.** Kept records may all stay as they are; only *new* answers are affected. H-Bell allows such an influence, but doesn't say so. Someone who still knew the erased value would get a signal; but then it wasn't erased;
- choices aren't free. The framework's full list excludes this (Main §4.5, item xiv);
- undoing fails for the records of real observers. Then the main theorem doesn't cover those observers.

A rule of the first kind exists: draw each new answer with the quantum chance given all records that exist now; never change a kept record; drop undone ones. It gives all quantum chances (computed for three records made and undone in two orders). It needs one order of events, and it must be said what counts as a record.

**No conflict with the main theorem.** It asks only that nothing *visible* remains after undoing. The first impossibility concerns traces anywhere in the whole.

**The smaller claim is safe.** Condition 3 asks only that a contact between two *cells* can be undone. Nobody needs to undo what a person has read.
