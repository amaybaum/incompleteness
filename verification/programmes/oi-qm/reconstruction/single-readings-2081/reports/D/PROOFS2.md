# D, second task: proofs
Notation and (H) of A/PROOFS.md: 1, 3, 5, for every sharp question a contact with b, c, e, f. After correction U = 1: a*y -> a*y, a'*y -> a'*Vy. N = directions n with e_a(n) = 0. "Blank axis" = direction w with Vw = w.

## 1. With a blank recorder there are at most three numbers. No principle 4, no LT, no hidden-number argument. UNEXPECTED
**Statement.** (H), and for every sharp question a law with b, c, d, e (a returned helper is allowed, its form is needed on products only). Then m is 2 or 3.
**Lemma.** A law with b, c, e has at most ONE blank axis (m >= 2).
*Proof.* Let r be a recording start, w a blank one. THEOREM.md, steps 2 and 3: g(x*w) = B(x)*w, g(x*w') = B'(x)*w', and B + B' = 2D_a because r and r' have the same mean as w and w'. On N, D_a = 0, so B' = -B. As c is the mean of w and w': g(n*c) = B(n) * (w - c), n in N. For a second blank axis w2 also g(n*c) = B2(n) * (w2 - c). Both are visible product numbers with different second factors, so both are 0. But B is one-to-one and N isn't 0. QED
*Theorem.* d for every question makes K a ball and all plane turns available (A, theorem 1, step 2). By A's step 1 take a contact with V = J, JJ = 1, a recording axis f and a blank axis e. Turning the recorder before and after it (the turns' helpers end unlinked) gives a contact with J' = tJt^-1. With t the quarter turn of the plane (e,f), J J' is -1 on this plane and +1 on the m-2 directions perpendicular to it. "Contact with J, then contact with J'" is a law with b, e; f is a perfect recording start: c. So it has m-2 blank axes. By the lemma m-2 <= 1. QED
Check in quantum bits: X*1 -> X*X, one blank axis (c2.py). In real bits the law J J' has no blank axis: allowed.
**Corollary.** (H) + NUR => m = 3 (A, theorem 1: m odd).

