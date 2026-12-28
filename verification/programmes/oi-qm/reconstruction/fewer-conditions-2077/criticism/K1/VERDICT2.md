# K1, verdict on sheet 2 (OWN2.md fixed before QG/E was opened)

| No. | Verdict | Reason, exact change | Layer | Known? (memory; BMU read) |
|---|---|---|---|---|
| 1.8 | CONFIRMED | Same polarisation proof found independently, all d>=2 | Paper; coordinate heart Lean; rank d=2..7 exact | Injective case in BMU Thm 31/App.; without injectivity a small, possibly new, strengthening |
| 1.9 | CONFIRMED WITH CHANGE | My proof and T-E2 coincide step by step (values on turns, covariance is a consequence, defect X.phi(Y)-phi([X,Y]) turn-invariant hence 0). Not circular. **Say:** G connected; no further number *that influences joint readings*; up to the orientation of one ball; last step uses T18 with nothing hidden; OWN already contains "a non-local law exists", so that is absorbed, not saved | Paper; invariance identity Lean (recompiled); examples numerically rechecked with my own code | Not known to me |
| 1.10 | CONFIRMED WITH CHANGE | T-E3 is stronger than my version: it covers all N-cell laws, but then the energy map must be given for **all** N-cell laws with values in the N-fold joint local readings. The pair premise alone isn't enough for that. Add: "leave the rest alone, also given joint readings on the rest" (a composition premise). Orientations fit together: correct | Paper; 63 of 63 exact for N=3 | Last step known (De la Torre et al.; universality) |
| 1.11 | CONFIRMED WITH CHANGE | Proof right (same as mine). **Add:** products depend affinely on each factor; turns available. Conclusion is only d=3, not the complex pair (biased hidden sign) | Paper; Hom dimension exact d=2..7; no Lean | Fact Lambda^2 V = V only for d=3 standard; use as action/reaction not known to me |
| 1.12 | CONFIRMED WITH CHANGE | Right; the conservation comes from conjugating Z with S's own motion exp(tX). **Add:** S's own laws are available with the switch present; f_X modulo constants; one number only for d=3, for d>=4 it has values in so(d-1); d=2 impossible unless S has no motion | Paper; no Lean | Resembles the controller argument; not known to me |

## Attacks on 1.9 (all failed)
Real pair: no linear energy even with ALL its readings (own check: dimension 0). Hidden sign and d=5: phi=0 on turns, hence 0. Store: excluded only by connectedness.
OWN can't simply be replaced by "phi is not 0 and some law is non-local": a hidden third qubit coupled to cell 2 only has d=3, non-local laws on M and a non-zero phi (cell 1's turning energy; own check: dimension 1), but isn't a pair of qubits.
**Sharper version (mine, paper, no second critic):** OWN may be replaced by "each cell's turns have a non-constant energy, and some law isn't local on the joint readings", provided the pair body is generated from products by the laws. Reason: otherwise phi(g)=phi(turns), every remaining law leaves both cells' marginals alone, and pure marginals force the product.

## Judge
**Is EO local tomography in disguise?** In content after the fact, yes; as a premise, no. Given ball, turns, connected G and a non-local law, EO+OWN, local tomography and "complex pair" are equivalent (local tomography => complex pair by T18 => EO).
But EO speaks of one reading per law, not of all states, and the proof really derives that nothing is hidden. The work is done by three words:
- **linear**: gives d=3 (pointwise conservation admits every odd d);
- **joint local**: does the job of C*. If further numbers count as readings, the hidden-sign world passes (dimension 2);
- **own**: contains the non-local law.
So C* and "odd d" are exchanged for one premise about energy. That is a **real saving in number**, not in strength. Connectedness, the ball with all turns, reversibility, products, finite dimension remain. "Replaces three premises" should read "replaces C* and readable energy and absorbs the non-local law".
**Barnum-Mueller-Ududec** (Def. 30, Thm 31). They: injective linear map generator -> any observable of the whole system, plus spectral postulates (classical decomposability, strong symmetry, no third-order interference), every N, no composites. Here: not injective, only OWN; values restricted to joint local readings; no spectral postulates; balls, turns and products instead. Neither implies the other. 1.9 is a composite counterpart of their energy postulate and must be cited as such.
**1.12:** answers "why linear?", but SWITCH (every motion of S can be switched by a cell) is strong and is where quantum control enters. To feed 1.9 one also needs "the reaction depends only on joint local readings", again the hidden-number premise.

## Most serious objection
C* returns as "energy is found from joint local readings". Nothing shows that an inside observer must have this. Label: uniqueness, conditional; 1.11 selection of d=3; 1.12 sufficiency. No enforcement.

## Exact wording
"Take two ball-shaped cells with all turns, whose pair laws form a connected compact group and whose products and joint local readings exist. Suppose each law has an energy that it conserves, that adds when laws are combined, and that can be found from joint local readings, and suppose some law has an energy that isn't a sum of turning energies. Then each cell has three parameters, no further number influences the joint readings, and the pair is the complex two-qubit pair, up to the orientation of one ball. Neither the relation condition C* nor local tomography is assumed; both follow. The restriction to joint local readings can't be dropped. The last step rests on result 18."
