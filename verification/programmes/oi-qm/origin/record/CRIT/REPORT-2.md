# CRIT, card 2: check of BUILD's joined store (paper; one small recomputation, 0.02 s)
**Verdict: the three theorems hold, but Theorem 1 needs another proof. The joint statement closes for (b), the limit, given its premises; (a), the readable record, is assumed, not proved. One premise is unstated and heavy: clean cells don't spoil while they wait. My proofs below are by hand, checked by nobody else.**
## 1. Theorem 1 (price of a fault): result right, proof as written WRONG
- **The step "plan_c is a legal plan" fails.** Putting a known digit c at the window is no KICK contact; it is exactly what the limit forbids. For n=1, L=1 each plan_c opens the record with chance 1, so the sum gives q, not q * q^-1.
- **Repair (PROVED).** Compare with a world where each illicit digit e is replaced by a fresh random digit w. Given the whole past, w = e has chance 1/q, and then both runs are the same. So P(fresh world succeeds) >= q^-L P(real world succeeds). In the fresh world Lean's bound holds, because the extra random digits can be fixed one by one. Same bound as BUILD's.
- **Digits arriving during the run, later choices depending on them:** covered, since the comparison goes tick by tick.
- **Places of faults depending on the key: NOT covered.** Which stream digits get used would then itself tell about the key. A sum over the possible patterns repairs it: factor (number of patterns), about log2 T extra binary digits per fault. The joint statement doesn't need this, because its noise is independent of contents.
- The table's costs (skip 0, d steps back d*b, bare window b) are right.
## 2. Theorems 2 and 3
- **Theorem 2: right.** f+1 copies side by side, guessed starting states, the error summed over V^f guesses: this gives 2(2f+1)m + 2k + 2e. It needs the version of the Lean bound for ANY maps, since the copies share one read digit; that should be said. The places of the steps must be fixed by the noise.
- **Theorem 3: right as a sketch; I found no wrong step.** Flip in the left half: fine even for linear hashes. In the right half: the points z, z+D, z', z'+D are four different ones except for a share of about 1/|E|, so fourfold independence is what is needed. If h itself flips: at fixed z, h(z) is still uniform, and summing over at most 2^m middle states gives the factor 2^m, hence 4m instead of 2m. Constants aren't worked out. "Several flips" is rightly marked GUESS.
- **Unclear:** the joint statement counts N = (2k+1)|E|, i.e. linear hashes; Theorem 3 needs (4k+1)|E|. No contradiction, because good patterns contain no uncorrected flip. But the example then doesn't use Theorem 3.
## 3. The joint statement
- **(b) closes for q=2:** bad patterns depend on noise alone, good ones are read-once and covered, then Lean. **For odd q there is a gap:** a *doubled* show (allowed by the noise premise) copies 2x and brings p back, so x is read without a kick. That happens at rate p, not (Cp)^s, and isn't among the bad patterns. For q=2 the doubled show does nothing.
- **(a) is no result:** "the record is readable" is lam_rec by definition, and lam_rec isn't computed. The joint lifetime is therefore conditional on J2.
- **Unstated premise, heaviest of all in the example:** faults occur only at contacts, so the waiting stock F stays clean for the whole life. If waiting cells spoil at rate p0, most of the stock is dirty after about 1/p0 ticks, and "life linear in F" fails.
- **Other premises that carry much:** coded calculation (quoted), and an outlet to the bin that is a second door besides the window (only for facts, only outwards).
- **Not empty:** for finite T the premises don't contradict each other. No model fulfilling all of them has been written down either, because of J1 and J2.
- **J2: real, but not serious in the way stated.** Too few digits per tick can be cured by several stirs per record tick or by b as large as the block; that costs m, not the proof. If only contacts are faulty, waiting costs nothing. If waiting is noisy, J2 is serious, and so is the stock. What stays hard is transport from ONE window to all places of the code: about one contact per step of the way, so the error grows with the block's width.
## 4. The numbers
| | BUILD | recomputed |
|---|---|---|
| hidden digits; cells | 4,000; 28,000 | k=15, 124-bit elements: 3,844; 26,908 |
| clean digits per tick; total | 7*10^4; 7*10^10 | 67,704; 6.8*10^10 (store only, u_rec left out) |
| total error | near .01 | .010 (faults) + .008 (limit) = .018, record's loss left out |
| clean against hidden | "a million" | 18 million per hidden digit; 2.5 million per cell |
- r=7 and s=4 are right. The general formula is too large for s: it needs one log(GT2^e)/log(1/Cp) = 4.04, not two; r needs 2 x 4.04 - 1.
- **40 digits outside are too few for the torus of J2:** width 7 has 98 pairs = 196 digits. With m = 236: 13,800 hidden digits, 97,000 cells, 2.4*10^11 clean digits. The conclusion "clean digits are the scarce thing" stays.
