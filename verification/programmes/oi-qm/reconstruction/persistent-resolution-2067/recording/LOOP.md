# Write, lose and recover a bit with identical exterior starts

A decisive classical control uses the very same two recording sites throughout. Change a bit **only inside the pair**. Eventually the entire pair is identical under both inputs, displaying an independent recorded answer. Under the native update the pair then recovers its old bit exactly. The delay can be made arbitrarily long. It matters whether the receiver can exploit the exterior in the meantime.

## Ready state and observed trajectory

Use the binary cubic recurrence of [RETURN](RETURN.md) on a side-five periodic cube. Let the visible subsystem consist of both slots at $-e_1,+e_1$. Prepare a current bit $h$ at **both** sites and a previous bit $j$ at the center, with the remaining slots zero. The two settings are $h=0,1$. The same exterior starts at each matched $j$. The recorded source answer $j$ is a fair independent bit. Setting both sites is one encoded classical input and requires writing two cells. No extra copy of $h$ is placed in the exterior. There is no postselection.

| Date | Each complete recording site | Current at each exterior site $\pm 2e_1$ |
|---|---|---|
| 0 | $(0,h)$ | 0 |
| 1 | $(h,0)$ | $h$ |
| 2 | $(0,j)$ | $h$ |
| 3 | $(j,h)$ | $j$ |

Thus the **same** two sites receive a single source answer with perfect agreement for either setting. The answer test at date two is just the current slot. It is correct for either definite source input $j$, also when $j$ is biased. At that date both complete local states on this prepared family, and their joint state, are fixed by the answer. The hidden bit has left the visible register. By date three a single local site holds both bits in distinct slots. No nonlocal measurement or central decoder is needed for this registration. As a map from the two initial bits to the final local frame the operation is lossless. Reading only the pair at date two and processing it with independent equipment has zero contrast, even with arbitrary time and computation on that snapshot.

[Loop.lean](Loop.lean) checks equality of the initial exterior, the full visible trajectory, the two exterior current values at every displayed date and a causal intervention on them. Replace those two currents at date two by any common bit $r$. The date-two pair is unchanged. The next local frame is $(j,r)$ at either site. This identifies a route, beyond merely observing a recurrence. One exterior previous slot already gives $h$ at date two. An earlier reader could also have copied it directly. Replacing the two currents does **not** erase all copies in the world or secure any later date.

## Where the delay comes from

Take any odd side $n\ge5$, or the infinite lattice. On the first axis reflection in each transverse coordinate cancels the respective two neighbours. The symmetric initial data and rule preserve these reflections. With $[i=k]$ interpreted modulo $n$ on a torus and literally on the line, the current at axis index $i$ at time $t\ge0$ is the XOR
$$
 h\big([i=t+1]+[i=-t-1]\big)
 + j\sum_{k=0}^{t-1}[i=1-t+2k].
$$
All arithmetic in this field expression is modulo two. The two traveling pulses have the required zero previous contribution at $t=-1$ and the required $h$ values at zero. The $j$ part starts at zero and has one pulse at $t=1$. Shifting the length-$t$ sum in both directions cancels its interior twice. Adding the preceding sum restores precisely the interior of the next sum. This proves the formula and the table.

At date two the pair is $(0,j)$ on each site. For $2\le t<n-2$ neither slot at these sites depends on $h$. At $t=n-2$ the pulses arrive around the periodic boundary from the opposite side. Odd $n$ gives the frame $(j,h)$ there. On the infinite lattice the two pulses never revisit these sites. At any fixed deadline one can choose a finite cube indistinguishable here from the infinite example through that deadline. Allowing enough time to collect the first return on each finite cube always succeeds. This refers to recovery by a deadline. The reading at a single late date need not converge. These orders of limits give different conclusions about recovery.

The exclusion before that return holds for **all** interventions starting at date two confined to the two sites, including common clocks, receiver memory initially independent of the setting given the pair, and arbitrary adaptive replacements of their slots. The available operations read and replace those site frames between unchanged native ticks. They cannot tap the individual inputs of the neighbour sum or change the stencil. Couple at equal $j$ and equal device randomness. The passive difference vanishes at both sites in both slots throughout the claimed interval. Matched transcripts give identical edits, hence leave that difference intact. Everywhere else the difference advances linearly as before. Induct. On the infinite lattice this is permanent inaccessibility for this fixed class of receivers. A detector placed one step farther out at date two breaks it at once. A receiver built earlier, a growing sensing region, a timing tag or a hidden return line changes the experiment. No claim of permanent inaccessibility survives arbitrary enlargement here.

