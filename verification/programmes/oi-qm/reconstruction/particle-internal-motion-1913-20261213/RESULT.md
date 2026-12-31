# #1913 · Fixed-interval confinement forces a static contrast on W2

[Frozen plan](PLAN.md) · [Owner decision and freeze](https://github.com/amaybaum/incompleteness/issues/1913#issuecomment-7664486761)

**Goal link (§A.47).** Can a localized structure on the prepared W2 wire sustain internal motion at rest? Which additive structural counts can be shared with a moving pulse when activity and period may differ?

**Paper result.** At every finite width, a defect that remains in one fixed laboratory interval in the stated sector has exactly constant contrast against the wire. A passive pattern can still depend on interaction between its parts. Absolute contrast is, up to scale, the unique nonzero single-site sum constant throughout all these rest cycles and the specified moving pulse. No nonzero sum in that class is preserved on every admitted step. A one-step interaction changes absolute contrast even when each component separately preserves it.

## 1. State and update

Use the [two-slot reduction of #1918](https://github.com/amaybaum/incompleteness/blob/12aaa1cbccccbde603496f93f70d6aafbf1faf68/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L9) and its [line confinement conditions](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/univ-1-20261119/RESULT.md#L266). Work on the infinite cubic lattice with rounded Q modulo $2^{16}$ centered at $2^{15}$. On the straight line use the specified single sublattice of the W2 background. Values off the line and in the inactive slots are centered zero. All claimed steps stay ternary in the centered variables.

At cut $t$ the state is the ordered pair of slices at $t-1,t$. At site $x$ on the line the designated slot has time $s\in\{t-1,t\}$ with $x-s$ even. The clean value and the actual value there are
$$
N_s(x)=-(-1)^{(x-s)/2},\qquad
y_s(x)=(1-d_x^t)N_s(x),\qquad d_x^t\in\{0,1,2\}.
$$
The digits denote unchanged, erased and sign-reversed entries, respectively. The support is the set of differences from the phase-matched clean pair. It is finite at launch. Exterior sites have at most one nonzero centered neighbour, so the exterior stays zero on admitted steps.

Only sites in the older slot update their digit. Current digits carry over. At an updating site,
$$
d_x^{t+1}-d_x^t=G(d_{x-1}^t-d_{x+1}^t),\qquad G(u)=\lfloor(u+1)/3\rfloor .
$$
For the ordered left and right neighbour digits the only nonzero increments are $+1$ for $20$ and $-1$ for $02$. A step leaving the ternary range cannot be used as an admitted step. There is no bound here on the initial number of edits, their spacing or their total span.

## 2. All finite widths

**Confinement theorem.** For any nonempty finite initial defect in this sector the following conditions are equivalent.

1. All future cuts stay in the sector and the support stays in a single fixed finite interval.
2. The digit field stays equal to its initial value at every cut.
3. For every integer $i$, the two digits at $i,i+2$ initially differ by at most one.

Whenever these conditions hold the full ordered pair has least unshifted period four. The peak span is the initial inclusive span, including gaps.

**Return of the whole state.** Under condition 1, if the interval has $w$ sites, its digits and $t\bmod 4$ specify the entire infinite ordered pair. Outside it the wire is prescribed, at the same phase. At most $4\cdot3^w$ descriptions occur. Some two cuts agree. The full second-order update $(u,v)\mapsto(v,\Phi(v)-u)$ is invertible by recovering $u$ from the second output and $v$ modulo the alphabet. Cancelling the common number of prior updates gives an exact return to the initial pair. The repeated descriptions have equal phases, so the digits are periodic from the start. This uses no reflecting boundary or isolated finite wire. The [finite-class argument MQ4](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/meas-q-20261120/RESULT.md#L277) concerns a different setting.

**Outermost changing site.** Suppose any digit changes. The fixed interval gives a rightmost such site $j$. Its right neighbour has one constant digit $b$ throughout the orbit. The update gives the following possibilities, including the cuts when $j$ just carries over.

| $b$ | Possible increments at $j$ |
|---|---|
| 0 | 0 or $+1$ |
| 1 | 0 |
| 2 | 0 or $-1$ |

The increments over a period sum to zero. In each row this forces every increment to vanish. This contradicts the choice of $j$, proving condition 2.

**Characterization.** If the digits are fixed, the midpoint of each distance-two pair updates once in two successive steps. Neither $20$ nor $02$ can occur at that separation. This gives condition 3. Conversely, condition 3 makes every increment zero. The same test then applies at the next cut, indefinitely. All digits remain in range, the exterior stays clean and the support is fixed. This proves condition 1. The wire outside the interval forces every unshifted return time to be a multiple of four. Fixed digits and the clean four-tick cycle attain four.

In particular even before removing location there is no change of profile. Neither internal motion nor repeated rigid excursions occur at rest. This covers any interacting or independent components whose joint trajectory satisfies condition 1. A moving pulse with bounded instantaneous width can leave every fixed interval. A spreading trail or an orbit with zero average speed but unbounded excursions also falls outside the theorem.

## 3. Interaction can maintain a passive pattern

Read words from site $0$ through site $4$ in order. Even sites are current at cut zero. At cut one the designated slots interchange. Each word still describes both slices. In the comparisons below the initial components have disjoint edits. All unlisted digits are zero. At any common cut the field predicted by adding their isolated deviations to the clean wire corresponds to adding their digits, since the reference sign at each site is shared.

| Preparation | Cut 0 | Cut 1 |
|---|---|---|
| Clean | 00000 | 00000 |
| A | 10200 | 10210 |
| B | 00001 | 00001 |
| A and B | 10201 | 10201 |

A uses the first step of the [published 102 row](https://github.com/amaybaum/incompleteness/blob/12aaa1cbccccbde603496f93f70d6aafbf1faf68/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L60). At site 3 the current neighbour digits in A are $20$, giving $+1$. B changes those neighbours in the joint preparation to $21$, giving zero. All other increments vanish, including beyond the two ends. The four runs are admitted through cut one. The predicted sum there is $10211$, different from the joint $10201$. The first departure is therefore at cut one. Yet $10201$ passes condition 3. Its span is five, its full period four and its contrast static forever.

This meets the prescribed interaction test. In contrast, two disjoint groups of erasures alone stay fixed separately and together, so their superposition agrees at every cut. Neither example supplies two independently translating components moving in opposite directions. The confinement theorem needs no such attribution and excludes sustained internal change even if such a decomposition were available on this background. The [prepared K2 plaquette](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/substratum/structures-1597-1461-20261205/S3-RESULT.md#L54) on a blank background remains an example of a different, actively evolving confined structure.

## 4. Two conservation questions

Let $a=f(1)$ and $b=f(2)$ be real, with $f(0)=0$ and the same weights everywhere and at every cut. Write $E,F$ for the counts of erased and reversed entries. Then
$$
I_f=\sum_x f(d_x)=aE+bF,\qquad D=E+2F=\sum_x d_x .
$$
The latter is the total absolute centered deviation across both slots. Each sum is additive for disjoint edits. Additivity concerns one cut. Preservation compares different cuts.

**Every cut on every rest cycle and on SIG1.** All weights are constant at rest by §2. On [SIG1](https://github.com/amaybaum/incompleteness/blob/12aaa1cbccccbde603496f93f70d6aafbf1faf68/verification/programmes/oi-qm/reconstruction/particle-velocity-1913-20261212/RESULT.md#L31) the relative words, ignoring position, cycle through $22,121,121$. The three values are $2b,2a+b,2a+b$. Thus $b=2a$ is necessary and sufficient, including between successive cycles. Excluding the zero function leaves precisely nonzero multiples of $D$. This is a statement about each cut of these specified trajectories, with no extension to other movers.

**Every admissible step.** Such a weight must satisfy the SIG1 condition. The step $10200\to10210$ in §3 also requires $a+b=2a+b$, hence $a=0$. Then $b=0$. No nonzero weight satisfies this stronger requirement. The transient step is admissible in its own right. Nothing about its later fate is needed.

**Loss of conservation at an interaction.** The following split isolates a change caused by joint evolution. Each isolated component preserves its absolute contrast over the step.

| Preparation | Cut 0 | Cut 1 | $D$ at the two cuts |
|---|---|---|---|
| Clean | 00000 | 00000 | 0, 0 |
| C | 10000 | 10000 | 1, 1 |
| B′ | 01200 | 00210 | 3, 3 |
| Both | 11200 | 11210 | 4, 5 |

For B′ alone, site 1 loses one from neighbours $02$ and site 3 gains one from $20$. With C present, the neighbours of site 1 are $12$, suppressing the loss. No other digit changes. All four runs stay admissible through cut one. The sum of isolated deviations predicts $10210$ there. The joint field differs first at this cut. Its absolute contrast increases by one. This is a contact of prepared edits. No scattering interpretation or change of speed is required.

**What equal values tell us.** Normalize $a=1$. Clean W2 gives zero. The accepted single and double erasures give one and two at fixed zero drift. Four consecutive erasures satisfy condition 3 and give four. The interacting passive word $10201$ also gives four. SIG1 gives four at every cut while moving two sites right in six ticks. Their peak spans are respectively four, five and three sites. These matches require no equality of activities or periods. No active interacting rest pattern shares the value because no active rest pattern exists in the sector. Equality cannot by itself establish a species, a physical conservation law or survival through acceleration.

## 5. Scope and reuse

- **Derived on paper.** The fixed-interval characterization and the two weight classifications hold for the stated single-sublattice, ternary, straight W2 comparison. The mathematical input is the prepared background. Its phase determines the reference used to count differences.
- **Incompatible in this class.** Sustained internal motion at rest and a nonzero uniform single-site sum conserved on all admitted steps are excluded. No claim covers other media, extra sublattices, a moving confinement window, multi-site densities or departures from the ternary sector.
- **Unresolved physically.** The wire, phase and initial edits are supplied. Exact recurrence on a closed reversible orbit cannot arise by entering it from a distinct past, by uniqueness of the inverse. A local preparation with a separate residue requires its own evidence. The [W2 inlet](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/oi-qm/reconstruction/native-producer-capture-marker-914-20261202/1-NATIVE-PRODUCER-RESULT.md#L3) and [plaquette feeds](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/substratum/localized-standard-launch-1597-20261205/RESULT.md#L33) do not supply independent formation or selection here. Granting independently prepared stock or an embedded reader of the two-slot reference differences would require additional premises. None is adopted.
- **Relation to #873.** This restricted count has no mass or energy identification. [Theorem R](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/gravity/g3-abc-873-20261205/A2-ii-iii-RESULT.md#L69) concerns polynomial invariants on unrestricted integer tori. The [sector caveat](https://github.com/amaybaum/incompleteness/blob/9cf230447e69eb3ff2b2637cb36ca88ea20ddf32/verification/programmes/gravity/g3-abc-873-20261205/A2v-A3-RESULT.md#L72) still applies.

**Possible later Lean target.** The reusable step in §2 is a rigidity lemma for spatially confined periodic profiles. If a constant right neighbour makes each site's time sequence monotone in a fixed direction, then a temporally periodic profile with only finitely many varying sites is constant in time. Separate the finite-description and reversibility argument that supplies periodicity from the local W2 specialization. This would isolate the hypotheses responsible for the obstruction without enumerating widths. The two scalar weight equations alone have lower formalization priority. No Lean work or numerical trial was undertaken.

Physical measurement sourcing remains **NOT PASSED**. P-C remains unresolved. Node 3, Stage 1 and Q2R remain stopped.
