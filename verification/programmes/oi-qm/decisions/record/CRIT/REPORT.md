# CRIT, N11 task 3: do decisions and the limit exclude each other in class C?
## Results first
1. **Yes, in class C they do, for every n >= 2 and every prime q (PROVED given published theorems).** One non-affine contact, added to the pairing contacts, gives every even rearrangement of the q^(2n) states. With those, both digits of any record are read with certainty.
2. **For q=2 there is an elementary proof for all n, with a sharper result (PROVED on paper): ONE use of the contact (or of its inverse) opens a record with chance at least 2^-(n+1).**
3. **"Affine, but not pairing-keeping" also ends the limit, elementary, every q (PROVED):** it yields copying without a kick, both digits with certainty.
4. **Kick contacts p += F(x), F not affine: elementary attack for every q (PROVED).** The basic case S = x1 x2^2 needs one use, chance 1/q.
5. The theorem hangs on four demands: contacts freely usable on every cell, both questions, a contact between cells, helpers. Without the first three there are laws with both decisions and a limit (section 5).
Nobody else has checked these proofs. For odd q, general contact, I have no useful bound on the number of uses.

## 1. The full statement and its proof
V = all states of n cells, N = q^(2n), w = the pairing. A pairing contact "between two cells" means here: neither local nor a mere exchange. G = group of available contacts.
1. *G contains all pairing-keeping affine maps, ASp(2n,q).* For two cells: N10/CRIT, section 2. With them any non-zero vector can be moved into cell 1; so all shears y -> y + c w(v,y) v are in G, and these generate Sp(2n,q). Shifts are given.
2. *G is 2-transitive*, since Sp(2n,q) moves any non-zero vector to any other.
3. QUOTED from memory, Burnside: a 2-transitive group has as its smallest normal part either a regular group of shifts (then G is affine for SOME addition), or a simple group S acting transitively.
4. *Affine case: the addition is ours (PROVED).* T = our shifts, T' = G's. T is a q-group acting on the q-group T', so it fixes some t' other than 1. T is its own centraliser, so t' lies in T. T and T' meet in something invariant under Sp, which moves every shift to every other: T = T'. Then G is affine in our digits, against the assumption.
5. *Simple case.* QUOTED from memory, Guralnick 1983 (uses the classification of finite simple groups): a simple group with a subgroup of prime-power index N is A_N; or PSL(m,r) with N = (r^m-1)/(r-1); or N = 11, 23, 27. Here N = (q^n)^2, n >= 2.
   - m=2: r = (q^n-1)(q^n+1) would be a prime power; that happens only for q^n = 2 or 3 (PROVED).
   - m>=3: QUOTED from memory, Ljunggren: the only squares are 121 and 400. 121 means n=1, 400 is no prime power.
   - 11, 23, 27 are no squares. So G contains A_N. QED
6. *The attack.* x2 += x1 without a kick is an even rearrangement (odd order for odd q; N/4 exchanges for q=2, an even number). Helper with x known: copy x1, show the helper; then copy p1 onto x2 and show again. The record itself was never touched by a show: both digits, with certainty.
**Avoidable quotations:** all of them for q=2 (section 2) and for kick contacts (section 4). For odd q in general I can't avoid step 5.

## 2. Elementary proof for q=2, all n
Helpers half-known: the start is uniform on a coset S of R^perp, where R is an isotropic subspace of n-1 dimensions; the record's content is the coset of R inside S. Pairing contacts reach every such R and S. After g, show n commuting combinations: the state then lies in a coset W+c, W Lagrangian (n dimensions, all pairs zero). So the start lies in S and in X = g^-1(W+c), which has 2^n points.
**The record is open if S meets X inside a single coset of R.** Suppose that never happens. For 0 in X this means (P): for every R some d in X lies in R^perp but not in R.
**Lemma. (P) implies |X| >= 2^n, and with equality X is a Lagrangian subspace.**
*Proof.* Induction; n=1 is clear. (P) passes to the part of X in r^perp, taken modulo r, for every r other than 0. So |X in r^perp| >= 2^(n-1). Let f(r) = sum over x in X of (-1)^w(x,r) = 2|X in r^perp| - |X| >= 2^n - |X|. Summed over all r, f gives 4^n.
 If |X| < 2^n: the sum is at least |X| + (4^n-1)(2^n-|X|), which is more than 4^n except for the empty case |X|=1, n=1. Contradiction.
 If |X| = 2^n: 0 <= f <= 2^n, sum f = 4^n, sum f^2 = 4^n 2^n. So f is only 0 or 2^n; X is a subspace. For r in X the induction bound modulo r gives |X in r^perp| >= 2^n: all pairs in X are zero. QED
**So g carries Lagrangian planes (shifted ones too) to such planes.** Let g(0)=0. Isotropic planes {0,a,b,a+b} are intersections of Lagrangian ones, so g(a+b) = g(a)+g(b) whenever w(a,b)=0. For w(a,b)=1 write a+b = (a+c)+(b+c) with w(a,c)=1, w(b,c)=0: the defect is the same vector D for all such pairs. So g = L + D Q, L linear, Q a quadratic form belonging to w.
 If D isn't 0: the same holds for g(x+c)+g(c) = Lx + D(Q(x)+w(x,c)). As c is free, all images of L pair to zero with D, so g's image lies in D^perp; but g is onto. Hence D=0, g is linear and keeps the pairing. QED
