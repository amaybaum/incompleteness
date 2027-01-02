# BUILD: one local law in three dimensions, faults everywhere
Paper work plus a small simulation (64 of 200 s). Line numbers: ../../N8/LIT. I read the parts named and checked no proof of theirs.
## Results first
1. **The timetable no longer has to come with the stream.** Each place can keep its own coordinates and clock as facts and repair them by majority with its north and east neighbours. All decisions then rest on facts, and the limit stays.
2. **Version A (each place stores its full coordinates): complete conditional argument, but not for unlimited size.** A place needs about log L digits, so the tolerable fault rate falls like 1/log L. At fault rate p it covers sizes up to about exp(const/p).
3. **Version B (constant cells, hierarchy by self-simulation, facts only): argument with named gaps (B1-B3 below).**
4. **The published theorem can't simply be quoted for either version.** Wrong instructions come in clusters and are *not* "p-bounded" (PROVED). A new lemma closes this hole: clusters are harmless if large ones cost enough faults.
5. **Common ticks are still needed.** Single missed ticks are harmless; a world without a common tick isn't covered. The start must be right up to rare isolated errors.

## 1. The law
Per plane site: two memory pairs (edges of the torus code) and one word s=(x,y,t) of facts. The stream brings, per tick, two cool pairs (x=0, p uniform, independent, unknown) and blank facts. One tick:
(a) copy the words of north and east into blanks; (b) new word = majority of self, north, east with offsets (x-1 from east, y-1 from north, t+1 for all), written into blanks and exchanged for the old; (c) look up the due gadget; (d) each cool pair visits the four edges of its check (KICK), is shown, and its sign becomes a fact; (e) signs go to the neighbours, facts choose the shift of the edges; (f) everything used moves out one layer, fresh cells move in.
Every step is a shift, exchange or relabelling chosen by facts, so the whole is one-to-one on an endless line of layers. It is the same at every site and tick. In A the rule contains the number L.
**By hand:** block, code, gadget table, start word at every site, cool stream, open outlet, common tick.
**Use of clean digits:** per site and tick about log L (A) or a constant (B), always.

## 2. The structure layer
- *From the text:* the registers of 2601.20818 know the place only within one block (M x M x T0) and are constant in size (Def. 7). Higher digits live in simulated higher cells, stored in the data track below (1531-1540). Read literally, the layer alone does **not** give the full timetable of 2412.19803. Hence A or B.
- *Faults:* wrong sites shrink from the north-east. A wrong set never leaves its bounding triangle, whose norm falls by one each tick (PROVED: at its slanted edge at most one of the three voters is wrong).
- *Start:* a strip of wrong words around the torus never heals, even without noise (ALL STEPS of one case; the same strip with a gap heals). The layer keeps a pattern; it doesn't make one.
- *Ticks:* one missed tick is one wrong word, voted away next tick. Without a common tick their "marching soldiers" are only argued in the text (3040 ff.), and 2412.19803 assumes common ticks for the gadgets.
- *Needs:* only facts and blanks in A. In B only if data code and higher levels are repetition codes of facts; their text mentions such a classical version but doesn't prove it.

