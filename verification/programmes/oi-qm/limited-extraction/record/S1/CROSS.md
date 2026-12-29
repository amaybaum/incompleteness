# CROSS (S1, second task): how lost is lost?
## Answers first
1. **O1 holds.** I found no error in Lemma 1, Theorems 2, 3, 4a-4c, or the induction. Two readings need narrowing: "late usefulness" there means storing, never acting; and "kept in two
   places" is narrower than "safe against loss" (three holders, any two of whom know everything, are allowed).
2. **Waste can always be read by someone (PROVED, W).** In a one-to-one law with finitely many states per cell, a digit driven out of matter without trace is in the waste in a form that some
   matter, meeting that waste, can tell apart. So no such collision rule makes loss absolute. Loss is always relative: to where observers are, when they start, and what turns the waste back.
3. **When it is lost for observers in a region:** when it has crossed their edge and nothing outside sends it back. "Nobody downwind" can be replaced by "nobody already ahead of the waste". Pursuers
   at equal or lower speed never catch it. An observer who prepares beforehand can always catch it, with a few cells close around the contact.
4. **Price:** g digits lost need at least g/b carriers out and as many in (b digits per carrier), so at least g/(b x edge) steps; renewal needs as many clean digits as the region held.
5. **Public and protected together: yes.** In O1's world every public copy of one half makes the other half harder to restore: with m separate copies, m places must be regained. In the wind law
   copying the answer adds no protection; everything hangs on the one departed token. Which half becomes public is fixed by the first contact, i.e. by the dial or programme, not by the law.

