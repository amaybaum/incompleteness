# Reader repair, second round (research record)

Work in progress; not yet criticised. The plan is in `PLAN.md`. It was fixed at 12:35:45 UTC on 30 December 2026, before the first calculation of this round, and first published here at about 12:59 UTC, when calculations had begun.

First findings, unverified by a critic:

- For a single round-trip of repair, designs exist that meet the plan's four conditions for two rounds of four ticks. An independent program found some as well.
- Crystal surroundings exist (repeating every 8 cells) that return exactly everywhere and repair any single flip in or next to the store at the end of round 2. Followed longer, the damage spreads and destroys the stored value within a few rounds. So this isn't the lasting design the plan asks for.
- Two short proofs on paper: two stored values must differ in at least three cells; and after a flip the damage can never stay in a bounded region.