## 3. From a contact fault to a lost record
1. A failed contact touches at most one word, or one check's four edges and its sign. (Neighbour's word and my copy of it may both be hit: still one vote.) Chance per site and tick: at most c·p·log L in A, c·p in B.
2. **Not p-bounded (PROVED):** a wrong row of s sites with one further fault per tick at its end stays wrong for ever: s+T faults, s·T wrong places. No p' < 1 satisfies P(all A wrong) <= p'^|A| for all A.
3. *Witness property.* Every wrong place has w >= 1 raw faults as its cause, all within distance c·w^(1/a), with at most C^w possible causes. A: a=1, by the known explanation trees for Toom's rule (quoted, as in their Lemma 11). B: a damaged level-j block has size M^j and costs about 2^j faults, so a is about log 2/log M (smaller if the time scale is worse).
4. **Lemma (PROVED on paper, new, unchecked by others).** Let a rectangle of level i+1 be bad if it contains two bad ones of level i; let sizes grow by s per level. Given 3, P(a level-l rectangle is bad) <= (C'p)^(c·2^(d·l)), d = min(1, a·log2 s).
   *Proof.* Choose disjoint causes, largest first; every wrong place then lies within three diameters of a chosen one that is no smaller. Go down from the bad rectangle; stop where one chosen cause of comparable size explains it; otherwise split into its two bad children. The stops satisfy sum 2^-(l-i) = 1. A cause serves only stops of one level, a constant number N of them (else the parent would have stopped). A stop at level i costs at least c·2^(d·i) faults. So all causes together cost at least (c/N)·2^(d·l), since d <= 1. The number of such trees and of the causes' places is at most C^(total cost). Sum up.
5. A rectangle with at most one failure works correctly: Theorem 5.1 of 2412.19803. **Premise:** its proof must hold for *every fault set*, not just on average. The definition (3272) and the proof's structure (4040-4180) read like that; I haven't checked its 50 pages.
**Result, given the premises:** life still grows like exp(const·L^b), in A as long as p·log L stays below a constant, in B with smaller b.

## 4. The limit
**Allowed faults:** a failed contact does some other gate of the list, a random shift, or writes wrong facts. Then every history, wrong instructions included, is a plan of the law chosen by facts, and Theorem J (N6/O1/JOINT.md) applies word for word: **at most n of the 2n digits become facts, for ever, against full diaries, at any fault rate.** A half-finished check shows a partial sum; it harms the memory, not the limit. The checks themselves give n-2; the two protected pairs stay open.
No decision rests on a hidden digit; the stop rule isn't touched. In B this would break as soon as a higher level were stored in unread pairs.
**Not covered:** faults that carry a spent cell back into the plane (then n+m, m = cells returned) or make unread digits decide.

## 5. Simulation of the weakest step (CALCULATED, small sizes)
Not the torus code (their gadget drawings are missing in the text file) but Tsirelson's one-line automaton from the same paper: 27 rows, L=9 and 27, driven by words with faults and majority. Own noise of each digit .003 per tick. Loss per row and period (36 or 216 ticks):
| fault rate per word | L=9 | L=27 | same density, *independent* wrong words: L=9 / L=27 |
|---|---|---|---|
| .01 | 3.3e-4 | 3.1e-5 (1 loss) | 3.8e-4 / 9.3e-5 (3 losses) |
| .03 | 8.9e-4 | 7.4e-4 | 9.2e-4 / 8.0e-4 |
| .06 | 2.4e-3 | 6.0e-3 | 2.5e-3 / 8.1e-3 |
| missed ticks .03 | 8.6e-4 | 7.4e-4 | - |
- Clusters do no extra harm here. The larger size clearly wins at .01; at .03 it is equal per period within error (7 times better per tick); at .06 it loses per period.
- **One damaged block** of 3^j sites and 6^j ticks at random places: always wiped out for n >= j+2 (0 losses in 39,000 tries), as the lemma's picture demands; j=n-1 loses in 0.6 to 19 %, j=n in half or all.
- *Controls:* without correction 97 % and 92 % of the words end up wrong and L=27 brings nothing (5e-4 per tick for both). I had expected loss near 1/2 per period; it was .02 and .11: **expectation wrong**, order right. Far above threshold: .42 and .51. Majority without Toom's geometry: 348 of 400 blobs survive; with it 0. One wrong word: 29,160 tries (all sites, random wrong words), always repaired after one tick.

## 6. Gaps
**A:** (A1) 2412.19803 for every fault set; (A2) step 1's constants for the four-visit check; (A3) word work of depth about log log L inside a tick, during which the pairs wait. *GUESS:* storing words in small codes would remove the log L.
**B:** (B1) their theorem written out for a facts-only version; (B2) **the main hole:** higher cells must hand "which gadget is due" down to all places below, in time; their rule has no such channel. It seems buildable (the timetable is known in advance), but nobody has written it; (B3) block and time scales of both hierarchies must fit, with idle gadgets as filling.
**Both:** common tick, right start, open outlet, endless cool stream.
## Verdict
**A: complete conditional argument up to size about exp(const/p). B: argument with named gaps, B2 the largest.** The authors' suggestion holds for place dependence in A, is plausible in B, and is unproved for timing. The price moved: the pattern is needed once at the start instead of for ever in the stream; the cool stream is needed for ever.
