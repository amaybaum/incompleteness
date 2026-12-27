# VERDICT2 K2 (own proofs OWN2.md; checks chk3.py; own Lean General.lean; H2.lean, C2.lean recompiled, clean)
(chk2.py did not run: no scipy. K2.18 was settled by an exact dual argument instead.)
| No. | Verdict | Reason / corrected wording | Layer | Known? (memory) |
|---|---|---|---|---|
| K2.12 | CONFIRMED | Reproved. Lean `operational_pair_rule` matches it but for INTEGER-valued g,h. My General.lean proves it (and K2.6) for values in any commutative ring, so the real case is now Lean too. | paper + Lean | don't know in this form |
| K2.13 | CONFIRMED | Divisibility needed (n^2+n on Z). psi need not be continuous. | paper | yes: Jordan-von Neumann / quadratic maps on groups |
| K2.14 | CONFIRMED | Holds without group inverse too: n->g(c+ns) is a bounded polynomial. | paper | elementary |
| K2.15 | CONFIRMED WITH CHANGE | Add "**any number of copies of a source may be on together, and P>=0 for all of them**". With one copy each it is false: P=k1^2+k2^2+k3^2+k1k2k3, k_i in {-1,0,1}: P>=0, orders present 1,2,3 (exact). | paper | elementary |
| K2.16 | CONFIRMED | Reproved (steering ensembles + GNS). Finite dimension: tensor product; infinite: commuting operators, unless Bob's state is trace class. S=4 example checked by hand. | paper | known type (local quantum measurements + no-signalling => quantum, two parties) |
| K2.17 | CONFIRMED WITH CHANGE | Bound and tightness correct; silence of T alone gives 2sqrt2. "T is the correlation of two successive records" holds for the FIRST junction with field maps (1+-F0)/2. For unsharp F0 that junction has a third, "no result" outcome of weight (1-F0^2)/2, and the usual square-root instrument gives another number. | paper; ring identities Lean | algebra yes; delta form don't know |
| K2.18 | CONFIRMED WITH CHANGE | Exactly 10/3 for the three listed readings. But the optimum SIGNALS as soon as Bob can block a beam: (a mod 2)/N is 1/2 against 1/18. Blocking is the very operation that defines third order, so the relevant figure is the smaller one: 34/11=3.09 reproduced exactly with blocking; supremum (42-8sqrt11)/5 not checked by me. Further readings may lower it. | bound Lean; attainment exact | don't know |
| K2.19 | CONFIRMED WITH CHANGE | Say WHICH difference: that of the intermediate setting (F0+F1), 1 against 0. The squares of F0 and F1 themselves are silent (1/2, 1/2). General: S=2sqrt2 with all second moments silent is impossible. | paper | yes (classical optics) |
| K2.20 | REFUTED AS WORDED | See below. | paper + exact/numeric | self-testing yes; use as price don't know |

## K2.20
Yes, "and settings" is needed here too, and more:
1. Settings: r_j = an earlier unlogged setting, e from the start: S=2sqrt2, silent given outcomes, only 0.6009 bits per round.
2. S=2sqrt2 and silence don't fix the statistics outside quantum theory: PR box with weight sqrt2-1, else a=b=0: 1.393 bits.
3. With signals the price can be lower still.
Correct: "Deterministic world; given all earlier outcomes **and settings** each round is silent and **quantum** (e.g. the hypotheses of K2.16) with S=2sqrt2: start entropy >= 1+h((2+sqrt2)/4)=1.6009 bits per round; attained." Without the quantum hypothesis only (S-2)/2=0.414 is proved. C2's T8 has "Bob as in T1", but omits the settings.

## K2.12: how much quantum structure does imitation carry?
- Honest gain: no ring, field or amplitude is assumed. "g can't tell s from s' in any context" is a congruence, and its classes are the field. Additive merging is output.
- Imitation is still the coordinate-free form of "u, v, uz-vw invertible": every value of the field at g can be made from port a alone, from port b alone, and darkly at h, in EVERY context. That is a coherently mixing lossless junction, stated without its symbols.
- "Total without cross term" is the parallelogram law in disguise, given imitation. Together they are practically equivalent to the quadratic form, so K2.13 is a representation theorem, not an explanation.
- The number 2 is supplied by the junction: 1 (port a) + 1 (port b) + 1 (dark class). With m other outcomes only order m+2 is excluded (H2's own T8a). Two outputs in, second order out, unless positivity and cancellation are added.
- Not carried: complex numbers, composition, probability normalisation.
- K2.14 bites: on a whole group the premises exclude ANY nonconstant single-click probability, those of quantum theory included. They describe expected counts. K2.12 survives for one triple (8 settings); K2.13 has no version for limited sources.

## Lean remark
The integer-valued versions (H and H2) are weak evidence for the physical case: on divisible sources an integer-valued quadratic response is constant. General.lean removes this.

## Most serious objection
K2.16's silence of ALL products is no-signalling of Bob's whole operator algebra: the premise from which quantum correlations are known to follow. One-click-per-run (K2.19) is extra as well. An insider reason for either is missing.
Conflict between the two halves: K2.13 needs unlimited sources (counts), the Bell step needs one click per run. No joint theorem covers both.
## Labels
K2.12, 2.16, 2.17: sufficiency. K2.13: representation. K2.14, 2.15, corrected 2.20: necessity. K2.18: sharp counterexample (divisibility matters). K2.19: limit of the chain. Enforcement: none shown.
