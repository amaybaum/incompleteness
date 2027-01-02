# What can a calibrated reader infer?

## Four clicks

For the [scanner](measurement.md) set the analyzer to zero. Index sources in 30° increments. Preparation A chooses 0 and 2 equally, B chooses 1 and 4 with weights 3/4 and 1/4. The starting slot $r$ is uniform in $0,\dots,7$ and unobserved. The reader starts in the first frame at tick $48+r$ and counts ticks from there. The click is one for a raw value below 24. The [cell formula](../selection/choice.md) reduces at relative tick $t$ to

$$
c_s(r+t)=[(\lfloor(r+t)/8\rfloor+C_{(r+t)\bmod4}-s)\bmod6<3],
\qquad C=(2,1,1,0).
$$

Every eight-tick step changes setting by one. Restricting the reader to multiples of eight gives a maximum success probability of 5/8 for equal priors even with all settings. Relax only this scheduling constraint. At offsets **0, 3, 13, 16** read the same cell with the same threshold. Guess B exactly when the first two answers repeat in the last two. For every slot, the test accepts exactly sources 1 and 4. [Timing.lean](Timing.lean) checks this identity and the following stronger decoding fact. Twelve consecutive clicks yield 48 distinct words for the 48 source-slot pairs. With eleven, $(s,r)=(0,5)$ and $(1,0)$ coincide.

**Optimal number of queries.** The [replay](replay.py) gives a reader even more power by allowing arbitrary query order in a 24-column table. After 24 ticks the bit is complemented, after 48 repeated, so these columns cover the overlapping periodic signal. Queries outside the specified overlap, such as looking for a leading edge, are excluded. With equal prior mixture weights, assign each slot mass 2,2,3,1 for sources 0,2,1,4 respectively, in units of 1/64. For a surviving set of cases $S$ the minimum error weight at zero remaining queries is the smaller of its two mixture weights. At each earlier node take the minimum over columns of the sum of the two child errors. Induction proves optimality. Random choices average the deterministic errors.

| Click budget | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Minimum mistakes per 64, arbitrary table order | 32 | 30 | 10 | 3 | 0 |
| Chronological sampling in the first 24 ticks | 32 | 30 | 10 | 4 | 0 |

A single sample may now straddle two frames, explaining its small advantage. Three adaptive queries fail even under the relaxation. Four fixed clicks suffice. The table optimum itself can also be scheduled over repeated cycles by waiting for a requested column to recur. Four queries with success one already fit in 17 ticks. The reader needs relative timing and memory. The proof supplies no physical circuit to count or compare. If initial phase is uniform over a whole 48-tick period, a source step is just a shift by eight ticks and no periodic trace can distinguish sources.

**Fresh blocks.** There is a simple stream version for an external sampler. Concatenate 48-tick source blocks of the form $-u-8s_j$ modulo 48 on $48j\le u<48(j+1)$, against the same periodic analyzer. At the origin the formula restarts at each block. Even for slot seven all four samples are inside it. Any sequence of independent labels may be prepared this way, with a known first-frame window. The replay evolves the two initially separated trains for all 216 three-source words using the exact layer reduction. All 5,184 block and slot checks agree. This needs an incoming supply and does not combine the clock, comparison, storage and clearing into one native apparatus.

## If either reading can change

Retain the [six-angle mixture tests](../selection/bounds.md). At each of the six sources let $P,Q$ be the two click probabilities at settings 0 and 2, with joint hit probability $J$. A common pair law for each source is required. Its four atoms are $1-P-Q+J,Q-J,P-J,J$. Let $a,d$ be maximum allowed errors in $P,Q$ compared with $p_s,p_{s-2}$, where $p=(1,3/4,1/4,0,1/4,3/4)$. For each event $F$ let

$$
L_iF=(2F_{i-1}+2F_{i+1}-3F_i-F_{i+3})/4.
$$

Let $e$ bound $|L_iF|$ for every center and every event. **The smallest feasible gap is**

$$
\max\left(0,\frac14-2(a+d),\frac18-\frac34(a+d),
\frac3{40}-\frac35a-\frac3{10}d,
\frac3{40}-\frac3{10}a-\frac35d\right).
$$

The previous bound is the face $a=0$. At $e=0$, fixing the first response still costs a worst change of 1/4 in the second. Sharing the error equally reduces the optimum per reading to **1/12**. This measures changed reported probabilities. A mechanism that physically disturbs the carrier has not been assumed.

**Lower proof.** At center 1 the disagreement event is at least $P_0-Q_0$ and $Q_2-P_2$ at the two neighbors, and at most $2-P_1-Q_1$ and $P_4+Q_4$ at the two negative terms. This gives the first nonzero bound. The union event at the same center is bounded below by $P_0,Q_2$ and above by $1,P_4+Q_4$, giving the second. With $B=Q-J$, the combination