## 2. NUR can be replaced by two facts that single experiments show. UNEXPECTED
**(F1)** One contact with b, c, e, f, applied to a fresh sharp x and its perfect start r, leaves a pair whose single-cell statistics no mixture of products gives (Bell value > 2, say).
**(F2)** There are three sharp questions, each leaving the other two at 50:50 (e_i(x_j) = 1/2 for i, j different).
**Statement.** (H) + NC + F1 + F2 => LT for all groups, m = 3, quantum bits.
**Proof.** *d.* Suppose no question has a law with d and a returned helper. By Theorem C the contact g of F1 has an odd k with V^k = -1; u = g1^k is universal. (g1 = g corrected by U.) g'' = u g1 has V'' = -V, and V'' r = r. So g''(x*r) = B(x)*r, B a symmetry that keeps e_a. Hence g1(x*r) = u^-1(B(x)*r). By PROOFS.md 4 (i), (ii) (T2 of B2 with "reversing twice does nothing", a case of NC) a universal contact sends N*V to invisible numbers. So the visible part of g1(x*r) is that of e_a(x) a*r' + (1-e_a(x)) a'*r (or with r and r' exchanged): a mixture of products. U is a symmetry of the recorder and changes nothing in this. Contradiction to F1.
So one question has d, by T1 all have it, with a returned helper. Then K is a ball, all turns are procedures. In a ball 50:50 means perpendicular, so F2 gives m >= 3, and section 1 gives m = 3, odd. A's theorem 2, (i) to (iv), uses half turns of a linked cell with FRESH partners (allowed with a returned helper, K1), and (4), a case of NC: LT. QED
**Correction to my first PROOFS.md, section 4:** there the strong link was asked of a contact that records from every start. No quantum contact does that, so the hypothesis was false in quantum bits. F1 as above is the right one; it also closes the gap about odd powers.
**Where the rivals fail.** T, T2, T4, classical bits: F1 (T's Bell value is 2 for labs with any contacts). Real bits: F2 (in a disc two of three lines are within 60 degrees); F1 holds. Quantum bits: |+>|0> gives correlations diag(1,-1,1), Bell value 2 sqrt2.

## 3. The number 5/6
**Score.** Pick one of the six start states +-s1, +-s2, +-s3 (pairwise 50:50) at random, the cell in a or a' at random. The device doesn't know the start. Rule: recorder still in its start = "a", reversed = "a'". Score = chance to be right.
**Bound (quantum theory used).** For EVERY procedure on quantum bits, with helpers, undoable or not: score <= 5/6, reached by the ordinary contact (c2.py).
*Proof.* For a: at most 1. For a': the recorder undergoes a linear map s -> Ms + t. Applied to one half of the opposite-answers pair, the chance to find that pair is (1 + tr M)/4 >= 0. The chance of reversal averaged over the six starts is (1 - tr M/3)/2 <= 2/3. Together (1 + 2/3)/2. QED
**Values.** T with 3 or more numbers, T4: 1. Classical bits, two starts: 1. Real bits, averaged over all their own starts: 1.
**No inequality can catch real bits this way.** Real bits are a part of complex quantum bits: states, contacts, readings. So whatever statistics they give, quantum bits give too, and every inequality that all quantum procedures meet is met by real bits. In real bits three pairwise 50:50 starts don't exist: they fail F2, not the inequality.
**All or nothing.** In worlds with (H) and (4) the best score is 1 (NUR false: V = -1) or exactly 5/6 (NUR true: quantum bits, A's theorem 2). A single score above 5/6 with six certified starts would refute quantum bits; no finite number of contacts confirms NUR. F1 and F2 can be confirmed.

## 4. Worlds that violate one hypothesis of A's theorem 2
"Sharp" = fully known in the row for 1.
- **1.** Real quantum systems with THREE perfectly distinguishable states, all real laws. 3, 5, b, c, e, f: contact |a><a| x 1 + (1-|a><a|) x O, O exchanges two states and keeps the third. (4): a law that does nothing to a free cell is +-1. NUR for any law on the pair with b, e: a law right from every start would be, for "not a", 2x2 blocks of 3x3 real antisymmetric matrices, |w1|^2+|w2|^2 - w1w1^t - w2w2^t = 1 for the two vectors of one column. The trace gives |w1|^2+|w2|^2 = 3/2, so w1w1^t + w2w2^t = 1/2, rank 3 against rank at most 2: impossible (also c2.py). LT fails (antisymmetric x antisymmetric). **So the exact questions carry weight: "no" must be one single state.** UNEXPECTED
- **3.** Quantum bits plus an idle hidden sign for each pair, zero on average in products, untouched by all laws. A sharp cell can carry a sign shared with another cell: 3 fails. All else holds, LT fails.
- **Every question.** Real bits whose only contact is the controlled flip for one question (diag(1,1,1,-1)). All V are 1 or one reflection: NUR. LT fails.
- **c.** Real bits with "do nothing" as the only contact. NUR and (4) hold trivially, LT fails.
- **e.** Round cells with three numbers, only unlinked groups (mixtures of products); contact = read a, and for a' give the recorder a half turn. b, c, d, 1, 3, 5, (4) hold; a mixture of turns has trace >= -1, never -3, so NUR holds also for contacts that can't be undone. f fails with e. LT holds, but there are no links: not quantum bits.
- **NUR.** Real bits; T2, T4.
- **5, f, (4) alone:** none found. Y breaks 5 and NUR; F breaks f and (4); H breaks e, f and (4); R breaks e, f (and NUR, if it is asked also of contacts that can't be undone). I have no proof that none exists.

## 5. A reason for NUR? One attempt
*Attempt:* "Same and opposite aren't alike: some pair always gives opposite answers to every question, no pair always gives the same answers to every question." Then no procedure reverses every state, since it would turn the first pair into the second (5): NU, so NUR. True in quantum bits. False in real bits (both pairs exist) and in T (neither exists; Bell-type statistics are those of products). It passes the first test and the proof is one line.
*But* it is NU written in pairs, a statement about all states, with no reason of its own: **reformulation**.
*"A recorder must be made ready; an unknown start hides the answer":* the second half is true everywhere: started unknown, the recorder alone ends unknown in real bits and T too. Only the comparison with the start shows the answer. The first half is NUR itself. No observer in real bits or T is hindered by its failure. **No independent reason found.**