Checks: n=2, ALL 1,820 four-point sets: exactly the 60 Lagrangian planes resist. 4,000 laws: opened in one use exactly when not affine-pairing (3,996 to 4). n=3: 6,000 sets, many of them planes with 1 to 3 points changed: 0 exceptions; the 27 Lagrangian ones resist.
For q=3 and 5 (n=2) one use opened every random law tried (100 and 2, each a single exchange of two states). The lemma isn't claimed there: "at least 2 values" is too weak a condition for large q (GUESS: false for large q).

## 3. Affine, not pairing-keeping
Linear part h doesn't keep w up to a factor. Then for some v the shear y -> y + w(v,y)v, conjugated with h, has centre e = hv and a functional w(s,.) with s not a multiple of e, w(s,e)=0. Sp moves any such independent pair (s,e) to any other. So "x2 += c x1, nothing else" is in G, likewise "x2 += c p1". Attack as in 1.6: two uses of h and two of h^-1. This includes a local map of determinant other than 1 on one cell alone (e.g. x -> -x, p kept, q=3).

## 4. Kick contacts p += F(x)
1. Compare F with its shifted copies until F has degree exactly 2 (differences of differences vanish one step later). If on the way a linear part Mx isn't symmetric: section 3. Otherwise F is the gradient-like map of a symmetric trilinear form T other than 0.
2. *q odd:* some T(c,c,b) isn't 0 with c,b independent. Changing signs and replacing x1 by x1+x2, combined, leaves the pure contact S = x1 x2^2: p1 += x2^2, p2 += 2 x1 x2.
   **Attack:** helper 1 with p1 known; record in cell 2. After one use show p1: it gives x2^2. If that is 0, then x2=0 and the kick 2x1x2 was 0: p2 is unharmed, show it. Chance 1/q: ALL CASES q=3,5,7; control S=x1x2: 0.
3. *q=2:* T(a,a,b)=0, so n>=3 and the pure contact is S = x1x2x3. Helpers 2,3 with p known; one use, show both p. If one is 1, then x1=1, x2 and x3 are known, so the kick on p1 is known. Chance 3/8 (ALL CASES); control 0.
4. Uses: at most about 16 * 2^(degree of F). **More copies don't help:** in S = x1 x2 ... xk set all but three x to known 1; what is left is x1x2x3, one use, whatever k is.
Check with Jordan's theorem (word with a prime cycle), n=2 q=2,3,5 and n=3 q=2: exchange of two states, random laws, S=x1x2^2, local p+=x^2, S=x1x2x3: always A_N or S_N; control ASp: none in 1,500 to 3,000 words.

**Cost of an attack.** q=2: one use, n shows, chance at least 2^-(n+1). In general bounded for fixed n and q (finite group), no useful number. **Does the contact have to touch record and helpers?** Yes, but pairing contacts can exchange cells, so any record can be brought in. Every cell can be made a helper by one show. The attacker must steer ALL cells the contact touches. If the contact touches one cell only, a second cell is needed.

## 5. Which demand carries the proof?
| demand dropped | exclusion then |
|---|---|
| contact usable freely on every cell | **false:** N6/O1/JOINT.md: separate fact cells with any rule, pairs only linear, chosen by facts: decisions and limit |
| both questions (all local maps) | **false:** any rearrangement of the x-digits, p idle and never asked |
| a pairing contact between cells | **false:** only local rearrangements, e.g. p += x^2 (q>=3): the first show uses up the record |
| prime q | prime powers: the proof covers "affine over the prime field" (n>=2). Composite q such as 4 or 6 as rings: unknown |
| helpers half-known | without any helper: unknown. One wholly known helper: the limit fails even without decisions |
| group, reversible | the inverse is a power, so nothing extra is needed on finite worlds; irreversible contacts: unknown |
| definite digits | outside C; the proof uses rearrangements of states throughout |
| finitely many cells | infinitely many are fine if each contact touches finitely many |

## 6. Doubter's list
- "Limit" is strong: NO history opens a record. Results 2 and 4 use a positive chance only. A limit allowing rare openings falls through result 1 (certainty), but for odd q without a usable number of steps.
- "Affine" depends on the digits: relabelled states make an affine law look non-affine. C fixes the digits through the pairing contacts.
- A world with separate fact cells isn't in C. The result says "not one kind of cell with every contact allowed everywhere", not "no decisions beside a limit".
- C lets observers use every contact. A fixed lattice law that runs by itself gives them less; for it nothing follows here.
- The theorem says nothing on whether the attack is practical, nothing on quantum mechanics, and nothing on OI's own law unless it is shown to be in C.
Programs: one.py, kick.py; 1.1 of 150 s; E1 to E5 as expected.
