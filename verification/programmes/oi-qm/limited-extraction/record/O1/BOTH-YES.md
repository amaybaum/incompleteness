# BOTH-YES (O1): both strengths in one law, by counting meetings
## Answer
**Yes, if a carrier of waste may count its meetings without limit** (infinitely many states per particle). Law RC below: one-to-one, exact energy and momentum. A protected digit becomes an ordinary fact, may be copied freely and decides what comes next; every place may be prepared, all waste may return, insiders may know everything except the carriers' contents;
what is held in facts, or in any two separate places, stays at most n of 2n. PROVED.
**With a finite counter of k bits: the same, for the first 2^k - 1 steps after the start, against everyone.** After that insiders can win, and exactly 2^k meetings with the waste are enough. PROVED.
It isn't an explanation: the counting rule and "a full pair never acts on a bare digit" are written by hand. It shows that the two strengths don't contradict each other, and what the way out costs.
## Law RC
Matter as in RI: place, two speed vectors, hooks, bonds; digits x, p; state *full* (x,p hidden: no rule looks at them) or *bare* (x and p are ordinary facts). **Token:** place, speed, a digit d, a whole number t (any sign). Tokens form no bonds. No condition on speeds.
Contact, exactly two on a site and not bonded to each other:
- **matter with token:** if t=0, the matter's p and the token's d change places and full<->bare. In every case t -> t+1. No push.
- matter full with bare: turned, (x,p)->(p,x), if the bare x=1; then push. Bare with bare: push iff both x=1 (any one-to-one rule on bare digits may be added, free copying included). Full with full: push. Token with token: nothing.
**One-to-one:** t -> t+1 is one-to-one on all whole numbers; going back, t'=1 tells that an exchange happened. The other rows as in RI. Energy and momentum: only pushes (R).
The rule has no built-in direction of time: the backward law is the same law with t replaced by 1-t.
## Theorem RC (PROVED)
Start: n carriers, full, U = their 2n digits, uniform and independent of everything else. Everything else arbitrary and known to all: places, speeds, bodies, tokens with any t and d, anybody anywhere, prepared for any plan. Let V be the complete history of all places, speeds, hooks, counts, full/bare flags and all bare digits.
**(a)** H(U|V) = n digits at least; V is fixed by the start and at most one digit per carrier. **(b)** If N can be read from a set A of cells and also from a separate set B (hidden contents and spent tokens included), then I(U;N) <= n. **(c)** With t counted mod T: nobody gets a second digit of any carrier from V earlier than T steps after its split;
 with M_i meetings of carrier i's waste after its split, H(U|V) >= n - #{i : M_i >= T}.
*Proof.* (a) While a carrier is full its contents influence nothing visible; it is U_i, turned or not, as V tells. Its first exchange shows one digit; the other sits in a token with t=1. From then on t only grows, never 0 again, and d is used only at t=0. So that digit never influences anything. The d's that do enter matter come from the start. Induct over the steps.
 (b) Given V and the start, the digits not shown are uniform and independent, and each full pair or spent token sits in ONE place. A and B hold different ones; N is a function of independent things in A and also of those in B, so given V it is constant. Hence I(U;N) <= I(U;V) <= n.
 (c) The digit is used again only when t has gone from 1 to 0 mod T (T-1 meetings) and the token is met once more; a token has at most one meeting per step. QED
So **late question:** any choice x or p per carrier is answered exactly; **early transcript:** at most n. Retrying costs carriers, not luck: no pair acts on another pair, so K2's and my retry plans don't exist here.
**Why the known obstacles don't apply.** S1 Theorem 4 (do, copy, undo) needs some power of the contact to be its inverse: here the count rises at every step, no word of contacts undoes a split. S1's Lemma and Theorem W (waste can't become inert) need finitely many token states. S2's Theorem F: pairs mod a prime only, no counters.
 K2's G4 stays true and is harmless: everything except one copy does fix U (sum 3 of 2 per carrier); but the lost digit is in one place only.
**Finite T and the no-go together:** for finite T the gentle reading IS a word of contacts, but of length at least T = 2^k. So "impossible in a finite world" and "safe for a time exponential in the counter's bits" are both right.
## The machine and checks (`rc.py`; SHEET-5 hashed first, all expectations stood)
Same machine as RI, tokens with t=0 instead of fast empties: the digit read is the next question and pushes the chain by 2 or not. Its induction is RI's, no speed condition needed.
| check | result |
|---|---|
| 100 crowds of 14, 15 steps and back (cold, no bond flips) | 0 faults in one-to-one, energy, momentum |
| machine, 4 runs, ALL 256 contents | 0 wrong; 16 visible histories of 16 contents each |
| K1's winning plan (catcher ahead, turner, second light), ALL 4 contents | 2 histories (it gave 4 in RI); with 30 more catchers in the way: 2 |
| 700 random crowds, one carrier; in 240 the spent token was met again | never more than 2 histories |
| CONTROL T=1 (token always active), K1's plan | BREAKS: 4 histories |
| count mod T=2,3,5,8, waste sent through 1..10 catchers, the last one read out | BREAKS exactly at T catchers, at no other number |
## Price, and what is by hand
- *Per question:* one token with t=0, used once. Endless ordered supply for endless work; the law makes no fresh tokens. Storage: a count of m meetings needs log2(m) bits per token. In a random start with finite T only about 1 in T tokens is active at any moment.
- *Rider:* one insider flying along with the waste can count it up alone: T steps, no army needed. So the finite version protects by time, not by numbers. Matter ahead or behind makes no difference to that.
- *Still needed:* carriers prepared once and independently (two equal preparations give both digits); full pairs invisible to all rules (by hand, as in RI). If that were dropped nothing would protect. "Prepared once" is a condition on the source, not on insiders.
- *By hand:* the counter; that it is never set back; exchange at t=0 only; everything listed for RI except top speed and "nobody ahead". The digit isn't destroyed: it exists for ever, but no rule asks for it any more.
## The other ways out: a short argument why they look bad (sketch, not a theorem)
- *Many copies, majority:* a decision is robust when small changes of what it looks at don't matter; where that is so, the reaction (difference or slope of the decision) is zero, so it is a gentle reading of just that function. S2's Theorem G' says the same: what decides without reaction is not protected.
- *Composite q:* the digits that steer (coarse) are the ones gently readable; for q=4 a transcript can hold 3 of 4 bits per carrier: below 2n digits, but the protected part steers nothing. *Real numbers, smooth contacts:* exact copying is excluded although the digit steers (REPORT 4c), but approximate copying is not (S1 Theorem D).
- So the way out used here does not weaken the reaction. It makes the undoing impossible, by a count that never comes back.
## Open
Whether anything in the motion of matter could play the counter (a quantity that only grows for each particle and switches its contacts off). In a one-to-one finite world nothing can do so for ever. No quantum input; local and classical.
