# Can OI's own laws make two questions that exclude each other?

WIP / UNVERIFIED. Plan, written before the round's work. Issue: #2104. Builds on #2122.

**Question.** Can OI's dynamics physically produce two questions *x* and *p* that genuinely exclude each other and still interact reciprocally?

## The two laws
Sites *n* of a cubic lattice carry a value *u* from 0 to *q*−1. A **cell** is a site with its two values, now and one step before.

- **Additive rule** (selected in the papers): next = (sum of the six neighbours now) − (own value before), modulo *q*.
- **Rounded rule** (the papers' alternative): next = floor((sum of the six neighbours now + 1) / 3) − (own value before), modulo *q*; the sum is taken with values 0..*q*−1.

They are examined separately. "On a line" or "on a graph" are helps and must be named.

## Tests, fixed before the search
**World.** Everything is made of cells, observers and instruments too. Nobody acts from outside: an act is a choice of the start of cells outside the record. A **class of starts** says which distributions are allowed there. The record may have any start, independent of the rest or linked with a distant cell.

**Outcome.** A function of what a region holds at a later moment. It is a **fact** if two regions without common cells each give it; then others can read it, too.

| Test | Meaning |
|---|---|
| T1 unpredictable | the outcome isn't certain beforehand |
| T2 disturbance | a procedure for *x* changes the later distribution of *p* |
| T3 repeatable | a second procedure gives the same answer |
| T4 limited access | some observers can't get both; others, or later ones, can |
| **T5 genuine exclusion** | each question has an allowed procedure, but no allowed procedure gives, for *all* allowed starts of the record, outcomes with both correct distributions |
| T6 strong exclusion | after a procedure for *x*, no fact anywhere says anything about *p* |

T5 is the decisive test; T6 is stronger and is reported separately. T5 always refers to a law and a class of starts. Who claims it must name the class, and what happens without the restriction.

**Where does the exclusion come from?** If it rests on a class of starts, two further questions: does the law create or explain that class? Do *x* and *p* influence each other at all?

**Reciprocity.** One and the same interaction carries *x* one way and *p* the other. Tested for independent cells and for cells already linked with a third. Afterwards the exclusion must still hold, and the answers must still be readable.

**Controls.** Two ordinary digits: compatible. Two ordinary digits of which an observer sees one: only T4. Qubit *X* and *Z*: T5 and T6. Blurred qubit questions below the known limit: compatible.

## Tasks
1. Definitions against the controls; what the papers say about starts, observers and permitted extensions.
2. A builder looks for a construction, first inside the two laws.
3. Separately, another participant looks for a proof of impossibility. Both first reports are hashed before anybody compares.
4. The two separated worlds of #2112: what do they mean for exclusion and for reciprocity?
5. A fresh critic attacks both.
6. Lean: the strongest statement that can be reached.
7. Only if the laws fail and the obstacle is named exactly: the smallest extension the papers already allow, with its price.

**Results are sorted into:** genuine exclusion; conditional exclusion (premise named); temporary exclusion; reciprocity without exclusion; impossible within a stated class; unresolved. A failed search proves nothing.

**Limits.** 60 minutes, 900 processor seconds, six participants. No change to manuscripts, premises, releases or status. #2116 and #2117 are not consulted. **Stop rule:** if in every candidate both questions can be asked jointly, or no contact joins them, the round ends with a proof for the class examined.
The coordinator's sealed expectations: sha256 `f58d2bbca6571c07f14d4100895e49319152f518b424c576faa57093a8f43e21`.
