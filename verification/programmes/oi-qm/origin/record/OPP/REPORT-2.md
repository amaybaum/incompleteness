# OPP N10 card 2: criticism of AUDIT-A (REUSE/REPORT.md)
## P1b ("a site seen at every tick shows both digits"): right for its reading, but the reading isn't the one OI needs
- **Arithmetic: confirmed.** My run, ring of 6, 8, 12, q=3, one site seen at every tick by a recorder OUTSIDE the law: 8, 10, 14 of the 12, 16, 24 site digits become known (the rest are hidden by mirror symmetry). That is more than half, so there is no "one of two" limit. For three sites seen, AUDIT-A's own figures agree.
- **But that recorder isn't part of the world.** OI's observer is "a proper subsystem ... coupled to the complement H through phi" (Main 44, Definition). Its records are states of the same bijection (Main 62: injectivity is "the requirement that the dynamics preserve the observer's records"). "Seeing" means: one's own cells change by the law.
- **Observers made of the same cells (inworld3.py).** Each tick a fresh diary cell (x known, p unknown) copies the site's present value by a gate that keeps the pairing (checked: S W S^T = W at every tick). The site gets the diary cell's unknown p in return. Then the diary knows **1 site digit per seen site, whatever T**: 1, 1, 1 for L=6, 8, 12 with one site; 3 with three sites. Every later reading is masked by an earlier p.
- CONTROL: diary cells known in both digits give 8, 10, 14 again, exactly the outside recorder. **So P1b is the known-supply case (Gonda et al. Thm 3.3; N7 bound n+L), not a gap in OI's site picture.**
- **PROVED (N6 Theorem J, linear form):** in ONE pairing-preserving linear world, if what is known at the start pairs to zero (x of every cell known, p not), then at every time the known functionals pair to zero. So observers and all their notes together hold at most half of any unknown pair: with diaries, with any number of observers, for ever. The cost is exactly: no cell is known in both digits.
- **Readings of "observer" or "visible" and their costs:**
  - observers outside the law: P1b holds, no limit; but Lemma 2 excludes them.
  - in-world cells with unknown partners: limit holds for ever; costs P10, since clean cells must be half-clean only.
  - readings only through contacts: the same as the in-world case.
  - coarse-grained seeing (a block sum read at two ticks): its two readings are again a pair whose pairing is the block size mod q. An outside observer gets both digits unless q divides the block size; in-world, the same masking applies. Nothing gained.
- **Can observers in a linear world decide anything? No (PROVED):** a linear map can't branch on a digit; facts only add. Decisions need gates steered by facts (KICK's B1), which aren't linear. That brings back OI's state-dependent graph (SM 102-110), whose example keeps the pairing in only 1 of 64 states (AUDIT-A). **This clash, not P1b, is the real cost: limit and decisions together need a non-linear rule that keeps the pairing, and OI's example doesn't.**
- Caveat on my run: a plan with one diary cell per tick, one site, one gate type. Not all in-world plans; Theorem J covers them.

## The three horizon problems
- **Time, right.** GR 112-134: at t << tau_B the deep sector is frozen, correction O(t/tau_B), about 10^-32. Sharper consequence: a deep part that renews boundary digits between two contacts changes the leading-order law, and then the boundary-only dependence lemma, from which GR derives hbar, no longer applies (GR 134). **AUDIT-A's "single premise that buys most" contradicts GR's derivation of hbar.** It is a conflict, not a gap.
- **Place, right.** Main 78 counts "A/eps^2 hidden modes at one nat per boundary mode": these are boundary modes, i.e. the window. The deep part's size is gauge (GR 142; Substratum 92), so OI neither supplies nor forbids a key there.
- **Count, right with a correction.** Main 218: "the number of distinguishable positions ... |C_V| ~ (L_H/eps)^3 ~ 10^183". That is a count of STATES of one position (about 608 bits), not of digits. Read as lattice SITES with one digit each it exceeds 10^122; read as states it is tiny. OI must say which, as AUDIT-A says. The conclusion stands, the reason given is one of two readings.

## Verdict
- P1b: arithmetic right. As a conflict with OI it holds only for observers outside the law, which OI's Lemma 2 rules out.
- The real conflict is decisions against linearity.
- The horizon problems are right. The time problem is worse than stated: it hits the derivation of hbar.
- Programs inworld.py (bug: gate sign and copied views), inworld2.py, inworld3.py (constants). Sheet hashed first; the expectations held after the fixes. 0.6 s.
