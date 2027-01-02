# S1 report: a law that protects a record, and what does the protecting
## Answers
1. **Yes, with a condition on the start.** The "wind law" below is one uniform, one-to-one, finite-range law with finitely many
   states per cell. Memory is clean and freely copyable, and insiders can compute anything reversibly. A record of nk digits
   (base d) answers every dial string s perfectly, but all insiders together get at most n digits before s is known. The
   bound holds for every apparatus and every adaptive plan, with all insiders pooling results (PROVED, Theorem A).
2. **What protects:** the contact sends the digits it did not report into a carrier that never comes back to any insider. Fresh
   randomness is not needed; a fully known (clean) wind works. Two things are needed: the menu of contacts (no gentler contact with X exists) and
   nobody downwind. The first is law. The second is a condition on the START.
3. **Protected amount:** n(k-1) digits, equal to the digits carried off. In any one-to-one world protected digits never exceed the
   digits held outside the transcript (PROVED, Theorem C).
   For "answer the whole dial string" or "answer the sum of the chosen digits", early success falls exponentially in n.
4. **Without an unreachable place it breaks.** In a closed finite region with free copying every law returns the
   record unharmed after the answer is copied (PROVED, Theorem B). Protection there lasts only for the return time.
5. **Action and reaction alone do not protect** once the law allows nonlinear contacts (PROVED, Theorem D). They do in a
   strictly linear world (Theorem E), but there no cell can choose the question, so no late question exists.
6. **One cause covers most breaks** (closed, ring, downwind): the unreported digits are still where an insider can meet them.
   D and the gentler contact break differently: such a contact does the record no harm in the first place.
7. A variant with linear gates between record fields protects single-digit questions exponentially well, but needs wind unknown to all.
## The wind law
Places (x,y), integers. A fixed flag says "matter here" or "empty"; matter never changes row. Fields of a place:
- C: finite memory (clean values allowed, free copying) with a dial s in {1..k}, answer digit c, flags R, W; matter only;
- X in Z_d^k: record field, matter only;  h in Z_d^(k-1): wind, at every place.

One step = four bijections in turn, the same everywhere:
1. contact. If R: c -> c+X_s, and X_{-s} (all digits but the s-th) is exchanged with h. If W (and not R): X_s -> X_s+c.
2. any fixed one-to-one finite-range law on C (choose a universal one).
3. neighbouring X fields are exchanged if a C-bit says so (transport).
4. h moves one place up (y -> y+1).
**Start.** All matter in row y=0. n fields X^1..X^n hold U in Z_d^(nk). Everything else may be anything, known or not, and
correlated with U in any way. (In the plain case U is uniform and independent of the rest.) No contact with X or h beyond
those listed. One-to-one: step 1 is undone knowing s, R, W, which it leaves alone; 2-4 are plainly bijections.
**Late usefulness (PROVED).** Set the dials to s_1..s_n and raise R: the answers are U_{i,s_i}+known, exact, for every one of the
k^n strings. Asking the same s again gives the same digit, so the contact is repeatable.
**Theorem A (every apparatus).** Fix the start of C, of the other X fields and of the whole wind. Then the complete history of
C in row 0 is the output of a decision tree that asks, for each i, at most one digit U_{i,s}, with s chosen adaptively.
*Proof.* Wind only moves up and matter is only in row 0. So the wind reaching row 0 is starting wind, and rows y>=1 never
influence row 0. Induct over steps with this claim: C, the wind now at row 0 and every X field that has had an R contact are fixed
by the fixed data and the answers so far; a record field not yet contacted equals U_i plus a fixed shift, by writes. Step W keeps
the claim. The first R contact on field i with dial s adds U_{i,s}+shift to c: this is the one query for i. The field then holds that digit and the
incoming h, both fixed by data and answers, and U_{i,-s} leaves upward. A later contact with field i reveals only fixed data. Steps 2-4 preserve the claim. QED.
*Consequences (N = any transcript, all insiders pooled, V = visible start and wind, any correlation with U):*
- (a) best chance to name U from (N,V) <= d^n x best chance from V alone: for given V there are at most d^n answer strings.
- (b) U uniform and independent of V: I(U;N) <= n digits out of nk, and n is reached.
- (c) s uniform and later, N alone must name (U_{i,s_i})_i: best chance exactly [1/k+(1-1/k)/d]^n. Digits not asked stay
  uniform and independent, and s is independent of which were asked, so each i succeeds with 1 or 1/d independently.
