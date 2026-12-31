# How old is the receiver?

The size of the receiver at the date of the experiment does not specify its initial information. Here an earlier birth by itself changes what one site can learn. A second construction tests whether this is solely an artifact of conditioning on a real variable.

## 1. Trace the past before bounding the future

Use the infinite binary cubic rule of [NATIVE](../renewal/NATIVE.md) from two independent fair slices. Each consecutive pair again has this law, in both directions. Write $Y_t$ for the origin current at any integer date on the passive trajectory. The quantity below is defined on that trajectory even for policies which later disturb it. This is a **different** second stream from [CONE](../renewal/CONE.md).
$$
 J=Y_0,\qquad Z=J+0.Y_1Y_3Y_5\ldots,\quad
 V=0.Y_{-2}Y_{-4}Y_{-6}\ldots,\qquad X=Z-V
$$
where the fractions are binary. The forward origin stream is iid fair. At each date $t\ge0$ there is a new independent pivot at initial current $te_1$ with a unique shortest path to the origin. For any profile $b$, $M_t(v)=b_{v_1-t}$ solves the recurrence at every integer date by pair cancellation. Masks supported at positive indices flip selected past origin readings without changing the forward stream. Adding each fixed mask preserves the prior by invariance on finite cylinders.

At dates $-1,0$ remove the wave with $b_{2j}=Y_{-2j}$ for $j\ge1$ and all other entries zero. Call the resulting pair $W$. It determines $Z$. The removed digits of $V$ and $W$ reconstruct the original field. Flipping any finite set of these digits leaves $W$ unchanged and preserves the prior, so $V$ is uniform independent of $W$. In particular $Z$ is uniform on $[0,2)$ and independent of $V$. Neither a mask nor computation of the whole infinite past is a physical gate here.

Use the version of conditioning on $X=x$ for $0\le x\le1$ in which $W$ has density $2\mathbf1_{[x,x+1)}(Z)$ relative to its original law and $V=Z-x$, with trailing zeros at dyadics. This follows by changing variables in the independent uniform $V$ at fixed $W$. The unconditional $X$ also takes values outside the interval. These conditional laws are a specification of ensembles. Finite edits almost surely cannot command an exact $x$. There are only countably many finite flip sets. The union of their inverse images of a prior-null event is null, even for data-dependent choices. Finitely many local changes at finite times still differ on a finite set when propagated to a common date by the finite-speed inverse. This rules out that particular preparation route.

## 2. A sharp formation bound

Take all receiver resources to start at date $-T$, in a radius-$a$ ball at the origin with independent ready information. From then on include every contact, sensor footprint, helper, growth front and edit in its unit-speed future. This includes receiver formation, survival, clocks, waste, hidden controller state and any influence that can return. For each such contact at $(v,t)$,
$$
               v_1-t+1\le a+T+1 .
$$
The one accounts for the previous slot. More generally take the largest such bound over **all** ancestral sources, including their offsets. Earlier correlations require tracing earlier ancestry. Resetting memory without clearing its environmental effects need not reset this cost. The bound is about possible contacts, not the physical diameter today.

Put $L=\lfloor(a+T+1)/2\rfloor$. A difference in any digits after $L$ of $V$ is an outgoing profile zero at all these contacts in both slots. Couple common policies and their randomness. Equal pasts give matched replacements inside the cone. Outside, the passive update advances the wave difference. Thus all transcripts, including missing records and adaptive actions, are common channels of $(W,V_{1:L})$. This is the time-shifted deterministic argument of [Cone.lean](../renewal/Cone.lean), with the formation premise and probability calculation here on paper. A change in the update or an additional channel carrying historical data must be checked afresh.

For distance $d=|x-y|$ the exact supremum under full reads and eventual classical comparison in that cone is
$$
                        \min(1,2^L d).
$$
Equal labels split the two length-one intervals for $Z$ into $2^L$ matching subintervals, each with overlap $(2^{-L}-d)_+$. The conditional law of $W$ given $Z$ is common. Conversely a passive initial ball gives earlier origin readings back through $-T-a-1$ by inverse iteration, since the previous slice is available. Later origin reads supply the rest and approximate $Z$ arbitrarily well. Finite comparison policies approach the TV by approximating the endpoints. Communication and evaluation may take time. This is an upper envelope for a physical device with fewer gates.

