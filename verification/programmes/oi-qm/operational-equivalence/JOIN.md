# One native test, three different claims

#2162 · M1–M3. [Prospective interface](COMPARISON.md) · [additional challenge](https://github.com/amaybaum/incompleteness/pull/2163#issuecomment-8277708455) · [physical report](independent/A/first/REPORT.md) · [theorem](independent/B/first/REPORT.md). Field additions are modulo two.

## 1. Preparing a trial

The same twelve sites update synchronously by $q'_i=q_{i-1}+q_{i+1}+p_i,\ p'_i=q_i$. The previous slot is a real one-tick memory and feeds the following step. Site zero remains coupled after the exterior cut at 2. Native actions are the fixed updates. No programmed stop, separate clock reader, selectable probe, permanent answer register or reload mechanism has been installed. A scientist sorting field histories uses extra capabilities. An exposed tag must remain in every joint comparison.

| Launch | Supplied material | Direct stock frequency |
|---|---|---:|
| Direct | $X=q_0,Y=p_0$ and eleven auxiliary freedoms fair. $p_{11}=0$ and $q_1,\ldots,q_{10}=0$ | 1 |
| U | All 24 entries independently fair at −1 | 1/2,048 |
| V | At −1 fix $q_{11}=0$ and $p_j=q_{j-1}+q_{j+1}$ for j from 2 through 10. Other entries independently fair | 1/2 |

Inversion recovers the old currents, then the old previous slots. U stays uniform. At a fixed time any event read solely from slots disjoint from the eleven required coordinates is independent of them in U. Even a nonlinear decoder on just those other slots has direct-stock frequency $2^{-11}$ on every nonempty announced class. This does not cover joint access to tested slots, a nonuniform precursor or free past records. SM §4.1.2 addresses a different obstruction with the rest fixed.

In V the launch law has the direct constraints except that $w=q_1(0)$ is free, by substitution and bijectivity. Success $w=0$ gives exactly the direct law after normalization. The transient flag $p_1(1)=w$ is real. A uniform affine precursor with c independent constraints and one nonconstant affine flag admits $2^{24-c-1}$ points. Exact coverage of 8,192 target points without other discarded coordinates requires c = 10. No controller here consumes this flag to authorize a run. Failed material all remains coupled. Comparing services, admission has weight 1/2 versus 1, even before any later experiment. The normalized comparison assumes matched clocks, waste and reference information. A fresh independent draw would still need a loader.

## 2. Signals, effects and stored answers

Let $D_i=q_i+p_{i-1}$. The rule gives $D_i(t+1)=D_{i+1}(t)$. At ticks 2, 3 and 6 the pair is at (10,11), (9,10) and (6,7). It equals $(X,Y)$ on direct stock and $(X,Y+w)$ on V. For V the first difference is always right and the second guesses Y with accuracy 1/2 unchecked. With the external filter each admitted answer is correct on mass 1/2 of all starts.

| Duty | Controlled result | Physical interpretation |
|---|---|---|
| Presence | Null input 00 is a valid value. Flipping either input flips its own transmitted difference. | No presence tag. |
| Delivery | Changing both source slots at 2 in all 32,768 direct cases preserves the named blocks at their early deadlines. | A finite deadline protects these arrivals. |
| Retention | $q_{11}(1)=p_{11}(2)=X$ on direct stock. No single site's pair determines X at 3 through 10. Block 8–10 at 3 carries both differences. At 6 it carries neither input, while 5–7 carries both jointly. | An early write and moving encoding exist. The first block supplies no independent saved answer at 6. |
| Loading | At 3 flipping $q_9$ or $p_8$ flips the later X difference. Flipping $q_{10}$ or $p_9$ flips the Y difference. Faults outside that block miss these two differences. | A loading tap can spoil transmission. No independent tap is installed. |
| Use | $q_5(7)=p_5(6)+X$ yet $p_5(6)=X+U_o$ with $U_o=p_1+p_3+p_5+p_7+p_9$ on direct stock. | X controls a local change at fixed receiving slot. The other input cancels X when whole preparations vary. Output alone has chance accuracy. |
| Reuse | After twelve ticks the whole ring repeats. Replaying at 15 and 18 matches a fresh independent request pair on 1/4. A fixed affine output with additive request cannot perfectly multiplex X and Y. | No demonstrated second loading or fresh command. |

**The actual effect.** Let $z_j(t)=q_{j-1}(t)+q_{j+1}(t)$. On any ring of length $2h$ the [temporal identity](field/PORTS.md) at distance $h+1$ and the period give $z_j(t+h)=z_{j+h}(t)$. On V, $z_5(6)=z_7(6)=X$ and $z_8(6)=w$. Only three zero currents at launch are needed here. Lean checks this identity and the three changes of slot in [Native](field/Native.lean). A “toggle happened” log needs both before and after, or a separate witness. Knowledge of just the new value need not give it.

## 3. Which substitutions survive?

**A restricted positive result.** For every reachable joint sublaw use its total and the four weights of the transported pair at its current indices. In the diagnostic menu wait, inspect the first, second or both, advance one tick and shift the indices left. Terminal replies use these same tests. The reference in the concrete ring test is a singleton. A readable spectator instead requires a copy of the four weights for each spectator value, evolving that value by its actual free law. A returning source remains in the state.

