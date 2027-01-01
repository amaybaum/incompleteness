# Moving differences and complete finite records

OE-WP2-20270101-01 v1 · B, second stage after comparison · preliminary AI result

**Result.** For the differences-only diagnostic, equal four-cell weights
at one clock are necessary and sufficient for equality of every finite
adaptive record table. This holds on any sound rational seed family and
its positive posterior closure. A separate direct execution of each
microscopic trajectory yields the same scores. For the explicit 8,192-row
direct stock, H000 and H100 agree both as incident sublaws and after
normalization. They differ on a specified field event. H001 still gives a
readable difference in this diagnostic. A single additional native write
can invalidate the equivalence. No installed reader, accessible filter or
physical substitution is established.

I checked the combined first-return manifest at
`ac4c73274adb57603ab3a2616963272fefe04e42` before reading the comparison
and A's independent report and recorder proof. I used the resulting
mapping, A's `Recorder.lean` and my sealed `Reachable.lean`. This work
follows disclosure. It is a connected author derivation awaiting review.

## Exact diagnostic grant

There is one bare ring, a common initial clock and a singleton spectator.
All 24 slots, including site 0, continue to evolve. On each nonterminal
step, choose wait, first difference, second difference or both. Sample
at the current tick, then advance every slot once by the native wave.
The same four terminal choices end the experiment at the current tick
without advancing. A terminal wait is a tally. The recorded label is a
pair of bits with false in any unqueried position. The mode is also
recorded, so padding creates no ambiguity. The remaining impossible
labels have zero weight. The stipulation includes no loss or timeout.
Every finite decision tree over these choices is legal. It can depend
on the entire previous transcript and stop at different depths. Any
common cutoff restricts that result, for example to tick 6.

There is no action on a fresh input and no source removal, replacement,
clock insertion, separate register or other intervention. Reading a
difference calculates a parity of two slots. No disturbance from such
inspection and access to previous reports for feedback are explicit
mathematical grants. The native hardware supplies only the wave update.
The parity of a current and a previous slot at tick t is different from
a current write at t becoming available in the previous slot at t+1.

## Connection checked in Lean

The namespace is `Moving`. The files import the actual two first-stage
modules. No proof is replaced by an axiom or an executable Boolean test.

1. In `Connected.lean`, `follows` uses `RingRead.propagate` twice. Starting
   from indices 0 and 1, move both left one site per tick modulo 12.
   The pair at t+1 on the actual new state equals the pair at t.
   `cuts` computes indices (10,11), (9,10), (6,7) at ticks 2,3,6.
   `delivered` reduces the initial pair to X,Y on direct stock. On a
   general start the pair is X xor p11 and q1 xor Y.
2. A `Law` has a clock and a finite list of full states with rational
   weights. Duplicate atoms add by summation. `Sound` requires nonnegative
   weights and total mass at most one. `Reach seed` is generated from
   sound members of an independently supplied seed set and normalized
   positive selections. Subnormalized updates are also evaluated before
   any normalization. The coding works for an individual point, for a
   mixture or for histories under selection. No point preparation or
   random mixer is assumed available.
3. The interface uses masks on the four values at each clock. By
   `expand` each masked weight sums the indicated cells, and the constant
   mask gives total mass. `same_cells` derives B's complete profile equality
   at a common tick from just the four joint weights. The masks introduce
   no history coordinates. `Stock.lean` proves the converse `iff_cells`
   by extracting each cell from the single pooled terminal using B's
   `recover_terminal`. The converse uses this terminal grant explicitly.
4. `move` retains a row's weight only if the current pair produces the
   requested report. It propagates the full state. For mode u, report b
   and current cell z, the next cell weight is the old weight times the
   indicator of expose(u,z) = b. The general proof `pull` pulls the
   next mask back to this restriction and the clock advanced by one.
   `branch_cell` gives the cell formula. `partition` and `balance`
   account for every trial. `normal_event` proves correct rescaling,
   and `closed` uses the generating rule for reachable posteriors. No
   normalization occurs at zero. `menus` and `composition` follow from
   the unrestricted diagnostic choices. `coverage` follows from the
   fixed read map.
5. `difference_records` invokes `Joint.reachable_joint_records` with
   those concrete proofs. Its only comparison inputs are the two reach
   witnesses, common tick, equal cell weights and the chosen tree. It
   returns equality of the complete weighted tables and validity at
   each incoming mass. In particular, an observable branch probability
   and the joint weight of any later scored event survive together.
