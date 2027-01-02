# Point 4 again: an explicit store with a full proof (coordinator, 16:28 UTC, after OPP card 3)
**Store.** Key = (x, (a_1,b_1),...,(a_k,b_k)), all in the field E with M = 2^m elements, uniform, hidden, NEVER changed. Block number i in 0..2^k-1 with binary digits i_1..i_k gives
 g_i = h_1^(i_1)( h_2^(i_2)( ... h_k^(i_k)(x) ... )) with h_j(y) = a_j y + b_j (order: level j joins two neighbouring stretches of 2^(j-1) blocks; h_k acts first).
Tick t: the window v (b bits) becomes v + (next b bits of g_0 g_1 g_2 ...). One-to-one, one short rule with a clock. No table. This is Nisan's generator (1992) used as a store.
**Observers.** Anything outside the key: window and all notes, W = 2^s states at the end of a block, s = R + b. ANY map per tick (erasing, copying notes, clean digits), chosen knowing the rule. They can't touch the key or set the clock.
**Theorem.** After any number of ticks up to 2^k m / b, the state of the outside differs from the world with fresh window digits by at most eps = 2^-e (half the sum of absolute differences, averaged over the key), if
 **m >= 3k + 7s + 3e + 3, hidden digits N = (2k+1) m.**
**Proof.**
1. One stretch of 2^j blocks acts on the states as a matrix. For stretch c at level j let P_c be the matrix (chance over x, with h_1..h_j fixed) and U_c the matrix with fresh digits.
2. Two neighbouring stretches c, c' read z and h(z) with h = h_(j+1). For states p, r, q let A = {z : c takes p to r}, B = {z : c' takes r to q}, densities al, be. Over the random (a,b) the values h(z) are uniform and pairwise independent, so by Chebyshev |Pr_z(z in A, h(z) in B) - al be| > d for at most a share 1/(d^2 M) of all h.
3. There are at most 2^k pairs of stretches in all levels together and W^3 triples each. So all differences are at most d except for a share 2^k W^3/(d^2 M) of the keys. (The sets A, B at level j+1 depend only on h_1..h_j, which are independent of h_(j+1).)
4. For good keys, for every row: |P_(cc') - P_c P_(c')| <= W^2 d (sum over r and q), so the error E_j of a stretch (sum of absolute differences per row) obeys E_(j+1) <= 2 E_j + W^2 d, E_0 = 0, hence E_k <= 2^k W^2 d.
5. Take d = 2^-(k+2s+e). Then E_k/2 <= eps/2 and the bad share is at most 2^(k+3s+2(k+2s+e)-m) = 2^(3k+7s+2e-m) <= eps/8. Together below eps. QED (Stopping within the last block changes nothing: count the rest of the digits as unread.)
**No union over plans is needed,** because all chance sits in the hidden key. Plans may know the whole rule.
**Size.** s=41 (40 bits outside, 1-bit window), e=7, 10^6 ticks: k=12, m=347, N=8,675 hidden bits (random tables: 119). For k much smaller than s life is about 2^(N/(14 s)); it never exceeds about 2^sqrt(N/6). So: longer than any power, but not exponential in N.
**What it costs physically.** Per tick up to k multiplications and additions in E inside the store, by reversible local steps with a few clean work digits that come back clean. So contacts must be that rare. The clock has about log2(T) digits, everybody may read it, nobody may set it.
**What isn't new:** generator and method (Nisan 1992, from memory; proof written out here). New at most: its use as a physical store.

## After the checks
- Adversary (`OPP/REPORT-4.md`) and Lean investigator (`LEAN/REPORT-3.md`): the proof is right for the class stated. Small missing condition: *b* must divide *m*.
- `LEAN/Explicit.lean` proves the store in full by a shorter route: |E| >= 2^(2m'+2k+2e) for 2^k ticks, with m' the bits of everything outside the key. In the example about 3,540 hidden bits instead of 8,675.
- When the clock runs through or steps back, protection ends or a digit is given away. Faults in the key or in the inner calculation aren't covered.
