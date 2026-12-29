# LEAN, N10: ratio 1 is necessary, in full; both sides in one file
File: `Border.lean` (output `Border.out`): rc 0, no `sorry`, only the three standard axioms. 34.3 of 180 s. Expectations written first: `SHEET.md`, hash in `SHEET.sha`. All five expectations held.
## Checked by the kernel (LEAN)
World: KICK's own `real`, `tick`, `Move`, `Insiders` (act/learn), `begin_`, `out`, word for word from N9 `Ratio.lean`. Store law: any maps `mix t` on (window digit, rest), depending on time, non-linear, one-to-one or not.
1. **Start by start** (`holds`, `named_iff`): waiting ticks read the last window digit and feed 0; then one digit stays unread, reader and record meet, the reader is shown, the record is turned and shown. For EVERY start of store, cells and memory both digits are named exactly when the unread digit was foretold, and it stays so for ever.
2. **Memory** (`anyLaw`, `anyLaw_fits`, `moved`): an actual plan. The notes are ONE start of the store that fits all that was seen (as many values as the store has states) plus two digits. Any memory of at least that size will do. With reader 2, record 2, window 1 that is N + 7 digits outside: the critic's number.
3. **Chance** (`best_tick`, `every_store_falls`): for every law and every T there is a plan that from tick T+2 on, for ever, names the chosen record with chance at least 1 - log2(number of store states)/T. Any number of other records and cells may be there.
4. **Both sides** (`Border.border`), same `chance`, same outside (one record, one reader, memory; m bits with the window):
   - some stores with k more bits than the window hold EVERY plan to 1/q + 2^-e for 2^tau ticks, if k >= m + 3 tau + 2e + l + 5 (m <= 2^l);
   - NO store with at most 2^m / q^7 states protects, whatever its law.
   `in_numbers`: 1029 bits outside, 1048576 ticks: some store of 1120 bits holds all plans to 1/2 + 1/128; against every store of 1022 bits some plan reaches 0.998.
5. **Linear law, the same at every tick** (`linear_store_falls`): window digit n is a fixed combination of digits 0..n-1 (Cayley-Hamilton). Chance exactly 1 from tick n+3 on, with a memory of three digits for ANY size of the store. Such a store protects nothing.
Controls (`decide +kernel`, swap law on 2 bits): same plan and teller, digit not foretold: chance exactly 1/2; two digits later, hidden bits used up: chance exactly 1. So "foretold" can't be dropped.
## Premises, written in by hand
- Store start uniform and hidden; its law and the clock known and not counted. Finding the forecast costs nothing in this world.
- Observers hold the window all the time: exactly one contact per tick, all theirs. The plan is made for one law, one T and the known x of the reader; the memory's start may be anything.
- The memory may overwrite (`learn` need not be one-to-one). This holds on BOTH sides alike. A one-to-one update is not in the file (paper only: NEED.md, step 2).
- Facts are read without error and arise only at the window.
## Not proved
- The strip between the two sides: from 7 digits below to 3 tau + 2e + l + 6 bits above the outside. Nothing is said there.
- "Some store protects" is existence (key tables), no simple law. `linear_store_falls` excludes only linear laws that stay the same; linear laws that change with time fall under item 3 here.
- One record at one chosen time; not every use of a record, and no rate for repeated openings.
- Starts that are not uniform, and observers who share the window with others who feed unknown digits.
Nothing here says that OI or quantum mechanics is derived or refuted.