6. `follow` takes one microscopic start, executes each chosen mode,
   follows its label and advances by the bare wave. `direct` averages
   an arbitrary rational score of that trajectory over the original
   rows. This evaluator never works through posterior tables.
   `direct_step` partitions that sum by the first report. `unscale`
   recovers the contribution of a positive restriction from its normalized
   score, and `empty_score` proves that a null restriction contributes
   zero. Together these prove `Joint.Realizes` in `executes`.
   `actual_score` identifies the direct sum with evaluation against the
   table for every score. This includes complete individual transcript
   indicators. It tests composition of the stipulated diagnostic on
   the native field, without claiming that a nonloading reader exists.

## Explicit stock, restrictions and challenges

In `Selection.lean`, a tag (a,b,x) fixes initial p7, p9 and q0.
`load` imposes p11 and q1 through q10 zero. All other direct slots are
drawn jointly from auxiliary rows. `header` checks that the previous
slots at 7,9,11 at tick 2 contain the tag, that q10(2) is b xor x, and
that q9(3) is a xor b xor x. The latter becomes p9(4). `bare_cut`
constructs the common cut from the full stock under exactly two updates.
`exact_selection` proves list equality between filtering this cut on
its three previous slots and the named H block. `signalSeed` includes
these eight restrictions and their positive normalizations. It does
not supply an operation selecting them.

`Stock.lean` constructs the remaining ten bits by prepending each binary
choice in turn. Positions 0 and 1 supply p0 and q11, 2 through 7 supply
p1 through p6, and 8 and 9 supply p8 and p10. Together with the tag
these are the thirteen independent choices, each occupying its own free
slot. By construction each binary word occurs once, since distinct
prefix choices give disjoint lists and the recursion starts at the
single empty word. The assignment of distinct free slots and this
bijectivity argument are by inspection. Lean checks the list sizes,
weights, direct constraints, selection identities and the following
probabilities without enumerating 8,192 trajectories inside the kernel.

| Quantity | Incident mass | Conditional on H |
|---|---:|---:|
| Each H block of 1,024 rows | 1/8 | 1 |
| Each cell (x,0) and (x,1) in that block | 1/16 | 1/2 |
| Each cell with first bit different from x | 0 | 0 |
| Either reply y to a second-bit question | 1/16 | 1/2 |

The full cut has unit mass. The other seven blocks retain mass 7/8 when
one is singled out. After a positive second-bit selection the pair is
concentrated at (x,y), proved by `selected_pair`. Thus adaptive choices
can genuinely follow either branch in these comparisons.

`H_records` proves equality for any two tags sharing x and the same
auxiliary input list of mass 1/8. Both the weighted tables and the direct
trajectory scores agree, before and after normalization.
`fair_comparison` instantiates this with the explicit H000 and H100.
The event p7(2) = 1 has weights 0 and 1/8, and q9(3) = 1 also has
weights 0 and 1/8. Both conditional comparisons are 0 against 1.
The former is a microscopic distinction and the latter defeats the
claim if the extra write is observed. `lost_and_returned` additionally
checks q10(2) = 1 has weights 0 and 1/8 for H000 and H010.
H010 therefore contrasts under the write menu but **remains matched**
under moving differences alone. `retained` uses H001 for the positive
contrast within the latter menu. Its first-bit reply one has weight
1/8 against zero for H000.

## Physical boundary

The H comparison grants a diagnostic partition and compares from a
fresh cut without an accessible copy of the old label. A retained label
or a reference storing the first tag bit already distinguishes H000
and H100. An
observer with that memory has a different joint input. On the single
unpartitioned direct law there is no demonstrated choice of two such
preparations. Inferring an accessible filter from a list restriction
would beg the physical question. The implementation would need to act
on the signal, account for every failed trial and show that loading,
waste and any later contacts preserve the update used here. The result
does not address the precursor selector, unrestricted individual writes,
active feedback hardware, or simultaneous disjoint delivery. It bounds
no amount of removable history outside the stated observable menu.

## Reproduction and corrections

Use Lean 4.33.0 and Python 3. From this directory, with the Lean binary
on PATH or its full filename in LEAN, run the following command. Replace
the argument with the directory containing the sealed `independent` tree.

```sh
python3 -B replay.py /path/to/operational-equivalence | diff -u axioms.txt -
```

The replay verifies both original source digests, copies only the five
Lean files into a new private temporary directory and builds one module
at a time with `-j1` and a 32-second limit per module. A fresh run
completed. The inventory contains only propext, Classical.choice and
Quot.sound for the printed declarations. No Mathlib or cached project
build is required.

Early drafts tried rational library lemmas missing from Std and relied
on reduction of tagged conditionals and rational arithmetic. Explicit
cancellation, typed conditions and checked arithmetic proofs resolved
those failures. The header proof was shortened by factoring the
intermediate tick-one and tick-two equations. No original input,
diagnostic criterion or first-stage report was edited.
