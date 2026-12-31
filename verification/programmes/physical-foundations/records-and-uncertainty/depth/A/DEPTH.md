# A. What a passive copy changes

Research record for #2151. I read the common protocol, the #2150 excerpts specified there, all three independent accounts and the coordinator's selection, initial hypothesis, pretest and two-copy notes. This is development after comparison. The writing model and the distinction between retained physical records and a free passive history belong to the common depth test. The three-carrier proof, two-carrier boundary and counts below extend A's independent account. No claim of external priority.

## 1. Findings

* **Free histories.** Three working carriers decide the preparation question for *any* inverse-closed family of permutations on ordered pairs of four letters. If some public output depends on a hidden input, either every gate respects simultaneous hidden complementation or some complete carrier becomes exactly known on a positive-probability branch. The obstruction in the protected case is then at most a common orientation once relative tests are available. The theorem on three carriers is formalized in [Passive.lean](Passive.lean). I give the probability, compilation and counting arguments separately.
* **Physical records.** The coordinator's two contacts support reversible exchange, intentional writing and repeated use. A free copy of just **one exterior observation** destroys the proposed limit in three contacts. Replacing it by a physical copy leaves two hidden outputs changed after the reverse experiment. These formulas and persistence over arbitrary schedules are proved in [Records.lean](Records.lean). They show the precise difference in the controls. The coordinator's separate all-equipment argument is needed for the physical upper bound.
* **Correction and strengthening.** A's initial homogeneous-profile argument used a separate pair of auxiliaries. One auxiliary suffices, and the trial uses at most two tests with reversal. Two working carriers alone are insufficient for some tables, including tables with true write and copy ports. The counts classify exposure of **some** known letter. They do not classify ability to force every requested value or count how many tables implement memory.

## 2. Two record conventions on identical material

A letter is a pair of bits `(q,p)`. Write + for XOR. Fix the ports before testing stability. The contacts on distinct ordered slots are

```
H   (a,u),(b,v)  →  (u,a),(b,v)          write port 1
C   (a,u),(b,v)  →  (a,u+v),(b+a,v)      write port 2
```

The second slot of H is a spectator. Either orientation is available. Supply arbitrary known q, including donors and blanks, with all p independently fair. The model grants a chosen finite schedule, clock, work for contacts and routing, and enough slots. An announced conflict order serializes overlapping commands. Disjoint commands commute. There is no additional simultaneous gate. All displaced outputs remain. No formation of clocks, readers or blank stock is derived. The examples in this section use fixed schedules and need no mid-run selector.

**What lasts.** The q digit at a site survives every contact outside its designated write port and hence every finite sequence avoiding that port at this site. Any number of records, in particular records of both participants, have the same property simultaneously. A change of p under a read is allowed. The word C₁₂ C₂₁ C₁₂ swaps the two *whole* letters. Put either supplied q value into an arbitrary occupied slot in three contacts, retaining the original letter at the donor. This needs no inspection of the displaced q. It also permits routing by adjacent exchanges if required, charging three contacts for each transposition and counting both sites as written. A 1 donor toggles a known target q by one C. Against two blank readers a source `(a,u)` ends as `(a,u+v+w)`, while the readers end as `(a,v),(a,w)`. The two controls are actual contacts, and both stored values can control later contacts. These operations have zero failure and require one donor for the exchange, or two blanks for the two uses. Every primitive is an involution. Reversing an entire word restores every participating letter, including any notes made in the part reversed.

**What a free log buys.** If the target itself can be read freely, applying H once suffices. Its current letter is `(u,a)`, entirely known given observed u and supplied a. A second H restores the original while the log persists. With no contact u was fair, so one contact is minimal. An arbitrary desired letter can be obtained conditionally by supplying its second bit as a and accepting the corresponding u, with probability 1/2.

For a stronger attack, precommit to target s and never expose its q to the log. Take one exterior blank t. Read the states in time order.

```
                           s              t
start                    (a,u)          (0,v)
H_s                      (u,a)          (0,v)
C_st                     (u,a+v)        (u,v)       save only exterior q_t = u
C_st                     (u,a)          (0,v)
H_s   optional           (a,u)          (0,v)
```

