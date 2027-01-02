# Can a reader repair its own memory? Plan, fixed before any calculation

Research draft for #2116, 30 December 2026. Approved by the owner after the assessment of #2117. No change to manuscripts or premises. The branch of #2117 stays unchanged. This is a comparison after full exposure to #2117, not an independent finding.

**Question.** Under the rounded rule, can a finite reader keep an unknown stored digit through one fault at an unknown time and place, restore itself, and go on answering fresh requests? And how much more than a normal answer does parity cost on that same device?

| Term | Definition |
|---|---|
| Law | rounded rule of SM 4.2 for two-valued digits: next value = value before, flipped exactly if 2, 3 or 4 of the six neighbours are 1 now. Unlimited cubic lattice, no added links, no changes during the run |
| Reader | everything inside a fixed box of at most 12 x 12 x 12 cells |
| Step A, tool | the reader's lasting part has a known right state and is needed: without repair the service fails |
| Step B, memory | the stored digits stay in the box for at least four rounds, and nothing outside brings them back. **Only step B counts as a full yes** |
| Supply | the same incoming pattern every round, independent of data, requests and faults. Its digits are counted |
| Round | at most 96 ticks. One fresh request arrives, in step A also two fresh bits; one digit at a fixed place and tick is the answer |
| Fault | one flipped cell anywhere in the box, at any tick, in either half of space-time; at most one in three rounds. Nobody is told. Faults in the supply are reported separately |
| Success | after every such fault, for all data and requests: every answer right from the second round after the fault, and the reader back in its normal course |
| Excluded | choosing the answer place afterwards, outside calculation, resetting by hand, leaving out bad runs. Runs that stop or time out count as failures |
| Price of parity | on the frozen device: fewest digits read, latest tick and number of changed incoming lines, compared with a normal answer. Allowed: every cell of the box, the supply, the waste, records of the preparation, the same number of rounds |

**Milestones towards step B, reported separately:** B1 one stored digit, both values survive every single fault under a fixed supply, no requests yet. B2 the same with requests answered. B3 two digits and a choice between them.

**Verdict.** *Yes:* in step B a frozen device passes all faults, data and requests, then two faults four rounds apart. *No:* only with a proof, and only for what it covers. *Not found:* the search ends without either; this isn't an impossibility. *Stop early* if after 12 minutes no design for step B survives even faults in one of its storage cells.

**Order.** The coordinator builds. An opponent looks separately for a proof that no such reader exists and later attacks what was built. First findings are kept unchanged. A fresh critic reads the report.

**Limits.** 30 minutes, 200 processor seconds, three participants, ordinary automatic checks only. No merge, no release, no outside contact.

**Forecast.** Step A about two in three. Step B about one in four in this round. Parity noticeably more expensive than a normal answer: about one in ten.
