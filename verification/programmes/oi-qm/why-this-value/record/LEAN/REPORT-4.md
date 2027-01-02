# LEAN card 4: joint question on ONE side only
`OneSide.lean`, `OneSide.out`: no errors, standard axioms, no sorry, no native_decide. The idea is OPP's (REPORT-2, section 1).
Letters: a = c(x,x), b = c(x,p), c = c(p,x), d = c(p,p), Alice first. The card's formula is right as it stands.
- `one_side`: Bob asks (xx, pp) jointly, Alice asks each half one question. Chances >= 0 with sum 1, the 8 means, and no signals to Bob give **|(a1+c1)(a2+c2) + (b1-d1)(b2-d2)| <= 4**. No rule for YY, no joint question for Alice, and only ONE joint question for Bob ((xp, px) isn't needed).
- `equal_pairs`: (a+c)² + (b-d)² <= 4, so |S| <= 2 sqrt 2.
- `control_quantum`: the quantum pair meets all premises, with exactly 4 and S = 2 sqrt 2. Laws: chance(r,s,t) = (1 + r(s + e t)/2)/8, with e = +1 for equal questions of Alice, -1 for different ones; the mean of s t is 0.
- `control_reached`: xx=xp=px=r, pp=-r with |S·S'| <= 8 meets all premises; Bob's results always have chance 1/4, Alice's 1/2.
- `four_fails`: two pairs with 4 have no such chances. (For the joint question itself being needed: `control_single` in NoSign.lean.)
- `control_signal`: without "no signals" all other premises allow 4 with 4; then Alice's choice sets Bob's product s t to +1 or -1.
- By hand: Bob's joint question; his parities have, together with Alice's results, the same means as from single questions; independent pairs.
