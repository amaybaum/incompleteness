# How a stored bit gates a later write

**A × B · #2092 · #1973.** This deepens the single-square [composition experiment](OBSERVERS.md#2-formation-by-ordinary-composition-on-a-square). The conclusion depends on which part of the state must act later. One partially formed site can control a new write after any chosen finite delay. A fully formed two-bit image cannot keep doing so.

## 1. Exact time to acquire an edge

Write a square vertex as a pair of bits $(b,x)$, adjacent for different b. Use $\oplus$ for bit addition. Each of the 32 maps has the form
$S(b,x)=(d,f_d(x))$ with $d=b\oplus a$ and $f_j(x)=m_j x\oplus c_j$. Indices refer to **output** sides. Initially the five bits are independent and fair. On side j, $m_j=0$ means a permanently fixed endpoint, since in a product S after R the new branch is $f_j\circ f^R_{j\oplus a}$. Both endpoints fixed means rank two. Use the same product with the left neighbor at every site.

At i write $X_k=S_{i-k}(0)$. The factors of $S_i(t)$ in left-to-right order have indices $W_0=(0)$ and $W_{t+1}=W_t$ followed by $1+W_t$. These are the binary digit sums from 0 through $2^t-1$. Only indices 0 and t occur once for $t\ge1$. Trace a specified output branch through the product from left to right. It visits each factor on that branch XOR the preceding phase sum. It remains live if every visited mask bit is one. Treating repeated occurrences as independent would give the wrong law.

**Prefix identity.** If the internal phases $a_1,\ldots,a_{t-1}$ vanish, each internal index is visited with just one prefix sum. Otherwise **each** internal index sees both. At t=2 the repeated 1 has prefix difference $a_1$. Induct. A constant prefix on any $2\le k\le t-2$ would require constancy in both halves, forcing all internal phases to vanish by induction. For k=1 the first half forces phases 1 to $t-2$ to vanish. Compare its first 1 and the starting 1 of the second half. Their difference then equals $a_{t-1}$. Reversing the word and complementing each index k to $t-k$ recovers the word. At a fixed index the suffix sums differ from prefix sums by a fixed XOR. This handles $k=t-1$. The converse follows directly. The case t=1 has no internal index.

With $T_i$ the first time of rank two, each individual branch survives to $t\ge1$ with probability
$[2^{-2(t-1)}+(1-2^{-(t-1)})4^{-(t-1)}]/4$,
by conditioning on the phases and paying one mask bit per endpoint. Both survive exactly when every ancestor is bijective. Thus

$$
\Pr(T_i>0)=3/4,\qquad
\Pr(T_i>t)=4^{-t}(15/4-4\cdot2^{-t})\quad(t\ge1),\qquad
\mathbb E T_i=10/7.
$$

At the first update the newly complete probability is $5/16$. With probability $1/8$ two rank-three maps combine complementary fixed branches. This is genuine local assembly from two incomplete factors. The maximum time among n consecutive sites equals $\log_4 n$ up to a fluctuation bounded in probability. For the upper tail use the union bound. For the lower tail count runs of $t+1$ bijections ending in the window immediately preceded by a nonbijection. The mean is $(3/4)n4^{-t-1}$. Overlapping starts are exclusive and disjoint ones independent, so variance is at most the mean and the zero-count probability is at most its reciprocal. No finite time works on the entire line.

## 2. What the final record tells a receiver

Let R be the final pair of endpoints and U the initial strict upstream half-line. Then

$$
I(R\,\,;\,U)=0,\qquad I(R\,\,;\,U\mid S_i(0))=1\ \text{bit}.
$$

The local offset pair appears once at the start of the product. It uniformly masks the rest, which is independent of those offsets, proving the first statement. For the conditional statement also fix all phases and masks. An initially fixed endpoint is known. Each live branch becomes an XOR of its local offset and a nonzero linear form in remote offsets. Its first pinned offset occurs exactly once since an earlier occurrence would already have ended the trace.

