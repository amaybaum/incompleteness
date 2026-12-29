# OPP N9 card 2: attacking the store with fresh public a and masked return
q=2. P = N hidden bits, kick of use t is b_t = a_t.P. Observers know the law. raz2.py and raz3.py; sheet hashed first; 3.0 s.
## Verdict: the store moves the problem into the a-stream; it doesn't solve it
The store holds only if all of the following hold:
- the a's are uniform, fresh, and unread until use;
- they are never reused or changed by observers;
- the helper is closed from its first gate to its second pass;
- everything observers can re-read, the a-stream ahead included, is below about N^2/25 bits.
Several of these fail with very little memory:
| attack (KICK contacts) | works? | memory | label |
|---|---|---|---|
| observers choose, replace or select the a (a-cells pass them; facts can be rewritten) | yes: fix a, read one kick, next kick known | 1 bit | PROVED |
| a reused: a finite world brings the a-cells back with period K | yes, every kick from use K+1 on | K bits; test K=N: 1.000 (N=16..32; control fresh a: .501) | ALL USES SAMPLED |
| look-ahead: future a readable, again and again | yes: use N+9 predicted exactly | 1 running bit; coefficients recomputed from the stream (test 1.000; control blind coefficients .47) | sampled |
| biased a source (weight-1 a as extreme case) | yes, after about N ln N uses | N bits (test 1.000; control uniform a .50) | sampled |
| helper caught between kick and second pass | yes, at once | 1 bit | PROVED |
| helper caught half way along the line | prefix of length 1 shows P_1 | few bits | PROVED |
| masked waste caught, a and a' public | nothing beyond one more Raz sample (test .504) | - | sampled, small attacker only |
| dirty helper (x_h known, not 0) | no: it only shifts X by public amounts, X never leaves | - | PROVED |
| noise on P | no: it only adds unknowns | - | PROVED |
| cooperating observers | only the sum of memory counts, flight and re-readable streams included | - | see 2 |
**Look-ahead needs almost no memory (from memory, not checked):** finding the coefficients is linear algebra over GF(2). That is in NC^2, hence in space about (log N)^2 (Borodin), if the a's can be re-read while it runs. So the premise must be "a unreadable before use", not "a unread".

## Raz's theorem: what it says
- Lines 140-200 say what the coordinator quotes: memory below about N^2/25 bits, fewer than 2^(alpha N) samples, so the next b can be predicted with only exponentially small advantage. Theorem 1 itself: c < 1/20, success in finding P at most O(2^(-alpha N)). Prediction goes through the extractor step in the text, i.e. the stronger Theorem 2; the proof isn't checked.
- **About all observers together: yes, if "memory" means the whole state of one branching program at each time.** Delay lines, mirrors, waste in reach, notes in flight, and a-cells that can be re-read all count. It isn't a bound on each observer alone.
- Not covered: look-ahead (the model shows a_t only with b_t, once); a's chosen or influenced by the attacker; reuse; non-uniform a; q > 2; more than one kick per use. alpha is unnamed and small.
- Masked return keeps us inside the model only if the waste is ONE more sample with fresh public a'. If the a' could also be read early, see look-ahead.

## Where fresh a can come from in a deterministic finite world
- They are part of the state. Unpredictable to observers means: uncorrelated with all they hold until use. That is a second hidden store.
- **If the a come from a source of S hidden bits, observers with memory about S + N^2 and enough computing learn the source (S/N uses) and then predict every later a: look-ahead (PROVED in outline).** So the source must exceed observers' memory. Generators that fool memory-M machines need seeds about M log T (Nisan, from memory). With M up to N^2/25, the hidden a-source is LARGER than N8's store needs (N > 3R).
- In a finite world the a-cells come back: period K. Then K bits of memory break it (table). Masked a doesn't help, since they are public.
- So this store trades N hidden bits against N^2 memory only by asking for a stream of N fresh, unpredictable, unreadable bits per use, i.e. N*T over the life. A law that makes them from fewer hidden digits than observers' memory isn't known to me. Nisan's bound suggests none exists, for observers with enough computing (GUESS).

## Verdict per class
- Honest users: fine (no P needed).
- Small observers who can't touch, read ahead, reuse or bias the a: Raz applies, exponential.
- Observers with look-ahead, a influence, a finite world's return of a, or a biased source: broken with 1 bit to N bits.
- In a finite deterministic world the store needs an a-source with more hidden bits than observers' memory. That isn't less than N8's store.
