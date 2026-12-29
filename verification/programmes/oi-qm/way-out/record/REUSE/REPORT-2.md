# REUSE, card 2: harmless return instead of a way out (q=2)
**Result: the mask works, on two conditions.** Then returning waste is no longer the danger; observer memory is. Each returning helper is exactly one sample of Raz's learning problem. The record opens only if observers learn one further parity, a.P. The way out is replaced by three needs: about 2N fresh public digits, at least one clean digit, and the store's interior out of reach. The two conditions:
- Nobody touches the helper between the kick and the end of the mask, a short closing time instead of "for ever".
- The coefficients are unreadable before they are used.

## 1. What observers see (PROVED by linear algebra; ALL of 2,000 samples agree)
- Start: store P (N digits) out of reach, all values of P equally likely. Record (x_r, p_r). Helper with x_h = 0, p_h = 0 known. Public a and a' fresh, uniform, unknown until use (written in by hand).
- Pass 1: p_h += a.P. Kick (KICK's B1, al=1, be=0): x_h += x_r, p_r -= p_h. Pass 2 (mask): p_h += a'.P. The store's X changes only by public multiples of x_r and is never needed.
- The helper comes back as **(x_r, c.P) with c = a+a' public and uniform: exactly one sample (c, b) of Raz's problem.** The record now holds p_r + a.P.
- So even an observer who reads the whole helper and the whole record (more than KICK allows) opens the record iff a.P lies in the span of the parities they hold. **One further parity**, and its coefficient a is fresh, uniform and independent of c. This is Raz's "predict the next b" (quoted in MAIN/STORE; not checked by me).
- **One sample per helper, not more,** if nobody touches it between kick and end of pass 2 (else it shows a.P: opened at every use, S5), nobody reads part of a pass (a prefix shows single P_j), and a, a' are unreadable until use (a' published beforehand with only a fresh: not settled).
- Different records carry their own p_r, so record contents tell nothing about P.

## 2. Program mask.py (N=12, sheet SHEET-2.md written and hashed first, 13.1 of 110 s)
| case | share of records opened |
|---|---|
| CONTROL unmasked, observers keep nothing | 1.000 at every use |
| helper read between kick and mask | 1.000 |
| masked; this attacker keeps k samples (about k(N+1) bits), uses after 2N | k=0: .0004, 4: .010, 8: .12, 10: .43, 11: .75, 12: 1.000 |
- Forward and back restores everything: 0 faults in 2,000.
- About 2^(k+1-N): the helper in hand adds one sample to the k kept. **My sheet said 2^(k-N), off by this factor 2;** the sheet missed that sample. At k=11, .75 instead of 1, because the new sample is dependent half the time.
- This is one simple attacker (CALCULATED). Raz bounds all attackers below about N^2/25 bits (quoted). Full break at about N samples, N^2 bits, as expected.

## 3. What a finite world still needs, per repair
| need | per repair | can it be recycled? |
|---|---|---|
| clean helper | 2 known digits in; out comes x_r (the repair's check digit) and c.P | p_h: yes, a pass with c again resets it to 0 inside the store (PROVED, same gate). x_h: no, it carries the check, at least the error's entropy per repair; the earlier minimum was 3.36 clean digits per repair of a random shift for q=3 |
| fresh public a, a' | 2N digits, uniform, unread until use | not by observers' knowledge: a reused coefficient that observers kept gives a.P at once. Only unpredictable *to bounded observers* is needed, but a short seed doesn't do (Nisan bound, from memory) |
| store out of reach | N cells, for ever; no wear from honest use | the interior only, not the waste |
| memory in reach | all observers + kept helpers + coefficient cells < about N^2/25 bits | returning helpers count here, about N+1 bits each kept |

- **Gain against the way out:** in a finite world everything comes back; with the mask what comes back is a sample, not a key. The bound moves from R < N/3 (Theorem A) to R < about N^2/25 (Raz): a reachable world of W bits needs a store of only about 5 sqrt(W), life up to 2^(alpha N) uses.
- Fresh coefficients are 2N digits per use. A finite world of D unpredictable digits gives at most about D/(2N) uses, unless bounded-memory pseudo-randomness is enough. Open.
- Clean digits are still used up at about 1 or more per repair (the check digit). That is the sharper limit in a finite world.

## 4. The reusable receiver of #2098 (N8/REUSE)
It passes bits through and returns exactly, so it could be the wire that delivers helpers and coefficients. It supplies nothing missing: it makes no fresh digits and does not keep the store out of reach. Its common startup (17 x 17 states into 1) is many-to-one, so it uses clean digits from elsewhere. Silence or more than half of all single damages ruin it, so it would need repair itself. Not useful as part of the store; possibly as a wire, untested.