- (d) N alone must name the sum of U_{i,s_i}: best chance exactly 1/d+(1-1/d)k^(-n). One missed digit makes the sum uniform.
- (e) Disturbance: after an early query with dial s, a later s' != s on that field gives nothing about U_{i,s'}.
- (f) r equal copies: at most min(r,k) digits per U_i. Protection is gone at r>=k.
## What must be paid: general limits
**Theorem C (one-to-one, finite numbers of states).** Let (record, apparatus, supplies) go one-to-one to (N,E), with U fixed by the
record. Then H(U|N) <= H(E|N) <= log|E|. *Proof:* (N,E) fixes the start, hence U; so H(U|N) <= H(E|N). QED. So protected digits
<= digits held by everything outside the transcript. The wind law meets this: contacting all fields leaves n(k-1) such digits, all in the wind.
**Theorem B (closed regions).** Assume: (i) apparatus+record is a region with finitely many states that can be left alone; (ii) the law on
it is one-to-one; (iii) the answer register can be copied outward without changing the region; (iv) the dial can be reset without touching the record. Then insiders
get the answers to ALL s, and the record ends unharmed, even if the apparatus started in a state unknown to everyone.
*Proof.* Alone, the region evolves by a permutation p of a finite set. Copy the answer when it appears; by (iii) this changes nothing inside. After ord(p) steps the
region is back in its start, unknown parts included. Reset the dial and repeat. QED.
The time can be huge (ord(p)), but for a contact among a few cells that can be repeated it is short: with a token that stays put, k=2, d=2, the second contact restores X.
Escapes: no isolation (wind), copying always disturbs, or infinitely many states.
**Lemma (no inert waste).** Collision rule f: M x W -> M x W one-to-one, M and W finite. If a set D of token states is never left, whatever matter
it meets, then no token outside D ever enters D: f maps M x D into itself, hence onto itself. So such a law cannot mark waste "never
touchable again". It must be kept away by geometry or start (or by infinitely many states).
## My attacks on the wind law
| attack | result |
|---|---|
| repeated contact, adaptivity, late message, pooled or later-built insiders | covered by A |
| apparatus or wind correlated with U, helpful side information, insiders who know the wind | (a): never more than n extra digits |
| undoing the contact | needs the departed token; never returns in row 0 |
| many equal copies | BREAKS at r>=k |
| insider placed downwind at the start (row 1) | BREAKS: absorbs the digits and reads them |
| wind on a ring of length Y | BREAKS after the return time Y; repeat for more digits |
| preparer kept a copy of U in C | BREAKS (as in any law). It can discard it: move it to a spare X, cancel c, blow it off |
| add one gentler contact (c += X_s, no exchange) | BREAKS at once: only the menu excludes it |

