# K1 on ONELAW (O1): attack on the one-law construction
Own code from the text: ri1.py (rule), m1.py (machine), at.py, at3.py, at5.py (attacks), outputs *.out. 47.9 s this time (54.5 of 170). SHEET-2 hashed first. O1's ri.py read only after my rule, machine and first attacks had run.
**In short:** The rule and the machine are right. The limit's formula H(U|N) >= n - E[m] is right. What is wrong is the condition under which m=0, and calling "nobody ahead" a condition on the start.

## Findings, worst first
1. **BLOCKS "'Nobody ahead' stays a condition on the start" (answers, limit; table C).** Matter moves here, so an insider can send a catcher ahead before splitting.
   Counterexample, ALL 4 contents (at.py): every particle starts at height <= 0. Catcher C: start (0,-16), speed 2 up. Turner T: start (0,0), speed 1 up, x=1. Carrier: from (-20,0). Two lights: from (0,-40) and (0,-52).
   C and T climb past O by themselves. The split is at t=10, light 1 meets C at t=12, T turns C's pair at t=16, light 2 empties C at t=18. **Both digits are bare facts, known in all 4 cases.** Control without C and T: one digit.
   The price is three extra particles. In S1's wind law matter could not change its row, so there it WAS a condition on the start. Here it is not.
   *Repair:* "at EVERY split nobody is ahead, in the direction the insider chose for the light". This limits insiders who have not prepared; a prepared insider reads both digits.
2. **The machine contains its own catchers; needs repair.** Send the light along +x instead of up: it overtakes the old question particle, which takes p and is turned at the chain.
   One more light up through column 20 at step 13 makes p a fact: **both digits, ALL 4 contents** (at3.py). So the "exactly 4 of 8 digits" of the 256 runs is a property of that timetable, not of these particles under this law.
3. **"If all others are strictly behind at the split, m=0" is false as stated; needs repair.** Two gaps:
   (a) The split partner is not behind, it is at the same place. "Fast" is read from the slot pair (rho_i, lam_k), but a bonded particle moves by rho_i+lam_i. The head of a two-chain with rho=lam=(0,2), lam_back=1 is not "fast", yet steps 4.
   It splits, rides along with the light, takes the slot back one step later, is turned by a follower and is split again. Everybody else is strictly lower at both splits, yet the history (which by O1's definition includes all bare digits) shows x at t=1 and p at t=6: 4 histories, not 2 (ALL 4 contents, at5.py). I found no way to USE the first digit: while the light is there no third particle can have a contact on that site. So it hurts the theorem as worded; I don't know of a gain for insiders.
   (b) In the machine the chain and catchers are at the same height as O at the split, so not strictly behind either. The machine doesn't meet the theorem's own condition.
   *Repair for both:* "one step after the split everybody, the partner included, is strictly behind the fast one in its direction". Then the lemma gives m=0 and the machine qualifies.
4. **Section C rests on a withdrawn claim; needs repair.** "S2's rule (pairing while the partner is present, freedom after) gives rows 1 and 3 and forbids the gentle contact": it does not forbid it, since bare += x keeps the pairing of the full pair. S2 has withdrawn it (REPAIR.md, section 4).
   What rows 1-5 contain is the one-way rule "full never acts on bare except by losing its partner". Nothing shortens that part of the list at present.
5. **Text gaps in the law; small.** (a) If R gives a particle no slot pair (front bond only, neighbour not alone) u is undefined; "nothing happens" must be said (O1's code does this). (b) Turning happens even if the push is refused; say so. (c) The order of bond classes is nowhere given; it is part of the law.

## 1-2. Verdicts
| claim | verdict |
|---|---|
| one-to-one | **holds** (each row undoes itself; rows are chosen by flags, hooks, u's and the bare x, all kept or swapped). Own check without bond flips: 300 crowds, 12 steps and back, 0 faults, 70 slot exchanges. Bond flips: by reading only |
| energy, momentum | **hold** exactly (same check; flips by M2's proof) |
| top speed 4, lemma | **holds**, for those strictly behind; largest step seen 4. It says nothing about particles at equal height, e.g. the partner (3a) |
| H(U\|N) >= n - E[m] | **holds** with m as defined. "Whatever they do" is right only with repairs 1 and 3 |
| "all physical contacts allowed: nothing protected" | **holds**; the most important sentence of the paper |

| attack | result |
|---|---|
| catcher, chain or friend ahead at the split; light turned towards own matter | BREAKS (1, 2) |
| bonded partner riding along | breaks the wording (3a), no use found |
| several insiders behind; later-built insiders | covered by the proof |
| reading p by its push; flags; bonds telling about a full pair | fails: no rule looks at a full pair's digits; flags and bonds follow the visible history |
| split without a fast partner, or with a slow one | not offered; if offered it breaks (O1's control). Written in, not explained |

**Does "strictly behind the waste" already contain the conclusion?** Half of it. "Never caught" does follow from the top speed. But the list allows a split ONLY with a partner at top speed, and the condition excludes all who could meet it. What is left to prove is one digit per carrier, and that is S1's Theorem A again.

## 3. The machine
Own run, 4 runs, ALL 256 contents, first question 0 and 1: 512 cases, 0 wrong facts, 0 wrong chain places, chain cold; 32 classes of 16. Controls, 128 cases each: no light, always wrong; no turning, always x; no push, chain never moves. The induction for any number of runs reads correctly.
**Does the protected digit move matter?** A digit that WAS protected does. When it pushes the chain its partner has gone and it is an ordinary fact. The pushes themselves are written in (x=1 collides, x=0 passes). True sentence: "a digit read from a pair decides whether a body moves".

## 4. One law or a glued list?
One step rule for one kind of particle, but its contact is a list of cases; mechanics and inner part touch at three written points (fast light, x decides the push, bare x turns the pair).
| hand-made clause | without it |
|---|---|
| full never acts on bare | no limit at all |
| split only with a FAST partner | limit gone: waste stays in reach |
| "fast one bonded: nothing" and "no flips at the cap +-2" | lemma gone: waste can be hooked or carried by a body and brought back (both added after the sheet, O1 says so) |
| bare x=1 turns the pair | limit stays; matter no longer chooses the question |
| both bare: push only if both x=1 | limit stays; digits no longer move bodies |
| both full: push; all-or-nothing push | nothing in limit or machine depends on the first; without the second self-undoing needs a new proof |
| hooks, cost 3, rest length, c=2, class order (rule R) | no body, so no count held by matter; the limit needs only the top speed |
| timetable, lights, catchers, carriers, cold chain | machine gone; the law and the formula with m stay |

## 5. Verdict to quote
"One reversible law with exact energy and momentum, a strict top speed and one kind of particle can hold bodies together, let digits read from pairs move those bodies, and let bodies choose which digit is read; this was checked independently in all 256 contents of four runs. What limits early reading is not the mechanics but a written rule, that a full pair never acts on a bare digit except by losing its partner to a particle at top speed. The top speed makes that loss final only for those who are behind one step later: an insider who sends a catcher ahead beforehand reads both digits."
**Not checked:** Bond flips by own program; section D (place and speed); k3's place-decides run; the 25-run chain.
