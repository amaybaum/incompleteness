# Two permanent readers acquire an early record and lose the key to a later write

**Conditional analytical result** · [Scientific scope][scope] · [#914][issue] · [#1723][use] · [#1973][goal]

**Goal link (§A.47).** Can an observer acquire a record, preserve the history being measured and use the record on time? The answer depends on which input the reader is asked to recover and when. Each site has just a current symbol and its predecessor.

* **Acquisition at tick two.** Each reader starts with a known zero current. Its tick-two current encodes its own tick-one input exactly. In the notation below, $F_2=g(b)$ and $M_2=g(u)$, and both drives are permutations. An exact physical record alone establishes no subsequent act.
* **Writing at tick four.** The tick-three inputs are different demands. Each write subtracts the tick-two symbol and drops it from the reader's pair. The new currents respond to the source at fixed old state, yet the resulting pairs contain no local information about their respective tick-three inputs. Best success is **$1/5$** each and **$1/25$** jointly.
* **Disturbance.** Initially unknown apparatus lags already enter the ring before the intended read. The target trajectory through tick three has the same law as in isolation, yet differs on **$4/5$** of paired starts because $Z_3-Z_3^0=3c$ with $c=-\pi_m$. That change alone cannot measure the cost of acquiring a record. With feedback the two intended statistics are independent of both targets. Isolation had given perfect prediction on the first and $3/5$ on the second for the N1 cube.
* **Action and recovery.** Each prescribed relay succeeds on $1/5$ of starts at tick five. A competing source remains available and reliance on a new record is unverified. At tick six, too late for that act, the nonlinear readers first improve to **$9/25$ and $13/25$** on the tick-three inputs. Their next inputs remain wholly uncertain. The additive control stays at chance on both demands. The model supplies no selector for a later request.
* **Limits of the entropy test.** The bound holds through tick six for both assignments and both local resolutions. Alternating independent histories on this bipartite graph, identical neighbours for sites $0$ and $m$, and the uniform sums in this window limit the test's ability to discriminate between the drives. Granting a free history of past readings can remove the residual uncertainty at particular deadlines. The comparison cannot establish a necessary physical limit on memory.

These statements cover two preparations and two drives through six ticks on the graph below. Probabilities are deductions from supplied weights. All attempts count.

## 1. The physical comparison and the test for an answer

Take the four-cycle $0,1,2,3,0$ with three additional undirected edges $(\ell,2),(m,1),(m,3)$. All seven edges participate at every step. The state at a site is **(current, previous)**. In $\mathbb F_5$ use

$$
y_i(t+1)=g\left(\sum_{j\sim i}y_j(t)\right)-y_i(t-1),
\qquad g(z)=z^3\ \text{or}\ 2z.
$$

In order $(0,1,2,3,\ell,m)$ the initial currents are $(k,0,0,0,0,0)$, with $k=1$ for N1 or $k=0$ for the symmetric start. These are four separate laws. Use the same six independent uniform previous symbols across comparisons, independent of the setting. Each law pays six fixed slots and six free symbols, twelve slots in operation, synchronized updates and the indicated contacts. No free clock signal carries information. There is no branch selection, switching, intervention, reset, referee, extra store or outside readout in the evolution. Zero initial currents give no certified vacancy. The isolated reference uses the same four ring inputs and drive with the probes omitted. Its two unused random symbols integrate out. It has different hardware cost.

The [H5 analysis][h5] and [published cross-check][cross] motivate two separate tests. One concerns the simultaneous entropy score Claude proposed for two disjoint apparatus outputs. The other concerns specific ring statistics one tick after the intended measurement. Regional data, one additional site and experiments with timed connections do not settle this permanent graph. In particular, the four-reader conditioning experiment uses different record holders and a different time origin.

Write $Z_t=y_0(t)$ and $X_t=Z_{t-1}$. Use the following notation for the two readers, their intended statistics and two convenient sums.

$$
 F_t=y_\ell(t),\quad M_t=y_m(t),\quad
 V_t=y_2(t),\quad U_t=y_1(t)+y_3(t),\quad
 D_t=y_1(t)-y_3(t),\quad R_t=Z_t+V_t+M_t .
$$

Thus $S_\ell(t)=V_t$ and $S_m(t)=U_t$. A reader receives just its specified current or local pair at the specified cut. The pair is an upper bound on a decoder at that place, even when the update itself uses less.

**Fixed-view test.** A deterministic exact answer must be constant on every set of starts with the same view. Conversely that condition defines a mathematical decoder on the support. This applies the [fixed-record criterion][meas] with the desired answer as a function of the start, the local state as view and a nonempty answer alphabet. For guessing, take the largest weighted answer cell for each view and sum those masses. Randomizing a response cannot improve this maximum. All ties are allowed. In a joint test the two responses must be fixed functions of their respective views on the same starts. As in [#1967][policy], all histories must admit a common policy. Its binary service theorem does not establish this five-symbol apparatus. A function on a set of views still needs a timely physical implementation.

## 2. One law for all deadlines

Here is a compact specification of the entire history distribution. In particular it gives products, lags and correlations for any cut without refreshing any symbol. At tick one set

$$
 (a,b,c)=(Z_1,V_1,M_1),\qquad (u,d,f)=(U_1,D_1,F_1).
$$

These six variables are independent uniform. Each first current is a fixed value minus its own free lag, and the sum and difference of sites 1 and 3 are an invertible change since 2 is a unit. Ring currents at tick one match the isolated ring. In terms of the six previous symbols $\pi$, one has $a=-\pi_0$, $b=-\pi_2$, $c=-\pi_m$, $f=-\pi_\ell$, $u=2g(k)-\pi_1-\pi_3$ and $d=\pi_3-\pi_1$.

The cube is inversion with $0\mapsto0$. Put $\alpha=1$ for the cube and $\alpha=-1$ for the additive drive. In both cases

$$
 g(g(z))=\alpha z,\qquad g^{-1}=\alpha g,\qquad g(2g(z))=3z .
$$

Set $x=a+b+c$, $p=g(u)$ and $q=g(u+f)$. Name the first two demands $(S,T)=(V_3,U_3)$ and the next two $(B,A)=(V_4,U_4)$. The other abbreviations below are currents or sums at the cuts indicated in the table.

$$
\begin{aligned}
 C&=g(2g(x)+g(b)), &S&=C-b, & n&=3x-c,\\
 T&=2g(2p+q-k)-u, &E&=\alpha u+(\alpha-1)f,\\
 i&=g(S)-g(b), & j&=g(T)-p,\\
 A&=(2-\alpha)g(C)+g(b), & B&=g(T+E)-q,\\
 v&=g(A+i)-S, & w&=2g(2j+k+B)-T,\\
 o&=g(B)-E, & h&=g(v)-i, & r&=g(w)-j.
\end{aligned}
$$

| Tick | $Z_t$ | $V_t$ | $M_t$ | $U_t$ | $D_t$ | $F_t$ |
|---|---|---|---|---|---|---|
| 0 | $k$ | 0 | 0 | 0 | 0 | 0 |
| 1 | $a$ | $b$ | $c$ | $u$ | $d$ | $f$ |
| 2 | $p-k$ | $q$ | $p$ | $2g(x)$ | 0 | $g(b)$ |
| 3 | $b-n$ | $S$ | $n$ | $T$ | $-d$ | $E$ |
| 4 | $j+k$ | $B$ | $j$ | $A$ | 0 | $i$ |
| 5 | $g(A)-b+n$ | $v$ | $g(A)-n$ | $w$ | $d$ | $o$ |
| 6 | $r-k$ | $g(w+o)-B$ | $r$ | $2g(2g(A)-b+v)-A$ | 0 | $h$ |

Each local pair uses successive entries in descending time order. Sites 1 and 3 have $(U_t+D_t)/2$ and $(U_t-D_t)/2$ respectively. For a direct check, the drive inputs at $0,2,m$ are $U_t,U_t+F_t,U_t$ and those at $1,3,\ell$ are $R_t,R_t,V_t$. This includes the closing edge $3,0$. The differences $Z_t-M_t$ and $D_t$ each obey $e_{t+1}=-e_{t-1}$. In particular $Z_3+M_3=6x-a-c=b$, so $R_3=C$. Hence $U_4=2g(C)-2g(x)=(2-\alpha)g(C)+g(b)$, as stated.

**Independent inputs throughout the calculation.** Equivalently take

$$
 (S,b,n)\qquad\text{and}\qquad(u,T,d)
$$

as two independent triples of independent uniforms. Indeed at fixed $b$, the map $x\mapsto S$ is bijective, $c=3x-n$ and $a=x-b-c$. At fixed $u$, the map $f\mapsto q\mapsto T$ is bijective. These are coordinate changes on all starts. The first triple supplies odd ticks of $0,2,m$ and even ticks of $1,3,\ell$. The second supplies the remaining random entries. Every choice of the six symbols has weight $5^{-6}$. Summing over later outputs of this table restores every prefix law, because each start has exactly one continuation. No independence of successive reads was imposed.

## 3. What survives of the intended history?

Use a superscript $0$ for the isolated ring in the **same** setting, including when $k=1$. Direct substitution gives

$$
 Z_3^0=3(a+b)-a=x+b+2n,\qquad
 X_3^0=X_3=p-k,\qquad
 S^0=-Z_3^0,\qquad T^0=\psi_k(u)=2g(2g(u)-k)-u .
$$

For the cube, $\psi_0=0$ and $\psi_1$ on $0,1,2,3,4$ gives $(3,1,3,1,2)$. For the additive rule $\psi_k=k$. In isolation $Z_3^0,X_3^0$ are independent uniforms. Knowing $S^0$ determines the first. The best success on the second from $T^0$ is $3/5$ for the N1 cube, with two double ties and one singleton, and $1/5$ otherwise. The corresponding conditional entropy sums are $4/5$ bit and $L=\log_2 5$ bits.

**Switched calibration.** With two initially isolated zero-current probes the tick-two currents return to zero since $g(0)=0$. Coupling for $2\to3$ and $3\to4$ leaves the ring unchanged through three and writes $g(S^0),g(T^0)$ at four. The random reader currents at three kick the ring on the update to four. This explains the earlier prediction rates and their target deadline. The calibration supplies external timing absent here.

**Full joint laws.** In the permanent system $Z_3=b-n$ is uniform even given $S,b$. The two independent triples give

$$
 (Z_3,X_3,S,T)\ \text{uniform on all }5^4\text{ tuples}.
$$

In isolation there are only $25$ tuples, each of mass $1/25$, with the constraints above. The total variation distance is $1-25/625=24/25$. Even delivering both actual intended statistics for free would not restore the predictive relation.

**Matched starts.** Although $Z_3-Z_3^0=3c$, the trajectory $(Z_0,Z_1,Z_2,Z_3)$ has identical law in the two models. Its last three entries are independent uniform in each, by the free $b$ in $Z_3^0$ and the free $b+c$ in $Z_3$ at fixed $a,u$. Pairing the starts exposes the following differences.

| Equality with the paired reference | Exact condition | Probability |
|---|---|---|
| Entire ring through tick 1 | Always | 1 |
| Entire ring through tick 2 | $c=f=0$ | $1/25$ |
| Target through tick 3 | $c=0$ | $1/5$ |
| $S=S^0$ alone | $C=3(a+b)$ | $1/5$ |
| $T=T^0$ alone | $q=0$ | $1/5$ |
| Both $Z_3,S$ | $c=b=0$ | $1/25$ |
| All four entries of the comparison tuple | $c=b=q=0$ | $1/125$ |
| Entire ring trajectory through tick 3 | $c=b=f=u=0$ | $1/625$ |

For $S$ alone the uniform $n$ masks $S^0$ at fixed $S,b$. At $c=0$, equality requires $g(2g(x)+g(b))=3x$, hence $b=0$. For $T$, the shift of the input sum is $q$, since the tick-two value at 2 changed from $p$ to $q$ and $m$ adds $p$. This shows why cancellation can mask two changes. Already at tick two the isolated equality $V_2=Z_2+k$ has become a relation of independent uniforms. The earliest disturbance is the unsolicited tick-one contact entering tick two. The earliest target change is a tick later.

## 4. Acquisition and prediction at tick four

### What the reader loses

| Site | Old pair at 3 | Pair at 4 | Pair at 5 | Pair at 6 |
|---|---|---|---|---|
| $\ell$ | $(E,g(b))$ | $(i,E)$ | $(o,i)$ | $(h,o)$ |
| $m$ | $(n,p)$ | $(j,n)$ | $(g(A)-n,j)$ | $(r,g(A)-n)$ |

At $\ell$, $S$ is uniform for every old pair. At $m$, $T$ is uniform for every old pair. The earlier $f$ and $c$ are individually independent of the respective old pair. The pair includes every local clue still present. Even at earlier cuts $(g(b),f)$ and $(p,c)$ were independent of the respective demands. Holding $b,E$ fixed while varying $S$ changes $i$. Holding $n,p$ fixed while varying $T$ changes $j$. One can hold either of sites 1 and 3 fixed in the latter write by varying $d$ appropriately. These are reachable contrasts, since the two triples are free. They test actual input sensitivity without introducing another intervention.

Given the outgoing lag **as well as** the new current, $S=g^{-1}(i+g(b))$ and $T=g^{-1}(j+p)$ would be exact. Each outgoing lag is uniform with probability $1/5$ for each value, and independent of the respective incoming statistic. The new current alone leaves all five answers equally likely. Including the surviving lag $E$ or $n$ does not help either reader. For example, fixing $i,E$, each proposed $S$ gives a unique possible $b$ from $g(b)=g(S)-i$. At fixed $j,n$ each proposed $T$ gives a unique $p=g(T)-j$. These are collisions for every view. The fixed symbols before a write and the symbols after it cannot all be used at once.

The outgoing lag $p$ at $m$ also gave $X_3$ and $T^0$ exactly. At four that site loses $X_3$ and, for the N1 cube, loses the nonconstant $T^0$ too. In the cube case the other reader has $E=u$ and hence a copy of $X_3$. Moving the assignment would change the comparison. If both local pairs at four were pooled, $T$ and $X_3$ would be exact for both drives. For the cube use $E=u$ and $j$. For the additive drive solve $E=T+u-k$, $j=2(T-u)$. Even this pooling leaves $S$ and $Z_3$ individually uniform. There is no pooled recipient.

### Scores on the same attempts

Use the reference calibrations $D_\ell=g^{-1}(i)$ and $D_m=g^{-1}(j)$. For the actual labels success means respectively $b=0$ and $p=0$. Both calibrations are right **and the target has changed** on $4/125$ of starts, since $c$ is independent of $b,p$. For the reference labels $S^0$ has an independent mask $-2n$ given $i$, and $T^0$ is independent of the uniform $j$. The two current-only events use separate triples.

| Requested answers at 4 | Rule | Success at $\ell$ | Success at $m$ | Both correct |
|---|---|---|---|---|
| Actual $S,T$ | Calibration, or any total local recodings of current or pair | $1/5$ | $1/5$ | $1/25$ |
| Reference $S^0,T^0$ | Calibration | $1/5$ | $1/5$ | $1/25$ |
| Reference $S^0,T^0$, N1 cube | Best current-only recodings | $1/5$ | $2/5$ | $2/25$ |
| Reference $S^0,T^0$, N1 cube | Best joint result from separate pairs | $1/5$ | $2/5$ | $66/625$ |
| Reference $S^0,T^0$, other settings | Best current or pair recodings | $1/5$ | 1 | $1/5$ |
| Actual $Z_3,X_3$ | Any total local recodings of current or pair | $1/5$ | $1/5$ | $1/25$ |
| Reference $Z_3^0,X_3^0$ | Any total current-only recodings | $1/5$ | $1/5$ | $1/25$ |
| Reference $Z_3^0,X_3^0$ | Best joint result from separate pairs, cube | $1/5$ | $1/5$ | $9/125$ |
| Reference $Z_3^0,X_3^0$ | Any total pair recodings, additive | $1/5$ | $1/5$ | $1/25$ |

In each row, writing the three success entries as $a_*,b_*,c_*$, the other masses are $a_*-c_*$ for only $\ell$, $b_*-c_*$ for only $m$, and $1-a_*-b_*+c_*$ for neither. In particular the first row has $4/25,4/25,16/25$ respectively. The probabilities for a constant $T^0$ reflect prior knowledge. The reference joint optimizations allow different fixed policies for the two different tasks.

For actual $S,T$, condition on $i,n$ and the entire second triple. Then $S$ is still uniform. The same is true for $Z_3=b-n$ separately since $b$ is uniform given $i$. The $m$ decision and its correctness are fixed under this conditioning. This proves the joint entries even with both own slots. For the reference tasks, marginal ties can interact, as detailed below.

For the actual and reference prediction tasks the history entropy sum is $2L$ at four, including with each own pair. To apply the switched decoder literally, predict $-D_\ell$ for the first target and invert the fibres of $\psi_k$ at $D_m$ for the second, guessing $p-k$ at one preimage. In N1 the cube fibres at $1,2,3$ give respectively $\{0,1\},\{3\},\{2,4\}$ as possible $X_3$ in isolation. For the other settings all five answers tie at the sole admissible value. Choose the least representative in ties. With off-support readings counted as failure, the second success is $s/25$ and joint success $s/125$, where $s=3$ for the N1 cube and 1 otherwise. Indeed $D_m$ and $X_3$ are independent uniforms. A fixed fallback such as zero makes the decoder total and gives $1/5$ and $1/25$. No invalid reading was dropped.

### Why two separate pair decoders can correlate reference successes

This check guards against multiplying two marginal optima. Put $K=x+b$, so $Z_3^0=K+2n$. In the additive case $K=2S$ is uniform given $i$. For the cube the following one-dimensional table will also be useful for the relay and return. For $S\ne0$ divide $b$ by $S$. In each column substitute into $C=S+b$, $2g(x)=g(C)-g(b)$ and §2.

| $b/S$ | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| $x/S$ | 2 | 1 | 3 | 1 | 2 |
| $AS$ | 1 | 4 | 0 | 1 | 4 |
| $iS$ | 1 | 0 | 3 | 4 | 2 |
| $v/S$ | 2 | 3 | 1 | 4 | 0 |
| $hS$ | 2 | 2 | 3 | 0 | 3 |

For $S=0$ one has $x=0$, $A=2g(b)$, $i=-g(b)$, $v=b$, $h=2g(b)$. Thus $K$ is uniform at $i=0$. At each $i\ne0$ the five equiprobable values of $iK$ with multiplicity are $0,1,2,2,4$. The sign change for $S^0$ just relabels answers.

In the cube, $\ell$ sees $i,u$ while $m$ sees $j,n$. Here $j$ is independent of $(i,K,n,u)$. First fix any $j$ and even grant it to $\ell$ for an upper bound. The $m$ rule partitions $n$ into bins according to its guess for a function of $u$. If the correct bin has size $z$, the first reader knows which bin would make $m$ correct. It must guess $K+2n$ or its negative.

* At $i=0$ the best joint probability conditional on $u,i,j$ is $z/25$.
* At nonzero $i$ it is $(z+1)/25$ for $0<z<5$, and $z/25$ for $z=0,5$. Relative to one count per $n$ there is one double and one missing value. The missing value is a fixed nonzero translation from the double in the $n$ coordinate. Some member of any proper nonempty bin exits it under that translation, since a nonzero shift cycles through all five symbols. Place the double there and the missing value outside.

Averaging over $i$ and $u$ gives

$$
 \frac{1}{125}\sum_y w_y\left(z_y+\frac45\,\mathbf 1_{0<z_y<5}\right),
$$

where $w_y$ counts the $u$ values requiring answer $y$ at $m$. For $X_3^0$ all weights are one. Five singletons attain $9/125$. For the nonconstant $T^0$ the positive weights are $2,2,1$. Splitting all five $n$ values between the two modes gives $(10+16/5)/125=66/625$. Including the singleton weight loses at least one in the linear term for at most $4/5$ extra. No zero-weight bin helps. For a constant $T^0$ the full bin is best. These bounds are attained with fixed bins independent of $j$, for example one singleton and its complement for the two modes. The first decoder uses the indicated maximizing placement with ties fixed in advance. No side information or trial selection is needed. This correlation of successes gives no individual gain on $Z_3^0$.

## 5. Does the write drive a correct action?

The second read and the proposed action occur on the **same** transition $4\to5$. The complete receiving inputs give

$$
 y_2(5)=g(A+i)-S=v,\qquad
 y_1(5)=g(j+k+B+j)-(T-d)/2=(w+d)/2,\qquad
 y_3(5)=(w-d)/2 .
$$

The strict requests are $g(g(S))=\alpha S$ at 2 and $g(g(T))=\alpha T$ at 1, also checked at 3. There is no extra input for an instruction.

**Accuracy.** Since $A+i=(2-\alpha)g(C)+g(S)$, the free $C=S+b$ at fixed $S$ makes $v$ uniform. The lag at 2 after this act is $B$ from the other triple. The uniform independent $d$ masks the two individual side outputs, and their new lag is $A/2$ from the other triple. Thus each strict response succeeds on $1/5$, and no fixed recoding of the current or complete local output pair improves it. Each correct label varies on every output fibre.

More explicitly, site 2 is correct exactly when $b=2S$, by the table in §4 or $v=2b$ in the additive case. Site 1 is correct exactly when $d=2\alpha T-w$, and site 3 when $d=w-2\alpha T$. The two side acts are both correct for $w=2\alpha T$ and $d=0$. The additive formulas and the six cube directions in §6 give $w$ uniform at fixed $T$. Thus sites 1 and 3 are jointly correct on $1/25$. Site 2 uses independent inputs, so either designated pair with site 2 succeeds on $1/25$ and all three on $1/125$. Each pair has only-first and only-second masses $4/25$ each and neither mass $16/25$.

**Dependence with competing inputs fixed.** Because $g$ is a permutation, any reachable change of one delivered value at fixed other arguments changes the current. Reachability is substantive.

* At 2 the other two currents are both $A/2$ and the subtracted lag is **already $S$**. In the additive case $A=S+3b$ fixes $b$ given $S$, hence fixes $i$. In the cube, take $S=1$ and $b=0$ or 3. Then $A=1$ in both, $i=1,4$ and $v=2,4$. Fix $n$ and the entire other triple throughout, including the receiving current $B$. These are genuine histories. Neither output is correct. In fact every strict success in the cube has unique $i$ at fixed $A,S$, by the $AS$ row for $b=2S$, and by $A=2g(b)$ when $S=0$.
* To follow both contacts, keep the first history of that comparison and instead vary $S$ from 1 to 4 at $b=0$. The old reader pair is unchanged, $i$ changes from 1 to 4, and $v$ changes from 2 to 3. Now the lag and $A$ also change. The two contrasts have a common start but give no isolated change of the requested answer through the reader.
* At 1 and 3 the competing current $Z_4=j+k$ fixes the delivery $j$. No matched alternative delivery exists for either drive. This parallel route is built into the identical neighbour sets of 0 and $m$. Moreover the recipients' earlier currents share $T$ as their sum, and both receive $B$. A change in $T$ at fixed $p,n$ reaches $j$ but also its duplicate and potentially the other arguments.

The lag and duplicate prevent an inference from two sensitivity tests to reliance. Deleting a term on paper would change the equation without supplying another reachable history. Failure of exact relay and of exact local recoding excludes these particular services. Which alternative services might rely on a new record remains unresolved.

## 6. Second read, loss and return

The second labels $B,A$ are individually uniform. Each varies through all five values at every fixed value of its own first label because $S,B$ belong to independent triples, as do $T,A$. These are genuinely different demands. There can still be cross-reader correlations.

At $\ell$, $B$ is uniform given $E$. At $m$, $A$ is uniform given $n$. For the cube $E=u$ and $B=2p-g(T+u)-k$. For the additive rule $B=2u+2k$ and $E=4u+3f$. Uniformity of $A$ follows at fixed $b$ from the free $S$. Thus the second labels are unknown even given the full old pairs at four. Varying the appropriate label at fixed old pair changes $o=g(B)-E$ or $M_5=g(A)-n$. As before, the outgoing symbols $E,n$ would suffice with the new outputs. Instead they are overwritten. The new currents are independent of the respective second labels, and the surviving lags $i,j$ add no help. The direct inverse calibrations succeed exactly for $E=0$ and $n=0$, respectively, hence each on $1/5$ and both on $1/25$.

**Following the same attempts through both contacts.** Both first calibrations require $b=u=0$. Adding both second calibrations requires $n=0$ and $E=0$. This has probability $1/125$ in the cube since $E=u$, and $1/625$ under addition since now $f=0$ is required too. Requiring also the strict actions at 2 and 1 imposes $S=0$ and $d=2\alpha T-w$. Those impose a further factor $1/25$ in either case. The resulting probabilities are $1/3125$ and $1/15625$ respectively. These coincidences include lucky matches. No delivery or relay failures are removed from the denominator.

At five $i,j$ remain as previous slots. The first demands are still wholly uncertain. At six $o,M_5$ remain as previous slots, still independent of the respective second demands. The new currents $h,r$ belong to the first demand's triple in each case. Their information comes back from the recipients.

### Exact return laws

For direct checking, the additive substitution in §2 gives

$$
\begin{aligned}
 A&=S+3b,& v&=2b,& h&=b-2S,\\
 E&=4u+3f,& T&=3u+3f+k,& j&=4u+f+2k,\\
 B&=2u+2k,& w&=2u+2k,& o&=2f+4k,\qquad r=2k-f .
\end{aligned}
$$

Here $h$ is independent of $S$ and $r$ independent of $T$. For the cube, the table in §4 gives $h$ uniform, $S$ uniform at $h=0$ and at each $h\ne0$ the five equally weighted entries of $hS$ are $0,2,2,3,3$.

To check the cube at $m$, write $q=2g(T+u)-2p+k$. Then

$$
 B=2p-g(T+u)-k,\qquad R_4=2g(T)-g(T+u),\qquad
 w=2g(R_4)-T,\qquad r=g(w)-j .
$$

For $u\ne0$ take $\lambda=u$ and direction $t=T/u$. In direction $\infty$ take $u=0$, $\lambda=T\ne0$. The relation $g(\lambda z)=\lambda^{-1}g(z)$ gives the table directly. Each column has probability $4/25$, equally divided over $\lambda=1,2,3,4$. At the remaining origin of probability $1/25$, $j=w=r=0$ and $o=-k$.

| Direction $t$ | 0 | 1 | 2 | 3 | 4 | $\infty$ |
|---|---|---|---|---|---|---|
| $\lambda j$ | 4 | 0 | 2 | 1 | 3 | 1 |
| $\lambda(B+k)$ | 1 | 4 | 0 | 3 | 2 | 4 |
| $\lambda R_4$ | 4 | 4 | 4 | 0 | 3 | 1 |
| $w/\lambda$ | 3 | 2 | 1 | 2 | 0 | 1 |
| $\lambda r$ | 3 | 3 | 4 | 2 | 2 | 0 |
| $o/\lambda$ for $k=0$ | 0 | 3 | 4 | 1 | 2 | 4 |
| $o$ for $k=1$ in order of $\lambda$ | 4133 | 1401 | 3210 | 2022 | 0344 | 2130 |

For example, setting $a_*=\lambda(B+k)$ yields $o=\lambda g(a_*-k\lambda)-u$. For fixed $T\ne0$ the ratios $w/T$ are $2,3,4,0,1$ in directions $1,2,3,4,\infty$. At $T=0$, $w=3u$. This proves the independence used in §5. The variable $r$ is uniform. At $r=0$ the label $T$ is uniform. At each $r\ne0$, $rT$ takes $0,1,3,3,3$ with multiplicity.

**What returns.** The inputs to the last write are $v,i$ at $\ell$ and the sum $w$ with lag $j$ at $m$. Each input by itself is uninformative about the respective first label. The lag stores a masked value. The return includes the recipients' previous slots and parallel routes as well as the read current. Under addition, $(v,i)$ would recover $b,S$ and $(w,j)$ would recover $u,T$. The actual updates discard that access.

For the cube the map $(S,b)\mapsto(v,i)$ is bijective. The four nonzero products $vi$ distinguish four directions in §4 including $S=0$, and the two axes and origin distinguish the rest. At $m$, $wj=2$ merges directions $0,2,3$ with distinct $Tj=0,4,3$. There are four such triple cells, one for each nonzero $j$. All other occupied cells are singletons by the table, giving best success $(25-4\cdot2)/25=17/25$ from $(w,j)$ before the update. Even the two separate incoming currents add only the independent $d$. These decodings of the inputs would require a different operation. The only actual responses are $h,r$. The cube's partial recovery cannot be credited to continuous holding of a readable answer or to one uniquely established path.

### Best errors from the local state

Use the same history before any request. The table gives probabilities of error, with joint error meaning **at least one wrong**. It holds for the pair and for the current alone. At four the second demand is a diagnostic of the value on the source at that cut, before the second write.

| Local state and setting | First label | Second label | Both together | One fair independent request |
|---|---|---|---|---|
| Either site at 4 or 5, all settings | $4/5$ | $4/5$ | $24/25$ | $4/5$ |
| Either site at 6, additive | $4/5$ | $4/5$ | $24/25$ | $4/5$ |
| $\ell$ at 6, cube | $16/25$ | $4/5$ | $116/125$ | $18/25$ |
| $m$ at 6, cube | $12/25$ | $4/5$ | $112/125$ | $16/25$ |

Indeed the posterior at each site factors between the two triples. The second demand always has five tied possibilities. For the first at six the cube gives five ties on the zero observation, two maximizing answers $2/h,3/h$ at nonzero $h$, and the unique maximizer $3/r$ at nonzero $r$. The first successes are $(1+4\cdot2)/25$ and $(1+4\cdot3)/25$. Joint success within one reader is one fifth of first success.

Fix the lower representative on ties and use only the current at six. The two readers get their first demands right together on $117/625$ in the cube by independence of the triples, and on $1/25$ under addition. This is optimal even with pairs. Given $h$, conditioning further on the second triple and $M_5$ leaves the posterior of $S$ unchanged, since $M_5=g(A)-n$ has a free mask. The $m$ success event is then fixed and is independent of $h$ before conditioning. Thus its probability multiplies an upper bound of the best $\ell$ success. No such mathematical decoding demonstrates a physically selectable response. There is no request wire or controller.

## 7. Same-time entropy and optimal local guesses

The primary assignment scores

$$
 Q_t=H(Z_t\mid F_t)+H(X_t\mid M_t).
$$

Reverse the two readers for a separate control. For the pair version append only that reader's own lag. No target, deadline or assignment depends on a reading. The proposed bound is $Q_t\ge L$.

**Marginals.** In every setting, $H(Z_t)=L$ throughout ticks 1–6, $H(X_1)=0$, and $H(X_t)=L$ for ticks 2–6. Each reader current has entropy $L$, and each own pair has entropy $L$ at 1 and $2L$ thereafter. The targets are independent within a cut by §2. For compactness, each entry below gives the status of the two predictions in order $(Z_t,X_t)$. The key specifies conditional entropy, mutual information, best success and all ties. The score is the sum of the two conditional entropies.

| Status for a target | Conditional entropy | Mutual information | Best success | Maximizing answers |
|---|---|---|---|---|
| K, fixed by preparation | 0 | 0 | 1 | $k$ |
| U, unknown uniform | $L$ | 0 | $1/5$ | All five |
| D, determined from record | 0 | $L$ | 1 | Unique |
| J, information about $j+k$ via $o$ | $L-I_J$ | $I_J$ | $P_J$ | From the conditional rows below |
| R, information about $r-k$ via $o$ | $L-I_R$ | $I_R$ | $P_R$ | From the conditional rows below |

| Tick | Primary currents, both drives | Primary pairs, cube | Primary pairs, additive | Reversed currents **or** pairs, cube | Reversed currents **or** pairs, additive |
|---|---|---|---|---|---|
| 1 | U K | U K | U K | U K | U K |
| 2 | U U | U U | U U | D U | D U |
| 3 | U U | U D | U D | U D | U U |
| 4 | U U | U U | U U | D U | D U |
| 5 | U U | U D | U D | U J | U U |
| 6 | U U | R U | D U | D U | D U |

For the two partial rows in the cube, the exact values are

| $k$ | $I_J$ | $P_J$ | $I_R$ | $P_R$ |
|---|---|---|---|---|
| 0 | $8/25$ | $9/25$ | $8/25$ | $9/25$ |
| 1 | $(6\log_2 3+6)/25$ | $12/25$ | $(3\log_2 3+10)/25$ | $11/25$ |

Hence the current-only primary score is $L$ at 1 and $2L$ thereafter. For every column U K is trivial equality, D U and U D are informative equality, U U gives $2L$, and the partial entries give $2L-I_J$ or $2L-I_R$, strictly above $L$. No comparison needs a floating threshold.

### Why these entries, including the earlier local symbols

1. In the primary current comparison each observed current belongs to the other triple from its target. Any extra lag comes from the target's triple. In the reversed comparison the current comes from the target's triple and the lag from the other. No extra lag helps in the reversed assignment.
2. Odd $Z_t$ is uniform even given $F_{t-1}$. At three and five this follows from the free $n$. Also $Z_t$ and $M_t$ at every odd tick are independent uniforms. At one this is immediate. At three their sum is $b$, uniform independent of $n$. At five their sum is $2g(A)-b$, uniform because $A$ is uniform at fixed $b$. Given $S,b$, the independent $n$ makes $M_5=g(A)-n$ uniform. These facts handle odd targets as currents and as previous values. In particular at least one genuinely unknown uniform term survives in every scored pair.
3. Even $Z_t$ is $M_t$ plus the known shift $-k,+k,-k$ at 2,4,6. Thus $m$ knows $Z_t$ in the reversed assignment at these cuts, and knows $X_t$ from its lag at 3 and 5 in the primary pair assignment. At two $F_1=f$ is independent of $Z_2$. At three $F_3=E$ determines $X_3$ for the cube, while the additive $3f$ masks it. At four $F_3$ is independent of $Z_4$. For the cube $j$ is uniform given $u$, and for the additive rule the coefficient rows of $E,j$ in §6 are independent. At five and six the remaining comparisons are $o$ with $j+k$ and $r-k$. In the additive case $o$ is independent of $j$ and determines $r$.
4. Every actual earlier slot at a reader is zero with certainty at tick one, and otherwise has each value with probability $1/5$. It is independent of the current by the two triples. Given any value of the lag, a current-based posterior in the reversed columns is unchanged. In the primary pair columns, at each lag value the other slot contributes no information. U gives a uniform posterior, D gives the indicated deterministic shift or inversion, and R uses the exact conditional frequencies below. Thus at ticks 2–6 each ordered local pair has mass $1/25$. These weights refer to the actual local symbols, without any common public record.

### Conditional rows for the cube

The last rows of §6 imply that $o$ is uniform for both $k$. For $k=0$, given $o=0$ both $j$ and $r$ are individually uniform. At each nonzero $o$, the five equiprobable entries with multiplicity for $o\cdot j$ are $(0,1,1,3,4)$. For $o\cdot r$ they are $(0,1,2,4,4)$. These are separate marginal lists.

For $k=1$, entries below are counts out of five conditional on each displayed $o$. Columns within a vector are values $0,1,2,3,4$ before the target shift.

| $o$ | Counts for $j$ | Counts for $r$ |
|---|---|---|
| 0 | $(1,0,0,3,1)$ | $(1,3,1,0,0)$ |
| 1 | $(2,0,1,1,1)$ | $(1,0,1,2,1)$ |
| 2 | $(0,3,1,0,1)$ | $(1,0,2,1,1)$ |
| 3 | $(0,1,2,1,1)$ | $(1,2,1,0,1)$ |
| 4 | $(2,1,1,0,1)$ | $(1,0,0,2,2)$ |

For example, $o=0$ occurs at $(t,\lambda)=(1,3),(2,4),(3,2),(4,1),(\infty,4)$. Reading $\lambda j,\lambda r$ and dividing by $\lambda$ gives the first row. The columns in each block total five apiece. If the five counts at $o$ are $n_z$, the row entropy is $L-\sum_z n_z\log_2 n_z/5$, with a zero term for zero counts. Weight each row by $1/5$. Equivalently mutual information is $\log_2(\prod_{o,z:n_z>0} n_z^{n_z})/25$. The best success is the sum of row maxima divided by 25. Every maximal column is a tie, with $+k$ for J or $-k$ for R. These rows include all observations, even when nothing is learned.

### What free memory would change

As a check, grant each reader a separate complete catalogue of **its own** currents up to the deadline. This would require access beyond the two slots. The resulting analyst scores for either drive are

| Assignment | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---|---|---|---|---|---|
| Primary | $L$ | $2L$ | $L$ | $L$ | $L$ | 0 |
| Reversed | $L$ | $L$ | $L$ | $L$ | 0 | $L$ |

Indeed $f,E$ together recover $u$ for either drive and hence the entire relevant second-triple trajectory at 0. No $\ell$ history reveals the independent $n$ or resolves an odd target at 0. At $m$, $c,n$ recover $x$ but leave $b$ uniform. They cannot resolve $Z_3$. At five $M_5,n$ recover $A$ and

$$
 A=(4\alpha-2)g(x)+2\alpha g(b)
$$

recovers $b$ given $x$, thus $Z_5$. Earlier even values of $M_t$ already give the even targets. Through four the missing $b$ is independent of the available $m$ history at three and four. At two the free $a$ is independent of $c,p$. This proves the catalogue rows. The zero scores use unprovided earlier copies. Even a pooled view of both pairs at three would give $b,n,p$ and both targets immediately, by changing the recipients.

## 8. What the test establishes physically

**Derived for these histories.** Permanent feedback changes the ring correlations before the intended read. The reader then loses the very lag needed to invert that read. At tick six the nonlinear rule combines two inputs which separately have no information about the earlier demand, yielding partial information. An uninterrupted readable copy is unnecessary for this return. Recognizing this distinction matters for [#1958][guide] and for specifying an admissible regime under [#1602][regime].

**Checks against earlier counterexamples.** Recovery of a spent input in [#1955][return] and bypass of a working switch in [#1961][bypass] motivate following the lag and the duplicate all the way to the recipient. [#1969][calibration] separates exact disturbance from lost function. Here the target law survives even while the predictive relation fails. The vacancy failure in [#1971][vacancy] rules out inferring an empty apparatus from readiness symbols alone. The four earlier controls on [holding][holding], [surviving correlations][survival], [commitment][timing] and [ordinary transport][ordinary] explain why this comparison counts all copies at the required cut, keeps one joint law through the later request and distinguishes classical response from quantum structure. Their affine, loading or message hypotheses have not been assumed for the cube.

**Premises and removal tests.** Fixed-view collisions and reachable response contrasts require only forward histories and specified local access. A collision survives any reweighting positive on the same support, while the numerical probabilities and exact masking use the product-uniform starts. Division by two, the drive identities and permutation inverses enter the reductions above. Given two full successive slices a previous slice can be recovered by subtraction even without invertible $g$. No local access to that global inverse follows, and none is needed for the forward argument. Only the finite recorded window and finite observer capacity are used. A larger exterior leaving those inputs unchanged, or irreversible evolution elsewhere, would leave this calculation intact. Linearity is used in the additive control's coefficient tests. No finite total universe, fundamental reversibility or microscopic linearity is required.

**First unresolved link.** The initial law, apparatus graph and timing are supplied. A physical source for the joint preparation and independently justified record and action interfaces is missing. A different encoding on the same output cannot repair the displayed collisions. Extending memory, providing a selector, changing timing, changing preparation or choosing another graph changes the test. No general restriction on all preparations, necessity of switching or resource-matched cost of measurement follows.

For [#1973][goal] this addresses one measurement dependency. The probabilities sum over classical starts and the transitions compose as ordinary functions. No derivation of coherent addition, serial amplitude composition, relative phases or Born selection follows. The definite histories admit a commuting representation with unrestricted storage. A complete operational qubit, independent checking, compatible later instruments, physical necessity and a matched quantum separation are open. **Physical measurement sourcing remains NOT PASSED.** P-C remains unresolved. F2-B stays deferred.

[scope]: https://github.com/amaybaum/incompleteness/blob/cbf7d24cafb1887efb737866802aac12a1616d86/verification/programmes/oi-qm/reconstruction/autonomous-readers-914/SCOPE.md#L1
[issue]: https://github.com/amaybaum/incompleteness/issues/914
[use]: https://github.com/amaybaum/incompleteness/issues/1723
[goal]: https://github.com/amaybaum/incompleteness/issues/1973
[guide]: https://github.com/amaybaum/incompleteness/issues/1958
[regime]: https://github.com/amaybaum/incompleteness/issues/1602
[h5]: https://github.com/amaybaum/incompleteness/blob/90f26b19621ab5e11f103cf3340172f0a4647c41/research/h5-review-handoff/advisory/H5-r4-technical-assessment.md#L1
[cross]: https://github.com/amaybaum/incompleteness/blob/85abc7ead6d7cecfc80e2ce62630008422397ab1/research/h5-review-handoff/claude/reviews/REVIEW-r4-technical-assessment.md#L1
[meas]: https://github.com/amaybaum/incompleteness/blob/b56d24bc8297bca63890fc96e0e479a7d1b08310/verification/programmes/oi-qm/reconstruction/meas-rec-914-20261206/lean/MeasRec.lean#L43-L56
[policy]: https://github.com/amaybaum/incompleteness/blob/0c1f437e85598ad0d027d81a6f44b261ca5aa3b7/verification/programmes/oi-qm/reconstruction/record-use-914/RecordUse.lean#L180-L307
[return]: https://github.com/amaybaum/incompleteness/pull/1955
[bypass]: https://github.com/amaybaum/incompleteness/pull/1961
[calibration]: https://github.com/amaybaum/incompleteness/pull/1969
[vacancy]: https://github.com/amaybaum/incompleteness/pull/1971
[holding]: https://github.com/amaybaum/incompleteness/pull/1975
[survival]: https://github.com/amaybaum/incompleteness/pull/1976
[timing]: https://github.com/amaybaum/incompleteness/pull/1977
[ordinary]: https://github.com/amaybaum/incompleteness/pull/1978
