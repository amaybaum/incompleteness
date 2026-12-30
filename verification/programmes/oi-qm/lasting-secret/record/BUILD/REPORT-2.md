# BUILD, card 2: nearly exact secrecy with a stirred store. Results first
1. **Your guess holds for one narrow class:** error about 0.17·2^(-M/2), the same after 1,500 decisions as after 64, even past 2^M = 1,024. The decider must be unlinked and only turned.
2. **For deciders that are linked, unresolved.** My store then gives errors that early on don't shrink with M (mean 0.04-0.08), even with perfectly random unknown digits. The fault is in my rule, not in the stirring: unknown digits alone don't replace a kept trace.
3. **Life for observers who decide:** exact for about M decisions; nearly exact for a time exponential in M in that class. But their own blank cells run out long before.
## The world (all by hand)
Three visible cells as in card 1, plus a store of M digits, not readable. A decision takes two store digits: one may reverse the picture's sign at the decider, one is added to its reserve digit. Then the decider's digit is added to one store place, and a fixed one-to-one map stirs all 2^M patterns. My first card's stirring was only a chain of simple contacts between notes, not a mixing of all patterns. One cell can't make this store out of simple contacts: a general map is a new act.

## Measured (all hidden starts and patterns counted; 3-5 random plans per M; so maps and plans are samples)
Restricted class: decider turned and used without limit, decides about a cell linked to a far one. Mean / largest error, decisions 65-1,500:

| Map | M = 2 | 4 | 6 | 8 | 10 |
|---|---|---|---|---|---|
| random | 0.056 / 0.50 | 0.033 / 0.09 | 0.016 / 0.05 | 0.010 / 0.04 | 0.006 / 0.03 |
| built up (add, multiply, shift) | 0.054 / 0.44 | 0.034 / 0.10 | 0.017 / 0.05 | 0.010 / 0.05 | 0.006 / 0.02 |
| linear | 0.046 / 0.28 | 0.024 / 0.20 | 0.013 / 0.20 | 0.008 / 0.26 | 0.005 / 0.13 |
| only places moved | 0.053 / 0.50 | 0.025 / 0.36 | 0.011 / 0.15 | 0.005 / 0.14 | 0.003 / 0.01 |
| CONTROL no stirring | 0.061 / 0.50 | 0.082 / 0.63 | 0.081 / 0.50 | 0.100 / 0.56 | 0.094 / 0.56 |

- CONTROL independent digits: 60 plans of 7 decisions, error 0. **Signals** (far cell acted on or not): 0 in this class, for every map, also without stirring. So here errors are wrong chances, not signals.
- **Linked deciders:** errors up to 0.38, signals up to 0.40 (M = 6) in the first 64 decisions. Its control with independent digits fails (0.22), so these numbers describe my rule only.
- **Chosen plans** ("turn, decide, add the new digit to a kept cell or not", all 2^T choices, 2^M starts). Linear and place maps: exact while T is small (up to about M), then error **0.5 a little after M decisions, whatever M**. Random map: worst plan of 16 decisions 0.26, 0.13, 0.067, 0.033, 0.017 for M = 6, 8, 10, 12, 14, so about 2·2^(-M/2). For random plans linear stirring looks fine; it isn't.
## Paper
- **Exponential life exists in the restricted class (PROVED, sketch).** Let the store be a clock with 2^M positions that reads a hidden table of random digits. For one plan of T decisions, one table entry changes a chance by at most T/2^M. So the chance of an error above e is at most 2·exp(-2e²2^M/T²). Summing over all plans, with b choices per decision, some table keeps **every** plan below e as long as T is at most about **(2e²2^M / ln b)^(1/3)**, even for observers who know the table but not the position. The measured version adds the digit too; that isn't covered.
- **Upper end:** the clock is back after 2^M decisions. A digit kept for one round then agrees for certain, error 1/2.
- **Exactly right:** at most M independent digits come from M digits, so at most M such decisions.
## One-to-one, by the law, and undoing
- **One-to-one: yes** (every part is). By the law: the map can be a fixed built-up one; no chance enters after the start. But a hidden even start and the ban on reading the store remain premises.
- **To undo a decision** an observer needs the backward map, or the store's pattern, or about as many repeats as the map's return time, up to 2^M. A linear map is undone by a parity of about M + 1 kept digits.
## Honest answer: how long? (M room for traces, K own digits, e noticeable error)
- **e = 0:** about M decisions. **e > 0, restricted class:** at least of order (e²2^M / ln b)^(1/3), b growing like a power of K, and at most 2^M. A single plan needs M of about 2·log2(1/e). Observers who keep more than M even answers and compare them all can tell (counting).
- **But observers wear out first** (PROVED): every act here, forgotten decisions included, leaves the visible cells at least as mixed as before. The total blankness never grows; only exact undoing restores it. So lasting *S* > 2 with forgotten decisions needs a supply of blank cells, whatever M is.
- **Unresolved:** linked deciders, which *S* = 2.5 needs. I don't know a finite stirred world for them, and have no proof against one.
*Forecasts:* 2, 3 and 5 right for the restricted class; 1 wrong as a general statement (linked deciders). 4 right. First version used one digit per decision and failed its control; the present class was chosen after that. Processor time 53 seconds. Programs: u1-first, u1 with w2, u2, u3.
