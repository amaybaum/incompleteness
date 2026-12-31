# Two linked voters: does waiting longer remove the extra failures?

**Question.** The output of one voter (K3) is an input of a second one, d ticks later. One cell anywhere near the first voter is flipped at some tick. Does a longer wait d keep the second voter right whenever the first one was right?

**Setting.** Raw rule, q = 2, stripes. First voter around column (0,0), second around (0,−2); the output column of the first is an input column of the second. The other signals are prepared from the start. All 8 × 4 inputs, all single flips within column distance 2 (heights −9 to 9, ticks 1 to 15; the first vote is at tick 12) and the undisturbed run: 118,592 runs per spacing. A signal that is 2 cells late counts as right.

An *extra failure* means: the first voter is right, the second voter is right when it gets a clean signal under the same flip, and the linked second voter is wrong.

| Spacing in ticks | Undisturbed | Extra failures |
|---|---|---|
| 3 | right | 1,105 |
| 16, 24, 32 | right | 1,015 at each |

With flips up to column distance 3 (228,032 runs per spacing) the extra failures lie between 1,340 and 1,548 for every spacing from 2 to 12. All [finite].

**Answer.** In this arrangement a longer wait does not help. At spacing 24 and 32 the lists of harmful flips that lie within column distance 1 are the same.

**Reason** [finite, 60 of 60 sampled cases]. The flip leaves extra signals beside or behind the message. They travel in the same direction at the same speed, one cell per tick, so waiting does not separate them. They then act as inputs of the second voter.

**Limits.** One geometry, one flip, one link. A link that turns the output into another column or direction may leave the companions behind; this is not tested. The result does not show that linking must fail.

**Relation to another finite test.** Another test, reported to us without its program, found no extra failure at spacings 4 to 12 in 112 cases. Its cases are not known here. Both can be true, because the set of flips here is far larger.

Files: `link.cpp` (64 worlds at once), `world.py` and `conf.py` (second program, plain numpy), `why.py` (the companions), `check.py` (20 s, `check.log`).
