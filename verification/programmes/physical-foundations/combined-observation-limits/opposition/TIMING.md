# Three timing tests from opposition

**What can the auditor do that the apparatus has yet to do?** These are counterexamples to dropping conditions on the time and physical meaning of a read. In each test the supplied microscopic update is the scalar binary rule. The critics' scripts and [the writer's replay](timing.py) use different implementations. All comparisons concern the initial labels and count every start. The replay uses the critics' constructions and supplies no independent discovery claim.

## 1. Let the requested bit select the time

The [physics review](physics/REVIEW.md) keeps both addresses fixed on a seven-site ring. Put X and Y at site zero. Start every other site with current zero and independently fair previous slot. At tick three commit the entire exterior. The receivers are the two blocks of sites $2s,3s$ for $s=1,-1$ modulo seven. Write q,p for current and previous.

At tick four either receiver can calculate
$$
X=q_{2s}+p_{2s}+q_{3s}+p_{3s}.
$$
At tick five either can calculate
$$
Y=p_{2s}+q_{3s}.
$$
These expressions follow by iterating the binary update. At four the second expression pulled back by one step is $p_{3s}+q_{-3s}$ since $4s=-3s$ and the two terms at $2s$ cancel. This crosses between the blocks. Replacing the source currents at three and four by arbitrary bits cannot change either decoded answer. The critic checked 1,024 assignments. The writer propagated the ten separate coefficient directions. The setting differs from the two single-site neighbours at tick two in [the original control](../ADDRESS.md). The common-time theorem would apply to these larger disjoint blocks too if their replies were synchronized.

## 2. Let the requested address select the time

The [operational reviewer](attack/REVIEW.md) uses twelve sites with the pair at site zero. Initially $p_{11}=0$ and $q_1,\ldots,q_{10}=0$, with the remaining eleven auxiliary digits independently fair. The two observations
$$
D_i=q_i+p_{i-1},\qquad D_{i+1}=q_{i+1}+p_i
$$
fit inside a three-site block centered at i. The rule gives $D_i(t+1)=D_{i+1}(t)$ since the current at $i-1$ cancels. Thus the original $D_0=X,D_1=Y$ are available at sites 8 through 10 at tick three, and sites 5 through 7 at tick six. Commit exterior data at tick two. Changes at the source from then on are too distant to affect either read. All 8,192 starts with four possible site-zero replacements at commitment work. The writer's separate propagation checked all fifteen independent rows.

At tick three the relevant X at the first block is $D_9$. The later Y, pulled back to three, is $D_{10}$. Their pairing is one because both involve site nine in complementary slots. A signal can travel between two places at different times. Spatial disjointness of labels by itself proves nothing about the two readouts' cross pairing.

## 3. Accept the first positive arrival

The [physics construction](physics/REVIEW.md) uses a cubic torus of side 128 with initial previous slots zero. Write $x_i,y_i,z_i$ here for points on the corresponding coordinate axes at signed distance index i. Set currents X at $x_{-12}$, Y at $x_{16}$ and the independent request R at $y_{14},y_{10},y_{-10}$. Set ones at $x_{\pm11},x_{\pm15},x_{\pm19},y_{-14},z_{-18}$ and zero elsewhere. The distant request reaches the act after the data commitment at eight. Contributions from data have to pass through their radius-eight neighbourhoods. Exclude the source sites and the reserved outward audit ends at the cut as specified in the review. Later transmissions from the sources cannot reach the two scored sites by their deadlines.

At the origin grade the **first** positive pulse at 12 or 16 as one, at 14 or 18 as zero. On still quiet trials the respective tests are $X,1+R,Y,1$. The symmetric launches cancel in pairs. Each remaining axial launch has unit coefficient on its first arrival and again at intervals of two ticks. Earlier failed tests leave zero on the continuing trials. At $(0,0,1)$ the first arrival is one tick later. The writer's [direct stencil evaluation](timing.txt) checks every trial together, separate from the critic's impulse response calculation.

All eight runs give a response. Only $(X,Y,R)=(1,0,1)$ loses. The conditional scores are 1 and 3/4, giving **7/8 mean**. Even an arbitrary ordered list of fixed affine tests on the three raw bits with an assigned answer per first hit cannot do better. Its first nonempty hit set is the full cube or an affine half. Neither target class of size four is such a half, as checking the 16 affine truth tables confirms. The first nonempty set therefore contains both correct labels. All-empty lists with a constant default also fail.

A first arrival is a real physical pulse. The scoring rule uses the absence of earlier pulses. A physical consumer that acted only on the first arrival would have to implement that dependence. Later pulses still exist in this construction. No persistent in-world latch that excludes every opposite response has been provided.

## Precise change to the claim

The sufficient condition on two answer blocks is zero cross pairing of their rows **pulled back to the same underlying inputs**, together with the same preparation and command hypotheses as before. This is the direct hypothesis on the observations used in the elimination proof. A single common observation time after a shared affine evolution provides it for spatially disjoint blocks. The proofs allow any common delay fixed in advance. Lifting that common cut requires a new check. Both ring examples defeat an unrestricted claim based on spatial separation alone.

The pulse test changes a different condition. The event “this is the first pulse” requires considering more than one affine effect together. The task in B requires a physical effect exclusive to a successful answer. The three timings do not disprove the original conditional inequalities. They make it essential to justify the reading convention from the apparatus and to count every clock, latch, prior contact, audit copy and relay as part of the physical argument.