$$
4(2L_1 B + 2L_3 J + L_5 Q)=
6 B_0+3 Q_2-6 B_1+6J_4-6J_3-3Q_5
$$

is at most $20e$. Use $B_1\le1-P_1$, $J_3\le P_3$ and nonnegativity to obtain the third bound. Reflect sources by $s\mapsto 2-s$ and exchange bits for the fourth. [Six.lean](Six.lean) proves these implications for rational laws, requiring only the one-sided tests used here. The same linear proof works over the reals.

**Attainment.** Intersect the seven closed half-spaces including nonnegative budgets. The replay checks all 35 triples of boundary planes using rational determinants. There are eight feasible vertices. The Lean check verifies all four nonnegative counts in each row by construction, normalization, both error budgets, and the full total variation inequalities at all centers for each of the eight explicit tables, in units of 1/360. For this last test sum the absolute four atom contrasts before dividing by eight. The recession cone is the nonnegative orthant. Every feasible point is a convex mixture of the vertices plus slack. To see this directly, at a nonvertex move along a line preserving its active planes until another plane binds. Two finite stops give a convex decomposition. An unbounded direction adds nonnegative slack from the finite stop in the other direction. Repeat until the active normals span three dimensions. Mix the tables with source-independent weights. This last geometric step is a paper proof. Joint laws are abstract witnesses.

## Two tests for a later record

Here is a shorter route to the [continuous result](../selection/grid.md#the-continuum-and-what-is-lost) with a quantitative bound. Use doubled angles $u$, and $y=\sin u$. Fix one first outcome. Its calibrated probability is $p=(1\pm\cos u)/2$. For any later event, let $f(u)$ be its **joint** probability with that first outcome. Write $g=f(-u)$, $h=f(\pi-u)$, $A=f(\pi/2)+f(-\pi/2)$ and $b=f(\pi/2)-f(-\pi/2)$.

Compare the equal mixture at $u,\pi-u$ with the two quadrature inputs weighted $(1\pm y)/2$. Also compare the equal antipodal mixture at $-u,\pi-u$ with the equal quadrature mixture. Require probability errors at most $\epsilon$ for each test. The latter is a direct test of equality across diameters. These particular approximate tests specify the convention for $\epsilon$.

1. $A+yb\le f+h+2\epsilon$ and $g+h\le A+2\epsilon$. Thus $yb\le p+4\epsilon$.
2. For either first outcome the full circle supplies an input with $p=b^2/(1+b^2)$ and $y=2b/(1+b^2)$ by the unit-circle identity. Hence $b^2\le4\epsilon(1+b^2)$.
3. At zero error each contrast vanishes. Add both first outcomes. The second click has the same probability at two inputs whose untouched targets are 1 and 0. Its worst error is at least 1/2. Deliberately returning an independent fair second answer attains this for the calibrated first response. For $\epsilon<1/4$ the same reasoning gives $d\ge1/2-2\sqrt{\epsilon/(1-4\epsilon)}$.
4. Under exact equality, $f=g$. Add the mirrored test $f+g=2p f_{\rm aligned}$, comparing to the certain and impossible first-answer inputs. Then $f=p f_{\rm aligned}$. If this applies to every accessible later event, conditioning on the first outcome leaves no further dependence on the original angle.

[Access.lean](Access.lean) proves the squared contrast bound, exact half bound and factorization from the displayed tests and explicit coordinate availability in an ordered ring. No regularity in angle is required. The coordinate interpretation, square-root corollary and attainment are paper steps. The detector examples violate the stronger record tests. Enforcing those tests is an unresolved physical condition.

## A weaker calibration hypothesis

In the [one-step calibration](../selection/choice.md#a-test-with-no-trigonometric-weights), put $c_i=2p_i-1$ on an even grid of $N$ orientations. The agreement test imposes $c_{i+2}=2c_1c_{i+1}-c_i$. With alignment, reciprocity and complementary responses we can replace monotonicity by $c_i\ge0$ for $0\le i\le m=\lfloor N/4\rfloor$. At the edge $c_m=0$ for $4\mid N$, otherwise $c_{m+1}=-c_m$.

Compare any two solutions $c,d$. If $d_1>c_1$, the determinant $c_i d_{i+1}-d_i c_{i+1}$ starts positive and its successive increments are $2(d_1-c_1)c_{i+1}d_{i+1}\ge0$ up to the edge. But the edge determinant is zero. Exchanging solutions proves equality of the first steps, then the recurrence forces equality everywhere. [Calibration.lean](Calibration.lean) proves this uniqueness over an ordered commutative ring. Substituting $\cos(2\pi i/N)$ by the cosine addition formula supplies the solution and gives the squared cosine law. The substitution is a paper step. The agreement test is still an extra physical requirement.
