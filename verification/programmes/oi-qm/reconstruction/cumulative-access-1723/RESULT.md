# When can retained observations control a later action?

**Goal link (§A.47).** [#1723](https://github.com/amaybaum/incompleteness/issues/1723) under [#914](https://github.com/amaybaum/incompleteness/issues/914) · [Approved scope](PLAN.md) · [Plan review](PLAN-REVIEW.md) · [Freeze](https://github.com/amaybaum/incompleteness/issues/1723#issuecomment-7690145607) · [Lean evidence](BUILD.md)

**Finding.** In the tested rounded dynamics, a command to reproduce either of two stored values in an exact common output pattern requires an earlier interaction. At every place and time where the two prescribed answers differ, some input to that update must already have responded to the command differently on different data. The rule imposes this condition even with arbitrarily many copies and helpers in the initial fields. A prepared cubic example meets the lower bound in **two updates**. Both values survive the first.

**Limit.** This is a restriction on how the update writes a specified physical effect. An analyst with access to the right distributed values can calculate the answer earlier. A change of output convention can defeat the exclusion, and another allowed helper can defeat an apparent delay in a separate reversible model. The exploration leaves a fundamental restriction on cumulative accessibility **unresolved**.

## The decisive comparison

Choose two values $A,B$ and a request $k$. Return $A$ for $k=0$, $B$ for $k=1$. One rule must work on all admitted starts. No failures are dropped. For a bit, the three data pairs below already force the obstruction at any coordinate at which the two fixed answer patterns differ. Write $r,s$ for their distinct residues at that coordinate.

| Stored pair | Request 0 | Request 1 | Required change |
|---|---|---|---|
| 00 | $r$ | $r$ | $0$ |
| 10 | $s$ | $r$ | $r-s$ |
| 01 | $r$ | $s$ | $s-r$ |

**Derived within the rounded model.** The [specified rule](https://github.com/amaybaum/incompleteness/blob/08bbaf524039651189aa6ffeab15db3f3172fbf3/verification/programmes/oi-qm/reconstruction/exterior-distinction-914-20261213/RESULT.md#L12-L28) writes $G(S)-p$ modulo 65536 in centred form. Here $G(S)=\lfloor(S+1)/3\rfloor$, $S$ is the sum of six incoming centred currents and $p$ is the previous value at the output site. Switching the request changes the output by one of two consecutive residues starting at

$$
\left\lfloor (S_1-S_0)/3\right\rfloor-(p_1-p_0).
$$

If this starting residue stays fixed across the three backgrounds, the table is impossible. Zero and both opposite changes cannot fit into one pair of consecutive residues. Thus the starting residue itself must change. In particular some incoming current must have a changing integer displacement, or the lag must have a changing displacement modulo 65536. Mere possible causal contact does not certify this.

**Additional premises.** On both starting slices, each signal separately is either independent of the request or independent of the data. A signal can depend on the entire data pair, including previously computed summaries. The request can have multiple copies. Use the same fixed sites and positive times on every start, with one exact pattern per answer independent of which value was requested. Other effects outside those coordinates are free.

Under those conditions the varying input must be an actual current produced **after** the start, at a neighbouring site one tick earlier or at the output site two ticks earlier. Consequently a distinguishing coordinate at the first update is **incompatible** with exact selection. A distributed sequence of fixed pulses, including prescribed silence, has to pass the same test at every differing coordinate. It may use different earlier inputs for different coordinates. This result also applies to larger alphabets by selecting any two symbols. See [the necessity proof](S2.md) and [Lean](L2.lean), namespace `L2First`.

### Sharpness, and why the lag matters

For [one separated cubic family](S5.md), vary all eight triples independently. Start with blank lag, $-A$ at the origin, three copies of $B$ at specified diagonals and signed copies of $k$ two sites away along each axis. All other cells are blank.

| Time | Retained information | Response |
|---|---|---|
| Start | Each occupied site carries only one input. | No request-dependent data have been computed. |
| Tick 1 | The previous slice retains both marks and the command. | Opposite axial currents sum to $k(B-A)$ per pair. The origin current is zero. |
| Tick 2 | The update uses all three pairs and the origin lag. | The origin itself writes $A+k(B-A)$, the requested bit. |

At tick 1 the two starts $(1,0,0)$ and $(0,0,0)$ agree on the **entire current field** and on the request. Even arbitrary processing of that field fails on this stock. With the lag available, the sum of one opposite pair minus the origin lag already gives the answer. This is a mathematical identity. A physical operation implementing that calculation at tick 1 has yet to be supplied. The second update implements the effect by its own rule.

The unique centred one-step predecessor already has each mark in the same site's lag with reversed sign. A two-slot holder gains no new distinction across that preceding step. The example tests the use of prepared records. It supplies neither native acquisition nor a matched comparison of an early and a late physical request. The sharpness claim combines the general kernel obstruction with the kernel identities for these starts by direct specialization, explained here and in the branch reports. It concerns the earliest attainable exact current effect in this class. It gives no guarantee that every stock can attain it.

## Which assumptions did real work?

All six branches started independently. The [initial findings and selection](https://github.com/amaybaum/incompleteness/pull/1938#issuecomment-7690607276) left **L2 and L5** as the two active leads. L2 had an update-specific obstruction sensitive to encoding. In L5 an actual helper defeated an actuator restriction. This suggested asking for both a necessary precursor and a matching attainable response under the same rounded update. The follow-ups share the definitions in [L2.lean](L2.lean) and preserve both original models. L4 checks the arithmetic of a different question about the same rule.

| Initial branch | Kernel result in the stated class | What changes the conclusion |
|---|---|---|
| [L1 · common feedback](L1.md) | For each $n\ge1$, a task on $2n+2$ acquired marks is feasible on every proper subset and fails on the full set with reversible two-bit gates and even auxiliary rows. | A row records one wire across starts. One odd helper row or one use of a suitable non-affine reversible gate suffices. Feedback here is ordinary circuit control. |
| [L2 · changing partitions](L2.md) | At a site with fixed integer sum displacement and fixed modular lag displacement, exact selection with separate injective codes requires $\lvert A\rvert+\lvert B\rvert\le3$ for the two nonempty finite alphabets. | Modular displacement alone on data-bearing sites permits two three-symbol alphabets. On another stock a parity test reads a bit after one update if 0 and 2 can both mean zero. The stock contains a precomputed XOR. |
| [L3 · mobile recovery](L3.md) | For the full two-slot ternary wave, a weighted path and cycle criterion decides exact recovery of a reading or a contrast along a common characteristic, even per attained branch of a finite adaptive sampling tree. | On an eight-site ring four later readings recover agreement while both individual values remain ambiguous. Further visits compatible with the same speed recover both. The sampling assumption is passive. |
| [L4 · distributed interaction](L4.md) | With additive matching of four starts on both slices, the local test for departure from superposition has exactly eight possible nonzero residues and zero. A later departure needs a path of actual departures. | Later inputs can cancel the effect. An equality code using opposite points of the residue circle can work even with zero mixed difference. |
| [L5 · acquisition to action](L5.md) | A reversible Boolean system stores both facts. Moving command release from cut 2 to 3 delays the earliest exact prescribed actuator response from tick 4 to 5 across the allowed feedback laws. | A helper in the same tick-4 run for release 3 already writes the answer. A pair of actuator values also encodes the answer by parity. Release 4 still succeeds by 5. |
| [L6 · comparison and reuse](L6.md) | With full support, one XOR contact and arbitrary local permutations, applying $D$ to a work register conditional on a mark and restoring every helper is possible exactly when $D^2=1$. | For a three-cycle, one blank helper allowed to retain the mark suffices. Every success with that stock admits reversible recoding preserving later permutation choices. Two contacts allow restoration with the original carrier answer returned. |

The branch reports specify the typed statements, paper bridges, admissible preparations, scopes and removal tests. The novelty comparison is against the cited OI results. There is no claim of priority over all literature. The six models do not form a single physical experiment.

## Physical interpretation and stopping decision

* **Acquisition and retention.** Observation by ordinary matter is an empirical starting point. L1 and L5 check actual copying or loading inside supplied reversible systems. In the rounded example the records are supplied, and both survive in a dynamically used slot. The previous-slice distinction matters even when all current sites are pooled.
* **Combination and use.** L3 settles what a transcript determines, subject to its support. L2 and L5 ask what an evolution actually writes. L4 limits how a mixed effect can originate and survive. L6 separates an action that leaves a usable mark from one that also restores every helper. These distinctions survive without stipulating a memory capacity or a cost per observation.
* **Classical control.** All displayed restrictions occur in classical models. L6 gives a matched reversible implementation. No quantum-specific separation was established. A Bell or no-signalling claim under [#1060](https://github.com/amaybaum/incompleteness/issues/1060) would need its own hypotheses. The accepted #1934 and #1937 benchmarks do not supply them here. Wolpert's quantifier distinction motivates asking for one common procedure. It gives no particular gate set, physical output or disallowed history.
* **Unresolved physical dependency.** One must justify which effects a later physical system actually treats as equivalent. This includes timing, mobile or external storage, cooperation, alternative readers and returning signals. A change of description under [#1602](https://github.com/amaybaum/incompleteness/issues/1602) or scale under [#1838](https://github.com/amaybaum/incompleteness/issues/1838) must track both the attainable starts and the downstream action. [#1062](https://github.com/amaybaum/incompleteness/issues/1062) still needs a physical source of the observer, its operations and their continuity.
* **Conjecture only.** A useful restriction might survive multiple acceptable encodings if the subsequent dynamics itself forces every successful response to share some distinguishing physical effect. None of the models establishes that necessity for embedded observers. The helper, parity and return controls are tests any such conjecture must pass.

**Stop.** The conditional precursor and its attainment answer the selected mathematical question. A universal restriction on all ways to use acquired facts, any permanent hidden sector and a derivation of quantum structure remain open. No new OI premise or physical realization follows. Preserve the OI-superset target. Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Scientific acceptance and preservation on main remain separate owner decisions.
