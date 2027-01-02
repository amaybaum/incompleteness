# LEAN, card 2: ratio 1 (critic's Theorem D) is a theorem in Lean
Ratio.lean: rc=0, no `sorry`, no `native_decide`, only propext, Classical.choice, Quot.sound. I read CRIT/REPORT.md as the card allows.
## Result
Store = key u (never changed) + window v; stirring v <- v + c_t(u). Key k bits, everything else with the window m bits, 2^τ ticks, error 2^-e, m ≤ 2^l:
**k ≥ m + 3τ + 2e + l + 5 is enough.** With window b and outside R: N ≥ R + 2b + 3τ + 2e + l + 5. Whole.lean needed 3m.
Example in the file: 1029 bits outside (1000 memory, 14 cells, window), key of 1119 bits, 2^20 ticks: chance at most 1/2 + 1/128.
## Checked by the kernel
- `key_kept`, `never_lumpy` (critic's step i): for every plan, also many-to-one, each joint state comes from at most |W| of the |W||U| starts, so its chance is at most 1/|U| = q^(b-N).
- `few_bad_tables`, `one_table`: Hoeffding's count for tables: the bad share is at most exp(-y²/(2|U|)).
- `next_table`, `good_tables`: tables chosen one after the other, good for EVERY plan and EVERY known start of the outside, if 2^V·|A|·(V^V)^T·exp(-d²|U|/8) < 1 (V = states of window and outside).
- `protection_ratio_one`: |U|ε² ≥ 8T²((VT+1) ln V + V) gives total difference ≤ ε at every tick up to T. Plans: ANY maps, so erasing and bringing in clean digits are allowed.
- `whole`, `whole_in_bits`: with KICK's contacts and any memory of fixed size (forgetting allowed) all n records are named with chance at most q^-n + ε.
- `control_no_stirring`: tables all 0: chance 1 after three ticks.
## Where my proof differs from the critic's
No McDiarmid, no variance. The sum of absolute differences is the largest of 2^V sign tests, and each test is a sum over independent table values. The union over 2^V tests is small against the V^(VT) plans. It confirms his ratio and his 3 log T. My constants are a little worse. His own step (iii) isn't in Lean; it isn't needed.
## Not proved
- That ratio 1 is NEEDED. Known from below (N8, Drain): a full diary breaks "evenly uncertain" within N+1 readings. Between small memory and that nothing is proved.
- Existence only: random tables, one per tick, known to all. No simple or local rule. A clock version is in Stir.lean for permutations, not repeated here.
- Random permutations with ratio 1; more than N digits of memory with a flow of public random digits; max instead of sum for cooperating observers.
- In `whole` cells change by KICK's contacts only. Erasing of memory is covered there, resetting a cell isn't (the general theorem covers it for the difference to the ideal world, not for the limit).
- The plan can't touch the key. Whoever reads or changes the key directly isn't covered.
- By hand: KICK, one contact per tick, stirring between contacts, key and window uniform and independent of a known outside (except records and the p's).