## A. Check of O1
| item | verdict |
|---|---|
| Lemma 1 | CORRECT. Second-order terms carry (2w)(2w')=0 mod 4 with integer coefficients. The kick rule is p -> (DX^T)^(-1)p for x -> X(x) when f does not contain the target cell (as stated) |
| Theorem 2 | CORRECT, also the equality case; I re-derived dim R_A = rank(A* mod K) - rank(A* mod K+W). Needs: regions fixed by coarse data (automatic, fine never moves anything) |
| Theorem 3 | CORRECT: I_A = H(a)+H(w)-H(a,w) <= rk a + 2n - (rk(a,w) - d). With a friend's knowledge read d as the average shortfall given that knowledge |
| 4a | CORRECT; own code, ALL 16 states: copy, helper back, no trace. Mod 4: y is the coarse bit in all 256; p's fine bit is sometimes kicked by these three contacts, not by the x^4 version |
| 4b | CORRECT for the balance I_A+I_B. The helper's p is changed by 2x^2 p_y, so region B must be "all but y and the helper"; the count 2+1 stays |
| 4c | CORRECT (exact copies only; my first report's Theorem D gives the approximate break without any stretching, if stepped contacts are offered) |
| machine, induction | CORRECT. No contact writes on x of g,R,E,Z; x_M changes only in 1 and 3. Rebuilt from the text: 20000 runs in a row, 0 errors; control without renewal 7441 errors (CALCULATED) |

**Attempts to break the limit.** Coordinated observers, returning waste, any contact order: fail; the proof uses only the final split into regions. Correlated supplies: win exactly as Theorem 3 allows.
**What the limit does not say.** (i) One region may hold all 2n bits. (ii) Loss-proof is not the same as two-place: P2 below. (iii) Since fine never influences coarse, no decision, movement or
macroscopic event ever depends on a protected bit: S-SETTING's "answer" is met, "acting on the answer" is not. In the wind law it is: the answer digit steers anything.
**O1's open question** (protected quantity steers, transcript bound survives): the wind and mixed laws do this, but only while waste is not caught. Without such a condition it is impossible for laws where
the answer can be copied without reaction, the contact can be repeated on a held finite region and the dial reset: that is Theorem B of my first report. O1 escapes since each copying of a fine bit reacts.

## B. Physics instead of "nobody downwind"
**Theorem W (waste is always readable).** M (matter) and W (tokens) finite, f: M x W -> M x W one-to-one, a visible part vis(m), and any further rules among matter. Call m ~ m' (or w ~ w') if exchanging
one for the other changes nothing visible in any finite network of later meetings with arbitrary other cells. If m, m' are NOT equivalent and both meet the same token h, then the outgoing matters or the outgoing tokens are not equivalent.
*Proof.* If m~m' and w~w', the outputs of f are equivalent part by part: put the meeting with w in front of any network testing the outgoing matter (or token), then replace m by m', then w by w'. So f acts
on classes, (M/~)x(W/~) -> (M/~)x(W/~). It is onto because f is, so one-to-one because these sets are finite. ([m],[h]) and ([m'],[h]) differ, hence so do their images. QED
Networks where the tested token passes a line of fresh matter and never meets the same matter twice suffice. *Consequence:* let two records differ in a digit that some later dial would show. If the contact leaves
matter that no test can tell apart, the two departing tokens can be told apart by some network. Told apart, not always fully read in one pass. Assumes that every meeting used can be arranged.
Fails for infinitely many states (a token carrying an ever-growing age can be inert) and for laws that are not one-to-one.
**ALL CASES (cross.py, hashed SHEET-2.md):** |M|=3, |W|=2: 720 one-to-one rules, 0 violations. Control: 44352 of the other 45936 rules violate. Wind contact d=2, k=2,3: 0 violations, all tokens told
apart. Control, spent tokens made inert (not one-to-one): violations, spent tokens not told apart.

**Theorem L (loss for a region).** Observers and record in a region A; per step at most e carriers of b digits cross its edge outward, and as many inward; one-to-one; U fixed by A's start.
(1) At time T: H(U|A_T) <= H(O|A_T) <= b e T, O the carriers that left. So losing g digits takes at least g/b carriers out, equally many in, and g/(be) steps.
(2) If from T on whatever enters A is independent of (U,A_T), then I(U;A_t) <= I(U;A_T) for all t>=T: what is missing at T is lost to A for ever, whatever is done inside.
(3) If A must end in one fixed standard state and what enters is independent of A's start: clean digits entering >= H(A's start).
(4) If K runs with independent records each lose g digits to A for ever, outside must have at least K g/b cells: a finite world allows finitely many such runs.
*Proof.* (1) (A_0, I) -> (A_T, O) is one-to-one, so U is fixed by (A_T,O). (2) A_t is a function of A_T and later inflow, which is independent of (U,A_T). (3) H(O)=H(A_0)+H(I), and H(O)<=b|O|=b|I|.
(4) H(all U|A) <= H(outside|A) <= b x cells outside. QED
In d dimensions e is of order L^(d-1) and the content L^d: emptying a region takes at least of order L steps, a small record next to the edge one.

**Free flight at speed v.** Delay D, pursuer speed u: caught after vD/(u-v) if u>v, never if u<=v. A wall or mirror at distance R brings it back after 2R/v at the earliest; to protect for time T the
surroundings must be empty of mirrors and observers out to vT/2 along the waste's path.
**Scattered catchers** (density r, cross-section s, independently placed, straight flight): chance to escape a region of radius L is exp(-r s L), in every dimension d. In an endless world with uniform density
the waste is caught by somebody with certainty, at about 1/(rs). If the waste goes as j pieces in independent directions, full restoration has chance [1-exp(-rsL)]^j: exponentially small in j, unless rsL >= ln j.
*Coordinated catchers:* a closed shell of radius R costs about R^(d-1)/s cells and catches everything (d=1: 2 cells); cheapest at R~1, i.e. a box around the contact. With a known direction, as in
the wind law, one row suffices. An observer deciding a time D after the contact needs matter ALREADY at distance > vD. So protection is against the unprepared and the late, not against the prepared.
**Waste that wanders** (ideal random walk, content kept, outside endless; known results from memory): d=1,2 it returns to the region with chance 1, but the mean waiting time is infinite (still away after time t: about
t^(-1/2) for d=1, 1/log t for d=2). d=3: from distance R it ever returns with chance L/R only. So three dimensions allow true loss, one and two only ever-longer loss. For j independent pieces: (L/R)^j.
**O1's setting.** With one known fine half in every non-carrier cell: I_A = 2n - I_outside. So A lacks exactly what the outside KNOWS. One escaped cell that still holds combination v costs A every v' with <v,v'> != 0.

## C. Public in one part, protected in the rest
**Theorem P (O1's world; pairing <,>).** (1) If v is readable in each of m separate regions, every region from which some v' with <v,v'> != 0 is readable touches all m of them. (2) If v is readable in m separate regions
and v' in m' separate regions, the world has at least m m' cells. This is reached. (3) Call v public if two different single cells each hold it. All public combinations pair to zero; together they are at most n of 2n.
(4) m separate copies of v need at least m-1 known fine half-cells.
*Proof.* (1) By Theorem 2's proof, readable in disjoint regions implies pairing 0. (2) Each region for v' meets each region for v, all these meeting places are different. Reached: cells (i,j) in an m x m' grid, v = sum of x along
any row, v' = sum of p along any column; differences of rows and of columns are the known ones; all pair to 0 with each other and with v,v', and <v,v'>=1, so a pairing-preserving linear map produces this from one
carrier. (3) v on cells a,b and v' on c,e: pick two different cells; then (1). A space pairing to zero in 2n dimensions has dimension <= n. (4) Copies read a_i=v+k_i in separate regions; the a_i are linearly independent, so the k_i=a_i-v span >= m-1. QED
*Meaning.* If each of m public copies stays regainable with independent chance c, the conjugate part is regainable with chance at most c^m. Publicity itself makes the rest irretrievable, exponentially in m, at m-1 known half-cells.
**Any one-to-one law:** m separate copies of g uniform digits need (m-1)g clean digits. *Proof.* H(whole) <= sum_i H(A_i|v) + H(v) + rest <= log|all| - (m-1)g, and H never changes. QED
**Wind law.** The answer is copied freely in C (that price), it can steer, and the n(k-1) other digits stay protected as before (Theorem A counts all of C). But one caught token restores its k-1 digits however many copies exist.
**Safe against loss, yet not public (P2, ALL 243 settings, mod 3).** x -> (r, x+r, 2x+r), p -> (s, 2p+s, p+s), r and s unknown: any two of three holders know x and p, any one nothing. The map is linear and pairing-preserving
(x-part and p-part inverse transposes). Control, x plainly copied: each holder knows x, no two know p. So robustness to loss and being widely known are different things, and only the second is limited to n.
**What fixes the public part?** Wind law: the dial at the FIRST contact; later contacts with that dial agree, others find nothing of U. O1: which half the copying contacts write, steered by coarse bits. In both, dial or programme and
order in time decide. Neither law prefers one half. A preferred half would need a rule or surroundings that always use the same kind of contact (not derived here).

## Open / put in by hand
- Open: full reading (not only telling apart) of waste in every such law; loss with returning, reacting surroundings; laws where the answer steers AND each copy adds to the irretrievability.
- By hand: contact menus and layouts as in the first reports; random independent placing of catchers; ideal walks; free arrangement of matter in Theorem W; carriers crossing an edge one for one in Theorem L.
- Used 1.4 s this time. No quantum theory used as input; P2 and the grid resemble known quantum codes (from memory), but the proofs above are linear algebra only.