After three contacts the terminal target is known with certainty from one saved bit. The last contact gives full restoration. A nonzero old meter bit is harmless if known and subtracted. These are fixed words, with no inference of u from a hidden clock. If the schedule stores that one intermediate reading in a later branch label the same issue arises. A schedule selected in advance independently of the hidden state carries no such bit.

Three contacts are minimal with a fixed exterior-only log, independent fair p and supplied q. Here is the lower bound, allowing extra sites and arbitrary passive exterior q observations. Fix a transcript branch and its independently chosen coins, so we can inspect its fixed word. An H acting elsewhere leaves s untouched even if s is the spectator. If neither contact touches s, its hidden input remains independent of the transcript.

* If only the final contact touches s, its original p remains independent and unresolved. H puts it on the inaccessible q. C leaves it or adds a meter p without revealing it in any exterior q.
* If only the first contact touches s, H hides the old p on s itself. In C with s as source, its own independent p masks the update even given the exterior. With s as destination, the exterior source receives the sum of the two independent signs, which remains independent of the target p. Further exterior-only actions cannot expose that p.
* If both touch s, two C contacts leave the hidden vector uniformly distributed independently of the supplied visible data. Two H contacts undo each other. A C followed by H on s leaves a fair digit at s. For H followed by C with s as destination the unknown moved q stays unexposed. With s as source its q may be learned but the independent meter p enters its hidden bit.

These claims are branch-wise. Later selection of a target previously exposed to a free read changes the minimality question.

**What a physical copy costs.** Replace the saved bit by a third letter r with q initially zero. Use C from the meter to r and leave r outside the subsequent inverse of the original test. Direct evaluation gives

```
H_s C_st C_tr C_st H_s
(a,u),(0,v),(0,w)  →  (a+w,u),(0,v+w),(u,w).
```

Only the meter's **public** value is restored. I initially expected the whole meter back. Checking the identity in Lean caught the residual w in its hidden bit. With the restored visible meter and exterior record u, w is still fair, so the *old* sign is readable and the present complete target is uncertain. The shorter physical word H_s C_sr H_s gives the same s,r outputs without a meter. A complete inverse including the copy itself restores everything, losing the record. The diagnostic concerns these words only. One cannot infer that every sophisticated circuit fails from this example alone.

## 3. How much conservation explains

Both gates preserve the two-site charge `Q((a,u),(b,v))=au+bv`. For the visible write `(a,b) ↦ (a,a+b)`, assume the hidden update `(u',v')=f(u,v)` is independent of a,b. Two substitutions give `v'=v` and `u'+v'=u`. Hence the reciprocal update is forced, even without assuming f linear or bijective. The lane separation here concerns C. H explicitly exchanges lanes.

Without that independence, conservation leaves many choices. In the visible row 00 all 24 hidden permutations work. In each other row the two charge classes, each of size two, must go to the corresponding classes, giving four choices. Thus 1,536 tables conserve charge. An involution may use any of ten involutions on row 00, four charge-preserving maps on row 01, and four maps on row 10 with row 11 then fixed by reversal. This gives 160. Requiring unchanged second p leaves four choices in each of the first two rows and forces the reciprocal update on the last two, leaving 16.

A counterexample within these 16 is

```
D   (a,u),(b,v)  →  (a,u+av),(a+b,v).
```

It is involutive and conserves Q since a²=a. Its visible controls and record ports are identical to C. From `(0,u),(0,v)` apply H on the first and then D. The final exterior q is u. On the exterior-zero branch, of probability 1/2, the first letter is **exactly (0,0)**. No saved intermediate reading or unavailable apparatus is involved. Thus charge conservation alone, even with repeatable writes, fails as an explanation of the reciprocal disturbance. The model still chooses its interactions.

## 4. Classification with a complete passive history

This section switches to arbitrary ordered pair permutations, allowing contacts on any two distinct slots in either orientation. A passive log retains all original and later public bits and decisions during reversal without affecting the system under test. This is a strictly stronger permission than the material copies above. A *profile* q consists of the two visible input bits. The four hidden pairs at fixed q form its fibre. Supply any chosen initial visible triple, with full support on all eight hidden assignments. On larger stocks require full support on every finite group of participating hidden bits, given all initial public controls and side information. For fairness and numerical bounds use independent fair signs. In particular a required visible bit is available, though its microscopic letter is unknown.