The instantaneous pair is invariant along the moving indices. Thus each labelled branch selects exactly the same pair cells on both sides, preserves their weights and divides by the same positive total to condition. A zero branch is empty. Reachability includes those positive selections only if the read and retention are admitted. B's theorem transfers legality and the entire ordered distribution of records through finite adaptive trees. It cannot manufacture a meter. The [formal sources](independent/B/first/Reachable.lean) use rational masses and complete finite report alphabets. Extending to arbitrary reals requires a separate interpretation or proof.

**Nontrivial history partitions.** Use actual writes at sites 7, 9 and 11 at tick 1, hence previous slots at 2. Under direct stock their values $H_{abx}$ are $(p_7,p_9,X)$. Each of the eight classes has 1,024 starts. The pair laws on 000 and 100 agree, yet the earlier p7 differs. Class 001 changes X and remains separated. Any surviving tag of a would distinguish the first two before the comparison. These are endogenous histories. Ability to postselect them is extra.

**First failure upon adding a native write.** At 2 take the joint law of $q_9,q_{10},q_{11}$ (A0), then include both differences (A1). Within an H class the three entries are $q_{11}+p_8+p_{10}, x+b, q_{11}+Y+p_{10}$ in launch variables. A1 includes x and Y. Thus A0 and A1 both match on 000 and 100, while 010 changes the middle digit. But
$$q_9(3)=p_9(4)=q_8(2)+D_{10}(2)=x+a+b.$$
The write of one has conditional probability 0 versus 1, incident mass 0 versus 1/8. One additional binary coordinate, actual $q_8(2)$ joined to A1, suffices and zero fails for this query. It is available as $p_8(3)$ in the native field. A new physical location is required. Reading it into an independent joint record remains unproved. The repair does not close all later queries.

## 4. Even the entire exterior can be insufficient

For V let E be all 22 exterior slots at tick 2. Flip exactly $q_1,q_{11},p_0,p_2,p_{10}$ at launch. This permutes the allowed starts in pairs. Its difference is only $p_0$ at 2, only $q_0$ at 3, then $q_1,q_{11},p_0$ at 4. Hence the *joint* exterior history through ticks 2 and 3 has identical probability laws in either half of each split by w, Y or initial $p_2$. The source has not gone away. Its internal difference does causal work later. This is an obstruction to a boundary that can leak back, even without an adversarial intervention.

A's theorem in [Return](independent/A/first/Return.lean) checks the involution, admissibility and the flip. The following identities and counts are verified separately. Here all slots on the right are exterior at **4**.

| Old label | Exact reconstruction | Minimum number of raw exterior slots at 4 |
|---|---|---:|
| w | $q_1+q_5+q_9$ | 3 |
| Y | $q_1+q_5+p_8$ | 3 |
| launch $p_2$ | $q_{11}+p_{10}$ | 2 |

All 14 precursor directions are free and fair. If the target row lies outside the span of some selected rows, a kernel shift toggles the target with those rows fixed. This defeats even nonlinear decoders. A shortest subset with the target in its span is a shortest XOR expression. [Independent calculation](field/join.py) tests the 22 singles and 231 pairs for each label, and all 1,540 triples for w and Y. No restriction on probe construction follows simply from a slot count.

**A repair that depends on the family.** The separate frequency of the mark w adds nothing for the split by Y. Both sides have identical E and w marginals. The exterior already determines $d=D_{11}(2)=Y+w$. Under the conditional Y=0 law, $P(w=1,d=1)=1/2$. Under Y=1 the probability is 0. Within mixtures of exactly these two conditional laws, that **one joint rate** identifies the mixture fraction and hence the entire law. Zero added rates fail. This scalar is a probability across trials, not a pre-existing memory cell.

Allow splitting instead by launch $p_2$. Even the full $(w,d)$ distribution is identical on those two halves, with 2,048 occurrences of each pair in each half. But $w+p_2(2)=p_2(0)$ and the two-slot test at 4 separates the laws perfectly. A compressed correlation chosen for the Y family is insufficient here.

**The full repair.** On V, E has 8,192 values with exactly two preimages each, while the tick-4 exterior has 16,384. Keeping **one extra binary tag jointly with E** is necessary and sufficient for lossless prediction of the whole later exterior on individual starts. Either $p_0(2)$ or w separates every pair. The former changes the spatial boundary, the latter must be kept from an earlier tick. For arbitrary laws on all V points the full joint weights are necessary, since the output law has a deterministic inverse. The refinement needs up to 8,192 conditional splits of masses, despite the one-bit per-trial cost. That conclusion does not assume that all those laws can be prepared in the laboratory. On the direct stock alone E is already injective. On neither class does a successful *lossless full exterior* repair establish nontrivial history reduction.

An earlier write can be recorded in the equations and still fail to be a usable control. At 4 no single slot reveals w. The recovered joint event has conditional probability 0 versus 1 on the w halves. If earlier partitions are allowed, fixing $q_{11}(2)=p_2(2)=p_4(2)=0$ leaves mass 1/16 per half of V. The identity $q_1(4)=w+q_{11}(2)+p_2(2)+p_4(2)$ then gives an ordinary single-slot difference. The remaining 7/8 of the trials have other labels. Without a physically justified selector the conditional experiment cannot silently replace the full one.

The separation is therefore strongest at the level of native causal influence and actual write histories. There is **no demonstrated nontrivial autonomous preparation-and-replacement service** here. The missing supplier is an installation that can retain and use the needed signal or correlation without changing the tested menu, including through the next loading. This is narrower than a no-go theorem for every embedded observer.
