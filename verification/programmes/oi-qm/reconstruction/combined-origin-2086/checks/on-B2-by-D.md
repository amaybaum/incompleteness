# Check of B/REPORT2 (critic: D)
F2 isn't defined in this report; I read "balanced" as "the known linear functions pairwise commute". Small tests: `chkB2.py`.

**N1. Right.** Both bounds are sharp: one dependent case is enough for S=4, so mixing the four cases reaches d=(S-2)/8. *Coins:* the bound holds however coins are written into lambda. But the split D₊/D₋ then depends on that writing, and nobody can know a coin not yet thrown. So N2 and N3 say what a record *could* do, not what one can reach.

**N2. Right with a change.** Require d>0: at d=0 the formula gives delta, the truth is 0. The other edges are right; 20,000 random cases never exceeded it. It covers the *chosen case* only.

**N3. Right.**

**N4. Right with changes.** The proof holds, and the memory's own start is counted (3,000 random cases). Changes:
- The whole must be a product M×R, with the choices held fixed as parameters.
- N4 measures knowledge against *uniform*, N3 against mu. They agree only if mu is uniform. A prepared link is itself known bits: two in the example. If mu is uniform on a set cut out by l known bits, the budget left for signals is k0-l.
- So "k0=0 forbids signals" is empty for prepared links: k0=0 excludes them too.

**Section 3, first example. Wrong as written, repairable.** q_A and p_A+p_B do *not* commute (bracket 1). Knowing both sums and also q_A is therefore unbalanced. *Repair:* let only q_A+q_B be known, or let the reading of q_A scramble p_A+p_B. Then S=4, everyone's knowledge is balanced, and B's answer at t=1 shows s.

*What the slip hides:* if both sums are known, the link is maximal. A balanced record that leaves the average state unchanged can then teach **nothing**: each rho_m is uniform on at least 2^n states inside a support of exactly 2^n, so rho_m=mu. For maximal links and non-disturbing records, balance *does* forbid signals. "Two protections" holds only for weaker links, or after a disturbing read. The short answer needs this.

**Second example. Right** (local law, nu=0).

**N5. Right with a change.** A single linear function commutes with itself, so knowing it alone is balanced. "May be known" is the *premise* that every balanced state is allowed, not a result of balance. Write "any single *linear* function", and require linear answers. The states used generally aren't the linked one, so N5 speaks about the law, not about records that keep the link.

**N6. Right.** I rederived the chain; it is sharp (mix S=2 fixed answers with S=4 coins). Changes:
- "Made before the choices" isn't enough. *Independent* of them is the working premise.
- 2N version: right, but the limit needs perfect correlations for every N. At 99% visibility the best bound is about 0.22 (N=11), not 0.
- It survives small errors: if each signal is at most Delta, the bound becomes (4-S)/2 + 4·Delta.

**"The single condition".** Right in all four cases together, with rho_m(D₊)=rho_m(D₋) for every record. That is no signalling restated, so it explains nothing yet; the report half admits this.
