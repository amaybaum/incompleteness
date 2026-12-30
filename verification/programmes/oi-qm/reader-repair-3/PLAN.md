# Two values whose damage leaves as pulses: plan, fixed and published before any calculation

Research draft for #2116, 30 December 2026. Approved by the owner after the second repair round (#2133), which stays open and unchanged. No change to manuscripts or premises.

**Law.** Rounded rule of SM 4.2 for two-valued digits: next value = value before, flipped exactly if 2, 3 or 4 of the six neighbours are 1 now. Unlimited cubic lattice; one half of space-time is studied.

**Known.** In one crystal a store of four cells with one fixed content is repaired for ever, because damage leaves as pulses. No design does this for two contents.

**Question.** Is there a medium that returns exactly, and in it a store with two contents A and B, so that every single flip in the store, for both contents, leaves as pulses?

**Conditions.**

1. *Rest:* the whole state returns exactly after T ticks with A and with B. The two states differ only inside the store.
2. *Repair:* every single flip of a store cell, at any tick of a round, is followed by a store that is right at every round end from the second on.
3. *Leaving:* the changed cells end up as groups that move away for ever and never come back. This must be an exact finite check (a group repeats, shifted), not a long simulation.
4. *Value inside:* nothing outside the store brings the value back. This follows from condition 1 at round ends. During a round it is tested by exchanging everything outside the store for that of the other content, as in #2133.

**Media tried.** Those that rest (T = 1), return after 2 ticks or after 4, periodic in space with periods from 2 to 12; also local changes inside the crystal of #2133. Stores of 3 to 8 cells, first with symmetry, then without.

**Method.** The solver asks for a store and its nearest surroundings (3 cells) to be normal again after at most four rounds of 4 ticks. A separate simulator then follows each proposal, and the exact check decides. In parallel a second participant looks for a general reason why two contents can't work, and checks results with a separate program.

**Verdict.** *Found:* conditions 1 to 4 for both contents, confirmed by the second program. *Partial:* conditions 1 to 3 for a store whose value also uses cells outside it at round ends or during a round, or damage that leaves for both contents in all but named cases. *Excluded:* a general proof, or named stores and media with an accepted proof file and a second program. *No answer:* everything else.

**Stop.** If neither a design nor a general reason is found, the question rests until there is a new idea. No further round of the same kind will be proposed.

**Also reported:** what a passing pulse from elsewhere does to the store, and what share of the medium's cells is quiet.

**Limits.** 60 minutes, 3,000 processor seconds, three participants, ordinary automatic checks only. No merge, no release, no outside contact.

**Forecast.** Found: one in five. Partial: two in five. A general proof that it is impossible: one in ten.