**Incoming signal attack.** Even staying at the site but opening a tap on one incoming term changes the conclusion. On the infinite lattice let $U$ be the unit difference at the two initial sites, $A$ the neighbour sum. At date three the difference is $A^3 U$. At $e_1+e_2$ this is zero by cancellation. At date five it is $(A^5+A)U$. The contribution from $AU$ there is one. The other term vanishes because $A^4$ consists only of shifts by four and neither $e_2$ nor $2e_1+e_2$ can be reached by one such shift and one unit step. Thus a gate reading that separate transverse input to the date-six update sees a full difference. The native gate adds both transverse neighbours, hiding it. This is a change of physical access, even with no change to the receiver's position.

## Diagnostics at this cut

Apply the observation definition and the distinct tests in `papers/Main.md` §§1.2 and 1.3 to the finite example. The observation base is a finite proper part of a larger deterministic system. It registers distinct states at successive dates and couples to the remainder. There are 250 binary slots and four visible slots. Keeping both frames makes the full update reversible. With independent fair $h,j$ and visible state $S_t$ the following statements are about dates zero through three.

* **C1.** Holding $S_2$ fixed, the exterior two-current intervention changes the next state.
* **C2 structural.** Varying the visible start alone writes $h$ into the two outer sites. Their current slots at date one encode it, their previous slots retain it at date two, and their date-two currents also carry it and causally determine readback on the prepared family. The traveling contributions exchange sides on the five-cycle. This is persistence for the required interval. No mixing-time separation or C2 slow estimate follows.
* **C3.** The conditional past–future information at the date-two cut is exactly one bit. Given $S_2$ only $h$ is uncertain, the past fixes it and the future reports it. At the other internal cut $S_1$ fixes $h$ and the past adds nothing. The hidden system has room for the required bit. The current pair of outer sites actually realizes a two-valued record at the cut.
* **C4.** Two positive-probability histories ending at the same $S_2$ and differing in $h$ have disjoint next-state laws. Equivalently $I(S_{<2};S_3\mid S_2)=1$ bit. An experiment receiving only the date-two state has no earlier visible history. A persistent observer retaining that history must count its register as well.

This example uses a specially prepared ensemble and nonconvex region. It does not challenge the uniform-start convex-region result in `papers/SM.md` §4.1.2. The [two-tick experiment](RETURN.md) alone illustrates the caution. There $h$ starts outside the visible sites and the earlier local states do not reveal it. For the clean start the visible conditional past adds nothing to prediction at date one even though the later distinction is perfect.

## Physical scope and a test

Every transition through registration uses the specified autonomous law. Commanding the starts is an additional physical capability. On a finite cube one may initialize from a blank with three bit writes or supply the initialized ensemble. A finite local extension could deliver one bit to two sites by reversible copies in advance. If such copies, clocks or a command survive into the trial, they are additional resources and the matched-exterior claim applies only after establishing the same exterior at the cut. The same initial condition can be specified by selecting the encoded visible input itself. Changing arbitrary independent exterior bits, measuring a noisy clock or losing arrivals must be modeled anew. The recurrence supplies no loader, general gate scheduler, or indefinitely sustainable stream of independent ready trials. Preparing a fully blank infinite background is stronger than preparing any finite window.

For a direct diagnostic, compare side five and side seven at matched preparation and a common deadline of tick five. Collect both complete site frames at ticks two, three, four and five, including absences. Preserve the time series with noninvasive copies or use separately prepared trials for each collection date. Do not reintroduce retained histories into the snapshot test. In a side-five intervention arm randomize the two date-two outer currents independently of $h$ using the same replacement bit for both sites. At date three the response follows the replacement. Without intervention the first return after the cut moves from tick three on side five to tick five on side seven. A tick-three deadline alone would miss the later return. Try retaining a previous outer slot as an explicit bypass. This protocol separates a delayed physical return from a statistic already stored in the pair. The interventions and the enlarged reader are control operations added to the passive comparison.

[loop_check.py](loop_check.py) evolves the cubic rule by sparse XOR, independently of the axis reduction, through at least first return for seven odd sides and through 15 ticks on the infinite lattice. The general time claim is an analytic argument.