A contact is **autonomous on public bits** if each input fibre goes to one output fibre. It is **equivariant** if it commutes with T, the simultaneous complement of the two hidden bits. A profile *splits* if some contact gives different visible output profiles there. A successful experiment produces some known complete letter at its chosen output cut, with positive probability. Which slot and which value can be disclosed in the transcript. The question is whether all branches of all finite protocols fail to do so.

### The theorem

There is no successful experiment precisely when all tables are autonomous or all are equivariant. Three carriers suffice for necessity. In either protected case every selected hidden bit is exactly fair on every positive-probability branch under the fair start law, for arbitrary finite or growing stock. Success in the other cases need only be conditional. Full support alone gives the exact distinction between possible and impossible success. Without fairness it need not give any uniform bound against approximation.

**Sufficiency.** For autonomous tables the mapping of profiles is a permutation and the hidden map within each profile is a permutation. Joint uniformity conditional on the public history follows by induction. For equivariant tables complement all signs of the entire apparatus, including fresh supply. The same word with the same decisions then gives identical public history and opposite hidden values at each site. Pairing starts of equal weight gives fairness. Both arguments fix independent coins and include pooling, later access to every piece of waste, timings determined by the schedule, fresh stock, rejection and branch-dependent output selection. Every finite tree is covered. No independent readout of hidden variables via time or nonarrival is assumed. Fairness applies also to a fixed initial sign. Equivariance does not conceal a measured relative sign.

**Compiling the passive proof.** A permutation g of the sixteen possible ordered inputs has finite order m. Repetition on that same ordered pair while all else is held still implements its inverse in m−1 applications. During this word every extra reading can be retained or ignored. Adjoin inverse tables to the family. The two classification properties are unchanged under this extension. A gate-induced split by an inverse can be tested and undone for at most the same m primitive uses. Reordering the three slots in the proof merely renames wires. Track the permutation of names, address subsequent contacts accordingly, and reinterpret the chosen terminal site. This costs no physical exchange. The full log already exposes every q. A known earlier letter can be delivered again by restoring the whole word while keeping the record.

**Observation classes.** On three carriers relate complete starts if every finite word gives identical complete visible histories. Equality of all such histories is stable under a common next action or renaming. For one actual start there are only eight possible starts of that initial profile. For each distinguishable candidate pick a word separating it and return to the start by the inverse word before the next test. The concatenation separates every distinguishable candidate. For a predesigned experiment one fixes a proposed start and accepts only its supported history. Thus no successful experiment implies that for each start and each slot there is an indistinguishable start differing at that slot. The same argument applies to two sites. Fixed words suffice. Along a given branch of a decision tree, every consistent start reproduces that branch upon replay of its actual actions with the same coins.

### Why a third site suffices

1. At any split, group the four hidden inputs by observed output profile. An observation cell fixing either input bit gives a known carrier by reversal. Every nonempty cell must therefore project onto both values of each hidden bit. The only possible split is the two parity classes. The images of either class must have complementary hidden pairs too, lest a terminal output bit already be fixed. A split is now a parity measurement that can be undone.
2. If some mixed profile 01 or 10 splits, compare any unlike visible bits by ordering them accordingly. Compare any equal-profile pair via two restored comparisons to a third site with opposite visible bit. The hidden value of the third need never be known.
3. Otherwise an active gate must split on both 00 and 11. A pair permutation cannot have exactly one split profile. The unsplit profiles would already occupy three entire output fibres. If the inverse is included and neither mixed profile splits anywhere, the two split profiles must map across the two homogeneous profiles. More generally, some output of the 00 split contains a visible 1. For a mixed pair x,y with visible bits 0,1, let a single auxiliary z with visible bit 0 meet **x itself**. On one parity branch a participant leaves with visible 1. On that branch this participant's sign equals the old sign of x plus a known constant, by the complementary-image property. Compare it to y using the 11 split and undo both tests in reverse order. These two observations determine the original mixed parity. The selected first branch has probability 1/2 independently of the target signs. Reversal restores x,y,z. A failed crossing costs at most the same budget and leaves the targets intact.
4. Fix any contact g and input X where g(TX) differs from T(gX). Condition on the input parity by the applicable preceding procedure and restore the participants. The two possible inputs are X and TX. Different visible images identify which, and identical visible images with noncomplementary hidden pairs fix at least one output sign. Either gives the forbidden known carrier. Hence g must commute with T at every input.

