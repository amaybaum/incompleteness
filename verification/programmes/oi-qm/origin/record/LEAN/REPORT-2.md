# LEAN, N10 card 2: check of InWorld, Dilemma, CRIT section 2, Border
I read the statements and the stored outputs (no gaps, standard axioms). I did not re-run the Lean files. Own run: `grid.py` (under 0.1 s).
## Wrong (one point, in INWORLD.md item 3)
**"Facts are at most half" holds for ONE fixed pair of places, not for facts in general.** The Lean theorem fixes R and R' and bounds what both fix. The note's words allow each fact its own two places, and then it fails.
CALCULATED (exact, q = 2 and 3), `grid.py`: four cells in a square, one record, three helpers with one known digit each, all premises met. The record's x is fixed by row 1 alone and by row 2 alone; its p by column 1 alone and by column 2 alone. Both digits are "facts": all, not half. Control: with the one split row 1 / row 2, p is not fixed, as the theorem demands.
Safe wording: "for any one split of the world into two separate places". It also holds (by hand, from `learned_cross`, pair by pair) if all facts sit in blocks of one fixed partition, each in two different blocks, for example in single cells.
## InWorld.lean, the rest: holds
- `at_most_half`: says what the note says. Premises can be met. `sy` is not used (harmless).
- `facts_at_most_half`: not empty; the bound is reached (by hand): x copied by a gate onto a helper gives one fact out of two digits. "Separate" is only "unpaired" in Lean, which is weaker, so the theorem is stronger there.
- The history T is ONE fixed linear map. Plans that choose gates after seeing facts are not covered. That is consistent with `no_decision`, but the note should say it. Both places are looked at at the same time.
- `wave_keeps`: any q. The two half-theorems need a field. The Lean file does not join the wave law with them.
Unclear:
- `control_known_helper` drops two premises at once (known helper AND everything readable), so it doesn't isolate the known helper. The claim itself is true (the attack with a known pair, N9/CRIT).
- `no_decision` is only: AND on bits isn't affine. "Nothing can depend on a fact as a decision does" is wording; a shift by a fact's value is linear and allowed.
## Dilemma.lean: holds
- `linear_form` says what the note says; "linear" means constant plus linear. No self-term follows from `noTriangle`.
- `reduced` is harmless but not idle. Every function has exactly one reduced form, so no law is lost. Without it the theorem is false: x^p y^p is the product xy as a function, but all its formal derivatives are 0. So "mutual" MEANS: judged on the reduced form. Say so.
- A cubic lattice closed to a ring of length 3 has triangles; other lengths are fine.
## "Pairing forces linearity, and linearity makes a closed store worthless"
First half: justified, in the stated class. Second half: only "foretold" is justified by `Linear.lean`, for a known law that is the same at every tick. Two gaps:
- `one_digit` uses `k`, the window digits of the start 0 under the inputs. "One digit, any size" holds if the inputs are fixed beforehand (0, or a constant, which also covers the constant part of the law). For inputs that depend on readings, computing `k` may need as much memory as the store.
- "Foretold, so worthless" needs an attack. That is `linear_store_falls` in Border.lean, for KICK's window exchange, not for a region of the lattice. This join is by hand. Better: "makes the digits of a closed store foreseeable".
## CRIT section 2, steps 1-5: no step is wrong
1 holds. 2 holds (quotient and removal checked by formula). 3 holds; subtraction is available, and sums of squares fill any finite field, also for q even. 4 holds. 5 holds, but one line is missing: that the factor is the same for all centres (it follows because the form is linear and non-degenerate). "Exactly one" is not argued either; it is easy.
Stated without proof there: the rule c13 = c12 c23 for three cells. Theorem J and InWorld need the pairing kept exactly; "up to a factor" is the same argument, but isn't written. All rests on ALL area-keeping local maps being available.
## Border.lean: three ways to overread it
1. "More hidden than outside protects": no, only SOME stores (tables, law not counted) do; a linear law that stays the same protects nothing at any size.
2. "Below the border everything is open": no, one chosen record at one chosen time, by observers who always hold the window, know the law and compute for free; between the two bounds nothing is said.
3. "1/2 + 1/128 is a limit on what can be known": no, it is the chance to name BOTH digits; one of them may be known for certain, and this is ordinary ignorance, not quantum mechanics.