**One site, two timed reads.** Set $a=0,\ T=2j-1$. At birth save the previous slot $Y_{-2j}$. XOR with $Y_{2j-1}$ at date $2j-1$. At $x=0$ the bits agree, while adding $2^{-j}$ to $V$ to form $Z$ toggles the $j$-th fractional bit almost surely. Each bit alone is fair under either hypothesis. Thus one reusable memory bit suffices for the final parity given timed reads and retention. A clock or counter to arrange an arbitrary $j$, independent initialization and undisturbed access to the origin stream are resources. Choosing the age before each experiment with no uniform cap destroys uniform resolution even though every run uses finite time. A fixed finite age allows indefinite expansion after birth within the cone. Enlarging a receiver after it forms cannot simulate arbitrarily old ancestry.

## 3. Random and selected formation

For an announced $L$ provisioned independently of the whole field, and full access as above at each value, the exact averaged optimum is
$$
                    \mathbb E\min(1,2^L d).
$$
Optimize separately on finitely many labels, then truncate the remaining probability. For a family, uniform persistence is equivalent here to uniformly vanishing tails. Necessity follows at $d=2^{-m}$, sufficiency from $2^m d+\Pr(L>m)$. The optimal uniform Lipschitz constant is $\sup\mathbb E 2^L$ by monotone convergence as $d$ decreases. A geometric law $\Pr(L=j)=2^{-j}$, $j\ge1$, gives $(m+1)2^{-m}$ at $d=2^{-m}$. Thus a vanishing modulus can have infinite slope. Reporting only rare old survivors or selecting among many helpers can defeat the averaged conclusion.

For endogenous formation, a sufficient replacement is a common experiment from $(W,V_{1:m})$ and independent resources reproducing the whole transcript until cutoff, including a specific overflow flag on exactly the other trials. The decision to exceed the cutoff itself must be implementable from these data. If the overflow probabilities are $s_x,s_y$, restoring the full transcripts can remove at most $\min(s_x,s_y)$ of common mass. Thus the full gap is at most
$$
                \min(1,2^m d)+\min(s_x,s_y).
$$
For one nested scheme finite almost surely at every setting, overflow probabilities decrease to zero. Each is continuous by the cutoff estimate on the flag. Compactness gives uniform convergence by a finite subcover. This argument does not automatically apply across different schemes.

If an accessible event has positive probabilities $p,q$, the gap after selection is at most the full TV divided by $\max(p,q)$. For $p\ge q$, bound the positive difference for any selected subevent by first using denominator $p$ on both terms, and use complements for the other sign. Model failures before conditioning. Independence of each helper from the setting is insufficient. For instance give two helpers a fresh fair pad and that pad XOR $V_j$. Even each helper jointly with $Z$ has the uninformative pad law conditional on $Z$. The pair recovers the old digit. An outside census or ignored prehistory can silently provide this resource.

## 4. Two physical tests of the initialization assumptions

**A random marker generated by the wave.** At negative odd dates $-(2j-1)$ the bits $Y_{-(2j-1)}$ are independent fair marks jointly independent of $(Z,V)$ by masks on positive odd indices. In a finite run start at $-(2m-1)$, and on each mark overwrite a register with the previous slot and mark date, retaining only the last such entry. Report an absence if none. No back action on the wave is allowed in this implementation. The announced index $j\le m$ has mass $2^{-j}$, absence $2^{-m}$. Use the later origin stream defining $Z$ as an upper envelope for every finite readout. This is an explicit passive sensing extension with timing, an index register and irreversible overwrite. Applying it to an apparatus that preserves and can recover earlier entries would be an error.