Let M be the maximum order of an original gate. The last noncommuting contact can be taken among the original generators, since a commuting map has a commuting inverse. The explicit attacks need at most 2M+1 contact ticks, plus free recording. A defective split directly exposes a letter with probability at least 1/4. Otherwise the requested parity has probability 1/2, with at worst a further factor 1/2 for the crossing. The lower bound 1/4 is on the **event of obtaining some known letter**, including any subdivisions from extra readings. It is not a bound for every requested letter, every transcript or arbitrary supplied visible profiles. Disjoint fresh blocks give failure probability at most `(3/4)^r` in r attempts at this task. There is no assertion that a finite number guarantees a chosen letter. In the crossing procedure fresh auxiliaries alone reduce the crossing failure to `2^(-r)` for a fixed pair. Consequently the hidden obstruction in the protected active class does not amount to inaccessible relative signs given this access to stock.

## 5. Exactly which pairs require more than two carriers?

On just two slots let D be the set of profiles on which every hidden assignment gives the same continuation history as every other one. Let A be its complement among the four profiles. D is invariant under the exchange of the two wire names. With both orientations this exchange is a relabeling of every protocol. The eight possible D are the unions of the three orbits `{00}, {01,10}, {11}`.

Suppose no complete carrier can be learned on two slots. By the observation-class argument each indistinguishability class must project onto both signs of each slot. Within one visible profile that gives either the entire hidden fibre or two complement pairs. Every gate permutes observation classes bijectively, since it and its inverse preserve indistinguishability. Therefore on D a gate permutes whole visible fibres with arbitrary hidden bijections and on A it permutes complement pairs with either orientation. Conversely, if any such decomposition exists for every gate with the **same D**, no separation of the signs within these classes is possible. D may be larger in the actual observational quotient than in a proposed decomposition.

An explicit sharp example uses these two involutions, writing only at port 2.

```
W₀  (a,u),(b,v) → (a,u),(b+1+a,v)
J₀  if a=0       → (a,u),(b+u+v,v)
    if a=1,b=0   → (a,u),(b,v)
    if a=1,b=1   → (a,u),(b,v+u)
```

W₀ copies a into a visible 1, and a visible 0 donor toggles either value. The source is a lasting record. On two slots profile 11 is closed with no visible distinction. All other profiles stay together and respect common complementation. On three slots initialise a target pair to visible 11 and an auxiliary to 0. Use J₀ from the auxiliary to each target, reversing each probe by repetition and keeping the observations. The two relative signs give the parity of the target pair. J₀ on that pair writes the known parity into the hidden sign of the second target, whose visible bit stays 1. Five contacts and one auxiliary therefore give a known letter with certainty. The error for a *specified* value of that hidden sign is still 1/2 without conditioning or additional operations. This example exhibits why the 3-site criterion cannot simply be attributed to two slots.

### Counts and independent reconstruction

For a swap-stable subset S of n profiles, let U(S), E(S), I(S) count a single table restricted to these profiles, mapping them into themselves and respectively autonomous, equivariant or both. Then

```
U(S) = n! 24^n,      E(S) = (2n)! 4^n,      I(S) = n! 8^n.
```

There are n visible fibres, each admitting 24 permutations. There are 2n complement pairs, each with two orientations. Inside one fibre an equivariant permutation admits `2!·2²=8` choices. In the variant with the first visible bit fixed in both tables, multiply the corresponding counts on the two first-bit rows separately. Keep the **same** swap-stability condition on D since either contact order remains available.

Let P(S) count ordered equivariant pairs on S with no wholly indistinguishable profile there. Decompose by the exact maximal D within S. The dead part of an equivariant pair must be both autonomous and equivariant. For all ordered pairs on the full profile set V this gives the following recursion and totals, with all subsets in the sums swap-stable.

```
P(∅) = 1
P(S) = E(S)^2 − sum over nonempty D ⊆ S of I(D)^2 P(S∖D)
protected on two     = sum over D ⊆ V of U(D)^2 P(V∖D)
protected on three   = U(V)^2 + E(V)^2 − I(V)^2
```

