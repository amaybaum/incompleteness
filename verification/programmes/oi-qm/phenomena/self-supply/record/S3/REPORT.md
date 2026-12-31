# S3. Does sustained operation restrict WHICH information can be copied?
Rule: rounded rule on Z³, q = 2, unless "additive rule" is said. State = both slots of a cell: p older, c newer. "Two parts determine" = arbitrary decoder; "raw" = plain slot values.

## 1. Answer
**No condition of sustained operation that we tested forces a limit by kind in the rounded rule.** Every class below has a member that copies the complete state.
Knowledge that an apparatus makes by its own running is enough. One known cell among six, the other five completely unknown, works after 11 ticks alone, in quiet surroundings [Lean]. No smaller seed of this kind can work [proof].
Not knowing any single cell, not even any pair of slots, does not forbid copying. The amount of knowledge does not decide it alone: in one box the same two known bits were useless at once and usable after 11 ticks.
The same class definition does force a limit in the additive rule. So the limit there comes from linearity, not from being an observer.
General theorem: a limit by kind can only exist where reading one question disturbs the other [Lean].

## 2. Results
| # | Statement | Tag | Weakest point |
|---|---|---|---|
| 1 | **One known cell.** Six-cell apparatus, one cell known at tick -11, ten slots arbitrary. It runs alone, the source is loaded at tick 0. At tick 2 two pointer cells show c and p, each as an OR of two raw slots. All other cells also determine (p,c) | [Lean] `pointer`, `rest`, whole Z³; second program | the surroundings are exactly quiet and the two pointer cells are known blanks; source loaded from outside at tick 0; the second part needs a decoder; the reading time must be right |
| 2 | **Nothing known, ever renewed.** 2x3 patch, 10 of 12 slots known at tick -5. At tick 0 each apparatus cell takes its four states equally often. At tick 7 the source and a second cell both hold the full state raw. After 60 ticks the whole world is back. One preparation serves any number of new sources | [Lean] `ignorance`, `copies`, `returns`, `forever`; second program | no lasting record; quiet cells outside are known |
| 3 | **Known cells from correlations.** The same device run with its slices exchanged starts with no known cell. After 5 ticks ten of twelve slots are known | [Lean] `distil` | the amount of knowledge is unchanged |
| 4 | 2x2x2 cube, only 4 of 16 slots known, in four different cells. After 10 ticks alone every cell is uniform. The state is determined twice at tick 3 | [finite], two programs | decoder |
| 5 | Same knowledge, different use: with result 1's box and one known slot per world, loading at once never copies the pair (all choices, ticks 1..400) | [finite], one program | this box and source place only |
| 6 | Additive rule: for every k there is an apparatus in which any k slots are uniform and independent, and the complete state is copied at tick 2 | [proof], core checked | the decoder adds up far cells |
| 7 | Rounded rule: the same for k = 2 and 3, at tick 20 | [proof] + [numerical] failure rate | existence only; one measured number; decoder |
| 8 | At a fixed reading tick T copying must fail once all slots within reach are jointly uniform | [proof] | trivial bound |
| 9 | Exact criterion in the additive rule for copying by known relations | [Lean] `copied_iff` | parts and tick given |
| 10 | Limit by kind implies disturbance; undisturbing readers give no limit | [Lean] `limit_disturbs`, `no_limit` | class must be closed under working one after the other |
| 11 | One wrong slot at an unknown place (2,661 cases, box side 7 and margin 2): two parts still determine the state, ticks 16 to 40 | [finite], one program | decoder; one random apparatus |
| 12 | Two known slots in the 2x2x2 cube: c is copied at tick 1, p at tick 2, never both at one tick (waits 0..11, ticks 1..600) | [finite], one program | wiring with the smallest seed: a third known slot removes it |

## 3. Statements and proofs
**The classes.**
| Class | Limit by kind? | Reason |
|---|---|---|
| (a) returns exactly | no | result 2; also `keep` of #2144 |
| (b) n uses, new sources | no | result 2 for any n without lasting records; with records each use costs new known bits, for all questions |
| (c) recycled material only | no | result 2: the same six cells for ever |
| (d) knowledge made from inside | no | results 1, 2, 4 |
| (e) one unknown fault | no | result 11, single use; renewal not combined with it |
| additive rule, at most one known slot per cell at the start, own running for any time | **yes, every member** | below |