For this delivered record, the last digit alone with $Z$ has gap at most $\min(1,2^j d)$ for fixed index, by the prefix bound and independence of the marks. Compare $0$ and $2^{-m}$. For $j\le m$ each of the $2^j-1$ interior digit boundaries flips the digit on a subset of length $2^{-m}$. These subsets are disjoint, apart from endpoints. The support edge for $Z$ adds another $2^{-m}$. Equivalently score disagreement with the $j$-th fractional digit of $Z$ or a nonzero integer part. This attains $2^j2^{-m}$. Thus the optimum for this comparison needs only $J$ at date zero and, on a mark, the reading $Y_{2j-1}$ by date $2m-1$. On absence score $J$ alone and include the flag. There is no finite exact read of the whole real $Z$. The total gap is exactly
$$
                  m\,2^{-m}+2^{-2m}.
$$
The uniform geometric upper envelope tends to zero as $d$ tends to zero over all these runs. The displayed lower values exclude a uniform Lipschitz constant. An old recorder that saves the first available previous slot irrespective of marks gets gap one instead. If the observer can choose that redesign, intercept overwrites, or read the earlier surroundings, the marked-record restriction has no general force. An independent birth lottery and a receiver that was present all along and forgot its past are different physical accounts.

**A commanded binary contrast with agreeing records.** Let $D=Y_{-2}, A=Y_0, B=Y_1$. Starting at dates $-3,-2$ impose
$$
                   A=B,\qquad D\oplus B=h .
$$
These equations can be solved with just two pivots. Leave $D$ fair. Set the current at $2e_1$ to make $A=D\oplus h$, then the current at $3e_1$ to make $B=A$. Each coefficient on its own date is one by the unique shortest path. The later pivot cannot change the earlier reading. Draw the remaining cells iid. This produces exactly the prior conditional on the two equations, since for every choice of the other cells there is exactly one pivot assignment. Passive filtering instead succeeds with probability $1/4$ at fixed $h$, with the three other parity classes rejected. The two assignments count pivots on staged initial data. A finite loader can draw the required iid ball on a buffer on both slices, compute the parities and swap the whole buffered region into the launch state. Allow lead time, fair and blank cells, wires, clocks and local XOR or swap gates. The independent exterior remains fair. Two live edits alone need not implement this initialization. These are added resources. A control path reaching the fresh receiver or a retained copy of the command would change the result.

A mask with $b_2=1$ only swaps the two conditional laws, leaves $A,B$ fixed and vanishes on the entire unit-speed cone of an origin founder at date zero, including the previous slot. Thus **every** fresh-cone strategy of section 2 has gap zero, with no finite deadline. The pair of temporal records coexists as the two slots of the origin at date one. Both give a fair common bit. A receiver born one tick earlier can retain $D$ and recover $h$ perfectly with $B$. This needs a bit retained separately from the native slots and a comparison gate. The finite loader prepares distributions which can be coupled by an infinite mask. It never has to implement the mask. Isolation of loader garbage is a physical condition, not a consequence of the two equations. Infinite time protection uses the infinite lattice. On a large finite torus the argument covers deadlines fitting the nonwrapping causal calculation, with no general promise after wraparound.

## 5. Renewal and interruption

Even an unlimited receiver inside a fixed formation cone cannot turn this one conditioned world into two guaranteed independent width-one draws at every $x$. Subtracting the prefix value of $V$ from $Z$ yields a single uniform sample on $[x,x+h)$, $h=2^{-L}$, with an independent uniform prefix label. Conversely regenerate the label, reconstruct $Z$ and draw $W$ by the common conditional law. At $x=1/2$ this short-interval measure is dominated by the sum at $x\pm h/2$. The domination survives common processing. Two width-one draws violate it on the event one is below $x+h/2$ and the other above $x+1-h/2$. This is the [earlier domination test](../renewal/CONE.md) with the new stream.

If a renewed source actually supplies an independent first bit of bias $x$ on each call, stop each call immediately after that bit and latch any one. At $0,d$ the gap after $n$ calls is $1-(1-d)^n$, even if no complete stream is ever received. Independent delivery probability $p$ per call changes $d$ to $pd$ for this test. Count absences and the repeated source accesses. This [interruption attack](../renewal/RENEWAL.md) survives limited memory. It has no such effect on repeated inspection of a single copied bit. A finite, reversible physical universe supplies neither indefinitely fresh trials nor an infinite iid background at no cost.