For an independent count ignore maximality and take the union of the eight proposed decompositions. In each of 255 nonempty intersections, partition profiles by their membership vector in the proposed dead sets. Gates preserve each vector. A group belonging to all sets contributes U, a group belonging to none contributes E, and any mixed-membership group contributes I. Multiply the group counts, square for two ordered tables and apply inclusion-exclusion. Both computations agree.

|Labelled ordered table pairs|Minimum two working slots|Minimum three working slots|No finite stock succeeds|
|---|---:|---:|---:|
|All `(16!)²`|437763136697222617123258368|2499670966272|169935749775360|
|Both fix first visible, `(8!)⁴`|2642906502095962112|8589934592|1782679863296|

No one-slot attack exists with a pair contact requiring distinct partners and unknown initial p. The headings count the minimum number of slots **for some initial choice of visible bits and some positive branch**, with log capacity external. The second line imposes a specified nonwriting port. It makes no additional assumption about which tables allow setting or copying arbitrary bits.

## 6. Formal boundary and replay

Run from this directory with unmodified Lean 4.33.0 and Python 3.10 or later. A local serial replay used approximately 1.34, 0.98 and 0.14 CPU seconds for the three checks, respectively.

```sh
lean -j1 Passive.lean
lean -j1 Records.lean
python3 -B audit.py | diff -u audit.txt -
```

* [Passive.lean](Passive.lean) proves `classification`. Its quantifiers range over every inverse-closed family, every finite word built from its gates and wire renamings on three carriers, and every complete start. `NoKnown` says another start exists with exactly the same full passive history and a different final first carrier. The theorem is an equivalence with autonomy of every gate or simultaneous-flip equivariance of every gate. `collect` constructs a finite discriminator against a finite list. `hidden_of_noKnown` applies it and uncomputes. `active_forces_flip` uses the indistinguishability relation, and `commutes_on_sharp` transports ambiguity at the **output** back through an inverse. The formal crossing chooses one suitable hidden input existentially. The positive-probability experiment above explains why this does not require a chosen hidden supply. The statement does not formalize probability, adaptive compilation, arbitrary stock size, reducing the original two generators to inverse closure, physical log production, all table counts or resource estimates.
* [Records.lean](Records.lean) proves gate and word identities including `persistent`, `reverse_restores`, `free_exterior`, `physical_exterior`, `unique_reciprocal` and `D_fails`. The arbitrary-index schedule proof uses distinct ordered slots and the stated write ports. The few-contact examples are explicit evaluations on the same primitive maps. Only the deterministic equations are formalized here. The general conditional bound for the writer model is a different question.
* Printed axioms use only the standard `propext`, `Classical.choice`, `Quot.sound` or subsets. `Passive.classification` uses all three. `Records.persistent` uses `propext` and `Records.reverse_restores` uses `propext` and `Quot.sound`. The printed local equations in Records are axiom free.
* [audit.py](audit.py) and [audit.txt](audit.txt) use exact finite arithmetic. Of the 256 visible maps at a single profile, 16 avoid immediate exposure of an *input* bit by the visible output and reversal. All 65,536 combinations of those rows give 24, 288, 768 and 1,440 capacity-compatible signatures with respectively 0, 2, 3 and 4 split rows. They check the crossing condition for both possible target signs. The script carries out both counting methods above, refines observation classes to closure on 16 and 64 states of the sharp example, checks all 1,536 charge-preserving writes, and enumerates all 340 word and visible-profile choices through length three on two sites for the exterior log. Of these, 24 admit exposure and all have length three. Unfiltered ordered table pairs are handled symbolically, without a sampled extrapolation.

## 7. Scope for the next test

A freely remembered observation and the observable value of a material record throughout one schedule are distinct permissions. The proof of the passive exclusion uses the former during a full restoration. A future test should specify a physical selector including its clock, every stored branch and how the branch can control a later contact without providing another free observation. The first diagnostic is the single exterior bit in §2. Does it remain available after the two original carriers are returned? The answer cannot be inferred solely from stability of each q record on nonwrite ports. This work does not decide whether an autonomous law supplies the selector or the charged material, and does not derive a general physical uncertainty principle.
