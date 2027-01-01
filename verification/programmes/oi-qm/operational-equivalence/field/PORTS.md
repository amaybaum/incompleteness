# What can reach a receiver?

[Prospective control](https://github.com/amaybaum/incompleteness/pull/2163#issuecomment-8277455851) for #2162. What can influence a device and what it can store are separate questions.

## Exact boundary theorem

Write $u_t(i)$ for the current and $p_t(i)=u_{t-1}(i)$ for the previous value. With binary addition the rule is

$$u_{t+1}(i)+u_{t-1}(i)=u_t(i-1)+u_t(i+1).$$

A ring lifts periodically to the integers. Any adjacent time slices extend uniquely in both time directions by this equation. Mathematical inversion grants no executable reversal.

At fixed site j compare the following joint descriptions. Include total mass and all installed public tags, references, timing and controller state in the same law.

* **F0** takes the local pair.
* **F+** refines each pair by $z=q_{j-1}+q_{j+1}$, the net physical input. The next pair is $(z+p_j,q_j)$. Given the current pair, the next pair determines z. This split is both necessary and sufficient when the present pair can be retained as a branch and the next pair inspected. Without that log, agreement of the next marginal is a weaker test.
* **F1** takes the pair and the sums $q_{j-k}+q_{j+k},p_{j-k}+p_{j+k}$ for distances k before the antipode. These are simultaneous spatial coordinates specified independently of future predictions. Their physical acquisition is an additional duty.

**Sufficiency.** For the current and previous mirror sums $S_k,P_k$, the next pair of sums is $(S_{k-1}+S_{k+1}+P_k,S_k)$. At zero and the antipode sums vanish by duplication. The central pair uses $S_1$. Thus F1 closes.

Even grant an arbitrary memory which reads the central pair and net input and applies spatially distributed additive changes to both slots after each step. Matched inputs and memory generate the same memory update and the same kick everywhere. Induct. This allows clocks, cooperating processors, tapes, common seeds and arbitrary finite feedback. It excludes sensing each flank separately or reading a hidden reference correlated differently with the input. The theorem for this enlarged class is an upper bound on what one-port readers can learn. It supplies no new hardware.

For equal joint F1 and memory laws, couple the common mass in each cell by pairing the two conditional microscopic laws. Equal readings produce the same branch, next cell and memory on each paired trial. Sum over cells, including failure. Empty cells contribute zero. This yields the one-step mechanism for menus and terminal tests using those records. A distinct physical input outside the port requires another comparison. This distributional argument is on paper. The pointwise dynamics and unlimited finite feedback induction are checked in Lean.

**Necessity given a full passive trace.** For all natural k,

$$u_{t+k}(j)+u_{t-k}(j)=u_t(j+k)+u_t(j-k).$$

Distances zero and one give cancellation and the rule. Both sides, as sequences in k, satisfy the same second-order recurrence with time-neighbour sum as coefficient. Induct. On an even ring of size $2h$, distance h gives a cancelling right side, so $2h$ is a period of every passive trace. It need not be the least one. Any $2h$ consecutive currents now determine all mirror sums including the previous ones. Conversely F1 determines the passive central trace by closure. The descriptions are interchangeable **if the trace can be retained**. This requires full joint laws. Single-time probabilities can miss every relevant correlation.

**Enlargement.** Given two adjacent full passive traces, the stencil solves for each next outer trace. Iteration determines every site. This works for any periodic data and on the line for entire two-sided trajectories. On even rings two adjacent length-$2h$ current windows suffice. Thus on this enlarged interface any description sufficient for all joint log events of the free ring must distinguish every cut-state distribution, since a deterministic inverse recovers the cut from the logs. Earlier histories leading to the same cut could still be forgotten. No infinite line can be inferred from the finite ring argument.

## Finite application

Use #2161's stock. At tick 0 take independent fair $X=q_0,Y=p_0$, fix $p_{11},q_1,\dots,q_{10}$ at zero, and take the remaining eleven auxiliary bits independently fair. This is a count of support points and induced laws. External conditioning does not prove controllability.

Choose j = 9 and tick 3. Unmarked quantities on the right are at launch. Direct substitution gives

$$q_9(3)=X+p_7+p_9,\qquad p_9(3)=q_{11}+p_8+p_{10},\qquad z(3)=Y+p_6.$$

These are independent fair bits. Each F0 value splits into both z values, 1,024 starts per refined cell. The zero start and the start changing only Y agree on F0, yet the next current is zero versus one. On the equiprobable z subensembles the event $q_9(4)\ne p_9(3)$ has conditional probabilities 0 and 1 with unconditional mass 1/2. The ring uses the missing bit as the *combined* input to the receiving site. An independent early record of it is another matter.

| Data | Classes | Minimum extra binary coordinates beyond F0 |
|---|---:|---:|
| Present pair | 4 | 0 |
| Pair and next pair | 8 | 1 |
| F1 or complete one-site trace | 256 | 6 |
| Two adjacent complete traces | 8,192 | 11 |

At launch the independent one-site coordinates are

$$p_9,\quad p_8+p_{10},\ p_7,\ p_6+Y,\ p_5+p_1,\ p_4+p_2,\quad q_{11},\ X.$$

All remaining sums are fixed. These eight independent binary rows on thirteen independent bits give uniform fibres of size 32. Periodic closure gives the same partition at tick 3. F0 is two independent combinations. A fixed-length code refining a pair to its 64 cells needs six more bits. Six suffice by basis completion. The same argument gives eleven for the two-site stream. These costs are per realized start with unrestricted lossless binary encoding. For unrestricted mixtures, a law on 256 classes needs the joint weights. Eight individual means do not suffice.

A nontrivial witness is the zero start and the start with just $Y=p_6=1$. All one-port responses above coincide, even with feedback. Flipping X alone provides a third, separated case. Under fair stock the two conditional laws given Y give identical site-9 traces by pairing via the $p_6$ toggle. A retained reference containing $p_6$ defeats the pairing because $z+p_6=Y$. This requires actual joint access to z and the reference.

A clocked logger at site 9 can recover $X=q_9(3)+q_9(9)$. In contrast, every instantaneous pair there is independent of both initial labels on this stock. With sites 8 and 9 plus a log, $q_9(3)+p_8(3)=X$ and $q_9(4)+p_8(4)=Y$. These follow by shifting $D_i=q_i+p_{i-1}$ left by one each tick. They survive changes at the source from tick 2 through these early receptions by distance. The later tick-9 and full-period claims concern passive propagation only. Different-time receptions cannot supply simultaneous stored answers unless a record is built.

`ports.py` exhausts all 8,192 stock points and checks both directions of the partition, feedback-free next-step consistency and the witnesses. Starting with F0 and appending consecutive currents from tick 3 gives 4, 8, 16, 32, 32, 32, 64, 128, 256, 256, 256, 256 classes. The constant description fails the third-case test. The two-port summary has no nontrivial compression on these free starts.

## Verification scope

`Native.lean` checks the temporal identity (`diamond`), even-ring period (`recurrence`), mirror update (`propagated`), arbitrary one-port additive feedback (`all_controls`), necessity from a full trace (`from_trace`), adjacent-trace uniqueness (`adjacent`) and reconstruction of the trace from a finite window (`full_window`). Combine the last three on paper. Kicks on an integer lift are periodic for a ring. Finite counts, physical accessibility and the coupling argument are outside these declarations.

## Is site 9 special?

Post-calculation corollary, predicted in `LOCATION-PLAN.md` and checked separately in `location.py` using propagated binary coefficients. Take any fixed exterior centre j, chosen independently of the stock. If $j\ne 6$, then $2j$ modulo twelve is a nonzero even site. Its previous slot is independently fair. Flipping both Y and that slot preserves every mirror sum and central value. Every conditional one-port transcript law remains unchanged, even with the additive controls proved above. At j = 6 the source is antipodal, so changing Y alone suffices. Hence **every fixed exterior port has optimal Y success 1/2** for this joint stock and access (with a constant guess allowed). The pairing requires the independent value also after conditioning on public data. Source interventions, return paths, extra reference information or a team spanning ports need new checks.

For X, the reflected current at the nonzero even site is initially zero. Its mirror sum with the source is exactly X and a passive full trace suffices. At site 6 both inputs are masked. The unrestricted source port sees both at launch. Every adjacent pair of full traces has rank 13. This is a complete arithmetic test for the 12 fixed positions evaluated on the thirteen basis directions. It covers all corresponding assignments by linearity. The recurrence and feedback proofs supply the time and controller arguments. There is no corresponding claim for arbitrary microscopic models.
