# SLICE: one time slice known. Yes: both questions can be asked, the pair never. But one fully known neighbour ends it
Additive law, infinite cubic lattice, q prime. x = record's value now, p = value before. Outside the record all values "now" are known, all values "before" uniform. Record fresh at time T after the slice. EXACT = exact algebra mod q with a found and checked example, for the q named.

**(1) Which questions? One and the same start serves both**
| Record comes at | x a fact at steps | p a fact at steps | Status |
|---|---|---|---|
| T=0 ("now" known) | 3, 4 (not 1, 2) | 2, 3, 4 (not 1) | p at 2 and the "not" for x PROVED for every q; the rest EXACT q=2,3,5; step 3 also q=7,11,13,17,101 |
| T=1 (= "before" known, "now" unknown) | 1, 2, 3, 4 | 2, 3, 4 | x at 1 PROVED for every q; rest EXACT, same q (steps 1, 2 for the larger ones) |
| T=2, 3 | 1 to 4 | 2, 3, 4 | EXACT q=2,3,5 |
- *p at step 2:* let B_e be a neighbour e with its five outer neighbours n. There u_e - sum v_n = u_0(1) - u_e(0) = -p + known. B_e and B_-e have no common cell. ∎ At step 1 only the record cell itself contains p.
- *x at T=1, step 1:* in B_e, u_e - sum v_n = x - v_e, and v_e is known. ∎
- *x at T=0, steps 1 and 2 impossible:* unknown "before" values must cancel, so a region can only show x + sum w_m u_m(0). Written after one step this is sum w v; after two steps the "now" part is -w. Both contain the record cell with weight 1. So every region that gives x contains the record cell, and two separate regions can't. ∎
- *x at step 3, why it works:* the weights w can be chosen so that the record cell and one side cancel. On a line, for every q: x - u_2(0) is shown by the cells {-1,3,-2,4} (u_3 - u_-1 + v_-2 - v_4), its mirror image x - u_-2(0) by {1,-3,2,-4}. In the cubic lattice the regions found have 24 to 195 cells and are interleaved; no plane can separate them. Checked independently for q=2,3,5: law run forward on 21^3 with random numbers, only the region read; leaving out one cell spoils the reading.
- *a*x+b*p with a, b both not 0:* never. PROVED: x and p lie in the two separate families; a region that shows the sum + known shows each part + known (its digits split the same way), so it would give the pair.

**(2) Exclusion**
- T5 in the amended wording holds: both are questions (cubic lattice: for the q named), and the slice is half-known (all brackets of "now" values are 0), so by the theorem no two separate regions both give (x,p), at any time. No colours and no choice between two starts: **one** start, x and p each become facts, never as a pair.
- It persists with more room: the lattice is infinite and all of it may be used. It persists with any number of extra instruments, as long as each is itself a slice ("now" or "before", mixed as you like), since brackets between separate cells are 0. So the critic's condition is met *inside this class*, and this is not scarcity.
- In the old wording it fails: at steps 3 and 4 x and p are both facts at the same moment, from the same start, in crossing regions (EXACT, q=2,3,5). As every cell has just one known digit, this also answers the critic's open question for BUILD's narrower class: yes.
- Unchanged: x and p never influence each other on this lattice; the contact carries both, in separate families.

**(3) Where from, and what destroys it**
- *Papers:* a start given as a slice of one moment: not found. The state is always two successive slices: SM 104; Main 288-292 (a visible region counts 2|R| digits, so a visible site shows both). Uniform starts: SM 46, 122, Main 312; they give no facts. Structured starts are allowed as extra data, Main 60, 496-502: so a slice is *permitted*, but nothing selects it. The law keeps it half-known (ORIGIN 1) and can't make it from a visible patch.
- *Destroyed by one cell:* slice plus **one** neighbour of the record known in both digits, that is, one site known at two successive moments. Then the pair is a fact at step 2: EXACT for q=2,3,5,7,11,13,17,101; run forward independently for q=2,3,5,7, all four readings right. Nor must it be a neighbour: a cell at distance 2 is enough at step 3 or 4 (q=2,3,5). Control: without such a cell the same search never finds the pair, as the theorem demands.
- Known within a patch only: p needs the six neighbours' "now"; x at T=0 needed known values up to a few steps away (smallest patch not sought).

**Verdict: conditional exclusion, the cleanest form so far.** Premise: *nobody knows any site at two successive moments.* It must hold without exception near the record; it is put in by hand, and OI's visible sites violate it.
**Expectations:** S1-S3 held. S4: two cells were expected to suffice; one does. Processor time for this task 15.4 s.