If two initially live branches have different first pins, the coefficients of those pinned coordinates distinguish the two linear forms. If they reach the same pin they do so under opposite prefix phase sums. Equal coefficient vectors would give identical parities of visits summed over sides at each remote site. Removing the common terminal occurrence would leave the same prefix parities there. The local site also occurs once in each prefix. The prefix phase sums would agree, a contradiction. Two distinct nonzero binary forms are independent on fair offsets. Removing the extra conditioning therefore leaves one fair bit per initially live branch, on average one. The full initial cone determines R, proving the identity. The same final record has different information value with and without its local preparation context.

## 3. Arbitrarily late action without an intervention

Use I for identity. Write maps as $(a,f_0,f_1)$, with a bit in a function slot denoting a constant and id the one-bit identity. Define

$$
 A_u=(0,x\mapsto x\oplus u,\mathrm{id}),\quad M(h,p)=(p,h,\mathrm{id}),\quad
 J=(1,\mathrm{id},\mathrm{id}),\qquad N=(0,\mathrm{id},0).
$$

For an integer $L\ge4$ consider this initial word, read from the receiver to the left. Use $M(h)=M(h,0)$. Leave u,z,p independent and fair.

| Site | i+1 | i | i−1 | i−2 | i−3 | i−4 through i−(L−1) | i−L | i−L−1 |
|---|---|---|---|---|---|---|---|---|
| Map | M(0) | I | $A_u$ | I | M(z) | I | $J^p$ | N |

This cylinder has probability $8\cdot32^{-(L+3)}$. There is no complete site in it. No external timing or command is applied. The storing site i passes through $I,A_u,I,M(H)$ at ticks 0 to 3, where $H=u\oplus z$. Indeed the indices at tick 3 are 0,1,1,2,1,2,2,3. The previously unseen z enters then. The first branch stays pinned to H forever. Through tick $L-1$ the other branch stays live and the phase zero. At tick L the unique last pulse makes the map $M(H,p)$.

The receiver stays $M(0)$ through tick L and becomes $M(0,p)$ at $L+1$. Its **entire** earlier trace is independent of H on this cylinder. At $L+2$ its output side one reads the sender branch $1\oplus p$. If enabled, this is H. Otherwise all relevant phases are zero and the last N has just set the sender's other branch to zero. The receiver's new permanent pair is exactly $(0,pH)$. The receiver history contains p, giving one half bit of conditional information about H on average. A changed z switches the enabled result. For a branch-specific counterfactual with $p=1$, replace only the original I at i by $A_1$. This left-multiplies the whole sender path by $A_1$ since its symbol occurs first and once. The receiver has ignored that branch up to $L+1$, then changes. These are two allowable initial conditions. Whether an observer could **choose** them is a different question.

The frequency order can be sharpened. At the $L-4$ interior spacer positions allow any phase-zero map live on side one. Each restriction has probability $1/4$. On that side only XOR offsets are accumulated before the gate. The enabled and disabled outputs become $H\oplus k_1$ and $k_0$ respectively. For offsets $v_j$ at i−j in the spacer, $k_1$ is the XOR with coefficients $\binom{L+1}{j+1}$ modulo two and $k_0$ uses $\binom{L+2}{j+1}$. This follows by counting occurrences in the two receiver words before the first branch switch or final pin. These are two homogeneous constraints. At least one quarter of the offsets give both zero. Thus at a fixed position the exact delayed gate has probability at least a positive constant times $4^{-L}$. A new write at $L+2$ requires the receiver still unfinished at $L+1$, giving a matching order upper bound. Infinitely many disjoint trials realize every fixed finite delay almost surely. Long late writes remain rare at any specified site.

## 4. A sharp negative result about reuse

Every fresh direct use of a pinned sender coordinate to determine a live receiver endpoint permanently spends that endpoint. At most two such writes at the same neighbor are possible. For example take the sender $M(h,1)$ with identity upstream and a receiver starting at I. It first takes $M(h,1)$, then fixes both endpoints at h. More generally $T_{i+1}\le T_i+1$. After this last deadline a phase-preserving edit of the completed pair at i can **never** change another site. The receiver has rank two and ignores all internal incoming indices. Induct using one-way propagation. This does not remove information already exported, and does not stop fresh phase information.

These are checked paper arguments and finite controls. [square_check.py](square_check.py) covers 2,044 phase words and 592 gate trials, including the branch edit. They are distinct from a theorem about the formation of a complete embedded observer.
