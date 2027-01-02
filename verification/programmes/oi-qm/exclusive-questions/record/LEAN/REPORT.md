# LEAN: report
Files Worlds, Reads, Exclude, Overlap, Kept, Looks; Lean 4.33 with Mathlib, no errors, no `sorry`, no `native_decide`; only the three usual axioms (propext, Classical.choice, Quot.sound). `Overlap.lean` = `Exclude.lean` + Control 3. x = digit "now", p = digit "before" of the record cell. Processor used: 115 of 300 s.

## The main results in words
1. Questions in the two separated worlds can always be asked together, for both laws. Only a class of starts that forbids mixing two instrument starts can prevent it.
2. With definite starts, both digits of a cell are read in one run, for both laws. So there is no exclusion without a restriction on starts.
3. Additive rule, q prime, with at most one digit known per outside cell and all others uniform and independent: x alone can be a fact, p alone can be a fact, and at one moment no two regions without a common cell give x and p respectively.
4. **Warning for test T5.** In the same class, x and p can BOTH be facts at one moment, in overlapping regions (`overlapping_facts`, the additive rule itself, 4x4x4, q = 3, two steps). By the plan's wording ("a fact if two regions without common cells each give it") this is a joint procedure, so T5 as worded FAILS there. What the class does exclude: the PAIR (x,p) as a fact, and separate readers for x and for p. The definition must say which is meant.
5. The restriction isn't created by the additive rule: known quantities have zero mutual pairing at time t exactly if they had it at the start.

## Statements
| Statement | Lean name | Exact premises |
|---|---|---|
| Each world's digits at any t depend only on its own start | `Worlds.worlds` | next n = f n (now) - before n; f n reads only sites of the other colour; two-colouring; any value set with subtraction |
| One mixed start gives x and p for every record start | `Worlds.joint_start` | x read from world-0 digits at time s, p from world-1 digits at time t, any functions; start a right for x, b right for p, for all records; the mixture of a and b is allowed |
| Same for chances; record linked with anything distant | `Worlds.joint_chances` | instruments independent of the record; the independent mixture of the two instrument distributions is allowed |
| Both laws on Z^3 are instances, every q | `additive_coloured`, `rounded_coloured` | - |
| Additive, every q, every definite surrounding: each single neighbour gives v after 1 step, w after 2 | `Reads.additive_reads` | surrounding known |
| Rounded, every q >= 2: two triples of neighbours without a common cell each give v after 1 step and w after 2, in one run | `Reads.rounded_reads` | one surrounding: "now" = 1, "before" = -1 at (0,2,0),(0,1,1),(0,0,2),(-2,0,0),(0,-2,0); 0 elsewhere |
| No two regions without a common cell give x and p | `Exclude.additive_never_both`, `lattice` | additive rule, any finite graph with symmetric links (`lattice`: closed cubic lattice), digits in a field (Z/q, q prime); any record start; at most one digit known per other cell, all other digits uniform and independent; one moment t; any functions as readouts |
| The pair (x,p) is never a fact | `pair_no_fact` | same |
| If region R gives x, every function of a region S without a common cell has the same distribution for all p; and with x, p exchanged | `x_hides_p`, `p_hides_x` | same |
| General form: any linear motion that keeps the pairing; any known set with zero mutual pairing; any two questions not paired to zero | `never_both`, `blind`, `key` | start uniform on z0 + W, W contains everything paired to zero with W, and all record digits |
| Control: x is a fact; p is a fact (same two readers, two single cells, after 2 steps) | `x_is_fact`, `p_is_fact` | 4x4x4, every prime q; which digit is known differs between the two |
| x and p both facts at one moment, overlapping regions | `Exclude.overlapping_facts` (Overlap.lean); small model `four_reads` | 4x4x4, q = 3, t = 2, one known digit per cell, one class for both |
| Known quantities have zero mutual pairing at t iff at the start | `Kept.half_known_iff` | additive rule, symmetric links, digits in any commutative ring |
| One cell known in both digits: never half-known again | `Kept.never_half_known` | same, 0 ≠ 1 |
| Number of known quantities, and of those paired to zero with all known ones, stays (over a field hence the rank of the pairing) | `Kept.numbers` | same; the rank itself is not a separate Lean statement |
| before n = G n (now) - next n | `Looks.before_from_two`, `before_from_part` | EVERY law next n = G n (whole present) - before n, any commutative group |
| Both record digits after one step, from site m and the record | `Looks.reads_both` | definite surroundings; G m tells the record's values apart in these surroundings |
| p at the neighbour alone, one step later, given v | `Looks.reads_before_away` | the same condition for the surroundings after one step |

## Proof ideas
- `never_both`: if R gives x, the vector of x is (partner of known digits) + (vector whose later content lies in R), by double orthogonality. This gives a shift of the start that changes p, moves the rest only within its unknown digits, and is later invisible outside R.
- Rounded: floor((v+1)/3) + floor((v+2)/3) + floor((v+3)/3) = v + 1, and floor((v+3)/3) < q for q >= 2, so nothing is lost modulo q.
- `Looks` contains `Reads` only in part: `Reads` also shows that suitable surroundings exist, and that the record needn't be looked at.

## Consequence (PROVED, from `x_hides_p` and `p_hides_x`)
If one region gives both x and p, everything outside it has the same distribution for all records. So the readers of the overlapping facts can never pass x and p on to separate places.

## Put in by hand
The class "at most one digit known per cell, the rest uniform and independent". By result 5 the additive rule only passes it on; by `Reads` it is needed. The class is exactly what forbids the mixture of `joint_start`: x's start in `x_is_fact` knows one world completely, p's start knows the other.

## Not proved
- Any exclusion for the rounded rule (it isn't linear), for q not prime, or for readings at different moments. By `additive_reads` one neighbour shows v at step 1 and w at step 2 if the surroundings are known.
- Overlapping facts on the infinite lattice. CALCULATED (exact arithmetic, random classes and regions, `overlap.py`): found also for 3x3x3 (q = 2, 3; t = 2; q = 3, t = 3) and 4x4x4 (q = 2, t = 2; q = 3, 5, t = 3); not found in the few tries for 4x4x4 with q = 2, t = 3 and 5, 5x5x5 with q = 3, t = 4, and 6x6x6 with q = 3, t = 2 (unresolved).
- That a region gives x only approximately (blurred reading): not treated.
- Reciprocity, and where a class of starts could come from physically.
