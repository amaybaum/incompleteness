# JOIN: explicit store with faulty clock and key, joined with repair
Paper work and a small test (2.9 of 170 s). q=2 in the sizes. My proofs are checked by nobody else.
## Results first
1. **Price of a fault (PROVED): every illicit digit costs the limit at most one digit.** Illicit = a stream digit that was read before, or is wrong in a key-dependent way, or is missing, or a key digit that gets outside. With L of them: chance to name all n records <= q^L (q^-n + eps). One step back of the clock already costs a full digit (OPP's attack), so the price can't be lowered in general.
2. **A single clock fault can cost everything:** a flipped high digit sends the clock back by thousands of ticks, and it never returns by itself. The clock must be repaired. A key flip is far milder: with slightly richer hashes it costs only sizes, no digit (PROVED on paper for one flip).
3. **Repairing the hidden key by comparing copies is allowed.** The differences show the noise, not the key. But a *failed* comparison writes a raw key digit into the waste. So the store's waste must stay out of reach, or it is paid for by item 1.
4. **One statement with one lifetime: complete, but conditional** (section 4). **Clean digits end first.** Life is linear in the stock F, whereas hidden digits and copies grow only like powers of log T. When the stock is empty the clock is no longer repaired, and then the limit is no longer guaranteed, soon after the record. With a faultless store it would have outlived the record.

## 1. What one fault costs
**Theorem 1 (price).** Fix the noise pattern, independent of the key. Let the outside receive the fresh stream except for L digits, each of which is *any* function of the key and the past. Then P(all n records named) <= q^L (q^-n + eps), eps from Lean's `whole_explicit`.
*Proof.* For each value c in q^L let plan_c put the digits c there by itself and use only the fresh stream. That is a legal plan. The real run is the run of plan_c on the event "the L digits are c". So P(real success) <= sum over c of P(plan_c succeeds) <= q^L (q^-n + eps). QED
- To keep eps small the field elements must grow by 2L bits.
| fault | illicit digits | note |
|---|---|---|
| clock skips ahead | 0 | unread blocks are simply not used (PROVED: identity maps in between) |
| clock back by d ticks | at most d·b | afterwards it runs on in fresh blocks |
| clock wraps | up to all later ones | same as a step back by everything |
| wrong digit in the calculation | b per wrong output | if later ticks start with clean work digits |
| contact "stir the window" fails | b | the window is bare for this tick |
| one key element changes at a time fixed by noise | 0 with cubic hashes, see below | |
**How much can be foretold after a step back by d?** With memory R: j given old digits are named with chance at most q^(R-j) + eps (PROVED: R digits can't hold more). So R digits for sure, and never more than d. Attack reaches it exactly (test S1).
**Theorem 2 (many steps back).** A run with f steps back is one single passage in which f+1 copies of the outside run side by side, their f starting states being guessed. Lean's bound with V^(f+1) states and V^f guesses gives: |E| >= 2^(2(2f+1)m + 2k + 2e) makes the real stream equal, up to 2^-e, to truly random digits *with the same repeats*. So steps back leak old digits, but never more about the key. Hidden digits grow by the factor 2f+1 at most (PROVED on paper).
**Theorem 3 (key flip; PROVED on paper, short).** Replace a·y+b by cubic polynomials with four hidden coefficients (any four values independent). One element of the key changes by a fixed amount at a fixed tick. Then the error stays of the same order if |E| >= const·2^(4m+2k+2e).
*Idea.* Stretches wholly before or after the flip each have a uniform key of their own. Follow the one stretch that contains it: it reads seed z before and z+D after. If the flip lies in its left half, the right half reads h(z+D), as good as h(z). If it lies in the right half, h(z) and h(z+D) are two *independent* seeds, by fourfold independence, and the offset is gone on all lower levels. If h itself flips, D depends on z; summing over the outside's states costs one factor 2^m in the error. QED
- For a·y+b this proof fails (h(z+D)-h(z) = aD is tied to a). No attack is known. Several flips: GUESS, 2(f+1) coefficients.

## 2. Construction: a store that repairs itself
- **Clock and key** in r copies. Each round compares copies through blanks and corrects by majority. The clock is a structure layer as in ../../N9/BUILD/REPORT-3.md or, simpler, r counters.
- **Calculation** gate by gate on r copies with repair after each gate (standard coding of circuits; QUOTED from memory, von Neumann). Every calculation starts with blanks.
- **Window:** each tick adds digits of s *different* blocks, each from a freshly repaired copy. One surviving block is enough to cover the window; it is bare only if all s last steps fail: chance (Cp)^s.
- **Is comparing hidden digits allowed?** Yes: copy 1 minus copy 2 is a function of the noise alone, if faults are shifts independent of the key. Even public differences would tell nothing. With a skipped contact the blank holds the key digit itself: rate 2p(1-p) per comparison. If this waste were reachable, L would grow by about 2p·r·N per round and the limit would soon be gone. **So the bin for the store's waste belongs inside the store** (same premise as P2). It needs no way out of the world, only room.
- **Clean digits per tick, as written:** u_store about (r-1)·(N + c·s·k·|key element|), one round per tick. From below: at least the entropy of the noise that is removed. The gap is large; undoing the calculation could narrow it (GUESS).

## 3. Observers' waste
The waste of the *record's* repair is made of facts outside. If it stays in reach it counts in m, the digits outside. Then m grows like u_rec·T and the hidden digits must grow like 4·log2(T)·u_rec·T. If it goes into the closed bin, m stays fixed. Both are finite worlds with linear life; the first needs far more hidden digits.

## 4. The joint statement
**Premises.** KICK contacts, one window, one contact per tick. Key uniform, unknown, independent. Clean stock F, the bin and the inside of the store out of reach. Noise: each contact fails with chance p, patterns p-bounded and independent of all contents; a failed contact is skipped, doubled, another gate of the list acting where it stands, or a shift. Coded calculation as quoted. A record code whose loss per tick is lam_rec, *with a supply of unknown digits as fast as the window gives them*.
**Sizes.** m = all digits outside the store with the window; k with 2^k·|E|_bits >= s·b·T; |E| = 2^(2m+2k+2e); N = (2k+1)(2m+2k+2e) hidden digits, in r copies.
 lam_store = G·(Cp)^min(s,(r+1)/2), G = number of coded places per tick.
**Statement.** Up to T = min( F/(u_store+u_rec), 2^k·|E|_bits/(s·b) ), with chance at least 1 - T·(lam_store+lam_rec) over the noise,
 (a) the record is still readable, and (b) all n records are named together with chance at most 2^-n + 2^-e.
*Proof.* Bad patterns (too many faults for a code, or a bare window) are defined by the noise alone, so leaving them out doesn't tilt the key. For a good pattern the outside sees each block's digit at most once, always covered by at least one fresh digit; that is a read-once plan, and Lean's theorem applies. Part (a) is the definition of lam_rec. Add up. QED, given the premises.
**So, for total error 2^-e:** r and s about 2·log(G·T·2^e)/log(1/Cp); N about 4·m·log2 T for m large; **F = (u_store+u_rec)·T.** Turned round: T is about F divided by powers of log. More than linear isn't possible in a finite world: repairs <= clean digits / entropy of a damage (N8, PROVED).
**Example (formula, c=1, G=10^4, Cp=.001):** 40 digits outside, T=10^6, error near .01: r=7, s=4, N about 4,000 (28,000 cells), about 7·10^4 clean digits per tick, F about 7·10^10. **Clean digits outnumber hidden ones by a million.**
**What ends first?** The stock F. Then the clock: unrepaired it fails after about 1/(p·log2 T) ticks and usually jumps far, and from then on Theorem 1 gives nothing. The stream itself (2^k) and the copies cost only logarithms.

## 5. Tests (t.c; sheet hashed first; SMALL)
| test | result | control |
|---|---|---|
| S1 real store, 65,536-element field, k=4: all d old digits named, memory R; 200,000 keys each | R=2: d=3 .500, 5 .125, 7 .032; R=4: d=3 1, 5 .500, 7 .126 (paper: 2^(R-d)) | without step back 2^-d |
| S2 ALL KEYS, k=2, fields 4 and 8, every element and moment of a flip | distance never larger than without a flip (.125; .0625), cubic (field 4) and linear | clock back one block: .5 |
| S3 clock of 10 digits, 1000 ticks, p=.001: share of ticks with repeated blocks | 1 copy .28; 3 copies .0019; 5 copies 0 | p=0: none; p=.01: .40, .13, .009 |
| S4 bare window at skip rate .05, s=1,2,3 | .050, .0025, .00012 | - |
| S5 raw key digit in waste, skip rate .02 | .039 per comparison | p=0: 0 |
S2 is weak: four output bits only. It shows no harm, it doesn't test Theorem 3's constants. S4 and S5 only confirm simple formulas.

## 6. Gaps and what is by hand
- (J1) Coded calculation in *local* form inside three dimensions, and its constants C, G, c: quoted or open. (J2) The record code: the flat torus needs two unknown digits per site and tick, one window gives b per tick. So b must be of the order of the block, or the waiting noise grows; lam_rec isn't computed here for a joint schedule. (J3) Several window digits per block and several blocks per tick: `all_levels` covers it, the join is by hand. (J4) Theorems 1 to 3 aren't in Lean.
- By hand, as before: P1, P2, P3, P4, P10, P11. **Weakened:** P5 (noise may move the clock, observers may not), P7 and P8 (faults allowed at a small rate). **New:** a closed bin inside the store; faults independent of contents.
- Observers who can cause faults on purpose, by choosing where contacts fail, aren't covered. They would pay one digit per fault by Theorem 1, but could buy many.
- The statement is about naming *all* records together, as in Lean. For a single record a bare window at the wrong moment is enough to open it.
## Verdict
**Complete conditional statement with named gaps; J2 is the largest.** It doesn't fail on the hidden key: that can be repaired without showing it. The weak spot is the clock, and the scarce thing is cleanliness, not hidden information.