**Class (d), definition.** At tick -W the apparatus is known only through a stated seed: some slots known, all other slots uniform. It then runs alone. What is known at tick 0 is exactly the set of states it can be in. Then the source, unknown and independent, is loaded into an empty cell.
With no seed nothing can be copied, at any time (`no_copy_without_known_slots`, #2144). Running never creates known bits. So the seed is needed.
**Smallest seed in quiet surroundings.** Each parity world needs at least one known slot with value 1. Otherwise that world may be completely empty around the source, it then stays empty, and p or c is never read. So two known slots are the least, for every box, wait and tick [proof]. Result 1 uses exactly two. This is not the information budget: that also counts the quiet cells, which are known.

**Why result 1 works.** During the 11 ticks the box makes one relation: the newer slots of (0,0,0) and (0,1,1) are never both 0, in either slice. Neither slot is known. Beside them lie two empty cells that also touch the source. At least one of them has two excited neighbours when c = 1, neither when c = 0. One tick later the same happens with p.

**Result 6.** Additive rule, tick 2. The source cell shows p and c, a neighbour also shows p and c, each up to an offset that depends on the apparatus alone. Tie each of the four offsets to the parity of its own far block of k slots. These four relations are all that is known. Each involves more than k slots, so any k slots are uniform. Each part reads its two far blocks.

**Result 7.** Let e be the share of random, exactly known surroundings in which two fixed half spaces do not both determine the state at tick T. If e < 1/(4·9^k), a law with all k-tuples uniform lives on the good ones. Otherwise linear programming duality gives a function f of degree at most k, mean 0, positive on all good ones. Then E|f| <= 2 E|f|1_bad <= 2 sqrt(e) ||f||_2 <= 2 sqrt(e) 3^k E|f|, a contradiction. Far parity blocks tell each part which case holds, as in result 6. Flip symmetry gives k+1 for even k. Measured on grids without wrap-around: e = 0.094, 0.021, 0.0045, 0.0006 at T = 8, 12, 16, 20. Needed for k = 2: 0.0031. For larger k this needs larger T; not measured.

**Result 9.** Parts 1 and 2 together are the world, J the known relations. Both parts determine f exactly when f = (part-1 half of j) + (part-2 half of j') with j, j' in J. For f about the source and J off the source, the copied questions form a space of dimension at most dim J [proof]. Both c and p are copied by this split exactly when both have this form.

**Additive class, limit.** One known slot per cell makes the relations isotropic. The dynamics keeps this (`br_pull_pow`), and loading the source only removes relations. COPY-1's `c1_isotropic` then forbids two copies of non-commuting questions at one tick. c alone and p alone can be copied. In the rounded rule result 4 is a member of the same class and copies the complete state.

**Result 10.** Let a class be closed under "first d, then e with its own material". If members read g but none reads (f,g), then every member that reads f changes g. If every question of a complete list has an undisturbing reader, one member reads the complete state and leaves it in place.

**Are resources additive?** Not in general. In the additive class above c and p can each be copied, the pair cannot. They add up when one reader leaves the other question unchanged and both have independent material.

## 4. Controls and negative results
- Same single-cell statistics as result 2 but no correlations: no raw double holder up to tick 60; not even an ordinary bit in two parts at ticks 1, 2, 7.
- Result 1 fails if the known cell holds another value, if nothing is known, or at other waits (of 0..24 only 11 and 17 work).
- Positive control: with result 2's device c is held twice at tick 7. Flipping only the clone changes (0,2,0) at tick 8 in 16 of 16 cases, so the answer can be used.
- Poor tolerance: in the 2x3 patch the raw result survives a wrong slot at 1 of 12 places.
- None found: a small box that starts with the source already beside it, leaves it untouched, has no known cell at tick 0 and then copies (13 boxes). So a fully autonomous first loading is open.
- None found: small raw-rule devices in which all pairs of slots are uniform (four boxes, waits to 12).
- "Used at once" in result 5 concerns one box. Other geometry may use the same bits at once.

## 5. Resource account
| | One known cell | 2x3 patch | 2x2x2 cube |
|---|---|---|---|
| Known slots at the start | 2 of 12 | 10 of 12 | 4 of 16 |
| Known cells at tick 0 | none | none, all uniform | none, all uniform |
| Known besides | all quiet cells outside, two of them used as blank pointers | all quiet cells outside | all quiet cells outside |
| What is known at tick 0 | relations | each cell fixes all others | relations |
| Ticks alone / to reading | 11 / 2 | 5 / 7 | 10 / 3 |
| Signals in / out | the source / none | a source every 60 ticks / none | the source / none |
| Left behind | apparatus changed; common return only after 4,324,320 ticks | nothing after 60 ticks | not studied |
| Finite or indefinite | one use | indefinite, no lasting record | one use |
Quiet surroundings and correct timing are used in all three. The owner's 16 flips applied to the whole world (`flip_run`) make the quiet cells individually unknown too; for the 2x3 patch the raw copy survives this [proof; 256 of 256 worlds run]. Lasting records or fault removal need new known bits for each use (#2144, #2143).

## 6. Dynamics or preparation
- Dynamics: turning a seed into usable relations and back; confinement; the exact return; one excited neighbour alone does nothing, which makes the OR pointer possible.
- Preparation: the seed, the quiet surroundings, the loading of the source.
- Compared with quantum behaviour: nothing like it is forced. Result 12 looks similar (either bit, not the pair), but one more known slot ends it. No bound of 75 % or 85.36 % appears. The additive class has the all-or-nothing pattern of a restricted-knowledge toy model.

## 7. Open, next step
- Open: k-tuples for every k in the rounded rule; class (e) with renewal; source arriving by itself; larger q.
- Next: combine result 1 with incoming signals so that one observer loads sources itself. By result 10, a search for a limit by kind should look for a reason why every reader must disturb, not for a shortage of knowledge.

Files: OneCell.lean (gen2.py, OneCell.tmpl), SelfMade.lean (gen.py, SelfMade.tmpl), Kind.lean (Mathlib), check.py with raw3d.py (31 s), self.cpp (search), randh.cpp, random_h.py, faults.py.