**ALL CASES (wind.py, wind.out; d=2; all adaptive plans up to L contacts, one spare field, R contacts and transport only).** Best chance to name U:
(n,k)=(1,2): 1/2, (1,3): 1/4 for L=1..5; (2,2): 1/4 for L=2..4; unknown random wind (1,2): 1/2, L=1..3. This equals d^n/d^(nk).
Controls that had to break did: closed token chance 1 at L=3 (k=2) and L=5 (k=3); ring of 3 chance 1 from L=5; second row chance 1 at L=3; two copies, k=2,
chance 1 at L=2. Contact is a bijection for d=2,3, k=2,3; a version that overwrites X_{-s} fails that test. Expectations were hashed first (SHEET-1.md).
## Other kinds of law tried
**Theorem D (smooth action-reaction world breaks).** Record (x,p), pointer (a,b) with a known to within e and b completely unknown. Contact
with generator b*F(x,p) for unit time: a -> a+F, b unchanged, (x,p) moves along b*grad F. Take F constant inside each square of a fine grid, with distinct values more than 2e
apart, changing smoothly only in thin strips. Outside the strips grad F=0, so (x,p) does not move at all and a shows which square it is in. So x AND p are read as finely as
wished, with no disturbance except on a set of starts as small as wished. Unknown b does not help. QED. The law must offer F (or build it from simpler contacts; not shown here).
**Theorem E (linear world, d prime).** Every cell carries (x,p) mod d; the law is linear and preserves the pairing w. Insiders know at the start a set K
of apparatus functionals with w=0 among themselves (maximal), the rest uniform; U=(x,p) of n cells, uniform. A transcript is a set T of functionals with w=0 among themselves (positions x of held cells, traced back to the start).
Then I(U;T|K) <= n digits of 2n. *Proof.* The information is the dimension of J=(T+K) meet R*, R* the functionals of the record. For r_i=t_i+k_i in J: r_i has w=0 with K, so
0=w(t_1,t_2)=w(r_1-k_1,r_2-k_2)=w(r_1,r_2)+w(k_1,k_2)=w(r_1,r_2). So J pairs to zero within 2n dimensions: dim J<=n. QED.
*But:* any later cell value is (fixed linear map of U)+(function of the rest). The part of U asked for does not depend on any cell's value, so **no insider can
choose s**; nor can insiders compute anything beyond linear maps. Protection without wind, without late questions or real observers.

**Mixed law (k=2, d prime): wind law plus pairing-preserving linear gates between X fields, switched on by C.** With a clean wind it BREAKS (PROVED): one contact leaves a field at known (0,0);
the gate x1 -> x1+x2, p2 -> p2-p1 then copies x2 without harm. With wind uniform and unknown to all insiders it PROTECTS (PROVED): I(U;N) <= n of 2n digits, U uniform, and no spare X field known in both x and p at the start (as in E).
*Proof.* The departed p never returns and h is uniform and unknown, so in row 0 "p replaced by h" has the same statistics as "p -> p+h": a contact with an E-pointer (a=0, b=h).
Fix one complete answer history. Along it all gates and dials are fixed, so having this history is the same event as getting these answers in one fixed linear arrangement. By E the functionals of U it
fixes form a J pairing to zero, dim J<=n, and U is uniform given their values. So H(U|N=v)>=n for every v. QED.
Late question = any nonzero functional v of the 2n digits, answered exactly by suitable gates and one contact; a transcript alone gives it only if v is in J, chance <= 1/(d^n+1) for random v, else pure
guessing. So single-digit questions are protected exponentially in n, at the price of unknown wind. In the plain law fields are only moved, never combined, so clean wind suffices.
## Observers' needs
C holds lasting, copyable records, and conditional action is unrestricted (step 2 universal). Insiders write records with W, given an X in a known state. A clean wind renews them: one R contact leaves X
fully known. With an unknown random wind a used field has only one known digit, so insiders cannot renew a k-digit record; only the starting ones have it.
## Bill (put in by hand)
- Menu of contacts with X and h; the exchange itself; the split into copyable C and protected X.
- Start: all matter in one row, none downwind, no copy of U in C. Wind moves one way and is unbounded: for T steps T tokens per column are
  prepared, (k-1)T digits; each contact uses one, clean if records are to be renewed. Mixed law: wind unknown to all, independent of all.
- Waste: k-1 digits per contact, gone upward for good. On a ring it returns after Y steps.
- Independence of s from everything earlier. Flat lattice, one step for all, finitely many states per cell, one-to-one. Not assumed:
  finite total number of states (wind is infinite), linearity, equilibrium, randomness of the wind, independence of apparatus and U.
## Open
- Can the start condition "nobody downwind" be weakened, e.g. scattered matter so that catching is only improbable or slow?
- Can every law's waste be caught by some matter placed in its way? The Lemma shows only that waste cannot be permanently inert; recovery is shown only for the wind law.
- Closed worlds: a protecting law with provably long return time against every apparatus. A world where all copying disturbs, yet a state can choose s.
- Why the menu lacks a gentler contact. This work assumes it. (Comparison only: perfect answers for all s with n digits
  extractable is stronger protection than quantum theory allows, so nothing here singles out the quantum trade-off.)
